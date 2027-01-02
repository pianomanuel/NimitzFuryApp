import SwiftUI

/// Learner lookback stub. Auth-only by design: the ship learner
/// MCP/API is fail-closed (unauthorized = 401) and no token ships
/// in the app. This view never sends private material anywhere.
struct LearnerView: View {
    @State private var query = ""

    var body: some View {
        ZStack {
            FuryTheme.black.ignoresSafeArea()
            VStack(alignment: .leading, spacing: 16) {
                Text("Learner Lookback")
                    .font(.title2).fontWeight(.bold)
                    .foregroundColor(FuryTheme.gold)
                Text("Authorized only. The learner API is fail-closed; "
                     + "sign-in token wiring is owed before search runs.")
                    .font(.subheadline)
                    .foregroundColor(FuryTheme.textSecondary)
                TextField("Look back…", text: $query)
                    .textFieldStyle(.roundedBorder)
                    .disabled(true)
                FuryCard {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Indexed for lookback (counts)")
                            .font(.headline)
                            .foregroundColor(FuryTheme.textPrimary)
                        Text("Commands 548 · Files 94,982 · Documents 44 · "
                             + "Stories 303 gated · Bookmarks 2,438")
                            .font(.caption)
                            .foregroundColor(FuryTheme.textSecondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
                Spacer()
            }
            .padding()
        }
        .navigationTitle("Learner")
        .navigationBarTitleDisplayMode(.inline)
    }
}
