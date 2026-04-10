FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive

RUN dpkg --add-architecture i386 && apt-get update && apt-get install -y \
    libncurses5 libtinfo5 libx11-6 libxext6 libxrender1 libxtst6 \
    libxi6 libxrandr2 libxcursor1 libxft2 libfreetype6 libfontconfig1 \
    libglib2.0-0 libgtk-3-0 libsm6 libice6 net-tools xterm \
    python3 locales unzip wget default-jre \
    build-essential gcc g++ libudev1 \
    && rm -rf /var/lib/apt/lists/*

RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
