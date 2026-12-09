# Thea Morrowcliffe: a website for a bestselling author, with a Readers' Circle and an ARC room

The website for Thea Morrowcliffe (fictional), a bestselling crime novelist, built on Raytha: the kind of site a web agency or freelancer builds for an author client. The home page leads with the newest book and its place on this week's bestseller list, counted from one row per list week. Every book sits on a shelf as a spine sized by its page count, with ribbons for weeks on the list and a ghost spine counting down to the next publication day. A manuscript meter adds up the writing log for the book in progress and projects a finish date. Book pages set the first page with a drop cap and chart the book's run on the list; a character index shows who appears in which book; tour dates count down and sort themselves into upcoming and past; the press kit's fact sheet is counted from the content. Readers' Circle members sign in for letters, bonus chapters and deleted scenes, and reviewers sign in to see only their own advance copies with embargo countdowns. No store, checkout or sign-up forms.

- **Brief:** [brief.md](brief.md)
- **Build time:** under an hour
- **Write-up:** [raytha.com/use-cases/thea-morrowcliffe-author-website](https://raytha.com/use-cases/thea-morrowcliffe-author-website)
- **Walkthrough:** [MP4](https://raytha.com/raytha/media-items/objectkey/Pw3HOAv9yUuffV3r64MseQ_thea_morrowcliffe_author_website_walkthrough.mp4)

![Thea Morrowcliffe home](https://raytha.com/raytha/media-items/objectkey/swir9dJ1KEC966sybTr2pQ_morrowcliffe_01_home.webp)

## Rebuild

```bash
RAYTHA_URL=https://your-site.example RAYTHA_API_KEY=... bash build.sh
```

8 content types (books, listweeks, characters, tour, praise, notes, desklog, galleys), 2 user groups (`circle`, `arc`), site pages (home, about, press, circle, search), menus. Server-rendered Liquid only. `build.sh` runs `../scripts/build-example.sh`, then tidies routes made from titles with punctuation.

## How the pages work

- **The shelf.** Spine height and thickness come from `books.pages`. Books with status `forthcoming` are drawn as ghost spines that count down to `pub_date`. Jackets are drawn in CSS from `hue`, `hue2` and a `motif` choice; no cover images are needed.
- **Bestseller runs.** One `listweeks` row per book per week with `book`, `week` and `rank`. Weeks on the list, the peak and weeks at number one are counted per book; the base layout shows the most recent row as "this week" only while its list date is under two weeks old. `/bestseller-weeks` charts every run.
- **The desk.** `desklog` rows hold the date, words added, chapter and place. The meter adds them up against a target and deadline set in `wip_target` and `wip_due` at the top of the theme (`WIP` in the generator), works out words a day needed and a projected finish from the average pace, and draws the recent sessions.
- **Characters.** `characters.books` lists book titles separated by `|`; the grid checks each Ruth Kallio novel against it, rings the first appearance and marks entries that spoil a book.
- **Tour.** Events compare `date` with today's date in the site's time zone (`organization_time`) to count down and split upcoming from past. Day counts round to the nearest day so daylight saving changes do not shift them.
- **Press kit.** Novels published, weeks on the list, weeks at number one, languages and public dates ahead are counted from the content when the page is served.
- Numeric field values are captured into strings and converted with `plus: 0`.
- Search runs `get_content_items` with an OData `contains(...)` filter across books, characters, praise, public tour dates and public notes. Members-only content is not searched.

## Members-only areas

- User groups `circle` and `arc` (admins see everything). Gating is server-side in Liquid with `CurrentUser.UserGroups`.
- **Readers' Circle** (`/circle`): notes with audience `circle` (letters, bonus chapters, deleted scenes) and Circle-only evenings. Signed out, `/notes` lists them as locked entries and the detail pages render a sign-in panel instead of the content.
- **Per-reader data.** `galleys` rows carry a `reader` email. `/arc` only renders rows whose email matches `CurrentUser.EmailAddress`, with review-by and embargo countdowns, plus an embargo calendar and press materials. The seed includes other reviewers whose rows are never shown to the demo reviewer. Admins without rows see the demo reviewer's page.
- No sign-up form: create users in the admin and add them to a group; for reviewers use the same email as their galley rows. Demo passwords are not stored in this repository. All names, figures, addresses, phone numbers, ISBNs and emails are fictional.

## Screenshots and walkthrough

[screenshots/](screenshots/README.md) lists the published screenshots. `shots.json` and `walkthrough.json` are the shot lists used to capture them (see [../scripts/make-walkthrough.md](../scripts/make-walkthrough.md)); signed-in shots read the demo login from `SITE_USER_EMAIL` and `SITE_USER_PASSWORD`. Countdowns, the "this week" list line and the meter's pace depend on the date the site is rendered.
