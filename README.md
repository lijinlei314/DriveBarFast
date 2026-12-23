# DriveBarFast · 桌面盘符工具

一眼看出哪个盘快满了，单击卡片就能打开对应磁盘。灵感来自 Windows 7 的桌面小工具。

**[下载 Windows 便携版 ZIP](https://github.com/lijinlei314/DriveBarFast/raw/refs/heads/main/DriveBarFast-v1.0.0.zip)** · Windows 10 / 11 x64 · .NET Framework 4.8 · 免安装

<img src="desktop.png" width="240" alt="盘符卡片、日历和天气">　<img src="menu.png" width="240" alt="右键设置菜单">

## 使用方法

解压到可写文件夹，双击 DriveBarFast.exe。程序未进行代码签名，也可自行编译。

- **读容量**　数字和百分比表示剩余空间，进度条表示已用空间。剩余不足 10% 时变为橙色。
- **打开磁盘**　单击盘符。插拔 U 盘或存储卡时自动更新，空读卡器不占位置。
- **调整外观**　拖动窗口改变位置。右键选择缩放、主题颜色、卡片样式、置顶或隐藏日期天气。
- **选择城市**　右键 → 天气地区 → 手动查找城市或区县。使用代理时，手动选择通常更准确。
- **随登录启动**　按 Win + R，输入 shell:startup，把 EXE 的快捷方式放入打开的文件夹。程序不会自行添加启动项。
- **退出和移除**　右键退出，删除程序文件夹和自己添加的启动快捷方式即可。

## 联网与隐私

磁盘信息在本机读取。外观与天气设置保存在同目录的 DriveBarPlus.ini 和 DriveBarWeather.ini。请勿随反馈上传个人配置。

默认启动时和每 30 分钟刷新天气。自动模式通过太平洋网络 IP 接口估算城市，定位失败时沿用缓存，首次失败默认显示郑州二七区。手动模式跳过 IP 定位。部分地区通过阿里云 DataV 查询行政区中心坐标，再向 [Open-Meteo](https://open-meteo.com/) 请求天气。隐藏天气仅改变显示，后台仍会请求天气。断网时可以正常打开磁盘。

## 从源码构建

在装有 .NET Framework 4.8 的 64 位 Windows 上下载并解压源码，在项目根目录运行 build.cmd。编译器会将 DriveBarFast.cs 编译为同目录的 DriveBarFast.exe。无需 NuGet 包。

本版便携包内 EXE 的 SHA-256 可用 PowerShell 命令 Get-FileHash .\DriveBarFast.exe 核对。

    967CB33361C54DEE1686D3F8E68362C22A1E0D2D8C17032C9BCE7E005FB94580

## 反馈与许可

欢迎在 [Issues](https://github.com/lijinlei314/DriveBarFast/issues) 提交问题或建议。请注明 Windows 版本、显示缩放比例和复现步骤。

戈壁落日使用 GPT 辅助开发 · [MIT 许可](LICENSE)。内置行政区划数据整理自 [modood/Administrative-divisions-of-China](https://github.com/modood/Administrative-divisions-of-China)（WTFPL v2）。天气数据由 [Open-Meteo](https://open-meteo.com/) 提供，遵循 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)。
