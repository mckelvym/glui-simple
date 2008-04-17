CC=g++
CFLAGS=-I/usr/include -L/usr/lib
LDFLAGS=-lglut -lglui -lGLU -lGL
BINDIR=~/bin
PROGS=simple simple2

all: ${PROGS}

clean:
	rm -f ${PROGS} *.o *~

install:
	cp ${PROGS} ${BINDIR}


GLUI_OBJECTS=simple.o
simple : ${GLUI_OBJECTS}
	${CC} -o $@ ${GLUI_OBJECTS} ${CFLAGS} ${LDFLAGS}

GLUI_OBJECTS2=simple2.o
simple2 : ${GLUI_OBJECTS2}
	${CC} -o $@ ${GLUI_OBJECTS2} ${CFLAGS} ${LDFLAGS}

