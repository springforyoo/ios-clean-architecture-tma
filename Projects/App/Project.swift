import ProjectDescription

let project = Project(
    name: "CleanArchitectureTMA",
    targets: [
        .target(
            name: "CleanArchitectureTMA",
            destinations: .iOS,
            product: .app,
            bundleId: "dev.tuist.CleanArchitectureTMA",
            infoPlist: .extendingDefault(
                with: [
                    "UILaunchScreen": [
                        "UIColorName": "",
                        "UIImageName": "",
                    ],
                ]
            ),
            buildableFolders: [
                "CleanArchitectureTMA/Sources",
                "CleanArchitectureTMA/Resources",
            ],
            dependencies: [
                .external(name: "ComposableArchitecture"),
                .project(target: "Domain", path: "../Domain"),
            ]
        ),
        .target(
            name: "CleanArchitectureTMATests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.tuist.CleanArchitectureTMATests",
            infoPlist: .default,
            buildableFolders: [
                "CleanArchitectureTMA/Tests"
            ],
            dependencies: [.target(name: "CleanArchitectureTMA")]
        ),
    ]
)
