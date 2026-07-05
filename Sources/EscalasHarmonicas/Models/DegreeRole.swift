import SwiftUI

/// Uma cor própria para cada grau da escala (1ª a 7ª), independentemente de
/// estarem alterados (b3, #4, b7 etc.) ou não, mais uma cor extra para o
/// trítono (4ª aumentada / 5ª diminuta), que não pertence a nenhuma família.
enum DegreeRole: CaseIterable {
    case tonic, second, third, fourth, tritone, fifth, sixth, seventh

    init?(degreeNumber: Int) {
        switch degreeNumber {
        case 1: self = .tonic
        case 2: self = .second
        case 3: self = .third
        case 4: self = .fourth
        case 5: self = .fifth
        case 6: self = .sixth
        case 7: self = .seventh
        default: return nil
        }
    }

    var label: String {
        switch self {
        case .tonic: return "Tônica"
        case .second: return "2ª"
        case .third: return "Terça"
        case .fourth: return "4ª"
        case .tritone: return "Trítono"
        case .fifth: return "Quinta"
        case .sixth: return "6ª"
        case .seventh: return "Sétima"
        }
    }

    var color: Color {
        switch self {
        case .tonic: return .blue
        case .second: return .cyan
        case .third: return .orange
        case .fourth: return .yellow
        case .tritone: return .red
        case .fifth: return .green
        case .sixth: return .pink
        case .seventh: return .purple
        }
    }
}
