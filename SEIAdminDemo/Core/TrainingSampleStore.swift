import Foundation
import UIKit

enum TrainingSampleStore {
    static func save(_ image: UIImage, folderName: String = "TrainingSamples") throws -> URL {
        let fileManager = FileManager.default
        let folder = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(folderName, isDirectory: true)
        try fileManager.createDirectory(at: folder, withIntermediateDirectories: true)
        let fileURL = folder.appendingPathComponent("sample-\(UUID().uuidString).jpg")
        guard let data = image.jpegData(compressionQuality: 0.88) else {
            throw CocoaError(.fileWriteUnknown)
        }
        try data.write(to: fileURL, options: .atomic)
        return fileURL
    }
}
