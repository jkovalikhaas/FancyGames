//
//  Structs.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 5/10/22.
//

import Foundation

struct IdentifiableInt: Identifiable {
    var id = UUID()
    var i: Int
    
    func generate(_ array: [Int]) -> [IdentifiableInt] {
        return array.map({ return IdentifiableInt(i: $0) })
    }
}
