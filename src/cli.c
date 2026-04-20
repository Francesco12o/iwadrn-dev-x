#include <string.h>
#include "cli.h"
#include "ui.h"

int show_help();

int cli_entry(int argc, char **argv) {

    if (argc == 1) {
        ui_error("no iwads detected in this directory! specify directory and file with iwadrn -d file.wad");
        return run_scan();
    }

    if (argc == 2 && strcmp(argv[1], "-h") == 0) {
        return show_help();
    }

    if (argc == 3 && strcmp(argv[1], "-d") == 0) {
        return run_file(argv[2]);
    }

    return 1;
}
