// src/serial_machine.cxx
#include "serial_machine.h"

#include <chrono>
#include <cmath>
#include <cstring>
#include <fcntl.h>
#include <glob.h>
#include <termios.h>
#include <unistd.h>

namespace {

// Ajusta el payload a tu protocol.h real (ej. centesimas de grado en big/little-endian).
void encode_tenths_deg(double deg, uint8_t out[2]) {
    int raw = static_cast<int>(deg * 10.0 + (deg >= 0.0 ? 0.5 : -0.5));
    if (raw < 0) raw = 0;
    out[0] = static_cast<uint8_t>(raw & 0xFF);
    out[1] = static_cast<uint8_t>((raw >> 8) & 0xFF);
}

double decode_tenths_deg(const uint8_t in[2]) {
    const int raw = static_cast<int>(in[0]) | (static_cast<int>(in[1]) << 8);
    return static_cast<double>(raw) / 10.0;
}

bool configureSerialPort(int fd, int baud) {
    termios tty{};
    if (::tcgetattr(fd, &tty) != 0) return false;
    ::cfmakeraw(&tty);
    speed_t spd = B115200;
    if (baud == 19200) spd = B19200;
    ::cfsetispeed(&tty, spd);
    ::cfsetospeed(&tty, spd);
    tty.c_cc[VMIN] = 0;
    tty.c_cc[VTIME] = 0;
    return ::tcsetattr(fd, TCSANOW, &tty) == 0;
}

} // namespace

SerialMachine::SerialMachine(const std::string& device, int baud)
    : device_(device), baud_(baud) {
    proto_parser_init(&parser_);
    openPort();
}

SerialMachine::~SerialMachine() {
    closePort();
}

bool SerialMachine::openPort() {
    closePort();
    fd_ = ::open(device_.c_str(), O_RDWR | O_NOCTTY | O_NONBLOCK);
    if (fd_ < 0) return false;

    if (!configureSerialPort(fd_, baud_)) {
        closePort();
        return false;
    }
    return true;
}

void SerialMachine::closePort() {
    if (fd_ >= 0) {
        ::close(fd_);
        fd_ = -1;
    }
}

bool SerialMachine::sendCmd(uint8_t op, const uint8_t* payload, uint8_t len,
                            bool ackReq, uint8_t* outSeq) {
    if (fd_ < 0 && !openPort()) return false;

    uint8_t data[PROTO_MAX_PAYLOAD];
    if (static_cast<size_t>(len) + 1u > sizeof(data)) return false;
    data[0] = op;
    if (len > 0 && payload) std::memcpy(&data[1], payload, len);

    uint8_t frame[PROTO_MAX_FRAME];
    const uint8_t seq = nextSeq_++;
    const uint8_t flags = ackReq ? PROTO_FLAG_ACK_REQ : 0u;
    const uint8_t n = proto_build_frame(frame, PROTO_NODE_HMI, PROTO_TYPE_CMD,
                                        flags, seq, data, static_cast<uint8_t>(len + 1u));
    if (n == 0u) return false;

    const ssize_t written = ::write(fd_, frame, n);
    if (written != static_cast<ssize_t>(n)) {
        closePort();
        linkAlive_ = false;
        return false;
    }
    if (outSeq) *outSeq = seq;
    return true;
}

void SerialMachine::pollRx() {
    if (fd_ < 0) return;
    uint8_t buf[128];
    const ssize_t n = ::read(fd_, buf, sizeof(buf));
    if (n <= 0) return;

    for (ssize_t i = 0; i < n; ++i) {
        proto_frame_t frame{};
        if (proto_parse_byte(&parser_, buf[i], &frame)) {
            handleFrame(frame);
        }
    }
}

void SerialMachine::handleFrame(const proto_frame_t& frame) {
    if (frame.type == PROTO_TYPE_HEARTBEAT) {
        heartbeatAgeSec_ = 0.0;
        linkAlive_ = true;
        return;
    }

    if (frame.type == PROTO_TYPE_STATE && frame.len >= PROTO_STATE_LEN) {
        const uint8_t flags = frame.data[4];
        const double stateTarget = decode_tenths_deg(&frame.data[2]);

        actual_ = decode_tenths_deg(&frame.data[0]);
        homed_ = (flags & PROTO_STATE_FLAG_HOMED) != 0u;
        clampCmd_ = (flags & PROTO_STATE_FLAG_CLAMP_CMD) != 0u;
        clampSensor_ = (flags & PROTO_STATE_FLAG_CLAMP_SNS) != 0u;
        autoActive_ = (flags & PROTO_STATE_FLAG_AUTO) != 0u;
        valve_ = static_cast<Valve>(frame.data[5] <= 2u ? frame.data[5] : 0u);
        step_ = static_cast<Step>(frame.data[6] <= 5u ? frame.data[6] : 0u);

        if (!waitingTargetAck_) {
            targetRequested_ = stateTarget;
            targetConfirmed_ = stateTarget;
            hasConfirmedTarget_ = true;
        } else if (std::fabs(stateTarget - targetRequested_) < 0.05) {
            targetConfirmed_ = stateTarget;
            hasConfirmedTarget_ = true;
            waitingTargetAck_ = false;
        }

        heartbeatAgeSec_ = 0.0;
        linkAlive_ = true;
        return;
    }

    // Eco de consigna: valida el seq y guarda el angulo corroborado por el MCU.
    if (frame.type == PROTO_TYPE_DONE && frame.len >= 3u && waitingTargetAck_ &&
        frame.seq == pendingTargetSeq_) {
        targetConfirmed_ = decode_tenths_deg(&frame.data[1]);
        hasConfirmedTarget_ = true;
        waitingTargetAck_ = false;
        return;
    }

    if (frame.type == PROTO_TYPE_ERROR && frame.len >= 2u) {
        alarm_ = "Error MCU (cod " + std::to_string(frame.data[1]) + ")";
        autoActive_ = false;
        valve_ = Valve::Rest;
    }
}

