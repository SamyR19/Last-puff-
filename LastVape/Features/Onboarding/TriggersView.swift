import SwiftUI

/// What sets off a craving — multi-select pills. Used to personalise the coach.
struct TriggersView: View {
    @Bindable var draft: OnboardingDraft

    private let options = [
        "Stress", "After meals", "With friends", "Boredom",
        "Driving", "Drinking", "Studying", "Waking up", "Anxiety"
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Space.l) {
            QuestionTitle(symbol: "bolt.fill",
                          title: "When do you usually reach for it?",
                          subtitle: "Pick all that fit. The coach uses these to help in the moment.")

            VStack(spacing: Theme.Space.s) {
                ForEach(options, id: \.self) { option in
                    OptionPill(title: option, selected: draft.triggers.contains(option)) {
                        if draft.triggers.contains(option) {
                            draft.triggers.remove(option)
                        } else {
                            draft.triggers.insert(option)
                        }
                    }
                }
            }
        }
    }
}
