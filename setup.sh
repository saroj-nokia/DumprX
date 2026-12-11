#!/bin/bash

set -o pipefail

# Clear Screen
tput reset 2>/dev/null || clear

# Colours
RED='\033[0;31m'
GREEN='\033[0;32m'
PURPLE='\033[0;35m'
BLUE='\033[0;34m'
NORMAL='\033[0m'

abort() {
    [ -n "$*" ] && echo -e "${RED}${*}${NORMAL}"
    exit 1
}

__bannerTop() {
    echo -e "${GREEN}
	██████╗░██╗░░░██╗███╗░░░███╗██████╗░██████╗░██╗░░██╗
	██╔══██╗██║░░░██║████╗░████║██╔══██╗██╔══██╗╚██╗██╔╝
	██║░░██║██║░░░██║██╔████╔██║██████╔╝██████╔╝░╚███╔╝░
	██║░░██║██║░░░██║██║╚██╔╝██║██╔═══╝░██╔══██╗░██╔██╗░
	██████╔╝╚██████╔╝██║░╚═╝░██║██║░░░░░██║░░██║██╔╝╚██╗
	╚═════╝░░╚═════╝░╚═╝░░░░░╚═╝╚═╝░░░░░╚═╝░░╚═╝╚═╝░░╚═╝
	${NORMAL}"
}

printf "\e[32m" && __bannerTop && printf "\e[0m"
sleep 1

OS_NAME="$(uname -s)"

if [[ "$OS_NAME" == "Linux" ]]; then

    if command -v apt > /dev/null 2>&1; then

        echo -e "${PURPLE}Ubuntu/Debian Based Distro Detected${NORMAL}"
        sleep 1
        echo -e "${BLUE}>> Updating apt repos...${NORMAL}"
        sleep 1
        sudo apt -y update || abort "Setup Failed!"
        sleep 1
        echo -e "${BLUE}>> Installing Required Packages...${NORMAL}"
        sleep 1
        sudo apt install -y unace unrar zip unzip p7zip-full p7zip-rar sharutils rar uudeview mpack arj cabextract device-tree-compiler liblzma-dev brotli liblz4-tool axel gawk aria2 detox cpio rename liblz4-dev jq git-lfs || abort "Setup Failed!"

    elif command -v dnf > /dev/null 2>&1; then

        echo -e "${PURPLE}Fedora Based Distro Detected${NORMAL}"
        sleep 1
        echo -e "${BLUE}>> Installing Required Packages...${NORMAL}"
        sleep 1

        # "dnf" automatically updates repos before installing packages
        sudo dnf install -y unace unrar zip unzip sharutils uudeview arj cabextract file-roller dtc brotli axel aria2 detox cpio lz4 xz-devel p7zip p7zip-plugins git-lfs || abort "Setup Failed!"

    elif command -v pacman > /dev/null 2>&1; then

        echo -e "${PURPLE}Arch or Arch Based Distro Detected${NORMAL}"
        sleep 1
        echo -e "${BLUE}>> Installing Required Packages...${NORMAL}"
        sleep 1

        sudo pacman -Syyu --needed --noconfirm >/dev/null || abort "Setup Failed!"
        sudo pacman -Sy --noconfirm unace unrar p7zip sharutils uudeview arj cabextract file-roller dtc brotli axel gawk aria2 detox cpio lz4 jq git-lfs || abort "Setup Failed!"

    elif command -v zypper > /dev/null 2>&1; then

        echo -e "${PURPLE}openSUSE Detected${NORMAL}"
        sleep 1
        echo -e "${BLUE}>> Installing Required Packages...${NORMAL}"
        sleep 1

        sudo zypper --non-interactive install 7zip unzip zip unrar dtc brotli lz4 aria2 cpio gawk jq cabextract git-lfs || abort "Setup Failed!"

    else

        echo -e "${PURPLE}Unsupported Linux package manager; skipping system packages.${NORMAL}"

    fi

elif [[ "$OS_NAME" == "Darwin" ]]; then

    echo -e "${PURPLE}macOS Detected${NORMAL}"
    sleep 1
    echo -e "${BLUE}>> Installing Required Packages...${NORMAL}"
    sleep 1
    brew install protobuf xz brotli lz4 aria2 detox coreutils p7zip gawk git-lfs || abort "Setup Failed!"

fi

sleep 1

# Install `uv`
if ! command -v uv > /dev/null 2>&1; then
    echo -e "${BLUE}>> Installing uv for python packages...${NORMAL}"
    sleep 1
    curl -LsSf https://astral.sh/uv/install.sh | sh || abort "Setup Failed!"
fi

echo -e "${GREEN}Setup Complete!${NORMAL}"
exit 0
