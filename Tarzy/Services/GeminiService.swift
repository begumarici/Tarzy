//
//  GeminiService.swift
//  Tarzy
//
//  Created by Begüm Arıcı on 21.04.2026.
//

import UIKit

struct ClothingAnalysis {
    let name: String
}

class GeminiService {
    static let shared = GeminiService()

    private let apiKey: String = {
        Bundle.main.object(forInfoDictionaryKey: "GEMINI_API_KEY") as? String ?? ""
    }()
    private let endpoint = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent"
    
    private init() {}

    func analyzeClothing(image: UIImage) async -> ClothingAnalysis? {
        guard let imageData = image.jpegData(compressionQuality: 0.7) else { return nil }
        let base64Image = imageData.base64EncodedString()

        let prompt = """
        Look at this clothing item and respond with ONLY a JSON object, nothing else.
        {
          "name": "short descriptive name in the app's language (e.g. 'Olive Green T-Shirt', 'Black Jeans')"
        }
        Keep the name short, 2-4 words max.
        """

        let body: [String: Any] = [
            "contents": [
                [
                    "parts": [
                        ["text": prompt],
                        [
                            "inline_data": [
                                "mime_type": "image/jpeg",
                                "data": base64Image
                            ]
                        ]
                    ]
                ]
            ],
            "generationConfig": [
                "temperature": 0.1,
                "maxOutputTokens": 256
            ]
        ]

        guard let url = URL(string: "\(endpoint)?key=\(apiKey)"),
              let bodyData = try? JSONSerialization.data(withJSONObject: body) else { return nil }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = bodyData

        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            guard let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let candidates = json["candidates"] as? [[String: Any]],
                  let content = candidates.first?["content"] as? [String: Any],
                  let parts = content["parts"] as? [[String: Any]],
                  let text = parts.first?["text"] as? String else { return nil }

            // JSON parse
            let cleaned = text
                .trimmingCharacters(in: .whitespacesAndNewlines)
                .replacingOccurrences(of: "```json", with: "")
                .replacingOccurrences(of: "```", with: "")
                .trimmingCharacters(in: .whitespacesAndNewlines)

            guard let jsonData = cleaned.data(using: .utf8),
                  let result = try? JSONSerialization.jsonObject(with: jsonData) as? [String: Any],
                  let name = result["name"] as? String else { return nil }

            return ClothingAnalysis(name: name)
        } catch {
            print("Gemini error: \(error.localizedDescription)")
            return nil
        }
    }
}
