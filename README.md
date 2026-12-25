# ietf-rfc-9562

Use this package when you parse, format, compare or generate UUIDs as RFC 9562 defines them: versions 3, 4, 5, 7 and 8, with a hash function or random source you provide, and the nil and max UUIDs.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-9562", branch: "main")`
- `.product(name: "IETF RFC 9562", package: "ietf-rfc-9562")`
- `.product(name: "IETF RFC 9562 Dependency", package: "ietf-rfc-9562")`, which needs `traits: ["Dependency"]` on the `.package` line
- `.product(name: "IETF RFC 9562 Test Support", package: "ietf-rfc-9562")`

## Products

- `IETF RFC 9562` (library)
- `IETF RFC 9562 Dependency` (library)
- `IETF RFC 9562 Test Support` (library)

## Traits

- `Dependency`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_9562

- `IETF.RFC.9562` (enum)
- `IETF.RFC.9562.Hash` (struct)
- `IETF.RFC.9562.HashProvider` (protocol)
- `IETF.RFC.9562.Random` (struct)
- `IETF.RFC.9562.Random.Error` (enum)
- `IETF.RFC.9562.Random.RandomError` (typealias)
- `IETF.RFC.9562.RandomProvider` (protocol)
- `IETF.RFC.9562.Timestamp` (struct)
- `IETF.RFC.9562.Timestamp.Error` (enum)
- `IETF.RFC.9562.UUID` (struct)
- `IETF.RFC.9562.UUID.Error` (enum)
- `IETF.RFC.9562.UUID.Format` (enum)
- `IETF.RFC.9562.UUID.Variant` (enum)
- `IETF.RFC.9562.UUID.Version` (enum)
- `IETF.RFC.9562.Version` (enum)

### IETF_RFC_9562_Dependency

- `IETF.RFC.9562.Random.Value` (typealias)
- `IETF.RFC.9562.UUID.Generator` (struct)
