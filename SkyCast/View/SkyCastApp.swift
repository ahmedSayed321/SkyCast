//
//  SkyCastApp.swift
//  SkyCast
//
//  Created by Me3bed on 31/05/2026.
//

import SwiftUI
import SwiftData

@main
struct SkyCastApp: App {
    
    private let container = DIContainer.shared
    private let viewModel: HomeViewModel
    
    init() {
        print("🚀 SkyCastApp initializing...")
        viewModel = container.getHomeViewModel()
        print("🚀 SkyCastApp initialized successfully")
    }
    
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            HomeScreen(viewModel: viewModel)
        }
        .modelContainer(sharedModelContainer)
    }
}
