#if Coder
    import Coder
    import IETF_RFC_9562
    import Testing

    @Suite struct `IETF.RFC.9562.UUID+Coder.Textual Tests` {

        @Test func `a UUID is coded as its hyphenated text in small letters`() throws {
            let coded = try IETF.RFC.`9562`.UUID(coded: "F81D4FAE-7DEC-11D0-A765-00A0C91E6BF6").coded
            #expect(coded == "f81d4fae-7dec-11d0-a765-00a0c91e6bf6")
        }

        @Test func `another text is refused`() {
            #expect(throws: Coder::Coder.Refusal(expected: "RFC 9562 UUID", found: #""f81d4fae""#)) { try IETF.RFC.`9562`.UUID(coded: "f81d4fae") }
        }
    }
#endif
