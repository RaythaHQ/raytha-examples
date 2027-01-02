# make-walkthrough.py: walkthrough videos for an example

`scripts/make-walkthrough.py` records a short, silent walkthrough video of a running site from a JSON shot list:
a title card, a few pages with smooth scrolling, real clicks and typing, captions, an optional phone view,
and a "Built with Raytha" end card. The output is an MP4 that X accepts as is, plus a poster frame.

- 1920x1080 (a 1440x810 desktop viewport at 4/3 device scale), 30 fps, H.264 High, yuv420p, `+faststart`, no audio
- Re-encoded at rising CRF until it fits the size budget (default 14.5 MB)
- `<slug>-walkthrough-poster.jpg` from the frame you mark with `"poster": true`

Frames are rendered one at a time: the script sets the scroll position, cursor and caption for each frame and then
grabs it, and page loads happen between frames behind a short crossfade. A slow machine or a slow page only makes
the render take longer. It never shows up as stutter or dead time in the video.

## Requirements

```bash
pip install playwright pillow && playwright install chromium   # uses /usr/bin/google-chrome instead if present
ffmpeg -encoders | grep libx264                                 # ffmpeg with libx264 on PATH
```

## Run it

```bash
# 1. Build the example into a local Raytha (see the example's README), then:
export BASE_URL=http://localhost:5001          # or pass --base
# 2. Only if a scene has "signin": true: a public site user in the members group, never an admin
export SITE_USER_EMAIL=member@example.com
export SITE_USER_PASSWORD='...'                # keep it in your shell or an untracked .env, never in the repo
# 3. Record
python3 scripts/make-walkthrough.py job-board-groundwork/walkthrough.json
# -> walkthrough-out/groundwork-job-board/groundwork-job-board-walkthrough.mp4 and ...-poster.jpg
```

Options: `--out DIR`, `--base URL`, `--fps 30`, `--max-mb 14.5`, `--keep-master` (also keeps the near-lossless
master). A render takes about 2 minutes for 30 seconds of video. Check the result quickly with a contact sheet:

```bash
ffmpeg -i walkthrough-out/<slug>/<slug>-walkthrough.mp4 -vf "fps=1,scale=480:-1,tile=4x8" -frames:v 1 sheet.jpg
```

**Do not commit the MP4.** `walkthrough-out/` and `*.mp4` are ignored. Upload the video and poster to the
raytha.com media library, set them on the use case (`walkthrough_video` and `walkthrough_poster` attachment
fields), and link the raytha.com copy from the example's README.

## Published walkthroughs

