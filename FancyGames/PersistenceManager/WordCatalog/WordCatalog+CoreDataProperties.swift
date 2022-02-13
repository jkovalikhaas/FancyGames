//
//  WordCatalog+CoreDataProperties.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 2/12/22.
//
//

import Foundation
import CoreData


extension WordCatalog {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<WordCatalog> {
        return NSFetchRequest<WordCatalog>(entityName: "WordCatalog")
    }
    
    @NSManaged public var name: String?
    @NSManaged public var found: Int32
    @NSManaged public var type: String?
    @NSManaged public var category: String?
    @NSManaged public var base: String?
    @NSManaged public var length: Int32

    public var unwrappedFound: Int {
        Int(found)
    }
    
    public var unwrappedCategory: String {
        category ?? "All"
    }
    
    public var unwrappedName: String {
        name ?? ""
    }
    
    public var unwrappedType: String {
        type ?? "All"
    }
    
    public var unwrappedBase: String {
        base ?? ""
    }
    
    public var unwrappedLength: Int {
        Int(length)
    }
}

extension WordCatalog : Identifiable {

}
