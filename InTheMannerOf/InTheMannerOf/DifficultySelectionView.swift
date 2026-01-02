//
//  DifficultySelectionView.swift
//  InTheMannerOf
//
//  Difficulty selection screen for new games
//

import SwiftUI

struct DifficultySelectionView: View {
    @Environment(\.dismiss) private var dismiss
    let onSelect: (Difficulty?) -> Void

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Choose Difficulty")
                    .font(.title2)
                    .fontWeight(.bold)
                    .padding(.top, 20)

                VStack(spacing: 16) {
                    DifficultyButton(
                        title: "Easy",
                        description: "Simple, common adverbs",
                        color: .green,
                        difficulty: .easy,
                        onSelect: onSelect,
                        dismiss: dismiss
                    )

                    DifficultyButton(
                        title: "Medium",
                        description: "Moderate challenge",
                        color: .orange,
                        difficulty: .medium,
                        onSelect: onSelect,
                        dismiss: dismiss
                    )

                    DifficultyButton(
                        title: "Hard",
                        description: "Tricky words to act out",
                        color: .red,
                        difficulty: .hard,
                        onSelect: onSelect,
                        dismiss: dismiss
                    )

                    DifficultyButton(
                        title: "Random",
                        description: "Any difficulty level",
                        color: .purple,
                        difficulty: nil,
                        onSelect: onSelect,
                        dismiss: dismiss
                    )
                }
                .padding(.horizontal)

                Spacer()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct DifficultyButton: View {
    let title: String
    let description: String
    let color: Color
    let difficulty: Difficulty?
    let onSelect: (Difficulty?) -> Void
    let dismiss: DismissAction

    var body: some View {
        Button(action: {
            onSelect(difficulty)
            dismiss()
        }) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(.primary)

                    Text(description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .foregroundColor(.secondary)
            }
            .padding()
            .background(color.opacity(0.1))
            .cornerRadius(12)
        }
    }
}

#Preview {
    DifficultySelectionView { difficulty in
        print("Selected: \(difficulty?.rawValue ?? "Random")")
    }
}
