# Sellah | صلة

**A collaborative graduation project — Donation Management Mobile Application**

Sellah is an academic mobile application designed to connect donors with charitable organizations and streamline the process of requesting, offering, and coordinating in-kind donations.

![Sellah mobile application](docs/screenshots/application-cover.png)

## Overview

The project addresses the need for a clearer, more accessible donation process. It explores how a mobile application can help individuals offer unused items and charitable organizations communicate their needs, coordinate donations, and manage requests.

The original study focused on the southern region of Saudi Arabia and was designed for individual donors and charitable organizations.

## Features

- Separate donor and charity interfaces
- Email/password authentication and user profiles
- Donation listings, requests, and submission workflows
- Donation history and tracking interfaces
- Image selection and upload
- Arabic and English localization
- Firebase messaging and local notification receiving components

The source is an academic prototype, not a deployed or certified donation service. Some screens are demonstrative, and outbound push messaging requires a trusted backend.

## Technology stack

| Area | Technology |
| --- | --- |
| Application | Flutter, Dart |
| State management and navigation | GetX |
| Authentication | Firebase Authentication |
| Data storage | Cloud Firestore |
| File storage | Firebase Storage |
| Notifications | Firebase Cloud Messaging, Flutter Local Notifications |
| Local preferences | SharedPreferences |
| System design | Use cases, activity diagrams, ERD |
| Development methodology | Waterfall |

## System design

The project covered requirements analysis, system design, implementation and evaluation. The conceptual relational model documents the academic design, while the application uses Firebase.

| Design artifact | Preview |
| --- | --- |
| Use cases | [View diagram](docs/design/use-cases.png) |
| Activity diagram | [View diagram](docs/design/activity-diagram.png) |
| Entity–relationship diagram | [View ERD](docs/design/erd.png) |
| Conceptual database structure | [View model](docs/design/conceptual-database.png) |

## Application interface

![Login interface from the original presentation](docs/screenshots/login.png)

## My contributions

- Researched project feasibility and gathered evidence supporting the need for the proposed solution.
- Prepared system analysis and design diagrams.
- Contributed to application interface design and personally designed several screens.
- Participated in the application development and coding with the team.
- Co-presented the final graduation project with the team.

## Project structure

```text
lib/
  core/          Models, local storage and shared widgets
  features/      Authentication, donor, charity and other screens
  helpers/       Supporting application utilities
  localization/  Arabic and English translations
  services/      Firebase-facing application services
  theme/         Application styling
  utill/         Shared constants and styles
assets/          Project images and fonts
docs/            Selected diagrams and interface previews
test/            Focused regression test
```

## Getting started

To run the application locally, configure a dedicated Firebase test project.

1. Install a compatible Flutter SDK (Dart 3.5.2 or later, with Flutter 3.24 or later).
2. Create your own Firebase test project and register an Android app using the application ID defined in `android/app/build.gradle`.
3. Enable Email/Password authentication, Cloud Firestore and Cloud Storage. Configure restrictive access rules before using these services.
4. Download the Android configuration from your own Firebase project and place it in `android/app/google-services.json`. Never place service-account private keys inside the mobile project.
5. Run:

```bash
flutter pub get
flutter run
```

The setup has not been runtime-verified. Use test data only; do not connect to a production Firebase project.

See [SECURITY.md](SECURITY.md) for technical security requirements.

## Project credit

Sellah was developed as a collaborative undergraduate graduation project at the University of Bisha in 2025. To respect the privacy of the team members, their names have been omitted from this repository. This repository showcases the collective project while highlighting my individual contributions.

The included Exo fonts are distributed under the [SIL Open Font License](assets/fonts/OFL.txt).
