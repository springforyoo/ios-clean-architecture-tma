import ProjectDescription
import ProjectDescriptionHelpers

let project = Project.module(
    name: "Core",
    dependencies: [
        .project(target: "CoreNetwork", path: "Network")
    ]
)

