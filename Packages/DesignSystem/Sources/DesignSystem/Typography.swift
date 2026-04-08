// I define the app type scale.
// I am a thin alias layer so typography decisions stay centralized instead of leaking everywhere.

import SwiftUI

public extension Font {
    /// I map to system fonts until brand typography stops being theoretical.
    static let appLargeTitle: Font = .largeTitle
    static let appTitle: Font = .title
    static let appTitle2: Font = .title2
    static let appTitle3: Font = .title3
    static let appHeadline: Font = .headline
    static let appBody: Font = .body
    static let appCallout: Font = .callout
    static let appCaption: Font = .caption
    static let appCaption2: Font = .caption2
}
