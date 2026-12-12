# 汉中市地方性法规

[返回陕西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **549 条**，0 件条数待核。已开始 10 件，含 9 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [汉中市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89)

按索引 2024-05-30 公布版本，2024-05-30 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](汉中市地方立法条例.lean#L13)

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

### [汉中市青木川历史文化名镇保护条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57)

索引公布日 2026-01-20。

> 第二十八条　本条例自2026年5月1日起施行。

[第 28 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [汉中市地方立法条例](原文/汉中市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89) | 82 | [34](汉中市地方立法条例.lean#L13) |
| [汉中市住宅小区物业服务监督条例](原文/汉中市住宅小区物业服务监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e) | 60 | [第 17 条 · 期限余量](数值规则.lean#L11) |
| [汉中市养犬管理条例](原文/汉中市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed) | 27 | [第 10 条 · 罚款区间](数值规则.lean#L38) |
| [汉中市农村供水用水条例](原文/汉中市农村供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914) | 39 | [第 28 条 · 期限余量](数值规则.lean#L54) |
| [汉中市大气污染防治条例](原文/汉中市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be) | 63 | [第 55 条 · 罚款区间](数值规则.lean#L68) |
| [汉中市张骞墓保护条例](原文/汉中市张骞墓保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68) | 29 | [第 25 条 · 罚款区间](数值规则.lean#L81) |
| [汉中市机动车停车场管理条例](原文/汉中市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf) | 44 | [第 23 条 · 期限余量](数值规则.lean#L94) |
| [汉中市汉江水质保护条例](原文/汉中市汉江水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057) | 55 | [第 46 条 · 罚款区间](数值规则.lean#L112) |
| [汉中市电动车管理条例](原文/汉中市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03) | 27 | [第 11 条 · 期限余量](数值规则.lean#L125) |
| [汉中市青木川历史文化名镇保护条例](原文/汉中市青木川历史文化名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4c022d64f57) | 28 | [28](施行日期.lean#L1) |
| [汉中市文明行为促进条例](原文/汉中市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd68172103913) | 34 | — |
| [汉中市陕南民歌保护传承发展条例](原文/汉中市陕南民歌保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89) | 28 | — |
| [汉中藤编保护发展条例](原文/汉中藤编保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28eaed270d4d) | 33 | — |
