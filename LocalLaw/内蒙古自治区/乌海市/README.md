# 乌海市地方性法规

[返回内蒙古自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 439 / 439 个可计条号，其中 428 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [乌海市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834)

按索引 2024-06-07 公布版本，2024-06-07 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](乌海市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [乌海市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa)

索引公布日 2022-06-02，施行日 2022-07-01。

> 第二十六条　业主共同决定由物业服务人提供物业管理的，可以授权业主委员会或者物业管理委员会进行招标，继续聘用原物业服务人的除外。
> 业主与物业服务人对收费标准不能达成一致意见的，双方应当委托专业评估机构评估。双方对委托专业评估机构意见不一致的，由市、区人民政府住宅物业行政主管部门指定专业评估机构评估。
> 鼓励业主通过市住宅物业行政主管部门建立的招投标平台选聘物业服务人。

[第 26 条 · 收费标准争议 · 查看 Lean 形式化](乌海市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费标准争议。区分双方委托评估与主管部门指定评估 -/
inductive AssessmentRoute where
  | noAssessmentRequiredByThisClause
  | jointEngagement
  | designationByCityOrDistrictAuthority
  deriving DecidableEq

def assessmentRoute (feeAgreement engagementAgreement : Bool) : AssessmentRoute :=
  if feeAgreement then .noAssessmentRequiredByThisClause
  else if engagementAgreement then .jointEngagement
  else .designationByCityOrDistrictAuthority

theorem assessmentRouteOnFeeDispute (engagementAgreement : Bool) :
    assessmentRoute false engagementAgreement =
      (if engagementAgreement then AssessmentRoute.jointEngagement
        else AssessmentRoute.designationByCityOrDistrictAuthority) := by
  rfl

example : assessmentRoute false true = .jointEngagement := by decide
example : assessmentRoute false false = .designationByCityOrDistrictAuthority := by decide
example : assessmentRoute true false ≠ .designationByCityOrDistrictAuthority := by decide
```

</details>

> 第四十条　专项维修资金属于业主所有，应当用于共用部位、共用设施设备保修期满后维修、更新和改造，不得挪作他用。
> 专项维修资金由人民政府住宅物业行政主管部门代管，存入银行专用账户。
> 市人民政府住宅物业行政主管部门应当优化专项维修资金使用流程，简化申请材料，缩短审核时限。建立紧急维修事项清单，符合清单内容的，业主委员会可直接申请使用维修资金，尚未产生业主委员会的，由镇人民政府、街道办事处或社区组织代为维修，并从维修资金中列支相关费用。因排水、消防设施、电梯等紧急事项使用维修资金的，维修工程完成后，应当公开维修资金使用总额及业主分摊情况。

[第 40 条 · 紧急维修事项的维修资金申请 · 查看 Lean 形式化](乌海市住宅物业管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 紧急维修事项的维修资金申请。符合紧急维修事项清单的，业主委员会可直接申请使用维修资金，尚无业主委员会的由规定主体代修并列支 -/
inductive EmergencyRepairRoute where
  | outsideListedProcedure
  | committeeDirectApplication
  | substituteRepairChargedToFund
  deriving DecidableEq

def emergencyRepairRoute (onEmergencyList hasOwnersCommittee : Bool) :
    EmergencyRepairRoute :=
  if !onEmergencyList then .outsideListedProcedure
  else if hasOwnersCommittee then .committeeDirectApplication
  else .substituteRepairChargedToFund

theorem listedRepairWithoutCommittee (onEmergencyList : Bool) :
    emergencyRepairRoute onEmergencyList false = .substituteRepairChargedToFund ↔
      onEmergencyList = true := by
  cases onEmergencyList <;> decide

example : emergencyRepairRoute true false = .substituteRepairChargedToFund := by decide
example : emergencyRepairRoute true true = .committeeDirectApplication := by decide
example : emergencyRepairRoute false true ≠ .committeeDirectApplication := by decide
```

</details>

### [乌海市促进可降解材料产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7)

索引公布日 2023-08-09，施行日 2023-09-01。

> 第十条　市人民政府鼓励企业与科研院所合作创建煤基生物可降解材料自治区级重点实验室和国家级技术创新中心，每年安排财政研发资金予以支持，并建立与年度科研经费同步增长机制。

[第 10 条 · 市政府对合作创建煤基生物可降解材料科研平台的扶持 · 查看 Lean 形式化](乌海市促进可降解材料产业发展条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府对合作创建煤基生物可降解材料科研平台的扶持。鼓励企业与科研院所合作创建该领域自治区级重点实验室和国家级技术创新中心，市政府每年安排财政研发资金，并建立与年度科研经费同步增长机制。 -/
inductive ResearchPlatform where
  | regionalKeyLaboratory | nationalInnovationCenter | other
  deriving DecidableEq

inductive SupportMeasure where
  | encouragement | annualResearchFunding | synchronizedGrowthMechanism
  deriving DecidableEq

def supportMeasures (coalBasedBiodegradableMaterials enterpriseInstituteCollaboration : Bool)
    (platform : ResearchPlatform) : List SupportMeasure :=
  if coalBasedBiodegradableMaterials && enterpriseInstituteCollaboration &&
      decide (platform = .regionalKeyLaboratory ∨ platform = .nationalInnovationCenter) then
    [.encouragement, .annualResearchFunding, .synchronizedGrowthMechanism]
  else []

theorem eligibleCollaborationReceivesSupport :
    supportMeasures true true .nationalInnovationCenter =
      [.encouragement, .annualResearchFunding, .synchronizedGrowthMechanism] := rfl

example : supportMeasures true true .regionalKeyLaboratory ≠ [] := by decide
example : supportMeasures false true .regionalKeyLaboratory = [] := rfl
example : supportMeasures true false .regionalKeyLaboratory = [] := rfl
```

</details>

> 第十七条　市人民代表大会常务委员会每年听取审议一次市人民政府关于促进可降解材料产业发展情况的报告。

[第 17 条 · 年度报告 · 查看 Lean 形式化](乌海市促进可降解材料产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度报告。同一年度内对市政府提交的产业发展报告听取审议一次 -/
def annualReviewCompliant (municipalGovernmentReport : Bool) (hearingsAndReviews : Nat) : Prop :=
  municipalGovernmentReport = true ∧ hearingsAndReviews = 1

theorem excessReviewsFail (report : Bool) (count : Nat) (excess : 2 ≤ count) :
    ¬ annualReviewCompliant report count := by
  intro compliant
  have exactCount := compliant.2
  omega

example : annualReviewCompliant true 1 := by
  unfold annualReviewCompliant
  decide
example : ¬ annualReviewCompliant true 2 := by
  unfold annualReviewCompliant
  decide
```

</details>

> 第十八条　违反本条例规定的行为，《中华人民共和国循环经济促进法》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 18 条 · 具体处罚规定的衔接 · 查看 Lean 形式化](乌海市促进可降解材料产业发展条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具体处罚规定的衔接。违反本条例且有关法律法规已有具体处罚规定时适用该规定 -/
def applyExistingPenaltyRule (violatesOrdinance hasSpecificPenaltyRule : Bool) : Bool :=
  violatesOrdinance && hasSpecificPenaltyRule

theorem noViolationNoReferral (specificRule : Bool) :
    applyExistingPenaltyRule false specificRule = false := rfl

example : applyExistingPenaltyRule true true = true := by decide
example : applyExistingPenaltyRule true false = false := by decide
```

</details>

### [乌海市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8)

索引公布日 2024-12-10，施行日 2025-04-01。

> 第十条　任何单位和个人有权对违法养犬行为进行投诉举报，相关部门应当予以处理。

[第 10 条 · 犬只管理的投诉举报及部门处理 · 查看 Lean 形式化](乌海市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只管理的投诉举报及部门处理。单位和个人均可就违法养犬行为投诉或举报，相关部门应当予以处理。 -/
inductive Reporter where
  | organization
  | individual

inductive SubmissionKind where
  | complaint
  | report

def maySubmit (_ : Reporter) (concernsUnlawfulDogKeeping : Bool) : Bool :=
  concernsUnlawfulDogKeeping

def mustHandle (reporter : Reporter) (submission : Option SubmissionKind)
    (concernsUnlawfulDogKeeping isRelevantDepartment : Bool) : Bool :=
  (submission.isSome && maySubmit reporter concernsUnlawfulDogKeeping) && isRelevantDepartment

theorem reportAndComplaintBothRequireHandling
    (concernsUnlawfulDogKeeping isRelevantDepartment : Bool) :
    (mustHandle .organization (some .report) concernsUnlawfulDogKeeping isRelevantDepartment &&
      mustHandle .individual (some .complaint) concernsUnlawfulDogKeeping isRelevantDepartment) =
      (concernsUnlawfulDogKeeping && isRelevantDepartment) := by
  cases concernsUnlawfulDogKeeping <;> cases isRelevantDepartment <;> decide

example : mustHandle .individual (some .complaint) true true = true := by decide
example : mustHandle .organization none true true = false := by decide
example : mustHandle .organization (some .report) true false = false := by decide
example : mustHandle .organization (some .report) false true = false := by decide
```

</details>

> 第三十三条　违反本条例规定的行为，《中华人民共和国动物防疫法》《中华人民共和国治安管理处罚法》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 33 条 · 处罚法规适用 · 查看 Lean 形式化](乌海市养犬管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚法规适用。违反本条例行为已有相关法律法规具体处罚规定的，从其规定。 -/
def usesExistingDogPenalty (violatesLocalRules animalHealthSpecificPenalty publicSecuritySpecificPenalty
    otherRelevantSpecificPenalty : Bool) : Bool :=
  violatesLocalRules && (animalHealthSpecificPenalty || publicSecuritySpecificPenalty || otherRelevantSpecificPenalty)

theorem dogViolationExistingPenaltyIff (violatesLocalRules animalHealthSpecificPenalty
    publicSecuritySpecificPenalty otherRelevantSpecificPenalty : Bool) :
    usesExistingDogPenalty violatesLocalRules animalHealthSpecificPenalty publicSecuritySpecificPenalty
      otherRelevantSpecificPenalty = true ↔
    violatesLocalRules = true ∧ (animalHealthSpecificPenalty = true ∨ publicSecuritySpecificPenalty = true ∨
      otherRelevantSpecificPenalty = true) := by
  simp [usesExistingDogPenalty, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : usesExistingDogPenalty true false true false = true := by decide
example : usesExistingDogPenalty true false false false = false := by decide
example : usesExistingDogPenalty false true false false = false := by decide
```

</details>

### [乌海市地下水保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第十五条　禁止通过渗井、渗坑、天然裂隙、溶洞或者国家禁止的其他方式排放放射性废液。

[第 15 条 · 以法规规定的方式排放放射性废液 · 查看 Lean 形式化](乌海市地下水保护条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以法规规定的方式排放放射性废液。对本条列举以及国家禁止的其他排放方式，禁止以该方式排放放射性废液。 -/
def dischargeProhibited
    (radioactiveWastewater listedMethod nationallyProhibitedMethod : Bool) : Bool :=
  radioactiveWastewater && (listedMethod || nationallyProhibitedMethod)

theorem nationalProhibitionSuffices :
    dischargeProhibited true false true = true := rfl

example : dischargeProhibited true true false = true := rfl
example : dischargeProhibited false true true = false := rfl
```

</details>

> 第十六条　禁止利用无防渗漏措施的沟渠、坑塘等输送或者贮存含有毒有害污染物的废水、含病原体的污水和其他废弃物。

[第 16 条 · 含有毒有害污染物废水支路 · 查看 Lean 形式化](乌海市地下水保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 含有毒有害污染物废水支路。以借助沟渠、坑塘等输送或贮存该类废水且相应设施未采取防渗漏措施为禁止条件 -/
def wastewaterConductBarred
    (coveredFacility containsToxicPollutants conveys stores hasSeepageControl : Bool) : Bool :=
  coveredFacility && containsToxicPollutants && (conveys || stores) && !hasSeepageControl

theorem coveredWastewaterConduct (conveys stores : Bool) :
    wastewaterConductBarred true true conveys stores false = (conveys || stores) ∧
    wastewaterConductBarred true true conveys stores true = false := by
  cases conveys <;> cases stores <;> decide

example : wastewaterConductBarred true true false true false = true := by decide
example : wastewaterConductBarred true true true false true = false := by decide
```

</details>

> 第二十三条　饮用水水源一级保护区周边应当设置隔离防护设施，实行封闭式管理。
> 取水口和一级保护区应当安装视频监控系统，并实现与供水单位、水行政、生态环境、公安等部门联网。

[第 23 条 · 饮用水水源一级保护区的封闭管理 · 查看 Lean 形式化](乌海市地下水保护条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源一级保护区的封闭管理。一级保护区实行封闭式管理。本模型限于管理义务。 -/
inductive WaterZone where
  | primary | secondary | other
  deriving DecidableEq

def closedManagementRequired (zone : WaterZone) : Bool :=
  match zone with
  | .primary => true
  | _ => false

theorem primaryZoneRequiresClosedManagement :
    closedManagementRequired .primary = true := rfl

example : closedManagementRequired .primary ≠ false := by decide
example : closedManagementRequired .secondary = false := rfl
```

</details>

> 第二十五条　违反本条例规定的行为，《中华人民共和国生态环境法典》和有关法律、法规已经作出具体处罚规定的，从其规定。

[第 25 条 · 具体处罚规定的转致 · 查看 Lean 形式化](乌海市地下水保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具体处罚规定的转致。行为违反本条例，且生态环境法典或有关法律、法规已有具体处罚规定时，从其规定 -/
def followSpecificPenalty
    (violatesOrdinance codeSpecifiesPenalty otherLawSpecifiesPenalty : Bool) : Bool :=
  violatesOrdinance && (codeSpecifiesPenalty || otherLawSpecifiesPenalty)

theorem specificPenaltySources (codeRule otherRule : Bool) :
    followSpecificPenalty true codeRule otherRule = (codeRule || otherRule) ∧
    followSpecificPenalty false codeRule otherRule = false := by
  cases codeRule <;> cases otherRule <;> decide

example : followSpecificPenalty true false true = true := by decide
example : followSpecificPenalty false true true = false := by decide
```

</details>

### [乌海市城市综合管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5)

索引公布日 2024-12-10，施行日 2024-12-10。

> 第三条　本条例所规范的城市综合管理的范围是：市政公用设施运行、市容环境卫生管理、园林绿化管理等方面的全部工作；市、区人民政府依法确定的与城市管理密切相关、需要纳入统一管理的公共空间秩序管理、违法建设治理、环境保护管理、交通管理、应急管理等方面的部分工作。

[第 3 条 · 城市综合管理的范围 · 查看 Lean 形式化](乌海市城市综合管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市综合管理的范围。市政公用设施运行、市容环卫和园林绿化全量纳入。条例所列密切相关领域中的部分工作，由市、区政府依法确定并根据统一管理需要纳入。 -/
inductive WorkArea where
  | utility | sanitation | greenery | related
  deriving DecidableEq

def withinScope (area : WorkArea) (lawfullyDesignated needsUnifiedManagement : Bool) : Bool :=
  match area with
  | .utility | .sanitation | .greenery => true
  | .related => lawfullyDesignated && needsUnifiedManagement

theorem utilityWorkCovered (designated needed : Bool) :
    withinScope .utility designated needed = true := rfl

example : withinScope .greenery false false = true := rfl
example : withinScope .related true false = false := rfl
```

</details>

> 第二十六条　对影响沿街秩序的乞讨、占卜、游医等人员，民政、公安、卫生健康等部门应当按照各自职责做好管理工作。
> 临时摆摊设点、流动商贩、临时务工人员应当在规定的区域、时段内开展经营活动，不得损坏公共设施，保持环境整洁。

[第 26 条 · 临时摆摊设点、流动商贩、临时务工人员的经营活动 · 查看 Lean 形式化](乌海市城市综合管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时摆摊设点、流动商贩、临时务工人员的经营活动。经营须符合规定区域和时段，且须维持公共设施及环境。 -/
def compliantTemporaryTrade (inArea inHours damagesFacilities keepsClean : Bool) : Bool :=
  inArea && inHours && !damagesFacilities && keepsClean

theorem compliantTemporaryTrade_hasAreaAndTime {a h d c : Bool}
    (complies : compliantTemporaryTrade a h d c = true) :
    a = true ∧ h = true ∧ d = false ∧ c = true := by
  cases a <;> cases h <;> cases d <;> cases c <;> simp_all [compliantTemporaryTrade]

example : compliantTemporaryTrade true true false true = true := by decide
example : compliantTemporaryTrade true false false true = false := by decide
example : compliantTemporaryTrade true true true true = false := by decide
```

</details>

> 第三十二条　市人民政府住房和城乡建设部门、各区城市管理综合执法部门与相关行政管理部门应当相互配合、相互监督，对不履行法定职责或者协助义务的行为提出书面行政建议，或者提请同级人民政府予以纠正。

[第 32 条 · 相关部门对不履行法定职责或协助义务的行为 · 查看 Lean 形式化](乌海市城市综合管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关部门对不履行法定职责或协助义务的行为。出现任一履职缺失时，书面行政建议和提请同级人民政府纠正为两条可选途径。 -/
def supervisionResponse (failsDuty failsCooperation writtenAdvice sameLevelReferral : Bool) : Bool :=
  !(failsDuty || failsCooperation) || writtenAdvice || sameLevelReferral

theorem supervisionResponse_withoutWrittenAdvice {d c r : Bool}
    (failure : (d || c) = true)
    (complies : supervisionResponse d c false r = true) : r = true := by
  simpa [supervisionResponse, failure] using complies

example : supervisionResponse false true true false = true := by decide
example : supervisionResponse true false false false = false := by decide
example : supervisionResponse true true false true = true := by decide
```

</details>

### [乌海市工业用地土壤污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第十五条　市人民政府生态环境主管部门及其派出机构和其他负有土壤污染防治监督管理职责的部门，有权对从事可能造成土壤污染活动的工业企业和其他生产经营者以及生态环境技术服务机构等进行现场检查。

[第 15 条 · 现场检查对象 · 查看 Lean 形式化](乌海市工业用地土壤污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现场检查对象。具有法定监管权限的部门可以检查可能造成土壤污染的工业企业、其他生产经营者或生态环境技术服务机构 -/
def inspectionAuthorized (competent industrial otherOperator risky service : Bool) : Bool :=
  competent && (((industrial || otherOperator) && risky) || service)

theorem serviceInspection (industrial otherOperator risky : Bool) :
    inspectionAuthorized true industrial otherOperator risky true = true := by
  simp [inspectionAuthorized]

example : inspectionAuthorized true false true true false = true := by decide
example : inspectionAuthorized true true false false false = false := by decide
example : inspectionAuthorized false false false false true = false := by decide
```

</details>

> 第二十二条　经土壤污染风险评估报告评审表明，不需实施风险管控或者修复且可以安全利用的，由市人民政府生态环境主管部门会同自然资源等有关部门按规定将其移出污染地块名录。

[第 22 条 · 移出污染地块名录 · 查看 Lean 形式化](乌海市工业用地土壤污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 移出污染地块名录。评审表明无需管控或修复且可安全利用时触发移出 -/
def removalRequired (reviewed needsControl needsRemediation safeUse : Bool) : Bool :=
  reviewed && !needsControl && !needsRemediation && safeUse

theorem removalConditions (needsControl needsRemediation safeUse : Bool) :
    removalRequired true needsControl needsRemediation safeUse = true ↔
      needsControl = false ∧ needsRemediation = false ∧ safeUse = true := by
  cases needsControl <;> cases needsRemediation <;> cases safeUse <;> decide

example : removalRequired true false false true = true := by decide
example : removalRequired true false true true = false := by decide
example : removalRequired false false false true = false := by decide
```

</details>

### [乌海市海勃湾生态涵养区保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第九条　编制海勃湾生态涵养区保护规划、建设控制规划以及专项规划，应当准确把握海勃湾生态涵养区在全市经济发展和城市布局中的功能定位以及在周边地区的生态定位、产业定位和服务定位。
> 对允许发展的产业和项目、公共基础设施和公益项目、农区居民和涉农企业生产生活用地范围应当予以明确。

[第 9 条 · 保护规划、建设控制规划及专项规划的编制 · 查看 Lean 形式化](乌海市海勃湾生态涵养区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护规划、建设控制规划及专项规划的编制。将全市功能定位、周边各项定位及三类事项的明确性作为内容条件 -/
def planningContent (cityRole ecologyRole industryRole serviceRole permittedProjects publicProjects ruralLandScope : Bool) : Bool :=
  cityRole && ecologyRole && industryRole && serviceRole && permittedProjects && publicProjects && ruralLandScope

theorem planningRequiresLandScope (cityRole ecologyRole industryRole serviceRole permittedProjects publicProjects : Bool) :
    planningContent cityRole ecologyRole industryRole serviceRole permittedProjects publicProjects false = false := by
  simp [planningContent]

example : planningContent true true true true true true true = true := by decide
example : planningContent true true true true true true false = false := by decide
```

</details>

> 第三十条　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国黄河保护法》和有关法律、法规，已经作出具体处罚规定的，从其规定。

[第 30 条 · 已有具体处罚规定的衔接 · 查看 Lean 形式化](乌海市海勃湾生态涵养区保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已有具体处罚规定的衔接。对违反本条例的行为，当列明法典、法律或者其他有关法律法规已有具体处罚规定时，从其规定 -/
def followSpecificPenalty (violation ecologicalCode yellowRiverLaw otherLawOrRegulation : Bool) : Bool :=
  violation && (ecologicalCode || yellowRiverLaw || otherLawOrRegulation)

theorem otherSpecificPenaltyApplies (ecologicalCode yellowRiverLaw : Bool) :
    followSpecificPenalty true ecologicalCode yellowRiverLaw true = true := by
  simp [followSpecificPenalty]

example : followSpecificPenalty true false false true = true := by decide
example : followSpecificPenalty true false false false = false := by decide
```

</details>

> 第三十五条　本条例自2026年8月15日起施行。

[第 35 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260815 day

theorem boundary : ¬ started 20260814 ∧ started 20260815 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [乌海市矿区环境综合治理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第六条　市、区人民政府自然资源主管部门对矿区环境综合治理工作进行牵头统筹，生态环境、交通运输、水行政、应急管理、能源、公安等部门按照职责分工对矿区环境综合治理依法进行监督管理。

[第 6 条 · 市、区矿区环境治理的职责分工 · 查看 Lean 形式化](乌海市矿区环境综合治理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区矿区环境治理的职责分工。同级自然资源主管部门牵头统筹。生态环境、交通运输、水行政等有关部门依职责分工依法监督管理。 -/
inductive Department where
  | naturalResources | ecology | transport | waterAdministration | other
  deriving DecidableEq

inductive GovernanceRole where
  | leadCoordination | supervise | noRole
  deriving DecidableEq

def governanceRole (department : Department) (assignedSupervision : Bool) : GovernanceRole :=
  match department with
  | .naturalResources => .leadCoordination
  | _ => if assignedSupervision then .supervise else .noRole

theorem naturalResourcesLeads (assigned : Bool) :
    governanceRole .naturalResources assigned = .leadCoordination := rfl

example : governanceRole .ecology true = .supervise := rfl
example : governanceRole .waterAdministration false = .noRole := rfl
```

</details>

> 第二十六条　矿山企业应当加强矿产开采、储存、装卸、运输等过程中的污染防治，严格控制粉尘、扬尘和气态污染物的排放，并采取下列措施：
> （一）露天开采煤矿夜间禁止开采；
> （二）对矿区内道路和物料堆场实行全面硬化；
> （三）对采掘场、排土场已形成的台阶进行覆压，采用抑尘剂等先进技术抑尘；
> （四）对矿石加工区实行围挡封闭；
> （五）凿岩、穿孔作业采用湿式作业方式或者带有收尘净化装置的凿岩设备，破碎、筛分、切割作业采用尘源密闭、局部抽风和安装除尘装置等方式；
> （六）采掘、排土等作业时要配备满足需要的洒水车、高压雾炮车等洒水降尘设备，对预爆区洒水预湿，严格控制扬尘污染；
> （七）露天开采应当采用无尘爆破等先进技术，实行错峰爆破；
> （八）其他防尘、抑尘、降尘和收尘措施。
> 前款所称夜间，是指非采暖期四月十六日至十月十四日晚八点至早六点，采暖期十月十五日至次年四月十五日晚八点至上午十点。

[第 26 条 · 第一款第一项及第二款 · 查看 Lean 形式化](乌海市矿区环境综合治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第一项及第二款。以当地采暖期标记和当日小时判断露天煤矿是否落入夜间禁采时段。 -/
def nightMiningProhibited (openPitCoal heatingSeason : Bool) (hour : Fin 24) : Bool :=
  openPitCoal && (decide (20 ≤ hour.val) || decide (hour.val < (if heatingSeason then 10 else 6)))

theorem eveningOpenPitCoalMiningProhibited (heatingSeason : Bool) (hour : Fin 24)
    (startsAtEight : 20 ≤ hour.val) :
    nightMiningProhibited true heatingSeason hour = true := by
  simp [nightMiningProhibited, startsAtEight]

example : nightMiningProhibited true true 9 = true := by decide
example : nightMiningProhibited true false 9 = false := by decide
example : nightMiningProhibited true true 10 = false := by decide
example : nightMiningProhibited true false 6 = false := by decide
example : nightMiningProhibited false true 20 = false := by decide
```

</details>

> 第三十五条　市、区人民政府应当采取有效措施，加强散煤的管理，禁止销售不符合散煤质量标准的煤炭。
> 区人民政府应当加大城乡居民燃煤污染综合治理力度，推进清洁取暖改造，以镇人民政府、街道办事处为单元整体推进“煤改电”、“煤改气”、利用新能源等分散式清洁取暖工程建设。

[第 35 条 · 第一款散煤销售禁止 · 查看 Lean 形式化](乌海市矿区环境综合治理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款散煤销售禁止。按销售行为及散煤质量标准是否满足判断该款的销售禁止。 -/
def triggersLooseCoalSaleProhibition
    (isSale isLooseCoal meetsQualityStandard : Bool) : Bool :=
  isSale && isLooseCoal && !meetsQualityStandard

theorem saleProhibitionTurnsOnQuality (meetsQualityStandard : Bool) :
    triggersLooseCoalSaleProhibition true true meetsQualityStandard =
      !meetsQualityStandard := rfl

example : triggersLooseCoalSaleProhibition true true false = true := rfl
example : triggersLooseCoalSaleProhibition true true true = false := rfl
example : triggersLooseCoalSaleProhibition false true false = false := rfl
```

</details>

### [乌海市节约用水条例](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a)

索引公布日 2023-04-06，施行日 2023-05-01。

> 第二十三条　城镇生态绿化应当选用与气候条件相适应的耐旱型树木、花草，优先选育适生灌木。
> 生态绿化应当科学调控灌溉面积，采用滴灌、微灌等高效节水灌溉方式，不得采用漫灌等高耗水灌溉方式，普及智能化灌溉管理，推广智能化精准灌溉。

[第 23 条 · 生态绿化灌溉方式 · 查看 Lean 形式化](乌海市节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态绿化灌溉方式。灌溉须采用高效节水方式，并禁止高耗水方式。 -/
def irrigationMethodConforms (waterEfficient highConsumption : Bool) : Bool :=
  waterEfficient && !highConsumption

theorem highConsumptionBarsIrrigation (efficient : Bool) :
    irrigationMethodConforms efficient true = false := by
  cases efficient <;> rfl

example : irrigationMethodConforms true false = true := by decide
example : irrigationMethodConforms false false = false := by decide
```

</details>

> 第三十六条　违反本条例第三十一条第二款的规定，用水实行包费制的，由市、区人民政府水行政主管部门责令责任单位限期改正；逾期未改正的，按照每包费一户二百元以上五百元以下的标准处以罚款。

[第 36 条 · 包费制超期未整改的罚款 · 查看 Lean 形式化](乌海市节约用水条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 包费制超期未整改的罚款。实行包费制且经责令限期改正而逾期未改正时，罚款按包费户数计，每户二百至五百元。 -/
def validPackageFeeFine (packageFee correctionOverdue : Bool)
    (households rate total : Nat) : Prop :=
  packageFee = true ∧ correctionOverdue = true ∧
    200 ≤ rate ∧ rate ≤ 500 ∧ total = households * rate

theorem packageFeeRateMinimum {packageFee overdue : Bool} {households rate total : Nat}
    (valid : validPackageFeeFine packageFee overdue households rate total) :
    200 ≤ rate := valid.2.2.1

example : validPackageFeeFine true true 4 500 2000 := by
  unfold validPackageFeeFine
  decide
example : ¬ validPackageFeeFine true false 4 500 2000 := by
  unfold validPackageFeeFine
  decide
example : ¬ validPackageFeeFine true true 4 501 2004 := by
  unfold validPackageFeeFine
  decide
```

</details>

### [乌海市黄河河道保护和管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78)

索引公布日 2025-06-09，施行日 2025-08-01。

> 第二十五条　各级总河长是本行政区域内河长制工作第一责任人，负责河长制工作的组织领导、决策部署和监督检查，统筹解决河长制工作任务落实中的重大问题。
> 各级河长应当分级分段做好责任河道的管理工作，协调和督促有关部门和单位以及下一级河长履行职责。

[第 25 条 · 总河长及河长职责 · 查看 Lean 形式化](乌海市黄河河道保护和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总河长及河长职责。分别核对总河长统筹职责与责任河段管理职责。 -/
def chiefDutiesMet (leads plans checks resolves : Bool) : Bool :=
  leads && plans && checks && resolves

def sectionDutiesMet (manages coordinates supervises : Bool) : Bool :=
  manages && coordinates && supervises

theorem riverChiefDutiesIncludeOversightAndCoordination
    (leads plans checks resolves manages coordinates supervises : Bool)
    (hchief : chiefDutiesMet leads plans checks resolves = true)
    (hsection : sectionDutiesMet manages coordinates supervises = true) :
    checks = true ∧ coordinates = true := by
  simp only [chiefDutiesMet, sectionDutiesMet, Bool.and_eq_true] at hchief hsection
  exact ⟨hchief.1.2, hsection.1.2⟩

example : chiefDutiesMet true true true true = true ∧
    sectionDutiesMet true true true = true := by decide
example : chiefDutiesMet true true false true = false ∧
    sectionDutiesMet true false true = false := by decide
```

</details>

> 第二十六条　市、区人民政府应当建立由水行政、公安、生态环境、自然资源、农牧、住房和城乡建设、交通运输等部门共同参与、协同配合、信息共享的联合执法机制，定期组织开展联合巡查，按照各自职责协同查处影响堤防护岸安全、阻碍行洪排涝畅通、损害河道生态环境等违法行为。

[第 26 条 · 联合执法机制 · 查看 Lean 形式化](乌海市黄河河道保护和管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联合执法机制。核对共同参与、协同配合、信息共享、定期联合巡查和按职责协同查处。 -/
def jointEnforcementMet
    (participation coordination sharing inspections enforcement : Bool) : Bool :=
  participation && coordination && sharing && inspections && enforcement

theorem jointEnforcementRequiresPeriodicInspections
    (participation coordination sharing enforcement : Bool) :
    jointEnforcementMet participation coordination sharing false enforcement = false := by
  simp [jointEnforcementMet]

example : jointEnforcementMet true true true true true = true := by decide
example : jointEnforcementMet true true true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [乌海市人民代表大会及其常务委员会立法条例](原文/乌海市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 可选行为记录](条文补录9901.lean#L12) · [第 4 条 · 清单义务适用](条文补录2001.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L16) · [第 7 条 · 制定编制主体](条文补录2201.lean#L12) · [第 8 条 · 办理程度核对](条文补录2501.lean#L13) · [第 9 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 12 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 15 条 · 分句条件义务](条文补录601.lean#L14) · [第 16 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 派员职责核对](条文补录2801.lean#L13) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 23 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 分句条件义务](条文补录601.lean#L27) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 28 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 29 条 · 阶段义务](条文补录501.lean#L28) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 31 条 · 可选行为记录](条文补录9901.lean#L31) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 33 条 · 派员职责核对](条文补录2801.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 38 条 · 报告报送要求](条文补录2401.lean#L11) · [39](乌海市人民代表大会及其常务委员会立法条例.lean#L13) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 41 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 42 条 · 暂缓表决记录](条文补录9901.lean#L50) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 44 条 · 过半数](条文补录101.lean#L26) · [第 45 条 · 可选决策程序](条文补录3101.lean#L68) · [第 46 条 · 可选办理方式](条文补录3101.lean#L82) · [第 47 条 · 前件和对应事项之事前办理](条文补录19501.lean#L8) · [第 48 条 · 日数余量](条文补录001.lean#L14) · [第 49 条 · 日数余量](条文补录001.lean#L28) · [第 50 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 51 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 52 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 54 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 55 条 · 过半数](条文补录101.lean#L42) · [第 56 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 57 条 · 并列行为核对](条文补录2301.lean#L12) · [第 58 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 59 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 60 条 · 义务](行为规范001.lean#L20) · [第 61 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 62 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 63 条 · 条件义务](条文补录401.lean#L28) · [第 64 条 · 报告报送要求](条文补录2401.lean#L24) · [第 65 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 66 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 67 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 68 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 69 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 70 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 71 条 · 何时开始施行](条文补录14201.lean#L14) |
| [乌海市住宅物业管理条例](原文/乌海市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列依据核对](条文补录2301.lean#L26) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L27) · [第 6 条 · 分项义务](条文补录301.lean#L31) · [第 7 条 · 分项义务](条文补录301.lean#L53) · [第 8 条 · 义务](行为规范001.lean#L31) · [第 9 条 · 阶段义务](条文补录501.lean#L41) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L35) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 13 条 · 日数余量](条文补录001.lean#L43) · [第 14 条 · 全部条件](条文补录001.lean#L57) · [第 15 条 · 义务](行为规范001.lean#L39) · [第 16 条 · 日数余量](条文补录001.lean#L76) · [第 17 条 · 义务](行为规范001.lean#L43) · [第 18 条 · 分句条件义务](条文补录601.lean#L40) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 20 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 21 条 · 期限余量](数值规则.lean#L11) · [第 22 条 · 分项义务](条文补录301.lean#L72) · [第 23 条 · 任一情形](条文补录001.lean#L90) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 25 条 · 两条可选路径核对](条文补录5301.lean#L11) · [26](乌海市住宅物业管理条例.lean#L11) · [第 27 条 · 两项禁止](条文补录601.lean#L53) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 29 条 · 义务](行为规范001.lean#L47) · [第 30 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 31 条 · 数量下限](条文补录101.lean#L55) · [第 32 条 · 义务](行为规范001.lean#L51) · [第 33 条 · 提前量](条文补录101.lean#L74) · [第 34 条 · 日数余量](条文补录001.lean#L108) · [第 35 条 · 公示公开要求](条文补录2401.lean#L37) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 37 条 · 及时办理](条文补录1201.lean#L26) · [第 38 条 · 分句条件义务](条文补录601.lean#L66) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L39) · [40](乌海市住宅物业管理条例.lean#L39) · [第 41 条 · 分句条件义务](条文补录601.lean#L79) · [第 42 条 · 及时办理](条文补录1201.lean#L52) · [第 43 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 44 条 · 罚款区间](条文补录001.lean#L128) · [第 45 条 · 罚款区间](条文补录001.lean#L141) · [第 46 条 · 罚款区间](条文补录001.lean#L154) · [第 47 条 · 罚款区间](条文补录001.lean#L167) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 49 条 · 何时开始施行](条文补录14201.lean#L28) |
| [乌海市促进可降解材料产业发展条例](原文/乌海市促进可降解材料产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L58) · [第 8 条 · 明示途径核对](条文补录2701.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L62) · [10](乌海市促进可降解材料产业发展条例.lean#L56) · [第 11 条 · 制度建立和完善分项核对](条文补录7201.lean#L11) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 13 条 · 可选办理方式](条文补录3101.lean#L96) · [第 14 条 · 义务](行为规范001.lean#L66) · [第 15 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 16 条 · 主体权利行使](条文补录901.lean#L12) · [17](乌海市促进可降解材料产业发展条例.lean#L11) · [18](乌海市促进可降解材料产业发展条例.lean#L32) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 20 条 · 何时开始施行](条文补录001.lean#L180) |
| [乌海市养犬管理条例](原文/乌海市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L73) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 8 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 9 条 · 明示途径核对](条文补录2701.lean#L25) · [10](乌海市养犬管理条例.lean#L11) · [第 11 条 · 日数余量](条文补录001.lean#L193) · [第 12 条 · 日数余量](条文补录001.lean#L208) · [第 13 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 14 条 · 全部条件](条文补录001.lean#L222) · [第 15 条 · 分项义务](条文补录301.lean#L100) · [第 16 条 · 及时办理](条文补录1201.lean#L65) · [第 17 条 · 及时办理](条文补录1201.lean#L78) · [第 18 条 · 分句条件义务](条文补录601.lean#L92) · [第 19 条 · 期限余量](数值规则.lean#L27) · [第 20 条 · 任一情形](条文补录001.lean#L237) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 22 条 · 数量上限](条文补录101.lean#L86) · [第 23 条 · 禁止行为](条文补录001.lean#L253) · [第 24 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 26 条 · 条件许可行为](条文补录901.lean#L25) · [第 27 条 · 立即办理](条文补录1201.lean#L91) · [第 28 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 29 条 · 分项义务](条文补录301.lean#L119) · [第 30 条 · 义务](行为规范001.lean#L77) · [第 31 条 · 义务](行为规范001.lean#L81) · [第 32 条 · 鼓励事项](条文补录1501.lean#L12) · [33](乌海市养犬管理条例.lean#L53) · [第 34 条 · 罚款区间](条文补录001.lean#L270) · [第 35 条 · 罚款区间](条文补录001.lean#L283) · [第 36 条 · 罚款区间](条文补录001.lean#L296) · [第 37 条 · 罚款区间](条文补录001.lean#L309) · [第 38 条 · 罚款区间](条文补录001.lean#L322) · [第 39 条 · 罚款区间](条文补录001.lean#L335) · [第 40 条 · 罚款区间](条文补录001.lean#L348) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 42 条 · 何时开始施行](条文补录001.lean#L361) |
| [乌海市地下水保护条例](原文/乌海市地下水保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L140) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 5 条 · 主体权利行使](条文补录901.lean#L38) · [第 6 条 · 义务](行为规范001.lean#L88) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 8 条 · 并列行为核对](条文补录2301.lean#L40) · [第 9 条 · 任一情形](条文补录001.lean#L374) · [第 10 条 · 制定文件](条文补录1601.lean#L38) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 12 条 · 并列两项任务](条文补录1101.lean#L13) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 14 条 · 并列行为核对](条文补录2301.lean#L54) · [15](乌海市地下水保护条例.lean#L55) · [16](乌海市地下水保护条例.lean#L11) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 制定编制主体](条文补录2201.lean#L25) · [第 20 条 · 层级履行核对](条文补录4701.lean#L13) · [第 21 条 · 禁止行为](条文补录001.lean#L395) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L38) · [23](乌海市地下水保护条例.lean#L70) · [第 24 条 · 义务](行为规范001.lean#L92) · [25](乌海市地下水保护条例.lean#L28) · [第 26 条 · 罚款区间](条文补录001.lean#L413) · [第 27 条 · 罚款区间](条文补录001.lean#L426) · [第 28 条 · 罚款区间](数值规则.lean#L40) · [第 29 条 · 罚款区间](条文补录001.lean#L439) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 31 条 · 何时开始施行](条文补录14201.lean#L42) |
| [乌海市城市综合管理条例](原文/乌海市城市综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L157) · [3](乌海市城市综合管理条例.lean#L56) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 并列义务](条文补录401.lean#L41) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 9 条 · 规定要求核对](条文补录1401.lean#L26) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 11 条 · 义务](行为规范001.lean#L99) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 14 条 · 并列义务](条文补录401.lean#L54) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 17 条 · 分句条件义务](条文补录601.lean#L105) · [第 18 条 · 条件禁令分支核对](条文补录3701.lean#L40) · [第 19 条 · 分项禁止](条文补录301.lean#L173) · [第 20 条 · 分项义务](条文补录301.lean#L193) · [第 21 条 · 分项义务](条文补录301.lean#L214) · [第 22 条 · 分项义务](条文补录301.lean#L233) · [第 23 条 · 义务](行为规范001.lean#L103) · [第 24 条 · 分项义务](条文补录301.lean#L252) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [26](乌海市城市综合管理条例.lean#L11) · [第 27 条 · 条件禁止](条文补录401.lean#L67) · [第 28 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 29 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 30 条 · 及时办理](条文补录1201.lean#L104) · [第 31 条 · 义务](行为规范001.lean#L107) · [32](乌海市城市综合管理条例.lean#L29) · [第 33 条 · 义务](行为规范001.lean#L111) · [第 34 条 · 义务](行为规范001.lean#L115) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 36 条 · 可选办理方式](条文补录3101.lean#L110) · [第 37 条 · 义务](行为规范001.lean#L119) · [第 38 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 39 条 · 罚款区间](条文补录001.lean#L452) · [第 40 条 · 罚款区间](条文补录001.lean#L465) · [第 41 条 · 罚款区间](条文补录001.lean#L479) · [第 42 条 · 罚款区间](条文补录001.lean#L492) · [第 43 条 · 罚款区间](数值规则.lean#L53) · [第 44 条 · 罚款上限](条文补录101.lean#L104) · [第 45 条 · 任一情形](条文补录001.lean#L505) · [第 46 条 · 何时开始施行](条文补录14201.lean#L56) |
| [乌海市工业用地土壤污染防治条例](原文/乌海市工业用地土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 并列两项任务](条文补录1101.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L126) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 7 条 · 明示途径核对](条文补录2701.lean#L51) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 10 条 · 分项义务](条文补录301.lean#L271) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 12 条 · 立即办理](条文补录1201.lean#L117) · [第 13 条 · 立即办理](条文补录1201.lean#L130) · [第 14 条 · 条件义务](条文补录401.lean#L80) · [15](乌海市工业用地土壤污染防治条例.lean#L11) · [第 16 条 · 范围含有明示项目](条文补录21201.lean#L12) · [第 17 条 · 标准规范核对](条文补录1401.lean#L39) · [第 18 条 · 并列原则核对](条文补录1401.lean#L52) · [第 19 条 · 任一情形](条文补录001.lean#L530) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L156) · [22](乌海市工业用地土壤污染防治条例.lean#L27) · [第 23 条 · 清单义务适用](条文补录2001.lean#L27) · [第 24 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 25 条 · 分句条件义务](条文补录601.lean#L118) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 27 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 28 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 29 条 · 罚款区间](数值规则.lean#L66) · [第 30 条 · 罚款区间](条文补录001.lean#L547) · [第 31 条 · 罚款区间](条文补录001.lean#L560) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 33 条 · 何时开始施行](条文补录14201.lean#L70) |
| [乌海市海勃湾生态涵养区保护条例](原文/乌海市海勃湾生态涵养区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 7 条 · 主体权利行使](条文补录901.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L133) · [9](乌海市海勃湾生态涵养区保护条例.lean#L11) · [第 10 条 · 并列行为核对](条文补录2301.lean#L68) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 12 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 15 条 · 结合情形核对](条文补录2701.lean#L77) · [第 16 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 19 条 · 义务](行为规范001.lean#L137) · [第 20 条 · 禁止行为](条文补录001.lean#L577) · [第 21 条 · 义务](行为规范001.lean#L141) · [第 22 条 · 义务](行为规范001.lean#L145) · [第 23 条 · 义务](行为规范001.lean#L149) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 25 条 · 义务](行为规范001.lean#L153) · [第 26 条 · 鼓励事项](条文补录1501.lean#L26) · [第 27 条 · 义务](行为规范001.lean#L157) · [第 28 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 29 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [30](乌海市海勃湾生态涵养区保护条例.lean#L27) · [第 31 条 · 任一情形](条文补录001.lean#L599) · [第 32 条 · 罚款区间](条文补录001.lean#L614) · [第 33 条 · 罚款区间](条文补录001.lean#L627) · [第 34 条 · 列举行为处分核对](条文补录3401.lean#L12) · [35](施行日期.lean#L1) |
| [乌海市矿区环境综合治理条例](原文/乌海市矿区环境综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L25) · [6](乌海市矿区环境综合治理条例.lean#L67) · [第 7 条 · 及时办理](条文补录1201.lean#L182) · [第 8 条 · 义务](行为规范001.lean#L164) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L168) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L172) · [第 13 条 · 义务](行为规范001.lean#L176) · [第 14 条 · 并列四项任务](条文补录1101.lean#L39) · [第 15 条 · 义务](行为规范001.lean#L180) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 17 条 · 义务](行为规范001.lean#L184) · [第 18 条 · 会同办理](条文补录1201.lean#L195) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 20 条 · 符合要求核对](条文补录3801.lean#L12) · [第 21 条 · 并列义务](条文补录401.lean#L93) · [第 22 条 · 办理程度核对](条文补录2501.lean#L52) · [第 23 条 · 并列两项任务](条文补录1101.lean#L52) · [第 24 条 · 并列四项任务](条文补录1101.lean#L65) · [第 25 条 · 及时办理](条文补录1201.lean#L208) · [26](乌海市矿区环境综合治理条例.lean#L11) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 28 条 · 义务](行为规范001.lean#L188) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 31 条 · 并列两项任务](条文补录1101.lean#L78) · [第 32 条 · 日数余量](条文补录001.lean#L640) · [第 33 条 · 逐年办理](条文补录1201.lean#L221) · [第 34 条 · 两项措施逐项核对](条文补录10401.lean#L69) · [35](乌海市矿区环境综合治理条例.lean#L39) · [第 36 条 · 办理程度核对](条文补录2501.lean#L65) · [第 37 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 38 条 · 罚款区间](条文补录001.lean#L654) · [第 39 条 · 罚款区间](数值规则.lean#L81) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 41 条 · 何时开始施行](条文补录14201.lean#L84) |
| [乌海市节约用水条例](原文/乌海市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L293) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 层级职责核对](条文补录4701.lean#L43) · [第 5 条 · 并列三项任务](条文补录1101.lean#L91) · [第 6 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 8 条 · 办理程度核对](条文补录2501.lean#L78) · [第 9 条 · 条件义务](条文补录401.lean#L106) · [第 10 条 · 条件义务](条文补录401.lean#L119) · [第 11 条 · 周期办理](条文补录1201.lean#L234) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 14 条 · 鼓励事项](条文补录1501.lean#L40) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 16 条 · 义务](行为规范001.lean#L195) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 18 条 · 并列三项任务](条文补录1101.lean#L104) · [第 19 条 · 条件义务](条文补录401.lean#L132) · [第 20 条 · 条件义务](条文补录401.lean#L145) · [第 21 条 · 推进职责核对](条文补录2801.lean#L52) · [第 22 条 · 义务](行为规范001.lean#L199) · [23](乌海市节约用水条例.lean#L11) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 25 条 · 加强工作](条文补录1701.lean#L25) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 27 条 · 并列两项任务](条文补录1101.lean#L117) · [第 28 条 · 并列五项任务](条文补录1101.lean#L130) · [第 29 条 · 政策表述与资格](条文补录1901.lean#L55) · [第 30 条 · 并列三项任务](条文补录1101.lean#L143) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 34 条 · 罚款区间](条文补录001.lean#L667) · [第 35 条 · 任一情形](条文补录001.lean#L682) · [36](乌海市节约用水条例.lean#L27) · [第 37 条 · 罚款区间](数值规则.lean#L96) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 39 条 · 何时开始施行](条文补录001.lean#L697) |
| [乌海市黄河河道保护和管理条例](原文/乌海市黄河河道保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L206) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 9 条 · 层级履行核对](条文补录4701.lean#L58) · [第 10 条 · 义务](行为规范001.lean#L210) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 12 条 · 办理管理主体](条文补录2201.lean#L38) · [第 13 条 · 条件义务](条文补录401.lean#L158) · [第 14 条 · 义务](行为规范001.lean#L214) · [第 15 条 · 分项禁止](条文补录301.lean#L309) · [第 16 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 17 条 · 条件禁止](条文补录401.lean#L171) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 19 条 · 义务](行为规范001.lean#L218) · [第 20 条 · 条件禁止](条文补录401.lean#L184) · [第 21 条 · 加强工作](条文补录1701.lean#L51) · [第 22 条 · 条件义务](条文补录401.lean#L197) · [第 23 条 · 义务](行为规范001.lean#L222) · [第 24 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [25](乌海市黄河河道保护和管理条例.lean#L11) · [26](乌海市黄河河道保护和管理条例.lean#L36) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 28 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 29 条 · 罚款区间](数值规则.lean#L109) · [第 30 条 · 罚款区间](条文补录001.lean#L710) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 32 条 · 何时开始施行](条文补录001.lean#L725) |
