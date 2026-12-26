#!/bin/sh
# Pardus otomatik guncelleme kurulumu (unattended-upgrades)
# Kullanim:  sudo sh kur.sh
set -e
[ "$(id -u)" -eq 0 ] || { echo "sudo ile calistirin: sudo sh $0"; exit 1; }

export DEBIAN_FRONTEND=noninteractive
apt-get update -q
apt-get install -y -q unattended-upgrades powermgmt-base

cat > /etc/apt/apt.conf.d/52unattended-upgrades-pardus <<'C'
// Pardus otomatik guncelleme
Unattended-Upgrade::Origins-Pattern {
        "origin=Pardus";
        "origin=Google LLC";
        "origin=code stable";
        "origin=Anthropic";
};
// NVIDIA surucusu elle guncellenir (oturum acikken ekran bozulmasin)
Unattended-Upgrade::Package-Blacklist {
        "nvidia-";
        "libnvidia-";
        "firmware-nvidia-";
        "xserver-xorg-video-nvidia";
};
Unattended-Upgrade::Remove-Unused-Kernel-Packages "true";
Unattended-Upgrade::Remove-Unused-Dependencies "true";
Unattended-Upgrade::Automatic-Reboot "false";
Unattended-Upgrade::OnlyOnACPower "true";
C

cat > /etc/apt/apt.conf.d/20auto-upgrades <<'C'
APT::Periodic::Update-Package-Lists "1";
APT::Periodic::Download-Upgradeable-Packages "1";
APT::Periodic::Unattended-Upgrade "1";
APT::Periodic::AutocleanInterval "7";
C

systemctl enable --now unattended-upgrades apt-daily.timer apt-daily-upgrade.timer >/dev/null 2>&1 || true

echo "Deneme calistirmasi:"
unattended-upgrade --dry-run 2>&1 | tail -3 || true
echo
echo "TAMAM: otomatik guncelleme acik (her gun, sifre sormaz, otomatik yeniden baslatma yok)."
