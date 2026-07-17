<template>
  <div class="comments-section">
    <a-card title="讨论区" class="comments-card">
      <div class="comment-form">
        <a-textarea v-model:value="newComment" placeholder="写下你的想法..." :rows="3" />
        <div class="comment-actions">
          <a-button type="primary" @click="submitComment">发表评论</a-button>
        </div>
      </div>

      <div class="comments-list">
        <div v-for="comment in comments" :key="comment.id" class="comment-item">
          <div class="comment-header">
            <a-avatar :src="comment.userAvatarUrl" :size="32" />
            <div class="comment-meta">
              <span class="username">{{ comment.userNickname }}</span>
              <span class="comment-date">{{ comment.createdAt }}</span>
              <a-tag v-if="comment.isTop" color="red" size="small">置顶</a-tag>
            </div>
          </div>
          <div class="comment-content">
            <p>{{ comment.content }}</p>
          </div>
          <div class="comment-actions">
            <a-button type="text" size="small" @click="toggleReplyForm(comment.id)">
              回复
            </a-button>
            <a-button type="text" size="small" @click="likeComment(comment)">
              <LikeOutlined /> {{ comment.likeCount }}
            </a-button>
          </div>

          <!-- 回复输入框 -->
          <div v-if="activeReplyId === comment.id" class="reply-form">
            <a-textarea v-model:value="replyContent" placeholder="写下你的回复..." />
            <div class="reply-form-actions">
              <a-button size="small" @click="cancelReply">取消</a-button>
              <a-button type="primary" size="small" @click="submitReply(comment)"> 回复 </a-button>
            </div>
          </div>

          <!-- 回复列表 -->
          <div v-if="comment.replies?.length" class="replies-list">
            <div v-for="reply in comment.replies" :key="reply.id" class="reply-item">
              <div class="reply-header">
                <a-avatar :src="reply.userAvatarUrl" :size="24" />
                <span class="reply-username">{{ reply.userNickname }}</span>
                <span class="reply-date">{{ reply.createdAt }}</span>
              </div>
              <div class="reply-content">
                <p>{{ reply.content }}</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </a-card>
  </div>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { message } from 'ant-design-vue'
import { LikeOutlined } from '@ant-design/icons-vue'
import type { Comment } from '@/interface/inferface'

interface Props {
  comments: Comment[]
}

interface Emits {
  (e: 'comment-submit', content: string): void
  (e: 'comment-reply', commentId: number, content: string): void
  (e: 'comment-like', comment: Comment): void
}

defineProps<Props>()
const emit = defineEmits<Emits>()

const newComment = ref('')
const activeReplyId = ref<number | null>(null)
const replyContent = ref('')
const replyLoading = ref(false)

const submitComment = () => {
  if (!newComment.value.trim()) {
    message.warning('请输入评论内容')
    return
  }

  emit('comment-submit', newComment.value)
  newComment.value = ''
}

const toggleReplyForm = (commentId: number) => {
  if (activeReplyId.value === commentId) {
    // 如果当前评论的回复框已经打开，则关闭它
    activeReplyId.value = null
    replyContent.value = ''
  } else {
    // 打开指定评论的回复框，关闭其他的
    activeReplyId.value = commentId
    replyContent.value = ''
  }
}

const cancelReply = () => {
  activeReplyId.value = null
  replyContent.value = ''
}

const submitReply = async (comment: Comment) => {
  if (!replyContent.value.trim()) {
    message.warning('请输入回复内容')
    return
  }

  replyLoading.value = true
  try {
    emit('comment-reply', comment.id, replyContent.value)

    // 清空回复内容并关闭回复框
    replyContent.value = ''
    activeReplyId.value = null

    message.success('回复发表成功')
  } catch (error) {
    console.error('回复发表失败:', error)
  } finally {
    replyLoading.value = false
  }
}

const likeComment = (comment: Comment) => {
  emit('comment-like', comment)
}
</script>

<style lang="less" scoped>
.comment-actions {
  margin-top: 12px;
  text-align: right;
}

.comment-item {
  margin: 16px 0;
  border-bottom: 1px solid #f0f0f0;

  .comment-header {
    display: flex;
    align-items: center;
    gap: 12px;

    .comment-meta {
      display: flex;
      align-items: center;
      gap: 8px;

      .username {
        font-weight: 500;
        color: #333;
      }
      .comment-date {
        font-size: 12px;
        color: #999;
      }
    }
  }

  .comment-content {
    padding-left: 44px;
  }

  .comment-actions {
    padding-left: 44px;
  }

  .reply-form {
    margin-top: 12px;
    padding-left: 44px;
    padding: 12px;
    background: #fafafa;
    border-radius: 8px;
    border: 1px solid #e8e8e8;

    .reply-form-actions {
      margin-top: 8px;
      display: flex;
      justify-content: flex-end;
      gap: 8px;
    }
  }

  .replies-list {
    padding-left: 44px;

    .reply-item {
      margin-bottom: 12px;
      padding: 12px;
      background: #fafafa;
      border-radius: 6px;

      .reply-header {
        display: flex;
        align-items: center;
        gap: 8px;
        margin-bottom: 8px;

        .reply-date {
          font-size: 12px;
          color: #999;
        }
      }
    }
  }
}
</style>
