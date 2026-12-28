#!/usr/bin/env sh
set -eu
awk '
/^[[:space:]]*status:[[:space:]]*merged/ { m++ }
/^[[:space:]]*status:[[:space:]]*active/ { a++ }
END { printf "active=%d merged=%d\n", a+0, m+0 }
' "$1"