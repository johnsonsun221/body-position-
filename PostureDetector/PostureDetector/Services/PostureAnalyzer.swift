//
//  PostureAnalyzer.swift
//  PostureDetector
//
//  Created on 2025-11-12.
//

import Vision
import CoreGraphics

// 分析结果数据结构
struct PostureAnalysisResult {
    let status: PostureStatus
    let headAlignmentText: String
    let shoulderLevelText: String
    let backAngleText: String
    let suggestions: [String]
}

class PostureAnalyzer {
    // MARK: - 阈值设置
    private let headAlignmentThreshold: Double = 15.0  // 度
    private let shoulderLevelThreshold: Double = 0.05  // 5%
    private let backAngleMinimum: Double = 70.0        // 度
    private let backAngleMaximum: Double = 110.0       // 度

    // MARK: - 分析主方法
    func analyze(_ observation: VNHumanBodyPoseObservation?) -> PostureAnalysisResult {
        guard let observation = observation else {
            return PostureAnalysisResult(
                status: .detecting,
                headAlignmentText: "未检测到",
                shoulderLevelText: "未检测到",
                backAngleText: "未检测到",
                suggestions: ["请确保整个上半身在镜头中"]
            )
        }

        // 提取关键点
        guard let nose = PoseDetector.getJointPoint(.nose, from: observation),
              let neck = PoseDetector.getJointPoint(.neck, from: observation),
              let leftShoulder = PoseDetector.getJointPoint(.leftShoulder, from: observation),
              let rightShoulder = PoseDetector.getJointPoint(.rightShoulder, from: observation),
              let leftHip = PoseDetector.getJointPoint(.leftHip, from: observation),
              let rightHip = PoseDetector.getJointPoint(.rightHip, from: observation) else {
            return PostureAnalysisResult(
                status: .detecting,
                headAlignmentText: "检测中",
                shoulderLevelText: "检测中",
                backAngleText: "检测中",
                suggestions: ["请保持坐姿，让上半身完全可见"]
            )
        }

        // 1. 分析头部对齐
        let headAlignment = analyzeHeadAlignment(nose: nose, neck: neck)

        // 2. 分析肩膀水平
        let shoulderLevel = analyzeShoulderLevel(
            leftShoulder: leftShoulder,
            rightShoulder: rightShoulder
        )

        // 3. 分析背部角度
        let shoulderCenter = CGPoint(
            x: (leftShoulder.x + rightShoulder.x) / 2,
            y: (leftShoulder.y + rightShoulder.y) / 2
        )
        let hipCenter = CGPoint(
            x: (leftHip.x + rightHip.x) / 2,
            y: (leftHip.y + rightHip.y) / 2
        )
        let backAngle = analyzeBackAngle(
            neck: neck,
            shoulderCenter: shoulderCenter,
            hipCenter: hipCenter
        )

        // 综合评估
        let result = evaluatePosture(
            headAlignment: headAlignment,
            shoulderLevel: shoulderLevel,
            backAngle: backAngle
        )

        return result
    }

    // MARK: - 分析头部对齐
    private func analyzeHeadAlignment(nose: CGPoint, neck: CGPoint) -> (angle: Double, isGood: Bool, text: String) {
        let angle = PoseDetector.calculateAngle(from: neck, to: nose)

        let isGood = angle < headAlignmentThreshold
        let text = isGood ? "良好" : "前倾 \(Int(angle))°"

        return (angle, isGood, text)
    }

    // MARK: - 分析肩膀水平
    private func analyzeShoulderLevel(leftShoulder: CGPoint, rightShoulder: CGPoint) -> (diff: Double, isGood: Bool, text: String) {
        let heightDiff = abs(leftShoulder.y - rightShoulder.y)
        let avgHeight = (leftShoulder.y + rightShoulder.y) / 2
        let diffRatio = heightDiff / avgHeight

        let isGood = diffRatio < shoulderLevelThreshold
        let text = isGood ? "水平" : "倾斜 \(Int(diffRatio * 100))%"

        return (diffRatio, isGood, text)
    }

    // MARK: - 分析背部角度
    private func analyzeBackAngle(neck: CGPoint, shoulderCenter: CGPoint, hipCenter: CGPoint) -> (angle: Double, isGood: Bool, text: String) {
        // 计算背部相对于垂直线的角度
        let angle = 90 - PoseDetector.calculateAngle(from: hipCenter, to: shoulderCenter)

        let isGood = angle >= backAngleMinimum && angle <= backAngleMaximum
        let text = "\(Int(angle))°"

        return (angle, isGood, text)
    }

    // MARK: - 综合评估
    private func evaluatePosture(
        headAlignment: (angle: Double, isGood: Bool, text: String),
        shoulderLevel: (diff: Double, isGood: Bool, text: String),
        backAngle: (angle: Double, isGood: Bool, text: String)
    ) -> PostureAnalysisResult {
        var issues: [String] = []
        var goodCount = 0

        // 检查各项指标
        if !headAlignment.isGood {
            issues.append("头部过度前倾，请将头部向后移动")
        } else {
            goodCount += 1
        }

        if !shoulderLevel.isGood {
            issues.append("肩膀不够水平，请调整坐姿")
        } else {
            goodCount += 1
        }

        if !backAngle.isGood {
            if backAngle.angle < backAngleMinimum {
                issues.append("背部过度前倾，请挺直腰背")
            } else {
                issues.append("背部过度后仰，请稍微前倾")
            }
        } else {
            goodCount += 1
        }

        // 确定整体状态
        let status: PostureStatus
        if goodCount == 3 {
            status = .good
        } else if goodCount >= 2 {
            status = .warning
        } else {
            status = .poor
        }

        return PostureAnalysisResult(
            status: status,
            headAlignmentText: headAlignment.text,
            shoulderLevelText: shoulderLevel.text,
            backAngleText: backAngle.text,
            suggestions: issues.isEmpty ? ["姿势保持得很好！"] : issues
        )
    }
}
