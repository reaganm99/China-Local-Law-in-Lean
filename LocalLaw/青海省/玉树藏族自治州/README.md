# 玉树藏族自治州地方性法规

[返回青海省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 9 件**　共归档 9 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 431 / 431 个可计条号，其中 422 条涉及具体规则，另有 9 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [玉树藏族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b)

索引公布日 2024-06-28，施行日 2024-07-01。

> 第六条　自治州人民代表大会常务委员会（以下简称常务委员会）通过聘请立法顾问、建立基层立法联系点、设立立法研究咨询基地等办法和措施，促进科学立法、民主立法、依法立法。

[第 6 条 · 促进科学、民主、依法立法的列举措施 · 查看 Lean 形式化](玉树藏族自治州人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 促进科学、民主、依法立法的列举措施。聘请立法顾问、建立基层立法联系点、设立立法研究咨询基地均为列举措施。 -/
def usesListedMeasure (adviser contactPoint researchBase : Bool) : Bool :=
  adviser || contactPoint || researchBase

theorem contactPointIsListed (adviser researchBase : Bool) :
    usesListedMeasure adviser true researchBase = true := by
  cases adviser <;> rfl

example : usesListedMeasure false true false = true := by decide
example : usesListedMeasure false false false = false := by decide
```

</details>

> 第十条　自治州人民代表大会制定的自治条例和单行条例可以依照当地民族的特点，对法律、行政法规和本省地方性法规的规定作出变通规定，但不得违背法律或者行政法规的基本原则，不得对宪法、民族区域自治法的规定以及其他有关法律、行政法规专门就民族自治地方所作的规定作出变通规定。

[第 10 条 · 自治条例和单行条例的变通限制 · 查看 Lean 形式化](玉树藏族自治州人民代表大会及其常务委员会立法条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治条例和单行条例的变通限制。在依照当地民族特点作出变通的前提下，排除违背基本原则或触及条文列明的禁止变通规定的情形。 -/
def adaptationPermitted (basedOnEthnicCharacteristics conflictsWithBasicPrinciples
    affectsProtectedProvision : Bool) : Bool :=
  basedOnEthnicCharacteristics && !conflictsWithBasicPrinciples && !affectsProtectedProvision

theorem protectedProvisionBarsAdaptation (conflicts : Bool) :
    adaptationPermitted true conflicts true = false := by
  cases conflicts <;> rfl

example : adaptationPermitted true false false = true := by decide
example : adaptationPermitted true true false = false := by decide
```

</details>

> 第十三条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关自治州、设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。

[第 13 条 · 协同立法法规的实施区域 · 查看 Lean 形式化](玉树藏族自治州人民代表大会及其常务委员会立法条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协同立法法规的实施区域。已协同制定的法规可在本行政区域或者有关区域内实施。 -/
def collaborativeImplementationArea (withinOwnRegion withinRelatedRegion : Bool) : Bool :=
  withinOwnRegion || withinRelatedRegion

theorem relatedRegionIsWithinScope (withinOwnRegion : Bool) :
    collaborativeImplementationArea withinOwnRegion true = true := by
  cases withinOwnRegion <;> rfl

example : collaborativeImplementationArea false true = true := by decide
example : collaborativeImplementationArea false false = false := by decide
```

</details>

> 第二十五条　列入自治州人民代表大会会议议程的自治条例、单行条例、地方性法规案，在交付表决前，提案人要求撤回的，应当提出书面报告，说明理由，经主席团同意，并向大会报告，对该案的审议即行终止。

[第 25 条 · 列入大会会议议程的法规案在交付表决前撤回 · 查看 Lean 形式化](玉树藏族自治州人民代表大会及其常务委员会立法条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入大会会议议程的法规案在交付表决前撤回。提案人提出撤回要求后，书面报告、理由说明、主席团同意和向大会报告齐备时终止审议。 -/
def terminatesAgendaReview (beforeVote requested written reasons presidiumConsent
    reportedToAssembly : Bool) : Bool :=
  beforeVote && requested && written && reasons && presidiumConsent && reportedToAssembly

theorem withdrawalNeedsPresidiumConsent (reportedToAssembly : Bool) :
    terminatesAgendaReview true true true true false reportedToAssembly = false := rfl

example : terminatesAgendaReview true true true true true true = true := by decide
example : terminatesAgendaReview false true true true true true = false := by decide
```

</details>

> 第三十四条　常务委员会会议第一次审议地方性法规案，听取提案人的说明。会议对地方性法规草案的合法性、必要性、可行性及可操作性等主要问题进行审议。
> 常务委员会会议第二次审议地方性法规案，听取法制委员会关于地方性法规草案审议结果的报告和修改情况及主要问题的汇报。会议对地方性法规草案修改稿的重点、难点及主要分歧意见进行审议。

[第 34 条 · 常委会初审和二审听取陈述的分工 · 查看 Lean 形式化](玉树藏族自治州人民代表大会及其常务委员会立法条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会初审和二审听取陈述的分工。初审听取提案人说明，二审听取法制委员会关于审议结果、修改情况及主要问题的报告。 -/
def requiredHearingComplete (secondReading sponsorExplanation reviewResults
    revisionsAndIssues : Bool) : Bool :=
  if secondReading then reviewResults && revisionsAndIssues else sponsorExplanation

theorem sponsorExplanationDoesNotSufficeAtSecondReading :
    requiredHearingComplete false true false false = true ∧
    requiredHearingComplete true true false false = false := by decide

example : requiredHearingComplete true false true true = true := by decide
example : requiredHearingComplete true true true false = false := by decide
```

</details>

> 第五十五条　在自治州人民代表大会闭会期间，常务委员会可以对自治州人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该法规的基本原则相抵触。

[第 55 条 · 大会闭会期间常委会部分补充修改 · 查看 Lean 形式化](玉树藏族自治州人民代表大会及其常务委员会立法条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大会闭会期间常委会部分补充修改。对大会制定的地方性法规，常委会闭会期间的部分补充修改不得抵触该法规的基本原则。 -/
def partialAmendmentPermitted (assemblyInRecess isPartial conflictsWithBasicPrinciples :
    Bool) : Bool :=
  assemblyInRecess && isPartial && !conflictsWithBasicPrinciples

theorem partialAmendmentMustRespectBasicPrinciples :
    partialAmendmentPermitted true true true = false := rfl

example : partialAmendmentPermitted true true false = true := by decide
example : partialAmendmentPermitted false true false = false := by decide
```

</details>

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

> 第三条　发展藏医药事业应当遵循藏医药发展规律，坚持继承、保护、发展和创新相结合，实行藏医西医并重的方针，保持和发挥藏医药在治未病、疾病治疗、传染病防治、疾病康复等方面的特色和优势，运用现代科学技术，促进藏医药理论和实践的发展。

[第 3 条 · 藏医药发展原则 · 查看 Lean 形式化](玉树藏族自治州促进藏医药发展条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 藏医药发展原则。坚持继承保护发展创新相结合，实行藏医西医并重 -/
def tibetanMedicineBalancedDevelopment (inheritanceAndProtection developmentAndInnovation equalEmphasisOnTibetanAndWesternMedicine : Bool) : Bool :=
  inheritanceAndProtection && developmentAndInnovation && equalEmphasisOnTibetanAndWesternMedicine

theorem tibetanMedicineBalancedDevelopmentBoundary :
    tibetanMedicineBalancedDevelopment true true true = true ∧ tibetanMedicineBalancedDevelopment true true false = false := by decide

example : tibetanMedicineBalancedDevelopment true true true = true := by decide
example : tibetanMedicineBalancedDevelopment true true false = false := by decide
```

</details>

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

> 第三十四条　运输危险化学品的车辆，应当按照规定的时段和路线运行，运行途中不得随意停车。
> 禁止在居民区、集市等人口稠密处以及学校、机关、水源保护地、风景名胜区等地停放装载剧毒、易燃易爆物品的车辆。

[第 34 条 · 列明地点禁止停放危险货物车辆 · 查看 Lean 形式化](玉树藏族自治州城镇管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明地点禁止停放危险货物车辆。人口稠密处及学校机关水源地景区等地点禁止停放装载剧毒或易燃易爆物品车辆 -/
def hazardousCargoParkingBan (vehicleParked listedSensitiveLocation highlyToxicCargo flammableOrExplosiveCargo : Bool) : Bool :=
  vehicleParked && listedSensitiveLocation && (highlyToxicCargo || flammableOrExplosiveCargo)

theorem hazardousCargoParkingBanBoundary :
    hazardousCargoParkingBan true true true true = true ∧ hazardousCargoParkingBan true false true true = false := by decide

example : hazardousCargoParkingBan true true true true = true := by decide
example : hazardousCargoParkingBan true false true true = false := by decide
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

[第 50 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

> 第三条　石刻文化保护管理工作坚持政府主导、社会参与、保护为主、抢救第一、合理利用、加强管理的原则。

[第 3 条 · 石刻文化保护的治理原则 · 查看 Lean 形式化](玉树藏族自治州石刻文化保护管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 石刻文化保护的治理原则。政府主导、社会参与、保护为主、抢救第一、合理利用、加强管理 -/
def stoneHeritageGovernance (governmentLed socialParticipation protectionPriority rescuePriority reasonableUse strongerManagement : Bool) : Bool :=
  governmentLed && socialParticipation && protectionPriority && rescuePriority && reasonableUse && strongerManagement

theorem stoneHeritageGovernanceBoundary :
    stoneHeritageGovernance true true true true true true = true ∧ stoneHeritageGovernance true true true true true false = false := by decide

example : stoneHeritageGovernance true true true true true true = true := by decide
example : stoneHeritageGovernance true true true true true false = false := by decide
```

</details>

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

> 第九条　在石刻文物保护范围和建设控制地带内，禁止从事下列行为：
> （一）擅自在保护范围内进行与石刻文物保护无关的建设工程或者爆破、钻探、挖掘等作业；
> （二）擅自采砂、采石、取土以及可能改变地形地貌的活动；
> （三）擅自对石刻文物进行妆修、增修、增刻或者重塑，擅自拓印石刻文物或在禁止闪光标志区域内进行扫描、拍摄，擅自刻划、涂抹、污损石刻文物；
> （四）擅自移动、损毁、拆除保护标志和界桩；
> （五）倾倒、堆放、焚烧垃圾等污染物；
> （六）其他危害石刻文物安全或环境的行为。

[第 9 条 · 石刻保护范围和建设控制地带的污染禁令 · 查看 Lean 形式化](玉树藏族自治州石刻文化保护管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 石刻保护范围和建设控制地带的污染禁令。保护范围和建设控制地带禁止倾倒、堆放或焚烧垃圾等污染物 -/
def stoneHeritagePollutingActivityBan (protectedArea constructionControlArea listedPollutant dumping piling burning : Bool) : Bool :=
  (protectedArea || constructionControlArea) && listedPollutant && (dumping || piling || burning)

theorem stoneHeritagePollutingActivityBanBoundary :
    stoneHeritagePollutingActivityBan true true true true true true = true ∧ stoneHeritagePollutingActivityBan true true false true true true = false := by decide

example : stoneHeritagePollutingActivityBan true true true true true true = true := by decide
example : stoneHeritagePollutingActivityBan true true false true true true = false := by decide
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

> 第二十条　在本州行政区域内的长江、黄河、澜沧江的干流、支流、湖泊、水库等实施全面禁渔。禁止在本州行政区域内的长江、黄河、澜沧江流域开放水域养殖、投放外来物种或者其他非本地物种种质资源。

[第 20 条 · 三江水域禁渔 · 查看 Lean 形式化](玉树藏族自治州野生动物保护条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三江水域禁渔。州域内长江黄河澜沧江干支流及湖泊水库等全面禁渔 -/
def threeRiverFishingBan (withinPrefecture yangtze yellowRiver lancang coveredRiverOrWaterBody fishing : Bool) : Bool :=
  withinPrefecture && (yangtze || yellowRiver || lancang) && coveredRiverOrWaterBody && fishing

theorem threeRiverFishingBanBoundary :
    threeRiverFishingBan true true true true true true = true ∧ threeRiverFishingBan true true true true true false = false := by decide

example : threeRiverFishingBan true true true true true true = true := by decide
example : threeRiverFishingBan true true true true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [玉树藏族自治州人民代表大会及其常务委员会立法条例](原文/玉树藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 3 条 · 分项义务](条文补录301.lean#L14) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L16) · [6](玉树藏族自治州人民代表大会及其常务委员会立法条例.lean#L11) · [第 7 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 行使条件与依据](条文补录2101.lean#L12) · [10](玉树藏族自治州人民代表大会及其常务委员会立法条例.lean#L26) · [第 11 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 12 条 · 按项核对可选方式](条文补录9301.lean#L12) · [13](玉树藏族自治州人民代表大会及其常务委员会立法条例.lean#L42) · [第 14 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 15 条 · 明示途径核对](条文补录2701.lean#L12) · [第 16 条 · 直接负责事项](条文补录801.lean#L11) · [第 17 条 · 并列行为核对](条文补录2301.lean#L26) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 22 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 24 条 · 报告报送要求](条文补录2401.lean#L11) · [25](玉树藏族自治州人民代表大会及其常务委员会立法条例.lean#L57) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 27 条 · 过半数](条文补录101.lean#L13) · [第 28 条 · 登记备案要求](条文补录2401.lean#L24) · [第 29 条 · 条件许可行为](条文补录901.lean#L12) · [第 30 条 · 条件义务](条文补录401.lean#L15) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 32 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 33 条 · 条件授权分支核对](条文补录3701.lean#L12) · [34](玉树藏族自治州人民代表大会及其常务委员会立法条例.lean#L72) · [第 35 条 · 阶段义务](条文补录501.lean#L15) · [第 36 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 37 条 · 条件义务](条文补录401.lean#L28) · [第 38 条 · 报告报送要求](条文补录2401.lean#L37) · [第 39 条 · 数量下限](条文补录101.lean#L26) · [第 40 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 41 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 42 条 · 过半数](条文补录101.lean#L37) · [第 43 条 · 可选办理方式](条文补录3101.lean#L40) · [第 44 条 · 可选决策程序](条文补录3101.lean#L54) · [第 45 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 46 条 · 条件义务](条文补录401.lean#L41) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 48 条 · 主体许可行为](条文补录901.lean#L25) · [第 49 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 50 条 · 过半数](条文补录101.lean#L52) · [第 51 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 52 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 53 条 · 条件义务](条文补录401.lean#L54) · [第 54 条 · 主体许可行为](条文补录901.lean#L38) · [55](玉树藏族自治州人民代表大会及其常务委员会立法条例.lean#L89) · [第 56 条 · 义务](行为规范001.lean#L20) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 58 条 · 义务](行为规范001.lean#L24) · [第 59 条 · 义务](行为规范001.lean#L28) · [第 60 条 · 及时办理](条文补录1201.lean#L13) · [第 61 条 · 条件义务](条文补录401.lean#L67) · [第 62 条 · 何时开始施行](条文补录14201.lean#L14) |
| [玉树藏族自治州传统村落保护条例](原文/玉树藏族自治州传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L11) · [第 2 条 · 完整前件与适用依据分支](条文补录14010.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14039.lean#L11) · [第 4 条 · 机构身份与应办事项记录](条文补录14032.lean#L10) · [第 5 条 · 指定主体实际经办的核对](条文补录14029.lean#L10) · [第 6 条 · 列举前两项归类核对](条文补录14019.lean#L11) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 8 条 · 指定主体实际经办的核对](条文补录14029.lean#L27) · [第 9 条 · 机构身份与应办事项记录](条文补录14032.lean#L28) · [第 10 条 · 机构身份与应办事项记录](条文补录14032.lean#L46) · [第 11 条 · 机构身份与应办事项记录](条文补录14032.lean#L64) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 13 条 · 转引依据与办理记录](条文补录14025.lean#L10) · [14](玉树藏族自治州传统村落保护条例.lean#L11) · [第 15 条 · 会同机构与办理环节](条文补录14023.lean#L11) · [16](玉树藏族自治州传统村落保护条例.lean#L35) · [第 17 条 · 正向行为及其限定核对](条文补录14037.lean#L12) · [第 18 条 · 指定事件之后的办理记录](条文补录14018.lean#L10) · [第 19 条 · 限定方式与禁止行为](条文补录14039.lean#L28) · [第 20 条 · 并列主体的禁止行为](条文补录14036.lean#L11) · [第 21 条 · 同句分段核对义务与禁止](条文补录14033.lean#L12) · [第 22 条 · 按项核对办理要求](条文补录14022.lean#L12) · [第 23 条 · 适用语境与履行义务](条文补录14039.lean#L45) · [第 24 条 · 同句分段核对义务与义务](条文补录14033.lean#L30) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 26 条 · 触发事实下的可选路径记录](条文补录14017.lean#L13) · [第 27 条 · 适用语境与履行义务](条文补录14039.lean#L62) · [第 28 条 · 禁止事项正反记录核对](条文补录14008.lean#L12) · [第 29 条 · 适用语境与选择办理](条文补录14039.lean#L79) · [第 30 条 · 机构身份与应办事项记录](条文补录14032.lean#L82) · [第 31 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 33 条 · 机构身份与应办事项记录](条文补录14032.lean#L100) · [第 34 条 · 适用语境与履行义务](条文补录14039.lean#L96) · [第 35 条 · 适用语境与履行义务](条文补录14039.lean#L113) · [第 36 条 · 两项措施逐项核对](条文补录14035.lean#L12) · [第 37 条 · 统筹职责核对](条文补录14034.lean#L13) · [第 38 条 · 机构身份与应办事项记录](条文补录14032.lean#L118) · [第 39 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 40 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 41 条 · 择一事由和适用性核对](条文补录14030.lean#L12) · [第 42 条 · 责令事项及前提核对](条文补录14011.lean#L11) · [第 43 条 · 责令事项及前提核对](条文补录14011.lean#L29) · [第 44 条 · 后续条件和初始情形分开核对](条文补录14009.lean#L12) · [第 45 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 46 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 47 条 · 履职行为处分核对](条文补录14001.lean#L12) · [第 48 条 · 处理依据转引核对](条文补录14011.lean#L47) · [第 49 条 · 何时开始施行](条文补录14201.lean#L28) |
| [玉树藏族自治州促进藏医药发展条例](原文/玉树藏族自治州促进藏医药发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703aa7fd39e0) | 49 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [3](玉树藏族自治州促进藏医药发展条例.lean#L54) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 6 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 17 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 21 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 32 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 33 条 · 前件合读与选择办理](条文补录15301.lean#L371) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [38](玉树藏族自治州促进藏医药发展条例.lean#L11) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 40 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [43](玉树藏族自治州促进藏医药发展条例.lean#L28) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 47 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 48 条 · 明列前提下的处分对象及认定核对](条文补录17101.lean#L11) · [第 49 条 · 何时开始施行](条文补录14402.lean#L14) |
| [玉树藏族自治州国际生态旅游目的地建设促进条例](原文/玉树藏族自治州国际生态旅游目的地建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd7b40a53563) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L29) · [第 2 条 · 完整前件与适用依据分支](条文补录14010.lean#L28) · [第 3 条 · 同一义务下的连续要求记录](条文补录14002.lean#L11) · [第 4 条 · 机构身份与应办事项记录](条文补录14032.lean#L136) · [第 5 条 · 指定主体实际经办的核对](条文补录14029.lean#L44) · [第 6 条 · 机构身份与应办事项记录](条文补录14032.lean#L154) · [第 7 条 · 机构身份与应办事项记录](条文补录14032.lean#L172) · [第 8 条 · 机构身份与应办事项记录](条文补录14032.lean#L190) · [第 9 条 · 机构身份与应办事项记录](条文补录14032.lean#L208) · [第 10 条 · 机构身份与应办事项记录](条文补录14032.lean#L226) · [第 11 条 · 适用语境与履行义务](条文补录14039.lean#L130) · [第 12 条 · 工作措施与目标分列核对](条文补录14035.lean#L31) · [第 13 条 · 机构身份与应办事项记录](条文补录14032.lean#L244) · [14](玉树藏族自治州国际生态旅游目的地建设促进条例.lean#L11) · [第 15 条 · 机构身份与应办事项记录](条文补录14032.lean#L262) · [第 16 条 · 机构身份与应办事项记录](条文补录14032.lean#L280) · [第 17 条 · 适用语境与禁止行为](条文补录14039.lean#L147) · [第 18 条 · 主语或事项与履行记录](条文补录14014.lean#L12) · [19](玉树藏族自治州国际生态旅游目的地建设促进条例.lean#L30) · [第 20 条 · 机构身份与应办事项记录](条文补录14032.lean#L298) · [第 21 条 · 机构身份与应办事项记录](条文补录14032.lean#L316) · [第 22 条 · 机构身份与应办事项记录](条文补录14032.lean#L334) · [第 23 条 · 机构身份与应办事项记录](条文补录14032.lean#L352) · [第 24 条 · 机构身份与应办事项记录](条文补录14032.lean#L370) · [第 25 条 · 推进职责核对](条文补录14034.lean#L26) · [第 26 条 · 机构身份与应办事项记录](条文补录14032.lean#L388) · [第 27 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [第 28 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 29 条 · 机构身份与应办事项记录](条文补录14032.lean#L406) · [第 30 条 · 机构身份与应办事项记录](条文补录14032.lean#L424) · [第 31 条 · 工作措施与目标分列核对](条文补录14035.lean#L50) · [第 32 条 · 机构身份与应办事项记录](条文补录14032.lean#L442) · [第 33 条 · 对应履行行为与禁止行为](条文补录14028.lean#L12) · [第 34 条 · 同一义务下的连续要求记录](条文补录14002.lean#L28) · [第 35 条 · 正向行为及其限定核对](条文补录14037.lean#L28) · [第 36 条 · 正向行为及其限定核对](条文补录14037.lean#L44) · [第 37 条 · 机构身份与应办事项记录](条文补录14032.lean#L460) · [第 38 条 · 机构身份与应办事项记录](条文补录14032.lean#L478) · [第 39 条 · 机构身份与应办事项记录](条文补录14032.lean#L496) · [第 40 条 · 正向行为及其限定核对](条文补录14037.lean#L60) · [第 41 条 · 机构身份与应办事项记录](条文补录14032.lean#L514) · [第 42 条 · 机构身份与应办事项记录](条文补录14032.lean#L532) · [第 43 条 · 机构身份与应办事项记录](条文补录14032.lean#L550) · [第 44 条 · 正向行为及其限定核对](条文补录14803.lean#L12) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 46 条 · 处理依据转引核对](条文补录14011.lean#L65) · [第 47 条 · 责令停止事项核对](条文补录14012.lean#L11) · [第 48 条 · 处分对象及认定核对](条文补录14011.lean#L83) · [第 49 条 · 何时开始施行](条文补录14201.lean#L42) |
| [玉树藏族自治州城镇管理条例](原文/玉树藏族自治州城镇管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c) | 79 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L47) · [第 2 条 · 参照依据与可比性记录](条文补录14025.lean#L26) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 6 条 · 适用语境与履行义务](条文补录14039.lean#L164) · [第 7 条 · 同一义务下的连续要求记录](条文补录14002.lean#L45) · [第 8 条 · 同一义务下的连续要求记录](条文补录14002.lean#L62) · [第 9 条 · 机构身份与应办事项记录](条文补录14032.lean#L568) · [第 10 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 11 条 · 同一义务下的连续要求记录](条文补录14002.lean#L79) · [第 12 条 · 职责清单中适用项目的记录](条文补录14016.lean#L12) · [第 13 条 · 职责清单中适用项目的记录](条文补录14016.lean#L29) · [第 14 条 · 分工和事项分别核对](条文补录14013.lean#L10) · [第 15 条 · 转引依据与办理记录](条文补录14025.lean#L42) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 17 条 · 遵照依据核对](条文补录14004.lean#L12) · [第 18 条 · 机构身份与应办事项记录](条文补录14032.lean#L586) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 20 条 · 转引依据与办理记录](条文补录14025.lean#L58) · [第 21 条 · 主语或事项与履行记录](条文补录14014.lean#L30) · [第 22 条 · 同句分段核对义务与禁止](条文补录14033.lean#L48) · [第 23 条 · 指定主体实际经办的核对](条文补录14029.lean#L61) · [第 24 条 · 列举前两项禁止核对](条文补录14019.lean#L28) · [第 25 条 · 分句条件义务](条文补录14005.lean#L14) · [第 26 条 · 机构身份与应办事项记录](条文补录14032.lean#L604) · [第 27 条 · 并列主体的禁止行为](条文补录14036.lean#L26) · [第 28 条 · 条件与行为同案核对](条文补录14031.lean#L11) · [29](玉树藏族自治州城镇管理条例.lean#L11) · [第 30 条 · 并列主体的行为义务](条文补录14036.lean#L41) · [第 31 条 · 义务和义务分句分别核对](条文补录14040.lean#L12) · [第 32 条 · 列举禁令的行为命中](条文补录14016.lean#L46) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [34](玉树藏族自治州城镇管理条例.lean#L58) · [第 35 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 36 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 37 条 · 明列事项的承办核对](条文补录14021.lean#L12) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 40 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 41 条 · 适用语境与履行义务](条文补录14039.lean#L181) · [第 42 条 · 适用语境与履行义务](条文补录14039.lean#L198) · [第 43 条 · 适用语境与履行义务](条文补录14039.lean#L215) · [第 44 条 · 前件合读与禁止行为](条文补录15301.lean#L641) · [45](玉树藏族自治州城镇管理条例.lean#L27) · [第 46 条 · 列举前两项分别核对](条文补录14019.lean#L45) · [第 47 条 · 适用语境与禁止行为](条文补录14039.lean#L232) · [第 48 条 · 转引依据与办理记录](条文补录14025.lean#L74) · [第 49 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 50 条 · 正向行为及其限定核对](条文补录14803.lean#L28) · [第 51 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 52 条 · 指定主体实际经办的核对](条文补录14029.lean#L78) · [第 53 条 · 适用语境与履行义务](条文补录14039.lean#L249) · [第 54 条 · 按项核对可选方式](条文补录14022.lean#L29) · [第 55 条 · 公示公开要求](条文补录14007.lean#L11) · [第 56 条 · 制度建立和完善分项核对](条文补录14026.lean#L11) · [第 57 条 · 机构身份与应办事项记录](条文补录14032.lean#L622) · [第 58 条 · 机构身份与应办事项记录](条文补录14032.lean#L640) · [第 59 条 · 处理依据转引核对](条文补录14011.lean#L101) · [第 60 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 61 条 · 责令事项及前提核对](条文补录14011.lean#L119) · [第 62 条 · 责令事项及前提核对](条文补录14011.lean#L137) · [第 63 条 · 责令事项及前提核对](条文补录14011.lean#L155) · [第 64 条 · 处罚条件及认定核对](条文补录14011.lean#L173) · [第 65 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 66 条 · 责令事项及前提核对](条文补录14011.lean#L191) · [第 67 条 · 责令事项及前提核对](条文补录14011.lean#L209) · [第 68 条 · 责令事项及前提核对](条文补录14011.lean#L227) · [第 69 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 70 条 · 责令事项及前提核对](条文补录14011.lean#L245) · [第 71 条 · 责令事项及前提核对](条文补录14011.lean#L263) · [第 72 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 73 条 · 责令事项及前提核对](条文补录14011.lean#L281) · [第 74 条 · 责令事项及前提核对](条文补录14011.lean#L299) · [第 75 条 · 责令事项及前提核对](条文补录14011.lean#L317) · [第 76 条 · 责令事项及前提核对](条文补录14011.lean#L335) · [第 77 条 · 同版引条前件](条文补录14006.lean#L12) · [第 78 条 · 列举行为择一核对](条文补录14003.lean#L11) · [第 79 条 · 何时开始施行](条文补录14201.lean#L56) |
| [玉树藏族自治州无废城市建设促进条例](原文/玉树藏族自治州无废城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18bc8a9b059c8) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L65) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14801.lean#L12) · [第 3 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L11) · [第 4 条 · 机构身份与应办事项记录](条文补录14032.lean#L658) · [第 5 条 · 指定主体实际经办的核对](条文补录14029.lean#L95) · [第 6 条 · 机构身份与应办事项记录](条文补录14032.lean#L676) · [第 7 条 · 机构身份与应办事项记录](条文补录14032.lean#L694) · [第 8 条 · 机构身份与应办事项记录](条文补录14032.lean#L712) · [第 9 条 · 正向行为及其限定核对](条文补录14037.lean#L76) · [第 10 条 · 转引依据与办理记录](条文补录14025.lean#L90) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 12 条 · 机构身份与应办事项记录](条文补录14032.lean#L730) · [第 13 条 · 机构身份与应办事项记录](条文补录14032.lean#L748) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 15 条 · 适用语境与履行义务](条文补录14039.lean#L266) · [第 16 条 · 机构身份与应办事项记录](条文补录14032.lean#L766) · [第 17 条 · 适用语境与选择办理](条文补录14039.lean#L283) · [第 18 条 · 适用语境与履行义务](条文补录14039.lean#L300) · [第 19 条 · 机构身份与应办事项记录](条文补录14032.lean#L784) · [第 20 条 · 同一义务下的连续要求记录](条文补录14002.lean#L96) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [22](玉树藏族自治州无废城市建设促进条例.lean#L11) · [第 23 条 · 机构身份与应办事项记录](条文补录14032.lean#L802) · [第 24 条 · 依明示要求办理](条文补录14020.lean#L12) · [第 25 条 · 同句分段核对义务与禁止](条文补录14033.lean#L66) · [第 26 条 · 正向行为及其限定核对](条文补录14803.lean#L44) · [第 27 条 · 机构身份与应办事项记录](条文补录14032.lean#L820) · [第 28 条 · 处理依据转引核对](条文补录14011.lean#L353) · [第 29 条 · 同句分段核对义务与禁止](条文补录14033.lean#L84) · [第 30 条 · 指定主体实际经办的核对](条文补录14029.lean#L112) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 33 条 · 机构身份与应办事项记录](条文补录14032.lean#L838) · [第 34 条 · 机构身份与应办事项记录](条文补录14032.lean#L856) · [第 35 条 · 机构身份与应办事项记录](条文补录14032.lean#L874) · [第 36 条 · 机构身份与应办事项记录](条文补录14032.lean#L892) · [第 37 条 · 机构身份与应办事项记录](条文补录14032.lean#L910) · [第 38 条 · 正向行为及其限定核对](条文补录14037.lean#L92) · [第 39 条 · 指定主体实际经办的核对](条文补录14029.lean#L129) · [第 40 条 · 适用语境与履行义务](条文补录14039.lean#L317) · [第 41 条 · 工作措施与目标分列核对](条文补录14035.lean#L69) · [第 42 条 · 机构身份与应办事项记录](条文补录14032.lean#L928) · [第 43 条 · 指定主体实际经办的核对](条文补录14029.lean#L146) · [第 44 条 · 机构身份与应办事项记录](条文补录14032.lean#L946) · [45](玉树藏族自治州无废城市建设促进条例.lean#L33) · [第 46 条 · 责令事项及前提核对](条文补录14011.lean#L371) · [第 47 条 · 责令事项及前提核对](条文补录14011.lean#L389) · [第 48 条 · 处分对象及认定核对](条文补录14011.lean#L407) · [第 49 条 · 处理依据转引核对](条文补录14011.lean#L425) · [50](施行日期.lean#L1) |
| [玉树藏族自治州水资源保护条例](原文/玉树藏族自治州水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193533d212d6ace) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L83) · [第 2 条 · 地域边界与适用事项比对](条文补录14038.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录14002.lean#L113) · [第 4 条 · 机构身份与应办事项记录](条文补录14032.lean#L964) · [第 5 条 · 指定主体实际经办的核对](条文补录14029.lean#L163) · [第 6 条 · 机构身份与应办事项记录](条文补录14032.lean#L982) · [第 7 条 · 机构身份与应办事项记录](条文补录14032.lean#L1000) · [第 8 条 · 正向行为及其限定核对](条文补录14037.lean#L108) · [第 9 条 · 同一义务下的连续要求记录](条文补录14002.lean#L130) · [第 10 条 · 同句分段核对义务与义务](条文补录14033.lean#L102) · [第 11 条 · 转引依据与办理记录](条文补录14025.lean#L106) · [第 12 条 · 适用语境与履行义务](条文补录14039.lean#L334) · [第 13 条 · 适用语境与履行义务](条文补录14039.lean#L351) · [第 14 条 · 机构身份与应办事项记录](条文补录14032.lean#L1018) · [第 15 条 · 正向行为及其限定核对](条文补录14037.lean#L124) · [第 16 条 · 转引依据与办理记录](条文补录14025.lean#L122) · [第 17 条 · 适用语境与履行义务](条文补录14039.lean#L368) · [第 18 条 · 适用语境与履行义务](条文补录14039.lean#L385) · [19](玉树藏族自治州水资源保护条例.lean#L11) · [第 20 条 · 机构身份与应办事项记录](条文补录14032.lean#L1036) · [第 21 条 · 机构身份与应办事项记录](条文补录14032.lean#L1054) · [第 22 条 · 机构身份与应办事项记录](条文补录14032.lean#L1072) · [23](玉树藏族自治州水资源保护条例.lean#L37) · [第 24 条 · 机构身份与应办事项记录](条文补录14032.lean#L1090) · [第 25 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 26 条 · 并列主体的禁止行为](条文补录14036.lean#L56) · [第 27 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 28 条 · 机构身份与应办事项记录](条文补录14032.lean#L1108) · [第 29 条 · 机构身份与应办事项记录](条文补录14032.lean#L1126) · [第 30 条 · 机构身份与应办事项记录](条文补录14032.lean#L1144) · [第 31 条 · 机构身份与应办事项记录](条文补录14032.lean#L1162) · [第 32 条 · 同一义务下的连续要求记录](条文补录14002.lean#L147) · [第 33 条 · 适用语境与履行义务](条文补录14039.lean#L402) · [第 34 条 · 指定事件之后的办理记录](条文补录14018.lean#L26) · [第 35 条 · 机构身份与应办事项记录](条文补录14032.lean#L1180) · [第 36 条 · 适用语境与履行义务](条文补录14039.lean#L419) · [第 37 条 · 机构身份与应办事项记录](条文补录14032.lean#L1198) · [第 38 条 · 适用语境与履行义务](条文补录14039.lean#L436) · [第 39 条 · 办理场合与履行记录](条文补录14014.lean#L48) · [第 40 条 · 处理依据转引核对](条文补录14011.lean#L443) · [第 41 条 · 处分对象及认定核对](条文补录14011.lean#L461) · [第 42 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 43 条 · 何时开始施行](条文补录14201.lean#L70) |
| [玉树藏族自治州石刻文化保护管理条例](原文/玉树藏族自治州石刻文化保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8bc654b8040b) | 26 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14038.lean#L26) · [3](玉树藏族自治州石刻文化保护管理条例.lean#L58) · [第 4 条 · 纳入或列入事项](条文补录14027.lean#L12) · [第 5 条 · 机构身份与应办事项记录](条文补录14032.lean#L1216) · [6](玉树藏族自治州石刻文化保护管理条例.lean#L11) · [第 7 条 · 机构身份与应办事项记录](条文补录14032.lean#L1234) · [第 8 条 · 主语或事项与履行记录](条文补录14014.lean#L66) · [9](玉树藏族自治州石刻文化保护管理条例.lean#L72) · [第 10 条 · 机构身份与禁止事项记录](条文补录14032.lean#L1252) · [第 11 条 · 机构身份与应办事项记录](条文补录14032.lean#L1270) · [第 12 条 · 适用语境与禁止行为](条文补录14039.lean#L453) · [第 13 条 · 并列行为核对](条文补录14024.lean#L12) · [14](玉树藏族自治州石刻文化保护管理条例.lean#L27) · [第 15 条 · 转引依据与办理记录](条文补录14025.lean#L138) · [第 16 条 · 机构身份与应办事项记录](条文补录14032.lean#L1288) · [第 17 条 · 正向行为及其限定核对](条文补录14037.lean#L140) · [第 18 条 · 机构身份与应办事项记录](条文补录14032.lean#L1306) · [第 19 条 · 机构身份与应办事项记录](条文补录14032.lean#L1324) · [第 20 条 · 处理依据转引核对](条文补录14011.lean#L479) · [第 21 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 22 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 23 条 · 处罚条件及认定核对](条文补录14011.lean#L497) · [第 24 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L47) · [第 25 条 · 处分对象及认定核对](条文补录14011.lean#L515) · [第 26 条 · 何时开始施行](条文补录14201.lean#L84) |
| [玉树藏族自治州野生动物保护条例](原文/玉树藏族自治州野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601945eec8b934a8d) | 24 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [4](玉树藏族自治州野生动物保护条例.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [7](玉树藏族自治州野生动物保护条例.lean#L31) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 13 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L31) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 16 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 18 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L50) · [第 19 条 · 前件合读与选择办理](条文补录15301.lean#L893) · [20](玉树藏族自治州野生动物保护条例.lean#L63) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 22 条 · 处理依据转引核对](条文补录14401.lean#L29) · [第 23 条 · 处分对象及认定核对](条文补录14401.lean#L47) · [第 24 条 · 何时开始施行](条文补录14402.lean#L28) |
