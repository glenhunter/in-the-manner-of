//
//  ContentView.swift
//  InTheMannerOf
//
//  Created by Glen Hunter on 2026-01-02.
//

import SwiftUI

struct ContentView: View {
    @State private var wordBank = WordBank()
    @State private var currentWord: Adverb?
    @State private var currentDifficulty: Difficulty?
    @State private var showingSettings = false
    @State private var showingDifficultySelection = false
    @State private var showingRules = false
    @State private var outOfWords = false

    var body: some View {
        ZStack {
            // Animated background
            AnimatedBackgroundView()

            VStack(spacing: 40) {
                Spacer()

                // Main content area
                if outOfWords {
                    OutOfWordsView(difficulty: currentDifficulty) {
                        resetCurrentLevel()
                    } onResetAll: {
                        resetAllWords()
                    }
                } else if let word = currentWord {
                    VStack(spacing: 20) {
                        Text(word.word)
                            .font(.system(size: 60, weight: .bold))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .shadow(color: .black.opacity(0.3), radius: 2, x: 0, y: 2)

                        Text(word.definition)
                            .font(.system(size: 24))
                            .foregroundColor(.white.opacity(0.9))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 40)
                            .shadow(color: .black.opacity(0.2), radius: 1, x: 0, y: 1)
                    }
                    .transition(.asymmetric(
                        insertion: .scale(scale: 0.8).combined(with: .opacity),
                        removal: .scale(scale: 1.2).combined(with: .opacity)
                    ))
                    .id(word.id)
                } else {
                    StartView {
                        showingDifficultySelection = true
                    } onHowToPlay: {
                        showingRules = true
                    }
                }

                Spacer()
            }

            // Settings button in top-right
            VStack {
                HStack {
                    Spacer()
                    Button(action: { showingSettings = true }) {
                        Image(systemName: "gearshape.fill")
                            .font(.system(size: 28))
                            .foregroundColor(.white.opacity(0.8))
                            .padding(20)
                    }
                }
                Spacer()
            }

            // New word button in bottom-right (only shown when game is active)
            if currentWord != nil {
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button(action: refreshCurrentWord) {
                            Image(systemName: "arrow.clockwise")
                                .font(.system(size: 24, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(width: 60, height: 60)
                                .background(Color.white.opacity(0.3))
                                .clipShape(Circle())
                                .shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 2)
                        }
                        .padding(30)
                    }
                }
            }
        }
        .sheet(isPresented: $showingSettings) {
            SettingsView(wordBank: wordBank) { difficulty in
                startNewGame(difficulty: difficulty)
            }
        }
        .sheet(isPresented: $showingDifficultySelection) {
            DifficultySelectionView { difficulty in
                startNewGame(difficulty: difficulty)
            }
        }
        .sheet(isPresented: $showingRules) {
            RulesView()
        }
    }

    private func startNewGame(difficulty: Difficulty?) {
        currentDifficulty = difficulty
        outOfWords = false
        withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
            currentWord = wordBank.getRandomWord(difficulty: difficulty)
            if let word = currentWord {
                wordBank.markAsUsed(word)
            } else {
                // No words available
                outOfWords = true
            }
        }
    }

    private func refreshCurrentWord() {
        withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
            currentWord = wordBank.getRandomWord(difficulty: currentDifficulty)
            if let word = currentWord {
                wordBank.markAsUsed(word)
            } else {
                // No words available
                outOfWords = true
            }
        }
    }

    private func resetCurrentLevel() {
        if let difficulty = currentDifficulty {
            wordBank.resetUsedWords(for: difficulty)
        } else {
            // Random mode - reset all
            wordBank.resetAllUsedWords()
        }
        // Get a new word
        startNewGame(difficulty: currentDifficulty)
    }

    private func resetAllWords() {
        wordBank.resetAllUsedWords()
        // Get a new word
        startNewGame(difficulty: currentDifficulty)
    }
}

#Preview {
    ContentView()
}
