//
//  Persistence.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/6/21.
//

import CoreData

class PersistenceController {

    static let shared = PersistenceController()

    let container: NSPersistentContainer

    init() {
        container = NSPersistentContainer(name: Globals.title)

        container.loadPersistentStores { description, error in
            if let error = error {
                fatalError("Error: \(error.localizedDescription)")
            }
        }
    }

    func save() {
        let context = container.viewContext

        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Couldn't save: \(error)")
            }
        }
    }
}
