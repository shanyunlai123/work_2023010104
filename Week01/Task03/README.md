# Week1 · Git 基础与 Markdown 报告

报告见 [Week1 实验报告](report/team2_单运来_week1_final.md)。Git 已初始化，当前分支为 `main`，Git 姓名和邮箱均已配置。邮箱值保留在本地 Git 配置中。项目当前没有远程地址。

本地核对可用 `git status --short --branch`、`git diff --check`、`git check-ignore` 和 `git remote`。将通过审核的文件按实际清单暂存，审查 `git diff --cached` 后执行 `git commit`。建立公开课程仓库、添加远程及推送前，须核对会公开的全部历史与文件并取得授权。核验 GitHub 上实际版本后才生成交给组长的链接文件。

发布操作草案（远程相关命令须在授权后执行）：

```bash
git add -- <逐项通过审核的实际路径>
git diff --cached --check
git commit -m "Week 1 final"
git remote add origin https://github.com/shanyunlai123/Autonomous-Driving-Course.git
git -c http.proxy=http://127.0.0.1:1087 -c credential.helper= -c 'credential.https://github.com.helper=!gh auth git-credential' push -u origin main
```

公开仓库与分支确定后，用认证 GitHub CLI 检查相应提交和周目录。Week1 只交终稿。报告名为 `team2_单运来_week1_final.md`；远程核验后，在项目根目录 `Submissions/` 生成同名的组长链接文件。

## Week1 本地审核清单

| 材料 | 位置或状态 |
| --- | --- |
| 四章报告 | [本地审核稿](report/team2_单运来_week1_final.md) |
| C++ 源码和运行配置 | [hello.cpp](../Task02/src/hello.cpp)、[构建脚本](../Task02/config/build-and-run.sh)、[VS Code 工作区](../Task02/config/Week1.code-workspace) |
| 已验证的输出 | [命令行](../Task02/results/hello-cli.txt)、[VS Code](../Task02/results/hello-vscode.txt)，内容一致 |
| 已核对的截图 | [VS Code 运行](../Task02/screenshots/vscode-hello.png)、[已安装插件](../Task02/screenshots/vscode-cpp-extension.png) |
| 本地留档 | 学校 PDF 与 Ubuntu 桌面原图保留在 Task01，已忽略以免进入公开仓库 |
| Ubuntu 安装完成替代证据 | [当前桌面](../Task01/screenshots/ubuntu-desktop-public.png)、[系统版本](../Task01/screenshots/ubuntu-system-version.png) |
| 双系统证据 | [GRUB 菜单实拍](../Task01/screenshots/grub-dual-boot.jpg)；Windows 11 版本截图暂不提供 |
| 发布状态 | 等待用户审核确认，远程仓库与交付链接文件尚未生成 |
