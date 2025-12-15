import Foundation
import CoreMIDI

/// MIDIManager
/// Handles CoreMIDI input and routes notes to split zones
final class MIDIManager {

    private var midiClient = MIDIClientRef()
    private var inputPort = MIDIPortRef()

    var onNoteReceived: ((UInt8, UInt8, UInt8) -> Void)? // note, velocity, channel

    // MARK: - Init
    init(clientName: String = "SplitKeyboardMIDIClient") {
        createClient(name: clientName)
        createInputPort()
        connectAllSources()
    }

    deinit {
        MIDIPortDispose(inputPort)
        MIDIClientDispose(midiClient)
    }

    // MARK: - Setup
    private func createClient(name: String) {
        MIDIClientCreate(name as CFString, nil, nil, &midiClient)
    }

    private func createInputPort() {
        MIDIInputPortCreate(midiClient, "InputPort" as CFString, midiReadCallback, Unmanaged.passUnretained(self).toOpaque(), &inputPort)
    }

    private func connectAllSources() {
        let sourceCount = MIDIGetNumberOfSources()
        for index in 0..<sourceCount {
            let source = MIDIGetSource(index)
            MIDIPortConnectSource(inputPort, source, nil)
        }
    }

    // MARK: - MIDI Callback
    private let midiReadCallback: MIDIReadProc = { packetList, refCon, _ in
        guard let refCon else { return }
        let manager = Unmanaged<MIDIManager>.fromOpaque(refCon).takeUnretainedValue()

        let packets = packetList.pointee
        var packet = packets.packet
        for _ in 0..<packets.numPackets {
            let status = packet.data.0 & 0xF0
            let channel = packet.data.0 & 0x0F
            let data1 = packet.data.1
            let data2 = packet.data.2

            switch status {
            case 0x90 where data2 > 0:
                manager.onNoteReceived?(data1, data2, channel)
            case 0x80, 0x90:
                manager.onNoteReceived?(data1, 0, channel)
            default:
                break
            }

            packet = MIDIPacketNext(&packet).pointee
        }
    }
}
