# 咸宁市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **550 条**，0 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [咸宁市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081)

按索引 2024-12-17 公布版本，2024-12-17 施行。

> 第四十条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。

[第 40 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](咸宁市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [咸宁市既有住宅加装电梯条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab)

索引公布日 2025-12-10。

> 第三十一条　本条例自2026年3月1日起施行。

[第 31 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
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
| [咸宁市人民代表大会及其常务委员会立法条例](原文/咸宁市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081) | 69 | [40](咸宁市人民代表大会及其常务委员会立法条例.lean#L13) |
| [咸宁市农村生活垃圾治理条例](原文/咸宁市农村生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea) | 45 | [第 41 条 · 罚款区间](数值规则.lean#L11) |
| [咸宁市古桂花树保护条例](原文/咸宁市古桂花树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c) | 36 | [第 30 条 · 罚款区间](数值规则.lean#L24) |
| [咸宁市古民居保护条例](原文/咸宁市古民居保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e) | 53 | [第 43 条 · 罚款区间](数值规则.lean#L37) |
| [咸宁市地热资源保护条例](原文/咸宁市地热资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819) | 37 | [第 31 条 · 罚款区间](数值规则.lean#L50) |
| [咸宁市城区山体保护条例](原文/咸宁市城区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed) | 34 | [第 31 条 · 罚款区间](数值规则.lean#L63) |
| [咸宁市城市管理条例](原文/咸宁市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7fcb9574a8f) | 54 | [第 44 条 · 期限余量](数值规则.lean#L76) |
| [咸宁市文明行为促进条例](原文/咸宁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5) | 56 | [第 52 条 · 罚款区间](数值规则.lean#L91) |
| [咸宁市既有住宅加装电梯条例](原文/咸宁市既有住宅加装电梯条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6ce863630fab) | 31 | [31](施行日期.lean#L1) |
| [咸宁市淦河保护条例](原文/咸宁市淦河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047457b240167) | 35 | [第 32 条 · 罚款区间](数值规则.lean#L105) |
| [咸宁市禁止燃放烟花爆竹条例](原文/咸宁市禁止燃放烟花爆竹条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f0d88727b) | 17 | [第 12 条 · 罚款区间](数值规则.lean#L118) |
| [咸宁市西凉湖保护条例](原文/咸宁市西凉湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444) | 25 | [第 22 条 · 罚款区间](数值规则.lean#L131) |
| [咸宁市陆水流域保护条例](原文/咸宁市陆水流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036) | 58 | [第 55 条 · 罚款区间](数值规则.lean#L144) |
