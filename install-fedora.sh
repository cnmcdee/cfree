#!/bin/bash
# install-fedora.sh — build cfree (FDesigner) on Fedora Linux 43 (Container Image)
# Tested 2026-11-28 in LXC container cfree-fedora (fedora 43, amd64, IP 10.0.3.133).
# Run as root (or prefix dnf commands with sudo) on a fresh system.
set -e
dnf update -y
dnf install -y git gcc gcc-c++ make pkg-config gtk3-devel glade cmake gdb xorg-x11-server-Xvfb python3
git clone https://github.com/cnmcdee/cfree.git
cd cfree
make
ls -l fdesigner
