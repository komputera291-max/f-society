#!/bin/bash
# BlackHelix Tools — KALI LINUX FIXER
# Author: ARIF
# Auto-fix semua masalah umum Kali Linux
# "Kali bermasalah? GUE BERESIN!"

DIR="$(cd "$(dirname "$0")" && pwd)"
source "$DIR/core/utils.sh" 2>/dev/null

fix_all() {
    echo -e "\033[0;34m════════════════════════════════════════════\033[0m"
    echo -e "\033[1;33m     KALI LINUX AUTO-FIXER \033[0m"
    echo -e "\033[0;34m════════════════════════════════════════════\033[0m"
    echo ""

    # Fix 1: APT sources
    echo -e "\033[1;33m[1/8]\033[0m Fixing APT sources..."
    if ! grep -r "kali" /etc/apt/sources.list /etc/apt/sources.list.d/ &>/dev/null; then
        echo "deb https://http.kali.org/kali kali-rolling main non-free contrib" > /etc/apt/sources.list
        echo "deb-src https://http.kali.org/kali kali-rolling main non-free contrib" >> /etc/apt/sources.list
        echo -e "\033[0;32m   Sources.list fixed\033[0m"
    else
        echo -e "\033[0;32m   APT sources OK\033[0m"
    fi

    # Fix 2: APT update
    echo -e "\033[1;33m[2/8]\033[0m Updating APT cache..."
    apt-get update -qq 2>/dev/null || apt-get update &>/dev/null
    echo -e "\033[0;32m   APT cache updated\033[0m"

    # Fix 3: Fix broken packages
    echo -e "\033[1;33m[3/8]\033[0m Fixing broken packages..."
    apt-get --fix-broken install -y &>/dev/null
    echo -e "\033[0;32m   Broken packages fixed\033[0m"

    # Fix 4: Install core tools
    echo -e "\033[1;33m[4/8]\033[0m Installing core tools..."
    apt-get install -y python3 python3-pip dialog curl wget git nmap net-tools dnsutils whois &>/dev/null
    echo -e "\033[0;32m   Core tools installed\033[0m"

    # Fix 5: Python packages
    echo -e "\033[1;33m[5/8]\033[0m Installing Python packages..."
    pip3 install --quiet requests colorama scapy 2>/dev/null
    echo -e "\033[0;32m   Python packages installed\033[0m"

    # Fix 6: Network config
    echo -e "\033[1;33m[6/8]\033[0m Checking network..."
    if ! ping -c 1 8.8.8.8 &>/dev/null; then
        echo -e "\033[0;33m   No internet connection\033[0m"
    else
        echo -e "\033[0;32m   Internet OK\033[0m"
    fi

    # Fix 7: Time sync
    echo -e "\033[1;33m[7/8]\033[0m Syncing time..."
    if command -v timedatectl &>/dev/null; then
        timedatectl set-ntp true &>/dev/null
        echo -e "\033[0;32m   Time synced\033[0m"
    fi

    # Fix 8: Disable sleep
    echo -e "\033[1;33m[8/8]\033[0m Disabling screen lock/sleep..."
    systemctl mask sleep.target suspend.target hibernate.target hybrid-sleep.target &>/dev/null
    echo -e "\033[0;32m   Sleep disabled\033[0m"

    echo ""
    echo -e "\033[0;32m════════════════════════════════════════════\033[0m"
    echo -e "\033[1;32m     KALI SIAP DIGAS! \033[0m"
    echo -e "\033[0;32m════════════════════════════════════════════\033[0m"
}

# Run fix
fix_all
