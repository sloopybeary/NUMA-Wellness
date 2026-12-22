# NUMA – New Mind Aura

**A new aura for your mind.**

NUMA is an Android mental wellness app for university students. It helps students track their mood, reflect through journaling, relax with guided breathing, monitor sleep and reach support resources, all in one calm, stigma-free space.

<p align="center">
  <img src="docs/numa-demo.gif" alt="NUMA app walkthrough" width="280">
</p>

Built with **Flutter** and **Dart**, with **Appwrite Cloud** for authentication and database storage.

> Developed as a group project for **BIT 34103 Mobile Application Development**, Faculty of Computer Science and Information Technology (FSKTM), Universiti Tun Hussein Onn Malaysia (UTHM).

---

## Screenshots

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/03-home.png" width="200"><br><sub><b>Home</b></sub></td>
    <td align="center"><img src="docs/screenshots/02-mood-check-in.png" width="200"><br><sub><b>Mood Check-in</b></sub></td>
    <td align="center"><img src="docs/screenshots/04-grounding-toolkit.png" width="200"><br><sub><b>Grounding Toolkit</b></sub></td>
    <td align="center"><img src="docs/screenshots/05-sleep-tracker.png" width="200"><br><sub><b>Sleep Tracker</b></sub></td>
  </tr>
</table>

<details>
<summary><b>See more screens</b> (click to expand)</summary>
<br>

<table>
  <tr>
    <td align="center"><img src="docs/screenshots/01-onboarding.png" width="200"><br><sub><b>Onboarding</b></sub></td>
    <td align="center"><img src="docs/screenshots/11-avatar.png" width="200"><br><sub><b>Avatar Creator</b></sub></td>
    <td align="center"><img src="docs/screenshots/09-journal.png" width="200"><br><sub><b>Emotion Journal</b></sub></td>
    <td align="center"><img src="docs/screenshots/10-community.png" width="200"><br><sub><b>Community Feed</b></sub></td>
  </tr>
  <tr>
    <td align="center"><img src="docs/screenshots/07-insights.png" width="200"><br><sub><b>Insights Dashboard</b></sub></td>
    <td align="center"><img src="docs/screenshots/08-habits.png" width="200"><br><sub><b>Habit Tracking</b></sub></td>
    <td align="center"><img src="docs/screenshots/06-numa-plus.png" width="200"><br><sub><b>NUMA Plus</b></sub></td>
    <td align="center"><img src="docs/screenshots/12-settings-dark-mode.png" width="200"><br><sub><b>Settings &amp; Dark Mode</b></sub></td>
  </tr>
</table>

</details>

---

## Features

| Module | What it does |
|---|---|
| Authentication | Email login and sign up, Google login and guest access (Appwrite Auth) |
| Onboarding and avatar | Preference setup and avatar personalisation |
| Daily Mood Check-in | Quick daily mood logging |
| Emotion Journal | Private journal with mood tags and writing prompts |
| Grounding Toolkit | Guided breathing, meditation timer and relaxing music |
| Mindful Walk | Step counter for short mindful walks |
| Sleep Tracker | Sleep logging with a weekly overview and wind-down routine |
| Gratitude and Wins | Log daily gratitude and small wins |
| Music | Mood-based playlists that open in Spotify |
| Community | Community feed, comments and chat |
| Safety Net | Quick access to helplines and support resources |
| Insights Dashboard | Mood, sleep and habit trends |
| NUMA Plus | Premium tier with advanced insights and a mock payment flow |
| Reminders | Local notification reminders |

---

## Tech Stack

| Layer | Technology |
|---|---|
| Mobile framework | Flutter |
| Language | Dart |
| Backend | Appwrite Cloud (Auth, Database, Functions) |
| Local storage | SharedPreferences |
| Media and animation | Lottie, flutter_animate, just_audio |
| Integrations | Spotify (playlist redirection), url_launcher, local notifications |
| Supporting services | Node.js (`backend/wellness-api`), Appwrite Functions (`appwrite/functions`) |

---

## Project Structure

```text
lib/
├── constants/    # App-wide constants
├── models/       # Data models
├── screens/      # UI screens (mood, journal, sleep, community, insights, ...)
├── services/     # Appwrite, auth, music and local data services
├── theme/        # Colours, typography and light/dark themes
├── widgets/      # Reusable UI components
└── main.dart     # App entry point
assets/           # Logo, animations and in-app relaxation music
appwrite/         # Appwrite cloud functions
backend/          # Node.js wellness API
```

---

## App Flow

```text
Splash → Login / Sign Up / Guest → Onboarding → Main Dashboard
                                                  ├── Mood Tracker
                                                  ├── Journal
                                                  ├── Breathing / Timer
                                                  ├── Sleep Tracker
                                                  ├── Gratitude
                                                  ├── Music → Spotify
                                                  ├── Community Feed / Chat
                                                  ├── Safety Net
                                                  └── Insights → NUMA Plus
```

---

## Getting Started

**Requirements:** Flutter SDK (Dart 3.10 or later), Android Studio or VS Code, and an Appwrite Cloud project.

```bash
git clone <this-repo-url>
cd NUMA-Wellness
flutter pub get
```

Set your Appwrite endpoint and project ID in `lib/services/appwrite_constants.dart`, then run:

```bash
flutter run
```

To build a release APK:

```bash
flutter build apk --release
```

Server-side code (`backend/` and `appwrite/functions/`) reads `APPWRITE_API_KEY` and other secrets from environment variables. No keys are stored in this repository.

---

## Team

- Aidilynn Balqis Binti Haris
- Balqees Humaira Binti Khairil Ashram
- Juita Eiysah Binti Suhaini
- Nur Amalin Nabila Binti Azman
- Nur Aqilah Maisarah Binti Zamri
- **Siti Aisyah Hanis Binti Mohd Yusof**: UI/UX design (pastel palette, card-based layouts, wireframes, light and dark modes) and database design (Appwrite collections for users, mood, journal, sleep, gratitude, breathing sessions, posts and comments)

The original team repository was maintained by Aidilynn Balqis Binti Haris. The team also co-authored a research paper on NUMA: *NUMA: A Digital Sanctuary for Mental Health Support and Emotional Wellbeing*.

---

## Credits

In-app relaxation music comes from royalty-free tracks on Pixabay.

## Disclaimer

NUMA is a self-care and emotional wellbeing support tool. It does not replace professional mental health diagnosis, treatment or emergency services.
