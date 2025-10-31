# Docker image for Fast Downward

## Requirements
This Docker image requires Docker to be installed on your system. You can download and install Docker from [Docker's official website](https://www.docker.com/get-started).

## Build the Docker image
Run the following command in the terminal to build the Docker image:
```bash
docker build --tag fast_downward:v1.1 path/to/fastdownward_docker/
```
Please replace `path/to/fastdownward_docker/` with the actual path to the directory containing the Dockerfile.

## Run the Docker container
To run the Docker container, use the following command:
```bash
docker run --rm -it -v ./testdir:/workspace/downward/testdir fast_downward:v1.1
```
This command mounts the `./testdir` directory from your host machine to the `/workspace/downward/testdir` directory inside the container. The `--rm` flag ensures that the container is removed after it stops. The `-it` flag allows for interactive terminal access.
The `./testdir` directory should contain the necessary input files for the FastDownward system:

- `domain.pddl` - The PDDL domain file.
- `problem.pddl` - The PDDL problem file.