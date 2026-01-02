//
//  AnimatedBackgroundView.swift
//  InTheMannerOf
//
//  Animated gradient background with subtle movement
//

import SwiftUI

struct AnimatedBackgroundView: View {
    @State private var animateGradient = false

    // Different color schemes that rotate
    private let gradientSets: [[Color]] = [
        [.blue, .purple],
        [.purple, .pink],
        [.pink, .orange],
        [.orange, .yellow],
        [.yellow, .green],
        [.green, .blue]
    ]

    @State private var currentGradientIndex = 0

    var body: some View {
        LinearGradient(
            colors: gradientSets[currentGradientIndex].map { $0.opacity(0.6) },
            startPoint: animateGradient ? .topLeading : .bottomLeading,
            endPoint: animateGradient ? .bottomTrailing : .topTrailing
        )
        .ignoresSafeArea()
        .onAppear {
            // Subtle gradient animation
            withAnimation(.easeInOut(duration: 3.0).repeatForever(autoreverses: true)) {
                animateGradient = true
            }

            // Slowly cycle through different color schemes
            Timer.scheduledTimer(withTimeInterval: 10.0, repeats: true) { _ in
                withAnimation(.easeInOut(duration: 2.0)) {
                    currentGradientIndex = (currentGradientIndex + 1) % gradientSets.count
                }
            }
        }
    }
}

#Preview {
    AnimatedBackgroundView()
}
