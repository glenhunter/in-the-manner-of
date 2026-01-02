//
//  SettingsView.swift
//  InTheMannerOf
//
//  Settings and menu screen
//

import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    var wordBank: WordBank
    var onStartNewGame: (Difficulty?) -> Void

    @State private var showingRules = false
    @State private var showingWords = false
    @State private var showingDifficultySelection = false

    var body: some View {
        NavigationStack {
            List {
                Section("Game") {
                    Button(action: { showingDifficultySelection = true }) {
                        HStack {
                            Image(systemName: "play.fill")
                                .foregroundColor(.green)
                            Text("New Game")
                                .foregroundColor(.primary)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }

                    Button(action: { showingRules = true }) {
                        HStack {
                            Image(systemName: "book.fill")
                                .foregroundColor(.blue)
                            Text("Rules")
                                .foregroundColor(.primary)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }
                }

                Section("Management") {
                    Button(action: { showingWords = true }) {
                        HStack {
                            Image(systemName: "list.bullet")
                                .foregroundColor(.green)
                            Text("Words")
                                .foregroundColor(.primary)
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $showingRules) {
                RulesView()
            }
            .sheet(isPresented: $showingWords) {
                WordsManagementView(wordBank: wordBank)
            }
            .sheet(isPresented: $showingDifficultySelection) {
                DifficultySelectionView { difficulty in
                    onStartNewGame(difficulty)
                    dismiss()
                }
            }
        }
    }
}

struct RulesView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("How to Play")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("This is a party game for 3 or more players.")
                        .font(.body)

                    VStack(alignment: .leading, spacing: 12) {
                        RuleStep(number: 1, text: "Choose one player to be the guesser")
                        RuleStep(number: 2, text: "Pass the device to all other players (not the guesser) so they can see the secret adverb")
                        RuleStep(number: 3, text: "The guesser asks players to act out activities 'in the manner of the word'")
                        RuleStep(number: 4, text: "Examples: 'In the manner of the word, ride a bicycle' or 'In the manner of the word, brush your teeth'")
                        RuleStep(number: 5, text: "The guesser can make guesses at any time")
                        RuleStep(number: 6, text: "If all players have acted and the guesser hasn't guessed correctly, reveal the word and move to the next round")
                    }

                    Text("Optional Rules")
                        .font(.title2)
                        .fontWeight(.bold)
                        .padding(.top, 10)

                    Text("Before starting, all players should agree on:")
                        .font(.body)

                    VStack(alignment: .leading, spacing: 8) {
                        BulletPoint(text: "Can actors speak while acting?")
                        BulletPoint(text: "Are charades-style clues allowed?")
                    }

                    Text("Remember: This game has no score - it's all about fun and entertainment!")
                        .font(.callout)
                        .italic()
                        .padding(.top, 10)
                }
                .padding()
            }
            .navigationTitle("Rules")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct RuleStep: View {
    let number: Int
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Text("\(number)")
                .font(.headline)
                .foregroundColor(.white)
                .frame(width: 28, height: 28)
                .background(Circle().fill(Color.blue))

            Text(text)
                .font(.body)
        }
    }
}

struct BulletPoint: View {
    let text: String

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Text("•")
                .font(.body)
            Text(text)
                .font(.body)
        }
    }
}

#Preview {
    SettingsView(wordBank: WordBank()) { _ in }
}

#Preview("Rules") {
    RulesView()
}
