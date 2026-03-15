# API 接口文档

## 基础信息

- **Base URL**: `http://localhost:8080/api`
- **认证方式**: JWT Token
- **请求格式**: JSON
- **响应格式**: JSON

## 统一响应格式

```json
{
  "code": 200,
  "message": "success",
  "data": {}
}
```

### 响应状态码

| 状态码 | 说明 |
|--------|------|
| 200 | 成功 |
| 400 | 请求参数错误 |
| 401 | 未授权 |
| 403 | 无权限 |
| 404 | 资源不存在 |
| 500 | 服务器内部错误 |

---

## 认证接口 (/api/auth)

### 1. 用户注册

**接口地址**: `POST /api/auth/register`

**请求参数**:
```json
{
  "username": "student001",
  "password": "123456",
  "role": "STUDENT",
  "realName": "张三",
  "phone": "13800138000"
}
```

**响应示例**:
```json
{
  "code": 200,
  "message": "注册成功",
  "data": {
    "userId": 1,
    "username": "student001"
  }
}
```

### 2. 用户登录

**接口地址**: `POST /api/auth/login`

**请求参数**:
```json
{
  "username": "student001",
  "password": "123456"
}
```

**响应示例**:
```json
{
  "code": 200,
  "message": "登录成功",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "userId": 1,
    "username": "student001",
    "role": "STUDENT",
    "realName": "张三"
  }
}
```

### 3. 刷新Token

**接口地址**: `POST /api/auth/refresh`

**请求头**:
```
Authorization: Bearer {token}
```

**响应示例**:
```json
{
  "code": 200,
  "message": "刷新成功",
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
  }
}
```

### 4. 退出登录

**接口地址**: `POST /api/auth/logout`

**请求头**:
```
Authorization: Bearer {token}
```

**响应示例**:
```json
{
  "code": 200,
  "message": "退出成功"
}
```

---

## 学生接口 (/api/student)

### 1. 获取学生档案

**接口地址**: `GET /api/student/profile`

**请求头**:
```
Authorization: Bearer {token}
```

**响应示例**:
```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "userId": 1,
    "realName": "张三",
    "grade": "初三",
    "school": "北京四中",
    "targetSchool": "人大附中",
    "subjects": ["数学", "物理", "化学"],
    "createTime": "2024-01-01 10:00:00"
  }
}
```

### 2. 更新学生档案

**接口地址**: `PUT /api/student/profile`

**请求头**:
```
Authorization: Bearer {token}
```

**请求参数**:
```json
{
  "grade": "初三",
  "school": "北京四中",
  "targetSchool": "人大附中",
  "subjects": ["数学", "物理", "化学"]
}
```

**响应示例**:
```json
{
  "code": 200,
  "message": "更新成功"
}
```

### 3. 获取错题列表

**接口地址**: `GET /api/student/wrong-questions`

**请求头**:
```
Authorization: Bearer {token}
```

**查询参数**:
- `subject`: 科目（可选）
- `knowledgePoint`: 知识点（可选）
- `page`: 页码（默认1）
- `size`: 每页数量（默认20）

**响应示例**:
```json
{
  "code": 200,
  "message": "success",
  "data": {
    "total": 50,
    "page": 1,
    "size": 20,
    "list": [
      {
        "id": 1,
        "questionId": 101,
        "questionContent": "已知二次函数y=ax²+bx+c...",
        "subject": "数学",
        "knowledgePoint": "二次函数",
        "wrongCount": 2,
        "lastWrongTime": "2024-01-15 14:30:00",
        "status": "UNSOLVED"
      }
    ]
  }
}
```

### 4. 添加错题

**接口地址**: `POST /api/student/wrong-questions`

**请求头**:
```
Authorization: Bearer {token}
```

**请求参数**:
```json
{
  "questionId": 101,
  "wrongAnswer": "x=2",
  "wrongReason": "计算错误"
}
```

