import api from './index'

// 用户认证相关 API
export const authApi = {
  // 登录
  login(data) {
    return api.post('/auth/login', data)
  },

  // 注册
  register(data) {
    return api.post('/auth/register', data)
  },

  // 登出
  logout() {
    return api.post('/auth/logout')
  },

  // 获取当前用户信息
  getCurrentUser() {
    return api.get('/auth/me')
  }
}

// 学生相关 API
export const studentApi = {
  // 上传试卷
  uploadPaper(formData) {
    return api.post('/student/paper/upload', formData, {
      headers: {
        'Content-Type': 'multipart/form-data'
      }
    })
  },

  // 获取试卷分析结果
  getAnalysis(paperId) {
    return api.get(`/student/paper/analysis/${paperId}`)
  },

  // 获取错题列表
  getWrongQuestions(params) {
    return api.get('/student/wrong-questions', { params })
  },

  // 获取练习题目
  getPracticeQuestions(params) {
    return api.get('/student/practice', { params })
  },

  // 提交练习答案
  submitPractice(data) {
    return api.post('/student/practice/submit', data)
  },

  // 获取个人信息
  getProfile() {
    return api.get('/student/profile')
  },

  // 更新个人信息
  updateProfile(data) {
    return api.put('/student/profile', data)
  }
}

// 家长相关 API
export const parentApi = {
  // 获取控制台数据
  getDashboard() {
    return api.get('/parent/dashboard')
  },

  // 获取关联学生信息
  getStudentInfo() {
    return api.get('/parent/student-info')
  },

  // 获取学习报告
  getReports(params) {
    return api.get('/parent/reports', { params })
  },

  // 获取提醒列表
  getReminders() {
    return api.get('/parent/reminders')
  },

  // 创建提醒
  createReminder(data) {
    return api.post('/parent/reminders', data)
  },

  // 更新提醒
  updateReminder(id, data) {
    return api.put(`/parent/reminders/${id}`, data)
  },

  // 删除提醒
  deleteReminder(id) {
    return api.delete(`/parent/reminders/${id}`)
  }
}

// 工具相关 API
export const toolsApi = {
  // 获取公式库
  getFormulaLibrary(params) {
    return api.get('/tools/formulas', { params })
  },

  // 解析公式
  parseFormula(data) {
    return api.post('/tools/formula/parse', data)
  },

  // 保存几何图形
  saveGeometry(data) {
    return api.post('/tools/geometry/save', data)
  }
}
