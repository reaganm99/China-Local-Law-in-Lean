# 江门市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **19 件**。其中 19 件合计 **716 条**，0 件条数待核。已开始 16 件，含 15 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [江门市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d)

按索引 2024-10-15 公布版本，2024-10-15 施行。

> 第五十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。

[第 54 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](江门市制定地方性法规条例.lean#L13)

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

### [江门市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d)

索引公布日 2026-10-16。

> 第二十九条　本条例自2026年11月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [江门市制定地方性法规条例](原文/江门市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d) | 76 | [54](江门市制定地方性法规条例.lean#L13) |
| [江门市侨乡广府菜传承发展条例](原文/江门市侨乡广府菜传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187f9005ab601eb) | 21 | [第 7 条 · 期限余量](数值规则.lean#L11) |
| [江门市出租屋治安和消防安全管理条例](原文/江门市出租屋治安和消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2e29d0e15c5) | 32 | [第 13 条 · 期限余量](数值规则.lean#L26) |
| [江门市历史文化街区和历史建筑保护条例](原文/江门市历史文化街区和历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7) | 43 | [第 40 条 · 罚款区间](数值规则.lean#L46) |
| [江门市城市市容和环境卫生管理条例](原文/江门市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb704c1290358) | 48 | [第 28 条 · 期限余量](数值规则.lean#L59) |
| [江门市城市建筑外立面管理条例](原文/江门市城市建筑外立面管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd) | 32 | [第 29 条 · 罚款区间](数值规则.lean#L77) |
| [江门市居家社区养老服务条例](原文/江门市居家社区养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908385010263a) | 44 | [第 41 条 · 罚款区间](数值规则.lean#L90) |
| [江门市户外广告设施和招牌设置管理条例](原文/江门市户外广告设施和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308) | 47 | [第 25 条 · 期限余量](数值规则.lean#L103) |
| [江门市扬尘污染防治条例](原文/江门市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949358472bb5) | 41 | [第 33 条 · 罚款区间](数值规则.lean#L116) |
| [江门市文明行为促进条例](原文/江门市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7) | 56 | [第 51 条 · 罚款区间](数值规则.lean#L129) |
| [江门市新会陈皮保护条例](原文/江门市新会陈皮保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e) | 38 | [第 33 条 · 罚款区间](数值规则.lean#L142) |
| [江门市气象灾害防御条例](原文/江门市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c) | 43 | [第 41 条 · 罚款区间](数值规则.lean#L155) |
| [江门市海上丝绸之路史迹保护条例](原文/江门市海上丝绸之路史迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b) | 32 | [第 30 条 · 罚款区间](数值规则.lean#L168) |
| [江门市电动自行车管理条例](原文/江门市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b62e18b699d) | 29 | [29](施行日期.lean#L1) |
| [江门市谭江流域水质保护条例](原文/江门市谭江流域水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdbf1172e30e3) | 37 | [第 33 条 · 罚款区间](数值规则.lean#L181) |
| [江门市门楼号牌管理条例](原文/江门市门楼号牌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018533bb9feb7c80) | 28 | [第 9 条 · 期限余量](数值规则.lean#L194) |
| [江门市华侨华人文化交流合作促进条例](原文/江门市华侨华人文化交流合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6f6877e3978) | 25 | — |
| [江门市固体废物污染防治区域协同规定](原文/江门市固体废物污染防治区域协同规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4920e5f2fb1) | 18 | — |
| [江门市市区山体保护条例](原文/江门市市区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8) | 26 | — |
