//
//  StartView.swift
//  InTheMannerOf
//
//  Initial start screen with New Game and How To Play options
//

import SwiftUI

struct StartView: View {
    let onNewGame: () -> Void
    let onHowToPlay: () -> Void

    var body: some View {
        VStack(spacing: 40) {
            Spacer()

            // Title
            VStack(spacing: 12) {
                Text("In the Manner of...")
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .shadow(color: .black.opacity(0.3), radius: 2, x: 0, y: 2)

                Text("The charades party game")
                    .font(.system(size: 20))
                    .foregroundColor(.white.opacity(0.8))
                    .shadow(color: .black.opacity(0.2), radius: 1, x: 0, y: 1)
            }

            Spacer()

            // Buttons
            VStack(spacing: 20) {
                Button(action: onNewGame) {
                    HStack {
                        Image(systemName: "play.fill")
                            .font(.system(size: 24))
                        Text("New Game")
                            .font(.system(size: 28, weight: .semibold))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                    .background(Color.white.opacity(0.25))
                    .cornerRadius(15)
                    .shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 2)
                }

                Button(action: onHowToPlay) {
                    HStack {
                        Image(systemName: "book.fill")
                            .font(.system(size: 24))
                        Text("How To Play")
                            .font(.system(size: 28, weight: .semibold))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                    .background(Color.white.opacity(0.15))
                    .cornerRadius(15)
                    .shadow(color: .black.opacity(0.2), radius: 4, x: 0, y: 2)
                }
            }
            .padding(.horizontal, 40)

            Spacer()
        }
    }
}

#Preview {
    ZStack {
        AnimatedBackgroundView()
        StartView {
            print("New Game tapped")
        } onHowToPlay: {
            print("How To Play tapped")
        }
    }
}
