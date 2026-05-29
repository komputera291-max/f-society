#!/usr/bin/env python3

import sys
import re
from typing import List, Dict, Tuple

GREEN = '\033[92m'
RED = '\033[91m'
YELLOW = '\033[93m'
CYAN = '\033[96m'
BOLD = '\033[1m'
RESET = '\033[0m'

HASH_DB: List[Tuple[str, str, int, str, str]] = [
    ('MD5', r'^[a-f0-9]{32}$', 32, 'lowercase hex', ''),
    ('MD5 (uppercase)', r'^[A-F0-9]{32}$', 32, 'uppercase hex', ''),
    ('SHA1', r'^[a-f0-9]{40}$', 40, 'lowercase hex', ''),
    ('SHA1 (uppercase)', r'^[A-F0-9]{40}$', 40, 'uppercase hex', ''),
    ('SHA256', r'^[a-f0-9]{64}$', 64, 'lowercase hex', ''),
    ('SHA256 (uppercase)', r'^[A-F0-9]{64}$', 64, 'uppercase hex', ''),
    ('SHA512', r'^[a-f0-9]{128}$', 128, 'lowercase hex', ''),
    ('SHA512 (uppercase)', r'^[A-F0-9]{128}$', 128, 'uppercase hex', ''),
    ('NTLM', r'^[a-f0-9]{32}$', 32, 'lowercase hex', '$NT$'),
    ('MySQL 5.x', r'^\*[A-F0-9]{40}$', 41, 'uppercase hex with leading *', ''),
    ('MySQL 3.x', r'^[a-f0-9]{16}$', 16, 'lowercase hex', ''),
    ('SHA224', r'^[a-f0-9]{56}$', 56, 'lowercase hex', ''),
    ('SHA384', r'^[a-f0-9]{96}$', 96, 'lowercase hex', ''),
    ('RIPEMD160', r'^[a-f0-9]{40}$', 40, 'lowercase hex', ''),
    ('CRC32', r'^[a-f0-9]{8}$', 8, 'lowercase hex', ''),
    ('Adler32', r'^[a-f0-9]{8}$', 8, 'lowercase hex', ''),
    ('MD4', r'^[a-f0-9]{32}$', 32, 'lowercase hex', ''),
    ('MD2', r'^[a-f0-9]{32}$', 32, 'lowercase hex', ''),
    ('GOST R 34.11-2012 (Streebog) 256-bit', r'^[a-f0-9]{64}$', 64, 'lowercase hex', ''),
    ('GOST R 34.11-2012 (Streebog) 512-bit', r'^[a-f0-9]{128}$', 128, 'lowercase hex', ''),
    ('Whirlpool', r'^[a-f0-9]{128}$', 128, 'lowercase hex', ''),
    ('SNEFRU', r'^[a-f0-9]{64}$', 64, 'lowercase hex', ''),
    ('SHA3-224', r'^[a-f0-9]{56}$', 56, 'lowercase hex', ''),
    ('SHA3-256', r'^[a-f0-9]{64}$', 64, 'lowercase hex', ''),
    ('SHA3-384', r'^[a-f0-9]{96}$', 96, 'lowercase hex', ''),
    ('SHA3-512', r'^[a-f0-9]{128}$', 128, 'lowercase hex', ''),
    ('BLAKE2b-256', r'^[a-f0-9]{64}$', 64, 'lowercase hex', ''),
    ('BLAKE2b-512', r'^[a-f0-9]{128}$', 128, 'lowercase hex', ''),
    ('LM', r'^[a-f0-9]{32}$', 32, 'lowercase hex', ''),
    ('Kerberos 5 TGS-REP', r'^[a-f0-9]{32}$', 32, 'lowercase hex', ''),
    ('bcrypt', r'^\$2[aby]?\$\d{2}\$[A-Za-z0-9./]{53}$', 60, 'dollar-2{a/b/y}-cost-salt-hash', ''),
    ('bcrypt (blowfish)', r'^\$2[aby]?\$\d{2}\$[A-Za-z0-9./]{53}$', 60, 'dollar-2{a/b/y}-cost-salt-hash', ''),
    ('SHA512 crypt', r'^\$6\$[A-Za-z0-9./]{1,16}\$[A-Za-z0-9./]{86}$', -1, 'dollar-6-salt-hash', ''),
    ('SHA256 crypt', r'^\$5\$[A-Za-z0-9./]{1,16}\$[A-Za-z0-9./]{43}$', -1, 'dollar-5-salt-hash', ''),
    ('MD5 crypt', r'^\$1\$[A-Za-z0-9./]{1,8}\$[A-Za-z0-9./]{22}$', -1, 'dollar-1-salt-hash', ''),
    ('Apache $apr1$', r'^\$apr1\$[A-Za-z0-9./]{1,8}\$[A-Za-z0-9./]{22}$', -1, 'dollar-apr1-salt-hash', ''),
    ('DES crypt', r'^[A-Za-z0-9./]{13}$', 13, '13 chars, base64-like', ''),
    ('BSD NT', r'^\$3\$[A-Za-z0-9./]+$', -1, 'dollar-3-base64', ''),
]


def identify_hash(hash_str: str) -> List[str]:
    matches = []
    for name, pattern, length, desc, prefix in HASH_DB:
        if length > 0 and len(hash_str) != length:
            continue
        if re.match(pattern, hash_str, re.IGNORECASE):
            entry = f'{name} ({desc})'
            if entry not in matches:
                matches.append(entry)
    return matches


def main():
    if len(sys.argv) < 2:
        print(f'{YELLOW}Usage: {sys.argv[0]} <hash>{RESET}')
        sys.exit(1)

    hash_str = sys.argv[1].strip()

    print(f'{BOLD}{CYAN}Hash Identifier{RESET}')
    print(f'{CYAN}{"─" * 50}{RESET}')
    print(f'{BOLD}Hash:{RESET} {hash_str}')
    print(f'{BOLD}Length:{RESET} {len(hash_str)} characters')
    print(f'{BOLD}Character set:{RESET} ', end='')

    if re.match(r'^[a-f0-9]+$', hash_str):
        print('lowercase hex')
    elif re.match(r'^[A-F0-9]+$', hash_str):
        print('uppercase hex')
    elif re.match(r'^[a-fA-F0-9]+$', hash_str):
        print('mixed hex')
    elif re.match(r'^[A-Za-z0-9+/=]+$', hash_str):
        print('base64')
    elif hash_str.startswith('$'):
        print('Unix crypt-style')
    else:
        print('alphanumeric / other')

    print(f'\n{BOLD}Possible matches:{RESET}')

    results = identify_hash(hash_str)

    if not results:
        print(f'  {RED}No matching hash types found.{RESET}')
    else:
        for r in results:
            print(f'  {GREEN}→{RESET} {r}')

    print(f'\n{YELLOW}[!] Note: Many hash types have overlapping patterns.{RESET}')
    print(f'{YELLOW}    Manually verify using context (e.g., password length, format).{RESET}')


if __name__ == '__main__':
    main()
