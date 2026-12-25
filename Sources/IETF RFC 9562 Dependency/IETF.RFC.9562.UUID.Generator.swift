#if Dependency
    public import IETF_RFC_9562

    extension IETF.RFC.`9562`.UUID {

        public struct Generator: Sendable {

            internal let generate: @Sendable () -> IETF.RFC.`9562`.UUID

            public init(_ generate: @escaping @Sendable () -> IETF.RFC.`9562`.UUID) {
                self.generate = generate
            }
        }
    }

    extension IETF.RFC.`9562`.UUID.Generator {

        public func callAsFunction() -> IETF.RFC.`9562`.UUID {
            generate()
        }
    }

    extension IETF.RFC.`9562`.UUID.Generator {

        public static func constant(_ uuid: IETF.RFC.`9562`.UUID) -> Self {
            Self { uuid }
        }

        public static var incrementing: Self {
            let counter = Counter()
            return Self { sequential(counter.next()) }
        }

        public static func sequential(_ value: UInt64) -> IETF.RFC.`9562`.UUID {
            IETF.RFC.`9562`.UUID(
                bytes: (
                    0, 0, 0, 0,
                    0, 0, 0, 0,
                    UInt8(truncatingIfNeeded: value >> 56),
                    UInt8(truncatingIfNeeded: value >> 48),
                    UInt8(truncatingIfNeeded: value >> 40),
                    UInt8(truncatingIfNeeded: value >> 32),
                    UInt8(truncatingIfNeeded: value >> 24),
                    UInt8(truncatingIfNeeded: value >> 16),
                    UInt8(truncatingIfNeeded: value >> 8),
                    UInt8(truncatingIfNeeded: value)
                )
            )
        }
    }
#endif
