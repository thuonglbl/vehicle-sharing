# Vehicle Sharing App

A cross-platform Peer-to-Peer (P2P) vehicle sharing application built with Flutter. This platform connects vehicle owners with people looking to rent cars for short-term use.

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)

## 📖 Business Overview

The **Vehicle Sharing App** facilitates a marketplace for vehicle rentals, similar to Airbnb but for cars. The system serves two primary user roles:

1.  **Vehicle Owners (Hosts)**:
    *   List their vehicles with details (images, price/day, description).
    *   Manage availability and view bookings.
    *   Earn revenue from renting out their idle vehicles.

2.  **Renters (Guests)**:
    *   Browse available vehicles.
    *   View vehicle details and check pricing.
    *   Book vehicles for specific dates.
    *   Manage their active and past bookings.

## 🚀 Key Features

*   **User Authentication**: Secure login and registration flow.
*   **Vehicle Listing**: Browse a curated list of available vehicles.
*   **Detailed View**: View comprehensive vehicle attributes, including photos and specs.
*   **Booking System**: Select dates and confirm rentals.
*   **Vehicle Management**: Owners can add, edit, or remove their vehicle listings.
*   **My Bookings**: Centralized view for Renters to track their rental history.

## 🏗 Architecture

The project follows a **Feature-First Architecture** combined with principles of **Clean Architecture**. This ensures scalability, maintainability, and clear separation of concerns.

### Project Structure (`lib/src`)

```
lib/src/
├── core/           # Shared resources (Router, Theme, Constants, Utils)
├── data/           # Data layer (Models, Repositories, Data Sources)
└── features/       # Feature-based modules (Presentation, Logic)
    ├── auth/       # Login, Register
    ├── booking/    # Booking management
    ├── home/       # Home screen / Dashboard
    └── vehicle/    # Vehicle CRUD & Detail flows
```

### Technology Stack

*   **Framework**: [Flutter](https://flutter.dev/) (Cross-platform UI)
*   **Language**: [Dart](https://dart.dev/)
*   **State Management**: [Riverpod](https://riverpod.dev/) (Caching, DI, Reactive State)
*   **Navigation**: [GoRouter](https://pub.dev/packages/go_router) (Declarative routing)
*   **Local Storage**: [Hive](https://docs.hivedb.dev/) (NoSQL Database for offline capability)
*   **Utilities**: `uuid` (Unique IDs), `intl` (Formatting), `image_picker` (Media)

### Data Flow

1.  **UI (Widgets)** watches **Providers** (Riverpod).
2.  **Providers** interact with **Repositories**.
3.  **Repositories** fetch data from **Data Sources** (Hive/Mock API).
4.  Data is returned as **Models** to the UI.

## 🛠 Getting Started

### Prerequisites

*   Flutter SDK (3.10.x or higher)
*   Dart SDK
*   Android Studio / VS Code with Flutter extensions

### Installation

1.  **Clone the repository**:
    ```bash
    git clone https://github.com/your-username/vehicle-sharing.git
    cd vehicle-sharing
    ```

2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```

3.  **Run the application**:
    ```bash
    flutter run
    ```

## 🧪 Testing

Run the test suite to verify business logic and flows:

```bash
flutter test
```

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
