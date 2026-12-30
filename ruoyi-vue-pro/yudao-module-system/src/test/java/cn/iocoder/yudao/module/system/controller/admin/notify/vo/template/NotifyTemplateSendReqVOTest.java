package cn.iocoder.yudao.module.system.controller.admin.notify.vo.template;

import cn.iocoder.yudao.framework.common.enums.UserTypeEnum;
import jakarta.validation.Validation;
import jakarta.validation.Validator;
import jakarta.validation.ValidatorFactory;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class NotifyTemplateSendReqVOTest {

    @Test
    void onlyAcceptsExplicitAdminRecipients() {
        try (ValidatorFactory factory = Validation.buildDefaultValidatorFactory()) {
            Validator validator = factory.getValidator();
            NotifyTemplateSendReqVO request = new NotifyTemplateSendReqVO();
            request.setUserId(1L);
            request.setTemplateCode("test");

            // 旧客户端可能提交其他用户类型，不能将同一编号当作后台账号发送。
            assertFalse(validator.validate(request).isEmpty());
            request.setUserType(UserTypeEnum.MEMBER.getValue());
            assertFalse(validator.validate(request).isEmpty());
            request.setUserType(UserTypeEnum.ADMIN.getValue());
            assertTrue(validator.validate(request).isEmpty());
        }
    }
}
