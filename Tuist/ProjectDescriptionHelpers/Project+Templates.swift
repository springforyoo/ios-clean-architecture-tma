import ProjectDescription

extension Project {
  public static func module(name: String, dependencies: [TargetDependency] = []) -> Project {
    return Project(
        name: name,
        targets: [
            .target(
                name: name,
                destinations: .iOS,
                product: .staticFramework,
                bundleId: "dev.tuist.CleanArchitectureTMA.\(name)",
                sources: ["Sources/**"],
                dependencies: dependencies
            ),
        ]
    )
  }
}
