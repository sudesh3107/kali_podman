#!/bin/bash


# Run with: sudo ./install_kali_podman.sh

# Check root privileges
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root (use sudo)"
  exit 1
fi

# Install Podman
echo "Installing Podman..."
dnf install -y podman podman-compose

# Create persistent directory
echo "Creating persistent storage..."
user_home=$(eval echo ~$SUDO_USER)
mkdir -p $user_home/kali-podman
chown -R $SUDO_USER:$SUDO_USER $user_home/kali-podman

# Create run script
echo "Creating run script..."
cat > $user_home/run-kali.sh << 'EOF'
#!/bin/bash
user_home=$(eval echo ~$USER)
podman run -it --rm \
  --hostname kali-podman \
  --name kali \
  --cap-add=NET_RAW \
  -v $user_home/kali-podman:/home/kali \
  docker.io/kalilinux/kali-rolling
EOF

chmod +x $user_home/run-kali.sh
chown $SUDO_USER:$SUDO_USER $user_home/run-kali.sh

# Create tools install script
echo "Creating tools installer..."
cat > $user_home/install-kali-tools.sh << 'EOF'
#!/bin/bash
user_home=$(eval echo ~$USER)
echo "Installing Kali tools..."
podman run -it --rm \
  --name kali-tools-installer \
  -v $user_home/kali-podman:/home/kali \
  docker.io/kalilinux/kali-rolling \
  /bin/bash -c 'apt update && apt install -y \
    kali-linux-headless \
    kali-tools-top10 \
    nmap \
    metasploit-framework'
EOF

chmod +x $user_home/install-kali-tools.sh
chown $SUDO_USER:$SUDO_USER $user_home/install-kali-tools.sh

# Complete
echo -e "\nInstallation complete!"
echo "1. Run Kali with: ~/run-kali.sh"
echo "2. Install common tools: ~/install-kali-tools.sh"
echo -e "\nNote: Your persistent storage is at ~/kali-podman"
