# course_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

### api
api = "rc_live_ddca7194c8484b3ea619a2706bd5f026"

curl "https://api.restcountries.com/countries/v5?q=canada&pretty=1" \
-H "Authorization: Bearer rc_live_ddca7194c8484b3ea619a2706bd5f026"


##Progress

# Project Checklist

## Team and process

-   [ ] **R1 --- Team ownership:** Create `TEAM.md` with the four
    required sections. Assign owners to every folder under `lib/` and
    `test/`. Both team members must own at least one feature.
-   [ ] **R2 --- Pull request workflow:** Every change to `main` must go
    through a pull request reviewed by the other person. The PR list
    must represent the project history.
-   [ ] **R3 --- Commit contributions:** `git shortlog -sn` must show
    neither contributor below 35%. Commit messages must describe the
    change (for example, `add offline cache for trips`), not use vague
    messages such as `fix`, `wip`, or `final`.
-   [ ] **R4 --- Changelog and releases:** Create `CHANGELOG.md` with at
    least two entries matching two GitHub Releases (see R44).

## Data layer --- `core/api`

-   [ ] **R5 --- ApiClient:** Implement one
    `ApiClient(http.Client, {host, SecureStore})`. Use `Uri.https`
    everywhere and a 10-second timeout in `_send`. Map `SocketException`
    and `TimeoutException` to `NoConnectionException`. Implement
    `_check` for 401, 404, other 4xx, and 5xx responses. In `_decode`,
    map `FormatException` to `BadResponseException`.
-   [ ] **R6 --- Sealed API exceptions:** Create a sealed `ApiException`
    class with at least five subclasses. Screens must switch over it
    exhaustively, with no `default`. There must be no `catch (e) {}`
    anywhere in `lib/`.
-   [ ] **R7 --- Repositories and fakes:** Create one repository per
    resource behind an abstract interface class. Provide an `Http…` and
    a `Fake…` implementation for each. Fakes must be deterministic and
    able to fail on demand.
-   [ ] **R8 --- CRUD backend:** The collection repository must
    implement `getAll`, `getById`, `create`, `update`, and `delete`
    against a CRUD backend (mock service, local Mockoon, or
    json-server). Use the correct HTTP methods, `Content-Type`, and
    status expectations: 201 for create and 204 or 200 for delete. Name
    the backend and its base URL in `TEAM.md`.
-   [ ] **R9 --- Authorization:** `ApiClient` must add the
    `Authorization: Bearer` header using secure storage. Repositories
    and screens must never access the token.
-   [ ] **R10 --- Layer boundaries:** `grep -rl "package:http" lib/`
    must list only `core/api/*` and `*_repository.dart`. Commit
    `tool/check_layers.sh`; it must print nothing.
-   [ ] **R11 --- Debug logging:** In debug mode, every request must log
    its method, path, status, and duration using `log(name: 'api')`.
    Nothing must be logged in release mode, and the token must never be
    logged.
-   [ ] **R12 --- Request cancellation / ignoring:** Correctly cancel or
    ignore at least one request when its screen is left mid-flight.
    Popping the screen during loading must leave the console clean.

## Models

-   [ ] **R13 --- Immutable models:** Every model must be immutable
    (`final`, `const`, `copyWith`) and provide `fromJson` / `toJson`
    methods that round-trip. The catalogue model must contain a nested
    object parsed using that object's own `fromJson`.
-   [ ] **R14 --- JSON types:** Read numbers as `num` and convert them.
    Represent nullable JSON values as `T?` in Dart. Parse dates with
    `DateTime.parse`. Do not use `!` in any `fromJson`.
-   [ ] **R15 --- Invalid model data:** A cast failure inside `fromJson`
    must become `BadResponseException` in the repository. Its message
    must identify the resource and field.
-   [ ] **R16 --- Derived model value:** Put at least one derived value
    in a model as a getter or sealed state (for example, progress, days
    left, or status). Do not calculate it in `build`.

## State

-   [ ] **R17 --- Feature state:** Use one `ChangeNotifier` per feature
    to own loading, error, and items (or a sealed `Loaded` / `Failed`
    state). Inject its repository through the constructor. It must
    contain no `BuildContext`, `mounted`, `SnackBar`, or `Navigator`.
-   [ ] **R18 --- Provider access:** Use `watch` only in `build`, `read`
    only in callbacks, and `select` in at least one small widget (such
    as a badge or counter). Add a comment explaining why `select` is
    used.
-   [ ] **R19 --- Composition root and fake mode:** Keep the composition
    root in `main.dart`; no other file may name an `Http…` class.
    Running with `--dart-define=USE_FAKES=true` must launch the whole
    app without network access.
-   [ ] **R20 --- Persistent settings:** Store settings (dark mode and
    default filter) in a `ChangeNotifier` backed by
    `shared_preferences`. Read settings before `runApp` so the app does
    not briefly show the wrong theme.

## Screens

-   [ ] **R21 --- Shared list states:** Both lists must show all four
    states---loading, error with Retry, empty with a sentence and an
    action, and data---using one shared set of view widgets.
-   [ ] **R22 --- Catalogue search and refresh:** Search or filter the
    catalogue through the API's own query rather than fetching
    everything. Debounce typing or submit on Done. Use
    `RefreshIndicator` to reload.
-   [ ] **R23 --- Collection CRUD UI:** Support create, edit, and delete
    from the UI. Confirm deletion with `showDialog<bool>`. The list must
    reflect the server's response, not a local guess.
