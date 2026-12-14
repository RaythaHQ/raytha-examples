# Tellwater Lamplighters: a professional sports team website with a season-ticket member hub and a press room

The website for the Tellwater Lamplighters (fictional), a professional ice hockey club in a Great Lakes harbor city, built on Raytha as a self-hosted CMS for a sports team. Editors enter each game and each goal once; every record, table, leaderboard and chart is worked out from those rows when the page is served. The home page shows the next game as a ticket stub with the days to go, the last result on a lamp board and a headline with the club's league position; a season strip shows all 36 games as one square each; the standings sort themselves by points and goal difference; every goal is plotted on a drawn rink; roster tiles, player pages, box scores and previews, an arena seating map and season-ticket plans fill out the public site. Season-ticket members sign in to a member hub with their own seats lit up on the arena map, games attended, guest passes and member windows that open by tenure. Accredited media sign in to a press room with game notes, the injury report and a stats pack. No registration, ticket purchase or payment forms.

- **Brief:** [brief.md](brief.md)
- **Build time:** under an hour
- **Write-up:** [raytha.com/use-cases/tellwater-lamplighters-sports-team-website](https://raytha.com/use-cases/tellwater-lamplighters-sports-team-website)
- **Walkthrough:** [MP4](https://raytha.com/raytha/media-items/objectkey/NTWshO4xlUG9t1b_Gh-4Ag_tellwater_lamplighters_sports_team_website_walkthrough.mp4)

![Tellwater Lamplighters home](https://raytha.com/raytha/media-items/objectkey/DYehrxrQ_0qgiCGBax9YQg_lamplighters_01_home.webp)

## Rebuild

```bash
RAYTHA_URL=https://your-site.example RAYTHA_API_KEY=... bash build.sh
```

9 content types (games, goals, players, clubs, news, accounts, windows, events, docs), 2 user groups (`members`, `press`), site pages (home, arena, season-tickets, members, press, search), menus. Server-rendered Liquid only. `build.sh` runs `../scripts/build-example.sh`, then tidies routes made from titles with punctuation.

## How the pages work

- **Season record.** One pass over the `games` rows (`date`, `ha`, `status`, `gf`, `ga`, `decided`) counts wins, regulation losses and overtime losses, home and road splits, goals for and against, the streak and the last five, and finds the last result and the next game by comparing each date with today in the site's time zone (`organization_time`).
- **Standings.** `clubs` rows hold the other clubs' records; the Lamplighters row is counted from the schedule. Each club becomes a zero-padded sort key (points, goal difference, games played); the template sorts the keys and prints the table in order, with a points bar and head-to-head card per opponent.
- **Player stats and leaders.** Each `goals` row names the `scorer` and up to two assists (`a1`, `a2`) with `strength` and `period`. Roster, player pages and leaderboards count those names; goalie records come from `goalie`, `sa` and `ga` on each game row.
- **The rink sheet.** Rink markings are fixed SVG in the templates. Each goal row stores `x` (feet from center ice) and `y` (feet from the middle); the template places the dot by arithmetic, Lamplighters goals at the right end, opponents' at the left, colored by strength.
- **Arena.** Average crowd and sellouts are counted from `attendance` on the game rows.
- **Countdowns.** The next game, home games left, member events and member windows are worked out from today's date, so wording changes from "opens in 28 days" to "open" to "closed".
- Numeric field values are captured into strings and converted with `plus: 0`.
- Search runs `get_content_items` with an OData `contains(...)` filter across players, clubs, games and public news and events. Member and press pages are not searched.

## Members-only areas

- User groups `members` and `press` (admins see everything). Gating is server-side in Liquid with `CurrentUser.UserGroups`; the page title and meta description of a members-only item never show its name to visitors who cannot open it.
- **Member hub** (`/members`): `accounts` rows carry a member `email`, `plan`, `section`, `row`, `seats`, `since` and `attended`. The hub and `/members/accounts` only render the row whose email matches `CurrentUser.EmailAddress`; an account page renders a lock for anyone else. The seed includes more than one member household so you can check that one member never sees another's seats. Admins without a row see the demo member's account.
- **Member windows** (`/members/dates`): `windows` rows have `opens`, `closes` and a `tier` (every member, five-year, ten-year members); the hub compares them with the member's tenure and today's date.
- **Press room** (`/press`): game notes, the injury report, the media guide and the credential policy (`docs` and `news` with audience `press`), plus a stats pack worked out from the rows. The member handbook opens only for members.
- No sign-up form: create users in the admin and add them to a group; for members use the same email as their account rows. Demo passwords are not stored in this repository. All names, clubs, players, figures, addresses, phone numbers and emails are fictional.

## Screenshots and walkthrough

[screenshots/](screenshots/README.md) lists the published screenshots. `shots.json` and `walkthrough.json` are the shot lists used to capture them (see [../scripts/make-walkthrough.md](../scripts/make-walkthrough.md)); signed-in shots read the demo login from `SITE_USER_EMAIL` and `SITE_USER_PASSWORD`. The next game, countdowns and the greeting depend on the date and time the site is rendered.
