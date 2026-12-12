# 南京市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **93 件**。其中 92 件合计 **4,406 条**，1 件条数待核。已开始 92 件，含 2588 条规则和 17 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [南京历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f)

索引公布日 2026-04-10，施行日 2026-07-01。

> 第二十三条　依法批准的保护规划，不得擅自修改；确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。修改后的保护规划，应当按照原审批程序报送审批。

[第 23 条 · 依法批准的保护规划确需修改 · 查看 Lean 形式化](南京历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法批准的保护规划确需修改。原审批机关须同意组织编制机关的专题报告，方可编制修改方案。修改后的规划须按原程序报批。 -/
def amendmentComplies (reportSubmitted originalAuthorityAgrees usesOriginalProcedure : Bool) : Bool :=
  reportSubmitted && originalAuthorityAgrees && usesOriginalProcedure

theorem differentProcedurePreventsCompliance (reportSubmitted originalAuthorityAgrees : Bool) :
    amendmentComplies reportSubmitted originalAuthorityAgrees false = false := by
  cases reportSubmitted <;> cases originalAuthorityAgrees <;> decide

example : amendmentComplies true true true = true := by decide
example : amendmentComplies true false true = false := by decide
```

</details>

> 第四十五条　活化利用历史建筑，在保持原有外观风貌、典型构件的基础上，符合相关保护规划、历史文化名城传承利用正负面清单以及结构、防火安全保障方案等要求，不改变不动产登记用途的，可以进行内部装修或者变更使用功能。

[第 45 条 · 历史建筑活化利用中的内部装修或使用功能变更 · 查看 Lean 形式化](南京历史文化名城保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑活化利用中的内部装修或使用功能变更。保持外观风貌和典型构件，符合保护规划、正负面清单及结构和防火安全保障方案等要求，并保持登记用途。 -/
def adaptiveReuseEligible (preservesAppearance preservesComponents meetsPlan meetsList
    meetsSafetyAndOtherRequirements preservesRegisteredUse : Bool) : Bool :=
  preservesAppearance && preservesComponents && meetsPlan && meetsList &&
    meetsSafetyAndOtherRequirements && preservesRegisteredUse

theorem registrationUseChangePreventsEligibility :
    adaptiveReuseEligible true true true true true false = false := by decide

example : adaptiveReuseEligible true true true true true true = true := by decide
example : adaptiveReuseEligible true false true true true true = false := by decide
```

</details>

### [南京市关于禁止燃放烟花爆竹的规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904)

索引公布日 2014-08-01，施行日 2015-01-01。

> 第四条　本规定由市、区人民政府组织实施。
> 各级公安机关是禁止燃放烟花爆竹工作的主管机关，负责本规定在辖区内的实施。
> 安全生产监督、工商、环境保护、交通运输、质量技术监督、城市管理、供销、教育、宣传等部门，按照各自职责，做好禁止燃放烟花爆竹相关工作。

[第 4 条 · 组织实施与部门协作 · 查看 Lean 形式化](南京市关于禁止燃放烟花爆竹的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织实施与部门协作。市、区人民政府组织实施，所列部门依职责协作。 -/
def organizedAndCoordinated (cityOrganized districtOrganized departmentWork : Bool) : Bool :=
  cityOrganized && districtOrganized && departmentWork

theorem coordinationRequiresDepartmentWork :
    organizedAndCoordinated true true false = false := rfl

example : organizedAndCoordinated true true true = true := rfl
example : organizedAndCoordinated true false true = false := rfl
```

</details>

> 第五条　各级人民政府，各单位，新闻、宣传机构，应当在公民中开展禁止燃放烟花爆竹的宣传教育。
> 学校教师和家长有义务对青少年进行禁止燃放烟花爆竹的教育。

[第 5 条 · 宣传教育职责 · 查看 Lean 形式化](南京市关于禁止燃放烟花爆竹的规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育职责。各级政府、单位及新闻宣传机构面向公民开展宣传教育，教师和家长还分别负有青少年教育义务。 -/
def educationDutiesMet (governmentEducation unitEducation mediaEducation
    teacherEducation parentEducation : Bool) : Bool :=
  governmentEducation && unitEducation && mediaEducation && teacherEducation && parentEducation

theorem teacherEducationDoesNotReplaceParentEducation :
    educationDutiesMet true true true true false = false := rfl

example : educationDutiesMet true true true true true = true := rfl
example : educationDutiesMet true true false true true = false := rfl
```

</details>

### [南京市安全生产条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4)

索引公布日 2023-06-19，施行日 2023-09-01。

> 第五条　生产经营单位的工会依法组织本单位从业人员参加安全生产工作的民主管理和民主监督，参与生产安全事故调查，提出保障安全生产的意见和建议，督促本单位纠正违法行为、消除事故隐患，维护从业人员的合法权益。生产经营单位制定或者修改安全生产规章制度、作出有关安全生产的决定，应当听取工会的意见。
> 未组建工会的生产经营单位，应当有从业人员代表参加本单位安全生产工作的民主管理和民主监督，维护从业人员的合法权益。

[第 5 条 · 工会意见与职工代表参与 · 查看 Lean 形式化](南京市安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会意见与职工代表参与。在已组建工会的单位中，制定或修改相关规章制度或作出相关决定时应听取工会意见。未组建工会的单位应有从业人员代表参加民主管理和民主监督。 -/
def workerParticipationCompliant (hasUnion makesRules amendsRules makesDecision
    heardUnion representativeInManagement representativeInSupervision : Bool) : Bool :=
  if hasUnion then
    !(makesRules || amendsRules || makesDecision) || heardUnion
  else
    representativeInManagement && representativeInSupervision

theorem workerParticipation_requiresBothWithoutUnion
    (makesRules amendsRules makesDecision heardUnion inManagement inSupervision : Bool)
    (compliant : workerParticipationCompliant false makesRules amendsRules makesDecision
      heardUnion inManagement inSupervision = true) :
    inManagement = true ∧ inSupervision = true := by
  simpa [workerParticipationCompliant] using compliant

example : workerParticipationCompliant true false true false true false false = true := by decide
example : workerParticipationCompliant true false true false false false false = false := by decide
example : workerParticipationCompliant false false false false false true false = false := by decide
```

</details>

> 第七条　市、区人民政府和江北新区管理机构应当组建安全生产委员会。安全生产委员会在本级人民政府领导下负责本行政区域内安全生产工作的统筹协调、监督检查、巡查考核。安全生产委员会办公室设在应急管理行政主管部门，承担本级安全生产委员会的日常工作。
> 新兴行业、领域的安全生产监督管理职责不明确的，由市安全生产委员会按照业务相近原则，提出职责分工建议，经市人民政府批准后执行。

[第 7 条 · 新兴行业、领域职责不明确时的分工建议 · 查看 Lean 形式化](南京市安全生产条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新兴行业、领域职责不明确时的分工建议。职责不明确时，市安全生产委员会按业务相近原则提出职责分工建议，经市人民政府批准后执行。 -/
def assignmentProposalExecutable (emergingField unclearDuty
    proposedByCityCommittee similarBusiness cityApproved : Bool) : Bool :=
  emergingField && unclearDuty && proposedByCityCommittee && similarBusiness && cityApproved

theorem assignmentProposal_requiresCityApproval (emergingField unclearDuty
    proposedByCityCommittee similarBusiness : Bool) :
    assignmentProposalExecutable emergingField unclearDuty
      proposedByCityCommittee similarBusiness false = false := by
  simp [assignmentProposalExecutable]

example : assignmentProposalExecutable true true true true true = true := by decide
example : assignmentProposalExecutable true true true true false = false := by decide
example : assignmentProposalExecutable true false true true true = false := by decide
```

</details>

### [南京市家政服务条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb)

索引公布日 2026-04-10，施行日 2026-07-01。

> 第十四条　家政服务人员的人格尊严受法律保护。
> 家政服务人员有休息和取得报酬的权利。家政服务人员的休息时间、休息补偿方式、报酬数额可以依法协商确定，并在家政服务合同、劳动合同或者服务协议中明确。
> 家政服务人员有权拒绝提供违反法律、法规，违背公序良俗或者可能危及人身安全、财产安全的家政服务。

[第 14 条 · 拒绝提供家政服务的权利 · 查看 Lean 形式化](南京市家政服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒绝提供家政服务的权利。违反法律法规、违背公序良俗或者可能危及人身或财产安全，任一情形都足以赋予家政服务人员拒绝权 -/
def mayRefuseDomesticService
    (unlawful contraryToPublicOrder personalRisk propertyRisk : Bool) : Prop :=
  unlawful = true ∨ contraryToPublicOrder = true ∨
    personalRisk = true ∨ propertyRisk = true

theorem property_risk_permits_refusal (unlawful morals personalRisk : Bool) :
    mayRefuseDomesticService unlawful morals personalRisk true :=
  Or.inr (Or.inr (Or.inr rfl))

example : mayRefuseDomesticService false true false false := by
  unfold mayRefuseDomesticService
  decide

example : ¬ mayRefuseDomesticService false false false false := by
  unfold mayRefuseDomesticService
  decide
```

</details>

> 第三十五条　家政服务机构在社区设置服务网点，其租赁场地不受用房性质限制，水电等费用按照居民价格计费。依托政府投资建设的社区综合服务设施或者场地设立家政服务网点，符合条件的，相关主体有权决定减免租赁费用。
> 在新建小区和老旧小区改造过程中，可以采取公建民营、委托运营等形式，通过给予运营补贴、减免房租等方式降低家政服务机构进入社区的成本。

[第 35 条 · 政府投资设施中服务网点的租赁减免 · 查看 Lean 形式化](南京市家政服务条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资设施中服务网点的租赁减免。网点依托政府投资建设的社区综合服务设施或者场地设立且符合条件时，相关主体有权决定减免租赁费用 -/
def mayDecideRentRelief
    (domesticServiceOutlet governmentFundedCommunitySite meetsConditions : Bool) : Prop :=
  domesticServiceOutlet = true ∧ governmentFundedCommunitySite = true ∧
    meetsConditions = true

theorem rent_relief_requires_government_site (outlet eligible : Bool) :
    ¬ mayDecideRentRelief outlet false eligible := by
  intro h
  cases h.2.1

example : mayDecideRentRelief true true true := by
  unfold mayDecideRentRelief
  decide

example : ¬ mayDecideRentRelief true true false := by
  unfold mayDecideRentRelief
  decide
```

</details>

> 第三十八条　本条例自2026年7月1日起施行。

[第 38 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [南京市律师社会责任与执业保障条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365)

索引公布日 2024-10-11，施行日 2024-12-01。

> 第二十八条　司法行政部门、律师协会应当出台政策措施推动中小型律师事务所的发展。
> 本市出台关于中小微企业的扶持政策，可以规定符合条件的中小型律师事务所参照适用。

[第 28 条 · 第二款 · 查看 Lean 形式化](南京市律师社会责任与执业保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。本市中小微企业扶持政策可规定符合条件的中小型律师事务所参照适用。模型将政策是否明定参照适用与事务所是否符合条件分别作为输入。 -/
def canApplySupportPolicyByReference (policyProvides firmEligible : Bool) : Bool :=
  policyProvides && firmEligible

theorem eligibilityRequiredForSupportPolicy (policyProvides : Bool) :
    canApplySupportPolicyByReference policyProvides false = false := by
  simp [canApplySupportPolicyByReference]

example : canApplySupportPolicyByReference true true = true := by decide
example : canApplySupportPolicyByReference false true = false := by decide
```

</details>

> 第四十三条　律师在执业过程中受到侮辱、诽谤，或者人身、财产安全受到不法侵害的，司法行政部门、律师协会应当协调有关部门和单位依法维护、保障律师的合法权益。

[第 43 条 · 全条 · 查看 Lean 形式化](南京市律师社会责任与执业保障条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。律师在执业过程中受到侮辱、诽谤或人身、财产安全受到不法侵害，触发司法行政部门、律师协会依法协调维护和保障其合法权益的义务。 -/
def coordinationRequired
    (duringPractice insult defamation unlawfulPersonalHarm unlawfulPropertyHarm : Bool) :
    Bool :=
  duringPractice && (insult || defamation || unlawfulPersonalHarm || unlawfulPropertyHarm)

theorem unlawfulPropertyHarmTriggersCoordination
    (insult defamation unlawfulPersonalHarm : Bool) :
    coordinationRequired true insult defamation unlawfulPersonalHarm true = true := by
  simp [coordinationRequired]

example : coordinationRequired true false true false false = true := by decide
example : coordinationRequired true false false false false = false := by decide
example : coordinationRequired false true true true true = false := by decide
```

</details>

### [南京市志愿服务条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15)

索引公布日 2005-06-06。

> 第七条　本条例所称的志愿者是指为社会和他人提供志愿服务的个人。
> 未成年人经监护人同意，在成年人的指导下可以参加与其年龄、身心状况相适宜的志愿服务活动。

[第 7 条 · 第二款未成年人参加志愿服务 · 查看 Lean 形式化](南京市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款未成年人参加志愿服务。未成年人须经监护人同意，在成年人指导下参加与其年龄、身心状况均相适宜的活动。 -/
def minorCanParticipate (guardianConsent adultGuidance ageAppropriate conditionAppropriate : Bool) : Bool :=
  guardianConsent && adultGuidance && ageAppropriate && conditionAppropriate

theorem adult_guidance_is_required (consent ageAppropriate conditionAppropriate : Bool) :
    minorCanParticipate consent false ageAppropriate conditionAppropriate = false := by
  cases consent <;> rfl

example : minorCanParticipate true true true true = true := by decide
example : minorCanParticipate true true true false = false := by decide
```

</details>

> 第二十九条　志愿服务对象在接受志愿服务过程中，因故意或者重大过失对志愿者、志愿者组织造成损害的，应当依法承担责任。

[第 29 条 · 志愿服务对象对志愿者或志愿者组织的损害责任 · 查看 Lean 形式化](南京市志愿服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务对象对志愿者或志愿者组织的损害责任。在接受志愿服务过程中，服务对象因故意或重大过失对志愿者或志愿者组织造成损害的，应依法承担责任。 -/
def serviceRecipientLiable (duringService intentionalHarm grossNegligenceCausedHarm harmedVolunteer harmedOrganization : Bool) : Bool :=
  duringService && (intentionalHarm || grossNegligenceCausedHarm) && (harmedVolunteer || harmedOrganization)

theorem gross_negligence_harming_organization_triggers_liability (intentionalHarm : Bool) :
    serviceRecipientLiable true intentionalHarm true false true = true := by
  cases intentionalHarm <;> rfl

example : serviceRecipientLiable true true false true false = true := by decide
example : serviceRecipientLiable true false false true false = false := by decide
```

</details>

### [南京市房屋使用安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f)

索引公布日 2017-07-31，施行日 2018-01-01。

> 第九条　本市建立房屋使用安全投诉举报奖励制度。
> 房屋安全行政主管部门应当公布投诉、举报受理方式，对实名投诉、举报实行限时回复。依法查处违法违规行为，并对实名投诉、举报人个人信息予以保密。对于投诉、举报属实的，按照规定给予奖励。具体办法由市人民政府另行制定，并向社会公布。

[第 9 条 · 投诉举报回复、保密与奖励 · 查看 Lean 形式化](南京市房屋使用安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报回复、保密与奖励。实名引发限时回复和个人信息保密；属实则按规定给予奖励。 -/
structure Article9Handling where
  timedReply : Bool
  confidentialPersonalInfo : Bool
  rewardUnderRules : Bool
  deriving DecidableEq

def article9Handling (named substantiated : Bool) : Article9Handling :=
  ⟨named, named, substantiated⟩

theorem article9_namedUnsubstantiatedReport :
    article9Handling true false = ⟨true, true, false⟩ := rfl

example : article9Handling true true = ⟨true, true, true⟩ := by decide
example : article9Handling false false = ⟨false, false, false⟩ := by decide
```

</details>

> 第四十条　建设单位在办理房屋所有权首次登记手续时，应当向不动产登记行政主管部门出具房屋白蚁预防的证明文件。建设单位未提供证明文件的，不动产登记行政主管部门应当书面告知房屋安全行政主管部门，但不得将证明材料作为不动产登记的申请要件。

[第 40 条 · 房屋所有权首次登记的白蚁预防证明 · 查看 Lean 形式化](南京市房屋使用安全管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋所有权首次登记的白蚁预防证明。办理首次登记时建设单位应出具证明。未提供则登记主管部门应书面告知房屋安全行政主管部门，证明材料不得成为申请要件。 -/
structure Article40ProofHandling where
  developerMustProduce : Bool
  registryMustNotifyInWriting : Bool
  proofIsApplicationRequirement : Bool
  deriving DecidableEq

def article40ProofHandling (firstRegistration proofProvided : Bool) : Article40ProofHandling :=
  ⟨firstRegistration, firstRegistration && !proofProvided, false⟩

theorem article40_missingProofRequiresNotice :
    article40ProofHandling true false = ⟨true, true, false⟩ := rfl

example : article40ProofHandling true true = ⟨true, false, false⟩ := by decide
example : article40ProofHandling false false = ⟨false, false, false⟩ := by decide
```

</details>

### [南京市技术市场促进条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c)

索引公布日 2008-07-29。

> 第十二条　鼓励设立各类技术交易服务机构，鼓励自然人、法人和其他组织从事技术交易咨询、技术评估、技术经纪、技术信息等服务活动。
> 设立技术交易服务机构应当有与服务的领域和业务范围相适应的专业人员。

[第 12 条 · 技术交易服务机构的设立 · 查看 Lean 形式化](南京市技术市场促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术交易服务机构的设立。应有专业人员，且其配置应与服务领域和业务范围相适应。 -/
def serviceInstitutionStaffingMet
    (hasProfessionals fitsServiceField fitsBusinessScope : Bool) : Bool :=
  hasProfessionals && fitsServiceField && fitsBusinessScope

theorem fieldFitAloneDoesNotMeetStaffingRequirement :
    serviceInstitutionStaffingMet true true false = false := by
  decide

example : serviceInstitutionStaffingMet true true true = true := by decide
example : serviceInstitutionStaffingMet true false true = false := by decide
```

</details>

> 第二十条　技术合同成立后，技术开发合同的研究开发人、技术转让合同的让与人、技术咨询或者技术服务合同的受托人，以及技术培训合同的培训人、技术中介合同的中介人，可以向市技术市场管理机构或者其委托的技术合同登记机构提出认定登记申请。

[第 20 条 · 向市技术市场管理机构或其委托的技术合同登记机构提出认定登记申请 · 查看 Lean 形式化](南京市技术市场促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向市技术市场管理机构或其委托的技术合同登记机构提出认定登记申请。技术合同成立后，申请人须为与合同类别对应的法定角色，向两类机构之一申请。 -/
inductive ContractKind where
  | development | transfer | consultation | service | training | intermediation

inductive ApplicantRole where
  | researcher | transferor | entrustedParty | trainer | intermediary | other

inductive RegistrationOffice where
  | municipalAuthority | entrustedRegistrar | other

def eligibleContractApplicant : ContractKind → ApplicantRole → Bool
  | .development, .researcher => true
  | .transfer, .transferor => true
  | .consultation, .entrustedParty => true
  | .service, .entrustedParty => true
  | .training, .trainer => true
  | .intermediation, .intermediary => true
  | _, _ => false

def registrationOfficeCovered : RegistrationOffice → Bool
  | .municipalAuthority | .entrustedRegistrar => true
  | .other => false

def mayApplyForContractRegistration (established : Bool) (kind : ContractKind)
    (role : ApplicantRole) (office : RegistrationOffice) : Bool :=
  established && eligibleContractApplicant kind role && registrationOfficeCovered office

theorem establishedTransferContractAllowsTransferorAtEitherOffice :
    mayApplyForContractRegistration true .transfer .transferor .municipalAuthority = true ∧
    mayApplyForContractRegistration true .transfer .transferor .entrustedRegistrar = true ∧
    mayApplyForContractRegistration true .transfer .other .municipalAuthority = false := by
  decide

example : mayApplyForContractRegistration true .service .entrustedParty .entrustedRegistrar = true := by
  decide
example : mayApplyForContractRegistration false .service .entrustedParty .entrustedRegistrar = false := by
  decide
example : mayApplyForContractRegistration true .service .entrustedParty .other = false := by
  decide
```

</details>

### [南京市授予荣誉市民称号条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24)

索引公布日 2019-05-31，施行日 2019-06-05。

> 第三条　授予荣誉市民称号，应当注重实效、尊重当事人意愿。

[第 3 条 · 荣誉市民称号的授予原则 · 查看 Lean 形式化](南京市授予荣誉市民称号条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 荣誉市民称号的授予原则。授予荣誉市民称号应同时注重实效、尊重当事人意愿。 -/
def awardPrinciplesMet (focusesOnPracticalResults respectsWishes : Bool) : Bool :=
  focusesOnPracticalResults && respectsWishes

theorem practicalResultsAloneInsufficient :
    awardPrinciplesMet true false = false := by decide

example : awardPrinciplesMet true true = true := by decide
example : awardPrinciplesMet false true = false := by decide
```

</details>

> 第九条　对决定授予荣誉市民称号的，市人民政府应当举行授予荣誉市民仪式，邀请荣誉市民本人参加，颁发荣誉市民证书和证章。荣誉市民证书由市人民政府市长签署。

[第 9 条 · 作出授予决定后的仪式与证书 · 查看 Lean 形式化](南京市授予荣誉市民称号条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 作出授予决定后的仪式与证书。作出授予决定后，市政府应举行仪式、邀请本人参加并颁发证书和证章，证书由市长签署。 -/
def awardFormalitiesMet
    (awardDecided ceremonyHeld recipientInvited certificateIssued badgeIssued mayorSigned : Bool) :
    Bool :=
  !awardDecided ||
    (ceremonyHeld && recipientInvited && certificateIssued && badgeIssued && mayorSigned)

theorem mayorSignatureRequiredAfterDecision :
    awardFormalitiesMet true true true true true false = false := by decide

example : awardFormalitiesMet true true true true true true = true := by decide
example : awardFormalitiesMet true true false true true true = false := by decide
example : awardFormalitiesMet false false false false false false = true := by decide
```

</details>

### [南京市排水条例](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e)

索引公布日 2017-12-14，施行日 2018-03-01。

> 第十九条　新建、改建、扩建道路、广场、绿地以及规划用地面积二万平方米以上的新建项目工程应当根据工程性质、建设内容和客观条件，因地制宜设置雨水收集利用设施，增强绿地、砂石地面、可渗透路面对雨水的吸纳、缓释能力，削减雨水径流，提高城市内涝防治能力。

[第 19 条 · 建设工程雨水收集利用设施 · 查看 Lean 形式化](南京市排水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程雨水收集利用设施。新建、改建、扩建道路、广场、绿地，以及规划用地面积至少二万平方米的新建工程，应当因地制宜设置雨水收集利用设施。 -/
inductive Article19Work where
  | newBuild
  | renovation
  | expansion
  deriving DecidableEq

def article19RequiresCollection (roadSquareOrGreenSpace : Bool) (work : Article19Work)
    (plannedAreaSqM : Nat) : Bool :=
  roadSquareOrGreenSpace || (decide (work = .newBuild) && decide (20000 ≤ plannedAreaSqM))

theorem article19_renovating_listed_sites (plannedAreaSqM : Nat) :
    article19RequiresCollection true .renovation plannedAreaSqM = true := by
  rfl

example : article19RequiresCollection false .newBuild 20000 = true := by decide
example : article19RequiresCollection false .newBuild 19999 = false := by decide
example : article19RequiresCollection false .expansion 20000 = false := by decide
```

</details>

> 第二十五条　餐饮、汽车清洗、建设工程施工等产生油脂或者泥砂的排水户，应当配建油水分离装置、沉淀池等预处理设施，并保持设施正常运行。

[第 25 条 · 产生油脂或泥砂的排水户 · 查看 Lean 形式化](南京市排水条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产生油脂或泥砂的排水户。产生油脂或者泥砂的排水户应当配建预处理设施并保持设施正常运行。 -/
def article25RequiresPretreatment (isDischarger producesGrease producesSediment : Bool) : Bool :=
  isDischarger && (producesGrease || producesSediment)

def article25FulfillsRequirement (isDischarger producesGrease producesSediment
    facilitiesInstalled facilitiesOperating : Bool) : Bool :=
  !(article25RequiresPretreatment isDischarger producesGrease producesSediment) ||
    (facilitiesInstalled && facilitiesOperating)

theorem article25_sediment_alone_triggers (installed operating : Bool) :
    article25FulfillsRequirement true false true installed operating = (installed && operating) := by
  rfl

example : article25FulfillsRequirement true false true true true = true := by decide
example : article25FulfillsRequirement true true false true false = false := by decide
example : article25RequiresPretreatment true false false = false := by decide
```

</details>

### [南京市政府投资建设项目审计监督条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe)

索引公布日 2014-12-12。

> 第九条　投资来源为市本级政府资金或者市本级政府资金占主导地位的政府投资建设项目，由市审计机关管辖；投资来源为区级政府资金或者区级政府资金占主导地位的政府投资建设项目，由区审计机关管辖。
> 审计管辖范围不明确或者存在争议的，由市审计机关确定。
> 市审计机关可以将其审计管辖范围内的审计事项，授权区审计机关进行审计，也可以对区审计机关审计管辖范围内的重大审计事项进行直接审计。

[第 9 条 · 全条 · 查看 Lean 形式化](南京市政府投资建设项目审计监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。按市级或区级政府资金的来源和主导地位确定管辖，另核验市级授权和重大事项直接审计。 -/
inductive AuditJurisdiction where
  | city | district | cityDetermines
  deriving DecidableEq

def auditJurisdiction (cityFundedOrDominant districtFundedOrDominant disputed : Bool) :
    AuditJurisdiction :=
  if disputed || cityFundedOrDominant == districtFundedOrDominant then .cityDetermines
  else if cityFundedOrDominant then .city else .district

def mayDelegateToDistrict (jurisdiction : AuditJurisdiction) : Bool :=
  decide (jurisdiction = .city)

def mayDirectlyAuditDistrictMatter (jurisdiction : AuditJurisdiction) (major : Bool) : Bool :=
  decide (jurisdiction = .district) && major

theorem dispute_resolution_and_audit_powers (citySource districtSource major : Bool) :
    auditJurisdiction citySource districtSource true = .cityDetermines ∧
    mayDelegateToDistrict .city = true ∧
    mayDirectlyAuditDistrictMatter .district major = major := by
  simp [auditJurisdiction, mayDelegateToDistrict, mayDirectlyAuditDistrictMatter]

example : auditJurisdiction false true false = .district := by decide
example : mayDirectlyAuditDistrictMatter .district false = false := by decide
```

</details>

> 第二十七条　本市国有及国有资本占控股地位或者主导地位的企业投资的建设项目，使用本条例第二条第二款所列资金占项目总投资比例在百分之五十以下且未拥有实际控制权的建设项目，以及由政府回购或者收回所有权等项目的审计监督，参照本条例执行。

[第 27 条 · 全条 · 查看 Lean 形式化](南京市政府投资建设项目审计监督条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。参照适用的项目包括本市国有企业或国有资本控股、主导企业投资的建设项目，使用所列资金比例在百分之五十以下且无实际控制权的建设项目，以及政府回购或收回所有权等项目。 -/
def appliesByReference (localStateEnterpriseProject : Bool)
    (listedFunds totalInvestment : Nat) (actualControl governmentRecoveryCase : Bool) : Bool :=
  localStateEnterpriseProject ||
    (decide (0 < listedFunds) && decide (listedFunds * 2 ≤ totalInvestment) &&
      !actualControl) ||
    governmentRecoveryCase

theorem qualifying_funds_require_no_actual_control (listedFunds totalInvestment : Nat)
    (actualControl : Bool) :
    appliesByReference false listedFunds totalInvestment actualControl false = true ↔
      (0 < listedFunds ∧ listedFunds * 2 ≤ totalInvestment) ∧ actualControl = false := by
  cases actualControl <;> simp [appliesByReference]

example : appliesByReference false 50 100 false false = true := by decide
example : appliesByReference false 25 100 true false = false := by decide
example : appliesByReference false 51 100 false false = false := by decide
```

</details>

### [南京市教育督导条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22)

索引公布日 2019-06-11，施行日 2019-07-01。

> 第十九条　实施教育督导可以采取全面、系统的综合督导，单项或者局部的专项督导，以及对教育督导责任区内学校实施的经常性督导等形式。
> 教育督导机构实施综合督导或者专项督导，可以根据工作需要联合有关行政主管部门共同开展，也可以邀请相关专业人员参加。

[第 19 条 · 第二款联合有关行政主管部门开展教育督导 · 查看 Lean 形式化](南京市教育督导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款联合有关行政主管部门开展教育督导。教育督导机构实施综合或专项督导时，可以根据工作需要联合有关行政主管部门开展。 -/
inductive SupervisionForm where
  | comprehensive
  | special
  | routine

def jointSupervisionUnderArticle19 (form : SupervisionForm) (workNeed : Bool) : Bool :=
  match form with
  | .comprehensive | .special => workNeed
  | .routine => false

theorem comprehensiveAndSpecialSupervisionMayBeJoint :
    jointSupervisionUnderArticle19 .comprehensive true = true ∧
      jointSupervisionUnderArticle19 .special true = true := by decide

example : jointSupervisionUnderArticle19 .special true = true := by decide
example : jointSupervisionUnderArticle19 .comprehensive false = false := by decide
example : jointSupervisionUnderArticle19 .routine true = false := by decide
```

</details>

> 第二十四条　督学进行教育督导时应当出示督学证。
> 实施教育督导，应当听取学生及其家长、教师、社会公众、相关单位、社会组织等方面代表的意见。

[第 24 条 · 实施教育督导时的出示证件和听取意见要求 · 查看 Lean 形式化](南京市教育督导条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施教育督导时的出示证件和听取意见要求。督学进行督导时应出示督学证。实施督导还应听取学生及其家长、教师、社会公众、相关单位和社会组织等方面代表的意见。 -/
def satisfiesListedSupervisionSteps
    (credential students parents teachers publicRepresentatives units organizations : Bool) : Bool :=
  credential && students && parents && teachers && publicRepresentatives && units && organizations

theorem consultationDoesNotReplaceCredentials (credential : Bool) :
    satisfiesListedSupervisionSteps credential true true true true true true = credential := by
  cases credential <;> decide

example : satisfiesListedSupervisionSteps true true true true true true true = true := by decide
example : satisfiesListedSupervisionSteps false true true true true true true = false := by decide
example : satisfiesListedSupervisionSteps true true true true true true false = false := by decide
```

</details>

### [南京市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c)

索引公布日 2020-08-07，施行日 2020-08-20。

> 第二十五条　本市建立不文明行为重点治理清单制度，对常见的、突出的不文明行为实施重点治理。
> 市精神文明建设指导委员会工作机构应当制定并适时调整不文明行为重点治理清单，公开征求社会意见，经市人民政府批准后向社会公布。

[第 25 条 · 第二十五条第二款 · 查看 Lean 形式化](南京市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十五条第二款。建立或调整重点治理清单时，工作机构须公开征求社会意见，经市人民政府批准后向社会公布 -/
def listPublicationCompliant
    (publicConsultation cityApprovalBeforePublication publiclyPublished : Prop) : Prop :=
  publicConsultation ∧ cityApprovalBeforePublication ∧ publiclyPublished

theorem consultationAndPriorApprovalRequired
    (publicConsultation cityApprovalBeforePublication publiclyPublished : Prop)
    (missing : ¬ publicConsultation ∨ ¬ cityApprovalBeforePublication) :
    ¬ listPublicationCompliant publicConsultation cityApprovalBeforePublication publiclyPublished :=
  fun compliant => missing.elim (fun noConsultation => noConsultation compliant.1)
    (fun noApproval => noApproval compliant.2.1)

example : listPublicationCompliant True True True := by
  unfold listPublicationCompliant
  decide

example : ¬ listPublicationCompliant True False True := by
  unfold listPublicationCompliant
  decide
```

</details>

> 第四十八条　违反本条例规定应当受到罚款处罚，违法行为人自愿参加与文明行为促进工作有关的社会服务的，有关行政主管部门可以按照规定安排其参加相应的社会服务；违法行为人参加并完成相应社会服务的，有关行政主管部门应当从轻、减轻或者免予处罚。

[第 48 条 · 第四十八条 · 查看 Lean 形式化](南京市文明行为促进条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十八条。应予罚款的行为人自愿参加有关社会服务时，主管部门可按规定安排；参加并完成相应服务后应从轻、减轻或者免予处罚 -/
def serviceArrangementPermitted (fineDue volunteers relatedService : Prop) : Prop :=
  fineDue ∧ volunteers ∧ relatedService

def penaltyReliefRequired (fineDue volunteers relatedService participated completed : Prop) : Prop :=
  serviceArrangementPermitted fineDue volunteers relatedService ∧ participated ∧ completed

theorem participationWithoutCompletionInsufficient
    (fineDue volunteers relatedService participated completed : Prop)
    (incomplete : ¬ completed) :
    ¬ penaltyReliefRequired fineDue volunteers relatedService participated completed :=
  fun required => incomplete required.2.2

example : penaltyReliefRequired True True True True True := by
  unfold penaltyReliefRequired serviceArrangementPermitted
  decide

example : serviceArrangementPermitted True True True ∧
    ¬ penaltyReliefRequired True True True True False := by
  unfold penaltyReliefRequired serviceArrangementPermitted
  decide
```

</details>

### [南京市旅游市场管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6)

索引公布日 2004-07-06。

> 第二十一条　旅游景区、景点应当设置符合国家标准且规范合理的公共信息图形标志。
> 禁止在景区、景点内圈地占点，妨碍旅游者观景、摄影。

[第 21 条 · 旅游景区、景点的公共信息图形标志 · 查看 Lean 形式化](南京市旅游市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游景区、景点的公共信息图形标志。公共信息图形标志须符合国家标准，并且规范合理。 -/
def publicSignsComply (meetsNationalStandards isProper isReasonable : Bool) : Bool :=
  meetsNationalStandards && isProper && isReasonable

theorem standardFailurePreventsSignCompliance (isProper isReasonable : Bool) :
    publicSignsComply false isProper isReasonable = false := by
  cases isProper <;> cases isReasonable <;> decide

example : publicSignsComply true true true = true := by decide
example : publicSignsComply true true false = false := by decide
```

</details>

> 第二十七条　旅游者合法权益受到侵害时，可以选择下列方式解决：
> （一）与旅游经营者协商解决；
> （二）向旅游管理等有关部门或者消费者协会投诉；
> （三）依据仲裁协议申请仲裁机构仲裁；
> （四）依法向人民法院提起诉讼。

[第 27 条 · 旅游者合法权益受到侵害后的解决方式 · 查看 Lean 形式化](南京市旅游市场管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游者合法权益受到侵害后的解决方式。本条列出协商、投诉、依据仲裁协议申请仲裁和依法起诉。模型将仲裁协议及起诉是否合法作为独立输入。 -/
inductive ResolutionRoute where
  | negotiation | complaint | arbitration | lawsuit

def resolutionAvailable (rightsViolated hasArbitrationAgreement lawfulSuit : Bool)
    (route : ResolutionRoute) : Bool :=
  rightsViolated && (match route with
    | .negotiation | .complaint => true
    | .arbitration => hasArbitrationAgreement
    | .lawsuit => lawfulSuit)

theorem arbitrationRequiresAgreement (rightsViolated lawfulSuit : Bool) :
    resolutionAvailable rightsViolated false lawfulSuit .arbitration = false := by
  cases rightsViolated <;> rfl

example : resolutionAvailable true true false .arbitration = true := by decide
example : resolutionAvailable true false true .arbitration = false := by decide
example : resolutionAvailable true false true .lawsuit = true := by decide
```

</details>

### [南京市科学技术协会条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995)

索引公布日 1998-07-01。

> 第九条　科协的经费主要用于本条例和科协章　程所规定的各项事业及业务活动的开展，其经费支出应当严格执行国家有关规定，并接受有关部门的审计、检查和监督。

[第 9 条 · 科协经费支出的合规及受监督要求 · 查看 Lean 形式化](南京市科学技术协会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科协经费支出的合规及受监督要求。科协经费支出须执行国家有关规定，且接受有关部门审计、检查和监督。 -/
def spendingMeetsRequirements
    (followsNationalRules acceptsAudit acceptsInspection acceptsSupervision : Bool) : Bool :=
  followsNationalRules && acceptsAudit && acceptsInspection && acceptsSupervision

theorem supervisionRequiredForSpending :
    spendingMeetsRequirements true true true false = false := by decide

example : spendingMeetsRequirements true true true true = true := by decide
example : spendingMeetsRequirements false true true true = false := by decide
example : spendingMeetsRequirements true false true true = false := by decide
```

</details>

> 第十四条　在科协工作或在科学技术活动中做出突出贡献的团体和个人，应当给予表彰和奖励。

[第 14 条 · 团体和个人的表彰奖励条件 · 查看 Lean 形式化](南京市科学技术协会条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 团体和个人的表彰奖励条件。团体或个人在科协工作或科学技术活动中做出突出贡献的，应得到表彰和奖励。 -/
def commendationAndRewardRequired
    (outstandingInAssociationWork outstandingInScienceAndTechnology : Bool) : Bool :=
  outstandingInAssociationWork || outstandingInScienceAndTechnology

theorem eitherContributionQualifies :
    commendationAndRewardRequired true false = true ∧
    commendationAndRewardRequired false true = true := by decide

example : commendationAndRewardRequired true true = true := by decide
example : commendationAndRewardRequired false false = false := by decide
```

</details>

### [南京市轨道交通条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202504/t20250407_1191870.shtml)

2025年2月26日市人大常委会修订，3月27日省人大常委会批准，7月1日起施行。

> 第四十一条　列车因故延误或者需要调整首末班车时间，应当通过车站、列车广播系统或者媒体等有效手段及时告知乘客和公众。
> 轨道交通运行过程中发生故障影响运行的，轨道交通经营单位应当组织力量及时排除故障，恢复运行。暂时无法恢复运行的，轨道交通经营单位应当组织乘客疏散和换乘，并及时向市交通运输行政主管部门报告。轨道交通因故障不能正常运行十五分钟以上的，乘客可以要求轨道交通经营单位出具延误证明。

[第 41 条 · 第二款末句 · 查看 Lean 形式化](南京市轨道交通条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第四十一条第二款末句所列的要求出具延误证明条件。 -/
def certificate (faultStop : Prop) (seconds : Nat) : Prop :=
  faultStop ∧ 15 * 60 ≤ seconds

theorem certificateBoundary (seconds : Nat) :
    (¬ certificate True seconds ∧ certificate True (seconds + 1)) ↔ seconds = 899 := by
  simp only [certificate, true_and]
  omega

example : certificate True 900 := ⟨trivial, by decide⟩
```

</details>

> 第四十三条　轨道交通经营单位应当合理设置自动售票设施、具备人工售票功能的客服中心。
> 乘客应当持有效车票或者有效证件乘车，不得无票、持无效车票或者无效证件、冒用他人乘车证件或者持伪造证件乘车，并接受轨道交通经营单位的票务稽查。持单程票的乘客在出站时应当将车票交还。乘客越站乘车的，应当补交超过部分的票款。
> 轨道交通因故障不能正常运行的，轨道交通经营单位应当按照原票价退还票款。

[第 43 条 · 第三款 · 查看 Lean 形式化](南京市轨道交通条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第四十三条第三款所列的按原票价退款义务。 -/
def refund (faultStop : Prop) : Prop := faultStop

theorem refundWithoutCertificate (faultStop : Prop) (seconds : Nat) :
    (refund faultStop ∧ ¬ certificate faultStop seconds) ↔ faultStop ∧ seconds < 900 := by
  by_cases h : faultStop <;> simp [refund, certificate, h]

example : refund True ∧ ¬ certificate True 899 := by simp [refund, certificate]
```

</details>

> 第六十三条　违反本条例第四十三条第二款规定，乘客无票、持无效车票或者无效证件乘车的，轨道交通经营单位可以按照乘客实际乘车站点补收票款，乘客无法证实起始站点的，可以按照线网最高票价补收票款；乘客冒用他人乘车证件乘坐列车的，轨道交通经营单位可以加收线网最高票价二倍以上十倍以下票款；乘客持伪造证件乘坐列车的，轨道交通经营单位应当向公安机关报告，并可以加收线网最高票价五倍以上十倍以下票款。
> 乘客有冒用他人证件、使用伪造证件乘车和其他逃票行为三次以上的，逃票信息可以依法计入个人信用记录。

[第 63 条 · 第一款后段 · 查看 Lean 形式化](南京市轨道交通条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六十三条第一款。只比较自愿选择行使加收权时的加收幅度，金额单位为分。
不含一般补收票款与伪造证件分支中另有的报告义务。 -/
def borrowed (fare extra : Nat) : Prop := 2 * fare ≤ extra ∧ extra ≤ 10 * fare
def forged (fare extra : Nat) : Prop := 5 * fare ≤ extra ∧ extra ≤ 10 * fare

theorem commonSurcharge (fare extra : Nat) :
    (borrowed fare extra ∧ forged fare extra) ↔ 5 * fare ≤ extra ∧ extra ≤ 10 * fare := by
  unfold borrowed forged
  omega

example : borrowed 800 1600 ∧ ¬ forged 800 1600 := by simp [borrowed, forged]
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [南京历史文化名城保护条例](原文/南京历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f) | 56 | [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 6 条 · 职责分工事项](条文补录801.lean#L11) · [第 8 条 · 并列四项任务](条文补录1101.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L211) · [第 14 条 · 条件许可行为](条文补录901.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L215) · [第 16 条 · 普遍禁止](条文补录701.lean#L14) · [第 17 条 · 普遍禁止](条文补录701.lean#L27) · [第 18 条 · 法律法规转致](条文补录1001.lean#L13) · [第 20 条 · 分句条件义务](条文补录601.lean#L14) · [第 21 条 · 条件义务](条文补录401.lean#L15) · [第 22 条 · 并列行为核对](条文补录2301.lean#L12) · [23](南京历史文化名城保护条例.lean#L11) · [第 24 条 · 分句条件禁止](条文补录601.lean#L27) · [第 25 条 · 分句条件义务](条文补录601.lean#L40) · [第 27 条 · 条件义务](条文补录401.lean#L28) · [第 30 条 · 主体权利行使](条文补录901.lean#L25) · [第 31 条 · 义务](行为规范001.lean#L219) · [第 32 条 · 条件许可行为](条文补录901.lean#L38) · [第 34 条 · 制定编制主体](条文补录2201.lean#L12) · [第 35 条 · 加强工作](条文补录1701.lean#L12) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 42 条 · 条件许可行为](条文补录901.lean#L51) · [45](南京历史文化名城保护条例.lean#L26) · [第 47 条 · 加强工作](条文补录1701.lean#L25) · [第 50 条 · 法律法规转致](条文补录1001.lean#L26) · [第 51 条 · 罚款区间](数值规则.lean#L11) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L39) |
| [南京市关于禁止燃放烟花爆竹的规定](原文/南京市关于禁止燃放烟花爆竹的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904) | 15 | [4](南京市关于禁止燃放烟花爆竹的规定.lean#L11) · [5](南京市关于禁止燃放烟花爆竹的规定.lean#L27) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 9 条 · 阶段义务](条文补录501.lean#L145) · [第 11 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 13 条 · 及时办理](条文补录1201.lean#L260) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L182) |
| [南京市安全生产条例](原文/南京市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4) | 64 | [第 4 条 · 行动合法性核对](条文补录2501.lean#L260) · [5](南京市安全生产条例.lean#L11) · [第 6 条 · 加强工作](条文补录1701.lean#L259) · [7](南京市安全生产条例.lean#L35) · [第 9 条 · 加强工作](条文补录1701.lean#L272) · [第 12 条 · 分项义务](条文补录301.lean#L1111) · [第 16 条 · 义务](行为规范001.lean#L1089) · [第 17 条 · 义务](行为规范001.lean#L1093) · [第 18 条 · 义务](行为规范001.lean#L1097) · [第 20 条 · 义务](行为规范001.lean#L1101) · [第 22 条 · 并列三项任务](条文补录1101.lean#L338) · [第 24 条 · 鼓励事项](条文补录1501.lean#L306) · [第 25 条 · 加强工作](条文补录1701.lean#L285) · [第 29 条 · 义务](行为规范001.lean#L1105) · [第 36 条 · 条件下的义务与禁止](条文补录601.lean#L885) · [第 37 条 · 行动合法性核对](条文补录2501.lean#L273) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 40 条 · 分项义务](条文补录301.lean#L1131) · [第 41 条 · 村居委员会职责](条文补录701.lean#L170) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 43 条 · 义务](行为规范001.lean#L1109) · [第 44 条 · 义务](行为规范001.lean#L1113) · [第 45 条 · 义务](行为规范001.lean#L1117) · [第 50 条 · 并列三项任务](条文补录1101.lean#L351) · [第 51 条 · 纳入或列入事项](条文补录1601.lean#L493) · [第 52 条 · 阶段义务](条文补录501.lean#L418) · [第 53 条 · 条件禁止](条文补录401.lean#L1081) · [第 54 条 · 工作日数余量](条文补录001.lean#L2260) · [第 55 条 · 法律法规转致](条文补录1001.lean#L494) · [第 56 条 · 罚款区间](数值规则.lean#L429) · [第 57 条 · 罚款区间](条文补录001.lean#L2281) · [第 58 条 · 罚款区间](条文补录001.lean#L2294) · [第 59 条 · 罚款区间](条文补录001.lean#L2307) · [第 60 条 · 罚款区间](条文补录001.lean#L2320) · [第 62 条 · 任一情形](条文补录001.lean#L2333) · [第 64 条 · 施行日](条文补录001.lean#L2351) |
| [南京市家政服务条例](原文/南京市家政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db84b59d364cb) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L1152) · [第 3 条 · 并列原则核对](条文补录1401.lean#L299) · [第 4 条 · 加强工作](条文补录1701.lean#L298) · [第 6 条 · 并列三项任务](条文补录1101.lean#L364) · [第 9 条 · 义务](行为规范001.lean#L1124) · [第 10 条 · 分项义务](条文补录301.lean#L1171) · [第 11 条 · 禁止行为](条文补录001.lean#L2364) · [第 12 条 · 义务](行为规范001.lean#L1128) · [第 13 条 · 义务与禁止](条文补录601.lean#L898) · [14](南京市家政服务条例.lean#L11) · [第 15 条 · 分项义务](条文补录301.lean#L1191) · [第 16 条 · 禁止行为](条文补录001.lean#L2385) · [第 17 条 · 行使条件与完整事项](条文补录2101.lean#L155) · [第 18 条 · 义务](行为规范001.lean#L1132) · [第 19 条 · 禁止行为](条文补录001.lean#L2404) · [第 20 条 · 并列三项任务](条文补录1101.lean#L377) · [第 21 条 · 并列三项任务](条文补录1101.lean#L390) · [第 22 条 · 政策表述与方式](条文补录1901.lean#L433) · [第 24 条 · 主体许可行为](条文补录901.lean#L467) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 26 条 · 义务](行为规范001.lean#L1136) · [第 27 条 · 鼓励事项](条文补录1501.lean#L320) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 30 条 · 义务](行为规范001.lean#L1140) · [第 31 条 · 义务](行为规范001.lean#L1144) · [第 32 条 · 并列两项任务](条文补录1101.lean#L403) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L461) · [35](南京市家政服务条例.lean#L35) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 37 条 · 法律法规转致](条文补录1001.lean#L507) · [38](施行日期.lean#L1) |
| [南京市律师社会责任与执业保障条例](原文/南京市律师社会责任与执业保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365) | 47 | [第 5 条 · 义务](行为规范001.lean#L1151) · [第 6 条 · 义务](行为规范001.lean#L1155) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 10 条 · 分句条件义务](条文补录601.lean#L911) · [第 12 条 · 鼓励事项](条文补录1501.lean#L334) · [第 13 条 · 并列两项任务](条文补录1101.lean#L416) · [第 15 条 · 鼓励事项](条文补录1501.lean#L348) · [第 16 条 · 办理程度核对](条文补录2501.lean#L286) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 20 条 · 并列两项任务](条文补录1101.lean#L429) · [第 21 条 · 并列三项任务](条文补录1101.lean#L442) · [第 22 条 · 并列义务](条文补录401.lean#L1094) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L299) · [第 26 条 · 主体许可行为](条文补录901.lean#L480) · [第 27 条 · 如实提供](条文补录1201.lean#L611) · [28](南京市律师社会责任与执业保障条例.lean#L11) · [第 29 条 · 并列两项任务](条文补录1101.lean#L455) · [第 30 条 · 期限余量](数值规则.lean#L442) · [第 31 条 · 条件义务](条文补录401.lean#L1107) · [第 32 条 · 加强工作](条文补录1701.lean#L311) · [第 33 条 · 条件义务](条文补录401.lean#L1120) · [第 34 条 · 分句条件义务](条文补录601.lean#L924) · [第 36 条 · 条件义务](条文补录401.lean#L1133) · [第 38 条 · 并列义务](条文补录401.lean#L1146) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L506) · [第 40 条 · 分项禁止](条文补录301.lean#L1210) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L937) · [第 42 条 · 并列义务](条文补录401.lean#L1159) · [43](南京市律师社会责任与执业保障条例.lean#L27) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 47 条 · 施行日](条文补录001.lean#L2423) |
| [南京市志愿服务条例](原文/南京市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15) | 32 | [第 5 条 · 义务](行为规范001.lean#L69) · [7](南京市志愿服务条例.lean#L11) · [第 9 条 · 清单义务适用](条文补录2001.lean#L111) · [第 10 条 · 主体许可行为](条文补录901.lean#L493) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L312) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L624) · [第 14 条 · 义务](行为规范001.lean#L73) · [第 16 条 · 办理程度核对](条文补录2501.lean#L325) · [第 17 条 · 分句条件义务](条文补录601.lean#L950) · [第 20 条 · 阶段义务](条文补录501.lean#L431) · [第 22 条 · 并列两项任务](条文补录1101.lean#L468) · [第 23 条 · 义务](行为规范001.lean#L77) · [第 24 条 · 条件义务](条文补录401.lean#L1172) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L519) · [第 27 条 · 义务](行为规范001.lean#L81) · [第 28 条 · 办理管理主体](条文补录2201.lean#L272) · [29](南京市志愿服务条例.lean#L27) |
| [南京市房屋使用安全管理条例](原文/南京市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f) | 74 | [第 5 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 7 条 · 直接负责事项](条文补录801.lean#L371) · [第 8 条 · 制定编制主体](条文补录2201.lean#L285) · [9](南京市房屋使用安全管理条例.lean#L11) · [第 11 条 · 分项禁止](条文补录301.lean#L1230) · [第 14 条 · 分句条件义务](条文补录601.lean#L963) · [第 15 条 · 工作日数余量](条文补录001.lean#L2436) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L976) · [第 17 条 · 及时办理](条文补录1201.lean#L637) · [第 18 条 · 义务](行为规范002.lean#L12) · [第 19 条 · 规定要求核对](条文补录1401.lean#L312) · [第 20 条 · 列举情形之一](条文补录301.lean#L1249) · [第 22 条 · 条件义务](条文补录401.lean#L1185) · [第 23 条 · 分项义务](条文补录301.lean#L1268) · [第 24 条 · 并列行为核对](条文补录2301.lean#L264) · [第 25 条 · 日数余量](条文补录001.lean#L2450) · [第 26 条 · 期限余量](数值规则.lean#L457) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L989) · [第 28 条 · 义务](行为规范002.lean#L16) · [第 29 条 · 条件禁止](条文补录401.lean#L1198) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L532) · [第 31 条 · 及时办理](条文补录1201.lean#L650) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 34 条 · 义务](行为规范002.lean#L20) · [第 39 条 · 义务](行为规范002.lean#L24) · [40](南京市房屋使用安全管理条例.lean#L32) · [第 41 条 · 数量下限](条文补录101.lean#L626) · [第 42 条 · 义务](行为规范002.lean#L28) · [第 43 条 · 数量下限](条文补录101.lean#L638) · [第 44 条 · 分句条件义务](条文补录601.lean#L1002) · [第 46 条 · 义务](行为规范002.lean#L32) · [第 51 条 · 标准规范核对](条文补录1401.lean#L325) · [第 52 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 55 条 · 分项义务](条文补录301.lean#L1288) · [第 56 条 · 分项义务](条文补录301.lean#L1309) · [第 57 条 · 分项义务](条文补录301.lean#L1333) · [第 58 条 · 义务](行为规范002.lean#L36) · [第 59 条 · 义务](行为规范002.lean#L40) · [第 60 条 · 罚款区间](条文补录001.lean#L2463) · [第 61 条 · 罚款区间](条文补录001.lean#L2478) · [第 62 条 · 罚款区间](条文补录001.lean#L2491) · [第 63 条 · 罚款区间](条文补录001.lean#L2504) · [第 64 条 · 罚款区间](条文补录001.lean#L2517) · [第 66 条 · 罚款区间](条文补录001.lean#L2531) · [第 67 条 · 罚款区间](条文补录001.lean#L2545) · [第 68 条 · 罚款区间](条文补录001.lean#L2558) · [第 73 条 · 义务](行为规范002.lean#L44) |
| [南京市技术市场促进条例](原文/南京市技术市场促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c) | 36 | [第 4 条 · 义务](行为规范002.lean#L51) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 8 条 · 禁止行为](条文补录001.lean#L2571) · [第 10 条 · 政策表述与方式](条文补录1901.lean#L531) · [第 11 条 · 并列行为核对](条文补录2301.lean#L278) · [12](南京市技术市场促进条例.lean#L11) · [第 13 条 · 日数余量](条文补录001.lean#L2589) · [第 14 条 · 鼓励事项](条文补录1501.lean#L362) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 16 条 · 按时办理](条文补录1201.lean#L663) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L676) · [第 18 条 · 鼓励事项](条文补录1501.lean#L376) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L390) · [20](南京市技术市场促进条例.lean#L28) · [第 21 条 · 分项义务](条文补录301.lean#L1353) · [第 22 条 · 日数余量](条文补录001.lean#L2604) · [第 24 条 · 条件义务](条文补录401.lean#L1211) · [第 25 条 · 义务](行为规范002.lean#L55) · [第 26 条 · 义务](行为规范002.lean#L59) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 30 条 · 期限余量](数值规则.lean#L471) · [第 32 条 · 义务](行为规范002.lean#L63) · [第 33 条 · 罚款区间](条文补录001.lean#L2620) |
| [南京市授予荣誉市民称号条例](原文/南京市授予荣誉市民称号条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24) | 15 | [3](南京市授予荣誉市民称号条例.lean#L11) · [第 6 条 · 并列行为核对](条文补录2301.lean#L292) · [第 7 条 · 阶段义务](条文补录501.lean#L444) · [第 8 条 · 决定审批主体](条文补录2201.lean#L298) · [9](南京市授予荣誉市民称号条例.lean#L25) · [第 11 条 · 义务](行为规范001.lean#L88) · [第 12 条 · 及时办理](条文补录1201.lean#L689) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L533) |
| [南京市排水条例](原文/南京市排水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e) | 55 | [第 4 条 · 加强工作](条文补录1701.lean#L324) · [第 5 条 · 职责分工事项](条文补录801.lean#L386) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 7 条 · 义务](行为规范002.lean#L70) · [第 8 条 · 义务](行为规范002.lean#L74) · [第 9 条 · 并列义务](条文补录401.lean#L1224) · [第 11 条 · 义务](行为规范002.lean#L78) · [第 12 条 · 规定要求核对](条文补录1401.lean#L338) · [第 13 条 · 条件义务](条文补录401.lean#L1237) · [第 14 条 · 加强工作](条文补录1701.lean#L337) · [第 16 条 · 义务](行为规范002.lean#L82) · [第 17 条 · 义务](行为规范002.lean#L86) · [第 18 条 · 并列行为核对](条文补录2301.lean#L306) · [19](南京市排水条例.lean#L11) · [第 20 条 · 义务](行为规范002.lean#L90) · [第 21 条 · 期限余量](数值规则.lean#L485) · [第 22 条 · 工作日数余量](条文补录001.lean#L2633) · [第 23 条 · 日数余量](条文补录001.lean#L2648) · [25](南京市排水条例.lean#L34) · [第 26 条 · 条件义务](条文补录401.lean#L1250) · [第 27 条 · 义务](行为规范002.lean#L94) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L702) · [第 29 条 · 义务](行为规范002.lean#L98) · [第 30 条 · 阶段义务](条文补录501.lean#L457) · [第 31 条 · 禁止](行为规范002.lean#L102) · [第 32 条 · 义务](行为规范002.lean#L106) · [第 33 条 · 条件禁止](条文补录401.lean#L1263) · [第 35 条 · 分项义务](条文补录301.lean#L1371) · [第 38 条 · 条件义务](条文补录401.lean#L1276) · [第 39 条 · 分项禁止](条文补录301.lean#L1391) · [第 41 条 · 清单义务适用](条文补录2001.lean#L125) · [第 43 条 · 义务](行为规范002.lean#L110) · [第 45 条 · 数量上限](条文补录101.lean#L650) · [第 46 条 · 义务与禁止](条文补录601.lean#L1015) · [第 47 条 · 义务](行为规范002.lean#L114) · [第 48 条 · 罚款区间](条文补录002.lean#L14) · [第 49 条 · 罚款区间](条文补录002.lean#L27) · [第 50 条 · 罚款区间](条文补录002.lean#L40) · [第 51 条 · 罚款区间](条文补录002.lean#L53) · [第 52 条 · 罚款区间](条文补录002.lean#L66) |
| [南京市政府投资建设项目审计监督条例](原文/南京市政府投资建设项目审计监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1592e10fe) | 28 | [第 3 条 · 并列原则核对](条文补录1401.lean#L351) · [第 4 条 · 并列两项任务](条文补录1101.lean#L481) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L338) · [第 7 条 · 逐年办理](条文补录1201.lean#L715) · [第 8 条 · 义务](行为规范002.lean#L121) · [9](南京市政府投资建设项目审计监督条例.lean#L11) · [第 10 条 · 义务](行为规范002.lean#L125) · [第 11 条 · 制定文件](条文补录1601.lean#L571) · [第 12 条 · 义务](行为规范002.lean#L129) · [第 13 条 · 条件义务](条文补录401.lean#L1289) · [第 14 条 · 义务](行为规范002.lean#L133) · [第 15 条 · 分项义务](条文补录301.lean#L1414) · [第 17 条 · 义务](行为规范002.lean#L137) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 19 条 · 义务](行为规范002.lean#L141) · [第 20 条 · 义务](行为规范002.lean#L145) · [第 21 条 · 工作日数余量](条文补录002.lean#L81) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 23 条 · 罚款区间](数值规则.lean#L500) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 25 条 · 义务](行为规范002.lean#L149) · [27](南京市政府投资建设项目审计监督条例.lean#L42) |
| [南京市教育督导条例](原文/南京市教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22) | 35 | [第 6 条 · 加强工作](条文补录1701.lean#L350) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L390) · [第 9 条 · 分项义务](条文补录301.lean#L1439) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 11 条 · 主体许可行为](条文补录901.lean#L506) · [第 12 条 · 全部条件](条文补录002.lean#L95) · [第 14 条 · 义务](行为规范002.lean#L156) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L728) · [19](南京市教育督导条例.lean#L11) · [第 20 条 · 数量下限](条文补录101.lean#L661) · [第 21 条 · 数量下限](条文补录101.lean#L673) · [第 22 条 · 清单许可适用](条文补录2001.lean#L139) · [第 23 条 · 期限余量](数值规则.lean#L513) · [24](南京市教育督导条例.lean#L35) · [第 25 条 · 及时办理](条文补录1201.lean#L741) · [第 26 条 · 条件义务](条文补录401.lean#L1302) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L363) · [第 29 条 · 阶段义务](条文补录501.lean#L470) · [第 30 条 · 及时办理](条文补录1201.lean#L754) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L572) |
| [南京市文明行为促进条例](原文/南京市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L1461) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L351) · [第 9 条 · 主体权利行使](条文补录901.lean#L519) · [第 10 条 · 义务](行为规范001.lean#L95) · [第 11 条 · 义务](行为规范001.lean#L99) · [第 12 条 · 义务](行为规范001.lean#L103) · [25](南京市文明行为促进条例.lean#L11) · [第 26 条 · 周期办理](条文补录1201.lean#L767) · [第 27 条 · 义务](行为规范001.lean#L107) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 29 条 · 并列依据核对](条文补录2301.lean#L320) · [第 30 条 · 义务](行为规范001.lean#L111) · [第 31 条 · 义务](行为规范001.lean#L115) · [第 32 条 · 义务](行为规范001.lean#L119) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L780) · [第 35 条 · 鼓励事项](条文补录1501.lean#L404) · [第 36 条 · 阶段义务](条文补录501.lean#L483) · [第 41 条 · 并列两项任务](条文补录1101.lean#L494) · [第 42 条 · 义务](行为规范001.lean#L123) · [第 43 条 · 阶段义务](条文补录501.lean#L496) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L1028) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L587) · [48](南京市文明行为促进条例.lean#L36) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L585) |
| [南京市旅游市场管理条例](原文/南京市旅游市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6) | 34 | [第 3 条 · 直接负责事项](条文补录801.lean#L401) · [第 5 条 · 全部条件](条文补录002.lean#L114) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L793) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L806) · [第 8 条 · 日数余量](条文补录002.lean#L132) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1041) · [第 10 条 · 阶段禁止](条文补录501.lean#L509) · [第 13 条 · 禁止行为](条文补录002.lean#L145) · [第 16 条 · 条件禁止](条文补录401.lean#L1315) · [第 17 条 · 条件义务](条文补录401.lean#L1328) · [第 18 条 · 阶段义务](条文补录501.lean#L522) · [第 19 条 · 并列行为核对](条文补录2301.lean#L334) · [第 20 条 · 分项义务](条文补录301.lean#L1478) · [21](南京市旅游市场管理条例.lean#L11) · [第 22 条 · 义务与禁止](条文补录601.lean#L1054) · [第 23 条 · 加强工作](条文补录1701.lean#L363) · [第 24 条 · 义务](行为规范002.lean#L163) · [第 25 条 · 义务](行为规范002.lean#L167) · [27](南京市旅游市场管理条例.lean#L27) · [第 28 条 · 日数余量](条文补录002.lean#L165) · [第 30 条 · 罚款区间](数值规则.lean#L534) · [第 32 条 · 条件许可行为](条文补录901.lean#L532) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L598) |
| [南京市科学技术协会条例](原文/南京市科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dab13c1995) | 16 | [9](南京市科学技术协会条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L161) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L979) · [14](南京市科学技术协会条例.lean#L27) |
| [南京市轨道交通条例](原文/南京市轨道交通条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202504/t20250407_1191870.shtml) | 69 | [41](南京市轨道交通条例.lean#L15) · [43](南京市轨道交通条例.lean#L31) · [63](南京市轨道交通条例.lean#L46) |
| [南京城墙保护条例](原文/南京城墙保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd8b440d9e) | 40 | [第 3 条 · 地域和事项](条文补录301.lean#L14) · [第 5 条 · 义务](行为规范001.lean#L226) · [第 7 条 · 义务](行为规范001.lean#L230) · [第 8 条 · 义务](行为规范001.lean#L234) · [第 10 条 · 义务](行为规范001.lean#L238) · [第 11 条 · 数量下限](条文补录101.lean#L13) · [第 12 条 · 禁止行为](条文补录001.lean#L14) · [第 13 条 · 并列两项任务](条文补录1101.lean#L26) · [第 14 条 · 数量下限](条文补录101.lean#L27) · [第 15 条 · 条件义务](条文补录401.lean#L41) · [第 16 条 · 禁止](行为规范001.lean#L242) · [第 18 条 · 加强工作](条文补录1701.lean#L38) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L246) · [第 22 条 · 规划方案核对](条文补录1401.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L250) · [第 24 条 · 分句条件义务](条文补录601.lean#L53) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 26 条 · 分项义务](条文补录301.lean#L30) · [第 27 条 · 直接负责事项](条文补录801.lean#L26) · [第 28 条 · 分项义务](条文补录301.lean#L53) · [第 29 条 · 义务](行为规范001.lean#L254) · [第 30 条 · 条件许可行为](条文补录901.lean#L64) · [第 33 条 · 条件下的义务与禁止](条文补录601.lean#L66) · [第 34 条 · 罚款区间](条文补录001.lean#L37) · [第 35 条 · 罚款区间](数值规则.lean#L24) · [第 36 条 · 义务](行为规范001.lean#L258) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L65) |
| [南京市中小学幼儿园用地保护条例](原文/南京市中小学幼儿园用地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L74) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L265) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 13 条 · 条件义务](条文补录401.lean#L54) · [第 15 条 · 分句条件义务](条文补录601.lean#L79) · [第 16 条 · 义务](行为规范001.lean#L269) · [第 17 条 · 条件义务](条文补录401.lean#L67) · [第 18 条 · 义务](行为规范001.lean#L273) · [第 19 条 · 及时办理](条文补录1201.lean#L13) · [第 23 条 · 期限余量](数值规则.lean#L37) · [第 24 条 · 分句条件义务](条文补录601.lean#L92) · [第 25 条 · 普遍禁止](条文补录701.lean#L40) |
| [南京市中山陵园风景区保护和管理条例](原文/南京市中山陵园风景区保护和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff) | 31 | [第 4 条 · 义务](行为规范001.lean#L280) · [第 5 条 · 义务](行为规范001.lean#L284) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 10 条 · 分句条件义务](条文补录601.lean#L105) · [第 11 条 · 及时办理](条文补录1201.lean#L26) · [第 19 条 · 义务](行为规范001.lean#L288) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 21 条 · 阶段义务](条文补录501.lean#L28) · [第 23 条 · 义务](行为规范001.lean#L292) · [第 24 条 · 义务](行为规范001.lean#L296) · [第 25 条 · 日数余量](条文补录001.lean#L51) · [第 26 条 · 罚款区间](条文补录001.lean#L65) · [第 27 条 · 罚款区间](数值规则.lean#L50) |
| [南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定](原文/南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991) | 35 | [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 阶段义务](条文补录501.lean#L41) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L16) · [第 20 条 · 义务](行为规范001.lean#L20) · [第 23 条 · 及时办理](条文补录1201.lean#L39) · [第 26 条 · 义务](行为规范001.lean#L24) · [第 28 条 · 主体许可行为](条文补录901.lean#L77) · [第 29 条 · 及时办理](条文补录1201.lean#L52) · [第 30 条 · 义务](行为规范001.lean#L28) · [第 31 条 · 义务](行为规范001.lean#L32) · [第 32 条 · 主体许可行为](条文补录901.lean#L90) · [第 34 条 · 主体许可行为](条文补录901.lean#L103) |
| [南京市人民代表大会常务委员会讨论决定重大事项的规定](原文/南京市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65) | 18 | [第 8 条 · 条件义务](条文补录401.lean#L80) · [第 9 条 · 期限余量](数值规则.lean#L65) · [第 12 条 · 过半数](条文补录101.lean#L43) · [第 13 条 · 阶段义务](条文补录501.lean#L54) · [第 14 条 · 日数余量](条文补录001.lean#L87) |
| [南京市人民代表大会议事规则](原文/南京市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380) | 68 | [第 5 条 · 决定审批主体](条文补录2201.lean#L25) · [第 7 条 · 比例下限](条文补录101.lean#L56) · [第 10 条 · 办理程度核对](条文补录2501.lean#L13) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 13 条 · 过半数](条文补录101.lean#L69) · [第 15 条 · 过半数](条文补录101.lean#L83) · [第 19 条 · 阶段义务](条文补录501.lean#L67) · [第 20 条 · 报告报送要求](条文补录2401.lean#L11) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 22 条 · 义务](行为规范001.lean#L39) · [第 23 条 · 条件义务](条文补录401.lean#L93) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 26 条 · 办理程度核对](条文补录2501.lean#L26) · [第 29 条 · 并列行为核对](条文补录2301.lean#L26) · [第 31 条 · 及时办理](条文补录1201.lean#L65) · [第 32 条 · 数量下限](条文补录101.lean#L98) · [第 36 条 · 数量上限](条文补录101.lean#L110) · [第 37 条 · 报告报送要求](条文补录2401.lean#L24) · [第 40 条 · 及时办理](条文补录1201.lean#L78) · [第 44 条 · 如实提供](条文补录1201.lean#L91) · [第 45 条 · 数量下限](条文补录101.lean#L122) · [第 47 条 · 公示公开要求](条文补录2401.lean#L37) · [第 48 条 · 组织实施主体](条文补录2201.lean#L38) · [第 49 条 · 阶段义务](条文补录501.lean#L80) · [第 50 条 · 登记备案要求](条文补录2401.lean#L50) · [第 53 条 · 条件许可行为](条文补录901.lean#L116) · [第 54 条 · 分句条件义务](条文补录601.lean#L131) · [第 56 条 · 条件义务](条文补录401.lean#L106) · [第 58 条 · 主体许可行为](条文补录901.lean#L129) · [第 59 条 · 条件义务](条文补录401.lean#L119) · [第 60 条 · 义务](行为规范001.lean#L43) · [第 64 条 · 过半数](条文补录101.lean#L134) |
| [南京市企业国有资产监督管理条例](原文/南京市企业国有资产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b) | 25 | [第 5 条 · 分项义务](条文补录301.lean#L90) · [第 6 条 · 义务与禁止](条文补录601.lean#L144) · [第 7 条 · 义务](行为规范001.lean#L50) · [第 8 条 · 义务](行为规范001.lean#L54) · [第 9 条 · 义务](行为规范001.lean#L58) · [第 13 条 · 数量下限](条文补录101.lean#L148) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 15 条 · 并列行为核对](条文补录2301.lean#L40) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 21 条 · 报告报送要求](条文补录2401.lean#L63) · [第 22 条 · 义务](行为规范001.lean#L62) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L91) |
| [南京市住宅物业管理条例](原文/南京市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37) | 89 | [第 2 条 · 地域和事项](条文补录301.lean#L113) · [第 4 条 · 鼓励事项](条文补录1501.lean#L26) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 9 条 · 义务](行为规范001.lean#L303) · [第 10 条 · 主体许可行为](条文补录901.lean#L142) · [第 11 条 · 条件义务](条文补录401.lean#L132) · [第 12 条 · 日数余量](条文补录001.lean#L101) · [第 13 条 · 分项义务](条文补录301.lean#L130) · [第 14 条 · 日数余量](条文补录001.lean#L117) · [第 15 条 · 及时办理](条文补录1201.lean#L104) · [第 16 条 · 条件义务](条文补录401.lean#L145) · [第 17 条 · 日数余量](条文补录001.lean#L139) · [第 19 条 · 分项义务](条文补录301.lean#L149) · [第 20 条 · 日数余量](条文补录001.lean#L153) · [第 21 条 · 公示公开要求](条文补录2401.lean#L76) · [第 22 条 · 分项义务](条文补录301.lean#L169) · [第 23 条 · 禁止行为](条文补录001.lean#L170) · [第 24 条 · 书面方式](条文补录1201.lean#L117) · [第 25 条 · 期限余量](数值规则.lean#L78) · [第 28 条 · 比例下限](条文补录101.lean#L159) · [第 29 条 · 日数余量](条文补录001.lean#L193) · [第 30 条 · 阶段义务](条文补录501.lean#L93) · [第 32 条 · 公示公开要求](条文补录2401.lean#L89) · [第 33 条 · 日数余量](条文补录001.lean#L207) · [第 34 条 · 工作日数余量](条文补录001.lean#L228) · [第 37 条 · 分项义务](条文补录301.lean#L193) · [第 38 条 · 日数余量](条文补录001.lean#L242) · [第 40 条 · 数量下限](条文补录101.lean#L174) · [第 41 条 · 数量上限](条文补录101.lean#L189) · [第 42 条 · 条件义务](条文补录401.lean#L158) · [第 44 条 · 条件许可行为](条文补录901.lean#L155) · [第 45 条 · 日数余量](条文补录001.lean#L255) · [第 46 条 · 禁止行为](条文补录001.lean#L275) · [第 47 条 · 两项禁止](条文补录601.lean#L157) · [第 48 条 · 条件义务](条文补录401.lean#L171) · [第 49 条 · 义务](行为规范001.lean#L307) · [第 52 条 · 义务](行为规范001.lean#L311) · [第 53 条 · 日数余量](条文补录001.lean#L295) · [第 54 条 · 加强工作](条文补录1701.lean#L51) · [第 55 条 · 按时办理](条文补录1201.lean#L130) · [第 56 条 · 禁止行为](条文补录001.lean#L310) · [第 57 条 · 禁止行为](条文补录001.lean#L333) · [第 58 条 · 主体权利行使](条文补录901.lean#L168) · [第 59 条 · 日数余量](条文补录001.lean#L357) · [第 61 条 · 条件许可行为](条文补录901.lean#L181) · [第 62 条 · 义务](行为规范001.lean#L315) · [第 63 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 64 条 · 业主参与及过半同意](条文补录201.lean#L31) · [第 65 条 · 工作日数余量](条文补录001.lean#L371) · [第 67 条 · 制定编制主体](条文补录2201.lean#L51) · [第 68 条 · 分项义务](条文补录301.lean#L216) · [第 69 条 · 分项义务](条文补录301.lean#L240) · [第 70 条 · 分项义务](条文补录301.lean#L262) · [第 73 条 · 义务](行为规范001.lean#L319) · [第 74 条 · 并列四项任务](条文补录1101.lean#L39) · [第 76 条 · 罚款区间](条文补录001.lean#L394) · [第 77 条 · 罚款区间](条文补录001.lean#L407) · [第 78 条 · 罚款区间](条文补录001.lean#L423) · [第 79 条 · 罚款区间](条文补录001.lean#L436) · [第 80 条 · 罚款区间](条文补录001.lean#L453) · [第 82 条 · 罚款区间](条文补录001.lean#L469) · [第 85 条 · 决定审批主体](条文补录2201.lean#L64) · [第 86 条 · 数量下限](条文补录101.lean#L209) · [第 88 条 · 义务](行为规范001.lean#L323) |
| [南京市住房公积金管理条例](原文/南京市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L283) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 日数余量](条文补录001.lean#L485) · [第 8 条 · 日数余量](条文补录001.lean#L498) · [第 10 条 · 并列义务](条文补录401.lean#L184) · [第 11 条 · 任一情形](条文补录001.lean#L512) · [第 12 条 · 分句条件义务](条文补录601.lean#L170) · [第 13 条 · 期限余量](数值规则.lean#L93) · [第 16 条 · 任一情形](条文补录001.lean#L531) · [第 17 条 · 日数余量](条文补录001.lean#L548) · [第 19 条 · 清单义务适用](条文补录2001.lean#L13) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 23 条 · 日数余量](条文补录001.lean#L562) · [第 24 条 · 主体许可行为](条文补录901.lean#L194) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 28 条 · 禁止](行为规范001.lean#L330) · [第 29 条 · 义务](行为规范001.lean#L334) · [第 31 条 · 义务](行为规范001.lean#L338) · [第 33 条 · 报告报送要求](条文补录2401.lean#L102) · [第 35 条 · 禁止行为](条文补录001.lean#L576) · [第 37 条 · 周期办理](条文补录1201.lean#L143) · [第 38 条 · 并列时效核对](条文补录2301.lean#L54) · [第 39 条 · 条件许可行为](条文补录901.lean#L207) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 41 条 · 日数余量](条文补录001.lean#L593) · [第 43 条 · 阶段义务](条文补录501.lean#L106) · [第 44 条 · 罚款区间](条文补录001.lean#L607) · [第 46 条 · 罚款区间](条文补录001.lean#L624) |
| [南京市体育经营活动管理条例](原文/南京市体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f37e1a100afe) | 20 | [第 4 条 · 义务](行为规范001.lean#L345) · [第 5 条 · 义务](行为规范001.lean#L349) · [第 6 条 · 并列两项任务](条文补录1101.lean#L52) · [第 7 条 · 并列依据核对](条文补录2301.lean#L68) · [第 8 条 · 全部条件](条文补录001.lean#L638) · [第 9 条 · 分项义务](条文补录301.lean#L299) · [第 10 条 · 义务](行为规范001.lean#L353) · [第 11 条 · 分句条件义务](条文补录601.lean#L183) · [第 12 条 · 期限余量](数值规则.lean#L106) · [第 16 条 · 义务](行为规范001.lean#L357) · [第 17 条 · 分句条件义务](条文补录601.lean#L196) · [第 18 条 · 并列两项任务](条文补录1101.lean#L65) · [第 19 条 · 法律法规转致](条文补录1001.lean#L104) · [第 20 条 · 施行日](条文补录001.lean#L656) |
| [南京市供水和节约用水管理条例](原文/南京市供水和节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd) | 56 | [第 2 条 · 地域和事项](条文补录301.lean#L322) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 周期办理](条文补录1201.lean#L156) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 13 条 · 条件义务](条文补录401.lean#L197) · [第 14 条 · 制定文件](条文补录1601.lean#L64) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 18 条 · 清单义务适用](条文补录2001.lean#L27) · [第 19 条 · 义务](行为规范001.lean#L364) · [第 20 条 · 义务](行为规范001.lean#L368) · [第 23 条 · 及时办理](条文补录1201.lean#L169) · [第 25 条 · 规定要求核对](条文补录1401.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L372) · [第 28 条 · 任一情形](条文补录001.lean#L669) · [第 29 条 · 义务](行为规范001.lean#L376) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 32 条 · 标准规范核对](条文补录1401.lean#L78) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 34 条 · 义务](行为规范001.lean#L380) · [第 35 条 · 条件义务](条文补录401.lean#L210) · [第 36 条 · 及时办理](条文补录1201.lean#L182) · [第 39 条 · 义务](行为规范001.lean#L384) · [第 40 条 · 条件义务](条文补录401.lean#L223) · [第 41 条 · 义务](行为规范001.lean#L388) · [第 42 条 · 并列行为核对](条文补录2301.lean#L82) · [第 43 条 · 阶段义务](条文补录501.lean#L119) · [第 46 条 · 分项义务](条文补录301.lean#L338) · [第 49 条 · 条件义务](条文补录401.lean#L236) · [第 50 条 · 罚款区间](数值规则.lean#L122) · [第 51 条 · 罚款区间](条文补录001.lean#L688) · [第 52 条 · 罚款区间](条文补录001.lean#L701) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L117) |
| [南京市促进中医药传承创新发展条例](原文/南京市促进中医药传承创新发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6eed33d80e57) | 47 | [第 2 条 · 地域和事项](条文补录301.lean#L357) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 义务](行为规范001.lean#L395) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 15 条 · 义务](行为规范001.lean#L399) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 18 条 · 义务](行为规范001.lean#L403) · [第 19 条 · 义务](行为规范001.lean#L407) · [第 20 条 · 义务](行为规范001.lean#L411) · [第 21 条 · 并列三项任务](条文补录1101.lean#L78) · [第 22 条 · 会同办理](条文补录1201.lean#L195) · [第 24 条 · 并列四项任务](条文补录1101.lean#L91) · [第 25 条 · 会同办理](条文补录1201.lean#L208) · [第 29 条 · 支持事项](条文补录1501.lean#L68) · [第 30 条 · 规定要求核对](条文补录1401.lean#L91) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 37 条 · 并列六项任务](条文补录1101.lean#L104) · [第 39 条 · 义务](行为规范001.lean#L415) · [第 40 条 · 义务](行为规范001.lean#L419) · [第 42 条 · 义务](行为规范001.lean#L423) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 46 条 · 义务](行为规范001.lean#L427) · [第 47 条 · 施行日](条文补录001.lean#L714) |
| [南京市促进技术转移条例](原文/南京市促进技术转移条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db) | 60 | [第 4 条 · 编制文件](条文补录1601.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 16 条 · 条件义务](条文补录401.lean#L249) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 20 条 · 鼓励事项](条文补录1501.lean#L82) · [第 21 条 · 支持事项](条文补录1501.lean#L96) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 27 条 · 制定文件](条文补录1601.lean#L142) · [第 28 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 29 条 · 鼓励事项](条文补录1501.lean#L110) · [第 30 条 · 阶段义务](条文补录501.lean#L132) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 41 条 · 并列原则核对](条文补录1401.lean#L104) · [第 43 条 · 条件禁止](条文补录401.lean#L262) · [第 45 条 · 普遍禁止](条文补录701.lean#L66) · [第 46 条 · 义务与禁止](条文补录601.lean#L222) · [第 48 条 · 规定要求核对](条文补录1401.lean#L117) · [第 49 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 50 条 · 清单职责适用](条文补录2001.lean#L41) · [第 51 条 · 并列五项任务](条文补录1101.lean#L117) · [第 52 条 · 义务](行为规范001.lean#L434) · [第 53 条 · 并列两项任务](条文补录1101.lean#L130) · [第 54 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 56 条 · 义务](行为规范001.lean#L438) · [第 57 条 · 罚款区间](数值规则.lean#L135) · [第 58 条 · 倍数罚款](条文补录101.lean#L220) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L130) |
| [南京市公共客运管理条例](原文/南京市公共客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9) | 72 | [第 3 条 · 直接负责事项](条文补录801.lean#L101) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 7 条 · 鼓励事项](条文补录1501.lean#L124) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 12 条 · 条件义务](条文补录401.lean#L275) · [第 13 条 · 禁止](行为规范001.lean#L445) · [第 14 条 · 义务](行为规范001.lean#L449) · [第 15 条 · 义务](行为规范001.lean#L453) · [第 16 条 · 分项义务](条文补录301.lean#L373) · [第 17 条 · 义务](行为规范001.lean#L457) · [第 19 条 · 义务](行为规范001.lean#L461) · [第 20 条 · 条件义务](条文补录401.lean#L288) · [第 21 条 · 数量上限](条文补录101.lean#L234) · [第 22 条 · 直接负责事项](条文补录801.lean#L116) · [第 23 条 · 分项义务](条文补录301.lean#L393) · [第 24 条 · 分句条件义务](条文补录601.lean#L235) · [第 25 条 · 日数余量](条文补录001.lean#L727) · [第 26 条 · 义务](行为规范001.lean#L465) · [第 27 条 · 日数余量](条文补录001.lean#L741) · [第 28 条 · 期限余量](数值规则.lean#L148) · [第 29 条 · 条件义务](条文补录401.lean#L301) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 32 条 · 提前量](条文补录101.lean#L247) · [第 33 条 · 条件义务](条文补录401.lean#L314) · [第 35 条 · 分项义务](条文补录301.lean#L414) · [第 36 条 · 分项义务](条文补录301.lean#L438) · [第 39 条 · 分项义务](条文补录301.lean#L458) · [第 40 条 · 分项义务](条文补录301.lean#L480) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 43 条 · 任一情形](条文补录001.lean#L756) · [第 44 条 · 任一情形](条文补录001.lean#L775) · [第 45 条 · 并列两项任务](条文补录1101.lean#L143) · [第 46 条 · 义务](行为规范001.lean#L469) · [第 48 条 · 及时办理](条文补录1201.lean#L221) · [第 49 条 · 加强工作](条文补录1701.lean#L77) · [第 50 条 · 并列两项任务](条文补录1101.lean#L156) · [第 51 条 · 分项义务](条文补录301.lean#L505) · [第 54 条 · 分项义务](条文补录301.lean#L525) · [第 55 条 · 直接负责事项](条文补录801.lean#L131) · [第 56 条 · 分项义务](条文补录301.lean#L548) · [第 58 条 · 日数余量](条文补录001.lean#L793) · [第 59 条 · 日数余量](条文补录001.lean#L807) · [第 60 条 · 任一情形](条文补录001.lean#L821) · [第 61 条 · 任一情形](条文补录001.lean#L837) · [第 62 条 · 罚款区间](条文补录001.lean#L853) · [第 63 条 · 罚款区间](条文补录001.lean#L866) · [第 64 条 · 罚款区间](条文补录001.lean#L879) · [第 65 条 · 罚款区间](条文补录001.lean#L897) · [第 66 条 · 罚款区间](条文补录001.lean#L910) · [第 67 条 · 罚款区间](条文补录001.lean#L923) · [第 68 条 · 罚款区间](条文补录001.lean#L936) · [第 69 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L143) |
| [南京市公路路政管理条例](原文/南京市公路路政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f) | 37 | [第 4 条 · 各级职责](条文补录701.lean#L79) · [第 5 条 · 义务](行为规范001.lean#L476) · [第 7 条 · 条件义务](条文补录401.lean#L327) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 14 条 · 分句条件禁止](条文补录601.lean#L274) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 17 条 · 条件义务](条文补录401.lean#L340) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 19 条 · 规定要求核对](条文补录1401.lean#L130) · [第 20 条 · 及时办理](条文补录1201.lean#L247) · [第 21 条 · 数量下限](条文补录101.lean#L260) · [第 22 条 · 普遍禁止](条文补录701.lean#L92) · [第 24 条 · 数量下限](条文补录101.lean#L275) · [第 27 条 · 任一情形](条文补录001.lean#L952) · [第 28 条 · 罚款区间](数值规则.lean#L161) · [第 29 条 · 罚款上限](条文补录101.lean#L291) · [第 31 条 · 任一情形](条文补录001.lean#L970) · [第 32 条 · 条件许可行为](条文补录901.lean#L220) · [第 33 条 · 司法机关追究分支](条文补录1001.lean#L156) · [第 34 条 · 并列行为核对](条文补录2301.lean#L96) · [第 35 条 · 义务](行为规范001.lean#L480) |
| [南京市养犬管理条例](原文/南京市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779) | 53 | [第 6 条 · 各级职责](条文补录701.lean#L105) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 9 条 · 条件禁止](条文补录401.lean#L353) · [第 10 条 · 全部条件](条文补录001.lean#L987) · [第 11 条 · 全部条件](条文补录001.lean#L1005) · [第 12 条 · 条件义务](条文补录401.lean#L366) · [第 13 条 · 期限余量](数值规则.lean#L174) · [第 14 条 · 条件义务](条文补录401.lean#L379) · [第 16 条 · 条件义务](条文补录401.lean#L392) · [第 17 条 · 日数余量](条文补录001.lean#L1022) · [第 20 条 · 立即办理](条文补录1201.lean#L273) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 24 条 · 清单义务适用](条文补录2001.lean#L55) · [第 25 条 · 日数余量](条文补录001.lean#L1040) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 30 条 · 分项义务](条文补录301.lean#L569) · [第 31 条 · 条件许可行为](条文补录901.lean#L233) · [第 32 条 · 分句条件义务](条文补录601.lean#L300) · [第 33 条 · 日数余量](条文补录001.lean#L1054) · [第 34 条 · 义务](行为规范001.lean#L487) · [第 35 条 · 义务](行为规范001.lean#L491) · [第 36 条 · 义务](行为规范001.lean#L495) · [第 37 条 · 义务](行为规范001.lean#L499) · [第 39 条 · 义务](行为规范001.lean#L503) · [第 40 条 · 行使条件与完整事项](条文补录2101.lean#L64) · [第 42 条 · 罚款区间](条文补录001.lean#L1070) · [第 43 条 · 罚款区间](条文补录001.lean#L1083) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 45 条 · 罚款区间](条文补录001.lean#L1096) · [第 46 条 · 罚款区间](条文补录001.lean#L1112) · [第 47 条 · 罚款区间](条文补录001.lean#L1126) · [第 49 条 · 罚款区间](条文补录001.lean#L1145) |
| [南京市养老服务条例](原文/南京市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499) | 74 | [第 2 条 · 地域和事项](条文补录301.lean#L589) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 办理程度核对](条文补录2501.lean#L65) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 9 条 · 公示公开要求](条文补录2401.lean#L115) · [第 11 条 · 义务](行为规范001.lean#L510) · [第 12 条 · 义务](行为规范001.lean#L514) · [第 14 条 · 分句条件义务](条文补录601.lean#L313) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 16 条 · 条件义务](条文补录401.lean#L405) · [第 18 条 · 义务](行为规范001.lean#L518) · [第 19 条 · 两项禁止](条文补录601.lean#L326) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 23 条 · 周期办理](条文补录1201.lean#L286) · [第 24 条 · 数量下限](条文补录101.lean#L306) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 30 条 · 条件禁止](条文补录401.lean#L418) · [第 31 条 · 义务](行为规范001.lean#L522) · [第 32 条 · 义务](行为规范001.lean#L526) · [第 33 条 · 义务](行为规范001.lean#L530) · [第 34 条 · 义务](行为规范001.lean#L534) · [第 36 条 · 数量下限](条文补录101.lean#L324) · [第 37 条 · 禁止](行为规范001.lean#L538) · [第 38 条 · 日数余量](条文补录001.lean#L1158) · [第 40 条 · 义务](行为规范001.lean#L542) · [第 41 条 · 义务](行为规范001.lean#L546) · [第 44 条 · 比例下限](条文补录101.lean#L337) · [第 46 条 · 鼓励事项](条文补录1501.lean#L166) · [第 48 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 50 条 · 并列两项任务](条文补录1101.lean#L169) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 52 条 · 义务](行为规范001.lean#L550) · [第 53 条 · 并列三项任务](条文补录1101.lean#L182) · [第 55 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 56 条 · 条件许可行为](条文补录901.lean#L246) · [第 57 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 58 条 · 义务](行为规范001.lean#L554) · [第 59 条 · 加强工作](条文补录1701.lean#L90) · [第 60 条 · 义务](行为规范001.lean#L558) · [第 61 条 · 逐年办理](条文补录1201.lean#L299) · [第 63 条 · 义务](行为规范001.lean#L562) · [第 65 条 · 义务](行为规范001.lean#L566) · [第 66 条 · 义务](行为规范001.lean#L570) · [第 67 条 · 义务](行为规范001.lean#L574) · [第 68 条 · 日数余量](条文补录001.lean#L1172) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 71 条 · 罚款区间](条文补录001.lean#L1185) · [第 72 条 · 罚款区间](数值规则.lean#L187) · [第 73 条 · 未满周岁](条文补录101.lean#L350) |
| [南京市农村公路条例](原文/南京市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2f770f11) | 41 | [第 2 条 · 地域和事项](条文补录301.lean#L606) · [第 5 条 · 义务](行为规范001.lean#L581) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 禁止](行为规范001.lean#L585) · [第 12 条 · 加强工作](条文补录1701.lean#L103) · [第 14 条 · 加强工作](条文补录1701.lean#L116) · [第 15 条 · 条件禁止](条文补录401.lean#L431) · [第 18 条 · 提前量](条文补录101.lean#L364) · [第 19 条 · 条件义务](条文补录401.lean#L444) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 23 条 · 直接负责事项](条文补录801.lean#L176) · [第 24 条 · 数量下限](条文补录101.lean#L376) · [第 26 条 · 条件义务](条文补录401.lean#L457) · [第 27 条 · 数量下限](条文补录101.lean#L388) · [第 28 条 · 条件义务](条文补录401.lean#L470) · [第 29 条 · 义务](行为规范001.lean#L589) · [第 30 条 · 义务](行为规范001.lean#L593) · [第 34 条 · 日数余量](条文补录001.lean#L1201) · [第 36 条 · 罚款区间](条文补录001.lean#L1216) · [第 37 条 · 罚款区间](条文补录001.lean#L1229) · [第 38 条 · 罚款区间](条文补录001.lean#L1242) · [第 40 条 · 罚款区间](数值规则.lean#L203) |
| [南京市农田水利条例](原文/南京市农田水利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7) | 35 | [第 2 条 · 地域和事项](条文补录301.lean#L622) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 义务](行为规范001.lean#L600) · [第 7 条 · 义务](行为规范001.lean#L604) · [第 9 条 · 并列义务](条文补录401.lean#L483) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 13 条 · 规定要求核对](条文补录1401.lean#L143) · [第 15 条 · 条件义务](条文补录401.lean#L496) · [第 16 条 · 及时办理](条文补录1201.lean#L312) · [第 18 条 · 条件义务](条文补录401.lean#L509) · [第 19 条 · 分项义务](条文补录301.lean#L639) · [第 22 条 · 分句条件义务](条文补录601.lean#L352) · [第 24 条 · 义务](行为规范001.lean#L608) · [第 25 条 · 义务](行为规范001.lean#L612) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 28 条 · 义务](行为规范001.lean#L616) · [第 30 条 · 义务](行为规范001.lean#L620) · [第 31 条 · 义务](行为规范001.lean#L624) · [第 32 条 · 罚款区间](数值规则.lean#L216) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L234) |
| [南京市制定地方性法规条例](原文/南京市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3) | 79 | [第 13 条 · 办理程度核对](条文补录2501.lean#L104) · [第 14 条 · 阶段义务](条文补录501.lean#L158) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 17 条 · 分句条件义务](条文补录601.lean#L365) · [第 19 条 · 行动时效性核对](条文补录2501.lean#L117) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 26 条 · 数量下限](条文补录101.lean#L405) · [第 35 条 · 过半数](条文补录101.lean#L418) · [第 37 条 · 条件许可行为](条文补录901.lean#L259) · [第 38 条 · 条件义务](条文补录401.lean#L522) · [第 39 条 · 决定审批主体](条文补录2201.lean#L77) · [第 41 条 · 阶段义务](条文补录501.lean#L171) · [第 42 条 · 条件许可行为](条文补录901.lean#L272) · [第 47 条 · 条件义务](条文补录401.lean#L535) · [第 49 条 · 报告报送要求](条文补录2401.lean#L128) · [第 50 条 · 分句条件义务](条文补录601.lean#L378) · [第 51 条 · 数量下限](条文补录101.lean#L431) · [第 55 条 · 过半数](条文补录101.lean#L444) · [第 59 条 · 日数余量](条文补录001.lean#L1256) · [第 60 条 · 期限余量](数值规则.lean#L229) · [第 61 条 · 阶段义务](条文补录501.lean#L184) · [第 63 条 · 日数余量](条文补录001.lean#L1269) · [第 64 条 · 阶段义务](条文补录501.lean#L197) · [第 65 条 · 组织实施主体](条文补录2201.lean#L90) · [第 66 条 · 并列行为核对](条文补录2301.lean#L110) · [第 67 条 · 义务](行为规范001.lean#L631) · [第 69 条 · 加强工作](条文补录1701.lean#L142) · [第 70 条 · 数量下限](条文补录101.lean#L457) · [第 72 条 · 并列两项任务](条文补录1101.lean#L195) · [第 73 条 · 条件义务](条文补录401.lean#L548) · [第 74 条 · 分句条件义务](条文补录601.lean#L391) · [第 76 条 · 及时办理](条文补录1201.lean#L325) · [第 77 条 · 报告报送要求](条文补录2401.lean#L141) · [第 78 条 · 建立与健全事项](条文补录1601.lean#L233) |
| [南京市动物重大疫病免疫条例](原文/南京市动物重大疫病免疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L659) · [第 6 条 · 义务](行为规范001.lean#L638) · [第 7 条 · 义务](行为规范001.lean#L642) · [第 9 条 · 日数余量](条文补录001.lean#L1286) · [第 10 条 · 义务](行为规范001.lean#L646) · [第 11 条 · 办理程度核对](条文补录2501.lean#L130) · [第 19 条 · 义务](行为规范001.lean#L650) · [第 22 条 · 清单义务适用](条文补录2001.lean#L69) · [第 27 条 · 阶段义务](条文补录501.lean#L210) · [第 32 条 · 责令改正主体](条文补录2201.lean#L103) · [第 33 条 · 责令改正主体](条文补录2201.lean#L116) · [第 35 条 · 罚款上限](条文补录101.lean#L470) · [第 36 条 · 罚款上限](条文补录101.lean#L482) · [第 37 条 · 罚款区间](数值规则.lean#L244) |
| [南京市华侨权益保护条例](原文/南京市华侨权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013) | 24 | [第 2 条 · 地域和事项](条文补录301.lean#L677) · [第 6 条 · 阶段义务](条文补录501.lean#L223) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L338) · [第 20 条 · 条件义务](条文补录401.lean#L561) · [第 22 条 · 条件义务](条文补录401.lean#L574) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 24 条 · 施行日](条文补录001.lean#L1300) |
| [南京市南朝陵墓石刻保护条例](原文/南京市南朝陵墓石刻保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f) | 24 | [第 2 条 · 地域和事项](条文补录301.lean#L693) · [第 4 条 · 义务](行为规范001.lean#L657) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 10 条 · 并列行为核对](条文补录2301.lean#L124) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 13 条 · 禁止行为](条文补录001.lean#L1313) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 15 条 · 义务](行为规范001.lean#L661) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 17 条 · 阶段义务](条文补录501.lean#L236) · [第 18 条 · 鼓励事项](条文补录1501.lean#L180) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 21 条 · 罚款区间](数值规则.lean#L257) · [第 22 条 · 义务](行为规范001.lean#L665) · [第 24 条 · 施行日](条文补录001.lean#L1330) |
| [南京市商品交易市场管理条例](原文/南京市商品交易市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971) | 49 | [第 3 条 · 地域和事项](条文补录301.lean#L713) · [第 4 条 · 义务](行为规范001.lean#L672) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 7 条 · 主体许可行为](条文补录901.lean#L285) · [第 8 条 · 义务](行为规范001.lean#L676) · [第 10 条 · 规划方案核对](条文补录1401.lean#L156) · [第 11 条 · 全部条件](条文补录001.lean#L1343) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 14 条 · 登记备案要求](条文补录2401.lean#L154) · [第 16 条 · 分项义务](条文补录301.lean#L729) · [第 17 条 · 禁止行为](条文补录001.lean#L1361) · [第 18 条 · 义务](行为规范001.lean#L680) · [第 19 条 · 义务](行为规范001.lean#L684) · [第 20 条 · 周期办理](条文补录1201.lean#L364) · [第 21 条 · 义务](行为规范001.lean#L688) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L234) · [第 24 条 · 义务](行为规范001.lean#L692) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 27 条 · 义务与禁止](条文补录601.lean#L417) · [第 29 条 · 条件义务](条文补录401.lean#L587) · [第 30 条 · 义务](行为规范001.lean#L696) · [第 31 条 · 义务](行为规范001.lean#L700) · [第 32 条 · 禁止行为](条文补录001.lean#L1378) · [第 34 条 · 义务](行为规范001.lean#L704) · [第 35 条 · 义务](行为规范001.lean#L708) · [第 37 条 · 义务](行为规范001.lean#L712) · [第 38 条 · 并列义务](条文补录401.lean#L600) · [第 39 条 · 义务](行为规范001.lean#L716) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 43 条 · 罚款区间](条文补录001.lean#L1396) · [第 44 条 · 罚款区间](数值规则.lean#L271) · [第 45 条 · 罚款区间](条文补录001.lean#L1409) · [第 46 条 · 法律法规转致](条文补录1001.lean#L260) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L273) |
| [南京市固体废物污染环境防治条例](原文/南京市固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df) | 61 | [第 7 条 · 并列三项任务](条文补录1101.lean#L208) · [第 8 条 · 鼓励事项](条文补录1501.lean#L208) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 19 条 · 义务](行为规范001.lean#L723) · [第 20 条 · 义务](行为规范001.lean#L727) · [第 21 条 · 并列两项任务](条文补录1101.lean#L221) · [第 23 条 · 规定要求核对](条文补录1401.lean#L169) · [第 24 条 · 义务](行为规范001.lean#L731) · [第 25 条 · 并列行为核对](条文补录2301.lean#L138) · [第 26 条 · 条件义务](条文补录401.lean#L613) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 29 条 · 根据实际情况办理](条文补录1801.lean#L168) · [第 30 条 · 组织活动](条文补录1701.lean#L155) · [第 32 条 · 加强工作](条文补录1701.lean#L168) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 35 条 · 直接负责事项](条文补录801.lean#L236) · [第 36 条 · 鼓励事项](条文补录1501.lean#L222) · [第 37 条 · 条件义务](条文补录401.lean#L626) · [第 38 条 · 会同办理](条文补录1201.lean#L377) · [第 39 条 · 义务](行为规范001.lean#L735) · [第 40 条 · 直接负责事项](条文补录801.lean#L251) · [第 41 条 · 分句条件义务](条文补录601.lean#L430) · [第 43 条 · 条件义务](条文补录401.lean#L639) · [第 45 条 · 义务](行为规范001.lean#L739) · [第 46 条 · 条件义务](条文补录401.lean#L652) · [第 47 条 · 义务](行为规范001.lean#L743) · [第 48 条 · 义务](行为规范001.lean#L747) · [第 50 条 · 义务](行为规范001.lean#L751) · [第 52 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 53 条 · 义务](行为规范001.lean#L755) · [第 56 条 · 法律法规转致](条文补录1001.lean#L286) · [第 57 条 · 罚款区间](数值规则.lean#L284) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 61 条 · 施行日](条文补录001.lean#L1422) |
| [南京市国土空间规划条例](原文/南京市国土空间规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d) | 64 | [第 2 条 · 地域和事项](条文补录301.lean#L750) · [第 4 条 · 普遍义务](条文补录701.lean#L118) · [第 5 条 · 义务](行为规范001.lean#L762) · [第 6 条 · 职责分工事项](条文补录801.lean#L266) · [第 9 条 · 并列两项任务](条文补录1101.lean#L234) · [第 10 条 · 及时办理](条文补录1201.lean#L390) · [第 13 条 · 分项义务](条文补录301.lean#L767) · [第 14 条 · 组织实施主体](条文补录2201.lean#L129) · [第 15 条 · 分项义务](条文补录301.lean#L788) · [第 16 条 · 并列义务](条文补录401.lean#L665) · [第 17 条 · 阶段禁止](条文补录501.lean#L249) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 20 条 · 分项义务](条文补录301.lean#L806) · [第 21 条 · 条件义务](条文补录401.lean#L678) · [第 24 条 · 会同办理](条文补录1201.lean#L403) · [第 26 条 · 分句条件义务](条文补录601.lean#L443) · [第 28 条 · 义务](行为规范001.lean#L766) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 32 条 · 制定编制主体](条文补录2201.lean#L142) · [第 37 条 · 义务](行为规范001.lean#L770) · [第 40 条 · 并列行为核对](条文补录2301.lean#L152) · [第 41 条 · 分句条件义务](条文补录601.lean#L456) · [第 45 条 · 阶段义务](条文补录501.lean#L262) · [第 46 条 · 条件许可行为](条文补录901.lean#L298) · [第 47 条 · 条件义务](条文补录401.lean#L691) · [第 48 条 · 周期办理](条文补录1201.lean#L416) · [第 50 条 · 数量下限](条文补录101.lean#L493) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 53 条 · 条件许可行为](条文补录901.lean#L311) · [第 54 条 · 义务与禁止](条文补录601.lean#L469) · [第 55 条 · 义务](行为规范001.lean#L774) · [第 57 条 · 法律法规转致](条文补录1001.lean#L312) · [第 59 条 · 条件许可行为](条文补录901.lean#L324) · [第 60 条 · 任一情形](条文补录001.lean#L1435) · [第 62 条 · 倍数罚款](条文补录101.lean#L507) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L325) |
| [南京市国家公祭保障条例](原文/南京市国家公祭保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7) | 45 | [第 5 条 · 义务](行为规范001.lean#L781) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 11 条 · 普遍禁止](条文补录701.lean#L131) · [第 12 条 · 分项义务](条文补录301.lean#L825) · [第 16 条 · 阶段义务](条文补录501.lean#L275) · [第 19 条 · 义务](行为规范001.lean#L785) · [第 20 条 · 规划方案核对](条文补录1401.lean#L182) · [第 21 条 · 禁止行为](条文补录001.lean#L1451) · [第 22 条 · 义务](行为规范001.lean#L789) · [第 27 条 · 条件义务](条文补录401.lean#L704) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 32 条 · 义务](行为规范001.lean#L793) · [第 34 条 · 义务](行为规范001.lean#L797) · [第 36 条 · 分项义务](条文补录301.lean#L843) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 42 条 · 条件义务](条文补录401.lean#L717) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L364) |
| [南京市地下文物保护条例](原文/南京市地下文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289) | 38 | [第 4 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 6 条 · 义务](行为规范001.lean#L804) · [第 7 条 · 列举情形之一](条文补录301.lean#L864) · [第 9 条 · 条件义务](条文补录401.lean#L730) · [第 10 条 · 条件义务](条文补录401.lean#L743) · [第 13 条 · 分项义务](条文补录301.lean#L885) · [第 15 条 · 分句条件义务](条文补录601.lean#L482) · [第 16 条 · 组织实施主体](条文补录2201.lean#L155) · [第 17 条 · 并列行为核对](条文补录2301.lean#L166) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L233) · [第 19 条 · 日数余量](条文补录001.lean#L1468) · [第 21 条 · 阶段义务](条文补录501.lean#L288) · [第 22 条 · 日数余量](条文补录001.lean#L1482) · [第 23 条 · 条件许可行为](条文补录901.lean#L337) · [第 24 条 · 条件义务](条文补录401.lean#L756) · [第 25 条 · 工作日数余量](条文补录001.lean#L1497) · [第 26 条 · 并列行为核对](条文补录2301.lean#L180) · [第 28 条 · 义务](行为规范001.lean#L808) · [第 29 条 · 清单义务适用](条文补录2001.lean#L83) · [第 30 条 · 义务](行为规范001.lean#L812) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 32 条 · 任一情形](条文补录001.lean#L1510) · [第 33 条 · 罚款区间](数值规则.lean#L297) · [第 34 条 · 罚款区间](条文补录001.lean#L1529) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L377) |
| [南京市地名管理条例](原文/南京市地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L906) · [第 6 条 · 分项义务](条文补录301.lean#L922) · [第 8 条 · 批准或同意等前提](条文补录501.lean#L301) · [第 10 条 · 分项义务](条文补录301.lean#L945) · [第 11 条 · 日数余量](条文补录001.lean#L1542) · [第 12 条 · 日数余量](条文补录001.lean#L1561) · [第 14 条 · 日数余量](条文补录001.lean#L1577) · [第 15 条 · 阶段义务](条文补录501.lean#L314) · [第 16 条 · 期限余量](数值规则.lean#L310) · [第 18 条 · 制定编制主体](条文补录2201.lean#L168) · [第 23 条 · 规定要求核对](条文补录1401.lean#L195) · [第 24 条 · 并列义务](条文补录401.lean#L769) · [第 25 条 · 日数余量](条文补录001.lean#L1591) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L495) · [第 27 条 · 条件义务](条文补录401.lean#L782) · [第 28 条 · 任一情形](条文补录001.lean#L1606) · [第 29 条 · 义务](行为规范001.lean#L819) · [第 30 条 · 义务](行为规范001.lean#L823) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 35 条 · 组织实施主体](条文补录2201.lean#L181) · [第 36 条 · 分句条件义务](条文补录601.lean#L508) · [第 40 条 · 罚款区间](条文补录001.lean#L1623) · [第 43 条 · 罚款区间](条文补录001.lean#L1636) |
| [南京市城乡居民最低生活保障条例](原文/南京市城乡居民最低生活保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885a51d3d77) | 36 | [第 5 条 · 职责分工事项](条文补录801.lean#L281) · [第 6 条 · 义务](行为规范001.lean#L830) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 12 条 · 制定编制主体](条文补录2201.lean#L194) · [第 17 条 · 分句条件义务](条文补录601.lean#L521) · [第 18 条 · 并列行为核对](条文补录2301.lean#L194) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 21 条 · 期限余量](数值规则.lean#L323) · [第 23 条 · 如实提供](条文补录1201.lean#L429) · [第 24 条 · 义务](行为规范001.lean#L834) · [第 25 条 · 条件下的义务与禁止](条文补录601.lean#L547) · [第 27 条 · 书面方式](条文补录1201.lean#L442) · [第 28 条 · 义务](行为规范001.lean#L838) · [第 29 条 · 义务](行为规范001.lean#L842) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 32 条 · 罚款上限](条文补录101.lean#L524) · [第 33 条 · 倍数罚款](条文补录101.lean#L535) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 35 条 · 条件许可行为](条文补录901.lean#L350) |
| [南京市城市数字治理若干规定](原文/南京市城市数字治理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475) | 27 | [第 3 条 · 义务](行为规范001.lean#L849) · [第 4 条 · 义务](行为规范001.lean#L853) · [第 6 条 · 义务](行为规范001.lean#L857) · [第 8 条 · 义务](行为规范001.lean#L861) · [第 10 条 · 义务](行为规范001.lean#L865) · [第 11 条 · 义务](行为规范001.lean#L869) · [第 12 条 · 义务](行为规范001.lean#L873) · [第 13 条 · 如实提供](条文补录1201.lean#L455) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 18 条 · 义务](行为规范001.lean#L877) · [第 19 条 · 办理程度核对](条文补录2501.lean#L156) · [第 20 条 · 义务](行为规范001.lean#L881) · [第 23 条 · 义务](行为规范001.lean#L885) · [第 24 条 · 并列两项任务](条文补录1101.lean#L247) · [第 27 条 · 施行日](条文补录001.lean#L1650) |
| [南京市城市治理条例](原文/南京市城市治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9) | 86 | [第 3 条 · 并列义务](条文补录401.lean#L795) · [第 5 条 · 健全或完善事项](条文补录1601.lean#L363) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 10 条 · 比例下限](条文补录101.lean#L549) · [第 11 条 · 分项义务](条文补录301.lean#L965) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 14 条 · 许可条件与方式](条文补录2101.lean#L103) · [第 15 条 · 义务](行为规范001.lean#L892) · [第 19 条 · 义务](行为规范001.lean#L896) · [第 20 条 · 各级职责](条文补录701.lean#L144) · [第 21 条 · 并列两项任务](条文补录1101.lean#L260) · [第 22 条 · 分句条件义务](条文补录601.lean#L560) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 24 条 · 立即办理](条文补录1201.lean#L468) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 27 条 · 条件义务](条文补录401.lean#L808) · [第 29 条 · 任一情形](条文补录001.lean#L1663) · [第 31 条 · 罚款区间](条文补录001.lean#L1682) · [第 32 条 · 组织实施主体](条文补录2201.lean#L207) · [第 33 条 · 阶段义务](条文补录501.lean#L327) · [第 34 条 · 阶段义务](条文补录501.lean#L340) · [第 35 条 · 分项禁止](条文补录301.lean#L984) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 37 条 · 办理管理主体](条文补录2201.lean#L220) · [第 38 条 · 行动优先性核对](条文补录2501.lean#L169) · [第 39 条 · 罚款区间](条文补录001.lean#L1701) · [第 41 条 · 义务](行为规范001.lean#L900) · [第 42 条 · 罚款区间](条文补录001.lean#L1719) · [第 43 条 · 义务](行为规范001.lean#L904) · [第 45 条 · 鼓励事项](条文补录1501.lean#L250) · [第 46 条 · 义务](行为规范001.lean#L908) · [第 47 条 · 罚款区间](条文补录001.lean#L1737) · [第 48 条 · 规划方案核对](条文补录1401.lean#L208) · [第 49 条 · 任一情形](条文补录001.lean#L1753) · [第 50 条 · 条件义务](条文补录401.lean#L821) · [第 51 条 · 标准规范核对](条文补录1401.lean#L221) · [第 52 条 · 擅自行为限制](条文补录1301.lean#L286) · [第 53 条 · 罚款区间](条文补录001.lean#L1773) · [第 54 条 · 义务](行为规范001.lean#L912) · [第 55 条 · 阶段禁止](条文补录501.lean#L353) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 57 条 · 义务](行为规范001.lean#L916) · [第 58 条 · 罚款区间](条文补录001.lean#L1793) · [第 60 条 · 条件义务](条文补录401.lean#L834) · [第 62 条 · 建立与健全事项](条文补录1601.lean#L402) · [第 63 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 64 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 66 条 · 工作日数余量](条文补录001.lean#L1807) · [第 67 条 · 分句条件义务](条文补录601.lean#L586) · [第 68 条 · 列举情形之一](条文补录301.lean#L1008) · [第 69 条 · 条件下的义务与禁止](条文补录601.lean#L599) · [第 70 条 · 期限余量](数值规则.lean#L337) · [第 73 条 · 条件义务](条文补录401.lean#L847) · [第 74 条 · 日数余量](条文补录001.lean#L1821) · [第 75 条 · 义务](行为规范001.lean#L920) · [第 76 条 · 义务](行为规范001.lean#L924) · [第 77 条 · 条件义务](条文补录401.lean#L860) · [第 78 条 · 并列行为核对](条文补录2301.lean#L208) · [第 79 条 · 义务](行为规范001.lean#L928) · [第 80 条 · 义务](行为规范001.lean#L932) · [第 81 条 · 条件权利行使](条文补录901.lean#L363) |
| [南京市城市绿化条例](原文/南京市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e) | 59 | [第 3 条 · 职责分工事项](条文补录801.lean#L296) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 5 条 · 办理程度核对](条文补录2501.lean#L182) · [第 6 条 · 并列义务](条文补录401.lean#L873) · [第 7 条 · 加强工作](条文补录1701.lean#L181) · [第 8 条 · 主体权利行使](条文补录901.lean#L376) · [第 10 条 · 义务](行为规范001.lean#L939) · [第 11 条 · 比例下限](条文补录101.lean#L564) · [第 13 条 · 阶段义务](条文补录501.lean#L366) · [第 14 条 · 规定要求核对](条文补录1401.lean#L234) · [第 15 条 · 条件下的义务与禁止](条文补录601.lean#L612) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L625) · [第 18 条 · 阶段义务](条文补录501.lean#L379) · [第 19 条 · 条件义务](条文补录401.lean#L886) · [第 20 条 · 分句条件义务](条文补录601.lean#L638) · [第 21 条 · 条件义务](条文补录401.lean#L899) · [第 22 条 · 条件义务](条文补录401.lean#L912) · [第 24 条 · 两项禁止](条文补录601.lean#L651) · [第 26 条 · 日数余量](条文补录001.lean#L1836) · [第 27 条 · 日数余量](条文补录001.lean#L1857) · [第 28 条 · 禁止](行为规范001.lean#L943) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 30 条 · 并列行为核对](条文补录2301.lean#L222) · [第 33 条 · 日数余量](条文补录001.lean#L1871) · [第 35 条 · 条件义务](条文补录401.lean#L925) · [第 37 条 · 制定编制主体](条文补录2201.lean#L233) · [第 39 条 · 加强工作](条文补录1701.lean#L194) · [第 41 条 · 义务](行为规范001.lean#L947) · [第 42 条 · 义务](行为规范001.lean#L951) · [第 43 条 · 义务](行为规范001.lean#L955) · [第 44 条 · 期限余量](数值规则.lean#L351) · [第 45 条 · 义务与禁止](条文补录601.lean#L664) · [第 46 条 · 罚款区间](条文补录001.lean#L1892) · [第 47 条 · 罚款区间](条文补录001.lean#L1906) · [第 48 条 · 罚款区间](条文补录001.lean#L1920) · [第 49 条 · 罚款区间](条文补录001.lean#L1936) · [第 50 条 · 罚款区间](条文补录001.lean#L1949) · [第 51 条 · 罚款区间](条文补录001.lean#L1962) · [第 52 条 · 罚款区间](条文补录001.lean#L1977) · [第 53 条 · 倍数罚款](条文补录101.lean#L587) · [第 54 条 · 罚款区间](条文补录001.lean#L1990) · [第 55 条 · 倍数罚款](条文补录101.lean#L601) |
| [南京市城市道路设施管理条例](原文/南京市城市道路设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456) | 37 | [第 3 条 · 职责分工事项](条文补录801.lean#L311) · [第 4 条 · 办理程度核对](条文补录2501.lean#L195) · [第 6 条 · 禁止](行为规范001.lean#L962) · [第 10 条 · 制定编制主体](条文补录2201.lean#L246) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 12 条 · 及时办理](条文补录1201.lean#L481) · [第 13 条 · 禁止](行为规范001.lean#L966) · [第 19 条 · 义务与禁止](条文补录601.lean#L677) · [第 20 条 · 日数余量](条文补录001.lean#L2003) · [第 22 条 · 义务](行为规范001.lean#L970) · [第 23 条 · 分项禁止](条文补录301.lean#L1029) · [第 26 条 · 并列行为核对](条文补录2301.lean#L236) · [第 28 条 · 罚款区间](条文补录001.lean#L2022) · [第 29 条 · 罚款区间](数值规则.lean#L370) · [第 31 条 · 罚款区间](条文补录001.lean#L2035) · [第 32 条 · 罚款上限](条文补录101.lean#L615) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L429) |
| [南京市大气污染防治条例](原文/南京市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6) | 60 | [第 5 条 · 职责分工事项](条文补录801.lean#L326) · [第 6 条 · 义务](行为规范001.lean#L977) · [第 7 条 · 义务](行为规范001.lean#L981) · [第 9 条 · 主体权利行使](条文补录901.lean#L389) · [第 10 条 · 义务](行为规范001.lean#L985) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 14 条 · 阶段义务](条文补录501.lean#L392) · [第 17 条 · 条件许可行为](条文补录901.lean#L402) · [第 18 条 · 分句条件禁止](条文补录601.lean#L690) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L494) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 21 条 · 公示公开要求](条文补录2401.lean#L167) · [第 22 条 · 列举情形之一](条文补录301.lean#L1049) · [第 23 条 · 义务](行为规范001.lean#L989) · [第 25 条 · 义务](行为规范001.lean#L993) · [第 26 条 · 禁止行为](条文补录001.lean#L2048) · [第 27 条 · 义务](行为规范001.lean#L997) · [第 28 条 · 鼓励事项](条文补录1501.lean#L264) · [第 29 条 · 分句条件义务](条文补录601.lean#L716) · [第 30 条 · 分句条件义务](条文补录601.lean#L729) · [第 31 条 · 分句条件义务](条文补录601.lean#L742) · [第 32 条 · 分句条件义务](条文补录601.lean#L755) · [第 34 条 · 主体许可行为](条文补录901.lean#L415) · [第 35 条 · 分句条件义务](条文补录601.lean#L768) · [第 36 条 · 主体权利行使](条文补录901.lean#L428) · [第 38 条 · 制定编制主体](条文补录2201.lean#L259) · [第 39 条 · 义务](行为规范001.lean#L1001) · [第 40 条 · 分句条件义务](条文补录601.lean#L781) · [第 41 条 · 义务](行为规范001.lean#L1005) · [第 43 条 · 并列三项任务](条文补录1101.lean#L273) · [第 44 条 · 加强工作](条文补录1701.lean#L207) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 46 条 · 分项义务](条文补录301.lean#L1068) · [第 47 条 · 义务](行为规范001.lean#L1009) · [第 48 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 50 条 · 制定文件](条文补录1601.lean#L428) · [第 53 条 · 并列两项任务](条文补录1101.lean#L286) · [第 54 条 · 罚款区间](条文补录001.lean#L2064) · [第 55 条 · 罚款区间](数值规则.lean#L383) · [第 56 条 · 罚款区间](条文补录001.lean#L2077) · [第 57 条 · 罚款区间](条文补录001.lean#L2093) |
| [南京市夫子庙秦淮风光带风景名胜区条例](原文/南京市夫子庙秦淮风光带风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a) | 64 | [第 4 条 · 义务](行为规范001.lean#L1016) · [第 5 条 · 分项义务](条文补录301.lean#L1086) · [第 6 条 · 职责分工事项](条文补录801.lean#L341) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L221) · [第 10 条 · 并列行为核对](条文补录2301.lean#L250) · [第 11 条 · 义务](行为规范001.lean#L1020) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L794) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 16 条 · 并列两项任务](条文补录1101.lean#L299) · [第 17 条 · 分句条件义务](条文补录601.lean#L807) · [第 18 条 · 义务](行为规范001.lean#L1024) · [第 19 条 · 清单义务适用](条文补录2001.lean#L97) · [第 20 条 · 义务](行为规范001.lean#L1028) · [第 21 条 · 义务](行为规范001.lean#L1032) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L247) · [第 28 条 · 加强工作](条文补录1701.lean#L220) · [第 29 条 · 义务](行为规范001.lean#L1036) · [第 30 条 · 义务](行为规范001.lean#L1040) · [第 31 条 · 条件义务](条文补录401.lean#L938) · [第 33 条 · 会同办理](条文补录1201.lean#L507) · [第 34 条 · 义务](行为规范001.lean#L1044) · [第 35 条 · 标准规范核对](条文补录1401.lean#L247) · [第 36 条 · 义务](行为规范001.lean#L1048) · [第 37 条 · 义务](行为规范001.lean#L1052) · [第 38 条 · 条件义务](条文补录401.lean#L951) · [第 39 条 · 义务](行为规范001.lean#L1056) · [第 41 条 · 义务](行为规范001.lean#L1060) · [第 42 条 · 期限余量](数值规则.lean#L396) · [第 43 条 · 条件义务](条文补录401.lean#L964) · [第 44 条 · 根据实际情况办理](条文补录1801.lean#L285) · [第 45 条 · 义务](行为规范001.lean#L1064) · [第 47 条 · 规定要求核对](条文补录1401.lean#L260) · [第 48 条 · 分句条件义务](条文补录601.lean#L820) · [第 49 条 · 标准规范核对](条文补录1401.lean#L273) · [第 51 条 · 开展活动](条文补录1701.lean#L233) · [第 52 条 · 禁止行为](条文补录001.lean#L2106) · [第 53 条 · 规定要求核对](条文补录1401.lean#L286) · [第 54 条 · 禁止行为](条文补录001.lean#L2126) · [第 57 条 · 罚款区间](条文补录001.lean#L2147) · [第 58 条 · 罚款区间](条文补录001.lean#L2160) · [第 59 条 · 罚款区间](条文补录001.lean#L2175) · [第 60 条 · 罚款区间](条文补录001.lean#L2189) · [第 62 条 · 罚款区间](条文补录001.lean#L2202) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L442) |
| [南京市奖励和保护见义勇为人员条例](原文/南京市奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f) | 47 | [第 5 条 · 并列义务](条文补录401.lean#L977) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 7 条 · 及时办理](条文补录1201.lean#L520) · [第 8 条 · 并列两项任务](条文补录1101.lean#L312) · [第 9 条 · 条件义务](条文补录401.lean#L990) · [第 10 条 · 阶段义务](条文补录501.lean#L405) · [第 11 条 · 及时办理](条文补录1201.lean#L533) · [第 12 条 · 任一情形](条文补录001.lean#L2215) · [第 13 条 · 日数余量](条文补录001.lean#L2233) · [第 14 条 · 期限余量](数值规则.lean#L415) · [第 15 条 · 条件许可行为](条文补录901.lean#L441) · [第 16 条 · 及时办理](条文补录1201.lean#L546) · [第 19 条 · 周期办理](条文补录1201.lean#L559) · [第 20 条 · 义务](行为规范001.lean#L1071) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L572) · [第 23 条 · 及时办理](条文补录1201.lean#L585) · [第 24 条 · 分句条件义务](条文补录601.lean#L833) · [第 27 条 · 分句条件义务](条文补录601.lean#L846) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 31 条 · 义务](行为规范001.lean#L1075) · [第 33 条 · 条件义务](条文补录401.lean#L1003) · [第 34 条 · 条件义务](条文补录401.lean#L1016) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L454) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L455) |
| [南京市妇女权益保障条例](原文/南京市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1) | 55 | [第 3 条 · 职责分工事项](条文补录801.lean#L356) · [第 6 条 · 义务](行为规范001.lean#L1082) · [第 8 条 · 开展活动](条文补录1701.lean#L246) · [第 9 条 · 并列义务](条文补录401.lean#L1029) · [第 11 条 · 村居委员会职责](条文补录701.lean#L157) · [第 14 条 · 分句条件义务](条文补录601.lean#L859) · [第 15 条 · 条件许可行为](条文补录901.lean#L454) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 17 条 · 并列义务](条文补录401.lean#L1042) · [第 20 条 · 及时办理](条文补录1201.lean#L598) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 26 条 · 并列两项任务](条文补录1101.lean#L325) · [第 29 条 · 条件义务](条文补录401.lean#L1055) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 34 条 · 鼓励事项](条文补录1501.lean#L278) · [第 40 条 · 鼓励事项](条文补录1501.lean#L292) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 48 条 · 条件下的两项义务](条文补录601.lean#L872) · [第 49 条 · 条件义务](条文补录401.lean#L1068) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 55 条 · 施行日](条文补录001.lean#L2247) |
| [南京市旅游条例](原文/南京市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38) | 64 | [第 2 条 · 地域和事项](条文补录301.lean#L1502) · [第 4 条 · 加强工作](条文补录1701.lean#L376) · [第 5 条 · 直接负责事项](条文补录801.lean#L416) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 7 条 · 义务](行为规范002.lean#L174) · [第 8 条 · 义务](行为规范002.lean#L178) · [第 9 条 · 义务](行为规范002.lean#L182) · [第 11 条 · 政策表述与资格](条文补录1901.lean#L615) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 14 条 · 会同办理](条文补录1201.lean#L819) · [第 15 条 · 阶段义务](条文补录501.lean#L535) · [第 16 条 · 并列两项任务](条文补录1101.lean#L507) · [第 17 条 · 义务](行为规范002.lean#L186) · [第 18 条 · 并列三项任务](条文补录1101.lean#L520) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 20 条 · 义务](行为规范002.lean#L190) · [第 22 条 · 义务](行为规范002.lean#L194) · [第 23 条 · 分句条件义务](条文补录601.lean#L1067) · [第 24 条 · 义务](行为规范002.lean#L198) · [第 25 条 · 禁止行为](条文补录002.lean#L180) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 27 条 · 义务](行为规范002.lean#L202) · [第 28 条 · 分句条件义务](条文补录601.lean#L1080) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L832) · [第 31 条 · 会同办理](条文补录1201.lean#L845) · [第 33 条 · 义务](行为规范002.lean#L206) · [第 34 条 · 及时办理](条文补录1201.lean#L858) · [第 35 条 · 数量下限](条文补录101.lean#L687) · [第 36 条 · 普遍禁止](条文补录701.lean#L183) · [第 37 条 · 立即办理](条文补录1201.lean#L871) · [第 39 条 · 并列原则核对](条文补录1401.lean#L364) · [第 40 条 · 鼓励与支持事项](条文补录1501.lean#L418) · [第 42 条 · 义务](行为规范002.lean#L210) · [第 43 条 · 义务](行为规范002.lean#L214) · [第 44 条 · 义务](行为规范002.lean#L218) · [第 45 条 · 阶段义务](条文补录501.lean#L548) · [第 51 条 · 义务](行为规范002.lean#L222) · [第 52 条 · 任一情形](条文补录002.lean#L202) · [第 53 条 · 任一情形](条文补录002.lean#L219) · [第 54 条 · 行动合法性核对](条文补录2501.lean#L364) · [第 55 条 · 工作日数余量](条文补录002.lean#L241) · [第 56 条 · 并列两项任务](条文补录1101.lean#L533) · [第 57 条 · 工作日数余量](条文补录002.lean#L261) · [第 60 条 · 罚款区间](数值规则.lean#L547) · [第 61 条 · 罚款区间](条文补录002.lean#L275) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L611) |
| [南京市未成年人保护条例](原文/南京市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0) | 67 | [第 2 条 · 未满周岁](条文补录101.lean#L699) · [第 3 条 · 办理程度核对](条文补录2501.lean#L377) · [第 6 条 · 并列两项任务](条文补录1101.lean#L546) · [第 10 条 · 分项义务](条文补录301.lean#L1518) · [第 11 条 · 工作日数余量](条文补录002.lean#L288) · [第 14 条 · 义务](行为规范002.lean#L229) · [第 15 条 · 阶段义务](条文补录501.lean#L561) · [第 16 条 · 加强工作](条文补录1701.lean#L389) · [第 17 条 · 阶段义务](条文补录501.lean#L574) · [第 20 条 · 未满周岁](条文补录101.lean#L710) · [第 21 条 · 条件义务](条文补录401.lean#L1341) · [第 24 条 · 未满周岁](条文补录101.lean#L726) · [第 25 条 · 义务](行为规范002.lean#L233) · [第 26 条 · 禁止行为](条文补录002.lean#L302) · [第 27 条 · 义务](行为规范002.lean#L237) · [第 28 条 · 义务](行为规范002.lean#L241) · [第 29 条 · 义务](行为规范002.lean#L245) · [第 30 条 · 义务](行为规范002.lean#L249) · [第 31 条 · 义务](行为规范002.lean#L253) · [第 32 条 · 义务](行为规范002.lean#L257) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 35 条 · 义务](行为规范002.lean#L261) · [第 36 条 · 禁止](行为规范002.lean#L265) · [第 37 条 · 立即办理](条文补录1201.lean#L884) · [第 42 条 · 并列行为核对](条文补录2301.lean#L348) · [第 43 条 · 条件义务](条文补录401.lean#L1354) · [第 44 条 · 条件义务](条文补录401.lean#L1367) · [第 45 条 · 条件义务](条文补录401.lean#L1380) · [第 46 条 · 条件权利行使](条文补录901.lean#L545) · [第 47 条 · 义务](行为规范002.lean#L269) · [第 50 条 · 期限余量](数值规则.lean#L560) · [第 52 条 · 任一情形](条文补录002.lean#L322) · [第 53 条 · 条件禁止](条文补录401.lean#L1393) · [第 54 条 · 条件义务](条文补录401.lean#L1406) · [第 55 条 · 未满周岁](条文补录101.lean#L737) · [第 56 条 · 条件义务](条文补录401.lean#L1419) · [第 57 条 · 未满周岁](条文补录101.lean#L749) · [第 58 条 · 条件下的义务与禁止](条文补录601.lean#L1093) · [第 59 条 · 义务](行为规范002.lean#L273) · [第 60 条 · 分句条件义务](条文补录601.lean#L1106) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L650) |
| [南京市档案条例](原文/南京市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4) | 31 | [第 4 条 · 义务](行为规范002.lean#L280) · [第 5 条 · 加强工作](条文补录1701.lean#L402) · [第 8 条 · 义务](行为规范002.lean#L284) · [第 9 条 · 日数余量](条文补录002.lean#L338) · [第 10 条 · 及时办理](条文补录1201.lean#L897) · [第 11 条 · 日数余量](条文补录002.lean#L352) · [第 12 条 · 并列行为核对](条文补录2301.lean#L362) · [第 13 条 · 日数余量](条文补录002.lean#L365) · [第 14 条 · 并列三项任务](条文补录1101.lean#L559) · [第 15 条 · 报告报送要求](条文补录2401.lean#L180) · [第 18 条 · 期限余量](数值规则.lean#L575) · [第 19 条 · 阶段义务](条文补录501.lean#L587) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 23 条 · 各级职责](条文补录701.lean#L196) · [第 25 条 · 分句条件禁止](条文补录601.lean#L1119) · [第 27 条 · 罚款区间](条文补录002.lean#L378) · [第 28 条 · 法律法规转致](条文补录1001.lean#L663) · [第 29 条 · 义务](行为规范002.lean#L288) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L676) |
| [南京市森林消防条例](原文/南京市森林消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e456512358) | 28 | [第 2 条 · 地域和事项](条文补录301.lean#L1539) · [第 3 条 · 各级职责](条文补录701.lean#L209) · [第 4 条 · 义务](行为规范002.lean#L295) · [第 7 条 · 分项义务](条文补录301.lean#L1555) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 11 条 · 义务](行为规范002.lean#L299) · [第 12 条 · 分项义务](条文补录301.lean#L1578) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 15 条 · 日数余量](条文补录002.lean#L391) · [第 16 条 · 无偿办理](条文补录1201.lean#L910) · [第 19 条 · 禁止](行为规范002.lean#L303) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L1132) · [第 24 条 · 及时办理](条文补录1201.lean#L923) · [第 25 条 · 任一情形](条文补录002.lean#L411) · [第 26 条 · 罚款区间](数值规则.lean#L588) |
| [南京市残疾人保障条例](原文/南京市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8) | 59 | [第 2 条 · 地域和事项](条文补录301.lean#L1598) · [第 3 条 · 两项禁止](条文补录601.lean#L1145) · [第 4 条 · 村居委员会职责](条文补录701.lean#L222) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L390) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L623) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L936) · [第 15 条 · 未满周岁](条文补录101.lean#L761) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L636) · [第 17 条 · 结合特定情况办理](条文补录1801.lean#L389) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L432) · [第 24 条 · 加强工作](条文补录1701.lean#L415) · [第 26 条 · 办理管理主体](条文补录2201.lean#L311) · [第 27 条 · 逐年办理](条文补录1201.lean#L949) · [第 29 条 · 鼓励事项](条文补录1501.lean#L446) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L460) · [第 31 条 · 义务](行为规范002.lean#L310) · [第 32 条 · 义务与禁止](条文补录601.lean#L1158) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L649) · [第 36 条 · 条件许可行为](条文补录901.lean#L558) · [第 38 条 · 并列三项任务](条文补录1101.lean#L572) · [第 39 条 · 鼓励事项](条文补录1501.lean#L474) · [第 41 条 · 清单权利适用](条文补录2001.lean#L153) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 45 条 · 并列义务](条文补录401.lean#L1432) · [第 48 条 · 禁止](行为规范002.lean#L314) · [第 49 条 · 并列义务](条文补录401.lean#L1445) · [第 50 条 · 并列行为核对](条文补录2301.lean#L376) · [第 51 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 53 条 · 法律法规转致](条文补录1001.lean#L689) · [第 55 条 · 罚款区间](数值规则.lean#L605) · [第 56 条 · 罚款区间](条文补录002.lean#L430) |
| [南京市民用建筑节能条例](原文/南京市民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7) | 51 | [第 2 条 · 地域和事项](条文补录301.lean#L1614) · [第 3 条 · 直接负责事项](条文补录801.lean#L431) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L688) · [第 5 条 · 并列义务](条文补录401.lean#L1458) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 7 条 · 义务](行为规范002.lean#L321) · [第 8 条 · 义务](行为规范002.lean#L325) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L1171) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 15 条 · 鼓励事项](条文补录1501.lean#L488) · [第 17 条 · 标准规范核对](条文补录1401.lean#L377) · [第 20 条 · 期限余量](数值规则.lean#L619) · [第 21 条 · 义务](行为规范002.lean#L329) · [第 22 条 · 义务](行为规范002.lean#L333) · [第 23 条 · 义务](行为规范002.lean#L337) · [第 24 条 · 义务](行为规范002.lean#L341) · [第 25 条 · 义务](行为规范002.lean#L345) · [第 26 条 · 条件禁止](条文补录401.lean#L1471) · [第 29 条 · 组织实施主体](条文补录2201.lean#L324) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 32 条 · 条件义务](条文补录401.lean#L1484) · [第 38 条 · 义务](行为规范002.lean#L349) · [第 39 条 · 义务](行为规范002.lean#L353) · [第 40 条 · 义务](行为规范002.lean#L357) · [第 41 条 · 并列三项任务](条文补录1101.lean#L585) · [第 42 条 · 义务](行为规范002.lean#L361) · [第 44 条 · 义务](行为规范002.lean#L365) · [第 45 条 · 罚款区间](条文补录002.lean#L444) · [第 46 条 · 罚款区间](条文补录002.lean#L457) · [第 47 条 · 罚款区间](条文补录002.lean#L470) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L702) |
| [南京市水库保护条例](原文/南京市水库保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134) | 48 | [第 4 条 · 并列五项任务](条文补录1101.lean#L598) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 7 条 · 决定审批主体](条文补录2201.lean#L337) · [第 8 条 · 规划方案核对](条文补录1401.lean#L390) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L701) · [第 10 条 · 普遍禁止](条文补录701.lean#L235) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 15 条 · 并列行为核对](条文补录2301.lean#L390) · [第 16 条 · 义务](行为规范002.lean#L372) · [第 17 条 · 义务](行为规范002.lean#L376) · [第 18 条 · 义务与禁止](条文补录601.lean#L1184) · [第 20 条 · 并列原则核对](条文补录1401.lean#L403) · [第 25 条 · 规划方案核对](条文补录1401.lean#L416) · [第 26 条 · 阶段义务](条文补录501.lean#L600) · [第 27 条 · 阶段义务](条文补录501.lean#L613) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 31 条 · 公示公开要求](条文补录2401.lean#L193) · [第 32 条 · 并列三项任务](条文补录1101.lean#L611) · [第 33 条 · 义务](行为规范002.lean#L380) · [第 34 条 · 义务](行为规范002.lean#L384) · [第 36 条 · 分项义务](条文补录301.lean#L1632) · [第 37 条 · 分项义务](条文补录301.lean#L1653) · [第 38 条 · 分项义务](条文补录301.lean#L1672) · [第 39 条 · 分句条件义务](条文补录601.lean#L1197) · [第 40 条 · 义务](行为规范002.lean#L388) · [第 41 条 · 义务](行为规范002.lean#L392) · [第 42 条 · 法律法规转致](条文补录1001.lean#L715) · [第 43 条 · 任一情形](条文补录002.lean#L483) · [第 44 条 · 罚款区间](数值规则.lean#L633) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 48 条 · 施行日](条文补录002.lean#L504) |
| [南京市水环境保护条例](原文/南京市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2) | 47 | [第 2 条 · 地域和事项](条文补录301.lean#L1692) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L714) · [第 5 条 · 直接负责事项](条文补录801.lean#L461) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 7 条 · 组织开展活动](条文补录1701.lean#L428) · [第 8 条 · 条件义务](条文补录401.lean#L1497) · [第 10 条 · 制定编制主体](条文补录2201.lean#L350) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L727) · [第 12 条 · 条件禁止](条文补录401.lean#L1510) · [第 16 条 · 并列三项任务](条文补录1101.lean#L624) · [第 17 条 · 阶段义务](条文补录501.lean#L626) · [第 20 条 · 条件义务](条文补录401.lean#L1523) · [第 22 条 · 义务](行为规范002.lean#L399) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 25 条 · 普遍禁止](条文补录701.lean#L248) · [第 26 条 · 条件义务](条文补录401.lean#L1536) · [第 27 条 · 分项禁止](条文补录301.lean#L1708) · [第 28 条 · 分项禁止](条文补录301.lean#L1729) · [第 31 条 · 义务](行为规范002.lean#L403) · [第 32 条 · 分句条件义务](条文补录601.lean#L1210) · [第 33 条 · 并列五项任务](条文补录1101.lean#L637) · [第 35 条 · 分句条件义务](条文补录601.lean#L1223) · [第 36 条 · 分项义务](条文补录301.lean#L1750) · [第 38 条 · 义务](行为规范002.lean#L407) · [第 39 条 · 数量下限](条文补录101.lean#L773) · [第 40 条 · 条件许可行为](条文补录901.lean#L571) · [第 41 条 · 义务](行为规范002.lean#L411) · [第 42 条 · 并列义务](条文补录401.lean#L1549) · [第 44 条 · 并列义务](条文补录401.lean#L1562) · [第 45 条 · 罚款区间](数值规则.lean#L646) |
| [南京市汤山旅游资源保护条例](原文/南京市汤山旅游资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7) | 45 | [第 2 条 · 制定编制主体](条文补录2201.lean#L363) · [第 3 条 · 并列原则核对](条文补录1401.lean#L429) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L740) · [第 5 条 · 分项义务](条文补录301.lean#L1770) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 7 条 · 义务](行为规范002.lean#L418) · [第 9 条 · 义务](行为规范002.lean#L422) · [第 10 条 · 规划方案核对](条文补录1401.lean#L442) · [第 11 条 · 组织活动](条文补录1701.lean#L441) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L1236) · [第 13 条 · 规划方案核对](条文补录1401.lean#L455) · [第 14 条 · 条件义务](条文补录401.lean#L1575) · [第 15 条 · 并列原则核对](条文补录1401.lean#L468) · [第 17 条 · 规划方案核对](条文补录1401.lean#L481) · [第 18 条 · 并列两项任务](条文补录1101.lean#L650) · [第 19 条 · 义务](行为规范002.lean#L426) · [第 20 条 · 义务](行为规范002.lean#L430) · [第 22 条 · 条件义务](条文补录401.lean#L1588) · [第 23 条 · 禁止行为](条文补录002.lean#L517) · [第 25 条 · 义务](行为规范002.lean#L434) · [第 27 条 · 义务](行为规范002.lean#L438) · [第 28 条 · 义务](行为规范002.lean#L442) · [第 29 条 · 加强工作](条文补录1701.lean#L454) · [第 31 条 · 义务](行为规范002.lean#L446) · [第 32 条 · 行动与明示依据核对](条文补录2501.lean#L403) · [第 33 条 · 条件义务](条文补录401.lean#L1601) · [第 36 条 · 分项禁止](条文补录301.lean#L1792) · [第 37 条 · 义务](行为规范002.lean#L450) · [第 38 条 · 任一情形](条文补录002.lean#L537) · [第 39 条 · 罚款区间](数值规则.lean#L660) · [第 40 条 · 罚款区间](条文补录002.lean#L552) · [第 42 条 · 倍数罚款](条文补录101.lean#L791) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L741) |
| [南京市流动人口服务管理条例](原文/南京市流动人口服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f) | 45 | [第 5 条 · 纳入或列入事项](条文补录1601.lean#L753) · [第 7 条 · 直接负责事项](条文补录801.lean#L476) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L766) · [第 10 条 · 日数余量](条文补录002.lean#L566) · [第 13 条 · 条件义务](条文补录401.lean#L1614) · [第 15 条 · 日数余量](条文补录002.lean#L580) · [第 16 条 · 期限余量](数值规则.lean#L675) · [第 17 条 · 日数余量](条文补录002.lean#L595) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 19 条 · 义务与禁止](条文补录601.lean#L1249) · [第 22 条 · 阶段义务](条文补录501.lean#L639) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 28 条 · 义务](行为规范002.lean#L457) · [第 32 条 · 义务](行为规范002.lean#L461) · [第 33 条 · 义务](行为规范002.lean#L465) · [第 34 条 · 义务](行为规范002.lean#L469) · [第 35 条 · 义务](行为规范002.lean#L473) · [第 36 条 · 义务](行为规范002.lean#L477) · [第 37 条 · 义务](行为规范002.lean#L481) · [第 38 条 · 义务](行为规范002.lean#L485) · [第 39 条 · 法律法规转致](条文补录1001.lean#L754) · [第 40 条 · 罚款区间](条文补录002.lean#L608) · [第 41 条 · 罚款区间](条文补录002.lean#L621) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L767) |
| [南京市消防条例](原文/南京市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc) | 76 | [第 6 条 · 并列三项任务](条文补录1101.lean#L663) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 18 条 · 规定要求核对](条文补录1401.lean#L494) · [第 19 条 · 并列两项任务](条文补录1101.lean#L676) · [第 20 条 · 普遍禁止](条文补录701.lean#L261) · [第 21 条 · 并列三项任务](条文补录1101.lean#L689) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L502) · [第 23 条 · 义务](行为规范002.lean#L492) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 25 条 · 阶段义务](条文补录501.lean#L652) · [第 27 条 · 分句条件义务](条文补录601.lean#L1262) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L779) · [第 29 条 · 条件义务](条文补录401.lean#L1627) · [第 31 条 · 规定要求核对](条文补录1401.lean#L507) · [第 33 条 · 条件下的义务与禁止](条文补录601.lean#L1275) · [第 34 条 · 会同办理](条文补录1201.lean#L962) · [第 36 条 · 规定要求核对](条文补录1401.lean#L520) · [第 42 条 · 清单义务适用](条文补录2001.lean#L167) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 44 条 · 周期办理](条文补录1201.lean#L975) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 49 条 · 村居委员会职责](条文补录701.lean#L274) · [第 51 条 · 列举情形之一](条文补录301.lean#L1815) · [第 52 条 · 擅自行为限制](条文补录1301.lean#L507) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 55 条 · 义务](行为规范002.lean#L496) · [第 56 条 · 并列义务](条文补录401.lean#L1640) · [第 57 条 · 阶段义务](条文补录501.lean#L665) · [第 58 条 · 并列三项任务](条文补录1101.lean#L702) · [第 60 条 · 义务](行为规范002.lean#L500) · [第 62 条 · 日数余量](条文补录002.lean#L634) · [第 63 条 · 期限余量](数值规则.lean#L688) · [第 64 条 · 义务](行为规范002.lean#L504) · [第 65 条 · 义务](行为规范002.lean#L508) · [第 66 条 · 条件义务](条文补录401.lean#L1653) · [第 67 条 · 并列四项任务](条文补录1101.lean#L715) · [第 68 条 · 依指定依据办理](条文补录1201.lean#L988) · [第 69 条 · 法律法规转致](条文补录1001.lean#L780) · [第 70 条 · 罚款区间](条文补录002.lean#L649) · [第 71 条 · 罚款区间](条文补录002.lean#L666) · [第 72 条 · 罚款区间](条文补录002.lean#L679) · [第 73 条 · 罚款区间](条文补录002.lean#L692) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 76 条 · 施行日](条文补录002.lean#L705) |
| [南京市渔业资源保护条例](原文/南京市渔业资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L1835) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L792) · [第 8 条 · 义务](行为规范002.lean#L515) · [第 9 条 · 条件禁止](条文补录401.lean#L1666) · [第 11 条 · 条件禁止](条文补录401.lean#L1679) · [第 12 条 · 义务](行为规范002.lean#L519) · [第 14 条 · 义务](行为规范002.lean#L523) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 16 条 · 义务](行为规范002.lean#L527) · [第 17 条 · 条件禁止](条文补录401.lean#L1692) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 19 条 · 公告发布主体](条文补录2201.lean#L376) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L416) · [第 21 条 · 条件义务](条文补录401.lean#L1705) · [第 26 条 · 分句条件义务](条文补录601.lean#L1288) · [第 28 条 · 禁止行为](条文补录002.lean#L718) · [第 29 条 · 分项义务](条文补录301.lean#L1851) · [第 30 条 · 直接负责事项](条文补录801.lean#L491) · [第 31 条 · 义务](行为规范002.lean#L531) · [第 32 条 · 分句条件义务](条文补录601.lean#L1301) · [第 35 条 · 罚款区间](数值规则.lean#L702) · [第 36 条 · 倍数罚款](条文补录101.lean#L805) |
| [南京市湿地保护条例](原文/南京市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b7224304648e6) | 47 | [第 5 条 · 直接负责事项](条文补录801.lean#L506) · [第 6 条 · 分项义务](条文补录301.lean#L1873) · [第 8 条 · 并列四项任务](条文补录1101.lean#L728) · [第 10 条 · 义务](行为规范002.lean#L538) · [第 11 条 · 分项义务](条文补录301.lean#L1896) · [第 12 条 · 义务与禁止](条文补录601.lean#L1314) · [第 14 条 · 义务](行为规范002.lean#L542) · [第 18 条 · 普遍禁止](条文补录701.lean#L287) · [第 20 条 · 工作日数余量](条文补录002.lean#L737) · [第 22 条 · 数量上限](条文补录101.lean#L820) · [第 23 条 · 义务](行为规范002.lean#L546) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 31 条 · 并列四项任务](条文补录1101.lean#L741) · [第 32 条 · 并列义务](条文补录401.lean#L1718) · [第 33 条 · 鼓励事项](条文补录1501.lean#L516) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L1327) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L805) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 39 条 · 并列义务](条文补录401.lean#L1731) · [第 41 条 · 义务](行为规范002.lean#L550) · [第 43 条 · 法律法规转致](条文补录1001.lean#L806) · [第 44 条 · 罚款区间](数值规则.lean#L715) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 47 条 · 施行日](条文补录002.lean#L751) |
| [南京市燃气管理条例](原文/南京市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098) | 52 | [第 3 条 · 并列原则核对](条文补录1401.lean#L533) · [第 5 条 · 会同办理](条文补录1201.lean#L1001) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L818) · [第 7 条 · 义务](行为规范002.lean#L557) · [第 8 条 · 义务](行为规范002.lean#L561) · [第 9 条 · 阶段义务](条文补录501.lean#L678) · [第 10 条 · 并列行为核对](条文补录2301.lean#L404) · [第 11 条 · 并列义务](条文补录401.lean#L1744) · [第 12 条 · 阶段义务](条文补录501.lean#L691) · [第 13 条 · 提前量](条文补录101.lean#L833) · [第 15 条 · 数量上限](条文补录101.lean#L845) · [第 16 条 · 分项义务](条文补录301.lean#L1916) · [第 17 条 · 分项义务](条文补录301.lean#L1935) · [第 18 条 · 任一情形](条文补录002.lean#L764) · [第 19 条 · 条件义务](条文补录401.lean#L1757) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L831) · [第 23 条 · 分项义务](条文补录301.lean#L1961) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L1340) · [第 26 条 · 分项义务](条文补录301.lean#L1982) · [第 27 条 · 加强工作](条文补录1701.lean#L467) · [第 30 条 · 期限余量](数值规则.lean#L728) · [第 31 条 · 工作日数余量](条文补录002.lean#L781) · [第 32 条 · 并列义务](条文补录401.lean#L1770) · [第 33 条 · 义务](行为规范002.lean#L565) · [第 34 条 · 条件下的义务与禁止](条文补录601.lean#L1353) · [第 35 条 · 义务](行为规范002.lean#L569) · [第 36 条 · 禁止](行为规范002.lean#L573) · [第 37 条 · 义务](行为规范002.lean#L577) · [第 39 条 · 条件义务](条文补录401.lean#L1783) · [第 40 条 · 直接负责事项](条文补录801.lean#L521) · [第 41 条 · 分项义务](条文补录301.lean#L2005) · [第 42 条 · 直接负责事项](条文补录801.lean#L536) · [第 43 条 · 行动与明示依据核对](条文补录2501.lean#L429) · [第 44 条 · 行动合法性核对](条文补录2501.lean#L442) · [第 45 条 · 法律法规转致](条文补录1001.lean#L832) · [第 46 条 · 罚款区间](条文补录002.lean#L796) · [第 47 条 · 罚款上限](条文补录101.lean#L864) · [第 48 条 · 罚款区间](条文补录002.lean#L815) · [第 49 条 · 罚款区间](条文补录002.lean#L832) · [第 50 条 · 罚款区间](条文补录002.lean#L845) · [第 51 条 · 罚款区间](条文补录002.lean#L858) · [第 52 条 · 施行日](条文补录002.lean#L871) |
| [南京市献血条例](原文/南京市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7) | 40 | [第 3 条 · 鼓励事项](条文补录1501.lean#L530) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L844) · [第 7 条 · 鼓励事项](条文补录1501.lean#L544) · [第 9 条 · 义务](行为规范002.lean#L584) · [第 10 条 · 直接负责事项](条文补录801.lean#L551) · [第 12 条 · 义务](行为规范002.lean#L588) · [第 14 条 · 义务](行为规范002.lean#L592) · [第 15 条 · 并列两项任务](条文补录1101.lean#L754) · [第 16 条 · 分项义务](条文补录302.lean#L14) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L857) · [第 24 条 · 阶段义务](条文补录501.lean#L704) · [第 25 条 · 义务](行为规范002.lean#L596) · [第 26 条 · 并列原则核对](条文补录1401.lean#L546) · [第 32 条 · 条件许可行为](条文补录901.lean#L584) · [第 35 条 · 罚款区间](数值规则.lean#L745) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L845) |
| [南京市玄武湖景区保护条例](原文/南京市玄武湖景区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac) | 40 | [第 4 条 · 纳入或列入事项](条文补录1601.lean#L870) · [第 5 条 · 职责分工事项](条文补录801.lean#L566) · [第 7 条 · 义务](行为规范002.lean#L603) · [第 9 条 · 条件义务](条文补录401.lean#L1796) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 12 条 · 并列行为核对](条文补录2301.lean#L418) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 16 条 · 义务](行为规范002.lean#L607) · [第 17 条 · 义务](行为规范002.lean#L611) · [第 18 条 · 义务](行为规范002.lean#L615) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 21 条 · 义务](行为规范002.lean#L619) · [第 23 条 · 规定要求核对](条文补录1401.lean#L559) · [第 24 条 · 禁止行为](条文补录002.lean#L884) · [第 25 条 · 分项义务](条文补录302.lean#L34) · [第 27 条 · 分项义务](条文补录302.lean#L56) · [第 28 条 · 义务](行为规范002.lean#L623) · [第 29 条 · 期限余量](数值规则.lean#L758) · [第 30 条 · 及时办理](条文补录1201.lean#L1014) · [第 32 条 · 义务](行为规范002.lean#L627) · [第 34 条 · 规划方案核对](条文补录1401.lean#L572) · [第 35 条 · 规定要求核对](条文补录1401.lean#L585) · [第 36 条 · 任一情形](条文补录002.lean#L904) · [第 38 条 · 司法机关追究分支](条文补录1001.lean#L858) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L871) |
| [南京市生活垃圾管理条例](原文/南京市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d) | 55 | [第 2 条 · 地域和事项](条文补录302.lean#L78) · [第 6 条 · 直接负责事项](条文补录801.lean#L581) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L455) · [第 8 条 · 主体权利行使](条文补录901.lean#L597) · [第 9 条 · 支持事项](条文补录1501.lean#L558) · [第 10 条 · 制定文件](条文补录1601.lean#L883) · [第 11 条 · 义务](行为规范002.lean#L634) · [第 13 条 · 义务](行为规范002.lean#L638) · [第 14 条 · 分句条件义务](条文补录601.lean#L1366) · [第 15 条 · 并列行为核对](条文补录2301.lean#L432) · [第 16 条 · 普遍禁止](条文补录701.lean#L300) · [第 17 条 · 并列三项任务](条文补录1101.lean#L767) · [第 18 条 · 规定要求核对](条文补录1401.lean#L598) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L1027) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 23 条 · 义务](行为规范002.lean#L642) · [第 24 条 · 义务](行为规范002.lean#L646) · [第 25 条 · 规定要求核对](条文补录1401.lean#L611) · [第 26 条 · 制定文件](条文补录1601.lean#L896) · [第 27 条 · 主体许可行为](条文补录901.lean#L610) · [第 30 条 · 条件义务](条文补录401.lean#L1809) · [第 31 条 · 并列两项任务](条文补录1101.lean#L780) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 35 条 · 条件义务](条文补录401.lean#L1822) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L493) · [第 37 条 · 数量上限](条文补录101.lean#L878) · [第 39 条 · 并列义务](条文补录402.lean#L15) · [第 41 条 · 周期办理](条文补录1201.lean#L1040) · [第 42 条 · 报告报送要求](条文补录2401.lean#L206) · [第 43 条 · 义务](行为规范002.lean#L650) · [第 46 条 · 法律法规转致](条文补录1001.lean#L884) · [第 47 条 · 罚款区间](条文补录002.lean#L923) · [第 48 条 · 罚款区间](条文补录002.lean#L938) · [第 49 条 · 罚款区间](数值规则.lean#L777) · [第 50 条 · 任一情形](条文补录002.lean#L954) · [第 51 条 · 罚款区间](条文补录002.lean#L969) |
| [南京市电梯安全条例](原文/南京市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c) | 64 | [第 2 条 · 地域和事项](条文补录302.lean#L95) · [第 4 条 · 加强工作](条文补录1701.lean#L480) · [第 5 条 · 直接负责事项](条文补录801.lean#L596) · [第 6 条 · 义务](行为规范002.lean#L657) · [第 7 条 · 义务](行为规范002.lean#L661) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 10 条 · 义务](行为规范002.lean#L665) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 16 条 · 立即办理](条文补录1201.lean#L1053) · [第 20 条 · 日数余量](条文补录002.lean#L982) · [第 23 条 · 及时办理](条文补录1201.lean#L1066) · [第 24 条 · 条件义务](条文补录402.lean#L28) · [第 25 条 · 义务](行为规范002.lean#L669) · [第 27 条 · 日数余量](条文补录002.lean#L996) · [第 28 条 · 任一情形](条文补录002.lean#L1010) · [第 29 条 · 日数余量](条文补录002.lean#L1027) · [第 30 条 · 义务](行为规范002.lean#L673) · [第 31 条 · 条件许可行为](条文补录901.lean#L623) · [第 32 条 · 分项禁止](条文补录302.lean#L112) · [第 33 条 · 日数余量](条文补录002.lean#L1040) · [第 34 条 · 日数余量](条文补录002.lean#L1056) · [第 35 条 · 数量下限](条文补录101.lean#L898) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 39 条 · 工作日数余量](条文补录002.lean#L1070) · [第 41 条 · 工作日数余量](条文补录002.lean#L1084) · [第 42 条 · 列举情形之一](条文补录302.lean#L139) · [第 43 条 · 期限余量](数值规则.lean#L790) · [第 44 条 · 直接负责事项](条文补录801.lean#L611) · [第 46 条 · 义务](行为规范002.lean#L677) · [第 47 条 · 义务](行为规范002.lean#L681) · [第 48 条 · 义务](行为规范002.lean#L685) · [第 49 条 · 组织实施主体](条文补录2201.lean#L389) · [第 52 条 · 义务](行为规范002.lean#L689) · [第 53 条 · 义务](行为规范002.lean#L693) · [第 54 条 · 立即办理](条文补录1201.lean#L1079) · [第 56 条 · 鼓励事项](条文补录1501.lean#L572) · [第 58 条 · 罚款区间](条文补录002.lean#L1098) · [第 59 条 · 罚款区间](条文补录002.lean#L1111) · [第 60 条 · 罚款区间](条文补录002.lean#L1129) · [第 61 条 · 罚款区间](条文补录002.lean#L1142) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L897) |
| [南京市知识产权促进和保护条例](原文/南京市知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767) | 54 | [第 2 条 · 地域和事项](条文补录302.lean#L159) · [第 3 条 · 并列原则核对](条文补录1401.lean#L624) · [第 4 条 · 加强工作](条文补录1701.lean#L493) · [第 5 条 · 义务](行为规范002.lean#L700) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 8 条 · 义务](行为规范002.lean#L704) · [第 9 条 · 主体许可行为](条文补录901.lean#L636) · [第 11 条 · 并列两项任务](条文补录1101.lean#L793) · [第 12 条 · 义务](行为规范002.lean#L708) · [第 13 条 · 义务](行为规范002.lean#L712) · [第 15 条 · 并列两项任务](条文补录1101.lean#L806) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 18 条 · 义务](行为规范002.lean#L716) · [第 19 条 · 数量下限](条文补录101.lean#L919) · [第 20 条 · 并列三项任务](条文补录1101.lean#L819) · [第 21 条 · 鼓励事项](条文补录1501.lean#L586) · [第 22 条 · 会同办理](条文补录1201.lean#L1092) · [第 23 条 · 并列两项任务](条文补录1101.lean#L832) · [第 25 条 · 并列三项任务](条文补录1101.lean#L845) · [第 26 条 · 义务](行为规范002.lean#L720) · [第 27 条 · 并列五项任务](条文补录1101.lean#L858) · [第 28 条 · 并列三项任务](条文补录1101.lean#L871) · [第 29 条 · 并列义务](条文补录402.lean#L41) · [第 31 条 · 条件许可行为](条文补录901.lean#L649) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 35 条 · 义务](行为规范002.lean#L724) · [第 36 条 · 义务](行为规范002.lean#L728) · [第 39 条 · 义务](行为规范002.lean#L732) · [第 40 条 · 会同办理](条文补录1201.lean#L1105) · [第 42 条 · 支持事项](条文补录1501.lean#L600) · [第 43 条 · 加强工作](条文补录1701.lean#L506) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L614) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 47 条 · 并列三项任务](条文补录1101.lean#L884) · [第 48 条 · 义务](行为规范002.lean#L736) · [第 49 条 · 禁止行为](条文补录002.lean#L1159) · [第 53 条 · 法律法规转致](条文补录1001.lean#L910) · [第 54 条 · 施行日](条文补录002.lean#L1177) |
| [南京市社会信用条例](原文/南京市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424) | 76 | [第 3 条 · 地域及另有规定](条文补录302.lean#L175) · [第 5 条 · 义务](行为规范002.lean#L743) · [第 6 条 · 直接负责事项](条文补录801.lean#L626) · [第 9 条 · 义务](行为规范002.lean#L747) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L909) · [第 12 条 · 义务](行为规范002.lean#L751) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L922) · [第 14 条 · 并列两项任务](条文补录1101.lean#L897) · [第 16 条 · 并列义务](条文补录402.lean#L54) · [第 17 条 · 义务](行为规范002.lean#L755) · [第 18 条 · 并列三项任务](条文补录1101.lean#L910) · [第 19 条 · 加强工作](条文补录1701.lean#L519) · [第 27 条 · 条件义务](条文补录402.lean#L67) · [第 28 条 · 鼓励事项](条文补录1501.lean#L628) · [第 30 条 · 并列义务](条文补录402.lean#L80) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 34 条 · 条件义务](条文补录402.lean#L93) · [第 36 条 · 鼓励事项](条文补录1501.lean#L642) · [第 40 条 · 列举情形之一](条文补录302.lean#L194) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L1379) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 48 条 · 鼓励事项](条文补录1501.lean#L656) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 50 条 · 义务](行为规范002.lean#L759) · [第 51 条 · 义务](行为规范002.lean#L763) · [第 53 条 · 分项禁止](条文补录302.lean#L216) · [第 54 条 · 条件下的两项义务](条文补录601.lean#L1392) · [第 55 条 · 义务](行为规范002.lean#L767) · [第 58 条 · 工作日数余量](条文补录002.lean#L1190) · [第 59 条 · 工作日数余量](条文补录002.lean#L1205) · [第 61 条 · 工作日数余量](条文补录002.lean#L1218) · [第 62 条 · 条件许可行为](条文补录901.lean#L662) · [第 63 条 · 并列四项任务](条文补录1101.lean#L923) · [第 66 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 68 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 69 条 · 会同办理](条文补录1201.lean#L1118) · [第 71 条 · 法律法规转致](条文补录1001.lean#L923) · [第 73 条 · 罚款区间](数值规则.lean#L804) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L936) |
| [南京市社会治理促进条例](原文/南京市社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f7c8d6e02db) | 66 | [第 2 条 · 地域和事项](条文补录302.lean#L235) · [第 6 条 · 直接负责事项](条文补录801.lean#L641) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L1131) · [第 12 条 · 两项禁止](条文补录601.lean#L1405) · [第 17 条 · 义务](行为规范001.lean#L130) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 21 条 · 条件义务](条文补录402.lean#L106) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L670) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L935) · [第 26 条 · 义务](行为规范001.lean#L134) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 28 条 · 义务](行为规范001.lean#L138) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 36 条 · 制定编制主体](条文补录2201.lean#L402) · [第 40 条 · 鼓励事项](条文补录1501.lean#L684) · [第 41 条 · 义务](行为规范001.lean#L142) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L698) · [第 43 条 · 禁止](行为规范001.lean#L146) · [第 45 条 · 分项义务](条文补录302.lean#L251) · [第 47 条 · 义务](行为规范001.lean#L150) · [第 48 条 · 纳入或列入事项](条文补录1601.lean#L948) · [第 49 条 · 村居委员会职责](条文补录701.lean#L313) · [第 52 条 · 及时办理](条文补录1201.lean#L1144) · [第 53 条 · 加强工作](条文补录1701.lean#L532) · [第 55 条 · 义务](行为规范001.lean#L154) · [第 56 条 · 村居委员会职责](条文补录701.lean#L326) · [第 60 条 · 条件禁止](条文补录402.lean#L119) · [第 62 条 · 分句条件义务](条文补录601.lean#L1418) · [第 63 条 · 及时办理](条文补录1201.lean#L1157) · [第 64 条 · 普遍禁止](条文补录701.lean#L339) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L949) |
| [南京市科学技术普及条例](原文/南京市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c) | 44 | [第 3 条 · 地域和事项](条文补录302.lean#L273) · [第 5 条 · 禁止](行为规范001.lean#L168) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L961) · [第 10 条 · 义务](行为规范001.lean#L172) · [第 11 条 · 义务](行为规范001.lean#L176) · [第 12 条 · 义务](行为规范001.lean#L180) · [第 13 条 · 义务](行为规范001.lean#L184) · [第 14 条 · 并列两项任务](条文补录1101.lean#L936) · [第 16 条 · 鼓励事项](条文补录1501.lean#L712) · [第 18 条 · 义务](行为规范001.lean#L188) · [第 20 条 · 义务](行为规范001.lean#L192) · [第 22 条 · 义务](行为规范001.lean#L196) · [第 23 条 · 并列两项任务](条文补录1101.lean#L949) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L519) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 26 条 · 并列义务](条文补录402.lean#L132) · [第 27 条 · 普遍禁止](条文补录701.lean#L352) · [第 28 条 · 数量下限](条文补录101.lean#L933) · [第 30 条 · 义务](行为规范001.lean#L200) · [第 31 条 · 义务](行为规范001.lean#L204) · [第 32 条 · 并列义务](条文补录402.lean#L145) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L974) · [第 35 条 · 鼓励事项](条文补录1501.lean#L726) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 37 条 · 条件义务](条文补录402.lean#L158) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1001) |
| [南京市科学技术进步条例](原文/南京市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07) | 74 | [第 2 条 · 地域和事项](条文补录302.lean#L289) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 5 条 · 义务](行为规范002.lean#L774) · [第 6 条 · 加强工作](条文补录1701.lean#L545) · [第 10 条 · 免费办理](条文补录1201.lean#L1170) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 15 条 · 并列四项任务](条文补录1101.lean#L962) · [第 16 条 · 条件许可行为](条文补录901.lean#L675) · [第 18 条 · 比例下限](条文补录101.lean#L944) · [第 20 条 · 并列两项任务](条文补录1101.lean#L975) · [第 21 条 · 鼓励事项](条文补录1501.lean#L740) · [第 24 条 · 并列三项任务](条文补录1101.lean#L988) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 26 条 · 并列四项任务](条文补录1101.lean#L1001) · [第 28 条 · 义务](行为规范002.lean#L778) · [第 30 条 · 支持事项](条文补录1501.lean#L754) · [第 34 条 · 义务](行为规范002.lean#L782) · [第 35 条 · 鼓励事项](条文补录1501.lean#L768) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L987) · [第 37 条 · 并列四项任务](条文补录1101.lean#L1014) · [第 39 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 40 条 · 义务](行为规范002.lean#L786) · [第 42 条 · 义务](行为规范002.lean#L790) · [第 45 条 · 义务](行为规范002.lean#L794) · [第 46 条 · 并列三项任务](条文补录1101.lean#L1040) · [第 48 条 · 鼓励事项](条文补录1501.lean#L782) · [第 50 条 · 义务](行为规范002.lean#L798) · [第 52 条 · 义务](行为规范002.lean#L802) · [第 53 条 · 义务](行为规范002.lean#L806) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 57 条 · 义务](行为规范002.lean#L810) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 60 条 · 义务](行为规范002.lean#L814) · [第 61 条 · 并列两项任务](条文补录1101.lean#L1053) · [第 63 条 · 会同办理](条文补录1201.lean#L1183) · [第 64 条 · 建立与健全事项](条文补录1601.lean#L1000) · [第 65 条 · 行动优先性核对](条文补录2501.lean#L468) · [第 66 条 · 标准规范核对](条文补录1401.lean#L637) · [第 67 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 68 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 69 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 71 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 72 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L1040) · [第 74 条 · 施行日](条文补录002.lean#L1231) |
| [南京市管线管理条例](原文/南京市管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83) | 60 | [第 2 条 · 地域和事项](条文补录302.lean#L305) · [第 4 条 · 义务](行为规范002.lean#L821) · [第 5 条 · 直接负责事项](条文补录801.lean#L656) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1079) · [第 8 条 · 禁止](行为规范002.lean#L825) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L1431) · [第 14 条 · 分句条件义务](条文补录601.lean#L1444) · [第 17 条 · 阶段义务](条文补录501.lean#L717) · [第 18 条 · 条件义务](条文补录402.lean#L171) · [第 19 条 · 分项义务](条文补录302.lean#L321) · [第 20 条 · 阶段义务](条文补录501.lean#L730) · [第 21 条 · 阶段义务](条文补录501.lean#L743) · [第 22 条 · 条件禁止](条文补录402.lean#L184) · [第 23 条 · 主体许可行为](条文补录901.lean#L688) · [第 24 条 · 分项义务](条文补录302.lean#L341) · [第 26 条 · 分项义务](条文补录302.lean#L363) · [第 27 条 · 分项义务](条文补录302.lean#L385) · [第 28 条 · 分句条件义务](条文补录601.lean#L1457) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 31 条 · 义务](行为规范002.lean#L829) · [第 32 条 · 期限余量](数值规则.lean#L817) · [第 35 条 · 义务](行为规范002.lean#L833) · [第 36 条 · 义务](行为规范002.lean#L837) · [第 38 条 · 义务](行为规范002.lean#L841) · [第 39 条 · 规定要求核对](条文补录1401.lean#L650) · [第 40 条 · 工作日数余量](条文补录002.lean#L1244) · [第 41 条 · 报告报送要求](条文补录2401.lean#L219) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L532) · [第 46 条 · 分项义务](条文补录302.lean#L406) · [第 47 条 · 并列义务](条文补录402.lean#L197) · [第 50 条 · 禁止行为](条文补录002.lean#L1258) · [第 51 条 · 罚款区间](条文补录002.lean#L1276) · [第 52 条 · 罚款区间](条文补录002.lean#L1289) · [第 53 条 · 罚款区间](条文补录002.lean#L1302) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L1053) |
| [南京市红色文化资源保护利用条例](原文/南京市红色文化资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590) | 46 | [第 2 条 · 地域和事项](条文补录302.lean#L428) · [第 5 条 · 加强工作](条文补录1701.lean#L558) · [第 6 条 · 直接负责事项](条文补录801.lean#L671) · [第 10 条 · 义务](行为规范002.lean#L848) · [第 11 条 · 鼓励事项](条文补录1501.lean#L796) · [第 12 条 · 义务](行为规范002.lean#L852) · [第 14 条 · 义务](行为规范002.lean#L856) · [第 15 条 · 义务](行为规范002.lean#L860) · [第 16 条 · 登记备案要求](条文补录2401.lean#L232) · [第 17 条 · 组织实施主体](条文补录2201.lean#L415) · [第 18 条 · 并列行为核对](条文补录2301.lean#L446) · [第 19 条 · 分项义务](条文补录302.lean#L444) · [第 20 条 · 条件许可行为](条文补录901.lean#L701) · [第 21 条 · 条件义务](条文补录402.lean#L210) · [第 22 条 · 禁止行为](条文补录002.lean#L1315) · [第 24 条 · 义务](行为规范002.lean#L864) · [第 25 条 · 并列两项任务](条文补录1101.lean#L1092) · [第 29 条 · 义务](行为规范002.lean#L868) · [第 31 条 · 鼓励与支持事项](条文补录1501.lean#L810) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L824) · [第 33 条 · 义务](行为规范002.lean#L872) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L838) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L1013) · [第 37 条 · 义务](行为规范002.lean#L876) · [第 38 条 · 会同办理](条文补录1201.lean#L1196) · [第 39 条 · 法律法规转致](条文补录1001.lean#L1066) · [第 40 条 · 罚款区间](数值规则.lean#L831) · [第 41 条 · 任一情形](条文补录002.lean#L1334) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1079) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1092) |
| [南京市老山景区保护条例](原文/南京市老山景区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b) | 41 | [第 4 条 · 并列原则核对](条文补录1401.lean#L663) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L545) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L1470) · [第 12 条 · 规划方案核对](条文补录1401.lean#L676) · [第 13 条 · 组织实施主体](条文补录2201.lean#L428) · [第 14 条 · 及时办理](条文补录1201.lean#L1209) · [第 15 条 · 义务](行为规范002.lean#L883) · [第 16 条 · 义务](行为规范002.lean#L887) · [第 19 条 · 义务](行为规范002.lean#L891) · [第 20 条 · 义务](行为规范002.lean#L895) · [第 21 条 · 义务](行为规范002.lean#L899) · [第 22 条 · 禁止](行为规范002.lean#L903) · [第 23 条 · 禁止行为](条文补录002.lean#L1351) · [第 24 条 · 规划方案核对](条文补录1401.lean#L689) · [第 25 条 · 义务](行为规范002.lean#L907) · [第 26 条 · 义务](行为规范002.lean#L911) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L558) · [第 28 条 · 组织实施主体](条文补录2201.lean#L441) · [第 29 条 · 清单义务适用](条文补录2001.lean#L181) · [第 31 条 · 条件义务](条文补录402.lean#L223) · [第 33 条 · 分项义务](条文补录302.lean#L465) · [第 34 条 · 分项义务](条文补录302.lean#L485) · [第 35 条 · 义务](行为规范002.lean#L915) · [第 36 条 · 义务](行为规范002.lean#L919) · [第 37 条 · 任一情形](条文补录002.lean#L1375) · [第 38 条 · 任一情形](条文补录002.lean#L1394) · [第 39 条 · 罚款区间](数值规则.lean#L844) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L1105) · [第 41 条 · 施行日](条文补录002.lean#L1413) |
| [南京市航道管理条例](原文/南京市航道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866) | 52 | [第 3 条 · 直接负责事项](条文补录801.lean#L686) · [第 4 条 · 加强工作](条文补录1701.lean#L571) · [第 6 条 · 主体权利行使](条文补录901.lean#L714) · [第 7 条 · 条件义务](条文补录402.lean#L236) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L1483) · [第 10 条 · 决定审批主体](条文补录2201.lean#L454) · [第 11 条 · 行动优先性核对](条文补录2501.lean#L481) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1105) · [第 14 条 · 义务](行为规范002.lean#L926) · [第 15 条 · 条件义务](条文补录402.lean#L249) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L1496) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L494) · [第 18 条 · 义务](行为规范002.lean#L930) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L689) · [第 21 条 · 分项义务](条文补录302.lean#L507) · [第 23 条 · 规划方案核对](条文补录1401.lean#L702) · [第 25 条 · 分项义务](条文补录302.lean#L526) · [第 26 条 · 条件禁止](条文补录402.lean#L262) · [第 27 条 · 数量上限](条文补录101.lean#L959) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L507) · [第 31 条 · 分句条件义务](条文补录601.lean#L1509) · [第 32 条 · 分项义务](条文补录302.lean#L544) · [第 33 条 · 分句条件义务](条文补录601.lean#L1522) · [第 34 条 · 标准规范核对](条文补录1401.lean#L715) · [第 35 条 · 规定要求核对](条文补录1401.lean#L728) · [第 36 条 · 条件义务](条文补录402.lean#L275) · [第 39 条 · 禁止行为](条文补录002.lean#L1426) · [第 40 条 · 义务](行为规范002.lean#L934) · [第 41 条 · 分项义务](条文补录302.lean#L563) · [第 42 条 · 条件下的义务与禁止](条文补录601.lean#L1535) · [第 43 条 · 义务](行为规范002.lean#L938) · [第 44 条 · 罚款区间](条文补录002.lean#L1444) · [第 45 条 · 罚款区间](条文补录002.lean#L1457) · [第 46 条 · 罚款区间](条文补录002.lean#L1470) · [第 47 条 · 罚款区间](数值规则.lean#L859) · [第 48 条 · 罚款区间](条文补录002.lean#L1484) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1118) |
| [南京市道路交通安全条例](原文/南京市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc) | 77 | [第 4 条 · 并列五项任务](条文补录1101.lean#L1118) · [第 6 条 · 直接负责事项](条文补录801.lean#L701) · [第 7 条 · 阶段义务](条文补录501.lean#L756) · [第 8 条 · 并列义务](条文补录402.lean#L288) · [第 9 条 · 义务](行为规范002.lean#L945) · [第 10 条 · 标准规范核对](条文补录1401.lean#L741) · [第 11 条 · 条件义务](条文补录402.lean#L301) · [第 13 条 · 加强工作](条文补录1701.lean#L584) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L571) · [第 15 条 · 义务](行为规范002.lean#L949) · [第 16 条 · 分项义务](条文补录302.lean#L584) · [第 18 条 · 阶段禁止](条文补录501.lean#L769) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 23 条 · 鼓励事项](条文补录1501.lean#L852) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 27 条 · 全部条件](条文补录002.lean#L1497) · [第 28 条 · 分句条件义务](条文补录601.lean#L1548) · [第 29 条 · 规定要求核对](条文补录1401.lean#L754) · [第 30 条 · 阶段义务](条文补录501.lean#L782) · [第 32 条 · 条件许可行为](条文补录901.lean#L727) · [第 34 条 · 数量下限](条文补录101.lean#L971) · [第 35 条 · 条件义务](条文补录402.lean#L314) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 38 条 · 并列行为核对](条文补录2301.lean#L460) · [第 39 条 · 分项义务](条文补录302.lean#L605) · [第 40 条 · 分项义务](条文补录302.lean#L632) · [第 41 条 · 条件下的义务与禁止](条文补录601.lean#L1561) · [第 43 条 · 分项义务](条文补录302.lean#L660) · [第 44 条 · 禁止行为](条文补录002.lean#L1512) · [第 46 条 · 义务](行为规范002.lean#L953) · [第 47 条 · 条件义务](条文补录402.lean#L327) · [第 48 条 · 任一情形](条文补录002.lean#L1530) · [第 49 条 · 义务与禁止](条文补录601.lean#L1574) · [第 51 条 · 并列原则核对](条文补录1401.lean#L767) · [第 52 条 · 义务](行为规范002.lean#L957) · [第 54 条 · 义务](行为规范002.lean#L961) · [第 56 条 · 及时办理](条文补录1201.lean#L1222) · [第 57 条 · 义务](行为规范002.lean#L965) · [第 60 条 · 鼓励事项](条文补录1501.lean#L866) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L1131) · [第 64 条 · 主体许可行为](条文补录901.lean#L740) · [第 66 条 · 列举情形之一](条文补录302.lean#L678) · [第 67 条 · 条件义务](条文补录402.lean#L340) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L1144) · [第 70 条 · 罚款区间](条文补录002.lean#L1551) · [第 71 条 · 罚款区间](条文补录002.lean#L1564) · [第 72 条 · 罚款区间](数值规则.lean#L872) · [第 73 条 · 罚款区间](条文补录002.lean#L1578) · [第 75 条 · 条件许可行为](条文补录901.lean#L753) |
| [南京市遗体和器官捐献条例](原文/南京市遗体和器官捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587) | 38 | [第 2 条 · 地域和事项](条文补录302.lean#L697) · [第 4 条 · 普遍禁止](条文补录701.lean#L365) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1131) · [第 6 条 · 直接负责事项](条文补录801.lean#L716) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 10 条 · 公示公开要求](条文补录2401.lean#L245) · [第 11 条 · 条件义务](条文补录402.lean#L353) · [第 12 条 · 义务](行为规范002.lean#L972) · [第 13 条 · 阶段义务](条文补录501.lean#L795) · [第 14 条 · 义务与禁止](条文补录601.lean#L1587) · [第 17 条 · 条件许可行为](条文补录901.lean#L766) · [第 18 条 · 阶段义务](条文补录501.lean#L808) · [第 21 条 · 义务](行为规范002.lean#L976) · [第 22 条 · 条件许可行为](条文补录901.lean#L779) · [第 23 条 · 清单义务适用](条文补录2001.lean#L195) · [第 27 条 · 义务](行为规范002.lean#L980) · [第 29 条 · 阶段义务](条文补录501.lean#L821) · [第 30 条 · 工作日数余量](条文补录002.lean#L1595) · [第 32 条 · 罚款区间](数值规则.lean#L885) · [第 33 条 · 倍数罚款](条文补录101.lean#L986) · [第 34 条 · 任一情形](条文补录002.lean#L1609) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L1157) |
| [南京市邮政条例](原文/南京市邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95) | 50 | [第 2 条 · 地域和事项](条文补录302.lean#L713) · [第 4 条 · 加强工作](条文补录1701.lean#L597) · [第 6 条 · 义务](行为规范002.lean#L987) · [第 7 条 · 义务](行为规范002.lean#L991) · [第 8 条 · 义务](行为规范002.lean#L995) · [第 9 条 · 条件禁止](条文补录402.lean#L366) · [第 10 条 · 政策表述与资格](条文补录1901.lean#L1147) · [第 11 条 · 标准规范核对](条文补录1401.lean#L780) · [第 12 条 · 分句条件义务](条文补录601.lean#L1600) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 14 条 · 规定要求核对](条文补录1401.lean#L793) · [第 15 条 · 提前量](条文补录101.lean#L1001) · [第 16 条 · 并列义务](条文补录402.lean#L379) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 18 条 · 及时办理](条文补录1201.lean#L1235) · [第 19 条 · 批准或同意等前提](条文补录501.lean#L834) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L1613) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L1026) · [第 29 条 · 提前量](条文补录101.lean#L1013) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 32 条 · 分项义务](条文补录302.lean#L729) · [第 33 条 · 期限余量](数值规则.lean#L898) · [第 34 条 · 条件义务](条文补录402.lean#L392) · [第 35 条 · 并列义务](条文补录402.lean#L405) · [第 36 条 · 并列两项任务](条文补录1101.lean#L1157) · [第 37 条 · 义务与禁止](条文补录601.lean#L1626) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L1639) · [第 41 条 · 分项义务](条文补录302.lean#L749) · [第 42 条 · 义务](行为规范002.lean#L999) · [第 43 条 · 义务](行为规范002.lean#L1003) · [第 46 条 · 日数余量](条文补录002.lean#L1626) · [第 47 条 · 罚款区间](条文补录002.lean#L1641) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1170) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1183) |
| [南京市长江岸线保护条例](原文/南京市长江岸线保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226) | 56 | [第 2 条 · 地域和事项](条文补录302.lean#L770) · [第 9 条 · 义务](行为规范002.lean#L1010) · [第 10 条 · 规划方案核对](条文补录1401.lean#L806) · [第 11 条 · 规定要求核对](条文补录1401.lean#L819) · [第 13 条 · 禁止行为](条文补录002.lean#L1654) · [第 16 条 · 并列行为核对](条文补录2301.lean#L474) · [第 18 条 · 禁止行为](条文补录002.lean#L1672) · [第 21 条 · 分句条件义务](条文补录601.lean#L1652) · [第 26 条 · 普遍禁止](条文补录701.lean#L378) · [第 27 条 · 加强工作](条文补录1701.lean#L610) · [第 28 条 · 行动与明示依据核对](条文补录2501.lean#L520) · [第 31 条 · 并列义务](条文补录402.lean#L418) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 47 条 · 分项义务](条文补录302.lean#L786) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L597) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L1039) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 55 条 · 行动合法性核对](条文补录2501.lean#L533) |
| [南京市长江桥梁隧道条例](原文/南京市长江桥梁隧道条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec) | 61 | [第 3 条 · 地域和事项](条文补录302.lean#L807) · [第 5 条 · 义务](行为规范002.lean#L1017) · [第 6 条 · 职责分工事项](条文补录801.lean#L731) · [第 7 条 · 禁止](行为规范002.lean#L1021) · [第 8 条 · 义务](行为规范002.lean#L1025) · [第 9 条 · 分句条件义务](条文补录601.lean#L1665) · [第 11 条 · 及时办理](条文补录1201.lean#L1248) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L546) · [第 13 条 · 阶段义务](条文补录501.lean#L847) · [第 15 条 · 并列行为核对](条文补录2301.lean#L488) · [第 16 条 · 条件禁止](条文补录402.lean#L431) · [第 19 条 · 分项义务](条文补录302.lean#L823) · [第 20 条 · 义务](行为规范002.lean#L1029) · [第 21 条 · 规定要求核对](条文补录1401.lean#L832) · [第 22 条 · 义务](行为规范002.lean#L1033) · [第 24 条 · 分句条件义务](条文补录601.lean#L1678) · [第 26 条 · 义务](行为规范002.lean#L1037) · [第 27 条 · 条件义务](条文补录402.lean#L444) · [第 28 条 · 及时办理](条文补录1201.lean#L1261) · [第 30 条 · 条件义务](条文补录402.lean#L457) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L1691) · [第 34 条 · 义务](行为规范002.lean#L1041) · [第 35 条 · 禁止行为](条文补录002.lean#L1691) · [第 36 条 · 禁止行为](条文补录002.lean#L1715) · [第 37 条 · 条件义务](条文补录402.lean#L470) · [第 39 条 · 条件义务](条文补录402.lean#L483) · [第 40 条 · 周期办理](条文补录1201.lean#L1274) · [第 41 条 · 条件义务](条文补录402.lean#L496) · [第 43 条 · 义务](行为规范002.lean#L1045) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L1287) · [第 45 条 · 分项义务](条文补录302.lean#L846) · [第 46 条 · 分项义务](条文补录302.lean#L869) · [第 47 条 · 义务](行为规范002.lean#L1049) · [第 48 条 · 义务](行为规范002.lean#L1053) · [第 49 条 · 条件下的义务与禁止](条文补录601.lean#L1704) · [第 51 条 · 罚款区间](条文补录002.lean#L1731) · [第 52 条 · 罚款区间](条文补录002.lean#L1744) · [第 53 条 · 罚款区间](条文补录002.lean#L1757) · [第 55 条 · 任一情形](条文补录002.lean#L1770) · [第 56 条 · 罚款区间](条文补录002.lean#L1785) · [第 57 条 · 罚款区间](条文补录002.lean#L1798) · [第 58 条 · 罚款区间](数值规则.lean#L914) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L1196) |
| [南京市防洪堤保护管理条例](原文/南京市防洪堤保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff294906465) | 29 | [第 2 条 · 地域和事项](条文补录302.lean#L888) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L559) · [第 7 条 · 分句条件义务](条文补录601.lean#L1717) · [第 8 条 · 办理管理主体](条文补录2201.lean#L467) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 16 条 · 条件下的义务与禁止](条文补录601.lean#L1730) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1743) · [第 20 条 · 分句条件义务](条文补录601.lean#L1756) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 23 条 · 条件义务](条文补录402.lean#L509) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 25 条 · 周期办理](条文补录1201.lean#L1300) · [第 26 条 · 罚款区间](数值规则.lean#L927) · [第 27 条 · 罚款上限](条文补录101.lean#L1026) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1209) |
| [南京市院前医疗急救条例](原文/南京市院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd) | 51 | [第 4 条 · 加强工作](条文补录1701.lean#L623) · [第 6 条 · 义务](行为规范002.lean#L1060) · [第 7 条 · 义务](行为规范002.lean#L1064) · [第 8 条 · 公示公开要求](条文补录2401.lean#L258) · [第 11 条 · 义务](行为规范002.lean#L1068) · [第 12 条 · 制定编制主体](条文补录2201.lean#L480) · [第 13 条 · 分项义务](条文补录302.lean#L904) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 18 条 · 分句条件义务](条文补录601.lean#L1769) · [第 20 条 · 义务](行为规范002.lean#L1072) · [第 24 条 · 义务](行为规范002.lean#L1076) · [第 26 条 · 义务](行为规范002.lean#L1080) · [第 28 条 · 任一情形](条文补录002.lean#L1811) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L1782) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L1313) · [第 32 条 · 义务](行为规范002.lean#L1084) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 39 条 · 罚款区间](条文补录002.lean#L1831) · [第 40 条 · 罚款区间](条文补录002.lean#L1849) · [第 41 条 · 倍数罚款](条文补录101.lean#L1040) · [第 42 条 · 罚款区间](数值规则.lean#L940) · [第 43 条 · 罚款区间](条文补录002.lean#L1862) · [第 44 条 · 罚款区间](条文补录002.lean#L1875) · [第 45 条 · 罚款区间](条文补录002.lean#L1888) · [第 46 条 · 罚款区间](条文补录002.lean#L1901) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1222) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1235) |
| [南京市雨花台烈士陵园保护条例](原文/南京市雨花台烈士陵园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30) | 44 | [第 5 条 · 义务](行为规范002.lean#L1091) · [第 6 条 · 直接负责事项](条文补录801.lean#L746) · [第 8 条 · 主体权利行使](条文补录901.lean#L792) · [第 9 条 · 义务](行为规范002.lean#L1095) · [第 11 条 · 制定文件](条文补录1601.lean#L1052) · [第 13 条 · 阶段义务](条文补录501.lean#L860) · [第 18 条 · 禁止](行为规范002.lean#L1099) · [第 19 条 · 分句条件义务](条文补录601.lean#L1795) · [第 21 条 · 分项禁止](条文补录302.lean#L926) · [第 23 条 · 鼓励事项](条文补录1501.lean#L880) · [第 24 条 · 义务](行为规范002.lean#L1103) · [第 25 条 · 义务](行为规范002.lean#L1107) · [第 26 条 · 义务](行为规范002.lean#L1111) · [第 27 条 · 义务](行为规范002.lean#L1115) · [第 28 条 · 鼓励事项](条文补录1501.lean#L894) · [第 29 条 · 鼓励事项](条文补录1501.lean#L908) · [第 30 条 · 义务](行为规范002.lean#L1119) · [第 32 条 · 义务](行为规范002.lean#L1123) · [第 34 条 · 义务](行为规范002.lean#L1127) · [第 35 条 · 制定编制主体](条文补录2201.lean#L493) · [第 36 条 · 义务](行为规范002.lean#L1131) · [第 37 条 · 法律法规转致](条文补录1001.lean#L1248) · [第 39 条 · 罚款区间](数值规则.lean#L953) · [第 41 条 · 罚款区间](条文补录002.lean#L1914) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1261) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1274) |
| [南京市非物质文化遗产保护条例](原文/南京市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db37e21a19) | 33 | [第 2 条 · 地域和事项](条文补录302.lean#L951) · [第 4 条 · 加强工作](条文补录1701.lean#L636) · [第 5 条 · 分项义务](条文补录302.lean#L967) · [第 6 条 · 办理管理主体](条文补录2201.lean#L506) · [第 7 条 · 分项义务](条文补录302.lean#L988) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1203) · [第 10 条 · 义务](行为规范002.lean#L1138) · [第 11 条 · 主体许可行为](条文补录901.lean#L805) · [第 12 条 · 主体许可行为](条文补录901.lean#L818) · [第 13 条 · 条件禁止](条文补录402.lean#L522) · [第 14 条 · 编制文件](条文补录1601.lean#L1065) · [第 15 条 · 义务](行为规范002.lean#L1142) · [第 16 条 · 并列三项任务](条文补录1101.lean#L1170) · [第 17 条 · 清单义务适用](条文补录2001.lean#L209) · [第 19 条 · 会同办理](条文补录1201.lean#L1326) · [第 20 条 · 义务](行为规范002.lean#L1146) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L572) · [第 22 条 · 全部条件](条文补录002.lean#L1930) · [第 23 条 · 义务](行为规范002.lean#L1150) · [第 24 条 · 义务](行为规范002.lean#L1154) · [第 25 条 · 组织活动](条文补录1701.lean#L649) · [第 26 条 · 义务](行为规范002.lean#L1158) · [第 28 条 · 条件禁止](条文补录402.lean#L535) · [第 30 条 · 分句条件义务](条文补录601.lean#L1808) · [第 31 条 · 罚款区间](数值规则.lean#L968) |
| [南京市预防职务犯罪条例](原文/南京市预防职务犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3) | 30 | [第 13 条 · 阶段义务](条文补录501.lean#L873) · [第 15 条 · 阶段义务](条文补录501.lean#L886) · [第 17 条 · 义务](行为规范003.lean#L12) · [第 22 条 · 期限余量](数值规则.lean#L981) · [第 23 条 · 义务](行为规范003.lean#L16) · [第 24 条 · 普遍禁止](条文补录701.lean#L391) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L1287) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1300) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L1313) |
| [南京市鼓励和保护台湾同胞投资条例](原文/南京市鼓励和保护台湾同胞投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0) | 45 | [第 4 条 · 义务](行为规范003.lean#L23) · [第 5 条 · 决定审批主体](条文补录2201.lean#L519) · [第 11 条 · 期限余量](数值规则.lean#L994) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 16 条 · 条件义务](条文补录402.lean#L548) · [第 18 条 · 数量下限](条文补录101.lean#L1054) · [第 19 条 · 数量上限](条文补录101.lean#L1065) · [第 22 条 · 数量上限](条文补录101.lean#L1076) · [第 23 条 · 条件许可行为](条文补录901.lean#L831) · [第 26 条 · 并列行为核对](条文补录2301.lean#L502) · [第 30 条 · 禁止](行为规范003.lean#L27) · [第 32 条 · 直接负责事项](条文补录801.lean#L761) · [第 34 条 · 司法机关追究分支](条文补录1001.lean#L1326) · [第 37 条 · 条件许可行为](条文补录901.lean#L844) · [第 43 条 · 主体许可行为](条文补录901.lean#L857) |
| [南京市人民代表大会常务委员会关于南京江北新区行政管理事项的决定](原文/南京市人民代表大会常务委员会关于南京江北新区行政管理事项的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282997936c71) | 待核 | — |
