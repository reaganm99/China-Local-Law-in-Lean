# 江苏省地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **250 件**。其中 240 件合计 **12,427 条**，10 件条数待核。已开始 240 件，含 7011 条规则和 40 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [中国（江苏）自由贸易试验区条例](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230)

索引公布日 2021-01-15，施行日 2021-03-01。

> 第六条　对法律、法规未明确禁止或者限制的事项，鼓励自然人、法人和非法人组织在自贸试验区开展创新活动，充分激发市场主体活力。

[第 6 条 · 对自然人、法人和非法人组织在自贸试验区开展创新活动的鼓励 · 查看 Lean 形式化](中国（江苏）自由贸易试验区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对自然人、法人和非法人组织在自贸试验区开展创新活动的鼓励。本条鼓励的事项须无法律、法规明确禁止或限制。 -/
def innovationEncouragedByArticle (expresslyProhibited expresslyRestricted : Bool) : Bool :=
  !expresslyProhibited && !expresslyRestricted

theorem expressRestrictionExcludesEncouragement (prohibited : Bool) :
    innovationEncouragedByArticle prohibited true = false := by
  simp [innovationEncouragedByArticle]

example : innovationEncouragedByArticle false false = true := by decide
example : innovationEncouragedByArticle true false = false := by decide
```

</details>

> 第十四条　除国家和省规定以外，不得设置对片区管理机构的考核、检查和评比项目。对依照国家和省规定开展的考核、检查和评比，应当简化程序、减少频次。

[第 14 条 · 针对片区管理机构设置考核、检查和评比项目 · 查看 Lean 形式化](中国（江苏）自由贸易试验区条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 针对片区管理机构设置考核、检查和评比项目。国家规定或省规定有依据时，不触发本条所设禁止；依规定开展时应简化程序、减少频次。 -/
def oversightProjectBarred (hasNationalBasis hasProvincialBasis : Bool) : Bool :=
  !(hasNationalBasis || hasProvincialBasis)

theorem projectsBarredWithoutEitherBasis (national provincial : Bool) :
    oversightProjectBarred national provincial = true ↔
      national = false ∧ provincial = false := by
  cases national <;> cases provincial <;> decide

example : oversightProjectBarred false false = true := by decide
example : oversightProjectBarred false true = false := by decide
example : oversightProjectBarred true false = false := by decide
```

</details>

### [昆山深化两岸产业合作试验区条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105)

索引公布日 2026-05-27，施行日 2026-05-27。

> 第六条　省人民政府支持试验区创新行政管理体制机制，推动试验区与行政区融合发展。
> 省人民政府、苏州市人民政府采用赋权清单形式，在试验区内赋予昆山市人民政府有关省和设区的市经济社会管理权限。对下放的权力事项同步调整监管层级，对委托的权力事项依法履行委托手续，并明确事中事后监管措施。
> 昆山市人民政府行使省级、设区的市经济社会管理权限的具体目录和实施机构，应当向社会公布。

[第 6 条 · 行政赋权方式与公布要求 · 查看 Lean 形式化](昆山深化两岸产业合作试验区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政赋权方式与公布要求。下放事项同步调整监管层级，委托事项依法履行手续并明确事中事后监管措施。权限目录与实施机构应向社会公布。 -/
inductive GrantMethod where
  | delegation | entrustment

def satisfiesGrantRequirements (method : GrantMethod)
    (levelAdjusted proceduresCompleted oversightSpecified
      catalogPublished agencyPublished : Bool) : Bool :=
  (match method with
    | .delegation => levelAdjusted
    | .entrustment => proceduresCompleted && oversightSpecified) &&
  catalogPublished && agencyPublished

theorem entrustmentRequiresProcedureMeasuresAndPublication
    (levelAdjusted proceduresCompleted oversightSpecified catalogPublished agencyPublished : Bool) :
    satisfiesGrantRequirements .entrustment levelAdjusted proceduresCompleted oversightSpecified
      catalogPublished agencyPublished = true ↔
    proceduresCompleted = true ∧ oversightSpecified = true ∧
      catalogPublished = true ∧ agencyPublished = true := by
  simp [satisfiesGrantRequirements, Bool.and_eq_true, and_assoc]

example : satisfiesGrantRequirements .entrustment false true true true true = true := by decide
example : satisfiesGrantRequirements .entrustment true true false true true = false := by decide
```

</details>

> 第十三条　支持试验区开展自然资源管理综合改革试点，在资源节约利用、城市更新改造、土地二级市场监管、生态保护修复等方面先行先试。
> 支持试验区推动土地复合开发利用、用途合理转换，探索增加混合产业用地供给，提升节约集约用地水平。
> 试验区内的企业因产业转型和科技创新，需要建设研发设计以及生产性服务设施的，在符合国土空间规划前提下，可以调整研发设计以及生产性服务设施的用地和建筑面积的控制指标。

[第 13 条 · 研发设计及生产性服务设施指标调整 · 查看 Lean 形式化](昆山深化两岸产业合作试验区条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 研发设计及生产性服务设施指标调整。试验区内企业因产业转型和科技创新确有设施建设需要，且符合国土空间规划时，可以调整相关用地与建筑面积指标。 -/
def eligibleForAreaControlAdjustment
    (enterpriseInZone transformationAndInnovation facilityNeeded compliesWithPlan : Bool) : Bool :=
  enterpriseInZone && transformationAndInnovation && facilityNeeded && compliesWithPlan

theorem planningComplianceRequired
    (enterpriseInZone transformationAndInnovation facilityNeeded : Bool) :
    eligibleForAreaControlAdjustment enterpriseInZone transformationAndInnovation facilityNeeded
      false = false := by
  simp [eligibleForAreaControlAdjustment]

example : eligibleForAreaControlAdjustment true true true true = true := by decide
example : eligibleForAreaControlAdjustment true false true true = false := by decide
```

</details>

### [江苏省12345热线条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef)

索引公布日 2026-03-31，施行日 2026-06-01。

> 第七条　诉求人为了维护自身、他人合法权益或者公共利益，可以就本省行政区域内经济调节、市场监管、社会管理、公共服务、生态环境保护等领域的非紧急诉求事项，通过12345热线提出诉求。
> 诉求事项应当符合法律、法规规定，不得违背公序良俗，不得涉及获取国家秘密、工作秘密、商业秘密、个人隐私、个人信息。

[第 7 条 · 热线诉求提出条件 · 查看 Lean 形式化](江苏省12345热线条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线诉求提出条件。维护法定利益的省内非紧急诉求须符合法律法规与公序良俗，且不得涉及获取条文列明的秘密、隐私和个人信息。 -/
def hotlineRequestEligible (protectsInterests inProvince nonUrgent lawful
    respectsPublicOrder seeksProtectedInformation : Bool) : Prop :=
  protectsInterests = true ∧ inProvince = true ∧ nonUrgent = true ∧ lawful = true ∧
    respectsPublicOrder = true ∧ seeksProtectedInformation = false

theorem protectedInformationBlocksRequest (protectsInterests inProvince nonUrgent lawful
    respectsPublicOrder : Bool) :
    ¬ hotlineRequestEligible protectsInterests inProvince nonUrgent lawful respectsPublicOrder true :=
  fun eligible => Bool.noConfusion eligible.2.2.2.2.2

example : hotlineRequestEligible true true true true true false := by
  unfold hotlineRequestEligible
  decide
example : ¬ hotlineRequestEligible true true false true true false := by
  unfold hotlineRequestEligible
  decide
```

</details>

> 第十三条　法律、法规、部门规章以及国家有关规定对诉求事项办理程序已有规定的，依照其规定执行；没有规定的，承办单位应当按照本单位诉求事项办理流程，及时了解诉求事项具体情况，听取诉求人意见，依法办理诉求事项。
> 诉求事项涉及多个承办单位的，主要承办单位应当牵头协调办理，其他承办单位应当配合。

[第 13 条 · 诉求办理程序与多单位协作 · 查看 Lean 形式化](江苏省12345热线条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 诉求办理程序与多单位协作。已有规定时适用所规定的程序，未有规定时按本单位流程依法办理。多个承办单位涉及同一诉求时，主要单位牵头，其他单位配合。 -/
def hotlineHandlingCompliant (hasPrescribedProcedure followsPrescribedProcedure
    followsUnitProcedure multipleUnits leadCoordinates othersCooperate : Bool) : Prop :=
  (if hasPrescribedProcedure then followsPrescribedProcedure = true
   else followsUnitProcedure = true) ∧
  (multipleUnits = true → leadCoordinates = true ∧ othersCooperate = true)

theorem jointHandlingRequiresLeadAndCooperation
    (hasPrescribedProcedure followsPrescribedProcedure followsUnitProcedure
      leadCoordinates othersCooperate : Bool)
    (compliant : hotlineHandlingCompliant hasPrescribedProcedure followsPrescribedProcedure
      followsUnitProcedure true leadCoordinates othersCooperate) :
    leadCoordinates = true ∧ othersCooperate = true :=
  compliant.2 rfl

example : hotlineHandlingCompliant true true false true true true := by
  unfold hotlineHandlingCompliant
  decide
example : ¬ hotlineHandlingCompliant false false true true true false := by
  unfold hotlineHandlingCompliant
  decide
```

</details>

### [江苏省不动产登记条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第十八条　无民事行为能力人、限制民事行为能力人的不动产登记，应当由其监护人代为申请。
> 监护人代为申请的，应当提供监护人与被监护人的身份证明、有关监护关系等材料；因处分不动产而申请登记的，应当提供为被监护人利益的书面保证。

[第 18 条 · 监护人代为申请不动产登记的材料 · 查看 Lean 形式化](江苏省不动产登记条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监护人代为申请不动产登记的材料。须提交双方身份证明及监护关系等材料，处分不动产还须提交利益书面保证。 -/
def guardianDocumentsComplete (guardianId wardId relationship disposition assurance : Bool) : Bool :=
  guardianId && wardId && relationship && (!disposition || assurance)

theorem dispositionRequiresWrittenAssurance (guardianId wardId relationship : Bool) :
    guardianDocumentsComplete guardianId wardId relationship true false = false := by
  simp [guardianDocumentsComplete]

example : guardianDocumentsComplete true true true false false = true := by decide
example : guardianDocumentsComplete true false true true true = false := by decide
```

</details>

> 第三十二条　不动产登记确有错误，且通过更正登记不能纠正的，不动产登记机构应当撤销不动产登记行为，但不动产权利已由善意第三人取得或者撤销将给公共利益造成重大损害的除外。
> 不动产权利登记

[第 32 条 · 错误不动产登记的撤销义务 · 查看 Lean 形式化](江苏省不动产登记条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 错误不动产登记的撤销义务。确有错误且不能通过更正登记纠正时应撤销，存在善意第三人取得或重大公共利益损害时除外。 -/
def mustRevokeErroneousRegistration (erroneous correctable goodFaithAcquisition publicHarm : Bool) : Bool :=
  erroneous && !correctable && !goodFaithAcquisition && !publicHarm

theorem goodFaithAcquisitionExceptsRevocation (erroneous correctable publicHarm : Bool) :
    mustRevokeErroneousRegistration erroneous correctable true publicHarm = false := by
  simp [mustRevokeErroneousRegistration]

example : mustRevokeErroneousRegistration true false false false = true := by decide
example : mustRevokeErroneousRegistration true false false true = false := by decide
```

</details>

### [江苏省专业技术人员继续教育条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第十五条　专业技术人员脱产或者半脱产参加继续教育的，应当经所在单位同意；学习期间的工资福利待遇应当与在岗人员同等对待，但专业技术人员与本单位另有约定的除外。

[第 15 条 · 脱产或半脱产继续教育待遇 · 查看 Lean 形式化](江苏省专业技术人员继续教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 脱产或半脱产继续教育待遇。脱产或半脱产须单位同意，期间工资福利应与在岗人员同等，另有约定时适用例外。 -/
def requiresEmployerConsent (fullTimeRelease partTimeRelease : Bool) : Bool :=
  fullTimeRelease || partTimeRelease

def requiresEqualPayAndBenefits (fullTimeRelease partTimeRelease separateAgreement : Bool) : Bool :=
  requiresEmployerConsent fullTimeRelease partTimeRelease && !separateAgreement

theorem separateAgreementPreservesConsentRequirement :
    requiresEmployerConsent false true = true ∧
    requiresEqualPayAndBenefits false true true = false := by decide

example : requiresEqualPayAndBenefits true false false = true := by decide
example : requiresEqualPayAndBenefits false false false = false := by decide
```

</details>

> 第二十一条　企业事业单位和其他社会组织继续教育经费在职工教育经费中列支。为开发新技术、研制新产品实施继续教育所需费用，可以在管理费用和项目资金中安排。

[第 21 条 · 继续教育费用列支 · 查看 Lean 形式化](江苏省专业技术人员继续教育条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 继续教育费用列支。单位继续教育费用在职工教育经费中列支，开发新技术或研制新产品所需费用可在管理费用和项目资金中安排。 -/
inductive EducationFundingSource where
  | staffEducation
  | managementExpenses
  | projectFunds

def allowsEducationFunding (forNewTechnology forNewProduct : Bool) :
    EducationFundingSource → Bool
  | .staffEducation => true
  | .managementExpenses | .projectFunds => forNewTechnology || forNewProduct

theorem newProductTrainingMayUseProjectFunds (forNewTechnology : Bool) :
    allowsEducationFunding forNewTechnology true .projectFunds = true := by
  simp [allowsEducationFunding]

example : allowsEducationFunding true false .managementExpenses = true := by decide
example : allowsEducationFunding false false .projectFunds = false := by decide
```

</details>

### [江苏省专利促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd)

索引公布日 2025-01-14，施行日 2025-01-14。

> 第十条　县级以上地方人民政府设立专利专项资金，用于下列事项：
> （一）促进专利实施；
> （二）开展专利宣传和人才培养；
> （三）援助专利维权；
> （四）扶持专利中介服务机构的发展；
> （五）其他专利促进事项。
> 专利专项资金应当专款专用。具体使用管理办法，由县级以上专利行政管理部门会同同级财政部门制定。

[第 10 条 · 专利专项资金用途 · 查看 Lean 形式化](江苏省专利促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专利专项资金用途。专项资金用于促进专利实施、专利宣传和人才培养、专利维权援助、扶持专利中介服务机构或其他专利促进事项，并应专款专用。 -/
def patentFundPurpose
    (implementation outreachOrTraining rightsAssistance intermediarySupport otherPromotion : Bool) : Bool :=
  implementation || outreachOrTraining || rightsAssistance || intermediarySupport || otherPromotion

theorem unlistedPatentExpenseFails :
    patentFundPurpose false false false false false = false := rfl

example : patentFundPurpose false true false false false = true := rfl
example : patentFundPurpose false false false false false ≠ true := by
  unfold patentFundPurpose
  decide
```

</details>

> 第三十二条　专利行政管理部门处理专利纠纷时，根据需要或者当事人的请求，可以组织专家进行咨询论证或者委托有关单位进行技术鉴定。
> 进行技术鉴定的，技术鉴定费用由责任方承担。当事人对技术鉴定费用有约定的，从其约定。

[第 32 条 · 已进行技术鉴定时的费用承担 · 查看 Lean 形式化](江苏省专利促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已进行技术鉴定时的费用承担。技术鉴定费用由责任方承担。当事人有约定时，依约定分配费用。以可选的分配结果表示约定。 -/
def appraisalCostAllocation {Allocation : Type}
    (responsiblePartyAllocation : Allocation) (agreement : Option Allocation) : Allocation :=
  agreement.getD responsiblePartyAllocation

theorem appraisalAgreementControls {Allocation : Type}
    (responsiblePartyAllocation agreedAllocation : Allocation) :
    appraisalCostAllocation responsiblePartyAllocation (some agreedAllocation) = agreedAllocation := rfl

example : appraisalCostAllocation "责任方承担" none = "责任方承担" := rfl
example : appraisalCostAllocation "责任方承担" (some "双方各半") ≠ "责任方承担" := by
  unfold appraisalCostAllocation
  decide
```

</details>

### [江苏省中医药条例](https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4)

索引公布日 2020-07-31，施行日 2020-10-01。

> 第五十九条　县级以上地方人民政府应当将中医药事业发展经费进行预算单列，加大对中医药事业发展的投入力度；落实对政府举办的中医医疗机构投入倾斜政策，制定有利于促进中医医疗机构发挥中医药特色医疗服务的补偿办法。
> 政府安排的中医药事业发展经费，应当专项用于扶持中医药事业的发展。

[第 59 条 · 政府安排的中医药事业发展经费 · 查看 Lean 形式化](江苏省中医药条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府安排的中医药事业发展经费。县级以上地方人民政府应当将中医药事业发展经费预算单列。政府安排的该类经费应专项用于扶持中医药事业发展。 -/
def article59FundingRequirements (separateBudget dedicatedUse : Bool) : Bool :=
  separateBudget && dedicatedUse

theorem separateBudgetStillRequiresDedicatedUse (dedicatedUse : Bool) :
    article59FundingRequirements true dedicatedUse = dedicatedUse := by
  rfl

example : article59FundingRequirements true true = true := by decide
example : article59FundingRequirements true false = false := by decide
```

</details>

> 第六十二条　设区的市人民政府及其有关部门制定基本医疗保险支付政策，县级以上地方人民政府及其有关部门制定药物政策等其他医药卫生政策，应当有中医药主管部门参加。
> 县级以上地方人民政府有关部门应当按照国家规定，将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构范围。省人民政府有关部门应当将符合条件的中医诊疗项目、中成药、中药饮片和医疗机构中药制剂纳入基本医疗保险基金支付范围。

[第 62 条 · 中医药主管部门参与政策制定 · 查看 Lean 形式化](江苏省中医药条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中医药主管部门参与政策制定。设区的市人民政府及其有关部门制定医保支付政策，县级以上地方人民政府及其有关部门制定药物政策等其他医药卫生政策，均应有中医药主管部门参加。 -/
def article62ParticipationRequired
    (municipalPaymentPolicy countyOrHigherOtherHealthPolicy : Bool) : Bool :=
  municipalPaymentPolicy || countyOrHigherOtherHealthPolicy

theorem participationForMunicipalPaymentPolicy (otherHealthPolicy : Bool) :
    article62ParticipationRequired true otherHealthPolicy = true := by
  rfl

example : article62ParticipationRequired false true = true := by decide
example : article62ParticipationRequired false false = false := by decide
```

</details>

### [江苏省中小企业促进条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d)

索引公布日 2021-09-29，施行日 2022-01-01。

> 第二十五条　县级以上地方人民政府对符合国土空间规划和产业政策的中小企业项目用地，应当按照项目建设时序，及时安排年度建设用地计划指标。用地需求面积较大或者分期建设的中小企业工业用地，可以按照一次规划、分期供地的要求，预留发展用地。中小企业用地可以实行弹性年限出让，支持新增工业用地以租赁方式配置。
> 农村集体经济组织可以使用农村集体经营性建设用地兴办中小企业，或者与其他单位、个人以土地使用权入股、联营等形式共同创办中小企业。

[第 25 条 · 中小企业项目用地的年度建设用地计划指标 · 查看 Lean 形式化](江苏省中小企业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小企业项目用地的年度建设用地计划指标。县级以上地方政府对同时符合国土空间规划与产业政策的中小企业项目用地，应按项目建设时序及时安排年度建设用地计划指标。 -/
def AnnualLandQuotaRequired
    (smeProject conformsSpatialPlan conformsIndustrialPolicy : Bool) : Prop :=
  smeProject = true ∧ conformsSpatialPlan = true ∧ conformsIndustrialPolicy = true

theorem land_quota_requires_industrial_policy (smeProject conformsSpatialPlan : Bool) :
    ¬ AnnualLandQuotaRequired smeProject conformsSpatialPlan false := by
  intro wrong
  cases wrong.2.2

example : AnnualLandQuotaRequired true true true := by
  unfold AnnualLandQuotaRequired
  decide

example : ¬ AnnualLandQuotaRequired true false true := by
  unfold AnnualLandQuotaRequired
  decide
```

</details>

> 第二十八条　高等学校毕业生、退役军人和失业人员、残疾人员等创办小型微型企业，按照国家规定享受税收优惠和收费减免。
> 符合条件的创业者和小型微型企业，可以按照规定申请一定额度的创业担保贷款。
> 高等学校毕业生和就业困难人员首次在本省创办小型微型企业，可以按照规定向所在地人力资源社会保障部门申请一次性创业补贴。

[第 28 条 · 一次性创业补贴的申请 · 查看 Lean 形式化](江苏省中小企业促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一次性创业补贴的申请。高校毕业生或就业困难人员首次在本省创办小型微型企业，可以按照规定申请一次性创业补贴。 -/
def StartupSubsidyApplicationEligible
    (graduate employmentDifficulty firstStartup inProvince smallOrMicro : Bool) : Prop :=
  (graduate = true ∨ employmentDifficulty = true) ∧
    firstStartup = true ∧ inProvince = true ∧ smallOrMicro = true

theorem repeat_founding_excludes_startup_subsidy
    (graduate employmentDifficulty inProvince smallOrMicro : Bool) :
    ¬ StartupSubsidyApplicationEligible graduate employmentDifficulty false inProvince smallOrMicro := by
  intro eligible
  cases eligible.2.1

example : StartupSubsidyApplicationEligible false true true true true := by
  unfold StartupSubsidyApplicationEligible
  decide

example : ¬ StartupSubsidyApplicationEligible true false true false true := by
  unfold StartupSubsidyApplicationEligible
  decide
```

</details>

### [江苏省中小学生人身伤害事故预防与处理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888)

索引公布日 2025-03-27，施行日 2025-03-27。

> 第二十九条　因学校教职员工在履行职务中造成学生伤害事故的，学校承担赔偿责任后，可以向有故意或者重大过失的责任人进行追偿。

[第 29 条 · 学校赔偿后的追偿条件 · 查看 Lean 形式化](江苏省中小学生人身伤害事故预防与处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校赔偿后的追偿条件。职务行为造成学生伤害，学校承担赔偿责任后可向故意或重大过失的责任人追偿。 -/
def schoolRecourse (injuryCausedInDuty schoolCompensated intentional grossNegligence : Bool) : Bool :=
  injuryCausedInDuty && schoolCompensated && (intentional || grossNegligence)

theorem grossNegligenceSupportsRecourse (intentional : Bool) :
    schoolRecourse true true intentional true = true := by
  cases intentional <;> decide

example : schoolRecourse true true true false = true := by decide
example : schoolRecourse true false true true = false := by decide
example : schoolRecourse true true false false = false := by decide
```

</details>

> 第三十条　学生因保护他人民事权益使自己受到损害的，由侵权人承担民事责任，受益人可以给予适当补偿；没有侵权人、侵权人逃逸或者无力承担民事责任，受害人请求补偿的，受益人应当给予适当补偿。

[第 30 条 · 受益人的强制补偿条件 · 查看 Lean 形式化](江苏省中小学生人身伤害事故预防与处理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受益人的强制补偿条件。学生为保护他人民事权益受损且请求补偿时，在没有侵权人、侵权人逃逸或者无力担责的情形下，受益人应适当补偿。 -/
def mandatoryCompensation
    (injuredWhileProtectingRights compensationRequested noTortfeasor fled unableToBearLiability : Bool) : Bool :=
  injuredWhileProtectingRights && compensationRequested &&
    (noTortfeasor || fled || unableToBearLiability)

theorem requestRequiredForMandatoryCompensation (injured absent fled unable : Bool) :
    mandatoryCompensation injured false absent fled unable = false := by
  cases injured <;> cases absent <;> cases fled <;> cases unable <;> decide

example : mandatoryCompensation true true false true false = true := by decide
example : mandatoryCompensation true true false false false = false := by decide
```

</details>

### [江苏省乡村振兴促进条例](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213)

索引公布日 2022-11-25，施行日 2023-03-01。

> 第六十六条　县级以上地方人民政府应当建立城乡一体的常住人口社区化管理体制，促进在城镇稳定就业和生活的农民在城镇自愿落户，不得以退出土地承包经营权、宅基地使用权和集体收益分配权等作为农民进城落户的条件。

[第 66 条 · 农民进城落户的权益保障 · 查看 Lean 形式化](江苏省乡村振兴促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农民进城落户的权益保障。不得将退出条文列出的三类权益作为进城落户条件。 -/
def listedSettlementConditionsAllowed
    (requiresContractRightSurrender requiresHomesteadRightSurrender
      requiresCollectiveIncomeRightSurrender : Bool) : Bool :=
  !(requiresContractRightSurrender || requiresHomesteadRightSurrender ||
    requiresCollectiveIncomeRightSurrender)

theorem homestead_surrender_condition_prohibited :
    listedSettlementConditionsAllowed false true false = false := by
  decide

example : listedSettlementConditionsAllowed false false false = true := by decide
example : listedSettlementConditionsAllowed false false true = false := by decide
```

</details>

> 第七十八条　在符合国土空间规划和用途管制的前提下，农村集体经济组织经法定程序可以将废弃的集体公益性建设用地、依法收回的闲置宅基地转变为集体经营性建设用地，依法通过出让、出租等方式由单位或者个人使用。

[第 78 条 · 集体经营性建设用地转换 · 查看 Lean 形式化](江苏省乡村振兴促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体经营性建设用地转换。农村集体经济组织转换条文所列用地，须符合国土空间规划和用途管制，并履行法定程序。 -/
inductive RuralConversionLand where
  | abandonedCollectivePublicWelfareConstruction
  | lawfullyRecoveredIdleHomestead
  | other

def listedLandConversionAllowed (land : RuralConversionLand)
    (spatialPlanCompliant useControlCompliant statutoryProcedure : Bool) : Bool :=
  match land with
  | .abandonedCollectivePublicWelfareConstruction
  | .lawfullyRecoveredIdleHomestead =>
    spatialPlanCompliant && useControlCompliant && statutoryProcedure
  | .other => false

theorem conversion_requires_statutory_procedure (land : RuralConversionLand) :
    listedLandConversionAllowed land true true false = false := by
  cases land <;> decide

example : listedLandConversionAllowed .lawfullyRecoveredIdleHomestead true true true = true := by
  decide
example : listedLandConversionAllowed .abandonedCollectivePublicWelfareConstruction
    true false true = false := by decide
example : listedLandConversionAllowed .other true true true = false := by decide
```

</details>

### [江苏省乡镇人民代表大会工作条例](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9)

索引公布日 2022-07-29，施行日 2022-07-29。

> 第十七条　乡镇人民代表大会举行会议时，主席团或者五分之一以上代表联名，可以提出对本级人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长的罢免案。罢免案应当写明罢免理由。
> 罢免案由主席团交大会审议后，提请大会全体会议表决。

[第 17 条 · 会议期间罢免案的提案主体和理由 · 查看 Lean 形式化](江苏省乡镇人民代表大会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议期间罢免案的提案主体和理由。主席团提出或至少五分之一代表联名，且罢免案写明理由。 -/
def recallProposal (presidium : Bool) (joint total : Nat) (reasons : Bool) : Bool :=
  (presidium || decide (total ≤ 5 * joint)) && reasons

theorem recall_requires_reasons (presidium : Bool) (joint total : Nat) :
    recallProposal presidium joint total false = false := by
  simp [recallProposal]

example : recallProposal false 10 50 true = true := by decide
example : recallProposal false 9 50 true = false := by decide
example : recallProposal true 0 50 false = false := by decide
```

</details>

> 第二十条　乡镇人民代表大会举行会议时，代表十人以上联名可以书面提出对本级人民政府的质询案。质询案应当写明质询对象、质询的问题和内容。
> 质询案由主席团决定交由受质询机关在主席团会议、大会全体会议上口头答复，或者由受质询机关书面答复。

[第 20 条 · 会议期间对本级政府提出书面质询案 · 查看 Lean 形式化](江苏省乡镇人民代表大会工作条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议期间对本级政府提出书面质询案。至少十名代表联名并以书面提出，载明对象、问题和内容。 -/
def inquiryProposal (joint : Nat) (written target question content : Bool) : Bool :=
  decide (10 ≤ joint) && written && target && question && content

theorem inquiry_fails_below_ten (joint : Nat) (written target question content : Bool)
    (h : joint < 10) : inquiryProposal joint written target question content = false := by
  simp [inquiryProposal, Nat.not_le.mpr h]

example : inquiryProposal 10 true true true true = true := by decide
example : inquiryProposal 10 true true true false = false := by decide
example : inquiryProposal 9 true true true true = false := by decide
```

</details>

> 第二十四条　在乡镇人民代表大会闭会期间，主席团会议一般每三个月召开一次，根据实际情况可以临时召开。
> 主席团会议有三分之二以上的主席团成员出席，始得举行。
> 主席团会议由乡镇人民代表大会主席主持；主席因故不能主持会议时，由其委托的副主席或者其他主席团成员主持。
> 主席团举行会议时，可以根据会议内容，通知乡镇人民政府和有关单位负责人列席会议，可以邀请乡镇人民代表大会代表列席会议。

[第 24 条 · 主席团会议出席门槛 · 查看 Lean 形式化](江苏省乡镇人民代表大会工作条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团会议出席门槛。出席成员人数至少为主席团成员总数的三分之二。 -/
def presidiumQuorum (attending total : Nat) : Bool :=
  decide (2 * total ≤ 3 * attending)

theorem quorum_at_boundary (attending total : Nat) (h : 2 * total = 3 * attending) :
    presidiumQuorum attending total = true := by
  simp [presidiumQuorum, h]

example : presidiumQuorum 6 9 = true := by decide
example : presidiumQuorum 6 10 = false := by decide
example : presidiumQuorum 7 10 = true := by decide
```

</details>

### [江苏省云台山风景名胜区管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be)

索引公布日 2007-01-16，施行日 2007-03-01。

> 第十一条　风景区规划一经批准，任何单位和个人不得擅自改变。确需对风景区总体规划中的风景区范围、性质、保护目标、生态资源保护措施、重大建设项目布局、开发利用强度以及风景区的功能结构、空间布局、游客容量进行修改，或者对风景区详细规划进行修改的，应当依法报经原审批机关批准。

[第 11 条 · 经批准的风景区规划修改 · 查看 Lean 形式化](江苏省云台山风景名胜区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准的风景区规划修改。确需修改且涉及总体规划列举事项或详细规划时依法报经原审批机关批准 -/
def needsOriginalApproval (necessary listedGeneralChange detailedChange : Bool) : Bool :=
  necessary && (listedGeneralChange || detailedChange)

theorem necessary_detailed_revision_requires_original_approval (generalChange : Bool) :
    needsOriginalApproval true generalChange true = true := by
  cases generalChange <;> rfl

example : needsOriginalApproval true true false = true := by decide
example : needsOriginalApproval true false false = false := by decide
```

</details>

> 第二十二条　风景区内经批准新建、改建、扩建的建筑物、构筑物和其他设施，不得超出批准的规划用地范围，其布局、高度、体量、造型、色调等应当符合批准文件的要求，并与周围景观和环境相协调。

[第 22 条 · 获批设施的建设要求 · 查看 Lean 形式化](江苏省云台山风景名胜区管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 获批设施的建设要求。须在批准用地范围内、符合批准文件要求且与周围景观环境协调 -/
def meetsConstructionRequirements (withinApprovedLand matchesApproval fitsSurroundings : Bool) : Bool :=
  withinApprovedLand && matchesApproval && fitsSurroundings

theorem outside_approved_land_fails_construction_requirements (conforms fits : Bool) :
    meetsConstructionRequirements false conforms fits = false := by
  rfl

example : meetsConstructionRequirements true true true = true := by decide
example : meetsConstructionRequirements true true false = false := by decide
```

</details>

### [江苏省交通建设工程质量和安全生产监督管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda)

索引公布日 2022-09-29，施行日 2023-01-01。

> 第十条　交通建设工程项目依法实行法人负责制。项目法人或者项目投资主体应当组建或者明确项目建设单位，也可以委托具备条件的单位代建并按照委托合同实施建设管理。

[第 10 条 · 项目建设管理组织 · 查看 Lean 形式化](江苏省交通建设工程质量和安全生产监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目建设管理组织。项目法人或项目投资主体组建或明确项目建设单位，也可以委托具备条件的单位并按合同实施建设管理。 -/
def constructionManagementRoute
    (formed designated delegated eligible contractManagement : Bool) : Bool :=
  formed || designated || (delegated && eligible && contractManagement)

theorem delegatedConstructionRequiresBoth (eligible contractManagement : Bool) :
    constructionManagementRoute false false true eligible contractManagement =
      (eligible && contractManagement) := by
  rfl

example : constructionManagementRoute false true false false false = true := by decide
example : constructionManagementRoute false false true true true = true := by decide
example : constructionManagementRoute false false true false true = false := by decide
```

</details>

> 第三十七条　交通建设工程交工验收前，交通建设工程监督机构应当对建设单位提交的交工验收质量检测报告、设计单位出具的工程设计符合性评价意见、监理单位提交的工程质量评定或者评估报告进行审核，并对工程质量进行验证性检测，出具工程交工质量核验意见。

[第 37 条 · 交工验收前三类文件审核 · 查看 Lean 形式化](江苏省交通建设工程质量和安全生产监督管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交工验收前三类文件审核。监督机构应审核建设单位提交的检测报告、设计单位出具的设计符合性评价意见和监理单位提交的评定或评估报告。 -/
def handoverDocumentsReviewed
    (testReport designOpinion ratingReport assessmentReport : Bool) : Bool :=
  testReport && designOpinion && (ratingReport || assessmentReport)

theorem eitherSupervisionReportSufficesForDocumentReview (rating assessment : Bool) :
    handoverDocumentsReviewed true true rating assessment = (rating || assessment) := by
  rfl

example : handoverDocumentsReviewed true true false true = true := by decide
example : handoverDocumentsReviewed true false true true = false := by decide
example : handoverDocumentsReviewed true true false false = false := by decide
```

</details>

### [江苏省产业技术研究院发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714)

索引公布日 2024-11-28，施行日 2025-01-01。

> 第十六条　支持省产研院、省产研院公司与项目经理及其科研团队建立优势互补、分工明确、风险共担、利益共享的产业技术创新项目实施机制，推动引领产业升级、填补国内空白、解决产业重大技术难题的项目开发、应用和产业化。
> 省产研院可以对产业技术创新项目给予资金支持，约定产业技术创新项目实施阶段目标以及项目终止、资金收回等事项；产业技术创新项目公司依法进行股权融资的，由省产研院公司按照约定获得相应权益。

[第 16 条 · 项目股权融资权益 · 查看 Lean 形式化](江苏省产业技术研究院发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目股权融资权益。产业技术创新项目公司依法开展股权融资时，由省产研院公司按照约定取得相应权益。 -/
def getsAgreedEquity (lawfulEquityFinancing agreedEntitlement : Bool) : Bool :=
  lawfulEquityFinancing && agreedEntitlement

theorem agreed_equity_requires_lawful_financing (financing agreement : Bool) :
    getsAgreedEquity financing agreement = true ↔ financing = true ∧ agreement = true := by
  cases financing <;> cases agreement <;> decide

example : getsAgreedEquity true true = true := by decide
example : getsAgreedEquity true false = false := by decide
```

</details>

> 第三十条　省产研院应当建立健全内部审计、合规性审查、廉洁从业等管理制度，强化内部监督，加强内部控制；实行信息披露和年度报告制度，除依法应当保密的外，重大事项和年度报告及时向社会公开，并接受有关部门和社会的监督。

[第 30 条 · 依法保密的公开例外 · 查看 Lean 形式化](江苏省产业技术研究院发展促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法保密的公开例外。除依法应当保密外，重大事项和年度报告及时向社会公开。 -/
def requiresPublicDisclosure (majorMatter annualReport legallyConfidential : Bool) : Bool :=
  (majorMatter || annualReport) && !legallyConfidential

theorem confidentiality_excludes_disclosure (major report : Bool) :
    requiresPublicDisclosure major report true = false := by
  cases major <;> cases report <;> decide

example : requiresPublicDisclosure false true false = true := by decide
example : requiresPublicDisclosure true false true = false := by decide
```

</details>

### [江苏省人力资源市场条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5)

索引公布日 2025-03-27，施行日 2025-05-01。

> 第二十条　支持人力资源服务机构根据本地区重点产业、重点行业、重要领域等方面的人才需求，提供人才供求对接服务。人力资源服务机构引进高层次人才、高技能人才或者急需紧缺人才的，有条件的地方可以按照规定给予补助。

[第 20 条 · 符合规定的人才引进补助 · 查看 Lean 形式化](江苏省人力资源市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合规定的人才引进补助。地方有条件、符合补助规定且机构引进三类人才之一时，地方可以给予补助。 -/
def talentSubsidy (localCapacity followsRules highLevel highlySkilled shortage : Bool) : Bool :=
  localCapacity && followsRules && (highLevel || highlySkilled || shortage)

theorem subsidyForHighlySkilledTalent (highLevel shortage : Bool) :
    talentSubsidy true true highLevel true shortage = true := by
  cases highLevel <;> rfl

example : talentSubsidy true true false false true = true := rfl
example : talentSubsidy false true true true true = false := rfl
```

</details>

> 第三十五条　人力资源服务机构接受用人单位委托招聘人员的，应当订立协议，要求用人单位提供招聘简章、营业执照或者有关部门批准设立的文件、经办人的身份证件、委托证明，并对用人单位所提供材料的真实性、合法性进行审查。

[第 35 条 · 受托招聘材料与审查 · 查看 Lean 形式化](江苏省人力资源市场条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受托招聘材料与审查。接受用人单位委托招聘时，须订立协议，要求提交全部规定材料，并进行真实性与合法性审查。 -/
def delegatedRecruitment (agreement notice license establishmentApproval handlerId authorization
    authenticityReview legalityReview : Bool) : Bool :=
  agreement && notice && (license || establishmentApproval) && handlerId &&
    authorization && authenticityReview && legalityReview

theorem recruitmentRequiresAgreement (notice license establishmentApproval handlerId authorization
    authenticityReview legalityReview : Bool) :
    delegatedRecruitment false notice license establishmentApproval handlerId authorization
      authenticityReview legalityReview = false := rfl

example : delegatedRecruitment true true false true true true true true = true := rfl
example : delegatedRecruitment true true true false true true true false = false := rfl
```

</details>

### [江苏省人口与计划生育条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第十八条　地方各级人民政府应当按照国家规定将人口与计划生育经费纳入财政预算，保障人口与计划生育工作必要的经费；对经济欠发达地区经费投入给予重点扶持。
> 各级财政、审计部门应当对人口与计划生育经费的使用情况进行监督、检查。

[第 18 条 · 第一款 · 查看 Lean 形式化](江苏省人口与计划生育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。地方各级人民政府应按国家规定纳入财政预算并保障必要经费，对经济欠发达地区还须重点扶持。 -/
def PopulationBudgetRule
    (underdeveloped budgetedAccordingToRules necessaryFunds prioritySupport : Bool) : Prop :=
  budgetedAccordingToRules = true ∧ necessaryFunds = true ∧
    (underdeveloped = true → prioritySupport = true)

theorem underdeveloped_area_requires_budget_funding_and_support
    (budgetedAccordingToRules necessaryFunds prioritySupport : Bool)
    (compliant : PopulationBudgetRule true budgetedAccordingToRules necessaryFunds prioritySupport) :
    budgetedAccordingToRules = true ∧ necessaryFunds = true ∧ prioritySupport = true :=
  ⟨compliant.1, compliant.2.1, compliant.2.2 rfl⟩

example : PopulationBudgetRule false true true false := by
  unfold PopulationBudgetRule
  decide

example : ¬ PopulationBudgetRule true true true false := by
  unfold PopulationBudgetRule
  decide
```

</details>

> 第三十一条　持《独生子女父母光荣证》者，从领证之年起至子女十四周岁止，每年各领取二十元以上的独生子女父母奖励金，或者在领证时按照上述标准一次性领取独生子女父母奖励金。奖励金的具体标准由设区的市人民政府规定。
> 独生子女父母奖励金的领取，按照以下规定执行：
> （一）机关、团体、企业事业单位人员由其所在单位支付；
> （二）农村居民由乡（镇）财政支付，县（市、区）财政给予适当补助；
> （三）其他人员由其户籍所在地的县（市、区）财政支付。

[第 31 条 · 第一款按年领取的法定最低条件 · 查看 Lean 形式化](江苏省人口与计划生育条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款按年领取的法定最低条件。持证人从领证之年起至子女十四周岁止按年领取奖励金，每人每年至少二十元，具体标准另由设区的市人民政府规定。 -/
def AnnualParentAwardFloor
    (holdsCertificate withinPaymentPeriod : Bool) (yuanPerParent : Nat) : Prop :=
  holdsCertificate = true ∧ withinPaymentPeriod = true ∧ 20 ≤ yuanPerParent

theorem annual_parent_award_has_twenty_yuan_floor
    (holdsCertificate withinPaymentPeriod : Bool) (yuanPerParent : Nat)
    (compliant : AnnualParentAwardFloor holdsCertificate withinPaymentPeriod yuanPerParent) :
    20 ≤ yuanPerParent :=
  compliant.2.2

example : AnnualParentAwardFloor true true 20 := by
  unfold AnnualParentAwardFloor
  decide

example : ¬ AnnualParentAwardFloor true true 19 := by
  unfold AnnualParentAwardFloor
  decide

example : ¬ AnnualParentAwardFloor true false 20 := by
  unfold AnnualParentAwardFloor
  decide
```

</details>

### [江苏省人民代表大会专门委员会工作条例（试行）](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949)

索引公布日 1999-02-07。

> 第九条　专门委员会主任委员、副主任委员和委员的人选，由省人民代表大会主席团在代表中提名，大会通过。
> 在省人民代表大会闭会期间，常务委员会可以任免专门委员会的个别副主任委员和部分委员，由主任会议在代表中提名，常务委员会会议通过，并报省人民代表大会下一次会议备案。

[第 9 条 · 闭会期间对专门委员会部分组成人员的任免 · 查看 Lean 形式化](江苏省人民代表大会专门委员会工作条例（试行）.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间对专门委员会部分组成人员的任免。闭会期间可以任免个别副主任委员和部分委员。主任会议在代表中提名，常务委员会会议通过，并报下一次省人民代表大会会议备案。 -/
def recessAppointmentComplete
    (eligiblePosition nominatedByChairs nomineeIsRepresentative approved filedAtNextSession : Bool) : Bool :=
  eligiblePosition && nominatedByChairs && nomineeIsRepresentative && approved && filedAtNextSession

theorem recessAppointment_requires_approval (eligible nominated representative filed : Bool) :
    recessAppointmentComplete eligible nominated representative false filed = false := by
  cases eligible <;> cases nominated <;> cases representative <;> rfl

example : recessAppointmentComplete true true true true true = true := rfl
example : recessAppointmentComplete true true true true false = false := rfl
```

</details>

> 第十三条　专门委员会主任委员、副主任委员不是省人民代表大会常务委员会组成人员的，列席常务委员会会议；专门委员会委员不是常务委员会组成人员的，根据需要可以列席常务委员会会议。

[第 13 条 · 非常务委员会组成人员的列席 · 查看 Lean 形式化](江苏省人民代表大会专门委员会工作条例（试行）.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非常务委员会组成人员的列席。非常务委员会组成人员的主任委员、副主任委员列席常务委员会会议。非常务委员会组成人员的普通委员根据需要可以列席。 -/
def attendanceUnderArticle13
    (standingCommitteeMember chairOrDeputy needed : Bool) : Bool :=
  !standingCommitteeMember && (chairOrDeputy || needed)

theorem ordinaryAttendance_depends_on_need (needed : Bool) :
    attendanceUnderArticle13 false false needed = needed := by
  cases needed <;> rfl

example : attendanceUnderArticle13 false true false = true := rfl
example : attendanceUnderArticle13 false false false = false := rfl
```

</details>

> 第三十条　专门委员会会议由专门委员会主任委员召集和主持；主任委员因故不能出席会议的时候，可以委托一位副主任委员主持。

[第 30 条 · 主任委员不能出席时委托主持 · 查看 Lean 形式化](江苏省人民代表大会专门委员会工作条例（试行）.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主任委员不能出席时委托主持。专门委员会主任委员因故不能出席会议时，可以委托一位副主任委员主持。 -/
def mayPresideByDelegation (chairUnable delegateIsDeputy authorizedByChair : Bool) : Bool :=
  chairUnable && delegateIsDeputy && authorizedByChair

theorem delegation_requires_chair_absence (isDeputy authorized : Bool) :
    mayPresideByDelegation false isDeputy authorized = false := rfl

example : mayPresideByDelegation true true true = true := rfl
example : mayPresideByDelegation true false true = false := rfl
```

</details>

> 第三十一条　专门委员会会议每两个月举行一次。必要时可以临时召集。
> 专门委员会会议必须有全体组成人员的过半数出席，始得举行。

[第 31 条 · 专门委员会会议出席人数 · 查看 Lean 形式化](江苏省人民代表大会专门委员会工作条例（试行）.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专门委员会会议出席人数。出席人数必须超过全体组成人员半数。 -/
def meetsQuorum (total present : Nat) : Prop :=
  total < 2 * present

theorem halfAttendance_is_insufficient (present : Nat) :
    ¬ meetsQuorum (2 * present) present := by
  exact Nat.lt_irrefl (2 * present)

example : meetsQuorum 7 4 := by unfold meetsQuorum; decide
example : ¬ meetsQuorum 8 4 := by unfold meetsQuorum; decide
```

</details>

### [江苏省人民代表大会代表建议、批评和意见处理办法](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad)

索引公布日 2022-07-29，施行日 2022-07-29。

> 第八条　代表建议、批评和意见应当一事一案，做到有情况、有分析、有具体意见。

[第 8 条 · 代表建议、批评和意见的内容要求 · 查看 Lean 形式化](江苏省人民代表大会代表建议、批评和意见处理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表建议、批评和意见的内容要求。代表建议、批评和意见应一事一案，并具备情况、分析和具体意见。 -/
def submissionMeetsContentRequirements (singleMatter hasFacts hasAnalysis hasSpecificOpinion : Bool) : Bool :=
  singleMatter && hasFacts && hasAnalysis && hasSpecificOpinion

theorem submissionWithoutAnalysisFails (singleMatter hasFacts hasSpecificOpinion : Bool) :
    submissionMeetsContentRequirements singleMatter hasFacts false hasSpecificOpinion = false := by
  simp [submissionMeetsContentRequirements]

example : submissionMeetsContentRequirements true true true true = true := by decide
example : submissionMeetsContentRequirements false true true true = false := by decide
```

</details>

> 第十八条　承办单位对代表建议、批评和意见，应当按照下列要求办理：
> （一）符合法律、法规和政策规定，有条件解决的问题，应当及时解决并明确答复代表；
> （二）应当解决但因客观条件限制一时难以解决的问题，应当先向代表如实说明情况，并明确办理时限，采取有效措施，创造条件解决，在妥善解决后再答复代表；
> （三）不符合法律、法规和政策规定，确实不能解决的问题，应当向代表说明情况，作出解释。

[第 18 条 · 代表建议、批评和意见的分类办理 · 查看 Lean 形式化](江苏省人民代表大会代表建议、批评和意见处理办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表建议、批评和意见的分类办理。分别建模合规且有条件解决、应解决但受客观条件限制、以及不合规且确实不能解决三类案件的答复义务。 -/
inductive HandlingCase where
  | compliantAndFeasible
  | dueButTemporarilyConstrained
  | noncompliantAndUnresolvable

inductive HandlingAction where
  | solvePromptly
  | giveClearReply
  | explainCircumstancesFirst
  | specifyDeadline
  | takeMeasuresToEnableResolution
  | replyAfterResolution
  | explainInability
  deriving DecidableEq

def requiredHandlingActions : HandlingCase → List HandlingAction
  | .compliantAndFeasible => [.solvePromptly, .giveClearReply]
  | .dueButTemporarilyConstrained =>
      [.explainCircumstancesFirst, .specifyDeadline, .takeMeasuresToEnableResolution, .replyAfterResolution]
  | .noncompliantAndUnresolvable => [.explainInability]

theorem constrainedCaseRequiresDeadline :
    HandlingAction.specifyDeadline ∈ requiredHandlingActions .dueButTemporarilyConstrained := by decide

example : HandlingAction.solvePromptly ∈ requiredHandlingActions .compliantAndFeasible := by decide
example : HandlingAction.specifyDeadline ∉ requiredHandlingActions .noncompliantAndUnresolvable := by decide
```

</details>

### [江苏省人民代表大会代表议案处理办法](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821)

索引公布日 2025-01-22，施行日 2025-03-01。

> 第二条　代表依法提出议案是宪法、法律赋予代表参与管理地方国家事务的权利，是执行代表职务的重要形式。
> 本办法所称代表议案，是指十名以上代表联名，向省人民代表大会提出的属于省人民代表大会职权范围内的议事原案。

[第 2 条 · 代表议案的定义条件 · 查看 Lean 形式化](江苏省人民代表大会代表议案处理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表议案的定义条件。议事原案须由至少十名代表联名，向省人大提出并属于其职权范围。 -/
def isRepresentativeMotion (signatories : Nat)
    (submittedToCongress withinCongressAuthority : Bool) : Bool :=
  decide (10 ≤ signatories) && submittedToCongress && withinCongressAuthority

theorem insufficient_signatories_exclude_representative_motion (signatories : Nat)
    (submittedToCongress withinCongressAuthority : Bool) (belowMinimum : signatories < 10) :
    isRepresentativeMotion signatories submittedToCongress withinCongressAuthority = false := by
  have notEnough : ¬ (10 ≤ signatories) := by omega
  simp [isRepresentativeMotion, notEnough]

example : isRepresentativeMotion 10 true true = true := by decide
example : isRepresentativeMotion 9 true true = false := by decide
example : isRepresentativeMotion 10 true false = false := by decide
```

</details>

> 第二十一条　代表议案审议结果或者处理意见的报告以及办理情况报告，应当印发下次省人民代表大会会议；除依法不予公开的外，应当通过《江苏省人民代表大会常务委员会公报》、江苏人大网等向社会公开。

[第 21 条 · 审议、处理及办理报告的印发和公开 · 查看 Lean 形式化](江苏省人民代表大会代表议案处理办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审议、处理及办理报告的印发和公开。范围内的报告应印发下次省人大会议，并在无法定不公开情形时向社会公开。 -/
def reportObligations (lawfullyWithheld : Bool) : Bool × Bool :=
  (true, !lawfullyWithheld)

theorem lawful_nondisclosure_preserves_distribution (lawfullyWithheld : Bool)
    (exceptionApplies : lawfullyWithheld = true) :
    reportObligations lawfullyWithheld = (true, false) := by
  simp [reportObligations, exceptionApplies]

example : (reportObligations false).2 = true := by decide
example : (reportObligations true).2 = false := by decide
```

</details>

### [江苏省人民代表大会常务委员会联系省人民代表大会代表办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7)

索引公布日 2006-01-12。

> 第五条　省人大常委会建立常委会组成人员联系代表制度。省人大常委会组成人员每人至少与两名在基层工作的省人大代表保持经常联系。
> 省人大常委会组成人员到基层进行调研、视察、执法检查时，通过个别走访、召开座谈会等方式联系当地的省人大代表，听取意见。

[第 5 条 · 组成人员联系基层代表 · 查看 Lean 形式化](江苏省人民代表大会常务委员会联系省人民代表大会代表办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组成人员联系基层代表。省人大常委会每名组成人员至少与两名在基层工作的省人大代表保持经常联系。 -/
def enoughRegularGrassrootsContacts (distinctEligibleRepresentatives : Nat) : Bool :=
  decide (2 ≤ distinctEligibleRepresentatives)

theorem oneRegularGrassrootsContactInsufficient :
    enoughRegularGrassrootsContacts 1 = false := by decide

example : enoughRegularGrassrootsContacts 2 = true := by decide
example : enoughRegularGrassrootsContacts 0 = false := by decide
```

</details>

> 第十九条　省人大常委会为省人大代表在闭会期间的代表活动提供必要的活动经费。省人大代表依法参加各项代表活动，执行代表职务，其所在单位应当给予时间保障，按照正常出勤对待，享受所在单位的工资、奖金和其他福利待遇。

[第 19 条 · 闭会期间经费和代表所在单位保障 · 查看 Lean 形式化](江苏省人民代表大会常务委员会联系省人民代表大会代表办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间经费和代表所在单位保障。闭会期间的代表活动由省人大常委会提供必要活动经费。代表依法执行代表职务时，所在单位应给予时间保障、按正常出勤对待并保障工资、奖金及其他福利。 -/
def representativeActivityDutiesMet
    (recessActivity necessaryFunds lawfulDuty timeProvided normalAttendance
      salaryProvided bonusProvided otherBenefitsProvided : Bool) : Bool :=
  (!recessActivity || necessaryFunds) &&
    (!lawfulDuty ||
      (timeProvided && normalAttendance && salaryProvided && bonusProvided &&
        otherBenefitsProvided))

theorem bonusStillRequiredWithTimeAndAttendance :
    representativeActivityDutiesMet true true true true true true false true = false := by decide

example : representativeActivityDutiesMet true true true true true true true true = true := by decide
example : representativeActivityDutiesMet true false true true true true true true = false := by decide
```

</details>

### [江苏省人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e)

索引公布日 2022-07-29，施行日 2022-07-29。

> 第二十一条　提请常务委员会会议审议的议案，应当在会议召开十日前提交常务委员会。
> 临时召集的常务委员会会议不适用前款规定。
> 向常务委员会提出议案，应当同时提出议案文本和说明。

[第 21 条 · 常委会会议议案的送交时间和文件 · 查看 Lean 形式化](江苏省人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议议案的送交时间和文件。一般会议须提前至少十日提交议案；临时召集免于该期限，文本和说明仍须同时提交。 -/
def submissionMeetsArticle21
    (specialMeeting : Bool) (daysBefore : Nat)
    (textProvided explanationProvided : Bool) : Bool :=
  (specialMeeting || decide (10 ≤ daysBefore)) && textProvided && explanationProvided

theorem special_meeting_still_needs_explanation (daysBefore : Nat) (textProvided : Bool) :
    submissionMeetsArticle21 true daysBefore textProvided false = false := by
  simp [submissionMeetsArticle21]

example : submissionMeetsArticle21 false 10 true true = true := by decide
example : submissionMeetsArticle21 false 9 true true = false := by decide
example : submissionMeetsArticle21 true 0 true true = true := by decide
```

</details>

> 第四十四条　在常务委员会会议期间，常务委员会组成人员五人以上联名，可以向常务委员会书面提出对省人民政府及其工作部门和省监察委员会、省高级人民法院、省人民检察院的质询案。
> 质询案必须写明质询对象、质询的问题和内容。

[第 44 条 · 常委会组成人员书面联名质询 · 查看 Lean 形式化](江苏省人民代表大会常务委员会议事规则.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会组成人员书面联名质询。会议期间至少五名组成人员可以书面联名向常委会提出质询案，须写明条文范围内的质询对象、问题及内容。 -/
def inquirySubmissionMet
    (duringMeeting : Bool) (signers : Nat) (written submittedToCommittee : Bool)
    (listedTarget targetStated questionStated contentStated : Bool) : Bool :=
  decide (5 ≤ signers) && duringMeeting && written && submittedToCommittee &&
    listedTarget && targetStated && questionStated && contentStated

theorem fewer_than_five_members_fails (signers : Nat) (tooFew : signers < 5) :
    inquirySubmissionMet true signers true true true true true true = false := by
  have belowMinimum : ¬ 5 ≤ signers := Nat.not_le_of_lt tooFew
  simp [inquirySubmissionMet, belowMinimum]

example : inquirySubmissionMet true 5 true true true true true true = true := by decide
example : inquirySubmissionMet true 4 true true true true true true = false := by decide
example : inquirySubmissionMet true 5 true true true true false true = false := by decide
```

</details>

### [江苏省人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92)

索引公布日 2022-01-23，施行日 2022-01-23。

> 第五条　省人民代表大会会议每年至少举行一次，一般于第一季度举行。会议召开的日期由省人民代表大会常务委员会决定并予以公布。
> 遇有特殊情况，省人民代表大会常务委员会可以决定适当提前或者推迟召开会议；提前或者推迟召开会议的日期未能在当次会议上决定的，常务委员会可以另行决定或者授权主任会议决定，并予以公布。
> 省人民代表大会常务委员会认为必要，或者经过五分之一以上代表提议，可以临时召集省人民代表大会会议。

[第 5 条 · 省人民代表大会临时会议的召集条件 · 查看 Lean 形式化](江苏省人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省人民代表大会临时会议的召集条件。常委会认为必要，或者提议代表数达到代表总数五分之一，即可临时召集。代表总数按正整数处理，签名人数作为实际提议代表人数。 -/
def extraordinaryMeetingAllowed (committeeFindsNecessary : Bool)
    (proposingRepresentatives totalRepresentatives : Nat) : Bool :=
  committeeFindsNecessary || (decide (0 < totalRepresentatives) &&
    decide (totalRepresentatives ≤ 5 * proposingRepresentatives))

theorem oneFifthProposalAllowsExtraordinaryMeeting (proposingRepresentatives totalRepresentatives : Nat)
    (positiveTotal : 0 < totalRepresentatives)
    (thresholdMet : totalRepresentatives ≤ 5 * proposingRepresentatives) :
    extraordinaryMeetingAllowed false proposingRepresentatives totalRepresentatives = true := by
  simp [extraordinaryMeetingAllowed, positiveTotal, thresholdMet]

example : extraordinaryMeetingAllowed false 20 100 = true := by decide
example : extraordinaryMeetingAllowed false 20 101 = false := by decide
example : extraordinaryMeetingAllowed true 0 101 = true := by decide
```

</details>

> 第五十五条　省人民代表大会会议期间，代表十人以上联名，可以书面提出对省人民政府及其各部门、省监察委员会、省高级人民法院、省人民检察院的质询案。
> 质询案应当写明质询的对象、质询的问题和内容。

[第 55 条 · 会议期间提出质询案的形式条件 · 查看 Lean 形式化](江苏省人民代表大会议事规则.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议期间提出质询案的形式条件。会议期间由十名以上代表联名针对法定机关书面提出，载明质询对象、问题和内容。 -/
def inquiryMeetsFilingConditions (signatories : Nat)
    (duringSession inWriting eligibleTarget namesTarget statesQuestion statesContent : Bool) : Bool :=
  decide (10 ≤ signatories) && duringSession && inWriting && eligibleTarget &&
    namesTarget && statesQuestion && statesContent

theorem nineSignatoriesCannotSubmitInquiry
    (duringSession inWriting eligibleTarget namesTarget statesQuestion statesContent : Bool) :
    inquiryMeetsFilingConditions 9 duringSession inWriting eligibleTarget namesTarget
      statesQuestion statesContent = false := by
  have belowThreshold : ¬ (10 ≤ (9 : Nat)) := by decide
  simp [inquiryMeetsFilingConditions, belowThreshold]

example : inquiryMeetsFilingConditions 10 true true true true true true = true := by decide
example : inquiryMeetsFilingConditions 10 true true true true false true = false := by decide
example : inquiryMeetsFilingConditions 9 true true true true true true = false := by decide
```

</details>

### [江苏省人民调解条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6)

索引公布日 2015-07-31。

> 第十八条　人民调解员应当由成年公民担任，并具备下列条件：
> （一）遵守法律、法规和政策；
> （二）品行端正，办事公道；
> （三）有群众威信，热心人民调解工作；
> （四）有一定的法律知识、政策水平和调解能力。
> 担任专业性、行业性人民调解委员会的人民调解员应当具备相关专业知识或者经历。

[第 18 条 · 人民调解员资格 · 查看 Lean 形式化](江苏省人民调解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民调解员资格。成年公民须具备四项基本条件，专业性、行业性调解员还须具有相关专业知识或经历。 -/
def MediatorEligible (adultCitizen lawAbiding uprightAndFair respectedAndWilling
    legalPolicyAndMediationCompetence specialist relatedKnowledge relatedExperience : Bool) : Prop :=
  adultCitizen = true ∧ lawAbiding = true ∧ uprightAndFair = true ∧
    respectedAndWilling = true ∧ legalPolicyAndMediationCompetence = true ∧
    (specialist = true → relatedKnowledge = true ∨ relatedExperience = true)

theorem specialist_ineligible_without_knowledge_or_experience :
    ¬ MediatorEligible true true true true true true false false := by
  unfold MediatorEligible
  decide

example : MediatorEligible true true true true true true false true := by
  unfold MediatorEligible
  decide

example : ¬ MediatorEligible false true true true true false true true := by
  unfold MediatorEligible
  decide
```

</details>

> 第三十一条　经调解解决的纠纷，人民调解委员会应当制作人民调解协议书。
> 无履行义务或者义务已即时履行的纠纷，可以不制作人民调解协议书，由人民调解员将协议内容等调解情况记录在案。但当事人要求制作人民调解协议书的应当制作。

[第 31 条 · 人民调解协议书制作 · 查看 Lean 形式化](江苏省人民调解条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民调解协议书制作。经调解解决的纠纷原则上应制作协议书，无履行义务或已即时履行时可记录在案，但当事人要求制作时仍须制作。 -/
def WrittenAgreementRequired (resolved noDuty performedImmediately requested : Bool) : Prop :=
  resolved = true ∧ (requested = true ∨ (noDuty = false ∧ performedImmediately = false))

theorem request_overrides_immediate_performance (noDuty : Bool) :
    WrittenAgreementRequired true noDuty true true := by
  exact ⟨rfl, Or.inl rfl⟩

example : WrittenAgreementRequired true false false false := by
  unfold WrittenAgreementRequired
  decide

example : ¬ WrittenAgreementRequired true false true false := by
  unfold WrittenAgreementRequired
  decide
```

</details>

### [江苏省企业事业单位内部治安保卫条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第六条　对落实治安防范措施，执行治安保卫工作制度，在单位内部治安保卫工作中取得显著成绩的单位和个人，地方人民政府、公安机关和有关部门应当给予奖励。

[第 6 条 · 全文，仅建模奖励条件 · 查看 Lean 形式化](江苏省企业事业单位内部治安保卫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文，仅建模奖励条件。单位和个人满足条文列举的条件时，地方人民政府、公安机关和有关部门应当给予奖励。 -/
def article6RewardDue (firstCondition secondCondition significantAchievement : Bool) : Bool :=
  firstCondition && secondCondition && significantAchievement

theorem article6AchievementRequired (firstCondition secondCondition : Bool) :
    article6RewardDue firstCondition secondCondition false = false := by
  cases firstCondition <;> cases secondCondition <;> rfl

example : article6RewardDue true true true = true := rfl
example : article6RewardDue false true true = false := rfl
```

</details>

> 第十九条　单位可以根据内部治安保卫工作需要，招用保安员从事本单位门卫、巡逻、守护等安全防范工作，也可以将保安服务外包给保安服务公司，或者将保安服务作为物业服务的一部分外包给物业服务企业。
> 保安员应当依法取得保安员证，持证上岗。

[第 19 条 · 第二款，仅建模人员持证要求 · 查看 Lean 形式化](江苏省企业事业单位内部治安保卫条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，仅建模人员持证要求。保安员依法取得保安员证并持证上岗。 -/
def article19CredentialCompliance (lawfullyObtained carriesOnDuty : Bool) : Bool :=
  lawfullyObtained && carriesOnDuty

theorem article19AcquisitionAloneInsufficient :
    article19CredentialCompliance true false = false := rfl

example : article19CredentialCompliance true true = true := rfl
example : article19CredentialCompliance false true = false := rfl
```

</details>

### [江苏省企业技术进步条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931)

索引公布日 2014-07-25。

> 第十九条　企业独自设立或者联合建立的研究开发机构，被国家、省认定为企业技术中心、工程技术研究中心或者工程中心的，可以按照规定向有关部门申请资金支持和奖励。

[第 19 条 · 研发机构资金支持和奖励申请 · 查看 Lean 形式化](江苏省企业技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 研发机构资金支持和奖励申请。企业独设或联建的研发机构经国家或省认定为列举中心之一，可以按规定申请。 -/
inductive Article19Formation where
  | soleEnterprise | jointEnterprise | other

inductive Article19RecognizingAuthority where
  | national | provincial | other

inductive Article19Center where
  | enterpriseTechnology | engineeringResearch | engineering | other

def Article19MayApply (formation : Article19Formation)
    (authority : Article19RecognizingAuthority) (center : Article19Center) : Bool :=
  match formation, authority, center with
  | .other, _, _ | _, .other, _ | _, _, .other => false
  | _, _, _ => true

theorem jointProvincialEngineeringCenterMayApply :
    Article19MayApply .jointEnterprise .provincial .engineering = true := rfl

example : Article19MayApply .soleEnterprise .national .enterpriseTechnology = true := rfl
example : Article19MayApply .jointEnterprise .other .engineeringResearch = false := rfl
```

</details>

> 第二十一条　支持企业推广和应用新技术、新产品、新工艺，对重点示范应用工程项目给予奖励和补助。
> 纳入政府采购目录的重点推广应用的新技术、新产品，其性能、技术等指标能够满足政府采购需求的，政府采购应当优先购买；首次投放市场的，政府采购应当率先购买。

[第 21 条 · 政府采购优先和率先购买 · 查看 Lean 形式化](江苏省企业技术进步条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府采购优先和率先购买。目录中的重点推广新技术或新产品满足采购需求时应优先购买，且首次投放市场时应率先购买。 -/
def Article21PriorityPurchase (listed promotedNewTechnologyOrProduct meetsDemand : Bool) : Bool :=
  listed && promotedNewTechnologyOrProduct && meetsDemand

def Article21FirstPurchase (listed promotedNewTechnologyOrProduct meetsDemand firstMarketEntry : Bool) : Bool :=
  Article21PriorityPurchase listed promotedNewTechnologyOrProduct meetsDemand && firstMarketEntry

theorem firstMarketEntryTriggersBothPurchasingDuties :
    Article21PriorityPurchase true true true = true ∧
      Article21FirstPurchase true true true true = true := by decide

example : Article21PriorityPurchase true true true = true := rfl
example : Article21FirstPurchase true true true false = false := rfl
example : Article21FirstPurchase true true false true = false := rfl
```

</details>

### [江苏省企业民主管理条例](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141)

索引公布日 2020-07-31，施行日 2020-07-31。

> 第十一条　职工代表大会每届任期与企业工会相同，为三年或者五年。
> 经上一级工会同意，职工代表大会可以提前或者延期换届，但提前或者延期换届时间不得超过半年。

[第 11 条 · 职工代表大会的任期和提前、延期换届 · 查看 Lean 形式化](江苏省企业民主管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工代表大会的任期和提前、延期换届。任期须与企业工会相同且为三年或者五年。提前或延期换届须经上一级工会同意，幅度最多六个月。 -/
def validCongressTerm (congressYears unionYears : Nat) : Bool :=
  decide (congressYears = unionYears ∧ (congressYears = 3 ∨ congressYears = 5))

def permitsElectionAdjustment (unionApproval : Bool) (months : Nat) : Bool :=
  unionApproval && decide (months ≤ 6)

theorem approved_election_adjustment_within_limit {months : Nat}
    (withinLimit : months ≤ 6) :
    permitsElectionAdjustment true months = true := by
  simp [permitsElectionAdjustment, withinLimit]

example : validCongressTerm 5 5 = true := by decide
example : validCongressTerm 3 5 = false := by decide
example : permitsElectionAdjustment true 6 = true := by decide
example : permitsElectionAdjustment true 7 = false := by decide
example : permitsElectionAdjustment false 3 = false := by decide
```

</details>

> 第十二条　职工代表大会每年至少召开一次，会议议题由企业工会听取职工意见后与企业经营者协商确定。
> 经三分之一以上职工代表大会代表或者企业工会、企业经营者提议，可以临时召集职工代表大会。

[第 12 条 · 职工代表大会最低召开频次和临时召集的提议条件 · 查看 Lean 形式化](江苏省企业民主管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工代表大会最低召开频次和临时召集的提议条件。每年召开至少一次。临时召集可由至少三分之一的代表提议，或者由企业工会或企业经营者提议。代表人数按有效人数输入。 -/
def meetsAnnualCongressFrequency (annualMeetings : Nat) : Bool :=
  decide (1 ≤ annualMeetings)

def permitsExtraCongress (delegates proposing : Nat) (unionProposal operatorProposal : Bool) :
    Bool :=
  decide (0 < delegates ∧ delegates ≤ 3 * proposing) || unionProposal || operatorProposal

theorem representative_third_suffices {delegates proposing : Nat}
    (positive : 0 < delegates) (threshold : delegates ≤ 3 * proposing) :
    permitsExtraCongress delegates proposing false false = true := by
  simp [permitsExtraCongress, positive, threshold]

example : permitsExtraCongress 12 4 false false = true := by decide
example : permitsExtraCongress 13 4 false false = false := by decide
example : permitsExtraCongress 13 0 true false = true := by decide
example : meetsAnnualCongressFrequency 0 = false := by decide
example : meetsAnnualCongressFrequency 1 = true := by decide
```

</details>

### [江苏省优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d)

索引公布日 2020-11-27，施行日 2021-01-01。

> 第六十四条　建立健全跨部门、跨区域行政执法联动响应、协作机制和专业支撑机制，实现违法线索互联、监管标准互通、处理结果互认。同一部门的日常监督检查原则上应当合并进行；不同部门的日常监督检查能够合并进行的，由本级人民政府组织有关部门实施联合检查。
> 在相关领域实行综合行政执法，按照国家和省有关规定整合精简现有执法队伍，推进行政执法权限和力量向基层延伸和下沉，减少执法主体和执法层级，防止多头多层重复执法。

[第 64 条 · 第一款不同部门日常监督检查 · 查看 Lean 形式化](江苏省优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款不同部门日常监督检查。不同部门的日常监督检查能够合并时，由本级人民政府组织有关部门实施联合检查。 -/
def requiresGovernmentOrganizedJointInspection (differentDepartments mergeable : Bool) : Bool :=
  differentDepartments && mergeable

theorem mergeableCrossDepartmentInspectionsRequireJointInspection
    (differentDepartments mergeable : Bool) :
    requiresGovernmentOrganizedJointInspection differentDepartments mergeable = true ↔
      differentDepartments = true ∧ mergeable = true := by
  cases differentDepartments <;> cases mergeable <;> decide

example : requiresGovernmentOrganizedJointInspection true true = true := by decide
example : requiresGovernmentOrganizedJointInspection true false = false := by decide
example : requiresGovernmentOrganizedJointInspection false true = false := by decide
```

</details>

> 第六十五条　除涉及国家秘密、商业秘密、个人隐私等依法不予公开的信息外，地方各级人民政府和有关部门应当将行政执法职责、依据、程序、结果等信息依法及时向社会公开。
> 对行政执法的启动、调查取证、审核决定、送达执行等全过程通过文字或者音像进行记录，做到执法全过程留痕和可回溯管理。
> 重大行政执法决定应当经过法制审核，未经法制审核或者审核未通过的，不得作出决定。

[第 65 条 · 第三款重大行政执法决定法制审核 · 查看 Lean 形式化](江苏省优化营商环境条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款重大行政执法决定法制审核。重大行政执法决定未经法制审核或者审核未通过，不得作出。 -/
def meetsLegalReviewRequirement (major reviewed passed : Bool) : Bool :=
  !major || (reviewed && passed)

theorem majorDecisionRequiresCompletedAndPassedReview (reviewed passed : Bool) :
    meetsLegalReviewRequirement true reviewed passed = true ↔
      reviewed = true ∧ passed = true := by
  cases reviewed <;> cases passed <;> decide

example : meetsLegalReviewRequirement true true true = true := by decide
example : meetsLegalReviewRequirement true false false = false := by decide
example : meetsLegalReviewRequirement true true false = false := by decide
```

</details>

### [江苏省传统工艺美术保护和发展条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd)

索引公布日 2025-09-30，施行日 2025-12-01。

> 第二条　本省行政区域内传统工艺美术保护、发展以及相关管理活动，适用本条例。传统工艺美术被列入非物质文化遗产代表性项目名录的，还应当适用非物质文化遗产保护相关法律、法规的规定。
> 本条例所称传统工艺美术，是指历史悠久、技艺精湛、世代相传，有完整的工艺流程，主要采用天然或者传统的原材料制作，具有鲜明的民族风格和地方特色，在国内外享有声誉的手工艺品种和技艺。

[第 2 条 · 本省传统工艺美术保护、发展及相关管理活动的法律适用 · 查看 Lean 形式化](江苏省传统工艺美术保护和发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本省传统工艺美术保护、发展及相关管理活动的法律适用。以活动在本省且属于本条所列事项为适用前提，按是否列入非物质文化遗产代表性项目名录区分法律适用。 -/
inductive CraftProtection where
  | outsideScope
  | provincialRegulation
  | both
  deriving DecidableEq

def craftProtection (inProvince coveredActivity listed : Bool) : CraftProtection :=
  if inProvince && coveredActivity then
    if listed then .both else .provincialRegulation
  else .outsideScope

theorem listedCraftReceivesBothProtections (inProvince coveredActivity listed : Bool)
    (hProvince : inProvince = true) (hActivity : coveredActivity = true)
    (hListed : listed = true) :
    craftProtection inProvince coveredActivity listed = .both := by
  simp [craftProtection, hProvince, hActivity, hListed]

example : craftProtection true true true = .both := by decide
example : craftProtection true true false ≠ .both := by decide
example : craftProtection false true true = .outsideScope := by decide
```

</details>

> 第二十三条　省工艺美术大师、省工艺美术名人应当通过下列方式在传统工艺美术保护和发展中发挥引领带动作用：
> （一）开展技艺传授、艺术创作、学术研究等活动；
> （二）收集、整理、保存与传统工艺美术品种和技艺相关的实物、资料；
> （三）参加传统工艺美术传承发展的社会公益性活动。

[第 23 条 · 省工艺美术大师和省工艺美术名人的引领带动义务 · 查看 Lean 形式化](江苏省传统工艺美术保护和发展条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省工艺美术大师和省工艺美术名人的引领带动义务。按三项分别记录所列活动的履行情况，第一项可由所列例示及同类活动满足，第二项整体记录对相关实物和资料的收集、整理及保存。 -/
inductive CraftTitle where
  | provincialMaster
  | provincialNotable
  deriving DecidableEq

def fulfillsCraftLeadership (_title : CraftTitle)
    (professionalActivity preservesMaterials publicService : Bool) : Bool :=
  professionalActivity && preservesMaterials && publicService

theorem omittingPublicServiceLeavesLeadershipIncomplete (title : CraftTitle)
    (professionalActivity preservesMaterials : Bool) :
    fulfillsCraftLeadership title professionalActivity preservesMaterials false = false := by
  simp [fulfillsCraftLeadership]

example : fulfillsCraftLeadership .provincialMaster true true true = true := by decide
example : fulfillsCraftLeadership .provincialNotable true true false = false := by decide
```

</details>

### [江苏省促进和保护外商投资条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715)

索引公布日 2023-09-27，施行日 2024-01-01。

> 第八条　外商投资企业可以依法成立商会、协会。除法律、法规另有规定外，外商投资企业有权自主决定参加或者退出商会、协会，任何单位和个人不得干预。
> 商会、协会应当依照法律、法规和章程的规定，加强行业自律，及时反映会员诉求，为会员提供相关服务，维护会员合法权益。

[第 8 条 · 第一款结社自主权 · 查看 Lean 形式化](江苏省促进和保护外商投资条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款结社自主权。外商投资企业参加或退出商会、协会，法律、法规未另有规定时受本款保护。 -/
def associationChoiceProtected (foreignInvested joins withdraws legalException : Bool) : Bool :=
  foreignInvested && (joins || withdraws) && !legalException

def associationInterferenceProhibited
    (foreignInvested joins withdraws legalException interferes : Bool) : Bool :=
  associationChoiceProtected foreignInvested joins withdraws legalException && interferes

theorem membershipDecisionProtection (joins withdraws : Bool)
    (h : joins = true ∨ withdraws = true) :
    associationChoiceProtected true joins withdraws false = true ∧
    associationInterferenceProhibited true joins withdraws false true = true := by
  rcases h with h | h
  · simp [associationChoiceProtected, associationInterferenceProhibited, h]
  · simp [associationChoiceProtected, associationInterferenceProhibited, h]

example : associationInterferenceProhibited true false true false true = true := by decide
example : associationInterferenceProhibited true true false true true = false := by decide
```

</details>

> 第二十八条　对外国投资者、外商投资企业违反法律、法规的行为，有关部门应当依法查处，并按照国家有关规定纳入信用信息系统。外国投资者、外商投资企业违法行为轻微并及时改正，没有造成危害后果的，可以采取约谈、教育等措施，依法不予行政处罚；初次违法且危害后果轻微并及时改正的，可以不予行政处罚。

[第 28 条 · 第二款不予行政处罚的条件 · 查看 Lean 形式化](江苏省促进和保护外商投资条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款不予行政处罚的条件。分别建模违法轻微且无危害后果的路径，以及初次违法且危害后果轻微的路径，两者均须及时改正。 -/
def article28WaiverAvailable
    (coveredParty minorViolation timelyCorrection noHarm firstViolation minorHarm : Bool) : Bool :=
  coveredParty && timelyCorrection &&
    ((minorViolation && noHarm) || (firstViolation && minorHarm))

theorem repeatViolationWaiverConditions (coveredParty minorViolation timelyCorrection noHarm minorHarm : Bool) :
    article28WaiverAvailable coveredParty minorViolation timelyCorrection noHarm false minorHarm = true ↔
      coveredParty = true ∧ timelyCorrection = true ∧ minorViolation = true ∧ noHarm = true := by
  simp [article28WaiverAvailable, and_assoc]

example : article28WaiverAvailable true false true false true true = true := by decide
example : article28WaiverAvailable true true false true true false = false := by decide
```

</details>

### [江苏省促进政务服务便利化条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28)

索引公布日 2020-05-15，施行日 2020-07-01。

> 第十六条　行政机关办理政务服务事项，除法律、法规或者国务院决定另有规定外，不得要求申请人提供证明材料。
> 对可以通过一体化在线政务服务平台共享、核验的证照批文等材料和信息，不得要求申请人提供需要由行政机关或者相关组织出具的证明材料。
> 行政机关应当在办事指南中列示法律、法规或者国务院决定规定的证明材料，接受社会监督。

[第 16 条 · 第一款、第二款 · 查看 Lean 形式化](江苏省促进政务服务便利化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款、第二款。提出证明材料要求须有法定例外，在线可共享核验时另有限制 -/
def proofRequestPermitted (hasStatutoryException onlineShareableAndVerifiable
    issuedByAuthorityOrOrganization : Bool) : Bool :=
  hasStatutoryException && !(onlineShareableAndVerifiable && issuedByAuthorityOrOrganization)

theorem cannotRequestShareableProof (hasStatutoryException : Bool) :
    proofRequestPermitted hasStatutoryException true true = false := by
  cases hasStatutoryException <;> decide

example : proofRequestPermitted true false true = true := by decide
example : proofRequestPermitted false false true = false := by decide
example : proofRequestPermitted true true true = false := by decide
```

</details>

> 第十九条　申请材料齐全、符合法定形式，且政务服务事项依法不需要现场勘验、鉴定、技术审查、集体讨论、听证论证、考试等，行政机关能够当场作出决定的，应当当场作出书面决定。

[第 19 条 · 当场书面决定的条件 · 查看 Lean 形式化](江苏省促进政务服务便利化条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 当场书面决定的条件。要求申请材料齐全、符合法定形式，依法无额外审查等程序且能够当场决定 -/
def immediateWrittenDecisionRequired (materialsComplete legalForm
    additionalProcedureRequired canDecideOnSite : Bool) : Bool :=
  materialsComplete && legalForm && !additionalProcedureRequired && canDecideOnSite

theorem requiredProcedurePrecludesImmediateDuty (materialsComplete legalForm
    canDecideOnSite : Bool) :
    immediateWrittenDecisionRequired materialsComplete legalForm true canDecideOnSite = false := by
  cases materialsComplete <;> cases legalForm <;> cases canDecideOnSite <;> decide

example : immediateWrittenDecisionRequired true true false true = true := by decide
example : immediateWrittenDecisionRequired true false false true = false := by decide
```

</details>

### [江苏省促进科技成果转化条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533)

索引公布日 2025-11-27，施行日 2026-01-01。

> 第三十一条　利用财政性资金设立的研究开发机构、高等学校等单位对职务科技成果转化中，通过接受企业、社会组织委托等市场化方式取得的技术开发、技术咨询、技术服务等科研项目，经技术合同认定登记的，可以按照国家有关规定对做出重要贡献的人员给予奖励。

[第 31 条 · 职务科技成果转化的市场化科研项目 · 查看 Lean 形式化](江苏省促进科技成果转化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职务科技成果转化的市场化科研项目。财政设立单位在项目以市场化方式取得并经技术合同认定登记后，可以按国家规定奖励重要贡献人员。 -/
def marketResearchRewardEligible (publiclyEstablished marketAcquired contractRegistered significantContribution nationalRulesMet : Bool) : Bool :=
  publiclyEstablished && marketAcquired && contractRegistered && significantContribution && nationalRulesMet

theorem marketRewardRequiresRegistrationAndContribution
    (publiclyEstablished marketAcquired contractRegistered significantContribution nationalRulesMet : Bool)
    (eligible : marketResearchRewardEligible publiclyEstablished marketAcquired contractRegistered significantContribution nationalRulesMet = true) :
    contractRegistered = true ∧ significantContribution = true := by
  cases publiclyEstablished <;> cases marketAcquired <;> cases contractRegistered <;>
    cases significantContribution <;> cases nationalRulesMet <;>
    simp_all [marketResearchRewardEligible]

example : marketResearchRewardEligible true true true true true = true := rfl
example : marketResearchRewardEligible true true false true true = false := rfl
```

</details>

> 第五十一条　利用财政性资金设立的研究开发机构、高等学校的科技人员，在履行岗位职责、完成本职工作、不发生利益冲突的前提下，经所在单位同意，可以按照规定从事兼职工作获得合法收入。技术开发、技术咨询、技术服务等活动的奖酬金提取，按照科技成果转化有关规定执行。
> 利用财政性资金设立的研究开发机构、高等学校等单位应当建立制度规定或者与科技人员约定离岗、挂职、兼职从事科技成果转化活动的相关权利和义务。

[第 51 条 · 财政性资金设立的研究开发机构、高等学校的科技人员兼职 · 查看 Lean 形式化](江苏省促进科技成果转化条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政性资金设立的研究开发机构、高等学校的科技人员兼职。履行岗位职责、完成本职工作、没有利益冲突并经本单位同意时，可以按规定兼职取得合法收入。 -/
def paidPartTimeEligible (coveredPersonnel dutiesFulfilled workCompleted conflict employerConsents rulesMet : Bool) : Bool :=
  coveredPersonnel && dutiesFulfilled && workCompleted && !conflict && employerConsents && rulesMet

theorem conflictPrecludesPartTimeEligibility
    (coveredPersonnel dutiesFulfilled workCompleted employerConsents rulesMet : Bool) :
    paidPartTimeEligible coveredPersonnel dutiesFulfilled workCompleted true employerConsents rulesMet = false := by
  simp [paidPartTimeEligible]

example : paidPartTimeEligible true true true false true true = true := rfl
example : paidPartTimeEligible true true true false false true = false := rfl
```

</details>

### [江苏省促进长三角政务服务“一网通办”规定](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b)

索引公布日 2026-03-31，施行日 2026-05-01。

> 第六条　本省与上海市、浙江省、安徽省创新长三角政务服务“一网通办”服务模式，优化整合办理流程，强化跨省域、跨部门、跨层级协同和数据共享，实现接续办、集成办、免申办：
> （一）对需要跨省域多地办理的迁出迁入、转移接续等政务服务事项，实行申请人在一地申请，多地协同接续办理；
> （二）对涉及多个部门、关联性强、办理量大、办理时间相对集中的跨省域办理事项，逐步实现一次申请，高效集成办理；
> （三）对惠企利民政策，依托长三角政务服务“一网通办”线上平台，建设企业和个人专属服务空间，主动推送跨省域适配政策，推动“免申即享”、“直达快享”。

[第 6 条 · 第二项跨省域事项集成办理 · 查看 Lean 形式化](江苏省促进长三角政务服务“一网通办”规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项跨省域事项集成办理。跨省域办理事项同时涉及多个部门、关联性强、办理量大且办理时间相对集中时，逐步实行一次申请、集成办理 -/
def inIntegrationScope (crossProvince multipleDepartments closelyRelated highVolume concentratedTiming : Bool) : Bool :=
  crossProvince && multipleDepartments && closelyRelated && highVolume && concentratedTiming

theorem integration_requires_cross_province
    (multipleDepartments closelyRelated highVolume concentratedTiming : Bool) :
    inIntegrationScope false multipleDepartments closelyRelated highVolume concentratedTiming = false := by
  rfl

example : inIntegrationScope true true true true true = true := by decide
example : inIntegrationScope true true true true false = false := by decide
```

</details>

> 第十三条　本省在制定地方性法规、政府规章以及重大政策、地方标准时，涉及长三角政务服务“一网通办”的，应当加强与上海市、浙江省、安徽省的沟通与协作。
> 本省与上海市、浙江省、安徽省加强政务服务创新举措的交流互鉴，共同推动先进经验做法在长三角复制推广。

[第 13 条 · 第一款制定文件时的沟通协作 · 查看 Lean 形式化](江苏省促进长三角政务服务“一网通办”规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款制定文件时的沟通协作。本省制定地方性法规、政府规章、重大政策或地方标准且涉及长三角政务服务一网通办时，应加强与沪浙皖沟通协作 -/
inductive DraftKind where
  | localRegulation
  | governmentRule
  | majorPolicy
  | localStandard
  | other

def requiresRegionalCoordination (kind : DraftKind) (concernsIntegratedServices : Bool) : Bool :=
  match kind with
  | .localRegulation | .governmentRule | .majorPolicy | .localStandard => concernsIntegratedServices
  | .other => false

theorem listed_drafts_require_coordination_when_related
    (kind : DraftKind) (concernsIntegratedServices : Bool) (listed : kind ≠ .other) :
    requiresRegionalCoordination kind concernsIntegratedServices = concernsIntegratedServices := by
  cases kind <;> simp_all [requiresRegionalCoordination]

example : requiresRegionalCoordination .localStandard true = true := by decide
example : requiresRegionalCoordination .majorPolicy false = false := by decide
example : requiresRegionalCoordination .other true = false := by decide
```

</details>

### [江苏省促进长三角生态绿色一体化发展示范区高质量发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8)

索引公布日 2025-03-27，施行日 2025-03-27。

> 第十四条　在跨区域项目建设中，行政许可依法由本省和上海市、浙江省的行政机关分别实施的，本省可以会同上海市、浙江省共同确定一个行政机关受理行政许可申请，实行集中办理、联合办理。
> 在跨区域项目建设中，本省具有行政许可权的行政机关在其法定职权范围内，可以依法委托上海市或者浙江省的行政机关实施行政许可。

[第 14 条 · 跨区域建设项目的行政许可 · 查看 Lean 形式化](江苏省促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区域建设项目的行政许可。分别实施时可共同确定一个受理机关；依法委托限于本省有许可权机关的法定职权，并限于上海市或浙江省的行政机关。 -/
def jointAcceptance (crossRegional separateByLaw : Bool) : Bool :=
  crossRegional && separateByLaw

def delegatedPermit (crossRegional jiangsuLicensingAuthority withinAuthority lawful shanghaiOrZhejiangAgency : Bool) : Bool :=
  crossRegional && jiangsuLicensingAuthority && withinAuthority && lawful && shanghaiOrZhejiangAgency

theorem permit_routes_conditions
    (crossRegional separateByLaw jiangsuLicensingAuthority withinAuthority lawful shanghaiOrZhejiangAgency : Bool) :
    (jointAcceptance crossRegional separateByLaw = true ↔
      crossRegional = true ∧ separateByLaw = true) ∧
    (delegatedPermit crossRegional jiangsuLicensingAuthority withinAuthority lawful shanghaiOrZhejiangAgency = true ↔
      crossRegional = true ∧ jiangsuLicensingAuthority = true ∧
      withinAuthority = true ∧ lawful = true ∧ shanghaiOrZhejiangAgency = true) := by
  simp [jointAcceptance, delegatedPermit, Bool.and_eq_true, and_assoc]

example : jointAcceptance true true = true := by decide
example : jointAcceptance true false = false := by decide
example : delegatedPermit true true true true true = true := by decide
example : delegatedPermit true true false true true = false := by decide
```

</details>

> 第十七条　吴江区人民政府组织编制国民经济和社会发展规划纲要，应当体现示范区一体化高质量发展要求，并征求执委会的意见。

[第 17 条 · 吴江区人民政府组织编制国民经济和社会发展规划纲要 · 查看 Lean 形式化](江苏省促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 吴江区人民政府组织编制国民经济和社会发展规划纲要。编制时应当体现示范区一体化高质量发展要求，并征求执委会意见。 -/
def meetsOutlineRequirements (reflectsDevelopmentRequirements consultedExecutiveCommittee : Bool) : Bool :=
  reflectsDevelopmentRequirements && consultedExecutiveCommittee

theorem outline_requirements_conditions (reflectsDevelopmentRequirements consultedExecutiveCommittee : Bool) :
    meetsOutlineRequirements reflectsDevelopmentRequirements consultedExecutiveCommittee = true ↔
      reflectsDevelopmentRequirements = true ∧ consultedExecutiveCommittee = true := by
  simp [meetsOutlineRequirements, Bool.and_eq_true]

example : meetsOutlineRequirements true true = true := by decide
example : meetsOutlineRequirements true false = false := by decide
```

</details>

### [江苏省保护和促进华侨投资条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094)

索引公布日 2016-01-15。

> 第二十三条　华侨投资者及其所聘华侨员工的子女在本省就学的，享受与当地学生同等待遇，并可以按照规定给予适当照顾。

[第 23 条 · 子女在本省就学 · 查看 Lean 形式化](江苏省保护和促进华侨投资条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 子女在本省就学。华侨投资者和受聘华侨员工的子女在本省就学时享受同等待遇，按规定可以获得适当照顾。 -/
def equalSchoolTreatment (studiesInProvince investorChild employeeChild : Bool) : Bool :=
  studiesInProvince && (investorChild || employeeChild)

def permitsAdditionalSchoolCare
    (studiesInProvince investorChild employeeChild meetsCareRules : Bool) : Bool :=
  equalSchoolTreatment studiesInProvince investorChild employeeChild && meetsCareRules

theorem equalTreatmentIndependentOfExtraCare (investorChild employeeChild : Bool)
    (h : (investorChild || employeeChild) = true) :
    equalSchoolTreatment true investorChild employeeChild = true ∧
    permitsAdditionalSchoolCare true investorChild employeeChild false = false := by
  simp [equalSchoolTreatment, permitsAdditionalSchoolCare, h]

example : permitsAdditionalSchoolCare true false true true = true := by decide
example : equalSchoolTreatment false true false = false := by decide
```

</details>

> 第二十六条　因公共利益的需要，确需对华侨投资者投资的、华侨本人购置的不动产进行征收的，应当按照法定程序办理，并依法给予补偿。

[第 26 条 · 不动产征收程序和补偿 · 查看 Lean 形式化](江苏省保护和促进华侨投资条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不动产征收程序和补偿。出于公共利益且确需征收华侨投资者投资或者华侨本人购置的不动产时，应履行法定程序并依法补偿。 -/
def coveredExpropriation
    (publicInterest necessary investorProperty personallyPurchased : Bool) : Bool :=
  publicInterest && necessary && (investorProperty || personallyPurchased)

def satisfiesExpropriationDuties
    (publicInterest necessary investorProperty personallyPurchased procedure compensation : Bool) :
    Bool :=
  !coveredExpropriation publicInterest necessary investorProperty personallyPurchased ||
    (procedure && compensation)

theorem requiredExpropriationNeedsCompensation (investorProperty personallyPurchased : Bool)
    (h : (investorProperty || personallyPurchased) = true) (compensation : Bool) :
    satisfiesExpropriationDuties true true investorProperty personallyPurchased true compensation =
      compensation := by
  simp [satisfiesExpropriationDuties, coveredExpropriation, h]

example : satisfiesExpropriationDuties true true false true true true = true := by decide
example : satisfiesExpropriationDuties true true true false true false = false := by decide
```

</details>

### [江苏省保护和促进台湾同胞投资条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856)

索引公布日 2025-03-27，施行日 2025-03-27。

> 第八条　实际出资人与登记出资人不一致，作为实际出资人的台湾同胞投资者请求确认其为出资人身份的，可以向有关国家机关提出申请，有关国家机关应当依法处理。

[第 8 条 · 实际出资人身份确认申请 · 查看 Lean 形式化](江苏省保护和促进台湾同胞投资条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实际出资人身份确认申请。台湾同胞投资者为实际出资人、与登记出资人不一致且请求确认身份时，可以向有关国家机关提出申请。 -/
def mayApplyForContributorRecognition (isTaiwanInvestor actualContributor registrationDiffers seeksRecognition : Bool) : Bool :=
  isTaiwanInvestor && actualContributor && registrationDiffers && seeksRecognition

theorem noArticle8ApplicationWhenContributorMatches (investor actual seeks : Bool) :
    mayApplyForContributorRecognition investor actual false seeks = false := by
  cases investor <;> cases actual <;> rfl

example : mayApplyForContributorRecognition true true true true = true := rfl
example : mayApplyForContributorRecognition true false true true = false := rfl
```

</details>

> 第二十三条　台湾同胞投资者个人的子女和台湾同胞投资企业中的台湾同胞职工的子女在本省就学，与当地学生享受同等待遇。
> 台湾同胞投资者或者台湾同胞投资企业协会在台湾同胞投资集中的地区，可以按照国家有关规定申请设立台湾同胞子女学校。经批准设立的台湾同胞子女学校应当接受教育行政部门的监督。

[第 23 条 · 子女在本省就学待遇 · 查看 Lean 形式化](江苏省保护和促进台湾同胞投资条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 子女在本省就学待遇。在本省就学的子女，其父母为台湾同胞个人投资者或者台湾同胞投资企业中的台湾同胞职工的，享受与当地学生同等待遇。 -/
def qualifiesForEqualSchoolTreatment (studiesInProvince childOfInvestor childOfTaiwanEmployee : Bool) : Bool :=
  studiesInProvince && (childOfInvestor || childOfTaiwanEmployee)

theorem eitherParentCategoryQualifiesForEqualTreatment (otherCategory : Bool) :
    qualifiesForEqualSchoolTreatment true true otherCategory = true ∧
    qualifiesForEqualSchoolTreatment true otherCategory true = true := by
  cases otherCategory <;> decide

example : qualifiesForEqualSchoolTreatment true false true = true := rfl
example : qualifiesForEqualSchoolTreatment false true true = false := rfl
```

</details>

### [江苏省保护和促进香港澳门投资条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868)

索引公布日 2025-03-27，施行日 2025-03-27。

> 第二十三条　支持符合条件的港澳投资制造业项目纳入重大项目清单，提供支持保障，并加强相关要素的协调服务。
> 港澳投资企业可以申请制造业单项冠军和专精特新“小巨人”企业（产品）认定，获得认定的，按照国家和本省有关规定同等享受支持待遇。

[第 23 条 · 第二款认定后的同等支持待遇 · 查看 Lean 形式化](江苏省保护和促进香港澳门投资条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款认定后的同等支持待遇。港澳投资企业获得制造业单项冠军或专精特新“小巨人”企业（产品）认定，并符合国家和本省相关待遇规定时，按规定同等享受支持待遇。 -/
def equalManufacturingSupport
    (hkMacauEnterprise champion littleGiant supportRulesMet : Bool) : Bool :=
  hkMacauEnterprise && (champion || littleGiant) && supportRulesMet

theorem equalManufacturingSupportConditions
    (hkMacauEnterprise champion littleGiant supportRulesMet : Bool) :
    equalManufacturingSupport hkMacauEnterprise champion littleGiant supportRulesMet = true ↔
      hkMacauEnterprise = true ∧ (champion = true ∨ littleGiant = true) ∧
        supportRulesMet = true := by
  cases hkMacauEnterprise <;> cases champion <;> cases littleGiant <;>
    cases supportRulesMet <;> decide

example : equalManufacturingSupport true false true true = true := by decide
example : equalManufacturingSupport true false false true = false := by decide
```

</details>

> 第四十五条　港澳投资者个人及其随行家属和港澳投资企业中的港澳职工及其随行家属，可以按照国家有关规定申请法律援助。

[第 45 条 · 法律援助的申请主体 · 查看 Lean 形式化](江苏省保护和促进香港澳门投资条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律援助的申请主体。申请主体包括港澳投资者个人、港澳投资企业中的港澳职工及这两类人员的随行家属，并按国家有关规定申请。 -/
def mayApplyForInvestmentLegalAid
    (personalInvestor enterpriseEmployee accompanyingFamily nationalRulesMet : Bool) : Bool :=
  (personalInvestor || enterpriseEmployee || accompanyingFamily) && nationalRulesMet

theorem legalAidFamilyConditions (familyOfInvestor familyOfEmployee nationalRulesMet : Bool) :
    mayApplyForInvestmentLegalAid false false (familyOfInvestor || familyOfEmployee)
      nationalRulesMet = true ↔
      (familyOfInvestor = true ∨ familyOfEmployee = true) ∧ nationalRulesMet = true := by
  cases familyOfInvestor <;> cases familyOfEmployee <;> cases nationalRulesMet <;> decide

example : mayApplyForInvestmentLegalAid false false true true = true := by decide
example : mayApplyForInvestmentLegalAid true false false false = false := by decide
```

</details>

### [江苏省各级人民代表大会常务委员会人事任免工作条例](https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40)

索引公布日 2022-07-29，施行日 2022-07-29。

> 第十五条　提请人大常委会审议的人事任免案，由提请机关正职领导人签署。
> 提请机关应当将人事任免案及其说明、被提请任命人员考察材料或者简历等，在人大常委会举行会议的十日前送达人大常委会人事任免工作机构。因特殊情况不能按期送达的，应当向人大常委会主任会议说明。

[第 15 条 · 任免案材料送达 · 查看 Lean 形式化](江苏省各级人民代表大会常务委员会人事任免工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 任免案材料送达。因特殊情况不能在会议十日前送达材料时，应向主任会议说明。 -/
def mustExplainLateDelivery (specialCircumstance : Bool) (daysBeforeMeeting : Nat) : Bool :=
  specialCircumstance && decide (daysBeforeMeeting < 10)

theorem explanation_required_at_nine_days : mustExplainLateDelivery true 9 = true := by decide

example : mustExplainLateDelivery true 10 = false := by decide
example : mustExplainLateDelivery false 9 = false := by decide
```

</details>

> 第十七条　人大常委会组织被提请任命人员进行任前法律知识考试，具体工作由人大常委会人事任免工作机构承办。考试结果应当书面报告人大常委会。
> 考试不及格并经补考仍然不及格的，提请机关应当撤回提名，并且在一年内不得再向人大常委会提请任命其职务。

[第 17 条 · 任前法律知识考试 · 查看 Lean 形式化](江苏省各级人民代表大会常务委员会人事任免工作条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 任前法律知识考试。初考和补考均不及格时，提请机关应撤回提名，并在一年内不得再提请任命其职务。 -/
def mustWithdrawNomination (initialPassed makeupPassed : Bool) : Bool :=
  !initialPassed && !makeupPassed

def barredFromResubmission (initialPassed makeupPassed : Bool) (completedYears : Nat) : Bool :=
  mustWithdrawNomination initialPassed makeupPassed && decide (completedYears < 1)

theorem both_failures_trigger_first_year_bar : barredFromResubmission false false 0 = true := by decide

example : barredFromResubmission false true 0 = false := by decide
example : barredFromResubmission false false 1 = false := by decide
```

</details>

> 第三十五条　人大常委会会议表决人事任免、辞职请求和撤销职务等事项，以人大常委会全体组成人员过半数通过。表决采用无记名按表决器方式或者无记名投票方式。
> 人事任免、辞职请求和撤销职务等事项逐人表决，根据情况也可以合并表决。表决时，人大常委会组成人员可以表示赞成，可以表示反对，也可以表示弃权。表决结果由会议主持人当场宣布。

[第 35 条 · 人事事项表决 · 查看 Lean 形式化](江苏省各级人民代表大会常务委员会人事任免工作条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人事事项表决。通过须获得人大常委会全体组成人员的严格过半数赞成票。 -/
def meetsPersonnelVoteThreshold (yesVotes totalMembers : Nat) : Bool :=
  decide (totalMembers < 2 * yesVotes)

theorem eleven_of_twenty_passes : meetsPersonnelVoteThreshold 11 20 = true := by decide

example : meetsPersonnelVoteThreshold 10 20 = false := by decide
example : meetsPersonnelVoteThreshold 5 9 = true := by decide
```

</details>

### [江苏省哲学社会科学促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf)

索引公布日 2025-01-14，施行日 2025-01-14。

> 第四十二条　哲学社会科学工作主管部门、教育部门和哲学社会科学机构，应当加强学术评价制度建设，完善评价标准和指标体系，建立健全科学规范、公开透明的哲学社会科学评价体系。
> 学术评价应当突出质量、创新、贡献导向，实行分类评价。基础前沿类研究突出同行评价，应用类研究突出决策咨询成效和经济社会效益评估。
> 科学设置考核评价周期，建立健全多元主体综合评价、学术成果代表作评价、第三方评估评价监督等制度。

[第 42 条 · 分类学术评价 · 查看 Lean 形式化](江苏省哲学社会科学促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类学术评价。基础前沿类研究突出同行评价，应用类研究突出决策咨询成效和经济社会效益评估。 -/
inductive Article42ResearchClass where
  | foundationalFrontier | applied

def Article42EmphasisMet (researchClass : Article42ResearchClass)
    (peerReview consultationResults economicBenefits socialBenefits : Bool) : Bool :=
  match researchClass with
  | .foundationalFrontier => peerReview
  | .applied => consultationResults && economicBenefits && socialBenefits

theorem appliedResearchCoversAllThreeCriteria (peerReview : Bool) :
    Article42EmphasisMet .applied peerReview true true true = true := rfl

example : Article42EmphasisMet .foundationalFrontier true false false false = true := rfl
example : Article42EmphasisMet .applied true true false true = false := rfl
```

</details>

> 第四十四条　本省实行财政性哲学社会科学资金绩效管理制度，提高资金配置效率和使用效益。财政性哲学社会科学资金的管理和使用，应当接受审计、财政等部门的监督检查。

[第 44 条 · 财政性哲学社会科学资金的绩效管理与监督 · 查看 Lean 形式化](江苏省哲学社会科学促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政性哲学社会科学资金的绩效管理与监督。财政性哲学社会科学资金适用绩效管理；其管理和使用均应接受监督检查。 -/
inductive Article44Activity where
  | management | spending | other

def Article44OversightRequired (publicSocialScienceFunding : Bool)
    (activity : Article44Activity) : Bool :=
  match activity with
  | .management | .spending => publicSocialScienceFunding
  | .other => false

theorem managementAndSpendingAreSubjectToOversight :
    Article44OversightRequired true .management = true ∧
      Article44OversightRequired true .spending = true := by decide

example : Article44OversightRequired true .spending = true := rfl
example : Article44OversightRequired false .management = false := rfl
```

</details>

### [江苏省固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第七条　省人民政府根据国家有关规定，与长三角等区域其他省市建立固体废物污染环境联防联治机制，开展固体废物跨省转移管理等工作区域合作，推动固体废物污染环境防治信息互通共联、利用处置能力协作共享、环境风险协管共防。
> 设区的市人民政府可以协商建立跨行政区域固体废物污染环境联防联治机制，加强信息共享、区域合作和执法联动。

[第 7 条 · 设区的市人民政府建立跨行政区域联防联治机制 · 查看 Lean 形式化](江苏省固体废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设区的市人民政府建立跨行政区域联防联治机制。设区的市人民政府可以协商建立跨行政区域固体废物污染环境联防联治机制。 -/
def permitsMunicipalJointMechanism (districtedCityGovernment negotiated crossAdministrativeAreas :
    Bool) : Bool :=
  districtedCityGovernment && negotiated && crossAdministrativeAreas

theorem negotiated_municipal_mechanism_permitted :
    permitsMunicipalJointMechanism true true true = true := by decide

example : permitsMunicipalJointMechanism true false true = false := by decide
example : permitsMunicipalJointMechanism false true true = false := by decide
example : permitsMunicipalJointMechanism true true false = false := by decide
```

</details>

> 第十二条　对产生、贮存、利用、处置固体废物的建设项目依法进行生态环境影响评价时，应当按照有关规定和技术规范对建设项目产生的固体废物种类、数量、利用或者处置方式、生态环境影响以及生态环境风险等进行评价，对危险废物的危险特性进行分析，提出切实可行的污染环境防治对策措施。
> 建设单位应当依法对配套建设的固体废物污染环境防治设施进行验收，验收报告应当包括固体废物产生、贮存、利用、处置情况和环境风险防范措施等内容，并依法向社会公开。

[第 12 条 · 配套设施验收报告的列明事项与依法公开 · 查看 Lean 形式化](江苏省固体废物污染环境防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套设施验收报告的列明事项与依法公开。对配套建设的固体废物污染环境防治设施进行验收时，报告应包括产生、贮存、利用、处置情况和环境风险防范措施，并依法向社会公开。模型检查该款明确列出的报告要件。 -/
def meetsAcceptanceReportRequirements (generation storage utilization disposal riskPrevention
    lawfullyPublished : Bool) : Bool :=
  generation && storage && utilization && disposal && riskPrevention && lawfullyPublished

theorem undisclosed_report_fails (generation storage utilization disposal riskPrevention : Bool) :
    meetsAcceptanceReportRequirements generation storage utilization disposal riskPrevention
      false = false := by
  simp [meetsAcceptanceReportRequirements]

example : meetsAcceptanceReportRequirements true true true true true true = true := by decide
example : meetsAcceptanceReportRequirements true true true true true false = false := by decide
example : meetsAcceptanceReportRequirements true true false true true true = false := by decide
```

</details>

### [江苏省国防教育条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce)

索引公布日 2026-05-27，施行日 2026-05-27。

> 第十五条　开展国防教育，应当按照国防教育大纲的要求，针对不同的教育对象，确定相应的教育内容和时间，采取各种方式方法，分类组织实施。

[第 15 条 · 按照教育大纲分类组织实施 · 查看 Lean 形式化](江苏省国防教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按照教育大纲分类组织实施。开展教育时，按教育大纲并依不同教育对象确定相应内容和时间，采取各种方式方法分类组织实施。 -/
def meetsInstructionOrganizationRequirements
    (followsOutline suitableContent suitableTime variedMethods classified : Bool) : Bool :=
  followsOutline && suitableContent && suitableTime && variedMethods && classified

theorem instructionRequiresAudienceSpecificContentAndTime
    (followsOutline suitableContent suitableTime variedMethods classified : Bool)
    (compliant :
      meetsInstructionOrganizationRequirements followsOutline suitableContent suitableTime
        variedMethods classified = true) :
    suitableContent = true ∧ suitableTime = true := by
  cases followsOutline <;> cases suitableContent <;> cases suitableTime <;>
    cases variedMethods <;> cases classified <;>
    simp_all [meetsInstructionOrganizationRequirements]

example : meetsInstructionOrganizationRequirements true true true true true = true := by decide
example : meetsInstructionOrganizationRequirements true true false true true = false := by decide
example : meetsInstructionOrganizationRequirements true true true true false = false := by decide
```

</details>

> 第三十二条　国家机关、社会团体、企业事业单位和其他社会组织人员参加有组织的国防教育活动，应当视作工作出勤，所在单位应当给予支持和保障。

[第 32 条 · 有组织活动的工作出勤与单位保障 · 查看 Lean 形式化](江苏省国防教育条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有组织活动的工作出勤与单位保障。国家机关、社会团体、企业事业单位和其他社会组织人员参加有组织的国防教育活动时，应视为工作出勤，所在单位应给予支持和保障。 -/
inductive Organization32 where
  | stateOrgan | socialGroup | enterpriseOrInstitution | otherSocialOrganization | outsideScope

def participationEntitlements (organization : Organization32) (organizedParticipation : Bool) :
    Bool × Bool :=
  let covered :=
    match organization with
    | .outsideScope => false
    | _ => true
  (covered && organizedParticipation, covered && organizedParticipation)

theorem organizedParticipationCountsAsWorkAttendance (organization : Organization32)
    (covered : organization ≠ .outsideScope) :
    participationEntitlements organization true = (true, true) := by
  cases organization <;> simp_all [participationEntitlements]

example : participationEntitlements .socialGroup true = (true, true) := by decide
example : participationEntitlements .stateOrgan false = (false, false) := by decide
example : participationEntitlements .outsideScope true = (false, false) := by decide
```

</details>

### [江苏省土地管理条例](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6)

索引公布日 2021-01-15，施行日 2021-05-01。

> 第四十二条　征收农用地的土地补偿费、安置补助费标准由区片综合地价确定。
> 省人民政府制定并公布全省区片综合地价最低标准。设区的市、县（市、区）人民政府制定本行政区域区片综合地价的具体标准，报省人民政府批准。各设区的市、县（市、区）的区片综合地价，不得低于省人民政府规定的最低标准。
> 区片综合地价至少每三年调整或者重新公布一次，不得连续重新公布。

[第 42 条 · 市、县（市、区）区片综合地价具体标准的最低限与批准要求 · 查看 Lean 形式化](江苏省土地管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）区片综合地价具体标准的最低限与批准要求。将同口径地价以自然数计量，核对具体标准是否达到省定最低标准并已由省人民政府批准。 -/
def localPriceMeetsConditions (localPrice provincialFloor : Nat)
    (provincialApproval : Bool) : Bool :=
  decide (provincialFloor ≤ localPrice) && provincialApproval

theorem approvedPriceAtProvincialFloorMeetsConditions (provincialFloor : Nat) :
    localPriceMeetsConditions provincialFloor provincialFloor true = true := by
  simp [localPriceMeetsConditions]

example : localPriceMeetsConditions 100 100 true = true := by decide
example : localPriceMeetsConditions 99 100 true = false := by decide
example : localPriceMeetsConditions 101 100 false = false := by decide
```

</details>

> 第五十八条　集体经营性建设用地出让、出租、作价出资（入股）等，应当经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表的同意，形成书面决议，并按照国家规定办理相关手续。
> 集体经营性建设用地出让、出租等，应当以招标、拍卖、挂牌或者协议等方式确定土地使用权人，双方应当签订书面合同，载明交易价格、土地界址、面积、动工期限、使用期限、土地用途、规划条件等内容。

[第 58 条 · 集体经营性建设用地出让、出租及作价出资等的决定程序 · 查看 Lean 形式化](江苏省土地管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体经营性建设用地出让、出租及作价出资等的决定程序。以实际采用的表决方式和真实票数检查三分之二门槛，并核对是否形成书面决议、是否按国家规定办理手续。 -/
inductive CollectiveVote where
  | villageMeeting
  | villageRepresentatives
  deriving DecidableEq

def collectiveDecisionReady (_electorate : CollectiveVote) (yesVotes eligible : Nat)
    (writtenResolution nationalProcedures : Bool) : Bool :=
  decide (0 < eligible ∧ yesVotes ≤ eligible ∧ 2 * eligible ≤ 3 * yesVotes) &&
    writtenResolution && nationalProcedures

theorem exactlyTwoThirdsSufficesWithResolutionAndProcedures
    (electorate : CollectiveVote) (yesVotes eligible : Nat)
    (hPositive : 0 < eligible) (hCount : yesVotes ≤ eligible)
    (hThreshold : 2 * eligible = 3 * yesVotes) :
    collectiveDecisionReady electorate yesVotes eligible true true = true := by
  simp [collectiveDecisionReady, hPositive, hCount, hThreshold]

example : collectiveDecisionReady .villageRepresentatives 8 12 true true = true := by decide
example : collectiveDecisionReady .villageMeeting 7 12 true true = false := by decide
example : collectiveDecisionReady .villageMeeting 8 12 false true = false := by decide
```

</details>

### [江苏省土壤污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第四十七条　建设用地土壤污染状况调查报告、风险评估报告、风险管控或者修复效果评估报告报送评审前，土壤污染责任人或者土地使用权人已经采取论证会或者其他方式征求专家意见的，可以在报送评审时附具专家意见及修改说明。

[第 47 条 · 建设用地报告评审附件 · 查看 Lean 形式化](江苏省土壤污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设用地报告评审附件。建设用地有关报告送审时，责任人或者土地使用权人在送审前征求专家意见的，可以附具专家意见及修改说明。 -/
def reviewAttachmentsAllowed
    (constructionLand eligibleReport submitted responsibleParty landUseRightHolder priorConsultation : Bool) : Bool :=
  constructionLand && eligibleReport && submitted &&
    (responsibleParty || landUseRightHolder) && priorConsultation

theorem reviewAttachmentsRequirePriorConsultation
    (responsibleParty landUseRightHolder priorConsultation : Bool) :
    reviewAttachmentsAllowed true true true responsibleParty landUseRightHolder priorConsultation = true ↔
      (responsibleParty = true ∨ landUseRightHolder = true) ∧ priorConsultation = true := by
  simp [reviewAttachmentsAllowed]

example : reviewAttachmentsAllowed true true true false true true = true := by decide
example : reviewAttachmentsAllowed true true true true false false = false := by decide
```

</details>

> 第五十六条　设立省土壤污染防治基金，主要用于下列领域的土壤污染防治：
> （一）农用地土壤污染防治；
> （二）土壤污染责任人或者土地使用权人无法认定的地块的土壤污染风险管控和修复；
> （三）省人民政府规定的其他污染防治事项。
> 依照前款第二项规定实施风险管控和修复后，能够认定土地污染责任人或者土地使用权人的，县级以上地方人民政府应当向其追偿，并将追偿所得纳入土壤污染防治基金。
> 鼓励设区的市设立土壤污染防治基金。

[第 56 条 · 第二款追偿及所得归集 · 查看 Lean 形式化](江苏省土壤污染防治条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款追偿及所得归集。依第一款第二项实施风险管控和修复后，可以认定责任人或者土地使用权人的，县级以上地方政府承担追偿义务，追偿所得应纳入基金。 -/
def localGovernmentRecoveryRequired
    (itemTwoWorkCompleted liablePartyIdentified landUseRightHolderIdentified : Bool) : Bool :=
  itemTwoWorkCompleted && (liablePartyIdentified || landUseRightHolderIdentified)

def recoveryProceedsGoToFund
    (itemTwoWorkCompleted liablePartyIdentified landUseRightHolderIdentified proceedsReceived : Bool) : Bool :=
  localGovernmentRecoveryRequired itemTwoWorkCompleted liablePartyIdentified landUseRightHolderIdentified &&
    proceedsReceived

theorem recoveryWhenEitherPartyIdentified (liablePartyIdentified landUseRightHolderIdentified : Bool) :
    recoveryProceedsGoToFund true liablePartyIdentified landUseRightHolderIdentified true = true ↔
      liablePartyIdentified = true ∨ landUseRightHolderIdentified = true := by
  simp [recoveryProceedsGoToFund, localGovernmentRecoveryRequired]

example : recoveryProceedsGoToFund true false true true = true := by decide
example : recoveryProceedsGoToFund false true false true = false := by decide
```

</details>

### [江苏省地下水管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2)

索引公布日 2024-11-28，施行日 2025-03-01。

> 第十四条　本省按照国家规定对地下水实行取水总量控制和水位控制。
> 省水行政主管部门应当会同自然资源、发展改革等主管部门，根据国家下达的地下水取水总量控制指标，制定本省县级以上行政区域的地下水取水总量控制指标和地下水水位控制指标，经省人民政府批准后实施，并报国务院水行政主管部门或者其授权的流域管理机构备案。

[第 14 条 · 第二款的指标批准与备案 · 查看 Lean 形式化](江苏省地下水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的指标批准与备案。双指标先经省人民政府批准再实施，备案机关有两种法定路径 -/
def controlIndicatorsMeetApprovalAndFilingRequirements
    (approvedByProvinceBeforeImplementation filedWithNationalAuthority
    filedWithAuthorizedBasinAgency : Bool) : Bool :=
  approvedByProvinceBeforeImplementation &&
    (filedWithNationalAuthority || filedWithAuthorizedBasinAgency)

theorem filingCannotReplacePriorApproval (nationalFiling basinFiling : Bool) :
    controlIndicatorsMeetApprovalAndFilingRequirements false nationalFiling basinFiling =
      false := by rfl

example : controlIndicatorsMeetApprovalAndFilingRequirements true false true = true := by decide
example : controlIndicatorsMeetApprovalAndFilingRequirements true false false = false := by decide
example : controlIndicatorsMeetApprovalAndFilingRequirements false true false = false := by decide
```

</details>

> 第二十九条　省水行政主管部门应当会同自然资源等主管部门，统筹考虑国家公布的地下水超采区、地下水利用情况以及地质环境条件等因素，科学划定地下水禁止开采区、限制开采区，经省人民政府批准后公布，并报国务院水行政主管部门备案。
> 地下水禁止开采区、限制开采区划定后，确需调整的，应当按照原划定程序进行调整。

[第 29 条 · 已划定区域确需调整时的程序 · 查看 Lean 形式化](江苏省地下水管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已划定区域确需调整时的程序。调整确有必要时，须依原划定程序履行会同、批准、公布及备案等要求 -/
def adjustmentMeetsDesignationRequirements (necessary jointDesignation
    relevantFactorsConsidered approvedBeforePublication published filed : Bool) : Bool :=
  necessary && jointDesignation && relevantFactorsConsidered &&
    approvedBeforePublication && published && filed

theorem adjustmentRequiresApprovalBeforePublication (necessary jointDesignation
    relevantFactorsConsidered published filed : Bool) :
    adjustmentMeetsDesignationRequirements necessary jointDesignation relevantFactorsConsidered
      false published filed = false := by
  cases necessary <;> cases jointDesignation <;> cases relevantFactorsConsidered <;>
    cases published <;> cases filed <;> decide

example : adjustmentMeetsDesignationRequirements true true true true true true = true := by decide
example : adjustmentMeetsDesignationRequirements true true true true true false = false := by decide
```

</details>

### [江苏省地名管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58)

索引公布日 2025-09-30，施行日 2025-12-01。

> 第十六条　一地多名的地名应当确定一个标准地名，一名多写、一字多音的地名应当确定统一的用字和读音。地名中的异读音和特殊字应当按照地名的用字读音审定规范审定。

[第 16 条 · 一地多名、一名多写、一字多音及异读音和特殊字的地名 · 查看 Lean 形式化](江苏省地名管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一地多名、一名多写、一字多音及异读音和特殊字的地名。一地多名需选定一个标准名称，一名多写或一字多音需统一用字和读音，有异读音或特殊字还需依规范审定。 -/
def nameNormalizationCompliant
    (multipleNames multipleSpellings multipleReadings variantReading specialCharacter
      singleStandardName unifiedFormAndReading reviewedUnderStandard : Bool) : Bool :=
  (!multipleNames || singleStandardName) &&
    (!(multipleSpellings || multipleReadings) || unifiedFormAndReading) &&
    (!(variantReading || specialCharacter) || reviewedUnderStandard)

theorem multipleNamesWithSpecialCharactersRequireBoth
    (multipleSpellings multipleReadings variantReading singleStandardName unifiedFormAndReading reviewedUnderStandard : Bool)
    (compliant : nameNormalizationCompliant true multipleSpellings multipleReadings variantReading true
      singleStandardName unifiedFormAndReading reviewedUnderStandard = true) :
    singleStandardName = true ∧ reviewedUnderStandard = true := by
  simp [nameNormalizationCompliant, Bool.and_eq_true] at compliant
  exact ⟨compliant.1.1, compliant.2⟩

example : nameNormalizationCompliant true false true false true true true true = true := rfl
example : nameNormalizationCompliant true false true false true true false true = false := rfl
```

</details>

> 第十九条　门牌标准地址的编制以及标志设置按照省有关规定执行。
> 门牌标注的地址信息，应当以民政部门依法向社会公告的标准地名为依据。

[第 19 条 · 门牌标注的地址信息 · 查看 Lean 形式化](江苏省地名管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 门牌标注的地址信息。门牌标注地址应以民政部门依法向社会公告的标准地名为依据。 -/
def doorplateAddressBasis
    (standardName announcedByCivilAffairs lawfullyAnnounced publiclyAnnounced addressBasedOnName : Bool) : Bool :=
  standardName && announcedByCivilAffairs && lawfullyAnnounced && publiclyAnnounced && addressBasedOnName

theorem unannouncedNameFailsDoorplateBasis
    (announcedByCivilAffairs lawfullyAnnounced addressBasedOnName : Bool) :
    doorplateAddressBasis true announcedByCivilAffairs lawfullyAnnounced false addressBasedOnName = false := by
  simp [doorplateAddressBasis]

example : doorplateAddressBasis true true true true true = true := rfl
example : doorplateAddressBasis true false true true true = false := rfl
```

</details>

### [江苏省地方志工作条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e)

索引公布日 2018-09-21，施行日 2018-12-01。

> 第十七条　地方志的著作权由地方志工作机构享有，参与编纂的人员享有署名权。地方志工作机构、承编单位应当依照国家和省有关规定，向参与编纂、评审的人员支付报酬。

[第 17 条 · 参与编纂及评审人员的署名和报酬 · 查看 Lean 形式化](江苏省地方志工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参与编纂及评审人员的署名和报酬。参与编纂的人员有署名权，地方志工作机构、承编单位应按规定向参与编纂或评审人员支付报酬 -/
def hasAttributionRight (participatedInCompilation : Bool) : Bool :=
  participatedInCompilation

def receivesCompensationUnderArticle (participatedInCompilation participatedInReview : Bool) : Bool :=
  participatedInCompilation || participatedInReview

theorem review_only_compensation :
    receivesCompensationUnderArticle false true = true ∧ hasAttributionRight false = false := by decide

example : receivesCompensationUnderArticle true false = true ∧ hasAttributionRight true = true := by decide
example : receivesCompensationUnderArticle false false = false := by decide
```

</details>

> 第三十一条　鼓励组织编纂部门志、行业志、乡镇（街道）志以及村（社区）志等其他志书，鼓励部门、乡镇（街道）编纂年鉴。
> 列入中国传统村落名录的村，省人民政府批准公布的历史文化名镇、名村，应当编纂志书，由乡镇人民政府、街道办事处组织编纂。地方志工作机构应当加强指导。
> 本条规定的志书和年鉴的编纂、开发利用和管理工作，参照本条例执行。

[第 31 条 · 第二款村镇志书的编纂义务 · 查看 Lean 形式化](江苏省地方志工作条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款村镇志书的编纂义务。传统村落名录中的村及省政府批准公布的历史文化名镇、名村应当编纂志书 -/
inductive SettlementKind where
  | village
  | town
  | other

def requiresGazetteer (kind : SettlementKind)
    (listedTraditionalVillage historicalDesignation provinciallyApproved publiclyAnnounced : Bool) : Bool :=
  let qualifiesAsHistoric := historicalDesignation && provinciallyApproved && publiclyAnnounced
  match kind with
  | .village => listedTraditionalVillage || qualifiesAsHistoric
  | .town => qualifiesAsHistoric
  | .other => false

theorem unlisted_historic_village_requires_provincial_approval_and_publication
    (approved announced : Bool) :
    requiresGazetteer .village false true approved announced = (approved && announced) := by
  rfl

example : requiresGazetteer .village true false false false = true := by decide
example : requiresGazetteer .town false true true true = true := by decide
example : requiresGazetteer .town false true true false = false := by decide
```

</details>

### [江苏省地方金融条例](https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd)

索引公布日 2021-03-31，施行日 2021-07-01。

> 第十二条　地方金融组织发生下列事项，应当向地方金融监督管理部门备案：
> （一）设立分支机构；
> （二）合并、分立；
> （三）变更名称、经营范围、营业区域、住所、注册资本；
> （四）变更法定代表人、实际控制人、控股股东、主要股东、董事、监事、高级管理人员；
> （五）国家和省规定应当备案的其他重大事项。
> 对前款规定的事项，国家规定需要审批或者对备案另有规定的，依照其规定。

[第 12 条 · 地方金融组织发生事项的备案 · 查看 Lean 形式化](江苏省地方金融条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方金融组织发生事项的备案。列举五类应备案事项。国家规定需要审批或对备案另有规定时，依照国家规定。 -/
def ordinaryEventFiling (branch mergerOrDivision registrationChange governanceChange otherPrescribedEvent
    nationalApprovalRequired nationalFilingRuleDiffers : Bool) : Bool :=
  (branch || mergerOrDivision || registrationChange || governanceChange || otherPrescribedEvent) &&
    !nationalApprovalRequired && !nationalFilingRuleDiffers

theorem ordinary_event_filing_conditions
    (branch mergerOrDivision registrationChange governanceChange otherPrescribedEvent
      nationalApprovalRequired nationalFilingRuleDiffers : Bool) :
    ordinaryEventFiling branch mergerOrDivision registrationChange governanceChange otherPrescribedEvent
      nationalApprovalRequired nationalFilingRuleDiffers = true ↔
      (branch = true ∨ mergerOrDivision = true ∨ registrationChange = true ∨
        governanceChange = true ∨ otherPrescribedEvent = true) ∧
      nationalApprovalRequired = false ∧ nationalFilingRuleDiffers = false := by
  simp [ordinaryEventFiling, Bool.and_eq_true, Bool.or_eq_true, or_assoc, and_assoc]

example : ordinaryEventFiling false true false false false false false = true := by decide
example : ordinaryEventFiling false true false false false true false = false := by decide
example : ordinaryEventFiling true false false false false false true = false := by decide
```

</details>

> 第十三条　地方金融组织依法开展的下列业务，应当向地方金融监督管理部门备案：
> （一）国务院金融管理部门监督管理的金融业务；
> （二）网信部门监督管理的金融信息服务业务；
> （三）国家和省规定应当备案的其他业务。

[第 13 条 · 地方金融组织依法开展业务的备案 · 查看 Lean 形式化](江苏省地方金融条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方金融组织依法开展业务的备案。国务院金融管理部门监管的金融业务、网信部门监管的金融信息服务业务以及国家和省规定应备案的其他业务，应向地方金融监督管理部门备案。 -/
def businessFiling (lawfullyConducted nationalFinancialBusiness internetFinanceInformationService
    otherPrescribedBusiness : Bool) : Bool :=
  lawfullyConducted && (nationalFinancialBusiness || internetFinanceInformationService || otherPrescribedBusiness)

theorem business_filing_conditions
    (lawfullyConducted nationalFinancialBusiness internetFinanceInformationService otherPrescribedBusiness : Bool) :
    businessFiling lawfullyConducted nationalFinancialBusiness internetFinanceInformationService
      otherPrescribedBusiness = true ↔
      lawfullyConducted = true ∧ (nationalFinancialBusiness = true ∨
        internetFinanceInformationService = true ∨ otherPrescribedBusiness = true) := by
  simp [businessFiling, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : businessFiling true false true false = true := by decide
example : businessFiling true false false false = false := by decide
example : businessFiling false true false false = false := by decide
```

</details>

### [江苏省地质环境保护条例](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e)

索引公布日 2020-07-31，施行日 2020-07-31。

> 第九条　地质环境保护规划主要包括以下内容：
> （一）地质环境现状；
> （二）地质环境保护的基本要求与规划目标；
> （三）地质环境保护功能区划分；
> （四）地质环境保护和重点地质生态环境修复工程；
> （五）地质环境保护规划实施保障措施。

[第 9 条 · 地质环境保护规划的主要内容 · 查看 Lean 形式化](江苏省地质环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地质环境保护规划的主要内容。规划列入现状、基本要求与目标、保护功能区划分、保护和重点修复工程以及实施保障措施五项内容。 -/
def planIncludesMainContent
    (currentConditions requirementsAndGoals functionalZoning protectionAndRestoration
      implementationMeasures : Bool) : Bool :=
  currentConditions && requirementsAndGoals && functionalZoning && protectionAndRestoration &&
    implementationMeasures

theorem planningNeedsImplementationMeasures
    (currentConditions requirementsAndGoals functionalZoning protectionAndRestoration : Bool) :
    planIncludesMainContent currentConditions requirementsAndGoals functionalZoning
      protectionAndRestoration false = false := by
  simp [planIncludesMainContent]

example : planIncludesMainContent true true true true true = true := by decide
example : planIncludesMainContent true true false true true = false := by decide
```

</details>

> 第二十六条　具有典型意义的地质遗迹，应当建立地质遗迹保护区；具有观赏、科普价值的地质遗迹，可以建立地质公园。地质遗迹保护区、地质公园的设立、建设和管理，按照国家和省有关规定执行。

[第 26 条 · 地质遗迹保护区与地质公园 · 查看 Lean 形式化](江苏省地质环境保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地质遗迹保护区与地质公园。具有典型意义的地质遗迹应建立保护区，具有观赏、科普价值时可以建立地质公园。两者的设立、建设和管理适用国家和省有关规定。 -/
def geologicalHeritageDesignations
    (representative scenicValue educationalValue : Bool) : Bool × Bool :=
  (representative, scenicValue && educationalValue)

theorem protectionAreaAndParkCanCoincide
    (representative scenicValue educationalValue : Bool) :
    geologicalHeritageDesignations representative scenicValue educationalValue = (true, true) ↔
      representative = true ∧ scenicValue = true ∧ educationalValue = true := by
  cases representative <;> cases scenicValue <;> cases educationalValue <;>
    decide

example : geologicalHeritageDesignations true true true = (true, true) := by decide
example : geologicalHeritageDesignations true true false = (true, false) := by decide
```

</details>

### [江苏省城乡供水管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十条　设区的市、县（市）城乡供水主管部门应当根据省城乡供水规划和城市总体规划、县人民政府所在地镇的总体规划以及水资源综合规划，会同有关部门组织编制城乡供水专项规划，经上一级城乡供水主管部门组织技术论证，报本级人民政府批准后组织实施。

[第 10 条 · 城乡供水专项规划组织实施的前置程序 · 查看 Lean 形式化](江苏省城乡供水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡供水专项规划组织实施的前置程序。设区的市、县（市）城乡供水主管部门依相关规划会同有关部门编制专项规划，经上一级主管部门组织技术论证并报本级政府批准后组织实施。 -/
def readyToImplementSpecialWaterPlan
    (jointlyPreparedUnderApplicablePlans higherAuthorityTechnicalReview localGovernmentApproved : Bool) : Bool :=
  jointlyPreparedUnderApplicablePlans && higherAuthorityTechnicalReview && localGovernmentApproved

theorem localApprovalRequiredForPlanImplementation (prepared reviewed : Bool) :
    readyToImplementSpecialWaterPlan prepared reviewed false = false := by
  cases prepared <;> cases reviewed <;> rfl

example : readyToImplementSpecialWaterPlan true true true = true := rfl
example : readyToImplementSpecialWaterPlan true false true = false := rfl
```

</details>

> 第四十六条　实行居民阶梯式水价和非居民用水超定额（超计划）累进加价制度。
> 实行阶梯式水价和超定额（超计划）累进加价的地区，可以在合理核定各级水量基数的情况下，适当扩大各级水量间的差价，促进节约用水。

[第 46 条 · 扩大各级水量间的差价 · 查看 Lean 形式化](江苏省城乡供水管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扩大各级水量间的差价。实行阶梯式水价和超定额（超计划）累进加价且合理核定各级水量基数的地区，可以适当扩大差价。 -/
def mayModeratelyWidenWaterPriceGaps
    (tieredPricing progressiveSurcharge reasonableTierVolumes : Bool) : Bool :=
  tieredPricing && progressiveSurcharge && reasonableTierVolumes

theorem reasonableTierVolumesRequiredForWideningPriceGaps (tiered progressive : Bool) :
    mayModeratelyWidenWaterPriceGaps tiered progressive false = false := by
  cases tiered <;> cases progressive <;> rfl

example : mayModeratelyWidenWaterPriceGaps true true true = true := rfl
example : mayModeratelyWidenWaterPriceGaps true false true = false := rfl
```

</details>

### [江苏省城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d)

索引公布日 2019-03-29，施行日 2019-05-01。

> 第三十二条　 下列建设项目的选址意见书由省城乡规划主管部门核发：
> （一）国务院及其有关部门批准或者核准的建设项目；
> （二）省投资主管部门批准或者核准且位于省级以上风景名胜区内的建设项目；
> （三）省投资主管部门批准或者核准且跨城市、县的建设项目。
> 其他建设项目的选址意见书，由城市、县城乡规划主管部门核发。
> 选址意见书的内容，应当包括建设项目的选址位置和下一阶段规划要求，附选址位置图。

[第 32 条 · 建设项目选址意见书的核发层级 · 查看 Lean 形式化](江苏省城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目选址意见书的核发层级。国务院及其有关部门批准或核准的项目由省主管部门核发，省投资主管部门批准或核准的项目在位于省级以上风景名胜区内或跨城市、县时也适用省级核发。 -/
def provincialSitingAuthority
    (stateCouncilApproved provincialInvestmentApproved scenicArea crossesCitiesOrCounties : Bool) :
    Bool :=
  stateCouncilApproved || (provincialInvestmentApproved && (scenicArea || crossesCitiesOrCounties))

theorem provincialSitingWithoutStateCouncilApproval
    (provincialInvestmentApproved scenicArea crossesCitiesOrCounties : Bool) :
    provincialSitingAuthority false provincialInvestmentApproved scenicArea crossesCitiesOrCounties =
      true ↔ provincialInvestmentApproved = true ∧
        (scenicArea = true ∨ crossesCitiesOrCounties = true) := by
  cases provincialInvestmentApproved <;> cases scenicArea <;> cases crossesCitiesOrCounties <;>
    decide

example : provincialSitingAuthority false true false true = true := by decide
example : provincialSitingAuthority false false true false = false := by decide
```

</details>

> 第五十四条　 除在农村集体土地上建设农村村民自建住房外，建设单位或者个人应当在施工现场醒目位置公示建设工程规划许可证样本以及经审定的建设工程设计方案总平面图、立面图，接受社会监督。法律、行政法规规定不得公开的除外。

[第 54 条 · 施工现场公示的例外 · 查看 Lean 形式化](江苏省城乡规划条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工现场公示的例外。建设单位或者个人原则上应公示建设工程规划许可证样本及经审定的总平面图、立面图。农村村民在农村集体土地上的自建住房与法律、行政法规规定不得公开的情形适用例外。 -/
def sitePostingRequired
    (ruralCollectiveLand villagersSelfBuiltHousing disclosureProhibited : Bool) : Bool :=
  !(ruralCollectiveLand && villagersSelfBuiltHousing) && !disclosureProhibited

theorem sitePostingRuralException (ruralCollectiveLand villagersSelfBuiltHousing : Bool) :
    sitePostingRequired ruralCollectiveLand villagersSelfBuiltHousing false = false ↔
      ruralCollectiveLand = true ∧ villagersSelfBuiltHousing = true := by
  cases ruralCollectiveLand <;> cases villagersSelfBuiltHousing <;> decide

example : sitePostingRequired true false false = true := by decide
example : sitePostingRequired true true false = false := by decide
example : sitePostingRequired false false true = false := by decide
```

</details>

### [江苏省实施宪法宣誓制度办法](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd3d0573a96)

索引公布日 2022-07-29，施行日 2022-07-29。

> 第二条　本省地方各级人民代表大会及县级以上地方各级人民代表大会常务委员会选举或者任命的国家工作人员，以及地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。

[第 2 条 · 地方国家工作人员就职宣誓 · 查看 Lean 形式化](江苏省实施宪法宣誓制度办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方国家工作人员就职宣誓。以产生机关、产生方式和就职状态判定公开宣誓义务。 -/
inductive SelectingBody where
  | assembly | standingCommittee | government | supervisionCommission | court | procuratorate | other

inductive SelectionMode where
  | election | appointment

def coveredSelection (body : SelectingBody) (atLeastCounty : Bool) (mode : SelectionMode) : Bool :=
  match body, mode with
  | .assembly, _ => true
  | .standingCommittee, _ => atLeastCounty
  | .government, .appointment | .supervisionCommission, .appointment
  | .court, .appointment | .procuratorate, .appointment => true
  | _, _ => false

def publicOathRequired (body : SelectingBody) (mode : SelectionMode)
    (atLeastCounty stateWorker takingOffice : Bool) : Bool :=
  stateWorker && takingOffice && coveredSelection body atLeastCounty mode

theorem assembly_selection_requires_public_oath (mode : SelectionMode) (atLeastCounty : Bool) :
    publicOathRequired .assembly mode atLeastCounty true true = true := by
  cases mode <;> rfl

example : publicOathRequired .court .appointment false true true = true := by decide
example : publicOathRequired .standingCommittee .appointment false true true = false := by decide
example : publicOathRequired .assembly .election true true false = false := by decide
```

</details>

> 第六条　县级以上地方各级人民代表大会常务委员会任命的本级人民代表大会常务委员会副秘书长，工作委员会主任、副主任、委员，办事机构主任、副主任，代表资格审查委员会主任委员、副主任委员、委员，决定任命的本级人民政府秘书长和政府组成部门的厅长、局长、主任等，在依照法定程序产生后，进行宪法宣誓。宣誓仪式由本级人民代表大会常务委员会主任会议组织，承担人事任免工作的机构负责具体工作。

[第 6 条 · 县级以上地方人大常委会有关任命人员宣誓 · 查看 Lean 形式化](江苏省实施宪法宣誓制度办法.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上地方人大常委会有关任命人员宣誓。已依法产生的列明任命人员应宣誓，并由本级人大常委会主任会议组织、承担人事任免工作的机构负责具体工作。 -/
inductive ListedAppointment where
  | standingCommitteeAppointment | governmentDecisionAppointment | other

structure OathArrangement where
  mustSwear : Bool
  directorsMeetingOrganizes : Bool
  appointmentsOfficeHandlesDetails : Bool
  deriving DecidableEq

def appointmentOath (appointment : ListedAppointment) (atLeastCounty legallySelected : Bool) :
    OathArrangement :=
  let covered := match appointment with
    | .other => false
    | _ => atLeastCounty && legallySelected
  ⟨covered, covered, covered⟩

theorem appointed_government_officers_oath_organizer :
    (appointmentOath .governmentDecisionAppointment true true).directorsMeetingOrganizes = true := rfl

example : appointmentOath .standingCommitteeAppointment true true = ⟨true, true, true⟩ := by decide
example : appointmentOath .governmentDecisionAppointment true false = ⟨false, false, false⟩ := by decide
example : appointmentOath .other true true = ⟨false, false, false⟩ := by decide
```

</details>

### [江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4)

索引公布日 2022-07-29，施行日 2022-07-29。

> 第六条　人大街道工委设主任，并可以设副主任一人至二人，设委员三人至七人。主任、副主任、委员由常务委员会主任会议提名，常务委员会任免。
> 人大街道工委组成人员中应当有一定比例的市辖区、不设区的市人民代表大会代表，其中主任应当为市辖区、不设区的市人民代表大会代表。

[第 6 条 · 人数和主任代表身份 · 查看 Lean 形式化](江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人数和主任代表身份。副主任可不设，设立时为一至二人，委员为三至七人，且主任是本级人大代表。 -/
def compositionConditions (deputies members : Nat) (chairIsRepresentative : Bool) : Prop :=
  deputies ≤ 2 ∧ 3 ≤ members ∧ members ≤ 7 ∧ chairIsRepresentative = true

theorem memberCountLowerBound {deputies members : Nat} {chairIsRepresentative : Bool}
    (h : compositionConditions deputies members chairIsRepresentative) : 3 ≤ members :=
  h.2.1

example : compositionConditions 0 3 true := by unfold compositionConditions; decide
example : ¬ compositionConditions 1 8 true := by unfold compositionConditions; decide
```

</details>

> 第九条　人大街道工委会议一般每两个月召开一次，也可以根据实际情况组织召开。会议由人大街道工委主任召集，主任因故不能召集会议时可以委托副主任或者委员召集。

[第 9 条 · 受托召集 · 查看 Lean 形式化](江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受托召集。主任因故不能召集时，可以委托副主任或者委员召集。 -/
def canConveneByDelegation (chairUnavailable delegated eligibleRole : Bool) : Bool :=
  chairUnavailable && delegated && eligibleRole

theorem delegationRequiresChairUnavailable (delegated eligibleRole : Bool) :
    canConveneByDelegation false delegated eligibleRole = false := rfl

example : canConveneByDelegation true true true = true := rfl
example : canConveneByDelegation true true false = false := rfl
```

</details>

> 第十六条　常务委员会召开会议时，不是常务委员会组成人员的人大街道工委主任列席会议。
> 街道召开的重要会议，应当通知人大街道工委主任、副主任参加；人大街道工委主任、副主任可以对有关工作提出意见建议。

[第 16 条 · 主任列席常委会会议 · 查看 Lean 形式化](江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主任列席常委会会议。常委会召开会议时，主任若非常委会组成人员，则列席会议。 -/
def chairRequiredToAttend (committeeMeeting chairIsMember : Bool) : Bool :=
  committeeMeeting && !chairIsMember

theorem memberDoesNotTriggerAttendance (committeeMeeting : Bool) :
    chairRequiredToAttend committeeMeeting true = false := by
  cases committeeMeeting <;> rfl

example : chairRequiredToAttend true false = true := rfl
example : chairRequiredToAttend false false = false := rfl
```

</details>

### [江苏省水利工程管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第七条　水利工程管理范围内属于国家所有的土地，由水利工程管理单位进行管理和使用。其中，已经县级以上地方人民政府批准，由其他单位或个人使用的，可继续由原单位或个人使用。属于集体所有的土地，其所有权和使用权不变。但以上所有从事生产经营的单位和个人，必须服从水利工程管理单位的安全监督，不得进行损害水利工程和设施的任何活动。

[第 7 条 · 水利工程管理范围内国有土地的原使用人 · 查看 Lean 形式化](江苏省水利工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水利工程管理范围内国有土地的原使用人。其他单位或个人已经县级以上地方人民政府批准使用的，可以继续使用。 -/
def mayContinueUse (stateOwned inScope priorApproval countyOrAbove : Bool) : Bool :=
  stateOwned && inScope && priorApproval && countyOrAbove

theorem approvedUseMayContinue : mayContinueUse true true true true = true := by decide

example : mayContinueUse true true true false = false := by decide
example : mayContinueUse true true false true = false := by decide
```

</details>

> 第十五条　确因生产、工作需要，必须在水利工程管理范围内兴建工程设施和建筑物的，建设项目的工程建设方案应当经县级以上水利部门审查同意，工程设施和建筑物的位置和界限应当经县级以上水利部门审查批准。
> 在水利工程管理范围内，改变工程设施及建筑物的使用用途以及工程位置、布局、结构，应事先征得水利部门同意。

[第 15 条 · 确因生产、工作需要在水利工程管理范围内新建设施和建筑物 · 查看 Lean 形式化](江苏省水利工程管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确因生产、工作需要在水利工程管理范围内新建设施和建筑物。建设方案须经县级以上水利部门审查同意，位置和界限须经该层级部门审查批准。 -/
def newWorksReviewSatisfied (planAgreed locationAndBoundaryApproved : Bool) : Bool :=
  planAgreed && locationAndBoundaryApproved

theorem newWorksRequireBothReviews (plan locationAndBoundary : Bool) :
    newWorksReviewSatisfied plan locationAndBoundary = true ↔
      plan = true ∧ locationAndBoundary = true := by
  cases plan <;> cases locationAndBoundary <;> decide

example : newWorksReviewSatisfied true true = true := by decide
example : newWorksReviewSatisfied true false = false := by decide
```

</details>

> 第三十二条　对违反本条例规定，造成国家、集体、个人经济损失的，受害人可以请求县级以上水利部门调解处理，也可以直接向人民法院提起民事诉讼。

[第 32 条 · 违反条例并造成经济损失时的民事救济 · 查看 Lean 形式化](江苏省水利工程管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反条例并造成经济损失时的民事救济。受害人可以请求县级以上水利部门调解，也可以直接提起民事诉讼。 -/
inductive CivilRoute where
  | countyWaterMediation
  | directCivilSuit
  | townshipWaterMediation

def civilRouteAvailable (violation economicLoss : Bool) (route : CivilRoute) : Bool :=
  violation && economicLoss && (match route with
    | .countyWaterMediation | .directCivilSuit => true
    | .townshipWaterMediation => false)

theorem victimMayChooseEitherRoute :
    civilRouteAvailable true true .countyWaterMediation = true ∧
      civilRouteAvailable true true .directCivilSuit = true := by decide

example : civilRouteAvailable true true .directCivilSuit = true := by decide
example : civilRouteAvailable true false .directCivilSuit = false := by decide
```

</details>

### [江苏省电动自行车管理条例](https://www.jsrd.gov.cn/qwfb/sjfg/202005/t20200515_1221158.shtml)

2020年5月15日通过，2020年7月1日起施行。

> 第二十条　电动自行车有下列情形之一的，不得上道路行驶：
> （一）使用满十年；
> （二）违反本条例拼装、改装或者加装；
> （三）制动、鸣号、灯光及夜间反光装置等安全设备性能不符合安全要求。

[第 20 条 · 第一至三项 · 查看 Lean 形式化](江苏省电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条。假定属于条例所指电动自行车，使用年限为已经过的完整年数。
altered 指违反本条例拼装、改装或加装，safe 表示安全设备性能达标。
使用起点和性能认定由外部提供。排除本条禁令不代表满足所有上路条件。 -/
def vehicleBan (years : Nat) (altered safe : Prop) : Prop :=
  10 ≤ years ∨ altered ∨ ¬ safe

theorem noVehicleBan (years : Nat) (altered safe : Prop) :
    ¬ vehicleBan years altered safe ↔ years < 10 ∧ ¬ altered ∧ safe := by
  classical
  simp [vehicleBan]

example : vehicleBan 10 False True := Or.inl (by decide)
example : vehicleBan 9 False False := Or.inr (Or.inr id)
```

</details>

> 第二十一条　在道路上驾驶电动自行车应当年满十六周岁。
> 成年人驾驶电动自行车只能搭载一名十六周岁以下的未成年人，搭载六周岁以下未成年人的应当使用安全座椅。
> 十六周岁以上未成年人驾驶电动自行车不得搭载人员。
> 驾驶电动自行车载物的，应当遵守法律、法规的规定。

[第 21 条 · 第一、三款 · 查看 Lean 形式化](江苏省电动自行车管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条第一、三款。只考察已确认为未成年人的驾驶人，年龄按周岁，
passengers 是驾驶人之外的乘客总数。成年人载人及载物规则另行判断。 -/
def driverAge (age : Nat) : Prop := 16 ≤ age

def minorPassengerRule (age passengers : Nat) : Prop :=
  16 ≤ age → passengers = 0

theorem minorAlone (age passengers : Nat) :
    (driverAge age ∧ minorPassengerRule age passengers) ↔ 16 ≤ age ∧ passengers = 0 := by
  unfold driverAge minorPassengerRule
  omega

example : driverAge 16 ∧ ¬ minorPassengerRule 16 1 := by
  simp [driverAge, minorPassengerRule]
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [中国（江苏）自由贸易试验区条例](原文/中国（江苏）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230) | 73 | [6](中国（江苏）自由贸易试验区条例.lean#L11) · [第 9 条 · 分项义务](条文补录301.lean#L14) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L13) · [14](中国（江苏）自由贸易试验区条例.lean#L26) · [第 28 条 · 鼓励事项](条文补录1501.lean#L12) · [第 42 条 · 支持事项](条文补录1501.lean#L26) · [第 45 条 · 支持事项](条文补录1501.lean#L40) · [第 51 条 · 支持事项](条文补录1501.lean#L54) · [第 65 条 · 及时办理](条文补录1201.lean#L26) |
| [昆山深化两岸产业合作试验区条例](原文/昆山深化两岸产业合作试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105) | 52 | [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L19) · [6](昆山深化两岸产业合作试验区条例.lean#L11) · [第 7 条 · 并列三项任务](条文补录1101.lean#L13) · [第 11 条 · 支持事项](条文补录1501.lean#L68) · [13](昆山深化两岸产业合作试验区条例.lean#L40) · [第 15 条 · 支持事项](条文补录1501.lean#L82) · [第 17 条 · 支持事项](条文补录1501.lean#L96) · [第 18 条 · 支持事项](条文补录1501.lean#L110) · [第 21 条 · 义务](行为规范001.lean#L23) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 30 条 · 支持事项](条文补录1501.lean#L124) · [第 31 条 · 支持事项](条文补录1501.lean#L138) · [第 33 条 · 主体许可行为](条文补录901.lean#L12) · [第 34 条 · 支持事项](条文补录1501.lean#L152) · [第 37 条 · 条件义务](条文补录401.lean#L15) · [第 41 条 · 分句条件义务](条文补录601.lean#L14) · [第 43 条 · 法律法规转致](条文补录1001.lean#L13) · [第 48 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 49 条 · 鼓励事项](条文补录1501.lean#L166) |
| [江苏省12345热线条例](原文/江苏省12345热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef) | 36 | [第 4 条 · 义务](行为规范002.lean#L1074) · [7](江苏省12345热线条例.lean#L11) · [第 9 条 · 如实提供](条文补录1201.lean#L39) · [第 10 条 · 义务](行为规范002.lean#L1078) · [第 12 条 · 工作日数余量](条文补录001.lean#L14) · [13](江苏省12345热线条例.lean#L34) · [第 14 条 · 期限余量](数值规则.lean#L11) · [第 15 条 · 列举情形之一](条文补录301.lean#L35) · [第 16 条 · 义务](行为规范002.lean#L1082) · [第 18 条 · 义务](行为规范002.lean#L1086) · [第 19 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 21 条 · 县级以上职责](条文补录701.lean#L14) · [第 22 条 · 直接负责事项](条文补录801.lean#L11) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 24 条 · 阶段义务](条文补录501.lean#L15) · [第 25 条 · 义务](行为规范002.lean#L1090) · [第 26 条 · 义务](行为规范002.lean#L1094) · [第 27 条 · 并列三项任务](条文补录1101.lean#L26) · [第 28 条 · 并列两项任务](条文补录1101.lean#L39) · [第 30 条 · 并列四项任务](条文补录1101.lean#L52) · [第 31 条 · 义务](行为规范002.lean#L1098) · [第 36 条 · 施行日](条文补录001.lean#L30) |
| [江苏省不动产登记条例](原文/江苏省不动产登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d) | 110 | [第 11 条 · 义务](行为规范003.lean#L12) · [第 13 条 · 义务](行为规范003.lean#L16) · [第 15 条 · 任一情形](条文补录001.lean#L43) · [第 16 条 · 任一情形](条文补录001.lean#L65) · [18](江苏省不动产登记条例.lean#L11) · [第 22 条 · 数量上限](条文补录101.lean#L13) · [第 28 条 · 数量下限](条文补录101.lean#L24) · [第 29 条 · 工作日数余量](条文补录001.lean#L85) · [32](江苏省不动产登记条例.lean#L27) · [第 39 条 · 期限余量](数值规则.lean#L27) · [第 89 条 · 日数余量](条文补录001.lean#L100) · [第 90 条 · 书面方式](条文补录1201.lean#L52) · [第 96 条 · 义务](行为规范003.lean#L20) · [第 102 条 · 工作日数余量](条文补录001.lean#L114) · [第 103 条 · 主体许可行为](条文补录901.lean#L25) · [第 107 条 · 罚款区间](条文补录001.lean#L128) |
| [江苏省专业技术人员继续教育条例](原文/江苏省专业技术人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L56) · [第 5 条 · 义务](行为规范003.lean#L27) · [第 7 条 · 并列两项任务](条文补录1101.lean#L65) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 10 条 · 条件许可行为](条文补录901.lean#L38) · [第 11 条 · 分项义务](条文补录301.lean#L73) · [第 12 条 · 规定要求核对](条文补录1401.lean#L26) · [第 14 条 · 义务](行为规范003.lean#L31) · [15](江苏省专业技术人员继续教育条例.lean#L11) · [第 17 条 · 全部条件](条文补录001.lean#L141) · [第 18 条 · 如实提供](条文补录1201.lean#L65) · [第 19 条 · 义务](行为规范003.lean#L35) · [21](江苏省专业技术人员继续教育条例.lean#L29) · [第 23 条 · 鼓励事项](条文补录1501.lean#L194) · [第 26 条 · 期限余量](数值规则.lean#L40) |
| [江苏省专利促进条例](原文/江苏省专利促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd) | 38 | [第 2 条 · 地域和事项](条文补录301.lean#L94) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 义务](行为规范003.lean#L42) · [第 5 条 · 义务](行为规范003.lean#L46) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 8 条 · 并列四项任务](条文补录1101.lean#L78) · [第 9 条 · 义务](行为规范003.lean#L50) · [10](江苏省专利促进条例.lean#L11) · [第 12 条 · 义务](行为规范003.lean#L54) · [第 14 条 · 鼓励事项](条文补录1501.lean#L208) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 17 条 · 条件许可行为](条文补录901.lean#L51) · [第 19 条 · 阶段义务](条文补录501.lean#L28) · [第 22 条 · 任一情形](条文补录001.lean#L159) · [第 23 条 · 条件义务](条文补录401.lean#L28) · [第 24 条 · 列举情形之一](条文补录301.lean#L110) · [第 25 条 · 义务](行为规范003.lean#L58) · [第 27 条 · 阶段义务](条文补录501.lean#L41) · [第 28 条 · 义务](行为规范003.lean#L62) · [第 29 条 · 条件许可行为](条文补录901.lean#L64) · [第 30 条 · 期限余量](数值规则.lean#L53) · [第 31 条 · 任一情形](条文补录001.lean#L176) · [32](江苏省专利促进条例.lean#L34) · [第 33 条 · 条件许可行为](条文补录901.lean#L77) · [第 34 条 · 义务](行为规范003.lean#L66) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L26) |
| [江苏省中医药条例](原文/江苏省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4) | 77 | [第 2 条 · 地域和事项](条文补录301.lean#L130) · [第 4 条 · 义务](行为规范003.lean#L73) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范003.lean#L77) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 10 条 · 鼓励事项](条文补录1501.lean#L236) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 12 条 · 义务](行为规范003.lean#L81) · [第 14 条 · 义务](行为规范003.lean#L85) · [第 17 条 · 条件义务](条文补录401.lean#L41) · [第 21 条 · 义务](行为规范003.lean#L89) · [第 24 条 · 义务](行为规范003.lean#L93) · [第 25 条 · 义务](行为规范003.lean#L97) · [第 26 条 · 义务](行为规范003.lean#L101) · [第 27 条 · 标准规范核对](条文补录1401.lean#L52) · [第 28 条 · 义务](行为规范003.lean#L105) · [第 29 条 · 义务](行为规范003.lean#L109) · [第 30 条 · 义务](行为规范003.lean#L113) · [第 31 条 · 并列两项任务](条文补录1101.lean#L91) · [第 33 条 · 义务](行为规范003.lean#L117) · [第 39 条 · 分句条件义务](条文补录601.lean#L40) · [第 40 条 · 义务](行为规范003.lean#L121) · [第 41 条 · 县级以上职责](条文补录701.lean#L27) · [第 42 条 · 县级以上职责](条文补录701.lean#L40) · [第 43 条 · 义务](行为规范003.lean#L125) · [第 44 条 · 义务](行为规范003.lean#L129) · [第 45 条 · 义务](行为规范003.lean#L133) · [第 47 条 · 义务](行为规范003.lean#L137) · [第 49 条 · 义务](行为规范003.lean#L141) · [第 50 条 · 鼓励事项](条文补录1501.lean#L250) · [第 51 条 · 义务](行为规范003.lean#L145) · [第 52 条 · 义务](行为规范003.lean#L149) · [第 53 条 · 义务](行为规范003.lean#L153) · [第 54 条 · 义务](行为规范003.lean#L157) · [第 55 条 · 义务](行为规范003.lean#L161) · [第 56 条 · 鼓励事项](条文补录1501.lean#L264) · [第 57 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 58 条 · 义务](行为规范003.lean#L165) · [59](江苏省中医药条例.lean#L11) · [第 60 条 · 鼓励事项](条文补录1501.lean#L292) · [第 61 条 · 义务](行为规范003.lean#L169) · [62](江苏省中医药条例.lean#L27) · [第 64 条 · 主体许可行为](条文补录901.lean#L90) · [第 65 条 · 义务](行为规范003.lean#L173) · [第 67 条 · 鼓励事项](条文补录1501.lean#L306) · [第 68 条 · 任一情形](条文补录001.lean#L195) · [第 69 条 · 义务](行为规范003.lean#L177) · [第 70 条 · 义务](行为规范003.lean#L181) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 74 条 · 罚款区间](数值规则.lean#L66) |
| [江苏省中小企业促进条例](原文/江苏省中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d) | 74 | [第 4 条 · 县级以上职责](条文补录701.lean#L53) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L30) · [第 7 条 · 义务](行为规范001.lean#L34) · [第 9 条 · 义务](行为规范001.lean#L38) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L42) · [第 14 条 · 义务](行为规范001.lean#L46) · [第 15 条 · 义务](行为规范001.lean#L50) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 18 条 · 义务](行为规范001.lean#L54) · [第 19 条 · 支持事项](条文补录1501.lean#L334) · [第 20 条 · 及时办理](条文补录1201.lean#L78) · [第 21 条 · 县级以上职责](条文补录701.lean#L66) · [第 24 条 · 义务](行为规范001.lean#L58) · [25](江苏省中小企业促进条例.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L62) · [28](江苏省中小企业促进条例.lean#L34) · [第 31 条 · 义务](行为规范001.lean#L66) · [第 33 条 · 鼓励事项](条文补录1501.lean#L348) · [第 36 条 · 鼓励事项](条文补录1501.lean#L362) · [第 37 条 · 义务](行为规范001.lean#L70) · [第 38 条 · 义务](行为规范001.lean#L74) · [第 39 条 · 义务](行为规范001.lean#L78) · [第 40 条 · 义务](行为规范001.lean#L82) · [第 42 条 · 比例下限](条文补录101.lean#L43) · [第 43 条 · 义务](行为规范001.lean#L86) · [第 44 条 · 义务](行为规范001.lean#L90) · [第 46 条 · 义务](行为规范001.lean#L94) · [第 47 条 · 义务](行为规范001.lean#L98) · [第 50 条 · 义务](行为规范001.lean#L102) · [第 51 条 · 义务](行为规范001.lean#L106) · [第 52 条 · 义务](行为规范001.lean#L110) · [第 53 条 · 义务](行为规范001.lean#L114) · [第 54 条 · 义务](行为规范001.lean#L118) · [第 55 条 · 及时办理](条文补录1201.lean#L91) · [第 57 条 · 义务](行为规范001.lean#L122) · [第 58 条 · 义务](行为规范001.lean#L126) · [第 59 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 61 条 · 义务](行为规范001.lean#L130) · [第 62 条 · 义务与禁止](条文补录601.lean#L53) · [第 63 条 · 义务与禁止](条文补录601.lean#L66) · [第 68 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 69 条 · 义务](行为规范001.lean#L134) · [第 71 条 · 义务](行为规范001.lean#L138) |
| [江苏省中小学生人身伤害事故预防与处理条例](原文/江苏省中小学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L146) · [第 4 条 · 义务](行为规范003.lean#L188) · [第 6 条 · 义务](行为规范003.lean#L192) · [第 8 条 · 分项义务](条文补录301.lean#L162) · [第 9 条 · 义务](行为规范003.lean#L196) · [第 10 条 · 会同办理](条文补录1201.lean#L117) · [第 12 条 · 义务](行为规范003.lean#L200) · [第 13 条 · 义务](行为规范003.lean#L204) · [第 15 条 · 义务](行为规范003.lean#L208) · [第 17 条 · 义务](行为规范003.lean#L212) · [第 20 条 · 立即办理](条文补录1201.lean#L130) · [第 21 条 · 条件义务](条文补录401.lean#L54) · [第 22 条 · 日数余量](条文补录001.lean#L214) · [第 24 条 · 日数余量](条文补录001.lean#L228) · [第 26 条 · 期限余量](数值规则.lean#L79) · [29](江苏省中小学生人身伤害事故预防与处理条例.lean#L11) · [30](江苏省中小学生人身伤害事故预防与处理条例.lean#L27) · [第 31 条 · 义务](行为规范003.lean#L216) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 35 条 · 条件许可行为](条文补录901.lean#L103) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L65) |
| [江苏省乡村振兴促进条例](原文/江苏省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213) | 88 | [第 2 条 · 地域和事项](条文补录301.lean#L181) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 7 条 · 义务](行为规范001.lean#L145) · [第 10 条 · 义务](行为规范001.lean#L149) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 13 条 · 义务](行为规范001.lean#L153) · [第 14 条 · 义务](行为规范001.lean#L157) · [第 15 条 · 各级职责](条文补录701.lean#L79) · [第 16 条 · 义务](行为规范001.lean#L161) · [第 17 条 · 县级以上职责](条文补录701.lean#L92) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 21 条 · 义务](行为规范001.lean#L165) · [第 22 条 · 义务](行为规范001.lean#L169) · [第 23 条 · 义务](行为规范001.lean#L173) · [第 24 条 · 义务](行为规范001.lean#L177) · [第 25 条 · 各级职责](条文补录701.lean#L105) · [第 26 条 · 义务](行为规范001.lean#L181) · [第 28 条 · 并列两项任务](条文补录1101.lean#L104) · [第 29 条 · 并列三项任务](条文补录1101.lean#L117) · [第 30 条 · 义务](行为规范001.lean#L185) · [第 31 条 · 义务](行为规范001.lean#L189) · [第 32 条 · 义务](行为规范001.lean#L193) · [第 33 条 · 义务](行为规范001.lean#L197) · [第 35 条 · 义务](行为规范001.lean#L201) · [第 36 条 · 义务](行为规范001.lean#L205) · [第 37 条 · 并列两项任务](条文补录1101.lean#L130) · [第 38 条 · 义务](行为规范001.lean#L209) · [第 39 条 · 义务](行为规范001.lean#L213) · [第 40 条 · 义务](行为规范001.lean#L217) · [第 41 条 · 义务](行为规范001.lean#L221) · [第 42 条 · 义务](行为规范001.lean#L225) · [第 43 条 · 加强工作](条文补录1701.lean#L12) · [第 44 条 · 义务](行为规范001.lean#L229) · [第 45 条 · 义务](行为规范001.lean#L233) · [第 46 条 · 义务](行为规范001.lean#L237) · [第 49 条 · 义务](行为规范001.lean#L241) · [第 50 条 · 义务](行为规范001.lean#L245) · [第 51 条 · 义务](行为规范001.lean#L249) · [第 52 条 · 义务](行为规范001.lean#L253) · [第 53 条 · 并列三项任务](条文补录1101.lean#L143) · [第 54 条 · 义务](行为规范001.lean#L257) · [第 55 条 · 制定文件](条文补录1601.lean#L64) · [第 56 条 · 并列四项任务](条文补录1101.lean#L156) · [第 57 条 · 义务](行为规范001.lean#L261) · [第 58 条 · 各级职责](条文补录701.lean#L118) · [第 59 条 · 义务](行为规范001.lean#L265) · [第 60 条 · 义务](行为规范001.lean#L269) · [第 61 条 · 义务](行为规范001.lean#L273) · [第 62 条 · 义务](行为规范001.lean#L277) · [第 63 条 · 并列两项任务](条文补录1101.lean#L169) · [第 64 条 · 义务](行为规范001.lean#L281) · [第 65 条 · 义务](行为规范001.lean#L285) · [66](江苏省乡村振兴促进条例.lean#L11) · [第 67 条 · 义务](行为规范001.lean#L289) · [第 68 条 · 义务](行为规范001.lean#L293) · [第 69 条 · 义务](行为规范001.lean#L297) · [第 70 条 · 各级职责](条文补录701.lean#L131) · [第 71 条 · 义务](行为规范001.lean#L301) · [第 72 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 73 条 · 并列原则核对](条文补录1401.lean#L65) · [第 74 条 · 义务](行为规范001.lean#L305) · [第 75 条 · 义务](行为规范001.lean#L309) · [第 76 条 · 义务](行为规范001.lean#L313) · [第 77 条 · 义务](行为规范001.lean#L317) · [78](江苏省乡村振兴促进条例.lean#L29) · [第 79 条 · 义务](行为规范001.lean#L321) · [第 82 条 · 鼓励事项](条文补录1501.lean#L376) · [第 83 条 · 义务](行为规范001.lean#L325) · [第 84 条 · 义务](行为规范001.lean#L329) · [第 86 条 · 刑事责任分支](条文补录1001.lean#L78) |
| [江苏省乡镇人民代表大会工作条例](原文/江苏省乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9) | 38 | [第 5 条 · 清单职权适用](条文补录2001.lean#L13) · [第 6 条 · 行使条件与完整事项](条文补录2101.lean#L64) · [第 13 条 · 清单职权适用](条文补录2001.lean#L27) · [17](江苏省乡镇人民代表大会工作条例.lean#L11) · [20](江苏省乡镇人民代表大会工作条例.lean#L28) · [第 23 条 · 分句条件义务](条文补录601.lean#L79) · [24](江苏省乡镇人民代表大会工作条例.lean#L45) · [第 26 条 · 清单职责适用](条文补录2001.lean#L41) · [第 27 条 · 分项义务](条文补录301.lean#L197) · [第 31 条 · 分项义务](条文补录301.lean#L224) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 35 条 · 直接负责事项](条文补录801.lean#L71) |
| [江苏省云台山风景名胜区管理条例](原文/江苏省云台山风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be) | 35 | [第 6 条 · 义务](行为规范003.lean#L223) · [第 7 条 · 义务](行为规范003.lean#L227) · [第 10 条 · 义务](行为规范003.lean#L231) · [11](江苏省云台山风景名胜区管理条例.lean#L11) · [第 12 条 · 义务](行为规范003.lean#L235) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 16 条 · 禁止行为](条文补录001.lean#L243) · [第 17 条 · 义务](行为规范003.lean#L239) · [第 20 条 · 并列两项任务](条文补录1101.lean#L182) · [22](江苏省云台山风景名胜区管理条例.lean#L26) · [第 23 条 · 及时办理](条文补录1201.lean#L156) · [第 24 条 · 义务](行为规范003.lean#L243) · [第 27 条 · 义务](行为规范003.lean#L247) · [第 28 条 · 义务](行为规范003.lean#L251) · [第 29 条 · 义务](行为规范003.lean#L255) · [第 30 条 · 义务](行为规范003.lean#L259) · [第 31 条 · 义务](行为规范003.lean#L263) · [第 32 条 · 义务](行为规范003.lean#L267) · [第 33 条 · 罚款区间](数值规则.lean#L92) · [第 34 条 · 司法机关追究分支](条文补录1001.lean#L91) · [第 35 条 · 施行日](条文补录001.lean#L266) |
| [江苏省交通建设工程质量和安全生产监督管理条例](原文/江苏省交通建设工程质量和安全生产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda) | 53 | [第 2 条 · 地域和事项](条文补录301.lean#L247) · [第 4 条 · 义务](行为规范003.lean#L274) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 8 条 · 义务](行为规范003.lean#L278) · [第 9 条 · 规定要求核对](条文补录1401.lean#L78) · [10](江苏省交通建设工程质量和安全生产监督管理条例.lean#L11) · [第 11 条 · 义务](行为规范003.lean#L282) · [第 13 条 · 义务](行为规范003.lean#L286) · [第 14 条 · 义务](行为规范003.lean#L290) · [第 15 条 · 义务](行为规范003.lean#L294) · [第 16 条 · 并列义务](条文补录401.lean#L67) · [第 20 条 · 分句条件义务](条文补录601.lean#L92) · [第 24 条 · 两项禁止](条文补录601.lean#L105) · [第 25 条 · 条件义务](条文补录401.lean#L80) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 29 条 · 义务](行为规范003.lean#L298) · [第 32 条 · 清单职责适用](条文补录2001.lean#L55) · [第 33 条 · 分句条件义务](条文补录601.lean#L118) · [第 34 条 · 义务](行为规范003.lean#L302) · [第 36 条 · 期限余量](数值规则.lean#L109) · [37](江苏省交通建设工程质量和安全生产监督管理条例.lean#L29) · [第 38 条 · 日数余量](条文补录001.lean#L279) · [第 39 条 · 日数余量](条文补录001.lean#L293) · [第 40 条 · 义务](行为规范003.lean#L306) · [第 41 条 · 义务](行为规范003.lean#L310) · [第 42 条 · 义务](行为规范003.lean#L314) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L104) · [第 44 条 · 罚款区间](条文补录001.lean#L307) · [第 45 条 · 罚款区间](条文补录001.lean#L320) · [第 46 条 · 罚款区间](条文补录001.lean#L333) · [第 47 条 · 罚款区间](条文补录001.lean#L346) · [第 48 条 · 罚款区间](条文补录001.lean#L363) · [第 49 条 · 罚款区间](条文补录001.lean#L376) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L117) |
| [江苏省产业技术研究院发展促进条例](原文/江苏省产业技术研究院发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714) | 32 | [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 7 条 · 分项义务](条文补录301.lean#L265) · [第 8 条 · 分项义务](条文补录301.lean#L288) · [第 10 条 · 分项义务](条文补录301.lean#L311) · [第 12 条 · 支持事项](条文补录1501.lean#L390) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [16](江苏省产业技术研究院发展促进条例.lean#L11) · [第 17 条 · 鼓励事项](条文补录1501.lean#L404) · [第 27 条 · 县级以上职责](条文补录701.lean#L144) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L103) · [30](江苏省产业技术研究院发展促进条例.lean#L27) · [第 32 条 · 施行日](条文补录001.lean#L389) |
| [江苏省人力资源市场条例](原文/江苏省人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L332) · [第 5 条 · 义务](行为规范003.lean#L321) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 义务](行为规范003.lean#L325) · [第 9 条 · 义务](行为规范003.lean#L329) · [第 10 条 · 义务](行为规范003.lean#L333) · [第 11 条 · 义务](行为规范003.lean#L337) · [第 12 条 · 义务](行为规范003.lean#L341) · [第 13 条 · 义务](行为规范003.lean#L345) · [第 18 条 · 义务](行为规范003.lean#L349) · [20](江苏省人力资源市场条例.lean#L11) · [第 21 条 · 义务](行为规范003.lean#L353) · [第 22 条 · 并列三项任务](条文补录1101.lean#L195) · [第 23 条 · 义务](行为规范003.lean#L357) · [第 25 条 · 义务](行为规范003.lean#L361) · [第 26 条 · 县级以上职责](条文补录701.lean#L157) · [第 27 条 · 义务](行为规范003.lean#L365) · [第 28 条 · 义务](行为规范003.lean#L369) · [第 29 条 · 义务](行为规范003.lean#L373) · [第 30 条 · 义务](行为规范003.lean#L377) · [第 31 条 · 鼓励事项](条文补录1501.lean#L418) · [第 32 条 · 如实提供](条文补录1201.lean#L182) · [第 33 条 · 义务与禁止](条文补录601.lean#L131) · [第 34 条 · 分句条件义务](条文补录601.lean#L144) · [35](江苏省人力资源市场条例.lean#L26) · [第 36 条 · 义务](行为规范003.lean#L381) · [第 37 条 · 未满周岁](条文补录101.lean#L58) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 39 条 · 规定要求核对](条文补录1401.lean#L91) · [第 40 条 · 并列两项任务](条文补录1101.lean#L208) · [第 41 条 · 义务](行为规范003.lean#L385) · [第 43 条 · 义务](行为规范003.lean#L389) · [第 44 条 · 义务](行为规范003.lean#L393) · [第 45 条 · 义务](行为规范003.lean#L397) · [第 46 条 · 义务](行为规范003.lean#L401) · [第 47 条 · 义务](行为规范003.lean#L405) · [第 49 条 · 法律法规转致](条文补录1001.lean#L130) · [第 50 条 · 施行日](条文补录001.lean#L402) |
| [江苏省人口与计划生育条例](原文/江苏省人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449) | 47 | [第 3 条 · 县级以上职责](条文补录701.lean#L170) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 8 条 · 义务](行为规范003.lean#L412) · [第 10 条 · 直接负责事项](条文补录801.lean#L116) · [第 12 条 · 组织开展活动](条文补录1701.lean#L25) · [第 14 条 · 义务](行为规范003.lean#L416) · [18](江苏省人口与计划生育条例.lean#L11) · [第 24 条 · 数量下限](条文补录101.lean#L83) · [第 26 条 · 义务](行为规范003.lean#L420) · [第 27 条 · 义务](行为规范003.lean#L424) · [第 28 条 · 义务](行为规范003.lean#L428) · [第 29 条 · 义务](行为规范003.lean#L432) · [第 30 条 · 县级以上职责](条文补录701.lean#L183) · [31](江苏省人口与计划生育条例.lean#L36) · [第 33 条 · 义务](行为规范003.lean#L436) · [第 43 条 · 罚款区间](数值规则.lean#L123) |
| [江苏省人民代表大会专门委员会工作条例（试行）](原文/江苏省人民代表大会专门委员会工作条例（试行）.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949) | 37 | [9](江苏省人民代表大会专门委员会工作条例（试行）.lean#L11) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L91) · [13](江苏省人民代表大会专门委员会工作条例（试行）.lean#L28) · [30](江苏省人民代表大会专门委员会工作条例（试行）.lean#L44) · [31](江苏省人民代表大会专门委员会工作条例（试行）.lean#L58) · [第 35 条 · 条件许可行为](条文补录901.lean#L116) |
| [江苏省人民代表大会代表建议、批评和意见处理办法](原文/江苏省人民代表大会代表建议、批评和意见处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad) | 27 | [第 5 条 · 义务](行为规范003.lean#L443) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L157) · [8](江苏省人民代表大会代表建议、批评和意见处理办法.lean#L11) · [第 10 条 · 主体许可行为](条文补录901.lean#L129) · [第 12 条 · 任一情形](条文补录001.lean#L415) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 义务](行为规范003.lean#L447) · [第 16 条 · 义务](行为规范003.lean#L451) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [18](江苏省人民代表大会代表建议、批评和意见处理办法.lean#L26) · [第 20 条 · 数量上限](条文补录101.lean#L97) · [第 21 条 · 并列两项任务](条文补录1101.lean#L221) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 23 条 · 主体许可行为](条文补录901.lean#L142) · [第 24 条 · 分句条件义务](条文补录601.lean#L170) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L143) |
| [江苏省人民代表大会代表议案处理办法](原文/江苏省人民代表大会代表议案处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821) | 22 | [2](江苏省人民代表大会代表议案处理办法.lean#L11) · [第 5 条 · 分句条件义务](条文补录601.lean#L183) · [第 6 条 · 义务](行为规范001.lean#L336) · [第 9 条 · 条件许可行为](条文补录901.lean#L155) · [第 10 条 · 条件许可行为](条文补录901.lean#L168) · [第 11 条 · 阶段义务](条文补录501.lean#L67) · [第 18 条 · 阶段义务](条文补录501.lean#L80) · [第 19 条 · 并列义务](条文补录401.lean#L119) · [21](江苏省人民代表大会代表议案处理办法.lean#L31) |
| [江苏省人民代表大会常务委员会联系省人民代表大会代表办法](原文/江苏省人民代表大会常务委员会联系省人民代表大会代表办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7) | 20 | [第 3 条 · 直接负责事项](条文补录801.lean#L131) · [5](江苏省人民代表大会常务委员会联系省人民代表大会代表办法.lean#L11) · [第 7 条 · 条件许可行为](条文补录901.lean#L181) · [第 12 条 · 组织活动](条文补录1701.lean#L38) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 14 条 · 义务](行为规范001.lean#L343) · [第 15 条 · 直接负责事项](条文补录801.lean#L146) · [第 18 条 · 条件许可行为](条文补录901.lean#L194) · [19](江苏省人民代表大会常务委员会联系省人民代表大会代表办法.lean#L26) |
| [江苏省人民代表大会常务委员会议事规则](原文/江苏省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e) | 68 | [第 6 条 · 条件许可行为](条文补录901.lean#L207) · [第 10 条 · 过半数](条文补录101.lean#L108) · [第 16 条 · 条件义务](条文补录401.lean#L132) · [第 17 条 · 义务](行为规范003.lean#L458) · [第 20 条 · 分句条件义务](条文补录601.lean#L209) · [21](江苏省人民代表大会常务委员会议事规则.lean#L11) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 29 条 · 条件许可行为](条文补录901.lean#L220) · [第 38 条 · 条件许可行为](条文补录901.lean#L233) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [44](江苏省人民代表大会常务委员会议事规则.lean#L31) · [第 46 条 · 条件义务](条文补录401.lean#L145) · [第 51 条 · 义务](行为规范003.lean#L462) · [第 52 条 · 过半数](条文补录101.lean#L122) · [第 55 条 · 过半数](条文补录101.lean#L136) · [第 56 条 · 过半数](条文补录101.lean#L149) · [第 58 条 · 日数余量](条文补录001.lean#L432) · [第 62 条 · 期限余量](数值规则.lean#L137) · [第 63 条 · 义务](行为规范003.lean#L466) · [第 64 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 67 条 · 义务](行为规范003.lean#L470) |
| [江苏省人民代表大会议事规则](原文/江苏省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92) | 68 | [5](江苏省人民代表大会议事规则.lean#L11) · [第 7 条 · 比例下限](条文补录101.lean#L163) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 13 条 · 过半数](条文补录101.lean#L176) · [第 15 条 · 过半数](条文补录101.lean#L190) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 22 条 · 义务](行为规范001.lean#L350) · [第 23 条 · 条件义务](条文补录401.lean#L158) · [第 31 条 · 及时办理](条文补录1201.lean#L195) · [第 32 条 · 数量下限](条文补录101.lean#L205) · [第 40 条 · 及时办理](条文补录1201.lean#L208) · [第 44 条 · 如实提供](条文补录1201.lean#L221) · [第 45 条 · 数量下限](条文补录101.lean#L217) · [第 49 条 · 阶段义务](条文补录501.lean#L93) · [第 53 条 · 条件许可行为](条文补录901.lean#L246) · [第 54 条 · 分句条件义务](条文补录601.lean#L222) · [55](江苏省人民代表大会议事规则.lean#L33) · [第 56 条 · 条件义务](条文补录401.lean#L171) · [第 58 条 · 主体许可行为](条文补录901.lean#L259) · [第 59 条 · 条件义务](条文补录401.lean#L184) · [第 60 条 · 义务](行为规范001.lean#L354) · [第 65 条 · 过半数](条文补录101.lean#L229) |
| [江苏省人民调解条例](原文/江苏省人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6) | 44 | [第 4 条 · 分项义务](条文补录301.lean#L348) · [第 5 条 · 义务](行为规范003.lean#L477) · [第 6 条 · 义务](行为规范003.lean#L481) · [第 11 条 · 村居委员会职责](条文补录701.lean#L196) · [第 15 条 · 日数余量](条文补录001.lean#L445) · [第 16 条 · 义务](行为规范003.lean#L485) · [18](江苏省人民调解条例.lean#L11) · [第 19 条 · 任一情形](条文补录001.lean#L460) · [第 27 条 · 清单义务适用](条文补录2001.lean#L69) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L129) · [31](江苏省人民调解条例.lean#L40) · [第 32 条 · 工作日数余量](条文补录001.lean#L480) · [第 34 条 · 阶段义务](条文补录501.lean#L106) · [第 36 条 · 期限余量](数值规则.lean#L150) · [第 37 条 · 阶段义务](条文补录501.lean#L119) · [第 38 条 · 义务](行为规范003.lean#L489) · [第 39 条 · 义务](行为规范003.lean#L493) · [第 40 条 · 义务](行为规范003.lean#L497) |
| [江苏省企业事业单位内部治安保卫条例](原文/江苏省企业事业单位内部治安保卫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L366) · [第 4 条 · 义务](行为规范003.lean#L504) · [6](江苏省企业事业单位内部治安保卫条例.lean#L11) · [第 7 条 · 工作日数余量](条文补录001.lean#L494) · [第 9 条 · 义务](行为规范003.lean#L508) · [第 10 条 · 义务](行为规范003.lean#L512) · [第 12 条 · 数量下限](条文补录101.lean#L243) · [第 13 条 · 义务](行为规范003.lean#L516) · [第 14 条 · 义务](行为规范003.lean#L520) · [第 16 条 · 义务](行为规范003.lean#L524) · [第 17 条 · 期限余量](数值规则.lean#L164) · [第 18 条 · 年满周岁](条文补录101.lean#L256) · [19](江苏省企业事业单位内部治安保卫条例.lean#L26) · [第 20 条 · 分项义务](条文补录301.lean#L382) · [第 21 条 · 禁止行为](条文补录001.lean#L521) · [第 22 条 · 义务](行为规范003.lean#L528) · [第 23 条 · 标准规范核对](条文补录1401.lean#L104) · [第 24 条 · 分项义务](条文补录301.lean#L404) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 27 条 · 数量上限](条文补录101.lean#L267) · [第 28 条 · 数量上限](条文补录101.lean#L278) · [第 29 条 · 条件义务](条文补录401.lean#L197) · [第 30 条 · 条件义务](条文补录401.lean#L210) · [第 31 条 · 任一情形](条文补录001.lean#L542) · [第 32 条 · 任一情形](条文补录001.lean#L563) · [第 33 条 · 罚款区间](条文补录001.lean#L580) · [第 34 条 · 罚款区间](条文补录001.lean#L593) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 39 条 · 义务](行为规范003.lean#L532) |
| [江苏省企业技术进步条例](原文/江苏省企业技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931) | 35 | [第 4 条 · 义务](行为规范001.lean#L361) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 义务](行为规范001.lean#L365) · [第 8 条 · 义务](行为规范001.lean#L369) · [第 10 条 · 县级以上职责](条文补录701.lean#L209) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 13 条 · 义务](行为规范001.lean#L373) · [19](江苏省企业技术进步条例.lean#L11) · [21](江苏省企业技术进步条例.lean#L37) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 26 条 · 义务](行为规范001.lean#L377) · [第 29 条 · 主体许可行为](条文补录901.lean#L272) · [第 30 条 · 义务](行为规范001.lean#L381) · [第 31 条 · 义务](行为规范001.lean#L385) · [第 32 条 · 义务](行为规范001.lean#L389) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L182) |
| [江苏省企业民主管理条例](原文/江苏省企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141) | 33 | [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 义务](行为规范003.lean#L539) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 9 条 · 数量下限](条文补录101.lean#L289) · [第 10 条 · 义务](行为规范003.lean#L543) · [11](江苏省企业民主管理条例.lean#L11) · [12](江苏省企业民主管理条例.lean#L34) · [第 13 条 · 过半数](条文补录101.lean#L306) · [第 23 条 · 义务](行为规范003.lean#L547) · [第 24 条 · 分项义务](条文补录301.lean#L422) · [第 25 条 · 阶段义务](条文补录501.lean#L132) · [第 26 条 · 义务](行为规范003.lean#L551) · [第 28 条 · 罚款区间](数值规则.lean#L179) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L195) |
| [江苏省优化营商环境条例](原文/江苏省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d) | 82 | [第 2 条 · 地域和事项](条文补录301.lean#L445) · [第 4 条 · 义务](行为规范003.lean#L558) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 各级职责](条文补录701.lean#L222) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 13 条 · 工作日数余量](条文补录001.lean#L606) · [第 14 条 · 各级职责](条文补录701.lean#L235) · [第 15 条 · 县级以上职责](条文补录701.lean#L248) · [第 16 条 · 鼓励事项](条文补录1501.lean#L432) · [第 17 条 · 期限余量](数值规则.lean#L195) · [第 18 条 · 义务](行为规范003.lean#L562) · [第 19 条 · 并列义务](条文补录401.lean#L223) · [第 20 条 · 义务](行为规范003.lean#L566) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 23 条 · 加强工作](条文补录1701.lean#L51) · [第 24 条 · 义务](行为规范003.lean#L570) · [第 26 条 · 县级以上职责](条文补录701.lean#L261) · [第 27 条 · 义务](行为规范003.lean#L574) · [第 28 条 · 及时办理](条文补录1201.lean#L234) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 30 条 · 县级以上职责](条文补录701.lean#L274) · [第 31 条 · 县级以上职责](条文补录701.lean#L287) · [第 32 条 · 义务](行为规范003.lean#L578) · [第 33 条 · 条件义务](条文补录401.lean#L236) · [第 34 条 · 各级职责](条文补录701.lean#L300) · [第 35 条 · 义务](行为规范003.lean#L582) · [第 36 条 · 义务](行为规范003.lean#L586) · [第 37 条 · 义务](行为规范003.lean#L590) · [第 38 条 · 义务](行为规范003.lean#L594) · [第 44 条 · 义务](行为规范003.lean#L598) · [第 45 条 · 数量上限](条文补录101.lean#L320) · [第 46 条 · 条件许可行为](条文补录901.lean#L285) · [第 49 条 · 并列三项任务](条文补录1101.lean#L234) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 51 条 · 义务与禁止](条文补录601.lean#L261) · [第 53 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 54 条 · 义务](行为规范003.lean#L602) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 56 条 · 县级以上职责](条文补录701.lean#L313) · [第 57 条 · 县级以上职责](条文补录701.lean#L326) · [第 60 条 · 鼓励事项](条文补录1501.lean#L446) · [第 61 条 · 义务](行为规范003.lean#L606) · [第 62 条 · 条件许可行为](条文补录901.lean#L298) · [64](江苏省优化营商环境条例.lean#L11) · [65](江苏省优化营商环境条例.lean#L30) · [第 67 条 · 数量下限](条文补录101.lean#L332) · [第 68 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 69 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 71 条 · 数量下限](条文补录101.lean#L344) · [第 73 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 75 条 · 并列两项任务](条文补录1101.lean#L247) · [第 78 条 · 义务](行为规范003.lean#L610) · [第 79 条 · 义务](行为规范003.lean#L614) |
| [江苏省传统工艺美术保护和发展条例](原文/江苏省传统工艺美术保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd) | 27 | [2](江苏省传统工艺美术保护和发展条例.lean#L11) · [第 4 条 · 义务](行为规范003.lean#L621) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L460) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 8 条 · 加强工作](条文补录1701.lean#L64) · [第 9 条 · 义务](行为规范003.lean#L625) · [第 10 条 · 义务](行为规范003.lean#L629) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 12 条 · 鼓励事项](条文补录1501.lean#L474) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 15 条 · 义务](行为规范003.lean#L633) · [第 16 条 · 并列两项任务](条文补录1101.lean#L260) · [第 18 条 · 鼓励事项](条文补录1501.lean#L488) · [第 19 条 · 义务](行为规范003.lean#L637) · [第 20 条 · 支持事项](条文补录1501.lean#L502) · [第 21 条 · 并列原则核对](条文补录1401.lean#L130) · [第 22 条 · 义务](行为规范003.lean#L641) · [23](江苏省传统工艺美术保护和发展条例.lean#L38) · [第 24 条 · 普遍禁止](条文补录701.lean#L339) · [第 26 条 · 任一情形](条文补录001.lean#L622) |
| [江苏省促进和保护外商投资条例](原文/江苏省促进和保护外商投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L461) · [第 6 条 · 职责分工事项](条文补录801.lean#L191) · [8](江苏省促进和保护外商投资条例.lean#L11) · [第 9 条 · 义务](行为规范003.lean#L648) · [第 11 条 · 主体许可行为](条文补录901.lean#L311) · [第 13 条 · 义务](行为规范003.lean#L652) · [第 14 条 · 义务](行为规范003.lean#L656) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 16 条 · 义务](行为规范003.lean#L660) · [第 17 条 · 义务](行为规范003.lean#L664) · [第 19 条 · 会同办理](条文补录1201.lean#L260) · [第 22 条 · 义务与禁止](条文补录601.lean#L274) · [第 23 条 · 鼓励事项](条文补录1501.lean#L516) · [第 25 条 · 县级以上职责](条文补录701.lean#L352) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 27 条 · 义务](行为规范003.lean#L668) · [28](江苏省促进和保护外商投资条例.lean#L35) · [第 29 条 · 义务](行为规范003.lean#L672) · [第 30 条 · 义务](行为规范003.lean#L676) · [第 31 条 · 义务](行为规范003.lean#L680) · [第 32 条 · 会同办理](条文补录1201.lean#L273) · [第 33 条 · 条件许可行为](条文补录901.lean#L324) · [第 34 条 · 鼓励事项](条文补录1501.lean#L530) · [第 35 条 · 义务](行为规范003.lean#L684) · [第 36 条 · 义务](行为规范003.lean#L688) · [第 39 条 · 施行日](条文补录001.lean#L638) |
| [江苏省促进政务服务便利化条例](原文/江苏省促进政务服务便利化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28) | 58 | [第 5 条 · 义务](行为规范003.lean#L695) · [第 7 条 · 义务](行为规范003.lean#L699) · [第 9 条 · 义务](行为规范003.lean#L703) · [第 10 条 · 会同办理](条文补录1201.lean#L286) · [第 15 条 · 条件义务](条文补录401.lean#L249) · [16](江苏省促进政务服务便利化条例.lean#L11) · [19](江苏省促进政务服务便利化条例.lean#L30) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 21 条 · 工作日数余量](条文补录001.lean#L651) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 24 条 · 条件义务](条文补录401.lean#L262) · [第 27 条 · 义务](行为规范003.lean#L707) · [第 30 条 · 义务](行为规范003.lean#L711) · [第 31 条 · 分句条件义务](条文补录601.lean#L300) · [第 32 条 · 期限余量](数值规则.lean#L210) · [第 33 条 · 义务](行为规范003.lean#L715) · [第 34 条 · 鼓励事项](条文补录1501.lean#L544) · [第 35 条 · 义务](行为规范003.lean#L719) · [第 39 条 · 并列义务](条文补录401.lean#L275) · [第 45 条 · 义务](行为规范003.lean#L723) · [第 46 条 · 义务](行为规范003.lean#L727) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 48 条 · 义务](行为规范003.lean#L731) · [第 49 条 · 义务](行为规范003.lean#L735) · [第 50 条 · 义务](行为规范003.lean#L739) · [第 51 条 · 制定文件](条文补录1601.lean#L155) · [第 52 条 · 义务](行为规范003.lean#L743) · [第 55 条 · 义务](行为规范003.lean#L747) · [第 56 条 · 义务](行为规范003.lean#L751) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L208) |
| [江苏省促进科技成果转化条例](原文/江苏省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533) | 62 | [第 2 条 · 地域和事项](条文补录301.lean#L477) · [第 4 条 · 义务](行为规范003.lean#L758) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 14 条 · 条件许可行为](条文补录901.lean#L337) · [第 17 条 · 支持事项](条文补录1501.lean#L558) · [第 19 条 · 数量下限](条文补录101.lean#L355) · [第 23 条 · 并列两项任务](条文补录1101.lean#L273) · [第 25 条 · 任一情形](条文补录001.lean#L665) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 28 条 · 比例下限](条文补录101.lean#L372) · [31](江苏省促进科技成果转化条例.lean#L11) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 34 条 · 并列原则核对](条文补录1401.lean#L143) · [第 38 条 · 义务](行为规范003.lean#L762) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 43 条 · 义务](行为规范003.lean#L766) · [第 44 条 · 义务](行为规范003.lean#L770) · [第 45 条 · 并列两项任务](条文补录1101.lean#L286) · [第 46 条 · 义务](行为规范003.lean#L774) · [第 47 条 · 义务](行为规范003.lean#L778) · [第 48 条 · 分句条件义务](条文补录601.lean#L313) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 50 条 · 鼓励事项](条文补录1501.lean#L572) · [51](江苏省促进科技成果转化条例.lean#L30) · [第 52 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 54 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 56 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 57 条 · 义务](行为规范003.lean#L782) · [第 62 条 · 施行日](条文补录001.lean#L683) |
| [江苏省促进长三角政务服务“一网通办”规定](原文/江苏省促进长三角政务服务“一网通办”规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b) | 15 | [6](江苏省促进长三角政务服务“一网通办”规定.lean#L11) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L237) · [13](江苏省促进长三角政务服务“一网通办”规定.lean#L30) · [第 15 条 · 施行日](条文补录001.lean#L696) |
| [江苏省促进长三角生态绿色一体化发展示范区高质量发展条例](原文/江苏省促进长三角生态绿色一体化发展示范区高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8) | 66 | [第 4 条 · 义务](行为规范001.lean#L396) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 10 条 · 分项义务](条文补录301.lean#L495) · [14](江苏省促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L11) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L279) · [17](江苏省促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L37) · [第 19 条 · 规划方案核对](条文补录1401.lean#L156) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 27 条 · 义务](行为规范001.lean#L400) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 40 条 · 支持事项](条文补录1501.lean#L586) · [第 41 条 · 支持事项](条文补录1501.lean#L600) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 57 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 59 条 · 义务](行为规范001.lean#L404) · [第 60 条 · 义务](行为规范001.lean#L408) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 63 条 · 政策表述与事项](条文补录1901.lean#L657) |
| [江苏省保护和促进华侨投资条例](原文/江苏省保护和促进华侨投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094) | 34 | [第 3 条 · 普遍禁止](条文补录701.lean#L365) · [第 4 条 · 义务](行为规范003.lean#L789) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L312) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 15 条 · 义务](行为规范003.lean#L793) · [第 16 条 · 鼓励事项](条文补录1501.lean#L614) · [第 19 条 · 条件许可行为](条文补录901.lean#L350) · [第 22 条 · 条件许可行为](条文补录901.lean#L363) · [23](江苏省保护和促进华侨投资条例.lean#L11) · [26](江苏省保护和促进华侨投资条例.lean#L32) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 28 条 · 期限余量](数值规则.lean#L224) · [第 29 条 · 鼓励事项](条文补录1501.lean#L628) |
| [江苏省保护和促进台湾同胞投资条例](原文/江苏省保护和促进台湾同胞投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856) | 33 | [第 3 条 · 普遍禁止](条文补录701.lean#L378) · [第 4 条 · 义务](行为规范003.lean#L800) · [8](江苏省保护和促进台湾同胞投资条例.lean#L11) · [第 11 条 · 规定要求核对](条文补录1401.lean#L169) · [第 12 条 · 义务](行为规范003.lean#L804) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 16 条 · 主体许可行为](条文补录901.lean#L376) · [23](江苏省保护和促进台湾同胞投资条例.lean#L26) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 25 条 · 义务](行为规范003.lean#L808) · [第 26 条 · 义务](行为规范003.lean#L812) · [第 27 条 · 期限余量](数值规则.lean#L239) · [第 31 条 · 列举情形之一](条文补录301.lean#L516) |
| [江苏省保护和促进香港澳门投资条例](原文/江苏省保护和促进香港澳门投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868) | 53 | [第 5 条 · 义务](行为规范001.lean#L415) · [第 10 条 · 鼓励事项](条文补录1501.lean#L642) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 13 条 · 政策表述与资格](条文补录1901.lean#L741) · [第 14 条 · 鼓励事项](条文补录1501.lean#L656) · [第 16 条 · 主体许可行为](条文补录901.lean#L389) · [第 17 条 · 主体许可行为](条文补录901.lean#L402) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 21 条 · 鼓励事项](条文补录1501.lean#L670) · [第 22 条 · 鼓励事项](条文补录1501.lean#L684) · [23](江苏省保护和促进香港澳门投资条例.lean#L11) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 25 条 · 义务](行为规范001.lean#L419) · [第 27 条 · 鼓励事项](条文补录1501.lean#L698) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 34 条 · 义务与禁止](条文补录601.lean#L326) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 38 条 · 主体许可行为](条文补录901.lean#L415) · [第 39 条 · 鼓励事项](条文补录1501.lean#L712) · [第 40 条 · 义务](行为规范001.lean#L423) · [第 43 条 · 条件许可行为](条文补录901.lean#L428) · [45](江苏省保护和促进香港澳门投资条例.lean#L32) · [第 46 条 · 义务](行为规范001.lean#L427) · [第 47 条 · 义务](行为规范001.lean#L431) · [第 48 条 · 主体许可行为](条文补录901.lean#L441) · [第 49 条 · 条件许可行为](条文补录901.lean#L454) |
| [江苏省各级人民代表大会常务委员会人事任免工作条例](原文/江苏省各级人民代表大会常务委员会人事任免工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40) | 42 | [第 14 条 · 条件禁止](条文补录401.lean#L847) · [15](江苏省各级人民代表大会常务委员会人事任免工作条例.lean#L11) · [17](江苏省各级人民代表大会常务委员会人事任免工作条例.lean#L25) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1119) · [第 20 条 · 条件许可行为](条文补录901.lean#L857) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L598) · [35](江苏省各级人民代表大会常务委员会人事任免工作条例.lean#L42) · [第 36 条 · 书面方式](条文补录1201.lean#L871) · [第 37 条 · 加强工作](条文补录1701.lean#L311) |
| [江苏省哲学社会科学促进条例](原文/江苏省哲学社会科学促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf) | 46 | [第 2 条 · 地域和事项](条文补录301.lean#L1316) · [第 4 条 · 义务](行为规范001.lean#L783) · [第 8 条 · 加强工作](条文补录1701.lean#L324) · [第 11 条 · 县级以上职责](条文补录701.lean#L872) · [第 12 条 · 并列四项任务](条文补录1101.lean#L741) · [第 13 条 · 义务](行为规范001.lean#L787) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1217) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1231) · [第 19 条 · 支持事项](条文补录1501.lean#L1104) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1118) · [第 21 条 · 义务](行为规范001.lean#L791) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L1245) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1259) · [第 24 条 · 义务](行为规范001.lean#L795) · [第 25 条 · 义务](行为规范001.lean#L799) · [第 26 条 · 义务](行为规范001.lean#L803) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L1132) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1146) · [第 29 条 · 义务](行为规范001.lean#L807) · [第 30 条 · 义务](行为规范001.lean#L811) · [第 31 条 · 免费办理](条文补录1201.lean#L910) · [第 32 条 · 义务](行为规范001.lean#L815) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 34 条 · 义务](行为规范001.lean#L819) · [第 35 条 · 并列原则核对](条文补录1401.lean#L507) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1273) · [第 39 条 · 义务](行为规范001.lean#L823) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L415) · [42](江苏省哲学社会科学促进条例.lean#L11) · [44](江苏省哲学社会科学促进条例.lean#L33) · [第 45 条 · 条件许可行为](条文补录901.lean#L948) |
| [江苏省固体废物污染环境防治条例](原文/江苏省固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7) | 84 | [第 3 条 · 并列原则核对](条文补录1401.lean#L520) · [第 4 条 · 县级以上职责](条文补录701.lean#L885) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L1160) · [7](江苏省固体废物污染环境防治条例.lean#L11) · [第 8 条 · 义务](行为规范004.lean#L949) · [第 9 条 · 义务](行为规范004.lean#L953) · [第 11 条 · 县级以上职责](条文补录701.lean#L898) · [12](江苏省固体废物污染环境防治条例.lean#L28) · [第 13 条 · 条件义务](条文补录401.lean#L925) · [第 14 条 · 两项禁止](条文补录601.lean#L1171) · [第 15 条 · 如实提供](条文补录1201.lean#L923) · [第 16 条 · 义务](行为规范004.lean#L957) · [第 18 条 · 义务](行为规范004.lean#L961) · [第 19 条 · 阶段义务](条文补录501.lean#L366) · [第 20 条 · 义务](行为规范004.lean#L965) · [第 22 条 · 条件许可行为](条文补录901.lean#L961) · [第 23 条 · 规定要求核对](条文补录1401.lean#L533) · [第 24 条 · 并列义务](条文补录401.lean#L938) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1174) · [第 26 条 · 县级以上职责](条文补录701.lean#L911) · [第 27 条 · 义务](行为规范004.lean#L969) · [第 28 条 · 义务](行为规范004.lean#L973) · [第 29 条 · 义务](行为规范004.lean#L977) · [第 32 条 · 分句条件义务](条文补录601.lean#L1184) · [第 33 条 · 义务](行为规范004.lean#L981) · [第 34 条 · 义务](行为规范004.lean#L985) · [第 35 条 · 义务](行为规范004.lean#L989) · [第 37 条 · 义务](行为规范004.lean#L993) · [第 38 条 · 义务](行为规范004.lean#L997) · [第 39 条 · 职责分工事项](条文补录801.lean#L521) · [第 40 条 · 义务](行为规范004.lean#L1001) · [第 41 条 · 义务](行为规范004.lean#L1005) · [第 42 条 · 及时办理](条文补录1201.lean#L936) · [第 43 条 · 禁止](行为规范004.lean#L1009) · [第 44 条 · 县级以上职责](条文补录701.lean#L924) · [第 45 条 · 并列义务](条文补录401.lean#L951) · [第 46 条 · 义务](行为规范004.lean#L1013) · [第 47 条 · 条件义务](条文补录401.lean#L964) · [第 48 条 · 义务](行为规范004.lean#L1017) · [第 49 条 · 义务](行为规范004.lean#L1021) · [第 50 条 · 鼓励事项](条文补录1501.lean#L1188) · [第 52 条 · 义务](行为规范004.lean#L1025) · [第 53 条 · 县级以上职责](条文补录701.lean#L937) · [第 54 条 · 并列三项任务](条文补录1101.lean#L754) · [第 55 条 · 并列两项任务](条文补录1101.lean#L767) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 59 条 · 义务](行为规范004.lean#L1029) · [第 60 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 61 条 · 条件义务](条文补录401.lean#L977) · [第 62 条 · 组织活动](条文补录1701.lean#L337) · [第 64 条 · 条件禁止](条文补录401.lean#L990) · [第 65 条 · 义务](行为规范004.lean#L1033) · [第 66 条 · 义务](行为规范004.lean#L1037) · [第 67 条 · 依指定依据办理](条文补录1201.lean#L949) · [第 68 条 · 依指定依据办理](条文补录1201.lean#L962) · [第 69 条 · 义务](行为规范004.lean#L1041) · [第 71 条 · 条件义务](条文补录401.lean#L1003) · [第 72 条 · 条件下的两项义务](条文补录601.lean#L1197) · [第 73 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 74 条 · 条件义务](条文补录401.lean#L1016) · [第 75 条 · 义务](行为规范004.lean#L1045) · [第 76 条 · 义务](行为规范004.lean#L1049) · [第 77 条 · 义务](行为规范004.lean#L1053) · [第 78 条 · 义务](行为规范004.lean#L1057) · [第 79 条 · 法律法规转致](条文补录1001.lean#L923) · [第 81 条 · 倍数罚款](条文补录101.lean#L1019) · [第 82 条 · 罚款区间](条文补录001.lean#L2071) · [第 83 条 · 罚款区间](数值规则.lean#L629) |
| [江苏省国防教育条例](原文/江苏省国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce) | 37 | [第 6 条 · 分项义务](条文补录301.lean#L1332) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 9 条 · 义务](行为规范004.lean#L1064) · [第 11 条 · 村居委员会职责](条文补录701.lean#L950) · [第 12 条 · 并列两项任务](条文补录1101.lean#L780) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 14 条 · 义务](行为规范004.lean#L1068) · [15](江苏省国防教育条例.lean#L11) · [第 19 条 · 义务](行为规范004.lean#L1072) · [第 24 条 · 义务](行为规范004.lean#L1076) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1202) · [第 26 条 · 义务](行为规范004.lean#L1080) · [第 29 条 · 义务](行为规范004.lean#L1084) · [第 31 条 · 分句条件义务](条文补录601.lean#L1210) · [32](江苏省国防教育条例.lean#L34) · [第 36 条 · 任一情形](条文补录001.lean#L2084) |
| [江苏省土地管理条例](原文/江苏省土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6) | 82 | [第 4 条 · 义务](行为规范004.lean#L1091) · [第 5 条 · 直接负责事项](条文补录801.lean#L536) · [第 6 条 · 义务与禁止](条文补录601.lean#L1223) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1315) · [第 16 条 · 义务](行为规范004.lean#L1095) · [第 17 条 · 义务](行为规范004.lean#L1099) · [第 18 条 · 义务](行为规范004.lean#L1103) · [第 19 条 · 义务](行为规范004.lean#L1107) · [第 20 条 · 县级以上职责](条文补录701.lean#L963) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L1236) · [第 24 条 · 义务](行为规范004.lean#L1111) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 27 条 · 分句条件义务](条文补录601.lean#L1249) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 32 条 · 分句条件义务](条文补录601.lean#L1262) · [第 33 条 · 主体许可行为](条文补录901.lean#L974) · [第 35 条 · 数量下限](条文补录101.lean#L1033) · [第 36 条 · 条件义务](条文补录401.lean#L1029) · [第 37 条 · 数量下限](条文补录101.lean#L1045) · [第 38 条 · 条件义务](条文补录401.lean#L1042) · [第 40 条 · 数量下限](条文补录101.lean#L1060) · [第 41 条 · 县级以上职责](条文补录701.lean#L976) · [42](江苏省土地管理条例.lean#L11) · [第 43 条 · 分句条件义务](条文补录601.lean#L1275) · [第 44 条 · 分句条件义务](条文补录601.lean#L1288) · [第 45 条 · 工作日数余量](条文补录001.lean#L2102) · [第 46 条 · 期限余量](数值规则.lean#L642) · [第 48 条 · 条件义务](条文补录401.lean#L1055) · [第 51 条 · 及时办理](条文补录1201.lean#L975) · [第 52 条 · 主体许可行为](条文补录901.lean#L987) · [第 55 条 · 分句条件义务](条文补录601.lean#L1301) · [58](江苏省土地管理条例.lean#L30) · [第 59 条 · 条件义务](条文补录401.lean#L1068) · [第 60 条 · 规划方案核对](条文补录1401.lean#L546) · [第 61 条 · 并列义务](条文补录401.lean#L1081) · [第 62 条 · 规划方案核对](条文补录1401.lean#L559) · [第 64 条 · 数量上限](条文补录101.lean#L1072) · [第 66 条 · 组织活动](条文补录1701.lean#L350) · [第 67 条 · 组织活动](条文补录1701.lean#L363) · [第 68 条 · 组织活动](条文补录1701.lean#L376) · [第 71 条 · 义务](行为规范004.lean#L1115) · [第 78 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 80 条 · 法律行政法规转致](条文补录1001.lean#L949) |
| [江苏省土壤污染防治条例](原文/江苏省土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3) | 78 | [第 2 条 · 地域和事项](条文补录301.lean#L1353) · [第 5 条 · 并列两项任务](条文补录1101.lean#L793) · [第 6 条 · 职责分工事项](条文补录801.lean#L551) · [第 7 条 · 义务](行为规范005.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1329) · [第 11 条 · 义务](行为规范005.lean#L16) · [第 12 条 · 义务](行为规范005.lean#L20) · [第 13 条 · 加强工作](条文补录1701.lean#L389) · [第 15 条 · 义务](行为规范005.lean#L24) · [第 16 条 · 义务](行为规范005.lean#L28) · [第 17 条 · 阶段义务](条文补录501.lean#L379) · [第 20 条 · 义务](行为规范005.lean#L32) · [第 21 条 · 义务](行为规范005.lean#L36) · [第 22 条 · 义务](行为规范005.lean#L40) · [第 24 条 · 并列两项任务](条文补录1101.lean#L806) · [第 26 条 · 并列义务](条文补录401.lean#L1094) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1216) · [第 29 条 · 义务](行为规范005.lean#L44) · [第 33 条 · 主体许可行为](条文补录901.lean#L1000) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L988) · [第 35 条 · 编制文件](条文补录1601.lean#L467) · [第 38 条 · 义务](行为规范005.lean#L48) · [第 39 条 · 条件禁止](条文补录401.lean#L1107) · [第 40 条 · 义务](行为规范005.lean#L52) · [第 41 条 · 义务与禁止](条文补录601.lean#L1314) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L1230) · [第 43 条 · 标准规范核对](条文补录1401.lean#L572) · [第 46 条 · 义务](行为规范005.lean#L56) · [47](江苏省土壤污染防治条例.lean#L11) · [第 48 条 · 及时办理](条文补录1201.lean#L1001) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 50 条 · 条件义务](条文补录401.lean#L1120) · [第 52 条 · 义务](行为规范005.lean#L60) · [第 54 条 · 条件义务](条文补录401.lean#L1133) · [第 55 条 · 义务](行为规范005.lean#L64) · [56](江苏省土壤污染防治条例.lean#L30) · [第 57 条 · 阶段禁止](条文补录501.lean#L392) · [第 58 条 · 及时办理](条文补录1201.lean#L1014) · [第 59 条 · 义务](行为规范005.lean#L68) · [第 60 条 · 义务](行为规范005.lean#L72) · [第 61 条 · 义务](行为规范005.lean#L76) · [第 62 条 · 列举情形之一](条文补录301.lean#L1369) · [第 63 条 · 义务](行为规范005.lean#L80) · [第 64 条 · 义务](行为规范005.lean#L84) · [第 66 条 · 义务](行为规范005.lean#L88) · [第 67 条 · 义务](行为规范005.lean#L92) · [第 68 条 · 义务](行为规范005.lean#L96) · [第 69 条 · 数量下限](条文补录101.lean#L1085) · [第 70 条 · 条件义务](条文补录401.lean#L1146) · [第 71 条 · 主体权利行使](条文补录901.lean#L1013) · [第 74 条 · 罚款区间](条文补录001.lean#L2117) · [第 75 条 · 罚款区间](数值规则.lean#L655) · [第 77 条 · 刑事责任分支](条文补录1001.lean#L962) |
| [江苏省地下水管理条例](原文/江苏省地下水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2) | 54 | [第 2 条 · 地域和事项](条文补录301.lean#L1390) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L480) · [第 5 条 · 直接负责事项](条文补录801.lean#L566) · [第 6 条 · 义务](行为规范005.lean#L103) · [第 7 条 · 义务](行为规范005.lean#L107) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L1244) · [第 9 条 · 义务](行为规范005.lean#L111) · [第 12 条 · 义务](行为规范005.lean#L115) · [14](江苏省地下水管理条例.lean#L11) · [第 15 条 · 义务](行为规范005.lean#L119) · [第 17 条 · 义务](行为规范005.lean#L123) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1327) · [第 20 条 · 义务与禁止](条文补录601.lean#L1340) · [第 21 条 · 分句条件义务](条文补录601.lean#L1353) · [第 23 条 · 期限余量](数值规则.lean#L668) · [第 24 条 · 义务](行为规范005.lean#L127) · [第 25 条 · 义务](行为规范005.lean#L131) · [第 26 条 · 义务](行为规范005.lean#L135) · [第 28 条 · 日数余量](条文补录001.lean#L2131) · [29](江苏省地下水管理条例.lean#L31) · [第 31 条 · 义务](行为规范005.lean#L139) · [第 32 条 · 义务](行为规范005.lean#L143) · [第 33 条 · 会同办理](条文补录1201.lean#L1027) · [第 34 条 · 义务](行为规范005.lean#L147) · [第 35 条 · 义务](行为规范005.lean#L151) · [第 37 条 · 义务](行为规范005.lean#L155) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L1366) · [第 40 条 · 县级以上职责](条文补录701.lean#L989) · [第 42 条 · 义务](行为规范005.lean#L159) · [第 43 条 · 禁止](行为规范005.lean#L163) · [第 44 条 · 义务](行为规范005.lean#L167) · [第 45 条 · 义务](行为规范005.lean#L171) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L1379) · [第 48 条 · 及时办理](条文补录1201.lean#L1040) · [第 50 条 · 义务](行为规范005.lean#L175) · [第 51 条 · 法律法规转致](条文补录1001.lean#L975) |
| [江苏省地名管理条例](原文/江苏省地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58) | 39 | [第 2 条 · 地域和事项](条文补录301.lean#L1406) · [第 4 条 · 批准或同意等前提](条文补录501.lean#L405) · [第 5 条 · 加强工作](条文补录1701.lean#L402) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L1392) · [第 8 条 · 规定要求核对](条文补录1401.lean#L585) · [第 9 条 · 条件义务](条文补录401.lean#L1159) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 11 条 · 分项义务](条文补录301.lean#L1422) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L1405) · [第 13 条 · 日数余量](条文补录001.lean#L2146) · [第 14 条 · 条件义务](条文补录401.lean#L1172) · [16](江苏省地名管理条例.lean#L11) · [第 17 条 · 义务](行为规范005.lean#L182) · [19](江苏省地名管理条例.lean#L34) · [第 20 条 · 规定要求核对](条文补录1401.lean#L598) · [第 22 条 · 及时办理](条文补录1201.lean#L1053) · [第 23 条 · 期限余量](数值规则.lean#L682) · [第 24 条 · 禁止行为](条文补录001.lean#L2160) · [第 25 条 · 日数余量](条文补录001.lean#L2177) · [第 26 条 · 义务](行为规范005.lean#L186) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L1258) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1343) · [第 29 条 · 义务](行为规范005.lean#L190) · [第 30 条 · 义务](行为规范005.lean#L194) · [第 31 条 · 条件义务](条文补录401.lean#L1185) · [第 32 条 · 义务](行为规范005.lean#L198) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1357) · [第 34 条 · 义务](行为规范005.lean#L202) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L493) · [第 36 条 · 法律法规转致](条文补录1001.lean#L988) · [第 37 条 · 罚款区间](条文补录001.lean#L2191) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1001) · [第 39 条 · 施行日](条文补录001.lean#L2205) |
| [江苏省地方志工作条例](原文/江苏省地方志工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e) | 32 | [第 2 条 · 地域和事项](条文补录301.lean#L1442) · [第 4 条 · 并列两项任务](条文补录1101.lean#L819) · [第 7 条 · 及时办理](条文补录1201.lean#L1066) · [第 8 条 · 义务](行为规范005.lean#L209) · [第 9 条 · 普遍禁止](条文补录701.lean#L1002) · [第 11 条 · 义务](行为规范005.lean#L213) · [第 12 条 · 义务](行为规范005.lean#L217) · [第 14 条 · 义务与禁止](条文补录601.lean#L1418) · [17](江苏省地方志工作条例.lean#L11) · [第 18 条 · 义务](行为规范005.lean#L221) · [第 19 条 · 鼓励事项](条文补录1501.lean#L1272) · [第 20 条 · 义务](行为规范005.lean#L225) · [第 22 条 · 义务](行为规范005.lean#L229) · [第 23 条 · 义务](行为规范005.lean#L233) · [第 26 条 · 任一情形](条文补录001.lean#L2218) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L1014) · [31](江苏省地方志工作条例.lean#L28) |
| [江苏省地方金融条例](原文/江苏省地方金融条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd) | 65 | [第 3 条 · 并列原则核对](条文补录1401.lean#L611) · [第 4 条 · 义务](行为规范005.lean#L240) · [第 5 条 · 职责分工事项](条文补录801.lean#L581) · [第 6 条 · 义务](行为规范005.lean#L244) · [第 7 条 · 义务](行为规范005.lean#L248) · [第 9 条 · 义务](行为规范005.lean#L252) · [第 11 条 · 批准或同意等前提](条文补录501.lean#L418) · [12](江苏省地方金融条例.lean#L11) · [13](江苏省地方金融条例.lean#L41) · [第 14 条 · 义务](行为规范005.lean#L256) · [第 15 条 · 义务](行为规范005.lean#L260) · [第 16 条 · 阶段禁止](条文补录501.lean#L431) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L1431) · [第 22 条 · 义务](行为规范005.lean#L264) · [第 23 条 · 义务](行为规范005.lean#L268) · [第 24 条 · 义务](行为规范005.lean#L272) · [第 25 条 · 义务](行为规范005.lean#L276) · [第 26 条 · 数量下限](条文补录101.lean#L1096) · [第 28 条 · 义务](行为规范005.lean#L280) · [第 30 条 · 条件许可行为](条文补录901.lean#L1026) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L1444) · [第 32 条 · 条件义务](条文补录401.lean#L1198) · [第 33 条 · 义务](行为规范005.lean#L284) · [第 34 条 · 义务](行为规范005.lean#L288) · [第 38 条 · 普遍禁止](条文补录701.lean#L1015) · [第 39 条 · 县级以上职责](条文补录701.lean#L1028) · [第 40 条 · 分句条件义务](条文补录601.lean#L1457) · [第 42 条 · 立即办理](条文补录1201.lean#L1079) · [第 43 条 · 禁止](行为规范005.lean#L292) · [第 44 条 · 禁止](行为规范005.lean#L296) · [第 46 条 · 分句条件义务](条文补录601.lean#L1470) · [第 47 条 · 阶段义务](条文补录501.lean#L444) · [第 48 条 · 义务](行为规范005.lean#L300) · [第 49 条 · 义务](行为规范005.lean#L304) · [第 51 条 · 义务](行为规范005.lean#L308) · [第 53 条 · 义务](行为规范005.lean#L312) · [第 54 条 · 鼓励事项](条文补录1501.lean#L1286) · [第 55 条 · 义务](行为规范005.lean#L316) · [第 56 条 · 支持事项](条文补录1501.lean#L1300) · [第 58 条 · 罚款区间](条文补录001.lean#L2234) · [第 59 条 · 罚款区间](条文补录001.lean#L2253) · [第 60 条 · 罚款区间](条文补录001.lean#L2266) · [第 61 条 · 罚款区间](数值规则.lean#L695) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L1027) |
| [江苏省地质环境保护条例](原文/江苏省地质环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e) | 46 | [第 2 条 · 地域和事项](条文补录301.lean#L1458) · [第 5 条 · 义务](行为规范005.lean#L323) · [第 6 条 · 直接负责事项](条文补录801.lean#L596) · [第 7 条 · 义务](行为规范005.lean#L327) · [第 8 条 · 义务](行为规范005.lean#L331) · [9](江苏省地质环境保护条例.lean#L11) · [第 11 条 · 普遍禁止](条文补录701.lean#L1041) · [第 12 条 · 义务](行为规范005.lean#L335) · [第 13 条 · 直接负责事项](条文补录801.lean#L611) · [第 14 条 · 阶段义务](条文补录501.lean#L457) · [第 15 条 · 义务](行为规范005.lean#L339) · [第 16 条 · 义务](行为规范005.lean#L343) · [第 17 条 · 县级以上职责](条文补录701.lean#L1054) · [第 18 条 · 立即办理](条文补录1201.lean#L1092) · [第 19 条 · 县级以上职责](条文补录701.lean#L1067) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 22 条 · 条件义务](条文补录401.lean#L1211) · [26](江苏省地质环境保护条例.lean#L36) · [第 27 条 · 立即办理](条文补录1201.lean#L1105) · [第 28 条 · 规定要求核对](条文补录1401.lean#L624) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 34 条 · 阶段义务](条文补录501.lean#L470) · [第 36 条 · 普遍禁止](条文补录701.lean#L1080) · [第 40 条 · 罚款区间](条文补录001.lean#L2279) · [第 41 条 · 罚款区间](数值规则.lean#L708) · [第 42 条 · 罚款区间](条文补录001.lean#L2292) · [第 43 条 · 任一情形](条文补录001.lean#L2305) · [第 44 条 · 罚款区间](条文补录001.lean#L2321) |
| [江苏省城乡供水管理条例](原文/江苏省城乡供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907) | 54 | [第 2 条 · 地域和事项](条文补录301.lean#L1474) · [第 4 条 · 义务](行为规范005.lean#L350) · [第 5 条 · 职责分工事项](条文补录801.lean#L626) · [第 6 条 · 义务](行为规范005.lean#L354) · [第 8 条 · 义务](行为规范005.lean#L358) · [10](江苏省城乡供水管理条例.lean#L11) · [第 16 条 · 条件义务](条文补录401.lean#L1224) · [第 17 条 · 标准规范核对](条文补录1401.lean#L637) · [第 18 条 · 条件义务](条文补录401.lean#L1237) · [第 19 条 · 县级以上职责](条文补录701.lean#L1093) · [第 20 条 · 义务](行为规范005.lean#L362) · [第 21 条 · 并列两项任务](条文补录1101.lean#L832) · [第 22 条 · 义务](行为规范005.lean#L366) · [第 24 条 · 义务](行为规范005.lean#L370) · [第 25 条 · 义务](行为规范005.lean#L374) · [第 26 条 · 义务](行为规范005.lean#L378) · [第 27 条 · 义务](行为规范005.lean#L382) · [第 31 条 · 义务](行为规范005.lean#L386) · [第 32 条 · 义务](行为规范005.lean#L390) · [第 33 条 · 义务](行为规范005.lean#L394) · [第 34 条 · 义务](行为规范005.lean#L398) · [第 35 条 · 义务](行为规范005.lean#L402) · [第 36 条 · 义务](行为规范005.lean#L406) · [第 37 条 · 义务](行为规范005.lean#L410) · [第 38 条 · 并列原则核对](条文补录1401.lean#L650) · [第 39 条 · 义务](行为规范005.lean#L414) · [第 40 条 · 义务](行为规范005.lean#L418) · [第 41 条 · 日数余量](条文补录001.lean#L2334) · [第 42 条 · 擅自行为限制](条文补录1301.lean#L676) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L689) · [46](江苏省城乡供水管理条例.lean#L27) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 49 条 · 法律行政法规转致](条文补录1001.lean#L1040) · [第 50 条 · 罚款区间](数值规则.lean#L721) · [第 51 条 · 罚款区间](条文补录001.lean#L2347) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L1053) |
| [江苏省城乡规划条例](原文/江苏省城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d) | 65 | [第 2 条 · 地域和事项](条文补录301.lean#L1490) · [第 3 条 · 义务](行为规范005.lean#L425) · [第 4 条 · 职责分工事项](条文补录801.lean#L641) · [第 9 条 · 分项义务](条文补录301.lean#L1508) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 11 条 · 阶段义务](条文补录501.lean#L483) · [第 12 条 · 阶段义务](条文补录501.lean#L496) · [第 13 条 · 分句条件义务](条文补录601.lean#L1483) · [第 14 条 · 主体许可行为](条文补录901.lean#L1039) · [第 15 条 · 阶段义务](条文补录501.lean#L509) · [第 16 条 · 编制文件](条文补录1601.lean#L506) · [第 18 条 · 分句条件义务](条文补录601.lean#L1496) · [第 19 条 · 阶段义务](条文补录501.lean#L522) · [第 20 条 · 数量下限](条文补录101.lean#L1115) · [第 21 条 · 并列义务](条文补录401.lean#L1250) · [第 22 条 · 列举情形之一](条文补录301.lean#L1531) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1314) · [第 25 条 · 普遍禁止](条文补录701.lean#L1106) · [第 30 条 · 两项禁止](条文补录601.lean#L1509) · [第 31 条 · 分项义务](条文补录301.lean#L1553) · [32](江苏省城乡规划条例.lean#L11) · [第 33 条 · 数量下限](条文补录101.lean#L1128) · [第 34 条 · 条件义务](条文补录401.lean#L1263) · [第 35 条 · 分句条件禁止](条文补录601.lean#L1522) · [第 36 条 · 条件禁止](条文补录401.lean#L1276) · [第 37 条 · 数量上限](条文补录101.lean#L1144) · [第 38 条 · 分句条件义务](条文补录601.lean#L1535) · [第 39 条 · 分项义务](条文补录301.lean#L1574) · [第 40 条 · 数量下限](条文补录101.lean#L1157) · [第 41 条 · 条件义务](条文补录401.lean#L1289) · [第 43 条 · 期限余量](数值规则.lean#L736) · [第 44 条 · 工作日数余量](条文补录001.lean#L2366) · [第 47 条 · 数量上限](条文补录101.lean#L1173) · [第 48 条 · 条件禁止](条文补录401.lean#L1302) · [第 50 条 · 条件义务](条文补录401.lean#L1315) · [第 51 条 · 加强工作](条文补录1701.lean#L415) · [第 52 条 · 义务](行为规范005.lean#L429) · [54](江苏省城乡规划条例.lean#L37) · [第 55 条 · 及时办理](条文补录1201.lean#L1118) · [第 56 条 · 条件义务](条文补录401.lean#L1328) · [第 61 条 · 倍数罚款](条文补录101.lean#L1185) · [第 64 条 · 罚款区间](条文补录001.lean#L2379) |
| [江苏省实施宪法宣誓制度办法](原文/江苏省实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd3d0573a96) | 10 | [2](江苏省实施宪法宣誓制度办法.lean#L11) · [6](江苏省实施宪法宣誓制度办法.lean#L42) |
| [江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例](原文/江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4) | 19 | [第 3 条 · 分项义务](条文补录302.lean#L239) · [第 4 条 · 清单职责适用](条文补录2001.lean#L83) · [6](江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例.lean#L11) · [9](江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例.lean#L27) · [第 11 条 · 分句条件义务](条文补录602.lean#L300) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L779) · [第 13 条 · 主体许可行为](条文补录901.lean#L1520) · [16](江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例.lean#L41) |
| [江苏省水利工程管理条例](原文/江苏省水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621) | 35 | [第 2 条 · 地域和事项](条文补录302.lean#L1006) · [7](江苏省水利工程管理条例.lean#L11) · [15](江苏省水利工程管理条例.lean#L24) · [第 16 条 · 条件义务](条文补录402.lean#L938) · [第 21 条 · 擅自行为限制](条文补录1301.lean#L1235) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1248) · [第 24 条 · 条件义务](条文补录402.lean#L951) · [第 29 条 · 法律法规转致](条文补录1002.lean#L130) · [第 30 条 · 刑事责任分支](条文补录1002.lean#L143) · [第 31 条 · 条件许可行为](条文补录901.lean#L1780) · [32](江苏省水利工程管理条例.lean#L41) · [第 33 条 · 刑事责任分支](条文补录1002.lean#L156) |
| [江苏省电动自行车管理条例](原文/江苏省电动自行车管理条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/sjfg/202005/t20200515_1221158.shtml) | 46 | [20](江苏省电动自行车管理条例.lean#L11) · [21](江苏省电动自行车管理条例.lean#L32) |
| [江苏省保障和促进宜兴陶瓷高质量发展条例](原文/江苏省保障和促进宜兴陶瓷高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c) | 40 | [第 4 条 · 并列原则核对](条文补录1401.lean#L182) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 并列两项任务](条文补录1101.lean#L299) · [第 9 条 · 分句条件义务](条文补录601.lean#L352) · [第 10 条 · 义务](行为规范003.lean#L819) · [第 11 条 · 分句条件义务](条文补录601.lean#L365) · [第 13 条 · 并列两项任务](条文补录1101.lean#L312) · [第 14 条 · 并列两项任务](条文补录1101.lean#L325) · [第 15 条 · 并列两项任务](条文补录1101.lean#L338) · [第 16 条 · 鼓励事项](条文补录1501.lean#L726) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 18 条 · 加强工作](条文补录1701.lean#L90) · [第 19 条 · 义务](行为规范003.lean#L823) · [第 20 条 · 并列三项任务](条文补录1101.lean#L351) · [第 22 条 · 并列两项任务](条文补录1101.lean#L364) · [第 24 条 · 并列三项任务](条文补录1101.lean#L377) · [第 25 条 · 加强工作](条文补录1701.lean#L103) · [第 27 条 · 并列四项任务](条文补录1101.lean#L390) · [第 29 条 · 普遍禁止](条文补录701.lean#L391) · [第 30 条 · 义务](行为规范003.lean#L827) · [第 36 条 · 义务](行为规范003.lean#L831) · [第 37 条 · 并列两项任务](条文补录1101.lean#L403) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 40 条 · 施行日](条文补录001.lean#L709) |
| [江苏省信访条例](原文/江苏省信访条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279) | 73 | [第 5 条 · 义务](行为规范003.lean#L838) · [第 6 条 · 义务](行为规范003.lean#L842) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 8 条 · 义务](行为规范003.lean#L846) · [第 9 条 · 两项禁止](条文补录601.lean#L378) · [第 12 条 · 义务](行为规范003.lean#L850) · [第 17 条 · 义务](行为规范003.lean#L854) · [第 19 条 · 义务](行为规范003.lean#L858) · [第 20 条 · 义务](行为规范003.lean#L862) · [第 22 条 · 义务](行为规范003.lean#L866) · [第 24 条 · 数量上限](条文补录101.lean#L390) · [第 26 条 · 条件义务](条文补录401.lean#L288) · [第 27 条 · 期限余量](数值规则.lean#L252) · [第 29 条 · 工作日数余量](条文补录001.lean#L722) · [第 34 条 · 条件义务](条文补录401.lean#L301) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 40 条 · 日数余量](条文补录001.lean#L739) · [第 41 条 · 工作日数余量](条文补录001.lean#L753) · [第 42 条 · 日数余量](条文补录001.lean#L770) · [第 44 条 · 任一情形](条文补录001.lean#L785) · [第 45 条 · 任一情形](条文补录001.lean#L803) · [第 46 条 · 义务](行为规范003.lean#L870) · [第 48 条 · 任一情形](条文补录001.lean#L821) · [第 51 条 · 义务](行为规范003.lean#L874) · [第 52 条 · 义务](行为规范003.lean#L878) · [第 53 条 · 义务](行为规范003.lean#L882) · [第 54 条 · 义务](行为规范003.lean#L886) · [第 55 条 · 义务](行为规范003.lean#L890) · [第 56 条 · 日数余量](条文补录001.lean#L838) · [第 57 条 · 日数余量](条文补录001.lean#L852) · [第 60 条 · 分项禁止](条文补录301.lean#L536) · [第 65 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 66 条 · 及时办理](条文补录1201.lean#L338) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L234) |
| [江苏省全民义务植树条例](原文/江苏省全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd25b062899) | 19 | [第 4 条 · 义务](行为规范001.lean#L438) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 义务](行为规范001.lean#L442) · [第 7 条 · 年满周岁](条文补录101.lean#L404) · [第 8 条 · 义务](行为规范001.lean#L446) · [第 9 条 · 义务](行为规范001.lean#L450) · [第 10 条 · 义务](行为规范001.lean#L454) · [第 11 条 · 义务](行为规范001.lean#L458) · [第 16 条 · 年满周岁](条文补录101.lean#L417) |
| [江苏省全民健身条例](原文/江苏省全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81) | 27 | [第 2 条 · 地域和事项](条文补录301.lean#L562) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L404) · [第 5 条 · 义务](行为规范001.lean#L465) · [第 6 条 · 义务](行为规范001.lean#L469) · [第 10 条 · 义务](行为规范001.lean#L473) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 12 条 · 义务](行为规范001.lean#L477) · [第 14 条 · 义务](行为规范001.lean#L481) · [第 15 条 · 鼓励事项](条文补录1501.lean#L740) · [第 16 条 · 标准规范核对](条文补录1401.lean#L195) · [第 20 条 · 鼓励事项](条文补录1501.lean#L754) · [第 21 条 · 禁止](行为规范001.lean#L485) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 23 条 · 义务](行为规范001.lean#L489) · [第 24 条 · 义务](行为规范001.lean#L493) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L247) |
| [江苏省公共交通治安管理条例](原文/江苏省公共交通治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L579) · [第 5 条 · 职责分工事项](条文补录801.lean#L221) · [第 6 条 · 义务](行为规范003.lean#L897) · [第 8 条 · 义务](行为规范003.lean#L901) · [第 11 条 · 义务](行为规范003.lean#L905) · [第 12 条 · 分句条件义务](条文补录601.lean#L404) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 14 条 · 数量下限](条文补录101.lean#L429) · [第 16 条 · 义务](行为规范003.lean#L909) · [第 17 条 · 义务](行为规范003.lean#L913) · [第 18 条 · 义务](行为规范003.lean#L917) · [第 20 条 · 分句条件义务](条文补录601.lean#L417) · [第 21 条 · 分句条件义务](条文补录601.lean#L430) · [第 25 条 · 分句条件义务](条文补录601.lean#L443) · [第 28 条 · 分项禁止](条文补录301.lean#L596) · [第 29 条 · 义务](行为规范003.lean#L921) · [第 33 条 · 阶段义务](条文补录501.lean#L145) · [第 35 条 · 义务](行为规范003.lean#L925) · [第 36 条 · 条件义务](条文补录401.lean#L314) · [第 37 条 · 义务](行为规范003.lean#L929) · [第 38 条 · 义务](行为规范003.lean#L933) · [第 42 条 · 罚款区间](条文补录001.lean#L866) · [第 43 条 · 罚款区间](条文补录001.lean#L883) · [第 44 条 · 罚款区间](条文补录001.lean#L896) · [第 45 条 · 罚款区间](数值规则.lean#L265) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L273) |
| [江苏省公共图书馆条例](原文/江苏省公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5) | 49 | [第 2 条 · 地域和事项](条文补录301.lean#L620) · [第 4 条 · 义务](行为规范003.lean#L940) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 7 条 · 义务](行为规范003.lean#L944) · [第 8 条 · 义务](行为规范003.lean#L948) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 10 条 · 义务](行为规范003.lean#L952) · [第 12 条 · 标准规范核对](条文补录1401.lean#L208) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 15 条 · 政策表述与资格](条文补录1901.lean#L839) · [第 17 条 · 两项禁止](条文补录601.lean#L456) · [第 18 条 · 规定要求核对](条文补录1401.lean#L221) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 20 条 · 条件许可行为](条文补录901.lean#L467) · [第 21 条 · 期限余量](数值规则.lean#L278) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 23 条 · 周期办理](条文补录1201.lean#L351) · [第 26 条 · 条件义务](条文补录401.lean#L327) · [第 27 条 · 数量下限](条文补录101.lean#L440) · [第 28 条 · 支持事项](条文补录1501.lean#L768) · [第 30 条 · 政策表述与资格](条文补录1901.lean#L881) · [第 31 条 · 加强工作](条文补录1701.lean#L116) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 35 条 · 支持事项](条文补录1501.lean#L782) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 37 条 · 鼓励事项](条文补录1501.lean#L796) · [第 38 条 · 义务](行为规范003.lean#L956) · [第 39 条 · 义务](行为规范003.lean#L960) · [第 40 条 · 义务](行为规范003.lean#L964) · [第 41 条 · 鼓励事项](条文补录1501.lean#L810) · [第 42 条 · 义务](行为规范003.lean#L968) · [第 43 条 · 周期办理](条文补录1201.lean#L364) · [第 45 条 · 规定要求核对](条文补录1401.lean#L234) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 48 条 · 法律法规转致](条文补录1001.lean#L299) · [第 49 条 · 施行日](条文补录001.lean#L909) |
| [江苏省公共场所治安管理条例](原文/江苏省公共场所治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8) | 28 | [第 4 条 · 义务](行为规范003.lean#L975) · [第 5 条 · 义务](行为规范003.lean#L979) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 11 条 · 分项义务](条文补录301.lean#L638) · [第 12 条 · 全部条件](条文补录001.lean#L922) · [第 13 条 · 分项义务](条文补录301.lean#L659) · [第 14 条 · 义务](行为规范003.lean#L983) · [第 15 条 · 日数余量](条文补录001.lean#L940) · [第 16 条 · 工作日数余量](条文补录001.lean#L953) · [第 17 条 · 工作日数余量](条文补录001.lean#L970) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 19 条 · 义务](行为规范003.lean#L987) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 21 条 · 义务](行为规范003.lean#L991) · [第 23 条 · 法律行政法规转致](条文补录1001.lean#L312) · [第 24 条 · 罚款区间](数值规则.lean#L293) · [第 26 条 · 罚款区间](条文补录001.lean#L983) |
| [江苏省公共文化服务促进条例](原文/江苏省公共文化服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a) | 60 | [第 2 条 · 地域和事项](条文补录301.lean#L678) · [第 5 条 · 义务](行为规范001.lean#L500) · [第 7 条 · 直接负责事项](条文补录801.lean#L251) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L824) · [第 10 条 · 义务](行为规范001.lean#L504) · [第 11 条 · 义务](行为规范001.lean#L508) · [第 12 条 · 免费办理](条文补录1201.lean#L377) · [第 13 条 · 义务](行为规范001.lean#L512) · [第 14 条 · 鼓励事项](条文补录1501.lean#L838) · [第 15 条 · 无偿办理](条文补录1201.lean#L390) · [第 16 条 · 义务](行为规范001.lean#L516) · [第 17 条 · 义务](行为规范001.lean#L520) · [第 18 条 · 义务](行为规范001.lean#L524) · [第 20 条 · 义务](行为规范001.lean#L528) · [第 22 条 · 义务](行为规范001.lean#L532) · [第 23 条 · 义务](行为规范001.lean#L536) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 26 条 · 义务](行为规范001.lean#L540) · [第 27 条 · 义务](行为规范001.lean#L544) · [第 29 条 · 义务](行为规范001.lean#L548) · [第 30 条 · 提前量](条文补录101.lean#L457) · [第 31 条 · 普遍禁止](条文补录701.lean#L417) · [第 32 条 · 义务](行为规范001.lean#L552) · [第 33 条 · 两项禁止](条文补录601.lean#L482) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 35 条 · 各级职责](条文补录701.lean#L430) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 40 条 · 各级职责](条文补录701.lean#L443) · [第 41 条 · 义务](行为规范001.lean#L556) · [第 42 条 · 会同办理](条文补录1201.lean#L403) · [第 44 条 · 直接负责事项](条文补录801.lean#L266) · [第 46 条 · 义务](行为规范001.lean#L560) · [第 47 条 · 义务](行为规范001.lean#L564) · [第 48 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 50 条 · 义务](行为规范001.lean#L568) · [第 51 条 · 义务](行为规范001.lean#L572) · [第 52 条 · 义务](行为规范001.lean#L576) · [第 53 条 · 义务](行为规范001.lean#L580) · [第 56 条 · 倍数罚款](条文补录101.lean#L468) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L351) |
| [江苏省公共法律服务条例](原文/江苏省公共法律服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L694) · [第 4 条 · 义务](行为规范001.lean#L587) · [第 5 条 · 职责分工事项](条文补录801.lean#L281) · [第 7 条 · 并列两项任务](条文补录1101.lean#L416) · [第 11 条 · 义务](行为规范001.lean#L591) · [第 12 条 · 义务](行为规范001.lean#L595) · [第 14 条 · 义务](行为规范001.lean#L599) · [第 15 条 · 义务](行为规范001.lean#L603) · [第 17 条 · 义务](行为规范001.lean#L607) · [第 19 条 · 标准规范核对](条文补录1401.lean#L247) · [第 20 条 · 义务](行为规范001.lean#L611) · [第 21 条 · 义务](行为规范001.lean#L615) · [第 22 条 · 各级职责](条文补录701.lean#L456) · [第 24 条 · 各级职责](条文补录701.lean#L469) · [第 25 条 · 会同办理](条文补录1201.lean#L416) · [第 31 条 · 义务](行为规范001.lean#L619) · [第 32 条 · 县级以上职责](条文补录701.lean#L482) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 35 条 · 义务](行为规范001.lean#L623) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 37 条 · 义务](行为规范001.lean#L627) · [第 38 条 · 义务](行为规范001.lean#L631) · [第 39 条 · 义务](行为规范001.lean#L635) · [第 40 条 · 鼓励事项](条文补录1501.lean#L852) · [第 41 条 · 鼓励事项](条文补录1501.lean#L866) · [第 43 条 · 义务](行为规范001.lean#L639) · [第 44 条 · 义务](行为规范001.lean#L643) · [第 45 条 · 义务](行为规范001.lean#L647) · [第 46 条 · 义务](行为规范001.lean#L651) · [第 47 条 · 义务](行为规范001.lean#L655) · [第 48 条 · 法律法规转致](条文补录1001.lean#L364) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L377) |
| [江苏省公证条例](原文/江苏省公证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967) | 48 | [第 3 条 · 法律行政法规转致](条文补录1001.lean#L390) · [第 6 条 · 职责分工事项](条文补录801.lean#L296) · [第 7 条 · 义务](行为规范003.lean#L998) · [第 8 条 · 义务](行为规范003.lean#L1002) · [第 9 条 · 条件义务](条文补录401.lean#L340) · [第 11 条 · 分句条件义务](条文补录601.lean#L495) · [第 12 条 · 义务](行为规范003.lean#L1006) · [第 17 条 · 义务](行为规范003.lean#L1010) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 19 条 · 期限余量](数值规则.lean#L307) · [第 20 条 · 数量上限](条文补录101.lean#L482) · [第 21 条 · 列举情形之一](条文补录301.lean#L711) · [第 22 条 · 规定要求核对](条文补录1401.lean#L260) · [第 26 条 · 阶段义务](条文补录501.lean#L158) · [第 28 条 · 工作日数余量](条文补录001.lean#L1000) · [第 32 条 · 主体许可行为](条文补录901.lean#L480) · [第 33 条 · 义务](行为规范003.lean#L1014) · [第 35 条 · 义务](行为规范003.lean#L1018) · [第 36 条 · 义务](行为规范003.lean#L1022) · [第 37 条 · 义务](行为规范003.lean#L1026) · [第 39 条 · 书面方式](条文补录1201.lean#L429) · [第 40 条 · 义务](行为规范003.lean#L1030) · [第 41 条 · 义务](行为规范003.lean#L1034) · [第 42 条 · 义务](行为规范003.lean#L1038) · [第 44 条 · 条件义务](条文补录401.lean#L353) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L416) |
| [江苏省公路条例](原文/江苏省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c) | 78 | [第 3 条 · 各级职责](条文补录701.lean#L495) · [第 4 条 · 职责分工事项](条文补录801.lean#L311) · [第 6 条 · 义务](行为规范003.lean#L1045) · [第 7 条 · 禁止](行为规范003.lean#L1049) · [第 8 条 · 规划方案核对](条文补录1401.lean#L273) · [第 10 条 · 规划方案核对](条文补录1401.lean#L286) · [第 12 条 · 义务](行为规范003.lean#L1053) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 15 条 · 分句条件禁止](条文补录601.lean#L521) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 17 条 · 分句条件义务](条文补录601.lean#L534) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 20 条 · 义务](行为规范003.lean#L1057) · [第 21 条 · 加强工作](条文补录1701.lean#L129) · [第 22 条 · 阶段义务](条文补录501.lean#L171) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 27 条 · 分句条件义务](条文补录601.lean#L560) · [第 28 条 · 条件义务](条文补录401.lean#L366) · [第 30 条 · 条件义务](条文补录401.lean#L379) · [第 31 条 · 及时办理](条文补录1201.lean#L442) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 33 条 · 义务](行为规范003.lean#L1061) · [第 34 条 · 期限余量](数值规则.lean#L321) · [第 35 条 · 数量下限](条文补录101.lean#L493) · [第 37 条 · 分项禁止](条文补录301.lean#L730) · [第 38 条 · 数量下限](条文补录101.lean#L506) · [第 40 条 · 加强工作](条文补录1701.lean#L142) · [第 41 条 · 阶段义务](条文补录501.lean#L184) · [第 42 条 · 规定要求核对](条文补录1401.lean#L299) · [第 43 条 · 义务](行为规范003.lean#L1065) · [第 45 条 · 义务](行为规范003.lean#L1069) · [第 46 条 · 条件义务](条文补录401.lean#L392) · [第 47 条 · 数量下限](条文补录101.lean#L519) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 50 条 · 条件下的义务与禁止](条文补录601.lean#L573) · [第 52 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 53 条 · 会同办理](条文补录1201.lean#L455) · [第 54 条 · 义务](行为规范003.lean#L1073) · [第 55 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 56 条 · 规定要求核对](条文补录1401.lean#L312) · [第 58 条 · 数量上限](条文补录101.lean#L531) · [第 61 条 · 普遍禁止](条文补录701.lean#L508) · [第 63 条 · 罚款区间](条文补录001.lean#L1018) · [第 64 条 · 罚款区间](条文补录001.lean#L1031) · [第 65 条 · 罚款区间](条文补录001.lean#L1049) · [第 66 条 · 罚款区间](条文补录001.lean#L1062) · [第 67 条 · 罚款区间](条文补录001.lean#L1075) · [第 68 条 · 分句条件义务](条文补录601.lean#L586) · [第 70 条 · 罚款区间](条文补录001.lean#L1089) · [第 71 条 · 罚款区间](条文补录001.lean#L1103) · [第 74 条 · 条件许可行为](条文补录901.lean#L493) · [第 75 条 · 条件义务](条文补录401.lean#L405) · [第 76 条 · 刑事责任分支](条文补录1001.lean#L429) |
| [江苏省养老服务条例](原文/江苏省养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a) | 86 | [第 2 条 · 地域和事项](条文补录301.lean#L752) · [第 5 条 · 义务](行为规范004.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L326) · [第 7 条 · 支持事项](条文补录1501.lean#L880) · [第 9 条 · 义务](行为规范004.lean#L16) · [第 10 条 · 并列四项任务](条文补录1101.lean#L429) · [第 12 条 · 加强工作](条文补录1701.lean#L155) · [第 13 条 · 义务](行为规范004.lean#L20) · [第 14 条 · 加强工作](条文补录1701.lean#L168) · [第 15 条 · 义务](行为规范004.lean#L24) · [第 16 条 · 乡镇和街道职责](条文补录701.lean#L521) · [第 18 条 · 义务](行为规范004.lean#L28) · [第 19 条 · 义务](行为规范004.lean#L32) · [第 20 条 · 义务](行为规范004.lean#L36) · [第 21 条 · 义务](行为规范004.lean#L40) · [第 22 条 · 分句条件义务](条文补录601.lean#L599) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 26 条 · 并列两项任务](条文补录1101.lean#L442) · [第 27 条 · 义务](行为规范004.lean#L44) · [第 28 条 · 义务](行为规范004.lean#L48) · [第 30 条 · 义务](行为规范004.lean#L52) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L468) · [第 32 条 · 普遍禁止](条文补录701.lean#L534) · [第 33 条 · 乡镇和街道职责](条文补录701.lean#L547) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 37 条 · 并列两项任务](条文补录1101.lean#L455) · [第 38 条 · 义务](行为规范004.lean#L56) · [第 39 条 · 义务](行为规范004.lean#L60) · [第 40 条 · 阶段义务](条文补录501.lean#L197) · [第 41 条 · 义务](行为规范004.lean#L64) · [第 42 条 · 并列两项任务](条文补录1101.lean#L468) · [第 43 条 · 义务](行为规范004.lean#L68) · [第 44 条 · 义务](行为规范004.lean#L72) · [第 45 条 · 义务](行为规范004.lean#L76) · [第 46 条 · 义务](行为规范004.lean#L80) · [第 47 条 · 日数余量](条文补录001.lean#L1118) · [第 48 条 · 提前量](条文补录101.lean#L544) · [第 49 条 · 义务](行为规范004.lean#L84) · [第 51 条 · 并列义务](条文补录401.lean#L418) · [第 52 条 · 主体许可行为](条文补录901.lean#L506) · [第 55 条 · 义务](行为规范004.lean#L88) · [第 56 条 · 并列两项任务](条文补录1101.lean#L481) · [第 57 条 · 义务](行为规范004.lean#L92) · [第 58 条 · 义务](行为规范004.lean#L96) · [第 59 条 · 鼓励事项](条文补录1501.lean#L894) · [第 60 条 · 县级以上职责](条文补录701.lean#L560) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 64 条 · 县级以上职责](条文补录701.lean#L573) · [第 65 条 · 并列义务](条文补录401.lean#L431) · [第 66 条 · 义务](行为规范004.lean#L100) · [第 68 条 · 义务](行为规范004.lean#L104) · [第 69 条 · 义务](行为规范004.lean#L108) · [第 70 条 · 义务](行为规范004.lean#L112) · [第 71 条 · 义务](行为规范004.lean#L116) · [第 73 条 · 义务](行为规范004.lean#L120) · [第 74 条 · 义务](行为规范004.lean#L124) · [第 75 条 · 义务](行为规范004.lean#L128) · [第 76 条 · 义务](行为规范004.lean#L132) · [第 77 条 · 义务](行为规范004.lean#L136) · [第 79 条 · 法律行政法规转致](条文补录1001.lean#L442) · [第 80 条 · 罚款区间](数值规则.lean#L335) · [第 81 条 · 罚款区间](条文补录001.lean#L1134) · [第 82 条 · 罚款区间](条文补录001.lean#L1153) · [第 83 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 84 条 · 刑事责任分支](条文补录1001.lean#L468) |
| [江苏省内河水域船舶污染防治条例](原文/江苏省内河水域船舶污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604) | 36 | [第 3 条 · 义务](行为规范004.lean#L143) · [第 7 条 · 规定要求核对](条文补录1401.lean#L325) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 12 条 · 分句条件义务](条文补录601.lean#L612) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 20 条 · 会同办理](条文补录1201.lean#L481) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L625) · [第 26 条 · 条件义务](条文补录401.lean#L444) · [第 27 条 · 条件下的义务与禁止](条文补录601.lean#L638) · [第 28 条 · 法律法规转致](条文补录1001.lean#L481) · [第 29 条 · 罚款区间](条文补录001.lean#L1166) · [第 30 条 · 罚款区间](条文补录001.lean#L1181) · [第 31 条 · 罚款区间](数值规则.lean#L348) · [第 32 条 · 罚款区间](条文补录001.lean#L1194) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L494) |
| [江苏省农业机械安全监督管理条例](原文/江苏省农业机械安全监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f) | 42 | [第 4 条 · 义务](行为规范004.lean#L150) · [第 5 条 · 职责分工事项](条文补录801.lean#L341) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L908) · [第 7 条 · 义务](行为规范004.lean#L154) · [第 8 条 · 分句条件义务](条文补录601.lean#L651) · [第 9 条 · 数量下限](条文补录101.lean#L555) · [第 10 条 · 数量下限](条文补录101.lean#L568) · [第 11 条 · 条件义务](条文补录401.lean#L457) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L664) · [第 13 条 · 义务](行为规范004.lean#L158) · [第 14 条 · 数量下限](条文补录101.lean#L581) · [第 15 条 · 阶段义务](条文补录501.lean#L210) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 17 条 · 义务](行为规范004.lean#L162) · [第 19 条 · 义务](行为规范004.lean#L166) · [第 21 条 · 义务](行为规范004.lean#L170) · [第 23 条 · 未满周岁](条文补录101.lean#L594) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L494) · [第 27 条 · 义务](行为规范004.lean#L174) · [第 28 条 · 义务](行为规范004.lean#L178) · [第 29 条 · 及时办理](条文补录1201.lean#L507) · [第 30 条 · 条件义务](条文补录401.lean#L470) · [第 31 条 · 并列两项任务](条文补录1101.lean#L494) · [第 32 条 · 义务](行为规范004.lean#L182) · [第 35 条 · 条件义务](条文补录401.lean#L483) · [第 36 条 · 及时办理](条文补录1201.lean#L520) · [第 37 条 · 罚款区间](数值规则.lean#L361) · [第 38 条 · 罚款区间](条文补录001.lean#L1207) · [第 39 条 · 罚款区间](条文补录001.lean#L1220) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L507) |
| [江苏省农业机械管理条例](原文/江苏省农业机械管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab) | 44 | [第 3 条 · 地域和事项](条文补录301.lean#L769) · [第 4 条 · 县级以上职责](条文补录701.lean#L586) · [第 5 条 · 加强工作](条文补录1701.lean#L181) · [第 6 条 · 义务](行为规范004.lean#L189) · [第 8 条 · 义务](行为规范004.lean#L193) · [第 10 条 · 加强工作](条文补录1701.lean#L194) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 14 条 · 义务](行为规范004.lean#L197) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 19 条 · 免费办理](条文补录1201.lean#L533) · [第 20 条 · 义务](行为规范004.lean#L201) · [第 21 条 · 直接负责事项](条文补录801.lean#L356) · [第 22 条 · 任一情形](条文补录001.lean#L1233) · [第 24 条 · 义务](行为规范004.lean#L205) · [第 27 条 · 规定要求核对](条文补录1401.lean#L338) · [第 29 条 · 鼓励事项](条文补录1501.lean#L922) · [第 30 条 · 全部条件](条文补录001.lean#L1251) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 33 条 · 义务](行为规范004.lean#L209) · [第 34 条 · 并列两项任务](条文补录1101.lean#L507) · [第 35 条 · 义务](行为规范004.lean#L213) · [第 36 条 · 义务](行为规范004.lean#L217) · [第 37 条 · 义务](行为规范004.lean#L221) · [第 38 条 · 并列三项任务](条文补录1101.lean#L520) · [第 39 条 · 免费办理](条文补录1201.lean#L546) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 42 条 · 倍数罚款](条文补录101.lean#L605) |
| [江苏省农业生态环境保护条例](原文/江苏省农业生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e) | 40 | [第 4 条 · 义务](行为规范001.lean#L662) · [第 6 条 · 义务](行为规范001.lean#L666) · [第 9 条 · 义务](行为规范001.lean#L670) · [第 11 条 · 义务](行为规范001.lean#L674) · [第 12 条 · 义务](行为规范001.lean#L678) · [第 13 条 · 义务](行为规范001.lean#L682) · [第 14 条 · 义务](行为规范001.lean#L686) · [第 15 条 · 义务](行为规范001.lean#L690) · [第 17 条 · 义务](行为规范001.lean#L694) · [第 18 条 · 各级职责](条文补录701.lean#L599) · [第 19 条 · 及时办理](条文补录1201.lean#L559) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 23 条 · 义务](行为规范001.lean#L698) · [第 24 条 · 义务](行为规范001.lean#L702) · [第 25 条 · 加强工作](条文补录1701.lean#L207) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 27 条 · 条件义务](条文补录401.lean#L496) · [第 30 条 · 义务](行为规范001.lean#L706) · [第 31 条 · 如实提供](条文补录1201.lean#L572) · [第 32 条 · 立即办理](条文补录1201.lean#L585) · [第 36 条 · 条件许可行为](条文补录901.lean#L519) · [第 37 条 · 条件许可行为](条文补录901.lean#L532) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L533) |
| [江苏省农业综合开发管理条例](原文/江苏省农业综合开发管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5) | 33 | [第 2 条 · 地域和事项](条文补录301.lean#L785) · [第 5 条 · 加强工作](条文补录1701.lean#L220) · [第 6 条 · 职责分工事项](条文补录801.lean#L371) · [第 7 条 · 义务](行为规范004.lean#L228) · [第 9 条 · 全部条件](条文补录001.lean#L1269) · [第 10 条 · 全部条件](条文补录001.lean#L1287) · [第 11 条 · 全部条件](条文补录001.lean#L1306) · [第 13 条 · 义务](行为规范004.lean#L232) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L598) · [第 15 条 · 阶段义务](条文补录501.lean#L223) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 19 条 · 义务](行为规范004.lean#L236) · [第 25 条 · 并列三项任务](条文补录1101.lean#L533) · [第 27 条 · 义务](行为规范004.lean#L240) · [第 29 条 · 罚款区间](数值规则.lean#L374) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L559) |
| [江苏省农产品质量安全条例](原文/江苏省农产品质量安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5) | 64 | [第 2 条 · 条件义务](条文补录401.lean#L509) · [第 4 条 · 县级以上职责](条文补录701.lean#L612) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 义务](行为规范004.lean#L247) · [第 7 条 · 义务](行为规范004.lean#L251) · [第 8 条 · 义务](行为规范004.lean#L255) · [第 9 条 · 各级职责](条文补录701.lean#L625) · [第 11 条 · 义务](行为规范004.lean#L259) · [第 12 条 · 义务](行为规范004.lean#L263) · [第 14 条 · 分句条件义务](条文补录601.lean#L677) · [第 15 条 · 义务](行为规范004.lean#L267) · [第 16 条 · 义务](行为规范004.lean#L271) · [第 17 条 · 县级以上职责](条文补录701.lean#L638) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L611) · [第 21 条 · 义务](行为规范004.lean#L275) · [第 22 条 · 义务](行为规范004.lean#L279) · [第 24 条 · 条件义务](条文补录401.lean#L522) · [第 25 条 · 义务](行为规范004.lean#L283) · [第 26 条 · 义务](行为规范004.lean#L287) · [第 27 条 · 分句条件义务](条文补录601.lean#L690) · [第 28 条 · 并列三项任务](条文补录1101.lean#L546) · [第 29 条 · 禁止行为](条文补录001.lean#L1324) · [第 30 条 · 义务](行为规范004.lean#L291) · [第 31 条 · 县级以上职责](条文补录701.lean#L651) · [第 32 条 · 义务](行为规范004.lean#L295) · [第 33 条 · 规定要求核对](条文补录1401.lean#L351) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 36 条 · 分句条件义务](条文补录601.lean#L716) · [第 37 条 · 普遍禁止](条文补录701.lean#L664) · [第 38 条 · 各级职责](条文补录701.lean#L677) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 42 条 · 条件义务](条文补录401.lean#L535) · [第 44 条 · 义务](行为规范004.lean#L299) · [第 45 条 · 立即办理](条文补录1201.lean#L624) · [第 47 条 · 义务](行为规范004.lean#L303) · [第 48 条 · 义务](行为规范004.lean#L307) · [第 49 条 · 义务与禁止](条文补录601.lean#L729) · [第 51 条 · 义务](行为规范004.lean#L311) · [第 52 条 · 义务](行为规范004.lean#L315) · [第 53 条 · 义务](行为规范004.lean#L319) · [第 54 条 · 义务](行为规范004.lean#L323) · [第 56 条 · 主体权利行使](条文补录901.lean#L545) · [第 58 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 59 条 · 法律法规转致](条文补录1001.lean#L572) · [第 60 条 · 罚款区间](条文补录001.lean#L1347) · [第 61 条 · 罚款区间](数值规则.lean#L387) · [第 62 条 · 罚款区间](条文补录001.lean#L1360) |
| [江苏省农村公路条例](原文/江苏省农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60) | 58 | [第 2 条 · 地域和事项](条文补录301.lean#L802) · [第 4 条 · 义务](行为规范004.lean#L330) · [第 5 条 · 职责分工事项](条文补录801.lean#L401) · [第 7 条 · 县级以上职责](条文补录701.lean#L690) · [第 8 条 · 县级以上职责](条文补录701.lean#L703) · [第 9 条 · 义务](行为规范004.lean#L334) · [第 11 条 · 规划方案核对](条文补录1401.lean#L364) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 19 条 · 鼓励事项](条文补录1501.lean#L936) · [第 20 条 · 义务](行为规范004.lean#L338) · [第 21 条 · 分句条件义务](条文补录601.lean#L742) · [第 22 条 · 分句条件义务](条文补录601.lean#L755) · [第 24 条 · 并列两项任务](条文补录1101.lean#L559) · [第 26 条 · 条件义务](条文补录401.lean#L548) · [第 27 条 · 分项禁止](条文补录301.lean#L819) · [第 29 条 · 并列三项任务](条文补录1101.lean#L572) · [第 32 条 · 义务](行为规范004.lean#L342) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 37 条 · 并列三项任务](条文补录1101.lean#L585) · [第 38 条 · 周期办理](条文补录1201.lean#L637) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 42 条 · 并列五项任务](条文补录1101.lean#L598) · [第 43 条 · 县级以上职责](条文补录701.lean#L716) · [第 44 条 · 义务](行为规范004.lean#L346) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 47 条 · 结合特定情况办理](条文补录1801.lean#L194) · [第 48 条 · 县级以上职责](条文补录701.lean#L729) · [第 49 条 · 罚款区间](条文补录001.lean#L1377) · [第 50 条 · 罚款区间](条文补录001.lean#L1390) · [第 51 条 · 罚款区间](条文补录001.lean#L1404) · [第 52 条 · 罚款区间](数值规则.lean#L400) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L585) |
| [江苏省农村土地承包经营权保护条例](原文/江苏省农村土地承包经营权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782) | 39 | [第 3 条 · 普遍禁止](条文补录701.lean#L742) · [第 5 条 · 规定要求核对](条文补录1401.lean#L377) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 7 条 · 直接负责事项](条文补录801.lean#L416) · [第 8 条 · 义务与禁止](条文补录601.lean#L768) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 15 条 · 两项禁止](条文补录601.lean#L781) · [第 16 条 · 数量上限](条文补录101.lean#L620) · [第 17 条 · 条件许可行为](条文补录901.lean#L558) · [第 19 条 · 条件义务](条文补录401.lean#L561) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 21 条 · 分句条件义务](条文补录601.lean#L794) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 23 条 · 义务](行为规范004.lean#L353) · [第 24 条 · 义务](行为规范004.lean#L357) · [第 26 条 · 义务](行为规范004.lean#L361) · [第 27 条 · 条件义务](条文补录401.lean#L574) · [第 30 条 · 条件下的两项禁止](条文补录601.lean#L807) · [第 31 条 · 分句条件义务](条文补录601.lean#L820) · [第 32 条 · 期限余量](数值规则.lean#L414) |
| [江苏省农村扶贫开发条例](原文/江苏省农村扶贫开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714) | 32 | [第 2 条 · 地域和事项](条文补录301.lean#L845) · [第 5 条 · 义务](行为规范004.lean#L368) · [第 6 条 · 义务](行为规范004.lean#L372) · [第 7 条 · 义务](行为规范004.lean#L376) · [第 9 条 · 期限余量](数值规则.lean#L429) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 11 条 · 义务](行为规范004.lean#L380) · [第 12 条 · 义务](行为规范004.lean#L384) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 15 条 · 义务](行为规范004.lean#L388) · [第 17 条 · 义务](行为规范004.lean#L392) · [第 18 条 · 义务](行为规范004.lean#L396) · [第 20 条 · 义务](行为规范004.lean#L400) · [第 22 条 · 义务](行为规范004.lean#L404) · [第 25 条 · 义务](行为规范004.lean#L408) · [第 26 条 · 义务](行为规范004.lean#L412) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L637) |
| [江苏省农村水利条例](原文/江苏省农村水利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754) | 62 | [第 2 条 · 地域和事项](条文补录301.lean#L862) · [第 4 条 · 义务](行为规范004.lean#L419) · [第 5 条 · 职责分工事项](条文补录801.lean#L431) · [第 6 条 · 主体权利行使](条文补录901.lean#L571) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L833) · [第 8 条 · 主体许可行为](条文补录901.lean#L584) · [第 9 条 · 阶段义务](条文补录501.lean#L236) · [第 10 条 · 阶段义务](条文补录501.lean#L249) · [第 12 条 · 规划方案核对](条文补录1401.lean#L390) · [第 13 条 · 义务](行为规范004.lean#L423) · [第 16 条 · 并列三项任务](条文补录1101.lean#L611) · [第 18 条 · 组织开展活动](条文补录1701.lean#L233) · [第 19 条 · 职责分工事项](条文补录801.lean#L446) · [第 20 条 · 并列三项任务](条文补录1101.lean#L624) · [第 21 条 · 义务](行为规范004.lean#L427) · [第 22 条 · 义务](行为规范004.lean#L431) · [第 24 条 · 主体许可行为](条文补录901.lean#L597) · [第 25 条 · 义务](行为规范004.lean#L435) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 27 条 · 政策表述与方式](条文补录1901.lean#L1063) · [第 28 条 · 义务](行为规范004.lean#L439) · [第 29 条 · 县级以上职责](条文补录701.lean#L755) · [第 32 条 · 禁止](行为规范004.lean#L443) · [第 33 条 · 义务](行为规范004.lean#L447) · [第 36 条 · 条件义务](条文补录401.lean#L587) · [第 37 条 · 分句条件义务](条文补录601.lean#L846) · [第 38 条 · 普遍禁止](条文补录701.lean#L768) · [第 39 条 · 义务](行为规范004.lean#L451) · [第 40 条 · 分句条件义务](条文补录601.lean#L859) · [第 41 条 · 政策表述与资格](条文补录1901.lean#L1077) · [第 43 条 · 义务](行为规范004.lean#L455) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 45 条 · 并列两项任务](条文补录1101.lean#L637) · [第 46 条 · 制定文件](条文补录1601.lean#L337) · [第 47 条 · 县级以上职责](条文补录701.lean#L781) · [第 49 条 · 义务](行为规范004.lean#L459) · [第 50 条 · 义务](行为规范004.lean#L463) · [第 52 条 · 义务](行为规范004.lean#L467) · [第 53 条 · 并列三项任务](条文补录1101.lean#L650) · [第 54 条 · 义务](行为规范004.lean#L471) · [第 55 条 · 加强工作](条文补录1701.lean#L246) · [第 57 条 · 罚款区间](数值规则.lean#L448) · [第 58 条 · 罚款区间](条文补录001.lean#L1421) |
| [江苏省农村集体资产管理条例](原文/江苏省农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33) | 63 | [第 2 条 · 地域和事项](条文补录301.lean#L879) · [第 5 条 · 县级以上职责](条文补录701.lean#L794) · [第 8 条 · 分项义务](条文补录301.lean#L897) · [第 9 条 · 义务](行为规范004.lean#L478) · [第 12 条 · 比例下限](条文补录101.lean#L632) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 19 条 · 义务](行为规范004.lean#L482) · [第 20 条 · 规定要求核对](条文补录1401.lean#L403) · [第 22 条 · 义务](行为规范004.lean#L486) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 24 条 · 条件许可行为](条文补录901.lean#L610) · [第 26 条 · 义务](行为规范004.lean#L490) · [第 29 条 · 义务](行为规范004.lean#L494) · [第 31 条 · 加强工作](条文补录1701.lean#L259) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L350) · [第 33 条 · 任一情形](条文补录001.lean#L1434) · [第 34 条 · 数量下限](条文补录101.lean#L647) · [第 35 条 · 义务](行为规范004.lean#L498) · [第 38 条 · 期限余量](数值规则.lean#L461) · [第 39 条 · 义务](行为规范004.lean#L502) · [第 40 条 · 义务](行为规范004.lean#L506) · [第 42 条 · 工作日数余量](条文补录001.lean#L1452) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L650) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 50 条 · 直接负责事项](条文补录801.lean#L461) · [第 51 条 · 义务](行为规范004.lean#L510) · [第 52 条 · 义务](行为规范004.lean#L514) · [第 56 条 · 义务](行为规范004.lean#L518) · [第 57 条 · 法律行政法规转致](条文补录1001.lean#L663) · [第 58 条 · 条件许可行为](条文补录901.lean#L623) · [第 62 条 · 法律行政法规转致](条文补录1001.lean#L676) |
| [江苏省农民专业合作社条例](原文/江苏省农民专业合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0) | 48 | [第 2 条 · 地域和事项](条文补录301.lean#L926) · [第 4 条 · 普遍禁止](条文补录701.lean#L807) · [第 5 条 · 义务](行为规范001.lean#L713) · [第 9 条 · 条件义务](条文补录401.lean#L600) · [第 10 条 · 义务](行为规范001.lean#L717) · [第 11 条 · 规定要求核对](条文补录1401.lean#L416) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 15 条 · 条件许可行为](条文补录901.lean#L636) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 21 条 · 条件义务](条文补录401.lean#L613) · [第 22 条 · 义务](行为规范001.lean#L721) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 24 条 · 义务](行为规范001.lean#L725) · [第 25 条 · 鼓励事项](条文补录1501.lean#L950) · [第 26 条 · 义务](行为规范001.lean#L729) · [第 27 条 · 义务](行为规范001.lean#L733) · [第 28 条 · 义务](行为规范001.lean#L737) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 30 条 · 义务](行为规范001.lean#L741) · [第 31 条 · 义务](行为规范001.lean#L745) · [第 34 条 · 义务](行为规范001.lean#L749) · [第 35 条 · 鼓励事项](条文补录1501.lean#L964) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 39 条 · 义务](行为规范001.lean#L753) · [第 40 条 · 义务](行为规范001.lean#L757) · [第 41 条 · 义务](行为规范001.lean#L761) · [第 42 条 · 列举情形之一](条文补录301.lean#L943) · [第 44 条 · 支持事项](条文补录1501.lean#L978) · [第 46 条 · 条件许可行为](条文补录901.lean#L649) |
| [江苏省制定和批准地方性法规条例](原文/江苏省制定和批准地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e) | 92 | [第 14 条 · 分句条件义务](条文补录601.lean#L872) · [第 15 条 · 加强工作](条文补录1701.lean#L272) · [第 16 条 · 日数余量](条文补录001.lean#L1467) · [第 27 条 · 数量下限](条文补录101.lean#L659) · [第 35 条 · 过半数](条文补录101.lean#L672) · [第 38 条 · 条件许可行为](条文补录901.lean#L662) · [第 39 条 · 条件义务](条文补录401.lean#L626) · [第 42 条 · 阶段义务](条文补录501.lean#L262) · [第 48 条 · 条件义务](条文补录401.lean#L639) · [第 51 条 · 分句条件义务](条文补录601.lean#L885) · [第 52 条 · 数量下限](条文补录101.lean#L685) · [第 56 条 · 过半数](条文补录101.lean#L698) · [第 61 条 · 阶段义务](条文补录501.lean#L275) · [第 66 条 · 书面方式](条文补录1201.lean#L650) · [第 70 条 · 期限余量](数值规则.lean#L477) · [第 71 条 · 日数余量](条文补录001.lean#L1481) · [第 73 条 · 过半数](条文补录101.lean#L711) · [第 74 条 · 日数余量](条文补录001.lean#L1494) · [第 80 条 · 数量下限](条文补录101.lean#L727) · [第 84 条 · 加强工作](条文补录1701.lean#L285) · [第 85 条 · 义务](行为规范004.lean#L525) · [第 86 条 · 条件义务](条文补录401.lean#L652) · [第 89 条 · 阶段义务](条文补录501.lean#L288) · [第 90 条 · 主体许可行为](条文补录901.lean#L675) · [第 91 条 · 及时办理](条文补录1201.lean#L663) |
| [江苏省动物防疫条例](原文/江苏省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c) | 49 | [第 3 条 · 义务](行为规范004.lean#L532) · [第 5 条 · 义务](行为规范004.lean#L536) · [第 8 条 · 义务](行为规范004.lean#L540) · [第 9 条 · 义务](行为规范004.lean#L544) · [第 10 条 · 义务](行为规范004.lean#L548) · [第 12 条 · 义务](行为规范004.lean#L552) · [第 15 条 · 义务](行为规范004.lean#L556) · [第 20 条 · 分项义务](条文补录301.lean#L962) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L676) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 33 条 · 义务](行为规范004.lean#L560) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L689) · [第 37 条 · 义务](行为规范004.lean#L564) · [第 38 条 · 罚款区间](条文补录001.lean#L1508) · [第 39 条 · 罚款区间](条文补录001.lean#L1521) · [第 40 条 · 罚款区间](条文补录001.lean#L1534) · [第 42 条 · 罚款区间](条文补录001.lean#L1548) · [第 43 条 · 罚款区间](条文补录001.lean#L1561) · [第 44 条 · 罚款区间](条文补录001.lean#L1574) · [第 45 条 · 罚款区间](数值规则.lean#L493) · [第 46 条 · 罚款区间](条文补录001.lean#L1588) · [第 47 条 · 罚款区间](条文补录001.lean#L1601) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L689) |
| [江苏省劳动合同条例](原文/江苏省劳动合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8) | 60 | [第 4 条 · 义务与禁止](条文补录601.lean#L898) · [第 5 条 · 义务](行为规范004.lean#L571) · [第 10 条 · 义务](行为规范004.lean#L575) · [第 11 条 · 如实提供](条文补录1201.lean#L702) · [第 12 条 · 期限余量](数值规则.lean#L506) · [第 16 条 · 书面方式](条文补录1201.lean#L715) · [第 20 条 · 义务](行为规范004.lean#L579) · [第 21 条 · 义务](行为规范004.lean#L583) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L911) · [第 24 条 · 条件义务](条文补录401.lean#L665) · [第 27 条 · 数量上限](条文补录101.lean#L740) · [第 28 条 · 数量上限](条文补录101.lean#L752) · [第 29 条 · 日数余量](条文补录001.lean#L1614) · [第 30 条 · 列举情形之一](条文补录301.lean#L984) · [第 37 条 · 义务](行为规范004.lean#L587) · [第 38 条 · 条件义务](条文补录401.lean#L678) · [第 39 条 · 义务](行为规范004.lean#L591) · [第 40 条 · 阶段义务](条文补录501.lean#L301) · [第 41 条 · 数量上限](条文补录101.lean#L765) · [第 43 条 · 义务](行为规范004.lean#L595) · [第 44 条 · 义务](行为规范004.lean#L599) · [第 45 条 · 义务](行为规范004.lean#L603) · [第 46 条 · 义务](行为规范004.lean#L607) · [第 47 条 · 义务](行为规范004.lean#L611) · [第 48 条 · 义务](行为规范004.lean#L615) · [第 49 条 · 职责分工事项](条文补录801.lean#L476) · [第 51 条 · 周期办理](条文补录1201.lean#L728) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 57 条 · 分句条件义务](条文补录601.lean#L924) · [第 58 条 · 分句条件义务](条文补录601.lean#L937) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L715) |
| [江苏省医疗保障条例](原文/江苏省医疗保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1) | 83 | [第 2 条 · 地域和事项](条文补录301.lean#L1005) · [第 6 条 · 义务](行为规范004.lean#L622) · [第 7 条 · 县级以上职责](条文补录701.lean#L820) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 9 条 · 并列三项任务](条文补录1101.lean#L663) · [第 10 条 · 两项禁止](条文补录601.lean#L950) · [第 12 条 · 期限余量](数值规则.lean#L521) · [第 13 条 · 条件义务](条文补录401.lean#L691) · [第 14 条 · 条件义务](条文补录401.lean#L704) · [第 15 条 · 数量上限](条文补录101.lean#L777) · [第 19 条 · 条件义务](条文补录401.lean#L717) · [第 24 条 · 义务](行为规范004.lean#L626) · [第 25 条 · 义务](行为规范004.lean#L630) · [第 27 条 · 义务](行为规范004.lean#L634) · [第 28 条 · 鼓励事项](条文补录1501.lean#L992) · [第 29 条 · 鼓励事项](条文补录1501.lean#L1006) · [第 30 条 · 支持事项](条文补录1501.lean#L1020) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L376) · [第 34 条 · 标准规范核对](条文补录1401.lean#L429) · [第 38 条 · 条件权利行使](条文补录901.lean#L688) · [第 40 条 · 义务](行为规范004.lean#L638) · [第 41 条 · 及时办理](条文补录1201.lean#L741) · [第 42 条 · 阶段义务](条文补录501.lean#L314) · [第 43 条 · 义务](行为规范004.lean#L642) · [第 44 条 · 义务](行为规范004.lean#L646) · [第 45 条 · 分项禁止](条文补录301.lean#L1021) · [第 47 条 · 义务](行为规范004.lean#L650) · [第 48 条 · 禁止](行为规范004.lean#L654) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 52 条 · 并列四项任务](条文补录1101.lean#L676) · [第 55 条 · 义务](行为规范004.lean#L658) · [第 56 条 · 条件许可行为](条文补录901.lean#L701) · [第 58 条 · 义务](行为规范004.lean#L662) · [第 60 条 · 义务](行为规范004.lean#L666) · [第 61 条 · 义务](行为规范004.lean#L670) · [第 63 条 · 义务](行为规范004.lean#L674) · [第 64 条 · 主体权利行使](条文补录901.lean#L714) · [第 65 条 · 条件许可行为](条文补录901.lean#L727) · [第 66 条 · 条件义务](条文补录401.lean#L730) · [第 67 条 · 义务](行为规范004.lean#L678) · [第 68 条 · 义务](行为规范004.lean#L682) · [第 69 条 · 法律行政法规转致](条文补录1001.lean#L728) · [第 72 条 · 罚款区间](条文补录001.lean#L1628) · [第 73 条 · 倍数罚款](条文补录101.lean#L791) · [第 74 条 · 罚款区间](条文补录001.lean#L1643) · [第 75 条 · 倍数罚款](条文补录101.lean#L814) · [第 77 条 · 倍数罚款](条文补录101.lean#L833) · [第 78 条 · 倍数罚款](条文补录101.lean#L854) |
| [江苏省医疗纠纷预防与处理条例](原文/江苏省医疗纠纷预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d) | 66 | [第 2 条 · 地域和事项](条文补录301.lean#L1043) · [第 4 条 · 义务](行为规范004.lean#L689) · [第 5 条 · 义务](行为规范004.lean#L693) · [第 7 条 · 义务](行为规范004.lean#L697) · [第 8 条 · 义务](行为规范004.lean#L701) · [第 9 条 · 加强工作](条文补录1701.lean#L298) · [第 10 条 · 义务](行为规范004.lean#L705) · [第 11 条 · 规定要求核对](条文补录1401.lean#L442) · [第 12 条 · 义务](行为规范004.lean#L709) · [第 13 条 · 义务](行为规范004.lean#L713) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L963) · [第 15 条 · 禁止行为](条文补录001.lean#L1664) · [第 16 条 · 分项义务](条文补录301.lean#L1060) · [第 18 条 · 阶段义务](条文补录501.lean#L327) · [第 19 条 · 义务](行为规范004.lean#L717) · [第 20 条 · 义务](行为规范004.lean#L721) · [第 21 条 · 义务](行为规范004.lean#L725) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L976) · [第 23 条 · 条件义务](条文补录401.lean#L743) · [第 26 条 · 数量上限](条文补录101.lean#L869) · [第 31 条 · 义务](行为规范004.lean#L729) · [第 33 条 · 义务](行为规范004.lean#L733) · [第 35 条 · 数量上限](条文补录101.lean#L882) · [第 36 条 · 条件禁止](条文补录401.lean#L756) · [第 40 条 · 条件许可行为](条文补录901.lean#L740) · [第 43 条 · 条件许可行为](条文补录901.lean#L753) · [第 44 条 · 数量下限](条文补录101.lean#L898) · [第 45 条 · 条件许可行为](条文补录901.lean#L766) · [第 47 条 · 主体许可行为](条文补录901.lean#L779) · [第 51 条 · 义务](行为规范004.lean#L737) · [第 53 条 · 条件义务](条文补录401.lean#L769) · [第 55 条 · 义务](行为规范004.lean#L741) · [第 56 条 · 鼓励事项](条文补录1501.lean#L1034) · [第 57 条 · 义务](行为规范004.lean#L745) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L780) |
| [江苏省华侨捐赠条例](原文/江苏省华侨捐赠条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4) | 29 | [第 5 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 6 条 · 义务](行为规范004.lean#L752) · [第 7 条 · 职责分工事项](条文补录801.lean#L491) · [第 13 条 · 日数余量](条文补录001.lean#L1682) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L989) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 18 条 · 及时办理](条文补录1201.lean#L754) · [第 19 条 · 分句条件义务](条文补录601.lean#L1002) · [第 21 条 · 逐年办理](条文补录1201.lean#L767) · [第 24 条 · 罚款区间](数值规则.lean#L536) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 29 条 · 施行日](条文补录001.lean#L1696) |
| [江苏省历史文化名城名镇保护条例](原文/江苏省历史文化名城名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808) | 44 | [第 2 条 · 地域和事项](条文补录301.lean#L1083) · [第 4 条 · 并列原则核对](条文补录1401.lean#L455) · [第 11 条 · 全部条件](条文补录001.lean#L1709) · [第 14 条 · 分句条件义务](条文补录601.lean#L1015) · [第 17 条 · 各级职责](条文补录701.lean#L833) · [第 19 条 · 分句条件义务](条文补录601.lean#L1028) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 23 条 · 规划方案核对](条文补录1401.lean#L468) · [第 24 条 · 阶段义务](条文补录501.lean#L340) · [第 26 条 · 条件下的义务与禁止](条文补录601.lean#L1041) · [第 33 条 · 并列两项任务](条文补录1101.lean#L689) · [第 35 条 · 禁止行为](条文补录001.lean#L1725) · [第 40 条 · 罚款区间](数值规则.lean#L549) · [第 41 条 · 罚款区间](条文补录001.lean#L1745) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L819) |
| [江苏省反家庭暴力条例](原文/江苏省反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f) | 55 | [第 2 条 · 地域和事项](条文补录301.lean#L1102) · [第 5 条 · 条件义务](条文补录401.lean#L782) · [第 6 条 · 义务](行为规范004.lean#L759) · [第 7 条 · 分项义务](条文补录301.lean#L1118) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L1048) · [第 10 条 · 义务](行为规范004.lean#L763) · [第 11 条 · 并列两项任务](条文补录1101.lean#L702) · [第 14 条 · 义务](行为规范004.lean#L767) · [第 16 条 · 乡镇和街道职责](条文补录701.lean#L846) · [第 17 条 · 义务](行为规范004.lean#L771) · [第 19 条 · 义务](行为规范004.lean#L775) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 22 条 · 义务](行为规范004.lean#L779) · [第 26 条 · 及时办理](条文补录1201.lean#L780) · [第 27 条 · 任一情形](条文补录001.lean#L1759) · [第 29 条 · 义务](行为规范004.lean#L783) · [第 30 条 · 及时办理](条文补录1201.lean#L793) · [第 31 条 · 阶段义务](条文补录501.lean#L353) · [第 34 条 · 及时办理](条文补录1201.lean#L806) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L1062) · [第 39 条 · 主体许可行为](条文补录901.lean#L792) · [第 47 条 · 义务](行为规范004.lean#L787) · [第 48 条 · 条件许可行为](条文补录901.lean#L805) · [第 50 条 · 罚款上限](条文补录101.lean#L909) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L832) |
| [江苏省反间谍安全防范工作条例](原文/江苏省反间谍安全防范工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6) | 20 | [第 2 条 · 地域和事项](条文补录301.lean#L1139) · [第 4 条 · 义务](行为规范001.lean#L768) · [第 5 条 · 会同办理](条文补录1201.lean#L819) · [第 9 条 · 并列两项任务](条文补录1101.lean#L715) · [第 11 条 · 并列四项任务](条文补录1101.lean#L728) · [第 12 条 · 义务](行为规范001.lean#L772) · [第 15 条 · 义务](行为规范001.lean#L776) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L845) |
| [江苏省发展规划条例](原文/江苏省发展规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd) | 36 | [第 2 条 · 地域和事项](条文补录301.lean#L1156) · [第 5 条 · 义务](行为规范004.lean#L794) · [第 6 条 · 会同办理](条文补录1201.lean#L832) · [第 7 条 · 分项义务](条文补录301.lean#L1173) · [第 9 条 · 分项义务](条文补录301.lean#L1195) · [第 13 条 · 分句条件禁止](条文补录601.lean#L1054) · [第 15 条 · 分句条件义务](条文补录601.lean#L1067) · [第 17 条 · 分项义务](条文补录301.lean#L1217) · [第 18 条 · 工作日数余量](条文补录001.lean#L1777) · [第 20 条 · 期限余量](数值规则.lean#L563) · [第 22 条 · 义务](行为规范004.lean#L798) · [第 23 条 · 规划方案核对](条文补录1401.lean#L481) · [第 24 条 · 义务](行为规范004.lean#L802) · [第 26 条 · 会同办理](条文补录1201.lean#L845) · [第 27 条 · 义务](行为规范004.lean#L806) · [第 29 条 · 列举情形之一](条文补录301.lean#L1236) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 36 条 · 施行日](条文补录001.lean#L1793) |
| [江苏省发展高新技术条例](原文/江苏省发展高新技术条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3) | 49 | [第 3 条 · 义务](行为规范004.lean#L813) · [第 4 条 · 职责分工事项](条文补录801.lean#L506) · [第 5 条 · 地域和事项](条文补录301.lean#L1260) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 11 条 · 义务](行为规范004.lean#L817) · [第 12 条 · 义务](行为规范004.lean#L821) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1076) · [第 18 条 · 义务](行为规范004.lean#L825) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1090) · [第 21 条 · 义务](行为规范004.lean#L829) · [第 22 条 · 义务](行为规范004.lean#L833) · [第 23 条 · 义务](行为规范004.lean#L837) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1203) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L402) · [第 33 条 · 义务](行为规范004.lean#L841) · [第 34 条 · 义务](行为规范004.lean#L845) · [第 36 条 · 义务](行为规范004.lean#L849) · [第 37 条 · 逐年办理](条文补录1201.lean#L858) · [第 38 条 · 义务](行为规范004.lean#L853) · [第 39 条 · 根据实际情况办理](条文补录1801.lean#L259) · [第 40 条 · 义务](行为规范004.lean#L857) · [第 41 条 · 义务](行为规范004.lean#L861) · [第 44 条 · 罚款区间](数值规则.lean#L577) · [第 46 条 · 司法机关追究分支](条文补录1001.lean#L871) · [第 47 条 · 条件许可行为](条文补录901.lean#L818) |
| [江苏省司法鉴定管理条例](原文/江苏省司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696) | 53 | [第 2 条 · 法律法规转致](条文补录1001.lean#L884) · [第 4 条 · 并列原则核对](条文补录1401.lean#L494) · [第 5 条 · 条件义务](条文补录401.lean#L795) · [第 8 条 · 主体许可行为](条文补录901.lean#L831) · [第 9 条 · 分句条件禁止](条文补录601.lean#L1080) · [第 11 条 · 任一情形](条文补录001.lean#L1806) · [第 14 条 · 条件义务](条文补录401.lean#L808) · [第 16 条 · 任一情形](条文补录001.lean#L1824) · [第 18 条 · 义务](行为规范004.lean#L868) · [第 20 条 · 分句条件义务](条文补录601.lean#L1093) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 22 条 · 任一情形](条文补录001.lean#L1841) · [第 26 条 · 任一情形](条文补录001.lean#L1860) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 29 条 · 工作日数余量](条文补录001.lean#L1877) · [第 30 条 · 列举情形之一](条文补录301.lean#L1276) · [第 31 条 · 列举情形之一](条文补录301.lean#L1295) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L1106) · [第 33 条 · 数量下限](条文补录101.lean#L921) · [第 34 条 · 条件义务](条文补录401.lean#L821) · [第 36 条 · 条件义务](条文补录401.lean#L834) · [第 37 条 · 义务](行为规范004.lean#L872) · [第 39 条 · 义务](行为规范004.lean#L876) · [第 40 条 · 义务](行为规范004.lean#L880) · [第 42 条 · 任一情形](条文补录001.lean#L1893) · [第 43 条 · 日数余量](条文补录001.lean#L1911) · [第 44 条 · 义务](行为规范004.lean#L884) · [第 45 条 · 罚款区间](数值规则.lean#L590) · [第 46 条 · 任一情形](条文补录001.lean#L1925) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 49 条 · 条件许可行为](条文补录901.lean#L844) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L910) |
| [江苏省各级人民代表大会常务委员会规范性文件备案审查条例](原文/江苏省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639) | 57 | [第 6 条 · 义务](行为规范004.lean#L891) · [第 8 条 · 义务](行为规范004.lean#L895) · [第 9 条 · 义务](行为规范004.lean#L899) · [第 13 条 · 日数余量](条文补录001.lean#L1948) · [第 14 条 · 工作日数余量](条文补录001.lean#L1963) · [第 15 条 · 义务](行为规范004.lean#L903) · [第 17 条 · 工作日数余量](条文补录001.lean#L1978) · [第 18 条 · 期限余量](数值规则.lean#L603) · [第 19 条 · 工作日数余量](条文补录001.lean#L1992) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L1132) · [第 24 条 · 条件许可行为](条文补录901.lean#L870) · [第 25 条 · 任一情形](条文补录001.lean#L2011) · [第 30 条 · 义务](行为规范004.lean#L907) · [第 31 条 · 并列义务](条文补录401.lean#L860) · [第 40 条 · 日数余量](条文补录001.lean#L2030) · [第 43 条 · 分句条件义务](条文补录601.lean#L1145) · [第 44 条 · 分句条件义务](条文补录601.lean#L1158) · [第 46 条 · 义务](行为规范004.lean#L911) · [第 47 条 · 义务](行为规范004.lean#L915) · [第 48 条 · 义务](行为规范004.lean#L919) · [第 50 条 · 义务](行为规范004.lean#L923) · [第 53 条 · 义务](行为规范004.lean#L927) · [第 54 条 · 义务](行为规范004.lean#L931) · [第 57 条 · 施行日](条文补录001.lean#L2043) |
| [江苏省各级人民代表大会选举实施细则](原文/江苏省各级人民代表大会选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31) | 73 | [第 4 条 · 年满周岁](条文补录101.lean#L937) · [第 16 条 · 数量上限](条文补录101.lean#L949) · [第 20 条 · 日数余量](条文补录001.lean#L2056) · [第 23 条 · 条件许可行为](条文补录901.lean#L883) · [第 24 条 · 条件许可行为](条文补录901.lean#L896) · [第 27 条 · 年满周岁](条文补录101.lean#L965) · [第 28 条 · 义务](行为规范004.lean#L938) · [第 34 条 · 条件义务](条文补录401.lean#L873) · [第 35 条 · 条件义务](条文补录401.lean#L886) · [第 40 条 · 如实提供](条文补录1201.lean#L884) · [第 41 条 · 条件义务](条文补录401.lean#L899) · [第 44 条 · 数量下限](条文补录101.lean#L977) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 46 条 · 普遍禁止](条文补录701.lean#L859) · [第 49 条 · 期限余量](数值规则.lean#L616) · [第 50 条 · 数量上限](条文补录101.lean#L991) · [第 51 条 · 数量下限](条文补录101.lean#L1005) · [第 58 条 · 禁止](行为规范004.lean#L942) · [第 59 条 · 主体权利行使](条文补录901.lean#L909) · [第 60 条 · 条件义务](条文补录401.lean#L912) · [第 63 条 · 条件许可行为](条文补录901.lean#L922) · [第 67 条 · 条件许可行为](条文补录901.lean#L935) · [第 72 条 · 及时办理](条文补录1201.lean#L897) |
| [江苏省城市市容和环境卫生管理条例](原文/江苏省城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906) | 72 | [第 4 条 · 义务](行为规范005.lean#L436) · [第 5 条 · 职责分工事项](条文补录801.lean#L656) · [第 6 条 · 普遍义务](条文补录701.lean#L1119) · [第 11 条 · 标准规范核对](条文补录1401.lean#L663) · [第 12 条 · 分项义务](条文补录301.lean#L1596) · [第 13 条 · 条件义务](条文补录401.lean#L1341) · [第 14 条 · 分项义务](条文补录301.lean#L1616) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1328) · [第 16 条 · 分句条件义务](条文补录601.lean#L1548) · [第 17 条 · 立即办理](条文补录1201.lean#L1131) · [第 18 条 · 禁止](行为规范005.lean#L440) · [第 19 条 · 两项禁止](条文补录601.lean#L1561) · [第 21 条 · 条件义务](条文补录401.lean#L1354) · [第 22 条 · 鼓励事项](条文补录1501.lean#L1342) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L1574) · [第 25 条 · 禁止](行为规范005.lean#L444) · [第 26 条 · 并列原则核对](条文补录1401.lean#L676) · [第 27 条 · 并列两项任务](条文补录1101.lean#L845) · [第 29 条 · 义务](行为规范005.lean#L448) · [第 31 条 · 及时办理](条文补录1201.lean#L1144) · [第 33 条 · 义务](行为规范005.lean#L452) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1356) · [第 38 条 · 并列义务](条文补录401.lean#L1367) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L1157) · [第 40 条 · 规定要求核对](条文补录1401.lean#L689) · [第 41 条 · 条件义务](条文补录401.lean#L1380) · [第 42 条 · 义务与禁止](条文补录601.lean#L1587) · [第 43 条 · 及时办理](条文补录1201.lean#L1170) · [第 45 条 · 分项义务](条文补录301.lean#L1636) · [第 46 条 · 鼓励事项](条文补录1501.lean#L1370) · [第 47 条 · 义务](行为规范005.lean#L456) · [第 48 条 · 村居委员会职责](条文补录701.lean#L1132) · [第 49 条 · 加强工作](条文补录1701.lean#L428) · [第 50 条 · 义务](行为规范005.lean#L460) · [第 52 条 · 义务](行为规范005.lean#L464) · [第 54 条 · 义务](行为规范005.lean#L468) · [第 55 条 · 并列五项任务](条文补录1101.lean#L858) · [第 58 条 · 分项禁止](条文补录301.lean#L1661) · [第 59 条 · 义务](行为规范005.lean#L472) · [第 60 条 · 义务](行为规范005.lean#L476) · [第 61 条 · 法律行政法规转致](条文补录1001.lean#L1066) · [第 62 条 · 罚款区间](数值规则.lean#L750) · [第 63 条 · 罚款区间](条文补录001.lean#L2392) · [第 64 条 · 罚款区间](条文补录001.lean#L2416) · [第 65 条 · 罚款区间](条文补录001.lean#L2436) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L1079) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L1092) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L1105) |
| [江苏省城市房地产交易管理条例](原文/江苏省城市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0) | 45 | [第 4 条 · 并列原则核对](条文补录1401.lean#L702) · [第 5 条 · 职责分工事项](条文补录801.lean#L671) · [第 7 条 · 主体权利行使](条文补录901.lean#L1052) · [第 8 条 · 义务](行为规范005.lean#L483) · [第 12 条 · 分项义务](条文补录301.lean#L1683) · [第 13 条 · 日数余量](条文补录001.lean#L2454) · [第 14 条 · 日数余量](条文补录001.lean#L2474) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1600) · [第 22 条 · 工作日数余量](条文补录001.lean#L2488) · [第 24 条 · 分项义务](条文补录301.lean#L1707) · [第 27 条 · 日数余量](条文补录001.lean#L2504) · [第 29 条 · 任一情形](条文补录001.lean#L2517) · [第 32 条 · 日数余量](条文补录001.lean#L2536) · [第 35 条 · 期限余量](数值规则.lean#L763) · [第 36 条 · 禁止行为](条文补录001.lean#L2549) · [第 37 条 · 条件义务](条文补录401.lean#L1393) · [第 38 条 · 义务](行为规范005.lean#L487) · [第 40 条 · 罚款区间](条文补录001.lean#L2568) · [第 41 条 · 罚款区间](条文补录001.lean#L2581) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1118) |
| [江苏省城市绿化管理条例](原文/江苏省城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace) | 26 | [第 3 条 · 直接负责事项](条文补录801.lean#L686) · [第 4 条 · 义务](行为规范005.lean#L494) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L1183) · [第 6 条 · 义务](行为规范005.lean#L498) · [第 7 条 · 分项义务](条文补录301.lean#L1725) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L715) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1613) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L1196) · [第 22 条 · 条件义务](条文补录401.lean#L1406) · [第 23 条 · 倍数罚款](条文补录101.lean#L1202) · [第 24 条 · 罚款区间](数值规则.lean#L777) · [第 25 条 · 罚款区间](条文补录001.lean#L2594) |
| [江苏省基层卫生条例](原文/江苏省基层卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a) | 60 | [第 2 条 · 地域和事项](条文补录301.lean#L1748) · [第 4 条 · 义务](行为规范005.lean#L505) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L1145) · [第 6 条 · 义务](行为规范005.lean#L509) · [第 7 条 · 义务](行为规范005.lean#L513) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1371) · [第 10 条 · 义务](行为规范005.lean#L517) · [第 11 条 · 义务](行为规范005.lean#L521) · [第 12 条 · 义务](行为规范005.lean#L525) · [第 13 条 · 义务](行为规范005.lean#L529) · [第 14 条 · 义务](行为规范005.lean#L533) · [第 17 条 · 义务](行为规范005.lean#L537) · [第 18 条 · 义务](行为规范005.lean#L541) · [第 19 条 · 义务](行为规范005.lean#L545) · [第 20 条 · 义务](行为规范005.lean#L549) · [第 21 条 · 义务](行为规范005.lean#L553) · [第 22 条 · 义务](行为规范005.lean#L557) · [第 24 条 · 义务](行为规范005.lean#L561) · [第 25 条 · 义务](行为规范005.lean#L565) · [第 26 条 · 义务](行为规范005.lean#L569) · [第 29 条 · 义务](行为规范005.lean#L573) · [第 30 条 · 义务](行为规范005.lean#L577) · [第 31 条 · 并列两项任务](条文补录1101.lean#L871) · [第 32 条 · 义务](行为规范005.lean#L581) · [第 33 条 · 支持事项](条文补录1501.lean#L1384) · [第 35 条 · 义务](行为规范005.lean#L585) · [第 36 条 · 义务](行为规范005.lean#L589) · [第 37 条 · 义务](行为规范005.lean#L593) · [第 38 条 · 条件许可行为](条文补录901.lean#L1065) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L519) · [第 41 条 · 义务](行为规范005.lean#L597) · [第 42 条 · 义务](行为规范005.lean#L601) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L532) · [第 44 条 · 年满周岁](条文补录101.lean#L1219) · [第 46 条 · 条件义务](条文补录401.lean#L1419) · [第 47 条 · 义务](行为规范005.lean#L605) · [第 48 条 · 纳入或列入事项](条文补录1601.lean#L545) · [第 49 条 · 义务](行为规范005.lean#L609) · [第 52 条 · 义务](行为规范005.lean#L613) · [第 53 条 · 义务](行为规范005.lean#L617) · [第 54 条 · 立即办理](条文补录1201.lean#L1209) · [第 55 条 · 法律行政法规转致](条文补录1001.lean#L1131) · [第 56 条 · 罚款区间](数值规则.lean#L790) · [第 58 条 · 罚款区间](条文补录001.lean#L2607) |
| [江苏省基本农田保护条例](原文/江苏省基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L1765) · [第 5 条 · 义务](行为规范005.lean#L624) · [第 6 条 · 直接负责事项](条文补录801.lean#L701) · [第 11 条 · 义务](行为规范005.lean#L628) · [第 12 条 · 义务](行为规范005.lean#L632) · [第 13 条 · 义务](行为规范005.lean#L636) · [第 15 条 · 义务](行为规范005.lean#L640) · [第 16 条 · 义务](行为规范005.lean#L644) · [第 17 条 · 各级职责](条文补录701.lean#L1158) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1626) · [第 19 条 · 条件义务](条文补录401.lean#L1432) · [第 21 条 · 禁止行为](条文补录001.lean#L2625) · [第 23 条 · 义务](行为规范005.lean#L648) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 26 条 · 义务](行为规范005.lean#L652) · [第 27 条 · 罚款上限](条文补录101.lean#L1232) · [第 31 条 · 倍数罚款](条文补录101.lean#L1243) · [第 34 条 · 罚款区间](数值规则.lean#L803) · [第 36 条 · 条件许可行为](条文补录901.lean#L1078) · [第 37 条 · 司法机关追究分支](条文补录1001.lean#L1144) · [第 38 条 · 司法机关追究分支](条文补录1001.lean#L1157) |
| [江苏省大气污染防治条例](原文/江苏省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db) | 87 | [第 2 条 · 地域和事项](条文补录301.lean#L1781) · [第 5 条 · 职责分工事项](条文补录801.lean#L716) · [第 6 条 · 义务](行为规范005.lean#L659) · [第 8 条 · 义务](行为规范005.lean#L663) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 13 条 · 义务](行为规范005.lean#L667) · [第 15 条 · 义务](行为规范005.lean#L671) · [第 16 条 · 县级以上职责](条文补录701.lean#L1171) · [第 17 条 · 义务](行为规范005.lean#L675) · [第 20 条 · 义务](行为规范005.lean#L679) · [第 21 条 · 义务](行为规范005.lean#L683) · [第 22 条 · 分句条件义务](条文补录601.lean#L1639) · [第 24 条 · 条件权利行使](条文补录901.lean#L1091) · [第 25 条 · 县级以上职责](条文补录701.lean#L1184) · [第 28 条 · 条件义务](条文补录401.lean#L1445) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 31 条 · 并列义务](条文补录401.lean#L1458) · [第 34 条 · 义务](行为规范005.lean#L687) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L1222) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 37 条 · 社会公开](条文补录1201.lean#L1235) · [第 39 条 · 普遍禁止](条文补录701.lean#L1197) · [第 40 条 · 义务](行为规范005.lean#L691) · [第 41 条 · 义务](行为规范005.lean#L695) · [第 42 条 · 义务](行为规范005.lean#L699) · [第 46 条 · 直接负责事项](条文补录801.lean#L731) · [第 47 条 · 分句条件义务](条文补录601.lean#L1652) · [第 48 条 · 并列三项任务](条文补录1101.lean#L884) · [第 49 条 · 及时办理](条文补录1201.lean#L1248) · [第 50 条 · 义务](行为规范005.lean#L703) · [第 52 条 · 及时办理](条文补录1201.lean#L1261) · [第 53 条 · 及时办理](条文补录1201.lean#L1274) · [第 55 条 · 并列三项任务](条文补录1101.lean#L897) · [第 59 条 · 义务](行为规范005.lean#L707) · [第 60 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 61 条 · 义务](行为规范005.lean#L711) · [第 62 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 65 条 · 义务](行为规范005.lean#L715) · [第 66 条 · 义务](行为规范005.lean#L719) · [第 69 条 · 义务](行为规范005.lean#L723) · [第 70 条 · 县级以上职责](条文补录701.lean#L1210) · [第 73 条 · 法律行政法规转致](条文补录1001.lean#L1170) · [第 74 条 · 罚款区间](条文补录001.lean#L2642) · [第 75 条 · 罚款区间](条文补录002.lean#L14) · [第 76 条 · 任一情形](条文补录002.lean#L27) · [第 77 条 · 罚款区间](条文补录002.lean#L42) · [第 79 条 · 罚款区间](数值规则.lean#L816) · [第 80 条 · 罚款区间](条文补录002.lean#L55) · [第 82 条 · 罚款区间](条文补录002.lean#L68) · [第 83 条 · 罚款区间](条文补录002.lean#L86) · [第 85 条 · 条件许可行为](条文补录901.lean#L1104) |
| [江苏省太湖水污染防治条例](原文/江苏省太湖水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae) | 67 | [第 3 条 · 义务](行为规范005.lean#L730) · [第 4 条 · 义务](行为规范005.lean#L734) · [第 7 条 · 义务](行为规范005.lean#L738) · [第 8 条 · 并列三项任务](条文补录1101.lean#L910) · [第 10 条 · 规划方案核对](条文补录1401.lean#L715) · [第 13 条 · 主体许可行为](条文补录901.lean#L1117) · [第 14 条 · 及时办理](条文补录1201.lean#L1287) · [第 17 条 · 分句条件禁止](条文补录601.lean#L1665) · [第 18 条 · 条件义务](条文补录401.lean#L1471) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 22 条 · 分句条件禁止](条文补录601.lean#L1678) · [第 24 条 · 条件义务](条文补录401.lean#L1484) · [第 25 条 · 加强工作](条文补录1701.lean#L441) · [第 27 条 · 分句条件义务](条文补录601.lean#L1691) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 31 条 · 义务](行为规范005.lean#L742) · [第 33 条 · 义务](行为规范005.lean#L746) · [第 35 条 · 条件义务](条文补录401.lean#L1497) · [第 36 条 · 组织活动](条文补录1701.lean#L454) · [第 37 条 · 义务](行为规范005.lean#L750) · [第 38 条 · 及时办理](条文补录1201.lean#L1300) · [第 40 条 · 加强工作](条文补录1701.lean#L467) · [第 44 条 · 分项禁止](条文补录301.lean#L1797) · [第 45 条 · 禁止行为](条文补录002.lean#L99) · [第 47 条 · 义务](行为规范005.lean#L754) · [第 48 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L1704) · [第 50 条 · 义务](行为规范005.lean#L758) · [第 51 条 · 立即办理](条文补录1201.lean#L1313) · [第 52 条 · 义务](行为规范005.lean#L762) · [第 55 条 · 罚款上限](条文补录101.lean#L1257) · [第 56 条 · 罚款区间](条文补录002.lean#L116) · [第 58 条 · 罚款区间](条文补录002.lean#L130) · [第 59 条 · 罚款区间](条文补录002.lean#L143) · [第 60 条 · 罚款区间](条文补录002.lean#L156) · [第 62 条 · 罚款区间](数值规则.lean#L829) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L1183) · [第 66 条 · 规定要求核对](条文补录1401.lean#L728) |
| [江苏省太湖风景名胜区条例](原文/江苏省太湖风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6) | 40 | [第 5 条 · 直接负责事项](条文补录801.lean#L746) · [第 9 条 · 规划方案核对](条文补录1401.lean#L741) · [第 11 条 · 会同办理](条文补录1201.lean#L1326) · [第 12 条 · 义务](行为规范005.lean#L769) · [第 13 条 · 义务](行为规范005.lean#L773) · [第 14 条 · 义务](行为规范005.lean#L777) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 22 条 · 制定文件](条文补录1601.lean#L571) · [第 23 条 · 周期办理](条文补录1201.lean#L1339) · [第 24 条 · 义务](行为规范005.lean#L781) · [第 25 条 · 分句条件义务](条文补录601.lean#L1717) · [第 26 条 · 法律行政法规转致](条文补录1001.lean#L1196) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 29 条 · 并列四项任务](条文补录1101.lean#L923) · [第 30 条 · 义务](行为规范005.lean#L785) · [第 33 条 · 罚款区间](条文补录002.lean#L169) · [第 34 条 · 罚款区间](数值规则.lean#L842) · [第 35 条 · 罚款区间](条文补录002.lean#L186) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1209) · [第 38 条 · 罚款区间](条文补录002.lean#L199) · [第 39 条 · 条件许可行为](条文补录901.lean#L1130) · [第 40 条 · 施行日](条文补录002.lean#L212) |
| [江苏省奖励和保护见义勇为人员条例](原文/江苏省奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9) | 50 | [第 7 条 · 加强工作](条文补录1701.lean#L480) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1398) · [第 9 条 · 义务](行为规范005.lean#L792) · [第 10 条 · 任一情形](条文补录002.lean#L225) · [第 11 条 · 分句条件义务](条文补录601.lean#L1730) · [第 13 条 · 期限余量](数值规则.lean#L855) · [第 16 条 · 及时办理](条文补录1201.lean#L1352) · [第 23 条 · 义务](行为规范005.lean#L796) · [第 28 条 · 分句条件义务](条文补录601.lean#L1743) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1412) · [第 32 条 · 义务](行为规范005.lean#L800) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1426) · [第 38 条 · 条件义务](条文补录401.lean#L1510) · [第 40 条 · 义务](行为规范005.lean#L804) · [第 41 条 · 普遍禁止](条文补录701.lean#L1223) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 43 条 · 鼓励事项](条文补录1501.lean#L1440) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1222) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1235) |
| [江苏省妇女权益保障条例](原文/江苏省妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597) | 65 | [第 3 条 · 各级职责](条文补录701.lean#L1236) · [第 8 条 · 义务](行为规范005.lean#L811) · [第 10 条 · 比例下限](条文补录101.lean#L1268) · [第 13 条 · 鼓励事项](条文补录1501.lean#L1454) · [第 14 条 · 各级职责](条文补录701.lean#L1249) · [第 15 条 · 义务](行为规范005.lean#L815) · [第 16 条 · 分句条件义务](条文补录601.lean#L1756) · [第 17 条 · 分项禁止](条文补录301.lean#L1819) · [第 18 条 · 分项禁止](条文补录301.lean#L1839) · [第 19 条 · 条件许可行为](条文补录901.lean#L1143) · [第 20 条 · 并列义务](条文补录401.lean#L1523) · [第 21 条 · 义务](行为规范005.lean#L819) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 24 条 · 及时办理](条文补录1201.lean#L1365) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L1468) · [第 27 条 · 阶段义务](条文补录501.lean#L535) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L389) · [第 31 条 · 义务](行为规范005.lean#L823) · [第 32 条 · 义务](行为规范005.lean#L827) · [第 34 条 · 阶段义务](条文补录501.lean#L548) · [第 36 条 · 义务](行为规范005.lean#L831) · [第 37 条 · 并列两项任务](条文补录1101.lean#L936) · [第 39 条 · 义务](行为规范005.lean#L835) · [第 40 条 · 义务](行为规范005.lean#L839) · [第 41 条 · 各级职责](条文补录701.lean#L1262) · [第 42 条 · 条件义务](条文补录401.lean#L1536) · [第 46 条 · 开展活动](条文补录1701.lean#L493) · [第 47 条 · 普遍禁止](条文补录701.lean#L1275) · [第 48 条 · 条件义务](条文补录401.lean#L1549) · [第 50 条 · 条件权利行使](条文补录901.lean#L1156) · [第 51 条 · 纳入或列入事项](条文补录1601.lean#L597) · [第 52 条 · 及时办理](条文补录1201.lean#L1378) · [第 53 条 · 条件下的两项义务](条文补录601.lean#L1769) · [第 54 条 · 鼓励事项](条文补录1501.lean#L1482) · [第 55 条 · 分句条件义务](条文补录601.lean#L1782) · [第 56 条 · 条件许可行为](条文补录901.lean#L1169) · [第 58 条 · 义务](行为规范005.lean#L843) · [第 59 条 · 条件许可行为](条文补录901.lean#L1182) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L1248) · [第 65 条 · 施行日](条文补录002.lean#L243) |
| [江苏省学生体质健康促进条例](原文/江苏省学生体质健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a) | 44 | [第 3 条 · 义务](行为规范005.lean#L850) · [第 4 条 · 职责分工事项](条文补录801.lean#L761) · [第 6 条 · 义务](行为规范005.lean#L854) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1496) · [第 8 条 · 义务](行为规范005.lean#L858) · [第 9 条 · 义务](行为规范005.lean#L862) · [第 12 条 · 义务](行为规范005.lean#L866) · [第 13 条 · 义务](行为规范005.lean#L870) · [第 16 条 · 义务](行为规范005.lean#L874) · [第 17 条 · 义务](行为规范005.lean#L878) · [第 18 条 · 义务](行为规范005.lean#L882) · [第 20 条 · 义务](行为规范005.lean#L886) · [第 21 条 · 义务](行为规范005.lean#L890) · [第 23 条 · 义务](行为规范005.lean#L894) · [第 25 条 · 义务](行为规范005.lean#L898) · [第 26 条 · 义务](行为规范005.lean#L902) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L1795) · [第 28 条 · 并列两项任务](条文补录1101.lean#L949) · [第 29 条 · 义务](行为规范005.lean#L906) · [第 30 条 · 义务](行为规范005.lean#L910) · [第 31 条 · 义务](行为规范005.lean#L914) · [第 32 条 · 义务](行为规范005.lean#L918) · [第 33 条 · 义务](行为规范005.lean#L922) · [第 34 条 · 义务](行为规范005.lean#L926) · [第 36 条 · 义务](行为规范005.lean#L930) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L1385) · [第 40 条 · 义务](行为规范005.lean#L934) · [第 43 条 · 任一情形](条文补录002.lean#L256) |
| [江苏省安全生产条例](原文/江苏省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8) | 77 | [第 5 条 · 加强工作](条文补录1701.lean#L506) · [第 7 条 · 县级以上职责](条文补录701.lean#L1288) · [第 8 条 · 各级职责](条文补录701.lean#L1301) · [第 10 条 · 鼓励事项](条文补录1501.lean#L1510) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L610) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L623) · [第 15 条 · 分项义务](条文补录301.lean#L1859) · [第 17 条 · 分项义务](条文补录301.lean#L1879) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L1391) · [第 22 条 · 分句条件义务](条文补录601.lean#L1808) · [第 25 条 · 义务](行为规范005.lean#L941) · [第 26 条 · 制定文件](条文补录1601.lean#L636) · [第 27 条 · 义务](行为规范005.lean#L945) · [第 28 条 · 义务](行为规范005.lean#L949) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L1821) · [第 31 条 · 鼓励事项](条文补录1501.lean#L1524) · [第 32 条 · 义务](行为规范005.lean#L953) · [第 33 条 · 义务](行为规范005.lean#L957) · [第 34 条 · 分句条件义务](条文补录602.lean#L14) · [第 36 条 · 义务](行为规范005.lean#L961) · [第 41 条 · 义务](行为规范005.lean#L965) · [第 43 条 · 义务](行为规范005.lean#L969) · [第 44 条 · 乡镇和街道职责](条文补录701.lean#L1314) · [第 47 条 · 义务](行为规范005.lean#L973) · [第 48 条 · 义务](行为规范005.lean#L977) · [第 49 条 · 义务](行为规范005.lean#L981) · [第 51 条 · 义务](行为规范005.lean#L985) · [第 52 条 · 义务](行为规范005.lean#L989) · [第 53 条 · 县级以上职责](条文补录701.lean#L1327) · [第 54 条 · 义务](行为规范005.lean#L993) · [第 55 条 · 义务](行为规范005.lean#L997) · [第 56 条 · 义务](行为规范005.lean#L1001) · [第 59 条 · 义务](行为规范005.lean#L1005) · [第 60 条 · 制定文件](条文补录1601.lean#L649) · [第 61 条 · 义务](行为规范005.lean#L1009) · [第 62 条 · 义务](行为规范005.lean#L1013) · [第 63 条 · 依指定依据办理](条文补录1201.lean#L1404) · [第 64 条 · 义务](行为规范005.lean#L1017) · [第 65 条 · 义务](行为规范005.lean#L1021) · [第 66 条 · 法律法规转致](条文补录1001.lean#L1261) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L1274) · [第 68 条 · 罚款区间](数值规则.lean#L870) · [第 69 条 · 罚款区间](条文补录002.lean#L273) · [第 70 条 · 罚款区间](条文补录002.lean#L286) · [第 71 条 · 罚款区间](条文补录002.lean#L299) · [第 72 条 · 罚款区间](条文补录002.lean#L312) · [第 73 条 · 罚款区间](条文补录002.lean#L325) · [第 74 条 · 罚款区间](条文补录002.lean#L342) |
| [江苏省宗教事务条例](原文/江苏省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796) | 70 | [第 2 条 · 两项禁止](条文补录602.lean#L27) · [第 6 条 · 义务](行为规范005.lean#L1028) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L1417) · [第 8 条 · 义务](行为规范005.lean#L1032) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 10 条 · 义务](行为规范005.lean#L1036) · [第 11 条 · 义务](行为规范005.lean#L1040) · [第 12 条 · 期限余量](数值规则.lean#L883) · [第 13 条 · 义务](行为规范005.lean#L1044) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L1430) · [第 17 条 · 数量上限](条文补录101.lean#L1284) · [第 18 条 · 日数余量](条文补录002.lean#L355) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L675) · [第 21 条 · 立即办理](条文补录1201.lean#L1443) · [第 22 条 · 阶段义务](条文补录501.lean#L561) · [第 24 条 · 条件义务](条文补录401.lean#L1562) · [第 26 条 · 数量下限](条文补录101.lean#L1296) · [第 27 条 · 分句条件义务](条文补录602.lean#L40) · [第 31 条 · 日数余量](条文补录002.lean#L378) · [第 32 条 · 任一情形](条文补录002.lean#L393) · [第 35 条 · 两项禁止](条文补录602.lean#L53) · [第 37 条 · 普遍禁止](条文补录701.lean#L1340) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L1456) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 41 条 · 条件义务](条文补录401.lean#L1575) · [第 42 条 · 并列义务](条文补录401.lean#L1588) · [第 46 条 · 义务](行为规范005.lean#L1048) · [第 49 条 · 禁止](行为规范005.lean#L1052) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 51 条 · 依指定依据办理](条文补录1201.lean#L1469) · [第 56 条 · 义务](行为规范005.lean#L1056) · [第 57 条 · 义务](行为规范005.lean#L1060) · [第 58 条 · 义务](行为规范005.lean#L1064) · [第 59 条 · 分项义务](条文补录301.lean#L1898) · [第 61 条 · 义务](行为规范005.lean#L1068) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L1287) · [第 65 条 · 罚款区间](条文补录002.lean#L409) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L1300) |
| [江苏省实施《中华人民共和国义务教育法》办法](原文/江苏省实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc) | 55 | [第 2 条 · 地域和事项](条文补录301.lean#L1920) · [第 3 条 · 各级职责](条文补录701.lean#L1353) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L1366) · [第 6 条 · 义务](行为规范001.lean#L830) · [第 7 条 · 义务](行为规范001.lean#L834) · [第 8 条 · 年满周岁](条文补录101.lean#L1313) · [第 9 条 · 义务](行为规范001.lean#L838) · [第 12 条 · 两项禁止](条文补录602.lean#L66) · [第 13 条 · 条件义务](条文补录401.lean#L1601) · [第 14 条 · 义务](行为规范001.lean#L842) · [第 15 条 · 义务](行为规范001.lean#L846) · [第 16 条 · 条件禁止](条文补录401.lean#L1614) · [第 17 条 · 义务](行为规范001.lean#L850) · [第 18 条 · 义务](行为规范001.lean#L854) · [第 19 条 · 义务](行为规范001.lean#L858) · [第 20 条 · 义务](行为规范001.lean#L862) · [第 23 条 · 义务](行为规范001.lean#L866) · [第 24 条 · 义务](行为规范001.lean#L870) · [第 25 条 · 义务](行为规范001.lean#L874) · [第 26 条 · 分句条件义务](条文补录602.lean#L79) · [第 27 条 · 义务与禁止](条文补录602.lean#L92) · [第 28 条 · 义务](行为规范001.lean#L878) · [第 29 条 · 县级以上职责](条文补录701.lean#L1379) · [第 30 条 · 并列两项任务](条文补录1101.lean#L962) · [第 32 条 · 两项禁止](条文补录602.lean#L105) · [第 33 条 · 普遍禁止](条文补录701.lean#L1392) · [第 34 条 · 义务](行为规范001.lean#L882) · [第 36 条 · 义务](行为规范001.lean#L886) · [第 37 条 · 普遍禁止](条文补录701.lean#L1405) · [第 39 条 · 县级以上职责](条文补录701.lean#L1418) · [第 42 条 · 义务](行为规范001.lean#L890) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1399) · [第 45 条 · 两项禁止](条文补录602.lean#L118) · [第 49 条 · 条件许可行为](条文补录901.lean#L1195) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L1313) |
| [江苏省实施《中华人民共和国人民防空法》办法](原文/江苏省实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4) | 39 | [第 2 条 · 县级以上职责](条文补录701.lean#L1431) · [第 7 条 · 县级以上职责](条文补录701.lean#L1444) · [第 8 条 · 义务](行为规范005.lean#L1075) · [第 9 条 · 并列义务](条文补录401.lean#L1627) · [第 13 条 · 期限余量](数值规则.lean#L897) · [第 16 条 · 义务](行为规范005.lean#L1079) · [第 19 条 · 义务](行为规范005.lean#L1083) · [第 20 条 · 逐年办理](条文补录1201.lean#L1482) · [第 24 条 · 义务](行为规范005.lean#L1087) · [第 28 条 · 义务](行为规范005.lean#L1091) · [第 30 条 · 条件义务](条文补录401.lean#L1640) · [第 32 条 · 义务](行为规范005.lean#L1095) · [第 33 条 · 条件下的两项义务](条文补录602.lean#L131) · [第 37 条 · 条件许可行为](条文补录901.lean#L1208) · [第 38 条 · 主体许可行为](条文补录901.lean#L1221) |
| [江苏省实施《中华人民共和国传染病防治法》办法](原文/江苏省实施《中华人民共和国传染病防治法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3) | 45 | [第 7 条 · 并列义务](条文补录401.lean#L1653) · [第 8 条 · 义务](行为规范005.lean#L1102) · [第 9 条 · 义务](行为规范005.lean#L1106) · [第 14 条 · 条件禁止](条文补录401.lean#L1666) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 20 条 · 义务](行为规范005.lean#L1110) · [第 22 条 · 阶段义务](条文补录501.lean#L574) · [第 30 条 · 须事先办理手续](条文补录1301.lean#L897) · [第 38 条 · 罚款区间](条文补录002.lean#L422) · [第 39 条 · 罚款区间](数值规则.lean#L913) · [第 41 条 · 罚款区间](条文补录002.lean#L436) · [第 44 条 · 罚款区间](条文补录002.lean#L453) |
| [江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19) | 50 | [第 6 条 · 并列三项任务](条文补录1101.lean#L975) · [第 8 条 · 义务](行为规范001.lean#L897) · [第 11 条 · 条件许可行为](条文补录901.lean#L1234) · [第 14 条 · 条件权利行使](条文补录901.lean#L1247) · [第 15 条 · 条件权利行使](条文补录901.lean#L1260) · [第 16 条 · 条件权利行使](条文补录901.lean#L1273) · [第 18 条 · 条件权利行使](条文补录901.lean#L1286) · [第 20 条 · 主体许可行为](条文补录901.lean#L1299) · [第 21 条 · 数量下限](条文补录101.lean#L1327) · [第 22 条 · 主体许可行为](条文补录901.lean#L1312) · [第 26 条 · 主体许可行为](条文补录901.lean#L1325) · [第 27 条 · 条件权利行使](条文补录901.lean#L1338) · [第 29 条 · 立即办理](条文补录1201.lean#L1495) · [第 34 条 · 健全或完善事项](条文补录1601.lean#L688) · [第 39 条 · 义务](行为规范001.lean#L901) · [第 42 条 · 条件下的两项义务](条文补录602.lean#L144) · [第 46 条 · 义务](行为规范001.lean#L905) · [第 48 条 · 及时办理](条文补录1201.lean#L1508) |
| [江苏省实施《中华人民共和国农业技术推广法》办法](原文/江苏省实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca) | 42 | [第 5 条 · 义务](行为规范006.lean#L12) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 14 条 · 义务](行为规范006.lean#L16) · [第 15 条 · 分项义务](条文补录301.lean#L1936) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1413) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L1427) · [第 19 条 · 义务](行为规范006.lean#L20) · [第 22 条 · 义务](行为规范006.lean#L24) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1441) · [第 27 条 · 县级以上职责](条文补录701.lean#L1457) · [第 28 条 · 义务](行为规范006.lean#L28) · [第 30 条 · 义务](行为规范006.lean#L32) · [第 32 条 · 禁止](行为规范006.lean#L36) · [第 34 条 · 并列三项任务](条文补录1101.lean#L988) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L1538) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1326) · [第 42 条 · 施行日](条文补录002.lean#L466) |
| [江苏省实施《中华人民共和国反不正当竞争法》办法](原文/江苏省实施《中华人民共和国反不正当竞争法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b) | 34 | [第 3 条 · 义务](行为规范006.lean#L43) · [第 4 条 · 直接负责事项](条文补录801.lean#L776) · [第 10 条 · 禁止](行为规范006.lean#L47) · [第 11 条 · 普遍禁止](条文补录701.lean#L1470) · [第 17 条 · 如实提供](条文补录1201.lean#L1521) · [第 18 条 · 日数余量](条文补录002.lean#L479) · [第 19 条 · 义务](行为规范006.lean#L51) · [第 21 条 · 倍数罚款](条文补录101.lean#L1341) · [第 22 条 · 倍数罚款](条文补录101.lean#L1356) · [第 23 条 · 倍数罚款](条文补录101.lean#L1370) · [第 24 条 · 罚款区间](条文补录002.lean#L492) · [第 25 条 · 罚款区间](条文补录002.lean#L505) · [第 26 条 · 罚款区间](数值规则.lean#L927) · [第 27 条 · 倍数罚款](条文补录101.lean#L1384) · [第 28 条 · 条件义务](条文补录401.lean#L1679) · [第 32 条 · 条件许可行为](条文补录901.lean#L1351) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L1339) |
| [江苏省实施《中华人民共和国国家通用语言文字法》办法](原文/江苏省实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d) | 23 | [第 3 条 · 各级职责](条文补录701.lean#L1483) · [第 4 条 · 义务](行为规范006.lean#L58) · [第 5 条 · 义务](行为规范006.lean#L62) · [第 6 条 · 标准规范核对](条文补录1401.lean#L754) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L701) · [第 9 条 · 标准规范核对](条文补录1401.lean#L767) · [第 11 条 · 年满周岁](条文补录101.lean#L1398) · [第 14 条 · 分项义务](条文补录302.lean#L14) · [第 17 条 · 及时办理](条文补录1201.lean#L1534) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L1547) · [第 20 条 · 法律法规转致](条文补录1001.lean#L1352) · [第 21 条 · 分句条件义务](条文补录602.lean#L157) · [第 23 条 · 施行日](条文补录002.lean#L518) |
| [江苏省实施《中华人民共和国工会法》办法](原文/江苏省实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94) | 45 | [第 4 条 · 县级以上职责](条文补录701.lean#L1496) · [第 7 条 · 主体许可行为](条文补录901.lean#L1364) · [第 10 条 · 分句条件义务](条文补录602.lean#L170) · [第 13 条 · 并列义务](条文补录401.lean#L1692) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L714) · [第 20 条 · 期限余量](数值规则.lean#L940) · [第 22 条 · 并列两项任务](条文补录1101.lean#L1001) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L1560) · [第 26 条 · 阶段义务](条文补录501.lean#L587) · [第 27 条 · 义务](行为规范006.lean#L69) · [第 30 条 · 数量上限](条文补录101.lean#L1414) · [第 34 条 · 分句条件义务](条文补录602.lean#L183) · [第 35 条 · 条件义务](条文补录401.lean#L1705) · [第 39 条 · 任一情形](条文补录002.lean#L531) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1365) |
| [江苏省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/江苏省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3) | 28 | [第 2 条 · 义务](行为规范001.lean#L912) · [第 6 条 · 各级职责](条文补录701.lean#L1509) · [第 16 条 · 条件下的两项禁止](条文补录602.lean#L196) · [第 19 条 · 阶段禁止](条文补录501.lean#L600) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L923) · [第 26 条 · 条件义务](条文补录401.lean#L1718) |
| [江苏省实施《中华人民共和国教师法》办法](原文/江苏省实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7) | 40 | [第 3 条 · 义务](行为规范001.lean#L919) · [第 5 条 · 义务](行为规范001.lean#L923) · [第 6 条 · 义务](行为规范001.lean#L927) · [第 9 条 · 禁止](行为规范001.lean#L931) · [第 10 条 · 阶段义务](条文补录501.lean#L613) · [第 12 条 · 县级以上职责](条文补录701.lean#L1522) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L402) · [第 14 条 · 数量下限](条文补录101.lean#L1427) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L626) · [第 16 条 · 义务](行为规范001.lean#L935) · [第 17 条 · 制定文件](条文补录1601.lean#L727) · [第 22 条 · 义务](行为规范001.lean#L939) · [第 28 条 · 义务](行为规范001.lean#L943) · [第 31 条 · 义务](行为规范001.lean#L947) |
| [江苏省实施《中华人民共和国村民委员会组织法》办法](原文/江苏省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac) | 40 | [第 8 条 · 义务](行为规范006.lean#L76) · [第 10 条 · 义务](行为规范006.lean#L80) · [第 15 条 · 比例下限](条文补录101.lean#L1439) · [第 16 条 · 义务](行为规范006.lean#L84) · [第 17 条 · 过半数](条文补录101.lean#L1454) · [第 19 条 · 年满周岁](条文补录101.lean#L1469) · [第 20 条 · 期限余量](数值规则.lean#L954) · [第 21 条 · 分项义务](条文补录302.lean#L33) · [第 22 条 · 年满周岁](条文补录101.lean#L1481) · [第 23 条 · 及时办理](条文补录1201.lean#L1573) · [第 24 条 · 分句条件义务](条文补录602.lean#L209) · [第 25 条 · 义务](行为规范006.lean#L88) · [第 26 条 · 并列义务](条文补录401.lean#L1731) · [第 27 条 · 条件义务](条文补录401.lean#L1744) · [第 31 条 · 普遍禁止](条文补录701.lean#L1535) · [第 32 条 · 义务](行为规范006.lean#L92) · [第 33 条 · 各级职责](条文补录701.lean#L1548) · [第 34 条 · 县级以上职责](条文补录701.lean#L1561) |
| [江苏省实施《中华人民共和国森林法》办法](原文/江苏省实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832) | 39 | [第 4 条 · 并列两项任务](条文补录1101.lean#L1014) · [第 5 条 · 各级职责](条文补录701.lean#L1574) · [第 6 条 · 义务](行为规范006.lean#L99) · [第 8 条 · 义务](行为规范006.lean#L103) · [第 12 条 · 期限余量](数值规则.lean#L968) · [第 13 条 · 义务](行为规范006.lean#L107) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L1586) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 21 条 · 条件禁止](条文补录401.lean#L1757) · [第 22 条 · 阶段义务](条文补录501.lean#L639) · [第 23 条 · 条件义务](条文补录401.lean#L1770) · [第 26 条 · 各级职责](条文补录701.lean#L1587) · [第 28 条 · 分句条件禁止](条文补录602.lean#L222) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 31 条 · 义务](行为规范006.lean#L111) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 33 条 · 日数余量](条文补录002.lean#L548) · [第 34 条 · 法律法规转致](条文补录1001.lean#L1378) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L1391) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1404) |
| [江苏省实施《中华人民共和国母婴保健法》办法](原文/江苏省实施《中华人民共和国母婴保健法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679) | 47 | [第 2 条 · 地域和事项](条文补录302.lean#L53) · [第 4 条 · 义务](行为规范006.lean#L118) · [第 5 条 · 职责分工事项](条文补录801.lean#L791) · [第 6 条 · 任一情形](条文补录002.lean#L566) · [第 7 条 · 各级职责](条文补录701.lean#L1600) · [第 12 条 · 义务](行为规范006.lean#L122) · [第 13 条 · 义务](行为规范006.lean#L126) · [第 15 条 · 义务](行为规范006.lean#L130) · [第 16 条 · 义务](行为规范006.lean#L134) · [第 21 条 · 义务](行为规范006.lean#L138) · [第 22 条 · 义务](行为规范006.lean#L142) · [第 23 条 · 义务](行为规范006.lean#L146) · [第 24 条 · 义务](行为规范006.lean#L150) · [第 25 条 · 义务](行为规范006.lean#L154) · [第 28 条 · 未满周岁](条文补录101.lean#L1493) · [第 29 条 · 义务](行为规范006.lean#L158) · [第 30 条 · 义务](行为规范006.lean#L162) · [第 34 条 · 义务](行为规范006.lean#L166) · [第 35 条 · 义务](行为规范006.lean#L170) · [第 36 条 · 义务](行为规范006.lean#L174) · [第 41 条 · 罚款区间](数值规则.lean#L984) · [第 42 条 · 罚款上限](条文补录101.lean#L1505) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1417) |
| [江苏省实施《中华人民共和国集会游行示威法》办法](原文/江苏省实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40) | 28 | [第 7 条 · 禁止](行为规范006.lean#L181) · [第 9 条 · 分句条件义务](条文补录602.lean#L235) · [第 10 条 · 立即办理](条文补录1201.lean#L1599) · [第 12 条 · 任一情形](条文补录002.lean#L582) · [第 13 条 · 任一情形](条文补录002.lean#L602) · [第 14 条 · 条件许可行为](条文补录901.lean#L1377) · [第 15 条 · 条件许可行为](条文补录901.lean#L1390) · [第 17 条 · 任一情形](条文补录002.lean#L619) · [第 21 条 · 任一情形](条文补录002.lean#L636) · [第 26 条 · 须事先取得批准](条文补录1301.lean#L949) |
| [江苏省家庭农场促进条例](原文/江苏省家庭农场促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea) | 40 | [第 2 条 · 地域和事项](条文补录302.lean#L69) · [第 3 条 · 义务](行为规范006.lean#L188) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1040) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1552) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1566) · [第 8 条 · 义务](行为规范006.lean#L192) · [第 10 条 · 义务](行为规范006.lean#L196) · [第 11 条 · 义务](行为规范006.lean#L200) · [第 12 条 · 义务](行为规范006.lean#L204) · [第 14 条 · 义务](行为规范006.lean#L208) · [第 15 条 · 义务](行为规范006.lean#L212) · [第 16 条 · 义务](行为规范006.lean#L216) · [第 17 条 · 义务](行为规范006.lean#L220) · [第 18 条 · 义务](行为规范006.lean#L224) · [第 19 条 · 义务](行为规范006.lean#L228) · [第 20 条 · 义务](行为规范006.lean#L232) · [第 21 条 · 义务](行为规范006.lean#L236) · [第 22 条 · 鼓励事项](条文补录1501.lean#L1580) · [第 23 条 · 鼓励事项](条文补录1501.lean#L1594) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1455) · [第 25 条 · 义务](行为规范006.lean#L240) · [第 26 条 · 并列两项任务](条文补录1101.lean#L1053) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1608) · [第 29 条 · 义务](行为规范006.lean#L244) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1622) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1469) · [第 33 条 · 义务](行为规范006.lean#L248) · [第 34 条 · 义务](行为规范006.lean#L252) · [第 35 条 · 义务](行为规范006.lean#L256) · [第 36 条 · 义务](行为规范006.lean#L260) · [第 37 条 · 阶段义务](条文补录501.lean#L652) · [第 38 条 · 分项禁止](条文补录302.lean#L86) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1430) · [第 40 条 · 施行日](条文补录002.lean#L653) |
| [江苏省家庭教育促进条例](原文/江苏省家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5) | 48 | [第 2 条 · 地域和事项](条文补录302.lean#L108) · [第 5 条 · 义务](行为规范001.lean#L954) · [第 6 条 · 直接负责事项](条文补录801.lean#L806) · [第 13 条 · 分项义务](条文补录302.lean#L124) · [第 16 条 · 县级以上职责](条文补录701.lean#L1613) · [第 17 条 · 义务](行为规范001.lean#L958) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L1636) · [第 19 条 · 义务](行为规范001.lean#L962) · [第 20 条 · 义务](行为规范001.lean#L966) · [第 21 条 · 分项义务](条文补录302.lean#L144) · [第 22 条 · 义务](行为规范001.lean#L970) · [第 23 条 · 义务](行为规范001.lean#L974) · [第 24 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L1626) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 31 条 · 及时办理](条文补录1201.lean#L1612) · [第 32 条 · 及时办理](条文补录1201.lean#L1625) · [第 33 条 · 鼓励事项](条文补录1501.lean#L1650) · [第 34 条 · 义务](行为规范001.lean#L978) · [第 35 条 · 义务](行为规范001.lean#L982) · [第 37 条 · 义务](行为规范001.lean#L986) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1664) · [第 40 条 · 鼓励事项](条文补录1501.lean#L1678) · [第 42 条 · 及时办理](条文补录1201.lean#L1638) · [第 44 条 · 条件许可行为](条文补录901.lean#L1403) |
| [江苏省对台经济文化交流合作促进条例](原文/江苏省对台经济文化交流合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a) | 45 | [第 5 条 · 义务](行为规范001.lean#L993) · [第 7 条 · 支持事项](条文补录1501.lean#L1692) · [第 12 条 · 鼓励事项](条文补录1501.lean#L1706) · [第 14 条 · 鼓励事项](条文补录1501.lean#L1720) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1734) · [第 17 条 · 鼓励事项](条文补录1501.lean#L1748) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1483) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L1497) · [第 21 条 · 主体许可行为](条文补录901.lean#L1416) · [第 22 条 · 主体许可行为](条文补录901.lean#L1429) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1511) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1525) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1539) · [第 26 条 · 主体许可行为](条文补录901.lean#L1442) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1553) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1762) · [第 29 条 · 支持事项](条文补录1501.lean#L1776) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1567) · [第 31 条 · 支持事项](条文补录1501.lean#L1790) · [第 32 条 · 支持事项](条文补录1501.lean#L1804) · [第 33 条 · 鼓励事项](条文补录1501.lean#L1818) · [第 34 条 · 主体许可行为](条文补录901.lean#L1455) · [第 37 条 · 条件许可行为](条文补录901.lean#L1468) · [第 38 条 · 支持事项](条文补录1501.lean#L1832) · [第 39 条 · 鼓励事项](条文补录1501.lean#L1846) |
| [江苏省就业促进条例](原文/江苏省就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9) | 90 | [第 2 条 · 地域和事项](条文补录302.lean#L163) · [第 4 条 · 鼓励事项](条文补录1501.lean#L1860) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 6 条 · 义务](行为规范006.lean#L267) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L1639) · [第 9 条 · 义务](行为规范006.lean#L271) · [第 10 条 · 义务](行为规范006.lean#L275) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L1581) · [第 13 条 · 县级以上职责](条文补录701.lean#L1652) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1595) · [第 15 条 · 义务](行为规范006.lean#L279) · [第 18 条 · 义务](行为规范006.lean#L283) · [第 19 条 · 义务](行为规范006.lean#L287) · [第 21 条 · 义务](行为规范006.lean#L291) · [第 22 条 · 义务](行为规范006.lean#L295) · [第 23 条 · 义务](行为规范006.lean#L299) · [第 24 条 · 义务](行为规范006.lean#L303) · [第 25 条 · 义务](行为规范006.lean#L307) · [第 26 条 · 义务](行为规范006.lean#L311) · [第 27 条 · 义务](行为规范006.lean#L315) · [第 28 条 · 义务](行为规范006.lean#L319) · [第 29 条 · 义务](行为规范006.lean#L323) · [第 30 条 · 义务](行为规范006.lean#L327) · [第 31 条 · 义务](行为规范006.lean#L331) · [第 33 条 · 义务](行为规范006.lean#L335) · [第 34 条 · 义务](行为规范006.lean#L339) · [第 35 条 · 义务](行为规范006.lean#L343) · [第 36 条 · 依指定依据办理](条文补录1201.lean#L1651) · [第 37 条 · 义务](行为规范006.lean#L347) · [第 38 条 · 义务](行为规范006.lean#L351) · [第 39 条 · 义务](行为规范006.lean#L355) · [第 40 条 · 义务](行为规范006.lean#L359) · [第 41 条 · 义务](行为规范006.lean#L363) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 50 条 · 义务](行为规范006.lean#L367) · [第 51 条 · 义务](行为规范006.lean#L371) · [第 53 条 · 义务](行为规范006.lean#L375) · [第 54 条 · 主体许可行为](条文补录901.lean#L1481) · [第 55 条 · 禁止行为](条文补录002.lean#L666) · [第 56 条 · 义务](行为规范006.lean#L379) · [第 57 条 · 县级以上职责](条文补录701.lean#L1665) · [第 58 条 · 义务](行为规范006.lean#L383) · [第 59 条 · 县级以上职责](条文补录701.lean#L1678) · [第 60 条 · 义务](行为规范006.lean#L387) · [第 61 条 · 义务](行为规范006.lean#L391) · [第 62 条 · 义务](行为规范006.lean#L395) · [第 64 条 · 义务](行为规范006.lean#L399) · [第 65 条 · 义务](行为规范006.lean#L403) · [第 66 条 · 建立与健全事项](条文补录1601.lean#L740) · [第 67 条 · 政策表述与事项](条文补录1901.lean#L1609) · [第 68 条 · 县级以上职责](条文补录701.lean#L1691) · [第 69 条 · 义务](行为规范006.lean#L407) · [第 70 条 · 义务](行为规范006.lean#L411) · [第 71 条 · 义务](行为规范006.lean#L415) · [第 73 条 · 义务](行为规范006.lean#L419) · [第 74 条 · 义务](行为规范006.lean#L423) · [第 75 条 · 义务](行为规范006.lean#L427) · [第 77 条 · 分句条件义务](条文补录602.lean#L248) · [第 78 条 · 义务](行为规范006.lean#L431) · [第 79 条 · 义务](行为规范006.lean#L435) · [第 80 条 · 义务](行为规范006.lean#L439) · [第 81 条 · 县级以上职责](条文补录701.lean#L1704) · [第 82 条 · 义务](行为规范006.lean#L443) · [第 83 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 85 条 · 刑事责任分支](条文补录1001.lean#L1443) · [第 87 条 · 罚款区间](条文补录002.lean#L685) · [第 88 条 · 罚款区间](数值规则.lean#L997) · [第 89 条 · 刑事责任分支](条文补录1001.lean#L1456) |
| [江苏省工会劳动法律监督条例](原文/江苏省工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108) | 33 | [第 5 条 · 义务](行为规范006.lean#L450) · [第 8 条 · 条件许可行为](条文补录901.lean#L1494) · [第 9 条 · 分项义务](条文补录302.lean#L179) · [第 10 条 · 分项义务](条文补录302.lean#L199) · [第 12 条 · 义务](行为规范006.lean#L454) · [第 17 条 · 分句条件义务](条文补录602.lean#L261) · [第 20 条 · 工作日数余量](条文补录002.lean#L698) · [第 23 条 · 工作日数余量](条文补录002.lean#L712) · [第 24 条 · 阶段义务](条文补录501.lean#L665) · [第 25 条 · 义务](行为规范006.lean#L458) · [第 28 条 · 罚款区间](数值规则.lean#L1010) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L1469) |
| [江苏省工资支付条例](原文/江苏省工资支付条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a) | 65 | [第 2 条 · 规定要求核对](条文补录1401.lean#L780) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L766) · [第 7 条 · 分项义务](条文补录302.lean#L219) · [第 13 条 · 义务](行为规范006.lean#L465) · [第 17 条 · 义务](行为规范006.lean#L469) · [第 18 条 · 义务](行为规范006.lean#L473) · [第 19 条 · 工作日数余量](条文补录002.lean#L726) · [第 20 条 · 数量上限](条文补录101.lean#L1521) · [第 26 条 · 任一情形](条文补录002.lean#L740) · [第 29 条 · 阶段义务](条文补录501.lean#L678) · [第 31 条 · 分句条件义务](条文补录602.lean#L274) · [第 36 条 · 期限余量](数值规则.lean#L1026) · [第 39 条 · 日数余量](条文补录002.lean#L756) · [第 40 条 · 条件义务](条文补录401.lean#L1783) · [第 43 条 · 义务](行为规范006.lean#L477) · [第 44 条 · 日数余量](条文补录002.lean#L770) · [第 45 条 · 并列两项任务](条文补录1101.lean#L1079) · [第 46 条 · 义务](行为规范006.lean#L481) · [第 48 条 · 及时办理](条文补录1201.lean#L1664) · [第 49 条 · 任一情形](条文补录002.lean#L784) · [第 52 条 · 分句条件义务](条文补录602.lean#L287) · [第 54 条 · 罚款区间](条文补录002.lean#L803) · [第 55 条 · 条件许可行为](条文补录901.lean#L1507) · [第 56 条 · 罚款区间](条文补录002.lean#L817) · [第 57 条 · 罚款区间](条文补录002.lean#L830) · [第 58 条 · 罚款区间](条文补录002.lean#L843) · [第 59 条 · 任一情形](条文补录002.lean#L856) · [第 64 条 · 条件义务](条文补录401.lean#L1796) |
| [江苏省广告条例](原文/江苏省广告条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63) | 62 | [第 3 条 · 义务](行为规范006.lean#L488) · [第 4 条 · 职责分工事项](条文补录801.lean#L821) · [第 8 条 · 规定要求核对](条文补录1401.lean#L793) · [第 9 条 · 规定要求核对](条文补录1401.lean#L806) · [第 11 条 · 任一情形](条文补录002.lean#L873) · [第 16 条 · 规定要求核对](条文补录1401.lean#L819) · [第 18 条 · 分项义务](条文补录302.lean#L260) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L792) · [第 25 条 · 条件义务](条文补录401.lean#L1809) · [第 26 条 · 条件下的两项义务](条文补录602.lean#L313) · [第 28 条 · 义务](行为规范006.lean#L492) · [第 29 条 · 任一情形](条文补录002.lean#L894) · [第 30 条 · 条件禁止](条文补录401.lean#L1822) · [第 31 条 · 及时办理](条文补录1201.lean#L1677) · [第 32 条 · 义务](行为规范006.lean#L496) · [第 33 条 · 义务](行为规范006.lean#L500) · [第 34 条 · 主体许可行为](条文补录901.lean#L1533) · [第 35 条 · 主体许可行为](条文补录901.lean#L1546) · [第 37 条 · 义务](行为规范006.lean#L504) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1874) · [第 40 条 · 条件义务](条文补录402.lean#L15) · [第 42 条 · 分项义务](条文补录302.lean#L281) · [第 43 条 · 分项义务](条文补录302.lean#L301) · [第 44 条 · 工作日数余量](条文补录002.lean#L915) · [第 46 条 · 工作日数余量](条文补录002.lean#L929) · [第 47 条 · 阶段义务](条文补录501.lean#L691) · [第 49 条 · 义务](行为规范006.lean#L508) · [第 50 条 · 建立或设立事项](条文补录1601.lean#L805) · [第 51 条 · 条件义务](条文补录402.lean#L28) · [第 56 条 · 罚款区间](数值规则.lean#L1039) · [第 57 条 · 罚款区间](条文补录002.lean#L944) · [第 58 条 · 罚款区间](条文补录002.lean#L957) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L1482) |
| [江苏省广播电视管理条例](原文/江苏省广播电视管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7) | 54 | [第 2 条 · 地域和事项](条文补录302.lean#L319) · [第 3 条 · 义务](行为规范006.lean#L515) · [第 4 条 · 直接负责事项](条文补录801.lean#L836) · [第 5 条 · 义务](行为规范006.lean#L519) · [第 6 条 · 义务](行为规范006.lean#L523) · [第 9 条 · 规定要求核对](条文补录1401.lean#L832) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 13 条 · 义务](行为规范006.lean#L527) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L1690) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L704) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L1703) · [第 18 条 · 条件义务](条文补录402.lean#L41) · [第 20 条 · 条件义务](条文补录402.lean#L54) · [第 21 条 · 义务](行为规范006.lean#L531) · [第 22 条 · 禁止](行为规范006.lean#L535) · [第 25 条 · 日数余量](条文补录002.lean#L970) · [第 26 条 · 义务](行为规范006.lean#L539) · [第 27 条 · 数量下限](条文补录101.lean#L1536) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1092) · [第 33 条 · 立即办理](条文补录1201.lean#L1716) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L1729) · [第 37 条 · 直接负责事项](条文补录801.lean#L851) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L1742) · [第 39 条 · 义务](行为规范006.lean#L543) · [第 40 条 · 义务](行为规范006.lean#L547) · [第 41 条 · 义务](行为规范006.lean#L551) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L1495) · [第 43 条 · 罚款区间](数值规则.lean#L1052) · [第 44 条 · 罚款区间](条文补录002.lean#L984) · [第 45 条 · 罚款区间](条文补录002.lean#L997) · [第 46 条 · 罚款区间](条文补录002.lean#L1010) · [第 47 条 · 罚款区间](条文补录002.lean#L1023) · [第 48 条 · 罚款区间](条文补录002.lean#L1036) · [第 49 条 · 罚款区间](条文补录002.lean#L1050) · [第 50 条 · 罚款区间](条文补录002.lean#L1066) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L1508) |
| [江苏省建筑市场管理条例](原文/江苏省建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552) | 55 | [第 3 条 · 县级以上职责](条文补录701.lean#L1717) · [第 5 条 · 职责分工事项](条文补录801.lean#L866) · [第 6 条 · 两项禁止](条文补录602.lean#L326) · [第 8 条 · 分句条件义务](条文补录602.lean#L339) · [第 12 条 · 分项禁止](条文补录302.lean#L335) · [第 13 条 · 任一情形](条文补录002.lean#L1079) · [第 14 条 · 任一情形](条文补录002.lean#L1097) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L1755) · [第 17 条 · 阶段义务](条文补录501.lean#L717) · [第 20 条 · 阶段义务](条文补录501.lean#L730) · [第 21 条 · 分项禁止](条文补录302.lean#L362) · [第 22 条 · 义务与禁止](条文补录602.lean#L352) · [第 24 条 · 分项禁止](条文补录302.lean#L386) · [第 25 条 · 阶段禁止](条文补录501.lean#L743) · [第 28 条 · 分句条件义务](条文补录602.lean#L365) · [第 30 条 · 义务](行为规范006.lean#L558) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 38 条 · 义务](行为规范006.lean#L562) · [第 39 条 · 义务](行为规范006.lean#L566) · [第 40 条 · 义务](行为规范006.lean#L570) · [第 42 条 · 义务](行为规范006.lean#L574) · [第 44 条 · 禁止](行为规范006.lean#L578) · [第 45 条 · 义务](行为规范006.lean#L582) · [第 48 条 · 罚款区间](数值规则.lean#L1065) · [第 50 条 · 罚款区间](条文补录002.lean#L1116) · [第 52 条 · 罚款区间](条文补录002.lean#L1129) · [第 53 条 · 司法机关追究分支](条文补录1001.lean#L1521) · [第 54 条 · 条件许可行为](条文补录901.lean#L1559) |
| [江苏省开发区条例](原文/江苏省开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e) | 44 | [第 2 条 · 地域和事项](条文补录302.lean#L406) · [第 4 条 · 职责分工事项](条文补录801.lean#L881) · [第 5 条 · 规划方案核对](条文补录1401.lean#L845) · [第 6 条 · 义务](行为规范001.lean#L1000) · [第 7 条 · 义务](行为规范001.lean#L1004) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L1888) · [第 11 条 · 义务](行为规范001.lean#L1008) · [第 12 条 · 条件义务](条文补录402.lean#L67) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L818) · [第 16 条 · 鼓励事项](条文补录1501.lean#L1902) · [第 18 条 · 条件下的两项义务](条文补录602.lean#L378) · [第 19 条 · 义务](行为规范001.lean#L1012) · [第 21 条 · 义务](行为规范001.lean#L1016) · [第 22 条 · 支持事项](条文补录1501.lean#L1916) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1623) · [第 26 条 · 义务](行为规范001.lean#L1020) · [第 27 条 · 义务](行为规范001.lean#L1024) · [第 29 条 · 义务](行为规范001.lean#L1028) · [第 30 条 · 义务](行为规范001.lean#L1032) · [第 31 条 · 义务](行为规范001.lean#L1036) · [第 32 条 · 支持事项](条文补录1501.lean#L1930) · [第 33 条 · 并列两项任务](条文补录1101.lean#L1105) · [第 35 条 · 义务](行为规范001.lean#L1040) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1637) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1944) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L831) · [第 40 条 · 禁止](行为规范001.lean#L1044) · [第 41 条 · 义务](行为规范001.lean#L1048) · [第 42 条 · 禁止](行为规范001.lean#L1052) |
| [江苏省征兵工作条例](原文/江苏省征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306) | 34 | [第 4 条 · 义务](行为规范006.lean#L589) · [第 7 条 · 义务](行为规范006.lean#L593) · [第 9 条 · 年满周岁](条文补录101.lean#L1547) · [第 11 条 · 阶段义务](条文补录501.lean#L756) · [第 14 条 · 数量下限](条文补录101.lean#L1559) · [第 15 条 · 阶段义务](条文补录501.lean#L769) · [第 19 条 · 比例下限](条文补录101.lean#L1572) · [第 23 条 · 义务](行为规范006.lean#L597) · [第 24 条 · 义务](行为规范006.lean#L601) · [第 25 条 · 义务与禁止](条文补录602.lean#L391) · [第 26 条 · 义务](行为规范006.lean#L605) · [第 27 条 · 法律法规转致](条文补录1001.lean#L1534) · [第 28 条 · 罚款区间](数值规则.lean#L1078) · [第 29 条 · 罚款区间](条文补录002.lean#L1142) · [第 30 条 · 罚款区间](条文补录002.lean#L1156) · [第 31 条 · 罚款区间](条文补录002.lean#L1172) · [第 34 条 · 施行日](条文补录002.lean#L1190) |
| [江苏省循环经济促进条例](原文/江苏省循环经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99) | 61 | [第 4 条 · 县级以上职责](条文补录701.lean#L1730) · [第 6 条 · 义务](行为规范006.lean#L612) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 8 条 · 条件下的两项义务](条文补录602.lean#L404) · [第 10 条 · 义务](行为规范006.lean#L616) · [第 11 条 · 义务](行为规范006.lean#L620) · [第 13 条 · 义务](行为规范006.lean#L624) · [第 15 条 · 义务](行为规范006.lean#L628) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 18 条 · 义务](行为规范006.lean#L632) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1651) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1958) · [第 22 条 · 规划方案核对](条文补录1401.lean#L858) · [第 23 条 · 义务](行为规范006.lean#L636) · [第 24 条 · 义务](行为规范006.lean#L640) · [第 25 条 · 规定要求核对](条文补录1401.lean#L871) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 28 条 · 义务](行为规范006.lean#L644) · [第 29 条 · 义务](行为规范006.lean#L648) · [第 30 条 · 义务](行为规范006.lean#L652) · [第 31 条 · 鼓励事项](条文补录1502.lean#L12) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1118) · [第 33 条 · 义务](行为规范006.lean#L656) · [第 34 条 · 义务](行为规范006.lean#L660) · [第 35 条 · 分句条件义务](条文补录602.lean#L417) · [第 37 条 · 义务](行为规范006.lean#L664) · [第 38 条 · 义务](行为规范006.lean#L668) · [第 39 条 · 义务](行为规范006.lean#L672) · [第 40 条 · 鼓励事项](条文补录1502.lean#L26) · [第 41 条 · 条件义务](条文补录402.lean#L80) · [第 42 条 · 鼓励事项](条文补录1502.lean#L40) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L844) · [第 44 条 · 鼓励事项](条文补录1502.lean#L54) · [第 45 条 · 义务](行为规范006.lean#L676) · [第 46 条 · 义务](行为规范006.lean#L680) · [第 47 条 · 义务](行为规范006.lean#L684) · [第 48 条 · 义务](行为规范006.lean#L688) · [第 49 条 · 义务](行为规范006.lean#L692) · [第 50 条 · 支持事项](条文补录1502.lean#L68) · [第 51 条 · 条件义务](条文补录402.lean#L93) · [第 52 条 · 义务](行为规范006.lean#L696) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1547) · [第 58 条 · 罚款区间](条文补录002.lean#L1203) · [第 59 条 · 罚款区间](条文补录002.lean#L1216) · [第 60 条 · 罚款区间](数值规则.lean#L1091) |
| [江苏省志愿服务条例](原文/江苏省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c) | 55 | [第 5 条 · 义务](行为规范001.lean#L1059) · [第 6 条 · 义务](行为规范001.lean#L1063) · [第 9 条 · 鼓励与支持事项](条文补录1502.lean#L82) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 11 条 · 普遍禁止](条文补录701.lean#L1743) · [第 13 条 · 分项义务](条文补录302.lean#L423) · [第 14 条 · 主体许可行为](条文补录901.lean#L1572) · [第 15 条 · 分项义务](条文补录302.lean#L445) · [第 16 条 · 义务](行为规范001.lean#L1067) · [第 17 条 · 义务](行为规范001.lean#L1071) · [第 18 条 · 主体许可行为](条文补录901.lean#L1585) · [第 20 条 · 普遍禁止](条文补录701.lean#L1756) · [第 23 条 · 义务](行为规范001.lean#L1075) · [第 24 条 · 义务](行为规范001.lean#L1079) · [第 25 条 · 会同办理](条文补录1201.lean#L1768) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 27 条 · 及时办理](条文补录1201.lean#L1781) · [第 28 条 · 主体许可行为](条文补录901.lean#L1598) · [第 32 条 · 鼓励事项](条文补录1502.lean#L96) · [第 33 条 · 义务](行为规范001.lean#L1083) · [第 34 条 · 义务](行为规范001.lean#L1087) · [第 35 条 · 鼓励与支持事项](条文补录1502.lean#L110) · [第 36 条 · 主体许可行为](条文补录901.lean#L1611) · [第 37 条 · 阶段义务](条文补录501.lean#L782) · [第 39 条 · 主体许可行为](条文补录901.lean#L1624) · [第 40 条 · 鼓励事项](条文补录1502.lean#L124) · [第 41 条 · 鼓励事项](条文补录1502.lean#L138) · [第 42 条 · 分句条件义务](条文补录602.lean#L430) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L1560) · [第 51 条 · 义务](行为规范001.lean#L1091) · [第 54 条 · 许可条件与完整事项](条文补录2101.lean#L207) |
| [江苏省惩治生产销售假冒伪劣商品行为条例](原文/江苏省惩治生产销售假冒伪劣商品行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1) | 34 | [第 2 条 · 地域和事项](条文补录302.lean#L470) · [第 3 条 · 义务](行为规范006.lean#L703) · [第 6 条 · 任一情形](条文补录002.lean#L1230) · [第 7 条 · 任一情形](条文补录002.lean#L1254) · [第 8 条 · 任一情形](条文补录002.lean#L1272) · [第 12 条 · 普遍禁止](条文补录701.lean#L1769) · [第 13 条 · 日数余量](条文补录002.lean#L1292) · [第 14 条 · 条件义务](条文补录402.lean#L106) · [第 15 条 · 期限余量](数值规则.lean#L1104) · [第 16 条 · 日数余量](条文补录002.lean#L1305) · [第 17 条 · 分句条件义务](条文补录602.lean#L443) · [第 18 条 · 义务](行为规范006.lean#L707) · [第 20 条 · 罚款区间](条文补录002.lean#L1318) · [第 21 条 · 罚款区间](条文补录002.lean#L1332) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1573) · [第 32 条 · 条件许可行为](条文补录901.lean#L1637) |
| [江苏省招标投标条例](原文/江苏省招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99) | 82 | [第 2 条 · 地域和事项](条文补录302.lean#L486) · [第 3 条 · 并列原则核对](条文补录1401.lean#L884) · [第 7 条 · 规定要求核对](条文补录1401.lean#L897) · [第 9 条 · 及时办理](条文补录1201.lean#L1794) · [第 10 条 · 任一情形](条文补录002.lean#L1348) · [第 14 条 · 主体许可行为](条文补录901.lean#L1650) · [第 15 条 · 数量上限](条文补录101.lean#L1589) · [第 16 条 · 两项禁止](条文补录602.lean#L456) · [第 17 条 · 义务](行为规范006.lean#L714) · [第 18 条 · 鼓励事项](条文补录1502.lean#L152) · [第 19 条 · 禁止行为](条文补录002.lean#L1364) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L1665) · [第 22 条 · 条件义务](条文补录402.lean#L119) · [第 24 条 · 及时办理](条文补录1201.lean#L1807) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1679) · [第 27 条 · 条件下的两项义务](条文补录602.lean#L469) · [第 28 条 · 鼓励事项](条文补录1502.lean#L166) · [第 29 条 · 数量下限](条文补录101.lean#L1601) · [第 30 条 · 分句条件禁止](条文补录602.lean#L482) · [第 32 条 · 条件义务](条文补录402.lean#L132) · [第 33 条 · 条件义务](条文补录402.lean#L145) · [第 35 条 · 列举情形之一](条文补录302.lean#L502) · [第 36 条 · 数量下限](条文补录101.lean#L1613) · [第 37 条 · 并列义务](条文补录402.lean#L158) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 40 条 · 禁止行为](条文补录002.lean#L1384) · [第 41 条 · 任一情形](条文补录002.lean#L1404) · [第 42 条 · 普遍禁止](条文补录701.lean#L1782) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 44 条 · 清单义务适用](条文补录2001.lean#L97) · [第 45 条 · 清单义务适用](条文补录2001.lean#L111) · [第 46 条 · 义务](行为规范006.lean#L718) · [第 48 条 · 禁止行为](条文补录002.lean#L1424) · [第 49 条 · 任一情形](条文补录002.lean#L1448) · [第 53 条 · 条件义务](条文补录402.lean#L171) · [第 54 条 · 两项禁止](条文补录602.lean#L495) · [第 55 条 · 日数余量](条文补录002.lean#L1465) · [第 56 条 · 分句条件义务](条文补录602.lean#L508) · [第 57 条 · 日数余量](条文补录002.lean#L1480) · [第 58 条 · 期限余量](数值规则.lean#L1117) · [第 59 条 · 及时办理](条文补录1201.lean#L1820) · [第 61 条 · 义务](行为规范006.lean#L722) · [第 62 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 63 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 64 条 · 义务](行为规范006.lean#L726) · [第 66 条 · 任一情形](条文补录002.lean#L1493) · [第 67 条 · 任一情形](条文补录002.lean#L1512) · [第 70 条 · 禁止行为](条文补录002.lean#L1530) · [第 71 条 · 义务](行为规范006.lean#L730) · [第 72 条 · 法律行政法规转致](条文补录1001.lean#L1586) · [第 73 条 · 罚款区间](条文补录002.lean#L1547) · [第 74 条 · 罚款区间](条文补录002.lean#L1560) · [第 75 条 · 罚款区间](条文补录002.lean#L1573) · [第 77 条 · 罚款区间](条文补录002.lean#L1586) · [第 78 条 · 刑事责任分支](条文补录1001.lean#L1599) |
| [江苏省推进长三角区域社会保障卡居民服务一卡通规定](原文/江苏省推进长三角区域社会保障卡居民服务一卡通规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76) | 26 | [第 6 条 · 义务](行为规范001.lean#L1098) · [第 8 条 · 义务](行为规范001.lean#L1102) · [第 9 条 · 会同办理](条文补录1202.lean#L13) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1693) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L1707) · [第 20 条 · 并列五项任务](条文补录1101.lean#L1131) · [第 22 条 · 义务](行为规范001.lean#L1106) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L1612) |
| [江苏省收费公路管理条例](原文/江苏省收费公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e) | 59 | [第 2 条 · 地域和事项](条文补录302.lean#L522) · [第 3 条 · 义务](行为规范006.lean#L737) · [第 5 条 · 县级以上职责](条文补录701.lean#L1795) · [第 6 条 · 义务](行为规范006.lean#L741) · [第 7 条 · 条件义务](条文补录402.lean#L184) · [第 12 条 · 数量上限](条文补录101.lean#L1626) · [第 13 条 · 义务](行为规范006.lean#L745) · [第 14 条 · 条件义务](条文补录402.lean#L197) · [第 15 条 · 制定文件](条文补录1601.lean#L857) · [第 16 条 · 条件义务](条文补录402.lean#L210) · [第 18 条 · 书面方式](条文补录1202.lean#L26) · [第 21 条 · 义务](行为规范006.lean#L749) · [第 22 条 · 条件下的两项义务](条文补录602.lean#L521) · [第 26 条 · 两项禁止](条文补录602.lean#L534) · [第 28 条 · 分句条件义务](条文补录602.lean#L547) · [第 33 条 · 阶段义务](条文补录501.lean#L795) · [第 34 条 · 分句条件义务](条文补录602.lean#L560) · [第 36 条 · 义务](行为规范006.lean#L753) · [第 37 条 · 提前量](条文补录101.lean#L1637) · [第 38 条 · 条件义务](条文补录402.lean#L223) · [第 39 条 · 义务](行为规范006.lean#L757) · [第 40 条 · 条件许可行为](条文补录901.lean#L1663) · [第 41 条 · 职责分工事项](条文补录801.lean#L896) · [第 42 条 · 及时办理](条文补录1202.lean#L39) · [第 44 条 · 义务](行为规范006.lean#L761) · [第 45 条 · 义务](行为规范006.lean#L765) · [第 46 条 · 条件义务](条文补录402.lean#L236) · [第 47 条 · 并列五项任务](条文补录1101.lean#L1144) · [第 48 条 · 主体权利行使](条文补录901.lean#L1676) · [第 49 条 · 罚款区间](数值规则.lean#L1130) · [第 50 条 · 罚款区间](条文补录002.lean#L1599) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L1625) · [第 52 条 · 罚款区间](条文补录002.lean#L1612) · [第 53 条 · 罚款区间](条文补录002.lean#L1625) · [第 55 条 · 罚款区间](条文补录002.lean#L1638) · [第 58 条 · 数量上限](条文补录101.lean#L1649) |
| [江苏省教育督导条例](原文/江苏省教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17) | 37 | [第 4 条 · 义务](行为规范006.lean#L772) · [第 5 条 · 鼓励与支持事项](条文补录1502.lean#L180) · [第 6 条 · 义务](行为规范006.lean#L776) · [第 7 条 · 分项义务](条文补录302.lean#L541) · [第 8 条 · 分项义务](条文补录302.lean#L561) · [第 10 条 · 义务](行为规范006.lean#L780) · [第 11 条 · 全部条件](条文补录002.lean#L1651) · [第 12 条 · 列举情形之一](条文补录302.lean#L581) · [第 15 条 · 义务](行为规范006.lean#L784) · [第 19 条 · 义务](行为规范006.lean#L788) · [第 22 条 · 依指定依据办理](条文补录1202.lean#L52) · [第 23 条 · 期限余量](数值规则.lean#L1143) · [第 25 条 · 义务](行为规范006.lean#L792) · [第 26 条 · 数量下限](条文补录101.lean#L1664) · [第 27 条 · 义务](行为规范006.lean#L796) · [第 28 条 · 分句条件义务](条文补录602.lean#L573) · [第 29 条 · 义务](行为规范006.lean#L800) · [第 32 条 · 列举情形之一](条文补录302.lean#L603) · [第 33 条 · 任一情形](条文补录002.lean#L1670) · [第 34 条 · 并列义务](条文补录402.lean#L249) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1638) |
| [江苏省数字经济促进条例](原文/江苏省数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052) | 85 | [第 2 条 · 地域和事项](条文补录302.lean#L627) · [第 4 条 · 义务](行为规范002.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L911) · [第 6 条 · 义务](行为规范002.lean#L16) · [第 7 条 · 鼓励与支持事项](条文补录1502.lean#L194) · [第 8 条 · 义务](行为规范002.lean#L20) · [第 10 条 · 义务](行为规范002.lean#L24) · [第 11 条 · 义务](行为规范002.lean#L28) · [第 12 条 · 县级以上职责](条文补录701.lean#L1808) · [第 15 条 · 义务](行为规范002.lean#L32) · [第 16 条 · 义务](行为规范002.lean#L36) · [第 18 条 · 义务](行为规范002.lean#L40) · [第 20 条 · 义务](行为规范002.lean#L44) · [第 21 条 · 义务](行为规范002.lean#L48) · [第 22 条 · 政策表述与资格](条文补录1901.lean#L1721) · [第 23 条 · 义务](行为规范002.lean#L52) · [第 24 条 · 义务](行为规范002.lean#L56) · [第 25 条 · 义务](行为规范002.lean#L60) · [第 26 条 · 条件义务](条文补录402.lean#L262) · [第 27 条 · 义务](行为规范002.lean#L64) · [第 29 条 · 县级以上职责](条文补录701.lean#L1821) · [第 31 条 · 并列三项任务](条文补录1101.lean#L1157) · [第 32 条 · 义务](行为规范002.lean#L68) · [第 33 条 · 县级以上职责](条文补录702.lean#L14) · [第 34 条 · 义务](行为规范002.lean#L72) · [第 35 条 · 鼓励事项](条文补录1502.lean#L208) · [第 36 条 · 义务](行为规范002.lean#L76) · [第 37 条 · 义务](行为规范002.lean#L80) · [第 38 条 · 义务](行为规范002.lean#L84) · [第 39 条 · 并列四项任务](条文补录1101.lean#L1170) · [第 40 条 · 义务](行为规范002.lean#L88) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L1735) · [第 42 条 · 义务](行为规范002.lean#L92) · [第 43 条 · 义务](行为规范002.lean#L96) · [第 44 条 · 义务](行为规范002.lean#L100) · [第 45 条 · 义务](行为规范002.lean#L104) · [第 46 条 · 义务](行为规范002.lean#L108) · [第 47 条 · 义务](行为规范002.lean#L112) · [第 49 条 · 义务](行为规范002.lean#L116) · [第 50 条 · 义务](行为规范002.lean#L120) · [第 51 条 · 义务](行为规范002.lean#L124) · [第 52 条 · 义务](行为规范002.lean#L128) · [第 53 条 · 并列六项任务](条文补录1101.lean#L1183) · [第 54 条 · 义务](行为规范002.lean#L132) · [第 55 条 · 县级以上职责](条文补录702.lean#L27) · [第 56 条 · 义务](行为规范002.lean#L136) · [第 57 条 · 义务](行为规范002.lean#L140) · [第 58 条 · 义务](行为规范002.lean#L144) · [第 59 条 · 义务](行为规范002.lean#L148) · [第 60 条 · 义务](行为规范002.lean#L152) · [第 61 条 · 义务](行为规范002.lean#L156) · [第 62 条 · 义务](行为规范002.lean#L160) · [第 65 条 · 直接禁止行为](条文补录1301.lean#L1118) · [第 66 条 · 并列三项任务](条文补录1101.lean#L1196) · [第 67 条 · 政策表述与事项](条文补录1901.lean#L1749) · [第 68 条 · 政策表述与事项](条文补录1901.lean#L1763) · [第 69 条 · 义务](行为规范002.lean#L164) · [第 70 条 · 县级以上职责](条文补录702.lean#L40) · [第 71 条 · 义务](行为规范002.lean#L168) · [第 72 条 · 政策表述与事项](条文补录1901.lean#L1777) · [第 73 条 · 义务](行为规范002.lean#L172) · [第 75 条 · 义务](行为规范002.lean#L176) · [第 76 条 · 义务](行为规范002.lean#L180) · [第 77 条 · 义务](行为规范002.lean#L184) · [第 78 条 · 义务](行为规范002.lean#L188) · [第 79 条 · 义务](行为规范002.lean#L192) · [第 80 条 · 义务](行为规范002.lean#L196) · [第 81 条 · 义务](行为规范002.lean#L200) |
| [江苏省数据条例](原文/江苏省数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb) | 79 | [第 2 条 · 地域和事项](条文补录302.lean#L644) · [第 5 条 · 义务](行为规范006.lean#L807) · [第 6 条 · 直接负责事项](条文补录801.lean#L926) · [第 13 条 · 阶段义务](条文补录501.lean#L808) · [第 15 条 · 条件义务](条文补录402.lean#L275) · [第 19 条 · 条件禁止](条文补录402.lean#L288) · [第 21 条 · 分句条件义务](条文补录602.lean#L586) · [第 22 条 · 制定文件](条文补录1601.lean#L870) · [第 25 条 · 义务](行为规范006.lean#L811) · [第 26 条 · 县级以上职责](条文补录702.lean#L53) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1791) · [第 28 条 · 义务](行为规范006.lean#L815) · [第 29 条 · 义务](行为规范006.lean#L819) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1805) · [第 31 条 · 职责分工事项](条文补录801.lean#L941) · [第 32 条 · 会同办理](条文补录1202.lean#L65) · [第 35 条 · 会同办理](条文补录1202.lean#L78) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1819) · [第 38 条 · 任一情形](条文补录002.lean#L1691) · [第 40 条 · 鼓励事项](条文补录1502.lean#L222) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1833) · [第 44 条 · 并列三项任务](条文补录1101.lean#L1209) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L1847) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1861) · [第 49 条 · 鼓励事项](条文补录1502.lean#L236) · [第 51 条 · 许可条件与方式](条文补录2101.lean#L220) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1875) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L1889) · [第 54 条 · 并列四项任务](条文补录1101.lean#L1222) · [第 55 条 · 各级职责](条文补录702.lean#L66) · [第 56 条 · 并列两项任务](条文补录1101.lean#L1235) · [第 57 条 · 县级以上职责](条文补录702.lean#L79) · [第 58 条 · 各级职责](条文补录702.lean#L92) · [第 59 条 · 政策表述与事项](条文补录1901.lean#L1903) · [第 60 条 · 各级职责](条文补录702.lean#L105) · [第 62 条 · 依指定依据办理](条文补录1202.lean#L91) · [第 63 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 65 条 · 支持事项](条文补录1502.lean#L250) · [第 66 条 · 并列六项任务](条文补录1101.lean#L1248) · [第 67 条 · 义务](行为规范006.lean#L823) · [第 68 条 · 支持事项](条文补录1502.lean#L264) · [第 69 条 · 县级以上职责](条文补录702.lean#L118) · [第 70 条 · 健全或完善事项](条文补录1601.lean#L883) · [第 71 条 · 义务](行为规范006.lean#L827) · [第 72 条 · 县级以上职责](条文补录702.lean#L131) · [第 73 条 · 义务](行为规范006.lean#L831) · [第 75 条 · 法律法规转致](条文补录1001.lean#L1651) · [第 78 条 · 刑事责任分支](条文补录1001.lean#L1664) · [第 79 条 · 施行日](条文补录002.lean#L1707) |
| [江苏省文物保护条例](原文/江苏省文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09) | 42 | [第 2 条 · 地域和事项](条文补录302.lean#L660) · [第 3 条 · 职责分工事项](条文补录801.lean#L956) · [第 4 条 · 鼓励事项](条文补录1502.lean#L278) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L493) · [第 8 条 · 义务](行为规范006.lean#L838) · [第 10 条 · 条件义务](条文补录402.lean#L301) · [第 13 条 · 日数余量](条文补录002.lean#L1720) · [第 14 条 · 条件义务](条文补录402.lean#L314) · [第 20 条 · 日数余量](条文补录002.lean#L1733) · [第 21 条 · 日数余量](条文补录002.lean#L1748) · [第 24 条 · 日数余量](条文补录002.lean#L1762) · [第 26 条 · 日数余量](条文补录002.lean#L1776) · [第 28 条 · 主体许可行为](条文补录901.lean#L1689) · [第 32 条 · 依指定依据办理](条文补录1202.lean#L104) · [第 34 条 · 义务](行为规范006.lean#L842) · [第 35 条 · 义务](行为规范006.lean#L846) · [第 38 条 · 法律行政法规转致](条文补录1001.lean#L1677) · [第 39 条 · 罚款区间](条文补录002.lean#L1789) · [第 40 条 · 罚款区间](数值规则.lean#L1165) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1690) |
| [江苏省旅游条例](原文/江苏省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd) | 76 | [第 2 条 · 地域和事项](条文补录302.lean#L676) · [第 4 条 · 义务](行为规范006.lean#L853) · [第 5 条 · 县级以上职责](条文补录702.lean#L144) · [第 6 条 · 加强工作](条文补录1701.lean#L519) · [第 7 条 · 义务](行为规范006.lean#L857) · [第 8 条 · 义务](行为规范006.lean#L861) · [第 9 条 · 规划方案核对](条文补录1401.lean#L910) · [第 11 条 · 规划方案核对](条文补录1401.lean#L923) · [第 12 条 · 条件义务](条文补录402.lean#L327) · [第 13 条 · 并列原则核对](条文补录1401.lean#L936) · [第 14 条 · 义务](行为规范006.lean#L865) · [第 15 条 · 义务](行为规范006.lean#L869) · [第 16 条 · 义务](行为规范006.lean#L873) · [第 17 条 · 义务](行为规范006.lean#L877) · [第 18 条 · 义务](行为规范006.lean#L881) · [第 19 条 · 义务](行为规范006.lean#L885) · [第 20 条 · 义务](行为规范006.lean#L889) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L896) · [第 22 条 · 义务](行为规范006.lean#L893) · [第 23 条 · 义务](行为规范006.lean#L897) · [第 24 条 · 义务](行为规范006.lean#L901) · [第 25 条 · 义务](行为规范006.lean#L905) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L1917) · [第 27 条 · 义务](行为规范006.lean#L909) · [第 30 条 · 义务](行为规范006.lean#L913) · [第 31 条 · 义务](行为规范006.lean#L917) · [第 32 条 · 义务](行为规范006.lean#L921) · [第 33 条 · 义务](行为规范006.lean#L925) · [第 34 条 · 义务](行为规范006.lean#L929) · [第 35 条 · 义务](行为规范006.lean#L933) · [第 36 条 · 义务](行为规范006.lean#L937) · [第 37 条 · 许可条件与方式](条文补录2101.lean#L233) · [第 40 条 · 分项义务](条文补录302.lean#L692) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L1131) · [第 43 条 · 条件义务](条文补录402.lean#L340) · [第 45 条 · 阶段义务](条文补录501.lean#L821) · [第 46 条 · 条件义务](条文补录402.lean#L353) · [第 47 条 · 条件义务](条文补录402.lean#L366) · [第 48 条 · 条件义务](条文补录402.lean#L379) · [第 50 条 · 分项义务](条文补录302.lean#L714) · [第 51 条 · 义务](行为规范006.lean#L941) · [第 53 条 · 义务](行为规范006.lean#L945) · [第 54 条 · 义务](行为规范006.lean#L949) · [第 55 条 · 禁止行为](条文补录002.lean#L1802) · [第 56 条 · 义务](行为规范006.lean#L953) · [第 58 条 · 义务](行为规范006.lean#L957) · [第 59 条 · 分句条件义务](条文补录602.lean#L599) · [第 60 条 · 义务](行为规范006.lean#L961) · [第 61 条 · 规定要求核对](条文补录1401.lean#L949) · [第 62 条 · 义务](行为规范006.lean#L965) · [第 63 条 · 义务](行为规范006.lean#L969) · [第 64 条 · 县级以上职责](条文补录702.lean#L157) · [第 66 条 · 义务](行为规范006.lean#L973) · [第 67 条 · 义务](行为规范006.lean#L977) · [第 68 条 · 工作日数余量](条文补录002.lean#L1822) · [第 70 条 · 罚款区间](数值规则.lean#L1178) · [第 71 条 · 罚款区间](条文补录002.lean#L1837) · [第 72 条 · 罚款区间](条文补录002.lean#L1850) · [第 73 条 · 罚款区间](条文补录002.lean#L1865) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L1703) |
| [江苏省无线电管理条例](原文/江苏省无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c) | 44 | [第 4 条 · 义务](行为规范006.lean#L984) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1261) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 12 条 · 两项禁止](条文补录602.lean#L612) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1931) · [第 14 条 · 规定要求核对](条文补录1401.lean#L962) · [第 15 条 · 并列三项任务](条文补录1101.lean#L1274) · [第 16 条 · 条件义务](条文补录402.lean#L392) · [第 18 条 · 普遍禁止](条文补录702.lean#L170) · [第 19 条 · 禁止](行为规范006.lean#L988) · [第 20 条 · 分句条件义务](条文补录602.lean#L625) · [第 21 条 · 清单职责适用](条文补录2001.lean#L125) · [第 27 条 · 并列四项任务](条文补录1101.lean#L1287) · [第 29 条 · 义务](行为规范006.lean#L992) · [第 31 条 · 加强工作](条文补录1701.lean#L532) · [第 32 条 · 义务](行为规范006.lean#L996) · [第 34 条 · 加强工作](条文补录1701.lean#L545) · [第 37 条 · 法律法规转致](条文补录1001.lean#L1716) · [第 38 条 · 罚款区间](数值规则.lean#L1191) · [第 39 条 · 罚款区间](条文补录002.lean#L1878) · [第 40 条 · 罚款区间](条文补录002.lean#L1891) · [第 41 条 · 罚款区间](条文补录002.lean#L1904) · [第 42 条 · 主体许可行为](条文补录901.lean#L1702) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1729) · [第 44 条 · 施行日](条文补录002.lean#L1917) |
| [江苏省未成年人保护条例](原文/江苏省未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a) | 61 | [第 2 条 · 未满周岁](条文补录101.lean#L1676) · [第 4 条 · 义务](行为规范006.lean#L1003) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L183) · [第 12 条 · 条件义务](条文补录402.lean#L405) · [第 13 条 · 禁止行为](条文补录002.lean#L1930) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 17 条 · 义务](行为规范006.lean#L1007) · [第 18 条 · 规定要求核对](条文补录1401.lean#L975) · [第 19 条 · 义务](行为规范006.lean#L1011) · [第 20 条 · 义务](行为规范006.lean#L1015) · [第 21 条 · 义务](行为规范006.lean#L1019) · [第 22 条 · 义务](行为规范006.lean#L1023) · [第 23 条 · 义务](行为规范006.lean#L1027) · [第 24 条 · 如实提供](条文补录1202.lean#L117) · [第 25 条 · 分项义务](条文补录302.lean#L735) · [第 27 条 · 县级以上职责](条文补录702.lean#L196) · [第 28 条 · 义务](行为规范006.lean#L1031) · [第 29 条 · 义务](行为规范006.lean#L1035) · [第 30 条 · 义务](行为规范006.lean#L1039) · [第 31 条 · 条件义务](条文补录402.lean#L418) · [第 32 条 · 并列义务](条文补录402.lean#L431) · [第 33 条 · 义务](行为规范006.lean#L1043) · [第 34 条 · 加强工作](条文补录1701.lean#L558) · [第 35 条 · 义务](行为规范006.lean#L1047) · [第 38 条 · 鼓励事项](条文补录1502.lean#L292) · [第 39 条 · 周期办理](条文补录1202.lean#L130) · [第 40 条 · 条件义务](条文补录402.lean#L444) · [第 41 条 · 两项禁止](条文补录602.lean#L638) · [第 42 条 · 阶段义务](条文补录501.lean#L834) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L1945) · [第 45 条 · 条件权利行使](条文补录901.lean#L1715) · [第 48 条 · 义务](行为规范006.lean#L1051) · [第 49 条 · 义务与禁止](条文补录602.lean#L651) · [第 50 条 · 及时办理](条文补录1202.lean#L143) · [第 51 条 · 条件义务](条文补录402.lean#L457) · [第 52 条 · 义务](行为规范006.lean#L1055) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L1742) · [第 57 条 · 罚款区间](数值规则.lean#L1204) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1755) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L1768) |
| [江苏省机动车和非道路移动机械排气污染防治条例](原文/江苏省机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df) | 61 | [第 4 条 · 义务](行为规范006.lean#L1062) · [第 6 条 · 义务](行为规范006.lean#L1066) · [第 7 条 · 鼓励事项](条文补录1502.lean#L306) · [第 8 条 · 分句条件义务](条文补录602.lean#L664) · [第 9 条 · 条件义务](条文补录402.lean#L470) · [第 10 条 · 义务](行为规范006.lean#L1070) · [第 11 条 · 义务](行为规范006.lean#L1074) · [第 12 条 · 义务](行为规范006.lean#L1078) · [第 13 条 · 许可条件与方式](条文补录2101.lean#L246) · [第 16 条 · 并列义务](条文补录402.lean#L483) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1959) · [第 19 条 · 依指定依据办理](条文补录1202.lean#L156) · [第 21 条 · 鼓励事项](条文补录1502.lean#L320) · [第 22 条 · 条件义务](条文补录402.lean#L496) · [第 25 条 · 并列义务](条文补录402.lean#L509) · [第 26 条 · 分项义务](条文补录302.lean#L757) · [第 27 条 · 禁止行为](条文补录002.lean#L1950) · [第 29 条 · 书面方式](条文补录1202.lean#L169) · [第 30 条 · 义务](行为规范006.lean#L1082) · [第 31 条 · 分项义务](条文补录302.lean#L781) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 35 条 · 主体许可行为](条文补录901.lean#L1728) · [第 37 条 · 分句条件禁止](条文补录602.lean#L677) · [第 38 条 · 条件义务](条文补录402.lean#L522) · [第 39 条 · 义务](行为规范006.lean#L1086) · [第 43 条 · 义务](行为规范006.lean#L1090) · [第 44 条 · 如实提供](条文补录1202.lean#L182) · [第 48 条 · 义务](行为规范006.lean#L1094) · [第 49 条 · 义务](行为规范006.lean#L1098) · [第 51 条 · 罚款区间](条文补录002.lean#L1972) · [第 52 条 · 罚款区间](条文补录002.lean#L1985) · [第 53 条 · 罚款区间](数值规则.lean#L1219) · [第 56 条 · 罚款区间](条文补录002.lean#L1998) · [第 58 条 · 罚款区间](条文补录002.lean#L2017) |
| [江苏省机动车维修管理条例](原文/江苏省机动车维修管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314) | 36 | [第 3 条 · 直接负责事项](条文补录801.lean#L971) · [第 4 条 · 并列原则核对](条文补录1401.lean#L988) · [第 5 条 · 条件义务](条文补录402.lean#L535) · [第 6 条 · 条件下的两项义务](条文补录602.lean#L690) · [第 7 条 · 期限余量](数值规则.lean#L1232) · [第 8 条 · 条件义务](条文补录402.lean#L548) · [第 9 条 · 义务](行为规范006.lean#L1105) · [第 10 条 · 义务](行为规范006.lean#L1109) · [第 12 条 · 普遍禁止](条文补录702.lean#L209) · [第 13 条 · 条件许可行为](条文补录901.lean#L1741) · [第 15 条 · 分句条件义务](条文补录602.lean#L703) · [第 17 条 · 及时办理](条文补录1202.lean#L195) · [第 18 条 · 义务](行为规范006.lean#L1113) · [第 19 条 · 条件义务](条文补录402.lean#L561) · [第 20 条 · 阶段义务](条文补录501.lean#L847) · [第 21 条 · 义务](行为规范006.lean#L1117) · [第 22 条 · 义务](行为规范006.lean#L1121) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L909) · [第 25 条 · 主体许可行为](条文补录901.lean#L1754) · [第 26 条 · 义务](行为规范006.lean#L1125) · [第 27 条 · 义务](行为规范006.lean#L1129) · [第 30 条 · 罚款区间](条文补录002.lean#L2030) · [第 33 条 · 罚款区间](条文补录002.lean#L2043) · [第 35 条 · 罚款区间](条文补录002.lean#L2056) |
| [江苏省村民委员会选举办法](原文/江苏省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b) | 52 | [第 3 条 · 普遍禁止](条文补录702.lean#L222) · [第 4 条 · 数量上限](条文补录101.lean#L1687) · [第 6 条 · 职责分工事项](条文补录801.lean#L986) · [第 7 条 · 清单职责适用](条文补录2001.lean#L139) · [第 9 条 · 义务](行为规范007.lean#L12) · [第 10 条 · 分项义务](条文补录302.lean#L800) · [第 11 条 · 清单义务适用](条文补录2001.lean#L153) · [第 12 条 · 年满周岁](条文补录101.lean#L1700) · [第 13 条 · 条件禁止](条文补录402.lean#L574) · [第 14 条 · 日数余量](条文补录002.lean#L2069) · [第 15 条 · 条件义务](条文补录402.lean#L587) · [第 16 条 · 过半数](条文补录101.lean#L1712) · [第 17 条 · 分句条件禁止](条文补录602.lean#L716) · [第 18 条 · 日数余量](条文补录002.lean#L2083) · [第 19 条 · 分句条件义务](条文补录602.lean#L729) · [第 20 条 · 义务](行为规范007.lean#L16) · [第 25 条 · 数量上限](条文补录101.lean#L1726) · [第 28 条 · 列举情形之一](条文补录302.lean#L827) · [第 29 条 · 任一情形](条文补录002.lean#L2096) · [第 31 条 · 日数余量](条文补录002.lean#L2118) · [第 32 条 · 条件义务](条文补录402.lean#L600) · [第 35 条 · 日数余量](条文补录002.lean#L2133) · [第 36 条 · 任一情形](条文补录002.lean#L2147) · [第 37 条 · 义务](行为规范007.lean#L20) · [第 40 条 · 期限余量](数值规则.lean#L1245) · [第 41 条 · 列举情形之一](条文补录302.lean#L848) · [第 42 条 · 过半数](条文补录101.lean#L1738) · [第 43 条 · 条件义务](条文补录402.lean#L613) · [第 46 条 · 义务](行为规范007.lean#L24) · [第 47 条 · 义务](行为规范007.lean#L28) · [第 49 条 · 任一情形](条文补录002.lean#L2166) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1781) |
| [江苏省林业有害生物防治条例](原文/江苏省林业有害生物防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746) | 69 | [第 4 条 · 义务](行为规范007.lean#L35) · [第 8 条 · 义务](行为规范007.lean#L39) · [第 9 条 · 义务](行为规范007.lean#L43) · [第 10 条 · 普遍禁止](条文补录702.lean#L235) · [第 12 条 · 义务](行为规范007.lean#L47) · [第 13 条 · 义务](行为规范007.lean#L51) · [第 14 条 · 义务](行为规范007.lean#L55) · [第 15 条 · 义务](行为规范007.lean#L59) · [第 16 条 · 义务](行为规范007.lean#L63) · [第 17 条 · 义务](行为规范007.lean#L67) · [第 19 条 · 义务](行为规范007.lean#L71) · [第 20 条 · 义务](行为规范007.lean#L75) · [第 22 条 · 义务](行为规范007.lean#L79) · [第 23 条 · 条件义务](条文补录402.lean#L626) · [第 26 条 · 条件义务](条文补录402.lean#L639) · [第 30 条 · 条件义务](条文补录402.lean#L652) · [第 34 条 · 义务](行为规范007.lean#L83) · [第 37 条 · 分项义务](条文补录302.lean#L868) · [第 39 条 · 条件义务](条文补录402.lean#L665) · [第 40 条 · 分句条件义务](条文补录602.lean#L742) · [第 43 条 · 义务](行为规范007.lean#L87) · [第 46 条 · 义务](行为规范007.lean#L91) · [第 47 条 · 义务](行为规范007.lean#L95) · [第 51 条 · 义务](行为规范007.lean#L99) · [第 53 条 · 主体许可行为](条文补录901.lean#L1767) · [第 55 条 · 条件义务](条文补录402.lean#L678) · [第 56 条 · 禁止](行为规范007.lean#L103) · [第 58 条 · 法律行政法规转致](条文补录1001.lean#L1794) · [第 59 条 · 罚款区间](条文补录002.lean#L2182) · [第 60 条 · 任一情形](条文补录002.lean#L2195) · [第 61 条 · 罚款区间](条文补录002.lean#L2211) · [第 62 条 · 罚款区间](数值规则.lean#L1258) · [第 63 条 · 罚款区间](条文补录002.lean#L2224) · [第 64 条 · 罚款区间](条文补录002.lean#L2237) · [第 65 条 · 罚款区间](条文补录002.lean#L2250) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L1807) · [第 69 条 · 施行日](条文补录002.lean#L2263) |
| [江苏省核事故预防和应急管理条例](原文/江苏省核事故预防和应急管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409) | 40 | [第 3 条 · 并列原则核对](条文补录1401.lean#L1001) · [第 4 条 · 义务](行为规范002.lean#L207) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 10 条 · 义务](行为规范002.lean#L211) · [第 11 条 · 依指定依据办理](条文补录1202.lean#L208) · [第 12 条 · 义务](行为规范002.lean#L215) · [第 13 条 · 义务](行为规范002.lean#L219) · [第 14 条 · 义务](行为规范002.lean#L223) · [第 16 条 · 义务](行为规范002.lean#L227) · [第 17 条 · 义务](行为规范002.lean#L231) · [第 21 条 · 义务](行为规范002.lean#L235) · [第 24 条 · 制定文件](条文补录1601.lean#L922) · [第 25 条 · 义务](行为规范002.lean#L239) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 35 条 · 阶段义务](条文补录501.lean#L860) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1820) |
| [江苏省档案管理条例](原文/江苏省档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d) | 32 | [第 2 条 · 地域和事项](条文补录302.lean#L892) · [第 4 条 · 加强工作](条文补录1701.lean#L571) · [第 6 条 · 分项义务](条文补录302.lean#L909) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L519) · [第 8 条 · 义务](行为规范002.lean#L246) · [第 11 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L935) · [第 23 条 · 周期办理](条文补录1202.lean#L221) · [第 26 条 · 清单许可适用](条文补录2001.lean#L167) · [第 27 条 · 依指定依据办理](条文补录1202.lean#L234) |
| [江苏省检验检测条例](原文/江苏省检验检测条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08) | 55 | [第 4 条 · 规定要求核对](条文补录1401.lean#L1014) · [第 5 条 · 加强工作](条文补录1701.lean#L584) · [第 7 条 · 义务](行为规范007.lean#L110) · [第 9 条 · 义务](行为规范007.lean#L114) · [第 10 条 · 义务](行为规范007.lean#L118) · [第 11 条 · 条件下的两项义务](条文补录602.lean#L755) · [第 12 条 · 分句条件义务](条文补录602.lean#L768) · [第 13 条 · 条件义务](条文补录402.lean#L691) · [第 14 条 · 义务](行为规范007.lean#L122) · [第 15 条 · 数量下限](条文补录101.lean#L1753) · [第 17 条 · 义务](行为规范007.lean#L126) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1183) · [第 23 条 · 义务](行为规范007.lean#L130) · [第 24 条 · 禁止行为](条文补录002.lean#L2276) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1196) · [第 26 条 · 立即办理](条文补录1202.lean#L247) · [第 27 条 · 条件义务](条文补录402.lean#L704) · [第 29 条 · 会同办理](条文补录1202.lean#L260) · [第 30 条 · 义务](行为规范007.lean#L134) · [第 31 条 · 义务](行为规范007.lean#L138) · [第 33 条 · 义务](行为规范007.lean#L142) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 35 条 · 条件下的两项义务](条文补录602.lean#L781) · [第 36 条 · 义务](行为规范007.lean#L146) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L13) · [第 39 条 · 政策表述与事项](条文补录1902.lean#L27) · [第 40 条 · 鼓励事项](条文补录1502.lean#L334) · [第 41 条 · 义务](行为规范007.lean#L150) · [第 42 条 · 支持事项](条文补录1502.lean#L348) · [第 43 条 · 县级以上职责](条文补录702.lean#L248) · [第 46 条 · 罚款区间](数值规则.lean#L1271) · [第 47 条 · 罚款区间](条文补录002.lean#L2292) · [第 48 条 · 罚款区间](条文补录002.lean#L2305) · [第 49 条 · 罚款区间](条文补录002.lean#L2319) · [第 50 条 · 罚款区间](条文补录002.lean#L2332) · [第 51 条 · 罚款区间](条文补录002.lean#L2348) · [第 52 条 · 任一情形](条文补录002.lean#L2361) · [第 53 条 · 罚款区间](条文补录002.lean#L2377) · [第 54 条 · 刑事责任分支](条文补录1002.lean#L13) · [第 55 条 · 施行日](条文补录002.lean#L2390) |
| [江苏省残疾人保障条例](原文/江苏省残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb) | 67 | [第 2 条 · 直接禁止行为](条文补录1301.lean#L1209) · [第 3 条 · 义务](行为规范007.lean#L157) · [第 4 条 · 县级以上职责](条文补录702.lean#L261) · [第 5 条 · 义务](行为规范007.lean#L161) · [第 8 条 · 鼓励事项](条文补录1502.lean#L362) · [第 11 条 · 义务](行为规范007.lean#L165) · [第 12 条 · 义务](行为规范007.lean#L169) · [第 13 条 · 制定文件](条文补录1601.lean#L948) · [第 14 条 · 义务](行为规范007.lean#L173) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L961) · [第 16 条 · 义务](行为规范007.lean#L177) · [第 17 条 · 义务](行为规范007.lean#L181) · [第 18 条 · 义务](行为规范007.lean#L185) · [第 19 条 · 义务](行为规范007.lean#L189) · [第 20 条 · 鼓励与支持事项](条文补录1502.lean#L376) · [第 21 条 · 义务](行为规范007.lean#L193) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L974) · [第 23 条 · 义务](行为规范007.lean#L197) · [第 25 条 · 义务](行为规范007.lean#L201) · [第 27 条 · 义务](行为规范007.lean#L205) · [第 28 条 · 义务](行为规范007.lean#L209) · [第 29 条 · 义务](行为规范007.lean#L213) · [第 30 条 · 义务](行为规范007.lean#L217) · [第 31 条 · 义务](行为规范007.lean#L221) · [第 32 条 · 义务](行为规范007.lean#L225) · [第 33 条 · 义务](行为规范007.lean#L229) · [第 34 条 · 条件义务](条文补录402.lean#L717) · [第 36 条 · 义务](行为规范007.lean#L233) · [第 37 条 · 义务](行为规范007.lean#L237) · [第 38 条 · 鼓励与支持事项](条文补录1502.lean#L390) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L987) · [第 40 条 · 义务](行为规范007.lean#L241) · [第 42 条 · 义务](行为规范007.lean#L245) · [第 45 条 · 义务](行为规范007.lean#L249) · [第 46 条 · 免费办理](条文补录1202.lean#L273) · [第 47 条 · 义务](行为规范007.lean#L253) · [第 48 条 · 义务](行为规范007.lean#L257) · [第 50 条 · 义务](行为规范007.lean#L261) · [第 51 条 · 比例下限](条文补录101.lean#L1764) · [第 52 条 · 县级以上职责](条文补录702.lean#L274) · [第 53 条 · 支持事项](条文补录1502.lean#L404) · [第 54 条 · 义务](行为规范007.lean#L265) · [第 55 条 · 标准规范核对](条文补录1401.lean#L1027) · [第 56 条 · 义务](行为规范007.lean#L269) · [第 57 条 · 分句条件义务](条文补录602.lean#L794) · [第 58 条 · 禁止](行为规范007.lean#L273) · [第 60 条 · 健全或完善事项](条文补录1601.lean#L1000) · [第 61 条 · 数量下限](条文补录101.lean#L1777) · [第 62 条 · 任一情形](条文补录002.lean#L2403) · [第 64 条 · 刑事责任分支](条文补录1002.lean#L26) · [第 66 条 · 刑事责任分支](条文补录1002.lean#L39) |
| [江苏省殡葬管理条例](原文/江苏省殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c) | 54 | [第 3 条 · 并列原则核对](条文补录1401.lean#L1040) · [第 4 条 · 义务](行为规范007.lean#L280) · [第 5 条 · 直接负责事项](条文补录801.lean#L1001) · [第 6 条 · 条件义务](条文补录402.lean#L730) · [第 7 条 · 义务](行为规范007.lean#L284) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L532) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L545) · [第 11 条 · 义务](行为规范007.lean#L288) · [第 12 条 · 条件禁止](条文补录402.lean#L743) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1222) · [第 14 条 · 条件义务](条文补录402.lean#L756) · [第 15 条 · 分句条件义务](条文补录602.lean#L807) · [第 17 条 · 及时办理](条文补录1202.lean#L286) · [第 19 条 · 日数余量](条文补录002.lean#L2422) · [第 20 条 · 数量上限](条文补录101.lean#L1791) · [第 22 条 · 期限余量](数值规则.lean#L1284) · [第 24 条 · 条件义务](条文补录402.lean#L769) · [第 28 条 · 并列义务](条文补录402.lean#L782) · [第 29 条 · 义务](行为规范007.lean#L292) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 32 条 · 会同办理](条文补录1202.lean#L299) · [第 34 条 · 义务](行为规范007.lean#L296) · [第 35 条 · 义务](行为规范007.lean#L300) · [第 36 条 · 并列原则核对](条文补录1401.lean#L1053) · [第 37 条 · 鼓励事项](条文补录1502.lean#L418) · [第 39 条 · 规定要求核对](条文补录1401.lean#L1066) · [第 41 条 · 义务](行为规范007.lean#L304) · [第 42 条 · 义务](行为规范007.lean#L308) · [第 43 条 · 义务](行为规范007.lean#L312) · [第 44 条 · 逐年办理](条文补录1202.lean#L312) · [第 45 条 · 清单许可适用](条文补录2001.lean#L181) · [第 46 条 · 阶段义务](条文补录501.lean#L873) · [第 48 条 · 罚款区间](条文补录002.lean#L2435) · [第 49 条 · 罚款区间](条文补录002.lean#L2448) · [第 50 条 · 倍数罚款](条文补录101.lean#L1803) · [第 52 条 · 罚款区间](条文补录002.lean#L2461) · [第 53 条 · 刑事责任分支](条文补录1002.lean#L52) |
| [江苏省民兵预备役工作条例](原文/江苏省民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a) | 37 | [第 5 条 · 义务](行为规范007.lean#L319) · [第 21 条 · 数量下限](条文补录101.lean#L1821) · [第 25 条 · 义务](行为规范007.lean#L323) · [第 32 条 · 罚款区间](条文补录002.lean#L2474) · [第 33 条 · 罚款区间](数值规则.lean#L1298) · [第 35 条 · 刑事责任分支](条文补录1002.lean#L65) · [第 37 条 · 施行日](条文补录002.lean#L2487) |
| [江苏省民用航空条例](原文/江苏省民用航空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862) | 66 | [第 4 条 · 义务](行为规范007.lean#L330) · [第 5 条 · 职责分工事项](条文补录801.lean#L1016) · [第 6 条 · 义务](行为规范007.lean#L334) · [第 7 条 · 鼓励与支持事项](条文补录1502.lean#L432) · [第 8 条 · 规定要求核对](条文补录1401.lean#L1079) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L1013) · [第 11 条 · 普遍禁止](条文补录702.lean#L287) · [第 13 条 · 义务](行为规范007.lean#L338) · [第 14 条 · 义务](行为规范007.lean#L342) · [第 16 条 · 义务](行为规范007.lean#L346) · [第 17 条 · 义务](行为规范007.lean#L350) · [第 18 条 · 禁止行为](条文补录002.lean#L2500) · [第 19 条 · 义务](行为规范007.lean#L354) · [第 20 条 · 条件义务](条文补录402.lean#L795) · [第 21 条 · 分句条件义务](条文补录602.lean#L820) · [第 22 条 · 义务](行为规范007.lean#L358) · [第 25 条 · 规定要求核对](条文补录1401.lean#L1092) · [第 26 条 · 义务](行为规范007.lean#L362) · [第 28 条 · 条件义务](条文补录402.lean#L808) · [第 29 条 · 书面方式](条文补录1202.lean#L325) · [第 32 条 · 禁止行为](条文补录002.lean#L2522) · [第 33 条 · 立即办理](条文补录1202.lean#L338) · [第 34 条 · 并列义务](条文补录402.lean#L821) · [第 35 条 · 义务与禁止](条文补录602.lean#L833) · [第 36 条 · 义务](行为规范007.lean#L366) · [第 38 条 · 依指定依据办理](条文补录1202.lean#L351) · [第 39 条 · 政策表述与资格](条文补录1902.lean#L41) · [第 40 条 · 支持事项](条文补录1502.lean#L446) · [第 41 条 · 义务](行为规范007.lean#L370) · [第 42 条 · 义务](行为规范007.lean#L374) · [第 45 条 · 义务](行为规范007.lean#L378) · [第 46 条 · 义务](行为规范007.lean#L382) · [第 47 条 · 根据实际情况办理](条文补录1801.lean#L558) · [第 48 条 · 政策表述与事项](条文补录1902.lean#L55) · [第 49 条 · 义务](行为规范007.lean#L386) · [第 50 条 · 阶段义务](条文补录501.lean#L886) · [第 51 条 · 义务](行为规范007.lean#L390) · [第 52 条 · 并列五项任务](条文补录1101.lean#L1313) · [第 53 条 · 鼓励事项](条文补录1502.lean#L460) · [第 54 条 · 县级以上职责](条文补录702.lean#L300) · [第 56 条 · 县级以上职责](条文补录702.lean#L313) · [第 57 条 · 鼓励事项](条文补录1502.lean#L474) · [第 58 条 · 政策表述与事项](条文补录1902.lean#L69) · [第 60 条 · 罚款区间](数值规则.lean#L1311) · [第 61 条 · 阶段义务](条文补录501.lean#L899) · [第 63 条 · 刑事责任分支](条文补录1002.lean#L78) |
| [江苏省民营经济促进条例](原文/江苏省民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6) | 75 | [第 2 条 · 地域和事项](条文补录302.lean#L930) · [第 4 条 · 义务](行为规范007.lean#L397) · [第 5 条 · 直接负责事项](条文补录801.lean#L1031) · [第 6 条 · 义务](行为规范007.lean#L401) · [第 8 条 · 县级以上职责](条文补录702.lean#L326) · [第 11 条 · 两项禁止](条文补录602.lean#L846) · [第 12 条 · 义务](行为规范007.lean#L405) · [第 14 条 · 义务](行为规范007.lean#L409) · [第 19 条 · 义务](行为规范007.lean#L413) · [第 20 条 · 义务](行为规范007.lean#L417) · [第 21 条 · 义务](行为规范007.lean#L421) · [第 22 条 · 义务](行为规范007.lean#L425) · [第 23 条 · 并列四项任务](条文补录1101.lean#L1326) · [第 25 条 · 义务](行为规范007.lean#L429) · [第 26 条 · 义务](行为规范007.lean#L433) · [第 27 条 · 义务](行为规范007.lean#L437) · [第 28 条 · 义务](行为规范007.lean#L441) · [第 29 条 · 义务](行为规范007.lean#L445) · [第 30 条 · 义务](行为规范007.lean#L449) · [第 31 条 · 义务](行为规范007.lean#L453) · [第 32 条 · 义务](行为规范007.lean#L457) · [第 35 条 · 义务](行为规范007.lean#L461) · [第 36 条 · 政策表述与事项](条文补录1902.lean#L83) · [第 37 条 · 政策表述与事项](条文补录1902.lean#L97) · [第 38 条 · 义务](行为规范007.lean#L465) · [第 39 条 · 义务](行为规范007.lean#L469) · [第 41 条 · 义务](行为规范007.lean#L473) · [第 43 条 · 健全或完善事项](条文补录1601.lean#L1026) · [第 44 条 · 义务](行为规范007.lean#L477) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L1039) · [第 50 条 · 义务](行为规范007.lean#L481) · [第 52 条 · 分句条件禁止](条文补录602.lean#L859) · [第 54 条 · 义务](行为规范007.lean#L485) · [第 55 条 · 义务](行为规范007.lean#L489) · [第 56 条 · 期限余量](数值规则.lean#L1326) · [第 57 条 · 义务](行为规范007.lean#L493) · [第 61 条 · 禁止](行为规范007.lean#L497) · [第 64 条 · 及时办理](条文补录1202.lean#L364) · [第 66 条 · 义务与禁止](条文补录602.lean#L872) · [第 67 条 · 县级以上职责](条文补录702.lean#L339) · [第 68 条 · 义务](行为规范007.lean#L501) · [第 69 条 · 条件禁止](条文补录402.lean#L834) · [第 71 条 · 分句条件义务](条文补录602.lean#L885) · [第 72 条 · 条件义务](条文补录402.lean#L847) · [第 73 条 · 义务](行为规范007.lean#L505) · [第 75 条 · 施行日](条文补录002.lean#L2540) |
| [江苏省气候资源保护和开发利用条例](原文/江苏省气候资源保护和开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18) | 37 | [第 3 条 · 义务](行为规范007.lean#L512) · [第 4 条 · 县级以上职责](条文补录702.lean#L352) · [第 7 条 · 义务](行为规范007.lean#L516) · [第 9 条 · 分句条件禁止](条文补录602.lean#L898) · [第 10 条 · 规定要求核对](条文补录1401.lean#L1105) · [第 11 条 · 义务](行为规范007.lean#L520) · [第 12 条 · 义务](行为规范007.lean#L524) · [第 13 条 · 义务](行为规范007.lean#L528) · [第 15 条 · 义务](行为规范007.lean#L532) · [第 20 条 · 并列义务](条文补录402.lean#L860) · [第 23 条 · 义务](行为规范007.lean#L536) · [第 24 条 · 县级以上职责](条文补录702.lean#L365) · [第 25 条 · 义务](行为规范007.lean#L540) · [第 26 条 · 义务](行为规范007.lean#L544) · [第 27 条 · 条件义务](条文补录402.lean#L873) · [第 29 条 · 县级以上职责](条文补录702.lean#L378) · [第 30 条 · 政策表述与事项](条文补录1902.lean#L111) · [第 32 条 · 义务](行为规范007.lean#L548) · [第 33 条 · 罚款区间](条文补录002.lean#L2553) · [第 34 条 · 罚款区间](数值规则.lean#L1340) · [第 35 条 · 刑事责任分支](条文补录1002.lean#L91) |
| [江苏省气象灾害防御条例](原文/江苏省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7) | 45 | [第 5 条 · 义务](行为规范007.lean#L555) · [第 6 条 · 义务](行为规范007.lean#L559) · [第 7 条 · 义务](行为规范007.lean#L563) · [第 8 条 · 义务](行为规范007.lean#L567) · [第 10 条 · 义务](行为规范007.lean#L571) · [第 11 条 · 义务](行为规范007.lean#L575) · [第 12 条 · 义务](行为规范007.lean#L579) · [第 13 条 · 义务](行为规范007.lean#L583) · [第 14 条 · 义务](行为规范007.lean#L587) · [第 15 条 · 义务](行为规范007.lean#L591) · [第 17 条 · 鼓励事项](条文补录1502.lean#L488) · [第 18 条 · 义务](行为规范007.lean#L595) · [第 19 条 · 义务](行为规范007.lean#L599) · [第 21 条 · 条件义务](条文补录402.lean#L886) · [第 22 条 · 义务](行为规范007.lean#L603) · [第 23 条 · 分句条件义务](条文补录602.lean#L911) · [第 26 条 · 阶段义务](条文补录501.lean#L912) · [第 27 条 · 义务](行为规范007.lean#L607) · [第 30 条 · 义务](行为规范007.lean#L611) · [第 32 条 · 义务](行为规范007.lean#L615) · [第 33 条 · 义务](行为规范007.lean#L619) · [第 34 条 · 义务](行为规范007.lean#L623) · [第 36 条 · 义务](行为规范007.lean#L627) · [第 37 条 · 数量下限](条文补录101.lean#L1834) · [第 38 条 · 罚款区间](条文补录003.lean#L14) · [第 39 条 · 罚款区间](条文补录003.lean#L27) · [第 41 条 · 任一情形](条文补录003.lean#L40) · [第 42 条 · 罚款区间](数值规则.lean#L1353) |
| [江苏省水上搜寻救助条例](原文/江苏省水上搜寻救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd) | 45 | [第 2 条 · 地域和事项](条文补录302.lean#L946) · [第 5 条 · 义务](行为规范007.lean#L634) · [第 10 条 · 义务](行为规范007.lean#L638) · [第 11 条 · 分项义务](条文补录302.lean#L963) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L1052) · [第 13 条 · 分项义务](条文补录302.lean#L985) · [第 15 条 · 义务](行为规范007.lean#L642) · [第 16 条 · 鼓励事项](条文补录1502.lean#L502) · [第 18 条 · 条件义务](条文补录402.lean#L899) · [第 20 条 · 义务](行为规范007.lean#L646) · [第 21 条 · 普遍禁止](条文补录702.lean#L391) · [第 23 条 · 条件义务](条文补录402.lean#L912) · [第 24 条 · 立即办理](条文补录1202.lean#L377) · [第 27 条 · 立即办理](条文补录1202.lean#L390) · [第 28 条 · 普遍禁止](条文补录702.lean#L404) · [第 30 条 · 分句条件义务](条文补录602.lean#L924) · [第 31 条 · 及时办理](条文补录1202.lean#L403) · [第 32 条 · 分句条件义务](条文补录602.lean#L937) · [第 34 条 · 条件义务](条文补录402.lean#L925) · [第 35 条 · 普遍禁止](条文补录702.lean#L417) · [第 36 条 · 义务](行为规范007.lean#L650) · [第 37 条 · 刑事责任分支](条文补录1002.lean#L104) · [第 38 条 · 任一情形](条文补录003.lean#L56) · [第 39 条 · 罚款区间](数值规则.lean#L1366) · [第 40 条 · 刑事责任分支](条文补录1002.lean#L117) · [第 45 条 · 施行日](条文补录003.lean#L75) |
| [江苏省水土保持条例](原文/江苏省水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a) | 37 | [第 4 条 · 义务](行为规范007.lean#L657) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L430) · [第 6 条 · 义务](行为规范007.lean#L661) · [第 8 条 · 义务](行为规范007.lean#L665) · [第 9 条 · 义务](行为规范007.lean#L669) · [第 10 条 · 数量下限](条文补录101.lean#L1847) · [第 12 条 · 义务](行为规范007.lean#L673) · [第 13 条 · 条件义务](条文补录402.lean#L964) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1261) · [第 16 条 · 义务](行为规范007.lean#L677) · [第 21 条 · 条件义务](条文补录402.lean#L977) · [第 22 条 · 义务](行为规范007.lean#L681) · [第 24 条 · 规定要求核对](条文补录1401.lean#L1118) · [第 25 条 · 义务](行为规范007.lean#L685) · [第 27 条 · 条件义务](条文补录402.lean#L990) · [第 28 条 · 义务](行为规范007.lean#L689) · [第 30 条 · 义务](行为规范007.lean#L693) · [第 32 条 · 普遍禁止](条文补录702.lean#L443) · [第 33 条 · 义务](行为规范007.lean#L697) · [第 34 条 · 罚款区间](数值规则.lean#L1385) · [第 35 条 · 罚款区间](条文补录003.lean#L88) · [第 36 条 · 任一情形](条文补录003.lean#L101) |
| [江苏省水域治安管理条例](原文/江苏省水域治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8) | 45 | [第 2 条 · 地域和事项](条文补录302.lean#L1022) · [第 3 条 · 义务](行为规范007.lean#L704) · [第 5 条 · 职责分工事项](条文补录801.lean#L1046) · [第 6 条 · 义务](行为规范007.lean#L708) · [第 7 条 · 义务](行为规范007.lean#L712) · [第 8 条 · 义务](行为规范007.lean#L716) · [第 9 条 · 义务](行为规范007.lean#L720) · [第 13 条 · 条件禁止](条文补录402.lean#L1003) · [第 17 条 · 义务](行为规范007.lean#L724) · [第 18 条 · 数量下限](条文补录101.lean#L1859) · [第 20 条 · 义务](行为规范007.lean#L728) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L1065) · [第 26 条 · 义务](行为规范007.lean#L732) · [第 27 条 · 义务](行为规范007.lean#L736) · [第 29 条 · 条件许可行为](条文补录901.lean#L1793) · [第 30 条 · 列举情形之一](条文补录302.lean#L1038) · [第 33 条 · 禁止行为](条文补录003.lean#L121) · [第 36 条 · 罚款区间](条文补录003.lean#L144) · [第 37 条 · 罚款区间](条文补录003.lean#L158) · [第 38 条 · 罚款区间](条文补录003.lean#L172) · [第 39 条 · 罚款区间](条文补录003.lean#L186) · [第 40 条 · 罚款区间](数值规则.lean#L1398) · [第 41 条 · 罚款区间](条文补录003.lean#L199) |
| [江苏省水库管理条例](原文/江苏省水库管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3) | 46 | [第 3 条 · 各级职责](条文补录702.lean#L456) · [第 4 条 · 县级以上职责](条文补录702.lean#L469) · [第 5 条 · 规划方案核对](条文补录1401.lean#L1131) · [第 10 条 · 条件义务](条文补录402.lean#L1016) · [第 11 条 · 加强工作](条文补录1701.lean#L597) · [第 12 条 · 义务](行为规范007.lean#L743) · [第 13 条 · 并列义务](条文补录402.lean#L1029) · [第 15 条 · 直接负责事项](条文补录801.lean#L1061) · [第 17 条 · 任一情形](条文补录003.lean#L213) · [第 18 条 · 任一情形](条文补录003.lean#L229) · [第 19 条 · 及时办理](条文补录1202.lean#L416) · [第 20 条 · 阶段义务](条文补录501.lean#L925) · [第 22 条 · 并列义务](条文补录402.lean#L1042) · [第 24 条 · 并列义务](条文补录402.lean#L1055) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1274) · [第 28 条 · 数量上限](条文补录101.lean#L1870) · [第 29 条 · 义务](行为规范007.lean#L747) · [第 30 条 · 义务](行为规范007.lean#L751) · [第 31 条 · 义务](行为规范007.lean#L755) · [第 32 条 · 义务](行为规范007.lean#L759) · [第 34 条 · 义务](行为规范007.lean#L763) · [第 36 条 · 义务](行为规范007.lean#L767) · [第 38 条 · 加强工作](条文补录1701.lean#L610) · [第 39 条 · 规定要求核对](条文补录1401.lean#L1144) · [第 40 条 · 法律法规转致](条文补录1002.lean#L169) · [第 41 条 · 罚款区间](数值规则.lean#L1411) · [第 42 条 · 任一情形](条文补录003.lean#L246) |
| [江苏省水文条例](原文/江苏省水文条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9) | 35 | [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1078) · [第 5 条 · 义务](行为规范007.lean#L774) · [第 6 条 · 义务](行为规范007.lean#L778) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L571) · [第 8 条 · 条件义务](条文补录402.lean#L1068) · [第 10 条 · 分项义务](条文补录302.lean#L1059) · [第 11 条 · 阶段义务](条文补录501.lean#L938) · [第 12 条 · 两项禁止](条文补录602.lean#L950) · [第 13 条 · 义务](行为规范007.lean#L782) · [第 14 条 · 并列两项任务](条文补录1101.lean#L1339) · [第 15 条 · 并列两项任务](条文补录1101.lean#L1352) · [第 16 条 · 义务](行为规范007.lean#L786) · [第 17 条 · 义务](行为规范007.lean#L790) · [第 18 条 · 依指定依据办理](条文补录1202.lean#L429) · [第 19 条 · 普遍禁止](条文补录702.lean#L482) · [第 20 条 · 义务](行为规范007.lean#L794) · [第 25 条 · 条件义务](条文补录402.lean#L1081) · [第 27 条 · 两项禁止](条文补录602.lean#L963) · [第 29 条 · 义务](行为规范007.lean#L798) · [第 31 条 · 依指定依据办理](条文补录1202.lean#L442) · [第 33 条 · 罚款区间](数值规则.lean#L1427) · [第 34 条 · 罚款区间](条文补录003.lean#L265) |
| [江苏省水污染防治条例](原文/江苏省水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a) | 84 | [第 4 条 · 义务](行为规范007.lean#L805) · [第 5 条 · 职责分工事项](条文补录801.lean#L1076) · [第 6 条 · 义务](行为规范007.lean#L809) · [第 8 条 · 规定要求核对](条文补录1401.lean#L1157) · [第 9 条 · 义务](行为规范007.lean#L813) · [第 10 条 · 各级职责](条文补录702.lean#L495) · [第 11 条 · 义务](行为规范007.lean#L817) · [第 12 条 · 义务](行为规范007.lean#L821) · [第 13 条 · 条件义务](条文补录402.lean#L1094) · [第 16 条 · 条件义务](条文补录402.lean#L1107) · [第 18 条 · 分句条件义务](条文补录602.lean#L976) · [第 20 条 · 义务](行为规范007.lean#L825) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1287) · [第 22 条 · 分句条件义务](条文补录602.lean#L989) · [第 23 条 · 义务](行为规范007.lean#L829) · [第 24 条 · 分句条件义务](条文补录602.lean#L1002) · [第 25 条 · 条件义务](条文补录402.lean#L1120) · [第 26 条 · 分句条件义务](条文补录602.lean#L1015) · [第 27 条 · 义务](行为规范007.lean#L833) · [第 29 条 · 义务](行为规范007.lean#L837) · [第 30 条 · 义务](行为规范007.lean#L841) · [第 31 条 · 义务](行为规范007.lean#L845) · [第 33 条 · 条件义务](条文补录402.lean#L1133) · [第 34 条 · 义务](行为规范007.lean#L849) · [第 39 条 · 义务](行为规范007.lean#L853) · [第 40 条 · 义务](行为规范007.lean#L857) · [第 41 条 · 义务](行为规范007.lean#L861) · [第 42 条 · 义务](行为规范007.lean#L865) · [第 43 条 · 条件义务](条文补录402.lean#L1146) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L1300) · [第 47 条 · 分句条件义务](条文补录602.lean#L1028) · [第 48 条 · 鼓励事项](条文补录1502.lean#L516) · [第 51 条 · 并列两项任务](条文补录1101.lean#L1365) · [第 52 条 · 义务](行为规范007.lean#L869) · [第 53 条 · 义务](行为规范007.lean#L873) · [第 54 条 · 义务](行为规范007.lean#L877) · [第 55 条 · 组织开展活动](条文补录1701.lean#L623) · [第 57 条 · 义务](行为规范007.lean#L881) · [第 58 条 · 规定要求核对](条文补录1401.lean#L1170) · [第 59 条 · 义务](行为规范007.lean#L885) · [第 60 条 · 义务](行为规范007.lean#L889) · [第 61 条 · 义务](行为规范007.lean#L893) · [第 64 条 · 依指定依据办理](条文补录1202.lean#L455) · [第 66 条 · 加强工作](条文补录1701.lean#L636) · [第 67 条 · 义务](行为规范007.lean#L897) · [第 70 条 · 义务](行为规范007.lean#L901) · [第 71 条 · 义务](行为规范007.lean#L905) · [第 73 条 · 义务](行为规范007.lean#L909) · [第 74 条 · 条件下的两项义务](条文补录602.lean#L1041) · [第 75 条 · 条件义务](条文补录402.lean#L1159) · [第 77 条 · 罚款区间](数值规则.lean#L1443) · [第 78 条 · 罚款区间](条文补录003.lean#L282) · [第 79 条 · 罚款区间](条文补录003.lean#L295) · [第 80 条 · 罚款区间](条文补录003.lean#L308) · [第 81 条 · 条件义务](条文补录402.lean#L1172) · [第 82 条 · 刑事责任分支](条文补录1002.lean#L182) · [第 83 条 · 规定要求核对](条文补录1401.lean#L1183) |
| [江苏省水资源管理条例](原文/江苏省水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef) | 50 | [第 4 条 · 义务](行为规范007.lean#L916) · [第 5 条 · 直接负责事项](条文补录801.lean#L1091) · [第 11 条 · 鼓励事项](条文补录1502.lean#L530) · [第 15 条 · 义务](行为规范007.lean#L920) · [第 16 条 · 条件下的两项禁止](条文补录602.lean#L1054) · [第 17 条 · 条件义务](条文补录402.lean#L1185) · [第 19 条 · 义务](行为规范007.lean#L924) · [第 20 条 · 并列义务](条文补录402.lean#L1198) · [第 21 条 · 义务](行为规范007.lean#L928) · [第 22 条 · 义务](行为规范007.lean#L932) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1313) · [第 25 条 · 义务](行为规范007.lean#L936) · [第 26 条 · 义务](行为规范007.lean#L940) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1326) · [第 31 条 · 义务](行为规范007.lean#L944) · [第 32 条 · 主体权利行使](条文补录901.lean#L1806) · [第 33 条 · 义务](行为规范007.lean#L948) · [第 37 条 · 并列三项任务](条文补录1101.lean#L1378) · [第 38 条 · 擅自行为限制](条文补录1301.lean#L1339) · [第 39 条 · 义务](行为规范007.lean#L952) · [第 41 条 · 依指定依据办理](条文补录1202.lean#L468) · [第 42 条 · 法律法规转致](条文补录1002.lean#L195) · [第 45 条 · 罚款区间](数值规则.lean#L1456) · [第 47 条 · 罚款区间](条文补录003.lean#L321) · [第 48 条 · 罚款区间](条文补录003.lean#L337) |
| [江苏省水路交通运输条例](原文/江苏省水路交通运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885) | 76 | [第 2 条 · 地域和事项](条文补录302.lean#L1080) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1196) · [第 4 条 · 义务](行为规范007.lean#L959) · [第 6 条 · 义务](行为规范007.lean#L963) · [第 7 条 · 义务](行为规范007.lean#L967) · [第 9 条 · 规划方案核对](条文补录1401.lean#L1209) · [第 10 条 · 县级以上职责](条文补录702.lean#L508) · [第 14 条 · 义务](行为规范007.lean#L971) · [第 15 条 · 义务](行为规范007.lean#L975) · [第 18 条 · 数量上限](条文补录101.lean#L1882) · [第 19 条 · 义务](行为规范007.lean#L979) · [第 20 条 · 义务](行为规范007.lean#L983) · [第 24 条 · 规定要求核对](条文补录1401.lean#L1222) · [第 27 条 · 义务](行为规范007.lean#L987) · [第 28 条 · 依指定依据办理](条文补录1202.lean#L481) · [第 29 条 · 禁止行为](条文补录003.lean#L350) · [第 30 条 · 禁止行为](条文补录003.lean#L371) · [第 31 条 · 任一情形](条文补录003.lean#L391) · [第 35 条 · 依指定依据办理](条文补录1202.lean#L494) · [第 37 条 · 义务](行为规范007.lean#L991) · [第 38 条 · 并列两项任务](条文补录1101.lean#L1391) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 40 条 · 任一情形](条文补录003.lean#L407) · [第 41 条 · 义务](行为规范007.lean#L995) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L597) · [第 44 条 · 义务](行为规范007.lean#L999) · [第 47 条 · 分句条件义务](条文补录602.lean#L1067) · [第 49 条 · 禁止行为](条文补录003.lean#L426) · [第 50 条 · 分句条件禁止](条文补录602.lean#L1080) · [第 51 条 · 日数余量](条文补录003.lean#L448) · [第 53 条 · 并列三项任务](条文补录1101.lean#L1404) · [第 55 条 · 政策表述与事项](条文补录1902.lean#L125) · [第 56 条 · 义务](行为规范007.lean#L1003) · [第 57 条 · 义务](行为规范007.lean#L1007) · [第 58 条 · 义务](行为规范007.lean#L1011) · [第 60 条 · 义务](行为规范007.lean#L1015) · [第 63 条 · 义务](行为规范007.lean#L1019) · [第 66 条 · 义务](行为规范007.lean#L1023) · [第 67 条 · 义务](行为规范007.lean#L1027) · [第 68 条 · 罚款区间](条文补录003.lean#L462) · [第 69 条 · 任一情形](条文补录003.lean#L483) · [第 70 条 · 罚款区间](数值规则.lean#L1469) |
| [江苏省河道管理条例](原文/江苏省河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626) | 58 | [第 2 条 · 地域和事项](条文补录302.lean#L1097) · [第 4 条 · 义务](行为规范007.lean#L1034) · [第 5 条 · 职责分工事项](条文补录801.lean#L1106) · [第 6 条 · 乡镇和街道职责](条文补录702.lean#L521) · [第 8 条 · 主体权利行使](条文补录901.lean#L1819) · [第 11 条 · 义务](行为规范007.lean#L1038) · [第 12 条 · 依指定依据办理](条文补录1202.lean#L507) · [第 13 条 · 义务](行为规范007.lean#L1042) · [第 14 条 · 义务](行为规范007.lean#L1046) · [第 15 条 · 义务](行为规范007.lean#L1050) · [第 16 条 · 义务](行为规范007.lean#L1054) · [第 17 条 · 义务](行为规范007.lean#L1058) · [第 18 条 · 义务](行为规范007.lean#L1062) · [第 19 条 · 条件下的两项义务](条文补录602.lean#L1093) · [第 20 条 · 义务](行为规范007.lean#L1066) · [第 21 条 · 义务](行为规范007.lean#L1070) · [第 22 条 · 义务](行为规范007.lean#L1074) · [第 23 条 · 义务](行为规范007.lean#L1078) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1352) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1365) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1378) · [第 29 条 · 义务](行为规范007.lean#L1082) · [第 31 条 · 条件义务](条文补录402.lean#L1211) · [第 32 条 · 条件义务](条文补录402.lean#L1224) · [第 36 条 · 规划方案核对](条文补录1401.lean#L1235) · [第 38 条 · 义务](行为规范007.lean#L1086) · [第 39 条 · 直接负责事项](条文补录801.lean#L1121) · [第 40 条 · 许可条件与依据](条文补录2101.lean#L298) · [第 41 条 · 分句条件义务](条文补录602.lean#L1106) · [第 42 条 · 条件义务](条文补录402.lean#L1237) · [第 44 条 · 依指定依据办理](条文补录1202.lean#L520) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L1391) · [第 47 条 · 罚款区间](数值规则.lean#L1483) · [第 48 条 · 罚款区间](条文补录003.lean#L502) · [第 49 条 · 罚款区间](条文补录003.lean#L516) · [第 50 条 · 罚款区间](条文补录003.lean#L530) · [第 51 条 · 罚款区间](条文补录003.lean#L544) · [第 52 条 · 罚款区间](条文补录003.lean#L557) · [第 53 条 · 罚款区间](条文补录003.lean#L570) · [第 54 条 · 罚款区间](条文补录003.lean#L586) · [第 55 条 · 罚款区间](条文补录003.lean#L602) |
| [江苏省法律援助条例](原文/江苏省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c) | 50 | [第 2 条 · 地域和事项](条文补录302.lean#L1113) · [第 4 条 · 义务](行为规范008.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1902.lean#L139) · [第 9 条 · 义务](行为规范008.lean#L16) · [第 11 条 · 义务](行为规范008.lean#L20) · [第 14 条 · 会同办理](条文补录1202.lean#L533) · [第 15 条 · 义务](行为规范008.lean#L24) · [第 20 条 · 任一情形](条文补录003.lean#L616) · [第 21 条 · 分句条件义务](条文补录602.lean#L1119) · [第 23 条 · 义务](行为规范008.lean#L28) · [第 25 条 · 主体许可行为](条文补录902.lean#L12) · [第 28 条 · 分句条件义务](条文补录602.lean#L1132) · [第 30 条 · 任一情形](条文补录003.lean#L634) · [第 31 条 · 期限余量](数值规则.lean#L1496) · [第 32 条 · 及时办理](条文补录1202.lean#L546) · [第 33 条 · 阶段禁止](条文补录501.lean#L951) · [第 34 条 · 义务](行为规范008.lean#L32) · [第 35 条 · 日数余量](条文补录003.lean#L650) · [第 36 条 · 义务](行为规范008.lean#L36) · [第 37 条 · 义务](行为规范008.lean#L40) · [第 39 条 · 义务](行为规范008.lean#L44) · [第 40 条 · 条件义务](条文补录402.lean#L1250) · [第 43 条 · 义务](行为规范008.lean#L48) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L1091) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L1104) · [第 46 条 · 义务](行为规范008.lean#L52) · [第 49 条 · 刑事责任分支](条文补录1002.lean#L208) · [第 50 条 · 施行日](条文补录003.lean#L664) |
| [江苏省洪泽湖保护条例](原文/江苏省洪泽湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a) | 56 | [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1117) · [第 6 条 · 义务](行为规范008.lean#L59) · [第 7 条 · 鼓励与支持事项](条文补录1502.lean#L544) · [第 8 条 · 义务](行为规范008.lean#L63) · [第 11 条 · 义务](行为规范008.lean#L67) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L610) · [第 14 条 · 分项禁止](条文补录302.lean#L1130) · [第 15 条 · 义务](行为规范008.lean#L71) · [第 16 条 · 义务](行为规范008.lean#L75) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1404) · [第 18 条 · 规划方案核对](条文补录1401.lean#L1248) · [第 19 条 · 直接负责事项](条文补录801.lean#L1136) · [第 20 条 · 义务](行为规范008.lean#L79) · [第 21 条 · 并列义务](条文补录402.lean#L1263) · [第 23 条 · 义务](行为规范008.lean#L83) · [第 24 条 · 义务](行为规范008.lean#L87) · [第 25 条 · 义务](行为规范008.lean#L91) · [第 27 条 · 条件义务](条文补录402.lean#L1276) · [第 28 条 · 义务](行为规范008.lean#L95) · [第 29 条 · 义务](行为规范008.lean#L99) · [第 30 条 · 义务](行为规范008.lean#L103) · [第 32 条 · 义务](行为规范008.lean#L107) · [第 34 条 · 许可条件与依据](条文补录2101.lean#L311) · [第 35 条 · 组织开展活动](条文补录1701.lean#L649) · [第 36 条 · 许可条件与依据](条文补录2101.lean#L324) · [第 37 条 · 义务](行为规范008.lean#L111) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L1417) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L1430) · [第 40 条 · 义务](行为规范008.lean#L115) · [第 41 条 · 义务](行为规范008.lean#L119) · [第 42 条 · 义务](行为规范008.lean#L123) · [第 43 条 · 义务](行为规范008.lean#L127) · [第 44 条 · 义务](行为规范008.lean#L131) · [第 45 条 · 加强工作](条文补录1701.lean#L662) · [第 46 条 · 根据实际情况办理](条文补录1801.lean#L623) · [第 47 条 · 义务](行为规范008.lean#L135) · [第 48 条 · 义务](行为规范008.lean#L139) · [第 49 条 · 法律法规转致](条文补录1002.lean#L221) · [第 50 条 · 刑事责任分支](条文补录1002.lean#L234) · [第 51 条 · 罚款区间](数值规则.lean#L1509) · [第 53 条 · 义务](行为规范008.lean#L143) |
| [江苏省测绘地理信息条例](原文/江苏省测绘地理信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594) | 64 | [第 3 条 · 义务](行为规范008.lean#L150) · [第 5 条 · 义务](行为规范008.lean#L154) · [第 6 条 · 直接负责事项](条文补录801.lean#L1151) · [第 7 条 · 并列义务](条文补录402.lean#L1289) · [第 8 条 · 义务](行为规范008.lean#L158) · [第 9 条 · 义务](行为规范008.lean#L162) · [第 12 条 · 条件义务](条文补录402.lean#L1302) · [第 13 条 · 义务](行为规范008.lean#L166) · [第 14 条 · 条件义务](条文补录402.lean#L1315) · [第 16 条 · 条件义务](条文补录402.lean#L1328) · [第 19 条 · 条件义务](条文补录402.lean#L1341) · [第 20 条 · 条件义务](条文补录402.lean#L1354) · [第 22 条 · 条件下的两项义务](条文补录602.lean#L1145) · [第 23 条 · 规定要求核对](条文补录1401.lean#L1261) · [第 25 条 · 义务](行为规范008.lean#L170) · [第 27 条 · 加强工作](条文补录1701.lean#L675) · [第 28 条 · 依指定依据办理](条文补录1202.lean#L559) · [第 29 条 · 义务](行为规范008.lean#L174) · [第 30 条 · 分句条件义务](条文补录602.lean#L1158) · [第 31 条 · 工作日数余量](条文补录003.lean#L677) · [第 32 条 · 义务](行为规范008.lean#L178) · [第 34 条 · 义务](行为规范008.lean#L182) · [第 35 条 · 义务](行为规范008.lean#L186) · [第 36 条 · 组织活动](条文补录1701.lean#L688) · [第 37 条 · 并列义务](条文补录402.lean#L1367) · [第 38 条 · 禁止](行为规范008.lean#L190) · [第 40 条 · 义务](行为规范008.lean#L194) · [第 41 条 · 义务](行为规范008.lean#L198) · [第 43 条 · 义务](行为规范008.lean#L202) · [第 44 条 · 分句条件义务](条文补录602.lean#L1171) · [第 45 条 · 义务](行为规范008.lean#L206) · [第 48 条 · 禁止](行为规范008.lean#L210) · [第 49 条 · 条件义务](条文补录402.lean#L1380) · [第 50 条 · 工作日数余量](条文补录003.lean#L691) · [第 51 条 · 义务](行为规范008.lean#L214) · [第 52 条 · 义务](行为规范008.lean#L218) · [第 53 条 · 逐年办理](条文补录1202.lean#L572) · [第 54 条 · 义务](行为规范008.lean#L222) · [第 55 条 · 义务](行为规范008.lean#L226) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L1130) · [第 57 条 · 刑事责任分支](条文补录1002.lean#L247) · [第 58 条 · 罚款区间](数值规则.lean#L1524) · [第 59 条 · 罚款区间](条文补录003.lean#L704) · [第 60 条 · 罚款区间](条文补录003.lean#L717) |
| [江苏省海域使用管理条例](原文/江苏省海域使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5) | 44 | [第 5 条 · 并列三项任务](条文补录1101.lean#L1417) · [第 7 条 · 义务](行为规范008.lean#L233) · [第 10 条 · 期限余量](数值规则.lean#L1537) · [第 11 条 · 义务](行为规范008.lean#L237) · [第 16 条 · 工作日数余量](条文补录003.lean#L730) · [第 18 条 · 义务](行为规范008.lean#L241) · [第 25 条 · 条件禁止](条文补录402.lean#L1393) · [第 27 条 · 加强工作](条文补录1701.lean#L701) · [第 29 条 · 分项义务](条文补录302.lean#L1153) · [第 30 条 · 规定要求核对](条文补录1401.lean#L1274) · [第 33 条 · 阶段义务](条文补录501.lean#L964) · [第 34 条 · 义务](行为规范008.lean#L245) · [第 36 条 · 倍数罚款](条文补录101.lean#L1896) · [第 38 条 · 倍数罚款](条文补录101.lean#L1910) · [第 39 条 · 罚款区间](条文补录003.lean#L745) · [第 40 条 · 分句条件义务](条文补录602.lean#L1184) |
| [江苏省海洋环境保护条例](原文/江苏省海洋环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0) | 38 | [第 4 条 · 义务](行为规范008.lean#L252) · [第 5 条 · 条件义务](条文补录402.lean#L1406) · [第 6 条 · 逐年办理](条文补录1202.lean#L585) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1430) · [第 8 条 · 义务](行为规范008.lean#L256) · [第 10 条 · 义务](行为规范008.lean#L260) · [第 11 条 · 义务](行为规范008.lean#L264) · [第 12 条 · 义务](行为规范008.lean#L268) · [第 13 条 · 义务](行为规范008.lean#L272) · [第 14 条 · 义务](行为规范008.lean#L276) · [第 16 条 · 义务](行为规范008.lean#L280) · [第 18 条 · 义务](行为规范008.lean#L284) · [第 19 条 · 分句条件义务](条文补录602.lean#L1197) · [第 20 条 · 义务](行为规范008.lean#L288) · [第 21 条 · 条件下的两项义务](条文补录602.lean#L1210) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1443) · [第 25 条 · 义务](行为规范008.lean#L292) · [第 33 条 · 法律行政法规转致](条文补录1002.lean#L260) · [第 34 条 · 罚款区间](条文补录003.lean#L758) · [第 35 条 · 罚款区间](条文补录003.lean#L771) · [第 36 条 · 罚款区间](数值规则.lean#L1552) |
| [江苏省海洋经济促进条例](原文/江苏省海洋经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9) | 52 | [第 7 条 · 县级以上职责](条文补录702.lean#L534) · [第 8 条 · 健全或完善事项](条文补录1601.lean#L1143) · [第 10 条 · 义务](行为规范002.lean#L253) · [第 11 条 · 鼓励与支持事项](条文补录1502.lean#L558) · [第 14 条 · 政策表述与事项](条文补录1902.lean#L153) · [第 15 条 · 义务](行为规范002.lean#L257) · [第 16 条 · 义务](行为规范002.lean#L261) · [第 18 条 · 义务](行为规范002.lean#L265) · [第 19 条 · 义务](行为规范002.lean#L269) · [第 20 条 · 义务](行为规范002.lean#L273) · [第 23 条 · 义务](行为规范002.lean#L277) · [第 25 条 · 义务](行为规范002.lean#L281) · [第 26 条 · 义务](行为规范002.lean#L285) · [第 27 条 · 义务](行为规范002.lean#L289) · [第 28 条 · 义务](行为规范002.lean#L293) · [第 31 条 · 义务](行为规范002.lean#L297) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L1156) · [第 35 条 · 义务](行为规范002.lean#L301) · [第 38 条 · 义务](行为规范002.lean#L305) · [第 39 条 · 鼓励事项](条文补录1502.lean#L572) · [第 41 条 · 义务](行为规范002.lean#L309) · [第 42 条 · 义务](行为规范002.lean#L313) · [第 44 条 · 支持事项](条文补录1502.lean#L586) · [第 47 条 · 义务](行为规范002.lean#L317) · [第 48 条 · 义务](行为规范002.lean#L321) · [第 49 条 · 义务](行为规范002.lean#L325) · [第 50 条 · 并列四项任务](条文补录1101.lean#L1443) · [第 51 条 · 义务](行为规范002.lean#L329) |
| [江苏省消费者权益保护条例](原文/江苏省消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11) | 66 | [第 4 条 · 并列三项任务](条文补录1101.lean#L1456) · [第 5 条 · 主体权利行使](条文补录902.lean#L25) · [第 7 条 · 分句条件义务](条文补录602.lean#L1223) · [第 9 条 · 及时办理](条文补录1202.lean#L598) · [第 12 条 · 条件下的两项义务](条文补录602.lean#L1236) · [第 13 条 · 阶段义务](条文补录501.lean#L977) · [第 14 条 · 条件许可行为](条文补录902.lean#L38) · [第 15 条 · 分句条件义务](条文补录602.lean#L1249) · [第 16 条 · 规定要求核对](条文补录1401.lean#L1287) · [第 17 条 · 立即办理](条文补录1202.lean#L611) · [第 19 条 · 数量下限](条文补录101.lean#L1927) · [第 20 条 · 期限余量](数值规则.lean#L1565) · [第 23 条 · 任一情形](条文补录003.lean#L784) · [第 24 条 · 任一情形](条文补录003.lean#L804) · [第 25 条 · 任一情形](条文补录003.lean#L824) · [第 27 条 · 条件义务](条文补录402.lean#L1419) · [第 28 条 · 日数余量](条文补录003.lean#L843) · [第 31 条 · 日数余量](条文补录003.lean#L859) · [第 33 条 · 分句条件义务](条文补录602.lean#L1262) · [第 34 条 · 阶段义务](条文补录501.lean#L990) · [第 35 条 · 义务](行为规范008.lean#L299) · [第 36 条 · 义务](行为规范008.lean#L303) · [第 37 条 · 义务](行为规范008.lean#L307) · [第 39 条 · 数量下限](条文补录101.lean#L1939) · [第 41 条 · 条件下的两项义务](条文补录602.lean#L1275) · [第 42 条 · 任一情形](条文补录003.lean#L874) · [第 43 条 · 条件权利行使](条文补录902.lean#L51) · [第 45 条 · 义务](行为规范008.lean#L311) · [第 46 条 · 并列三项任务](条文补录1101.lean#L1469) · [第 48 条 · 义务](行为规范008.lean#L315) · [第 52 条 · 分项义务](条文补录302.lean#L1177) · [第 53 条 · 主体许可行为](条文补录902.lean#L64) · [第 54 条 · 工作日数余量](条文补录003.lean#L892) · [第 55 条 · 许可条件与完整事项](条文补录2101.lean#L337) · [第 56 条 · 鼓励事项](条文补录1502.lean#L600) · [第 57 条 · 工作日数余量](条文补录003.lean#L906) · [第 58 条 · 工作日数余量](条文补录003.lean#L919) · [第 59 条 · 法律转致](条文补录1002.lean#L273) · [第 61 条 · 罚款区间](条文补录003.lean#L933) · [第 62 条 · 罚款区间](条文补录003.lean#L949) · [第 63 条 · 罚款区间](条文补录003.lean#L962) · [第 64 条 · 刑事责任分支](条文补录1002.lean#L286) |
| [江苏省消防条例](原文/江苏省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61) | 94 | [第 2 条 · 地域和事项](条文补录302.lean#L1198) · [第 4 条 · 直接负责事项](条文补录801.lean#L1166) · [第 5 条 · 义务](行为规范008.lean#L322) · [第 6 条 · 普遍义务](条文补录702.lean#L547) · [第 12 条 · 分项义务](条文补录302.lean#L1214) · [第 16 条 · 各级职责](条文补录702.lean#L560) · [第 18 条 · 分项义务](条文补录302.lean#L1234) · [第 20 条 · 清单义务适用](条文补录2001.lean#L195) · [第 21 条 · 义务](行为规范008.lean#L326) · [第 24 条 · 义务](行为规范008.lean#L330) · [第 28 条 · 标准规范核对](条文补录1401.lean#L1300) · [第 29 条 · 条件义务](条文补录402.lean#L1432) · [第 30 条 · 条件义务](条文补录402.lean#L1445) · [第 31 条 · 义务](行为规范008.lean#L334) · [第 32 条 · 乡镇和街道职责](条文补录702.lean#L573) · [第 35 条 · 规定要求核对](条文补录1401.lean#L1313) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 38 条 · 县级以上职责](条文补录702.lean#L586) · [第 40 条 · 条件义务](条文补录402.lean#L1458) · [第 42 条 · 及时办理](条文补录1202.lean#L624) · [第 43 条 · 分句条件义务](条文补录602.lean#L1288) · [第 45 条 · 阶段义务](条文补录501.lean#L1003) · [第 50 条 · 分句条件义务](条文补录602.lean#L1301) · [第 51 条 · 义务](行为规范008.lean#L338) · [第 52 条 · 规定要求核对](条文补录1401.lean#L1326) · [第 53 条 · 直接禁止行为](条文补录1301.lean#L1456) · [第 55 条 · 义务](行为规范008.lean#L342) · [第 56 条 · 周期办理](条文补录1202.lean#L637) · [第 58 条 · 义务](行为规范008.lean#L346) · [第 60 条 · 义务](行为规范008.lean#L350) · [第 61 条 · 并列两项任务](条文补录1101.lean#L1482) · [第 62 条 · 义务](行为规范008.lean#L354) · [第 63 条 · 建立或设立事项](条文补录1601.lean#L1169) · [第 64 条 · 义务](行为规范008.lean#L358) · [第 65 条 · 立即办理](条文补录1202.lean#L650) · [第 66 条 · 阶段义务](条文补录501.lean#L1016) · [第 68 条 · 分句条件义务](条文补录602.lean#L1314) · [第 69 条 · 义务](行为规范008.lean#L362) · [第 70 条 · 数量下限](条文补录101.lean#L1952) · [第 74 条 · 义务](行为规范008.lean#L366) · [第 76 条 · 法律行政法规转致](条文补录1002.lean#L299) · [第 77 条 · 罚款区间](条文补录003.lean#L979) · [第 78 条 · 罚款区间](条文补录003.lean#L992) · [第 79 条 · 罚款区间](条文补录003.lean#L1006) · [第 80 条 · 罚款区间](条文补录003.lean#L1019) · [第 82 条 · 罚款区间](条文补录003.lean#L1032) · [第 83 条 · 罚款区间](条文补录003.lean#L1045) · [第 84 条 · 罚款区间](条文补录003.lean#L1061) · [第 85 条 · 罚款区间](条文补录003.lean#L1074) · [第 86 条 · 罚款区间](数值规则.lean#L1578) · [第 87 条 · 罚款区间](条文补录003.lean#L1087) · [第 88 条 · 罚款区间](条文补录003.lean#L1100) · [第 89 条 · 罚款区间](条文补录003.lean#L1113) · [第 90 条 · 刑事责任分支](条文补录1002.lean#L312) · [第 91 条 · 列举情形之一](条文补录302.lean#L1254) |
| [江苏省渔业港口和渔业船舶管理条例](原文/江苏省渔业港口和渔业船舶管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242) | 53 | [第 3 条 · 县级以上职责](条文补录702.lean#L599) · [第 4 条 · 义务](行为规范008.lean#L373) · [第 6 条 · 义务](行为规范008.lean#L377) · [第 7 条 · 规划方案核对](条文补录1401.lean#L1339) · [第 9 条 · 鼓励事项](条文补录1502.lean#L614) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L363) · [第 11 条 · 义务](行为规范008.lean#L381) · [第 14 条 · 禁止](行为规范008.lean#L385) · [第 18 条 · 义务](行为规范008.lean#L389) · [第 19 条 · 义务](行为规范008.lean#L393) · [第 20 条 · 条件义务](条文补录402.lean#L1471) · [第 21 条 · 义务](行为规范008.lean#L397) · [第 25 条 · 义务](行为规范008.lean#L401) · [第 27 条 · 义务](行为规范008.lean#L405) · [第 31 条 · 条件义务](条文补录402.lean#L1484) · [第 32 条 · 义务](行为规范008.lean#L409) · [第 35 条 · 日数余量](条文补录003.lean#L1126) · [第 37 条 · 义务](行为规范008.lean#L413) · [第 38 条 · 条件义务](条文补录402.lean#L1497) · [第 39 条 · 两项禁止](条文补录602.lean#L1327) · [第 40 条 · 义务](行为规范008.lean#L417) · [第 41 条 · 条件下的两项义务](条文补录602.lean#L1340) · [第 42 条 · 义务](行为规范008.lean#L421) · [第 43 条 · 法律法规转致](条文补录1002.lean#L325) · [第 44 条 · 罚款区间](条文补录003.lean#L1145) · [第 45 条 · 罚款区间](条文补录003.lean#L1158) · [第 46 条 · 罚款区间](条文补录003.lean#L1171) · [第 47 条 · 罚款区间](条文补录003.lean#L1184) · [第 48 条 · 罚款区间](数值规则.lean#L1591) · [第 50 条 · 罚款区间](条文补录003.lean#L1197) |
| [江苏省渔业管理条例](原文/江苏省渔业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a) | 47 | [第 3 条 · 义务](行为规范008.lean#L428) · [第 4 条 · 职责分工事项](条文补录801.lean#L1181) · [第 5 条 · 义务](行为规范008.lean#L432) · [第 7 条 · 分项义务](条文补录302.lean#L1275) · [第 8 条 · 分句条件义务](条文补录602.lean#L1353) · [第 10 条 · 义务](行为规范008.lean#L436) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L1469) · [第 12 条 · 阶段义务](条文补录501.lean#L1029) · [第 13 条 · 任一情形](条文补录003.lean#L1210) · [第 14 条 · 条件许可行为](条文补录902.lean#L77) · [第 18 条 · 分句条件义务](条文补录602.lean#L1366) · [第 23 条 · 任一情形](条文补录003.lean#L1228) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1482) · [第 28 条 · 义务](行为规范008.lean#L440) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1495) · [第 30 条 · 阶段义务](条文补录501.lean#L1042) · [第 31 条 · 县级以上职责](条文补录702.lean#L612) · [第 32 条 · 并列四项任务](条文补录1101.lean#L1495) · [第 33 条 · 条件禁止](条文补录402.lean#L1510) · [第 34 条 · 并列两项任务](条文补录1101.lean#L1508) · [第 35 条 · 义务](行为规范008.lean#L444) · [第 37 条 · 罚款区间](条文补录003.lean#L1245) · [第 38 条 · 倍数罚款](条文补录101.lean#L1964) · [第 39 条 · 罚款区间](数值规则.lean#L1604) · [第 42 条 · 罚款上限](条文补录101.lean#L1978) · [第 43 条 · 罚款区间](条文补录003.lean#L1258) · [第 45 条 · 条件许可行为](条文补录902.lean#L90) · [第 46 条 · 刑事责任分支](条文补录1002.lean#L338) |
| [江苏省湖泊保护条例](原文/江苏省湖泊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606) | 24 | [第 2 条 · 纳入或列入事项](条文补录1601.lean#L1182) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1352) · [第 4 条 · 义务](行为规范002.lean#L336) · [第 5 条 · 县级以上职责](条文补录702.lean#L625) · [第 7 条 · 并列义务](条文补录402.lean#L1523) · [第 8 条 · 会同办理](条文补录1202.lean#L663) · [第 10 条 · 义务](行为规范002.lean#L340) · [第 12 条 · 分项禁止](条文补录302.lean#L1295) · [第 13 条 · 义务](行为规范002.lean#L344) · [第 14 条 · 规划方案核对](条文补录1401.lean#L1365) · [第 15 条 · 及时办理](条文补录1202.lean#L676) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1508) · [第 17 条 · 条件下的两项禁止](条文补录602.lean#L1379) · [第 18 条 · 义务](行为规范002.lean#L348) · [第 19 条 · 义务](行为规范002.lean#L352) · [第 20 条 · 义务](行为规范002.lean#L356) |
| [江苏省湿地保护条例](原文/江苏省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853) | 56 | [第 2 条 · 数量上限](条文补录101.lean#L1989) · [第 7 条 · 并列三项任务](条文补录1101.lean#L1521) · [第 8 条 · 鼓励与支持事项](条文补录1502.lean#L628) · [第 9 条 · 义务](行为规范008.lean#L451) · [第 10 条 · 各级职责](条文补录702.lean#L638) · [第 11 条 · 义务](行为规范008.lean#L455) · [第 12 条 · 义务](行为规范008.lean#L459) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L376) · [第 16 条 · 义务](行为规范008.lean#L463) · [第 18 条 · 条件义务](条文补录402.lean#L1536) · [第 19 条 · 工作日数余量](条文补录003.lean#L1272) · [第 20 条 · 条件义务](条文补录402.lean#L1549) · [第 21 条 · 数量上限](条文补录101.lean#L2002) · [第 22 条 · 义务](行为规范008.lean#L467) · [第 23 条 · 县级以上职责](条文补录702.lean#L651) · [第 24 条 · 条件许可行为](条文补录902.lean#L103) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L167) · [第 27 条 · 条件下的两项义务](条文补录602.lean#L1392) · [第 28 条 · 加强工作](条文补录1701.lean#L714) · [第 29 条 · 义务](行为规范008.lean#L471) · [第 30 条 · 各级职责](条文补录702.lean#L664) · [第 31 条 · 义务](行为规范008.lean#L475) · [第 32 条 · 立即办理](条文补录1202.lean#L689) · [第 33 条 · 鼓励事项](条文补录1502.lean#L642) · [第 34 条 · 义务](行为规范008.lean#L479) · [第 35 条 · 义务](行为规范008.lean#L483) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L636) · [第 37 条 · 义务](行为规范008.lean#L487) · [第 38 条 · 主体许可行为](条文补录902.lean#L116) · [第 39 条 · 义务](行为规范008.lean#L491) · [第 41 条 · 义务](行为规范008.lean#L495) · [第 42 条 · 义务](行为规范008.lean#L499) · [第 43 条 · 义务](行为规范008.lean#L503) · [第 45 条 · 义务](行为规范008.lean#L507) · [第 46 条 · 义务](行为规范008.lean#L511) · [第 48 条 · 法律行政法规转致](条文补录1002.lean#L351) · [第 49 条 · 罚款区间](条文补录003.lean#L1289) · [第 50 条 · 罚款区间](数值规则.lean#L1621) · [第 54 条 · 条件许可行为](条文补录902.lean#L129) · [第 55 条 · 刑事责任分支](条文补录1002.lean#L364) |
| [江苏省燃气管理条例](原文/江苏省燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11) | 67 | [第 3 条 · 并列原则核对](条文补录1401.lean#L1378) · [第 4 条 · 义务](行为规范008.lean#L518) · [第 7 条 · 义务](行为规范008.lean#L522) · [第 8 条 · 义务](行为规范008.lean#L526) · [第 9 条 · 义务](行为规范008.lean#L530) · [第 10 条 · 义务](行为规范008.lean#L534) · [第 13 条 · 规定要求核对](条文补录1401.lean#L1391) · [第 14 条 · 依指定依据办理](条文补录1202.lean#L702) · [第 16 条 · 期限余量](数值规则.lean#L1634) · [第 19 条 · 阶段义务](条文补录501.lean#L1055) · [第 20 条 · 清单义务适用](条文补录2001.lean#L209) · [第 21 条 · 分项义务](条文补录302.lean#L1314) · [第 22 条 · 列举情形之一](条文补录302.lean#L1337) · [第 23 条 · 分项义务](条文补录302.lean#L1358) · [第 24 条 · 义务与禁止](条文补录602.lean#L1405) · [第 25 条 · 县级以上职责](条文补录702.lean#L677) · [第 26 条 · 分项义务](条文补录302.lean#L1381) · [第 28 条 · 义务](行为规范008.lean#L538) · [第 29 条 · 义务](行为规范008.lean#L542) · [第 30 条 · 提前量](条文补录101.lean#L2015) · [第 31 条 · 规定要求核对](条文补录1401.lean#L1404) · [第 32 条 · 义务](行为规范008.lean#L546) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1521) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L1195) · [第 36 条 · 鼓励事项](条文补录1502.lean#L656) · [第 37 条 · 分项禁止](条文补录302.lean#L1400) · [第 38 条 · 条件下的两项义务](条文补录602.lean#L1418) · [第 41 条 · 并列义务](条文补录402.lean#L1562) · [第 42 条 · 分句条件义务](条文补录602.lean#L1431) · [第 43 条 · 阶段义务](条文补录501.lean#L1068) · [第 44 条 · 义务](行为规范008.lean#L550) · [第 45 条 · 义务](行为规范008.lean#L554) · [第 46 条 · 工作日数余量](条文补录003.lean#L1302) · [第 47 条 · 条件义务](条文补录402.lean#L1575) · [第 48 条 · 条件下的两项义务](条文补录602.lean#L1444) · [第 49 条 · 义务](行为规范008.lean#L558) · [第 50 条 · 义务](行为规范008.lean#L562) · [第 52 条 · 立即办理](条文补录1202.lean#L715) · [第 53 条 · 加强工作](条文补录1701.lean#L727) · [第 54 条 · 义务](行为规范008.lean#L566) · [第 55 条 · 义务](行为规范008.lean#L570) · [第 57 条 · 条件下的两项义务](条文补录602.lean#L1457) · [第 58 条 · 义务](行为规范008.lean#L574) · [第 59 条 · 日数余量](条文补录003.lean#L1315) · [第 60 条 · 罚款区间](条文补录003.lean#L1329) · [第 61 条 · 罚款区间](条文补录003.lean#L1342) · [第 62 条 · 罚款区间](条文补录003.lean#L1356) · [第 63 条 · 罚款上限](条文补录101.lean#L2027) · [第 64 条 · 罚款区间](条文补录003.lean#L1369) |
| [江苏省爱国卫生条例](原文/江苏省爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3) | 59 | [第 2 条 · 地域和事项](条文补录302.lean#L1427) · [第 7 条 · 乡镇和街道职责](条文补录702.lean#L690) · [第 10 条 · 义务](行为规范008.lean#L581) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L1208) · [第 12 条 · 义务](行为规范008.lean#L585) · [第 14 条 · 义务](行为规范008.lean#L589) · [第 15 条 · 义务](行为规范008.lean#L593) · [第 16 条 · 义务](行为规范008.lean#L597) · [第 18 条 · 义务](行为规范008.lean#L601) · [第 19 条 · 义务](行为规范008.lean#L605) · [第 20 条 · 义务](行为规范008.lean#L609) · [第 21 条 · 义务](行为规范008.lean#L613) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L649) · [第 23 条 · 义务](行为规范008.lean#L617) · [第 24 条 · 义务](行为规范008.lean#L621) · [第 27 条 · 义务](行为规范008.lean#L625) · [第 28 条 · 结合特定情况办理](条文补录1801.lean#L662) · [第 31 条 · 职责分工事项](条文补录801.lean#L1196) · [第 32 条 · 周期办理](条文补录1202.lean#L728) · [第 34 条 · 清单义务适用](条文补录2001.lean#L223) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L1534) · [第 37 条 · 分句条件义务](条文补录602.lean#L1470) · [第 39 条 · 根据实际情况办理](条文补录1801.lean#L675) · [第 40 条 · 村居委员会职责](条文补录702.lean#L703) · [第 41 条 · 义务](行为规范008.lean#L629) · [第 43 条 · 并列义务](条文补录402.lean#L1588) · [第 47 条 · 期限余量](数值规则.lean#L1647) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L1221) · [第 50 条 · 社会公开](条文补录1202.lean#L741) · [第 52 条 · 阶段义务](条文补录501.lean#L1081) · [第 53 条 · 义务](行为规范008.lean#L633) · [第 54 条 · 罚款区间](条文补录003.lean#L1383) · [第 56 条 · 罚款区间](条文补录003.lean#L1396) · [第 57 条 · 罚款区间](条文补录003.lean#L1420) · [第 58 条 · 刑事责任分支](条文补录1002.lean#L377) |
| [江苏省物业管理条例](原文/江苏省物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e) | 95 | [第 2 条 · 地域和事项](条文补录302.lean#L1444) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1234) · [第 5 条 · 义务](行为规范008.lean#L640) · [第 6 条 · 义务](行为规范008.lean#L644) · [第 7 条 · 阶段义务](条文补录501.lean#L1094) · [第 8 条 · 条件下的两项义务](条文补录602.lean#L1483) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L1247) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L389) · [第 15 条 · 日数余量](条文补录003.lean#L1437) · [第 16 条 · 日数余量](条文补录003.lean#L1451) · [第 17 条 · 日数余量](条文补录003.lean#L1466) · [第 19 条 · 并列义务](条文补录402.lean#L1601) · [第 20 条 · 主体许可行为](条文补录902.lean#L142) · [第 22 条 · 日数余量](条文补录003.lean#L1487) · [第 26 条 · 书面方式](条文补录1202.lean#L754) · [第 28 条 · 分项义务](条文补录302.lean#L1461) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L1260) · [第 36 条 · 条件义务](条文补录402.lean#L1614) · [第 37 条 · 分句条件义务](条文补录602.lean#L1496) · [第 39 条 · 义务](行为规范008.lean#L648) · [第 40 条 · 阶段义务](条文补录501.lean#L1107) · [第 41 条 · 日数余量](条文补录003.lean#L1505) · [第 42 条 · 日数余量](条文补录003.lean#L1526) · [第 44 条 · 期限余量](数值规则.lean#L1661) · [第 46 条 · 义务](行为规范008.lean#L652) · [第 47 条 · 义务](行为规范008.lean#L656) · [第 48 条 · 义务](行为规范008.lean#L660) · [第 49 条 · 并列义务](条文补录402.lean#L1627) · [第 50 条 · 条件下的两项义务](条文补录602.lean#L1509) · [第 51 条 · 数量上限](条文补录101.lean#L2038) · [第 52 条 · 义务](行为规范008.lean#L664) · [第 55 条 · 提前量](条文补录101.lean#L2051) · [第 56 条 · 提前量](条文补录101.lean#L2063) · [第 57 条 · 日数余量](条文补录003.lean#L1540) · [第 59 条 · 义务](行为规范008.lean#L668) · [第 63 条 · 数量上限](条文补录101.lean#L2077) · [第 65 条 · 条件义务](条文补录402.lean#L1640) · [第 67 条 · 数量上限](条文补录101.lean#L2091) · [第 68 条 · 分项禁止](条文补录302.lean#L1481) · [第 70 条 · 业主参与及四分之三同意](条文补录201.lean#L13) · [第 71 条 · 条件义务](条文补录402.lean#L1653) · [第 73 条 · 义务](行为规范008.lean#L672) · [第 74 条 · 条件义务](条文补录402.lean#L1666) · [第 78 条 · 分句条件义务](条文补录602.lean#L1522) · [第 79 条 · 工作日数余量](条文补录003.lean#L1559) · [第 84 条 · 罚款区间](条文补录003.lean#L1574) · [第 85 条 · 条件许可行为](条文补录902.lean#L155) · [第 86 条 · 罚款区间](条文补录003.lean#L1587) · [第 88 条 · 罚款区间](条文补录003.lean#L1600) · [第 89 条 · 罚款区间](条文补录003.lean#L1616) · [第 90 条 · 罚款区间](条文补录003.lean#L1630) |
| [江苏省特种设备安全条例](原文/江苏省特种设备安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348) | 49 | [第 2 条 · 地域和事项](条文补录302.lean#L1509) · [第 4 条 · 义务](行为规范008.lean#L679) · [第 5 条 · 直接负责事项](条文补录801.lean#L1211) · [第 8 条 · 义务](行为规范008.lean#L683) · [第 10 条 · 条件义务](条文补录402.lean#L1679) · [第 13 条 · 分项义务](条文补录302.lean#L1526) · [第 14 条 · 条件义务](条文补录402.lean#L1692) · [第 17 条 · 工作日数余量](条文补录003.lean#L1643) · [第 18 条 · 主体许可行为](条文补录902.lean#L168) · [第 19 条 · 条件许可行为](条文补录902.lean#L181) · [第 20 条 · 规定要求核对](条文补录1401.lean#L1417) · [第 22 条 · 义务与禁止](条文补录602.lean#L1535) · [第 23 条 · 义务](行为规范008.lean#L687) · [第 24 条 · 义务](行为规范008.lean#L691) · [第 30 条 · 义务](行为规范008.lean#L695) · [第 34 条 · 义务](行为规范008.lean#L699) · [第 35 条 · 任一情形](条文补录003.lean#L1656) · [第 36 条 · 任一情形](条文补录003.lean#L1674) · [第 38 条 · 义务](行为规范008.lean#L703) · [第 40 条 · 法律行政法规转致](条文补录1002.lean#L390) · [第 41 条 · 罚款区间](条文补录003.lean#L1690) · [第 42 条 · 罚款区间](条文补录003.lean#L1703) · [第 43 条 · 任一情形](条文补录003.lean#L1716) · [第 44 条 · 罚款区间](数值规则.lean#L1675) · [第 45 条 · 罚款区间](条文补录003.lean#L1732) · [第 47 条 · 罚款区间](条文补录003.lean#L1747) · [第 48 条 · 罚款区间](条文补录003.lean#L1760) |
| [江苏省献血条例](原文/江苏省献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9) | 40 | [第 3 条 · 义务](行为规范008.lean#L710) · [第 5 条 · 职责分工事项](条文补录801.lean#L1226) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L688) · [第 8 条 · 乡镇和街道职责](条文补录702.lean#L716) · [第 12 条 · 义务](行为规范008.lean#L714) · [第 13 条 · 条件禁止](条文补录402.lean#L1705) · [第 14 条 · 义务](行为规范008.lean#L718) · [第 15 条 · 鼓励事项](条文补录1502.lean#L670) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1547) · [第 18 条 · 义务](行为规范008.lean#L722) · [第 19 条 · 义务](行为规范008.lean#L726) · [第 21 条 · 义务](行为规范008.lean#L730) · [第 26 条 · 分句条件义务](条文补录602.lean#L1548) · [第 30 条 · 鼓励事项](条文补录1502.lean#L684) · [第 33 条 · 罚款区间](条文补录003.lean#L1773) · [第 34 条 · 罚款区间](数值规则.lean#L1688) · [第 35 条 · 任一情形](条文补录003.lean#L1787) · [第 36 条 · 罚款区间](条文补录003.lean#L1802) · [第 38 条 · 刑事责任分支](条文补录1002.lean#L403) |
| [江苏省生产经营单位安全风险管理条例](原文/江苏省生产经营单位安全风险管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc) | 29 | [第 4 条 · 义务](行为规范008.lean#L737) · [第 5 条 · 职责分工事项](条文补录801.lean#L1241) · [第 8 条 · 义务](行为规范008.lean#L741) · [第 9 条 · 义务](行为规范008.lean#L745) · [第 10 条 · 条件下的义务与禁止](条文补录602.lean#L1561) · [第 11 条 · 规定要求核对](条文补录1401.lean#L1430) · [第 12 条 · 列举情形之一](条文补录302.lean#L1545) · [第 16 条 · 义务](行为规范008.lean#L749) · [第 17 条 · 义务](行为规范008.lean#L753) · [第 20 条 · 义务](行为规范008.lean#L757) · [第 21 条 · 义务](行为规范008.lean#L761) · [第 22 条 · 义务](行为规范008.lean#L765) · [第 23 条 · 加强工作](条文补录1701.lean#L740) · [第 24 条 · 罚款区间](条文补录003.lean#L1818) · [第 25 条 · 罚款区间](条文补录003.lean#L1836) · [第 26 条 · 罚款区间](数值规则.lean#L1701) · [第 29 条 · 施行日](条文补录003.lean#L1849) |
| [江苏省生态公益林条例](原文/江苏省生态公益林条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25) | 35 | [第 3 条 · 法律法规转致](条文补录1002.lean#L416) · [第 5 条 · 直接负责事项](条文补录801.lean#L1256) · [第 9 条 · 条件义务](条文补录402.lean#L1718) · [第 15 条 · 分句条件义务](条文补录602.lean#L1574) · [第 16 条 · 鼓励事项](条文补录1502.lean#L698) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L701) · [第 23 条 · 条件义务](条文补录402.lean#L1731) · [第 24 条 · 条件义务](条文补录402.lean#L1744) · [第 26 条 · 义务](行为规范002.lean#L363) · [第 28 条 · 义务](行为规范002.lean#L367) · [第 31 条 · 倍数罚款](条文补录101.lean#L2104) · [第 32 条 · 倍数罚款](条文补录101.lean#L2118) |
| [江苏省生态环境保护条例](原文/江苏省生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563) | 87 | [第 4 条 · 各级职责](条文补录702.lean#L729) · [第 5 条 · 义务](行为规范008.lean#L772) · [第 6 条 · 并列义务](条文补录402.lean#L1757) · [第 7 条 · 鼓励事项](条文补录1502.lean#L712) · [第 8 条 · 依指定依据办理](条文补录1202.lean#L767) · [第 9 条 · 义务](行为规范008.lean#L776) · [第 11 条 · 义务](行为规范008.lean#L780) · [第 13 条 · 义务](行为规范008.lean#L784) · [第 15 条 · 县级以上职责](条文补录702.lean#L742) · [第 20 条 · 义务](行为规范008.lean#L788) · [第 22 条 · 义务](行为规范008.lean#L792) · [第 25 条 · 义务](行为规范008.lean#L796) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L1273) · [第 28 条 · 逐年办理](条文补录1202.lean#L780) · [第 29 条 · 鼓励与支持事项](条文补录1502.lean#L726) · [第 30 条 · 清单义务适用](条文补录2001.lean#L237) · [第 31 条 · 阶段义务](条文补录501.lean#L1120) · [第 32 条 · 义务](行为规范008.lean#L800) · [第 33 条 · 义务](行为规范008.lean#L804) · [第 34 条 · 义务](行为规范008.lean#L808) · [第 35 条 · 义务](行为规范008.lean#L812) · [第 36 条 · 义务](行为规范008.lean#L816) · [第 37 条 · 义务](行为规范008.lean#L820) · [第 38 条 · 义务](行为规范008.lean#L824) · [第 39 条 · 义务](行为规范008.lean#L828) · [第 41 条 · 义务](行为规范008.lean#L832) · [第 42 条 · 编制文件](条文补录1601.lean#L1286) · [第 43 条 · 县级以上职责](条文补录702.lean#L755) · [第 46 条 · 鼓励事项](条文补录1502.lean#L740) · [第 47 条 · 并列三项任务](条文补录1101.lean#L1534) · [第 53 条 · 分句条件禁止](条文补录602.lean#L1587) · [第 54 条 · 会同办理](条文补录1202.lean#L793) · [第 55 条 · 县级以上职责](条文补录702.lean#L768) · [第 56 条 · 依明示要求办理](条文补录1801.lean#L714) · [第 58 条 · 数量下限](条文补录101.lean#L2132) · [第 59 条 · 依指定依据办理](条文补录1202.lean#L806) · [第 60 条 · 清单禁止适用](条文补录2001.lean#L251) · [第 61 条 · 条件义务](条文补录402.lean#L1770) · [第 62 条 · 义务](行为规范008.lean#L836) · [第 63 条 · 加强工作](条文补录1701.lean#L753) · [第 64 条 · 义务](行为规范008.lean#L840) · [第 65 条 · 会同办理](条文补录1202.lean#L819) · [第 66 条 · 鼓励事项](条文补录1502.lean#L754) · [第 67 条 · 直接禁止行为](条文补录1301.lean#L1560) · [第 68 条 · 工作日数余量](条文补录003.lean#L1862) · [第 69 条 · 政策表述与事项](条文补录1902.lean#L181) · [第 70 条 · 义务](行为规范008.lean#L844) · [第 71 条 · 义务](行为规范008.lean#L848) · [第 72 条 · 鼓励与支持事项](条文补录1502.lean#L768) · [第 73 条 · 并列四项任务](条文补录1101.lean#L1547) · [第 74 条 · 义务](行为规范008.lean#L852) · [第 75 条 · 并列义务](条文补录402.lean#L1783) · [第 76 条 · 直接禁止行为](条文补录1301.lean#L1573) · [第 77 条 · 义务](行为规范008.lean#L856) · [第 78 条 · 义务](行为规范008.lean#L860) · [第 80 条 · 义务](行为规范008.lean#L864) · [第 81 条 · 法律法规转致](条文补录1002.lean#L429) · [第 82 条 · 罚款区间](数值规则.lean#L1714) · [第 83 条 · 罚款区间](条文补录003.lean#L1877) · [第 84 条 · 罚款区间](条文补录003.lean#L1890) · [第 86 条 · 刑事责任分支](条文补录1002.lean#L442) |
| [江苏省生活饮用水卫生监督条例](原文/江苏省生活饮用水卫生监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6) | 39 | [第 2 条 · 地域和事项](条文补录302.lean#L1565) · [第 5 条 · 义务](行为规范008.lean#L871) · [第 6 条 · 直接负责事项](条文补录801.lean#L1271) · [第 7 条 · 义务](行为规范008.lean#L875) · [第 8 条 · 义务](行为规范008.lean#L879) · [第 9 条 · 义务](行为规范008.lean#L883) · [第 11 条 · 分项义务](条文补录302.lean#L1581) · [第 14 条 · 规定要求核对](条文补录1401.lean#L1443) · [第 15 条 · 义务](行为规范008.lean#L887) · [第 19 条 · 义务与禁止](条文补录602.lean#L1600) · [第 22 条 · 义务](行为规范008.lean#L891) · [第 23 条 · 义务](行为规范008.lean#L895) · [第 27 条 · 并列三项任务](条文补录1101.lean#L1560) · [第 28 条 · 条件许可行为](条文补录902.lean#L194) · [第 30 条 · 义务](行为规范008.lean#L899) · [第 31 条 · 法律行政法规转致](条文补录1002.lean#L455) · [第 32 条 · 刑事责任分支](条文补录1002.lean#L468) · [第 33 条 · 任一情形](条文补录003.lean#L1904) · [第 34 条 · 任一情形](条文补录003.lean#L1920) · [第 35 条 · 罚款区间](数值规则.lean#L1727) · [第 36 条 · 罚款区间](条文补录003.lean#L1936) · [第 39 条 · 施行日](条文补录003.lean#L1950) |
| [江苏省生物多样性保护条例](原文/江苏省生物多样性保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3) | 54 | [第 4 条 · 义务](行为规范002.lean#L374) · [第 5 条 · 职责分工事项](条文补录801.lean#L1286) · [第 6 条 · 义务](行为规范002.lean#L378) · [第 7 条 · 义务](行为规范002.lean#L382) · [第 14 条 · 义务](行为规范002.lean#L386) · [第 15 条 · 义务](行为规范002.lean#L390) · [第 16 条 · 义务](行为规范002.lean#L394) · [第 17 条 · 义务](行为规范002.lean#L398) · [第 18 条 · 义务](行为规范002.lean#L402) · [第 19 条 · 义务](行为规范002.lean#L406) · [第 20 条 · 会同办理](条文补录1202.lean#L832) · [第 24 条 · 义务](行为规范002.lean#L410) · [第 25 条 · 县级以上职责](条文补录702.lean#L781) · [第 27 条 · 及时办理](条文补录1202.lean#L845) · [第 28 条 · 会同办理](条文补录1202.lean#L858) · [第 29 条 · 提前量](条文补录101.lean#L2143) · [第 30 条 · 义务](行为规范002.lean#L414) · [第 31 条 · 义务](行为规范002.lean#L418) · [第 33 条 · 义务](行为规范002.lean#L422) · [第 34 条 · 义务](行为规范002.lean#L426) · [第 35 条 · 义务](行为规范002.lean#L430) · [第 37 条 · 义务](行为规范002.lean#L434) · [第 38 条 · 义务](行为规范002.lean#L438) · [第 40 条 · 县级以上职责](条文补录702.lean#L794) · [第 41 条 · 义务](行为规范002.lean#L442) · [第 43 条 · 县级以上职责](条文补录702.lean#L807) · [第 44 条 · 义务](行为规范002.lean#L446) · [第 45 条 · 义务](行为规范002.lean#L450) · [第 46 条 · 义务](行为规范002.lean#L454) · [第 47 条 · 纳入或列入事项](条文补录1601.lean#L1299) · [第 48 条 · 分句条件义务](条文补录602.lean#L1613) · [第 50 条 · 县级以上职责](条文补录702.lean#L820) · [第 51 条 · 并列两项任务](条文补录1101.lean#L1573) · [第 52 条 · 法律法规转致](条文补录1002.lean#L481) · [第 53 条 · 刑事责任分支](条文补录1002.lean#L494) |
| [江苏省电力条例](原文/江苏省电力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2) | 66 | [第 3 条 · 义务](行为规范008.lean#L906) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1456) · [第 5 条 · 鼓励事项](条文补录1502.lean#L782) · [第 6 条 · 义务](行为规范008.lean#L910) · [第 7 条 · 义务](行为规范008.lean#L914) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L402) · [第 13 条 · 义务](行为规范008.lean#L918) · [第 16 条 · 义务](行为规范008.lean#L922) · [第 17 条 · 义务](行为规范008.lean#L926) · [第 18 条 · 依指定依据办理](条文补录1202.lean#L871) · [第 19 条 · 禁止](行为规范008.lean#L930) · [第 20 条 · 分句条件义务](条文补录602.lean#L1626) · [第 22 条 · 清单义务适用](条文补录2001.lean#L265) · [第 23 条 · 义务](行为规范008.lean#L934) · [第 24 条 · 义务](行为规范008.lean#L938) · [第 25 条 · 条件义务](条文补录402.lean#L1796) · [第 26 条 · 依指定依据办理](条文补录1202.lean#L884) · [第 27 条 · 义务](行为规范008.lean#L942) · [第 28 条 · 义务](行为规范008.lean#L946) · [第 29 条 · 义务](行为规范008.lean#L950) · [第 30 条 · 义务](行为规范008.lean#L954) · [第 31 条 · 条件权利行使](条文补录902.lean#L207) · [第 32 条 · 义务](行为规范008.lean#L958) · [第 35 条 · 分项禁止](条文补录302.lean#L1605) · [第 38 条 · 禁止](行为规范008.lean#L962) · [第 40 条 · 义务](行为规范008.lean#L966) · [第 43 条 · 义务](行为规范008.lean#L970) · [第 44 条 · 义务](行为规范008.lean#L974) · [第 45 条 · 义务](行为规范008.lean#L978) · [第 46 条 · 义务](行为规范008.lean#L982) · [第 47 条 · 义务](行为规范008.lean#L986) · [第 48 条 · 期限余量](数值规则.lean#L1740) · [第 50 条 · 列举情形之一](条文补录302.lean#L1633) · [第 51 条 · 分句条件义务](条文补录602.lean#L1639) · [第 54 条 · 义务](行为规范008.lean#L990) · [第 55 条 · 标准规范核对](条文补录1401.lean#L1469) · [第 57 条 · 鼓励事项](条文补录1502.lean#L796) · [第 58 条 · 罚款区间](条文补录003.lean#L1963) · [第 61 条 · 刑事责任分支](条文补录1002.lean#L507) · [第 63 条 · 刑事责任分支](条文补录1002.lean#L520) |
| [江苏省知识产权促进和保护条例](原文/江苏省知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8) | 68 | [第 3 条 · 普遍禁止](条文补录702.lean#L833) · [第 4 条 · 县级以上职责](条文补录702.lean#L846) · [第 5 条 · 职责分工事项](条文补录801.lean#L1301) · [第 6 条 · 义务](行为规范008.lean#L997) · [第 8 条 · 鼓励事项](条文补录1502.lean#L810) · [第 9 条 · 义务](行为规范008.lean#L1001) · [第 11 条 · 义务](行为规范008.lean#L1005) · [第 12 条 · 政策表述与事项](条文补录1902.lean#L195) · [第 13 条 · 政策表述与事项](条文补录1902.lean#L209) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L1312) · [第 17 条 · 义务](行为规范008.lean#L1009) · [第 18 条 · 政策表述与事项](条文补录1902.lean#L223) · [第 21 条 · 支持事项](条文补录1502.lean#L824) · [第 22 条 · 政策表述与资格](条文补录1902.lean#L237) · [第 24 条 · 政策表述与事项](条文补录1902.lean#L251) · [第 25 条 · 义务](行为规范008.lean#L1013) · [第 26 条 · 许可条件与方式](条文补录2101.lean#L415) · [第 27 条 · 健全或完善事项](条文补录1601.lean#L1325) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L1338) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L428) · [第 31 条 · 工作日数余量](条文补录003.lean#L1976) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L1351) · [第 37 条 · 主体许可行为](条文补录902.lean#L220) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L265) · [第 39 条 · 义务](行为规范008.lean#L1017) · [第 40 条 · 期限余量](数值规则.lean#L1754) · [第 41 条 · 阶段义务](条文补录501.lean#L1133) · [第 44 条 · 义务](行为规范008.lean#L1021) · [第 47 条 · 义务与禁止](条文补录602.lean#L1652) · [第 48 条 · 义务](行为规范008.lean#L1025) · [第 49 条 · 义务](行为规范008.lean#L1029) · [第 50 条 · 义务](行为规范008.lean#L1033) · [第 51 条 · 义务](行为规范008.lean#L1037) · [第 52 条 · 义务](行为规范008.lean#L1041) · [第 53 条 · 直接负责事项](条文补录801.lean#L1316) · [第 54 条 · 义务](行为规范008.lean#L1045) · [第 55 条 · 义务](行为规范008.lean#L1049) · [第 56 条 · 并列两项任务](条文补录1101.lean#L1586) · [第 57 条 · 鼓励事项](条文补录1502.lean#L838) · [第 58 条 · 支持事项](条文补录1502.lean#L852) · [第 59 条 · 鼓励事项](条文补录1502.lean#L866) · [第 60 条 · 主体许可行为](条文补录902.lean#L233) · [第 62 条 · 罚款区间](条文补录003.lean#L1990) · [第 63 条 · 罚款区间](条文补录003.lean#L2003) · [第 64 条 · 罚款上限](条文补录101.lean#L2156) · [第 65 条 · 分句条件义务](条文补录602.lean#L1665) · [第 67 条 · 刑事责任分支](条文补录1002.lean#L533) |
| [江苏省社会保险基金监督条例](原文/江苏省社会保险基金监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f) | 64 | [第 2 条 · 地域和事项](条文补录302.lean#L1658) · [第 5 条 · 并列原则核对](条文补录1401.lean#L1482) · [第 7 条 · 义务](行为规范002.lean#L461) · [第 8 条 · 职责分工事项](条文补录801.lean#L1331) · [第 9 条 · 义务](行为规范002.lean#L465) · [第 11 条 · 义务](行为规范002.lean#L469) · [第 15 条 · 清单职责适用](条文补录2001.lean#L279) · [第 16 条 · 清单职责适用](条文补录2001.lean#L293) · [第 20 条 · 义务](行为规范002.lean#L473) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L1364) · [第 26 条 · 义务](行为规范002.lean#L477) · [第 27 条 · 职责分工事项](条文补录801.lean#L1346) · [第 28 条 · 条件义务](条文补录402.lean#L1809) · [第 29 条 · 义务](行为规范002.lean#L481) · [第 30 条 · 分句条件义务](条文补录602.lean#L1678) · [第 32 条 · 阶段义务](条文补录501.lean#L1146) · [第 33 条 · 条件下的两项义务](条文补录602.lean#L1691) · [第 35 条 · 义务](行为规范002.lean#L485) · [第 36 条 · 义务](行为规范002.lean#L489) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L1377) · [第 38 条 · 阶段义务](条文补录501.lean#L1159) · [第 39 条 · 周期办理](条文补录1202.lean#L897) · [第 42 条 · 义务](行为规范002.lean#L493) · [第 45 条 · 义务](行为规范002.lean#L497) · [第 46 条 · 义务](行为规范002.lean#L501) · [第 48 条 · 义务](行为规范002.lean#L505) · [第 49 条 · 主体许可行为](条文补录902.lean#L246) · [第 50 条 · 社会公开](条文补录1202.lean#L910) · [第 55 条 · 倍数罚款](条文补录101.lean#L2171) · [第 56 条 · 倍数罚款](条文补录102.lean#L13) · [第 57 条 · 倍数罚款](条文补录102.lean#L27) |
| [江苏省社会保险费征缴条例](原文/江苏省社会保险费征缴条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160) | 36 | [第 2 条 · 地域和事项](条文补录302.lean#L1675) · [第 6 条 · 直接负责事项](条文补录801.lean#L1361) · [第 9 条 · 期限余量](数值规则.lean#L1769) · [第 12 条 · 及时办理](条文补录1202.lean#L923) · [第 13 条 · 条件许可行为](条文补录902.lean#L259) · [第 15 条 · 数量上限](条文补录102.lean#L41) · [第 17 条 · 阶段义务](条文补录501.lean#L1172) · [第 20 条 · 加强工作](条文补录1701.lean#L766) · [第 22 条 · 义务](行为规范008.lean#L1056) · [第 23 条 · 分句条件义务](条文补录602.lean#L1704) · [第 24 条 · 加强工作](条文补录1701.lean#L779) · [第 25 条 · 义务](行为规范008.lean#L1060) · [第 26 条 · 义务](行为规范008.lean#L1064) · [第 27 条 · 县级以上职责](条文补录702.lean#L859) · [第 28 条 · 罚款区间](条文补录003.lean#L2016) · [第 29 条 · 罚款区间](条文补录003.lean#L2029) · [第 31 条 · 罚款区间](条文补录003.lean#L2042) · [第 32 条 · 刑事责任分支](条文补录1002.lean#L546) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L1586) · [第 35 条 · 许可条件与依据](条文补录2101.lean#L454) |
| [江苏省社会信用条例](原文/江苏省社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036) | 73 | [第 5 条 · 并列原则核对](条文补录1401.lean#L1495) · [第 6 条 · 义务](行为规范009.lean#L12) · [第 10 条 · 义务与禁止](条文补录602.lean#L1717) · [第 11 条 · 县级以上职责](条文补录702.lean#L872) · [第 12 条 · 义务](行为规范009.lean#L16) · [第 13 条 · 义务](行为规范009.lean#L20) · [第 14 条 · 义务](行为规范009.lean#L24) · [第 15 条 · 义务](行为规范009.lean#L28) · [第 16 条 · 义务](行为规范009.lean#L32) · [第 18 条 · 义务](行为规范009.lean#L36) · [第 19 条 · 分项义务](条文补录302.lean#L1691) · [第 20 条 · 分项义务](条文补录302.lean#L1713) · [第 22 条 · 义务](行为规范009.lean#L40) · [第 23 条 · 义务](行为规范009.lean#L44) · [第 24 条 · 鼓励事项](条文补录1502.lean#L880) · [第 26 条 · 义务](行为规范009.lean#L48) · [第 28 条 · 条件许可行为](条文补录902.lean#L272) · [第 31 条 · 分句条件义务](条文补录602.lean#L1730) · [第 32 条 · 条件义务](条文补录402.lean#L1822) · [第 33 条 · 许可条件与依据](条文补录2101.lean#L467) · [第 34 条 · 义务](行为规范009.lean#L52) · [第 37 条 · 义务](行为规范009.lean#L56) · [第 38 条 · 县级以上职责](条文补录702.lean#L885) · [第 39 条 · 并列三项任务](条文补录1101.lean#L1599) · [第 41 条 · 及时办理](条文补录1202.lean#L936) · [第 42 条 · 并列原则核对](条文补录1401.lean#L1508) · [第 43 条 · 并列四项任务](条文补录1101.lean#L1612) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L1599) · [第 48 条 · 义务](行为规范009.lean#L60) · [第 49 条 · 政策表述与事项](条文补录1902.lean#L279) · [第 50 条 · 义务](行为规范009.lean#L64) · [第 51 条 · 义务](行为规范009.lean#L68) · [第 52 条 · 鼓励事项](条文补录1502.lean#L894) · [第 53 条 · 政策表述与事项](条文补录1902.lean#L293) · [第 54 条 · 并列原则核对](条文补录1401.lean#L1521) · [第 55 条 · 并列两项任务](条文补录1101.lean#L1625) · [第 56 条 · 义务](行为规范009.lean#L72) · [第 57 条 · 政策表述与事项](条文补录1902.lean#L307) · [第 58 条 · 义务](行为规范009.lean#L76) · [第 60 条 · 建立与健全事项](条文补录1601.lean#L1390) · [第 61 条 · 禁止行为](条文补录003.lean#L2055) · [第 64 条 · 条件义务](条文补录403.lean#L15) · [第 65 条 · 期限余量](数值规则.lean#L1784) · [第 66 条 · 条件义务](条文补录403.lean#L28) · [第 67 条 · 条件下的两项义务](条文补录602.lean#L1743) · [第 70 条 · 罚款区间](条文补录003.lean#L2073) · [第 71 条 · 条件许可行为](条文补录902.lean#L285) |
| [江苏省社会治安综合治理条例](原文/江苏省社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687) | 35 | [第 5 条 · 义务](行为规范002.lean#L512) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L1403) · [第 13 条 · 义务](行为规范002.lean#L516) · [第 14 条 · 义务](行为规范002.lean#L520) · [第 15 条 · 义务](行为规范002.lean#L524) · [第 17 条 · 义务](行为规范002.lean#L528) · [第 18 条 · 义务](行为规范002.lean#L532) · [第 19 条 · 义务](行为规范002.lean#L536) · [第 22 条 · 义务](行为规范002.lean#L540) · [第 23 条 · 村居委员会职责](条文补录702.lean#L898) · [第 24 条 · 并列三项任务](条文补录1101.lean#L1638) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1612) · [第 27 条 · 义务](行为规范002.lean#L544) · [第 30 条 · 条件义务](条文补录403.lean#L41) |
| [江苏省社会科学普及促进条例](原文/江苏省社会科学普及促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648) | 35 | [第 2 条 · 地域和事项](条文补录302.lean#L1735) · [第 4 条 · 政策表述与事项](条文补录1902.lean#L321) · [第 5 条 · 普遍禁止](条文补录702.lean#L911) · [第 6 条 · 义务](行为规范002.lean#L551) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L1416) · [第 9 条 · 分项义务](条文补录302.lean#L1752) · [第 14 条 · 阶段义务](条文补录501.lean#L1185) · [第 15 条 · 义务](行为规范002.lean#L555) · [第 16 条 · 义务](行为规范002.lean#L559) · [第 17 条 · 加强工作](条文补录1701.lean#L792) · [第 18 条 · 加强工作](条文补录1701.lean#L805) · [第 20 条 · 义务](行为规范002.lean#L563) · [第 21 条 · 阶段义务](条文补录501.lean#L1198) · [第 22 条 · 县级以上职责](条文补录702.lean#L924) · [第 23 条 · 义务](行为规范002.lean#L567) · [第 26 条 · 主体许可行为](条文补录902.lean#L298) · [第 28 条 · 义务](行为规范002.lean#L571) · [第 29 条 · 义务](行为规范002.lean#L575) · [第 30 条 · 义务](行为规范002.lean#L579) · [第 31 条 · 刑事责任分支](条文补录1002.lean#L559) · [第 33 条 · 刑事责任分支](条文补录1002.lean#L572) · [第 34 条 · 刑事责任分支](条文补录1002.lean#L585) |
| [江苏省社区矫正工作条例](原文/江苏省社区矫正工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d) | 55 | [第 6 条 · 职责分工事项](条文补录801.lean#L1376) · [第 7 条 · 义务](行为规范009.lean#L83) · [第 10 条 · 义务](行为规范009.lean#L87) · [第 11 条 · 义务](行为规范009.lean#L91) · [第 13 条 · 义务](行为规范009.lean#L95) · [第 15 条 · 并列两项任务](条文补录1101.lean#L1651) · [第 16 条 · 义务](行为规范009.lean#L99) · [第 17 条 · 阶段义务](条文补录501.lean#L1211) · [第 18 条 · 义务](行为规范009.lean#L103) · [第 19 条 · 期限余量](数值规则.lean#L1797) · [第 20 条 · 阶段义务](条文补录501.lean#L1224) · [第 21 条 · 义务](行为规范009.lean#L107) · [第 22 条 · 义务](行为规范009.lean#L111) · [第 24 条 · 分句条件义务](条文补录602.lean#L1756) · [第 25 条 · 义务](行为规范009.lean#L115) · [第 26 条 · 许可条件与依据](条文补录2101.lean#L480) · [第 27 条 · 并列义务](条文补录403.lean#L54) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L493) · [第 29 条 · 义务](行为规范009.lean#L119) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L506) · [第 32 条 · 主体许可行为](条文补录902.lean#L311) · [第 35 条 · 义务](行为规范009.lean#L123) · [第 36 条 · 义务](行为规范009.lean#L127) · [第 37 条 · 各级职责](条文补录702.lean#L937) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L727) · [第 40 条 · 义务](行为规范009.lean#L131) · [第 41 条 · 义务](行为规范009.lean#L135) · [第 42 条 · 并列两项任务](条文补录1101.lean#L1664) · [第 44 条 · 义务](行为规范009.lean#L139) · [第 45 条 · 各级职责](条文补录702.lean#L950) · [第 46 条 · 义务](行为规范009.lean#L143) · [第 47 条 · 义务](行为规范009.lean#L147) · [第 48 条 · 分句条件义务](条文补录602.lean#L1769) · [第 49 条 · 义务](行为规范009.lean#L151) · [第 50 条 · 法律法规转致](条文补录1002.lean#L598) · [第 53 条 · 刑事责任分支](条文补录1002.lean#L611) · [第 55 条 · 施行日](条文补录003.lean#L2094) |
| [江苏省禁毒条例](原文/江苏省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8) | 60 | [第 6 条 · 义务](行为规范009.lean#L158) · [第 7 条 · 鼓励事项](条文补录1502.lean#L908) · [第 9 条 · 鼓励与支持事项](条文补录1502.lean#L922) · [第 10 条 · 义务](行为规范009.lean#L162) · [第 11 条 · 义务](行为规范009.lean#L166) · [第 13 条 · 义务](行为规范009.lean#L170) · [第 14 条 · 并列两项任务](条文补录1101.lean#L1677) · [第 15 条 · 义务](行为规范009.lean#L174) · [第 16 条 · 数量下限](条文补录102.lean#L53) · [第 21 条 · 日数余量](条文补录003.lean#L2107) · [第 22 条 · 日数余量](条文补录003.lean#L2120) · [第 23 条 · 数量下限](条文补录102.lean#L64) · [第 24 条 · 义务](行为规范009.lean#L178) · [第 26 条 · 期限余量](数值规则.lean#L1811) · [第 29 条 · 依指定依据办理](条文补录1202.lean#L949) · [第 31 条 · 日数余量](条文补录003.lean#L2133) · [第 32 条 · 日数余量](条文补录003.lean#L2148) · [第 33 条 · 条件许可行为](条文补录902.lean#L324) · [第 35 条 · 义务](行为规范009.lean#L182) · [第 39 条 · 数量上限](条文补录102.lean#L76) · [第 42 条 · 义务](行为规范009.lean#L186) · [第 43 条 · 义务](行为规范009.lean#L190) · [第 44 条 · 义务](行为规范009.lean#L194) · [第 46 条 · 义务](行为规范009.lean#L198) · [第 49 条 · 义务](行为规范009.lean#L202) · [第 51 条 · 主体许可行为](条文补录902.lean#L337) · [第 52 条 · 罚款区间](条文补录003.lean#L2162) · [第 53 条 · 罚款区间](条文补录003.lean#L2177) · [第 55 条 · 罚款区间](条文补录003.lean#L2190) · [第 56 条 · 罚款区间](条文补录003.lean#L2203) · [第 58 条 · 刑事责任分支](条文补录1002.lean#L624) |
| [江苏省种子条例](原文/江苏省种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701) | 53 | [第 2 条 · 地域和事项](条文补录302.lean#L1773) · [第 3 条 · 义务](行为规范009.lean#L209) · [第 4 条 · 义务](行为规范009.lean#L213) · [第 5 条 · 义务](行为规范009.lean#L217) · [第 6 条 · 标准规范核对](条文补录1401.lean#L1534) · [第 7 条 · 分句条件义务](条文补录602.lean#L1782) · [第 8 条 · 加强工作](条文补录1701.lean#L818) · [第 9 条 · 加强工作](条文补录1701.lean#L831) · [第 11 条 · 条件义务](条文补录403.lean#L67) · [第 12 条 · 分句条件义务](条文补录602.lean#L1795) · [第 15 条 · 县级以上职责](条文补录702.lean#L963) · [第 16 条 · 条件义务](条文补录403.lean#L80) · [第 18 条 · 列举情形之一](条文补录302.lean#L1790) · [第 20 条 · 依指定依据办理](条文补录1202.lean#L962) · [第 22 条 · 县级以上职责](条文补录702.lean#L976) · [第 24 条 · 条件义务](条文补录403.lean#L93) · [第 25 条 · 条件义务](条文补录403.lean#L106) · [第 26 条 · 义务](行为规范009.lean#L221) · [第 30 条 · 条件义务](条文补录403.lean#L119) · [第 32 条 · 义务](行为规范009.lean#L225) · [第 33 条 · 县级以上职责](条文补录702.lean#L989) · [第 34 条 · 主体许可行为](条文补录902.lean#L350) · [第 36 条 · 条件许可行为](条文补录902.lean#L363) · [第 37 条 · 条件许可行为](条文补录902.lean#L376) · [第 39 条 · 义务](行为规范009.lean#L229) · [第 41 条 · 义务](行为规范009.lean#L233) · [第 42 条 · 义务](行为规范009.lean#L237) · [第 43 条 · 义务](行为规范009.lean#L241) · [第 44 条 · 县级以上职责](条文补录702.lean#L1002) · [第 45 条 · 清单义务适用](条文补录2001.lean#L307) · [第 47 条 · 罚款区间](数值规则.lean#L1824) · [第 49 条 · 罚款区间](条文补录003.lean#L2217) |
| [江苏省科学技术普及条例](原文/江苏省科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1) | 42 | [第 4 条 · 直接禁止行为](条文补录1301.lean#L1625) · [第 5 条 · 义务](行为规范002.lean#L586) · [第 7 条 · 地域和事项](条文补录302.lean#L1811) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L740) · [第 10 条 · 结合特定情况办理](条文补录1801.lean#L753) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L1429) · [第 19 条 · 加强工作](条文补录1701.lean#L844) · [第 20 条 · 结合特定情况办理](条文补录1801.lean#L766) · [第 21 条 · 义务](行为规范002.lean#L590) · [第 22 条 · 义务](行为规范002.lean#L594) · [第 23 条 · 义务](行为规范002.lean#L598) · [第 24 条 · 义务](行为规范002.lean#L602) · [第 28 条 · 义务](行为规范002.lean#L606) · [第 30 条 · 县级以上职责](条文补录702.lean#L1015) · [第 32 条 · 义务](行为规范002.lean#L610) · [第 34 条 · 义务](行为规范002.lean#L614) · [第 36 条 · 义务](行为规范002.lean#L618) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L519) · [第 41 条 · 刑事责任分支](条文补录1002.lean#L637) |
| [江苏省科学技术进步条例](原文/江苏省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2) | 89 | [第 2 条 · 地域和事项](条文补录302.lean#L1827) · [第 4 条 · 政策表述与事项](条文补录1902.lean#L335) · [第 7 条 · 加强工作](条文补录1701.lean#L857) · [第 9 条 · 义务](行为规范002.lean#L625) · [第 11 条 · 义务](行为规范002.lean#L629) · [第 12 条 · 义务](行为规范002.lean#L633) · [第 14 条 · 政策表述与事项](条文补录1902.lean#L349) · [第 15 条 · 义务](行为规范002.lean#L637) · [第 16 条 · 义务](行为规范002.lean#L641) · [第 18 条 · 义务](行为规范002.lean#L645) · [第 19 条 · 政策表述与事项](条文补录1902.lean#L363) · [第 21 条 · 比例下限](条文补录102.lean#L87) · [第 23 条 · 义务](行为规范002.lean#L649) · [第 24 条 · 义务](行为规范002.lean#L653) · [第 25 条 · 义务](行为规范002.lean#L657) · [第 27 条 · 政策表述与事项](条文补录1902.lean#L377) · [第 28 条 · 义务](行为规范002.lean#L661) · [第 29 条 · 义务](行为规范002.lean#L665) · [第 33 条 · 义务](行为规范002.lean#L669) · [第 34 条 · 义务](行为规范002.lean#L673) · [第 36 条 · 义务](行为规范002.lean#L677) · [第 37 条 · 政策表述与事项](条文补录1902.lean#L391) · [第 38 条 · 义务](行为规范002.lean#L681) · [第 39 条 · 县级以上职责](条文补录702.lean#L1028) · [第 40 条 · 加强工作](条文补录1701.lean#L870) · [第 41 条 · 义务](行为规范002.lean#L685) · [第 42 条 · 义务](行为规范002.lean#L689) · [第 43 条 · 鼓励事项](条文补录1502.lean#L936) · [第 45 条 · 义务](行为规范002.lean#L693) · [第 46 条 · 义务](行为规范002.lean#L697) · [第 47 条 · 鼓励事项](条文补录1502.lean#L950) · [第 48 条 · 义务](行为规范002.lean#L701) · [第 49 条 · 义务](行为规范002.lean#L705) · [第 50 条 · 义务](行为规范002.lean#L709) · [第 51 条 · 义务](行为规范002.lean#L713) · [第 55 条 · 义务](行为规范002.lean#L717) · [第 56 条 · 支持事项](条文补录1502.lean#L964) · [第 58 条 · 政策表述与资格](条文补录1902.lean#L405) · [第 59 条 · 政策表述与事项](条文补录1902.lean#L419) · [第 60 条 · 政策表述与事项](条文补录1902.lean#L433) · [第 61 条 · 义务](行为规范002.lean#L721) · [第 62 条 · 鼓励与支持事项](条文补录1502.lean#L978) · [第 63 条 · 支持事项](条文补录1502.lean#L992) · [第 64 条 · 义务](行为规范002.lean#L725) · [第 65 条 · 义务](行为规范002.lean#L729) · [第 66 条 · 义务](行为规范002.lean#L733) · [第 68 条 · 鼓励与支持事项](条文补录1502.lean#L1006) · [第 69 条 · 义务](行为规范002.lean#L737) · [第 71 条 · 义务](行为规范002.lean#L741) · [第 73 条 · 义务](行为规范002.lean#L745) · [第 75 条 · 普遍禁止](条文补录702.lean#L1041) · [第 76 条 · 义务](行为规范002.lean#L749) · [第 77 条 · 义务](行为规范002.lean#L753) · [第 79 条 · 义务](行为规范002.lean#L757) · [第 80 条 · 健全或完善事项](条文补录1601.lean#L1442) · [第 81 条 · 义务](行为规范002.lean#L761) · [第 83 条 · 规定要求核对](条文补录1401.lean#L1547) · [第 87 条 · 列举情形之一](条文补录302.lean#L1843) |
| [江苏省粮食流通条例](原文/江苏省粮食流通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101) | 63 | [第 2 条 · 地域和事项](条文补录302.lean#L1864) · [第 4 条 · 义务](行为规范009.lean#L248) · [第 5 条 · 职责分工事项](条文补录801.lean#L1391) · [第 6 条 · 义务](行为规范009.lean#L252) · [第 7 条 · 义务](行为规范009.lean#L256) · [第 8 条 · 县级以上职责](条文补录702.lean#L1054) · [第 11 条 · 分项义务](条文补录302.lean#L1882) · [第 12 条 · 分项义务](条文补录302.lean#L1901) · [第 14 条 · 规定要求核对](条文补录1401.lean#L1560) · [第 15 条 · 分项义务](条文补录302.lean#L1919) · [第 16 条 · 禁止行为](条文补录003.lean#L2231) · [第 19 条 · 条件义务](条文补录403.lean#L132) · [第 20 条 · 义务](行为规范009.lean#L260) · [第 21 条 · 义务](行为规范009.lean#L264) · [第 22 条 · 义务](行为规范009.lean#L268) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1638) · [第 25 条 · 义务](行为规范009.lean#L272) · [第 27 条 · 义务](行为规范009.lean#L276) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L532) · [第 29 条 · 义务](行为规范009.lean#L280) · [第 31 条 · 支持事项](条文补录1502.lean#L1020) · [第 32 条 · 义务](行为规范009.lean#L284) · [第 33 条 · 义务](行为规范009.lean#L288) · [第 34 条 · 义务](行为规范009.lean#L292) · [第 35 条 · 义务](行为规范009.lean#L296) · [第 36 条 · 政策表述与事项](条文补录1902.lean#L447) · [第 37 条 · 政策表述与事项](条文补录1902.lean#L461) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L475) · [第 39 条 · 条件义务](条文补录403.lean#L145) · [第 40 条 · 义务](行为规范009.lean#L300) · [第 41 条 · 义务](行为规范009.lean#L304) · [第 42 条 · 义务](行为规范009.lean#L308) · [第 44 条 · 条件义务](条文补录403.lean#L158) · [第 46 条 · 义务](行为规范009.lean#L312) · [第 47 条 · 义务](行为规范009.lean#L316) · [第 51 条 · 分项义务](条文补录302.lean#L1937) · [第 54 条 · 义务](行为规范009.lean#L320) · [第 55 条 · 刑事责任分支](条文补录1002.lean#L650) · [第 56 条 · 罚款区间](数值规则.lean#L1837) · [第 57 条 · 罚款区间](条文补录003.lean#L2254) · [第 58 条 · 罚款区间](条文补录003.lean#L2267) · [第 59 条 · 罚款区间](条文补录003.lean#L2280) · [第 60 条 · 罚款区间](条文补录003.lean#L2293) |
| [江苏省精神卫生条例](原文/江苏省精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058) | 61 | [第 2 条 · 地域和事项](条文补录302.lean#L1957) · [第 4 条 · 普遍禁止](条文补录702.lean#L1067) · [第 6 条 · 直接负责事项](条文补录801.lean#L1406) · [第 8 条 · 政策表述与事项](条文补录1902.lean#L489) · [第 9 条 · 并列三项任务](条文补录1101.lean#L1690) · [第 11 条 · 义务](行为规范009.lean#L327) · [第 12 条 · 义务](行为规范009.lean#L331) · [第 13 条 · 义务](行为规范009.lean#L335) · [第 14 条 · 阶段义务](条文补录501.lean#L1237) · [第 15 条 · 义务](行为规范009.lean#L339) · [第 16 条 · 鼓励事项](条文补录1502.lean#L1034) · [第 17 条 · 义务](行为规范009.lean#L343) · [第 18 条 · 各级职责](条文补录702.lean#L1080) · [第 20 条 · 条件义务](条文补录403.lean#L171) · [第 21 条 · 义务](行为规范009.lean#L347) · [第 22 条 · 义务](行为规范009.lean#L351) · [第 25 条 · 条件下的两项义务](条文补录602.lean#L1808) · [第 27 条 · 任一情形](条文补录003.lean#L2306) · [第 28 条 · 义务](行为规范009.lean#L355) · [第 29 条 · 义务](行为规范009.lean#L359) · [第 30 条 · 义务](行为规范009.lean#L363) · [第 33 条 · 义务](行为规范009.lean#L367) · [第 34 条 · 分项义务](条文补录302.lean#L1973) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L1455) · [第 36 条 · 义务](行为规范009.lean#L371) · [第 37 条 · 义务](行为规范009.lean#L375) · [第 38 条 · 义务](行为规范009.lean#L379) · [第 39 条 · 义务](行为规范009.lean#L383) · [第 40 条 · 义务](行为规范009.lean#L387) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L779) · [第 42 条 · 及时办理](条文补录1202.lean#L975) · [第 43 条 · 并列义务](条文补录403.lean#L184) · [第 46 条 · 义务](行为规范009.lean#L391) · [第 47 条 · 义务](行为规范009.lean#L395) · [第 48 条 · 鼓励事项](条文补录1502.lean#L1048) · [第 50 条 · 义务](行为规范009.lean#L399) · [第 51 条 · 义务](行为规范009.lean#L403) · [第 52 条 · 义务](行为规范009.lean#L407) · [第 53 条 · 县级以上职责](条文补录702.lean#L1093) · [第 54 条 · 义务](行为规范009.lean#L411) · [第 55 条 · 县级以上职责](条文补录702.lean#L1106) · [第 56 条 · 分句条件义务](条文补录602.lean#L1821) · [第 57 条 · 刑事责任分支](条文补录1002.lean#L663) |
| [江苏省红十字会条例](原文/江苏省红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886) | 58 | [第 2 条 · 地域和事项](条文补录303.lean#L14) · [第 4 条 · 义务](行为规范002.lean#L768) · [第 8 条 · 义务](行为规范002.lean#L772) · [第 14 条 · 依指定依据办理](条文补录1202.lean#L988) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L1468) · [第 22 条 · 义务](行为规范002.lean#L776) · [第 24 条 · 清单许可适用](条文补录2001.lean#L321) · [第 26 条 · 条件义务](条文补录403.lean#L197) · [第 27 条 · 分句条件义务](条文补录603.lean#L14) · [第 29 条 · 禁止](行为规范002.lean#L780) · [第 30 条 · 义务](行为规范002.lean#L784) · [第 31 条 · 义务](行为规范002.lean#L788) · [第 32 条 · 义务](行为规范002.lean#L792) · [第 33 条 · 义务](行为规范002.lean#L796) · [第 34 条 · 义务](行为规范002.lean#L800) · [第 35 条 · 义务](行为规范002.lean#L804) · [第 36 条 · 县级以上职责](条文补录702.lean#L1119) · [第 37 条 · 义务](行为规范002.lean#L808) · [第 38 条 · 义务](行为规范002.lean#L812) · [第 43 条 · 须事先办理手续](条文补录1301.lean#L1651) · [第 45 条 · 义务](行为规范002.lean#L816) · [第 46 条 · 义务](行为规范002.lean#L820) · [第 47 条 · 健全或完善事项](条文补录1601.lean#L1481) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L1494) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L792) · [第 51 条 · 建立与健全事项](条文补录1601.lean#L1507) · [第 52 条 · 及时办理](条文补录1202.lean#L1001) · [第 53 条 · 及时办理](条文补录1202.lean#L1014) · [第 56 条 · 刑事责任分支](条文补录1002.lean#L676) |
| [江苏省红色资源保护利用条例](原文/江苏省红色资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35) | 54 | [第 6 条 · 直接负责事项](条文补录801.lean#L1421) · [第 7 条 · 直接负责事项](条文补录801.lean#L1436) · [第 8 条 · 鼓励与支持事项](条文补录1502.lean#L1062) · [第 10 条 · 义务](行为规范009.lean#L418) · [第 11 条 · 数量下限](条文补录102.lean#L101) · [第 13 条 · 义务](行为规范009.lean#L422) · [第 14 条 · 许可条件与依据](条文补录2101.lean#L545) · [第 15 条 · 义务](行为规范009.lean#L426) · [第 16 条 · 禁止行为](条文补录003.lean#L2322) · [第 19 条 · 及时办理](条文补录1202.lean#L1027) · [第 20 条 · 依指定依据办理](条文补录1202.lean#L1040) · [第 21 条 · 条件义务](条文补录403.lean#L210) · [第 22 条 · 标准规范核对](条文补录1401.lean#L1573) · [第 23 条 · 县级以上职责](条文补录702.lean#L1132) · [第 26 条 · 条件义务](条文补录403.lean#L223) · [第 27 条 · 鼓励事项](条文补录1502.lean#L1076) · [第 32 条 · 鼓励事项](条文补录1502.lean#L1090) · [第 33 条 · 鼓励事项](条文补录1502.lean#L1104) · [第 34 条 · 义务](行为规范009.lean#L430) · [第 36 条 · 鼓励事项](条文补录1502.lean#L1118) · [第 37 条 · 义务](行为规范009.lean#L434) · [第 39 条 · 义务](行为规范009.lean#L438) · [第 40 条 · 政策表述与事项](条文补录1902.lean#L503) · [第 41 条 · 义务](行为规范009.lean#L442) · [第 42 条 · 鼓励事项](条文补录1502.lean#L1132) · [第 44 条 · 义务](行为规范009.lean#L446) · [第 45 条 · 义务](行为规范009.lean#L450) · [第 48 条 · 义务](行为规范009.lean#L454) · [第 50 条 · 阶段义务](条文补录501.lean#L1250) · [第 52 条 · 刑事责任分支](条文补录1002.lean#L689) · [第 53 条 · 刑事责任分支](条文补录1002.lean#L702) · [第 54 条 · 施行日](条文补录003.lean#L2340) |
| [江苏省统计条例](原文/江苏省统计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701) | 49 | [第 2 条 · 地域和事项](条文补录303.lean#L30) · [第 3 条 · 义务](行为规范009.lean#L461) · [第 4 条 · 普遍禁止](条文补录702.lean#L1145) · [第 5 条 · 直接负责事项](条文补录801.lean#L1451) · [第 6 条 · 义务](行为规范009.lean#L465) · [第 7 条 · 义务](行为规范009.lean#L469) · [第 8 条 · 义务](行为规范009.lean#L473) · [第 9 条 · 县级以上职责](条文补录702.lean#L1158) · [第 10 条 · 条件义务](条文补录403.lean#L236) · [第 12 条 · 条件禁止](条文补录403.lean#L249) · [第 13 条 · 义务](行为规范009.lean#L477) · [第 15 条 · 任一情形](条文补录003.lean#L2353) · [第 16 条 · 条件义务](条文补录403.lean#L262) · [第 17 条 · 分项禁止](条文补录303.lean#L46) · [第 18 条 · 义务](行为规范009.lean#L481) · [第 19 条 · 许可条件与依据](条文补录2101.lean#L558) · [第 23 条 · 及时办理](条文补录1202.lean#L1053) · [第 26 条 · 任一情形](条文补录003.lean#L2371) · [第 27 条 · 禁止](行为规范009.lean#L485) · [第 29 条 · 期限余量](数值规则.lean#L1850) · [第 35 条 · 并列两项任务](条文补录1101.lean#L1703) · [第 36 条 · 义务](行为规范009.lean#L489) · [第 37 条 · 义务](行为规范009.lean#L493) · [第 38 条 · 义务](行为规范009.lean#L497) · [第 39 条 · 义务](行为规范009.lean#L501) · [第 40 条 · 分句条件义务](条文补录603.lean#L27) · [第 42 条 · 罚款区间](条文补录003.lean#L2389) · [第 44 条 · 罚款区间](条文补录003.lean#L2402) · [第 45 条 · 罚款区间](条文补录003.lean#L2415) · [第 47 条 · 任一情形](条文补录003.lean#L2433) |
| [江苏省绿色建筑发展条例](原文/江苏省绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159) | 62 | [第 2 条 · 地域和事项](条文补录303.lean#L69) · [第 3 条 · 义务](行为规范009.lean#L508) · [第 4 条 · 义务](行为规范009.lean#L512) · [第 5 条 · 直接负责事项](条文补录801.lean#L1466) · [第 7 条 · 义务](行为规范009.lean#L516) · [第 10 条 · 县级以上职责](条文补录702.lean#L1171) · [第 12 条 · 条件下的两项义务](条文补录603.lean#L40) · [第 13 条 · 义务](行为规范009.lean#L520) · [第 14 条 · 阶段义务](条文补录501.lean#L1263) · [第 15 条 · 工作日数余量](条文补录003.lean#L2448) · [第 17 条 · 阶段义务](条文补录501.lean#L1276) · [第 19 条 · 标准规范核对](条文补录1401.lean#L1586) · [第 20 条 · 义务](行为规范009.lean#L524) · [第 21 条 · 义务](行为规范009.lean#L528) · [第 22 条 · 义务](行为规范009.lean#L532) · [第 23 条 · 条件禁止](条文补录403.lean#L275) · [第 24 条 · 条件禁止](条文补录403.lean#L288) · [第 25 条 · 义务](行为规范009.lean#L536) · [第 26 条 · 分项义务](条文补录303.lean#L87) · [第 27 条 · 分句条件义务](条文补录603.lean#L53) · [第 29 条 · 义务](行为规范009.lean#L540) · [第 30 条 · 条件义务](条文补录403.lean#L301) · [第 31 条 · 义务](行为规范009.lean#L544) · [第 33 条 · 县级以上职责](条文补录702.lean#L1184) · [第 40 条 · 义务](行为规范009.lean#L548) · [第 41 条 · 义务](行为规范009.lean#L552) · [第 44 条 · 及时办理](条文补录1202.lean#L1066) · [第 45 条 · 政策表述与事项](条文补录1902.lean#L517) · [第 47 条 · 条件许可行为](条文补录902.lean#L389) · [第 48 条 · 鼓励事项](条文补录1502.lean#L1146) · [第 49 条 · 鼓励事项](条文补录1502.lean#L1160) · [第 50 条 · 政策表述与事项](条文补录1902.lean#L531) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L1520) · [第 52 条 · 刑事责任分支](条文补录1002.lean#L715) · [第 53 条 · 任一情形](条文补录003.lean#L2461) · [第 54 条 · 罚款区间](条文补录003.lean#L2477) · [第 55 条 · 任一情形](条文补录003.lean#L2490) · [第 56 条 · 罚款区间](数值规则.lean#L1863) · [第 57 条 · 罚款区间](条文补录003.lean#L2505) |
| [江苏省老年人权益保障条例](原文/江苏省老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7) | 54 | [第 4 条 · 义务](行为规范002.lean#L827) · [第 5 条 · 县级以上职责](条文补录702.lean#L1197) · [第 6 条 · 村居委员会职责](条文补录702.lean#L1210) · [第 9 条 · 义务](行为规范002.lean#L831) · [第 10 条 · 义务](行为规范002.lean#L835) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1664) · [第 19 条 · 义务](行为规范002.lean#L839) · [第 20 条 · 义务](行为规范002.lean#L843) · [第 21 条 · 条件义务](条文补录403.lean#L314) · [第 22 条 · 义务](行为规范002.lean#L847) · [第 23 条 · 县级以上职责](条文补录702.lean#L1223) · [第 25 条 · 义务](行为规范002.lean#L851) · [第 26 条 · 条件义务](条文补录403.lean#L327) · [第 27 条 · 义务](行为规范002.lean#L855) · [第 28 条 · 未满周岁](条文补录102.lean#L114) · [第 29 条 · 义务](行为规范002.lean#L859) · [第 32 条 · 义务](行为规范002.lean#L863) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L805) · [第 35 条 · 政策表述与事项](条文补录1902.lean#L545) · [第 36 条 · 义务](行为规范002.lean#L867) · [第 37 条 · 并列两项任务](条文补录1101.lean#L1716) · [第 38 条 · 须事先取得批准](条文补录1301.lean#L1677) · [第 39 条 · 义务](行为规范002.lean#L871) · [第 40 条 · 义务](行为规范002.lean#L875) · [第 41 条 · 县级以上职责](条文补录702.lean#L1236) · [第 43 条 · 鼓励事项](条文补录1502.lean#L1174) · [第 44 条 · 义务](行为规范002.lean#L879) · [第 45 条 · 义务](行为规范002.lean#L883) · [第 47 条 · 义务与禁止](条文补录603.lean#L66) · [第 49 条 · 刑事责任分支](条文补录1002.lean#L728) · [第 51 条 · 刑事责任分支](条文补录1002.lean#L741) · [第 53 条 · 刑事责任分支](条文补录1002.lean#L754) |
| [江苏省耕地质量管理条例](原文/江苏省耕地质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb) | 37 | [第 2 条 · 地域和事项](条文补录303.lean#L107) · [第 4 条 · 义务](行为规范009.lean#L559) · [第 5 条 · 县级以上职责](条文补录702.lean#L1249) · [第 6 条 · 义务](行为规范009.lean#L563) · [第 7 条 · 义务](行为规范009.lean#L567) · [第 9 条 · 义务](行为规范009.lean#L571) · [第 10 条 · 义务](行为规范009.lean#L575) · [第 11 条 · 义务](行为规范009.lean#L579) · [第 12 条 · 并列义务](条文补录403.lean#L340) · [第 13 条 · 县级以上职责](条文补录702.lean#L1262) · [第 14 条 · 义务](行为规范009.lean#L583) · [第 16 条 · 并列两项任务](条文补录1101.lean#L1729) · [第 17 条 · 分句条件义务](条文补录603.lean#L79) · [第 18 条 · 条件义务](条文补录403.lean#L353) · [第 19 条 · 县级以上职责](条文补录702.lean#L1275) · [第 20 条 · 会同办理](条文补录1202.lean#L1079) · [第 21 条 · 标准规范核对](条文补录1401.lean#L1599) · [第 22 条 · 义务](行为规范009.lean#L587) · [第 24 条 · 义务](行为规范009.lean#L591) · [第 25 条 · 义务](行为规范009.lean#L595) · [第 26 条 · 义务](行为规范009.lean#L599) · [第 27 条 · 义务](行为规范009.lean#L603) · [第 28 条 · 义务](行为规范009.lean#L607) · [第 29 条 · 并列义务](条文补录403.lean#L366) · [第 30 条 · 禁止](行为规范009.lean#L611) · [第 31 条 · 条件下的义务与禁止](条文补录603.lean#L92) · [第 32 条 · 罚款区间](条文补录003.lean#L2519) · [第 33 条 · 罚款区间](数值规则.lean#L1876) · [第 34 条 · 刑事责任分支](条文补录1002.lean#L767) · [第 35 条 · 罚款区间](条文补录003.lean#L2532) · [第 36 条 · 刑事责任分支](条文补录1002.lean#L780) |
| [江苏省职业教育校企合作促进条例](原文/江苏省职业教育校企合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4) | 47 | [第 3 条 · 并列原则核对](条文补录1401.lean#L1612) · [第 4 条 · 主体许可行为](条文补录902.lean#L402) · [第 5 条 · 义务](行为规范002.lean#L890) · [第 7 条 · 义务](行为规范002.lean#L894) · [第 9 条 · 主体许可行为](条文补录902.lean#L415) · [第 10 条 · 主体许可行为](条文补录902.lean#L428) · [第 11 条 · 主体许可行为](条文补录902.lean#L441) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L571) · [第 13 条 · 主体许可行为](条文补录902.lean#L454) · [第 14 条 · 数量下限](条文补录102.lean#L128) · [第 15 条 · 义务](行为规范002.lean#L898) · [第 16 条 · 鼓励事项](条文补录1502.lean#L1188) · [第 17 条 · 数量上限](条文补录102.lean#L141) · [第 18 条 · 义务](行为规范002.lean#L902) · [第 20 条 · 鼓励事项](条文补录1502.lean#L1202) · [第 21 条 · 义务](行为规范002.lean#L906) · [第 22 条 · 鼓励事项](条文补录1502.lean#L1216) · [第 24 条 · 义务](行为规范002.lean#L910) · [第 25 条 · 义务](行为规范002.lean#L914) · [第 26 条 · 比例下限](条文补录102.lean#L153) · [第 30 条 · 鼓励事项](条文补录1502.lean#L1230) · [第 33 条 · 政策表述与事项](条文补录1902.lean#L559) · [第 34 条 · 义务](行为规范002.lean#L918) · [第 36 条 · 义务](行为规范002.lean#L922) · [第 37 条 · 义务](行为规范002.lean#L926) · [第 38 条 · 义务](行为规范002.lean#L930) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L1533) · [第 41 条 · 并列两项任务](条文补录1101.lean#L1742) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L584) · [第 43 条 · 义务](行为规范002.lean#L934) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L1690) · [第 45 条 · 刑事责任分支](条文补录1002.lean#L793) |
| [江苏省职业病防治条例](原文/江苏省职业病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f) | 43 | [第 2 条 · 地域和事项](条文补录303.lean#L124) · [第 5 条 · 义务](行为规范009.lean#L618) · [第 7 条 · 直接负责事项](条文补录801.lean#L1481) · [第 8 条 · 县级以上职责](条文补录702.lean#L1288) · [第 10 条 · 并列三项任务](条文补录1101.lean#L1755) · [第 12 条 · 义务](行为规范009.lean#L622) · [第 13 条 · 义务](行为规范009.lean#L626) · [第 17 条 · 义务](行为规范009.lean#L630) · [第 19 条 · 及时办理](条文补录1202.lean#L1092) · [第 21 条 · 义务](行为规范009.lean#L634) · [第 22 条 · 义务](行为规范009.lean#L638) · [第 23 条 · 阶段义务](条文补录501.lean#L1289) · [第 24 条 · 分句条件义务](条文补录603.lean#L105) · [第 25 条 · 条件义务](条文补录403.lean#L379) · [第 26 条 · 义务](行为规范009.lean#L642) · [第 27 条 · 条件禁止](条文补录403.lean#L392) · [第 28 条 · 日数余量](条文补录003.lean#L2545) · [第 32 条 · 义务](行为规范009.lean#L646) · [第 33 条 · 义务](行为规范009.lean#L650) · [第 35 条 · 义务](行为规范009.lean#L654) · [第 36 条 · 义务](行为规范009.lean#L658) · [第 38 条 · 义务](行为规范009.lean#L662) · [第 39 条 · 义务](行为规范009.lean#L666) · [第 40 条 · 期限余量](数值规则.lean#L1889) · [第 41 条 · 罚款区间](条文补录004.lean#L14) · [第 42 条 · 法律行政法规转致](条文补录1002.lean#L806) · [第 43 条 · 施行日](条文补录004.lean#L27) |
| [江苏省艾滋病防治条例](原文/江苏省艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063) | 40 | [第 2 条 · 地域和事项](条文补录303.lean#L141) · [第 4 条 · 县级以上职责](条文补录702.lean#L1301) · [第 8 条 · 义务](行为规范009.lean#L673) · [第 9 条 · 义务](行为规范009.lean#L677) · [第 14 条 · 义务](行为规范009.lean#L681) · [第 16 条 · 义务](行为规范009.lean#L685) · [第 22 条 · 义务](行为规范009.lean#L689) · [第 23 条 · 义务](行为规范009.lean#L693) · [第 24 条 · 义务](行为规范009.lean#L697) · [第 25 条 · 直接负责事项](条文补录801.lean#L1496) · [第 26 条 · 义务](行为规范009.lean#L701) · [第 29 条 · 禁止](行为规范009.lean#L705) · [第 33 条 · 罚款区间](数值规则.lean#L1905) · [第 34 条 · 刑事责任分支](条文补录1002.lean#L819) · [第 35 条 · 罚款区间](条文补录004.lean#L40) |
| [江苏省节约用水条例](原文/江苏省节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299) | 46 | [第 2 条 · 地域和事项](条文补录303.lean#L157) · [第 4 条 · 义务](行为规范009.lean#L712) · [第 6 条 · 义务](行为规范009.lean#L716) · [第 7 条 · 义务](行为规范009.lean#L720) · [第 8 条 · 县级以上职责](条文补录702.lean#L1314) · [第 10 条 · 工作日数余量](条文补录004.lean#L53) · [第 11 条 · 县级以上职责](条文补录702.lean#L1327) · [第 13 条 · 条件下的两项义务](条文补录603.lean#L118) · [第 15 条 · 义务](行为规范009.lean#L724) · [第 16 条 · 义务](行为规范009.lean#L728) · [第 17 条 · 分句条件义务](条文补录603.lean#L131) · [第 18 条 · 义务](行为规范009.lean#L732) · [第 19 条 · 义务](行为规范009.lean#L736) · [第 20 条 · 义务](行为规范009.lean#L740) · [第 21 条 · 义务](行为规范009.lean#L744) · [第 25 条 · 条件义务](条文补录403.lean#L405) · [第 27 条 · 分句条件义务](条文补录603.lean#L144) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1703) · [第 29 条 · 义务](行为规范009.lean#L748) · [第 30 条 · 义务](行为规范009.lean#L752) · [第 31 条 · 鼓励事项](条文补录1502.lean#L1244) · [第 33 条 · 阶段义务](条文补录501.lean#L1302) · [第 34 条 · 义务](行为规范009.lean#L756) · [第 35 条 · 义务](行为规范009.lean#L760) · [第 36 条 · 义务](行为规范009.lean#L764) · [第 37 条 · 义务](行为规范009.lean#L768) · [第 38 条 · 任一情形](条文补录004.lean#L68) · [第 39 条 · 罚款区间](条文补录004.lean#L87) · [第 40 条 · 罚款区间](条文补录004.lean#L100) · [第 41 条 · 罚款区间](条文补录004.lean#L113) · [第 42 条 · 罚款区间](数值规则.lean#L1918) · [第 43 条 · 罚款区间](条文补录004.lean#L126) · [第 44 条 · 刑事责任分支](条文补录1002.lean#L832) |
| [江苏省节约能源条例](原文/江苏省节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c) | 54 | [第 2 条 · 地域和事项](条文补录303.lean#L173) · [第 4 条 · 县级以上职责](条文补录702.lean#L1340) · [第 5 条 · 县级以上职责](条文补录702.lean#L1353) · [第 6 条 · 义务](行为规范009.lean#L775) · [第 7 条 · 义务](行为规范009.lean#L779) · [第 8 条 · 义务](行为规范009.lean#L783) · [第 9 条 · 义务](行为规范009.lean#L787) · [第 10 条 · 义务](行为规范009.lean#L791) · [第 11 条 · 义务](行为规范009.lean#L795) · [第 12 条 · 义务](行为规范009.lean#L799) · [第 13 条 · 义务](行为规范009.lean#L803) · [第 14 条 · 义务](行为规范009.lean#L807) · [第 15 条 · 义务与禁止](条文补录603.lean#L157) · [第 16 条 · 义务](行为规范009.lean#L811) · [第 18 条 · 义务](行为规范009.lean#L815) · [第 20 条 · 义务](行为规范009.lean#L819) · [第 22 条 · 义务](行为规范009.lean#L823) · [第 24 条 · 义务](行为规范009.lean#L827) · [第 25 条 · 义务](行为规范009.lean#L831) · [第 26 条 · 义务](行为规范009.lean#L835) · [第 27 条 · 鼓励事项](条文补录1502.lean#L1258) · [第 28 条 · 鼓励与支持事项](条文补录1502.lean#L1272) · [第 29 条 · 义务](行为规范009.lean#L839) · [第 30 条 · 义务](行为规范009.lean#L843) · [第 31 条 · 义务](行为规范009.lean#L847) · [第 33 条 · 义务](行为规范009.lean#L851) · [第 34 条 · 义务](行为规范009.lean#L855) · [第 35 条 · 义务](行为规范009.lean#L859) · [第 36 条 · 义务](行为规范009.lean#L863) · [第 37 条 · 义务](行为规范009.lean#L867) · [第 38 条 · 义务](行为规范009.lean#L871) · [第 39 条 · 禁止行为](条文补录004.lean#L139) · [第 40 条 · 义务](行为规范009.lean#L875) · [第 41 条 · 会同办理](条文补录1202.lean#L1105) · [第 42 条 · 义务](行为规范009.lean#L879) · [第 43 条 · 政策表述与事项](条文补录1902.lean#L573) · [第 44 条 · 义务](行为规范009.lean#L883) · [第 46 条 · 义务](行为规范009.lean#L887) · [第 48 条 · 义务](行为规范009.lean#L891) · [第 51 条 · 罚款区间](数值规则.lean#L1931) · [第 52 条 · 罚款区间](条文补录004.lean#L156) |
| [江苏省行业协会条例](原文/江苏省行业协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73) | 34 | [第 2 条 · 地域和事项](条文补录303.lean#L189) · [第 5 条 · 义务](行为规范009.lean#L898) · [第 6 条 · 义务](行为规范009.lean#L902) · [第 7 条 · 直接负责事项](条文补录801.lean#L1511) · [第 9 条 · 义务](行为规范009.lean#L906) · [第 10 条 · 义务](行为规范009.lean#L910) · [第 12 条 · 主体许可行为](条文补录902.lean#L467) · [第 15 条 · 主体许可行为](条文补录902.lean#L480) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1716) · [第 18 条 · 禁止行为](条文补录004.lean#L169) · [第 19 条 · 条件许可行为](条文补录902.lean#L493) · [第 20 条 · 义务](行为规范009.lean#L914) · [第 21 条 · 条件义务](条文补录403.lean#L418) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1729) · [第 24 条 · 条件义务](条文补录403.lean#L431) · [第 25 条 · 比例下限](条文补录102.lean#L168) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L1546) · [第 27 条 · 义务](行为规范009.lean#L918) · [第 28 条 · 义务](行为规范009.lean#L922) · [第 31 条 · 刑事责任分支](条文补录1002.lean#L845) · [第 32 条 · 刑事责任分支](条文补录1002.lean#L858) |
| [江苏省行政程序条例](原文/江苏省行政程序条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8) | 166 | [第 3 条 · 义务](行为规范009.lean#L929) · [第 4 条 · 义务](行为规范009.lean#L933) · [第 5 条 · 义务](行为规范009.lean#L937) · [第 7 条 · 义务](行为规范009.lean#L941) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L1742) · [第 9 条 · 行使条件与完整事项](条文补录2101.lean#L597) · [第 10 条 · 义务](行为规范009.lean#L945) · [第 11 条 · 条件义务](条文补录403.lean#L444) · [第 16 条 · 分项义务](条文补录303.lean#L205) · [第 22 条 · 条件义务](条文补录403.lean#L457) · [第 24 条 · 及时办理](条文补录1202.lean#L1118) · [第 26 条 · 加强工作](条文补录1701.lean#L883) · [第 27 条 · 条件许可行为](条文补录902.lean#L506) · [第 28 条 · 列举情形之一](条文补录303.lean#L225) · [第 29 条 · 条件义务](条文补录403.lean#L470) · [第 30 条 · 任一情形](条文补录004.lean#L189) · [第 31 条 · 列举情形之一](条文补录303.lean#L246) · [第 34 条 · 分项义务](条文补录303.lean#L264) · [第 35 条 · 条件义务](条文补录403.lean#L483) · [第 38 条 · 任一情形](条文补录004.lean#L205) · [第 39 条 · 条件义务](条文补录403.lean#L496) · [第 40 条 · 条件下的两项义务](条文补录603.lean#L170) · [第 42 条 · 义务](行为规范009.lean#L949) · [第 43 条 · 分句条件义务](条文补录603.lean#L183) · [第 47 条 · 分句条件禁止](条文补录603.lean#L196) · [第 50 条 · 条件义务](条文补录403.lean#L509) · [第 52 条 · 列举情形之一](条文补录303.lean#L286) · [第 53 条 · 日数余量](条文补录004.lean#L221) · [第 54 条 · 分句条件义务](条文补录603.lean#L209) · [第 55 条 · 分句条件义务](条文补录603.lean#L222) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L610) · [第 59 条 · 条件义务](条文补录403.lean#L522) · [第 61 条 · 列举情形之一](条文补录303.lean#L307) · [第 62 条 · 列举情形之一](条文补录303.lean#L329) · [第 63 条 · 分句条件义务](条文补录603.lean#L235) · [第 64 条 · 列举情形之一](条文补录303.lean#L354) · [第 65 条 · 列举情形之一](条文补录303.lean#L374) · [第 67 条 · 依明示要求办理](条文补录1801.lean#L818) · [第 68 条 · 分句条件禁止](条文补录603.lean#L248) · [第 71 条 · 义务](行为规范009.lean#L953) · [第 75 条 · 阶段义务](条文补录501.lean#L1315) · [第 76 条 · 并列义务](条文补录403.lean#L535) · [第 77 条 · 分句条件义务](条文补录603.lean#L261) · [第 79 条 · 义务](行为规范009.lean#L957) · [第 84 条 · 义务](行为规范009.lean#L961) · [第 86 条 · 直接禁止行为](条文补录1301.lean#L1755) · [第 91 条 · 分句条件义务](条文补录603.lean#L274) · [第 92 条 · 提前量](条文补录102.lean#L181) · [第 93 条 · 条件下的两项义务](条文补录603.lean#L287) · [第 97 条 · 阶段义务](条文补录501.lean#L1328) · [第 101 条 · 及时办理](条文补录1202.lean#L1131) · [第 104 条 · 义务](行为规范009.lean#L965) · [第 107 条 · 条件义务](条文补录403.lean#L548) · [第 108 条 · 义务](行为规范009.lean#L969) · [第 110 条 · 义务](行为规范009.lean#L973) · [第 112 条 · 清单许可适用](条文补录2001.lean#L335) · [第 113 条 · 条件义务](条文补录403.lean#L561) · [第 118 条 · 并列原则核对](条文补录1401.lean#L1625) · [第 126 条 · 义务](行为规范009.lean#L977) · [第 128 条 · 条件下的两项义务](条文补录603.lean#L300) · [第 129 条 · 列举情形之一](条文补录303.lean#L393) · [第 134 条 · 条件许可行为](条文补录902.lean#L519) · [第 136 条 · 分句条件义务](条文补录603.lean#L313) · [第 137 条 · 条件许可行为](条文补录902.lean#L532) · [第 139 条 · 条件义务](条文补录403.lean#L574) · [第 143 条 · 日数余量](条文补录004.lean#L234) · [第 144 条 · 条件许可行为](条文补录902.lean#L545) · [第 145 条 · 期限余量](数值规则.lean#L1944) · [第 147 条 · 条件许可行为](条文补录902.lean#L558) · [第 149 条 · 义务](行为规范009.lean#L981) · [第 150 条 · 义务](行为规范009.lean#L985) · [第 151 条 · 日数余量](条文补录004.lean#L249) · [第 154 条 · 义务](行为规范009.lean#L989) · [第 155 条 · 主体权利行使](条文补录902.lean#L571) · [第 156 条 · 清单义务适用](条文补录2001.lean#L349) · [第 157 条 · 条件义务](条文补录403.lean#L587) · [第 158 条 · 条件义务](条文补录403.lean#L600) · [第 159 条 · 任一情形](条文补录004.lean#L263) · [第 160 条 · 义务](行为规范009.lean#L993) · [第 161 条 · 县级以上职责](条文补录702.lean#L1366) · [第 162 条 · 条件义务](条文补录403.lean#L613) · [第 163 条 · 刑事责任分支](条文补录1002.lean#L871) |
| [江苏省财会监督条例](原文/江苏省财会监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72) | 45 | [第 4 条 · 县级以上职责](条文补录702.lean#L1379) · [第 6 条 · 并列三项任务](条文补录1101.lean#L1768) · [第 9 条 · 并列义务](条文补录403.lean#L626) · [第 13 条 · 加强工作](条文补录1701.lean#L896) · [第 19 条 · 编制文件](条文补录1601.lean#L1559) · [第 20 条 · 日数余量](条文补录004.lean#L280) · [第 22 条 · 数量下限](条文补录102.lean#L192) · [第 23 条 · 工作日数余量](条文补录004.lean#L299) · [第 24 条 · 条件许可行为](条文补录902.lean#L584) · [第 25 条 · 义务](行为规范009.lean#L1000) · [第 26 条 · 义务](行为规范009.lean#L1004) · [第 29 条 · 义务](行为规范009.lean#L1008) · [第 30 条 · 义务](行为规范009.lean#L1012) · [第 31 条 · 义务](行为规范009.lean#L1016) · [第 32 条 · 义务](行为规范009.lean#L1020) · [第 33 条 · 禁止行为](条文补录004.lean#L312) · [第 35 条 · 及时办理](条文补录1202.lean#L1144) · [第 40 条 · 法律法规转致](条文补录1002.lean#L884) · [第 41 条 · 罚款区间](条文补录004.lean#L331) · [第 42 条 · 罚款区间](数值规则.lean#L1957) · [第 44 条 · 刑事责任分支](条文补录1002.lean#L897) · [第 45 条 · 施行日](条文补录004.lean#L348) |
| [江苏省贸易计量监督管理条例](原文/江苏省贸易计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074) | 38 | [第 5 条 · 义务](行为规范009.lean#L1027) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L831) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L1768) · [第 12 条 · 分句条件义务](条文补录603.lean#L326) · [第 14 条 · 条件义务](条文补录403.lean#L639) · [第 20 条 · 义务](行为规范009.lean#L1031) · [第 21 条 · 义务](行为规范009.lean#L1035) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1781) · [第 26 条 · 数量下限](条文补录102.lean#L203) · [第 27 条 · 分句条件义务](条文补录603.lean#L339) · [第 28 条 · 罚款上限](条文补录102.lean#L214) · [第 29 条 · 罚款上限](条文补录102.lean#L225) · [第 30 条 · 罚款区间](数值规则.lean#L1970) · [第 31 条 · 倍数罚款](条文补录102.lean#L236) · [第 32 条 · 倍数罚款](条文补录102.lean#L250) · [第 33 条 · 罚款上限](条文补录102.lean#L264) · [第 37 条 · 条件许可行为](条文补录902.lean#L597) |
| [江苏省软件产业促进条例](原文/江苏省软件产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413) | 52 | [第 2 条 · 地域和事项](条文补录303.lean#L413) · [第 4 条 · 义务](行为规范009.lean#L1042) · [第 5 条 · 职责分工事项](条文补录801.lean#L1526) · [第 6 条 · 义务](行为规范009.lean#L1046) · [第 8 条 · 义务](行为规范009.lean#L1050) · [第 10 条 · 县级以上职责](条文补录702.lean#L1392) · [第 11 条 · 县级以上职责](条文补录702.lean#L1405) · [第 12 条 · 政策表述与事项](条文补录1902.lean#L587) · [第 14 条 · 支持事项](条文补录1502.lean#L1286) · [第 15 条 · 政策表述与事项](条文补录1902.lean#L601) · [第 16 条 · 各级职责](条文补录702.lean#L1418) · [第 17 条 · 鼓励事项](条文补录1502.lean#L1300) · [第 19 条 · 政策表述与事项](条文补录1902.lean#L615) · [第 21 条 · 义务](行为规范009.lean#L1054) · [第 24 条 · 义务](行为规范009.lean#L1058) · [第 25 条 · 义务](行为规范009.lean#L1062) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L629) · [第 27 条 · 鼓励事项](条文补录1502.lean#L1314) · [第 28 条 · 支持事项](条文补录1502.lean#L1328) · [第 30 条 · 政策表述与事项](条文补录1902.lean#L643) · [第 31 条 · 县级以上职责](条文补录702.lean#L1431) · [第 33 条 · 义务](行为规范009.lean#L1066) · [第 34 条 · 并列两项任务](条文补录1101.lean#L1781) · [第 36 条 · 义务](行为规范009.lean#L1070) · [第 38 条 · 义务](行为规范009.lean#L1074) · [第 39 条 · 政策表述与事项](条文补录1902.lean#L657) · [第 41 条 · 根据实际情况办理](条文补录1801.lean#L844) · [第 42 条 · 支持事项](条文补录1502.lean#L1342) · [第 45 条 · 许可条件与依据](条文补录2101.lean#L623) · [第 46 条 · 分句条件义务](条文补录603.lean#L352) · [第 47 条 · 义务](行为规范009.lean#L1078) · [第 48 条 · 义务](行为规范009.lean#L1082) · [第 50 条 · 支持事项](条文补录1502.lean#L1356) · [第 51 条 · 法律行政法规转致](条文补录1002.lean#L910) · [第 52 条 · 施行日](条文补录004.lean#L361) |
| [江苏省辐射污染防治条例](原文/江苏省辐射污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901) | 44 | [第 2 条 · 地域和事项](条文补录303.lean#L430) · [第 3 条 · 义务](行为规范009.lean#L1089) · [第 4 条 · 职责分工事项](条文补录801.lean#L1541) · [第 5 条 · 义务](行为规范009.lean#L1093) · [第 8 条 · 并列义务](条文补录403.lean#L652) · [第 12 条 · 日数余量](条文补录004.lean#L374) · [第 14 条 · 日数余量](条文补录004.lean#L388) · [第 18 条 · 义务](行为规范009.lean#L1097) · [第 19 条 · 义务](行为规范009.lean#L1101) · [第 25 条 · 义务](行为规范009.lean#L1105) · [第 29 条 · 条件义务](条文补录403.lean#L665) · [第 32 条 · 阶段义务](条文补录501.lean#L1341) · [第 34 条 · 法律行政法规转致](条文补录1002.lean#L923) · [第 36 条 · 罚款区间](数值规则.lean#L1983) · [第 37 条 · 罚款区间](条文补录004.lean#L403) · [第 38 条 · 罚款区间](条文补录004.lean#L416) · [第 40 条 · 任一情形](条文补录004.lean#L429) · [第 41 条 · 罚款区间](条文补录004.lean#L444) |
| [江苏省通榆河水污染防治条例](原文/江苏省通榆河水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb) | 48 | [第 3 条 · 标准规范核对](条文补录1401.lean#L1638) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1572) · [第 6 条 · 义务](行为规范010.lean#L12) · [第 8 条 · 周期办理](条文补录1202.lean#L1157) · [第 9 条 · 鼓励与支持事项](条文补录1502.lean#L1370) · [第 10 条 · 组织开展活动](条文补录1701.lean#L909) · [第 11 条 · 义务](行为规范010.lean#L16) · [第 12 条 · 周期办理](条文补录1202.lean#L1170) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L857) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1794) · [第 22 条 · 义务](行为规范010.lean#L20) · [第 25 条 · 义务](行为规范010.lean#L24) · [第 26 条 · 立即办理](条文补录1202.lean#L1183) · [第 27 条 · 并列义务](条文补录403.lean#L678) · [第 28 条 · 义务](行为规范010.lean#L28) · [第 29 条 · 义务](行为规范010.lean#L32) · [第 33 条 · 加强工作](条文补录1701.lean#L922) · [第 34 条 · 规定要求核对](条文补录1401.lean#L1651) · [第 35 条 · 分项禁止](条文补录303.lean#L447) · [第 36 条 · 义务](行为规范010.lean#L36) · [第 37 条 · 规划方案核对](条文补录1401.lean#L1664) · [第 39 条 · 义务](行为规范010.lean#L40) · [第 41 条 · 义务](行为规范010.lean#L44) · [第 42 条 · 义务](行为规范010.lean#L48) · [第 43 条 · 法律法规转致](条文补录1002.lean#L936) · [第 44 条 · 罚款区间](条文补录004.lean#L457) · [第 45 条 · 罚款区间](数值规则.lean#L1996) · [第 47 条 · 刑事责任分支](条文补录1002.lean#L949) |
| [江苏省道路交通安全条例](原文/江苏省道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe) | 89 | [第 4 条 · 乡镇和街道职责](条文补录702.lean#L1444) · [第 5 条 · 义务](行为规范010.lean#L55) · [第 6 条 · 条件许可行为](条文补录902.lean#L610) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L1585) · [第 10 条 · 义务](行为规范010.lean#L59) · [第 11 条 · 义务](行为规范010.lean#L63) · [第 13 条 · 义务](行为规范010.lean#L67) · [第 14 条 · 依指定依据办理](条文补录1202.lean#L1196) · [第 15 条 · 标准规范核对](条文补录1401.lean#L1677) · [第 16 条 · 依指定依据办理](条文补录1202.lean#L1209) · [第 17 条 · 禁止](行为规范010.lean#L71) · [第 19 条 · 两项禁止](条文补录603.lean#L365) · [第 20 条 · 条件义务](条文补录403.lean#L691) · [第 21 条 · 义务](行为规范010.lean#L75) · [第 22 条 · 并列三项任务](条文补录1101.lean#L1794) · [第 24 条 · 分句条件禁止](条文补录603.lean#L378) · [第 27 条 · 条件义务](条文补录403.lean#L704) · [第 28 条 · 普遍禁止](条文补录702.lean#L1457) · [第 30 条 · 列举情形之一](条文补录303.lean#L473) · [第 31 条 · 未满周岁](条文补录102.lean#L275) · [第 32 条 · 年满周岁](条文补录102.lean#L288) · [第 33 条 · 鼓励事项](条文补录1502.lean#L1384) · [第 34 条 · 义务](行为规范010.lean#L79) · [第 35 条 · 义务](行为规范010.lean#L83) · [第 36 条 · 提前量](条文补录102.lean#L301) · [第 37 条 · 义务](行为规范010.lean#L87) · [第 39 条 · 条件义务](条文补录403.lean#L717) · [第 41 条 · 鼓励事项](条文补录1502.lean#L1398) · [第 42 条 · 条件许可行为](条文补录902.lean#L623) · [第 44 条 · 分句条件义务](条文补录603.lean#L391) · [第 45 条 · 数量下限](条文补录102.lean#L313) · [第 46 条 · 义务](行为规范010.lean#L91) · [第 48 条 · 阶段义务](条文补录501.lean#L1354) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L1807) · [第 50 条 · 分项义务](条文补录303.lean#L496) · [第 51 条 · 阶段义务](条文补录501.lean#L1367) · [第 52 条 · 数量上限](条文补录102.lean#L328) · [第 57 条 · 直接禁止行为](条文补录1301.lean#L1820) · [第 58 条 · 条件义务](条文补录403.lean#L730) · [第 60 条 · 数量下限](条文补录102.lean#L341) · [第 61 条 · 义务](行为规范010.lean#L95) · [第 62 条 · 立即办理](条文补录1202.lean#L1222) · [第 64 条 · 列举情形之一](条文补录303.lean#L517) · [第 65 条 · 义务与禁止](条文补录603.lean#L404) · [第 66 条 · 及时办理](条文补录1202.lean#L1235) · [第 69 条 · 义务](行为规范010.lean#L99) · [第 70 条 · 义务](行为规范010.lean#L103) · [第 71 条 · 义务](行为规范010.lean#L107) · [第 72 条 · 义务](行为规范010.lean#L111) · [第 73 条 · 条件义务](条文补录403.lean#L743) · [第 75 条 · 期限余量](数值规则.lean#L2012) · [第 76 条 · 义务](行为规范010.lean#L115) · [第 77 条 · 会同办理](条文补录1202.lean#L1248) · [第 78 条 · 法律行政法规转致](条文补录1002.lean#L962) · [第 80 条 · 条件许可行为](条文补录902.lean#L636) · [第 86 条 · 刑事责任分支](条文补录1002.lean#L975) · [第 89 条 · 施行日](条文补录004.lean#L471) |
| [江苏省道路运输条例](原文/江苏省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89) | 74 | [第 3 条 · 普遍禁止](条文补录702.lean#L1470) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1690) · [第 5 条 · 义务](行为规范010.lean#L122) · [第 6 条 · 直接负责事项](条文补录801.lean#L1556) · [第 7 条 · 义务](行为规范010.lean#L126) · [第 8 条 · 义务](行为规范010.lean#L130) · [第 9 条 · 鼓励事项](条文补录1502.lean#L1412) · [第 10 条 · 义务](行为规范010.lean#L134) · [第 11 条 · 义务](行为规范010.lean#L138) · [第 12 条 · 提前量](条文补录102.lean#L352) · [第 13 条 · 义务](行为规范010.lean#L142) · [第 15 条 · 禁止行为](条文补录004.lean#L484) · [第 16 条 · 义务](行为规范010.lean#L146) · [第 17 条 · 义务](行为规范010.lean#L150) · [第 18 条 · 数量上限](条文补录102.lean#L365) · [第 19 条 · 条件义务](条文补录403.lean#L756) · [第 21 条 · 依指定依据办理](条文补录1202.lean#L1261) · [第 25 条 · 义务](行为规范010.lean#L154) · [第 26 条 · 条件义务](条文补录403.lean#L769) · [第 27 条 · 提前量](条文补录102.lean#L376) · [第 28 条 · 条件义务](条文补录403.lean#L782) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1807) · [第 31 条 · 阶段义务](条文补录501.lean#L1380) · [第 32 条 · 条件义务](条文补录403.lean#L795) · [第 33 条 · 义务](行为规范010.lean#L158) · [第 34 条 · 禁止](行为规范010.lean#L162) · [第 36 条 · 规定要求核对](条文补录1401.lean#L1703) · [第 37 条 · 条件义务](条文补录403.lean#L808) · [第 39 条 · 义务](行为规范010.lean#L166) · [第 40 条 · 义务](行为规范010.lean#L170) · [第 41 条 · 鼓励事项](条文补录1502.lean#L1426) · [第 42 条 · 提前量](条文补录102.lean#L388) · [第 44 条 · 县级以上职责](条文补录702.lean#L1483) · [第 45 条 · 义务](行为规范010.lean#L174) · [第 47 条 · 义务](行为规范010.lean#L178) · [第 48 条 · 义务](行为规范010.lean#L182) · [第 49 条 · 义务](行为规范010.lean#L186) · [第 50 条 · 直接负责事项](条文补录801.lean#L1571) · [第 51 条 · 义务](行为规范010.lean#L190) · [第 52 条 · 义务](行为规范010.lean#L194) · [第 53 条 · 义务](行为规范010.lean#L198) · [第 54 条 · 规定要求核对](条文补录1401.lean#L1716) · [第 55 条 · 分句条件禁止](条文补录603.lean#L417) · [第 56 条 · 鼓励事项](条文补录1502.lean#L1440) · [第 57 条 · 规定要求核对](条文补录1401.lean#L1729) · [第 60 条 · 义务](行为规范010.lean#L202) · [第 61 条 · 义务](行为规范010.lean#L206) · [第 62 条 · 建立与健全事项](条文补录1601.lean#L1598) · [第 63 条 · 义务](行为规范010.lean#L210) · [第 64 条 · 义务](行为规范010.lean#L214) · [第 65 条 · 依指定依据办理](条文补录1202.lean#L1274) · [第 67 条 · 义务](行为规范010.lean#L218) · [第 68 条 · 义务](行为规范010.lean#L222) · [第 69 条 · 法律行政法规转致](条文补录1002.lean#L988) · [第 70 条 · 罚款区间](条文补录004.lean#L501) · [第 71 条 · 罚款区间](数值规则.lean#L2026) · [第 72 条 · 罚款区间](条文补录004.lean#L515) · [第 73 条 · 刑事责任分支](条文补录1002.lean#L1001) · [第 74 条 · 施行日](条文补录004.lean#L528) |
| [江苏省邮政条例](原文/江苏省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec) | 65 | [第 2 条 · 地域和事项](条文补录303.lean#L539) · [第 3 条 · 各级职责](条文补录702.lean#L1496) · [第 5 条 · 职责分工事项](条文补录801.lean#L1586) · [第 9 条 · 义务](行为规范010.lean#L229) · [第 11 条 · 直接禁止行为](条文补录1302.lean#L13) · [第 12 条 · 政策表述与事项](条文补录1902.lean#L671) · [第 14 条 · 义务](行为规范010.lean#L233) · [第 15 条 · 条件下的义务与禁止](条文补录603.lean#L430) · [第 17 条 · 条件义务](条文补录403.lean#L821) · [第 18 条 · 义务](行为规范010.lean#L237) · [第 19 条 · 期限余量](数值规则.lean#L2039) · [第 20 条 · 任一情形](条文补录004.lean#L541) · [第 21 条 · 条件义务](条文补录403.lean#L834) · [第 22 条 · 条件义务](条文补录403.lean#L847) · [第 25 条 · 日数余量](条文补录004.lean#L559) · [第 26 条 · 禁止行为](条文补录004.lean#L574) · [第 27 条 · 分句条件义务](条文补录603.lean#L443) · [第 30 条 · 禁止行为](条文补录004.lean#L598) · [第 31 条 · 禁止行为](条文补录004.lean#L615) · [第 32 条 · 提前量](条文补录102.lean#L400) · [第 33 条 · 条件义务](条文补录403.lean#L860) · [第 34 条 · 规定要求核对](条文补录1401.lean#L1742) · [第 36 条 · 鼓励事项](条文补录1502.lean#L1454) · [第 38 条 · 条件下的两项义务](条文补录603.lean#L456) · [第 40 条 · 政策表述与事项](条文补录1902.lean#L685) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L1611) · [第 47 条 · 阶段义务](条文补录501.lean#L1393) · [第 49 条 · 并列义务](条文补录403.lean#L873) · [第 50 条 · 义务](行为规范010.lean#L241) · [第 51 条 · 义务](行为规范010.lean#L245) · [第 54 条 · 罚款区间](条文补录004.lean#L633) · [第 55 条 · 罚款区间](条文补录004.lean#L646) · [第 56 条 · 罚款区间](条文补录004.lean#L659) · [第 57 条 · 罚款区间](条文补录004.lean#L674) · [第 58 条 · 刑事责任分支](条文补录1002.lean#L1014) · [第 59 条 · 罚款区间](条文补录004.lean#L687) · [第 60 条 · 罚款区间](条文补录004.lean#L700) · [第 62 条 · 罚款区间](条文补录004.lean#L713) · [第 63 条 · 罚款区间](条文补录004.lean#L726) · [第 64 条 · 刑事责任分支](条文补录1002.lean#L1027) |
| [江苏省野生动物保护条例](原文/江苏省野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b) | 39 | [第 6 条 · 县级以上职责](条文补录702.lean#L1509) · [第 9 条 · 并列两项任务](条文补录1101.lean#L1820) · [第 10 条 · 义务](行为规范010.lean#L252) · [第 11 条 · 义务](行为规范010.lean#L256) · [第 13 条 · 义务](行为规范010.lean#L260) · [第 14 条 · 普遍禁止](条文补录702.lean#L1522) · [第 16 条 · 及时办理](条文补录1202.lean#L1287) · [第 17 条 · 条件义务](条文补录403.lean#L886) · [第 18 条 · 义务](行为规范010.lean#L264) · [第 19 条 · 义务](行为规范010.lean#L268) · [第 22 条 · 列举情形之一](条文补录303.lean#L555) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L1624) · [第 35 条 · 罚款区间](数值规则.lean#L2054) · [第 36 条 · 罚款区间](条文补录004.lean#L739) · [第 37 条 · 倍数罚款](条文补录102.lean#L412) · [第 38 条 · 刑事责任分支](条文补录1002.lean#L1040) |
| [江苏省铁路安全管理条例](原文/江苏省铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be) | 64 | [第 2 条 · 地域和事项](条文补录303.lean#L579) · [第 4 条 · 职责分工事项](条文补录801.lean#L1601) · [第 5 条 · 义务](行为规范010.lean#L275) · [第 6 条 · 职责分工事项](条文补录801.lean#L1616) · [第 8 条 · 加强工作](条文补录1701.lean#L935) · [第 9 条 · 职责分工事项](条文补录801.lean#L1631) · [第 11 条 · 分句条件义务](条文补录603.lean#L469) · [第 12 条 · 规划方案核对](条文补录1401.lean#L1755) · [第 14 条 · 义务](行为规范010.lean#L279) · [第 15 条 · 义务](行为规范010.lean#L283) · [第 17 条 · 分句条件义务](条文补录603.lean#L482) · [第 19 条 · 依指定依据办理](条文补录1202.lean#L1300) · [第 20 条 · 依指定依据办理](条文补录1202.lean#L1313) · [第 22 条 · 普遍禁止](条文补录702.lean#L1535) · [第 23 条 · 条件下的两项义务](条文补录603.lean#L495) · [第 28 条 · 义务](行为规范010.lean#L287) · [第 29 条 · 普遍禁止](条文补录702.lean#L1548) · [第 30 条 · 条件下的两项义务](条文补录603.lean#L508) · [第 31 条 · 分句条件义务](条文补录603.lean#L521) · [第 32 条 · 义务](行为规范010.lean#L291) · [第 33 条 · 条件义务](条文补录403.lean#L899) · [第 34 条 · 义务](行为规范010.lean#L295) · [第 36 条 · 义务](行为规范010.lean#L299) · [第 37 条 · 义务](行为规范010.lean#L303) · [第 40 条 · 义务](行为规范010.lean#L307) · [第 42 条 · 义务](行为规范010.lean#L311) · [第 44 条 · 并列三项任务](条文补录1102.lean#L13) · [第 46 条 · 规定要求核对](条文补录1401.lean#L1768) · [第 47 条 · 禁止行为](条文补录004.lean#L752) · [第 48 条 · 条件义务](条文补录403.lean#L912) · [第 49 条 · 义务](行为规范010.lean#L315) · [第 51 条 · 加强工作](条文补录1701.lean#L948) · [第 53 条 · 义务](行为规范010.lean#L319) · [第 55 条 · 义务](行为规范010.lean#L323) · [第 56 条 · 义务](行为规范010.lean#L327) · [第 57 条 · 法律行政法规转致](条文补录1002.lean#L1053) · [第 58 条 · 罚款区间](条文补录004.lean#L769) · [第 59 条 · 罚款区间](条文补录004.lean#L782) · [第 60 条 · 罚款区间](条文补录004.lean#L795) · [第 61 条 · 罚款区间](数值规则.lean#L2067) · [第 62 条 · 刑事责任分支](条文补录1002.lean#L1066) |
| [江苏省长江水污染防治条例](原文/江苏省长江水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad) | 46 | [第 2 条 · 地域和事项](条文补录303.lean#L595) · [第 3 条 · 义务](行为规范002.lean#L941) · [第 4 条 · 职责分工事项](条文补录801.lean#L1646) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1637) · [第 6 条 · 义务](行为规范002.lean#L945) · [第 7 条 · 义务](行为规范002.lean#L949) · [第 8 条 · 周期办理](条文补录1202.lean#L1326) · [第 11 条 · 条件义务](条文补录403.lean#L925) · [第 13 条 · 义务](行为规范002.lean#L953) · [第 14 条 · 义务](行为规范002.lean#L957) · [第 15 条 · 义务](行为规范002.lean#L961) · [第 17 条 · 义务](行为规范002.lean#L965) · [第 18 条 · 义务](行为规范002.lean#L969) · [第 21 条 · 主体许可行为](条文补录902.lean#L649) · [第 24 条 · 义务](行为规范002.lean#L973) · [第 26 条 · 直接禁止行为](条文补录1302.lean#L26) · [第 27 条 · 义务](行为规范002.lean#L977) · [第 28 条 · 义务](行为规范002.lean#L981) · [第 29 条 · 义务](行为规范002.lean#L985) · [第 30 条 · 义务](行为规范002.lean#L989) · [第 31 条 · 规定要求核对](条文补录1401.lean#L1781) · [第 35 条 · 义务](行为规范002.lean#L993) · [第 36 条 · 义务](行为规范002.lean#L997) · [第 37 条 · 加强工作](条文补录1701.lean#L961) · [第 38 条 · 义务](行为规范002.lean#L1001) · [第 39 条 · 条件义务](条文补录403.lean#L938) · [第 40 条 · 直接负责事项](条文补录801.lean#L1661) · [第 41 条 · 义务](行为规范002.lean#L1005) · [第 42 条 · 法律法规转致](条文补录1002.lean#L1079) · [第 43 条 · 刑事责任分支](条文补录1002.lean#L1092) |
| [江苏省长江船舶污染防治条例](原文/江苏省长江船舶污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857) | 70 | [第 4 条 · 义务](行为规范010.lean#L334) · [第 5 条 · 职责分工事项](条文补录801.lean#L1676) · [第 6 条 · 义务](行为规范010.lean#L338) · [第 7 条 · 主体权利行使](条文补录902.lean#L662) · [第 11 条 · 数量下限](条文补录102.lean#L426) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L1650) · [第 14 条 · 义务](行为规范010.lean#L342) · [第 15 条 · 加强工作](条文补录1701.lean#L974) · [第 16 条 · 义务](行为规范010.lean#L346) · [第 17 条 · 直接禁止行为](条文补录1302.lean#L39) · [第 18 条 · 政策表述与事项](条文补录1902.lean#L699) · [第 19 条 · 义务](行为规范010.lean#L350) · [第 21 条 · 直接禁止行为](条文补录1302.lean#L52) · [第 24 条 · 条件义务](条文补录403.lean#L951) · [第 25 条 · 阶段禁止](条文补录501.lean#L1406) · [第 26 条 · 直接禁止行为](条文补录1302.lean#L65) · [第 27 条 · 鼓励事项](条文补录1502.lean#L1468) · [第 28 条 · 直接禁止行为](条文补录1302.lean#L78) · [第 32 条 · 条件义务](条文补录403.lean#L964) · [第 35 条 · 直接禁止行为](条文补录1302.lean#L91) · [第 36 条 · 规定要求核对](条文补录1401.lean#L1794) · [第 39 条 · 义务](行为规范010.lean#L354) · [第 41 条 · 条件义务](条文补录403.lean#L977) · [第 42 条 · 义务](行为规范010.lean#L358) · [第 43 条 · 条件义务](条文补录403.lean#L990) · [第 45 条 · 义务](行为规范010.lean#L362) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L870) · [第 47 条 · 立即办理](条文补录1202.lean#L1339) · [第 48 条 · 条件义务](条文补录403.lean#L1003) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L636) · [第 54 条 · 建立或设立事项](条文补录1601.lean#L1663) · [第 55 条 · 法律行政法规转致](条文补录1002.lean#L1105) · [第 56 条 · 罚款区间](条文补录004.lean#L808) · [第 57 条 · 罚款区间](条文补录004.lean#L822) · [第 58 条 · 罚款区间](条文补录004.lean#L835) · [第 59 条 · 罚款区间](数值规则.lean#L2080) · [第 60 条 · 罚款区间](条文补录004.lean#L848) · [第 61 条 · 任一情形](条文补录004.lean#L861) · [第 62 条 · 罚款区间](条文补录004.lean#L877) · [第 63 条 · 罚款区间](条文补录004.lean#L891) · [第 64 条 · 罚款区间](条文补录004.lean#L904) · [第 65 条 · 罚款区间](条文补录004.lean#L917) · [第 67 条 · 刑事责任分支](条文补录1002.lean#L1118) |
| [江苏省防洪条例](原文/江苏省防洪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934) | 46 | [第 3 条 · 义务](行为规范010.lean#L369) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L1676) · [第 14 条 · 规划方案核对](条文补录1401.lean#L1807) · [第 15 条 · 分句条件义务](条文补录603.lean#L534) · [第 20 条 · 依指定依据办理](条文补录1202.lean#L1352) · [第 21 条 · 阶段义务](条文补录501.lean#L1419) · [第 23 条 · 义务](行为规范010.lean#L373) · [第 25 条 · 义务](行为规范010.lean#L377) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L883) · [第 28 条 · 阶段义务](条文补录501.lean#L1432) · [第 29 条 · 阶段义务](条文补录501.lean#L1445) · [第 34 条 · 义务](行为规范010.lean#L381) · [第 35 条 · 加强工作](条文补录1701.lean#L987) · [第 38 条 · 县级以上职责](条文补录702.lean#L1561) · [第 40 条 · 罚款区间](数值规则.lean#L2093) · [第 42 条 · 刑事责任分支](条文补录1002.lean#L1131) · [第 43 条 · 条件许可行为](条文补录902.lean#L675) |
| [江苏省防震减灾条例](原文/江苏省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1) | 56 | [第 2 条 · 地域和事项](条文补录303.lean#L611) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1689) · [第 5 条 · 义务](行为规范010.lean#L388) · [第 7 条 · 义务](行为规范010.lean#L392) · [第 8 条 · 鼓励与支持事项](条文补录1502.lean#L1482) · [第 9 条 · 义务](行为规范010.lean#L396) · [第 10 条 · 义务](行为规范010.lean#L400) · [第 11 条 · 依指定依据办理](条文补录1202.lean#L1365) · [第 12 条 · 义务](行为规范010.lean#L404) · [第 14 条 · 依指定依据办理](条文补录1202.lean#L1378) · [第 18 条 · 普遍禁止](条文补录702.lean#L1574) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L896) · [第 25 条 · 并列义务](条文补录403.lean#L1016) · [第 26 条 · 义务](行为规范010.lean#L408) · [第 28 条 · 条件下的两项禁止](条文补录603.lean#L547) · [第 29 条 · 义务](行为规范010.lean#L412) · [第 31 条 · 义务](行为规范010.lean#L416) · [第 32 条 · 鼓励事项](条文补录1502.lean#L1496) · [第 33 条 · 义务](行为规范010.lean#L420) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L1702) · [第 36 条 · 逐年办理](条文补录1202.lean#L1391) · [第 37 条 · 义务](行为规范010.lean#L424) · [第 39 条 · 直接负责事项](条文补录801.lean#L1691) · [第 41 条 · 义务](行为规范010.lean#L428) · [第 42 条 · 义务](行为规范010.lean#L432) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L909) · [第 44 条 · 义务](行为规范010.lean#L436) · [第 45 条 · 加强工作](条文补录1701.lean#L1000) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L922) · [第 47 条 · 义务](行为规范010.lean#L440) · [第 48 条 · 县级以上职责](条文补录702.lean#L1587) · [第 49 条 · 县级以上职责](条文补录702.lean#L1600) · [第 50 条 · 义务](行为规范010.lean#L444) · [第 51 条 · 任一情形](条文补录004.lean#L930) · [第 52 条 · 罚款区间](条文补录004.lean#L947) · [第 53 条 · 罚款区间](数值规则.lean#L2106) |
| [江苏省院前医疗急救条例](原文/江苏省院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634) | 18 | [第 2 条 · 地域和事项](条文补录303.lean#L627) · [第 3 条 · 县级以上职责](条文补录702.lean#L1613) · [第 5 条 · 义务](行为规范002.lean#L1012) · [第 6 条 · 普遍禁止](条文补录702.lean#L1626) · [第 8 条 · 数量下限](条文补录102.lean#L438) · [第 14 条 · 政策表述与事项](条文补录1902.lean#L713) · [第 17 条 · 刑事责任分支](条文补录1002.lean#L1144) |
| [江苏省集体协商条例](原文/江苏省集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf) | 59 | [第 2 条 · 地域和事项](条文补录303.lean#L644) · [第 3 条 · 义务](行为规范010.lean#L451) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L1715) · [第 7 条 · 义务](行为规范010.lean#L455) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L649) · [第 13 条 · 任一情形](条文补录004.lean#L961) · [第 14 条 · 条件许可行为](条文补录902.lean#L688) · [第 15 条 · 日数余量](条文补录004.lean#L979) · [第 16 条 · 数量上限](条文补录102.lean#L452) · [第 18 条 · 日数余量](条文补录004.lean#L995) · [第 19 条 · 日数余量](条文补录004.lean#L1010) · [第 20 条 · 主体许可行为](条文补录902.lean#L701) · [第 21 条 · 条件义务](条文补录403.lean#L1029) · [第 22 条 · 义务与禁止](条文补录603.lean#L560) · [第 24 条 · 日数余量](条文补录004.lean#L1023) · [第 25 条 · 直接禁止行为](条文补录1302.lean#L104) · [第 26 条 · 过半数](条文补录102.lean#L464) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L662) · [第 29 条 · 分项义务](条文补录303.lean#L660) · [第 32 条 · 列举情形之一](条文补录303.lean#L682) · [第 35 条 · 日数余量](条文补录004.lean#L1038) · [第 36 条 · 期限余量](数值规则.lean#L2119) · [第 37 条 · 日数余量](条文补录004.lean#L1052) · [第 38 条 · 条件许可行为](条文补录902.lean#L714) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L675) · [第 44 条 · 日数余量](条文补录004.lean#L1072) · [第 46 条 · 义务](行为规范010.lean#L459) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L1728) · [第 49 条 · 周期办理](条文补录1202.lean#L1404) · [第 51 条 · 日数余量](条文补录004.lean#L1086) · [第 53 条 · 条件许可行为](条文补录902.lean#L727) · [第 54 条 · 刑事责任分支](条文补录1002.lean#L1157) · [第 55 条 · 罚款区间](条文补录004.lean#L1100) · [第 56 条 · 刑事责任分支](条文补录1002.lean#L1170) · [第 57 条 · 刑事责任分支](条文补录1002.lean#L1183) |
| [江苏省非物质文化遗产保护条例](原文/江苏省非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662) | 59 | [第 2 条 · 地域和事项](条文补录303.lean#L703) · [第 5 条 · 义务](行为规范010.lean#L466) · [第 6 条 · 直接负责事项](条文补录801.lean#L1706) · [第 7 条 · 鼓励与支持事项](条文补录1502.lean#L1510) · [第 10 条 · 期限余量](数值规则.lean#L2132) · [第 11 条 · 条件义务](条文补录403.lean#L1042) · [第 13 条 · 及时办理](条文补录1202.lean#L1417) · [第 15 条 · 义务](行为规范010.lean#L470) · [第 16 条 · 主体许可行为](条文补录902.lean#L740) · [第 17 条 · 分项义务](条文补录303.lean#L719) · [第 19 条 · 义务](行为规范010.lean#L474) · [第 20 条 · 日数余量](条文补录004.lean#L1121) · [第 26 条 · 全部条件](条文补录004.lean#L1135) · [第 27 条 · 分项义务](条文补录303.lean#L738) · [第 31 条 · 清单义务适用](条文补录2001.lean#L363) · [第 32 条 · 义务](行为规范010.lean#L478) · [第 36 条 · 义务](行为规范010.lean#L482) · [第 37 条 · 鼓励与支持事项](条文补录1502.lean#L1524) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L727) · [第 40 条 · 鼓励与支持事项](条文补录1502.lean#L1538) · [第 41 条 · 普遍禁止](条文补录702.lean#L1639) · [第 43 条 · 依指定依据办理](条文补录1202.lean#L1430) · [第 45 条 · 义务](行为规范010.lean#L486) · [第 46 条 · 义务](行为规范010.lean#L490) · [第 47 条 · 县级以上职责](条文补录702.lean#L1652) · [第 48 条 · 义务](行为规范010.lean#L494) · [第 50 条 · 政策表述与事项](条文补录1902.lean#L741) · [第 51 条 · 条件义务](条文补录403.lean#L1055) · [第 52 条 · 县级以上职责](条文补录702.lean#L1665) · [第 53 条 · 义务](行为规范010.lean#L498) · [第 54 条 · 分句条件义务](条文补录603.lean#L573) · [第 55 条 · 罚款区间](条文补录004.lean#L1151) · [第 57 条 · 罚款区间](条文补录004.lean#L1164) |
| [江苏省非税收入管理条例](原文/江苏省非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3) | 39 | [第 4 条 · 并列原则核对](条文补录1401.lean#L1820) · [第 5 条 · 义务](行为规范010.lean#L505) · [第 7 条 · 并列原则核对](条文补录1402.lean#L13) · [第 9 条 · 分句条件禁止](条文补录603.lean#L586) · [第 10 条 · 义务与禁止](条文补录603.lean#L599) · [第 11 条 · 分项义务](条文补录303.lean#L757) · [第 14 条 · 义务](行为规范010.lean#L509) · [第 15 条 · 义务](行为规范010.lean#L513) · [第 16 条 · 义务](行为规范010.lean#L517) · [第 17 条 · 及时办理](条文补录1202.lean#L1443) · [第 18 条 · 批准或同意等前提](条文补录501.lean#L1458) · [第 19 条 · 直接禁止行为](条文补录1302.lean#L117) · [第 20 条 · 义务](行为规范010.lean#L521) · [第 23 条 · 擅自行为限制](条文补录1302.lean#L130) · [第 24 条 · 直接禁止行为](条文补录1302.lean#L143) · [第 25 条 · 列举情形之一](条文补录303.lean#L777) · [第 28 条 · 义务](行为规范010.lean#L525) · [第 29 条 · 义务](行为规范010.lean#L529) · [第 30 条 · 义务](行为规范010.lean#L533) · [第 31 条 · 义务](行为规范010.lean#L537) · [第 32 条 · 义务](行为规范010.lean#L541) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L1741) · [第 34 条 · 主体权利行使](条文补录902.lean#L753) · [第 37 条 · 任一情形](条文补录004.lean#L1177) |
| [江苏省预防化解矛盾纠纷条例](原文/江苏省预防化解矛盾纠纷条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad) | 50 | [第 2 条 · 地域和事项](条文补录303.lean#L798) · [第 4 条 · 分项义务](条文补录303.lean#L814) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L1754) · [第 6 条 · 义务](行为规范010.lean#L548) · [第 7 条 · 职责分工事项](条文补录801.lean#L1721) · [第 8 条 · 义务](行为规范010.lean#L552) · [第 9 条 · 并列四项任务](条文补录1102.lean#L26) · [第 10 条 · 并列两项任务](条文补录1102.lean#L39) · [第 13 条 · 义务](行为规范010.lean#L556) · [第 14 条 · 义务](行为规范010.lean#L560) · [第 15 条 · 义务](行为规范010.lean#L564) · [第 19 条 · 义务](行为规范010.lean#L568) · [第 20 条 · 义务](行为规范010.lean#L572) · [第 21 条 · 义务](行为规范010.lean#L576) · [第 22 条 · 清单许可适用](条文补录2001.lean#L377) · [第 24 条 · 义务](行为规范010.lean#L580) · [第 25 条 · 义务](行为规范010.lean#L584) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L755) · [第 27 条 · 政策表述与事项](条文补录1902.lean#L769) · [第 28 条 · 主体许可行为](条文补录902.lean#L766) · [第 29 条 · 条件义务](条文补录403.lean#L1068) · [第 30 条 · 分句条件义务](条文补录603.lean#L612) · [第 31 条 · 条件许可行为](条文补录902.lean#L779) · [第 32 条 · 鼓励事项](条文补录1502.lean#L1552) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L688) · [第 35 条 · 鼓励事项](条文补录1502.lean#L1566) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L701) · [第 41 条 · 义务](行为规范010.lean#L588) · [第 43 条 · 义务](行为规范010.lean#L592) · [第 44 条 · 依指定依据办理](条文补录1202.lean#L1456) · [第 45 条 · 义务](行为规范010.lean#L596) · [第 46 条 · 周期办理](条文补录1202.lean#L1469) · [第 47 条 · 义务](行为规范010.lean#L600) · [第 50 条 · 施行日](条文补录004.lean#L1194) |
| [江苏省预防未成年人犯罪条例](原文/江苏省预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d) | 53 | [第 2 条 · 地域和事项](条文补录303.lean#L835) · [第 5 条 · 分项义务](条文补录303.lean#L851) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L1767) · [第 11 条 · 及时办理](条文补录1202.lean#L1482) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L1780) · [第 13 条 · 义务](行为规范010.lean#L607) · [第 14 条 · 义务](行为规范010.lean#L611) · [第 15 条 · 义务](行为规范010.lean#L615) · [第 17 条 · 义务](行为规范010.lean#L619) · [第 18 条 · 义务](行为规范010.lean#L623) · [第 20 条 · 条件义务](条文补录403.lean#L1081) · [第 22 条 · 及时办理](条文补录1202.lean#L1495) · [第 24 条 · 条件义务](条文补录403.lean#L1094) · [第 25 条 · 条件下的两项义务](条文补录603.lean#L625) · [第 28 条 · 任一情形](条文补录004.lean#L1207) · [第 31 条 · 条件义务](条文补录403.lean#L1107) · [第 33 条 · 年满周岁](条文补录102.lean#L479) · [第 37 条 · 义务](行为规范010.lean#L627) · [第 39 条 · 义务](行为规范010.lean#L631) · [第 42 条 · 分句条件义务](条文补录603.lean#L638) · [第 43 条 · 鼓励与支持事项](条文补录1502.lean#L1580) · [第 44 条 · 义务](行为规范010.lean#L635) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L714) · [第 46 条 · 并列三项任务](条文补录1102.lean#L52) · [第 49 条 · 及时办理](条文补录1202.lean#L1508) · [第 52 条 · 刑事责任分支](条文补录1002.lean#L1196) · [第 53 条 · 施行日](条文补录004.lean#L1224) |
| [江苏省风景名胜区管理条例](原文/江苏省风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6) | 34 | [第 3 条 · 地域和事项](条文补录303.lean#L874) · [第 5 条 · 义务](行为规范010.lean#L642) · [第 12 条 · 条件下的两项义务](条文补录603.lean#L651) · [第 13 条 · 义务](行为规范010.lean#L646) · [第 16 条 · 规划方案核对](条文补录1402.lean#L26) · [第 25 条 · 直接禁止行为](条文补录1302.lean#L156) · [第 30 条 · 罚款区间](条文补录004.lean#L1237) · [第 31 条 · 罚款区间](数值规则.lean#L2146) · [第 32 条 · 任一情形](条文补录004.lean#L1250) · [第 33 条 · 罚款区间](条文补录004.lean#L1266) |
| [江苏省食品安全条例](原文/江苏省食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8) | 80 | [第 5 条 · 县级以上职责](条文补录702.lean#L1678) · [第 7 条 · 直接负责事项](条文补录801.lean#L1736) · [第 8 条 · 乡镇和街道职责](条文补录702.lean#L1691) · [第 9 条 · 义务](行为规范010.lean#L653) · [第 10 条 · 义务](行为规范010.lean#L657) · [第 11 条 · 条件义务](条文补录403.lean#L1120) · [第 12 条 · 并列两项任务](条文补录1102.lean#L65) · [第 15 条 · 条件下的两项义务](条文补录603.lean#L664) · [第 16 条 · 义务](行为规范010.lean#L661) · [第 19 条 · 数量下限](条文补录102.lean#L491) · [第 20 条 · 鼓励事项](条文补录1502.lean#L1594) · [第 23 条 · 分项义务](条文补录303.lean#L890) · [第 24 条 · 及时办理](条文补录1202.lean#L1521) · [第 25 条 · 义务](行为规范010.lean#L665) · [第 27 条 · 分句条件义务](条文补录603.lean#L677) · [第 28 条 · 义务](行为规范010.lean#L669) · [第 29 条 · 条件下的义务与禁止](条文补录603.lean#L690) · [第 30 条 · 数量下限](条文补录102.lean#L503) · [第 31 条 · 并列两项任务](条文补录1102.lean#L78) · [第 34 条 · 义务](行为规范010.lean#L673) · [第 35 条 · 分句条件义务](条文补录603.lean#L703) · [第 36 条 · 数量下限](条文补录102.lean#L519) · [第 37 条 · 分句条件义务](条文补录603.lean#L716) · [第 40 条 · 条件义务](条文补录403.lean#L1133) · [第 41 条 · 义务](行为规范010.lean#L677) · [第 45 条 · 数量下限](条文补录102.lean#L531) · [第 46 条 · 鼓励事项](条文补录1502.lean#L1608) · [第 47 条 · 分项义务](条文补录303.lean#L912) · [第 48 条 · 分句条件义务](条文补录603.lean#L729) · [第 49 条 · 条件义务](条文补录403.lean#L1146) · [第 50 条 · 义务](行为规范010.lean#L681) · [第 51 条 · 义务](行为规范010.lean#L685) · [第 53 条 · 义务](行为规范010.lean#L689) · [第 56 条 · 条件义务](条文补录403.lean#L1159) · [第 57 条 · 条件义务](条文补录403.lean#L1172) · [第 58 条 · 主体许可行为](条文补录902.lean#L792) · [第 59 条 · 分句条件义务](条文补录603.lean#L742) · [第 61 条 · 义务](行为规范010.lean#L693) · [第 62 条 · 义务](行为规范010.lean#L697) · [第 63 条 · 义务](行为规范010.lean#L701) · [第 64 条 · 义务](行为规范010.lean#L705) · [第 65 条 · 义务](行为规范010.lean#L709) · [第 66 条 · 期限余量](数值规则.lean#L2159) · [第 68 条 · 规定要求核对](条文补录1402.lean#L39) · [第 69 条 · 法律法规转致](条文补录1002.lean#L1209) · [第 70 条 · 罚款区间](条文补录004.lean#L1279) · [第 71 条 · 罚款区间](条文补录004.lean#L1297) · [第 72 条 · 罚款区间](条文补录004.lean#L1313) · [第 73 条 · 罚款区间](条文补录004.lean#L1326) · [第 74 条 · 罚款区间](条文补录004.lean#L1340) · [第 75 条 · 罚款区间](条文补录004.lean#L1354) · [第 76 条 · 罚款区间](条文补录004.lean#L1367) · [第 77 条 · 罚款区间](条文补录004.lean#L1380) · [第 78 条 · 刑事责任分支](条文补录1002.lean#L1222) · [第 80 条 · 施行日](条文补录004.lean#L1393) |
| [江苏省食品小作坊和食品摊贩管理条例](原文/江苏省食品小作坊和食品摊贩管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893) | 53 | [第 4 条 · 各级职责](条文补录702.lean#L1704) · [第 5 条 · 职责分工事项](条文补录801.lean#L1751) · [第 6 条 · 村居委员会职责](条文补录702.lean#L1717) · [第 7 条 · 主体权利行使](条文补录902.lean#L805) · [第 8 条 · 鼓励事项](条文补录1502.lean#L1622) · [第 9 条 · 义务](行为规范010.lean#L716) · [第 10 条 · 分项义务](条文补录303.lean#L933) · [第 11 条 · 义务](行为规范010.lean#L720) · [第 12 条 · 分句条件义务](条文补录603.lean#L755) · [第 14 条 · 义务](行为规范010.lean#L724) · [第 15 条 · 分项义务](条文补录303.lean#L952) · [第 16 条 · 数量下限](条文补录102.lean#L543) · [第 18 条 · 分句条件义务](条文补录603.lean#L768) · [第 19 条 · 禁止行为](条文补录004.lean#L1406) · [第 20 条 · 条件义务](条文补录403.lean#L1185) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L727) · [第 24 条 · 乡镇和街道职责](条文补录702.lean#L1730) · [第 25 条 · 乡镇和街道职责](条文补录702.lean#L1743) · [第 27 条 · 分项义务](条文补录303.lean#L976) · [第 28 条 · 禁止行为](条文补录004.lean#L1431) · [第 29 条 · 鼓励事项](条文补录1502.lean#L1636) · [第 30 条 · 义务](行为规范010.lean#L728) · [第 32 条 · 义务](行为规范010.lean#L732) · [第 33 条 · 标准规范核对](条文补录1402.lean#L52) · [第 34 条 · 义务](行为规范010.lean#L736) · [第 35 条 · 条件义务](条文补录403.lean#L1198) · [第 36 条 · 义务](行为规范010.lean#L740) · [第 37 条 · 义务](行为规范010.lean#L744) · [第 38 条 · 乡镇和街道职责](条文补录702.lean#L1756) · [第 39 条 · 义务](行为规范010.lean#L748) · [第 40 条 · 县级以上职责](条文补录702.lean#L1769) · [第 41 条 · 罚款区间](条文补录004.lean#L1447) · [第 42 条 · 罚款区间](条文补录004.lean#L1460) · [第 43 条 · 罚款区间](条文补录004.lean#L1473) · [第 44 条 · 罚款区间](条文补录004.lean#L1486) · [第 45 条 · 罚款区间](数值规则.lean#L2174) · [第 46 条 · 罚款区间](条文补录004.lean#L1499) · [第 52 条 · 刑事责任分支](条文补录1002.lean#L1235) |
| [江苏省高速公路条例](原文/江苏省高速公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3) | 67 | [第 4 条 · 职责分工事项](条文补录801.lean#L1766) · [第 8 条 · 义务](行为规范010.lean#L755) · [第 10 条 · 依指定依据办理](条文补录1202.lean#L1534) · [第 11 条 · 分句条件义务](条文补录603.lean#L781) · [第 13 条 · 义务](行为规范010.lean#L759) · [第 14 条 · 分句条件义务](条文补录603.lean#L794) · [第 15 条 · 分句条件义务](条文补录603.lean#L807) · [第 16 条 · 义务](行为规范010.lean#L763) · [第 17 条 · 条件义务](条文补录403.lean#L1211) · [第 18 条 · 加强工作](条文补录1701.lean#L1013) · [第 20 条 · 直接禁止行为](条文补录1302.lean#L169) · [第 21 条 · 分句条件义务](条文补录603.lean#L820) · [第 26 条 · 主体许可行为](条文补录902.lean#L818) · [第 27 条 · 条件义务](条文补录403.lean#L1224) · [第 28 条 · 条件下的两项义务](条文补录603.lean#L833) · [第 32 条 · 阶段义务](条文补录501.lean#L1471) · [第 40 条 · 及时办理](条文补录1202.lean#L1547) · [第 41 条 · 直接负责事项](条文补录801.lean#L1781) · [第 43 条 · 义务](行为规范010.lean#L767) · [第 44 条 · 阶段义务](条文补录501.lean#L1484) · [第 47 条 · 义务](行为规范010.lean#L771) · [第 48 条 · 制定文件](条文补录1601.lean#L1793) · [第 50 条 · 条件义务](条文补录403.lean#L1237) · [第 51 条 · 普遍禁止](条文补录702.lean#L1782) · [第 52 条 · 义务](行为规范010.lean#L775) · [第 54 条 · 罚款上限](条文补录102.lean#L555) · [第 55 条 · 罚款区间](条文补录004.lean#L1512) · [第 56 条 · 罚款区间](条文补录004.lean#L1525) · [第 57 条 · 罚款上限](条文补录102.lean#L567) · [第 58 条 · 罚款上限](条文补录102.lean#L578) · [第 59 条 · 条件义务](条文补录403.lean#L1250) · [第 60 条 · 任一情形](条文补录004.lean#L1538) · [第 62 条 · 罚款区间](数值规则.lean#L2187) · [第 63 条 · 罚款区间](条文补录004.lean#L1560) · [第 65 条 · 义务](行为规范010.lean#L779) |
| [江苏省高速公路灭火与应急救援条例](原文/江苏省高速公路灭火与应急救援条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438) | 16 | [第 2 条 · 地域和事项](条文补录303.lean#L997) · [第 4 条 · 并列四项任务](条文补录1102.lean#L91) · [第 5 条 · 立即办理](条文补录1202.lean#L1560) · [第 6 条 · 阶段义务](条文补录501.lean#L1497) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L1806) · [第 9 条 · 分句条件义务](条文补录603.lean#L846) · [第 13 条 · 直接负责事项](条文补录801.lean#L1796) · [第 16 条 · 施行日](条文补录004.lean#L1573) |
| [苏南国家自主创新示范区条例](原文/苏南国家自主创新示范区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294) | 64 | [第 4 条 · 建立与健全事项](条文补录1601.lean#L1819) · [第 5 条 · 义务](行为规范002.lean#L1019) · [第 11 条 · 义务](行为规范002.lean#L1023) · [第 13 条 · 规划方案核对](条文补录1402.lean#L65) · [第 14 条 · 义务](行为规范002.lean#L1027) · [第 15 条 · 直接禁止行为](条文补录1302.lean#L182) · [第 16 条 · 义务](行为规范002.lean#L1031) · [第 17 条 · 许可条件与方式](条文补录2101.lean#L740) · [第 20 条 · 支持事项](条文补录1502.lean#L1650) · [第 21 条 · 支持事项](条文补录1502.lean#L1664) · [第 22 条 · 主体许可行为](条文补录902.lean#L831) · [第 23 条 · 主体许可行为](条文补录902.lean#L844) · [第 25 条 · 政策表述与事项](条文补录1902.lean#L783) · [第 26 条 · 义务](行为规范002.lean#L1035) · [第 27 条 · 比例下限](条文补录102.lean#L589) · [第 29 条 · 义务](行为规范002.lean#L1039) · [第 31 条 · 政策表述与事项](条文补录1902.lean#L797) · [第 34 条 · 支持事项](条文补录1502.lean#L1678) · [第 35 条 · 义务](行为规范002.lean#L1043) · [第 36 条 · 鼓励事项](条文补录1502.lean#L1692) · [第 38 条 · 主体许可行为](条文补录902.lean#L857) · [第 40 条 · 鼓励事项](条文补录1502.lean#L1706) · [第 41 条 · 许可条件与方式](条文补录2101.lean#L753) · [第 42 条 · 义务](行为规范002.lean#L1047) · [第 44 条 · 义务](行为规范002.lean#L1051) · [第 45 条 · 鼓励事项](条文补录1502.lean#L1720) · [第 46 条 · 政策表述与事项](条文补录1902.lean#L811) · [第 47 条 · 鼓励事项](条文补录1502.lean#L1734) · [第 48 条 · 支持事项](条文补录1502.lean#L1748) · [第 51 条 · 支持事项](条文补录1502.lean#L1762) · [第 52 条 · 支持事项](条文补录1502.lean#L1776) · [第 54 条 · 并列三项任务](条文补录1102.lean#L104) · [第 57 条 · 义务](行为规范002.lean#L1055) · [第 58 条 · 义务](行为规范002.lean#L1059) · [第 60 条 · 义务](行为规范002.lean#L1063) · [第 61 条 · 义务](行为规范002.lean#L1067) · [第 62 条 · 条件许可行为](条文补录902.lean#L870) |
| [江苏省人民代表大会常务委员会关于停止执行《江苏省法律援助条例》等8件地方性法规中若干行政许可事项有关规定的决定](原文/江苏省人民代表大会常务委员会关于停止执行《江苏省法律援助条例》等8件地方性法规中若干行政许可事项有关规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b5201067) | 待核 | — |
| [江苏省人民代表大会常务委员会关于停止执行《江苏省环境保护条例》第四十四条处罚权限规定的决定](原文/江苏省人民代表大会常务委员会关于停止执行《江苏省环境保护条例》第四十四条处罚权限规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e0901090) | 待核 | — |
| [江苏省人民代表大会常务委员会关于加强人民法院执行工作的决定](原文/江苏省人民代表大会常务委员会关于加强人民法院执行工作的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1e0b334855) | 待核 | — |
| [江苏省人民代表大会常务委员会关于大气污染物和水污染物环境保护税适用税额的决定](原文/江苏省人民代表大会常务委员会关于大气污染物和水污染物环境保护税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb0b56fd4) | 待核 | — |
| [江苏省人民代表大会常务委员会关于耕地占用税适用税额的决定](原文/江苏省人民代表大会常务委员会关于耕地占用税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cacf3b5100dec) | 待核 | — |
| [江苏省人民代表大会常务委员会关于苏州市人民政府在苏州工业园规划区内土地审批权限的决定](原文/江苏省人民代表大会常务委员会关于苏州市人民政府在苏州工业园规划区内土地审批权限的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4a8d0057f) | 待核 | — |
| [江苏省人民代表大会常务委员会关于限制开山采石的决定](原文/江苏省人民代表大会常务委员会关于限制开山采石的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2620ced60989) | 待核 | — |
| [江苏省人民代表大会常务委员会关于高邮市菱塘回族乡代表名额另加百分之五的决定](原文/江苏省人民代表大会常务委员会关于高邮市菱塘回族乡代表名额另加百分之五的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce25e90e21) | 待核 | — |
| [江苏省价格条例](原文/江苏省价格条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9cd96d94bf9) | 待核 | — |
| [江苏省公安机关警务辅助人员管理条例](原文/江苏省公安机关警务辅助人员管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175b5e7c5927419) | 待核 | — |
