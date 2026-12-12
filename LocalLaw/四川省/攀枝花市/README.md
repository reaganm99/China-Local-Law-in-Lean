# 攀枝花市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 9 件合计 **389 条**，0 件条数待核。已开始 7 件，含 24 条规则和 5 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [攀枝花市地方立法条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de)

按索引 2016-10-11 公布版本，2016-10-11 施行。

> 第四十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 40 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](攀枝花市地方立法条例.lean#L13)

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

### [四川攀枝花苏铁国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a)

索引公布日 2024-08-01。

> 第二十七条　本条例自2024年10月1日起施行。

[第 27 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20241001 day

theorem boundary : ¬ started 20240930 ∧ started 20241001 := by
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
| [攀枝花市地方立法条例](原文/攀枝花市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de) | 61 | [40](攀枝花市地方立法条例.lean#L13) · [第 46 条 · 日数余量](条文补录001.lean#L14) · [第 56 条 · 日数余量](条文补录001.lean#L29) |
| [四川攀枝花苏铁国家级自然保护区条例](原文/四川攀枝花苏铁国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a) | 27 | [27](施行日期.lean#L1) |
| [攀枝花市城市市容和环境卫生管理条例](原文/攀枝花市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16) | 47 | [第 24 条 · 禁止行为](条文补录001.lean#L43) · [第 43 条 · 罚款区间](条文补录001.lean#L64) · [第 44 条 · 罚款区间](条文补录001.lean#L87) · [第 45 条 · 罚款区间](数值规则.lean#L11) |
| [攀枝花市城市绿化条例](原文/攀枝花市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a) | 36 | [第 16 条 · 日数余量](条文补录001.lean#L102) · [第 25 条 · 任一情形](条文补录001.lean#L117) · [第 26 条 · 禁止行为](条文补录001.lean#L133) · [第 27 条 · 罚款区间](条文补录001.lean#L158) · [第 29 条 · 罚款区间](数值规则.lean#L24) · [第 32 条 · 罚款区间](条文补录001.lean#L171) · [第 36 条 · 施行日](条文补录001.lean#L188) |
| [攀枝花市安宁河流域保护条例](原文/攀枝花市安宁河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19) | 70 | [第 69 条 · 罚款区间](数值规则.lean#L37) · [第 70 条 · 施行日](条文补录001.lean#L201) |
| [攀枝花市森林草原防灭火条例](原文/攀枝花市森林草原防灭火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149) | 50 | [第 33 条 · 禁止行为](条文补录001.lean#L214) · [第 46 条 · 罚款区间](条文补录001.lean#L233) · [第 47 条 · 罚款区间](条文补录001.lean#L246) · [第 48 条 · 罚款区间](数值规则.lean#L50) · [第 50 条 · 施行日](条文补录001.lean#L259) |
| [攀枝花市观音岩引水工程管理规定](原文/攀枝花市观音岩引水工程管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895) | 29 | [第 21 条 · 罚款区间](条文补录001.lean#L272) · [第 22 条 · 罚款区间](数值规则.lean#L63) · [第 23 条 · 罚款区间](条文补录001.lean#L287) · [第 24 条 · 罚款区间](条文补录001.lean#L302) · [第 25 条 · 罚款区间](条文补录001.lean#L317) · [第 26 条 · 罚款区间](条文补录001.lean#L332) · [第 29 条 · 施行日](条文补录001.lean#L347) |
| [攀枝花市噪声污染防治条例](原文/攀枝花市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2) | 28 | — |
| [攀枝花市文明行为促进条例](原文/攀枝花市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0) | 41 | — |
