// swift-tools-version:5.2

import PackageDescription

let package = Package(
	name: "SwiftCheck",
	platforms: [
		.iOS(.v13),
		.macOS(.v10_15),
		.tvOS(.v13),
		.watchOS(.v6),
	],
	products: [
		.library(
			name: "SwiftCheck",
			targets: ["SwiftCheck"]),
	],
	dependencies: [
		.package(url: "https://github.com/llvm-swift/FileCheck.git", from: "0.1.0"),
		.package(url: "https://github.com/pointfreeco/xctest-dynamic-overlay.git", from: "1.8.0")
	],
	targets: [
		.target(
			name: "SwiftCheck",
			dependencies: [
				.product(name: "IssueReporting", package: "xctest-dynamic-overlay")
			]
		),
		.testTarget(
			name: "SwiftCheckTests",
			dependencies: ["SwiftCheck", "FileCheck"]),
	]
)

