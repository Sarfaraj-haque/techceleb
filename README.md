# TechCelebso — Social Networking App

A **production-ready static Flutter prototype** for TechCelebso, featuring a clean dark-themed social networking UI with consistent design throughout.

---

## 📸 Screens Overview

| Screen | Description |
|---|---|
| **Splash** | Animated logo with staggered brand reveal |
| **Auth** | Tabbed Sign In / Sign Up with social login |
| **Home Feed** | Stories, posts with like/comment interactions |
| **Post Detail** | Full post view with comment thread |
| **Profile** | Grid + list tab, stats, follow/unfollow |
| **Edit Profile** | Form fields, avatar change, privacy toggles |
| **Create Post** | Character counter, image toggle, audience picker |
| **Search / Discover** | Trending topics, suggested users, explore grid |
| **Messages** | Inbox list with unread badges, online status |
| **Chat** | Bubble chat UI with gradient sent messages |
| **Notifications** | Grouped by time, type-colored icon badges |

---

## 🎨 Design System

### Color Palette
```
Primary:       #6C63FF  (Indigo-violet)
Primary Dark:  #4A3FCC
Accent:        #FF6584  (Coral-pink)
Background:    #0D0D14  (Near-black)
Card:          #16161F
Surface:       #1E1E2C
Surface 2:     #252535
Text Primary:  #F0EFF8
Text Secondary:#9B99B5
Text Muted:    #5C5A72
```

### Typography
- **Display/Headings:** Syne (bold, geometric)
- **Body/UI:** Poppins (clean, readable)

### Key Patterns
- Gradient buttons with box-shadow glow
- 14–20px border-radius on cards
- 1px divider borders throughout
- Animated follow/unfollow transitions
- Heart scale animation on like tap
- Circular progress on character counter

---

## 🗂 Project Structure

```
lib/
├── main.dart                    # App entry point
├── theme/
│   └── app_theme.dart           # Colors, typography, ThemeData
├── models/
│   └── dummy_data.dart          # Data models + static dummy data
├── widgets/
│   └── common_widgets.dart      # AppAvatar, PostCard, UserTile,
│                                #   StoryBubble, GradientButton, etc.
└── screens/
    ├── splash_screen.dart       # Animated splash
    ├── auth_screen.dart         # Login + Sign Up tabs
    ├── home_screen.dart         # Bottom nav shell (IndexedStack)
    ├── feed_screen.dart         # Home feed with stories
    ├── post_detail_screen.dart  # Single post + comments
    ├── profile_screen.dart      # User profile (own + others)
    ├── edit_profile_screen.dart # Profile editing form
    ├── create_post_screen.dart  # Post composer
    ├── search_screen.dart       # Discover + search users
    ├── messages_screen.dart     # Inbox + Chat screen
    └── notifications_screen.dart# Notification feed
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `>=3.0.0`
- Dart SDK `>=3.0.0`
- Android Studio / VS Code with Flutter extension
- Android SDK (for APK build)

### Installation

```bash
# 1. Clone / unzip the project
cd techcelebso

# 2. Install dependencies
flutter pub get

# 3. Run on connected device or emulator
flutter run

# 4. Build release APK
flutter build apk --release

# 5. Build debug APK (faster, for testing)
flutter build apk --debug
```

APK output location:
```
build/app/outputs/flutter-apk/app-release.apk
```

---

## 📦 Dependencies

| Package | Version | Purpose |
|---|---|---|
| `google_fonts` | ^6.1.0 | Syne + Poppins fonts |
| `cached_network_image` | ^3.3.0 | Efficient image caching |
| `shimmer` | ^3.0.0 | Loading skeleton (available for use) |

---

## ⚙️ What's Static (Prototype)

All data is in-memory via `DummyData` in `lib/models/dummy_data.dart`.  
No backend, no state management library — pure Flutter `setState`.

To connect a real backend, replace:
- `DummyData.users` → API call to `/users`
- `DummyData.posts` → API call to `/feed`
- `DummyData.messages` → API call to `/conversations`
- Auth flow in `auth_screen.dart` → your auth provider (Firebase, Supabase, etc.)

---

## 🔧 Customization

### Changing Colors
Edit `lib/theme/app_theme.dart` — all colors are defined as `static const`.

### Adding Real Images
Replace `pravatar.cc` and `picsum.photos` URLs in `dummy_data.dart` with your CDN URLs or asset paths.

### Enabling Notifications
The `NotificationsScreen` is fully UI-complete. Wire up Firebase Cloud Messaging (FCM) and replace the static `_todayNotifs` / `_weekNotifs` lists with live data.

---

## 📋 Evaluation Checklist

| Criteria | Status |
|---|---|
| Splash Screen | ✅ Animated with staggered reveal |
| Login / Sign Up | ✅ Tabbed auth with form validation UI |
| Home Feed | ✅ Stories + posts + like/comment |
| User Profile | ✅ Grid/list tabs, follow/unfollow, stats |
| Create Post | ✅ Text + image, audience picker, char counter |
| Search Users | ✅ Live filter + explore grid |
| Notifications | ✅ Grouped, type-badged, unread indicator |
| Messages + Chat | ✅ Inbox + full chat bubble UI |
| UI Consistency | ✅ Single theme file, shared widget library |
| Responsive Design | ✅ SafeArea, MediaQuery, flexible layouts |
| Code Quality | ✅ Separated concerns, reusable widgets |
| Dark Theme | ✅ Full dark palette throughout |

---

## 👤 Author
Built for TechCelebso Round 2 Prototype — 2024
