import Foundation
import Testing

@testable import Mackit

/// The launch-agent toggle's verdict logic.
///
/// `launchctl enable` and `launchctl disable` exit zero even for a label
/// that names no service — verified against a live launchd — so the exit
/// status cannot be the verdict on whether the override landed. The
/// action reads the recorded state back from launchd's own dump, and
/// these tests pin that verdict to the dump rather than to the exit
/// status.
@MainActor
struct LoginItemActionsTests {
    /// A user agent whose label and plist are the ones the canned
    /// launchctl answers for.
    private func item(label: String = "com.example.foo") -> LoginItem {
        LoginItem(
            id: "/tmp/\(label).plist",
            kind: .userAgent,
            label: label,
            plistPath: "/tmp/\(label).plist",
            targetPath: nil,
            app: nil,
            isEnabled: false
        )
    }

    /// A canned launchctl. `disabledDump` is what `print-disabled`
    /// answers; `loaded` decides the `print` probe; nil from any of them
    /// is the runner's failure answer.
    private func runner(
        overrideAnswer: String? = "ok",
        disabledDump: String? = nil,
        loaded: Bool = false,
        session: String? = "ok"
    ) -> LaunchctlRun {
        { arguments in
            switch arguments.first {
            case "enable", "disable":
                return overrideAnswer
            case "print-disabled":
                return disabledDump
            case "print":
                return loaded ? "state = running" : nil
            case "bootstrap", "bootout":
                return session
            default:
                return nil
            }
        }
    }

    /// The happy path: the override lands, the service is not loaded, so
    /// the bootstrap brings the session in line.
    @Test func enableSucceedsWhenTheOverrideIsRecorded() async throws {
        let outcome = await LoginItemActions.setEnabled(
            item(),
            enabled: true,
            launchctl: runner(disabledDump: "\"com.example.foo\" => enabled")
        )
        #expect(outcome.succeeded, "got \(outcome.failure ?? "nil")")
    }

    /// launchctl exited zero but the dump holds no record for the label:
    /// the override never landed, which is the no-op the exit status
    /// cannot see.
    @Test func enableFailsWhenTheOverrideIsNotRecorded() async throws {
        let outcome = await LoginItemActions.setEnabled(
            item(),
            enabled: true,
            launchctl: runner(disabledDump: "disabled services = {\n}")
        )
        #expect(!outcome.succeeded)
    }

    /// The dump records the opposite state: the command's effect and the
    /// recorded state disagree, so the run is reported as the failure it
    /// is rather than a success.
    @Test func enableFailsWhenTheRecordDisagrees() async throws {
        let outcome = await LoginItemActions.setEnabled(
            item(),
            enabled: true,
            launchctl: runner(disabledDump: "\"com.example.foo\" => disabled")
        )
        #expect(!outcome.succeeded)
    }

    /// A dump that cannot be read at all is a failure, not a pass: the
    /// verdict is unverifiable, and an unverifiable override must not
    /// read as done.
    @Test func enableFailsWhenTheDumpCannotBeRead() async throws {
        let outcome = await LoginItemActions.setEnabled(
            item(),
            enabled: true,
            launchctl: runner(disabledDump: nil)
        )
        #expect(!outcome.succeeded)
    }

    /// The override command itself failing is still a failure.
    @Test func enableFailsWhenTheOverrideCommandFails() async throws {
        let outcome = await LoginItemActions.setEnabled(
            item(),
            enabled: true,
            launchctl: runner(overrideAnswer: nil, disabledDump: "\"com.example.foo\" => enabled")
        )
        #expect(!outcome.succeeded)
    }

    /// The disable path's happy end: the record says disabled, the
    /// service is loaded, the bootout tears it down.
    @Test func disableSucceedsWhenTheOverrideIsRecorded() async throws {
        let outcome = await LoginItemActions.setEnabled(
            item(),
            enabled: false,
            launchctl: runner(disabledDump: "\"com.example.foo\" => disabled", loaded: true)
        )
        #expect(outcome.succeeded, "got \(outcome.failure ?? "nil")")
    }

    /// Disabling a service that is not loaded stops after the override:
    /// there is nothing to tear down, and the record confirms the state.
    @Test func disableOfAnUnloadedServiceStopsAfterTheOverride() async throws {
        let outcome = await LoginItemActions.setEnabled(
            item(),
            enabled: false,
            launchctl: runner(disabledDump: "\"com.example.foo\" => disabled", loaded: false)
        )
        #expect(outcome.succeeded, "got \(outcome.failure ?? "nil")")
    }

    /// The record still says enabled after a disable: the operation did
    /// not take, whatever the exit status was.
    @Test func disableFailsWhenTheRecordDisagrees() async throws {
        let outcome = await LoginItemActions.setEnabled(
            item(),
            enabled: false,
            launchctl: runner(disabledDump: "\"com.example.foo\" => enabled", loaded: true)
        )
        #expect(!outcome.succeeded)
    }

    /// The label is matched as a whole token: another label that merely
    /// contains it must not vouch for the override.
    @Test func aContainingLabelDoesNotVouchForTheOverride() async throws {
        let outcome = await LoginItemActions.setEnabled(
            item(label: "com.example.foo"),
            enabled: true,
            launchctl: runner(disabledDump: "\"com.example.foo.helper\" => enabled")
        )
        #expect(!outcome.succeeded)
    }

