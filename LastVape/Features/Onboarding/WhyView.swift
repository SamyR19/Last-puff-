import SwiftUI

/// "Why" — the anchor the whole app leans on. Free text + quick-pick chips.
struct WhyView: View {
    @Bindable var draft: OnboardingDraft
    @FocusState private var focused: Bool

    private let suggestions = [
        "My health", "Save money", "For my family",
        "Breathe easier", "Be in control", "The smell"
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Space.l) {
            QuestionTitle(symbol: "target",
                          title: "Why are you quitting?",
                          subtitle: "We'll bring this back when a craving hits. Be honest — it's just for you.")

            ZStack(alignment: .topLeading) {
                if draft.why.isEmpty {
                    Text("e.g. I want to run without gasping…")
                        .font(.bodyText)
                        .foregroundStyle(Theme.Palette.fog)
                        .padding(.horizontal, Theme.Space.m + 2)
                        .padding(.vertical, Theme.Space.m)
                }
                TextEditor(text: $draft.why)
                    .focused($focused)
                    .font(.bodyText)
                    .foregroundStyle(Theme.Palette.mist)
                    .scrollContentBackground(.hidden)
                    .padding(Theme.Space.s)
                    .frame(minHeight: 110)
            }
            .glassCard()

            FlowChips(items: suggestions) { chip in
                if draft.why.isEmpty {
                    draft.why = chip
                } else if !draft.why.localizedCaseInsensitiveContains(chip) {
                    draft.why += draft.why.hasSuffix(" ") ? chip : ", \(chip.lowercased())"
                }
            }
        }
        .onAppear { focused = false }
    }
}

/// Simple wrapping chip row used for quick-picks.
struct FlowChips: View {
    let items: [String]
    let onTap: (String) -> Void

    var body: some View {
        let columns = [GridItem(.adaptive(minimum: 110), spacing: Theme.Space.s)]
        LazyVGrid(columns: columns, alignment: .leading, spacing: Theme.Space.s) {
            ForEach(items, id: \.self) { item in
                Button { onTap(item) } label: {
                    Text(item)
                        .font(.caption)
                        .foregroundStyle(Theme.Palette.mist)
                        .padding(.horizontal, Theme.Space.m)
                        .padding(.vertical, Theme.Space.s)
                        .glassCapsule()
                }
                .buttonStyle(.plain)
            }
        }
    }
}
