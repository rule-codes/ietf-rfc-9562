import IETF_RFC_9562
import IETF_RFC_9562_Test_Support
import Testing

private struct Known: IETF.RFC.`9562`.HashProvider {
    var first: UInt8 = 0x90

    func md5(_ data: [UInt8]) -> InlineArray<16, UInt8> {
        var digest: InlineArray<16, UInt8> = [
            0x90, 0x01, 0x50, 0x98, 0x3c, 0xd2, 0x4f, 0xb0, 0xd6, 0x96, 0x3f, 0x7d, 0x28, 0xe1, 0x7f, 0x72,
        ]
        digest[0] = first
        return digest
    }

    func sha1(_ data: [UInt8]) -> InlineArray<20, UInt8> {
        [
            0xa9, 0x99, 0x3e, 0x36, 0x47, 0x06, 0x81, 0x6a, 0xba, 0x3e,
            0x25, 0x71, 0x78, 0x50, 0xc2, 0x6c, 0x9c, 0xd0, 0xd8, 0x9d,
        ]
    }
}

private struct Counting: IETF.RFC.`9562`.RandomProvider {
    var shortfall = 0

    @unsafe
    func fill(_ buffer: UnsafeMutableRawBufferPointer) {
        for index in 0..<(buffer.count - shortfall) {
            unsafe buffer[index] = UInt8(truncatingIfNeeded: index + 1)
        }
    }
}

@Suite struct `IETF.RFC.9562.Laws Tests` {
    @Test func `a hash provider gives the published digests`() {
        #expect(IETF.RFC.`9562`.Laws.digests(Known()))
        #expect(!IETF.RFC.`9562`.Laws.digests(Known(first: 0)))
    }

    @Test func `a random provider fills the whole buffer`() {
        #expect(IETF.RFC.`9562`.Laws.fills(Counting()))
        #expect(!IETF.RFC.`9562`.Laws.fills(Counting(shortfall: 1)))
    }
}
