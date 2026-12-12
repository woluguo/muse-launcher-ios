import SwiftUI

@main
struct MuseLauncherApp: App {
    @StateObject private var accountStore: AccountStore
    @StateObject private var webViewStore: WebViewStore

    init() {
        // SwiftUI creates the App on the main thread. Both stores are
        // @MainActor-isolated. `MainActor.assumeIsolated` is iOS 17+, so
        // on iOS 16 we construct the stores directly (the App init is
        // guaranteed to run on the main thread).
        if #available(iOS 17.0, *) {
            let stores = MainActor.assumeIsolated {
                (AccountStore(), WebViewStore())
            }
            _accountStore = StateObject(wrappedValue: stores.0)
            _webViewStore = StateObject(wrappedValue: stores.1)
        } else {
            _accountStore = StateObject(wrappedValue: AccountStore())
            _webViewStore = StateObject(wrappedValue: WebViewStore())
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView(accountStore: accountStore, webViewStore: webViewStore)
        }
    }
}
