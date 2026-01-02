FROM jenkins/jenkins:lts

USER root

# Install Ansible and dependencies
RUN apt-get update && \
    apt-get install -y \
        ansible \
        sudo \
        ssh \
        rsync \
        git \
        curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*



# Allow jenkins user to run sudo without password
RUN echo "jenkins ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/jenkins && \
    chmod 0440 /etc/sudoers.d/jenkins

# # Allow jenkins user to run sudo without password and production hardened access only to execute ansible.
# RUN echo "jenkins ALL=(ALL) NOPASSWD:/usr/bin/ansible,/usr/bin/ansible-playbook" \
#     > /etc/sudoers.d/jenkins && \
#     chmod 0440 /etc/sudoers.d/jenkins

# Ensure ansible temp dirs are accessible
RUN mkdir -p /tmp/ansible && \
    chown -R jenkins:jenkins /tmp/ansible

# Switch back to Jenkins user
USER jenkins

# Verify ansible works as jenkins
RUN ansible --version
