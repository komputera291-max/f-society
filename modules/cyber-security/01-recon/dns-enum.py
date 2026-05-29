#!/usr/bin/env python3

import sys
import socket
import concurrent.futures
from typing import List, Optional, Tuple

GREEN = '\033[92m'
RED = '\033[91m'
YELLOW = '\033[93m'
CYAN = '\033[96m'
BOLD = '\033[1m'
RESET = '\033[0m'

RECORD_TYPES = {
    'A': 'A',
    'AAAA': 'AAAA',
    'MX': 'MX',
    'NS': 'NS',
    'CNAME': 'CNAME',
    'TXT': 'TXT',
}


def resolve_a(domain: str) -> List[str]:
    try:
        return list(set(socket.gethostbyname_ex(domain)[2]))
    except Exception:
        return []


def resolve_mx(domain: str) -> List[str]:
    try:
        _, _, ips = socket.gethostbyname_ex(domain)
        return ips
    except Exception:
        return []


def resolve_ns_txt(domain: str, record: str) -> List[str]:
    try:
        return [socket.gethostbyname_ex(domain)[0]]
    except Exception:
        return []


def check_subdomain(sub: str, domain: str) -> Optional[Tuple[str, str]]:
    fqdn = f'{sub}.{domain}'
    try:
        ip = socket.gethostbyname(fqdn)
        return fqdn, ip
    except socket.gaierror:
        return None


def get_standard_records(domain: str) -> None:
    print(f'\n{BOLD}[*] Standard DNS records for {domain}{RESET}')

    # A / AAAA
    try:
        ips = socket.gethostbyname_ex(domain)
        print(f'  {CYAN}A/AAAA:{RESET} {", ".join(ips[2])}')
    except Exception:
        print(f'  {YELLOW}A/AAAA:{RESET} No records found')

    # NS
    try:
        ns = socket.getaddrinfo(domain, 0, socket.AF_INET, socket.SOCK_STREAM)
        if ns:
            print(f'  {CYAN}NS:{RESET} Resolved via getaddrinfo')
    except Exception:
        print(f'  {YELLOW}NS:{RESET} Could not resolve')

    # MX - try common patterns
    try:
        socket.gethostbyname(f'mail.{domain}')
        print(f'  {CYAN}MX (guess):{RESET} mail.{domain}')
    except Exception:
        pass

    # TXT - common patterns like DMARC, SPF
    for rec in ['_dmarc', '_domainkey']:
        try:
            ip = socket.gethostbyname(f'{rec}.{domain}')
            if ip:
                print(f'  {CYAN}TXT (guess):{RESET} {rec}.{domain}')
        except Exception:
            pass


def subdomain_bruteforce(domain: str, wordlist: str) -> None:
    try:
        with open(wordlist, 'r', errors='ignore') as f:
            subs = [line.strip() for line in f if line.strip()]
    except FileNotFoundError:
        print(f'{RED}[!] Wordlist not found: {wordlist}{RESET}')
        return

    print(f'\n{BOLD}[*] Subdomain brute-force ({len(subs)} entries){RESET}')

    found = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=50) as executor:
        futures = {executor.submit(check_subdomain, s, domain): s for s in subs}
        for fut in concurrent.futures.as_completed(futures):
            result = fut.result()
            if result:
                fqdn, ip = result
                print(f'  {GREEN}[+]{RESET} {fqdn:40s} -> {ip}')
                found += 1

    print(f'  {CYAN}[*] {found} subdomain(s) found.{RESET}')


def main():
    if len(sys.argv) < 3:
        print(f'{YELLOW}Usage: {sys.argv[0]} <domain> <wordlist>{RESET}')
        sys.exit(1)

    domain = sys.argv[1].lower().strip().lstrip('*.')
    wordlist = sys.argv[2]

    print(f'{BOLD}{CYAN}DNS Enumeration Report for: {domain}{RESET}')

    get_standard_records(domain)
    subdomain_bruteforce(domain, wordlist)

    print(f'\n{GREEN}[+] Enumeration complete.{RESET}')


if __name__ == '__main__':
    main()
