<template>
  <a-card class="course-card" :hoverable="true">
    <div class="card-content">
      <div class="card-left">
        <div class="course-cover">
          <img src="/images/redmage.png" alt="萨雷安魔法大学" />
        </div>
      </div>

      <div class="card-right">
        <div class="course-info">
          <h3 class="course-title">萨雷安魔法大学</h3>
          <p class="course-description">一所著名的魔法学院，提供各种魔法课程。</p>
        </div>
      </div>
    </div>
  </a-card>
</template>

<style lang="less" scoped>
.card-left {
  flex-shrink: 0;
  width: 200px;

  .course-cover {
    position: relative;
    height: 120px;
    width: 120px;
    border-radius: 6px;
    overflow: hidden;
    margin-bottom: 8px;

    img {
      width: 100%;
      height: 100%;
      object-fit: cover;
    }
  }
}
</style>
