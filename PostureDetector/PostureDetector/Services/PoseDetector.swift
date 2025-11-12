//
//  PoseDetector.swift
//  PostureDetector
//
//  Created on 2025-11-12.
//

import Vision
import AVFoundation
import Combine

class PoseDetector {
    // MARK: - Publishers
    private let poseSubject = PassthroughSubject<VNHumanBodyPoseObservation?, Never>()
    var posePublisher: AnyPublisher<VNHumanBodyPoseObservation?, Never> {
        poseSubject.eraseToAnyPublisher()
    }

    // MARK: - Vision Request
    private lazy var poseRequest: VNDetectHumanBodyPoseRequest = {
        let request = VNDetectHumanBodyPoseRequest()
        return request
    }()

    // MARK: - Detection
    func detectPose(in sampleBuffer: CMSampleBuffer) {
        guard let pixelBuffer = CMSampleBufferGetImageBuffer(sampleBuffer) else {
            return
        }

        let handler = VNImageRequestHandler(cvPixelBuffer: pixelBuffer, orientation: .up, options: [:])

        do {
            try handler.perform([poseRequest])

            // 获取检测结果
            if let observation = poseRequest.results?.first {
                poseSubject.send(observation)
            } else {
                poseSubject.send(nil)
            }
        } catch {
            print("姿态检测失败: \(error.localizedDescription)")
            poseSubject.send(nil)
        }
    }

    // MARK: - Helper Methods
    /// 从观察结果中提取关键点
    static func getJointPoint(_ joint: VNHumanBodyPoseObservation.JointName,
                             from observation: VNHumanBodyPoseObservation) -> CGPoint? {
        guard let recognizedPoint = try? observation.recognizedPoint(joint),
              recognizedPoint.confidence > 0.3 else {
            return nil
        }
        return recognizedPoint.location
    }

    /// 计算两点之间的角度（相对于垂直线）
    static func calculateAngle(from point1: CGPoint, to point2: CGPoint) -> Double {
        let deltaY = point2.y - point1.y
        let deltaX = point2.x - point1.x
        let radians = atan2(deltaX, deltaY)
        let degrees = radians * 180 / .pi
        return abs(degrees)
    }

    /// 计算三点形成的角度
    static func calculateAngle(point1: CGPoint, vertex: CGPoint, point2: CGPoint) -> Double {
        let vector1 = CGPoint(x: point1.x - vertex.x, y: point1.y - vertex.y)
        let vector2 = CGPoint(x: point2.x - vertex.x, y: point2.y - vertex.y)

        let dot = vector1.x * vector2.x + vector1.y * vector2.y
        let magnitude1 = sqrt(vector1.x * vector1.x + vector1.y * vector1.y)
        let magnitude2 = sqrt(vector2.x * vector2.x + vector2.y * vector2.y)

        let cosAngle = dot / (magnitude1 * magnitude2)
        let radians = acos(max(-1, min(1, cosAngle)))
        let degrees = radians * 180 / .pi

        return degrees
    }
}
