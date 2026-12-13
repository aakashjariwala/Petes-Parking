<div align="center">

<img src="Petes-Parking-Logo-White.png" alt="Pete's Parking logo" width="260">

# Pete's Parking

**A parking app for Purdue's campus. Find a lot on the map, book a slot, share it with your carpool, and earn points for parking. Built by a team of six at Purdue in spring 2023.**

[Demo](#demo) · [Run it](#run-it) · [How it works](#how-it-works) · [2026 remaster](#2026-remaster) · [Team](#team)

[![CI](https://github.com/aakashjariwala/Petes-Parking/actions/workflows/ci.yml/badge.svg)](https://github.com/aakashjariwala/Petes-Parking/actions/workflows/ci.yml)
![Java](https://img.shields.io/badge/Java_11+-ED8B00?logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring_Boot_2.7-6DB33F?logo=springboot&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)

<img src="docs/readme/hero.png" alt="The campus map: a marker on each of six parking lots, under a navbar with Map, Lots, My bookings, Parking Pals, Carpools and Leaderboard" width="100%">

</div>

> **Remastered in 2026.** I came back to this class project to fix its bugs and redo the UI. The version we turned in is on the [`college`](../../tree/college) branch, unchanged. See [2026 remaster](#2026-remaster) for what changed.

<sub>Images use the demo data from <code>DemoData.java</code>: made-up drivers, bookings and 555 phone numbers.</sub>

## Demo

<picture>
  <source type="image/avif" srcset="docs/readme/demo.avif">
  <img src="docs/readme/demo.webp" alt="The campus map zooms in on the CoRec lot, slot 1 goes from Open to Booked, the booking becomes a carpool's reservation, and both members' points go up on the leaderboard" width="100%">
</picture>

## What it does

**Slots.** Open a lot from the map or the list to see every slot, then pick one and a time window of up to 10 hours.

<img src="docs/readme/feature-slots.png" alt="University St. Parking Garage's slots: slot 1 is Booked, labeled Opens again when the booking ends, and the rest are Open" width="100%">

**Permit rules.** Each lot lists the Purdue permits it takes. On weekdays, a driver without the right one is turned down and told which permit they need. Weekends are open to everyone.

<img src="docs/readme/feature-permits.png" alt="A weekday booking turned down because the driver has no A permit, labeled Checked before it books" width="100%">

**Points.** Parking today earns points, and points add up to levels and a place on the leaderboard. Reserving a later day spends them.

<img src="docs/readme/feature-points.png" alt="Checkout for a booking two days ahead: it costs 50 points, labeled 10, plus 20 per day ahead" width="100%">

**Carpools.** Invite your Parking Pals to a carpool and book one slot for the group. Every member earns points for the trip.

<img src="docs/readme/feature-carpool.png" alt="The Lawson Lab Commute carpool: Alex is labeled Only the leader books, and its reservation at the CoRec lot is labeled One spot for everyone" width="100%">

**And the rest.**
- Report a badly parked car, or one still in its slot after its booking ended. Admins review reports, adjust points, and manage lots and users.
- Notifications, referral codes, favorite lots, parking history, and a profile with a photo, vehicles and permits.
- Light and dark themes.

<p align="center">
  <img src="docs/readme/lots.png" alt="Parking lots: six cards with an aerial photo, address and slot count, each with Book a spot and See slots" width="49%">
  <img src="docs/readme/lots-dark.png" alt="The parking lots page in dark mode" width="49%">
</p>
<p align="center">
  <img src="docs/readme/bookings.png" alt="My bookings: three approved, paid bookings with lot, slot, dates and times" width="49%">
  <img src="docs/readme/leaderboard.png" alt="Leaderboard: the top three on a podium, then everyone ranked by points with the signed-in driver highlighted" width="49%">
</p>

## Run it

Needs Java 11 or newer (tested on 17). Demo mode runs on an in-memory H2 database with made-up data, so you don't need MySQL.

```bash
git clone https://github.com/aakashjariwala/Petes-Parking.git
cd Petes-Parking
./mvnw -Dmaven.test.skip=true spring-boot:run -Dspring-boot.run.profiles=demo
```

Open http://localhost:8082/PeteParkingMgt and log in as `driver@example.com` / `demo123`, or `admin@example.com` / `demo123` for the admin pages. The demo data resets every time the app starts.

Run the tests with `./mvnw test`. They use H2 too, so there's nothing to set up.

To use MySQL, run without the `demo` profile. The app connects to `petesparkingdb` on `localhost:3306`, and `data_entry.txt` has SQL that loads the campus lots. Logins come from the environment ([`.env.example`](.env.example) shows how to load them):

| Variable | What it's for |
|---|---|
| `DB_USERNAME`, `DB_PASSWORD` | Your MySQL login. The username defaults to `root`. |
| `MAIL_USERNAME`, `MAIL_PASSWORD` | A Gmail address and app password for payment, Parking Pal, report and booking reminder emails. Left empty, the app sends no email. |

## How it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/readme/architecture-dark.svg">
  <img src="docs/readme/architecture-light.svg" alt="How the parts connect: the browser sends forms to the Spring MVC controllers, which call services and pass a model to JSP views in Tiles layouts. Services and a BookingUpdater job that runs every minute go through Spring Data DAOs to MySQL, or H2 in demo mode.">
</picture>

- **Points reward coming back.** A same-day booking earns 20 points divided by the days since each of your last three bookings, added together. Parking often keeps that number small and the reward high. Your first booking gets the full 20.
- **Planning ahead costs points.** Reserving a later day costs 10 points plus 20 for each day ahead, so holding a slot for next week (150 points) takes saving up.
- **Levels get harder.** Level *n* starts at *n*² + 10*n* points: 11 for level 1, 200 for level 10.
- **Slots free themselves.** A job runs every minute and ends bookings whose time is up. A slot holds one booking at a time, so one reserved for tomorrow shows as booked today too.

| Path | What it is |
|---|---|
| `src/main/java/com/petesparkingmgt/ctl/` | One controller per area: login and signup, map, parking, bookings, payments, carpools, parking pals, leaderboard, history, reports, settings, admin. |
| `service/`, `dao/`, `dto/`, `form/` | Business logic, Spring Data repositories, JPA entities and form objects. |
| `points/` | How many points a booking is worth, and the levels. |
| `components/BookingUpdater.java` | A scheduled job that marks finished bookings as expired. |
| `demo/DemoData.java`, `application-demo.properties` | Demo mode: H2 in memory, seeded with sample drivers, lots and bookings. |
| `src/main/webapp/WEB-INF/` | JSP pages (`bodyfragments/`), the shared navbar and footer (`basefragments/`) and the Tiles layout that loads Bootstrap and jQuery once for every page. |
| `src/main/webapp/resources/css/app.css` | The design: Purdue black and gold, light and dark themes, and the cards, tables and forms every page uses. `map.css` is the campus map. |

## 2026 remaster

What changed since the [`college`](../../tree/college) branch (tagged `college-final`):

**Bugs fixed**
- Pages loaded their own copies of Bootstrap (six versions, from 4.0 to a 5.3 alpha) and jQuery on top of the layout's. Styles fought each other, and the second jQuery threw "datepicker is not a function" on every page. Now there's one copy of each.
- Booking crashed for any driver who hadn't opened their profile yet, and several pages crashed for anyone without a profile photo.
- When a booking failed (too long, carpool rules), the form came back without the lot or its slots. Every empty field said "First name is required".
- Saving your cars put Car 2's model into Car 1, and empty fields wiped what you'd saved.
- The profile page showed your password, and the payments page and payment emails showed full card numbers. Now it's the last four digits.
- Dates showed as `2026-12-09 00:00:00.0`. Leaderboard ranks were wrong after the first page.
- On the map, every lot's Favorite button toggled University St.'s star, and the map's script replaced jQuery's `$` for the whole page.
- Images loaded from the team's GitHub repo, and the login background was hotlinked from another site. The app serves its own now.
- The Parking Pals search box didn't filter anything. Dark mode recolored a few elements page by page and needed a Save button; now it's Bootstrap's theme, applied everywhere the moment you pick it.
- Some pages (sign up, leaderboard, admin, errors) rendered outside the layout with no navigation. A Delete Account button only logged you out, and a delete-photo button did nothing; both are gone.
- Accepting or declining a Parking Pal request ended on an error page.
- A carpool booking gave every member the leader's level. Each member's level now comes from their own points.
- The booking form was squeezed into a sliver on narrow screens.

**Tests and setup**
- `./mvnw test` didn't compile, and three test classes never ran. All 29 tests pass now, and CI runs them on every pull request.
- The email login is read from the environment, and without one the app sends nothing.

**UI**
- One layout for every page: a dark navbar with an account menu and notifications in place of the sidebar each page copied, Inter type, and Purdue black and gold in light and dark themes.
- Rebuilt the login, campus map (lots open in a dialog), lots, slots, booking, points checkout, bookings, payments, leaderboard, history and favorites, profile, Parking Pals, carpools and settings pages.
- The remaining pages (reports, referrals, help, sign up and the admin pages) get the shared card, form and table styles.
- The demo data now has favorites, a Parking Pal, a pending request and a carpool, and its levels match the app's own points formula.
- Removed 13 stylesheets nothing used anymore.

## Known limits

- Admin pages don't check who's asking: anyone can open them, even signed out. Most other pages show an error page when you're signed out instead of sending you to the login.
- Passwords are stored and checked in plain text, and card numbers are stored in full.
- A carpool leader can only book once, because the check counts every past booking for the carpool, not just active ones.
- A booking paid with points still shows a Pay button.
- The admin pages were restyled, not redesigned, and `src/main/webapp/resources/html` still holds the first HTML prototypes.

So run it on your own machine, with the demo data.

## Team

Built for CS 307 at Purdue by six students. The original repo is [Petes-Parking/Petes-Parking](https://github.com/Petes-Parking/Petes-Parking).

| Who | What they built |
|---|---|
| [Max Fuligni](https://github.com/maximus-f) | Sign-up, points, carpools, referrals, admin tools and most of the tests |
| [Alec Sabia](https://github.com/alecsabia) | The campus map, favorites, parking history and permits |
| [Sam Zola](https://github.com/samzola1220) | Reports, lot pop-ups and emails |
| [Naia Echevarria](https://github.com/Naiaechevarria) | Profile, help and the admin editing pages |
| [Alhagie Jaiteh](https://github.com/Senator09) | Project setup, bookings and payments |
| [Aakash Jariwala](https://github.com/aakashjariwala) | Parking Pals, the sidebar and dark mode, styling across the app, and the 2026 remaster |
