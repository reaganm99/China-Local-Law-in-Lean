# 西双版纳傣族自治州地方性法规

[返回云南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 4 件**　共归档 4 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 128 / 128 个可计条号，其中 126 条涉及具体规则，另有 2 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [云南省西双版纳傣族自治州自然保护区管理条例](https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d)

索引公布日 2022-04-28，施行日 2022-05-01。

> 第十条　自治州、县（市）人民政府应当在自然保护区设立管理机构，根据需要可以下设所（站），配备相应专业技术和管理人员，负责自然保护区的具体管理工作。其主要职责是：
> （一）宣传贯彻执行有关法律法规和本条例；
> （二）组织实施自然保护区的总体规划，制定自然保护区的各项管理制度；
> （三）组织自然环境和自然资源调查，开展资源巡护和生态环境监测，并建立自然资源档案；
> （四）开展自然保护的宣传、教育和科普等活动；
> （五）探索合理利用、开发资源的途径，开展社区共管、生态补偿等活动；
> （六）做好森林火灾的预防、扑救和林业有害生物的防治工作；
> （七）规划和开展野生动物重要栖息地的保护与修复、重点保护对象的拯救保护工作；
> （八）在不影响保护自然保护区的自然环境和自然资源的前提下，组织开展参观、旅游等活动。

[第 10 条 · 管理机构设立、所站设置及参观旅游条件 · 查看 Lean 形式化](云南省西双版纳傣族自治州自然保护区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理机构设立、所站设置及参观旅游条件。自治州、县（市）政府应设机构并配备人员，所站依需要设置。参观旅游以不影响环境与资源保护为前提 -/
def reserveAdministrationCompliant
    (institution staff needsSubstation hasSubstation : Bool) : Bool :=
  institution && staff && (!hasSubstation || needsSubstation)

theorem substationDoesNotReplaceInstitution (staff : Bool) :
    reserveAdministrationCompliant false staff true true = false := rfl

example : reserveAdministrationCompliant true true false false = true := by decide
example : reserveAdministrationCompliant true true false true = false := by decide

def reserveVisitCanBeOrganized (environmentUnaffected resourcesUnaffected : Bool) : Bool :=
  environmentUnaffected && resourcesUnaffected

theorem protectingResourcesIsRequiredForVisit (environmentUnaffected : Bool) :
    reserveVisitCanBeOrganized environmentUnaffected false = false := by
  simp [reserveVisitCanBeOrganized]

example : reserveVisitCanBeOrganized true true = true := by decide
example : reserveVisitCanBeOrganized false true = false := by decide
```

</details>

> 第十三条　禁止在自然保护区内进行砍伐、放牧、狩猎、捕捞、采药、开垦、烧荒、开矿、采石、挖沙等活动；但是，法律、行政法规另有规定的除外。

[第 13 条 · 列举活动的空间条件及上位法例外 · 查看 Lean 形式化](云南省西双版纳傣族自治州自然保护区管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举活动的空间条件及上位法例外。在保护区从事该条列举活动，法律或行政法规另有规定的适用例外 -/
def reserveProhibitionApplies (inReserve listed legalException regulationException : Bool) : Bool :=
  inReserve && listed && !(legalException || regulationException)

theorem statutoryExceptionDefeatsProhibition (a b c : Bool) : reserveProhibitionApplies a b true c = false := by
  simp [reserveProhibitionApplies]

example : reserveProhibitionApplies true true false false = true := by decide
example : reserveProhibitionApplies true true true false = false := by decide
```

</details>

> 第二十条　违反本条例规定的其他行为，依照有关法律法规的规定予以处罚。

[第 20 条 · 其他违法行为的处罚依据 · 查看 Lean 形式化](云南省西双版纳傣族自治州自然保护区管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他违法行为的处罚依据。条例其他违法行为依有关法律法规规定予以处罚 -/
def otherViolationPunishable (isOtherOrdinanceViolation hasApplicablePenaltyBasis : Bool) : Bool :=
  isOtherOrdinanceViolation && hasApplicablePenaltyBasis

theorem otherViolationNeedsLegalBasis (v : Bool) : otherViolationPunishable v false = false := by
  simp [otherViolationPunishable]

example : otherViolationPunishable true true = true := by decide
example : otherViolationPunishable true false = false := by decide
```

</details>

> 第二十一条　妨碍自然保护区管理人员执行公务，殴打、伤害自然保护区管护人员或者对检举、揭发的公民打击报复的，由公安机关依照《中华人民共和国治安管理处罚法》的规定给予处罚；情节严重，构成犯罪的，依法追究刑事责任。

[第 21 条 · 刑事责任条件 · 查看 Lean 形式化](云南省西双版纳傣族自治州自然保护区管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 刑事责任条件。列明行为情节严重且构成犯罪的，依法追究刑事责任 -/
def criminalLiabilityReferral (covered serious constitutesCrime : Bool) : Bool :=
  covered && serious && constitutesCrime

theorem seriousConductAloneDoesNotTriggerCriminalLiability (covered : Bool) :
    criminalLiabilityReferral covered true false = false := by
  simp [criminalLiabilityReferral]

example : criminalLiabilityReferral true true true = true := by decide
example : criminalLiabilityReferral false true true = false := by decide
```

</details>

> 第二十五条　本条例由自治州人民代表大会常务委员会负责解释。

[第 25 条 · 条例解释机关 · 查看 Lean 形式化](云南省西双版纳傣族自治州自然保护区管理条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例解释机关。自治州人大常委会负责解释 -/
inductive ReserveInterpretingBody where
  | standingCommittee | prefecturalGovernment | managementAgency

def mayInterpretReserveRegulation : ReserveInterpretingBody → Bool
  | .standingCommittee => true
  | _ => false

theorem standingCommitteeInterpretsReserveRegulation :
    mayInterpretReserveRegulation .standingCommittee = true := rfl

example : mayInterpretReserveRegulation .standingCommittee = true := by decide
example : mayInterpretReserveRegulation .managementAgency = false := by decide
```

</details>

### [西双版纳傣族自治州乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064)

索引公布日 2022-06-01，施行日 2022-07-01。

> 第十三条　村（居）民委员会、村（居）民小组可以通过村规民约、居民公约、"一事一议"等，约定乡村清洁费收取、保洁员聘用等事项，报乡（镇）人民政府、街道办事处、农场社区管委会备案。清洁费标准应当综合考虑经济社会发展水平、村（居）民承受能力、清洁成本等因素合理确定。
> 村（居）民委员会、村（居）民小组应当定期公布清洁费收支使用情况，接受群众监督。

[第 13 条 · 乡村清洁费约定与管理 · 查看 Lean 形式化](西双版纳傣族自治州乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村清洁费约定与管理。核查清洁费事项是否经约定并向相应主管单位备案，费标准是否综合考虑三项明列因素并合理确定，以及是否定期公开收支使用情况、接受群众监督。 -/
def ruralFeeComplies
    (agreed filed development affordability cost reasonable published oversight : Bool) : Bool :=
  agreed && filed && development && affordability && cost && reasonable && published && oversight

theorem filingDoesNotReplaceFeeAssessment (development affordability cost reasonable : Bool) :
    ruralFeeComplies true true development affordability cost reasonable true true =
      (development && affordability && cost && reasonable) := by
  cases development <;> cases affordability <;> cases cost <;> cases reasonable <;> rfl

example : ruralFeeComplies true true true true true true true true = true := by decide
example : ruralFeeComplies true true true false true true true true = false := by decide
example : ruralFeeComplies true false true true true true true true = false := by decide
```

</details>

> 第十四条　鼓励村（居）民委员会、村（居）民小组委托市场主体承接垃圾的清扫、收集、转运和处置工作。
> 从事收集、贮存、运输、利用、处置垃圾、废弃物的单位和个人应当采取符合技术规范的措施，防止发生扬散、流失、渗漏等，造成二次污染。

[第 14 条 · 垃圾和废弃物作业的二次污染防控 · 查看 Lean 形式化](西双版纳傣族自治州乡村清洁条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 垃圾和废弃物作业的二次污染防控。收集、贮存、运输、利用、处置作业须采取符合技术规范的措施，防止扬散、流失、渗漏等导致二次污染。 -/
def wasteHandlingComplies (technical scatter loss leakage other : Bool) : Bool :=
  technical && scatter && loss && leakage && other

theorem lossPreventionStillNeeded (scatter leakage other : Bool) :
    wasteHandlingComplies true scatter false leakage other = false := by
  simp [wasteHandlingComplies]

example : wasteHandlingComplies true true true true true = true := by decide
example : wasteHandlingComplies true true true false true = false := by decide
example : wasteHandlingComplies false true true true true = false := by decide
```

</details>

### [西双版纳傣族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c3dc1d37370)

索引公布日 2025-03-31，施行日 2025-03-31。

> 第二条　自治州地方性法规、自治条例和单行条例（以下统称法规）的制定、修改和废止，适用本条例。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。对所列三类州法规的制定、修改和废止适用本条例 -/
inductive LegislativeInstrument where
  | localRegulation | autonomousRegulation | separateRegulation | other
inductive LegislativeAction where
  | enact | amend | repeal | other

def legislationCovered : LegislativeInstrument → LegislativeAction → Bool
  | .other, _ | _, .other => false
  | _, _ => true

theorem amendingAutonomousRegulationIsCovered :
    legislationCovered .autonomousRegulation .amend = true := rfl

example : legislationCovered .separateRegulation .repeal = true := by decide
example : legislationCovered .localRegulation .other = false := by decide
```

</details>

> 第八条　自治州人民代表大会专门委员会、常务委员会工作委员会依法行使审议、研究法规案的职权。

[第 8 条 · 法规案审议研究职权 · 查看 Lean 形式化](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规案审议研究职权。自治州人大专门委员会和常委会工作委员会均依法行使该项职权 -/
inductive BillCommittee where
  | congressSpecial | standingWorking | other
inductive BillReviewAction where
  | deliberate | study | approve

def committeeBillPower : BillCommittee → BillReviewAction → Bool
  | .other, _ | _, .approve => false
  | _, _ => true

theorem workingCommitteeMayStudyBill :
    committeeBillPower .standingWorking .study = true := rfl

example : committeeBillPower .congressSpecial .deliberate = true := by decide
example : committeeBillPower .standingWorking .approve = false := by decide
```

</details>

> 第九条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。

[第 9 条 · 会议议程的一般规则 · 查看 Lean 形式化](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议议程的一般规则。年度计划决定法规项目是否满足一般列入常委会会议议程的计划条件 -/
def meetsOrdinaryAgendaCondition (listedInAnnualPlan : Bool) (isRegulationProject : Bool) : Bool :=
  isRegulationProject && listedInAnnualPlan

theorem unplannedFailsOrdinaryAgendaCondition (p : Bool) : meetsOrdinaryAgendaCondition false p = false := by
  simp [meetsOrdinaryAgendaCondition]

example : meetsOrdinaryAgendaCondition true true = true := by decide
example : meetsOrdinaryAgendaCondition false true = false := by decide
```

</details>

> 第三十条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会办事机构分送法制委员会、法制工作委员会及其他有关委员会。

[第 30 条 · 分组审议意见记录与分送 · 查看 Lean 形式化](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分组审议意见记录与分送。记录要求全面和准确，办事机构分送法制委员会、法工委和其他有关委员会 -/
def groupReviewDocumented (complete accurate toLegalCommittee toWorkingCommittee toOtherRelevant : Bool) : Bool :=
  complete && accurate && toLegalCommittee && toWorkingCommittee && toOtherRelevant

theorem omittingWorkingCommitteeIsIncomplete (c a l o : Bool) : groupReviewDocumented c a l false o = false := by
  simp [groupReviewDocumented]

example : groupReviewDocumented true true true true true = true := by decide
example : groupReviewDocumented true true true false true = false := by decide
```

</details>

> 第三十六条　法制委员会、法制工作委员会对地方性法规案的政治性、合法性、科学性、规范性，以及针对性、适用性、可操作性等进行统一审议和研究。

[第 36 条 · 统一审议和研究 · 查看 Lean 形式化](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一审议和研究。法制委员会与法制工作委员会统一审议研究，范围包括七项列举要求 -/
def coversEnumeratedReview (political legal scientific standardized targeted applicable operable : Bool) : Bool :=
  political && legal && scientific && standardized && targeted && applicable && operable

theorem reviewWithoutLegalityIsIncomplete (p s n t a o : Bool) : coversEnumeratedReview p false s n t a o = false := by
  simp [coversEnumeratedReview]

example : coversEnumeratedReview true true true true true true true = true := by decide
example : coversEnumeratedReview true false true true true true true = false := by decide
```

</details>

> 第三十九条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。

[第 39 条 · 第三次及后续审议 · 查看 Lean 形式化](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三次及后续审议。第三次或更多次审议由法制委员会报告修改情况，分组会议审议草案修改稿 -/
def laterReadingProcedure (reading : Nat) (report groupReview : Bool) : Bool :=
  if reading >= 3 then report && groupReview else true

theorem thirdReadingRequiresGroupReview :
    laterReadingProcedure 3 true false = false := by decide

example : laterReadingProcedure 4 true true = true := by decide
example : laterReadingProcedure 4 false true = false := by decide
```

</details>

> 第四十二条　报请批准的法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由自治州人民代表大会或者常务委员会审议通过后，重新报请批准。

[第 42 条 · 省常委会退回修改后的重新报批 · 查看 Lean 形式化](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省常委会退回修改后的重新报批。法制委员会依省级修改意见审议修改并报告，经主任会议决定、州人大或州人大常委会审议通过后重新报批 -/
def resubmissionReady (reviewedAndRevised report directorDecision congressPassed standingPassed : Bool) : Bool :=
  reviewedAndRevised && report && directorDecision && (congressPassed || standingPassed)

theorem directorDecisionNeededForResubmission (r p a s : Bool) :
    resubmissionReady r p false a s = false := by simp [resubmissionReady]

example : resubmissionReady true true true false true = true := by decide
example : resubmissionReady true true true false false = false := by decide
```

</details>

> 第四十五条　自治州人民代表大会及其常务委员会制定的法规的解释权属于常务委员会。常务委员会对法规的解释同法规具有同等效力。

[第 45 条 · 解释机关与效力 · 查看 Lean 形式化](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 解释机关与效力。解释权属于州人大常委会，其依法作出的法规解释具有同等效力 -/
inductive InterpretingBody where
  | congress | standingCommittee | other

def equivalentInterpretationEffect : InterpretingBody → Bool → Bool
  | .standingCommittee, coveredRegulation => coveredRegulation
  | _, _ => false

theorem standingCommitteeInterpretationHasEqualEffect :
    equivalentInterpretationEffect .standingCommittee true = true := rfl

example : equivalentInterpretationEffect .standingCommittee true = true := by decide
example : equivalentInterpretationEffect .congress true = false := by decide
```

</details>

> 第五十二条　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关同级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本自治州行政区域或者有关区域内实施。

[第 52 条 · 区域协同立法的条件和实施范围 · 查看 Lean 形式化](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协同立法的条件和实施范围。区域协调发展需要下，可会同同级人大及其常委会建立机制、协同制定地方性法规并在本州或有关区域实施 -/
inductive CollaborativeRegion where
  | prefecture | related | unrelated

def collaborativeImplementation (coordinationNeeded peersCollaborated : Bool)
    (region : CollaborativeRegion) : Bool :=
  coordinationNeeded && peersCollaborated &&
    (match region with
      | .prefecture | .related => true
      | .unrelated => false)

theorem relatedRegionCanImplement :
    collaborativeImplementation true true .related = true := rfl

example : collaborativeImplementation true true .prefecture = true := by decide
example : collaborativeImplementation true true .unrelated = false := by decide
```

</details>

> 第五十六条　本条例自公布之日起施行。

[第 56 条 · 施行起点 · 查看 Lean 形式化](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L160)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行起点。原文规定公布日施行，归档公布日期为2025年3月31日 -/
def reachesPromulgationDay (date : Nat) : Bool :=
  decide (20250331 ≤ date)

theorem promulgationDayBoundary :
    reachesPromulgationDay 20250331 = true ∧ reachesPromulgationDay 20250330 = false := by decide

example : reachesPromulgationDay 20250401 = true := by decide
example : reachesPromulgationDay 20250330 = false := by decide
```

</details>

### [西双版纳傣族自治州病媒生物预防控制管理办法](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d)

索引公布日 2025-03-31，施行日 2025-05-01。

> 第三条　本办法所称的病媒生物，是指能够将病原体从人或者其他动物传播给人的生物，包括蚊、蝇、蟑螂、鼠以及省级以上爱国卫生运动委员会（以下简称爱卫会）规定的其它病媒生物。

[第 3 条 · 病媒生物法定范围 · 查看 Lean 形式化](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 病媒生物法定范围。具备条示传播条件的列明动物及省级以上爱卫会规定的其他类别属于病媒生物 -/
def vectorLegalDefinition (meetsStatutoryTransmissionCriterion listedAnimalCategory recognizedByProvincialOrHigherCommittee : Bool) : Bool :=
  meetsStatutoryTransmissionCriterion && (listedAnimalCategory || recognizedByProvincialOrHigherCommittee)

theorem vectorLegalDefinitionBoundary :
    vectorLegalDefinition true true true = true ∧ vectorLegalDefinition false true true = false := by decide

example : vectorLegalDefinition true true true = true := by decide
example : vectorLegalDefinition false true true = false := by decide
```

</details>

> 第五条　自治州、县（市）人民政府应当加强病媒生物预防控制工作领导，组织制定病媒生物预防控制规划，加强环境卫生综合治理和基础设施建设，将病媒生物预防控制工作经费列入本级财政预算。

[第 5 条 · 自治州和县（市）财政预算 · 查看 Lean 形式化](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州和县（市）财政预算。自治州及县（市）人民政府应将本级相关工作经费列入本级财政预算。 -/
def bothBudgetsIncludeFunds (prefectureIncluded countyIncluded : Bool) : Bool :=
  prefectureIncluded && countyIncluded

theorem eachGovernmentIncludesFundsInOwnBudget (prefectureIncluded countyIncluded : Bool) :
    bothBudgetsIncludeFunds prefectureIncluded countyIncluded = true ↔
      prefectureIncluded = true ∧ countyIncluded = true := by
  cases prefectureIncluded <;> cases countyIncluded <;> decide

example : bothBudgetsIncludeFunds true true = true := by decide
example : bothBudgetsIncludeFunds true false = false := by decide
```

</details>

> 第八条　开展病媒生物预防控制活动，应当采取下列措施：
> （一）及时清除易孳生病媒生物的积水、垃圾、堆积杂物等，保持室内外环境卫生整洁；
> （二）设置和完善垃圾屋、防蝇门、防蝇窗、防鼠门、防鼠网、防蚊闸板等基础设施；
> （三）对管道、垃圾储运设施、存水处、厕所等病媒生物易孳生地，采取定期冲洗、消杀、平整、疏通等措施；
> （四）实行垃圾袋装化和垃圾收集运输封闭化，并做到日产日清；
> （五）采取涂墙抹缝等措施防止蟑螂藏匿孳生；
> （六）及时妥善处理病媒生物的尸体；
> （七）控制病媒生物密度的其他措施。

[第 8 条 · 防控活动的垃圾卫生职责 · 查看 Lean 形式化](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防控活动的垃圾卫生职责。开展防控活动时应及时清除积水垃圾等，保持卫生，做到垃圾日产日清 -/
def vectorPreventionWasteSanitation (vectorPreventionActivity removesAccumulatedWaste dailyWasteClearance : Bool) : Bool :=
  vectorPreventionActivity && removesAccumulatedWaste && dailyWasteClearance

theorem vectorPreventionWasteSanitationBoundary :
    vectorPreventionWasteSanitation true true true = true ∧ vectorPreventionWasteSanitation true true false = false := by decide

example : vectorPreventionWasteSanitation true true true = true := by decide
example : vectorPreventionWasteSanitation true true false = false := by decide
```

</details>

> 第十条　医院、学校、景区、夜市、商场、酒店、文化馆、图书馆、机场、车站、码头、公共交通工具等人员密集场所，食品生产经营场所、建筑工地、农贸市场、废品收购场所、垃圾中转站、垃圾处理场、粮库、定点屠宰场等易孳生病媒生物的场所，以及文物保护单位等需要重点保护的场所，除遵守第九条规定外，还应当指定专人负责，设置病媒生物防范和消杀设施，完善各项工作记录。

[第 10 条 · 重点场所专人和记录义务 · 查看 Lean 形式化](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点场所专人和记录义务。人员密集、易孳生及重点保护场所除遵守第九条外，指定专人并完善工作记录 -/
def listedVenueRecordkeeping (crowdedVenue vectorProneVenue speciallyProtectedVenue articleNineCompliant dedicatedPerson completeRecords : Bool) : Bool :=
  (crowdedVenue || vectorProneVenue || speciallyProtectedVenue) && articleNineCompliant && dedicatedPerson && completeRecords

theorem listedVenueRecordkeepingBoundary :
    listedVenueRecordkeeping true true true true true true = true ∧ listedVenueRecordkeeping true true true true true false = false := by decide

example : listedVenueRecordkeeping true true true true true true = true := by decide
example : listedVenueRecordkeeping true true true true true false = false := by decide
```

</details>

> 第二十条　任何单位和个人有权投诉、举报影响病媒生物预防控制的行为。
> 县（市）爱卫会应当建立病媒生物预防控制投诉举报制度，设立公布举报信箱、投诉电话，依法核实、处理举报投诉，并以适当形式及时答复处理情况。

[第 20 条 · 县（市）投诉举报的行政处理 · 查看 Lean 形式化](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（市）投诉举报的行政处理。县（市）爱卫会应建立制度，设立公布举报信箱和投诉电话，依法核实、处理并及时以适当形式答复。 -/
def complaintProcedureSatisfied
    (system mailbox phone verified handled replied : Bool) : Bool :=
  system && mailbox && phone && verified && handled && replied

theorem completedHandlingRequiresTimelyReply (replied : Bool) :
    complaintProcedureSatisfied true true true true true replied = true ↔
      replied = true := by
  cases replied <;> decide

example : complaintProcedureSatisfied true true true true true true = true := by decide
example : complaintProcedureSatisfied true true true true true false = false := by decide
```

</details>

> 第二十一条　违反本办法规定的行为，依照有关法律、法规的规定予以处罚。

[第 21 条 · 处罚适用依据 · 查看 Lean 形式化](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚适用依据。违反办法规定的行为依有关法律法规处罚 -/
def vectorRegulationPenaltyReferral (violatesThisMeasure statutoryPenaltyBasis : Bool) : Bool :=
  violatesThisMeasure && statutoryPenaltyBasis

theorem vectorRegulationPenaltyReferralBoundary :
    vectorRegulationPenaltyReferral true true = true ∧ vectorRegulationPenaltyReferral true false = false := by decide

example : vectorRegulationPenaltyReferral true true = true := by decide
example : vectorRegulationPenaltyReferral true false = false := by decide
```

</details>

> 第二十三条　本办法自2025年5月1日起施行。

[第 23 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250501 day

theorem boundary : ¬ started 20250430 ∧ started 20250501 := by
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
| [云南省西双版纳傣族自治州自然保护区管理条例](原文/云南省西双版纳傣族自治州自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d018194fe4dc1327d) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 5 条 · 并列原则核对](条文补录1401.lean#L13) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 并列三项任务](条文补录1101.lean#L13) · [第 8 条 · 表彰奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [10](云南省西双版纳傣族自治州自然保护区管理条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [13](云南省西双版纳傣族自治州自然保护区管理条例.lean#L44) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 16 条 · 制定编制主体](条文补录2201.lean#L12) · [第 17 条 · 普遍禁止](条文补录701.lean#L14) · [第 18 条 · 罚款区间](条文补录001.lean#L14) · [第 19 条 · 罚款区间](数值规则.lean#L11) · [20](云南省西双版纳傣族自治州自然保护区管理条例.lean#L58) · [21](云南省西双版纳傣族自治州自然保护区管理条例.lean#L72) · [第 22 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [25](云南省西双版纳傣族自治州自然保护区管理条例.lean#L87) |
| [西双版纳傣族自治州乡村清洁条例](原文/西双版纳傣族自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181951dd0840064) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14005.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录14003.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 同一义务下的连续要求记录](条文补录14001.lean#L11) · [第 5 条 · 机构身份与应办事项记录](条文补录14009.lean#L10) · [第 6 条 · 同一记录办理事项核对](条文补录14002.lean#L11) · [第 7 条 · 指定主体实际经办的核对](条文补录14008.lean#L10) · [第 8 条 · 职责清单中适用项目的记录](条文补录14006.lean#L12) · [第 9 条 · 同一义务下的连续要求记录](条文补录14001.lean#L28) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 11 条 · 明列事项的承办核对](条文补录14007.lean#L12) · [第 12 条 · 同一义务下的连续要求记录](条文补录14001.lean#L45) · [13](西双版纳傣族自治州乡村清洁条例.lean#L11) · [14](西双版纳傣族自治州乡村清洁条例.lean#L30) · [第 15 条 · 适用语境与履行义务](条文补录14011.lean#L11) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 18 条 · 工作措施与目标分列核对](条文补录14010.lean#L12) · [第 19 条 · 机构身份与应办事项记录](条文补录14009.lean#L28) · [第 20 条 · 同一义务下的连续要求记录](条文补录14001.lean#L62) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 22 条 · 处理依据转引核对](条文补录14004.lean#L11) · [第 23 条 · 处理依据转引核对](条文补录14004.lean#L29) · [第 24 条 · 何时开始施行](条文补录14201.lean#L14) |
| [西双版纳傣族自治州人民代表大会及其常务委员会立法条例](原文/西双版纳傣族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c3dc1d37370) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 7 条 · 义务](行为规范001.lean#L19) · [8](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L31) · [9](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L51) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 派员职责核对](条文补录2801.lean#L13) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 过半数](条文补录101.lean#L13) · [第 23 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 25 条 · 报告报送要求](条文补录2401.lean#L11) · [第 26 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 28 条 · 可选行为记录](条文补录9901.lean#L12) · [第 29 条 · 可选办理方式](条文补录3101.lean#L26) · [30](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L65) · [第 31 条 · 派员职责核对](条文补录2801.lean#L26) · [第 32 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 过半数](条文补录101.lean#L26) · [36](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L79) · [第 37 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 38 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [39](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L93) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 41 条 · 期限余量](数值规则.lean#L27) · [42](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L107) · [第 43 条 · 日数余量](条文补录001.lean#L27) · [第 44 条 · 日数余量](条文补录001.lean#L41) · [45](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L121) · [第 46 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 47 条 · 条件义务](条文补录401.lean#L28) · [第 48 条 · 数量下限](条文补录101.lean#L39) · [第 49 条 · 义务](行为规范001.lean#L23) · [第 50 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 51 条 · 主体许可行为](条文补录901.lean#L25) · [52](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L139) · [第 53 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 54 条 · 义务](行为规范001.lean#L27) · [第 55 条 · 义务](行为规范001.lean#L31) · [56](西双版纳傣族自治州人民代表大会及其常务委员会立法条例.lean#L160) |
| [西双版纳傣族自治州病媒生物预防控制管理办法](原文/西双版纳傣族自治州病媒生物预防控制管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d) | 23 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [3](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L55) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [5](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L11) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 7 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [8](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L69) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [10](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L90) · [第 11 条 · 前件合读与选择办理](条文补录15301.lean#L101) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 14 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [20](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L27) · [21](西双版纳傣族自治州病媒生物预防控制管理办法.lean#L104) · [第 22 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L11) · [23](施行日期.lean#L1) |
