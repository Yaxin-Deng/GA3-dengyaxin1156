#!/bin/bash
set -euo pipefail

file_pathway="$1"
line_number="$2"

head -n "$line_number" "$file_pathway" | tail -n 1