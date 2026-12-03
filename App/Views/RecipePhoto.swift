import SwiftUI

/// A recipe's photo. The stored image data is decoded once and the same `UIImage` is reused until the
/// photo itself changes, so a parent screen updating for an unrelated reason (checking off an
/// ingredient, toggling a filter) never re-decodes or redraws it.
///
/// Takes no closures, only values SwiftUI can compare, so when a parent re-evaluates its body with
/// the same recipe this view's body is skipped entirely.
struct RecipePhoto: View {
    enum Placeholder {
        /// The accent gradient used behind the recipe screen's header.
        case gradient
        /// A faded fork-and-knife icon, for the recipe cards.
        case icon
        /// Nothing, for callers that handle a missing photo themselves.
        case none
    }

    let recipe: Recipe
    var contentMode = ContentMode.fill
    var placeholder = Placeholder.gradient

    @State private var cache = DecodedPhotoCache()

    var body: some View {
        if let image = cache.image(for: recipe.photo) {
            Image(uiImage: image)
                .resizable()
                .interpolation(.high)
                .aspectRatio(contentMode: contentMode)
        } else {
            switch placeholder {
            case .gradient:
                Rectangle()
                    .foregroundStyle(Color.accent.gradient)
            case .icon:
                Image(systemName: "fork.knife")
                    .font(.system(size: 40))
                    .foregroundStyle(.white.opacity(0.5))
            case .none:
                EmptyView()
            }
        }
    }
}

/// Remembers the last decoded image and the data it came from. A plain (non-observable) class, so
/// filling it in while the body is evaluated doesn't trigger another update.
private final class DecodedPhotoCache {
    private var source: Data?
    private var image: UIImage?

    func image(for data: Data?) -> UIImage? {
        if data != source {
            source = data
            image = data.flatMap(UIImage.init(data:))
        }
        return image
    }
}
