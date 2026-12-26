#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_9562
    import Testing

    extension Allocations {
        static let sixteen = [UInt8](repeating: 7, count: 16)
        static let twenty = [UInt8](repeating: 7, count: 20)
        static let name: [UInt8] = [0x78]
        static let hash = IETF.RFC.`9562`.Hash(md5: { _ in sixteen }, sha1: { _ in twenty })

        // CEILING: The hash reads one array: the 16 bytes of the namespace, whose spare room takes this name.
        @Test
        func `UUID v3 name bytes by hand`() {
            Self.record("IETF.RFC.`9562`.UUID.v3(namespace:nameBytes:using:)", expected: 1) {
                Benchmark.consume(IETF.RFC.`9562`.UUID.v3(namespace: .dns, nameBytes: Self.name, using: Self.hash))
            }
        }

        // CEILING: As for the name's bytes, and one array for the UTF-8 of the name.
        @Test
        func `UUID v3 name by hand`() {
            Self.record("IETF.RFC.`9562`.UUID.v3(namespace:name:using:)", expected: 2) {
                Benchmark.consume(IETF.RFC.`9562`.UUID.v3(namespace: .dns, name: "x", using: Self.hash))
            }
        }

        // CEILING: The hash reads one array: the 16 bytes of the namespace, whose spare room takes this name.
        @Test
        func `UUID v5 name bytes by hand`() {
            Self.record("IETF.RFC.`9562`.UUID.v5(namespace:nameBytes:using:)", expected: 1) {
                Benchmark.consume(IETF.RFC.`9562`.UUID.v5(namespace: .dns, nameBytes: Self.name, using: Self.hash))
            }
        }

        // CEILING: As for the name's bytes, and one array for the UTF-8 of the name.
        @Test
        func `UUID v5 name by hand`() {
            Self.record("IETF.RFC.`9562`.UUID.v5(namespace:name:using:)", expected: 2) {
                Benchmark.consume(IETF.RFC.`9562`.UUID.v5(namespace: .dns, name: "x", using: Self.hash))
            }
        }

        @Test
        func `Random fill by hand`() {
            let random = unsafe IETF.RFC.`9562`.Random { buffer in
                unsafe buffer.initializeMemory(as: UInt8.self, repeating: 7)
            }
            let buffer = UnsafeMutableRawBufferPointer.allocate(byteCount: 16, alignment: 1)
            defer { unsafe buffer.deallocate() }
            Self.record("IETF.RFC.`9562`.Random.fill(_:)", expected: 0) {
                do { try unsafe random.fill(buffer) } catch {}
                Benchmark.consume(unsafe buffer[0])
            }
        }
    }
#endif
