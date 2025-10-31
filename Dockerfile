## Ubuntu 22.04 Dockerfile example
FROM ubuntu:22.04

## Update system packages
RUN apt-get update && apt-get upgrade -y

## Install necessary tools
RUN apt-get install -y python3 python3-pip curl git

## Set working directory
WORKDIR /workspace

# Install UV
RUN curl -LsSf https://astral.sh/uv/install.sh | sh
# RUN source $HOME/.local/bin/env

# Install GCC 12
RUN apt install -y --reinstall gcc-12
RUN apt install -y make cmake

# Download FastDownward
RUN git clone https://github.com/aibasel/downward/
RUN cd downward && ./build.py

## Define entry point
ENTRYPOINT ["/bin/bash"]