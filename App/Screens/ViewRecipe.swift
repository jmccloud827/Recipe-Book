import SwiftData
import SwiftUI

struct ViewRecipe: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.canEdit) private var canEdit

    @Bindable var recipe: Recipe

    @State private var showTagPopover = false
    @State private var showTimePopover = false
    @State private var shareItem: ShareItem?
    @State private var isShowingShareError = false
    @State private var isShowingCookMode = false
    @State private var isConfirmingClose = false

    /// The servings the cook wants to make, when they've changed it from the recipe's own.
    @State private var desiredServings: Int?
    @State private var unitSystem = UnitSystem.original
    /// What's checked off. Kept in an observable object that this view's body never reads, so a tap
    /// only updates the checkbox that changed instead of the whole screen.
    @State private var progress = CookingProgress()

    private var servings: Int {
        desiredServings ?? recipe.servings
    }

    private var ingredientDisplay: IngredientDisplay {
        let scale = recipe.servings > 0 ? Double(servings) / Double(recipe.servings) : 1
        return IngredientDisplay(scale: scale, units: unitSystem)
    }

    var body: some View {
        FancyHeader(title: recipe.name) {
            details
        } label: {
            title
                .padding()
                .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 20))
        } background: {
            RecipePhoto(recipe: recipe)
                .frame(height: 350)
        }
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                backButton
            }

            ToolbarItem {
                Button("Cook", systemImage: "frying.pan") {
                    isShowingCookMode = true
                }
                .disabled(stepIDs.isEmpty)
            }

            ToolbarItem {
                optionsMenu
            }
        }
        .modifier(KeepOpenWhileCooking(progress: progress))
        .fullScreenCover(isPresented: $isShowingCookMode) {
            CookMode(recipe: recipe, progress: progress)
                .environment(\.ingredientDisplay, ingredientDisplay)
        }
        .navigationBarTitleDisplayMode(.inline)
        .safeAreaInset(edge: .top) {
            ActiveTimersView(stepIDs: stepIDs)
        }
        .sheet(item: $shareItem) { item in
            ShareSheet(url: item.url)
        }
        .alert("Couldn't Create PDF", isPresented: $isShowingShareError) {
            Button("OK", role: .cancel) {}
        }
    }

    /// Every step in this recipe, so the pinned timers bar can show timers for this recipe only.
    private var stepIDs: Set<UUID> {
        Set(recipe.sections.flatMap(\.steps).map(\.id))
    }
    
    private var title: some View {
        Text(recipe.name)
            .bold()
            .font(.title)
            .multilineTextAlignment(.center)
    }
    
    private var details: some View {
        VStack(alignment: .leading) {
            servingsAndCookTime

            ingredients

            steps

            notesSection
        }
        .environment(\.ingredientDisplay, ingredientDisplay)
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .background(.background)
    }
    
    private var servingsAndCookTime: some View {
        Section {
            HStack {
                Group {
                    VStack {
                        HStack {
                            Image(systemName: "person.2.fill")
                                .foregroundStyle(.gray)
                            
                            Text("\(servings)")
                                .foregroundStyle(desiredServings == nil ? Color.primary : Color.accent)
                        }
                        
                        Text("Servings")
                    }
                    .frame(maxWidth: .infinity)
                    
                    VStack {
                        HStack {
                            Image(systemName: "clock.fill")
                                .foregroundStyle(.gray)
                            
                            Text("\(recipe.totalTimeInMinutes)")
                        }
                        
                        Text("Minutes")
                    }
                    .frame(maxWidth: .infinity)
                    .onTapGesture {
                        if recipe.prepTimeInMinutes > 0 {
                            showTimePopover = true
                        }
                    }
                    .popover(isPresented: $showTimePopover) {
                        Grid(alignment: .leading, verticalSpacing: 6) {
                            GridRow {
                                Text("Prep")
                                    .foregroundStyle(.secondary)
                                Text("\(recipe.prepTimeInMinutes) min")
                            }
                            GridRow {
                                Text("Cook")
                                    .foregroundStyle(.secondary)
                                Text("\(recipe.cookTimeInMinutes) min")
                            }
                        }
                        .padding()
                        .presentationCompactAdaptation(.popover)
                    }
                       
                    VStack {
                        HStack {
                            Image(systemName: "tag.fill")
                                .foregroundStyle(.gray)
                            
                            Text("\(recipe.tags.count)")
                        }
                        
                        Text("Tags")
                    }
                    .onTapGesture {
                        showTagPopover = true
                    }
                    .popover(isPresented: $showTagPopover) {
                        tags
                        .padding()
                        .presentationCompactAdaptation(.popover)
                    }
                }
                .padding(20)
                .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 30))
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            .padding(.bottom)
        }
    }
    
    private var tags: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(alignment: .center) {
                ForEach(Array(recipe.tags).sorted { $0.rawValue < $1.rawValue }, id: \.self) { item in
                    Text(item.rawValue)
                        .foregroundStyle(.accent)
                        .padding(8)
                        .background {
                            RoundedRectangle(cornerRadius: 10)
                                .foregroundStyle(Color(.systemGray5))
                        }
                }
            }
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.paging)
        .safeAreaPadding(.horizontal, 20)
    }
    
    private var ingredients: some View {
        Section {
            VStack(alignment: .leading, spacing: 10) {
                amountControls
                    .padding(.bottom, 5)

                ForEach(recipe.sections, id: \.id) { section in
                    Text(section.name)
                        .bold()
                    
                    ForEach(section.ingredients, id: \.id) { ingredient in
                        IngredientRow(ingredient: ingredient, progress: progress)
                    }
                    .padding(.leading)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(20)
            .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 30))
            .padding(.bottom)
        } header: {
            makeSectionTitle("Ingredients")
        }
    }
    
    private var steps: some View {
        Section {
            VStack(alignment: .leading, spacing: 10) {
                ForEach(recipe.sections, id: \.id) { section in
                    VStack(alignment: .leading, spacing: 10) {
                        if !section.name.isEmpty {
                            Text(section.name)
                                .bold()
                        }
                        
                        ForEach(section.steps.enumerated(), id: \.element.id) { index, step in
                            StepRow(step: step, index: index, timerName: section.timerName(forStepAt: index), progress: progress)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
                    .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 30))
                    .environment(section)
                }
            }
        } header: {
            makeSectionTitle("Steps")
        }
    }
    
    /// Servings stepper and unit picker. Changing either rescales/converts every amount on screen.
    private var amountControls: some View {
        HStack {
            if recipe.servings > 0 {
                Button("Fewer Servings", systemImage: "minus") {
                    desiredServings = max(servings - 1, 1)
                }
                .disabled(servings <= 1)

                Text("\(servings) \(servings == 1 ? "serving" : "servings")")
                    .monospacedDigit()
                    .contentTransition(.numericText())

                Button("More Servings", systemImage: "plus") {
                    desiredServings = servings + 1
                }

                if desiredServings != nil, desiredServings != recipe.servings {
                    Button("Reset", systemImage: "arrow.counterclockwise") {
                        desiredServings = nil
                    }
                }
            }

            Spacer()

            Picker("Units", selection: $unitSystem) {
                ForEach(UnitSystem.allCases) { system in
                    Text(system.rawValue)
                        .tag(system)
                }
            }
            .pickerStyle(.menu)
            .fixedSize()
        }
        .labelStyle(.iconOnly)
        .buttonStyle(.bordered)
        .buttonBorderShape(.circle)
        .animation(.default, value: servings)
    }

    @ViewBuilder private var notesSection: some View {
        let notes = recipe.notes.trimmingCharacters(in: .whitespacesAndNewlines)

        if !notes.isEmpty {
            Section {
                Text(notes)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
                    .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 30))
            } header: {
                makeSectionTitle("Notes")
                    .padding(.top)
            }
        }
    }
        
    private func makeSectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.title3)
            .bold()
            .padding(.bottom, 5)
    }
    
    @ViewBuilder private var backButton: some View {
        Button("Close", systemImage: "xmark") {
            // Read when tapped, not while building the view, so the button doesn't redraw on every check.
            if progress.hasProgress {
                isConfirmingClose = true
            } else {
                dismiss()
            }
        }
        .confirmationDialog("Close this recipe? Your checkmarks will be cleared.", isPresented: $isConfirmingClose, titleVisibility: .visible) {
            Button("Close Recipe", role: .destructive) {
                dismiss()
            }

            Button("Keep Cooking", role: .cancel) {}
        }
    }
    
    @ViewBuilder private var optionsMenu: some View {
        Menu {
            Button {
                shareRecipe()
            } label: {
                Label("Share", systemImage: "square.and.arrow.up")
            }

            ClearCheckmarksButton(progress: progress)

            if canEdit {
                NavigationLink {
                    EditRecipe(recipe: recipe)
                } label: {
                    Label("Edit", systemImage: "pencil")
                }
            }
        } label: {
            Label("Options", systemImage: "ellipsis")
        }
    }

    /// Renders the recipe to a PDF right now (nothing is pre-generated or cached to disk) and hands
    /// the resulting file to the system share sheet.
    private func shareRecipe() {
        do {
            let data = try recipe.makePDFData()
            let url = FileManager.default.temporaryDirectory
                .appendingPathComponent(sanitizedFileName)
                .appendingPathExtension("pdf")
            try data.write(to: url, options: .atomic)
            shareItem = ShareItem(url: url)
        } catch {
            isShowingShareError = true
        }
    }

    private var sanitizedFileName: String {
        let cleaned = recipe.name
            .replacingOccurrences(of: "/", with: "-")
            .replacingOccurrences(of: ":", with: "-")
            .trimmingCharacters(in: .whitespacesAndNewlines)
        return cleaned.isEmpty ? "Recipe" : cleaned
    }
}

