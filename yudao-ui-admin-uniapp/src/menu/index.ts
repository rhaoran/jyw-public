import type { MenuGroupConfig } from './types'

import infra from './modules/infra'
import system from './modules/system'

// 仅加载已接入的业务分组，页面权限由工作台按当前用户过滤。
export const menuGroups: MenuGroupConfig[] = [system, infra]
  .sort((a, b) => a.order - b.order)
  .map(({ order: _order, ...group }) => group)
