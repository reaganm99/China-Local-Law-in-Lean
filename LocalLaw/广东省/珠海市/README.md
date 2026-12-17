# 珠海市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 18 件**　共归档 18 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 684 / 684 个可计条号，其中 667 条涉及具体规则，另有 17 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [珠海市制定法规条例](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e)

索引公布日 2024-08-02，施行日 2024-08-02。

> 第六十一条　列入常务委员会会议议程的法规解释案，由法制委员会向全体会议作法规解释说明，由全体会议或者分组会议对法规解释草案进行审议。

[第 61 条 · 列入议程的法规解释案的说明与审议 · 查看 Lean 形式化](珠海市制定法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入议程的法规解释案的说明与审议。法规解释案列入常委会会议议程后，法制委员会向全体会议作说明，全体会议或者分组会议审议解释草案。 -/
inductive InterpretationMeeting where
  | plenary | group | other
  deriving DecidableEq

def followsInterpretationProcedure (onAgenda explainedByLawCommittee : Bool)
    (explanationAudience reviewMeeting : InterpretationMeeting) : Bool :=
  !onAgenda ||
    (explainedByLawCommittee && decide (explanationAudience = .plenary) &&
      (decide (reviewMeeting = .plenary) || decide (reviewMeeting = .group)))

theorem groupReviewSufficesWithExplanation :
    followsInterpretationProcedure true true .plenary .group = true := by decide

example : followsInterpretationProcedure true true .plenary .plenary = true := by decide
example : followsInterpretationProcedure true true .group .plenary = false := by decide
example : followsInterpretationProcedure true true .plenary .other = false := by decide
```

</details>

### [珠海市前山河流域协同保护规定](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7)

索引公布日 2024-12-01，施行日 2025-01-01。

> 第一条　前山河流经珠海市和中山市，为了加强前山河流域的跨区域协同保护，保护水资源，防治水污染，改善水生态，保障水安全，促进生态文明建设和经济社会可持续发展，根据有关法律、法规，结合本市实际，制定本规定。

[第 1 条 · 立法目的中的跨区域协同保护 · 查看 Lean 形式化](珠海市前山河流域协同保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的跨区域协同保护。将前山河流域作为跨区域协同保护的对象 -/
def qianshanBasinWithinPurposeRule (isQianshanBasin isCrossRegional : Bool) : Bool :=
  isQianshanBasin && isCrossRegional
theorem qianshanBasinWithinPurpose : qianshanBasinWithinPurposeRule true true = true := by decide
example : qianshanBasinWithinPurposeRule true true = true := by decide
example : qianshanBasinWithinPurposeRule false true = false := by decide
```

</details>

### [珠海市商品交易市场管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6)

索引公布日 2004-08-10，施行日 2004-09-01。

> 第二十七条　除国家法律、法规规定的主管部门批准的经营者外，其他经营者不得经营下列商品：
> （一）管制刀具和爆破器材；
> （二）易燃、易爆、剧毒及其他化学危险品；
> （三）麻醉药品、精神药品、毒性药品和放射性药品；
> （四）金、银、文物和有价证券；
> （五）法律、法规限制上市交易的其他商品。

[第 27 条 · 第四项列举商品的经营限制 · 查看 Lean 形式化](珠海市商品交易市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项列举商品的经营限制。经营金、银、文物、有价证券的经营者，须经国家法律、法规规定的主管部门批准。 -/
inductive TradeItem where
  | gold | silver | culturalRelic | security | outsideFourthItem
  deriving DecidableEq

def meetsFourthItemRestriction (item : TradeItem) (approved : Bool) : Bool :=
  decide (item = .outsideFourthItem) || approved

theorem unapprovedListedTradeFails (item : TradeItem)
    (listed : item ≠ .outsideFourthItem) :
    meetsFourthItemRestriction item false = false := by
  simp [meetsFourthItemRestriction, listed]

example : meetsFourthItemRestriction .gold true = true := by decide
example : meetsFourthItemRestriction .culturalRelic false = false := by decide
example : meetsFourthItemRestriction .outsideFourthItem false = true := by decide
```

</details>

> 第三十条　公安、税务、食品卫生、畜牧兽医等行政部门可以根据需要，在市场内设置专门机构或者派驻专职人员分别负责市场的治安、税收、食品卫生监督管理和畜禽、肉类检疫检验工作。

[第 30 条 · 税务部门的市场税收行政安排 · 查看 Lean 形式化](珠海市商品交易市场管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 税务部门的市场税收行政安排。税务部门可以根据需要，在市场内设置专门机构或者派驻专职人员负责市场税收工作。 -/
inductive TaxArrangement where
  | dedicatedOffice | fullTimeStaff | partTimeStaff

def taxArrangementWithinArticle (needed : Bool) (arrangement : TaxArrangement) : Bool :=
  match arrangement with
  | .dedicatedOffice | .fullTimeStaff => needed
  | .partTimeStaff => false

theorem taxOptionsAvailableWhenNeeded :
    taxArrangementWithinArticle true .dedicatedOffice = true ∧
    taxArrangementWithinArticle true .fullTimeStaff = true := by decide

example : taxArrangementWithinArticle true .fullTimeStaff = true := by decide
example : taxArrangementWithinArticle false .dedicatedOffice = false := by decide
example : taxArrangementWithinArticle true .partTimeStaff = false := by decide
```

</details>

### [珠海市固体废物污染防治区域协同规定](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd94ce60d3355)

索引公布日 2025-12-08，施行日 2026-01-01。

> 第五条　市人民政府应当会同中山市、江门市人民政府建立工作协调机制，并就下列事项开展协商研究：
> （一）交流、研判固体废物污染防治形势、成效和问题；
> （二）固体废物跨区域集中处置协作事项；
> （三）联合打击跨市非法转移、倾倒、处置固体废物有关事项；
> （四）固体废物跨区域污染环境案件联合办理事项；
> （五）固体废物突发生态环境事件应急处置协作事项；
> （六）其他需要协商研究的事项。
> 工作协调会议实行轮值制度，每年召开一次。遇有特殊情况，应当及时召开。
> 日常协调工作由市生态环境主管部门负责。

[第 5 条 · 仅核对第二款的轮值、年度例会及特殊情况的及时召开。年度例会单独计数，特殊情况及是否及时由外部核实，不推断必须另开一次 · 查看 Lean 形式化](珠海市固体废物污染防治区域协同规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅核对第二款的轮值、年度例会及特殊情况的及时召开。年度例会单独计数，特殊情况及是否及时由外部核实，不推断必须另开一次。会议实行轮值，每年召开一次，遇有特殊情况应及时召开。 -/
def coordinationMeetings (rotates : Bool) (annual : Nat) (special timely : Bool) : Prop :=
  rotates = true ∧ annual = 1 ∧ (special = true → timely = true)

theorem specialMeetingDuty (r : Bool) (n : Nat) (t : Bool) :
    coordinationMeetings r n true t ↔ r = true ∧ n = 1 ∧ t = true := by
  simp [coordinationMeetings]

example : coordinationMeetings true 1 false false := by simp [coordinationMeetings]
example : coordinationMeetings true 1 true true := by simp [coordinationMeetings]
example : ¬ coordinationMeetings true 1 true false := by simp [coordinationMeetings]
example : ¬ coordinationMeetings true 0 false true := by simp [coordinationMeetings]
example : ¬ coordinationMeetings false 1 true true := by simp [coordinationMeetings]
```

</details>

> 第六条　市生态环境、发展改革、教育、科技、工业和信息化、公安、自然资源、住房城乡建设、交通运输、水务、农业农村、商务、卫生健康、应急管理、市场监管、城市管理综合执法等主管部门以及海事管理机构，在各自职责范围内做好固体废物污染防治的有关工作，加强与中山市、江门市对口部门的工作协同。

[第 6 条 · 全条 · 查看 Lean 形式化](珠海市固体废物污染防治区域协同规定.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。市有关主管部门和海事管理机构在本职范围内负责相关防治，并加强与中山和江门对口部门协同 -/
inductive CoordinatingCity where
  | zhongshan | jiangmen | other
  deriving DecidableEq

inductive ResponsibleAgency where
  | relevantMunicipalDepartment | maritimeAdministration | other
  deriving DecidableEq

def preventionDuty (agency : ResponsibleAgency) (withinRemit : Bool) : Bool :=
  (agency == .relevantMunicipalDepartment || agency == .maritimeAdministration) && withinRemit

def strengthenCoordination (agency : ResponsibleAgency) (withinRemit : Bool)
    (city : CoordinatingCity) (counterpartDepartment : Bool) : Bool :=
  preventionDuty agency withinRemit && counterpartDepartment &&
    (city == .zhongshan || city == .jiangmen)

theorem maritimeAgencyCoordinatesWithBothCities :
    strengthenCoordination .maritimeAdministration true .zhongshan true = true ∧
    strengthenCoordination .maritimeAdministration true .jiangmen true = true := ⟨rfl, rfl⟩

example : preventionDuty .relevantMunicipalDepartment true = true := rfl
example : strengthenCoordination .maritimeAdministration false .jiangmen true = false := rfl
```

</details>

> 第七条　本市在编制有关专项规划时，涉及与中山市、江门市市际交界地区固体废物环境治理基础设施建设的，应当加强与中山市、江门市的沟通和协商。

[第 7 条 · 专项规划协商 · 查看 Lean 形式化](珠海市固体废物污染防治区域协同规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划协商。本市编制专项规划且涉及市际交界地区固体废物环境治理基础设施建设时，加强与中山市、江门市沟通协商。 -/
def needsConsultation (draftsSpecialPlan concernsBorderFacility : Bool) : Bool :=
  draftsSpecialPlan && concernsBorderFacility

theorem consultation_requires_both (plan facility : Bool) :
    needsConsultation plan facility = true ↔ plan = true ∧ facility = true := by
  cases plan <;> cases facility <;> decide

example : needsConsultation true true = true := by decide
example : needsConsultation true false = false := by decide
```

</details>

> 第十八条　本规定自2026年1月1日起施行。

[第 18 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [珠海市地下管线管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9)

索引公布日 2009-05-12。

> 第二条　本市行政区域内地下管线的规划、建设、维护和信息档案等管理活动，适用本条例，但海域的地下管线除外。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](珠海市地下管线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。本市行政区域内的地下管线管理适用条例，海域地下管线除外 -/
def localNonMarinePipelineCoveredRule (inCity isMarine isPipelineManagement : Bool) : Bool :=
  inCity && !isMarine && isPipelineManagement
theorem localNonMarinePipelineCovered : localNonMarinePipelineCoveredRule true false true = true := by decide
example : localNonMarinePipelineCoveredRule true false true = true := by decide
example : localNonMarinePipelineCoveredRule true true true = false := by decide
```

</details>

> 第三条　本条例所称地下管线，是指建设于地下的给水、排水、燃气、燃油、热力、电力、通信、照明、工业、有线电视、公共监控视频等的管线及其附属设施。

[第 3 条 · 给水管线及附属设施 · 查看 Lean 形式化](珠海市地下管线管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 给水管线及附属设施。地下给水管线及其相关附属设施属于条文所列的地下管线范畴 -/
def undergroundWaterLineIncludedRule (isUndergroundWaterLine isAccessoryToSuchLine : Bool) : Bool :=
  isUndergroundWaterLine || isAccessoryToSuchLine
theorem undergroundWaterLineIncluded : undergroundWaterLineIncludedRule false true = true := by decide
example : undergroundWaterLineIncludedRule false true = true := by decide
example : undergroundWaterLineIncludedRule false false = false := by decide
```

</details>

> 第二十一条　地下管线工程的勘察、测绘、设计、施工和监理单位，应当具有相应的资质等级。
> 地下管线工程勘察、测绘、设计单位应当按照国家与地方的技术规范要求进行地下管线的勘察、测绘、设计，并参与地下管线工程验收工作。
> 地下管线工程施工单位应当严格按照经审查通过的施工图、批准的时间以及有关技术规范和操作规程进行施工，设置管线标志，并提供合格的管线竣工图。
> 地下管线工程监理单位应当对地下管线隐蔽工程进行监理，并做好管位的监理记录。

[第 21 条 · 勘察、测绘、设计单位的验收参与 · 查看 Lean 形式化](珠海市地下管线管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 勘察、测绘、设计单位的验收参与。承担勘察、测绘或设计工作的单位应当参与验收 -/
def surveyOrDesignMustJoinAcceptanceRule (surveys maps designs : Bool) : Bool :=
  surveys || maps || designs
theorem surveyOrDesignMustJoinAcceptance : surveyOrDesignMustJoinAcceptanceRule false true false = true := by decide
example : surveyOrDesignMustJoinAcceptanceRule false true false = true := by decide
example : surveyOrDesignMustJoinAcceptanceRule false false false = false := by decide
```

</details>

> 第二十五条　地下管线工程需临时使用土地或者拆迁房屋的，管线建设单位应当按照法律、法规的有关规定办理审批手续。涉及绿化、消防、军用设施、轨道交通、测量标志、航道、河道、桥梁、文物等方面的，管线建设单位应当征求相关管理部门的意见或者按照有关规定办理审批手续。

[第 25 条 · 临时用地和房屋拆迁审批 · 查看 Lean 形式化](珠海市地下管线管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时用地和房屋拆迁审批。需要临时用地或拆迁房屋的，由管线建设单位办理审批 -/
def temporaryLandOrDemolitionNeedsApprovalRule (temporaryLand demolishesHousing : Bool) : Bool :=
  temporaryLand || demolishesHousing
theorem temporaryLandOrDemolitionNeedsApproval : temporaryLandOrDemolitionNeedsApprovalRule false true = true := by decide
example : temporaryLandOrDemolitionNeedsApprovalRule false true = true := by decide
example : temporaryLandOrDemolitionNeedsApprovalRule false false = false := by decide
```

</details>

> 第三十三条　地下管线发生故障需要挖掘道路进行紧急抢修的，管线产权、管理单位可先行施工，做好记录，同时向市市政主管部门或者公路管理机构和公安机关交通管理部门报告，并在二十四小时内补办批准手续。如遇节假日，补办手续可顺延至下一个工作日。

[第 33 条 · 紧急抢修后补办批准手续的期限 · 查看 Lean 形式化](珠海市地下管线管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 紧急抢修后补办批准手续的期限。通常二十四小时内补办，遇节假日可顺延至下一个工作日 -/
def holidayAllowsNextWorkdayApprovalRule (hoursElapsed : Nat) (holiday byNextWorkday : Bool) : Bool :=
  decide (hoursElapsed ≤ 24) || (holiday && byNextWorkday)
theorem holidayAllowsNextWorkdayApproval : holidayAllowsNextWorkdayApprovalRule 30 true true = true := by decide
example : holidayAllowsNextWorkdayApprovalRule 30 true true = true := by decide
example : holidayAllowsNextWorkdayApprovalRule 30 false true = false := by decide
```

</details>

### [珠海市大型群众性活动安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215)

索引公布日 2007-12-28。

> 第二十五条　公安机关根据公共安全的需要，可以对进入大型活动场所的车辆、人员及其携带的物品进行安全检查。
> 公安机关安全检查人员，不得从事与安全检查无关的活动，不得实施侵犯受检查人合法权益的行为。

[第 25 条 · 检查权限与行为边界 · 查看 Lean 形式化](珠海市大型群众性活动安全管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检查权限与行为边界。公安机关可依公共安全需要检查进入大型活动场所的人、车及携带物；检查人员不得从事无关活动或侵犯合法权益。 -/
def eventInspectionAuthority (publicSecurityNeed enteringVenue coveredTarget : Bool) : Bool :=
  publicSecurityNeed && enteringVenue && coveredTarget
def eventInspectionConduct (publicSecurityNeed enteringVenue coveredTarget unrelatedActivity
    infringesRights : Bool) : Bool :=
  eventInspectionAuthority publicSecurityNeed enteringVenue coveredTarget &&
    !unrelatedActivity && !infringesRights
theorem lawfulEventInspectionIff (publicSecurityNeed enteringVenue coveredTarget : Bool) :
    eventInspectionConduct publicSecurityNeed enteringVenue coveredTarget false false = true ↔
    publicSecurityNeed = true ∧ enteringVenue = true ∧ coveredTarget = true := by
  simp [eventInspectionConduct, eventInspectionAuthority, Bool.and_eq_true, and_assoc]
example : eventInspectionConduct true true true false false = true := by decide
example : eventInspectionConduct true true true false true = false := by decide
```

</details>

> 第三十二条　本条例所称参加活动人数中的以上包含本数。

[第 32 条 · 参加活动人数用语 · 查看 Lean 形式化](珠海市大型群众性活动安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参加活动人数用语。就参加活动人数而言，人数达到所规定的本数，满足“以上”的人数条件。 -/
def atLeastAttendance (threshold attendance : Nat) : Bool :=
  decide (threshold ≤ attendance)

theorem attendanceThresholdIncludesEquality (threshold : Nat) :
    atLeastAttendance threshold threshold = true := by
  simp [atLeastAttendance]

example : atLeastAttendance 1000 1000 = true := by decide
example : atLeastAttendance 1000 999 = false := by decide
```

</details>

### [珠海市妇女权益保障条例](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b)

索引公布日 2021-12-08，施行日 2021-12-08。

> 第十条　  各级人民代表大会的代表中，应当有适当数量的妇女代表。市人民代表大会的代表候选人中妇女的比例应当占百分之三十以上。

[第 10 条 · 市人大代表候选人 · 查看 Lean 形式化](珠海市妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大代表候选人。妇女比例至少百分之三十，且候选人总数为正。 -/
def womenCandidateQuota (women total : Nat) : Prop :=
  0 < total ∧ 3 * total ≤ 10 * women

theorem womenQuotaAtBoundary (women total : Nat)
    (positive : 0 < total) (boundary : 3 * total = 10 * women) :
    womenCandidateQuota women total :=
  ⟨positive, Nat.le_of_eq boundary⟩

example : womenCandidateQuota 3 10 := by
  unfold womenCandidateQuota
  decide

example : ¬ womenCandidateQuota 2 10 := by
  unfold womenCandidateQuota
  decide
```

</details>

> 第二十三条　  公共场所的公共厕所以及公共设施新建、改建厕所的，应当增加女厕的建筑面积和厕位数量。女性厕位的数量应当不低于男性厕位数量的一点五倍。

[第 23 条 · 公共厕所及公共设施厕所的新建或改建 · 查看 Lean 形式化](珠海市妇女权益保障条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共厕所及公共设施厕所的新建或改建。适用项目的女性厕位至少为男性厕位的一点五倍。 -/
def toiletQuota (coveredProject : Bool) (women men : Nat) : Prop :=
  coveredProject = true → 3 * men ≤ 2 * women

theorem toiletQuotaBelowThreshold (women men : Nat)
    (below : 2 * women < 3 * men) : ¬ toiletQuota true women men := by
  intro meetsQuota
  exact (Nat.not_le_of_gt below) (meetsQuota rfl)

example : toiletQuota true 6 4 := by
  unfold toiletQuota
  decide

example : ¬ toiletQuota true 5 4 := by
  unfold toiletQuota
  decide
```

</details>

### [珠海市律师执业保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c)

索引公布日 2003-12-01。

> 第六条　律师有依法参与管理国家和社会事务的权利，为地方立法、政府决策和社会事务的管理提出意见和建议。

[第 6 条 · 地方治理建议 · 查看 Lean 形式化](珠海市律师执业保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方治理建议。律师可依法为地方立法、政府决策或社会事务管理提出建议。 -/
def mayAdvise (lawyer lawful legislation governmentDecision socialManagement : Bool) : Bool :=
  lawyer && lawful && (legislation || governmentDecision || socialManagement)

theorem lawyerMayAdviseOnLegislation (governmentDecision socialManagement : Bool) :
    mayAdvise true true true governmentDecision socialManagement = true := rfl

example : mayAdvise true true false false true = true := rfl
example : mayAdvise true true false false false = false := rfl
```

</details>

> 第十条　律师办理诉讼、仲裁代理或者非诉讼业务，可以向工商、公安、国土、建设、税务、海关、劳动和社会保障、卫生、技术监督等部门以及房产、车辆等管理单位调查与所承办业务有关的情况，查阅、摘抄、复制与所承办业务有关的材料，有关单位和经办人员应当给予配合和协助，但涉及法律、法规、规章规定的个人隐私、商业秘密、国家秘密、国家安全等不宜公开的材料除外。对获取的材料，律师不得在该委托业务之外使用。
> 律师要求确认所复制的材料来源的，有关单位应当予以确认。

[第 10 条 · 材料调查与用途 · 查看 Lean 形式化](珠海市律师执业保障条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 材料调查与用途。承办业务范围内的调查和资料请求触发协助义务，但依法不宜公开的材料除外。获取的材料不得在该委托之外使用。 -/
def mustAssist (coveredBusiness relevant legallyNonpublic : Bool) : Bool :=
  coveredBusiness && relevant && !legallyNonpublic

def outsideMandateProhibited (obtainedForCase withinEntrustment : Bool) : Bool :=
  obtainedForCase && !withinEntrustment

theorem restrictedMaterialExcluded : mustAssist true true true = false := rfl

example : mustAssist true true false = true := rfl
example : outsideMandateProhibited true false = true := rfl
example : outsideMandateProhibited true true = false := rfl
```

</details>

> 第十一条　律师向有关单位调查时只需出示下列证件：
> （一）授权委托书；
> （二）律师执业证书；
> （三）律师事务所介绍信。

[第 11 条 · 调查证件 · 查看 Lean 形式化](珠海市律师执业保障条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查证件。证件须包括授权委托书、律师执业证书及律师事务所介绍信。 -/
def investigationDocuments (authorization license introduction : Bool) : Bool :=
  authorization && license && introduction

theorem missingIntroductionFails (authorization license : Bool) :
    investigationDocuments authorization license false = false := by
  simp [investigationDocuments]

example : investigationDocuments true true true = true := rfl
example : investigationDocuments true false true = false := rfl
```

</details>

> 第十二条　律师在刑事案件犯罪嫌疑人被侦查机关讯问后或者采取强制措施之日起，可以接受犯罪嫌疑人的聘请，为其提供法律咨询，代理申诉、控告，为被逮捕的犯罪嫌疑人申请取保候审。

[第 12 条 · 全条 · 查看 Lean 形式化](珠海市律师执业保障条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。刑事案件中，嫌疑人经讯问后或自采取强制措施之日起可聘请律师，服务包括法律咨询、代理申诉控告及为已被逮捕的嫌疑人申保 -/
inductive CriminalLegalService where
  | consultation | complaintRepresentation | accusationRepresentation | bailApplication
  deriving DecidableEq

def criminalRetainerAllowed (criminalCase alreadyInterrogated
    coerciveMeasureInEffectByDate : Bool) : Bool :=
  criminalCase && (alreadyInterrogated || coerciveMeasureInEffectByDate)

def serviceUnderArticle12 (criminalCase alreadyInterrogated
    coerciveMeasureInEffectByDate suspectArrested : Bool) (service : CriminalLegalService) :
    Bool :=
  criminalRetainerAllowed criminalCase alreadyInterrogated coerciveMeasureInEffectByDate &&
    (service != .bailApplication || suspectArrested)

theorem bailApplicationRequiresArrest (criminal interrogated coercive : Bool) :
    serviceUnderArticle12 criminal interrogated coercive false .bailApplication = false := by
  simp [serviceUnderArticle12]

example : serviceUnderArticle12 true false true true .bailApplication = true := rfl
example : serviceUnderArticle12 true false false false .consultation = false := rfl
```

</details>

> 第十三条　对侦查阶段已办理委托手续的案件，受委托律师可以向犯罪嫌疑人提供法律咨询，包括解释、说明刑事诉讼法律及刑事法律的有关规定；附带民事诉讼的，解释、说明民事诉讼法律及民事法律的有关规定。

[第 13 条 · 全条 · 查看 Lean 形式化](珠海市律师执业保障条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。侦查阶段已经办理委托手续时律师可提供法律咨询，说明刑事诉讼法和刑事法律，附带民事诉讼时还可说明民事诉讼法和民事法律 -/
inductive ConsultationSubject where
  | criminalProcedure | criminalLaw | civilProcedure | civilLaw
  deriving DecidableEq

def consultationUnderArticle13 (investigation engaged ancillaryCivilAction : Bool)
    (subject : ConsultationSubject) : Bool :=
  investigation && engaged && (match subject with
    | .criminalProcedure | .criminalLaw => true
    | .civilProcedure | .civilLaw => ancillaryCivilAction)

theorem criminalConsultationAvailableWithoutCivilClaim :
    consultationUnderArticle13 true true false .criminalLaw = true := rfl

example : consultationUnderArticle13 true true true .civilProcedure = true := rfl
example : consultationUnderArticle13 true true false .civilLaw = false := rfl
```

</details>

> 第十四条　侦查阶段已办理委托手续的案件，受委托律师可以向犯罪嫌疑人了解案件情况，包括犯罪嫌疑人的基本情况，犯罪嫌疑人是否实施或者参与以及怎样实施或者参与所涉嫌的犯罪、办案程序是否合法、其人身权利是否受到侵犯等内容。

[第 14 条 · 全条中的列明事项 · 查看 Lean 形式化](珠海市律师执业保障条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条中的列明事项。侦查阶段已办理委托的律师可向嫌疑人询问其基本情况、是否和如何实施或参与涉嫌犯罪、程序是否合法及人身权利是否被侵犯 -/
inductive StatedInquiryTopic where
  | suspectBackground | participationInAllegedCrime | mannerOfAllegedParticipation
  | legalityOfProcedure | infringementOfPersonalRights

def canAskAboutCase (investigation representationFormalitiesComplete : Bool)
    (_topic : StatedInquiryTopic) : Bool :=
  investigation && representationFormalitiesComplete

theorem inquiryRequiresRepresentationFormalities (investigation : Bool)
    (topic : StatedInquiryTopic) : canAskAboutCase investigation false topic = false := by
  simp [canAskAboutCase]

example : canAskAboutCase true true .legalityOfProcedure = true := rfl
example : canAskAboutCase false true .suspectBackground = false := rfl
```

</details>

> 第十六条　在侦查阶段，律师会见在押的犯罪嫌疑人，侦查机关根据案件情况和需要可以派员在场，但不得妨碍律师依法会见。在审查起诉和审判阶段，辩护律师会见在押的犯罪嫌疑人、被告人时，人民检察院、人民法院不派员在场。

[第 16 条 · 全条 · 查看 Lean 形式化](珠海市律师执业保障条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。侦查机关可依案情和需要派员参加律师会见在押嫌疑人，但不得妨碍依法会见；审查起诉和审判阶段，辩护律师会见在押嫌疑人或被告人时，检察院和法院不派员在场 -/
inductive MeetingAuthority where
  | investigativeAgency | procuratorate | court
  deriving DecidableEq

inductive ProceedingStage where
  | investigation | prosecutionReview | trial
  deriving DecidableEq

def investigationAttendancePermitted (authority : MeetingAuthority) (stage : ProceedingStage)
    (detainedSuspect caseCircumstancesAndNeed obstructsLawfulMeeting : Bool) : Bool :=
  (authority == .investigativeAgency && stage == .investigation) &&
    detainedSuspect && caseCircumstancesAndNeed && !obstructsLawfulMeeting

def attendanceBarred (authority : MeetingAuthority) (stage : ProceedingStage)
    (defenceLawyer detainedSuspectOrDefendant : Bool) : Bool :=
  (stage == .prosecutionReview || stage == .trial) &&
    (authority == .procuratorate || authority == .court) &&
    defenceLawyer && detainedSuspectOrDefendant

theorem investigativeAttendanceCannotObstructMeeting :
    investigationAttendancePermitted .investigativeAgency .investigation true true true =
      false := rfl

example : investigationAttendancePermitted .investigativeAgency .investigation true true false =
    true := rfl
example : attendanceBarred .court .trial true true = true := rfl
example : attendanceBarred .procuratorate .investigation true true = false := rfl
```

</details>

> 第二十三条　在法庭审理过程中，辩护律师有理由认为在侦查、审查起诉阶段公安机关、人民检察院收集的证明被告无罪或者罪轻的证据材料需要在法庭上出示的，可以申请人民法院向人民检察院调取该证据材料。

[第 23 条 · 全条 · 查看 Lean 形式化](珠海市律师执业保障条例.lean#L171)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。审理过程中辩护律师有理由认为公安或检察机关在侦查或审查起诉阶段收集的无罪或罪轻证据需当庭出示时，可申请法院向检察院调取 -/
inductive EvidenceCollector where
  | publicSecurity | procuratorate | other
  deriving DecidableEq

inductive CollectionStage where
  | investigation | prosecutionReview | trial
  deriving DecidableEq

inductive Article23Showing where
  | innocence | lesserCulpability | other
  deriving DecidableEq

def mayAskCourtToObtainFromProcuratorate (duringTrial defenceLawyer
    reasonForCourtPresentation : Bool) (collector : EvidenceCollector)
    (stage : CollectionStage) (showing : Article23Showing) : Bool :=
  duringTrial && defenceLawyer && reasonForCourtPresentation &&
    (collector == .publicSecurity || collector == .procuratorate) &&
    (stage == .investigation || stage == .prosecutionReview) &&
    (showing == .innocence || showing == .lesserCulpability)

theorem mitigatingEvidenceSupportsRequest :
    mayAskCourtToObtainFromProcuratorate true true true .publicSecurity
      .investigation .lesserCulpability = true := rfl

example : mayAskCourtToObtainFromProcuratorate true true true .procuratorate
    .prosecutionReview .innocence = true := rfl
example : mayAskCourtToObtainFromProcuratorate true true false .procuratorate
    .prosecutionReview .innocence = false := rfl
```

</details>

### [珠海市房地产登记条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5)

索引公布日 2010-12-01，施行日 2011-01-01。

> 第三条　珠海市人民政府（以下简称市政府）房地产登记部门是本市房地产登记机构（以下简称登记机构），负责全市的房地产权登记发证工作。

[第 3 条 · 全条 · 查看 Lean 形式化](珠海市房地产登记条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。市政府房地产登记部门负责全市房地产权登记和发证 -/
inductive RegistrationOffice where
  | municipalRealEstateDepartment | other
  deriving DecidableEq

inductive RegistrationDuty where
  | registerPropertyRights | issuePropertyCertificates

def assignedRegistrationDuty : RegistrationOffice → RegistrationDuty → Bool
  | .municipalRealEstateDepartment, _ => true
  | .other, _ => false

theorem registrationDepartmentHasBothDuties :
    assignedRegistrationDuty .municipalRealEstateDepartment .registerPropertyRights = true ∧
    assignedRegistrationDuty .municipalRealEstateDepartment .issuePropertyCertificates = true :=
  ⟨rfl, rfl⟩

example : assignedRegistrationDuty .municipalRealEstateDepartment .issuePropertyCertificates = true :=
  rfl
example : assignedRegistrationDuty .other .registerPropertyRights = false := rfl
```

</details>

> 第四条　登记机构依法审查房地产登记申请，确认房地产权利，代表政府颁发房地产权属证书。房地产权属证书是权利人依法享有和行使房地产权利的凭证。
> 依法登记的房地产权利受法律保护。

[第 4 条 · 审查与发证 · 查看 Lean 形式化](珠海市房地产登记条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审查与发证。登记机构审查申请、确认权利，并代表政府颁发权属证书。 -/
def registrationFunctions (reviewed confirmed certificateIssued : Bool) : Bool :=
  reviewed && confirmed && certificateIssued

theorem missingCertificateLeavesDutyIncomplete :
    registrationFunctions true true false = false := rfl

example : registrationFunctions true true true = true := rfl
example : registrationFunctions false true true = false := rfl
```

</details>

> 第五条　土地上已有房屋的，该房屋与土地同时登记。

[第 5 条 · 房地同时登记 · 查看 Lean 形式化](珠海市房地产登记条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房地同时登记。土地上已有房屋的，房屋与土地须同时登记。 -/
def coordinatedRegistration (hasHouse : Bool) (houseBatch landBatch : Nat) : Bool :=
  !hasHouse || decide (houseBatch = landBatch)

theorem differentBatchesFail {houseBatch landBatch : Nat} (h : houseBatch ≠ landBatch) :
    coordinatedRegistration true houseBatch landBatch = false := by
  simp [coordinatedRegistration, h]

example : coordinatedRegistration true 5 5 = true := rfl
example : coordinatedRegistration true 5 6 = false := by decide
```

</details>

> 第七条　房地产登记按下列程序办理
> （一）提出申请；
> （二）受理申请；
> （三）权属调查；
> （四）依本条例规定公告；
> （五）确认房地产权利；
> （六）将核准登记事项记载于房地产登记卡；
> （七）计收规费并颁发房地产权属证书；
> （八）立卷归档。

[第 7 条 · 第（一）至（八）项 · 查看 Lean 形式化](珠海市房地产登记条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（一）至（八）项。登记依条文顺序办理，第四项的公告按条例适用 -/
inductive RegistrationStep where
  | apply | acceptApplication | investigateTitle | announce | confirmRights
  | recordApprovedEntry | collectFeesAndIssueCertificate | archive
  deriving DecidableEq

def registrationSequence (noticeRequired : Bool) : List RegistrationStep :=
  [.apply, .acceptApplication, .investigateTitle] ++
  (if noticeRequired then [.announce] else []) ++
  [.confirmRights, .recordApprovedEntry, .collectFeesAndIssueCertificate, .archive]

theorem noticeBetweenInvestigationAndConfirmation :
    (registrationSequence true)[2]? = some .investigateTitle ∧
    (registrationSequence true)[3]? = some .announce ∧
    (registrationSequence true)[4]? = some .confirmRights := by decide

example : (registrationSequence false)[3]? = some .confirmRights := by decide
example : RegistrationStep.announce ∉ registrationSequence false := by decide
```

</details>

> 第九条　因下列情形之一进行房地产登记的，当事人应当共同申请：
> （一）买卖；
> （二）分割；
> （三）合并；
> （四）交换；
> （五）赠与；
> （六）抵押；
> （七）法律、法规规定的其他情形。

[第 9 条 · 共同申请事由 · 查看 Lean 形式化](珠海市房地产登记条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共同申请事由。买卖、分割、合并、交换、赠与、抵押或法定其他情形触发共同申请要求。 -/
inductive RegistrationBasis
  | sale | split | merger | exchange | gift | mortgage | otherRequiredByLaw | other

def requiresJointApplication : RegistrationBasis → Bool
  | .other => false
  | _ => true

theorem mortgageRequiresJointApplication : requiresJointApplication .mortgage = true := rfl

example : requiresJointApplication .sale = true := rfl
example : requiresJointApplication .other = false := rfl
```

</details>

> 第四十五条　本条例施行前依法颁发的土地使用权证书、房屋所有权证书和房地产权属证书继续有效，并可以更换。

[第 45 条 · 全条 · 查看 Lean 形式化](珠海市房地产登记条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。施行前依法颁发的三类证书继续有效并可更换 -/
inductive CertificateCategory where
  | landUseRight | houseOwnership | realEstateTitle | other
  deriving DecidableEq

def article45Protects (category : CertificateCategory)
    (issuedBeforeCommencement lawfullyIssued : Bool) : Bool :=
  (category == .landUseRight || category == .houseOwnership ||
    category == .realEstateTitle) && issuedBeforeCommencement && lawfullyIssued

def article45ContinuesValidityAndPermitsReplacement
    (category : CertificateCategory) (issuedBeforeCommencement lawfullyIssued : Bool) :
    Prop :=
  article45Protects category issuedBeforeCommencement lawfullyIssued = true

theorem lawfulEarlierHouseCertificateStaysValidAndReplaceable :
    article45ContinuesValidityAndPermitsReplacement .houseOwnership true true := rfl

example : article45ContinuesValidityAndPermitsReplacement .landUseRight true true := rfl
example : ¬ article45ContinuesValidityAndPermitsReplacement .realEstateTitle false true := by
  unfold article45ContinuesValidityAndPermitsReplacement
  decide
```

</details>

### [珠海市政府非税收入管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211)

索引公布日 2006-04-24。

> 第三条　本条例所称政府非税收入，是指除税收以外，各级国家机关、事业单位、代行政府职能的社会团体以及其他组织，依法利用政府权力、政府信誉、国有资产、国有资源、国家赋予的垄断职能或者提供公共服务、准公共服务取得并用于满足社会公共需要或者准公共需要的各种财政性资金。包括下列各项：
> （一）行政事业性收费；
> （二）政府性基金（资金、附加）；
> （三）彩票公益金；
> （四）罚没收入；
> （五）国有资本经营收益；
> （六）国有资产有偿使用收入；
> （七）土地、海域、滩涂、矿藏、场地、无线电频率等国有资源有偿使用收入；
> （八）公共资源开发权、使用权、冠名权、广告权、特许（垄断）经营权等有偿使用取得的收益；
> （九）国有的广播、电视机构和报社等文化企（事）业单位的经营、服务性收益；
> （十）以政府名义接受的各种捐赠资金；
> （十一）按照国家规定集中的非财政预算安排的收入；
> （十二）法律、法规规定的其他政府非税收入；
> （十三）上述第（一）至第（十二）项的利息收入。
> 上述项目属应纳税范围的，其依法纳税后的资金为政府非税收入。

[第 3 条 · 已列明且应纳税项目的资金归类 · 查看 Lean 形式化](珠海市政府非税收入管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已列明且应纳税项目的资金归类。应纳税项目依法纳税后的资金列入政府非税收入 -/
def taxableListedProceedsIncludeOnlyAfterTaxRule (isListed taxable paidTax : Bool) : Bool :=
  isListed && (!taxable || paidTax)
theorem taxableListedProceedsIncludeOnlyAfterTax : taxableListedProceedsIncludeOnlyAfterTaxRule true true true = true := by decide
example : taxableListedProceedsIncludeOnlyAfterTaxRule true true true = true := by decide
example : taxableListedProceedsIncludeOnlyAfterTaxRule true true false = false := by decide
```

</details>

> 第九条　政府非税收入实行收缴分离制度，由执收单位开票、银行代收，禁止执收单位或者受委托单位当场收取现款。依法可以当场收取的除外。

[第 9 条 · 收费单位当场收取现款的例外 · 查看 Lean 形式化](珠海市政府非税收入管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费单位当场收取现款的例外。收缴分离下，执收或受委托单位当场收取现款需有法律依据 -/
def onSiteCashRequiresAuthorizationRule (isCollectingOrEntrusted collectsCashOnSite legallyPermitted : Bool) : Bool :=
  !(isCollectingOrEntrusted && collectsCashOnSite) || legallyPermitted
theorem onSiteCashRequiresAuthorization : onSiteCashRequiresAuthorizationRule true true true = true := by decide
example : onSiteCashRequiresAuthorizationRule true true true = true := by decide
example : onSiteCashRequiresAuthorizationRule true true false = false := by decide
```

</details>

> 第十八条　政府非税收入按照资金性质实行分类管理：
> （一）按规定具有专门用途的专项收费和政府性基金（资金、附加）等，纳入预算管理，并实行专款专用；
> （二）罚没收入和用于执收单位基本支出的收费，纳入预算管理，并实行部门预算收支脱钩管理；
> （三）国有资本经营收益和国有资产、国有资源、公共资源的有偿使用所取得的收入和其他政府非税收入，按规定纳入预算管理或者财政专户管理。

[第 18 条 · 专门用途的专项收费和政府性基金 · 查看 Lean 形式化](珠海市政府非税收入管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专门用途的专项收费和政府性基金。规定为专门用途的专项收费或政府性基金纳入预算并专款专用 -/
def earmarkedFeesBudgetAndRestrictedRule (designatedPurpose specialFee governmentFund : Bool) : Bool :=
  designatedPurpose && (specialFee || governmentFund)
theorem earmarkedFeesBudgetAndRestricted : earmarkedFeesBudgetAndRestrictedRule true false true = true := by decide
example : earmarkedFeesBudgetAndRestrictedRule true false true = true := by decide
example : earmarkedFeesBudgetAndRestrictedRule false false true = false := by decide
```

</details>

> 第二十一条　除应依法纳税的政府非税收入使用税务发票外，执收单位征收或者收取政府非税收入，应当向缴款义务人出具由省人民政府财政部门统一印制的政府非税收入票据。

[第 21 条 · 税务发票的适用条件 · 查看 Lean 形式化](珠海市政府非税收入管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 税务发票的适用条件。应依法纳税的政府非税收入使用税务发票 -/
def taxableNonTaxRevenueUsesTaxInvoiceRule (isGovernmentNonTaxRevenue legallyTaxable : Bool) : Bool :=
  isGovernmentNonTaxRevenue && legallyTaxable
theorem taxableNonTaxRevenueUsesTaxInvoice : taxableNonTaxRevenueUsesTaxInvoiceRule true true = true := by decide
example : taxableNonTaxRevenueUsesTaxInvoiceRule true true = true := by decide
example : taxableNonTaxRevenueUsesTaxInvoiceRule true false = false := by decide
```

</details>

> 第二十八条　任何单位和个人有权举报政府非税收入管理中的违法行为，对重大违法行为的举报，经查证核实，可以对举报单位或者个人给予适当奖励。财政、审计、监察、物价等部门应当按照各自法定的职责，查明事实，依法作出处理，并为举报人保密。

[第 28 条 · 重大违法举报的奖励条件 · 查看 Lean 形式化](珠海市政府非税收入管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大违法举报的奖励条件。重大违法行为的举报经查证核实后可以给予适当奖励 -/
def verifiedMajorReportMayBeRewardedRule (majorViolation reportVerified : Bool) : Bool :=
  majorViolation && reportVerified
theorem verifiedMajorReportMayBeRewarded : verifiedMajorReportMayBeRewardedRule true true = true := by decide
example : verifiedMajorReportMayBeRewardedRule true true = true := by decide
example : verifiedMajorReportMayBeRewardedRule true false = false := by decide
```

</details>

### [珠海市文明行为条例](https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4)

2020年11月27日通过，2021年1月20日广东省人大常委会批准。

> 第十条　在维护公共卫生方面，应当遵守下列文明行为规范：
> 维护公共场所干净、整洁，自行清理所产生的垃圾；
> （二）爱护和合理使用环境卫生设施；
> （三）文明如厕，保持公共厕所卫生；
> （四）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有呼吸道传染性疾病时，应佩戴口罩；
> （五）传染病患者要配合相关检验、隔离治疗等措施，如实提供有关情况，并采取有效措施防止传染他人；
> （六）在禁止吸烟的场所或区域内不吸烟、不劝烟；
> （七）其他维护公共卫生的文明行为规范。

[第 10 条 · 节选，公共场所垃圾、环境卫生设施、公共厕所及第（六）项 · 查看 Lean 形式化](珠海市文明行为条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节选，公共场所垃圾、环境卫生设施、公共厕所及第（六）项。模型分别列明公共场所保洁、自行清理所产生垃圾、爱护和合理使用环境卫生设施、文明如厕和保持公厕卫生，以及禁烟区域内不吸烟、不劝烟 -/
inductive PublicHygieneConduct where
  | keepPublicPlaceClean | removeOwnWaste | careForSanitationFacilities
  | useSanitationFacilitiesReasonably | usePublicToiletCivilly | keepPublicToiletClean
  | smoke | urgeSmoking
  deriving DecidableEq

def requiredPublicHygieneConduct (inPublicPlace generatedWaste usesFacilities
    usesPublicToilet : Bool) : PublicHygieneConduct → Bool
  | .keepPublicPlaceClean => inPublicPlace
  | .removeOwnWaste => inPublicPlace && generatedWaste
  | .careForSanitationFacilities | .useSanitationFacilitiesReasonably => usesFacilities
  | .usePublicToiletCivilly | .keepPublicToiletClean => usesPublicToilet
  | .smoke | .urgeSmoking => false

def prohibitedInNoSmokingArea (inNoSmokingArea : Bool) (conduct : PublicHygieneConduct) : Bool :=
  inNoSmokingArea && (conduct == .smoke || conduct == .urgeSmoking)

theorem noSmokingOrUrgingInRestrictedArea :
    prohibitedInNoSmokingArea true .smoke = true ∧
    prohibitedInNoSmokingArea true .urgeSmoking = true := ⟨rfl, rfl⟩

example : requiredPublicHygieneConduct true true false false .removeOwnWaste = true := rfl
example : prohibitedInNoSmokingArea false .urgeSmoking = false := rfl
```

</details>

> 第二十三条 餐饮服务提供者应当率先厉行节俭，杜绝餐饮浪费，自觉遵守下列行为：
> 餐饮经营者应当建立节俭消费提示制度，引导消费者合理点餐，不得设置最低消费，鼓励推出有利于减少餐饮浪费的新产品、新模式、新业态；
> （二）国家机关、企业事业单位、群团组织和其他社会组织等各单位食堂应当建立健全节约用餐制度，实行用餐人员动态管理，切实做到按用餐人数采购、配餐；
> （三）各级各类学校应当加强食堂管理，把厉行节约、反对浪费作为日常教育内容，培养学生的节约习惯。

[第 23 条 · 餐饮经营者行为规范（节俭消费提示制度及最低消费） · 查看 Lean 形式化](珠海市文明行为条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsDiningRequirements (promptSystem minimumSpend : Bool) : Prop :=
  promptSystem = true ∧ minimumSpend = false

theorem minimum_spend_violates_requirement (promptSystem : Bool) :
    ¬ meetsDiningRequirements promptSystem true := by
  simp [meetsDiningRequirements]

example : meetsDiningRequirements true false := by unfold meetsDiningRequirements; decide
example : ¬ meetsDiningRequirements true true := by unfold meetsDiningRequirements; decide
example : ¬ meetsDiningRequirements false false := by unfold meetsDiningRequirements; decide
```

</details>

> 第三十条　本市定期评选道德模范等先进典型，学习宣传先进典型事迹。

[第 30 条 · 全条 · 查看 Lean 形式化](珠海市文明行为条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。本市定期评选道德模范等先进典型，并学习、宣传先进典型事迹 -/
def advancedRoleModelProgramme (selectsRegularly studiesDeeds publicizesDeeds : Bool) : Bool :=
  selectsRegularly && studiesDeeds && publicizesDeeds

theorem selectionAloneDoesNotSatisfyArticle30 :
    advancedRoleModelProgramme true false false = false := rfl

example : advancedRoleModelProgramme true true true = true := rfl
example : advancedRoleModelProgramme true true false = false := rfl
```

</details>

### [珠海市服务业环境管理条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa)

索引公布日 2020-08-06，施行日 2020-08-06。

> 第十三条　建设单位在申报的规划设计图纸中设计有专门烟道，并经自然资源部门批准的，方可作为开设产生油烟污染的餐饮项目的选址。

[第 13 条 · 产生油烟污染的餐饮项目选址 · 查看 Lean 形式化](珠海市服务业环境管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产生油烟污染的餐饮项目选址。申报规划设计图纸须设计专门烟道，并经自然资源部门批准。 -/
def meetsSiteConditions (dedicatedFlue approvedDesign : Bool) : Bool :=
  dedicatedFlue && approvedDesign

theorem unapprovedSiteIneligible (dedicatedFlue : Bool) :
    meetsSiteConditions dedicatedFlue false = false := by cases dedicatedFlue <;> decide

example : meetsSiteConditions true true = true := by decide
example : meetsSiteConditions false true = false := by decide
```

</details>

> 第二十二条　服务项目依法执行排污申报制度和排污许可证制度。

[第 22 条 · 服务项目排污管理 · 查看 Lean 形式化](珠海市服务业环境管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务项目排污管理。服务项目依法执行排污申报制度和排污许可证制度。 -/
def compliesWithBothSystems (declarationCompliance permitCompliance : Bool) : Bool :=
  declarationCompliance && permitCompliance

theorem permitAloneInsufficient :
    compliesWithBothSystems false true = false := by decide

example : compliesWithBothSystems true true = true := by decide
example : compliesWithBothSystems true false = false := by decide
```

</details>

> 第二十七条　被处以警告、罚款的服务项目，不免除消除污染、排除危害和赔偿损失的责任。

[第 27 条 · 警告或罚款后的责任 · 查看 Lean 形式化](珠海市服务业环境管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警告或罚款后的责任。警告或罚款不免除消除污染、排除危害和赔偿损失的责任。 -/
inductive Sanction where
  | warning | fine | noSanction
  deriving DecidableEq

inductive Liability where
  | removePollution | removeHazard | compensateLoss
  deriving DecidableEq

def preservedUnderArticle27 (sanction : Sanction) (liability : Liability) : Bool :=
  match sanction, liability with
  | .warning, _ | .fine, _ => true
  | .noSanction, _ => false

theorem listedSanctionsPreserveLiability (liability : Liability) :
    preservedUnderArticle27 .warning liability = true ∧
      preservedUnderArticle27 .fine liability = true :=
  ⟨rfl, rfl⟩

example : preservedUnderArticle27 .fine .compensateLoss = true := by decide
example : preservedUnderArticle27 .noSanction .removePollution = false := by decide
```

</details>

> 第三十一条　本条例下列用语的含义是：
> “楼层间隔”是指经自然资源部门批准的建筑物的楼层。
> “住宅楼”是指在规划功能上从首层至顶楼全部为住宅使用功能的建筑物。
> “有住宅使用功能的楼宇”是指在规划功能上部分为住宅使用功能，部分为其他使用功能的建筑物。
> “住宅小区”是指按照城市的规划，配套建设的成规模的居住生活聚居地。

[第 31 条 · 楼层间隔、建筑用途和住宅小区 · 查看 Lean 形式化](珠海市服务业环境管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 楼层间隔、建筑用途和住宅小区。楼层间隔取经自然资源部门批准的建筑物楼层。住宅楼从首层至顶楼均为住宅功能，有住宅使用功能的楼宇同时有住宅和其他功能。住宅小区按城市规划配套建设并形成成规模的居住生活聚居地。 -/
inductive PlannedUse where
  | residential | other
  deriving DecidableEq

def approvedFloorLevel (approved : Bool) (floor : Nat) : Option Nat :=
  if approved then some floor else none

def residentialBuilding (floors : List PlannedUse) : Bool :=
  !floors.isEmpty && floors.all (fun use => decide (use = .residential))

def mixedUseBuilding (floors : List PlannedUse) : Bool :=
  floors.any (fun use => decide (use = .residential)) &&
    floors.any (fun use => decide (use = .other))

def residentialCommunity (planned supportingConstruction scaledSettlement : Bool) : Bool :=
  planned && supportingConstruction && scaledSettlement

theorem mixedUseExcludesResidentialBuilding :
    mixedUseBuilding [.other, .residential] = true ∧
      residentialBuilding [.other, .residential] = false := by decide

example : residentialBuilding [.residential, .residential] = true := by decide
example : mixedUseBuilding [.other, .other] = false := by decide
example : approvedFloorLevel true 2 = some 2 := by decide
example : approvedFloorLevel false 2 = none := by decide
example : residentialCommunity true true true = true := by decide
example : residentialCommunity true false true = false := by decide
```

</details>

### [珠海市档案条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91)

国家库快照版本 4028abcc61277793016127e0b7ab1f91。

> 第十四条　市城建档案馆收集和保管城市建设档案资料，向市档案馆报送档案目录及其电子文件，并向社会提供利用。

[第 14 条 · 市城建档案馆的档案报送 · 查看 Lean 形式化](珠海市档案条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市城建档案馆的档案报送。市城建档案馆收集、保管城市建设档案，并向市档案馆报送档案目录及其电子文件，向社会提供利用。 -/
def completesReporting (catalogueSubmitted electronicFilesSubmitted : Bool) : Bool :=
  catalogueSubmitted && electronicFilesSubmitted

def performsArchiveDuties
    (collected preserved catalogueSubmitted electronicFilesSubmitted publicAccess : Bool) : Bool :=
  collected && preserved && completesReporting catalogueSubmitted electronicFilesSubmitted &&
    publicAccess

theorem catalogueAloneInsufficient :
    completesReporting true false = false := by decide

example : performsArchiveDuties true true true true true = true := by decide
example : performsArchiveDuties true true true true false = false := by decide
```

</details>

> 第二十四条　集体企业、私营企业、外商投资企业的档案属于企业所有，受国家法律保护。

[第 24 条 · 企业档案的所有权及法律保护 · 查看 Lean 形式化](珠海市档案条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业档案的所有权及法律保护。集体企业、私营企业和外商投资企业的档案归企业所有，受国家法律保护。 -/
inductive EnterpriseKind where
  | collective | privateEnterprise | foreignInvested | other
  deriving DecidableEq

structure ArchiveStatus where
  enterpriseOwned : Bool
  protectedByStateLaw : Bool
  deriving DecidableEq

def statusUnderArticle24 : EnterpriseKind → Option ArchiveStatus
  | .collective | .privateEnterprise | .foreignInvested => some ⟨true, true⟩
  | .other => none

theorem foreignInvestedEnterpriseArchives :
    statusUnderArticle24 .foreignInvested = some ⟨true, true⟩ := by decide

example : statusUnderArticle24 .collective = some ⟨true, true⟩ := by decide
example : statusUnderArticle24 .other = none := by decide
```

</details>

### [珠海市水上交通安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229)

索引公布日 2010-10-20。

> 第十三条　持有有效的三等以上（含三等）海船或三等以上（含三等）内河船舶船长、驾驶员适任证书者，可在其海船或内河船舶适任证书适用的范围内驾驶游艇。

[第 13 条 · 游艇驾驶资格 · 查看 Lean 形式化](珠海市水上交通安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 游艇驾驶资格。三等及以上的适用船舶船长或驾驶员证书，在证书有效及驾驶属于其适用范围时可作为驾驶资格。 -/
def mayOperateYacht (valid qualifyingRoleAndGrade withinScope : Bool) : Bool :=
  valid && qualifyingRoleAndGrade && withinScope

theorem certificateScopeLimitsPermission (valid qualifyingRoleAndGrade : Bool) :
    mayOperateYacht valid qualifyingRoleAndGrade false = false := by
  simp [mayOperateYacht]

example : mayOperateYacht true true true = true := rfl
example : mayOperateYacht false true true = false := rfl
```

</details>

> 第十四条　乘员定额十二人以上的游艇，按照客船进行安全监督管理。

[第 14 条 · 游艇监管门槛 · 查看 Lean 形式化](珠海市水上交通安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 游艇监管门槛。乘员定额达到十二人的游艇按客船实施安全监管。 -/
def supervisedAsPassengerVessel (yacht : Bool) (capacity : Nat) : Bool :=
  yacht && decide (12 ≤ capacity)

theorem capacityThresholdInclusive : supervisedAsPassengerVessel true 12 = true := by decide

example : supervisedAsPassengerVessel true 15 = true := by decide
example : supervisedAsPassengerVessel true 11 = false := by decide
```

</details>

> 第二十七条　市海上搜救中心办公室设在海事机构，负责市海上搜救中心的日常运行管理工作。

[第 27 条 · 搜救办公室设置与职责 · 查看 Lean 形式化](珠海市水上交通安全管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 搜救办公室设置与职责。市海上搜救中心办公室设在海事机构，并承担运行管理。 -/
def maritimeRescueOfficeAssignment (locatedAtMaritimeAuthority handlesDailyOperationAndManagement : Bool) : Bool :=
  locatedAtMaritimeAuthority && handlesDailyOperationAndManagement

theorem maritimeRescueOfficeAssignmentIff (locatedAtMaritimeAuthority handlesDailyOperationAndManagement : Bool) :
    maritimeRescueOfficeAssignment locatedAtMaritimeAuthority handlesDailyOperationAndManagement = true ↔ locatedAtMaritimeAuthority = true ∧ handlesDailyOperationAndManagement = true := by
  simp [maritimeRescueOfficeAssignment, Bool.and_eq_true]

example : maritimeRescueOfficeAssignment true true = true := by decide
example : maritimeRescueOfficeAssignment false true = false := by decide
example : maritimeRescueOfficeAssignment true false = false := by decide
```

</details>

> 第二十八条　市人民政府安排相应的资金专项用于海上搜救日常工作，并列入财政预算。

[第 28 条 · 海上搜救日常预算 · 查看 Lean 形式化](珠海市水上交通安全管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海上搜救日常预算。日常海上搜救资金应专项安排并列入财政预算。 -/
def searchAndRescueFunding (earmarked inFiscalBudget : Bool) : Bool :=
  earmarked && inFiscalBudget

theorem allocationNeedsBudgetEntry : searchAndRescueFunding true false = false := rfl

example : searchAndRescueFunding true true = true := rfl
example : searchAndRescueFunding false true = false := rfl
```

</details>

> 第二十九条　市海上搜救应急预案由市海上搜救中心编制，经市人民政府批准后实施。

[第 29 条 · 海上搜救应急预案 · 查看 Lean 形式化](珠海市水上交通安全管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海上搜救应急预案。预案由市海上搜救中心编制，经市人民政府批准后实施。 -/
def planCanBeImplemented (preparedByCenter approvedByCity : Bool) : Bool :=
  preparedByCenter && approvedByCity

theorem planRequiresMunicipalApproval (preparedByCenter : Bool) :
    planCanBeImplemented preparedByCenter false = false := by
  simp [planCanBeImplemented]

example : planCanBeImplemented true true = true := rfl
example : planCanBeImplemented false true = false := rfl
```

</details>

### [珠海市港口管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea)

索引公布日 2010-12-01。

> 第五条　市政府按照"一城一港一政"的原则设立港口行政主管部门（以下简称港口主管部门），统一负责实施市政府管理港口的职责，其主要职责有：
> （一）制定港口事业发展规划；
> （二）制定港口管理的规章制度；
> （三）负责港口岸线的管理和港区、规划港区内建设项目的审核；
> （四）负责港口公用性基础设施的管理和维护；
> （五）依法征收港口行政事业性规费；
> （六）负责经营港口业务企业的市场准入，维护港口的经营秩序；
> （七）负责管理引航工作，检查监督港口安全，维护港口营运秩序；
> （八）负责旅客、货物和船舶压港时的协调和组织疏港工作；
> （九）负责港口经济统计工作，提供港口信息服务；
> （十）负责协调有关部门在港口管理和提供服务方面的工作；
> （十一）市政府赋予的其他职责。

[第 5 条 · 港口主管部门的职责 · 查看 Lean 形式化](珠海市港口管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 港口主管部门的职责。港口主管部门统一负责港口事业发展规划、管理规章制度、岸线管理和相关建设项目审核等工作。 -/
inductive Agency where
  | portAuthority | municipalArchives
  deriving DecidableEq

inductive Duty where
  | developmentPlan | managementRules | shorelineManagement | projectReview
  | publicInfrastructure | administrativeFees | marketAccess | operatingOrder
  | congestionCoordination | economicStatistics | informationServices
  | departmentalCoordination | otherAssigned
  deriving DecidableEq

def assignedDuty (agency : Agency) (duty : Duty) (assignedByCity : Bool) : Bool :=
  decide (agency = .portAuthority) &&
    (if duty = .otherAssigned then assignedByCity else true)

theorem portDevelopmentPlanning :
    assignedDuty .portAuthority .developmentPlan false = true := by decide

example : assignedDuty .municipalArchives .developmentPlan false = false := by decide
example : assignedDuty .portAuthority .otherAssigned true = true := by decide
example : assignedDuty .portAuthority .otherAssigned false = false := by decide
```

</details>

### [珠海市社会保险基金监督条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac)

索引公布日 2012-09-17。

> 第二条　本条例所称社会保险基金包括基本养老保险基金、基本医疗保险基金、失业保险基金、工伤保险基金、生育保险基金等。

[第 2 条 · 社会保险基金列举项中的失业与工伤保险 · 查看 Lean 形式化](珠海市社会保险基金监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会保险基金列举项中的失业与工伤保险。失业保险基金与工伤保险基金均属于条文所称社会保险基金 -/
def unemploymentOrInjuryFundIncludedRule (unemploymentFund injuryFund : Bool) : Bool :=
  unemploymentFund || injuryFund
theorem unemploymentOrInjuryFundIncluded : unemploymentOrInjuryFundIncludedRule true false = true := by decide
example : unemploymentOrInjuryFundIncludedRule true false = true := by decide
example : unemploymentOrInjuryFundIncludedRule false false = false := by decide
```

</details>

> 第五条　社会保险基金的管理和监督实行公开原则。

[第 5 条 · 公开原则的适用事项 · 查看 Lean 形式化](珠海市社会保险基金监督条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公开原则的适用事项。社会保险基金管理和监督均适用公开原则 -/
def fundSupervisionSubjectToOpennessRule (fundManagement fundSupervision : Bool) : Bool :=
  fundManagement || fundSupervision
theorem fundSupervisionSubjectToOpenness : fundSupervisionSubjectToOpennessRule false true = true := by decide
example : fundSupervisionSubjectToOpennessRule false true = true := by decide
example : fundSupervisionSubjectToOpennessRule false false = false := by decide
```

</details>

> 第十六条　市人民代表大会常务委员会听取和审议市人民政府对社会保险基金的收支、管理、投资运营以及监督检查情况的专项工作报告，组织有关执法检查等，依法行使监督职权。

[第 16 条 · 专项工作报告的听取和审议 · 查看 Lean 形式化](珠海市社会保险基金监督条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项工作报告的听取和审议。市人大常委会听取并审议市政府就社会保险基金事项提交的专项工作报告 -/
def cityFundReportForStandingCommitteeRule (fromMunicipalGovernment specialReportOnFund : Bool) : Bool :=
  fromMunicipalGovernment && specialReportOnFund
theorem cityFundReportForStandingCommittee : cityFundReportForStandingCommitteeRule true true = true := by decide
example : cityFundReportForStandingCommitteeRule true true = true := by decide
example : cityFundReportForStandingCommitteeRule false true = false := by decide
```

</details>

> 第二十一条　市人民政府及其部门、单位挪用社会保险基金的，按照《中华人民共和国社会保险法》、《社会保险费征缴暂行条例》的有关规定处罚。

[第 21 条 · 市政府及其部门、单位挪用基金的处罚衔接 · 查看 Lean 形式化](珠海市社会保险基金监督条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府及其部门、单位挪用基金的处罚衔接。所列机关或单位挪用社会保险基金触发引用法律和行政法规的处罚规定 -/
def fundDiversionTriggersReferencedPenaltiesRule (coveredMunicipalEntity divertedFund : Bool) : Bool :=
  coveredMunicipalEntity && divertedFund
theorem fundDiversionTriggersReferencedPenalties : fundDiversionTriggersReferencedPenaltiesRule true true = true := by decide
example : fundDiversionTriggersReferencedPenaltiesRule true true = true := by decide
example : fundDiversionTriggersReferencedPenaltiesRule true false = false := by decide
```

</details>

### [珠海市防治船舶污染水域条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4)

索引公布日 2019-01-19，施行日 2019-01-19。

> 第二条　本条例适用于珠海市辖区水域内（以下简称水域）的船舶、码头、水上装卸设施及其所有人、经营人和从事有关作业活动的任何单位和个人。
> 在水域以外发生船舶污染事故，造成水域污染损害的，也适用本条例。

[第 2 条 · 域内对象及域外事故 · 查看 Lean 形式化](珠海市防治船舶污染水域条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 域内对象及域外事故。辖区内受规制对象适用条例，辖区外船舶污染事故造成辖区水域污染损害的也适用。 -/
def pollutionOrdinanceApplies (localCoveredSubject outsideVesselAccident localWaterDamage : Bool) : Bool :=
  localCoveredSubject || (outsideVesselAccident && localWaterDamage)

theorem outsideAccidentWithLocalDamageCovered :
    pollutionOrdinanceApplies false true true = true := rfl

example : pollutionOrdinanceApplies true false false = true := rfl
example : pollutionOrdinanceApplies false true false = false := rfl
```

</details>

> 第三十条　来自疫情港口水域的船舶垃圾、压载水，必须申请出入境检验检疫部门进行卫生处理后方可接收处理。

[第 30 条 · 疫情港口来源废物接收程序 · 查看 Lean 形式化](珠海市防治船舶污染水域条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疫情港口来源废物接收程序。来自疫情港口水域的船舶垃圾或压载水，须申请出入境检验检疫部门卫生处理并完成后方可接收。 -/
def portWasteReceptionCompliance (epidemicPort coveredWaste appliedToInspectionQuarantine
    sanitationCompletedBeforeReception : Bool) : Bool :=
  !(epidemicPort && coveredWaste) || (appliedToInspectionQuarantine && sanitationCompletedBeforeReception)
theorem portWasteReceptionProcedureIff (appliedToInspectionQuarantine sanitationCompletedBeforeReception : Bool) :
    portWasteReceptionCompliance true true appliedToInspectionQuarantine sanitationCompletedBeforeReception = true ↔
    appliedToInspectionQuarantine = true ∧ sanitationCompletedBeforeReception = true := by
  simp [portWasteReceptionCompliance, Bool.and_eq_true]
example : portWasteReceptionCompliance true true true true = true := by decide
example : portWasteReceptionCompliance true true true false = false := by decide
```

</details>

> 第三十三条　船舶修造厂修理船舶产生的垃圾、油污水和其他废弃物，由船舶修造厂负责回收处理，不得投弃入水。

[第 33 条 · 修船废弃物 · 查看 Lean 形式化](珠海市防治船舶污染水域条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 修船废弃物。船舶修造厂须回收处理修船废弃物，且不得投弃入水。 -/
def repairWasteCompliance (recoveredAndHandled dumpedIntoWater : Bool) : Bool :=
  recoveredAndHandled && !dumpedIntoWater

theorem disposalIntoWaterFails : repairWasteCompliance true true = false := rfl

example : repairWasteCompliance true false = true := rfl
example : repairWasteCompliance false false = false := rfl
```

</details>

> 第三十七条　有关主管部门应当对水域进行监视，对船舶、码头、水上过驳作业区以及其他有关作业现场进行监督，发现违反本条例规定的行为时，应当予以制止，并依法处理。

[第 37 条 · 主管部门监督与处置 · 查看 Lean 形式化](珠海市防治船舶污染水域条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门监督与处置。主管部门须监视水域、监督现场，发现违反条例须制止并依法处理。 -/
def maritimePollutionOversight (monitorsWaters overseesSites findsViolation stopsViolation lawfullyHandles : Bool) : Bool :=
  monitorsWaters && overseesSites && (!findsViolation || (stopsViolation && lawfullyHandles))
theorem maritimePollutionEnforcementIff (monitorsWaters overseesSites stopsViolation lawfullyHandles : Bool) :
    maritimePollutionOversight monitorsWaters overseesSites true stopsViolation lawfullyHandles = true ↔
    monitorsWaters = true ∧ overseesSites = true ∧ stopsViolation = true ∧ lawfullyHandles = true := by
  simp [maritimePollutionOversight, Bool.and_eq_true, and_assoc]
example : maritimePollutionOversight true true false false false = true := by decide
example : maritimePollutionOversight true true true true false = false := by decide
```

</details>

> 第四十三条　船舶造成水域污染，必须缴纳有关清除污染、打捞、拖航等强制措施的费用以及罚款或者提供相应的经济担保，并经主管部门认可后，方可开航。

[第 43 条 · 污染船舶开航条件 · 查看 Lean 形式化](珠海市防治船舶污染水域条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染船舶开航条件。发生水域污染的船舶须缴纳费用及罚款或提供经济担保，并经主管部门认可后才能开航。 -/
def departureAfterPollution (feesPaid finesPaid guaranteed approved : Bool) : Bool :=
  ((feesPaid && finesPaid) || guaranteed) && approved

theorem approvedGuaranteeSuffices (feesPaid finesPaid : Bool) :
    departureAfterPollution feesPaid finesPaid true true = true := by
  simp [departureAfterPollution]

example : departureAfterPollution true true false true = true := rfl
example : departureAfterPollution false false true false = false := rfl
```

</details>

> 第五十五条　珠海市渔业行政主管部门负责对渔港水域内的非军事船舶和渔港水域外渔业船舶行使本条例规定的主管部门的职权。

[第 55 条 · 渔业主管部门管辖 · 查看 Lean 形式化](珠海市防治船舶污染水域条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 渔业主管部门管辖。渔港水域内非军事船舶及水域外渔业船舶由市渔业行政主管部门行使条例职权。 -/
def municipalFisheryAuthority (insideFishingHarbor nonMilitary fishingVessel : Bool) : Bool :=
  if insideFishingHarbor then nonMilitary else fishingVessel
theorem fisheryAuthorityInsidePortIff (nonMilitary fishingVessel : Bool) :
    municipalFisheryAuthority true nonMilitary fishingVessel = true ↔ nonMilitary = true := by rfl
example : municipalFisheryAuthority false true true = true := by decide
example : municipalFisheryAuthority false true false = false := by decide
example : municipalFisheryAuthority true false false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [珠海市制定法规条例](原文/珠海市制定法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 法律转致](条文补录1001.lean#L13) · [第 6 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 办理程度核对](条文补录2501.lean#L13) · [第 9 条 · 条件许可行为](条文补录901.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L50) · [第 11 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 12 条 · 职责分工事项](条文补录801.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L54) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 15 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 21 条 · 并列行为核对](条文补录2301.lean#L12) · [第 22 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 23 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 24 条 · 派员职责核对](条文补录2801.lean#L13) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 27 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 30 条 · 过半数](条文补录101.lean#L13) · [第 31 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 33 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 36 条 · 分句条件义务](条文补录601.lean#L27) · [第 37 条 · 可选行为记录](条文补录9901.lean#L12) · [第 38 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 39 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 40 条 · 可选行为记录](条文补录9901.lean#L31) · [第 41 条 · 阶段义务](条文补录501.lean#L15) · [第 42 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 43 条 · 数量下限](条文补录101.lean#L26) · [第 44 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 45 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 46 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 47 条 · 可选决策程序](条文补录3101.lean#L54) · [第 48 条 · 过半数](条文补录101.lean#L40) · [第 49 条 · 可选办理方式](条文补录3101.lean#L68) · [第 50 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 51 条 · 期限余量](数值规则.lean#L11) · [第 52 条 · 条件义务](条文补录401.lean#L28) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 54 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 55 条 · 日数余量](条文补录001.lean#L14) · [第 56 条 · 及时办理](条文补录1201.lean#L13) · [第 57 条 · 并列行为核对](条文补录2301.lean#L26) · [第 58 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 59 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 60 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [61](珠海市制定法规条例.lean#L11) · [第 62 条 · 过半数](条文补录101.lean#L55) · [第 63 条 · 地方解释的效力层级](条文补录18601.lean#L43) · [第 64 条 · 条件义务](条文补录401.lean#L41) · [第 65 条 · 阶段义务](条文补录501.lean#L28) · [第 66 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 67 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 68 条 · 何时开始施行](条文补录18101.lean#L14) |
| [珠海市前山河流域协同保护规定](原文/珠海市前山河流域协同保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7) | 20 | [1](珠海市前山河流域协同保护规定.lean#L11) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 义务](行为规范001.lean#L61) · [第 5 条 · 办理管理主体](条文补录2201.lean#L12) · [第 6 条 · 阶段义务](条文补录501.lean#L41) · [第 7 条 · 书面方式](条文补录1201.lean#L26) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L69) · [第 11 条 · 义务](行为规范001.lean#L73) · [第 12 条 · 义务](行为规范001.lean#L77) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L81) · [第 15 条 · 义务](行为规范001.lean#L85) · [第 16 条 · 及时办理](条文补录1201.lean#L39) · [第 17 条 · 义务](行为规范001.lean#L89) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 19 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 20 条 · 何时开始施行](条文补录001.lean#L28) |
| [珠海市商品交易市场管理条例](原文/珠海市商品交易市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L96) · [第 5 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 6 条 · 职责分工事项](条文补录801.lean#L26) · [第 7 条 · 并列原则核对](条文补录1401.lean#L26) · [第 8 条 · 分句条件义务](条文补录601.lean#L40) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 10 条 · 全部条件](条文补录001.lean#L41) · [第 11 条 · 日数余量](条文补录001.lean#L59) · [第 12 条 · 日数余量](条文补录001.lean#L72) · [第 13 条 · 日数余量](条文补录001.lean#L85) · [第 14 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 15 条 · 分项义务](条文补录301.lean#L14) · [第 16 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 17 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 18 条 · 分句条件禁止](条文补录601.lean#L53) · [第 19 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 20 条 · 条件义务](条文补录401.lean#L54) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 23 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 26 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [27](珠海市商品交易市场管理条例.lean#L11) · [第 28 条 · 禁止行为](条文补录001.lean#L98) · [第 29 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [30](珠海市商品交易市场管理条例.lean#L37) · [第 31 条 · 分句条件义务](条文补录601.lean#L66) · [第 32 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 33 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 34 条 · 罚款区间](数值规则.lean#L24) · [第 35 条 · 任一情形](条文补录001.lean#L116) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 38 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 39 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 40 条 · 何时开始施行](条文补录14201.lean#L14) |
| [珠海市固体废物污染防治区域协同规定](原文/珠海市固体废物污染防治区域协同规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd94ce60d3355) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L103) · [5](珠海市固体废物污染防治区域协同规定.lean#L11) · [6](珠海市固体废物污染防治区域协同规定.lean#L62) · [7](珠海市固体废物污染防治区域协同规定.lean#L37) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 9 条 · 义务](行为规范001.lean#L107) · [第 10 条 · 义务](行为规范001.lean#L111) · [第 11 条 · 义务](行为规范001.lean#L115) · [第 12 条 · 指定主体共同办理的核对](条文补录13901.lean#L27) · [第 13 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 14 条 · 义务](行为规范001.lean#L119) · [第 15 条 · 义务](行为规范001.lean#L123) · [第 16 条 · 制度建立和完善分项核对](条文补录7201.lean#L41) · [第 17 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [18](施行日期.lean#L1) |
| [珠海市地下管线管理条例](原文/珠海市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](珠海市地下管线管理条例.lean#L11) · [3](珠海市地下管线管理条例.lean#L22) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 禁止](行为规范001.lean#L130) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 8 条 · 直接负责事项](条文补录801.lean#L56) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 12 条 · 条件义务](条文补录401.lean#L67) · [第 13 条 · 分句条件义务](条文补录601.lean#L79) · [第 14 条 · 条件禁止](条文补录401.lean#L80) · [第 15 条 · 直接负责事项](条文补录801.lean#L71) · [第 16 条 · 协调关系核对](条文补录2701.lean#L12) · [第 17 条 · 工作日数余量](条文补录001.lean#L132) · [第 18 条 · 条件义务](条文补录401.lean#L93) · [第 19 条 · 并列两项任务](条文补录1101.lean#L13) · [第 20 条 · 义务](行为规范001.lean#L134) · [21](珠海市地下管线管理条例.lean#L33) · [第 22 条 · 分句条件义务](条文补录601.lean#L92) · [第 23 条 · 义务](行为规范001.lean#L138) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [25](珠海市地下管线管理条例.lean#L47) · [第 26 条 · 条件义务](条文补录401.lean#L106) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 28 条 · 义务](行为规范001.lean#L142) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 30 条 · 直接负责事项](条文补录801.lean#L86) · [第 31 条 · 直接负责事项](条文补录801.lean#L101) · [第 32 条 · 条件义务](条文补录401.lean#L119) · [33](珠海市地下管线管理条例.lean#L58) · [第 34 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 35 条 · 条件义务](条文补录401.lean#L132) · [第 36 条 · 禁止行为](条文补录001.lean#L146) · [第 37 条 · 义务](行为规范001.lean#L146) · [第 38 条 · 义务](行为规范001.lean#L150) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 40 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 41 条 · 义务](行为规范001.lean#L154) · [第 42 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 43 条 · 期限余量](数值规则.lean#L40) · [第 44 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 45 条 · 义务](行为规范001.lean#L158) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 47 条 · 罚款上限](条文补录101.lean#L69) · [第 48 条 · 罚款上限](条文补录101.lean#L80) · [第 49 条 · 罚款上限](条文补录101.lean#L91) · [第 50 条 · 任一情形](条文补录001.lean#L166) · [第 51 条 · 罚款上限](条文补录101.lean#L102) · [第 52 条 · 罚款上限](条文补录101.lean#L113) · [第 53 条 · 罚款上限](条文补录101.lean#L124) · [第 54 条 · 罚款上限](条文补录101.lean#L135) · [第 55 条 · 罚款上限](条文补录101.lean#L146) · [第 56 条 · 罚款上限](条文补录101.lean#L157) · [第 57 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 58 条 · 何时开始施行](条文补录14201.lean#L28) |
| [珠海市大型群众性活动安全管理条例](原文/珠海市大型群众性活动安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L165) · [第 7 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 9 条 · 分项义务](条文补录301.lean#L36) · [第 10 条 · 直接负责事项](条文补录801.lean#L116) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 12 条 · 列举情形之一](条文补录301.lean#L61) · [第 13 条 · 条件义务](条文补录401.lean#L145) · [第 14 条 · 清单义务适用](条文补录2001.lean#L13) · [第 15 条 · 期限余量](数值规则.lean#L53) · [第 16 条 · 任一情形](条文补录001.lean#L182) · [第 17 条 · 提前量](条文补录101.lean#L168) · [第 18 条 · 并列行为核对](条文补录2301.lean#L40) · [第 19 条 · 分项义务](条文补录301.lean#L80) · [第 20 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 22 条 · 分项义务](条文补录301.lean#L104) · [第 23 条 · 分项义务](条文补录301.lean#L123) · [第 24 条 · 义务](行为规范001.lean#L169) · [25](珠海市大型群众性活动安全管理条例.lean#L36) · [第 26 条 · 并列行为核对](条文补录2301.lean#L54) · [第 27 条 · 罚款区间](条文补录001.lean#L198) · [第 28 条 · 罚款区间](条文补录001.lean#L211) · [第 29 条 · 罚款区间](条文补录001.lean#L224) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [32](珠海市大型群众性活动安全管理条例.lean#L11) · [第 33 条 · 何时开始施行](条文补录14201.lean#L42) |
| [珠海市妇女权益保障条例](原文/珠海市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 4 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [10](珠海市妇女权益保障条例.lean#L11) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 13 条 · 正向行为及其限定核对](条文补录14803.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L12) · [第 15 条 · 禁止](行为规范001.lean#L16) · [第 16 条 · 制度运行与推行核对](条文补录14802.lean#L11) · [第 17 条 · 禁止](行为规范001.lean#L20) · [第 18 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [23](珠海市妇女权益保障条例.lean#L32) · [第 24 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 25 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L30) · [第 26 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 27 条 · 前件合读与禁止行为](条文补录15301.lean#L137) · [第 28 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 29 条 · 前件合读与选择办理](条文补录15301.lean#L155) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 31 条 · 明示承办与办理环节](条文补录14801.lean#L10) · [第 32 条 · 何时开始施行](条文补录14201.lean#L56) |
| [珠海市律师执业保障条例](原文/珠海市律师执业保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c) | 32 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 5 条 · 义务](行为规范001.lean#L176) · [6](珠海市律师执业保障条例.lean#L11) · [第 7 条 · 可选议事与提交程序](条文补录3101.lean#L96) · [第 8 条 · 可选行为及其限定核对](条文补录7601.lean#L60) · [第 9 条 · 办理程度核对](条文补录2501.lean#L39) · [10](珠海市律师执业保障条例.lean#L25) · [11](珠海市律师执业保障条例.lean#L43) · [12](珠海市律师执业保障条例.lean#L71) · [13](珠海市律师执业保障条例.lean#L97) · [14](珠海市律师执业保障条例.lean#L118) · [第 15 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [16](珠海市律师执业保障条例.lean#L138) · [第 17 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 18 条 · 期限余量](数值规则.lean#L67) · [第 19 条 · 条件义务](条文补录401.lean#L158) · [第 20 条 · 并列行为核对](条文补录2301.lean#L68) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L68) · [23](珠海市律师执业保障条例.lean#L171) · [第 24 条 · 阶段义务](条文补录501.lean#L54) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 26 条 · 前件和对应事项之同时办理](条文补录19501.lean#L8) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 28 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 30 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 32 条 · 何时开始施行](条文补录14402.lean#L14) |
| [珠海市房地产登记条例](原文/珠海市房地产登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L144) · [3](珠海市房地产登记条例.lean#L75) · [4](珠海市房地产登记条例.lean#L11) · [5](珠海市房地产登记条例.lean#L26) · [第 6 条 · 登记备案要求](条文补录2401.lean#L11) · [7](珠海市房地产登记条例.lean#L100) · [第 8 条 · 阶段义务](条文补录501.lean#L67) · [9](珠海市房地产登记条例.lean#L41) · [第 10 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L171) · [第 12 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 13 条 · 阶段义务](条文补录501.lean#L80) · [第 14 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 15 条 · 日数余量](条文补录001.lean#L237) · [第 16 条 · 日数余量](条文补录001.lean#L250) · [第 17 条 · 列举情形之一](条文补录301.lean#L162) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 19 条 · 条件义务](条文补录401.lean#L184) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 21 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 22 条 · 分项义务](条文补录301.lean#L183) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 25 条 · 日数余量](条文补录001.lean#L264) · [第 26 条 · 日数余量](条文补录001.lean#L277) · [第 27 条 · 任一情形](条文补录001.lean#L291) · [第 28 条 · 分项义务](条文补录301.lean#L205) · [第 29 条 · 日数余量](条文补录001.lean#L313) · [第 30 条 · 任一情形](条文补录001.lean#L326) · [第 31 条 · 分项义务](条文补录301.lean#L225) · [第 32 条 · 期限余量](数值规则.lean#L80) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 34 条 · 日数余量](条文补录001.lean#L344) · [第 35 条 · 日数余量](条文补录001.lean#L357) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 37 条 · 日数余量](条文补录001.lean#L370) · [第 38 条 · 罚款区间](条文补录001.lean#L383) · [第 39 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 40 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 41 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 42 条 · 追责前提及认定核对](条文补录14401.lean#L11) · [第 43 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L131) · [45](珠海市房地产登记条例.lean#L131) · [第 46 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 47 条 · 何时开始施行](条文补录14402.lean#L28) |
| [珠海市政府非税收入管理条例](原文/珠海市政府非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](珠海市政府非税收入管理条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L183) · [第 5 条 · 分项义务](条文补录301.lean#L244) · [第 6 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 7 条 · 条件义务](条文补录401.lean#L197) · [第 8 条 · 义务与禁止](条文补录601.lean#L144) · [9](珠海市政府非税收入管理条例.lean#L36) · [第 10 条 · 义务](行为规范001.lean#L187) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 12 条 · 分句条件义务](条文补录601.lean#L157) · [第 13 条 · 分项义务](条文补录301.lean#L267) · [第 14 条 · 义务](行为规范001.lean#L191) · [第 15 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 16 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L38) · [18](珠海市政府非税收入管理条例.lean#L47) · [第 19 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 20 条 · 义务](行为规范001.lean#L195) · [21](珠海市政府非税收入管理条例.lean#L61) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 23 条 · 义务](行为规范001.lean#L199) · [第 24 条 · 加强工作](条文补录1701.lean#L25) · [第 25 条 · 职责分工事项](条文补录801.lean#L131) · [第 26 条 · 义务](行为规范001.lean#L203) · [第 27 条 · 义务](行为规范001.lean#L207) · [28](珠海市政府非税收入管理条例.lean#L72) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 30 条 · 罚款区间](数值规则.lean#L93) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 32 条 · 何时开始施行](条文补录14201.lean#L70) |
| [珠海市文明行为条例](原文/珠海市文明行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L286) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 分项义务](条文补录301.lean#L303) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 9 条 · 分项义务](条文补录301.lean#L325) · [10](珠海市文明行为条例.lean#L43) · [第 11 条 · 分项义务](条文补录301.lean#L346) · [第 12 条 · 分项义务](条文补录301.lean#L369) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 14 条 · 分项义务](条文补录301.lean#L391) · [第 15 条 · 分项义务](条文补录301.lean#L410) · [第 16 条 · 明示途径核对](条文补录2701.lean#L51) · [第 17 条 · 分项义务](条文补录301.lean#L431) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 19 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 20 条 · 首项核对政策支持](条文补录17501.lean#L54) · [第 21 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 22 条 · 按项核对政策支持](条文补录9301.lean#L46) · [23](珠海市文明行为条例.lean#L16) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 25 条 · 当时履责分支核对](条文补录3701.lean#L96) · [第 26 条 · 制度建立和完善分项核对](条文补录7201.lean#L71) · [第 27 条 · 鼓励事项](条文补录1501.lean#L12) · [第 28 条 · 鼓励事项](条文补录1501.lean#L26) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [30](珠海市文明行为条例.lean#L79) · [第 31 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 33 条 · 阶段义务](条文补录501.lean#L93) · [第 34 条 · 制定编制主体](条文补录2201.lean#L25) · [第 35 条 · 义务](行为规范001.lean#L214) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 37 条 · 并列三项任务](条文补录1101.lean#L26) · [第 38 条 · 社会公开](条文补录1201.lean#L52) · [第 39 条 · 周期办理](条文补录1201.lean#L65) · [第 40 条 · 并列公开核对](条文补录2301.lean#L82) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 44 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 46 条 · 何时开始施行](条文补录001.lean#L400) |
| [珠海市服务业环境管理条例](原文/珠海市服务业环境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 符合要求核对](条文补录3801.lean#L26) · [第 7 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [第 8 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 9 条 · 罚款区间](条文补录001.lean#L413) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 11 条 · 完整前件与排除分支](条文补录13201.lean#L11) · [第 12 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [13](珠海市服务业环境管理条例.lean#L11) · [第 14 条 · 罚款区间](条文补录001.lean#L427) · [第 15 条 · 罚款区间](条文补录001.lean#L441) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 17 条 · 罚款区间](条文补录001.lean#L456) · [第 18 条 · 罚款区间](条文补录001.lean#L470) · [第 19 条 · 条件许可行为](条文补录901.lean#L25) · [第 20 条 · 条件禁止](条文补录401.lean#L210) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [22](珠海市服务业环境管理条例.lean#L25) · [第 23 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 25 条 · 禁令中的两个并列分支](条文补录11801.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L221) · [27](珠海市服务业环境管理条例.lean#L39) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 30 条 · 期限余量](数值规则.lean#L106) · [31](珠海市服务业环境管理条例.lean#L65) · [第 32 条 · 何时开始施行](条文补录14201.lean#L84) |
| [珠海市档案条例](原文/珠海市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91) | 49 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L452) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 义务](行为规范001.lean#L228) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 职责分工事项](条文补录801.lean#L146) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 8 条 · 鼓励事项](条文补录1501.lean#L40) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 12 条 · 义务限定核对·接收方](条文补录10001.lean#L54) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [14](珠海市档案条例.lean#L11) · [第 15 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 19 条 · 阶段义务](条文补录501.lean#L106) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 21 条 · 并列义务](条文补录401.lean#L223) · [第 22 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L12) · [24](珠海市档案条例.lean#L30) · [第 25 条 · 条件授权分支核对](条文补录3701.lean#L110) · [第 26 条 · 义务](行为规范001.lean#L232) · [第 27 条 · 阶段义务](条文补录501.lean#L119) · [第 28 条 · 阶段义务](条文补录501.lean#L132) · [第 29 条 · 期限余量](数值规则.lean#L119) · [第 30 条 · 决定审批主体](条文补录2201.lean#L38) · [第 31 条 · 分句条件义务](条文补录601.lean#L183) · [第 32 条 · 条件义务](条文补录401.lean#L236) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 34 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 35 条 · 数量上限](条文补录101.lean#L180) · [第 36 条 · 义务](行为规范001.lean#L236) · [第 37 条 · 义务](行为规范001.lean#L240) · [第 38 条 · 义务](行为规范001.lean#L244) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 40 条 · 义务](行为规范001.lean#L248) · [第 41 条 · 可选办理方式](条文补录3101.lean#L110) · [第 42 条 · 阶段禁止](条文补录501.lean#L145) · [第 43 条 · 义务](行为规范001.lean#L252) · [第 44 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 45 条 · 任一情形](条文补录001.lean#L484) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 47 条 · 罚款区间](条文补录001.lean#L502) · [第 48 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 49 条 · 何时开始施行](条文补录14201.lean#L98) |
| [珠海市水上交通安全管理条例](原文/珠海市水上交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 4 条 · 并列两项任务](条文补录1101.lean#L39) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 6 条 · 立即办理](条文补录1201.lean#L78) · [第 7 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 8 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 9 条 · 报告报送要求](条文补录2401.lean#L24) · [第 10 条 · 适用语境与禁止行为](条文补录14804.lean#L11) · [第 11 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 12 条 · 可选行为记录](条文补录9901.lean#L50) · [13](珠海市水上交通安全管理条例.lean#L11) · [14](珠海市水上交通安全管理条例.lean#L26) · [第 15 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) · [第 16 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 17 条 · 周期办理](条文补录1201.lean#L91) · [第 18 条 · 义务](行为规范001.lean#L259) · [第 19 条 · 组织职责核对](条文补录2801.lean#L65) · [第 20 条 · 分项义务](条文补录301.lean#L468) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 22 条 · 义务](行为规范001.lean#L263) · [第 23 条 · 及时办理](条文补录1201.lean#L104) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 26 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L63) · [27](珠海市水上交通安全管理条例.lean#L77) · [28](珠海市水上交通安全管理条例.lean#L39) · [29](珠海市水上交通安全管理条例.lean#L52) · [第 30 条 · 登记备案要求](条文补录2401.lean#L37) · [第 31 条 · 义务](行为规范001.lean#L267) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 33 条 · 并列行为核对](条文补录2301.lean#L96) · [第 34 条 · 阶段义务](条文补录501.lean#L158) · [第 35 条 · 分句条件义务](条文补录601.lean#L209) · [第 36 条 · 列举情形之一](条文补录301.lean#L487) · [第 37 条 · 列举情形之一](条文补录301.lean#L505) · [第 38 条 · 义务限定核对·时机与频次](条文补录10001.lean#L75) · [第 39 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 41 条 · 义务](行为规范001.lean#L271) · [第 42 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 43 条 · 任一情形](条文补录001.lean#L518) · [第 44 条 · 罚款区间](条文补录001.lean#L535) · [第 45 条 · 责令事项核对](条文补录2601.lean#L12) · [第 46 条 · 罚款区间](数值规则.lean#L137) · [第 47 条 · 罚款区间](条文补录001.lean#L548) · [第 48 条 · 罚款区间](条文补录001.lean#L561) · [第 49 条 · 任一情形](条文补录001.lean#L574) · [第 50 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 51 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 52 条 · 何时开始施行](条文补录14402.lean#L42) |
| [珠海市港口管理条例](原文/珠海市港口管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L525) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [5](珠海市港口管理条例.lean#L11) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 7 条 · 规划方案核对](条文补录1401.lean#L39) · [第 8 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 9 条 · 并列行为核对](条文补录2301.lean#L110) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 11 条 · 鼓励事项](条文补录1501.lean#L54) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 13 条 · 并列原则核对](条文补录1401.lean#L52) · [第 14 条 · 条件义务](条文补录401.lean#L249) · [第 15 条 · 规划方案核对](条文补录1401.lean#L65) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 17 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 18 条 · 条件义务](条文补录401.lean#L262) · [第 19 条 · 义务](行为规范001.lean#L278) · [第 20 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 21 条 · 办理管理主体](条文补录2201.lean#L51) · [第 22 条 · 办理管理主体](条文补录2201.lean#L64) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 24 条 · 义务](行为规范001.lean#L282) · [第 25 条 · 明示途径核对](条文补录2701.lean#L64) · [第 26 条 · 立即办理](条文补录1201.lean#L117) · [第 27 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 28 条 · 可选行为记录](条文补录9901.lean#L69) · [第 29 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 30 条 · 义务](行为规范001.lean#L286) · [第 31 条 · 义务](行为规范001.lean#L290) · [第 32 条 · 禁止](行为规范001.lean#L294) · [第 33 条 · 义务](行为规范001.lean#L298) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 35 条 · 禁止行为](条文补录001.lean#L590) · [第 36 条 · 罚款区间](数值规则.lean#L150) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 38 条 · 罚款区间](条文补录001.lean#L607) · [第 39 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 40 条 · 条件许可行为](条文补录901.lean#L38) · [第 41 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 42 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 44 条 · 何时开始施行](条文补录14201.lean#L112) |
| [珠海市社会保险基金监督条例](原文/珠海市社会保险基金监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [2](珠海市社会保险基金监督条例.lean#L11) · [第 3 条 · 禁止](行为规范001.lean#L27) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L91) · [5](珠海市社会保险基金监督条例.lean#L22) · [第 6 条 · 职责分工事项](条文补录801.lean#L161) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 10 条 · 义务](行为规范001.lean#L31) · [第 11 条 · 主体权利行使](条文补录901.lean#L51) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 14 条 · 义务](行为规范001.lean#L35) · [第 15 条 · 义务](行为规范001.lean#L39) · [16](珠海市社会保险基金监督条例.lean#L33) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 18 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 19 条 · 义务](行为规范001.lean#L43) · [第 20 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [21](珠海市社会保险基金监督条例.lean#L44) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 25 条 · 何时开始施行](条文补录14201.lean#L126) |
| [珠海市防治船舶污染水域条例](原文/珠海市防治船舶污染水域条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [2](珠海市防治船舶污染水域条例.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 4 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 6 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 7 条 · 规定要求核对](条文补录1401.lean#L78) · [第 8 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 9 条 · 分句条件义务](条文补录601.lean#L222) · [第 10 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 11 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 12 条 · 并列行为核对](条文补录2301.lean#L124) · [第 13 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 17 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 18 条 · 分句条件义务](条文补录601.lean#L248) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 20 条 · 条件义务](条文补录401.lean#L275) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 26 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 28 条 · 规定要求核对](条文补录1401.lean#L91) · [第 29 条 · 标准规范核对](条文补录1401.lean#L104) · [30](珠海市防治船舶污染水域条例.lean#L64) · [第 31 条 · 分句条件义务](条文补录601.lean#L261) · [第 32 条 · 并列义务](条文补录401.lean#L288) · [33](珠海市防治船舶污染水域条例.lean#L26) · [第 34 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 35 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [37](珠海市防治船舶污染水域条例.lean#L79) · [第 38 条 · 直接负责事项](条文补录801.lean#L176) · [第 39 条 · 义务](行为规范001.lean#L305) · [第 40 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 41 条 · 立即办理](条文补录1201.lean#L143) · [第 42 条 · 适用语境与行使权利](条文补录14404.lean#L11) · [43](珠海市防治船舶污染水域条例.lean#L39) · [第 44 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 45 条 · 罚款区间](条文补录001.lean#L622) · [第 46 条 · 罚款区间](条文补录001.lean#L635) · [第 47 条 · 罚款上限](条文补录101.lean#L191) · [第 48 条 · 罚款上限](条文补录101.lean#L202) · [第 49 条 · 罚款区间](数值规则.lean#L163) · [第 50 条 · 罚款区间](条文补录001.lean#L648) · [第 51 条 · 处罚条件及认定核对](条文补录14401.lean#L29) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 53 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 54 条 · 公告发布主体](条文补录2201.lean#L77) · [55](珠海市防治船舶污染水域条例.lean#L93) · [第 56 条 · 何时开始施行](条文补录14402.lean#L56) |
| [珠海市供水用水管理条例](原文/珠海市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178002f1dcd19cc) | 待核 | [原文第 40 行](原文/珠海市供水用水管理条例.md?plain=1#L40) · [节选 · 适用范围](条文节选.lean#L8) |