/// Which ingredients and steps are checked off while cooking. Shared with cook mode, which checks
/// steps off as you swipe past them.
@Observable
final class CookingProgress {
    private(set) var checkedIngredients: Set<UUID> = []
    private(set) var completedSteps: Set<UUID> = []

    var hasProgress: Bool {
        !checkedIngredients.isEmpty || !completedSteps.isEmpty
    }

    func isChecked(_ ingredient: Ingredient) -> Bool {
        checkedIngredients.contains(ingredient.id)
    }

    func isCompleted(_ step: Step) -> Bool {
        completedSteps.contains(step.id)
    }

    func toggle(_ ingredient: Ingredient) {
        if checkedIngredients.remove(ingredient.id) == nil {
            checkedIngredients.insert(ingredient.id)
        }
    }

    func toggle(_ step: Step) {
        if completedSteps.remove(step.id) == nil {
            completedSteps.insert(step.id)
        }
    }

    func complete(_ step: Step) {
        completedSteps.insert(step.id)
    }

    func reset() {
        checkedIngredients = []
        completedSteps = []
    }
}

/// Blocks swipe-to-dismiss once anything is checked off. A modifier so only it, not the screen it
/// wraps, re-evaluates as the checkmarks change.
private struct KeepOpenWhileCooking: ViewModifier {
    let progress: CookingProgress

