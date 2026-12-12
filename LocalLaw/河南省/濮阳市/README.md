# 濮阳市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 18 件合计 **644 条**，0 件条数待核。已开始 2 件，含 1 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [濮阳市地方立法条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791)

按索引 2025-10-21 公布版本，2025-10-21 施行。

> 第四十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 47 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](濮阳市地方立法条例.lean#L13)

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

### [濮阳市历史建筑保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a)

索引公布日 2026-08-15。

> 第三十七条　本条例自2026年10月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [濮阳市地方立法条例](原文/濮阳市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791) | 75 | [47](濮阳市地方立法条例.lean#L13) |
| [濮阳市历史建筑保护条例](原文/濮阳市历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a) | 37 | [37](施行日期.lean#L1) |
| [濮阳市不可降解塑料制品管理条例](原文/濮阳市不可降解塑料制品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168) | 21 | — |
| [濮阳市中小学校幼儿园规划建设条例](原文/濮阳市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290) | 39 | — |
| [濮阳市停车管理服务条例](原文/濮阳市停车管理服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b) | 42 | — |
| [濮阳市公共资源交易管理条例](原文/濮阳市公共资源交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0) | 39 | — |
| [濮阳市农村生活垃圾治理条例](原文/濮阳市农村生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2) | 31 | — |
| [濮阳市卫河保护条例](原文/濮阳市卫河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b) | 42 | — |
| [濮阳市危险化学品运输车辆安全管理规定](原文/濮阳市危险化学品运输车辆安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4) | 26 | — |
| [濮阳市城乡供水条例](原文/濮阳市城乡供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d) | 42 | — |
| [濮阳市基层网格化服务管理条例](原文/濮阳市基层网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a) | 29 | — |
| [濮阳市大气污染防治条例](原文/濮阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541) | 51 | — |
| [濮阳市居家社区养老服务设施建设管理规定](原文/濮阳市居家社区养老服务设施建设管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4) | 23 | — |
| [濮阳市戚城遗址保护条例](原文/濮阳市戚城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f) | 17 | — |
| [濮阳市扬尘污染防治条例](原文/濮阳市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d) | 27 | — |
| [濮阳市散煤污染防治条例](原文/濮阳市散煤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41) | 18 | — |
| [濮阳市文明行为促进条例](原文/濮阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca) | 33 | — |
| [濮阳市马颊河保护条例](原文/濮阳市马颊河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575) | 52 | — |
