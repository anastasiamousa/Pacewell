//
//  PacewellPrimaryButton.swift
//  Pacewell
//
//  Created by Mousa, Anastasia on 6/12/26.
//


import SwiftUI

struct PacewellPrimaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(PacewellTypography.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .padding(PacewellSpacing.md)
                .background(
                    Color("BrandPrimary"),
                    in: RoundedRectangle(
                        cornerRadius: PacewellRadius.md
                    )
                )
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    PacewellPrimaryButton(
        title: "View Today's Workout",
        action: {}
    )
    .padding(PacewellSpacing.lg)
    .background(Color("BackgroundPrimary"))
}
