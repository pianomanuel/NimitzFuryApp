import SwiftUI

/// Fly-in / door sequence (Jan 1, 2027 videos, reference only).
/// Videos are NOT bundled: 3.3M + 14M + 2.6M + 2.6M stays out of the
/// app. Authorized stream URLs are wired later; until then this is a
/// poster-frame door with Skip / Replay / toggle, ending on the Bridge.
/// No persistent player, no panel pop-outs. Cockpit media stays private
/// and is never used as a logo or public asset.
struct FlyInStep: Identifiable {
    let id = UUID()
    let title: String
    let sizeLabel: String
    let systemImage: String
}

let flyInSteps: [FlyInStep] = [
    FlyInStep(title: "Peace and the Beyond", sizeLabel: "3.3M · stream", systemImage: "sparkles"),
    FlyInStep(title: "Piano Bubble", sizeLabel: "14M · stream", systemImage: "music.note"),
    FlyInStep(title: "Your life, walked again.", sizeLabel: "2.6M · stream", systemImage: "figure.walk"),
    FlyInStep(title: "Level Three.", sizeLabel: "2.6M · stream", systemImage: "arrow.up.circle"),
]

struct FlyInView: View {
    @Binding var finished: Bool
    @AppStorage("flyInEnabled") private var flyInEnabled = true
    @State private var index = 0

    var body: some View {
        ZStack {
            FuryTheme.black.ignoresSafeArea()
            VStack(spacing: 24) {
                Spacer()
                Image(systemName: flyInSteps[index].systemImage)
                    .font(.system(size: 72))
                    .foregroundColor(FuryTheme.gold)
                Text(flyInSteps[index].title)
                    .font(.title2).fontWeight(.bold)
                    .foregroundColor(FuryTheme.textPrimary)
                    .multilineTextAlignment(.center)
                Text("Fly-in \(index + 1) of \(flyInSteps.count) · \(flyInSteps[index].sizeLabel)")
                    .font(.caption)
                    .foregroundColor(FuryTheme.textSecondary)
                Spacer()
                HStack(spacing: 12) {
                    Button("Skip to Bridge") { finished = true }
                        .frame(maxWidth: .infinity, minHeight: 64)
                    Button(index + 1 < flyInSteps.count ? "Next" : "Enter Bridge") {
                        if index + 1 < flyInSteps.count { index += 1 } else { finished = true }
                    }
                    .frame(maxWidth: .infinity, minHeight: 64)
                }
                .fontWeight(.bold)
                .foregroundColor(FuryTheme.gold)
                HStack(spacing: 12) {
                    Button("Replay") { index = 0 }
                        .frame(maxWidth: .infinity, minHeight: 44)
                    Toggle("Fly-in on launch", isOn: $flyInEnabled)
                        .foregroundColor(FuryTheme.textSecondary)
                }
                .foregroundColor(FuryTheme.gold)
            }
            .padding()
        }
    }
}
