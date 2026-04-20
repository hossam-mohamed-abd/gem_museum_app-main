# Gem Museum App — Project Structure Guide (MVC)

This guide explains **every main folder and file group** in the repository using plain language for people who are new to Flutter.

> **Project architecture:** This app is built with **MVC (Model–View–Controller)**.
>
> - **Model** = data shapes (`lib/models`) like Event, Artifact, Booking.
> - **View** = UI screens/widgets (`lib/views`, `lib/widgets`).
> - **Controller** = state + user interaction logic (`lib/controllers`).
> - **Services** support controllers by talking to APIs/Firebase (`lib/services`).

---

## 1) Quick Start: How Flutter Projects Are Organized

A Flutter app usually has:

- Platform folders (`android/`, `ios/`) for native app packaging.
- `lib/` where almost all Dart code lives.
- `assets/` for images/static data.
- `test/` for automated tests.
- `pubspec.yaml` for dependencies and asset registration.

In this project, that standard structure is followed, then expanded with MVC modules.

---

## 2) Repository Root (Top-Level) — What Each Item Means

```text
.
├── android/                 # Android native project files
├── ios/                     # iOS native project files
├── assets/                  # Images + local JSON/static data
├── lib/                     # Main Flutter application code (MVC)
├── test/                    # Automated tests
├── docs/                    # Product + technical documentation
├── screenshots/             # App screenshots used in docs/README
├── pubspec.yaml             # Dependencies, assets, metadata
├── pubspec.lock             # Locked dependency versions
├── analysis_options.yaml    # Lint/static analysis rules
├── firebase.json            # Firebase tooling config
├── README.md                # Project overview and setup
└── LICENSE                  # MIT license
```

### Root files in practical terms

- `pubspec.yaml`: The **first file to check** when adding packages/images/fonts.
- `analysis_options.yaml`: Controls code-quality rules surfaced by `flutter analyze`.
- `firebase.json`: Used by Firebase CLI/deployment workflows.
- `README.md`: High-level feature and setup guide.

---

## 3) `lib/` — Full MVC Codebase Breakdown

## 3.1 App entry point

- `lib/main.dart`
  - Starts the app, initializes Firebase, and mounts the root widget.
  - Registers providers/controllers used throughout the app.
  - Applies theme and route generator.

---

## 3.2 `lib/core/` (Shared Infrastructure)

These files are cross-cutting and used by many features.

### `lib/core/constants/`
- `menu_items.dart` — Central definition for floating menu items/icons/routes.

### `lib/core/network/`
- `dio_client.dart` — Shared Dio HTTP client setup (base behavior for API calls).

### `lib/core/routes/`
- `app_routes.dart` — Route name constants (single source of truth for navigation strings).
- `route_generator.dart` — Maps route names to actual screens.

### `lib/core/theme/`
- `app_theme.dart` — Global color palette, text styles, visual theme.

### `lib/core/utils/`
- `auth_guard.dart` — Helpers to protect screens that require sign-in.
- `firebase_error_mapper.dart` — Converts Firebase errors into user-friendly text.
- `validators.dart` — Form validation helpers (email/password/etc.).

---

## 3.3 `lib/models/` (MVC: Model layer)

Each file defines a data structure used by UI/controllers/services.

- `artifact_model.dart` — Artifact entity and mapping.
- `event_model.dart` — Event data model.
- `booking_model.dart` — Booking request/record model.
- `donation_model.dart` — Donation data model.
- `hieroglyph_model.dart` — Learn module symbol/item model.
- `civilization_model.dart` — Civilization content model.
- `tour_model.dart` — Tour item model.
- `plan_model.dart` — Visit plan/ticket planning model.
- `food_item_model.dart` — Food item model.
- `food_place_model.dart` — Food place/restaurant model.
- `menu_item_model.dart` — Generic menu model used by navigation components.

> In MVC terms: models should stay UI-agnostic and represent clean data contracts.

---

## 3.4 `lib/services/` (Data/business access layer)

Services isolate external communication and data retrieval.

- `auth_service.dart` — Firebase Auth operations (login, signup, logout, user access).
- `museum_service.dart` — Museum APIs/content fetching (events/artifacts and related data).
- `hieroglyph_service.dart` — Learn/hieroglyph content loading (including local JSON usage).

> Controllers call services, not the UI directly.

---

## 3.5 `lib/controllers/` (MVC: Controller layer)

Controllers hold screen state, validation triggers, async loading, and user action handling.

- `auth_controller.dart` — Auth flow coordination.
- `home_controller.dart` — Home screen section data orchestration.
- `events_controller.dart` — Events listing + featured/event state.
- `artifacts_controller.dart` — Artifact list/detail retrieval and state.
- `hieroglyph_controller.dart` — Learn/hieroglyph interactions.
- `booking_controller.dart` — Booking/ticket selection logic.
- `donation_controller.dart` — Multi-step donation state machine.
- `profile_controller.dart` — Profile data, donations/bookings view state.

> Controller responsibility rule: **UI events in, prepared state out**.

---

## 3.6 `lib/views/` (MVC: View layer)

Views are user-facing screens and their feature-local widgets.

### `lib/views/auth/`
- Screens: `login_screen.dart`, `register_screen.dart`, `auth_gate.dart`
- Widgets: `widgets/login_form.dart`, `widgets/register_form.dart`
- Purpose: authentication UI and session gate behavior.

### `lib/views/splash/`
- `splash_screen.dart` — Initial launch/loading screen.

