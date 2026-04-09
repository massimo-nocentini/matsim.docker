

FROM --platform=$BUILDPLATFORM eclipse-temurin:25-jdk

WORKDIR /home/ubuntu/

RUN apt-get update && apt-get install -y wget unzip \
    && wget https://github.com/matsim-org/matsim-libs/releases/download/2025.0/matsim-2025.0-release.zip \
    && unzip matsim-2025.0-release.zip \
    && rm matsim-2025.0-release.zip

ENTRYPOINT [ "bash" ]


