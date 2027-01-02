import SwiftUI

/// Counts-only view for Dev Control / S2 / onboard mirror / spine.
/// Dated values, no private titles or media. Offline by design:
/// the counts ship in the app, refreshed on each build.
struct CountsView: View {
    let title: String
    let counts: [ShipCount]

    var body: some View {
        ZStack {
            FuryTheme.black.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    ForEach(counts) { count in
                        FuryCard {
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(count.label)
                                        .font(.headline)
                                        .foregroundColor(FuryTheme.textPrimary)
                                    Text("As of \(count.asOf)")
                                        .font(.caption)
                                        .foregroundColor(FuryTheme.textSecondary)
                                }
                                Spacer()
                                Text(count.value)
                                    .font(.headline)
                                    .foregroundColor(FuryTheme.gold)
                            }
                            .frame(minHeight: 64)
                        }
                    }
                    Text("Counts only. Private content stays gated.")
                        .font(.caption)
                        .foregroundColor(FuryTheme.textSecondary)
                }
                .padding()
            }
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
}
