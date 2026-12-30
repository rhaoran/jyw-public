package cn.iocoder.yudao.module.jywbase.api;

import cn.iocoder.yudao.framework.common.enums.UserTypeEnum;
import cn.iocoder.yudao.framework.common.exception.ServiceException;
import cn.iocoder.yudao.framework.security.core.LoginUser;
import cn.iocoder.yudao.framework.security.core.util.SecurityFrameworkUtils;
import cn.iocoder.yudao.framework.tenant.core.context.TenantContextHolder;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Test;
import org.springframework.mock.web.MockHttpServletRequest;
import org.springframework.security.core.context.SecurityContextHolder;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;

class JywOperatorTest {

    @AfterEach
    void clearContext() {
        SecurityContextHolder.clearContext();
        TenantContextHolder.clear();
    }

    @Test
    void requiresAuthenticatedAdminInOwnTenant() {
        assertDenied(401);
        LoginUser user = new LoginUser().setId(7L).setTenantId(1L).setUserType(UserTypeEnum.ADMIN.getValue());
        SecurityFrameworkUtils.setLoginUser(user, new MockHttpServletRequest());
        assertDenied(403);
        TenantContextHolder.setTenantId(2L);
        assertDenied(403);
        TenantContextHolder.setTenantId(1L);
        assertEquals(new JywOperator(1L, 7L), JywOperator.requireCurrent());
        user.setUserType(UserTypeEnum.MEMBER.getValue());
        assertDenied(403);
    }

    @Test
    void rejectsTenantBypassAndVisits() {
        LoginUser user = new LoginUser().setId(7L).setTenantId(1L).setUserType(UserTypeEnum.ADMIN.getValue());
        SecurityFrameworkUtils.setLoginUser(user, new MockHttpServletRequest());
        TenantContextHolder.setTenantId(1L);
        TenantContextHolder.setIgnore(true);
        assertDenied(403);
        TenantContextHolder.setIgnore(false);
        user.setVisitTenantId(2L);
        assertDenied(403);
    }

    private void assertDenied(int code) {
        assertEquals(code, assertThrows(ServiceException.class, JywOperator::requireCurrent).getCode());
    }
}
