# Partiful Party Invite & Poster Maker (Native iOS & Native Android)

A dual-platform native mobile application built separately for iOS (Swift + SwiftUI) and Android (Kotlin + Jetpack Compose), featuring a modern Partiful-inspired design aesthetic.

---

## 1. Architecture Overview

```
partiful-party-invite-maker/
├── ios/                 # Native iOS source code (Swift, SwiftUI, MVVM, PhotosUI, EventKit, PDFKit)
├── android/             # Native Android source code (Kotlin, Jetpack Compose, MVVM, Photo Picker, Calendar)
└── README.md
```

## 2. Three Core Feature Modules

### Module 1: Party Invitation & Poster Designer
- **11 Curated Template Categories:** Birthday, Wedding, Graduation, Halloween, Christmas, New Year, Music, Outdoor, Friends Meetup, Grand Opening, and Private Party.
- **Image Editing:** Pick photos from the gallery (PhotosUI / Android Photo Picker), resize, scale, rotate, reposition, apply color filter presets (Neon, Vintage, B&W, Normal), and adjust brightness, contrast, saturation, blur, and vignette.
- **Typography & Text Editing:** Add multiple text layers, edit text content, pick from preset phrases ("YOU ARE INVITED", "HAPPY BIRTHDAY", "LET'S PARTY", "SAVE THE DATE", etc.), customize font size, neon color palette, alignment (left, center, right), bold/italic styling, letter spacing (tracking), and drop shadows.
- **Stickers & Effects:** Rich sticker library (cake, balloon, cocktail, sparkles, music note, star, heart, graduation cap, and more) with resizing, rotation, and neon glow effects.
- **Multi-Layer Editor Tools:** Z-index layer management, Memento-based Undo/Redo (up to 30 states), layer duplication, bring forward / send backward ordering, layer locking, automatic draft saving, and state restoration on relaunch.

### Module 2: Export & Share Invitations
- **Image Export:** Supports lossless PNG and compressed JPG (with 60–100% quality slider). Resolution options include 1x (Standard 1080p), 2x (Sharp 4K HD), and 3x (Print quality 300 DPI). Preserves exact layout, typography, text placement, and stickers while hiding all editor chrome during offscreen rendering.
- **PDF Export:** Exports print-ready vector-framed PDF documents (300 DPI) while preserving aspect ratio.
- **Native Sharing:** Opens the OS native share sheet (`UIActivityViewController` on iOS, Android Sharesheet Intent on Android) to share directly via messaging apps, SMS, Email, and social media.

### Module 3: Personal Calendar Integration
- **Event Details:** Event title, location, description, start date & time, end date & time, and additional notes.
- **iOS:** Integrates with `EventKit` (`EKEventStore`) to save events directly to Apple Calendar and create reminders in Apple Reminders.
- **Android:** Integrates with `CalendarContract.Events` via safe Calendar Intent or Calendar Provider with pre-event reminder support.
- **OS Permission Handling:** Checks permission status, provides clear messaging when denied, and transitions to a visual confirmation screen upon completion.

## 3. Complete 18-Screen Map
1. Splash Screen
2. Onboarding Screen (3 slides)
3. Home Screen
4. Templates Library
5. Template Detail
6. Photo Picker
7. Card Editor Workspace
8. Text Editor Bottom Sheet
9. Sticker Picker Bottom Sheet
10. Filter Adjustment Sheet
11. Clean Card Preview Screen
12. PNG/JPG Export Options
13. PDF Export
14. Native Share Sheet
15. Event Details Form
16. Calendar Confirmation Screen
17. Saved Projects / Drafts Manager
18. Settings
