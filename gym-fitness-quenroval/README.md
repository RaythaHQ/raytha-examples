# Quenroval (Gym and Fitness Studio Website)

A fictional gym and fitness studio website for **Quenroval**, built with [Raytha](https://raytha.com), an open-source, self-hosted .NET CMS. It is the rebuild kit for the [gym and fitness studio website use case](https://raytha.com/use-cases/quenroval-gym-fitness-studio-website).

This is the kind of website an agency or freelancer can build for a local gym, a boutique fitness studio, or a personal training business.

## What this example demonstrates

- **8 structured content types:** `classes`, `timetable`, `coaches`, `movements`, `memberships`, `programs`, `session_notes`, and `coach_briefs`.
- **Three-thread design:** strength, conditioning, and mobility are represented as three strands woven together.
- **Timetable:** `/timetable` lists recurring weekly classes, filtered by day, training type, and time of day.
- **Class finder:** `/find` matches classes to a visitor's goal, available time, experience, and preferred impact, and suggests a sample training week. Nothing is saved.
- **Movement library:** public technique cues with gentler options and progressions.
- **Informational membership options:** prices and included features, with no online checkout.
- **Private member portal:** `/portal` is available to `gym_members` and shows session details and training programs. `strength_squad` also gives access to the squad's programs.
- **Private coach room:** `/coaching` is available to `gym_coaches` and lists preparation notes and handovers.
- Server-rendered Liquid templates gate private pages, and public search covers only public content.
- No registration, booking, or payment forms. Create users in the Raytha admin and assign them to the appropriate groups. Demo passwords are not stored in this repository.

## Rebuild on a fresh Raytha instance

```bash
RAYTHA_URL=http://localhost:5200 bash build.sh  # with RAYTHA_API_KEY set in your environment
```

## Illustrations

Quenroval, Elmsarry, and all people and classes on the site are fictional. The illustrations are original inline SVG drawings included in the templates.

## Screenshots and walkthrough

[screenshots/](screenshots/README.md) lists the published screenshots. `shots.json` and `walkthrough.json` are the shot lists used to capture them (see [../scripts/make-walkthrough.md](../scripts/make-walkthrough.md)); signed-in walkthrough scenes read the demo login from `SITE_USER_EMAIL` and `SITE_USER_PASSWORD`.
