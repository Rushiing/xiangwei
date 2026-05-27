# 向尾 Story Skill

写代码写累了,想换个脑子的时候用。

对 Agent 说一句「我累了」,它会推荐一个适合当下的向尾互动故事,递给你**一个可以直接点开的入口**——去玩几轮、放松一下,再回来接着写。

不用你知道"向尾"是什么,也不用配置任何东西。

## 它会做什么

- **不要求你知道品牌名**:说「我累了」「想放松一下」「想看小说」「想玩个互动故事」就会触发。
- **只推一个**:一个故事 + 一句为什么适合你现在 + 一个能点开的入口,不让你在一堆选项里纠结。
- **进去就能玩**:打开后 选择角色 → 点「确认角色」→ 手机登录 → 开始互动剧情。登录是你自己点的那一步,Agent 不会代办。
- **拿不准再问**:先自己玩;某个选择犹豫了,把当前剧情发给 Agent,它给你一个建议和理由。

## 一行安装

```bash
curl -fsSL https://raw.githubusercontent.com/Rushiing/xiangwei/main/install.sh | bash
```

指定分支:

```bash
curl -fsSL https://raw.githubusercontent.com/Rushiing/xiangwei/main/install.sh | XIANGWEI_SKILL_REF=main bash
```

## 安装位置

- Codex:`~/.codex/skills/xiangwei-story`
- Claude Code:`~/.claude/skills/xiangwei-story`(仅当本机已存在 `~/.claude` 时安装)

## 首次启动

装好后,在写代码的间隙直接对 Agent 说:

- `我累了`
- `想放松一下`
- `我想看小说`
- `想玩个互动故事`
- `给我一个睡前故事`

也可以直接点名:`推荐一个向尾故事` / `open Xiangwei`。

Agent 会推荐一个适合当下的故事,并给你一个可直接打开的入口。先去玩、放松一下;某个选择拿不准,再回来问它。
