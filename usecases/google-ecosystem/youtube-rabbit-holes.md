# Map your YouTube rabbit holes from Google Takeout

> Feed Antigravity your Google Takeout watch history and get a visual timeline of every weird obsession you fell into this year.

## 1. Result

![YouTube rabbit holes timeline](../../assets/youtube-rabbit-holes.png)

February was espresso and grinder burrs (**18 opens**). May went down to the Titanic wreck (**16**). August was sourdough hydration and starters (**18**), and November was all switches and keyboard lube (**15**). A local Python check found **67 opens across the four spikes** and **8 stray music and news opens**.

*Sample preview rendered locally on macOS, December 27, 2026. The Antigravity CLI was blocked at startup.*

## 2. You need

- The [sample watch-history.json](../../examples/youtube-rabbit-holes/watch-history.json) or your own Takeout file.
- A local workspace and a browser to open the finished HTML.

<details>
<summary>Get your own Takeout JSON in three steps</summary>

1. Open [Google Takeout](https://takeout.google.com/), deselect everything, then select **YouTube and YouTube Music**.
2. In **All YouTube data included**, keep **history**. In **Multiple formats**, set **History** to **JSON**.
3. Choose **Next step → Create export**. When it’s ready, download and unzip it. Open `YouTube and YouTube Music/history/watch-history.json` inside `Takeout`.

</details>

## 3. Prompt

```text
Read ./examples/youtube-rabbit-holes/watch-history.json in this local workspace.
Group the entries by month using the timestamps (UTC for the sample). Within each month, use video titles and channel names to find bursts of related topics. Count the entries in each burst. Leave one-off music, news, and other unrelated opens out of the topic counts and report their total separately. Flag ambiguous entries if they could change a count.

Takeout logs what I opened, including autoplay, and gives no watch duration. Label counts “opens.” Give each rabbit hole a short, human caption grounded in the titles.

Write a warm editorial timeline to ./output/youtube-rabbit-holes.html. Show the month, topic, count, and a couple of titles for each spike. Use local files only, preserve the input, and keep the HTML fully offline with no external assets or network requests. Reconcile the timeline counts against the input and print a short tally.
```

## 4. Verify it

1. February shows **18** espresso and grinder opens, and May shows **16** deep-sea and Titanic opens.
2. August shows **18** sourdough opens, and November shows **15** keyboard switch opens.
3. The four spikes add up to **67**. The **8** other opens stay out of the topic counts, including the music entries in February, May, and August. Open the timeline offline to check it still renders.

## 5. Limits and safety

**What to watch for** | Counting every February row would give 19 instead of 18 because a live music set sits in that month. A real export has another wrinkle: Takeout includes no watch duration, so autoplayed Shorts and accidental clicks can inflate a topic even when the titles fit. Review suspicious entries and filter the ones you recognize.

Keep personal history 100% local after export. Use a local-only runtime for the analysis and open the generated HTML offline. Use the fictional sample with a cloud-backed agent. To undo, delete the generated HTML.

## 6. Make it yours

- Find the channels you binged and then ghosted.
- Compare weekday rabbit holes with 2 a.m. dives in your own time zone.
- Export a shareable “Year in Rabbit Holes” poster with just the topics and counts.
