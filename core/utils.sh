#!/bin/bash
# BlackHelix Tools TOOL SUITE — CORE UTILITIES
# Author: ARIF
# KALI-LINUX IS HERE

BH_VERSION="2.0"
BH_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
F_CONFIG="$BH_DIR/config/settings.conf"

# Warna — biar keliatan keren
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'
BOLD='\033[1m'
DIM='\033[2m'
BLINK='\033[5m'
NC='\033[0m'

banner() {
    clear
    echo -e "${RED}"
    echo " █████╗ ██████╗ ██╗███████╗"
    echo "██╔══██╗██╔══██╗██║██╔════╝"
    echo "███████║██████╔╝██║█████╗  "
    echo "██╔══██║██╔══██╗██║██╔══╝  "
    echo "██║  ██║██║  ██║██║██║     "
    echo "╚═╝  ╚═╝╚═╝  ╚═╝╚═╝╚═╝     "
    echo -e "${NC}"
    echo -e "${YELLOW}════════════════════════════════════════════${NC}"
    echo -e "${GREEN}  BlackHelix Tools TOOL SUITE v${BH_VERSION}${NC}"
    echo -e "${RED}  AUTHOR: ARIF${NC}"
    echo -e "${CYAN}  LINK KOMUN: https://wa.me/62xxxxxxxxxx${NC}"
    echo -e "${YELLOW}  \"KALI-LINUX IS HERE\"${NC}"
    echo -e "${YELLOW}════════════════════════════════════════════${NC}"
    echo ""
}

header() {
    local title="$1"
    local title_len=${#title}
    local box_inner=47
    local pad=$((box_inner - title_len - 1))
    echo -e "${BLUE}┌─────────────────────────────────────────────────┐${NC}"
    printf "${BLUE}│${NC} ${BOLD}${WHITE}%s${NC}%${pad}s${BLUE}│${NC}\n" "$title" ""
    echo -e "${BLUE}└─────────────────────────────────────────────────┘${NC}"
}

info() {
    echo -e "${CYAN}[INFO]${NC} $1"
}

success() {
    echo -e "${GREEN}[+]${NC} $1"
}

warning() {
    echo -e "${YELLOW}[!]${NC} $1"
}

error() {
    echo -e "${RED}[-]${NC} $1"
}

danger() {
    echo -e "${RED}[!]${NC} $1"
}

input() {
    echo -ne "${GREEN}[→]${NC} $1: "
}

pause() {
    echo ""
    echo -ne "${YELLOW}[+] Tekan Enter buat lanjut...${NC}"
    read -r
}

check_root() {
    if [[ $EUID -ne 0 ]]; then
        error "Lu harus jalanin sebagai ROOT, goblog!"
        echo "Coba: sudo bash fsociety.sh"
        exit 1
    fi
}

check_internet() {
    if ! ping -c 1 8.8.8.8 &>/dev/null; then
        warning "Koneksi internet bermasalah. Some features might not work."
        return 1
    fi
    return 0
}

spin() {
    local pid=$1
    local msg="$2"
    local spin='⣾⣽⣻⢿⡿⣟⣯⣷'
    local i=0
    while kill -0 "$pid" 2>/dev/null; do
        i=$(( (i+1) % ${#spin} ))
        echo -ne "\r${CYAN}[${spin:$i:1}]${NC} $msg"
        sleep 0.1
    done
    echo -ne "\r${GREEN}[+]${NC} $msg\n"
}

confirm() {
    local msg="$1"
    echo -ne "${YELLOW}[?]${NC} $msg (y/n): "
    read -r ans
    [[ "$ans" == "y" || "$ans" == "Y" || "$ans" == "yes" ]]
}

get_time() {
    date '+%H:%M:%S'
}

log() {
    local msg="$1"
    local logfile="$BH_DIR/logs/fsociety.log"
    mkdir -p "$BH_DIR/logs"
    echo "[$(get_time)] $msg" >> "$logfile"
}

typewriter() {
    local text="$1"
    local delay="${2:-0.02}"
    for ((i=0; i<${#text}; i++)); do
        echo -ne "${text:$i:1}"
        sleep "$delay"
    done
    echo ""
}

check_dependency() {
    local cmd="$1"
    if ! command -v "$cmd" &>/dev/null; then
        return 1
    fi
    return 0
}

get_ip() {
    curl -s ifconfig.me 2>/dev/null || echo "UNKNOWN"
}

get_os() {
    cat /etc/os-release 2>/dev/null | grep "PRETTY_NAME" | cut -d'"' -f2 || echo "Kali Linux"
}
