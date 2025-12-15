# Dual Keyboard Split App

A Swift-based MIDI application that allows you to split a MIDI keyboard into multiple zones, each assigned to a different MIDI channel. This is useful for live performance, studio workflows, and complex MIDI routing.

---

## Features

- Define multiple keyboard zones with start and end notes
- Assign each zone to a specific MIDI channel
- Route incoming MIDI notes to the correct zone
- SwiftUI interface to visualize keyboard splits
- Easily extendable for multiple devices and layers

---

## Project Structure

```
Dual Keyboard Split App/
├── MIDI/
│   └── MIDIManager.swift       # Handles MIDI input and output
├── Logic/
│   └── SplitZones.swift        # Defines split zones and logic
├── Models/
│   └── KeyZone.swift           # Model for individual keyboard zones
└── Views/
    └── KeyboardView.swift      # SwiftUI view to display keyboard zones
```

---

## Usage

### 1. Setup Split Zones
```swift
var splitZones = SplitZones()
splitZones.addZone(name: "Bass", startNote: 0, endNote: 48, channel: 1)
splitZones.addZone(name: "Piano", startNote: 49, endNote: 127, channel: 2)
```

### 2. Handle Incoming MIDI
```swift
let midiManager = MIDIManager()
midiManager.onNoteReceived = { note, velocity, channel in
    if let zone = splitZones.zone(for: note) {
        print("Note \(note) routed to zone: \(zone.name) on channel \(zone.channel)")
    }
}
```

### 3. SwiftUI Visualization
```swift
KeyboardView(zones: [
    KeyZone(name: "Bass", startNote: 0, endNote: 48, channel: 1),
    KeyZone(name: "Piano", startNote: 49, endNote: 127, channel: 2)
])
```

---

## Roadmap

- Add real-time MIDI output and monitoring
- Support multiple keyboards simultaneously
- Layered splits and velocity mapping
- Advanced UI for zone editing and configuration

---

## License

MIT License

Dual Keyboard Split App for flexible MIDI performance and routing.
