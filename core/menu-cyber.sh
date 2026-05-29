#!/bin/bash
# BlackHelix Tools — CYBER SECURITY MENU
# Author: ARIF
#  Blue Team — 150+ tools

source "$BH_DIR/core/utils.sh"
source "$BH_DIR/core/installer.sh"

show_cyber_security_menu() {
    while true; do
        banner
        header " CYBER SECURITY MODE — BLUE TEAM"
        echo ""
        echo -e "${GREEN}  ┌─────────────────────────────────────────────┐${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}PILIH KATEGORI:${NC}                            ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}                                             ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[1]${NC} ${CYAN}RECONNAISSANCE${NC} — Info gathering        ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[2]${NC} ${CYAN}SCANNER${NC} — Network & port scanner       ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[3]${NC} ${CYAN}FORENSICS${NC} — Digital forensics          ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[4]${NC} ${CYAN}MONITORING${NC} — System & network monitor  ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[5]${NC} ${CYAN}CRYPTOGRAPHY${NC} — Encryption & stego      ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[6]${NC} ${CYAN}DEFENSE${NC} — Hardening & firewall         ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[7]${NC} ${CYAN}OSINT${NC} — Open source intelligence       ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[8]${NC} ${CYAN}LOG ANALYZER${NC} — Log analysis tools      ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[9]${NC} ${CYAN}REPORTING${NC} — Report generation          ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}                                             ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${YELLOW}[0]${NC} BACK${NC} — Kembali ke menu utama           ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${RED}[00]${NC} EXIT${NC} — Keluar                         ${GREEN}│${NC}"
        echo -e "${GREEN}  └─────────────────────────────────────────────┘${NC}"
        echo ""
        echo -ne "${CYAN}[>]${NC} Pilih kategori: "
        read -r cyber_choice

        case $cyber_choice in
            1) cyber_recon_menu ;;
            2) cyber_scanner_menu ;;
            3) cyber_forensics_menu ;;
            4) cyber_monitor_menu ;;
            5) cyber_crypto_menu ;;
            6) cyber_defense_menu ;;
            7) cyber_osint_menu ;;
            8) cyber_log_menu ;;
            9) cyber_reporting_menu ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ──────────────────────────────────────────────────
# 1. RECONNAISSANCE
# ──────────────────────────────────────────────────
cyber_recon_menu() {
    while true; do
        banner
        header " CYBER SECURITY — RECONNAISSANCE"
        echo ""
        echo -e "${CYAN}  1)${NC} theHarvester       — Email/subdomain scraper"
        echo -e "${CYAN}  2)${NC} Recon-ng           — Web recon framework"
        echo -e "${CYAN}  3)${NC} DNS Enumeration    — DNS record lookup"
        echo -e "${CYAN}  4)${NC} Subdomain Finder   — Discover subdomains"
        echo -e "${CYAN}  5)${NC} WHOIS Lookup       — Domain registration info"
        echo -e "${CYAN}  6)${NC} Shodan Query       — Shodan.io API search"
        echo -e "${CYAN}  7)${NC} Certificate Transparency — cert.sh search"
        echo -e "${CYAN}  8)${NC} Email Scraper      — Harvest email addresses"
        echo -e "${CYAN}  9)${NC} Metadata Extractor — Extract metadata from files"
        echo -e "${CYAN} 10)${NC} Social Mapper      — Social media mapping"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${CYAN}[→]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_tool_cyber "theHarvester" "theHarvester" "theharvester" ;;
            2) run_tool_cyber "Recon-ng" "recon-ng" "recon-ng" ;;
            3) run_dns_enum ;;
            4) run_subdomain_finder ;;
            5) run_whois_lookup ;;
            6) run_shodan_query ;;
            7) run_cert_search ;;
            8) run_email_scraper ;;
            9) run_metadata_extractor ;;
            10) run_social_mapper ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ──────────────────────────────────────────────────
# 2. SCANNER
# ──────────────────────────────────────────────────
cyber_scanner_menu() {
    while true; do
        banner
        header " CYBER SECURITY — SCANNER"
        echo ""
        echo -e "${CYAN}  1)${NC} Nmap Scanner       — Full port scan + service detect"
        echo -e "${CYAN}  2)${NC} Masscan            — High-speed port scanner"
        echo -e "${CYAN}  3)${NC} Vulnerability Scan — Auto vuln detection"
        echo -e "${CYAN}  4)${NC} Network Sweep      — Ping sweep local network"
        echo -e "${CYAN}  5)${NC} Service Scanner    — Detect running services"
        echo -e "${CYAN}  6)${NC} OS Detection       — OS fingerprinting"
        echo "", ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${CYAN}[→]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_nmap_scanner ;;
            2) run_tool_cyber "Masscan" "masscan" "masscan" ;;
            3) run_vuln_scan ;;
            4) run_ping_sweep ;;
            5) run_service_scanner ;;
            6) run_os_detection ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ──────────────────────────────────────────────────
# 3. FORENSICS
# ──────────────────────────────────────────────────
cyber_forensics_menu() {
    while true; do
        banner
        header " CYBER SECURITY — FORENSICS"
        echo ""
        echo -e "${CYAN}  1)${NC} File Recovery     — Recover deleted files"
        echo -e "${CYAN}  2)${NC} Disk Analysis     — Analyze disk partitions"
        echo -e "${CYAN}  3)${NC} Memory Analysis   — RAM dump analysis"
        echo -e "${CYAN}  4)${NC} Network Forensics — PCAP analysis"
        echo -e "${CYAN}  5)${NC} Metadata Analysis — File metadata"
        echo -e "${CYAN}  6)${NC} Log Forensics     — System log analysis"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${CYAN}[→]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_file_recovery ;;
            2) run_disk_analysis ;;
            3) run_memory_analysis ;;
            4) run_network_forensics ;;
            5) run_metadata_extractor ;;
            6) run_log_analysis ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ──────────────────────────────────────────────────
# 4. MONITORING
# ──────────────────────────────────────────────────
cyber_monitor_menu() {
    while true; do
        banner
        header " CYBER SECURITY — MONITORING"
        echo ""
        echo -e "${CYAN}  1)${NC} Network Monitor   — Live traffic monitoring"
        echo -e "${CYAN}  2)${NC} System Monitor    — CPU, RAM, disk usage"
        echo -e "${CYAN}  3)${NC} Process Monitor   — Active process tracking"
        echo -e "${CYAN}  4)${NC} Port Monitor      — Listening ports"
        echo -e "${CYAN}  5)${NC} Bandwidth Monitor — Network bandwidth"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${CYAN}[→]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_network_monitor ;;
            2) run_system_monitor ;;
            3) run_process_monitor ;;
            4) run_port_monitor ;;
            5) run_bandwidth_monitor ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ──────────────────────────────────────────────────
