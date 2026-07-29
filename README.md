# AI巡店助手 — 原生 iOS 管理员 Demo

原生 SwiftUI 项目，支持 iOS 17 及以上版本。

## 已实现

```text
我的
  → AI数据中心
    → 管理员 Dashboard
      → 创建采集任务
```

- 快消企业专业工具视觉：深绿、白色、活力橙
- 模型状态、采集量、待标注量、SKU 覆盖和有效样本
- 采集任务进度
- 采集类型、SKU 和目标数量设置
- 静态演示数据

## 打开

双击：

```text
SEIAdminDemo.xcodeproj
```

在 Xcode 中选择 iPhone 模拟器或连接的 iPhone，然后点击运行。

## 安装到真机

1. 在 Xcode 打开项目。
2. 选择 `SEIAdminDemo` Target → Signing & Capabilities。
3. 选择自己的 Apple Development Team。
4. 连接 iPhone，并在运行设备中选择该手机。
5. 点击运行。

## 测试

核心业务状态使用 Swift Testing：

```bash
swift test
```

模拟器构建：

```bash
xcodebuild \
  -project SEIAdminDemo.xcodeproj \
  -scheme SEIAdminDemo \
  -sdk iphonesimulator \
  -configuration Debug \
  CODE_SIGNING_ALLOWED=NO \
  build
```

## 后续开发入口

- 相机采集：新增 `CameraCaptureView`
- API 上传：新增 `TrainingDataAPI`
- 图片本地队列：新增 SwiftData 模型
- 端侧识别：将 YOLO 导出为 Core ML 后接入 Vision

## 本地训练图片上传服务

仓库包含 `backend/` 下的最小 FastAPI 服务，用于接收管理员采集的训练样本。

```bash
cd backend
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

接口：

- `GET /health`
- `POST /v1/training-samples/upload`

上传接口使用 multipart 字段：`image`、`task_id`、`sku`、`collection_type`。
