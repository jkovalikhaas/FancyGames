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
    @NSManaged public var totals: [Int]?

    public var unwrappedCompleted: Int {
        Int(completed)
    }
    
    public var unwrappedCategory: String {
        category ?? "Pets"
    }
    
    public var unwrappedName: String {
        name ?? ""
    }
    
    public var unwrappedTotals: [Int] {
        totals ?? Array(repeating: 0, count: 4)
    }
}

extension ImageCatalog {
    func updateTotals(save: ImageCatalog?, index: Int) {
        var array = Array(repeating: 0, count: 4)
        if let temp = save {
            array = temp.unwrappedTotals
        }
        array[index] += 1
        totals = array
    }
}

extension FetchedResults where Element == ImageCatalog {
    func fetched() -> [ImageCatalog] {
        return self.map({$0})
    }
        
    func getCompleted() -> [ImageCatalog] {
        return self.filter({ $0.isCompleted() })
    }
    
    func getCompleted(index: Int) -> [ImageCatalog] {
        return self.filter({ $0.isCompleted(index: index) })
    }
    
    func hideCompleted() -> [ImageCatalog] {
        return self.filter({ !$0.isCompleted() })
    }
    
    func hideCompleted(index: Int) -> [ImageCatalog] {
        return self.filter({ !$0.isCompleted(index: index) })
    }
    
    func allCompleted() -> Bool {
        self.getCompleted().count == self.count
    }
    
    func allCompleted(index: Int) -> Bool {
        self.getCompleted(index: index).count == self.count
    }
    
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
    
    func getByName(_ name: String) -> ImageCatalog {
        return self.filter({ $0.unwrappedName == name }).first!
    }
    
    func printFound() {
        print(self.filter({ $0.unwrappedCompleted > 0 }).map({$0.name!}))
    }
}

extension ImageCatalog {
    func isCompleted() -> Bool {
        return self.unwrappedTotals.filter({
            $0 > 0
        }).count == 4
    }
    
    func isCompleted(index: Int) -> Bool {
        return self.unwrappedTotals[index] > 0
    }
}

extension ImageCatalog : Identifiable {

}
