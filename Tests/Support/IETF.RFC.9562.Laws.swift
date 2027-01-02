public import IETF_RFC_9562

extension IETF.RFC.`9562` {
    public enum Laws {}
}

extension IETF.RFC.`9562`.Laws {
    public static func digests<H: IETF.RFC.`9562`.HashProvider>(_ provider: H) -> Bool {
        let message: [UInt8] = [0x61, 0x62, 0x63]
        let md5: [UInt8] = [
            0x90, 0x01, 0x50, 0x98, 0x3c, 0xd2, 0x4f, 0xb0, 0xd6, 0x96, 0x3f, 0x7d, 0x28, 0xe1, 0x7f, 0x72,
        ]
        let sha1: [UInt8] = [
            0xa9, 0x99, 0x3e, 0x36, 0x47, 0x06, 0x81, 0x6a, 0xba, 0x3e,
            0x25, 0x71, 0x78, 0x50, 0xc2, 0x6c, 0x9c, 0xd0, 0xd8, 0x9d,
        ]
        let first = provider.md5(message)
        let second = provider.sha1(message)
        return md5.indices.allSatisfy { first[$0] == md5[$0] } && sha1.indices.allSatisfy { second[$0] == sha1[$0] }
    }

    public static func fills<R: IETF.RFC.`9562`.RandomProvider>(_ provider: R) throws(R.RandomError) -> Bool {
        let count = 32
        let storage = UnsafeMutableRawBufferPointer.allocate(byteCount: count + 2, alignment: 1)
        defer { unsafe storage.deallocate() }
        var written = [Bool](repeating: false, count: count)
        for round in 0..<16 {
            let sentinel: UInt8 = round.isMultiple(of: 2) ? 0x00 : 0xFF
            unsafe storage.initializeMemory(as: UInt8.self, repeating: sentinel)
            try unsafe provider.fill(UnsafeMutableRawBufferPointer(rebasing: storage[1..<(count + 1)]))
            guard unsafe storage[0] == sentinel, unsafe storage[count + 1] == sentinel else { return false }
            for index in 0..<count where unsafe storage[index + 1] != sentinel {
                written[index] = true
            }
        }
        return !written.contains(false)
    }
}
