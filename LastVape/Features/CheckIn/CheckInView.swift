import SwiftUI

struct CheckInView: View {
    @Environment(AppState.self) private var app

    @State private var status: CheckIn.Status = .clean
    @State private var intensity: Double = 3
    @State private var note: String = ""
    @State private var justSaved = false

    var body: some View {
        NavigationStack {
            ZStack {
                AppBackground()

                ScrollView {
                    VStack(spacing: Theme.Space.l) {
                        Text("How did today go?")
                            .font(.title)
                            .foregroundStyle(Theme.Palette.mist)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        // Clean / Slipped toggle. "Slipped" is fog, never alarm red.
                        HStack(spacing: Theme.Space.s) {
                            toggleButton(.clean, "I stayed clean", "checkmark.circle.fill", Theme.Palette.breath)
                            toggleButton(.slipped, "I slipped", "arrow.counterclockwise", Theme.Palette.fog)
                        }

                        // Intensity slider.
                        VStack(alignment: .leading, spacing: Theme.Space.s) {
                            HStack {
                                Text("Strongest craving today").captionStyle()
                                Spacer()
                                Text(intensityLabel)
                                    .font(.headline)
                                    .foregroundStyle(Theme.Palette.breath)
                            }
                            Slider(value: $intensity, in: 0...10, step: 1)
                                .tint(Theme.Palette.breath)
                            HStack {
                                Text("Barely there").font(.caption).foregroundStyle(Theme.Palette.fog)
                                Spacer()
                                Text("Intense").font(.caption).foregroundStyle(Theme.Palette.fog)
                            }
                        }
                        .padding(Theme.Space.m)
                        .glassCard()

                        // Optional note.
                        VStack(alignment: .leading, spacing: Theme.Space.s) {
                            Text("Note (optional)").captionStyle()
                            ZStack(alignment: .topLeading) {
                                if note.isEmpty {
                                    Text("What helped, or what set it off…")
                                        .font(.bodyText)
                                        .foregroundStyle(Theme.Palette.fog)
                                        .padding(.horizontal, Theme.Space.s + 2)
                                        .padding(.vertical, Theme.Space.s + 2)
                                }
                                TextEditor(text: $note)
                                    .font(.bodyText)
                                    .foregroundStyle(Theme.Palette.mist)
                                    .scrollContentBackground(.hidden)
                                    .frame(minHeight: 80)
                                    .padding(Theme.Space.xs)
                            }
                        }
                        .padding(Theme.Space.m)
                        .glassCard()

                        PrimaryButton(
                            title: status == .clean ? "Log a clean day" : "Log it — day one again",
                            systemImage: status == .clean ? "checkmark" : "arrow.counterclockwise"
                        ) { save() }

                        if status == .slipped {
                            Text("Day one again. That's still progress — most people slip before they quit for good.")
                                .font(.caption)
                                .foregroundStyle(Theme.Palette.fog)
                                .multilineTextAlignment(.center)
                                .frame(maxWidth: .infinity)
                        }

                        recentHistory
                    }
                    .padding(.horizontal, Theme.Space.l)
                    .padding(.top, Theme.Space.m)
                    .padding(.bottom, Theme.Space.xl)
                }
            }
            .navigationTitle("Daily check-in")
            .navigationBarTitleDisplayMode(.inline)
            .overlay { if justSaved { savedToast } }
        }
    }

    private var intensityLabel: String {
        switch Int(intensity) {
        case 0...2: return "\(Int(intensity)) · calm"
        case 3...5: return "\(Int(intensity)) · manageable"
        case 6...8: return "\(Int(intensity)) · tough"
        default: return "\(Int(intensity)) · brutal"
        }
    }

    private func toggleButton(_ s: CheckIn.Status, _ title: String, _ symbol: String, _ color: Color) -> some View {
        Button {
            withAnimation(.spring(duration: 0.25)) { status = s }
        } label: {
            VStack(spacing: Theme.Space.s) {
                Image(systemName: symbol)
                    .font(.system(size: 22, weight: .semibold))
                Text(title)
                    .font(.bodyMed)
            }
            .foregroundStyle(status == s ? Theme.Palette.deepwater : Theme.Palette.mist)
            .frame(maxWidth: .infinity)
            .padding(.vertical, Theme.Space.l)
            .background {
                RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
                    .fill(status == s ? color : Color.clear)
            }
            .glassCard()
        }
        .buttonStyle(.plain)
        .sensoryFeedback(.selection, trigger: status)
    }

    @ViewBuilder
    private var recentHistory: some View {
        if !app.checkIns.isEmpty {
            VStack(alignment: .leading, spacing: Theme.Space.s) {
                Text("Recent").captionStyle()
                ForEach(app.checkIns.prefix(7)) { ci in
                    HStack(spacing: Theme.Space.m) {
                        Image(systemName: ci.isClean ? "checkmark.circle.fill" : "arrow.counterclockwise.circle.fill")
                            .foregroundStyle(ci.isClean ? Theme.Palette.breath : Theme.Palette.fog)
                        Text(ci.date.formatted(.dateTime.weekday(.wide).month().day()))
                            .font(.bodyText)
                            .foregroundStyle(Theme.Palette.mist)
                        Spacer()
                        Text("craving \(ci.intensity)")
                            .font(.caption)
                            .foregroundStyle(Theme.Palette.fog)
                    }
                    .padding(.vertical, Theme.Space.xs)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(Theme.Space.m)
            .glassCard()
        }
    }

    private var savedToast: some View {
        VStack {
            Spacer()
            HStack(spacing: Theme.Space.s) {
                Image(systemName: "checkmark.circle.fill").foregroundStyle(Theme.Palette.breath)
                Text("Logged. See you tomorrow.")
                    .font(.bodyMed)
                    .foregroundStyle(Theme.Palette.mist)
            }
            .padding(.horizontal, Theme.Space.l)
            .padding(.vertical, Theme.Space.m)
            .glassCapsule()
            .padding(.bottom, Theme.Space.xxl)
        }
        .transition(.move(edge: .bottom).combined(with: .opacity))
    }

    private func save() {
        // Day 2: persist into app.checkIns + update streak / quitAt on slip.
        withAnimation { justSaved = true }
        Task {
            try? await Task.sleep(for: .seconds(1.6))
            withAnimation { justSaved = false }
        }
    }
}
