#!/bin/bash
# BlackHelix Tools — UPDATE SCRIPT
# Author: ARIF
# "UPDATE — KALI-LINUX IS HERE"

SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$SCRIPT_DIR" || exit 1

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${CYAN}"
echo "╔═══════════════════════════════════════════════════╗"
echo "║    BlackHelix Tools TOOL SUITE — UPDATE           ║"
echo "╚═══════════════════════════════════════════════════╝"
echo -e "${NC}"

# Check root
if [[ $EUID -ne 0 ]]; then
    echo -e "${RED}[-] Harus jalan sebagai ROOT!${NC}"
    echo "    sudo bash scripts/update.sh"
    exit 1
fi

echo -e "${YELLOW}[!] Memulai update BlackHelix-Tools Tool Suite...${NC}"
echo ""

# Update via git if available
if [[ -d .git ]]; then
    echo -e "${CYAN}[*] Git repository detected. Pulling latest changes...${NC}"
    git fetch --all 2>/dev/null
    git pull origin main 2>/dev/null || git pull origin master 2>/dev/null
    if [[ $? -eq 0 ]]; then
        echo -e "${GREEN}[+] Repository updated!${NC}"
    else
        echo -e "${YELLOW}[!] Git pull gagal. Melanjutkan update manual...${NC}"
    fi
else
    echo -e "${YELLOW}[!] Bukan git repository. Update via package manager...${NC}"
fi

# Update APT packages
echo ""
echo -e "${CYAN}[*] Updating system packages...${NC}"
apt-get update -qq 2>/dev/null
echo -e "${GREEN}[+] APT cache updated!${NC}"

# Install/update dependencies
echo ""
echo -e "${CYAN}[*] Installing/updating dependencies...${NC}"
DEPS=(
    "python3" "python3-pip" "dialog" "curl" "wget" "git"
    "nmap" "nikto" "sqlmap" "hydra" "john" "aircrack-ng"
    "metasploit-framework" "wireshark" "ettercap-graphical"
    "macchanger" "netcat-openbsd" "ncat" "socat"
    "proxychains4" "tor" "dnsutils" "net-tools"
    "whatweb" "wfuzz" "dirb" "gobuster" "ffuf"
    "sslstrip" "dsniff" "arpspoof" "hostapd" "dnsmasq"
    "reaver" "bully" "bluez" "hping3" "crunch" "cewl"
    "theharvester" "recon-ng" "exploitdb" "wpscan"
    "joomscan" "masscan" "steghide" "exiftool" "binutils"
    "openssl" "hashcat" "cmake" "build-essential"
)

for dep in "${DEPS[@]}"; do
    if ! dpkg -s "$dep" &>/dev/null; then
        echo -e "${YELLOW}[+] Installing $dep...${NC}"
        apt-get install -y "$dep" &>/tmp/fsociety_update.log
        if [[ $? -eq 0 ]]; then
            echo -e "${GREEN}  [+] $dep installed${NC}"
        else
            echo -e "${RED}  [-] $dep gagal install${NC}"
        fi
    else
        echo -e "${DIM}  [•] $dep sudah terinstall${NC}"
    fi
done

# Update Python packages
echo ""
echo -e "${CYAN}[*] Updating Python packages...${NC}"
pip3 install --upgrade requests colorama scapy beautifulsoup4 paramiko 2>/dev/null
echo -e "${GREEN}[+] Python packages updated!${NC}"

# Make all scripts executable
echo ""
echo -e "${CYAN}[*] Setting executable permissions...${NC}"
find "$SCRIPT_DIR" -name "*.sh" -exec chmod +x {} \; 2>/dev/null
find "$SCRIPT_DIR" -name "*.py" -exec chmod +x {} \; 2>/dev/null
echo -e "${GREEN}[+] Permissions updated!${NC}"

# Create necessary directories
echo ""
echo -e "${CYAN}[*] Creating directories...${NC}"
mkdir -p "$SCRIPT_DIR/logs"
mkdir -p "$SCRIPT_DIR/reports"
mkdir -p "$SCRIPT_DIR/screenshots"
mkdir -p "$SCRIPT_DIR/output"
echo -e "${GREEN}[+] Directories created!${NC}"

# Update symlink
echo ""
echo -e "${CYAN}[*] Updating symlink...${NC}"
ln -sf "$SCRIPT_DIR/fsociety.sh" /usr/local/bin/fsociety 2>/dev/null
echo -e "${GREEN}[+] Symlink updated!${NC}"

# Update fsociety.sh
chmod +x "$SCRIPT_DIR/fsociety.sh"

echo ""
echo -e "${GREEN}"
echo "╔═══════════════════════════════════════════════════╗"
echo "║    UPDATE SELESAI!                                ║"
echo "║                                                   ║"
echo "║   Jalankan: sudo bash fsociety.sh                 ║"
echo "║   Atau: sudo fsociety                             ║"
echo "╚═══════════════════════════════════════════════════╝"
echo -e "${NC}"
