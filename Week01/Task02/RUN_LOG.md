# 运行日志

1. 在项目根目录用 `dpkg-query -W` 检查 VS Code 和 GCC/G++ 包，使用 `gcc -dumpfullversion`、`g++ -dumpfullversion` 确认实际版本均为 9.4.0。执行 `code --list-extensions --show-versions`，返回 `ms-vscode.cpptools@1.29.3`。CLI 同时报告用户配置日志目录只读，扩展目录检查也找到了对应版本。
2. 在项目根目录执行 `bash Week01/Task02/config/build-and-run.sh > Week01/Task02/results/hello-cli.txt`。编译和运行成功，终端结果为 `Hello, World!`，编译时启用 `-Wall -Wextra -Wpedantic`。
3. 沙箱内 `xrandr --current` 无法访问 `:0`。为实际验证 VS Code 图形会话申请了沙箱外执行，使用 `code --new-window --user-data-dir <任务内临时配置> --extensions-dir "$HOME/.vscode/extensions" <工作区> <源码>` 打开工作区并执行构建任务。VS Code 集成终端输出写入 `results/hello-vscode.txt`，用 `cmp` 核对与 CLI 输出一致。首次截图时终端工具所在窗口仍在前台，先核对并激活指定 VS Code 窗口，再用 `gnome-screenshot -w -f <路径>` 截取集成终端和已安装扩展。已查看两张原图，确认内容符合要求。

新增本目录的 `README.md`、`RUN_LOG.md`、源码 `src/hello.cpp`、构建脚本和 VS Code 工作区 `config/`、两份运行输出 `results/hello-cli.txt`、`results/hello-vscode.txt`，以及 `screenshots/vscode-hello.png`、`screenshots/vscode-cpp-extension.png`。构建产物和临时编辑器配置位于已忽略的 `results/generated/`。
