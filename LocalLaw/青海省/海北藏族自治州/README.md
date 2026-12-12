# 海北藏族自治州地方性法规

[返回青海省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **3 件**。其中 3 件合计 **153 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [海北藏族自治州社会治理促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099)

索引公布日 2024-10-12。

> 第四十七条　本条例自2025年1月1日起施行。

[第 47 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [海北藏族自治州社会治理促进条例](原文/海北藏族自治州社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099) | 47 | [47](施行日期.lean#L1) |
| [海北藏族自治州人民代表大会及其常务委员会立法条例](原文/海北藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa) | 58 | — |
| [海北藏族自治州生态环境保护与修复条例](原文/海北藏族自治州生态环境保护与修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91) | 48 | — |
