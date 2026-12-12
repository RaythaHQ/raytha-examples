# Hallowfirth Capital: a hedge fund website with an investor portal and a data room

The website for Hallowfirth Capital (fictional), a long/short equity hedge fund in Chicago that researches North American industrial companies on the ground, built on Raytha as a self-hosted CMS for a hedge fund. The public site shows the work rather than the numbers: the home page draws every site visit on a map of North America from each visit's latitude and longitude, with routes from the office and visits, miles, hours and sectors for the last twelve months counted from the rows. The field ledger lists every trip by month with tallies by sector and kind; notes, the approach (risk limits drawn as bands), the firm and the team (tenure bars from join years) fill out the public pages. Investors sign in to a portal with the month's figures, their own capital account and quarterly statements that check their own arithmetic, a calendar of monthly returns compounded into each year and since inception, long/short/net exposure bars, dealing deadlines that count down, letters and documents. Allocators sign in to a data room with the due diligence questionnaire by section, answers flagged when they have not been reviewed in a year. No registration, application or payment forms.

- **Brief:** [brief.md](brief.md)
- **Build time:** under an hour
- **Write-up:** [raytha.com/use-cases/hallowfirth-capital-hedge-fund-website](https://raytha.com/use-cases/hallowfirth-capital-hedge-fund-website)
- **Walkthrough:** [MP4](https://raytha.com/raytha/media-items/objectkey/eCj7Losk2kKts0H_r0tpWw_hallowfirth_capital_hedge_fund_website_walkthrough.mp4)

![Hallowfirth Capital home](https://raytha.com/raytha/media-items/objectkey/j9KcQOzgi0m0ffWVuYTsGg_hallowfirth_01_home.webp)

## Rebuild

```bash
RAYTHA_URL=https://your-site.example RAYTHA_API_KEY=... bash build.sh
```

9 content types (visits, notes, people, roles, returns, documents, notices, dealing, ddq), 2 user groups (`investors`, `diligence`), site pages (home, approach, firm, investors, important-information, search), menus. Server-rendered Liquid only. `build.sh` runs `../scripts/build-example.sh`, then tidies routes made from titles with punctuation.

## How the pages work

- **The road map.** The North America outline, lakes and graticule are fixed SVG paths in the base templates. Each `visits` row stores `lat` and `lon`; the template places the dot at `x = (lon + 126) × 10`, `y = (51 − lat) × 13`, draws a curved route from the office for visits in the last twelve months, rings the latest visit and labels the most recent places.
- **Twelve-month counts.** Visit dates are compared with today's date in the site's time zone (`organization_time`); visits, `miles`, `hours` and distinct `sector` values in the last 365 days are added up when the page is served.
- **Monthly returns.** One `returns` row per month with `net_bps` (net return in basis points), `long_pct`, `short_pct` and `names`. Templates compound the rows with integer arithmetic into year to date, last twelve months, since inception, the value of $1,000, the share of positive months, best and worst months and the largest drawdown, and shade a year × month calendar. Exposure bars draw the last 24 or 36 rows.
- **Dealing calendar.** `dealing` rows hold a date and `notice_days`; the notice deadline is the date minus the notice period, with countdowns and closed windows worked out in the template (noon-anchored so daylight saving does not shift the day).
- **People.** Tenure bars come from `career_start` and `joined`.
- **Data room.** `ddq` answers have a `section`, `owner` and `reviewed` date; answers older than 365 days are flagged "Due for review" and each section shows the share that is current.
- Numeric field values are captured into strings and converted with `plus: 0`.
- Search runs `get_content_items` with an OData `contains(...)` filter across visits, people, roles and public notes. Letters, documents, notices and the data room are not searched.

## Members-only areas

- User groups `investors` and `diligence` (admins see everything). Gating is server-side in Liquid with `CurrentUser.UserGroups`; the page title and meta description of a members-only item never show its name to visitors who cannot open it.
- **Investor portal** (`/investors`): notes with audience `investors` (quarterly letters, monthly commentary), documents with audience `investors` (tear sheets, audited financials, tax notices), returns and the dealing calendar.
- **Per-investor data.** `notices` rows carry an `investor` email. The portal and `/investors/notices` only render rows whose email matches `CurrentUser.EmailAddress`; a statement page renders a lock for anyone else. Statements show opening capital, subscriptions, redemptions, net gain and closing capital and check that the lines reconcile. The seed includes a second investor whose rows are never shown to the first. Admins without rows see the demo investor's account.
- **Data room** (`/data-room`): the questionnaire, plus documents with audience `diligence` (offering documents, policies, the adviser brochure). Returns and the dealing calendar are open to both groups.
- No sign-up form: create users in the admin and add them to a group; for investors use the same email as their notice rows. Demo passwords are not stored in this repository. All names, figures, addresses, phone numbers and emails are fictional, and nothing here is an offer of any security.

## Screenshots and walkthrough

[screenshots/](screenshots/README.md) lists the published screenshots. `shots.json` and `walkthrough.json` are the shot lists used to capture them (see [../scripts/make-walkthrough.md](../scripts/make-walkthrough.md)); signed-in shots read the demo login from `SITE_USER_EMAIL` and `SITE_USER_PASSWORD`. Twelve-month counts, countdowns and the greeting depend on the date and time the site is rendered.
