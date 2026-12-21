# Pellmarrow Plumbing & Drain (Plumbers Website)

A fictional plumbing company website for **Pellmarrow Plumbing & Drain**, a family-owned licensed plumbing company in the fictional Ostwick valley, built with [Raytha](https://raytha.com), an open-source, self-hosted .NET CMS. It is the rebuild kit for the [plumbers website use case](https://raytha.com/use-cases/pellmarrow-plumbing-drain-plumbers-website).

This is the kind of site a web agency or freelancer builds and manages for a local plumbing or home-services client, or that a regional trade contractor runs with its own web team.

## What this example demonstrates

- **10 structured content types:** `services`, `zones` (service areas / dispatch zones), `prices` (flat-rate price book), `jobs` (recent job logs), `technicians`, `guides` (seasonal guides & FAQ), `advisories` (live service advisories), `checklists` (Care Plan inspection checklists), `compliance` (property manager documents), and `tickets` (dispatch board).
- **House-riser home page:** an SVG cutaway of a house showing supply, drain and vent lines, with clickable dots that link to services and guides, plus a sitewide advisory bar that counts active service advisories.
- **Server-side GET filters:** `/services` by audience (residential, commercial, emergency) and trade; `/pricing` by keyword, customer type and category; `/jobs` by job type, zone and customer type; `/guides` by season and kind; `/advisories` by status; portal documents by status and type; the dispatch board by zone; and sitewide `/search`.
- **Three server-gated member areas:**
  - **Home Care Plan Member Hub** (`/care`, group `care_members`): seasonal inspection checklists by plan tier, member pricing, and member-only guides.
  - **Commercial & Property Manager Portal** (`/portal`, group `property_managers`): backflow test reports, grease interceptor logs, inspection reports and certificates ordered by next due date, with status counts.
  - **Field Dispatch Desk** (`/dispatch`, group `dispatch_crew`): tickets grouped by day with priority, status, zone and technician.
- Guides marked for members, managers or crew are hidden from the public guides list, guide pages and search unless the visitor is in the right group.
- No sign-up or payment forms: create users in the Raytha admin and assign them to `care_members`, `property_managers` or `dispatch_crew`. Demo passwords are not stored in this repository. All names, places, prices, jobs and customers are fictional.

## Rebuild on a fresh Raytha instance

```bash
RAYTHA_URL=http://localhost:5200 bash build.sh  # with RAYTHA_API_KEY set in your environment
```

## Screenshots and walkthrough

[screenshots/](screenshots/README.md) lists the published screenshots. `shots.json` and `walkthrough.json` are the shot lists used to capture them (see [../scripts/make-walkthrough.md](../scripts/make-walkthrough.md)); signed-in shots read the demo login from `SITE_USER_EMAIL` and `SITE_USER_PASSWORD`.
