import type { MenuGroupConfig, MenuModuleType } from './types'

const menuModuleFiles = import.meta.glob<MenuModuleType>('./modules/**/*.ts', {
  eager: true,
})

/** 合并菜单模块的默认导出：按 order 升序排列，并去掉 order */
function mergeMenuModules(menuModules: Record<string, MenuModuleType>): MenuGroupConfig[] {
  return Object.values(menuModules)
    .map(menuModule => menuModule.default)
    .sort((a, b) => a.order - b.order)
    .map(({ order: _order, ...group }) => group)
}

// 移动端工作台仅展示首页之外的两个业务分组；其他模块保留源码，但不加入菜单展示。
const VISIBLE_MENU_GROUP_KEYS = new Set(['system', 'infra'])

export const menuGroups: MenuGroupConfig[] = mergeMenuModules(menuModuleFiles)
  .filter(group => VISIBLE_MENU_GROUP_KEYS.has(group.key)) // 工作台菜单分组，按各模块的 order 排序
