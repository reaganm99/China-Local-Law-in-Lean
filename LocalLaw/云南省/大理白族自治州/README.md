# 大理白族自治州地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **5 件**。其中 5 件合计 **186 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [大理白族自治州民宿管理和促进条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297)

索引公布日 2025-12-01。

> 第三十五条　本条例自2026年1月1日起施行。

[第 35 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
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
| [大理白族自治州民宿管理和促进条例](原文/大理白族自治州民宿管理和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297) | 35 | [35](施行日期.lean#L1) |
| [大理白族自治州乡村清洁条例](原文/大理白族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3) | 28 | — |
| [大理白族自治州人民代表大会及其常务委员会立法条例](原文/大理白族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965c81d2031a06) | 51 | — |
| [大理白族自治州剑川县历史文化名城保护管理条例](原文/大理白族自治州剑川县历史文化名城保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e) | 30 | — |
| [大理白族自治州非物质文化遗产保护条例](原文/大理白族自治州非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0) | 42 | — |
