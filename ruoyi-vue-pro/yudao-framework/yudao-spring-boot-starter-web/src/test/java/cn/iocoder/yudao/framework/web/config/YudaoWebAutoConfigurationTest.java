package cn.iocoder.yudao.framework.web.config;

import org.junit.jupiter.api.Test;
import org.springframework.boot.context.properties.bind.Binder;
import org.springframework.mock.env.MockEnvironment;
import org.springframework.web.bind.annotation.RestController;

import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

class YudaoWebAutoConfigurationTest {

    @RestController
    static class TestController {
    }

    @Test
    void additionalPackagesApplyOnlyToExactRestControllerPackageAndSelectedApi() {
        String key = "yudao.web.admin-api.additional-controller-packages";
        MockEnvironment env = new MockEnvironment()
                .withProperty(key + "[0]", "cn.iocoder.yudao.framework.web")
                .withProperty(key + "[1]", TestController.class.getPackageName());
        WebProperties properties = Binder.get(env).bind("yudao.web", WebProperties.class).get();
        var mapping = new YudaoWebAutoConfiguration().webMvcRegistrations(properties)
                .getRequestMappingHandlerMapping();
        var admin = mapping.getPathPrefixes().get("/admin-api");
        assertTrue(admin.test(TestController.class));
        assertFalse(admin.test(WebProperties.class));
        assertFalse(mapping.getPathPrefixes().get("/app-api").test(TestController.class));

        properties.getAdminApi().getAdditionalControllerPackages().remove(TestController.class.getPackageName());
        assertFalse(admin.test(TestController.class));
        properties.getAdminApi().setController("**.web.config");
        assertTrue(admin.test(TestController.class));
    }
}
