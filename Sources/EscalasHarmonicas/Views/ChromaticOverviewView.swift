import SwiftUI

/// Lista as 12 notas cromáticas a partir da tônica escolhida, mostrando
/// embaixo de cada uma o intervalo que ela constitui em relação à tônica.
struct ChromaticOverviewView: View {
    let root: Note

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Todas as notas (a partir da tônica)")
                .font(.title3.bold())

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 10), count: 6), spacing: 10) {
                ForEach(ChromaticStep.all) { step in
                    DegreeChip(
                        noteName: root.name(after: step.semitones),
                        label: step.label,
                        color: step.displayColor
                    )
                }
            }
            .padding(12)
            .background(RoundedRectangle(cornerRadius: 10).fill(Color.gray.opacity(0.08)))
        }
    }
}
