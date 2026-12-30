<?xml version="1.0" encoding="UTF-8"?>
<map version="1.0.1">
  <node ID="ID_JYW_ROOT" TEXT="季员外 · 三端架构与 AI 协作">
    <font NAME="SansSerif" BOLD="true" SIZE="19"/>
    <node ID="ID_JYW_1" TEXT="当前项目组成" STYLE="bubble" POSITION="left">
      <edge COLOR="#2266aa" WIDTH="2"/>
      <font NAME="SansSerif" BOLD="true" SIZE="15"/>
      <node ID="ID_JYW_2" TEXT="ruoyi-vue-pro · Java 模块化单体" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_3" TEXT="yudao-server · 唯一启动服务" STYLE="fork"/>
        <node ID="ID_JYW_4" TEXT="system · 用户、权限、租户、字典、消息" STYLE="fork"/>
        <node ID="ID_JYW_5" TEXT="infra · 文件、配置、任务、日志、推送" STYLE="fork"/>
        <node ID="ID_JYW_6" TEXT="yudao-framework · 公共能力与组件" STYLE="fork"/>
        <node ID="ID_JYW_7" TEXT="yudao-dependencies · 版本管理" STYLE="fork"/>
        <node ID="ID_JYW_8" TEXT="sql 与 script · 初始化和部署示例" STYLE="fork"/>
      </node>
      <node ID="ID_JYW_9" TEXT="yudao-ui-admin-vue3 · PC 后台" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_10" TEXT="src/views · 系统管理、基础设施和公共页" STYLE="fork"/>
        <node ID="ID_JYW_11" TEXT="src/api → src/config/axios" STYLE="fork"/>
        <node ID="ID_JYW_12" TEXT="src/store/modules/permission.ts · 动态菜单" STYLE="fork"/>
        <node ID="ID_JYW_13" TEXT="src/views/home/index.vue · 快捷入口" STYLE="fork"/>
      </node>
      <node ID="ID_JYW_14" TEXT="yudao-ui-admin-uniapp · 移动管理端" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_15" TEXT="H5 / 微信小程序 / App" STYLE="fork"/>
        <node ID="ID_JYW_16" TEXT="src/pages 主包与 4 个分包" STYLE="fork"/>
        <node ID="ID_JYW_17" TEXT="src/api → src/http" STYLE="fork"/>
        <node ID="ID_JYW_18" TEXT="src/menu/index.ts · 仅开放 system 与 infra" STYLE="fork"/>
        <node ID="ID_JYW_19" TEXT="统计分包保留 Redis 监控和图表组件" STYLE="fork"/>
      </node>
      <node ID="ID_JYW_20" TEXT="两端统一调用 /admin-api" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_21" TEXT="Bearer 登录令牌和 tenant-id" STYLE="fork"/>
        <node ID="ID_JYW_22" TEXT="权限信息 /system/auth/get-permission-info" STYLE="fork"/>
        <node ID="ID_JYW_23" TEXT="参考实现 system/notice" STYLE="fork"/>
        <node ID="ID_JYW_24" TEXT="WebSocket 独立路径 /infra/ws" STYLE="fork"/>
      </node>
    </node>
    <node ID="ID_JYW_25" TEXT="开发环境" STYLE="bubble" POSITION="left">
      <edge COLOR="#13766b" WIDTH="2"/>
      <font NAME="SansSerif" BOLD="true" SIZE="15"/>
      <node ID="ID_JYW_26" TEXT="Java · 本地 48080" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_27" TEXT="JDK 17 · Spring Boot 3.5.16 · Maven" STYLE="fork"/>
        <node ID="ID_JYW_28" TEXT="application.yaml → application-local.yaml" STYLE="fork"/>
        <node ID="ID_JYW_29" TEXT="MySQL 3306 · ruoyi-vue-pro" STYLE="fork"/>
        <node ID="ID_JYW_30" TEXT="Redis 6379 · DB 0" STYLE="fork"/>
        <node ID="ID_JYW_31" TEXT="多租户开启 · 本地 Quartz 自动配置已排除" STYLE="fork"/>
        <node ID="ID_JYW_32" TEXT="本地 WebSocket 启用，通用 SSE 关闭" STYLE="fork"/>
      </node>
      <node ID="ID_JYW_33" TEXT="PC · 默认 80" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_34" TEXT="Node 22.22.1 · pnpm 10.28.0" STYLE="fork"/>
        <node ID="ID_JYW_35" TEXT="Vue 3.5.41 · Vite 8.2.1 · Element Plus 2.14.4" STYLE="fork"/>
        <node ID="ID_JYW_36" TEXT=".env + .env.local · pnpm dev" STYLE="fork"/>
        <node ID="ID_JYW_37" TEXT="pnpm ts:check / pnpm lint / pnpm build:local" STYLE="fork"/>
      </node>
      <node ID="ID_JYW_38" TEXT="移动 H5 · 默认 9000" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_39" TEXT="建议 Node 22.22.1 · pnpm 10.10.0" STYLE="fork"/>
        <node ID="ID_JYW_40" TEXT="unibest 4.1.0 · Vue 3.4.21 · Vite 5.2.8 · Wot UI" STYLE="fork"/>
        <node ID="ID_JYW_41" TEXT="env/.env · pnpm dev / pnpm dev:mp / pnpm dev:app" STYLE="fork"/>
        <node ID="ID_JYW_42" TEXT="pnpm type-check / pnpm lint / 按目标平台构建" STYLE="fork"/>
      </node>
      <node ID="ID_JYW_43" TEXT="启动前核对" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_44" TEXT="三端共用同一仓库和版本基线" STYLE="fork"/>
        <node ID="ID_JYW_45" TEXT="Java 使用 JDK 17，前端核对项目要求的 Node 和 pnpm 版本" STYLE="fork"/>
        <node ID="ID_JYW_46" TEXT="补齐 Maven 依赖，按各仓锁文件重建前端依赖" STYLE="fork"/>
        <node ID="ID_JYW_47" TEXT="确认目标地址，真机不能用 localhost 连接开发电脑" STYLE="fork"/>
        <node ID="ID_JYW_48" TEXT="初始化 SQL 含删表操作，只用于新空库" STYLE="fork"/>
      </node>
      <node ID="ID_JYW_49" TEXT="容器体验 · 可选" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_50" TEXT="MySQL 8.4 / Redis 7.4 / yudao-server / Nginx 8080" STYLE="fork"/>
        <node ID="ID_JYW_51" TEXT="提前生成 JAR 与 PC 构建产物，移动端独立发布" STYLE="fork"/>
      </node>
    </node>
    <node ID="ID_JYW_52" TEXT="建议架构 · 待实施" STYLE="bubble" POSITION="right">
      <edge COLOR="#7450ae" WIDTH="2"/>
      <font NAME="SansSerif" BOLD="true" SIZE="15"/>
      <node ID="ID_JYW_53" TEXT="一个 yudao-module-jyw" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_54" TEXT="asset · 素材与授权" STYLE="fork"/>
        <node ID="ID_JYW_55" TEXT="video · 图文、剧本、混剪、发布" STYLE="fork"/>
        <node ID="ID_JYW_56" TEXT="live · 组品、策划、助手、复盘" STYLE="fork"/>
        <node ID="ID_JYW_57" TEXT="task · 可恢复任务和幂等" STYLE="fork"/>
        <node ID="ID_JYW_58" TEXT="framework · 模型、媒体、平台适配" STYLE="fork"/>
      </node>
      <node ID="ID_JYW_59" TEXT="三端接入 JYW-BASE" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_60" TEXT="Java · 根 POM、服务依赖、AdminMenuScope、授权 SQL" STYLE="fork"/>
        <node ID="ID_JYW_61" TEXT="PC · src/views/jyw、src/api/jyw、路由过滤、首页" STYLE="fork"/>
        <node ID="ID_JYW_62" TEXT="移动 · src/pages-jyw、src/api/jyw、分包和菜单分组" STYLE="fork"/>
      </node>
      <node ID="ID_JYW_63" TEXT="第一条业务 JYW-A01" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_64" TEXT="用户查看本店菜品素材" STYLE="fork"/>
        <node ID="ID_JYW_65" TEXT="GET /admin-api/jyw/asset/page" STYLE="fork"/>
        <node ID="ID_JYW_66" TEXT="权限 jyw:asset:query" STYLE="fork"/>
        <node ID="ID_JYW_67" TEXT="PC 和 H5 使用同一批样例" STYLE="fork"/>
        <node ID="ID_JYW_68" TEXT="未授权、跨租户、跨店均须拒绝" STYLE="fork"/>
      </node>
    </node>
    <node ID="ID_JYW_69" TEXT="建议业务拆分" STYLE="bubble" POSITION="right">
      <edge COLOR="#965c1b" WIDTH="2"/>
      <font NAME="SansSerif" BOLD="true" SIZE="15"/>
      <node ID="ID_JYW_70" TEXT="视频员外" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_71" TEXT="A01 素材库与授权" STYLE="fork"/>
        <node ID="ID_JYW_72" TEXT="V01 热门剧本与话题" STYLE="fork"/>
        <node ID="ID_JYW_73" TEXT="V02 七类短视频 · 澄清、剧本、生成、调试" STYLE="fork"/>
        <node ID="ID_JYW_74" TEXT="V03 混剪 · 期望描述可选" STYLE="fork"/>
        <node ID="ID_JYW_75" TEXT="V04 六类图文写作" STYLE="fork"/>
        <node ID="ID_JYW_76" TEXT="V05 抖音发布 · 人工确认与回执" STYLE="fork"/>
      </node>
      <node ID="ID_JYW_77" TEXT="直播员外" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_78" TEXT="L01 组品与商品来源" STYLE="fork"/>
        <node ID="ID_JYW_79" TEXT="L02 策划、脚本和场景" STYLE="fork"/>
        <node ID="ID_JYW_80" TEXT="L03 实时分类、购买意向、风险与话术" STYLE="fork"/>
        <node ID="ID_JYW_81" TEXT="L04 复盘与原会话回填" STYLE="fork"/>
        <node ID="ID_JYW_82" TEXT="L05 投流分析" STYLE="fork"/>
        <node ID="ID_JYW_83" TEXT="L06 直播前、中、后的同一会话" STYLE="fork"/>
      </node>
      <node ID="ID_JYW_84" TEXT="待业务确认" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_85" TEXT="租户与门店的关系、跨店授权" STYLE="fork"/>
        <node ID="ID_JYW_86" TEXT="人物与客照用途、私有存储和保留周期" STYLE="fork"/>
        <node ID="ID_JYW_87" TEXT="商品主数据、平台实际授权与数据延迟" STYLE="fork"/>
        <node ID="ID_JYW_88" TEXT="模型费用和人工发布权限" STYLE="fork"/>
        <node ID="ID_JYW_89" TEXT="核销、退款、投流归因口径" STYLE="fork"/>
      </node>
    </node>
    <node ID="ID_JYW_90" TEXT="多人使用 AI · 建议规则" STYLE="bubble" POSITION="right">
      <edge COLOR="#225d93" WIDTH="2"/>
      <font NAME="SansSerif" BOLD="true" SIZE="15"/>
      <node ID="ID_JYW_91" TEXT="协作起点" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_92" TEXT="一份规则、三仓入口、一张业务卡" STYLE="fork"/>
        <node ID="ID_JYW_93" TEXT="固定三仓提交与规则版本" STYLE="fork"/>
        <node ID="ID_JYW_94" TEXT="一份契约和同一批脱敏样例" STYLE="fork"/>
      </node>
      <node ID="ID_JYW_95" TEXT="按角色分工" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_96" TEXT="集成人维护共享配置、菜单与版本" STYLE="fork"/>
        <node ID="ID_JYW_97" TEXT="Java 负责接口、权限和数据归属" STYLE="fork"/>
        <node ID="ID_JYW_98" TEXT="PC 负责运营与审核交互" STYLE="fork"/>
        <node ID="ID_JYW_99" TEXT="移动负责采集及现场操作" STYLE="fork"/>
        <node ID="ID_JYW_100" TEXT="验收人独立验证权限和失败场景" STYLE="fork"/>
      </node>
      <node ID="ID_JYW_101" TEXT="并行约束" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_102" TEXT="一任务一分支，同一文件一个写入者" STYLE="fork"/>
        <node ID="ID_JYW_103" TEXT="先评审字段、枚举、错误与权限" STYLE="fork"/>
        <node ID="ID_JYW_104" TEXT="发现冲突登记差异，继续无冲突项" STYLE="fork"/>
        <node ID="ID_JYW_105" TEXT="原图、评论和外部内容按数据处理" STYLE="fork"/>
      </node>
      <node ID="ID_JYW_106" TEXT="交付标准" STYLE="fork" FOLDED="true">
        <node ID="ID_JYW_107" TEXT="提供实际命令、结果、未测项与回退方法" STYLE="fork"/>
        <node ID="ID_JYW_108" TEXT="隔离租户与门店 · 私有素材禁止公开访问" STYLE="fork"/>
        <node ID="ID_JYW_109" TEXT="异步任务防重，直播断线后能补查" STYLE="fork"/>
        <node ID="ID_JYW_110" TEXT="真实发布、生产变更与费用需要人工授权" STYLE="fork"/>
      </node>
    </node>
    <node ID="ID_JYW_SOURCE" TEXT="原始需求 · 季员外.mm" POSITION="left" FOLDED="true" STYLE="bubble">
      <edge COLOR="#6d7685" WIDTH="2"/>
      <font NAME="SansSerif" BOLD="true" SIZE="15"/>
      <node FOLDED="true" TEXT="视频员外" ID="4TU4XRGbT8vTEKr8HIcF7dsVbiU26684" STYLE="fork">
        <node TEXT="热门剧本" ID="0EL8Gaw60H59uI6AdEwoejYcMbm26685" STYLE="fork"/>
        <node TEXT="热门话题" ID="267d83310c987a126972eac97f259c68" STYLE="fork"/>
        <node TEXT="生成短视频" ID="GtZ56kNh6ws70eqmaIXmddLWF0S26686" STYLE="fork">
          <node TEXT="主播探店" ID="qduUZOURdSENRICzlEyoB5rVft426687" STYLE="fork"/>
          <node TEXT="菜品宣传" ID="oBPEQnRkwgNhLQkJAYq9ZyVEXvL26688" STYLE="fork"/>
          <node TEXT="老板IP口播" ID="Ed9JqW63BuqJ8l8dr2wLGx2DQt526689" STYLE="fork"/>
          <node TEXT="商务宴请" ID="ggyJCCrcRyBlJxPNoNG65Qcf19W26690" STYLE="fork"/>
          <node TEXT="家庭聚餐" ID="qh072bm1nvJocz4Ucs5XipvmnF226691" STYLE="fork"/>
          <node TEXT="婚宴宴席" ID="cW6WEPRIJ2PJ1RmdiFMcIdQmluA26692" STYLE="fork"/>
          <node TEXT="祝福视频" ID="JUL5chj3Mx2zdzRiELPLo5qTXcA26693" STYLE="fork"/>
        </node>
        <node TEXT="短视频混剪" ID="TcoTD8H2D6d3oALqgMjwdmTtXbE26694" STYLE="fork">
          <node TEXT="风格选定" ID="ejRr5F3HM1EsibJgiciR8yDXUTk26695" STYLE="fork"/>
          <node TEXT="时间选定" ID="RYqnVL8rXWdkjDwYMuoNcQqMBbd26696" STYLE="fork"/>
          <node TEXT="素材上传" ID="CdflPABBpkcA8VgIrjYal6vyGiJ26697" STYLE="fork"/>
          <node TEXT="期望描述" ID="MxonkXoN4q63uf8lJuBufwugXju26698" STYLE="fork">
            <node TEXT="非必填" ID="PUMB7aek0QEmYybBxIALRNyBjI126699" STYLE="fork"/>
          </node>
        </node>
        <node TEXT="图文写作" ID="RY9FzRid81jX1XHNm3EnHXsz5cb26700" STYLE="fork">
          <node TEXT="图片选张" ID="G6KDbBQ4nPS85naEJSPObe2t4jx26701" STYLE="fork"/>
          <node TEXT="文案描述" ID="5NIBAqXEivpgrydt8rP22PKyEMl26702" STYLE="fork"/>
          <node TEXT="类型选择" ID="9nmSLzNQTMoFLSALCD8veR59LXW26703" STYLE="fork">
            <node TEXT="节日节气" ID="AxOmqTV8HHgCLXXWHNObskHIvVD26704" STYLE="fork"/>
            <node TEXT="活动推广" ID="dLRcbLoduEhBz29WLTDwGmwfQoP26705" STYLE="fork"/>
            <node TEXT="菜品" ID="bI1DrlqdZp7FOfdeHtPsDiWFH3x26706" STYLE="fork"/>
            <node TEXT="环境" ID="3iUjoSq31wLGcbeR3VSYnXQreZf26707" STYLE="fork"/>
            <node TEXT="服务" ID="KRWq4KBDUBxdMMwtjdEwMFYHDts26708" STYLE="fork"/>
            <node TEXT="客例" ID="nGExQ8MlU90YG3yrt8ppyLEvyph26709" STYLE="fork"/>
          </node>
          <node TEXT="参考图片" ID="WiluxyfEjbtB4FyRAv8boaCvfdo26710" STYLE="fork"/>
        </node>
        <node TEXT="素材库" ID="oTKFvTCKuu0Qyvmd7zAQUpgzYbP26711" STYLE="fork">
          <node TEXT="人物形象" ID="dwY6hti8qBuJzGwYfP3zDHyEas326712" STYLE="fork">
            <node TEXT="标题（人名/岗位角色）" ID="rAKU2sVzL3Q1HMVMXBXYEt1WdhG26713" STYLE="fork"/>
            <node TEXT="人物介绍" ID="QQ80DJCNmhukIryPSzLxuwbh2Jy26714" STYLE="fork"/>
            <node TEXT="图片 近身+三视图" ID="Q6UTv4ToCIwWfYvi6mc2Vp2JWJP26715" STYLE="fork"/>
          </node>
          <node TEXT="菜品" ID="FHuVvK1vMjacZZPd7QlnvqzRkif26716" STYLE="fork"/>
          <node TEXT="场地场景" ID="rtLNzqwIKRZcb0Z4Ckx6CDX2p6A26717" STYLE="fork"/>
          <node TEXT="指定物品" ID="XgxX7MzCmwvOUpcb7rdqCzqY0ij26718" STYLE="fork"/>
        </node>
        <node TEXT="用户操作行为" ID="8267b022f5303fbbea34d46531af0b47" STYLE="fork">
          <node TEXT="第一步：素材维护" ID="1e3e940164ce6f76c46d8991d11587ec" STYLE="fork">
            <node TEXT="人物形象" ID="6d2559ff1a426a262594f62486081940" STYLE="fork">
              <node TEXT="老板IP" ID="fd29944a6361541c11ed0b2581efb8f6" STYLE="fork"/>
              <node TEXT="店长" ID="92afde8519db9ecc1ef3aea2188bebd3" STYLE="fork"/>
              <node TEXT="前台接待" ID="d57c853c09a0775ebf3226ab4de03a69" STYLE="fork"/>
              <node TEXT="服务员" ID="a0b95c17b60758736c1065d6837608ac" STYLE="fork"/>
              <node TEXT="厨师" ID="d23828aedc966da6738c181e3fd4f5b5" STYLE="fork"/>
              <node TEXT="保洁" ID="0ed5a710ed8bb52fae7b40e2c61f6eaa" STYLE="fork"/>
              <node TEXT="客照" ID="b7f3fb3b46323cd0321fd0b72d07598f" STYLE="fork"/>
            </node>
            <node TEXT="菜品" ID="6c67d887d3a5ce7aa19e6cd1db7c84b7" STYLE="fork">
              <node TEXT="特色菜" ID="0ab5c73f35e2c5c8ab4c0a2099d8630e" STYLE="fork"/>
              <node TEXT="荤菜" ID="a3aa3db49c9e8d3fa2c0db4340110d30" STYLE="fork"/>
              <node TEXT="素菜" ID="ba174879324d0619f8a5ee0f2e2904d8" STYLE="fork"/>
              <node TEXT="凉菜" ID="6a652a88a636493622761327ec19322b" STYLE="fork"/>
              <node TEXT="酒水" ID="5242e15b4edd3a76446806b5c2ac688a" STYLE="fork"/>
            </node>
            <node TEXT="环境" ID="9b582f81af1772715e13dbcc065f3cb0" STYLE="fork">
              <node TEXT="门厅环境(门外)" ID="9992fba95c635fa47d2cfae27f2e0469" STYLE="fork"/>
              <node TEXT="前台环境" ID="9226e33c237c5072b7a645108ace6e83" STYLE="fork"/>
              <node TEXT="点菜区" ID="687be80c101fcb4bd363b6934e2ec8bf" STYLE="fork"/>
              <node TEXT="包间" ID="fb551a7f49cb220ecceebff4229fc502" STYLE="fork"/>
              <node TEXT="非包间大厅" ID="1cf6b14eb7bd37dcfbea6bf2d600c2e4" STYLE="fork"/>
            </node>
            <node TEXT="制定物品" ID="66666b1b5db355ac568538fb7d7f10a8" STYLE="fork">
              <node TEXT="餐具摆盘" ID="649cb672f10c363a8c8a126f5b46a83e" STYLE="fork"/>
              <node TEXT="....." ID="da6dc2f2ddad89e9ada7f67be4c89ee6" STYLE="fork"/>
            </node>
          </node>
          <node TEXT="第二步:  视频类型选择/生成时长选择" ID="4b254fa18de2625a0577e0617779f76b" STYLE="fork"/>
          <node TEXT="第三步: 文案描述" ID="a29b3869e5e1025323c2dca8784eb7e9" STYLE="fork">
            <node TEXT="文本模型根据描述生成对应的文案框架" ID="6d6119582399bce99580b647397c5271" STYLE="fork"/>
          </node>
          <node TEXT="素材选择" ID="be7b8202152599c6031eea353a0eebd0" STYLE="fork"/>
          <node TEXT="AI意图识别" ID="b4a23c579a5ef68d59c6d9e952d15391" STYLE="fork">
            <node TEXT="意图澄清" ID="e7116654c33d62a0cacb04b69bf19fa9" STYLE="fork">
              <node TEXT="让用户补全上下文信息，让LLM有依据的生成内容。" ID="a52ce3b5cd395915560ba1896b7ed722" STYLE="fork"/>
            </node>
          </node>
          <node TEXT="剧本创作" ID="d9626ab1aa028322dd1b94f498a9bcf8" STYLE="fork"/>
          <node TEXT="视频生成" ID="9b2bcaa49a4817e571c48d357cd7afa6" STYLE="fork"/>
          <node TEXT="视频调试" ID="d5db900ee12290465a66b2f51564aa75" STYLE="fork"/>
          <node TEXT="抖音发布" ID="a0d20486da270bddcc521718c35580e4" STYLE="fork"/>
        </node>
      </node>
      <node FOLDED="true" TEXT="直播员外（抖音）" ID="9rfR3qHEzyW6mBaWmn24KMJKkLr26719" STYLE="fork">
        <node TEXT="AI组品" ID="P6IegwPB3OjAVf7q2TPXjczse6J26720" STYLE="fork">
          <node TEXT="产品数据来源" ID="mw7StcT1mRHOXPLj4uokUyEzMf726721" STYLE="fork">
            <node TEXT="本地产品库？" ID="7MkV5IX21Tq9BkHGj5Ov1cBUEAz26722" STYLE="fork"/>
            <node TEXT="社媒API？" ID="Qfqvc5CYTtEWdx5po7lMFjLvC4k26723" STYLE="fork"/>
          </node>
          <node TEXT="输入" ID="oUoGGWcRL6SEOz5q27gOe12TMBO26724" STYLE="fork"/>
          <node TEXT="输出" ID="gcGhVWTiMr0m3FiBRhRUb4Nj3Nz26725" STYLE="fork"/>
        </node>
        <node TEXT="AI直播策划" ID="utpgNX7kQ8gHgIHLld42X22K3jM26726" STYLE="fork">
          <node TEXT="策划生成" ID="heXffVfU6ddDtcV3abPZx1LScw326727" STYLE="fork">
            <node TEXT="所需素材内容" ID="x1kQR2CugPrLmHwT2BwyEdPKffc26728" STYLE="fork">
              <node TEXT="直播主题
