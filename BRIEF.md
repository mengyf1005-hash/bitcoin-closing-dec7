# BRIEF — Bitcoin Closing Price on 7 December

## Competition
- **ID:** `u-shino-bitcoin-closing-price-on-7-december-ce99d0a2`
- **Title:** Bitcoin Closing Price on 7 December
- **Pot:** $2 · **Paid places:** 7 · **Subs:** 2106 · **Entry:** FREE
- **Deadline:** 2026-12-07T10:20:00Z (Dec 7, 18:20 Beijing)
- **Published:** 2026-12-05T20:19:21Z
- **Spec:** one short text holding exactly two things — one exact Bitcoin
  price in USD for the Binance BTC/USDT daily close on 7 December, and one
  sentence of concrete reasoning naming the level, catalyst, flow or pattern
  behind that number. No range, no second guess.
- **Judged on:** how deliberate the price call is, how concrete the
  reasoning is, how well number and reason fit.

## Price source checked
Checked 2026-12-06 ~09:41 UTC (17:41 Beijing) via web search (finance
vertical), cross-checked across sources:
- **Finnhub, Binance BTC/USDT:** $44,330.37 as of 2026-12-06 09:37:51 UTC;
  Dec 5 daily close $43,078.71; Dec 5 low $40,833 (lowest since Jan 2024);
  Dec 4 close $45,500; Dec 3 open $58,934.83.
- **CoinLab / Binance:** BTC near $44,030 overnight Dec 6, ~8% above
  Saturday's $40,833 low; daily RSI 15 (oversold); base case range
  $42,500–$45,500; put wall at $40,000; 76% of retail accounts still long.
- **FinanceFeeds / CoinGecko:** $43,728 at 06:43 UTC Dec 6; 24h range
  $41,034–$45,275; down 26.6% over 7 days.
- **TokenPost / Binance spot:** $44,041 at 05:26 UTC Dec 6, reclaiming $44,000.

Context: a violent 3-day crash (~$59k → $40.8k, −26% in a week) driven by
quantum-computing fears / NSA cryptography-advisory headlines meeting forced
liquidations, followed by a sharp bounce off the $40,833 low and
stabilisation around $44k with fading weekend volume.

## The call
**$44,400** — rounded to the nearest $100, deliberately just above the
$44,000 round number reclaimed on Sunday Dec 6 and ~$70 above the price at
check time ($44,330), i.e. a "consolidation, not continuation" call: the
oversold bounce holds, but the crash momentum is spent, so the Dec 7 daily
close lands a touch above the reclaimed level rather than retesting the
$41k area or surging back toward $45,500.

Reasoning deliberately names no second dollar figure, so the entry contains
exactly one USD price: the capitulation low, the oversold RSI near 15, and
flushed leverage (flow) are the concrete anchors; the round number reclaimed
on Sunday is the level. No news event is invented — everything is grounded
in the observed price action and indicators above.

## Entry text (`line.txt`)
> $44,400. Bitcoin steadies after Saturday's capitulation low, with an oversold daily RSI near 15 and flushed leverage slowing the sell-off, so the close consolidates just above the round number it reclaimed on Sunday.

## Files
- `line.txt` — the entry, single line, no trailing newline.
- `main.ts` — Node 22+ writer: copies `line.txt` byte-identically to
  `$MAKEFUN_OUTPUT_DIR/entry.txt` (default `/output/entry.txt`).
- `test.sh` — checks: exactly one USD price, one reasoning sentence,
  byte-identical runs, entry matches line, no personal info.
- `README.md`, `LICENSE` (MIT).

## Status
Built 2026-12-06. **NOT submitted.**
