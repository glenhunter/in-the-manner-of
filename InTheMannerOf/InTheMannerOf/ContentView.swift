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
    @State private var showingSettings = false
    @State private var showingDifficultySelection = false

    var body: some View {
        ZStack {
            // Animated background
            AnimatedBackgroundView()

            VStack(spacing: 40) {
                Spacer()

                // Main content area
                if let word = currentWord {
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
                    VStack(spacing: 20) {
                        Text("In the Manner of...")
                            .font(.system(size: 48, weight: .bold))
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                            .shadow(color: .black.opacity(0.3), radius: 2, x: 0, y: 2)

                        Text("Tap 'New Game' to begin")
                            .font(.system(size: 20))
                            .foregroundColor(.white.opacity(0.8))
                            .shadow(color: .black.opacity(0.2), radius: 1, x: 0, y: 1)
                    }
                }

                Spacer()

                // New Game Button
                Button(action: { showingDifficultySelection = true }) {
                    Text("New Game")
                        .font(.system(size: 24, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 20)
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(15)
                }
                .padding(.horizontal, 40)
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

            // New word button in bottom-right
            VStack {
                Spacer()
                HStack {
                    Spacer()
                    Button(action: { showingDifficultySelection = true }) {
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
        .sheet(isPresented: $showingSettings) {
            SettingsView(wordBank: wordBank)
        }
        .sheet(isPresented: $showingDifficultySelection) {
            DifficultySelectionView { difficulty in
                startNewGame(difficulty: difficulty)
            }
        }
    }

    private func startNewGame(difficulty: Difficulty?) {
        withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
            currentWord = wordBank.getRandomWord(difficulty: difficulty)
            if let word = currentWord {
                wordBank.markAsUsed(word)
            }
        }
    }
}

#Preview {
    ContentView()
}
