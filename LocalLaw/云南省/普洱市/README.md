# 普洱市地方性法规

[返回云南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 9 件合计 **323 条**，0 件条数待核。已开始 9 件，含 74 条规则和 8 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [普洱市古茶树资源保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9)

2018年4月3日公布，2018年7月1日施行。

> 第十五条　单位或者个人在古茶树资源保护范围内依法建设建筑物、构筑物或者其他工程，在进行项目规划、设计、施工时，应当对古茶树资源采取避让或者保护措施。

[第 15 条 · 全条 · 查看 Lean 形式化](普洱市古茶树资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
structure Measures where
  avoidance : Bool
  protection : Bool

def takesMeasure (measures : Measures) : Bool :=
  measures.avoidance || measures.protection

/-- 输入为在保护范围内依法建设的项目，各阶段分别判断。 -/
def meetsArticleFifteen (planning design construction : Measures) : Bool :=
  takesMeasure planning && takesMeasure design && takesMeasure construction

theorem missingDesignMeasuresFails (planning construction : Measures) :
    meetsArticleFifteen planning ⟨false, false⟩ construction = false := by
  simp [meetsArticleFifteen, takesMeasure]

example : meetsArticleFifteen ⟨true, false⟩ ⟨false, true⟩ ⟨true, true⟩ = true := by decide
example : meetsArticleFifteen ⟨true, true⟩ ⟨false, false⟩ ⟨true, true⟩ = false := by decide
```

</details>

### [普洱市茶马古道文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee)

索引公布日 2025-12-01。

> 第十九条　本条例自2026年3月1日起施行。

[第 19 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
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
| [普洱市古茶树资源保护条例](原文/普洱市古茶树资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9) | 30 | [第 12 条 · 义务](行为规范001.lean#L58) · [第 13 条 · 义务](行为规范001.lean#L62) · [15](普洱市古茶树资源保护条例.lean#L11) · [第 16 条 · 禁止行为](条文补录001.lean#L55) · [第 26 条 · 罚款区间](条文补录001.lean#L75) · [第 27 条 · 罚款区间](条文补录001.lean#L88) · [第 30 条 · 施行日](条文补录001.lean#L106) |
| [普洱市人民代表大会及其常务委员会立法条例](原文/普洱市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04) | 60 | [第 7 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L16) · [第 27 条 · 过半数](条文补录101.lean#L13) · [第 35 条 · 工作日数余量](条文补录001.lean#L14) · [第 39 条 · 义务](行为规范001.lean#L20) · [第 42 条 · 过半数](条文补录101.lean#L26) · [第 43 条 · 期限余量](数值规则.lean#L11) · [第 44 条 · 日数余量](条文补录001.lean#L27) · [第 45 条 · 数量下限](条文补录101.lean#L41) · [第 53 条 · 数量下限](条文补录101.lean#L54) · [第 54 条 · 义务](行为规范001.lean#L24) · [第 57 条 · 义务](行为规范001.lean#L28) · [第 59 条 · 义务](行为规范001.lean#L32) |
| [普洱市养老服务促进条例](原文/普洱市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011) | 47 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 12 条 · 禁止](行为规范001.lean#L39) · [第 16 条 · 义务](行为规范001.lean#L43) · [第 19 条 · 义务](行为规范001.lean#L47) · [第 21 条 · 义务](行为规范001.lean#L51) · [第 47 条 · 施行日](条文补录001.lean#L42) |
| [普洱市思茅城区河道管理条例](原文/普洱市思茅城区河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815) | 21 | [第 8 条 · 义务](行为规范001.lean#L69) · [第 9 条 · 义务](行为规范001.lean#L73) · [第 10 条 · 义务](行为规范001.lean#L77) · [第 11 条 · 义务](行为规范001.lean#L81) · [第 12 条 · 义务](行为规范001.lean#L85) · [第 15 条 · 义务](行为规范001.lean#L89) · [第 16 条 · 义务](行为规范001.lean#L93) · [第 17 条 · 禁止行为](条文补录001.lean#L119) · [第 18 条 · 罚款区间](数值规则.lean#L26) · [第 21 条 · 施行日](条文补录001.lean#L139) |
| [普洱市文明行为促进条例](原文/普洱市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb) | 38 | [第 7 条 · 义务](行为规范001.lean#L100) · [第 8 条 · 义务](行为规范001.lean#L104) · [第 15 条 · 义务](行为规范001.lean#L108) · [第 16 条 · 义务](行为规范001.lean#L112) · [第 38 条 · 施行日](条文补录001.lean#L152) |
| [普洱市景迈山古茶林文化景观保护条例](原文/普洱市景迈山古茶林文化景观保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4) | 30 | [第 5 条 · 义务](行为规范001.lean#L119) · [第 7 条 · 分项义务](条文补录301.lean#L31) · [第 11 条 · 义务](行为规范001.lean#L123) · [第 12 条 · 义务](行为规范001.lean#L127) · [第 13 条 · 义务](行为规范001.lean#L131) · [第 14 条 · 禁止行为](条文补录001.lean#L165) · [第 15 条 · 禁止行为](条文补录001.lean#L187) · [第 20 条 · 义务](行为规范001.lean#L135) · [第 21 条 · 义务](行为规范001.lean#L139) · [第 22 条 · 义务](行为规范001.lean#L143) · [第 25 条 · 义务](行为规范001.lean#L147) · [第 27 条 · 罚款区间](数值规则.lean#L42) · [第 30 条 · 施行日](条文补录001.lean#L204) |
| [普洱市河道采砂管理条例](原文/普洱市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637) | 35 | [第 9 条 · 分项义务](条文补录301.lean#L52) · [第 12 条 · 义务](行为规范001.lean#L154) · [第 16 条 · 分项义务](条文补录301.lean#L78) · [第 20 条 · 列举情形之一](条文补录301.lean#L100) · [第 21 条 · 禁止行为](条文补录001.lean#L217) · [第 23 条 · 义务](行为规范001.lean#L158) · [第 27 条 · 禁止行为](条文补录001.lean#L233) · [第 28 条 · 罚款区间](数值规则.lean#L60) · [第 29 条 · 罚款区间](条文补录001.lean#L250) · [第 31 条 · 罚款区间](条文补录001.lean#L264) · [第 32 条 · 罚款区间](条文补录001.lean#L279) · [第 35 条 · 施行日](条文补录001.lean#L293) |
| [普洱市物业管理条例](原文/普洱市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7) | 43 | [第 2 条 · 地域和事项](条文补录301.lean#L120) · [第 7 条 · 分项义务](条文补录301.lean#L138) · [第 8 条 · 义务](行为规范001.lean#L165) · [第 12 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 15 条 · 列举情形之一](条文补录301.lean#L161) · [第 16 条 · 期限余量](数值规则.lean#L73) · [第 18 条 · 数量上限](条文补录101.lean#L65) · [第 32 条 · 数量上限](条文补录101.lean#L77) · [第 41 条 · 罚款上限](条文补录101.lean#L90) · [第 43 条 · 施行日](条文补录001.lean#L306) |
| [普洱市茶马古道文化遗产保护条例](原文/普洱市茶马古道文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee) | 19 | [第 2 条 · 地域和事项](条文补录301.lean#L182) · [第 8 条 · 数量下限](条文补录101.lean#L101) · [第 9 条 · 义务](行为规范001.lean#L172) · [第 10 条 · 分项义务](条文补录301.lean#L200) · [第 17 条 · 罚款区间](条文补录001.lean#L319) · [19](施行日期.lean#L1) |
