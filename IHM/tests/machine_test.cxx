#include <cassert>
#include <cmath>
#include <cstdio>

#include "machine.h"

static void advance(SimMachine& machine, double seconds) {
    const int steps = static_cast<int>(seconds / 0.01 + 0.5);
    for (int i = 0; i < steps; ++i) machine.update(0.01);
}

int main() {
    SimMachine m;

    assert(!m.homed());
    assert(!m.canStartAuto());

    m.setMode(SimMachine::Mode::Auto);
    assert(!m.canStartAuto());
    assert(m.home());
    assert(m.homed());
    assert(m.canStartAuto());

    // Secuencia manual: pinza -> sensor -> doblar mantenido -> soltar.
    m.setMode(SimMachine::Mode::Manual);
    m.clamp(true);
    advance(m, 0.2);
    assert(!m.clampSensor());
    advance(m, 0.6);
    assert(m.clampSensor());

    m.jog(SimMachine::Valve::Forward, true);
    advance(m, 1.0);
    assert(m.actualAngle() > 17.0 && m.actualAngle() < 19.0);
    m.jog(SimMachine::Valve::Forward, false);
    assert(m.valve() == SimMachine::Valve::Rest);
    const double afterRelease = m.actualAngle();
    advance(m, 0.5);
    assert(std::fabs(m.actualAngle() - afterRelease) < 1e-6);

    m.jog(SimMachine::Valve::Return, true);
    advance(m, 0.5);
    assert(m.actualAngle() < afterRelease - 8.0);
    m.jog(SimMachine::Valve::Return, false);

    m.clamp(false);
    advance(m, 0.5);
    assert(!m.clampSensor());

    // Ciclo automatico completo.
    m.setMode(SimMachine::Mode::Auto);
    m.setTarget(30.0);
    assert(m.startAutoCycle());
    assert(m.autoActive());
    for (int i = 0; i < 2000 && m.autoActive(); ++i) m.update(0.05);
    assert(!m.autoActive());
    assert(std::fabs(m.actualAngle()) < 0.2);
    assert(!m.clampSensor());
    assert(!m.hasAlarm());

    // Cambio de modo bloqueado durante movimiento manual.
    m.setMode(SimMachine::Mode::Manual);
    assert(m.home());
    m.clamp(true);
    advance(m, 0.8);
    m.jog(SimMachine::Valve::Forward, true);
    m.setMode(SimMachine::Mode::Auto);
    assert(m.mode() == SimMachine::Mode::Manual);
    assert(!m.canChangeMode());
    m.stopAll();
    assert(m.canChangeMode());
    m.jog(SimMachine::Valve::Forward, false);

    std::puts("machine_test: OK");
    return 0;
}
