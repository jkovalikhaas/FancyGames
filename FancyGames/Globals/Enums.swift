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
