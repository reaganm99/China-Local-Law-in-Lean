# 平凉市地方性法规

[返回甘肃省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 10 件合计 **401 条**，0 件条数待核。已开始 10 件，含 45 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [平凉市地方立法条例](https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5)

按索引 2024-08-01 公布版本，2024-09-01 施行。

> 第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。

[第 32 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](平凉市地方立法条例.lean#L13)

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

### [平凉市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2)

索引公布日 2025-08-05。

> 第四十三条　本条例自2025年10月1日起施行。

[第 43 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251001 day

theorem boundary : ¬ started 20250930 ∧ started 20251001 := by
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
| [平凉市地方立法条例](原文/平凉市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5) | 69 | [32](平凉市地方立法条例.lean#L13) · [第 63 条 · 日数余量](条文补录001.lean#L256) · [第 64 条 · 日数余量](条文补录001.lean#L269) · [第 65 条 · 任一情形](条文补录001.lean#L282) |
| [平凉市养犬管理条例](原文/平凉市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111) | 50 | [第 19 条 · 日数余量](条文补录001.lean#L14) · [第 22 条 · 工作日数余量](条文补录001.lean#L27) · [第 26 条 · 期限余量](数值规则.lean#L11) · [第 27 条 · 日数余量](条文补录001.lean#L42) · [第 28 条 · 日数余量](条文补录001.lean#L58) · [第 41 条 · 日数余量](条文补录001.lean#L71) · [第 47 条 · 罚款区间](条文补录001.lean#L85) · [第 48 条 · 罚款区间](条文补录001.lean#L106) · [第 50 条 · 施行日](条文补录001.lean#L123) |
| [平凉市古树名木保护条例](原文/平凉市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c) | 42 | [第 26 条 · 禁止行为](条文补录001.lean#L136) · [第 31 条 · 期限余量](数值规则.lean#L24) · [第 33 条 · 罚款区间](条文补录001.lean#L154) · [第 34 条 · 罚款区间](条文补录001.lean#L168) · [第 35 条 · 罚款区间](条文补录001.lean#L181) · [第 36 条 · 罚款区间](条文补录001.lean#L194) · [第 37 条 · 罚款区间](条文补录001.lean#L211) · [第 38 条 · 罚款区间](条文补录001.lean#L228) · [第 42 条 · 施行日](条文补录001.lean#L243) |
| [平凉市扬尘污染防治条例](原文/平凉市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6) | 39 | [第 30 条 · 罚款区间](条文补录001.lean#L299) · [第 31 条 · 罚款区间](条文补录001.lean#L312) · [第 32 条 · 罚款区间](条文补录001.lean#L327) · [第 33 条 · 罚款区间](数值规则.lean#L38) · [第 34 条 · 罚款区间](条文补录001.lean#L340) · [第 35 条 · 罚款区间](条文补录001.lean#L353) · [第 36 条 · 罚款区间](条文补录001.lean#L366) |
| [平凉市文明行为促进条例](原文/平凉市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42) | 29 | [第 29 条 · 施行日](条文补录001.lean#L379) |
| [平凉市机动车停车条例](原文/平凉市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2) | 43 | [第 23 条 · 日数余量](条文补录001.lean#L392) · [第 39 条 · 罚款区间](条文补录001.lean#L405) · [43](施行日期.lean#L1) |
| [平凉市海绵城市建设管理条例](原文/平凉市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666) | 33 | [第 29 条 · 罚款区间](条文补录001.lean#L418) · [第 30 条 · 罚款区间](数值规则.lean#L51) · [第 33 条 · 施行日](条文补录001.lean#L431) |
| [平凉市烟花爆竹燃放管理规定](原文/平凉市烟花爆竹燃放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168598177d50e57) | 17 | [第 15 条 · 罚款区间](数值规则.lean#L64) · [第 17 条 · 施行日](条文补录001.lean#L444) |
| [平凉市物业管理条例](原文/平凉市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25) | 41 | [第 15 条 · 期限余量](数值规则.lean#L84) · [第 22 条 · 禁止行为](条文补录001.lean#L457) · [第 37 条 · 罚款区间](条文补录001.lean#L481) · [第 38 条 · 罚款区间](条文补录001.lean#L494) |
| [平凉市饮用水水源地保护条例](原文/平凉市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244) | 38 | [第 26 条 · 罚款区间](条文补录001.lean#L508) · [第 28 条 · 罚款区间](条文补录001.lean#L521) · [第 29 条 · 罚款区间](数值规则.lean#L97) · [第 30 条 · 罚款区间](条文补录001.lean#L534) · [第 31 条 · 罚款区间](条文补录001.lean#L547) · [第 33 条 · 罚款区间](条文补录001.lean#L560) · [第 34 条 · 罚款区间](条文补录001.lean#L574) · [第 35 条 · 罚款区间](条文补录001.lean#L587) · [第 36 条 · 罚款区间](条文补录001.lean#L603) · [第 38 条 · 施行日](条文补录001.lean#L616) |
