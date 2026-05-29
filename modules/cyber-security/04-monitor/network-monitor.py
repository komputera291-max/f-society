#!/usr/bin/env python3

import sys
import time
import os
import struct
from typing import List, Dict, Tuple

GREEN = '\033[92m'
RED = '\033[91m'
YELLOW = '\033[93m'
CYAN = '\033[96m'
BOLD = '\033[1m'
RESET = '\033[0m'

TCP_STATES = {
    1: 'ESTABLISHED',
    2: 'SYN_SENT',
    3: 'SYN_RECV',
    4: 'FIN_WAIT1',
    5: 'FIN_WAIT2',
    6: 'TIME_WAIT',
    7: 'CLOSED',
    8: 'CLOSE_WAIT',
    9: 'LAST_ACK',
    10: 'LISTEN',
    11: 'CLOSING',
}


def ip_from_hex(hex_ip: str) -> str:
    try:
        num = int(hex_ip, 16)
        return f'{(num >> 24) & 0xff}.{(num >> 16) & 0xff}.{(num >> 8) & 0xff}.{num & 0xff}'
    except ValueError:
        return '0.0.0.0'


def port_from_hex(hex_port: str) -> int:
    try:
        return int(hex_port, 16)
    except ValueError:
        return 0


def read_proc_tcp() -> List[Dict]:
    connections = []
    for fname in ['/proc/net/tcp', '/proc/net/tcp6']:
        try:
            with open(fname, 'r') as f:
                lines = f.readlines()[1:]
        except FileNotFoundError:
            continue

        for line in lines:
            parts = line.strip().split()
            if len(parts) < 12:
                continue
            try:
                local = parts[1]
                rem = parts[2]
                state = int(parts[3], 16)

                l_ip_str, l_port_str = local.split(':')
                r_ip_str, r_port_str = rem.split(':')

                local_ip = ip_from_hex(l_ip_str)
                local_port = port_from_hex(l_port_str)
                remote_ip = ip_from_hex(r_ip_str)
                remote_port = port_from_hex(r_port_str)

                state_name = TCP_STATES.get(state, f'UNKNOWN({state})')

                conn = {
                    'local_ip': local_ip,
                    'local_port': local_port,
                    'remote_ip': remote_ip,
                    'remote_port': remote_port,
                    'state': state_name,
                }
                connections.append(conn)
            except (ValueError, IndexError):
                continue

    return connections


def display_connections(connections: List[Dict]) -> None:
    os.system('clear' if os.name == 'posix' else 'cls')
    print(f'{BOLD}{CYAN}Network Monitor - Real-Time Connections{RESET}')
    print(f'{BOLD}{CYAN}{"=" * 80}{RESET}')
    print(f'{BOLD}{"Local Address":<30s} {"Remote Address":<30s} {"State":<15s}{RESET}')
    print(f'{CYAN}{"-" * 80}{RESET}')

    if not connections:
        print(f'{YELLOW}  No active TCP connections found.{RESET}')
        return

    for conn in connections:
        if conn['remote_ip'] == '0.0.0.0' and conn['state'] == 'LISTEN':
            continue
        local = f'{conn["local_ip"]}:{conn["local_port"]}'
        remote = f'{conn["remote_ip"]}:{conn["remote_port"]}'
        state = conn['state']

        if state == 'ESTABLISHED':
            color = GREEN
        elif state in ('TIME_WAIT', 'CLOSE_WAIT'):
            color = YELLOW
        elif state == 'LISTEN':
            color = CYAN
        else:
            color = RESET

        print(f'  {color}{local:<30s} {remote:<30s} {state:<15s}{RESET}')


def main():
    interface = sys.argv[1] if len(sys.argv) > 1 else None

    print(f'{CYAN}[*] Network Monitor active{RESET}', end='')
    if interface:
        print(f' on interface: {interface}', end='')
    print()

    try:
        while True:
            conns = read_proc_tcp()
            display_connections(conns)
            time.sleep(2)
    except KeyboardInterrupt:
        print(f'\n{YELLOW}[!] Monitor stopped.{RESET}')
        sys.exit(0)


if __name__ == '__main__':
    main()
