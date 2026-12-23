# 人民的龙娘 · VPN 分流版

**The People's Dragon Girl · VPN Split Tunneling Edition**　|　Windows x64　|　v1.1.0

**主人，只想让 ChatGPT 走新加坡线路？我来帮你看路。**  
**Want just ChatGPT to connect through Singapore? I’ll check the route for you.**

你照常打游戏、刷视频、逛网页。我只给从这里打开的 ChatGPT 单独安排线路，其他应用该怎么连还怎么连。  
Keep playing, streaming or browsing as usual. I’ll use the Singapore connection only for the ChatGPT session you start with me.

你得先另装 Foo&Friends，用自己的账号登录，选好新加坡节点。我会先确认线路，连不上就停下来告诉你原因，绝不会悄悄换条路。  
Install Foo&Friends separately, sign in with your own account and pick a Singapore server. If I can’t confirm the route, I’ll stop and tell you why. I won’t switch to another connection.

**[下载 VPN 分流版 · Download for Windows](https://github.com/yuyi221/peoples-dragon-girl-split/releases/download/v1.1.0/DragonGirl-Split-Windows-x64.zip)**　[安装指引 · Setup](INSTALL.md)　[看 35 秒演示 · Watch the demo](https://github.com/yuyi221/peoples-dragon-girl-split/releases/download/v1.1.0/split.mp4)

[![分流版演示 · Split tunneling preview](media/封面-VPN分流版-Cover-Split.jpg)](https://github.com/yuyi221/peoples-dragon-girl-split/releases/download/v1.1.0/split.mp4)

[银月星庭壁纸 · Wallpaper](media/银月星庭-Moonlit-Wallpaper.png)　[龙娘插图 · Illustration](media/龙娘双立绘-DragonGirl-Illustration.png)　[全部下载 · All downloads](https://github.com/yuyi221/peoples-dragon-girl-split/releases/tag/v1.1.0)

## 怎么见到我？ · How do we meet?

1. 先按[安装指引](INSTALL.md)设置 Foo&Friends 1.1.2 Build 1。账号和订阅需要自备。  
   Follow the [setup guide](INSTALL.md) for Foo&Friends 1.1.2 Build 1. You’ll need your own account and subscription.
2. 从右下角的托盘退出 ChatGPT，把下载的 Windows 压缩包完整解压。  
   Quit ChatGPT from the system tray and extract the entire Windows ZIP.
3. 双击 **人民的龙娘 · The People's Dragon Girl.exe**。确认连到新加坡，我就为你打开 ChatGPT。  
   Double-click the launcher. Once I confirm the Singapore connection, I’ll open ChatGPT.

## 我还会陪你看月亮吗？ · Do we still get the moonlight?

当然啦。普通版有的开场、壁纸和告别动画，这里都有。你看文件时，我也会收起翅膀，让你看得清清楚楚。  
Of course! You get the same welcome, moonlit wallpaper and farewell as in the Standard Edition. When you preview a file, I’ll fold my wings and give you room.

退出 ChatGPT 后，Foo&Friends 要不要继续开着，由你决定。  
Once you quit ChatGPT, it’s up to you whether to leave Foo&Friends running.

只想让我陪你，不需要新加坡线路？选[普通版](https://github.com/yuyi221/peoples-dragon-girl)就好。  
If you just want my company, the [Standard Edition](https://github.com/yuyi221/peoples-dragon-girl) works without Foo&Friends.

<details>
<summary>运行要求与可选工具 · Requirements and optional tools</summary>

- Windows x64 · Windows PowerShell 5.1 · .NET 8 Desktop Runtime x64 · OpenAI.Codex (ChatGPT.exe)
- 切换版本前，请在旧壁纸的托盘菜单里选「退出水印」。  
  Before switching editions, quit the previous wallpaper from its tray menu.
- [Codex 配套助手 · Optional Codex helper](https://github.com/yuyi221/peoples-dragon-girl-split/releases/download/v1.1.0/peoples-dragon-girl-split.zip) 只在本机检查文件和设置。看壁纸不用装。  
  This optional helper checks local files and settings. You can enjoy the wallpaper without it.

启动器会通过本机代理向 chatgpt.com 查询出口地区。只有确认是新加坡，才会把代理设置传给新开的 ChatGPT 和它的子进程。调整 Foo&Friends 设置前会先征求你的同意。  
The launcher checks the exit region with chatgpt.com through your local proxy. Only after it confirms Singapore does it pass the proxy settings to the new ChatGPT process and its child processes. It asks before changing Foo&Friends settings.

</details>
