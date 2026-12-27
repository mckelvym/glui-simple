# GLUI Simple

## About

Two small GLUI examples in C++, adapted in the Spring of 2008 from a GLUI tutorial program by Paul Rademacher.

## Context

[GLUI](https://github.com/libglui/glui) is a user interface library for GLUT programs. Both programs draw a torus that turns, with GLUI controls that change the drawing. The later [particle-system](https://github.com/mckelvym/particle-system) uses GLUI for its controls.

| File | Contents |
|---|---|
| [`simple.cpp`](simple.cpp) | A GLUI window with a "Wireframe" checkbox and a "Segments" spinner. Both controls are live variables, so the program uses no callbacks. |
| [`simple2.cpp`](simple2.cpp) | The same program with the controls in a GLUI subwindow at the top of the drawing window. It also adds a listbox, static text, a panel with radio buttons, a rotation control and a Quit button. |
| [`makefile`](makefile) | Builds both programs |
| [`glui_manual_v2_beta.pdf`](glui_manual_v2_beta.pdf) | The GLUI 2.0 beta manual |

Changes from the tutorial program:

- The torus starts with 10 segments. In `simple.cpp`, the spinner permits up to 1000 segments.
- The torus turns more slowly.
- The light has different colors and a specular part.
- The program calls `glutInit`.

## Build and run

1. Install GLUT and GLUI. On macOS, type `brew install glui`. GLUT is part of macOS.
2. Go to the folder of the repository.
3. Type `make`.
4. Type `./simple` or `./simple2`.

## Screenshots

[`simple.cpp`](simple.cpp) draws the torus in one window and puts the GLUI controls in a separate window:

![simple: a solid torus with a separate GLUI window for the Wireframe checkbox and the Segments spinner](doc/simple.png)

[`simple2.cpp`](simple2.cpp) puts the GLUI controls in a subwindow at the top of the drawing window. In this screenshot, "Wireframe" is on:

![simple2: a wireframe torus below a GLUI subwindow with a checkbox, a spinner, a listbox, radio buttons, a Quit button and a rotation control](doc/simple2.png)

## Known limitations

- The Linux settings in the makefile are not tested. Both programs were built and run on macOS with GLUI 2.37.
- In `simple2.cpp`, the listbox, the radio buttons and the rotation control do not change the drawing.

## Credits

- Paul Rademacher wrote GLUI, the tutorial program (1998) and the [manual](glui_manual_v2_beta.pdf).
- The tutorial program came from the University of Cambridge page "Using GLUI" ([archived copy](https://web.archive.org/web/20090323044534/http://www-h.eng.cam.ac.uk/help/tpl/graphics/using_glui.html)).
