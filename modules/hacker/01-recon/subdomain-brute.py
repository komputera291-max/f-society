#!/usr/bin/env python3

import sys
import socket
import concurrent.futures

GREEN = '\033[92m'
RED = '\033[91m'
YELLOW = '\033[93m'
CYAN = '\033[96m'
RESET = '\033[0m'


def resolve(subdomain: str, domain: str) -> str | None:
    fqdn = f'{subdomain}.{domain}'
    try:
        ip = socket.gethostbyname(fqdn)
        return fqdn, ip
    except socket.gaierror:
        return None


def main():
    if len(sys.argv) < 3:
        print(f'{YELLOW}Usage: {sys.argv[0]} <domain> <wordlist>{RESET}')
        sys.exit(1)

    domain = sys.argv[1].lower().strip()
    wordlist_path = sys.argv[2]

    try:
        with open(wordlist_path, 'r', errors='ignore') as f:
            subs = [line.strip() for line in f if line.strip()]
    except FileNotFoundError:
        print(f'{RED}[!] Wordlist not found: {wordlist_path}{RESET}')
        sys.exit(1)

    print(f'{CYAN}[*] Brute-forcing subdomains for: {domain}{RESET}')
    print(f'{CYAN}[*] Wordlist: {wordlist_path} ({len(subs)} entries){RESET}\n')

    found = 0
    with concurrent.futures.ThreadPoolExecutor(max_workers=50) as executor:
        futures = {executor.submit(resolve, s, domain): s for s in subs}
        for fut in concurrent.futures.as_completed(futures):
            result = fut.result()
            if result:
                fqdn, ip = result
                print(f'{GREEN}[+] {fqdn} -> {ip}{RESET}')
                found += 1

    print(f'\n{CYAN}[*] Done. {found} subdomain(s) found.{RESET}')


if __name__ == '__main__':
    main()
