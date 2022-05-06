//
//  ImageViewGesture.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 5/6/22.
//

import SwiftUI

extension TilePuzzle {
    var tileDrag: some Gesture {
        DragGesture(coordinateSpace: .named(coordSpace))
            .onEnded { value in
                if complete {
                    return
                }
                
                let startX = Int((value.startLocation.x / cellSize).rounded(.down))
                let startY = Int((value.startLocation.y / cellSize).rounded(.down))
                let startIndex = startX + startY * Int(size)
                // Return if either starting coordinate is out of bounds
                if startX < 0 || startX > Int(size) - 1 || startY < 0 || startY > Int(size) - 1 {
                    return
                }
                
                let currentX = Int((value.location.x / cellSize).rounded(.down))
                let currentY = Int((value.location.y / cellSize).rounded(.down))

                // slope from start to current
                let slope: CGFloat = abs(CGFloat(currentY - startY) / CGFloat(currentX - startX))
                
                if slope == .infinity {
                    // vertical line
                    if currentY < startY {
                        // up
                        if blank(Loc.x) == startX && blank(Loc.y) < startY {
                            while blank() != startIndex {
                                board.swapAt(blank(), blank() + Int(size))
                            }
                        }
                    } else {
                        // down
                        if blank(Loc.x) == startX && blank(Loc.y) > startY {
                            while blank() != startIndex {
                                board.swapAt(blank(), blank() - Int(size))
                            }
                        }
                    }
                } else if slope == 0 {
                    // horizontal line
                    if currentX > startX {
                        // right
                        if blank(Loc.y) == startY && blank(Loc.x) > startX {
                            while blank() != startIndex {
                                board.swapAt(blank(), blank() - 1)
                            }
                        }
                    } else {
                        // left
                        if blank(Loc.y) == startY && blank(Loc.x) < startX {
                            while blank() != startIndex {
                                board.swapAt(blank(), blank() + 1)
                            }
                        }
                    }
                }
                
                if board.map({$0.index}) == Array(0...length) {
                    complete = true
                }
            }
    }
}
