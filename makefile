CC=g++
BINDIR=~/bin
PROGS=simple simple2

# The sources include <glut.h> and <glui.h>, so add the folders of those headers.
ifeq ($(shell uname -s),Darwin)
# macOS: GLUI from Homebrew (brew install glui), GLUT from the macOS SDK.
BREW:=$(shell brew --prefix)
SDK:=$(shell xcrun --show-sdk-path)
CFLAGS=-I$(BREW)/include/GL -I$(SDK)/System/Library/Frameworks/GLUT.framework/Headers -DGL_SILENCE_DEPRECATION
LDFLAGS=-L$(BREW)/lib -lglui -framework GLUT -framework OpenGL
else
# Linux: for example, the libglui-dev and freeglut3-dev packages.
CFLAGS=-I/usr/include/GL
LDFLAGS=-lglui -lglut -lGLU -lGL
endif

all: ${PROGS}

clean:
	rm -f ${PROGS} *.o *~

install:
	cp ${PROGS} ${BINDIR}

%.o : %.cpp
	${CC} ${CFLAGS} -c $<

GLUI_OBJECTS=simple.o
simple : ${GLUI_OBJECTS}
	${CC} -o $@ ${GLUI_OBJECTS} ${LDFLAGS}

GLUI_OBJECTS2=simple2.o
simple2 : ${GLUI_OBJECTS2}
	${CC} -o $@ ${GLUI_OBJECTS2} ${LDFLAGS}
