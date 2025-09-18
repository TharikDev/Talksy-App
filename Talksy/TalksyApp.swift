//
//  TalksyApp.swift
//  Talksy
//
//  Created by Marberx Technologies on 18/09/25.
//

import SwiftUI

@main
struct TalksyApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