封面海报
直播流程
主播话术
商品介绍顺序
限时优惠节奏
抽奖或福利节奏" ID="dvZAeGvlnlmC3XmgUwMNp3zutUV26729" STYLE="fork"/>
            </node>
          </node>
          <node TEXT="脚本生成" ID="zDsIWECdlgP114sQDbbEvKwQqme26730" STYLE="fork">
            <node TEXT="0-5分钟：介绍品牌和今天的福利
5-15分钟：主推39.9元双人套餐
15-20分钟：展示门店环境和真实菜品
20-30分钟：回答“能不能跨店使用”“有效期多久”
30-40分钟：推69.9元升级套餐
40-50分钟：限量加购和倒计时
50-60分钟：引导下单、收藏、关注" ID="KA0zbBD8aACNi3sClBrQNitUwlA26731" STYLE="fork"/>
          </node>
          <node TEXT="AI场景搭建" ID="iGzg9KuOkrBp8mrXOfdzI7HuMDA26732" STYLE="fork"/>
        </node>
        <node TEXT="AI直播间助手" ID="bq8mozRlH5c4R0QXczh1RQgFakY26733" STYLE="fork">
          <node TEXT="AI动态调整脚本" ID="WhpVueB5dJOWT3aLElUkeHnJLzx26734" STYLE="fork">
            <node TEXT="如果评论里大量出现：

