public import Angle
public import Tagged

extension Sun {
    public enum Horizon {
        case official
        case civil
        case nautical
        case astronomical
    }
}

extension Sun.Horizon {
    public var altitude: Angle.Degree.Value<Double> {
        switch self {
        case .official: Angle.Degree.Value(_unchecked: -5.0 / 6.0)
        case .civil: Angle.Degree.Value(_unchecked: -6)
        case .nautical: Angle.Degree.Value(_unchecked: -12)
        case .astronomical: Angle.Degree.Value(_unchecked: -18)
        }
    }
}

extension Sun.Horizon: Sendable {}
extension Sun.Horizon: Equatable {}
extension Sun.Horizon: Hashable {}
extension Sun.Horizon: CaseIterable {}
