# 大庆市地方性法规

[返回黑龙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 10 件合计 **475 条**，1 件条数待核。已开始 10 件，含 37 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [大庆市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6)

按索引 2025-04-01 公布版本，2025-04-01 施行。

> 第五十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后，将地方性法规草案修改文稿向相关领域的市人民代表大会代表以及有关部门、组织、专家和基层立法联系点征求意见，并向社会公布征求意见，但经主任会议决定不公布的除外。
> 向社会公布征求意见的时间一般不少于三十日，但特殊情况的除外。

[第 59 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](大庆市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [大庆市安肇新河流域水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7)

索引公布日 2026-05-19。

> 第三十八条　本条例自2026年9月1日起施行。

[第 38 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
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
| [大庆市人民代表大会及其常务委员会立法条例](原文/大庆市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6) | 101 | [第 26 条 · 任一情形](条文补录001.lean#L14) · [59](大庆市人民代表大会及其常务委员会立法条例.lean#L13) · [第 89 条 · 工作日数余量](条文补录001.lean#L32) · [第 90 条 · 日数余量](条文补录001.lean#L45) |
| [大庆市安肇新河流域水污染防治条例](原文/大庆市安肇新河流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7) | 38 | [38](施行日期.lean#L1) |
| [大庆市数据条例](原文/大庆市数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85d128b87aca) | 52 | [第 13 条 · 工作日数余量](条文补录001.lean#L59) · [第 26 条 · 期限余量](数值规则.lean#L11) · [第 52 条 · 施行日](条文补录001.lean#L72) |
| [大庆市文明行为促进条例](原文/大庆市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181883217dd01885611675c687c) | 45 | [第 45 条 · 施行日](条文补录001.lean#L85) |
| [大庆市机动车停车场管理条例](原文/大庆市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be) | 49 | [第 28 条 · 期限余量](数值规则.lean#L25) · [第 44 条 · 罚款区间](条文补录001.lean#L98) · [第 46 条 · 罚款区间](条文补录001.lean#L111) · [第 49 条 · 施行日](条文补录001.lean#L131) |
| [大庆市查处道路非法客运条例](原文/大庆市查处道路非法客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0a78a777322) | 21 | [第 11 条 · 任一情形](条文补录001.lean#L144) · [第 16 条 · 罚款区间](条文补录001.lean#L163) · [第 17 条 · 罚款区间](数值规则.lean#L44) · [第 21 条 · 施行日](条文补录001.lean#L178) |
| [大庆市残疾人社会保障条例](原文/大庆市残疾人社会保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e872b82b24c4b) | 35 | [第 35 条 · 施行日](条文补录001.lean#L191) |
| [大庆市海绵城市建设管理条例](原文/大庆市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401920e266d0918e4) | 36 | [第 25 条 · 禁止行为](条文补录001.lean#L204) · [第 33 条 · 罚款区间](数值规则.lean#L57) · [第 36 条 · 施行日](条文补录001.lean#L220) |
| [大庆市物业服务和管理条例](原文/大庆市物业服务和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477) | 77 | [第 9 条 · 工作日数余量](条文补录001.lean#L233) · [第 13 条 · 日数余量](条文补录001.lean#L249) · [第 15 条 · 日数余量](条文补录001.lean#L264) · [第 20 条 · 期限余量](数值规则.lean#L70) · [第 24 条 · 日数余量](条文补录001.lean#L280) · [第 25 条 · 日数余量](条文补录001.lean#L293) · [第 35 条 · 日数余量](条文补录001.lean#L315) · [第 43 条 · 日数余量](条文补录001.lean#L330) · [第 45 条 · 日数余量](条文补录001.lean#L346) · [第 50 条 · 日数余量](条文补录001.lean#L369) · [第 51 条 · 全部条件](条文补录001.lean#L384) · [第 52 条 · 日数余量](条文补录001.lean#L406) · [第 65 条 · 罚款区间](条文补录001.lean#L420) · [第 66 条 · 罚款区间](条文补录001.lean#L433) · [第 67 条 · 罚款区间](条文补录001.lean#L446) · [第 68 条 · 罚款区间](条文补录001.lean#L459) · [第 69 条 · 罚款区间](条文补录001.lean#L472) · [第 70 条 · 罚款区间](条文补录001.lean#L488) · [第 71 条 · 罚款区间](条文补录001.lean#L502) · [第 72 条 · 罚款区间](条文补录001.lean#L516) |
| [大庆市露天市场管理条例](原文/大庆市露天市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b214a995119bc) | 21 | [第 16 条 · 罚款区间](条文补录001.lean#L532) · [第 17 条 · 罚款区间](数值规则.lean#L83) · [第 18 条 · 罚款区间](条文补录001.lean#L545) |
| [大庆市雷电灾害防御条例](原文/大庆市雷电灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181883217dd01885617bf2968ae) | 待核 | — |
