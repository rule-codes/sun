# sun

Sunrise, sunset and the civil, nautical and astronomical twilights for a date and a place.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/sun", branch: "main")`
- `.product(name: "Sun", package: "sun")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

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

## Left out

- Civil dates and time zones: a date is that of mean solar time at the place. `rise` and `set` lie about half a day from `noon` (the upper transit) at most, so either can fall on the neighbouring date in universal time. Where a place keeps a civil date that differs from its solar date, as Kiritimati does, ask for the solar date.
- Other refraction and an observer's height: each horizon is a fixed altitude of the sun's centre. `official` is -0°50′: 34′ of refraction and 16′ of the sun's radius, at a level sea.
- A full ephemeris: the sun's place follows the United States Naval Observatory's [Approximate Solar Coordinates](https://aa.usno.navy.mil/faq/sun_approx), which states an error of about one arc minute for two centuries each side of 2000. The tests compare it with the Observatory's [tables for a year](https://aa.usno.navy.mil/data/RS_OneYear) (a work of the government of the United States, in the public domain, retrieved 2026-09-26). At a pole, one arc minute of error moves a crossing by about an hour. Four nights of about five minutes in the tables for Tromsø and Longyearbyen are not found: the sun is then less than one arc minute under the horizon, the error of the method.