**响应示例**:
```json
{
  "code": 200,
  "message": "添加成功",
  "data": {
    "id": 1
  }
}
```

### 5. 获取练习记录

**接口地址**: `GET /api/student/practice-records`

**请求头**:
```
Authorization: Bearer {token}
```

**查询参数**:
- `subject`: 科目（可选）
- `startDate`: 开始日期（可选）
- `endDate`: 结束日期（可选）
- `page`: 页码（默认1）
- `size`: 每页数量（默认20）

**响应示例**:
```json
{
  "code": 200,
  "message": "success",
  "data": {
    "total": 100,
    "page": 1,
    "size": 20,
    "list": [
      {
        "id": 1,
        "subject": "数学",
        "paperName": "2023年北京中考数学试卷",
        "totalQuestions": 28,
        "correctCount": 25,
        "score": 89,
        "duration": 5400,
        "createTime": "2024-01-15 14:30:00"
      }
    ]
  }
}
```

### 6. 获取学习统计

**接口地址**: `GET /api/student/statistics`

**请求头**:
```
Authorization: Bearer {token}
```

**查询参数**:
- `period`: 统计周期（WEEK/MONTH/YEAR，默认MONTH）

**响应示例**:
```json
{
  "code": 200,
  "message": "success",
  "data": {
    "totalPracticeDays": 20,
    "totalQuestions": 500,
    "correctRate": 85.5,
    "subjectStats": [
      {
        "subject": "数学",
        "totalQuestions": 200,
        "correctRate": 88.0
      },
      {
        "subject": "物理",
        "totalQuestions": 150,
        "correctRate": 82.0
      }
    ],
    "knowledgePointStats": [
      {
        "knowledgePoint": "二次函数",
        "totalQuestions": 30,
        "correctRate": 75.0
      }
    ]
  }
}
```

---

## 家长接口 (/api/parent)

### 1. 关联学生

**接口地址**: `POST /api/parent/students`

**请求头**:
```
Authorization: Bearer {token}
```

**请求参数**:
```json
{
  "studentUsername": "student001",
  "relation": "父亲"
}
```

**响应示例**:
```json
{
  "code": 200,
  "message": "关联成功",
  "data": {
    "relationId": 1
  }
}
```

### 2. 获取关联学生列表

**接口地址**: `GET /api/parent/students`

**请求头**:
```
Authorization: Bearer {token}
```

**响应示例**:
```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "studentId": 1,
      "studentName": "张三",
      "relation": "父亲",
      "grade": "初三",
      "school": "北京四中"
    }
  ]
}
```

### 3. 查看学生学习情况

**接口地址**: `GET /api/parent/students/{studentId}/overview`

**请求头**:
```
Authorization: Bearer {token}
```

**路径参数**:
- `studentId`: 学生ID

**响应示例**:
```json
{
  "code": 200,
  "message": "success",
  "data": {
    "studentName": "张三",
    "todayPractice": {
      "totalQuestions": 30,
      "correctRate": 90.0,
      "duration": 1800
    },
    "weekPractice": {
      "totalDays": 5,
      "totalQuestions": 150,
      "correctRate": 85.0
    },
    "wrongQuestions": 15,
    "recentPapers": [
      {
        "paperName": "2023年北京中考数学试卷",
        "score": 89,
        "createTime": "2024-01-15"
      }
    ]
  }
}
```

### 4. 设置提醒

**接口地址**: `POST /api/parent/reminders`

**请求头**:
```
Authorization: Bearer {token}
```

**请求参数**:
```json
{
  "studentId": 1,
  "type": "HOMEWORK",
  "title": "完成数学作业",
  "content": "今天需要完成第三章练习题",
  "reminderTime": "2024-01-16 18:00:00"
}
```

**响应示例**:
```json
{
  "code": 200,
  "message": "设置成功",
  "data": {
    "id": 1
  }
}
```

### 5. 获取提醒列表

**接口地址**: `GET /api/parent/reminders`

**请求头**:
```
Authorization: Bearer {token}
```

