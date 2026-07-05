import SwiftUI

/// Uma das 12 notas cromáticas a partir da tônica, com o nome do intervalo
/// que ela constitui. Cada uma tem sua própria cor (`role`) e tonalidade
/// (`shade`): justa fica com a cor pura, maior mais escura, menor mais clara.
struct ChromaticStep: Identifiable {
    let id = UUID()
    let label: String
    let semitones: Int
    let role: DegreeRole?
    let shade: ColorShade

    var displayColor: Color? {
        role.map { shade.apply(to: $0.color) }
    }

    static let all: [ChromaticStep] = [
        ChromaticStep(label: "Tônica", semitones: 0, role: .tonic, shade: .base),
        ChromaticStep(label: "2ª menor", semitones: 1, role: .second, shade: .lighter),
        ChromaticStep(label: "2ª maior", semitones: 2, role: .second, shade: .darker),
        ChromaticStep(label: "3ª menor", semitones: 3, role: .third, shade: .lighter),
        ChromaticStep(label: "3ª maior", semitones: 4, role: .third, shade: .darker),
        ChromaticStep(label: "4ª justa", semitones: 5, role: .fourth, shade: .base),
        ChromaticStep(label: "4ª aum. / 5ª dim.", semitones: 6, role: .tritone, shade: .base),
        ChromaticStep(label: "5ª justa", semitones: 7, role: .fifth, shade: .base),
        ChromaticStep(label: "6ª menor", semitones: 8, role: .sixth, shade: .lighter),
        ChromaticStep(label: "6ª maior", semitones: 9, role: .sixth, shade: .darker),
        ChromaticStep(label: "7ª menor", semitones: 10, role: .seventh, shade: .lighter),
        ChromaticStep(label: "7ª maior", semitones: 11, role: .seventh, shade: .darker)
    ]
}
