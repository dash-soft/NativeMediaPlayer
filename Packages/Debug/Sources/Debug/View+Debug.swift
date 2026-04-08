// I am a view modifier that hangs the debug overlay off any screen.
// My job is composition, not cleverness.

import SwiftUI

struct DebugOverlayModifier: ViewModifier {
    // I currently never flip this state, which means the overlay never actually appears.
    // I am saying that out loud because the code should not pretend otherwise.
    @State private var isVisible = false

    func body(content: Content) -> some View {
        // I anchor the overlay in one predictable place so it does not wander
        // around the UI like an unsupervised side project.
        content.overlay(alignment: .bottomTrailing) {
            if isVisible {
                DebugOverlay()
            }
        }
    }
}

public extension View {
    /// I add the debug overlay without making every caller care about its plumbing.
    func debugOverlay() -> some View {
        modifier(DebugOverlayModifier())
    }
}
