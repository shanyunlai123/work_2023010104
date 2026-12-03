# Week1 · VS Code C++ Hello World

环境为 VS Code 1.106.3、Microsoft C/C++ 扩展 1.29.3、GCC/G++ 9.4.0。

在此任务目录执行 `bash config/build-and-run.sh`。脚本使用 C++17 和常用警告选项将 `src/hello.cpp` 编译至 `results/generated/`，成功时输出 `Hello, World!`。

在 VS Code 打开 `config/Week1.code-workspace`。如果任务未自动执行，在命令面板选择 **Tasks: Run Task**，再选 **Week1: Build and run Hello World**。集成终端输出同时写入 `results/hello-vscode.txt`。

参见 [运行日志](RUN_LOG.md)。
