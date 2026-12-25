FROM ubuntu:26.04

ENV DEBIAN_FRONTEND=noninteractive \
    XMAKE_ROOT=/root/.xmake \
    CARGO_HOME=/root/.cargo \
    RUSTUP_HOME=/root/.rustup \
    PATH="/root/.cargo/bin:${PATH}" \
    APPIMAGE_EXTRACT_AND_RUN=1

RUN apt-get -o Acquire::Retries=5 update && apt-get -o Acquire::Retries=5 install -y --no-install-recommends \
    build-essential \
    mingw-w64 \
    cmake \
    ninja-build \
    pkg-config \
    file \
    ca-certificates \
    curl \
    git \
    zip \
    unzip \
    libfuse2 \
    libgl-dev \
    libwayland-dev \
    libxkbcommon-dev \
    xorg-dev \
    libfontconfig-dev \
    libssl-dev \
    libcurl4-openssl-dev \
    libtag-dev \
    libjpeg-turbo8-dev \
    nlohmann-json3-dev \
    software-properties-common \
    && add-apt-repository -y ppa:xmake-io/xmake \
    && apt-get -o Acquire::Retries=5 update \
    && apt-get -o Acquire::Retries=5 install -y --no-install-recommends xmake \
    && rm -rf /var/lib/apt/lists/*

RUN curl --proto '=https' --tlsv1.2 --retry 5 --retry-delay 3 -sSf https://sh.rustup.rs | sh -s -- -y --profile minimal \
    && rustup target add x86_64-pc-windows-gnu i686-pc-windows-gnu

WORKDIR /app
COPY . .

RUN cd /app/resources \
    && chmod +x linuxdeploy-x86_64.AppImage \
    && ./linuxdeploy-x86_64.AppImage --appimage-extract \
    && mv squashfs-root /opt/linuxdeploy
