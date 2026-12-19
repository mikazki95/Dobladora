#pragma once

#include <FL/Fl.H>
#include <FL/Fl_Widget.H>

#include <functional>
#include <string>
#include <vector>

#include "theme.h"

namespace hmi {

enum class IconType { Operation, Tests, Recipes, Alarms };

// Fondo de una pantalla (pinta el color base; se usa como primer hijo).
class Backdrop : public Fl_Widget {
public:
    Backdrop(int x, int y, int w, int h) : Fl_Widget(x, y, w, h) {}
protected:
    void draw() override;
};

// Boton táctil con aspecto plano y feedback al presionar.
class HmiButton : public Fl_Widget {
public:
    HmiButton(int x, int y, int w, int h, const std::string& title,
              const std::string& subtitle = "");

    void setTitle(const std::string& title);
    void setSubtitle(const std::string& subtitle);
    void setEnabled(bool enabled);
    bool enabled() const { return enabled_; }
    void setTitleSize(int size) { titleSize_ = size; redraw(); }
    void setSubtitleSize(int size) { subtitleSize_ = size; redraw(); }
    void setStyle(Fl_Color fill, Fl_Color outline, Fl_Color text,
                  Fl_Color subtitle, Fl_Color pressedFill);

    std::function<void()> onClick;
    std::function<void()> onPress;
    std::function<void(bool)> onRelease;

protected:
    void draw() override;
    int handle(int event) override;

private:
    bool insideEvent() const;

    std::string title_;
    std::string subtitle_;
    bool enabled_ = true;
    bool pressed_ = false;
    int titleSize_ = 20;
    int subtitleSize_ = 12;
    Fl_Color fill_ = ui::PANEL;
    Fl_Color outline_ = ui::ACCENT;
    Fl_Color textColor_ = ui::TEXT;
    Fl_Color subtitleColor_ = ui::MUTED;
    Fl_Color pressedFill_ = ui::PANEL2;
};

// Mosaico del menu principal.
class Tile : public Fl_Widget {
public:
    Tile(int x, int y, int w, int h, const std::string& title,
         const std::string& subtitle, IconType icon, bool accent = false,
         bool lock = false);

    void setBadge(int count, bool visible);
    std::function<void()> onClick;

protected:
    void draw() override;
    int handle(int event) override;

private:
    std::string title_;
    std::string subtitle_;
    IconType icon_;
    bool accent_;
    bool lock_;
    bool showBadge_ = false;
    int badge_ = 0;
    bool pressed_ = false;
};

// Barra superior con titulo, chip de estado/modo, chip de simulacion y reloj.
class Header : public Fl_Widget {
public:
    Header(int x, int y, int w, int h, bool menuStyle, const std::string& title);

    void setMode(const std::string& modeText, Fl_Color dotColor);
    void setTime(const std::string& time);
    void setSim(bool simulated) { setConnection(simulated, true); }
    void setConnection(bool simulated, bool online) {
        if (sim_ == simulated && online_ == online) return;
        sim_ = simulated;
        online_ = online;
        redraw();
    }

    std::function<void()> onHome;

protected:
    void draw() override;
    int handle(int event) override;

private:
    bool menuStyle_;
    bool back_;
    std::string title_;
    std::string modeText_;
    Fl_Color modeColor_ = ui::AMBER;
    std::string time_ = "--:--";
    bool sim_ = true;
    bool online_ = true;
};

struct StatusItem {
    std::string label;
    std::string value;
    Fl_Color color;
};

// Barra inferior de estados.
class StatusBar : public Fl_Widget {
public:
    StatusBar(int x, int y, int w, int h) : Fl_Widget(x, y, w, h) {}
    void setItems(const std::vector<StatusItem>& items);
protected:
    void draw() override;
private:
    std::vector<StatusItem> items_;
};

// Tarjeta del angulo actual con barra de progreso y marca de objetivo.
class AnglePanel : public Fl_Widget {
public:
    AnglePanel(int x, int y, int w, int h) : Fl_Widget(x, y, w, h) {}
    void setState(double actual, double target, bool homed);
protected:
    void draw() override;
private:
    double actual_ = 0.0;
    double target_ = 90.0;
    bool homed_ = false;
};

// Tarjeta de objetivo; el campo es clicable para abrir el teclado numerico.
class TargetField : public Fl_Widget {
public:
    TargetField(int x, int y, int w, int h) : Fl_Widget(x, y, w, h) {}
    void setValue(double target) {
        if (std::fabs(target_ - target) < 0.001) return;
        target_ = target;
        redraw();
    }
    void setEnabled(bool enabled) {
        if (enabled_ == enabled) return;
        enabled_ = enabled;
        if (!enabled_) pressed_ = 0;
        redraw();
    }
    std::function<void()> onClickField;
    std::function<void(int)> onAdjust;
protected:
    void draw() override;
    int handle(int event) override;
private:
    int hitTest(int mx, int my) const;

    double target_ = 90.0;
    bool enabled_ = true;
    int pressed_ = 0; // 1 = campo, 2 = menos, 3 = mas
};

// Chip redondeado con punto de color y texto.
class Chip : public Fl_Widget {
public:
    Chip(int x, int y, int w, int h, const std::string& text, Fl_Color dotColor);
    void set(const std::string& text, Fl_Color dotColor);
protected:
    void draw() override;
private:
    std::string text_;
    Fl_Color dotColor_;
};

// Control segmentado Manual / Automatico.
class ModeSwitch : public Fl_Widget {
public:
    ModeSwitch(int x, int y, int w, int h) : Fl_Widget(x, y, w, h) {}
    void setSelected(int index);
    void setEnabled(bool enabled);
    std::function<void(int)> onChange;
protected:
    void draw() override;
    int handle(int event) override;
private:
    int selected_ = 0;
    bool enabled_ = true;
    bool pressed_ = false;
    int pressedIndex_ = -1;
};

// Panel de mensaje (pantallas que aun no existen).
class MessagePanel : public Fl_Widget {
public:
    MessagePanel(int x, int y, int w, int h, const std::string& title,
                 const std::vector<std::string>& lines, IconType icon);
    void setTitle(const std::string& title) { title_ = title; redraw(); }
    void setLines(const std::vector<std::string>& lines) { lines_ = lines; redraw(); }
protected:
    void draw() override;
private:
    std::string title_;
    std::vector<std::string> lines_;
    IconType icon_;
};

// Teclado numerico modal para editar el angulo o pedir el PIN.
class KeypadOverlay : public Fl_Widget {
public:
    KeypadOverlay(int x, int y, int w, int h) : Fl_Widget(x, y, w, h) {}
    void open(const std::string& title, const std::string& initial, bool decimal,
              int maxLen, const std::string& errorText,
              std::function<bool(const std::string&)> onAccept);
    void close();
    bool isOpen() const { return active_; }
    std::function<void()> onClose;
protected:
    void draw() override;
    int handle(int event) override;
private:
    void handleClick(int mx, int my);
    void handleKey(int key);
    void drawKey(int x, int y, int w, int h, const char* label, bool primary = false,
                 bool dim = false);
    void pressChar(char c);
    void backspace();
    void accept();
    bool inKey(int mx, int my, int x, int y, int w, int h) const;

    std::function<bool(const std::string&)> onAccept_;
    std::string title_;
    std::string input_;
    std::string errorText_;
    bool decimal_ = true;
    int maxLen_ = 6;
    bool active_ = false;
    bool error_ = false;
};

} // namespace hmi
