# 保山市地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 9 件合计 **314 条**，0 件条数待核。已开始 9 件，含 94 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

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
| [保山市乡村清洁条例](原文/保山市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a) | 24 | [第 5 条 · 分项义务](条文补录301.lean#L14) · [第 6 条 · 分项义务](条文补录301.lean#L36) · [第 8 条 · 义务](行为规范001.lean#L12) · [18](保山市乡村清洁条例.lean#L11) · [第 21 条 · 分项禁止](条文补录301.lean#L62) · [第 24 条 · 施行日](条文补录001.lean#L14) |
| [保山市人民代表大会及其常务委员会立法条例](原文/保山市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895) | 55 | [第 6 条 · 义务](行为规范001.lean#L19) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 21 条 · 过半数](条文补录101.lean#L13) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [第 33 条 · 条件义务](条文补录401.lean#L15) · [第 34 条 · 过半数](条文补录101.lean#L26) · [第 40 条 · 期限余量](数值规则.lean#L11) · [第 42 条 · 日数余量](条文补录001.lean#L27) · [第 43 条 · 日数余量](条文补录001.lean#L41) · [第 46 条 · 条件义务](条文补录401.lean#L28) · [第 47 条 · 数量下限](条文补录101.lean#L39) · [第 53 条 · 义务](行为规范001.lean#L23) · [第 54 条 · 义务](行为规范001.lean#L27) |
| [保山市养老服务促进条例](原文/保山市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70) | 47 | [第 2 条 · 地域和事项](条文补录301.lean#L83) · [第 9 条 · 分句条件义务](条文补录601.lean#L14) · [第 15 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 18 条 · 条件义务](条文补录401.lean#L41) · [第 20 条 · 义务](行为规范001.lean#L34) · [第 21 条 · 义务](行为规范001.lean#L38) · [第 22 条 · 义务](行为规范001.lean#L42) · [第 23 条 · 义务](行为规范001.lean#L46) · [第 31 条 · 义务](行为规范001.lean#L50) · [第 40 条 · 数量上限](条文补录101.lean#L51) · [第 41 条 · 阶段义务](条文补录501.lean#L41) · [第 43 条 · 义务](行为规范001.lean#L54) · [47](施行日期.lean#L1) |
| [保山市和顺古镇保护条例](原文/保山市和顺古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497) | 32 | [第 5 条 · 义务](行为规范001.lean#L61) · [第 6 条 · 分项义务](条文补录301.lean#L100) · [第 9 条 · 义务](行为规范001.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L69) · [第 12 条 · 义务](行为规范001.lean#L73) · [第 13 条 · 义务](行为规范001.lean#L77) · [第 14 条 · 义务](行为规范001.lean#L81) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 22 条 · 禁止行为](条文补录001.lean#L54) · [第 23 条 · 禁止行为](条文补录001.lean#L74) · [第 24 条 · 禁止行为](条文补录001.lean#L90) · [第 25 条 · 罚款区间](数值规则.lean#L24) · [第 26 条 · 罚款区间](条文补录001.lean#L106) · [第 27 条 · 罚款区间](条文补录001.lean#L125) · [第 28 条 · 罚款区间](条文补录001.lean#L140) · [第 31 条 · 义务](行为规范001.lean#L85) · [第 32 条 · 施行日](条文补录001.lean#L156) |
| [保山市城市环境卫生管理条例](原文/保山市城市环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e) | 38 | [第 6 条 · 义务](行为规范001.lean#L92) · [第 7 条 · 义务](行为规范001.lean#L96) · [第 11 条 · 阶段义务](条文补录501.lean#L54) · [第 12 条 · 分项义务](条文补录301.lean#L121) · [第 13 条 · 条件下的两项禁止](条文补录601.lean#L40) · [第 14 条 · 禁止行为](条文补录001.lean#L169) · [第 15 条 · 义务](行为规范001.lean#L100) · [第 24 条 · 罚款区间](条文补录001.lean#L188) · [第 25 条 · 罚款区间](条文补录001.lean#L201) · [第 26 条 · 罚款区间](条文补录001.lean#L214) · [第 27 条 · 罚款区间](条文补录001.lean#L231) · [第 28 条 · 罚款区间](条文补录001.lean#L244) · [第 29 条 · 罚款区间](数值规则.lean#L37) · [第 30 条 · 罚款区间](条文补录001.lean#L257) · [第 31 条 · 罚款区间](条文补录001.lean#L271) · [第 32 条 · 罚款区间](条文补录001.lean#L284) · [第 33 条 · 罚款区间](条文补录001.lean#L297) · [第 34 条 · 罚款区间](条文补录001.lean#L310) · [第 35 条 · 罚款区间](条文补录001.lean#L323) · [第 38 条 · 施行日](条文补录001.lean#L336) |
| [保山市文明行为促进条例](原文/保山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0) | 33 | [第 2 条 · 地域和事项](条文补录301.lean#L139) · [第 29 条 · 义务](行为规范001.lean#L107) · [第 33 条 · 施行日](条文补录001.lean#L349) |
| [保山市昌宁田园城市保护条例](原文/保山市昌宁田园城市保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429) | 32 | [第 10 条 · 普遍禁止](条文补录701.lean#L27) · [第 13 条 · 义务](行为规范001.lean#L114) · [第 17 条 · 义务](行为规范001.lean#L118) · [第 19 条 · 义务](行为规范001.lean#L122) · [第 21 条 · 禁止行为](条文补录001.lean#L362) · [第 22 条 · 禁止行为](条文补录001.lean#L384) · [第 26 条 · 罚款区间](条文补录001.lean#L401) · [第 27 条 · 罚款区间](条文补录001.lean#L423) · [第 28 条 · 罚款区间](数值规则.lean#L50) · [第 29 条 · 罚款区间](条文补录001.lean#L440) · [第 31 条 · 义务](行为规范001.lean#L126) |
| [保山市集中式饮用水水源地保护条例](原文/保山市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5) | 33 | [第 2 条 · 地域和事项](条文补录301.lean#L156) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 7 条 · 义务](行为规范001.lean#L133) · [第 16 条 · 普遍禁止](条文补录701.lean#L53) · [第 17 条 · 禁止行为](条文补录001.lean#L453) · [第 18 条 · 禁止行为](条文补录001.lean#L469) · [第 19 条 · 禁止行为](条文补录001.lean#L489) · [第 23 条 · 条件义务](条文补录401.lean#L54) · [第 29 条 · 义务](行为规范001.lean#L137) · [第 33 条 · 施行日](条文补录001.lean#L505) |
| [保山市龙陵松山战役战场遗址保护条例](原文/保山市龙陵松山战役战场遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3) | 20 | [第 6 条 · 义务](行为规范001.lean#L144) · [第 7 条 · 分项义务](条文补录301.lean#L173) · [第 10 条 · 禁止行为](条文补录001.lean#L518) · [第 14 条 · 罚款区间](条文补录001.lean#L541) · [第 15 条 · 罚款区间](条文补录001.lean#L559) · [第 16 条 · 罚款区间](条文补录001.lean#L574) · [第 17 条 · 罚款区间](数值规则.lean#L63) · [第 20 条 · 施行日](条文补录001.lean#L587) |
