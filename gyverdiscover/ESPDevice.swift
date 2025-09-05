//
//  ESPDevice.swift
//  gyverdiscover
//
//  Created by Vlad V on 03.09.2025.
//

import Foundation

struct ESPDevice: Codable, Identifiable {
	let id: UUID
	let name: String
	let icon: String
	let ip: String

	init(
		id: UUID = UUID(),
		name: String,
		icon: String,
		ip: String
	) {
		self.id = id
		self.name = name
		self.icon = icon
		self.ip = ip
	}
}

extension ESPDevice {
	var link: URL? {
		URL(string: "http://\(ip)/")
	}
}