    func body(content: Content) -> some View {
        content.interactiveDismissDisabled(progress.hasProgress)
    }
}

private struct ClearCheckmarksButton: View {
    let progress: CookingProgress

    var body: some View {
        if progress.hasProgress {
            Button {
                withAnimation {
                    progress.reset()
                }
            } label: {
                Label("Clear Checkmarks", systemImage: "checklist.unchecked")
            }
        }
    }
}

private struct IngredientRow: View {
    let ingredient: Ingredient
    let progress: CookingProgress

    var body: some View {
        let isChecked = progress.isChecked(ingredient)

        Button {
            withAnimation {
                progress.toggle(ingredient)
            }
        } label: {
            HStack(alignment: .firstTextBaseline) {
                Image(systemName: isChecked ? "checkmark.square.fill" : "square")
                    .foregroundStyle(isChecked ? Color.accent : Color.primary)

                IngredientText(ingredient: ingredient)
                    .strikethrough(isChecked)
                    .opacity(isChecked ? 0.4 : 1)
            }
        }
        .buttonStyle(.plain)
    }
}

/// The ingredient's amount and name. Its own view so checking off a different ingredient (which
/// re-evaluates every row) doesn't rebuild this text.
private struct IngredientText: View {
    @Environment(\.ingredientDisplay) private var ingredientDisplay

    let ingredient: Ingredient

    var body: some View {
        Text(ingredient.makeAttributedString(display: ingredientDisplay))
            .multilineTextAlignment(.leading)
    }
}

