# Online Course

基于 Vue 3 与 Spring Boot 的在线课程平台。前端提供课程浏览、学习中心、视频学习、作业考试与教师管理台；后端提供 JWT 认证、课程检索、订单、章节课时、作业考试、评论通知与学习进度等 API。

> 默认开发地址：前端 [http://localhost:5173](http://localhost:5173)，后端 [http://localhost:8080](http://localhost:8080)。开发环境下前端通过 `/api` 代理访问后端。

## 功能概览（以前端为主）

### 公共浏览

- **首页**（`/`）：热门课程、高评分课程与轮播推荐
- **课程搜索**（`/courselist`）：关键词检索，支持状态、分类、付费类型、学校过滤，以及排序与分页
- **合作学校**（`/schoollist`）：展示合作院校信息
- **登录 / 注册**（`/auth`）：邮箱登录与学生注册

### 学生学习中心

路径前缀：`/profile`（需登录）

| 页面 | 路由 | 说明 |
| --- | --- | --- |
| 我的课程 | `/profile/courses` | 查看已购 / 已选课程 |
| 学习统计 | `/profile/statistics` | 学习数据与图表展示 |
| 个人资料 | `/profile/info` | 维护个人信息 |
| 购买记录 | `/profile/orders` | 查看订单与购买历史 |

### 课程学习

路径前缀：`/course/:id`（需登录）

- **章节学习**：视频课件播放、章节切换、观看位置与时长记录
- **课程作业**：答题与提交状态查看
- **课程考试**：计时作答与提交
- **学习进度**：课程 / 章节进度总览
- **互动能力**：课程通知、评论、回复与点赞

### 教师管理台

路径前缀：`/teacher`（需登录且具备教师角色）

| 页面 | 路由 | 说明 |
| --- | --- | --- |
| 工作台 | `/teacher/dashboard` | 概览统计与待办 |
| 课程调整 | `/teacher/courses` | 课程与章节管理 |
| 作业管理 | `/teacher/homework` | 作业相关管理 |
| 考试管理 | `/teacher/exam` | 考试相关管理 |
| 学生管理 | `/teacher/students` | 选课学生与进度查看 |
| 统计面板 | `/teacher/statistics` | 教学数据统计 |

> **说明**：教师端部分页面仍含模拟数据或待对接 API 的占位实现（如工作台、章节管理、学生管理、考试管理等），不宜理解为全部功能已与后端完全闭环。

## 技术栈

### 前端（`online-course/`）

- Vue 3.5、TypeScript、Vite 7
- Vue Router、Pinia
- Ant Design Vue、ECharts、Day.js、Less
- ESLint、Prettier

### 后端（`online-course-api/OnlineCourse/`）

- Java 17、Spring Boot 3.5
- Spring Security、MyBatis、MySQL
- Auth0 Java JWT、Lombok、Maven Wrapper

## 项目结构

```text
.
├── online-course/                 # 前端（Vue 3 + Vite）
│   ├── src/
│   │   ├── components/
│   │   │   ├── views/             # 页面级视图
│   │   │   ├── home/              # 首页相关
│   │   │   ├── student/           # 学生中心
│   │   │   ├── learn/             # 课程学习
│   │   │   ├── teacher/           # 教师管理
│   │   │   └── common/            # 公共组件
│   │   ├── router/                # 路由
│   │   └── stores/                # Pinia 状态
│   └── package.json
├── online-course-api/
│   └── OnlineCourse/              # 后端（Spring Boot）
│       ├── src/main/java/         # Java 源码
│       ├── src/main/resources/    # 配置与 MyBatis Mapper
│       ├── database_schema.sql    # 数据库结构
│       ├── initial_data.sql       # 初始数据
│       └── API文档.md
├── LICENSE
└── README.md
```

## 环境要求

- Node.js `^20.19.0` 或 `>=22.12.0`
- JDK 17+
- MySQL 8.x（数据库名默认：`course_platform`）
- npm（前端）、Maven Wrapper（后端，仓库已包含）

## 快速开始

### 1. 初始化数据库

参考course_platform_2025-09-21_224404.sql 和 lesson_watch_records.sql

### 2. 配置后端

编辑 [`online-course-api/OnlineCourse/src/main/resources/application.properties`](online-course-api/OnlineCourse/src/main/resources/application.properties)，至少配置：

- `spring.datasource.url`
- `spring.datasource.username`
- `spring.datasource.password`
- `jwt.secret`
- `jwt.expiration`


开发服务器会将 `/api` 代理到 `http://127.0.0.1:8080`。

## 主要路由

| 路由 | 说明 | 权限 |
| --- | --- | --- |
| `/` | 首页 | 公开 |
| `/courselist` | 课程搜索 | 公开 |
| `/schoollist` | 合作学校 | 公开 |
| `/auth` | 登录 / 注册 | 公开 |
| `/profile/*` | 学生个人中心 | 登录 |
| `/course/:id/*` | 课程学习 | 登录 |
| `/teacher/*` | 教师管理台 | 登录 + 教师角色 |


## 已知限制

- 教师端部分管理功能仍使用模拟数据，相关代码中留有 `TODO` 待对接真实 API


## 许可证

本项目采用 [MIT License](LICENSE)。

```text
Copyright (c) 2026 Online Course
```
