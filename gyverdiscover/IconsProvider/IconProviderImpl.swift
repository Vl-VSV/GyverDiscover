//
//  IconProviderImpl.swift
//  gyverdiscover
//
//  Created by Vlad V on 05.09.2025.
//

import Foundation

final class IconProviderImpl: IconProvider {
	private var storage: [String: Icon] = [:]

	private let decoder: JSONDecoder

	init(
		decoder: JSONDecoder = JSONDecoder()
	) {
		self.decoder = decoder
	}

	func icon(for name: String) -> Icon? {
		if storage.isEmpty {
			loadIcons()
		}

		return storage[name]
	}

	private func loadIcons() {
		guard
			let url = Bundle.main.url(forResource: "icons", withExtension: "json")
		else {
			print("Icons pack not found.")
			return
		}

		do {
			let data = try Data(contentsOf: url)

			storage = try decoder.decode([String: Icon].self, from: data)
		} catch {
			print("Error loading icons: \(error)")
		}
	}
}
