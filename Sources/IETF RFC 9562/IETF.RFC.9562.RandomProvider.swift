extension IETF.RFC.`9562` {

    public protocol RandomProvider: Sendable {

        associatedtype RandomError: Swift::Error

        @unsafe
        func fill(_ buffer: UnsafeMutableRawBufferPointer) throws(RandomError)
    }
}
