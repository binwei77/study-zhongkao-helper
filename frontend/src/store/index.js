import { defineStore } from 'pinia'
import { ref } from 'vue'

export const useUserStore = defineStore('user', () => {
  const token = ref(localStorage.getItem('token') || '')
  const userInfo = ref(JSON.parse(localStorage.getItem('userInfo') || '{}'))
  const userRole = ref(localStorage.getItem('userRole') || '')

  // 设置用户信息
  function setUserInfo(info, role, authToken) {
    userInfo.value = info
    userRole.value = role
    token.value = authToken
    localStorage.setItem('userInfo', JSON.stringify(info))
    localStorage.setItem('userRole', role)
    localStorage.setItem('token', authToken)
  }

  // 清除用户信息
  function clearUserInfo() {
    userInfo.value = {}
    userRole.value = ''
    token.value = ''
    localStorage.removeItem('userInfo')
    localStorage.removeItem('userRole')
    localStorage.removeItem('token')
  }

  // 检查是否登录
  function isLoggedIn() {
    return !!token.value
  }

  // 检查角色
  function hasRole(role) {
    return userRole.value === role
  }

  return {
    token,
    userInfo,
    userRole,
    setUserInfo,
    clearUserInfo,
    isLoggedIn,
    hasRole
  }
})
