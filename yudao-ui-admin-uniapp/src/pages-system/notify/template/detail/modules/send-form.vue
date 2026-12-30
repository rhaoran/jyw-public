<script lang="ts" setup>
import type { FormInstance } from '@wot-ui/ui/components/wd-form/types'
import type { NotifyTemplateRespVO } from '@/api/system/notify/template'

import { computed, ref, watch } from 'vue'

import { useToast } from '@wot-ui/ui/components/wd-toast'

import { sendNotify } from '@/api/system/notify/template'
import UserFormPicker from '@/components/system-select/user-form-picker.vue'
import { UserTypeEnum } from '@/utils/constants'
import { createFormSchema } from '@/utils/wot'

const props = defineProps<{
  modelValue: boolean
  template?: NotifyTemplateRespVO
}>()

const emit = defineEmits<{
  'update:modelValue': [value: boolean]
  'success': []
}>()

const toast = useToast()

const visible = computed({
  get() {
    return props.modelValue
  },
  set(value: boolean) {
    emit('update:modelValue', value)
  },
}) // 发送弹窗显示状态
const sendLoading = ref(false)
const sendFormData = ref({
  content: '',
  userId: undefined as number | undefined,
  templateParams: {} as Record<string, string>,
})
const sendFormSchema = createFormSchema(() => ({
  userId: [{ required: true, message: '接收人不能为空' }],
  ...Object.fromEntries(
    (props.template?.params || []).map(param => [
      `templateParams.${param}`,
      [{ required: true, message: `参数 ${param} 不能为空` }],
    ]),
  ),
}))
const sendFormRef = ref<FormInstance>()

/** 重置发送表单 */
function initSendForm() {
  sendFormData.value = {
    content: props.template?.content || '',
    userId: undefined,
    templateParams: {},
  }
  if (props.template?.params) {
    props.template.params.forEach((param) => {
      sendFormData.value.templateParams[param] = ''
    })
  }
}

/** 发送站内信 */
async function handleSendSubmit() {
  // 校验表单
  const { valid } = await sendFormRef.value.validate()
  if (!valid || sendFormData.value.userId == null) {
    return
  }
  sendLoading.value = true
  try {
    // 提交请求
    await sendNotify({
      userId: sendFormData.value.userId,
      userType: UserTypeEnum.ADMIN,
      templateCode: props.template?.code || '',
      templateParams: sendFormData.value.templateParams,
    })
    toast.success('站内信发送成功')
    emit('success')
    visible.value = false
  } finally {
    sendLoading.value = false
  }
}

watch(
  () => props.modelValue,
  (val) => {
    if (val) {
      initSendForm()
    }
  },
)
</script>

<template>
  <wd-popup
    v-model="visible"
    position="bottom"
    closable
    safe-area-inset-bottom
    custom-style="height: 80vh; border-radius: 16rpx 16rpx 0 0; overflow: hidden;"
  >
    <view class="h-full flex flex-col bg-white">
      <!-- 表单内容 -->
      <scroll-view scroll-y class="min-h-0 flex-1">
        <view class="p-24rpx">
          <view class="mb-24rpx text-32rpx text-[#333] font-semibold">
            发送测试站内信
          </view>
          <wd-form ref="sendFormRef" :model="sendFormData" :schema="sendFormSchema">
            <wd-cell-group border>
              <wd-form-item title="模板内容" title-width="180rpx">
                <wd-textarea
                  v-model="sendFormData.content"
                  disabled
                  :rows="3"
                />
              </wd-form-item>
              <UserFormPicker
                v-model="sendFormData.userId"
                label="接收人"
                label-width="180rpx"
                prop="userId"
                placeholder="请选择接收人"
              />
              <!-- 动态参数 -->
              <template v-for="param in template?.params" :key="param">
                <wd-form-item :title="`参数 ${param}`" title-width="180rpx" :prop="`templateParams.${param}`">
                  <wd-input
                    v-model="sendFormData.templateParams[param]"
                    clearable
                    :placeholder="`请输入参数 ${param}`"
                  />
                </wd-form-item>
              </template>
            </wd-cell-group>
          </wd-form>
        </view>
      </scroll-view>

      <!-- 底部操作 -->
      <view class="border-t border-[#f0f0f0] bg-white p-24rpx">
        <wd-button type="primary" block :loading="sendLoading" @click="handleSendSubmit">
          发送
        </wd-button>
      </view>
    </view>
  </wd-popup>
</template>
