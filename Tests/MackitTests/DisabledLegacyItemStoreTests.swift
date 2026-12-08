import Foundation
import Testing

@testable import Mackit

/// The disabled legacy login items' record: persistence round-trip,
/// path-keyed upsert and removal.
///
/// Every test runs against its own UserDefaults suite domain, the same
/// pattern the app-language tests use — nothing here reads or writes the
/// app's real preferences. `@MainActor` because the store's mutators
/// are: the tests exercise them from the same isolation domain
/// production writes run in.
@MainActor
struct DisabledLegacyItemStoreTests {
    /// A fresh suite-backed store, with the previous run's leftover
    /// domain file cleaned up in passing (the domain file itself does
    /// not disappear with `removePersistentDomain`).
    private func makeStore() -> (store: DisabledLegacyItemStore, defaults: UserDefaults, domain: String) {
        let name = "DisabledLegacyItemStoreTests.\(UUID().uuidString)"
        let prefs = FileManager.default.homeDirectoryForCurrentUser
            .appendingPathComponent("Library/Preferences")
        if let files = try? FileManager.default.contentsOfDirectory(at: prefs, includingPropertiesForKeys: nil) {
            for file in files where file.lastPathComponent.hasPrefix("DisabledLegacyItemStoreTests.") {
                try? FileManager.default.removeItem(at: file)
            }
        }
        let defaults = UserDefaults(suiteName: name)!
        return (DisabledLegacyItemStore(defaults: defaults), defaults, name)
    }

    @Test func recordsRoundTrip() {
        let (store, _, domain) = makeStore()
        defer { UserDefaults().removePersistentDomain(forName: domain) }

        store.record(path: "/Applications/Notes.app", displayName: "Notes")
        store.record(path: "/Applications/Tools.app", displayName: nil)

        #expect(store.load() == [
            DisabledLegacyItem(path: "/Applications/Notes.app", displayName: "Notes"),
            DisabledLegacyItem(path: "/Applications/Tools.app", displayName: nil)
        ])
    }

    @Test func recordingTheSamePathReplacesTheRecord() {
        let (store, _, domain) = makeStore()
        defer { UserDefaults().removePersistentDomain(forName: domain) }

        // A path is one item; a second record for it would draw the row
        // twice, so the newer record replaces the older one.
        store.record(path: "/Applications/Notes.app", displayName: "Notes")
        store.record(path: "/Applications/Notes.app", displayName: "Renamed")

        #expect(store.load() == [DisabledLegacyItem(path: "/Applications/Notes.app", displayName: "Renamed")])
    }

    @Test func removeRecordsDropsOnlyTheNamedPaths() {
        let (store, _, domain) = makeStore()
        defer { UserDefaults().removePersistentDomain(forName: domain) }

        store.record(path: "/Applications/Notes.app", displayName: "Notes")
        store.record(path: "/Applications/Tools.app", displayName: "Tools")

        store.removeRecords(["/Applications/Notes.app"])
        #expect(store.load() == [DisabledLegacyItem(path: "/Applications/Tools.app", displayName: "Tools")])

        // Removing a path that holds no record changes nothing.
        store.removeRecords(["/Applications/Gone.app"])
        #expect(store.load() == [DisabledLegacyItem(path: "/Applications/Tools.app", displayName: "Tools")])
    }

    @Test func anUnreadablePayloadLoadsAsEmpty() {
        let (store, defaults, domain) = makeStore()
        defer { UserDefaults().removePersistentDomain(forName: domain) }

        // A payload no decoding run can make sense of (a hand-edited
        // domain) reads as no records — the worst case is a vanished
        // disabled row, never a crash or a duplicated one.
        defaults.set(Data("not a record".utf8), forKey: store.key)
        #expect(store.load().isEmpty)
    }
}
