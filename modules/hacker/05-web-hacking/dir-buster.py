#!/usr/bin/env python3

import sys
import concurrent.futures
from urllib.parse import urljoin
from typing import List, Tuple

import requests

GREEN = '\033[92m'
RED = '\033[91m'
YELLOW = '\033[93m'
CYAN = '\033[96m'
MAGENTA = '\033[95m'
BOLD = '\033[1m'
RESET = '\033[0m'

STATUS_COLORS = {
    200: GREEN,
    201: GREEN,
    204: GREEN,
    301: CYAN,
    302: CYAN,
    307: CYAN,
    308: CYAN,
    400: YELLOW,
    401: YELLOW,
    403: RED,
    404: RED,
    405: YELLOW,
    500: MAGENTA,
    502: MAGENTA,
    503: MAGENTA,
}


def check_dir(base_url: str, word: str, extensions: List[str]) -> List[Tuple[str, int]]:
    results = []
    paths = [word]
    for ext in extensions:
        paths.append(f'{word}{ext}')
    for path in paths:
        url = urljoin(base_url + ('/' if not base_url.endswith('/') else ''), path)
        try:
            resp = requests.get(url, timeout=8, allow_redirects=False,
                                headers={'User-Agent': 'Mozilla/5.0'})
            results.append((url, resp.status_code, len(resp.content)))
        except requests.RequestException:
            results.append((url, 0, 0))
    return results


def main():
    if len(sys.argv) < 3:
        print(f'{YELLOW}Usage: {sys.argv[0]} <url> <wordlist> [threads] [extensions]{RESET}')
        print(f'{YELLOW}  extensions: "php,asp,js" (comma-separated, no dot){RESET}')
        sys.exit(1)

    url = sys.argv[1].rstrip('/')
    wordlist_path = sys.argv[2]
    threads = int(sys.argv[3]) if len(sys.argv) > 3 else 20
    extensions = [f'.{e.strip()}' for e in sys.argv[4].split(',')] if len(sys.argv) > 4 else []

    try:
        with open(wordlist_path, 'r', errors='ignore') as f:
            words = [line.strip() for line in f if line.strip()]
    except FileNotFoundError:
        print(f'{RED}[!] Wordlist not found: {wordlist_path}{RESET}')
        sys.exit(1)

    print(f'{CYAN}[*] Dir-busting: {url}{RESET}')
    print(f'{CYAN}[*] Wordlist: {wordlist_path} ({len(words)} entries){RESET}')
    if extensions:
        print(f'{CYAN}[*] Extensions: {", ".join(extensions)}{RESET}')

    found: List[Tuple[str, int, int]] = []
    with concurrent.futures.ThreadPoolExecutor(max_workers=threads) as executor:
        futures = {executor.submit(check_dir, url, w, extensions): w for w in words}
        for fut in concurrent.futures.as_completed(futures):
            for result in fut.result():
                rurl, code, size = result
                if code and code != 404:
                    found.append((rurl, code, size))

    found.sort(key=lambda x: x[1])
    print()
    for rurl, code, size in found:
        color = STATUS_COLORS.get(code, RESET)
        print(f'  {color}[{code}]{RESET} {rurl} {CYAN}({size} bytes){RESET}')

    if not found:
        print(f'{YELLOW}[!] No interesting paths found.{RESET}')
    else:
        print(f'\n{GREEN}[+] {len(found)} interesting path(s) found.{RESET}')


if __name__ == '__main__':
    main()
