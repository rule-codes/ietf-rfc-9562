# ietf-rfc-9562

Use this package when you need the parts of RFC 9562 that RFC 4122 lacks: making time-ordered version 7 UUIDs, making custom version 8 UUIDs, reading the timestamp out of a version 7 UUID, recognising versions 6 to 8, and the nil and max UUIDs.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-9562", branch: "main")`
- `.product(name: "IETF RFC 9562", package: "ietf-rfc-9562")`

## Products

- `IETF RFC 9562` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_9562

- `IETF.RFC.9562` (enum)
- `IETF.RFC.9562.RandomProvider` (protocol)
- `IETF.RFC.9562.Timestamp` (struct)
- `IETF.RFC.9562.Timestamp.Error` (enum)
- `IETF.RFC.9562.UUID` (typealias)
- `IETF.RFC.9562.Version` (enum)