“能不能去其他门店？”
“什么时候过期？”
“周末能不能用？”
“有没有单人套餐？”
“能不能退款？”
AI可以自动识别为高频问题，并提醒主播优先解释。" ID="gz13gfSBtvtcvsWLzk2KQBW13u426735" STYLE="fork"/>
          </node>
          <node TEXT="评论实时分类" ID="Zyx5rnUfZ4y6O4xmJkvW1pirlJb26736" STYLE="fork">
            <node TEXT="购买意向" ID="A9DRYsJK6vVPL1Jo3r51xpH4WYO26737" STYLE="fork"/>
            <node TEXT="价格异议" ID="IMaUenLh4joXC4sOA1B34hSPpPH26738" STYLE="fork"/>
            <node TEXT="产品咨询" ID="2qj4Qk6FdkEDBO4NJWFpcwDmeKs26739" STYLE="fork"/>
            <node TEXT="核销咨询" ID="rWwR8zjyCCBrPNgzZACbMx81yoe26740" STYLE="fork"/>
            <node TEXT="售后问题" ID="BvmaLrcL2z8sRKevTv12gZnKmOu26741" STYLE="fork"/>
            <node TEXT="负面情绪" ID="EfWDGBZWsc96SpvQzGsDOfl1IAJ26742" STYLE="fork"/>
            <node TEXT="恶意攻击" ID="T3C3d6DB7hzOMyBWTj95zDQxCct26743" STYLE="fork"/>
            <node TEXT="高频问题" ID="TE3oFKP3Q8PqPWGeZdtznUbEPX326744" STYLE="fork"/>
            <node TEXT="潜在大客户" ID="tgRkox5qPNf15hrTV7RahWdty7y26745" STYLE="fork"/>
            <node TEXT="会员或老客户" ID="9Ts6UjJI9oS3oU0bJbhVae3R35Z26746" STYLE="fork"/>
          </node>
          <node TEXT="购买意向识别" ID="r9eHnr4YtDuIh90riDjVJQryMLH26747" STYLE="fork">
            <node TEXT="例如：

