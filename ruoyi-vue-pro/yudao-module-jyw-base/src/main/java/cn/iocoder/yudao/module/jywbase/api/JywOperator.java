package cn.iocoder.yudao.module.jywbase.api;

import cn.iocoder.yudao.framework.common.enums.UserTypeEnum;
import cn.iocoder.yudao.framework.security.core.LoginUser;
import cn.iocoder.yudao.framework.security.core.util.SecurityFrameworkUtils;
import cn.iocoder.yudao.framework.tenant.core.context.TenantContextHolder;

import static cn.iocoder.yudao.framework.common.exception.enums.GlobalErrorCodeConstants.FORBIDDEN;
import static cn.iocoder.yudao.framework.common.exception.enums.GlobalErrorCodeConstants.UNAUTHORIZED;
import static cn.iocoder.yudao.framework.common.exception.util.ServiceExceptionUtil.exception;

/** 当前后台用户的个人数据范围。仅用于本人业务，不代表门店授权。 */
public record JywOperator(long tenantId, long userId) {

    public static JywOperator requireCurrent() {
        LoginUser user = SecurityFrameworkUtils.getLoginUser();
        if (user == null || user.getId() == null) {
            throw exception(UNAUTHORIZED);
        }
        Long tenantId = TenantContextHolder.getTenantId();
        // 框架的跨租户访问模式可能跳过功能权限检查，个人数据不开放此模式。
        if (!UserTypeEnum.ADMIN.getValue().equals(user.getUserType())
                || tenantId == null || !tenantId.equals(user.getTenantId())
                || TenantContextHolder.isIgnore() || SecurityFrameworkUtils.skipPermissionCheck()) {
            throw exception(FORBIDDEN);
        }
        return new JywOperator(tenantId, user.getId());
    }
}
