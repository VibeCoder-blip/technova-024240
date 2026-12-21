#!/usr/bin/env bash
# Module 4: TechNova Secure Solutions — Office Linux Server Setup & Hardening
set -euo pipefail

echo "[1/5] Creating office directories and groups..."
sudo groupadd -f staff
sudo groupadd -f developers
sudo groupadd -f itadmin

sudo mkdir -p /srv/technova/{staff_shares,dev_repos,backups,logs}

echo "[2/5] Setting least-privilege permissions..."
sudo chown root:staff /srv/technova/staff_shares
sudo chmod 2770 /srv/technova/staff_shares

sudo chown root:developers /srv/technova/dev_repos
sudo chmod 2770 /srv/technova/dev_repos

sudo chown root:itadmin /srv/technova/backups /srv/technova/logs
sudo chmod 2750 /srv/technova/backups /srv/technova/logs

echo "[3/5] Configuring UFW firewall baseline..."
if command -v ufw >/dev/null 2>&1; then
  sudo ufw default deny incoming
  sudo ufw default allow outgoing
  sudo ufw allow 22/tcp comment "SSH Admin"
  sudo ufw allow 80/tcp comment "Internal Web Portal HTTP"
  sudo ufw allow 443/tcp comment "Internal Web Portal HTTPS"
  echo "UFW rules staged (run 'sudo ufw enable' after verifying SSH access)."
fi

echo "[4/5] Writing sample SSH hardening drop-in..."
cat <<'EOF' | sudo tee /etc/ssh/sshd_config.d/99-technova.conf >/dev/null
PermitRootLogin no
PasswordAuthentication yes
MaxAuthTries 3
LoginGraceTime 30
EOF

echo "[5/5] TechNova Linux setup complete."
