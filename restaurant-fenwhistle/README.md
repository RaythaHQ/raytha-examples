# Fenwhistle: a restaurant website with members-only areas for regulars and staff

The website for Fenwhistle (fictional), a wood-fire restaurant and bar in Walker's Point, Milwaukee, built on Raytha: the kind of site a web agency or freelancer builds for a restaurant client. The home page opens with an open-now sign worked out from the hours rows in the restaurant's own time zone and this week's dinner menu set as a printed card with allergen marks. The menu filters dishes on the server by allergen and diet and says how many are hidden; a market board shows what is in season this month and what is at its peak; a mile line places every farm by distance from the kitchen door and gives the share of tonight's produce grown within 100 miles; the wine list is a cellar wall with one dot per bottle left in each bin. Regulars sign in to see the bottles held under their own name, and staff sign in to see the line-up for the next service. No reservation, registration or payment forms: booking is by phone.

- **Brief:** [brief.md](brief.md)
- **Build time:** under an hour
- **Write-up:** [raytha.com/use-cases/fenwhistle-restaurant](https://raytha.com/use-cases/fenwhistle-restaurant)
- **Walkthrough:** [MP4](https://raytha.com/raytha/media-items/objectkey/w2mlQ1xHj0SHi69lmxwBBg_fenwhistle_restaurant_walkthrough.mp4)

![Fenwhistle home](https://raytha.com/raytha/media-items/objectkey/2ydEnanVNkiOHvx2t3vokw_fenwhistle_01_home.webp)

## Rebuild

```bash
RAYTHA_URL=https://your-site.example RAYTHA_API_KEY=... bash build.sh
```

9 content types (dishes, produce, farms, wines, team, hours, events, allocations, line-ups), 2 user groups (`regulars`, `staff`), site pages (home, private dining, search), menus. Server-rendered Liquid only. `build.sh` runs `../scripts/build-example.sh`, then tidies routes made from titles with punctuation.

## How the pages work

- **Open now.** One `hours` row per weekday with `dow`, `open`, `close` and `kitchen` stored as 24-hour numbers (1700, 2215). The current weekday and time come from `"now" | organization_time`, so the sign follows the restaurant's time zone: open, last orders soon, closed for the night, or the next opening ("opens tomorrow at 5 pm").
- **Menu card and filters.** `dishes` carry `course`, `menu`, `status`, `fire` (hearth, oven, raw), `allergens` and `diet` as `|`-separated lists. `/menu?avoid=gluten` or `?d=vegetarian` drops dishes on the server and states how many were hidden. Each dish page lists its ingredients from `produce`, each with its farm, miles and a twelve-month season strip, plus the wine pairing and the cook who wrote it.
- **Market board.** `produce.months` and `produce.peak` store month numbers; the board lights the current month and marks what is at its peak.
- **Mile line and food miles.** `farms.miles` places each farm on a line with a break after 120 miles. The share of tonight's produce from within 100 miles is counted across the dishes on the menu.
- **Cellar wall.** `wines.stock` draws one dot per bottle in the bin; low bins are flagged and empty bins shown. `/wine?c=` filters by color.
- **Events and private dining.** Suppers and classes with seats, price and host; booking is a phone number and an email link.
- Numeric field values are captured into strings and converted with `plus: 0`.
- Search runs `get_content_items` with an OData `contains(...)` filter across dishes, produce, farms, wines, team and public events. Members-only content is not searched.

## Members-only areas

- User groups `regulars` and `staff` (admins see everything). Gating is server-side in Liquid with `CurrentUser.UserGroups`.
- **Per-member data.** `allocations` rows carry a `member` email. `/regulars` only renders rows whose email matches `CurrentUser.EmailAddress`: bottles held, pickup-by dates with days left, and regulars-only suppers. The seed includes other members whose rows are never shown to the demo member. Admins without rows see the demo member's page.
- `/staff`: the line-up for the next service (covers, walk-ins, the 86 board, specials, allergy and table notes, the prep list by station, the glass to push), then every line-up below it.
- No sign-up form: create users in the admin and add them to a group, and for regulars use the same email as their allocation rows. Demo passwords are not stored in this repository. All names, figures, addresses, phone numbers and emails are fictional.

## Screenshots and walkthrough

[screenshots/](screenshots/README.md) lists the published screenshots. `shots.json` and `walkthrough.json` are the shot lists used to capture them (see [../scripts/make-walkthrough.md](../scripts/make-walkthrough.md)); signed-in shots read the demo login from `SITE_USER_EMAIL` and `SITE_USER_PASSWORD`. The open-now sign, the market month and the next line-up depend on the time the site is rendered.
