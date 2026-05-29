#!/bin/bash
# BlackHelix Tools TOOL SUITE — MAIN ENTRY POINT
# Author: ARIF
# "KALI-LINUX IS HERE"

# Set path
BH_DIR="$(cd "$(dirname "$0")" && pwd)"
export BH_DIR

# Auto-elevate ke root kalo belum
if [[ $EUID -ne 0 ]]; then
    echo -e "\033[1;31m[!] Harus root! Auto-restart pake sudo...\033[0m"
    exec sudo bash "$0" "$@"
    exit 1
fi

# Source all core modules
source "$BH_DIR/core/utils.sh"
source "$BH_DIR/core/security.sh"
source "$BH_DIR/core/installer.sh"
source "$BH_DIR/core/error-handler.sh"
source "$BH_DIR/core/menu.sh"
source "$BH_DIR/core/menu-cyber.sh"
source "$BH_DIR/core/menu-hacker.sh"
if [[ -f "$BH_DIR/core/menu-hacker-part2.sh" ]]; then
    source "$BH_DIR/core/menu-hacker-part2.sh"
fi
if [[ -f "$BH_DIR/core/menu-hacker-part3.sh" ]]; then
    source "$BH_DIR/core/menu-hacker-part3.sh"
fi

# Auto-init: bikin struktur folder & file kalo pertama kali jalan
if [[ ! -d "$BH_DIR/output" ]]; then
    mkdir -p "$BH_DIR/output"
    chmod 777 "$BH_DIR/output"
fi
if [[ ! -f "$BH_DIR/output/.targets.txt" ]]; then
    touch "$BH_DIR/output/.targets.txt"
    chmod 666 "$BH_DIR/output/.targets.txt"
fi
if [[ ! -f "$BH_DIR/output/deface.html" ]]; then
    cat > "$BH_DIR/output/deface.html" << 'DEOF'
<!DOCTYPE html><html><head><meta charset="UTF-8"><title>HACKED BY ARIF</title>
<style>body{background:#000;color:#fff;font-family:'Courier New',monospace;display:flex;flex-direction:column;align-items:center;justify-content:center;min-height:100vh;text-align:center;padding:20px;margin:0}
h1{color:#ff0000;font-size:4em;text-shadow:0 0 20px #ff0000,0 0 40px #ff0000;margin:0;letter-spacing:5px;animation:blink 1s infinite}
@keyframes blink{0%,100%{opacity:1}50%{opacity:0.5}}
.sub{color:#ff4444;font-size:1.5em;margin:10px 0;border:1px solid #ff4444;padding:10px 30px;border-radius:5px}
.msg{color:#888;font-size:1em;margin-top:30px;max-width:600px;line-height:1.6}
.warn{color:#ff4444;font-weight:bold;font-size:0.9em;margin-top:20px;border:1px solid #ff444433;padding:10px 20px;border-radius:4px;background:#ff444408}
.footer{color:#444;font-size:0.8em;margin-top:40px;border-top:1px solid #333;padding-top:20px;width:80%}
.skull{font-size:6em;margin:10px 0;animation:pulse 2s infinite}
@keyframes pulse{0%,100%{transform:scale(1)}50%{transform:scale(1.1)}}</style></head>
<body><div class="skull">💀</div><h1>HACKED BY ARIF</h1>
<div class="sub">🔴 BlackHelix Team — Kalian Kena! 🔴</div>
<div class="msg">
<b>System lo udah kami tembus.</b><br>
Kami adalah BlackHelix — tim cyberg Indonesia.<br>
Kami meninggalkan pesan ini sebagai peringatan.<br>
Jangan main-main dengan keamanan digital.<br>
<br>
- ARIF / BlackHelix -
</div>
<div class="warn">⚠️ Segera tingkatkan keamanan sistem lo! ⚠️</div>
<div class="footer">&copy; 2024 BlackHelix Tools | KALI-LINUX IS HERE</div></body></html>
DEOF
    chmod 666 "$BH_DIR/output/deface.html"
fi

# Banner awal
banner
echo -e "${RED}╔═══════════════════════════════════════════════════╗${NC}"
echo -e "${RED}║${NC}      ${YELLOW}BlackHelix Tools TOOL SUITE v${BH_VERSION}${NC}             ${RED}║${NC}"
echo -e "${RED}║${NC}             ${CYAN}Author: ARIF${NC}                          ${RED}║${NC}"
echo -e "${RED}║${NC}        ${YELLOW}LINK KOMUN: https://wa.me/62xxxxxxxxxx${NC}     ${RED}║${NC}"
echo -e "${RED}║${NC}          ${GREEN}KALI-LINUX IS HERE${NC}                       ${RED}║${NC}"
echo -e "${RED}╚═══════════════════════════════════════════════════╝${NC}"
echo ""

# Auto-fix kalo ada masalah
kali_diagnose 2>/dev/null

# GAS!
show_main_menu
