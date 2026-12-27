public import ASCII

extension IETF.RFC.`9562`.UUID: CustomStringConvertible {

    public var description: String {
        string(.hyphenated)
    }
}

extension IETF.RFC.`9562`.UUID {

    public enum Format: Sendable {

        case hyphenated

        case compacted
    }

    public func string(_ format: Format, case letterCase: ASCII.Case = .lower) -> String {

        func hex(_ byte: UInt8) -> (high: UInt8, low: UInt8) {
            let codes = ASCII.Hexadecimal.codes(byte, case: letterCase)
            return (high: codes.high.underlying, low: codes.low.underlying)
        }

        let a = hex(bytes.0)
        let b = hex(bytes.1)
        let c = hex(bytes.2)
        let d = hex(bytes.3)
        let e = hex(bytes.4)
        let f = hex(bytes.5)
        let g = hex(bytes.6)
        let h = hex(bytes.7)
        let i = hex(bytes.8)
        let j = hex(bytes.9)
        let k = hex(bytes.10)
        let l = hex(bytes.11)
        let m = hex(bytes.12)
        let n = hex(bytes.13)
        let o = hex(bytes.14)
        let p = hex(bytes.15)

        switch format {
        case .hyphenated:
            let hyphen = ASCII.Code.hyphen.underlying
            let text: InlineArray<36, UInt8> = [
                a.high, a.low, b.high, b.low, c.high, c.low, d.high, d.low,
                hyphen,
                e.high, e.low, f.high, f.low,
                hyphen,
                g.high, g.low, h.high, h.low,
                hyphen,
                i.high, i.low, j.high, j.low,
                hyphen,
                k.high, k.low, l.high, l.low, m.high, m.low, n.high, n.low,
                o.high, o.low, p.high, p.low,
            ]
            return text.span.withUnsafeBufferPointer { unsafe String(decoding: $0, as: UTF8.self) }

        case .compacted:
            let text: InlineArray<32, UInt8> = [
                a.high, a.low, b.high, b.low, c.high, c.low, d.high, d.low,
                e.high, e.low, f.high, f.low,
                g.high, g.low, h.high, h.low,
                i.high, i.low, j.high, j.low,
                k.high, k.low, l.high, l.low, m.high, m.low, n.high, n.low,
                o.high, o.low, p.high, p.low,
            ]
            return text.span.withUnsafeBufferPointer { unsafe String(decoding: $0, as: UTF8.self) }
        }
    }
}

extension String {

    public init(_ uuid: IETF.RFC.`9562`.UUID) {
        self = uuid.description
    }
}
