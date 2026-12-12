# 乌兰察布市地方性法规

[返回内蒙古自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **427 条**，0 件条数待核。已开始 9 件，含 34 条规则和 2 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [乌兰察布市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989)

按索引 2024-06-11 公布版本，2024-06-11 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](乌兰察布市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [乌兰察布市治理货物运输车辆超限超载条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014)

索引公布日 2025-12-10。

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
| [乌兰察布市人民代表大会及其常务委员会立法条例](原文/乌兰察布市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989) | 69 | [39](乌兰察布市人民代表大会及其常务委员会立法条例.lean#L13) |
| [乌兰察布市城乡规划管理条例](原文/乌兰察布市城乡规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65) | 54 | [第 36 条 · 任一情形](条文补录001.lean#L14) |
| [乌兰察布市城市园林绿化条例](原文/乌兰察布市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0) | 51 | [第 28 条 · 工作日数余量](条文补录001.lean#L31) · [第 29 条 · 禁止行为](条文补录001.lean#L44) · [第 39 条 · 罚款区间](数值规则.lean#L11) · [第 47 条 · 罚款区间](条文补录001.lean#L66) · [第 49 条 · 罚款区间](条文补录001.lean#L84) · [第 50 条 · 任一情形](条文补录001.lean#L97) |
| [乌兰察布市岱海黄旗海保护条例](原文/乌兰察布市岱海黄旗海保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05715fdea397c) | 38 | [第 32 条 · 罚款区间](数值规则.lean#L24) · [第 34 条 · 罚款区间](条文补录001.lean#L117) |
| [乌兰察布市治理货物运输车辆超限超载条例](原文/乌兰察布市治理货物运输车辆超限超载条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014) | 28 | [第 12 条 · 禁止行为](条文补录001.lean#L130) · [第 16 条 · 日数余量](条文补录001.lean#L149) · [第 20 条 · 日数余量](条文补录001.lean#L167) · [第 21 条 · 禁止行为](条文补录001.lean#L181) · [第 25 条 · 罚款区间](条文补录001.lean#L198) · [28](施行日期.lean#L1) |
| [乌兰察布市物业管理条例](原文/乌兰察布市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b) | 48 | [第 16 条 · 任一情形](条文补录001.lean#L211) · [第 17 条 · 全部条件](条文补录001.lean#L227) · [第 18 条 · 期限余量](数值规则.lean#L37) · [第 27 条 · 日数余量](条文补录001.lean#L244) · [第 38 条 · 日数余量](条文补录001.lean#L258) · [第 41 条 · 罚款区间](条文补录001.lean#L272) · [第 42 条 · 罚款区间](条文补录001.lean#L285) · [第 43 条 · 罚款区间](条文补录001.lean#L298) · [第 44 条 · 罚款区间](条文补录001.lean#L311) · [第 45 条 · 任一情形](条文补录001.lean#L324) |
| [乌兰察布市粉尘污染防治条例](原文/乌兰察布市粉尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479) | 35 | [第 27 条 · 罚款区间](条文补录001.lean#L344) · [第 28 条 · 罚款区间](数值规则.lean#L51) · [第 29 条 · 罚款区间](条文补录001.lean#L357) · [第 30 条 · 罚款区间](条文补录001.lean#L370) · [第 31 条 · 罚款区间](条文补录001.lean#L384) · [第 32 条 · 罚款区间](条文补录001.lean#L397) · [第 33 条 · 罚款区间](条文补录001.lean#L410) |
| [乌兰察布市见义勇为人员奖励和权益保障条例](原文/乌兰察布市见义勇为人员奖励和权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5422724cfb) | 28 | [第 10 条 · 任一情形](条文补录001.lean#L423) · [第 28 条 · 施行日](条文补录001.lean#L441) |
| [乌兰察布市辉腾锡勒草原保护条例](原文/乌兰察布市辉腾锡勒草原保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88) | 23 | [第 21 条 · 罚款区间](数值规则.lean#L64) |
| [乌兰察布市农用地膜污染防治条例](原文/乌兰察布市农用地膜污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98875bc4ee5) | 20 | — |
| [乌兰察布市城镇生活垃圾分类管理条例](原文/乌兰察布市城镇生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec) | 33 | — |
