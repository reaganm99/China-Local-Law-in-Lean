# 雅安市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **373 条**，0 件条数待核。已开始 11 件，含 21 条规则和 8 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [雅安市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b)

按索引 2024-12-10 公布版本，2024-12-10 施行。

> 第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 50 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](雅安市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [雅安市电动车停放充电消防安全管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b8a6c1b35f3)

索引公布日 2025-12-01。

> 第十三条　本规定自2026年1月1日起施行。

[第 13 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [雅安市人民代表大会及其常务委员会立法条例](原文/雅安市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b) | 75 | [50](雅安市人民代表大会及其常务委员会立法条例.lean#L13) · [第 57 条 · 日数余量](条文补录001.lean#L14) · [第 66 条 · 日数余量](条文补录001.lean#L28) · [第 69 条 · 日数余量](条文补录001.lean#L42) |
| [雅安市农村生活垃圾分类处理若干规定](原文/雅安市农村生活垃圾分类处理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a) | 19 | [第 16 条 · 罚款区间](数值规则.lean#L11) |
| [雅安市城区公共停车场管理若干规定](原文/雅安市城区公共停车场管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca56c3102049a) | 23 | [第 12 条 · 任一情形](条文补录001.lean#L55) · [第 20 条 · 禁止行为](条文补录001.lean#L73) · [第 21 条 · 罚款区间](数值规则.lean#L24) · [第 23 条 · 施行日](条文补录001.lean#L89) |
| [雅安市文明行为促进条例](原文/雅安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda878fb21dba) | 32 | [第 32 条 · 施行日](条文补录001.lean#L102) |
| [雅安市新村聚居点管理条例](原文/雅安市新村聚居点管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8) | 44 | [第 11 条 · 期限余量](数值规则.lean#L37) · [第 13 条 · 任一情形](条文补录001.lean#L115) · [第 24 条 · 禁止行为](条文补录001.lean#L132) · [第 44 条 · 施行日](条文补录001.lean#L149) |
| [雅安市村级河（湖）长制条例](原文/雅安市村级河（湖）长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393) | 29 | [第 22 条 · 期限余量](数值规则.lean#L52) · [第 29 条 · 施行日](条文补录001.lean#L162) |
| [雅安市电动车停放充电消防安全管理若干规定](原文/雅安市电动车停放充电消防安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b8a6c1b35f3) | 13 | [第 12 条 · 罚款区间](条文补录001.lean#L175) · [13](施行日期.lean#L1) |
| [雅安市绿色（有机）农产品基地保护若干规定](原文/雅安市绿色（有机）农产品基地保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd7620d393f) | 26 | [第 10 条 · 禁止行为](条文补录001.lean#L189) · [第 26 条 · 施行日](条文补录001.lean#L206) |
| [雅安市自然灾害应急避险若干规定](原文/雅安市自然灾害应急避险若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff) | 19 | [第 19 条 · 施行日](条文补录001.lean#L219) |
| [雅安市蒙顶山茶文化保护条例](原文/雅安市蒙顶山茶文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601940705f17a35ad) | 30 | [第 17 条 · 禁止行为](条文补录001.lean#L232) · [第 27 条 · 罚款区间](条文补录001.lean#L248) · [第 28 条 · 罚款区间](数值规则.lean#L66) · [第 30 条 · 施行日](条文补录001.lean#L263) |
| [雅安市青衣江流域水环境保护条例](原文/雅安市青衣江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324) | 63 | [第 57 条 · 罚款区间](条文补录001.lean#L276) · [第 59 条 · 罚款区间](条文补录001.lean#L290) · [第 60 条 · 罚款区间](数值规则.lean#L79) · [第 61 条 · 罚款区间](条文补录001.lean#L303) |