private struct StepRow: View {
    let step: Step
    let index: Int
    let timerName: String
    let progress: CookingProgress

    var body: some View {
        let isCompleted = progress.isCompleted(step)

        HStack(alignment: .firstTextBaseline) {
            Button {
                withAnimation {
                    progress.toggle(step)
                }
            } label: {
                Image(systemName: isCompleted ? "checkmark.circle.fill" : "\(index + 1).circle.fill")
                    .foregroundStyle(isCompleted ? .green : .blue)
                    .contentTransition(.symbolEffect(.replace))
            }
            .buttonStyle(.plain)

            StepText(step: step, timerName: timerName)
                .opacity(isCompleted ? 0.4 : 1)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(20)
        .glassEffect(.regular.interactive(), in: RoundedRectangle(cornerRadius: 30))
    }
}

/// A step's words with tappable ingredients and timers. Splitting the text into word groups is the
/// most expensive part of a row, so it lives here where checkmark changes can't reach it.
private struct StepText: View {
    let step: Step
    let timerName: String

    var body: some View {
        HFlow(spacing: .init(width: 5, height: 0)) {
            ForEach(step.getWordsWithAttributes().enumerated(), id: \.offset) { _, value in
                PopoverView(value: value, stepID: step.id, timerName: timerName)
            }
        }
    }
}

private struct ShareItem: Identifiable {
    let url: URL
    var id: URL { url }
}

/// Wraps the system share sheet so it can be triggered programmatically once the PDF is ready,
/// rather than requiring `ShareLink` to already hold a pre-rendered item.
private struct ShareSheet: UIViewControllerRepresentable {
    let url: URL

    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: [url], applicationActivities: nil)
        controller.completionWithItemsHandler = { _, _, _, _ in
            try? FileManager.default.removeItem(at: url)
        }
        return controller
    }

    func updateUIViewController(_: UIActivityViewController, context: Context) {}
}

/// One word or phrase of a step. Ingredient names (orange) show their amounts when tapped and time
/// phrases (blue) offer to start a timer; everything else is plain text.
struct PopoverView: View {
    @Environment(Recipe.Section.self) private var section
    @Environment(\.ingredientDisplay) private var ingredientDisplay
    let value: Step.WordGroup
    let stepID: UUID
    let timerName: String

    @State private var isShowingPopover = false

    var body: some View {
        let phrase = value.words.joined(separator: " ")

        if let color = value.color {
            let button =
                Button(phrase) {
                    isShowingPopover = true
                }
                .tint(color)

            if color == .accent {
                button
                    .popover(isPresented: $isShowingPopover) {
                        VStack {
                            ForEach(section.getIngredients(for: phrase), id: \.id) { ingredient in
                                Text(ingredient.makeAttributedString(display: ingredientDisplay))
                            }
                        }
                        .padding()
                        .presentationCompactAdaptation(.popover)
                    }
            } else if color == .blue, let durations = value.durations {
                button
                    .popover(isPresented: $isShowingPopover) {
                        TimerPopoverContent(durations: durations, stepID: stepID, timerName: timerName)
                            .padding()
                            .presentationCompactAdaptation(.popover)
                    }
            } else {
                button
            }
        } else {
            Text(phrase)
        }
    }
}

private struct TimerPopoverContent: View {
    let durations: [Step.ParsedDuration]
    let stepID: UUID
    let timerName: String

    @Environment(\.dismiss) private var dismiss
    @State private var errorMessage: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            ForEach(durations, id: \.self) { duration in
                Button("Start \(duration.label) Timer", systemImage: "timer") {
                    startTimer(for: duration)
                }
            }

            if let errorMessage {
                Text(errorMessage)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
    }

    private func startTimer(for duration: Step.ParsedDuration) {
        Task {
            do {
                try await TimerManager.shared.startTimer(named: timerName, duration: duration.timeInterval, stepID: stepID)
                dismiss()
            } catch TimerManager.TimerError.authorizationDenied {
                errorMessage = "Allow alarms for Recipe Book in Settings to start timers."
            } catch {
                errorMessage = "Couldn't start the timer."
            }
        }
    }
}

#Preview {
    NavigationStack {
        ViewRecipe(recipe: .palaminoSauce)
    }
}
