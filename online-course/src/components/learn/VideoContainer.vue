<template>
  <main class="video-main">
    <div class="video-content">
      <video class="video-player" ref="videoPlayer" controls src="/videos/1.mp4"></video>
      <!-- 视频控制栏 -->
      <div class="video-controls">
        <a-button @click="$emit('previous-lesson')" :disabled="!hasPreviousLesson">
          <LeftOutlined /> 上一节
        </a-button>
        <a-button type="primary" @click="togglePlayPause">
          <PlayCircleOutlined v-if="!isPlaying" />
          <PauseCircleOutlined v-else />
          {{ isPlaying ? '暂停' : '播放' }}
        </a-button>
        <a-button @click="$emit('next-lesson')" :disabled="!hasNextLesson">
          下一节
          <RightOutlined />
        </a-button>
      </div>
    </div>
  </main>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import type { Lesson } from '@/interface/inferface'
import {
  PlayCircleOutlined,
  PauseCircleOutlined,
  LeftOutlined,
  RightOutlined,
} from '@ant-design/icons-vue'

interface Props {
  currentLesson: Lesson | null
  hasPreviousLesson: boolean
  hasNextLesson: boolean
}

const videoPlayer = ref()

defineProps<Props>()

const isPlaying = ref(false)

const togglePlayPause = () => {
  if (isPlaying.value) {
    videoPlayer.value.pause()
  } else {
    videoPlayer.value.play()
  }
  isPlaying.value = !isPlaying.value
  emit('play-pause', isPlaying.value)
}

const emit = defineEmits(['play-pause', 'previous-lesson', 'next-lesson'])
</script>

<style lang="less" scoped>
.video-main {
  flex: 1;

  .video-content {
    .video-player {
      position: relative;
      width: 100%;
      height: 400px;
      background: #000;
      overflow: hidden;
      margin-bottom: 16px;
    }

    .video-controls {
      display: flex;
      justify-content: center;
    }
  }
}
</style>
