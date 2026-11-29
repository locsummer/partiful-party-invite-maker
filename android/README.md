# Partiful Party Invite & Poster Maker - Native Android

A native Android application for designing party invitations and event posters with a vibrant, modern Partiful-inspired aesthetic.

---

## 1. Tech Stack & Libraries
- **Language:** Kotlin 2.2+
- **UI Framework:** Jetpack Compose Material 3 (100% Declarative UI)
- **Architecture:** MVVM (Model - View - ViewModel) + Repository Pattern + Clean Architecture
- **Graphics Engine:** Android `Canvas`, `Paint`, `ColorMatrixColorFilter`, `Bitmap`
- **Photo Picker:** Android Photo Picker (`ActivityResultContracts.PickVisualMedia`)
- **Print PDF Export:** `android.graphics.pdf.PdfDocument`
- **Calendar & Reminders:** `CalendarContract.Events`, `Intent.ACTION_INSERT` (privacy-safe without dangerous runtime permissions)
- **Sharing:** Android Sharesheet (`Intent.ACTION_SEND` with `FileProvider`)
- **Local Storage:** `Internal Storage`, JSON serialization, `SharedPreferences`
- **Build System:** Gradle 9.1 + Android Gradle Plugin 9.0+

---

## 2. Folder Structure

```
android/
├── app/
│   ├── build.gradle.kts
│   └── src/
│       ├── main/
│       │   ├── AndroidManifest.xml          # Permissions and FileProvider declarations
│       │   ├── res/                         # Values, xml, icons, file_paths.xml
│       │   └── kotlin/com/partiful/invitemaker/
│       │       ├── MainActivity.kt          # Single Activity entry point
│       │       ├── Navigation.kt            # ScreenState navigation controller
│       │       ├── core/
│       │       │   ├── designsystem/        # Colors, Theme, Components (NeonButton, GlassCard)
│       │       │   └── canvas/              # CanvasRendererView, OffscreenCardRenderer, HistoryManager
│       │       ├── domain/model/            # CardDesign, CanvasLayer, LayerType, PartyEvent, Template
│       │       ├── data/
│       │       │   ├── repository/          # TemplateRepository (11 template categories)
│       │       │   └── service/             # CalendarService, PdfExportService, ImageProcessor, DraftStorage, ShareService
│       │       └── feature/                 # 18 Feature Screens
│       │           ├── splash/              # SplashScreen.kt
│       │           ├── onboarding/          # OnboardingScreen.kt
│       │           ├── home/                # HomeScreen.kt
│       │           ├── templates/           # TemplateDetailScreen.kt
│       │           ├── editor/              # CardEditorScreen.kt, CardEditorViewModel.kt, EditorSheets.kt
│       │           ├── preview/             # CardPreviewScreen.kt
│       │           ├── export/              # ExportOptionsScreen.kt
│       │           ├── calendar/            # EventFormScreen.kt
│       │           ├── projects/            # SavedProjectsScreen.kt
│       │           └── settings/            # SettingsScreen.kt
│       └── test/kotlin/com/partiful/invitemaker/ # Unit Tests
│           └── CardDesignModelTest.kt
├── gradle/
│   ├── libs.versions.toml
│   └── wrapper/
├── build.gradle.kts
└── settings.gradle.kts
```

---

## 3. Build & Run Instructions (Android Studio & CLI)

### System Requirements:
- JDK 17 or JDK 21.
- Android SDK with API 34, 35, or 36.
- Android Studio Ladybug / Koala, or build directly via CLI using `gradlew`.

### Run Unit Tests:
```powershell
cd android
.\gradlew.bat testDebugUnitTest
```

### Build Debug APK:
```powershell
cd android
.\gradlew.bat assembleDebug
```
Output APK location: `android/app/build/outputs/apk/debug/app-debug.apk`

### Build Release AAB:
```powershell
cd android
.\gradlew.bat bundleRelease
```
Output AAB location: `android/app/build/outputs/bundle/release/app-release.aab`