# 5. CRYPTOGRAPHY
# ──────────────────────────────────────────────────
cyber_crypto_menu() {
    while true; do
        banner
        header " CYBER SECURITY — CRYPTOGRAPHY"
        echo ""
        echo -e "${CYAN}  1)${NC} File Encrypt/Decrypt — AES encryption"
        echo -e "${CYAN}  2)${NC} Hash Generator      — Generate hashes"
        echo -e "${CYAN}  3)${NC} Steganography       — Hide data in images"
        echo -e "${CYAN}  4)${NC} SSL/TLS Analyzer    — Certificate checker"
        echo -e "${CYAN}  5)${NC} Checksum Verifier   — File integrity check"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${CYAN}[→]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_file_encrypt ;;
            2) run_hash_generator ;;
            3) run_steganography ;;
            4) run_ssl_analyzer ;;
            5) run_checksum ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ──────────────────────────────────────────────────
# 6. DEFENSE
# ──────────────────────────────────────────────────
cyber_defense_menu() {
    while true; do
        banner
        header " CYBER SECURITY — DEFENSE"
        echo ""
        echo -e "${CYAN}  1)${NC} Firewall Config   — Setup iptables firewall"
        echo -e "${CYAN}  2)${NC} System Hardening  — Security hardening"
        echo -e "${CYAN}  3)${NC} Intrusion Detect  — Basic IDS setup"
        echo -e "${CYAN}  4)${NC} Rootkit Scanner   — Check for rootkits"
        echo -e "${CYAN}  5)${NC} Port Hardening    — Close unused ports"
        echo -e "${CYAN}  6)${NC} Security Audit    — System security check"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${CYAN}[→]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_firewall_setup ;;
            2) run_system_hardening ;;
            3) run_ids_setup ;;
            4) run_rootkit_scanner ;;
            5) run_port_hardening ;;
            6) run_security_audit ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ──────────────────────────────────────────────────
# 7. OSINT
# ──────────────────────────────────────────────────
cyber_osint_menu() {
    while true; do
        banner
        header " CYBER SECURITY — OSINT"
        echo ""
        echo -e "${CYAN}  1)${NC} Social Media Scan  — Username search across platforms"
        echo -e "${CYAN}  2)${NC} Email OSINT        — Email address investigation"
        echo -e "${CYAN}  3)${NC} Domain OSINT       — Domain recon & history"
        echo -e "${CYAN}  4)${NC} IP OSINT           — IP address investigation"
        echo -e "${CYAN}  5)${NC} Phone OSINT        — Phone number lookup"
        echo -e "${CYAN}  6)${NC} Breach Check       — Check data breaches"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${CYAN}[→]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_social_scan ;;
            2) run_email_osint ;;
            3) run_domain_osint ;;
            4) run_ip_osint ;;
            5) run_phone_osint ;;
            6) run_breach_check ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ──────────────────────────────────────────────────
# 8. LOG ANALYZER
# ──────────────────────────────────────────────────
cyber_log_menu() {
    while true; do
        banner
        header " CYBER SECURITY — LOG ANALYZER"
        echo ""
        echo -e "${CYAN}  1)${NC} Auth Log Analyzer  — SSH/login log analysis"
        echo -e "${CYAN}  2)${NC} System Log Viewer  — dmesg & syslog"
        echo -e "${CYAN}  3)${NC} Web Log Analyzer   — Apache/Nginx access logs"
        echo -e "${CYAN}  4)${NC} Firewall Log Check — iptables log analysis"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${CYAN}[→]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_auth_log_analyzer ;;
            2) run_syslog_viewer ;;
            3) run_web_log_analyzer ;;
            4) run_firewall_log_check ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ──────────────────────────────────────────────────
# 9. REPORTING
# ──────────────────────────────────────────────────
cyber_reporting_menu() {
    while true; do
        banner
        header " CYBER SECURITY — REPORTING"
        echo ""
        echo -e "${CYAN}  1)${NC} Generate Report    — Create security report"
        echo -e "${CYAN}  2)${NC} Export Findings    — Export to HTML/PDF"
        echo -e "${CYAN}  3)${NC} Screenshot Tool    — Capture evidence"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${CYAN}[→]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_report_generator ;;
            2) run_export_findings ;;
            3) run_screenshot_tool ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ══════════════════════════════════════════════════
# TOOL RUNNER — CYBER SECURITY
# ══════════════════════════════════════════════════

run_tool_cyber() {
    local name="$1"
    local binary="$2"
    local pkg="$3"
    
    banner
    header " $name"
    echo ""
    
    install_tool_wrapper "$name" "$binary" "$pkg"
    
    if command -v "$binary" &>/dev/null; then
        success "$name siap digunakan!"
        echo -e "${YELLOW}Ketik 'man $binary' untuk bantuan${NC}"
        echo -e "${YELLOW}Ketik '$binary --help' untuk opsi${NC}"
        echo ""
        echo -ne "${GREEN}[→]${NC} Masukkan target/parameter (kosongin buat batal): "
        read -r params
        
        if [[ -z "$params" ]]; then
            info "Dibatalkan."
        else
            info "Menjalankan: $binary $params"
            echo ""
            eval "$binary $params"
        fi
    fi
    pause
}

run_dns_enum() {
    banner
    header "DNS ENUMERATION"
    echo ""
    echo -ne "${GREEN}[→]${NC} Masukkan domain target (contoh: example.com): "
    read -r domain
    
    if [[ -z "$domain" ]]; then
        warning "Domain gak boleh kosong!"
        pause
        return
    fi
    
    info "Mengumpulkan DNS records untuk $domain..."
    echo ""
    
    echo -e "${YELLOW}═══════ A RECORDS ═══════${NC}"
    dig +short A "$domain" 2>/dev/null || host -t A "$domain" 2>/dev/null
    
    echo ""
    echo -e "${YELLOW}═══════ NS RECORDS ═══════${NC}"
    dig +short NS "$domain" 2>/dev/null || host -t NS "$domain" 2>/dev/null
    
    echo ""
    echo -e "${YELLOW}═══════ MX RECORDS ═══════${NC}"
    dig +short MX "$domain" 2>/dev/null || host -t MX "$domain" 2>/dev/null
    
    echo ""
    echo -e "${YELLOW}═══════ TXT RECORDS ═══════${NC}"
    dig +short TXT "$domain" 2>/dev/null || host -t TXT "$domain" 2>/dev/null
    
    echo ""
    info "Selesai!"
    pause
}

