# Makefile for NetIfManager
# Compiler: GCC m68k-amigaos (bebbo amiga-gcc / ApolloCrossDev)
#
# Usage: make          (compile and link)
#        make clean    (remove generated files)
#        make CC=/path/to/m68k-amigaos-gcc

CC      = m68k-amigaos-gcc
CFLAGS  = -O2 -noixemul -m68020 -Wall -Wno-pointer-sign
LDFLAGS = -noixemul
LIBS    = -lmui -lamiga

PROGRAM = NetIfManager
SOURCE  = NetIfManager.c

all: $(PROGRAM)

$(PROGRAM): $(SOURCE)
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $(SOURCE) $(LIBS)

clean:
	rm -f $(PROGRAM) *.o

.PHONY: all clean
