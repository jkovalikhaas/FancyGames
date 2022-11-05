//
//  GameCenterContainer.swift
//  FancyGames
//
//  Created by Joe Kovalk-Haas on 8/24/22.
//

import SwiftUI
import GameKit

struct GameCenterView: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> GameCenterViewController {
        return GameCenterViewController()
    }

    func updateUIViewController(_ uiViewController: GameCenterViewController, context: Context) {
        
    }
}

class GameCenterViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        GameCenterContainer.container.viewController = self
    }
}

final class GameCenterContainer: NSObject, GKLocalPlayerListener {
    typealias CompletionBlock = (Error?) -> Void
      
    static let container = GameCenterContainer()
    
    static var isAuthenticated: Bool {
        return GKLocalPlayer.local.isAuthenticated
    }

    var viewController: UIViewController?
        
    override init() {
        super.init()
        
        GKLocalPlayer.local.authenticateHandler = { gcAuthVC, error in
            NotificationCenter.default.post(name: .authenticationChanged, object: GKLocalPlayer.local.isAuthenticated)

            if GKLocalPlayer.local.isAuthenticated {
                GKLocalPlayer.local.register(self)
            } else if let vc = gcAuthVC {
                self.viewController?.present(vc, animated: true)
            }
            else {
                print("Error authentication to GameCenter: \(error?.localizedDescription ?? "none")")
            }
        }
    }
    
}

extension Notification.Name {
    static let authenticationChanged = Notification.Name(rawValue: "Authentication Changed")
}

