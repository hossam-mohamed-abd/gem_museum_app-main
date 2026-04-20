# Gem Museum App — Project Structure Guide

This document provides a complete, team-friendly overview of the repository layout, responsibilities, and workflow.

---

## 1) Repository Layout (High Level)

```text
.
├── android/
├── assets/
├── ios/
├── lib/
├── screenshots/
├── test/
├── docs/
├── README.md
├── LICENSE
├── pubspec.yaml
├── pubspec.lock
├── analysis_options.yaml
└── firebase.json
```

---

## 2) 📁 Folder-by-Folder Breakdown

### 📁 `android/`
Android-specific Flutter host project.

- 📄 `build.gradle.kts` — Android build configuration.
- 📄 `settings.gradle.kts` — Android module registration and plugin setup.
- 📄 `gradle.properties` — Gradle runtime/build flags.
- 📁 `app/src/` — Android app source and generated build entry points.
- 📁 `gradle/wrapper/` — Gradle wrapper binaries/config.

### 📁 `ios/`
iOS-specific Flutter host project.

- 📁 `Runner/` — iOS app target files (assets, plist, storyboard, app delegate integration).
- 📁 `Runner.xcodeproj/` and `Runner.xcworkspace/` — Xcode project/workspace configs.
- 📁 `Flutter/` — Generated Flutter iOS integration files.
- 📁 `RunnerTests/` — iOS unit test target scaffold.

### 📁 `assets/`
Static resources consumed by the Flutter application.

- 📁 `data/` — JSON/mock/static content bundles.
- 📁 `images/` — App imagery grouped by feature area:
  - `civilization/`
  - `donate/`
  - `food/`
  - `tours/`

### 📁 `lib/`
Primary application source code (Dart/Flutter).

#### 📁 `lib/core/`
Cross-cutting infrastructure and configuration.
- 📁 `constants/` — Shared constants (e.g., menu metadata).
- 📁 `network/` — API client setup (`dio_client.dart`).
- 📁 `routes/` — Route names + route generation.
- 📁 `theme/` — Global theme and styling.
- 📁 `utils/` — Utilities (validation, auth guards, error mapping).

#### 📁 `lib/controllers/`
State and interaction logic for feature domains.
- Auth, Home, Artifacts, Events, Booking, Donation, Profile, and Learn/Hieroglyph domains.

#### 📁 `lib/models/`
Application data models.
- Includes artifact, event, booking, plan, tour, donation, food, and user-facing entity models.

#### 📁 `lib/services/`
Business/data access services.
- Auth service, museum content service, and learn-content service wrappers.

#### 📁 `lib/views/`
Screen-level UI by feature module.
- `auth/`, `home/`, `events/`, `artifacts/`, `learn/`, `food/`, `donate/`, `plans/`, `profile/`, `splash/`.

#### 📁 `lib/widgets/`
Reusable UI components.
- `form/` — Inputs/sheets.
- `layout/` — Shared layout containers.
- `navigation/` — Floating menu/navigation components.
- `skeleton/` — Loading placeholder widgets.

#### 📁 `lib/firebase/`
Firebase generated/options config.
- 📄 `firebase_options.dart` — Platform-specific Firebase bootstrap options.

#### 📄 `lib/main.dart`
Flutter application entry point.

### 📁 `screenshots/`
README-ready screenshots for major app screens and user flows.

### 📁 `test/`
Flutter test suite.

- 📄 `widget_test.dart` — Baseline widget test scaffold.

### 📁 `docs/`
Documentation hub (added for project clarity).

- 📁 `srs/` — Software Requirements Specification structure.
- 📁 `designs/` — UI/UX documentation area.
- 📁 `architecture/` — Architecture notes and diagrams.
- 📁 `api/` — API/service contracts and references.
- 📁 `guides/` — Team onboarding and process guides.
- 📄 `project-structure.md` — This repository map and workflow guide.

---

## 3) 📄 Important Root Files and Roles

- 📄 `README.md` — Product overview, features, setup instructions, screenshots.
- 📄 `pubspec.yaml` — Flutter dependencies, assets registration, and project metadata.
- 📄 `pubspec.lock` — Dependency lockfile for reproducible installs.
- 📄 `analysis_options.yaml` — Dart static-analysis and linting rules.
- 📄 `firebase.json` — Firebase project/service configuration.
- 📄 `LICENSE` — MIT license terms.
- 📄 `.gitignore` — Git exclusions for generated/build/system artifacts.

---

## 4) Feature-to-Code Responsibility Map

- **Authentication**
  - `lib/views/auth/`, `lib/controllers/auth_controller.dart`, `lib/services/auth_service.dart`
- **Home Aggregation**
  - `lib/views/home/`, `lib/controllers/home_controller.dart`
- **Artifacts**
  - `lib/views/artifacts/`, `lib/controllers/artifacts_controller.dart`, `lib/models/artifact_model.dart`
- **Events**
  - `lib/views/events/`, `lib/controllers/events_controller.dart`, `lib/models/event_model.dart`
- **Learn/Education**
  - `lib/views/learn/`, `lib/controllers/hieroglyph_controller.dart`, `lib/services/hieroglyph_service.dart`
- **Food**
  - `lib/views/food/`, `lib/models/food_item_model.dart`, `lib/models/food_place_model.dart`
- **Plans/Booking**
  - `lib/views/plans/`, `lib/controllers/booking_controller.dart`, `lib/models/booking_model.dart`
- **Donations**
  - `lib/views/donate/`, `lib/controllers/donation_controller.dart`, `lib/models/donation_model.dart`
- **Profile**
  - `lib/views/profile/`, `lib/controllers/profile_controller.dart`

---

## 5) Overall Project Workflow

### A. Runtime Flow
1. App starts from `lib/main.dart`.
2. Core app theme/routes/network are initialized from `lib/core/`.
3. Views render UI and interact with controllers.
4. Controllers coordinate state and call services.
5. Services fetch/persist data and map responses into models.
6. Widgets provide reusable UI building blocks across multiple views.

### B. Team Development Flow
1. Add/update models in `lib/models/` for new data contracts.
2. Implement data operations in `lib/services/`.
3. Add state/interaction logic in `lib/controllers/`.
4. Build screens in `lib/views/` and reusable pieces in `lib/widgets/`.
5. Register navigation updates under `lib/core/routes/`.
6. Document requirements/design/architecture updates inside `docs/`.

### C. Documentation Flow
- Put requirement-level updates in `docs/srs/`.
- Put UI/UX assets and screen behavior references in `docs/designs/`.
- Put technical system decisions in `docs/architecture/`.
- Put integration contracts in `docs/api/`.
- Put onboarding and process documents in `docs/guides/`.

---

## 6) Suggested Next Documentation Additions

- Add screen-by-screen UX specifications under `docs/designs/`.
- Add sequence/component diagrams under `docs/architecture/`.
- Add API request/response samples under `docs/api/`.
- Add release, QA, and onboarding checklists under `docs/guides/`.

