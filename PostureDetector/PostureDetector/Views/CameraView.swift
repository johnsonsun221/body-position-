//
//  CameraView.swift
//  PostureDetector
//
//  Created on 2025-11-12.
//

import SwiftUI
import AVFoundation

struct CameraView: UIViewRepresentable {
    @ObservedObject var viewModel: PostureViewModel

    func makeUIView(context: Context) -> UIView {
        let view = UIView(frame: .zero)
        view.backgroundColor = .black

        // 设置预览层
        DispatchQueue.main.async {
            if let previewLayer = viewModel.cameraManager.previewLayer {
                previewLayer.frame = view.bounds
                previewLayer.videoGravity = .resizeAspectFill
                view.layer.addSublayer(previewLayer)
            }
        }

        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        // 更新预览层的 frame
        DispatchQueue.main.async {
            if let previewLayer = viewModel.cameraManager.previewLayer {
                previewLayer.frame = uiView.bounds
            }
        }
    }
}
