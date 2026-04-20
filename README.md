# 🏛️ Grand Egyptian Museum App

![Flutter](https://img.shields.io/badge/Flutter-3.x-blue)
![Firebase](https://img.shields.io/badge/Firebase-Enabled-orange)
![Platform](https://img.shields.io/badge/Platform-Android-green)

A Flutter mobile application for exploring the Grand Egyptian Museum experience through a modern, dark-themed interface inspired by museum identity and visitor journeys.

---

## Overview

The app helps users explore museum content and services, including:
- Authentication
- Home sections with featured museum content
- Events and event details
- Artifacts and artifact details
- Learn & Education
- Food & Dining
- Donation flow
- About museum section
- Visit plans
- Booking flow
- User profile

---

## Features

### Authentication
- Sign up
- Login
- Logout
- Firebase Authentication integration

### Home Experience
- Hero section
- Upcoming events preview
- Artifacts preview
- Learn & Education section
- Food & Dining section
- Donation section
- About museum section

### Events
- Featured event
- Events list
- Event details screen

### Artifacts
- Artifacts preview on home
- Artifacts list screen
- Artifact details screen
- Dynamic API integration

### Learn & Education
- Hieroglyphs Basics
- Virtual Tours
- Egyptian Civilization

### Food & Dining
- Featured food items
- Food exploration UI

### Donation
- Multi-step contribution flow
- Info
- Amount
- Payment
- Confirmation

### Plans & Booking
- Visit plans screen
- Booking flow
- Ticket selection
- Booking summary

### Profile
- User profile
- Edit profile
- My bookings
- My donations

---

## Architecture

The project follows:

- MVC Architecture
- Provider for state management
- Firebase Authentication
- Cloud Firestore
- Dio for API/network layer
- Component-based UI

---

## Tech Stack

- Flutter
- Dart
- Provider
- Firebase Core
- Firebase Auth
- Cloud Firestore
- Dio
- CachedNetworkImage
- Google Fonts
- Flutter SVG
- Intl

---

## Project Structure

```text
lib
│
├── core
├── controllers
├── firebase
├── models
├── services
├── views
├── widgets
└── main.dart
```

---
## Screenshots

### Onboarding
![Onboarding](screenshots/onboarding.png)

### Home
![Home](screenshots/home.png)

### Events
![Events](screenshots/events.png)

### Artifacts
![Artifacts](screenshots/artifacts.png)

### Learn
![Learn](screenshots/learn.png)

### Food
![Food](screenshots/food.png)

### Donation
![Donation](screenshots/donation.png)

### Booking
![Booking](screenshots/booking.png)

### Profile
![Profile](screenshots/profile.png)

---

## Getting Started

To run the project locally:

```bash
git clone https://github.com/AhmedGodaWa/gem_museum_app.git
cd gem_museum_app
flutter pub get
flutter run
```

---

## Future Improvements

- Payment gateway integration (Stripe / Paymob)
- Push notifications
- Offline caching
- Admin dashboard
- Search & filtering

---

## Author

Ahmed Goda

- GitHub: https://github.com/AhmedGodaWa

---


## License

This project is licensed under the MIT License.
