#!/bin/bash
# libidn2 smoke test on z/OS.
#
# NOTE (z/OS limitation, verified 2026-12-30): idn2 punycode DECODE and
# ASCII-domain lookup work; non-ASCII (UTF-8) ENCODE via stdin fails with
# "toAscii: string contains a disallowed character" because z/OS USS has
# no UTF-8 locale (locale -a shows only EBCDIC codepages) and libidn2's
# IDNA2008 stringprep needs one. Encode is therefore not tested here.
IDN2="$1"
[ -x "$IDN2" ] || { echo "SMOKE_TOTAL=1 FAIL (binary missing)"; exit 1; }
PASS=0; TOTAL=3

# 1. --version
"$IDN2" --version > /dev/null 2>&1 && PASS=$((PASS+1))

# 2. ASCII domain lookup (passthrough, exit 0)
TMP=$(mktemp /tmp/idn2_smoke.XXXXXX)
touch "$TMP"; chtag -b "$TMP" 2>/dev/null
printf 'example.com\n' > "$TMP"
OUT=$("$IDN2" < "$TMP" 2>/dev/null)
[ "$OUT" = "example.com" ] && PASS=$((PASS+1))

# 3. punycode decode: xn--flsse-gua.de -> fluesse.de (UTF-8, exit 0)
printf 'xn--flsse-gua.de\n' > "$TMP"
OUT=$("$IDN2" -d < "$TMP" 2>/dev/null)
case "$OUT" in
  fl*e.de|fl*ss*) PASS=$((PASS+1));;
esac
rm -f "$TMP"

echo "SMOKE_TOTAL=$TOTAL SMOKE_PASS=$PASS"
[ "$PASS" -eq "$TOTAL" ]
