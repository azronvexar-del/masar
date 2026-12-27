<p align="center"><img src="images/masar_icon.png" width="180" alt="Masar logo"></p>

# مسار | MASAR — Cairo Metro Trip Planner

![Masar app artwork](images/masar_artwork.png)

**Your Journey, Your Way.**

Plan a Cairo Metro trip in seconds: pick your start and destination stations, and see the route, where to change lines, the ticket price, and how long the ride takes — before you queue at the gate.

## What it does

- **Trip planning** — choose departure and arrival stations and get the full route.
- **Ticket price & duration** — know what the trip costs and how long it takes up front.
- **Boarding direction** — every segment tells you which terminus to ride towards, so you never take the wrong platform.
- **Instructions & fines (التعليمات والغرامات)** — riding rules and the official fines list for the three lines, in Arabic, inside the app.
- **Line map** — see the network and your interchange points at a glance.

## My role

I built the full app end to end: the station data, the route logic, and the interface.

## Tech stack

| Area | Choice |
| --- | --- |
| Framework | Flutter (Android & iOS, one codebase) |
| Language | Dart |
| Routing | Graph search (fewest stops, then fewest transfers) over all 3 lines + the Cairo University branch |
| Data | Cairo Metro station & line data, route calculation in-app |

## Getting started

```bash
git clone https://github.com/azronvexar-del/masar.git
cd masar
flutter pub get
flutter run
```

## Screenshots

| | | | |
| --- | --- | --- | --- |
| ![Metro App screen 1](screenshots/metro-1.webp) | ![Metro App screen 2](screenshots/metro-2.webp) | ![Metro App screen 3](screenshots/metro-3.webp) | ![Metro App screen 4](screenshots/metro-4.webp) |

## Author

**Ahmed M Elngar** — Junior Flutter Developer, Cairo
Portfolio: https://ahmed-m-elngar-portfolio.vercel.app/
