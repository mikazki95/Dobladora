#pragma once

#include <FL/Fl.H>
#include <FL/fl_draw.H>

#include <algorithm>
#include <cmath>
#include <string>

namespace ui {

inline const Fl_Color BG = fl_rgb_color(14, 20, 27);
inline const Fl_Color PANEL = fl_rgb_color(22, 33, 45);
inline const Fl_Color PANEL2 = fl_rgb_color(27, 41, 55);
inline const Fl_Color DARK = fl_rgb_color(10, 16, 22);
inline const Fl_Color BORDER = fl_rgb_color(48, 67, 88);
inline const Fl_Color TEXT = fl_rgb_color(240, 245, 250);
inline const Fl_Color MUTED = fl_rgb_color(145, 162, 180);
inline const Fl_Color ACCENT = fl_rgb_color(0, 184, 212);
inline const Fl_Color ACCENT_DARK = fl_rgb_color(0, 120, 140);
inline const Fl_Color GREEN = fl_rgb_color(46, 204, 113);
inline const Fl_Color AMBER = fl_rgb_color(245, 166, 35);
inline const Fl_Color RED = fl_rgb_color(231, 76, 60);
inline const Fl_Color RED_DARK = fl_rgb_color(92, 33, 36);
inline const Fl_Color CHIP = fl_rgb_color(17, 27, 37);
inline const Fl_Color TEAL_TILE = fl_rgb_color(17, 44, 54);
inline const Fl_Color DISABLED = fl_rgb_color(68, 82, 98);

inline void fillRoundRect(int x, int y, int w, int h, int r, Fl_Color c) {
    if (w <= 0 || h <= 0) return;
    r = std::max(0, std::min(r, std::min(w, h) / 2));
    fl_color(c);
    if (r == 0) {
        fl_rectf(x, y, w, h);
        return;
    }
    fl_rectf(x + r, y, w - 2 * r, h);
    fl_rectf(x, y + r, w, h - 2 * r);
    fl_pie(x, y, 2 * r, 2 * r, 90, 180);
    fl_pie(x + w - 2 * r, y, 2 * r, 2 * r, 0, 90);
    fl_pie(x + w - 2 * r, y + h - 2 * r, 2 * r, 2 * r, 270, 360);
    fl_pie(x, y + h - 2 * r, 2 * r, 2 * r, 180, 270);
}

inline void roundRect(int x, int y, int w, int h, int r, Fl_Color fill, Fl_Color outline, int lineWidth = 2) {
    if (w <= 0 || h <= 0) return;
    r = std::max(0, std::min(r, std::min(w, h) / 2));
    if (fill) fillRoundRect(x, y, w, h, r, fill);
    if (lineWidth <= 0) return;
    fl_color(outline);
    fl_line_style(FL_SOLID, lineWidth);
    if (r == 0) {
        fl_rect(x, y, w, h);
    } else {
        fl_arc(x, y, 2 * r, 2 * r, 90, 180);
        fl_arc(x + w - 2 * r, y, 2 * r, 2 * r, 0, 90);
        fl_arc(x + w - 2 * r, y + h - 2 * r, 2 * r, 2 * r, 270, 360);
        fl_arc(x, y + h - 2 * r, 2 * r, 2 * r, 180, 270);
        fl_line(x + r, y, x + w - r, y);
        fl_line(x + w, y + r, x + w, y + h - r);
        fl_line(x + w - r, y + h, x + r, y + h);
        fl_line(x, y + h - r, x, y + r);
    }
    fl_line_style(FL_SOLID, 0);
}

inline void setFont(int size, bool bold) {
    fl_font(bold ? FL_HELVETICA_BOLD : FL_HELVETICA, size);
}

inline int textWidth(const char* s, int size, bool bold = false) {
    setFont(size, bold);
    int w = 0, h = 0;
    fl_measure(s, w, h, 0);
    return w;
}

inline void textLeft(int x, int yCenter, const char* s, int size, Fl_Color color, bool bold = false) {
    setFont(size, bold);
    fl_color(color);
    int w = 0, h = 0;
    fl_measure(s, w, h, 0);
    fl_draw(s, x, int(std::lround(yCenter + h / 2.0 - fl_descent())));
}

inline void textCenter(int cx, int yCenter, const char* s, int size, Fl_Color color, bool bold = false) {
    setFont(size, bold);
    fl_color(color);
    int w = 0, h = 0;
    fl_measure(s, w, h, 0);
    fl_draw(s, cx - w / 2, int(std::lround(yCenter + h / 2.0 - fl_descent())));
}

inline void textRight(int xRight, int yCenter, const char* s, int size, Fl_Color color, bool bold = false) {
    setFont(size, bold);
    fl_color(color);
    int w = 0, h = 0;
    fl_measure(s, w, h, 0);
    fl_draw(s, xRight - w, int(std::lround(yCenter + h / 2.0 - fl_descent())));
}

inline void textTopLeft(int x, int yTop, const char* s, int size, Fl_Color color, bool bold = false) {
    setFont(size, bold);
    fl_color(color);
    int w = 0, h = 0;
    fl_measure(s, w, h, 0);
    fl_draw(s, x, int(std::lround(yTop + h - fl_descent())));
}

inline void dot(int cx, int cy, int r, Fl_Color color) {
    fl_color(color);
    fl_pie(cx - r, cy - r, 2 * r, 2 * r, 0, 360);
}

} // namespace ui
