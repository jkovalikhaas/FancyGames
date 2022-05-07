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
                
                let startX = value.startLocation.x / cellSize
                let startY = value.startLocation.y / cellSize
                let startIndex = startX.toInt() + startY.toInt() * Int(size)
                // Return if either starting coordinate is out of bounds
                if startX.toInt() < 0 || startX.toInt() > Int(size) - 1 || startY.toInt() < 0 || startY.toInt() > Int(size) - 1 {
                    return
                }
                
                let currentX = value.location.x / cellSize
                let currentY = value.location.y / cellSize

                // slope from start to current
                let slope: CGFloat = abs(CGFloat(currentY.toInt() - startY.toInt()) / CGFloat(currentX.toInt() - startX.toInt()))

                if slope == .infinity {
                    // vertical line
                    if currentY < startY {
                        // up
                        if blank(Loc.x) == startX.toInt() && blank(Loc.y) < startY.toInt() {
                            while blank() != startIndex {
                                board.swapAt(blank(), blank() + Int(size))
                            }
                        }
                    } else {
                        // down
                        if blank(Loc.x) == startX.toInt() && blank(Loc.y) > startY.toInt() {
                            while blank() != startIndex {
                                board.swapAt(blank(), blank() - Int(size))
                            }
                        }
                    }
                } else if slope == 0 {
                    // horizontal line
                    if currentX > startX {
                        // right
                        if blank(Loc.y) == startY.toInt() && blank(Loc.x) > startX.toInt() {
                            while blank() != startIndex {
                                board.swapAt(blank(), blank() - 1)
                            }
                        }
                    } else {
                        // left
                        if blank(Loc.y) == startY.toInt() && blank(Loc.x) < startX.toInt() {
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
