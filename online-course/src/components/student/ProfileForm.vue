<template>
  <div class="tab-content">
    <h2>个人资料</h2>
    <a-card class="profile-form-card">
      <a-form :model="userProfile" layout="vertical" @finish="updateProfile">
        <a-row :gutter="24">
          <a-col :span="24">
            <div class="avatar-section">
              <a-avatar :size="120" :src="userProfile.avatar" />
              <a-button type="link" class="change-avatar-btn">更换头像</a-button>
            </div>
          </a-col>

          <a-col :span="12">
            <a-form-item label="昵称" name="nickname">
              <a-input v-model:value="userProfile.nickname" />
            </a-form-item>
          </a-col>

          <a-col :span="12">
            <a-form-item label="真实姓名" name="realName">
              <a-input v-model:value="userProfile.realName" />
            </a-form-item>
          </a-col>

          <a-col :span="12">
            <a-form-item label="学校" name="school">
              <a-input v-model:value="userProfile.school" />
            </a-form-item>
          </a-col>

          <a-col :span="12">
            <a-form-item label="手机号" name="phone">
              <a-input v-model:value="userProfile.phone" />
            </a-form-item>
          </a-col>

          <a-col :span="12">
            <a-form-item label="性别" name="gender">
              <a-select v-model:value="userProfile.gender">
                <a-select-option value="MALE">男</a-select-option>
                <a-select-option value="FEMALE">女</a-select-option>
              </a-select>
            </a-form-item>
          </a-col>

          <a-col :span="12">
            <a-form-item label="生日" name="birthday">
              <a-date-picker v-model:value="userProfile.birthday" style="width: 100%" />
            </a-form-item>
          </a-col>

          <a-col :span="24">
            <a-form-item>
              <a-button type="primary" html-type="submit" :loading="saving"> 保存修改 </a-button>
            </a-form-item>
          </a-col>
        </a-row>
      </a-form>
    </a-card>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, computed, onMounted } from 'vue'
import { message } from 'ant-design-vue'
import dayjs from 'dayjs'
import { useUserStore } from '@/stores/user'

const userStore = useUserStore()
const saving = ref(false)

// 用户资料 - 从store初始化
const userProfile = reactive({
  nickname: '',
  realName: '',
  school: '',
  phone: '',
  gender: 'MALE' as 'MALE' | 'FEMALE',
  birthday: dayjs(),
  avatar: '',
})

// 从store获取用户数据
const initializeProfile = () => {
  if (userStore.user) {
    userProfile.nickname = userStore.user.nickname || ''
    userProfile.realName = userStore.user.realName || ''
    userProfile.school = userStore.user.school || ''
    userProfile.phone = userStore.user.phone || ''
    userProfile.gender = userStore.user.gender || 'MALE'
    userProfile.birthday = userStore.user.birthday ? dayjs(userStore.user.birthday) : dayjs()
    userProfile.avatar = userStore.user.avatarUrl || 'https://joeschmoe.io/api/v1/random'
  }
}

// 方法
const updateProfile = async () => {
  saving.value = true
  try {
    // TODO: 需要实现用户资料更新API
    // 暂时模拟API调用
    await new Promise((resolve) => setTimeout(resolve, 1000))

    // 实际应该调用API:
    // await userStore.updateProfile({
    //   nickname: userProfile.nickname,
    //   realName: userProfile.realName,
    //   school: userProfile.school,
    //   phone: userProfile.phone,
    //   gender: userProfile.gender,
    //   birthday: userProfile.birthday.format('YYYY-MM-DD'),
    //   avatarUrl: userProfile.avatar
    // })

    message.success('个人资料更新成功！')
  } catch (error) {
    message.error('更新失败，请稍后重试')
  } finally {
    saving.value = false
  }
}

// 组件挂载时初始化用户资料
onMounted(() => {
  initializeProfile()
})
</script>

<style lang="less" scoped>
.tab-content {
  h2 {
    font-size: 24px;
    font-weight: 600;
  }

  .profile-form-card {
    .avatar-section {
      text-align: center;
      margin-bottom: 32px;

      .change-avatar-btn {
        display: block;
        margin: 16px auto;
      }
    }
  }
}
</style>
