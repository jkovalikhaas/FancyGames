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
}
