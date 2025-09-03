//
//  ESPSearcher.swift
//  GyverSettings
//
//  Created by Vlad V on 22.08.2025.
//

protocol ESPSearcher {
	/// Найти все девайсы в локальной сети
	func discover() async throws(ESPSearcherError) -> [ESPDevice]
}
