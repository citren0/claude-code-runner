#!/bin/bash

sudo docker run \
        --device /dev/kfd --device /dev/dri/renderD128 \
        --group-add video --group-add $(getent group render | cut -d: -f3) \
        -v agents-home:/home/ubuntu/ \
	-v ./:/workspace \
	-it agents:latest
