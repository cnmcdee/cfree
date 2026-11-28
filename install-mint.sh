#!/bin/bash
# install-mint.sh — build cfree (FDesigner) on Linux Mint 22.3
# Tested 2026-11-28 in LXC container cfree-mint (mint zena, amd64, IP 10.0.3.200).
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
