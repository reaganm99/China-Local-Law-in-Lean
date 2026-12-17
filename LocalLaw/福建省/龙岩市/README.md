# 龙岩市地方性法规

[返回福建省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 22 件**　共归档 22 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 846 / 846 个可计条号，其中 826 条涉及具体规则，另有 20 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [龙岩市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c)

索引公布日 2019-09-27，施行日 2020-01-01。

> 第十六条　中小学校、幼儿园校门口规划应当满足学生治安安全、交通安全、接送便捷和应急疏散需要，门前及周围道路应当施划人行横道线，设置强制减速带和提示标志、标线以及防冲撞设施，并按有关规定合理设置家长接送区和临时停车区。

[第 16 条 · 校门口规划的交通与接送部分 · 查看 Lean 形式化](龙岩市中小学校幼儿园规划建设条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校门口规划的交通与接送部分。中小学校和幼儿园校门规划应满足学生交通安全和接送便捷需要，门前及周围道路应设置人行横道线、强制减速带和提示标志、标线，并按有关规定合理设置家长接送区和临时停车区。 -/
structure Article16TrafficPlan where
  meetsStudentTrafficSafetyNeeds : Bool
  meetsConvenientPickupNeeds : Bool
  crosswalksOnEntranceAndSurroundingRoads : Bool
  speedBumpsOnEntranceAndSurroundingRoads : Bool
  warningSignsOnEntranceAndSurroundingRoads : Bool
  warningMarkingsOnEntranceAndSurroundingRoads : Bool
  parentPickupZoneReasonableUnderApplicableRules : Bool
  temporaryParkingZoneReasonableUnderApplicableRules : Bool

def article16TrafficRequirements (plan : Article16TrafficPlan) : Bool :=
  plan.meetsStudentTrafficSafetyNeeds && plan.meetsConvenientPickupNeeds &&
  plan.crosswalksOnEntranceAndSurroundingRoads &&
  plan.speedBumpsOnEntranceAndSurroundingRoads &&
  plan.warningSignsOnEntranceAndSurroundingRoads &&
  plan.warningMarkingsOnEntranceAndSurroundingRoads &&
  plan.parentPickupZoneReasonableUnderApplicableRules &&
  plan.temporaryParkingZoneReasonableUnderApplicableRules

theorem article16_both_zones_required (plan : Article16TrafficPlan)
    (adequate : article16TrafficRequirements plan = true) :
    plan.parentPickupZoneReasonableUnderApplicableRules = true ∧
    plan.temporaryParkingZoneReasonableUnderApplicableRules = true := by
  simp only [article16TrafficRequirements, Bool.and_eq_true] at adequate
  exact ⟨adequate.1.2, adequate.2⟩

example : article16TrafficRequirements ⟨true, true, true, true, true, true, true, true⟩ =
    true := by decide
example : article16TrafficRequirements ⟨true, true, true, true, true, true, true, false⟩ =
    false := by decide
```

</details>

> 第二十四条　校内建筑因安全问题或学校发展需要拆除重建的，不超过原有高度或者超过原有高度但不影响周边采光、日照的，简化审批手续。

[第 24 条 · 校内建筑拆除重建的简化审批 · 查看 Lean 形式化](龙岩市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校内建筑拆除重建的简化审批。因安全问题或学校发展需要重建，且新高度不超原高度或超高但不影响周边采光和日照时，简化审批 -/
def simplifiedRebuildApproval (onCampus demolitionAndRebuild safetyIssue schoolDevelopment : Bool)
    (oldHeight newHeight : Nat) (affectsLighting affectsSunlight : Bool) : Prop :=
  onCampus = true ∧ demolitionAndRebuild = true ∧
    (safetyIssue = true ∨ schoolDevelopment = true) ∧
    (newHeight ≤ oldHeight ∨
      (oldHeight < newHeight ∧ affectsLighting = false ∧ affectsSunlight = false))

theorem tallerSchoolRebuildCanQualify (oldHeight newHeight : Nat)
    (safetyIssue : Bool) (higher : oldHeight < newHeight) :
    simplifiedRebuildApproval true true safetyIssue true oldHeight newHeight false false :=
  ⟨rfl, rfl, Or.inr rfl, Or.inr ⟨higher, rfl, rfl⟩⟩

example : simplifiedRebuildApproval true true true false 12 12 false false := by
  unfold simplifiedRebuildApproval
  decide

example : ¬ simplifiedRebuildApproval true true false true 12 13 false true := by
  unfold simplifiedRebuildApproval
  decide
```

</details>

> 第三十一条　开发建设单位违反本条例规定，有下列情形之一的，由市、县（市、区）人民政府确定的主管部门按照有关法律、法规的规定处理；构成犯罪的，依法追究刑事责任：
> （一）擅自改变配建中小学校、幼儿园建设用地用途的；
> （二）未按照规划同步进行中小学校、幼儿园配套建设的；
> （三）使用不合格或者对人体有毒有害建筑材料，建筑工程不符合质量标准的；
> （四）未经规划条件核实和验收合格，擅自将校舍、设施、场地投入使用的；
> （五）未将配建的中小学校、幼儿园的校舍、设施、场地及相关建设资料在规定期限内无条件移交的。

[第 31 条 · 第（一）、（二）、（五）项的行政处理触发条件 · 查看 Lean 形式化](龙岩市中小学校幼儿园规划建设条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（一）、（二）、（五）项的行政处理触发条件。开发建设单位有擅改配建用地用途、未按规划同步配建或未按期无条件移交的情形之一时，由确定的主管部门依法处理 -/
def listedDevelopmentViolationRequiresHandling (developer changedUse missedConcurrentConstruction
    missedUnconditionalHandover : Bool) : Bool :=
  developer && (changedUse || missedConcurrentConstruction || missedUnconditionalHandover)

theorem missedConcurrentConstructionTriggersHandling (changedUse missedUnconditionalHandover : Bool) :
    listedDevelopmentViolationRequiresHandling true changedUse true missedUnconditionalHandover = true := by
  cases changedUse <;> cases missedUnconditionalHandover <;> decide

example : listedDevelopmentViolationRequiresHandling true false false true = true := by decide
example : listedDevelopmentViolationRequiresHandling true false false false = false := by decide
```

</details>

### [龙岩市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c)

按索引 2025-04-02 公布版本，2025-04-02 施行。

> 第五条　坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局，发挥市人民代表大会及其常务委员会在地方立法工作中的主导作用。

[第 5 条 · 全条 · 查看 Lean 形式化](龙岩市人民代表大会及其常务委员会立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。立法工作格局包括党委领导、人大主导、政府依托、各方参与，并发挥市人民代表大会及其常务委员会在地方立法中的主导作用。 -/
inductive Article5Role where
  | partyLeadership | legislativeLead | governmentSupport | participation
  deriving DecidableEq

inductive Article5Actor where
  | partyCommittee | municipalCongress | municipalStandingCommittee | government | participatingParties

def article5Role : Article5Actor → Article5Role
  | .partyCommittee => .partyLeadership
  | .municipalCongress | .municipalStandingCommittee => .legislativeLead
  | .government => .governmentSupport
  | .participatingParties => .participation

theorem article5_municipal_legislative_lead :
    article5Role .municipalCongress = .legislativeLead ∧
    article5Role .municipalStandingCommittee = .legislativeLead := by decide

example : article5Role .partyCommittee = .partyLeadership := by decide
example : article5Role .government ≠ .legislativeLead := by decide
```

</details>

> 第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案在常务委员会门户网站或者本市范围内发行的报纸上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](龙岩市人民代表大会及其常务委员会立法条例.lean#L13)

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

> 第四十七条　省人民代表大会常务委员会要求对合法性问题和不适当部分进行修改或者不予批准的法规，由法制委员会进行修改，经主任会议研究决定列入常务委员会会议议程，常务委员会会议审议表决通过后，再报请省人民代表大会常务委员会批准。

[第 47 条 · 全条 · 查看 Lean 形式化](龙岩市人民代表大会及其常务委员会立法条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。省人大常委会要求作相应修改或者不予批准时，由法制委员会修改，经主任会议研究决定列入常委会会议议程，常委会会议审议表决通过后再报请省人大常委会批准。 -/
inductive Article47ProvincialAction where
  | requestedRevisionForLegalityOrImpropriety | withheldApproval | other

def article47Applies : Article47ProvincialAction → Bool
  | .requestedRevisionForLegalityOrImpropriety | .withheldApproval => true
  | .other => false

structure Article47Procedure where
  revisedByLegalAffairsCommittee : Bool
  placedOnAgendaByChairpersonsMeetingAfterRevision : Bool
  deliberatedAndPassedByStandingCommitteeAfterAgenda : Bool

def article47ReadyToResubmit (action : Article47ProvincialAction)
    (procedure : Article47Procedure) : Bool :=
  article47Applies action && procedure.revisedByLegalAffairsCommittee &&
    procedure.placedOnAgendaByChairpersonsMeetingAfterRevision &&
    procedure.deliberatedAndPassedByStandingCommitteeAfterAgenda

theorem article47_resubmission_after_review (action : Article47ProvincialAction)
    (trigger : article47Applies action = true) :
    article47ReadyToResubmit action ⟨true, true, true⟩ = true := by
  simp [article47ReadyToResubmit, trigger]

example : article47ReadyToResubmit .withheldApproval ⟨true, true, true⟩ = true := by decide
example : article47ReadyToResubmit .requestedRevisionForLegalityOrImpropriety
    ⟨true, true, false⟩ = false := by decide
example : article47ReadyToResubmit .withheldApproval ⟨true, false, true⟩ = false := by decide
```

</details>

### [龙岩市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e)

索引公布日 2019-11-28，施行日 2020-01-01。

> 第八条　鼓励和支持城市绿化的科学研究和技术创新，加强植物物种保育和引种，促进植物品种优良化和生态资源多样化，推广植物物种病虫害防治等先进技术，推进绿化科技成果转化。
> 鼓励单位和个人以投资、捐资、认养、自愿服务等方式，参与城市绿化建设和养护工作。捐资、认养的单位和个人可以享有绿地、树木一定期限的冠名权。

[第 8 条 · 仅第二款城市绿化捐资、认养冠名 · 查看 Lean 形式化](龙岩市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅第二款城市绿化捐资、认养冠名。捐资或认养可产生一定期限冠名资格。 -/
def namingEligibility (donates adopts : Bool) : Bool := donates || adopts

theorem adoption_suffices_for_naming_eligibility (donates : Bool) :
    namingEligibility donates true = true := by
  cases donates <;> decide

example : namingEligibility false true = true := by decide
example : namingEligibility false false = false := by decide
```

</details>

### [龙岩市实施林长制条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb)

索引公布日 2025-10-10，施行日 2025-12-01。

> 第六条　实施林长制应当推动下列工作：
> （一）加强森林资源保护，严守生态红线，依法打击破坏森林资源的违法犯罪行为；
> （二）科学推进国土绿化，加强森林生态修复，推广水土流失治理“长汀经验”，强化森林经营，提高森林质量；
> （三）深化林业综合改革，巩固提升林改“武平经验”，发展绿色生态富民产业；
> （四）加强森林资源监测监管，应用先进适用的科技手段，提高森林防火、防治林业有害生物、防范破坏森林资源行为等森林管护能力；
> （五）加强基层基础建设，完善基础配套服务体系，充实基层管护力量，提升基层支撑保障能力；
> （六）其他森林资源保护发展重点工作。

[第 6 条 · 第一至三项、第四项的监测监管和科技应用、第五及第六项 · 查看 Lean 形式化](龙岩市实施林长制条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一至三项、第四项的监测监管和科技应用、第五及第六项。实施林长制时应推动所列资源保护、绿化修复与经营、综合改革、监测监管及科技应用、基层建设与其他森林资源保护发展重点工作。 -/
structure Article6Work where
  protectForestResources : Bool
  observeEcologicalRedLines : Bool
  combatForestResourceOffensesAccordingToLaw : Bool
  advanceScientificLandGreening : Bool
  restoreForestEcology : Bool
  promoteChangtingErosionControlExperience : Bool
  strengthenForestManagement : Bool
  improveForestQuality : Bool
  deepenForestryReform : Bool
  consolidateAndImproveWupingReformExperience : Bool
  developGreenIndustriesBenefitingResidents : Bool
  monitorAndSuperviseForestResources : Bool
  useAdvancedSuitableTechnology : Bool
  strengthenLocalFoundations : Bool
  improveBasicSupportServices : Bool
  reinforceLocalForestCareStaffing : Bool
  improveLocalSupportCapacity : Bool
  advanceOtherKeyProtectionAndDevelopmentWork : Bool

def article6CoveredWork (work : Article6Work) : Bool :=
  work.protectForestResources && work.observeEcologicalRedLines &&
  work.combatForestResourceOffensesAccordingToLaw && work.advanceScientificLandGreening &&
  work.restoreForestEcology && work.promoteChangtingErosionControlExperience &&
  work.strengthenForestManagement && work.improveForestQuality && work.deepenForestryReform &&
  work.consolidateAndImproveWupingReformExperience && work.developGreenIndustriesBenefitingResidents &&
  work.monitorAndSuperviseForestResources && work.useAdvancedSuitableTechnology &&
  work.strengthenLocalFoundations && work.improveBasicSupportServices &&
  work.reinforceLocalForestCareStaffing && work.improveLocalSupportCapacity &&
  work.advanceOtherKeyProtectionAndDevelopmentWork

theorem article6_monitoring_required (work : Article6Work)
    (covered : article6CoveredWork work = true) :
    work.monitorAndSuperviseForestResources = true := by
  simp only [article6CoveredWork, Bool.and_eq_true] at covered
  exact covered.1.1.1.1.1.1.2

example : article6CoveredWork
    ⟨true, true, true, true, true, true, true, true, true, true, true, true, true,
     true, true, true, true, true⟩ = true := by decide
example : article6CoveredWork
    ⟨true, true, true, true, true, true, true, true, true, true, true, false, true,
     true, true, true, true, true⟩ = false := by decide
```

</details>

> 第二十三条　有下列表现之一的单位和个人，按照规定予以表扬奖励：
> （一）在国土绿化和生态修复中作出突出贡献的；
> （二）在森林防火、林业有害生物防控以及森林资源保护利用工作中成效显著的；
> （三）在实施林长制工作中履职尽责、勇于担当、成效突出，经验做法在省级以上部门表彰或者推广的；
> （四）在深化林业改革发展中起到引领示范作用，推动林业高质量发展中成绩突出的；
> （五）其他应当奖励的情形。

[第 23 条 · 仅第三项表扬奖励事由 · 查看 Lean 形式化](龙岩市实施林长制条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅第三项表扬奖励事由。履职尽责、勇于担当、成效突出，且经验做法获省级以上部门表彰或推广。 -/
def thirdGround (dutiful responsible effective provincial commended promoted : Bool) : Bool :=
  dutiful && responsible && effective && provincial && (commended || promoted)

theorem qualifies_when_practice_promoted (commended : Bool) :
    thirdGround true true true true commended true = true := by
  cases commended <;> decide

example : thirdGround true true true true false true = true := by decide
example : thirdGround true true true false true true = false := by decide
```

</details>

### [龙岩市实施河长制条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03)

索引公布日 2026-10-08，施行日 2026-10-08。

> 第七条　本市按照行政区域和水流域建立市、县、乡、村四级河长体系。
> 市、县两级设立总河长、副总河长，闽江流域龙岩段、汀江（含梅江）流域龙岩段、九龙江流域龙岩段设立市级河长，各河湖所在县（市、区）、乡（镇、街道）、村（居）分级分段设立河长。
> 闽江流域龙岩段、汀江（含梅江）流域龙岩段、九龙江流域龙岩段设立市级河道警长，各河湖对应县（市、区）、乡（镇、街道）河长由所在地公安机关配套设置河道警长。
> 总河长、副总河长、河长、河道警长的具体设立和确定，按照国家和省、市有关规定执行。

[第 7 条 · 河长体系和市级河长设置 · 查看 Lean 形式化](龙岩市实施河长制条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河长体系和市级河长设置。河长体系包括市县乡村四级，三处指定流域的龙岩段均设市级河长。 -/
inductive Basin where
  | minRiver | tingRiverIncludingMei | jiuLongRiver | other
inductive ChiefLevel where
  | municipal | county | township | village
def chiefSystemLevels : List ChiefLevel :=
  [.municipal, .county, .township, .village]
def requiresMunicipalChief : Basin → Bool
  | .minRiver | .tingRiverIncludingMei | .jiuLongRiver => true
  | .other => false
theorem designatedBasinsRequireMunicipalChief :
    requiresMunicipalChief .minRiver = true ∧
    requiresMunicipalChief .tingRiverIncludingMei = true ∧
    requiresMunicipalChief .jiuLongRiver = true := by decide
example : chiefSystemLevels.length = 4 := by decide
example : requiresMunicipalChief .other = false := by decide
```

</details>

> 第八条　总河长是本行政区域内河长制的第一责任人，对河湖管理、保护和治理负总责，负责河长制工作的组织领导和决策部署，协调解决河长制实施过程中的重大问题，组织督促检查本级副总河长、河长及下一级总河长履职情况。
> 副总河长协助总河长做好河湖管理、保护和治理的相关工作。

[第 8 条 · 总河长和副总河长的职责分工 · 查看 Lean 形式化](龙岩市实施河长制条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总河长和副总河长的职责分工。总河长承担总体责任并组织领导、决策部署、协调重大问题和组织督查，副总河长承担协助职责。 -/
inductive GeneralChiefRole where
  | chief | deputy
inductive GeneralChiefDuty where
  | overallResponsibility | leadAndDeploy | coordinateMajorIssues
  | organizeDutyReviews | assistGeneralChief
def hasGeneralChiefDuty : GeneralChiefRole → GeneralChiefDuty → Bool
  | .chief, .overallResponsibility | .chief, .leadAndDeploy
  | .chief, .coordinateMajorIssues | .chief, .organizeDutyReviews
  | .deputy, .assistGeneralChief => true
  | _, _ => false
theorem generalChiefAndDeputyDuties :
    hasGeneralChiefDuty .chief .overallResponsibility = true ∧
    hasGeneralChiefDuty .chief .organizeDutyReviews = true ∧
    hasGeneralChiefDuty .deputy .assistGeneralChief = true := by decide
example : hasGeneralChiefDuty .chief .coordinateMajorIssues = true := by decide
example : hasGeneralChiefDuty .deputy .overallResponsibility = false := by decide
```

</details>

### [龙岩市客家文化保护条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa)

索引公布日 2022-12-01，施行日 2023-01-01。

> 第二十二条　提供公共文化服务的文化馆、博物馆等机构和教育实践基地，以及利用财政性资金举办的文艺表演团体、演出场所经营单位等，根据各自业务范围，推动开展客家文化的整理、研究、学术交流和项目宣传、展示。

[第 22 条 · 客家文化工作主体与业务范围 · 查看 Lean 形式化](龙岩市客家文化保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客家文化工作主体与业务范围。提供公共文化服务的相关机构和教育实践基地，以及使用财政性资金举办的相关文艺表演团体和演出场所经营单位，在其业务范围内推动相关客家文化工作。 -/
inductive CultureBody where
  | cultureInstitution | educationPracticeBase | performingGroup | venueOperator | other
def promotesHakkaCulture
    (body : CultureBody) (publicService fiscalFunding withinScope : Bool) : Bool :=
  withinScope && (match body with
    | .cultureInstitution | .educationPracticeBase => publicService
    | .performingGroup | .venueOperator => fiscalFunding
    | .other => false)
theorem fundedPerformanceGroupPromotesWithinScope (publicService : Bool) :
    promotesHakkaCulture .performingGroup publicService true true = true := by rfl
example : promotesHakkaCulture .cultureInstitution true false true = true := by decide
example : promotesHakkaCulture .venueOperator true true false = false := by decide
```

</details>

### [龙岩市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff)

索引公布日 2026-10-08，施行日 2026-10-08。

> 第二十六条　可能发生污染天气时，市、县（市、区）人民政府应当发布大气污染预警等级，及时启动应急预案，并根据应急需要启动停止工地土石方作业和建（构）筑物爆破拆除施工等扬尘管理控制应急措施。
> 气象预报风速达到五级以上时，施工单位应当停止工地土石方作业和建（构）筑物爆破拆除施工。

[第 26 条 · 污染天气预警与工地土石方作业 · 查看 Lean 形式化](龙岩市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染天气预警与工地土石方作业。可能发生污染天气时，市、县政府发布预警等级并及时启动应急预案，按应急需要启动土石方停工措施。预报风速达到五级时，施工单位停止土石方作业。 -/
def requiresPollutionAlert (pollutionWeatherPossible : Bool) : Prop :=
  pollutionWeatherPossible = true
def requiresEmergencyPlan (pollutionWeatherPossible : Bool) : Prop :=
  pollutionWeatherPossible = true
def requiresEarthworkEmergencyMeasure
    (pollutionWeatherPossible emergencyNeedsEarthworkStop : Bool) : Bool :=
  pollutionWeatherPossible && emergencyNeedsEarthworkStop
def requiresEarthworkStop (forecastWindForce : Nat) : Bool :=
  decide (5 ≤ forecastWindForce)
theorem earthworkStopsAtForceFive : requiresEarthworkStop 5 = true := by decide
example : requiresEarthworkStop 6 = true := by decide
example : requiresEarthworkStop 4 = false := by decide
example : requiresEarthworkEmergencyMeasure true false = false := by decide
```

</details>

### [龙岩市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1)

索引公布日 2026-10-08，施行日 2026-10-08。

> 第十九条　城市建成区以及实行城市化管理区域内临街、临巷的单位和个人，应当对责任区范围内的市容市貌、环境卫生、绿化亮化履行“门前三包”的责任要求。

[第 19 条 · 门前三包责任的适用范围 · 查看 Lean 形式化](龙岩市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 门前三包责任的适用范围。两类区域内临街或临巷的单位和个人承担该责任 -/
def frontageCareRequired (builtUp urbanManaged streetFacing alleyFacing : Bool) : Bool :=
  (builtUp || urbanManaged) && (streetFacing || alleyFacing)

theorem urbanManagedAlleyRequiresFrontageCare (builtUp streetFacing : Bool) :
    frontageCareRequired builtUp true streetFacing true = true := by
  cases builtUp <;> cases streetFacing <;> decide

example : frontageCareRequired true false true false = true := by decide
example : frontageCareRequired true true false false = false := by decide
example : frontageCareRequired false false true true = false := by decide
```

</details>

> 第二十条　鼓励公民无偿献血和自愿捐献造血干细胞、人体器官、骨髓、遗体，依法保护其合法权益。

[第 20 条 · 合法权益保护分句 · 查看 Lean 形式化](龙岩市文明行为促进条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合法权益保护分句。本条所指参与活动的公民，其合法权益依法受到保护。以是否为本条所指参与活动的公民和是否为该公民的合法权益来界定分句范围。 -/
def article20ProtectionApplies (participatingCitizen lawfulInterest : Bool) : Bool :=
  participatingCitizen && lawfulInterest

theorem article20_protection_scope (participatingCitizen lawfulInterest : Bool) :
    article20ProtectionApplies participatingCitizen lawfulInterest = true ↔
    participatingCitizen = true ∧ lawfulInterest = true := by
  simp [article20ProtectionApplies]

example : article20ProtectionApplies true true = true := by decide
example : article20ProtectionApplies false true = false := by decide
example : article20ProtectionApplies true false = false := by decide
```

</details>

> 第三十一条　违反本条例规定，一年内被依照本条例行政处罚五次以上且情节严重，或者拒不履行处罚决定的，有关行政执法部门应当告知行为人所在单位或者社区，作为对行为人年度绩效考评和取消评先评优资格的依据，并依法纳入本市社会信用信息共享平台和综治诚信信息系统。

[第 31 条 · 执法部门告知义务的触发条件 · 查看 Lean 形式化](龙岩市文明行为促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法部门告知义务的触发条件。违反本条例且在一年内依本条例受罚至少五次、情节严重，或拒不履行相应处罚决定时触发 -/
def enforcementNoticeRequired (violated : Bool) (penaltiesWithinYear : Nat)
    (serious refused : Bool) : Bool :=
  violated && ((decide (5 ≤ penaltiesWithinYear) && serious) || refused)

theorem refusalTriggersNotice (penaltiesWithinYear : Nat) (serious : Bool) :
    enforcementNoticeRequired true penaltiesWithinYear serious true = true := by
  simp [enforcementNoticeRequired]

example : enforcementNoticeRequired true 5 true false = true := by decide
example : enforcementNoticeRequired true 4 true false = false := by decide
example : enforcementNoticeRequired true 5 false false = false := by decide
```

</details>

> 第四十七条　单位或者个人在人民政府划定的禁止燃放烟花爆竹的区域和时限内，有燃放烟花爆竹等禁止性行为的，依照《龙岩市烟花爆竹燃放管理条例》处罚。

[第 47 条 · 全条 · 查看 Lean 形式化](龙岩市文明行为促进条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。单位或者个人在人民政府划定的禁放区域和时限内实施燃放烟花爆竹等禁止性行为的，处罚依据是《龙岩市烟花爆竹燃放管理条例》。 -/
inductive Article47Actor where
  | organization | individual

inductive Article47Conduct where
  | dischargedFireworks | otherProhibitedConduct | outsideProhibitedConduct

inductive Article47PenaltyBasis where
  | fireworksDischargeRegulation
  deriving DecidableEq

def article47ProhibitedConduct : Article47Conduct → Bool
  | .dischargedFireworks | .otherProhibitedConduct => true
  | .outsideProhibitedConduct => false

def article47PenaltyBasis (_actor : Article47Actor) (conduct : Article47Conduct)
    (inGovernmentDesignatedArea inGovernmentDesignatedPeriod : Bool) :
    Option Article47PenaltyBasis :=
  if article47ProhibitedConduct conduct && inGovernmentDesignatedArea &&
      inGovernmentDesignatedPeriod then
    some .fireworksDischargeRegulation
  else
    none

theorem article47_cited_penalty_requires_place_and_time
    (actor : Article47Actor) (conduct : Article47Conduct) (area period : Bool)
    (prohibited : article47ProhibitedConduct conduct = true) :
    article47PenaltyBasis actor conduct area period = some .fireworksDischargeRegulation ↔
    area = true ∧ period = true := by
  cases area <;> cases period <;> simp [article47PenaltyBasis, prohibited]

example : article47PenaltyBasis .organization .dischargedFireworks true true =
    some .fireworksDischargeRegulation := by decide
example : article47PenaltyBasis .individual .otherProhibitedConduct true false = none := by decide
example : article47PenaltyBasis .individual .outsideProhibitedConduct true true = none := by decide
```

</details>

### [龙岩市暴雨灾害预警与响应条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e)

索引公布日 2025-10-10，施行日 2025-12-01。

> 第一条　为了规范暴雨灾害预警与响应活动，避免、减轻暴雨灾害造成的损失，保障人民群众生命财产安全，根据《中华人民共和国突发事件应对法》、《中华人民共和国防洪法》、《中华人民共和国防汛条例》、《气象灾害防御条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](龙岩市暴雨灾害预警与响应条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。预警响应规范旨在减少损失并保护生命财产。 -/
def rainPurpose (regulatesResponse reducesLoss protectsLifeAndProperty : Bool) : Bool := regulatesResponse && reducesLoss && protectsLifeAndProperty

theorem rainPurposePasses : rainPurpose true true true = true := by decide

example : rainPurpose true true true = true := by decide
example : rainPurpose true true false = false := by decide
```

</details>

> 第三条　暴雨灾害预警与响应工作坚持人民至上、生命至上，遵循党委领导、政府主导，预防为主、科学防御，部门联动、社会参与的原则。

[第 3 条 · 协调与参与原则 · 查看 Lean 形式化](龙岩市暴雨灾害预警与响应条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协调与参与原则。实行政府主导、部门联动和社会参与。 -/
def rainCoordination (governmentLed agenciesCooperate publicParticipates : Bool) : Bool := governmentLed && agenciesCooperate && publicParticipates

theorem rainCoordinationPasses : rainCoordination true true true = true := by decide

example : rainCoordination true true true = true := by decide
example : rainCoordination true false true = false := by decide
```

</details>

> 第十二条　暴雨预警由气象主管机构所属气象台站向社会统一发布，并根据天气变化情况及时变更或者解除，同时通报本级人民政府、防汛指挥机构以及相关部门。

[第 12 条 · 暴雨预警的统一发布与通报 · 查看 Lean 形式化](龙岩市暴雨灾害预警与响应条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暴雨预警的统一发布与通报。所属气象台站统一发布并通报同级政府、防汛指挥机构及有关部门。 -/
def rainNotice (weatherStation unified government command departments : Bool) : Bool := weatherStation && unified && government && command && departments

theorem rainNoticePasses : rainNotice true true true true true = true := by decide

example : rainNotice true true true true true = true := by decide
example : rainNotice true true true false true = false := by decide
```

</details>

> 第十三条　行业主管部门应当密切研判本行业因暴雨引发的灾害风险，并依照法定职责和相关要求适时发布或者变更、解除本行业灾害预警信息，同时通报本级人民政府、防汛指挥机构以及相关部门：
> （一）地质灾害气象风险预警由自然资源主管部门会同气象主管机构发布；
> （二）洪水预警由水文机构发布；
> （三）山洪灾害风险预警由水行政主管部门发布；
> （四）其他行业预警由相应主管部门依职权发布。

[第 13 条 · 地质灾害气象风险预警发布 · 查看 Lean 形式化](龙岩市暴雨灾害预警与响应条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地质灾害气象风险预警发布。自然资源主管部门会同气象主管机构发布。 -/
def geologicalWarning (naturalResources meteorology : Bool) : Bool := naturalResources && meteorology

theorem geologicalWarningPasses : geologicalWarning true true = true := by decide

example : geologicalWarning true true = true := by decide
example : geologicalWarning true false = false := by decide
```

</details>

> 第十七条　各级人民政府及其有关部门、防汛指挥机构及其成员单位应当根据暴雨灾害预警信息以及雨情、险情、灾情发展变化，按照职责和预案及时启动相应级别的响应措施，向社会公布并依法报告。

[第 17 条 · 启动响应后的程序要求 · 查看 Lean 形式化](龙岩市暴雨灾害预警与响应条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 启动响应后的程序要求。响应启动后向社会公布并依法报告。 -/
def responseDisclosure (started announced lawfullyReported : Bool) : Bool := !started || (announced && lawfullyReported)

theorem responseDisclosurePasses : responseDisclosure true true true = true := by decide

example : responseDisclosure true true true = true := by decide
example : responseDisclosure true false true = false := by decide
```

</details>

> 第十八条　应急响应启动后，市、县（市、区）人民政府及其防汛指挥机构可以根据应急响应级别、当地暴雨灾害的特点和可能造成的危害，结合预案要求，采取下列一项或者多项应急措施：
> （一）划定、标明暴雨灾害危险区域，采取相应封闭措施、启用应急避难场所，组织人员撤离、疏散，开展自救互救；
> （二）及时发布避险意见和风险提示；
> （三）关闭或者限制使用易受暴雨灾害危害的场所；
> （四）停工（业）、停产、停课、休市或者调整工作时间；
> （五）组织修建抢险救灾临时工程，保障道路、通信、供电、供水、供气、供热等设施的安全和正常运行；
> （六）调集应急救援所需物资、设备，保障基本生活必需品和药品的供应；
> （七）依法临时调用房屋、运输工具、设施设备和场地等；
> （八）责令有关部门、单位和消防救援队伍、专业应急救援队伍、地方应急救援队伍等进入应急待命状态；
> （九）法律、法规规定的其他防护性、保护性措施。

[第 18 条 · 发布避险意见和风险提示 · 查看 Lean 形式化](龙岩市暴雨灾害预警与响应条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发布避险意见和风险提示。响应启动后，有权的市县政府及其防汛指挥机构可结合预案等发布避险意见和风险提示。 -/
def riskAdvisory (started competentAuthority consistentWithPlan : Bool) : Bool := started && competentAuthority && consistentWithPlan

theorem riskAdvisoryPasses : riskAdvisory true true true = true := by decide

example : riskAdvisory true true true = true := by decide
example : riskAdvisory false true true = false := by decide
```

</details>

> 第二十条　城区发生暴雨时，城市管理、公安、住房和城乡建设等有关部门应当按照各自职责及时对易积水区域、路段开展巡查、排水作业，采取交通疏导、管制等措施，避免或者减少交通拥堵、安全事故的发生。
> 易涝区域的地下停车场或者下沉式建筑、设施的所有者或者管理者，应当设置符合防御暴雨需要的挡水和排水设施、警示标志以及群众应急避险疏散的安全指引。

[第 20 条 · 易涝设施的警示与指引 · 查看 Lean 形式化](龙岩市暴雨灾害预警与响应条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易涝设施的警示与指引。易涝区域地下停车场或下沉设施的所有者或者管理者需设置警示标志和应急疏散安全指引。 -/
def facilityWarning (coveredFacility responsibleParty signs evacuationGuidance : Bool) : Bool := !(coveredFacility && responsibleParty) || (signs && evacuationGuidance)

theorem facilityWarningPasses : facilityWarning true true true true = true := by decide

example : facilityWarning true true true true = true := by decide
example : facilityWarning true true true false = false := by decide
```

</details>

> 第二十四条　学校、幼儿园、托育机构、校外培训机构应当关注暴雨发展变化情况，接到暴雨灾害预警信息后，采取适当措施，保障幼儿和学生安全。

[第 24 条 · 教育托育机构接收预警后的义务 · 查看 Lean 形式化](龙岩市暴雨灾害预警与响应条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育托育机构接收预警后的义务。相关机构接到预警后应采取适当措施保障幼儿和学生安全。 -/
def studentProtection (coveredInstitution warningReceived appropriateMeasures : Bool) : Bool := !(coveredInstitution && warningReceived) || appropriateMeasures

theorem studentProtectionPasses : studentProtection true true true = true := by decide

example : studentProtection true true true = true := by decide
example : studentProtection true true false = false := by decide
```

</details>

> 第二十六条　矿山、金属冶炼以及危险化学品企业，应当根据暴雨预警信号级别及时调整生产经营活动，避免发生生产安全事故。
> 建筑施工单位应当加强对建筑施工工地基坑支护、起重机械、脚手架、临建板房稳固情况和用电设施安全性能的检查维护，停止高空作业，必要时停止其他相关作业。

[第 26 条 · 相关企业的生产经营调整 · 查看 Lean 形式化](龙岩市暴雨灾害预警与响应条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关企业的生产经营调整。适用企业应按暴雨预警信号级别及时调整生产经营。 -/
def productionAdjustment (coveredEnterprise adjustedPromptly matchesSignalLevel : Bool) : Bool := !coveredEnterprise || (adjustedPromptly && matchesSignalLevel)

theorem productionAdjustmentPasses : productionAdjustment true true true = true := by decide

example : productionAdjustment true true true = true := by decide
example : productionAdjustment true true false = false := by decide
```

</details>

> 第二十八条　公众应当注意收听、收看暴雨灾害预警信息，随时了解暴雨动态，主动采取避险措施，避免到暴雨发生的区域活动，尽量减少外出，户外人员应当寻找安全地带避雨、避险。

[第 28 条 · 公众获取暴雨预警信息 · 查看 Lean 形式化](龙岩市暴雨灾害预警与响应条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众获取暴雨预警信息。公众注意收听、收看暴雨预警并随时了解暴雨动态。 -/
def publicWarningAwareness (followsWarnings followsDevelopments : Bool) : Bool := followsWarnings && followsDevelopments

theorem publicWarningAwarenessPasses : publicWarningAwareness true true = true := by decide

example : publicWarningAwareness true true = true := by decide
example : publicWarningAwareness true false = false := by decide
```

</details>

> 第四十条　市、县（市、区）人民政府根据各自地形特征、水系分布特点，加强与梅州市以外的周边市、县（市、区）在暴雨灾害预警与响应工作上的区域协作，提高暴雨灾害防御能力，共同做好区域联防联控。

[第 40 条 · 区域协作的对象 · 查看 Lean 形式化](龙岩市暴雨灾害预警与响应条例.lean#L146)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协作的对象。区域协作条款所述对象是梅州市以外的周边市、县（市、区）。 -/
def rainRegionalPartner (neighboring coveredJurisdiction isMeizhou : Bool) : Bool := neighboring && coveredJurisdiction && !isMeizhou

theorem rainRegionalPartnerPasses : rainRegionalPartner true true false = true := by decide

example : rainRegionalPartner true true false = true := by decide
example : rainRegionalPartner true true true = false := by decide
```

</details>

> 第四十七条　本条例自2025年12月1日起施行。

[第 47 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251201 day

theorem boundary : ¬ started 20251130 ∧ started 20251201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [龙岩市汀江保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06)

索引公布日 2026-10-08，施行日 2026-10-08。

> 第三十九条　汀江流域保护实行河长制，建立市、县、乡、村四级河长责任体系，并由所在地公安机关在市、县、乡对应的河段设置河道警长，分级分段组织领导本行政区域内汀江流域水资源保护、水域岸线管理保护、水污染防治、水环境治理、水生态修复、执法监管等工作。
> 河道专管员负责有关河段的日常巡查及其情况报告，配合有关主管部门现场执法和涉河涉水纠纷调处等工作。

[第 39 条 · 汀江流域河长分级、河道警长设置与专管员职责 · 查看 Lean 形式化](龙岩市汀江保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 汀江流域河长分级、河道警长设置与专管员职责。河长责任体系覆盖市、县、乡、村。所在地公安机关在市、县、乡对应河段设置河道警长。本行政区域内六项列举工作应分级分段组织领导。专管员负责日常巡查、报告情况，并配合现场执法和涉河涉水纠纷调处。 -/
inductive RiverGovernanceLevel where
  | city | county | township | village

def riverChiefCoverageComplete (hasChief : RiverGovernanceLevel → Bool) : Bool :=
  hasChief .city && hasChief .county && hasChief .township && hasChief .village

def riverPoliceCoverageComplete (localPoliceAssigned : RiverGovernanceLevel → Bool) : Bool :=
  localPoliceAssigned .city && localPoliceAssigned .county && localPoliceAssigned .township

def riverPatrolStaffComplies
    (inspectsDaily reportsFindings assistsEnforcement assistsDisputeResolution : Bool) : Bool :=
  inspectsDaily && reportsFindings && assistsEnforcement && assistsDisputeResolution

theorem villageHasRiverChiefRequirement :
    let coverage : RiverGovernanceLevel → Bool := fun level =>
      match level with
      | .village => false
      | _ => true
    riverChiefCoverageComplete coverage = false ∧
      riverPoliceCoverageComplete coverage = true := by
  decide

example : riverChiefCoverageComplete (fun _ => true) = true := by decide
example : riverPoliceCoverageComplete (fun level =>
    match level with
    | .township => false
    | _ => true) = false := by decide
example : riverPatrolStaffComplies true true true true = true := by decide
example : riverPatrolStaffComplies true false true true = false := by decide


inductive RiverProtectionWork where
  | waterResources | watersAndBanks | pollutionPrevention | waterEnvironment
  | ecologicalRestoration | enforcementOversight

def riverSectionLeadershipComplete (inJurisdiction : Bool)
    (organizedByLevelAndSection : RiverProtectionWork → Bool) : Bool :=
  !inJurisdiction ||
    (organizedByLevelAndSection .waterResources &&
     organizedByLevelAndSection .watersAndBanks &&
     organizedByLevelAndSection .pollutionPrevention &&
     organizedByLevelAndSection .waterEnvironment &&
     organizedByLevelAndSection .ecologicalRestoration &&
     organizedByLevelAndSection .enforcementOversight)

example : riverSectionLeadershipComplete true (fun _ => true) = true := by decide
example : riverSectionLeadershipComplete true (fun work =>
    match work with
    | .ecologicalRestoration => false
    | _ => true) = false := by decide
```

</details>

### [龙岩市海绵城市条例](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9)

索引公布日 2023-09-27，施行日 2023-12-01。

> 第二条　本条例适用于本市城市规划区内和县人民政府所在地的镇（街道）规划区内海绵城市的规划建设、运行维护和监督管理等活动。

[第 2 条 · 适用的规划区域 · 查看 Lean 形式化](龙岩市海绵城市条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用的规划区域。适用于本市城市规划区和县政府所在地镇（街道）规划区内的相关活动。 -/
def spongeTerritorialScope (urbanPlanningArea countySeatPlanningArea coveredActivity : Bool) : Bool := (urbanPlanningArea || countySeatPlanningArea) && coveredActivity

theorem spongeTerritorialScopePasses : spongeTerritorialScope false true true = true := by decide

example : spongeTerritorialScope false true true = true := by decide
example : spongeTerritorialScope false false true = false := by decide
```

</details>

> 第二十二条　海绵城市设施运行维护单位应当履行下列维护管理责任：
> （一）建立健全海绵城市设施运行维护管理制度和操作规程；
> （二）配备相应的维护人员，做好人员培训；
> （三）对海绵城市设施进行登记，对隐蔽建设和存在安全风险的设施进行标识；
> （四）开展日常监测、巡查、养护和维修，保障设施正常运行；
> （五）法律、法规和国家、省、市有关海绵城市维护管理规定的其他责任。

[第 22 条 · 设施登记标识 · 查看 Lean 形式化](龙岩市海绵城市条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施登记标识。运维单位登记设施，并标识隐蔽设施和存在安全风险的设施。 -/
def spongeRegistration (registered concealed presentsRisk marked : Bool) : Bool := registered && (!(concealed || presentsRisk) || marked)

theorem spongeRegistrationPasses : spongeRegistration true true false true = true := by decide

example : spongeRegistration true true false true = true := by decide
example : spongeRegistration true false true false = false := by decide
```

</details>

> 第二十三条　任何单位和个人不得侵占、毁坏、擅自挖掘、拆除、改动海绵城市设施，不得向海绵城市设施倾倒、堆放、丢弃、遗撒固体废物，不得向海绵城市设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣。
> 因工程建设等需要，确需挖掘、拆除、改动、占用海绵城市设施的，建设单位应当报经城市管理主管部门或者其他有管理权限的行政管理部门同意，依法办理相关手续，并承担包括恢复、改建和采取临时措施在内的全部费用。

[第 23 条 · 确需变动设施时的审批与费用 · 查看 Lean 形式化](龙岩市海绵城市条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确需变动设施时的审批与费用。建设单位应取得有权部门同意、依法办理手续并承担全部费用。 -/
def spongeAlterationProcedure (necessary competentApproval proceduresCompleted allCostsAssumed : Bool) : Bool := necessary && competentApproval && proceduresCompleted && allCostsAssumed

theorem spongeAlterationProcedurePasses : spongeAlterationProcedure true true true true = true := by decide

example : spongeAlterationProcedure true true true true = true := by decide
example : spongeAlterationProcedure true true true false = false := by decide
```

</details>

> 第二十四条　市、县（市、区）人民政府应当加强对海绵城市建设与管理工作的支持和保障：
> （一）统筹安排海绵城市建设资金和海绵城市设施运行维护费用，建立多元化海绵城市建设投融资机制，并将相关建设管理资金纳入本级财政年度预算；
> （二）加强专业人才队伍建设；
> （三）完善产业扶持政策，促进海绵城市建设相关产业的发展壮大；
> （四）鼓励和支持海绵城市建设的科学研究和技术创新，推广应用海绵城市建设的新材料、新技术、新产品；
> （五）广泛开展海绵城市建设的科普宣传，引导和鼓励社会公众参与海绵城市建设。

[第 24 条 · 政府资金保障 · 查看 Lean 形式化](龙岩市海绵城市条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府资金保障。相关建设管理资金纳入本级财政年度预算。 -/
def spongeBudgetDuty (cityOrCountyGovernment relatedFunds annualBudgetInclusion : Bool) : Bool := !(cityOrCountyGovernment && relatedFunds) || annualBudgetInclusion

theorem spongeBudgetDutyPasses : spongeBudgetDuty true true true = true := by decide

example : spongeBudgetDuty true true true = true := by decide
example : spongeBudgetDuty true true false = false := by decide
```

</details>

### [龙岩市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d)

索引公布日 2026-10-08，施行日 2026-10-08。

> 第一条　为了加强烟花爆竹燃放管理，防治噪声污染、大气污染，保障公共安全和人身、财产安全，营造良好的生产生活环境，根据《中华人民共和国生态环境法典》、国务院《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 污染防治目的 · 查看 Lean 形式化](龙岩市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染防治目的。烟花爆竹燃放管理目的包括防治噪声污染和大气污染。 -/
def pollutionControlPurpose (targetsNoise targetsAir : Bool) : Bool := targetsNoise && targetsAir

theorem pollutionControlPurposePasses : pollutionControlPurpose true true = true := by decide

example : pollutionControlPurpose true true = true := by decide
example : pollutionControlPurpose true false = false := by decide
```

</details>

> 第三条　本条例所称烟花爆竹，是指以烟火药为主要原料制成，引燃后能产生光、声、色、型、烟雾等效果，用于观赏，具有易燃易爆危险的物品。

[第 3 条 · 定义中的观赏用途与危险属性 · 查看 Lean 形式化](龙岩市烟花爆竹燃放管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义中的观赏用途与危险属性。观赏用途和易燃易爆危险是定义中的必要属性。 -/
def fireworkDefinitionFeatures (forDisplay flammable explosive : Bool) : Bool := forDisplay && flammable && explosive

theorem fireworkDefinitionFeaturesPasses : fireworkDefinitionFeatures true true true = true := by decide

example : fireworkDefinitionFeatures true true true = true := by decide
example : fireworkDefinitionFeatures false true true = false := by decide
```

</details>

> 第四条　烟花爆竹的燃放应当坚持移风易俗、安全环保、文明节俭的原则。

[第 4 条 · 燃放管理原则 · 查看 Lean 形式化](龙岩市烟花爆竹燃放管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃放管理原则。所列原则包括移风易俗、安全环保和文明节俭。 -/
def fireworkPrinciples (changesCustoms safeAndGreen civilAndFrugal : Bool) : Bool := changesCustoms && safeAndGreen && civilAndFrugal

theorem fireworkPrinciplesPasses : fireworkPrinciples true true true = true := by decide

example : fireworkPrinciples true true true = true := by decide
example : fireworkPrinciples true false true = false := by decide
```

</details>

> 第八条　禁止生产、销售或者燃放不符合质量标准的烟花爆竹。
> 禁止从事烟花爆竹批发的经营者向从事烟花爆竹零售的经营者供应按照国家标准规定应当由专业燃放人员燃放的烟花爆竹。
> 禁止从事烟花爆竹零售的经营者销售按照国家标准规定应当由专业燃放人员燃放的烟花爆竹。

[第 8 条 · 质量标准与销售 · 查看 Lean 形式化](龙岩市烟花爆竹燃放管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质量标准与销售。销售不符合质量标准的烟花爆竹属于禁止行为。 -/
def nonstandardSaleProhibited (sale meetsQualityStandard : Bool) : Bool := sale && !meetsQualityStandard

theorem nonstandardSaleProhibitedPasses : nonstandardSaleProhibited true false = true := by decide

example : nonstandardSaleProhibited true false = true := by decide
example : nonstandardSaleProhibited true true = false := by decide
```

</details>

> 第九条　下列地点和区域任何时段禁止燃放烟花爆竹：
> （一）文物保护单位；
> （二）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
> （三）易燃易爆物品生产、储存单位；
> （四）输变电设施安全保护区内；
> （五）医疗机构、幼儿园、学校、敬（养）老院、图书馆、档案馆、博物馆；
> （六）城市主次干道（含人行道）及高架路、立交桥、人行天桥及地下通道；
> （七）风景名胜区和公共绿地、苗圃等重点防火区；
> （八）林地、自然保护区等重点防火区；
> （九）住宅小区的公共走廊、楼梯、电梯、屋顶、阳台、窗口等区域以及建筑物、构筑物室内；
> （十）商场、集贸市场、文化娱乐场所等人员密集场所；
> （十一）法律、法规以及县级以上地方人民政府规定的禁止燃放烟花爆竹的其他地点和区域。

[第 9 条 · 公共文化设施的全天禁止规则 · 查看 Lean 形式化](龙岩市烟花爆竹燃放管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共文化设施的全天禁止规则。图书馆和博物馆均属于任何时段禁止燃放的地点。 -/
def culturalVenueProhibition (library museum : Bool) : Bool := library || museum

theorem culturalVenueProhibitionPasses : culturalVenueProhibition false true = true := by decide

example : culturalVenueProhibition false true = true := by decide
example : culturalVenueProhibition false false = false := by decide
```

</details>

> 第十一条　永定区、上杭县、武平县、连城县、长汀县、漳平市限制或者禁止燃放烟花爆竹的时间、地点和种类，由各县（市、区）人民政府确定并公布。

[第 11 条 · 限禁规定的发布程序 · 查看 Lean 形式化](龙岩市烟花爆竹燃放管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限禁规定的发布程序。列举地区的限禁时间、地点及种类由该地政府确定并公布。 -/
def localRestrictionPublication (listedDistrict decidedByLocalGovernment published : Bool) : Bool := listedDistrict && decidedByLocalGovernment && published

theorem localRestrictionPublicationPasses : localRestrictionPublication true true true = true := by decide

example : localRestrictionPublication true true true = true := by decide
example : localRestrictionPublication true true false = false := by decide
```

</details>

> 第十二条　龙岩中心城区不得设置烟花爆竹批发场所及常设的零售点。
> 龙岩中心城区的烟花爆竹临时销售点，由新罗区应急管理主管部门会同公安、城市管理等部门合理确定。临时销售点允许零售烟花爆竹的时间为农历十二月二十三至正月十五，其他时间不得销售。

[第 12 条 · 临时销售点的确定程序 · 查看 Lean 形式化](龙岩市烟花爆竹燃放管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时销售点的确定程序。中心城区临时销售点由新罗应急管理主管部门会同有关部门确定。 -/
def temporarySiteDesignation (centralUrbanArea xinluoEmergencyManagement relevantDepartments : Bool) : Bool := centralUrbanArea && xinluoEmergencyManagement && relevantDepartments

theorem temporarySiteDesignationPasses : temporarySiteDesignation true true true = true := by decide

example : temporarySiteDesignation true true true = true := by decide
example : temporarySiteDesignation true true false = false := by decide
```

</details>

> 第十五条　居民委员会、村民委员会、业主委员会，可以就烟花爆竹燃放事项依法制定公约，并组织监督实施。

[第 15 条 · 制定公约的主体 · 查看 Lean 形式化](龙岩市烟花爆竹燃放管理条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定公约的主体。居民委员会、村民委员会、业主委员会均可依法制定燃放事项公约。 -/
def fireworkCovenantAuthority (residentsCommittee villagersCommittee ownersCommittee : Bool) : Bool := residentsCommittee || villagersCommittee || ownersCommittee

theorem fireworkCovenantAuthorityPasses : fireworkCovenantAuthority false false true = true := by decide

example : fireworkCovenantAuthority false false true = true := by decide
example : fireworkCovenantAuthority false false false = false := by decide
```

</details>

> 第十六条　在禁止、限制燃放烟花爆竹区域举办婚丧嫁娶事务，鼓励移风易俗，倡导使用电子鞭炮、礼花筒等安全环保的替代品。
> 禁止、限制燃放烟花爆竹区域的居民委员会、村民委员会，应当做好居民、村民在婚丧嫁娶事务中不得违法燃放烟花爆竹的事前提醒、劝导和监督工作。
> 禁止、限制燃放烟花爆竹区域内的宗教活动场所管理组织的管理人员，应当做好信教人员不得违法燃放烟花爆竹的提醒、劝导和监督工作。

[第 16 条 · 婚丧嫁娶的社区提醒程序 · 查看 Lean 形式化](龙岩市烟花爆竹燃放管理条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 婚丧嫁娶的社区提醒程序。限禁区域居民委员会和村民委员会负有事前提醒、劝导、监督职责。 -/
def ceremonyCommunityDuties (restrictedArea committee reminded counseled supervised : Bool) : Bool := !(restrictedArea && committee) || (reminded && counseled && supervised)

theorem ceremonyCommunityDutiesPasses : ceremonyCommunityDuties true true true true true = true := by decide

example : ceremonyCommunityDuties true true true true true = true := by decide
example : ceremonyCommunityDuties true true false true true = false := by decide
```

</details>

> 第十七条　燃放烟花爆竹应当遵守社会公德，燃放后应当及时清理现场残留物。

[第 17 条 · 燃放残留物清理 · 查看 Lean 形式化](龙岩市烟花爆竹燃放管理条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃放残留物清理。燃放后应当及时清理现场残留物。 -/
def cleanupAfterDischarge (discharged timelyCleanup : Bool) : Bool := !discharged || timelyCleanup

theorem cleanupAfterDischargePasses : cleanupAfterDischarge true true = true := by decide

example : cleanupAfterDischarge true true = true := by decide
example : cleanupAfterDischarge true false = false := by decide
```

</details>

> 第十八条　在禁止、限制燃放烟花爆竹区域从事婚庆、殡仪等服务的单位或者个人，不得为顾客提供违法燃放烟花爆竹的服务。

[第 18 条 · 婚庆殡仪服务限制 · 查看 Lean 形式化](龙岩市烟花爆竹燃放管理条例.lean#L147)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 婚庆殡仪服务限制。限禁区域婚庆殡仪等服务者不得向顾客提供违法燃放服务。 -/
def illegalCeremonyServiceProhibited (restrictedArea coveredProvider unlawfulService : Bool) : Bool := restrictedArea && coveredProvider && unlawfulService

theorem illegalCeremonyServiceProhibitedPasses : illegalCeremonyServiceProhibited true true true = true := by decide

example : illegalCeremonyServiceProhibited true true true = true := by decide
example : illegalCeremonyServiceProhibited true true false = false := by decide
```

</details>

> 第十九条　物业服务企业应当督促业主遵守本条例的有关规定，并做好燃放安全提醒和相关防范工作；对于违法燃放烟花爆竹的，应当予以劝阻，劝阻无效的，及时向公安机关举报。

[第 19 条 · 物业劝阻无效后的报告 · 查看 Lean 形式化](龙岩市烟花爆竹燃放管理条例.lean#L159)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业劝阻无效后的报告。物业劝阻违法燃放无效后应及时向公安机关举报。 -/
def propertyMustReport (propertyProvider unlawfulDischarge failedDiscouragement : Bool) : Bool := propertyProvider && unlawfulDischarge && failedDiscouragement

theorem propertyMustReportPasses : propertyMustReport true true true = true := by decide

example : propertyMustReport true true true = true := by decide
example : propertyMustReport true true false = false := by decide
```

</details>

> 第二十条　在禁止、限制燃放烟花爆竹区域承办宴席服务的饭店、酒店、宾馆等经营者，应当告知消费者不得违法燃放烟花爆竹，同时对宴席活动违法燃放烟花爆竹的行为予以劝阻，劝阻无效的，及时向公安机关举报。

[第 20 条 · 宴席经营者劝阻无效后的报告 · 查看 Lean 形式化](龙岩市烟花爆竹燃放管理条例.lean#L171)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宴席经营者劝阻无效后的报告。限禁区域内宴席经营者对违法燃放劝阻无效后应及时向公安机关举报。 -/
def banquetMustReport (restrictedArea banquetOperator unlawfulDischarge failedDiscouragement : Bool) : Bool := restrictedArea && banquetOperator && unlawfulDischarge && failedDiscouragement

theorem banquetMustReportPasses : banquetMustReport true true true true = true := by decide

example : banquetMustReport true true true true = true := by decide
example : banquetMustReport true true true false = false := by decide
```

</details>

> 第二十四条　各级国家机关、人民团体、国有企业、事业单位的公职人员应当带头遵守本条例的有关规定，违反规定的，除接受行政处罚外，根据情节轻重，由有关部门依照职责权限给予批评教育、责令作出检查、诫勉谈话、通报批评等处理。

[第 24 条 · 公职人员违规的行政处罚与部门处理 · 查看 Lean 形式化](龙岩市烟花爆竹燃放管理条例.lean#L183)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公职人员违规的行政处罚与部门处理。所列单位公职人员违规时，除行政处罚外，有关部门按职责权限和情节作出处理。 -/
def officialDepartmentHandling (coveredPublicOfficial violatedRegulation : Bool) : Bool :=
  coveredPublicOfficial && violatedRegulation

theorem officialDepartmentHandlingRequired (violatedRegulation : Bool) :
    officialDepartmentHandling true violatedRegulation = violatedRegulation := by
  cases violatedRegulation <;> decide

example : officialDepartmentHandling true true = true := by decide
example : officialDepartmentHandling false true = false := by decide
```

</details>

> 第三十二条　本条例自2017年3月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](龙岩市烟花爆竹燃放管理条例.lean#L198)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按年月日有序整数判断是否达到原文载明的2017年3月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fireworkCommencementReached (date : Nat) : Bool := 20170301 ≤ date

theorem fireworkCommencementBoundary : fireworkCommencementReached 20170301 = true := by decide

example : fireworkCommencementReached 20170301 = true := by decide
example : fireworkCommencementReached 20170228 = false := by decide
```

</details>

### [龙岩市红色文化遗存保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e)

索引公布日 2017-11-24，施行日 2018-03-01。

> 第三条　本条例所称红色文化遗存，是指新民主主义革命时期，中国共产党团结带领各族人民进行革命活动所遗留的，具有纪念、教育意义或者史料价值的遗址、遗迹和实物。包括：
> （一）重要机构、重要会议旧址；
> （二）著名人物故居、旧居、活动纪念地、纪念设施及其遗物；
> （三）与重要历史事件、革命运动、重要战斗有关的遗址、遗迹和代表性实物；
> （四）反映革命历史、革命精神的重要文献资料和代表性实物；
> （五）其他与红色文化相关的具有代表性的遗址、遗迹和实物。

[第 3 条 · 定义中的时代与价值条件 · 查看 Lean 形式化](龙岩市红色文化遗存保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义中的时代与价值条件。遗存须属所述历史时期，并具有纪念、教育意义或史料价值。 -/
def redHeritageTemporalValue (revolutionaryPeriod commemorative educational historical : Bool) : Bool := revolutionaryPeriod && (commemorative || educational || historical)

theorem redHeritageTemporalValuePasses : redHeritageTemporalValue true false false true = true := by decide

example : redHeritageTemporalValue true false false true = true := by decide
example : redHeritageTemporalValue false true true true = false := by decide
```

</details>

> 第八条　红色文化遗存的所有权和使用权受法律保护。所有权人和使用权人依法参与红色文化遗存保护的相关事务，享有相应的合法权益。

[第 8 条 · 保护事务参与主体 · 查看 Lean 形式化](龙岩市红色文化遗存保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护事务参与主体。所有权人和使用权人可依法参与保护事务。 -/
def heritageParticipation (owner user lawfullyParticipates : Bool) : Bool := (owner || user) && lawfullyParticipates

theorem heritageParticipationPasses : heritageParticipation false true true = true := by decide

example : heritageParticipation false true true = true := by decide
example : heritageParticipation false false true = false := by decide
```

</details>

> 第二十条　国有不可移动红色文化遗存由使用权人进行修缮、保养；非国有不可移动红色文化遗存由所有权人负责修缮、保养。非国有不可移动红色文化遗存所有权人不具备修缮能力的，可以向县级人民政府申请修缮资助，县级人民政府应当给予资助，或者通过产权置换、购买等方式予以保护。

[第 20 条 · 不可移动遗存修缮保养责任 · 查看 Lean 形式化](龙岩市红色文化遗存保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动遗存修缮保养责任。国有遗存由使用权人负责，非国有遗存由所有权人负责。 -/
def heritageMaintenanceResponsibility (stateOwned user owner : Bool) : Bool := (stateOwned && user) || (!stateOwned && owner)

theorem heritageMaintenanceResponsibilityPasses : heritageMaintenanceResponsibility false false true = true := by decide

example : heritageMaintenanceResponsibility false false true = true := by decide
example : heritageMaintenanceResponsibility true false true = false := by decide
```

</details>

### [龙岩市长汀历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077)

索引公布日 2020-09-29，施行日 2020-11-28。

> 第二十五条　保护长汀历史文化名城现有的古城墙格局。建设古城墙风貌保护带，在保护范围内建筑高度不得超过城墙高度，并在体量与功能上和城墙相协调。

[第 25 条 · 古城墙风貌保护范围内的建筑 · 查看 Lean 形式化](龙岩市长汀历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古城墙风貌保护范围内的建筑。建筑高度不得超过城墙高度，体量与功能均应协调。 -/
def compliesWithWallDesign (buildingHeight wallHeight : Nat)
    (scaleCompatible functionCompatible : Bool) : Prop :=
  buildingHeight ≤ wallHeight ∧ scaleCompatible = true ∧ functionCompatible = true

theorem equal_height_permitted_with_compatible_design (height : Nat) :
    compliesWithWallDesign height height true true :=
  ⟨Nat.le_refl height, rfl, rfl⟩

example : compliesWithWallDesign 7 7 true true :=
  equal_height_permitted_with_compatible_design 7
example : ¬ compliesWithWallDesign 8 7 true true := by
  unfold compliesWithWallDesign
  decide
```

</details>

> 第三十二条　历史城区范围内建筑物、构筑物、道路、管线、照明和其他设施，需要修缮、改建、新建的，建设单位或者个人应当根据保护规划，向县人民政府自然资源主管部门提交实施方案，由县人民政府自然资源主管部门会同名城保护管理机构、住房和城乡建设、文化和旅游（文物）、城市管理等主管部门和所在乡（镇）人民政府组织联评联审。

[第 32 条 · 历史城区设施修缮、改建和新建 · 查看 Lean 形式化](龙岩市长汀历史文化名城保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史城区设施修缮、改建和新建。历史城区设施的修缮、改建或新建触发向县自然资源主管部门提交实施方案的义务。 -/
def mustSubmitPlan (historicArea repair alter build : Bool) : Bool :=
  historicArea && (repair || alter || build)

theorem alteration_requires_plan_submission (repair build : Bool) :
    mustSubmitPlan true repair true build = true := by
  cases repair <;> cases build <;> decide

example : mustSubmitPlan true false true false = true := by decide
example : mustSubmitPlan false true true true = false := by decide
```

</details>

### [龙岩市长汀水土流失区生态文明建设促进条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176)

索引公布日 2020-07-28，施行日 2020-10-01。

> 第十八条　开办生产建设项目和从事集中连片的农业开发生产活动，除从事以植树造林为主的林业活动外，应当依法编制水土保持方案报告书、报告表或者填报水土保持登记表，并按照规定程序报请县级以上水行政主管部门批准或者备案。

[第 18 条 · 水土保持方案或登记及报请批准或备案 · 查看 Lean 形式化](龙岩市长汀水土流失区生态文明建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水土保持方案或登记及报请批准或备案。生产建设项目或集中连片农业开发生产活动触发水土保持文书和报送义务，以植树造林为主的林业活动除外。 -/
def requiresConservationFiling (construction contiguousAgriculturalDevelopment
    mainlyAfforestationForestry : Bool) : Bool :=
  (construction || contiguousAgriculturalDevelopment) && !mainlyAfforestationForestry

theorem afforestation_exception_overrides_activity_trigger
    (construction contiguousAgriculturalDevelopment : Bool) :
    requiresConservationFiling construction contiguousAgriculturalDevelopment true = false := by
  cases construction <;> cases contiguousAgriculturalDevelopment <;> decide

example : requiresConservationFiling false true false = true := by decide
example : requiresConservationFiling true true true = false := by decide
```

</details>

### [龙岩市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc)

索引公布日 2026-10-08，施行日 2026-10-08。

> 第二十三条　任何单位和个人不得将饮用水水源保护区内的林地及水域发包、出租或者转让给他人从事本条例禁止的行为。

[第 23 条 · 饮用水水源保护区内林地及水域的发包、出租或转让 · 查看 Lean 形式化](龙岩市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源保护区内林地及水域的发包、出租或转让。单位和个人不得将保护区内林地或水域发包、出租或转让给他人用于从事本条例禁止的行为。 -/
inductive ProtectedResource where
  | woodland | waters | other
inductive Disposition where
  | contracting | leasing | transfer | other
def prohibitedDisposition (resource : ProtectedResource) (action : Disposition)
    (inProtectionZone toAnother prohibitedUse : Bool) : Bool :=
  inProtectionZone && toAnother && prohibitedUse && (match resource, action with
    | .other, _ | _, .other => false
    | _, _ => true)
theorem leaseOfProtectedWaterForProhibitedUse :
    prohibitedDisposition .waters .leasing true true true = true := by decide
example : prohibitedDisposition .woodland .transfer true true true = true := by decide
example : prohibitedDisposition .waters .leasing true true false = false := by decide
```

</details>

> 第二十四条　在地下水饮用水水源保护范围内，禁止利用渗井、渗坑、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放、倾倒含有毒污染物、病原体的污水或者其他水污染物。

[第 24 条 · 范围和禁止行为 · 查看 Lean 形式化](龙岩市饮用水水源保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 范围和禁止行为。在地下水饮用水水源保护范围内，禁止以逃避监管方式排放或倾倒法定水污染物。 -/
def groundwaterDischargeBan24 (groundwaterProtectionArea coveredWaterPollutant dischargeOrDump evadesOversight : Bool) : Bool := groundwaterProtectionArea && coveredWaterPollutant && dischargeOrDump && evadesOversight
theorem groundwaterDischargeBan24Positive : groundwaterDischargeBan24 true true true true = true := rfl
example : groundwaterDischargeBan24 true true true true = true := rfl
example : groundwaterDischargeBan24 false true true true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [龙岩市中小学校幼儿园规划建设条例](原文/龙岩市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 普遍禁止](条文补录701.lean#L14) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 11 条 · 数量上限](条文补录101.lean#L13) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 13 条 · 征求职责核对](条文补录2801.lean#L13) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [16](龙岩市中小学校幼儿园规划建设条例.lean#L67) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 22 条 · 并列两项任务](条文补录1101.lean#L13) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L13) · [24](龙岩市中小学校幼儿园规划建设条例.lean#L11) · [第 25 条 · 分句条件义务](条文补录601.lean#L14) · [第 26 条 · 及时办理](条文补录1201.lean#L26) · [第 27 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 28 条 · 主体许可行为](条文补录901.lean#L12) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L11) · [31](龙岩市中小学校幼儿园规划建设条例.lean#L36) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 33 条 · 法律法规转致](条文补录1001.lean#L13) · [第 34 条 · 释义的正向归入](条文补录21201.lean#L12) · [第 35 条 · 何时开始施行](条文补录001.lean#L14) |
| [龙岩市人民代表大会及其常务委员会立法条例](原文/龙岩市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 清单义务适用](条文补录2001.lean#L13) · [5](龙岩市人民代表大会及其常务委员会立法条例.lean#L43) · [第 6 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 7 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 8 条 · 办理程度核对](条文补录2501.lean#L26) · [第 9 条 · 主体许可行为](条文补录901.lean#L25) · [第 10 条 · 报告报送要求](条文补录2401.lean#L11) · [第 11 条 · 组织实施主体](条文补录2201.lean#L12) · [第 12 条 · 主体许可行为](条文补录901.lean#L38) · [第 13 条 · 主体许可行为](条文补录901.lean#L51) · [第 14 条 · 条件义务](条文补录401.lean#L28) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 18 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L41) · [第 21 条 · 并列行为核对](条文补录2301.lean#L26) · [第 22 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 24 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 25 条 · 派员职责核对](条文补录2801.lean#L26) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 27 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 30 条 · 过半数](条文补录101.lean#L27) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 32 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 33 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 34 条 · 派员职责核对](条文补录2801.lean#L39) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 36 条 · 条件义务](条文补录401.lean#L54) · [第 37 条 · 阶段义务](条文补录501.lean#L15) · [第 38 条 · 报告报送要求](条文补录2401.lean#L24) · [39](龙岩市人民代表大会及其常务委员会立法条例.lean#L13) · [第 40 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 41 条 · 可选决策程序](条文补录3101.lean#L68) · [第 42 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 43 条 · 可选决策程序](条文补录3101.lean#L82) · [第 44 条 · 过半数](条文补录101.lean#L41) · [第 45 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 46 条 · 日数余量](条文补录001.lean#L27) · [47](龙岩市人民代表大会及其常务委员会立法条例.lean#L68) · [第 48 条 · 及时办理](条文补录1201.lean#L39) · [第 49 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 50 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 51 条 · 日数余量](条文补录001.lean#L40) · [第 52 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 53 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 54 条 · 义务](行为规范001.lean#L27) · [第 55 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 56 条 · 日数余量](条文补录001.lean#L55) · [第 57 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 58 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 59 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L11) · [第 60 条 · 及时办理](条文补录1201.lean#L52) · [第 61 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 62 条 · 条件义务](条文补录401.lean#L67) · [第 63 条 · 事后履责分支核对](条文补录3701.lean#L54) · [第 64 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 65 条 · 公示公开要求](条文补录2401.lean#L37) · [第 66 条 · 分句条件义务](条文补录601.lean#L40) · [第 67 条 · 条件义务](条文补录401.lean#L80) · [第 68 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 69 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 70 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 71 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 72 条 · 何时开始施行](条文补录14201.lean#L14) |
| [龙岩市城市绿化条例](原文/龙岩市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [8](龙岩市城市绿化条例.lean#L11) · [第 9 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 10 条 · 组织活动](条文补录1701.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L73) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 13 条 · 阶段义务](条文补录501.lean#L28) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 15 条 · 组织活动](条文补录1701.lean#L25) · [第 16 条 · 比例下限](条文补录101.lean#L54) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 20 条 · 分句条件义务](条文补录601.lean#L66) · [第 21 条 · 条件义务](条文补录401.lean#L106) · [第 22 条 · 可选办理方式](条文补录3101.lean#L96) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 24 条 · 并列义务](条文补录401.lean#L119) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 26 条 · 条件义务](条文补录401.lean#L132) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 29 条 · 禁止](行为规范001.lean#L77) · [第 30 条 · 条件义务](条文补录401.lean#L145) · [第 31 条 · 直接负责事项](条文补录801.lean#L56) · [第 32 条 · 并列义务](条文补录401.lean#L158) · [第 33 条 · 禁止行为](条文补录001.lean#L117) · [第 34 条 · 禁止行为](条文补录001.lean#L136) · [第 35 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 36 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 37 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L12) · [第 38 条 · 罚款区间](条文补录001.lean#L161) · [第 39 条 · 罚款区间](数值规则.lean#L24) · [第 40 条 · 罚款区间](条文补录001.lean#L174) · [第 41 条 · 罚款区间](条文补录001.lean#L187) · [第 42 条 · 罚款上限](条文补录101.lean#L74) · [第 43 条 · 罚款区间](条文补录001.lean#L201) · [第 44 条 · 罚款区间](条文补录001.lean#L215) · [第 45 条 · 同版引条前件](条文补录10201.lean#L12) · [第 46 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 47 条 · 法律法规转致](条文补录1001.lean#L65) · [第 48 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 49 条 · 何时开始施行](条文补录001.lean#L230) |
| [龙岩市实施林长制条例](原文/龙岩市实施林长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L108) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [6](龙岩市实施林长制条例.lean#L41) · [第 7 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 10 条 · 原列首项的适用要件与按项核对明列职责](条文补录21901.lean#L12) · [第 11 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L63) · [第 12 条 · 清单职责适用](条文补录2001.lean#L41) · [第 13 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 14 条 · 分期最低次数核对](条文补录5701.lean#L25) · [第 15 条 · 并列行为核对](条文补录2301.lean#L54) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 18 条 · 并列三项任务](条文补录1101.lean#L39) · [第 19 条 · 社会公开](条文补录1201.lean#L104) · [第 20 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 21 条 · 明示途径核对](条文补录2701.lean#L64) · [第 22 条 · 办理管理主体](条文补录2201.lean#L25) · [23](龙岩市实施林长制条例.lean#L11) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 25 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L10) · [第 26 条 · 何时开始施行](条文补录001.lean#L314) |
| [龙岩市实施河长制条例](原文/龙岩市实施河长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L126) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 5 条 · 并列两项任务](条文补录1101.lean#L52) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [7](龙岩市实施河长制条例.lean#L11) · [8](龙岩市实施河长制条例.lean#L35) · [第 9 条 · 分项义务](条文补录301.lean#L142) · [第 10 条 · 分项义务](条文补录301.lean#L162) · [第 11 条 · 分项义务](条文补录301.lean#L182) · [第 12 条 · 分项义务](条文补录301.lean#L201) · [第 13 条 · 分项义务](条文补录301.lean#L221) · [第 14 条 · 分项义务](条文补录301.lean#L243) · [第 15 条 · 周期办理](条文补录1201.lean#L117) · [第 16 条 · 条件义务](条文补录401.lean#L184) · [第 17 条 · 组织职责核对](条文补录2801.lean#L117) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 21 条 · 并列义务](条文补录401.lean#L197) · [第 22 条 · 义务](行为规范001.lean#L99) · [第 23 条 · 并列三项任务](条文补录1101.lean#L65) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 25 条 · 周期办理](条文补录1201.lean#L130) · [第 26 条 · 制定文件](条文补录1601.lean#L77) · [第 27 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 29 条 · 任一情形](条文补录001.lean#L327) · [第 30 条 · 任一情形](条文补录001.lean#L344) · [第 31 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 32 条 · 何时开始施行](条文补录14201.lean#L31) |
| [龙岩市客家文化保护条例](原文/龙岩市客家文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 6 条 · 义务](行为规范001.lean#L106) · [第 7 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 义务](行为规范001.lean#L110) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L77) · [第 11 条 · 条件禁止](条文补录401.lean#L210) · [第 12 条 · 层级履行核对](条文补录4701.lean#L13) · [第 13 条 · 会同办理](条文补录1201.lean#L143) · [第 14 条 · 数量下限](条文补录101.lean#L88) · [第 15 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 16 条 · 及时办理](条文补录1201.lean#L156) · [第 17 条 · 按项核对明列职责](条文补录9301.lean#L114) · [第 18 条 · 鼓励事项](条文补录1501.lean#L26) · [第 19 条 · 支持事项](条文补录1501.lean#L40) · [第 20 条 · 可选行为及其限定核对](条文补录7601.lean#L108) · [第 21 条 · 鼓励事项](条文补录1501.lean#L54) · [22](龙岩市客家文化保护条例.lean#L11) · [第 23 条 · 鼓励事项](条文补录1501.lean#L68) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 25 条 · 鼓励事项](条文补录1501.lean#L82) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 27 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 28 条 · 鼓励事项](条文补录1501.lean#L96) · [第 29 条 · 并列两项任务](条文补录1101.lean#L78) · [第 30 条 · 主体许可行为](条文补录901.lean#L64) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 32 条 · 义务](行为规范001.lean#L114) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 34 条 · 支持事项](条文补录1501.lean#L110) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 36 条 · 条件许可行为](条文补录901.lean#L77) · [第 37 条 · 罚款区间](条文补录001.lean#L361) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 39 条 · 罚款区间](数值规则.lean#L50) · [第 40 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 41 条 · 法律法规转致](条文补录1001.lean#L91) · [第 42 条 · 何时开始施行](条文补录001.lean#L374) |
| [龙岩市扬尘污染防治条例](原文/龙岩市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L290) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 并列行为核对](条文补录2301.lean#L68) · [第 8 条 · 明确事项核对](条文补录3001.lean#L12) · [第 9 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 11 条 · 清单义务适用](条文补录2001.lean#L55) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 13 条 · 清单义务适用](条文补录2001.lean#L69) · [第 14 条 · 清单义务适用](条文补录2001.lean#L83) · [第 15 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 清单义务适用](条文补录2001.lean#L97) · [第 17 条 · 清单义务适用](条文补录2001.lean#L111) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 20 条 · 并列行为核对](条文补录2301.lean#L82) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 22 条 · 义务限定核对·行为方式](条文补录10001.lean#L12) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 25 条 · 并列行为核对](条文补录2301.lean#L96) · [26](龙岩市扬尘污染防治条例.lean#L11) · [第 27 条 · 同一记录可选事项核对](条文补录6701.lean#L59) · [第 28 条 · 办理程度核对](条文补录2501.lean#L65) · [第 29 条 · 义务](行为规范001.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L16) · [第 31 条 · 义务](行为规范001.lean#L20) · [第 32 条 · 组织活动](条文补录1701.lean#L51) · [第 33 条 · 并列三项任务](条文补录1101.lean#L91) · [第 34 条 · 法律法规转致](条文补录1001.lean#L130) · [第 35 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 37 条 · 何时开始施行](条文补录14401.lean#L28) |
| [龙岩市文明行为促进条例](原文/龙岩市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L306) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 分项义务](条文补录301.lean#L322) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 7 条 · 办理程度核对](条文补录2501.lean#L78) · [第 8 条 · 义务](行为规范001.lean#L136) · [第 9 条 · 办理程度核对](条文补录2501.lean#L91) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 12 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 14 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L108) · [19](龙岩市文明行为促进条例.lean#L11) · [20](龙岩市文明行为促进条例.lean#L54) · [第 21 条 · 层级履行核对](条文补录4701.lean#L28) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 24 条 · 义务](行为规范001.lean#L140) · [第 25 条 · 义务](行为规范001.lean#L144) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 27 条 · 制定文件](条文补录1601.lean#L90) · [第 28 条 · 鼓励事项](条文补录1501.lean#L138) · [第 29 条 · 义务](行为规范001.lean#L148) · [第 30 条 · 会同办理](条文补录1201.lean#L182) · [31](龙岩市文明行为促进条例.lean#L27) · [第 32 条 · 周期办理](条文补录1201.lean#L195) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 34 条 · 可选行为记录](条文补录9901.lean#L12) · [第 35 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 36 条 · 健全或完善事项](条文补录1601.lean#L103) · [第 37 条 · 依法许可事项核对](条文补录5501.lean#L12) · [第 38 条 · 可选办理方式](条文补录3101.lean#L138) · [第 39 条 · 条件权利行使](条文补录901.lean#L90) · [第 40 条 · 任一情形](条文补录001.lean#L533) · [第 41 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 42 条 · 任一情形](条文补录001.lean#L550) · [第 43 条 · 罚款区间](数值规则.lean#L78) · [第 44 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 45 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 46 条 · 罚款区间](条文补录001.lean#L568) · [47](龙岩市文明行为促进条例.lean#L71) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 49 条 · 法律法规转致](条文补录1001.lean#L143) · [第 50 条 · 何时开始施行](条文补录14201.lean#L45) |
| [龙岩市暴雨灾害预警与响应条例](原文/龙岩市暴雨灾害预警与响应条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e) | 47 | [1](龙岩市暴雨灾害预警与响应条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L344) · [3](龙岩市暴雨灾害预警与响应条例.lean#L23) · [第 4 条 · 层级职责核对](条文补录4701.lean#L43) · [第 5 条 · 并列义务](条文补录401.lean#L249) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L155) · [第 8 条 · 并列两项任务](条文补录1101.lean#L104) · [第 9 条 · 义务](行为规范001.lean#L159) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 层级履行核对](条文补录4701.lean#L58) · [12](龙岩市暴雨灾害预警与响应条例.lean#L35) · [13](龙岩市暴雨灾害预警与响应条例.lean#L47) · [第 14 条 · 义务](行为规范001.lean#L163) · [第 15 条 · 普遍禁止](条文补录701.lean#L144) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [17](龙岩市暴雨灾害预警与响应条例.lean#L63) · [18](龙岩市暴雨灾害预警与响应条例.lean#L75) · [第 19 条 · 及时办理](条文补录1201.lean#L208) · [20](龙岩市暴雨灾害预警与响应条例.lean#L96) · [第 21 条 · 组织职责核对](条文补录2801.lean#L143) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 23 条 · 义务](行为规范001.lean#L167) · [24](龙岩市暴雨灾害预警与响应条例.lean#L109) · [第 25 条 · 及时办理](条文补录1201.lean#L221) · [26](龙岩市暴雨灾害预警与响应条例.lean#L121) · [第 27 条 · 阶段义务](条文补录501.lean#L54) · [28](龙岩市暴雨灾害预警与响应条例.lean#L134) · [第 29 条 · 并列两项任务](条文补录1101.lean#L117) · [第 30 条 · 主体许可行为](条文补录901.lean#L103) · [第 31 条 · 义务](行为规范001.lean#L171) · [第 32 条 · 鼓励事项](条文补录1501.lean#L152) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 34 条 · 并列两项任务](条文补录1101.lean#L130) · [第 35 条 · 普遍禁止](条文补录701.lean#L157) · [第 36 条 · 层级履行核对](条文补录4701.lean#L73) · [第 37 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 39 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [40](龙岩市暴雨灾害预警与响应条例.lean#L146) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 42 条 · 法律法规转致](条文补录1001.lean#L156) · [第 43 条 · 罚款区间](条文补录001.lean#L582) · [第 44 条 · 罚款上限](条文补录101.lean#L127) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L182) · [47](施行日期.lean#L1) |
| [龙岩市汀江保护条例](原文/龙岩市汀江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7e91850b06) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 4 条 · 义务](行为规范001.lean#L178) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 7 条 · 会同办理](条文补录1201.lean#L247) · [第 8 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L182) · [第 10 条 · 义务](行为规范001.lean#L186) · [第 11 条 · 义务](行为规范001.lean#L190) · [第 12 条 · 义务](行为规范001.lean#L194) · [第 13 条 · 组织活动](条文补录1701.lean#L64) · [第 14 条 · 会同办理](条文补录1201.lean#L260) · [第 15 条 · 加强工作](条文补录1701.lean#L77) · [第 16 条 · 并列三项任务](条文补录1101.lean#L143) · [第 17 条 · 加强工作](条文补录1701.lean#L90) · [第 18 条 · 适用语境与禁止行为](条文补录13801.lean#L45) · [第 19 条 · 条件义务](条文补录401.lean#L262) · [第 20 条 · 分项禁止](条文补录301.lean#L360) · [第 21 条 · 组织活动](条文补录1701.lean#L103) · [第 22 条 · 条件义务](条文补录401.lean#L275) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 24 条 · 义务](行为规范001.lean#L198) · [第 25 条 · 义务](行为规范001.lean#L202) · [第 26 条 · 义务](行为规范001.lean#L206) · [第 27 条 · 并列行为核对](条文补录2301.lean#L110) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 29 条 · 条件义务](条文补录401.lean#L288) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 31 条 · 并列行为核对](条文补录2301.lean#L124) · [第 32 条 · 组织开展活动](条文补录1701.lean#L116) · [第 33 条 · 禁止行为](条文补录001.lean#L597) · [第 34 条 · 义务](行为规范001.lean#L210) · [第 35 条 · 加强工作](条文补录1701.lean#L129) · [第 36 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 37 条 · 义务](行为规范001.lean#L214) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L116) · [39](龙岩市汀江保护条例.lean#L11) · [第 40 条 · 义务](行为规范001.lean#L218) · [第 41 条 · 义务](行为规范001.lean#L222) · [第 42 条 · 并列两项任务](条文补录1101.lean#L156) · [第 43 条 · 义务](行为规范001.lean#L226) · [第 44 条 · 义务](行为规范001.lean#L230) · [第 45 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 46 条 · 周期办理](条文补录1201.lean#L273) · [第 47 条 · 法律法规转致](条文补录1001.lean#L195) · [第 48 条 · 任一情形](条文补录001.lean#L616) · [第 49 条 · 罚款区间](数值规则.lean#L92) · [第 50 条 · 罚款区间](条文补录001.lean#L631) · [第 51 条 · 任一情形](条文补录001.lean#L645) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 53 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 54 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 55 条 · 何时开始施行](条文补录14201.lean#L59) |
| [龙岩市海绵城市条例](原文/龙岩市海绵城市条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [2](龙岩市海绵城市条例.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 6 条 · 职责分工事项](条文补录801.lean#L146) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 8 条 · 义务](行为规范001.lean#L237) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 10 条 · 义务](行为规范001.lean#L241) · [第 11 条 · 义务](行为规范001.lean#L245) · [第 12 条 · 明确事项核对](条文补录3001.lean#L25) · [第 13 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 15 条 · 办理程度核对](条文补录2501.lean#L117) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 17 条 · 义务](行为规范001.lean#L249) · [第 18 条 · 当时履责分支核对](条文补录3701.lean#L96) · [第 19 条 · 条件义务](条文补录401.lean#L301) · [第 20 条 · 义务](行为规范001.lean#L253) · [第 21 条 · 阶段义务](条文补录501.lean#L80) · [22](龙岩市海绵城市条例.lean#L23) · [23](龙岩市海绵城市条例.lean#L40) · [24](龙岩市海绵城市条例.lean#L53) · [第 25 条 · 并列三项任务](条文补录1101.lean#L169) · [第 26 条 · 义务](行为规范001.lean#L257) · [第 27 条 · 义务](行为规范001.lean#L261) · [第 28 条 · 义务](行为规范001.lean#L265) · [第 29 条 · 义务](行为规范001.lean#L269) · [第 30 条 · 义务](行为规范001.lean#L273) · [第 31 条 · 法律法规转致](条文补录1001.lean#L221) · [第 32 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 34 条 · 何时开始施行](条文补录001.lean#L662) |
| [龙岩市烟花爆竹燃放管理条例](原文/龙岩市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7fc5150b0d) | 32 | [1](龙岩市烟花爆竹燃放管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L382) · [3](龙岩市烟花爆竹燃放管理条例.lean#L23) · [4](龙岩市烟花爆竹燃放管理条例.lean#L35) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 7 条 · 义务](行为规范001.lean#L280) · [8](龙岩市烟花爆竹燃放管理条例.lean#L47) · [9](龙岩市烟花爆竹燃放管理条例.lean#L61) · [第 10 条 · 条件义务](条文补录401.lean#L314) · [11](龙岩市烟花爆竹燃放管理条例.lean#L84) · [12](龙岩市烟花爆竹燃放管理条例.lean#L96) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L286) · [第 14 条 · 分项义务](条文补录301.lean#L398) · [15](龙岩市烟花爆竹燃放管理条例.lean#L109) · [16](龙岩市烟花爆竹燃放管理条例.lean#L121) · [17](龙岩市烟花爆竹燃放管理条例.lean#L135) · [18](龙岩市烟花爆竹燃放管理条例.lean#L147) · [19](龙岩市烟花爆竹燃放管理条例.lean#L159) · [20](龙岩市烟花爆竹燃放管理条例.lean#L171) · [第 21 条 · 及时办理](条文补录1201.lean#L299) · [第 22 条 · 法律法规转致](条文补录1001.lean#L247) · [第 23 条 · 条件义务](条文补录401.lean#L327) · [24](龙岩市烟花爆竹燃放管理条例.lean#L183) · [第 25 条 · 罚款区间](条文补录001.lean#L675) · [第 26 条 · 罚款区间](条文补录001.lean#L689) · [第 27 条 · 罚款区间](数值规则.lean#L106) · [第 28 条 · 罚款区间](条文补录001.lean#L703) · [第 29 条 · 罚款区间](条文补录001.lean#L716) · [第 30 条 · 罚款区间](条文补录001.lean#L729) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L260) · [32](龙岩市烟花爆竹燃放管理条例.lean#L198) |
| [龙岩市红色文化遗存保护条例](原文/龙岩市红色文化遗存保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e) | 41 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L26) · [3](龙岩市红色文化遗存保护条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 义务](行为规范001.lean#L298) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L155) · [8](龙岩市红色文化遗存保护条例.lean#L28) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 10 条 · 加强工作](条文补录1701.lean#L142) · [第 11 条 · 并列四项任务](条文补录1101.lean#L182) · [第 12 条 · 报告报送要求](条文补录2401.lean#L50) · [第 13 条 · 义务](行为规范001.lean#L302) · [第 14 条 · 组织实施主体](条文补录2201.lean#L51) · [第 15 条 · 日数余量](条文补录001.lean#L809) · [第 16 条 · 义务](行为规范001.lean#L306) · [第 17 条 · 义务](行为规范001.lean#L310) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L183) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L52) · [20](龙岩市红色文化遗存保护条例.lean#L40) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 23 条 · 条件下的义务与禁止](条文补录601.lean#L209) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 25 条 · 层级职责核对](条文补录4701.lean#L88) · [第 26 条 · 及时办理](条文补录1201.lean#L312) · [第 27 条 · 并列两项任务](条文补录1101.lean#L195) · [第 28 条 · 鼓励事项](条文补录1501.lean#L222) · [第 29 条 · 鼓励事项](条文补录1501.lean#L236) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 31 条 · 鼓励事项](条文补录1501.lean#L250) · [第 32 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 34 条 · 层级履行核对](条文补录4701.lean#L103) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 36 条 · 任一情形](条文补录001.lean#L823) · [第 37 条 · 罚款区间](数值规则.lean#L133) · [第 38 条 · 罚款区间](条文补录001.lean#L845) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 40 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 41 条 · 何时开始施行](条文补录001.lean#L858) |
| [龙岩市长汀历史文化名城保护条例](原文/龙岩市长汀历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 分项义务](条文补录301.lean#L522) · [第 7 条 · 指定主体实际经办的核对](条文补录14202.lean#L10) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 11 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 13 条 · 义务](行为规范001.lean#L317) · [第 14 条 · 事前履责分支核对](条文补录3701.lean#L110) · [第 15 条 · 期限余量](数值规则.lean#L146) · [第 16 条 · 分句条件义务](条文补录601.lean#L222) · [第 17 条 · 义务](行为规范001.lean#L321) · [第 18 条 · 支持职责核对](条文补录2801.lean#L195) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L140) · [第 20 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L104) · [25](龙岩市长汀历史文化名城保护条例.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L325) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 28 条 · 完整前件与适用依据分支](条文补录14801.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L329) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [32](龙岩市长汀历史文化名城保护条例.lean#L30) · [第 33 条 · 义务](行为规范001.lean#L333) · [第 34 条 · 义务](行为规范001.lean#L337) · [第 35 条 · 义务](行为规范001.lean#L341) · [第 36 条 · 规划方案核对](条文补录1401.lean#L143) · [第 37 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 38 条 · 并列行为核对](条文补录2301.lean#L138) · [第 39 条 · 义务](行为规范001.lean#L345) · [第 40 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 41 条 · 义务](行为规范001.lean#L349) · [第 42 条 · 法律法规转致](条文补录1001.lean#L325) · [第 43 条 · 罚款区间](条文补录001.lean#L871) · [第 44 条 · 罚款区间](条文补录001.lean#L888) · [第 45 条 · 罚款区间](条文补录001.lean#L901) · [第 46 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 47 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 48 条 · 何时开始施行](条文补录001.lean#L914) |
| [龙岩市长汀水土流失区生态文明建设促进条例](原文/龙岩市长汀水土流失区生态文明建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 并列行为核对](条文补录2301.lean#L152) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 8 条 · 义务](行为规范001.lean#L356) · [第 9 条 · 分句条件义务](条文补录601.lean#L235) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 12 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 13 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L114) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 15 条 · 条件义务](条文补录401.lean#L340) · [第 16 条 · 条件义务](条文补录401.lean#L353) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [18](龙岩市长汀水土流失区生态文明建设促进条例.lean#L11) · [第 19 条 · 条件义务](条文补录401.lean#L366) · [第 20 条 · 阶段义务](条文补录501.lean#L93) · [第 21 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 22 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 23 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 24 条 · 并列四项任务](条文补录1101.lean#L208) · [第 25 条 · 义务](行为规范001.lean#L360) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 27 条 · 义务](行为规范001.lean#L364) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 30 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 31 条 · 办理程度核对](条文补录2501.lean#L143) · [第 32 条 · 义务](行为规范001.lean#L368) · [第 33 条 · 并列两项任务](条文补录1101.lean#L221) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 35 条 · 加强工作](条文补录1701.lean#L155) · [第 36 条 · 加强工作](条文补录1701.lean#L168) · [第 37 条 · 办理依据核对](条文补录3801.lean#L54) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L103) · [第 40 条 · 并列行为核对](条文补录2301.lean#L166) · [第 41 条 · 倍数罚款](条文补录101.lean#L170) · [第 42 条 · 罚款区间](数值规则.lean#L159) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 44 条 · 法律法规转致](条文补录1001.lean#L338) · [第 45 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 46 条 · 何时开始施行](条文补录001.lean#L927) |
| [龙岩市饮用水水源保护条例](原文/龙岩市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L546) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 原则适用核对](条文补录3801.lean#L68) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 村居委员会职责](条文补录701.lean#L209) · [第 8 条 · 并列三项任务](条文补录1101.lean#L234) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 10 条 · 层级履行核对](条文补录4701.lean#L118) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 12 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 13 条 · 制定编制主体](条文补录2201.lean#L64) · [第 14 条 · 义务](行为规范001.lean#L375) · [第 15 条 · 禁止行为](条文补录001.lean#L940) · [第 16 条 · 分项禁止](条文补录301.lean#L562) · [第 17 条 · 分项禁止](条文补录301.lean#L591) · [第 18 条 · 条件义务](条文补录401.lean#L379) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 20 条 · 事前履责分支核对](条文补录3701.lean#L152) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 22 条 · 义务](行为规范001.lean#L379) · [23](龙岩市饮用水水源保护条例.lean#L11) · [24](龙岩市饮用水水源保护条例.lean#L40) · [第 25 条 · 明示途径核对](条文补录2701.lean#L103) · [第 26 条 · 周期办理](条文补录1201.lean#L325) · [第 27 条 · 加强工作](条文补录1701.lean#L181) · [第 28 条 · 组织职责核对](条文补录2801.lean#L221) · [第 29 条 · 分句条件义务](条文补录601.lean#L248) · [第 30 条 · 组织活动](条文补录1701.lean#L194) · [第 31 条 · 并列两项任务](条文补录1101.lean#L247) · [第 32 条 · 加强工作](条文补录1701.lean#L207) · [第 33 条 · 会同办理](条文补录1201.lean#L338) · [第 34 条 · 法律法规转致](条文补录1001.lean#L351) · [第 35 条 · 分句条件义务](条文补录601.lean#L261) · [第 36 条 · 罚款区间](数值规则.lean#L172) · [第 37 条 · 罚款区间](条文补录001.lean#L963) · [第 38 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 39 条 · 何时开始施行](条文补录14201.lean#L73) |
| [龙岩市农村人居环境治理条例](原文/龙岩市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L34) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L38) · [第 8 条 · 各级职责](条文补录701.lean#L27) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 11 条 · 义务](行为规范001.lean#L42) · [第 12 条 · 会同办理](条文补录1201.lean#L78) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 14 条 · 义务](行为规范001.lean#L46) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 16 条 · 标准规范核对](条文补录1401.lean#L26) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 20 条 · 并列义务](条文补录401.lean#L93) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 22 条 · 义务](行为规范001.lean#L50) · [第 23 条 · 义务](行为规范001.lean#L54) · [第 24 条 · 并列行为核对](条文补录2301.lean#L40) · [第 25 条 · 引导职责核对](条文补录2801.lean#L52) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 27 条 · 禁止行为](条文补录001.lean#L69) · [第 28 条 · 义务](行为规范001.lean#L58) · [第 29 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 30 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 31 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 33 条 · 分项义务](条文补录301.lean#L46) · [第 34 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L29) · [第 35 条 · 义务](行为规范001.lean#L62) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 37 条 · 鼓励事项](条文补录1501.lean#L12) · [第 38 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 39 条 · 禁止行为](条文补录001.lean#L85) · [第 40 条 · 义务](行为规范001.lean#L66) · [第 41 条 · 规定要求核对](条文补录1401.lean#L39) · [第 42 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 44 条 · 分项禁止](条文补录301.lean#L66) · [第 45 条 · 推进职责核对](条文补录2801.lean#L78) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 47 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 48 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 49 条 · 并列两项任务](条文补录1101.lean#L26) · [第 50 条 · 指导职责核对](条文补录2801.lean#L91) · [第 51 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 52 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 53 条 · 法律法规转致](条文补录1001.lean#L26) · [第 54 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [第 55 条 · 罚款区间](条文补录001.lean#L104) · [第 56 条 · 罚款区间](数值规则.lean#L11) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 59 条 · 何时开始施行](条文补录14401.lean#L14) |
| [龙岩市奇和洞遗址保护条例](原文/龙岩市奇和洞遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 分项义务](条文补录301.lean#L86) · [第 7 条 · 规划方案核对](条文补录1401.lean#L52) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 9 条 · 禁止行为](条文补录001.lean#L243) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 12 条 · 立即办理](条文补录1201.lean#L91) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 14 条 · 义务](行为规范001.lean#L84) · [第 15 条 · 义务](行为规范001.lean#L88) · [第 16 条 · 义务](行为规范001.lean#L92) · [第 17 条 · 规划方案核对](条文补录1401.lean#L65) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 19 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L171) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 22 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 24 条 · 罚款区间](条文补录001.lean#L266) · [第 25 条 · 罚款区间](数值规则.lean#L37) · [第 26 条 · 任一情形](条文补录001.lean#L282) · [第 27 条 · 法律法规转致](条文补录1001.lean#L78) · [第 28 条 · 何时开始施行](条文补录001.lean#L301) |
| [龙岩市户外广告和招牌管理条例](原文/龙岩市户外广告和招牌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 决定审批主体](条文补录2201.lean#L38) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 5 条 · 义务](行为规范001.lean#L121) · [第 6 条 · 数量下限](条文补录101.lean#L102) · [第 7 条 · 分句条件义务](条文补录601.lean#L92) · [第 8 条 · 标准规范核对](条文补录1401.lean#L91) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 10 条 · 任一情形](条文补录001.lean#L387) · [第 11 条 · 分项义务](条文补录301.lean#L266) · [第 12 条 · 条件义务](条文补录401.lean#L223) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 14 条 · 分句条件义务](条文补录601.lean#L105) · [第 15 条 · 条件义务](条文补录401.lean#L236) · [第 16 条 · 期限余量](数值规则.lean#L63) · [第 17 条 · 日数余量](条文补录001.lean#L412) · [第 18 条 · 数量上限](条文补录101.lean#L115) · [第 19 条 · 可选决策程序](条文补录3101.lean#L124) · [第 20 条 · 工作日数余量](条文补录001.lean#L426) · [第 21 条 · 工作日数余量](条文补录001.lean#L441) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 23 条 · 立即办理](条文补录1201.lean#L169) · [第 24 条 · 分句条件义务](条文补录601.lean#L118) · [第 25 条 · 义务](行为规范001.lean#L125) · [第 26 条 · 义务](行为规范001.lean#L129) · [第 27 条 · 法律法规转致](条文补录1001.lean#L104) · [第 28 条 · 罚款区间](条文补录001.lean#L455) · [第 29 条 · 限期指令核对](条文补录2601.lean#L12) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 31 条 · 罚款区间](条文补录001.lean#L468) · [第 32 条 · 罚款区间](条文补录001.lean#L481) · [第 33 条 · 罚款区间](条文补录001.lean#L494) · [第 34 条 · 罚款区间](条文补录001.lean#L507) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 37 条 · 何时开始施行](条文补录001.lean#L520) |
| [龙岩市电动自行车管理条例](原文/龙岩市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b8526dfe3859) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L418) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 7 条 · 义务](行为规范001.lean#L287) · [第 8 条 · 标准规范核对](条文补录1401.lean#L117) · [第 9 条 · 分项义务](条文补录301.lean#L435) · [第 10 条 · 逐项禁令核对](条文补录4301.lean#L124) · [第 11 条 · 义务与禁止](条文补录601.lean#L170) · [第 12 条 · 鼓励事项](条文补录1501.lean#L180) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 14 条 · 义务](行为规范001.lean#L291) · [第 15 条 · 期限余量](数值规则.lean#L119) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 17 条 · 年满周岁](条文补录101.lean#L138) · [第 18 条 · 分项义务](条文补录301.lean#L455) · [第 19 条 · 分项禁止](条文补录301.lean#L478) · [第 20 条 · 鼓励事项](条文补录1501.lean#L194) · [第 21 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 23 条 · 分项禁止](条文补录301.lean#L501) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 25 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 26 条 · 制度运行与推行核对](条文补录14802.lean#L11) · [第 27 条 · 未满周岁](条文补录101.lean#L151) · [第 28 条 · 鼓励事项](条文补录1501.lean#L208) · [第 29 条 · 法律法规转致](条文补录1001.lean#L273) · [第 30 条 · 罚款区间](条文补录001.lean#L742) · [第 31 条 · 罚款区间](条文补录001.lean#L755) · [第 32 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 33 条 · 罚款区间](条文补录001.lean#L769) · [第 34 条 · 罚款区间](条文补录001.lean#L782) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 36 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 37 条 · 何时开始施行](条文补录001.lean#L796) |
| [龙岩市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定](原文/龙岩市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401840e102f4544e2) | 待核 | [原文第 29 行](原文/龙岩市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md?plain=1#L29) · [节选 · 闽江流域协同保护的四项措施](条文节选.lean#L8) |
| [龙岩市公筷公勺使用规定](原文/龙岩市公筷公勺使用规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b425db31203b9) | 待核 | [原文第 21 行](原文/龙岩市公筷公勺使用规定.md?plain=1#L21) · [节选 · 行为要求](条文节选.lean#L32) |
