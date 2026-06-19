# LastVape

A quit-vaping app built around one signature moment: a **breathing clean-time counter**.
Native SwiftUI, iOS 17+, design language "clean air, not a clinic."

> **Status: Day 1 complete** — the whole app is navigable with realistic mock data and the
> full design system applied. Persistence (Day 2) and the AI coach + paywall (Day 3) are
> scaffolded but not yet wired.

## Open & run

1. Open `LastVape.xcodeproj` in **Xcode 26 or newer** (required for the real Liquid Glass
   API; the app falls back to materials at runtime on iOS 17–25).
2. Select the **LastVape** scheme and run on a simulator or a real iPhone.
3. Deployment target is **iOS 17.0**.

No Swift packages to resolve yet — Day 1 has zero dependencies. RevenueCat goes in on Day 3.

## What's here

- **Onboarding** — Welcome → Why → Usage → Triggers → personalised Projection → Paywall.
- **Home** — the hero breathing counter, money saved, streak, next milestone, "Craving?" CTA.
- **Coach** — chat UI (mock replies) with the free 3/day banner and "I made it through".
- **Check-in** — clean/slipped toggle + craving-intensity slider + note + recent history.
- **Progress** — days clean, savings, 30-day grid, full recovery-milestone timeline.
- **You** — why, quit date, usage facts, subscription row, restart counter.

## Design system

Everything flows through `LastVape/Theme/`:

- `Theme.swift` — color tokens (`deepwater`/`surface`/`breath`/`dawn`/`mist`/`fog`),
  `Color(hex:)`, the type scale (SF Pro Rounded), spacing grid, radii.
- `GlassEffect.swift` — `liquidGlass`, `glassCard()`, `glassCapsule()`, `GlassGroup`.
  Real `.glassEffect` on iOS 26+, material fallback below.
- `Components/` — `BreathingRing`, `CounterView`, `PrimaryButton`, `StatCard`,
  `ChatBubble`, `MilestoneRow`.

The counter is the only place we're bold. Everything else stays quiet.

## Project layout

```
LastVape/
  LastVapeApp.swift          @main, injects AppState, sets dark + breath tint
  Theme/                     design system + components
  Models/                    AppState (@Observable, Codable), CheckIn, Milestone
  Features/                  Onboarding, Paywall, Home, Coach, CheckIn, Progress, Profile
  Services/                  Time, Money, Milestones, CoachService (Day 3 stub)
Supabase/functions/craving-coach/index.ts   Edge function (Day 3) — holds the Anthropic secret
```

## Remaining (per the build plan)

- **Day 2** — wire `AppState` to UserDefaults; onboarding writes real values; check-ins persist
  and update the streak; restart sets `quitAt`; coach daily cap.
- **Day 3** — deploy the Supabase edge function (`ANTHROPIC_API_KEY` as a secret),
  point `CoachService` at it; add RevenueCat (`pro` entitlement) and wire the paywall;
  app icon, launch screen, Archive → TestFlight.
