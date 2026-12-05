import Dependency
public import IETF_RFC_4122

extension IETF.RFC.`9562`.UUID {

    public static func v7(
        timestamp: IETF.RFC.`9562`.Timestamp
    ) throws(IETF.RFC.`4122`.Random.Error) -> Self {
        try v7(
            timestamp: timestamp,
            using: Dependency.Scope.current[IETF.RFC.`4122`.Random.self]
        )
    }
}
