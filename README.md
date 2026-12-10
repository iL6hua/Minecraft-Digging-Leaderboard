# Minecraft Digging Leaderboard（已停止支持）

![](https://img.shields.io/badge/Status-Deprecated-red.svg)
![](https://img.shields.io/badge/Maintained%3F-no-red.svg)
[![](https://img.shields.io/badge/Successor-MineBoard-blue.svg)](https://github.com/iL6hua/MineBoard)
![](https://img.shields.io/badge/License-AGPLv3-blue.svg)
![](https://img.shields.io/badge/Minecraft-1.20.1+-green.svg)
![](https://img.shields.io/badge/Minecraft-1.21.11+-green.svg)
![](https://img.shields.io/badge/Fabric_Loader-0.14.21+-blue.svg)
![](https://img.shields.io/badge/Fabric_Loader-0.18.4+-blue.svg)
![](https://img.shields.io/badge/Environment-Server-yellow.svg)
![](https://img.shields.io/badge/Version-v2.0.0+1.20.1-red.svg)
![](https://img.shields.io/badge/Version-v3.0.0+1.21.11-red.svg)

> **⚠️ 本项目已停止支持（Deprecated）**
>
> 后续维护已迁移至新项目：[**MineBoard**](https://github.com/iL6hua/MineBoard)。
>
> 本仓库不再接受新的功能请求、版本适配请求或常规 PR；旧版本仅作历史存档，仍可按原许可证使用。请勿在本仓库提交新的 Issue，相关反馈请前往 [MineBoard Issues](https://github.com/iL6hua/MineBoard/issues)。

Minecraft Fabric 模组 | 实时追踪玩家挖掘方块数量 | 自动更新计分板排行榜

### Digging Leaderboard 是一款专为 Minecraft Fabric 服务器设计的模组，通过智能统计玩家挖掘行为，在游戏中生成动态计分板排行榜。无论您是服务器管理员还是玩家，都能直观了解玩家活动情况，激发资源采集热情！

<br>

![](https://github.com/iL6hua/Minecraft-Digging-Leaderboard/blob/main/assets/modeffects.png?raw=true)

(图示：游戏内计分板排行榜效果)
<br>
<br>

## 🔁 迁移到 MineBoard

本项目已停止支持，建议尽快迁移到新项目：

- 新项目地址：https://github.com/iL6hua/MineBoard
- 安装与配置请以 MineBoard README 为准

### 使用迁移脚本

本仓库提供了一个 PowerShell 迁移脚本，用于把旧版挖掘榜数据转换为新项目可用的数据文件：

- 脚本地址：[convert_to_new_players.ps1](https://github.com/iL6hua/Minecraft-Digging-Leaderboard/blob/main/convert_to_new_players.ps1)
- 原始文件直链：[raw 下载](https://raw.githubusercontent.com/iL6hua/Minecraft-Digging-Leaderboard/main/convert_to_new_players.ps1)

脚本做的事情：

- 读取旧版 `playersMineRecords.json`（UUID → 挖掘数）和 `playersUuidToName.json`（UUID → 玩家名）；
- 生成新项目使用的 `players.json`；
- 挖掘数 `<= 0` 的玩家会被跳过，不会写入新文件；
- 所有已挖方块统一记为 `minecraft:stone`，`total` 沿用旧挖掘数，`lastMined` 为转换时的时间戳；
- 如果当前目录已有 `players.json`，会先备份为 `players.json.bak`。

### 迁移步骤

1. **停止服务器**，避免迁移期间数据继续写入。
2. **备份旧数据目录**，通常是 `server/config/digging_leaderboard`，建议整个目录复制一份。
3. 将 [convert_to_new_players.ps1](https://github.com/iL6hua/Minecraft-Digging-Leaderboard/blob/main/convert_to_new_players.ps1) 下载到旧数据目录，与 `playersMineRecords.json`、`playersUuidToName.json` 放在同一文件夹。
4. 在该目录打开 PowerShell，执行：

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\convert_to_new_players.ps1
   ```

   运行结束后会输出保留和跳过的玩家数量，并生成 `players.json`。
5. 从 `server/mods` 中移除旧版 mod jar，按 [MineBoard](https://github.com/iL6hua/MineBoard) 的 README 安装新版本。
6. 将生成的 `players.json` 放到 MineBoard 对应的数据目录（具体路径以 MineBoard README 为准），启动服务器验证数据。

> 说明：脚本只负责把旧挖掘数转换为新格式，不保证旧 UUID 与新项目 UUID 完全一致；如果服务器从离线模式切换到正版模式，玩家 UUID 可能不同，需要额外做映射。迁移前请务必保留旧数据备份。

<br>

## ✨ 核心功能

- 实时追踪挖掘数据
- 自动记录玩家挖掘的方块数量
- 实时 TPS 显示

<br>

## ⚙️ 安装指南（历史存档）

> **以下安装说明仅适用于旧版本，已停止更新，可能不再适用于最新 Minecraft/Fabric 版本。新安装请直接使用 [MineBoard](https://github.com/iL6hua/MineBoard)。**

- Minecraft 1.20.1 服务端或者 1.21.11 服务端
- Fabric Loader 0.14.21+ 或者 0.18.4
- 无需配置 Client

1. Minecraft 1.20.1 下载版本 [digging-leaderboard-2.0.0.jar](https://github.com/iL6hua/Minecraft-Digging-Leaderboard/releases)；
2. Minecraft 1.21.11 下载版本 [digging-leaderboard-3.0.0.jar](https://github.com/iL6hua/Minecraft-Digging-Leaderboard/releases)；
3. 将文件放入服务器 `server/mods` 文件夹；
4. 重启服务器；
5. 首次使用该 Mod 将在 `server/config/digging_leaderboard` 下生成配置文件及所需的数据存储文件；
6. 配置文件解析：

* config.json

```json
{
    "scoreboardName": "§e挖掘榜",		# 挖掘榜计分板显示名称
    "scoreboardPlayerCount": 10,		# 挖掘榜计分板显示玩家人数，只显示前10名（可配置），后面的玩家不显示在计分板上
    "scoreboardAutoSaveTime":7200,            # 自动保存数据文件时间（单位/秒）
    "scoreboardDisplayTps":true,                # 是否显示游戏 TPS
    "scoreboardDisplaySystemUsage":true,        # 是否显示服务器 CPU 和 Memory 占用
    "namePrefixBans": []			# 不允许显示的玩家名前缀（如假人的‘_’）
}
```

<br>

## 🤝 贡献指南

本项目已停止支持，**不再接受新功能、版本适配或常规 PR**。

如需反馈 Bug、提交 PR 或提出功能建议，请前往新项目：

- [MineBoard Issues](https://github.com/iL6hua/MineBoard/issues)
- [MineBoard Discussions](https://github.com/iL6hua/MineBoard/discussions)

旧代码仍按 AGPLv3 授权；历史贡献记录保留。

<br>

## 📜 许可证

本项目采用 GNU Affero General Public License v3.0 - 查看 LICENSE 文件了解完整条款。

<br>

## ⛏️ AGPLv3 保障每位用户的自由权利，让开源共同进步！

<br>
