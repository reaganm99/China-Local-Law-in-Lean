# 巴彦淖尔市地方性法规

[返回内蒙古自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 10 件合计 **408 条**，0 件条数待核。已开始 9 件，含 41 条规则和 2 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [巴彦淖尔市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf)

按索引 2024-06-11 公布版本，2024-06-11 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](巴彦淖尔市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [巴彦淖尔市农田灌溉用水管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59)

索引公布日 2025-08-07。

> 第二十八条　本条例自2026年1月1日起施行。

[第 28 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [巴彦淖尔市人民代表大会及其常务委员会立法条例](原文/巴彦淖尔市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf) | 70 | [39](巴彦淖尔市人民代表大会及其常务委员会立法条例.lean#L13) · [第 48 条 · 日数余量](条文补录001.lean#L14) |
| [巴彦淖尔市农田灌溉用水管理条例](原文/巴彦淖尔市农田灌溉用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59) | 28 | [28](施行日期.lean#L1) |
| [巴彦淖尔市农药污染防治条例](原文/巴彦淖尔市农药污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf) | 43 | [第 7 条 · 期限余量](数值规则.lean#L11) · [第 36 条 · 罚款区间](条文补录001.lean#L28) · [第 37 条 · 罚款区间](条文补录001.lean#L41) · [第 38 条 · 罚款区间](条文补录001.lean#L56) · [第 39 条 · 罚款区间](条文补录001.lean#L69) · [第 40 条 · 罚款区间](条文补录001.lean#L82) |
| [巴彦淖尔市城市养犬管理条例](原文/巴彦淖尔市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018543e56f9034b9) | 25 | [第 9 条 · 日数余量](条文补录001.lean#L95) · [第 11 条 · 日数余量](条文补录001.lean#L112) · [第 21 条 · 罚款区间](数值规则.lean#L24) · [第 25 条 · 施行日](条文补录001.lean#L126) |
| [巴彦淖尔市城市客运交通管理条例](原文/巴彦淖尔市城市客运交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be) | 50 | [第 9 条 · 全部条件](条文补录001.lean#L139) · [第 23 条 · 全部条件](条文补录001.lean#L158) · [第 25 条 · 全部条件](条文补录001.lean#L177) · [第 27 条 · 全部条件](条文补录001.lean#L196) · [第 28 条 · 日数余量](条文补录001.lean#L212) · [第 35 条 · 任一情形](条文补录001.lean#L226) · [第 36 条 · 任一情形](条文补录001.lean#L244) · [第 40 条 · 工作日数余量](条文补录001.lean#L263) · [第 43 条 · 任一情形](条文补录001.lean#L278) · [第 46 条 · 罚款区间](数值规则.lean#L37) · [第 47 条 · 罚款区间](条文补录001.lean#L295) · [第 48 条 · 任一情形](条文补录001.lean#L308) |
| [巴彦淖尔市城市市容和环境卫生管理条例](原文/巴彦淖尔市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ef4ec02f135a) | 49 | [第 21 条 · 禁止行为](条文补录001.lean#L325) · [第 35 条 · 罚款区间](条文补录001.lean#L344) · [第 36 条 · 罚款区间](条文补录001.lean#L357) · [第 37 条 · 罚款区间](条文补录001.lean#L373) · [第 38 条 · 罚款区间](条文补录001.lean#L388) · [第 39 条 · 罚款区间](条文补录001.lean#L402) · [第 40 条 · 任一情形](条文补录001.lean#L416) · [第 41 条 · 罚款区间](条文补录001.lean#L437) · [第 42 条 · 任一情形](条文补录001.lean#L455) · [第 43 条 · 罚款区间](条文补录001.lean#L470) · [第 44 条 · 罚款区间](条文补录001.lean#L484) · [第 45 条 · 罚款区间](数值规则.lean#L50) |
| [巴彦淖尔市河套灌区水利工程保护条例](原文/巴彦淖尔市河套灌区水利工程保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9) | 33 | [第 23 条 · 禁止行为](条文补录001.lean#L498) · [第 28 条 · 罚款区间](数值规则.lean#L63) · [第 30 条 · 罚款区间](条文补录001.lean#L514) |
| [巴彦淖尔市阴山岩画保护条例](原文/巴彦淖尔市阴山岩画保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea01814c8908686105) | 18 | [第 10 条 · 禁止行为](条文补录001.lean#L527) |
| [巴彦淖尔市集中式饮用水水源保护条例](原文/巴彦淖尔市集中式饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L76) · [第 34 条 · 罚款区间](条文补录001.lean#L546) |
| [巴彦淖尔市乌梁素海流域生态保护条例](原文/巴彦淖尔市乌梁素海流域生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1) | 56 | — |
