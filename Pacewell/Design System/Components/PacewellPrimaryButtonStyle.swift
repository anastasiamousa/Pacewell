//
//  PacewellPrimaryButtonStyle.swift
//  Pacewell
//
//  Created by Mousa, Anastasia on 7/12/26.
//

import SwiftUI

struct PacewellPrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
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
            .opacity(configuration.isPressed ? 0.8 : 1)
    }
}
