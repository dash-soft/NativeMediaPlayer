// I am a floating debug panel for runtime inspection.
// I stay cheap, obvious, and out of the user's way until someone actually earns complexity.

import SwiftUI

public struct DebugOverlay: View {
    // I keep my own visibility state,
    // but something external still needs to drive my first reveal.
    @State private var isVisible = false

    public init() {}

    public var body: some View {
        if isVisible {
            // I render nothing when hidden, which keeps me cheap while I stay dormant.
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Debug")
                        .font(.headline)
                    Spacer()
                    Button("Close") { isVisible = false }
                        .font(.caption)
                }

                Divider()

                Group {
                    // I show placeholders on purpose.
                    // I would rather be a blunt stub than fake functionality with a shiny hat.
                    Label("Network", systemImage: "network")
                    Label("LocalStorage", systemImage: "internaldrive")
                    Label("Server Config", systemImage: "server.rack")
                }
                .font(.subheadline)
                .foregroundStyle(.secondary)
            }
            .padding()
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .padding()
        }
    }

    public func toggle() -> DebugOverlay {
        // I am trying to act like a stateful toggle on a value type.
        // Cute idea, but SwiftUI state does not care about that fantasy.
        let copy = self
        copy.isVisible.toggle()
        return copy
    }
}
