# 酒泉市地方性法规

[返回甘肃省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 10 件合计 **417 条**，0 件条数待核。已开始 10 件，含 34 条规则和 3 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [酒泉市人民代表大会及其常务委员会立法程序规则](https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294)

按索引 2024-08-13 公布版本，2024-08-13 施行。

> 第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或电子邮件等方式提出，由常务委员会工作机构负责收集、整理。

[第 38 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](酒泉市人民代表大会及其常务委员会立法程序规则.lean#L13)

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

### [酒泉市农田防护林保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a)

索引公布日 2025-10-13。

> 第二十九条　本条例自2026年1月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [酒泉市人民代表大会及其常务委员会立法程序规则](原文/酒泉市人民代表大会及其常务委员会立法程序规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294) | 70 | [38](酒泉市人民代表大会及其常务委员会立法程序规则.lean#L13) · [第 58 条 · 日数余量](条文补录001.lean#L14) · [第 69 条 · 日数余量](条文补录001.lean#L27) |
| [酒泉市住宅物业管理条例](原文/酒泉市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e) | 43 | [第 12 条 · 全部条件](条文补录001.lean#L40) · [第 13 条 · 期限余量](数值规则.lean#L11) · [第 16 条 · 任一情形](条文补录001.lean#L60) · [第 24 条 · 日数余量](条文补录001.lean#L76) · [第 37 条 · 罚款区间](条文补录001.lean#L90) · [第 38 条 · 罚款区间](条文补录001.lean#L103) · [第 43 条 · 施行日](条文补录001.lean#L117) |
| [酒泉市农田防护林保护条例](原文/酒泉市农田防护林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a47a05da8779a) | 29 | [第 25 条 · 禁止行为](条文补录001.lean#L130) · [29](施行日期.lean#L1) |
| [酒泉市城市建筑垃圾管理条例](原文/酒泉市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34) | 43 | [第 12 条 · 工作日数余量](条文补录001.lean#L149) · [第 18 条 · 期限余量](数值规则.lean#L26) · [第 24 条 · 工作日数余量](条文补录001.lean#L168) · [第 40 条 · 罚款区间](条文补录001.lean#L186) |
| [酒泉市城市绿化管理条例](原文/酒泉市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7) | 43 | [第 28 条 · 期限余量](数值规则.lean#L43) · [第 29 条 · 任一情形](条文补录001.lean#L199) · [第 32 条 · 禁止行为](条文补录001.lean#L215) · [第 40 条 · 罚款区间](条文补录001.lean#L238) |
| [酒泉市扬尘污染防治条例](原文/酒泉市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a) | 35 | [第 28 条 · 罚款区间](条文补录001.lean#L252) · [第 29 条 · 罚款区间](数值规则.lean#L58) · [第 30 条 · 罚款区间](条文补录001.lean#L265) · [第 31 条 · 罚款区间](条文补录001.lean#L279) · [第 32 条 · 罚款区间](条文补录001.lean#L292) |
| [酒泉市文明行为促进条例](原文/酒泉市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293) | 32 | [第 32 条 · 施行日](条文补录001.lean#L305) |
| [酒泉市电动车管理条例](原文/酒泉市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c) | 49 | [第 17 条 · 期限余量](数值规则.lean#L71) · [第 43 条 · 罚款区间](条文补录001.lean#L318) |
| [酒泉市锁阳城遗址保护条例](原文/酒泉市锁阳城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4) | 28 | [第 17 条 · 禁止行为](条文补录001.lean#L331) · [第 25 条 · 罚款区间](数值规则.lean#L94) · [第 26 条 · 任一情形](条文补录001.lean#L351) |
| [酒泉市饮用水水源地保护条例](原文/酒泉市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377) | 45 | [第 36 条 · 罚款区间](条文补录001.lean#L366) · [第 37 条 · 罚款区间](条文补录001.lean#L379) · [第 38 条 · 罚款区间](条文补录001.lean#L393) · [第 39 条 · 罚款区间](条文补录001.lean#L409) · [第 40 条 · 罚款区间](条文补录001.lean#L427) · [第 41 条 · 罚款区间](数值规则.lean#L112) |
