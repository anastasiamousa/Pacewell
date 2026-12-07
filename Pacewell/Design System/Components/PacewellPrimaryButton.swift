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
        }
        .buttonStyle(PacewellPrimaryButtonStyle())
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
