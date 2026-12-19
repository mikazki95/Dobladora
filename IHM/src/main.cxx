#include <FL/Fl.H>
#include <FL/Fl_Group.H>
#include <FL/Fl_Window.H>

#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <ctime>
#include <memory>
#include <string>
#include <vector>

#include "machine_iface.h"
#include "machine.h"
#include "serial_machine.h"
#include "widgets.h"

namespace {

constexpr int kWinW = 1024;
constexpr int kWinH = 600;
constexpr double kMinAngle = 0.5;
constexpr double kMaxAngle = 180.0;
constexpr const char* kPin = "1234";

bool parse_angle(const std::string& text, double& value) {
    if (text.empty()) return false;
    char* end = nullptr;
    const double parsed = std::strtod(text.c_str(), &end);
    if (end == text.c_str() || *end != '\0') return false;
    if (!std::isfinite(parsed)) return false;
    value = parsed;
    return true;
}

} // namespace

class App {
public:
    App(bool fullscreen, bool sim_mode, const std::string& port);
    int run() { return Fl::run(); }

private:
    enum class Screen { Menu, Operation, Recipes, Alarms, Tests };

    static void tick_cb(void* data) {
        static_cast<App*>(data)->tick();
    }
    static void clock_cb(void* data) {
        static_cast<App*>(data)->refresh_time();
    }

    void build_menu();
    void build_operation();
    void build_recipes();
    void build_alarms();
    void build_tests();
    void build_keypad();

    void show_screen(Screen screen);
    void update_ui();
    void tick();
    void update_clock_text();
    void refresh_time();
    void hide_current_screen();
    void open_target_keypad();
    void adjust_target(double delta);
    void request_pin();

    Fl_Window* win_ = nullptr;
    std::unique_ptr<IMachine> machine_;
    bool sim_mode_ = true;
    Screen screen_ = Screen::Menu;
    bool fullscreen_ = false;
    std::string time_ = "--:--";
    std::chrono::steady_clock::time_point lastTick_;

    Fl_Group* menu_ = nullptr;
    Fl_Group* operation_ = nullptr;
    Fl_Group* recipes_ = nullptr;
    Fl_Group* alarms_ = nullptr;
    Fl_Group* tests_ = nullptr;

    hmi::Header* menuHeader_ = nullptr;
    hmi::Header* operationHeader_ = nullptr;
    hmi::Header* recipesHeader_ = nullptr;
    hmi::Header* alarmsHeader_ = nullptr;
    hmi::Header* testsHeader_ = nullptr;

    hmi::Tile* tileOperation_ = nullptr;
    hmi::Tile* tileTests_ = nullptr;
    hmi::Tile* tileRecipes_ = nullptr;
    hmi::Tile* tileAlarms_ = nullptr;

    hmi::StatusBar* menuStatus_ = nullptr;
    hmi::StatusBar* operationStatus_ = nullptr;
    hmi::AnglePanel* anglePanel_ = nullptr;
    hmi::TargetField* targetField_ = nullptr;
    hmi::Chip* chipClamp_ = nullptr;
    hmi::Chip* chipHome_ = nullptr;
    hmi::Chip* chipValve_ = nullptr;
    hmi::ModeSwitch* modeSwitch_ = nullptr;
    hmi::HmiButton* stopButton_ = nullptr;
    hmi::HmiButton* homeButton_ = nullptr;
    hmi::HmiButton* clampButton_ = nullptr;
    hmi::HmiButton* releaseButton_ = nullptr;
    hmi::HmiButton* bendButton_ = nullptr;
    hmi::HmiButton* returnButton_ = nullptr;
    hmi::HmiButton* autoStartButton_ = nullptr;

    hmi::MessagePanel* alarmsMessage_ = nullptr;
    hmi::KeypadOverlay* keypad_ = nullptr;
};



