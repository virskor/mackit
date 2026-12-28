# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.23] - 2026-12-28

### Fixed

- **"Select Safe Items Only" now stays inside the category or search results the list is showing** — it used to check every safe item in the cleanup mode, so the following clean removed entries from categories the user never opened.

## [1.0.22] - 2026-12-08

### Changed

- **The window sidebar's icons are now drawn in the same label color as their titles** — every destination paints its symbol in that color, so each icon reads as part of its row's text instead of as a separate colored mark.
- **The content toolbar's rescan button now sits beside the clean button** — the row's two actions group at its tail, rescan first and clean last, instead of the scan control opening the row next to the sort and filter.

### Fixed

- **Startup items switched off in the legacy login-items list no longer vanish at the next scan** — they stay listed as disabled rows and can be switched back on in place, the way disabled launch agents already behave.

## [1.0.21] - 2026-11-26

### Changed

- **The tray panel no longer shows the wallpaper through its background** — the panel window paints its own opaque surface instead of the system's translucent popover chrome.
- **The tray menu no longer spends CPU re-rendering while it is closed** — the hidden panel's view tree is torn down until the next open, and the process ranking is only sampled while the panel is visible.

## [1.0.20] - 2026-11-19

### Added

- **The tray icon now has a right-click context menu** — one native menu carries the main window and settings entries, every tool page, the CPU / memory / temperature display switches with their current states, check for updates, about and quit, without opening the panel first.

### Removed

- **The desktop floating stats window is gone** — CPU / memory / temperature remain in the menu-bar item and the tray panel, and the settings page and tray menu no longer offer the overlay.

## [1.0.19] - 2026-11-15

### Added

- **The tray panel is now tabbed, with Processor and Memory pages beside the overview** — the tabs sit in a folder-style header, and the shared bottom bar keeps the panel's clean, settings and main-window actions.
- **The Processor page shows live load, per-core rings, load averages, user/system/temperature figures, a stacked CPU history from live to 24 hours, and the processes using the most CPU** — process rows group an app's helpers and show a multi-process group's count.
- **The Memory page shows pressure, the app/wired/compressed/cached/free composition, page-in and page-out rates, swap usage, a history for used, compressed and swap memory, and the processes holding the most memory** — it uses the same grouped process rows as the Processor page.
- **The duplicate-file tool can sort its groups by size** — a menu beside the threshold orders them largest-first (the new default) or smallest-first, and re-orders the groups already found while a scan is still running.

### Changed

- **The overview's app memory rows now include each app's helper processes** — the row reports the whole process group, so its figure agrees with the Memory page instead of showing only the main process.
- **Memory Used now matches Activity Monitor's figure** — app memory, wired memory and compressed memory sum the same way, and the menu-bar percentage, overview row and Memory page all report that total.

## [1.0.18] - 2026-11-07

### Added

- **An appearance picker in Settings chooses light, dark or following the system** — it applies to the main window, the tray panel and every sheet immediately, without a restart.
- **Gradle, Maven and JDK caches now sit in a Java category of their own** — the Android category keeps the SDK, Android Studio and Kotlin/Native caches.
- **A duplicate-file tool finds content that exists more than once** — it scans your home folder, groups files with byte-identical content, marks the copy it suggests keeping, and moves only what you check to the Trash.

## [1.0.17] - 2026-11-03

### Added

- **Double-clicking a scan result opens its detail sheet** — the entry's full path, size, modification date and risk, with clean, show-in-Finder, copy-path and close actions.
- **Russian, Spanish and French join the interface languages** — every screen is translated in all three, selectable in Settings or followed from the system language, and Russian count phrases follow Russian grammar (1 файл / 2 файла / 5 файлов).

### Changed

- **Each scan result's path now lives inside its name column** — it moved out of its own narrow column, where it truncated to a fraction of its width, into the name column as a third line with the full path on hover, and the category filters moved from the window's sidebar into a draggable rail beside the table.

## [1.0.16] - 2026-11-02

### Added

- **CPU temperature, in degrees, on the menu bar, the panel and the desktop stats** — read through the SMC, shown in whole degrees and turned orange from 95°C up, with the thermal-state word kept as the fallback when no sensor answers.
- **A startup-items tool manages what opens at login** — the new page lists every launch agent, launch daemon and legacy login item grouped by app with a switch per entry and a master switch per app, and changing a system service goes through the Mackit helper service installed on first use behind the standard password prompt.
- **An ignore list keeps chosen entries and rules out of every later scan** — right-click any scan result to ignore that path or its whole rule, manage both lists in the new settings tab, and the choice survives restarts and reaches the tray agent.
- **Leftover caches of removed apps are now listed for cleaning** — the scan enumerates the shared cache pools once, subtracts every path the static rules and the installed apps already claim — including a live app's helper and extension cache spellings — and offers only the unclaimed remainder as an opt-in row.
- **Xcode's device logs join the cleanup list** — the logs collected from connected devices are re-collected on the next connect, and the rule sits at the same review level as the device-support files.

### Changed

