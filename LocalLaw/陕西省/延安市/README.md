# 延安市地方性法规

[返回陕西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **19 件**。其中 18 件合计 **728 条**，1 件条数待核。已开始 12 件，含 11 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [延安市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10)

按索引 2024-10-09 公布版本，2024-10-09 施行。

> 第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。

[第 38 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](延安市地方立法条例.lean#L13)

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

### [延安市魏长城保护条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161)

索引公布日 2026-09-30。

> 第二十四条　本条例自2026年12月1日起施行。

[第 24 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [延安市地方立法条例](原文/延安市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10) | 79 | [38](延安市地方立法条例.lean#L13) |
| [延安市养犬管理条例](原文/延安市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865) | 34 | [第 11 条 · 期限余量](数值规则.lean#L11) |
| [延安市农村供水用水条例](原文/延安市农村供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f) | 33 | [第 28 条 · 罚款区间](数值规则.lean#L25) |
| [延安市城市市容市貌管理条例](原文/延安市城市市容市貌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de) | 79 | [第 72 条 · 罚款区间](数值规则.lean#L38) |
| [延安市大气污染防治条例](原文/延安市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db) | 53 | [第 49 条 · 罚款区间](数值规则.lean#L51) |
| [延安市宝塔山保护条例](原文/延安市宝塔山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0) | 28 | [第 26 条 · 罚款区间](数值规则.lean#L64) |
| [延安市实施《陕西省延安革命旧址保护条例》办法](原文/延安市实施《陕西省延安革命旧址保护条例》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b) | 46 | [第 14 条 · 期限余量](数值规则.lean#L79) |
| [延安市延河流域水污染防治条例](原文/延安市延河流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d) | 42 | [第 36 条 · 罚款区间](数值规则.lean#L92) |
| [延安市文明行为促进条例](原文/延安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03) | 48 | [第 43 条 · 罚款区间](数值规则.lean#L105) |
| [延安市苹果产业高质量发展条例](原文/延安市苹果产业高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1) | 45 | [第 41 条 · 罚款区间](数值规则.lean#L118) |
| [延安市集中供热条例](原文/延安市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c) | 47 | [第 14 条 · 期限余量](数值规则.lean#L131) |
| [延安市魏长城保护条例](原文/延安市魏长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161) | 24 | [24](施行日期.lean#L1) |
| [延安市农村集体聚餐食品安全管理条例](原文/延安市农村集体聚餐食品安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d) | 26 | — |
| [延安市安塞腰鼓保护传承发展条例](原文/延安市安塞腰鼓保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec03d0490ed6) | 21 | — |
| [延安市海绵城市建设管理条例](原文/延安市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998) | 28 | — |
| [延安市物业服务管理条例](原文/延安市物业服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fa7f2d9017faa0425990587) | 待核 | — |
| [延安市行政审批中介服务规定](原文/延安市行政审批中介服务规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342651284118) | 18 | — |
| [延安市陕北民歌保护传承发展条例](原文/延安市陕北民歌保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b) | 32 | — |
| [延安市非物质文化遗产条例](原文/延安市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be) | 45 | — |
