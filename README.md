# C ↔ Racket Quine

A self-reproducing quine program that cycles between C and Racket.

## Files

- `q.c`   - The C quine
- `q.rkt` - The Racket quine

## Usage

**C → Racket:**
```bash
gcc q.c -o q && ./q > q.rkt
```

**Racket → C:**
```bash
racket q.rkt > q.c
```

## How It Works

Each file embeds the other's source code, using:
- `|` (pipe, ASCII 124) to mark where the embedded blob starts
- `@` (at, ASCII 64) to mark where the full source gets inserted/escaped
