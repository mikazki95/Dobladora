CXX ?= g++
CXXFLAGS ?= -O2 -std=c++17 -Wall -Wextra
FLTK_CXXFLAGS := $(shell fltk-config --cxxflags)
FLTK_LDFLAGS := $(shell fltk-config --ldflags)

TARGET := dobladora_hmi
SOURCES := src/main.cxx src/machine.cxx src/widgets.cxx
HEADERS := src/machine.h src/theme.h src/widgets.h

.PHONY: all clean run test

all: $(TARGET)

$(TARGET): $(SOURCES) $(HEADERS) Makefile
	$(CXX) $(CXXFLAGS) -I src $(FLTK_CXXFLAGS) -o $@ $(SOURCES) $(FLTK_LDFLAGS) -lm -pthread

run: $(TARGET)
	./$(TARGET)

test: tests/machine_test
	./tests/machine_test

tests/machine_test: tests/machine_test.cxx src/machine.cxx src/machine.h
	$(CXX) $(CXXFLAGS) -I src -o $@ tests/machine_test.cxx src/machine.cxx

clean:
	rm -f $(TARGET) tests/machine_test
