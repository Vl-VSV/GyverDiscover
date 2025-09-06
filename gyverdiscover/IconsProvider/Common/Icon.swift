//
//  Icon.swift
//  gyverdiscover
//
//  Created by Vlad V on 05.09.2025.
//


struct Icon {
	let type: IconType
	let unicode: String
}


extension Icon {
	var unicodeScalar: String {
		guard let value = UInt32(unicode, radix: 16),
			  let scalar = UnicodeScalar(value) else {
			return "?"
		}

		return String(scalar)
	}
}

extension Icon: Decodable {
	private enum CodingKeys: String, CodingKey {
		case styles
		case unicode
	}

	init(from decoder: any Decoder) throws {
		let container = try decoder.container(keyedBy: CodingKeys.self)

		unicode = try container.decode(String.self, forKey: .unicode)

		let styles = try container.decode( [String].self, forKey: .styles)

		guard
			let style = styles.first,
			let type = IconType(rawValue: style)
		else {
			throw DecodingError.dataCorruptedError(
				forKey: .styles,
				in: container,
				debugDescription: "Invalid icon style"
			)
		}

		self.type = type
	}
}
