# Task 1 — Create and configure a native project (Track A — iOS)

## 1. Creating the project

Created in Xcode 27.2 with **File > New > Project > App**:

| Option                  | Value           |
|-------------------------|-----------------|
| Product Name            | `aitu_native`   |
| Organization Identifier | `nassipkaliv`   |
| Interface               | SwiftUI         |
| Language                | Swift           |
| Storage                 | SwiftData       |
| Testing System          | Swift Testing   |

## 2. Recorded values

| What | Value | Where to find it in Xcode |
|------|-------|---------------------------|
| App target | `aitu_native` | Project navigator → blue `aitu_native` project icon → **TARGETS** |
| Test targets | `aitu_nativeTests`, `aitu_nativeUITests` | same list, under **TARGETS** |
| Bundle identifier | `nassipkaliv.aitu-native` | Target `aitu_native` → **Signing & Capabilities** → *Bundle Identifier* (also **Build Settings** → `PRODUCT_BUNDLE_IDENTIFIER`) |
| Active scheme | `aitu_native` | Scheme menu in the toolbar, left of the run destination (also **Product > Scheme**) |
| Build configurations | `Debug`, `Release` | Project → **Info** → *Configurations* |
| Minimum deployment | iOS 27.2 | Target → **General** → *Minimum Deployments* |
| Device family | iPhone, iPad (plus Mac and Apple Vision) | Target → **General** → *Supported Destinations* |
| Version / Build | `1.0` / `1` | Target → **General** → *Identity* |

The bundle identifier is *Organization Identifier + "." + Product Name*.
Xcode replaced the underscore in `aitu_native` with a hyphen (`aitu-native`),
because a bundle identifier may contain only letters, digits, hyphens and periods.

All values were checked from the command line:

```bash
xcodebuild -list -project aitu_native.xcodeproj
xcodebuild -showBuildSettings -project aitu_native.xcodeproj -target aitu_native | grep PRODUCT_BUNDLE_IDENTIFIER
```

## 3. App entry point — `aitu_native/aitu_nativeApp.swift`

```swift
@main
struct aitu_nativeApp: App {
    var sharedModelContainer: ModelContainer = { ... }()

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(sharedModelContainer)
    }
}
```

Its role:

- `@main` marks this type as the program's starting point. There is no
  `main.swift` and no `AppDelegate`; when iOS launches the app, the system
  creates `aitu_nativeApp` and runs it.
- `App` is the SwiftUI protocol for the app as a whole. Its `body` returns
  **scenes**, not views.
- `WindowGroup` is the scene that gives the app its window(s). What is inside
  it, `ContentView()`, becomes the root (first) view on screen.
- `sharedModelContainer` creates the SwiftData database for the `Item` model.
  `.modelContainer(...)` passes it down to every view in the window, so the
  views can read and save data.

## 4. Initial SwiftUI view — `aitu_native/ContentView.swift`

```swift
struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]

    var body: some View { ... }
}
```

Its role:

- It is the first screen the user sees, because `WindowGroup` in the App
  struct creates it.
- `View` is the SwiftUI protocol for a piece of UI; `body` describes what is
  drawn. SwiftUI redraws `body` whenever the data it depends on changes.
- `@Query` loads all saved `Item` objects from SwiftData and keeps the list
  up to date.
- `@Environment(\.modelContext)` is the handle used to insert and delete
  items (the "+" button calls `addItem()`, swipe-to-delete calls
  `deleteItems`).
- On iOS the content is wrapped in a `NavigationStack` (via the private
  `NavigationViewWrapper`), so tapping a row pushes a detail screen.
- `#Preview` at the bottom shows the view in the Xcode canvas, using an
  in-memory database so the preview does not touch real data.

## 5. Launch flow

```
iOS launches the app
  → @main aitu_nativeApp            (entry point, App)
    → WindowGroup                   (scene / window)
      → ContentView()               (initial view)
         + .modelContainer           (SwiftData available to all views)
```

## 6. Check

The project builds without errors for iOS:

```bash
xcodebuild -project aitu_native.xcodeproj -scheme aitu_native \
  -destination 'generic/platform=iOS Simulator' build
# ** BUILD SUCCEEDED **
```

## 7. Evidence (screenshots)

**Project structure.** The project navigator shows the `aitu_native` project, the app folder
(`aitu_nativeApp`, `ContentView`, `Item`, `Assets`) and the two test folders.

![Project navigator](screenshots/task1/1-project-navigator.png)

**App target.** In the project file, the target is named `aitu_native`. It has product type
`application` and builds `aitu_native.app`. The target uses iOS deployment target 27.2.

![App target](screenshots/task1/2-app-target.png)

**Bundle identifier.** `PRODUCT_BUNDLE_IDENTIFIER = nassipkaliv.aitu-native`, version `1.0`.

![Bundle identifier](screenshots/task1/3-bundle-identifier.png)

**Entry point.** `aitu_nativeApp.swift` contains the `@main` App struct. Its `WindowGroup`
creates `ContentView()`.

![Entry point](screenshots/task1/4-entry-point.png)

**Active scheme and initial view.** The toolbar shows the active scheme `aitu_native`
(next to the run destination). The editor shows `ContentView.swift`, the first screen.

![Scheme and ContentView](screenshots/task1/5-scheme-and-content-view.png)

**Running on the iPhone Simulator.** The app is running on the iPhone 17 simulator (iOS 27.2).

![Simulator](screenshots/task1/6-simulator.png)
