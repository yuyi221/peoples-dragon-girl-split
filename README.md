# 人民的龙娘 · VPN 分流版

**The People's Dragon Girl · VPN Split Tunneling Edition**  ·  Windows x64  ·  v1.1.0

[![VPN 分流版双语演示 · Watch the demo](media/split.jpg)](https://github.com/yuyi221/peoples-dragon-girl-split/releases/latest/download/split.mp4)

[观看演示 · Video (35s)](https://github.com/yuyi221/peoples-dragon-girl-split/releases/latest/download/split.mp4)　[银月星庭 · Wallpaper](media/wallpaper.png)　[双立绘 · Illustration](media/illustration.png)

[Windows 启动器 · Launcher](https://github.com/yuyi221/peoples-dragon-girl-split/releases/latest/download/DragonGirl-Split-Windows-x64.zip)　[Codex 配套插件 · Companion](https://github.com/yuyi221/peoples-dragon-girl-split/releases/latest/download/peoples-dragon-girl-split.zip)　[安装指引 · Setup](INSTALL.md)

## VPN 分流版

想让 ChatGPT 走新加坡节点，同时让浏览器、游戏和下载工具沿用原来的连接？《人民的龙娘》VPN 分流版为 Windows 版 ChatGPT 提供独立的分流入口，也保留了「银月星庭」的完整主题。

请另装官方 Foo&Friends 1.1.2 Build 1，用自己的账号登录，选择新加坡节点，开启静默模式，关闭系统代理、TUN、启动后自动连接和 Windows 自动配置脚本。以后启动时会复用或打开本机客户端。启动器会检查本机 7890 端口是否由 fnfCore 监听，再经该端口查询出口地区。

只有确认出口为新加坡，启动器才会把代理参数传给新开的 ChatGPT 及其子进程。如果端口被其他程序占用、出口地区不符或暂时无法确认，启动器会停下来说明原因，不会悄悄切换到普通线路。你可以检查节点后再试，其他应用的代理设置保持原样。

开场动画《迎你回家的瞬间》里，银发龙娘在月下等你。写作、查资料时，打开右侧预览，两幅立绘就会淡出。完全退出 ChatGPT 后，《风掠成沙》为这次对话收尾。Foo&Friends 是否继续运行，由你决定。

## VPN Split Tunneling Edition

Want ChatGPT to connect through Singapore while your browser, games and downloads keep using their usual network settings? The People's Dragon Girl brings application-level split tunneling to a dedicated launcher for ChatGPT on Windows. Open the launcher to check the route and step into Silver Moon Court, the same moonlit setting featured in the Standard Edition.

Install the official Windows x64 release of Foo&Friends 1.1.2 Build 1 separately. Sign in with your own account, select a Singapore node and enable silent mode. Set the mixed port to 7890, and turn off the system proxy, TUN and automatic connection on startup. The automatic configuration script in Windows must also be off. No account or subscription is included.

On subsequent launches, the launcher reuses Foo&Friends if it’s already running. Otherwise, it starts your installed copy. Before opening ChatGPT, it checks that fnfCore is listening on local port 7890, then sends a request through that port to chatgpt.com to verify the exit region.

Only a confirmed Singapore exit lets the launch proceed. The launcher passes the proxy settings to the new ChatGPT process and its child processes, leaving other applications alone. If another program is using the port, the exit is in a different region or the check times out, you’ll see an explanation. You can review your node selection and try again. The launcher never silently retries over your regular connection.

The opening film, *Welcome Home*, introduces your silver-haired companion. She sits in the moonlight on one side of your conversation and reads on the other. Both portraits fade away when you open the preview pane, giving your files and images room on the screen. Fully quit ChatGPT and *Scattered on the Wind* closes the scene. If you simply minimize the window to the system tray, the farewell waits until you return and quit. Whether Foo&Friends stays open afterward is up to you.

## 开始使用 · Get started

1. Windows x64，需要 Windows PowerShell 5.1、.NET 8 桌面运行时 x64 和包含 ChatGPT.exe 的 OpenAI.Codex 桌面客户端。
2. 按[安装指引](INSTALL.md)另装 Foo&Friends 1.1.2 Build 1 并选择新加坡节点。切换版本前，从托盘完全退出 ChatGPT，并关闭旧壁纸程序。
3. 将 `DragonGirl-Split-Windows-x64.zip` 完整解压到可写文件夹，双击 **人民的龙娘 · The People's Dragon Girl.exe**。按 Esc、空格或回车可跳过动画。建议使用浅色主题。
4. 可选的 Codex 配套插件在 Windows 上提供只读检查。添加本仓库中的插件市场，或导入 `peoples-dragon-girl-split.zip`，再指定解压后的启动器目录。安装配套插件不会自动运行启动器或连接 VPN。

Use Windows x64 with Windows PowerShell 5.1, .NET 8 Desktop Runtime x64 and the OpenAI.Codex desktop client containing ChatGPT.exe. Follow the [setup guide](INSTALL.md) to install the official client separately. Quit any running ChatGPT and wallpaper instances before changing editions. Extract the entire Windows ZIP into a writable folder, then run the bilingual EXE. Use the light theme for the intended appearance. Esc, Space and Enter skip either film.

The optional Codex companion provides read-only diagnostics for an extracted Windows installation. Add this repository as a marketplace or import the companion ZIP, then specify the launcher directory. Installing it does not start the launcher or connect to a VPN.

## 隐私和兼容性 · Privacy and compatibility

这是独立开发的 Windows 外置启动器。装饰仅作用于聊天窗口。启动器会通过本机代理向 chatgpt.com 查询出口地区。若客户端偏好不匹配，启动器会先请求允许备份及调整。配套插件只在本机检查文件和设置，没有账号采集或联网检查。

This is an independent Windows launcher. The overlay is confined to the chat window. The launcher requests the exit country from chatgpt.com through the local proxy. It asks before backing up and adjusting conflicting client preferences. The companion checks files and settings locally without requesting account credentials or contacting a network service.
