//
//  PostureViewModel.swift
//  PostureDetector
//
//  Created on 2025-11-12.
//

import SwiftUI
import Combine

// 坐姿详情数据模型
struct PostureDetails {
    let headAlignment: String
    let shoulderLevel: String
    let backAngle: String
}

// 坐姿状态枚举
enum PostureStatus {
    case good
    case warning
    case poor
    case detecting
}

class PostureViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var statusText: String = "正在检测..."
    @Published var statusColor: Color = .gray
    @Published var postureDetails: PostureDetails?
    @Published var suggestion: String?

    // MARK: - Services
    let cameraManager: CameraManager
    private let poseDetector: PoseDetector
    private let postureAnalyzer: PostureAnalyzer

    // MARK: - Private Properties
    private var cancellables = Set<AnyCancellable>()

    init() {
        self.cameraManager = CameraManager()
        self.poseDetector = PoseDetector()
        self.postureAnalyzer = PostureAnalyzer()

        setupBindings()
    }

    private func setupBindings() {
        // 订阅相机输出，将帧传递给姿态检测器
        cameraManager.framePublisher
            .sink { [weak self] sampleBuffer in
                self?.poseDetector.detectPose(in: sampleBuffer)
            }
            .store(in: &cancellables)

        // 订阅姿态检测结果
        poseDetector.posePublisher
            .sink { [weak self] observation in
                guard let self = self else { return }
                // 分析姿态
                let result = self.postureAnalyzer.analyze(observation)
                self.updateUI(with: result)
            }
            .store(in: &cancellables)
    }

    private func updateUI(with result: PostureAnalysisResult) {
        DispatchQueue.main.async {
            // 更新状态
            switch result.status {
            case .good:
                self.statusText = "坐姿正确 ✓"
                self.statusColor = .green
                self.suggestion = "保持当前姿势，继续加油！"

            case .warning:
                self.statusText = "需要调整"
                self.statusColor = .orange
                self.suggestion = result.suggestions.first ?? "请注意调整坐姿"

            case .poor:
                self.statusText = "坐姿不良"
                self.statusColor = .red
                self.suggestion = result.suggestions.first ?? "请立即调整坐姿"

            case .detecting:
                self.statusText = "正在检测..."
                self.statusColor = .gray
                self.suggestion = "请坐在相机前"
            }

            // 更新详细信息
            self.postureDetails = PostureDetails(
                headAlignment: result.headAlignmentText,
                shoulderLevel: result.shoulderLevelText,
                backAngle: result.backAngleText
            )
        }
    }

    // MARK: - Public Methods
    func startDetection() {
        cameraManager.startSession()
    }

    func stopDetection() {
        cameraManager.stopSession()
    }
}
