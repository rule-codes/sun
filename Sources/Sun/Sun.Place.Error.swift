extension Sun.Place {
    public enum Error: Swift::Error {
        case latitude
        case longitude
    }
}

extension Sun.Place.Error: Equatable {}
