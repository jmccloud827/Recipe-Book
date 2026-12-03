import SwiftUI

/// A distraction-free, one-step-at-a-time view for cooking: big text, the ingredients each step needs,
/// the recipe's running timers pinned on top, and the screen kept awake the whole time.
struct CookMode: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.ingredientDisplay) private var ingredientDisplay

    let recipe: Recipe
    let progress: CookingProgress

    @State private var currentPage = 0

    private struct Page: Identifiable {
        let step: Step
        let section: Recipe.Section
        let indexInSection: Int
        let number: Int
        var id: UUID { step.id }
    }

    private var pages: [Page] {
        var number = 0
        return recipe.sections.flatMap { section in
            section.steps.enumerated().map { index, step in
                number += 1
                return Page(step: step, section: section, indexInSection: index, number: number)
            }
        }
    }

    var body: some View {
        let pages = pages

        NavigationStack {
            TabView(selection: $currentPage) {
                ForEach(pages.enumerated(), id: \.element.id) { index, page in
                    stepPage(page, total: pages.count)
                        .tag(index)
                }

                finishedPage
                    .tag(pages.count)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .safeAreaInset(edge: .top) {
                ActiveTimersView(stepIDs: Set(pages.map(\.step.id)))
            }
            .safeAreaInset(edge: .bottom) {
                controls(pageCount: pages.count)
            }
            .navigationTitle(recipe.name)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Close", systemImage: "xmark") {
                        dismiss()
                    }
                }
            }
            .onChange(of: currentPage) { oldValue, newValue in
                // Swiping forward past a step counts as finishing it.
                if newValue > oldValue, pages.indices.contains(oldValue) {
                    progress.complete(pages[oldValue].step)
                }
            }
        }
        .onAppear {
            UIApplication.shared.isIdleTimerDisabled = true
            // Pick up where the cook left off: the first step that isn't checked off yet.
            currentPage = pages.firstIndex { !progress.isCompleted($0.step) } ?? 0
        }
        .onDisappear {
            UIApplication.shared.isIdleTimerDisabled = false
        }
    }

    private func stepPage(_ page: Page, total: Int) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 4) {
                    if !page.section.name.isEmpty {
                        Text(page.section.name)
                            .font(.headline)
                            .foregroundStyle(.secondary)
                    }

                    Text("Step \(page.number) of \(total)")
                        .font(.subheadline.bold())
                        .foregroundStyle(.blue)
                }

                HFlow(spacing: .init(width: 7, height: 6)) {
                    ForEach(page.step.getWordsWithAttributes().enumerated(), id: \.offset) { _, value in
                        PopoverView(value: value, stepID: page.step.id, timerName: page.section.timerName(forStepAt: page.indexInSection))
                    }
                }
                .font(.title2)
                .environment(page.section)

                let ingredients = page.step.mentionedIngredients
                if !ingredients.isEmpty {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("You'll Need")
                            .font(.headline)

                        ForEach(ingredients) { ingredient in
                            Text(ingredient.makeAttributedString(display: ingredientDisplay))
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
                    .glassEffect(.regular, in: RoundedRectangle(cornerRadius: 30))
                }
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var finishedPage: some View {
        ContentUnavailableView {
            Label("All Done", systemImage: "fork.knife")
        } description: {
            Text("Enjoy your \(recipe.name)!")
        } actions: {
            Button("Close") {
                dismiss()
            }
            .buttonStyle(.glassProminent)
        }
    }

    private func controls(pageCount: Int) -> some View {
        HStack {
            Button("Previous", systemImage: "chevron.left") {
                withAnimation { currentPage -= 1 }
            }
            .labelStyle(.iconOnly)
            .disabled(currentPage == 0)

            ProgressView(value: Double(min(currentPage, pageCount)), total: Double(max(pageCount, 1)))
                .padding(.horizontal)

            Button("Next", systemImage: "chevron.right") {
                withAnimation { currentPage += 1 }
            }
            .labelStyle(.iconOnly)
            .disabled(currentPage >= pageCount)
        }
        .font(.title2)
        .buttonStyle(.glass)
        .padding()
    }
}

#Preview {
    CookMode(recipe: .palaminoSauce, progress: CookingProgress())
}
