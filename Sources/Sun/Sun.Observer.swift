internal import Tagged
internal import Trigonometry

extension Sun {
    struct Observer {
        private let longitude: Double
        private let sine: Double
        private let cosine: Double
        private let threshold: Double

        init(place: Sun.Place, horizon: Sun.Horizon) {
            let degree = Double.pi / 180
            let latitude = place.latitude.underlying * degree
            self.longitude = place.longitude.underlying
            self.sine = Double.sin(latitude)
            self.cosine = Double.cos(latitude)
            self.threshold = Double.sin(horizon.altitude.underlying * degree)
        }
    }
}

extension Sun.Observer {

    func excess(at days: Double) -> Double {
        let position = Sun.Position(days: days)
        let turn = (days - days.rounded(.down)) * 360 - 180 + longitude + position.equation
        return sine * Double.sin(position.declination)
            + cosine * Double.cos(position.declination) * Double.cos(turn * (Double.pi / 180))
            - threshold
    }

    func extremum(near days: Double, highest: Bool) -> Double {
        var low = days - 0.125
        var high = days + 0.125
        for _ in 0..<30 {
            let third = (high - low) / 3
            if (excess(at: low + third) < excess(at: high - third)) == highest {
                low += third
            } else {
                high -= third
            }
        }
        return (low + high) / 2
    }

    func zero(from start: Double, to end: Double) -> Double {
        var low = start
        var high = end
        let rising = excess(at: start) < 0
        for _ in 0..<30 {
            let middle = (low + high) / 2
            if (excess(at: middle) < 0) == rising {
                low = middle
            } else {
                high = middle
            }
        }
        return (low + high) / 2
    }
}
