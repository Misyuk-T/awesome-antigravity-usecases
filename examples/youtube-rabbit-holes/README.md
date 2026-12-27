# YouTube rabbit holes sample

`watch-history.json` contains 75 fictional YouTube activity events from 2026. The titles, channels, and URL IDs are made up. The file follows the Google Takeout format and uses UTC timestamps. [Google’s Takeout schema](https://github.com/google/takeout/blob/main/README.md)

| Month | Topic | Opens |
| --- | --- | ---: |
| February | Dialing in espresso and swapping grinder burrs | 18 |
| May | Deep-sea submersibles and the Titanic wreck | 16 |
| August | Sourdough hydration and starters | 18 |
| November | Mechanical keyboard switches and lubing | 15 |

The remaining 8 entries are music and news. Three land inside spike months (February, May, and August), so counting every row in those months would overstate the topics.

## Export your own

1. Open [Google Takeout](https://takeout.google.com/). Choose **Deselect all**, then select **YouTube and YouTube Music**.
2. Under **All YouTube data included**, keep **history**. Under **Multiple formats**, change **History** to **JSON**.
3. Choose **Next step → Create export**. Download and unzip the archive when it’s ready. Look for `Takeout/YouTube and YouTube Music/history/watch-history.json`.

## Ready-to-copy prompt

Open [`PROMPT.md`](PROMPT.md), copy the block, and paste it directly into Antigravity.
