//
//  WordSearchMenu.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/28/21.
//

import SwiftUI

struct WordSearchMenu: View {
    var title = "Word Search Menu"
    
    @EnvironmentObject var colorSource: ColorSource
    @State var size: Double = 10.0
    @State var category: String = "All"
    @State var subcategory = "All"
    @State var list: [String] = []
    
    @State var wordController: WordController
    
    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                Text("Size: \(Int(size))")
                    .font(.body)
                    .foregroundColor(colorSource.selectedTheme.primary)
                SizeSlider(size: $size)
                Text("Category: \(category)")
                    .font(.body)
                    .foregroundColor(colorSource.selectedTheme.primary)
                Picker("Category", selection: $category) {
                    ForEach(wordController.categories.keys.sorted(), id: \.self) { cat in
                        Text(cat.capitalized)
                            .foregroundColor(colorSource.selectedTheme.primary)
                    }
                }
                .pickerStyle(.wheel)
                .onChange(of: category) { x in
                    if let temp = wordController.categories[x] {
                        list = temp
                    }
                }
                if list.count > 1 {
                    Text("Subcategory: \(subcategory)")
                        .font(.body)
                        .foregroundColor(colorSource.selectedTheme.primary)
                    Picker("Subcategory", selection: $subcategory) {
                        ForEach(list, id: \.self) { cat in
                            Text(cat.capitalized)
                                .foregroundColor(colorSource.selectedTheme.primary)
                        }
                    }
                    .pickerStyle(.wheel)
                }
            }
            .padding(.horizontal)
            NavigationLink("Play", destination: WordSearch(wordController: updateWordController(), size: size))
                .foregroundColor(colorSource.selectedTheme.primary)
                .modifier(BaseModifier(size: .small))
        }
        .modifier(BaseView(title: title))
        .onAppear {
            DispatchQueue.main.async {
                wordController = updateWordController()
            }
        }
    }
    
    func updateWordController() -> WordController {
        let newWordController = wordController
        newWordController.setUp(size: Int(size), category: category, subcategory: subcategory)
        return newWordController
    }
}
