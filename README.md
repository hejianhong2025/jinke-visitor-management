# 金科物业外来人员管理系统

这是一个使用Flutter开发的访客管理系统，用于金科物业公司对外来访客的登记和管理。

## 功能特性

- 访客信息登记（姓名、手机号、身份证号、访问部门、来访事由等）
- 访客列表展示（当前访客和历史记录）
- 标记访客离开功能
- 访客信息查看

## 项目结构

```
lib/
├── main.dart                    # 应用入口
├── models/
│   └── visitor.dart            # 访客数据模型
├── screens/
│   ├── visitor_list_screen.dart       # 访客列表界面
│   └── visitor_registration_screen.dart # 访客登记界面
├── services/
│   └── visitor_service.dart    # 访客数据服务
└── widgets/
    ├── homescreen.dart         # 主页界面
    └── visitor_card.dart       # 访客卡片组件
```

## 运行项目

### 环境要求

- Flutter 3.0+
- Dart 2.17+

### 安装依赖

```bash
flutter pub get
```

### 运行应用

#### 在移动设备或模拟器上运行：

```bash
flutter run
```

#### 在Web上运行：

```bash
flutter run -d chrome
```

注意：首次运行Web版本可能需要先启用Web支持：
```bash
flutter config --enable-web
```

#### 在桌面环境运行：

```bash
flutter run -d linux
```

## 项目说明

此项目为金科物业公司开发的访客管理系统，具有以下特点：

1. 简洁直观的用户界面
2. 完整的访客信息管理流程
3. 实时的访客状态更新
4. 数据持久化存储（当前为内存存储，可扩展为数据库存储）

## 后续可扩展功能

1. 数据持久化到本地数据库或云端
2. 访客数据统计和分析功能
3. 访客照片拍摄和存储
4. 权限管理和用户认证
5. 访客预约功能
6. 报表导出功能

## 开发者信息

此项目由开发团队为金科物业公司定制开发。