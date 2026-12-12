# 铜川市地方性法规

[返回陕西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **475 条**，0 件条数待核。已开始 13 件，含 36 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [铜川市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e)

按索引 2024-08-06 公布版本，2024-08-06 施行。

> 第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。

[第 32 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](铜川市地方立法条例.lean#L13)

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

### [铜川市魏长城保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480)

索引公布日 2026-09-28。

> 第二十七条　本条例自2026年12月1日起施行。

[第 27 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [铜川市地方立法条例](原文/铜川市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e) | 83 | [32](铜川市地方立法条例.lean#L13) · [第 74 条 · 任一情形](条文补录001.lean#L94) · [第 75 条 · 日数余量](条文补录001.lean#L112) · [第 76 条 · 日数余量](条文补录001.lean#L125) |
| [铜川市中医药发展促进条例](原文/铜川市中医药发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9e4e41390d15) | 16 | [第 16 条 · 施行日](条文补录001.lean#L14) |
| [铜川市养犬管理条例](原文/铜川市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66) | 21 | [第 7 条 · 日数余量](条文补录001.lean#L27) · [第 8 条 · 期限余量](数值规则.lean#L11) · [第 15 条 · 任一情形](条文补录001.lean#L42) · [第 16 条 · 罚款区间](条文补录001.lean#L65) · [第 21 条 · 施行日](条文补录001.lean#L81) |
| [铜川市城市生活饮用水二次供水管理条例](原文/铜川市城市生活饮用水二次供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde) | 33 | [第 20 条 · 工作日数余量](条文补录001.lean#L138) · [第 24 条 · 罚款区间](条文补录001.lean#L152) · [第 25 条 · 罚款区间](条文补录001.lean#L165) · [第 26 条 · 罚款区间](数值规则.lean#L26) · [第 27 条 · 罚款区间](条文补录001.lean#L179) · [第 28 条 · 罚款区间](条文补录001.lean#L192) · [第 33 条 · 施行日](条文补录001.lean#L206) |
| [铜川市大气污染防治条例](原文/铜川市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830) | 37 | [第 27 条 · 罚款区间](数值规则.lean#L39) · [第 31 条 · 罚款区间](条文补录001.lean#L219) · [第 32 条 · 罚款区间](条文补录001.lean#L237) · [第 34 条 · 罚款区间](条文补录001.lean#L250) |
| [铜川市文明行为促进条例](原文/铜川市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266) | 42 | [第 37 条 · 任一情形](条文补录001.lean#L263) · [第 38 条 · 罚款区间](数值规则.lean#L52) |
| [铜川市河道管理条例](原文/铜川市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab) | 42 | [第 31 条 · 罚款区间](条文补录001.lean#L278) · [第 33 条 · 罚款区间](数值规则.lean#L65) · [第 34 条 · 罚款区间](条文补录001.lean#L294) · [第 35 条 · 罚款区间](条文补录001.lean#L307) |
| [铜川市海绵城市建设管理条例](原文/铜川市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9) | 26 | [第 15 条 · 罚款区间](数值规则.lean#L78) · [第 26 条 · 施行日](条文补录001.lean#L321) |
| [铜川市生活垃圾分类管理条例](原文/铜川市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd656d4923479) | 57 | [第 51 条 · 罚款区间](条文补录001.lean#L334) · [第 52 条 · 罚款区间](数值规则.lean#L94) |
| [铜川市耀州窑陶瓷发展促进条例](原文/铜川市耀州窑陶瓷发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad) | 22 | [第 22 条 · 施行日](条文补录001.lean#L349) |
| [铜川市陕甘边根据地照金革命旧址保护条例](原文/铜川市陕甘边根据地照金革命旧址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9) | 41 | [第 20 条 · 禁止行为](条文补录001.lean#L362) · [第 32 条 · 罚款区间](条文补录001.lean#L383) · [第 33 条 · 罚款区间](数值规则.lean#L109) · [第 34 条 · 罚款区间](条文补录001.lean#L398) · [第 35 条 · 罚款区间](条文补录001.lean#L411) · [第 36 条 · 罚款区间](条文补录001.lean#L424) |
| [铜川市饮用水水源地保护条例](原文/铜川市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39) | 18 | [第 12 条 · 罚款区间](数值规则.lean#L124) · [第 13 条 · 罚款区间](条文补录001.lean#L440) · [第 14 条 · 罚款区间](条文补录001.lean#L457) · [第 18 条 · 施行日](条文补录001.lean#L471) |
| [铜川市魏长城保护条例](原文/铜川市魏长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480) | 27 | [27](施行日期.lean#L1) |
| [铜川市野生鸟类保护规定](原文/铜川市野生鸟类保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28e6bb120221) | 10 | — |
