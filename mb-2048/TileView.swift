//
//  TileView.swift
//  mb-2048
//

import SwiftUI

struct TileView: View {
    let value: Int?

    var body: some View {
        ZStack {
            if let value {
                Text("\(value)")
                    .font(tileFont(for: value))
                    .foregroundStyle(tileForegroundColor(for: value))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .glassEffect(TileStyle.glassTint(for: value), in: .rect(cornerRadius: 8))
            } else {
                RoundedRectangle(cornerRadius: 8)
                    .fill(.quaternary.opacity(0.5))
                    .glassEffect(in: .rect(cornerRadius: 8))
            }
        }
    }

    private func tileFont(for value: Int) -> Font {
        switch value {
        case ..<64: return .system(size: 24, weight: .bold)
        case ..<512: return .system(size: 20, weight: .bold)
        case ..<2048: return .system(size: 18, weight: .bold)
        default: return .system(size: 14, weight: .bold)
        }
    }

    private func tileForegroundColor(for value: Int) -> Color {
        value <= 8 ? Color.primary : Color.white
    }
}

enum TileStyle {
    static func glassTint(for value: Int) -> Glass {
        switch value {
        case 2: return .regular.tint(Color(red: 0.93, green: 0.89, blue: 0.85))
        case 4: return .regular.tint(Color(red: 0.93, green: 0.88, blue: 0.78))
        case 8: return .regular.tint(Color(red: 0.95, green: 0.69, blue: 0.47))
        case 16: return .regular.tint(Color(red: 0.96, green: 0.58, blue: 0.39))
        case 32: return .regular.tint(Color(red: 0.96, green: 0.49, blue: 0.37))
        case 64: return .regular.tint(Color(red: 0.96, green: 0.37, blue: 0.23))
        case 128: return .regular.tint(Color(red: 0.93, green: 0.81, blue: 0.45))
        case 256: return .regular.tint(Color(red: 0.93, green: 0.80, blue: 0.38))
        case 512: return .regular.tint(Color(red: 0.93, green: 0.78, blue: 0.31))
        case 1024: return .regular.tint(Color(red: 0.93, green: 0.77, blue: 0.25))
        default: return .regular.tint(Color(red: 0.93, green: 0.76, blue: 0.18))
        }
    }
}