“怎么买？”
“可以发我链接吗？”
“还有库存吗？”
“我在附近，有哪家店？”
“两个人够不够吃？”
“我想买四人餐”
系统可以提示运营人员：

当前购买意向上升，建议主播重新讲解39.9元双人套餐，并强调适用门店和有效期。" ID="fAGYC25ha3jSSTr1kdMGmqbjY6x26748" STYLE="fork"/>
          </node>
          <node TEXT="实时风险提醒" ID="5z3gtk1QnOHx5TQx3iIXPLAo87w26749" STYLE="fork">
            <node TEXT="某商品被大量问到但没有库存" ID="9LBCJvn8jbL6G9t9C8BB4SYbgsG26750" STYLE="fork"/>
            <node TEXT="某门店评论集中出现无法核销" ID="2hgc2VPZeUYgLmWOkrbmPmoBzpG26751" STYLE="fork"/>
            <node TEXT="直播间频繁出现退款问题" ID="J4pbZH2Hatnm6GHl8sv9ULSEhn326752" STYLE="fork"/>
            <node TEXT="主播承诺内容和商品规则不一致" ID="8ql5ffwYCsZtuimN6LwurhEcq8z26753" STYLE="fork"/>
            <node TEXT="套餐可能造成门店超负荷" ID="5MOt3ScYbIyaI75oaPXr0O1ZjjZ26754" STYLE="fork"/>
            <node TEXT="用户对使用时间产生误解" ID="hSSGur0uezcsnrreCNrMszdtY3t26755" STYLE="fork"/>
          </node>
        </node>
        <node TEXT="AI直播复盘" ID="o2JH8rWIxnTsmNlOPsnkfsDW9UU26756" STYLE="fork">
          <node TEXT="抖音接口过去数据源" ID="bQDK1wV3PNJ39KgjdeFbfMra2V026757" STYLE="fork">
            <node TEXT="商品成交量" ID="HxfzBqMcX5kC5irnXQpdsJKSwYn26758" STYLE="fork"/>
            <node TEXT="订单状态" ID="wtfp40fSDrc6YhEIJP0L2PtKzlp26759" STYLE="fork"/>
            <node TEXT="核销状态" ID="SvyBPD99dp4h0sTO1GulnEUtPAg26760" STYLE="fork"/>
            <node TEXT="退款情况" ID="Ihf2TihhLCn4CYE5pK9o5pEt0Yp26761" STYLE="fork"/>
            <node TEXT="门店履约情况" ID="BdpFKMnwlnWTUOiDyPSr18MubHp26762" STYLE="fork"/>
            <node TEXT="直播互动消息" ID="xW1I2wQKnxu1GBZOs8cgux3yKuW26763" STYLE="fork"/>
            <node TEXT="商品上下架情况" ID="DDszNOI0gUiZcdpDLJXaKpBaSRm26764" STYLE="fork"/>
          </node>
          <node TEXT="哪个商品最能拉动购买？" ID="P8wXktuJM2aPg4wYsFjdmy2ZnZZ26765" STYLE="fork"/>
          <node TEXT="哪个套餐被问得最多但成交少？" ID="AZkF9PgKfslIQK4qcZwEueq5TsS26766" STYLE="fork"/>
          <node TEXT="哪些评论说明用户没有理解商品规则？" ID="Q7Rpib8VGASKOah15EQgFsWsOxs26767" STYLE="fork"/>
          <node TEXT="主播在什么时间段成交最好？" ID="uOWMpnPvCfK4EsuvnjEGzwBiL7M26768" STYLE="fork"/>
          <node TEXT="价格问题是否是主要阻碍？" ID="u97GLbyh14TIrBdcZ28NNtmwvIU26769" STYLE="fork"/>
          <node TEXT="哪些门店履约能力不足？" ID="zLItMtiF4GUX7kQEquQ7XEmGuLk26770" STYLE="fork"/>
          <node TEXT="哪些商品退款率异常？" ID="fzyU1WmiuAeS8sDDd7noAvdMUKn26771" STYLE="fork"/>
          <node TEXT="是否适合继续扩大投放？" ID="QttTVntumLEqU4Dvp27VW9BKcsE26772" STYLE="fork"/>
          <node TEXT="" ID="CQZFwCLTu21QcvhVNZHg6r8qLNV26773" STYLE="fork"/>
          <node TEXT="直播数据分析" ID="Eje3NNpabjADB12BmpkMr6B5LIQ26774" STYLE="fork">
            <node TEXT="分析评论数量" ID="xaugCFQ3m7Y93jgA8JdYCTGm0wh26775" STYLE="fork"/>
            <node TEXT="人数事件线" ID="IM3jvP7rssboZpuCc8goVGm2o7b26776" STYLE="fork"/>
            <node TEXT="点赞统计" ID="WQ3E4go5c5fXx9DEPJs562NQTjS26777" STYLE="fork"/>
            <node TEXT="礼物清单" ID="eJ2gdGeWBiuFH67n9DWj2a2qZW626778" STYLE="fork"/>
            <node TEXT="商品配售清单" ID="6VCVxqWbOuqTZ5x3lfHV5Wyvuwf26779" STYLE="fork"/>
          </node>
        </node>
        <node TEXT="投流分析" ID="L25OpRIzVtIZHztkSp3dGNagfpX26780" STYLE="fork"/>
        <node TEXT="用户操作流程:" ID="12f3898b39a5a45b9c85d60dba2a4652" STYLE="fork">
          <node TEXT="第一步: 直播前用户先输入文案,输入关于xxx直播,卖一些xx类产品。" ID="0162f5f4ab4d2d8ac60dbf3506fa953f" STYLE="fork">
            <node TEXT="AI生成直播前的策划方案,用户“采用后”进入直播中。" ID="2309a2f0e95ebcf27b513ef5d61de2d9" STYLE="fork"/>
          </node>
          <node TEXT="第二步:  直播中“直播助手”实时返回直播数据。" ID="fa6575a5beb8150340aeec2fc7d0745a" STYLE="fork"/>
          <node TEXT="第三部：直播后在“直播前”的对话框返回下播后的数据。" ID="06fe8ca9c3baa9e6debdbc1be0dfcca9" STYLE="fork"/>
        </node>
      </node>
    </node>
  </node>
</map>
