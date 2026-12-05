import SwiftUI

/// App flow: LoginView → BridgeView → SecretRoomView (via the Bridge).
struct ContentView: View {
    @StateObject private var session = AuthSession()

    var body: some View {
        Group {
            if !session.ofAge {
                AgeGateView { session.ofAge = true }
            } else if !session.isSignedIn {
                LoginView()
            } else if session.memoryAnswer == nil {
                MemoryBoxTeaser { session.memoryAnswer = $0 }
            } else if let memoryAnswer = session.memoryAnswer, !session.showBridge {
                BasicNavView(memoryAnswer: memoryAnswer) {
                    session.showBridge = true
                }
            } else {
                BridgeView()
            }
        }
        .environmentObject(session)
        .preferredColorScheme(.dark)
    }
}
