internal import Trigonometry

extension Sun {
    struct Position {
        let declination: Double
        let equation: Double

        init(days: Double) {
            let elapsed = days - 10_957.5
            let degree = Double.pi / 180
            let anomaly = (357.529 + 0.985_600_28 * elapsed) * degree
            let mean = 280.459 + 0.985_647_36 * elapsed
            let longitude =
                (mean + 1.915 * Double.sin(anomaly) + 0.020 * Double.sin(2 * anomaly)) * degree
            let obliquity = (23.439 - 0.000_000_36 * elapsed) * degree
            let ascension =
                Double.atan2(Double.cos(obliquity) * Double.sin(longitude), Double.cos(longitude)) / degree
            self.declination = Double.asin(Double.sin(obliquity) * Double.sin(longitude))
            self.equation = (mean - ascension).remainder(dividingBy: 360)
        }
    }
}
