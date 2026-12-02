# Architecture

This is a small, static portfolio, so it uses a **simple feature-first structure** with plain Flutter state (`StatefulWidget` + `setState`). It has no state-management package and no repository or ViewModel layers.

## Folder structure

```
lib/
├── main.dart          # runApp(const MyApp())
├── app.dart           # MaterialApp, theme, splash → HomeShell, section order
├── core/              # shared code; never imports features/
│   ├── constants/     # AppColors, AppGradients, AppSizes, AppAssets, AppLinks, AppDurations
│   ├── models/        # models used by more than one feature (SocialLink)
│   ├── theme/         # AppTheme
│   ├── utils/         # openUrl()
│   └── widgets/       # Responsive, SectionTitle, GradientSubtitle, HoverGlowFrame, …
└── features/
    ├── splash/          # splash screen
    ├── home/            # shell: top nav, drawer slot, vertical PageView, nav labels
    ├── intro/           # hero section
    ├── about/           # "About me"
    ├── projects/        # project grid + image viewer
    ├── certifications/  # certificate grid
    └── profile/         # drawer: personal info, skills, knowledge, contacts
```

Each feature follows the same pattern:

```
features/<name>/
├── <name>_data.dart   # the content (top-level const)
├── <name>_view.dart   # the section/page widget
├── models/            # small immutable data classes, if needed
└── widgets/           # widgets used only by this feature
```

## Where things live

| Want to change… | Edit |
|---|---|
| Projects | `features/projects/projects_data.dart` |
| Certificates | `features/certifications/certifications_data.dart` |
| Bio text | `features/about/about_data.dart` |
| Hero text / social links | `features/intro/intro_data.dart` |
| Drawer info, skills, knowledge | `features/profile/profile_data.dart` |
| WhatsApp / CV links | `core/constants/app_links.dart` |
| Colours, gradient | `core/constants/app_colors.dart`, `app_gradients.dart` |

## State
- **Card hover glow:** each `ProjectCard` / `CertificateCard` is a `StatefulWidget` with its own `_hovered` flag. Only the hovered card rebuilds.
- **Section navigation:** `HomeShell` owns the `PageController` and passes an `onNavigate(int)` callback to the nav buttons.
- **Links:** widgets call `openUrl(url)` from `core/utils/open_url.dart`.

## Rules
- A feature never imports another feature. Shared code goes in `core/`.
- `app.dart` is the only file that puts the features together.
- Use `package:` imports only, and keep each file under about 200 lines.

## Adding a new section (example: `experience`)
1. Create `features/experience/` with `experience_data.dart` (content), `experience_view.dart`, and `models/` and `widgets/` if needed. Reuse `core/widgets` (`SectionTitle`, `Responsive`, `HoverGlowFrame`, …).
2. Add `ExperienceView()` to `_sections` in `app.dart`.
3. Add its label at the same position in `features/home/home_sections.dart`.
4. Run `flutter analyze` and `flutter test`.

## When to add more structure
If the site later gets a backend or CMS, a contact form, a theme toggle, or other state shared across screens, add `ChangeNotifier`s with `provider` (or similar) for that part. Until then, plain widgets are simpler.
