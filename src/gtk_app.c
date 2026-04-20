#include <gtk/gtk.h>

void gtk_launch(const char *wad) {
    gtk_init(NULL, NULL);

    GtkWidget *win = gtk_window_new(GTK_WINDOW_TOPLEVEL);
    gtk_window_set_title(GTK_WINDOW(win), "running iwad");

    gtk_widget_show_all(win);

    gtk_main();
}
