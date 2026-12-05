import SwiftUI

/// The Bridge deck, pitched into the hull so the bow recedes into the ship.
struct SlantedBridgeDeck: View {
    private var rows: [[CrewMember]] {
        stride(from: 0, to: crewRoster.count, by: 2).map { start in
            Array(crewRoster[start..<min(start + 2, crewRoster.count)])
        }
    }

    var body: some View {
        ZStack {
            hull
            GeometryReader { geo in
                deck(in: geo.size)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
            }
            .padding(.horizontal, 28)
            .padding(.top, 36)
            .padding(.bottom, 18)
        }
        .frame(height: 460)
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .stroke(FuryTheme.goldDim.opacity(0.85), lineWidth: 1.5)
        )
        .overlay(alignment: .top) {
            Text("USS-NIMITZ-FURY  ·  BRIDGE")
                .font(.caption2.weight(.semibold))
                .tracking(1.6)
                .foregroundColor(FuryTheme.gold)
                .padding(.top, 12)
        }
        .accessibilityElement(children: .contain)
        .accessibilityLabel("Slanted bridge deck set into the hull")
    }

    private var hull: some View {
        ZStack {
            FuryTheme.black
            HStack(spacing: 0) {
                bulkhead
                Spacer(minLength: 0)
                bulkhead.scaleEffect(x: -1, y: 1)
            }
            VStack {
                Rectangle()
                    .fill(FuryTheme.gold.opacity(0.18))
                    .frame(height: 1)
                    .padding(.top, 34)
                Spacer()
            }
        }
    }

    private var bulkhead: some View {
        UnevenRoundedRectangle(
            topLeadingRadius: 0,
            bottomLeadingRadius: 18,
            bottomTrailingRadius: 0,
            topTrailingRadius: 0
        )
        .fill(
            LinearGradient(
                colors: [Color(white: 0.16), Color(white: 0.05)],
                startPoint: .top,
                endPoint: .bottom
            )
        )
        .frame(width: 22)
        .overlay(alignment: .trailing) {
            Rectangle()
                .fill(FuryTheme.gold.opacity(0.45))
                .frame(width: 1)
        }
    }

    private func deck(in size: CGSize) -> some View {
        VStack(spacing: 12) {
            ForEach(Array(rows.enumerated().reversed()), id: \.offset) { _, row in
                HStack(spacing: 12) {
                    ForEach(row) { member in
                        station(member)
                    }
                }
            }
        }
        .padding(.horizontal, 18)
        .padding(.top, 36)
        .padding(.bottom, 22)
        .frame(width: size.width * 0.86, height: size.height * 1.35, alignment: .bottom)
        .background(deckPlates)
        .rotation3DEffect(
            .degrees(58),
            axis: (x: 1, y: 0, z: 0),
            anchor: .bottom,
            anchorZ: 0,
            perspective: 0.55
        )
    }

    private var deckPlates: some View {
        ZStack {
            LinearGradient(
                colors: [Color(white: 0.20), Color(white: 0.07)],
                startPoint: .top,
                endPoint: .bottom
            )
            VStack(spacing: 28) {
                ForEach(0..<8, id: \.self) { _ in
                    Rectangle()
                        .fill(FuryTheme.gold.opacity(0.16))
                        .frame(height: 1)
                }
            }
            Rectangle()
                .fill(FuryTheme.gold.opacity(0.55))
                .frame(width: 2)
        }
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    }

    private func station(_ member: CrewMember) -> some View {
        VStack(spacing: 4) {
            Image(systemName: member.systemImage)
                .font(.caption)
                .foregroundColor(FuryTheme.gold)
            Text(member.name)
                .font(.caption2.weight(.semibold))
                .foregroundColor(FuryTheme.textPrimary)
                .lineLimit(1)
            Text(member.role)
                .font(.caption2)
                .foregroundColor(FuryTheme.goldDim)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
        .padding(.horizontal, 6)
        .background(FuryTheme.cardBackground.opacity(0.92))
        .overlay(
            RoundedRectangle(cornerRadius: 8, style: .continuous)
                .stroke(FuryTheme.gold.opacity(0.45), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
    }
}
