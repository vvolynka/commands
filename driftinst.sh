#!/bin/bash
set -e

echo "==> packets"
sudo xbps-install -S git make pkg-config clang rust cargo \
  libseat-devel libdisplay-info-devel libinput-devel \
  eudev-libudev-devel libgbm-devel MesaLib-devel \
  libxkbcommon-devel libwayland-devel mesa-dri \
  kitty seatd dbus polkit-gnome

echo "==> check rust"
RUST_VER=$(rustc --version | awk '{print $2}')
RUST_MIN="1.88.0"
if ! printf '%s\n%s\n' "$RUST_MIN" "$RUST_VER" | sort -C -V; then
  echo "rust $RUST_VER too old, need >= $RUST_MIN"
  echo "inst rustup: curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh"
  exit 1
fi

echo "==> build"
cd /tmp
rm -rf driftwm
git clone --depth 1 https://github.com/malbiruk/driftwm.git
cd driftwm
make build
sudo make install

echo "==> sv"
sudo ln -sfn /etc/sv/dbus /var/service/dbus
sudo ln -sfn /etc/sv/seatd /var/service/seatd
sudo usermod -aG seat,video,input "$USER"
