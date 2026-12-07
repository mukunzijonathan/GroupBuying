<p align="center">
  <img src="poster.png" alt="Guhuza capstone poster" width="100%" />
</p>

# Guhuza

Neighbourhood group buying for Rwanda — neighbours pool a product, unlock wholesale (**ikiranguzo**), pay exact francs, and pick up together.

<p align="center">
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" />
  <img alt="Dart" src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" />
  <img alt="Riverpod" src="https://img.shields.io/badge/Riverpod-3.x-0EA5E9?style=for-the-badge" />
  <img alt="Firebase" src="https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black" />
  <img alt="Firestore" src="https://img.shields.io/badge/Cloud%20Firestore-FFCA28?style=for-the-badge&logo=firebase&logoColor=black" />
  <img alt="Material 3" src="https://img.shields.io/badge/Material%203-Design-173D2E?style=for-the-badge" />
</p>

<p align="center">
  <b>Jonathan MUKUNZI</b> · Student ID <b>27132</b> · Group B · AUCA Capstone Project 36<br/>
  <a href="https://www.figma.com/design/DJqlWobPNnaZqtUaicrjTg">Figma</a> · Firebase <code>guhuza-auca</code>
</p>

---

## Demo

Full product walkthrough (~2 min) with narration + background melody.

<!-- Inline player (works on github.com once this MP4 is on the default branch). -->
<video src="submission/Guhuza-Demo-Narrated.mp4" controls width="100%" poster="screenshots/demo-thumb.jpg">
  <a href="submission/Guhuza-Demo-Narrated.mp4">
    <img src="screenshots/demo-thumb.jpg" alt="Guhuza demo video" width="100%" />
  </a>
</video>

<p align="center">
  <a href="submission/Guhuza-Demo-Narrated.mp4"><b>▶ Play demo</b></a>
  ·
  <a href="https://github.com/mukunzijonathan/GroupBuying/releases/download/v1.0.0/Guhuza-Demo-Narrated.mp4">Download MP4</a>
</p>

---

## Download

<div align="center">

<table>
<tr>
<td align="center" width="50%">

**Scan QR**

<img src="screenshots/apk-qr.png" alt="APK QR" width="160" />

<p>Opens the installable APK on your phone</p>

</td>
<td align="center" width="50%">

**Direct download**

<p>
  <a href="https://github.com/mukunzijonathan/GroupBuying/releases/download/v1.0.0/guhuza-release.apk">
    <img src="https://img.shields.io/badge/⬇️%20Download%20APK-173D2E?style=for-the-badge&logo=android&logoColor=white" alt="Download APK" />
  </a>
</p>

<p>≈56 MB · <a href="https://github.com/mukunzijonathan/GroupBuying/releases/tag/v1.0.0">Release v1.0.0</a></p>

</td>
</tr>
</table>

**Install on Android:** open the link on your phone → Download → allow “Install unknown apps” for Chrome/Files if asked → Install.

**Demo login:** `jonathan@auca.ac.rw` / `password1`

</div>

---

## Features

- **Live dilus** — commit a quantity, watch the bar fill, lock wholesale when the minimum hits before the deadline
- **Organiser + joiner** — start a dilu, notify joiners, run the pickup checklist, or join one near you
- **Exact money** — pay `quantity × wholesale`; miss the deadline and nobody is charged
- **Firebase Auth + Firestore** — email/password accounts with live deal updates
- **EN | RWA** — full English and Kinyarwanda, toggled on every main screen
- **Light | Dark** — sun / moon theme toggle on every main screen
- **Validation + states** — form checks, loading, error, and empty screens throughout
- **Figma-first** — every screen designed before built (19 screens × 4 rows)

---

## Screenshots

<div align="center">

### Core experience

