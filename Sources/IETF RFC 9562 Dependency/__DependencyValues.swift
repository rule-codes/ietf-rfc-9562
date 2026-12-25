#if Dependency
    public import Dependency

    extension __Dependency.Values {

        public var uuid: IETF.RFC.`9562`.UUID.Generator {
            get { self[IETF.RFC.`9562`.UUID.Generator.self] }
            set { self[IETF.RFC.`9562`.UUID.Generator.self] = newValue }
        }
    }
#endif
