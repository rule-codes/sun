import Angle
import Calendar_Gregorian
import Sun
import Tagged
import Testing
import Time

private func place(_ latitude: Double, _ longitude: Double) throws(Sun.Place.Error) -> Sun.Place {
    try Sun.Place(
        latitude: Angle.Degree.Value(_unchecked: latitude),
        longitude: Angle.Degree.Value(_unchecked: longitude)
    )
}

private func date(_ year: Int, _ month: Calendar.Gregorian.Month, _ day: Int) throws -> Calendar.Gregorian.Date {
    try Calendar.Gregorian.Date(year: Calendar.Gregorian.Year(year), month: month, day: day)
}

private let grazing = [
    "Tromso astronomical: 9-16 rise 2242",
    "Tromso astronomical: 9-16 set 2237",
    "Longyearbyen civil: 9-7 rise 2301",
    "Longyearbyen civil: 9-7 set 2252",
]

private let tables: [Table] = [
    .londonOfficial, .londonCivil, .londonNautical, .londonAstronomical,
    .quitoOfficial, .quitoCivil, .quitoNautical, .quitoAstronomical,
    .sydneyOfficial, .sydneyCivil, .sydneyNautical, .sydneyAstronomical,
    .tromsoOfficial, .tromsoCivil, .tromsoNautical, .tromsoAstronomical,
    .longyearbyenOfficial, .longyearbyenCivil, .longyearbyenNautical, .longyearbyenAstronomical,
    .mcmurdoOfficial, .mcmurdoCivil, .mcmurdoNautical, .mcmurdoAstronomical,
    .northPoleOfficial, .northPoleCivil, .northPoleNautical, .northPoleAstronomical,
    .southPoleOfficial, .southPoleCivil, .southPoleNautical, .southPoleAstronomical,
]

private func tolerance(at latitude: Double) -> Int64 {
    switch abs(latitude) {
    case 90: 2_000
    case 66...: 200
    default: 60
    }
}

@Suite struct `Sun.Day Tests` {
    @Test(arguments: tables)
    func `the year 2026 agrees with the Naval Observatory`(table: Table) throws {
        let place = try Sun.Place(
            latitude: Angle.Degree.Value(_unchecked: table.latitude),
            longitude: Angle.Degree.Value(_unchecked: table.longitude)
        )
        var days: [Sun.Day] = []
        var date = try Calendar.Gregorian.Date(year: Calendar.Gregorian.Year(2025), month: .december, day: 31)
        for _ in 0..<367 {
            days.append(try Sun.Day(date, at: place, horizon: table.horizon))
            date = try date + Calendar.Gregorian.Day(1)
        }

        let rows = table.rows.split(separator: "\n").map { Array($0) }
        var failures: [String] = []
        var unseen: [String] = []
        var begin: Int64 = 1_767_225_600
        var index = 1
        for (month, length) in [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31].enumerated() {
            for day in 1...length {
                let lines = rows.filter { Int(String($0.prefix(2))) == day }
                for (line, row) in lines.enumerated() {
                    for (column, kind) in ["rise", "set"].enumerated() {
                        let at = 4 + 11 * month + 5 * column
                        let text = at < row.count ? String(row[at..<min(at + 4, row.count)]) : "    "
                        let near = days[(index - 1)..<min(index + 2, days.count)].map { column == 0 ? $0.rise : $0.set }
                        let found = near.compactMap { crossing -> Int64? in
                            if case .at(let instant) = crossing { instant.seconds - begin } else { nil }
                        }
                        let label = "\(table.place) \(table.horizon): \(month + 1)-\(day) \(kind) \(text)"
                        if let value = Int(text) {
                            let expected = Int64(value / 100 * 3_600 + value % 100 * 60)
                            if !found.contains(where: { abs($0 - expected) <= tolerance(at: table.latitude) }) {
                                unseen.append(label)
                            }
                        } else if line == 0 {
                            if found.contains(where: { $0 >= 1_800 && $0 < 84_600 }) {
                                failures.append(label + ": an event the table does not have")
                            }
                            if text == "----", !near.contains(.below) { failures.append(label + ": not below") }
                            if text == "****", !near.contains(.above) { failures.append(label + ": not above") }
                        }
                    }
                }
                begin += 86_400
                index += 1
            }
        }
        #expect(failures == [])
        #expect(unseen == grazing.filter { $0.hasPrefix("\(table.place) \(table.horizon):") })
    }

    @Test func `the midnight sun is a day without a crossing`() throws {
        let day = try Sun.Day(date(2026, .june, 21), at: place(69.6492, 18.9553))
        #expect(day.rise == .above)
        #expect(day.set == .above)
    }

    @Test func `the polar night is a day without a crossing`() throws {
        let day = try Sun.Day(date(2026, .december, 21), at: place(69.6492, 18.9553))
        #expect(day.rise == .below)
        #expect(day.set == .below)
    }

    @Test(arguments: Sun.Horizon.allCases)
    func `rise comes before noon and set after it`(horizon: Sun.Horizon) throws {
        let day = try Sun.Day(date(2026, .march, 20), at: place(0, 0), horizon: horizon)
        guard case .at(let rise) = day.rise, case .at(let set) = day.set else {
            Issue.record("no crossing on the equator")
            return
        }
        #expect(rise < day.noon)
        #expect(day.noon < set)
    }

    @Test func `noon follows the longitude`() throws {
        let day = date
        let greenwich = try Sun.Day(day(2026, .april, 15), at: place(0, 0))
        let east = try Sun.Day(day(2026, .april, 15), at: place(0, 90))
        #expect(abs(greenwich.noon.seconds - east.noon.seconds - 21_600) <= 5)
    }

    @Test func `a date beyond what an instant holds is refused`() throws {
        let far = try date(Int.max, .january, 1)
        let origin = try place(0, 0)
        #expect(throws: Sun.Day.Error.unrepresentable) {
            try Sun.Day(far, at: origin)
        }
    }
}