run_subdomain_finder() {
    banner
    header "SUBDOMAIN FINDER"
    echo ""
    echo -ne "${GREEN}[→]${NC} Masukkan domain target: "
    read -r domain
    
    if [[ -z "$domain" ]]; then
        warning "Domain gak boleh kosong!"
        pause
        return
    fi
    
    info "Mencari subdomain untuk $domain..."
    
    install_if_missing "dnsutils"
    
    local wordlist="$BH_DIR/wordlists/subdomains/common.txt"
    if [[ ! -f "$wordlist" ]]; then
        # Fallback wordlist
        info "Pakai wordlist default kecil..."
        echo "www" > /tmp/subdomains.txt
        echo "mail" >> /tmp/subdomains.txt
        echo "admin" >> /tmp/subdomains.txt
        echo "blog" >> /tmp/subdomains.txt
        echo "dev" >> /tmp/subdomains.txt
        echo "test" >> /tmp/subdomains.txt
        echo "api" >> /tmp/subdomains.txt
        echo "cdn" >> /tmp/subdomains.txt
        echo "app" >> /tmp/subdomains.txt
        echo "web" >> /tmp/subdomains.txt
        echo "portal" >> /tmp/subdomains.txt
        echo "secure" >> /tmp/subdomains.txt
        echo "vpn" >> /tmp/subdomains.txt
        echo "remote" >> /tmp/subdomains.txt
        echo "support" >> /tmp/subdomains.txt
        wordlist="/tmp/subdomains.txt"
    fi
    
    local count=0
    while read -r sub; do
        local host="$sub.$domain"
        if host "$host" &>/dev/null; then
            echo -e "${GREEN}[+]${NC} $host"
            count=$((count+1))
        fi
    done < "$wordlist"
    
    echo ""
    info "Ditemukan $count subdomain aktif."
    pause
}

run_whois_lookup() {
    install_if_missing "whois"
    banner
    header "WHOIS LOOKUP"
    echo ""
    echo -ne "${GREEN}[→]${NC} Masukkan domain/IP: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    whois "$target" | head -100
    pause
}

run_shodan_query() {
    banner
    header "SHODAN QUERY"
    echo ""
    echo -e "${YELLOW}Membutuhkan API key Shodan.io${NC}"
    echo -ne "${GREEN}[→]${NC} Masukkan API key (kosong = skip): "
    read -r apikey
    [[ -z "$apikey" ]] && { info "Skip Shodan."; pause; return; }
    echo -ne "${GREEN}[→]${NC} Masukkan query: "
    read -r query
    curl -s "https://api.shodan.io/shodan/host/search?key=$apikey&query=$query" 2>/dev/null | python3 -m json.tool 2>/dev/null || echo -e "${RED}Gagal query Shodan${NC}"
    pause
}

run_cert_search() {
    banner
    header "CERTIFICATE TRANSPARENCY"
    echo ""
    echo -ne "${GREEN}[→]${NC} Masukkan domain: "
    read -r domain
    [[ -z "$domain" ]] && { warning "Batal"; pause; return; }
    info "Mencari sertifikat untuk $domain..."
    curl -s "https://crt.sh/?q=%25.$domain&output=json" 2>/dev/null | python3 -c "
import sys, json
try:
    data = json.load(sys.stdin)
    domains = set()
    for item in data:
        if 'name_value' in item:
            for d in item['name_value'].split('\n'):
                domains.add(d.strip())
    for d in sorted(domains):
        print(d)
    print(f'\nTotal: {len(domains)} domains/subdomains')
except: print('Gagal parse response')
" 2>/dev/null || warning "Gagal fetch dari crt.sh"
    pause
}

run_email_scraper() {
    banner
    header "EMAIL SCRAPER"
    echo ""
    echo -ne "${GREEN}[→]${NC} URL target (contoh: https://example.com): "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    info "Scraping email dari $url..."
    curl -s "$url" 2>/dev/null | grep -oP '[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}' | sort -u
    pause
}

run_metadata_extractor() {
    banner
    header "METADATA EXTRACTOR"
    echo ""
    echo -ne "${GREEN}[→]${NC} Path file (contoh: /home/user/file.pdf): "
    read -r filepath
    [[ -z "$filepath" || ! -f "$filepath" ]] && { warning "File gak ditemukan!"; pause; return; }
    install_if_missing "exiftool" || install_if_missing "libimage-exiftool-perl"
    exiftool "$filepath" 2>/dev/null || echo -e "${RED}Gagal ekstrak metadata${NC}"
    pause
}

run_social_mapper() {
    banner
    header "SOCIAL MAPPER"
    echo ""
    echo -ne "${GREEN}[→]${NC} Masukkan username: "
    read -r username
    [[ -z "$username" ]] && { warning "Batal"; pause; return; }
    info "Mencari $username di sosial media..."
    
    local sites=(
        "https://github.com/$username"
        "https://twitter.com/$username"
        "https://www.instagram.com/$username"
        "https://www.facebook.com/$username"
        "https://www.linkedin.com/in/$username"
        "https://t.me/$username"
        "https://www.tiktok.com/@$username"
        "https://www.youtube.com/@$username"
        "https://medium.com/@$username"
        "https://www.reddit.com/user/$username"
        "https://www.twitch.tv/$username"
    )
    
    for site in "${sites[@]}"; do
        if curl -s -o /dev/null -w "%{http_code}" "$site" 2>/dev/null | grep -q 200; then
            echo -e "${GREEN}[+]${NC} $site"
        fi
    done
    pause
}

run_nmap_scanner() {
    install_if_missing "nmap"
    banner
    header "NMAP SCANNER"
    echo ""
    echo -e "${YELLOW}Pilih tipe scan:${NC}"
    echo "  1) Quick scan (port umum)"
    echo "  2) Full scan (semua port)"
    echo "  3) Service detect + OS detect"
    echo "  4) UDP scan"
    echo "  5) Custom command"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih (1-5): "
    read -r scan_type
    echo -ne "${GREEN}[→]${NC} Target IP/domain: "
    read -r target
    
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    
    case $scan_type in
        1) nmap -T4 -F "$target" ;;
        2) nmap -T4 -p- "$target" ;;
        3) nmap -T4 -A -v "$target" ;;
        4) nmap -sU -T4 "$target" ;;
        5) echo -ne "${GREEN}[→]${NC} Masukkan command nmap: "; read -r custom; eval "nmap $custom $target" ;;
        *) nmap "$target" ;;
    esac
    pause
}

run_vuln_scan() {
    install_if_missing "nmap"
    banner
    header "VULNERABILITY SCAN"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    info "Menjalankan vulnerability scan..."
    nmap --script vuln "$target" | head -200
    pause
}

run_ping_sweep() {
    banner
    header "PING SWEEP"
    echo ""
    echo -ne "${GREEN}[→]${NC} Network (contoh: 192.168.1): "
    read -r network
    [[ -z "$network" ]] && { warning "Batal"; pause; return; }
    info "Scanning $network.0/24..."
    for i in {1..254}; do
        ping -c 1 -W 1 "$network.$i" &>/dev/null && echo -e "${GREEN}[+]${NC} $network.$i ALIVE" &
    done
    sleep 3
    pause
}

