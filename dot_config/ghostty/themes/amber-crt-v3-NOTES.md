# amber-crt v3 candidates — A/B notes

Three directions to push the suite further from the gruvbox-family palette neighborhood.
Only `palette[1]` (coral), `palette[3]` (gold), `selection-background`, plus their bright
variants `palette[9]` and `palette[11]` move. Everything else is locked to v2 so the
suite-wide identity (olive bg, muted fg, warm grey structure, lone clean cyan, etc.) holds.

## Candidate A — high voltage phosphor

| color | v2 | v3-a | shift |
|---|---|---|---|
| coral (palette 1) | `#d04a2a` | `#e83820` | hotter, more red, more saturated |
| gold (palette 3) | `#dba94a` | `#f0b830` | brighter saturated amber |
| selection bg | `#4a2f15` | `#5a2a08` | deeper burnt umber |
| bright red (9) | `#ff7733` | `#ff5520` | peak phosphor red-orange |
| bright yellow (11) | `#e8a040` | `#ffc340` | peak phosphor amber |

**Watch for**:
- btop CPU gradient at 50%+ load — that's where coral and gold both show. If CPU bar at 70% feels "fire engine" too much, candidate A is too hot.
- lazygit `HEAD -> main, origin/main` labels — coral lights up there.
- nvim diagnostic warnings (orange) and errors (coral). `:Telescope diagnostics` is the fastest test surface.
- statusline pill — gold shifts more saturated.

**Risk**: most divergent in *temperature*, least divergent in *hue family*. Could feel like "v2 with the brightness knob turned up" rather than a different palette.

## Candidate B — archival / sophisticated

| color | v2 | v3-b | shift |
|---|---|---|---|
| coral | `#d04a2a` | `#b25839` | terra cotta / rust |
| gold | `#dba94a` | `#b89460` | antique brass |
| selection bg | `#4a2f15` | `#3a2e1c` | muted sepia |
| bright red (9) | `#ff7733` | `#cc6638` | calmer rust-orange |
| bright yellow (11) | `#e8a040` | `#c89860` | tarnished metal |

**Watch for**:
- All accents desaturate — the suite feels older, calmer, more "library at dusk".
- lazygit `HEAD` label loses some pop — still readable, but less alarming.
- btop bar maxima look less aggressive (rust > red).
- Statusline pill goes brass — feels less "phosphor", more "engraved metal".

**Risk**: easier on the eyes for long sessions, but also LESS distinctive. The muted family is everforest/flexoki territory. Could feel like you joined a different theme family rather than carving your own. If you go this direction, the suite needs a strong philosophical narrative to differentiate.

## Candidate C — oxblood & dijon

| color | v2 | v3-c | shift |
|---|---|---|---|
| coral | `#d04a2a` | `#a13030` | oxblood / deep wine red |
| gold | `#dba94a` | `#bea045` | dijon mustard |
| selection bg | `#4a2f15` | `#3d1a1a` | burgundy-brown |
| bright red (9) | `#ff7733` | `#d04545` | wine red phosphor |
| bright yellow (11) | `#e8a040` | `#d8b040` | dijon afterglow |

**Watch for**:
- coral leaves the orange/amber family entirely — diagnostic errors and `git status` "deleted" stop being orange-red, become true wine red.
- gold goes yellower / less warm. Statusline pill, btop titles, fzf borders all shift toward mustard.
- selection bg now reads as deep burgundy under selection-fg `#ffe9b3` (cream on burgundy = warm vintage book vibe).
- magenta `#a06880` (palette 5) is right next to oxblood `#a13030` in luminance. They're hue-distinct (magenta has blue undertone, oxblood is pure red) but check anything that uses both — e.g., nvim character text vs `:term` colored output.

**Risk**: most distinctive — definitely not gruvbox anymore. Cursor and statusline pill stay orange (locked) so the "amber spotlight" identity survives. Body text + dim/bright variants still warm.
**Reward**: this is the candidate that gives the suite a real "this is its own thing" identity. Not amber phosphor exactly anymore — more like "warm vintage scientific instrument panel". The mood shifts.

## How to A/B

1. Switch ghostty `theme = amber-crt-v3-a` / `-v3-b` / `-v3-c` and reload.
2. **Open btop** and let it run 30 seconds. Watch the CPU graph as load varies — coral + gold both show on the gradient endpoints.
3. **Open lazygit** on a repo with `HEAD -> main, origin/main` visible. That label is a coral concentration point.
4. **Open nvim**, write a deliberate type error in some file. The `:Telescope diagnostics` view will surface coral (error) and orange/gold (warn) side by side.
5. **Open a long fzf list** (`Ctrl-T`). The match highlight `hl` (gold variant) shows hot.
6. **Compare statuslines** — tmux session pill stays orange (locked across all candidates, controlled by `.tmux.conf` not the palette). nvim StatusLine bg also stays orange. So the "amber spotlight" anchor is constant — what changes is everything else.
7. After 5 minutes per candidate, ask: which one *feels* like a place you want to live, not just look at?

## Picking + propagation

When you pick a winner:
- Save it as `amber-crt-v3` (canonical) in ghostty themes.
- Run a follow-up local session — I'll propagate to nvim, btop, tmux, starship, lazygit, fzf with depth-aware adjustments to bg layers and warm-grey ordering, same as the v1→v2 pass.
- Then write the standalone nvim colorscheme (the "#2" plan) so the whole suite stops literally extending gruvbox-material.

## My honest pick (just my opinion)

Candidate **C** if you want to actually break free of the gruvbox neighborhood and have a defensible "this is its own thing" suite. The oxblood-dijon pairing is the kind of choice published themes get remembered for.

Candidate **B** if you've decided the suite is for *your daily comfort* not for publishing — it's the most peaceful for long sessions.

Candidate **A** if you want to stay closest to v2 but with more energy. Lowest risk, smallest gain.
