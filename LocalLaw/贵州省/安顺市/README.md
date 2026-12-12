# 安顺市地方性法规

[返回贵州省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **512 条**，0 件条数待核。已开始 10 件，含 9 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [安顺市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036)

按索引 2024-03-28 公布版本，2024-04-01 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见情况应当向社会通报。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](安顺市地方立法条例.lean#L13)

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

### [安顺市旅游市场秩序管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919)

索引公布日 2026-06-08。

> 第二十九条　本条例自2026年7月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [安顺市地方立法条例](原文/安顺市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036) | 67 | [34](安顺市地方立法条例.lean#L13) |
| [安顺市亚鲁王非物质文化遗产保护条例](原文/安顺市亚鲁王非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc) | 41 | [第 39 条 · 罚款区间](数值规则.lean#L11) |
| [安顺市农村公路条例](原文/安顺市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154) | 43 | [第 38 条 · 罚款区间](数值规则.lean#L24) |
| [安顺市城市节约用水条例](原文/安顺市城市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff) | 36 | [第 32 条 · 罚款区间](数值规则.lean#L37) |
| [安顺市城镇绿化条例](原文/安顺市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee) | 50 | [第 43 条 · 罚款区间](数值规则.lean#L52) |
| [安顺市文明行为促进条例](原文/安顺市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2) | 41 | [第 37 条 · 罚款区间](数值规则.lean#L65) |
| [安顺市旅游市场秩序管理条例](原文/安顺市旅游市场秩序管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919) | 29 | [29](施行日期.lean#L1) |
| [安顺市村寨规划建设管理条例](原文/安顺市村寨规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b) | 44 | [第 39 条 · 罚款区间](数值规则.lean#L78) |
| [安顺市海绵城市建设管理条例](原文/安顺市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9) | 35 | [第 31 条 · 罚款区间](数值规则.lean#L91) |
| [安顺市虹山湖公园管理条例](原文/安顺市虹山湖公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc) | 31 | [第 27 条 · 罚款区间](数值规则.lean#L105) |
| [安顺市一流旅游城市建设促进条例](原文/安顺市一流旅游城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469) | 50 | — |
| [安顺市黄果树旅游景区建设促进条例](原文/安顺市黄果树旅游景区建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5) | 45 | — |
