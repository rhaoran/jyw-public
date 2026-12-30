import type { MenuGroupConfig } from './types'

import infra from './modules/infra'
import jywBase from './modules/jyw-base'
import live from './modules/live'
import system from './modules/system'
import video from './modules/video'

// 各业务只维护自己的菜单文件。工作台按权限过滤菜单项并跳过空分组。
export const menuGroups: MenuGroupConfig[] = [system, infra, jywBase, video, live]
  .sort((a, b) => a.order - b.order)
  .map(({ order: _order, ...group }) => group)
