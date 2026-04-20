#include <stdlib.h>
#include <stdio.h>

int launch_doom(const char *wad) {
    char cmd[512];
    snprintf(cmd, sizeof(cmd), "chocolate-doom -iwad \"%s\"", wad);
    return system(cmd);
}
