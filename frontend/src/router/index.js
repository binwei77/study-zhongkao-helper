import { createRouter, createWebHistory } from 'vue-router'

// 路由配置
const routes = [
  {
    path: '/',
    redirect: '/login'
  },
  // 认证路由
  {
    path: '/login',
    name: 'Login',
    component: () => import('../views/Auth/Login.vue'),
    meta: { requiresGuest: true }
  },
  {
    path: '/register',
    name: 'Register',
    component: () => import('../views/Auth/Register.vue'),
    meta: { requiresGuest: true }
  },
  // 学生端路由
  {
    path: '/student',
    name: 'StudentLayout',
    component: () => import('../views/Student/Profile.vue'),
    meta: { requiresAuth: true, role: 'student' },
    children: [
      {
        path: '',
        redirect: '/student/paper-upload'
      },
      {
        path: 'paper-upload',
        name: 'PaperUpload',
        component: () => import('../views/Student/PaperUpload.vue')
      },
      {
        path: 'analysis',
        name: 'Analysis',
        component: () => import('../views/Student/Analysis.vue')
      },
      {
        path: 'practice',
        name: 'Practice',
        component: () => import('../views/Student/Practice.vue')
      },
      {
        path: 'wrong-book',
        name: 'WrongBook',
        component: () => import('../views/Student/WrongBook.vue')
      },
      {
        path: 'profile',
        name: 'StudentProfile',
        component: () => import('../views/Student/Profile.vue')
      }
    ]
  },
  // 家长端路由
  {
    path: '/parent',
    name: 'ParentLayout',
    component: () => import('../views/Parent/Dashboard.vue'),
    meta: { requiresAuth: true, role: 'parent' },
    children: [
      {
        path: '',
        redirect: '/parent/dashboard'
      },
      {
        path: 'dashboard',
        name: 'ParentDashboard',
        component: () => import('../views/Parent/Dashboard.vue')
      },
      {
        path: 'student-info',
        name: 'StudentInfo',
        component: () => import('../views/Parent/StudentInfo.vue')
      },
      {
        path: 'reports',
        name: 'Reports',
        component: () => import('../views/Parent/Reports.vue')
      },
      {
        path: 'reminders',
        name: 'Reminders',
        component: () => import('../views/Parent/Reminders.vue')
      }
    ]
  },
  // 工具路由
  {
    path: '/tools',
    name: 'ToolsLayout',
    meta: { requiresAuth: true },
    children: [
      {
        path: 'formula-input',
        name: 'FormulaInput',
        component: () => import('../views/Tools/FormulaInput.vue')
      },
      {
        path: 'formula-library',
        name: 'FormulaLibrary',
        component: () => import('../views/Tools/FormulaLibrary.vue')
      },
      {
        path: 'geometry-draw',
        name: 'GeometryDraw',
        component: () => import('../views/Tools/GeometryDraw.vue')
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

// 路由守卫
router.beforeEach((to, from, next) => {
  const token = localStorage.getItem('token')
  const userRole = localStorage.getItem('userRole')

  // 需要登录但未登录
  if (to.meta.requiresAuth && !token) {
    next('/login')
    return
  }

  // 已登录但访问登录/注册页面
  if (to.meta.requiresGuest && token) {
    if (userRole === 'student') {
      next('/student')
    } else if (userRole === 'parent') {
      next('/parent')
    } else {
      next()
    }
    return
  }

  // 角色权限检查
  if (to.meta.role) {
    if (to.meta.role !== userRole) {
      // 角色不匹配，重定向到对应端
      if (userRole === 'student') {
        next('/student')
      } else if (userRole === 'parent') {
        next('/parent')
      } else {
        next('/login')
      }
      return
    }
  }

  next()
})

export default router
