import SwiftUI

/// Elevator room picker. Real navigation, 64pt rows, no pop-out panels.
/// Gated rooms route to their gate shell; nothing private shows pre-unlock.
struct ElevatorView: View {
    var body: some View {
        ZStack {
            FuryTheme.black.ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Elevator")
                        .font(.title2).fontWeight(.bold)
                        .foregroundColor(FuryTheme.gold)
                    Text("Choose a room. Listen stays double-gated.")
                        .font(.caption)
                        .foregroundColor(FuryTheme.textSecondary)
                    ForEach(shipRooms) { room in
                        NavigationLink(destination: destination(for: room)) {
                            HStack(spacing: 14) {
                                Image(systemName: room.systemImage)
                                    .font(.title3)
                                    .foregroundColor(FuryTheme.gold)
                                    .frame(width: 32)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(room.name)
                                        .font(.headline)
                                        .foregroundColor(FuryTheme.textPrimary)
                                    Text(room.gated ? "\(room.deck) · gated" : room.deck)
                                        .font(.caption)
                                        .foregroundColor(FuryTheme.textSecondary)
                                }
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .foregroundColor(FuryTheme.goldDim)
                            }
                            .frame(minHeight: 64)
                            .padding(.horizontal)
                            .background(FuryTheme.cardBackground)
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(FuryTheme.goldDim.opacity(0.4), lineWidth: 1)
                            )
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Elevator")
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder
    private func destination(for room: ShipRoom) -> some View {
        switch room.name {
        case "Listen / TTS Room":
            SecretRoomView()
        case "Dev Control":
            CountsView(title: "Dev Control", counts: devControlCounts)
        case "Onboard Mirror":
            CountsView(title: "Onboard Mirror", counts: mirrorCounts)
        case "Spine / Lifetime":
            CountsView(title: "Spine / Lifetime", counts: spineEntries)
        case "Learner Lookback":
            LearnerView()
        default:
            CountsView(title: room.name, counts: s2Counts)
        }
    }
}
