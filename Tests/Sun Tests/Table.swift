import Sun

struct Table: Sendable {
    let place: String
    let latitude: Double
    let longitude: Double
    let horizon: Sun.Horizon
    let rows: String
}
