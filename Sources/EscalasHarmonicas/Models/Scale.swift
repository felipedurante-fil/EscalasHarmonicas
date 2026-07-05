import SwiftUI

enum Accidental {
    case natural, flat, sharp
}

/// Um grau da escala: seu número (1 a 7), eventual alteração (b/#) e a distância
/// em semitons a partir da tônica.
struct ScaleDegree: Identifiable {
    let id = UUID()
    let degreeNumber: Int
    let accidental: Accidental
    let semitones: Int

    /// Cada grau (1ª a 7ª) tem sua própria cor, independentemente de estar
    /// alterado (b3, #4, b7 etc.) ou não.
    var degreeRole: DegreeRole? { DegreeRole(degreeNumber: degreeNumber) }

    /// 4ª e 5ª são "justas" por natureza (podem ser aumentadas/diminutas);
    /// os demais graus (2, 3, 6, 7) são "maiores" ou "menores".
    private var isPerfectDegree: Bool { degreeNumber == 4 || degreeNumber == 5 }

    /// A tônica não tem qualidade própria.
    private var qualityLetter: String? {
        guard degreeNumber != 1 else { return nil }
        switch accidental {
        case .natural: return isPerfectDegree ? "J" : "M"
        case .flat: return isPerfectDegree ? "d" : "m"
        case .sharp: return "A"
        }
    }

    /// Justa (ou a tônica) usa a cor base do grau; graus "maiores"/aumentados
    /// usam um tom mais escuro; "menores"/diminutos, um tom mais claro.
    private var colorShade: ColorShade {
        guard degreeNumber != 1 else { return .base }
        switch accidental {
        case .natural: return isPerfectDegree ? .base : .darker
        case .sharp: return .darker
        case .flat: return .lighter
        }
    }

    /// Cor final já com o tom (mais escuro/claro) aplicado, pronta para uso na UI.
    var displayColor: Color? {
        degreeRole.map { colorShade.apply(to: $0.color) }
    }

    /// Código curto usado na fórmula do topo do card, ex: "3M", "3m", "4J", "4A", "5d".
    var formulaCode: String {
        guard let letter = qualityLetter else { return "\(degreeNumber)" }
        return "\(degreeNumber)\(letter)"
    }

    var label: String {
        let baseNames: [Int: String] = [
            1: "Tônica", 2: "2ª", 3: "Terça", 4: "4ª",
            5: "Quinta", 6: "6ª", 7: "Sétima"
        ]
        let base = baseNames[degreeNumber] ?? "\(degreeNumber)ª"
        guard let letter = qualityLetter else { return base }
        return "\(base) (\(letter))"
    }
}

struct ScaleDefinition: Identifiable {
    let id = UUID()
    let name: String
    let degrees: [ScaleDegree]

    /// Fórmula genérica da escala, ex: "1 - 2M - 3m - 4J - 5J - 6m - 7m".
    var formula: String {
        degrees.map(\.formulaCode).joined(separator: " - ")
    }

    /// Fórmula em tons (T) e semitons (ST) entre notas consecutivas, incluindo
    /// o retorno à tônica da oitava seguinte. Ex: "T - T - ST - T - T - T - ST".
    var stepFormula: String {
        let semitonePoints = degrees.map(\.semitones) + [12]
        return zip(semitonePoints, semitonePoints.dropFirst())
            .map { ScaleDefinition.stepLabel(for: $1 - $0) }
            .joined(separator: " - ")
    }

    private static func stepLabel(for gapInSemitones: Int) -> String {
        let tones = gapInSemitones / 2
        let hasSemitone = gapInSemitones % 2 == 1
        var parts = Array(repeating: "T", count: tones)
        if hasSemitone { parts.append("ST") }
        return parts.joined(separator: "+")
    }
}

extension ScaleDefinition {
    private static func degree(_ number: Int, _ semitones: Int) -> ScaleDegree {
        ScaleDegree(degreeNumber: number, accidental: .natural, semitones: semitones)
    }

    private static func degree(_ number: Int, _ accidental: Accidental, _ semitones: Int) -> ScaleDegree {
        ScaleDegree(degreeNumber: number, accidental: accidental, semitones: semitones)
    }

    static let major = ScaleDefinition(name: "Escala maior", degrees: [
        degree(1, 0), degree(2, 2), degree(3, 4), degree(4, 5),
        degree(5, 7), degree(6, 9), degree(7, 11)
    ])

    static let naturalMinor = ScaleDefinition(name: "Escala menor (natural)", degrees: [
        degree(1, 0), degree(2, 2), degree(3, .flat, 3), degree(4, 5),
        degree(5, 7), degree(6, .flat, 8), degree(7, .flat, 10)
    ])

    static let pentatonicMajor = ScaleDefinition(name: "Pentatônica maior", degrees: [
        degree(1, 0), degree(2, 2), degree(3, 4), degree(5, 7), degree(6, 9)
    ])

    static let pentatonicMinor = ScaleDefinition(name: "Pentatônica menor", degrees: [
        degree(1, 0), degree(3, .flat, 3), degree(4, 5), degree(5, 7), degree(7, .flat, 10)
    ])

    static let majorTriad = ScaleDefinition(name: "Tríade maior", degrees: [
        degree(1, 0), degree(3, 4), degree(5, 7)
    ])

    static let minorTriad = ScaleDefinition(name: "Tríade menor", degrees: [
        degree(1, 0), degree(3, .flat, 3), degree(5, 7)
    ])

    // MARK: Modos gregos

    static let ionian = ScaleDefinition(name: "Jônio", degrees: major.degrees)

    static let dorian = ScaleDefinition(name: "Dórico", degrees: [
        degree(1, 0), degree(2, 2), degree(3, .flat, 3), degree(4, 5),
        degree(5, 7), degree(6, 9), degree(7, .flat, 10)
    ])

    static let phrygian = ScaleDefinition(name: "Frígio", degrees: [
        degree(1, 0), degree(2, .flat, 1), degree(3, .flat, 3), degree(4, 5),
        degree(5, 7), degree(6, .flat, 8), degree(7, .flat, 10)
    ])

    static let lydian = ScaleDefinition(name: "Lídio", degrees: [
        degree(1, 0), degree(2, 2), degree(3, 4), degree(4, .sharp, 6),
        degree(5, 7), degree(6, 9), degree(7, 11)
    ])

    static let mixolydian = ScaleDefinition(name: "Mixolídio", degrees: [
        degree(1, 0), degree(2, 2), degree(3, 4), degree(4, 5),
        degree(5, 7), degree(6, 9), degree(7, .flat, 10)
    ])

    static let aeolian = ScaleDefinition(name: "Eólio", degrees: naturalMinor.degrees)

    static let locrian = ScaleDefinition(name: "Lócrio", degrees: [
        degree(1, 0), degree(2, .flat, 1), degree(3, .flat, 3), degree(4, 5),
        degree(5, .flat, 6), degree(6, .flat, 8), degree(7, .flat, 10)
    ])

    static let principal: [ScaleDefinition] = [
        .major, .naturalMinor, .pentatonicMajor, .pentatonicMinor, .majorTriad, .minorTriad
    ]

    static let greekModes: [ScaleDefinition] = [
        .ionian, .dorian, .phrygian, .lydian, .mixolydian, .aeolian, .locrian
    ]
}
