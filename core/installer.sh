#!/bin/bash
# BlackHelix Tools — SMART DEPENDENCY INSTALLER
# Author: ARIF
# Cuma install dep yang dipilih doang, gak boros!

INSTALLER_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$INSTALLER_DIR/core/utils.sh"

install_if_missing() {
    local pkg="$1"
    if ! dpkg -s "$pkg" &>/dev/null; then
        warning "$pkg belum terinstall. Install pake apt..."
        sudo apt-get install -y "$pkg" &>/tmp/fsociety_install.log
        if [[ $? -eq 0 ]]; then
            success "$pkg berhasil terinstall! "
            log "INSTALLED: $pkg"
        else
            error "$pkg gagal install! Cek /tmp/fsociety_install.log"
            log "FAILED INSTALL: $pkg"
            return 1
        fi
    else
        info "$pkg sudah terinstall "
    fi
    return 0
}

check_python_dep() {
    local py_pkg="$1"
    if ! python3 -c "import $py_pkg" &>/dev/null; then
        warning "Python package '$py_pkg' belum terinstall. Install..."
        sudo pip3 install "$py_pkg" &>/tmp/fsociety_pip.log
        if [[ $? -eq 0 ]]; then
            success "Python $py_pkg terinstall!"
        else
            error "Gagal install $py_pkg. Cek /tmp/fsociety_pip.log"
            return 1
        fi
    fi
}

kali_fix_apt() {
    info "Cek APT repository Kali..."
    if ! grep -r "kali" /etc/apt/sources.list /etc/apt/sources.list.d/ &>/dev/null; then
        warning "APT sources Kali gak ditemukan! Fix auto..."
        echo "deb https://http.kali.org/kali kali-rolling main non-free contrib" | sudo tee /etc/apt/sources.list
        echo "deb-src https://http.kali.org/kali kali-rolling main non-free contrib" | sudo tee -a /etc/apt/sources.list
        success "Sources list di-fix!"
    fi
    
    info "Update apt cache..."
    sudo apt-get update -qq 2>/dev/null || sudo apt-get update &>/tmp/fsociety_apt_update.log
}

install_tool_wrapper() {
    local tool_name="$1"
    local binary="$2"
    local apt_pkg="$3"
    
    info "Cek $tool_name..."
    
    if command -v "$binary" &>/dev/null; then
        success "$tool_name siap digunakan!"
        return 0
    fi
    
    if [[ -n "$apt_pkg" ]]; then
        warning "$tool_name belum ada. Install $apt_pkg..."
        sudo apt-get install -y "$apt_pkg" &>/tmp/fsociety_install.log
        if [[ $? -eq 0 ]]; then
            success "$tool_name berhasil diinstall!"
            return 0
        fi
    fi
    
    error "$tool_name gagal diinstall. Check koneksi internet."
    return 1
}
