//
//  ImageCatalog+CoreDataProperties.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 5/10/22.
//
//

import Foundation
import CoreData
import SwiftUI

extension ImageCatalog {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ImageCatalog> {
        return NSFetchRequest<ImageCatalog>(entityName: "ImageCatalog")
    }

    @NSManaged public var name: String?
    @NSManaged public var category: String?
    @NSManaged public var completed: Int32

    public var unwrappedCompleted: Int {
        Int(completed)
    }
    
    public var unwrappedCategory: String {
        category ?? "Pets"
    }
    
    public var unwrappedName: String {
        name ?? ""
    }
}

extension FetchedResults where Element == ImageCatalog {
    func uniqueFound() -> Int {
        return self.filter({ $0.unwrappedCompleted > 0 }).count
    }
    
    func totalFound() -> Int {
        var counter = 0
        self.forEach {
            counter += Int($0.unwrappedCompleted)
        }
        return counter
    }
    
    func printFound() {
        print(self.filter({ $0.unwrappedCompleted > 0 }).map({$0.name!}))
    }
}

extension ImageCatalog : Identifiable {

}
