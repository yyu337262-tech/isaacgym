FROM nvcr.io/nvidia/pytorch:23.04-py3

# setup environment
ENV LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    DEBIAN_FRONTEND=noninteractive \
    NVIDIA_VISIBLE_DEVICES=all \
    NVIDIA_DRIVER_CAPABILITIES=all

# 合并 apt 更新和安装操作
RUN mv /etc/apt/sources.list /etc/apt/sources.list.bak && \
    echo "deb https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ focal main restricted universe multiverse" > /etc/apt/sources.list && \
    echo "deb https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ focal-updates main restricted universe multiverse" >> /etc/apt/sources.list && \
    echo "deb https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ focal-backports main restricted universe multiverse" >> /etc/apt/sources.list && \
    echo "deb https://mirrors.tuna.tsinghua.edu.cn/ubuntu/ focal-security main restricted universe multiverse" >> /etc/apt/sources.list && \
    apt-get update && apt-get install -y --no-install-recommends \
    libxcursor-dev \
    libxrandr-dev \
    libxinerama-dev \
    libxi-dev \
    mesa-common-dev \
    zip \
    unzip \
    make \
    gcc-8 \
    g++-8 \
    vulkan-utils \
    mesa-vulkan-drivers \
    pigz \
    git \
    libegl1 \
    git-lfs \
    libsm6 \
    xauth \
    x11-apps \
    && rm -rf /var/lib/apt/lists/*

# 配置 pip 并安装依赖
RUN pip config set global.index-url https://pypi.tuna.tsinghua.edu.cn/simple && \
    python -m pip install --upgrade pip

# 复制并安装 requirements
COPY requirement.txt /tmp/requirement.txt
RUN pip install -r /tmp/requirement.txt

# Force gcc 8
RUN update-alternatives --install /usr/bin/gcc gcc /usr/bin/gcc-8 8 && \
    update-alternatives --install /usr/bin/g++ g++ /usr/bin/g++-8 8

# WAR for eglReleaseThread shutdown crash
RUN if [ -f /usr/lib/x86_64-linux-gnu/libEGL_mesa.so.0 ]; then rm /usr/lib/x86_64-linux-gnu/libEGL_mesa.so.0; fi && \
    if [ -f /usr/lib/x86_64-linux-gnu/libEGL_mesa.so.0.0.0 ]; then rm /usr/lib/x86_64-linux-gnu/libEGL_mesa.so.0.0.0; fi && \
    if [ -f /usr/share/glvnd/egl_vendor.d/50_mesa.json ]; then rm /usr/share/glvnd/egl_vendor.d/50_mesa.json; fi

# 复制配置文件
COPY nvidia_icd.json /usr/share/vulkan/icd.d/nvidia_icd.json
COPY 10_nvidia.json /usr/share/glvnd/egl_vendor.d/10_nvidia.json

WORKDIR /workspace