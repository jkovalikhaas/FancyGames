//
//  ViewModifiers.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/16/21.
//

import SwiftUI

struct BaseNavBar: ViewModifier {
    @EnvironmentObject var colorSource: ColorSource
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    var title: String
    
    func body(content: Content) -> some View {
        content
            .navigationBarBackButtonHidden(true)
            .navigationBarItems(leading:
                Button {
                    self.presentationMode.wrappedValue.dismiss()
                } label: {
                    HStack(spacing: 0) {
                        Image(systemName: Symbol.BackButton.rawValue)
                        Text("Back")
                    }
                    .foregroundColor(colorSource.selectedTheme.primary)
                }
            )
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(title)
                        .foregroundColor(colorSource.selectedTheme.primary)
                        .font(.title.bold())
                        .accessibilityAddTraits(.isHeader)
                }
            }
    }
}

struct BaseView: ViewModifier {
    @EnvironmentObject var colorSource: ColorSource
    var title: String
    
    func body(content: Content) -> some View {
        ZStack {
            colorSource.selectedTheme.secondary.ignoresSafeArea()
            content
                .modifier(BaseNavBar(title: title))
        }
    }
}

struct BaseModifier: ViewModifier {
    @EnvironmentObject var colorSource: ColorSource
    
    var radius: CGFloat = 20
    var width: CGFloat = 2
    var size: Globals.SizeType = .medium
    
    @State var foreground: Color? = nil
    @State var background: Color? = nil
    
    func body(content: Content) -> some View {
        RoundedRectangle(cornerRadius: radius)
            .fill(background == nil ? colorSource.selectedTheme.secondary : background!)
            .frame(width: size.getDimensions().0, height: size.getDimensions().1)
            .overlay(
                RoundedRectangle(cornerRadius: radius)
                    .stroke(foreground == nil ? colorSource.selectedTheme.primary : foreground!, lineWidth: width)
                    .overlay(
                        content
                    )
            )
    }
}

struct BasePopup: ViewModifier {
    @EnvironmentObject var colorSource: ColorSource
    var title: String = "Congratulations"
    
    func body(content: Content) -> some View {
        ZStack {
            colorSource.selectedTheme.secondary.ignoresSafeArea()
            VStack {
                Text(title)
                    .foregroundColor(colorSource.selectedTheme.primary)
                    .font(.title)
                    .padding(.top)
                content
            }
        }
    }
}
