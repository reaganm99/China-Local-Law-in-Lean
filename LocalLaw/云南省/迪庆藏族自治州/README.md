# 迪庆藏族自治州地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **5 件**。其中 5 件合计 **196 条**，0 件条数待核。已开始 3 件，含 14 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [迪庆藏族自治州非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249)

国家库镜像公布日 2023-08-09，施行日 2023-10-01。

> 第三十三条　自治州、县（市）人民政府补助本级代表性传承人传承经费应当每人每年不低于上一级代表性传承人补助经费的50%；对因生活确有困难而无法正常开展传承活动的代表性传承人，适当给予生活补助。

[第 33 条 · 传承经费补助比例 · 查看 Lean 形式化](迪庆藏族自治州非物质文化遗产保护条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- reference 为上一级补助金额。不对资格、经费核定方法或生活补助作判断。 -/
def meetsShare (reference paid : Nat) : Prop := reference * 50 ≤ paid * 100

theorem minimum_rounded_up (reference paid : Nat) :
    meetsShare reference paid ↔ (reference * 50 + 99) / 100 ≤ paid := by
  unfold meetsShare
  omega

example : meetsShare 100 50 := by unfold meetsShare; decide
example : ¬ meetsShare 101 50 := by unfold meetsShare; decide
example : meetsShare 101 51 := by unfold meetsShare; decide
```

</details>

### [迪庆藏族自治州乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9)

索引公布日 2024-09-30。

> 第二十六条　本条例自2025年1月1日起施行。

[第 26 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250101 day

theorem boundary : ¬ started 20241231 ∧ started 20250101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [迪庆藏族自治州非物质文化遗产保护条例](原文/迪庆藏族自治州非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249) | 40 | [33](迪庆藏族自治州非物质文化遗产保护条例.lean#L12) |
| [迪庆藏族自治州乡村清洁条例](原文/迪庆藏族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9) | 26 | [26](施行日期.lean#L1) |
| [迪庆藏族自治州人民代表大会及其常务委员会立法条例](原文/迪庆藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966165505a18c9) | 56 | [第 7 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 分句条件义务](条文补录601.lean#L14) · [第 22 条 · 过半数](条文补录101.lean#L13) · [第 31 条 · 阶段义务](条文补录501.lean#L15) · [第 32 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 过半数](条文补录101.lean#L26) · [第 40 条 · 数量下限](条文补录101.lean#L39) · [第 44 条 · 期限余量](数值规则.lean#L11) · [第 45 条 · 日数余量](条文补录001.lean#L14) · [第 47 条 · 义务](行为规范001.lean#L16) · [第 48 条 · 条件义务](条文补录401.lean#L28) · [第 50 条 · 数量下限](条文补录101.lean#L53) · [第 55 条 · 义务](行为规范001.lean#L20) |
| [迪庆藏族自治州古树名木保护管理条例](原文/迪庆藏族自治州古树名木保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3) | 28 | — |
| [迪庆藏族自治州香格里拉城市管理条例](原文/迪庆藏族自治州香格里拉城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3) | 46 | — |
