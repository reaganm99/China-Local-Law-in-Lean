# 果洛藏族自治州地方性法规

[返回青海省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **3 件**。其中 3 件合计 **155 条**，0 件条数待核。已开始 3 件，含 17 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [果洛藏族自治州促进藏医药发展条例](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f)

索引公布日 2024-08-15，施行日 2024-09-01。

> 第四条　州、县人民政府应当将藏医药事业纳入国民经济和社会发展规划、国土空间规划，统筹藏医药区域发展布局，建立健全藏医药管理体系、服务体系、产业体系和保障体系，推进藏医药与经济社会协调发展。

[第 4 条 · 州县政府的规划编制 · 查看 Lean 形式化](果洛藏族自治州促进藏医药发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州县政府的规划编制。州、县人民政府应将藏医药事业同时纳入国民经济和社会发展规划、国土空间规划。 -/
def includedInBothDevelopmentPlans (inSocioeconomicPlan inSpatialPlan : Bool) : Prop :=
  inSocioeconomicPlan = true ∧ inSpatialPlan = true

theorem sectorIncludedInSpatialPlan {inSocioeconomicPlan inSpatialPlan : Bool}
    (h : includedInBothDevelopmentPlans inSocioeconomicPlan inSpatialPlan) :
    inSpatialPlan = true :=
  h.2

example : includedInBothDevelopmentPlans true true := by unfold includedInBothDevelopmentPlans; decide
example : ¬ includedInBothDevelopmentPlans true false := by unfold includedInBothDevelopmentPlans; decide
```

</details>

> 第四十三条　州、县人民政府应当为藏医药传承创新发展提供政策支持和条件保障，将藏医药发展经费纳入本级财政预算，设立藏医药传承创新发展专项资金，重点用于藏药材种植养殖、资源保护、良种繁育、藏医药服务、传承创新、机构发展、教育科研、成果转化、文化及产业发展。

[第 43 条 · 州县政府的预算与专项资金 · 查看 Lean 形式化](果洛藏族自治州促进藏医药发展条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州县政府的预算与专项资金。州、县政府应将发展经费纳入本级财政预算，并设立传承创新发展专项资金。 -/
def meetsBudgetAndFundDuties (inOwnLevelBudget hasDedicatedFund : Bool) : Prop :=
  inOwnLevelBudget = true ∧ hasDedicatedFund = true

theorem dedicatedFundRequiresBudgetInclusion :
    ¬ meetsBudgetAndFundDuties false true := by unfold meetsBudgetAndFundDuties; decide

example : meetsBudgetAndFundDuties true true := by unfold meetsBudgetAndFundDuties; decide
example : ¬ meetsBudgetAndFundDuties true false := by unfold meetsBudgetAndFundDuties; decide
```

</details>

### [果洛藏族自治州全域无垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee)

索引公布日 2026-08-20。

> 第三十七条　本条例自2026年9月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [果洛藏族自治州促进藏医药发展条例](原文/果洛藏族自治州促进藏医药发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f) | 50 | [4](果洛藏族自治州促进藏医药发展条例.lean#L11) · [43](果洛藏族自治州促进藏医药发展条例.lean#L27) |
| [果洛藏族自治州人民代表大会及其常务委员会立法条例](原文/果洛藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2d4945bc42c6) | 68 | [第 21 条 · 条件义务](条文补录401.lean#L15) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 29 条 · 过半数](条文补录101.lean#L13) · [第 33 条 · 条件许可行为](条文补录901.lean#L12) · [第 34 条 · 条件义务](条文补录401.lean#L28) · [第 40 条 · 条件许可行为](条文补录901.lean#L25) · [第 42 条 · 条件义务](条文补录401.lean#L41) · [第 46 条 · 过半数](条文补录101.lean#L26) · [第 51 条 · 分句条件义务](条文补录601.lean#L14) · [第 53 条 · 过半数](条文补录101.lean#L41) · [第 58 条 · 期限余量](数值规则.lean#L11) · [第 59 条 · 日数余量](条文补录001.lean#L14) · [第 60 条 · 条件义务](条文补录401.lean#L54) · [第 65 条 · 义务](行为规范001.lean#L12) · [第 67 条 · 义务](行为规范001.lean#L16) |
| [果洛藏族自治州全域无垃圾管理条例](原文/果洛藏族自治州全域无垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee) | 37 | [37](施行日期.lean#L1) |
