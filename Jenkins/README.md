
# Jenkins + SSH Remote Host (Docker Compose Lab)

This repository provides a **local DevOps lab** using Docker Compose where:

* A **Jenkins server** runs in one container
* A **remote Ubuntu host** runs an **OpenSSH server**
* Jenkins can **SSH into the remote host** using a non-root user (`remote_user`)
* Useful for **CI/CD, Ansible, SSH automation, and interview practice**

---

## 📌 Architecture Overview

```text
+------------------+        SSH        +---------------------+
|                  | ----------------> |                     |
|   Jenkins        |                  |   Remote Host       |
|   (Container)    |                  |   Ubuntu + SSH      |
|                  |                  |   user: remote_user |
+------------------+                  +---------------------+

Docker Network: net
```

---

## 📂 Project Structure

```text
.
├── docker-compose.yml
├── README.md
├── jenkins/
│   └── jenkins_home/          # Jenkins persistent data
│       └── basicscript.sh     # Sample script (optional)
├── opensshserver/
│   ├── Dockerfile             # Ubuntu + OpenSSH image
│   ├── entrypoint.sh          # SSH startup script
│   ├── remote-key             # Private key (example / lab use)
│   └── remote-key.pub         # Public key copied to authorized_keys
```

---

## 🧱 Services

### 1️⃣ Jenkins

* Image: `jenkins/jenkins`
* Port: `8080`
* Persistent volume mounted to `/opt/jenkins_home`
* Used to execute jobs and SSH into the remote host

### 2️⃣ Remote Host

* Custom Ubuntu 22.04 image
* OpenSSH Server installed
* User: `remote_user`
* SSH key-based authentication enabled
* Runs on the same Docker network as Jenkins

---

## 🔑 SSH Authentication

* SSH access is configured using **public key authentication**
* `remote-key.pub` is copied into:

  ```
  /home/remote_user/.ssh/authorized_keys
  ```
* Proper SSH permissions are enforced:

  * `.ssh` → `700`
  * `authorized_keys` → `600`

> ⚠️ This is intended for **local lab / learning purposes only**

---

## 🚀 How to Run

### 1️⃣ Prerequisites

* Docker
* Docker Compose

Verify:

```bash
docker --version
docker compose version
```

---

### 2️⃣ Clone the Repository

```bash
git clone <your-repo-url>
cd <repo-name>
```

---

### 3️⃣ Start the Environment

```bash
docker compose up -d --build
```

This will:

* Build the OpenSSH Ubuntu image
* Start Jenkins
* Start the remote SSH host
* Create a shared Docker network

---

## 🌐 Access Jenkins

Open your browser:

```text
http://localhost:8080
```

Get initial admin password:

```bash
docker exec -it jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```

---

## 🔐 SSH from Jenkins to Remote Host

### 1️⃣ Enter Jenkins container

```bash
docker exec -it jenkins bash
```

### 2️⃣ SSH to remote host

```bash
ssh remote_user@remote-host
```

If needed, specify key:

```bash
ssh -i /path/to/remote-key remote_user@remote-host
```

---

## 🧪 Test SSH Connectivity

From Jenkins container:

```bash
whoami
hostname
uptime
```

You should be logged in as:

```text
remote_user
```

---

## 🛠 Customization

### Change SSH User

Edit in `opensshserver/Dockerfile`:

```dockerfile
useradd -m -s /bin/bash <new_user>
```

---

### Disable Password Login (Recommended)

In `Dockerfile`:

```dockerfile
sed -i 's/PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config
```

---

### Mount SSH Keys Instead of Baking

For production-like setups, prefer volume mounts:

```yaml
volumes:
  - ./remote-key.pub:/home/remote_user/.ssh/authorized_keys
```

Then set permissions in `entrypoint.sh`.

---

## ⚠️ Security Notes

* This setup is for **learning and local testing only**
* Do NOT commit real private keys
* Do NOT expose SSH ports publicly
* SSH inside containers is **not recommended for production**

---

## 🎯 Use Cases

* Jenkins SSH agents
* Ansible control node testing
* CI/CD pipeline experimentation
* Linux & DevOps interview labs
* SSH permission troubleshooting

---

## 📘 Key Learnings from This Repo

* Docker Compose networking
* SSH server inside a container
* SSH key-based authentication
* Jenkins-to-host automation
* Dockerfile vs entrypoint responsibilities

---

## 🧹 Cleanup

Stop and remove everything:

```bash
docker compose down -v
```

---



