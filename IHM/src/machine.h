#pragma once

#include <string>

// Backend simulado de la dobladora. Mas adelante esta misma interfaz la
// implementara la comunicacion UART con el PIC (mapeo de registros).
class SimMachine {
public:
    enum class Mode { Manual, Auto };
    enum class Valve { Rest, Forward, Return };
    enum class Step { Idle, Clamping, Bending, Dwelling, Returning, Unclamping };

    SimMachine();

    // Avanza la simulacion. dt en segundos.
    void update(double dt);

    // Ordenes desde la HMI. Las operaciones no permitidas se ignoran.
    void setTarget(double target);
    void setMode(Mode mode);
    bool home();
    void clamp(bool on);
    void jog(Valve valve, bool on);
    bool startAutoCycle();
    void stopAll();
    void clearAlarm();

    // Estado observable.
    double actualAngle() const { return actual_; }
    double targetAngle() const { return target_; }
    bool homed() const { return homed_; }
    bool clampCommand() const { return clampCmd_; }
    bool clampSensor() const { return clampSensor_; }
    Valve valve() const { return valve_; }
    Mode mode() const { return mode_; }
    bool autoActive() const { return autoActive_; }
    Step step() const { return step_; }
    const std::string& alarm() const { return alarm_; }
    bool hasAlarm() const { return !alarm_.empty(); }

    // Permisos para habilitar controles de la HMI.
    bool canClamp() const;
    bool canJog() const;
    bool canHome() const;
    bool canChangeMode() const;
    bool canEditTarget() const;
    bool canStartAuto() const;

    std::string cycleText() const;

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
