//
//  ImageOption.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 6/9/22.
//

import SwiftUI

extension Array where Element == ImageOption {
    func selected() -> ImageOption {
        return self.filter({$0.selected}).first!
    }
}

struct ImageOption: View, Identifiable {
    @EnvironmentObject var colorSource: ColorSource
    
    let size = Globals.screenWidth * 0.2
    var id = UUID()
    var image: Image = Image("0000")
    var name: String = "0000"
    var category: String = "Pets"
    
    @State var totals: [IdentifiableInt] = Array(repeating: IdentifiableInt(i: 0), count: 4)
    @State var selected: Bool = false
    
    var body: some View {
        VStack {
            image
                .resizable()
                .frame(width: size, height: size, alignment: .center)
                .overlay(
                    RoundedRectangle(cornerRadius: 4)
                        .stroke(colorSource.selectedTheme.primary, lineWidth: selected ? 4 : 1)
                )
            LazyHGrid(rows: Array(repeating: .init(.flexible()), count: 1)) {
                ForEach(totals, id: \.id) { x in
                    RoundedRectangle(cornerRadius: 4)
                        .fill(x.i > 0 ? colorSource.selectedTheme.primary : colorSource.selectedTheme.secondary)
                        .frame(width: size * 0.1, height: size * 0.1, alignment: .center)
                        .overlay(
                            RoundedRectangle(cornerRadius: 4)
                                .stroke(colorSource.selectedTheme.primary, lineWidth: 1)
                        )
                }
            }
        }
        .padding(.bottom)
    }
}
