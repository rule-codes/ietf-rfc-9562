public import IETF_RFC_4122

extension IETF.RFC.`9562` {

    public enum Version: UInt8, Sendable, Hashable {

        case v1 = 1

        case v2 = 2

        case v3 = 3

        case v4 = 4

        case v5 = 5

        case v6 = 6

        case v7 = 7

        case v8 = 8
    }
}

extension IETF.RFC.`9562`.UUID {

    public var version9562: IETF.RFC.`9562`.Version? {
        IETF.RFC.`9562`.Version(rawValue: versionNumber)
    }
}