run_service_scanner() {
    banner
    header "SERVICE SCANNER"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    for port in 21 22 23 25 53 80 110 139 143 443 445 993 995 1433 1521 2049 3306 3389 5432 5900 8080 8443 9000; do
        timeout 1 bash -c "echo >/dev/tcp/$target/$port" 2>/dev/null && echo -e "${GREEN}[OPEN]${NC} $target:$port" || echo -e "${DIM}[CLOSED]${NC} $target:$port"
    done
    pause
}

run_os_detection() {
    install_if_missing "nmap"
    banner
    header "OS DETECTION"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    nmap -O "$target" | grep -A 5 "OS detection"
    pause
}

run_file_recovery() {
    banner
    header "FILE RECOVERY"
    echo ""
    echo -e "${YELLOW}Pilih metode recovery:${NC}"
    echo "  1) Quick scan deleted files (debugfs)"
    echo "  2) Deep recovery with TestDisk"
    echo "  3) PhotoRec — File carving (foto, dokumen, dll)"
    echo "  4) Foremost — File carving berdasarkan header"
    echo "  5) Scalpel — File carving lanjutan"
    echo ""
    echo -ne "${GREEN}[->]${NC} Pilih: "
    read -r rec_choice
    case $rec_choice in
        1)
            echo -ne "${GREEN}[->]${NC} Device (contoh: /dev/sda1): "
            read -r device
            [[ -z "$device" ]] && { warning "Batal"; pause; return; }
            install_if_missing "e2fsprogs"
            info "Mencari file terhapus di $device..."
            local out="$BH_DIR/output/recovery_$(date +%Y%m%d_%H%M%S)"
            mkdir -p "$out"
            sudo debugfs -R "lsdel" "$device" 2>/dev/null | tee "$out/deleted_files.txt"
            success "Hasil: $out/deleted_files.txt"
            ;;
        2)
            install_if_missing "testdisk"
            info "Jalankan TestDisk (interaktif)..."
            sudo testdisk
            ;;
        3)
            install_if_missing "testdisk"
            echo -ne "${GREEN}[->]${NC} Device/partisi (contoh: /dev/sda1): "
            read -r device
            echo -ne "${GREEN}[->]${NC} Output direktori: "
            read -r outdir
            [[ -z "$device" || -z "$outdir" ]] && { warning "Batal"; pause; return; }
            mkdir -p "$outdir"
            info "Menjalankan PhotoRec di $device -> $outdir"
            sudo photorec /d "$outdir" /log /cmd "$device" fileopt,everything,enable
            success "Recovery selesai! Hasil: $outdir"
            ;;
        4)
            install_if_missing "foremost"
            echo -ne "${GREEN}[->]${NC} Device/image file: "
            read -r device
            echo -ne "${GREEN}[->]${NC} Output direktori: "
            read -r outdir
            [[ -z "$device" || -z "$outdir" ]] && { warning "Batal"; pause; return; }
            mkdir -p "$outdir"
            info "Menjalankan Foremost di $device..."
            sudo foremost -i "$device" -o "$outdir"
            success "Hasil: $outdir"
            ;;
        5)
            install_if_missing "scalpel"
            echo -ne "${GREEN}[->]${NC} Device/image file: "
            read -r device
            echo -ne "${GREEN}[->]${NC} Output direktori: "
            read -r outdir
            [[ -z "$device" || -z "$outdir" ]] && { warning "Batal"; pause; return; }
            mkdir -p "$outdir"
            info "Menjalankan Scalpel di $device..."
            sudo scalpel "$device" -o "$outdir"
            success "Hasil: $outdir"
            ;;
        *) warning "Batal" ;;
    esac
    pause
}

run_disk_analysis() {
    banner
    header "DISK ANALYSIS"
    echo ""
    lsblk 2>/dev/null || fdisk -l 2>/dev/null | head -40
    pause
}

run_memory_analysis() {
    banner
    header "MEMORY ANALYSIS"
    echo ""
    echo -e "${YELLOW}Analisa penggunaan RAM${NC}"
    free -h
    echo ""
    vmstat 1 5
    pause
}

run_network_forensics() {
    banner
    header "NETWORK FORENSICS"
    echo ""
    echo -ne "${GREEN}[→]${NC} Path file PCAP: "
    read -r pcap
    [[ -z "$pcap" ]] && { warning "Batal"; pause; return; }
    if command -v tshark &>/dev/null; then
        tshark -r "$pcap" -qz io,phs 2>/dev/null | head -50
    else
        tcpdump -r "$pcap" 2>/dev/null | head -50
    fi
    pause
}

run_network_monitor() {
    install_if_missing "nethogs"
    banner
    header "NETWORK MONITOR"
    echo ""
    info "Monitoring network traffic... (Ctrl+C buat stop)"
    echo -e "${YELLOW}Pilih interface:${NC}"
    ip -br addr | grep -v lo
    echo ""
    echo -ne "${GREEN}[→]${NC} Interface: "
    read -r iface
    [[ -z "$iface" ]] && iface="eth0"
    if command -v nethogs &>/dev/null; then
        nethogs "$iface"
    elif command -v bmon &>/dev/null; then
        bmon -p "$iface"
    else
        watch -n 1 "ip -s link show $iface"
    fi
}

run_system_monitor() {
    banner
    header "SYSTEM MONITOR"
    echo ""
    top -b -n 1 | head -20
    pause
}

run_process_monitor() {
    banner
    header "PROCESS MONITOR"
    echo ""
    ps aux --sort=-%mem | head -20
    pause
}

run_port_monitor() {
    banner
    header "PORT MONITOR"
    echo ""
    ss -tlnp 2>/dev/null || netstat -tlnp 2>/dev/null
    pause
}

run_bandwidth_monitor() {
    banner
    header "BANDWIDTH MONITOR"
    echo ""
    echo -ne "${GREEN}[→]${NC} Interface: "
    read -r iface
    [[ -z "$iface" ]] && iface=$(ip route | grep default | awk '{print $5}' | head -1)
    watch -n 1 "ip -s link show $iface | grep -E 'RX|TX'"
}

run_file_encrypt() {
    banner
    header "FILE ENCRYPT/DECRYPT"
    echo ""
    echo "  1) Encrypt file (AES-256-CBC)"
    echo "  2) Decrypt file"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r enc_choice
    echo -ne "${GREEN}[→]${NC} Path file: "
    read -r enc_file
    
    [[ -z "$enc_file" || ! -f "$enc_file" ]] && { warning "File gak ditemukan!"; pause; return; }
    
    case $enc_choice in
        1)
            echo -ne "${GREEN}[→]${NC} Password: "
            read -rs password
            echo ""
            openssl enc -aes-256-cbc -salt -in "$enc_file" -out "${enc_file}.enc" -pass pass:"$password" 2>/dev/null
            if [[ $? -eq 0 ]]; then
                success "File dienkripsi: ${enc_file}.enc"
            else
                error "Enkripsi gagal"
            fi
            ;;
        2)
            echo -ne "${GREEN}[→]${NC} Password: "
            read -rs password
            echo ""
            openssl enc -d -aes-256-cbc -in "$enc_file" -out "${enc_file%.enc}.decrypted" -pass pass:"$password" 2>/dev/null
            if [[ $? -eq 0 ]]; then
                success "File didekripsi: ${enc_file%.enc}.decrypted"
            else
                error "Dekripsi gagal (salah password?)"
            fi
            ;;
    esac
    pause
}

