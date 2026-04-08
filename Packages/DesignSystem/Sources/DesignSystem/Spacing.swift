// I define the shared spacing scale.
// I exist so you use tokens instead of inventing new magic numbers every time your cursor twitches.

import Foundation

public enum Spacing {
    // I use four-point steps because boring and predictable are useful.
    public static let spacing4: CGFloat = 4
    public static let spacing8: CGFloat = 8
    public static let spacing12: CGFloat = 12
    public static let spacing16: CGFloat = 16
    public static let spacing24: CGFloat = 24
    public static let spacing32: CGFloat = 32
    public static let spacing48: CGFloat = 48
    public static let spacing64: CGFloat = 64
}
