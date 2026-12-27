# Weirdly useful things you can do with Google Antigravity

A small, growing collection of real workflows where Google Antigravity digs through your folders, Google Takeout exports, Gmail threads, YouTube history, and photos to build something you'd actually want to show a friend.

Every recipe below ships with synthetic sample files in [`examples/`](examples/) so you can try it first without connecting any personal accounts. *(The Kovalenko family, the Lisbon trip, and the YouTube history below are invented sample archives; the outputs aren't.)*

---

## 1. Who was Grandma's brother in Canada? (Family tree from a shoebox)

Drop messy family letters, passport notes, old photo captions, and forwarded emails into one folder. Antigravity connects the dots into a clickable family tree where every link cites its exact source file — and whenever two documents disagree on a date, it keeps both visible instead of guessing.

![Interactive Kovalenko family tree showing Petro's 1931 vs 1932 date conflict with source quotes](assets/family-tree-demo.gif)

- **What it caught in the sample:** Aunt Olena's 1968 letter says Petro was born in `1931`, while the 1974 passport extract lists `3 February 1932`. It also linked "Mykola and Stefa? Winnipeg, 1956" (photo back) with "Uncle Mykola's wife was Stefania" (2019 email) while keeping Hanna's son Mykola (born `1958`) as a separate person.
- **Where it screwed up first:** Without explicit rules, models either silently erased Aunt Olena's `1931` date or merged Uncle Mykola in Canada with Hanna's son Mykola. Adding the shared-name and conflict rules fixed both.
- **[Read the recipe & copy the prompt →](usecases/google-ecosystem/family-tree-from-a-shoebox.md)** · [Sample archive](examples/family-tree-from-a-shoebox/)

---

## 2. What weird rabbit holes did I fall into this year? (YouTube Takeout)

Export your `watch-history.json` from Google Takeout and ask Antigravity to map your seasonal obsessions by month instead of giving you a boring top-10 channel list.

![2026 YouTube rabbit holes timeline: Espresso dialing, Deep-sea submarines, Sourdough bread, Mechanical keyboards](assets/youtube-rabbit-holes.png)

- **Where it screwed up first:** Google Takeout only records videos you *opened*, not how long you watched. Auto-played Shorts and accidental clicks can look like an obsession unless you tell the prompt to filter one-off noise.
- **[Read the recipe & copy the prompt →](usecases/google-ecosystem/youtube-rabbit-holes.md)** · [Sample Takeout JSON](examples/youtube-rabbit-holes/)

---

## 3. Catch the travel mistakes hiding in your Gmail bookings

Point Antigravity at your flight confirmation, hotel booking, train tickets, and saved Google Maps places before you fly. Instead of summarizing each email, it hunts for schedule clashes and fine-print traps.

![Lisbon Trip Check catching 3 conflicts: late flight vs 22:00 check-in, closed museum on Monday, wrong train station](assets/trip-mistake-catcher.png)

- **What it caught in the sample:** Flight lands at `23:40` while guesthouse check-in closes at `22:00`, a museum is planned for Monday when it's closed, and the Porto train leaves from Lisboa-Oriente instead of Santa Apolónia.
- **[Read the recipe & copy the prompt →](usecases/google-ecosystem/trip-mistake-catcher.md)** · [Sample Lisbon bookings](examples/trip-mistake-catcher/)

---

## 4. Turn stained handwritten recipe cards into a printable family book

Feed it phone photos of faded, coffee-stained family recipe cards. It builds a print-ready book that keeps the original card photo beside the clean text, preserves margin notes verbatim, and highlights unreadable smudges instead of hallucinating ingredients.

![Stained handwritten Apple Sharlotka card beside the clean typed recipe with illegible butter measurement flagged](assets/grandmas-cookbook-preview.png)

- **Where it screwed up first:** Without an explicit "never guess" rule, vision models confidently invented "1 tbsp butter" right over a coffee blotch. Highlighting `[illegible — check original]` in amber keeps the recipe honest.
- **[Read the recipe & copy the prompt →](usecases/personal-life/grandmas-cookbook.md)** · [Sample stained card](examples/grandmas-cookbook/)

---

## More recipes in the folder

**Your Google inbox & YouTube**
- **[Find the money and promises I forgot in Gmail](usecases/google-ecosystem/forgotten-money-and-promises.md)** — hunts expiring flight credits, unreceived refunds, and Sent emails where you wrote "I'll send it tomorrow" and never did. Drafts follow-ups only, never auto-sends.
- **[14 hours of YouTube → one argument map](usecases/google-ecosystem/youtube-argument-map.md)** — compares competing YouTube tutorials on the same topic and shows only where experts agree vs. contradict each other, with timestamps.

<details>
<summary>Connecting your real Gmail / Drive / Takeout (read-only notes)</summary>

- Every recipe works locally on the bundled synthetic files in `examples/` with zero account setup.
- For your own **YouTube history**, grab `watch-history.json` from [takeout.google.com](https://takeout.google.com/) (takes ~2 minutes, stays 100% local on your machine).
- For live **Gmail or Google Drive** access, connect the Google Workspace plugins/MCP in Antigravity with read-only permissions where possible, and never allow unattended email sending.

</details>

---

## Have a weird, genuinely useful workflow?

If you've built something in Antigravity that made you want to text a screenshot to a friend, open a PR. Put a small synthetic sample in `examples/<slug>/` and follow the short 6-section format in [CONTRIBUTING.md](CONTRIBUTING.md).
