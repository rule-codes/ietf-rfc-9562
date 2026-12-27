extension IETF.RFC.`9562`.UUID {

    public static let dns = Self(
        bytes: (
            0x6b, 0xa7, 0xb8, 0x10,
            0x9d, 0xad, 0x11, 0xd1,
            0x80, 0xb4, 0x00, 0xc0,
            0x4f, 0xd4, 0x30, 0xc8
        )
    )

    public static let url = Self(
        bytes: (
            0x6b, 0xa7, 0xb8, 0x11,
            0x9d, 0xad, 0x11, 0xd1,
            0x80, 0xb4, 0x00, 0xc0,
            0x4f, 0xd4, 0x30, 0xc8
        )
    )

    public static let oid = Self(
        bytes: (
            0x6b, 0xa7, 0xb8, 0x12,
            0x9d, 0xad, 0x11, 0xd1,
            0x80, 0xb4, 0x00, 0xc0,
            0x4f, 0xd4, 0x30, 0xc8
        )
    )

    public static let x500 = Self(
        bytes: (
            0x6b, 0xa7, 0xb8, 0x14,
            0x9d, 0xad, 0x11, 0xd1,
            0x80, 0xb4, 0x00, 0xc0,
            0x4f, 0xd4, 0x30, 0xc8
        )
    )
}

extension IETF.RFC.`9562`.UUID {

    public static func v3<H: IETF.RFC.`9562`.HashProvider>(
        namespace: Self,
        name: String,
        using hashProvider: H
    ) -> Self {
        v3(namespace: namespace, nameBytes: Array(name.utf8), using: hashProvider)
    }

    public static func v3<H: IETF.RFC.`9562`.HashProvider>(
        namespace: Self,
        nameBytes: [UInt8],
        using hashProvider: H
    ) -> Self {

        var data = namespace.byteArray
        data.append(contentsOf: nameBytes)

        let hash = hashProvider.md5(data)

        return Self(
            bytes: (
                hash[0], hash[1], hash[2], hash[3],
                hash[4], hash[5], hash[6], hash[7],
                hash[8], hash[9], hash[10], hash[11],
                hash[12], hash[13], hash[14], hash[15]
            )
        )
        .stamped(.v3)
    }
}

extension IETF.RFC.`9562`.UUID {

    public static func v5<H: IETF.RFC.`9562`.HashProvider>(
        namespace: Self,
        name: String,
        using hashProvider: H
    ) -> Self {
        v5(namespace: namespace, nameBytes: Array(name.utf8), using: hashProvider)
    }

    public static func v5<H: IETF.RFC.`9562`.HashProvider>(
        namespace: Self,
        nameBytes: [UInt8],
        using hashProvider: H
    ) -> Self {

        var data = namespace.byteArray
        data.append(contentsOf: nameBytes)

        let hash = hashProvider.sha1(data)

        return Self(
            bytes: (
                hash[0], hash[1], hash[2], hash[3],
                hash[4], hash[5], hash[6], hash[7],
                hash[8], hash[9], hash[10], hash[11],
                hash[12], hash[13], hash[14], hash[15]
            )
        )
        .stamped(.v5)
    }
}

extension IETF.RFC.`9562`.UUID {

    public static func v4<R: IETF.RFC.`9562`.RandomProvider>(
        using random: R
    ) throws(R.RandomError) -> Self {
        try unsafe v4 { buffer throws(R.RandomError) in
            try unsafe random.fill(buffer)
        }
    }

    @unsafe
    public static func v4<E: Swift::Error>(
        fillRandom: (UnsafeMutableRawBufferPointer) throws(E) -> Void
    ) throws(E) -> Self {
        var uuid = Self.nil
        try unsafe uuid.withUnsafeMutableBytes(fillRandom)
        return uuid.stamped(.v4)
    }
}

extension IETF.RFC.`9562`.UUID {

    public static func v7<R: IETF.RFC.`9562`.RandomProvider>(
        timestamp: IETF.RFC.`9562`.Timestamp,
        using random: R
    ) throws(R.RandomError) -> Self {
        try unsafe v7(timestamp: timestamp) { buffer throws(R.RandomError) in
            try unsafe random.fill(buffer)
        }
    }

    @unsafe
    public static func v7<E: Swift::Error>(
        timestamp: IETF.RFC.`9562`.Timestamp,
        fillRandom: (UnsafeMutableRawBufferPointer) throws(E) -> Void
    ) throws(E) -> Self {
        var random:
            (
                UInt8, UInt8, UInt8, UInt8, UInt8,
                UInt8, UInt8, UInt8, UInt8, UInt8
            ) = (0, 0, 0, 0, 0, 0, 0, 0, 0, 0)
        try Swift::withUnsafeMutableBytes(of: &random, fillRandom)

        let unixMilliseconds = timestamp.unixMilliseconds

        return Self(
            bytes: (
                UInt8(truncatingIfNeeded: unixMilliseconds >> 40),
                UInt8(truncatingIfNeeded: unixMilliseconds >> 32),
                UInt8(truncatingIfNeeded: unixMilliseconds >> 24),
                UInt8(truncatingIfNeeded: unixMilliseconds >> 16),
                UInt8(truncatingIfNeeded: unixMilliseconds >> 8),
                UInt8(truncatingIfNeeded: unixMilliseconds),
                random.0, random.1, random.2, random.3, random.4,
                random.5, random.6, random.7, random.8, random.9
            )
        )
        .stamped(.v7)
    }
}

extension IETF.RFC.`9562`.UUID {

    public static func v8(
        customBytes: (
            UInt8, UInt8, UInt8, UInt8,
            UInt8, UInt8, UInt8, UInt8,
            UInt8, UInt8, UInt8, UInt8,
            UInt8, UInt8, UInt8, UInt8
        )
    ) -> Self {
        Self(bytes: customBytes).stamped(.v8)
    }
}

extension IETF.RFC.`9562`.UUID {

    private func stamped(_ version: IETF.RFC.`9562`.Version) -> Self {
        var uuid = self
        uuid.bytes.6 = (bytes.6 & 0x0F) | version.rawValue << 4
        uuid.bytes.8 = (bytes.8 & 0x3F) | 0x80
        return uuid
    }
}
