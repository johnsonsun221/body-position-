//
//  CameraManager.swift
//  PostureDetector
//
//  Created on 2025-11-12.
//

import AVFoundation
import Combine
import UIKit

class CameraManager: NSObject, ObservableObject {
    // MARK: - Properties
    private let captureSession = AVCaptureSession()
    private let videoOutput = AVCaptureVideoDataOutput()
    private let sessionQueue = DispatchQueue(label: "com.posturedetector.camera")

    var previewLayer: AVCaptureVideoPreviewLayer?

    // MARK: - Publishers
    private let frameSubject = PassthroughSubject<CMSampleBuffer, Never>()
    var framePublisher: AnyPublisher<CMSampleBuffer, Never> {
        frameSubject.eraseToAnyPublisher()
    }

    // MARK: - Initialization
    override init() {
        super.init()
        setupCamera()
    }

    // MARK: - Setup
    private func setupCamera() {
        sessionQueue.async { [weak self] in
            guard let self = self else { return }

            // 配置会话
            self.captureSession.beginConfiguration()
            self.captureSession.sessionPreset = .high

            // 添加摄像头输入（前置摄像头）
            guard let camera = self.getFrontCamera(),
                  let input = try? AVCaptureDeviceInput(device: camera),
                  self.captureSession.canAddInput(input) else {
                print("无法添加相机输入")
                self.captureSession.commitConfiguration()
                return
            }
            self.captureSession.addInput(input)

            // 配置视频输出
            self.videoOutput.setSampleBufferDelegate(self, queue: DispatchQueue(label: "com.posturedetector.video"))
            self.videoOutput.videoSettings = [
                kCVPixelBufferPixelFormatTypeKey as String: kCVPixelFormatType_32BGRA
            ]

            if self.captureSession.canAddOutput(self.videoOutput) {
                self.captureSession.addOutput(self.videoOutput)
            }

            // 设置视频方向
            if let connection = self.videoOutput.connection(with: .video) {
                if connection.isVideoOrientationSupported {
                    connection.videoOrientation = .portrait
                }
                // 镜像前置摄像头
                if connection.isVideoMirroringSupported {
                    connection.isVideoMirrored = true
                }
            }

            self.captureSession.commitConfiguration()

            // 创建预览层
            DispatchQueue.main.async {
                self.previewLayer = AVCaptureVideoPreviewLayer(session: self.captureSession)
            }
        }
    }

    private func getFrontCamera() -> AVCaptureDevice? {
        if let device = AVCaptureDevice.default(.builtInWideAngleCamera, for: .video, position: .front) {
            return device
        }
        return AVCaptureDevice.default(for: .video)
    }

    // MARK: - Session Control
    func startSession() {
        sessionQueue.async { [weak self] in
            guard let self = self else { return }
            if !self.captureSession.isRunning {
                self.captureSession.startRunning()
            }
        }
    }

    func stopSession() {
        sessionQueue.async { [weak self] in
            guard let self = self else { return }
            if self.captureSession.isRunning {
                self.captureSession.stopRunning()
            }
        }
    }

    // MARK: - Permissions
    static func checkCameraPermission(completion: @escaping (Bool) -> Void) {
        switch AVCaptureDevice.authorizationStatus(for: .video) {
        case .authorized:
            completion(true)

        case .notDetermined:
            AVCaptureDevice.requestAccess(for: .video) { granted in
                DispatchQueue.main.async {
                    completion(granted)
                }
            }

        default:
            completion(false)
        }
    }
}

// MARK: - AVCaptureVideoDataOutputSampleBufferDelegate
extension CameraManager: AVCaptureVideoDataOutputSampleBufferDelegate {
    func captureOutput(_ output: AVCaptureOutput,
                      didOutput sampleBuffer: CMSampleBuffer,
                      from connection: AVCaptureConnection) {
        // 发送帧给订阅者
        frameSubject.send(sampleBuffer)
    }
}
