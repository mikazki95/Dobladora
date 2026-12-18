#pragma once

#include <string>

// Interfaz comun para SimMachine (pruebas) y SerialMachine (PIC18 / STM32).
class IMachine {
public:
    enum class Mode { Manual, Auto };
    enum class Valve { Rest, Forward, Return };
    enum class Step { Idle, Clamping, Bending, Dwelling, Returning, Unclamping };

    virtual ~IMachine() = default;

    // Avanza timers/watchdogs/simulacion (dt en segundos).
    virtual void update(double dt) = 0;

    // Ordenes desde la HMI.
    virtual void setTarget(double target) = 0;
    virtual void setMode(Mode mode) = 0;
    virtual bool home() = 0;
    virtual void clamp(bool on) = 0;
    virtual void jog(Valve valve, bool on) = 0;
    virtual bool startAutoCycle() = 0;
    virtual void stopAll() = 0;
    virtual void clearAlarm() = 0;

    // Estado observable.
    virtual double actualAngle() const = 0;
    virtual double targetAngle() const = 0;
    virtual double confirmedTargetAngle() const = 0;
    virtual bool targetConfirmed() const = 0;
    virtual bool linkAlive() const = 0;

    virtual bool homed() const = 0;
    virtual bool clampCommand() const = 0;
    virtual bool clampSensor() const = 0;
    virtual Valve valve() const = 0;
    virtual Mode mode() const = 0;
    virtual bool autoActive() const = 0;
    virtual Step step() const = 0;
    virtual const std::string& alarm() const = 0;
    virtual bool hasAlarm() const = 0;

    // Permisos para habilitar controles de la HMI.
    virtual bool canClamp() const = 0;
    virtual bool canJog() const = 0;
    virtual bool canHome() const = 0;
    virtual bool canChangeMode() const = 0;
    virtual bool canEditTarget() const = 0;
    virtual bool canStartAuto() const = 0;

    virtual std::string cycleText() const = 0;
};