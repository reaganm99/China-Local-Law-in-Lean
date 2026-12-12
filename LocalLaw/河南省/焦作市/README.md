# 焦作市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 18 件合计 **777 条**，0 件条数待核。已开始 12 件，含 11 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [焦作市地方立法条例](https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b)

按索引 2025-04-18 公布版本，2025-04-18 施行。

> 第四十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后，将地方性法规草案向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 44 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](焦作市地方立法条例.lean#L13)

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

### [焦作市农村公路交通安全设施管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455)

索引公布日 2025-10-16。

> 第二十条　本条例自2026年1月1日起施行。

[第 20 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [焦作市地方立法条例](原文/焦作市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b) | 68 | [44](焦作市地方立法条例.lean#L13) |
| [焦作市中小学校幼儿园规划建设条例](原文/焦作市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f) | 39 | [第 31 条 · 期限余量](数值规则.lean#L11) |
| [焦作市全域旅游促进条例](原文/焦作市全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d7a6dd0484) | 65 | [第 63 条 · 罚款区间](数值规则.lean#L24) |
| [焦作市公园管理条例](原文/焦作市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa) | 40 | [第 35 条 · 罚款区间](数值规则.lean#L39) |
| [焦作市农村公路交通安全设施管理条例](原文/焦作市农村公路交通安全设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b5fbd376455) | 20 | [20](施行日期.lean#L1) |
| [焦作市北山生态环境保护条例](原文/焦作市北山生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7) | 46 | [第 41 条 · 罚款区间](数值规则.lean#L52) |
| [焦作市国土空间规划管理条例](原文/焦作市国土空间规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9) | 46 | [第 36 条 · 期限余量](数值规则.lean#L65) |
| [焦作市城市市容和环境卫生管理条例](原文/焦作市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361) | 52 | [第 49 条 · 罚款区间](数值规则.lean#L78) |
| [焦作市城市绿化条例](原文/焦作市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0) | 42 | [第 35 条 · 罚款区间](数值规则.lean#L91) |
| [焦作市大气污染防治条例](原文/焦作市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1) | 42 | [第 37 条 · 罚款区间](数值规则.lean#L105) |
| [焦作市大沙河保护条例](原文/焦作市大沙河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f394ec95522) | 47 | [第 41 条 · 罚款区间](数值规则.lean#L118) |
| [焦作市生活垃圾分类管理条例](原文/焦作市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505) | 58 | [第 55 条 · 罚款区间](数值规则.lean#L131) |
| [焦作市中小学校幼儿园安全条例](原文/焦作市中小学校幼儿园安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239) | 45 | — |
| [焦作市养老服务促进条例](原文/焦作市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec34c66e59fa) | 36 | — |
| [焦作市四大怀药保护和发展条例](原文/焦作市四大怀药保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3592804646c) | 30 | — |
| [焦作市城乡社区治理促进条例](原文/焦作市城乡社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919b8ca18c2ffe) | 40 | — |
| [焦作市太极拳保护和发展条例](原文/焦作市太极拳保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1ac88c54db0) | 33 | — |
| [焦作市文明行为促进条例](原文/焦作市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623) | 28 | — |
