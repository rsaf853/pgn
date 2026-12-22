# pgn

K. Anderson vs R. Spencer — a collection of their Lichess games against
each other, and only each other.

- Grid of final positions, with result, date, game type (speed, clock,
  rated/casual) and the opening (ECO + name, detected automatically)
  beside each board.
- Click a game (`#/game/<id>`) to walk through the score: move list,
  arrow keys, flip, autoplay, copy PGN, link back to Lichess.
- Private notes: log in with the same account as e4e5.uk to write a
  note per game and short comments on individual moves. Notes live in
  Supabase (`pgn_notes`, row-level security: authenticated only) and
  are never shown to visitors.

The two Lichess usernames are read from the accounts linked on
e4e5.uk. Login and editing are hidden the same way as e4e5.uk:
the small square at the bottom of the page is login/logout,
**checkmate**/**stalemate** toggles edit mode (notes and move
comments are editable only then), and the settings icon that
appears in edit mode overrides the two usernames locally.

## Setup

1. Run `supabase.sql` once in the Supabase SQL editor (same project
   as e4e5.uk) to create the private notes table.
2. GitHub Pages: Settings → Pages → deploy from branch `main`, root.
3. Preview without Lichess data: open `index.html?demo=1`.

Single `index.html`, Pretendard, monochrome and square-cornered —
same family as the other sites. Chess pieces and the SAN parser are
the ones from e4e5.uk.
