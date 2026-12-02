# SiteShinn (စိုက်ရှင်း)

A bilingual (**Burmese / English**) offline-first **Group Expense Split & Personal Wallet** Android application built with Flutter by **[NexaDevMyanmar](https://www.nexadevmyanmar.com/)**.

---

## Features

- **Group Expense Splits**
  - Track shared household or team expenses with equal or participant-specific splits.
  - Record **Member Advances (`ကြိုပေးငွေ`)** for pre-payments, common fund treasurers, or mid-cycle repayments — automatically factored into **Settle Up** without inflating total group spending or category charts.
  - Minimum-transfer settlement engine (*Who Pays Whom*), custom or auto-formatted settled cycle names (`accountName- MM-DD to MM-DD`), and settled transfer payment tracking (`Paid`).
  - Shareable 6-character **Group Invite Codes** so members can join from their own devices and log expenses directly.

- **Personal Wallet Ledger**
  - Private personal income & expense tracking with opening balance support.
  - Flexible date range filters defaulting to a rolling **Last 30 Days** window ending today, plus **Last 7 Days**, **This Month**, **All Time**, and custom range pickers.

- **Analytics & Interactive Charts**
  - Powered by `fl_chart`: **Paid vs Fair Share** grouped bars, interactive **Spending by Category** donut charts, **Daily Spending / Income Trends**, and **Spending Across Cycles** comparisons.

- **Cloud Sync & Offline-First Architecture**
  - **Firebase Auth** (Google Sign-In + Email/Password) & **Cloud Firestore** real-time multi-device sync.
  - Automatic bidirectional sync: offline guest accounts auto-upload upon signing in, logged-in cloud data mirrors to local **SQLite** for offline fallback and optional post-logout offline access, and offline edits queue cleanly without blocking the UI.

- **PDF & Excel Exports**
  - Generate native Android **PDF** reports (supporting Zawgyi/Unicode Burmese typography via WebView/Android PDF rendering) and **`.xlsx` Excel** workbooks with both **Share** and **Save to Device** (+ one-tap **Open**).

- **Reminders & In-App Updates**
  - Customizable multi-time daily **Alarm / Notification** reminders with custom MP3 audio picker.
  - Built-in Play Store-free **In-App Updater** via Firestore `app_config/android` and split-per-ABI GitHub Releases APKs (`arm64-v8a`, `armeabi-v7a`, `x86_64`), with pre-download install permission checks, auto-resume, and local APK caching.

- **Bilingual UI & User Guide**
  - Instant **Burmese (`မြန်မာ`) / English (`EN`)** switching and **Light / Dark / System** theme modes styled with SiteShinn's Cobalt Blue & Gold palette.

---

## Tech Stack

- **Framework:** Flutter (Material 3)
- **State Management:** Riverpod (`flutter_riverpod`)
- **Local Storage:** SQLite (`sqflite`) & `shared_preferences`
- **Cloud Backend:** Firebase Core, Firebase Auth, Cloud Firestore, Google Sign-In
- **Charts & Exports:** `fl_chart`, `excel`, native Android WebView/PdfDocument channel
- **Notifications & Alarms:** `flutter_local_notifications`, Kotlin `AlarmScheduler` & `AlarmPlaybackService`

---

## Getting Started

1. **Install dependencies**
   ```bash
   flutter pub get
   ```

2. **Firebase configuration (optional for local-only builds)**
   - Place your `google-services.json` in `android/app/` for Firebase Auth & Cloud Firestore sync.
   - Deploy `firebase/firestore.rules` to your Firestore project.

3. **Run static analysis & tests**
   ```bash
   flutter analyze
   flutter test
   ```

4. **Build split release APKs**
   ```bash
   flutter build apk --release --split-per-abi
   ```

---

## Developer

Developed and maintained by **NexaDevMyanmar**  
Website: [https://www.nexadevmyanmar.com/](https://www.nexadevmyanmar.com/)
