include $(DEVKITXENON)/rules

CFLAGS = -O2 -Wall $(MACHDEP) -I$(DEVKITXENON)/usr/include
LDFLAGS = $(MACHDEP) -T $(DEVKITXENON)/app.lds -L$(DEVKITXENON)/usr/lib

all: xenon.elf

main.o: main.c
	xenon-gcc $(CFLAGS) -c main.c -o main.o

xenon.elf: main.o
	xenon-gcc main.o $(LDFLAGS) -lxenon -lm -o temp.elf
	xenon-objcopy -O elf32-powerpc --adjust-vma 0x80000000 temp.elf xenon.elf
