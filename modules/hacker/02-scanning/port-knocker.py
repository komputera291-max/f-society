#!/usr/bin/env python3

import sys
import socket
import concurrent.futures
from typing import List, Tuple

GREEN = '\033[92m'
RED = '\033[91m'
YELLOW = '\033[93m'
CYAN = '\033[96m'
RESET = '\033[0m'


def parse_ports(port_arg: str) -> List[int]:
    ports: List[int] = []
    for part in port_arg.split(','):
        part = part.strip()
        if '-' in part:
            try:
                start, end = part.split('-', 1)
                start, end = int(start), int(end)
                if start > end or start < 1 or end > 65535:
                    raise ValueError
                ports.extend(range(start, end + 1))
            except ValueError:
                print(f'{RED}[!] Invalid port range: {part}{RESET}')
                sys.exit(1)
        else:
            try:
                p = int(part)
                if p < 1 or p > 65535:
                    raise ValueError
                ports.append(p)
            except ValueError:
                print(f'{RED}[!] Invalid port: {part}{RESET}')
                sys.exit(1)
    return sorted(set(ports))


def scan_port(target: str, port: int, timeout: float = 1.5) -> Tuple[int, str]:
    try:
        family = socket.AF_INET6 if ':' in target else socket.AF_INET
        with socket.socket(family, socket.SOCK_STREAM) as s:
            s.settimeout(timeout)
            result = s.connect_ex((target, port))
            if result == 0:
                try:
                    banner = s.recv(1024).decode('utf-8', errors='ignore').strip()[:60]
                except Exception:
                    banner = ''
                return port, f'open{banner and f" - {banner}" or ""}'
            else:
                return port, 'closed'
    except socket.gaierror:
        return port, 'filtered'
    except Exception:
        return port, 'filtered'


def main():
    if len(sys.argv) < 3:
        print(f'{YELLOW}Usage: {sys.argv[0]} <target> <ports> [threads]{RESET}')
        print(f'{YELLOW}  ports: 22,80,443 or 1-1024 or 80,443,8080-8090{RESET}')
        sys.exit(1)

    target = sys.argv[1]
    ports = parse_ports(sys.argv[2])
    threads = int(sys.argv[3]) if len(sys.argv) > 3 else 100

    print(f'{CYAN}[*] Scanning {target} for {len(ports)} port(s) ({threads} threads){RESET}\n')

    results: List[Tuple[int, str]] = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=threads) as executor:
        futures = {executor.submit(scan_port, target, p): p for p in ports}
        for fut in concurrent.futures.as_completed(futures):
            results.append(fut.result())

    results.sort(key=lambda x: x[0])
    for port, status in results:
        if status.startswith('open'):
            print(f'  {GREEN}{port:>5}/tcp   {status}{RESET}')
        elif status == 'closed':
            print(f'  {RED}{port:>5}/tcp   {status}{RESET}')
        else:
            print(f'  {YELLOW}{port:>5}/tcp   {status}{RESET}')


if __name__ == '__main__':
    main()
