//
//  mb_2048App.swift
//  mb-2048
//
//  Created by Ethan McCully on 16.03.8.
//

import SwiftUI

@main
struct mb_2048App: App {
    var body: some Scene {
        MenuBarExtra("2048", systemImage: "square.grid.3x3.fill") {
            GameView()
        }
        .menuBarExtraStyle(.window)
    }
}
