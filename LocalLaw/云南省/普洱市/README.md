# 普洱市地方性法规

[返回云南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 9 件**　共归档 9 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 323 / 323 个可计条号，其中 315 条涉及具体规则，另有 8 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [普洱市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04)

索引公布日 2025-04-01，施行日 2025-04-01。

> 第六条　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
> 市人民代表大会闭会期间，市人民代表大会常务委员会（以下简称常务委员会）可以对市人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该地方性法规的基本原则相抵触。

[第 6 条 · 法规通过与部分补充修改权 · 查看 Lean 形式化](普洱市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规通过与部分补充修改权。特别重大事项法规须由市人大通过。常委会在闭会期间可部分补充修改市人大制定的法规，限于不抵触基本原则。 -/
def meetsMajorMatterPassageRequirement (especiallyMajor passedByAssembly : Bool) : Bool :=
  !especiallyMajor || passedByAssembly

theorem especiallyMajorMatterRequiresAssembly :
    meetsMajorMatterPassageRequirement true false = false := by decide

example : meetsMajorMatterPassageRequirement true true = true := by decide
example : meetsMajorMatterPassageRequirement true false = false := by decide

def mayPartiallyAmendCityLaw (assemblyInRecess assemblyEnacted partialChange respectsPrinciples : Bool) : Bool :=
  assemblyInRecess && assemblyEnacted && partialChange && respectsPrinciples

theorem mayPartiallyAmendCityLawBoundary : mayPartiallyAmendCityLaw true true true true = true := by decide

example : mayPartiallyAmendCityLaw true true true true = true := by decide
example : mayPartiallyAmendCityLaw true true true false = false := by decide
```

</details>

> 第九条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。

[第 9 条 · 常委会议程一般规则 · 查看 Lean 形式化](普洱市人民代表大会及其常务委员会立法条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会议程一般规则。一般纳入议程路径要求法规项目列入年度立法计划。 -/
def meetsOrdinaryLegislativeAgendaRule (onAnnualPlan submittedForAgenda : Bool) : Bool :=
  onAnnualPlan && submittedForAgenda

theorem meetsOrdinaryLegislativeAgendaRuleBoundary : meetsOrdinaryLegislativeAgendaRule true true = true := by decide

example : meetsOrdinaryLegislativeAgendaRule true true = true := by decide
example : meetsOrdinaryLegislativeAgendaRule false true = false := by decide
```

</details>

> 第十四条　立法规划和年度立法计划在执行中确需调整的，由有关委员会研究提出，法制工作委员会汇总研究后向主任会议报告，经主任会议决定，向社会重新公布，同时报送省人民代表大会常务委员会法制工作委员会。

[第 14 条 · 计划调整程序 · 查看 Lean 形式化](普洱市人民代表大会及其常务委员会立法条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划调整程序。确需调整时须经委员会提出、法工委汇总报告、主任会议决定、重新公布及报送省级法工委。 -/
def completesLegislativePlanAdjustment (necessary committeeProposal legalCommitteeReport chairDecision publishedAgain reportedToProvince : Bool) : Bool :=
  necessary && committeeProposal && legalCommitteeReport && chairDecision && publishedAgain && reportedToProvince

theorem completesLegislativePlanAdjustmentBoundary : completesLegislativePlanAdjustment true true true true true true = true := by decide

example : completesLegislativePlanAdjustment true true true true true true = true := by decide
example : completesLegislativePlanAdjustment true true true true true false = false := by decide
```

</details>

> 第四十八条　向市人民代表大会及其常务委员会提出的地方性法规案，在列入会议议程前，提案人有权撤回，但是应当以书面形式提出。

[第 48 条 · 撤回法规案 · 查看 Lean 形式化](普洱市人民代表大会及其常务委员会立法条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 撤回法规案。市人大或常委会法规案列入议程前，提案人可书面撤回。 -/
def mayWithdrawLocalBill (proposer beforeAgenda written : Bool) : Bool :=
  proposer && beforeAgenda && written

theorem mayWithdrawLocalBillBoundary : mayWithdrawLocalBill true true true = true := by decide

example : mayWithdrawLocalBill true true true = true := by decide
example : mayWithdrawLocalBill true false true = false := by decide
```

</details>

> 第五十五条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州的人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施。

[第 55 条 · 区域协同立法 · 查看 Lean 形式化](普洱市人民代表大会及其常务委员会立法条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协同立法。市人大及常委会可按区域协调发展需要，与有关设区市或自治州立法机关协同制定法规，在本市或有关区域实施。 -/
def mayUseRegionalLegislationMechanism (developmentNeed cityLegislature eligiblePartner implementationInCity implementationInRelevantRegion : Bool) : Bool :=
  developmentNeed && cityLegislature && eligiblePartner && (implementationInCity || implementationInRelevantRegion)

theorem mayUseRegionalLegislationMechanismBoundary : mayUseRegionalLegislationMechanism true true true false true = true := by decide

example : mayUseRegionalLegislationMechanism true true true false true = true := by decide
example : mayUseRegionalLegislationMechanism true true true false false = false := by decide
```

</details>

> 第六十条　本条例自公布之日起施行。

[第 60 条 · 施行起点 · 查看 Lean 形式化](普洱市人民代表大会及其常务委员会立法条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行起点。条例从公布之日施行，档案公布日为2025年4月1日。日期编码为年月日整数。 -/
def hasReachedLegislationStartDate (date : Nat) : Bool :=
  decide (20250401 ≤ date)

theorem hasReachedLegislationStartDateBoundary : hasReachedLegislationStartDate 20250401 = true := by decide

example : hasReachedLegislationStartDate 20250401 = true := by decide
example : hasReachedLegislationStartDate 20250331 = false := by decide
```

</details>

### [普洱市古茶树资源保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9)

2018年4月3日公布，2018年7月1日施行。

> 第十五条　单位或者个人在古茶树资源保护范围内依法建设建筑物、构筑物或者其他工程，在进行项目规划、设计、施工时，应当对古茶树资源采取避让或者保护措施。

[第 15 条 · 全条 · 查看 Lean 形式化](普洱市古茶树资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
structure Measures where
  avoidance : Bool
  protection : Bool

def takesMeasure (measures : Measures) : Bool :=
  measures.avoidance || measures.protection

/-- 输入为在保护范围内依法建设的项目，各阶段分别判断。 -/
def meetsArticleFifteen (planning design construction : Measures) : Bool :=
  takesMeasure planning && takesMeasure design && takesMeasure construction

theorem missingDesignMeasuresFails (planning construction : Measures) :
    meetsArticleFifteen planning ⟨false, false⟩ construction = false := by
  simp [meetsArticleFifteen, takesMeasure]

example : meetsArticleFifteen ⟨true, false⟩ ⟨false, true⟩ ⟨true, true⟩ = true := by decide
example : meetsArticleFifteen ⟨true, true⟩ ⟨false, false⟩ ⟨true, true⟩ = false := by decide
```

</details>

### [普洱市思茅城区河道管理条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815)

索引公布日 2022-12-01，施行日 2023-01-01。

> 第一条　为了加强思茅城区河道管理，保障防洪安全，保护河道生态环境，发挥河道综合效益，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》《云南省普洱城市管理条例》等法律、法规，结合思茅区实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](普洱市思茅城区河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列示河道管理、防洪安全、生态环境保护和综合效益四项目的。 -/
def coversSimaoRiverPurposes (management floodSafety ecology benefits : Bool) : Bool :=
  management && floodSafety && ecology && benefits

theorem coversSimaoRiverPurposesBoundary : coversSimaoRiverPurposes true true true true = true := by decide

example : coversSimaoRiverPurposes true true true true = true := by decide
example : coversSimaoRiverPurposes true true true false = false := by decide
```

</details>

### [普洱市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb)

索引公布日 2020-07-31，施行日 2020-09-01。

> 第十三条　公民应当维护社区文明，自觉遵守下列行为规范：
> （一）合理使用公共区域，不私搭乱建，不在建筑物的阳台外、窗外、屋顶、外走廊、楼道等空间堆放、吊挂影响他人生活、危害他人安全的物品，不在公共绿地、楼道和楼顶等公共空间饲养动物、种植农作物；
> （二）爱护共用设施设备，不在绿地、他人车位和车库门口停车，不妨碍物业管理区域内道路通行；
> （三）饲养宠物，按照规定进行检疫免疫，保持环境卫生，不干扰他人生活；出户遛犬用束犬链（绳）牵领，主动避让他人，及时清理犬只粪便；
> （四）装修房屋，室内使用电器、乐器或者进行其他娱乐、体育锻炼等活动，不干扰他人正常工作、学习和生活；
> （五）其他社区文明行为规范。

[第 13 条 · 社区公共空间、共用设施、停车、养宠卫生与遛犬及室内活动 · 查看 Lean 形式化](普洱市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区公共空间、共用设施、停车、养宠卫生与遛犬及室内活动。列出所建模情形下的禁止行为。宠物检疫免疫及第五项外部规范留在模型之外。 -/
inductive CommunityConduct where
  | unauthorizedConstruction | disruptiveOrDangerousExteriorStorage
  | keepingAnimalsInCommonSpace | growingCropsInCommonSpace
  | damagingSharedFacilities | parkingOnGreenSpace | parkingInOthersSpace
  | parkingAtGarageEntrance | blockingPropertyRoad | unsanitaryPetKeeping
  | petDisturbance | walkingDogWithoutLeash | failingToYieldWhileWalkingDog
  | leavingDogWaste | disruptiveIndoorActivity | ordinaryUse

def violatesCommunityRule : CommunityConduct → Bool
  | .ordinaryUse => false
  | _ => true

theorem unleashedWalkViolates :
    violatesCommunityRule .walkingDogWithoutLeash = true := rfl

example : violatesCommunityRule .blockingPropertyRoad = true := rfl
example : violatesCommunityRule .ordinaryUse = false := rfl
```

</details>

> 第十七条　公民应当增强生态保护和公共卫生安全意识，移风易俗，革除滥食野生动物陋习，不购买、食用法律、法规规定的禁止交易、食用的野生动物。

[第 17 条 · 依法禁止交易或食用野生动物的购买与食用 · 查看 Lean 形式化](普洱市文明行为促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法禁止交易或食用野生动物的购买与食用。以法律法规已给出的禁交易、禁食用状态作为外部参数，按行为类别判断。 -/
inductive WildlifeConduct where
  | purchase | consumption

def violatesWildlifeRestriction (tradeProhibited consumptionProhibited : Bool) :
    WildlifeConduct → Bool
  | .purchase => tradeProhibited
  | .consumption => consumptionProhibited

theorem purchaseOfTradeProhibitedWildlife (consumptionProhibited : Bool) :
    violatesWildlifeRestriction true consumptionProhibited .purchase = true := rfl

example : violatesWildlifeRestriction false true .consumption = true := rfl
example : violatesWildlifeRestriction false true .purchase = false := rfl
```

</details>

### [普洱市景迈山古茶林文化景观保护条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4)

索引公布日 2022-12-01，施行日 2023-01-01。

> 第二条　普洱市景迈山古茶林文化景观（以下简称文化景观）保护区内自然人、法人和非法人组织的有关行为，应当遵守本条例。

[第 2 条 · 行为适用范围 · 查看 Lean 形式化](普洱市景迈山古茶林文化景观保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行为适用范围。保护区内自然人、法人、非法人组织的有关行为须遵守条例。 -/
def mustObserveLandscapeOrdinance (insideZone relevantConduct naturalPerson legalPerson unincorporated : Bool) : Bool :=
  insideZone && relevantConduct && (naturalPerson || legalPerson || unincorporated)

theorem mustObserveLandscapeOrdinanceBoundary : mustObserveLandscapeOrdinance true true false false true = true := by decide

example : mustObserveLandscapeOrdinance true true false false true = true := by decide
example : mustObserveLandscapeOrdinance false true false false true = false := by decide
```

</details>

> 第三条　本条例所称文化景观，是指澜沧拉祜族自治县（以下简称澜沧县）惠民镇景迈村、芒景村、芒云村芒云老寨和糯福乡勐宋村等生态环境范围内的古茶树、古树名木、植被、水体、地貌等自然物质与传统民居建筑、历史文物建筑等人类文化长期融合共同形成的有机和谐的景观体。

[第 3 条 · 文化景观定义 · 查看 Lean 形式化](普洱市景迈山古茶林文化景观保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化景观定义。文化景观是所述地理生态范围内自然物质与人类文化长期融合共同形成的景观体。 -/
def meetsCulturalLandscapeDefinition (withinNamedSetting naturalElements culturalElements longIntegration : Bool) : Bool :=
  withinNamedSetting && naturalElements && culturalElements && longIntegration

theorem meetsCulturalLandscapeDefinitionBoundary : meetsCulturalLandscapeDefinition true true true true = true := by decide

example : meetsCulturalLandscapeDefinition true true true true = true := by decide
example : meetsCulturalLandscapeDefinition true true true false = false := by decide
```

</details>

### [普洱市河道采砂管理条例](https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637)

索引公布日 2019-10-09，施行日 2020-01-01。

> 第一条　为了规范河道采砂行为，加强采砂管理，维护河势稳定，保障河道安全，保护河道生态环境，根据《中华人民共和国水法》《中华人民共和国防洪法》和《中华人民共和国河道管理条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](普洱市河道采砂管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列示行为规范、采砂管理、河势稳定、河道安全和生态环境保护五项目的。 -/
def coversSandMiningPurposes (conduct management riverStability safety ecology : Bool) : Bool :=
  conduct && management && riverStability && safety && ecology

theorem coversSandMiningPurposesBoundary : coversSandMiningPurposes true true true true true = true := by decide

example : coversSandMiningPurposes true true true true true = true := by decide
example : coversSandMiningPurposes true true false true true = false := by decide
```

</details>

> 第八条　河道采砂规划应当与国民经济和社会发展规划相适应，服从国土空间、生态环境保护、流域综合、饮用水水源保护、水生生物资源保护等规划，并与河道整治、旅游发展、水运发展等专业规划相衔接，符合河道防洪、通航、涉河工程安全以及河势稳定的要求。

[第 8 条 · 规划协调与安全要求 · 查看 Lean 形式化](普洱市河道采砂管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划协调与安全要求。采砂规划须适应经济社会发展规划、服从相关上位规划、衔接专业规划，并符合四项河道要求。 -/
def sandPlanMeetsRequirements (development superiorPlans sectorPlans flood navigation works riverStability : Bool) : Bool :=
  development && superiorPlans && sectorPlans && flood && navigation && works && riverStability

theorem sandPlanMeetsRequirementsBoundary : sandPlanMeetsRequirements true true true true true true true = true := by decide

example : sandPlanMeetsRequirements true true true true true true true = true := by decide
example : sandPlanMeetsRequirements true true true true false true true = false := by decide
```

</details>

> 第十条　下列区域为禁采区：
> （一）河道防洪工程、河道和航道整治工程、水库枢纽、水文监测设施、水环境监测设施、涵闸和取水、排水等工程及其附属设施的安全保护范围；
> （二）桥梁、港口、码头、浮桥、渡口、道路、水电站水工建筑物和构筑物、过河电缆、管道、航道、隧道等工程及其附属设施的安全保护范围；
> （三）生态保护红线范围内涉及河道管理的区域；
> （四）河道安全事故多发区域；
> （五）法律、法规规定禁止采砂的其他区域。

[第 10 条 · 禁采区 · 查看 Lean 形式化](普洱市河道采砂管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁采区。任一所列区域成立即为禁采区，两类工程均以安全保护范围为准。 -/
def isSandMiningProhibitedArea (riverWorks otherWorks ecologicalRedline accidentProne statutory : Bool) : Bool :=
  riverWorks || otherWorks || ecologicalRedline || accidentProne || statutory

theorem isSandMiningProhibitedAreaBoundary : isSandMiningProhibitedArea false false true false false = true := by decide

example : isSandMiningProhibitedArea false false true false false = true := by decide
example : isSandMiningProhibitedArea false false false false false = false := by decide
```

</details>

> 第十一条　下列时段为禁采期：
> （一）水位达到或者超过防洪警戒水位时；
> （二）影响水体生态环境功能时；
> （三）法律、法规规定禁止采砂的其他时段。

[第 11 条 · 禁采期 · 查看 Lean 形式化](普洱市河道采砂管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁采期。水位达到或超过防洪警戒水位、影响水体生态功能或有其他法定禁采情形时，为禁采期。 -/
def isSandMiningProhibitedPeriod (waterLevel alertLevel : Nat) (ecologicalImpact statutory : Bool) : Bool :=
  decide (alertLevel ≤ waterLevel) || ecologicalImpact || statutory

theorem isSandMiningProhibitedPeriodBoundary : isSandMiningProhibitedPeriod 10 10 false false = true := by decide

example : isSandMiningProhibitedPeriod 10 10 false false = true := by decide
example : isSandMiningProhibitedPeriod 9 10 false false = false := by decide
```

</details>

> 第十五条　县（区）人民政府水行政主管部门应当与中标人或者买受人订立河道采砂权出让合同，作出行政许可决定，办理河道采砂许可证，许可内容应当与采砂规划相衔接。

[第 15 条 · 采砂权出让与许可 · 查看 Lean 形式化](普洱市河道采砂管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采砂权出让与许可。县区水行政部门与中标人或买受人订立合同、作出许可决定、办理许可证，并使许可内容衔接规划。 -/
def meetsSandPermitRequirements (countyWaterAuthority winner buyer contract decision permit planAlignment : Bool) : Bool :=
  countyWaterAuthority && (winner || buyer) && contract && decision && permit && planAlignment

theorem meetsSandPermitRequirementsBoundary : meetsSandPermitRequirements true false true true true true true = true := by decide

example : meetsSandPermitRequirements true false true true true true true = true := by decide
example : meetsSandPermitRequirements true true false true true true false = false := by decide
```

</details>

> 第二十四条　县（区）人民政府水行政主管部门可以会同公安、自然资源、生态环境、交通运输、农业农村、应急管理、市场监管、林业和草原等相关行政主管部门及海事管理机构开展河道采砂管理联合执法，及时查处违法采砂行为，维护河道采砂秩序。

[第 24 条 · 联合执法权限 · 查看 Lean 形式化](普洱市河道采砂管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联合执法权限。县区水行政部门可与相关行政部门或海事管理机构联合开展采砂管理执法。 -/
def mayConductJointSandEnforcement (countyWaterAuthority relatedAgency maritimeAgency : Bool) : Bool :=
  countyWaterAuthority && (relatedAgency || maritimeAgency)

theorem mayConductJointSandEnforcementBoundary : mayConductJointSandEnforcement true false true = true := by decide

example : mayConductJointSandEnforcement true false true = true := by decide
example : mayConductJointSandEnforcement false true true = false := by decide
```

</details>

> 第三十四条　违反本条例规定的违法行为，本条例未作处罚规定的，依照有关法律法规的规定予以处罚。

[第 34 条 · 处罚衔接 · 查看 Lean 形式化](普洱市河道采砂管理条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚衔接。违反条例且本条例未作处罚规定时，依有关法律法规处罚。 -/
def usesExternalSandPenaltyRules (violatesOrdinance ordinancePenalty : Bool) : Bool :=
  violatesOrdinance && !ordinancePenalty

theorem usesExternalSandPenaltyRulesBoundary : usesExternalSandPenaltyRules true false = true := by decide

example : usesExternalSandPenaltyRules true false = true := by decide
example : usesExternalSandPenaltyRules true true = false := by decide
```

</details>

### [普洱市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7)

索引公布日 2024-11-28，施行日 2025-01-01。

> 第十九条　物业管理区域内的以下设施设备及场所属于业主共有：
> （一）物业服务用房、门卫房、监控室、共用设施设备使用的房屋；
> （二）共用的架空层、共用走廊、楼梯间、电梯间；
> （三）道路、绿地，但是属于城市公共道路、城市公共绿地或者明示属于私人所有的道路、绿地除外；
> （四）占用业主共有的道路或者其他场地用于停放汽车的车位；
> （五）法律、法规规定的其他共有部分。

[第 19 条 · 物业管理区域内列举设施与场所的共有认定 · 查看 Lean 形式化](普洱市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理区域内列举设施与场所的共有认定。区分列举房屋与共用部分、道路绿地的例外以及占用共有场地的车位。 -/
inductive PropertyFacility where
  | serviceRoom | gatehouse | monitoringRoom | sharedEquipmentRoom
  | sharedRaisedFloor | sharedCorridor | sharedStairwell | sharedElevatorRoom
  | road (municipalPublic expresslyPrivate : Bool)
  | greenSpace (municipalPublic expresslyPrivate : Bool)
  | parkingSpace (occupiesOwnerCommonGround : Bool)
  | other (designatedCommonByLaw : Bool)

def jointlyOwnedInManagementArea : PropertyFacility → Bool
  | .road municipalPublic expresslyPrivate
  | .greenSpace municipalPublic expresslyPrivate =>
      !(municipalPublic || expresslyPrivate)
  | .parkingSpace occupiesOwnerCommonGround => occupiesOwnerCommonGround
  | .other designatedCommonByLaw => designatedCommonByLaw
  | _ => true

theorem expresslyPrivateRoadExcluded (municipalPublic : Bool) :
    jointlyOwnedInManagementArea (.road municipalPublic true) = false := by
  cases municipalPublic <;> rfl

example : jointlyOwnedInManagementArea (.parkingSpace true) = true := rfl
example : jointlyOwnedInManagementArea (.greenSpace true false) = false := rfl
```

</details>

> 第二十条　业主依法享有的物业共用部位、共用设施设备的所有权或者使用权，建设单位不得擅自处分。

[第 20 条 · 建设单位对业主依法享有的物业共有权益的处分 · 查看 Lean 形式化](普洱市物业管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位对业主依法享有的物业共有权益的处分。处分涉及物业共用部分或设施设备，业主依法享有任一项所列权利，且建设单位处分未经授权时，触发限制。 -/
def barsDeveloperDisposal
    (commonProperty lawfulOwnership lawfulUse authorized : Bool) : Bool :=
  commonProperty && (lawfulOwnership || lawfulUse) && !authorized

theorem lawfulUseRightSuffices (lawfulOwnership : Bool) :
    barsDeveloperDisposal true lawfulOwnership true false = true := by
  cases lawfulOwnership <;> rfl

example : barsDeveloperDisposal true true false false = true := rfl
example : barsDeveloperDisposal true true true true = false := rfl
```

</details>

### [普洱市茶马古道文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee)

索引公布日 2025-12-01。

> 第十九条　本条例自2026年3月1日起施行。

[第 19 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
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
| [普洱市人民代表大会及其常务委员会立法条例](原文/普洱市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b6935c36c04) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定转致核对](条文补录3301.lean#L12) · [6](普洱市人民代表大会及其常务委员会立法条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [9](普洱市人民代表大会及其常务委员会立法条例.lean#L34) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [14](普洱市人民代表大会及其常务委员会立法条例.lean#L47) · [第 15 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 17 条 · 及时办理](条文补录1201.lean#L13) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L13) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 27 条 · 过半数](条文补录101.lean#L13) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 32 条 · 派员职责核对](条文补录2801.lean#L26) · [第 33 条 · 听取职责核对](条文补录2801.lean#L39) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 35 条 · 工作日数余量](条文补录001.lean#L14) · [第 36 条 · 条件义务](条文补录401.lean#L15) · [第 37 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 38 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 39 条 · 义务](行为规范001.lean#L20) · [第 40 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 41 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L12) · [第 42 条 · 过半数](条文补录101.lean#L26) · [第 43 条 · 期限余量](数值规则.lean#L11) · [第 44 条 · 日数余量](条文补录001.lean#L27) · [第 45 条 · 数量下限](条文补录101.lean#L41) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 47 条 · 并列行为核对](条文补录2301.lean#L12) · [48](普洱市人民代表大会及其常务委员会立法条例.lean#L60) · [第 49 条 · 主体许可行为](条文补录901.lean#L25) · [第 50 条 · 条件义务](条文补录401.lean#L28) · [第 51 条 · 办理管理主体](条文补录2201.lean#L12) · [第 52 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 53 条 · 数量下限](条文补录101.lean#L54) · [第 54 条 · 义务](行为规范001.lean#L24) · [55](普洱市人民代表大会及其常务委员会立法条例.lean#L73) · [第 56 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 57 条 · 义务](行为规范001.lean#L28) · [第 58 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 59 条 · 义务](行为规范001.lean#L32) · [60](普洱市人民代表大会及其常务委员会立法条例.lean#L86) |
| [普洱市古茶树资源保护条例](原文/普洱市古茶树资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630b1612b03ef9) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 可选行为记录](条文补录9901.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 主体权利行使](条文补录901.lean#L38) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 会同办理](条文补录1201.lean#L52) · [第 10 条 · 制定文件](条文补录1601.lean#L103) · [第 11 条 · 并列行为核对](条文补录2301.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L58) · [第 13 条 · 义务](行为规范001.lean#L62) · [第 14 条 · 制定文件](条文补录1601.lean#L116) · [15](普洱市古茶树资源保护条例.lean#L11) · [第 16 条 · 禁止行为](条文补录001.lean#L55) · [第 17 条 · 规划方案核对](条文补录1401.lean#L26) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 19 条 · 组织职责核对](条文补录2801.lean#L65) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 21 条 · 组织活动](条文补录1701.lean#L38) · [第 22 条 · 会同办理](条文补录1201.lean#L65) · [第 23 条 · 条件许可行为](条文补录901.lean#L51) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 25 条 · 并列行为核对](条文补录2301.lean#L40) · [第 26 条 · 罚款区间](条文补录001.lean#L75) · [第 27 条 · 罚款区间](条文补录001.lean#L88) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 29 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 30 条 · 何时开始施行](条文补录001.lean#L106) |
| [普洱市思茅城区河道管理条例](原文/普洱市思茅城区河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018562575cc84815) | 21 | [1](普洱市思茅城区河道管理条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L51) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 6 条 · 并列三项任务](条文补录1101.lean#L65) · [第 7 条 · 主体权利行使](条文补录901.lean#L64) · [第 8 条 · 义务](行为规范001.lean#L69) · [第 9 条 · 义务](行为规范001.lean#L73) · [第 10 条 · 义务](行为规范001.lean#L77) · [第 11 条 · 义务](行为规范001.lean#L81) · [第 12 条 · 义务](行为规范001.lean#L85) · [第 13 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 15 条 · 义务](行为规范001.lean#L89) · [第 16 条 · 义务](行为规范001.lean#L93) · [第 17 条 · 禁止行为](条文补录001.lean#L119) · [第 18 条 · 罚款区间](数值规则.lean#L26) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 20 条 · 法律法规转致](条文补录1001.lean#L78) · [第 21 条 · 何时开始施行](条文补录001.lean#L139) |
| [普洱市文明行为促进条例](原文/普洱市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L100) · [第 8 条 · 义务](行为规范001.lean#L104) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L44) · [13](普洱市文明行为促进条例.lean#L11) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 15 条 · 义务](行为规范001.lean#L108) · [第 16 条 · 义务](行为规范001.lean#L112) · [17](普洱市文明行为促进条例.lean#L39) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 20 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 21 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 22 条 · 工作措施与目标分列核对](条文补录14801.lean#L31) · [第 23 条 · 周期办理](条文补录1201.lean#L78) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 26 条 · 并列义务](条文补录401.lean#L80) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 28 条 · 并列行为核对](条文补录2301.lean#L54) · [第 29 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 31 条 · 周期办理](条文补录1201.lean#L91) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 33 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 35 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 38 条 · 何时开始施行](条文补录001.lean#L152) |
| [普洱市景迈山古茶林文化景观保护条例](原文/普洱市景迈山古茶林文化景观保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](普洱市景迈山古茶林文化景观保护条例.lean#L11) · [3](普洱市景迈山古茶林文化景观保护条例.lean#L24) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 义务](行为规范001.lean#L119) · [第 6 条 · 制定编制主体](条文补录2201.lean#L25) · [第 7 条 · 分项义务](条文补录301.lean#L31) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 10 条 · 分句条件义务](条文补录601.lean#L14) · [第 11 条 · 义务](行为规范001.lean#L123) · [第 12 条 · 义务](行为规范001.lean#L127) · [第 13 条 · 义务](行为规范001.lean#L131) · [第 14 条 · 禁止行为](条文补录001.lean#L165) · [第 15 条 · 禁止行为](条文补录001.lean#L187) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 17 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 19 条 · 登记备案要求](条文补录2401.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L135) · [第 21 条 · 义务](行为规范001.lean#L139) · [第 22 条 · 义务](行为规范001.lean#L143) · [第 23 条 · 并列四项任务](条文补录1101.lean#L78) · [第 24 条 · 制定文件](条文补录1601.lean#L155) · [第 25 条 · 义务](行为规范001.lean#L147) · [第 26 条 · 加强工作](条文补录1701.lean#L64) · [第 27 条 · 罚款区间](数值规则.lean#L42) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 29 条 · 法律法规转致](条文补录1001.lean#L130) · [第 30 条 · 何时开始施行](条文补录001.lean#L204) |
| [普洱市河道采砂管理条例](原文/普洱市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5acadb963637) | 35 | [1](普洱市河道采砂管理条例.lean#L11) · [第 2 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 主体权利行使](条文补录901.lean#L77) · [第 6 条 · 鼓励职责核对](条文补录2801.lean#L91) · [第 7 条 · 分句条件义务](条文补录601.lean#L27) · [8](普洱市河道采砂管理条例.lean#L24) · [第 9 条 · 分项义务](条文补录301.lean#L52) · [10](普洱市河道采砂管理条例.lean#L37) · [11](普洱市河道采砂管理条例.lean#L55) · [第 12 条 · 义务](行为规范001.lean#L154) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [15](普洱市河道采砂管理条例.lean#L71) · [第 16 条 · 分项义务](条文补录301.lean#L78) · [第 17 条 · 清单义务适用](条文补录2001.lean#L13) · [第 18 条 · 条件义务](条文补录401.lean#L93) · [第 19 条 · 阶段义务](条文补录501.lean#L41) · [第 20 条 · 列举情形之一](条文补录301.lean#L100) · [第 21 条 · 禁止行为](条文补录001.lean#L217) · [第 22 条 · 加强工作](条文补录1701.lean#L77) · [第 23 条 · 义务](行为规范001.lean#L158) · [24](普洱市河道采砂管理条例.lean#L84) · [第 25 条 · 逐项权利核对](条文补录4301.lean#L76) · [第 26 条 · 清单义务适用](条文补录2001.lean#L27) · [第 27 条 · 禁止行为](条文补录001.lean#L233) · [第 28 条 · 罚款区间](数值规则.lean#L60) · [第 29 条 · 罚款区间](条文补录001.lean#L250) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 31 条 · 罚款区间](条文补录001.lean#L264) · [第 32 条 · 罚款区间](条文补录001.lean#L279) · [第 33 条 · 列举行为处分核对](条文补录3401.lean#L12) · [34](普洱市河道采砂管理条例.lean#L97) · [第 35 条 · 何时开始施行](条文补录001.lean#L293) |
| [普洱市物业管理条例](原文/普洱市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L120) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 职责分工事项](条文补录801.lean#L101) · [第 7 条 · 分项义务](条文补录301.lean#L138) · [第 8 条 · 义务](行为规范001.lean#L165) · [第 9 条 · 按项核对权利行使](条文补录9301.lean#L63) · [第 10 条 · 清单义务适用](条文补录2001.lean#L41) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 12 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 13 条 · 主体许可行为](条文补录901.lean#L90) · [第 14 条 · 主体许可行为](条文补录901.lean#L103) · [第 15 条 · 列举情形之一](条文补录301.lean#L161) · [第 16 条 · 期限余量](数值规则.lean#L73) · [第 17 条 · 公示公开要求](条文补录2401.lean#L24) · [第 18 条 · 数量上限](条文补录101.lean#L65) · [19](普洱市物业管理条例.lean#L11) · [20](普洱市物业管理条例.lean#L44) · [第 21 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 22 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 25 条 · 责令事项及前提核对](条文补录14401.lean#L29) · [第 26 条 · 周期办理](条文补录1201.lean#L104) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 29 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 30 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 31 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 32 条 · 数量上限](条文补录101.lean#L77) · [第 33 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 36 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 37 条 · 条件义务](条文补录401.lean#L106) · [第 38 条 · 条件禁止](条文补录401.lean#L119) · [第 39 条 · 及时办理](条文补录1201.lean#L117) · [第 40 条 · 法律法规转致](条文补录1001.lean#L156) · [第 41 条 · 罚款上限](条文补录101.lean#L90) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 43 条 · 何时开始施行](条文补录001.lean#L306) |
| [普洱市养老服务促进条例](原文/普洱市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 并列三项任务](条文补录1101.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 7 条 · 层级履行核对](条文补录4701.lean#L13) · [第 8 条 · 并列义务](条文补录401.lean#L41) · [第 9 条 · 阶段义务](条文补录501.lean#L28) · [第 10 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 11 条 · 并列四项任务](条文补录1101.lean#L26) · [第 12 条 · 禁止](行为规范001.lean#L39) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 15 条 · 周期办理](条文补录1201.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L43) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 19 条 · 义务](行为规范001.lean#L47) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L51) · [第 22 条 · 督促职责核对](条文补录2801.lean#L52) · [第 23 条 · 制定文件](条文补录1601.lean#L25) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 25 条 · 两项措施逐项核对](条文补录14801.lean#L12) · [第 26 条 · 办理程度核对](条文补录2501.lean#L13) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 30 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 32 条 · 并列两项任务](条文补录1101.lean#L39) · [第 33 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 34 条 · 加强工作](条文补录1701.lean#L12) · [第 35 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 36 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 37 条 · 并列两项任务](条文补录1101.lean#L52) · [第 38 条 · 并列义务](条文补录401.lean#L54) · [第 39 条 · 周期办理](条文补录1201.lean#L39) · [第 40 条 · 加强工作](条文补录1701.lean#L25) · [第 41 条 · 并列义务](条文补录401.lean#L67) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 46 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 47 条 · 何时开始施行](条文补录001.lean#L42) |
| [普洱市茶马古道文化遗产保护条例](原文/普洱市茶马古道文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b07090ef031ee) | 19 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L182) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L91) · [第 8 条 · 数量下限](条文补录101.lean#L101) · [第 9 条 · 义务](行为规范001.lean#L172) · [第 10 条 · 分项义务](条文补录301.lean#L200) · [第 11 条 · 加强工作](条文补录1701.lean#L90) · [第 12 条 · 明示途径核对](条文补录2701.lean#L25) · [第 13 条 · 并列义务](条文补录401.lean#L132) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 16 条 · 法律法规转致](条文补录1001.lean#L182) · [第 17 条 · 罚款区间](条文补录001.lean#L319) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [19](施行日期.lean#L1) |
