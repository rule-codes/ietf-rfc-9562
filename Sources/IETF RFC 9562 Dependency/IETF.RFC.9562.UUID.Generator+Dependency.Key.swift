#if Dependency
    public import Dependency
    import IETF_RFC_9562

    extension IETF.RFC.`9562`.UUID.Generator: Dependency.Key {

        public static var liveValue: Self {
            Self { .random() }
        }

        public static var testValue: Self {
            sequences.generator(for: __DependencyContext.root)
        }

        private static let sequences = Sequences()
    }
#endif
