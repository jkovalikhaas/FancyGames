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
    var uiImage: UIImage = UIImage(named: "0000")!
    @State var selected: Bool = false
    
    var body: some View {
        image
            .resizable()
            .frame(width: size, height: size, alignment: .center)
            .overlay(
                RoundedRectangle(cornerRadius: 4)
                    .stroke(colorSource.selectedTheme.primary, lineWidth: selected ? 4 : 1)
            )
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
    @State var size: Double = 3.0
    @State var category: String = TileCategories.Pets.rawValue
    @State var images: [ImageOption] = []
    @State var selected: ImageOption = ImageOption()
    @State var categories = TileCategories.allCases.map({$0.rawValue})
    
    func random() -> Bool {
        return category == TileCategories.Random.rawValue
    }
    
    func getRandom() -> ImageOption {
        let cat = TileCategories.allCases.map({$0.rawValue}).filter({$0 != TileCategories.Random.rawValue}).randomElement()!
        return Globals.getImages(category: cat).randomElement()!
    }
    
    func setSelected(value: ImageOption) {
        self.selected = value
        for x in (0..<images.count) {
            let temp = images[x]
            images[x] = ImageOption(image: temp.image, name: temp.name, uiImage: temp.uiImage,
                                    selected: temp.name == selected.name ? true : false)
        }
    }
    
    func createImages() {
        if random() {
            selected = getRandom()
            return
        }
        var temp = Globals.getImages(category: category)
        temp[0] = ImageOption(image: temp.first!.image, name: temp.first!.name,
                              uiImage: temp.first!.uiImage, selected: true)
        selected = temp[0]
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
                    Text("Category: \(category)")
                        .font(.body)
                        .foregroundColor(colorSource.selectedTheme.primary)
                    Spacer()
                    Picker("Category", selection: $category) {
                        ForEach(categories, id: \.self) { cat in
                            Text(cat)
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