<table>
  <tr>
    <td align="center" width="25%">
      <h4>Splash</h4>
      <img src="screenshots/splash.png" alt="Splash" width="180" />
      <p>Pool · Pay · Pickup</p>
    </td>
    <td align="center" width="25%">
      <h4>Onboarding</h4>
      <img src="screenshots/onboarding.png" alt="Onboarding" width="180" />
      <p>How a dilu works</p>
    </td>
    <td align="center" width="25%">
      <h4>Login</h4>
      <img src="screenshots/login.png" alt="Login" width="180" />
      <p>Firebase email / password</p>
    </td>
    <td align="center" width="25%">
      <h4>Home</h4>
      <img src="screenshots/home.png" alt="Home" width="180" />
      <p>Closing hero + near you</p>
    </td>
  </tr>
</table>

### Dilus, deals & profile

<table>
  <tr>
    <td align="center" width="25%">
      <h4>Live dilus</h4>
      <img src="screenshots/dilus.png" alt="Dilus" width="180" />
      <p>See all open deals</p>
    </td>
    <td align="center" width="25%">
      <h4>Deal detail</h4>
      <img src="screenshots/deal.png" alt="Deal" width="180" />
      <p>Commit quantity & pay exact</p>
    </td>
    <td align="center" width="25%">
      <h4>Organiser</h4>
      <img src="screenshots/organiser.png" alt="Organiser" width="180" />
      <p>Dashboard for hosts</p>
    </td>
    <td align="center" width="25%">
      <h4>You</h4>
      <img src="screenshots/profile.png" alt="Profile" width="180" />
      <p>Stats, photo, settings</p>
    </td>
  </tr>
</table>

### Dark mode & Kinyarwanda

<table>
  <tr>
    <td align="center" width="25%">
      <h4>Login dark</h4>
      <img src="screenshots/logindark.png" alt="Login dark" width="180" />
    </td>
    <td align="center" width="25%">
      <h4>Home dark</h4>
      <img src="screenshots/homedark.png" alt="Home dark" width="180" />
    </td>
    <td align="center" width="25%">
      <h4>Profile dark</h4>
      <img src="screenshots/profiledark.png" alt="Profile dark" width="180" />
    </td>
    <td align="center" width="25%">
      <h4>Onboarding RWA</h4>
      <img src="screenshots/onboarding_rw.png" alt="Onboarding Kinyarwanda" width="180" />
    </td>
  </tr>
</table>

</div>

---

## Figma coverage

