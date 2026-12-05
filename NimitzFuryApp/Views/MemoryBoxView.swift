import SwiftUI

/// Slow Memory Box teaser. Nothing stored is shown until the person says yes.
struct MemoryBoxTeaser: View {
    var onChoose: (Bool) -> Void
    @State private var revealed = false

    var body: some View {
        ZStack {
            FuryTheme.black.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 22) {
                ZStack {
                    ForEach(0..<3, id: \.self) { index in
                        Circle()
                            .stroke(FuryTheme.gold.opacity(0.7), lineWidth: 1)
                            .frame(width: CGFloat(70 + index * 50), height: CGFloat(70 + index * 50))
                            .scaleEffect(revealed ? 1 : 0.2)
                            .opacity(revealed ? 1 : 0)
                            .animation(.easeOut(duration: 2.4).delay(Double(index) * 0.8), value: revealed)
                    }
                }
                .frame(height: 190)
                .accessibilityHidden(true)

                Text("Memory Box")
                    .font(.system(size: 32, weight: .bold, design: .serif))
                    .foregroundColor(FuryTheme.gold)
                Text("The rings open slowly. Nothing inside them is a memory yet. This is not medical care.")
                    .font(.body)
                    .foregroundColor(FuryTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 28)

                Text("VIP members, I am J. Robert Manuel, captain of USS-NIMITZ-FURY. This is a written introduction, not a recording. Welcome aboard. The Memory Box stays quiet until you choose a memory.")
                    .font(.callout)
                    .italic()
                    .foregroundColor(FuryTheme.textPrimary)
                    .padding(.horizontal, 28)

                Text("Would a concentric, three-dimensional space help you revisit memories you chose to collect? Nothing is shown until you say yes.")
                    .font(.body)
                    .foregroundColor(FuryTheme.textPrimary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 28)

                    Button("Yes, show the rings") { onChoose(true) }
                        .buttonStyle(GoldButtonStyle())
                    Button("Not now") { onChoose(false) }
                        .foregroundColor(FuryTheme.gold)
                        .padding(.bottom, 28)
                }
                .padding(.top, 24)
            }
        }
        .onAppear { revealed = true }
    }
}

struct AgeGateView: View {
    var onConfirm: () -> Void
    @State private var ofAge = false

    var body: some View {
        ZStack {
            FuryTheme.black.ignoresSafeArea()
            VStack(spacing: 18) {
                Spacer()
                Text("Before you come aboard")
                    .font(.title2.weight(.bold))
                    .foregroundColor(FuryTheme.gold)
                Text("The private recordings are for adults. Saying you are 18 or older is your own statement. It is not a government ID check.")
                    .foregroundColor(FuryTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 28)
                Toggle("I am 18 or older.", isOn: $ofAge)
                    .tint(FuryTheme.gold)
                    .padding(.horizontal, 40)
                Button("Continue") { if ofAge { onConfirm() } }
                    .buttonStyle(GoldButtonStyle())
                    .disabled(!ofAge)
                    .opacity(ofAge ? 1 : 0.4)
                Spacer()
            }
        }
    }
}

struct BasicNavView: View {
    var memoryAnswer: Bool
    var openBridge: () -> Void

    var body: some View {
        ZStack {
            FuryTheme.black.ignoresSafeArea()
            VStack(spacing: 16) {
                Text("Basic navigation")
                    .font(.title2.weight(.bold))
                    .foregroundColor(FuryTheme.gold)
                Text(memoryAnswer
                     ? "You said yes. The rings stay empty until a memory you asked to keep is placed here."
                     : "You said not now. No memory is shown.")
                    .foregroundColor(FuryTheme.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 28)
                Button("Bridge") { openBridge() }
                    .buttonStyle(GoldButtonStyle())
                Text("Memory Box stays on the rings you just saw.")
                    .font(.caption)
                    .foregroundColor(FuryTheme.textSecondary)
                Text("Secret Room is inside this iOS app, after the Bridge.")
                    .font(.caption)
                    .foregroundColor(FuryTheme.textSecondary)
            }
        }
    }
}

private struct GoldButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .fontWeight(.bold)
            .foregroundColor(FuryTheme.black)
            .frame(maxWidth: .infinity)
            .padding()
            .background(FuryTheme.goldGradient)
            .cornerRadius(12)
            .padding(.horizontal, 40)
            .opacity(configuration.isPressed ? 0.8 : 1)
    }
}
