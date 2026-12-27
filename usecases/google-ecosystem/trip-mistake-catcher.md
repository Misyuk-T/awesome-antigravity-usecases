# Catch Lisbon trip mistakes before you pack

> Give Antigravity your Gmail bookings and Google Maps pins. Get a four-day itinerary you can open offline, with the little snags worth sorting out before you go.

## 1. Result

![Trip mistake catcher offline itinerary](../../assets/trip-mistake-catcher.png)

Three things to fix in the sample. The flight lands at **23:40**, after the guesthouse desk closes at **22:00**. The **Monday, May 18** tile museum ticket clashes with the Monday closure in its own notes. And the **08:39** train ticket says **Lisboa-Oriente**, while the packing note says **Santa Apolónia**.

*Sample preview rendered locally on macOS, December 27, 2026. The Antigravity CLI was blocked at startup.*

## 2. You need

- [Sample bookings](../../examples/trip-mistake-catcher/README.md) and [ten Lisbon pins](../../examples/trip-mistake-catcher/saved-places.csv).
- An Antigravity workspace and a browser to open the itinerary offline.

<details>
<summary>Use your own Gmail bookings and Google Maps list</summary>

1. In Gmail on a computer, open each confirmation and choose **More → Download message**. Copy the booking details to a local text file and remove names, booking codes, barcodes, and payment details. Keep the dates, local times, stations, and arrival rules. [Gmail Help](https://support.google.com/mail/answer/9261412?hl=en)
2. In [Google Takeout](https://takeout.google.com/), select **Saved** and create an export. Unzip it and grab the list for this trip. Add a `neighborhood` and `open_hours` column if needed. Leave any hours you haven't checked blank. [Google Maps Help](https://support.google.com/maps/answer/7280933?co=GENIE.Platform%3DDesktop&hl=en)

</details>

## 3. Prompt

```text
Read the files in examples/trip-mistake-catcher/bookings/ and the
saved-places.csv next to that folder. Work from these local files.

Before planning the days, compare flight arrival with check-in hours,
ticket dates with venue hours, and station names with my travel notes.
Check the actual weekdays and keep times in their stated local zones.
For each clash, quote the conflicting details, name the source files,
and give me one next step. Flag missing facts as “check before you go.”

Make output/lisbon-itinerary.html, a phone-friendly page with the snags
at the top and four easy days below, May 15–18. Treat the late arrival
and onward train as bookends. Group saved places by neighborhood and
keep closed stops off that day's plan. Give me a backup for a closed
venue. Use inline styles and no remote assets so it opens offline.
Leave the input files alone. Keep reservations and messages untouched.
```

## 4. Verify it

1. Find the **23:40** landing and **22:00** desk closure. The late check-in should still be marked unconfirmed.
2. Check that **May 18, 2026** is a Monday and the museum has fallen off that day’s route.
3. Open the page offline. The train note should still say **Lisboa-Oriente, 08:39**, and you should see four distinct days between arrival and departure.

## 5. Limits and safety

**Where it screwed up** · A calendar can show a booking in your home time zone, and a saved pin can show regular Monday hours on a public holiday. Keep the booking’s original local time visible and flag holiday hours for a manual check. The sample uses a fictional ticket and sample hours. Check the venue’s current status before visiting. [National Tile Museum visitor information](https://www.museusemonumentos.pt/en/museus-e-monumentos/museu-nacional-do-azulejo)

Use redacted copies in the workspace. The itinerary opens offline. To undo it, delete `output/lisbon-itinerary.html`.

## 6. Make it yours

- Make a rainy-day swap with one good indoor stop per neighborhood.
- Make a pocket version with just addresses, opening times, and the last train.
- Add a long-lunch rule and give each afternoon one thing you can happily skip.
