# Pennacombe Ventures: a venture capital firm website with an LP portal

The website for Pennacombe Ventures (fictional), an early-stage venture capital firm with four funds, built on Raytha. It is laid out like tree rings: the home page draws the four funds as concentric rings, Fund I at the center and Fund IV outside, split into six sector slices, and every portfolio company is a dot on its fund's ring, placed on the server by fund, sector and order and colored by status. The portfolio filters by sector, fund and status; each company page draws its rounds as a ladder with Pennacombe's first check marked; fund history sits on one timeline; investment memos render as typed memos; and a 21-day ruler shows the path from first meeting to wire. Limited partners sign in to an LP portal with their own capital account (TVPI, DPI and a J-curve chart), notices counted down to their due dates and quarterly letters. Portfolio founders sign in to a founder library. No subscription, registration, sign-up or payment forms. The kit suits a venture capital or private investment firm that wants to own its site and its LP portal, or an agency building one for a fund.

- **Brief:** [brief.md](brief.md)
- **Build time:** under an hour
- **Write-up:** [raytha.com/use-cases/pennacombe-ventures](https://raytha.com/use-cases/pennacombe-ventures)
- **Walkthrough:** [MP4](https://raytha.com/raytha/media-items/objectkey/otoveuvEq060lUfLOmTaWA_pennacombe_ventures_walkthrough.mp4)

![Pennacombe Ventures home](https://raytha.com/raytha/media-items/objectkey/aR2CdPnBXk2ZDGVqDvE8Ow_pennacombe_01_home.webp)

## Rebuild

```bash
RAYTHA_URL=https://your-site.example RAYTHA_API_KEY=... bash build.sh
```

8 content types (portfolio companies, team, funds, memos, quarterly letters, capital account rows, LP notices, founder resources), 2 user groups (`lps`, `founders`), site pages (home, how we invest, search), menus. Server-rendered Liquid only. `build.sh` runs `../scripts/build-example.sh`, then tidies routes made from titles with punctuation.

## How the pages work

- **The rings.** Each sector owns a 60 degree slice. For every company the template counts the companies with the same fund and sector and its place among them (by `sort_order`), and spaces them evenly inside the slice; the ring radius comes from the fund. Each dot gets `--a` and `--r` CSS variables and a `rotate(a) translateY(-r) rotate(-a)` transform inside a container sized with container query units. On a fund page the other funds' dots are faded.
- **Round ladders.** `companies.rounds` stores `YYYY-MM~round~amount in $M~lead~yes` entries separated by `|` (the last part says whether Pennacombe invested; acquisitions and listings use amount 0). Templates find the largest round, size each bar against it and mark the first round with a yes.
- **Fund timeline.** Investment periods and holding years are placed by year on a 2013 to 2030 axis, first checks as ticks colored by status, and today from the server clock.
- **Counts.** Companies led per partner, active boards, exits per fund and committed capital are loops over the content, so they follow edits.
- Numeric field values are captured into strings and converted with `plus: 0`, and ratios such as TVPI use integer math (`times: 100 | divided_by:`) and are formatted to two decimals.
- Search runs `get_content_items` with an OData `contains(...)` filter across companies, memos, team, funds and the founder library.

## Members-only areas

- User groups `lps` and `founders` (admins see everything). Gating is server-side in Liquid with `CurrentUser.UserGroups`.
- Memos, letters, notices, capital account rows and founder resources have an `audience` field (public, founders, lps). Detail templates render the content or a lock panel; the HTML meta description falls back to a generic line for gated pages.
- **Per-investor data.** `accounts` rows carry an `investor` email. The LP portal and statement only render rows whose email matches `CurrentUser.EmailAddress`; a row's own page shows a lock panel to any other signed-in LP. The seed includes a second investor whose rows are never shown to the demo LP. Admins without rows see the demo investor.
- `/lp`: latest quarter per fund (commitment, paid-in with a meter, distributions, NAV, TVPI, DPI), totals across funds, a J-curve SVG (net cash flow and net value by quarter, trough marked; `?f=` switches fund), notices counted down to their due date and quarterly letters. `/lp/accounts`: every quarter for every fund with a chart per fund.
- `/founders`: public guides for everyone, members-only playbooks, templates, perks and office hours as locked cards until a founder signs in.
- No sign-up form: create users in the admin and add them to a group, and for LPs use the same email as their `accounts` rows. Demo passwords are not stored in this repository. All names, figures, phone numbers and emails are fictional.

## Screenshots and walkthrough

[screenshots/](screenshots/README.md) lists the published screenshots. `shots.json` and `walkthrough.json` are the shot lists used to capture them (see [../scripts/make-walkthrough.md](../scripts/make-walkthrough.md)); signed-in shots read the demo login from `SITE_USER_EMAIL` and `SITE_USER_PASSWORD`. Countdowns and greetings depend on the time the site is rendered.
