//
//  PacewellCard.swift
//  Pacewell
//
//  Created by Mousa, Anastasia on 6/12/26.
//


import SwiftUI

struct PacewellCard<Content: View>: View {

    @ViewBuilder
    let content: Content
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
            .padding(PacewellSpacing.lg)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                Color("SurfacePrimary"),
                in: RoundedRectangle(
                    cornerRadius: PacewellRadius.lg
                )
            )
    }
}

#Preview {
    PacewellCard {
        VStack(alignment: .leading, spacing: PacewellSpacing.sm) {
            Text("Today's Workout")
                .font(PacewellTypography.headline)
                .foregroundStyle(Color("TextPrimary"))

            Text("Easy Run / Walk")
                .font(PacewellTypography.body)
                .foregroundStyle(Color("TextSecondary"))
        }
    }
    .padding(PacewellSpacing.md)
    .background(Color("BackgroundPrimary"))
}
