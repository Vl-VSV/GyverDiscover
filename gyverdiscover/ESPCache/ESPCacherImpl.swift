//
//  ESPCacherImpl.swift
//  gyverdiscover
//
//  Created by Vlad V on 03.09.2025.
//

import Foundation

final class ESPCacherImpl: ESPCacher {
	private static let devicesKey = "devices"

	private let decoder = JSONDecoder()
	private let encoder = JSONEncoder()

	func saveDevices(_ devices: [ESPDevice]) throws {
		let data = try encoder.encode(devices)

		UserDefaults.standard.set(data, forKey: Self.devicesKey)
	}

	func loadDevices() throws -> [ESPDevice] {
		guard let data = UserDefaults.standard.data(forKey: Self.devicesKey) else {
			return []
		}

		let devices = try decoder.decode([ESPDevice].self, from: data)
		return devices
	}
}
