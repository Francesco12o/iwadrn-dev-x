CC=clang-14

CFLAGS=`pkg-config --cflags gtk+-3.0 sdl2` -Iinclude -Wall
LDFLAGS=`pkg-config --libs gtk+-3.0 sdl2`

SRC=$(wildcard src/*.c)
OBJ=$(SRC:.c=.o)

all: iwadrn

iwadrn: $(OBJ)
	$(CC) -o iwadrn $(OBJ) $(LDFLAGS)

install: iwadrn
	sudo install -m 755 iwadrn /usr/local/bin/iwadrn

clean:
	rm -f src/*.o iwadrn
