//
//  ContentView.swift
//  dekat
//
//  Created by Zildjian Vito  on 25/04/26.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var appState: AppState
    @State private var onboardingStep = 0
    @State private var userName = ""
    @State private var partnerName = ""
    @State private var meetAgainDate = Calendar.current.date(byAdding: .day, value: 24, to: .now) ?? .now
    @State private var inviteCode = InviteCodeGenerator.generate()

    var body: some View {
        if appState.hasCompletedOnboarding {
            MainTabView()
        } else {
            NavigationStack {
                onboardingContent
            }
        }
    }

    @ViewBuilder
    private var onboardingContent: some View {
        switch onboardingStep {
        case 0:
            WelcomeView {
                onboardingStep = 1
            }
        case 1:
            OnboardingNameView(userName: $userName, partnerName: $partnerName) {
                onboardingStep = 2
            }
        case 2:
            OnboardingRelationshipView {
                onboardingStep = 3
            } onJoin: {
                onboardingStep = 4
            }
        case 3:
            PartnerInviteView(inviteCode: inviteCode) {
                onboardingStep = 5
            }
        case 4:
            JoinPartnerView {
                onboardingStep = 5
            }
        default:
            MeetAgainSetupView(meetAgainDate: $meetAgainDate) { date in
                appState.completeOnboarding(
                    userName: userName,
                    partnerName: partnerName,
                    meetAgainDate: date,
                    inviteCode: inviteCode
                )
            }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(AppState(hasCompletedOnboarding: false))
}
