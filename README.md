# Raytha examples

Complete websites built on [Raytha](https://github.com/RaythaHQ/raytha) by an AI agent with the
[`raytha` CLI](https://github.com/RaythaHQ/raytha-cli), each one with the brief it started from and everything
you need to rebuild it on your own Raytha instance with one command.

Every example folder has:

- **`brief.md`**: the brief the agent got. Nothing else went in.
- **`build.sh`**: rebuilds the whole site into a Raytha instance. Idempotent, configured from `RAYTHA_URL` and `RAYTHA_API_KEY`.
- **The site as files**: `schema.json` (content model), `theme/` (Liquid templates and widgets), `functions/`,
  `seed/` (content and images), `pages/`, `menus/`.
- **`README.md`**: screenshots, the Raytha feature behind each part of the site, and step-by-step rebuild notes.

These examples go with the weekly [use cases on raytha.com](https://raytha.com/use-cases).

## Gallery

| Example | What it shows |
|---------|---------------|
| [<img src="https://raytha.com/raytha/media-items/objectkey/uzXF7ioaKU218L0jeugYbQ_horizon_summit_01_home_hero.webp" width="360" alt="Horizon Summit 2027">](conference-horizon-summit/) | **[Horizon Summit 2027](conference-horizon-summit/)**: a conference site with a filterable agenda, speaker and session pages, a tiered sponsor wall, `.ics` downloads from a Raytha Function, site search, and a members-only Attendee Hub. 5 content types, 14 widgets, 3 functions. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/6t-jZhocvEqtk0SbE02k_A_groundwork_01_home_hero.webp" width="360" alt="Groundwork climate tech job board">](job-board-groundwork/) | **[Groundwork](job-board-groundwork/)**: a remote job board for climate tech with listings you can filter and search by category, location type, salary and skill, company profiles, an external Apply link and JobPosting JSON-LD on every job, RSS and JSON feeds from Raytha Functions, and a members-only salary hub. 2 content types, 10 widgets, 2 functions. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/yxBjCaWwv02PaLCf2EC_gg_orbitly_help_01_home_hero.webp" width="360" alt="Orbitly help center">](help-center-orbitly/) | **[Orbitly help center](help-center-orbitly/)**: a knowledge base for a fictional SaaS product with search as you type from a Raytha Function, topics, article pages with an outline and related articles, a changelog with an RSS feed, and a status page. 3 content types, 6 widgets, 2 functions. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/AJBqKggehkCGdW2HvJrzQA_atlas_lms_01_home_hero.webp" width="360" alt="Atlas Learning course portal">](lms-portal-atlas/) | **[Atlas Learning](lms-portal-atlas/)**: a course portal with a catalog filtered by topic and level, course pages with a curriculum, free preview lessons, members-only lessons that never leave the server for visitors, and a My learning dashboard, all on Raytha's login and user groups. 3 content types, 8 widgets. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/obNNiviyJkemqFMYRWLrrw_brightwell_dme_01_home_hero.webp" width="360" alt="Brightwell Medical Supply">](medical-supply-brightwell/) | **[Brightwell Medical Supply](medical-supply-brightwell/)**: a durable medical equipment provider's website with a catalog you can search by HCPCS code and filter by category, rent or buy, and coverage, product pages with specifications, patient guides, FAQs and locations with today's hours. No payment forms. 5 content types, 12 widgets. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/ysBc0hzkM0y7qJE-PF8QPQ_halftone_awards_01_home_hero.webp" width="360" alt="Halftone Awards">](awards-halftone/) | **[Halftone Awards](awards-halftone/)**: an awards site with categories and live deadline countdowns, an entry gallery filtered by category, past winners by year, and entry and nomination forms that post to Raytha Functions and save drafts for review. 4 content types, 11 widgets, 2 functions. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/UuInALAw5UuRF91xAq6tOg_commonground_01_home_hero.webp" width="360" alt="Commonground Association">](association-commonground/) | **[Commonground Association](association-commonground/)**: a nonprofit membership association with member benefits, four tiers that join through an external link (no payments), a chapter map and directory, events filtered by format and audience, news, and a members-only resource library behind Raytha login. 5 content types, 12 widgets. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/ghlpZ1oiZECxM06Pjao6AQ_lowtide_01_home_hero.webp" width="360" alt="Low Tide Festival">](music-festival-lowtide/) | **[Low Tide Festival](music-festival-lowtide/)**: a three-day music festival with a lineup you filter by day, stage and genre, a schedule grid per stage and day, artist and stage pages, an SVG venue map with a place legend, an FAQ with search, and "My picks" stars saved in the browser. Tickets link out to a placeholder partner. 4 content types, 10 widgets. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/4AfuiYBmH0SfvgHbAK9pGw_alder_01_home_hero.webp" width="360" alt="The Alder Foundation">](foundation-alder/) | **[The Alder Foundation](foundation-alder/)**: a grantmaking foundation with grant programs and deadlines, a grantee database you filter by program, year and region (with a CSV download), impact stories, annual reports with a print-to-PDF layout, and an apply page that links out to a placeholder grants portal. 5 content types, 14 widgets. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/pirXNL723U29DwHo6u8cDQ_ledger_01_home_hero.webp" width="360" alt="The Harbor Ledger">](news-harbor-ledger/) | **[The Harbor Ledger](news-harbor-ledger/)**: a local news site with section fronts, bylines and staff pages, a breaking banner switched on by a checkbox, timestamped live updates with a key-developments filter, a most-read list, and RSS and JSON feeds served by Raytha Functions. 4 content types, 10 widgets. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/C0SAAyOVg0WlEbppl3brpQ_maren_ezra_wedding_01_home_hero.webp" width="360" alt="Maren & Ezra">](wedding-maren-ezra/) | **[Maren & Ezra](wedding-maren-ezra/)**: a wedding website with a weekend schedule and add-to-calendar links, hotel room blocks with cut-off countdowns, an RSVP form that saves private drafts through a Raytha Function, and a guest page only signed-in guests can see. 8 content types, 12 widgets. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/gk6fvObkGECGJo67ivubyg_lantern_ramblers_01_home_hero.webp" width="360" alt="Lantern Ramblers">](band-lantern-ramblers/) | **[Lantern Ramblers](band-lantern-ramblers/)**: a tribute band site with upcoming and past tour dates, a setlist archive you filter by song, song stats counted live from every setlist in Liquid, and a booking form that saves private drafts. 5 content types. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/sJNessfzGUO96Rpjk_RQ2w_postmark_trips_01_home_hero.webp" width="360" alt="Postmark Trips">](travel-postmark/) | **[Postmark Trips](travel-postmark/)**: a surprise travel agency site with trip tiers shown as stamps, past reveals as postcards with a region filter, reviews with a rating breakdown worked out in Liquid, a clue envelope fed by a JSON function, and a trip planner that saves private drafts. 5 content types, 10 widgets. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/5ivXGVtPpEGX7wD-c3mrlg_meridian_02_home_hero.webp" width="360" alt="Meridian Hub">](intranet-meridian-hub/) | **[Meridian Hub](intranet-meridian-hub/)**: a self-hosted company intranet and employee portal: a personal dashboard, news and announcements, an employee directory with filters, departments, a policy handbook with acknowledgements and managers-only pages, events, a resource library, IT help and system status, all behind Raytha login and user groups. 8 content types, 13 widgets. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/RnTXIBV2f0uVVgQNzicnDg_juniper_01_home.webp" width="360" alt="City of Juniper Falls">](city-government-juniper-falls/) | **[City of Juniper Falls](city-government-juniper-falls/)**: a self-hosted local city government website: "how do I..." services by task, public meetings with agendas and minutes, the mayor and council, boards and commissions, departments, public notices, news releases, a community calendar, a site-wide alert banner switched on by a checkbox, and an iCal meetings feed and an RSS notices feed served by Raytha Functions. 9 content types, 10 widgets. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/TNQPQmxioUSa_RRpZShlyQ_kestrel_01_home.webp" width="360" alt="Kestrel Valley Credit Union">](credit-union-kestrel-valley/) | **[Kestrel Valley Credit Union](credit-union-kestrel-valley/)**: a self-hosted credit union website: rates in five tables with an effective date, accounts and loans, branches and ATMs on a drawn map, financial education, a security center with fraud alerts and a site-wide scam warning switched on by a checkbox, the board and reports, a loan calculator, a members-only area for annual meeting documents behind a user group, and a rates JSON feed and a security RSS feed served by Raytha Functions. 8 content types, 10 widgets. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/_djXRHTtwkmAnyYZ0iLF6w_harlow_01_home.webp" width="360" alt="Harlow Creek Health System">](health-system-harlow-creek/) | **[Harlow Creek Health System](health-system-harlow-creek/)**: a self-hosted hospital and health system website: find a doctor with specialty filters, locations and facilities, departments and services, patient and visitor information, health news, careers, events and classes, and a staff-only portal behind a user group. 7 content types, provider/location/department relationships, 7 widget templates. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/u4M9p7zqK0aVyP9h0FPlxA_larkmoor_01_home.webp" width="360" alt="Larkmoor College">](college-larkmoor/) | **[Larkmoor College](college-larkmoor/)**: a self-hosted college website: a program finder across six schools, a faculty directory, admissions with deadlines and visits, an illustrated campus map, news, events, athletics schedules, and a student and faculty portal behind two user groups. 7 content types, program/faculty/building relationships, 10 widget templates. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/JuspflfzjEO9Wrr5VSdVpQ_halverline_01_home.webp" width="360" alt="Halverline Studio">](agency-halverline/) | **[Halverline Studio](agency-halverline/)**: a web design agency site: case studies filterable by industry, clients, services, a team page, insights, careers, and a members-only client portal with project rooms, weekly updates, deliverables and brand assets, where each client sees only their own work. 8 content types, client/project/team relationships, 9 widget templates. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/6CzdPrnpmUCK5rnmenZegw_calloway_01_home.webp" width="360" alt="June Calloway Marfa">](architect-calloway-marfa/) | **[June Calloway, Marfa](architect-calloway-marfa/)**: a website for a solo architect in Marfa, Texas: rammed-earth houses as dated drawing sets, field notes, process and fixed fees, currently/availability (booking spring 2027, 2 slots) and a qualifying start page. Blueprint-styled, first-person, no client portal. 3 content types. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/akDuphNnTEOQYU3KDCP0kw_carrowbend_01_home.webp" width="360" alt="Carrow Bend Water">](water-utility-carrow-bend/) | **[Carrow Bend Water](water-utility-carrow-bend/)**: a local water utility website for a fictional water and sewer district: pay-a-bill and start/stop service, service alerts, water quality reports, rates as a table, board agendas and minutes, and conservation guides. 4 content types. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/tlqCarQGG0alB_0HkvG4sg_abacene_01_home.webp" width="360" alt="Abacene">](saas-abacene/) | **[Abacene](saas-abacene/)**: a SaaS product marketing site for a fictional usage-metering product: features, pricing tiers as content, docs with public/customer/beta access, changelog, customer stories, integrations, and a members-only customer and beta hub. 6 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/vnuYd1jeBU-3PK_cSRnjyw_pennowick_01_home.webp" width="360" alt="Pennowick Insurance Agency">](insurance-agency-pennowick/) | **[Pennowick Insurance Agency](insurance-agency-pennowick/)**: an independent insurance agency website: coverage lines with what is and is not covered, a carrier appointment matrix built from content, claims guides, agents, offices, an A–Z glossary, and a members-only client binder. 7 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/93xTy1qAa0-tzZ3chasvKw_corrowen_01_home.webp" width="360" alt="Corrowen & Ivesmark LLP">](law-firm-corrowen-ivesmark/) | **[Corrowen & Ivesmark LLP](law-firm-corrowen-ivesmark/)**: a law firm website: practice areas with what the firm refers out and how it bills, attorneys as signature blocks, representative matters as a docket with court-style captions, insights as memos, offices, and a members-only client room. 6 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/zogjrNBpt06rqx0LFB42aA_saskell_01_home.webp" width="360" alt="Saskell Creek Public Schools">](school-district-saskell-creek/) | **[Saskell Creek Public Schools](school-district-saskell-creek/)**: a public school district website: sixteen schools drawn as feeder lines, today's bells and status as a departure board, lunch as a week of trays, a calendar labeled in words, board meetings and policies, a staff directory, and members-only family and staff areas. 8 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/ETD4Tlx0xU6omxcnRT4EAw_pellandry_01_home.webp" width="360" alt="Pellandry Fluid Controls">](manufacturing-pellandry/) | **[Pellandry Fluid Controls](manufacturing-pellandry/)**: a manufacturing company website for a maker of industrial valves, actuators and pumps: product series with spec tables and part-number decoders, a weekly lead-time board with plant cell load, industry and plant pages, an open literature library, a distributor directory, and members-only distributor and service portals. 6 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/V11XbAJokkaQeFc-QObgIA_ossingford_01_home.webp" width="360" alt="Ossingford Public Library">](library-ossingford/) | **[Ossingford Public Library](library-ossingford/)**: a public library website for a county library with four branches and a Bookmobile: today's hours for every branch, a weekly program planner, new arrivals drawn as book spines with catalog-card title pages, reading lists, digital resources A to Z, library news, and members-only pages for cardholders and staff. 6 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/3GK3C4OyxE6jVE5Gj_6VEg_tellmarsh_01_home.webp" width="360" alt="Tellmarsh & Penhallow CPAs">](accounting-tellmarsh-penhallow/) | **[Tellmarsh & Penhallow CPAs](accounting-tellmarsh-penhallow/)**: an accounting firm website for a two-partner CPA firm: a tax-year dial with every deadline placed by day of year and a countdown to the next one, a month-by-month deadline almanac, fixed-fee services with what to bring, people, industries, a records-retention chart, field notes, and members-only pages for clients and staff. 7 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/NgL-e1dfgEilLEP46FlKWw_helderwyn_01_home.webp" width="360" alt="Helderwyn Museum of Making">](museum-helderwyn/) | **[Helderwyn Museum of Making](museum-helderwyn/)**: a museum website for a craft and tools museum: an accession wall of objects with museum wall labels, a floor plan of galleries, exhibitions with wall text, programs, people, journal, and members-only pages for patrons and staff. 7 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/xtNMJAFxQ0aDGEJCpkorTg_kellisford_01_home.webp" width="360" alt="Kellisford Family Medicine">](doctors-office-kellisford/) | **[Kellisford Family Medicine](doctors-office-kellisford/)**: a doctors office website for an independent family practice: a day board of who is in and today's hours, visit types with what to bring, a four-step triage ladder and care guides, providers, sessions, notices, and members-only pages for patients and staff. 7 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/xFEYePXxQ0uf0nal8VAfSQ_tarrenhurst_01_home.webp" width="360" alt="Tarrenhurst School">](private-school-tarrenhurst/) | **[Tarrenhurst School](private-school-tarrenhurst/)**: a private school website for an independent Pre-K to 12 day school, laid out as a printed prospectus: today's six-day rotation day and blocks worked out on the server, three divisions with a day in the life, a course of studies, a House Cup, athletics and arts, admissions with tuition, a calendar and stories, and members-only areas for families and faculty. 8 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/GpecndEJdECamzAMy83zBg_hathermouth_01_home.webp" width="360" alt="Hathermouth River Rescue">](charity-hathermouth/) | **[Hathermouth River Rescue](charity-hathermouth/)**: a charity website for a volunteer river rescue charity, laid out as a station board: this week's crew watch and today's tides worked out on the server, a river map with every callout plotted by mile, a pager log, an appeal with a gift ladder, the fleet, safety advice, volunteer roles, ways to give without a form, and members-only areas for crew and trustees. 8 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/JkdPuPWWMUC7Jibd-GYHnA_cadwallow_01_home.webp" width="360" alt="Cadwallow Park">](city-park-cadwallow/) | **[Cadwallow Park](city-park-cadwallow/)**: a city park website for a parks and recreation department, laid out as a trailhead kiosk: a park map drawn from content, the gates, sunrise and sunset and what is open right now worked out on the server, blazed trails with elevation profiles, a tree register, what to look for this month, a conditions board, park projects with phase trackers, shelters and fields without a booking form, and members-only areas for the Friends of the park and park staff. 8 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/hqYFk0tvVEyL_Qt5PgwrJQ_gablefen_01_home.webp" width="360" alt="Gablefen Realty">](real-estate-gablefen/) | **[Gablefen Realty](real-estate-gablefen/)**: a real estate website for an independent brokerage, built like the firm's listing window: hanging property cards with house elevations drawn from each listing's style and color, a town plat with pins from content, an open-house board whose lights are worked out on the server, floor plans drawn from a rooms field, recently sold prices, and members-only desks for buyer clients and agents. 8 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/MFvgBe8Va0S0e0mdvPTCTQ_halvorsen_01_home.webp" width="360" alt="Noor Halvorsen for County Commission">](political-campaign-halvorsen/) | **[Noor Halvorsen for County Commission](political-campaign-halvorsen/)**: a political campaign website for a candidate in a nonpartisan county race, built around the yard sign and the sample ballot: a countdown to Election Day and a road of key dates worked out on the server, a plan laid out like a ballot with the cost of each item, a precinct map with polling places from content, events split into today and coming up, questionnaire answers in full, and members-only desks for volunteers and staff. 8 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/--taRjukQUiJ8vA84cJjrg_halflight_01_home.webp" width="360" alt="Halflight">](podcast-magazine-halflight/) | **[Halflight](podcast-magazine-halflight/)**: a podcast and magazine website for an independent publisher with a weekly podcast and a quarterly print magazine about night-shift workers: a 24-hour night clock of every guest's shift with the current time drawn on the server, episode pages with audio, chapters, show notes and transcripts, print issues with a contents page built from their stories, an hour-by-hour index, listener letters, and members-only areas for bonus episodes, the archive and the editors' rundown. 6 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/iidM3v75BkGVLPoWL1JAIA_merriwold_01_home.webp" width="360" alt="Merriwold Dental">](dental-office-merriwold/) | **[Merriwold Dental](dental-office-merriwold/)**: a dental office website for an independent family practice: a chart of all 32 teeth drawn on the server where every tooth links to the treatments used on it, fifteen treatments with visits, chair minutes and an honest how-it-feels rating, aftercare guides with an hour-by-hour recovery timeline, plain answers, chairside notes, the team and the first visit, and members-only areas for patients (aftercare, home care, printable forms) and the team (morning huddle). 6 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/tDRBcNX9zUWLaUe4Lf6vBg_wyndleford_01_home.webp" width="360" alt="Wyndleford Parish Church">](church-wyndleford/) | **[Wyndleford Parish Church](church-wyndleford/)**: a church website for a parish that follows the church year: a season ribbon on every page and an SVG wheel of the year that set the site's colors from the season dates, this Sunday's bulletin with lectionary readings, hymns and preacher, Sundays and sermons grouped by season, a month calendar with each day's season, ministries, small groups, clergy and staff, and members-only directory, prayer list (some requests for the clergy only) and volunteer rota. 9 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/7WqKujhl0ESACwQKMZ23hg_tessaly_01_home.webp" width="360" alt="Visit Tessaly Bend">](tourism-tessaly-bend/) | **[Visit Tessaly Bend](tourism-tessaly-bend/)**: a tourism website for a city convention and visitors bureau, laid out like a pocket guidebook: neighborhood thumb-index tabs on every page, a home page that works out what is open right now from each place's weekly hours with a sky that follows the hour, things to do with price and time to allow, itineraries drawn as day rulers, a twelve-month festival band, a places-to-stay ledger with walk times to the convention center, guides, a media room with embargoed releases for accredited media, and a members-only partner portal with visitor numbers and co-op deadlines. 9 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/aR2CdPnBXk2ZDGVqDvE8Ow_pennacombe_01_home.webp" width="360" alt="Pennacombe Ventures">](venture-capital-pennacombe/) | **[Pennacombe Ventures](venture-capital-pennacombe/)**: a venture capital firm website laid out like tree rings: four funds drawn as concentric rings with every portfolio company placed on the server by fund and sector, a filterable portfolio with round ladders and the first check marked, fund history on one timeline, partners, investment memos rendered as typed memos, a 21-day first-meeting-to-wire ruler, a members-only LP portal where each limited partner sees only their own capital account with TVPI, DPI and a J-curve chart, notices and quarterly letters, and a founder library for portfolio founders. 8 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/XDMPogacfESk8YdFuZzZdA_quoinfield_01_home.webp" width="360" alt="Quoinfield Design-Build">](architecture-construction-quoinfield/) | **[Quoinfield Design-Build](architecture-construction-quoinfield/)**: an architecture and construction firm website an agency could build for a design-build client: every project drawn as a building on a server-rendered skyline (height from stories, width from floor area, sites on site drawn as scaffolding filled to today's percent complete), job-site signs with day counts, project pages with materials, energy use against code and a phase schedule with a today line, a safety record calculated from monthly rows, a bid room with due-date countdowns for trade partners, and a members-only client portal where each owner sees only their own site reports, drawing register and owner decisions. 8 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/2ydEnanVNkiOHvx2t3vokw_fenwhistle_01_home.webp" width="360" alt="Fenwhistle">](restaurant-fenwhistle/) | **[Fenwhistle](restaurant-fenwhistle/)**: a restaurant website an agency could build for a restaurant client: an open-now sign worked out from the hours in the restaurant's time zone, this week's dinner menu as a printed card with allergen marks, a menu filtered on the server by allergen and diet, a market board of what is in season this month, every farm placed on a mile line with the share of tonight's produce from within 100 miles, a cellar wall with one dot per bottle left in each bin, suppers and private dining by phone, and members-only areas where each regular sees only the bottles held under their own name and staff see the line-up for the next service. 9 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/swir9dJ1KEC966sybTr2pQ_morrowcliffe_01_home.webp" width="360" alt="Thea Morrowcliffe">](author-thea-morrowcliffe/) | **[Thea Morrowcliffe](author-thea-morrowcliffe/)**: a website for authors that an agency could build for a bestselling novelist: the newest book with its place on this week's bestseller list counted from one row per list week, every book on a shelf as a spine sized by its page count with bestseller ribbons and a countdown to the next publication day, a manuscript meter that adds up the writing log and projects a finish date, book pages with the first page typeset and the book's run on the list, a character index showing who appears in which book, tour dates that count down, a press kit with a fact sheet counted from the content, and members-only areas where Readers' Circle members get letters and bonus chapters and each reviewer sees only their own advance copies with embargo countdowns. 8 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/j9KcQOzgi0m0ffWVuYTsGg_hallowfirth_01_home.webp" width="360" alt="Hallowfirth Capital">](hedge-fund-hallowfirth/) | **[Hallowfirth Capital](hedge-fund-hallowfirth/)**: a hedge fund website for a long/short equity manager that researches industrial companies on the ground: every site visit drawn on a map of North America from its latitude and longitude, with routes from the office and twelve-month counts of visits, miles and hours worked out from the rows, a field ledger by month and sector, public field notes, risk limits drawn as bands, a team page with tenure bars, and members-only areas where each investor sees their own capital account and statements that reconcile, a calendar of monthly returns compounded into each year and since inception, exposure bars and dealing deadlines that count down, while allocators get a due diligence data room with answers flagged when they are due for review. 9 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/DYehrxrQ_0qgiCGBax9YQg_lamplighters_01_home.webp" width="360" alt="Tellwater Lamplighters">](sports-team-tellwater-lamplighters/) | **[Tellwater Lamplighters](sports-team-tellwater-lamplighters/)**: a professional sports team website for a hockey club where every number is worked out from game and goal rows: the next game as a ticket stub with a countdown, the last result on a lamp board, a season strip of all 36 games, standings sorted by points and goal difference on the server, every goal plotted on a drawn rink, roster tiles and player stat lines, box scores and previews, an arena seating map and season-ticket plans, and members-only areas where each season-ticket member sees their own seats lit up on the arena map, games attended and member windows that open by tenure, while accredited media get a press room with game notes and a stats pack. 9 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/RrBAAQHX3kaNveCM8CqHfQ_wrenmoor_01_home.webp" width="360" alt="Wrenmoor Animal Hospital">](vet-clinic-wrenmoor/) | **[Wrenmoor Animal Hospital](vet-clinic-wrenmoor/)**: a veterinary clinic website for a companion-animal practice where the care advice is worked out from rows: a life-stage ruler that places every vaccine, parasite treatment, surgery, dental check and screening for a species by age, species pages grouped by life stage, a poison check filtered on the server by query and species with a severity meter, a clinic floor plan with separate dog and cat routes, services, the team with who is in today, an adoption corner and an open-now badge, plus members-only areas where each client household sees only their own pets with weight trends, due dates and the next visit, and the clinic team gets a day board by vet, a ward board and every overdue reminder. 12 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/oUN85BJA00ytC-ftawq5gg_signal_01_home_hero.webp" width="360" alt="The Brindleport Signal">](city-guide-brindleport-signal/) | **[The Brindleport Signal](city-guide-brindleport-signal/)**: an independent local city guide website built as a metro broadsheet and block index: a front page with live Open Right Now and weekend event rails, an interactive SVG neighborhood map with live place counts across six districts, a verified places directory with server-side GET filters (neighborhood, category, price, keyword, open now), an events board with Today / This Weekend / Next 14 Days tabs, relational walking routes and stops, dispatches and writers, plus members-only areas for Local Insider subscribers (off-menu perks, cheat-sheet lists, and inline off-menu tips on place pages) and an Editors' Desk (editorial calendar pipeline and venue hours verification queue). 11 content types, 2 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/2JlHVDGBvEOp7AhehKP8kQ_pm_01_home_hero.webp" width="360" alt="Pellmarrow Plumbing & Drain">](plumbers-pellmarrow/) | **[Pellmarrow Plumbing & Drain](plumbers-pellmarrow/)**: a plumbers website built around a house-riser diagram and work-order tickets: a home page with an SVG cutaway of a house whose fixture dots link to services and a sitewide live service-advisory bar, services filterable server-side by residential/commercial/emergency and trade, a published flat-rate price book with Home Care Plan member prices, six dispatch zones on an SVG valley map with response targets, filterable recent job logs, licensed technician profiles, seasonal guides and FAQ, plus three members-only areas: a Home Care Plan Member Hub (inspection checklists, member pricing, member guides), a Commercial & Property Manager Portal (backflow reports, grease logs and compliance documents by due date), and a staff Field Dispatch Desk (tickets by day, zone, priority and status). 10 content types, 3 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/MGle8R6P6ES1Fyij_cBP5g_oh_01_home_hero.webp" width="360" alt="Orrelwick House">](boutique-hotel-orrelwick/) | **[Orrelwick House](boutique-hotel-orrelwick/)**: a boutique hotel website built around a cutaway of the harbour house and brass room keys: a home page with an SVG cross-section of a restored 1870s chandlery whose rooms link to their pages, and a sitewide strip with today's date and illustrative tide and daylight times, rooms shown as hanging brass key fobs and filterable server-side by room type, view and party size, room pages with a floor locator, a published seasonal rate card with Lamplighter Circle rates, a seven-day Harbour Calendar of tastings, walks and sails, a concierge neighbourhood guide, gathering spaces, a house journal, plus three members-only areas: the Lamplighter Circle (member offers, letters and member rates), a Trade Partner area for travel agents and group planners (rate sheets, allotments and release periods), and a staff Housekeeping Board (room status, occupancy and attendants). 9 content types, 3 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/BXPAdcCOUUW4ocSmODnefA_iv_01_home_hero.webp" width="360" alt="Ione Vennamer">](photographer-ione-vennamer/) | **[Ione Vennamer](photographer-ione-vennamer/)**: a photographer portfolio website presented as a folding book: a home page with six photographic series, a contact sheet filtered by series and quality of light, single-frame photograph views, commissions, exhibitions, field notes, separate private client proofing galleries, and a studio production board. 8 content types, 3 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/mfXkQbi7NkqdrsRrtDaDOQ_zv_01_home_hero.webp" width="360" alt="Zelmivaro Electric">](electrician-zelmivaro/) | **[Zelmivaro Electric](electrician-zelmivaro/)**: an electrician website whose illustrated neighborhood changes between afternoon, dusk, night, and storm backup, with electrical services, a symptom finder, a server-rendered capacity planner, projects, and private portals for property managers, general contractors, and the crew. 11 content types, 4 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/dti_Ux8gY0Kz7_n8hlhRww_nm_01_home_hero.webp" width="360" alt="Nimbraelle">](event-venue-nimbraelle/) | **[Nimbraelle](event-venue-nimbraelle/)**: an event venue website set in a restored planetarium, illustrated with views of its ceilings, with event spaces, occasions, a server-rendered seating studio, available dates, and private portals for clients and vendors. 10 content types, 3 user groups. |
| [<img src="https://raytha.com/raytha/media-items/objectkey/1ysfoQKwPEqf3fypS44H6Q_qv_01_home.webp" width="360" alt="Quenroval">](gym-fitness-quenroval/) | **[Quenroval](gym-fitness-quenroval/)**: a gym and fitness studio website whose design weaves together strength, conditioning and mobility, with coached classes, a filterable weekly timetable, a class finder, a movement library, and private areas for members and coaches. 8 content types, 3 user groups. |

