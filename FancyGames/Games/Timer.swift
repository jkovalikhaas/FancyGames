//
//  Timer.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 9/19/21.
//

import SwiftUI

class TimerController: ObservableObject {
    
    @Published var counter = 0.0
    @Published var isPlaying = false
    
    var timer = Timer()
    
    func start() {
        if isPlaying {
            return
        }
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            self.counter = self.counter + 0.1
        }
        isPlaying = true
    }
    
    func pause() {
        timer.invalidate()
        isPlaying = false
    }
    
    func reset() {
        timer.invalidate()
        isPlaying = false
        counter = 0.0
    }
    
    func setTime(time: Double) {
        counter = time
    }
    
    func getTime() -> String {
        return counter.time()
    }
}
