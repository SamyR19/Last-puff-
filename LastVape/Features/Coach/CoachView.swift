import SwiftUI

struct CoachView: View {
    @Environment(AppState.self) private var app
    @State private var service = CoachService()

    @State private var messages: [CoachMessage] = [
        .init(role: .coach, text: "Hey — I'm here. What's the craving feel like right now?"),
        .init(role: .user, text: "Pretty strong. I'm stressed about work and I always vape on breaks."),
        .init(role: .coach, text: "That makes total sense — stress is your loudest trigger. The urge will peak and fade in a few minutes. Step away from the desk and take 5 slow breaths before you decide anything."),
        .init(role: .user, text: "Okay. Doing that now.")
    ]
    @State private var draft = ""
    @State private var isTyping = false
    @State private var madeIt = false

    var body: some View {
        NavigationStack {
            ZStack {
                AppBackground()

                VStack(spacing: 0) {
                    // Free-tier usage banner.
                    if !app.isPro {
                        usageBanner
                    }

                    ScrollViewReader { proxy in
                        ScrollView {
                            LazyVStack(spacing: Theme.Space.m) {
                                ForEach(messages) { msg in
                                    ChatBubble(message: msg).id(msg.id)
                                }
                                if isTyping {
                                    TypingBubble().id("typing")
                                }
                            }
                            .padding(Theme.Space.m)
                        }
                        .onChange(of: messages.count) {
                            withAnimation { proxy.scrollTo(messages.last?.id, anchor: .bottom) }
                        }
                    }

                    composer
                }
            }
            .navigationTitle("Craving Coach")
            .navigationBarTitleDisplayMode(.inline)
            .overlay {
                if madeIt { madeItOverlay }
            }
        }
    }

    private var usageBanner: some View {
        HStack(spacing: Theme.Space.s) {
            Image(systemName: "sparkles").foregroundStyle(Theme.Palette.dawn)
            Text("\(app.freeCoachUsesRemaining) of 3 free chats left today")
                .font(.caption)
                .foregroundStyle(Theme.Palette.fog)
            Spacer()
            Text("Go Pro")
                .font(.caption.weight(.semibold))
                .foregroundStyle(Theme.Palette.breath)
        }
        .padding(.horizontal, Theme.Space.m)
        .padding(.vertical, Theme.Space.s)
        .glassCapsule()
        .padding(.horizontal, Theme.Space.m)
        .padding(.top, Theme.Space.s)
    }

    private var composer: some View {
        VStack(spacing: Theme.Space.s) {
            Button {
                withAnimation(.spring) { madeIt = true }
            } label: {
                HStack(spacing: Theme.Space.s) {
                    Image(systemName: "checkmark.seal.fill")
                    Text("I made it through")
                }
                .font(.bodyMed)
                .foregroundStyle(Theme.Palette.deepwater)
                .frame(maxWidth: .infinity)
                .padding(.vertical, Theme.Space.s + 4)
                .background(Capsule().fill(Theme.Palette.dawn))
            }
            .buttonStyle(.plain)

            HStack(spacing: Theme.Space.s) {
                TextField("Tell the coach what's up…", text: $draft, axis: .vertical)
                    .font(.bodyText)
                    .foregroundStyle(Theme.Palette.mist)
                    .lineLimit(1...4)
                    .padding(.horizontal, Theme.Space.m)
                    .padding(.vertical, Theme.Space.s + 2)
                    .glassCapsule()

                Button {
                    send()
                } label: {
                    Image(systemName: "arrow.up")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(Theme.Palette.deepwater)
                        .frame(width: 44, height: 44)
                        .background(Circle().fill(
                            draft.trimmingCharacters(in: .whitespaces).isEmpty
                            ? Theme.Palette.fog : Theme.Palette.breath))
                }
                .buttonStyle(.plain)
                .disabled(draft.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
        .padding(Theme.Space.m)
    }

    private var madeItOverlay: some View {
        ZStack {
            Color.black.opacity(0.5).ignoresSafeArea()
            VStack(spacing: Theme.Space.m) {
                Image(systemName: "checkmark.seal.fill")
                    .font(.system(size: 56))
                    .foregroundStyle(Theme.Palette.dawn)
                Text("You rode it out.")
                    .font(.title)
                    .foregroundStyle(Theme.Palette.mist)
                Text("That craving lost. Every time you do this, the next one gets quieter.")
                    .font(.bodyText)
                    .foregroundStyle(Theme.Palette.fog)
                    .multilineTextAlignment(.center)
                PrimaryButton(title: "Back to it") {
                    withAnimation { madeIt = false }
                }
            }
            .padding(Theme.Space.xl)
            .glassCard()
            .padding(Theme.Space.l)
        }
        .transition(.opacity)
    }

    private func send() {
        let text = draft.trimmingCharacters(in: .whitespaces)
        guard !text.isEmpty else { return }
        messages.append(.init(role: .user, text: text))
        draft = ""
        isTyping = true
        Task {
            let reply = await service.reply(to: text, why: app.why,
                                            trigger: app.triggers.first, intensity: 6)
            isTyping = false
            messages.append(.init(role: .coach, text: reply))
        }
    }
}
