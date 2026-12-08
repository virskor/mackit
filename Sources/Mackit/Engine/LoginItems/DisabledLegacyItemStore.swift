import Foundation

/// One legacy login item Mackit has switched off.
///
/// The legacy login-items list has no disabled flag — presence *is* the
/// enabled state, so disabling deletes the entry — and the scanner only
/// enumerates entries that are present. Without a record of its own,
/// Mackit would forget a switched-off item at the next scan: the row
/// would vanish and the change would be irreversible from the app. The
/// record is that memory: enough to redraw the row as disabled and to
/// re-insert the entry when the user switches it back on.
struct DisabledLegacyItem: Equatable, Sendable, Codable {
    /// The entry's resolved target path — the same path
    /// `LegacyLoginItems.insert` re-inserts.
    let path: String
    /// The entry's display name, when the list carried one; the row's
    /// label for an item the snapshot can no longer supply.
    let displayName: String?
}

/// Persists which legacy login items Mackit has disabled, so they
/// survive a rescan (and an app restart) as visible, re-enableable rows.
///
/// The store's writes serialize on the main actor: `record` and
/// `removeRecords` each run load-modify-write, and the toggle path (off
/// the main actor, inside `LoginItemActions`) and the scan's prune (on
/// it) would otherwise race one whole read-modify-write apart. `load` is
/// deliberately not isolated: a read that misses a just-written record
/// is benign — the scan synthesizes from whatever generation it saw, and
/// the next scan sees the new one — while a lost write is not.
///
/// `@unchecked Sendable` because the store crosses isolation domains (the
/// toggle path constructs it off the main actor and its mutators hop back
/// onto the main one) and its only stored property is a `UserDefaults`,
/// which is documented thread-safe; the struct itself holds no other
/// state, so there is nothing further to synchronize.
struct DisabledLegacyItemStore: @unchecked Sendable {
    private let defaults: UserDefaults
    /// Internally visible so tests can write a corrupt payload under the
    /// real key (a hand-rolled string in a test would pass vacuously if
    /// the two ever diverged).
    let key = "loginItems.disabledLegacyItems"

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
    }

    /// The records as last written. An unreadable payload (a hand-edited
    /// domain, a schema from a different app version) reads as no
    /// records — the worst case is a vanished disabled row, never a
    /// crash or a duplicated one.
    func load() -> [DisabledLegacyItem] {
        guard let data = defaults.data(forKey: key) else { return [] }
        return (try? JSONDecoder().decode([DisabledLegacyItem].self, from: data)) ?? []
    }

    /// Adds a record, or replaces the one for the same path — a path is
    /// one login item, and two records for it would draw the row twice.
    @MainActor
    func record(path: String, displayName: String?) {
        var records = load().filter { $0.path != path }
        records.append(DisabledLegacyItem(path: path, displayName: displayName))
        save(records)
    }

    /// Drops the records for `paths`. Missing paths are fine: removal is
    /// idempotent, and a prune naming a path that is already gone is the
    /// normal outcome of two scans agreeing.
    @MainActor
    func removeRecords(_ paths: [String]) {
        let doomed = Set(paths)
        guard !doomed.isEmpty else { return }
        let records = load()
        let remaining = records.filter { !doomed.contains($0.path) }
        guard remaining.count != records.count else { return }
        save(remaining)
    }

    private func save(_ records: [DisabledLegacyItem]) {
        guard let data = try? JSONEncoder().encode(records) else { return }
        defaults.set(data, forKey: key)
    }
}
