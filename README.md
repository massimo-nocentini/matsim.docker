# matsim.docker

A Docker image bundling [MATSim](https://www.matsim.org/) (Multi-Agent Transport Simulation) on top of the official [Eclipse Temurin](https://hub.docker.com/_/eclipse-temurin) JDK image.

The image downloads the official MATSim release archive from the [matsim-org/matsim-libs](https://github.com/matsim-org/matsim-libs/releases) GitHub releases and unpacks it under `/home/ubuntu/`, ready to be used interactively from a `bash` shell.

## Tags

Each branch/tag tracks the corresponding MATSim release. The current branch builds:

| Tag      | MATSim release | Base image               |
| -------- | -------------- | ------------------------ |
| `2026.0` | 2026.0         | `eclipse-temurin:26-jdk` |

Images are published to the GitHub Container Registry as `ghcr.io/massimo-nocentini/matsim.docker`.

## Build

```sh
make build
```

This runs:

```sh
docker build -t ghcr.io/massimo-nocentini/matsim.docker:master .
```

## Run

Start an interactive shell inside the container:

```sh
docker run --rm -it ghcr.io/massimo-nocentini/matsim.docker:master
```

The MATSim distribution is unpacked under `/home/ubuntu/matsim-2026.0/`. From there you can launch a simulation with the bundled JAR, for example:

```sh
java -Xmx2g -cp matsim-2026.0.jar org.matsim.run.RunMatsim path/to/config.xml
```

To run a scenario stored on the host, mount it as a volume:

```sh
docker run --rm -it \
  -v "$PWD/scenario:/home/ubuntu/scenario" \
  ghcr.io/massimo-nocentini/matsim.docker:master
```

## License

See [LICENSE](LICENSE).
