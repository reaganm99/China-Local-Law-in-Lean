# 怒江傈僳族自治州地方性法规

[返回云南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 5 件**　共归档 5 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 192 / 192 个可计条号，其中 188 条涉及具体规则，另有 4 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [怒江傈僳族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196606570240e02)

索引公布日 2025-04-02，施行日 2025-04-02。

> 第二条　自治州地方性法规、自治条例和单行条例（以下统称法规）的制定、修改和废止，适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。涵盖自治州三类法规的制定、修改和废止 -/
inductive RegulationCategory where
  | localRegulation | autonomyRegulation | separateRegulation | other

inductive LegislativeAction where
  | enact | amend | repeal | interpret

def ordinanceApplies : RegulationCategory → LegislativeAction → Bool
  | .other, _ | _, .interpret => false
  | _, _ => true

theorem localRegulationRepealCovered :
    ordinanceApplies .localRegulation .repeal = true := rfl

example : ordinanceApplies .autonomyRegulation .amend = true := rfl
example : ordinanceApplies .other .enact = false := rfl
```

</details>

> 第八条　自治州人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究法规案的职权。

[第 8 条 · 有关委员会职权 · 查看 Lean 形式化](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关委员会职权。自治州人大专门委员会和常委会工作委员会依法审议、研究法规案 -/
inductive BillActor where
  | congressSpecialCommittee | standingCommitteeWorkingCommittee | other

inductive BillFunction where
  | deliberate | study | approve

def committeeBillPower (actsLawfully : Bool) : BillActor → BillFunction → Bool
  | .other, _ | _, .approve => false
  | _, _ => actsLawfully

theorem specialCommitteeMayDeliberate :
    committeeBillPower true .congressSpecialCommittee .deliberate = true := rfl

example : committeeBillPower true .standingCommitteeWorkingCommittee .study = true := rfl
example : committeeBillPower true .other .deliberate = false := rfl
```

</details>

> 第九条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。

[第 9 条 · 会议议程一般规则 · 查看 Lean 形式化](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议议程一般规则。以立法规划、年度立法计划等统筹工作，未列入年度计划的项目一般不列入议程 -/
inductive AgendaRule where
  | ordinarilyOmit | noOmissionUnderAnnualPlanRule
  deriving DecidableEq

def annualPlanAgendaRule (onAnnualPlan : Bool) : AgendaRule :=
  if onAnnualPlan then .noOmissionUnderAnnualPlanRule else .ordinarilyOmit

theorem unplannedProjectNormallyOmitted :
    annualPlanAgendaRule false = .ordinarilyOmit := rfl

example : annualPlanAgendaRule false ≠ .noOmissionUnderAnnualPlanRule := by decide
example : annualPlanAgendaRule true = .noOmissionUnderAnnualPlanRule := rfl
```

</details>

> 第三十条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会办公室整理后，形成简报，发送常务委员会会议并分送法制和监察司法委员会、法制工作委员会及其他有关委员会。

[第 30 条 · 审议意见记录与简报 · 查看 Lean 形式化](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审议意见记录与简报。工作人员全面准确记录分组意见，常委会办公室整理成简报并发送会议及分送相关委员会 -/
structure DeliberationBrief where
  staffRecordedCompletely : Bool
  staffRecordedAccurately : Bool
  officeCompiledBrief : Bool
  sentToMeeting : Bool
  sentToLegalAndSupervisoryJudicialCommittee : Bool
  sentToLegislativeWorkingCommittee : Bool
  sentToOtherRelevantCommittees : Bool

def briefingDutiesFulfilled (report : DeliberationBrief) : Bool :=
  report.staffRecordedCompletely && report.staffRecordedAccurately &&
  report.officeCompiledBrief && report.sentToMeeting &&
  report.sentToLegalAndSupervisoryJudicialCommittee &&
  report.sentToLegislativeWorkingCommittee && report.sentToOtherRelevantCommittees

theorem legislativeWorkingCommitteeReceivesBrief (report : DeliberationBrief)
    (fulfilled : briefingDutiesFulfilled report = true) :
    report.sentToLegislativeWorkingCommittee = true := by
  simp [briefingDutiesFulfilled, Bool.and_eq_true] at fulfilled
  exact fulfilled.1.2

example : briefingDutiesFulfilled ⟨true, true, true, true, true, true, true⟩ = true := rfl
example : briefingDutiesFulfilled ⟨true, true, true, true, true, false, true⟩ = false := rfl
```

</details>

> 第三十九条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制和监察司法委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。

[第 39 条 · 第三次及其后的审议 · 查看 Lean 形式化](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三次及其后的审议。法制和监察司法委员会报告修改情况，分组会议审议修改稿 -/
inductive LaterReadingDuties where
  | reportAndGroupDeliberation | outsideArticle
  deriving DecidableEq

def draftReadingDuties (readingNumber : Nat) : LaterReadingDuties :=
  if 3 ≤ readingNumber then .reportAndGroupDeliberation else .outsideArticle

theorem laterReadingsRequireBothSteps (readingNumber : Nat) (later : 3 ≤ readingNumber) :
    draftReadingDuties readingNumber = .reportAndGroupDeliberation := by
  simp [draftReadingDuties, later]

example : draftReadingDuties 4 = .reportAndGroupDeliberation := rfl
example : draftReadingDuties 2 = .outsideArticle := rfl
```

</details>

> 第四十二条　报请批准的法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制和监察司法委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由自治州人民代表大会或者常务委员会审议通过后，重新报请批准。

[第 42 条 · 退回后的重新报批 · 查看 Lean 形式化](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退回后的重新报批。由法制和监察司法委员会或有关委员会依意见审议修改并报告，经主任会议决定及州人大或常委会审议通过后重新报批 -/
structure ReturnedRegulationProcedure where
  returnedByProvincialStandingCommittee : Bool
  relevantCommitteeDeliberated : Bool
  revisedInLightOfProvincialComments : Bool
  committeeReported : Bool
  directorsMeetingDecided : Bool
  congressOrStandingCommitteeAdopted : Bool

def readyToResubmit (procedure : ReturnedRegulationProcedure) : Bool :=
  procedure.returnedByProvincialStandingCommittee && procedure.relevantCommitteeDeliberated &&
  procedure.revisedInLightOfProvincialComments && procedure.committeeReported &&
  procedure.directorsMeetingDecided && procedure.congressOrStandingCommitteeAdopted

theorem resubmissionRequiresDirectorsDecision (procedure : ReturnedRegulationProcedure)
    (ready : readyToResubmit procedure = true) :
    procedure.directorsMeetingDecided = true := by
  simp [readyToResubmit, Bool.and_eq_true] at ready
  exact ready.1.2

example : readyToResubmit ⟨true, true, true, true, true, true⟩ = true := rfl
example : readyToResubmit ⟨true, true, true, true, false, true⟩ = false := rfl
```

</details>

> 第四十五条　自治州人民代表大会及其常务委员会制定的法规的解释权属于常务委员会。常务委员会对法规的解释同法规具有同等效力。

[第 45 条 · 解释机关与效力 · 查看 Lean 形式化](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L146)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 解释机关与效力。州人大常委会解释州人大及其常委会制定的法规，其解释与法规同等效力 -/
inductive RegulationInstitution where
  | prefecturalCongress | prefecturalStandingCommittee | outsideInstitution

def interpretationHasRegulationEffect : RegulationInstitution → RegulationInstitution → Bool
  | .outsideInstitution, _ => false
  | _, .prefecturalStandingCommittee => true
  | _, _ => false

theorem standingCommitteeInterpretationHasEqualEffect :
    interpretationHasRegulationEffect .prefecturalCongress .prefecturalStandingCommittee = true := rfl

example : interpretationHasRegulationEffect
    .prefecturalStandingCommittee .prefecturalStandingCommittee = true := rfl
example : interpretationHasRegulationEffect
    .prefecturalCongress .prefecturalCongress = false := rfl
```

</details>

> 第五十二条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本州行政区域或者有关区域内实施。

[第 52 条 · 区域协同立法 · 查看 Lean 形式化](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L167)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协同立法。州人大及常委会可依区域协调发展需要，与有关设区市、自治州的同类机关建立机制、协同立法并在本州或有关区域实施 -/
inductive CoordinatingPeer where
  | relevantDistrictedCityLegislature | relevantAutonomousPrefectureLegislature | other

inductive ImplementationArea where
  | thisPrefecture | relevantRegion | unrelatedRegion

def regionalLegislationPermitted (coordinationNeeded : Bool) :
    CoordinatingPeer → ImplementationArea → Bool
  | .other, _ | _, .unrelatedRegion => false
  | _, _ => coordinationNeeded

theorem districtedCityCanParticipate :
    regionalLegislationPermitted true .relevantDistrictedCityLegislature .relevantRegion = true := rfl

example : regionalLegislationPermitted
    true .relevantAutonomousPrefectureLegislature .thisPrefecture = true := rfl
example : regionalLegislationPermitted
    false .relevantDistrictedCityLegislature .thisPrefecture = false := rfl
```

</details>

> 第五十七条　本条例自公布之日起施行。

[第 57 条 · 施行日期 · 查看 Lean 形式化](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L191)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。条例自公布之日起施行，归档索引记载公布日为2025年4月2日 -/
def regulationStartReached (dateYYYYMMDD : Nat) : Bool :=
  decide (20250402 ≤ dateYYYYMMDD)

theorem publicationDateBoundary :
    regulationStartReached 20250402 = true ∧ regulationStartReached 20250401 = false :=
  ⟨rfl, rfl⟩

example : regulationStartReached 20250403 = true := rfl
example : regulationStartReached 20250401 = false := rfl
```

</details>

### [怒江傈僳族自治州城乡环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d)

索引公布日 2019-10-31，施行日 2020-01-01。

> 第三条　城乡环境卫生管理工作坚持统一领导、分级负责、部门配合、属地管理、公众参与、社会监督的原则。

[第 3 条 · 全文 · 查看 Lean 形式化](怒江傈僳族自治州城乡环境卫生管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。城乡环境卫生管理同时贯彻统一领导、分级负责、部门配合、属地管理、公众参与及社会监督。 -/
def sanitationGovernance3 (unifiedLeadership levelResponsibility departmentalCooperation territorialManagement publicParticipation publicOversight : Bool) : Bool := unifiedLeadership && levelResponsibility && departmentalCooperation && territorialManagement && publicParticipation && publicOversight
theorem sanitationGovernance3Positive : sanitationGovernance3 true true true true true true = true := rfl
example : sanitationGovernance3 true true true true true true = true := rfl
example : sanitationGovernance3 true true true true true false = false := rfl
```

</details>

> 第二十八条　违反本条例第十三条第一款规定的，由县（市）人民政府住房和城乡建设行政主管部门责令限期改正，并可以处5000元以上3万元以下罚款；违反第二款规定的，处5000元以上5万元以下罚款。

[第 28 条 · 第二十八条 · 查看 Lean 形式化](怒江傈僳族自治州城乡环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十八条。区分第十三条第一款服务义务与第二款沿途丢弃遗撒禁止义务，建模各自罚款是否必处及其区间 -/
inductive Art28Violation where
  | serviceDuties
  | dumpingInTransit

def art28FineAllowed (violation : Art28Violation) (fineYuan : Option Nat) : Bool :=
  match violation, fineYuan with
  | .serviceDuties, none => true
  | .serviceDuties, some amount => decide (5000 ≤ amount ∧ amount ≤ 30000)
  | .dumpingInTransit, none => false
  | .dumpingInTransit, some amount => decide (5000 ≤ amount ∧ amount ≤ 50000)

theorem art28_optional_and_mandatory_fine :
    art28FineAllowed .serviceDuties (some 30000) = true ∧
    art28FineAllowed .dumpingInTransit (some 30000) = true ∧
    art28FineAllowed .serviceDuties none = true ∧
    art28FineAllowed .dumpingInTransit none = false := by decide

example : art28FineAllowed .dumpingInTransit (some 50000) = true := by decide
example : art28FineAllowed .serviceDuties (some 50000) = false := by decide
```

</details>

> 第三十一条　违反本条例第十七条规定的，由县（市）人民政府住房和城乡建设行政主管部门责令限期改正，并处1万元以上10万元以下罚款；拒不改正的，责令停工整治。

[第 31 条 · 第三十一条 · 查看 Lean 形式化](怒江傈僳族自治州城乡环境卫生管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十一条。违反第十七条时须责令限期改正并处一万元以上十万元以下罚款，拒不改正时还须责令停工整治 -/
def art31MeasuresMet (orderedTimelyCorrection refusedCorrection orderedWorkStoppage : Bool)
    (fineYuan : Nat) : Bool :=
  orderedTimelyCorrection && decide (10000 ≤ fineYuan ∧ fineYuan ≤ 100000) &&
    (!refusedCorrection || orderedWorkStoppage)

theorem art31_refusal_requires_stop_order (orderedTimelyCorrection : Bool) (fineYuan : Nat) :
    art31MeasuresMet orderedTimelyCorrection true false fineYuan = false := by
  simp [art31MeasuresMet]

example : art31MeasuresMet true true true 10000 = true := by decide
example : art31MeasuresMet true true false 10000 = false := by decide
example : art31MeasuresMet true false false 100001 = false := by decide
```

</details>

### [怒江傈僳族自治州怒江美丽公路路域环境管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7)

索引公布日 2021-10-30，施行日 2022-01-01。

> 第十三条　绿道内禁止下列行为：
> （一）摆摊设点、堆放物品；
> （二）放养牲畜；
> （三）未经批准行驶机动车；
> （四）破坏、污染绿道。

[第 13 条 · 第三项机动车通行 · 查看 Lean 形式化](怒江傈僳族自治州怒江美丽公路路域环境管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项机动车通行。绿道内不得未经批准行驶机动车。 -/
def violatesGreenwayVehicleRule (onGreenway drivingMotorVehicle approved : Bool) : Prop :=
  onGreenway = true ∧ drivingMotorVehicle = true ∧ approved = false

theorem approved_vehicle_exempt (onGreenway drivingMotorVehicle : Bool) :
    ¬ violatesGreenwayVehicleRule onGreenway drivingMotorVehicle true := by
  intro violation
  exact (by decide : ¬ true = false) violation.2.2

example : violatesGreenwayVehicleRule true true false := by
  unfold violatesGreenwayVehicleRule
  decide

example : ¬ violatesGreenwayVehicleRule false true false := by
  unfold violatesGreenwayVehicleRule
  decide
```

</details>

> 第十六条　违反本条例第十三条规定的，由公路管理机构责令改正，并按照下列规定进行处罚：
> （一）违反第一项、第二项规定的，予以警告，可以处50元以上200元以下罚款；
> （二）违反第三项规定的，处200元以上1000元以下罚款；
> （三）违反第四项规定情节较轻的，予以警告；情节较重的，处100元以上500元以下罚款；造成绿道损坏、污染或者影响绿道畅通的，处500元以上2000元以下罚款。

[第 16 条 · 第二项机动车违法罚款 · 查看 Lean 形式化](怒江傈僳族自治州怒江美丽公路路域环境管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项机动车违法罚款。因未经批准在绿道内行驶机动车，处二百元以上一千元以下罚款。 -/
def isVehicleFineInRange (yuan : Nat) : Prop := 200 ≤ yuan ∧ yuan ≤ 1000

theorem vehicle_fine_above_999 (yuan : Nat) (inRange : isVehicleFineInRange yuan)
    (above : 999 < yuan) : yuan = 1000 := by
  exact Nat.le_antisymm inRange.2 above

example : isVehicleFineInRange 200 := by unfold isVehicleFineInRange; decide
example : ¬ isVehicleFineInRange 1001 := by unfold isVehicleFineInRange; decide
```

</details>

### [怒江傈僳族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15)

索引公布日 2023-12-04，施行日 2024-01-01。

> 第十九条　州、县（市）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划以及年度计划，推动文明行为促进工作与经济社会协调发展，所需经费纳入本级财政预算。

[第 19 条 · 州、县（市）政府的规划、年度计划与预算义务 · 查看 Lean 形式化](怒江傈僳族自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州、县（市）政府的规划、年度计划与预算义务。文明行为促进工作应纳入国民经济和社会发展规划及年度计划，所需经费应纳入本级财政预算。 -/
def article19InclusionSatisfied (inDevelopmentPlan inAnnualPlan inOwnBudget : Bool) : Bool :=
  inDevelopmentPlan && inAnnualPlan && inOwnBudget

theorem article19_requires_all_three_inclusions
    (development annual budget : Bool) :
    article19InclusionSatisfied development annual budget = true ↔
      development = true ∧ annual = true ∧ budget = true := by
  cases development <;> cases annual <;> cases budget <;> decide

example : article19InclusionSatisfied true true true = true := rfl
example : article19InclusionSatisfied true true false = false := rfl
```

</details>

> 第二十二条　国家机关、企业事业单位以及其他社会组织应当将文明行为规范纳入本单位职业规范要求，并将文明行为培训纳入本单位入职培训、岗位培训内容。

[第 22 条 · 单位内部职业规范及两类培训 · 查看 Lean 形式化](怒江傈僳族自治州文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位内部职业规范及两类培训。国家机关、企业事业单位以及其他社会组织须将文明行为规范纳入职业规范要求，并将文明行为培训纳入入职培训和岗位培训。 -/
def article22InternalRequirementsSatisfied
    (inProfessionalRules inOnboarding inJobTraining : Bool) : Bool :=
  inProfessionalRules && inOnboarding && inJobTraining

theorem article22_requires_both_training_contexts (onboarding jobTraining : Bool) :
    article22InternalRequirementsSatisfied true onboarding jobTraining = true ↔
      onboarding = true ∧ jobTraining = true := by
  cases onboarding <;> cases jobTraining <;> decide

example : article22InternalRequirementsSatisfied true true true = true := rfl
example : article22InternalRequirementsSatisfied true false true = false := rfl
example : article22InternalRequirementsSatisfied false true true = false := rfl
```

</details>

> 第三十二条　本条例自2024年1月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20240101 day

theorem boundary : ¬ started 20231231 ∧ started 20240101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [怒江傈僳族自治州非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11)

国家库镜像公布日 2020-10-29，施行日 2021-01-01。

> 第三十七条　州、县（市）人民政府要履行非物质文化遗产代表性项目和代表性传承人的保护和管理职责。
> 州人民政府应当补助州级非物质文化遗产代表性项目的代表性传承人传承经费每人每年不低于省级代表性传承人补助经费的60%。对因生活确有困难而无法正常开展传承活动的代表性传承人，适当给予生活补助。
> 县（市）级代表性传承人的传承补助标准由本级人民政府参照执行。
> 非物质文化遗产代表性项目的代表性传承人因年老、疾病等而丧失传承能力，难以履行传承义务者，经文化行政主管部门核实后，重新认定该项目的代表性传承人，原代表性传承人继续保留有关待遇。

[第 37 条 · 传承经费补助比例 · 查看 Lean 形式化](怒江傈僳族自治州非物质文化遗产保护条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- reference 为省级补助金额。不对资格、经费核定方法或生活补助作判断。 -/
def meetsShare (reference paid : Nat) : Prop := reference * 60 ≤ paid * 100

theorem minimum_rounded_up (reference paid : Nat) :
    meetsShare reference paid ↔ (reference * 60 + 99) / 100 ≤ paid := by
  unfold meetsShare
  omega

example : meetsShare 100 60 := by unfold meetsShare; decide
example : ¬ meetsShare 101 60 := by unfold meetsShare; decide
example : meetsShare 101 61 := by unfold meetsShare; decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [怒江傈僳族自治州人民代表大会及其常务委员会立法条例](原文/怒江傈僳族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196606570240e02) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [8](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L32) · [9](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L53) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 18 条 · 派员职责核对](条文补录2801.lean#L13) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 过半数](条文补录101.lean#L13) · [第 23 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 25 条 · 报告报送要求](条文补录2401.lean#L11) · [第 26 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 可选行为记录](条文补录9901.lean#L12) · [第 29 条 · 可选办理方式](条文补录3101.lean#L54) · [30](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L71) · [第 31 条 · 派员职责核对](条文补录2801.lean#L26) · [第 32 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 33 条 · 阶段义务](条文补录501.lean#L28) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 过半数](条文补录101.lean#L26) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 37 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 38 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [39](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L100) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 41 条 · 期限余量](数值规则.lean#L11) · [42](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L119) · [第 43 条 · 日数余量](条文补录001.lean#L14) · [第 44 条 · 日数余量](条文补录001.lean#L28) · [45](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L146) · [第 46 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 47 条 · 条件义务](条文补录401.lean#L28) · [第 48 条 · 数量下限](条文补录101.lean#L39) · [第 49 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 50 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 51 条 · 主体许可行为](条文补录901.lean#L25) · [52](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L167) · [第 53 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 54 条 · 义务](行为规范001.lean#L16) · [第 55 条 · 义务](行为规范001.lean#L20) · [第 56 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [57](怒江傈僳族自治州人民代表大会及其常务委员会立法条例.lean#L191) |
| [怒江傈僳族自治州城乡环境卫生管理条例](原文/怒江傈僳族自治州城乡环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5ac0f94a351d) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14026.lean#L11) · [3](怒江傈僳族自治州城乡环境卫生管理条例.lean#L64) · [第 4 条 · 指定主体实际经办的核对](条文补录14016.lean#L10) · [第 5 条 · 指定主体实际经办的核对](条文补录14016.lean#L27) · [第 6 条 · 指定主体实际经办的核对](条文补录14016.lean#L44) · [第 7 条 · 制度运行与推行核对](条文补录14801.lean#L11) · [第 8 条 · 同一义务下的连续要求记录](条文补录14001.lean#L11) · [第 9 条 · 机构身份与应办事项记录](条文补录14018.lean#L10) · [第 10 条 · 同句分段核对义务与义务](条文补录14019.lean#L12) · [第 11 条 · 主语或事项与履行记录](条文补录14010.lean#L12) · [第 12 条 · 机构身份与应办事项记录](条文补录14018.lean#L28) · [第 13 条 · 适用语境与履行义务](条文补录14027.lean#L11) · [第 14 条 · 并列主体的行为义务](条文补录14022.lean#L11) · [第 15 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 16 条 · 适用语境与履行义务](条文补录14027.lean#L28) · [第 17 条 · 机构身份与应办事项记录](条文补录14018.lean#L46) · [第 18 条 · 并列主体的行为义务](条文补录14022.lean#L26) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 20 条 · 机构身份与应办事项记录](条文补录14018.lean#L64) · [第 21 条 · 机构身份与应办事项记录](条文补录14018.lean#L82) · [第 22 条 · 适用语境与履行义务](条文补录14027.lean#L45) · [第 23 条 · 适用语境与履行义务](条文补录14027.lean#L62) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 27 条 · 正向行为及其限定核对](条文补录14023.lean#L12) · [28](怒江傈僳族自治州城乡环境卫生管理条例.lean#L11) · [第 29 条 · 责令事项及前提核对](条文补录14007.lean#L11) · [第 30 条 · 责令事项及前提核对](条文补录14007.lean#L29) · [31](怒江傈僳族自治州城乡环境卫生管理条例.lean#L36) · [第 32 条 · 责令事项及前提核对](条文补录14007.lean#L47) · [第 33 条 · 责令限期改正事项核对](条文补录14008.lean#L11) · [第 34 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 35 条 · 责令事项及前提核对](条文补录14007.lean#L65) · [第 36 条 · 处分对象及认定核对](条文补录14007.lean#L83) · [第 37 条 · 何时开始施行](条文补录14201.lean#L14) |
| [怒江傈僳族自治州怒江美丽公路路域环境管理条例](原文/怒江傈僳族自治州怒江美丽公路路域环境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L29) · [第 2 条 · 完整前件与适用依据分支](条文补录14006.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录14016.lean#L61) · [第 4 条 · 并列工作原则逐项记录](条文补录14021.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录14016.lean#L78) · [第 6 条 · 适用语境与履行义务](条文补录14027.lean#L79) · [第 7 条 · 机构身份与应办事项记录](条文补录14018.lean#L100) · [第 8 条 · 机构身份与应办事项记录](条文补录14018.lean#L118) · [第 9 条 · 适用语境与禁止行为](条文补录14027.lean#L96) · [第 10 条 · 机构身份与职责记录](条文补录14018.lean#L136) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 12 条 · 列举禁令的行为命中](条文补录14012.lean#L12) · [13](怒江傈僳族自治州怒江美丽公路路域环境管理条例.lean#L11) · [第 14 条 · 处罚条件及认定核对](条文补录14007.lean#L101) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [16](怒江傈僳族自治州怒江美丽公路路域环境管理条例.lean#L36) · [第 17 条 · 处理依据转引核对](条文补录14007.lean#L119) · [第 18 条 · 刑事责任分支](条文补录14025.lean#L13) · [第 19 条 · 处分对象及认定核对](条文补录14007.lean#L137) · [第 20 条 · 何时开始施行](条文补录14201.lean#L28) |
| [怒江傈僳族自治州文明行为促进条例](原文/怒江傈僳族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9e9ea2953b15) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14026.lean#L26) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 5 条 · 机构身份与应办事项记录](条文补录14018.lean#L154) · [第 6 条 · 机构身份与应办事项记录](条文补录14018.lean#L172) · [第 7 条 · 逐年活动月份核对](条文补录14003.lean#L11) · [第 8 条 · 适用语境与履行义务](条文补录14027.lean#L113) · [第 9 条 · 适用语境与履行义务](条文补录14027.lean#L130) · [第 10 条 · 列举前两项分别核对](条文补录14014.lean#L11) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 12 条 · 列举事项的分项归属](条文补录14012.lean#L29) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 14 条 · 列举事项的分项归属](条文补录14012.lean#L46) · [第 15 条 · 列举事项的分项归属](条文补录14012.lean#L63) · [第 16 条 · 首项核对政策支持](条文补录17501.lean#L12) · [第 17 条 · 首项核对政策支持](条文补录17501.lean#L33) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [19](怒江傈僳族自治州文明行为促进条例.lean#L11) · [第 20 条 · 机构身份与应办事项记录](条文补录14018.lean#L190) · [第 21 条 · 机构身份与应办事项记录](条文补录14018.lean#L208) · [22](怒江傈僳族自治州文明行为促进条例.lean#L28) · [第 23 条 · 机构身份与应办事项记录](条文补录14018.lean#L226) · [第 24 条 · 适用语境与履行义务](条文补录14027.lean#L147) · [第 25 条 · 机构身份与应办事项记录](条文补录14018.lean#L244) · [第 26 条 · 机构身份与可选事项记录](条文补录14018.lean#L262) · [第 27 条 · 适用语境与履行义务](条文补录14027.lean#L164) · [第 28 条 · 组织与个人的权利适用及行使](条文补录25401.lean#L9) · [第 29 条 · 处理依据转引核对](条文补录14007.lean#L155) · [第 30 条 · 刑事责任分支](条文补录14025.lean#L26) · [第 31 条 · 处分对象及认定核对](条文补录14007.lean#L173) · [32](施行日期.lean#L1) |
| [怒江傈僳族自治州非物质文化遗产保护条例](原文/怒江傈僳族自治州非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017590d732005d11) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14011.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录14026.lean#L41) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录14010.lean#L30) · [第 5 条 · 机构身份与应办事项记录](条文补录14018.lean#L280) · [第 6 条 · 机构身份与职责记录](条文补录14018.lean#L298) · [第 7 条 · 义务履行逐份记录核对](条文补录14024.lean#L12) · [第 8 条 · 机构身份与可选事项记录](条文补录14018.lean#L316) · [第 9 条 · 机构身份与应办事项记录](条文补录14018.lean#L334) · [第 10 条 · 逐项禁止与行为发生核对](条文补录14017.lean#L12) · [第 11 条 · 按项核对办理要求](条文补录14015.lean#L12) · [第 12 条 · 按项核对办理要求](条文补录14015.lean#L29) · [第 13 条 · 按项核对办理要求](条文补录14015.lean#L46) · [第 14 条 · 同一义务下的连续要求记录](条文补录14001.lean#L28) · [第 15 条 · 逐项要求的履行记录](条文补录14012.lean#L80) · [第 16 条 · 机构身份与可选事项记录](条文补录14018.lean#L352) · [第 17 条 · 机构身份与应办事项记录](条文补录14018.lean#L370) · [第 18 条 · 禁令和禁令分句分别核对](条文补录14028.lean#L12) · [第 19 条 · 适用语境与履行义务](条文补录14027.lean#L181) · [第 20 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 21 条 · 机构身份与应办事项记录](条文补录14018.lean#L388) · [第 22 条 · 并列主体的禁止行为](条文补录14022.lean#L41) · [第 23 条 · 同句分段核对义务与禁止](条文补录14019.lean#L30) · [第 24 条 · 机构身份与应办事项记录](条文补录14018.lean#L406) · [第 25 条 · 机构身份与应办事项记录](条文补录14018.lean#L424) · [第 26 条 · 机构身份与应办事项记录](条文补录14018.lean#L442) · [第 27 条 · 机构身份与可选事项记录](条文补录14018.lean#L460) · [第 28 条 · 报请办理环节与受文机关](条文补录29201.lean#L8) · [第 29 条 · 适用语境与履行义务](条文补录14027.lean#L198) · [第 30 条 · 指定事件之后的办理记录](条文补录14013.lean#L10) · [第 31 条 · 适用语境与履行义务](条文补录14027.lean#L215) · [第 32 条 · 机构身份与应办事项记录](条文补录14018.lean#L478) · [第 33 条 · 机构身份与应办事项记录](条文补录14018.lean#L496) · [第 34 条 · 机构身份与应办事项记录](条文补录14018.lean#L514) · [第 35 条 · 工作措施与目标分列核对](条文补录14020.lean#L12) · [第 36 条 · 同句分段核对可选行为与禁止](条文补录14019.lean#L48) · [37](怒江傈僳族自治州非物质文化遗产保护条例.lean#L12) · [第 38 条 · 适用语境与选择办理](条文补录14027.lean#L232) · [第 39 条 · 机构身份与应办事项记录](条文补录14018.lean#L532) · [第 40 条 · 处分对象与直接责任核对](条文补录14009.lean#L11) · [第 41 条 · 两处明示条件及对应事项核对](条文补录14005.lean#L12) · [第 42 条 · 列举行为择一核对](条文补录14002.lean#L11) · [第 43 条 · 完整前件与指定办理分支](条文补录14006.lean#L28) · [第 44 条 · 明示承办与办理环节](条文补录14004.lean#L10) · [第 45 条 · 处理依据转引核对](条文补录14007.lean#L191) · [第 46 条 · 何时开始施行](条文补录14201.lean#L42) |
