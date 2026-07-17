<template>
  <div class="login-page">
    <a-card class="login-card" bordered>
      <a-tabs v-model:activeKey="activeKey" centered>
        <!-- 登录 -->
        <a-tab-pane key="login" tab="登录">
          <a-form layout="vertical" :model="loginForm" @finish="handleLogin">
            <a-form-item
              name="email"
              label="邮箱"
              :rules="[
                { required: true, message: '请输入邮箱' },
                { type: 'email', message: '邮箱格式不正确' },
              ]"
            >
              <a-input v-model:value="loginForm.email" placeholder="请输入邮箱" />
            </a-form-item>

            <a-form-item
              name="password"
              label="密码"
              :rules="[{ required: true, message: '请输入密码' }]"
            >
              <a-input-password v-model:value="loginForm.password" placeholder="请输入密码" />
            </a-form-item>

            <a-form-item>
              <a-button type="primary" html-type="submit" block> 登录 </a-button>
            </a-form-item>
          </a-form>
        </a-tab-pane>

        <!-- 注册 -->
        <a-tab-pane key="register" tab="注册">
          <a-form layout="vertical" :model="registerForm" @finish="handleRegister">
            <a-form-item
              name="email"
              label="邮箱"
              :rules="[
                { required: true, message: '请输入邮箱' },
                { type: 'email', message: '邮箱格式不正确' },
              ]"
            >
              <a-input v-model:value="registerForm.email" placeholder="请输入邮箱" />
            </a-form-item>

            <a-form-item
              name="nickname"
              label="昵称"
              :rules="[{ required: true, message: '请输入昵称' }]"
            >
              <a-input v-model:value="registerForm.nickname" placeholder="请输入昵称" />
            </a-form-item>

            <a-form-item
              name="password"
              label="密码"
              :rules="[{ required: true, message: '请输入密码' }]"
            >
              <a-input-password v-model:value="registerForm.password" placeholder="请输入密码" />
            </a-form-item>

            <a-form-item>
              <a-button type="primary" html-type="submit" block> 注册 </a-button>
            </a-form-item>
          </a-form>
        </a-tab-pane>
      </a-tabs>
    </a-card>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useUserStore } from '@/stores/user'

const userStore = useUserStore()
const router = useRouter()
const route = useRoute()
const activeKey = ref('login')

// 登录表单
const loginForm = ref({
  email: '',
  password: '',
})

// 注册表单
const registerForm = ref({
  email: '',
  nickname: '',
  password: '',
})

const handleLogin = async () => {
  try {
    await userStore.login({
      email: loginForm.value.email,
      password: loginForm.value.password,
    })
    const redirect = (route.query.redirect as string) || '/'
    router.push(redirect)
  } catch (error) {
    alert(error)
  }
}

const handleRegister = async () => {
  try {
    await userStore.register({
      email: registerForm.value.email,
      nickname: registerForm.value.nickname,
      password: registerForm.value.password,
    })
    alert('注册成功，请登录')
    activeKey.value = 'login' // 切换到登录标签页
  } catch (error) {
    alert(error)
  }
}
</script>

<style lang="less" scoped>
.login-page {
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 80vh;
  background-image: url('/images/auth.png');
  background-size: cover;
}

.login-card {
  width: 380px;
}
</style>
