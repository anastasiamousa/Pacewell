//
//  ContentView.swift
//  Pacewell
//
//  Created by Mousa, Anastasia on 3/12/26.
//

import SwiftUI

struct ContentView: View {
    @Environment(\.accessibilityReduceMotion)
    private var reduceMotion
    @State private var showSplash = true

    var body: some View {
        ZStack {
            if showSplash {
                SplashView {
                    withAnimation(reduceMotion ? nil : .easeOut(duration: 0.2)) {
                        showSplash = false
                    }
                }
                .transition(.opacity)
            } else {
                NavigationStack {
                    TodayView()
                }
                .transition(.opacity)
            }
        }
    }
}

#Preview {
    ContentView()
}
