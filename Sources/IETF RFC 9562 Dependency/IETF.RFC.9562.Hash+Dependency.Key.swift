#if Dependency && canImport(CryptoKit)
    public import Dependency
    public import IETF_RFC_9562
    internal import CryptoKit

    extension IETF.RFC.`9562`.Hash: Dependency.Key {
        public typealias Value = IETF.RFC.`9562`.Hash

        public static var liveValue: IETF.RFC.`9562`.Hash {
            IETF.RFC.`9562`.Hash(
                md5: { data in
                    var hasher = Insecure.MD5()
                    data.withUnsafeBufferPointer {
                        unsafe hasher.update(bufferPointer: UnsafeRawBufferPointer($0))
                    }
                    return InlineArray(leading: hasher.finalize())
                },
                sha1: { data in
                    var hasher = Insecure.SHA1()
                    data.withUnsafeBufferPointer {
                        unsafe hasher.update(bufferPointer: UnsafeRawBufferPointer($0))
                    }
                    return InlineArray(leading: hasher.finalize())
                }
            )
        }

        public static var testValue: IETF.RFC.`9562`.Hash {
            IETF.RFC.`9562`.Hash(
                md5: { data in InlineArray(leading: data) },
                sha1: { data in InlineArray(leading: data) }
            )
        }
    }

    extension InlineArray where Element == UInt8 {

        fileprivate init(leading bytes: some Swift.Sequence<UInt8>) {
            self.init(repeating: 0)
            for (index, byte) in zip(indices, bytes) {
                self[index] = byte
            }
        }
    }
#endif
