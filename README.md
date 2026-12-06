
# Pacewell 🏃‍♀️

**One step at a time.**

Pacewell is a personal iOS running companion designed to help beginner runners build endurance through activity tracking, recovery awareness, and personalized workout recommendations.

Built with SwiftUI, Pacewell explores modern iOS architecture, Apple frameworks, and AI-powered coaching.

## Project Status

🚧 **Early Development — Project Foundation**

The initial SwiftUI app has been created and successfully launched in the iOS Simulator.

## Planned Features

- Personalized daily workout recommendations
- Running and walking activity tracking
- HealthKit integration
- Daily readiness and recovery check-ins
- AI-powered workout feedback
- Training history and progress visualization
- Personalized running goals

## Tech Stack

| Technology | Purpose |
|---|---|
| Swift | iOS development |
| SwiftUI | User interface |
| MVI | Planned presentation architecture |
| HealthKit | Planned workout data integration |
| SwiftData | Planned local persistence |
| OpenAI API | Planned AI feedback integration |
| Swift Testing | Automated testing |

## Design System

Pacewell uses a lightweight, token-based design system
inspired by a calm, minimal running aesthetic.

The visual identity combines forest green, warm ivory,
off-white surfaces, and accessible typography.

### Design Tokens

- **Colors:** Semantic colors defined in the Asset Catalog.
- **Spacing:** Centralized spacing values through `PacewellSpacing`.
- **Corner Radii:** Reusable corner radius values through `PacewellRadius`.
- **Typography:** Dynamic Type-compatible system font styles through `PacewellTypography`.

A dedicated SwiftUI preview provides a visual reference
for the initial color palette.

The design system will evolve incrementally as new
screens and reusable components are introduced.

## Getting Started

1. Clone the repository.
2. Open `Pacewell.xcodeproj` in Xcode.
3. Choose an available iPhone Simulator.
4. Build and run the project.

No external API credentials are required for the initial version.

## Roadmap

- [x] Initialize SwiftUI project
- [x] Create GitHub repository
- [x] Implement design system foundation
- [ ] Build Today screen
- [ ] Integrate HealthKit
- [ ] Implement training recommendation engine
- [ ] Integrate AI-powered feedback
- [ ] Add automated tests and CI
- [ ] Prepare TestFlight distribution

## Privacy & Security

Development begins with mock data.

Personal workout data, health information, access tokens, and API secrets must never be committed to this repository.

## Development Approach

Pacewell is built incrementally, focusing on clean architecture, testability, maintainability, and clear documentation.