#!/bin/bash
# install-ubuntu.sh — build cfree (FDesigner) on Ubuntu 24.04 LTS (noble).
# Tested 2026-11-28 in LXC container cfree-ubuntu (Ubuntu 24.04.5 LTS, amd64).
# Run as root (or prefix the apt commands with sudo) on a fresh system.
# Result: clean build, fdesigner binary produced, gtk+-3.0 3.24.41.
# Gotcha: none — the plain one-line install from the README works as-is on
# a fresh minimal Ubuntu 24.04. No backports flag or extra step was needed.
set -e
export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get upgrade -y
apt-get install -y git build-essential pkg-config libgtk-3-dev glade cmake gdb xvfb python3
git clone https://github.com/cnmcdee/cfree.git
cd cfree
make
ls -l fdesigner
