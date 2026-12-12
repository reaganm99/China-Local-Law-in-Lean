# 秦皇岛市地方性法规

[返回河北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **21 件**。其中 21 件合计 **918 条**，0 件条数待核。已开始 17 件，含 16 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [秦皇岛市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06)

按索引 2024-07-30 公布版本，2024-07-30 施行。

> 第四十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等在秦皇岛人大网站或者《秦皇岛日报》上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 45 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](秦皇岛市制定地方性法规条例.lean#L13)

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

### [秦皇岛市城镇排水与污水处理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931)

索引公布日 2026-09-30。

> 第四十六条　本条例自2026年11月1日起施行。

[第 46 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [秦皇岛市制定地方性法规条例](原文/秦皇岛市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06) | 69 | [45](秦皇岛市制定地方性法规条例.lean#L13) |
| [秦皇岛市停车场管理条例](原文/秦皇岛市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08) | 45 | [第 36 条 · 罚款区间](数值规则.lean#L11) |
| [秦皇岛市入海河流污染防治条例](原文/秦皇岛市入海河流污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40) | 41 | [第 36 条 · 罚款区间](数值规则.lean#L24) |
| [秦皇岛市养犬管理条例](原文/秦皇岛市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902) | 46 | [第 17 条 · 期限余量](数值规则.lean#L38) |
| [秦皇岛市城镇排水与污水处理条例](原文/秦皇岛市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931) | 46 | [46](施行日期.lean#L1) |
| [秦皇岛市山海关古城保护条例](原文/秦皇岛市山海关古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59) | 37 | [第 32 条 · 罚款区间](数值规则.lean#L53) |
| [秦皇岛市市容管理条例](原文/秦皇岛市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900) | 60 | [第 41 条 · 罚款区间](数值规则.lean#L66) |
| [秦皇岛市文明行为促进条例](原文/秦皇岛市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d) | 41 | [第 31 条 · 罚款区间](数值规则.lean#L79) |
| [秦皇岛市旅游市场条例](原文/秦皇岛市旅游市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051) | 67 | [第 56 条 · 罚款区间](数值规则.lean#L92) |
| [秦皇岛市海水浴场管理条例](原文/秦皇岛市海水浴场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6) | 43 | [第 32 条 · 罚款区间](数值规则.lean#L105) |
| [秦皇岛市爱国卫生条例](原文/秦皇岛市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09) | 45 | [第 35 条 · 罚款区间](数值规则.lean#L118) |
| [秦皇岛市物业管理条例](原文/秦皇岛市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e) | 82 | [第 46 条 · 期限余量](数值规则.lean#L131) |
| [秦皇岛市电力设施保护条例](原文/秦皇岛市电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a) | 36 | [第 24 条 · 期限余量](数值规则.lean#L145) |
| [秦皇岛市碣石山葡萄酒产区保护条例](原文/秦皇岛市碣石山葡萄酒产区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c) | 28 | [第 27 条 · 罚款区间](数值规则.lean#L159) |
| [秦皇岛市长城保护条例](原文/秦皇岛市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6) | 31 | [第 24 条 · 罚款区间](数值规则.lean#L174) |
| [秦皇岛市餐厨废弃物管理条例](原文/秦皇岛市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L187) |
| [秦皇岛市饮用水水源地保护条例](原文/秦皇岛市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e) | 38 | [第 32 条 · 罚款区间](数值规则.lean#L200) |
| [秦皇岛市国际一流旅游城市促进条例](原文/秦皇岛市国际一流旅游城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676) | 58 | — |
| [秦皇岛市沿海防护林条例](原文/秦皇岛市沿海防护林条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d) | 40 | — |
| [秦皇岛市海岸线保护条例](原文/秦皇岛市海岸线保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ae5ef6390e) | 1 | — |
| [秦皇岛市海绵城市建设管理条例](原文/秦皇岛市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf) | 31 | — |
