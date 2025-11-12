//
//  ContentView.swift
//  PostureDetector
//
//  Created on 2025-11-12.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = PostureViewModel()

    var body: some View {
        ZStack {
            // 背景色
            Color.black.ignoresSafeArea()

            VStack(spacing: 0) {
                // 相机预览区域
                CameraView(viewModel: viewModel)
                    .frame(maxWidth: .infinity)
                    .frame(height: UIScreen.main.bounds.height * 0.7)

                // 状态信息区域
                PostureStatusView(viewModel: viewModel)
                    .frame(maxWidth: .infinity)
                    .frame(height: UIScreen.main.bounds.height * 0.3)
                    .background(Color(UIColor.systemBackground))
            }
        }
        .onAppear {
            viewModel.startDetection()
        }
        .onDisappear {
            viewModel.stopDetection()
        }
    }
}

// 坐姿状态显示视图
struct PostureStatusView: View {
    @ObservedObject var viewModel: PostureViewModel

    var body: some View {
        VStack(spacing: 20) {
            // 状态指示器
            HStack(spacing: 15) {
                Circle()
                    .fill(viewModel.statusColor)
                    .frame(width: 20, height: 20)

                Text(viewModel.statusText)
                    .font(.title2)
                    .fontWeight(.semibold)
            }
            .padding(.top, 30)

            // 详细信息
            if let details = viewModel.postureDetails {
                VStack(alignment: .leading, spacing: 10) {
                    DetailRow(title: "头部对齐", value: details.headAlignment)
                    DetailRow(title: "肩膀水平", value: details.shoulderLevel)
                    DetailRow(title: "背部角度", value: details.backAngle)
                }
                .padding(.horizontal, 30)
            }

            Spacer()

            // 建议提示
            if let suggestion = viewModel.suggestion {
                Text(suggestion)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 30)
                    .padding(.bottom, 30)
            }
        }
    }
}

// 详情行组件
struct DetailRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .fontWeight(.medium)
        }
    }
}

#Preview {
    ContentView()
}
