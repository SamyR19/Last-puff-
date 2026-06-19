import SwiftUI

/// Draft values collected during onboarding. Day 2 writes these into AppState.
@Observable
final class OnboardingDraft {
    var why: String = ""
    var costPerDay: Double = 8
    var puffsPerDay: Int = 150
    var triggers: Set<String> = []
}

struct OnboardingFlow: View {
    @Environment(AppState.self) private var app

    @State private var draft = OnboardingDraft()
    @State private var step: Int = 0          // 0 welcome, 1 why, 2 usage, 3 triggers, 4 projection
    @State private var showPaywall = false

    private let lastQuestionStep = 4

    var body: some View {
        ZStack {
            AppBackground()

            switch step {
            case 0:
                WelcomeView(onStart: { advance() })
            default:
                questionScaffold
            }
        }
        .fullScreenCover(isPresented: $showPaywall) {
            PaywallView(onFinish: { finish() })
        }
    }

    // MARK: Steps 1–4 share a scaffold (progress bar + back + continue)
    private var questionScaffold: some View {
        VStack(spacing: 0) {
            OnboardingHeader(
                progress: Double(step) / Double(lastQuestionStep),
                onBack: { back() }
            )

            ScrollView {
                VStack(alignment: .leading, spacing: Theme.Space.l) {
                    switch step {
                    case 1: WhyView(draft: draft)
                    case 2: UsageView(draft: draft)
                    case 3: TriggersView(draft: draft)
                    case 4: ProjectionView(draft: draft)
                    default: EmptyView()
                    }
                }
                .padding(.horizontal, Theme.Space.l)
                .padding(.top, Theme.Space.l)
                .padding(.bottom, 120)
            }

            // Continue / final CTA pinned to the bottom.
            VStack {
                PrimaryButton(
                    title: step == lastQuestionStep ? "See my plan" : "Continue",
                    enabled: canAdvance
                ) { advance() }
            }
            .padding(.horizontal, Theme.Space.l)
            .padding(.bottom, Theme.Space.m)
        }
        .transition(.asymmetric(insertion: .move(edge: .trailing), removal: .move(edge: .leading)))
    }

    private var canAdvance: Bool {
        switch step {
        case 1: return !draft.why.trimmingCharacters(in: .whitespaces).isEmpty
        case 3: return !draft.triggers.isEmpty
        default: return true
        }
    }

    private func advance() {
        if step == lastQuestionStep {
            showPaywall = true
            return
        }
        withAnimation(.easeInOut(duration: 0.3)) { step += 1 }
    }

    private func back() {
        withAnimation(.easeInOut(duration: 0.3)) { step = max(0, step - 1) }
    }

    private func finish() {
        // Day 1: just flip into the app. Day 2 writes draft → AppState here.
        app.why = draft.why
        app.costPerDay = draft.costPerDay
        app.puffsPerDay = draft.puffsPerDay
        app.triggers = Array(draft.triggers)
        app.quitAt = .now
        showPaywall = false
        withAnimation { app.hasOnboarded = true }
    }
}

// MARK: - Shared header: back chevron + progress bar
struct OnboardingHeader: View {
    let progress: Double
    let onBack: () -> Void

    var body: some View {
        HStack(spacing: Theme.Space.m) {
            Button(action: onBack) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Theme.Palette.mist)
                    .frame(width: 36, height: 36)
                    .glassCircle()
            }
            .buttonStyle(.plain)

            GeometryReader { geo in
                ZStack(alignment: .leading) {
                    Capsule().fill(Theme.Palette.mist.opacity(0.10))
                    Capsule()
                        .fill(Theme.Palette.breath)
                        .frame(width: max(12, geo.size.width * progress))
                }
            }
            .frame(height: 10)
        }
        .padding(.horizontal, Theme.Space.l)
        .padding(.top, Theme.Space.s)
    }
}

extension View {
    func glassCircle() -> some View {
        liquidGlass(in: Circle())
    }
}

// MARK: - Question title with icon (matches the screenshot's mark + headline)
struct QuestionTitle: View {
    let symbol: String
    let title: String
    var subtitle: String? = nil

    var body: some View {
        HStack(alignment: .top, spacing: Theme.Space.m) {
            ZStack {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(
                        LinearGradient(colors: [Theme.Palette.breath, Theme.Palette.dawn],
                                       startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
                    .frame(width: 56, height: 56)
                Image(systemName: symbol)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundStyle(Theme.Palette.deepwater)
            }

            VStack(alignment: .leading, spacing: Theme.Space.xs) {
                Text(title)
                    .font(.title)
                    .foregroundStyle(Theme.Palette.mist)
                    .fixedSize(horizontal: false, vertical: true)
                if let subtitle {
                    Text(subtitle)
                        .font(.bodyText)
                        .foregroundStyle(Theme.Palette.fog)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            Spacer(minLength: 0)
        }
    }
}

// MARK: - Pill option button (the Duolingo-style choices)
struct OptionPill: View {
    let title: String
    let selected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Text(title)
                    .font(.bodyMed)
                    .foregroundStyle(Theme.Palette.mist)
                    .multilineTextAlignment(.leading)
                Spacer(minLength: Theme.Space.s)
                if selected {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(Theme.Palette.breath)
                }
            }
            .padding(.horizontal, Theme.Space.l)
            .padding(.vertical, Theme.Space.m)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background {
                Capsule(style: .continuous)
                    .fill(selected ? Theme.Palette.breath.opacity(0.14) : Color.clear)
            }
            .glassCapsule(tint: selected ? Theme.Palette.breath : nil)
            .overlay(
                Capsule().strokeBorder(
                    selected ? Theme.Palette.breath : .clear,
                    lineWidth: 1.5
                )
            )
        }
        .buttonStyle(.plain)
        .sensoryFeedback(.selection, trigger: selected)
    }
}
