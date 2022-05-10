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
    
    var cells: [GridItem] = Array(repeating: .init(.flexible()), count: 4)
    
    @State var totalFound = 0
    @State var uniqueFound = 0
    @State var totalPuzzles = 0
    @State var totals = Array(repeating: 0, count: 5)
    @State var bestTimes: [Double] = Array(repeating: 0, count: 5)
    @State var leastMoves = Array(repeating: 0, count: 5)
    @State var grid: [String] = ["Size", "Total", "Best Times", "Least Moves"]
    
    var body: some View {
        VStack(alignment: .leading) {
            Text("Word Search")
                .font(.title)
                .foregroundColor(colorSource.selectedTheme.primary)
                .padding(.bottom)
            Text("Word Searches Completed: \(totalPuzzles)")
                .foregroundColor(colorSource.selectedTheme.primary)
            Text("Total Words Found: \(totalFound)")
                .foregroundColor(colorSource.selectedTheme.primary)
            Text("Unique Words Found: \(uniqueFound)")
                .foregroundColor(colorSource.selectedTheme.primary)
            LazyVGrid(columns: cells) {
                ForEach((0...grid.count - 1), id: \.self) { x in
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
    
    func createGrid() {
        let sizes = ["8", "10", "12", "14"]
        (0...sizes.count - 1).forEach { j in
            grid.append(sizes[j])
            grid.append(String(totals[j]))
            grid.append(bestTimes[j].time())
            grid.append(String(leastMoves[j]))

        }
    }
}
