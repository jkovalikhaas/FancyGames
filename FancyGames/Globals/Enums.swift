//
//  Enums.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/31/21.
//

import SwiftUI

enum Symbol: String {
    case BackButton = "chevron.left"
}

enum JSONFiles: String, CaseIterable {
    case Animals = "Animals"
    case Colors = "Colors"
    case Food = "Food"
    case Countries = "Countries"
    case LeagueChamps = "League Champs"
    case Pokemon = "Pokemon"
}

enum TileCategories: String, CaseIterable {
    case Random = "Random"
    case Pets = "Pets"
    case Farm = "Farm"
    case Hooved = "Hooved"
    case SmallMammals = "Small Mammals"
    case LargeMammals = "Large Mammals"
    case BigCats = "Big Cats"
    case Carnivores = "Carnivores"
    case Primates = "Primates"
    case SmallBirds = "Small Birds"
    case LargeBirds = "Large Birds"
    case Amphibian = "Amphibian"
    case SmallReptiles = "Small Reptiles"
    case LargeReptiles = "Large Reptiles"
    case Fish = "Fish"
    case Marine = "Marine"
    case Bugs = "Bugs"
    
    func getNames() -> [String] {
        switch self {
        case .Random:
            return []
        case .Pets:
            return ["0000", "986f", "f210", "da8e", "431d", "b21a", "1e49", "0219", "faae", "ec55", "0e6e"]
        case .Farm:
            return ["6a25", "1154", "6ed5", "2dd0", "4471", "b0fb", "d048", "cdfc", "0152", "23a8", "56d8", "7bbf", "aa22", "23dd", "9c4e", "1b8a", "6f60", "f807"]
        case .Hooved:
            return ["179a", "4c33", "9a62", "affa", "b559", "831f", "e37e", "41d7", "f523", "dc71", "1077", "b0bd", "d2e0", "985d", "b08d"]
        case .SmallMammals:
            return ["564a", "55db", "53ba", "d70c", "bd6c", "720a", "5a2d", "3dea", "2916", "5704", "5c9b", "cb87", "4179", "91fd", "3b97"]
        case .LargeMammals:
            return ["29ee", "e9d9", "ac16", "9194", "492f", "ec02", "3086", "f71c", "6329", "82cc", "9b55", "f5b0", "1d44", "eac6"]
        case .BigCats:
            return ["138c", "a593", "2066", "dc3f", "8b69", "1907", "fd2c", "bc2c", "ec0b", "f7e5", "691d", "c073", "c2a0", "819a", "9ac5", "ae3c", "1ada", "b69d"]
        case .Carnivores:
            return ["c9ac", "9295", "6365", "86e9", "a52c", "447b", "57c0", "aea6", "49d3", "b742", "b0f8", "7558", "0ef6", "1158", "c9c6"]
        case .Primates:
            return ["505b", "1026", "9241", "1591", "9e6a", "bcdf", "4ca8", "91cc", "e831", "9c2a", "1514", "f3d0", "a606", "88d9", "fd99", "c571", "e2ad"]
        case .SmallBirds:
            return ["1d66", "bf32", "8ad0", "2f2d", "b3fb", "b115", "fb82", "1169", "e2f9", "aea0", "d9dd", "b5cf", "2384", "7759", "7d97", "e259", "8d74", "86de", "2537", "ce20", "bb1d"]
        case .LargeBirds:
            return ["9874", "f37a", "53b7", "f10e", "7af5", "3caa", "35ff", "b08c", "0522", "28a1", "337f", "4999", "403e", "e4b9", "15a6"]
        case .Amphibian:
            return ["811b", "4e8f", "cb04", "9a18", "d708", "0c1f", "598c", "b696", "a165", "48f1"]
        case .SmallReptiles:
            return ["ff51", "afb9", "109f", "c45f", "243d", "ad3d", "f0bd", "b009", "003a", "c9cc", "4ba4", "86ef"]
        case .LargeReptiles:
            return ["2855", "2d2f", "aba1", "9eb9", "502e", "1124", "3c74", "5387", "6720", "5cd0", "ba1a", "bc01", "c89f", "307b", "67e7", "05e1", "42da", "aad7"]
        case .Fish:
            return ["991b", "5d16", "15cd", "4c2c", "baa9", "0ecd", "fb9b", "e7e7", "f841", "f885", "1334", "06d5", "428b", "d651", "4af0", "8973"]
        case .Marine:
            return ["8ed5", "4558", "288f", "3972", "23f1", "11d1", "d67f", "c453", "b41e", "a52f", "781a", "c88b", "39ec", "63b1", "8b7a", "b888"]
        case .Bugs:
            return ["836e", "7723", "1a1f", "2be0", "56bc", "657f", "2d8e", "2956", "4063", "8fdf", "8106", "a06d", "c1f4", "4aff", "35c8", "d034", "f754"]
        }
    }
}
