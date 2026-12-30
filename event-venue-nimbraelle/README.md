# Nimbraelle (Event Venue Website)

A fictional event venue website for **Nimbraelle**, built with [Raytha](https://raytha.com), an open-source, self-hosted .NET CMS. It is the rebuild kit for the [event venue website use case](https://raytha.com/use-cases/nimbraelle-event-venue-website).

This is the kind of website an agency or freelancer can build for a wedding venue, conference hall, or multi-room events business.

## What this example demonstrates

- **10 structured content types:** `spaces`, `occasions`, `gatherings`, `directory`, `dates`, `guides`, `hosts`, `client_plans`, `decisions`, and `loadins`.
- **Look-up design:** each space is illustrated as a view straight up at its ceiling or courtyard sky.
- **Occasions:** the home page shows a suggested space and sample schedule for the selected occasion (`/?occasion=wedding`).
- **Seating studio:** `/seating` draws an illustrative arrangement and shows which spaces fit the chosen guest count and layout. Nothing is saved.
- **Availability:** `/dates` lists published evening dates, filtered by month and space.
- **Past gatherings and partners:** both directories can be filtered.
- **Private client portal:** `/portal` shows each client only its own event plans and decisions, through `client_aster` or `client_juniper`.
- **Private vendor portal:** `/vendors` is available to `approved_vendors` and lists load-in times and setup instructions.
- Server-rendered Liquid templates gate private pages, and public search covers only public content.
- No registration, booking, or payment forms. Create users in the Raytha admin and assign them to the appropriate groups. Demo passwords are not stored in this repository.

## Rebuild on a fresh Raytha instance

```bash
RAYTHA_URL=http://localhost:5200 bash build.sh  # with RAYTHA_API_KEY set in your environment
```

## Illustrations

Nimbraelle, Quessavine, and all people, partners, and events on the site are fictional. The illustrations are original inline SVG drawings included in the templates.

## Screenshots and walkthrough

[screenshots/](screenshots/README.md) lists the published screenshots. `shots.json` and `walkthrough.json` are the shot lists used to capture them (see [../scripts/make-walkthrough.md](../scripts/make-walkthrough.md)); signed-in walkthrough scenes read the demo login from `SITE_USER_EMAIL` and `SITE_USER_PASSWORD`.
