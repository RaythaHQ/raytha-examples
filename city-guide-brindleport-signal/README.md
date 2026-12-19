# The Brindleport Signal — Local City Guide Website

[![The Brindleport Signal](https://raytha.com/raytha/media-items/objectkey/oUN85BJA00ytC-ftawq5gg_signal_01_home_hero.webp)](https://raytha.com/use-cases/brindleport-signal-local-city-guide-website)

An independent local city guide website built on [Raytha](https://raytha.com), an open-source, self-hosted .NET CMS.

- **Use case write-up & walkthrough video:** [raytha.com/use-cases/brindleport-signal-local-city-guide-website](https://raytha.com/use-cases/brindleport-signal-local-city-guide-website)
- **Walkthrough MP4:** [Watch walkthrough (36s)](https://raytha.com/raytha/media-items/objectkey/5SwdfwJMFU2tigKuCpSoxA_brindleport_signal_local_city_guide_website_walkthrough.mp4)

## What this example demonstrates

- **11 structured content types:** `neighborhoods`, `places`, `events`, `routes`, `route_stops`, `dispatches`, `writers`, `perks`, `insider_lists`, `pitches`, and `fact_checks`.
- **Live open-now hours:** Computed server-side in Liquid using `organization_time` against each venue's weekday, Saturday, and Sunday open/close hours, driving both the header open count and per-card badges.
- **Interactive SVG neighborhood map:** Renders Brindleport's six districts with live place counts pulled from the `places` directory.
- **Server-side GET filters:** Filter `/places` by neighborhood, category, price tier, keyword, and Open Now; filter `/events` by Today, This Weekend, and Next 14 Days; filter `/dispatches` by section; and search sitewide on `/search`.
- **Two server-gated member areas:**
  - **Local Insider** (`/insider`, group `insiders`): unlocks 8 partner off-menu perks, 4 curated cheat-sheet lists, subscriber briefings, and inline off-menu tips on every place detail page.
  - **Editors' Desk** (`/desk`, group `editors`): unlocks the editorial calendar pipeline (`/desk/pitches`), venue hours verification queue (`/desk/fact-checks`), and internal newsroom memos.
- No sign-up or payment forms: create users in the Raytha admin and assign them to `insiders` or `editors`. Demo passwords are not stored in this repository. All names, places, neighborhoods, events, and perks are fictional.

## Rebuild on a fresh Raytha instance

```bash
RAYTHA_URL=http://localhost:5200 bash build.sh  # with RAYTHA_API_KEY set in your environment
```

## Screenshots and walkthrough

[screenshots/](screenshots/README.md) lists the published screenshots. `shots.json` and `walkthrough.json` are the shot lists used to capture them (see [../scripts/make-walkthrough.md](../scripts/make-walkthrough.md)); signed-in shots read the demo login from `SITE_USER_EMAIL` and `SITE_USER_PASSWORD`.
