# 牡丹江市地方性法规

[返回黑龙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **446 条**，0 件条数待核。已开始 6 件，含 5 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [镜泊湖水生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b)

索引公布日 2025-11-28。

> 第三十三条　本条例自2026年1月1日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [牡丹江市住宅物业管理条例](原文/牡丹江市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3) | 32 | [第 13 条 · 期限余量](数值规则.lean#L11) |
| [牡丹江市城市绿化条例](原文/牡丹江市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2) | 40 | [第 36 条 · 罚款区间](数值规则.lean#L25) |
| [牡丹江市红色文化遗存保护利用条例](原文/牡丹江市红色文化遗存保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f) | 37 | [第 35 条 · 罚款区间](数值规则.lean#L38) |
| [牡丹江市餐厨废弃物管理条例](原文/牡丹江市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf) | 26 | [第 24 条 · 罚款区间](数值规则.lean#L51) |
| [镜泊湖水域船舶管理条例](原文/镜泊湖水域船舶管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916) | 27 | [第 24 条 · 罚款区间](数值规则.lean#L64) |
| [镜泊湖水生态环境保护条例](原文/镜泊湖水生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b) | 33 | [33](施行日期.lean#L1) |
| [牡丹江市人民代表大会及其常务委员会立法条例](原文/牡丹江市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9) | 75 | — |
| [牡丹江市人民代表大会常务委员会议事规则](原文/牡丹江市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680) | 46 | — |
| [牡丹江市人民代表大会议事规则](原文/牡丹江市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a) | 67 | — |
| [牡丹江市废弃食用菌菌包污染防治和综合利用条例](原文/牡丹江市废弃食用菌菌包污染防治和综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6) | 26 | — |
| [牡丹江市文明行为促进条例](原文/牡丹江市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4) | 37 | — |
