#!/bin/bash
# install-debian.sh — build cfree (FDesigner) on Debian GNU/Linux 13 (trixie)
# Tested 2026-11-28 in LXC container cfree-debian (debian trixie, amd64, IP 10.0.3.128).
# Run as root (or prefix apt commands with sudo) on a fresh system.
# Requires: internet access, git (installed below if missing).
set -e
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get upgrade -y
apt-get install -y git build-essential pkg-config libgtk-3-dev glade cmake gdb xvfb python3
git clone https://github.com/cnmcdee/cfree.git
cd cfree
make
ls -l fdesigner