App::App(bool fullscreen, bool sim_mode, const std::string& port)
    : sim_mode_(sim_mode), fullscreen_(fullscreen) {
    if (sim_mode_) {
        machine_ = std::make_unique<SimMachine>();
    } else {
        machine_ = std::make_unique<SerialMachine>(port.empty() ? "/dev/ttyACM0" : port, 115200);
    }
    win_ = new Fl_Window(kWinW, kWinH, sim_mode_ ? "Dobladora HMI - Simulacion" : "Dobladora HMI");
    win_->color(ui::BG);
    Fl_Group::current(nullptr);

    build_menu();
    build_operation();
    build_recipes();
    build_alarms();
    build_tests();

    win_->add(menu_);
    win_->add(operation_);
    win_->add(recipes_);
    win_->add(alarms_);
    win_->add(tests_);

    Fl_Group::current(nullptr);
    build_keypad();
    win_->add(keypad_);
    keypad_->onClose = [this]() { show_screen(screen_); };
    Fl_Group::current(nullptr);

    win_->size_range(kWinW, kWinH, kWinW, kWinH);
    show_screen(Screen::Menu);
    update_ui();

    if (fullscreen_) win_->fullscreen();
    win_->show();
    win_->take_focus();

    lastTick_ = std::chrono::steady_clock::now();
    Fl::add_timeout(0.05, tick_cb, this);
    update_clock_text();
    Fl::add_timeout(1.0, clock_cb, this);
}

void App::build_menu() {
    Fl_Group::current(nullptr);
    menu_ = new Fl_Group(0, 0, kWinW, kWinH);
    menu_->begin();

    new hmi::Backdrop(0, 0, kWinW, kWinH);
    menuHeader_ = new hmi::Header(0, 0, kWinW, 64, true, "DOBLADORA");
    menuHeader_->setSim(true);

    tileOperation_ = new hmi::Tile(16, 84, 488, 214, "OPERACIÓN",
                                   "Manual / Automático", hmi::IconType::Operation, true);
    tileTests_ = new hmi::Tile(520, 84, 488, 214, "PRUEBAS",
                               "E/S · Encoder · Calibración", hmi::IconType::Tests,
                               false, true);
    tileRecipes_ = new hmi::Tile(16, 314, 488, 214, "RECETAS",
                                 "Ángulos guardados", hmi::IconType::Recipes);
    tileAlarms_ = new hmi::Tile(520, 314, 488, 214, "ALARMAS",
                                "Sin alarmas", hmi::IconType::Alarms);
    tileAlarms_->setBadge(0, true);
    menuStatus_ = new hmi::StatusBar(0, 536, kWinW, 64);

    tileOperation_->onClick = [this]() { show_screen(Screen::Operation); };
    tileTests_->onClick = [this]() { request_pin(); };
    tileRecipes_->onClick = [this]() { show_screen(Screen::Recipes); };
    tileAlarms_->onClick = [this]() { show_screen(Screen::Alarms); };

    menu_->end();
    menu_->hide();
}

