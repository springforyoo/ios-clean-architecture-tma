import ProjectDescription

let project = Project(
    name: "Domain",
    targets: [
        .target(
            name: "Domain",
            destinations: .iOS,
            product: .staticFramework,
            bundleId: "dev.tuist.CleanArchitectureTMA.Domain",
            sources: ["Sources/**"],
            dependencies: []
        ),
    ]
)
