//
//  WordSearchSave.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 9/24/21.
//

import SwiftUI

struct WordSearchScrum: Identifiable, Codable {
    let id: UUID
    var category: String
    var subcategory: String
    var words: [String]
    var found: [Bool]
    var size: Int
    var time: Double
    var move: Int
    var isSaved: Bool = false
    
    init(id: UUID = UUID()) {
        self.id = id
        self.category = ""
        self.subcategory = ""
        self.words = []
        self.found = []
        self.size = 0
        self.time = 0
        self.move = 0
        self.isSaved = false
    }
    
    init(id: UUID = UUID(), category: String, subcategory: String, words: [String], found: [Bool], size: Int, time: Double, move: Int, isSaved: Bool) {
        self.id = id
        self.category = category
        self.subcategory = subcategory
        self.words = words
        self.found = found
        self.size = size
        self.time = time
        self.move = move
        self.isSaved = isSaved
    }
}

class WordSearchData: ObservableObject {
    private static var documentsFolder: URL {
        do {
            return try FileManager.default.url(for: .documentDirectory,
                                               in: .userDomainMask,
                                               appropriateFor: nil,
                                               create: false)
        } catch {
            fatalError("Can't find documents directory.")
        }
    }
    
    private static var fileURL: URL {
         return documentsFolder.appendingPathComponent("scrums.data")
    }
    
    @Published var scrums: WordSearchScrum = WordSearchScrum()
    
    func load() {
        DispatchQueue.global(qos: .background).async { [weak self] in
            guard let data = try? Data(contentsOf: Self.fileURL) else {
                #if DEBUG
                DispatchQueue.main.async {
                    self?.scrums = WordSearchScrum()
                }
                #endif
                return
            }
            guard let wordSearchScrums = try? JSONDecoder().decode(WordSearchScrum.self, from: data) else {
                fatalError("Can't decode saved scrum data.")
            }
            DispatchQueue.main.async {
                self?.scrums = wordSearchScrums
            }
        }
    }
    
    func save() {
        DispatchQueue.global(qos: .background).async { [weak self] in
            guard let scrums = self?.scrums else { fatalError("Self out of scope") }
            guard let data = try? JSONEncoder().encode(scrums) else { fatalError("Error encoding data") }
            do {
                let outfile = Self.fileURL
                try data.write(to: outfile)
            } catch {
                fatalError("Can't write to file")
            }
        }
    }

}
