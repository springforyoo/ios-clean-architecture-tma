import ProjectDescription
import ProjectDescriptionHelpers

let project = Project.module(
    name: "DataRepository",
    dependencies: [
        .project(target: "DataDTO", path: "../DTO"),
        .project(target: "Domain", path: "../../Domain"),
        .project(target: "Core", path: "../../Core"),
    ]
)
