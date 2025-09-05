//
//  AboutView.swift
//  gyverdiscover
//
//  Created by Vlad V on 05.09.2025.
//

import SwiftUI

struct AboutView: View {
	var body: some View {
		VStack(spacing: 32) {
			capsule

			logo

			titleSection

			infoSection

			Spacer()

			linksSection

			appDetails
		}
		.padding()
		.background(Color(.systemBackground))
	}

	private var capsule: some View {
		Capsule()
			.fill(Color(.systemGray))
			.frame(width: 48, height: 4)
	}

	private var logo: some View {
		Image(systemName: "magnifyingglass")
			.resizable()
			.scaledToFit()
			.frame(width: 72, height: 72)
			.foregroundColor(.blue)
			.shadow(radius: 6)
			.padding(.top, 48)
	}

	private var titleSection: some View {
		VStack(spacing: 6) {
			Text("gyverdiscover")
				.font(.largeTitle).fontWeight(.heavy)
				.foregroundColor(.primary)
			Text("Локальный поиск и управление")
				.font(.headline).foregroundColor(.secondary)
		}
		.padding(.bottom, 8)
	}

	private var infoSection: some View {
		VStack(alignment: .leading, spacing: 10) {
			Text("Приложение автоматически находит и позволяет управлять устройствами ESP32/ESP8266 в локальной Wi-Fi сети. \n\nПоддерживаются библиотеки [Settings](https://github.com/GyverLibs/Settings) и [GyverHub](https://github.com/GyverLibs/GyverHub).")
		}
		.font(.body)
		.padding()
//		.background(.thinMaterial)
		.cornerRadius(14)
		.shadow(radius: 1)
	}

	private var linksSection: some View {
		HStack(spacing: 20) {
			Link("GitHub: Settings", destination: URL(string: "https://github.com/GyverLibs/Settings")!)
			Link("GitHub: GyverHub", destination: URL(string: "https://github.com/GyverLibs/GyverHub")!)
		}
		.font(.footnote)
		.padding(.vertical)
	}

	private var appDetails: some View {
		VStack(spacing: 4) {
			Text("Version 1.0")
			Text("© 2025 Vlad V.")
				.foregroundColor(.secondary)
		}
		.font(.caption)
		.multilineTextAlignment(.center)
		.padding(.bottom, 12)
	}
}

#Preview {
	AboutView()
}
