# Use a base image
FROM ubuntu:20.04

# Set non-interactive mode for apt
ENV DEBIAN_FRONTEND=noninteractive

# Install bash
RUN apt-get update && apt-get install -y bash nano

# Create app directory
WORKDIR /todo-app

# Copy local files to container
COPY . .

# Give executable permission to scripts
RUN chmod +x scripts/*.sh

# Mount /tasks as volume
VOLUME ["/todo-app/tasks"]

# Default command: interactive shell
CMD ["/bin/bash"]