void App::build_operation() {
    Fl_Group::current(nullptr);
    operation_ = new Fl_Group(0, 0, kWinW, kWinH);
    operation_->begin();

    new hmi::Backdrop(0, 0, kWinW, kWinH);
    operationHeader_ = new hmi::Header(0, 0, kWinW, 64, false, "OPERACIÓN");
    operationHeader_->setSim(true);
    operationHeader_->onHome = [this]() { show_screen(Screen::Menu); };

    anglePanel_ = new hmi::AnglePanel(16, 80, 504, 236);

    targetField_ = new hmi::TargetField(536, 80, 472, 156);
    targetField_->onClickField = [this]() { open_target_keypad(); };
    targetField_->onAdjust = [this](int delta) { adjust_target(static_cast<double>(delta)); };

    chipClamp_ = new hmi::Chip(536, 248, 148, 56, "Pinza: ABIERTA", ui::AMBER);
    chipHome_ = new hmi::Chip(692, 248, 148, 56, "Home: SIN REF.", ui::AMBER);
    chipValve_ = new hmi::Chip(848, 248, 160, 56, "Válvula: REPOSO", ui::MUTED);

    modeSwitch_ = new hmi::ModeSwitch(16, 328, 380, 56);
    modeSwitch_->onChange = [this](int index) {
        if (!machine_->canChangeMode()) return;
        machine_->setMode(index == 0 ? IMachine::Mode::Manual : IMachine::Mode::Auto);
        update_ui();
    };

    stopButton_ = new hmi::HmiButton(736, 328, 272, 56, "PARO DE CICLO");
    stopButton_->setTitleSize(17);
    stopButton_->setStyle(ui::RED_DARK, ui::RED, ui::TEXT, ui::MUTED, ui::RED);
    stopButton_->onClick = [this]() {
        machine_->stopAll();
        update_ui();
    };

    homeButton_ = new hmi::HmiButton(16, 400, 992, 80, "REFERENCIAR EJE (HOME)",
                                     "El eje se mueve a 0°");
    homeButton_->setTitleSize(24);
    homeButton_->setSubtitleSize(13);
    homeButton_->setStyle(ui::ACCENT, ui::ACCENT, ui::DARK, ui::DARK, ui::ACCENT_DARK);
    homeButton_->onClick = [this]() {
        machine_->home();
        update_ui();
    };

    clampButton_ = new hmi::HmiButton(16, 400, 239, 80, "SUJETAR");
    clampButton_->setStyle(ui::PANEL, ui::ACCENT, ui::TEXT, ui::MUTED, ui::PANEL2);
    clampButton_->onClick = [this]() {
        machine_->clamp(true);
        update_ui();
    };

    releaseButton_ = new hmi::HmiButton(267, 400, 239, 80, "SOLTAR");
    releaseButton_->setStyle(ui::PANEL, ui::ACCENT, ui::TEXT, ui::MUTED, ui::PANEL2);
    releaseButton_->onClick = [this]() {
        machine_->clamp(false);
        update_ui();
    };

    bendButton_ = new hmi::HmiButton(518, 400, 239, 80, "DOBLAR", "mantener presionado");
    bendButton_->setSubtitleSize(11);
    bendButton_->setStyle(ui::PANEL, ui::AMBER, ui::TEXT, ui::MUTED, ui::PANEL2);
    bendButton_->onPress = [this]() {
        machine_->jog(IMachine::Valve::Forward, true);
        update_ui();
    };
    bendButton_->onRelease = [this](bool) {
        machine_->jog(IMachine::Valve::Forward, false);
        update_ui();
    };

    returnButton_ = new hmi::HmiButton(769, 400, 239, 80, "RETORNAR", "mantener presionado");
    returnButton_->setSubtitleSize(11);
    returnButton_->setStyle(ui::PANEL, ui::AMBER, ui::TEXT, ui::MUTED, ui::PANEL2);
    returnButton_->onPress = [this]() {
        machine_->jog(IMachine::Valve::Return, true);
        update_ui();
    };
    returnButton_->onRelease = [this](bool) {
        machine_->jog(IMachine::Valve::Return, false);
        update_ui();
    };

    autoStartButton_ = new hmi::HmiButton(16, 400, 992, 80, "INICIAR CICLO");
    autoStartButton_->setTitleSize(24);
    autoStartButton_->setStyle(ui::PANEL, ui::GREEN, ui::TEXT, ui::MUTED, ui::PANEL2);
    autoStartButton_->onClick = [this]() {
        machine_->startAutoCycle();
        update_ui();
    };

    operationStatus_ = new hmi::StatusBar(0, 512, kWinW, 88);

    operation_->end();
    operation_->hide();
}

