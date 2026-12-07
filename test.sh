#!/usr/bin/env bash
# Checks for the bitcoin-dec7 make.fun entry.
# Fails (non-zero exit) on the first failed check.
set -euo pipefail
cd "$(dirname "$0")"

fail() { echo "FAIL: $1" >&2; exit 1; }
pass() { echo "PASS: $1"; }

# 1. line.txt exists and is a single line with no trailing newline.
[ -f line.txt ] || fail "line.txt missing"
[ "$(wc -l < line.txt)" -eq 0 ] || fail "line.txt must be a single line (no trailing newline)"
[ -s line.txt ] || fail "line.txt is empty"
pass "line.txt is a single line with no trailing newline"

# 2. Exactly one USD price in the entry (a $ followed by digits/commas).
price_count=$(grep -o '\$[0-9][0-9,]*' line.txt | wc -l)
[ "$price_count" -eq 1 ] || fail "expected exactly 1 USD price, found $price_count"
price=$(grep -o '\$[0-9][0-9,]*' line.txt | head -n 1)
[ "$price" = '$44,400' ] || fail "expected price \$44,400, found $price"
pass "exactly one USD price: $price"

# 3. One reasoning sentence after the price: exactly one sentence-ending
#    period after the price token, and no second price-like number with $.
entry=$(cat line.txt)
body=${entry#* }
[ "$body" != "$entry" ] || fail "entry must be '<price>. <reasoning sentence>'"
sentence_endings=$(printf '%s' "$body" | grep -o '\.' | wc -l)
[ "$sentence_endings" -eq 1 ] || fail "reasoning must be exactly one sentence (found $sentence_endings periods)"
pass "exactly one reasoning sentence after the price"

# 4. Entry is short (one short text) and has no range / second guess.
len=$(wc -c < line.txt)
[ "$len" -le 400 ] || fail "entry too long ($len bytes, max 400)"
grep -qiE '\b(range|between|or |either|maybe|perhaps)\b' line.txt && fail "entry must not contain a range or second guess"
pass "entry is short ($len bytes), no range/second guess"

# 5. main.ts runs and produces byte-identical output across runs.
export MAKEFUN_OUTPUT_DIR=/tmp/makefun-bitcoin-dec7-test
rm -rf "$MAKEFUN_OUTPUT_DIR"
node main.ts >/dev/null
cp "$MAKEFUN_OUTPUT_DIR/entry.txt" /tmp/makefun-bitcoin-dec7-run1.txt
node main.ts >/dev/null
cmp -s "$MAKEFUN_OUTPUT_DIR/entry.txt" /tmp/makefun-bitcoin-dec7-run1.txt \
  || fail "runs are not byte-identical"
pass "byte-identical runs"

# 6. entry.txt matches line.txt byte-for-byte.
cmp -s "$MAKEFUN_OUTPUT_DIR/entry.txt" line.txt \
  || fail "entry.txt does not match line.txt byte-for-byte"
pass "entry.txt matches line.txt byte-for-byte"

# 7. No personal info anywhere in the entry or source files.
#    Generic shapes only (email, phone-like digit runs, long base58
#    wallet-like tokens, home paths). No literal personal values are
#    used here, so this script itself is clean.
if grep -rEi '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' \
    line.txt main.ts BRIEF.md README.md LICENSE >/dev/null 2>&1; then
  fail "email-shaped string found in entry/source files"
fi
if grep -rE '1[0-9]{10}' \
    line.txt main.ts BRIEF.md README.md LICENSE >/dev/null 2>&1; then
  fail "phone-like digit run found in entry/source files"
fi
if grep -rE '[1-9A-HJ-NP-Za-km-z]{32,44}' \
    line.txt main.ts BRIEF.md README.md LICENSE >/dev/null 2>&1; then
  fail "wallet-like token found in entry/source files"
fi
if grep -rF '/home/hatch' \
    line.txt main.ts BRIEF.md README.md LICENSE >/dev/null 2>&1; then
  fail "home path found in entry/source files"
fi
pass "no personal info in entry/source files"

echo "ALL CHECKS PASSED"
