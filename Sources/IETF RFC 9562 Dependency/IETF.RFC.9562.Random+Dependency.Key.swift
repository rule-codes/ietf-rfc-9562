#if Dependency
    public import Dependency
    public import IETF_RFC_9562

    extension IETF.RFC.`9562`.Random: Dependency.Key {
        public typealias Value = IETF.RFC.`9562`.Random

        public static var liveValue: IETF.RFC.`9562`.Random {
            unsafe IETF.RFC.`9562`.Random { _ throws(Error) in
                throw .unbound
            }
        }

        public static var testValue: IETF.RFC.`9562`.Random {
            unsafe IETF.RFC.`9562`.Random { buffer in
                for i in buffer.indices {
                    unsafe buffer[i] = UInt8(truncatingIfNeeded: i)
                }
            }
        }
    }
#endif
