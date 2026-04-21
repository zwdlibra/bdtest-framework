# CLAUDE.md

本项目是 Tcl 网络设备自动化测试框架，使用 Tcl 8.5 + Expect 进行设备交互，Itcl 实现面向对象设计。

## 运行测试

```bash
tclsh tests/test_show_version.tcl -protocol telnet -host 10.115.100.102 -port 23 -username admin -password admin
```

## 核心 API

| API | 说明 |
|-----|------|
| `bdtest::network_device::connect <设备类> <配置>` | 创建设备连接 |
| `$device execute_command <命令>` | 执行命令 |
| `$device close` | 断开连接 |
| `bdtest::network_device::close_all` | 关闭所有连接 |

**设备类**: `LinuxSwitch`, `LinuxRouter`, `VxWorksSwitch`

## 代码规范

- 缩进：4 空格
- 变量/过程：snake_case
- 类名：PascalCase
- 常量：UPPER_SNAKE_CASE
- 手写代码默认不加注释；AI 生成代码带注释

## 扩展框架

新增设备类型需重写：`_login`、`_normalize_command`、`_execute_command_impl`

## 重要约束

- 不执行危险命令（rm -rf、sudo 等）

## 依赖

`lib/` 中的外部库通过 `package require` 加载，不在 IDE 中显示：
- Expect 5.43、Itcl 3.4、logger (tcllib)、cmdline (tcllib)
