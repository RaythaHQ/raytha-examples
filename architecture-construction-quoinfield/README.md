# Quoinfield Design-Build: an architecture and construction firm website with a client portal

The website for Quoinfield Design-Build (fictional), an architect-led design-build firm in Kansas City and Omaha, built on Raytha: the kind of site a web agency or freelancer builds for an architecture or construction client. The home page draws every project as a building on a skyline, oldest on the left: height from stories, width from floor area, and buildings under construction drawn as scaffolding filled to today's percent complete with a tower crane overhead. Active projects appear as job-site signs with a progress bar and day count; the safety record (days since the last lost-time incident, TRIR, hours, near misses) is calculated from monthly rows; project pages show materials, energy use against the code baseline and a phase schedule with a line for today. Trade partners get a bid room with due-date countdowns, and owners sign in to a client portal with their own weekly site reports, drawing register and owner decision log. No registration, sign-up or payment forms.

- **Brief:** [brief.md](brief.md)
- **Build time:** under an hour
- **Write-up:** [raytha.com/use-cases/quoinfield-design-build](https://raytha.com/use-cases/quoinfield-design-build)
- **Walkthrough:** [MP4](https://raytha.com/raytha/media-items/objectkey/RLgFeFX-gkSQp1ufi_H-JA_quoinfield_design_build_walkthrough.mp4)

![Quoinfield Design-Build home](https://raytha.com/raytha/media-items/objectkey/XDMPogacfESk8YdFuZzZdA_quoinfield_01_home.webp)

## Rebuild

```bash
RAYTHA_URL=https://your-site.example RAYTHA_API_KEY=... bash build.sh
```

8 content types (projects, team, journal, safety months, site reports, drawings, owner decisions, bid packages), 2 user groups (`clients`, `trades`), site pages (home, how we deliver, search), menus. Server-rendered Liquid only. `build.sh` runs `../scripts/build-example.sh`, then tidies routes made from titles with punctuation.

## How the pages work

- **The skyline.** Each project's height is `stories × 26px + 22px`; its width comes from `gsf` in six steps. Height, width, color (`tone`) and the built height go to CSS variables; the window grid is two repeating gradients scaled with `--k`. Status picks the drawing: solid (complete), scaffolding plus crane (on site), dashed outline (design or preconstruction).
- **Percent complete.** `start` and `finish` are converted with `date: "%s"` and compared with `"now" | date: "%s"`. The result fills the scaffolding, the site sign's progress bar and "day N of M".
- **Schedule.** `projects.phases` stores `name~YYYY-MM-DD~YYYY-MM-DD` entries separated by `|`. Bars are positioned in thousandths of the whole schedule; phases are colored done, in progress or ahead, with a today line.
- **Materials and energy.** `materials` stores `name~percent` entries; `eui` and `eui_code` give the energy bar and the percent saved.
- **Safety.** One `safety` row per month. Days since the last lost-time incident come from the latest `lti_date`; TRIR is recordables × 200,000 ÷ hours over the last twelve rows, in integer math.
- **Bid room.** Countdowns from `due`; addenda are stored as `number~date~what changed` entries.
- Numeric field values are captured into strings and converted with `plus: 0`; thousands separators are added in Liquid.
- Search runs `get_content_items` with an OData `contains(...)` filter across projects, journal, team and bid packages. Client content is not searched.

## Members-only areas

- User groups `clients` and `trades` (admins see everything). Gating is server-side in Liquid with `CurrentUser.UserGroups`.
- **Per-client data.** `reports`, `drawings` and `decisions` rows carry a `client` email. The portal pages only render rows whose email matches `CurrentUser.EmailAddress`; a row's own page tells any other signed-in client it belongs to another project. The seed includes a second client whose rows are never shown to the demo client. Admins without rows see the demo client's portal.
- `/portal`: percent complete week by week, the latest site report, the project's site sign and the decisions waiting on the owner. `/portal/drawings`: the drawing register with revisions and statuses; each sheet page is drawn as a title block. `/portal/decisions`: open decisions first with days left or days late, each option's cost against the contract and schedule effect, the recommended option marked, then decided items.
- `/bids`: every package and countdown is public; scopes, estimate ranges, addenda and trade partner documents need the `trades` group.
- No sign-up form: create users in the admin and add them to a group, and for clients use the same email as their portal rows. Demo passwords are not stored in this repository. All names, figures, addresses and emails are fictional.

## Screenshots and walkthrough

[screenshots/](screenshots/README.md) lists the published screenshots. `shots.json` and `walkthrough.json` are the shot lists used to capture them (see [../scripts/make-walkthrough.md](../scripts/make-walkthrough.md)); signed-in shots read the demo login from `SITE_USER_EMAIL` and `SITE_USER_PASSWORD`. Percent complete, countdowns and greetings depend on the time the site is rendered.
