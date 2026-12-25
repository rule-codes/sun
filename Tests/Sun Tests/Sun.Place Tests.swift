import Angle
import Sun
import Tagged
import Testing

@Suite struct `Sun.Place Tests` {
    @Test(arguments: [90.000_1, -91, Double.nan, Double.infinity])
    func `a latitude off the globe is refused`(latitude: Double) {
        #expect(throws: Sun.Place.Error.latitude) {
            try Sun.Place(latitude: Angle.Degree.Value(_unchecked: latitude), longitude: Angle.Degree.Value(_unchecked: 0))
        }
    }

    @Test(arguments: [180.000_1, -181, Double.nan])
    func `a longitude off the globe is refused`(longitude: Double) {
        #expect(throws: Sun.Place.Error.longitude) {
            try Sun.Place(latitude: Angle.Degree.Value(_unchecked: 0), longitude: Angle.Degree.Value(_unchecked: longitude))
        }
    }
}
