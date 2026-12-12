# 庆阳市地方性法规

[返回甘肃省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **8 件**。其中 7 件合计 **360 条**，1 件条数待核。已开始 7 件，含 41 条规则和 3 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [庆阳市人民代表大会及其常务委员会立法程序规则](https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8)

按索引 2024-08-13 公布版本，2024-09-01 施行。

> 第三十九条　列入市人民代表大会常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及起草、修改、废止的说明等向社会公布，征求意见，但经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或电子邮件等方式向常务委员会法制工作机构提出，由法制工作机构负责收集、整理。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](庆阳市人民代表大会及其常务委员会立法程序规则.lean#L13)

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

### [庆阳市董志塬保护条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838)

索引公布日 2025-08-20。

> 第四十六条　本条例自2025年12月1日起施行。

[第 46 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251201 day

theorem boundary : ¬ started 20251130 ∧ started 20251201 := by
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
| [庆阳市人民代表大会及其常务委员会立法程序规则](原文/庆阳市人民代表大会及其常务委员会立法程序规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8) | 67 | [39](庆阳市人民代表大会及其常务委员会立法程序规则.lean#L13) · [第 49 条 · 日数余量](条文补录001.lean#L14) · [第 57 条 · 日数余量](条文补录001.lean#L27) |
| [庆阳市农村住房建设管理条例](原文/庆阳市农村住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904) | 43 | [第 14 条 · 禁止行为](条文补录001.lean#L45) · [第 17 条 · 工作日数余量](条文补录001.lean#L61) · [第 18 条 · 任一情形](条文补录001.lean#L75) · [第 25 条 · 期限余量](数值规则.lean#L11) · [第 26 条 · 工作日数余量](条文补录001.lean#L94) · [第 38 条 · 罚款区间](条文补录001.lean#L108) · [第 39 条 · 罚款区间](条文补录001.lean#L121) · [第 40 条 · 罚款区间](条文补录001.lean#L134) · [第 43 条 · 施行日](条文补录001.lean#L147) |
| [庆阳市机动车停车设施规划建设和停放管理条例](原文/庆阳市机动车停车设施规划建设和停放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907) | 49 | [第 32 条 · 任一情形](条文补录001.lean#L160) · [第 39 条 · 罚款区间](数值规则.lean#L25) · [第 40 条 · 罚款区间](条文补录001.lean#L178) · [第 42 条 · 罚款区间](条文补录001.lean#L192) · [第 43 条 · 罚款区间](条文补录001.lean#L207) · [第 44 条 · 罚款区间](条文补录001.lean#L220) · [第 45 条 · 罚款区间](条文补录001.lean#L235) · [第 46 条 · 罚款区间](条文补录001.lean#L248) |
| [庆阳市燃气管理条例](原文/庆阳市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f) | 56 | [第 6 条 · 日数余量](条文补录001.lean#L261) · [第 16 条 · 禁止行为](条文补录001.lean#L276) · [第 26 条 · 禁止行为](条文补录001.lean#L298) · [第 28 条 · 期限余量](数值规则.lean#L38) · [第 30 条 · 工作日数余量](条文补录001.lean#L318) · [第 48 条 · 工作日数余量](条文补录001.lean#L334) · [第 50 条 · 罚款区间](条文补录001.lean#L349) · [第 51 条 · 罚款区间](条文补录001.lean#L363) · [第 52 条 · 罚款区间](条文补录001.lean#L376) |
| [庆阳市物业管理条例](原文/庆阳市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148) | 82 | [第 13 条 · 日数余量](条文补录001.lean#L391) · [第 15 条 · 日数余量](条文补录001.lean#L405) · [第 16 条 · 日数余量](条文补录001.lean#L420) · [第 22 条 · 日数余量](条文补录001.lean#L442) · [第 23 条 · 期限余量](数值规则.lean#L52) · [第 27 条 · 日数余量](条文补录001.lean#L465) · [第 30 条 · 日数余量](条文补录001.lean#L478) · [第 38 条 · 日数余量](条文补录001.lean#L493) · [第 77 条 · 罚款区间](条文补录001.lean#L508) · [第 78 条 · 罚款区间](条文补录001.lean#L521) |
| [庆阳市禁牧条例](原文/庆阳市禁牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21) | 17 | [第 11 条 · 禁止行为](条文补录001.lean#L534) · [第 17 条 · 施行日](条文补录001.lean#L550) |
| [庆阳市董志塬保护条例](原文/庆阳市董志塬保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838) | 46 | [第 41 条 · 罚款区间](条文补录001.lean#L563) · [第 42 条 · 罚款区间](条文补录001.lean#L576) · [46](施行日期.lean#L1) |
| [庆阳市烟花爆竹燃放管理条例](原文/庆阳市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35433017c16cf739031f4) | 待核 | — |
