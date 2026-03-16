//
//  GameView.swift
//  mb-2048
//

import SwiftUI
import Foundation

struct GameView: View {
    @State private var engine = GameEngine()

    private let gridSpacing: CGFloat = 6
    private let cellSize: CGFloat = 56

    var body: some View {
        ZStack {
            GlassEffectContainer(spacing: 16) {
                VStack(spacing: 12) {
                    header
                        .padding(.horizontal)

                    gridView
                }
                .frame(width: 280, height: 340)
                .padding()
                .glassEffect(in: .rect(cornerRadius: 12))
            }
            .frame(width: 280, height: 340)

            // Win / Game over overlay
            if engine.won || engine.gameOver {
                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .overlay {
                        VStack(spacing: 16) {
                            Text(engine.won ? "You Win!" : "Game Over")
                                .font(.title2.bold())
                                .foregroundStyle(.white)
                            Button("Play Again") {
                                engine.reset()
                            }
                            .buttonStyle(.glass)
                        }
                        .padding(24)
                        .glassEffect(in: .rect(cornerRadius: 12))
                    }
            }
        }
        .frame(width: 280, height: 340)
        .overlay {
            // Invisible focusable layer to capture keyboard input
            Color.clear
                .focusable()
                .focusEffectDisabled()
                .onKeyPress(.upArrow) { engine.move(.up); return .handled }
                .onKeyPress(.downArrow) { engine.move(.down); return .handled }
                .onKeyPress(.leftArrow) { engine.move(.left); return .handled }
                .onKeyPress(.rightArrow) { engine.move(.right); return .handled }
                .onKeyPress { press in
                    switch press.characters {
                    case "w": engine.move(.up); return .handled
                    case "s": engine.move(.down); return .handled
                    case "a": engine.move(.left); return .handled
                    case "d": engine.move(.right); return .handled
                    default: return .ignored
                    }
                }
        }
    }
}

private extension GameView {
    var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Score")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text("\(engine.score)")
                    .font(.headline)
            }
            Spacer()
            VStack(alignment: .trailing, spacing: 2) {
                Text("Best")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Text("\(engine.bestScore)")
                    .font(.headline)
            }
            Button("New Game") {
                engine.reset()
            }
            .buttonStyle(.glass)
            .accessibilityLabel("New Game")
        }
    }

    var gridView: some View {
        VStack(spacing: gridSpacing) {
            ForEach(0..<4, id: \.self) { row in
                HStack(spacing: gridSpacing) {
                    ForEach(0..<4, id: \.self) { col in
                        TileView(value: engine.grid[row][col])
                            .frame(width: cellSize, height: cellSize)
                    }
                }
            }
        }
        .padding(8)
        .accessibilityElement(children: .contain)
        .accessibilityLabel("2048 game grid")
    }
}

#Preview {
    GameView()
}
