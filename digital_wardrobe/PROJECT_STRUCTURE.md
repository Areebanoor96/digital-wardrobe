# Project Structure

```
lib/
├── main.dart                      # App entry point
├── app.dart                       # MaterialApp.router + theme
├── core/
│   ├── router/
│   │   └── app_router.dart        # GoRouter + Riverpod auth redirect
│   ├── services/
│   │   └── supabase_service.dart  # Supabase client init
│   └── ...
├── engine/
│   └── matching_engine.dart       # Rule-based outfit scoring
├── features/
│   ├── analytics/screens/
│   ├── auth/                      # Auth screens + providers
│   ├── calendar_alerts/screens/
│   ├── onboarding/screens/
│   ├── outfits/screens/
│   ├── profile/screens/
│   ├── setup/                     # Setup wizard (city, family, notifs)
│   ├── splash/screens/
│   └── wardrobe/
│       ├── screens/
│       │   ├── wardrobe_screen.dart       # Main grid
│       │   ├── add_garment_screen.dart    # Add item form
│       │   └── item_detail_screen.dart    # Detail + wear logging
│       └── providers/
│           └── garment_providers.dart     # Riverpod providers
├── models/
│   ├── enums.dart                 # GarmentCategory, OccasionType, etc.
│   ├── garment.dart               # Garment model
│   ├── outfit.dart                # Outfit model
│   ├── family_member.dart         # FamilyMember model
│   ├── wear_log.dart              # WearLog model
│   └── alert.dart                 # Alert model
├── providers/                     # (empty — per-feature providers)
├── repositories/
│   ├── garment_repository.dart    # Garments CRUD + wear logging
│   ├── outfit_repository.dart     # Outfits CRUD
│   └── family_repository.dart     # Family CRUD
├── services/
│   ├── image_service.dart         # Compress + upload to Supabase Storage
│   ├── weather_service.dart       # OpenWeatherMap API
│   └── notification_service.dart  # FCM + local notifications
├── shared/
│   └── widgets/
│       ├── app_shell.dart         # Tab navigation shell
│       └── garment_card.dart      # Reusable garment grid card
├── theme/
│   ├── app_colors.dart            # Color tokens
│   ├── app_theme.dart             # Material 3 theme
│   └── text_styles.dart
├── utils/
└── widgets/

supabase/
├── migrations/
│   ├── 202607080001_phase0_schema.sql    # All tables, enums, triggers, RLS
│   ├── 202607080002_storage_policies.sql # Storage bucket policies
│   └── 202607130001_phase1_setup.sql     # setup_completed column
└── functions/
    ├── daily-ootd/
    ├── send-push/
    ├── unused-alert/
    └── growth-alert/
```
