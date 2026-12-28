# Zelmivaro Electric (Electrician Website)

A fictional electrician website for **Zelmivaro Electric**, built with [Raytha](https://raytha.com), an open-source, self-hosted .NET CMS. It is the rebuild kit for the [electrician website use case](https://raytha.com/use-cases/zelmivaro-electric-electrician-website).

This is the kind of website an agency or freelancer can build for a local electrical contractor that serves homeowners, property managers, and general contractors.

## What this example demonstrates

- **11 structured content types:** `services`, `symptoms`, `projects`, `appliances`, `neighborhoods`, `people`, `guides`, `properties`, `inspections`, `builds`, and `crew_notes`.
- **Scene-switching home page:** an illustrated neighborhood changes between afternoon, dusk, night, and storm backup using CSS-only switches.
- **Services and symptoms:** services filter by category, and common electrical symptoms are grouped by urgency with safe first steps.
- **Capacity planner:** `/planner` calculates an illustrative electrical demand on the server from GET parameters. Nothing is saved.
- **Private property portal:** `/portal` shows each property management company only its own buildings and inspection records, through `pm_linden` or `pm_harbor`.
- **Builder portal and crew room:** `/builders` is available to `builders`; `/crew` is available to `crew`, which can also view the other portals.
- Server-rendered Liquid templates gate private pages, and public search covers only public content.
- No registration, booking, or payment forms. Create users in the Raytha admin and assign them to the appropriate groups. Demo passwords are not stored in this repository.

## Rebuild on a fresh Raytha instance

```bash
RAYTHA_URL=http://localhost:5200 bash build.sh  # with RAYTHA_API_KEY set in your environment
```

## Illustrations

Zelmivaro Electric, Wexenby, and all people and projects on the site are fictional. The illustrations are original inline SVG drawings included in the templates.

## Screenshots and walkthrough

[screenshots/](screenshots/README.md) lists the published screenshots. `shots.json` and `walkthrough.json` are the shot lists used to capture them (see [../scripts/make-walkthrough.md](../scripts/make-walkthrough.md)); signed-in walkthrough scenes read the demo login from `SITE_USER_EMAIL` and `SITE_USER_PASSWORD`.
