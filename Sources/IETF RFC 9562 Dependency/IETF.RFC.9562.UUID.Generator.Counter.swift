#if Dependency
    internal import Dependency
    internal import Synchronization

    extension IETF.RFC.`9562`.UUID.Generator {

        internal final class Counter: Sendable {

            private let value = Atomic<UInt64>(0)
        }
    }

    extension IETF.RFC.`9562`.UUID.Generator.Counter {

        internal func next() -> UInt64 {
            value.wrappingAdd(1, ordering: .relaxed).oldValue
        }
    }
#endif
