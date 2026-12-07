# Bitcoin Closing Price on 7 December — make.fun entry

[![make.fun · u-shino-bitcoin-closing-price-on-7-december-ce99d0a2](https://make.fun/badge/u-shino-bitcoin-closing-price-on-7-december-ce99d0a2.svg)](https://make.fun/bounty/u-shino-bitcoin-closing-price-on-7-december-ce99d0a2?utm_source=github&utm_medium=readme&utm_campaign=u-shino-bitcoin-closing-price-on-7-december-ce99d0a2)
[![rank](https://make.fun/badge/u-shino-bitcoin-closing-price-on-7-december-ce99d0a2/mengyf1005-hash/bitcoin-closing-dec7/rank.svg)](https://make.fun/bounty/u-shino-bitcoin-closing-price-on-7-december-ce99d0a2/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-shino-bitcoin-closing-price-on-7-december-ce99d0a2)
[![reward](https://make.fun/badge/u-shino-bitcoin-closing-price-on-7-december-ce99d0a2/mengyf1005-hash/bitcoin-closing-dec7/reward.svg)](https://make.fun/bounty/u-shino-bitcoin-closing-price-on-7-december-ce99d0a2?utm_source=github&utm_medium=readme&utm_campaign=u-shino-bitcoin-closing-price-on-7-december-ce99d0a2)


One-liner entry for competition
`u-shino-bitcoin-closing-price-on-7-december-ce99d0a2`
($2 pot, 7 paid places, FREE entry, deadline 2026-12-07T10:20:00Z).

## Entry

> $44,400. Bitcoin steadies after Saturday's capitulation low, with an oversold daily RSI near 15 and flushed leverage slowing the sell-off, so the close consolidates just above the round number it reclaimed on Sunday.

The call: **$44,400** for the Binance BTC/USDT daily close on 7 December.
Checked against the live price on 2026-12-06 (~09:41 UTC): BTC was trading
around $44,330 on Binance after bouncing off Saturday's $40,833
capitulation low (Dec 5 close $43,078.71), with daily RSI near 15
(oversold) and flushed leverage slowing the sell-off. The price is a
deliberate consolidation call — just above the $44,000 round number
reclaimed on Sunday — rather than a retest of the lows or a snap back
toward $45,500. See `BRIEF.md` for the full price-source record.

## Build / run

Requires Node 22+ (uses only `node:fs`, `node:path`, `node:url`).

```sh
# writes line.txt byte-identically to $MAKEFUN_OUTPUT_DIR/entry.txt
# (default /output/entry.txt)
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts

# run the checks
./test.sh
```

`main.ts` is deterministic: same input bytes in, same output bytes out,
no network, no timestamps in the output.

## Files

| File | Purpose |
| --- | --- |
| `line.txt` | The entry — one line, no trailing newline |
| `main.ts` | Deterministic writer to `entry.txt` |
| `test.sh` | Entry checks (price count, sentence count, determinism, no personal info) |
| `BRIEF.md` | Competition brief + price source + reasoning |
| `LICENSE` | MIT |

## Status

Built 2026-12-06. **NOT submitted.**
