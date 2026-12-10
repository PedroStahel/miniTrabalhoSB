CC = gcc
CFLAGS = -g -O0 -fno-stack-protector -no-pie -z execstack

all: programaRuim payload.bin

programaRuim: programaRuim.c
	$(CC) $(CFLAGS) programaRuim.c -o programaRuim

payload.bin: payload.s
	as --64 payload.s -o payload.o
	objcopy -O binary -j .text payload.o payload.bin

clean:
	rm -f payload.o
