#!/bin/bash

xhost +local:docker

docker run -it --rm \
    --privileged \
    --shm-size=4g \
    -e DISPLAY=$DISPLAY \
    -e LIBGL_ALWAYS_SOFTWARE=1 \
    -e _JAVA_AWT_WM_NONREPARENTING=1 \
    -e GDK_BACKEND=x11 \
    -e QT_QPA_PLATFORM=xcb \
    -e LD_PRELOAD=/lib/x86_64-linux-gnu/libudev.so.1 \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    -v /home/bymk/Developer/vivado/vivado-install:/tools \
    -v /home/bymk/Developer/vivado/vivado-projects:/projects \
    --device /dev/bus/usb:/dev/bus/usb \
    vivado-base \
    /tools/Xilinx/2025.2/Vivado/bin/vivado
