# Casino Royale: Programming Fundamentals 1, USI

A casino you play from the keyboard, written in Racket for the final project of Programming Fundamentals 1 at USI (fall 2022). You create a player profile and pick a game, and your balance updates after every spin.

**Team of 4:** Matthias Rota, Theodor Vavassori, Patrick Magnani, Noah Salvi.
**My part:** with Theodor and Patrick, I wrote the game logic and the player profile system, then wired everything together in `big-bang`. Noah built the visual components.

## Games

| Key | Game |
|---|---|
| `d` | Dice |
| `s` | Slot machine |
| `1` / `0` | Roulette, betting on black / red |
| `b` → `r` | Roulette, betting on a single number |
| `q` | Save your balance to your profile |

## Run it

1. Open `casino.rkt` in [DrRacket](https://racket-lang.org/). The language is *Advanced Student*, set in the file header.
2. Create a profile or log in: `(GAME_STATE_CREATOR "your name")`
3. Start: `(main player_in_use)`

More detail is in the [user guide](docs/user-guide.md).

## How it works

The program is a `big-bang` world. `render` draws the dice, slots and roulette from random draws, `handle-key` turns key presses into game moves, and a player list keeps every profile's name and balance for as long as the program runs. The [developer guide](docs/developer-guide.md) lists the functions.

The [written report](docs/report.md) covers how the project went, including the "player handling system crisis": trying to keep profiles without `set!`, and why we ended up using it anyway. The [milestones](docs/milestones.md) show the progress week by week.

`Racket` · `HtDP` · `2htdp/universe` · `2htdp/image`
