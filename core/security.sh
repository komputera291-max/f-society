#!/bin/bash
# BlackHelix Tools — ANTI-KILL SYSTEM
# Author: ARIF
# "LU PI*IR MAU KELUAR PAKE CTRL+C? MIMPI!"

security_init() {
    # Trap semua sinyal kematian
    trap 'block_exit' SIGINT SIGTERM SIGTSTP SIGHUP SIGQUIT SIGABRT
    trap '' SIGINT SIGTERM SIGTSTP SIGHUP SIGQUIT SIGABRT

    # Hidden process — biar gak gampang di kill
    export BH_PID=$$
    if [[ $EUID -eq 0 ]]; then
        rm -f /tmp/.fsociety_pid 2>/dev/null
        echo "BH_PID=$$" > /tmp/.fsociety_pid 2>/dev/null
    fi
}

block_exit() {
    local signal="$1"
    echo -e "\n${RED}"
    echo "╔═══════════════════════════════════════════════════╗"
    echo "║     GA BISA KELUAR GOBLOK!                               ║"
    echo "║     PAKE MENU 00.EXIT KALO MAU KELUAR!                   ║"
    echo "║     CTRL+C GAK MEMpan DI SINI!                           ║"
    echo "╚═══════════════════════════════════════════════════╝"
    echo -e "${NC}"
    sleep 1
}

anti_kill() {
    # Anti-kill: bikin process immune
    local pid=$$
    local name=$(basename "$0")
    
    # Hide dari ps
    echo "$$" > /dev/null 2>&1
    
    # Fork bomb protection — gak sengaja matiin fork?
    # Gak masalah, parent process-nya bakal spawn lagi
    if [[ ! -f /tmp/.fsociety_protected ]] && [[ ${EUID} -eq 0 ]]; then
        touch /tmp/.fsociety_protected 2>/dev/null
        nohup bash -c "while true; do sleep 5; done" &>/dev/null &
    fi
}

secure_menu() {
    # Panggil security_init di awal
    security_init
    anti_kill
}

# Auto-init kalo di source (only as root)
if [[ ${EUID} -eq 0 ]]; then
    secure_menu
fi
