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

			appDetails
		}
		.padding(.horizontal, 24)
		.padding(.top, 24)
		.padding(.bottom, 12)
		.background(Color(.systemBackground))
	}

	private var capsule: some View {
		Capsule()
			.fill(Color(.systemGray))
			.frame(width: 48, height: 6)
			.padding(.bottom, 8)
	}

	private var logo: some View {
		Image(systemName: "magnifyingglass")
			.resizable()
			.scaledToFit()
			.frame(width: 80, height: 80)
			.foregroundColor(.accentColor)
			.shadow(color: Color.accentColor.opacity(0.4), radius: 10, x: 0, y: 4)
			.padding(.bottom, 4)
	}

	private var titleSection: some View {
		VStack(spacing: 4) {
			Text("GyverDiscover")
				.font(.system(size: 34, weight: .bold, design: .rounded))
				.foregroundColor(.primary)

			Text("Поиск ESP8266/ESP32 устройств в локальной сети")
				.font(.subheadline)
				.foregroundColor(.secondary)
				.multilineTextAlignment(.center)
				.padding(.horizontal, 12)
		}
	}

	private var infoSection: some View {
		VStack(alignment: .leading, spacing: 12) {
			Text("Приложение позволяет автоматически находить устройства ESP8266 и ESP32 с библиотекой GyverDiscover через UDP-broadcast запрос в локальной сети.")
		}
		.font(.body)
		.foregroundColor(.primary)
		.padding()
		.background(Color(.secondarySystemBackground))
		.cornerRadius(16)
		.shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 4)
	}

	private var appDetails: some View {
		VStack(spacing: 4) {
			Text("Version 1.0")
			Text("© 2025 Vlad V.")
				.foregroundColor(.secondary)
		}
		.font(.footnote)
		.multilineTextAlignment(.center)
		.padding(.top, 12)
	}
}

#Preview {
	AboutView()
}
