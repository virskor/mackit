import Foundation
import Testing

@testable import Mackit

/// Bulk selection acts on the list the window is showing.
///
/// The regression this file guards: "Select Safe Items Only" used to run on
/// the whole item list and filter only by risk, so using it from a category
/// checked safe entries in every other category too — and the clean then
/// targeted exactly that selection, deleting categories the user never
/// opened. "Select All" already worked on the visible list; the two menu
/// entries beside each other now share that scope.
@MainActor
struct SelectAllScopeTests {
    private func makeVM() -> AppViewModel {
        let vm = AppViewModel(statsPolling: false)
        // AppViewModel's init reads the real shared settings file; declare
        // the starting state so a machine that saved a general selection
        // cannot leak it into the assertions.
        vm.generalSelectedRows = nil
        vm.autoSelectRisk = .none
        return vm
    }

    private func item(
        _ ruleID: String,
        _ name: String,
        category: JunkCategory,
        risk: RiskLevel = .safe,
        size: Int64 = 10
    ) -> JunkItem {
        JunkItem(
            ruleID: ruleID,
            title: name,
            detail: name,
            path: "/tmp/\(name)",
            category: category,
            risk: risk,
            size: size
        )
    }

    /// Safe entries in several developer categories, a review-level entry
    /// inside the filtered category, and one general-scoped entry — enough
    /// to tell the visible slice apart from the whole item list.
    private func seed(_ vm: AppViewModel) {
        vm.apply(.discovered([
            item("flutter.pub-hosted", "pub-cache", category: .flutter),
            item("flutter.dart-tool", "dart-server", category: .flutter),
            item("flutter.pub-cache-bin", "flutter-review", category: .flutter, risk: .review),
            item("node.npm-cacache", "npm-cache", category: .node),
            item("python.pip-cache", "pip-cache", category: .python),
            item("xcode.archives", "archives", category: .xcode, risk: .review),
            item("browser.chrome-cache", "chrome-cache", category: .browser),
        ]))
        // The general page pre-checks its safe/review rows as items arrive.
        // Start every test from an empty selection so the assertions below
        // describe the bulk action, not the default pre-check policy.
        vm.selection = []
    }

    @Test func safeSelectIsLimitedToTheSelectedCategory() {
        let vm = makeVM()
        seed(vm)
        vm.selectCategory(.flutter)

        vm.selectAllSafe()

        // Only the category's safe entries — not the review-level entry in
        // the same category, and not the safe entries in .node, .python or
        // the general scope.
        #expect(Set(vm.selection) == [
            "flutter.pub-hosted::/tmp/pub-cache",
            "flutter.dart-tool::/tmp/dart-server",
        ])
    }

    /// The dangerous half of the bug: the clean target is the selection, so
    /// a cross-category safe-select was also a cross-category delete.
    @Test func cleanAfterCategorySafeSelectTargetsOnlyThatCategory() {
        let vm = makeVM()
        seed(vm)
        vm.selectCategory(.flutter)

        vm.selectAllSafe()
        vm.requestClean()

        #expect(Set(vm.selectedItems.map(\.category)) == [.flutter])
        #expect(vm.selectedItems.count == 2)
    }

    @Test func safeSelectFollowsTheSearchField() {
        let vm = makeVM()
        seed(vm)
        vm.selectCategory(.flutter)
        vm.searchText = "pub"

        vm.selectAllSafe()

        // The search field narrows the visible list, so the bulk action
        // narrows with it — the same rule "Select All" follows.
        #expect(Set(vm.selection) == ["flutter.pub-hosted::/tmp/pub-cache"])
    }

    @Test func safeSelectWithoutACategoryCoversTheWholeDeveloperScope() {
        let vm = makeVM()
        seed(vm)

        vm.selectAllSafe()

        // With no category filter the visible list is the whole developer
        // scope, so every safe developer entry is checked — and the
        // general-scoped entry stays out, because this is the window's
        // developer list.
        #expect(Set(vm.selection) == [
            "flutter.pub-hosted::/tmp/pub-cache",
            "flutter.dart-tool::/tmp/dart-server",
            "node.npm-cacache::/tmp/npm-cache",
            "python.pip-cache::/tmp/pip-cache",
        ])
    }

    /// The general page has no filters of its own — a search text left over
    /// from the developer list must not narrow its bulk selection.
    @Test func safeSelectOnTheGeneralPageCoversEveryGeneralItem() {
        let vm = makeVM()
        seed(vm)
        vm.showGeneralCleanup()
        vm.searchText = "pub"

        vm.selectAllSafe()

        #expect(vm.selection == ["browser.chrome-cache::/tmp/chrome-cache"])
    }

    /// The tray one-click clean has no window context and deliberately
    /// sweeps both scopes; the window's filters must not leak into it.
    @Test func traySafeSelectStillSweepsBothScopes() {
        let vm = makeVM()
        seed(vm)
        vm.selectCategory(.flutter)
        vm.searchText = "pub"

        vm.selectAllSafe(allScopes: true)

        let everySafeItem = Set(vm.items.filter { $0.risk == .safe }.map(\.id))
        #expect(Set(vm.selection) == everySafeItem)
    }
}
