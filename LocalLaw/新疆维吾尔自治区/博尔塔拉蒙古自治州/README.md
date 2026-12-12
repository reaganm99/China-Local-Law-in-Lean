# 博尔塔拉蒙古自治州地方性法规

[返回新疆维吾尔自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **437 条**，0 件条数待核。已开始 4 件，含 31 条规则和 3 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952)

按索引 2025-04-17 公布版本，2025-05-01 施行。

> 第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。

[第 37 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例.lean#L13)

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

### [博尔塔拉蒙古自治州达勒特古城遗址保护条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f)

索引公布日 2026-10-19。

> 第三十一条　本条例自2026年11月1日起施行。

[第 31 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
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
| [博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例](原文/博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952) | 56 | [第 17 条 · 条件义务](条文补录401.lean#L15) · [第 26 条 · 过半数](条文补录101.lean#L13) · [第 27 条 · 分句条件义务](条文补录601.lean#L14) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 35 条 · 条件义务](条文补录401.lean#L28) · [37](博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例.lean#L13) · [第 41 条 · 过半数](条文补录101.lean#L27) · [第 47 条 · 日数余量](条文补录001.lean#L14) · [第 50 条 · 条件义务](条文补录401.lean#L41) · [第 53 条 · 义务](行为规范001.lean#L12) |
| [博尔塔拉蒙古自治州文明行为促进条例](原文/博尔塔拉蒙古自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806) | 40 | [第 7 条 · 义务](行为规范001.lean#L19) · [第 8 条 · 义务](行为规范001.lean#L23) · [第 9 条 · 义务](行为规范001.lean#L27) · [第 23 条 · 义务](行为规范001.lean#L31) · [第 24 条 · 义务](行为规范001.lean#L35) · [第 25 条 · 义务](行为规范001.lean#L39) · [第 26 条 · 义务](行为规范001.lean#L43) · [第 27 条 · 义务](行为规范001.lean#L47) · [第 28 条 · 义务](行为规范001.lean#L51) · [第 29 条 · 义务](行为规范001.lean#L55) · [第 30 条 · 义务](行为规范001.lean#L59) · [第 31 条 · 义务](行为规范001.lean#L63) · [第 32 条 · 义务](行为规范001.lean#L67) · [第 35 条 · 并列义务](条文补录401.lean#L54) · [第 40 条 · 施行日](条文补录001.lean#L27) |
| [博尔塔拉蒙古自治州语言文字工作管理条例](原文/博尔塔拉蒙古自治州语言文字工作管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39) | 28 | [第 4 条 · 义务](行为规范001.lean#L74) · [第 9 条 · 义务](行为规范001.lean#L78) · [第 12 条 · 阶段义务](条文补录501.lean#L15) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 阶段义务](条文补录501.lean#L41) · [第 21 条 · 阶段义务](条文补录501.lean#L54) · [第 25 条 · 罚款区间](数值规则.lean#L11) · [第 28 条 · 施行日](条文补录001.lean#L40) |
| [博尔塔拉蒙古自治州达勒特古城遗址保护条例](原文/博尔塔拉蒙古自治州达勒特古城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f) | 31 | [31](施行日期.lean#L1) |
| [博尔塔拉蒙古自治州人民代表大会常务委员会议事规则](原文/博尔塔拉蒙古自治州人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aa973782e91) | 50 | — |
| [博尔塔拉蒙古自治州农田防护林保护条例](原文/博尔塔拉蒙古自治州农田防护林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e96018611591b824f47) | 28 | — |
| [博尔塔拉蒙古自治州冷水鱼产业促进条例](原文/博尔塔拉蒙古自治州冷水鱼产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bae07a0d1156) | 18 | — |
| [博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例](原文/博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a) | 41 | — |
| [博尔塔拉蒙古自治州康养旅游促进条例](原文/博尔塔拉蒙古自治州康养旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019541949b2c7480) | 28 | — |
| [博尔塔拉蒙古自治州精河枸杞产业促进条例](原文/博尔塔拉蒙古自治州精河枸杞产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301861150f7de6af6) | 46 | — |
| [博尔塔拉蒙古自治州赛里木湖保护条例](原文/博尔塔拉蒙古自治州赛里木湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc6d79fe212d) | 41 | — |
| [博尔塔拉蒙古自治州阿拉山口综合保税区管理条例](原文/博尔塔拉蒙古自治州阿拉山口综合保税区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe8da06244) | 30 | — |
