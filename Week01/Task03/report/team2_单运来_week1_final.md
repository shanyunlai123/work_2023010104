# Week1 实验报告

**小组：team2　姓名：单运来　状态：final**

## 1. 实验任务

- 只读检查现有 Windows 与 Ubuntu 20.04 双系统的分区、UEFI 和 GRUB，整理实际启动和安装证据。
- 检查 Ubuntu 软件源及基础工具，在 VS Code 中编译和运行 C++ Hello World。
- 核对 Git 环境，准备个人 GitHub 发布流程并记录实际结果。

## 2. 实现过程（含主要步骤与截图）

1. **系统与分区。** 当前 Ubuntu 为 20.04.6 LTS，以 UEFI 启动。`/dev/nvme0n1p1` 挂载于 `/boot/efi`，`p7` 为启用的 swap，`p8` 为挂载至 `/` 的 ext4 分区。UEFI 和 GRUB 均列出 Windows Boot Manager。本周暂不提供 Windows 11 版本截图，也未实际进入 Windows 校验版本。实拍 GRUB 菜单可辨认 Ubuntu、Windows Boot Manager 和 UEFI Firmware Settings。

   ![GRUB 双系统启动菜单实拍](https://raw.githubusercontent.com/shanyunlai123/Autonomous-Driving-Course/7b78b34e72031bf8f29f812bfd5fd383d8f49b56/Week01/Task01/screenshots/grub-dual-boot.jpg)

   Ubuntu 安装完成的历史截图本周以**当前 Ubuntu 实际桌面**和**当前系统版本**的截图代替。这两张图记录的是当前已运行的系统，采集时没有重新安装。

   ![当前 Ubuntu 桌面，截图区域避开个人图标](https://raw.githubusercontent.com/shanyunlai123/Autonomous-Driving-Course/7b78b34e72031bf8f29f812bfd5fd383d8f49b56/Week01/Task01/screenshots/ubuntu-desktop-public.png)

   ![当前 Ubuntu 版本 20.04.6 LTS 与 x86_64 架构的实际命令输出](https://raw.githubusercontent.com/shanyunlai123/Autonomous-Driving-Course/7b78b34e72031bf8f29f812bfd5fd383d8f49b56/Week01/Task01/screenshots/ubuntu-system-version.png)
2. **软件源及工具。** Ubuntu 中国镜像提供 Focal 软件包，另外配置了 Ubuntu 安全源、清华 ROS 源和 Microsoft VS Code 源。git、curl、build-essential 和 Vim 均已安装。已验证 Vim 8.1 可运行，系统包版本为 `2:8.1.2269-1ubuntu5.32`。
3. **C++ 实验。** VS Code 1.106.3 已安装，检测到 Microsoft C/C++ 扩展 1.29.3，GCC/G++ 均为 9.4.0。在项目根目录执行：

   ```bash
   bash Week01/Task02/config/build-and-run.sh
   ```

   实测输出：

   ```text
   Hello, World!
   ```

   ![VS Code 集成终端实际编译运行结果](https://raw.githubusercontent.com/shanyunlai123/Autonomous-Driving-Course/7b78b34e72031bf8f29f812bfd5fd383d8f49b56/Week01/Task02/screenshots/vscode-hello.png)

   ![VS Code 已安装的 Microsoft C/C++ 扩展](https://raw.githubusercontent.com/shanyunlai123/Autonomous-Driving-Course/7b78b34e72031bf8f29f812bfd5fd383d8f49b56/Week01/Task02/screenshots/vscode-cpp-extension.png)

   归档文件包括 [C++ 源码](https://github.com/shanyunlai123/Autonomous-Driving-Course/blob/7b78b34e72031bf8f29f812bfd5fd383d8f49b56/Week01/Task02/src/hello.cpp)、[命令行输出](https://github.com/shanyunlai123/Autonomous-Driving-Course/blob/7b78b34e72031bf8f29f812bfd5fd383d8f49b56/Week01/Task02/results/hello-cli.txt) 和 [VS Code 终端输出](https://github.com/shanyunlai123/Autonomous-Driving-Course/blob/7b78b34e72031bf8f29f812bfd5fd383d8f49b56/Week01/Task02/results/hello-vscode.txt)。

4. **Git 基础。** 项目已有 Git 历史，位于 `main` 分支，提交身份已配置。远程为空。认证的 GitHub CLI 已验证可经本地代理使用 HTTPS。暂存、提交、关联远程及推送的准备见 [Git 任务说明](https://github.com/shanyunlai123/Autonomous-Driving-Course/blob/7b78b34e72031bf8f29f812bfd5fd383d8f49b56/Week01/Task03/README.md)。

## 3. 遇到的问题与解决方法（包含原因分析与尝试过程）

- **分区命令兼容性。** 当前 `lsblk` 不识别 `PARTTYPENAME` 列。改用 `PARTTYPE` 读取分区类型，并用 `findmnt` 确认实际挂载源。
- **vim 缺失。** `dpkg-query` 显示未安装，APT 缓存存在候选版本。用 `apt-get -s install vim` 预演，确认拟新增 vim 和 vim-runtime。随后申请沙箱外权限并尝试限时安装，非交互 `sudo` 返回“需要密码”，该次安装未执行。随后由用户手动安装，包状态与 `vim --version` 复核均通过。
- **GitHub 网络访问。** 先前沙箱内无法连接本地代理，经用户批准后，以单次命令使用 HTTP 代理 `127.0.0.1:1087`。认证 API 检查和 Git HTTPS 读取成功；匿名 API 的 HTTP 403 响应显示剩余配额为 0。
- **历史证据。** 现有配置只能证明启动项和分区存在。根据 Week1 补充要求，历史安装图由当前桌面及系统版本截图替代；已实拍 GRUB 菜单以验证启动选项。

## 4. 总结与心得

本次核查区分了 UEFI 固件启动项、GRUB 菜单和操作系统实际启动这三层证据。C++ 编译和运行可以由同一份脚本复现，终端记录便于核对实际输出。公开仓库发布时需要检查文件和提交历史，并用固定提交链接将截图、代码和报告对应到同一版本。

## 5. GitHub 项目链接

- [个人公开 GitHub 仓库](https://github.com/shanyunlai123/Autonomous-Driving-Course)
- [Week1 完整实验报告](https://github.com/shanyunlai123/Autonomous-Driving-Course/blob/main/Week01/Task03/report/team2_%E5%8D%95%E8%BF%90%E6%9D%A5_week1_final.md)
