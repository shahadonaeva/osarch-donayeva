#!/usr/bin/env bash
set -euo pipefail

# Connect to one of the Bandit levels covered in Lab 8.
# Usage: ./scripts/bandit.sh <level>
if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <level> (0-12)" >&2
    exit 1
fi

level="$1"
if [[ ! "$level" =~ ^[0-9]+$ ]]; then
    echo "Error: level must contain digits only." >&2
    exit 1
fi

if [[ ! "$level" =~ ^([0-9]|1[0-2])$ ]]; then
    echo "Error: use a level from 0 to 12 without leading zeros." >&2
    exit 1
fi

user="bandit${level}"
exec ssh -p 2220 "${user}@bandit.labs.overthewire.org"
