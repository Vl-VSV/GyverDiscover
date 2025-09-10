//
//  MainCoordinator.swift
//  gyverdiscover
//
//  Created by Vlad V on 03.09.2025.
//

import SwiftUI

final class MainCoordinator: ObservableObject {
	@Published var status: SearchStatus = .initial
	@Published var devices: [ESPDevice] = []

	@Published var selectedDevice: ESPDevice?

	@Published var showAboutView = false

	private let searcher: ESPSearcher
	private let cacher: ESPCacher
	private let iconProvider: IconProvider

	init(
		searcher: ESPSearcher = UDPBroadcastSearcher(),
		cacher: ESPCacher = ESPCacherImpl(),
		iconProvder: IconProvider = IconProviderImpl()
	) {
		self.searcher = searcher
		self.cacher = cacher
		self.iconProvider = iconProvder

		loadCachedDevices()
	}

	func search() {
		devices.removeAll()

		status = .searching

		Task { @MainActor in
			do {
				devices = try await searcher.discover()
			} catch {
				print("Error discovering devices: \(error)")
			}

			status = .finished
			saveDevices()
		}
	}

	func onDeviceTap(_ device: ESPDevice) {
		selectedDevice = device
	}

	func getDeviceIcon(_ device: ESPDevice) -> Icon? {
		iconProvider.icon(for: device.icon)
	}

	private func loadCachedDevices() {
		do {
			devices = try cacher.loadDevices()
		} catch {
			print("Error loading cached devices: \(error)")
		}
	}

	private func saveDevices() {
		do {
			try cacher.saveDevices(devices)
		} catch {
			print("Error saving devices: \(error)")
		}
	}
}

extension MainCoordinator {
	enum SearchStatus: Equatable {
		case initial
		case searching
		case finished
	}
}
