# 定西市地方性法规

[返回甘肃省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **8 件**。其中 8 件合计 **274 条**，0 件条数待核。已开始 8 件，含 33 条规则和 6 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [定西市人民代表大会及其常务委员会立法程序规则](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a)

按索引 2024-12-06 公布版本，2024-12-06 施行。

> 第四十条　列入市人民代表大会常务委员会会议议程的法规案，市人民代表大会法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面意见。听取意见可以采取座谈会、论证会、听证会等多种形式。并将法规草案发送有关单位和市人民代表大会常务委员会立法顾问、有关专家、基层立法联系点征求意见。
> 列入市人民代表大会常务委员会会议议程的法规案，应当在市人民代表大会常务委员会会议后将法规草案向社会公布，征求意见，但是经市人民代表大会常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。市人民代表大会常务委员会法制工作机构负责意见的收集、整理。

[第 40 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](定西市人民代表大会及其常务委员会立法程序规则.lean#L13)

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

### [定西市气象灾害防御若干规定](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0)

索引公布日 2026-10-08。

> 第二十条　本规定自2026年12月1日起施行。

[第 20 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [定西市人民代表大会及其常务委员会立法程序规则](原文/定西市人民代表大会及其常务委员会立法程序规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a) | 64 | [40](定西市人民代表大会及其常务委员会立法程序规则.lean#L13) · [第 59 条 · 日数余量](条文补录001.lean#L14) · [第 63 条 · 义务](行为规范001.lean#L12) |
| [定西市元明汪氏家族墓地保护条例](原文/定西市元明汪氏家族墓地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948) | 23 | [第 7 条 · 义务](行为规范001.lean#L19) · [第 8 条 · 义务](行为规范001.lean#L23) · [第 14 条 · 义务](行为规范001.lean#L27) · [第 23 条 · 施行日](条文补录001.lean#L27) |
| [定西市城镇供热用热条例](原文/定西市城镇供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9) | 30 | [第 15 条 · 义务](行为规范001.lean#L34) · [第 17 条 · 义务](行为规范001.lean#L38) · [第 25 条 · 罚款区间](数值规则.lean#L11) · [第 26 条 · 罚款区间](条文补录001.lean#L40) · [第 27 条 · 罚款区间](条文补录001.lean#L58) · [第 30 条 · 施行日](条文补录001.lean#L77) |
| [定西市岷县当归产业保护发展条例](原文/定西市岷县当归产业保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af) | 24 | [第 5 条 · 义务](行为规范001.lean#L45) · [第 12 条 · 义务](行为规范001.lean#L49) · [第 24 条 · 施行日](条文补录001.lean#L90) |
| [定西市气象灾害防御若干规定](原文/定西市气象灾害防御若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0) | 20 | [20](施行日期.lean#L1) |
| [定西市物业管理条例](原文/定西市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff) | 51 | [第 3 条 · 义务](行为规范001.lean#L56) · [第 5 条 · 义务](行为规范001.lean#L60) · [第 10 条 · 义务](行为规范001.lean#L64) · [第 17 条 · 任一情形](条文补录001.lean#L103) · [第 18 条 · 禁止行为](条文补录001.lean#L120) · [第 19 条 · 义务](行为规范001.lean#L68) · [第 21 条 · 工作日数余量](条文补录001.lean#L140) · [第 22 条 · 日数余量](条文补录001.lean#L155) · [第 28 条 · 期限余量](数值规则.lean#L31) · [第 29 条 · 义务](行为规范001.lean#L72) · [第 35 条 · 义务](行为规范001.lean#L76) · [第 37 条 · 日数余量](条文补录001.lean#L169) · [第 41 条 · 工作日数余量](条文补录001.lean#L182) · [第 45 条 · 罚款区间](条文补录001.lean#L200) · [第 46 条 · 罚款区间](条文补录001.lean#L213) · [第 47 条 · 罚款区间](条文补录001.lean#L226) |
| [定西市红色资源保护传承条例](原文/定西市红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75) | 34 | [第 19 条 · 义务](行为规范001.lean#L83) · [第 20 条 · 义务](行为规范001.lean#L87) · [第 34 条 · 施行日](条文补录001.lean#L240) |
| [定西市马家窑辛店寺洼遗址保护条例](原文/定西市马家窑辛店寺洼遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442) | 28 | [第 6 条 · 义务](行为规范001.lean#L94) · [第 22 条 · 义务](行为规范001.lean#L98) · [第 28 条 · 施行日](条文补录001.lean#L253) |
