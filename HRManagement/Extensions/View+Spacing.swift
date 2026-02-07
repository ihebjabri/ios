//
//  View+Spacing.swift
//  ToDoList
//
//

import SwiftUI

extension View {
    /// Apply standard card padding
    func cardPadding() -> some View {
        padding(AppSpacing.cardPadding)
    }

    /// Apply screen edge padding
    func screenPadding() -> some View {
        padding(AppSpacing.screenPadding)
    }

    /// Apply list item padding
    func listItemPadding() -> some View {
        padding(AppSpacing.listItemPadding)
    }

    /// Apply standard shadow
    func standardShadow(_ shadow: Shadow = AppSpacing.shadowCard) -> some View {
        self.shadow(color: shadow.color, radius: shadow.radius, x: shadow.x, y: shadow.y)
    }
}
