import Testing

@testable import IETF_RFC_9562

@Suite
struct `IETF.RFC.9562.UUID Conveniences Tests` {

    let hash = IETF.RFC.`9562`.Hash(
        md5: { _ in InlineArray { UInt8($0) } },
        sha1: { _ in InlineArray { UInt8($0) } }
    )

    @Test
    func `v3 takes its bytes from the given MD5 and sets version 3`() {
        let uuid = IETF.RFC.`9562`.UUID.v3(namespace: .dns, name: "x", using: hash)
        #expect(uuid.description == "00010203-0405-3607-8809-0a0b0c0d0e0f")
    }

    @Test
    func `v5 takes its bytes from the given SHA-1 and sets version 5`() {
        let uuid = IETF.RFC.`9562`.UUID.v5(namespace: .dns, name: "x", using: hash)
        #expect(uuid.description == "00010203-0405-5607-8809-0a0b0c0d0e0f")
    }

    @Test
    func `Setting a byte changes that byte alone`() throws {
        var uuid = try IETF.RFC.`9562`.UUID("00000000-0000-0000-0000-000000000000")
        uuid.bytes.3 = 0xab
        #expect(uuid.description == "000000ab-0000-0000-0000-000000000000")
    }

    @Test
    func `Converts to a string and to bytes`() throws {
        let uuid = try IETF.RFC.`9562`.UUID("550e8400-e29b-41d4-a716-446655440000")
        #expect(String(uuid) == "550e8400-e29b-41d4-a716-446655440000")
        #expect([UInt8](uuid) == uuid.byteArray)
    }

    @Test
    func `Gives its bytes to a buffer and takes changes back`() throws {
        var uuid = try IETF.RFC.`9562`.UUID("550e8400-e29b-41d4-a716-446655440000")
        let first = unsafe uuid.withUnsafeBytes { buffer in unsafe buffer[0] }
        #expect(first == 0x55)
        unsafe uuid.withUnsafeMutableBytes { buffer in unsafe buffer[0] = 0x66 }
        #expect(uuid.bytes.0 == 0x66)
    }

    struct Refusal: Swift.Error, Equatable {}

    struct Refusing: IETF.RFC.`9562`.RandomProvider {
        func fill(_ buffer: UnsafeMutableRawBufferPointer) throws(Refusal) { throw Refusal() }
    }

    @Test
    func `v4 fails with the error of its random source`() {
        #expect(throws: Refusal()) { try IETF.RFC.`9562`.UUID.v4(using: Refusing()) }
        #expect(throws: Refusal()) {
            try unsafe IETF.RFC.`9562`.UUID.v4 { _ throws(Refusal) in throw Refusal() }
        }
    }

    @Test
    func `v7 fails with the error of its random source`() throws {
        let timestamp = try IETF.RFC.`9562`.Timestamp(unixMilliseconds: 1)
        #expect(throws: Refusal()) { try IETF.RFC.`9562`.UUID.v7(timestamp: timestamp, using: Refusing()) }
        #expect(throws: Refusal()) {
            try unsafe IETF.RFC.`9562`.UUID.v7(timestamp: timestamp) { _ throws(Refusal) in throw Refusal() }
        }
    }

    @Test
    func `v7 puts the time in six bytes and ten random bytes after it`() throws {
        let timestamp = try IETF.RFC.`9562`.Timestamp(unixMilliseconds: 0x0102_0304_0506)
        let uuid = unsafe IETF.RFC.`9562`.UUID.v7(timestamp: timestamp) { buffer in
            for index in buffer.indices { unsafe buffer[index] = 0xA0 + UInt8(index) }
        }
        #expect(uuid.description == "01020304-0506-70a1-a2a3-a4a5a6a7a8a9")
    }
}
