//
//  ChatBotTutApp.swift
//  ChatBotTut
//
//  Created by Terrance Griffith on 6/14/26.
//

import SwiftUI
import SwiftData

@main
struct ChatBotTutApp: App {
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
            AvailabilityView()
        }
//        .modelContainer(sharedModelContainer)
    }
}
