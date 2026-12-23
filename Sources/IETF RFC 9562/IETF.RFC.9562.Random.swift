extension IETF.RFC.`9562` {

    @safe public struct Random: Sendable {
        @usableFromInline
        let _fill: @Sendable (UnsafeMutableRawBufferPointer) throws(Error) -> Void

        @inlinable
        @unsafe
        public init(
            fill: @escaping @Sendable (UnsafeMutableRawBufferPointer) throws(Error) -> Void
        ) {
            unsafe self._fill = unsafe fill
        }
    }
}

extension IETF.RFC.`9562`.Random: IETF.RFC.`9562`.RandomProvider {
    public typealias RandomError = IETF.RFC.`9562`.Random.Error

    @inlinable
    @unsafe
    public func fill(_ buffer: UnsafeMutableRawBufferPointer) throws(Error) {
        try unsafe _fill(buffer)
    }
}
