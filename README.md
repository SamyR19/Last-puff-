# Sunrise Splash Screen

A calm, minimal SwiftUI splash screen — simple flat shapes, smooth easing, one
clear action, over in 1.5 seconds.

## Animation timeline

| Time | What happens |
|------|--------------|
| 0.0–0.2s | A thin, soft curved horizon line fades in near the bottom third |
| 0.2–0.8s | A golden sun rises from behind the horizon (ease-out, ~65% visible) |
| 0.5–1.0s | A soft glow expands (scale 90% → 110%, opacity easing down); the background brightens very slightly |
| 0.8–1.3s | The logo fades in above the sun while drifting up ~10pt |
| 1.3–1.5s | Brief hold, then a 0.35s cross-fade to the home screen |

## Files

- `Sunrise/SunriseSplashView.swift` — the splash screen and all animation logic
- `Sunrise/SunriseApp.swift` — app entry point; `RootView` handles the splash → home hand-off
- `Sunrise/HomeView.swift` — placeholder home screen the splash transitions into

The splash respects Reduce Motion: it renders the finished scene immediately
and skips the animation.

## Color palette

| Element | Color |
|---------|-------|
| Background | Warm cream `#FAF8F3` (brightens to `#FDFCF8`) |
| Sun | Soft golden yellow `#FFC857` |
| Glow | Pale yellow `#FFE9B8` at low opacity |
| Horizon | Warm gray `#E7DFCE` |
| Logo | Dark charcoal `#2E2C28` |

Swap the `Text("sunrise")` wordmark in `SunriseSplashView` for your own logo
view, and adjust `Palette.logo` to your brand color.

## Screenshots

Frames captured across the animation timeline:

| 0.1s | 0.45s | 0.75s |
|------|-------|-------|
| ![Horizon fades in](Screenshots/01-horizon-fades-in-0.1s.png) | ![Sun rising](Screenshots/02-sun-rising-0.45s.png) | ![Glow starting](Screenshots/03-sun-almost-up-glow-starting-0.75s.png) |

| 1.0s | 1.15s | 1.5s |
|------|-------|------|
| ![Logo appearing](Screenshots/04-glow-expanded-logo-appearing-1.0s.png) | ![Logo settling](Screenshots/05-logo-settling-1.15s.png) | ![Final hold](Screenshots/06-final-hold-1.5s.png) |

## Using it in Xcode

Create a new iOS App project (SwiftUI lifecycle), delete the generated
`ContentView.swift` and `App` file, and drag the three files from `Sunrise/`
into the project. iOS 17+ (uses `foregroundStyle` and `#Preview`).
