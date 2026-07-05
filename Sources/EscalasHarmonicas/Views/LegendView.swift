import SwiftUI

struct LegendView: View {
    private let columns = Array(repeating: GridItem(.flexible(), alignment: .leading), count: 4)

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            LazyVGrid(columns: columns, alignment: .leading, spacing: 6) {
                ForEach(DegreeRole.allCases, id: \.self) { role in
                    swatch(color: role.color, text: role.label)
                }
            }

            HStack(spacing: 18) {
                swatch(color: ColorShade.base.apply(to: .gray), text: "Justa (tom puro)")
                swatch(color: ColorShade.darker.apply(to: .gray), text: "Maior (mais escuro)")
                swatch(color: ColorShade.lighter.apply(to: .gray), text: "Menor (mais claro)")
            }
        }
        .font(.caption)
        .foregroundStyle(.primary)
    }

    private func swatch(color: Color, text: String) -> some View {
        HStack(spacing: 6) {
            Circle().fill(color).frame(width: 10, height: 10)
            Text(text)
        }
    }
}
