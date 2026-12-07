//
//  WorkoutDetailsView.swift
//  Pacewell
//
//  Created by Mousa, Anastasia on 7/12/26.
//


import SwiftUI

struct WorkoutDetailsView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: PacewellSpacing.lg) {
                header
                sessionCard
            }
            .padding(PacewellSpacing.lg)
        }
        .background(Color("BackgroundPrimary"))
        .navigationTitle("Workout Details")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: PacewellSpacing.sm) {
            Text("TODAY'S WORKOUT")
                .font(PacewellTypography.caption)
                .foregroundStyle(Color("BrandPrimary"))

            Text("Easy Run / Walk")
                .font(PacewellTypography.largeTitle)
                .foregroundStyle(Color("TextPrimary"))

            Text("30 min · Easy effort")
                .font(PacewellTypography.secondary)
                .foregroundStyle(Color("TextSecondary"))
        }
    }

    
    private var sessionCard: some View {
        PacewellCard {
            VStack(alignment: .leading, spacing: PacewellSpacing.md) {
                Text("Your session")
                    .font(PacewellTypography.headline)
                    .foregroundStyle(Color("TextPrimary"))

                Text("Warm-up · 5 min walking")
                    .foregroundStyle(Color("TextPrimary"))

                Divider()

                Text("Intervals · 4 rounds")
                    .foregroundStyle(Color("TextPrimary"))

                Text("3 min run + 2 min walk")
                    .foregroundStyle(Color("TextSecondary"))

                Divider()

                Text("Cool-down · 5 min walking")
                    .foregroundStyle(Color("TextPrimary"))
            }
            .font(PacewellTypography.body)
        }
    }

}

#Preview {
    NavigationStack {
        WorkoutDetailsView()
    }
}
