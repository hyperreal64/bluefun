#!/usr/bin/bash

set -ouex pipefail

echo "::group:: Copy Files"

# Speeds up local builds
dnf config-manager setopt keepcache=1

# Copy Files to Container
rsync -rvK /ctx/system_files/ /

echo "::group:: ===$(basename "$0")==="

# shellcheck disable=SC2034
FEDORA_PACKAGES=(
	atop
	gnome-tweaks
	incus
	incus-agent
	prometheus-node-exporter
)

echo "Installing ${#FEDORA_PACKAGES[@]} DX packages from Fedora repos..."
dnf5 -y install "${FEDORA_PACKAGES[@]}"

# Newer selinux-policy from the DX packages overwrites rpm-ostree's subs_dist fix
sed -i 's|^/var/home[[:space:]]\+/home$|/home /var/home|' /etc/selinux/targeted/contexts/files/file_contexts.subs_dist

systemctl enable atop.service
systemctl enable atopacct.service
systemctl enable atop-rotate.timer
systemctl enable docker.socket
systemctl enable podman.socket
systemctl enable prometheus-node-exporter.service
systemctl enable incus-workaround.service

systemctl disable cups.service
systemctl disable cups.socket
systemctl disable cups.path

# Install Ollama with no drama
curl -fsSL https://ollama.com/install.sh | sh

# Fedora 45+ ships its own repo files in /usr/share/dnf5/repos.d instead of /etc/yum.repos.d
for repo_file in /etc/yum.repos.d/fedora-cisco-openh264.repo /usr/share/dnf5/repos.d/fedora-cisco-openh264.repo; do
	if [[ -f "$repo_file" ]]; then
		sed -i 's@enabled=1@enabled=0@g' "$repo_file"
	fi
done

echo "::endgroup::"
