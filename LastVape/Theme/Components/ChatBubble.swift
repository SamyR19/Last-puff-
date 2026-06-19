import SwiftUI

struct ChatBubble: View {
    let message: CoachMessage

    private var isUser: Bool { message.role == .user }

    var body: some View {
        HStack {
            if isUser { Spacer(minLength: Theme.Space.xl) }

            Text(message.text)
                .font(.bodyText)
                .foregroundStyle(isUser ? Theme.Palette.deepwater : Theme.Palette.mist)
                .padding(.horizontal, Theme.Space.m)
                .padding(.vertical, Theme.Space.s + 2)
                .background {
                    if isUser {
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .fill(Theme.Palette.breath)
                    } else {
                        Color.clear
                            .glassCard()
                    }
                }
                .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))

            if !isUser { Spacer(minLength: Theme.Space.xl) }
        }
    }
}

/// Three-dot "coach is typing" indicator.
struct TypingBubble: View {
    @State private var phase = 0.0
    var body: some View {
        HStack(spacing: 5) {
            ForEach(0..<3, id: \.self) { i in
                Circle()
                    .fill(Theme.Palette.fog)
                    .frame(width: 7, height: 7)
                    .opacity(phase == Double(i) ? 1 : 0.35)
            }
        }
        .padding(.horizontal, Theme.Space.m)
        .padding(.vertical, Theme.Space.s + 2)
        .glassCard()
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .frame(maxWidth: .infinity, alignment: .leading)
        .onAppear {
            withAnimation(.easeInOut(duration: 0.5).repeatForever()) { phase = 2 }
        }
    }
}
