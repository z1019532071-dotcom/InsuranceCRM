import SwiftUI

@main
struct InsuranceCRMApp: App {
    @StateObject private var store = CRMStore()
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
        }
    }
}
