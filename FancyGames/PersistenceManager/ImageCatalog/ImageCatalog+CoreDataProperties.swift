//
//  ImageCatalog+CoreDataProperties.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 5/10/22.
//
//

import Foundation
import CoreData


extension ImageCatalog {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<ImageCatalog> {
        return NSFetchRequest<ImageCatalog>(entityName: "ImageCatalog")
    }

    @NSManaged public var name: String?
    @NSManaged public var category: String?
    @NSManaged public var completed: Int32

}

extension ImageCatalog : Identifiable {

}
