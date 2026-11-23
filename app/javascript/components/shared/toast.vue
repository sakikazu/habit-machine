<comment>
  親からpropsを通じて値を渡し、子から親に値の更新を指図もでき、親で更新された時も子で検知できる仕組みにしている
</comment>

<template lang="pug">
  .app-toast(v-if="showable" :class="{'app-toast--error': isError}" :role="isError ? 'alert' : 'status'" :aria-live="isError ? 'assertive' : 'polite'")
    .app-toast__header
      span.app-toast__icon(aria-hidden="true") {{ isError ? '!' : '✓' }}
      strong {{ isError ? 'エラー' : '完了' }}
      small たったいま
      button.app-toast__close(type="button" aria-label="閉じる" @click="hide") ×
    .app-toast__body {{ message }}
</template>

<script>
export default {
  inheritAttrs: false, // 非prop属性をルート要素に適用したくない場合
  props: {
    showable: {
      type: Boolean,
      default: false,
    },
    isError: {
      type: Boolean,
      default: false,
    },
    message: {
      type: String,
      required: '',
    },
  },
  watch: {
    showable(newVal) {
      if (newVal) {
        this.startTimer()
      } else {
        this.clearTimer()
      }
    },
  },
  data () {
    return {
      hideTimer: null,
    }
  },
  mounted () {
    if (this.showable) this.startTimer()
  },
  beforeUnmount () {
    this.clearTimer()
  },
  methods: {
    startTimer () {
      this.clearTimer()
      this.hideTimer = window.setTimeout(this.hide, 4000)
    },
    clearTimer () {
      if (this.hideTimer) window.clearTimeout(this.hideTimer)
      this.hideTimer = null
    },
    hide () {
      this.clearTimer()
      this.$emit('toast-hidden')
    },
  },
}
</script>

<style scoped lang="sass">
  .app-toast
    position: fixed
    z-index: 2000
    top: 30px
    right: 30px
    width: 340px
    max-width: calc(100vw - 32px)
    overflow: hidden
    border: 1px solid #d1fae5
    border-left: 5px solid #22c55e
    border-radius: 10px
    background-color: #f0fdf4
    box-shadow: 0 12px 30px rgba(21, 128, 61, 0.22)
    color: #1f2937
    animation: app-toast-enter 0.35s cubic-bezier(0.16, 1, 0.3, 1)

    &.app-toast--error
      border-color: #fee2e2
      border-left-color: #ef4444
      background-color: #fef2f2
      box-shadow: 0 12px 30px rgba(185, 28, 28, 0.22)

      .app-toast__icon
        background: #fee2e2
        color: #dc2626

  .app-toast__header
    display: flex
    padding: 12px 12px 4px
    align-items: center
    gap: 8px

    strong
      flex-grow: 1
      font-size: 14px

    small
      color: #6b7280
      font-size: 11px

  .app-toast__icon
    display: inline-flex
    width: 24px
    height: 24px
    flex-shrink: 0
    align-items: center
    justify-content: center
    border-radius: 50%
    background: #dcfce7
    color: #15803d
    font-size: 14px
    font-weight: 700

  .app-toast__close
    display: inline-flex
    width: 28px
    height: 28px
    padding: 0
    align-items: center
    justify-content: center
    border: 0
    border-radius: 50%
    background: transparent
    color: #6b7280
    cursor: pointer
    font-size: 22px
    line-height: 1

    &:hover
      background: #f3f4f6
      color: #111827

  .app-toast__body
    padding: 4px 48px 14px 44px
    color: #374151
    font-size: 14px
    line-height: 1.5

  @keyframes app-toast-enter
    from
      opacity: 0
      transform: translateX(24px) scale(0.96)
    to
      opacity: 1
      transform: translateX(0) scale(1)

  @media (max-width: 575px)
    .app-toast
      top: 16px
      right: 16px
      width: calc(100vw - 32px)

  @media (prefers-reduced-motion: reduce)
    .app-toast
      animation: none
</style>