| Example | Shot list | Video (hosted on raytha.com, not in this repo) |
|---------|-----------|-------|
| Horizon Summit 2027 | [walkthrough.json](../conference-horizon-summit/walkthrough.json) | [use case page](https://raytha.com/use-cases/horizon-summit-2027#walkthrough) · [MP4, 32 s](https://raytha.com/raytha/media-items/objectkey/47Ij3hbgO0SBPUGwoXh-6w_horizon_summit_2027_walkthrough.mp4) |
| Groundwork | [walkthrough.json](../job-board-groundwork/walkthrough.json) | [use case page](https://raytha.com/use-cases/groundwork-job-board#walkthrough) · [MP4, 34 s](https://raytha.com/raytha/media-items/objectkey/iPe_Om6NCkubPr8z3fgViA_groundwork_job_board_walkthrough.mp4) |
| Orbitly help center | [walkthrough.json](../help-center-orbitly/walkthrough.json) | [use case page](https://raytha.com/use-cases/orbitly-help-center#walkthrough) · [MP4, 30 s](https://raytha.com/raytha/media-items/objectkey/e5CN46HnDkaUUrwTxrHCsQ_orbitly_help_center_walkthrough.mp4) |
| Atlas Learning | [walkthrough.json](../lms-portal-atlas/walkthrough.json) | [use case page](https://raytha.com/use-cases/atlas-learning-portal#walkthrough) · [MP4, 34 s](https://raytha.com/raytha/media-items/objectkey/lWLEOS8HTkGjXHxXdgeczw_atlas_learning_portal_walkthrough.mp4) |
| Brightwell Medical Supply | [walkthrough.json](../medical-supply-brightwell/walkthrough.json) | [use case page](https://raytha.com/use-cases/brightwell-medical-supply#walkthrough) · [MP4, 36 s](https://raytha.com/raytha/media-items/objectkey/9pdCqxo6rU2K_eFnS0krAw_brightwell_medical_supply_walkthrough.mp4) |
| Halftone Awards | [walkthrough.json](../awards-halftone/walkthrough.json) | [use case page](https://raytha.com/use-cases/halftone-awards#walkthrough) · [MP4, 35 s](https://raytha.com/raytha/media-items/objectkey/Ibglwxveok6Ukqruh0ssig_halftone_awards_walkthrough.mp4) |
| Commonground Association | [walkthrough.json](../association-commonground/walkthrough.json) | [use case page](https://raytha.com/use-cases/commonground-association#walkthrough) · [MP4, 39 s](https://raytha.com/raytha/media-items/objectkey/xPX-nCH0fkG6GoPxTFSprA_commonground_association_walkthrough.mp4) |
| Low Tide Festival | [walkthrough.json](../music-festival-lowtide/walkthrough.json) | [use case page](https://raytha.com/use-cases/lowtide-festival#walkthrough) · [MP4, 36 s](https://raytha.com/raytha/media-items/objectkey/7dyazsM6iUqbjDM165vTUw_lowtide_festival_walkthrough.mp4) |
| The Alder Foundation | [walkthrough.json](../foundation-alder/walkthrough.json) | [use case page](https://raytha.com/use-cases/alder-foundation#walkthrough) · [MP4, 36 s](https://raytha.com/raytha/media-items/objectkey/lkhhwl3oCUCKTjrwtUHLbA_alder_foundation_walkthrough.mp4) |
| The Harbor Ledger | [walkthrough.json](../news-harbor-ledger/walkthrough.json) | [use case page](https://raytha.com/use-cases/harbor-ledger#walkthrough) · [MP4, 36 s](https://raytha.com/raytha/media-items/objectkey/1_Sl05emvkSkn4xPU4Gy8g_harbor_ledger_walkthrough.mp4) |
| Maren & Ezra | [walkthrough.json](../wedding-maren-ezra/walkthrough.json) | [use case page](https://raytha.com/use-cases/maren-ezra-wedding#walkthrough) · [MP4, 36 s](https://raytha.com/raytha/media-items/objectkey/i_3WFE8xnE-bJVinoQkQSA_maren_ezra_wedding_walkthrough.mp4) |
| Lantern Ramblers | [walkthrough.json](../band-lantern-ramblers/walkthrough.json) | [use case page](https://raytha.com/use-cases/lantern-ramblers#walkthrough) · [MP4, 38 s](https://raytha.com/raytha/media-items/objectkey/wKhcWTQbC0OPJaPvBSbscw_lantern_ramblers_walkthrough.mp4) |
| Postmark Trips | [walkthrough.json](../travel-postmark/walkthrough.json) | [use case page](https://raytha.com/use-cases/postmark-trips#walkthrough) · [MP4, 40 s](https://raytha.com/raytha/media-items/objectkey/4hPyDoV7ekOOo_YWwd3Ekg_postmark_trips_walkthrough.mp4) |
| Meridian Hub | [walkthrough.json](../intranet-meridian-hub/walkthrough.json) | [use case page](https://raytha.com/use-cases/meridian-hub-intranet#walkthrough) · [MP4, 35 s](https://raytha.com/raytha/media-items/objectkey/u-mtvWpRi0yFKzFIb7eJiw_meridian_hub_walkthrough.mp4) |
| City of Juniper Falls | [walkthrough.json](../city-government-juniper-falls/walkthrough.json) | [use case page](https://raytha.com/use-cases/juniper-falls-city-government#walkthrough) · [MP4, 36 s](https://raytha.com/raytha/media-items/objectkey/da3ClwgR3UioVMR0WYZitA_juniper_falls_walkthrough.mp4) |
| Kestrel Valley Credit Union | [walkthrough.json](../credit-union-kestrel-valley/walkthrough.json) | [use case page](https://raytha.com/use-cases/kestrel-valley-credit-union#walkthrough) · [MP4, 37 s](https://raytha.com/raytha/media-items/objectkey/FDJGdH327UmgR7DKsRJCzg_kestrel_valley_walkthrough.mp4) |
| Harlow Creek Health System | [walkthrough.json](../health-system-harlow-creek/walkthrough.json) | [use case page](https://raytha.com/use-cases/harlow-creek-health-system#walkthrough) · [MP4, 36 s](https://raytha.com/raytha/media-items/objectkey/gTYZJX9CrkuvB6OMbkb7bw_harlow_creek_walkthrough.mp4) |
| Larkmoor College | [walkthrough.json](../college-larkmoor/walkthrough.json) | [use case page](https://raytha.com/use-cases/larkmoor-college#walkthrough) · [MP4, 36 s](https://raytha.com/raytha/media-items/objectkey/yIb_ZLmDpECs1zmTO4Y9Cw_larkmoor_college_walkthrough.mp4) |
| Halverline Studio | [walkthrough.json](../agency-halverline/walkthrough.json) | [use case page](https://raytha.com/use-cases/halverline-studio#walkthrough) · [MP4, 35 s](https://raytha.com/raytha/media-items/objectkey/b2S7qqlYiU2DbotjkCS1pw_halverline_studio_walkthrough.mp4) |
| June Calloway, Marfa | [walkthrough.json](../architect-calloway-marfa/walkthrough.json) | [use case page](https://raytha.com/use-cases/june-calloway-architect#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/YTOMhb8HTUO7WD6hH8Vi0Q_june_calloway_architect_walkthrough.mp4) |
| Carrow Bend Water | [walkthrough.json](../water-utility-carrow-bend/walkthrough.json) | [use case page](https://raytha.com/use-cases/carrow-bend-water#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/X5217q-SC0eGXwkWTGrF_w_carrow_bend_water_walkthrough.mp4) |
| Abacene | [walkthrough.json](../saas-abacene/walkthrough.json) | [use case page](https://raytha.com/use-cases/abacene-usage-metering#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/Mk4acj_-50yZS5GLe0vznQ_abacene_usage_metering_walkthrough.mp4) |
| Pennowick Insurance Agency | [walkthrough.json](../insurance-agency-pennowick/walkthrough.json) | [use case page](https://raytha.com/use-cases/pennowick-insurance-agency#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/QGtaDIP5i0eiMNG2gAf0lg_pennowick_insurance_agency_walkthrough.mp4) |
| Corrowen & Ivesmark LLP | [walkthrough.json](../law-firm-corrowen-ivesmark/walkthrough.json) | [use case page](https://raytha.com/use-cases/corrowen-ivesmark-law#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/78RqpRfQtU-H9ycfnlM-TA_corrowen_ivesmark_law_walkthrough.mp4) |
| Saskell Creek Public Schools | [walkthrough.json](../school-district-saskell-creek/walkthrough.json) | [use case page](https://raytha.com/use-cases/saskell-creek-public-schools#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/K1-6WN_RAkuBvf5Fc5JwiA_saskell_creek_public_schools_walkthrough.mp4) |
| Pellandry Fluid Controls | [walkthrough.json](../manufacturing-pellandry/walkthrough.json) | [use case page](https://raytha.com/use-cases/pellandry-fluid-controls#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/xD4Mi5tYGE6dHXMUldcT0g_pellandry_fluid_controls_walkthrough.mp4) |
| Ossingford Public Library | [walkthrough.json](../library-ossingford/walkthrough.json) | [use case page](https://raytha.com/use-cases/ossingford-public-library#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/TcUQC8kiUEWJQPSUE7qFaQ_ossingford_public_library_walkthrough.mp4) |
| Tellmarsh & Penhallow CPAs | [walkthrough.json](../accounting-tellmarsh-penhallow/walkthrough.json) | [use case page](https://raytha.com/use-cases/tellmarsh-penhallow-cpas#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/OWd-4Ba4nkiVpDylwrMHYg_tellmarsh_penhallow_cpas_walkthrough.mp4) |
| Helderwyn Museum of Making | [walkthrough.json](../museum-helderwyn/walkthrough.json) | [use case page](https://raytha.com/use-cases/helderwyn-museum-of-making#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/_KxUxyr7WkGZhC713Qfcpw_helderwyn_museum_of_making_walkthrough.mp4) |
| Kellisford Family Medicine | [walkthrough.json](../doctors-office-kellisford/walkthrough.json) | [use case page](https://raytha.com/use-cases/kellisford-family-medicine#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/sm0FC2M5aEqfQsUWnE39jg_kellisford_family_medicine_walkthrough.mp4) |
| Tarrenhurst School | [walkthrough.json](../private-school-tarrenhurst/walkthrough.json) | [use case page](https://raytha.com/use-cases/tarrenhurst-school#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/g8GVVfRgLEWaNWOzgNY-KA_tarrenhurst_school_walkthrough.mp4) |
| Hathermouth River Rescue | [walkthrough.json](../charity-hathermouth/walkthrough.json) | [use case page](https://raytha.com/use-cases/hathermouth-river-rescue#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/zczqaZAGNUq1Uk4mUrczIw_hathermouth_river_rescue_walkthrough.mp4) |
| Cadwallow Park | [walkthrough.json](../city-park-cadwallow/walkthrough.json) | [use case page](https://raytha.com/use-cases/cadwallow-park#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/iOFAtY0XQE63AEOMwptWjg_cadwallow_park_walkthrough.mp4) |
| Gablefen Realty | [walkthrough.json](../real-estate-gablefen/walkthrough.json) | [use case page](https://raytha.com/use-cases/gablefen-realty#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/YRBRJOWg8U-Mx02Uvmg29g_gablefen_realty_walkthrough.mp4) |
| Noor Halvorsen for County Commission | [walkthrough.json](../political-campaign-halvorsen/walkthrough.json) | [use case page](https://raytha.com/use-cases/halvorsen-for-wrenfield#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/xWLGSPq93UCeEqt7S5kOJg_halvorsen_for_wrenfield_walkthrough.mp4) |
| Halflight | [walkthrough.json](../podcast-magazine-halflight/walkthrough.json) | [use case page](https://raytha.com/use-cases/halflight-magazine#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/MafyEFgnzU6C-jWgmYdqfA_halflight_magazine_walkthrough.mp4) |
| Merriwold Dental | [walkthrough.json](../dental-office-merriwold/walkthrough.json) | [use case page](https://raytha.com/use-cases/merriwold-dental#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/an5zVTDQ7UGMPhaA648vuA_merriwold_dental_walkthrough.mp4) |
| Wyndleford Parish Church | [walkthrough.json](../church-wyndleford/walkthrough.json) | [use case page](https://raytha.com/use-cases/wyndleford-parish-church#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/NqYWLpm2eUWg2TJT1m61gA_wyndleford_parish_church_walkthrough.mp4) |
| Visit Tessaly Bend | [walkthrough.json](../tourism-tessaly-bend/walkthrough.json) | [use case page](https://raytha.com/use-cases/visit-tessaly-bend#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/V5cvGLoHck-HW8sx0y-cqA_visit_tessaly_bend_walkthrough.mp4) |
| Pennacombe Ventures | [walkthrough.json](../venture-capital-pennacombe/walkthrough.json) | [use case page](https://raytha.com/use-cases/pennacombe-ventures#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/otoveuvEq060lUfLOmTaWA_pennacombe_ventures_walkthrough.mp4) |
| Quoinfield Design-Build | [walkthrough.json](../architecture-construction-quoinfield/walkthrough.json) | [use case page](https://raytha.com/use-cases/quoinfield-design-build#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/RLgFeFX-gkSQp1ufi_H-JA_quoinfield_design_build_walkthrough.mp4) |
| Fenwhistle | [walkthrough.json](../restaurant-fenwhistle/walkthrough.json) | [use case page](https://raytha.com/use-cases/fenwhistle-restaurant#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/w2mlQ1xHj0SHi69lmxwBBg_fenwhistle_restaurant_walkthrough.mp4) |
| Thea Morrowcliffe | [walkthrough.json](../author-thea-morrowcliffe/walkthrough.json) | [use case page](https://raytha.com/use-cases/thea-morrowcliffe-author-website#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/Pw3HOAv9yUuffV3r64MseQ_thea_morrowcliffe_author_website_walkthrough.mp4) |
| Hallowfirth Capital | [walkthrough.json](../hedge-fund-hallowfirth/walkthrough.json) | [use case page](https://raytha.com/use-cases/hallowfirth-capital-hedge-fund-website#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/eCj7Losk2kKts0H_r0tpWw_hallowfirth_capital_hedge_fund_website_walkthrough.mp4) |
| Tellwater Lamplighters | [walkthrough.json](../sports-team-tellwater-lamplighters/walkthrough.json) | [use case page](https://raytha.com/use-cases/tellwater-lamplighters-sports-team-website#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/NTWshO4xlUG9t1b_Gh-4Ag_tellwater_lamplighters_sports_team_website_walkthrough.mp4) |
| Wrenmoor Animal Hospital | [walkthrough.json](../vet-clinic-wrenmoor/walkthrough.json) | [use case page](https://raytha.com/use-cases/wrenmoor-animal-hospital-veterinary-clinic-website#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/rGtJvVdBk0iTMQjjZsjV-w_wrenmoor_animal_hospital_veterinary_clinic_website_walkthrough.mp4) |
| The Brindleport Signal | [walkthrough.json](../city-guide-brindleport-signal/walkthrough.json) | [use case page](https://raytha.com/use-cases/brindleport-signal-local-city-guide-website#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/5SwdfwJMFU2tigKuCpSoxA_brindleport_signal_local_city_guide_website_walkthrough.mp4) |
| Pellmarrow Plumbing & Drain | [walkthrough.json](../plumbers-pellmarrow/walkthrough.json) | [use case page](https://raytha.com/use-cases/pellmarrow-plumbing-drain-plumbers-website#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/V-dq6-DaEUWyJB33hV5yMQ_pellmarrow_plumbing_drain_plumbers_website_walkthrough.mp4) |
| Orrelwick House | [walkthrough.json](../boutique-hotel-orrelwick/walkthrough.json) | [use case page](https://raytha.com/use-cases/orrelwick-house-boutique-hotel-website#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/AOU9jWUmy0ynXdB_aqm5vw_orrelwick_house_boutique_hotel_website_walkthrough.mp4) |
| Ione Vennamer | [walkthrough.json](../photographer-ione-vennamer/walkthrough.json) | [use case page](https://raytha.com/use-cases/ione-vennamer-photographer-portfolio-website#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/qkXCvW--6kWrk2X14lk9OQ_ione_vennamer_photographer_portfolio_website_walkthrough.mp4) |
| Zelmivaro Electric | [walkthrough.json](../electrician-zelmivaro/walkthrough.json) | [use case page](https://raytha.com/use-cases/zelmivaro-electric-electrician-website#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/qOgig1NEbkOR2FPLLkdxpA_zelmivaro_electric_electrician_website_walkthrough.mp4) |
| Nimbraelle | [walkthrough.json](../event-venue-nimbraelle/walkthrough.json) | [use case page](https://raytha.com/use-cases/nimbraelle-event-venue-website#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/gXcNgkDxY0CGmMqUI5svWw_nimbraelle_event_venue_website_walkthrough.mp4) |
| Quenroval | [walkthrough.json](../gym-fitness-quenroval/walkthrough.json) | [use case page](https://raytha.com/use-cases/quenroval-gym-fitness-studio-website#walkthrough) · [MP4](https://raytha.com/raytha/media-items/objectkey/b1x3EEGHske263g0oiIM-A_quenroval_gym_fitness_studio_website_walkthrough.mp4) |

## Shot list

See [conference-horizon-summit/walkthrough.json](../conference-horizon-summit/walkthrough.json) and
[job-board-groundwork/walkthrough.json](../job-board-groundwork/walkthrough.json).

```jsonc
{
  "slug": "groundwork-job-board",            // output file names
  "base": "http://localhost:5001",           // optional; BASE_URL or --base override it
  "colorScheme": "light",                    // prefers-color-scheme for the site
  "title": { "kicker": "Raytha use case · Week 2", "heading": "Groundwork",
             "subheading": "One line about the site.", "hold": 1.6 },   // or "title": false
  "end":   { "heading": "Built with Raytha", "subheading": "...",
             "url": "raytha.com/use-cases/groundwork-job-board", "hold": 2.6 },  // or "end": false
  "login": { "path": "/account/login", "emailEnv": "SITE_USER_EMAIL", "passwordEnv": "SITE_USER_PASSWORD" },
  "prepJs": "optional JS run after every page load (e.g. to dismiss a banner)",
  "css": "optional CSS injected into every page",
  "scenes": [
    { "url": "/", "caption": "Climate tech jobs, with the salary on every listing",
      "actions": [
        { "hold": 1.1, "poster": true },
        { "type": { "selector": ".hero-search input[name=q]", "text": "python", "cps": 10 }, "press": "Enter" },
        { "scroll": 420, "dur": 1.6 }
      ] },
    { "url": "/jobs", "startScroll": { "selector": "a.chip[href='/jobs?salary=130000']", "offset": 430 },
      "caption": "Filters by salary, skill and type",
      "actions": [ { "click": "a.chip[href='/jobs?salary=130000']", "dur": 0.9 }, { "hold": 0.5 } ] },
    { "url": "/hub", "signin": true, "caption": "Members-only hub", "actions": [ { "hold": 0.8 } ] },
    { "url": "/jobs", "phone": true, "phoneCaption": { "kicker": "Responsive", "text": "Search and apply from a phone" },
      "actions": [ { "hold": 0.5 }, { "scroll": 900, "dur": 1.9 } ] }
  ]
}
```

Scene keys: `url`, `caption` (a small pill at the bottom left), `startScroll` (where the scene opens), `signin`
(sign in off camera before loading the scene), `phone` (render a 390x844 mobile viewport inside a phone frame
next to `phoneCaption`; phone scenes take `hold` and `scroll` only), `fade` (crossfade seconds, default 0.5).

Actions, in order:

| action | does |
|--------|------|
| `{"hold": 1.2, "poster": true}` | stay still for 1.2 s; `poster` uses the middle frame as the poster |
| `{"scroll": 900}` / `{"scroll": "bottom"}` / `{"scroll": {"selector": "#faq", "offset": 90}}` | eased scroll; `dur` seconds (default 2) |
| `{"click": "css", "dur": 0.9}` | glide the cursor to the element, press, crossfade to the page it opens. Add `"navigates": false` for in-page clicks |
| `{"type": {"selector": "css", "text": "python", "cps": 12}, "press": "Enter"}` | glide, click, type at `cps` characters per second, optionally press a key that navigates |
| `{"hover": "css", "hold": 0.6}` | glide and hover (shows hover styles) |
| `{"move": "css"}` | glide the cursor to an element without clicking |
| `{"caption": "New text"}` / `{"caption": ""}` | change or hide the caption mid-scene |
| `{"cursor": false}` | fade the cursor out |
| `{"eval": "js"}` | run JavaScript in the page |

Click and type targets must already be on screen. Scroll to them first (or use `startScroll`), so the cursor
never jumps. The script stops with a clear error if a selector is missing or off screen.

Tips: aim for 25 to 35 seconds (the script warns outside 20 to 40). Five or six scenes of about 4 to 5 seconds
each work well: home, a filtered list, a detail page, the members area, then the phone view. Content that fades
in on scroll (`.reveal`, `[data-reveal]`, `[data-aos]` and similar) is shown up front so nothing pops in on
camera, and lazy images are loaded before recording.
