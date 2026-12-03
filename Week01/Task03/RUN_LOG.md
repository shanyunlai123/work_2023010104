# 运行日志

工作目录为项目根目录。

1. `git status --short --branch` 显示 `main`。仓库已有历史，保留现有初始化和分支。使用 `git config --get user.name` 验证提交姓名，用只报告配置状态的管道检查邮箱。另用 `git remote` 确认远程列表为空。
2. 检查 `.gitignore`。用 `git check-ignore --stdin` 验证 `.env` 和生成的 C++ 二进制已忽略，真实运行输出可纳入审核。学校 PDF 副本设置为本地归档。
3. 使用项目已有 GitHub 预检记录。沙箱内无法连接本地代理，经审批后临时通过 `127.0.0.1:1087` 访问；认证 `gh api /user` 成功，匿名 API 返回 HTTP 403 且剩余配额为 0。对 `cli/cli` 执行只读 Git HTTPS 检查成功。Week1 沿用该已验证方式。
4. 编写四章 Markdown 报告，并在 README 记录本地暂存和提交顺序。C++ 阶段先尝试 `git add -- Week01/Task02`，沙箱内 `.git/index.lock` 只读导致失败；经用户审批后，逐项核对暂存清单及 `git diff --cached --check`，用 `git commit -m "Verify Week 1 C++ build in VS Code"` 生成本地提交 `7c4a318`。远程仓库创建、添加远程和推送须等待明确授权。

新增本目录的 `README.md`、`RUN_LOG.md` 和 `report/team2_单运来_week1_final.md`。正式链接交付文件等待实际远程版本。
