# 阳泉市地方性法规

[返回山西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **21 件**。其中 20 件合计 **769 条**，1 件条数待核。已开始 18 件，含 17 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [阳泉市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3)

按索引 2024-06-11 公布版本，2024-06-11 施行。

> 第四十六条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案修改稿及其起草、修改的说明向社会公布，公开征求意见；但是，经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 46 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](阳泉市地方立法条例.lean#L13)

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

### [阳泉市非物质文化遗产条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60)

索引公布日 2026-08-07。

> 第二十五条　本条例自2026年9月1日起施行。

[第 25 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [阳泉市地方立法条例](原文/阳泉市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3) | 78 | [46](阳泉市地方立法条例.lean#L13) |
| [阳泉市住宅专项维修资金管理办法](原文/阳泉市住宅专项维修资金管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f) | 43 | [第 11 条 · 期限余量](数值规则.lean#L11) |
| [阳泉市农村自建房屋质量管理办法](原文/阳泉市农村自建房屋质量管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43) | 24 | [第 21 条 · 罚款区间](数值规则.lean#L26) |
| [阳泉市城市供水和节约用水管理条例](原文/阳泉市城市供水和节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0) | 44 | [第 41 条 · 罚款区间](数值规则.lean#L43) |
| [阳泉市城市绿化条例](原文/阳泉市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf) | 52 | [第 18 条 · 期限余量](数值规则.lean#L56) |
| [阳泉市大气污染防治条例](原文/阳泉市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb) | 49 | [第 47 条 · 罚款区间](数值规则.lean#L69) |
| [阳泉市智能网联汽车管理办法](原文/阳泉市智能网联汽车管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2) | 36 | [第 26 条 · 期限余量](数值规则.lean#L82) |
| [阳泉市机动车和非道路移动机械排放污染防治条例](原文/阳泉市机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa) | 27 | [第 14 条 · 期限余量](数值规则.lean#L98) |
| [阳泉市爱国卫生条例](原文/阳泉市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L113) |
| [阳泉市物业管理条例](原文/阳泉市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6) | 60 | [第 21 条 · 期限余量](数值规则.lean#L126) |
| [阳泉市电动自行车管理条例](原文/阳泉市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176) | 47 | [第 16 条 · 期限余量](数值规则.lean#L139) |
| [阳泉市电梯安全管理条例](原文/阳泉市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L154) |
| [阳泉市红色文化资源保护传承条例](原文/阳泉市红色文化资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4e7cd79d6b46) | 32 | [第 27 条 · 罚款区间](数值规则.lean#L167) |
| [阳泉市道路交通安全管理条例](原文/阳泉市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5) | 47 | [第 45 条 · 罚款区间](数值规则.lean#L180) |
| [阳泉市野外用火管理规定](原文/阳泉市野外用火管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4) | 19 | [第 16 条 · 罚款区间](数值规则.lean#L194) |
| [阳泉市集中供热条例](原文/阳泉市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e) | 40 | [第 35 条 · 罚款区间](数值规则.lean#L207) |
| [阳泉市非物质文化遗产条例](原文/阳泉市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60) | 25 | [25](施行日期.lean#L1) |
| [阳泉市黑热病防治规定](原文/阳泉市黑热病防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a) | 20 | [第 16 条 · 罚款区间](数值规则.lean#L223) |
| [阳泉市富硒农业发展促进条例](原文/阳泉市富硒农业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f) | 24 | — |
| [阳泉市文明行为促进条例](原文/阳泉市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d) | 38 | — |
| [阳泉市滹沱河流域生态修复与保护条例](原文/阳泉市滹沱河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0185295e263b2962) | 待核 | — |