    /// A loaded service needs no bootstrap when enabled: the override
    /// alone is the whole change, and the run still succeeds.
    @Test func enablingALoadedServiceSkipsTheBootstrap() async throws {
        let outcome = await LoginItemActions.setEnabled(
            item(),
            enabled: true,
            launchctl: runner(disabledDump: "\"com.example.foo\" => enabled", loaded: true)
        )
        #expect(outcome.succeeded, "got \(outcome.failure ?? "nil")")
    }

    // MARK: Legacy login items

    /// A legacy login item: no plist, the target as its path.
    private func legacyItem(
        path: String = "/Applications/Target.app",
        label: String = "Target"
    ) -> LoginItem {
        LoginItem(
            id: "legacy:\(path)",
            kind: .legacyLoginItem,
            label: label,
            plistPath: nil,
            targetPath: path,
            app: nil,
            isEnabled: false
        )
    }

    /// A suite-backed store, with the previous run's leftover domain
    /// file cleaned up in passing (the same pattern the app-language
    /// tests use).
    private func makeStore() -> (DisabledLegacyItemStore, String) {
        let name = "LoginItemActionsTests.\(UUID().uuidString)"
        let prefs = FileManager.default.homeDirectoryForCurrentUser
            .appendingPathComponent("Library/Preferences")
        if let files = try? FileManager.default.contentsOfDirectory(at: prefs, includingPropertiesForKeys: nil) {
            for file in files where file.lastPathComponent.hasPrefix("LoginItemActionsTests.") {
                try? FileManager.default.removeItem(at: file)
            }
        }
        return (DisabledLegacyItemStore(defaults: UserDefaults(suiteName: name)!), name)
    }

    /// Records the paths a canned legacy operation received. A
    /// lock-protected class rather than a captured array: the seams are
    /// `@Sendable`, the same contract `LaunchctlRun` keeps.
    private final class PathRecorder: @unchecked Sendable {
        private let lock = NSLock()
        private var paths: [String] = []

        func record(_ path: String) {
            lock.lock()
            paths.append(path)
            lock.unlock()
        }

        var recorded: [String] {
            lock.lock()
            defer { lock.unlock() }
            return paths
        }
    }

    /// Disabling a legacy entry removes it from the list *and* records
    /// it: the record is what keeps the item visible and re-enableable
    /// at the next scan, because the list itself has no disabled state.
    @Test func disablingALegacyItemRecordsIt() async throws {
        let (store, domain) = makeStore()
        defer { UserDefaults().removePersistentDomain(forName: domain) }

        let removed = PathRecorder()
        let outcome = await LoginItemActions.setEnabled(
            legacyItem(),
            enabled: false,
            legacyRemove: { removed.record($0) },
            store: store
        )

        #expect(outcome.succeeded)
        #expect(removed.recorded == ["/Applications/Target.app"])
        #expect(store.load() == [DisabledLegacyItem(path: "/Applications/Target.app", displayName: "Target")])
    }

    /// Re-enabling re-inserts the entry and drops the record — but only
    /// once a read-back of the list verifiably holds it: from the scan's
    /// point of view the item is an ordinary enabled entry again.
    @Test func enablingALegacyItemForgetsTheRecord() async throws {
        let (store, domain) = makeStore()
        defer { UserDefaults().removePersistentDomain(forName: domain) }
        store.record(path: "/Applications/Target.app", displayName: "Target")

        let inserted = PathRecorder()
        let outcome = await LoginItemActions.setEnabled(
            legacyItem(),
            enabled: true,
            legacyInsert: { inserted.record($0) },
            legacyPaths: { ["/Applications/Target.app"] },
            store: store
        )

        #expect(outcome.succeeded)
        #expect(inserted.recorded == ["/Applications/Target.app"])
        #expect(store.load().isEmpty)
    }

    /// An insert that did not land (the read-back finds no entry) keeps
    /// the record: a dropped record with no entry behind it is an item
    /// no scan can ever see again. The record and the disabled row it
    /// draws survive, and the user can simply re-toggle.
    @Test func enablingALegacyItemThatDidNotLandKeepsTheRecord() async throws {
        let (store, domain) = makeStore()
        defer { UserDefaults().removePersistentDomain(forName: domain) }
        store.record(path: "/Applications/Target.app", displayName: "Target")

        let outcome = await LoginItemActions.setEnabled(
            legacyItem(),
            enabled: true,
            legacyInsert: { _ in },
            legacyPaths: { [] },
            store: store
        )

        #expect(outcome.succeeded)
        #expect(store.load() == [DisabledLegacyItem(path: "/Applications/Target.app", displayName: "Target")])
    }

    /// A legacy item without a target cannot be applied at all, and
    /// touching no record is part of that: a failed toggle must not
    /// leave the store describing a state the system was never put in.
    @Test func aLegacyItemWithoutATargetFailsWithoutRecording() async throws {
        let (store, domain) = makeStore()
        defer { UserDefaults().removePersistentDomain(forName: domain) }

        let dangling = LoginItem(
            id: "legacy:",
            kind: .legacyLoginItem,
            label: "Dangling",
            plistPath: nil,
            targetPath: nil,
            app: nil,
            isEnabled: true
        )
        let outcome = await LoginItemActions.setEnabled(dangling, enabled: false, store: store)

        #expect(!outcome.succeeded)
        #expect(store.load().isEmpty)
    }
}
