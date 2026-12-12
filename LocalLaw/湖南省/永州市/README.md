# 永州市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **413 条**，0 件条数待核。已开始 16 件，含 45 条规则和 9 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [永州市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20)

按索引 2025-12-25 公布版本，2026-02-01 施行。

> 第三十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 32 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](永州市人民代表大会及其常务委员会立法条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [永州市舜帝陵保护规定](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93)

索引公布日 2026-06-17。

> 第十七条　本规定自2026年10月1日起施行。

[第 17 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [永州市人民代表大会及其常务委员会立法条例](原文/永州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20) | 50 | [32](永州市人民代表大会及其常务委员会立法条例.lean#L13) · [第 41 条 · 日数余量](条文补录001.lean#L67) |
| [永州市乡村房屋建设管理条例](原文/永州市乡村房屋建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8) | 29 | [第 13 条 · 任一情形](条文补录001.lean#L14) · [第 23 条 · 罚款区间](数值规则.lean#L11) · [第 24 条 · 任一情形](条文补录001.lean#L36) · [第 29 条 · 施行日](条文补录001.lean#L54) |
| [永州市候鸟保护若干规定](原文/永州市候鸟保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019449cbd2d90ff3) | 11 | [第 7 条 · 禁止行为](条文补录001.lean#L81) · [第 10 条 · 罚款区间](数值规则.lean#L26) · [第 11 条 · 施行日](条文补录001.lean#L102) |
| [永州市公园广场管理条例](原文/永州市公园广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472) | 30 | [第 18 条 · 禁止行为](条文补录001.lean#L115) · [第 20 条 · 罚款区间](条文补录001.lean#L134) · [第 21 条 · 罚款区间](条文补录001.lean#L147) · [第 22 条 · 罚款区间](条文补录001.lean#L160) · [第 24 条 · 罚款区间](数值规则.lean#L40) · [第 25 条 · 罚款区间](条文补录001.lean#L173) · [第 27 条 · 任一情形](条文补录001.lean#L186) |
| [永州市历史文化名城名镇名村保护条例](原文/永州市历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692801f2016928f18183024d) | 36 | [第 36 条 · 施行日](条文补录001.lean#L205) |
| [永州市古树名木保护条例](原文/永州市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a786a1b42644) | 28 | [第 8 条 · 工作日数余量](条文补录001.lean#L218) · [第 10 条 · 工作日数余量](条文补录001.lean#L241) · [第 14 条 · 期限余量](数值规则.lean#L53) · [第 18 条 · 罚款区间](条文补录001.lean#L256) · [第 21 条 · 罚款区间](条文补录001.lean#L269) · [第 25 条 · 任一情形](条文补录001.lean#L282) · [第 28 条 · 施行日](条文补录001.lean#L299) |
| [永州市城乡农贸市场管理条例](原文/永州市城乡农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796) | 30 | [第 10 条 · 全部条件](条文补录001.lean#L312) · [第 25 条 · 罚款区间](数值规则.lean#L68) · [第 26 条 · 罚款区间](条文补录001.lean#L329) · [第 27 条 · 罚款区间](条文补录001.lean#L347) |
| [永州市城市市容和环境卫生管理条例](原文/永州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ffa04473) | 41 | [第 24 条 · 禁止行为](条文补录001.lean#L364) · [第 35 条 · 任一情形](条文补录001.lean#L385) · [第 36 条 · 罚款区间](条文补录001.lean#L402) · [第 37 条 · 罚款区间](数值规则.lean#L85) · [第 38 条 · 罚款区间](条文补录001.lean#L423) · [第 39 条 · 罚款区间](条文补录001.lean#L436) |
| [永州市摩崖石刻保护规定](原文/永州市摩崖石刻保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190821d70ec401d) | 11 | [第 7 条 · 禁止行为](条文补录001.lean#L449) · [第 9 条 · 罚款区间](数值规则.lean#L98) · [第 11 条 · 施行日](条文补录001.lean#L468) |
| [永州市文明行为促进条例](原文/永州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6) | 42 | [第 36 条 · 罚款区间](条文补录001.lean#L481) · [第 37 条 · 罚款区间](条文补录001.lean#L495) · [第 38 条 · 罚款区间](数值规则.lean#L115) · [第 42 条 · 施行日](条文补录001.lean#L509) |
| [永州市森林火源管理若干规定](原文/永州市森林火源管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcf6f5a0572a) | 11 | [第 10 条 · 罚款区间](数值规则.lean#L128) |
| [永州市生活垃圾分类管理条例](原文/永州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4) | 34 | [第 27 条 · 罚款区间](数值规则.lean#L141) · [第 28 条 · 罚款区间](条文补录001.lean#L522) · [第 29 条 · 任一情形](条文补录001.lean#L535) · [第 30 条 · 罚款区间](条文补录001.lean#L550) |
| [永州市电动自行车消防安全管理规定](原文/永州市电动自行车消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9625fe0a456c) | 14 | [第 10 条 · 罚款区间](数值规则.lean#L154) · [第 14 条 · 施行日](条文补录001.lean#L563) |
| [永州市网格化服务管理规定](原文/永州市网格化服务管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626) | 14 | [第 8 条 · 禁止行为](条文补录001.lean#L576) · [第 14 条 · 施行日](条文补录001.lean#L594) |
| [永州市舜帝陵保护规定](原文/永州市舜帝陵保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f115fda081b93) | 17 | [17](施行日期.lean#L1) |
| [永州市饮用水水源地保护规定](原文/永州市饮用水水源地保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7ffce7530) | 15 | [第 9 条 · 禁止行为](条文补录001.lean#L607) · [第 11 条 · 罚款区间](数值规则.lean#L169) · [第 12 条 · 罚款区间](条文补录001.lean#L626) |