-   [ ] **R24 --- Item form:** Use `Form` with validators beside the
    fields. Keep controllers in `State` and dispose them. Include a
    `DropdownButtonFormField`, a read-only date field with
    `showDatePicker`, and `autovalidateMode.onUserInteraction`. Handle
    the keyboard with scrolling, next / done actions, and
    `onTapOutside`.
-   [ ] **R25 --- Form navigation:** Use `PopScope`. A dirty form must
    ask for confirmation; a clean form must not. Save must never trigger
    the confirmation. Return the saved item through `pop`; the caller
    must check for `null` and `mounted`.
-   [ ] **R26 --- Request buttons:** Disable every button that starts a
    request while that request is in flight and show a small progress
    indicator. A double tap must send only one request (prove this with
    DevTools).
-   [ ] **R27 --- Responsive catalogue and links:** Display the
    catalogue as a grid at widths of 600 px or more using
    `LayoutBuilder`. The detail screen must open an `https:` link and,
    when available, a `mailto:` or `tel:` link using `launchUrl`,
    checking its returned `bool`.
-   [ ] **R28 --- Navigation conventions:** Do not use `BackButton` or
    `leading:`. Define route names as constants. The first screen must
    depend on the stored token (login or catalogue).

## Storage and device

-   [ ] **R29 --- Secure token storage:** Store the token only in
    `flutter_secure_storage`. Signing out must delete it. After
    restarting, the app must open in the signed-in state when a token
    exists.
-   [ ] **R30 --- Offline catalogue cache:** Cache the last successful
    catalogue list in `getApplicationDocumentsDirectory()`. On
    `NoConnectionException`, return the cached list with a flag. Show a
    banner only when cached data is being displayed. If no cache exists,
    show an honest offline state.
-   [ ] **R31 --- Profile photo permissions:** Put `image_picker` behind
    `permission_handler`. Request permission when the user taps. Handle
    every permission status. For `permanentlyDenied`, show your dialog
    and call `openAppSettings()`. Declare permissions in the Android
    manifest and iOS `Info.plist`. Handle Cancel as `null`.
-   [ ] **R32 --- Persistent photo and settings:** The photo path and
    settings must survive app termination and restart. Do not store
    anything user-visible in `getTemporaryDirectory()`.
-   [ ] **R33 --- Package documentation:** Add a one-sentence verdict
    for every package in `pubspec.yaml` to `docs/packages.md`, covering
    publisher, release date, platforms, strengths, and dependencies.
    Commit `pubspec.lock`.

## Architecture and tests

-   [ ] **R34 --- Project structure:** Use only `lib/core/` and
    `lib/features/<name>/` under `lib/`. Mirror `lib/` under `test/`.
    Keep one class per file, no `build()` method over 60 lines, and no
    `utils.dart`.
-   [ ] **R35 --- Automated tests:** Have at least ten green tests that
    run offline in under ten seconds. Include:
    -   [ ] Valid JSON and wrong-type `fromJson` tests for every model.
    -   [ ] Two rules per `ChangeNotifier` (data and `NoConnection`).
    -   [ ] `MockClient` mappings for 404, 500, and `SocketException`.
    -   [ ] One `testWidgets` test per list for the error state and
        Retry.
-   [ ] **R36 --- Defence-rule coverage:** Add a test for every rule you
    plan to mention at the defence. For example, if you claim an item
    cannot be added twice, include a test that fails if duplicates
    become possible.
-   [ ] **R37 --- Static analysis and formatting:** `flutter analyze`
    must report 0 issues with `flutter_lints`, `unawaited_futures`, and
    `avoid_print`. `dart format .` must produce no diff. Include both
    outputs in `README.md`.
-   [ ] **R38 --- Logging and crash trace:** Do not use `print()`. Use
    `log()` from `dart:developer` or `debugPrint`. Add an annotated
    planted-crash stack trace to `docs/trace.md`, including the message,
    first frame in your own code with column, and path.

## Release

-   [ ] **R39 --- Android versioning:** Set a reverse-domain
    `applicationId` belonging to the team. Set `minSdk`, `versionCode`,
    and `versionName` using `flutter.*`. Bump the version in
    `pubspec.yaml` at least once (for example, `1.0.1+2` or later).
-   [ ] **R40 --- Release signing:** Generate your own keystore. Ensure
    `key.properties` and `*.jks` are gitignored and have never appeared
    in Git history. Sign the release with this keystore and include
    `keytool -printcert` output in `docs/`.
-   [ ] **R41 --- Environment configuration:** Make `lib/core/env.dart`
    the only file using `fromEnvironment`. Add `env/prod.json`. The
    About screen must show version, mode, `Env.name`, and `Env.host`.
    Any developer host switch must be available only behind
    `kDebugMode`.
-   [ ] **R42 --- App identity and permissions:** Add your own adaptive
    app icon, Android 12 splash screen, and app name. Include `INTERNET`
    in the main manifest. Declare only permissions you use, with the
    required iOS usage strings.
-   [ ] **R43 --- Release APK:** Build the release APK using
    `--release --split-per-abi --obfuscate --split-debug-info`. Archive
    symbols by version. Before the defence, install the APK from the
    generated file on a real phone and test it over mobile data.
-   [ ] **R44 --- GitHub releases:** Publish two GitHub Releases
    (`v1.0.0`, then `v1.0.1` or later), each with the arm64 APK
    attached. Add the fourteen-box pre-release checklist to `README.md`;
    tick every box and include its proof.
-   [ ] **R45 --- README:** Include what the app is, two screenshots,
    run commands (including `USE_FAKES`), architecture in five lines,
    test count, team table, and a **Decisions** section containing 8--12
    sentences with the owner's name after each sentence.

