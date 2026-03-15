// Mock 数据 - 用户相关
export const mockUsers = [
  {
    id: 1,
    username: 'student1',
    password: '123456',
    role: 'student',
    name: '张三',
    grade: '初三',
    school: '北京市第一中学'
  },
  {
    id: 2,
    username: 'parent1',
    password: '123456',
    role: 'parent',
    name: '张三家长',
    childrenIds: [1]
  }
]

// Mock 数据 - 试卷
export const mockPapers = [
  {
    id: 1,
    title: '2024年北京中考数学模拟试卷一',
    subject: '数学',
    uploadTime: '2024-03-15 10:30:00',
    score: 95,
    totalScore: 120,
    status: 'analyzed'
  },
  {
    id: 2,
    title: '2024年北京中考物理模拟试卷一',
    subject: '物理',
    uploadTime: '2024-03-14 14:20:00',
    score: 78,
    totalScore: 100,
    status: 'analyzed'
  }
]

// Mock 数据 - 错题
export const mockWrongQuestions = [
  {
    id: 1,
    subject: '数学',
    type: '选择题',
    content: '已知二次函数 y = ax² + bx + c 的图像开口向下，则下列说法正确的是...',
    wrongCount: 2,
    lastWrongTime: '2024-03-15',
    difficulty: '中等'
  },
  {
    id: 2,
    subject: '物理',
    type: '计算题',
    content: '一个物体从高处自由落下，求落地时的速度...',
    wrongCount: 1,
    lastWrongTime: '2024-03-14',
    difficulty: '简单'
  }
]

// Mock 数据 - 学习报告
export const mockReports = [
  {
    id: 1,
    title: '2024年3月学习报告',
    period: '2024-03-01 至 2024-03-31',
    totalPapers: 5,
    averageScore: 88.5,
    wrongQuestionsCount: 23,
    subjectAnalysis: {
      math: { score: 92, trend: 'up' },
      physics: { score: 85, trend: 'stable' },
      chemistry: { score: 88, trend: 'up' }
    }
  }
]

// Mock 数据 - 公式库
export const mockFormulas = [
  {
    id: 1,
    subject: '数学',
    category: '二次函数',
    name: '求根公式',
    formula: 'x = (-b ± √(b²-4ac)) / 2a',
    description: '一元二次方程 ax² + bx + c = 0 的求根公式'
  },
  {
    id: 2,
    subject: '物理',
    category: '力学',
    name: '牛顿第二定律',
    formula: 'F = ma',
    description: '物体的加速度与作用力成正比，与质量成反比'
  }
]
