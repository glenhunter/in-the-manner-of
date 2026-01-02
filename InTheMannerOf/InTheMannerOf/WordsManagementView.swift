//
//  WordsManagementView.swift
//  InTheMannerOf
//
//  Admin screen for managing word lists
//

import SwiftUI

struct WordsManagementView: View {
    @Environment(\.dismiss) private var dismiss
    var wordBank: WordBank

    @State private var showingResetConfirmation = false
    @State private var resetTarget: ResetTarget = .all

    enum ResetTarget {
        case easy, medium, hard, all

        var displayName: String {
            switch self {
            case .easy: return "Easy"
            case .medium: return "Medium"
            case .hard: return "Hard"
            case .all: return "All"
            }
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section("Statistics") {
                    DifficultyStats(difficulty: .easy, wordBank: wordBank)
                    DifficultyStats(difficulty: .medium, wordBank: wordBank)
                    DifficultyStats(difficulty: .hard, wordBank: wordBank)
                }

                Section("Reset Words") {
                    Button(action: { confirmReset(.easy) }) {
                        HStack {
                            Image(systemName: "arrow.counterclockwise")
                                .foregroundColor(.orange)
                            Text("Reset Easy Words")
                                .foregroundColor(.primary)
                        }
                    }

                    Button(action: { confirmReset(.medium) }) {
                        HStack {
                            Image(systemName: "arrow.counterclockwise")
                                .foregroundColor(.orange)
                            Text("Reset Medium Words")
                                .foregroundColor(.primary)
                        }
                    }

                    Button(action: { confirmReset(.hard) }) {
                        HStack {
                            Image(systemName: "arrow.counterclockwise")
                                .foregroundColor(.orange)
                            Text("Reset Hard Words")
                                .foregroundColor(.primary)
                        }
                    }

                    Button(action: { confirmReset(.all) }) {
                        HStack {
                            Image(systemName: "arrow.counterclockwise.circle.fill")
                                .foregroundColor(.red)
                            Text("Reset All Words")
                                .foregroundColor(.red)
                        }
                    }
                }
            }
            .navigationTitle("Words")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
            .alert("Reset \(resetTarget.displayName) Words?", isPresented: $showingResetConfirmation) {
                Button("Cancel", role: .cancel) { }
                Button("Reset", role: .destructive) {
                    performReset()
                }
            } message: {
                Text("This will mark all \(resetTarget.displayName.lowercased()) words as unused.")
            }
        }
    }

    private func confirmReset(_ target: ResetTarget) {
        resetTarget = target
        showingResetConfirmation = true
    }

    private func performReset() {
        switch resetTarget {
        case .easy:
            wordBank.resetUsedWords(for: .easy)
        case .medium:
            wordBank.resetUsedWords(for: .medium)
        case .hard:
            wordBank.resetUsedWords(for: .hard)
        case .all:
            wordBank.resetAllUsedWords()
        }
    }
}

struct DifficultyStats: View {
    let difficulty: Difficulty
    let wordBank: WordBank

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(difficulty.displayName)
                .font(.headline)

            HStack {
                Text("Used: \(wordBank.usedCount(for: difficulty))")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Spacer()

                Text("Available: \(wordBank.availableCount(for: difficulty))")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Spacer()

                Text("Total: \(wordBank.totalCount(for: difficulty))")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    WordsManagementView(wordBank: WordBank())
}
