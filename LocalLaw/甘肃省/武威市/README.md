# 武威市地方性法规

[返回甘肃省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 9 件合计 **393 条**，0 件条数待核。已开始 7 件，含 22 条规则和 4 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [武威市人民代表大会及其常务委员会立法程序规则](https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295)

按索引 2024-06-11 公布版本，2024-06-11 施行。

> 第四十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改、废止的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或电子邮件等方式向常务委员会法制工作机构提出，由法制工作机构负责收集、整理。

[第 44 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](武威市人民代表大会及其常务委员会立法程序规则.lean#L13)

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

### [武威市城市社会生活噪声污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f)

索引公布日 2026-08-05。

> 第二十三条　本条例自2026年8月15日起施行。

[第 23 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260815 day

theorem boundary : ¬ started 20260814 ∧ started 20260815 := by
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
| [武威市人民代表大会及其常务委员会立法程序规则](原文/武威市人民代表大会及其常务委员会立法程序规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295) | 87 | [44](武威市人民代表大会及其常务委员会立法程序规则.lean#L13) · [第 57 条 · 日数余量](条文补录001.lean#L14) · [第 66 条 · 日数余量](条文补录001.lean#L30) · [第 78 条 · 日数余量](条文补录001.lean#L48) |
| [武威市城市社会生活噪声污染防治条例](原文/武威市城市社会生活噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bffe9d4689f) | 23 | [23](施行日期.lean#L1) |
| [武威市城市绿化条例](原文/武威市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400) | 47 | [第 19 条 · 工作日数余量](条文补录001.lean#L61) · [第 27 条 · 工作日数余量](条文补录001.lean#L75) · [第 28 条 · 任一情形](条文补录001.lean#L97) · [第 29 条 · 期限余量](数值规则.lean#L11) · [第 31 条 · 日数余量](条文补录001.lean#L115) · [第 35 条 · 禁止行为](条文补录001.lean#L128) · [第 40 条 · 罚款区间](条文补录001.lean#L148) · [第 43 条 · 罚款区间](条文补录001.lean#L161) · [第 44 条 · 罚款区间](条文补录001.lean#L174) · [第 47 条 · 施行日](条文补录001.lean#L187) |
| [武威市大气污染防治条例](原文/武威市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947) | 64 | [第 57 条 · 罚款区间](条文补录001.lean#L200) · [第 58 条 · 罚款区间](条文补录001.lean#L213) · [第 59 条 · 罚款区间](条文补录001.lean#L226) · [第 60 条 · 罚款区间](条文补录001.lean#L239) · [第 61 条 · 罚款区间](条文补录001.lean#L252) · [第 62 条 · 罚款区间](数值规则.lean#L29) |
| [武威市献血条例](原文/武威市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399) | 23 | [第 23 条 · 施行日](条文补录001.lean#L265) |
| [武威市电动车管理条例](原文/武威市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978b19a58634d1) | 26 | [第 16 条 · 罚款区间](数值规则.lean#L42) · [第 21 条 · 禁止行为](条文补录001.lean#L278) · [第 26 条 · 施行日](条文补录001.lean#L299) |
| [武威市防沙治沙条例](原文/武威市防沙治沙条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06696b6d419c5) | 42 | [第 36 条 · 任一情形](条文补录001.lean#L312) |
| [武威市文明行为促进条例](原文/武威市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06699da4d294a) | 32 | — |
| [武威市节约用水条例](原文/武威市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a066984f8119cc) | 49 | — |
