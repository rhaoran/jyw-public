<!-- 首页 -->
<script lang="ts" setup>
import type { NotifyMessageRespVO } from '@/api/system/notify/message'
import type { WorkplaceTotal, Shortcut } from './types'
import { getUnreadNotifyMessageList } from '@/api/system/notify/message'
import { usePermissionStore } from '@/store/modules/permission'

import { useRouter } from 'vue-router'

import { EChartsOption } from 'echarts'

import { set } from '@/utils'
import { formatDate } from '@/utils/date'
import { useUserStore } from '@/store/modules/user'
import { useLocaleStore } from '@/store/modules/locale'

import { pieOptions, barOptions } from './echarts-data'

defineOptions({ name: 'Index' })

const { t } = useI18n()
const router = useRouter()
const userStore = useUserStore()
const loading = ref(true)
const avatar = userStore.getUser.avatar
const username = userStore.getUser.nickname
const pieOptionsData = reactive<EChartsOption>(pieOptions) as EChartsOption
let totalSate = reactive<WorkplaceTotal>({
  project: 0,
  access: 0,
  todo: 0
})

/** 获取统计数 */
async function getCount() {
  const data = {
    project: 40,
    access: 2340,
    todo: 10
  }
  totalSate = Object.assign(totalSate, data)
}

const notice = ref<NotifyMessageRespVO[]>([])
const permissionStore = usePermissionStore()

// 快捷入口只显示当前账号已分配且可见的菜单。
const shortcut = computed<Shortcut[]>(() => {
  const entries = [
    { name: t('router.home'), icon: 'ep:home-filled', url: '/index', color: '#018d71' }
  ]
  for (const route of permissionStore.getRouters) {
    if (route.meta?.hidden || !['/system', '/infra'].includes(route.path)) continue
    const system = route.path === '/system'
    entries.push({
      name: system ? '系统管理' : '基础设施',
      icon: system ? 'ep:setting' : 'ep:monitor',
      url: route.path,
      color: system ? '#409eff' : '#7c3aed'
    })
  }
  return entries
})

/** 用户来源 */
async function getUserAccessSource() {
  const data = [
    { value: 335, name: 'analysis.directAccess' },
    { value: 310, name: 'analysis.mailMarketing' },
    { value: 234, name: 'analysis.allianceAdvertising' },
    { value: 135, name: 'analysis.videoAdvertising' },
    { value: 1548, name: 'analysis.searchEngines' }
  ]
  // 标题与系列名也按当前语言设置（echarts-data 中的取值在模块加载时已固定）
  set(pieOptionsData, 'title.text', t('analysis.userAccessSource'))
  set(pieOptionsData, 'series[0].name', t('analysis.userAccessSource'))
  set(
    pieOptionsData,
    'legend.data',
    data.map((v) => t(v.name))
  )
  pieOptionsData!.series![0].data = data.map((v) => ({ name: t(v.name), value: v.value }))
}
const barOptionsData = reactive<EChartsOption>(barOptions) as EChartsOption

/** 周活跃量 */
async function getWeeklyUserActivity() {
  const data = [
    { value: 13253, name: 'analysis.monday' },
    { value: 34235, name: 'analysis.tuesday' },
    { value: 26321, name: 'analysis.wednesday' },
    { value: 12340, name: 'analysis.thursday' },
    { value: 24643, name: 'analysis.friday' },
    { value: 1322, name: 'analysis.saturday' },
    { value: 1324, name: 'analysis.sunday' }
  ]
  set(barOptionsData, 'title.text', t('analysis.weeklyUserActivity'))
  set(
    barOptionsData,
    'xAxis.data',
    data.map((v) => t(v.name))
  )
  set(barOptionsData, 'series', [
    {
      name: t('analysis.activeQuantity'),
      data: data.map((v) => v.value),
      type: 'bar'
    }
  ])
}

async function getAllApi() {
  try {
    await Promise.all([getCount(), getUserAccessSource(), getWeeklyUserActivity()])
    notice.value = await getUnreadNotifyMessageList()
  } finally {
    loading.value = false
  }
}

// 不刷新页面切换语言后，重新生成图表中的翻译文案
const localeStore = useLocaleStore()
watch(
  () => localeStore.getCurrentLocale.lang,
  () => {
    getUserAccessSource()
    getWeeklyUserActivity()
  }
)

/** 跳转快捷入口 */
function handleShortcutClick(url: string) {
  router.push(url)
}

getAllApi()
</script>

