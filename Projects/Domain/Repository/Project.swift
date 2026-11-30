import ProjectDescription
import ProjectDescriptionHelpers

let project = Project.module(
    name: "DomainRepository",
    dependencies: [
        .project(target: "DomainEntity", path: "../Entity"),
    ]
)
