<template>
  <div class="not-found-page">
    <div class="container">
      <div class="not-found-content">
        <div class="error-icon">
          <span class="error-code">404</span>
        </div>
        <h1>页面未找到</h1>
        <p>抱歉，您访问的页面不存在或已被移除。</p>
        <div class="actions">
          <a-button type="primary" size="large" @click="$router.push('/')"> 返回首页 </a-button>
          <a-button size="large" @click="$router.go(-1)"> 返回上页 </a-button>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
// 404页面组件
</script>

<style lang="less" scoped>
.not-found-page {
  min-height: 80vh;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #7b99f3 0%, #764ba2 100%);

  .container {
    max-width: 600px;
    margin: 0 auto;
    padding: 0 24px;
  }

  .not-found-content {
    text-align: center;
    color: white;

    .error-icon {
      margin-bottom: 32px;

      .error-code {
        font-size: 120px;
        font-weight: 900;
        text-shadow: 0 0 20px rgba(255, 255, 255, 0.5);
      }
    }
  }
}
</style>
