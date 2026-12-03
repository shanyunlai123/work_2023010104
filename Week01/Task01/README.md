# Week1 · 双系统与 Ubuntu 基础检查

任务书副本保存在本地 `requirements/Week1任务要求.pdf`。对已安装系统做只读核查，保留启动和分区配置。

- Ubuntu 20.04.6 LTS，当前以 UEFI 启动。ESP 为 `/dev/nvme0n1p1`（260 MiB，vfat，挂载于 `/boot/efi`）；另有一个未挂载的 EFI 类型分区 `p6`。
- `/dev/nvme0n1p8` 为 ext4 根分区（70.2 GiB），`/dev/nvme0n1p7` 为启用的 SWAP（9.3 GiB）。
- EFI 与 GRUB 都列有 Ubuntu 和 Windows Boot Manager。本周暂不提供 Windows 11 版本截图。[GRUB 菜单实拍](screenshots/grub-dual-boot.jpg)已归档。
- 已采集 Ubuntu 桌面原图并留在本地 `screenshots/ubuntu-desktop.png`。原图含无关文件名，仅作本地留档。公开材料使用[当前桌面截图](screenshots/ubuntu-desktop-public.png)和[当前系统版本截图](screenshots/ubuntu-system-version.png)，按补充要求替代历史安装完成图。
- APT 软件源包括 Ubuntu 中国镜像、Ubuntu 安全源、清华 ROS 源和 Microsoft VS Code 源。git、curl、build-essential、vim 均已安装。
- 用户已手动安装 Vim。使用 `dpkg-query` 确认 `vim` 和 `vim-runtime` 均为 `2:8.1.2269-1ubuntu5.32`，实际运行 `vim --version` 返回 Vim 8.1。

运行 `lsblk -o NAME,SIZE,FSTYPE,MOUNTPOINT,PARTTYPE`、`findmnt -no SOURCE,FSTYPE /`、`findmnt -no SOURCE,FSTYPE /boot/efi`、`swapon --show` 和 `efibootmgr` 可复核。证据与未完成项详见 [运行日志](RUN_LOG.md)。