void App::build_recipes() {
    Fl_Group::current(nullptr);
    recipes_ = new Fl_Group(0, 0, kWinW, kWinH);
    recipes_->begin();

    new hmi::Backdrop(0, 0, kWinW, kWinH);
    recipesHeader_ = new hmi::Header(0, 0, kWinW, 64, false, "RECETAS");
    recipesHeader_->setSim(true);
    recipesHeader_->onHome = [this]() { show_screen(Screen::Menu); };

    new hmi::MessagePanel(16, 84, 992, 452, "RECETAS",
                          {"Guardar y cargar ángulos de doblez",
                           "Se implementa en la siguiente versión."},
                          hmi::IconType::Recipes);

    recipes_->end();
    recipes_->hide();
}

void App::build_alarms() {
    Fl_Group::current(nullptr);
    alarms_ = new Fl_Group(0, 0, kWinW, kWinH);
    alarms_->begin();

    new hmi::Backdrop(0, 0, kWinW, kWinH);
    alarmsHeader_ = new hmi::Header(0, 0, kWinW, 64, false, "ALARMAS");
    alarmsHeader_->setSim(true);
    alarmsHeader_->onHome = [this]() { show_screen(Screen::Menu); };

    alarmsMessage_ = new hmi::MessagePanel(
        16, 84, 992, 452, "ALARMAS",
        {"Sin alarmas activas", "Cuando el PIC detecte una alarma aparecerá aquí."},
        hmi::IconType::Alarms);

    alarms_->end();
    alarms_->hide();
}

void App::build_tests() {
    Fl_Group::current(nullptr);
    tests_ = new Fl_Group(0, 0, kWinW, kWinH);
    tests_->begin();

    new hmi::Backdrop(0, 0, kWinW, kWinH);
    testsHeader_ = new hmi::Header(0, 0, kWinW, 64, false, "PRUEBAS");
    testsHeader_->setSim(true);
    testsHeader_->onHome = [this]() { show_screen(Screen::Menu); };

    new hmi::MessagePanel(16, 84, 992, 452, "PRUEBAS",
                          {"Acceso a E/S, encoder y calibración",
                           "PIN correcto. Módulo de pruebas en la siguiente versión."},
                          hmi::IconType::Tests);

    tests_->end();
    tests_->hide();
}

void App::build_keypad() {
    keypad_ = new hmi::KeypadOverlay(0, 0, kWinW, kWinH);
    keypad_->hide();
}

void App::show_screen(Screen screen) {
    screen_ = screen;
    menu_->hide();
    operation_->hide();
    recipes_->hide();
    alarms_->hide();
    tests_->hide();
    switch (screen) {
        case Screen::Menu:      menu_->show(); break;
        case Screen::Operation: operation_->show(); break;
        case Screen::Recipes:   recipes_->show(); break;
        case Screen::Alarms:    alarms_->show(); break;
        case Screen::Tests:     tests_->show(); break;
    }
    update_ui();
    win_->redraw();
}

void App::update_clock_text() {
    const std::time_t now = std::time(nullptr);
    std::tm* local = std::localtime(&now);
    char buf[16];
    if (local) {
        std::strftime(buf, sizeof(buf), "%H:%M", local);
        time_ = buf;
    }
    for (hmi::Header* header : {menuHeader_, operationHeader_, recipesHeader_,
                                alarmsHeader_, testsHeader_}) {
        if (header) header->setTime(time_);
    }
}

void App::refresh_time() {
    update_clock_text();
    Fl::repeat_timeout(1.0, clock_cb, this);
}

void App::open_target_keypad() {
    if (!machine_->canEditTarget() || !keypad_) return;
    hide_current_screen();
    keypad_->open("ÁNGULO OBJETIVO (°)", "", true, 6,
                  "Valor fuera de rango (0.5 a 180°)",
                  [this](const std::string& text) {
                      double value = 0.0;
                      if (!parse_angle(text, value)) return false;
                      if (value < kMinAngle || value > kMaxAngle) return false;
                      machine_->setTarget(value);
                      update_ui();
                      return true;
                  });
}

