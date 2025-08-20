# How to Use This Script

1. **Save as `install_kali_podman.sh`**  
   Copy the script contents and save it as `install_kali_podman.sh`.

2. **Make Executable:**  
   ```bash
   chmod +x install_kali_podman.sh
   ```

3. **Run with sudo:**  
   ```bash
   sudo ./install_kali_podman.sh
   ```

---

- This will set up Podman, a persistent storage directory, and helper scripts for running Kali and installing common tools.
- Follow on-screen instructions after installation.
## NOTE
> Search for k-tools repository and add it to podman
> This will add kali tools in headless installation.

---

## Locale fix (Inside container)


```bash
apt update
apt install -y locales
echo "en_US.UTF-8 UTF-8" >> /etc/locale.gen
locale-gen
update-locale LANG=en_US.UTF-8
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8
```
