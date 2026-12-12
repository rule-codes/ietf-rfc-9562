#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_9562
    import Testing

    extension Allocations {
        struct Zeros: IETF.RFC.`9562`.RandomProvider {
            func fill(_ buffer: UnsafeMutableRawBufferPointer) {
                unsafe buffer.initializeMemory(as: UInt8.self, repeating: 0)
            }
        }

        static let earlier = try! IETF.RFC.`9562`.Timestamp(unixMilliseconds: 1_700_000_000_000)
        static let later = try! IETF.RFC.`9562`.Timestamp(unixMilliseconds: 1_700_000_000_001)

        @Test
        func `Timestamp less by hand`() {
            Self.record("IETF.RFC.`9562`.Timestamp.<(_:_:)", expected: 0) {
                Benchmark.consume(Self.earlier < Self.later)
            }
        }

        @Test
        func `UUID v7 using by hand`() {
            Self.record("IETF.RFC.`9562`.UUID.v7(timestamp:using:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`9562`.UUID.v7(timestamp: Self.earlier, using: Zeros()))
            }
        }

        @Test
        func `UUID v7 fill random by hand`() {
            Self.record("IETF.RFC.`9562`.UUID.v7(timestamp:fillRandom:)", expected: 0) {
                Benchmark.consume(
                    IETF.RFC.`9562`.UUID.v7(timestamp: Self.earlier) { buffer in
                        unsafe buffer.initializeMemory(as: UInt8.self, repeating: 0)
                    }
                )
            }
        }

        @Test
        func `UUID v7 by hand`() {
            Self.record("IETF.RFC.`9562`.UUID.v7(timestamp:)", expected: 0) {
                Benchmark.consume(try? IETF.RFC.`9562`.UUID.v7(timestamp: Self.earlier))
            }
        }
    }
#endif
