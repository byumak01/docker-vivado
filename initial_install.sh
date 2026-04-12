#!/bin/bash

xhost +local:docker

docker run -it \
    -e DISPLAY=$DISPLAY \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    -v /home/bymk/Developer/vivado/vivado-docker:/workdir \
    -v /home/bymk/Developer/vivado/vivado-install:/tools \
    --name vivado-install \
    vivado-base bash
