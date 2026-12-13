# 牡丹江市地方性法规

[返回黑龙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 446 / 446 个可计条号，其中 435 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [牡丹江市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9)

索引公布日 2025-03-28，施行日 2025-03-28。

> 第五十七条　提案人应当按照市人民代表大会常务委员会立法计划规定的时限提报地方性法规案，延期提报的，应当提交书面报告，并向主任会议说明。

[第 57 条 · 延期提报 · 查看 Lean 形式化](牡丹江市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 延期提报。延期提报须提交书面报告并向主任会议说明。 -/
def submissionProcedure (onTime writtenReport explainedToDirectors : Bool) : Bool :=
  onTime || (writtenReport && explainedToDirectors)

theorem submissionProcedure_iff (onTime writtenReport explainedToDirectors : Bool) :
    submissionProcedure onTime writtenReport explainedToDirectors = true ↔
      onTime = true ∨ (writtenReport = true ∧ explainedToDirectors = true) := by
  cases onTime <;> cases writtenReport <;> cases explainedToDirectors <;> decide

example : submissionProcedure false true true = true := by decide
example : submissionProcedure false true false = false := by decide
```

</details>

> 第六十三条　市人民政府提出的地方性法规案，应当经市人民政府常务会议或者全体会议讨论通过，并由市长签署。

[第 63 条 · 市人民政府提出的地方性法规案 · 查看 Lean 形式化](牡丹江市人民代表大会及其常务委员会立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府提出的地方性法规案。市政府常务会议或全体会议讨论通过，且须由市长签署。 -/
def governmentBillProcedure (executiveApproved plenaryApproved mayorSigned : Bool) : Bool :=
  (executiveApproved || plenaryApproved) && mayorSigned

theorem governmentBillProcedure_iff (executiveApproved plenaryApproved mayorSigned : Bool) :
    governmentBillProcedure executiveApproved plenaryApproved mayorSigned = true ↔
      (executiveApproved = true ∨ plenaryApproved = true) ∧ mayorSigned = true := by
  cases executiveApproved <;> cases plenaryApproved <;> cases mayorSigned <;> decide

example : governmentBillProcedure false true true = true := by decide
example : governmentBillProcedure true false false = false := by decide
```

</details>

> 第六十六条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出。

[第 66 条 · 表决未获通过后的重新提出 · 查看 Lean 形式化](牡丹江市人民代表大会及其常务委员会立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表决未获通过后的重新提出。全体会议表决未获通过时，认为必须制定的提案人可以依程序重新提出。 -/
def resubmissionProcedure (failedVote deemedNecessary followedProcedure : Bool) : Bool :=
  failedVote && deemedNecessary && followedProcedure

theorem resubmissionProcedure_iff (failedVote deemedNecessary followedProcedure : Bool) :
    resubmissionProcedure failedVote deemedNecessary followedProcedure = true ↔
      failedVote = true ∧ deemedNecessary = true ∧ followedProcedure = true := by
  cases failedVote <;> cases deemedNecessary <;> cases followedProcedure <;> decide

example : resubmissionProcedure true true true = true := by decide
example : resubmissionProcedure true false true = false := by decide
```

</details>

### [牡丹江市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680)

索引公布日 2025-09-29，施行日 2025-09-29。

> 第十九条　提请常务委员会会议审议的议案，应当在会议召开十五日前提交常务委员会。
> 临时召集的常务委员会会议不适用前款规定。
> 向常务委员会提出议案，应当同时提出议案文本和说明。

[第 19 条 · 提请常委会会议审议的议案提交 · 查看 Lean 形式化](牡丹江市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提请常委会会议审议的议案提交。普通会议审议的议案至少提前十五日提交，临时召集的会议免除该期限，两类会议均需同时提交文本和说明。 -/
def motionSubmissionOK (temporary hasText hasExplanation : Bool) (daysBefore : Nat) : Bool :=
  hasText && hasExplanation && (temporary || decide (15 ≤ daysBefore))

theorem temporaryMeetingWaivesDeadline (daysBefore : Nat) :
    motionSubmissionOK true true true daysBefore = true := by
  rfl

example : motionSubmissionOK false true true 15 = true := by decide
example : motionSubmissionOK false true true 14 = false := by decide
example : motionSubmissionOK true true false 0 = false := by decide
```

</details>

> 第二十四条　提请批准国民经济和社会发展规划纲要、计划、预算的调整方案和决算的议案，交财政经济委员会审查，也可以同时交其他有关专门委员会审查，由财政经济委员会向常务委员会会议提出审查结果的报告。有关专门委员会的审查意见印发常务委员会会议。

[第 24 条 · 预算等调整方案和决算议案的审查程序 · 查看 Lean 形式化](牡丹江市人民代表大会常务委员会议事规则.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预算等调整方案和决算议案的审查程序。财政经济委员会审查并向常委会会议提出审查结果报告，其他有关专门委员会可以同时审查，其审查意见须印发会议。 -/
def reviewProcedureOK (financeReviewed financeReported otherReviewed opinionsCirculated : Bool) : Bool :=
  financeReviewed && financeReported && (!otherReviewed || opinionsCirculated)

theorem otherCommitteeReviewOptional (opinionsCirculated : Bool) :
    reviewProcedureOK true true false opinionsCirculated = true := by
  rfl

example : reviewProcedureOK true true true true = true := by decide
example : reviewProcedureOK true true true false = false := by decide
example : reviewProcedureOK true false false false = false := by decide
```

</details>

### [牡丹江市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a)

索引公布日 2026-03-20，施行日 2026-03-20。

> 第四十条　本市国民经济和社会发展计划、市级预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请市人民代表大会常务委员会审查和批准。

[第 40 条 · 计划、预算执行中的部分调整 · 查看 Lean 形式化](牡丹江市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划、预算执行中的部分调整。经市人民代表大会批准的计划或市级预算在执行中必须部分调整时，市政府应提请市人大常委会审查和批准。 -/
def adjustmentReferralRequired (assemblyApproved executing partialAdjustmentNecessary : Bool) : Bool :=
  assemblyApproved && executing && partialAdjustmentNecessary

theorem adjustmentReferralRequired_iff (assemblyApproved executing partialAdjustmentNecessary : Bool) :
    adjustmentReferralRequired assemblyApproved executing partialAdjustmentNecessary = true ↔
      assemblyApproved = true ∧ executing = true ∧ partialAdjustmentNecessary = true := by
  cases assemblyApproved <;> cases executing <;> cases partialAdjustmentNecessary <;> decide

example : adjustmentReferralRequired true true true = true := by decide
example : adjustmentReferralRequired true true false = false := by decide
```

</details>

### [牡丹江市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3)

索引公布日 2022-05-16，施行日 2022-06-01。

> 第二十三条　物业在建设工程保修范围和保修期限内出现质量问题的，建设单位应当在接到业主或者物业服务人提出维修要求后二十四小时内到现场核实，对属于保修范围和保修期限内的应当及时处理。

[第 23 条 · 物业保修期内质量问题的现场核实 · 查看 Lean 形式化](牡丹江市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业保修期内质量问题的现场核实。对保修范围和期限内的质量问题，建设单位接到业主或物业服务人维修要求后，须在二十四小时内到场核实并及时处理。 -/
def warrantyResponseOK (hoursAfterRequest : Nat) (verifiedOnSite promptlyHandled : Bool) : Bool :=
  decide (hoursAfterRequest ≤ 24) && verifiedOnSite && promptlyHandled

theorem lateVerificationFails (hoursAfterRequest : Nat) (verifiedOnSite promptlyHandled : Bool)
    (late : 24 < hoursAfterRequest) :
    warrantyResponseOK hoursAfterRequest verifiedOnSite promptlyHandled = false := by
  have outsideDeadline : ¬ hoursAfterRequest ≤ 24 := by omega
  simp [warrantyResponseOK, outsideDeadline]

example : warrantyResponseOK 24 true true = true := by decide
example : warrantyResponseOK 25 true true = false := by decide
example : warrantyResponseOK 24 false true = false := by decide
```

</details>

### [牡丹江市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2)

索引公布日 2026-09-28，施行日 2026-09-28。

> 第二十四条　任何单位和个人不得擅自砍伐城市树木。因下列情形需要砍伐的，应当经市城市绿化行政主管部门批准：
> （一）城市建设、改造需要且无移植价值的；
> （二）树木严重倾斜，妨碍交通或者危及人身、建筑物及其他设施安全的；
> （三）树木发生严重病虫害已经无法挽救的；
> （四）树木已经死亡的。
> 按照前款第（一）项砍伐城市树木的，每砍伐一株应当补植五株以上树木，并交纳补偿费用。

[第 24 条 · 第二款城市建设、改造所需且无移植价值的砍伐 · 查看 Lean 形式化](牡丹江市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款城市建设、改造所需且无移植价值的砍伐。按该情形砍伐时，每株至少补植五株，并交纳补偿费用。 -/
def constructionFellingCompliant
    (constructionFelling : Bool) (felled replanted : Nat) (paid : Bool) : Prop :=
  constructionFelling = true → 5 * felled ≤ replanted ∧ paid = true

theorem construction_felling_requires_replanting_and_payment
    (felled replanted : Nat) (paid : Bool)
    (h : constructionFellingCompliant true felled replanted paid) :
    5 * felled ≤ replanted ∧ paid = true :=
  h rfl

example : constructionFellingCompliant true 2 10 true := by
  intro _
  decide

example : ¬ constructionFellingCompliant true 2 9 true := by
  intro h
  have hCount := (h rfl).1
  exact (by decide : ¬ 5 * 2 ≤ 9) hCount

example : ¬ constructionFellingCompliant true 2 10 false := by
  intro h
  cases (h rfl).2
```

</details>

> 第二十九条　市、区人民政府界定的旧住宅区内，树木危及人身、建筑物安全需要修剪、砍伐的，或者树木发生严重病虫害无法挽救和已经死亡需要砍伐的，如业主未委托物业服务企业或者其他养护管理单位且无法自行修剪、砍伐，由该住宅区所在街道办事处、镇人民政府报告城市绿化行政主管部门，城市绿化行政主管部门负责修剪、砍伐。

[第 29 条 · 政府界定的旧住宅区内需要处理的树木 · 查看 Lean 形式化](牡丹江市城市绿化条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府界定的旧住宅区内需要处理的树木。旧住宅区内树木危及人身或建筑物安全而需修剪或砍伐，或者严重病虫害无法挽救的树木或死树需要砍伐，且业主既未委托物业服务企业或其他养护管理单位又无法自行处理时，由所在街道办事处或镇人民政府报告城市绿化行政主管部门，由该主管部门处理。 -/
inductive TreeCondition where
  | safetyHazard (needsPruningOrFelling : Bool)
  | unsalvageablePestOrDisease (needsFelling : Bool)
  | dead (needsFelling : Bool)
  | other

structure Duties where
  localOfficeReportsToGreeningAuthority : Bool
  greeningAuthorityPrunesOrFells : Bool

def requiredDuties (inDesignatedOldResidentialArea delegated canHandle : Bool)
    (tree : TreeCondition) : Duties :=
  let needsWork := match tree with
    | .safetyHazard needed | .unsalvageablePestOrDisease needed | .dead needed => needed
    | .other => false
  let required := inDesignatedOldResidentialArea && needsWork && !delegated && !canHandle
  ⟨required, required⟩

theorem qualifyingTreeTriggersReportAndHandling (tree : TreeCondition)
    (inArea delegated canHandle : Bool)
    (h : requiredDuties inArea delegated canHandle tree =
         ⟨true, true⟩) : inArea = true ∧ delegated = false ∧ canHandle = false := by
  cases tree <;> cases inArea <;> cases delegated <;> cases canHandle <;>
    simp_all [requiredDuties]

example : requiredDuties true false false (.dead true) = ⟨true, true⟩ := rfl
example : requiredDuties true true false (.safetyHazard true) = ⟨false, false⟩ := rfl
example : requiredDuties true false true (.unsalvageablePestOrDisease true) =
    ⟨false, false⟩ := rfl
```

</details>

> 第三十九条　本条例所称中心城区，在牡丹江市国土空间总体规划实施前，是指牡丹江市城市总体规划所确定的中心城区范围，东至牡丹江、东小河和大湾组团东部边界，南至鹤大高速公路和新兴组团南部边界，西至绥满高速公路，北至北山；在牡丹江市国土空间总体规划实施后，是指牡丹江市国土空间总体规划所确定的中心城区范围。

[第 39 条 · 中心城区范围及规划实施前后的认定依据 · 查看 Lean 形式化](牡丹江市城市绿化条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中心城区范围及规划实施前后的认定依据。国土空间总体规划实施前依城市总体规划及条文明列的四至认定，实施后依国土空间总体规划确定的范围认定。 -/
structure FormerBoundaries where
  east : List String
  south : List String
  west : List String
  north : List String

def formerBoundaries : FormerBoundaries :=
  ⟨["牡丹江", "东小河", "大湾组团东部边界"],
   ["鹤大高速公路", "新兴组团南部边界"], ["绥满高速公路"], ["北山"]⟩

def inCentralArea (spatialPlanImplemented inCityPlan inSpatialPlan : Bool) : Bool :=
  if spatialPlanImplemented then inSpatialPlan else inCityPlan

theorem implementedSpatialPlanControlsCentralArea (inCityPlan inSpatialPlan : Bool) :
    inCentralArea true inCityPlan inSpatialPlan = inSpatialPlan := rfl

example : inCentralArea false true false = true := rfl
example : inCentralArea true true false = false := rfl
example : formerBoundaries.north = ["北山"] := rfl
```

</details>

### [牡丹江市废弃食用菌菌包污染防治和综合利用条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6)

索引公布日 2026-09-28，施行日 2026-09-28。

> 第一条　为了加强废弃食用菌菌包污染防治，促进废弃食用菌菌包综合利用，保障食用菌产业可持续发展，推进生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 第一条立法目的 · 查看 Lean 形式化](牡丹江市废弃食用菌菌包污染防治和综合利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一条立法目的。列出法条明示的四项立法目的。 -/
inductive LegislativeGoal where
  | pollutionPrevention | comprehensiveUse | sustainableIndustry | ecologicalCivilization
  deriving DecidableEq

def legislativeGoals : List LegislativeGoal :=
  [.pollutionPrevention, .comprehensiveUse, .sustainableIndustry, .ecologicalCivilization]

theorem ecologyAndSustainabilityArePurposes :
    LegislativeGoal.ecologicalCivilization ∈ legislativeGoals ∧
    LegislativeGoal.sustainableIndustry ∈ legislativeGoals := by decide

example : LegislativeGoal.pollutionPrevention ∈ legislativeGoals := by decide
example : legislativeGoals ≠ [LegislativeGoal.comprehensiveUse] := by decide
```

</details>

> 第三条　废弃食用菌菌包污染防治坚持减量化、资源化和无害化的原则，加强产生、收集、贮存、运输、利用、处置等全过程管控。

[第 3 条 · 第三条前段原则 · 查看 Lean 形式化](牡丹江市废弃食用菌菌包污染防治和综合利用条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条前段原则。列出法条明示的三项原则。 -/
inductive PreventionPrinciple where
  | reduction | resourceUtilization | harmlessness
  deriving DecidableEq

def preventionPrinciples : List PreventionPrinciple :=
  [.reduction, .resourceUtilization, .harmlessness]

theorem reductionAndHarmlessnessArePrinciples :
    PreventionPrinciple.reduction ∈ preventionPrinciples ∧
    PreventionPrinciple.harmlessness ∈ preventionPrinciples := by decide

example : PreventionPrinciple.resourceUtilization ∈ preventionPrinciples := by decide
example : preventionPrinciples ≠ [PreventionPrinciple.resourceUtilization] := by decide
```

</details>

> 第六条　市人民政府生态环境主管部门对本市行政区域废弃食用菌菌包污染防治工作实施统一监督管理。
> 市、县（市）区人民政府农业农村主管部门负责指导废弃食用菌菌包回收利用体系建设，鼓励和引导有关单位和其他生产经营者依法收集、贮存、运输、利用、处置废弃食用菌菌包，加强监督管理，防止污染环境。
> 市、县（市）区人民政府发展改革、财政、工业和信息化、自然资源、林业草原、水务、公安等有关部门，在各自职责范围内对废弃食用菌菌包污染防治工作实施监督管理。

[第 6 条 · 第六条第一款及第三款 · 查看 Lean 形式化](牡丹江市废弃食用菌菌包污染防治和综合利用条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六条第一款及第三款。统一监督管理限于本市行政区域，由市政府生态环境主管部门负责。有关部门按各自职责监督管理。 -/
inductive OversightAssignment where
  | unified | withinAssignedDuties | noneUnderTheseParagraphs
  deriving DecidableEq

def oversightAssignment (withinCity municipalEnvironment otherDepartmentInScope : Bool) :
    OversightAssignment :=
  if !withinCity then .noneUnderTheseParagraphs
  else if municipalEnvironment then .unified
  else if otherDepartmentInScope then .withinAssignedDuties
  else .noneUnderTheseParagraphs

theorem municipalEnvironmentDepartmentHasUnifiedOversight (otherDepartmentInScope : Bool) :
    oversightAssignment true true otherDepartmentInScope = .unified := by
  rfl

example : oversightAssignment true false true = .withinAssignedDuties := by decide
example : oversightAssignment false true true ≠ .unified := by decide
```

</details>

> 第十五条　鼓励、支持社会资本参与废弃食用菌菌包污染防治和综合利用。
> 鼓励行业协会结合当地实际设立食用菌产业发展、废弃食用菌菌包污染防治和综合利用等专项基金。
> 鼓励、支持生产食用菌菌包的企业集中回收利用、处置废弃食用菌菌包。

[第 15 条 · 第十五条第一款及第二款 · 查看 Lean 形式化](牡丹江市废弃食用菌菌包污染防治和综合利用条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十五条第一款及第二款。鼓励、支持社会资本参与条例所涉工作，鼓励行业协会结合当地实际设立相关专项基金。 -/
inductive ParticipationPolicy where
  | encourageSocialCapital | supportSocialCapital | encourageLocallyInformedAssociationFund
  deriving DecidableEq

def participationPolicies : List ParticipationPolicy :=
  [.encourageSocialCapital, .supportSocialCapital, .encourageLocallyInformedAssociationFund]

theorem localAssociationFundIsEncouraged :
    ParticipationPolicy.encourageLocallyInformedAssociationFund ∈ participationPolicies := by decide

example : ParticipationPolicy.supportSocialCapital ∈ participationPolicies := by decide
example : participationPolicies ≠ [ParticipationPolicy.encourageSocialCapital] := by decide
```

</details>

> 第十六条　对符合国家和省贷款贴息补助、税收优惠、资金补贴等政策支持的废弃食用菌菌包污染防治和综合利用项目，生态环境、农业农村、发展改革、工业和信息化等主管部门应当为有关单位和其他生产经营者提供享受政策的指导和帮助。

[第 16 条 · 第十六条政策指导和帮助 · 查看 Lean 形式化](牡丹江市废弃食用菌菌包污染防治和综合利用条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条政策指导和帮助。有关主管部门须向符合国家和省有关政策支持条件的项目所涉单位和其他生产经营者提供享受政策的指导和帮助。 -/
def policyAssistanceRequired (competentDepartment eligibleProject relevantRecipient : Bool) : Bool :=
  competentDepartment && eligibleProject && relevantRecipient

theorem eligibleProjectReceivesPolicyAssistance :
    policyAssistanceRequired true true true = true := by decide

example : policyAssistanceRequired true true false = false := by decide
example : policyAssistanceRequired true false true = false := by decide
```

</details>

> 第二十二条　生产食用菌菌包的企业和其他生产经营者，应当建立食用菌菌包生产经营台账，如实载明生产销售食用菌菌包的时间、数量、流向等信息。
> 产生、贮存、利用、处置废弃食用菌菌包的单位和其他生产经营者，应当建立废弃食用菌菌包管理台账，如实载明废弃食用菌菌包产生、贮存、利用或者处置的时间、数量、方式等信息。
> 村民委员会可以根据需要为在本村种植的食用菌种植户代建废弃食用菌菌包管理台账。

[第 22 条 · 第二十二条第三款村民委员会代建权限 · 查看 Lean 形式化](牡丹江市废弃食用菌菌包污染防治和综合利用条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条第三款村民委员会代建权限。村民委员会可以根据需要，为在本村种植的食用菌种植户代建相关管理台账。 -/
def committeeMayKeepLedger (villageCommittee needed growerInVillage : Bool) : Bool :=
  villageCommittee && needed && growerInVillage

theorem committeeMayKeepLocalGrowerLedgerWhenNeeded :
    committeeMayKeepLedger true true true = true := by decide

example : committeeMayKeepLedger true false true = false := by decide
example : committeeMayKeepLedger true true false = false := by decide
```

</details>

### [牡丹江市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4)

索引公布日 2026-09-28，施行日 2026-09-28。

> 第十二条　对见义勇为人员依法奖励和保护。

[第 12 条 · 见义勇为人员的奖励和保护 · 查看 Lean 形式化](牡丹江市文明行为促进条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 见义勇为人员的奖励和保护。将见义勇为人员作为适用主体，奖励和保护均按法律办理。 -/
inductive Measure where
  | rewardUnderLaw | protectionUnderLaw

def measuresUnderArticle (isGoodSamaritan : Bool) : List Measure :=
  if isGoodSamaritan then [.rewardUnderLaw, .protectionUnderLaw] else []

theorem recognizedActorReceivesBothMeasuresByLaw :
    Measure.rewardUnderLaw ∈ measuresUnderArticle true ∧
    Measure.protectionUnderLaw ∈ measuresUnderArticle true := by
  simp [measuresUnderArticle]

example : measuresUnderArticle true = [.rewardUnderLaw, .protectionUnderLaw] := rfl
example : measuresUnderArticle false = [] := rfl
```

</details>

> 第三十四条　公安机关、城市管理部门应当依法施划城市道路停车泊位。
> 互联网租赁车辆经营企业应当对其车辆加强养护、管理，采取有效措施防止用户乱停乱放。

[第 34 条 · 第二款 · 查看 Lean 形式化](牡丹江市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。互联网租赁车辆经营企业对其车辆应加强养护、管理，并采取防乱停乱放措施。 -/
def rentalVehicleDuty (maintenance management parkingMeasures : Bool) : Bool :=
  maintenance && management && parkingMeasures

theorem rentalVehicleDuty_iff (maintenance management parkingMeasures : Bool) :
    rentalVehicleDuty maintenance management parkingMeasures = true ↔
      maintenance = true ∧ management = true ∧ parkingMeasures = true := by
  cases maintenance <;> cases management <;> cases parkingMeasures <;> decide

example : rentalVehicleDuty true true true = true := by decide
example : rentalVehicleDuty true true false = false := by decide
```

</details>

### [牡丹江市红色文化遗存保护利用条例](https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f)

索引公布日 2020-12-25，施行日 2021-03-01。

> 第十八条　不可移动红色文化遗存保护范围内，禁止开荒、取土、放牧等破坏红色文化遗存环境的行为，禁止存放易燃、易爆、易腐蚀等危及红色文化遗存安全的物品。

[第 18 条 · 不可移动红色文化遗存保护范围内的行为和存放 · 查看 Lean 形式化](牡丹江市红色文化遗存保护利用条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动红色文化遗存保护范围内的行为和存放。在保护范围内，开荒、取土、放牧及其他破坏遗存环境的行为，以及存放危及遗存安全的物品，均属禁止。 -/
inductive Conduct where
  | reclaimLand | removeSoil | grazeLivestock
  | otherActivity (damagesEnvironment : Bool)
  | storeItem (endangersSite : Bool)

def prohibited (inProtectedArea : Bool) (conduct : Conduct) : Bool :=
  inProtectedArea && (match conduct with
    | .reclaimLand | .removeSoil | .grazeLivestock => true
    | .otherActivity damagesEnvironment => damagesEnvironment
    | .storeItem endangersSite => endangersSite)

theorem protectedAreaBarsSoilRemovalAndDangerousStorage :
    prohibited true .removeSoil = true ∧ prohibited true (.storeItem true) = true :=
  ⟨rfl, rfl⟩

example : prohibited true .grazeLivestock = true := rfl
example : prohibited false .reclaimLand = false := rfl
example : prohibited true (.storeItem false) = false := rfl
```

</details>

> 第十九条　不可移动红色文化遗存保护范围内，不得进行与红色文化遗存保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行其他建设工程或者上述作业的，必须保证不可移动红色文化遗存的安全，由相关主管部门征求市人民政府文化行政主管部门意见后办理。

[第 19 条 · 不可移动红色文化遗存保护范围内无关建设工程 · 查看 Lean 形式化](牡丹江市红色文化遗存保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动红色文化遗存保护范围内无关建设工程。无关建设工程原则上不得进行。因特殊情况确需进行时，须保证遗存安全，由相关主管部门征求市文化行政主管部门意见后办理。 -/
def constructionMayBeProcessed (specialNeed safetyEnsured consultedBeforeProcessing : Bool) : Bool :=
  specialNeed && safetyEnsured && consultedBeforeProcessing

theorem priorCulturalConsultationRequired (specialNeed safetyEnsured : Bool) :
    constructionMayBeProcessed specialNeed safetyEnsured false = false := by
  cases specialNeed <;> cases safetyEnsured <;> rfl

example : constructionMayBeProcessed true true true = true := by decide
example : constructionMayBeProcessed true true false = false := by decide
example : constructionMayBeProcessed false true true = false := by decide
```

</details>

### [牡丹江市餐厨废弃物管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf)

索引公布日 2026-09-28，施行日 2026-09-28。

> 第十条　未取得特许经营权的企业，不得从事餐厨废弃物的经营性收运、处置活动。

[第 10 条 · 企业经营性收运或处置的特许经营条件 · 查看 Lean 形式化](牡丹江市餐厨废弃物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业经营性收运或处置的特许经营条件。企业未取得特许经营权时，经营性收运与处置分别受到禁止。 -/
def commercialActivityCompliant (franchised collectsTransports disposes : Bool) : Prop :=
  (collectsTransports = true ∨ disposes = true) → franchised = true

theorem either_commercial_activity_requires_franchise
    (franchised collectsTransports disposes : Bool)
    (h : commercialActivityCompliant franchised collectsTransports disposes) :
    (collectsTransports = true → franchised = true) ∧
      (disposes = true → franchised = true) :=
  ⟨fun hCollects => h (Or.inl hCollects), fun hDisposes => h (Or.inr hDisposes)⟩

example : commercialActivityCompliant true true true := by
  intro _
  rfl

example : ¬ commercialActivityCompliant false false true := by
  intro h
  cases h (Or.inr rfl)
```

</details>

### [镜泊湖水域船舶管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916)

索引公布日 2026-09-28，施行日 2026-09-28。

> 第十六条　单位和个人必须通过镜泊湖水域水上交通到达生产、经营等区域的，其自用船舶应当在镜泊湖风景名胜区管理机构指定的水域航行。

[第 16 条 · 单位或个人须经水上交通到达生产、经营等区域时的自用船舶航行 · 查看 Lean 形式化](镜泊湖水域船舶管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位或个人须经水上交通到达生产、经营等区域时的自用船舶航行。必须经过镜泊湖水域的主体，其自用船舶应在管理机构指定的水域航行。 -/
def navigationCompliant (needsLakeTransit selfUse inDesignatedWaters : Bool) : Prop :=
  needsLakeTransit = true → selfUse = true → inDesignatedWaters = true

theorem necessary_self_use_transit_outside_designation_violates
    (needsLakeTransit selfUse inDesignatedWaters : Bool)
    (hTransit : needsLakeTransit = true) (hSelfUse : selfUse = true)
    (hOutside : inDesignatedWaters = false) :
    ¬ navigationCompliant needsLakeTransit selfUse inDesignatedWaters := by
  intro h
  rw [hOutside] at h
  cases h hTransit hSelfUse

example : navigationCompliant true true true := by
  intro _ _
  rfl

example : ¬ navigationCompliant true true false :=
  necessary_self_use_transit_outside_designation_violates true true false rfl rfl rfl
```

</details>

### [镜泊湖水生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b)

索引公布日 2025-11-28，施行日 2026-01-01。

> 第十九条　牡丹江市、宁安市人民政府农业农村主管部门，应当在镜泊湖集水区域内合理布设农药包装、化肥包装、废旧农用薄膜、废弃食用菌菌包等农业废弃物回收点和贮存站，加强农业固体废物回收利用体系建设。

[第 19 条 · 镜泊湖集水区域农业废弃物回收设施 · 查看 Lean 形式化](镜泊湖水生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 镜泊湖集水区域农业废弃物回收设施。牡丹江市、宁安市农业农村主管部门在规定区域合理布设回收点和贮存站，并加强农业固体废物回收利用体系建设。 -/
def wasteCollectionDutiesMet (collectionPointsWellPlaced storageSitesWellPlaced systemStrengthened : Bool) : Bool :=
  collectionPointsWellPlaced && storageSitesWellPlaced && systemStrengthened

theorem storageSitesRequired (collectionPointsWellPlaced systemStrengthened : Bool) :
    wasteCollectionDutiesMet collectionPointsWellPlaced false systemStrengthened = false := by
  cases collectionPointsWellPlaced <;> rfl

example : wasteCollectionDutiesMet true true true = true := by decide
example : wasteCollectionDutiesMet true false true = false := by decide
example : wasteCollectionDutiesMet true true false = false := by decide
```

</details>

> 第三十三条　本条例自2026年1月1日起施行。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [牡丹江市人民代表大会及其常务委员会立法条例](原文/牡丹江市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 11 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 12 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 13 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 18 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 派员职责核对](条文补录2801.lean#L13) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 23 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 27 条 · 条件义务](条文补录401.lean#L15) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 32 条 · 派员职责核对](条文补录2801.lean#L26) · [第 33 条 · 阶段义务](条文补录501.lean#L15) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 35 条 · 条件义务](条文补录401.lean#L28) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 37 条 · 阶段义务](条文补录501.lean#L28) · [第 38 条 · 报告报送要求](条文补录2401.lean#L11) · [第 39 条 · 数量下限](条文补录101.lean#L26) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 41 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 42 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 43 条 · 过半数](条文补录101.lean#L37) · [第 44 条 · 可选决策程序](条文补录3101.lean#L82) · [第 45 条 · 可选办理方式](条文补录3101.lean#L96) · [第 46 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 47 条 · 及时办理](条文补录1201.lean#L13) · [第 48 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 50 条 · 决定审批主体](条文补录2201.lean#L12) · [第 51 条 · 过半数](条文补录101.lean#L52) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 53 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 54 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 55 条 · 办理程度核对](条文补录2501.lean#L13) · [第 56 条 · 明示途径核对](条文补录2701.lean#L12) · [57](牡丹江市人民代表大会及其常务委员会立法条例.lean#L11) · [第 58 条 · 及时办理](条文补录1201.lean#L26) · [第 59 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 60 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 61 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 62 条 · 前件与履行记录](条文补录10701.lean#L30) · [63](牡丹江市人民代表大会及其常务委员会立法条例.lean#L27) · [第 64 条 · 并列行为核对](条文补录2301.lean#L12) · [第 65 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [66](牡丹江市人民代表大会及其常务委员会立法条例.lean#L43) · [第 67 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 68 条 · 条件义务](条文补录401.lean#L41) · [第 69 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 70 条 · 主体许可行为](条文补录901.lean#L12) · [第 71 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 72 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 73 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 74 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 75 条 · 何时开始施行](条文补录14201.lean#L14) |
| [牡丹江市人民代表大会常务委员会议事规则](原文/牡丹江市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 办理程度核对](条文补录2501.lean#L39) · [第 6 条 · 条件许可行为](条文补录901.lean#L25) · [第 7 条 · 过半数](条文补录101.lean#L66) · [第 8 条 · 决定审批主体](条文补录2201.lean#L25) · [第 9 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 10 条 · 前件和对应事项之同时办理](条文补录19501.lean#L8) · [第 11 条 · 条件许可行为](条文补录901.lean#L38) · [第 12 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 13 条 · 及时办理](条文补录1201.lean#L39) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 15 条 · 分句条件义务](条文补录601.lean#L14) · [第 16 条 · 会议公开和议程暂缓条件](条文补录11401.lean#L11) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 18 条 · 分句条件义务](条文补录601.lean#L27) · [19](牡丹江市人民代表大会常务委员会议事规则.lean#L11) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 22 条 · 可选办理方式](条文补录3101.lean#L124) · [第 23 条 · 期间授权分支核对](条文补录3701.lean#L26) · [24](牡丹江市人民代表大会常务委员会议事规则.lean#L29) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 26 条 · 可选行为记录](条文补录9901.lean#L12) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L57) · [第 28 条 · 暂缓表决记录](条文补录9901.lean#L31) · [第 29 条 · 可选行为记录](条文补录9901.lean#L50) · [第 30 条 · 按项核对审议与决定事项](条文补录9301.lean#L29) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 32 条 · 及时办理](条文补录1201.lean#L52) · [第 33 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 34 条 · 及时办理](条文补录1201.lean#L65) · [第 35 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 36 条 · 分句条件义务](条文补录601.lean#L40) · [第 37 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 39 条 · 义务](行为规范001.lean#L12) · [第 40 条 · 过半数](条文补录101.lean#L80) · [第 41 条 · 修正案优先表决](条文补录18601.lean#L9) · [第 42 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 43 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 44 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 45 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 46 条 · 何时开始施行](条文补录14201.lean#L28) |
| [牡丹江市人民代表大会议事规则](原文/牡丹江市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a) | 67 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14202.lean#L11) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 5 条 · 决定审批主体](条文补录2201.lean#L38) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 7 条 · 比例下限](条文补录101.lean#L95) · [第 8 条 · 按项核对列明工作](条文补录9301.lean#L46) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 10 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 12 条 · 过半数](条文补录101.lean#L108) · [第 13 条 · 按项核对审议与决定事项](条文补录9301.lean#L63) · [第 14 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 15 条 · 可选行为记录](条文补录9901.lean#L69) · [第 16 条 · 决定审批主体](条文补录2201.lean#L51) · [第 17 条 · 报告报送要求](条文补录2401.lean#L24) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 19 条 · 义务](行为规范001.lean#L19) · [第 20 条 · 主体许可行为](条文补录901.lean#L51) · [第 21 条 · 会议信息公开项目核对](条文补录11401.lean#L30) · [第 22 条 · 可选组织及规划](条文补录3101.lean#L138) · [第 23 条 · 决定审批主体](条文补录2201.lean#L64) · [第 24 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 25 条 · 办理程度核对](条文补录2501.lean#L52) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 27 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 29 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 30 条 · 及时办理](条文补录1201.lean#L78) · [第 31 条 · 数量下限](条文补录101.lean#L122) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L72) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 35 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 36 条 · 通知告知要求](条文补录2401.lean#L37) · [第 37 条 · 可选决策程序](条文补录3101.lean#L166) · [第 38 条 · 阶段义务](条文补录501.lean#L41) · [第 39 条 · 及时办理](条文补录1201.lean#L91) · [40](牡丹江市人民代表大会议事规则.lean#L11) · [第 41 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 42 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 43 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 44 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 46 条 · 组织实施主体](条文补录2201.lean#L77) · [第 47 条 · 备案报送与收件事实](条文补录11601.lean#L13) · [第 48 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 49 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 50 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 52 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 53 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 54 条 · 分句条件义务](条文补录601.lean#L53) · [第 55 条 · 可选事项正反记录核对](条文补录9701.lean#L92) · [第 56 条 · 主体许可行为](条文补录901.lean#L64) · [第 57 条 · 条件义务](条文补录401.lean#L54) · [第 58 条 · 义务](行为规范001.lean#L23) · [第 59 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 60 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 61 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 62 条 · 过半数](条文补录101.lean#L134) · [第 63 条 · 投票表决方式与适用事项](条文补录23101.lean#L8) · [第 64 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 65 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 66 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 67 条 · 何时开始施行](条文补录14201.lean#L45) |
| [牡丹江市住宅物业管理条例](原文/牡丹江市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 村居委员会职责](条文补录701.lean#L14) · [第 6 条 · 义务](行为规范001.lean#L76) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 8 条 · 日数余量](条文补录001.lean#L14) · [第 9 条 · 日数余量](条文补录001.lean#L28) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 12 条 · 数量下限](条文补录101.lean#L149) · [第 13 条 · 期限余量](数值规则.lean#L11) · [第 14 条 · 书面方式](条文补录1201.lean#L104) · [第 15 条 · 日数余量](条文补录001.lean#L43) · [第 16 条 · 数量下限](条文补录101.lean#L162) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 18 条 · 决定审批主体](条文补录2201.lean#L90) · [第 19 条 · 协助职责核对](条文补录2801.lean#L52) · [第 20 条 · 主体权利行使](条文补录901.lean#L77) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 22 条 · 层级履行核对](条文补录4701.lean#L28) · [23](牡丹江市住宅物业管理条例.lean#L11) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 26 条 · 及时办理](条文补录1201.lean#L130) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 28 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 29 条 · 义务](行为规范001.lean#L80) · [第 30 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 31 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 32 条 · 何时开始施行](条文补录001.lean#L57) |
| [牡丹江市城市绿化条例](原文/牡丹江市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L87) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L91) · [第 8 条 · 社会公开](条文补录1201.lean#L143) · [第 9 条 · 当时履责分支核对](条文补录3701.lean#L82) · [第 10 条 · 及时办理](条文补录1201.lean#L156) · [第 11 条 · 义务](行为规范001.lean#L95) · [第 12 条 · 义务](行为规范001.lean#L99) · [第 13 条 · 并列行为核对](条文补录2301.lean#L26) · [第 14 条 · 可选事项明示除外核对](条文补录8601.lean#L11) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 16 条 · 阶段义务](条文补录501.lean#L54) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 18 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 19 条 · 决定审批主体](条文补录2201.lean#L103) · [第 20 条 · 义务](行为规范001.lean#L103) · [第 21 条 · 禁止](行为规范001.lean#L107) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 23 条 · 禁止](行为规范001.lean#L111) · [24](牡丹江市城市绿化条例.lean#L11) · [第 25 条 · 会同办理](条文补录1201.lean#L169) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 27 条 · 条件义务](条文补录401.lean#L67) · [第 28 条 · 分句条件义务](条文补录601.lean#L66) · [29](牡丹江市城市绿化条例.lean#L54) · [第 30 条 · 禁止行为](条文补录001.lean#L70) · [第 31 条 · 阶段义务](条文补录501.lean#L67) · [第 32 条 · 义务](行为规范001.lean#L115) · [第 33 条 · 义务](行为规范001.lean#L119) · [第 34 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 35 条 · 倍数罚款](条文补录101.lean#L173) · [第 36 条 · 罚款区间](数值规则.lean#L25) · [第 37 条 · 倍数罚款](条文补录101.lean#L187) · [第 38 条 · 罚款区间](条文补录001.lean#L88) · [39](牡丹江市城市绿化条例.lean#L89) · [第 40 条 · 何时开始施行](条文补录14201.lean#L62) |
| [牡丹江市废弃食用菌菌包污染防治和综合利用条例](原文/牡丹江市废弃食用菌菌包污染防治和综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6) | 26 | [1](牡丹江市废弃食用菌菌包污染防治和综合利用条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [3](牡丹江市废弃食用菌菌包污染防治和综合利用条例.lean#L30) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [6](牡丹江市废弃食用菌菌包污染防治和综合利用条例.lean#L49) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 11 条 · 并列义务](条文补录401.lean#L80) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [15](牡丹江市废弃食用菌菌包污染防治和综合利用条例.lean#L74) · [16](牡丹江市废弃食用菌菌包污染防治和综合利用条例.lean#L94) · [第 17 条 · 义务](行为规范001.lean#L30) · [第 18 条 · 义务](行为规范001.lean#L34) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 20 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 21 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [22](牡丹江市废弃食用菌菌包污染防治和综合利用条例.lean#L108) · [第 23 条 · 主体权利行使](条文补录901.lean#L90) · [第 24 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 25 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 26 条 · 何时开始施行](条文补录14401.lean#L14) |
| [牡丹江市文明行为促进条例](原文/牡丹江市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L47) · [第 3 条 · 适应关系核对](条文补录2701.lean#L38) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 9 条 · 义务](行为规范001.lean#L41) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 11 条 · 鼓励事项](条文补录1501.lean#L26) · [12](牡丹江市文明行为促进条例.lean#L38) · [第 13 条 · 开展活动](条文补录1701.lean#L25) · [第 14 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 16 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 18 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 19 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 20 条 · 义务](行为规范001.lean#L45) · [第 21 条 · 及时办理](条文补录1201.lean#L182) · [第 22 条 · 及时办理](条文补录1201.lean#L195) · [第 23 条 · 义务](行为规范001.lean#L49) · [第 24 条 · 义务](行为规范001.lean#L53) · [第 25 条 · 义务](行为规范001.lean#L57) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 28 条 · 村居委员会职责](条文补录701.lean#L40) · [第 29 条 · 义务](行为规范001.lean#L61) · [第 30 条 · 义务](行为规范001.lean#L65) · [第 31 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 32 条 · 层级履行核对](条文补录4701.lean#L43) · [第 33 条 · 义务](行为规范001.lean#L69) · [34](牡丹江市文明行为促进条例.lean#L11) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 36 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 37 条 · 何时开始施行](条文补录14201.lean#L76) |
| [牡丹江市红色文化遗存保护利用条例](原文/牡丹江市红色文化遗存保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f) | 37 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 并列义务](条文补录401.lean#L93) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 加强工作](条文补录1701.lean#L38) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 鼓励事项](条文补录1501.lean#L40) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 11 条 · 义务](行为规范001.lean#L126) · [第 12 条 · 并列两项任务](条文补录1101.lean#L26) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L103) · [第 14 条 · 层级履行核对](条文补录4701.lean#L58) · [第 15 条 · 两项禁止](条文补录601.lean#L79) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L25) · [18](牡丹江市红色文化遗存保护利用条例.lean#L37) · [19](牡丹江市红色文化遗存保护利用条例.lean#L11) · [第 20 条 · 条件义务](条文补录401.lean#L106) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 23 条 · 会同办理](条文补录1201.lean#L208) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 26 条 · 鼓励事项](条文补录1501.lean#L54) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 29 条 · 办理程度核对](条文补录2501.lean#L78) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 31 条 · 层级履行核对](条文补录4701.lean#L73) · [第 32 条 · 罚款区间](条文补录001.lean#L101) · [第 33 条 · 罚款区间](条文补录001.lean#L117) · [第 34 条 · 罚款区间](条文补录001.lean#L131) · [第 35 条 · 罚款区间](数值规则.lean#L38) · [第 36 条 · 罚款区间](条文补录001.lean#L144) · [第 37 条 · 何时开始施行](条文补录14201.lean#L90) |
| [牡丹江市餐厨废弃物管理条例](原文/牡丹江市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 4 条 · 决定审批主体](条文补录2201.lean#L116) · [第 5 条 · 义务](行为规范001.lean#L133) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L137) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 9 条 · 义务](行为规范001.lean#L141) · [10](牡丹江市餐厨废弃物管理条例.lean#L11) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 12 条 · 日数余量](条文补录001.lean#L157) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 14 条 · 义务](行为规范001.lean#L145) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 16 条 · 分句条件义务](条文补录601.lean#L105) · [第 17 条 · 义务](行为规范001.lean#L149) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 19 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 21 条 · 主体许可行为](条文补录901.lean#L103) · [第 22 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 23 条 · 罚款区间](条文补录001.lean#L175) · [第 24 条 · 罚款区间](数值规则.lean#L51) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 26 条 · 何时开始施行](条文补录14201.lean#L104) |
| [镜泊湖水域船舶管理条例](原文/镜泊湖水域船舶管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 义务](行为规范001.lean#L156) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 9 条 · 义务](行为规范001.lean#L160) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L78) · [16](镜泊湖水域船舶管理条例.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L164) · [第 18 条 · 规定要求核对](条文补录1401.lean#L26) · [第 19 条 · 报告报送要求](条文补录2401.lean#L50) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 21 条 · 罚款区间](条文补录001.lean#L188) · [第 22 条 · 任一情形](条文补录001.lean#L201) · [第 23 条 · 罚款区间](条文补录001.lean#L217) · [第 24 条 · 罚款区间](数值规则.lean#L64) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 26 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 27 条 · 何时开始施行](条文补录14201.lean#L118) |
| [镜泊湖水生态环境保护条例](原文/镜泊湖水生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 5 条 · 鼓励事项](条文补录1501.lean#L68) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 7 条 · 并列依据核对](条文补录2301.lean#L40) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L171) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 12 条 · 义务](行为规范001.lean#L175) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L179) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 16 条 · 并列义务](条文补录401.lean#L119) · [第 17 条 · 义务](行为规范001.lean#L183) · [第 18 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [19](镜泊湖水生态环境保护条例.lean#L11) · [第 20 条 · 条件义务](条文补录401.lean#L132) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 23 条 · 规划方案核对](条文补录1401.lean#L39) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 25 条 · 加强工作](条文补录1701.lean#L51) · [第 26 条 · 义务](行为规范001.lean#L187) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 28 条 · 加强工作](条文补录1701.lean#L64) · [第 29 条 · 并列两项任务](条文补录1101.lean#L39) · [第 30 条 · 分句条件义务](条文补录601.lean#L118) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 32 条 · 另有规定转致核对](条文补录3301.lean#L68) · [33](施行日期.lean#L1) |
