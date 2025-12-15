import Foundation

/// SplitZones
/// Manages multiple keyboard zones for a split MIDI keyboard
struct SplitZones {

    struct Zone {
        let name: String
        let startNote: UInt8
        let endNote: UInt8
        let channel: UInt8
    }

    private(set) var zones: [Zone] = []

    /// Add a new keyboard zone
    mutating func addZone(name: String, startNote: UInt8, endNote: UInt8, channel: UInt8) {
        let zone = Zone(name: name, startNote: startNote, endNote: endNote, channel: channel)
        zones.append(zone)
    }

    /// Find the zone for a given MIDI note
    func zone(for note: UInt8) -> Zone? {
        return zones.first { note >= $0.startNote && note <= $0.endNote }
    }

    /// Remove all zones
    mutating func clearZones() {
        zones.removeAll()
    }
}

// Example usage
var split = SplitZones()
split.addZone(name: "Bass", startNote: 0, endNote: 48, channel: 1)
split.addZone(name: "Piano", startNote: 49, endNote: 127, channel: 2)
if let zone = split.zone(for: 60) {
    print("Note 60 is in zone: \(zone.name) on channel \(zone.channel)")
}
