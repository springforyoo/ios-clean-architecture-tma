import ProjectDescription
import ProjectDescriptionHelpers

let project = Project.module(
    name: "DataDTO",
    dependencies: [
        .project(target: "Domain", path: "../../Domain"),
    ]
)
