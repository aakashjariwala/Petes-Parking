<div align="center">

<img src="Petes-Parking-Logo-White.png" alt="Pete's Parking logo" width="260">

# Pete's Parking

**A parking app for Purdue's campus. Pick a lot on the map, book a slot for a time window, share the spot with a carpool, and earn points for parking. Built by a team of seven at Purdue in spring 2023, in Spring Boot, JSP and MySQL.**

[Run it](#run-it) · [How it works](#how-it-works) · [Team](#team)

![Java](https://img.shields.io/badge/Java_11+-ED8B00?logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring_Boot_2.7-6DB33F?logo=springboot&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)

<img src="docs/readme/hero.jpg" alt="The main page: a campus map with a marker on each parking lot, next to a sidebar for reservations, favorites, parking pals, carpools, referrals, settings and reports" width="100%">

</div>

<sub>Screenshots use the demo data from <code>DemoData.java</code>: made-up drivers, bookings and 555 phone numbers.</sub>

## What it does

- **Map and slots.** Every lot is a marker on a campus map. Open one to see which slots are free and which are booked.
- **Bookings.** Reserve a slot for a date and time window and pay for it. Booking checks the lot's permit rules, and a background job expires bookings once their time is up.
- **Carpools and Parking Pals.** Add friends, start a carpool, and invite them to share a booking. Everyone in the carpool gets the points.
- **Points and leaderboard.** Parking earns points, points earn levels, and the leaderboard ranks students.
- **Reports.** File a report about a badly parked car or an expense. Admins review reports, award or take away points, and manage lots and users.
- **The rest.** Notifications, referral codes, favorite lots, parking history, a profile with a photo and vehicle, and a dark mode.

<p align="center">
  <img src="docs/readme/slots.png" alt="Slots for one lot: nine available in green and one booked in red" width="49%">
  <img src="docs/readme/bookings.png" alt="Booking list: three paid bookings at different lots with dates and times" width="49%">
</p>
<p align="center">
  <img src="docs/readme/leaderboard.png" alt="Leaderboard: four students ranked by points and level" width="49%">
  <img src="docs/readme/history.png" alt="Parking history: the lots a student parked at, by date" width="49%">
</p>

## Run it

Needs Java 11 or newer (tested on 17). Demo mode runs on an in-memory H2 database with made-up data, so you don't need MySQL.

```bash
./mvnw -Dmaven.test.skip=true spring-boot:run -Dspring-boot.run.profiles=demo
```

Open http://localhost:8082/PeteParkingMgt and log in as `driver@example.com` / `demo123`, or `admin@example.com` / `demo123` for the admin pages. The demo data resets every time the app starts.

To use MySQL, run without the `demo` profile. It connects to `petesparkingdb` on `localhost:3306` as `DB_USERNAME` (default `root`) with `DB_PASSWORD`, both read from the environment, and `data_entry.txt` has SQL that loads the campus lots.

## How it works

```mermaid
flowchart LR
  browser["Browser"] -->|forms| ctl["Spring MVC controllers<br/>(ctl/)"]
  ctl --> svc["Services"] --> dao["Spring Data DAOs"] --> db[("MySQL<br/>(H2 in demo mode)")]
  ctl -->|model| views["JSP views<br/>in Tiles layouts"]
  job["BookingUpdater<br/>(every minute)"] --> dao
```

| Path | What it is |
|---|---|
| `src/main/java/com/petesparkingmgt/ctl/` | One controller per area: login and signup, map, parking, bookings, payments, carpools, parking pals, leaderboard, history, reports, settings, admin. |
| `service/`, `dao/`, `dto/`, `form/` | Business logic, Spring Data repositories, JPA entities and form objects. |
| `points/` | How many points a booking is worth, and the levels. |
| `components/BookingUpdater.java` | A scheduled job that marks finished bookings as expired. |
| `demo/DemoData.java`, `application-demo.properties` | Demo mode: H2 in memory, seeded with sample drivers, lots and bookings. |
| `src/main/webapp/WEB-INF/` | JSP pages (`bodyfragments/`), the shared header and sidebar (`basefragments/`), Tiles layouts and CSS. |

## Team

Built by maxfuligni, alecsabia, Sam Zola, naiaechevarria, Senator09, Alhagie Jaiteh and Aakash Jariwala. The original repo is [Petes-Parking/Petes-Parking](https://github.com/Petes-Parking/Petes-Parking).

I built the sidebar and the dark mode across the app, redid the profile page, and styled the leaderboard, parking list, history and report pages. I also worked on Parking Pals: friend requests, friend profiles and removing friends.
