# Orrelwick House (Boutique Hotel Website)

A fictional boutique hotel website for **Orrelwick House**, a twelve-room hotel in a restored 1870s chandlery on the harbour of the fictional town of Saltwick, built with [Raytha](https://raytha.com), an open-source, self-hosted .NET CMS. It is the rebuild kit for the [boutique hotel website use case](https://raytha.com/use-cases/orrelwick-house-boutique-hotel-website).

This is the kind of website for a boutique hotel that a web agency or freelancer builds and manages for an independent hotel, inn or small hotel group, or that a hotel runs with its own marketing team.

## What this example demonstrates

- **9 structured content types:** `rooms`, `rates` (seasonal rate card), `experiences` (Harbour Calendar), `places` (neighbourhood guide), `gatherings`, `journal`, `offers` (Lamplighter Circle), `trade` (trade rate sheets), and `housekeeping` (staff board).
- **House cutaway home page:** an SVG cross-section of the harbour house with each named room drawn on its floor and linked to its room page, plus a sitewide strip with today's date and illustrative tide and daylight times computed on the server.
- **Rooms as brass key fobs**, and room pages with a floor locator showing which floor the room is on.
- **Server-side GET filters:** `/rooms` by room type, view and party size; `/rates` by season; `/calendar` by kind; `/neighbourhood` and `/journal` by kind; the housekeeping board by status; and sitewide `/search`.
- **The Harbour Calendar:** a seven-day strip of recurring experiences with today highlighted.
- **Three server-gated member areas:**
  - **Lamplighter Circle** (`/circle`, group `circle_members`): member offers and letters, Circle rates by room type and season, and Circle events.
  - **Trade Partners** (`/trade`, group `trade_partners`): seasonal trade rate sheets with commission, allotments and release periods, gathering capacities, and familiarisation tours.
  - **Housekeeping Board** (`/staff`, group `house_staff`): status counts and every guest room with housekeeping status, occupancy, attendant and notes.
- Experiences marked for Circle members or trade partners are hidden from the public calendar and search unless the visitor is in the right group.
- No booking, sign-up or payment forms: create users in the Raytha admin and assign them to `circle_members`, `trade_partners` or `house_staff`. Demo passwords are not stored in this repository. All names, places, rooms, rates and offers are fictional.

## Rebuild on a fresh Raytha instance

```bash
RAYTHA_URL=http://localhost:5200 bash build.sh  # with RAYTHA_API_KEY set in your environment
```

## Screenshots and walkthrough

[screenshots/](screenshots/README.md) lists the published screenshots. `shots.json` and `walkthrough.json` are the shot lists used to capture them (see [../scripts/make-walkthrough.md](../scripts/make-walkthrough.md)); signed-in shots read the demo login from `SITE_USER_EMAIL` and `SITE_USER_PASSWORD`.
