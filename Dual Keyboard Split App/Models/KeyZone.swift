import Foundation

/// KeyZone
/// Represents a split keyboard zone for routing MIDI notes
struct KeyZone: Identifiable {
    let id = UUID()
    var name: String
    var startNote: UInt8
    var endNote: UInt8
    var channel: UInt8
}

// Example usage
let bassZone = KeyZone(name: "Bass", startNote: 0, endNote: 48, channel: 1)
let pianoZone = KeyZone(name: "Piano", startNote: 49, endNote: 127, channel: 2)
print("Zone \(bassZone.name) spans notes \(bassZone.startNote)-\(bassZone.endNote) on channel \(bassZone.channel)")
