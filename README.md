# Weirdly useful things you can do with Google Antigravity

A small collection of workflows where Google Antigravity digs through your local folders, Google Takeout exports, Gmail threads, YouTube history, and photos to build something worth showing a friend.

Every recipe ships with synthetic sample files in [`examples/`](examples/) so you can try it without connecting personal accounts.

## Jump to a recipe

- **[Family tree from a shoebox](usecases/google-ecosystem/family-tree-from-a-shoebox.md)** — messy family letters, passport notes, and photo captions → interactive family tree with source citations and flagged date conflicts ([preview](#1-family-tree-from-a-shoebox) · [sample](examples/family-tree-from-a-shoebox/))
- **[YouTube rabbit holes timeline](usecases/google-ecosystem/youtube-rabbit-holes.md)** — Google Takeout `watch-history.json` → 12-month chart of your seasonal obsessions ([preview](#2-youtube-rabbit-holes-from-google-takeout) · [sample](examples/youtube-rabbit-holes/))
- **[Trip mistake catcher](usecases/google-ecosystem/trip-mistake-catcher.md)** — Gmail flight/hotel/train bookings + saved Google Maps places → catches late check-ins, closed days, and wrong stations ([preview](#3-catch-travel-mistakes-hiding-in-gmail-bookings) · [sample](examples/trip-mistake-catcher/))
- **[Grandma's cookbook](usecases/personal-life/grandmas-cookbook.md)** — photos of stained handwritten recipe cards → printable side-by-side book that flags unreadable smudges instead of guessing ([preview](#4-stained-handwritten-recipe-cards-to-printable-book) · [sample](examples/grandmas-cookbook/))
- **[Forgotten money & promises in Gmail](usecases/google-ecosystem/forgotten-money-and-promises.md)** — finds expiring flight credits, unreceived refunds, and Sent "I'll send it tomorrow" emails you forgot, drafts replies only ([sample](examples/forgotten-money-and-promises/))
- **[YouTube argument map](usecases/google-ecosystem/youtube-argument-map.md)** — compares competing YouTube tutorials and maps where experts agree vs. contradict each other with timestamps ([sample](examples/youtube-argument-map/))

---

## 1. Family tree from a shoebox

Drop old family letters, passport extracts, photo captions, and forwarded emails into one folder. Antigravity connects the dots into a clickable family tree where every link cites its exact source file, and whenever two documents disagree on a date, both stay visible.

![Interactive Kovalenko family tree with smooth pan and Petro's 1931 vs 3 February 1932 conflict](assets/family-tree-demo.gif)

- **Caught in the sample:** Aunt Olena's 1968 letter says Petro was born in `1931`, while the 1974 passport extract lists `3 February 1932`. It also links "Mykola and Stefa? Winnipeg, 1956" with "Uncle Mykola's wife was Stefania" while keeping Hanna's son Mykola (born `1958`) separate.
- **[Recipe & prompt →](usecases/google-ecosystem/family-tree-from-a-shoebox.md)** · [Sample archive](examples/family-tree-from-a-shoebox/)

---

## 2. YouTube rabbit holes from Google Takeout

Export `watch-history.json` from Google Takeout and map the sudden obsessions you fell into across the year instead of a generic top-10 channel list.

![12-month editorial bar chart showing 4 seasonal YouTube obsessions across 75 sample opens](assets/youtube-rabbit-holes.png)

- **Watch out for:** Google Takeout only records videos you *opened*, not watch duration. Auto-played Shorts and accidental clicks can inflate a month unless you filter one-off noise.
- **[Recipe & prompt →](usecases/google-ecosystem/youtube-rabbit-holes.md)** · [Sample Takeout JSON](examples/youtube-rabbit-holes/)

---

## 3. Catch travel mistakes hiding in Gmail bookings

Point Antigravity at your flight confirmation, hotel booking, train tickets, and saved Google Maps places before you fly. Instead of summarizing each email, it hunts for schedule clashes and fine-print traps.

![Lisbon boarding pass and timeline showing 23:40 arrival missing 22:00 check-in, closed Monday museum, and wrong train station](assets/trip-mistake-catcher.png)

- **Caught in the sample:** Flight lands at `23:40` while guesthouse check-in closes at `22:00`, a museum is planned for Monday when it's closed, and the Porto train leaves from Lisboa-Oriente instead of Santa Apolónia.
- **[Recipe & prompt →](usecases/google-ecosystem/trip-mistake-catcher.md)** · [Sample Lisbon bookings](examples/trip-mistake-catcher/)

---

## 4. Stained handwritten recipe cards to printable book

Feed it phone photos of faded, coffee-stained family recipe cards. It builds a print-ready book that keeps the original photo beside the clean text, preserves margin notes verbatim, and flags unreadable smudges instead of hallucinating measurements.

![Real handwritten stained recipe card beside the clean typed cookbook page](assets/grandmas-cookbook-preview.png)

- **Watch out for:** Without an explicit "never guess" rule, vision models tend to invent a plausible baking quantity right over a coffee blotch. Flagging `[illegible — check original]` keeps the recipe honest.
- **[Recipe & prompt →](usecases/personal-life/grandmas-cookbook.md)** · [Sample stained card](examples/grandmas-cookbook/)

---

<details>
<summary>Connecting your real Gmail, Drive, or Takeout (privacy notes)</summary>

- Use the synthetic samples in `examples/` with cloud-backed agents. For private family, inbox, or Takeout archives, check where your selected model processes files before sharing them, or use a local-only runtime if data must stay on your machine.
- For your own **YouTube history**, grab `watch-history.json` from [takeout.google.com](https://takeout.google.com/).
- For live **Gmail or Google Drive** access, connect the Google Workspace plugins/MCP in Antigravity with read-only permissions where possible, and never allow unattended email sending.

</details>

## Add a recipe

Built a workflow in Antigravity that made you want to text a screenshot to a friend? Drop a small synthetic sample in `examples/<slug>/`, follow the 6-section format in [CONTRIBUTING.md](CONTRIBUTING.md), and open a PR.
