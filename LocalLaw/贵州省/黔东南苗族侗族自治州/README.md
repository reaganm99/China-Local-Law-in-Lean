# 黔东南苗族侗族自治州地方性法规

[返回贵州省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **5 件**。其中 5 件合计 **224 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [黔东南苗族侗族自治州立法条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c)

索引公布日 2026-04-08。

> 第五十八条　本条例自2026年5月1日起施行。

[第 58 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [黔东南苗族侗族自治州立法条例](原文/黔东南苗族侗族自治州立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db47b712a500c) | 58 | [58](施行日期.lean#L1) |
| [黔东南苗族侗族自治州㵲阳河流域保护条例](原文/黔东南苗族侗族自治州㵲阳河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009) | 59 | — |
| [黔东南苗族侗族自治州乡村清洁条例](原文/黔东南苗族侗族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5) | 39 | — |
| [黔东南苗族侗族自治州月亮山梯田保护条例](原文/黔东南苗族侗族自治州月亮山梯田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd) | 33 | — |
| [黔东南苗族侗族自治州隆里古城保护条例](原文/黔东南苗族侗族自治州隆里古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae) | 35 | — |
