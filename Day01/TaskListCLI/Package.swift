// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "TaskListCLI",
    products: [
        .executable(name: "TaskListCLI", targets: ["TaskListCLI"]),
    ],
    targets: [
        .executableTarget(
            name: "TaskListCLI"
        ),
        .testTarget(
            name: "TaskListCLITests",
            dependencies: ["TaskListCLI"]
        ),
    ]
)
