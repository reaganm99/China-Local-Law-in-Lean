# 大理白族自治州地方性法规

[返回云南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 5 件**　共归档 5 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 186 / 186 个可计条号，其中 182 条涉及具体规则，另有 4 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [大理白族自治州乡村清洁条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3)

索引公布日 2017-04-27，施行日 2017-06-01。

> 第十二条　乡村范围内的单位、企业、生产经营等场所，负责其管理范围内的清洁工作。

[第 12 条 · 乡村场所清洁责任 · 查看 Lean 形式化](大理白族自治州乡村清洁条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村场所清洁责任。乡村内单位、企业、生产经营等场所自行负责其管理范围内清洁。 -/
def ruralSiteCleaningResponsibility (rural coveredSite withinItsManagementScope : Bool) : Bool :=
  rural && coveredSite && withinItsManagementScope
theorem ruralSiteCleaningResponsibilityIff (rural coveredSite withinItsManagementScope : Bool) :
    ruralSiteCleaningResponsibility rural coveredSite withinItsManagementScope = true ↔
    rural = true ∧ coveredSite = true ∧ withinItsManagementScope = true := by
  simp [ruralSiteCleaningResponsibility, Bool.and_eq_true, and_assoc]
example : ruralSiteCleaningResponsibility true true true = true := by decide
example : ruralSiteCleaningResponsibility true true false = false := by decide
```

</details>

> 第十四条　自治州各级人民政府应当建立政府扶持、村集体经济组织投入、村民自筹、受益主体付费、社会资金支持的乡村清洁经费多元投入机制。
> 村（居）民委员会、自然村村民自治组织、村民小组通过村规民约、一事一议和有关规定收取保洁和生活垃圾处理费。
> 保洁和生活垃圾处理费应当专门用于乡村清洁工作，每年定期公布收支使用情况，接受群众监督。

[第 14 条 · 第三款 · 查看 Lean 形式化](大理白族自治州乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。保洁和生活垃圾处理费须专款用于乡村清洁，每年定期公开收支使用并接受群众监督。 -/
def feeUseCompliant (cleaningOnly annualDisclosure publicOversight : Bool) : Bool :=
  cleaningOnly && annualDisclosure && publicOversight

theorem disclosureRequired (cleaningOnly publicOversight : Bool) :
    feeUseCompliant cleaningOnly false publicOversight = false := by
  cases cleaningOnly <;> rfl

example : feeUseCompliant true true true = true := by decide
example : feeUseCompliant true false true = false := by decide
```

</details>

> 第十七条　县（市）、乡（镇）人民政府应当推行生活垃圾分类收集、集中转运处置，实现垃圾无害化、减量化、资源化处理。不具备集中收集、转运条件的，可以选择适当方式对生活垃圾就地进行无害化处理。

[第 17 条 · 第二句 · 查看 Lean 形式化](大理白族自治州乡村清洁条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。缺少集中收集或者转运条件时，可以用适当方式对生活垃圾就地作无害化处理。 -/
def localDisposalAllowed (centralCollection centralTransfer appropriate harmless : Bool) : Bool :=
  !(centralCollection && centralTransfer) && appropriate && harmless

theorem bothConditionsExcludeException (appropriate harmless : Bool) :
    localDisposalAllowed true true appropriate harmless = false := rfl

example : localDisposalAllowed true false true true = true := by decide
example : localDisposalAllowed false false true false = false := by decide
```

</details>

### [大理白族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601965c81d2031a06)

索引公布日 2025-03-31，施行日 2025-03-31。

> 第二条　自治州地方性法规、自治条例和单行条例（以下统称法规）的制定、修改和废止，适用本条例。

[第 2 条 · 法规类别和行为 · 查看 Lean 形式化](大理白族自治州人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规类别和行为。三类法规的制定、修改和废止适用本条例 -/
inductive RegulationKind where
  | localRegulation | autonomousRegulation | separateRegulation | other
inductive LegislativeAction where
  | enact | amend | repeal | interpret
def article2Applies : RegulationKind → LegislativeAction → Bool
  | .other, _ => false
  | _, .interpret => false
  | _, _ => true
theorem autonomousRepealCovered :
    article2Applies .autonomousRegulation .repeal = true := rfl
example : article2Applies .localRegulation .amend = true := rfl
example : article2Applies .other .enact = false := rfl
```

</details>

> 第八条　自治州人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究法规案的职权。

[第 8 条 · 有关委员会职权 · 查看 Lean 形式化](大理白族自治州人民代表大会及其常务委员会立法条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关委员会职权。自治州人大专门委员会与常委会工作委员会依法行使法规案审议、研究职权 -/
inductive CommitteeKind where
  | congressSpecialCommittee | standingWorkingCommittee | other
inductive BillWork where
  | deliberate | study
def article8Authority (committee : CommitteeKind) (_work : BillWork)
    (lawful : Bool) : Bool :=
  match committee with
  | .congressSpecialCommittee | .standingWorkingCommittee => lawful
  | .other => false
theorem workingCommitteeMayStudy :
    article8Authority .standingWorkingCommittee .study true = true := rfl
example : article8Authority .congressSpecialCommittee .deliberate true = true := rfl
example : article8Authority .other .study true = false := rfl
example : article8Authority .standingWorkingCommittee .deliberate false = false := rfl
```

</details>

> 第九条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。

[第 9 条 · 立法统筹及通常排期 · 查看 Lean 形式化](大理白族自治州人民代表大会及其常务委员会立法条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法统筹及通常排期。可通过立法规划、年度立法计划等形式统筹，未入年度计划的一般不列入常委会会议议程 -/
inductive PlanningForm where
  | legislativeProgram | yearlyPlan | otherCoordination
def article9Coordinates (form : PlanningForm) (usedByStandingCommittee : Bool) : Bool :=
  match form with
  | .legislativeProgram | .yearlyPlan | .otherCoordination => usedByStandingCommittee
def article9OrdinarilyExclude (listedInAnnualPlan : Bool) : Bool :=
  !listedInAnnualPlan
theorem omissionTriggersDefaultExclusion :
    article9OrdinarilyExclude false = true := rfl
example : article9OrdinarilyExclude false = true := rfl
example : article9OrdinarilyExclude true = false := rfl
```

</details>

> 第三十八条　报请批准的法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制和监察司法委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由自治州人民代表大会或者常务委员会审议通过后，重新报请批准。

[第 38 条 · 退回修改及重新报批顺序 · 查看 Lean 形式化](大理白族自治州人民代表大会及其常务委员会立法条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退回修改及重新报批顺序。省人大常委会退回后，由指定委员会依据修改意见审议修改并报告，经主任会议决定后由自治州人大或其常委会审议通过，再重新报批 -/
inductive RevisingCommittee where
  | lawSupervisionAndJustice | relevantCommittee | other
inductive PassingBody where
  | prefectureCongress | prefectureStandingCommittee | other
inductive RevisionStep where
  | provincialReturn | reviseAgainstComments (committee : RevisingCommittee)
  | report | directorsDecide | pass (body : PassingBody)
def article38MayResubmit : List RevisionStep → Bool
  | [.provincialReturn, .reviseAgainstComments committee, .report,
      .directorsDecide, .pass body] =>
    match committee, body with
    | .other, _ | _, .other => false
    | _, _ => true
  | _ => false
theorem resubmissionRequiresDirectorsDecision (c : RevisingCommittee) (b : PassingBody) :
    article38MayResubmit [.provincialReturn, .reviseAgainstComments c, .report, .pass b] =
      false := rfl
example : article38MayResubmit [.provincialReturn, .reviseAgainstComments .relevantCommittee,
    .report, .directorsDecide, .pass .prefectureCongress] = true := rfl
example : article38MayResubmit [.provincialReturn, .reviseAgainstComments .other,
    .report, .directorsDecide, .pass .prefectureStandingCommittee] = false := rfl
```

</details>

> 第四十一条　自治州人民代表大会及其常务委员会通过的法规的解释权属于常务委员会。常务委员会对法规的解释同法规具有同等效力。

[第 41 条 · 法规解释机关及效力 · 查看 Lean 形式化](大理白族自治州人民代表大会及其常务委员会立法条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规解释机关及效力。本州人大及其常委会通过的法规由常委会解释，解释同法规具有同等效力 -/
inductive EnactingBody where
  | prefectureCongress | prefectureStandingCommittee | other
inductive Interpreter where
  | standingCommittee | other
def article41EqualForce : EnactingBody → Interpreter → Bool
  | .prefectureCongress, .standingCommittee
  | .prefectureStandingCommittee, .standingCommittee => true
  | _, _ => false
theorem standingCommitteeInterpretationHasEqualForce :
    article41EqualForce .prefectureCongress .standingCommittee = true := rfl
example : article41EqualForce .prefectureStandingCommittee .standingCommittee = true := rfl
example : article41EqualForce .prefectureCongress .other = false := rfl
```

</details>

> 第四十七条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本州行政区域或者有关区域内实施。

[第 47 条 · 区域协同立法及实施地域 · 查看 Lean 形式化](大理白族自治州人民代表大会及其常务委员会立法条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协同立法及实施地域。按区域协调发展需要，与有关设区市、自治州人大及其常委会建立工作机制并协同制定地方性法规，在本州或有关区域实施 -/
inductive LocalLegislature where
  | prefectureCongress | prefectureStandingCommittee | other
inductive PartnerLegislature where
  | districtedCityCongress | districtedCityStandingCommittee
  | autonomousPrefectureCongress | autonomousPrefectureStandingCommittee | other
inductive ImplementationArea where
  | thisPrefecture | relevantRegion | elsewhere
def article47Permits (regionalNeed : Bool) :
    LocalLegislature → PartnerLegislature → ImplementationArea → Bool
  | .other, _, _ | _, .other, _ | _, _, .elsewhere => false
  | _, _, _ => regionalNeed
theorem districtedCityStandingCommitteeCanCooperate :
    article47Permits true .prefectureCongress .districtedCityStandingCommittee .relevantRegion =
      true := rfl
example : article47Permits true .prefectureStandingCommittee .autonomousPrefectureCongress
    .thisPrefecture = true := rfl
example : article47Permits false .prefectureCongress .districtedCityCongress
    .thisPrefecture = false := rfl
example : article47Permits true .prefectureCongress .districtedCityCongress
    .elsewhere = false := rfl
```

</details>

> 第五十一条　本条例自公布之日起施行。

[第 51 条 · 施行起点 · 查看 Lean 形式化](大理白族自治州人民代表大会及其常务委员会立法条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行起点。按照索引中的公布日，条例自2025年3月31日起施行 -/
def article51StartReached (calendarDate : Nat) : Bool :=
  decide (20250331 ≤ calendarDate)
theorem effectiveOnPublicationDay : article51StartReached 20250331 = true := by decide
example : article51StartReached 20250331 = true := by decide
example : article51StartReached 20250330 = false := by decide
```

</details>

### [大理白族自治州剑川县历史文化名城保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e)

索引公布日 2024-12-03，施行日 2025-03-01。

> 第十一条　核心保护区内，除必要的基础设施和公共服务设施以外，不得进行新建、扩建活动。
> 不符合保护规划，影响历史格局、街巷肌理和历史风貌的建筑物、构筑物应当逐步改造或者拆除。符合法定补偿条件的，由县人民政府依法予以补偿。

[第 11 条 · 核心保护区新建及扩建 · 查看 Lean 形式化](大理白族自治州剑川县历史文化名城保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护区新建及扩建。核心保护区内禁止新建、扩建，必要的基础设施和公共服务设施适用例外。 -/
inductive CoreConstructionKind where
  | newBuild | expansion | alteration
  deriving DecidableEq

def coreConstructionProhibited (kind : CoreConstructionKind)
    (inCore necessaryInfrastructure necessaryPublicService : Bool) : Prop :=
  inCore = true ∧ (kind = .newBuild ∨ kind = .expansion) ∧
    necessaryInfrastructure = false ∧ necessaryPublicService = false

theorem coreConstructionProhibited_iff (kind : CoreConstructionKind)
    (infrastructure publicService : Bool)
    (h : kind = .newBuild ∨ kind = .expansion) :
    coreConstructionProhibited kind true infrastructure publicService ↔
      infrastructure = false ∧ publicService = false := by
  simp [coreConstructionProhibited, h]

example : coreConstructionProhibited .expansion true false false := by
  unfold coreConstructionProhibited
  decide

example : ¬ coreConstructionProhibited .newBuild true false true := by
  unfold coreConstructionProhibited
  decide
```

</details>

> 第十二条　建设控制区内，新建、改建、扩建建筑物、构筑物的，应当符合保护规划确定的建设控制要求，设计方案按规定程序进行审批，批准后方可实施。

[第 12 条 · 建设控制区内建筑物、构筑物的新建、改建及扩建 · 查看 Lean 形式化](大理白族自治州剑川县历史文化名城保护管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制区内建筑物、构筑物的新建、改建及扩建。建设活动须同时符合建设控制要求并取得设计方案批准。 -/
def meetsControlZoneConstructionRequirements
    (matchesPlan designApproved : Bool) : Prop :=
  matchesPlan = true ∧ designApproved = true

theorem approvedDesignStillNeedsPlanCompliance (matchesPlan : Bool) :
    meetsControlZoneConstructionRequirements matchesPlan true ↔
      matchesPlan = true := by
  simp [meetsControlZoneConstructionRequirements]

example : meetsControlZoneConstructionRequirements true true := by
  unfold meetsControlZoneConstructionRequirements
  decide

example : ¬ meetsControlZoneConstructionRequirements true false := by
  unfold meetsControlZoneConstructionRequirements
  decide
```

</details>

### [大理白族自治州民宿管理和促进条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297)

索引公布日 2025-12-01，施行日 2026-01-01。

> 第九条　民宿应当按照国家标准、行业标准配置消防设施、器材，设置消防安全标志，接受消防安全检查，纳入消防监督管理。

[第 9 条 · 民宿消防责任 · 查看 Lean 形式化](大理白族自治州民宿管理和促进条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民宿消防责任。民宿按国家、行业标准配置消防设备，设置消防安全标志，接受检查并纳入监督管理。 -/
def homestayFireSafetyCompliance (equipmentMeetsNationalAndIndustryStandards fireSafetySignsInstalled acceptsFireSafetyInspection includedInFireSafetyOversight : Bool) : Bool :=
  equipmentMeetsNationalAndIndustryStandards && fireSafetySignsInstalled && acceptsFireSafetyInspection && includedInFireSafetyOversight

theorem homestayFireSafetyComplianceIff (equipmentMeetsNationalAndIndustryStandards fireSafetySignsInstalled acceptsFireSafetyInspection includedInFireSafetyOversight : Bool) :
    homestayFireSafetyCompliance equipmentMeetsNationalAndIndustryStandards fireSafetySignsInstalled acceptsFireSafetyInspection includedInFireSafetyOversight = true ↔ equipmentMeetsNationalAndIndustryStandards = true ∧ fireSafetySignsInstalled = true ∧ acceptsFireSafetyInspection = true ∧ includedInFireSafetyOversight = true := by
  simp [homestayFireSafetyCompliance, Bool.and_eq_true, and_assoc]

example : homestayFireSafetyCompliance true true true true = true := by decide
example : homestayFireSafetyCompliance false true true true = false := by decide
example : homestayFireSafetyCompliance true false true true = false := by decide
example : homestayFireSafetyCompliance true true false true = false := by decide
example : homestayFireSafetyCompliance true true true false = false := by decide
```

</details>

> 第二十三条　自治州、县（市）人民政府应当制定民宿发展扶持政策，落实国家有关旅游民宿基本要求和等级划分标准，对评定为国家等级旅游民宿的按照国家和省的有关规定给予奖励。

[第 23 条 · 国家等级旅游民宿奖励 · 查看 Lean 形式化](大理白族自治州民宿管理和促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家等级旅游民宿奖励。对评定为国家等级旅游民宿的，按照国家和省的有关规定给予奖励。 -/
def rankedRewardEligible (hasNationalRating meetsNationalRules meetsProvincialRules : Bool) :
    Prop :=
  hasNationalRating = true ∧ meetsNationalRules = true ∧ meetsProvincialRules = true

theorem rankedRewardRequiresApplicableRules (meetsNationalRules meetsProvincialRules : Bool) :
    rankedRewardEligible true meetsNationalRules meetsProvincialRules ↔
      meetsNationalRules = true ∧ meetsProvincialRules = true := by
  simp [rankedRewardEligible]

example : rankedRewardEligible true true true := by
  unfold rankedRewardEligible
  decide

example : ¬ rankedRewardEligible true true false := by
  unfold rankedRewardEligible
  decide
```

</details>

> 第三十二条　未经设立登记从事民宿经营活动的，由登记机关责令改正，没收违法所得；拒不改正的，处1万元以上10万元以下的罚款；情节严重的，依法责令关闭停业，并处10万元以上50万元以下的罚款。

[第 32 条 · 未登记经营情节严重时的罚款金额 · 查看 Lean 形式化](大理白族自治州民宿管理和促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未登记经营情节严重时的罚款金额。未经设立登记从事民宿经营活动，情节严重的，并处十万元以上五十万元以下的罚款。此处只建模该罚款分项，金额以元计。 -/
def seriousUnregisteredFine (operatesWithoutRegistration serious : Bool) (yuan : Nat) :
    Prop :=
  operatesWithoutRegistration = true ∧ serious = true ∧ 100000 ≤ yuan ∧ yuan ≤ 500000

theorem seriousUnregisteredFineIncludesEndpoints :
    seriousUnregisteredFine true true 100000 ∧ seriousUnregisteredFine true true 500000 := by
  unfold seriousUnregisteredFine
  decide

example : seriousUnregisteredFine true true 250000 := by
  unfold seriousUnregisteredFine
  decide

example : ¬ seriousUnregisteredFine true true 500001 := by
  unfold seriousUnregisteredFine
  decide
```

</details>

> 第三十五条　本条例自2026年1月1日起施行。

[第 35 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [大理白族自治州非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0)

索引公布日 2020-12-25，施行日 2021-01-01。

> 第十四条　因代表性项目保护责任单位保护不力或者片面追求经济利益，导致代表性项目及其所依存的文化场所和环境遭到严重破坏的，依法追究相关责任。
> 代表性项目因环境改变等客观原因而导致变异或者消亡的，保护责任单位应当向文化行政主管部门报告并及时采取合理保存措施。

[第 14 条 · 第二款 · 查看 Lean 形式化](大理白族自治州非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。代表性项目因客观原因变异或消亡时，保护责任单位须报告并及时采取合理保存措施。 -/
def preservationResponseDue (objectiveCause altered extinct : Bool) : Bool :=
  objectiveCause && (altered || extinct)

def preservationResponseMet (objectiveCause altered extinct reported timelyPreservation : Bool) : Bool :=
  !preservationResponseDue objectiveCause altered extinct || (reported && timelyPreservation)

theorem reportAloneInsufficient (altered : Bool) :
    preservationResponseMet true altered true true false = false := by
  cases altered <;> decide

example : preservationResponseMet true true false true true = true := by decide
example : preservationResponseMet true true false false true = false := by decide
```

</details>

> 第十七条　自治州、县（市）人民政府文化行政主管部门应当组织专家评审委员会对拟列入本级的代表性传承人进行评审，评审结果在征求有关部门意见后进行公示，公示期为20日。公示结果报本级人民政府批准、公布，并颁发标牌、证书。

[第 17 条 · 评审结果公示 · 查看 Lean 形式化](大理白族自治州非物质文化遗产保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 评审结果公示。拟列入本级的代表性传承人由专家评审委员会评审，征求有关部门意见后公示20日。 -/
def reviewNoticeMet (committeeReviewed consultedBeforeNotice : Bool) (days : Nat) : Bool :=
  committeeReviewed && consultedBeforeNotice && decide (days = 20)

theorem twentyOneDaysFails (reviewed consulted : Bool) :
    reviewNoticeMet reviewed consulted 21 = false := by
  cases reviewed <;> cases consulted <;> decide

example : reviewNoticeMet true true 20 = true := by decide
example : reviewNoticeMet true false 20 = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [大理白族自治州乡村清洁条例](原文/大理白族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L11) · [第 2 条 · 参照依据与可比性记录](条文补录14017.lean#L10) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14016.lean#L12) · [第 4 条 · 并列工作原则逐项记录](条文补录14023.lean#L12) · [第 5 条 · 单位及个人监督权核对](条文补录14028.lean#L11) · [第 6 条 · 机构身份与应办事项记录](条文补录14020.lean#L10) · [第 7 条 · 正向行为及其限定核对](条文补录14026.lean#L12) · [第 8 条 · 指定主体实际经办的核对](条文补录14019.lean#L10) · [第 9 条 · 授权范围和办理记录](条文补录14004.lean#L12) · [第 10 条 · 职责清单中适用项目的记录](条文补录14011.lean#L12) · [第 11 条 · 职责清单中适用项目的记录](条文补录14011.lean#L29) · [12](大理白族自治州乡村清洁条例.lean#L52) · [第 13 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [14](大理白族自治州乡村清洁条例.lean#L11) · [第 15 条 · 指定主体实际经办的核对](条文补录14019.lean#L27) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [17](大理白族自治州乡村清洁条例.lean#L28) · [第 18 条 · 应为事项正反记录核对](条文补录14005.lean#L12) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 20 条 · 完整前件与应办分支](条文补录14007.lean#L11) · [第 21 条 · 同句分段核对义务与义务](条文补录14021.lean#L12) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 23 条 · 明列经办方与办理记录](条文补录15001.lean#L12) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 25 条 · 处理依据转引核对](条文补录14008.lean#L11) · [第 26 条 · 处分对象及认定核对](条文补录14008.lean#L29) · [第 27 条 · 转引依据与办理记录](条文补录14017.lean#L26) · [第 28 条 · 何时开始施行](条文补录14201.lean#L14) |
| [大理白族自治州人民代表大会及其常务委员会立法条例](原文/大理白族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965c81d2031a06) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](大理白族自治州人民代表大会及其常务委员会立法条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [8](大理白族自治州人民代表大会及其常务委员会立法条例.lean#L29) · [9](大理白族自治州人民代表大会及其常务委员会立法条例.lean#L49) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 14 条 · 报告报送要求](条文补录2401.lean#L11) · [第 15 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 17 条 · 派员职责核对](条文补录2801.lean#L13) · [第 18 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 21 条 · 过半数](条文补录101.lean#L13) · [第 22 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 24 条 · 报告报送要求](条文补录2401.lean#L24) · [第 25 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 26 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 27 条 · 可选办理方式](条文补录3101.lean#L26) · [第 28 条 · 过半数](条文补录101.lean#L26) · [第 29 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 30 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 31 条 · 可选办理方式](条文补录3101.lean#L40) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [第 33 条 · 阶段义务](条文补录501.lean#L41) · [第 34 条 · 数量下限](条文补录101.lean#L44) · [第 35 条 · 并列行为核对](条文补录2301.lean#L12) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 37 条 · 期限余量](数值规则.lean#L11) · [38](大理白族自治州人民代表大会及其常务委员会立法条例.lean#L66) · [第 39 条 · 日数余量](条文补录001.lean#L14) · [第 40 条 · 日数余量](条文补录001.lean#L28) · [41](大理白族自治州人民代表大会及其常务委员会立法条例.lean#L93) · [第 42 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 43 条 · 条件义务](条文补录401.lean#L15) · [第 44 条 · 义务](行为规范001.lean#L16) · [第 45 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 46 条 · 主体许可行为](条文补录901.lean#L25) · [47](大理白族自治州人民代表大会及其常务委员会立法条例.lean#L111) · [第 48 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 49 条 · 义务](行为规范001.lean#L20) · [第 50 条 · 义务](行为规范001.lean#L24) · [51](大理白族自治州人民代表大会及其常务委员会立法条例.lean#L137) |
| [大理白族自治州剑川县历史文化名城保护管理条例](原文/大理白族自治州剑川县历史文化名城保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L29) · [第 2 条 · 转引依据与办理记录](条文补录14017.lean#L42) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 机构身份与职责记录](条文补录14020.lean#L28) · [第 5 条 · 指定主体共同办理的核对](条文补录14019.lean#L44) · [第 6 条 · 指定事件之后的办理记录](条文补录14012.lean#L10) · [第 7 条 · 列举事项的分项归属](条文补录14011.lean#L46) · [第 8 条 · 列举事项的分项归属](条文补录14011.lean#L63) · [第 9 条 · 机构身份与应办事项记录](条文补录14020.lean#L46) · [第 10 条 · 制度运行与推行核对](条文补录14018.lean#L11) · [11](大理白族自治州剑川县历史文化名城保护管理条例.lean#L11) · [12](大理白族自治州剑川县历史文化名城保护管理条例.lean#L41) · [第 13 条 · 同句分段核对义务与禁止](条文补录14021.lean#L30) · [第 14 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 15 条 · 适用语境与履行义务](条文补录14030.lean#L11) · [第 16 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 17 条 · 列举禁令的行为命中](条文补录14011.lean#L80) · [第 18 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 20 条 · 适用语境与履行义务](条文补录14030.lean#L28) · [第 21 条 · 机构身份与应办事项记录](条文补录14020.lean#L64) · [第 22 条 · 列举前两项分别核对](条文补录14013.lean#L11) · [第 23 条 · 适用语境与履行义务](条文补录14030.lean#L45) · [第 24 条 · 机构身份与应办事项记录](条文补录14020.lean#L82) · [第 25 条 · 同句分段核对可选行为与可选行为](条文补录14021.lean#L48) · [第 26 条 · 履职行为处分核对](条文补录14001.lean#L12) · [第 27 条 · 责令事项及前提核对](条文补录14008.lean#L47) · [第 28 条 · 处理依据转引核对](条文补录14008.lean#L65) · [第 29 条 · 机构身份与应办事项记录](条文补录14020.lean#L100) · [第 30 条 · 何时开始施行](条文补录14201.lean#L28) |
| [大理白族自治州民宿管理和促进条例](原文/大理白族自治州民宿管理和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b070fcddc3297) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14029.lean#L11) · [第 3 条 · 同句分段核对义务与义务](条文补录14021.lean#L66) · [第 4 条 · 同一义务下的连续要求记录](条文补录14002.lean#L11) · [第 5 条 · 适用语境与履行义务](条文补录14030.lean#L62) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 主语或事项与履行记录](条文补录14009.lean#L12) · [第 8 条 · 完整前件与应办分支](条文补录14007.lean#L28) · [9](大理白族自治州民宿管理和促进条例.lean#L65) · [第 10 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 11 条 · 同句分段核对义务与义务](条文补录14021.lean#L84) · [第 12 条 · 完整前件与应办分支](条文补录14007.lean#L45) · [第 13 条 · 同句分段核对义务与义务](条文补录14021.lean#L102) · [第 14 条 · 按项核对办理要求](条文补录14014.lean#L12) · [第 15 条 · 机构身份与应办事项记录](条文补录14020.lean#L118) · [第 16 条 · 适用语境与履行义务](条文补录14030.lean#L79) · [第 17 条 · 义务限定核对·依据或标准](条文补录14025.lean#L12) · [第 18 条 · 正向行为及其限定核对](条文补录14026.lean#L28) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 20 条 · 正向行为及其限定核对](条文补录14026.lean#L44) · [第 21 条 · 机构身份与应办事项记录](条文补录14020.lean#L136) · [第 22 条 · 适用语境与履行义务](条文补录14030.lean#L96) · [23](大理白族自治州民宿管理和促进条例.lean#L11) · [第 24 条 · 机构身份与应办事项记录](条文补录14020.lean#L154) · [第 25 条 · 机构身份与应办事项记录](条文补录14020.lean#L172) · [第 26 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 27 条 · 列明手段与对应事项核对](条文补录14015.lean#L11) · [第 28 条 · 两项措施逐项核对](条文补录14022.lean#L12) · [第 29 条 · 两项措施逐项核对](条文补录14022.lean#L31) · [第 30 条 · 两项措施逐项核对](条文补录14022.lean#L50) · [第 31 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L31) · [32](大理白族自治州民宿管理和促进条例.lean#L33) · [第 33 条 · 处分对象及认定核对](条文补录14008.lean#L83) · [第 34 条 · 处理依据转引核对](条文补录14008.lean#L101) · [35](施行日期.lean#L1) |
| [大理白族自治州非物质文化遗产保护条例](原文/大理白族自治州非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0) | 42 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14010.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录14029.lean#L26) · [第 3 条 · 完整前件与适用依据分支](条文补录14007.lean#L62) · [第 4 条 · 同句分段核对义务与禁止](条文补录14021.lean#L120) · [第 5 条 · 正向行为及其限定核对](条文补录14026.lean#L60) · [第 6 条 · 机构身份与职责记录](条文补录14020.lean#L190) · [第 7 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L50) · [第 8 条 · 指定主体实际经办的核对](条文补录14019.lean#L61) · [第 9 条 · 机构身份与可选事项记录](条文补录14020.lean#L208) · [第 10 条 · 并列主体的可选行为](条文补录14024.lean#L11) · [第 11 条 · 指定主体实际经办的核对](条文补录14019.lean#L78) · [第 12 条 · 并列主体的禁止行为](条文补录14024.lean#L26) · [第 13 条 · 职责清单中适用项目的记录](条文补录14011.lean#L97) · [14](大理白族自治州非物质文化遗产保护条例.lean#L11) · [第 15 条 · 指定事件之后的办理记录](条文补录14012.lean#L26) · [第 16 条 · 列举前两项分别核对](条文补录14013.lean#L28) · [17](大理白族自治州非物质文化遗产保护条例.lean#L30) · [第 18 条 · 并列主体的禁止行为](条文补录14024.lean#L41) · [第 19 条 · 列举事项的分项归属](条文补录14011.lean#L114) · [第 20 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 21 条 · 完整前件与指定办理分支](条文补录14007.lean#L79) · [第 22 条 · 择一事由的触发](条文补录14011.lean#L131) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 24 条 · 适用语境与履行义务](条文补录14030.lean#L113) · [第 25 条 · 适用语境与履行义务](条文补录14030.lean#L130) · [第 26 条 · 同一义务下的连续要求记录](条文补录14002.lean#L28) · [第 27 条 · 同一义务下的连续要求记录](条文补录14002.lean#L45) · [第 28 条 · 同一义务下的连续要求记录](条文补录14002.lean#L62) · [第 29 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 30 条 · 机构身份与职责记录](条文补录14020.lean#L226) · [第 31 条 · 指定主体实际经办的核对](条文补录14019.lean#L95) · [第 32 条 · 同句分段核对义务与义务](条文补录14021.lean#L138) · [第 33 条 · 同一义务下的连续要求记录](条文补录14002.lean#L79) · [第 34 条 · 完整前件与应办分支](条文补录14007.lean#L96) · [第 35 条 · 同一记录可选事项核对](条文补录14003.lean#L11) · [第 36 条 · 同一义务下的连续要求记录](条文补录14002.lean#L96) · [第 37 条 · 刑事责任分支](条文补录14027.lean#L13) · [第 38 条 · 刑事责任分支](条文补录14027.lean#L26) · [第 39 条 · 后续条件和初始情形分开核对](条文补录14006.lean#L12) · [第 40 条 · 完整前件与适用依据分支](条文补录14007.lean#L113) · [第 41 条 · 转引依据与办理记录](条文补录14017.lean#L58) · [第 42 条 · 何时开始施行](条文补录14201.lean#L42) |
