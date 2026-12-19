// src/serial_machine.h
#pragma once

#include <cmath>
#include <cstdint>
#include <string>

#include "machine_iface.h"
#include "protocol.h"

// Busca en /dev/ttyACM* y /dev/ttyUSB* un PIC que envie un HEARTBEAT valido
// con NODO=PROTO_NODE_PIC. Devuelve la ruta o cadena vacia si no lo encuentra.
std::string findPicSerialPort(int perPortTimeoutMs = 4500);

class SerialMachine : public IMachine {
public:
    SerialMachine(const std::string& device, int baud = 115200);
    ~SerialMachine() override;

    void update(double dt) override;

    void setTarget(double target) override;
    void setMode(Mode mode) override;
    bool home() override;
    void clamp(bool on) override;
    void jog(Valve valve, bool on) override;
    bool startAutoCycle() override;
    void stopAll() override;
    void clearAlarm() override;

    double actualAngle() const override { return actual_; }
    double targetAngle() const override { return targetRequested_; }
    double confirmedTargetAngle() const override { return targetConfirmed_; }
    bool targetConfirmed() const override {
        return hasConfirmedTarget_ &&
               (std::fabs(targetConfirmed_ - targetRequested_) < 0.05);
    }
    bool linkAlive() const override { return linkAlive_; }

    bool homed() const override { return homed_; }
    bool clampCommand() const override { return clampCmd_; }
    bool clampSensor() const override { return clampSensor_; }
    Valve valve() const override { return valve_; }
    Mode mode() const override { return mode_; }
    bool autoActive() const override { return autoActive_; }
    Step step() const override { return step_; }
    const std::string& alarm() const override { return alarm_; }
    bool hasAlarm() const override { return !alarm_.empty(); }

    bool canClamp() const override;
    bool canJog() const override;
    bool canHome() const override;
    bool canChangeMode() const override;
    bool canEditTarget() const override;
    bool canStartAuto() const override;

    std::string cycleText() const override;

private:
    static constexpr double kHeartbeatTimeoutSec = 7.5; // > 2x heartbeat de 3 s del PIC

    bool openPort();
    void closePort();
    void pollRx();
    void handleFrame(const proto_frame_t& frame);
    bool sendCmd(uint8_t op, const uint8_t* payload, uint8_t len, bool ackReq, uint8_t* outSeq = nullptr);

    std::string device_;
    int baud_ = 115200;
    int fd_ = -1;

    proto_parser_t parser_{};
    uint8_t nextSeq_ = 1;
    uint8_t pendingTargetSeq_ = 0;
    bool waitingTargetAck_ = false;

    double heartbeatAgeSec_ = 999.0;
    bool linkAlive_ = false;

    double actual_ = 0.0;
    double targetRequested_ = 90.0;
    double targetConfirmed_ = 0.0;
    bool hasConfirmedTarget_ = false;

    bool homed_ = false;
    bool clampCmd_ = false;
    bool clampSensor_ = false;
    Valve valve_ = Valve::Rest;
    Mode mode_ = Mode::Manual;
    bool autoActive_ = false;
    Step step_ = Step::Idle;
    std::string alarm_;
};
