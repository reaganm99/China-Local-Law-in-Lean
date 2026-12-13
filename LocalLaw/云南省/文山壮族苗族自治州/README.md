# 文山壮族苗族自治州地方性法规

[返回云南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 6 件**　共归档 6 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 221 / 221 个可计条号，其中 216 条涉及具体规则，另有 5 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [文山壮族苗族自治州乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8)

索引公布日 2023-12-04，施行日 2024-01-01。

> 第九条　村（居）民委员会、村（居）民小组可以通过村规民约（居民公约）约定乡村清洁内容，制定乡村清洁管理制度，鼓励通过“一事一议”等方式，确定保洁方式、保洁人员聘用、清洁费用收支等事项。
> 村（居）民委员会、村（居）民小组收取的清洁费应专款专用，定期公布清洁费收支使用情况，接受群众监督。

[第 9 条 · 村（居）民委员会和村（居）民小组已收取的清洁费 · 查看 Lean 形式化](文山壮族苗族自治州乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村（居）民委员会和村（居）民小组已收取的清洁费。已收取的清洁费需专款专用，定期公布收支使用情况，并接受群众监督。 -/
def cleaningFeeCompliant (dedicatedUse periodicDisclosure publicOversight : Bool) : Bool :=
  dedicatedUse && periodicDisclosure && publicOversight

theorem dedicatedSpendingCannotReplaceDisclosure (publicOversight : Bool) :
    cleaningFeeCompliant true false publicOversight = false := by
  cases publicOversight <;> decide

example : cleaningFeeCompliant true true true = true := by decide
example : cleaningFeeCompliant true true false = false := by decide
```

</details>

> 第十三条　鼓励村（居）民委员会、村（居）民小组委托市场主体承接垃圾的清扫、收集、转运和处理工作。
> 从事收集、贮存、运输、利用、处理垃圾和废弃物的单位、个人应当采取符合技术规范的措施，防止发生扬散、流失、渗漏等造成二次污染。

[第 13 条 · 垃圾和废弃物作业中的二次污染防止 · 查看 Lean 形式化](文山壮族苗族自治州乡村清洁条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 垃圾和废弃物作业中的二次污染防止。从事收集、贮存、运输、利用或处理的单位、个人，应当采取符合技术规范的措施。本模型检查条文列举的扬散、流失及渗漏三项。 -/
inductive WasteOperation where
  | collect | store | transport | utilize | treat | other
  deriving DecidableEq

def wasteControlsCompliant (operation : WasteOperation)
    (technicalConformity preventsDispersion preventsLoss preventsLeakage : Bool) : Bool :=
  match operation with
  | .other => true
  | _ => technicalConformity && preventsDispersion && preventsLoss && preventsLeakage

theorem transportControlsRequireTechnicalConformity
    (dispersion loss leakage : Bool) :
    wasteControlsCompliant .transport false dispersion loss leakage = false := by
  cases dispersion <;> cases loss <;> cases leakage <;> decide

example : wasteControlsCompliant .store true true true true = true := by decide
example : wasteControlsCompliant .treat true true true false = false := by decide
```

</details>

> 第二十条　乡村清洁主管单位和国家工作人员在乡村清洁工作中违反本条例规定，不履行或者不正确履行乡村清洁管理职责的依法给予处理，构成犯罪的依法追究刑事责任。

[第 20 条 · 乡村清洁职责违反后的处理 · 查看 Lean 形式化](文山壮族苗族自治州乡村清洁条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村清洁职责违反后的处理。主管单位及国家工作人员不履行或不正确履行乡村清洁管理职责时依法处理 -/
def ruralSanitationDutyBreach (competentRuralCleaningBody stateEmployee ruralCleaningDuty nonperformance improperPerformance : Bool) : Bool :=
  (competentRuralCleaningBody || stateEmployee) && ruralCleaningDuty && (nonperformance || improperPerformance)

theorem ruralSanitationDutyBreachBoundary :
    ruralSanitationDutyBreach true true true true true = true ∧ ruralSanitationDutyBreach true true false true true = false := by decide

example : ruralSanitationDutyBreach true true true true true = true := by decide
example : ruralSanitationDutyBreach true true false true true = false := by decide
```

</details>

### [文山壮族苗族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b2b85066610)

索引公布日 2025-03-28，施行日 2025-03-28。

> 第二条　自治州地方性法规、自治条例和单行条例（以下统称法规）的制定、修改和废止，适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。自治州三类法规的制定、修改、废止适用本条例 -/
inductive LegislativeInstrument
  | localRegulation | autonomyRegulation | singleRegulation | other
  deriving DecidableEq

inductive LegislativeAction
  | enact | amend | repeal | interpret
  deriving DecidableEq

def appliesToRegulationWork (instrument : LegislativeInstrument) (action : LegislativeAction) : Bool :=
  (instrument != .other) && (action != .interpret)

theorem singleRegulationRepealCovered :
    appliesToRegulationWork .singleRegulation .repeal = true := by decide

example : appliesToRegulationWork .autonomyRegulation .amend = true := by decide
example : appliesToRegulationWork .other .enact = false := by decide
```

</details>

> 第八条　自治州人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究法规案的职权。
> 自治州地方性法规相关立法工作由自治州人民代表大会法制委员会（以下简称法制委员会）、常务委员会法制工作委员会（以下简称法制工作委员会）负责，自治条例、单行条例相关立法工作由自治州人民代表大会民族外事侨务委员会（以下简称民族外事侨务委员会）负责。

[第 8 条 · 审议研究职权与立法分工 · 查看 Lean 形式化](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审议研究职权与立法分工。有关委员会依法行使审议研究职权，立法工作按法规类别分工 -/
inductive Committee
  | legalAffairsCommittee | legalWorkCommittee | ethnicForeignOverseasCommittee
  deriving DecidableEq

def mayReviewOrStudyProposal (prefectureCongressSpecialCommittee standingCommitteeWorkCommittee : Bool) : Bool :=
  prefectureCongressSpecialCommittee || standingCommitteeWorkCommittee

def assignedLegislativeWork : LegislativeInstrument → List Committee
  | .localRegulation => [.legalAffairsCommittee, .legalWorkCommittee]
  | .autonomyRegulation | .singleRegulation => [.ethnicForeignOverseasCommittee]
  | .other => []

theorem autonomyAndSingleAssignedToEthnicCommittee :
    assignedLegislativeWork .autonomyRegulation = [.ethnicForeignOverseasCommittee] ∧
    assignedLegislativeWork .singleRegulation = [.ethnicForeignOverseasCommittee] := by decide

example : assignedLegislativeWork .localRegulation = [.legalAffairsCommittee, .legalWorkCommittee] := by decide
example : Committee.ethnicForeignOverseasCommittee ∉ assignedLegislativeWork .localRegulation := by decide
example : mayReviewOrStudyProposal false true = true := by decide
example : mayReviewOrStudyProposal false false = false := by decide
```

</details>

> 第九条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。

[第 9 条 · 立法统筹与议程默认规则 · 查看 Lean 形式化](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法统筹与议程默认规则。常委会通过立法规划和年度立法计划等形式统筹立法，未入年度计划的项目通常不列入会议议程 -/
inductive CoordinationForm
  | legislativeProgram | annualLegislativePlan
  deriving DecidableEq

def specifiedCoordinationForms : List CoordinationForm :=
  [.legislativeProgram, .annualLegislativePlan]

def ordinaryAgendaOmission (includedInAnnualPlan exceptionalCase : Bool) : Bool :=
  !includedInAnnualPlan && !exceptionalCase

theorem unplannedProjectNormallyOmitted :
    ordinaryAgendaOmission false false = true := by decide

example : CoordinationForm.annualLegislativePlan ∈ specifiedCoordinationForms := by decide
example : ordinaryAgendaOmission true false = false := by decide
example : ordinaryAgendaOmission false true = false := by decide
```

</details>

> 第三十条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会工作机构整理后，形成简报，发送常务委员会会议并分送法制委员会、法制工作委员会及其他有关委员会。

[第 30 条 · 分组审议简报 · 查看 Lean 形式化](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分组审议简报。工作人员全面准确记录，常委会工作机构整理成简报，发送会议并分送所列委员会 -/
structure ReviewBriefing where
  recordedCompletelyByMeetingStaff : Bool
  recordedAccuratelyByMeetingStaff : Bool
  compiledByStandingCommitteeOffice : Bool
  sentToStandingCommitteeMeeting : Bool
  copiedToLegalAffairsCommittee : Bool
  copiedToLegalWorkCommittee : Bool
  copiedToOtherRelevantCommittees : Bool

def briefingMeetsArticle30 (reviewingLocalBill : Bool) (briefing : ReviewBriefing) : Bool :=
  !reviewingLocalBill ||
    (briefing.recordedCompletelyByMeetingStaff && briefing.recordedAccuratelyByMeetingStaff &&
      briefing.compiledByStandingCommitteeOffice && briefing.sentToStandingCommitteeMeeting &&
      briefing.copiedToLegalAffairsCommittee && briefing.copiedToLegalWorkCommittee &&
      briefing.copiedToOtherRelevantCommittees)

theorem legalWorkCommitteeRequiredForBriefing (briefing : ReviewBriefing)
    (omitted : briefing.copiedToLegalWorkCommittee = false) :
    briefingMeetsArticle30 true briefing = false := by
  simp [briefingMeetsArticle30, omitted]

example : briefingMeetsArticle30 true ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : briefingMeetsArticle30 true ⟨true, true, false, true, true, true, true⟩ = false := by decide
```

</details>

> 第三十九条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。

[第 39 条 · 第三次及以后审议 · 查看 Lean 形式化](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三次及以后审议。第三次或以后审议地方性法规案时，法制委员会作修改情况报告，分组审议地方性法规草案修改稿 -/
def laterReviewMeetsArticle39
    (localBill : Bool) (reviewNumber : Nat)
    (legalCommitteeReportsAmendments groupsReviewRevisedDraft : Bool) : Bool :=
  !(localBill && decide (3 ≤ reviewNumber)) ||
    (legalCommitteeReportsAmendments && groupsReviewRevisedDraft)

theorem thirdReviewRequiresBothSteps (report groupReview : Bool) :
    laterReviewMeetsArticle39 true 3 report groupReview = (report && groupReview) := rfl

example : laterReviewMeetsArticle39 true 4 true true = true := by decide
example : laterReviewMeetsArticle39 true 3 true false = false := by decide
```

</details>

> 第四十二条　报请批准的法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制委员会、民族外事侨务委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由自治州人民代表大会或者常务委员会审议通过后，重新报请批准。

[第 42 条 · 退回修改及重新报批 · 查看 Lean 形式化](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退回修改及重新报批。省人大常委会退回修改后，由指定委员会依意见审议修改并报告，经主任会议决定，州人大或常委会审议通过后重新报批 -/
inductive RevisionCommittee
  | legalAffairs | ethnicForeignOverseas | otherRelevant | other
  deriving DecidableEq

inductive PrefectureAdoptingBody
  | congress | standingCommittee | other
  deriving DecidableEq

structure ReturnedRegulationRoute where
  committee : RevisionCommittee
  adopter : PrefectureAdoptingBody
  followedProvincialComments : Bool
  reviewAndRevision : Nat
  report : Nat
  directorsDecision : Nat
  prefectureAdoption : Nat
  resubmission : Nat

def returnedRegulationRoute (route : ReturnedRegulationRoute) : Prop :=
  route.committee ≠ .other ∧ route.adopter ≠ .other ∧
  route.followedProvincialComments = true ∧ route.reviewAndRevision < route.report ∧
  route.report < route.directorsDecision ∧ route.directorsDecision < route.prefectureAdoption ∧
  route.prefectureAdoption < route.resubmission

theorem approvalPrecedesResubmission (route : ReturnedRegulationRoute)
    (valid : returnedRegulationRoute route) :
    route.directorsDecision < route.prefectureAdoption ∧
    route.prefectureAdoption < route.resubmission :=
  valid.2.2.2.2.2

example : returnedRegulationRoute ⟨.legalAffairs, .congress, true, 1, 2, 3, 4, 5⟩ := by
  unfold returnedRegulationRoute
  decide

example : ¬ returnedRegulationRoute ⟨.otherRelevant, .standingCommittee, true, 1, 2, 3, 5, 4⟩ := by
  unfold returnedRegulationRoute
  decide
```

</details>

> 第四十五条　自治州人民代表大会及其常务委员会通过法规的解释权属于常务委员会。常务委员会对法规的解释同法规具有同等效力。

[第 45 条 · 法规解释权及效力 · 查看 Lean 形式化](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L171)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规解释权及效力。州人大及其常委会通过的法规由常委会解释，常委会的解释同法规具有同等效力 -/
def sameEffectAsRegulation (adopter interpreter : PrefectureAdoptingBody) : Bool :=
  (adopter != .other) && (interpreter == .standingCommittee)

theorem standingCommitteeInterpretationOfCongressRegulationHasEqualEffect :
    sameEffectAsRegulation .congress .standingCommittee = true := by decide

example : sameEffectAsRegulation .standingCommittee .standingCommittee = true := by decide
example : sameEffectAsRegulation .standingCommittee .congress = false := by decide
```

</details>

> 第五十二条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本州行政区域或者有关区域内实施。

[第 52 条 · 区域协同立法 · 查看 Lean 形式化](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L185)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协同立法。州人大及其常委会可根据区域协调发展需要，会同有关设区的市或自治州相应机关建立机制，协同制定地方性法规并在规定区域实施 -/
inductive RegionalPartner
  | relevantDistrictedCityCongressOrStandingCommittee
  | relevantAutonomousPrefectureCongressOrStandingCommittee
  | other
  deriving DecidableEq

inductive RegionalImplementation
  | thisPrefecture | relevantRegion | other
  deriving DecidableEq

def mayUseRegionalLegislativeMechanism (actor : PrefectureAdoptingBody)
    (regionalDevelopmentNeed : Bool) (partner : RegionalPartner)
    (instrument : LegislativeInstrument) (implementation : RegionalImplementation) : Bool :=
  (actor != .other) && regionalDevelopmentNeed && (partner != .other) &&
    (instrument == .localRegulation) && (implementation != .other)

theorem eligibleRegionalCollaborationPermitted :
    mayUseRegionalLegislativeMechanism .congress true
      .relevantDistrictedCityCongressOrStandingCommittee .localRegulation .relevantRegion = true := by
  decide

example : mayUseRegionalLegislativeMechanism .standingCommittee true
    .relevantAutonomousPrefectureCongressOrStandingCommittee .localRegulation .thisPrefecture = true := by decide
example : mayUseRegionalLegislativeMechanism .congress false
    .relevantDistrictedCityCongressOrStandingCommittee .localRegulation .relevantRegion = false := by decide
```

</details>

> 第五十六条　本条例自公布之日起施行。

[第 56 条 · 施行日期 · 查看 Lean 形式化](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L216)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。档案公布日为2025年3月28日，条例自该日起施行 -/
def commencementDate : Nat := 20250328

def onOrAfterCommencement (dateYYYYMMDD : Nat) : Bool :=
  decide (commencementDate ≤ dateYYYYMMDD)

theorem publicationDateStartsCommencement :
    onOrAfterCommencement 20250328 = true ∧ onOrAfterCommencement 20250327 = false := by
  decide

example : onOrAfterCommencement 20250328 = true := by decide
example : onOrAfterCommencement 20250327 = false := by decide
```

</details>

### [文山壮族苗族自治州养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b)

索引公布日 2025-03-27，施行日 2025-06-01。

> 第二十四条　设立养老服务机构，应当依法办理相关登记手续，方可开展服务活动。
> （一）设立非营利性养老服务机构，经批准设置为事业单位的，应当依法向事业单位登记管理机关办理登记手续；符合社会服务机构登记条件的，应当依法向民政部门办理登记手续。
> （二）设立营利性养老服务机构，应当依法向市场监管部门办理登记手续。
> 养老服务机构应当在收住老年人后10个工作日以内按照规定向民政部门办理备案；备案信息发生变化的，应当及时办理变更手续。

[第 24 条 · 登记与收住后的备案期限 · 查看 Lean 形式化](文山壮族苗族自治州养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记与收住后的备案期限。设立养老服务机构须先依法办理相关登记才可开展服务，收住老年人后十个工作日内须按规定向民政部门备案。 -/
def admissionAdministration (registeredBeforeService : Bool) (filingDelay : Option Nat) : Prop :=
  registeredBeforeService = true ∧
    match filingDelay with
    | some workdays => workdays ≤ 10
    | none => False

theorem late_filing_violates_admission_rule {registered : Bool} {workdays : Nat}
    (h : 10 < workdays) : ¬ admissionAdministration registered (some workdays) := by
  intro valid
  exact (Nat.not_lt_of_ge valid.2) h

example : admissionAdministration true (some 10) := by
  unfold admissionAdministration
  decide

example : ¬ admissionAdministration true (some 11) := by
  unfold admissionAdministration
  decide

example : ¬ admissionAdministration false (some 1) := by
  unfold admissionAdministration
  decide
```

</details>

> 第二十五条　政府投资兴办的养老服务机构和公建民营养老服务机构在满足特困老年人集中供养需求的前提下，剩余床位可以向社会开放，优先为经济困难失能、计划生育特殊家庭老年人提供无偿或者低收费托养服务，收益用于支持机构内兜底保障对象养老服务及自身发展需要。
> 支持民办养老服务机构接收城乡特困老年人以及政府承担照料责任的其他老年人。

[第 25 条 · 公办及公建民营机构剩余床位开放 · 查看 Lean 形式化](文山壮族苗族自治州养老服务促进条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公办及公建民营机构剩余床位开放。政府投资兴办和公建民营机构在满足特困老年人集中供养需求后，才可以向社会开放剩余床位。 -/
inductive FacilityKind where
  | governmentFunded | publiclyBuiltPrivatelyRun | other
  deriving DecidableEq

def remainingBedsMayOpen (kind : FacilityKind) (supportNeedsMet : Bool) (remainingBeds : Nat) : Prop :=
  (kind = .governmentFunded ∨ kind = .publiclyBuiltPrivatelyRun) ∧
    supportNeedsMet = true ∧ 0 < remainingBeds

theorem publicOpening_requires_supply_and_capacity {kind : FacilityKind}
    {supportNeedsMet : Bool} {remainingBeds : Nat}
    (h : remainingBedsMayOpen kind supportNeedsMet remainingBeds) :
    supportNeedsMet = true ∧ 0 < remainingBeds := h.2

example : remainingBedsMayOpen .publiclyBuiltPrivatelyRun true 1 := by
  unfold remainingBedsMayOpen
  decide

example : ¬ remainingBedsMayOpen .governmentFunded false 5 := by
  unfold remainingBedsMayOpen
  decide

example : ¬ remainingBedsMayOpen .governmentFunded true 0 := by
  unfold remainingBedsMayOpen
  decide
```

</details>

> 第三十三条　养老服务机构与医疗机构应该开展双向合作，形成医疗护理与养老服务之间的转介机制，建立康复病床、医疗巡诊、预约就医、双向转诊、急诊急救以及远程会诊等医疗服务绿色通道。

[第 33 条 · 养老机构和医疗机构的合作安排 · 查看 Lean 形式化](文山壮族苗族自治州养老服务促进条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老机构和医疗机构的合作安排。养老机构与医疗机构应建立双向合作及医疗护理与养老服务的转介机制 -/
def elderCareReciprocalReferral (elderCareProvider medicalProvider reciprocalCooperation referralMechanism : Bool) : Bool :=
  elderCareProvider && medicalProvider && reciprocalCooperation && referralMechanism

theorem elderCareReciprocalReferralBoundary :
    elderCareReciprocalReferral true true true true = true ∧ elderCareReciprocalReferral true true true false = false := by decide

example : elderCareReciprocalReferral true true true true = true := by decide
example : elderCareReciprocalReferral true true true false = false := by decide
```

</details>

### [文山壮族苗族自治州城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97)

索引公布日 2025-11-28，施行日 2026-01-01。

> 第十一条　养犬人的姓名或者名称、联系方式、犬只饲养地等信息变更的，养犬人应当自信息变更之日起15日内向所在地的养犬登记部门或者养犬电子信息管理系统申请办理变更登记手续。

[第 11 条 · 第十一条 · 查看 Lean 形式化](文山壮族苗族自治州城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条。姓名或名称、联系方式、犬只饲养地等登记信息变更，自变更之日起十五日内通过条文指定渠道申请变更登记。 -/
def dogRegistrationUpdateSatisfied
    (informationChanged localRegistrationOffice electronicSystem : Bool) (elapsedDays : Nat) : Prop :=
  informationChanged = true →
    elapsedDays ≤ 15 ∧ (localRegistrationOffice = true ∨ electronicSystem = true)

theorem changed_information_requires_timely_application
    (localRegistrationOffice electronicSystem : Bool) (elapsedDays : Nat)
    (h : dogRegistrationUpdateSatisfied true localRegistrationOffice electronicSystem elapsedDays) :
    elapsedDays ≤ 15 ∧ (localRegistrationOffice = true ∨ electronicSystem = true) :=
  h rfl

example : dogRegistrationUpdateSatisfied true false true 15 := by
  unfold dogRegistrationUpdateSatisfied
  decide
example : ¬ dogRegistrationUpdateSatisfied true true false 16 := by
  unfold dogRegistrationUpdateSatisfied
  decide
example : ¬ dogRegistrationUpdateSatisfied true false false 15 := by
  unfold dogRegistrationUpdateSatisfied
  decide
```

</details>

> 第十二条　有下列情形之一的，养犬人应当在15日内向原登记机关申请办理变更或者注销登记，登记部门发现超过时限未办理变更或者注销登记的，注销其养犬登记证：
> （一）转让、迁出犬只的；
> （二）将犬只送交犬只收容留检场所不再饲养的；
> （三）犬只死亡、失踪或者被依法没收的；
> （四）法律、法规规定的其他情形。

[第 12 条 · 第十二条 · 查看 Lean 形式化](文山壮族苗族自治州城市养犬管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条。发生列明情形后十五日内向原登记机关申请变更或者注销登记。登记部门发现逾期未办理的，注销登记证。 -/
def dogRegistrationDispositionApplicationSatisfied
    (specifiedEvent originalAuthority changeRequested cancellationRequested : Bool) (elapsedDays : Nat) : Prop :=
  specifiedEvent = true →
    elapsedDays ≤ 15 ∧ originalAuthority = true ∧
      (changeRequested = true ∨ cancellationRequested = true)

def dogRegistrationCertificateCancellationRequired
    (specifiedEvent departmentDiscovered dispositionCompleted : Bool) (elapsedDays : Nat) : Prop :=
  specifiedEvent = true ∧ departmentDiscovered = true ∧ 15 < elapsedDays ∧
    dispositionCompleted = false

theorem registration_certificate_cancellation_after_overdue_discovery (elapsedDays : Nat) :
    dogRegistrationCertificateCancellationRequired true true false elapsedDays ↔
      15 < elapsedDays := by
  simp [dogRegistrationCertificateCancellationRequired]

example : dogRegistrationDispositionApplicationSatisfied true true false true 15 := by
  unfold dogRegistrationDispositionApplicationSatisfied
  decide
example : dogRegistrationCertificateCancellationRequired true true false 16 := by
  unfold dogRegistrationCertificateCancellationRequired
  decide
example : ¬ dogRegistrationCertificateCancellationRequired true false false 16 := by
  unfold dogRegistrationCertificateCancellationRequired
  decide
```

</details>

> 第十八条　农业农村部门对犬只狂犬病免疫证明统一管理，由养犬人按照下列规定携犬到动物诊疗机构或者县（市）人民政府指定的地点定期接种狂犬病疫苗，并取得狂犬病免疫证明：
> （一）在取得犬只之日起15日内；
> （二）幼犬自出生满3个月之日起15日内；
> （三）已接种的犬只在免疫有效期满前。

[第 18 条 · 免疫证明统一管理与申领环节 · 查看 Lean 形式化](文山壮族苗族自治州城市养犬管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免疫证明统一管理与申领环节。农业农村部门统一管理，养犬人从动物诊疗机构或县市政府指定地点取得证明 -/
def dogCertificateAdministration (dogKeeper veterinaryProvider countyDesignatedSite proofIssuedUnderAgricultureAdministration : Bool) : Bool :=
  dogKeeper && (veterinaryProvider || countyDesignatedSite) && proofIssuedUnderAgricultureAdministration

theorem dogCertificateAdministrationBoundary :
    dogCertificateAdministration true true true true = true ∧ dogCertificateAdministration true true true false = false := by decide

example : dogCertificateAdministration true true true true = true := by decide
example : dogCertificateAdministration true true true false = false := by decide
```

</details>

> 第十九条　农业农村部门指导动物诊疗机构或者县（市）人民政府指定的狂犬病疫苗接种机构建立犬只免疫档案。

[第 19 条 · 农业农村部门指导建档 · 查看 Lean 形式化](文山壮族苗族自治州城市养犬管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业农村部门指导建档。农业农村部门指导诊疗机构或县市指定接种机构建立犬只免疫档案 -/
def canineDocumentationGuidance (agriculturalAuthority veterinaryProvider countyDesignatedProvider guidesRecordCreation : Bool) : Bool :=
  agriculturalAuthority && (veterinaryProvider || countyDesignatedProvider) && guidesRecordCreation

theorem canineDocumentationGuidanceBoundary :
    canineDocumentationGuidance true true true true = true ∧ canineDocumentationGuidance true true true false = false := by decide

example : canineDocumentationGuidance true true true true = true := by decide
example : canineDocumentationGuidance true true true false = false := by decide
```

</details>

> 第二十四条　犬只收容留检场所应当做好免疫、消毒、检测等动物防疫工作，并采取有效措施防止犬只繁殖。

[第 24 条 · 收容留检场所防疫管理 · 查看 Lean 形式化](文山壮族苗族自治州城市养犬管理条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收容留检场所防疫管理。犬只收容留检场所承担动物防疫义务并采取防止繁殖的措施 -/
def dogShelterCompliance (dogShelter animalPreventionDutyFulfilled preventsBreeding : Bool) : Bool :=
  dogShelter && animalPreventionDutyFulfilled && preventsBreeding

theorem dogShelterComplianceBoundary :
    dogShelterCompliance true true true = true ∧ dogShelterCompliance true true false = false := by decide

example : dogShelterCompliance true true true = true := by decide
example : dogShelterCompliance true true false = false := by decide
```

</details>

> 第二十六条　被收容的无主犬只，经留观临床检查健康，接种狂犬病疫苗后适合被领养的，可以由符合登记条件的养犬人领养。

[第 26 条 · 收容无主犬领养的行政资格 · 查看 Lean 形式化](文山壮族苗族自治州城市养犬管理条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收容无主犬领养的行政资格。收容无主犬经留观确认健康并符合免疫和其他领养要求时，由符合登记条件者领养 -/
def shelteredDogAdoption (shelteredUnownedDog observationConfirmsHealth immunizationRequirementMet adoptionSuitability adopterMeetsRegistration : Bool) : Bool :=
  shelteredUnownedDog && observationConfirmsHealth && immunizationRequirementMet && adoptionSuitability && adopterMeetsRegistration

theorem shelteredDogAdoptionBoundary :
    shelteredDogAdoption true true true true true = true ∧ shelteredDogAdoption true true true true false = false := by decide

example : shelteredDogAdoption true true true true true = true := by decide
example : shelteredDogAdoption true true true true false = false := by decide
```

</details>

> 第三十条　本条例自2026年1月1日起施行。

[第 30 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [文山壮族苗族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647)

索引公布日 2022-11-30，施行日 2023-01-01。

> 第二十一条　国家机关、企事业单位以及其他社会组织应当将文明行为规范纳入本单位入职培训、岗位培训内容。
> 各窗口服务行业、单位应当将文明行为规范纳入职业规范要求和岗位培训内容，教育和督促工作人员做到言行文明、服务规范，发挥窗口的文明示范作用。
> 学校和其他教育机构应当将文明行为规范纳入教育内容，开展形式多样的文明教育实践活动，促进文明行为习惯的养成，提高教职工和学生文明素养。

[第 21 条 · 第一、二款所列培训和职业规范要求可同时适用 · 查看 Lean 形式化](文山壮族苗族自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款所列培训和职业规范要求可同时适用。适用第一款的单位须在入职与岗位培训纳入文明行为规范，窗口服务单位还须符合第二款的职业规范和岗位培训要求。 -/
def civilTrainingCompliant (generalUnit windowService induction post professional : Bool) : Prop :=
  (generalUnit = true → induction = true ∧ post = true) ∧
    (windowService = true → professional = true ∧ post = true)

theorem dualScopeTrainingRequiresInduction (induction : Bool)
    (h : civilTrainingCompliant true true induction true true) : induction = true :=
  (h.1 rfl).1

example : civilTrainingCompliant true true true true true := by
  unfold civilTrainingCompliant
  decide

example : ¬ civilTrainingCompliant true true true true false := by
  unfold civilTrainingCompliant
  decide
```

</details>

> 第二十八条　交通运输、环境卫生、物业等服务行业对服务区域内的不文明行为，可以予以劝阻、制止；劝阻或者制止无效的，可以及时报告有关行政执法部门。

[第 28 条 · 服务行业依本条报告的条件 · 查看 Lean 形式化](文山壮族苗族自治州文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务行业依本条报告的条件。服务区域内的不文明行为，经劝阻或制止无效，可以及时报告有关行政执法部门。 -/
def serviceIndustryMayReport (withinServiceArea uncivilBehavior persuasionFailed
    interventionFailed : Bool) : Prop :=
  withinServiceArea = true ∧ uncivilBehavior = true ∧
    (persuasionFailed = true ∨ interventionFailed = true)

theorem failedPersuasionAllowsReport (interventionFailed : Bool) :
    serviceIndustryMayReport true true true interventionFailed :=
  ⟨rfl, rfl, Or.inl rfl⟩

example : serviceIndustryMayReport true true false true := by
  unfold serviceIndustryMayReport
  decide

example : ¬ serviceIndustryMayReport false true true true := by
  unfold serviceIndustryMayReport
  decide
```

</details>

### [文山壮族苗族自治州河道管理条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c)

索引公布日 2022-12-01，施行日 2023-01-01。

> 第七条　自治州、县（市）人民政府依据流域或者区域设置的河道管理执法机构，负责流域或者区域的河道日常管理工作，构建流域跨地区和跨部门多样性的联合执法协作机制。

[第 7 条 · 流域区域机构的职责分工 · 查看 Lean 形式化](文山壮族苗族自治州河道管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流域区域机构的职责分工。州县市政府按流域区域设立机构负责辖区河道日常管理并建立跨地区跨部门联合执法机制 -/
def basinRiverEnforcementMandate (createdByPrefectureCountyGovernment riverWithinAssignedArea routineManagement crossRegionalAgencyCooperation : Bool) : Bool :=
  createdByPrefectureCountyGovernment && riverWithinAssignedArea && routineManagement && crossRegionalAgencyCooperation

theorem basinRiverEnforcementMandateBoundary :
    basinRiverEnforcementMandate true true true true = true ∧ basinRiverEnforcementMandate true true true false = false := by decide

example : basinRiverEnforcementMandate true true true true = true := by decide
example : basinRiverEnforcementMandate true true true false = false := by decide
```

</details>

> 第十五条　修建拦河闸坝等工程取用水的，应当同步设计建设生态流量下泄设施，安装监测设备，按照有关规定要求保证下泄生态流量。
> 已建成的取用水工程，未建生态下泄流量设施或者生态下泄流量设施不符合要求的，应当限期修建或者改造。

[第 15 条 · 已建成取用水工程的生态下泄流量设施 · 查看 Lean 形式化](文山壮族苗族自治州河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已建成取用水工程的生态下泄流量设施。缺少设施或者设施不符合要求的，须限期修建或改造。 -/
def ecologicalReleaseRetrofitRequired (facilityExists meetsRequirements : Bool) : Bool :=
  !facilityExists || !meetsRequirements

theorem compliant_facility_needs_no_retrofit (existsFlag meetsRequirements : Bool)
    (h : existsFlag = true ∧ meetsRequirements = true) :
    ecologicalReleaseRetrofitRequired existsFlag meetsRequirements = false := by
  simp [ecologicalReleaseRetrofitRequired, h.1, h.2]

example : ecologicalReleaseRetrofitRequired true false = true := by decide
example : ecologicalReleaseRetrofitRequired true true = false := by decide
```

</details>

> 第二十八条　在自治州内各级行政分区的边界河和跨界河上开展河道整治和修建引水、排水、阻水、蓄水工程，需经双方或多方协商同意后，报共同的上一级水行政主管部门批准实施。
> 未经协商同意和未报经共同的上一级水行政主管部门批准的，不得单方修建。

[第 28 条 · 自治州内各级行政分区的边界河、跨界河整治及指定工程 · 查看 Lean 形式化](文山壮族苗族自治州河道管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州内各级行政分区的边界河、跨界河整治及指定工程。有关各方协商同意后，须报共同上一级水行政主管部门批准。 -/
def boundaryRiverProcedureSatisfied (partiesAgreed commonSuperiorApproved : Bool) : Bool :=
  partiesAgreed && commonSuperiorApproved

theorem boundary_river_needs_agreement_and_approval (agreed approved : Bool)
    (h : boundaryRiverProcedureSatisfied agreed approved = true) :
    agreed = true ∧ approved = true := by
  simpa [boundaryRiverProcedureSatisfied] using h

example : boundaryRiverProcedureSatisfied true true = true := by decide
example : boundaryRiverProcedureSatisfied true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [文山壮族苗族自治州乡村清洁条例](原文/文山壮族苗族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90c4c78830d8) | 21 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录14003.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14020.lean#L10) · [第 5 条 · 机构身份与应办事项记录](条文补录14020.lean#L28) · [第 6 条 · 适用语境与履行义务](条文补录14028.lean#L11) · [第 7 条 · 机构身份与职责记录](条文补录14020.lean#L46) · [第 8 条 · 列举前两项归类核对](条文补录14014.lean#L11) · [9](文山壮族苗族自治州乡村清洁条例.lean#L11) · [第 10 条 · 明示办理依据和办理记录](条文补录14005.lean#L12) · [第 11 条 · 明示办理依据和办理记录](条文补录14005.lean#L29) · [第 12 条 · 指定主体实际经办的核对](条文补录14019.lean#L10) · [13](文山壮族苗族自治州乡村清洁条例.lean#L27) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 18 条 · 机构身份与应办事项记录](条文补录14020.lean#L64) · [第 19 条 · 处理依据转引核对](条文补录14009.lean#L11) · [20](文山壮族苗族自治州乡村清洁条例.lean#L61) · [第 21 条 · 何时开始施行](条文补录14201.lean#L14) |
| [文山壮族苗族自治州人民代表大会及其常务委员会立法条例](原文/文山壮族苗族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b2b85066610) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [8](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L33) · [9](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L60) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 18 条 · 派员职责核对](条文补录2801.lean#L13) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 过半数](条文补录101.lean#L13) · [第 23 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 25 条 · 报告报送要求](条文补录2401.lean#L11) · [第 26 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 可选行为记录](条文补录9901.lean#L12) · [第 29 条 · 可选办理方式](条文补录3101.lean#L54) · [30](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L82) · [第 31 条 · 派员职责核对](条文补录2801.lean#L26) · [第 32 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 33 条 · 阶段义务](条文补录501.lean#L28) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 过半数](条文补录101.lean#L26) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 37 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 38 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [39](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L111) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 41 条 · 期限余量](数值规则.lean#L11) · [42](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L128) · [第 43 条 · 日数余量](条文补录001.lean#L14) · [第 44 条 · 日数余量](条文补录001.lean#L28) · [45](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L171) · [第 46 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 47 条 · 条件义务](条文补录401.lean#L28) · [第 48 条 · 数量下限](条文补录101.lean#L39) · [第 49 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 50 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 51 条 · 主体许可行为](条文补录901.lean#L25) · [52](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L185) · [第 53 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 54 条 · 义务](行为规范001.lean#L16) · [第 55 条 · 义务](行为规范001.lean#L20) · [56](文山壮族苗族自治州人民代表大会及其常务委员会立法条例.lean#L216) |
| [文山壮族苗族自治州养老服务促进条例](原文/文山壮族苗族自治州养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录14027.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14028.lean#L28) · [第 4 条 · 机构身份与应办事项记录](条文补录14020.lean#L82) · [第 5 条 · 指定主体实际经办的核对](条文补录14019.lean#L27) · [第 6 条 · 工作措施与目标分列核对](条文补录14022.lean#L12) · [第 7 条 · 机构身份与应办事项记录](条文补录14020.lean#L100) · [第 8 条 · 适用语境与履行义务](条文补录14028.lean#L45) · [第 9 条 · 机构身份与应办事项记录](条文补录14020.lean#L118) · [第 10 条 · 机构身份与应办事项记录](条文补录14020.lean#L136) · [第 11 条 · 适用语境与履行义务](条文补录14028.lean#L62) · [第 12 条 · 指定事件之后的办理记录](条文补录14013.lean#L10) · [第 13 条 · 转引依据与办理记录](条文补录14017.lean#L10) · [第 14 条 · 机构身份与应办事项记录](条文补录14020.lean#L154) · [第 15 条 · 机构身份与应办事项记录](条文补录14020.lean#L172) · [第 16 条 · 同句分段核对禁止与禁止](条文补录14021.lean#L12) · [第 17 条 · 机构身份与应办事项记录](条文补录14020.lean#L190) · [第 18 条 · 机构身份与应办事项记录](条文补录14020.lean#L208) · [第 19 条 · 同句分段核对义务与义务](条文补录14021.lean#L30) · [第 20 条 · 机构身份与应办事项记录](条文补录14020.lean#L226) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 22 条 · 工作措施与目标分列核对](条文补录14022.lean#L31) · [第 23 条 · 按项核对政策支持](条文补录14015.lean#L12) · [24](文山壮族苗族自治州养老服务促进条例.lean#L11) · [25](文山壮族苗族自治州养老服务促进条例.lean#L42) · [第 26 条 · 机构身份与应办事项记录](条文补录14020.lean#L244) · [第 27 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 28 条 · 列举禁令的行为命中](条文补录14012.lean#L12) · [第 29 条 · 机构身份与应办事项记录](条文补录14020.lean#L262) · [第 30 条 · 适用语境与履行义务](条文补录14028.lean#L79) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [33](文山壮族苗族自治州养老服务促进条例.lean#L83) · [第 34 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L69) · [第 35 条 · 同一义务下的连续要求记录](条文补录14002.lean#L11) · [第 36 条 · 机构身份与应办事项记录](条文补录14020.lean#L280) · [第 37 条 · 机构身份与应办事项记录](条文补录14020.lean#L298) · [第 38 条 · 机构身份与应办事项记录](条文补录14020.lean#L316) · [第 39 条 · 完整前件与适用依据分支](条文补录14801.lean#L11) · [第 40 条 · 工作措施与目标分列核对](条文补录14022.lean#L50) · [第 41 条 · 机构身份与应办事项记录](条文补录14020.lean#L334) · [第 42 条 · 机构身份与应办事项记录](条文补录14020.lean#L352) · [第 43 条 · 机构身份与应办事项记录](条文补录14020.lean#L370) · [第 44 条 · 处分对象及认定核对](条文补录14009.lean#L29) · [第 45 条 · 刑事责任分支](条文补录14026.lean#L13) · [第 46 条 · 处理依据转引核对](条文补录14009.lean#L47) · [第 47 条 · 何时开始施行](条文补录14201.lean#L28) |
| [文山壮族苗族自治州城市养犬管理条例](原文/文山壮族苗族自治州城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b070280f73d97) | 30 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14028.lean#L96) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 5 条 · 机构身份与应办事项记录](条文补录14020.lean#L388) · [第 6 条 · 明列经办方与办理记录](条文补录14001.lean#L12) · [第 7 条 · 同句分段核对义务与义务](条文补录14021.lean#L48) · [第 8 条 · 机构身份与应办事项记录](条文补录14020.lean#L406) · [第 9 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 10 条 · 两处明示条件及对应事项核对](条文补录14007.lean#L12) · [11](文山壮族苗族自治州城市养犬管理条例.lean#L11) · [12](文山壮族苗族自治州城市养犬管理条例.lean#L37) · [第 13 条 · 完整前件与应办分支](条文补录14008.lean#L11) · [第 14 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 15 条 · 逐项要求的履行记录](条文补录14012.lean#L29) · [第 16 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 17 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L9) · [18](文山壮族苗族自治州城市养犬管理条例.lean#L82) · [19](文山壮族苗族自治州城市养犬管理条例.lean#L99) · [第 20 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [第 21 条 · 指定主体实际经办的核对](条文补录14019.lean#L44) · [第 22 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 23 条 · 明示承办与办理环节](条文补录14004.lean#L10) · [24](文山壮族苗族自治州城市养犬管理条例.lean#L113) · [第 25 条 · 应为事项正反记录核对](条文补录14006.lean#L12) · [26](文山壮族苗族自治州城市养犬管理条例.lean#L127) · [第 27 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 28 条 · 处分对象及认定核对](条文补录14009.lean#L65) · [第 29 条 · 处理依据转引核对](条文补录14009.lean#L83) · [30](施行日期.lean#L1) |
| [文山壮族苗族自治州文明行为促进条例](原文/文山壮族苗族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857a980f7a6647) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14027.lean#L26) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14016.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 机构身份与职责记录](条文补录14020.lean#L424) · [第 6 条 · 机构身份与应办事项记录](条文补录14020.lean#L442) · [第 7 条 · 机构身份与应办事项记录](条文补录14020.lean#L460) · [第 8 条 · 机构身份与应办事项记录](条文补录14020.lean#L478) · [第 9 条 · 适用语境与履行义务](条文补录14028.lean#L113) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 11 条 · 首项核对政策支持](条文补录17501.lean#L33) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 14 条 · 列举事项的分项归属](条文补录14012.lean#L46) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 17 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L113) · [第 18 条 · 机构身份与应办事项记录](条文补录14020.lean#L496) · [第 19 条 · 机构身份与应办事项记录](条文补录14020.lean#L514) · [第 20 条 · 正向行为及其限定核对](条文补录14024.lean#L12) · [21](文山壮族苗族自治州文明行为促进条例.lean#L11) · [第 22 条 · 同一义务下的连续要求记录](条文补录14002.lean#L28) · [第 23 条 · 机构身份与应办事项记录](条文补录14020.lean#L532) · [第 24 条 · 正向行为及其限定核对](条文补录14024.lean#L28) · [第 25 条 · 适用语境与履行义务](条文补录14028.lean#L130) · [第 26 条 · 机构身份与应办事项记录](条文补录14020.lean#L550) · [第 27 条 · 机构身份与可选事项记录](条文补录14020.lean#L568) · [28](文山壮族苗族自治州文明行为促进条例.lean#L34) · [第 29 条 · 社会公开](条文补录14023.lean#L13) · [第 30 条 · 处理依据转引核对](条文补录14009.lean#L101) · [第 31 条 · 刑事责任分支](条文补录14026.lean#L26) · [第 32 条 · 处分对象及认定核对](条文补录14009.lean#L119) · [第 33 条 · 何时开始施行](条文补录14201.lean#L42) |
| [文山壮族苗族自治州河道管理条例](原文/文山壮族苗族自治州河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857ad126be671c) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L65) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14016.lean#L30) · [第 3 条 · 同一义务下的连续要求记录](条文补录14002.lean#L45) · [第 4 条 · 指定主体实际经办的核对](条文补录14019.lean#L61) · [第 5 条 · 主语或事项与履行记录](条文补录14010.lean#L12) · [第 6 条 · 列举前两项归类核对](条文补录14014.lean#L28) · [7](文山壮族苗族自治州河道管理条例.lean#L55) · [第 8 条 · 适用语境与履行义务](条文补录14028.lean#L147) · [第 9 条 · 适用语境与履行义务](条文补录14028.lean#L164) · [第 10 条 · 指定主体实际经办的核对](条文补录14019.lean#L78) · [第 11 条 · 同句分段核对义务与义务](条文补录14021.lean#L66) · [第 12 条 · 适用语境与禁止行为](条文补录14028.lean#L181) · [第 13 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 14 条 · 制度运行与推行核对](条文补录14018.lean#L11) · [15](文山壮族苗族自治州河道管理条例.lean#L11) · [第 16 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L50) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 18 条 · 同一义务下的连续要求记录](条文补录14002.lean#L62) · [第 19 条 · 完整前件与应办分支](条文补录14008.lean#L28) · [第 20 条 · 指定主体实际经办的核对](条文补录14019.lean#L95) · [第 21 条 · 首项核对明列禁止](条文补录17501.lean#L54) · [第 22 条 · 适用语境与履行义务](条文补录14028.lean#L198) · [第 23 条 · 适用语境与履行义务](条文补录14028.lean#L215) · [第 24 条 · 完整前件与应办分支](条文补录14008.lean#L45) · [第 25 条 · 两处明示条件及对应事项核对](条文补录14007.lean#L30) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 27 条 · 适用语境与履行义务](条文补录14028.lean#L232) · [28](文山壮族苗族自治州河道管理条例.lean#L28) · [第 29 条 · 刑事责任分支](条文补录14026.lean#L39) · [第 30 条 · 本项后果与明列前提下的赔偿和致损归属核对](条文补录19301.lean#L10) · [第 31 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L11) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 33 条 · 责令事项核对](条文补录14025.lean#L12) · [第 34 条 · 何时开始施行](条文补录23801.lean#L14) |
