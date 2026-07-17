<template>
  <div class="price-info">
    <span v-if="props.isFree" class="free-tag">免费</span>
    <div v-else class="price-wrapper">
      <span v-if="props.originalPrice && props.originalPrice > props.price" class="original-price">
        ¥{{ props.originalPrice }}
      </span>
      <span class="current-price">¥{{ props.price }}</span>
      <a-tag v-if="props.discount" color="red" class="discount-tag">
        限时{{ props.discount }}折
      </a-tag>
    </div>
  </div>
</template>
<script setup lang="ts">
const props = defineProps(['isFree', 'originalPrice', 'price', 'discount'])
</script>

<style scoped>
.price-info {
  display: flex;
  align-items: center;
  gap: 8px;

  .free-tag {
    color: #52c41a;
    font-weight: 600;
  }

  .price-wrapper {
    display: flex;
    align-items: center;
    gap: 8px;

    .original-price {
      color: #999;
      text-decoration: line-through;
    }

    .current-price {
      color: #ff4d4f;
      font-weight: 600;
    }
  }
}
</style>
