//
//  TodayView.swift
//  Pacewell
//
//  Created by Mousa, Anastasia on 6/12/26.
//

import SwiftUI

struct TodayView: View {

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: PacewellSpacing.lg) {
                header
                workoutCard
                coachNote
               
                NavigationLink {
                    WorkoutDetailsView()
                } label: {
                    Text("View Today's Workout")
                }
                .buttonStyle(PacewellPrimaryButtonStyle())

            }
            .padding(PacewellSpacing.lg)
        }
        .background(Color("BackgroundPrimary"))
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: PacewellSpacing.sm) {
            Text("PACEWELL")
                .font(PacewellTypography.caption)
                .foregroundStyle(Color("BrandPrimary"))

            Text("One step at a time.")
                .font(PacewellTypography.largeTitle)
                .foregroundStyle(Color("TextPrimary"))

            Text("Your journey to Zürich 10K")
                .font(PacewellTypography.secondary)
                .foregroundStyle(Color("TextSecondary"))
        }
    }

    private var workoutCard: some View {
        PacewellCard {
            VStack(alignment: .leading, spacing: PacewellSpacing.md) {
                Text("TODAY'S WORKOUT")
                    .font(PacewellTypography.caption)
                    .foregroundStyle(Color("BrandPrimary"))

                Text("Easy Run / Walk")
                    .font(PacewellTypography.title)
                    .foregroundStyle(Color("TextPrimary"))

                Text("30 min · Easy effort")
                    .font(PacewellTypography.secondary)
                    .foregroundStyle(Color("TextSecondary"))

                Divider()

                Text(
                    "5 min warm-up · 4 × (3 min run + 2 min walk) · 5 min cool-down"
                )
                .font(PacewellTypography.body)
                .foregroundStyle(Color("TextSecondary"))
            }
        }
    }

    private var coachNote: some View {
        PacewellCard {
            VStack(alignment: .leading, spacing: PacewellSpacing.sm) {
                Text("Coach's Note")
                    .font(PacewellTypography.headline)
                    .foregroundStyle(Color("BrandPrimary"))

                Text("Focus on building consistency, not speed.")
                    .font(PacewellTypography.body)
                    .foregroundStyle(Color("TextSecondary"))
            }
        }
    }
}

#Preview {
    TodayView()
}

