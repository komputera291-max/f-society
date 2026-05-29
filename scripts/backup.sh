#!/bin/bash
# BlackHelix Tools — BACKUP SCRIPT
# Author: ARIF
# "SELALU BACKUP SEBELUM GAS!"

SCRIPT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$SCRIPT_DIR" || exit 1

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

BACKUP_DIR="$HOME/fsociety_backups"
DATE_STAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_NAME="fsociety_backup_$DATE_STAMP"
BACKUP_PATH="$BACKUP_DIR/$BACKUP_NAME"

echo -e "${CYAN}"
echo "╔═══════════════════════════════════════════════════╗"
echo "║    BlackHelix Tools TOOL SUITE — BACKUP           ║"
echo "╚═══════════════════════════════════════════════════╝"
echo -e "${NC}"

# Create backup directory
mkdir -p "$BACKUP_DIR"
mkdir -p "$BACKUP_PATH"

echo -e "${YELLOW}[!] Memulai backup BlackHelix-Tools...${NC}"
echo -e "${YELLOW}[!] Backup location: $BACKUP_PATH${NC}"
echo ""

# Backup core files
echo -e "${CYAN}[*] Backing up core files...${NC}"
cp -r "$SCRIPT_DIR/core" "$BACKUP_PATH/" 2>/dev/null && echo -e "${GREEN}  [+] Core files backed up${NC}" || echo -e "${RED}  [-] Gagal backup core${NC}"

# Backup config
echo -e "${CYAN}[*] Backing up config files...${NC}"
cp -r "$SCRIPT_DIR/config" "$BACKUP_PATH/" 2>/dev/null && echo -e "${GREEN}  [+] Config backed up${NC}" || echo -e "${YELLOW}  [!] No config directory${NC}"

# Backup modules
echo -e "${CYAN}[*] Backing up modules...${NC}"
cp -r "$SCRIPT_DIR/modules" "$BACKUP_PATH/" 2>/dev/null && echo -e "${GREEN}  [+] Modules backed up${NC}" || echo -e "${YELLOW}  [!] No modules directory${NC}"

# Backup scripts
echo -e "${CYAN}[*] Backing up scripts...${NC}"
cp -r "$SCRIPT_DIR/scripts" "$BACKUP_PATH/" 2>/dev/null && echo -e "${GREEN}  [+] Scripts backed up${NC}" || echo -e "${YELLOW}  [!] No scripts directory${NC}"

# Backup wordlists
echo -e "${CYAN}[*] Backing up wordlists...${NC}"
cp -r "$SCRIPT_DIR/wordlists" "$BACKUP_PATH/" 2>/dev/null && echo -e "${GREEN}  [+] Wordlists backed up${NC}" || echo -e "${YELLOW}  [!] No wordlists directory${NC}"

# Backup reports and output
if [[ -d "$SCRIPT_DIR/reports" && $(ls -A "$SCRIPT_DIR/reports" 2>/dev/null) ]]; then
    echo -e "${CYAN}[*] Backing up reports...${NC}"
    cp -r "$SCRIPT_DIR/reports" "$BACKUP_PATH/" 2>/dev/null && echo -e "${GREEN}  [+] Reports backed up${NC}"
fi

if [[ -d "$SCRIPT_DIR/output" && $(ls -A "$SCRIPT_DIR/output" 2>/dev/null) ]]; then
    echo -e "${CYAN}[*] Backing up output data...${NC}"
    cp -r "$SCRIPT_DIR/output" "$BACKUP_PATH/" 2>/dev/null && echo -e "${GREEN}  [+] Output data backed up${NC}"
fi

if [[ -d "$SCRIPT_DIR/logs" && $(ls -A "$SCRIPT_DIR/logs" 2>/dev/null) ]]; then
    echo -e "${CYAN}[*] Backing up logs...${NC}"
    cp -r "$SCRIPT_DIR/logs" "$BACKUP_PATH/" 2>/dev/null && echo -e "${GREEN}  [+] Logs backed up${NC}"
fi

# Backup main scripts
echo -e "${CYAN}[*] Backing up root scripts...${NC}"
cp "$SCRIPT_DIR/fsociety.sh" "$BACKUP_PATH/" 2>/dev/null
cp "$SCRIPT_DIR/install.sh" "$BACKUP_PATH/" 2>/dev/null
echo -e "${GREEN}  [+] Root scripts backed up${NC}"

# Create archive
echo ""
echo -e "${CYAN}[*] Creating compressed archive...${NC}"
ARCHIVE_FILE="$BACKUP_DIR/${BACKUP_NAME}.tar.gz"
tar -czf "$ARCHIVE_FILE" -C "$BACKUP_DIR" "$BACKUP_NAME" 2>/dev/null

if [[ $? -eq 0 ]]; then
    rm -rf "$BACKUP_PATH"
    echo -e "${GREEN}  [+] Archive created: $ARCHIVE_FILE${NC}"
else
    echo -e "${YELLOW}  [!] Archive gagal, backup tetap di: $BACKUP_PATH${NC}"
    ARCHIVE_FILE="$BACKUP_PATH"
fi

# Calculate size
BACKUP_SIZE=$(du -sh "$ARCHIVE_FILE" | cut -f1)

echo ""
echo -e "${GREEN}"
echo "╔═══════════════════════════════════════════════════╗"
echo "║    BACKUP SELESAI!                                ║"
echo "║                                                   ║"
echo "║   Location: $BACKUP_DIR/                          ║"
echo -e "║   Size:     $BACKUP_SIZE                          ║"
echo "║   File:     ${BACKUP_NAME}.tar.gz                               ║"
echo "╚═══════════════════════════════════════════════════╝"
echo -e "${NC}"

# Cleanup old backups (keep last 5)
echo ""
echo -e "${YELLOW}[!] Membersihkan backup lama (menyisakan 5 terakhir)...${NC}"
ls -t "$BACKUP_DIR"/*.tar.gz 2>/dev/null | tail -n +6 | while read -r old_backup; do
    rm -f "$old_backup"
    echo -e "${DIM}  [•] Hapus: $(basename "$old_backup")${NC}"
done
echo -e "${GREEN}  [+] Backup lama dibersihkan${NC}"

echo ""
echo -e "${CYAN}[*] Untuk restore: tar -xzf $ARCHIVE_FILE -C /${NC}"
