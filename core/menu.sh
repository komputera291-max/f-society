#!/bin/bash
# BlackHelix Tools — INTERACTIVE MENU ENGINE
# Author: ARIF
# Menu elegant pake dialog, auto-loop, anti-pusing

MENU_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source "$MENU_DIR/core/utils.sh"
source "$MENU_DIR/core/installer.sh"
source "$MENU_DIR/core/error-handler.sh"
source "$MENU_DIR/core/security.sh"

# Initialize security
security_init

show_main_menu() {
    while true; do
        banner
        header " BlackHelix Tools TOOL SUITE "
        echo ""
        echo -e "${GREEN}  ┌─────────────────────────────────────────────┐${NC}"
        echo -e "${GREEN}  │${NC}  ${WHITE}PILIH MODE:${NC}                                ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}                                             ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[1]${NC} ${GREEN}CYBER SECURITY${NC} — Blue Team / Defense   ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[2]${NC} ${RED}HACKER${NC} — Red Team / Offense            ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}                                             ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[R]${NC} ${YELLOW}AUTO RECON${NC} — Scan → Vuln → Exploit     ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[B]${NC} ${YELLOW}BLUE TEAM${NC} — Lynis, YARA, Osquery       ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[T]${NC} ${YELLOW}THREAT INTEL${NC} — IOC scanner & STIX      ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[M]${NC} ${YELLOW}MALWARE ANALYZER${NC} — Static analysis     ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}                                             ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[D]${NC} ${YELLOW}DIAGNOSE${NC} — Cek & fix Kali Linux        ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[I]${NC} ${YELLOW}INSTALL ALL${NC} — Install semua tools      ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[A]${NC} ${YELLOW}ABOUT${NC} — Info tool suite                ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}                                             ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${RED}[00] EXIT${NC} — Keluar dari suite              ${GREEN}│${NC}"
        echo -e "${GREEN}  └─────────────────────────────────────────────┘${NC}"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih opsi: "
        read -r main_choice

        case $main_choice in
            1) show_cyber_security_menu ;;
            2) show_hacker_menu ;;
            [Rr]) run_auto_recon ;;
            [Bb]) show_blue_team_menu ;;
            [Tt]) show_threat_intel_menu ;;
            [Mm]) run_malware_analysis ;;
            [Dd]) kali_diagnose; pause ;;
            [Ii]) install_all_tools ;;
            [Aa]) show_about ;;
            00|0|exit|EXIT) confirm_exit ;;
            *) warning "Pilihan gak ada goblog!"; sleep 1 ;;
        esac
    done
}

confirm_exit() {
    echo ""
    echo -e "${RED}"
    echo "╔═══════════════════════════════════════╗"
    echo "║      YAKIN MAU KELUAR? (y/n)      ║"
    echo "╚═══════════════════════════════════════╝"
    echo -e "${NC}"
    echo -ne "${YELLOW}[?]${NC} Jawab: "
    read -r confirm
    if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then
        echo -e "${GREEN}"
        echo "╔═══════════════════════════════════════╗"
        echo "║     SAMPE JUMPA LAGI! - ARIF      ║"
        echo "╚═══════════════════════════════════════╝"
        echo -e "${NC}"
        rm -f /tmp/.fsociety_pid /tmp/.fsociety_protected 2>/dev/null
        exit 0
    fi
}

install_all_tools() {
    banner
    header " INSTALL ALL DEPENDENCIES"
    echo ""
    warning "Ini bakal install semua tools yang dibutuhin..."
    
    if ! confirm "Lanjutkan?"; then
        return
    fi
    
    local tools=(
        "python3" "python3-pip" "dialog" "curl" "wget" "git" "nmap"
        "nikto" "sqlmap" "hydra" "john" "aircrack-ng" "metasploit-framework"
        "burpsuite" "wireshark" "ettercap-graphical" "macchanger" "netcat-openbsd"
        "ncat" "socat" "proxychains4" "tor" "dnsutils" "net-tools"
    )
    
    sudo apt-get update -qq 2>/dev/null
    for tool in "${tools[@]}"; do
        install_if_missing "$tool"
    done
    
    sudo pip3 install requests colorama scapy beautifulsoup4 paramiko 2>/dev/null
    
    success "Semua tools selesai diinstall! "
    pause
}

show_about() {
    banner
    header " ABOUT BlackHelix Tools TOOL SUITE"
    echo ""
    echo -e "  ${GREEN}BlackHelix Tools TOOL SUITE v${BH_VERSION}${NC}"
    echo -e "  ${RED}Author: ARIF${NC}"
    echo -e "  ${CYAN}LINK KOMUN: https://wa.me/62xxxxxxxxxx${NC}"
    echo -e "  ${YELLOW}Terinspirasi dari Mr. Robot${NC}"
    echo ""
    echo -e "  ${WHITE} FITUR:${NC}"
    echo -e "    Cyber Security Mode — ${GREEN}150+ tools${NC}"
    echo -e "    Hacker Mode — ${RED}630+ tools${NC}"
    echo -e "   Smart Dependency Installer"
    echo -e "   Anti-Kill System (anti Ctrl+C)"
    echo -e "   Auto-Loop Menu"
    echo -e "    Kali Error Auto-Fix"
    echo -e "   Payload Factory (multi-platform)"
    echo -e "   Wordlists Generator"
    echo ""
    echo -e "  ${YELLOW}\"KALI-LINUX IS HERE\"${NC}"
    pause
}
