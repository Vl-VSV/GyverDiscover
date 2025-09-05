//
//  MainView.swift
//  gyverdiscover
//
//  Created by Vlad V on 03.09.2025.
//

import SwiftUI

struct MainView: View {
	@StateObject private var coordinator = MainCoordinator()

	var body: some View {
		ScrollView {
			Section {
				scannedDevices
			} header: {
				Text("Найденные устройства")
					.font(.title)
					.fontWeight(.semibold)
			}
		}
		.overlay(alignment: .bottom) {
			searchButton
		}
		.toolbar {
			ToolbarItem {
				aboutApp
			}
		}
		.fullScreenCover(item: $coordinator.selectedDevice) { device in
			if let link = device.link {
				SafariWebView(url: link)
					.ignoresSafeArea()
			}
		}
		.sheet(isPresented: $coordinator.showAboutView) {
			AboutView()
		}
 	}

	private var searchButton: some View {
		Button {
			coordinator.search()
		} label: {
			HStack {
				if coordinator.status == .searching {
					ProgressView()
				} else {
					Image(systemName: "magnifyingglass")
				}

				Text("Сканировать устройства")
					.fontWeight(.semibold)
			}
			.padding(.horizontal, 24)
			.padding(.vertical, 12)
			.buttonStyle(.plain)
			.background {
				Capsule().stroke(style: .init(lineWidth: 2))
			}
			.disabled(coordinator.status == .searching)
		}
	}

	@ViewBuilder
	private var scannedDevices: some View {
		if coordinator.status == .finished && coordinator.devices.isEmpty {
			nothingFound
		} else {
			VStack {
				ForEach(coordinator.devices) {
					deviceCard($0)
				}
			}
			.frame(maxWidth: .infinity)
		}
	}

	private var nothingFound: some View {
		Text("Устройства не найдены")
			.font(.headline)
			.foregroundStyle(.secondary)
			.padding(32)
			.frame(maxWidth: .infinity, maxHeight: .infinity)
	}

	private func deviceCard(_ device: ESPDevice) -> some View {
		Button {
			coordinator.onDeviceTap(device)
		} label: {
			HStack(spacing: 0) {
				ZStack {
					Circle()
						.fill(.green.opacity(0.2))
						.frame(width: 52, height: 52)
					Image(systemName: "antenna.radiowaves.left.and.right")
						.foregroundColor(.green)
						.font(.title2)
				}
				.padding(.trailing, 14)

				VStack(alignment: .leading, spacing: 6) {
					Text(device.name)
						.font(.title3)
						.bold()

					Text(device.ip)
						.font(.caption)
						.foregroundColor(.secondary)
				}
				Spacer()
			}
			.padding()
			.background(
				RoundedRectangle(cornerRadius: 18, style: .continuous)
					.fill(Color(.systemBackground))
					.shadow(color: Color.primary.opacity(0.4), radius: 6, x: 0, y: 2)
			)
			.padding(.horizontal, 8)
			.padding(.vertical, 6)
		}
		.buttonStyle(.plain)
		.padding()
	}

	private var aboutApp: some View {
		Button {
			coordinator.showAboutView.toggle()
		} label: {
			Label("О программе", systemImage: "info.circle")
		}
	}

}

#Preview {
	NavigationView {
		MainView()
	}
}