- **The general cleanup page's long lists fold away** — the unused-language and app-junk rows start collapsed when they carry more than six entries and expand from the disclosure arrow in the row header, with the row's total and selection unchanged by folding.
- **Scans read each directory once** — the project-junk walk, Downloads scan, app-residue probe and Application Support index now take one bulk listing per directory instead of a stat per entry, and the shared `~/Library` listings, language subtags and merge dedup index are each computed once per scan instead of per app, per localization or per merge batch.
- **Result pages stop re-doing per-frame work** — the general cleanup page's hundreds of sub-rows render lazily, large-file rows cache their size text, and the treemap skips its re-sort when children already arrive largest-first.
- **Spotify's cache is no longer swept wholesale** — it holds your offline library rather than regenerable bytes, so it stays out of the app-junk sweep while the uninstall tool still removes it together with the app.

### Fixed

- **A cache directory that changed since the scan is refused instead of deleted** — the clean engine re-reads each item's vnode identity right before removing it, so a path that now names a different directory than the one that was measured fails with a rescan prompt rather than being deleted under its measured size.

## [1.0.15] - 2026-11-01

### Changed

- **The DMG install background's arrow is drawn by hand** — the shaft flicks up as it leaves the app icon, bows about 5pt at mid-span and settles level at the head, a lighter retrace rides its first half, and the head is an open V of two stroked barbs instead of a filled triangle. The straight shaft plus triangle read as vector clip-art on the soft gradient; the hand-drawn stroke reads as a marker. Geometry stays inside the icon band the Finder layout expects, so icon positions and window bounds are unchanged.

### Fixed

- **The sidebar no longer clips its contents in the longer localizations** — the list carried a 232pt minimum width while the split-view column renders narrower than that on current macOS, so the list's content overflowed its column and the overflow came back clipped at the leading edge: in Japanese every row lost the first characters of its title (すべての項目 showed as ての項目), the row icons and the section headers vanished entirely, and the footer's disk title and settings capsule were cut off the same way. The minimum is gone — the column's width belongs to `navigationSplitViewColumnWidth` — and the rows truncate at the tail at any width, the way a system sidebar does; the footer's capsule labels and the section headers gained `lineLimit(1)` so a narrow sidebar shortens them instead of overflowing.
- **The settings tab bar sizes itself to its labels** — `.pickerStyle(.segmented)` fills whatever width it is offered on current macOS and ignores `.fixedSize()`, which stretched the five tabs across the whole card as equal segments and cramped the longest localized label ("Project Directories" reads プロジェクトのディレクトリ in Japanese). The tabs are now `SegmentedBlock` in a new label-hugging `.content` width — each segment takes its label's width and the control centers in the toolbar the way a native Mac segmented control does — with a `ViewThatFits` fallback to the existing equal-width mode, where labels truncate rather than overflow the card, if a translation ever outgrows it.

## [1.0.13] - 2026-10-28

### Changed

- **"Show in Finder" now reveals the file or folder selected**, the way every other Mac app does: the reveal asks the system for the Finder automation consent the first time it is needed, brings Finder forward with the item selected once granted, and falls back to opening the enclosing folder when the consent is refused.

## [1.0.12] - 2026-10-27

### Added

- **Korean and Japanese interface languages** — the String Catalog now carries all 956 keys in `ko` and `ja` beside the existing Simplified Chinese / English / Traditional Chinese, and Settings → General's language picker offers them with their endonyms (한국어 / 日本語), following the system when set to "Follow system". Both bundles declare the five localizations, and the unused-language-packs rule keeps `ko` and `ja` per bundle the way it already kept Chinese and English: whoever runs Mackit reads at least one of the five, so cleaning may no longer strip Korean or Japanese out of every other app on the machine. Translations follow the existing placeholder and separator conventions (positional `%1$@` / `%2$lld`, the unspaced `·` of the treemap tile line, `\n` in the welcome message), and `LocalizationTests` now checks all five `.lproj` key sets instead of three.
- **Korean and Japanese READMEs** (`README_KO.md` / `README_JA.md`) — the full English README translated, with the app's own Korean/Japanese UI terminology (스캔 / スキャン, 정리 / クリーンアップ, 캐시 / キャッシュ, 휴지통 / ゴミ箱) so the documentation and the product read as one, and every command, path, identifier and URL byte-identical to the English source.
- **Traditional Chinese README** (`README_ZH_HANT.md`) — the Simplified Chinese README in Traditional Chinese with Taiwan vocabulary matching the app's `zh-Hant` UI strings (快取, 應用程式, 垃圾桶, 記憶體, 資料夾, 選單列, 硬體, 圖示 …), carrying the same 1.0.11 corrections the English README already had (the app-uninstall page no longer documents the removed last-opened times). All five READMEs cross-link in their own language order.

## [1.0.11] - 2026-10-27

### Added

- **Settings → General reports the app's own permissions** — Full Disk Access, the Finder and Terminal automation consents and administrator authorization each get a row with their live status, what the permission unlocks, and a button that opens the exact settings row, with the statuses re-probed whenever the app returns to the foreground so a grant made while it was in the background shows up without a relaunch
- **Cache cleanup for fourteen more language ecosystems** — Ruby, PHP, .NET, Scala, Haskell, Clojure, Elixir/Erlang, Lua, Julia, OCaml, Zig, Nim, Crystal and Perl each join the scan as their own category with brand mark, and every path was verified against the installed tool or its official source rather than assumed.

