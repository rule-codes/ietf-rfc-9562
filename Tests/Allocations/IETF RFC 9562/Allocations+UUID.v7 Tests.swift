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

        static func earlier() throws(IETF.RFC.`9562`.Timestamp.Error) -> IETF.RFC.`9562`.Timestamp {
            try IETF.RFC.`9562`.Timestamp(unixMilliseconds: 1_700_000_000_000)
        }

        @Test
        func `Timestamp less by hand`() throws {
            let earlier = try Self.earlier()
            let later = try IETF.RFC.`9562`.Timestamp(unixMilliseconds: 1_700_000_000_001)
            Self.record("IETF.RFC.`9562`.Timestamp.<(_:_:)", expected: 0) {
                Benchmark.consume(earlier < later)
            }
        }

        @Test
        func `UUID v7 using by hand`() throws {
            let earlier = try Self.earlier()
            Self.record("IETF.RFC.`9562`.UUID.v7(timestamp:using:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`9562`.UUID.v7(timestamp: earlier, using: Zeros()))
            }
        }

        @Test
        func `UUID v7 fill random by hand`() throws {
            let earlier = try Self.earlier()
            Self.record("IETF.RFC.`9562`.UUID.v7(timestamp:fillRandom:)", expected: 0) {
                Benchmark.consume(
                    IETF.RFC.`9562`.UUID.v7(timestamp: earlier) { buffer in
                        unsafe buffer.initializeMemory(as: UInt8.self, repeating: 0)
                    }
                )
            }
        }

        @Test
        func `UUID v7 by hand`() throws {
            let earlier = try Self.earlier()
            Self.record("IETF.RFC.`9562`.UUID.v7(timestamp:)", expected: 0) {
                do { Benchmark.consume(try IETF.RFC.`9562`.UUID.v7(timestamp: earlier)) } catch {}
            }
        }
    }
#endif
