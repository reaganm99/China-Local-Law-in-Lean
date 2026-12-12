# 玉树藏族自治州地方性法规

[返回青海省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 9 件合计 **431 条**，0 件条数待核。已开始 4 件，含 24 条规则和 1 条施行日。

## 原文与 Lean 形式化

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [玉树藏族自治州传统村落保护条例](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30)

索引公布日 2023-10-12，施行日 2023-11-01。

> 第十四条　申报、推荐县级、州级传统村落，应当提交所申报、推荐的传统村落的下列材料：
> （一）历史沿革、基本情况、地方特色和重要人物、事件等的说明；
> （二）不可移动文物、传统建筑的清单、说明；
> （三）选址格局和历史风貌的现状、文献资料；
> （四）非物质文化遗产项目和传统文化资源情况说明；
> （五）已采取的保护措施以及拟保护的范围、目标和要求；
> （六）村民会议或者村民代表会议同意申报的意见；
> （七）其他需要提交的材料。

[第 14 条 · 县级、州级传统村落申报或推荐材料 · 查看 Lean 形式化](玉树藏族自治州传统村落保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级、州级传统村落申报或推荐材料。按七项材料逐项核验，其中同意申报的意见可由村民会议或者村民代表会议作出。 -/
def article14MaterialsComplete
    (history inventory landscape heritage protection residentOpinion delegateOpinion otherMaterials : Bool) : Bool :=
  history && inventory && landscape && heritage && protection &&
    (residentOpinion || delegateOpinion) && otherMaterials

theorem article14_missing_both_meeting_opinions (history inventory landscape heritage protection other : Bool) :
    article14MaterialsComplete history inventory landscape heritage protection false false other = false := by
  simp [article14MaterialsComplete]

example : article14MaterialsComplete true true true true true false true true = true := by decide
example : article14MaterialsComplete true false true true true true false true = false := by decide
```

</details>

> 第十六条　传统村落所在地县（市）人民政府应当在传统村落名录公布之日起一年内组织住房和城乡建设等主管部门编制完成传统村落保护发展规划。
> 传统村落保护发展规划应当符合国土空间规划要求，并与文化和旅游、文物保护、生态环境保护、乡村建设等规划相衔接。
> 传统村落同时是历史文化名村并已编制历史文化名村保护规划的，可以不再编制传统村落保护发展规划。

[第 16 条 · 传统村落保护发展规划编制例外 · 查看 Lean 形式化](玉树藏族自治州传统村落保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统村落保护发展规划编制例外。传统村落同时属于历史文化名村并已有历史文化名村保护规划时，可免于另行编制。 -/
def article16SeparatePlanRequired (historicVillage historicProtectionPlanPrepared : Bool) : Bool :=
  !(historicVillage && historicProtectionPlanPrepared)

theorem article16_historic_village_without_plan :
    article16SeparatePlanRequired true false = true := by
  rfl

example : article16SeparatePlanRequired true true = false := by decide
example : article16SeparatePlanRequired false true = true := by decide
```

</details>

### [玉树藏族自治州促进藏医药发展条例](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0)

索引公布日 2024-08-16，施行日 2024-09-01。

> 第三十八条　州、县（市）人民政府应当将藏医药文化传承、保护、发展纳入文化产业发展规划，作为藏族文化（玉树）生态保护实验区建设内容，支持建设具有本地藏医药特色的博物馆、展示馆、体验馆和藏医药文化宣传教育基地，开展藏医药文化传播活动，推动藏医药文化产业发展。
> 鼓励创作富有藏医药文化特色的创意产品、文化精品和科普作品。鼓励和支持藏医药机构开展藏医药文化建设，弘扬藏医药文化核心价值和理念。

[第 38 条 · 文化传承保护发展规划 · 查看 Lean 形式化](玉树藏族自治州促进藏医药发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化传承保护发展规划。核对文化产业发展规划及文化生态保护实验区建设内容 -/
def culturalPlanningCovered (inIndustryPlan inPilotArea : Bool) : Bool :=
  inIndustryPlan && inPilotArea

theorem culture_requires_both_planning_measures (industry pilot : Bool) :
    culturalPlanningCovered industry pilot = true ↔
      industry = true ∧ pilot = true := by
  cases industry <;> cases pilot <;> decide

example : culturalPlanningCovered true true = true := by decide
example : culturalPlanningCovered false true = false := by decide
```

</details>

> 第四十三条　州、县（市）人民政府应当在卫生健康投入中统筹安排藏医药事业发展经费，加大扶持力度，设立藏医药发展专项资金，并纳入本级财政预算。

[第 43 条 · 发展经费与专项资金预算 · 查看 Lean 形式化](玉树藏族自治州促进藏医药发展条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展经费与专项资金预算。核对统筹安排发展经费、设立专项资金及纳入本级预算 -/
def developmentFundingCovered
    (coordinated supportIncreased specialFund sameLevelBudget : Bool) : Bool :=
  coordinated && supportIncreased && specialFund && sameLevelBudget

theorem special_fund_requires_same_level_budget (c i s : Bool) :
    developmentFundingCovered c i s false = false := by
  simp [developmentFundingCovered]

example : developmentFundingCovered true true true true = true := by decide
example : developmentFundingCovered true true false true = false := by decide
```

</details>

### [玉树藏族自治州无废城市建设促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8)

索引公布日 2026-10-10。

> 第五十条　本条例自2026年11月1日起施行。

[第 50 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [玉树藏族自治州传统村落保护条例](原文/玉树藏族自治州传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30) | 49 | [14](玉树藏族自治州传统村落保护条例.lean#L11) · [16](玉树藏族自治州传统村落保护条例.lean#L35) |
| [玉树藏族自治州促进藏医药发展条例](原文/玉树藏族自治州促进藏医药发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0) | 49 | [38](玉树藏族自治州促进藏医药发展条例.lean#L11) · [43](玉树藏族自治州促进藏医药发展条例.lean#L28) |
| [玉树藏族自治州人民代表大会及其常务委员会立法条例](原文/玉树藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b) | 62 | [第 3 条 · 分项义务](条文补录301.lean#L14) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L16) · [第 16 条 · 直接负责事项](条文补录801.lean#L11) · [第 27 条 · 过半数](条文补录101.lean#L13) · [第 29 条 · 条件许可行为](条文补录901.lean#L12) · [第 30 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 阶段义务](条文补录501.lean#L15) · [第 37 条 · 条件义务](条文补录401.lean#L28) · [第 39 条 · 数量下限](条文补录101.lean#L26) · [第 42 条 · 过半数](条文补录101.lean#L37) · [第 46 条 · 条件义务](条文补录401.lean#L41) · [第 48 条 · 主体许可行为](条文补录901.lean#L25) · [第 50 条 · 过半数](条文补录101.lean#L52) · [第 53 条 · 条件义务](条文补录401.lean#L54) · [第 54 条 · 主体许可行为](条文补录901.lean#L38) · [第 56 条 · 义务](行为规范001.lean#L20) · [第 58 条 · 义务](行为规范001.lean#L24) · [第 59 条 · 义务](行为规范001.lean#L28) · [第 61 条 · 条件义务](条文补录401.lean#L67) |
| [玉树藏族自治州无废城市建设促进条例](原文/玉树藏族自治州无废城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8) | 50 | [50](施行日期.lean#L1) |
| [玉树藏族自治州国际生态旅游目的地建设促进条例](原文/玉树藏族自治州国际生态旅游目的地建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563) | 49 | — |
| [玉树藏族自治州城镇管理条例](原文/玉树藏族自治州城镇管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c) | 79 | — |
| [玉树藏族自治州水资源保护条例](原文/玉树藏族自治州水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace) | 43 | — |
| [玉树藏族自治州石刻文化保护管理条例](原文/玉树藏族自治州石刻文化保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b) | 26 | — |
| [玉树藏族自治州野生动物保护条例](原文/玉树藏族自治州野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d) | 24 | — |
