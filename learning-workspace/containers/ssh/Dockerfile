FROM ubuntu:22.04

# Install the SSH server and remove generated host keys.
RUN apt-get update && \
apt-get install -y --no-install-recommends openssh-server && \
rm -rf /var/lib/apt/lists/* && \
rm -f /etc/ssh/ssh_host_*_key /etc/ssh/ssh_host_*_key.pub

# Create the SSH runtime directory.
RUN mkdir -p /run/sshd

# Copy the SSH server configuration.
COPY ssh/sshd_config /etc/ssh/sshd_config