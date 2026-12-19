#include "widgets.h"

#include <FL/Fl.H>
#include <FL/fl_draw.H>

#include <algorithm>
#include <cmath>
#include <cstdio>
#include <utility>

namespace hmi {
namespace {

void icon_operation(int cx, int cy) {
    ui::dot(cx, cy, 38, ui::ACCENT);
    fl_color(ui::BG);
    fl_begin_polygon();
    fl_vertex(cx - 10, cy - 20);
    fl_vertex(cx - 10, cy + 20);
    fl_vertex(cx + 24, cy);
    fl_end_polygon();
}

void icon_tests(int cx, int cy) {
    const int offs[3] = {-22, 0, 22};
    const int knobs[3] = {18, -14, 8};
    for (int i = 0; i < 3; ++i) {
        fl_color(ui::MUTED);
        fl_line_style(FL_SOLID, 5);
        fl_line(cx - 34, cy + offs[i], cx + 34, cy + offs[i]);
        fl_line_style(FL_SOLID, 0);
        ui::dot(cx + knobs[i], cy + offs[i], 8, ui::ACCENT);
    }
}

void icon_recipes(int cx, int cy) {
    const int x0 = cx - 32, y0 = cy - 38, w = 64, h = 76;
    ui::roundRect(x0, y0, w, h, 8, 0, ui::ACCENT, 4);
    fl_color(ui::ACCENT);
    fl_line_style(FL_SOLID, 3);
    fl_line(x0 + 17, y0, x0 + 17, y0 + h);
    for (int i = 0; i < 3; ++i) {
        int y = y0 + 20 + i * 15;
        fl_line(x0 + 28, y, x0 + w - 12, y);
    }
    fl_line_style(FL_SOLID, 0);
}

void icon_alarms(int cx, int cy) {
    fl_color(ui::ACCENT);
    fl_begin_polygon();
    fl_vertex(cx - 24, cy + 22);
    fl_vertex(cx - 18, cy + 6);
    fl_vertex(cx - 13, cy - 18);
    fl_vertex(cx - 5, cy - 29);
    fl_vertex(cx + 5, cy - 29);
    fl_vertex(cx + 13, cy - 18);
    fl_vertex(cx + 18, cy + 6);
    fl_vertex(cx + 24, cy + 22);
    fl_end_polygon();
    fl_rectf(cx - 30, cy + 22, 60, 6);
    ui::dot(cx, cy + 35, 7, ui::ACCENT);
}

void draw_icon(IconType icon, int cx, int cy) {
    switch (icon) {
        case IconType::Operation: icon_operation(cx, cy); break;
        case IconType::Tests:     icon_tests(cx, cy); break;
        case IconType::Recipes:   icon_recipes(cx, cy); break;
        case IconType::Alarms:    icon_alarms(cx, cy); break;
    }
}

void draw_lock(int cx, int cy, Fl_Color color) {
    ui::roundRect(cx - 13, cy, 26, 20, 3, color, color, 1);
    fl_color(color);
    fl_line_style(FL_SOLID, 4);
    fl_arc(cx - 9, cy - 16, 18, 16, 0, 180);
    fl_line_style(FL_SOLID, 0);
}

void draw_logo(int x, int y) {
    fl_color(ui::ACCENT);
    fl_line_style(FL_SOLID, 18);
    fl_line_style(FL_SOLID, 7);
    fl_line(x, y + 14, x + 16, y + 14);
    fl_line(x + 16, y + 14, x + 29, y - 2);
    fl_line(x + 29, y - 2, x + 38, y + 6);
    fl_line_style(FL_SOLID, 0);
    ui::dot(x + 1, y + 14, 4, ui::ACCENT);
    ui::dot(x + 38, y + 6, 4, ui::ACCENT);
}

void draw_back_arrow(int x, int y) {
    fl_color(ui::TEXT);
    fl_line_style(FL_SOLID, 4);
    fl_line(x + 22, y, x, y);
    fl_line_style(FL_SOLID, 0);
    fl_begin_polygon();
    fl_vertex(x, y);
    fl_vertex(x + 10, y - 8);
    fl_vertex(x + 10, y + 8);
    fl_end_polygon();
}

std::string format_angle(double value) {
    char buf[32];
    std::snprintf(buf, sizeof(buf), "%.1f°", value);
    return buf;
}

std::string format_target(double value) {
    char buf[32];
    std::snprintf(buf, sizeof(buf), "%05.1f°", value);
    return buf;
}

} // namespace

void Backdrop::draw() {
    fl_color(ui::BG);
    fl_rectf(x(), y(), w(), h());
}

// ---------------------------------------------------------------------------
// HmiButton
// ---------------------------------------------------------------------------

HmiButton::HmiButton(int x, int y, int w, int h, const std::string& title,
                     const std::string& subtitle)
    : Fl_Widget(x, y, w, h, nullptr), title_(title), subtitle_(subtitle) {}

void HmiButton::setTitle(const std::string& title) {
    if (title_ == title) return;
    title_ = title;
    redraw();
}

void HmiButton::setSubtitle(const std::string& subtitle) {
    if (subtitle_ == subtitle) return;
    subtitle_ = subtitle;
    redraw();
}

void HmiButton::setEnabled(bool enabled) {
    if (enabled_ == enabled) return;
    enabled_ = enabled;
    if (!enabled_) pressed_ = false;
    redraw();
}

void HmiButton::setStyle(Fl_Color fill, Fl_Color outline, Fl_Color text,
                         Fl_Color subtitle, Fl_Color pressedFill) {
    fill_ = fill;
    outline_ = outline;
    textColor_ = text;
    subtitleColor_ = subtitle;
    pressedFill_ = pressedFill;
    redraw();
}

bool HmiButton::insideEvent() const {
    const int ex = Fl::event_x();
    const int ey = Fl::event_y();
    return ex >= x() && ex < x() + w() && ey >= y() && ey < y() + h();
}

void HmiButton::draw() {
    fl_push_clip(x(), y(), w(), h());
    Fl_Color fill = fill_;
    Fl_Color outline = outline_;
    Fl_Color text = textColor_;
    Fl_Color sub = subtitleColor_;
    if (!enabled_) {
        fill = ui::PANEL;
        outline = ui::BORDER;
        text = ui::MUTED;
        sub = ui::MUTED;
    } else if (pressed_) {
        fill = pressedFill_;
    }
    ui::roundRect(x(), y(), w(), h(), 14, fill, outline, 2);
    const int cx = x() + w() / 2;
    const int cy = y() + h() / 2;
    if (subtitle_.empty()) {
        ui::textCenter(cx, cy, title_.c_str(), titleSize_, text, true);
    } else {
        ui::textCenter(cx, cy - 12, title_.c_str(), titleSize_, text, true);
        ui::textCenter(cx, cy + 16, subtitle_.c_str(), subtitleSize_, sub, false);
    }
    fl_pop_clip();
}

int HmiButton::handle(int event) {
    // Si el boton quedo presionado y se deshabilita (por ejemplo, por un
    // interlock), aun debemos recibir el release para detener la accion.
    if (event == FL_RELEASE && pressed_) {
        const bool inside = insideEvent();
        pressed_ = false;
        redraw();
        if (onRelease) onRelease(inside);
        if (inside && enabled_ && onClick) onClick();
        return 1;
    }
    if (!enabled_) return 0;
    switch (event) {
        case FL_PUSH:
            if (Fl::event_button() == FL_LEFT_MOUSE) {
                pressed_ = true;
                redraw();
                if (onPress) onPress();
                return 1;
            }
            return 0;
        case FL_DRAG:
        case FL_MOVE:
            return pressed_ ? 1 : 0;
        case FL_RELEASE:
            return 0;
        default:
            return 0;
    }
}

// ---------------------------------------------------------------------------
// Tile
// ---------------------------------------------------------------------------

Tile::Tile(int x, int y, int w, int h, const std::string& title,
           const std::string& subtitle, IconType icon, bool accent, bool lock)
    : Fl_Widget(x, y, w, h, nullptr), title_(title), subtitle_(subtitle),
      icon_(icon), accent_(accent), lock_(lock) {}

void Tile::setBadge(int count, bool visible) {
    if (badge_ == count && showBadge_ == visible) return;
    badge_ = count;
    showBadge_ = visible;
    redraw();
}

void Tile::draw() {
    fl_push_clip(x(), y(), w(), h());
    const Fl_Color fill = pressed_ ? ui::PANEL2 : (accent_ ? ui::TEAL_TILE : ui::PANEL);
    ui::roundRect(x(), y(), w(), h(), 16, fill, accent_ ? ui::ACCENT : ui::BORDER, 2);
    draw_icon(icon_, x() + 64, y() + h() / 2);
    ui::textLeft(x() + 128, y() + h() / 2 - 17, title_.c_str(), 29, ui::TEXT, true);
    ui::textLeft(x() + 128, y() + h() / 2 + 21, subtitle_.c_str(), 16, ui::MUTED);

    if (showBadge_) {
        const int bx = x() + w() - 42;
        const int by = y() + 38;
        ui::dot(bx, by, 17, badge_ > 0 ? ui::RED : ui::PANEL2);
        char buf[16];
        std::snprintf(buf, sizeof(buf), "%d", badge_);
        ui::textCenter(bx, by, buf, 16, ui::TEXT, true);
    }
    if (lock_) draw_lock(x() + w() - 36, y() + 24, ui::AMBER);
    fl_pop_clip();
}

int Tile::handle(int event) {
    switch (event) {
        case FL_PUSH:
            if (Fl::event_button() == FL_LEFT_MOUSE) {
                pressed_ = true;
                redraw();
                return 1;
            }
            return 0;
        case FL_DRAG:
        case FL_MOVE:
            return pressed_ ? 1 : 0;
        case FL_RELEASE: {
            if (!pressed_) return 0;
            pressed_ = false;
            const int ex = Fl::event_x();
            const int ey = Fl::event_y();
            const bool inside = ex >= x() && ex < x() + w() && ey >= y() && ey < y() + h();
            redraw();
            if (inside && onClick) onClick();
            return 1;
        }
        default:
            return 0;
    }
}

// ---------------------------------------------------------------------------
// Header
// ---------------------------------------------------------------------------

Header::Header(int x, int y, int w, int h, bool menuStyle, const std::string& title)
    : Fl_Widget(x, y, w, h, nullptr), menuStyle_(menuStyle), back_(!menuStyle),
      title_(title) {}

void Header::setMode(const std::string& modeText, Fl_Color dotColor) {
    if (modeText_ == modeText && modeColor_ == dotColor) return;
    modeText_ = modeText;
    modeColor_ = dotColor;
    redraw();
}

void Header::setTime(const std::string& time) {
    if (time_ == time) return;
    time_ = time;
    redraw();
}

void Header::draw() {
    fl_push_clip(x(), y(), w(), h());
    fl_color(ui::PANEL);
    fl_rectf(x(), y(), w(), h());
    fl_color(ui::BORDER);
    fl_line(x(), y() + h() - 1, x() + w(), y() + h() - 1);

    if (menuStyle_) {
        draw_logo(x() + 20, y() + 32);
        ui::textLeft(x() + 108, y() + 32, title_.c_str(), 26, ui::TEXT, true);
    } else {
        draw_back_arrow(x() + 22, y() + 32);
        ui::textLeft(x() + 52, y() + 32, "Inicio", 17, ui::MUTED);
        ui::textCenter(x() + w() / 2, y() + 32, title_.c_str(), 27, ui::TEXT, true);
    }

    // Reloj alineado a la derecha.
    ui::textRight(x() + w() - 16, y() + 32, time_.c_str(), 17, ui::MUTED);

    // Chip de enlace: SIM / PIC / PIC OFF.
    const int simX = x() + w() - 240;
    const int chipY = y() + 16;
    ui::roundRect(simX, chipY, 112, 32, 16, ui::CHIP, 0, 0);
    const char* linkText;
    Fl_Color linkColor;
    if (sim_) {
        linkText = "SIM";
        linkColor = ui::AMBER;
    } else if (online_) {
        linkText = "PIC";
        linkColor = ui::GREEN;
    } else {
        linkText = "PIC OFF";
        linkColor = ui::RED;
    }
    ui::dot(simX + 18, chipY + 16, 5, linkColor);
    ui::textLeft(simX + 30, chipY + 16, linkText, 16, ui::TEXT, true);

    // Chip de estado/modo.
    if (!modeText_.empty()) {
        const int modeX = x() + w() - 378;
        ui::roundRect(modeX, chipY, 126, 32, 16, ui::CHIP, 0, 0);
        ui::dot(modeX + 18, chipY + 16, 5, modeColor_);
        ui::textLeft(modeX + 30, chipY + 16, modeText_.c_str(), 16, ui::TEXT, true);
    }
    fl_pop_clip();
}

int Header::handle(int event) {
    if (!back_) return 0;
    const int ex = Fl::event_x();
    const int ey = Fl::event_y();
    const bool inBack = ex >= x() && ex < x() + 150 && ey >= y() && ey < y() + h();
    if (event == FL_PUSH && inBack) return 1;
    if (event == FL_RELEASE && inBack) {
        if (onHome) onHome();
        return 1;
    }
    return 0;
}

// ---------------------------------------------------------------------------
// StatusBar
// ---------------------------------------------------------------------------

void StatusBar::setItems(const std::vector<StatusItem>& items) {
    if (items_.size() == items.size()) {
        bool same = true;
        for (size_t i = 0; i < items.size(); ++i) {
            if (items_[i].label != items[i].label ||
                items_[i].value != items[i].value ||
                items_[i].color != items[i].color) {
                same = false;
                break;
            }
        }
        if (same) return;
    }
    items_ = items;
    redraw();
}

void StatusBar::draw() {
    fl_push_clip(x(), y(), w(), h());
    fl_color(ui::PANEL);
    fl_rectf(x(), y(), w(), h());
    fl_color(ui::BORDER);
    fl_line(x(), y(), x() + w(), y());

    if (!items_.empty()) {
        const int n = static_cast<int>(items_.size());
        const int colW = w() / n;
        const int cy = y() + h() / 2;
        for (int i = 0; i < n; ++i) {
            const int cx = x() + 18 + i * colW;
            fl_color(items_[i].color);
            fl_rectf(cx, cy - 12, 4, 24);
            ui::textLeft(cx + 14, cy - 10, items_[i].label.c_str(), 13, ui::MUTED);
            ui::textLeft(cx + 14, cy + 10, items_[i].value.c_str(), 16, ui::TEXT, true);
        }
    }
    fl_pop_clip();
}

// ---------------------------------------------------------------------------
// AnglePanel
// ---------------------------------------------------------------------------

void AnglePanel::setState(double actual, double target, bool homed) {
    if (std::fabs(actual_ - actual) < 0.001 &&
        std::fabs(target_ - target) < 0.001 && homed_ == homed) {
        return;
    }
    actual_ = actual;
    target_ = target;
    homed_ = homed;
    redraw();
}

void AnglePanel::draw() {
    fl_push_clip(x(), y(), w(), h());
    ui::roundRect(x(), y(), w(), h(), 16, ui::PANEL, ui::BORDER, 2);
    ui::textLeft(x() + 22, y() + 16, "ÁNGULO ACTUAL", 14, ui::MUTED);

    if (homed_) {
        ui::textLeft(x() + 22, y() + 108, format_angle(actual_).c_str(), 94,
                     ui::TEXT, true);
    } else {
        ui::textLeft(x() + 22, y() + 108, "SIN REFERENCIA", 38, ui::MUTED, true);
    }

    const int barX = x() + 22;
    const int barY = y() + 188;
    const int barW = w() - 44;
    ui::roundRect(barX, barY, barW, 14, 7, ui::PANEL2, 0, 0);
    if (homed_) {
        const double frac = std::clamp(actual_ / 180.0, 0.0, 1.0);
        const int fillW = static_cast<int>(std::lround(barW * frac));
        if (fillW > 0) ui::fillRoundRect(barX, barY, fillW, 14, 7, ui::ACCENT);
    }
    const double targetFrac = std::clamp(target_ / 180.0, 0.0, 1.0);
    const int markerX = barX + static_cast<int>(std::lround(barW * targetFrac));
    fl_color(ui::AMBER);
    fl_line_style(FL_SOLID, 4);
    fl_line(markerX, barY - 6, markerX, barY + 22);
    fl_line_style(FL_SOLID, 0);

    ui::textLeft(barX, y() + 216, "0°", 13, ui::MUTED);
    ui::textRight(barX + barW, y() + 216, "180°", 13, ui::MUTED);
    fl_pop_clip();
}

// ---------------------------------------------------------------------------
// TargetField
// ---------------------------------------------------------------------------

void TargetField::draw() {
    fl_push_clip(x(), y(), w(), h());
    ui::roundRect(x(), y(), w(), h(), 16, ui::PANEL, ui::BORDER, 2);
    ui::textLeft(x() + 22, y() + 16, "OBJETIVO", 15, ui::MUTED);

    const int fx = x() + 22;
    const int fy = y() + 40;
    const int fw = 280;
    const int fh = 74;
    ui::roundRect(fx, fy, fw, fh, 10, ui::DARK,
                  enabled_ ? ui::ACCENT : ui::BORDER, 2);
    ui::textLeft(fx + 18, fy + fh / 2, format_target(target_).c_str(), 53,
                 enabled_ ? ui::TEXT : ui::MUTED, true);
    ui::textLeft(x() + 22, y() + 128, "Paso 1°", 13, ui::MUTED);

    // Los botones - / + se dibujan dentro de este mismo widget. Antes eran
    // widgets separados encima del campo; al redibujarse el campo se borraba
    // el boton que no estaba presionado. Un solo widget evita ese traslape.
    const auto drawStep = [this](int bx, const char* label, int code) {
        const bool pressed = (pressed_ == code);
        Fl_Color fill = !enabled_ ? ui::PANEL : (pressed ? ui::ACCENT_DARK : ui::PANEL2);
        Fl_Color text = enabled_ ? ui::TEXT : ui::DISABLED;
        ui::roundRect(bx, y() + 40, 64, 74, 14, fill, ui::BORDER, 2);
        ui::textCenter(bx + 32, y() + 77, label, 38, text, true);
    };
    drawStep(x() + 316, "-", 2);
    drawStep(x() + 392, "+", 3);
    fl_pop_clip();
}

int TargetField::hitTest(int mx, int my) const {
    if (my < y() + 40 || my >= y() + 114) return 0;
    if (mx >= x() + 22 && mx < x() + 302) return 1;
    if (mx >= x() + 316 && mx < x() + 380) return 2;
    if (mx >= x() + 392 && mx < x() + 456) return 3;
    return 0;
}

int TargetField::handle(int event) {
    if (event == FL_PUSH) {
        if (!enabled_ || Fl::event_button() != FL_LEFT_MOUSE) return 0;
        const int hit = hitTest(Fl::event_x(), Fl::event_y());
        if (hit != 0) {
            pressed_ = hit;
            redraw();
            return 1;
        }
        return 0;
    }
    if (event == FL_DRAG) {
        return pressed_ ? 1 : 0;
    }
    if (event == FL_RELEASE) {
        if (pressed_ == 0) return 0;
        const int was = pressed_;
        const int hit = hitTest(Fl::event_x(), Fl::event_y());
        pressed_ = 0;
        redraw();
        if (enabled_ && hit == was) {
            if (was == 1) {
                if (onClickField) onClickField();
            } else if (was == 2) {
                if (onAdjust) onAdjust(-1);
            } else if (was == 3) {
                if (onAdjust) onAdjust(1);
            }
        }
        return 1;
    }
    return 0;
}

// ---------------------------------------------------------------------------
// Chip
// ---------------------------------------------------------------------------

Chip::Chip(int x, int y, int w, int h, const std::string& text, Fl_Color dotColor)
    : Fl_Widget(x, y, w, h, nullptr), text_(text), dotColor_(dotColor) {}

void Chip::set(const std::string& text, Fl_Color dotColor) {
    if (text_ == text && dotColor_ == dotColor) return;
    text_ = text;
    dotColor_ = dotColor;
    redraw();
}

void Chip::draw() {
    fl_push_clip(x(), y(), w(), h());
    ui::roundRect(x(), y(), w(), h(), 14, ui::CHIP, 0, 0);
    const int cy = y() + h() / 2;
    ui::dot(x() + 18, cy, 5, dotColor_);
    ui::textLeft(x() + 30, cy, text_.c_str(), 13, ui::TEXT, true);
    fl_pop_clip();
}

// ---------------------------------------------------------------------------
// ModeSwitch
// ---------------------------------------------------------------------------

void ModeSwitch::setSelected(int index) {
    if (selected_ == index) return;
    selected_ = index;
    redraw();
}

void ModeSwitch::setEnabled(bool enabled) {
    if (enabled_ == enabled) return;
    enabled_ = enabled;
    if (!enabled_) pressed_ = false;
    redraw();
}

void ModeSwitch::draw() {
    fl_push_clip(x(), y(), w(), h());
    const int gap = 6;
    const int half = (w() - gap) / 2;
    const int x0 = x();
    const int x1 = x() + half + gap;
    const int w1 = w() - half - gap;
    const char* labels[2] = {"MANUAL", "AUTOMÁTICO"};

    for (int i = 0; i < 2; ++i) {
        const int bx = (i == 0) ? x0 : x1;
        const int bw = (i == 0) ? half : w1;
        const bool selected = (selected_ == i);
        Fl_Color fill = selected ? ui::ACCENT : ui::PANEL;
        Fl_Color outline = selected ? ui::ACCENT : ui::BORDER;
        Fl_Color text = selected ? ui::DARK : (enabled_ ? ui::MUTED : ui::DISABLED);
        if (!enabled_) {
            if (selected) {
                fill = ui::ACCENT_DARK;
                outline = ui::ACCENT_DARK;
                text = ui::MUTED;
            } else {
                fill = ui::PANEL;
                outline = ui::BORDER;
                text = ui::DISABLED;
            }
        }
        ui::roundRect(bx, y(), bw, h(), 12, fill, outline, 2);
        ui::textCenter(bx + bw / 2, y() + h() / 2, labels[i], 16, text, true);
    }
    fl_pop_clip();
}

int ModeSwitch::handle(int event) {
    if (!enabled_) return 0;
    const int gap = 6;
    const int half = (w() - gap) / 2;
    const int x0 = x();
    const int x1 = x() + half + gap;
    const int w1 = w() - half - gap;
    if (event == FL_PUSH) {
        if (Fl::event_button() != FL_LEFT_MOUSE) return 0;
        const int mx = Fl::event_x();
        const int my = Fl::event_y();
        if (my < y() || my >= y() + h()) return 0;
        if (mx >= x0 && mx < x0 + half) {
            pressed_ = true;
            pressedIndex_ = 0;
            return 1;
        }
        if (mx >= x1 && mx < x1 + w1) {
            pressed_ = true;
            pressedIndex_ = 1;
            return 1;
        }
        return 0;
    }
    if (event == FL_RELEASE) {
        if (!pressed_) return 0;
        const int mx = Fl::event_x();
        const int my = Fl::event_y();
        const int index = (mx >= x0 && mx < x0 + half) ? 0 :
                          (mx >= x1 && mx < x1 + w1) ? 1 : -1;
        const bool insideY = my >= y() && my < y() + h();
        const int pressedIndex = pressedIndex_;
        pressed_ = false;
        pressedIndex_ = -1;
        if (insideY && index == pressedIndex && index >= 0) {
            if (onChange) onChange(index);
            return 1;
        }
        return 1;
    }
    return 0;
}

// ---------------------------------------------------------------------------
// MessagePanel
// ---------------------------------------------------------------------------

MessagePanel::MessagePanel(int x, int y, int w, int h, const std::string& title,
                           const std::vector<std::string>& lines, IconType icon)
    : Fl_Widget(x, y, w, h, nullptr), title_(title), lines_(lines), icon_(icon) {}

void MessagePanel::draw() {
    fl_push_clip(x(), y(), w(), h());
    ui::roundRect(x(), y(), w(), h(), 16, ui::PANEL, ui::BORDER, 2);
    const int cx = x() + w() / 2;
    draw_icon(icon_, cx, y() + 76);
    ui::textCenter(cx, y() + 148, title_.c_str(), 30, ui::TEXT, true);
    int lineY = y() + 198;
    for (const std::string& line : lines_) {
        ui::textCenter(cx, lineY, line.c_str(), 17, ui::MUTED);
        lineY += 30;
    }
    fl_pop_clip();
}

// ---------------------------------------------------------------------------
// KeypadOverlay
// ---------------------------------------------------------------------------

void KeypadOverlay::open(const std::string& title, const std::string& initial,
                         bool decimal, int maxLen, const std::string& errorText,
                         std::function<bool(const std::string&)> onAccept) {
    title_ = title;
    input_ = initial;
    decimal_ = decimal;
    maxLen_ = maxLen;
    errorText_ = errorText;
    onAccept_ = std::move(onAccept);
    error_ = false;
    active_ = true;
    show();
    take_focus();
    Fl::focus(this);
    redraw();
}

void KeypadOverlay::close() {
    if (!active_) return;
    active_ = false;
    error_ = false;
    hide();
    if (Fl::focus() == this) Fl::focus(nullptr);
    redraw();
    if (onClose) onClose();
}

void KeypadOverlay::accept() {
    if (input_.empty()) {
        error_ = true;
        redraw();
        return;
    }
    if (onAccept_ && onAccept_(input_)) {
        close();
    } else {
        error_ = true;
        redraw();
    }
}

void KeypadOverlay::backspace() {
    if (input_.empty()) return;
    input_.pop_back();
    error_ = false;
    redraw();
}

void KeypadOverlay::pressChar(char c) {
    if (static_cast<int>(input_.size()) >= maxLen_) return;
    if (c == '.') {
        if (!decimal_) return;
        if (input_.find('.') != std::string::npos) return;
        if (input_.empty()) input_ = "0";
    }
    input_.push_back(c);
    error_ = false;
    redraw();
}

void KeypadOverlay::drawKey(int x, int y, int w, int h, const char* label,
                            bool primary, bool dim) {
    const bool longLabel = std::char_traits<char>::length(label) > 2;
    Fl_Color fill = primary ? ui::ACCENT : ui::CHIP;
    Fl_Color outline = primary ? ui::ACCENT : ui::BORDER;
    Fl_Color text = primary ? ui::DARK : ui::TEXT;
    if (dim) {
        fill = ui::PANEL;
        outline = ui::BORDER;
        text = ui::DISABLED;
    }
    ui::roundRect(x, y, w, h, 10, fill, outline, 2);
    const int size = longLabel ? 13 : 24;
    ui::textCenter(x + w / 2, y + h / 2, label, size, text, true);
}

bool KeypadOverlay::inKey(int mx, int my, int x, int y, int w, int h) const {
    return mx >= x && mx < x + w && my >= y && my < y + h;
}

void KeypadOverlay::draw() {
    if (!active_) return;
    fl_push_clip(x(), y(), w(), h());
    fl_color(ui::BG);
    fl_rectf(x(), y(), w(), h());

    const int pw = 500;
    const int ph = 520;
    const int px = x() + (w() - pw) / 2;
    const int py = y() + (h() - ph) / 2;
    ui::roundRect(px, py, pw, ph, 18, ui::PANEL, ui::BORDER, 2);
    ui::textCenter(px + pw / 2, py + 26, title_.c_str(), 22, ui::TEXT, true);

    const int dx = px + 35;
    const int dy = py + 54;
    const int dw = pw - 70;
    const int dh = 68;
    ui::roundRect(dx, dy, dw, dh, 10, ui::DARK, error_ ? ui::RED : ui::ACCENT, 2);
    if (input_.empty()) {
        fl_color(ui::ACCENT);
        fl_rectf(dx + dw / 2 - 2, dy + dh / 2 - 18, 3, 36);
    } else {
        ui::textCenter(dx + dw / 2, dy + dh / 2, input_.c_str(), 40, ui::TEXT, true);
    }
    if (error_) {
        ui::textCenter(px + pw / 2, dy + dh + 18, errorText_.c_str(), 14, ui::RED, true);
    }

    const int x0 = px + 35;
    const int keyW = 100;
    const int keyGap = 10;
    const int keyH = 64;
    const int y0 = py + 160;
    const int rowGap = 10;
    const char* rows[3][4] = {
        {"7", "8", "9", "BORRAR"},
        {"4", "5", "6", "0"},
        {"1", "2", "3", "."}
    };
    for (int r = 0; r < 3; ++r) {
        for (int c = 0; c < 4; ++c) {
            const int kx = x0 + c * (keyW + keyGap);
            const int ky = y0 + r * (keyH + rowGap);
            bool dim = false;
            if (rows[r][c][0] == '.' && !decimal_) dim = true;
            drawKey(kx, ky, keyW, keyH, rows[r][c], false, dim);
        }
    }
    const int yFinal = y0 + 3 * (keyH + rowGap);
    const int bigW = 210;
    drawKey(x0, yFinal, bigW, keyH, "CANCELAR", false, false);
    drawKey(x0 + bigW + 10, yFinal, bigW, keyH, "ACEPTAR", true, false);
    fl_pop_clip();
}

void KeypadOverlay::handleClick(int mx, int my) {
    const int pw = 500;
    const int ph = 520;
    const int px = x() + (w() - pw) / 2;
    const int py = y() + (h() - ph) / 2;
    const int x0 = px + 35;
    const int keyW = 100;
    const int keyGap = 10;
    const int keyH = 64;
    const int y0 = py + 160;
    const int rowGap = 10;
    const char* rows[3][4] = {
        {"7", "8", "9", "BORRAR"},
        {"4", "5", "6", "0"},
        {"1", "2", "3", "."}
    };
    for (int r = 0; r < 3; ++r) {
        for (int c = 0; c < 4; ++c) {
            const int kx = x0 + c * (keyW + keyGap);
            const int ky = y0 + r * (keyH + rowGap);
            if (!inKey(mx, my, kx, ky, keyW, keyH)) continue;
            const char* label = rows[r][c];
            if (label[0] == 'B') {
                backspace();
            } else if (label[0] == '.') {
                if (decimal_) pressChar('.');
            } else {
                pressChar(label[0]);
            }
            return;
        }
    }
    const int yFinal = y0 + 3 * (keyH + rowGap);
    const int bigW = 210;
    if (inKey(mx, my, x0, yFinal, bigW, keyH)) {
        close();
        return;
    }
    if (inKey(mx, my, x0 + bigW + 10, yFinal, bigW, keyH)) {
        accept();
    }
}

void KeypadOverlay::handleKey(int key) {
    if (key >= '0' && key <= '9') {
        pressChar(static_cast<char>(key));
    } else if (key == '.' && decimal_) {
        pressChar('.');
    } else if (key == FL_BackSpace) {
        backspace();
    } else if (key == FL_Enter) {
        accept();
    } else if (key == FL_Escape) {
        close();
    }
}

int KeypadOverlay::handle(int event) {
    if (!active_) return 0;
    switch (event) {
        case FL_PUSH:
            if (Fl::event_button() == FL_LEFT_MOUSE) {
                handleClick(Fl::event_x(), Fl::event_y());
                return 1;
            }
            return 1;
        case FL_KEYBOARD:
            handleKey(Fl::event_key());
            return 1;
        case FL_RELEASE:
        case FL_DRAG:
        case FL_MOVE:
            return 1;
        case FL_FOCUS:
        case FL_UNFOCUS:
            return 1;
        default:
            return 1;
    }
}

} // namespace hmi
