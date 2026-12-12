# 昭通市地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **7 件**。其中 7 件合计 **277 条**，0 件条数待核。已开始 5 件，含 4 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [昭通市养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517)

索引公布日 2026-04-03。

> 第五十六条　本条例自2026年5月1日起施行。

[第 56 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [昭通市人民代表大会及其常务委员会立法条例](原文/昭通市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18) | 63 | [第 45 条 · 期限余量](数值规则.lean#L11) |
| [昭通市养老服务促进条例](原文/昭通市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517) | 56 | [56](施行日期.lean#L1) |
| [昭通市城市河道管理条例](原文/昭通市城市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528) | 19 | [第 16 条 · 罚款区间](数值规则.lean#L24) |
| [昭通市城市管理条例](原文/昭通市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372) | 47 | [第 46 条 · 罚款区间](数值规则.lean#L46) |
| [昭通市扬尘污染防治条例](原文/昭通市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890) | 33 | [第 31 条 · 罚款区间](数值规则.lean#L59) |
| [昭通市乡村清洁条例](原文/昭通市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0) | 25 | — |
| [昭通市文明行为促进条例](原文/昭通市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691) | 34 | — |
