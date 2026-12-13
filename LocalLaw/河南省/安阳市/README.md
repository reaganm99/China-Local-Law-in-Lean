# 安阳市地方性法规

[返回河南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 18 件**　共归档 18 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 695 / 695 个可计条号，其中 677 条涉及具体规则，另有 18 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [安阳市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3)

索引公布日 2021-12-27，施行日 2022-03-01。

> 第九条　中小学校、幼儿园布局专项规划报送审批前，市、县（市）教育行政部门应当依法予以公告，并采取论证会、听证会等方式征求相关单位、专家和公众的意见。公告时间不得少于三十日。
> 市、县（市）人民政府应当在中小学校、幼儿园布局专项规划批准后三十日内向社会公布，公布内容包括规划批准文件、规划文本的主要内容和图纸等。

[第 9 条 · 专项规划公告与公布时限 · 查看 Lean 形式化](安阳市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划公告与公布时限。报批前的公告不少于三十日，批准后应在三十日内向社会公布。 -/
def publicationDeadlines (noticeDays afterApprovalDays : Nat) : Prop :=
  30 ≤ noticeDays ∧ afterApprovalDays ≤ 30

theorem publication_deadline_boundary : publicationDeadlines 30 30 := by
  unfold publicationDeadlines
  decide

example : publicationDeadlines 40 10 := by
  unfold publicationDeadlines
  decide

example : ¬ publicationDeadlines 29 10 := by
  unfold publicationDeadlines
  decide

example : ¬ publicationDeadlines 40 31 := by
  unfold publicationDeadlines
  decide
```

</details>

> 第十五条　因中小学校幼儿园布局专项规划变更确需占用中小学校、幼儿园校舍和场地的，应当经教育行政部门同意，报本级人民政府批准，并按照先建设后拆迁原则，在不降低规划标准的前提下，就近补偿建设或者重新建设。

[第 15 条 · 规划变更占用后的重建条件 · 查看 Lean 形式化](安阳市中小学校幼儿园规划建设条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划变更占用后的重建条件。规划变更确需占用校舍和场地时，应经教育行政部门同意和本级政府批准，先建后拆，就近建设且不得降低规划标准。 -/
def occupationConditions (educationConsent governmentApproval buildBeforeDemolition
    nearbyReplacement standardsMaintained : Bool) : Bool :=
  educationConsent && governmentApproval && buildBeforeDemolition &&
    nearbyReplacement && standardsMaintained

theorem occupation_requires_government_approval (consent ordering nearby standards : Bool) :
    occupationConditions consent false ordering nearby standards = false := by
  simp [occupationConditions]

example : occupationConditions true true true true true = true := by decide
example : occupationConditions true true false true true = false := by decide
```

</details>

> 第二十六条　配套建设的中小学校、幼儿园应当与居住区建设项目同步设计、同步施工、同步验收、同步交付使用。
> 居住区建设项目分期建设的，应当与首期居住区建设项目同步设计、同步施工、同步验收、同步交付使用。
> 配套建设的中小学校、幼儿园建设方案，应当书面征求教育行政部门意见。

[第 26 条 · 居住区配建同步与征求意见 · 查看 Lean 形式化](安阳市中小学校幼儿园规划建设条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居住区配建同步与征求意见。按是否分期确定同步参照工程，核查设计、施工、验收和交付是否同步，并核查是否书面征求教育行政部门意见。 -/
structure ProjectSynchrony where
  design : Bool
  construction : Bool
  acceptance : Bool
  handover : Bool

def supportingSchoolConditions (phased : Bool) (wholeProject firstPhase : ProjectSynchrony)
    (writtenConsultation : Bool) : Bool :=
  let reference := if phased then firstPhase else wholeProject
  reference.design && reference.construction && reference.acceptance &&
    reference.handover && writtenConsultation

theorem phased_project_requires_first_phase (whole : ProjectSynchrony) :
    supportingSchoolConditions true whole ⟨false, false, false, false⟩ true = false := by
  rfl

example : supportingSchoolConditions true ⟨false, false, false, false⟩
    ⟨true, true, true, true⟩ true = true := by decide
example : supportingSchoolConditions false ⟨true, true, true, true⟩
    ⟨true, true, true, true⟩ false = false := by decide
```

</details>

### [安阳市南海泉域水资源保护条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a)

索引公布日 2023-07-03，施行日 2023-10-01。

> 第六条　南海泉域水资源保护实行河长制，各级河长负责组织领导南海泉域水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复和执法监督等工作，建立健全南海泉域水资源保护检查和考核评价机制，督促、协调政府和相关单位依法履行职责。

[第 6 条 · 南海泉域水资源保护的河长职责 · 查看 Lean 形式化](安阳市南海泉域水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 南海泉域水资源保护的河长职责。各级河长承担组织领导、建立健全检查和考核评价机制、督促协调依法履职的职责。 -/
def riverChiefDutiesCovered (organizesAndLeads reviewMechanism coordinatesPerformance : Bool) : Bool :=
  organizesAndLeads && reviewMechanism && coordinatesPerformance

theorem riverChiefNeedsReviewMechanism (organizesAndLeads coordinatesPerformance : Bool) :
    riverChiefDutiesCovered organizesAndLeads false coordinatesPerformance = false := by
  cases organizesAndLeads <;> rfl

example : riverChiefDutiesCovered true true true = true := rfl
example : riverChiefDutiesCovered true false true = false := rfl
```

</details>

> 第十九条　违反本条例第十五条第四项规定的，由县级以上农业农村部门责令停止违法行为，对放生外来物种的，依照《中华人民共和国生物安全法》等有关法律、法规的规定处罚。

[第 19 条 · 责令停止违法行为 · 查看 Lean 形式化](安阳市南海泉域水资源保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令停止违法行为。违反第十五条第四项规定的，由县级以上农业农村部门责令停止违法行为。 -/
def stopOrderRequired (citedViolation agricultureDepartment countyLevelOrHigher : Bool) : Bool :=
  citedViolation && agricultureDepartment && countyLevelOrHigher

theorem stopOrderNeedsCountyLevelOrHigher
    (citedViolation agricultureDepartment : Bool) :
    stopOrderRequired citedViolation agricultureDepartment false = false := by
  cases citedViolation <;> cases agricultureDepartment <;> rfl

example : stopOrderRequired true true true = true := rfl
example : stopOrderRequired true true false = false := rfl
```

</details>

### [安阳市卫河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第一条　为了加强卫河流域水生态保护，防御、减轻洪涝灾害，推进生态文明建设和高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国文物保护法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](安阳市卫河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强水生态保护和防御、减轻洪涝灾害均为立法目的，和其他目的并列。 -/
def namesWaterAndFloodPurposes (waterEcology floodMitigation : Bool) : Bool :=
  waterEcology && floodMitigation

theorem namesWaterAndFloodPurposesBoundary (floodMitigation : Bool) : namesWaterAndFloodPurposes true floodMitigation = floodMitigation := by
  simp [namesWaterAndFloodPurposes]

example : namesWaterAndFloodPurposes true true = true := by decide
example : namesWaterAndFloodPurposes true false = false := by decide
```

</details>

> 第十六条　市、县两级司法机关应当与毗邻的同级司法机关协同，建立健全卫河流域水生态保护和防洪减灾工作的司法协作机制，共同预防和惩治破坏流域水生态保护和防洪减灾等各类违法犯罪活动。

[第 16 条 · 司法协作 · 查看 Lean 形式化](安阳市卫河保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 司法协作。市、县两级司法机关与毗邻的同级司法机关建立协作机制。 -/
def judicialCoordinationRequired (municipalOrCounty adjacent sameLevel : Bool) : Bool :=
  municipalOrCounty && adjacent && sameLevel

theorem judicialCoordinationRequiredBoundary (adjacent : Bool) : judicialCoordinationRequired true adjacent true = adjacent := by
  simp [judicialCoordinationRequired]

example : judicialCoordinationRequired true true true = true := by decide
example : judicialCoordinationRequired true true false = false := by decide
```

</details>

> 第四十一条　县人民政府水行政主管部门，在市水行政主管部门的统筹协调下，按照海河流域、漳卫河系防洪规划，做好本行政区域内卫河防洪抢险应急预案和防御超标准洪水预案编制工作，并及时修订完善。

[第 41 条 · 预案编制与修订 · 查看 Lean 形式化](安阳市卫河保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预案编制与修订。县级水行政主管部门在市级统筹下按流域防洪规划编制两类预案并及时修订。 -/
def countyPlanningComplete (cityCoordination basinPlans emergencyPlan excessFloodPlan timelyRevision : Bool) : Bool :=
  cityCoordination && basinPlans && emergencyPlan && excessFloodPlan && timelyRevision

theorem countyPlanningCompleteBoundary (timelyRevision : Bool) : countyPlanningComplete true true true true timelyRevision = timelyRevision := by
  simp [countyPlanningComplete]

example : countyPlanningComplete true true true true true = true := by decide
example : countyPlanningComplete true true true true false = false := by decide
```

</details>

### [安阳市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第三十条　环境卫生专业单位应当合法经营、文明服务，按照城市容貌标准和环境卫生质量标准在规定时间内完成道路清扫、垃圾处置、灭害消毒等工作，不得擅自停业、歇业。

[第 30 条 · 环境卫生专业单位的经营、服务、工作标准和连续经营义务 · 查看 Lean 形式化](安阳市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境卫生专业单位的经营、服务、工作标准和连续经营义务。同时检查合法经营、文明服务、两项标准、按时完成工作和未擅自停业歇业。 -/
def sanitationUnitComplies
    (lawfulOperation civilizedService cityAppearanceStandard sanitationQualityStandard
      workFinishedOnTime unauthorizedSuspension : Bool) : Bool :=
  lawfulOperation && civilizedService && cityAppearanceStandard &&
    sanitationQualityStandard && workFinishedOnTime && !unauthorizedSuspension

theorem unauthorizedSuspensionFails (lawfulOperation civilizedService cityAppearanceStandard
    sanitationQualityStandard workFinishedOnTime : Bool) :
    sanitationUnitComplies lawfulOperation civilizedService cityAppearanceStandard
      sanitationQualityStandard workFinishedOnTime true = false := by
  simp [sanitationUnitComplies]

example : sanitationUnitComplies true true true true true false = true := rfl
example : sanitationUnitComplies true true true true false false = false := rfl
```

</details>

### [安阳市城市更新条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488)

索引公布日 2025-10-24，施行日 2026-01-01。

> 第三条　城市更新坚持党的领导，践行以人民为中心、绿色低碳发展理念，统筹发展与安全，注重历史文化保护和传承，坚持政府引导、规划引领、市场运作、多元参与、共建共享原则，以保留利用提升为主，注重集约高效、特色发展。

[第 3 条 · 更新组织原则 · 查看 Lean 形式化](安阳市城市更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 更新组织原则。政府引导和规划引领是城市更新应当贯彻的两项组织原则。 -/
def followsSteeringPrinciples (governmentGuidance planningLead : Bool) : Bool :=
  governmentGuidance && planningLead

theorem followsSteeringPrinciplesBoundary (planningLead : Bool) : followsSteeringPrinciples true planningLead = planningLead := by
  simp [followsSteeringPrinciples]

example : followsSteeringPrinciples true true = true := by decide
example : followsSteeringPrinciples false true = false := by decide
```

</details>

> 第十九条　实施老旧小区更新的，应当整治提升小区环境，消除小区安全隐患，改善老旧小区居住品质。
> 鼓励老旧小区及其周边地区实施连片改造、整体运营，按照居住街坊、五分钟居住区生活圈等规划要求，整合公共空间、公共资源，完善小区、社区公共服务设施建设。
> 支持拆除小区围墙、围栏、煤棚等建（构）筑物，利用小区内空地、荒地以及拆除违法建设腾空土地等增加公共活动空间，配建绿地、停车场（库）、充电桩、安防、体育健身、养老、托育等设施，实现配套服务设施、公共空间共建共治共享。

[第 19 条 · 老旧小区连片更新 · 查看 Lean 形式化](安阳市城市更新条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 老旧小区连片更新。鼓励老旧小区及其周边地区开展连片改造、整体运营。 -/
def encouragedBlockRenewal (oldNeighborhoodWithSurroundings contiguousRenewal integratedOperation : Bool) : Bool :=
  oldNeighborhoodWithSurroundings && contiguousRenewal && integratedOperation

theorem encouragedBlockRenewalBoundary (integratedOperation : Bool) : encouragedBlockRenewal true true integratedOperation = integratedOperation := by
  simp [encouragedBlockRenewal]

example : encouragedBlockRenewal true true true = true := by decide
example : encouragedBlockRenewal true true false = false := by decide
```

</details>

> 第二十二条　实施老旧街区更新的，按照十五分钟社区生活圈等规划要求，优化业态结构，拓展新场景、挖掘新消费潜力，建设精品街道、创意园区等活力街区经济圈。

[第 22 条 · 老旧街区更新规划要求 · 查看 Lean 形式化](安阳市城市更新条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 老旧街区更新规划要求。实施老旧街区更新时应按相应社区生活圈等规划要求开展。 -/
def oldBlockPlanningDuty (oldBlock renewal : Bool) : Bool :=
  oldBlock && renewal

theorem oldBlockPlanningDutyBoundary (renewal : Bool) : oldBlockPlanningDuty true renewal = renewal := by
  simp [oldBlockPlanningDuty]

example : oldBlockPlanningDuty true true = true := by decide
example : oldBlockPlanningDuty false true = false := by decide
```

</details>

> 第三十二条　经业主依法表决同意并按照批准的更新项目实施方案，利用小区内空地、荒地、拆除违法建设腾空土地等增设公共设施用房的，可以不计入容积率、不增收土地价款。
> 为了保障民生和公共利益，满足安全、环保、无障碍标准等要求，对于增设必要的楼梯、电梯、公共走廊、无障碍设施、风道、外墙保温等附属设施以及景观休息设施等，其新增建筑量可以不计入规划容积率、不增收土地价款。
> 为了保障居民基本生活需求、补齐城市短板而实施的市政基础设施、公共服务设施、公共安全设施项目，以及老旧住宅成套化改造等项目，在对周边不产生负面影响的前提下，其新增建筑规模可以不受规划容积率指标的制约。

[第 32 条 · 公共设施用房的容积率和土地价款 · 查看 Lean 形式化](安阳市城市更新条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共设施用房的容积率和土地价款。利用小区可用土地增设公共设施用房，经业主依法表决同意且符合批准方案的，可以不计容积率、不增土地价款。 -/
def publicRoomExemptionAvailable (lawfulVote approvedPlan eligibleLand publicRoom : Bool) : Bool :=
  lawfulVote && approvedPlan && eligibleLand && publicRoom

theorem publicRoomExemptionAvailableBoundary (lawfulVote : Bool) : publicRoomExemptionAvailable lawfulVote true true true = lawfulVote := by
  simp [publicRoomExemptionAvailable]

example : publicRoomExemptionAvailable true true true true = true := by decide
example : publicRoomExemptionAvailable false true true true = false := by decide
```

</details>

> 第三十八条　对违反城市更新规定的行为，任何单位和个人有权向城市更新主管部门以及其他有关部门投诉、举报，有关部门应当按照规定及时处理。

[第 38 条 · 投诉举报处理 · 查看 Lean 形式化](安阳市城市更新条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报处理。有关部门对违反城市更新规定的行为收到投诉、举报后，应依规定及时处理。 -/
def mustProcessRenewalReport (renewalViolation complaint report : Bool) : Bool :=
  renewalViolation && (complaint || report)

theorem mustProcessRenewalReportBoundary (report : Bool) : mustProcessRenewalReport true false report = report := by
  simp [mustProcessRenewalReport]

example : mustProcessRenewalReport true false true = true := by decide
example : mustProcessRenewalReport true false false = false := by decide
```

</details>

### [安阳市城市绿化条例](https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5)

索引公布日 2019-01-07，施行日 2019-01-07。

> 第二十一条　城市国有土地上的道路防护绿地和居住区以外的公园绿地，建设用地由市人民政府采取划拨方式供应。
> 工程建设项目规划范围内的道路防护绿地和居住区以外的公园绿地由区人民政府按照市人民政府有关规定，移交园林绿化行政主管部门建设管理。

[第 21 条 · 道路防护绿地及居住区外公园绿地的用地供应、移交和建设管理 · 查看 Lean 形式化](安阳市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路防护绿地及居住区外公园绿地的用地供应、移交和建设管理。以公共绿地种类为共同前提，分别按城市国有土地属性和项目规划范围触发两项职责。 -/
inductive GreenLandKind where
  | roadProtection
  | parkOutsideResidentialArea
  | other

def coveredGreenLand : GreenLandKind → Bool
  | .roadProtection | .parkOutsideResidentialArea => true
  | .other => false

def cityMustSupplyByAllocation (kind : GreenLandKind) (urbanStateOwned : Bool) : Bool :=
  coveredGreenLand kind && urbanStateOwned

def districtMustTransferToLandscapingAuthority
    (kind : GreenLandKind) (inProjectPlan : Bool) : Bool :=
  coveredGreenLand kind && inProjectPlan

theorem bothGreenLandDutiesApply (kind : GreenLandKind)
    (covered : coveredGreenLand kind = true) :
    cityMustSupplyByAllocation kind true = true ∧
      districtMustTransferToLandscapingAuthority kind true = true := by
  simp [cityMustSupplyByAllocation, districtMustTransferToLandscapingAuthority, covered]

example : cityMustSupplyByAllocation .roadProtection true = true := rfl
example : cityMustSupplyByAllocation .parkOutsideResidentialArea false = false := rfl
example : districtMustTransferToLandscapingAuthority .parkOutsideResidentialArea true = true := rfl
example : districtMustTransferToLandscapingAuthority .other true = false := rfl
```

</details>

### [安阳市城镇居民二次供水条例](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10)

索引公布日 2019-01-03，施行日 2019-06-01。

> 第八条　新建、改建、扩建的居民住宅对水压要求超过城镇公共供水管网水压标准的，应当配套建设城镇居民二次供水设施。
> 城镇居民二次供水设施应当与建筑主体工程同时设计、同时施工、同时验收。
> 城镇公共供水企业应当参与城镇居民二次供水设施设计方案的技术审查。

[第 8 条 · 配建设施的适用工程与同步环节 · 查看 Lean 形式化](安阳市城镇居民二次供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配建设施的适用工程与同步环节。新建、改建、扩建住宅的水压需求超过管网水压标准时应当配建，设施应与主体同时设计、施工及验收，公共供水企业应参与设计方案技术审查。 -/
inductive HousingWork where
  | newBuild | alteration | extension
  deriving DecidableEq

def requiresSecondaryFacility (_work : HousingWork) (exceedsStandard : Bool) : Bool :=
  exceedsStandard

def secondaryFacilityRequirements (work : HousingWork)
    (exceedsStandard facilityBuilt designTogether constructionTogether acceptanceTogether
      utilityParticipated : Bool) : Bool :=
  (!requiresSecondaryFacility work exceedsStandard || facilityBuilt) &&
    (!facilityBuilt || (designTogether && constructionTogether && acceptanceTogether &&
      utilityParticipated))

theorem excess_demand_requires_facility (work : HousingWork)
    (design construction acceptance review : Bool) :
    secondaryFacilityRequirements work true false design construction acceptance review =
      false := by
  rfl

example : secondaryFacilityRequirements .extension true true true true true true = true := by decide
example : secondaryFacilityRequirements .alteration true true true true false true = false := by decide
```

</details>

> 第十七条　城镇居民二次供水设施运行管理单位应当建立健全运行维护管理工作制度、服务规范和安全操作规程，并遵守下列规定：
> （一）配备专（兼）职管理人员；
> （二）避开用水高峰期蓄水；
> （三）定期巡检，保障城镇居民二次供水设施正常运行，发生故障及时抢修；
> （四）定期对水池（箱）等各类储水设备进行清洗消毒，每半年不得少于一次；
> （五）定期进行水质检测，每季度不得少于一次，检测结果向用户公示；
> （六）定期进行水压检测，每半年不得少于一次；
> （七）建立运行维护管理档案，对运行情况、故障处理、清洗、消毒、检测、更新改造等逐一记录归档，并向当地供水主管部门和卫生健康主管部门备案；
> （八）制定突发事件应急处置预案并定期组织演练；
> （九）处理对城镇居民二次供水设施管理的投诉；
> （十）法律、法规规定的其他要求。

[第 17 条 · 城镇居民二次供水设施运行管理单位的管理义务及周期性要求 · 查看 Lean 形式化](安阳市城镇居民二次供水条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇居民二次供水设施运行管理单位的管理义务及周期性要求。设施运行管理单位建立健全工作制度、服务规范和安全操作规程，并满足人员配备、蓄水时段、巡检和及时抢修等管理要求。储水设备清洗消毒和水压检测按半年逐期核对，水质检测按季度逐期核对且结果向用户公示。其余条件包括档案和两部门备案、应急预案和定期演练、投诉处理及其他法定义务。 -/
structure OperationRecord where
  workRules : Bool
  serviceStandards : Bool
  safeOperatingProcedures : Bool
  fullOrPartTimeManagers : Bool
  storageOutsidePeak : Bool
  regularInspections : Bool
  normalOperationSafeguarded : Bool
  promptRepairsWhenFailuresOccur : Bool
  tankCleaningAndDisinfectionByHalfYear : List Nat
  waterQualityTestsByQuarter : List Nat
  resultsDisclosedToUsers : Bool
  pressureTestsByHalfYear : List Nat
  individualOperationRecords : Bool
  filedWithLocalWaterAuthority : Bool
  filedWithLocalHealthAuthority : Bool
  emergencyPlan : Bool
  regularDrills : Bool
  complaintsHandled : Bool
  otherLegalRequirementsMet : Bool

def eachPeriodHasAtLeastOne (counts : List Nat) : Bool :=
  counts.all fun count => count ≥ 1

def meetsOperationDuties (record : OperationRecord) : Bool :=
  record.resultsDisclosedToUsers &&
  record.workRules && record.serviceStandards && record.safeOperatingProcedures &&
  record.fullOrPartTimeManagers && record.storageOutsidePeak &&
  record.regularInspections && record.normalOperationSafeguarded &&
  record.promptRepairsWhenFailuresOccur &&
  eachPeriodHasAtLeastOne record.tankCleaningAndDisinfectionByHalfYear &&
  eachPeriodHasAtLeastOne record.waterQualityTestsByQuarter &&
  eachPeriodHasAtLeastOne record.pressureTestsByHalfYear &&
  record.individualOperationRecords && record.filedWithLocalWaterAuthority &&
  record.filedWithLocalHealthAuthority && record.emergencyPlan &&
  record.regularDrills && record.complaintsHandled && record.otherLegalRequirementsMet

theorem missingWaterQualityDisclosure (record : OperationRecord)
    (missing : record.resultsDisclosedToUsers = false) :
    meetsOperationDuties record = false := by
  simp [meetsOperationDuties, missing]

def compliantYear : OperationRecord :=
  ⟨true, true, true, true, true, true, true, true, [1, 1], [1, 1, 1, 1],
    true, [1, 1], true, true, true, true, true, true, true⟩

example : meetsOperationDuties compliantYear = true := by decide
example : meetsOperationDuties
    { compliantYear with waterQualityTestsByQuarter := [2, 0, 1, 1] } = false := by decide
example : meetsOperationDuties
    { compliantYear with filedWithLocalHealthAuthority := false } = false := by decide
```

</details>

> 第二十条　计量水表应当经法定计量检定机构检定合格，并按照国家规定的周期进行检定或者到期轮换。经检定不合格的，应当予以更换。

[第 20 条 · 水表检定与不合格更换 · 查看 Lean 形式化](安阳市城镇居民二次供水条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水表检定与不合格更换。水表应经法定机构检定合格，并按规定周期检定或到期轮换；检定不合格应予更换。 -/
inductive MeterVerification where
  | qualifiedByStatutoryBody | failed | other
  deriving DecidableEq

def meterRequirements (status : MeterVerification)
    (periodicVerification dueRotation replaced : Bool) : Bool :=
  match status with
  | .qualifiedByStatutoryBody => periodicVerification || dueRotation
  | .failed => replaced
  | .other => false

theorem failed_meter_requires_replacement (verified rotated : Bool) :
    meterRequirements .failed verified rotated false = false := by rfl

example : meterRequirements .qualifiedByStatutoryBody false true false = true := by decide
example : meterRequirements .qualifiedByStatutoryBody false false false = false := by decide
example : meterRequirements .failed false false true = true := by decide
```

</details>

### [安阳市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第二十三条　化工、制药、生物发酵、饲料加工等向大气排放恶臭污染物的排污单位以及垃圾处理厂、污水处理厂、城区垃圾中转站，应当按照规定设置合理的防护距离，安装净化装置或者采取其他措施，有效防止恶臭污染物排放。

[第 23 条 · 相关排污单位和处理设施防止恶臭污染物排放的义务 · 查看 Lean 形式化](安阳市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关排污单位和处理设施防止恶臭污染物排放的义务。适用主体包括向大气排放恶臭污染物的排污单位和原文列举的三类设施。防护距离与有效防排放均为必要条件，净化装置与其他措施为可选路径。 -/
inductive OdorSource where
  | dischargingOperator
  | wasteTreatmentPlant
  | wastewaterTreatmentPlant
  | urbanWasteTransferStation
  | other

def coveredOdorSource : OdorSource → Bool
  | .dischargingOperator | .wasteTreatmentPlant | .wastewaterTreatmentPlant
  | .urbanWasteTransferStation => true
  | .other => false

def meetsOdorPreventionRequirements
    (source : OdorSource) (distanceConforms hasPurifier hasOtherMeasure effective : Bool) : Bool :=
  !coveredOdorSource source || (distanceConforms && (hasPurifier || hasOtherMeasure) && effective)

theorem ineffectiveOdorPreventionFails (source : OdorSource)
    (covered : coveredOdorSource source = true) :
    meetsOdorPreventionRequirements source true true false false = false := by
  simp [meetsOdorPreventionRequirements, covered]

example : meetsOdorPreventionRequirements .wastewaterTreatmentPlant true false true true = true := rfl
example : meetsOdorPreventionRequirements .urbanWasteTransferStation false true false true = false := rfl
```

</details>

### [安阳市小型生产经营场所消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087)

索引公布日 2024-06-25，施行日 2024-08-01。

> 第二条　本市行政区域内小型生产经营场所的消防安全管理活动适用本条例。
> 本条例所称小型生产经营场所是指消防安全重点单位以外的下列营利性和非营利性场所：
> （一）员工人数不足一百人且建筑面积不足三千平方米的非易燃易爆物生产加工场所；
> （二）建筑面积不足五千平方米的存储型物流场所；
> （三）住宿床位不足一百张的寄宿制学校和住宿床位不足五十张的托儿所、幼儿园；
> （四）校外培训机构、午托班、自习室；
> （五）床位不足五十张的医疗、养老、福利机构和孕婴服务场所；
> （六）建筑面积不足一千平方米的商店、超市、市场；
> （七）餐位数不足一百人的餐饮场所；
> （八）客房数不足五十间的宾馆、旅馆以及其他住宿服务场所；
> （九）建筑面积不足二百平方米的歌舞娱乐、演出放映、游艺游乐、网吧，不足五百平方米的健身休闲、剧本娱乐等场所；
> （十）其他与上述规模相当、性质相近的场所。
> 本条例未作规定的，适用有关法律、法规的规定。

[第 2 条 · 商店、超市及市场的适用范围 · 查看 Lean 形式化](安阳市小型生产经营场所消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商店、超市及市场的适用范围。本市非消防安全重点单位的商店、超市及市场，建筑面积不足一千平方米的纳入。 -/
def retailPremisesCovered (inCity keyUnit : Bool) (area : Nat) : Bool :=
  inCity && !keyUnit && decide (area < 1000)

theorem retailPremisesCoveredBoundary (area : Nat) : retailPremisesCovered true false area = decide (area < 1000) := by
  simp [retailPremisesCovered]

example : retailPremisesCovered true false 999 = true := by decide
example : retailPremisesCovered true false 1000 = false := by decide
```

</details>

> 第五条　各开发区、示范区管理机构应当根据市、县（市）、区人民政府的授权，做好管理区域的消防工作。

[第 5 条 · 开发区、示范区管理机构职责 · 查看 Lean 形式化](安阳市小型生产经营场所消防安全管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区、示范区管理机构职责。管理机构按照市、县（市）、区人民政府的授权负责管理区域内相关工作。 -/
def zoneDutyApplies (governmentAuthorization withinZone : Bool) : Bool :=
  governmentAuthorization && withinZone

theorem zoneDutyAppliesBoundary (withinZone : Bool) : zoneDutyApplies true withinZone = withinZone := by
  simp [zoneDutyApplies]

example : zoneDutyApplies true true = true := by decide
example : zoneDutyApplies false true = false := by decide
```

</details>

> 第六条　市、县（市）、区人民政府应急管理部门对本行政区域内小型生产经营场所的消防工作实施监督管理，并由本级人民政府消防救援机构负责实施。
> 市、县（市）、区消防救援机构依法履行小型生产经营场所消防安全监督管理职能，开展消防救援、消防监督检查和火灾事故调查处理等相关工作。
> 市、县（市）、区人民政府住房城乡建设部门按照职责负责小型生产经营场所建设工程的消防设计审查、消防验收、备案、抽查，并开展监督检查。
> 公安派出所按照法律、法规规定，对小型生产经营场所开展日常消防监督检查和消防安全宣传教育。
> 市、县（市）、区人民政府有关部门应当坚持管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，在各自职责范围内依法做好本行业、本领域的消防安全工作，有针对性地开展消防安全检查，及时督促有关单位落实消防安全职责、整改火灾隐患。
> 新兴行业、领域的小型生产经营场所消防安全监督管理职责不明确的，由市、县（市）、区人民政府按照业务相近的原则确定行业监督管理部门。

[第 6 条 · 新兴行业的监管部门确定 · 查看 Lean 形式化](安阳市小型生产经营场所消防安全管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新兴行业的监管部门确定。新兴行业的监管职责不明确时，相应政府按照业务相近原则确定部门。 -/
def mustDesignateRegulator (emergingSector dutyUnclear : Bool) : Bool :=
  emergingSector && dutyUnclear

theorem mustDesignateRegulatorBoundary (dutyUnclear : Bool) : mustDesignateRegulator true dutyUnclear = dutyUnclear := by
  simp [mustDesignateRegulator]

example : mustDesignateRegulator true true = true := by decide
example : mustDesignateRegulator true false = false := by decide
```

</details>

> 第十六条　小型生产经营场所应当按照标准配置灭火器、应急照明、缓降逃生绳、破窗安全锤等消防设施器材，设置疏散示意图等消防安全标志，定期组织检验、维修，确保完好有效。
> 歌舞娱乐场所应当设置声音或者视像警报，在火灾发生初期及时播送火灾警报，引导人员安全疏散。

[第 16 条 · 定期检验维修义务 · 查看 Lean 形式化](安阳市小型生产经营场所消防安全管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定期检验维修义务。小型生产经营场所应当定期组织消防设施器材检验和维修。 -/
def periodicUpkeepComplete (periodicInspection periodicMaintenance : Bool) : Bool :=
  periodicInspection && periodicMaintenance

theorem periodicUpkeepCompleteBoundary (periodicMaintenance : Bool) : periodicUpkeepComplete true periodicMaintenance = periodicMaintenance := by
  simp [periodicUpkeepComplete]

example : periodicUpkeepComplete true true = true := by decide
example : periodicUpkeepComplete true false = false := by decide
```

</details>

> 第十七条　小型生产经营场所用火应当遵守下列规定：
> （一）禁止在具有火灾、爆炸危险的场所吸烟、使用明火。因施工等特殊情况需要使用明火作业的，事先按照规定办理本单位内部的审批手续，作业人员遵守安全规定，并采取严密的消防安全措施；
> （二）进行电焊、气焊等明火作业前，清除动火施工区域易燃可燃物，配置灭火器材，专人监护，在确认无火灾、爆炸危险后方可动火施工，作业人员必须持证上岗，并遵守消防安全操作规程；
> （三）禁止人员密集的小型生产经营场所在营业、使用期间进行电焊、气焊、气割、砂轮切割、油漆等具有火灾危险的施工、维修作业；
> （四）人员密集的小型生产经营场所或者两个以上小型生产经营场所共同使用的建筑物局部施工需要使用明火时，施工单位和使用单位应当共同采取措施，将动火施工区域与使用、营业区域进行防火分隔，保证施工及使用范围的消防安全；
> （五）炉火、烟道等设施与可燃物之间采取防火隔热措施；
> （六）其他用火消防安全管理规定。

[第 17 条 · 单位内部审批 · 查看 Lean 形式化](安阳市小型生产经营场所消防安全管理条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位内部审批。具有火灾、爆炸危险的场所因特殊需要使用明火作业，负有事先办理本单位内部审批的义务。 -/
def priorApprovalRequired (hazardousSite specialNeedForOpenFlame : Bool) : Bool :=
  hazardousSite && specialNeedForOpenFlame

theorem priorApprovalRequiredBoundary (hazardousSite : Bool) : priorApprovalRequired hazardousSite true = hazardousSite := by
  simp [priorApprovalRequired]

example : priorApprovalRequired true true = true := by decide
example : priorApprovalRequired false true = false := by decide
```

</details>

> 第二十条　禁止在下列建筑、场所内设置住宿与生产、储存、经营合用的小型生产经营场所：
> （一）生产、储存、经营易燃易爆危险品的建筑；
> （二）具有火灾危险的厂房、仓库、集贸市场、商场和公共娱乐场所；
> （三）地下建筑；
> （四）法律、法规、消防技术规范规定的其他建筑和场所。

[第 20 条 · 地下建筑的场所设置限制 · 查看 Lean 形式化](安阳市小型生产经营场所消防安全管理条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下建筑的场所设置限制。地下建筑内禁止设置住宿与生产、储存、经营合用的小型生产经营场所。 -/
def undergroundMixedUseProhibited (underground mixedLodging smallPremises : Bool) : Bool :=
  underground && mixedLodging && smallPremises

theorem undergroundMixedUseProhibitedBoundary (mixedLodging : Bool) : undergroundMixedUseProhibited true mixedLodging true = mixedLodging := by
  simp [undergroundMixedUseProhibited]

example : undergroundMixedUseProhibited true true true = true := by decide
example : undergroundMixedUseProhibited true false true = false := by decide
```

</details>

> 第二十一条　本条例第二十条规定以外的小型生产经营场所确需留人值守并住宿的，应当符合下列消防技术标准：
> （一）住宿部分设置在靠近门窗、便于逃生的位置，并与生产、储存、经营部分之间设置符合相关技术标准的防火分隔；
> （二）配备独立式火灾探测报警器或者火灾自动报警系统、自动喷水灭火设施或者自动喷水局部应用设施、应急照明灯具等消防器材、设施设备，并保持完好有效；
> （三）疏散通道和安全出口的宽度满足人员安全疏散的需要并保持畅通；
> （四）其他消防安全管理规定。

[第 21 条 · 值守住宿标准的适用范围 · 查看 Lean 形式化](安阳市小型生产经营场所消防安全管理条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 值守住宿标准的适用范围。不属第二十条禁止范围的小型生产经营场所，确需留人值守并住宿时适用本条标准。 -/
def overnightStandardsApply (smallPremises article20Prohibited overnightDutyNecessary : Bool) : Bool :=
  smallPremises && !article20Prohibited && overnightDutyNecessary

theorem overnightStandardsApplyBoundary (overnightDutyNecessary : Bool) : overnightStandardsApply true false overnightDutyNecessary = overnightDutyNecessary := by
  simp [overnightStandardsApply]

example : overnightStandardsApply true false true = true := by decide
example : overnightStandardsApply true true true = false := by decide
```

</details>

> 第二十八条　违反本条例第十八条第五项规定的，由消防救援机构、公安派出所或者乡镇人民政府、街道办事处按照各自职权责令改正；拒不改正的，处二百元罚款。

[第 28 条 · 责令改正后拒不改正的罚款 · 查看 Lean 形式化](安阳市小型生产经营场所消防安全管理条例.lean#L141)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正后拒不改正的罚款。违反第十八条第五项，经有权机关责令改正后拒不改正的，处二百元罚款。 -/
def correctionFine (breach ordered refused : Bool) : Option Nat :=
  if breach && ordered && refused then some 200 else none

theorem correctionFineBoundary (refused : Bool) :
    correctionFine true true refused = (if refused then some 200 else none) := by
  cases refused <;> rfl

example : correctionFine true true true = some 200 := by decide
example : correctionFine true false true = none := by decide
```

</details>

### [安阳市政务服务条例](https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27)

索引公布日 2021-10-25，施行日 2021-12-01。

> 第七条　发展改革、工业和信息化、公安、民政、自然资源和规划、生态环境、交通运输、市场监督管理、卫生健康、商务、教育、农业农村、司法行政、住房城乡建设、人力资源社会保障等部门和公用企事业单位（以下统称政务服务有关部门），按照各自职责做好政务服务工作。

[第 7 条 · 政务服务有关部门及其职责范围 · 查看 Lean 形式化](安阳市政务服务条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务服务有关部门及其职责范围。列举部门、同类其他部门和公用企事业单位在各自职责内负有做好政务服务工作的义务。 -/
inductive ServiceEntity where
  | developmentReform | industryInformation | publicSecurity | civilAffairs
  | naturalResourcesPlanning | ecologyEnvironment | transport | marketRegulation
  | health | commerce | education | agricultureRural | judicialAdministration
  | housingUrbanRural | humanResourcesSocialSecurity | otherRelevantDepartment
  | publicUtility | other

def owesServicePerformance (entity : ServiceEntity) (withinOwnMandate : Bool) : Bool :=
  match entity with
  | .other => false
  | _ => withinOwnMandate

theorem publicUtilityWithinMandate :
    owesServicePerformance .publicUtility true = true := by rfl

example : owesServicePerformance .education true = true := by rfl
example : owesServicePerformance .education false = false := by rfl
example : owesServicePerformance .other true = false := by rfl
```

</details>

> 第三十七条　政务服务有关部门办理政务服务事项，依法需要进行听证、招标、拍卖、检验、检测、检疫、鉴定、专家评审、现场勘验、技术审查的，应当及时安排，并将所需时间书面告知申请人。

[第 37 条 · 法定特别程序的安排与书面告知 · 查看 Lean 形式化](安阳市政务服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定特别程序的安排与书面告知。依法需要听证等所列程序时，应及时安排并向申请人书面告知所需时间。 -/
def specialProcedureRequirements (legallyRequired arrangedPromptly writtenDurationNotice : Bool) :
    Bool :=
  !legallyRequired || (arrangedPromptly && writtenDurationNotice)

theorem special_procedure_requires_written_notice (prompt : Bool) :
    specialProcedureRequirements true prompt false = false := by simp [specialProcedureRequirements]

example : specialProcedureRequirements true true true = true := by decide
example : specialProcedureRequirements true false true = false := by decide
example : specialProcedureRequirements false false false = true := by decide
```

</details>

> 第四十四条　政务服务有关部门、综合政务服务机构可以通过数据共享平台核验申请材料真实性的，不再要求申请人提交原件材料，依法需要申请人提交原件的，应当一次性告知。

[第 44 条 · 共享核验与原件的一次性告知 · 查看 Lean 形式化](安阳市政务服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共享核验与原件的一次性告知。可通过共享平台核验的材料原则上不再要求提交原件，依法需要原件的应一次性告知。 -/
def originalDocumentRequirements
    (verifiableBySharing legallyRequired originalRequested notifiedOnce : Bool) : Bool :=
  if legallyRequired then notifiedOnce
  else !verifiableBySharing || !originalRequested

theorem legally_required_original_needs_notice (shared requested : Bool) :
    originalDocumentRequirements shared true requested false = false := by rfl

example : originalDocumentRequirements true false false false = true := by decide
example : originalDocumentRequirements true false true true = false := by decide
example : originalDocumentRequirements true true true true = true := by decide
```

</details>

> 第四十九条　对单位和个人（以下称来电人）提出的政务服务热线事项，热线工作机构应当按照下列规定进行处理：
> （一）能当场答复或者处理的，应当直接答复或者处理；
> （二）不能当场答复或者处理的，应当按照职责、属地或者行业管理要求，及时将政务服务热线事项转至承办单位办理；
> （三）不属于政务服务热线事项受理范围的，应当告知来电人解决途径，并做好解释工作。

[第 49 条 · 热线事项分流 · 查看 Lean 形式化](安阳市政务服务条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线事项分流。范围内能当场答复或处理的直接办理，其余范围内事项及时转办，范围外事项告知解决途径并解释。 -/
inductive HotlineAction where
  | directAnswerOrHandling | promptReferral | explainAndProvideRoute
  deriving DecidableEq

def hotlineAction (withinScope canHandleImmediately : Bool) : HotlineAction :=
  if withinScope then
    if canHandleImmediately then .directAnswerOrHandling else .promptReferral
  else .explainAndProvideRoute

theorem outside_scope_requires_explanation (immediate : Bool) :
    hotlineAction false immediate = .explainAndProvideRoute := by rfl

example : hotlineAction true true = .directAnswerOrHandling := by decide
example : hotlineAction true false = .promptReferral := by decide
example : hotlineAction false true ≠ .directAnswerOrHandling := by decide
```

</details>

### [安阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第十七条　公民应当文明使用网络，自觉遵守下列规定：
> （一）不编造、发布和传播违反法律、法规，危害国家安全，破坏社会稳定等信息；
> （二）不信谣不传谣，不编造、发布和传播虚假、低俗、暴力、淫秽信息；
> （三）不以发帖、跟帖、评论等方式侮辱、诽谤他人。

[第 17 条 · 公民文明使用网络的禁止行为 · 查看 Lean 形式化](安阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民文明使用网络的禁止行为。禁止编造、发布或传播条文列举的信息，禁止信谣传谣，以及使用发帖、跟帖或评论等方式侮辱、诽谤他人。 -/
def prohibitedOnlineConduct
    (handlesListedInformation believesOrSpreadsRumors insultsOrDefames : Bool) : Bool :=
  handlesListedInformation || believesOrSpreadsRumors || insultsOrDefames

theorem onlineInsultOrDefamationIsProhibited
    (handlesListedInformation believesOrSpreadsRumors : Bool) :
    prohibitedOnlineConduct handlesListedInformation believesOrSpreadsRumors true = true := by
  cases handlesListedInformation <;> cases believesOrSpreadsRumors <;> rfl

example : prohibitedOnlineConduct false false true = true := rfl
example : prohibitedOnlineConduct false false false = false := rfl
```

</details>

### [安阳市林州红旗渠保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第十四条　在红旗渠保护范围内不得进行其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须经省人民政府批准，在批准前应当征得国务院文物行政部门同意。

[第 14 条 · 红旗渠保护范围内的其他建设工程 · 查看 Lean 形式化](安阳市林州红旗渠保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红旗渠保护范围内的其他建设工程。原则禁止其他建设工程。特殊情况须先经国务院文物行政部门同意，再经省人民政府批准。 -/
def constructionException (specialNeed priorHeritageConsent provincialApproval : Bool) : Bool :=
  specialNeed && priorHeritageConsent && provincialApproval

theorem constructionNeedsPriorHeritageConsent (specialNeed provincialApproval : Bool) :
    constructionException specialNeed false provincialApproval = false := by
  cases specialNeed <;> rfl

example : constructionException true true true = true := rfl
example : constructionException true false true = false := rfl
```

</details>

### [安阳市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465)

索引公布日 2024-08-16，施行日 2024-11-01。

> 第三条　城市发展应当全面融入海绵城市建设理念，海绵城市建设管理应当遵循政府主导、社会参与，生态为本、自然循环，规划引领、统筹推进的原则。

[第 3 条 · 建设管理原则 · 查看 Lean 形式化](安阳市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设管理原则。政府主导、社会参与均为海绵城市建设管理应遵循的原则。 -/
def meetsParticipationPrinciples (governmentLed publicParticipation : Bool) : Bool :=
  governmentLed && publicParticipation

theorem meetsParticipationPrinciplesBoundary (publicParticipation : Bool) : meetsParticipationPrinciples true publicParticipation = publicParticipation := by
  simp [meetsParticipationPrinciples]

example : meetsParticipationPrinciples true true = true := by decide
example : meetsParticipationPrinciples false true = false := by decide
```

</details>

> 第十七条　海绵城市设施按照下列规定确定运营维护责任人：
> （一）政府投资建设的，由住房城乡建设、水利、城市管理等部门或其受托人负责运营维护；通过政府购买服务等模式建设的，按照合同约定确定运营维护责任人；
> （二）社会投资建设的，由其所有权人或者受托人负责运营维护；
> （三）运营维护责任人不明确的，按照谁使用、谁维护的原则确定。

[第 17 条 · 无明确责任人的维护规则 · 查看 Lean 形式化](安阳市海绵城市建设管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无明确责任人的维护规则。运营维护责任人不明确的，由使用人按照谁使用谁维护的原则确定。 -/
def userMaintenanceFallback (responsiblePartyKnown isUser : Bool) : Bool :=
  !responsiblePartyKnown && isUser

theorem userMaintenanceFallbackBoundary (isUser : Bool) : userMaintenanceFallback false isUser = isUser := by
  simp [userMaintenanceFallback]

example : userMaintenanceFallback false true = true := by decide
example : userMaintenanceFallback true true = false := by decide
```

</details>

> 第十八条　海绵城市设施运营维护责任人应当建立海绵城市设施运营维护管理制度和操作规程，明确管理人员；充分利用数字化信息技术等手段，定期对海绵城市设施进行监测评估，开展检查、巡查、维护，确保海绵城市设施正常运行。

[第 18 条 · 运营维护管理责任 · 查看 Lean 形式化](安阳市海绵城市建设管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运营维护管理责任。运营维护责任人应建立管理制度与操作规程并明确管理人员。 -/
def maintenanceGovernanceReady (managementSystem procedures namedManagers : Bool) : Bool :=
  managementSystem && procedures && namedManagers

theorem maintenanceGovernanceReadyBoundary (namedManagers : Bool) : maintenanceGovernanceReady true true namedManagers = namedManagers := by
  simp [maintenanceGovernanceReady]

example : maintenanceGovernanceReady true true true = true := by decide
example : maintenanceGovernanceReady true true false = false := by decide
```

</details>

### [安阳市社会治理促进条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a)

索引公布日 2022-08-25，施行日 2022-10-01。

> 第六条　加强与周边城市社会治理工作合作交流，推动社会治理平台互联互通，在跨市生态环境保护、重大灾害事故、传染病疫情防控和公共服务等领域实现共保联治、联防联控、便利共享，促进区域社会治理一体化建设。

[第 6 条 · 跨市生态环境保护和公共服务的合作目标 · 查看 Lean 形式化](安阳市社会治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨市生态环境保护和公共服务的合作目标。推动社会治理平台互联互通，在跨市生态环境保护方面共保联治，在公共服务方面便利共享。 -/
def selectedRegionalGoalsMet (platformsConnected environmentalCoordination servicesShared : Bool) : Bool :=
  platformsConnected && environmentalCoordination && servicesShared

theorem regionalCooperationNeedsPlatformConnection
    (environmentalCoordination servicesShared : Bool) :
    selectedRegionalGoalsMet false environmentalCoordination servicesShared = false := rfl

example : selectedRegionalGoalsMet true true true = true := rfl
example : selectedRegionalGoalsMet false true true = false := rfl
```

</details>

### [安阳市餐厨垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07)

索引公布日 2026-06-18。

> 第二十六条　本条例自2026年9月1日起施行。

[第 26 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [安阳市中小学校幼儿园规划建设条例](原文/安阳市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录14811.lean#L10) · [第 5 条 · 按分工核对职责与协同记录](条文补录14806.lean#L11) · [第 6 条 · 逐年办理](条文补录1201.lean#L13) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [9](安阳市中小学校幼儿园规划建设条例.lean#L11) · [第 10 条 · 并列公开核对](条文补录2301.lean#L12) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 12 条 · 适用语境与履行义务](条文补录14815.lean#L11) · [第 13 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 14 条 · 机构身份与应办事项记录](条文补录14812.lean#L10) · [15](安阳市中小学校幼儿园规划建设条例.lean#L36) · [第 16 条 · 完整前件与应办分支](条文补录14804.lean#L11) · [第 17 条 · 结合特定情况办理](条文补录1801.lean#L12) · [第 18 条 · 前件合读与禁止行为](条文补录15301.lean#L11) · [第 19 条 · 禁止](行为规范001.lean#L12) · [第 20 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 21 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 22 条 · 同句分段核对义务与禁止](条文补录14813.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L16) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 25 条 · 条件义务](条文补录401.lean#L15) · [26](安阳市中小学校幼儿园规划建设条例.lean#L53) · [第 27 条 · 义务](行为规范001.lean#L20) · [第 28 条 · 阶段义务](条文补录501.lean#L15) · [第 29 条 · 义务](行为规范001.lean#L24) · [第 30 条 · 办理管理主体](条文补录2201.lean#L12) · [第 31 条 · 责任转致核对](条文补录3301.lean#L12) · [第 32 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 33 条 · 后续条件和初始情形分开核对](条文补录14803.lean#L12) · [第 34 条 · 后续条件和初始情形分开核对](条文补录14803.lean#L30) · [第 35 条 · 限期指令核对](条文补录2601.lean#L12) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 37 条 · 何时开始施行](条文补录001.lean#L14) |
| [安阳市南海泉域水资源保护条例](原文/安阳市南海泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L32) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [6](安阳市南海泉域水资源保护条例.lean#L11) · [第 7 条 · 分项义务](条文补录301.lean#L50) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L31) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L35) · [第 13 条 · 符合要求核对](条文补录3801.lean#L12) · [第 14 条 · 禁止行为](条文补录001.lean#L27) · [第 15 条 · 禁止行为](条文补录001.lean#L45) · [第 16 条 · 禁止行为](条文补录001.lean#L63) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L38) · [19](安阳市南海泉域水资源保护条例.lean#L26) · [第 20 条 · 罚款区间](数值规则.lean#L11) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 22 条 · 责任转致核对](条文补录3301.lean#L26) · [第 23 条 · 何时开始施行](条文补录001.lean#L80) |
| [安阳市卫河保护条例](原文/安阳市卫河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977) | 54 | [1](安阳市卫河保护条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 组织职责核对](条文补录2801.lean#L39) · [第 7 条 · 并列三项任务](条文补录1101.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L42) · [第 9 条 · 义务](行为规范001.lean#L46) · [第 10 条 · 层级履行核对](条文补录4701.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L50) · [第 12 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 13 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L54) · [16](安阳市卫河保护条例.lean#L25) · [第 17 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L58) · [第 19 条 · 并列行为核对](条文补录2301.lean#L26) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 21 条 · 阶段义务](条文补录501.lean#L41) · [第 22 条 · 层级履行核对](条文补录4701.lean#L28) · [第 23 条 · 明示途径核对](条文补录2701.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L62) · [第 25 条 · 义务](行为规范001.lean#L66) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 27 条 · 加强工作](条文补录1701.lean#L12) · [第 28 条 · 加强工作](条文补录1701.lean#L25) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 30 条 · 义务](行为规范001.lean#L70) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 33 条 · 加强工作](条文补录1701.lean#L38) · [第 34 条 · 条件义务](条文补录401.lean#L28) · [第 35 条 · 层级履行核对](条文补录4701.lean#L43) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 37 条 · 义务](行为规范001.lean#L74) · [第 38 条 · 义务](行为规范001.lean#L78) · [第 39 条 · 义务](行为规范001.lean#L82) · [第 40 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [41](安阳市卫河保护条例.lean#L39) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 47 条 · 义务](行为规范001.lean#L86) · [第 48 条 · 并列四项任务](条文补录1101.lean#L26) · [第 49 条 · 义务](行为规范001.lean#L90) · [第 50 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 51 条 · 法律法规转致](条文补录1001.lean#L26) · [第 52 条 · 罚款区间](数值规则.lean#L27) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 54 条 · 何时开始施行](条文补录14201.lean#L14) |
| [安阳市城市市容和环境卫生管理条例](原文/安阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 加强工作](条文补录1701.lean#L64) · [第 8 条 · 义务](行为规范001.lean#L97) · [第 9 条 · 办理管理主体](条文补录2201.lean#L25) · [第 10 条 · 分项义务](条文补录301.lean#L70) · [第 11 条 · 标准规范核对](条文补录1401.lean#L13) · [第 12 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 13 条 · 周期办理](条文补录1201.lean#L39) · [第 14 条 · 条件义务](条文补录401.lean#L41) · [第 15 条 · 并列三项任务](条文补录1101.lean#L39) · [第 16 条 · 禁止](行为规范001.lean#L101) · [第 17 条 · 任一情形](条文补录001.lean#L93) · [第 18 条 · 条件义务](条文补录401.lean#L54) · [第 19 条 · 两项禁止](条文补录601.lean#L14) · [第 20 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 22 条 · 禁止](行为规范001.lean#L105) · [第 23 条 · 加强工作](条文补录1701.lean#L77) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 25 条 · 及时办理](条文补录1201.lean#L52) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 27 条 · 分项义务](条文补录301.lean#L88) · [第 28 条 · 制定编制主体](条文补录2201.lean#L38) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L10) · [30](安阳市城市市容和环境卫生管理条例.lean#L11) · [第 31 条 · 禁止](行为规范001.lean#L109) · [第 32 条 · 义务](行为规范001.lean#L113) · [第 33 条 · 义务](行为规范001.lean#L117) · [第 34 条 · 并列公开核对](条文补录2301.lean#L40) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 36 条 · 普遍禁止](条文补录701.lean#L14) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 38 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 39 条 · 禁止行为](条文补录001.lean#L109) · [第 40 条 · 法律法规转致](条文补录1001.lean#L52) · [第 41 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 42 条 · 罚款区间](条文补录001.lean#L125) · [第 43 条 · 罚款区间](条文补录001.lean#L138) · [第 44 条 · 罚款区间](条文补录001.lean#L151) · [第 45 条 · 罚款区间](条文补录001.lean#L164) · [第 46 条 · 罚款区间](条文补录001.lean#L177) · [第 47 条 · 罚款区间](条文补录001.lean#L190) · [第 48 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 49 条 · 罚款区间](条文补录001.lean#L203) · [第 50 条 · 罚款区间](条文补录001.lean#L216) · [第 51 条 · 罚款区间](数值规则.lean#L43) · [第 52 条 · 罚款区间](条文补录001.lean#L229) · [第 53 条 · 罚款区间](条文补录001.lean#L242) · [第 54 条 · 罚款区间](条文补录001.lean#L255) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 56 条 · 何时开始施行](条文补录14201.lean#L28) |
| [安阳市城市更新条例](原文/安阳市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L106) · [3](安阳市城市更新条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L124) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L128) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L132) · [第 9 条 · 组织活动](条文补录1701.lean#L90) · [第 10 条 · 明确事项核对](条文补录3001.lean#L12) · [第 11 条 · 并列三项任务](条文补录1101.lean#L52) · [第 12 条 · 义务](行为规范001.lean#L136) · [第 13 条 · 并列公开核对](条文补录2301.lean#L54) · [第 14 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 16 条 · 清单权利适用](条文补录2001.lean#L13) · [第 17 条 · 清单义务适用](条文补录2001.lean#L27) · [第 18 条 · 清单义务适用](条文补录2001.lean#L41) · [19](安阳市城市更新条例.lean#L25) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L41) · [22](安阳市城市更新条例.lean#L41) · [第 23 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 25 条 · 条件义务](条文补录401.lean#L67) · [第 26 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 28 条 · 并列义务](条文补录401.lean#L80) · [第 29 条 · 鼓励事项](条文补录1501.lean#L12) · [第 30 条 · 条件许可行为](条文补录901.lean#L12) · [第 31 条 · 可选办理方式](条文补录3101.lean#L12) · [32](安阳市城市更新条例.lean#L55) · [第 33 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 34 条 · 标准规范核对](条文补录1401.lean#L26) · [第 35 条 · 制定编制主体](条文补录2201.lean#L51) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 37 条 · 分句条件义务](条文补录601.lean#L27) · [38](安阳市城市更新条例.lean#L71) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 40 条 · 法律法规转致](条文补录1001.lean#L78) · [第 41 条 · 何时开始施行](条文补录001.lean#L268) |
| [安阳市城市绿化条例](原文/安阳市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 9 条 · 义务](行为规范001.lean#L182) · [第 10 条 · 义务](行为规范001.lean#L186) · [第 11 条 · 阶段禁止](条文补录501.lean#L54) · [第 12 条 · 组织实施主体](条文补录2201.lean#L64) · [第 13 条 · 义务](行为规范001.lean#L190) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 15 条 · 数量下限](条文补录101.lean#L24) · [第 16 条 · 标准规范核对](条文补录1401.lean#L65) · [第 17 条 · 阶段义务](条文补录501.lean#L67) · [第 18 条 · 征求职责核对](条文补录2801.lean#L78) · [第 19 条 · 日数余量](条文补录001.lean#L312) · [第 20 条 · 办理程度核对](条文补录2501.lean#L65) · [21](安阳市城市绿化条例.lean#L11) · [第 22 条 · 条件义务](条文补录401.lean#L132) · [第 23 条 · 办理管理主体](条文补录2201.lean#L77) · [第 24 条 · 义务](行为规范001.lean#L194) · [第 25 条 · 数量下限](条文补录101.lean#L39) · [第 26 条 · 禁止](行为规范001.lean#L198) · [第 27 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 28 条 · 条件义务](条文补录401.lean#L145) · [第 29 条 · 工作日数余量](条文补录001.lean#L326) · [第 30 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 31 条 · 并列五项任务](条文补录1101.lean#L78) · [第 32 条 · 禁止行为](条文补录001.lean#L340) · [第 33 条 · 并列两项任务](条文补录1101.lean#L91) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 35 条 · 义务](行为规范001.lean#L202) · [第 36 条 · 义务](行为规范001.lean#L206) · [第 37 条 · 罚款区间](条文补录001.lean#L357) · [第 38 条 · 罚款区间](数值规则.lean#L73) · [第 39 条 · 罚款区间](条文补录001.lean#L374) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 41 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 42 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 43 条 · 何时开始施行](条文补录14201.lean#L42) |
| [安阳市城镇居民二次供水条例](原文/安阳市城镇居民二次供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域边界与适用事项比对](条文补录14814.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14809.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14815.lean#L28) · [第 5 条 · 指定主体实际经办的核对](条文补录14811.lean#L27) · [第 6 条 · 机构身份与应办事项记录](条文补录14812.lean#L28) · [第 7 条 · 机构身份与应办事项记录](条文补录14812.lean#L46) · [8](安阳市城镇居民二次供水条例.lean#L11) · [第 9 条 · 指定主体实际经办的核对](条文补录14811.lean#L44) · [第 10 条 · 适用语境与履行义务](条文补录14815.lean#L45) · [第 11 条 · 适用语境与履行义务](条文补录14815.lean#L62) · [第 12 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 13 条 · 转引依据与办理记录](条文补录14810.lean#L10) · [第 14 条 · 适用语境与履行义务](条文补录14815.lean#L79) · [第 15 条 · 指定主体实际经办的核对](条文补录14811.lean#L61) · [第 16 条 · 明示承办与办理环节](条文补录14802.lean#L10) · [17](安阳市城镇居民二次供水条例.lean#L74) · [第 18 条 · 义务](行为规范001.lean#L213) · [第 19 条 · 触发事实下的义务记录](条文补录14807.lean#L13) · [20](安阳市城镇居民二次供水条例.lean#L41) · [第 21 条 · 义务](行为规范001.lean#L217) · [第 22 条 · 适用语境与履行义务](条文补录14815.lean#L96) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 24 条 · 适用语境与禁止行为](条文补录14815.lean#L113) · [第 25 条 · 会同分工核对](条文补录4401.lean#L12) · [第 26 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 27 条 · 罚款区间](条文补录001.lean#L390) · [第 28 条 · 罚款区间](数值规则.lean#L91) · [第 29 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 30 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 31 条 · 处理依据转引核对](条文补录14805.lean#L11) · [第 32 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 33 条 · 何时开始施行](条文补录001.lean#L407) |
| [安阳市大气污染防治条例](原文/安阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L151) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 4 条 · 义务](行为规范001.lean#L224) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L228) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 8 条 · 公示公开要求](条文补录2401.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L232) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 11 条 · 义务](行为规范001.lean#L236) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L240) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 15 条 · 条件禁止](条文补录401.lean#L158) · [第 16 条 · 主体许可行为](条文补录901.lean#L25) · [第 17 条 · 并列两项任务](条文补录1101.lean#L104) · [第 18 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 21 条 · 义务](行为规范001.lean#L244) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [23](安阳市大气污染防治条例.lean#L11) · [第 24 条 · 加强工作](条文补录1701.lean#L129) · [第 25 条 · 分项义务](条文补录301.lean#L167) · [第 26 条 · 及时办理](条文补录1201.lean#L78) · [第 27 条 · 条件禁止](条文补录401.lean#L171) · [第 28 条 · 义务](行为规范001.lean#L248) · [第 29 条 · 会同办理](条文补录1201.lean#L91) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 31 条 · 鼓励事项](条文补录1501.lean#L26) · [第 32 条 · 组织活动](条文补录1701.lean#L142) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 36 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 37 条 · 普遍禁止](条文补录701.lean#L27) · [第 38 条 · 及时办理](条文补录1201.lean#L104) · [第 39 条 · 义务](行为规范001.lean#L252) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 41 条 · 义务](行为规范001.lean#L256) · [第 42 条 · 责任转致核对](条文补录3301.lean#L40) · [第 43 条 · 罚款区间](条文补录001.lean#L420) · [第 44 条 · 罚款区间](条文补录001.lean#L433) · [第 45 条 · 罚款区间](条文补录001.lean#L446) · [第 46 条 · 罚款区间](条文补录001.lean#L461) · [第 47 条 · 罚款区间](数值规则.lean#L107) · [第 48 条 · 罚款区间](条文补录001.lean#L474) · [第 49 条 · 罚款区间](条文补录001.lean#L487) · [第 50 条 · 罚款区间](条文补录001.lean#L500) · [第 51 条 · 罚款区间](条文补录001.lean#L514) · [第 52 条 · 倍数罚款](条文补录101.lean#L50) · [第 53 条 · 罚款区间](条文补录001.lean#L527) · [第 54 条 · 罚款区间](条文补录001.lean#L541) · [第 55 条 · 罚款区间](条文补录001.lean#L556) · [第 56 条 · 罚款区间](条文补录001.lean#L569) · [第 57 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 58 条 · 何时开始施行](条文补录14201.lean#L56) |
| [安阳市小型生产经营场所消防安全管理条例](原文/安阳市小型生产经营场所消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [2](安阳市小型生产经营场所消防安全管理条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 根据实际情况办理](条文补录1801.lean#L90) · [5](安阳市小型生产经营场所消防安全管理条例.lean#L37) · [6](安阳市小型生产经营场所消防安全管理条例.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L263) · [第 8 条 · 主体权利行使](条文补录901.lean#L38) · [第 9 条 · 逐项分工核对](条文补录4301.lean#L28) · [第 10 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 11 条 · 及时办理](条文补录1201.lean#L117) · [第 12 条 · 规定要求核对](条文补录1401.lean#L78) · [第 13 条 · 分句条件义务](条文补录601.lean#L118) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 分句条件义务](条文补录601.lean#L131) · [16](安阳市小型生产经营场所消防安全管理条例.lean#L70) · [17](安阳市小型生产经营场所消防安全管理条例.lean#L85) · [第 18 条 · 分项义务](条文补录301.lean#L190) · [第 19 条 · 禁止行为](条文补录001.lean#L582) · [20](安阳市小型生产经营场所消防安全管理条例.lean#L105) · [21](安阳市小型生产经营场所消防安全管理条例.lean#L123) · [第 22 条 · 及时办理](条文补录1201.lean#L130) · [第 23 条 · 制定文件](条文补录1601.lean#L90) · [第 24 条 · 义务](行为规范001.lean#L267) · [第 25 条 · 分句条件义务](条文补录601.lean#L144) · [第 26 条 · 分句条件义务](条文补录601.lean#L157) · [第 27 条 · 罚款区间](条文补录001.lean#L600) · [28](安阳市小型生产经营场所消防安全管理条例.lean#L141) · [第 29 条 · 罚款区间](数值规则.lean#L120) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 31 条 · 法律法规转致](条文补录1001.lean#L130) · [第 32 条 · 何时开始施行](条文补录001.lean#L613) |
| [安阳市政务服务条例](原文/安阳市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27) | 58 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L91) · [第 5 条 · 加强工作](条文补录1701.lean#L155) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [7](安阳市政务服务条例.lean#L78) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L289) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 12 条 · 条件义务](条文补录401.lean#L197) · [第 13 条 · 义务](行为规范001.lean#L293) · [第 14 条 · 义务](行为规范001.lean#L297) · [第 15 条 · 条件许可行为](条文补录901.lean#L51) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 17 条 · 禁止](行为规范001.lean#L301) · [第 18 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 19 条 · 公示公开要求](条文补录2401.lean#L24) · [第 20 条 · 义务](行为规范001.lean#L305) · [第 21 条 · 分句条件义务](条文补录601.lean#L170) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 23 条 · 两项禁止](条文补录601.lean#L183) · [第 24 条 · 公示公开要求](条文补录2401.lean#L37) · [第 25 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L309) · [第 27 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 28 条 · 层级履行核对](条文补录4701.lean#L88) · [第 29 条 · 完整前件与排除分支](条文补录14401.lean#L11) · [第 30 条 · 分句条件禁止](条文补录601.lean#L196) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 32 条 · 主体许可行为](条文补录901.lean#L64) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 36 条 · 条件义务](条文补录401.lean#L210) · [37](安阳市政务服务条例.lean#L11) · [第 38 条 · 分句条件义务](条文补录601.lean#L209) · [第 39 条 · 工作日数余量](条文补录001.lean#L639) · [第 40 条 · 数量上限](条文补录101.lean#L64) · [第 41 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 42 条 · 工作日数余量](条文补录001.lean#L652) · [第 43 条 · 加强工作](条文补录1701.lean#L168) · [44](安阳市政务服务条例.lean#L27) · [第 45 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 46 条 · 义务](行为规范001.lean#L313) · [第 47 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) · [第 48 条 · 列举事项的分项归属](条文补录14402.lean#L12) · [49](安阳市政务服务条例.lean#L44) · [第 50 条 · 条件义务](条文补录401.lean#L223) · [第 51 条 · 主体许可行为](条文补录901.lean#L77) · [第 52 条 · 工作日数余量](条文补录001.lean#L666) · [第 53 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 54 条 · 义务](行为规范001.lean#L317) · [第 55 条 · 法律法规转致](条文补录1001.lean#L169) · [第 56 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 57 条 · 罚款区间](数值规则.lean#L133) · [第 58 条 · 何时开始施行](条文补录001.lean#L680) |
| [安阳市文明行为促进条例](原文/安阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L238) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 8 条 · 办理程度核对](条文补录2501.lean#L91) · [第 9 条 · 鼓励事项](条文补录1501.lean#L54) · [第 10 条 · 义务](行为规范001.lean#L324) · [第 11 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 13 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 14 条 · 逐项履行和适用性核对](条文补录7901.lean#L37) · [第 15 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 16 条 · 首项核对列明范围](条文补录17501.lean#L33) · [17](安阳市文明行为促进条例.lean#L11) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 23 条 · 义务](行为规范001.lean#L328) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 25 条 · 责任转致核对](条文补录3301.lean#L54) · [第 26 条 · 罚款区间](数值规则.lean#L147) · [第 27 条 · 罚款区间](条文补录001.lean#L693) · [第 28 条 · 罚款区间](条文补录001.lean#L706) · [第 29 条 · 罚款区间](条文补录001.lean#L719) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 32 条 · 何时开始施行](条文补录14201.lean#L70) |
| [安阳市林州红旗渠保护条例](原文/安阳市林州红旗渠保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 4 条 · 并列原则核对](条文补录1401.lean#L104) · [第 5 条 · 义务](行为规范001.lean#L335) · [第 6 条 · 义务](行为规范001.lean#L339) · [第 7 条 · 义务](行为规范001.lean#L343) · [第 8 条 · 直接负责事项](条文补录801.lean#L146) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 11 条 · 普遍禁止](条文补录701.lean#L79) · [第 12 条 · 规划方案核对](条文补录1401.lean#L117) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [14](安阳市林州红旗渠保护条例.lean#L11) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 16 条 · 禁止行为与对象同案核对](条文补录7601.lean#L124) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 19 条 · 禁止行为](条文补录001.lean#L733) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 21 条 · 并列行为核对](条文补录2301.lean#L68) · [第 22 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 23 条 · 罚款区间](条文补录001.lean#L755) · [第 24 条 · 罚款区间](数值规则.lean#L160) · [第 25 条 · 罚款区间](条文补录001.lean#L768) · [第 26 条 · 罚款区间](条文补录001.lean#L781) · [第 27 条 · 罚款区间](条文补录001.lean#L794) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 29 条 · 责任转致核对](条文补录3301.lean#L68) · [第 30 条 · 何时开始施行](条文补录14201.lean#L84) |
| [安阳市海绵城市建设管理条例](原文/安阳市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465) | 25 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L254) · [3](安阳市海绵城市建设管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L181) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 并列两项任务](条文补录1101.lean#L156) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 8 条 · 阶段义务](条文补录501.lean#L80) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 11 条 · 分句条件义务](条文补录601.lean#L235) · [第 12 条 · 并列两项任务](条文补录1101.lean#L169) · [第 13 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 14 条 · 分句条件义务](条文补录601.lean#L248) · [第 15 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 16 条 · 职责分工事项](条文补录801.lean#L176) · [17](安阳市海绵城市建设管理条例.lean#L25) · [18](安阳市海绵城市建设管理条例.lean#L42) · [第 19 条 · 并列行为核对](条文补录2301.lean#L82) · [第 20 条 · 禁止](行为规范001.lean#L350) · [第 21 条 · 责令事项核对](条文补录2601.lean#L26) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 23 条 · 法律法规转致](条文补录1001.lean#L234) · [第 24 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 25 条 · 何时开始施行](条文补录001.lean#L812) |
| [安阳市社会治理促进条例](原文/安阳市社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L454) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 并列两项任务](条文补录1101.lean#L208) · [第 5 条 · 并列行为核对](条文补录2301.lean#L110) · [6](安阳市社会治理促进条例.lean#L11) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 8 条 · 并列三项任务](条文补录1101.lean#L221) · [第 9 条 · 办理程度核对](条文补录2501.lean#L104) · [第 10 条 · 义务](行为规范001.lean#L364) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 12 条 · 并列两项任务](条文补录1101.lean#L234) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 14 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 15 条 · 会同办理](条文补录1201.lean#L182) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 17 条 · 并列义务](条文补录401.lean#L249) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 20 条 · 并列五项任务](条文补录1101.lean#L247) · [第 21 条 · 层级履行核对](条文补录4701.lean#L103) · [第 22 条 · 职责分工事项](条文补录801.lean#L206) · [第 23 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 24 条 · 义务](行为规范001.lean#L368) · [第 25 条 · 分句条件义务](条文补录601.lean#L261) · [第 26 条 · 及时办理](条文补录1201.lean#L195) · [第 27 条 · 并列两项任务](条文补录1101.lean#L260) · [第 28 条 · 分句条件义务](条文补录601.lean#L274) · [第 29 条 · 会同办理](条文补录1201.lean#L208) · [第 30 条 · 义务](行为规范001.lean#L372) · [第 31 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 32 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 34 条 · 何时开始施行](条文补录001.lean#L852) |
| [安阳市城市管理综合执法条例](原文/安阳市城市管理综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 并列义务](条文补录401.lean#L93) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 义务](行为规范001.lean#L143) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 9 条 · 依法办理主体核对](条文补录14808.lean#L12) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 11 条 · 条件义务](条文补录401.lean#L106) · [第 12 条 · 分句条件义务](条文补录601.lean#L40) · [第 13 条 · 直接负责事项](条文补录801.lean#L71) · [第 14 条 · 直接负责事项](条文补录801.lean#L86) · [第 15 条 · 义务](行为规范001.lean#L147) · [第 16 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 17 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 18 条 · 数量下限](条文补录101.lean#L13) · [第 19 条 · 义务](行为规范001.lean#L151) · [第 20 条 · 义务](行为规范001.lean#L155) · [第 21 条 · 两项禁止](条文补录601.lean#L53) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 23 条 · 期限余量](数值规则.lean#L56) · [第 24 条 · 分句条件义务](条文补录601.lean#L66) · [第 25 条 · 义务](行为规范001.lean#L159) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 27 条 · 分句条件义务](条文补录601.lean#L92) · [第 28 条 · 条件义务](条文补录401.lean#L119) · [第 29 条 · 列举情形之一](条文补录301.lean#L132) · [第 30 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [第 31 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 32 条 · 两项禁止](条文补录601.lean#L105) · [第 33 条 · 并列两项任务](条文补录1101.lean#L65) · [第 34 条 · 义务](行为规范001.lean#L163) · [第 35 条 · 工作日数余量](条文补录001.lean#L281) · [第 36 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 38 条 · 层级履行核对](条文补录4701.lean#L58) · [第 39 条 · 义务](行为规范001.lean#L167) · [第 40 条 · 义务](行为规范001.lean#L171) · [第 41 条 · 及时办理](条文补录1201.lean#L65) · [第 42 条 · 义务](行为规范001.lean#L175) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 45 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 46 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 47 条 · 何时开始施行](条文补录001.lean#L299) |
| [安阳市居家社区养老服务促进条例](原文/安阳市居家社区养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L211) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 村居委员会职责](条文补录701.lean#L40) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 8 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 9 条 · 各级职责](条文补录701.lean#L53) · [第 10 条 · 行动优先性核对](条文补录2501.lean#L78) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 12 条 · 并列两项任务](条文补录1101.lean#L117) · [第 13 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 14 条 · 义务](行为规范001.lean#L274) · [第 15 条 · 层级履行核对](条文补录4701.lean#L73) · [第 16 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 20 条 · 村居委员会职责](条文补录701.lean#L66) · [第 21 条 · 义务](行为规范001.lean#L278) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 24 条 · 义务](行为规范001.lean#L282) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 26 条 · 并列义务](条文补录401.lean#L184) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 30 条 · 并列四项任务](条文补录1101.lean#L130) · [第 31 条 · 并列两项任务](条文补录1101.lean#L143) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 33 条 · 法律法规转致](条文补录1001.lean#L156) · [第 34 条 · 何时开始施行](条文补录001.lean#L626) |
| [安阳市燃气管理条例](原文/安阳市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L272) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 并列两项任务](条文补录1101.lean#L182) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 8 条 · 条件义务](条文补录401.lean#L236) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 10 条 · 并列行为核对](条文补录2301.lean#L96) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 12 条 · 并列两项任务](条文补录1101.lean#L195) · [第 13 条 · 分项义务](条文补录301.lean#L290) · [第 14 条 · 分项义务](条文补录301.lean#L312) · [第 15 条 · 分项义务](条文补录301.lean#L331) · [第 16 条 · 分项义务](条文补录301.lean#L353) · [第 17 条 · 分项义务](条文补录301.lean#L372) · [第 18 条 · 分项义务](条文补录301.lean#L390) · [第 19 条 · 分项义务](条文补录301.lean#L409) · [第 20 条 · 分项禁止](条文补录301.lean#L430) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 22 条 · 条件许可行为](条文补录901.lean#L90) · [第 23 条 · 阶段义务](条文补录501.lean#L93) · [第 24 条 · 义务](行为规范001.lean#L357) · [第 25 条 · 阶段义务](条文补录501.lean#L106) · [第 26 条 · 清单禁止适用](条文补录2001.lean#L55) · [第 27 条 · 会同办理](条文补录1201.lean#L156) · [第 28 条 · 日数余量](条文补录001.lean#L825) · [第 29 条 · 罚款区间](数值规则.lean#L173) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 31 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 32 条 · 何时开始施行](条文补录001.lean#L839) |
| [安阳市餐厨垃圾管理条例](原文/安阳市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 6 条 · 直接负责事项](条文补录801.lean#L221) · [第 7 条 · 加强工作](条文补录1701.lean#L194) · [第 8 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 9 条 · 义务](行为规范001.lean#L379) · [第 10 条 · 义务](行为规范001.lean#L383) · [第 11 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 12 条 · 条件禁止](条文补录401.lean#L262) · [第 13 条 · 分项义务](条文补录301.lean#L472) · [第 14 条 · 分项义务](条文补录301.lean#L493) · [第 15 条 · 分项义务](条文补录301.lean#L516) · [第 16 条 · 禁止行为](条文补录001.lean#L865) · [第 17 条 · 提前量](条文补录101.lean#L77) · [第 18 条 · 义务](行为规范001.lean#L387) · [第 19 条 · 义务与禁止](条文补录601.lean#L287) · [第 20 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L12) · [第 21 条 · 罚款区间](条文补录001.lean#L883) · [第 22 条 · 罚款区间](条文补录001.lean#L896) · [第 23 条 · 罚款区间](条文补录001.lean#L909) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 25 条 · 法律法规转致](条文补录1001.lean#L286) · [26](施行日期.lean#L1) |
