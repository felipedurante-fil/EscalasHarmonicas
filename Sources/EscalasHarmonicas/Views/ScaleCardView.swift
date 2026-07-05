import SwiftUI

struct ScaleCardView: View {
    let root: Note
    let scale: ScaleDefinition

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .firstTextBaseline) {
                Text(scale.name)
                    .font(.headline)
                Spacer()
                VStack(alignment: .trailing, spacing: 1) {
                    Text(scale.formula)
                        .font(.subheadline.monospaced())
                        .foregroundStyle(.secondary)
                    Text(scale.stepFormula)
                        .font(.caption.monospaced())
                        .foregroundStyle(.secondary)
                }
            }

            HStack(spacing: 10) {
                ForEach(scale.degrees) { degree in
                    DegreeChip(
                        noteName: root.name(after: degree.semitones),
                        label: degree.label,
                        color: degree.displayColor
                    )
                }
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 10).fill(Color.gray.opacity(0.08)))
    }
}

/// Chip de nota reutilizado tanto pelas escalas quanto pela lista cromática.
/// Quando `color` é nil, a nota é exibida em estilo neutro (cinza).
struct DegreeChip: View {
    let noteName: String
    let label: String
    let color: Color?

    var body: some View {
        VStack(spacing: 2) {
            Text(noteName)
                .font(.system(.body, design: .rounded).weight(.semibold))
                .foregroundStyle(color ?? .primary)
            Text(label)
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill((color ?? .gray).opacity(color != nil ? 0.2 : 0.08))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(color ?? Color.gray.opacity(0.3), lineWidth: color != nil ? 1.5 : 1)
        )
    }
}
