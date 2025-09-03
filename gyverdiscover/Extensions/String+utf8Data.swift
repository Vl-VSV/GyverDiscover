//
//  String+utf8Data.swift
//  gyverdiscover
//
//  Created by Vlad V on 03.09.2025.
//

import Foundation

extension String {
	public var utf8Data: Data {
		Data(self.utf8)
	}
}
