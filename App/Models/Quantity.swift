import SwiftUI

/// Which units ingredient amounts are shown in. `.original` keeps whatever the recipe was written with.
nonisolated enum UnitSystem: String, CaseIterable, Identifiable {
    case original = "Original"
    case us = "US"
    case metric = "Metric"

    var id: Self { self }
}

/// How ingredient amounts should be displayed right now: scaled for a different number of servings
/// and/or converted to another unit system. Passed down through the environment so every place that
/// renders an ingredient (the list, the step popovers, cook mode) agrees.
nonisolated struct IngredientDisplay: Equatable {
    var scale: Double = 1
    var units: UnitSystem = .original

    var isIdentity: Bool {
        scale == 1 && units == .original
    }
}

extension EnvironmentValues {
    @Entry var ingredientDisplay = IngredientDisplay()
}

/// A parsed ingredient amount such as "2", "1 1/2", "0.5", "½" or a range like "1-2".
nonisolated struct Quantity: Equatable {
    var lower: Double
    var upper: Double?

    init(lower: Double, upper: Double? = nil) {
        self.lower = lower
        self.upper = upper
    }

    /// Returns nil when the text isn't a plain number, fraction, mixed number or range of those
    /// (e.g. "a few"), so callers can fall back to showing the text unchanged.
    init?(_ text: String) {
        let normalized = Self.normalizingUnicodeFractions(in: text)
            .replacingOccurrences(of: "–", with: "-")
            .replacingOccurrences(of: " to ", with: "-")
            .trimmingCharacters(in: .whitespacesAndNewlines)

        guard !normalized.isEmpty else { return nil }

        let parts = normalized.split(separator: "-", omittingEmptySubsequences: false)
        guard parts.count <= 2,
              let lower = Self.parseNumber(String(parts[0])) else {
            return nil
        }

        if parts.count == 2 {
            guard let upper = Self.parseNumber(String(parts[1])) else { return nil }
            self.init(lower: lower, upper: upper)
        } else {
            self.init(lower: lower)
        }
    }

    var isPlural: Bool {
        (upper ?? lower) > 1
    }

    func scaled(by factor: Double) -> Quantity {
        Quantity(lower: lower * factor, upper: upper.map { $0 * factor })
    }

    /// Formats as kitchen fractions ("1 1/2") or as rounded decimals ("250", "1.5").
    func formatted(asFractions: Bool) -> String {
        let format = asFractions ? Self.fractionString : Self.decimalString
        if let upper {
            return "\(format(lower))-\(format(upper))"
        }
        return format(lower)
    }

    /// Whether an amount was written with decimals, so scaling keeps it in the same style.
    static func usesDecimals(_ text: String) -> Bool {
        text.contains(".")
    }

    static func normalizingUnicodeFractions(in text: String) -> String {
        let fractions: [Character: String] = [
            "½": "1/2", "⅓": "1/3", "⅔": "2/3", "¼": "1/4", "¾": "3/4",
            "⅕": "1/5", "⅖": "2/5", "⅗": "3/5", "⅘": "4/5", "⅙": "1/6",
            "⅚": "5/6", "⅛": "1/8", "⅜": "3/8", "⅝": "5/8", "⅞": "7/8"
        ]

        var result = ""
        for character in text {
            if let fraction = fractions[character] {
                // "1½" means "1 1/2", so keep a space between a whole number and its fraction.
                if let last = result.last, last.isNumber {
                    result.append(" ")
                }
                result += fraction
            } else if character == "⁄" {
                result.append("/")
            } else {
                result.append(character)
            }
        }
        return result
    }

    private static func parseNumber(_ text: String) -> Double? {
        let tokens = text.split(separator: " ")
        guard !tokens.isEmpty, tokens.count <= 2 else { return nil }

        var total = 0.0
        for token in tokens {
            if token.contains("/") {
                let pieces = token.split(separator: "/")
                guard pieces.count == 2,
                      let numerator = Double(pieces[0]),
                      let denominator = Double(pieces[1]),
                      denominator != 0 else {
                    return nil
                }
                total += numerator / denominator
            } else if let value = Double(token) {
                total += value
            } else {
                return nil
            }
        }
        return total
    }

    private static func fractionString(_ value: Double) -> String {
        var whole = value.rounded(.down)
        let remainder = value - whole

        // Snap to the nearest fraction a measuring cup or spoon actually has.
        let candidates: [(numerator: Int, denominator: Int)] = [
            (0, 1), (1, 8), (1, 4), (1, 3), (3, 8), (1, 2), (5, 8), (2, 3), (3, 4), (7, 8), (1, 1)
        ]
        // Past a few units, eighths and thirds are more precision than anyone measures with.
        let usable = value >= 4 ? candidates.filter { 4 % $0.denominator == 0 } : candidates
        var best = usable[0]
        for candidate in usable
            where abs(Double(candidate.numerator) / Double(candidate.denominator) - remainder)
            < abs(Double(best.numerator) / Double(best.denominator) - remainder) {
            best = candidate
        }

        if best.numerator == best.denominator {
            whole += 1
            best = (0, 1)
        }

        // Don't let a small amount round all the way down to nothing.
        if whole == 0, best.numerator == 0 {
            return value > 0 ? "1/8" : "0"
        }

        let wholeText = whole > 0 ? String(Int(whole)) : ""
        let fractionText = best.numerator > 0 ? "\(best.numerator)/\(best.denominator)" : ""
        return [wholeText, fractionText].filter { !$0.isEmpty }.joined(separator: " ")
    }

    private static func decimalString(_ value: Double) -> String {
        let rounded: Double = if value >= 100 {
            (value / 5).rounded() * 5
        } else if value >= 10 {
            value.rounded()
        } else {
            (value * 10).rounded() / 10
        }

        if rounded == rounded.rounded() {
            return String(Int(rounded))
        }
        return String(format: "%.1f", rounded)
    }
}

