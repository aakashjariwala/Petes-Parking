<div align="center">

<img src="Petes-Parking-Logo-White.png" alt="Pete's Parking logo" width="260">

# Pete's Parking

**A parking app for Purdue's campus. Pick a lot on the map, book a slot for a time window, share the spot with a carpool, and earn points for parking. Built by a team of seven at Purdue in spring 2023, in Spring Boot, JSP and MySQL.**

[Run it](#run-it) · [How it works](#how-it-works) · [2026 remaster](#2026-remaster) · [Team](#team)

![Java](https://img.shields.io/badge/Java_11+-ED8B00?logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring_Boot_2.7-6DB33F?logo=springboot&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)

<img src="docs/readme/hero.jpg" alt="The campus map: a marker on each of six parking lots, under a navbar with Map, Lots, My bookings, Parking Pals, Carpools and Leaderboard" width="100%">

</div>

> **Remastered in 2026.** I came back to this class project to fix its bugs and redo the UI. The version we turned in is on the [`college`](../../tree/college) branch, unchanged. See [2026 remaster](#2026-remaster) for what changed.

<sub>Screenshots use the demo data from <code>DemoData.java</code>: made-up drivers, bookings and 555 phone numbers.</sub>

## What it does

- **Map and slots.** Every lot is a marker on a campus map. Open one to see which slots are free and which are booked.
- **Bookings.** Reserve a slot for a date and time window and pay for it. Booking checks the lot's permit rules, and a background job expires bookings once their time is up.
- **Carpools and Parking Pals.** Add friends, start a carpool, and invite them to share a booking. Everyone in the carpool gets the points.
- **Points and leaderboard.** Parking earns points, points earn levels, and the leaderboard ranks students.
- **Reports.** File a report about a badly parked car or an expense. Admins review reports, award or take away points, and manage lots and users.
- **The rest.** Notifications, referral codes, favorite lots, parking history, a profile with a photo and vehicle, and a dark mode.

<p align="center">
  <img src="docs/readme/lot.png" alt="A lot opened from the map: photo, address, permits, hours, a Book a spot button and a favorite star" width="49%">
  <img src="docs/readme/lots.png" alt="Parking lots: six cards with an aerial photo, address and slot count, each with Book a spot and See slots" width="49%">
</p>
<p align="center">
  <img src="docs/readme/bookings.png" alt="My bookings: three approved, paid bookings with lot, slot, dates and times" width="49%">
  <img src="docs/readme/leaderboard.png" alt="Leaderboard: the top three on a podium, then everyone ranked by points with the signed-in driver highlighted" width="49%">
</p>
<p align="center">
  <img src="docs/readme/pals.png" alt="Parking Pals: one current pal, a pending request with Accept and Decline, and a searchable list of people to add" width="49%">
  <img src="docs/readme/lots-dark.png" alt="The parking lots page in dark mode" width="49%">
</p>

## Run it

Needs Java 11 or newer (tested on 17). Demo mode runs on an in-memory H2 database with made-up data, so you don't need MySQL.

```bash
./mvnw -Dmaven.test.skip=true spring-boot:run -Dspring-boot.run.profiles=demo
```

Open http://localhost:8082/PeteParkingMgt and log in as `driver@example.com` / `demo123`, or `admin@example.com` / `demo123` for the admin pages. The demo data resets every time the app starts.

To use MySQL, run without the `demo` profile. It connects to `petesparkingdb` on `localhost:3306` as `DB_USERNAME` (default `root`) with `DB_PASSWORD`, both read from the environment, and `data_entry.txt` has SQL that loads the campus lots.

## How it works

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/readme/architecture-dark.svg">
  <img src="docs/readme/architecture-light.svg" alt="How the parts connect: the browser sends forms to the Spring MVC controllers, which call services and pass a model to JSP views in Tiles layouts. Services and a BookingUpdater job that runs every minute go through Spring Data DAOs to MySQL, or H2 in demo mode.">
</picture>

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
- The profile page showed your password, and the payments page showed full card numbers. Now it's the last four digits.
- Dates showed as `2026-12-09 00:00:00.0`. Leaderboard ranks were wrong after the first page.
- On the map, every lot's Favorite button toggled University St.'s star, and the map's script replaced jQuery's `$` for the whole page.
- Images loaded from the team's GitHub repo, and the login background was hotlinked from another site. The app serves its own now.
- The Parking Pals search box didn't filter anything. Dark mode recolored a few elements page by page and needed a Save button; now it's Bootstrap's theme, applied everywhere the moment you pick it.
- Some pages (sign up, leaderboard, admin, errors) rendered outside the layout with no navigation. A Delete Account button only logged you out, and a delete-photo button did nothing; both are gone.

**UI**
- One layout for every page: a dark navbar with an account menu and notifications in place of the sidebar each page copied, Inter type, and Purdue black and gold in light and dark themes.
- Rebuilt the login, campus map (lots open in a dialog), lots, slots, booking, points checkout, bookings, payments, leaderboard, history and favorites, profile, Parking Pals, carpools and settings pages.
- The remaining pages (reports, referrals, help, sign up and the admin pages) get the shared card, form and table styles.
- The demo data now has favorites, a Parking Pal, a pending request and a carpool, and its levels match the app's own points formula.
- Removed 13 stylesheets nothing used anymore.

**Still rough.** Passwords are stored and checked in plain text, and card numbers are stored in full. A carpool leader can only book once, because the check counts every past booking for the carpool, not just active ones. A booking paid with points still shows a Pay button. The admin pages were restyled, not redesigned.

## Team

Built by Max Fuligni, Alec Sabia, Sam Zola, Naia Echevarria, Alhagie Jaiteh and Aakash Jariwala. The original repo is [Petes-Parking/Petes-Parking](https://github.com/Petes-Parking/Petes-Parking).

In the original I built the sidebar and the dark mode across the app, redid the profile page, and styled the leaderboard, parking list, history and report pages. I also worked on Parking Pals: friend requests, friend profiles and removing friends. The 2026 remaster replaced that sidebar with the navbar and rebuilt dark mode; the original is on the `college` branch.
