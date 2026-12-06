//
//  DesignSystemPreview.swift
//  Pacewell
//
//  Created by Mousa, Anastasia on 6/12/26.
//


import SwiftUI

struct DesignSystemPreview: View {

    private let colors: [(name: String, color: Color)] = [
        ("BrandPrimary", Color("BrandPrimary")),
        ("BackgroundPrimary", Color("BackgroundPrimary")),
        ("SurfacePrimary", Color("SurfacePrimary")),
        ("TextPrimary", Color("TextPrimary")),
        ("TextSecondary", Color("TextSecondary"))
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: PacewellSpacing.lg) {
                Text("Pacewell")
                    .font(PacewellTypography.largeTitle)
                    .foregroundStyle(Color("TextPrimary"))

                Text("Design System · Color Palette")
                    .font(PacewellTypography.secondary)
                    .foregroundStyle(Color("TextSecondary"))

                ForEach(colors, id: \.name) { item in
                    HStack(spacing: PacewellSpacing.md) {
                        RoundedRectangle(cornerRadius: PacewellRadius.md)
                            .fill(item.color)
                            .frame(width: 64, height: 64)
                            .overlay {
                                RoundedRectangle(cornerRadius: PacewellRadius.md)
                                    .strokeBorder(
                                        Color("TextSecondary").opacity(0.15)
                                    )
                            }

                        Text(item.name)
                            .font(PacewellTypography.headline)
                            .foregroundStyle(Color("TextPrimary"))

                        Spacer()
                    }
                }
            }
            .padding(PacewellSpacing.lg)
        }
        .background(Color("BackgroundPrimary"))
    }
}

#Preview {
    DesignSystemPreview()
}
