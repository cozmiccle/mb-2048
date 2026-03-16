//
//  GameEngine.swift
//  mb-2048
//

import SwiftUI

enum MoveDirection {
    case up, down, left, right
}

@Observable
final class GameEngine {
    private(set) var grid: [[Int?]]
    private(set) var score: Int = 0
    private(set) var bestScore: Int
    private(set) var gameOver: Bool = false
    private(set) var won: Bool = false
    private let side = 4
    private let bestScoreKey = "mb2048.bestScore"

    init() {
        self.grid = (0..<4).map { _ in (0..<4).map { _ in nil } }
        self.bestScore = UserDefaults.standard.integer(forKey: bestScoreKey)
        reset()
    }

    func reset() {
        grid = (0..<side).map { _ in (0..<side).map { _ in nil } }
        score = 0
        gameOver = false
        won = false
        spawnOne()
        spawnOne()
    }

    func resetBestScore() {
        bestScore = 0
        UserDefaults.standard.set(bestScore, forKey: bestScoreKey)
    }

    func move(_ direction: MoveDirection) {
        if gameOver { return }
        let previousGrid = grid
        var newGrid = grid
        var addedScore = 0

        switch direction {
        case .left:
            for row in 0..<side {
                let (line, lineScore) = collapseAndMerge(newGrid[row])
                newGrid[row] = line
                addedScore += lineScore
            }
        case .right:
            for row in 0..<side {
                let reversed = Array(newGrid[row].reversed())
                let (line, lineScore) = collapseAndMerge(reversed)
                newGrid[row] = line.reversed()
                addedScore += lineScore
            }
        case .up:
            for col in 0..<side {
                let column = (0..<side).map { newGrid[$0][col] }
                let (merged, lineScore) = collapseAndMerge(column)
                for (row, value) in merged.enumerated() {
                    newGrid[row][col] = value
                }
                addedScore += lineScore
            }
        case .down:
            for col in 0..<side {
                let column = (0..<side).map { newGrid[$0][col] }.reversed()
                let (merged, lineScore) = collapseAndMerge(Array(column))
                for (row, value) in merged.reversed().enumerated() {
                    newGrid[row][col] = value
                }
                addedScore += lineScore
            }
        }

        if newGrid != previousGrid {
            grid = newGrid
            score += addedScore
            if score > bestScore {
                bestScore = score
                UserDefaults.standard.set(bestScore, forKey: bestScoreKey)
            }
            spawnOne()
            if !won && grid.flatMap({ $0 }).contains(2048) {
                won = true
            }
            if isGameOver() {
                gameOver = true
            }
        }
    }

    private func collapseAndMerge(_ line: [Int?]) -> ([Int?], Int) {
        let nonNil = line.compactMap { $0 }
        var result: [Int?] = []
        var i = 0
        var addedScore = 0
        while i < nonNil.count {
            if i + 1 < nonNil.count && nonNil[i] == nonNil[i + 1] {
                let merged = nonNil[i] * 2
                result.append(merged)
                addedScore += merged
                i += 2
            } else {
                result.append(nonNil[i])
                i += 1
            }
        }
        while result.count < side {
            result.append(nil)
        }
        return (result, addedScore)
    }

    private func spawnOne() {
        var empty: [(Int, Int)] = []
        for r in 0..<side {
            for c in 0..<side {
                if grid[r][c] == nil { empty.append((r, c)) }
            }
        }
        guard let (r, c) = empty.randomElement() else { return }
        grid[r][c] = Double.random(in: 0..<1) < 0.9 ? 2 : 4
    }

    private func isGameOver() -> Bool {
        for r in 0..<side {
            for c in 0..<side {
                if grid[r][c] == nil { return false }
                let v = grid[r][c]!
                if c + 1 < side && grid[r][c + 1] == v { return false }
                if r + 1 < side && grid[r + 1][c] == v { return false }
            }
        }
        return true
    }
}
