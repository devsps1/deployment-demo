FROM ubuntu:22.04

RUN \
    apt update && \
    apt install -y git python3 && \
    apt install -y cmake gcc-arm-none-eabi libnewlib-arm-none-eabi build-essential

RUN \
    mkdir -p /project/src/ && \
    cd /project/ && \
    git clone https://github.com/raspberrypi/pico-sdk.git --branch master && \
    cd pico-sdk/ && \
    git submodule update --init && \
    cd  

ENV PICO_SDK_PATH=/project/pico-sdk/

COPY src/* /project/src/

RUN \
    mkdir -p /project/src/build && \
    cd /project/src/build && \
    cmake .. && \
    make

ENTRYPOINT [ "/bin/bash" ]

