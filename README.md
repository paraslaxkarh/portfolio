# Paras Laxkar — Senior Flutter Developer Portfolio

An interactive, Apple-inspired personal portfolio built **100% with Flutter Web and Dart** — featuring custom `CustomPainter` visuals, pinned scroll storytelling, a vertical-scroll-driven horizontal project gallery on desktop, magnetic hover interactions, and responsive layouts across desktop, tablet, and mobile.

---

## Tech Stack

- **Framework:** Flutter Web (`Flutter 3.27.2` / `Dart ^3.6.1`)
- **Typography:** `google_fonts` (`Space Grotesk`, `Inter`, `JetBrains Mono`)
- **Animations & Scroll:**
  - Native Flutter `AnimationController`, `CustomScrollView`, `SliverMainAxisGroup`, `SliverPersistentHeader`, `CustomPainter`, and `InteractiveViewer`
  - `flutter_animate` (`^4.5.2`)
  - `visibility_detector` (`^0.4.0+2`)
  - `scrollable_positioned_list` (`^0.3.8`)
  - `lottie` (`^3.3.1`)
- **Links & Actions:** `url_launcher` (`^6.3.2`)

---

## Key Features & Sections

1. **Cinematic Page Loader & Floating Glassmorphic Navigation**
   - Initial `PL` monogram reveal with progress sweep.
   - Top floating navigation bar with active section tracking and mobile bottom-sheet drawer.
   - Custom desktop pointer cursor (`CustomCursor`) that disables automatically on mobile/touch viewports and when reduced motion is enabled.

2. **Hero Section**
   - Character-by-character name reveal and word-by-word tagline reveal (`AnimatedTextReveal`).
   - Mouse-responsive animated gradient orbs (`AnimatedGradientBackground`) and 3D-inspired orbital wireframe (`FloatingElements`) drawn via `CustomPainter` inside `RepaintBoundary`.
   - Magnetic CTA buttons (`MagneticButton`).

3. **About — Pinned Scroll Storytelling**
   - Implemented with `SliverMainAxisGroup` + `SliverPersistentHeader(pinned: true)` using `shrinkOffset` for jitter-free pinning.
   - Word-by-word opacity scrubbing and smooth background color transitions across 3 narrative beats.

4. **Technical Expertise**
   - 5-domain interactive skill matrix (`Mobile & Cross-Platform`, `Architecture & Offline`, `Backend, Cloud & APIs`, `Integrations & Motion`, `CI/CD & Store Releases`).
   - Domain filter pills and hover-glow technology chips.

5. **Selected Projects**
   - **Desktop:** Pinned horizontal project gallery controlled by vertical scroll (`ProjectsSectionSliver`).
   - **Mobile & Tablet:** Naturally scrolling vertical project showcase.
   - Tap/click any project mockup to inspect it inside an `InteractiveViewer` zoom modal.
   - Showcases **RCM World** (5M+ downloads), **RCM POS** (130K+ downloads), **RCM Gurukul**, **Stock Pathshala** (100K+ downloads), **Staarae**, **UncleLau**, **Xturra, GoFetchIt & FegEx**, and **Crane Brainz & Safety Light**.

6. **Professional Experience & Education**
   - Animated timeline for **Nordem Technologies Private Limited** (`02/2024 – Present`) and **Deorwine Infotech** (`10/2020 – 02/2024`), plus **MCA** and **BCA** education cards.

7. **Engineering Mindset & Contact**
   - 6 architectural and leadership pillars.
   - Direct email (`Paraslaxkarh@gmail.com`), phone (`+91 6376580780`), LinkedIn, GitHub, and **Download Resume** CTA serving `web/Paras_Laxkar_Resume.pdf`.

---

## Project Structure

```text
lib/
├── main.dart
├── app/
│   ├── app.dart
│   ├── constants/
│   │   └── app_constants.dart        # Copy, contact links, skills, experience, education
│   └── theme/
│       └── app_theme.dart            # #050505 dark theme, colors, typography
├── core/
│   ├── animations/
│   │   ├── animated_gradient_background.dart
│   │   ├── animated_text_reveal.dart
│   │   ├── floating_elements.dart
│   │   ├── parallax_widget.dart
│   │   └── scroll_reveal.dart
│   ├── responsive/
│   │   └── responsive.dart           # Breakpoints, fluid scaling, reduced motion
│   └── widgets/
│       ├── animated_navigation.dart
│       ├── custom_cursor.dart
│       ├── magnetic_button.dart
│       └── page_loader.dart
└── features/
    ├── home/
    │   └── presentation/
    │       ├── home_page.dart
    │       └── sections/
    │           ├── hero_section.dart
    │           ├── about_section.dart
    │           ├── expertise_section.dart
    │           ├── projects_section.dart
    │           ├── experience_section.dart
    │           ├── mindset_section.dart
    │           └── contact_section.dart
    └── projects/
        ├── data/
        │   └── projects_data.dart
        ├── models/
        │   └── project_model.dart
        └── widgets/
            ├── project_mockup_visual.dart
            └── project_showcase.dart
web/
├── index.html                        # SEO metadata & dark #050505 initial background
└── Paras_Laxkar_Resume.pdf           # Resume PDF served by Download Resume CTA
test/
└── widget_test.dart                  # Desktop & mobile layout + scroll smoke tests
```

---

## Getting Started

### Prerequisites

- Flutter SDK (`3.27.2` or compatible)
- Dart SDK (`^3.6.1`)
- Chrome (for local web debugging)

### Install Dependencies

```bash
flutter pub get
```

### Run Locally

```bash
flutter run -d chrome
```

### Analyze & Test

```bash
flutter analyze
flutter test
```

### Build for Production (Flutter Web)

```bash
flutter build web --release
```

The production output is generated in `build/web/`. You can preview it locally with any static server:

```bash
python3 -m http.server 8765 --directory build/web
```

---

## Customization

- **Profile, Contact, Skills, Experience & Education:** Edit `lib/app/constants/app_constants.dart`.
- **Projects:** Edit `lib/features/projects/data/projects_data.dart`.
- **Theme & Colors:** Edit `lib/app/theme/app_theme.dart`.
- **Resume PDF:** Replace `web/Paras_Laxkar_Resume.pdf` (keeping the filename, or update `AppConstants.resumeUrl`).
- **SEO & Page Metadata:** Edit `web/index.html`.

---

## Deployment

Deploy the contents of `build/web/` to any static hosting provider:

- **Firebase Hosting:** Point `public` in `firebase.json` to `build/web` and run `firebase deploy`.
- **Vercel / Netlify / Cloudflare Pages:** Set the build command to `flutter build web --release` and the publish directory to `build/web`.
- **GitHub Pages:** If hosting under a subpath (`https://<user>.github.io/<repo>/`), build with `--base-href="/<repo>/"`.
