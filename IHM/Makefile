CXX ?= g++
CXXFLAGS ?= -O2 -std=c++17 -Wall -Wextra
FLTK_CXXFLAGS := $(shell fltk-config --cxxflags)
FLTK_LDFLAGS := $(shell fltk-config --ldflags)

TARGET := dobladora_hmi
PIC_DIR := ../pic/firmware.X
SOURCES := src/main.cxx src/machine.cxx src/serial_machine.cxx src/widgets.cxx \
           $(PIC_DIR)/protocol.c
HEADERS := src/machine.h src/machine_iface.h src/serial_machine.h \
           src/theme.h src/widgets.h $(PIC_DIR)/protocol.h

.PHONY: all clean run test

all: $(TARGET)

$(TARGET): $(SOURCES) $(HEADERS) Makefile
	$(CXX) $(CXXFLAGS) -I src -I $(PIC_DIR) $(FLTK_CXXFLAGS) -o $@ $(SOURCES) $(FLTK_LDFLAGS) -lm -pthread

run: $(TARGET)
	./$(TARGET)

test: tests/machine_test
	./tests/machine_test

tests/machine_test: tests/machine_test.cxx src/machine.cxx src/machine.h
	$(CXX) $(CXXFLAGS) -I src -o $@ tests/machine_test.cxx src/machine.cxx

clean:
	rm -f $(TARGET) tests/machine_test
