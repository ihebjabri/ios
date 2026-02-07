//
//  HeaderView.swift
//  ToDoList
//
//

import SwiftUI

struct HeaderView: View {
    let title: String
    let subtitle: String
    let foregroundColor: Color
    let angleRotation: Double

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                RoundedRectangle(cornerRadius: 0)
                    .foregroundColor(foregroundColor)
                    .rotationEffect(Angle(degrees: angleRotation))

                VStack(spacing: AppSpacing.sm) {
                    Text(title)
                        .font(AppTheme.Typography.display)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .accessibilityAddTraits(.isHeader)

                    Text(subtitle)
                        .font(AppTheme.Typography.title1)
                        .foregroundColor(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                }
                .padding(.top, AppSpacing.xxl * 2)
                .padding(.horizontal, AppSpacing.xl)
            }
            .frame(
                width: geometry.size.width * 3,
                height: 300
            )
            .offset(y: -150)
        }
        .frame(height: 300)
        .clipped()
    }
}

#Preview {
    HeaderView(
        title: "Title",
        subtitle: "Subtitle",
        foregroundColor: Color.blue,
        angleRotation: 15
    )
}
