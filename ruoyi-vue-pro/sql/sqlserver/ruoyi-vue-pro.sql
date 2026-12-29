/*
 Yudao Database Transfer Tool

 Source Server Type    : MySQL

 Target Server Type    : Microsoft SQL Server

 Date: 2026-12-05 06:27:12
*/


-- ----------------------------
-- Table structure for dual
-- ----------------------------
DROP TABLE IF EXISTS dual
GO
CREATE TABLE dual
(
  id int
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'数据库连接的表',
    'SCHEMA', N'dbo',
    'TABLE', N'dual'
GO

-- ----------------------------
-- Records of dual
-- ----------------------------
-- @formatter:off
INSERT INTO dual VALUES (1)
GO
-- @formatter:on

-- ----------------------------
-- Table structure for infra_api_access_log
-- ----------------------------
DROP TABLE IF EXISTS infra_api_access_log
GO
CREATE TABLE infra_api_access_log (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    trace_id nvarchar(128) DEFAULT N'' NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    application_name nvarchar(100)  NOT NULL,
    request_method nvarchar(32) DEFAULT N'' NOT NULL,
    request_url nvarchar(510) DEFAULT N'' NOT NULL,
    request_params nvarchar(max)  NULL,
    response_body nvarchar(max)  NULL,
    user_ip nvarchar(100)  NOT NULL,
    user_agent nvarchar(1024)  NOT NULL,
    operate_module nvarchar(100) DEFAULT NULL NULL,
    operate_name nvarchar(100) DEFAULT NULL NULL,
    operate_type smallint DEFAULT 0 NULL,
    begin_time datetime2  NOT NULL,
    end_time datetime2  NOT NULL,
    duration int  NOT NULL,
    result_code int DEFAULT 0 NOT NULL,
    result_msg nvarchar(1024) DEFAULT N'' NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_infra_api_access_log_01 ON infra_api_access_log (create_time)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'日志主键',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'链路追踪编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'trace_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户类型',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'user_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'应用名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'application_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'请求方法名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'request_method'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'请求地址',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'request_url'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'请求参数',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'request_params'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'响应结果',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'response_body'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户 IP',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'user_ip'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'浏览器 UA',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'user_agent'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'操作模块',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'operate_module'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'操作名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'operate_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'操作分类',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'operate_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'开始请求时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'begin_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'结束请求时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'end_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'执行时长',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'duration'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'结果码',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'result_code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'结果提示',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'result_msg'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'API 访问日志表',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_access_log'
GO
-- ----------------------------
-- Table structure for infra_api_error_log
-- ----------------------------
DROP TABLE IF EXISTS infra_api_error_log
GO
CREATE TABLE infra_api_error_log (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    trace_id nvarchar(128)  NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    application_name nvarchar(100)  NOT NULL,
    request_method nvarchar(32)  NOT NULL,
    request_url nvarchar(510)  NOT NULL,
    request_params nvarchar(max)  NOT NULL,
    user_ip nvarchar(100)  NOT NULL,
    user_agent nvarchar(1024)  NOT NULL,
    exception_time datetime2  NOT NULL,
    exception_name nvarchar(256) DEFAULT N'' NOT NULL,
    exception_message nvarchar(max)  NOT NULL,
    exception_root_cause_message nvarchar(max)  NOT NULL,
    exception_stack_trace nvarchar(max)  NOT NULL,
    exception_class_name nvarchar(1024)  NOT NULL,
    exception_file_name nvarchar(1024)  NOT NULL,
    exception_method_name nvarchar(1024)  NOT NULL,
    exception_line_number int  NOT NULL,
    process_status smallint  NOT NULL,
    process_time datetime2 DEFAULT NULL NULL,
    process_user_id int DEFAULT 0 NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_infra_api_error_log_01 ON infra_api_error_log (create_time)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'链路追踪编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'trace_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户类型',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'user_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'应用名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'application_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'请求方法名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'request_method'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'请求地址',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'request_url'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'请求参数',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'request_params'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户 IP',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'user_ip'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'浏览器 UA',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'user_agent'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'异常发生时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'exception_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'异常名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'exception_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'异常导致的消息',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'exception_message'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'异常导致的根消息',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'exception_root_cause_message'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'异常的栈轨迹',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'exception_stack_trace'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'异常发生的类全名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'exception_class_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'异常发生的类文件',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'exception_file_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'异常发生的方法名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'exception_method_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'异常发生的方法所在行',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'exception_line_number'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'处理状态',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'process_status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'处理时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'process_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'处理用户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'process_user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'系统异常日志',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_api_error_log'
GO
-- ----------------------------
-- Table structure for infra_codegen_column
-- ----------------------------
DROP TABLE IF EXISTS infra_codegen_column
GO
CREATE TABLE infra_codegen_column (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    table_id bigint  NOT NULL,
    column_name nvarchar(400)  NOT NULL,
    data_type nvarchar(200)  NOT NULL,
    column_comment nvarchar(1000)  NOT NULL,
    nullable bit  NOT NULL,
    primary_key bit  NOT NULL,
    ordinal_position int  NOT NULL,
    java_type nvarchar(64)  NOT NULL,
    java_field nvarchar(128)  NOT NULL,
    dict_type nvarchar(400) DEFAULT N'' NULL,
    example nvarchar(128) DEFAULT NULL NULL,
    create_operation bit  NOT NULL,
    update_operation bit  NOT NULL,
    list_operation bit  NOT NULL,
    list_operation_condition nvarchar(64) DEFAULT N'=' NOT NULL,
    list_operation_result bit  NOT NULL,
    html_type nvarchar(64)  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_infra_codegen_column_01 ON infra_codegen_column (table_id)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'表编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'table_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'字段名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'column_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'字段类型',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'data_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'字段描述',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'column_comment'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否允许为空',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'nullable'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否主键',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'primary_key'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'排序',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'ordinal_position'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'Java 属性类型',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'java_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'Java 属性名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'java_field'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'字典类型',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'dict_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'数据示例',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'example'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否为 Create 创建操作的字段',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'create_operation'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否为 Update 更新操作的字段',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'update_operation'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否为 List 查询操作的字段',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'list_operation'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'List 查询操作的条件类型',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'list_operation_condition'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否为 List 查询操作的返回字段',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'list_operation_result'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'显示类型',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'html_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'代码生成表字段定义',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_column'
GO
-- ----------------------------
-- Table structure for infra_codegen_table
-- ----------------------------
DROP TABLE IF EXISTS infra_codegen_table
GO
CREATE TABLE infra_codegen_table (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    data_source_config_id bigint  NOT NULL,
    scene smallint DEFAULT 1 NOT NULL,
    table_name nvarchar(400) DEFAULT N'' NOT NULL,
    table_comment nvarchar(1000) DEFAULT N'' NOT NULL,
    remark nvarchar(1000) DEFAULT NULL NULL,
    module_name nvarchar(60)  NOT NULL,
    business_name nvarchar(60)  NOT NULL,
    class_name nvarchar(200) DEFAULT N'' NOT NULL,
    class_comment nvarchar(100)  NOT NULL,
    author nvarchar(100)  NOT NULL,
    template_type smallint DEFAULT 1 NOT NULL,
    front_type smallint  NOT NULL,
    parent_menu_id bigint DEFAULT NULL NULL,
    master_table_id bigint DEFAULT NULL NULL,
    sub_join_column_id bigint DEFAULT NULL NULL,
    sub_join_many bit DEFAULT NULL NULL,
    tree_parent_column_id bigint DEFAULT NULL NULL,
    tree_name_column_id bigint DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'数据源配置的编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'data_source_config_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'生成场景',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'scene'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'表名称',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'table_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'表描述',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'table_comment'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'备注',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模块名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'module_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'业务名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'business_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'类名称',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'class_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'类描述',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'class_comment'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'作者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'author'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模板类型',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'template_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'前端类型',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'front_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'父菜单编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'parent_menu_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'主表的编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'master_table_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'子表关联主表的字段编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'sub_join_column_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'主表与子表是否一对多',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'sub_join_many'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'树表的父字段编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'tree_parent_column_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'树表的名字字段编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'tree_name_column_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'代码生成表定义',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_codegen_table'
GO
-- ----------------------------
-- Table structure for infra_config
-- ----------------------------
DROP TABLE IF EXISTS infra_config
GO
CREATE TABLE infra_config (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    category nvarchar(100)  NOT NULL,
    type smallint  NOT NULL,
    name nvarchar(200) DEFAULT N'' NOT NULL,
    config_key nvarchar(200) DEFAULT N'' NOT NULL,
    value nvarchar(1000) DEFAULT N'' NOT NULL,
    visible bit  NOT NULL,
    remark nvarchar(1000) DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_infra_config_01 ON infra_config (config_key)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'参数主键',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_config',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'参数分组',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_config',
    'COLUMN', N'category'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'参数类型',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_config',
    'COLUMN', N'type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'参数名称',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_config',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'参数键名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_config',
    'COLUMN', N'config_key'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'参数键值',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_config',
    'COLUMN', N'value'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否可见',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_config',
    'COLUMN', N'visible'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'备注',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_config',
    'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_config',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_config',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_config',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_config',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_config',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'参数配置表',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_config'
GO

-- ----------------------------
-- Records of infra_config
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT infra_config ON
GO
INSERT INTO infra_config (id, category, type, name, config_key, value, visible, remark, creator, create_time, updater, update_time, deleted) VALUES (2, N'biz', 1, N'用户管理-账号初始密码', N'system.user.init-password', N'__JYW_INITIAL_PASSWORD__', N'0', N'初始化密码 123456', N'admin', N'2021-01-05 17:03:48', N'1', N'2024-07-20 17:22:47', N'0')
GO
INSERT INTO infra_config (id, category, type, name, config_key, value, visible, remark, creator, create_time, updater, update_time, deleted) VALUES (7, N'url', 2, N'MySQL 监控的地址', N'url.druid', N'', N'1', N'', N'1', N'2023-04-07 13:41:16', N'1', N'2023-04-07 14:33:38', N'0')
GO
INSERT INTO infra_config (id, category, type, name, config_key, value, visible, remark, creator, create_time, updater, update_time, deleted) VALUES (8, N'url', 2, N'SkyWalking 监控的地址', N'url.skywalking', N'', N'1', N'', N'1', N'2023-04-07 13:41:16', N'1', N'2023-04-07 14:57:03', N'0')
GO
INSERT INTO infra_config (id, category, type, name, config_key, value, visible, remark, creator, create_time, updater, update_time, deleted) VALUES (9, N'url', 2, N'Spring Boot Admin 监控的地址', N'url.spring-boot-admin', N'', N'1', N'', N'1', N'2023-04-07 13:41:16', N'1', N'2023-04-07 14:52:07', N'0')
GO
INSERT INTO infra_config (id, category, type, name, config_key, value, visible, remark, creator, create_time, updater, update_time, deleted) VALUES (10, N'url', 2, N'Swagger 接口文档的地址', N'url.swagger', N'', N'1', N'', N'1', N'2023-04-07 13:41:16', N'1', N'2023-04-07 14:59:00', N'0')
GO
INSERT INTO infra_config (id, category, type, name, config_key, value, visible, remark, creator, create_time, updater, update_time, deleted) VALUES (12, N'test2', 2, N'test3', N'test4', N'test5', N'1', N'test6', N'1', N'2023-12-03 09:55:16', N'1', N'2025-04-06 21:00:09', N'0')
GO
INSERT INTO infra_config (id, category, type, name, config_key, value, visible, remark, creator, create_time, updater, update_time, deleted) VALUES (13, N'用户管理-账号初始密码', 2, N'用户管理-注册开关', N'system.user.register-enabled', N'true', N'0', N'', N'1', N'2025-04-26 17:23:41', N'1', N'2025-04-26 17:23:41', N'0')
GO
GO
SET IDENTITY_INSERT infra_config OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for infra_data_source_config
-- ----------------------------
DROP TABLE IF EXISTS infra_data_source_config
GO
CREATE TABLE infra_data_source_config (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    name nvarchar(200) DEFAULT N'' NOT NULL,
    url nvarchar(2048)  NOT NULL,
    username nvarchar(510)  NOT NULL,
    password nvarchar(510) DEFAULT N'' NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'主键编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_data_source_config',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'参数名称',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_data_source_config',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'数据源连接',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_data_source_config',
    'COLUMN', N'url'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_data_source_config',
    'COLUMN', N'username'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'密码',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_data_source_config',
    'COLUMN', N'password'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_data_source_config',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_data_source_config',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_data_source_config',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_data_source_config',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_data_source_config',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'数据源配置表',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_data_source_config'
GO
-- ----------------------------
-- Table structure for infra_file
-- ----------------------------
DROP TABLE IF EXISTS infra_file
GO
CREATE TABLE infra_file (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    config_id bigint DEFAULT NULL NULL,
    name nvarchar(512) DEFAULT NULL NULL,
    path nvarchar(1024)  NOT NULL,
    url nvarchar(2048)  NOT NULL,
    type nvarchar(256) DEFAULT NULL NULL,
    size int  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'文件编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'配置编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file',
    'COLUMN', N'config_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'文件名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'文件路径',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file',
    'COLUMN', N'path'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'文件 URL',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file',
    'COLUMN', N'url'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'文件类型',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file',
    'COLUMN', N'type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'文件大小',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file',
    'COLUMN', N'size'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'文件表',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file'
GO
-- ----------------------------
-- Table structure for infra_file_config
-- ----------------------------
DROP TABLE IF EXISTS infra_file_config
GO
CREATE TABLE infra_file_config (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    name nvarchar(126)  NOT NULL,
    storage smallint  NOT NULL,
    remark nvarchar(510) DEFAULT NULL NULL,
    master bit  NOT NULL,
    config nvarchar(max)  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_config',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'配置名',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_config',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'存储器',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_config',
    'COLUMN', N'storage'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'备注',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_config',
    'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否为主配置',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_config',
    'COLUMN', N'master'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'存储配置',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_config',
    'COLUMN', N'config'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_config',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_config',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_config',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_config',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_config',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'文件配置表',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_config'
GO

-- ----------------------------
-- Records of infra_file_config
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT infra_file_config ON
GO
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (4, N'数据库（示例）', 1, N'我是数据库', N'0', N'{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.db.DBFileClientConfig","domain":"http://127.0.0.1:48080"}', N'1', N'2022-03-15 23:56:24', N'1', N'2026-09-01 16:54:50', N'0')
GO
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (22, N'七牛存储器（示例）', 20, N'请换成你自己的密钥！！！', N'1', N'{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"s3-cn-south-1.qiniucs.com","domain":"http://test.yudao.iocoder.cn","bucket":"ruoyi-vue-pro","accessKey":"unconfigured","accessSecret":"unconfigured","enablePathStyleAccess":false,"enablePublicAccess":true,"region":null}', N'1', N'2024-01-13 22:11:12', N'1', N'2026-09-01 16:54:50', N'0')
GO
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (24, N'腾讯云存储（示例）', 20, N'请换成你的密钥！！！', N'0', N'{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"https://cos.ap-shanghai.myqcloud.com","domain":"http://tengxun-oss.iocoder.cn","bucket":"aoteman-1255880240","accessKey":"unconfigured","accessSecret":"unconfigured","enablePathStyleAccess":false,"enablePublicAccess":true}', N'1', N'2024-11-09 16:03:22', N'1', N'2026-07-02 15:35:07', N'0')
GO
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (25, N'阿里云存储（示例）', 20, N'', N'0', N'{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"oss-cn-beijing.aliyuncs.com","domain":"http://ali-oss.iocoder.cn","bucket":"yunai-aoteman","accessKey":"unconfigured","accessSecret":"unconfigured","enablePathStyleAccess":false,"enablePublicAccess":true}', N'1', N'2024-11-09 16:47:08', N'1', N'2026-07-02 15:35:07', N'0')
GO
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (26, N'火山云存储（示例）', 20, N'', N'0', N'{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"tos-s3-cn-beijing.volces.com","domain":null,"bucket":"yunai","accessKey":"unconfigured","accessSecret":"unconfigured","enablePathStyleAccess":false,"enablePublicAccess":true}', N'1', N'2024-11-09 16:56:42', N'1', N'2026-07-02 15:35:07', N'0')
GO
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (27, N'华为云存储（示例）', 20, N'', N'0', N'{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"obs.cn-east-3.myhuaweicloud.com","domain":"","bucket":"yudao","accessKey":"unconfigured","accessSecret":"unconfigured","enablePathStyleAccess":false,"enablePublicAccess":true}', N'1', N'2024-11-09 17:18:41', N'1', N'2026-07-02 15:35:07', N'0')
GO
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (28, N'MinIO 存储（示例）', 20, N'', N'0', N'{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"http://127.0.0.1:9000","domain":"http://127.0.0.1:9000/yudao","bucket":"yudao","accessKey":"unconfigured","accessSecret":"unconfigured","enablePathStyleAccess":false,"enablePublicAccess":true}', N'1', N'2024-11-09 17:43:10', N'1', N'2026-07-02 15:35:07', N'0')
GO
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (29, N'本地存储（示例）', 10, N'mac/linux 使用 /，windows 使用 \', N'0', N'{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.local.LocalFileClientConfig","basePath":"/Users/yunai/tmp/file","domain":"http://127.0.0.1:48080"}', N'1', N'2025-05-02 11:25:45', N'1', N'2026-07-02 15:35:07', N'0')
GO
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (30, N'SFTP 存储（示例）', 12, N'', N'0', N'{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.sftp.SftpFileClientConfig","basePath":"/upload","domain":"http://127.0.0.1:48080","host":"127.0.0.1","port":2222,"username":"foo","password":"unconfigured"}', N'1', N'2025-05-02 16:34:10', N'1', N'2026-07-02 15:35:07', N'0')
GO
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (34, N'七牛云存储【私有】（示例）', 20, N'请换成你自己的密钥！！！', N'0', N'{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"s3.cn-south-1.qiniucs.com","domain":"http://t151glocd.hn-bkt.clouddn.com","bucket":"ruoyi-vue-pro-private","accessKey":"unconfigured","accessSecret":"unconfigured","enablePathStyleAccess":false,"enablePublicAccess":false}', N'1', N'2025-08-17 21:22:00', N'1', N'2026-07-02 15:35:07', N'0')
GO
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (35, N'1', 20, N'1', N'0', N'{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"http://www.baidu.com","domain":"http://www.xxx.com","bucket":"1","accessKey":"unconfigured","accessSecret":"unconfigured","enablePathStyleAccess":false,"enablePublicAccess":false,"region":"1"}', N'1', N'2025-10-02 14:32:12', N'1', N'2026-07-02 15:35:07', N'0')
GO
INSERT INTO infra_file_config (id, name, storage, remark, master, config, creator, create_time, updater, update_time, deleted) VALUES (36, N'RustFS 存储（示例）', 20, N'请先部署 RustFS、创建存储桶，并替换成你自己的地址和密钥！！！', N'0', N'{"@class":"cn.iocoder.yudao.module.infra.framework.file.core.client.s3.S3FileClientConfig","endpoint":"http://127.0.0.1:9000","domain":"http://127.0.0.1:9000/ruoyi-vue-pro","bucket":"ruoyi-vue-pro","accessKey":"unconfigured","accessSecret":"unconfigured","enablePathStyleAccess":true,"enablePublicAccess":false,"region":"us-east-1"}', N'1', N'2026-10-25 23:01:12', N'1', N'2026-10-25 23:01:12', N'0')
GO
SET IDENTITY_INSERT infra_file_config OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for infra_file_content
-- ----------------------------
DROP TABLE IF EXISTS infra_file_content
GO
CREATE TABLE infra_file_content (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    config_id bigint  NOT NULL,
    path nvarchar(1024)  NOT NULL,
    content varbinary(max)  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_infra_file_content_01 ON infra_file_content (config_id, path)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_content',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'配置编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_content',
    'COLUMN', N'config_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'文件路径',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_content',
    'COLUMN', N'path'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'文件内容',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_content',
    'COLUMN', N'content'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_content',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_content',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_content',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_content',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_content',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'文件表',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_file_content'
GO
-- ----------------------------
-- Table structure for infra_job
-- ----------------------------
DROP TABLE IF EXISTS infra_job
GO
CREATE TABLE infra_job (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    name nvarchar(64)  NOT NULL,
    status smallint  NOT NULL,
    handler_name nvarchar(128)  NOT NULL,
    handler_param nvarchar(510) DEFAULT NULL NULL,
    cron_expression nvarchar(64)  NOT NULL,
    retry_count int DEFAULT 0 NOT NULL,
    retry_interval int DEFAULT 0 NOT NULL,
    monitor_timeout int DEFAULT 0 NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'任务编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'任务名称',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'任务状态',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'处理器的名字',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job',
    'COLUMN', N'handler_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'处理器的参数',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job',
    'COLUMN', N'handler_param'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'CRON 表达式',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job',
    'COLUMN', N'cron_expression'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'重试次数',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job',
    'COLUMN', N'retry_count'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'重试间隔',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job',
    'COLUMN', N'retry_interval'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'监控超时时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job',
    'COLUMN', N'monitor_timeout'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'定时任务表',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job'
GO

-- ----------------------------
-- Records of infra_job
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT infra_job ON
GO
INSERT INTO infra_job (id, name, status, handler_name, handler_param, cron_expression, retry_count, retry_interval, monitor_timeout, creator, create_time, updater, update_time, deleted) VALUES (25, N'访问日志清理 Job', 2, N'accessLogCleanJob', N'', N'0 0 0 * * ?', 3, 0, 0, N'1', N'2023-10-03 10:59:41', N'1', N'2023-10-03 11:01:10', N'0')
GO
INSERT INTO infra_job (id, name, status, handler_name, handler_param, cron_expression, retry_count, retry_interval, monitor_timeout, creator, create_time, updater, update_time, deleted) VALUES (26, N'错误日志清理 Job', 2, N'errorLogCleanJob', N'', N'0 0 0 * * ?', 3, 0, 0, N'1', N'2023-10-03 11:00:43', N'1', N'2023-10-03 11:01:12', N'0')
GO
INSERT INTO infra_job (id, name, status, handler_name, handler_param, cron_expression, retry_count, retry_interval, monitor_timeout, creator, create_time, updater, update_time, deleted) VALUES (27, N'任务日志清理 Job', 2, N'jobLogCleanJob', N'', N'0 0 0 * * ?', 3, 0, 0, N'1', N'2023-10-03 11:01:33', N'1', N'2024-09-12 13:40:34', N'0')
GO
INSERT INTO infra_job (id, name, status, handler_name, handler_param, cron_expression, retry_count, retry_interval, monitor_timeout, creator, create_time, updater, update_time, deleted) VALUES (33, N'demoJob', 2, N'demoJob', N'', N'0 * * * * ?', 1, 1, 0, N'1', N'2024-10-27 19:38:46', N'1', N'2025-05-10 18:13:54', N'0')
GO
GO
GO
GO
SET IDENTITY_INSERT infra_job OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for infra_job_log
-- ----------------------------
DROP TABLE IF EXISTS infra_job_log
GO
CREATE TABLE infra_job_log (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    job_id bigint  NOT NULL,
    handler_name nvarchar(128)  NOT NULL,
    handler_param nvarchar(510) DEFAULT NULL NULL,
    execute_index smallint DEFAULT 1 NOT NULL,
    begin_time datetime2  NOT NULL,
    end_time datetime2 DEFAULT NULL NULL,
    duration int DEFAULT NULL NULL,
    status smallint  NOT NULL,
    result nvarchar(max) DEFAULT N'' NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_infra_job_log_01 ON infra_job_log (job_id)
GO
CREATE INDEX idx_infra_job_log_02 ON infra_job_log (create_time)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'日志编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'任务编号',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log',
    'COLUMN', N'job_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'处理器的名字',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log',
    'COLUMN', N'handler_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'处理器的参数',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log',
    'COLUMN', N'handler_param'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'第几次执行',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log',
    'COLUMN', N'execute_index'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'开始执行时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log',
    'COLUMN', N'begin_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'结束执行时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log',
    'COLUMN', N'end_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'执行时长',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log',
    'COLUMN', N'duration'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'任务状态',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'结果数据',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log',
    'COLUMN', N'result'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'定时任务日志表',
    'SCHEMA', N'dbo',
    'TABLE', N'infra_job_log'
GO
-- ----------------------------
-- Table structure for system_dept
-- ----------------------------
DROP TABLE IF EXISTS system_dept
GO
CREATE TABLE system_dept (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    name nvarchar(60) DEFAULT N'' NOT NULL,
    parent_id bigint DEFAULT 0 NOT NULL,
    sort int DEFAULT 0 NOT NULL,
    leader_user_id bigint DEFAULT NULL NULL,
    phone nvarchar(22) DEFAULT NULL NULL,
    email nvarchar(100) DEFAULT NULL NULL,
    status smallint  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'部门id',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dept',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'部门名称',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dept',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'父部门id',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dept',
    'COLUMN', N'parent_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'显示顺序',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dept',
    'COLUMN', N'sort'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'负责人',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dept',
    'COLUMN', N'leader_user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'联系电话',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dept',
    'COLUMN', N'phone'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'邮箱',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dept',
    'COLUMN', N'email'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'部门状态（0正常 1停用）',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dept',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dept',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dept',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dept',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dept',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dept',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dept',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'部门表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dept'
GO

-- ----------------------------
-- Records of system_dept
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_dept ON
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (100, N'芋道源码', 0, 0, 1, N'15888888888', N'ry@qq.com', 0, N'admin', N'2021-01-05 17:03:47', N'1', N'2026-01-04 18:01:12', N'0', 1)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (101, N'深圳总公司', 100, 1, 104, N'15888888888', N'ry@qq.com', 0, N'admin', N'2021-01-05 17:03:47', N'1', N'2025-03-29 15:49:55', N'0', 1)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (102, N'长沙分公司', 100, 2, NULL, N'15888888888', N'ry@qq.com', 0, N'admin', N'2021-01-05 17:03:47', N'', N'2021-12-15 05:01:40', N'0', 1)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (103, N'研发部门', 101, 1, 104, N'15888888888', N'ry@qq.com', 0, N'admin', N'2021-01-05 17:03:47', N'1', N'2026-01-04 18:01:24', N'0', 1)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (104, N'市场部门', 101, 2, NULL, N'15888888888', N'ry@qq.com', 0, N'admin', N'2021-01-05 17:03:47', N'', N'2021-12-15 05:01:38', N'0', 1)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (105, N'测试部门', 101, 3, NULL, N'15888888888', N'ry@qq.com', 0, N'admin', N'2021-01-05 17:03:47', N'1', N'2022-05-16 20:25:15', N'0', 1)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (106, N'财务部门', 101, 4, 103, N'15888888888', N'ry@qq.com', 0, N'admin', N'2021-01-05 17:03:47', N'103', N'2022-01-15 21:32:22', N'0', 1)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (107, N'运维部门', 101, 5, 1, N'15888888888', N'ry@qq.com', 0, N'admin', N'2021-01-05 17:03:47', N'1', N'2023-12-02 09:28:22', N'0', 1)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (108, N'市场部门', 102, 1, NULL, N'15888888888', N'ry@qq.com', 0, N'admin', N'2021-01-05 17:03:47', N'1', N'2022-02-16 08:35:45', N'0', 1)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (109, N'财务部门', 102, 2, NULL, N'15888888888', N'ry@qq.com', 0, N'admin', N'2021-01-05 17:03:47', N'', N'2021-12-15 05:01:29', N'0', 1)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (110, N'新部门', 0, 1, NULL, NULL, NULL, 0, N'110', N'2022-02-23 20:46:30', N'110', N'2022-02-23 20:46:30', N'0', 121)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (111, N'顶级部门', 0, 1, NULL, NULL, NULL, 0, N'113', N'2022-03-07 21:44:50', N'113', N'2022-03-07 21:44:50', N'0', 122)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (112, N'产品部门', 101, 100, 1, NULL, NULL, 1, N'1', N'2023-12-02 09:45:13', N'1', N'2023-12-02 09:45:31', N'0', 1)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (113, N'支持部门', 102, 3, 104, NULL, NULL, 1, N'1', N'2023-12-02 09:47:38', N'1', N'2025-03-29 15:00:56', N'0', 1)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (116, N'某个子部门', 0, 1, NULL, NULL, NULL, 0, N'1', N'2025-12-08 14:51:12', N'1', N'2025-12-08 14:51:12', N'0', 1)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (117, N'某个子部门 2', 0, 2, NULL, NULL, NULL, 0, N'1', N'2025-12-08 14:51:25', N'1', N'2025-12-08 14:51:25', N'0', 1)
GO
INSERT INTO system_dept (id, name, parent_id, sort, leader_user_id, phone, email, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (125, N'领用验证部门', 0, 0, NULL, NULL, NULL, 0, N'', N'2026-10-08 02:21:33', N'', N'2026-10-08 02:21:33', N'0', 165)
GO
SET IDENTITY_INSERT system_dept OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_dict_data
-- ----------------------------
DROP TABLE IF EXISTS system_dict_data
GO
CREATE TABLE system_dict_data (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    sort int DEFAULT 0 NOT NULL,
    label nvarchar(200) DEFAULT N'' NOT NULL,
    value nvarchar(200) DEFAULT N'' NOT NULL,
    dict_type nvarchar(200) DEFAULT N'' NOT NULL,
    status smallint DEFAULT 0 NOT NULL,
    color_type nvarchar(200) DEFAULT N'' NULL,
    css_class nvarchar(200) DEFAULT N'' NULL,
    remark nvarchar(1000) DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'字典编码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_data',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'字典排序',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_data',
    'COLUMN', N'sort'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'字典标签',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_data',
    'COLUMN', N'label'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'字典键值',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_data',
    'COLUMN', N'value'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'字典类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_data',
    'COLUMN', N'dict_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'状态（0正常 1停用）',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_data',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'颜色类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_data',
    'COLUMN', N'color_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'css 样式',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_data',
    'COLUMN', N'css_class'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'备注',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_data',
    'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_data',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_data',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_data',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_data',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_data',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'字典数据表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_data'
GO

-- ----------------------------
-- Records of system_dict_data
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_dict_data ON
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (1, 1, N'男', N'1', N'system_user_sex', 0, N'primary', N'A', N'性别男', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (2, 2, N'女', N'2', N'system_user_sex', 0, N'success', N'', N'性别女', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (3, 1, N'正常', N'1', N'infra_job_status', 0, N'success', N'', N'正常状态', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (4, 2, N'暂停', N'2', N'infra_job_status', 0, N'danger', N'', N'停用状态', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (5, 1, N'系统内置', N'1', N'infra_config_type', 0, N'danger', N'', N'参数类型 - 系统内置', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (6, 2, N'自定义', N'2', N'infra_config_type', 0, N'primary', N'', N'参数类型 - 自定义', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (7, 1, N'通知', N'1', N'system_notice_type', 0, N'success', N'', N'通知', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (8, 2, N'公告', N'2', N'system_notice_type', 0, N'info', N'', N'公告', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (9, 0, N'其它', N'0', N'infra_operate_type', 0, N'default', N'', N'其它操作', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (10, 1, N'查询', N'1', N'infra_operate_type', 0, N'info', N'', N'查询操作', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (11, 2, N'新增', N'2', N'infra_operate_type', 0, N'primary', N'', N'新增操作', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (12, 3, N'修改', N'3', N'infra_operate_type', 0, N'warning', N'', N'修改操作', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (13, 4, N'删除', N'4', N'infra_operate_type', 0, N'danger', N'', N'删除操作', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (14, 5, N'导出', N'5', N'infra_operate_type', 0, N'default', N'', N'导出操作', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (15, 6, N'导入', N'6', N'infra_operate_type', 0, N'default', N'', N'导入操作', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (16, 1, N'开启', N'0', N'common_status', 0, N'primary', N'', N'开启状态', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (17, 2, N'关闭', N'1', N'common_status', 0, N'info', N'', N'关闭状态', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (18, 1, N'目录', N'1', N'system_menu_type', 0, N'', N'', N'目录', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (19, 2, N'菜单', N'2', N'system_menu_type', 0, N'', N'', N'菜单', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (20, 3, N'按钮', N'3', N'system_menu_type', 0, N'', N'', N'按钮', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (21, 1, N'内置', N'1', N'system_role_type', 0, N'danger', N'', N'内置角色', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (22, 2, N'自定义', N'2', N'system_role_type', 0, N'primary', N'', N'自定义角色', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (23, 1, N'全部数据权限', N'1', N'system_data_scope', 0, N'', N'', N'全部数据权限', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (24, 2, N'指定部门数据权限', N'2', N'system_data_scope', 0, N'', N'', N'指定部门数据权限', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (25, 3, N'本部门数据权限', N'3', N'system_data_scope', 0, N'', N'', N'本部门数据权限', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (26, 4, N'本部门及以下数据权限', N'4', N'system_data_scope', 0, N'', N'', N'本部门及以下数据权限', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (27, 5, N'仅本人数据权限', N'5', N'system_data_scope', 0, N'', N'', N'仅本人数据权限', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (28, 0, N'成功', N'0', N'system_login_result', 0, N'success', N'', N'登陆结果 - 成功', N'', N'2021-01-18 06:17:36', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (29, 10, N'账号或密码不正确', N'10', N'system_login_result', 0, N'primary', N'', N'登陆结果 - 账号或密码不正确', N'', N'2021-01-18 06:17:54', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (30, 20, N'用户被禁用', N'20', N'system_login_result', 0, N'warning', N'', N'登陆结果 - 用户被禁用', N'', N'2021-01-18 06:17:54', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (31, 30, N'验证码不存在', N'30', N'system_login_result', 0, N'info', N'', N'登陆结果 - 验证码不存在', N'', N'2021-01-18 06:17:54', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (32, 31, N'验证码不正确', N'31', N'system_login_result', 0, N'info', N'', N'登陆结果 - 验证码不正确', N'', N'2021-01-18 06:17:54', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (33, 100, N'未知异常', N'100', N'system_login_result', 0, N'danger', N'', N'登陆结果 - 未知异常', N'', N'2021-01-18 06:17:54', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (34, 1, N'是', N'true', N'infra_boolean_string', 0, N'danger', N'', N'Boolean 是否类型 - 是', N'', N'2021-01-19 03:20:55', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (35, 1, N'否', N'false', N'infra_boolean_string', 0, N'info', N'', N'Boolean 是否类型 - 否', N'', N'2021-01-19 03:20:55', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (36, 1, N'单表（增删改查）', N'1', N'infra_codegen_template_type', 0, N'', N'', NULL, N'', N'2021-02-05 07:09:06', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (37, 2, N'树表（增删改查）', N'2', N'infra_codegen_template_type', 0, N'', N'', NULL, N'', N'2021-02-05 07:14:46', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (38, 0, N'初始化中', N'0', N'infra_job_status', 0, N'primary', N'', NULL, N'', N'2021-02-07 07:46:49', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (39, 0, N'运行中', N'0', N'infra_job_log_status', 0, N'primary', N'', N'RUNNING', N'', N'2021-02-08 10:04:24', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (40, 1, N'成功', N'1', N'infra_job_log_status', 0, N'success', N'', NULL, N'', N'2021-02-08 10:06:57', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (41, 2, N'失败', N'2', N'infra_job_log_status', 0, N'warning', N'', N'失败', N'', N'2021-02-08 10:07:38', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (42, 1, N'会员', N'1', N'user_type', 0, N'primary', N'', NULL, N'', N'2021-02-26 00:16:27', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (43, 2, N'管理员', N'2', N'user_type', 0, N'success', N'', NULL, N'', N'2021-02-26 00:16:34', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (44, 0, N'未处理', N'0', N'infra_api_error_log_process_status', 0, N'primary', N'', NULL, N'', N'2021-02-26 07:07:19', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (45, 1, N'已处理', N'1', N'infra_api_error_log_process_status', 0, N'success', N'', NULL, N'', N'2021-02-26 07:07:26', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (46, 2, N'已忽略', N'2', N'infra_api_error_log_process_status', 0, N'danger', N'', NULL, N'', N'2021-02-26 07:07:34', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (47, 1, N'阿里云', N'ALIYUN', N'system_sms_channel_code', 0, N'primary', N'', NULL, N'1', N'2021-04-05 01:05:26', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (48, 1, N'验证码', N'1', N'system_sms_template_type', 0, N'warning', N'', NULL, N'1', N'2021-04-05 21:50:57', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (49, 2, N'通知', N'2', N'system_sms_template_type', 0, N'primary', N'', NULL, N'1', N'2021-04-05 21:51:08', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (50, 0, N'营销', N'3', N'system_sms_template_type', 0, N'danger', N'', NULL, N'1', N'2021-04-05 21:51:15', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (51, 0, N'初始化', N'0', N'system_sms_send_status', 0, N'primary', N'', NULL, N'1', N'2021-04-11 20:18:33', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (52, 1, N'发送成功', N'10', N'system_sms_send_status', 0, N'success', N'', NULL, N'1', N'2021-04-11 20:18:43', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (53, 2, N'发送失败', N'20', N'system_sms_send_status', 0, N'danger', N'', NULL, N'1', N'2021-04-11 20:18:49', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (54, 3, N'不发送', N'30', N'system_sms_send_status', 0, N'info', N'', NULL, N'1', N'2021-04-11 20:19:44', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (55, 0, N'等待结果', N'0', N'system_sms_receive_status', 0, N'primary', N'', NULL, N'1', N'2021-04-11 20:27:43', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (56, 1, N'接收成功', N'10', N'system_sms_receive_status', 0, N'success', N'', NULL, N'1', N'2021-04-11 20:29:25', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (57, 2, N'接收失败', N'20', N'system_sms_receive_status', 0, N'danger', N'', NULL, N'1', N'2021-04-11 20:29:31', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (58, 0, N'调试(钉钉)', N'DEBUG_DING_TALK', N'system_sms_channel_code', 0, N'info', N'', NULL, N'1', N'2021-04-13 00:20:37', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (59, 100, N'账号登录', N'100', N'system_login_type', 0, N'primary', N'', N'账号登录', N'1', N'2021-10-06 00:52:02', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (60, 101, N'社交登录', N'101', N'system_login_type', 0, N'info', N'', N'社交登录', N'1', N'2021-10-06 00:52:17', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (61, 200, N'主动登出', N'200', N'system_login_type', 0, N'primary', N'', N'主动登出', N'1', N'2021-10-06 00:52:58', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (62, 202, N'强制登出', N'202', N'system_login_type', 0, N'danger', N'', N'强制退出', N'1', N'2021-10-06 00:53:41', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (103, 1, N'管理后台', N'1', N'infra_codegen_scene', 0, N'', N'', N'代码生成的场景枚举 - 管理后台', N'1', N'2022-02-02 13:15:06', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (104, 2, N'用户 APP', N'2', N'infra_codegen_scene', 0, N'', N'', N'代码生成的场景枚举 - 用户 APP', N'1', N'2022-02-02 13:15:19', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (105, 1, N'数据库', N'1', N'infra_file_storage', 0, N'default', N'', NULL, N'1', N'2022-03-15 00:25:28', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (106, 10, N'本地磁盘', N'10', N'infra_file_storage', 0, N'default', N'', NULL, N'1', N'2022-03-15 00:25:41', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (107, 11, N'FTP 服务器', N'11', N'infra_file_storage', 0, N'default', N'', NULL, N'1', N'2022-03-15 00:26:06', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (108, 12, N'SFTP 服务器', N'12', N'infra_file_storage', 0, N'default', N'', NULL, N'1', N'2022-03-15 00:26:22', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (109, 20, N'S3 对象存储', N'20', N'infra_file_storage', 0, N'default', N'', NULL, N'1', N'2022-03-15 00:26:31', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (110, 103, N'短信登录', N'103', N'system_login_type', 0, N'default', N'', NULL, N'1', N'2022-05-09 23:57:58', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (111, 1, N'password', N'password', N'system_oauth2_grant_type', 0, N'default', N'', N'密码模式', N'1', N'2022-05-12 00:22:05', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (112, 2, N'authorization_code', N'authorization_code', N'system_oauth2_grant_type', 0, N'primary', N'', N'授权码模式', N'1', N'2022-05-12 00:22:59', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (113, 3, N'implicit', N'implicit', N'system_oauth2_grant_type', 0, N'success', N'', N'简化模式', N'1', N'2022-05-12 00:23:40', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (114, 4, N'client_credentials', N'client_credentials', N'system_oauth2_grant_type', 0, N'default', N'', N'客户端模式', N'1', N'2022-05-12 00:23:51', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (115, 5, N'refresh_token', N'refresh_token', N'system_oauth2_grant_type', 0, N'info', N'', N'刷新模式', N'1', N'2022-05-12 00:24:02', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (148, 10, N'微信小程序', N'10', N'terminal', 0, N'default', N'', N'终端 - 微信小程序', N'1', N'2022-12-10 10:51:11', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (149, 20, N'H5 网页', N'20', N'terminal', 0, N'default', N'', N'终端 - H5 网页', N'1', N'2022-12-10 10:51:30', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (150, 11, N'微信公众号', N'11', N'terminal', 0, N'default', N'', N'终端 - 微信公众号', N'1', N'2022-12-10 10:54:16', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (151, 31, N'苹果 App', N'31', N'terminal', 0, N'default', N'', N'终端 - 苹果 App', N'1', N'2022-12-10 10:54:42', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (152, 32, N'安卓 App', N'32', N'terminal', 0, N'default', N'', N'终端 - 安卓 App', N'1', N'2022-12-10 10:55:02', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (177, 0, N'初始化', N'0', N'system_mail_send_status', 0, N'primary', N'', N'邮件发送状态 - 初始化
', N'1', N'2023-01-26 09:53:49', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (178, 10, N'发送成功', N'10', N'system_mail_send_status', 0, N'success', N'', N'邮件发送状态 - 发送成功', N'1', N'2023-01-26 09:54:28', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (179, 20, N'发送失败', N'20', N'system_mail_send_status', 0, N'danger', N'', N'邮件发送状态 - 发送失败', N'1', N'2023-01-26 09:54:50', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (180, 30, N'不发送', N'30', N'system_mail_send_status', 0, N'info', N'', N'邮件发送状态 -  不发送', N'1', N'2023-01-26 09:55:06', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (181, 1, N'通知公告', N'1', N'system_notify_template_type', 0, N'primary', N'', N'站内信模版的类型 - 通知公告', N'1', N'2023-01-28 10:35:59', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (182, 2, N'系统消息', N'2', N'system_notify_template_type', 0, N'success', N'', N'站内信模版的类型 - 系统消息', N'1', N'2023-01-28 10:36:20', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (184, 10, N'Vue2 Element UI 标准模版', N'10', N'infra_codegen_front_type', 0, N'', N'', N'', N'1', N'2023-04-13 00:03:55', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (185, 20, N'Vue3 Element Plus 标准模版', N'20', N'infra_codegen_front_type', 0, N'', N'', N'', N'1', N'2023-04-13 00:04:08', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (186, 30, N'Vben2.0 Ant Design Schema 模版', N'30', N'infra_codegen_front_type', 1, N'', N'', N'', N'1', N'2023-04-13 00:04:26', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (274, 10, N'Gitee', N'10', N'system_social_type', 0, N'', N'', N'', N'1', N'2023-11-04 13:04:42', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (275, 20, N'钉钉', N'20', N'system_social_type', 0, N'', N'', N'', N'1', N'2023-11-04 13:04:54', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (276, 30, N'企业微信', N'30', N'system_social_type', 0, N'', N'', N'', N'1', N'2023-11-04 13:05:09', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (277, 31, N'微信公众平台', N'31', N'system_social_type', 0, N'', N'', N'', N'1', N'2023-11-04 13:05:18', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (278, 32, N'微信开放平台', N'32', N'system_social_type', 0, N'', N'', N'', N'1', N'2023-11-04 13:05:30', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (279, 34, N'微信小程序', N'34', N'system_social_type', 0, N'', N'', N'', N'1', N'2023-11-04 13:05:38', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (282, 15, N'子表', N'15', N'infra_codegen_template_type', 0, N'default', N'', N'', N'1', N'2023-11-13 23:06:16', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (283, 10, N'主表（标准模式）', N'10', N'infra_codegen_template_type', 0, N'default', N'', N'', N'1', N'2023-11-14 12:32:49', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (284, 11, N'主表（ERP 模式）', N'11', N'infra_codegen_template_type', 0, N'default', N'', N'', N'1', N'2023-11-14 12:33:05', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (285, 12, N'主表（内嵌模式）', N'12', N'infra_codegen_template_type', 0, N'', N'', N'', N'1', N'2023-11-14 12:33:31', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (353, 1, N'天', N'1', N'date_interval', 0, N'', N'', N'', N'1', N'2024-03-29 22:50:26', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (354, 2, N'周', N'2', N'date_interval', 0, N'', N'', N'', N'1', N'2024-03-29 22:50:36', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (355, 3, N'月', N'3', N'date_interval', 0, N'', N'', N'', N'1', N'2024-03-29 22:50:46', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (356, 4, N'季度', N'4', N'date_interval', 0, N'', N'', N'', N'1', N'2024-03-29 22:51:01', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (357, 5, N'年', N'5', N'date_interval', 0, N'', N'', N'', N'1', N'2024-03-29 22:51:07', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (407, 2, N'腾讯云', N'TENCENT', N'system_sms_channel_code', 0, N'', N'', N'', N'1', N'2024-07-22 22:23:16', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (408, 3, N'华为云', N'HUAWEI', N'system_sms_channel_code', 0, N'', N'', N'', N'1', N'2024-07-22 22:23:46', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (412, 4, N'七牛云', N'QINIU', N'system_sms_channel_code', 0, N'', N'', N'', N'1', N'2024-08-31 08:45:03', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (596, 40, N'Vben5.0 Ant Design Schema 模版', N'40', N'infra_codegen_front_type', 0, N'', N'', NULL, N'1', N'2025-04-23 21:47:47', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (622, 41, N'Vben5.0 Ant Design 标准模版', N'41', N'infra_codegen_front_type', 0, N'', N'', N'', N'1', N'2025-09-04 23:26:07', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (623, 50, N'Vben5.0 Element Plus Schema 模版', N'50', N'infra_codegen_front_type', 0, N'', N'', N'', N'1', N'2025-09-04 23:26:38', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (624, 51, N'Vben5.0 Element Plus 标准模版', N'51', N'infra_codegen_front_type', 0, N'', N'', N'', N'1', N'2025-09-04 23:26:49', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (626, 40, N'支付宝小程序', N'40', N'system_social_type', 0, N'', N'', N'', N'1', N'2023-11-04 13:05:38', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (627, 60, N'Admin Uniapp 移动端', N'60', N'infra_codegen_front_type', 0, N'', N'', NULL, N'1', N'2025-12-16 19:25:51', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (628, 42, N'Vben5.0 Antdv Next Schema 模版', N'42', N'infra_codegen_front_type', 0, N'', N'', N'', N'1', N'2026-05-23 13:52:25', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (629, 43, N'Vben5.0 Antdv Next 标准模版', N'43', N'infra_codegen_front_type', 0, N'', N'', N'', N'1', N'2026-05-23 13:52:25', N'1', N'2026-08-14 01:49:42', N'0')
GO
GO
GO
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (2937, 105, N'扫码登录', N'105', N'system_login_type', 0, N'primary', N'', NULL, N'1', N'2026-10-24 21:38:51', N'1', N'2026-10-24 21:38:51', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (3014, 50, N'QQ', N'50', N'system_social_type', 0, N'', N'', N'QQ 社交登录', N'1', N'2026-10-31 15:23:46', N'1', N'2026-10-31 15:23:46', N'0')
GO
INSERT INTO system_dict_data (id, sort, label, value, dict_type, status, color_type, css_class, remark, creator, create_time, updater, update_time, deleted) VALUES (3015, 60, N'微博', N'60', N'system_social_type', 0, N'', N'', N'微博社交登录', N'1', N'2026-10-31 15:23:46', N'1', N'2026-10-31 15:23:46', N'0')
GO
SET IDENTITY_INSERT system_dict_data OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_dict_type
-- ----------------------------
DROP TABLE IF EXISTS system_dict_type
GO
CREATE TABLE system_dict_type (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    name nvarchar(200) DEFAULT N'' NOT NULL,
    type nvarchar(200) DEFAULT N'' NOT NULL,
    status smallint DEFAULT 0 NOT NULL,
    remark nvarchar(1000) DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    deleted_time datetime2 DEFAULT NULL NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'字典主键',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_type',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'字典名称',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_type',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'字典类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_type',
    'COLUMN', N'type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'状态（0正常 1停用）',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_type',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'备注',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_type',
    'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_type',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_type',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_type',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_type',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_type',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'删除时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_type',
    'COLUMN', N'deleted_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'字典类型表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_dict_type'
GO

-- ----------------------------
-- Records of system_dict_type
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_dict_type ON
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (1, N'用户性别', N'system_user_sex', 0, NULL, N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (2, N'参数类型', N'infra_config_type', 0, NULL, N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (3, N'通知类型', N'system_notice_type', 0, NULL, N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (4, N'操作类型', N'infra_operate_type', 0, NULL, N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (5, N'系统状态', N'common_status', 0, NULL, N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (6, N'Boolean 是否类型', N'infra_boolean_string', 0, N'boolean 转是否', N'', N'2021-01-19 03:20:08', N'', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (7, N'登陆结果', N'system_login_result', 0, N'登陆结果', N'', N'2021-01-18 06:17:11', N'', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (8, N'代码生成模板类型', N'infra_codegen_template_type', 0, NULL, N'', N'2021-02-05 07:08:06', N'1', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (9, N'定时任务状态', N'infra_job_status', 0, NULL, N'', N'2021-02-07 07:44:16', N'', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (10, N'定时任务日志状态', N'infra_job_log_status', 0, NULL, N'', N'2021-02-08 10:03:51', N'', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (11, N'用户类型', N'user_type', 0, NULL, N'', N'2021-02-26 00:15:51', N'', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (12, N'API 异常数据的处理状态', N'infra_api_error_log_process_status', 0, NULL, N'', N'2021-02-26 07:07:01', N'', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (13, N'短信渠道编码', N'system_sms_channel_code', 0, NULL, N'1', N'2021-04-05 01:04:50', N'1', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (14, N'短信模板的类型', N'system_sms_template_type', 0, NULL, N'1', N'2021-04-05 21:50:43', N'1', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (15, N'短信发送状态', N'system_sms_send_status', 0, NULL, N'1', N'2021-04-11 20:18:03', N'1', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (16, N'短信接收状态', N'system_sms_receive_status', 0, NULL, N'1', N'2021-04-11 20:27:14', N'1', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (17, N'登陆日志的类型', N'system_login_type', 0, N'登陆日志的类型', N'1', N'2021-10-06 00:50:46', N'1', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (27, N'代码生成的场景枚举', N'infra_codegen_scene', 0, N'代码生成的场景枚举', N'1', N'2022-02-02 13:14:45', N'1', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (28, N'角色类型', N'system_role_type', 0, N'角色类型', N'1', N'2022-02-16 13:01:46', N'1', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (29, N'文件存储器', N'infra_file_storage', 0, N'文件存储器', N'1', N'2022-03-15 00:24:38', N'1', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (30, N'OAuth 2.0 授权类型', N'system_oauth2_grant_type', 0, N'OAuth 2.0 授权类型（模式）', N'1', N'2022-05-12 00:20:52', N'1', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (42, N'终端', N'terminal', 0, N'终端', N'1', N'2022-12-10 10:50:50', N'1', N'2026-08-14 01:49:42', N'0', NULL)
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (48, N'邮件发送状态', N'system_mail_send_status', 0, N'邮件发送状态', N'1', N'2023-01-26 09:53:13', N'1', N'2026-08-14 01:49:42', N'0', N'1970-01-01 00:00:00')
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (49, N'站内信模版的类型', N'system_notify_template_type', 0, N'站内信模版的类型', N'1', N'2023-01-28 10:35:10', N'1', N'2026-08-14 01:49:42', N'0', N'1970-01-01 00:00:00')
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (50, N'代码生成的前端类型', N'infra_codegen_front_type', 0, N'', N'1', N'2023-04-12 23:57:52', N'1', N'2026-08-14 01:49:42', N'0', N'1970-01-01 00:00:00')
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (70, N'社交类型', N'system_social_type', 0, N'', N'1', N'2023-11-04 13:03:54', N'1', N'2026-08-14 01:49:42', N'0', N'1970-01-01 00:00:00')
GO
INSERT INTO system_dict_type (id, name, type, status, remark, creator, create_time, updater, update_time, deleted, deleted_time) VALUES (81, N'时间间隔', N'date_interval', 0, N'', N'1', N'2024-03-29 22:50:09', N'1', N'2026-08-14 01:49:42', N'0', N'1970-01-01 00:00:00')
GO
GO
SET IDENTITY_INSERT system_dict_type OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_login_log
-- ----------------------------
DROP TABLE IF EXISTS system_login_log
GO
CREATE TABLE system_login_log (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    log_type bigint  NOT NULL,
    trace_id nvarchar(128) DEFAULT N'' NOT NULL,
    user_id bigint DEFAULT 0 NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    username nvarchar(100) DEFAULT N'' NOT NULL,
    result smallint  NOT NULL,
    user_ip nvarchar(100)  NOT NULL,
    user_agent nvarchar(1024)  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_system_login_log_01 ON system_login_log (username)
GO
CREATE INDEX idx_system_login_log_02 ON system_login_log (create_time)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'访问ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'日志类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log',
    'COLUMN', N'log_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'链路追踪编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log',
    'COLUMN', N'trace_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log',
    'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log',
    'COLUMN', N'user_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户账号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log',
    'COLUMN', N'username'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'登陆结果',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log',
    'COLUMN', N'result'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户 IP',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log',
    'COLUMN', N'user_ip'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'浏览器 UA',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log',
    'COLUMN', N'user_agent'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'系统访问记录',
    'SCHEMA', N'dbo',
    'TABLE', N'system_login_log'
GO
-- ----------------------------
-- Table structure for system_mail_account
-- ----------------------------
DROP TABLE IF EXISTS system_mail_account
GO
CREATE TABLE system_mail_account (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    mail nvarchar(510)  NOT NULL,
    username nvarchar(510)  NOT NULL,
    password nvarchar(510)  NOT NULL,
    host nvarchar(510)  NOT NULL,
    port int  NOT NULL,
    ssl_enable bit DEFAULT 0 NOT NULL,
    starttls_enable bit DEFAULT 0 NOT NULL,
    timeout int DEFAULT 0 NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'主键',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_account',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'邮箱',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_account',
    'COLUMN', N'mail'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户名',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_account',
    'COLUMN', N'username'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'密码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_account',
    'COLUMN', N'password'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'SMTP 服务器域名',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_account',
    'COLUMN', N'host'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'SMTP 服务器端口',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_account',
    'COLUMN', N'port'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否开启 SSL',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_account',
    'COLUMN', N'ssl_enable'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否开启 STARTTLS',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_account',
    'COLUMN', N'starttls_enable'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'SMTP读取超时，毫秒，0表示不限制',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_account',
    'COLUMN', N'timeout'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_account',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_account',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_account',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_account',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_account',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'邮箱账号表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_account'
GO

-- ----------------------------
-- Records of system_mail_account
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_mail_account ON
GO
INSERT INTO system_mail_account (id, mail, username, password, host, port, ssl_enable, starttls_enable, timeout, creator, create_time, updater, update_time, deleted) VALUES (1, N'7684413@qq.com', N'7684413@qq.com', N'unconfigured', N'127.0.0.1', 8080, N'0', N'0', 0, N'1', N'2023-01-25 17:39:52', N'1', N'2025-04-04 16:34:40', N'0')
GO
INSERT INTO system_mail_account (id, mail, username, password, host, port, ssl_enable, starttls_enable, timeout, creator, create_time, updater, update_time, deleted) VALUES (2, N'ydym_test@163.com', N'ydym_test@163.com', N'unconfigured', N'smtp.163.com', 465, N'1', N'0', 0, N'1', N'2023-01-26 01:26:03', N'1', N'2025-12-20 18:09:32', N'0')
GO
INSERT INTO system_mail_account (id, mail, username, password, host, port, ssl_enable, starttls_enable, timeout, creator, create_time, updater, update_time, deleted) VALUES (3, N'76854114@qq.com', N'3335', N'unconfigured', N'yunai1.cn', 466, N'0', N'0', 0, N'1', N'2023-01-27 15:06:38', N'1', N'2023-01-27 07:08:36', N'1')
GO
INSERT INTO system_mail_account (id, mail, username, password, host, port, ssl_enable, starttls_enable, timeout, creator, create_time, updater, update_time, deleted) VALUES (4, N'7685413x@qq.com', N'2', N'unconfigured', N'4', 5, N'1', N'0', 0, N'1', N'2023-04-12 23:05:06', N'1', N'2023-04-12 15:05:11', N'1')
GO
SET IDENTITY_INSERT system_mail_account OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_mail_log
-- ----------------------------
DROP TABLE IF EXISTS system_mail_log
GO
CREATE TABLE system_mail_log (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    user_id bigint DEFAULT NULL NULL,
    user_type smallint DEFAULT NULL NULL,
    to_mails nvarchar(2048)  NOT NULL,
    cc_mails nvarchar(2048) DEFAULT NULL NULL,
    bcc_mails nvarchar(2048) DEFAULT NULL NULL,
    account_id bigint  NOT NULL,
    from_mail nvarchar(510)  NOT NULL,
    template_id bigint  NOT NULL,
    template_code nvarchar(126)  NOT NULL,
    template_nickname nvarchar(510) DEFAULT NULL NULL,
    template_title nvarchar(510)  NOT NULL,
    template_content nvarchar(max)  NOT NULL,
    template_params nvarchar(510)  NOT NULL,
    send_status smallint DEFAULT 0 NOT NULL,
    send_time datetime2 DEFAULT NULL NULL,
    send_message_id nvarchar(510) DEFAULT NULL NULL,
    send_exception nvarchar(max) DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'user_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'接收邮箱地址',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'to_mails'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'抄送邮箱地址',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'cc_mails'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'密送邮箱地址',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'bcc_mails'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'邮箱账号编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'account_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'发送邮箱地址',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'from_mail'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模板编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'template_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模板编码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'template_code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模版发送人名称',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'template_nickname'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'邮件标题',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'template_title'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'邮件内容',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'template_content'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'邮件参数',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'template_params'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'发送状态',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'send_status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'发送时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'send_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'发送返回的消息 ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'send_message_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'发送异常',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'send_exception'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'邮件日志表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_log'
GO
-- ----------------------------
-- Table structure for system_mail_template
-- ----------------------------
DROP TABLE IF EXISTS system_mail_template
GO
CREATE TABLE system_mail_template (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    name nvarchar(126)  NOT NULL,
    code nvarchar(126)  NOT NULL,
    account_id bigint  NOT NULL,
    nickname nvarchar(510) DEFAULT NULL NULL,
    title nvarchar(510)  NOT NULL,
    content nvarchar(max)  NOT NULL,
    params nvarchar(510)  NOT NULL,
    status smallint  NOT NULL,
    remark nvarchar(510) DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模板名称',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模板编码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template',
    'COLUMN', N'code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'发送的邮箱账号编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template',
    'COLUMN', N'account_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'发送人名称',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template',
    'COLUMN', N'nickname'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模板标题',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template',
    'COLUMN', N'title'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模板内容',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template',
    'COLUMN', N'content'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'参数数组',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template',
    'COLUMN', N'params'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'开启状态',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'备注',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template',
    'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'邮件模版表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_mail_template'
GO

-- ----------------------------
-- Records of system_mail_template
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_mail_template ON
GO
INSERT INTO system_mail_template (id, name, code, account_id, nickname, title, content, params, status, remark, creator, create_time, updater, update_time, deleted) VALUES (13, N'后台用户短信登录', N'admin-sms-login', 1, N'奥特曼', N'你猜我猜', N'<p>您的验证码是{code}，名字是{name}</p>', N'["code","name"]', 0, N'3', N'1', N'2021-10-11 08:10:00', N'1', N'2023-12-02 19:51:14', N'0')
GO
INSERT INTO system_mail_template (id, name, code, account_id, nickname, title, content, params, status, remark, creator, create_time, updater, update_time, deleted) VALUES (14, N'测试模版', N'test_01', 2, N'芋艿', N'一个标题', N'<p>你是 {key01} 吗？</p><p><br></p><p>是的话，赶紧 {key02} 一下！</p>', N'["key01","key02"]', 0, NULL, N'1', N'2023-01-26 01:27:40', N'1', N'2025-07-26 21:48:45', N'0')
GO
INSERT INTO system_mail_template (id, name, code, account_id, nickname, title, content, params, status, remark, creator, create_time, updater, update_time, deleted) VALUES (15, N'3', N'2', 2, N'7', N'4', N'<p>45</p>', N'[]', 1, N'80', N'1', N'2023-01-27 15:50:35', N'1', N'2025-07-26 21:47:49', N'1')
GO
SET IDENTITY_INSERT system_mail_template OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_menu
-- ----------------------------
DROP TABLE IF EXISTS system_menu
GO
CREATE TABLE system_menu (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    name nvarchar(100)  NOT NULL,
    permission nvarchar(200) DEFAULT N'' NOT NULL,
    type smallint  NOT NULL,
    sort int DEFAULT 0 NOT NULL,
    parent_id bigint DEFAULT 0 NOT NULL,
    path nvarchar(400) DEFAULT N'' NULL,
    icon nvarchar(200) DEFAULT N'#' NULL,
    component nvarchar(510) DEFAULT NULL NULL,
    component_name nvarchar(510) DEFAULT NULL NULL,
    status smallint DEFAULT 0 NOT NULL,
    visible bit DEFAULT 1 NOT NULL,
    keep_alive bit DEFAULT 1 NOT NULL,
    always_show bit DEFAULT 1 NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'菜单ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'菜单名称',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'权限标识',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'permission'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'菜单类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'显示顺序',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'sort'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'父菜单ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'parent_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'路由地址',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'path'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'菜单图标',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'icon'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'组件路径',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'component'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'组件名',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'component_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'菜单状态',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否可见',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'visible'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否缓存',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'keep_alive'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否总是显示',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'always_show'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'菜单权限表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_menu'
GO

-- ----------------------------
-- Records of system_menu
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_menu ON
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (1, N'系统管理', N'', 1, 10, 0, N'/system', N'ep:tools', NULL, NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-09-02 18:42:01', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (2, N'基础设施', N'', 1, 20, 0, N'/infra', N'ep:monitor', NULL, NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-09-02 18:42:01', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (4, N'用户管理', N'system:user:list', 2, 1, 1, N'user', N'ep:avatar', N'system/user/index', N'SystemUser', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (5, N'角色管理', N'', 2, 2, 1, N'role', N'ep:user', N'system/role/index', N'SystemRole', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (6, N'菜单管理', N'', 2, 3, 1, N'menu', N'ep:menu', N'system/menu/index', N'SystemMenu', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (7, N'部门管理', N'', 2, 4, 1, N'dept', N'fa:address-card', N'system/dept/index', N'SystemDept', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (8, N'岗位管理', N'', 2, 5, 1, N'post', N'fa:address-book-o', N'system/post/index', N'SystemPost', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (9, N'字典管理', N'', 2, 6, 1, N'dict', N'ep:collection', N'system/dict/index', N'SystemDictType', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (10, N'配置管理', N'', 2, 9, 2, N'config', N'fa:connectdevelop', N'infra/config/index', N'InfraConfig', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-11-22 19:48:50', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (11, N'通知公告', N'', 2, 4, 772, N'notice', N'ep:takeaway-box', N'system/notice/index', N'SystemNotice', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (12, N'审计日志', N'', 1, 9, 1, N'log', N'ep:document-copy', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (13, N'令牌管理', N'', 2, 2, 201, N'token', N'fa:key', N'system/oauth2/token/index', N'SystemTokenClient', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (14, N'定时任务', N'', 2, 8, 2, N'job', N'fa-solid:tasks', N'infra/job/index', N'InfraJob', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-11-22 19:48:50', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (15, N'MySQL 监控', N'', 2, 1, 773, N'druid', N'fa-solid:box', N'infra/druid/index', N'InfraDruid', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (16, N'Java 监控', N'', 2, 3, 773, N'admin-server', N'ep:coffee-cup', N'infra/server/index', N'InfraAdminServer', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (17, N'Redis 监控', N'', 2, 2, 773, N'redis', N'fa:reddit-square', N'infra/redis/index', N'InfraRedis', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (18, N'表单构建', N'infra:build:list', 2, 2, 2, N'build', N'fa:wpforms', N'infra/build/index', N'InfraBuild', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (19, N'代码生成', N'infra:codegen:query', 2, 1, 2, N'codegen', N'ep:document-copy', N'infra/codegen/index', N'InfraCodegen', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (20, N'API 接口', N'infra:swagger:list', 2, 3, 2, N'swagger', N'fa:fighter-jet', N'infra/swagger/index', N'InfraSwagger', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (21, N'操作日志', N'', 2, 1, 12, N'operate-log', N'ep:position', N'system/operatelog/index', N'SystemOperateLog', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (22, N'登录日志', N'', 2, 2, 12, N'login-log', N'ep:promotion', N'system/loginlog/index', N'SystemLoginLog', 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (23, N'用户查询', N'system:user:query', 3, 1, 4, N'', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (24, N'用户新增', N'system:user:create', 3, 2, 4, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (25, N'用户修改', N'system:user:update', 3, 3, 4, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (26, N'用户删除', N'system:user:delete', 3, 4, 4, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (27, N'用户导出', N'system:user:export', 3, 5, 4, N'', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (28, N'用户导入', N'system:user:import', 3, 6, 4, N'', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (29, N'重置密码', N'system:user:update-password', 3, 7, 4, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (30, N'角色查询', N'system:role:query', 3, 1, 5, N'', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (31, N'角色新增', N'system:role:create', 3, 2, 5, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (32, N'角色修改', N'system:role:update', 3, 3, 5, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (33, N'角色删除', N'system:role:delete', 3, 4, 5, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (34, N'角色导出', N'system:role:export', 3, 5, 5, N'', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (35, N'菜单查询', N'system:menu:query', 3, 1, 6, N'', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (36, N'菜单新增', N'system:menu:create', 3, 2, 6, N'', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (37, N'菜单修改', N'system:menu:update', 3, 3, 6, N'', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (38, N'菜单删除', N'system:menu:delete', 3, 4, 6, N'', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (39, N'部门查询', N'system:dept:query', 3, 1, 7, N'', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (40, N'部门新增', N'system:dept:create', 3, 2, 7, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (41, N'部门修改', N'system:dept:update', 3, 3, 7, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (42, N'部门删除', N'system:dept:delete', 3, 4, 7, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (43, N'岗位查询', N'system:post:query', 3, 1, 8, N'', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (44, N'岗位新增', N'system:post:create', 3, 2, 8, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (45, N'岗位修改', N'system:post:update', 3, 3, 8, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (46, N'岗位删除', N'system:post:delete', 3, 4, 8, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (47, N'岗位导出', N'system:post:export', 3, 5, 8, N'', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (48, N'字典查询', N'system:dict:query', 3, 1, 9, N'#', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (49, N'字典新增', N'system:dict:create', 3, 2, 9, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (50, N'字典修改', N'system:dict:update', 3, 3, 9, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (51, N'字典删除', N'system:dict:delete', 3, 4, 9, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (52, N'字典导出', N'system:dict:export', 3, 5, 9, N'#', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (53, N'配置查询', N'infra:config:query', 3, 1, 10, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (54, N'配置新增', N'infra:config:create', 3, 2, 10, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (55, N'配置修改', N'infra:config:update', 3, 3, 10, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (56, N'配置删除', N'infra:config:delete', 3, 4, 10, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (57, N'配置导出', N'infra:config:export', 3, 5, 10, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (58, N'公告查询', N'system:notice:query', 3, 1, 11, N'#', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (59, N'公告新增', N'system:notice:create', 3, 2, 11, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (60, N'公告修改', N'system:notice:update', 3, 3, 11, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (61, N'公告删除', N'system:notice:delete', 3, 4, 11, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (62, N'操作查询', N'system:operate-log:query', 3, 1, 21, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (63, N'日志导出', N'system:operate-log:export', 3, 2, 21, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (64, N'登录查询', N'system:login-log:query', 3, 1, 22, N'#', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (65, N'日志导出', N'system:login-log:export', 3, 3, 22, N'#', N'#', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (66, N'令牌列表', N'system:oauth2-token:page', 3, 1, 13, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (67, N'令牌删除', N'system:oauth2-token:delete', 3, 2, 13, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (68, N'任务新增', N'infra:job:create', 3, 2, 14, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (69, N'任务修改', N'infra:job:update', 3, 3, 14, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (70, N'任务删除', N'infra:job:delete', 3, 4, 14, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (71, N'状态修改', N'infra:job:update', 3, 5, 14, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (72, N'任务导出', N'infra:job:export', 3, 7, 14, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (73, N'生成修改', N'infra:codegen:update', 3, 2, 19, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (74, N'生成删除', N'infra:codegen:delete', 3, 3, 19, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (75, N'导入代码', N'infra:codegen:create', 3, 2, 19, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (76, N'预览代码', N'infra:codegen:preview', 3, 4, 19, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (77, N'生成代码', N'infra:codegen:download', 3, 5, 19, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'admin', N'2021-01-05 17:03:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (78, N'设置角色菜单权限', N'system:permission:assign-role-menu', 3, 6, 5, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-01-06 17:53:44', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (79, N'设置角色数据权限', N'system:permission:assign-role-data-scope', 3, 7, 5, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-01-06 17:56:31', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (80, N'设置用户角色', N'system:permission:assign-user-role', 3, 8, 5, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-01-07 10:23:28', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (81, N'获得 Redis 监控信息', N'infra:redis:get-monitor-info', 3, 1, 17, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-01-26 01:02:31', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (82, N'获得 Redis Key 列表', N'infra:redis:get-key-list', 3, 2, 17, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-01-26 01:02:52', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (83, N'代码生成案例', N'', 1, 1, 2, N'demo', N'ep:aim', N'infra/testDemo/index', NULL, 0, N'1', N'1', N'1', N'', N'2021-02-06 12:42:49', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (84, N'任务触发', N'infra:job:trigger', 3, 8, 14, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-02-07 13:03:10', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (85, N'链路追踪', N'', 2, 4, 773, N'skywalking', N'fa:eye', N'infra/skywalking/index', N'InfraSkyWalking', 0, N'1', N'1', N'1', N'', N'2021-02-08 20:41:31', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (86, N'访问日志', N'', 2, 1, 88, N'api-access-log', N'ep:place', N'infra/apiAccessLog/index', N'InfraApiAccessLog', 0, N'1', N'1', N'1', N'', N'2021-02-26 01:32:59', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (87, N'日志导出', N'infra:api-access-log:export', 3, 2, 86, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-02-26 01:32:59', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (88, N'API 日志', N'', 2, 4, 2, N'log', N'fa:tasks', NULL, NULL, 0, N'1', N'1', N'1', N'', N'2021-02-26 02:18:24', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (89, N'错误日志', N'infra:api-error-log:query', 2, 2, 88, N'api-error-log', N'ep:warning-filled', N'infra/apiErrorLog/index', N'InfraApiErrorLog', 0, N'1', N'1', N'1', N'', N'2021-02-26 07:53:20', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (90, N'日志处理', N'infra:api-error-log:update-status', 3, 2, 89, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-02-26 07:53:20', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (91, N'日志导出', N'infra:api-error-log:export', 3, 3, 89, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-02-26 07:53:20', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (92, N'任务查询', N'infra:job:query', 3, 1, 14, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'1', N'2021-03-10 01:26:19', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (93, N'日志查询', N'infra:api-access-log:query', 3, 1, 86, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'1', N'2021-03-10 01:28:04', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (94, N'日志查询', N'infra:api-error-log:query', 3, 1, 89, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'1', N'2021-03-10 01:29:09', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (95, N'文件列表', N'', 2, 5, 193, N'file', N'ep:upload-filled', N'infra/file/index', N'InfraFile', 0, N'1', N'1', N'1', N'', N'2021-03-12 20:16:20', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (96, N'文件查询', N'infra:file:query', 3, 1, 95, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-03-12 20:16:20', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (97, N'文件删除', N'infra:file:delete', 3, 4, 95, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-03-12 20:16:20', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (98, N'短信管理', N'', 1, 1, 772, N'sms', N'ep:message', NULL, NULL, 0, N'1', N'1', N'1', N'1', N'2021-04-05 01:10:16', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (99, N'短信渠道', N'', 2, 0, 98, N'sms-channel', N'fa:stack-exchange', N'system/sms/channel/index', N'SystemSmsChannel', 0, N'1', N'1', N'1', N'', N'2021-04-01 11:07:15', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (100, N'短信渠道查询', N'system:sms-channel:query', 3, 1, 99, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-04-01 11:07:15', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (101, N'短信渠道创建', N'system:sms-channel:create', 3, 2, 99, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-04-01 11:07:15', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (102, N'短信渠道更新', N'system:sms-channel:update', 3, 3, 99, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-04-01 11:07:15', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (103, N'短信渠道删除', N'system:sms-channel:delete', 3, 4, 99, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-04-01 11:07:15', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (104, N'短信模板', N'', 2, 1, 98, N'sms-template', N'ep:connection', N'system/sms/template/index', N'SystemSmsTemplate', 0, N'1', N'1', N'1', N'', N'2021-04-01 17:35:17', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (105, N'短信模板查询', N'system:sms-template:query', 3, 1, 104, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-04-01 17:35:17', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (106, N'短信模板创建', N'system:sms-template:create', 3, 2, 104, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-04-01 17:35:17', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (107, N'短信模板更新', N'system:sms-template:update', 3, 3, 104, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-04-01 17:35:17', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (108, N'短信模板删除', N'system:sms-template:delete', 3, 4, 104, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-04-01 17:35:17', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (109, N'短信模板导出', N'system:sms-template:export', 3, 5, 104, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-04-01 17:35:17', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (110, N'发送测试短信', N'system:sms-template:send-sms', 3, 6, 104, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'1', N'2021-04-11 00:26:40', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (111, N'短信日志', N'', 2, 2, 98, N'sms-log', N'fa:edit', N'system/sms/log/index', N'SystemSmsLog', 0, N'1', N'1', N'1', N'', N'2021-04-11 08:37:05', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (112, N'短信日志查询', N'system:sms-log:query', 3, 1, 111, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-04-11 08:37:05', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (113, N'短信日志导出', N'system:sms-log:export', 3, 5, 111, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-04-11 08:37:05', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (129, N'租户列表', N'', 2, 0, 181, N'list', N'ep:house', N'system/tenant/index', N'SystemTenant', 0, N'1', N'1', N'1', N'', N'2021-12-14 12:31:43', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (130, N'租户查询', N'system:tenant:query', 3, 1, 129, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-12-14 12:31:44', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (131, N'租户创建', N'system:tenant:create', 3, 2, 129, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-12-14 12:31:44', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (132, N'租户更新', N'system:tenant:update', 3, 3, 129, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-12-14 12:31:44', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (133, N'租户删除', N'system:tenant:delete', 3, 4, 129, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-12-14 12:31:44', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (134, N'租户导出', N'system:tenant:export', 3, 5, 129, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2021-12-14 12:31:44', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (181, N'租户管理', N'', 2, 0, 1, N'tenant', N'fa-solid:house-user', NULL, NULL, 0, N'1', N'1', N'1', N'1', N'2022-02-20 01:41:13', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (182, N'租户套餐', N'', 2, 0, 181, N'package', N'fa:bars', N'system/tenantPackage/index', N'SystemTenantPackage', 0, N'1', N'1', N'1', N'', N'2022-02-19 17:44:06', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (183, N'租户套餐查询', N'system:tenant-package:query', 3, 1, 182, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-02-19 17:44:06', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (184, N'租户套餐创建', N'system:tenant-package:create', 3, 2, 182, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-02-19 17:44:06', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (185, N'租户套餐更新', N'system:tenant-package:update', 3, 3, 182, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-02-19 17:44:06', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (186, N'租户套餐删除', N'system:tenant-package:delete', 3, 4, 182, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-02-19 17:44:06', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (187, N'文件配置', N'', 2, 0, 193, N'file-config', N'fa-solid:file-signature', N'infra/fileConfig/index', N'InfraFileConfig', 0, N'1', N'1', N'1', N'', N'2022-03-15 14:35:28', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (188, N'文件配置查询', N'infra:file-config:query', 3, 1, 187, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-03-15 14:35:28', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (189, N'文件配置创建', N'infra:file-config:create', 3, 2, 187, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-03-15 14:35:28', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (190, N'文件配置更新', N'infra:file-config:update', 3, 3, 187, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-03-15 14:35:28', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (191, N'文件配置删除', N'infra:file-config:delete', 3, 4, 187, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-03-15 14:35:28', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (192, N'文件配置导出', N'infra:file-config:export', 3, 5, 187, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-03-15 14:35:28', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (193, N'文件管理', N'', 2, 7, 2, N'file', N'ep:files', NULL, N'', 0, N'1', N'1', N'1', N'1', N'2022-03-16 23:47:40', N'1', N'2026-11-22 19:48:50', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (195, N'数据源配置', N'', 2, 1, 2, N'data-source-config', N'ep:data-analysis', N'infra/dataSourceConfig/index', N'InfraDataSourceConfig', 0, N'1', N'1', N'1', N'', N'2022-04-27 14:37:32', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (196, N'数据源配置查询', N'infra:data-source-config:query', 3, 1, 195, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-04-27 14:37:32', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (197, N'数据源配置创建', N'infra:data-source-config:create', 3, 2, 195, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-04-27 14:37:32', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (198, N'数据源配置更新', N'infra:data-source-config:update', 3, 3, 195, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-04-27 14:37:32', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (199, N'数据源配置删除', N'infra:data-source-config:delete', 3, 4, 195, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-04-27 14:37:32', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (200, N'数据源配置导出', N'infra:data-source-config:export', 3, 5, 195, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-04-27 14:37:32', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (201, N'OAuth 2.0', N'', 2, 10, 1, N'oauth2', N'fa:dashcube', NULL, NULL, 0, N'1', N'1', N'1', N'1', N'2022-05-09 23:38:17', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (202, N'应用管理', N'', 2, 0, 201, N'oauth2/application', N'fa:hdd-o', N'system/oauth2/client/index', N'SystemOAuth2Client', 0, N'1', N'1', N'1', N'', N'2022-05-10 16:26:33', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (203, N'客户端查询', N'system:oauth2-client:query', 3, 1, 202, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-05-10 16:26:33', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (204, N'客户端创建', N'system:oauth2-client:create', 3, 2, 202, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-05-10 16:26:33', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (205, N'客户端更新', N'system:oauth2-client:update', 3, 3, 202, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-05-10 16:26:33', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (206, N'客户端删除', N'system:oauth2-client:delete', 3, 4, 202, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2022-05-10 16:26:33', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (271, N'地区管理', N'', 2, 14, 1, N'area', N'fa:map-marker', N'system/area/index', N'SystemArea', 0, N'1', N'1', N'1', N'1', N'2022-12-23 17:35:05', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (318, N'邮箱管理', N'', 2, 2, 772, N'mail', N'fa-solid:mail-bulk', NULL, NULL, 0, N'1', N'1', N'1', N'1', N'2023-01-25 17:27:44', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (319, N'邮箱账号', N'', 2, 0, 318, N'mail-account', N'fa:universal-access', N'system/mail/account/index', N'SystemMailAccount', 0, N'1', N'1', N'1', N'', N'2023-01-25 09:33:48', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (320, N'账号查询', N'system:mail-account:query', 3, 1, 319, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-01-25 09:33:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (321, N'账号创建', N'system:mail-account:create', 3, 2, 319, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-01-25 09:33:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (322, N'账号更新', N'system:mail-account:update', 3, 3, 319, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-01-25 09:33:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (323, N'账号删除', N'system:mail-account:delete', 3, 4, 319, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-01-25 09:33:48', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (324, N'邮件模版', N'', 2, 0, 318, N'mail-template', N'fa:tag', N'system/mail/template/index', N'SystemMailTemplate', 0, N'1', N'1', N'1', N'', N'2023-01-25 12:05:31', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (325, N'模版查询', N'system:mail-template:query', 3, 1, 324, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-01-25 12:05:31', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (326, N'模版创建', N'system:mail-template:create', 3, 2, 324, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-01-25 12:05:31', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (327, N'模版更新', N'system:mail-template:update', 3, 3, 324, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-01-25 12:05:31', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (328, N'模版删除', N'system:mail-template:delete', 3, 4, 324, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-01-25 12:05:31', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (329, N'邮件记录', N'', 2, 0, 318, N'mail-log', N'fa:edit', N'system/mail/log/index', N'SystemMailLog', 0, N'1', N'1', N'1', N'', N'2023-01-26 02:16:50', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (330, N'日志查询', N'system:mail-log:query', 3, 1, 329, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-01-26 02:16:50', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (331, N'发送测试邮件', N'system:mail-template:send-mail', 3, 5, 324, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'1', N'2023-01-26 23:29:15', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (332, N'站内信管理', N'', 1, 3, 772, N'notify', N'ep:message-box', NULL, NULL, 0, N'1', N'1', N'1', N'1', N'2023-01-28 10:25:18', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (333, N'模板管理', N'', 2, 0, 332, N'notify-template', N'fa:archive', N'system/notify/template/index', N'SystemNotifyTemplate', 0, N'1', N'1', N'1', N'', N'2023-01-28 02:26:42', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (334, N'站内信模板查询', N'system:notify-template:query', 3, 1, 333, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-01-28 02:26:42', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (335, N'站内信模板创建', N'system:notify-template:create', 3, 2, 333, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-01-28 02:26:42', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (336, N'站内信模板更新', N'system:notify-template:update', 3, 3, 333, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-01-28 02:26:42', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (337, N'站内信模板删除', N'system:notify-template:delete', 3, 4, 333, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-01-28 02:26:42', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (338, N'发送测试站内信', N'system:notify-template:send-notify', 3, 5, 333, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'1', N'2023-01-28 10:54:43', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (339, N'消息记录', N'', 2, 0, 332, N'notify-message', N'fa:edit', N'system/notify/message/index', N'SystemNotifyMessage', 0, N'1', N'1', N'1', N'', N'2023-01-28 04:28:22', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (340, N'站内信消息查询', N'system:notify-message:query', 3, 1, 339, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-01-28 04:28:22', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (529, N'三方登录', N'', 1, 10, 1, N'social', N'fa:rocket', N'', N'', 0, N'1', N'1', N'1', N'1', N'2023-11-04 12:12:01', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (530, N'三方应用', N'', 2, 1, 529, N'client', N'ep:set-up', N'system/social/client/index.vue', N'SocialClient', 0, N'1', N'1', N'1', N'1', N'2023-11-04 12:17:19', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (531, N'三方应用查询', N'system:social-client:query', 3, 1, 530, N'', N'', N'', N'', 0, N'1', N'1', N'1', N'1', N'2023-11-04 12:43:12', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (532, N'三方应用创建', N'system:social-client:create', 3, 2, 530, N'', N'', N'', N'', 0, N'1', N'1', N'1', N'1', N'2023-11-04 12:43:58', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (533, N'三方应用更新', N'system:social-client:update', 3, 3, 530, N'', N'', N'', N'', 0, N'1', N'1', N'1', N'1', N'2023-11-04 12:44:27', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (534, N'三方应用删除', N'system:social-client:delete', 3, 4, 530, N'', N'', N'', N'', 0, N'1', N'1', N'1', N'1', N'2023-11-04 12:44:43', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (535, N'三方用户', N'system:social-user:query', 2, 2, 529, N'user', N'ep:avatar', N'system/social/user/index.vue', N'SocialUser', 0, N'1', N'1', N'1', N'1', N'2023-11-04 14:01:05', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (536, N'主子表（内嵌）', N'', 2, 12, 83, N'demo03-inner', N'fa:power-off', N'infra/demo/demo03/inner/index', N'Demo03StudentInner', 0, N'1', N'1', N'1', N'', N'2023-11-13 04:39:51', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (537, N'单表（增删改查）', N'', 2, 1, 83, N'demo01-contact', N'ep:bicycle', N'infra/demo/demo01/index', N'Demo01Contact', 0, N'1', N'1', N'1', N'', N'2023-11-15 14:42:30', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (538, N'示例联系人查询', N'infra:demo01-contact:query', 3, 1, 537, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-11-15 14:42:30', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (539, N'示例联系人创建', N'infra:demo01-contact:create', 3, 2, 537, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-11-15 14:42:30', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (540, N'示例联系人更新', N'infra:demo01-contact:update', 3, 3, 537, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-11-15 14:42:30', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (541, N'示例联系人删除', N'infra:demo01-contact:delete', 3, 4, 537, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-11-15 14:42:30', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (542, N'示例联系人导出', N'infra:demo01-contact:export', 3, 5, 537, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-11-15 14:42:30', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (543, N'树表（增删改查）', N'', 2, 2, 83, N'demo02-category', N'fa:tree', N'infra/demo/demo02/index', N'Demo02Category', 0, N'1', N'1', N'1', N'', N'2023-11-16 12:18:27', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (544, N'示例分类查询', N'infra:demo02-category:query', 3, 1, 543, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-11-16 12:18:27', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (545, N'示例分类创建', N'infra:demo02-category:create', 3, 2, 543, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-11-16 12:18:27', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (546, N'示例分类更新', N'infra:demo02-category:update', 3, 3, 543, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-11-16 12:18:27', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (547, N'示例分类删除', N'infra:demo02-category:delete', 3, 4, 543, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-11-16 12:18:27', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (548, N'示例分类导出', N'infra:demo02-category:export', 3, 5, 543, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-11-16 12:18:27', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (549, N'主子表（标准）', N'', 2, 10, 83, N'demo03-normal', N'fa:battery-3', N'infra/demo/demo03/normal/index', N'Demo03StudentNormal', 0, N'1', N'1', N'1', N'', N'2023-11-16 12:53:37', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (550, N'学生查询', N'infra:demo03-student:query', 3, 1, 549, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-11-16 12:53:37', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (551, N'学生创建', N'infra:demo03-student:create', 3, 2, 549, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-11-16 12:53:37', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (552, N'学生更新', N'infra:demo03-student:update', 3, 3, 549, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-11-16 12:53:37', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (553, N'学生删除', N'infra:demo03-student:delete', 3, 4, 549, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-11-16 12:53:37', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (554, N'学生导出', N'infra:demo03-student:export', 3, 5, 549, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'', N'2023-11-16 12:53:37', N'', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (555, N'主子表（ERP）', N'', 2, 11, 83, N'demo03-erp', N'ep:calendar', N'infra/demo/demo03/erp/index', N'Demo03StudentERP', 0, N'1', N'1', N'1', N'', N'2023-11-16 15:50:59', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (565, N'WebSocket 推送', N'', 2, 6, 2, N'websocket', N'ep:connection', N'infra/webSocket/index', N'InfraWebSocket', 0, N'1', N'1', N'1', N'1', N'2023-11-23 19:41:55', N'1', N'2026-11-22 19:48:50', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (772, N'消息中心', N'', 1, 7, 1, N'messages', N'ep:chat-dot-round', N'', N'', 0, N'1', N'1', N'1', N'1', N'2024-04-22 23:54:30', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (773, N'监控中心', N'', 1, 10, 2, N'monitors', N'ep:monitor', N'', N'', 0, N'1', N'1', N'1', N'1', N'2024-04-23 00:04:44', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (920, N'租户切换', N'system:tenant:visit', 3, 999, 129, N'', N'', N'', N'', 0, N'1', N'1', N'1', N'1', N'2025-05-05 15:25:32', N'1', N'2026-08-14 01:49:42', N'0')
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (25447, N'SSE 推送', N'', 2, 5, 2, N'sse', N'ep:promotion', N'infra/sse/index', N'InfraSse', 0, N'1', N'1', N'1', N'1', N'2026-11-22 12:00:00', N'1', N'2026-11-22 19:48:50', N'0')
GO
INSERT INTO system_menu (id, name, permission, type, sort, parent_id, path, icon, component, component_name, status, visible, keep_alive, always_show, creator, create_time, updater, update_time, deleted) VALUES (25448, N'推送演示消息', N'infra:sse:send', 3, 1, 25447, N'', N'', N'', NULL, 0, N'1', N'1', N'1', N'1', N'2026-11-22 12:00:00', N'1', N'2026-11-22 12:00:00', N'0')
GO
SET IDENTITY_INSERT system_menu OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_notice
-- ----------------------------
DROP TABLE IF EXISTS system_notice
GO
CREATE TABLE system_notice (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    title nvarchar(100)  NOT NULL,
    content nvarchar(max)  NOT NULL,
    type smallint  NOT NULL,
    status smallint DEFAULT 0 NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'公告ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notice',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'公告标题',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notice',
    'COLUMN', N'title'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'公告内容',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notice',
    'COLUMN', N'content'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'公告类型（1通知 2公告）',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notice',
    'COLUMN', N'type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'公告状态（0正常 1关闭）',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notice',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notice',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notice',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notice',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notice',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notice',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notice',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'通知公告表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notice'
GO

-- ----------------------------
-- Records of system_notice
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_notice ON
GO
INSERT INTO system_notice (id, title, content, type, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, N'芋道的公众', N'<p>新版本内容133222</p>', 1, 0, N'admin', N'2021-01-05 17:03:48', N'"1"', N'2025-08-31 09:38:22', N'0', 1)
GO
INSERT INTO system_notice (id, title, content, type, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2, N'维护通知：2018-07-01 系统凌晨维护', N'<p><img src="http://test.yudao.iocoder.cn/b7cb3cf49b4b3258bf7309a09dd2f4e5.jpg" alt="" data-href="">11112222<img src="http://test.yudao.iocoder.cn/fe44fc7bdb82ca421184b2eebbaee9e2148d4a1827479a4eb4521e11d2a062ba.png" alt="image" data-href="http://test.yudao.iocoder.cn/fe44fc7bdb82ca421184b2eebbaee9e2148d4a1827479a4eb4521e11d2a062ba.png">3333</p>
<p><img src="http://test.yudao.iocoder.cn/20260503/备份.jpg" alt="" width="258" height="258"><img src="http://test.yudao.iocoder.cn/20260503/萌萌的皮卡丘.png"></p>', 2, 1, N'admin', N'2021-01-05 17:03:48', N'1', N'2026-05-03 23:07:48', N'0', 1)
GO
INSERT INTO system_notice (id, title, content, type, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (4, N'我是测试标题', N'<p>哈哈哈哈123</p>', 1, 0, N'110', N'2022-02-22 01:01:25', N'110', N'2022-02-22 01:01:46', N'0', 121)
GO
SET IDENTITY_INSERT system_notice OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_notify_message
-- ----------------------------
DROP TABLE IF EXISTS system_notify_message
GO
CREATE TABLE system_notify_message (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    user_id bigint  NOT NULL,
    user_type smallint  NOT NULL,
    template_id bigint  NOT NULL,
    template_code nvarchar(128)  NOT NULL,
    template_nickname nvarchar(126)  NOT NULL,
    template_content nvarchar(2048)  NOT NULL,
    template_type int  NOT NULL,
    template_params nvarchar(510)  NOT NULL,
    read_status bit  NOT NULL,
    read_time datetime2 DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_system_notify_message_01 ON system_notify_message (user_id, user_type, read_status)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户id',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'user_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模版编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'template_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模板编码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'template_code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模版发送人名称',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'template_nickname'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模版内容',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'template_content'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模版类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'template_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模版参数',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'template_params'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否已读',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'read_status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'阅读时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'read_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'站内信消息表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_message'
GO

-- ----------------------------
-- Records of system_notify_message
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_notify_message ON
GO
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2, 1, 2, 1, N'test', N'123', N'我是 1，我开始 2 了', 1, N'{"name":"1","what":"2"}', N'1', N'2025-12-15 21:24:36', N'1', N'2023-01-28 11:44:08', N'1', N'2025-12-15 21:24:36', N'0', 1)
GO
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3, 1, 2, 1, N'test', N'123', N'我是 1，我开始 2 了', 1, N'{"name":"1","what":"2"}', N'1', N'2025-12-15 21:24:36', N'1', N'2023-01-28 11:45:04', N'1', N'2025-12-15 21:24:36', N'0', 1)
GO
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (4, 103, 2, 2, N'register', N'系统消息', N'你好，欢迎 哈哈 加入大家庭！', 2, N'{"name":"哈哈"}', N'0', NULL, N'1', N'2023-01-28 21:02:20', N'1', N'2023-01-28 21:02:20', N'0', 1)
GO
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5, 1, 2, 1, N'test', N'123', N'我是 芋艿，我开始 写代码 了', 1, N'{"name":"芋艿","what":"写代码"}', N'1', N'2025-12-08 17:25:28', N'1', N'2023-01-28 22:21:42', N'1', N'2025-12-08 17:25:28', N'0', 1)
GO
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6, 1, 2, 1, N'test', N'123', N'我是 芋艿，我开始 写代码 了', 1, N'{"name":"芋艿","what":"写代码"}', N'1', N'2025-12-08 17:25:30', N'1', N'2023-01-28 22:22:07', N'1', N'2025-12-08 17:25:30', N'0', 1)
GO
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (7, 1, 2, 1, N'test', N'123', N'我是 2，我开始 3 了', 1, N'{"name":"2","what":"3"}', N'1', N'2025-12-08 17:25:22', N'1', N'2023-01-28 23:45:21', N'1', N'2025-12-08 17:25:22', N'0', 1)
GO
INSERT INTO system_notify_message (id, user_id, user_type, template_id, template_code, template_nickname, template_content, template_type, template_params, read_status, read_time, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (8, 1, 2, 2, N'register', N'系统消息', N'你好，欢迎 123 加入大家庭！', 2, N'{"name":"123"}', N'1', N'2025-12-08 16:46:01', N'1', N'2023-01-28 23:50:21', N'1', N'2025-12-08 16:46:01', N'0', 1)
GO
SET IDENTITY_INSERT system_notify_message OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_notify_template
-- ----------------------------
DROP TABLE IF EXISTS system_notify_template
GO
CREATE TABLE system_notify_template (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    name nvarchar(126)  NOT NULL,
    code nvarchar(128)  NOT NULL,
    nickname nvarchar(510)  NOT NULL,
    content nvarchar(2048)  NOT NULL,
    type smallint  NOT NULL,
    params nvarchar(510) DEFAULT NULL NULL,
    status smallint  NOT NULL,
    remark nvarchar(510) DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'主键',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_template',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模板名称',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_template',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模版编码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_template',
    'COLUMN', N'code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'发送人名称',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_template',
    'COLUMN', N'nickname'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模版内容',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_template',
    'COLUMN', N'content'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_template',
    'COLUMN', N'type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'参数数组',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_template',
    'COLUMN', N'params'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'状态',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_template',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'备注',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_template',
    'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_template',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_template',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_template',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_template',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_template',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'站内信模板表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_notify_template'
GO
-- ----------------------------
-- Table structure for system_oauth2_access_token
-- ----------------------------
DROP TABLE IF EXISTS system_oauth2_access_token
GO
CREATE TABLE system_oauth2_access_token (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    user_id bigint  NOT NULL,
    user_type smallint  NOT NULL,
    user_info nvarchar(1024)  NOT NULL,
    access_token nvarchar(510)  NOT NULL,
    refresh_token nvarchar(64)  NOT NULL,
    client_id nvarchar(510)  NOT NULL,
    scopes nvarchar(510) DEFAULT NULL NULL,
    expires_time datetime2  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_system_oauth2_access_token_01 ON system_oauth2_access_token (access_token)
GO
CREATE INDEX idx_system_oauth2_access_token_02 ON system_oauth2_access_token (refresh_token)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token',
    'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token',
    'COLUMN', N'user_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户信息',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token',
    'COLUMN', N'user_info'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'访问令牌',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token',
    'COLUMN', N'access_token'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'刷新令牌',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token',
    'COLUMN', N'refresh_token'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'客户端编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token',
    'COLUMN', N'client_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'授权范围',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token',
    'COLUMN', N'scopes'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'过期时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token',
    'COLUMN', N'expires_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'OAuth2 访问令牌',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_access_token'
GO
-- ----------------------------
-- Table structure for system_oauth2_approve
-- ----------------------------
DROP TABLE IF EXISTS system_oauth2_approve
GO
CREATE TABLE system_oauth2_approve (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    user_id bigint  NOT NULL,
    user_type smallint  NOT NULL,
    client_id nvarchar(510)  NOT NULL,
    scope nvarchar(510) DEFAULT N'' NOT NULL,
    approved bit DEFAULT 0 NOT NULL,
    expires_time datetime2  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_system_oauth2_approve_01 ON system_oauth2_approve (user_id, user_type, client_id)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_approve',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_approve',
    'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_approve',
    'COLUMN', N'user_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'客户端编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_approve',
    'COLUMN', N'client_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'授权范围',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_approve',
    'COLUMN', N'scope'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否接受',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_approve',
    'COLUMN', N'approved'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'过期时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_approve',
    'COLUMN', N'expires_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_approve',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_approve',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_approve',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_approve',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_approve',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_approve',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'OAuth2 批准表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_approve'
GO
-- ----------------------------
-- Table structure for system_oauth2_client
-- ----------------------------
DROP TABLE IF EXISTS system_oauth2_client
GO
CREATE TABLE system_oauth2_client (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    client_id nvarchar(510)  NOT NULL,
    secret nvarchar(510)  NOT NULL,
    name nvarchar(510)  NOT NULL,
    logo nvarchar(510)  NOT NULL,
    description nvarchar(510) DEFAULT NULL NULL,
    status smallint  NOT NULL,
    access_token_validity_seconds int  NOT NULL,
    refresh_token_validity_seconds int  NOT NULL,
    redirect_uris nvarchar(510)  NOT NULL,
    authorized_grant_types nvarchar(510)  NOT NULL,
    scopes nvarchar(510) DEFAULT NULL NULL,
    auto_approve_scopes nvarchar(510) DEFAULT NULL NULL,
    authorities nvarchar(510) DEFAULT NULL NULL,
    resource_ids nvarchar(510) DEFAULT NULL NULL,
    additional_information nvarchar(max) DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_system_oauth2_client_01 ON system_oauth2_client (client_id)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'客户端编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'client_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'客户端密钥',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'secret'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'应用名',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'应用图标',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'logo'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'应用描述',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'description'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'状态',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'访问令牌的有效期',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'access_token_validity_seconds'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'刷新令牌的有效期',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'refresh_token_validity_seconds'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'可重定向的 URI 地址',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'redirect_uris'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'授权类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'authorized_grant_types'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'授权范围',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'scopes'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'自动通过的授权范围',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'auto_approve_scopes'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'权限',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'authorities'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'资源',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'resource_ids'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'附加信息',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'additional_information'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'OAuth2 客户端表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_client'
GO

-- ----------------------------
-- Records of system_oauth2_client
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_oauth2_client ON
GO
INSERT INTO system_oauth2_client (id, client_id, secret, name, logo, description, status, access_token_validity_seconds, refresh_token_validity_seconds, redirect_uris, authorized_grant_types, scopes, auto_approve_scopes, authorities, resource_ids, additional_information, creator, create_time, updater, update_time, deleted) VALUES (1, N'default', N'__JYW_OAUTH_1_SECRET__', N'芋道源码', N'http://test.yudao.iocoder.cn/20250502/sort2_1746189740718.png', N'我是描述', 0, 1800, 2592000, N'["https://www.iocoder.cn","https://doc.iocoder.cn"]', N'["password","authorization_code","implicit","refresh_token","client_credentials"]', N'["user.read","user.write"]', N'[]', N'["user.read","user.write"]', N'[]', N'{}', N'1', N'2022-05-11 21:47:12', N'1', N'2025-12-07 20:07:09', N'0')
GO
INSERT INTO system_oauth2_client (id, client_id, secret, name, logo, description, status, access_token_validity_seconds, refresh_token_validity_seconds, redirect_uris, authorized_grant_types, scopes, auto_approve_scopes, authorities, resource_ids, additional_information, creator, create_time, updater, update_time, deleted) VALUES (40, N'test', N'__JYW_OAUTH_40_SECRET__', N'biubiu', N'http://test.yudao.iocoder.cn/20251227/javayuanma_1766829882970.jpg', N'啦啦啦啦', 0, 1800, 43200, N'["https://www.iocoder.cn"]', N'["password","authorization_code","implicit"]', N'["user_info","projects"]', N'["user_info"]', N'[]', N'[]', N'{}', N'1', N'2022-05-12 00:28:20', N'1', N'2025-12-27 18:04:44', N'0')
GO
INSERT INTO system_oauth2_client (id, client_id, secret, name, logo, description, status, access_token_validity_seconds, refresh_token_validity_seconds, redirect_uris, authorized_grant_types, scopes, auto_approve_scopes, authorities, resource_ids, additional_information, creator, create_time, updater, update_time, deleted) VALUES (41, N'yudao-sso-demo-by-code', N'__JYW_OAUTH_41_SECRET__', N'基于授权码模式，如何实现 SSO 单点登录？', N'http://test.yudao.iocoder.cn/it/20250502/sign_1746181948685.png', NULL, 0, 1800, 43200, N'["http://127.0.0.1:18080/callback.html"]', N'["authorization_code","refresh_token"]', N'["user.read","user.write"]', N'[]', N'[]', N'[]', NULL, N'1', N'2022-09-29 13:28:31', N'1', N'2026-10-27 20:57:04', N'0')
GO
INSERT INTO system_oauth2_client (id, client_id, secret, name, logo, description, status, access_token_validity_seconds, refresh_token_validity_seconds, redirect_uris, authorized_grant_types, scopes, auto_approve_scopes, authorities, resource_ids, additional_information, creator, create_time, updater, update_time, deleted) VALUES (42, N'yudao-sso-demo-by-password', N'__JYW_OAUTH_42_SECRET__', N'基于密码模式，如何实现 SSO 单点登录？', N'http://test.yudao.iocoder.cn/oauth2/20260615/iShot_2026-05-31_23.18.10.png', NULL, 0, 1800, 43200, N'["http://127.0.0.1:18080"]', N'["password","refresh_token"]', N'["user.read","user.write"]', N'[]', N'[]', N'[]', NULL, N'1', N'2022-10-04 17:40:16', N'1', N'2026-06-15 18:58:30', N'0')
GO
SET IDENTITY_INSERT system_oauth2_client OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_oauth2_code
-- ----------------------------
DROP TABLE IF EXISTS system_oauth2_code
GO
CREATE TABLE system_oauth2_code (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    user_id bigint  NOT NULL,
    user_type smallint  NOT NULL,
    code nvarchar(64)  NOT NULL,
    client_id nvarchar(510)  NOT NULL,
    scopes nvarchar(510) DEFAULT N'' NULL,
    expires_time datetime2  NOT NULL,
    redirect_uri nvarchar(510) DEFAULT NULL NULL,
    state nvarchar(510) DEFAULT N'' NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_system_oauth2_code_01 ON system_oauth2_code (code)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code',
    'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code',
    'COLUMN', N'user_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'授权码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code',
    'COLUMN', N'code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'客户端编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code',
    'COLUMN', N'client_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'授权范围',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code',
    'COLUMN', N'scopes'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'过期时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code',
    'COLUMN', N'expires_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'可重定向的 URI 地址',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code',
    'COLUMN', N'redirect_uri'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'状态',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code',
    'COLUMN', N'state'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'OAuth2 授权码表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_code'
GO
-- ----------------------------
-- Table structure for system_oauth2_refresh_token
-- ----------------------------
DROP TABLE IF EXISTS system_oauth2_refresh_token
GO
CREATE TABLE system_oauth2_refresh_token (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    user_id bigint  NOT NULL,
    refresh_token nvarchar(64)  NOT NULL,
    user_type smallint  NOT NULL,
    client_id nvarchar(510)  NOT NULL,
    scopes nvarchar(510) DEFAULT NULL NULL,
    expires_time datetime2  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_system_oauth2_refresh_token_01 ON system_oauth2_refresh_token (refresh_token)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_refresh_token',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_refresh_token',
    'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'刷新令牌',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_refresh_token',
    'COLUMN', N'refresh_token'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_refresh_token',
    'COLUMN', N'user_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'客户端编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_refresh_token',
    'COLUMN', N'client_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'授权范围',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_refresh_token',
    'COLUMN', N'scopes'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'过期时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_refresh_token',
    'COLUMN', N'expires_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_refresh_token',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_refresh_token',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_refresh_token',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_refresh_token',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_refresh_token',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_refresh_token',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'OAuth2 刷新令牌',
    'SCHEMA', N'dbo',
    'TABLE', N'system_oauth2_refresh_token'
GO
-- ----------------------------
-- Table structure for system_operate_log
-- ----------------------------
DROP TABLE IF EXISTS system_operate_log
GO
CREATE TABLE system_operate_log (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    trace_id nvarchar(128) DEFAULT N'' NOT NULL,
    user_id bigint  NOT NULL,
    user_type smallint DEFAULT 0 NOT NULL,
    type nvarchar(100)  NOT NULL,
    sub_type nvarchar(100)  NOT NULL,
    biz_id bigint  NOT NULL,
    action nvarchar(4000) DEFAULT N'' NOT NULL,
    success bit DEFAULT 1 NOT NULL,
    extra nvarchar(4000) DEFAULT N'' NOT NULL,
    request_method nvarchar(32) DEFAULT N'' NULL,
    request_url nvarchar(510) DEFAULT N'' NULL,
    user_ip nvarchar(100) DEFAULT NULL NULL,
    user_agent nvarchar(1024) DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_system_operate_log_01 ON system_operate_log (user_id)
GO
CREATE INDEX idx_system_operate_log_02 ON system_operate_log (create_time)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'日志主键',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'链路追踪编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'trace_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'user_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'操作模块类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'操作名',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'sub_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'操作数据模块编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'biz_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'操作内容',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'action'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'操作结果',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'success'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'拓展字段',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'extra'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'请求方法名',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'request_method'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'请求地址',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'request_url'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户 IP',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'user_ip'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'浏览器 UA',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'user_agent'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'操作日志记录 V2 版本',
    'SCHEMA', N'dbo',
    'TABLE', N'system_operate_log'
GO
-- ----------------------------
-- Table structure for system_post
-- ----------------------------
DROP TABLE IF EXISTS system_post
GO
CREATE TABLE system_post (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    code nvarchar(128)  NOT NULL,
    name nvarchar(100)  NOT NULL,
    sort int  NOT NULL,
    status smallint  NOT NULL,
    remark nvarchar(1000) DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'岗位ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_post',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'岗位编码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_post',
    'COLUMN', N'code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'岗位名称',
    'SCHEMA', N'dbo',
    'TABLE', N'system_post',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'显示顺序',
    'SCHEMA', N'dbo',
    'TABLE', N'system_post',
    'COLUMN', N'sort'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'状态（0正常 1停用）',
    'SCHEMA', N'dbo',
    'TABLE', N'system_post',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'备注',
    'SCHEMA', N'dbo',
    'TABLE', N'system_post',
    'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_post',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_post',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_post',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_post',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_post',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_post',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'岗位信息表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_post'
GO

-- ----------------------------
-- Records of system_post
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_post ON
GO
INSERT INTO system_post (id, code, name, sort, status, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2, N'se', N'项目经理', 2, 0, N'', N'admin', N'2021-01-05 17:03:48', N'1', N'2025-12-15 22:38:43', N'0', 1)
GO
INSERT INTO system_post (id, code, name, sort, status, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (4, N'user', N'普通员工', 4, 0, N'111222', N'admin', N'2021-01-05 17:03:48', N'1', N'2025-03-24 21:32:40', N'0', 1)
GO
INSERT INTO system_post (id, code, name, sort, status, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5, N'HR', N'人力资源', 5, 0, N'`', N'1', N'2024-03-24 20:45:40', N'1', N'2025-03-29 19:08:10', N'0', 1)
GO
INSERT INTO system_post (id, code, name, sort, status, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (7, N'test', N'测试', 10, 0, NULL, N'1', N'2025-09-02 08:45:57', N'1', N'2025-09-02 08:45:57', N'0', 1)
GO
SET IDENTITY_INSERT system_post OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_role
-- ----------------------------
DROP TABLE IF EXISTS system_role
GO
CREATE TABLE system_role (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    name nvarchar(60)  NOT NULL,
    code nvarchar(200)  NOT NULL,
    sort int  NOT NULL,
    data_scope smallint DEFAULT 1 NOT NULL,
    data_scope_dept_ids nvarchar(1000) DEFAULT N'' NOT NULL,
    status smallint  NOT NULL,
    type smallint  NOT NULL,
    remark nvarchar(1000) DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'角色ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'角色名称',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'角色权限字符串',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role',
    'COLUMN', N'code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'显示顺序',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role',
    'COLUMN', N'sort'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'数据范围（1：全部数据权限 2：自定数据权限 3：本部门数据权限 4：本部门及以下数据权限）',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role',
    'COLUMN', N'data_scope'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'数据范围(指定部门数组)',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role',
    'COLUMN', N'data_scope_dept_ids'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'角色状态（0正常 1停用）',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'角色类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role',
    'COLUMN', N'type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'备注',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role',
    'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'角色信息表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role'
GO

-- ----------------------------
-- Records of system_role
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_role ON
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, N'超级管理员', N'super_admin', 1, 1, N'', 0, 1, N'超级管理员', N'admin', N'2021-01-05 17:03:48', N'', N'2022-02-22 05:08:21', N'0', 1)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2, N'普通角色', N'common', 2, 2, N'', 0, 1, N'普通角色', N'admin', N'2021-01-05 17:03:48', N'', N'2022-02-22 05:08:20', N'0', 1)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3, N'CRM 管理员', N'crm_admin', 2, 1, N'', 0, 1, N'CRM 专属角色', N'1', N'2024-02-24 10:51:13', N'1', N'2024-02-24 02:51:32', N'0', 1)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (109, N'租户管理员', N'tenant_admin', 0, 1, N'', 0, 1, N'系统自动生成', N'1', N'2022-02-22 00:56:14', N'1', N'2022-02-22 00:56:14', N'0', 121)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (111, N'租户管理员', N'tenant_admin', 0, 1, N'', 0, 1, N'系统自动生成', N'1', N'2022-03-07 21:37:58', N'1', N'2022-03-07 21:37:58', N'0', 122)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (155, N'测试数据权限12', N'test-dp', 4, 2, N'[112,100,102,103,104,105,107,108]', 0, 2, N'1111', N'1', N'2025-03-31 14:58:06', N'1', N'2026-06-26 10:42:44', N'0', 1)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (162, N'HRM团队负责人', N'hrm_team_leader', 50, 2, N'', 0, 2, N'本地团队工作台演示角色', N'admin', N'2026-08-01 03:52:53', N'admin', N'2026-08-01 03:52:53', N'0', 1)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (172, N'领用验证角色', N'eam_http_24243d7e8c4e41fb812d5ccc501c5b73', 1, 1, N'', 0, 2, NULL, N'', N'2026-10-08 02:21:33', N'', N'2026-10-08 02:21:33', N'0', 165)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (176, N'channel101791808948462-ro', N'channel101791808948462ro', 1, 1, N'', 0, 2, NULL, N'1', N'2026-10-12 20:44:01', N'1', N'2026-10-12 20:44:01', N'0', 1)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (190, N'固定资产【管理】', N'eam_admin_role', 10, 1, N'', 0, 2, N'对标 app_init.sys_role.eam_admin_role（eamadmin 账号）', N'', N'2026-10-17 13:04:40', N'', N'2026-10-17 13:04:40', N'0', 1)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (191, N'固定资产【普通】', N'eam_employee_role', 11, 1, N'', 0, 2, N'对标 app_init.sys_role.eam_employee_role（固定资产普通人员）', N'', N'2026-10-17 13:04:40', N'', N'2026-10-17 13:04:40', N'0', 1)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (196, N'Jack表单153612仅审核', N'jack_form_audit_153612', 0, 1, N'', 0, 2, NULL, N'1', N'2026-10-21 17:25:18', N'1', N'2026-10-21 17:25:18', N'0', 1)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (212, N'CMS只读验收20261030', N'cms_ui_viewer_20261030', 99, 1, N'', 0, 2, N'Owned acceptance fixture; no existing roles changed', N'1', N'2026-10-30 07:42:45', N'1', N'2026-10-30 07:42:45', N'0', 1)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (213, N'设计条件写入验收20261030', N'cms_remaining_writer_20261030', 99, 1, N'', 0, 2, N'Owned acceptance only; no global permission', N'1', N'2026-10-30 15:56:28', N'1', N'2026-10-30 15:56:28', N'0', 1)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (214, N'租户管理员', N'tenant_admin', 0, 1, N'', 0, 1, N'系统自动生成', N'1', N'2026-11-09 01:23:04', N'1', N'2026-11-09 01:23:04', N'0', 166)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (226, N'租户管理员', N'tenant_admin', 0, 1, N'', 0, 1, N'系统自动生成', N'1', N'2026-11-14 16:05:03', N'1', N'2026-11-14 16:05:03', N'0', 167)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (229, N'租户管理员', N'tenant_admin', 0, 1, N'', 0, 1, N'系统自动生成', N'1', N'2026-11-14 16:05:45', N'1', N'2026-11-14 16:05:45', N'0', 168)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (232, N'租户管理员', N'tenant_admin', 0, 1, N'', 0, 1, N'系统自动生成', N'1', N'2026-11-14 17:52:38', N'1', N'2026-11-14 17:52:38', N'0', 169)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (235, N'租户管理员', N'tenant_admin', 0, 1, N'', 0, 1, N'系统自动生成', N'1', N'2026-11-14 17:52:38', N'1', N'2026-11-14 17:52:38', N'0', 170)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (238, N'租户管理员', N'tenant_admin', 0, 1, N'', 0, 1, N'系统自动生成', N'1', N'2026-11-18 08:48:20', N'1', N'2026-11-18 08:48:20', N'0', 171)
GO
INSERT INTO system_role (id, name, code, sort, data_scope, data_scope_dept_ids, status, type, remark, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (240, N'租户管理员', N'tenant_admin', 0, 1, N'', 0, 1, N'系统自动生成', N'1', N'2026-11-18 17:16:38', N'1', N'2026-11-18 17:16:38', N'0', 172)
GO
SET IDENTITY_INSERT system_role OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_role_menu
-- ----------------------------
DROP TABLE IF EXISTS system_role_menu
GO
CREATE TABLE system_role_menu (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    role_id bigint  NOT NULL,
    menu_id bigint  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_system_role_menu_01 ON system_role_menu (role_id)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'自增编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role_menu',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'角色ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role_menu',
    'COLUMN', N'role_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'菜单ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role_menu',
    'COLUMN', N'menu_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role_menu',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role_menu',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role_menu',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role_menu',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role_menu',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role_menu',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'角色和菜单关联表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_role_menu'
GO

-- ----------------------------
-- Records of system_role_menu
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_role_menu ON
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (263, 109, 1, N'1', N'2022-02-22 00:56:14', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (434, 2, 1, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (454, 2, 98, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (455, 2, 99, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (460, 2, 104, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (467, 2, 111, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (477, 2, 4, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (478, 2, 5, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (479, 2, 6, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (481, 2, 7, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (483, 2, 8, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (485, 2, 9, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (488, 2, 11, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (490, 2, 12, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (492, 2, 13, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (498, 2, 129, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (523, 2, 181, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (524, 2, 182, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (541, 2, 21, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (543, 2, 22, N'1', N'2022-02-22 13:09:12', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (675, 2, 2, N'1', N'2022-02-22 13:16:57', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (689, 2, 85, N'1', N'2022-02-22 13:16:57', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (690, 2, 86, N'1', N'2022-02-22 13:16:57', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (692, 2, 88, N'1', N'2022-02-22 13:16:57', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (693, 2, 89, N'1', N'2022-02-22 13:16:57', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (699, 2, 95, N'1', N'2022-02-22 13:16:57', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (703, 2, 10, N'1', N'2022-02-22 13:16:57', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (704, 2, 14, N'1', N'2022-02-22 13:16:57', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (705, 2, 15, N'1', N'2022-02-22 13:16:57', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (706, 2, 16, N'1', N'2022-02-22 13:16:57', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (707, 2, 17, N'1', N'2022-02-22 13:16:57', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1296, 110, 1, N'110', N'2022-02-23 00:23:55', N'110', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1729, 109, 4, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1730, 109, 5, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1731, 109, 78, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1732, 109, 79, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1733, 109, 23, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1734, 109, 80, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1735, 109, 24, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1736, 109, 25, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1737, 109, 26, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1738, 109, 27, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1739, 109, 28, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1740, 109, 29, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1741, 109, 30, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1742, 109, 31, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1743, 109, 32, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1744, 109, 33, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1745, 109, 34, N'1', N'2022-09-21 22:08:51', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1763, 109, 4, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1764, 109, 5, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1765, 109, 78, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1766, 109, 79, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1767, 109, 23, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1768, 109, 80, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1769, 109, 24, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1770, 109, 25, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1771, 109, 26, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1772, 109, 27, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1773, 109, 28, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1774, 109, 29, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1775, 109, 30, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1776, 109, 31, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1777, 109, 32, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1778, 109, 33, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1779, 109, 34, N'1', N'2022-09-21 22:08:53', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1797, 109, 4, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1798, 109, 5, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1799, 109, 78, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1800, 109, 79, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1801, 109, 23, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1802, 109, 80, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1803, 109, 24, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1804, 109, 25, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1805, 109, 26, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1806, 109, 27, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1807, 109, 28, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1808, 109, 29, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1809, 109, 30, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1810, 109, 31, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1811, 109, 32, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1812, 109, 33, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1813, 109, 34, N'1', N'2022-09-21 22:08:55', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1831, 109, 7, N'1', N'2022-09-21 22:43:23', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1832, 109, 39, N'1', N'2022-09-21 22:43:23', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1833, 109, 40, N'1', N'2022-09-21 22:43:23', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1834, 109, 41, N'1', N'2022-09-21 22:43:23', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1835, 109, 42, N'1', N'2022-09-21 22:43:23', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1841, 109, 58, N'1', N'2022-09-21 22:48:13', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1842, 109, 59, N'1', N'2022-09-21 22:48:13', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1843, 109, 60, N'1', N'2022-09-21 22:48:13', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1844, 109, 61, N'1', N'2022-09-21 22:48:13', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1845, 109, 11, N'1', N'2022-09-21 22:48:13', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1991, 2, 46, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1992, 2, 47, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1993, 2, 48, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1994, 2, 49, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1995, 2, 50, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1996, 2, 51, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1997, 2, 52, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1998, 2, 53, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1999, 2, 54, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2000, 2, 55, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2001, 2, 56, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2002, 2, 57, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2003, 2, 58, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2004, 2, 59, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2005, 2, 60, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2006, 2, 61, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2007, 2, 62, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2008, 2, 63, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2009, 2, 64, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2010, 2, 65, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2011, 2, 66, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2012, 2, 67, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2013, 2, 68, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2014, 2, 69, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2015, 2, 70, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2016, 2, 71, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2017, 2, 72, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2018, 2, 73, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2019, 2, 74, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2020, 2, 75, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2021, 2, 271, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2022, 2, 76, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2023, 2, 77, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2024, 2, 78, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2025, 2, 79, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2026, 2, 80, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2027, 2, 81, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2028, 2, 82, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2029, 2, 83, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2034, 2, 84, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2036, 2, 87, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2037, 2, 90, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2038, 2, 91, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2039, 2, 92, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2040, 2, 93, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2041, 2, 94, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2042, 2, 96, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2043, 2, 97, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2044, 2, 100, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2045, 2, 101, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2046, 2, 102, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2047, 2, 103, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2048, 2, 105, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2049, 2, 106, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2050, 2, 107, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2051, 2, 108, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2052, 2, 109, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2053, 2, 110, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2054, 2, 112, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2055, 2, 113, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2072, 2, 18, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2073, 2, 130, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2074, 2, 19, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2075, 2, 131, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2076, 2, 20, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2077, 2, 132, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2078, 2, 133, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2079, 2, 134, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2099, 2, 183, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2100, 2, 184, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2101, 2, 185, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2102, 2, 186, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2103, 2, 187, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2104, 2, 188, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2105, 2, 189, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2106, 2, 190, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2107, 2, 191, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2108, 2, 192, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2109, 2, 193, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2117, 2, 195, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2118, 2, 196, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2119, 2, 197, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2120, 2, 198, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2121, 2, 199, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2122, 2, 200, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2123, 2, 201, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2124, 2, 202, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2125, 2, 203, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2126, 2, 204, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2127, 2, 205, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2128, 2, 206, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2129, 2, 23, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2130, 2, 24, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2131, 2, 25, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2132, 2, 26, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2133, 2, 27, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2134, 2, 28, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2135, 2, 29, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2136, 2, 30, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2137, 2, 31, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2138, 2, 32, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2139, 2, 33, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2140, 2, 34, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2141, 2, 35, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2143, 2, 37, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2145, 2, 39, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2146, 2, 40, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2147, 2, 41, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2148, 2, 42, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2149, 2, 43, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2150, 2, 44, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2151, 2, 45, N'1', N'2023-01-25 08:42:52', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2929, 109, 181, N'1', N'2023-12-02 23:19:40', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2930, 109, 182, N'1', N'2023-12-02 23:19:40', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2931, 109, 183, N'1', N'2023-12-02 23:19:40', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2932, 109, 184, N'1', N'2023-12-02 23:19:40', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2933, 109, 185, N'1', N'2023-12-02 23:19:40', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2934, 109, 186, N'1', N'2023-12-02 23:19:40', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2935, 109, 129, N'1', N'2023-12-02 23:19:40', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2936, 109, 130, N'1', N'2023-12-02 23:19:40', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2937, 109, 131, N'1', N'2023-12-02 23:19:40', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2938, 109, 132, N'1', N'2023-12-02 23:19:40', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2939, 109, 133, N'1', N'2023-12-02 23:19:40', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2940, 109, 134, N'1', N'2023-12-02 23:19:40', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2993, 109, 2, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2994, 109, 53, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2995, 109, 54, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2996, 109, 55, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2997, 109, 56, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2998, 109, 57, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2999, 109, 68, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3000, 109, 69, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3001, 109, 70, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3002, 109, 71, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3003, 109, 72, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3004, 109, 73, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3005, 109, 74, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3006, 109, 75, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3007, 109, 76, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3008, 109, 77, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3009, 109, 81, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3010, 109, 82, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3011, 109, 83, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3012, 109, 84, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3014, 109, 85, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3015, 109, 86, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3016, 109, 87, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3017, 109, 88, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3018, 109, 89, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3019, 109, 90, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3020, 109, 91, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3021, 109, 92, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3022, 109, 93, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3023, 109, 94, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3024, 109, 95, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3025, 109, 96, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3026, 109, 97, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3027, 109, 10, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3028, 109, 14, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3029, 109, 15, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3030, 109, 16, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3031, 109, 17, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3032, 109, 18, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3033, 109, 19, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3034, 109, 20, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3035, 109, 536, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3036, 109, 537, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3037, 109, 538, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3038, 109, 539, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3039, 109, 540, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3040, 109, 541, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3041, 109, 542, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3042, 109, 543, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3043, 109, 544, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3044, 109, 545, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3045, 109, 546, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3046, 109, 547, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3047, 109, 548, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3048, 109, 549, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3049, 109, 550, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3050, 109, 551, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3051, 109, 552, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3052, 109, 553, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3053, 109, 554, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3054, 109, 555, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3055, 109, 187, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3056, 109, 188, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3057, 109, 189, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3058, 109, 190, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3059, 109, 191, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3060, 109, 192, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3061, 109, 193, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3062, 109, 565, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3063, 109, 195, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3064, 109, 196, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3065, 109, 197, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3066, 109, 198, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3067, 109, 199, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3068, 109, 200, N'1', N'2023-12-02 23:41:02', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3221, 109, 6, N'1', N'2023-12-30 11:42:36', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3222, 109, 35, N'1', N'2023-12-30 11:42:36', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3223, 109, 36, N'1', N'2023-12-30 11:42:36', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3224, 109, 37, N'1', N'2023-12-30 11:42:36', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3225, 109, 38, N'1', N'2023-12-30 11:42:36', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5779, 2, 772, N'1', N'2024-07-07 20:39:38', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5780, 2, 773, N'1', N'2024-07-07 20:39:38', N'1', N'2026-08-14 01:49:42', N'0', 1)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5789, 109, 772, N'1', N'2024-07-13 22:37:24', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5790, 109, 773, N'1', N'2024-07-13 22:37:24', N'1', N'2026-08-14 01:49:42', N'0', 121)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6381, 111, 1, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6382, 111, 2, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6384, 111, 53, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6385, 111, 54, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6386, 111, 55, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6387, 111, 56, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6388, 111, 57, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6389, 111, 58, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6390, 111, 59, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6391, 111, 60, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6392, 111, 61, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6393, 111, 68, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6394, 111, 69, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6395, 111, 70, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6396, 111, 71, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6397, 111, 72, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6398, 111, 73, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6399, 111, 74, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6400, 111, 75, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6401, 111, 76, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6402, 111, 77, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6403, 111, 78, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6404, 111, 79, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6405, 111, 80, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6406, 111, 81, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6407, 111, 82, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6408, 111, 83, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6409, 111, 84, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6410, 111, 85, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6411, 111, 86, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6412, 111, 87, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6413, 111, 88, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6414, 111, 89, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6415, 111, 90, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6416, 111, 91, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6417, 111, 92, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6418, 111, 93, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6419, 111, 94, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6420, 111, 95, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6421, 111, 96, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6422, 111, 97, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6427, 111, 4, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6428, 111, 5, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6429, 111, 6, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6431, 111, 7, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6435, 111, 10, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6437, 111, 11, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6440, 111, 14, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6442, 111, 15, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6444, 111, 16, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6446, 111, 17, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6449, 111, 18, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6450, 111, 129, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6451, 111, 130, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6452, 111, 19, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6453, 111, 131, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6454, 111, 20, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6455, 111, 132, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6456, 111, 133, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6457, 111, 134, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6504, 111, 772, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6505, 111, 773, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6527, 111, 181, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6528, 111, 182, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6529, 111, 183, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6530, 111, 184, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6531, 111, 185, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6532, 111, 186, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6533, 111, 187, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6534, 111, 188, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6536, 111, 189, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6537, 111, 190, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6538, 111, 191, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6539, 111, 192, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6540, 111, 193, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6544, 111, 195, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6545, 111, 196, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6546, 111, 197, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6548, 111, 198, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6550, 111, 199, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6552, 111, 200, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6586, 111, 536, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6587, 111, 537, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6588, 111, 538, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6589, 111, 539, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6590, 111, 540, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6591, 111, 541, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6592, 111, 542, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6593, 111, 543, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6594, 111, 544, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6595, 111, 545, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6596, 111, 546, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6597, 111, 547, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6598, 111, 548, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6599, 111, 549, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6600, 111, 550, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6601, 111, 551, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6602, 111, 552, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6603, 111, 553, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6604, 111, 554, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6605, 111, 555, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6606, 111, 565, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6607, 111, 23, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6608, 111, 24, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6609, 111, 25, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6610, 111, 26, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6611, 111, 27, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6612, 111, 28, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6613, 111, 29, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6614, 111, 30, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6615, 111, 31, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6616, 111, 32, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6617, 111, 33, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6618, 111, 34, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6619, 111, 35, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6621, 111, 36, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6623, 111, 37, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6625, 111, 38, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6627, 111, 39, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6629, 111, 40, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6631, 111, 41, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
INSERT INTO system_role_menu (id, role_id, menu_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6633, 111, 42, N'1', N'2026-06-01 23:29:35', N'1', N'2026-08-14 01:49:42', N'0', 122)
GO
SET IDENTITY_INSERT system_role_menu OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_sms_channel
-- ----------------------------
DROP TABLE IF EXISTS system_sms_channel
GO
CREATE TABLE system_sms_channel (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    signature nvarchar(24)  NOT NULL,
    code nvarchar(126)  NOT NULL,
    status smallint  NOT NULL,
    remark nvarchar(510) DEFAULT NULL NULL,
    api_key nvarchar(256)  NOT NULL,
    api_secret nvarchar(256) DEFAULT NULL NULL,
    callback_url nvarchar(510) DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_channel',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信签名',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_channel',
    'COLUMN', N'signature'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'渠道编码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_channel',
    'COLUMN', N'code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'开启状态',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_channel',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'备注',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_channel',
    'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信 API 的账号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_channel',
    'COLUMN', N'api_key'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信 API 的秘钥',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_channel',
    'COLUMN', N'api_secret'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信发送回调 URL',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_channel',
    'COLUMN', N'callback_url'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_channel',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_channel',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_channel',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_channel',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_channel',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信渠道',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_channel'
GO

-- ----------------------------
-- Records of system_sms_channel
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_sms_channel ON
GO
INSERT INTO system_sms_channel (id, signature, code, status, remark, api_key, api_secret, callback_url, creator, create_time, updater, update_time, deleted) VALUES (2, N'Ballcat', N'ALIYUN', 1, N'你要改哦，只有我可以用！！！！', N'unconfigured', N'unconfigured', NULL, N'', N'2021-03-31 11:53:10', N'1', N'2024-08-04 08:53:26', N'0')
GO
INSERT INTO system_sms_channel (id, signature, code, status, remark, api_key, api_secret, callback_url, creator, create_time, updater, update_time, deleted) VALUES (4, N'测试渠道', N'DEBUG_DING_TALK', 1, N'123', N'unconfigured', N'unconfigured', NULL, N'1', N'2021-04-13 00:23:14', N'1', N'2022-03-27 20:29:49', N'0')
GO
INSERT INTO system_sms_channel (id, signature, code, status, remark, api_key, api_secret, callback_url, creator, create_time, updater, update_time, deleted) VALUES (7, N'mock腾讯云', N'TENCENT', 1, N'123', N'unconfigured', N'unconfigured', N'', N'1', N'2024-09-30 08:53:45', N'1', N'2025-12-20 11:30:18', N'0')
GO
SET IDENTITY_INSERT system_sms_channel OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_sms_code
-- ----------------------------
DROP TABLE IF EXISTS system_sms_code
GO
CREATE TABLE system_sms_code (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    mobile nvarchar(22)  NOT NULL,
    code nvarchar(12)  NOT NULL,
    create_ip nvarchar(30)  NOT NULL,
    scene smallint  NOT NULL,
    today_index smallint  NOT NULL,
    used smallint  NOT NULL,
    used_time datetime2 DEFAULT NULL NULL,
    used_ip nvarchar(510) DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_system_sms_code_01 ON system_sms_code (mobile)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'手机号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code',
    'COLUMN', N'mobile'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'验证码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code',
    'COLUMN', N'code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建 IP',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code',
    'COLUMN', N'create_ip'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'发送场景',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code',
    'COLUMN', N'scene'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'今日发送的第几条',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code',
    'COLUMN', N'today_index'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否使用',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code',
    'COLUMN', N'used'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'使用时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code',
    'COLUMN', N'used_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'使用 IP',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code',
    'COLUMN', N'used_ip'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'手机验证码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_code'
GO
-- ----------------------------
-- Table structure for system_sms_log
-- ----------------------------
DROP TABLE IF EXISTS system_sms_log
GO
CREATE TABLE system_sms_log (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    channel_id bigint  NOT NULL,
    channel_code nvarchar(126)  NOT NULL,
    template_id bigint  NOT NULL,
    template_code nvarchar(126)  NOT NULL,
    template_type smallint  NOT NULL,
    template_content nvarchar(max)  NOT NULL,
    template_params nvarchar(max)  NOT NULL,
    api_template_id nvarchar(126)  NOT NULL,
    mobile nvarchar(22)  NOT NULL,
    user_id bigint DEFAULT NULL NULL,
    user_type smallint DEFAULT NULL NULL,
    send_status smallint DEFAULT 0 NOT NULL,
    send_time datetime2 DEFAULT NULL NULL,
    api_send_code nvarchar(126) DEFAULT NULL NULL,
    api_send_msg nvarchar(510) DEFAULT NULL NULL,
    api_request_id nvarchar(510) DEFAULT NULL NULL,
    api_serial_no nvarchar(510) DEFAULT NULL NULL,
    receive_status smallint DEFAULT 0 NOT NULL,
    receive_time datetime2 DEFAULT NULL NULL,
    api_receive_code nvarchar(126) DEFAULT NULL NULL,
    api_receive_msg nvarchar(510) DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信渠道编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'channel_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信渠道编码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'channel_code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模板编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'template_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模板编码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'template_code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'template_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信内容',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'template_content'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信参数',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'template_params'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信 API 的模板编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'api_template_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'手机号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'mobile'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'user_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'发送状态',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'send_status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'发送时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'send_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信 API 发送结果的编码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'api_send_code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信 API 发送失败的提示',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'api_send_msg'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信 API 发送返回的唯一请求 ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'api_request_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信 API 发送返回的序号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'api_serial_no'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'接收状态',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'receive_status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'接收时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'receive_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'API 接收结果的编码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'api_receive_code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'API 接收结果的说明',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'api_receive_msg'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信日志',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_log'
GO
-- ----------------------------
-- Table structure for system_sms_template
-- ----------------------------
DROP TABLE IF EXISTS system_sms_template
GO
CREATE TABLE system_sms_template (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    type smallint  NOT NULL,
    status smallint  NOT NULL,
    code nvarchar(126)  NOT NULL,
    name nvarchar(126)  NOT NULL,
    content nvarchar(510)  NOT NULL,
    params nvarchar(510)  NOT NULL,
    remark nvarchar(510) DEFAULT NULL NULL,
    api_template_id nvarchar(126)  NOT NULL,
    channel_id bigint  NOT NULL,
    channel_code nvarchar(126)  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模板类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'开启状态',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模板编码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模板名称',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'模板内容',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'content'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'参数数组',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'params'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'备注',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信 API 的模板编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'api_template_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信渠道编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'channel_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信渠道编码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'channel_code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'短信模板',
    'SCHEMA', N'dbo',
    'TABLE', N'system_sms_template'
GO

-- ----------------------------
-- Records of system_sms_template
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_sms_template ON
GO
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (2, 1, 0, N'test_01', N'测试验证码短信', N'正在进行登录操作{operation}，您的验证码是{code}', N'["operation","code"]', N'测试备注', N'4383920', 4, N'DEBUG_DING_TALK', N'', N'2021-03-31 10:49:38', N'1', N'2024-08-18 11:57:18', N'0')
GO
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (3, 1, 0, N'test_02', N'公告通知', N'您的验证码{code}，该验证码5分钟内有效，请勿泄漏于他人！', N'["code"]', NULL, N'SMS_207945135', 2, N'ALIYUN', N'', N'2021-03-31 11:56:30', N'1', N'2021-04-10 01:22:02', N'0')
GO
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (6, 3, 0, N'test-01', N'测试模板', N'哈哈哈 {name}', N'["name"]', N'f哈哈哈', N'4383920', 4, N'DEBUG_DING_TALK', N'1', N'2021-04-10 01:07:21', N'1', N'2024-08-18 11:57:07', N'0')
GO
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (7, 3, 0, N'test-04', N'测试下', N'老鸡{name}，牛逼{code}', N'["name","code"]', N'哈哈哈哈', N'suibian', 7, N'DEBUG_DING_TALK', N'1', N'2021-04-13 00:29:53', N'1', N'2024-09-30 00:56:24', N'0')
GO
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (12, 2, 0, N'demo', N'演示模板', N'我就是测试一下下', N'[]', NULL, N'biubiubiu', 4, N'DEBUG_DING_TALK', N'1', N'2022-04-10 23:22:49', N'1', N'2024-08-18 11:57:04', N'0')
GO
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (18, 1, 0, N'admin-reset-password', N'后台用户 - 忘记密码', N'您的验证码{code}，该验证码 5 分钟内有效，请勿泄漏于他人！', N'["code"]', N'', N'null', 4, N'DEBUG_DING_TALK', N'1', N'2025-03-16 14:19:34', N'1', N'2025-03-16 14:19:45', N'0')
GO
INSERT INTO system_sms_template (id, type, status, code, name, content, params, remark, api_template_id, channel_id, channel_code, creator, create_time, updater, update_time, deleted) VALUES (19, 1, 0, N'admin-sms-login', N'后台用户短信登录', N'您的验证码是{code}', N'["code"]', N'', N'4372216', 4, N'DEBUG_DING_TALK', N'1', N'2025-04-08 09:36:03', N'1', N'2025-04-08 09:36:17', N'0')
GO
SET IDENTITY_INSERT system_sms_template OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_social_client
-- ----------------------------
DROP TABLE IF EXISTS system_social_client
GO
CREATE TABLE system_social_client (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    name nvarchar(510)  NOT NULL,
    social_type smallint  NOT NULL,
    user_type smallint  NOT NULL,
    client_id nvarchar(510)  NOT NULL,
    client_secret nvarchar(510)  NOT NULL,
    agent_id nvarchar(510) DEFAULT NULL NULL,
    public_key nvarchar(max) DEFAULT NULL NULL,
    status smallint  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'应用名',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'社交平台的类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client',
    'COLUMN', N'social_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client',
    'COLUMN', N'user_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'客户端编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client',
    'COLUMN', N'client_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'客户端密钥',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client',
    'COLUMN', N'client_secret'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'代理编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client',
    'COLUMN', N'agent_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'publicKey 公钥',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client',
    'COLUMN', N'public_key'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'状态',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'社交客户端表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_client'
GO

-- ----------------------------
-- Records of system_social_client
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_social_client ON
GO
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, N'钉钉', 20, 2, N'unconfigured-1', N'unconfigured', NULL, NULL, 1, N'', N'2023-10-18 11:21:18', N'1', N'2023-12-20 21:28:26', N'1', 1)
GO
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2, N'钉钉（王土豆）', 20, 2, N'unconfigured-2', N'unconfigured', NULL, NULL, 1, N'', N'2023-10-18 11:21:18', N'', N'2023-12-20 21:28:26', N'1', 121)
GO
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3, N'微信公众号', 31, 1, N'unconfigured-3', N'unconfigured', NULL, NULL, 1, N'', N'2023-10-18 16:07:46', N'1', N'2023-12-20 21:28:23', N'1', 1)
GO
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (43, N'微信小程序', 34, 1, N'unconfigured-43', N'unconfigured', NULL, NULL, 1, N'', N'2023-10-19 13:37:41', N'1', N'2023-12-20 21:28:25', N'1', 1)
GO
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (44, N'1', 10, 1, N'unconfigured-44', N'unconfigured', NULL, NULL, 1, N'1', N'2025-04-06 20:36:28', N'1', N'2025-04-06 20:43:12', N'1', 1)
GO
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (45, N'1', 10, 1, N'unconfigured-45', N'unconfigured', NULL, NULL, 1, N'1', N'2025-09-06 20:26:15', N'1', N'2025-09-06 20:27:55', N'1', 1)
GO
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (46, N'1', 10, 1, N'unconfigured-46', N'unconfigured', NULL, NULL, 1, N'1', N'2025-11-29 16:04:23', N'1', N'2025-11-29 16:04:26', N'1', 1)
GO
INSERT INTO system_social_client (id, name, social_type, user_type, client_id, client_secret, agent_id, public_key, status, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (47, N'123', 10, 1, N'unconfigured-47', N'unconfigured', N'unconfigured', NULL, 1, N'1', N'2025-12-21 10:27:02', N'1', N'2025-12-21 10:27:20', N'1', 1)
GO
SET IDENTITY_INSERT system_social_client OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_social_user
-- ----------------------------
DROP TABLE IF EXISTS system_social_user
GO
CREATE TABLE system_social_user (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    type smallint  NOT NULL,
    openid nvarchar(64)  NOT NULL,
    token nvarchar(512) DEFAULT NULL NULL,
    raw_token_info nvarchar(2048)  NOT NULL,
    nickname nvarchar(64)  NOT NULL,
    avatar nvarchar(510) DEFAULT NULL NULL,
    raw_user_info nvarchar(2048)  NOT NULL,
    code nvarchar(512)  NOT NULL,
    state nvarchar(512) DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_system_social_user_01 ON system_social_user (type, openid)
GO
CREATE INDEX idx_system_social_user_02 ON system_social_user (type, code, state)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'主键(自增策略)',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'社交平台的类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'社交 openid',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'openid'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'社交 token',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'token'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'原始 Token 数据，一般是 JSON 格式',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'raw_token_info'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户昵称',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'nickname'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户头像',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'avatar'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'原始用户数据，一般是 JSON 格式',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'raw_user_info'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'最后一次的认证 code',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'code'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'最后一次的认证 state',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'state'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'社交用户表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user'
GO
-- ----------------------------
-- Table structure for system_social_user_bind
-- ----------------------------
DROP TABLE IF EXISTS system_social_user_bind
GO
CREATE TABLE system_social_user_bind (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    user_id bigint  NOT NULL,
    user_type smallint  NOT NULL,
    social_type smallint  NOT NULL,
    social_user_id bigint  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_system_social_user_bind_01 ON system_social_user_bind (user_type, social_user_id)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'主键(自增策略)',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user_bind',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user_bind',
    'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user_bind',
    'COLUMN', N'user_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'社交平台的类型',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user_bind',
    'COLUMN', N'social_type'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'社交用户的编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user_bind',
    'COLUMN', N'social_user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user_bind',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user_bind',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user_bind',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user_bind',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user_bind',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user_bind',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'社交绑定表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_social_user_bind'
GO
-- ----------------------------
-- Table structure for system_tenant
-- ----------------------------
DROP TABLE IF EXISTS system_tenant
GO
CREATE TABLE system_tenant (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    name nvarchar(60)  NOT NULL,
    contact_user_id bigint DEFAULT NULL NULL,
    contact_name nvarchar(60)  NOT NULL,
    contact_mobile nvarchar(1000) DEFAULT NULL NULL,
    status smallint DEFAULT 0 NOT NULL,
    websites nvarchar(2048) DEFAULT N'' NULL,
    package_id bigint  NOT NULL,
    expire_time datetime2  NOT NULL,
    account_count int  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NOT NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户名',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'联系人的用户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant',
    'COLUMN', N'contact_user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'联系人',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant',
    'COLUMN', N'contact_name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'联系手机',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant',
    'COLUMN', N'contact_mobile'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户状态',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'绑定域名数组',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant',
    'COLUMN', N'websites'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户套餐编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant',
    'COLUMN', N'package_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'过期时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant',
    'COLUMN', N'expire_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'账号数量',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant',
    'COLUMN', N'account_count'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant'
GO

-- ----------------------------
-- Records of system_tenant
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_tenant ON
GO
INSERT INTO system_tenant (id, name, contact_user_id, contact_name, contact_mobile, status, websites, package_id, expire_time, account_count, creator, create_time, updater, update_time, deleted) VALUES (1, N'芋道源码', NULL, N'芋艿', N'17321315478', 0, N'www.iocoder.cn,127.0.0.1:3000,example-miniapp', 0, N'2099-02-19 17:14:16', 9999, N'1', N'2021-01-05 17:03:47', N'1', N'2025-08-19 05:18:41', N'0')
GO
INSERT INTO system_tenant (id, name, contact_user_id, contact_name, contact_mobile, status, websites, package_id, expire_time, account_count, creator, create_time, updater, update_time, deleted) VALUES (121, N'小租户', 110, N'小王2', N'15601691300', 0, N'zsxq.iocoder.cn,123321', 111, N'2026-07-10 00:00:00', 30, N'1', N'2022-02-22 00:56:14', N'1', N'2026-07-11 15:17:23', N'0')
GO
INSERT INTO system_tenant (id, name, contact_user_id, contact_name, contact_mobile, status, websites, package_id, expire_time, account_count, creator, create_time, updater, update_time, deleted) VALUES (122, N'测试租户', 113, N'芋道', N'15601691300', 0, N'test.iocoder.cn,222,333', 111, N'2023-04-29 00:00:00', 50, N'1', N'2022-03-07 21:37:58', N'1', N'2026-06-01 23:29:35', N'0')
GO
INSERT INTO system_tenant (id, name, contact_user_id, contact_name, contact_mobile, status, websites, package_id, expire_time, account_count, creator, create_time, updater, update_time, deleted) VALUES (165, N'EAM-HTTP-24243d7e8c4e', NULL, N'EAM 测试', NULL, 0, N'', 0, N'2026-10-09 02:21:33', 2, N'', N'2026-10-08 02:21:33', N'', N'2026-10-08 02:21:33', N'0')
GO
INSERT INTO system_tenant (id, name, contact_user_id, contact_name, contact_mobile, status, websites, package_id, expire_time, account_count, creator, create_time, updater, update_time, deleted) VALUES (166, N'Peter 翻译整包验收 20261109', 283, N'Local QA', NULL, 0, N'', 114, N'2027-12-31 08:00:00', 5, N'1', N'2026-11-09 01:23:04', N'1', N'2026-11-09 01:23:04', N'0')
GO
SET IDENTITY_INSERT system_tenant OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_tenant_package
-- ----------------------------
DROP TABLE IF EXISTS system_tenant_package
GO
CREATE TABLE system_tenant_package (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    name nvarchar(60)  NOT NULL,
    status smallint DEFAULT 0 NOT NULL,
    remark nvarchar(512) DEFAULT N'' NULL,
    menu_ids nvarchar(max)  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NOT NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'套餐编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant_package',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'套餐名',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant_package',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户状态（0正常 1停用）',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant_package',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'备注',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant_package',
    'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'关联的菜单编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant_package',
    'COLUMN', N'menu_ids'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant_package',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant_package',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant_package',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant_package',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant_package',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户套餐表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_tenant_package'
GO

-- ----------------------------
-- Records of system_tenant_package
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_tenant_package ON
GO
INSERT INTO system_tenant_package (id, name, status, remark, menu_ids, creator, create_time, updater, update_time, deleted) VALUES (111, N'普通套餐', 0, N'小功能', N'[1, 2, 53, 54, 55, 56, 57, 58, 59, 60, 61, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 4, 5, 6, 7, 10, 11, 14, 15, 16, 17, 18, 129, 130, 19, 131, 20, 132, 133, 134, 772, 773, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 195, 196, 197, 198, 199, 200, 536, 537, 538, 539, 540, 541, 542, 543, 544, 545, 546, 547, 548, 549, 550, 551, 552, 553, 554, 555, 565, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42]', N'1', N'2022-02-22 00:54:00', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_tenant_package (id, name, status, remark, menu_ids, creator, create_time, updater, update_time, deleted) VALUES (113, N'测试套餐（啥都没有）', 0, N'', N'[]', N'1', N'2026-06-01 23:22:39', N'1', N'2026-08-14 01:49:42', N'0')
GO
INSERT INTO system_tenant_package (id, name, status, remark, menu_ids, creator, create_time, updater, update_time, deleted) VALUES (114, N'Peter 翻译整包验收 20261109', 0, N'Local-only HTTP-stub QA; no paid vendor credentials', N'[]', N'1', N'2026-11-09 01:23:04', N'1', N'2026-11-13 23:59:41', N'0')
GO
SET IDENTITY_INSERT system_tenant_package OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_user_post
-- ----------------------------
DROP TABLE IF EXISTS system_user_post
GO
CREATE TABLE system_user_post (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    user_id bigint DEFAULT 0 NOT NULL,
    post_id bigint DEFAULT 0 NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'id',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_post',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_post',
    'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'岗位ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_post',
    'COLUMN', N'post_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_post',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_post',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_post',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_post',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_post',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_post',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户岗位表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_post'
GO

-- ----------------------------
-- Records of system_user_post
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_user_post ON
GO
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (112, 1, 1, N'admin', N'2022-05-02 07:25:24', N'admin', N'2022-05-02 07:25:24', N'0', 1)
GO
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (113, 100, 1, N'admin', N'2022-05-02 07:25:24', N'admin', N'2022-05-02 07:25:24', N'0', 1)
GO
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (115, 104, 1, N'1', N'2022-05-16 19:36:28', N'1', N'2022-05-16 19:36:28', N'0', 1)
GO
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (116, 117, 2, N'1', N'2022-07-09 17:40:26', N'1', N'2022-07-09 17:40:26', N'0', 1)
GO
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (117, 118, 1, N'1', N'2022-07-09 17:44:44', N'1', N'2022-07-09 17:44:44', N'0', 1)
GO
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (119, 114, 5, N'1', N'2024-03-24 20:45:51', N'1', N'2024-03-24 20:45:51', N'0', 1)
GO
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (123, 115, 1, N'1', N'2024-04-04 09:37:14', N'1', N'2024-04-04 09:37:14', N'0', 1)
GO
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (124, 115, 2, N'1', N'2024-04-04 09:37:14', N'1', N'2024-04-04 09:37:14', N'0', 1)
GO
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (125, 1, 2, N'1', N'2024-07-13 22:31:39', N'1', N'2024-07-13 22:31:39', N'0', 1)
GO
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (128, 139, 2, N'1', N'2025-12-05 21:43:27', N'1', N'2025-12-05 21:43:27', N'0', 1)
GO
INSERT INTO system_user_post (id, user_id, post_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (129, 139, 4, N'1', N'2025-12-05 21:43:27', N'1', N'2025-12-05 21:43:27', N'0', 1)
GO
SET IDENTITY_INSERT system_user_post OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_user_role
-- ----------------------------
DROP TABLE IF EXISTS system_user_role
GO
CREATE TABLE system_user_role (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    user_id bigint  NOT NULL,
    role_id bigint  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_system_user_role_01 ON system_user_role (user_id)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'自增编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_role',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_role',
    'COLUMN', N'user_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'角色ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_role',
    'COLUMN', N'role_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_role',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_role',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_role',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_role',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_role',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_role',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户和角色关联表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_user_role'
GO

-- ----------------------------
-- Records of system_user_role
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_user_role ON
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, 1, 1, N'', N'2022-01-11 13:19:45', N'', N'2022-05-12 12:35:17', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2, 2, 2, N'', N'2022-01-11 13:19:45', N'', N'2022-05-12 12:35:13', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5, 100, 1, N'', N'2022-01-11 13:19:45', N'', N'2022-05-12 12:35:12', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6, 100, 2, N'', N'2022-01-11 13:19:45', N'', N'2022-05-12 12:35:11', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (10, 103, 1, N'1', N'2022-01-11 13:19:45', N'1', N'2022-01-11 13:19:45', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (14, 110, 109, N'1', N'2022-02-22 00:56:14', N'1', N'2022-02-22 00:56:14', N'0', 121)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (15, 111, 110, N'110', N'2022-02-23 13:14:38', N'110', N'2022-02-23 13:14:38', N'0', 121)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (16, 113, 111, N'1', N'2022-03-07 21:37:58', N'1', N'2022-03-07 21:37:58', N'0', 122)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (18, 1, 2, N'1', N'2022-05-12 20:39:29', N'1', N'2022-05-12 20:39:29', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (22, 115, 2, N'1', N'2022-07-21 22:08:30', N'1', N'2022-07-21 22:08:30', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (35, 112, 1, N'1', N'2024-03-15 20:00:24', N'1', N'2024-03-15 20:00:24', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (36, 118, 1, N'1', N'2024-03-17 09:12:08', N'1', N'2024-03-17 09:12:08', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (46, 117, 1, N'1', N'2024-10-02 10:16:11', N'1', N'2024-10-02 10:16:11', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (47, 104, 2, N'1', N'2025-01-04 10:40:33', N'1', N'2025-01-04 10:40:33', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (48, 100, 155, N'1', N'2025-04-04 10:41:14', N'1', N'2025-04-04 10:41:14', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (49, 142, 1, N'1', N'2025-07-23 09:11:42', N'1', N'2025-07-23 09:11:42', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (50, 142, 2, N'1', N'2025-10-07 20:50:37', N'1', N'2025-10-07 20:50:37', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (51, 139, 1, N'1', N'2025-12-05 22:36:57', N'1', N'2025-12-05 22:36:57', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (52, 139, 2, N'1', N'2025-12-05 22:37:00', N'1', N'2025-12-05 22:37:00', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (53, 114, 2, N'1', N'2026-01-04 18:15:40', N'1', N'2026-01-04 18:15:40', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (54, 114, 3, N'1', N'2026-01-04 18:16:19', N'1', N'2026-01-04 18:16:19', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (82, 104, 162, N'admin', N'2026-08-01 03:52:53', N'admin', N'2026-08-01 03:52:53', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (83, 240, 162, N'1', N'2026-08-01 11:56:35', N'1', N'2026-08-01 11:56:35', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (97, 255, 172, N'', N'2026-10-08 02:21:33', N'', N'2026-10-08 02:21:33', N'0', 165)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (101, 260, 176, N'1', N'2026-10-12 20:44:02', N'1', N'2026-10-12 20:44:02', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (106, 265, 196, N'1', N'2026-10-21 17:27:03', N'1', N'2026-10-21 17:27:03', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (123, 281, 212, N'1', N'2026-10-30 07:42:46', N'1', N'2026-10-30 07:42:46', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (124, 282, 213, N'1', N'2026-10-30 15:56:28', N'1', N'2026-10-30 15:56:28', N'0', 1)
GO
INSERT INTO system_user_role (id, user_id, role_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (125, 283, 214, N'1', N'2026-11-09 01:23:04', N'1', N'2026-11-09 01:23:04', N'0', 166)
GO
SET IDENTITY_INSERT system_user_role OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for system_users
-- ----------------------------
DROP TABLE IF EXISTS system_users
GO
CREATE TABLE system_users (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    username nvarchar(60)  NOT NULL,
    password nvarchar(200) DEFAULT N'' NOT NULL,
    nickname nvarchar(60)  NOT NULL,
    remark nvarchar(1000) DEFAULT NULL NULL,
    dept_id bigint DEFAULT NULL NULL,
    post_ids nvarchar(510) DEFAULT NULL NULL,
    email nvarchar(100) DEFAULT N'' NULL,
    mobile nvarchar(22) DEFAULT N'' NULL,
    sex smallint DEFAULT 0 NULL,
    avatar nvarchar(1024) DEFAULT N'' NULL,
    status smallint DEFAULT 0 NOT NULL,
    login_ip nvarchar(100) DEFAULT N'' NULL,
    login_date datetime2 DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

CREATE INDEX idx_system_users_01 ON system_users (username)
GO
CREATE INDEX idx_system_users_02 ON system_users (mobile)
GO
CREATE INDEX idx_system_users_03 ON system_users (email)
GO
CREATE INDEX idx_system_users_04 ON system_users (dept_id)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户账号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'username'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'密码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'password'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户昵称',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'nickname'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'备注',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'remark'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'部门ID',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'dept_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'岗位编号数组',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'post_ids'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户邮箱',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'email'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'手机号码',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'mobile'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户性别',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'sex'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'头像地址',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'avatar'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'帐号状态（0正常 1停用）',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'status'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'最后登录IP',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'login_ip'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'最后登录时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'login_date'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'用户信息表',
    'SCHEMA', N'dbo',
    'TABLE', N'system_users'
GO

-- ----------------------------
-- Records of system_users
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT system_users ON
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, N'admin', N'__JYW_ADMIN_BCRYPT__', N'芋道源码', N'管理员', 103, N'[1,2]', N'13aoteman@126.com', N'18818260272', 1, N'http://test.yudao.iocoder.cn/20260517/blob_1778998103688.png', 0, N'127.0.0.1', N'2026-12-05 06:01:12', N'admin', N'2021-01-05 17:03:47', NULL, N'2026-12-05 06:01:12', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (100, N'yudao', N'!disabled', N'芋道', N'不要吓我', 104, N'[1]', N'yudao@iocoder.cn', N'15601691300', 1, NULL, 0, N'127.0.0.1', N'2026-08-19 17:47:34', N'', N'2021-01-07 09:07:17', NULL, N'2026-08-19 17:47:34', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (103, N'yuanma', N'!disabled', N'源码', NULL, 106, NULL, N'yuanma@iocoder.cn', N'15601701300', 0, NULL, 0, N'0:0:0:0:0:0:0:1', N'2026-04-27 13:19:27', N'', N'2021-01-13 23:50:35', NULL, N'2026-04-27 13:19:27', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (104, N'test', N'!disabled', N'测试号', NULL, 107, N'[1,2]', N'111@qq.com', N'15601691200', 1, NULL, 0, N'127.0.0.1', N'2026-08-01 11:54:49', N'', N'2021-01-21 02:13:53', NULL, N'2026-08-01 11:54:49', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (107, N'admin107', N'!disabled', N'芋艿', NULL, NULL, NULL, N'', N'15601691300', 0, NULL, 0, N'', NULL, N'1', N'2022-02-20 22:59:33', N'1', N'2025-04-21 14:23:08', N'0', 118)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (108, N'admin108', N'!disabled', N'芋艿', NULL, NULL, NULL, N'', N'15601691300', 0, NULL, 0, N'', NULL, N'1', N'2022-02-20 23:00:50', N'1', N'2025-04-21 14:23:08', N'0', 119)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (109, N'admin109', N'!disabled', N'芋艿', NULL, NULL, NULL, N'', N'15601691300', 0, NULL, 0, N'', NULL, N'1', N'2022-02-20 23:11:50', N'1', N'2025-04-21 14:23:08', N'0', 120)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (110, N'admin110', N'!disabled', N'小王', NULL, NULL, NULL, N'', N'15601691300', 0, NULL, 0, N'127.0.0.1', N'2026-07-11 15:16:04', N'1', N'2022-02-22 00:56:14', NULL, N'2026-07-11 15:16:04', N'0', 121)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (111, N'test', N'!disabled', N'测试用户', NULL, NULL, N'[]', N'', N'', 0, NULL, 0, N'0:0:0:0:0:0:0:1', N'2023-12-30 11:42:17', N'110', N'2022-02-23 13:14:33', NULL, N'2025-04-21 14:23:08', N'0', 121)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (112, N'newobject', N'!disabled', N'新对象', NULL, 100, N'[]', N'', N'15601691235', 1, NULL, 0, N'127.0.0.1', N'2026-06-17 09:07:20', N'1', N'2022-02-23 19:08:03', NULL, N'2026-06-17 09:07:20', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (113, N'aoteman', N'!disabled', N'芋道1', NULL, NULL, NULL, N'', N'15601691300', 0, NULL, 0, N'127.0.0.1', N'2022-03-19 18:38:51', N'1', N'2022-03-07 21:37:58', N'1', N'2025-05-05 15:30:53', N'0', 122)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (114, N'hrmgr', N'!disabled', N'hr 小姐姐', NULL, NULL, N'[5]', N'', N'15601691236', 1, NULL, 0, N'0:0:0:0:0:0:0:1', N'2026-01-04 18:16:01', N'1', N'2022-03-19 21:50:58', NULL, N'2026-01-04 18:16:01', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (115, N'aotemane', N'!disabled', N'阿呆', N'11222', 102, N'[1,2]', N'7648@qq.com', N'15601691229', 2, NULL, 0, N'', NULL, N'1', N'2022-04-30 02:55:43', N'1', N'2025-04-21 14:23:08', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (117, N'admin123', N'!disabled', N'测试号02', N'1111', 100, N'[2]', N'', N'15601691234', 1, NULL, 0, N'0:0:0:0:0:0:0:1', N'2024-10-02 10:16:20', N'1', N'2022-07-09 17:40:26', N'1', N'2025-05-14 09:56:04', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (118, N'goudan', N'!disabled', N'狗蛋', NULL, 103, N'[1]', N'', N'15601691239', 1, NULL, 0, N'0:0:0:0:0:0:0:1', N'2025-11-23 15:28:25', N'1', N'2022-07-09 17:44:43', NULL, N'2025-11-23 15:28:25', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (139, N'wwbwwb', N'!disabled', N'小秃头', N'123', 108, N'[2,4]', N'', N'', 1, NULL, 0, N'0:0:0:0:0:0:0:1', N'2024-09-10 21:03:58', NULL, N'2024-09-10 21:03:58', N'1', N'2025-12-15 22:38:15', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (141, N'admin1', N'!disabled', N'新用户', NULL, NULL, NULL, N'', N'', 0, N'', 0, N'127.0.0.1', N'2026-06-17 09:37:18', N'1', N'2025-04-08 13:09:07', NULL, N'2026-06-17 09:37:18', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (142, N'test01', N'!disabled', N'test01', N'', NULL, N'[]', N'', N'19021719925', 1, N'', 0, N'0:0:0:0:0:0:0:1', N'2026-06-17 10:44:58', N'1', N'2025-07-09 21:07:10', NULL, N'2026-06-17 10:44:58', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (143, N'a00001', N'!disabled', N'a00001', NULL, 104, NULL, N'', N'', 0, N'', 0, N'0:0:0:0:0:0:0:1', N'2025-12-01 16:10:13', NULL, N'2025-12-01 16:10:13', N'1', N'2025-12-05 21:34:05', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (144, N'aoteman001', N'!disabled', N'aoteman00112', NULL, 104, NULL, N'', N'', 0, N'', 1, N'0:0:0:0:0:0:0:1', N'2025-12-01 17:05:27', N'1', N'2025-12-01 17:05:27', N'1', N'2026-06-15 18:58:56', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (240, N'hrmteam', N'!disabled', N'HRM团队负责人', N'本地团队工作台演示账号', 103, N'[]', N'', N'', 1, N'', 0, N'0:0:0:0:0:0:0:1', N'2026-08-01 13:28:58', N'1', N'2026-08-01 11:56:19', NULL, N'2026-08-01 13:28:58', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (255, N'eam24243d7e8c4e41fb810', N'!disabled', N'领用办理测试员', NULL, 125, NULL, N'', N'', 0, N'', 0, N'', NULL, N'', N'2026-10-08 02:21:33', N'', N'2026-10-08 02:21:33', N'0', 165)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (256, N'eam24243d7e8c4e41fb811', N'!disabled', N'领用接收测试员', NULL, 125, NULL, N'', N'', 0, N'', 0, N'', NULL, N'', N'2026-10-08 02:21:33', N'', N'2026-10-08 02:21:33', N'0', 165)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (260, N'channel101791808948462ro', N'!disabled', N'栏目只读验收', NULL, 103, N'[]', N'', N'', 1, N'', 0, N'127.0.0.1', N'2026-10-12 23:19:12', N'1', N'2026-10-12 20:44:02', NULL, N'2026-10-12 23:19:12', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (265, N'jackforma153612', N'!disabled', N'表单仅审核验收153612', N'jack-form-todo-20261021-153612', 100, N'[]', N'', N'', 0, N'', 0, N'127.0.0.1', N'2026-10-21 17:27:03', N'1', N'2026-10-21 17:27:03', NULL, N'2026-10-21 17:27:03', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (281, N'cmsui20261030viewer', N'!disabled', N'设计只读验收20261030', NULL, NULL, NULL, N'', N'', 0, N'', 0, N'127.0.0.1', N'2026-10-30 16:24:34', N'1', N'2026-10-30 07:42:45', NULL, N'2026-10-30 16:24:34', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (282, N'cmsremaining20261030', N'!disabled', N'设计条件写入验收20261030', NULL, NULL, NULL, N'', N'', 0, N'', 0, N'127.0.0.1', N'2026-10-30 16:39:57', N'1', N'2026-10-30 15:56:28', NULL, N'2026-10-30 16:39:57', N'0', 1)
GO
INSERT INTO system_users (id, username, password, nickname, remark, dept_id, post_ids, email, mobile, sex, avatar, status, login_ip, login_date, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (283, N'PeterTrn20261109', N'!disabled', N'Local QA', NULL, NULL, NULL, N'', N'', 0, N'', 0, N'', NULL, N'1', N'2026-11-09 01:23:04', N'1', N'2026-11-09 01:23:04', N'0', 166)
GO
SET IDENTITY_INSERT system_users OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for yudao_demo01_contact
-- ----------------------------
DROP TABLE IF EXISTS yudao_demo01_contact
GO
CREATE TABLE yudao_demo01_contact (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    name nvarchar(200) DEFAULT N'' NOT NULL,
    sex smallint  NOT NULL,
    birthday datetime2  NOT NULL,
    description nvarchar(510)  NOT NULL,
    avatar nvarchar(1024) DEFAULT NULL NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo01_contact',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'名字',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo01_contact',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'性别',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo01_contact',
    'COLUMN', N'sex'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'出生年',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo01_contact',
    'COLUMN', N'birthday'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'简介',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo01_contact',
    'COLUMN', N'description'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'头像',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo01_contact',
    'COLUMN', N'avatar'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo01_contact',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo01_contact',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo01_contact',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo01_contact',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo01_contact',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo01_contact',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'示例联系人表',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo01_contact'
GO

-- ----------------------------
-- Records of yudao_demo01_contact
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT yudao_demo01_contact ON
GO
INSERT INTO yudao_demo01_contact (id, name, sex, birthday, description, avatar, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, N'土豆', 2, N'2023-11-07 00:00:00', N'<p>天蚕土豆！呀</p>', N'http://127.0.0.1:48080/admin-api/infra/file/4/get/46f8fa1a37db3f3960d8910ff2fe3962ab3b2db87cf2f8ccb4dc8145b8bdf237.jpeg', N'1', N'2023-11-15 23:34:30', N'1', N'2023-11-15 23:47:39', N'0', 1)
GO
SET IDENTITY_INSERT yudao_demo01_contact OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for yudao_demo02_category
-- ----------------------------
DROP TABLE IF EXISTS yudao_demo02_category
GO
CREATE TABLE yudao_demo02_category (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    name nvarchar(200) DEFAULT N'' NOT NULL,
    parent_id bigint  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo02_category',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'名字',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo02_category',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'父级编号',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo02_category',
    'COLUMN', N'parent_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo02_category',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo02_category',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo02_category',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo02_category',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo02_category',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo02_category',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'示例分类表',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo02_category'
GO

-- ----------------------------
-- Records of yudao_demo02_category
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT yudao_demo02_category ON
GO
INSERT INTO yudao_demo02_category (id, name, parent_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (1, N'土豆', 0, N'1', N'2023-11-15 23:34:30', N'1', N'2023-11-16 20:24:23', N'0', 1)
GO
INSERT INTO yudao_demo02_category (id, name, parent_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2, N'番茄', 0, N'1', N'2023-11-16 20:24:00', N'1', N'2023-11-16 20:24:15', N'0', 1)
GO
INSERT INTO yudao_demo02_category (id, name, parent_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3, N'怪怪', 0, N'1', N'2023-11-16 20:24:32', N'1', N'2023-11-16 20:24:32', N'0', 1)
GO
INSERT INTO yudao_demo02_category (id, name, parent_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (4, N'小番茄', 2, N'1', N'2023-11-16 20:24:39', N'1', N'2023-11-16 20:24:39', N'0', 1)
GO
INSERT INTO yudao_demo02_category (id, name, parent_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5, N'大番茄', 2, N'1', N'2023-11-16 20:24:46', N'1', N'2023-11-16 20:24:46', N'0', 1)
GO
INSERT INTO yudao_demo02_category (id, name, parent_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6, N'11', 3, N'1', N'2023-11-24 19:29:34', N'1', N'2023-11-24 19:29:34', N'0', 1)
GO
INSERT INTO yudao_demo02_category (id, name, parent_id, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (7, N'1', 0, N'1', N'2025-10-01 09:19:20', N'1', N'2025-10-01 09:19:20', N'0', 1)
GO
SET IDENTITY_INSERT yudao_demo02_category OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for yudao_demo03_course
-- ----------------------------
DROP TABLE IF EXISTS yudao_demo03_course
GO
CREATE TABLE yudao_demo03_course (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    student_id bigint  NOT NULL,
    name nvarchar(200) DEFAULT N'' NOT NULL,
    score smallint  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_course',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'学生编号',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_course',
    'COLUMN', N'student_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'名字',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_course',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'分数',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_course',
    'COLUMN', N'score'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_course',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_course',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_course',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_course',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_course',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_course',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'学生课程表',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_course'
GO

-- ----------------------------
-- Records of yudao_demo03_course
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT yudao_demo03_course ON
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2, 2, N'语文', 66, N'1', N'2023-11-16 23:21:49', N'1', N'2024-09-17 10:55:30', N'1', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (3, 2, N'数学', 22, N'1', N'2023-11-16 23:21:49', N'1', N'2024-09-17 10:55:30', N'1', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (6, 5, N'体育', 23, N'1', N'2023-11-16 23:22:46', N'1', N'2023-11-16 15:44:40', N'1', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (7, 5, N'计算机', 11, N'1', N'2023-11-16 23:22:46', N'1', N'2023-11-16 15:44:40', N'1', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (8, 5, N'体育', 23, N'1', N'2023-11-16 23:22:46', N'1', N'2023-11-16 15:47:09', N'1', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (9, 5, N'计算机', 11, N'1', N'2023-11-16 23:22:46', N'1', N'2023-11-16 15:47:09', N'1', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (10, 5, N'体育', 23, N'1', N'2023-11-16 23:22:46', N'1', N'2024-09-17 10:55:28', N'1', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (11, 5, N'计算机', 11, N'1', N'2023-11-16 23:22:46', N'1', N'2024-09-17 10:55:28', N'1', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (12, 2, N'电脑', 33, N'1', N'2023-11-17 00:20:42', N'1', N'2023-11-16 16:20:45', N'1', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (13, 9, N'滑雪', 12, N'1', N'2023-11-17 13:13:20', N'1', N'2024-09-17 10:55:26', N'1', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (14, 9, N'滑雪', 12, N'1', N'2023-11-17 13:13:20', N'1', N'2024-09-17 10:55:49', N'1', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (15, 5, N'体育', 23, N'1', N'2023-11-16 23:22:46', N'1', N'2024-09-17 18:55:29', N'0', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (16, 5, N'计算机', 11, N'1', N'2023-11-16 23:22:46', N'1', N'2024-09-17 18:55:29', N'0', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (17, 2, N'语文', 66, N'1', N'2023-11-16 23:21:49', N'1', N'2024-09-17 18:55:31', N'0', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (18, 2, N'数学', 22, N'1', N'2023-11-16 23:21:49', N'1', N'2024-09-17 18:55:31', N'0', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (19, 9, N'滑雪', 12, N'1', N'2023-11-17 13:13:20', N'1', N'2025-04-19 02:49:03', N'1', 1)
GO
INSERT INTO yudao_demo03_course (id, student_id, name, score, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (20, 9, N'滑雪', 12, N'1', N'2023-11-17 13:13:20', N'1', N'2026-06-27 08:42:44', N'0', 1)
GO
SET IDENTITY_INSERT yudao_demo03_course OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for yudao_demo03_grade
-- ----------------------------
DROP TABLE IF EXISTS yudao_demo03_grade
GO
CREATE TABLE yudao_demo03_grade (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    student_id bigint  NOT NULL,
    name nvarchar(200) DEFAULT N'' NOT NULL,
    teacher nvarchar(510)  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_grade',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'学生编号',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_grade',
    'COLUMN', N'student_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'名字',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_grade',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'班主任',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_grade',
    'COLUMN', N'teacher'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_grade',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_grade',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_grade',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_grade',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_grade',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_grade',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'学生班级表',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_grade'
GO

-- ----------------------------
-- Records of yudao_demo03_grade
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT yudao_demo03_grade ON
GO
INSERT INTO yudao_demo03_grade (id, student_id, name, teacher, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (7, 2, N'三年 2 班', N'周杰伦', N'1', N'2023-11-16 23:21:49', N'1', N'2024-09-17 18:55:31', N'0', 1)
GO
INSERT INTO yudao_demo03_grade (id, student_id, name, teacher, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (8, 5, N'华为', N'遥遥领先', N'1', N'2023-11-16 23:22:46', N'1', N'2024-09-17 18:55:29', N'0', 1)
GO
INSERT INTO yudao_demo03_grade (id, student_id, name, teacher, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (9, 9, N'小图', N'小娃111', N'1', N'2023-11-17 13:10:23', N'1', N'2026-06-27 08:42:44', N'0', 1)
GO
SET IDENTITY_INSERT yudao_demo03_grade OFF
GO
COMMIT
GO
-- @formatter:on
-- ----------------------------
-- Table structure for yudao_demo03_student
-- ----------------------------
DROP TABLE IF EXISTS yudao_demo03_student
GO
CREATE TABLE yudao_demo03_student (
    id bigint NOT NULL PRIMARY KEY IDENTITY,
    name nvarchar(200) DEFAULT N'' NOT NULL,
    sex smallint  NOT NULL,
    birthday datetime2  NOT NULL,
    description nvarchar(510)  NOT NULL,
    creator nvarchar(128) DEFAULT N'' NULL,
    create_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updater nvarchar(128) DEFAULT N'' NULL,
    update_time datetime2 DEFAULT CURRENT_TIMESTAMP NOT NULL,
    deleted bit DEFAULT 0 NOT NULL,
    tenant_id bigint DEFAULT 0 NOT NULL
)
GO

EXEC sp_addextendedproperty
    'MS_Description', N'编号',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_student',
    'COLUMN', N'id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'名字',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_student',
    'COLUMN', N'name'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'性别',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_student',
    'COLUMN', N'sex'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'出生日期',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_student',
    'COLUMN', N'birthday'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'简介',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_student',
    'COLUMN', N'description'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建者',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_student',
    'COLUMN', N'creator'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'创建时间',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_student',
    'COLUMN', N'create_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新者',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_student',
    'COLUMN', N'updater'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'更新时间',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_student',
    'COLUMN', N'update_time'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'是否删除',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_student',
    'COLUMN', N'deleted'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'租户编号',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_student',
    'COLUMN', N'tenant_id'
GO

EXEC sp_addextendedproperty
    'MS_Description', N'学生表',
    'SCHEMA', N'dbo',
    'TABLE', N'yudao_demo03_student'
GO

-- ----------------------------
-- Records of yudao_demo03_student
-- ----------------------------
-- @formatter:off
BEGIN TRANSACTION
GO
SET IDENTITY_INSERT yudao_demo03_student ON
GO
INSERT INTO yudao_demo03_student (id, name, sex, birthday, description, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (2, N'小白', 1, N'2023-11-16 00:00:00', N'<p>厉害</p>', N'1', N'2023-11-16 23:21:49', N'1', N'2024-09-17 18:55:31', N'0', 1)
GO
INSERT INTO yudao_demo03_student (id, name, sex, birthday, description, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (5, N'大黑', 2, N'2023-11-13 00:00:00', N'<p>你在教我做事?</p>', N'1', N'2023-11-16 23:22:46', N'1', N'2024-09-17 18:55:29', N'0', 1)
GO
INSERT INTO yudao_demo03_student (id, name, sex, birthday, description, creator, create_time, updater, update_time, deleted, tenant_id) VALUES (9, N'小花', 1, N'2023-11-07 00:00:00', N'<p>哈哈哈</p>', N'1', N'2023-11-17 00:04:47', N'1', N'2026-06-27 08:42:44', N'0', 1)
GO
SET IDENTITY_INSERT yudao_demo03_student OFF
GO
COMMIT
GO
-- @formatter:on
