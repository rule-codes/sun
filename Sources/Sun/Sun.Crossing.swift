public import Time

extension Sun {
    public enum Crossing {
        case at(Time.Instant)
        case above
        case below
    }
}

extension Sun.Crossing: Sendable {}
extension Sun.Crossing: Equatable {}
extension Sun.Crossing: Hashable {}