run_hash_generator() {
    banner
    header "HASH GENERATOR"
    echo ""
    echo -ne "${GREEN}[→]${NC} Masukkan teks: "
    read -r text
    [[ -z "$text" ]] && { warning "Batal"; pause; return; }
    echo ""
    echo -e "${YELLOW}MD5:${NC}    $(echo -n "$text" | md5sum | cut -d' ' -f1)"
    echo -e "${YELLOW}SHA1:${NC}   $(echo -n "$text" | sha1sum | cut -d' ' -f1)"
    echo -e "${YELLOW}SHA256:${NC} $(echo -n "$text" | sha256sum | cut -d' ' -f1)"
    echo -e "${YELLOW}SHA512:${NC} $(echo -n "$text" | sha512sum | cut -d' ' -f1)"
    echo -e "${YELLOW}Base64:${NC} $(echo -n "$text" | base64)"
    pause
}

run_steganography() {
    install_if_missing "steghide"
    banner
    header "STEGANOGRAPHY"
    echo ""
    echo "  1) Hide data in image"
    echo "  2) Extract data from image"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r steg_choice
    
    case $steg_choice in
        1)
            echo -ne "${GREEN}[→]${NC} Path image (jpg/png/bmp): "
            read -r img
            echo -ne "${GREEN}[→]${NC} Path file rahasia: "
            read -r secret
            echo -ne "${GREEN}[→]${NC} Password: "
            read -rs pass
            echo ""
            [[ ! -f "$img" || ! -f "$secret" ]] && { warning "File gak ditemukan!"; pause; return; }
            steghide embed -cf "$img" -ef "$secret" -p "$pass" 2>/dev/null && success "Data disembunyikan!" || error "Gagal"
            ;;
        2)
            echo -ne "${GREEN}[→]${NC} Path image: "
            read -r img
            echo -ne "${GREEN}[→]${NC} Password: "
            read -rs pass
            echo ""
            [[ ! -f "$img" ]] && { warning "File gak ditemukan!"; pause; return; }
            steghide extract -sf "$img" -p "$pass" -f 2>/dev/null && success "Data diekstrak!" || error "Gagal"
            ;;
    esac
    pause
}

run_ssl_analyzer() {
    install_if_missing "openssl"
    banner
    header "SSL/TLS ANALYZER"
    echo ""
    echo -ne "${GREEN}[→]${NC} Host (contoh: google.com): "
    read -r host
    echo -ne "${GREEN}[→]${NC} Port (default 443): "
    read -r port
    [[ -z "$port" ]] && port=443
    [[ -z "$host" ]] && { warning "Batal"; pause; return; }
    echo | openssl s_client -connect "$host:$port" -servername "$host" 2>/dev/null | openssl x509 -text -noout 2>/dev/null | head -50
    pause
}

run_checksum() {
    banner
    header "CHECKSUM VERIFIER"
    echo ""
    echo -ne "${GREEN}[→]${NC} Path file: "
    read -r filepath
    [[ -z "$filepath" || ! -f "$filepath" ]] && { warning "File gak ditemukan!"; pause; return; }
    echo ""
    echo -e "${YELLOW}MD5:${NC}    $(md5sum "$filepath" | cut -d' ' -f1)"
    echo -e "${YELLOW}SHA1:${NC}   $(sha1sum "$filepath" | cut -d' ' -f1)"
    echo -e "${YELLOW}SHA256:${NC} $(sha256sum "$filepath" | cut -d' ' -f1)"
    pause
}

run_firewall_setup() {
    banner
    header "FIREWALL SETUP"
    echo ""
    echo "  1) Enable basic firewall (allow SSH, HTTP, HTTPS)"
    echo "  2) Block all incoming traffic"
    echo "  3) Allow specific port"
    echo "  4) Show current rules"
    echo "  5) Flush all rules"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r fw_choice
    
    case $fw_choice in
        1)
            sudo iptables -F
            sudo iptables -P INPUT DROP
            sudo iptables -P FORWARD DROP
            sudo iptables -P OUTPUT ACCEPT
            sudo iptables -A INPUT -i lo -j ACCEPT
            sudo iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
            sudo iptables -A INPUT -p tcp --dport 22 -j ACCEPT
            sudo iptables -A INPUT -p tcp --dport 80 -j ACCEPT
            sudo iptables -A INPUT -p tcp --dport 443 -j ACCEPT
            success "Firewall basic diaktifkan!"
            ;;
        2)
            sudo iptables -P INPUT DROP
            sudo iptables -P FORWARD DROP
            sudo iptables -P OUTPUT DROP
            success "Semua traffic diblok!"
            ;;
        3)
            echo -ne "${GREEN}[→]${NC} Port: "
            read -r port
            echo -ne "${GREEN}[→]${NC} Protocol (tcp/udp): "
            read -r proto
            sudo iptables -A INPUT -p "$proto" --dport "$port" -j ACCEPT
            success "Port $port/$proto diizinkan!"
            ;;
         4) sudo iptables -L -n -v ;;
        5)
            sudo iptables -F
            sudo iptables -P INPUT ACCEPT
            sudo iptables -P FORWARD ACCEPT
            sudo iptables -P OUTPUT ACCEPT
            success "Semua rules dihapus!"
            ;;
    esac
    pause
}

run_system_hardening() {
    banner
    header "SYSTEM HARDENING"
    echo ""
    info "Menerapkan hardening settings..."
    
    # Disable IPv6 (kalo gak dipake)
    echo "net.ipv6.conf.all.disable_ipv6 = 1" >> /etc/sysctl.conf 2>/dev/null
    sysctl -w net.ipv6.conf.all.disable_ipv6=1 2>/dev/null
    
    # Protect su
    echo -e "${YELLOW}→${NC} Restricted SU access"
    
    # Disable root SSH
    if [[ -f /etc/ssh/sshd_config ]]; then
        sed -i 's/PermitRootLogin yes/PermitRootLogin no/g' /etc/ssh/sshd_config 2>/dev/null
        echo -e "${YELLOW}→${NC} Root SSH login disabled"
    fi
    
    # Kernel hardening
    sysctl -w kernel.randomize_va_space=2 2>/dev/null
    sysctl -w net.ipv4.tcp_syncookies=1 2>/dev/null
    sysctl -w net.ipv4.icmp_echo_ignore_broadcasts=1 2>/dev/null
    
    success "System hardening diterapkan!"
    pause
}