### Changed

- The large-file analysis page's unreadable-folders notice now appears only while Full Disk Access is missing: with the grant in place the folders the walk still could not read are ignored, because a grant cannot unlock a system-protected or locked folder and the notice would only send the user to a permission they already have.

### Removed

- The app uninstall page no longer shows when an app was last opened. Those dates come from the Spotlight index's per-app usage record, which exists only while the index serves the volume the app lives on — Full Disk Access neither gates them for `/Applications` nor creates index records, so the 1.0.10 page read a machine whose data volume is not indexed as "never launched" for every third-party app and its notice pointed at a grant that cannot help. The dates, the "never launched" guess and the notice are all gone; every row keeps its icon, version, size and leftover-file count.

## [1.0.10] - 2026-10-26

### Added

- **App uninstall** is its own tool page in the sidebar's Tools section: every app in `/Applications` and `~/Applications` with its icon, version, size, leftover-file count and last-opened time. One row per app with a tri-state checkbox — bundle and all leftovers, or nothing — expandable per leftover file with its own checkbox, risk label and path. The confirmation sheet names running apps before the clean refuses them, offers a one-tap "Select all" for unchecked leftovers, and cleans through the same engine as the cleanup scan (move to Trash or delete permanently, per the shared setting). Without Full Disk Access the last-opened times read as unavailable rather than "never launched"
- **Large file analysis** is a second new tool page, directly under disk analysis: it walks the whole startup disk and lists every file at or above a threshold (500 MB / 1 GB / 5 GB, decimal units matching Finder's Get Info). The walk waits for the button — a full traversal is minutes of IO — then streams hits in under a strip showing the found count, directories visited, the directory being read, elapsed time and a cancel. Six sort orders (size / name / date, both ways), search by name, and the checked files clean through the same shared sheet and engine, with the plain warning that a large file may be a VM image, a database or a project. Unreadable folders are counted and named, a stopped walk labels its list partial, and Documents / Desktop / Downloads are skipped unless opted in on the start screen
- **Crash log collection**: when the app or the tray agent dies on a fatal signal or an uncaught Objective-C exception, one plain-text record with the process, the cause and the backtrace is written to Application Support/Mackit/CrashLogs before the process dies — in addition to the system's own report — and the records are listed in Settings → General under a switch that is on by default, each opening a detail sheet with on-demand symbolication through the system `atos`, reveal in Finder, export and delete; the newest 50 are kept

### Changed

- Apps are no longer part of the cleanup scan: its app phase now covers only the regenerable junk (caches, HTTP storages, WebKit data, logs, crash reports) feeding the general module's "App Junk" row, while bundles and their data live exclusively in the uninstall tool. The "Scan Installed Apps" setting now reads "Scan App Junk", and the clean progress overlay and result card became shared components (`CleanProgressOverlay` / `CleanResultCard`)
- "Show in Finder" now selects the file it reveals. It probes the Finder automation permission first (never prompting) and falls back to opening the enclosing folder when automation is unavailable, so the click never reads as a no-op

### Fixed

- The uninstall tool's residue probe could be talked into listing `~/Library` or the user's documents for removal: it spliced the app's own name and bundle identifier — both attacker-controlled, both read from the app's Info.plist — into the paths it looked in. Probe keys are now refused unless they are plain file names, and every residue path must resolve strictly inside the home directory
- The memory ranking's quit button no longer signals an unrelated process when a pid has been recycled; a row is acted on only while the resolved app is still the one rendered
- Stop now stops the scan: a unit cancelled on its way to its turn skips its walk instead of running to completion after the button was pressed
- A Homebrew action can no longer hang behind its own timeout: the child is killed outright a few seconds after the polite terminate, which closes the pipes and ends the wait
- The protected-path check now runs at the moment of the delete rather than only when the item was picked — the window in between re-measured the entry and could swap it
- The uninstall page's icon cache is capped with first-in eviction
- A project root that is itself a symlink is now scanned instead of silently reporting nothing, with the reported paths naming the directory the bytes actually live in
- A settings file listing the same project root twice no longer shows the row twice
- The general cleanup page no longer crashes if a rule id is ever renamed; the layout test keeps every id in sync with the catalog

## [1.0.9] - 2026-10-25

### Added

- Homebrew manager: a new tool page in the sidebar's Tools section, with the official Homebrew GUIs' information architecture and Mackit's space angle beside it. Six sections — Installed, Upgrades, Install, Services, Diagnostics, Configuration. The package lists filter by kind (formula / cask, a full-width segmented band) and by origin (everything / only what you asked for / only what came in as a dependency — the set `brew autoremove` would take — with each option labelled by the row count it leaves), and selecting a package opens the facts a terminal user would look up: description, installed and latest versions, install date, whether the package was requested or pulled in as a dependency, license, tap, size and homepage, plus the dependency and dependent lists — a dependent is what blocks an uninstall, so it is named where the uninstall button is, and the uninstall itself goes through a confirmation dialog. The space angle stays in view in the header strip — formulae and cask counts, the cache total, the Cellar total — with cleanup, autoremove, upgrade-all and per-package upgrade actions each showing the terminal command it runs. Services lists every service's status and PID with start / stop / restart; Diagnostics runs `brew doctor` and Configuration reads `brew config`, both copyable. A machine without Homebrew gets the official installer command to copy and a recheck button that flips the page into the manager once Terminal is done. Degraded mode — brew's JSON unreadable, an old brew without `json=v2` — keeps the name+version list and disables only the filters that need the missing flag. Every brew command and JSON shape was verified against a real Homebrew 7.x installation, the services JSON read from brew's own source, so no output format here is guessed
- Installing packages from the manager: the Install section searches brew's local index (`brew search`, one call per kind so the kind is exact), enriches the hits with one bulk `brew info --json=v2` per kind — description, installed state — and installs through the same action path as everything else, so the progress pill, the output log and the post-install refresh all come along
- Live progress for brew actions: the runner streams brew's output line by line and a pill pinned in the page's bottom-right corner shows the running action's plan, current package and elapsed time; clicking it opens the full output log, which stays reachable for a few seconds after the action finishes before the pill gets out of the corner. Progress is honest about what brew reports: the plan size comes from the model's own outdated list (brew states no total outside a dry run), per-package `==> Upgrading` lines count as steps, `brew autoremove`'s header supplies its own total, and cleanup stays indeterminate rather than inventing a percentage

### Changed

- The action toast reads as a notice instead of a slab. The plate stays neutral on every style — a success toast used to be a solid green slab on macOS 26+, where a glass tint covers the entire surface — and the semantic color lives in a small tinted icon chip and a countdown hairline that drains across the toast's 3.5-second budget, anchored to the toast's own raise time so a repeated message restarts the drain; the auto-dismiss previously read as the toast vanishing mid-sentence. Every copy affordance confirms itself now: the Homebrew command rows, the diagnostics and configuration copies and the item list's Copy Path used to succeed silently, indistinguishable from a dead button without pasting somewhere first
- The in-card search fields are one glass component. The content toolbar's field was hand-painted flat — the system reserves Liquid Glass for its own toolbars and sidebars, so a text field in a content area has to bring its own plate — and it stayed flat on macOS 26 while the controls around it went glass. `SearchField` now rides the same `GlassSurface` every other control in the app uses, glass on macOS 26+ and the flat fill the field always had below, in the system's capsule shape; the Homebrew panes' search fields are the same component rather than more hand-built copies, with the spinner-while-searching state built in
- The hardware detection page sits in the sidebar's Tools section: a read-only report about the machine is a utility like disk analysis and the Homebrew manager, not a footer entry beside Settings

### Fixed

- The About page, the share message and both READMEs open the official site at its new root address (`https://www.mingcui.cn`); the site moved off the `/mackit/` path

## [1.0.8] - 2026-10-24

### Fixed

- The main window's traffic lights and system-styled controls now take the macOS 26+ appearance instead of the pre-macOS-26 one. SwiftPM stamps the linked binary's `LC_BUILD_VERSION` with the deployment target for both `minos` and `sdk`, so the app — built against the macOS 27 SDK — declared `sdk 14.0`, and AppKit read that as "a pre-macOS-26 app": the window drew the small traffic lights (12pt discs with glyphs always visible) and the old control metrics while every other current app on the system drew the macOS 26+ chrome (14pt discs with glyphs on hover, larger controls). `build-app.sh` now restates the SDK the build actually compiled against through the linker's `-platform_version`, keeping `minos` at the deployment target so the app still installs on macOS 14. Nothing in the app's own code changes; the window keeps its hidden title bar and full-bleed layout
- The sidebar keeps the macOS 26+ Liquid Glass instead of flattening into a plain gray. The window-level background painted `windowBackgroundColor` behind the whole `NavigationSplitView`, sidebar column included, so the sidebar's translucent glass sampled a flat opaque wall rather than the window's own glass backdrop and lost the specular gradient the system's sidebars wear; the sidebar footer's `.bar` material was a second opaque slab in the same column, reading as a lighter block under the list. The window backdrop now stays clear on macOS 26+ so the glass samples the window directly, and the footer's slab gives way to the ultra-thin material: the footer is a bottom inset the list scrolls behind, so a footer with no backdrop at all showed the bottom row straight through its own "Startup Disk" figures, and an opaque one sawed a slab off the sidebar — the ultra-thin material frosts the scrolled row out while staying translucent enough for the sidebar's glass to keep showing through. Below 26 there is no glass to preserve and the window's backdrop is the plain window background color, so the legacy treatment is painted exactly as before — the gate is a runtime OS-version check rather than an SDK declaration, and the legacy branch runs on every launch on the floor OS

## [1.0.7] - 2026-10-23

### Changed

- macOS 26 and later now render the app's own surfaces in Liquid Glass instead of the hand-painted plates: the action toast, the clean-progress card, the treemap's hover label, the tray panel's quit hint and clean pill, the disk-analysis navigation chevrons and every brand call-to-action. `GlassSurface` owns the switch — one component decides between `glassEffect` (macOS 26+) and the exact fill, hairline and shadow each surface painted before — so macOS 14 and 15 keep the appearance they had, and the Liquid Glass pilot that `BrandCTAButton` carried as an opt-in is now the default everywhere the button appears, the results page's "Done" included. Glass replaces the fallback's hairline and shadow rather than stacking on them, and a disabled control stays on the flat fill, where a dimmed glass reads as broken rather than as "not now". System-styled controls — push buttons, switches, segmented pickers, the sidebar, tables, forms, progress views — follow the system's own macOS 26 appearance and are deliberately untouched

- The content toolbar's actions carry real weight. Scan, sort, the safe-only switch, the search field and the clean button all ran on default metrics, so a button in the hand-built row rendered at text-button weight beside the prominent clean button and the whole strip read as scaffolding. The actions now use explicit `.bordered` / `.button` styles at `.large` — the same treatment the results page already gave its rescan button — the switch steps up to `.regular`, the search field and the clean button grow to match, and the row gains height. Those styles are also what let the actions pick up the system's own macOS 26 surface, so the row reads as one piece on every OS rather than a styled button among naked ones

- The sidebar reads as one list. Every row is a single line at one height — the cleanup rows used to stack the item count under the title while the module entries were single-line, so a tall row and a short one alternated with no rule saying why — with the count folded in beside the size in a trailing slot every row has, filled or not, so the titles share one ragged edge. The figures hold their width when the sidebar narrows and the title gives way instead. The safe-only filter, the one control row, takes the same shape — icon, title, and its checkbox in the trailing slot where the figures sit — rather than hanging at the leading edge. The row-leading icons are larger (15pt in the sidebar, 13pt in the list), and the selected row is a light pill inset from the row's edges that darkens against the light sidebar and lightens against the dark one, with the row's own colors left alone; the 15% accent tint it replaces read as a hover state. The four module-entry rows were four copies of one layout; they are now calls to the single row builder

### Fixed

- The toolbar's sort menu names the sort in force instead of a fixed "Sort". The label was static, so after picking "earliest modified" the row still read "Sort" and the only trace of the choice was the checkmark inside the menu — the one place the user isn't looking. `sortComparator` is written by the table's header clicks as well as by the menu, so the live state is a comparator rather than a preset; `ItemSort` gained the reverse lookup (every comparator a header click can produce is one of the six presets), and the row now shows that preset's title, falling back to the generic label for a comparator no preset covers

## [1.0.6] - 2026-10-22

### Fixed

- Launch at login no longer dies silently after the agent binary is replaced. A login item registration caches a launch constraint computed from the agent binary at registration time — a code-directory hash for an ad-hoc-signed build, an identifier + team pair for a Developer-ID-signed one. Replacing the binary (a rebuild, an update, a reinstall) left that constraint pointing at a hash that no longer exists, so the kernel killed the agent at every login with a "Launch Constraint Violation", launchd removed the service on the spot, and the menu bar icon never appeared — the entry it left behind stopped resolving and a spawn retry failed every ten seconds, forever. The app now rebuilds the registration (unregister + register) at every main app launch when it is missing or was built from a different agent binary, tracked by the binary's cdhash, since a rebuild of the same commit changes the hash while leaving the version untouched. A registration still awaiting the user's approval in System Settings is left alone rather than churned on every launch
- The launch-at-login choice is persisted in shared settings instead of being read from the system registration, so a registration the system gave up on no longer silently flips the settings toggle off — the choice is lost exactly when it needs rebuilding. The system state remains the fallback for settings files written before the choice was stored (an upgrade)
- Turning launch at login off no longer kills the tray. Unregistering a login item makes launchd kill the process it spawned for it — the very menu bar icon the user was looking at — even though the setting only ever decided whether the agent starts at login. The agent is now brought back through LaunchServices after unregistering, whose instances the login item has no hold on, so the tray survives the toggle and only the login-time start is affected

### Changed

- The empty-state prompt is one composition instead of six hand-written variants: the welcome page, the general module's empty state and the disk analysis page's placeholders (unscanned, unreadable, protected) had drifted into six sets of metrics. `HeroPromptView` now owns the composition — badge, copy, optional hint, action with accessory, footer — at two scales, and callers only choose their subject

## [1.0.5] - 2026-10-22

### Added

- Disk space analysis: a new tool page (sidebar "Tools" section, below the cleanup entries) answering "where did the space go". The page opens on a start screen — a whole-disk traversal is minutes of IO, so it waits for the user's button instead of scanning on arrival — and once started, a scanning screen shows the folder being measured and a stop button while it runs, with the results appearing only after the scan has landed, so no number on screen is still moving. The left column lists the current directory's children with their recursive sizes and item counts, biggest first; the right column shows the selected folder's breakdown as a squarified treemap, with a toggle between the treemap and a plain list. Navigation is breadcrumb-based with back/forward history, and a toolbar shortcut jumps straight to the home folder — the fastest path to `~/Library/Containers`, where most reclaimable container junk lives. The scan retains six levels of the tree (measured on a real ~500 GB volume: six levels keep the footprint at tens of megabytes, where eight would hold over a million nodes); drilling past that scans the folder the same way — scanning screen first, results after — so `Users › … › Library › Containers › <container> › Data` stays reachable at any depth. The hardware page's "Analyze Disk Space" now opens this tool instead of running a cleanup scan
- The analysis page is honest about what it could not measure: a folder the process may not read (a denied permission prompt, or a locked directory) is reported as unreadable instead of claiming "0 B", and `~/Documents` / `~/Desktop` / `~/Downloads` are listed as "not scanned" rather than silently skipped — scanning one is an explicit action, so no access dialog interrupts a scan, and a link to the Full Disk Access pane is offered for a complete scan. Mount points and symlinks are left out entirely: their bytes are either another volume's or already counted through the firmlinks, and listing them would show a near-empty row for half the disk

### Changed

- The disk analysis scanning screen now answers "how much longer". It always shows the exact elapsed time, and the ring fills to a real percentage with a remaining-time estimate extrapolated from the measured rate. A filesystem walk's total is unknowable up front, so the first scan of a tree counts it concurrently: a readdir-only traversal — it never reads a file's inode, which is where the measurement spends its time — walks the root's subtrees on a few workers and lands about two fifths of the way into the measurement, at which point the ring switches from sweeping to filling. Measured on a real 65 k-directory tree, that count costs about a quarter of the measurement and slows it by roughly 13%, and it is remembered per tree, so every later scan divides by the remembered count directly instead of counting again. The estimate is keyed to the skip set, so approving `~/Documents` mid-session (which adds its whole subtree to the traversal) drops the stale denominator instead of stranding the ring at 100%, and small trees that never reach the sample floor simply show the elapsed time

- The disk analysis measurement now survives leaving the page. Switching to another sidebar row used to cancel it — and since a whole-disk scan drops the tree when it starts, the tool came back to its start screen with nothing to show, as if it had forgotten what it was doing. The scan belongs to the session rather than to the page being visible, so it keeps running while the user browses elsewhere and is there when they return; the sidebar's tool row shows a spinner meanwhile, so a background measurement is not invisible, and coming back attaches to the running scan instead of starting a second one. The page's stop button, the toolbar's rescan/stop and starting a different scan remain the only ways to end it

- Disk space analysis walks a tree about 40% faster, and neither of the two costs was the syscall itself. Every directory's progress tick went through an actor — 150 k directories meant 150 k suspension/resume pairs for what is two integers — and `FileSystem.entries` built a `URL` for every entry it returned, including the deep files the measurement only sums, whose path was then rebuilt from that URL as a string. Progress now counts under an unfair lock and entry paths are computed on demand: on `/System/Library` (150,592 directories, 32.8 GB) a scan takes 2.65 s instead of 4.6 s, measured back to back on the same cache, with identical output (32,827,998,208 bytes, same directory count). The readdir counting pass got the same treatment (3.4 s → 2.9 s), and there more workers was tried and does nothing — 6, 10 and 14 all land within 3%

- The disk analysis measurement runs on a fixed pool of workers over one shared queue, the design the counting pass already used, instead of spawning a task per directory. A task per directory is not bounded by the concurrency limit: a parent task stays alive waiting for its children however deep the tree runs, so the semaphore that capped concurrent enumerations capped nothing about how many tasks exist at once. On a real startup disk (1.7 M directories, 252 GB) that peaked at 871 k live tasks and 2.7 GB resident — measured, by counting them — and took 110 s; the same disk now peaks at 483 MB and takes 37 s, with the tree itself retained exactly as before (219,866 nodes). Output is unchanged: `/System/Library` still measures 32,827,998,208 bytes in 2.7 s. A deep, leaf-poor tree is the shape that grows a task-per-directory population fastest, and it is now the regression test's fixture

- Disk space analysis measures a directory with a single `getattrlistbulk` call (name, node type, allocated size and mount status in one syscall) instead of Foundation's `contentsOfDirectory` plus a `resourceValues` round trip per entry, and the separate readability probe, child-count pass and traversal first level are merged into one. Mount points are recognized by the kernel's own per-entry flag rather than diffing every path against the mount table, which is both cheaper and immune to firmlink spelling differences. Measured against a Foundation-based traversal on real trees, the sizes are identical while a 112 k-file cache directory measures in 0.45 s instead of 5.3 s and a fresh full-disk scan of a 1.7 M-directory startup disk (252 GB) completes in 37 s

- The treemap no longer turns a folder's small children into a field of unlabelled fragments. Area stays proportional for every child big enough to carry a name, and the rest — everything under about 57×57pt — is folded into a single "其余 N 项" tile occupying exactly the area those children add up to, which opens a list of all of them (still enterable, still revealable in Finder). A 51-child `Applications` list at a 660×500 card splits into 21 labelled tiles plus one aggregate block, in place of the corner of unlabelled fragments the same children used to produce, and the aggregate's size is the sum of what it holds rather than a rounded figure. Labels are now measured against the space a tile has rather than against a fixed threshold, so a name is drawn whole, truncated once, or not at all instead of wrapping mid-word ("元宝.ap" with a "p" underneath); a large tile carries its percentage of the folder beside its size; hovering a tile too small to read floats its name, size and percentage beside it; and the child-count limit that used to swap the whole map for a plain list is gone, so a `Frameworks` folder or a `node_modules` now shows its head plus one aggregate tile instead of nothing at all

### Fixed

- "Show in Finder" no longer starts an application. LaunchServices opens a resource with whatever application claims that kind of resource, so revealing an application bundle — every row and tile under `/Applications` — launched the app instead of showing it, and a preference pane opened System Settings; both claims were verified against LaunchServices before the fix, which reports the bundle itself for an `.app` and System Settings for a `.prefPane`. A folder is now opened directly only when Finder would open it, and anything else is revealed through its enclosing folder — the window the user asked for, without an app starting behind it. The junk list's reveal had the same shape and is fixed with it

## [1.0.4] - 2026-10-20

### Fixed

- Auto-update no longer leaves the menu bar on the old version: the tray agent is a separate process embedded in the app bundle, and Sparkle only relaunches the main app, so a resident agent kept running the previous build's code until the next login. The main app now records its bundle version at every launch and restarts the agent when the bundle was replaced since the previous launch — a Sparkle update, a reinstall over an older copy, or a downgrade
- Auto-update no longer requires checking by hand: Sparkle's scheduled check only runs when a day has passed since the last one, so launches inside that window checked nothing and a newly published version went unnoticed. A background check now runs at every launch, and a found update is offered in the standard update alert instead of being downloaded and installed silently on quit — the auto-download switch still offers that hands-off mode for anyone who wants it

## [1.0.3] - 2026-10-20

A second cleanup feature aimed at everyday Mac users, plus a brand pass across the whole app.

### Added

- General cleanup module: a dedicated page (new sidebar row, directly under "All Items") with one big "cleanable files" number, rule rows grouped into system junk and browsing junk, each row showing its size and safety level (very clean / recommended / caution). Rows arrive pre-checked up to "recommended" — caution rows (Trash, Downloads installers, iOS backups) stay unchecked until the user opts in — and cleaning still goes through the confirmation sheet
- New coverage under the general module: browser caches (Chrome family, Chromium, Edge, Brave, Arc, Opera, Firefox, QQ Browser), useless language files inside app bundles (`LanguageFileScanner` — only ever removes whole `.lproj` directories to keep code signatures valid, whitelisting Chinese in any variant, English and Base), and installers and archives in `~/Downloads` (`DownloadsScanner`)
- App caches can now be swept without uninstalling: the residue scan splits an app's leftovers into regenerable junk (caches, HTTP storages, WebKit data) that belongs to the general module, while data (preferences, Application Support, containers, cookies) stays with the app in the uninstall flow, where deleting it is the user's explicit intent
- The general cleanup's row selection can be remembered: when a curation differs from what the next scan would pre-check, the confirmation sheet asks whether to keep it (defaulted on), and later scans pre-check exactly those rows
- Menu bar memory ranking: a quit button on each running app's row, with the warning drawn by the panel the moment the pointer reaches the controls
- Settings: a menu bar logo switch
- Brand language across the app: the warm palette, the green call-to-action button with its press-scale response, the shared hero prompt, the gradient scan ring with its sweep arc, and the draw-in success mark — the welcome page and the general module's empty state now share one front-door composition
- `Scripts/build-all.sh`: one-command release pipeline (tag, build, sign, notarize, DMG, appcast, GitHub release)

### Changed

- The two cleanup features are now fully disjoint: the catch-all rules that made browser and IDE caches count twice (`system.user-caches`, `system.container-caches`) are gone, redundant sibling rules (`system.diagnostic`, `sim.logs`, `ide.vscode-cacheddata`) removed, and discovery deduplicates by path so an app's log directory is listed once
- General cleanup layout: the clean button moved into the page header beside the scan button (the header sits outside the scroll area so both stay reachable), the bottom-of-page button is gone, and the scan progress title is scoped per cleanup mode — the junk page no longer claims it is scanning caches
- Rule rows adopt a right-hand layout: the total and the safety level share one baseline ("434.6 MB, very clean"), groups get their own symbols, and pill badges are replaced by tinted level text
- Menu bar panel values are drawn smaller (16pt reclaimable size, 17pt CPU / memory / temperature) so the panel reads more compactly
- Animations are one-shot or scan-bound — ambient loops cost real CPU in a hidden-title-bar window — and all honor Reduce Motion
- Documentation and build scripts moved to English; the Chinese README was dropped in favour of the in-app language switch

## [1.0.2] - 2026-10-19

### Changed

- About section: the website link now opens the official site (`https://www.mingcui.cn/mackit/`), and a new GitHub repository link (`https://github.com/virskor/mackit`) was added next to it — both localized in Simplified Chinese, English and Traditional Chinese

### Added

- `AGENTS.md`: contributor guidance covering the build/test workflow, code conventions and the English-first rule for development artifacts
- `docs/release-notes/`: per-release notes, alongside the maintainer-facing release procedure in `docs/RELEASE.md`

## [1.0.1] - 2026-10-19

Release-pipeline verification build — the application itself is unchanged from 1.0.0.

### Changed

- Update feed moved to GitHub Releases (`https://github.com/virskor/mackit/releases/latest/download/appcast.xml`), so the public repository can serve the appcast anonymously
- The update archive and `appcast.xml` now ship with every Release, letting 1.0.0 users upgrade in-app
- Developer ID signing, notarization and stapling verified end to end; the downloaded app opens with no Gatekeeper warning
- `docs/RELEASE.md`: maintainer-facing notes on signing, notarization, DMG packaging and Sparkle update hosting

## [1.0.0] - 2026-10-19

First release. Mackit is a macOS developer cache cleaner: scan every regenerable cache your toolchain leaves behind, pick items one by one with clear risk labels, and take your disk space back.

### Added

**Scanning**

- 60+ path rules covering Go, Node/Yarn/pnpm/Bun, Dart/Flutter, Rust, Python (pip/uv/Poetry/pre-commit), CocoaPods/Carthage, Gradle/Android Studio, Xcode, simulators, JetBrains, VS Code/Cursor, Homebrew, `~/Library/Caches`, logs, crash reports, iOS backups and the Trash
- 12 command-line clean rules (`go clean -cache`, `npm cache clean`, `brew cleanup`, `dart pub cache clean`, …), grouped under their tool's category alongside the corresponding path rules
- Concurrent scanning with streaming results — sizes appear in the list while the scan is still running
- Build-artifact scan of custom project directories: `node_modules`, `build`, `Pods`, `.dart_tool`, `DerivedData`, `target`, `.venv`, `__pycache__` and other rebuildable folders

**Cleaning**

- Nothing is checked by default; pick item by item, or select all "Safe" items in one move (`⌘⌥S`)
- Three risk levels per item: `Safe` (pure cache, recreated by the tool), `Careful` (needs re-download or rebuild), `Caution` (Trash, iOS backups, etc. — extra confirmation required)
- Move to Trash (reversible) or delete permanently, per the "Clean method" setting
- Clean confirmation panel listing details and risk notes, including a per-app count and size of associated files still unchecked
- App uninstall: scans `/Applications` and `~/Applications` with their leftovers in `~/Library` (app support, caches, containers, preferences, ByHost, window state, HTTP storage, WebKit, cookies, app scripts, login items, logs, crash reports); right-click shortcuts for "Uninstall with leftover files…" and "Clean leftover files only…"; running apps are refused

**Menu bar and monitoring**

- Tray agent (`MackitAgent.app`, LSUIElement): resident menu bar icon with a panel showing reclaimable space, CPU / memory / temperature, per-app memory ranking with one-tap "free memory", free disk space and a CPU graph
- Desktop stats overlay: optional always-on-top bar with CPU / memory / temperature, readable on any wallpaper, draggable with position memory
- Hardware page: model, disks, battery and other static information
- Login item registration (`SMAppService.loginItem`) with agent self-healing (relaunch on crash, single-instance arbitration)

**Interface**

- Native SwiftUI sidebar + table + toolbar, context menus, keyboard shortcuts (`⌘R`, `⌘⌫`, `⌘⌥S`, `⌘,`), search and click-to-sort column headers
- Localized: Simplified Chinese / English / Traditional Chinese, follows the system language by default
- Toast notifications for tray-triggered actions

**Under the hood**

- Two-process architecture from one binary: main app (`cn.mingcui.mackit`) and tray agent (`cn.mingcui.mackit.agent`) switching roles by bundle ID, cooperating over distributed notifications plus a shared settings plist (cold-start command persistence, state broadcast, change-driven settings refresh)
- Unified `os.Logger` logging under each process's own subsystem, kept in release builds
- Sparkle 2 in-app auto-update (appcast + EdDSA signatures + code-signing verification)
- Safety rails: built-in protected-path list; system directories and the keychain are always refused
- Universal binary (arm64 + x86_64), macOS 14+ (no APIs above 14.0; the one macOS 15 symbol is weak-linked with a runtime fallback)
- 22 test files covering the scan engine, clean engine, rule catalog, app uninstall, shared storage, sort comparators, localization key integrity, the update controller and more

### Security

- Private keys, certificates and credentials never enter the repo (`secrets/`, `*.p8` / `*.pem` / `*.key` blocked by `.gitignore`); a pre-commit hook scans the staging area to intercept private keys

[1.0.10]: https://github.com/virskor/mackit/releases/tag/v1.0.10
[1.0.9]: https://github.com/virskor/mackit/releases/tag/v1.0.9
[1.0.8]: https://github.com/virskor/mackit/releases/tag/v1.0.8
[1.0.7]: https://github.com/virskor/mackit/releases/tag/v1.0.7
[1.0.6]: https://github.com/virskor/mackit/releases/tag/v1.0.6
[1.0.5]: https://github.com/virskor/mackit/releases/tag/v1.0.5
[1.0.4]: https://github.com/virskor/mackit/releases/tag/v1.0.4
[1.0.3]: https://github.com/virskor/mackit/releases/tag/v1.0.3
[1.0.2]: https://github.com/virskor/mackit/releases/tag/v1.0.2
[1.0.1]: https://github.com/virskor/mackit/releases/tag/v1.0.1
[1.0.0]: https://github.com/virskor/mackit/releases/tag/v1.0.0
