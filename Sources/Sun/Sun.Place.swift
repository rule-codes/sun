public import Angle
public import Tagged

extension Sun {
    public struct Place {
        public let latitude: Angle.Degree.Value<Double>
        public let longitude: Angle.Degree.Value<Double>

        public init(
            latitude: Angle.Degree.Value<Double>,
            longitude: Angle.Degree.Value<Double>
        ) throws(Sun.Place.Error) {
            guard (-90...90).contains(latitude.underlying) else { throw .latitude }
            guard (-180...180).contains(longitude.underlying) else { throw .longitude }
            self.latitude = latitude
            self.longitude = longitude
        }
    }
}

extension Sun.Place: Sendable {}
extension Sun.Place: Equatable {}
extension Sun.Place: Hashable {}
