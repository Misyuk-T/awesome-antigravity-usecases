# Awesome Antigravity Use Cases

Real, personal, non-boring things you can hand to Google Antigravity and let it build or research while you step away. Every recipe includes a self-contained sample folder, a standalone copy-paste prompt, and clear verification rules.

Note on samples: 6 of the 7 sample folders use synthetic fixtures. Grandma's Handwritten Cookbook uses a real vintage card scan by SJGW on [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Pound_cake_recipe_card_-_Handwritten_2024-05-21_103943_page_1.jpg), licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/) (not covered by this repo's MIT license).

## All recipes at a glance

| Recipe | Input -> Output | Try it |
| --- | --- | --- |
| [Car Size and Garage Fit Comparator](usecases/personal-life/car-size-comparator.md) | Exterior dimensions of 2 to 3 cars + tape-measured garage -> scaled SVG silhouette overlay and door-clearance verdict | [Sample](examples/car-size-comparator/) / [Prompt](examples/car-size-comparator/PROMPT.md) |
| [Autonomous Family Tree Researcher](usecases/google-ecosystem/autonomous-family-tree-researcher.md) | Handwritten parish scans, letters, and public archives -> clickable offline family tree with source citations and conflict badges | [Sample](examples/autonomous-family-tree-researcher/) / [Prompt](examples/autonomous-family-tree-researcher/PROMPT.md) |
| [Personal Driving Exam Trainer](usecases/personal-life/driving-exam-trainer.md) | Public government driving-test questions -> offline HTML quiz app with mistake tracking and spaced repetition | [Sample](examples/driving-exam-trainer/) / [Prompt](examples/driving-exam-trainer/PROMPT.md) |
| [Google Takeout Life Wrapped](usecases/google-ecosystem/google-takeout-life-wrapped.md) | Location Timeline, YouTube Music, Watch History, Photos EXIF, and Search -> one offline Spotify-Wrapped style year in review | [Sample](examples/google-takeout-life-wrapped/) / [Prompt](examples/google-takeout-life-wrapped/PROMPT.md) |
| [Trip Mistake Catcher](usecases/google-ecosystem/trip-mistake-catcher.md) | Flight, hotel, museum, train emails + saved Maps pins -> catches booking clashes before departure and builds a phone-friendly plan | [Sample](examples/trip-mistake-catcher/) / [Prompt](examples/trip-mistake-catcher/PROMPT.md) |
| [Grandma's Handwritten Cookbook](usecases/personal-life/grandmas-cookbook.md) | Photographed vintage recipe cards -> print-ready side-by-side book with verbatim wording and explicit [faded, check original] flags | [Sample](examples/grandmas-cookbook/) / [Prompt](examples/grandmas-cookbook/PROMPT.md) |
| [Forgotten Money and Unkept Promises](usecases/google-ecosystem/forgotten-money-and-promises.md) | Inbox and Sent emails -> finds expiring credits, stalled refunds, and unfulfilled promises, then writes local draft follow-ups only | [Sample](examples/forgotten-money-and-promises/) / [Prompt](examples/forgotten-money-and-promises/PROMPT.md) |

## Showcase

### [Car Size and Garage Fit Comparator](usecases/personal-life/car-size-comparator.md)

Before buying a car, give Antigravity 2 or 3 candidate models and your tape-measured garage or parking spot dimensions. It draws a true-to-scale SVG side-profile overlay aligned at the front bumper and ground line, then calculates exact mirror clearance through the door frame and how many millimeters you actually have left to open the driver's door inside.

![Car Size and Garage Fit Comparator preview](assets/car-size-comparator.png)

*Real production example built with the same scaled silhouette architecture (Avtopys / AboutCar comparator, VW Golf 7 vs Toyota RAV4 XA50).*

Try it: [Open sample](examples/car-size-comparator/) | [Copy prompt](examples/car-size-comparator/PROMPT.md)

### [Autonomous Family Tree Researcher](usecases/google-ecosystem/autonomous-family-tree-researcher.md)

Let Antigravity work in the background while you go for a walk. It reads messy local family letters, photo captions, and hard-to-read cursive parish register scans, and when you point it at public open-source genealogy archives (such as digitized church books or regional registers), it extracts names, dates, and family links into one clickable offline HTML tree.

![Interactive family tree demo](assets/family-tree-demo.gif)

Try it: [Open sample](examples/autonomous-family-tree-researcher/) | [Copy prompt](examples/autonomous-family-tree-researcher/PROMPT.md)

### [Personal Driving Exam Trainer](usecases/personal-life/driving-exam-trainer.md)

Ask Antigravity to take the official public driving-theory question bank for your country or state (DMV, DVSA, or local service center open questions) and build you a clean, zero-ad offline HTML trainer. It quizzes you by topic, explains every wrong answer with the official rule reference, and automatically queues missed questions for spaced-repetition drilling.

![Personal Driving Exam Trainer preview](assets/driving-exam-trainer.png)

*Real production example built with the same architecture (PDR Trener, Ukrainian road-rules edition).*

Try it: [Open sample](examples/driving-exam-trainer/) | [Copy prompt](examples/driving-exam-trainer/PROMPT.md)

### [Google Takeout Life Wrapped](usecases/google-ecosystem/google-takeout-life-wrapped.md)

Turn your Google Takeout archive into a personal offline Year in Review. Instead of looking at one flat chart, Antigravity cross-references where you actually walked and traveled (Location Timeline), what you listened to late at night (YouTube Music), which rabbit holes took over each season (YouTube Watch History), where you took the most photos (Photos EXIF), and how your Search curiosity shifted across the year.

![Google Takeout 2026 Life Wrapped dashboard preview](assets/google-takeout-life-wrapped.png)

Try it: [Open sample](examples/google-takeout-life-wrapped/) | [Copy prompt](examples/google-takeout-life-wrapped/PROMPT.md)

### [Trip Mistake Catcher](usecases/google-ecosystem/trip-mistake-catcher.md)

Before you fly, Antigravity cross-checks every flight, hotel, museum ticket, train confirmation, and saved map list in one folder. It catches the subtle mistakes that ruin Day 1 (landing after hotel check-in closes, booking a museum on its closed weekday, or walking to the wrong train station) and builds a calm, offline, neighborhood-grouped itinerary.

![Lisbon Trip Check preview catching 3 clashes](assets/trip-mistake-catcher.png)

Try it: [Open sample](examples/trip-mistake-catcher/) | [Copy prompt](examples/trip-mistake-catcher/PROMPT.md)

### [Grandma's Handwritten Cookbook](usecases/personal-life/grandmas-cookbook.md)

Feed Antigravity a folder of photographed handwritten family recipe cards. It generates a print-ready HTML book with the original untouched card photo on the left page and a clean, verbatim typed transcription on the right page. Whenever a digit or word is faded or smudged, it refuses to hallucinate an amount and inserts a bright [faded, check original] marker for a family member to verify.

![Grandma's Cookbook side-by-side spread preview](assets/grandmas-cookbook-preview.png)

Try it: [Open sample](examples/grandmas-cookbook/) | [Copy prompt](examples/grandmas-cookbook/PROMPT.md)

### [Forgotten Money and Unkept Promises](usecases/google-ecosystem/forgotten-money-and-promises.md)

Scan a folder of Inbox and Sent emails for two quiet leaks: money sitting on the table (expiring airline vouchers, refunds promised more than 7 days ago with no confirmation) and commitments you made in Sent mail ('I will send this tomorrow') that never got a follow-up. It filters out promo newsletters and already-fulfilled promises, then writes short, polite draft replies in a local Markdown file.

Try it: [Open sample](examples/forgotten-money-and-promises/) | [Copy prompt](examples/forgotten-money-and-promises/PROMPT.md)

## How to run any recipe

1. Clone this repository.
2. Open the specific `examples/<recipe-name>` folder as your workspace in Google Antigravity.
3. Open `PROMPT.md` inside that folder, copy the prompt, and paste it into Antigravity.
4. Once you like the result, open your own folder and swap the Input line to your real files.

## Contributing

Have a creative Antigravity workflow with a real sample folder? Read [CONTRIBUTING.md](CONTRIBUTING.md) and open a pull request.

## License

MIT. See [LICENSE](LICENSE).
