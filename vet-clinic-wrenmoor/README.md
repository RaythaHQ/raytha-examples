# Wrenmoor Animal Hospital: a veterinary clinic website with a pet owner portal and a team board

The website for Wrenmoor Animal Hospital (fictional), a companion-animal clinic in the fictional town of Calderwick, built on Raytha as the kind of site a web agency or freelancer builds and self-hosts for a veterinary practice. The public site answers two questions pet owners bring to a vet's website: what does my pet need and when, and is this an emergency? A life-stage ruler draws every vaccine, parasite treatment, surgery, dental check and screening for a species by age from the care milestone rows; species pages group them by life stage; a poison check filters hazard rows on the server; a floor plan shows the separate dog and cat routes through the clinic; services, the team (with who is in today), an adoption corner and advice fill out the site. Client households sign in to a pet owner portal with one chart per pet: age, weight trend, due dates marked overdue or due soon, and the next visit. The clinic team signs in to a team board with today's appointments by vet, the ward board and every overdue reminder. No booking, registration or payment forms.

- **Brief:** [brief.md](brief.md)
- **Build time:** under an hour
- **Write-up:** [raytha.com/use-cases/wrenmoor-animal-hospital-veterinary-clinic-website](https://raytha.com/use-cases/wrenmoor-animal-hospital-veterinary-clinic-website)
- **Walkthrough:** [MP4](https://raytha.com/raytha/media-items/objectkey/rGtJvVdBk0iTMQjjZsjV-w_wrenmoor_animal_hospital_veterinary_clinic_website_walkthrough.mp4)

![Wrenmoor Animal Hospital home](https://raytha.com/raytha/media-items/objectkey/RrBAAQHX3kaNveCM8CqHfQ_wrenmoor_01_home.webp)

## Rebuild

```bash
RAYTHA_URL=https://your-site.example RAYTHA_API_KEY=... bash build.sh
```

12 content types (species, care, services, team, hazards, adoptables, articles, owners, pets, records, appointments, kennels), 2 user groups (`owners`, `staff`), site pages (home, visit, portal, staff, search), menus. Server-rendered Liquid only. `build.sh` runs `../scripts/build-example.sh`, then tidies routes made from titles with punctuation.

## How the pages work

- **Life-stage ruler.** Each `care` row stores `species`, `age_weeks` (first occurrence), `kind` and `repeat`. The template maps age to an x position (the first year on a wider scale, the rest up to `span_years` from the `species` row), draws a dot per milestone and a smaller dot per repeat (every month, six months, year or three years). Young, adult and senior bands come from `adult_months` and `senior_years`. The home page switches species with `?s=` on the server.
- **Poison check.** `get_content_items` on `hazards` with an OData `contains(...)` filter built from `?q=` (title, signs, summary) and `?s=` (species), ordered by `severity`.
- **Hours and who is in.** `organization_time` gives the weekday and time in the site's time zone; the header shows open or closed against the opening hours, and team cards compare each person's `days` with today.
- **Counts and countdowns.** Days in the adoption corner (`arrived`), pet ages (`born`), days until or since each `next_due`, the next booked visit and going-home days on the ward board are worked out from dates and today's date.
- Numeric field values are captured into strings and converted with `plus: 0`.
- Search covers species, care milestones, services, hazards, team, adoptables and public advice. Portal and team content is not searched.

## Members-only areas

- User groups `owners` and `staff` (admins see everything). Gating is server-side in Liquid with `CurrentUser.UserGroups`; for anything under `/portal/` or `/staff/` and for owner or staff articles, the page title and meta description never show the item's name.
- **Pet owner portal** (`/portal`): `owners` rows carry the owner's sign-in `email`; `pets` rows carry `owner_email`. The portal, `/portal/pets` and `/portal/households` render only the rows whose email matches `CurrentUser.EmailAddress`; pet, household and record pages render a lock for anyone else. The seed includes several households so you can check that one owner never sees another's pets.
- **Pet charts**: `records` rows (vaccine, parasite, dental, weigh-in, visit, prescription) with `date`, `next_due` and `grams` give the weight sparkline and graph, the due list and the history.
- **Team board** (`/staff`): `appointments` for today placed by `time` and `minutes` in one column per vet, `kennels` on the ward board with `until` and `nbm` (nil by mouth), and every record whose `next_due` has passed, matched back to its household.
- No sign-up form: create users in the admin and add them to a group; for owners use the same email as their household and pet rows. Demo passwords are not stored in this repository. All names, patients, records, addresses, phone numbers and emails are fictional.

## Screenshots and walkthrough

[screenshots/](screenshots/README.md) lists the published screenshots. `shots.json` and `walkthrough.json` are the shot lists used to capture them (see [../scripts/make-walkthrough.md](../scripts/make-walkthrough.md)); signed-in shots read the demo login from `SITE_USER_EMAIL` and `SITE_USER_PASSWORD`. Seed dates (appointments, due dates, kennel stays) were generated around December 16, 2026, so on a later rebuild more items show as overdue and today's board is empty until you shift the dates; open-now hours, due dates, countdowns and today's board depend on the date and time the site is rendered.