### `lib/views/home/`
- `home_screen.dart` plus:
  - `sections/` (`hero_section.dart`, `events_section.dart`, `artifacts_section.dart`, `learn_section.dart`, `food_section.dart`, `donate_section.dart`, `about_section.dart`, `footer_signature.dart`)
  - `widgets/` (`section_title.dart`, `collection_card.dart`, `home_content_container.dart`)
- Purpose: landing page composed from reusable sections.

### `lib/views/events/`
- Screens: `events_screen.dart`, `event_details_screen.dart`
- Widgets: `widgets/event_card.dart`, `featured_event_card.dart`, `events_grid_card.dart`

### `lib/views/artifacts/`
- Screens: `artifacts_screen.dart`, `artifacts_details_screen.dart`
- Widgets: `widgets/artifact_card.dart`, `featured_artifact_card.dart`, `artifacts_grid_card.dart`

### `lib/views/learn/`
- Root: `learn_screen.dart`, `widgets/learn_card.dart`
- Sub-features:
  - `hieroglyphs/` (`hieroglyphs_screen.dart`, details sheet + cards)
  - `tours/` (`tours_screen.dart`, `tour_details_screen.dart`, data + widgets)
  - `civilization/` (`civilization_screen.dart`, details screen, data + card widget)

### `lib/views/food/`
- Screens: `food_screen.dart`, `food_details_screen.dart`
- Data: `data/food_data.dart`
- Widgets: `widgets/food_card.dart`

### `lib/views/donate/`
- Screen: `donate_screen.dart`
- Widgets implement multi-step flow:
  - `donate_info_step.dart`
  - `donate_amount_step.dart`
  - `donate_payment_step.dart`
  - `donate_confirm_step.dart`
  - Support UI (`donate_hero.dart`, `donate_impact_card.dart`, `donate_stat_circle.dart`, `donate_restoration_section.dart`, `donate_stepper.dart`, `thank_you_sheet.dart`)

### `lib/views/plans/`
- Screens: `plans_screen.dart`, `booking_screen.dart`, `my_bookings_screen.dart`
- Widgets: booking and plan cards, counters, summary/info sections.

### `lib/views/profile/`
- Screens: `account_screen.dart`, `my_donations_screen.dart`
- Widgets: profile header/menu item/donation card.

---

## 3.7 `lib/widgets/` (Reusable shared UI)

Unlike `lib/views/**/widgets`, these are shared across multiple modules.

- `layout/main_layout.dart` — Common app shell/layout wrapper.
- `navigation/*` — Floating menu system (button, overlay, items, close button, layout).
- `form/*` — Shared form widgets like text fields + login-required sheet.
- `skeleton/skeleton_card.dart` — Generic loading placeholder card.

---

## 3.8 `lib/firebase/`

- `firebase_options.dart` — Generated Firebase configuration per platform.

---

## 4) `assets/` — Non-code resources

### `assets/images/`
Visual assets used by screens (logos, backgrounds, hero images, event images, etc.).

### `assets/data/`
- `hieroglyphs_dataset_700.json` — Local dataset powering learn/hieroglyph features.

---

## 5) Other Important Folders

### `docs/`
Project documentation hub:
- `docs/README.md` (docs index)
- `docs/srs/*` (requirements)
- `docs/architecture/README.md`
- `docs/api/README.md`
- `docs/designs/README.md`
- `docs/guides/README.md`
- `docs/project-structure.md` (this file)

### `test/`
- `test/widget_test.dart` — Base widget test scaffold.

### `screenshots/`
Reference screenshots for README and documentation.

### `android/` + `ios/`
Native wrappers used by Flutter for packaging and platform integration.

---

## 6) MVC Data and Action Flow (High-level)

For almost every feature, the flow is:

1. User interacts with a **View** (presses button, opens screen, submits form).
2. View calls a method in a **Controller**.
3. Controller validates/prepares data, then calls a **Service**.
4. Service loads/saves data (Firebase/API/local JSON).
5. Service returns model-shaped data (**Model** objects).
6. Controller updates state and notifies UI.
7. View rebuilds and displays new result.

This is the core pattern you should preserve when adding or changing features.

---

## 7) Where to Modify Code (Practical Cheat Sheet)

- Add a new screen: `lib/views/<feature>/...`
- Add screen state/action handling: `lib/controllers/<feature>_controller.dart`
- Add new data shape: `lib/models/...`
- Add API/Firebase call: `lib/services/...`
- Add route: `lib/core/routes/app_routes.dart` + `route_generator.dart`
- Add globally reusable widget: `lib/widgets/...`
- Add feature-local widget: `lib/views/<feature>/widgets/...`
- Add static image/data: `assets/images` or `assets/data` + register in `pubspec.yaml` if needed

---

## 8) For the Next Document (Detailed Click-by-Click Flow)

You mentioned you will create another file describing full interaction flow ("if user clicks X, Y happens").

Recommended location and format:

- File path suggestion: `docs/architecture/project-flow.md`
- Suggested sections:
  1. App launch flow (Splash → Auth gate → Home)
  2. Navigation map (all routes and entry points)
  3. Per-feature sequence flows (Events, Artifacts, Learn, Food, Donate, Plans, Profile)
  4. Controller methods called per button/action
  5. Error/empty/loading states per screen
  6. Authentication-required actions and guard behavior

This `project-structure.md` explains **where code lives**; the next file should explain **how runtime behavior moves between those files**.
