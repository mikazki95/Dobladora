#pragma once

#include <string>

#include "machine_iface.h"

// Backend simulado de la dobladora. Mas adelante esta misma interfaz la
// implementara la comunicacion UART con el PIC (mapeo de registros).
class SimMachine : public IMachine {
public:
    SimMachine();

    // Avanza la simulacion. dt en segundos.
    void update(double dt) override;

    // Ordenes desde la HMI. Las operaciones no permitidas se ignoran.
    void setTarget(double target) override;
    void setMode(Mode mode) override;
    bool home() override;
    void clamp(bool on) override;
    void jog(Valve valve, bool on) override;
    bool startAutoCycle() override;
    void stopAll() override;
    void clearAlarm() override;

    // Estado observable.
    double actualAngle() const override { return actual_; }
    double targetAngle() const override { return target_; }
    double confirmedTargetAngle() const override { return target_; }
    bool targetConfirmed() const override { return target_ >= 0.5 && target_ <= 180.0; }
    bool linkAlive() const override { return true; }
    bool homed() const override { return homed_; }
    bool clampCommand() const override { return clampCmd_; }
    bool clampSensor() const override { return clampSensor_; }
    Valve valve() const override { return valve_; }
    Mode mode() const override { return mode_; }
    bool autoActive() const override { return autoActive_; }
    Step step() const override { return step_; }
    const std::string& alarm() const override { return alarm_; }
    bool hasAlarm() const override { return !alarm_.empty(); }

    // Permisos para habilitar controles de la HMI.
    bool canClamp() const override;
    bool canJog() const override;
    bool canHome() const override;
    bool canChangeMode() const override;
    bool canEditTarget() const override;
    bool canStartAuto() const override;

    std::string cycleText() const override;

private:
    static constexpr double kMaxAngle = 180.0;
    static constexpr double kMinTarget = 0.5;
    static constexpr double kSpeedDegPerSec = 18.0;
    static constexpr double kClampCloseTime = 0.6;
    static constexpr double kClampOpenTime = 0.4;
    static constexpr double kClampTimeout = 5.0;
    static constexpr double kDwellTime = 0.8;

    void setClampCommand(bool on);

    double actual_ = 0.0;
    double target_ = 90.0;
    bool homed_ = false;
    bool clampCmd_ = false;
    bool clampSensor_ = false;
    double clampTimer_ = 0.0;
    Mode mode_ = Mode::Manual;
    Valve valve_ = Valve::Rest;
    bool autoActive_ = false;
    Step step_ = Step::Idle;
    double dwellTimer_ = 0.0;
    double clampTimeoutTimer_ = 0.0;
    std::string alarm_;
};
