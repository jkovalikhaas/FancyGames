//
//  WordSearchStatGrid.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 2/18/22.
//

import SwiftUI

struct TilePuzzleStatGrid: View {
    @EnvironmentObject var colorSource: ColorSource
    
    @FetchRequest(sortDescriptors: []) var stats: FetchedResults<TilePuzzleStats>
    @FetchRequest(sortDescriptors: []) var imageCatalog: FetchedResults<ImageCatalog>
    
    var cells: [GridItem] = Array(repeating: .init(.flexible()), count: 4)
    
    @State var totalPuzzles = 0
    @State var uniqueComplete = 0
    @State var fullyComplete = 2
    @State var totals = Array(repeating: 0, count: 5)
    @State var bestTimes: [Double] = Array(repeating: 0, count: 5)
    @State var leastMoves = Array(repeating: 0, count: 5)
    @State var grid: [String] = ["Size", "Total", "Best Times", "Least Moves"]
    
    func createGrid() {
        let sizes = ["3", "4", "5", "6"]
        (0...sizes.count - 1).forEach { j in
            grid.append(sizes[j])
            grid.append(String(totals[j]))
            grid.append(bestTimes[j].time())
            grid.append(String(leastMoves[j]))

        }
    }
    
    var body: some View {
        VStack(alignment: .center) {
            StatLine(text: "Tile Puzzles Completed:", value: String(totalPuzzles))
            StatLine(text: "Unique Puzzles Completed:", value: String(uniqueComplete))
            StatLine(text: "Fully Completed Puzzles:", value: String(fullyComplete))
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
            uniqueComplete = imageCatalog.uniqueFound()
            fullyComplete = imageCatalog.getCompleted().count
            createGrid()
        }
    }
}
