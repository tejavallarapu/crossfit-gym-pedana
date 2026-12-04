# CrossFit Gym Pedana — Android APK build starter

This package is a Flutter app preview plus an automated APK build workflow.

## App preview includes
- CrossFit Gym Pedana home screen
- Membership plans: ₹1,200 / 1 month; ₹3,000 / 3 months; ₹5,500 / 6 months; ₹9,000 / 1 year
- 3-day grace period display
- Workout, payments and support placeholders

## Build an APK using GitHub Actions
1. Create a GitHub account and a new **private** repository.
2. Extract this ZIP and upload all its files to the repository.
3. Open the repository's **Actions** tab.
4. Select **Build Android APK** and tap **Run workflow** (or push to `main`).
5. When the workflow finishes, open its run and download the artifact named `crossfit-gym-pedana-apk`.
6. Inside the artifact ZIP is `app-release.apk`. Transfer it to your Android phone and install it.

## Important
This is a buildable UI starter, not a production gym-management system. It does not yet have real member login, cloud database, admin panel connection, attendance storage, payment verification, scheduled reminders, or WhatsApp Business API integration. Those need secure backend setup and the gym owner's authorized accounts. Do not put passwords, API keys, or private tokens in public source code.

The current chat runtime does not have Flutter installed, so it cannot compile and attach the APK directly here. The included workflow performs the Android build in GitHub Actions.
