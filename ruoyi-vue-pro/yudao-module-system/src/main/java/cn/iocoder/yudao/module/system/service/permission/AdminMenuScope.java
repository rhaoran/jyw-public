package cn.iocoder.yudao.module.system.service.permission;

import cn.iocoder.yudao.module.system.dal.dataobject.permission.MenuDO;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/** 管理端首页由前端提供。动态菜单仅保留系统管理、基础设施及其子菜单和按钮。 */
public final class AdminMenuScope {

    private static final Set<String> ROOT_PATHS = Set.of("/system", "/infra");

    private AdminMenuScope() {
    }

    /** 从已授权的菜单中按父子关系筛选，兼容已有数据库及不同的菜单编号。 */
    public static List<MenuDO> filter(List<MenuDO> menus) {
        Map<Long, List<Long>> children = new HashMap<>();
        ArrayDeque<Long> pending = new ArrayDeque<>();
        for (MenuDO menu : menus) {
            if (MenuDO.ID_ROOT.equals(menu.getParentId())) {
                if (menu.getPath() != null && ROOT_PATHS.contains(menu.getPath())) {
                    pending.add(menu.getId());
                }
            } else {
                children.computeIfAbsent(menu.getParentId(), key -> new ArrayList<>()).add(menu.getId());
            }
        }
        Set<Long> allowed = new HashSet<>();
        while (!pending.isEmpty()) {
            Long id = pending.removeFirst();
            if (allowed.add(id)) {
                pending.addAll(children.getOrDefault(id, List.of()));
            }
        }
        // 保持原有顺序，调用方还会排序并从路由树中移除按钮。
        List<MenuDO> result = new ArrayList<>();
        for (MenuDO menu : menus) {
            if (allowed.contains(menu.getId())) {
                result.add(menu);
            }
        }
        return result;
    }

}
