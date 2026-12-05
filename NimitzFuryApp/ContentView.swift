import SwiftUI

/// App flow: LoginView → BridgeView → SecretRoomView (via the Bridge).
struct ContentView: View {
    @StateObject private var session = AuthSession()
    @State private var ofAge = false
    @State private var memoryAnswer: Bool?

    var body: some View {
        Group {
            if !ofAge {
                AgeGateView { ofAge = true }
            } else if !session.isSignedIn {
                LoginView()
            } else if memoryAnswer == nil {
                MemoryBoxTeaser { memoryAnswer = $0 }
            } else if let memoryAnswer, !session.showBridge {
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
