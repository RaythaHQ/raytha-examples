# Ione Vennamer (Photographer Portfolio Website)

A fictional photographer portfolio website for **Ione Vennamer**, built with [Raytha](https://raytha.com), an open-source, self-hosted .NET CMS. It is the rebuild kit for the [photographer portfolio website use case](https://raytha.com/use-cases/ione-vennamer-photographer-portfolio-website).

This is the kind of website an agency or freelancer can build for a photographer client who wants a public portfolio and private galleries for client proofs.

## What this example demonstrates

- **8 structured content types:** `series`, `photographs`, `commissions`, `exhibitions`, `notes`, `galleries`, `proofs`, and `production`.
- **Folding-book home page:** six photographic series arranged as the panels of an accordion-fold photobook, followed by an index for browsing by the quality of light.
- **Contact sheet:** `/photographs` filters on the server by series and light. Each photograph has a single-frame view and a filmstrip of its series.
- **Private client proofing:** `/proofing` shows each client only the galleries assigned to their group, `client_marlow` or `client_tidewell`. Proofs are watermarked and carry review marks.
- **Studio board:** `/studio` is available to `studio_team`, which can also view both client galleries.
- Server-rendered Liquid templates gate private pages, and public search covers only public content.
- No registration, booking, or payment forms. Create users in the Raytha admin and assign them to the appropriate groups. Demo passwords are not stored in this repository.

## Rebuild on a fresh Raytha instance

```bash
RAYTHA_URL=http://localhost:5200 bash build.sh  # with RAYTHA_API_KEY set in your environment
```

## Images

Ione Vennamer and the studio, clients, and exhibitions are fictional. The demonstration photographs were made by other photographers and retrieved through Lorem Picsum from Unsplash. See [seed/image-credits.json](seed/image-credits.json) and the site's `/credits` page. Replace these sample images with the client's own photographs for a real portfolio.

## Screenshots and walkthrough

[screenshots/](screenshots/README.md) lists the published screenshots. `shots.json` and `walkthrough.json` are the shot lists used to capture them (see [../scripts/make-walkthrough.md](../scripts/make-walkthrough.md)); signed-in walkthrough scenes read the demo login from `SITE_USER_EMAIL` and `SITE_USER_PASSWORD`.
