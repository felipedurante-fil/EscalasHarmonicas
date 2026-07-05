import Foundation

enum Note: Int, CaseIterable, Identifiable {
    case a, aSharp, b, c, cSharp, d, dSharp, e, f, fSharp, g, gSharp

    var id: Int { rawValue }

    var name: String {
        switch self {
        case .a: return "A"
        case .aSharp: return "A#"
        case .b: return "B"
        case .c: return "C"
        case .cSharp: return "C#"
        case .d: return "D"
        case .dSharp: return "D#"
        case .e: return "E"
        case .f: return "F"
        case .fSharp: return "F#"
        case .g: return "G"
        case .gSharp: return "G#"
        }
    }

    /// Retorna o nome da nota `semitones` acima desta, usando apenas sustenidos.
    func name(after semitones: Int) -> String {
        let count = Note.allCases.count
        let targetIndex = (rawValue + semitones).mod(count)
        return Note.allCases[targetIndex].name
    }
}

private extension Int {
    func mod(_ m: Int) -> Int {
        let r = self % m
        return r >= 0 ? r : r + m
    }
}
