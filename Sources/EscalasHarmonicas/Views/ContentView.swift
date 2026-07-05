import SwiftUI

struct ContentView: View {
    @State private var selectedNote: Note = .c

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Tônica")
                    .font(.title2.bold())
                Picker("", selection: $selectedNote) {
                    ForEach(Note.allCases) { note in
                        Text(note.name).tag(note)
                    }
                }
                .pickerStyle(.menu)
                .frame(width: 100)
                Spacer()
            }

            LegendView()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    ChromaticOverviewView(root: selectedNote)
                    section(title: "Escalas", scales: ScaleDefinition.principal)
                    section(title: "Modos gregos", scales: ScaleDefinition.greekModes)
                }
                .padding(.bottom, 20)
            }
        }
        .padding(20)
        .frame(minWidth: 640, minHeight: 560)
    }

    @ViewBuilder
    private func section(title: String, scales: [ScaleDefinition]) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.title3.bold())
                .padding(.top, 4)
            ForEach(scales) { scale in
                ScaleCardView(root: selectedNote, scale: scale)
            }
        }
    }
}

#Preview {
    ContentView()
}
