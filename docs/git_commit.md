# git commit

Git Commit 是开发的日常操作, 一个优秀的 Commit Message 不仅有助于他人 Review, 还可以有效的输出 CHANGELOG, 对项目的管理实际至关重要, 但是实际工作中却常常被大家忽略，希望通过本文，能够帮助大家规范 Git Commit，并且展示相关 Commit 工具库或包，及相关变更日志和版本发布自动化工具

message 样例：

```
`<type>`(`<scope>`): `<subject>`
`<BLANK LINE>`
<body>
<BLANK LINE>
<footer>

```

## 规范说明

- type: commit 的类型，必须在下面的类型中选择
  - feat: 新功能（feature）
  - fix: 修补 bug
  - docs: 文档（documentation）
  - style: 格式（不影响代码运行的变动）
  - refactor: 重构（即不是新增功能，也不是修改 bug 的代码变动）
  - perf: 性能优化
  - test: 增加测试

- chore: 构建过程或辅助工具的变动
- scope: commit 影响的范围，使用小写字母
- subject: commit 的简短描述，使用小写字母开头，不超过 50 个字符
- body: commit 的详细描述，使用小写字母开头，分行描述，行宽不超过 72 个字符
- footer: commit 的 footer，包含 BREAKING CHANGE 和关闭的 issue，例如：
  - BREAKING CHANGE: xxx
  - Closes #xxx

- 规范示例
  - feat: add new feature
  - fix: fix bug
  - docs: update documentation
  - style: format code
  - refactor: refactor code
  - perf: optimize performance
  - test: add tests
  - chore: update build process
