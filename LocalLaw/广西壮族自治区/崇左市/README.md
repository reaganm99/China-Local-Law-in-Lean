# 崇左市地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **365 条**，0 件条数待核。已开始 8 件，含 7 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [崇左市立法条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00)

按索引 2025-08-08 公布版本，2025-08-08 施行。

> 第四十条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。

[第 40 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](崇左市立法条例.lean#L13)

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

### [崇左市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73)

索引公布日 2025-12-01。

> 第二十四条　本条例自2026年2月1日起施行。

[第 24 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260201 day

theorem boundary : ¬ started 20260131 ∧ started 20260201 := by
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
| [崇左市立法条例](原文/崇左市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00) | 72 | [40](崇左市立法条例.lean#L13) |
| [崇左市农贸市场管理条例](原文/崇左市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73) | 24 | [24](施行日期.lean#L1) |
| [崇左市城市建筑垃圾管理条例](原文/崇左市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0) | 33 | [第 14 条 · 期限余量](数值规则.lean#L11) |
| [崇左市左江花山岩画文化景观保护条例](原文/崇左市左江花山岩画文化景观保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c) | 38 | [第 32 条 · 罚款区间](数值规则.lean#L29) |
| [崇左市烟花爆竹燃放管理条例](原文/崇左市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca27af710e6f) | 21 | [第 18 条 · 罚款区间](数值规则.lean#L42) |
| [崇左市白头叶猴栖息地保护条例](原文/崇左市白头叶猴栖息地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08ed90221d46) | 31 | [第 26 条 · 罚款区间](数值规则.lean#L55) |
| [崇左市经营性露天烧烤管理规定](原文/崇左市经营性露天烧烤管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d821ec018210797e991cf3) | 13 | [第 10 条 · 罚款区间](数值规则.lean#L68) |
| [崇左市龙峡山保护条例](原文/崇左市龙峡山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L85) |
| [崇左市优化营商环境规定](原文/崇左市优化营商环境规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4) | 19 | — |
| [崇左市农村留守儿童关爱保护条例](原文/崇左市农村留守儿童关爱保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0821184e2ab4) | 33 | — |
| [崇左市壮族天琴艺术传承发展条例](原文/崇左市壮族天琴艺术传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a4fb31d3bb6) | 28 | — |
| [崇左市旅游民宿促进条例](原文/崇左市旅游民宿促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209) | 27 | — |
