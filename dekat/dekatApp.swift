//
//  dekatApp.swift
//  dekat
//
//  Created by Zildjian Vito  on 25/04/26.
//

import SwiftUI

@main
struct dekatApp: App {
    @StateObject private var appState = AppState()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
        }
    }
}
