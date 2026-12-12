# 金昌市地方性法规

[返回甘肃省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **8 件**。其中 8 件合计 **395 条**，0 件条数待核。已开始 8 件，含 7 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [金昌市物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf)

索引公布日 2025-10-16。

> 第七十三条　本条例自2026年1月1日起施行。

[第 73 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [金昌市乡村清洁条例](原文/金昌市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8) | 31 | [第 28 条 · 罚款区间](数值规则.lean#L11) |
| [金昌市人民代表大会及其常务委员会立法程序规则](原文/金昌市人民代表大会及其常务委员会立法程序规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1) | 60 | [第 44 条 · 期限余量](数值规则.lean#L24) |
| [金昌市养犬管理条例](原文/金昌市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d) | 41 | [第 17 条 · 期限余量](数值规则.lean#L37) |
| [金昌市城市市容和环境卫生管理条例](原文/金昌市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804eca0b176d2c) | 56 | [第 46 条 · 罚款区间](数值规则.lean#L50) |
| [金昌市城市生活垃圾分类管理条例](原文/金昌市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623) | 39 | [第 35 条 · 罚款区间](数值规则.lean#L63) |
| [金昌市市政公用设施管理条例](原文/金昌市市政公用设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf) | 53 | [第 48 条 · 罚款区间](数值规则.lean#L76) |
| [金昌市文明行为促进条例](原文/金昌市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8) | 42 | [第 37 条 · 罚款区间](数值规则.lean#L89) |
| [金昌市物业管理条例](原文/金昌市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf) | 73 | [73](施行日期.lean#L1) |
