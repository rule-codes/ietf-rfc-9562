#if Dependency
    internal import Dependency
    internal import Synchronization

    extension IETF.RFC.`9562`.UUID.Generator {

        internal final class Sequences: Sendable {

            // SAFETY: the dependency lookup that reaches the generators per root is synchronous, so an actor cannot hold them; a Mutex owns the list.
            private let entries = Mutex<[Entry]>([])
        }
    }

    extension IETF.RFC.`9562`.UUID.Generator.Sequences {

        fileprivate struct Entry: Sendable {
            #if hasFeature(Embedded)
                let root: __DependencyContext.Root?
            #else
                weak let root: __DependencyContext.Root?
            #endif
            let generator: IETF.RFC.`9562`.UUID.Generator
        }

        internal func generator(for root: __DependencyContext.Root) -> IETF.RFC.`9562`.UUID.Generator {
            entries.withLock { entries in
                if let entry = entries.first(where: { $0.root === root }) {
                    return entry.generator
                }
                entries.removeAll { $0.root == nil }
                let generator = IETF.RFC.`9562`.UUID.Generator.incrementing
                entries.append(Entry(root: root, generator: generator))
                return generator
            }
        }
    }
#endif
