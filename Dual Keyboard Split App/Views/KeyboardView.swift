import SwiftUI

struct KeyboardView: View {

    var zones: [KeyZone] = []

    var body: some View {
        VStack(spacing: 10) {
            Text("Split Keyboard Zones")
                .font(.largeTitle)
                .bold()

            ForEach(zones) { zone in
                HStack {
                    Text(zone.name)
                        .font(.headline)
                    Spacer()
                    Text("Notes: \(zone.startNote)-\(zone.endNote)")
                    Text("Ch: \(zone.channel)")
                }
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(6)
            }

            Spacer()
        }
        .padding()
    }
}

struct KeyboardView_Previews: PreviewProvider {
    static var previews: some View {
        KeyboardView(zones: [
            KeyZone(name: "Bass", startNote: 0, endNote: 48, channel: 1),
            KeyZone(name: "Piano", startNote: 49, endNote: 127, channel: 2)
        ])
    }
}
