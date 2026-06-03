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
    
    
    var network = Network()
    var viewModel = HomeViewModel(network: network)
    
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
            Home_Screen(viewModel: <#HomeViewModel#>)
        }
        .modelContainer(sharedModelContainer)
    }
}
