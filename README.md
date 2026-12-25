# sun

Use this package to ask when the sun rises and sets at a place on a date, and when the civil, nautical and astronomical twilights begin and end.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/sun", branch: "main")`
- `.product(name: "Sun", package: "sun")`

## Products

- `Sun` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Sun

- `Sun` (enum)
- `Sun.Crossing` (enum)
- `Sun.Day` (struct)
- `Sun.Day.Error` (enum)
- `Sun.Horizon` (enum)
- `Sun.Place` (struct)
- `Sun.Place.Error` (enum)

## Use

```swift
let amsterdam = try Sun.Place(latitude: .init(_unchecked: 52.37), longitude: .init(_unchecked: 4.89))
let day = try Sun.Day(date, at: amsterdam, horizon: .civil)
if case .at(let dawn) = day.rise {
    // `dawn` is a `Time.Instant`.
}
```

`Sun.Day` holds `rise`, `noon` (the upper transit) and `set`. A day without a rise or a set is a value, never an error: `.above` where the sun stays above the horizon, `.below` where it stays below.

The date is that of mean solar time at the place. `rise` and `set` lie about half a day from `noon` at most, so either can fall on the neighbouring date in universal time. Where a place keeps a civil date that differs from its solar date, as Kiritimati does, ask for the solar date.

| Horizon | Altitude of the sun's centre |
|---|---|
| `official` (sunrise and sunset) | -0°50′: 34′ of refraction and 16′ of the sun's radius, at a level sea |
| `civil` | -6° |
| `nautical` | -12° |
| `astronomical` | -18° |

## Method and accuracy

The sun's place follows the United States Naval Observatory's [Approximate Solar Coordinates](https://aa.usno.navy.mil/faq/sun_approx), which states an error of about one arc minute for two centuries each side of 2000. A crossing is the moment at which the altitude it gives meets the horizon.

The tests compare every day of 2026, for all four horizons, with the Observatory's [tables for a year](https://aa.usno.navy.mil/data/RS_OneYear) (a work of the government of the United States, in the public domain, retrieved 2026-09-26) in London, Quito, Sydney, Tromsø, Longyearbyen, McMurdo and both poles. The tables give whole minutes.

| Latitude | Largest difference allowed |
|---|---|
| Outside the polar circles | 60 seconds |
| Inside the polar circles | 200 seconds |
| At a pole | 2,000 seconds: one arc minute of error moves a crossing there by about an hour |

Four nights of about five minutes in the tables for Tromsø and Longyearbyen are not found: the sun is then less than one arc minute under the horizon, the error of the method.

In the tables, `----` marks a day on which the sun stays below and `****` one on which it stays above; a day with two events of one kind has two rows.
