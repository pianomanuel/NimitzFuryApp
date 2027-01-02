import Foundation

/// Counts-only ship state, dated. No private titles, media, or passcodes.
/// Source: Dec 30, 2026 D1 records + Jan 1, 2027 mirror import.
struct ShipCount: Identifiable {
    let id = UUID()
    let label: String
    let value: String
    let asOf: String
}

let devControlCounts: [ShipCount] = [
    ShipCount(label: "Prod version (live)", value: "2.12.30.1", asOf: "Dec 30, 2026"),
    ShipCount(label: "Latest merged PR", value: "#170", asOf: "Jan 1, 2027"),
    ShipCount(label: "Open PRs (pianomanuel.com)", value: "0", asOf: "Jan 1, 2027"),
    ShipCount(label: "Publish state", value: "Held — SQA fail", asOf: "Jan 1, 2027"),
    ShipCount(label: "Public site", value: "Authorized only", asOf: "Jan 1, 2027"),
]

let s2Counts: [ShipCount] = [
    ShipCount(label: "Bookmarks (clean)", value: "2,438", asOf: "Dec 30, 2026"),
    ShipCount(label: "Stories index (gated, hashed)", value: "303", asOf: "Dec 30, 2026"),
    ShipCount(label: "Ship data index", value: "13,929", asOf: "Dec 30, 2026"),
    ShipCount(label: "Commands index", value: "548", asOf: "Dec 30, 2026"),
    ShipCount(label: "Documents index", value: "44", asOf: "Dec 30, 2026"),
]

let mirrorCounts: [ShipCount] = [
    ShipCount(label: "Jira snapshot rows", value: "3,710", asOf: "Jan 1, 2027"),
    ShipCount(label: "Confluence snapshot rows (partial)", value: "3", asOf: "Jan 1, 2027"),
    ShipCount(label: "GitHub repos indexed", value: "7 · one main", asOf: "Jan 1, 2027"),
    ShipCount(label: "System files counted", value: "94,087", asOf: "Jan 1, 2027"),
    ShipCount(label: "D1 logical menu tables", value: "17", asOf: "Jan 1, 2027"),
]

let spineEntries: [ShipCount] = [
    ShipCount(label: "Grok link sent cc Commander Eve", value: "Jan 1", asOf: "2027"),
    ShipCount(label: "Voice fix built, not live", value: "Jan 1", asOf: "2027"),
    ShipCount(label: "Persistent player/panels removed (built)", value: "Jan 1", asOf: "2027"),
    ShipCount(label: "Onboard mirror imported to D1", value: "Jan 1", asOf: "2027"),
    ShipCount(label: "Lock public, authorized only", value: "Jan 1", asOf: "2027"),
    ShipCount(label: "Ship learner MCP/API fail-closed", value: "Jan 1", asOf: "2027"),
]

/// Elevator rooms. Listen is double-gated; counts views are authorized-only.
struct ShipRoom: Identifiable {
    let id = UUID()
    let name: String
    let deck: String
    let systemImage: String
    let gated: Bool
}

let shipRooms: [ShipRoom] = [
    ShipRoom(name: "Bridge", deck: "Deck 1", systemImage: "command", gated: false),
    ShipRoom(name: "Listen / TTS Room", deck: "Deck 13", systemImage: "headphones", gated: true),
    ShipRoom(name: "Studio Room", deck: "Music", systemImage: "music.note", gated: false),
    ShipRoom(name: "Art Room", deck: "Art", systemImage: "paintpalette", gated: false),
    ShipRoom(name: "Radio Room", deck: "Comms", systemImage: "radio", gated: false),
    ShipRoom(name: "Education Wing", deck: "Learn", systemImage: "book", gated: false),
    ShipRoom(name: "Dev Control", deck: "Engineering", systemImage: "gauge", gated: false),
    ShipRoom(name: "Onboard Mirror", deck: "Archive", systemImage: "externaldrive", gated: false),
    ShipRoom(name: "Spine / Lifetime", deck: "Memory", systemImage: "timeline.selection", gated: false),
    ShipRoom(name: "Learner Lookback", deck: "AI", systemImage: "magnifyingglass", gated: true),
]
