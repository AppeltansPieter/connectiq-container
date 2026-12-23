# syntax=docker/dockerfile:1
ARG SDK_VERSION="9.2.0"
FROM debian:bookworm-slim AS downloader
ARG SDK_VERSION

# Avoid interactive prompts during installation
ENV DEBIAN_FRONTEND=noninteractive

# Update system and install basic utilities
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    sudo \
    wget \
    bash \
    && rm -rf /var/lib/apt/lists/*

COPY install_sdk_devices.sh /root/install_sdk_devices.sh

RUN curl -fsSL https://raw.githubusercontent.com/lindell/connect-iq-sdk-manager-cli/master/install.sh -o /tmp/install.sh && sh /tmp/install.sh && rm /tmp/install.sh

RUN --mount=type=secret,id=garmin_username,env=GARMIN_USERNAME \
    --mount=type=secret,id=garmin_password,env=GARMIN_PASSWORD \
    bash /root/install_sdk_devices.sh "${SDK_VERSION}"

FROM debian:bookworm-slim

ARG SDK_VERSION
LABEL org.opencontainers.image.source="https://github.com/AppeltansPieter/connectiq-container" \
      org.opencontainers.image.documentation="https://github.com/AppeltansPieter/connectiq-container" \
      org.opencontainers.image.version="${SDK_VERSION}"

RUN apt-get update && apt-get -y install --no-install-recommends\
	openjdk-17-jre-headless \
    ca-certificates \
    findutils \
    bash \
    && rm -rf /var/lib/apt/lists/*

COPY --from=downloader /connectiq /connectiq
COPY --from=downloader /root/.Garmin/ConnectIQ/Devices /root/.Garmin/ConnectIQ/Devices
ENV PATH=/connectiq/bin:${PATH}

CMD ["/bin/bash"]
