# GenZ Bank App Blueprint

## Overview

A modern mobile banking application for Gen-Z users in Cambodia, designed for ease of use, security, and a visually appealing experience. The app will provide core banking features like sending/receiving money, bill payments, and top-ups, with a focus on a seamless user journey from onboarding to daily use.

## Style & Design Principles

*   **Theme:** Modern, dark theme (`#101922` background) with a vibrant accent color (`#137fec`).
*   **Typography:** `Manrope` and `GoogleFonts` for a clean, readable, and modern feel. Font weights and sizes will be used to create a clear visual hierarchy.
*   **Component Style:** Buttons and input fields will have rounded corners (`Radius.circular(12)`) and clear, consistent styling. Interactive elements will have subtle feedback.
*   **Layout:** Use of `Padding`, `SizedBox`, and `Spacer` for balanced and clean layouts. Content will be centered and easy to read.
*   **Iconography:** Material Design icons will be used for clarity and consistency.

## Implemented Features

*   **Splash Screen:** An initial screen that shows while the app loads.
*   **Onboarding Flow:** A three-slide carousel introducing the app's key features. Users can skip this flow.
*   **Welcome Screen:** A screen that greets the user and provides options to either Login or Register.
*   **Routing:** A complete declarative routing system using `go_router` has been set up to handle navigation between all application screens.

## Current Plan: Full UI Implementation

The next phase is to build the UI for all the screens defined in the routing map. The placeholder screens will be replaced with fully designed, functional interfaces according to the app's style guide.

### Current Step: Build the Login Screen

I will now implement the UI for the Login Screen (`/login`).

### Application Flow & Structure

```
- / (SplashScreen)
- /onboarding (OnboardingScreen)
- /welcome (WelcomeScreen)
- /login (LoginScreen)
- /register-phone (RegisterPhoneScreen)
- /otp (OTPScreen)
- /personal-info (PersonalInfoScreen)
- /kyc (KYCScreen)
- /set-pin (SetPINScreen)
- /biometric (BiometricScreen)
- /home (HomeScreen)
```
