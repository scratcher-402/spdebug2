CC ?= gcc
CFLAGS ?= -O2
SRCS = debug.c print.c hexdump.c
HDRS = debug.h
SH_TARGET = spdebug.h
DL_TARGET = libspdebug2.so
EX_TARGET = example
PREFIX ?= /usr/local
LIBDIR ?= $(PREFIX)/lib
INCLUDEDIR ?= $(PREFIX)/include

.PHONY: all single_header dynamic_library example_program install clean

all: single_header dynamic_library example_program

single_header: $(SH_TARGET)

$(SH_TARGET): $(SRCS) $(HDRS)
	bash ./build.sh

dynamic_library: $(DL_TARGET)

$(DL_TARGET): $(SRCS) $(HDRS)
	$(CC) -fPIC -shared $(CFLAGS) $(SRCS) -o $@

example_program: $(EX_TARGET)

$(EX_TARGET): $(SH_TARGET) example.c
	$(CC) $(CFLAGS) example.c -o $@

install: $(DL_TARGET) debug.h
	install -d "$(INCLUDEDIR)/spdebug2" "$(LIBDIR)"
	install -m 644 debug.h "$(INCLUDEDIR)/spdebug2/debug.h"
	install -m 755 $(DL_TARGET) "$(LIBDIR)/$(DL_TARGET)"

clean:
	rm -rf $(SH_TARGET) $(DL_TARGET) $(EX_TARGET)
