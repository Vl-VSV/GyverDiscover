//
//  UDPBroadcastSearcher.swift
//  GyverSettings
//
//  Created by Vlad V on 29.08.2025.
//


import Foundation

final class UDPBroadcastSearcher: ESPSearcher {
	private static let port: UInt16 = 1024
	private static let broadcastMessage = "gyver-discover"
	private static let searchingDuration: TimeInterval = 5

	private var sockfd: Int32 = -1
	private var isSearching = false

	func discover() async throws(ESPSearcherError) -> [ESPDevice] {
		isSearching = true

		do {
			try createAndBindSocket()
			try makeSocketNonBlocking()
			try sendBroadcast()

			var foundDevices: [ESPDevice] = []

			try await listenResponses {
				foundDevices.append($0)
			}

			cleanup()

			return foundDevices
		} catch {
			cleanup()

			throw error
		}
	}

	private func createAndBindSocket() throws(ESPSearcherError) {
		sockfd = socket(AF_INET, SOCK_DGRAM, IPPROTO_UDP)

		guard sockfd > 0 else {
			throw ESPSearcherError.failedToConfigure
		}

		var enable: Int32 = 1

		setsockopt(
			sockfd,
			SOL_SOCKET,
			SO_BROADCAST,
			&enable,
			socklen_t(MemoryLayout<Int32>.size)
		)

		var addr = sockaddr_in(
			sin_len: __uint8_t(MemoryLayout<sockaddr_in>.stride),
			sin_family: sa_family_t(AF_INET),
			sin_port: Self.port.bigEndian,
			sin_addr: in_addr(s_addr: INADDR_ANY.bigEndian),
			sin_zero: (0,0,0,0,0,0,0,0)
		)

		let bindResult = withUnsafePointer(to: &addr) {
			$0.withMemoryRebound(to: sockaddr.self, capacity: 1) { sa in
				bind(sockfd, sa, socklen_t(MemoryLayout<sockaddr_in>.stride))
			}
		}

		guard bindResult >= 0 else {
			throw ESPSearcherError.failedToConfigure
		}
	}

	private func makeSocketNonBlocking() throws(ESPSearcherError) {
		let flags = fcntl(sockfd, F_GETFL, 0)
		guard flags >= 0 else {
			throw ESPSearcherError.failedToConfigure
		}
		guard fcntl(sockfd, F_SETFL, flags | O_NONBLOCK) >= 0 else {
			throw ESPSearcherError.failedToConfigure
		}
	}

	private func sendBroadcast() throws(ESPSearcherError) {
		var bcast = sockaddr_in(
			sin_len: __uint8_t(MemoryLayout<sockaddr_in>.stride),
			sin_family: sa_family_t(AF_INET),
			sin_port: Self.port.bigEndian,
			sin_addr: in_addr(s_addr: inet_addr("255.255.255.255")),
			sin_zero: (0,0,0,0,0,0,0,0)
		)

		let msgData = Self.broadcastMessage.utf8Data

		let sendResult = msgData.withUnsafeBytes { ptr in
			withUnsafePointer(to: &bcast) {
				$0.withMemoryRebound(to: sockaddr.self, capacity: 1) { sa in
					sendto(sockfd, ptr.baseAddress, ptr.count, 0, sa, socklen_t(MemoryLayout<sockaddr_in>.stride))
				}
			}
		}

		guard sendResult >= 0 else {
			throw ESPSearcherError.failedToConfigure
		}
	}

	private func listenResponses(
		onDiscover: @escaping (ESPDevice) -> Void
	) async throws(ESPSearcherError) {
		var buf = [UInt8](repeating: 0, count: 1024)

		let deadline = Date().addingTimeInterval(Self.searchingDuration)

		while isSearching && Date() < deadline {
			var srcAddr = sockaddr_storage()
			var addrLen: socklen_t = socklen_t(MemoryLayout<sockaddr_storage>.size)

			let recvBytes = withUnsafeMutablePointer(to: &srcAddr) { sa in
				sa.withMemoryRebound(to: sockaddr.self, capacity: 1) { saddr in
					recvfrom(sockfd, &buf, buf.count, 0, saddr, &addrLen)
				}
			}

			if recvBytes > 0 {
				let data = Data(buf.prefix(Int(recvBytes)))
				if let device = parseDeviceResponse(data, srcAddr: srcAddr) {
					await MainActor.run {
						onDiscover(device)
					}
				}
			} else if errno == EAGAIN || errno == EWOULDBLOCK {
				try? await Task.sleep(nanoseconds: 100_000_000)
			} else {
				throw ESPSearcherError.failedToConfigure
			}
		}
	}

	private func parseDeviceResponse(_ data: Data, srcAddr: sockaddr_storage) -> ESPDevice? {
		var ipString: String?

		if srcAddr.ss_family == sa_family_t(AF_INET) {
			var addr4 = withUnsafePointer(to: srcAddr) { ptr in
				ptr.withMemoryRebound(to: sockaddr_in.self, capacity: 1) { $0.pointee }
			}
			var buffer = [CChar](repeating: 0, count: Int(INET_ADDRSTRLEN))
			inet_ntop(AF_INET, &addr4.sin_addr, &buffer, socklen_t(INET_ADDRSTRLEN))
			ipString = String(cString: buffer)
		}

		let info = String(decoding: data, as: UTF8.self)
			.split(separator: "@")
			.map(String.init)

		guard
			info.count == 2,
			let ipString
		else {
			return nil
		}

		return ESPDevice(
			name: info[0],
			icon: info[1],
			ip: ipString
		)
	}

	private func cleanup() {
		if sockfd > 0 {
			close(sockfd)
			sockfd = -1
		}

		isSearching = false
	}
}
