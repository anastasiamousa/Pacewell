//
//  SplashView.swift
//  Pacewell
//
//  Created by Mousa, Anastasia on 7/12/26.
//

import SwiftUI

struct SplashView: View {
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion
    @State private var step = false
    @State private var showTitle = false
    @State private var showTagline = false
    let onFinished: () -> Void

    var body: some View {
        ZStack {
            Color("BackgroundPrimary")
                .ignoresSafeArea()

            VStack(spacing: PacewellSpacing.sm) {
                Image("PacewellLogo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 140, height: 140)
                    .offset(x: step ? 0 : -8, y: step ? -5 : 0)
                    .scaleEffect(step ? 1.04 : 1)

                Text("pacewell.")
                    .font(.system(
                        size: 32,
                        weight: .bold,
                        design: .rounded
                    ))
                    .foregroundStyle(Color("BrandPrimary"))
                    .opacity(showTitle ? 1 : 0)
                    .offset(y: showTitle ? 0 : 8)

                Text("One step at a time.")
                    .font(PacewellTypography.secondary)
                    .foregroundStyle(Color("TextSecondary"))
                    .opacity(showTagline ? 1 : 0)
            }
        }
        .task {
            if reduceMotion {
                step = true
                showTitle = true
                showTagline = true
                return
            }

            withAnimation(.easeInOut(duration: 0.22).repeatCount(2, autoreverses: true)) {
                step = true
            }

            try? await Task.sleep(for: .milliseconds(260))
            guard !Task.isCancelled else { return }

            withAnimation(.easeOut(duration: 0.22)) {
                showTitle = true
            }

            try? await Task.sleep(for: .milliseconds(180))
            guard !Task.isCancelled else { return }

            withAnimation(.easeOut(duration: 0.2)) {
                showTagline = true
            }

            try? await Task.sleep(for:.milliseconds(350))
            guard !Task.isCancelled else { return }

            onFinished()
        }
    }
}

#Preview {
    SplashView(onFinished: {})
}
