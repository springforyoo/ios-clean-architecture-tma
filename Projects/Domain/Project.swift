import ProjectDescription
import ProjectDescriptionHelpers

let project = Project.module(
    name: "Domain",
    dependencies: [
        .project(target: "DomainEntity", path: "Entity"),
        .project(target: "DomainRepository", path: "Repository"),
    ]
)
