#!/bin/bash
# BlackHelix Tools TOOL SUITE — INSTALLER
# Author: ARIF
# "ONE COMMAND TO RULE THEM ALL"

echo "╔═══════════════════════════════════════════════════╗"
echo "║         BlackHelix Tools TOOL SUITE INSTALLER            ║"
echo "║              Author: ARIF                                ║"
echo "╚═══════════════════════════════════════════════════╝"
echo ""

# Check if running as root
if [[ $EUID -ne 0 ]]; then
    echo -e "\033[0;31m[-] Harus jalan sebagai ROOT!\033[0m"
    echo "    sudo bash install.sh"
    exit 1
fi

BH_DIR="$(cd "$(dirname "$0")" && pwd)"
echo "[*] Installing BlackHelix-Tools Tool Suite to: $BH_DIR"

# Make fsociety.sh executable
chmod +x "$BH_DIR/fsociety.sh"

# Install dependencies
echo ""
echo "[*] Installing system dependencies..."
apt-get update -qq 2>/dev/null
apt-get install -y python3 python3-pip dialog curl wget git nmap hydra john aircrack-ng sqlmap nikto dnsutils net-tools whois macchanger tor proxychains4 2>/dev/null

# Install Python packages
echo "[*] Installing Python packages..."
pip3 install requests colorama scapy beautifulsoup4 paramiko 2>/dev/null

# Create symlink
ln -sf "$BH_DIR/fsociety.sh" /usr/local/bin/fsociety 2>/dev/null

# Make all scripts executable
find "$BH_DIR" -name "*.sh" -exec chmod +x {} \;
find "$BH_DIR" -name "*.py" -exec chmod +x {} \;

# Create logs directory
mkdir -p "$BH_DIR/logs"
mkdir -p "$BH_DIR/reports"
mkdir -p "$BH_DIR/screenshots"

# Create wordlists placeholder
echo "[*] Generating wordlists..."
mkdir -p "$BH_DIR/wordlists/passwords"
mkdir -p "$BH_DIR/wordlists/usernames"

# common passwords
cat > "$BH_DIR/wordlists/passwords/common.txt" << 'EOF'
123456
password
12345678
qwerty
123456789
12345
1234
111111
1234567
sunshine
qwerty123
iloveyou
princess
admin
welcome
666666
abc123
football
123123
monkey
654321
!@#$%^&*
charlie
aa123456
donald
password1
qwerty12345
1234567890
letmein
baseball
adobe123
admin123
master
login
hello
shadow
solo
666666
batman
trustno1
11111111
samsung
123654
access
passw0rd
ashley
michael
ninja
mustang
EOF

# common usernames
cat > "$BH_DIR/wordlists/usernames/common.txt" << 'EOF'
admin
root
user
test
guest
administrator
admin123
super
manager
support
webmaster
info
contact
sales
office
help
sysadmin
postmaster
hostmaster
mail
ftp
nobody
oracle
mysql
postgres
sa
backup
demo
operator
service
EOF

# common directories
cat > "$BH_DIR/wordlists/directories/common.txt" << 'EOF'
admin
login
wp-admin
administrator
backup
test
dev
api
config
uploads
css
js
images
img
assets
static
public
private
tmp
temp
logs
cache
db
database
sql
phpmyadmin
panel
cpanel
dashboard
user
users
download
uploads
files
server
status
help
doc
docs
documentation
readme
changelog
license
about
contact
EOF

echo ""
echo "╔═══════════════════════════════════════════════════╗"
echo "║                 INSTALLASI SELESAI!                      ║"
echo "║                                                          ║"
echo "║           Jalankan: sudo bash fsociety.sh                ║"
echo "║                Atau: sudo fsociety                       ║"
echo "╚═══════════════════════════════════════════════════╝"
