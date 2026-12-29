package cn.iocoder.yudao.module.system.service.permission;

import cn.iocoder.yudao.module.system.dal.dataobject.permission.MenuDO;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class AdminMenuScopeTest {

    @Test
    void retainsOnlyAuthorizedBranchesIncludingButtonsRegardlessOfOrder() {
        MenuDO system = menu(71, 0, "/system");
        MenuDO user = menu(72, 71, "user");
        MenuDO button = menu(73, 72, "");
        MenuDO infra = menu(81, 0, "/infra");
        MenuDO job = menu(82, 81, "job");
        List<MenuDO> input = List.of(button, job, menu(91, 0, "/other"), menu(92, 91, "user"),
                user, menu(93, 0, "https://example.org"), system, infra, menu(94, 0, "/system-other"));
        assertEquals(List.of(button, job, user, system, infra), AdminMenuScope.filter(input));
    }

    @Test
    void excludesOrphansAndCyclesWithoutAddingMissingPermissions() {
        assertTrue(AdminMenuScope.filter(List.of(menu(1, 2, "/system"), menu(2, 1, "cycle"),
                menu(3, 99, "job"), menu(4, 0, null))).isEmpty());
        assertTrue(AdminMenuScope.filter(List.of()).isEmpty());
    }

    private MenuDO menu(long id, long parentId, String path) {
        return new MenuDO().setId(id).setParentId(parentId).setPath(path);
    }

}
