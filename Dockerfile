

FROM --platform=$BUILDPLATFORM eclipse-temurin:26-jdk

WORKDIR /home/ubuntu/

RUN apt-get update && apt-get install -y wget unzip \
    && wget https://github.com/matsim-org/matsim-libs/releases/download/2026.0/matsim-2026.0-release.zip \
    && unzip matsim-2026.0-release.zip \
    && rm matsim-2026.0-release.zip

ENTRYPOINT [ "bash" ]


