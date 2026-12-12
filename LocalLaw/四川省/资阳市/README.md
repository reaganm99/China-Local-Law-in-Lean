# 资阳市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **505 条**，0 件条数待核。已开始 10 件，含 37 条规则和 6 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [资阳市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6)

按索引 2025-04-08 公布版本，2025-04-08 施行。

> 第六十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及起草、修改说明等向社会公布，征求意见。但是经主任会议决定不公布的除外。
> 向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 60 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](资阳市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [资阳市村级河湖长制条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3)

索引公布日 2026-06-02。

> 第二十三条　本条例自2026年9月1日起施行。

[第 23 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [资阳市人民代表大会及其常务委员会立法条例](原文/资阳市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6) | 81 | [60](资阳市人民代表大会及其常务委员会立法条例.lean#L13) · [第 69 条 · 日数余量](条文补录001.lean#L163) |
| [资阳市中心城区山体保护条例](原文/资阳市中心城区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c) | 29 | [第 14 条 · 任一情形](条文补录001.lean#L14) · [第 17 条 · 禁止行为](条文补录001.lean#L31) |
| [资阳市中心城区市容和环境卫生管理条例](原文/资阳市中心城区市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875) | 43 | [第 13 条 · 罚款区间](条文补录001.lean#L52) · [第 14 条 · 罚款区间](数值规则.lean#L11) · [第 21 条 · 罚款区间](条文补录001.lean#L70) · [第 22 条 · 罚款区间](条文补录001.lean#L94) · [第 27 条 · 罚款区间](条文补录001.lean#L108) · [第 28 条 · 罚款区间](条文补录001.lean#L124) · [第 33 条 · 禁止行为](条文补录001.lean#L139) |
| [资阳市优化营商环境条例](原文/资阳市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174) | 58 | [第 58 条 · 施行日](条文补录001.lean#L176) |
| [资阳市农贸市场管理条例](原文/资阳市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f) | 30 | [第 27 条 · 罚款区间](条文补录001.lean#L189) · [第 28 条 · 罚款区间](数值规则.lean#L25) · [第 30 条 · 施行日](条文补录001.lean#L202) |
| [资阳市城区建筑垃圾管理条例](原文/资阳市城区建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958) | 36 | [第 7 条 · 日数余量](条文补录001.lean#L215) · [第 24 条 · 日数余量](条文补录001.lean#L229) · [第 30 条 · 罚款区间](条文补录001.lean#L244) · [第 31 条 · 罚款区间](条文补录001.lean#L257) · [第 32 条 · 罚款区间](数值规则.lean#L38) · [第 33 条 · 罚款区间](条文补录001.lean#L272) · [第 34 条 · 罚款区间](条文补录001.lean#L286) |
| [资阳市城区机动车停车条例](原文/资阳市城区机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2) | 31 | [第 29 条 · 罚款区间](数值规则.lean#L51) · [第 31 条 · 施行日](条文补录001.lean#L300) |
| [资阳市安岳石刻保护条例](原文/资阳市安岳石刻保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee8ca2ef4b6d) | 33 | [第 16 条 · 禁止行为](条文补录001.lean#L313) · [第 17 条 · 禁止行为](条文补录001.lean#L330) · [第 28 条 · 罚款区间](数值规则.lean#L64) · [第 29 条 · 罚款区间](条文补录001.lean#L352) · [第 33 条 · 施行日](条文补录001.lean#L370) |
| [资阳市村级河湖长制条例](原文/资阳市村级河湖长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3) | 23 | [第 6 条 · 全部条件](条文补录001.lean#L383) · [第 7 条 · 任一情形](条文补录001.lean#L400) · [23](施行日期.lean#L1) |
| [资阳市物业管理条例](原文/资阳市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01855cc8662a66fd) | 50 | [第 12 条 · 日数余量](条文补录001.lean#L416) · [第 13 条 · 日数余量](条文补录001.lean#L431) · [第 14 条 · 日数余量](条文补录001.lean#L445) · [第 17 条 · 日数余量](条文补录001.lean#L461) · [第 20 条 · 日数余量](条文补录001.lean#L477) · [第 21 条 · 期限余量](数值规则.lean#L79) · [第 24 条 · 日数余量](条文补录001.lean#L491) · [第 28 条 · 日数余量](条文补录001.lean#L511) · [第 35 条 · 禁止行为](条文补录001.lean#L533) · [第 48 条 · 任一情形](条文补录001.lean#L556) · [第 50 条 · 施行日](条文补录001.lean#L571) |
| [资阳市大气污染防治条例](原文/资阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a) | 57 | — |
| [资阳市文明行为促进条例](原文/资阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976) | 34 | — |
