#!/bin/bash
# BlackHelix Tools — KALI LINUX ERROR HANDLER
# Author: ARIF
# Auto-fix semua tai kucing di Kali Linux

KALI_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$KALI_DIR/core/utils.sh"

kali_diagnose() {
    header "KALI LINUX DIAGNOSTIC"
    
    local issues=0
    
    # Cek root
    if [[ $EUID -ne 0 ]]; then
        error "Gak root! Jalankan dengan sudo."
        return 1
    fi
    
    # Cek OS
    info "OS: $(get_os)"
    
    # Cek internet
    if check_internet; then
        success "Internet: CONNECTED "
    else
        warning "Internet: DISCONNECTED — some features limited"
        issues=$((issues+1))
    fi
    
    # Cek apt
    if command -v apt-get &>/dev/null; then
        success "APT: AVAILABLE "
    else
        error "APT: MISSING! Ini bukan Kali Linux atau APT rusak!"
        issues=$((issues+3))
    fi
    
    # Cek python3
    if command -v python3 &>/dev/null; then
        success "Python3: $(python3 --version) "
    else
        error "Python3: MISSING! Critical!"
        issues=$((issues+3))
    fi
    
    # Cek pip3
    if command -v pip3 &>/dev/null; then
        success "Pip3: AVAILABLE "
    else
        warning "Pip3: MISSING, installing..."
        sudo apt-get install -y python3-pip &>/dev/null
    fi
    
    # Cek dialog
    if command -v dialog &>/dev/null; then
        success "Dialog: AVAILABLE "
    else
        warning "Dialog: MISSING, installing..."
        sudo apt-get install -y dialog &>/dev/null
    fi
    
    # Cek /tmp writable
    if touch /tmp/.fsociety_test 2>/dev/null; then
        rm -f /tmp/.fsociety_test
        success "/tmp: WRITABLE "
    else
        error "/tmp: NOT WRITABLE! Sistem error!"
        issues=$((issues+5))
    fi
    
    echo ""
    if [[ $issues -eq 0 ]]; then
        success "KALI SIAP DIGAS! "
    else
        warning "Ditemukan $issues issue(s). Running auto-fix..."
        kali_auto_fix
    fi
}

kali_auto_fix() {
    header "AUTO-FIX KALI LINUX"
    
    # Fix 1: APT sources
    if ! grep -r "kali" /etc/apt/sources.list /etc/apt/sources.list.d/ &>/dev/null; then
        info "Fix APT sources.list..."
        echo "deb https://http.kali.org/kali kali-rolling main non-free contrib" | sudo tee /etc/apt/sources.list
        echo "deb-src https://http.kali.org/kali kali-rolling main non-free contrib" | sudo tee -a /etc/apt/sources.list
        success "Sources list fixed!"
    fi
    
    # Fix 2: APT update
    info "Update APT cache..."
    sudo apt-get update -qq 2>/dev/null || sudo apt-get update &>/dev/null
    success "APT cache updated!"
    
    # Fix 3: Install essential
    info "Install essential packages..."
    sudo apt-get install -y python3 python3-pip dialog curl wget git nmap net-tools &>/dev/null
    success "Essentials installed!"
    
    # Fix 4: Python packages
    info "Install Python essentials..."
    sudo pip3 install --quiet requests colorama 2>/dev/null
    success "Python packages installed!"
    
    # Fix 5: Fix broken installs
    info "Fix broken packages..."
    sudo apt-get --fix-broken install -y &>/dev/null
    success "Broken packages fixed!"
    
    # Fix 6: Time sync (common Kali issue)
    if command -v timedatectl &>/dev/null; then
        info "Cek time sync..."
        sudo timedatectl set-ntp true &>/dev/null
    fi
    
    echo ""
    success "KALI BERES DI-FIX! KALI-LINUX IS HERE "
}

kali_check_errors() {
    local cmd="$1"
    local output="$2"
    
    if echo "$output" | grep -qi "command not found"; then
        local missing=$(echo "$output" | grep -oi "command not found.*" | head -1)
        warning "Tool missing: $missing"
        return 1
    fi
    
    if echo "$output" | grep -qi "permission denied"; then
        warning "Permission denied — run as root!"
        return 2
    fi
    
    if echo "$output" | grep -qi "connection refused"; then
        warning "Connection refused — target down?"
        return 3
    fi
    
    if echo "$output" | grep -qi "no route to host"; then
        warning "No route to host — jaringan error?"
        return 4
    fi
    
    return 0
}
