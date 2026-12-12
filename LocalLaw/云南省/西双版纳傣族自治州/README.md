# 西双版纳傣族自治州地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **4 件**。其中 4 件合计 **128 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [西双版纳傣族自治州病媒生物预防控制管理办法](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d)

索引公布日 2025-03-31。

> 第二十三条　本办法自2025年5月1日起施行。

[第 23 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250501 day

theorem boundary : ¬ started 20250430 ∧ started 20250501 := by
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
| [西双版纳傣族自治州病媒生物预防控制管理办法](原文/西双版纳傣族自治州病媒生物预防控制管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d) | 23 | [23](施行日期.lean#L1) |
| [云南省西双版纳傣族自治州自然保护区管理条例](原文/云南省西双版纳傣族自治州自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d) | 25 | — |
| [西双版纳傣族自治州乡村清洁条例](原文/西双版纳傣族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064) | 24 | — |
| [西双版纳傣族自治州人民代表大会及其常务委员会立法条例](原文/西双版纳傣族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c3dc1d37370) | 56 | — |
