import SwiftUI

/// App flow: LoginView → BridgeView → SecretRoomView (via the Bridge).
struct ContentView: View {
    @StateObject private var session = AuthSession()
    @AppStorage("flyInEnabled") private var flyInEnabled = true
    @State private var flyInFinished = false

    var body: some View {
        Group {
            if session.isSignedIn && flyInEnabled && !flyInFinished {
                FlyInView(finished: $flyInFinished)
            } else if session.isSignedIn {
                BridgeView()
            } else {
                LoginView()
            }
        }
        .environmentObject(session)
        .preferredColorScheme(.dark)
    }
}
