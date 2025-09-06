//
//  IconType.swift
//  gyverdiscover
//
//  Created by Vlad V on 05.09.2025.
//

import SwiftUI

enum IconType: String {
	case brands
	case regular
	case solid
}

extension IconType {
	var font: Font {
		switch self {
		case .brands:
			.custom("FontAwesome7Brands-Regular", size: 28)
		case .regular:
			.custom("FontAwesome7Free-Regular", size: 28)
		case .solid:
			.custom("FontAwesome7Free-Solid", size: 28)
		}
	}
}
