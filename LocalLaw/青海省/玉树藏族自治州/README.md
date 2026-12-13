# 玉树藏族自治州地方性法规

[返回青海省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 9 件合计 **431 条**，0 件条数待核。已开始 9 件，含 71 条规则和 1 条施行日。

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

### [玉树藏族自治州国际生态旅游目的地建设促进条例](https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563)

索引公布日 2022-12-30，施行日 2023-01-01。

> 第十四条　县（市）人民政府有关部门应当在城镇道路、公路上设置标准化的旅游交通标识牌、景区（点）指示牌和未开发、未开放区域警示牌。
> 景区（点）管理机构应当在景区（点）设置标准化的标识牌、说明牌、安全警示牌和国际标准的旅游公共信息图形符号，并在显著位置公示服务项目、收费标准和旅游咨询、救助、投诉电话及微信公众号等。
> 标识标牌应当同时使用藏文、中文和英文。有国际通用标识的，优先使用国际通用标识。

[第 14 条 · 第三款 · 查看 Lean 形式化](玉树藏族自治州国际生态旅游目的地建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。标识标牌同时使用藏文、中文和英文；有国际通用标识时优先使用。 -/
def signageMeetsRequirements (tibetan chinese english internationalAvailable internationalPreferred : Bool) : Bool :=
  tibetan && chinese && english && (!internationalAvailable || internationalPreferred)

theorem internationalSymbolDoesNotReplaceLanguages (tibetan chinese english : Bool)
    (compliant : signageMeetsRequirements tibetan chinese english true true = true) :
    tibetan = true ∧ chinese = true ∧ english = true := by
  cases tibetan <;> cases chinese <;> cases english <;>
    simp_all [signageMeetsRequirements]

example : signageMeetsRequirements true true true false false = true := by decide
example : signageMeetsRequirements true true true true false = false := by decide
```

</details>

> 第十九条　州、县（市）人民政府应当按照国际生态旅游标准和国家生态空间管控要求，依据资源禀赋、地理环境、市场潜力和生态旅游景区开发与经营管理规范，依法建设国际生态旅游重点景区（点）。
> 国际生态旅游重点景区（点）应当将接待游客的数量控制在景区主管部门核定的最大承载量以内。

[第 19 条 · 第二款 · 查看 Lean 形式化](玉树藏族自治州国际生态旅游目的地建设促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。国际生态旅游重点景区（点）的接待人数不得超过景区主管部门核定的最大承载量。 -/
def visitorCountWithinCapacity (visitors approvedCapacity : Nat) : Prop :=
  visitors ≤ approvedCapacity

theorem approvalCapacityBoundary (capacity : Nat) :
    visitorCountWithinCapacity capacity capacity ∧
      ¬ visitorCountWithinCapacity (capacity + 1) capacity := by
  constructor
  · exact Nat.le_refl capacity
  · exact Nat.not_succ_le_self capacity

example : visitorCountWithinCapacity 800 800 := by unfold visitorCountWithinCapacity; decide
example : ¬ visitorCountWithinCapacity 801 800 := by unfold visitorCountWithinCapacity; decide
```

</details>

### [玉树藏族自治州城镇管理条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c)

索引公布日 2020-08-01，施行日 2020-09-01。

> 第二十九条　在城镇区域内承运煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的，应当按照规定路线、时段、速度遮盖或者密闭运输，不得泄漏、遗撒，污染路面。

[第 29 条 · 城镇区域内承运条文所列散装、流体物料 · 查看 Lean 形式化](玉树藏族自治州城镇管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇区域内承运条文所列散装、流体物料。运输须遵守规定路线、时段和速度，采取遮盖或者密闭措施，且不得泄漏、遗撒或污染路面。 -/
def bulkTransportCompliant (routeOk timeOk speedOk covered sealed leaked spilled roadPolluted : Bool) : Bool :=
  routeOk && timeOk && speedOk && (covered || sealed) &&
    !leaked && !spilled && !roadPolluted

theorem spillageDefeatsTransportCompliance (routeOk timeOk speedOk covered sealed leaked roadPolluted : Bool) :
    bulkTransportCompliant routeOk timeOk speedOk covered sealed leaked true roadPolluted = false := by
  simp [bulkTransportCompliant]

example : bulkTransportCompliant true true true false true false false false = true := by decide
example : bulkTransportCompliant true true true false false false false false = false := by decide
```

</details>

> 第四十五条　县（市）人民政府根据城镇管理工作需要，在不影响城镇容貌和环境卫生、消防安全、道路通行和居民生活的前提下，可以划定临时设摊经营区域，由城镇管理主管部门负责监督管理。
> 在临时设摊经营区域摆设摊点的经营者，应当按照城镇管理主管部门规定的地点、时段、范围和卫生等管理要求，文明有序经营。

[第 45 条 · 县（市）政府划定临时设摊经营区域，以及区域内摊点经营 · 查看 Lean 形式化](玉树藏族自治州城镇管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（市）政府划定临时设摊经营区域，以及区域内摊点经营。划区须基于城镇管理需要，并符合城镇容貌、环境卫生、消防安全、道路通行及居民生活方面的前提。区内经营须遵守规定地点、时段、范围、卫生等要求并保持文明有序。 -/
def temporaryStallDesignationAllowed (needed appearanceOk sanitationOk fireSafetyOk accessOk residentsOk : Bool) : Bool :=
  needed && appearanceOk && sanitationOk && fireSafetyOk && accessOk && residentsOk

def temporaryStallOperationCompliant (placeOk timeOk areaOk hygieneOk otherRequirementsOk orderly : Bool) : Bool :=
  placeOk && timeOk && areaOk && hygieneOk && otherRequirementsOk && orderly

theorem roadObstructionPrecludesStallDesignation (needed appearanceOk sanitationOk fireSafetyOk residentsOk : Bool) :
    temporaryStallDesignationAllowed needed appearanceOk sanitationOk fireSafetyOk false residentsOk = false := by
  simp [temporaryStallDesignationAllowed]

example : temporaryStallDesignationAllowed true true true true true true = true := by decide
example : temporaryStallDesignationAllowed true true true true false true = false := by decide
example : temporaryStallOperationCompliant true true true true true true = true := by decide
example : temporaryStallOperationCompliant true false true true true true = false := by decide
```

</details>

### [玉树藏族自治州无废城市建设促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8)

索引公布日 2026-10-10，施行日 2026-11-01。

> 第二十二条　旅游景区、户外营地、自驾线路以及公共活动举办场所的经营管理者，应当按规定配置垃圾分类投放、收集和转运设施，并开展垃圾减量与分类宣传告知工作。

[第 22 条 · 经营管理者的设施和告知义务 · 查看 Lean 形式化](玉树藏族自治州无废城市建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营管理者的设施和告知义务。旅游景区、户外营地、自驾线路及公共活动场所应依规配置三类设施，并开展减量与分类宣传告知 -/
def wasteFacilityCompliance (placement collection transfer notice : Prop) : Prop :=
  placement ∧ collection ∧ transfer ∧ notice

theorem missingTransferPrecludesCompliance
    (placement collection transfer notice : Prop) (missing : ¬ transfer) :
    ¬ wasteFacilityCompliance placement collection transfer notice := by
  intro compliance
  exact missing compliance.2.2.1

example : wasteFacilityCompliance True True True True := by
  unfold wasteFacilityCompliance
  decide

example : ¬ wasteFacilityCompliance True True False True := by
  unfold wasteFacilityCompliance
  decide
```

</details>

> 第四十五条　任何单位和个人都有权对违反固体废物污染防治规定的行为进行投诉、举报。有关部门应当公布投诉举报渠道，依法及时处理并反馈结果。对查证属实、符合奖励条件的举报，应当按照有关规定给予奖励。有关部门应当依法保护举报人的个人信息与合法权益。

[第 45 条 · 举报奖励条件 · 查看 Lean 形式化](玉树藏族自治州无废城市建设促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报奖励条件。查证属实且符合规定奖励条件的举报，应按规定给予奖励 -/
def reportRewardDue (verified meetsRewardCriteria : Prop) : Prop :=
  verified ∧ meetsRewardCriteria

theorem rewardRequiresVerification (verified meetsRewardCriteria : Prop)
    (eligible : reportRewardDue verified meetsRewardCriteria) :
    verified := eligible.1

example : reportRewardDue True True := by
  unfold reportRewardDue
  decide

example : ¬ reportRewardDue False True := by
  unfold reportRewardDue
  decide

example : ¬ reportRewardDue True False := by
  unfold reportRewardDue
  decide
```

</details>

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

### [玉树藏族自治州水资源保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace)

索引公布日 2024-10-18，施行日 2024-11-01。

> 第十九条　州、县（市）人民政府水行政主管部门对取用水户实行计划用水管理，及时核定下达取用水户的年度用水计划。年度用水计划需要调整的，应当经州、县（市）人民政府水行政主管部门重新核定。
> 下列单位和个人应当纳入计划用水管理：
> （一）使用公共供水且月用水量达到一百立方米以上的；
> （二）经营性洗浴、游泳、水上娱乐、洗车等特殊用水的；
> （三）其他根据法律、法规规定应当纳入计划用水管理的情形。

[第 19 条 · 第二款 · 查看 Lean 形式化](玉树藏族自治州水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。公共供水月用水量达到一百立方米，或属于特殊用水，或存在其他法定情形，任一情形即纳入计划用水管理。 -/
def plannedUse (publicSupply : Bool) (monthlyCubicMetres : Nat)
    (specialUse otherStatutoryCase : Bool) : Prop :=
  (publicSupply = true ∧ 100 ≤ monthlyCubicMetres) ∨
    specialUse = true ∨ otherStatutoryCase = true

theorem plannedUseAtThreshold (specialUse otherStatutoryCase : Bool) :
    plannedUse true 100 specialUse otherStatutoryCase := by
  exact Or.inl ⟨rfl, Nat.le_refl 100⟩

example : ¬ plannedUse true 99 false false := by
  unfold plannedUse
  decide

example : plannedUse false 10 true false := by
  unfold plannedUse
  decide
```

</details>

> 第二十三条　州、县（市）人民政府水行政主管部门应当加强对地下水取水情况的监督检查。
> 在公共供水管网覆盖范围内能够满足用水需求的地区，单位和个人原有的自备水井应当逐步关闭。
> 任何单位和个人不得向废弃水井排放或者倾倒污水、垃圾、废渣以及其他废弃物。废弃水井所属单位或者个人应当采取封填等措施进行处理，防止污染地下水。

[第 23 条 · 第二款 · 查看 Lean 形式化](玉树藏族自治州水资源保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。公共供水管网覆盖且足以满足用水需求时，单位和个人原有自备水井应逐步关闭。 -/
def gradualWellClosureRequired (covered meetsDemand existingSelfSupplyWell : Bool) : Prop :=
  covered = true ∧ meetsDemand = true ∧ existingSelfSupplyWell = true

theorem insufficientSupplyBlocksClosureRule (covered existingSelfSupplyWell : Bool) :
    ¬ gradualWellClosureRequired covered false existingSelfSupplyWell := by
  simp [gradualWellClosureRequired]

example : gradualWellClosureRequired true true true := by
  unfold gradualWellClosureRequired
  decide

example : ¬ gradualWellClosureRequired false true true := by
  unfold gradualWellClosureRequired
  decide
```

</details>

### [玉树藏族自治州石刻文化保护管理条例](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b)

索引公布日 2019-10-28，施行日 2019-11-01。

> 第六条　州、县（市）人民政府应当建立石刻文化保护管理责任检查评估机制，定期对保护管理责任落实情况进行检查评估，发现问题应当限期治理。

[第 6 条 · 州、县（市）人民政府的检查评估和限期治理 · 查看 Lean 形式化](玉树藏族自治州石刻文化保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州、县（市）人民政府的检查评估和限期治理。应建立责任检查评估机制并开展定期检查评估，发现问题时还应限期治理。 -/
def assessmentCompliant (mechanism periodic foundProblem deadlineRemedy : Bool) : Bool :=
  mechanism && periodic && (!foundProblem || deadlineRemedy)

theorem assessmentAfterFinding (mechanism periodic deadlineRemedy : Bool) :
    assessmentCompliant mechanism periodic true deadlineRemedy =
      (mechanism && periodic && deadlineRemedy) := by
  rfl

example : assessmentCompliant true true false false = true := by decide
example : assessmentCompliant true true true false = false := by decide
```

</details>

> 第十四条　州、县（市）人民政府对纳入旅游发展规划或者辟为参观游览场所的石刻类文物保护单位，应当加强基础设施建设和环境卫生管理服务，统一规划石刻文物保护范围和建设控制地带内的商业业态、经营服务网点，使店铺招牌、门面装修等与石刻文物整体风貌相协调。

[第 14 条 · 纳入旅游发展规划或者辟为参观游览场所的石刻类文物保护单位 · 查看 Lean 形式化](玉树藏族自治州石刻文化保护管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纳入旅游发展规划或者辟为参观游览场所的石刻类文物保护单位。两类情形任有其一即触发政府管理要求，涵盖基础设施、环境卫生管理服务、商业与服务网点规划以及风貌协调。 -/
def tourismManagementCompliant
    (inTourismPlan visitorSite infrastructure sanitation businessPlan consistentAppearance : Bool) :
    Bool :=
  (!(inTourismPlan || visitorSite)) ||
    (infrastructure && sanitation && businessPlan && consistentAppearance)

theorem visitorSiteRequirements
    (inTourismPlan infrastructure sanitation businessPlan consistentAppearance : Bool) :
    tourismManagementCompliant inTourismPlan true infrastructure sanitation
        businessPlan consistentAppearance =
      (infrastructure && sanitation && businessPlan && consistentAppearance) := by
  cases inTourismPlan <;> rfl

example : tourismManagementCompliant false true true true true true = true := by decide
example : tourismManagementCompliant true false true true false true = false := by decide
```

</details>

### [玉树藏族自治州野生动物保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d)

索引公布日 2024-12-11，施行日 2025-01-01。

> 第四条　州、县（市）人民政府负责本行政区域内野生动物及其栖息地保护工作，将野生动物及其栖息地保护纳入国民经济和社会发展规划，制定野生动物及其栖息地相关保护规划和措施，保障野生动物保护所需经费。
> 乡镇人民政府、街道办事处应当协助上级人民政府做好野生动物保护的有关工作。
> 村（居）民委员会协助做好本辖区内野生动物保护的有关工作。

[第 4 条 · 第一款 · 查看 Lean 形式化](玉树藏族自治州野生动物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。将保护纳入发展规划，制定相关保护规划和措施并保障保护经费。 -/
def article4PlanningAndFunding (included planned measures funded : Bool) : Prop :=
  included = true ∧ planned = true ∧ measures = true ∧ funded = true

theorem article4_requires_funding (included planned measures : Bool) :
    ¬ article4PlanningAndFunding included planned measures false := by
  simp [article4PlanningAndFunding]

example : article4PlanningAndFunding true true true true := by
  simp [article4PlanningAndFunding]

example : ¬ article4PlanningAndFunding true false true true := by
  simp [article4PlanningAndFunding]
```

</details>

> 第七条　任何组织和个人有保护野生动物及其栖息地的义务，有权举报违反野生动物保护法律法规的行为。
> 州、县（市）人民政府野生动物保护主管部门和其他有关部门应当建立举报制度，设立并公布野生动物违法行为举报方式；对接到的举报，及时依法处理，并将处理结果及时反馈举报人。

[第 7 条 · 第二款 · 查看 Lean 形式化](玉树藏族自治州野生动物保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。有关部门建立举报制度、设立并公布举报方式。收到举报后须及时依法处理并及时反馈。 -/
def article7ReportingDuties
    (system channelEstablished channelPublished received handled feedback : Bool) : Prop :=
  system = true ∧ channelEstablished = true ∧ channelPublished = true ∧
    (received = true → handled = true ∧ feedback = true)

theorem article7_received_requires_feedback
    (system channelEstablished channelPublished handled : Bool) :
    ¬ article7ReportingDuties system channelEstablished channelPublished true handled false := by
  simp [article7ReportingDuties]

example : article7ReportingDuties true true true false false false := by
  simp [article7ReportingDuties]

example : ¬ article7ReportingDuties true true true true false true := by
  simp [article7ReportingDuties]
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [玉树藏族自治州传统村落保护条例](原文/玉树藏族自治州传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30) | 49 | [14](玉树藏族自治州传统村落保护条例.lean#L11) · [16](玉树藏族自治州传统村落保护条例.lean#L35) |
| [玉树藏族自治州促进藏医药发展条例](原文/玉树藏族自治州促进藏医药发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0) | 49 | [38](玉树藏族自治州促进藏医药发展条例.lean#L11) · [43](玉树藏族自治州促进藏医药发展条例.lean#L28) |
| [玉树藏族自治州国际生态旅游目的地建设促进条例](原文/玉树藏族自治州国际生态旅游目的地建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563) | 49 | [14](玉树藏族自治州国际生态旅游目的地建设促进条例.lean#L11) · [19](玉树藏族自治州国际生态旅游目的地建设促进条例.lean#L30) |
| [玉树藏族自治州城镇管理条例](原文/玉树藏族自治州城镇管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c) | 79 | [29](玉树藏族自治州城镇管理条例.lean#L11) · [45](玉树藏族自治州城镇管理条例.lean#L27) |
| [玉树藏族自治州无废城市建设促进条例](原文/玉树藏族自治州无废城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8) | 50 | [22](玉树藏族自治州无废城市建设促进条例.lean#L11) · [45](玉树藏族自治州无废城市建设促进条例.lean#L33) · [50](施行日期.lean#L1) |
| [玉树藏族自治州水资源保护条例](原文/玉树藏族自治州水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace) | 43 | [19](玉树藏族自治州水资源保护条例.lean#L11) · [23](玉树藏族自治州水资源保护条例.lean#L37) |
| [玉树藏族自治州石刻文化保护管理条例](原文/玉树藏族自治州石刻文化保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b) | 26 | [6](玉树藏族自治州石刻文化保护管理条例.lean#L11) · [14](玉树藏族自治州石刻文化保护管理条例.lean#L27) |
| [玉树藏族自治州野生动物保护条例](原文/玉树藏族自治州野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d) | 24 | [4](玉树藏族自治州野生动物保护条例.lean#L11) · [7](玉树藏族自治州野生动物保护条例.lean#L31) |
| [玉树藏族自治州人民代表大会及其常务委员会立法条例](原文/玉树藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 3 条 · 分项义务](条文补录301.lean#L14) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L16) · [第 7 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 行使条件与依据](条文补录2101.lean#L12) · [第 11 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 12 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 14 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 15 条 · 明示途径核对](条文补录2701.lean#L12) · [第 16 条 · 直接负责事项](条文补录801.lean#L11) · [第 17 条 · 并列行为核对](条文补录2301.lean#L26) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 22 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 24 条 · 报告报送要求](条文补录2401.lean#L11) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 27 条 · 过半数](条文补录101.lean#L13) · [第 28 条 · 登记备案要求](条文补录2401.lean#L24) · [第 29 条 · 条件许可行为](条文补录901.lean#L12) · [第 30 条 · 条件义务](条文补录401.lean#L15) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 32 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 33 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 35 条 · 阶段义务](条文补录501.lean#L15) · [第 36 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 37 条 · 条件义务](条文补录401.lean#L28) · [第 38 条 · 报告报送要求](条文补录2401.lean#L37) · [第 39 条 · 数量下限](条文补录101.lean#L26) · [第 40 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 41 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 42 条 · 过半数](条文补录101.lean#L37) · [第 43 条 · 可选办理方式](条文补录3101.lean#L40) · [第 44 条 · 可选决策程序](条文补录3101.lean#L54) · [第 45 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 46 条 · 条件义务](条文补录401.lean#L41) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 48 条 · 主体许可行为](条文补录901.lean#L25) · [第 49 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 50 条 · 过半数](条文补录101.lean#L52) · [第 51 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 52 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 53 条 · 条件义务](条文补录401.lean#L54) · [第 54 条 · 主体许可行为](条文补录901.lean#L38) · [第 56 条 · 义务](行为规范001.lean#L20) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 58 条 · 义务](行为规范001.lean#L24) · [第 59 条 · 义务](行为规范001.lean#L28) · [第 60 条 · 及时办理](条文补录1201.lean#L13) · [第 61 条 · 条件义务](条文补录401.lean#L67) |
