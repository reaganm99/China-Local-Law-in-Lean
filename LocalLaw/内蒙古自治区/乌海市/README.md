# 乌海市地方性法规

[返回内蒙古自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **439 条**，0 件条数待核。已开始 10 件，含 9 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [乌海市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834)

按索引 2024-06-07 公布版本，2024-06-07 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](乌海市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [乌海市海勃湾生态涵养区保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95)

索引公布日 2026-08-05。

> 第三十五条　本条例自2026年8月15日起施行。

[第 35 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260815 day

theorem boundary : ¬ started 20260814 ∧ started 20260815 := by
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
| [乌海市人民代表大会及其常务委员会立法条例](原文/乌海市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834) | 71 | [39](乌海市人民代表大会及其常务委员会立法条例.lean#L13) |
| [乌海市住宅物业管理条例](原文/乌海市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa) | 49 | [第 21 条 · 期限余量](数值规则.lean#L11) |
| [乌海市养犬管理条例](原文/乌海市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8) | 42 | [第 19 条 · 期限余量](数值规则.lean#L27) |
| [乌海市地下水保护条例](原文/乌海市地下水保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8) | 31 | [第 28 条 · 罚款区间](数值规则.lean#L40) |
| [乌海市城市综合管理条例](原文/乌海市城市综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5) | 46 | [第 43 条 · 罚款区间](数值规则.lean#L53) |
| [乌海市工业用地土壤污染防治条例](原文/乌海市工业用地土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L66) |
| [乌海市海勃湾生态涵养区保护条例](原文/乌海市海勃湾生态涵养区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95) | 35 | [35](施行日期.lean#L1) |
| [乌海市矿区环境综合治理条例](原文/乌海市矿区环境综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7) | 41 | [第 39 条 · 罚款区间](数值规则.lean#L81) |
| [乌海市节约用水条例](原文/乌海市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a) | 39 | [第 37 条 · 罚款区间](数值规则.lean#L96) |
| [乌海市黄河河道保护和管理条例](原文/乌海市黄河河道保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78) | 32 | [第 29 条 · 罚款区间](数值规则.lean#L109) |
| [乌海市促进可降解材料产业发展条例](原文/乌海市促进可降解材料产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7) | 20 | — |
