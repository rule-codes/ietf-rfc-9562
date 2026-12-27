extension IETF.RFC.`9562` {

    public protocol HashProvider: Sendable {

        func md5(_ data: [UInt8]) -> InlineArray<16, UInt8>

        func sha1(_ data: [UInt8]) -> InlineArray<20, UInt8>
    }
}
