# 北京中考学习辅助系统

## 项目简介

北京中考学习辅助系统是一个面向北京市中考学生的学习辅助平台，提供智能化的学习工具和个性化学习方案。系统支持学生、家长两种角色，提供错题管理、知识点追踪、公式查询、学习提醒等功能。

### 核心功能

- **学生管理**：学生档案管理、学习进度追踪
- **家长监督**：家长可关联学生账号，查看学习情况
- **试卷管理**：试卷录入、题目管理
- **错题本**：错题记录、错题分析、错题重练
- **知识点库**：北京中考各科知识点体系
- **公式库**：数学、物理、化学公式查询
- **学习提醒**：作业提醒、复习提醒、考试提醒

## 技术栈

### 后端技术

- **框架**：Spring Boot 3.2.0
- **语言**：Java 17
- **数据库**：MySQL 8.0
- **ORM**：Spring Data JPA
- **认证**：Spring Security + JWT
- **API文档**：Swagger/OpenAPI 3.0
- **构建工具**：Maven

### 前端技术

- **框架**：Vue 3
- **UI组件库**：Element Plus
- **状态管理**：Pinia
- **路由**：Vue Router
- **HTTP客户端**：Axios

## 项目结构

```
study-zhongkao-helper/
├── backend/                    # 后端项目
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/
│   │   │   │   └── com/zhongkao/helper/
│   │   │   │       ├── config/          # 配置类
│   │   │   │       ├── controller/      # 控制器
│   │   │   │       ├── dto/             # 数据传输对象
│   │   │   │       ├── entity/          # 实体类
│   │   │   │       ├── repository/      # 数据访问层
│   │   │   │       ├── service/         # 业务逻辑层
│   │   │   │       └── util/            # 工具类
│   │   │   └── resources/
│   │   │       └── application.yml      # 配置文件
│   │   └── test/                        # 测试代码
│   └── pom.xml                          # Maven配置
├── frontend/                   # 前端项目
│   ├── src/
│   │   ├── views/             # 页面组件
│   │   ├── components/        # 公共组件
│   │   ├── api/              # API接口
│   │   ├── store/            # 状态管理
│   │   ├── router/           # 路由配置
│   │   └── utils/            # 工具函数
│   └── package.json
└── docs/                       # 项目文档
    ├── README.md              # 项目说明
    ├── API.md                 # API文档
    └── database/              # 数据库相关
        ├── schema.sql         # 建表脚本
        └── init_data.sql      # 初始化数据
```

## 快速开始

### 环境要求

- JDK 17+
- Maven 3.6+
- MySQL 8.0+
- Node.js 16+ (前端开发)

### 后端启动

1. 创建数据库
```sql
CREATE DATABASE zhongkao_helper DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

2. 执行数据库脚本
```bash
mysql -u root -p zhongkao_helper < docs/database/schema.sql
mysql -u root -p zhongkao_helper < docs/database/init_data.sql
```

3. 修改配置文件
编辑 `backend/src/main/resources/application.yml`，配置数据库连接信息。

4. 启动后端服务
```bash
cd backend
mvn clean install
mvn spring-boot:run
```

后端服务将在 `http://localhost:8080` 启动。

### 前端启动

```bash
cd frontend
npm install
npm run dev
```

前端服务将在 `http://localhost:3000` 启动。

## API 文档

启动后端服务后，访问以下地址查看 API 文档：

- Swagger UI: `http://localhost:8080/swagger-ui.html`
- API Docs: `http://localhost:8080/v3/api-docs`

详细的 API 接口说明请参考 [API.md](./API.md)。

## 数据库设计

数据库设计文档请参考：
- [数据库建表脚本](./database/schema.sql)
- [初始化数据脚本](./database/init_data.sql)

## 开发指南

### 代码规范

- 遵循阿里巴巴 Java 开发手册
- 使用 Lombok 简化代码
- 统一使用 RESTful API 风格
- 统一异常处理
- 统一返回结果格式

### 分支管理

- `main`: 生产环境分支
- `develop`: 开发环境分支
- `feature/*`: 功能开发分支
- `hotfix/*`: 紧急修复分支

## 部署说明

详细部署文档请参考项目部署指南。

## 许可证

本项目仅供学习交流使用。
