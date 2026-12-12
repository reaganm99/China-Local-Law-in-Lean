# 北海市地方性法规

[返回广西壮族自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **494 条**，0 件条数待核。已开始 10 件，含 9 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [北海市立法条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce)

按索引 2025-10-01 公布版本，2025-10-01 施行。

> 第四十八条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。
> 向社会公开征求意见的时间一般不少于三十日。
> 向社会公开征求意见的情况，由常务委员会法制工作机构负责收集并研究处理。

[第 48 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](北海市立法条例.lean#L13)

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

### [北海市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722)

索引公布日 2026-08-11。

> 第六十二条　本条例自2026年9月1日起施行。

[第 62 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [北海市立法条例](原文/北海市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce) | 80 | [48](北海市立法条例.lean#L13) |
| [北海市养犬管理条例](原文/北海市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f) | 33 | [第 10 条 · 期限余量](数值规则.lean#L11) |
| [北海市农贸市场管理条例](原文/北海市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde4baef3110c) | 27 | [第 22 条 · 罚款区间](数值规则.lean#L27) |
| [北海市合浦汉墓群保护条例](原文/北海市合浦汉墓群保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a788b24c1f4f) | 35 | [第 31 条 · 罚款区间](数值规则.lean#L47) |
| [北海市城市市容和环境卫生管理条例](原文/北海市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0222c2a996722) | 62 | [62](施行日期.lean#L1) |
| [北海市城市绿化条例](原文/北海市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20) | 37 | [第 30 条 · 罚款区间](数值规则.lean#L60) |
| [北海市海上丝绸之路史迹保护条例](原文/北海市海上丝绸之路史迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f33a08d0079) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L73) |
| [北海市涠洲岛生态环境保护条例](原文/北海市涠洲岛生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356) | 48 | [第 42 条 · 罚款区间](数值规则.lean#L86) |
| [北海市矿产资源保护条例](原文/北海市矿产资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24) | 26 | [第 24 条 · 罚款区间](数值规则.lean#L99) |
| [北海市重点历史文化街区保护条例](原文/北海市重点历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c) | 36 | [第 30 条 · 罚款区间](数值规则.lean#L112) |
| [北海市民宿管理和促进条例](原文/北海市民宿管理和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801894907a71a449e) | 28 | — |
| [北海市网格化服务管理条例](原文/北海市网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cae4f8513ac6) | 24 | — |
| [北海市非物质文化遗产保护条例](原文/北海市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187fa54459f2aa9) | 28 | — |
