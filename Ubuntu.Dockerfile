FROM ubuntu:latest

# Install common utilities that might be useful for a target machine in a C2 lab
RUN apt-get update && \
    apt-get install -y curl wget net-tools iproute2 python3 sudo inetutils-ping && \
    rm -rf /var/lib/apt/lists/*

# Keep the container running
CMD ["tail", "-f", "/dev/null"]
