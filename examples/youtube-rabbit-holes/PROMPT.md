# Copy-paste prompt (youtube-rabbit-holes)

Open this folder in Google Antigravity and paste the prompt below:

```text
Read ./examples/youtube-rabbit-holes/watch-history.json in this local workspace.
Group the entries by month using the timestamps (UTC for the sample). Within each month, use video titles and channel names to find bursts of related topics. Count the entries in each burst. Leave one-off music, news, and other unrelated opens out of the topic counts and report their total separately. Flag ambiguous entries if they could change a count.

Takeout logs what I opened, including autoplay, and gives no watch duration. Label counts “opens.” Give each rabbit hole a short, human caption grounded in the titles.

Write a warm editorial timeline to ./output/youtube-rabbit-holes.html. Show the month, topic, count, and a couple of titles for each spike. Use local files only, preserve the input, and keep the HTML fully offline with no external assets or network requests. Reconcile the timeline counts against the input and print a short tally.
```
