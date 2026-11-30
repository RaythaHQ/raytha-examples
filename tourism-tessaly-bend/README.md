# Visit Tessaly Bend: a tourism website for a convention and visitors bureau

The website for Visit Tessaly Bend (fictional), the convention and visitors bureau of the invented river city of Tessaly Bend, built on Raytha. It is laid out like a pocket guidebook: six neighborhoods each have a letter and a color, and a stack of thumb-index tabs down the edge of every page jumps to them. The home page opens on "right now in Tessaly Bend": a sky that follows the hour, how many places are open at this minute (from each place's weekly hours), events in the next seven days and the month's sunset. Things to do show price, time to allow and open-now status; itineraries are drawn as day rulers from 7 am to midnight; signature festivals sit on a twelve-month band; places to stay are compared in a ledger with walk times to the convention center. Accredited media sign in for embargoed releases, image sets and contacts, and listed businesses sign in to a partner portal with monthly visitor numbers, co-op deadlines and bulletins. No booking, registration, sign-up or payment forms. The kit suits a tourism board or visitor bureau that wants to own its site, or an agency building one for a destination client.

- **Brief:** [brief.md](brief.md)
- **Build time:** under an hour
- **Write-up:** [raytha.com/use-cases/visit-tessaly-bend](https://raytha.com/use-cases/visit-tessaly-bend)
- **Walkthrough:** [MP4](https://raytha.com/raytha/media-items/objectkey/V5cvGLoHck-HW8sx0y-cqA_visit_tessaly_bend_walkthrough.mp4)

![Visit Tessaly Bend home](https://raytha.com/raytha/media-items/objectkey/7WqKujhl0ESACwQKMZ23hg_tessaly_01_home.webp)

## Rebuild

```bash
RAYTHA_URL=https://your-site.example RAYTHA_API_KEY=... bash build.sh
```

9 content types (neighborhoods, places, events, itineraries, places to stay, guides, media items, partner bulletins, monthly visitor numbers), 2 user groups (`partners`, `media`), site pages (home, plan your trip, search), menus. Server-rendered Liquid only. `build.sh` runs `../scripts/build-example.sh`, then tidies routes made from titles with punctuation.

## How the pages work

- **Open now.** `places.hours` stores seven entries, Sunday first, separated by `|`: `HHMM-HHMM` or `closed`. Templates pick today's entry with `"now" | date: "%w"`, compare it with `"now" | date: "%H%M"` as a number, and check yesterday's entry too, so overnight hours such as `1900-0200` stay open after midnight.
- **The hero.** The hour picks one of five sky palettes (dawn, day, golden hour, dusk, night); the month picks the sunset from a small table in the template. The counts are loops over places and events.
- **Neighborhood tabs.** The base layout loads the neighborhoods, works out the current one (the neighborhood page itself, the `neighborhood` field of a place, event or stay, or `?n=`), and writes its `hex` and `tint` into the `--acc` and `--tint` CSS variables. The home mosaic sizes each tile with `flex-grow` set to its number of places.
- **Day rulers.** `itineraries.stops` stores `day~HH:MM~minutes~place~how to get to the next one` entries separated by `|`. Block `left` and `width` are the start time and minutes as a share of the 17 hours from 7 am to midnight; block colors come from the place's neighborhood.
- **The festival band.** Signature events are placed by the offset of their start date from the first of the current month in Unix seconds (`date: "%s"`), with a minimum width for one-day festivals and today marked.
- **Where to stay.** Room totals, rooms within a 10-minute walk and meeting space are summed in Liquid; walk times become bar widths.
- Numeric field values are captured into strings and converted with `plus: 0`, and date fields are captured before `date` formatting, so comparisons and math work on plain values.
- Search runs `get_content_items` with an OData `contains(...)` filter across places, events, itineraries, stays, guides and neighborhoods.

## Members-only areas

- User groups `partners` and `media` (admins see everything). Gating is server-side in Liquid with `CurrentUser.UserGroups`.
- Media items, partner bulletins, visitor numbers and some events have an `audience` field (public, partners, media). Detail templates render the content or a lock panel; the HTML meta description falls back to a generic line for gated pages.
- `/media`: public releases, story ideas and the fact sheet for everyone; embargoed releases (with an embargo stamp), image sets and contacts for `media`; for anyone else only a count of what is held back.
- `/partners`: the latest month's visitors, occupancy, average daily rate and hotel tax, a 12-month chart, deadlines counted down in days (sorted by deadline) and bulletins. `/partners/numbers`: the full table with twelve-month totals.
- No sign-up form: create users in the admin and add them to a group. Demo passwords are not stored in this repository. All names, phone numbers, figures and emails are fictional.

## Screenshots and walkthrough

[screenshots/](screenshots/README.md) lists the published screenshots. `shots.json` and `walkthrough.json` are the shot lists used to capture them (see [../scripts/make-walkthrough.md](../scripts/make-walkthrough.md)); signed-in shots read the demo login from `SITE_USER_EMAIL` and `SITE_USER_PASSWORD`. Open-now counts depend on the time the site is rendered.
