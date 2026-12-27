# Weirdly useful things you can do with Google Antigravity

A small collection of workflows where Google Antigravity digs through your local folders, Google Takeout exports, Gmail threads, YouTube history, and photos to build something worth showing a friend.

Every recipe ships with synthetic sample files and a ready-to-copy `PROMPT.md` inside [`examples/`](examples/), so you can try it without connecting personal accounts.

## Recipes at a glance

| Recipe | What goes in and comes out | Try it |
|---|---|---|
| [Family tree from a shoebox](usecases/google-ecosystem/family-tree-from-a-shoebox.md) | Messy letters, passport notes, and photo captions into a clickable family tree with source quotes and flagged date conflicts | [Sample + prompt](examples/family-tree-from-a-shoebox/) |
| [YouTube rabbit holes](usecases/google-ecosystem/youtube-rabbit-holes.md) | Google Takeout `watch-history.json` into a 12-month chart of your sudden obsessions | [Sample + prompt](examples/youtube-rabbit-holes/) |
| [Trip mistake catcher](usecases/google-ecosystem/trip-mistake-catcher.md) | Gmail flight, hotel, and train bookings plus saved Maps pins into a pre-flight clash check | [Sample + prompt](examples/trip-mistake-catcher/) |
| [Grandma's cookbook](usecases/personal-life/grandmas-cookbook.md) | Scans of faded vintage recipe cards into a printable side-by-side book that flags unreadable digits | [Sample + prompt](examples/grandmas-cookbook/) |
| [Forgotten money & promises](usecases/google-ecosystem/forgotten-money-and-promises.md) | Inbox and Sent emails into a list of expiring credits, missing refunds, and unkept promises (drafts only) | [Sample + prompt](examples/forgotten-money-and-promises/) |
| [YouTube argument map](usecases/google-ecosystem/youtube-argument-map.md) | Competing YouTube transcripts into an agree vs. disagree matrix with timestamps | [Sample + prompt](examples/youtube-argument-map/) |

---

## 1. Family tree from a shoebox

Drop old family letters, passport extracts, photo captions, and forwarded emails into one folder. Antigravity connects the dots into a clickable family tree where every link cites its exact source file, and whenever two documents disagree on a date, both stay visible.

![Interactive Kovalenko family tree with smooth pan and Petro's 1931 vs 3 February 1932 conflict](assets/family-tree-demo.gif)

- **Caught in the sample** Aunt Olena's 1968 letter says Petro was born in `1931`, while the 1974 passport extract lists `3 February 1932`. It also links "Mykola and Stefa? Winnipeg, 1956" with "Uncle Mykola's wife was Stefania" while keeping Hanna's son Mykola (born `1958`) separate.
- [Full recipe](usecases/google-ecosystem/family-tree-from-a-shoebox.md) | [Copy prompt](examples/family-tree-from-a-shoebox/PROMPT.md) | [Sample folder](examples/family-tree-from-a-shoebox/)

---

## 2. YouTube rabbit holes from Google Takeout

Export `watch-history.json` from Google Takeout and map the sudden obsessions you fell into across the year instead of a generic top-10 channel list.

![12-month editorial bar chart showing 4 seasonal YouTube obsessions across 75 sample opens](assets/youtube-rabbit-holes.png)

- **Watch out for** Google Takeout only records videos you *opened*, not watch duration. Auto-played Shorts and accidental clicks can inflate a month unless you filter one-off noise.
- [Full recipe](usecases/google-ecosystem/youtube-rabbit-holes.md) | [Copy prompt](examples/youtube-rabbit-holes/PROMPT.md) | [Sample folder](examples/youtube-rabbit-holes/)

---

## 3. Catch travel mistakes hiding in Gmail bookings

Point Antigravity at your flight confirmation, hotel booking, train tickets, and saved Google Maps places before you fly. Instead of summarizing each email, it hunts for schedule clashes and fine-print traps.

![Lisbon boarding pass and timeline showing 23:40 arrival missing 22:00 check-in, closed Monday museum, and wrong train station](assets/trip-mistake-catcher.png)

- **Caught in the sample** Flight lands at `23:40` while guesthouse check-in closes at `22:00`, a museum is planned for Monday when it's closed, and the Porto train leaves from Lisboa-Oriente instead of Santa Apolónia.
- [Full recipe](usecases/google-ecosystem/trip-mistake-catcher.md) | [Copy prompt](examples/trip-mistake-catcher/PROMPT.md) | [Sample folder](examples/trip-mistake-catcher/)

---

## 4. Faded vintage recipe cards to printable book

Feed it scans or phone photos of faded family recipe cards. It builds a print-ready book that keeps the original scan beside the clean text, preserves personal wording verbatim, and flags faded numbers instead of hallucinating measurements.

![Real vintage Pound Cake recipe card beside the clean typed cookbook page](assets/grandmas-cookbook-preview.png)

- **Watch out for** Without an explicit "never guess" rule, vision models tend to invent a plausible baking quantity right over a faded digit. Flagging `[faded, check original]` keeps the recipe honest.
- [Full recipe](usecases/personal-life/grandmas-cookbook.md) | [Copy prompt](examples/grandmas-cookbook/PROMPT.md) | [Sample folder](examples/grandmas-cookbook/)

---

<details>
<summary>Connecting your real Gmail, Drive, or Takeout (privacy notes)</summary>

- Use the synthetic samples in `examples/` with cloud-backed agents. For private family, inbox, or Takeout archives, check where your selected model processes files before sharing them, or use a local-only runtime if data must stay on your machine.
- For your own **YouTube history**, grab `watch-history.json` from [takeout.google.com](https://takeout.google.com/).
- For live **Gmail or Google Drive** access, connect the Google Workspace plugins/MCP in Antigravity with read-only permissions where possible, and never allow unattended email sending.

</details>

## Add a recipe

Built a workflow in Antigravity that made you want to text a screenshot to a friend? Drop a small synthetic sample and a `PROMPT.md` in `examples/<slug>/`, follow the 6-section format in [CONTRIBUTING.md](CONTRIBUTING.md), and open a PR.
