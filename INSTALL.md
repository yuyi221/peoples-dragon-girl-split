# VPN 分流版安装指引 · Split tunneling setup

## 安装前

需要 Windows x64、Windows PowerShell 5.1、.NET 8 桌面运行时 x64 和包含 ChatGPT.exe 的 OpenAI.Codex 桌面客户端。请从系统托盘完全退出 ChatGPT。若已运行另一套壁纸，先在其托盘菜单选择「退出水印」。

1. 从 [Foo&Friends 官方发布页](https://github.com/zhxddddd/fnf-releases/releases/tag/fnf-official-client-windows-v1.1.2-fnf1) 选择 Windows x64 的 FooAndFriends-1.1.2-build1-windows-x64-setup.exe，核对版本和安装来源，使用默认目录 `C:\Program Files\Foo&Friends` 安装。公开包没有附带此软件、账号或订阅。若启动器未找到客户端，会询问是否打开该网页。它不会代为下载或安装。
2. 在 Foo&Friends 中登录自己的账号，选择新加坡节点。开启静默模式，关闭系统代理、TUN 和启动后自动连接，混合端口设为 7890。Windows 自动配置脚本也需处于关闭状态。若其他应用或组织依赖全局代理，请保留现有设置并改用普通版。
3. 将本项目的 Windows ZIP 完整解压至可写目录，双击「人民的龙娘 · The People's Dragon Girl.exe」。启动器会核对已安装客户端的 71 个文件。若版本不匹配，请先确认安装版本和目录。不要覆盖校验清单。
4. 客户端已运行时会复用。若客户端未运行且偏好与分流冲突，启动器会询问是否先备份再调整客户端偏好。拒绝即可取消此次启动。客户端与其他安装共用当前用户的偏好目录。
5. 启动器确认本机端口由 fnfCore 监听，并通过该端口向 `https://chatgpt.com/cdn-cgi/trace` 查询出口。只有返回 SG 才会请求启动 ChatGPT。检查失败请核对节点、端口和全局设置。应用退出后请自行管理 Foo&Friends。

## Windows setup

Use Windows x64 with Windows PowerShell 5.1, .NET 8 Desktop Runtime x64 and an OpenAI.Codex desktop installation containing ChatGPT.exe. Fully exit ChatGPT from the tray and stop any previous wallpaper instance before switching editions.

1. Install Foo&Friends 1.1.2 Build 1 for Windows x64 from the [official release](https://github.com/zhxddddd/fnf-releases/releases/tag/fnf-official-client-windows-v1.1.2-fnf1) in the default `C:\Program Files\Foo&Friends` folder. The public package includes no client, account or subscription. When the client is missing you can choose to open the release page. Download and installation are manual.
2. Sign in with your own account, select a Singapore node and enable silent mode. Set the mixed port to 7890. Turn off the system proxy, TUN, automatic connection on startup and the Windows automatic configuration script. Keep any required network policies in place and use the Standard Edition if there is a conflict.
3. Extract the entire Windows ZIP to a writable folder and run **人民的龙娘 · The People's Dragon Girl.exe**. The launcher verifies 71 files from the pinned client release. If a file differs, check the installed version and location.
4. A running client is reused. When the client is stopped and its preferences conflict, the launcher asks before backing up and changing its shared preferences. Decline to cancel.
5. The launcher checks that fnfCore owns the local port and requests `https://chatgpt.com/cdn-cgi/trace` through that port. Only an SG result allows launch. Check your node, port and global settings if it fails. You decide when to quit Foo&Friends.
