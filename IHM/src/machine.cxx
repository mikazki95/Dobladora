#include "machine.h"

#include <algorithm>
#include <cmath>

SimMachine::SimMachine() = default;

void SimMachine::setClampCommand(bool on) {
    if (clampCmd_ != on) {
        clampCmd_ = on;
        clampTimer_ = 0.0;
    }
}

bool SimMachine::canClamp() const {
    return !autoActive_ && mode_ == Mode::Manual;
}

bool SimMachine::canJog() const {
    // No exigimos valve_ == Rest: mientras el boton esta presionado la valvula
    // esta activa y el boton debe seguir habilitado para recibir el release.
    return !autoActive_ && mode_ == Mode::Manual && homed_ &&
           clampSensor_ && !hasAlarm();
}

bool SimMachine::canHome() const {
    return !autoActive_ && valve_ == Valve::Rest;
}

bool SimMachine::canChangeMode() const {
    return !autoActive_ && valve_ == Valve::Rest;
}

bool SimMachine::canEditTarget() const {
    return !autoActive_ && valve_ == Valve::Rest;
}

bool SimMachine::canStartAuto() const {
    return mode_ == Mode::Auto && homed_ && !autoActive_ && valve_ == Valve::Rest &&
           !hasAlarm() && target_ >= kMinTarget && target_ <= kMaxAngle;
}

void SimMachine::setTarget(double target) {
    if (!canEditTarget()) return;
    if (target < kMinTarget || target > kMaxAngle) return;
    target_ = target;
}

void SimMachine::setMode(Mode mode) {
    if (!canChangeMode()) return;
    mode_ = mode;
}

bool SimMachine::home() {
    if (!canHome()) return false;
    actual_ = 0.0;
    homed_ = true;
    valve_ = Valve::Rest;
    return true;
}

void SimMachine::clamp(bool on) {
    if (!canClamp()) return;
    setClampCommand(on);
}

void SimMachine::jog(Valve valve, bool on) {
    if (valve == Valve::Rest) return;
    if (on) {
        if (!canJog()) return;
        valve_ = valve;
    } else if (valve_ == valve) {
        valve_ = Valve::Rest;
    }
}

bool SimMachine::startAutoCycle() {
    if (!canStartAuto()) return false;
    autoActive_ = true;
    step_ = Step::Clamping;
    clampTimeoutTimer_ = 0.0;
    dwellTimer_ = 0.0;
    valve_ = Valve::Rest;
    setClampCommand(true);
    return true;
}

void SimMachine::stopAll() {
    // Paro de ciclo: se corta el movimiento, se conserva la pinza como este.
    valve_ = Valve::Rest;
    if (autoActive_) {
        autoActive_ = false;
        step_ = Step::Idle;
    }
}

void SimMachine::clearAlarm() {
    alarm_.clear();
}

std::string SimMachine::cycleText() const {
    switch (step_) {
        case Step::Clamping:   return "PINZA";
        case Step::Bending:    return "DOBLAR";
        case Step::Dwelling:   return "MANTENER";
        case Step::Returning:  return "RETORNAR";
        case Step::Unclamping: return "SOLTAR";
        default:               return "LISTO";
    }
}

void SimMachine::update(double dt) {
    if (!(dt > 0.0)) return;
    dt = std::min(dt, 0.25);

    // La presion de la pinza tarda un poco en confirmarse.
    if (clampSensor_ != clampCmd_) {
        clampTimer_ += dt;
        const double delay = clampCmd_ ? kClampCloseTime : kClampOpenTime;
        if (clampTimer_ >= delay) {
            clampSensor_ = clampCmd_;
            clampTimer_ = 0.0;
        }
    } else {
        clampTimer_ = 0.0;
    }

    // Secuencia automatica: pinza -> doblar -> mantener -> retornar -> soltar.
    if (autoActive_) {
        switch (step_) {
            case Step::Clamping:
                if (clampSensor_) {
                    step_ = Step::Bending;
                    clampTimeoutTimer_ = 0.0;
                } else {
                    clampTimeoutTimer_ += dt;
                    if (clampTimeoutTimer_ > kClampTimeout) {
                        alarm_ = "La pinza no confirmo el cierre";
                        autoActive_ = false;
                        step_ = Step::Idle;
                        valve_ = Valve::Rest;
                    }
                }
                break;
            case Step::Bending:
                if (actual_ >= target_ - 0.05) {
                    valve_ = Valve::Rest;
                    step_ = Step::Dwelling;
                    dwellTimer_ = 0.0;
                } else {
                    valve_ = Valve::Forward;
                }
                break;
            case Step::Dwelling:
                valve_ = Valve::Rest;
                dwellTimer_ += dt;
                if (dwellTimer_ >= kDwellTime) {
                    step_ = Step::Returning;
                }
                break;
            case Step::Returning:
                if (actual_ <= 0.05) {
                    actual_ = 0.0;
                    valve_ = Valve::Rest;
                    setClampCommand(false);
                    step_ = Step::Unclamping;
                } else {
                    valve_ = Valve::Return;
                }
                break;
            case Step::Unclamping:
                valve_ = Valve::Rest;
                if (!clampSensor_) {
                    autoActive_ = false;
                    step_ = Step::Idle;
                }
                break;
            default:
                break;
        }
    }

    // En manual no se permite mover el eje sin home, pinza confirmada o home.
    if (!autoActive_ && valve_ != Valve::Rest && (!homed_ || !clampSensor_)) {
        valve_ = Valve::Rest;
    }

    // Movimiento fisico simulado del eje.
    if (valve_ == Valve::Forward) {
        actual_ += kSpeedDegPerSec * dt;
    } else if (valve_ == Valve::Return) {
        actual_ -= kSpeedDegPerSec * dt;
    }
    actual_ = std::clamp(actual_, 0.0, kMaxAngle);

    // Transiciones que dependen de la posicion despues de moverse.
    if (!autoActive_) {
        if (valve_ == Valve::Forward && actual_ >= kMaxAngle) valve_ = Valve::Rest;
        if (valve_ == Valve::Return && actual_ <= 0.0) valve_ = Valve::Rest;
    } else {
        if (step_ == Step::Bending && actual_ >= target_ - 0.05) {
            valve_ = Valve::Rest;
            step_ = Step::Dwelling;
            dwellTimer_ = 0.0;
        }
        if (step_ == Step::Returning && actual_ <= 0.05) {
            actual_ = 0.0;
            valve_ = Valve::Rest;
            setClampCommand(false);
            step_ = Step::Unclamping;
        }
    }
}
