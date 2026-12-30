type AdminModule = {
  name: string
  icon: string
  color: string
}

// 动态路由和首页快捷入口共用根路径。这里只描述模块，不授予菜单权限。
const adminModules = new Map<string, AdminModule>([
  ['/system', { name: '系统管理', icon: 'ep:setting', color: '#409eff' }],
  ['/infra', { name: '基础设施', icon: 'ep:monitor', color: '#7c3aed' }],
  ['/jyw-base', { name: '公共业务', icon: 'ep:folder-opened', color: '#0d9488' }],
  ['/video', { name: '视频生成', icon: 'ep:video-camera', color: '#2563eb' }],
  ['/live', { name: '抖音直播', icon: 'ep:video-play', color: '#e11d48' }]
])

export const getAdminModule = (path: string) => adminModules.get(path)

// 新模块分期上线。只挂载当前构建中确实存在的本模块页面，去掉空目录和过期菜单。
export const selectAdminRoutes = (
  routes: AppCustomRouteRecordRaw[],
  hasView: (component: string) => boolean
): AppCustomRouteRecordRaw[] => {
  const selectBranch = (
    route: AppCustomRouteRecordRaw,
    root: string
  ): AppCustomRouteRecordRaw[] => {
    if (route.children?.length) {
      const children = route.children.flatMap((child) => selectBranch(child, root))
      if (!children.length) return []
      // 仅剩隐藏详情页时保留路由，避免把无可见落地页的目录放到首页。
      const visible = route.visible && children.some((child) => child.visible)
      return [{ ...route, visible, children }]
    }
    const view = route.component?.split(/[?#]/, 1)[0].replace(/^\/+/, '')
    if (!view?.startsWith(root + '/') || view.includes('/components/')) return []
    return hasView(view) ? [route] : []
  }

  return routes.flatMap((route) => {
    if (!getAdminModule(route.path)) return []
    // 保留原有模块对旧版菜单、外链及省略组件路径的兼容处理。
    if (route.path === '/system' || route.path === '/infra') return [route]
    return selectBranch(route, route.path.slice(1))
  })
}
