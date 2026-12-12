# 甘孜藏族自治州地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **6 件**。其中 6 件合计 **232 条**，0 件条数待核。已开始 3 件，含 22 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [甘孜藏族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10)

按索引 2025-04-02 公布版本，2025-04-02 施行。

> 第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 37 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](甘孜藏族自治州人民代表大会及其常务委员会立法条例.lean#L13)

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

### [甘孜藏族自治州饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b)

索引公布日 2025-11-28。

> 第二十九条　本条例自2026年3月11日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260311 day

theorem boundary : ¬ started 20260310 ∧ started 20260311 := by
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
| [甘孜藏族自治州人民代表大会及其常务委员会立法条例](原文/甘孜藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10) | 48 | [第 4 条 · 分项义务](条文补录301.lean#L14) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 义务](行为规范001.lean#L20) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 条件义务](条文补录401.lean#L41) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 条件义务](条文补录401.lean#L54) · [第 27 条 · 日数余量](条文补录001.lean#L14) · [第 35 条 · 阶段义务](条文补录501.lean#L15) · [37](甘孜藏族自治州人民代表大会及其常务委员会立法条例.lean#L13) · [第 38 条 · 过半数](条文补录101.lean#L26) · [第 45 条 · 阶段义务](条文补录501.lean#L28) · [第 46 条 · 条件义务](条文补录401.lean#L67) |
| [甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定](原文/甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7) | 28 | [第 3 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 4 条 · 分项义务](条文补录301.lean#L36) · [第 9 条 · 全部条件](条文补录001.lean#L30) · [第 11 条 · 禁止行为](条文补录001.lean#L49) · [第 14 条 · 条件义务](条文补录401.lean#L80) · [第 15 条 · 阶段义务](条文补录501.lean#L41) · [第 23 条 · 罚款区间](数值规则.lean#L11) |
| [甘孜藏族自治州饮用水水源保护条例](原文/甘孜藏族自治州饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b) | 29 | [29](施行日期.lean#L1) |
| [甘孜藏族自治州传统村落保护与利用条例](原文/甘孜藏族自治州传统村落保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f) | 40 | — |
| [甘孜藏族自治州文明行为促进条例](原文/甘孜藏族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc) | 34 | — |
| [甘孜藏族自治州森林草原防灭火条例](原文/甘孜藏族自治州森林草原防灭火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454) | 53 | — |