**查询参数**:
- `studentId`: 学生ID（可选）
- `status`: 状态（PENDING/COMPLETED，可选）

**响应示例**:
```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "studentId": 1,
      "studentName": "张三",
      "type": "HOMEWORK",
      "title": "完成数学作业",
      "content": "今天需要完成第三章练习题",
      "reminderTime": "2024-01-16 18:00:00",
      "status": "PENDING"
    }
  ]
}
```

---

## 工具接口 (/api/tools)

### 1. 获取知识点列表

**接口地址**: `GET /api/tools/knowledge-points`

**查询参数**:
- `subject`: 科目（必填）
- `grade`: 年级（可选）

**响应示例**:
```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "subject": "数学",
      "name": "二次函数",
      "description": "二次函数的图像与性质",
      "grade": "初三",
      "difficulty": "MEDIUM",
      "children": [
        {
          "id": 2,
          "name": "二次函数的图像",
          "description": "二次函数图像的画法和性质"
        }
      ]
    }
  ]
}
```

### 2. 获取公式列表

**接口地址**: `GET /api/tools/formulas`

**查询参数**:
- `subject`: 科目（必填）
- `keyword`: 关键词（可选）

**响应示例**:
```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "subject": "数学",
      "name": "二次函数顶点式",
      "formula": "y = a(x-h)² + k",
      "description": "顶点坐标为(h, k)",
      "example": "已知顶点(2,3)，a=1，则y=(x-2)²+3"
    }
  ]
}
```

### 3. 搜索公式

**接口地址**: `GET /api/tools/formulas/search`

**查询参数**:
- `keyword`: 搜索关键词（必填）

**响应示例**:
```json
{
  "code": 200,
  "message": "success",
  "data": [
    {
      "id": 1,
      "subject": "数学",
      "name": "二次函数顶点式",
      "formula": "y = a(x-h)² + k",
      "description": "顶点坐标为(h, k)",
      "relevance": 0.95
    }
  ]
}
```

### 4. 获取试卷列表

**接口地址**: `GET /api/tools/papers`

**查询参数**:
- `subject`: 科目（可选）
- `year`: 年份（可选）
- `type`: 类型（REAL/MOCK，可选）
- `page`: 页码（默认1）
- `size`: 每页数量（默认20）

**响应示例**:
```json
{
  "code": 200,
  "message": "success",
  "data": {
    "total": 50,
    "page": 1,
    "size": 20,
    "list": [
      {
        "id": 1,
        "name": "2023年北京市中考数学试卷",
        "subject": "数学",
        "year": 2023,
        "type": "REAL",
        "totalScore": 100,
        "duration": 120,
        "questionCount": 28
      }
    ]
  }
}
```

### 5. 获取试卷详情

**接口地址**: `GET /api/tools/papers/{paperId}`

**路径参数**:
- `paperId`: 试卷ID

**响应示例**:
```json
{
  "code": 200,
  "message": "success",
  "data": {
    "id": 1,
    "name": "2023年北京市中考数学试卷",
    "subject": "数学",
    "year": 2023,
    "type": "REAL",
    "totalScore": 100,
    "duration": 120,
    "questions": [
      {
        "id": 1,
        "number": 1,
        "type": "CHOICE",
        "content": "下列各数中，绝对值最小的是（）",
        "options": ["A. -3", "B. -1", "C. 0", "D. 2"],
        "score": 3,
        "knowledgePoints": ["绝对值"]
      }
    ]
  }
}
```

---

## 错误码说明

| 错误码 | 说明 |
|--------|------|
| 1001 | 用户名已存在 |
| 1002 | 用户名或密码错误 |
| 1003 | Token无效 |
| 1004 | Token已过期 |
| 2001 | 学生档案不存在 |
| 2002 | 错题不存在 |
| 3001 | 学生账号不存在 |
| 3002 | 已关联该学生 |
| 4001 | 试卷不存在 |
| 4002 | 题目不存在 |