void SerialMachine::update(double dt) {
    if (dt < 0.0) dt = 0.0;
    pollRx();

    heartbeatAgeSec_ += dt;
    if (heartbeatAgeSec_ > kHeartbeatTimeoutSec) {
        linkAlive_ = false;
        valve_ = Valve::Rest;
        autoActive_ = false;
    }
}

void SerialMachine::setTarget(double target) {
    if (!canEditTarget()) return;
    targetRequested_ = target;
    uint8_t p[2];
    encode_tenths_deg(target, p);
    uint8_t seq = 0;
    if (sendCmd(PROTO_CMD_SET_TARGET, p, 2, true, &seq)) {
        pendingTargetSeq_ = seq;
        waitingTargetAck_ = true;
    }
}

void SerialMachine::setMode(Mode mode) {
    if (!canChangeMode()) return;
    mode_ = mode;
}

bool SerialMachine::home() {
    if (!canHome()) return false;
    return sendCmd(PROTO_CMD_HOME, nullptr, 0, true);
}

void SerialMachine::clamp(bool on) {
    if (!canClamp()) return;
    uint8_t v = on ? 1u : 0u;
    if (sendCmd(PROTO_CMD_CLAMP, &v, 1, true)) clampCmd_ = on;
}

void SerialMachine::jog(Valve valve, bool on) {
    if (valve == Valve::Rest) return;
    if (on && !canJog()) return;
    uint8_t p[2] = {static_cast<uint8_t>(valve == Valve::Forward ? 1u : 2u),
                    static_cast<uint8_t>(on ? 1u : 0u)};
    (void)sendCmd(PROTO_CMD_JOG, p, 2, false);
    valve_ = on ? valve : Valve::Rest;
}

bool SerialMachine::startAutoCycle() {
    if (!canStartAuto()) return false;
    uint8_t p[2];
    encode_tenths_deg(targetConfirmed_, p);
    if (!sendCmd(PROTO_CMD_START_AUTO, p, 2, true)) return false;
    autoActive_ = true;
    return true;
}

void SerialMachine::stopAll() {
    // Enviar paro incluso si linkAlive_ esta dudoso.
    (void)sendCmd(PROTO_CMD_STOP, nullptr, 0, false);
    valve_ = Valve::Rest;
    autoActive_ = false;
}

void SerialMachine::clearAlarm() {
    alarm_.clear();
}

bool SerialMachine::canClamp() const {
    return linkAlive_ && !autoActive_ && mode_ == Mode::Manual && !hasAlarm();
}

bool SerialMachine::canJog() const {
    return linkAlive_ && !autoActive_ && mode_ == Mode::Manual &&
           homed_ && clampSensor_ && !hasAlarm();
}

bool SerialMachine::canHome() const {
    return linkAlive_ && !autoActive_ && valve_ == Valve::Rest;
}

bool SerialMachine::canChangeMode() const {
    return linkAlive_ && !autoActive_ && valve_ == Valve::Rest;
}

bool SerialMachine::canEditTarget() const {
    return linkAlive_ && !autoActive_ && valve_ == Valve::Rest;
}

bool SerialMachine::canStartAuto() const {
    return linkAlive_ && mode_ == Mode::Auto && homed_ && !autoActive_ &&
           valve_ == Valve::Rest && !hasAlarm() && targetConfirmed();
}

std::string SerialMachine::cycleText() const {
    switch (step_) {
        case Step::Clamping:   return "PINZA";
        case Step::Bending:    return "DOBLAR";
        case Step::Dwelling:   return "MANTENER";
        case Step::Returning:  return "RETORNAR";
        case Step::Unclamping: return "SOLTAR";
        default:               return "LISTO";
    }
}

std::string findPicSerialPort(int perPortTimeoutMs) {
    const char* patterns[2] = {"/dev/ttyACM*", "/dev/ttyUSB*"};

    for (const char* pattern : patterns) {
        glob_t matches{};
        if (glob(pattern, 0, nullptr, &matches) != 0) continue;

        for (size_t i = 0; i < matches.gl_pathc; ++i) {
            const char* path = matches.gl_pathv[i];
            const int fd = ::open(path, O_RDWR | O_NOCTTY | O_NONBLOCK);
            if (fd < 0) continue;
            if (!configureSerialPort(fd, 115200)) {
                ::close(fd);
                continue;
            }

            proto_parser_t parser;
            proto_parser_init(&parser);
            bool found = false;
            const auto start = std::chrono::steady_clock::now();

            while (std::chrono::duration_cast<std::chrono::milliseconds>(
                       std::chrono::steady_clock::now() - start).count() < perPortTimeoutMs) {
                uint8_t buf[128];
                const ssize_t n = ::read(fd, buf, sizeof(buf));
                for (ssize_t j = 0; j < n; ++j) {
                    proto_frame_t frame{};
                    if (proto_parse_byte(&parser, buf[j], &frame) &&
                        frame.type == PROTO_TYPE_HEARTBEAT &&
                        frame.node == PROTO_NODE_PIC) {
                        found = true;
                        break;
                    }
                }
                if (found) break;
                ::usleep(10000);
            }

            ::close(fd);
            if (found) {
                std::string result(path);
                globfree(&matches);
                return result;
            }
        }
        globfree(&matches);
    }
    return "";
}