## Quickstart

### 1. Run Raytha

The fastest way is the one-click Railway template:

[![Deploy on Railway](https://railway.com/button.svg)](https://raytha.com/go/railway?from=examples-readme)

The button deploys a fresh Raytha with PostgreSQL into your Railway account. It doesn't include an example: once Raytha is running, you import any kit below into it with `build.sh`.

Or run it locally with Docker:

```bash
git clone https://github.com/RaythaHQ/raytha.git && cd raytha
cp .env.example .env
docker compose --env-file .env up      # then open http://localhost:5001 and finish the setup wizard
```

In the setup wizard, set the **website URL** to the address you'll actually browse. Functions and feeds build
absolute links from it. Then create an API key: People > Admins > your account > Create API key.

### 2. Install the CLI

```bash
curl -fsSL https://raytha.com/cli/install.sh | sh          # Windows: irm https://raytha.com/cli/install.ps1 | iex
export RAYTHA_URL=http://localhost:5001
export RAYTHA_API_KEY=...                                  # never commit this
raytha doctor                                              # checks the URL, the key and its permissions
```

You also need `jq`. The build scripts use it.

### 3. Build an example

```bash
git clone https://github.com/RaythaHQ/raytha-examples.git
cd raytha-examples/conference-horizon-summit
DRY_RUN=1 bash build.sh    # preview: theme and schema changes only, nothing is written
bash build.sh              # build it, then open $RAYTHA_URL
```

Use a fresh instance. The scripts activate the example's theme and, unless you set `PRUNE_MENUS=0`, make the
menus match the example.

## One-shot your own site with an AI agent

The examples were built from a short brief with no human help. To do the same for your own site:

1. Copy [templates/brief-template.md](templates/brief-template.md) and fill it in: what the site is for, the
   look, the content model, the pages, and what "done" means.
2. Give your coding agent (Cursor, Claude Code, Codex, or any agent that can run a shell) the CLI and a key:
   `RAYTHA_URL` and `RAYTHA_API_KEY` in its environment.
3. Add the rules: copy [AGENTS.md](AGENTS.md) into your project, and install the skills:
   - the official CLI skill, [`raytha-cli/skills/raytha/SKILL.md`](https://github.com/RaythaHQ/raytha-cli/blob/main/skills/raytha/SKILL.md)
   - this repo's [skills/raytha-site-builder/SKILL.md](skills/raytha-site-builder/SKILL.md): the brief-to-finished-site workflow
4. Prompt it:

   > Build the site described in brief.md on the Raytha instance at $RAYTHA_URL using the raytha CLI. Follow
   > AGENTS.md and the raytha-site-builder skill. Work from files in ./site, dry-run before every push, and finish
   > with `raytha check` passing and desktop and mobile screenshots.

5. Review the screenshots, ask for changes, and keep `./site` in git. That folder is your site.

## Repository layout

```
.
├── conference-horizon-summit/   # one folder per example
│   ├── brief.md  README.md  build.sh  schema.json  shots.json
│   ├── theme/  functions/  seed/  pages/  menus/  screenshots/
├── job-board-groundwork/
├── help-center-orbitly/         # newer examples share scripts/build-example.sh
├── lms-portal-atlas/
├── medical-supply-brightwell/
├── awards-halftone/
├── association-commonground/
├── music-festival-lowtide/
├── foundation-alder/
├── news-harbor-ledger/
├── wedding-maren-ezra/
├── band-lantern-ramblers/
├── travel-postmark/
├── intranet-meridian-hub/
├── city-government-juniper-falls/
├── credit-union-kestrel-valley/
├── health-system-harlow-creek/
├── college-larkmoor/
├── agency-halverline/
├── architect-calloway-marfa/
├── water-utility-carrow-bend/
├── saas-abacene/
├── insurance-agency-pennowick/
├── law-firm-corrowen-ivesmark/
├── school-district-saskell-creek/
├── manufacturing-pellandry/
├── library-ossingford/
├── accounting-tellmarsh-penhallow/
├── museum-helderwyn/
├── doctors-office-kellisford/
├── private-school-tarrenhurst/
├── charity-hathermouth/
├── city-park-cadwallow/
├── real-estate-gablefen/
├── political-campaign-halvorsen/
├── podcast-magazine-halflight/
├── dental-office-merriwold/
├── church-wyndleford/
├── tourism-tessaly-bend/
├── venture-capital-pennacombe/
├── architecture-construction-quoinfield/
├── restaurant-fenwhistle/
├── author-thea-morrowcliffe/
├── hedge-fund-hallowfirth/
├── sports-team-tellwater-lamplighters/
├── vet-clinic-wrenmoor/
├── city-guide-brindleport-signal/
├── plumbers-pellmarrow/
├── boutique-hotel-orrelwick/
├── photographer-ione-vennamer/
├── electrician-zelmivaro/
├── event-venue-nimbraelle/
├── gym-fitness-quenroval/
├── skills/raytha-site-builder/  # agent skill: brief -> finished Raytha site
├── templates/brief-template.md  # fill-in brief
├── scripts/                     # shared build script, scaffold, screenshots, walkthroughs, export, secret scan
├── AGENTS.md                    # rules for coding agents building Raytha sites
├── CONTRIBUTING.md
├── llms.txt
└── LICENSE                      # MIT
```

## Scripts

| Script | What it does |
|--------|--------------|
| [scripts/build-example.sh](scripts/build-example.sh) | Rebuilds an example folder from its `example.json`; the newer examples' `build.sh` files call it |
| [scripts/new-example.sh](scripts/new-example.sh) | Scaffolds `<name>/` with a brief, README, build script and empty folders |
| [scripts/export-from-instance.sh](scripts/export-from-instance.sh) | Pulls a site's theme, schema, functions, pages and menus into an example folder |
| [scripts/capture-screenshots.py](scripts/capture-screenshots.py) | Desktop and mobile screenshots with Playwright, from a `shots.json` |
| [scripts/make-walkthrough.py](scripts/make-walkthrough.py) | Records a 20 to 40 second walkthrough video of a built site from a `walkthrough.json` shot list ([usage](scripts/make-walkthrough.md)) |
| [scripts/scan-secrets.sh](scripts/scan-secrets.sh) | Checks for keys, passwords, local URLs and real email addresses before you commit |

## Contributing

New examples are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

## License

[MIT](LICENSE), the same as Raytha. All example content is fictional.
