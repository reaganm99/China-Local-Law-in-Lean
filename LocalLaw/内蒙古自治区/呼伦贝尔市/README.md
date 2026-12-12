# 呼伦贝尔市地方性法规

[返回内蒙古自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **597 条**，0 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [呼伦贝尔市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844)

按索引 2024-06-05 公布版本，2024-06-05 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其修改的说明向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](呼伦贝尔市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [呼伦贝尔市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2)

索引公布日 2025-08-08。

> 第四十四条　本条例自2025年11月1日起施行。

[第 44 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251101 day

theorem boundary : ¬ started 20251031 ∧ started 20251101 := by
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
| [呼伦贝尔市人民代表大会及其常务委员会立法条例](原文/呼伦贝尔市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844) | 71 | [39](呼伦贝尔市人民代表大会及其常务委员会立法条例.lean#L13) |
| [内蒙古大兴安岭汗马国家级自然保护区条例](原文/内蒙古大兴安岭汗马国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883) | 22 | [第 18 条 · 罚款区间](数值规则.lean#L11) |
| [呼伦贝尔市乡村人居环境建设管理条例](原文/呼伦贝尔市乡村人居环境建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e) | 72 | [第 67 条 · 罚款区间](数值规则.lean#L25) |
| [呼伦贝尔市历史建筑保护条例](原文/呼伦贝尔市历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd7b9c9d0378) | 37 | [第 18 条 · 期限余量](数值规则.lean#L38) |
| [呼伦贝尔市城市养犬管理条例](原文/呼伦贝尔市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331) | 37 | [第 16 条 · 期限余量](数值规则.lean#L51) |
| [呼伦贝尔市城市市容和环境卫生管理条例](原文/呼伦贝尔市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118eac83e0e45) | 50 | [第 42 条 · 罚款区间](数值规则.lean#L66) |
| [呼伦贝尔市城镇绿化条例](原文/呼伦贝尔市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed) | 37 | [第 29 条 · 期限余量](数值规则.lean#L79) |
| [呼伦贝尔市大气污染防治条例](原文/呼伦贝尔市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706) | 39 | [第 25 条 · 期限余量](数值规则.lean#L92) |
| [呼伦贝尔市海拉尔国家森林公园樟子松保护条例](原文/呼伦贝尔市海拉尔国家森林公园樟子松保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773) | 23 | [第 21 条 · 罚款区间](数值规则.lean#L106) |
| [呼伦贝尔市电梯安全管理条例](原文/呼伦贝尔市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2) | 44 | [44](施行日期.lean#L1) |
| [呼伦贝尔市绿色矿山建设管理条例](原文/呼伦贝尔市绿色矿山建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1) | 41 | [第 39 条 · 罚款区间](数值规则.lean#L121) |
| [呼伦贝尔市集中式饮用水水源保护条例](原文/呼伦贝尔市集中式饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b) | 34 | [第 32 条 · 罚款区间](数值规则.lean#L134) |
| [呼伦贝尔市非物质文化遗产代表性传承人保护管理条例](原文/呼伦贝尔市非物质文化遗产代表性传承人保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8) | 29 | [第 14 条 · 期限余量](数值规则.lean#L147) |
| [呼伦贝尔市文明祭祀条例](原文/呼伦贝尔市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d) | 18 | — |
| [呼伦贝尔市文明行为促进条例](原文/呼伦贝尔市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b710d624d07e2) | 43 | — |