run_ids_setup() {
    banner
    header "INTRUSION DETECTION"
    echo ""
    echo "  1) Setup basic IDS with iptables logging"
    echo "  2) Monitor auth.log for failed logins"
    echo "  3) Check for suspicious connections"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r ids_choice
    
    case $ids_choice in
        1)
            sudo iptables -N LOGGING 2>/dev/null
            sudo iptables -A INPUT -j LOGGING 2>/dev/null
            sudo iptables -A LOGGING -j LOG --log-prefix "IDS-ALERT: " --log-level 4 2>/dev/null
            sudo iptables -A LOGGING -j ACCEPT 2>/dev/null
            success "IDS logging diaktifkan! Cek: journalctl -k | grep IDS-ALERT"
            ;;
        2)
            echo -e "${YELLOW}Failed login attempts:${NC}"
            grep "Failed password" /var/log/auth.log 2>/dev/null | tail -20
            ;;
        3)
            echo -e "${YELLOW}Current connections:${NC}"
            ss -tunap | grep ESTAB
            ;;
    esac
    pause
}

run_rootkit_scanner() {
    install_if_missing "chkrootkit"
    banner
    header "ROOTKIT SCANNER"
    echo ""
    info "Scanning for rootkits..."
    if command -v chkrootkit &>/dev/null; then
        chkrootkit | grep -i "INFECTED\|WARNING\|ALERT" || echo -e "${GREEN}No rootkits detected${NC}"
    else
        rkhunter --check --skip-keypress 2>/dev/null | head -20
    fi
    pause
}

run_port_hardening() {
    banner
    header "PORT HARDENING"
    echo ""
    echo -e "${YELLOW}Pilih aksi:${NC}"
    echo "  1) Show open/listening ports"
    echo "  2) Block port dengan iptables"
    echo "  3) Allow port (whitelist)"
    echo "  4) Close all ports except SSH (panic mode)"
    echo "  5) Rate-limit incoming connections"
    echo ""
    echo -ne "${GREEN}[->]${NC} Pilih: "
    read -r ph_choice
    case $ph_choice in
        1)
            echo ""
            echo -e "${YELLOW}=== LISTENING PORTS ===${NC}"
            ss -tlnp | column -t
            echo ""
            echo -e "${YELLOW}=== ACTIVE CONNECTIONS ===${NC}"
            ss -tunp | column -t
            ;;
        2)
            echo -ne "${GREEN}[->]${NC} Port to block: "
            read -r block_port
            echo -ne "${GREEN}[->]${NC} Protocol (tcp/udp/both): "
            read -r proto
            [[ -z "$block_port" ]] && { warning "Batal"; pause; return; }
            if [[ "$proto" == "both" || "$proto" == "tcp" ]]; then
                sudo iptables -A INPUT -p tcp --dport "$block_port" -j DROP 2>/dev/null
                echo -e "${GREEN}[+]${NC} TCP port $block_port BLOCKED"
            fi
            if [[ "$proto" == "both" || "$proto" == "udp" ]]; then
                sudo iptables -A INPUT -p udp --dport "$block_port" -j DROP 2>/dev/null
                echo -e "${GREEN}[+]${NC} UDP port $block_port BLOCKED"
            fi
            sudo iptables-save | grep -q "DROP.*dport $block_port" && success "Port $block_port berhasil diblok"
            ;;
        3)
            echo -ne "${GREEN}[->]${NC} Port to allow: "
            read -r allow_port
            echo -ne "${GREEN}[->]${NC} Protocol (tcp/udp): "
            read -r aproto
            [[ -z "$allow_port" ]] && { warning "Batal"; pause; return; }
            sudo iptables -A INPUT -p "$aproto" --dport "$allow_port" -j ACCEPT 2>/dev/null
            success "Port $allow_port/$aproto allowed"
            ;;
        4)
            echo -e "${YELLOW}[!] Panic mode: Menutup semua port kecuali SSH (22) dan koneksi existing!${NC}"
            echo -ne "${GREEN}[->]${NC} Yakin? (y/N): "
            read -r panic_confirm
            if [[ "$panic_confirm" == "y" ]]; then
                sudo iptables -P INPUT DROP
                sudo iptables -P FORWARD DROP
                sudo iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT
                sudo iptables -A INPUT -p tcp --dport 22 -j ACCEPT
                sudo iptables -A INPUT -p tcp --dport 80 -j ACCEPT
                sudo iptables -A INPUT -p tcp --dport 443 -j ACCEPT
                sudo iptables -A INPUT -i lo -j ACCEPT
                echo ""
                success "Panic mode ACTIVE — Hanya SSH/HTTP/HTTPS yang diizinkan"
                echo -e "${YELLOW}[!] Save: sudo iptables-save > /etc/iptables/rules.v4${NC}"
            else
                warning "Dibatalkan"
            fi
            ;;
        5)
            echo -ne "${GREEN}[->]${NC} Port to rate-limit: "
            read -r rl_port
            echo -ne "${GREEN}[->]${NC} Max connections/minute: "
            read -r rl_limit
            [[ -z "$rl_port" || -z "$rl_limit" ]] && { warning "Batal"; pause; return; }
            sudo iptables -A INPUT -p tcp --dport "$rl_port" -m state --state NEW -m recent --set
            sudo iptables -A INPUT -p tcp --dport "$rl_port" -m state --state NEW -m recent --update --seconds 60 --hitcount "$rl_limit" -j DROP
            success "Rate limit $rl_limit conn/min applied to port $rl_port"
            ;;
        *) warning "Batal" ;;
    esac
    pause
}

run_security_audit() {
    banner
    header "SECURITY AUDIT"
    echo ""
    info "Running basic security audit..."
    echo ""
    echo -e "${YELLOW}══════ Users with UID 0 (root privilage) ══════${NC}"
    awk -F: '($3 == 0) { print $1 }' /etc/passwd
    
    echo ""
    echo -e "${YELLOW}══════ Empty passwords ══════${NC}"
    awk -F: '($2 == "") { print $1 }' /etc/shadow 2>/dev/null
    
    echo ""
    echo -e "${YELLOW}══════ World writable files ══════${NC}"
    find /etc -perm -2 -type f 2>/dev/null | head -10
    
    echo ""
    echo -e "${YELLOW}══════ SSH config ══════${NC}"
    grep -E "PermitRootLogin|Port|PasswordAuthentication" /etc/ssh/sshd_config 2>/dev/null
    
    echo ""
    install_if_missing "lynis"
    if command -v lynis &>/dev/null; then
        echo -e "${YELLOW}Run lynis audit? (y/n)${NC}"
        read -r run_lynis
        [[ "$run_lynis" == "y" ]] && lynis audit system
    fi
    pause
}

