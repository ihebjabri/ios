//
//  AppAnimation.swift
//  ToDoList
//
//  Standardized animation system for consistent motion throughout the app
//  Provides fluid, accessible animations with consistent timing
//

import SwiftUI

/// Standardized animation system ensuring consistent motion throughout the app
/// All animations follow iOS design guidelines for optimal user experience
enum AppAnimation {
    // MARK: - Duration Constants

    /// Ultra fast duration (0.15s) - For immediate feedback and micro-interactions
    static let durationUltraFast: Double = 0.15

    /// Fast duration (0.25s) - For quick interactions and state changes
    static let durationFast: Double = 0.25

    /// Medium duration (0.4s) - Default for most UI transitions
    static let durationMedium: Double = 0.4

    /// Slow duration (0.6s) - For deliberate, attention-drawing transitions
    static let durationSlow: Double = 0.6

    /// Ultra slow duration (0.8s) - For dramatic effects and complex transitions
    static let durationUltraSlow: Double = 0.8

    // MARK: - Delay Constants

    /// Stagger delay (0.05s) - For sequential animations in lists
    static let delayStagger: Double = 0.05

    /// Short delay (0.1s) - Brief pause before animation
    static let delayShort: Double = 0.1

    /// Medium delay (0.2s) - Standard pause for chained animations
    static let delayMedium: Double = 0.2

    /// Long delay (0.3s) - Extended pause for dramatic effect
    static let delayLong: Double = 0.3

    // MARK: - Pre-configured Animations

    /// Button tap feedback - Quick scale animation
    static let buttonTap: Animation = .easeInOut(duration: durationUltraFast)

    /// Standard UI transitions - Smooth state changes
    static let uiTransition: Animation = .easeInOut(duration: durationFast)

    /// Content changes - Data updates and content replacement
    static let contentChange: Animation = .easeInOut(duration: durationMedium)

    /// Page transitions - Navigation between screens
    static let pageTransition: Animation = .easeInOut(duration: durationMedium)

    /// Modal presentation - Sheet and overlay animations
    static let modalPresentation: Animation = .easeOut(duration: durationSlow)

    /// List item animations - Row insertions, deletions, updates
    static let listItemAnimation: Animation = .easeInOut(duration: durationFast)

    // MARK: - Spring Animations

    /// Interactive spring - Responsive elements
    static let springInteractive: Animation = .spring(response: 0.4, dampingFraction: 0.8, blendDuration: 0.1)

    /// Gentle spring - Subtle bouncy effects
    static let springGentle: Animation = .spring(response: 0.6, dampingFraction: 0.9, blendDuration: 0.1)

    /// Bouncy spring - Playful interactions
    static let springBouncy: Animation = .spring(response: 0.5, dampingFraction: 0.6, blendDuration: 0.1)
}
