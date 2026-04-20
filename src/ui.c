#include <stdio.h>

void ui_error(const char *msg) {
    printf("\033[31mE:\033[33m %s\033[0m\n", msg);
}
