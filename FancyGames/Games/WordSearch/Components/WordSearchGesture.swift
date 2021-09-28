//
//  WordSearchGesture.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 9/25/21.
//

import SwiftUI

extension WordSearch {
    var selectDrag: some Gesture {
        DragGesture(coordinateSpace: .named(coordSpace))
            .onChanged { value in
                // Start timer
                timer.start()
                
                let startX = Int((value.startLocation.x / cellSize).rounded(.down))
                let startY = Int((value.startLocation.y / cellSize).rounded(.down))
                let startIndex = startX + startY * Int(size)
                // Return if either starting coordinate is out of bounds
                if startX < 0 || startX > Int(size) - 1 || startY < 0 || startY > Int(size) - 1 {
                    return
                }
                
                let currentX = Int((value.location.x / cellSize).rounded(.down))
                let currentY = Int((value.location.y / cellSize).rounded(.down))
                // return if any click values are out of bounds
                if currentX < 0 || currentX > Int(size) - 1 || currentY < 0 || currentY > Int(size) - 1 {
                    return
                }
                // slope from start to current
                let slope: CGFloat = abs(CGFloat(currentY - startY) / CGFloat(currentX - startX))
                
                selected = [startIndex]
                if slope == .infinity {
                    // vertical line
                    let length = Int(currentY - startY)
                    for i in 1...(abs(length)) {
                        selected.append(length > 0 ? startIndex + Int(size) * i : startIndex - Int(size) * i)
                    }
                } else if slope == 0 {
                    // horizontal line
                    let length = Int(currentX - startX)
                    for i in 1...(abs(length)) {
                        selected.append(length > 0 ? startIndex + i : startIndex - i)
                    }
                } else if (slope == 1) {
                    // diagonal line
                    let xLength = Int(currentY - startY)
                    let yLength = Int(currentX - startX)
                    for i in 1...(abs(xLength)) {
                        let rightDown = startIndex + i + Int(size) * i
                        let rightUp = startIndex + i - Int(size) * i
                        let leftDown = startIndex - i + Int(size) * i
                        let leftUp = startIndex - i - Int(size) * i
                        selected.append(xLength > 0 && yLength > 0 ? rightDown :
                                        xLength < 0 && yLength > 0 ? rightUp :
                                        xLength > 0 && yLength < 0 ? leftDown :
                                        leftUp)
                    }
                }
                letters.updateColor(list: selected, color: .Selected)
            }
            .onEnded { value in
                moves += 1
                letters.updateColor(list: selected, color: checkFound() ? .Found : .Base)
                save()
            }
    }
}
