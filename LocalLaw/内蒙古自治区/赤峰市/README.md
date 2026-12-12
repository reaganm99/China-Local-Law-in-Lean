# 赤峰市地方性法规

[返回内蒙古自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **564 条**，0 件条数待核。已开始 15 件，含 37 条规则和 5 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [赤峰市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22)

按索引 2024-06-12 公布版本，2024-06-12 施行。

> 第三十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 33 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](赤峰市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [赤峰市旅游市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686)

索引公布日 2026-06-04。

> 第三十八条　本条例自2026年7月1日起施行。

[第 38 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [赤峰市人民代表大会及其常务委员会立法条例](原文/赤峰市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22) | 65 | [33](赤峰市人民代表大会及其常务委员会立法条例.lean#L13) · [第 44 条 · 任一情形](条文补录001.lean#L14) |
| [赤峰市优化营商环境条例](原文/赤峰市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0) | 44 | [第 44 条 · 施行日](条文补录001.lean#L30) |
| [赤峰市促进小米产业发展条例](原文/赤峰市促进小米产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb) | 41 | [第 41 条 · 施行日](条文补录001.lean#L43) |
| [赤峰市农村牧区人居环境治理条例](原文/赤峰市农村牧区人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725) | 44 | [第 41 条 · 罚款区间](数值规则.lean#L11) · [第 42 条 · 罚款区间](条文补录001.lean#L56) |
| [赤峰市地下水保护条例](原文/赤峰市地下水保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79) | 32 | [第 10 条 · 任一情形](条文补录001.lean#L69) · [第 29 条 · 罚款区间](数值规则.lean#L24) · [第 30 条 · 罚款区间](条文补录001.lean#L91) |
| [赤峰市城镇供热条例](原文/赤峰市城镇供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57) | 40 | [第 26 条 · 任一情形](条文补录001.lean#L104) · [第 34 条 · 罚款区间](条文补录001.lean#L120) · [第 35 条 · 罚款区间](条文补录001.lean#L133) · [第 36 条 · 罚款区间](数值规则.lean#L37) · [第 38 条 · 罚款区间](条文补录001.lean#L146) |
| [赤峰市扬尘污染防治条例](原文/赤峰市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894) | 38 | [第 32 条 · 工作日数余量](条文补录001.lean#L159) · [第 34 条 · 罚款区间](数值规则.lean#L50) · [第 35 条 · 罚款区间](条文补录001.lean#L173) |
| [赤峰市文明行为促进条例](原文/赤峰市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8) | 44 | [第 42 条 · 罚款区间](数值规则.lean#L63) · [第 43 条 · 罚款区间](条文补录001.lean#L186) |
| [赤峰市旅游市场管理条例](原文/赤峰市旅游市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686) | 38 | [第 10 条 · 任一情形](条文补录001.lean#L199) · [第 34 条 · 罚款区间](条文补录001.lean#L219) · [第 36 条 · 罚款区间](条文补录001.lean#L232) · [38](施行日期.lean#L1) |
| [赤峰市电动车管理条例](原文/赤峰市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a) | 32 | [第 13 条 · 期限余量](数值规则.lean#L76) · [第 15 条 · 任一情形](条文补录001.lean#L245) · [第 25 条 · 罚款区间](条文补录001.lean#L261) · [第 26 条 · 罚款区间](条文补录001.lean#L274) · [第 27 条 · 罚款区间](条文补录001.lean#L289) · [第 29 条 · 罚款区间](条文补录001.lean#L302) · [第 30 条 · 罚款区间](条文补录001.lean#L315) · [第 32 条 · 施行日](条文补录001.lean#L329) |
| [赤峰市禁牧休牧和草畜平衡条例](原文/赤峰市禁牧休牧和草畜平衡条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570d50147b6e) | 24 | [第 12 条 · 禁止行为](条文补录001.lean#L342) |
| [赤峰市红山文化遗址群保护条例](原文/赤峰市红山文化遗址群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd) | 31 | [第 18 条 · 禁止行为](条文补录001.lean#L359) · [第 29 条 · 罚款区间](数值规则.lean#L93) |
| [赤峰市辽代都城州城帝陵遗址保护条例](原文/赤峰市辽代都城州城帝陵遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b) | 32 | [第 13 条 · 禁止行为](条文补录001.lean#L383) · [第 29 条 · 罚款区间](数值规则.lean#L106) · [第 30 条 · 罚款区间](条文补录001.lean#L405) |
| [赤峰市野外防火条例](原文/赤峰市野外防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6) | 22 | [第 9 条 · 禁止行为](条文补录001.lean#L418) · [第 20 条 · 罚款区间](数值规则.lean#L119) |
| [赤峰市长城保护条例](原文/赤峰市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d) | 37 | [第 33 条 · 罚款区间](数值规则.lean#L132) · [第 34 条 · 罚款区间](条文补录001.lean#L438) · [第 37 条 · 施行日](条文补录001.lean#L451) |