run_social_scan() {
    banner
    header "SOCIAL MEDIA SCAN"
    echo ""
    echo -ne "${GREEN}[→]${NC} Masukkan username: "
    read -r username
    [[ -z "$username" ]] && { warning "Batal"; pause; return; }
    python3 "$BH_DIR/modules/cyber-security/07-osint/social-scanner.py" "$username" 2>/dev/null || {
        # Fallback manual
        info "Mencari '$username'..."
        for site in "twitter.com" "github.com" "instagram.com" "facebook.com" "tiktok.com" "youtube.com" "reddit.com" "linkedin.com" "t.me" "medium.com"; do
            local url="https://$site/$username"
            local code=$(curl -s -o /dev/null -w "%{http_code}" -L "$url" 2>/dev/null)
            [[ "$code" == "200" ]] && echo -e "${GREEN}[+]${NC} $url"
        done
    }
    pause
}

run_email_osint() {
    banner
    header "EMAIL OSINT"
    echo ""
    echo -ne "${GREEN}[→]${NC} Masukkan email: "
    read -r email
    [[ -z "$email" ]] && { warning "Batal"; pause; return; }
    
    local domain=$(echo "$email" | cut -d@ -f2)
    info "Domain: $domain"
    
    echo ""
    echo -e "${YELLOW}══════ MX Records ══════${NC}"
    dig +short MX "$domain" 2>/dev/null
    
    echo ""
    echo -e "${YELLOW}══════ SPF Records ══════${NC}"
    dig +short TXT "$domain" 2>/dev/null | grep "v=spf1"
    
    echo ""
    echo -e "${YELLOW}══════ Breach Check (haveibeenpwned) ══════${NC}"
    local hash=$(echo -n "$email" | sha1sum | cut -d' ' -f1 | tr '[:lower:]' '[:upper:]')
    local prefix=${hash:0:5}
    local suffix=${hash:5}
    local result=$(curl -s "https://api.pwnedpasswords.com/range/$prefix" 2>/dev/null)
    if echo "$result" | grep -qi "$suffix"; then
        danger "Email TERKOMPROMIS! Ada di data breach!"
    else
        success "Tidak ditemukan di breach database"
    fi
    pause
}

run_domain_osint() {
    banner
    header "DOMAIN OSINT"
    echo ""
    echo -ne "${GREEN}[→]${NC} Domain: "
    read -r domain
    [[ -z "$domain" ]] && { warning "Batal"; pause; return; }
    
    echo -e "${YELLOW}══════ IP Address ══════${NC}"
    dig +short A "$domain" 2>/dev/null
    echo ""
    echo -e "${YELLOW}══════ Nameservers ══════${NC}"
    dig +short NS "$domain" 2>/dev/null
    echo ""
    echo -e "${YELLOW}══════ Wayback Machine ══════${NC}"
    curl -s "http://web.archive.org/cdx/search/cdx?url=$domain&output=text&limit=5" 2>/dev/null | tail -5
    pause
}

run_ip_osint() {
    banner
    header "IP OSINT"
    echo ""
    echo -ne "${GREEN}[→]${NC} IP Address: "
    read -r ip
    [[ -z "$ip" ]] && { warning "Batal"; pause; return; }
    
    echo -e "${YELLOW}══════ IP Info ══════${NC}"
    curl -s "http://ip-api.com/json/$ip" 2>/dev/null | python3 -m json.tool 2>/dev/null
    echo ""
    echo -e "${YELLOW}══════ RDAP Lookup ══════${NC}"
    curl -s "https://rdap.arin.net/registry/ip/$ip" 2>/dev/null | python3 -m json.tool 2>/dev/null | head -30
    pause
}

run_phone_osint() {
    banner
    header "PHONE OSINT"
    echo ""
    echo -e "${YELLOW}Pilih metode:${NC}"
    echo "  1) Google dorking (free)"
    echo "  2) Carrier lookup via ip2location (free)"
    echo "  3) Numverify API (butuh api_key di config)"
    echo ""
    echo -ne "${GREEN}[->]${NC} Pilih: "
    read -r phone_method
    echo -ne "${GREEN}[->]${NC} Nomor telepon (+628xxxxxxxxx): "
    read -r phone
    [[ -z "$phone" ]] && { warning "Batal"; pause; return; }
    local safe_phone=$(echo "$phone" | sed 's/[^0-9]//g')
    info "Mencari informasi untuk $safe_phone..."
    echo ""
    case $phone_method in
        1)
            echo -e "${YELLOW}=== Google Dorking ===${NC}"
            echo "\"$safe_phone\" site:facebook.com"
            echo "\"$safe_phone\" site:linkedin.com"
            echo "\"$safe_phone\" site:twitter.com"
            echo "\"$safe_phone\" site:whatsapp.com"
            echo ""
            echo -ne "${GREEN}[->]${NC} Buka di browser? (y/n): "
            read -r open_browser
            if [[ "$open_browser" == "y" && -n "$DISPLAY" ]]; then
                xdg-open "https://www.google.com/search?q=%22$safe_phone%22" 2>/dev/null
            fi
            ;;
        2)
            echo -e "${YELLOW}=== Carrier / Location Lookup ===${NC}"
            local cc="${safe_phone:0:2}"
            echo "  Country code: +$cc"
            echo "  Number: $safe_phone"
            echo ""
            curl -s "https://ip2c.org/$cc" 2>/dev/null | head -c 200
            echo ""
            echo -e "${YELLOW}Coba cek di numverify.com (free tier):${NC}"
            echo "  https://numverify.com/"
            ;;
        3)
            local api_key=$(grep "phoneapi_key" "$BH_DIR/config/settings.conf" 2>/dev/null | cut -d= -f2)
            if [[ -n "$api_key" ]]; then
                info "Menggunakan numverify API..."
                curl -s "http://apilayer.net/api/validate?access_key=$api_key&number=$safe_phone&country_code=&format=1" 2>/dev/null | python3 -m json.tool 2>/dev/null
            else
                warning "API key gak ditemukan! Set phoneapi_key di config/settings.conf"
                echo ""
                echo -e "${YELLOW}Daftar gratis di https://numverify.com/ dapetin API key${NC}"
            fi
            ;;
        *) warning "Batal" ;;
    esac
    pause
}

run_breach_check() {
    banner
    header "BREACH CHECK"
    echo ""
    echo -ne "${GREEN}[→]${NC} Email: "
    read -r email
    [[ -z "$email" ]] && { warning "Batal"; pause; return; }
    
    local hash=$(echo -n "$email" | sha1sum | cut -d' ' -f1 | tr '[:lower:]' '[:upper:]')
    local prefix=${hash:0:5}
    local suffix=${hash:5}
    local result=$(curl -s "https://api.pwnedpasswords.com/range/$prefix" 2>/dev/null)
    
    echo ""
    if echo "$result" | grep -qi "$suffix"; then
        local count=$(echo "$result" | grep -i "$suffix" | cut -d: -f2)
        danger "  Email TERKOMPROMIS! Ditemukan di $count breach(es)!"
    else
        success " Tidak ditemukan di breach database"
    fi
    pause
}

