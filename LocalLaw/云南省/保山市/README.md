# 保山市地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 9 件合计 **314 条**，0 件条数待核。已开始 7 件，含 6 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [保山市乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a)

2021年11月29日公布，2022年1月1日施行。

> 第十八条　任何单位和个人不得侵占、破坏乡村清洁设施，不得阻止、妨碍乡村清洁设施的建设或者运行。

[第 18 条 · 全条 · 查看 Lean 形式化](保山市乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
structure Conduct where
  occupiesFacility : Bool
  damagesFacility : Bool
  stopsConstruction : Bool
  obstructsConstruction : Bool
  stopsOperation : Bool
  obstructsOperation : Bool

/-- 输入对象是本条例适用范围内的乡村清洁设施。 -/
def prohibited (conduct : Conduct) : Bool :=
  conduct.occupiesFacility || conduct.damagesFacility ||
  conduct.stopsConstruction || conduct.obstructsConstruction ||
  conduct.stopsOperation || conduct.obstructsOperation

theorem obstructingConstructionAloneIsProhibited (conduct : Conduct)
    (h : conduct.obstructsConstruction = true) : prohibited conduct = true := by
  simp [prohibited, h]

example : prohibited ⟨false, false, false, true, false, false⟩ = true := by decide
example : prohibited ⟨false, false, false, false, false, true⟩ = true := by decide
example : prohibited ⟨false, false, false, false, false, false⟩ = false := by decide
```

</details>

### [保山市养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70)

索引公布日 2025-12-02。

> 第四十七条　本条例自2026年1月1日起施行。

[第 47 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [保山市乡村清洁条例](原文/保山市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a) | 24 | [18](保山市乡村清洁条例.lean#L11) |
| [保山市人民代表大会及其常务委员会立法条例](原文/保山市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895) | 55 | [第 40 条 · 期限余量](数值规则.lean#L11) |
| [保山市养老服务促进条例](原文/保山市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70) | 47 | [47](施行日期.lean#L1) |
| [保山市和顺古镇保护条例](原文/保山市和顺古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497) | 32 | [第 25 条 · 罚款区间](数值规则.lean#L24) |
| [保山市城市环境卫生管理条例](原文/保山市城市环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e) | 38 | [第 29 条 · 罚款区间](数值规则.lean#L37) |
| [保山市昌宁田园城市保护条例](原文/保山市昌宁田园城市保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429) | 32 | [第 28 条 · 罚款区间](数值规则.lean#L50) |
| [保山市龙陵松山战役战场遗址保护条例](原文/保山市龙陵松山战役战场遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3) | 20 | [第 17 条 · 罚款区间](数值规则.lean#L63) |
| [保山市文明行为促进条例](原文/保山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0) | 33 | — |
| [保山市集中式饮用水水源地保护条例](原文/保山市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5) | 33 | — |