void App::adjust_target(double delta) {
    if (!machine_->canEditTarget()) return;
    const double target = std::clamp(machine_->targetAngle() + delta, kMinAngle, kMaxAngle);
    machine_->setTarget(target);
    update_ui();
}

void App::request_pin() {
    if (!keypad_) return;
    hide_current_screen();
    keypad_->open("PIN DE MANTENIMIENTO", "", false, 4, "PIN incorrecto",
                  [this](const std::string& text) {
                      if (text == kPin) {
                          show_screen(Screen::Tests);
                          return true;
                      }
                      return false;
                  });
}

void App::hide_current_screen() {
    switch (screen_) {
        case Screen::Menu:      menu_->hide(); break;
        case Screen::Operation: operation_->hide(); break;
        case Screen::Recipes:   recipes_->hide(); break;
        case Screen::Alarms:    alarms_->hide(); break;
        case Screen::Tests:     tests_->hide(); break;
    }
}

void App::tick() {
    const auto now = std::chrono::steady_clock::now();
    double dt = std::chrono::duration<double>(now - lastTick_).count();
    lastTick_ = now;
    if (dt > 1.0) dt = 1.0;
    machine_->update(dt);
    update_ui();
    Fl::repeat_timeout(0.05, tick_cb, this);
}

void App::update_ui() {
    const bool alarm = machine_->hasAlarm();
    const bool autoActive = machine_->autoActive();
    const bool homed = machine_->homed();
    const bool manual = machine_->mode() == IMachine::Mode::Manual;
    const bool clamp = machine_->clampSensor();

    const bool online = sim_mode_ ? true : machine_->linkAlive();
    const char* commText = sim_mode_ ? "SIMULACIÓN" : (online ? "PIC ONLINE" : "PIC OFFLINE");
    const Fl_Color commColor = sim_mode_ ? ui::AMBER : (online ? ui::GREEN : ui::RED);

    for (hmi::Header* header : {menuHeader_, operationHeader_, recipesHeader_,
                                alarmsHeader_, testsHeader_}) {
        if (header) header->setConnection(sim_mode_, online);
    }

    operationStatus_->setItems({
        {"PARO DE EMERGENCIA", "OK", ui::GREEN},
        {"COMUNICACIÓN", commText, commColor},
        {"SENSOR DE PINZA", clamp ? "CERRADA" : "ABIERTA", clamp ? ui::GREEN : ui::AMBER}
    });

    // Estado de la barra superior.
    if (alarm) menuHeader_->setMode("ALARMA", ui::RED);
    else if (autoActive) menuHeader_->setMode("CICLO", ui::GREEN);
    else if (!homed) menuHeader_->setMode("SIN REF.", ui::AMBER);
    else menuHeader_->setMode("LISTO", ui::GREEN);

    if (alarm) operationHeader_->setMode("ALARMA", ui::RED);
    else if (autoActive) operationHeader_->setMode("CICLO", ui::GREEN);
    else if (manual) operationHeader_->setMode("MANUAL", ui::AMBER);
    else operationHeader_->setMode("AUTO", ui::ACCENT);

    tileAlarms_->setBadge(alarm ? 1 : 0, true);

    // Estados inferiores.
    menuStatus_->setItems({
        {"PINZA", clamp ? "CERRADA" : "ABIERTA", clamp ? ui::GREEN : ui::AMBER},
        {"EJE", homed ? "HOME OK" : "SIN REFERENCIA", homed ? ui::GREEN : ui::AMBER},
        {"EMERGENCIA", "OK", ui::GREEN}
    });

    // Datos de operacion.
    anglePanel_->setState(machine_->actualAngle(), machine_->targetAngle(), homed);
    targetField_->setValue(machine_->targetAngle());
    const bool canEdit = machine_->canEditTarget();
    targetField_->setEnabled(canEdit);

    chipClamp_->set(clamp ? "Pinza: CERRADA" : "Pinza: ABIERTA",
                    clamp ? ui::GREEN : ui::AMBER);
    chipHome_->set(homed ? "Home: OK" : "Home: SIN REF.",
                   homed ? ui::GREEN : ui::AMBER);
    std::string valve = "REPOSO";
    Fl_Color valveColor = ui::MUTED;
    if (machine_->valve() == IMachine::Valve::Forward) {
        valve = "DOBLAR";
        valveColor = ui::GREEN;
    } else if (machine_->valve() == IMachine::Valve::Return) {
        valve = "RETORNAR";
        valveColor = ui::GREEN;
    }
    chipValve_->set(("Válvula: " + valve).c_str(), valveColor);

    modeSwitch_->setSelected(manual ? 0 : 1);
    modeSwitch_->setEnabled(machine_->canChangeMode());

    // Visibilidad de los controles de accion.
    if (!homed) {
        homeButton_->show();
        clampButton_->hide();
        releaseButton_->hide();
        bendButton_->hide();
        returnButton_->hide();
        autoStartButton_->hide();
    } else {
        homeButton_->hide();
        if (manual) {
            clampButton_->show();
            releaseButton_->show();
            bendButton_->show();
            returnButton_->show();
            autoStartButton_->hide();
        } else {
            clampButton_->hide();
            releaseButton_->hide();
            bendButton_->hide();
            returnButton_->hide();
            autoStartButton_->show();
        }
    }

    homeButton_->setEnabled(machine_->canHome());
    clampButton_->setEnabled(machine_->canClamp());
    releaseButton_->setEnabled(machine_->canClamp());
    bendButton_->setEnabled(machine_->canJog());
    returnButton_->setEnabled(machine_->canJog());
    stopButton_->setEnabled(true);

    if (autoActive) {
        autoStartButton_->setTitle(("CICLO: " + machine_->cycleText()).c_str());
        autoStartButton_->setEnabled(false);
    } else if (alarm) {
        autoStartButton_->setTitle("ALARMA ACTIVA");
        autoStartButton_->setEnabled(false);
    } else {
        autoStartButton_->setTitle("INICIAR CICLO");
        autoStartButton_->setEnabled(machine_->canStartAuto());
    }

    // Mensaje de alarmas.
    if (alarm) {
        alarmsMessage_->setLines({machine_->alarm(), "Revise la máquina y use PARO DE CICLO."});
    } else {
        alarmsMessage_->setLines({"Sin alarmas activas",
                                  "Cuando el PIC detecte una alarma aparecerá aquí."});
    }

    (void)autoActive;
    (void)screen_;
}

int main(int argc, char** argv) {
    bool fullscreen = false;
    bool sim_mode = true;
    std::string port;
    for (int i = 1; i < argc; ++i) {
        const std::string arg = argv[i];
        if (arg == "--fullscreen") {
            fullscreen = true;
        } else if (arg == "--sim") {
            sim_mode = true;
        } else if (arg == "--serial") {
            sim_mode = false;
            if (i + 1 < argc && argv[i + 1][0] != '-') {
                port = argv[++i];
            }
        }
    }

    if (!sim_mode && port.empty()) {
        std::printf("Buscando PIC en /dev/ttyACM* y /dev/ttyUSB*...\n");
        std::fflush(stdout);
        const std::string found = findPicSerialPort();
        if (!found.empty()) {
            port = found;
            std::printf("PIC encontrado en %s\n", port.c_str());
        } else {
            std::fprintf(stderr,
                         "No se encontro un PIC con heartbeat en /dev/ttyACM* ni /dev/ttyUSB*\n");
            port = "/dev/ttyACM0";
        }
    }

    App app(fullscreen, sim_mode, port);
    return app.run();
}