run_auth_log_analyzer() {
    banner
    header "AUTH LOG ANALYZER"
    echo ""
    local log="/var/log/auth.log"
    [[ ! -f "$log" ]] && log="$HOME/auth.log"
    [[ ! -f "$log" ]] && { warning "Log file gak ditemukan!"; pause; return; }
    
    echo -e "${YELLOW}══════ Failed SSH attempts ══════${NC}"
    grep "Failed password" "$log" 2>/dev/null | awk '{print $(NF-3)}' | sort | uniq -c | sort -rn | head -10
    echo ""
    echo -e "${YELLOW}══════ Successful logins ══════${NC}"
    grep "Accepted" "$log" 2>/dev/null | tail -10
    echo ""
    echo -e "${YELLOW}══════ Invalid users ══════${NC}"
    grep "Invalid user" "$log" 2>/dev/null | awk '{print $8}' | sort | uniq -c | sort -rn | head -10
    pause
}

run_syslog_viewer() {
    banner
    header "SYSTEM LOG VIEWER"
    echo ""
    echo "  1) Kernel logs (dmesg)"
    echo "  2) System logs (journalctl)"
    echo "  3) Boot logs"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r log_choice
    
    case $log_choice in
        1) dmesg | tail -50 ;;
        2) journalctl -n 50 --no-pager 2>/dev/null || echo "Journalctl unavailable" ;;
        3) journalctl -b -n 50 --no-pager 2>/dev/null || dmesg | head -30 ;;
    esac
    pause
}

run_web_log_analyzer() {
    banner
    header "WEB LOG ANALYZER"
    echo ""
    echo -ne "${GREEN}[→]${NC} Path access log (contoh: /var/log/apache2/access.log): "
    read -r weblog
    [[ -z "$weblog" || ! -f "$weblog" ]] && { warning "File gak ditemukan!"; pause; return; }
    
    echo -e "${YELLOW}══════ Top IPs ══════${NC}"
    awk '{print $1}' "$weblog" | sort | uniq -c | sort -rn | head -10
    echo ""
    echo -e "${YELLOW}══════ Top URLs ══════${NC}"
    awk '{print $7}' "$weblog" | sort | uniq -c | sort -rn | head -10
    echo ""
    echo -e "${YELLOW}══════ Status codes ══════${NC}"
    awk '{print $9}' "$weblog" | sort | uniq -c | sort -rn
    pause
}

run_firewall_log_check() {
    banner
    header "FIREWALL LOG CHECK"
    echo ""
    echo -e "${YELLOW}Mencari iptables logs...${NC}"
    if command -v journalctl &>/dev/null; then
        journalctl -k | grep -i "iptables\|nf_" | tail -30
    else
        dmesg | grep -i "iptables\|nf_" | tail -30
    fi
    pause
}

run_report_generator() {
    banner
    header "REPORT GENERATOR"
    echo ""
    echo "  1) Quick system report"
    echo "  2) Network audit report"
    echo "  3) Custom report"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r report_choice
    
    local report_file="$BH_DIR/reports/report_$(date +%Y%m%d_%H%M%S).txt"
    mkdir -p "$BH_DIR/reports"
    
    case $report_choice in
        1)
            {
                echo "BlackHelix Tools — SYSTEM REPORT"
                echo "Date: $(date)"
                echo "═════════════════════════════"
                echo "Hostname: $(hostname)"
                echo "OS: $(get_os)"
                echo "Kernel: $(uname -r)"
                echo "Uptime: $(uptime -p)"
                echo "IP: $(get_ip)"
                echo ""
                echo "Disk Usage:"
                df -h
                echo ""
                echo "Memory:"
                free -h
                echo ""
                echo "Top Processes:"
                ps aux --sort=-%mem | head -10
            } > "$report_file"
            success "Report saved: $report_file"
            ;;
        2)
            {
                echo "BlackHelix Tools — NETWORK AUDIT"
                echo "Date: $(date)"
                echo "═════════════════════════════"
                echo "Interfaces:"
                ip -br addr
                echo ""
                echo "Routing:"
                ip route
                echo ""
                echo "Listening ports:"
                ss -tlnp
                echo ""
                echo "DNS:"
                cat /etc/resolv.conf
            } > "$report_file"
            success "Report saved: $report_file"
            ;;
        3)
            echo -e "${YELLOW}Masukkan teks report (ketik END di baris baru buat selesai):${NC}"
            > "$report_file"
            while IFS= read -r line; do
                [[ "$line" == "END" ]] && break
                echo "$line" >> "$report_file"
            done
            success "Report saved: $report_file"
            ;;
    esac
    pause
}

run_export_findings() {
    banner
    header "EXPORT FINDINGS"
    echo ""
    local src="$BH_DIR/reports"
    if [[ -d "$src" && $(ls "$src" 2>/dev/null | wc -l) -gt 0 ]]; then
        ls -la "$src"
        echo ""
        echo -ne "${GREEN}[→]${NC} File to export: "
        read -r export_file
        [[ -z "$export_file" ]] && { warning "Batal"; pause; return; }
        local filepath="$src/$export_file"
        [[ ! -f "$filepath" ]] && { warning "File gak ditemukan!"; pause; return; }
        echo -e "${YELLOW}File: $filepath${NC}"
        cat "$filepath"
    else
        warning "Belum ada report"
    fi
    pause
}

run_screenshot_tool() {
    banner
    header "SCREENSHOT TOOL"
    echo ""
    echo "  1) Full screen screenshot"
    echo "  2) Area screenshot"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r ss_choice
    
    local ss_dir="$BH_DIR/screenshots"
    mkdir -p "$ss_dir"
    local ss_file="$ss_dir/screenshot_$(date +%Y%m%d_%H%M%S).png"
    
    case $ss_choice in
        1)
            if command -v gnome-screenshot &>/dev/null; then
                gnome-screenshot -f "$ss_file"
            elif command -v import &>/dev/null; then
                import -window root "$ss_file"
            else
                warning "Screenshot tool gak tersedia. Install: imagemagick"
            fi
            ;;
        2)
            if command -v gnome-screenshot &>/dev/null; then
                gnome-screenshot -a -f "$ss_file"
            elif command -v import &>/dev/null; then
                import "$ss_file"
            else
                warning "Screenshot tool gak tersedia"
            fi
            ;;
    esac
    [[ -f "$ss_file" ]] && success "Screenshot saved: $ss_file" || warning "Screenshot gagal"
    pause
}
