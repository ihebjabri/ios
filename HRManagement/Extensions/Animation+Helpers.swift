//
//  Animation+Helpers.swift
//  ToDoList
//
//

import SwiftUI

extension Animation {
    /// Create smooth fade animation
    static func smoothFade(duration: Double = AppAnimation.durationFast) -> Animation {
        .easeInOut(duration: duration)
    }

    /// Create slide animation
    static func slide(duration: Double = AppAnimation.durationMedium) -> Animation {
        .easeOut(duration: duration)
    }

    /// Create bounce animation
    static func bounce(duration: Double = AppAnimation.durationMedium) -> Animation {
        .spring(response: duration, dampingFraction: 0.7, blendDuration: 0.1)
    }
}
