import ProjectDescription

let project = Project(
    name: "Core",
    targets: [
        .target(
            name: "Core",
            destinations: .iOS,
            product: .staticFramework,
            bundleId: "dev.tuist.CleanArchitectureTMA.Core",
            sources: ["Sources/**"],
            dependencies: [
            ]
        ),
    ]
)
