//
//  OutOfWordsView.swift
//  InTheMannerOf
//
//  Screen shown when all words at a difficulty level are used up
//

import SwiftUI

struct OutOfWordsView: View {
    let difficulty: Difficulty?
    let onResetCurrentLevel: () -> Void
    let onResetAll: () -> Void

    var body: some View {
        VStack(spacing: 30) {
            VStack(spacing: 16) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.green)

                Text("All Words Used!")
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(.white)

                Text(messageText)
                    .font(.system(size: 18))
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }

            VStack(spacing: 16) {
                Button(action: onResetCurrentLevel) {
                    Text(resetButtonText)
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.blue.opacity(0.8))
                        .cornerRadius(12)
                }

                Button(action: onResetAll) {
                    Text("Reset All Words")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(Color.orange.opacity(0.8))
                        .cornerRadius(12)
                }
            }
            .padding(.horizontal, 40)
        }
    }

    private var messageText: String {
        if let difficulty = difficulty {
            return "You've used all the \(difficulty.rawValue.lowercased()) words! Reset to play again."
        } else {
            return "You've used all available words! Reset to play again."
        }
    }

    private var resetButtonText: String {
        if let difficulty = difficulty {
            return "Reset \(difficulty.rawValue) Words"
        } else {
            return "Reset Random Words"
        }
    }
}

#Preview {
    ZStack {
        AnimatedBackgroundView()
        OutOfWordsView(difficulty: .medium) {
            print("Reset medium")
        } onResetAll: {
            print("Reset all")
        }
    }
}

#Preview("Random Mode") {
    ZStack {
        AnimatedBackgroundView()
        OutOfWordsView(difficulty: nil) {
            print("Reset random")
        } onResetAll: {
            print("Reset all")
        }
    }
}
