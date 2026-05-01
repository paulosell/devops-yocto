# Yocto Raspberry Pi 5 Docker Environment

This repository provides a Docker-based development environment for building Yocto images targeting the Raspberry Pi 5. It sets up a fully configured container with the required dependencies and Yocto layers, making builds reproducible and isolated from the host system.

## Overview

The container includes:

* Debian 12 base image
* All required Yocto build dependencies
* Pre-cloned Yocto layers:

  * `poky` (Yocto Project core)
  * `meta-raspberrypi` (Raspberry Pi BSP layer)
  * `meta-openembedded` (additional packages and layers)
* UTF-8 locale configuration
* Non-root user (`devops`) for safer development

## Repository Structure

```
.
├── Dockerfile
├── Makefile
└── README.md
└── LICENSE
```

## Prerequisites

Ensure you have the following installed on your system:
- [Docker](https://docs.docker.com/get-docker/)
- [Make](https://www.gnu.org/software/make/)
- [Git](https://git-scm.com/)

## Building the Docker Image

To build the image, run:

```bash
make build
```

This will:

* Build the Docker image
* Tag it with:

  * The current Git commit hash
  * `latest` (or a custom tag if specified)

### Customizing Build Variables

You can override defaults:

```bash
make build ORG=<your-dockerhub-username> TAG=<your-tag>
```

Defaults:

* `ORG=paulosell`
* `TAG=latest`
* `REPOSITORY=yocto-pi5`

## Running the Container

To start an interactive shell inside the container:

```bash
make shell
```

This launches:

```bash
docker run --rm -it <image>:<tag> /bin/bash
```

## Publishing the Image

To push the image to a Docker registry:

```bash
make publish
```

This will:

1. Verify the image exists locally
2. Log in to the Docker registry
3. Push:

   * The commit-tagged image
   * The `latest` (or specified) tag

You can customize the registry and organization:

```bash
make publish SERVER=docker.io ORG=<your-org>
```

## Working Inside the Container

Once inside the container:

```bash
cd ~/yocto-pi5
```

You will find the following layers already cloned:

* `poky`
* `meta-raspberrypi`
* `meta-openembedded`

From here, you can initialize the Yocto build environment:

```bash
source poky/oe-init-build-env
```

Then configure your build (e.g., Raspberry Pi 5 machine):

```bash
MACHINE = "raspberrypi5"
```

And start building:

```bash
bitbake core-image-minimal
```

## Notes

* The container runs as a non-root user (`devops`)
* All Yocto work is done inside `/home/devops/yocto-pi5`
* The setup is based on the `scarthgap` Yocto release branch

## Troubleshooting

* If Docker commands fail, ensure your user has permission to run Docker
* If builds fail, verify system resources (Yocto builds are resource-intensive)
* Rebuild the image if dependencies change:

```bash
make build
```

## License
This project is licensed under the MIT License.

## Author
pfs
