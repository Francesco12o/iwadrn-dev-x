#!/bin/bash

echo "iwadrn-dev-x requirements installer"
echo "This will install GTK, SDL2, and chocolate-doom backend tools."
echo "Proceed? (yes/no)"
read ans

if [ "$ans" != "yes" ]; then
    echo "Aborted."
    exit 1
fi

echo "Updating system..."
sudo apt update

echo "Install GTK?"
read gtk
if [ "$gtk" = "yes" ]; then
    sudo apt install -y libgtk-3-dev
fi

echo "Install SDL2?"
read sdl
if [ "$sdl" = "yes" ]; then
    sudo apt install -y libsdl2-dev
fi

echo "Install Chocolate Doom backend?"
read doom
if [ "$doom" = "yes" ]; then
    sudo apt install -y chocolate-doom
fi

echo "Install build tools (clang-14, make)?"
read build
if [ "$build" = "yes" ]; then
    sudo apt install -y clang-14 make
fi

echo "Done. Verify with:"
echo "clang --version"
echo "gtk-launch --version"
echo "sdl2-config --version"
