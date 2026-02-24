
# GenZ Mobile App Blueprint

## Overview

This document outlines the project structure, design, and features of the GenZ Mobile Banking App. The application will be a modern, visually appealing mobile banking solution for the Cambodian market, with a focus on a clean user interface and a great user experience.

## Style, Design, and Features (v1)

### Splash Screen

*   **Objective**: Create an engaging and visually dynamic entry point for the application that reflects the "GenZ" brand.
*   **Design**: Dark theme, animated background, floating logo, and language switcher.

### Onboarding Carousel

*   **Objective**: Introduce users to the app's main features with a visually engaging carousel.
*   **Design**: Full-screen, swipeable pages with 3D illustrations, descriptive text, and navigation controls.

### Welcome Screen

*   **Objective**: Provide a clear and attractive entry point for users to either sign up or log in.
*   **Design**:
    *   A clean layout with a header, a central hero/visual area, and a prominent call-to-action section at the bottom.

### Home Screen

*   **Objective**: Provide users with a central dashboard to view their account balance, access key features, and see recent activity.
*   **Design**:
    *   **Header**: Displays a greeting, user avatar, and notification button.
    *   **Balance Card**: A prominent card showing the main account balance with a KHQR code button.
    *   **Quick Actions**: A grid of icons for common actions like Send, Receive, Scan, and Top-up.
    *   **Promo Banners**: A horizontally scrolling list of promotional banners.
    *   **Recent Transactions**: A list of recent transactions.
    *   **Bottom Navigation**: A navigation bar with icons for Home, History, Scan, Cards, and Profile.

## Current Plan

### Implement the Home Screen

1.  **Create `lib/home_screen.dart`**: The main file for the home screen UI.
2.  **Create Component Widgets**: To keep the code organized and reusable, create separate files for each major UI component:
    *   `lib/widgets/balance_card.dart`
    *   `lib/widgets/quick_actions.dart`
    *   `lib/widgets/promo_banners.dart`
    *   `lib/widgets/recent_transactions.dart`
    *   `lib/widgets/bottom_nav_bar.dart`
3.  **Build the UI**: Implement the UI for each component, following the design specified in the HTML.
4.  **Assemble the Home Screen**: Integrate all the component widgets into the `HomeScreen`.
5.  **Update Navigation**: Modify `lib/welcome_screen.dart` to navigate to the `HomeScreen` after a user logs in or gets started.
6.  **Code Quality**: Format all new code and run the analyzer to check for issues.
