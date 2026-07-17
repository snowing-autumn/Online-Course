<template>
  <a-layout-header class="app-header">
    <div class="header-content">
      <div class="header-left">
        <div class="logo" @click="$router.push('/')">
          <span>在线课程平台</span>
        </div>
        <!-- 桌面端导航菜单 -->
        <a-menu mode="horizontal" theme="dark" class="nav-menu desktop-nav">
          <a-menu-item key="courses" @click="$router.push('/courselist')"> 所有课程 </a-menu-item>
          <a-menu-item key="certification" @click="$router.push('/schoollist')">
            合作学校认证
          </a-menu-item>
        </a-menu>
      </div>

      <div class="header-right">
        <!-- 移动端下拉菜单按钮 -->
        <div class="mobile-menu-btn">
          <a-dropdown v-model:open="mobileMenuOpen">
            <a-button type="link" class="menu-toggle-btn">
              <MenuOutlined />
            </a-button>
            <template #overlay>
              <a-menu class="mobile-dropdown-menu">
                <a-menu-item key="mobile-courses" @click="handleMobileMenuClick('/courselist')">
                  所有课程
                </a-menu-item>
                <a-menu-item
                  key="mobile-certification"
                  @click="handleMobileMenuClick('/schoollist')"
                >
                  合作学校认证
                </a-menu-item>
                <a-menu-divider />
                <a-menu-item v-if="userStore.isLoggedIn" @click="handleMobileMenuClick('/profile')">
                  个人中心
                </a-menu-item>
                <a-menu-item
                  v-if="userStore.isLoggedIn && userStore.isTeacher"
                  @click="handleMobileMenuClick('/teacher/dashboard')"
                >
                  教师后台
                </a-menu-item>
                <a-menu-item v-if="userStore.isLoggedIn" @click="handleMobileLogout">
                  退出登录
                </a-menu-item>
                <a-menu-item v-if="!userStore.isLoggedIn" @click="handleMobileMenuClick('/auth')">
                  登录/注册
                </a-menu-item>
              </a-menu>
            </template>
          </a-dropdown>
        </div>

        <!-- 桌面端用户菜单 -->
        <div v-if="userStore.isLoggedIn" class="user-menu desktop-user">
          <a-dropdown>
            <a-button type="link" class="user-btn">
              <a-avatar :src="userStore.user?.avatarUrl" size="small" />
              {{ userStore.user?.nickname }}
              <DownOutlined />
            </a-button>
            <template #overlay>
              <a-menu>
                <a-menu-item @click="$router.push('/profile')"> 个人中心 </a-menu-item>
                <a-menu-item v-if="userStore.isTeacher" @click="$router.push('/teacher/dashboard')">
                  教师后台
                </a-menu-item>
                <a-menu-divider />
                <a-menu-item @click="logout"> 退出登录 </a-menu-item>
              </a-menu>
            </template>
          </a-dropdown>
        </div>
        <div v-else class="auth-buttons desktop-auth">
          <a-button type="link" @click="router.push('/auth')">登录</a-button>
          <a-button type="primary" @click="router.push('/auth')">注册</a-button>
        </div>
      </div>
    </div>
  </a-layout-header>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { DownOutlined, MenuOutlined } from '@ant-design/icons-vue'
import router from '@/router'
import { useUserStore } from '@/stores/user'

const userStore = useUserStore()
const mobileMenuOpen = ref(false) // 移动端菜单开关状态

const logout = () => {
  userStore.logout()
  router.push('/auth')
}

// 处理移动端菜单点击
const handleMobileMenuClick = (path: string) => {
  mobileMenuOpen.value = false // 关闭下拉菜单
  router.push(path)
}

// 处理移动端登出
const handleMobileLogout = () => {
  mobileMenuOpen.value = false // 关闭下拉菜单
  logout()
}
</script>

<style lang="less" scoped>
.app-header {
  .header-content {
    max-width: 1200px;
    margin: 0 auto;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 0 16px;
  }

  .header-left {
    display: flex;
    align-items: center;

    .logo {
      margin-right: 40px;
      font-weight: bold;
      color: #fff;
      cursor: pointer;

      &:hover {
        color: #1890ff;
      }
    }
  }

  .header-right {
    display: flex;
    align-items: center;
    .user-btn {
      color: #fff;

      &:hover {
        color: #1890ff;
      }
    }

    .auth-buttons {
      .ant-btn-link {
        color: #fff;

        &:hover {
          color: #1890ff;
        }
      }
    }

    .mobile-menu-btn {
      display: none;

      .menu-toggle-btn {
        color: #fff;
        padding: 0 12px;

        &:hover {
          color: #1890ff;
        }
      }
    }
  }
}
@media (min-width: 768px) {
  .app-header {
    .header-left {
      .desktop-nav {
        display: block;
      }
    }
  }
}

@media (max-width: 768px) {
  .app-header {
    .header-content {
      padding: 0 12px;
    }

    .header-left {
      .logo {
        margin-right: 20px;
      }

      .desktop-nav {
        display: none;
      }
    }

    .header-right {
      .desktop-user,
      .desktop-auth {
        display: none;
      }

      .mobile-menu-btn {
        display: block;
      }
    }
  }
}
</style>
