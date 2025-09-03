//
//  ESPCacher.swift
//  gyverdiscover
//
//  Created by Vlad V on 03.09.2025.
//

protocol ESPCacher {
	func saveDevices(_ devices: [ESPDevice]) throws

	func loadDevices() throws -> [ESPDevice]
}
