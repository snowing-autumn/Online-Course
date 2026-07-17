<template>
  <a-layout-footer class="app-footer" :class="{ simple: isSimple }">
    <div class="footer-content">
      <div v-if="!isSimple" class="footer-main">
        <div class="footer-section">
          <div class="footer-logo">
            <h3>在线课程平台</h3>
            <p>专业的在线教育服务平台</p>
          </div>
        </div>

        <div class="footer-section">
          <h4>单位信息</h4>
          <p>教育科技有限公司</p>
          <p>地址：北京市海淀区教育大街123号</p>
          <p>邮编：100000</p>
        </div>

        <div class="footer-section">
          <h4>联系方式</h4>
          <p>客服热线：400-123-4567</p>
          <p>邮箱：service@example.com</p>
          <p>工作时间：周一至周五 9:00-18:00</p>
        </div>

        <div class="footer-section">
          <h4>关于我们</h4>
          <p class="slogan">"让学习更简单，让知识更有价值"</p>
          <div class="social-links">
            <a-space>
              <a-button type="link" size="small">微信</a-button>
              <a-button type="link" size="small">微博</a-button>
              <a-button type="link" size="small">QQ</a-button>
            </a-space>
          </div>
        </div>
      </div>

      <a-divider v-if="!isSimple" />

      <div class="footer-bottom">
        <div class="copyright">
          <span>© 2024 在线课程平台 版权所有</span>
          <a-divider type="vertical" />
          <span>ICP备案号：京ICP备12345678号</span>
        </div>
        <div class="links">
          <a-space split="|">
            <a-button type="link" size="small">隐私政策</a-button>
            <a-button type="link" size="small">服务条款</a-button>
            <a-button type="link" size="small">帮助中心</a-button>
          </a-space>
        </div>
      </div>
    </div>
  </a-layout-footer>
</template>

<script setup lang="ts">
interface Props {
  isSimple?: boolean
}

defineProps<Props>()
</script>

<style lang="less" scoped>
.app-footer {
  &.simple {
    padding: 16px 0;
  }

  .footer-content {
    max-width: 1200px;
    margin: 0 auto;
    padding: 0 24px;
  }

  .footer-main {
    display: grid;
    grid-template-columns: 2fr 1fr 1fr 1fr;
    gap: 40px;
    padding: 40px 0 20px;

    .footer-logo {
      h3 {
        color: #1890ff;
      }
    }
  }

  .footer-bottom {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 16px 0;

    .links {
      .ant-btn-link {
        color: #666;
        &:hover {
          color: #1890ff;
        }
      }
    }
  }
}
</style>