extension Ingredient.Measurement {
    nonisolated private enum Dimension {
        case volume
        case weight
    }

    /// The dimension and the size of one of this unit in millilitres or grams, for units that can be
    /// converted. Countable units like cans and pinches return nil and are never converted.
    nonisolated private var baseUnit: (dimension: Dimension, size: Double, system: UnitSystem)? {
        switch self {
        case .teaspoon: (.volume, 4.92892, .us)
        case .tablespoon: (.volume, 14.7868, .us)
        case .cup: (.volume, 236.588, .us)
        case .fluidOunce: (.volume, 29.5735, .us)
        case .mill: (.volume, 1, .metric)
        case .centiliter: (.volume, 10, .metric)
        case .deciliter: (.volume, 100, .metric)
        case .litre: (.volume, 1000, .metric)
        case .ounce: (.weight, 28.3495, .us)
        case .pound: (.weight, 453.592, .us)
        case .gram: (.weight, 1, .metric)
        case .kilogram: (.weight, 1000, .metric)
        default: nil
        }
    }

    /// Converts `quantity` of this unit into the closest sensible unit of `system`. Returns nil when
    /// no conversion applies (already in that system, or a unit like "can" that has no equivalent).
    nonisolated func convert(_ quantity: Quantity, to system: UnitSystem) -> (Quantity, Ingredient.Measurement)? {
        guard system != .original,
              let base = baseUnit,
              base.system != system else {
            return nil
        }

        let amount = quantity.lower * base.size
        let target: Ingredient.Measurement = switch (base.dimension, system) {
        case (.volume, .metric): amount >= 1000 ? .litre : .mill
        case (.weight, .metric): amount >= 1000 ? .kilogram : .gram
        case (.volume, _): amount >= 59 ? .cup : amount >= 14.5 ? .tablespoon : .teaspoon
        case (.weight, _): amount >= 453 ? .pound : .ounce
        }

        guard let targetSize = target.baseUnit?.size else { return nil }
        return (quantity.scaled(by: base.size / targetSize), target)
    }
}
