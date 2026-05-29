#!/usr/bin/env python3

import re
import sys
import requests

GREEN = '\033[92m'
RED = '\033[91m'
YELLOW = '\033[93m'
CYAN = '\033[96m'
RESET = '\033[0m'

EMAIL_REGEX = r'[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}'


def scrape_emails(url: str) -> set:
    try:
        headers = {'User-Agent': 'Mozilla/5.0 (X11; Linux x86_64; rv:120.0) Gecko/20100101 Firefox/120.0'}
        resp = requests.get(url, headers=headers, timeout=15)
        resp.raise_for_status()
    except requests.exceptions.RequestException as e:
        print(f'{RED}[!] Request failed: {e}{RESET}')
        sys.exit(1)

    found = re.findall(EMAIL_REGEX, resp.text)
    return set(found)


def main():
    if len(sys.argv) < 2:
        print(f'{YELLOW}Usage: {sys.argv[0]} <url>{RESET}')
        sys.exit(1)

    url = sys.argv[1]
    print(f'{CYAN}[*] Scraping emails from: {url}{RESET}')

    emails = scrape_emails(url)

    if not emails:
        print(f'{YELLOW}[!] No emails found.{RESET}')
    else:
        print(f'{GREEN}[+] Found {len(emails)} unique email(s):{RESET}')
        for e in sorted(emails):
            print(f'  {GREEN}{e}{RESET}')


if __name__ == '__main__':
    main()
