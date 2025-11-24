# Terroir

A Flutter mobile application for exploring Burgundy wine regions, vineyards, and terroir through interactive maps and community features.

## Overview

Terroir helps wine enthusiasts explore Burgundy's vineyards (climats) through detailed maps, vineyard information, and community-driven reviews. The app focuses on the relationship between geography, soil, and wine characteristics in Burgundy.

## Features

- **Interactive Map View**: Explore Burgundy's vineyards with detailed parcel boundaries, appellation classifications, and vineyard information
- **List View**: Browse regions, villages, vineyards, and producers in a hierarchical structure
- **User Accounts**: Create profiles, bookmark favorites, and track tasting notes
- **Social Features**: Share wine check-ins, ratings, and reviews with the community
- **Search & Discovery**: Find vineyards, producers, and wines with advanced filtering
- **Reviews & Ratings**: Community-driven wine ratings and tasting notes

## Screenshots

<!-- markdownlint-disable MD033 -->
<table>
<tr>
<td width="33%"><strong>Onboarding</strong><br><img src="public/images/terroir_onboarding.png" alt="Onboarding Screen" width="300"/></td>
<td width="33%"><strong>Sign In</strong><br><img src="public/images/terroir_signin.png" alt="Sign In Screen" width="300"/></td>
<td width="33%"><strong>Map View</strong><br><img src="public/images/terroir_map.png" alt="Map View" width="300"/></td>
</tr>
<tr>
<td width="33%"><strong>List View</strong><br><img src="public/images/terroir_list.png" alt="List View" width="300"/></td>
<td width="33%"><strong>Search</strong><br><img src="public/images/terroir_search.png" alt="Search Screen" width="300"/></td>
<td width="33%"><strong>Profile</strong><br><img src="public/images/terroir_profile.png" alt="Profile Screen" width="300"/></td>
</tr>
</table>
<!-- markdownlint-enable MD033 -->

## Tech Stack

- **Frontend**: Flutter (Dart)
- **Backend**: Supabase (PostgreSQL)
- **Maps**: Mapbox Maps SDK
- **State Management**: Riverpod
- **Architecture**: Clean Architecture with domain/data/presentation layers

## Project Structure

```bash
lib/
├── config/          # Dependency injection, routes, themes
├── core/            # Constants, errors, utilities, widgets
├── data/            # Models, repositories, data sources
├── domain/          # Entities, repository interfaces, use cases
├── presentation/    # UI pages, widgets, blocs
├── services/        # App services (preferences, etc.)
└── utils/           # Utility scripts
```

## Getting Started

### Prerequisites

- Flutter SDK (latest stable)
- Dart SDK
- Supabase project (for backend)
- Mapbox account (for maps)

### Setup

1. Clone the repository
2. Install dependencies: `flutter pub get`
3. Configure environment variables (Supabase URL, Mapbox token)
4. Run code generation: `flutter pub run build_runner build --delete-conflicting-outputs`
5. Run the app: `flutter run`

## Documentation

- [Product Requirements Document](docs/prd.md)
- [Schema Documentation](docs/schema.md)
- [Platform Architecture](docs/platform-architecture.md)
- [User Experience Design](docs/user-experience-design.md)

## Development

This project follows Flutter best practices with:

- Clean Architecture principles
- Riverpod for state management
- Freezed for immutable data classes
- Supabase for backend services

## License

All rights reserved.