<template>
  <div>
    <ElCard shadow="never">
      <ElSkeleton :loading="loading" animated>
        <ElRow :gutter="16" justify="space-between">
          <ElCol :xl="12" :lg="12" :md="12" :sm="24" :xs="24">
            <div class="flex items-center">
              <ElAvatar :src="avatar" :size="70" class="mr-16px">
                <img src="@/assets/common/avatar.gif" alt="" />
              </ElAvatar>
              <div>
                <div class="text-20px">
                  {{ t('workplace.welcome') }} {{ username }} {{ t('workplace.happyDay') }}
                </div>
                <div class="mt-10px text-14px text-gray-500">
                  {{ t('workplace.toady') }}，20℃ - 32℃！
                </div>
              </div>
            </div>
          </ElCol>
          <ElCol :xl="12" :lg="12" :md="12" :sm="24" :xs="24">
            <div class="h-70px flex items-center justify-end lt-sm:mt-10px">
              <div class="px-8px text-right">
                <div class="mb-16px text-14px text-gray-400">{{ t('workplace.project') }}</div>
                <CountTo
                  class="text-20px"
                  :start-val="0"
                  :end-val="totalSate.project"
                  :duration="2600"
                />
              </div>
              <ElDivider direction="vertical" />
              <div class="px-8px text-right">
                <div class="mb-16px text-14px text-gray-400">{{ t('workplace.toDo') }}</div>
                <CountTo
                  class="text-20px"
                  :start-val="0"
                  :end-val="totalSate.todo"
                  :duration="2600"
                />
              </div>
              <ElDivider direction="vertical" border-style="dashed" />
              <div class="px-8px text-right">
                <div class="mb-16px text-14px text-gray-400">{{ t('workplace.access') }}</div>
                <CountTo
                  class="text-20px"
                  :start-val="0"
                  :end-val="totalSate.access"
                  :duration="2600"
                />
              </div>
            </div>
          </ElCol>
        </ElRow>
      </ElSkeleton>
    </ElCard>
  </div>

  <ElRow class="mt-8px" :gutter="8" justify="space-between">
    <ElCol :xl="16" :lg="16" :md="24" :sm="24" :xs="24" class="mb-8px">
      <ElCard shadow="never">
        <ElSkeleton :loading="loading" animated>
          <ElRow :gutter="20" justify="space-between">
            <ElCol :xl="10" :lg="10" :md="24" :sm="24" :xs="24">
              <ElCard shadow="hover" class="mb-8px">
                <ElSkeleton :loading="loading" animated>
                  <Echart :options="pieOptionsData" :height="280" />
                </ElSkeleton>
              </ElCard>
            </ElCol>
            <ElCol :xl="14" :lg="14" :md="24" :sm="24" :xs="24">
              <ElCard shadow="hover" class="mb-8px">
                <ElSkeleton :loading="loading" animated>
                  <Echart :options="barOptionsData" :height="280" />
                </ElSkeleton>
              </ElCard>
            </ElCol>
          </ElRow>
        </ElSkeleton>
      </ElCard>
    </ElCol>
    <ElCol :xl="8" :lg="8" :md="24" :sm="24" :xs="24" class="mb-8px">
      <ElCard shadow="never">
        <template #header>
          <div class="h-3 flex justify-between">
            <span>{{ t('workplace.shortcutOperation') }}</span>
          </div>
        </template>
        <ElSkeleton :loading="loading" animated>
          <ElRow>
            <ElCol v-for="item in shortcut" :key="`team-${item.name}`" :span="8" class="mb-8px">
              <div class="flex items-center">
                <Icon :icon="item.icon" class="mr-8px" :style="{ color: item.color }" />
                <ElLink type="default" underline="never" @click="handleShortcutClick(item.url)">
                  {{ item.name }}
                </ElLink>
              </div>
            </ElCol>
          </ElRow>
        </ElSkeleton>
      </ElCard>
      <ElCard shadow="never" class="mt-8px">
        <template #header>
          <div class="h-3 flex justify-between">
            <span>{{ t('layout.message') }}</span>
            <ElLink
              type="primary"
              underline="never"
              @click="router.push({ name: 'MyNotifyMessage' })"
            >
              {{ t('action.more') }}
            </ElLink>
          </div>
        </template>
        <ElSkeleton :loading="loading" animated>
          <ElEmpty v-if="!notice.length" :image-size="70" />
          <div v-for="item in notice" :key="item.id" class="mb-12px">
            <div class="truncate">{{ item.templateContent }}</div>
            <div class="mt-4px text-12px text-gray-400">
              {{ item.templateNickname }} · {{ formatDate(item.createTime) }}
            </div>
          </div>
        </ElSkeleton>
      </ElCard>
    </ElCol>
  </ElRow>
</template>
