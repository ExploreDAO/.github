import Foundation

struct Station: Decodable {
    let id, name, activity, collectible, method, ble: String
    let ndef: Data
}

let stops = try JSONDecoder().decode([Station].self, from: FileHandle.standardInput.readDataToEndOfFile())
precondition(stops.count == Venue.allCases.count)
var visit = Visit()
var ids: [String] = []
for stop in stops {
    let radio = CheckIn.bluetooth(Data(stop.ble.utf8))
    let tag = CheckIn.ndefText(stop.ndef)
    guard let venue = tag.venue, venue == radio.venue else { fatalError("Station could not be read") }
    precondition(venue.id == stop.id && venue.name == stop.name)
    precondition(venue.activity == stop.activity && venue.collectible == stop.collectible)
    precondition(venue.sample == (stop.method == "NFC" ? tag : radio))
    precondition(CheckIn.ndefText(Data(stop.ndef.dropLast())).venue == nil)
    visit.open(venue)
    precondition(visit.checkIn(tag))
    precondition(!visit.confirm())
    visit.close()
    precondition(!visit.collected(venue))
    visit.open(venue)
    precondition(visit.checkIn(radio))
    visit.consent()
    precondition(visit.confirm() && visit.collected(venue))
    visit.open(venue)
    precondition(!visit.checkIn(tag))
    ids.append(venue.id)
}
precondition(visit.remaining.isEmpty)
print(ids.joined(separator: ","))
