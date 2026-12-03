# 运行日志

工作目录为项目根目录。读取用户指定文件时使用 `pdftotext -layout <任务书路径> -`，将原始 PDF 复制到 `Week01/Task01/requirements/`。

1. 初次 `lsblk` 使用了当前版本不识别的 `PARTTYPENAME`；调整为 `lsblk -o NAME,SIZE,FSTYPE,MOUNTPOINT,PARTTYPE` 后读取成功。分开执行 `findmnt -no SOURCE,FSTYPE /` 与 `findmnt -no SOURCE,FSTYPE /boot/efi`，分别确认 ext4 根分区和 vfat EFI 分区。`swapon --show` 显示 9.3 GiB swap 已启用。
2. `test -d /sys/firmware/efi` 和 `efibootmgr` 证实以 UEFI 启动，当前启动项为 Ubuntu，固件同时登记了 Windows Boot Manager。查看 `/boot/grub/grub.cfg` 中的 `menuentry`，确认存在 Ubuntu 与 Windows 启动项。默认配置为 `GRUB_TIMEOUT_STYLE=hidden`、`GRUB_TIMEOUT=10`，生成的 GRUB 配置另有菜单显示逻辑，实际开机画面待现场采集。
3. 使用 `dpkg-query -W` 核对工具。在本地 `apt-cache policy` 中检查软件源和 vim 候选版本；`apt-get -s install vim` 预演列出 vim 与 vim-runtime（候选版本 2:8.1.2269-1ubuntu5.32）。未执行软件安装、换源或升级。

新增本目录的 `README.md`、`RUN_LOG.md`、任务书副本及证据保存目录。根目录 `.gitignore` 新增针对任务书副本的本地归档规则。Windows 启动状态、安装历史和启动菜单待真实证据。

4. 经图形执行审批，临时显示 Ubuntu 桌面，执行 `gnome-screenshot -f Week01/Task01/screenshots/ubuntu-desktop.png`，随后恢复原窗口状态。原图已核对，桌面图标包含与本实验无关的文件名，原图仅保存在本地，已加入忽略规则。

5. 续办时以 `pgrep -ax xrandr` 核对，无匹配进程。用 `timeout 5s dpkg-query -W vim` 确认软件包未安装。经审批执行 `timeout 55s sudo -n apt-get -y -o DPkg::Lock::Timeout=5 -o Acquire::Retries=0 -o Acquire::http::Timeout=12 -o Acquire::https::Timeout=12 install vim`。命令返回 1，提示“sudo: 需要密码”，未进入 APT 安装。

6. 用户手动安装后，执行 `timeout 5s dpkg-query -W vim vim-runtime` 核对，两者均已安装，版本为 `2:8.1.2269-1ubuntu5.32`。`timeout 5s vim --version` 实际返回 Vim 8.1。

7. 获批访问当前 X11 桌面后，临时显示桌面并直接截取中央区域，避开个人桌面图标；以 `lsb_release -ds` 和 `uname -m` 的真实输出打开临时窗口并采集窗口区域，确认 Ubuntu 20.04.6 LTS / x86_64。完成后恢复桌面状态。新增 `screenshots/ubuntu-desktop-public.png` 和 `screenshots/ubuntu-system-version.png`，原始桌面图保留在本地。两张新图用于替代历史安装图。

8. 用 Pillow 检查用户提供的 JPEG 并确认无 EXIF，再原样复制到 `screenshots/grub-dual-boot.jpg`。照片可辨认 Ubuntu 和 Windows Boot Manager，已更新任务 README 与终稿引用。
