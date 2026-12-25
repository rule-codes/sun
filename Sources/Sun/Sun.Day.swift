public import Calendar_Gregorian
internal import Tagged
public import Time

extension Sun {
    public struct Day {
        public let rise: Sun.Crossing
        public let noon: Time.Instant
        public let set: Sun.Crossing

        public init(
            _ date: Calendar.Gregorian.Date,
            at place: Sun.Place,
            horizon: Sun.Horizon = .official
        ) throws(Sun.Day.Error) {
            let midnight = try Sun.Day.midnight(of: date)
            let mean = midnight + 0.5 - place.longitude.underlying / 360
            var transit = mean
            for _ in 0..<3 {
                transit = mean - Sun.Position(days: transit).equation / 360
            }
            let observer = Sun.Observer(place: place, horizon: horizon)
            let start = observer.extremum(near: transit - 0.5, highest: false)
            let peak = observer.extremum(near: transit, highest: true)
            let end = observer.extremum(near: transit + 0.5, highest: false)
            let before = observer.excess(at: start)
            let middle = observer.excess(at: peak)
            let after = observer.excess(at: end)

            if before < 0, middle >= 0 {
                self.rise = .at(try Sun.Day.instant(observer.zero(from: start, to: peak)))
            } else if middle < 0, after >= 0 {
                self.rise = .at(try Sun.Day.instant(observer.zero(from: peak, to: end)))
            } else {
                self.rise = before >= 0 ? .above : .below
            }
            if middle >= 0, after < 0 {
                self.set = .at(try Sun.Day.instant(observer.zero(from: peak, to: end)))
            } else if before >= 0, middle < 0 {
                self.set = .at(try Sun.Day.instant(observer.zero(from: start, to: peak)))
            } else {
                self.set = after >= 0 ? .above : .below
            }
            self.noon = try Sun.Day.instant(transit)
        }
    }
}

extension Sun.Day: Sendable {}
extension Sun.Day: Equatable {}
extension Sun.Day: Hashable {}

extension Sun.Day {
    private static func midnight(of date: Calendar.Gregorian.Date) throws(Sun.Day.Error) -> Double {
        do {
            let moment = try Calendar.Gregorian.Moment(year: Int(date.year), month: date.month, day: Int(date.day))
            return Double(try Time.Instant(moment).seconds) / 86_400
        } catch {
            throw .unrepresentable
        }
    }

    private static func instant(_ days: Double) throws(Sun.Day.Error) -> Time.Instant {
        guard let seconds = Int64(exactly: (days * 86_400).rounded()) else { throw .unrepresentable }
        return Time.Instant(secondsSinceUnixEpoch: seconds)
    }
}
