# Partiful Party Invite & Poster Maker - Native iOS

A native iOS application for designing party invitations and event posters with a vibrant, modern Partiful-inspired aesthetic.

---

## 1. Tech Stack & Frameworks
- **Language:** Swift 5.9+ / Swift 6
- **UI Framework:** SwiftUI (Declarative UI, Dark Velvet Mode first)
- **Architecture:** MVVM (Model - View - ViewModel) + Repository Pattern + Clean Architecture
- **Image Processing & Filters:** Core Graphics, Core Image (`CIFilter`, `CIColorControls`, `CIGaussianBlur`, `CIVignette`), `UIGraphicsImageRenderer`
- **Photo Picker:** `PhotosUI` (`PhotosPicker`, `PhotosPickerItem`)
- **Print PDF Export:** `PDFKit`, `UIGraphicsPDFRenderer`
- **Calendar & Reminders:** `EventKit` (`EKEventStore`, `EKEvent`, `EKReminder`)
- **Sharing:** `UIActivityViewController`, `ShareLink`
- **Local Storage:** `FileManager` (Documents directory), JSON `Codable` serialization, `UserDefaults`
- **Package Management:** Swift Package Manager (SPM)

---

## 2. Folder Structure

```
ios/
├── Package.swift                     # Swift Package Manager manifest
├── PartifulApp/
│   ├── App/
│   │   ├── PartifulApp.swift        # @main App entry point
│   │   └── ContentView.swift        # Splash -> Onboarding -> Home flow controller
│   ├── Core/
│   │   ├── DesignSystem/            # Neon color palette, typography, UI components
│   │   │   ├── ColorPalette.swift
│   │   │   ├── Typography.swift
│   │   │   └── Components/
│   │   │       ├── NeonButton.swift
│   │   │       └── GlassCard.swift
│   │   └── CanvasEngine/            # Multi-layer Canvas renderer, Memento Undo/Redo
│   │       ├── CanvasRenderer.swift
│   │       └── HistoryManager.swift
│   ├── Models/                      # Data entities: Layer, CardDesign, Event, Template
│   │   ├── CanvasLayer.swift
│   │   ├── CardDesign.swift
│   │   ├── LayerType.swift
│   │   ├── PartyEvent.swift
│   │   ├── Template.swift
│   │   └── TemplateCategory.swift
│   ├── Services/                    # Standalone Core Services
│   │   ├── CalendarService.swift    # Apple Calendar & Reminders integration via EventKit
│   │   ├── DraftStorageService.swift# Offline draft & project persistence
│   │   ├── ImageProcessorService.swift # CoreImage filters and image storage
│   │   └── PDFExportService.swift   # 300 DPI print-ready PDF export
│   ├── Repositories/
│   │   └── TemplateRepository.swift # 11 preset invitation template categories
│   ├── Features/                    # 18 Feature Screens
│   │   ├── Splash/                  # Animated Splash screen
│   │   ├── Onboarding/              # 3-slide Onboarding flow
│   │   ├── Home/                    # Home screen, categories, featured templates
│   │   ├── Templates/               # Template detail preview
│   │   ├── Editor/                  # Multi-layer Card Editor (Canvas, Text, Sticker, Filter, Layer)
│   │   ├── Preview/                 # Clean invitation preview screen
│   │   ├── Export/                  # PNG/JPG/PDF export and share options
│   │   ├── Calendar/                # Event details form & calendar confirmation
│   │   ├── Projects/                # Saved designs manager
│   │   └── Settings/                # App settings
│   └── Resources/
│       └── Info.plist               # Calendar, Photos, and Camera permission descriptions
└── PartifulAppTests/                # XCTest Unit Tests
    ├── CardDesignTests.swift
    └── HistoryManagerTests.swift
```

---

## 3. Setup & Run Instructions (macOS & Xcode)

### System Requirements:
- macOS Sonoma 14.0 or later.
- Xcode 15.0 or later.
- iOS 17.0+ device or iOS Simulator.

### Steps to Open & Run:
1. Open the `ios` folder in Xcode:
   ```bash
   cd ios
   open Package.swift
   ```
   *Or in Xcode: choose `File` -> `Open...` -> select the `ios` directory (or `PartifulApp.xcodeproj`).*
2. Xcode will automatically resolve the package structure and load the `PartifulApp` target.
3. Choose a destination device (e.g., `iPhone 15 Pro` or `iPhone 16 Simulator`).
4. Press `Cmd + R` to Build & Run.
5. To run Unit Tests: press `Cmd + U`.