Design file: [Guhuza — Group Buying](https://www.figma.com/design/DJqlWobPNnaZqtUaicrjTg)

| Section | Locale | Theme | Screens |
|---|---|---|---|
| A · English · Light | EN | Light | 19 / 19 |
| B · Kinyarwanda · Light | RWA | Light | 19 / 19 |
| C · English · Dark | EN | Dark | 19 / 19 |
| D · Kinyarwanda · Dark | RWA | Dark | 19 / 19 |

Screens: Splash → Onboarding 1–3 → Sign up → Login → Home (joiner) → See all → Dilu → Create → Activity → Pickup → Notifications → Home (organiser) → Dilu organiser → Profile → Settings → Password → Log out.

---

## Architecture

Feature-driven Flutter app with a backend interface so Firebase and the in-memory demo share one API.

| Layer | Responsibility | Where |
|---|---|---|
| **Models** | `AppUser`, `Deal`, `Commitment`, `AppNotice` | `lib/data/models.dart` |
| **Backend** | Auth, deals, join/pay/collect, notices | `lib/data/backend.dart` (`FirebaseBackend` / `MemoryBackend`) |
| **Providers** | Riverpod auth, locale, theme, streams | `lib/app/providers.dart` |
| **Features** | Screens by flow | `lib/features/*` |
| **UI kit** | Buttons, deal cards, tab bar, top tools | `lib/widgets/ui.dart` |
| **Theme / L10n** | Forest–clay–cream system, `S` strings | `lib/app/theme.dart`, `lib/app/l10n.dart` |
| **Routing** | go_router + shell tabs | `lib/app/router.dart` |

### Data flow

1. UI watches Riverpod providers (`authStateProvider`, `dealsProvider`, …).
2. Actions call `GuhuzaBackend` (join, create, pay, collect, notify).
3. `FirebaseBackend` writes Auth + Firestore; streams push live UI updates.
4. If Firebase init fails, `MemoryBackend` keeps the same flows for offline demos.

```mermaid
flowchart LR
  UI[Flutter UI] --> RP[Riverpod]
  RP --> BE[GuhuzaBackend]
  BE --> FA[Firebase Auth]
  BE --> FS[Cloud Firestore]
  BE --> MEM[MemoryBackend fallback]
```

---

## Tech stack

| Category | Tools |
|---|---|
| Framework | Flutter 3.47+ / Dart 3.13+ |
| State | Riverpod 3.x |
| Routing | go_router |
| Auth | Firebase Auth (email/password) |
| Database | Cloud Firestore (live snapshots) |
| UI | Material 3, Google Fonts (Plus Jakarta Sans) |
| Other | shared_preferences, intl, uuid, image_picker |

---

## Folder structure

```
lib/
├── main.dart
├── firebase_options.dart
├── app/
│   ├── app.dart
│   ├── router.dart
│   ├── providers.dart
│   ├── theme.dart
│   └── l10n.dart
├── data/
│   ├── models.dart
│   └── backend.dart          # FirebaseBackend + MemoryBackend
├── features/
│   ├── splash.dart
│   ├── onboarding.dart
│   ├── auth.dart
│   ├── shell.dart
│   ├── home.dart
│   ├── deals.dart
│   ├── activity.dart
│   ├── profile.dart
│   └── settings.dart
└── widgets/
    └── ui.dart
```

---

## Getting started

### Prerequisites

- Flutter SDK ≥ 3.8
- Android Studio / Xcode (for device or emulator)
- Firebase project `guhuza-auca` (already linked in this repo)

### Run

```bash
git clone https://github.com/mukunzijonathan/GroupBuying.git
cd GroupBuying
flutter pub get
flutter run
```

### Demo account

| Field | Value |
|---|---|
| Email | `jonathan@auca.ac.rw` |
| Password | `password1` |

Or create a new account from **Sign up**.

### Firebase setup (configs are gitignored)

Real Firebase keys stay **out of git**. Copy the examples, then fill them with FlutterFire:

```bash
cp lib/firebase_options.dart.example lib/firebase_options.dart
cp android/app/google-services.json.example android/app/google-services.json
cp ios/Runner/GoogleService-Info.plist.example ios/Runner/GoogleService-Info.plist

dart pub global activate flutterfire_cli
flutterfire configure --project=guhuza-auca
```

- Console: [`guhuza-auca`](https://console.firebase.google.com/project/guhuza-auca/overview)
- Auth: Email/Password
- Firestore rules: `firestore.rules` (committed)

Without local Firebase files the app falls back to the in-memory demo backend.

### Release APK

```bash
flutter build apk --release
cp build/app/outputs/flutter-apk/app-release.apk release/guhuza-release.apk
```

---

## Product rules (capstone)

1. Joiner commits a quantity — nobody pays yet.
2. If `currentQty ≥ minQty` before the deadline → deal **locks**; each joiner owes `qty × wholesale`.
3. If the deadline passes first → deal **cancels**; nobody is charged.
4. Organiser ticks people off at pickup; paid / collected flags live on each commitment.

---

## Testing

```bash
flutter test
flutter analyze
```

Smoke test covers the splash brand mark. Manual pass: sign up → create dilu → join from a second account → lock → pickup checklist.

---

## Design system

- **Forest** `#173D2E` — primary / brand
- **Clay** `#E4572E` — accent / create FAB
- **Gold** `#D4A017` — urgency / save badges
- **Cream** `#F7F3EC` — light canvas
- **Typography** — Plus Jakarta Sans
- EN | RWA and sun | moon always available via `TopTools`

---

## Author

**Jonathan MUKUNZI** · AUCA · Capstone Project 36 — Group Buying (Guhuza)

Questions: `jonathan.mukunzi@auca.ac.rw`
