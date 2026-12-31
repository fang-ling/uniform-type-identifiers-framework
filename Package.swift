// swift-tools-version: 6.2

//===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===//
//
//  Package.swift
//  uniform-type-identifiers-framework
//
//  Created by Fang Ling on 2026/12/31.
//
//  This source file is part of the UniformTypeIdentifiersFramework open source project
//
//  Copyright (c) 2026 Fang Ling <fangling@fangl.ing>
//  Licensed under Apache License v2.0
//
//  See LICENSE for license information
//
//  SPDX-License-Identifier: Apache-2.0
//
//===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===//

import PackageDescription

let package = Package(
  name: "uniform-type-identifiers-framework",
  products: [
    .library(name: "UniformTypeIdentifiersFramework", targets: ["UniformTypeIdentifiersFramework"])
  ],
  dependencies: [
    .package(path: "../c-framework")
  ],
  targets: [
    .target(
      name: "UniformTypeIdentifiersFramework",
      dependencies: [
        .product(name: "CFramework", package: "c-framework")
      ],
      publicHeadersPath: "Includes"
    )
  ]
)
