┌─────────────────────────────────────────────────────────────────┐
│                        APP LAUNCH                               │
└─────────────────────────────────────────────────────────────────┘
                              │
                              ▼
                    ┌─────────────────┐
                    │  Splash Screen  │ (1.5s animated)
                    └─────────────────┘
                              │
               ┌──────────────┴──────────────┐
               │                             │
        First Time User               Returning User
               │                             │
               ▼                             ▼
    ┌─────────────────────┐      ┌─────────────────────┐
    │ Onboarding Carousel │      │    Biometric / PIN   │
    │   (3 slides, skip)  │      │      Login           │
    └─────────────────────┘      └─────────────────────┘
               │                             │
               ▼                        ─────┴─────
    ┌─────────────────────┐           ✅ Pass    ❌ Fail
    │   Welcome Screen    │             │          │
    │  [Login] [Register] │             ▼          ▼
    └─────────────────────┘         Home      Forgot PIN
               │
      ┌────────┴────────┐
      │                 │
   LOGIN            REGISTER
      │                 │
      ▼                 ▼
┌──────────┐    ┌──────────────────┐
│  Phone   │    │ Phone Number     │
│ + PIN /  │    │ Entry            │
│ Biometric│    └──────────────────┘
└──────────┘             │
      │                  ▼
      │         ┌──────────────────┐
      │         │  OTP Verify      │ ◄── Resend (60s)
      │         └──────────────────┘
      │                  │
      │                  ▼
      │         ┌──────────────────┐
      │         │  Personal Info   │
      │         │  (Name, DOB,     │
      │         │   Gender)        │
      │         └──────────────────┘
      │                  │
      │                  ▼
      │         ┌──────────────────┐
      │         │  KYC Upload      │
      │         │  National ID /   │
      │         │  Passport        │
      │         │  + Selfie        │
      │         └──────────────────┘
      │                  │
      │                  ▼
      │         ┌──────────────────┐
      │         │  Set PIN (6-dot) │
      │         └──────────────────┘
      │                  │
      │                  ▼
      │         ┌──────────────────┐
      │         │ Biometric Setup  │
      │         │ (Face / Touch)   │
      │         └──────────────────┘
      │                  │
      └─────────┬─────────┘
                │
                ▼
┌───────────────────────────────────────────────────────────────┐
│                      🏠 HOME DASHBOARD                        │
│                                                               │
│   [Balance Card]  [KHR ⇄ USD toggle]                         │
│                                                               │
│   Quick Actions:                                              │
│   [Send] [Receive] [Pay Bills] [Top-Up] [More]               │
│                                                               │
│   Recent Transactions Feed                                    │
│   Promo Banners                                               │
│                                                               │
│   Bottom Nav: [Home] [QR] [History] [Rewards] [Profile]      │
└───────────────────────────────────────────────────────────────┘
                │
    ┌───────────┼────────────────────────────────┐
    │           │            │         │          │
    ▼           ▼            ▼         ▼          ▼
  SEND        QR          HISTORY   REWARDS    PROFILE
  FLOW       FLOW          FLOW      FLOW       FLOW