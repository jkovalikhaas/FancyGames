//
//  WordSearchStatGrid.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 2/18/22.
//

import SwiftUI

struct WordSearchStatGrid: View {
    @EnvironmentObject var colorSource: ColorSource
    
    @FetchRequest(sortDescriptors: []) var stats: FetchedResults<WordSearchStats>
    @FetchRequest(sortDescriptors: []) var wordCatalog: FetchedResults<WordCatalog>
        
    @State var totalFound = 0
    @State var uniqueFound = 0
    @State var totalPuzzles = 0
    @State var totals = Array(repeating: 0, count: 5)
    @State var bestTimes: [Double] = Array(repeating: 0, count: 5)
    @State var leastMoves = Array(repeating: 0, count: 5)
    
    @State var grid: [String] = ["Size", "Total", "Best Times", "Least Moves"]
    
    func createGrid() {
        let sizes = ["8", "10", "12", "14"]
        (0..<4).forEach { i in
            grid.append(sizes[i])
            grid.append(String(totals[i]))
            grid.append(bestTimes[i].time())
            grid.append(String(leastMoves[i]))
        }
    }
    
    var body: some View {
        VStack(alignment: .center) {
            StatLine(text: "Word Searches Completed:", value: String(totalPuzzles))
            StatLine(text: "Total Words Found:", value: String(totalFound))
            StatLine(text: "Unique Words Found:", value: String(uniqueFound))
            LazyVGrid(columns: Array(repeating: .init(.flexible()), count: 4)) {
                ForEach((0..<grid.count), id: \.self) { x in
                    Text(grid[x])
                        .foregroundColor(colorSource.selectedTheme.primary)
                }
            }
        }
        .padding(.horizontal)
        .onAppear {
            if let stat = stats.first {
                totals = stat.unwrappedTotals
                totalPuzzles = totals.combine()
                bestTimes = stat.unwrappedBestTimes
                leastMoves = stat.unwrappedLowestMoves
            }
            totalFound = wordCatalog.totalFound()
            uniqueFound = wordCatalog.uniqueFound()
            createGrid()
        }
    }
}
