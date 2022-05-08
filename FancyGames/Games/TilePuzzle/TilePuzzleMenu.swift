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
    var image: Image
    var name: String
    @State var selected: Bool = false
    
    func setSelected(_ value: Bool) {
        self.selected = value
    }
    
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
    @State var category: String = AssetFolders.Pets.rawValue
    @State var images: [ImageOption] = []
    @State var selected = "Pets0"
    
    let categories = AssetFolders.allCases.map({$0.rawValue})
    
    func setSelected(value: String) {
        self.selected = value
        for x in (0..<images.count) {
            let tempImage = images[x].image
            let tempName = images[x].name
            images[x] = ImageOption(image: tempImage, name: tempName,
                                    selected: tempName == selected ? true : false)
        }
    }
    
    func createImages() {
        var list: [ImageOption] = []
        var first = true
        for i in (0..<Globals.images) {
            let name = "\(category.replacingOccurrences(of: " ", with: ""))\(i)"
            if let temp = UIImage(named: name) {
                if first {
                    self.selected = name
                    first = false
                }
                list.append(ImageOption(image: Image(uiImage: temp), name: name, selected: selected == name ? true : false))
            }
        }
        images = list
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
                                setSelected(value: image.name)
                            }
                    }
                }
            }
            .frame(width: nil, height: Globals.screenHeight / 3, alignment: .center)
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
