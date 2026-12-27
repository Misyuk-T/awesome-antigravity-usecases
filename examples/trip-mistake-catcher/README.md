# Sample files for Trip Mistake Catcher

Ready-to-run sample inputs for the [Trip Mistake Catcher](../../usecases/google-ecosystem/trip-mistake-catcher.md) recipe.

## Copy-paste prompt

Grab the ready-to-paste prompt in [PROMPT.md](PROMPT.md).

## Included sample files

- `bookings/flight-confirmation.txt`
- `bookings/guesthouse-booking.txt`
- `bookings/museum-ticket.txt`
- `bookings/porto-train.txt`
- `saved-places.csv`

## Expected result

- Catches 3 clashes: CA 284 lands 23:40 after 22:00 check-in cutoff; National Tile Museum ticket is on Monday (closed Mondays); Porto train leaves Lisboa-Oriente, not Santa Apolonia
- Builds a 4-day phone-friendly offline plan (Fri May 15 to Mon May 18) with MAAT as Monday backup
- Leaves all booking files untouched and sends zero emails
