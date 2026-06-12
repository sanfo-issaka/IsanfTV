# IsanfTV - IPTV Player & OTT Platform

A legal IPTV player and OTT platform built with Flutter (mobile/TV) and Spring Boot (backend). Users import their own M3U/M3U8 playlists to watch HLS streams.

**This app does not provide media content.** Users must provide their own legal content.

## Features

### Phase 1 - Flutter Player (Current)
- Import M3U/M3U8 playlists from URL or file
- HLS video playback with hardware acceleration (H.264, H.265, AAC, AC3)
- Channel list organized by categories/groups
- Channel search
- Favorites system
- EPG (Electronic Program Guide) from XMLTV data
- Parental PIN lock (per channel or per category)
- Fast channel zapping (swipe or D-pad)
- Catch-up TV support
- Settings (video quality, subtitles, audio track)
- Dark theme optimized for TV viewing
- Android TV / Fire TV D-pad navigation support
- Responsive layouts (mobile vs TV)

### Phase 2 - Spring Boot Backend (Planned)
- User authentication via Keycloak
- Device activation (code-based TV login)
- Subscription management with Stripe
- Cross-device playlist & favorites sync
- Watch history & resume
- Admin panel API

## Tech Stack

### Flutter App
- **Architecture:** Clean Architecture
- **State Management:** Riverpod
- **Video Player:** media_kit (libmpv)
- **Navigation:** go_router
- **Local Storage:** Hive
- **EPG Parser:** Custom XMLTV parser (xml package)

### Backend (Phase 2)
- **Framework:** Spring Boot 3.4
- **Auth:** Keycloak (OAuth2/OIDC)
- **Database:** PostgreSQL + Flyway
- **Cache:** Redis
- **Payments:** Stripe
- **Architecture:** Hexagonal

## Getting Started

```bash
cd isanf_tv
flutter pub get
flutter run
```

### Android TV
```bash
flutter run -d <android_tv_device_id>
```

## Project Structure

```
IsanfTV/
  isanf_tv/                    # Flutter app
    lib/
      core/                    # Theme, router, constants, utils
      data/                    # Parsers, models, stores, repositories
      domain/                  # Entities, repository interfaces, use cases
      presentation/            # Providers, screens, shared widgets
      services/                # Player, subtitle, connectivity services
    test/                      # Unit tests + fixtures
  isanftv-backend/             # Spring Boot backend (Phase 2)
```

## Legal

This application is a media player. It does not host, distribute, or provide access to any copyrighted content. Users are responsible for ensuring they have the legal right to access any content they import into the application.

## Author

Issaka SANFO - [isanfweb@gmail.com](mailto:isanfweb@gmail.com)
