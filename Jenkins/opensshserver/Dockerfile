FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive


# Install base packages, OpenSSH, MySQL client, AWS CLI deps
RUN apt-get update && \
    apt-get install -y \
        openssh-server \
        sudo \
        curl \
        unzip \
        ca-certificates \
        mysql-client && \
    mkdir -p /var/run/sshd && \
    rm -rf /var/lib/apt/lists/*

# Install AWS CLI v2
RUN curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "/tmp/awscliv2.zip" && \
    unzip /tmp/awscliv2.zip -d /tmp && \
    /tmp/aws/install && \
    rm -rf /tmp/aws /tmp/awscliv2.zip
    
# # Install OpenSSH Server
# RUN apt-get update && \
#     apt-get install -y openssh-server sudo && \
#     mkdir /var/run/sshd

# Create SSH user
RUN useradd -m -s /bin/bash remote_user && \
    echo "remote_user:remote_user123" | chpasswd && \
    adduser remote_user sudo && \
    mkdir /home/remote_user/.ssh && \
    chmod 700 /home/remote_user/.ssh

COPY remote-key.pub /home/remote_user/.ssh/authorized_keys

RUN chown remote_user:remote_user -R /home/remote_user/.ssh/ && \
    chmod 600 /home/remote_user/.ssh/authorized_keys

# SSH configuration
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config && \
    sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Expose SSH port
EXPOSE 22

# Copy entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Start SSH daemon
CMD ["/entrypoint.sh"]
