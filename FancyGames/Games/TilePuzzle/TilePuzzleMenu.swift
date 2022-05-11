//
//  TilePuzzleMenu.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 5/6/22.
//

import SwiftUI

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

extension Array where Element == ImageOption {
    func selected() -> ImageOption {
        return self.filter({$0.selected}).first!
    }
}

struct TilePuzzleMenu: View {
    var title = "Tile Puzzle Menu"
    
    @EnvironmentObject var colorSource: ColorSource
    
    @FetchRequest(sortDescriptors: []) var catalog: FetchedResults<ImageCatalog>
    
    @State var size: Double = 3.0
    @State var category: TileCategories = .Pets
    @State var images: [ImageOption] = []
    @State var selected: ImageOption = ImageOption()
    @State var categories = TileCategories.allCases
    
    func random() -> Bool {
        return category == .Random
    }
    
    func getTotals(name: String) -> [IdentifiableInt] {
        return catalog.getByName(name).totals!.identify()
    }
    
    func getRandom() -> ImageOption {
        let cat = TileCategories.allCases.filter({$0 != TileCategories.Random}).randomElement()!
        let name = cat.getNames().randomElement()!
        return ImageOption(image: Image(name), name: name, category: cat.rawValue, totals: getTotals(name: name))
    }
    
    func setSelected(value: ImageOption) {
        self.selected = value
        for x in (0..<images.count) {
            let temp = images[x]
            images[x] = ImageOption(image: temp.image, name: temp.name, category: category.rawValue,
                                    totals: getTotals(name: temp.name),
                                    selected: temp.name == selected.name ? true : false)
        }
    }
    
    func createImages() {
        if random() {
            selected = getRandom()
            return
        }
        let cats = category.getNames()
        let temp: [ImageOption] = cats.map({
            let isFirst = $0 == cats.first!
            let option = ImageOption(image: Image($0), name: $0, category: category.rawValue,
                                     totals: getTotals(name: $0), selected: isFirst ? true : false)
            if isFirst {
                selected = option
            }
            return option
        })
        images = temp
    }
    
    var body: some View {
        VStack {
            Spacer()
            VStack {
                HStack {
                    Text("Size: \(Int(size))")
                        .font(.body)
                        .foregroundColor(colorSource.selectedTheme.primary)
                    SizeSlider(size: $size, min: 3.0, max: 6.0, step: 1)
                }
                HStack {
                    Text("Category: \(category.rawValue)")
                        .font(.body)
                        .foregroundColor(colorSource.selectedTheme.primary)
                    Spacer()
                    Picker("Category", selection: $category) {
                        ForEach(categories, id: \.self) { cat in
                            Text(cat.rawValue)
                                .font(.body)
                                .foregroundColor(colorSource.selectedTheme.primary)
                        }
                    }
                    .pickerStyle(.wheel)
                    .frame(width: Globals.screenWidth * 0.35)
                    .clipped()
                    .onChange(of: category) { x in
                        createImages()
                    }
                }
            }
            .padding(.horizontal)
            ScrollView {
                LazyVGrid(columns: Array(repeating: .init(.flexible()), count: 3)) {
                    ForEach(images, id: \.id) { image in
                        image
                            .onTapGesture {
                                setSelected(value: image)
                            }
                    }
                }
                .padding(.top)
            }
            .frame(width: nil, height: Globals.screenHeight / 3, alignment: .center)
            .opacity(random() ? 0 : 1)
            Spacer()
            NavigationLink("Play", destination: TilePuzzle(size: size, image: selected))
                .foregroundColor(colorSource.selectedTheme.primary)
                .modifier(BaseModifier(size: .small))
        }
        .onAppear {
            DispatchQueue.main.async {
                createImages()
            }
        }
        .modifier(BaseView(title: title))
    }
}
