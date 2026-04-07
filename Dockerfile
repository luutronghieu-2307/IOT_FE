# Dockerfile for Flutter IoT Development
# Targeted at legacy projects (approx. 3 years old)
# Requirements: Ubuntu 22.04, Flutter 3.10.6, Android SDK Tools

FROM ubuntu:22.04

ARG USER_ID
ARG GROUP_ID
ARG USER_NAME=developer

ENV DEBIAN_FRONTEND=noninteractive
ENV FLUTTER_HOME=/home/${USER_NAME}/flutter
ENV ANDROID_SDK_ROOT=/home/${USER_NAME}/android-sdk
ENV PATH=${PATH}:${FLUTTER_HOME}/bin:${ANDROID_SDK_ROOT}/cmdline-tools/latest/bin:${ANDROID_SDK_ROOT}/platform-tools

RUN apt-get update && apt-get install -y \
    curl \
    git \
    unzip \
    xz-utils \
    zip \
    libglu1-mesa \
    openjdk-11-jdk \
    wget \
    && rm -rf /var/lib/apt/lists/*

RUN groupadd -g ${GROUP_ID} ${USER_NAME} || true && \
    useradd -l -u ${USER_ID} -g ${GROUP_ID} -m ${USER_NAME}
USER ${USER_NAME}
WORKDIR /home/${USER_NAME}/app

RUN git clone https://github.com/flutter/flutter.git -b 3.10.6 ${FLUTTER_HOME}

RUN mkdir -p ${ANDROID_SDK_ROOT}/cmdline-tools && \
    wget https://dl.google.com/android/repository/commandlinetools-linux-9477386_latest.zip -O /tmp/tools.zip && \
    unzip /tmp/tools.zip -d ${ANDROID_SDK_ROOT}/cmdline-tools && \
    mv ${ANDROID_SDK_ROOT}/cmdline-tools/cmdline-tools ${ANDROID_SDK_ROOT}/cmdline-tools/latest && \
    rm /tmp/tools.zip

RUN yes | sdkmanager --licenses && \
    sdkmanager "platform-tools" "platforms;android-33" "build-tools;33.0.2"

RUN flutter doctor