//
//  View+Animation.swift
//  ToDoList
//
//

import SwiftUI

extension View {
    /// Apply standard animation with value binding
    func standardAnimation<V: Equatable>(_ animation: Animation, value: V) -> some View {
        self.animation(animation, value: value)
    }

    /// Apply entrance animation with optional delay
    func entranceAnimation(delay: Double = 0) -> some View {
        opacity(0)
            .offset(y: 20)
            .animation(.easeOut(duration: AppAnimation.durationMedium).delay(delay), value: true)
            .onAppear {
                withAnimation(.easeOut(duration: AppAnimation.durationMedium).delay(delay)) {
                    // Trigger opacity and offset changes
                }
            }
    }

    /// Scale button effect for interactive elements
    func scaleButton() -> some View {
        scaleEffect(1.0)
            .animation(AppAnimation.springInteractive, value: false)
    }

    /// Hover effect for interactive elements
    func hoverEffect() -> some View {
        scaleEffect(1.0)
            .animation(AppAnimation.springGentle, value: false)
    }

    /// Staggered animation for list items
    func staggeredAnimation(index: Int, delay: Double = AppAnimation.delayStagger) -> some View {
        opacity(0)
            .offset(y: 30)
            .animation(
                .easeOut(duration: AppAnimation.durationMedium)
                    .delay(Double(index) * delay),
                value: true
            )
    }
}
