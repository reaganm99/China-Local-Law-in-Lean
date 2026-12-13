# 江苏省地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **250 件**。其中 240 件合计 **12,427 条**，10 件条数待核。已开始 240 件，含 11889 条规则和 237 条施行日。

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

### [江苏省保障和促进宜兴陶瓷高质量发展条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c)

索引公布日 2026-01-20，施行日 2026-06-01。

> 第八条　宜兴陶瓷生产经营主体应当依照法律、法规和相关标准从事生产、加工、销售等生产经营活动，落实安全生产责任。
> 宜兴陶瓷生产经营主体应当遵守社会公德、商业道德，诚实守信、公平竞争，保障消费者合法权益；不得对陶瓷制品的性能、功能、质量、类别、来源、销售状况、用户评价、交易信息、经营数据等相关信息作虚假或者引人误解的商业宣传，欺骗、误导公众。

[第 8 条 · 第二款商业宣传禁令 · 查看 Lean 形式化](江苏省保障和促进宜兴陶瓷高质量发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款商业宣传禁令。判断宜兴陶瓷生产经营主体对陶瓷制品相关信息实施的商业宣传是否触及本款禁令。 -/
def prohibitedCeramicPromotion
    (operator relatedInfo commercialPromotion falseInfo misleading : Bool) : Bool :=
  operator && relatedInfo && commercialPromotion && (falseInfo || misleading)

theorem misleadingPromotionIsProhibited (falseInfo : Bool) :
    prohibitedCeramicPromotion true true true falseInfo true = true := by
  cases falseInfo <;> decide

example : prohibitedCeramicPromotion true true true true false = true := by decide
example : prohibitedCeramicPromotion true true true false false = false := by decide
```

</details>

> 第十二条　无锡市、宜兴市人民政府应当对宜兴陶瓷文化资源相对集中、特色鲜明、保持完整的历史文化街区、传统村落、特色产业集聚区、生产展陈场景等特定区域，实行区域性整体保护，制定保护措施，在政策优惠、资金投入、基础设施建设等方面给予支持和保障。

[第 12 条 · 区域性整体保护 · 查看 Lean 形式化](江苏省保障和促进宜兴陶瓷高质量发展条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域性整体保护。判断无锡市、宜兴市人民政府对特定区域实行整体保护的条文条件。 -/
def requiresRegionalProtection
    (responsibleCity specificArea concentrated distinctive intact : Bool) : Bool :=
  responsibleCity && specificArea && concentrated && distinctive && intact

theorem integrityIsRequiredForRegionalProtection (intact : Bool) :
    requiresRegionalProtection true true true true intact = intact := by
  cases intact <;> decide

example : requiresRegionalProtection true true true true true = true := by decide
example : requiresRegionalProtection true true true false true = false := by decide
```

</details>

### [江苏省信访条例](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279)

索引公布日 2021-07-29，施行日 2021-10-01。

> 第二十八条　人民政府信访工作机构收到信访事项，应当录入信访信息系统，在七个工作日内按照下列方式处理：
> （一）属于本级人民政府及其工作部门职责范围的信访事项，转送有权处理的行政机关；
> （二）属于下级人民政府及其工作部门职责范围的信访事项，转送下级信访工作机构或者直接转送有权处理的行政机关；
> （三）属于其他国家机关职责范围的信访事项，转送有关国家机关。
> 对重要信访事项，可以直接交办有权处理的国家机关。

[第 28 条 · 收到信访事项后的常规转送 · 查看 Lean 形式化](江苏省信访条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收到信访事项后的常规转送。录入系统，依事项所属职责在七个工作日内转送。重要事项另有直接交办权限。 -/
inductive PetitionJurisdiction where
  | sameLevel | lowerLevel | otherStateBody

inductive PetitionDestination where
  | competentAdministrativeBody | lowerLevelPetitionOffice | relevantStateBody

def ordinaryPetitionReferral (jurisdiction : PetitionJurisdiction)
    (destination : PetitionDestination) (recorded : Bool) (workdays : Nat) : Prop :=
  recorded = true ∧ workdays ≤ 7 ∧
    match jurisdiction, destination with
    | .sameLevel, .competentAdministrativeBody => True
    | .lowerLevel, .lowerLevelPetitionOffice => True
    | .lowerLevel, .competentAdministrativeBody => True
    | .otherStateBody, .relevantStateBody => True
    | _, _ => False

theorem lowerLevelDirectReferral (recorded : Bool) (workdays : Nat) :
    ordinaryPetitionReferral .lowerLevel .competentAdministrativeBody recorded workdays ↔
      recorded = true ∧ workdays ≤ 7 := by
  simp [ordinaryPetitionReferral]

example : ordinaryPetitionReferral .lowerLevel .competentAdministrativeBody true 7 := by
  unfold ordinaryPetitionReferral
  decide

example : ¬ ordinaryPetitionReferral .lowerLevel .lowerLevelPetitionOffice true 8 := by
  unfold ordinaryPetitionReferral
  decide
```

</details>

> 第三十七条　国家机关办理申诉、求决类信访事项，应当调查核实，作出处理意见，并书面答复信访人。
> 请求事实清楚，符合法律、法规、规章、政策或者其他有关规定的，予以支持。作出支持信访请求意见的国家机关，应当督促有关机关或者单位限期执行。

[第 37 条 · 申诉、求决类信访事项处理 · 查看 Lean 形式化](江苏省信访条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申诉、求决类信访事项处理。调查核实、作出处理意见并书面答复。事实清楚且符合有关规定时应予支持，支持请求后须督促限期执行。 -/
def petitionDisposition (investigated opinionIssued writtenReply factsClear compliant
    supported executionFollowup : Bool) : Prop :=
  investigated = true ∧ opinionIssued = true ∧ writtenReply = true ∧
    (factsClear = true → compliant = true → supported = true) ∧
    (supported = true → executionFollowup = true)

theorem supportRequiresExecutionFollowup
    (investigated opinionIssued writtenReply factsClear compliant supported executionFollowup : Bool)
    (disposition : petitionDisposition investigated opinionIssued writtenReply factsClear compliant
      supported executionFollowup)
    (issuedSupport : supported = true) : executionFollowup = true :=
  disposition.2.2.2.2 issuedSupport

example : petitionDisposition true true true true true true true := by
  simp [petitionDisposition]

example : ¬ petitionDisposition true true true true true true false := by
  simp [petitionDisposition]
```

</details>

### [江苏省全民义务植树条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd25b062899)

索引公布日 2018-11-23，施行日 2018-11-23。

> 第二条　本条例适用于本省行政区域内的机关、团体、企业事业单位（以下简称各单位）和适龄公民进行的义务植树活动。
> 驻本省境内的人民解放军和武警部队，依据国务院和中央军委的有关规定参加全民义务植树活动。

[第 2 条 · 一般适用范围 · 查看 Lean 形式化](江苏省全民义务植树条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般适用范围。以位于本省行政区域内、活动属于义务植树、主体属于列举单位或适龄公民为条件。驻苏部队的专门规则另按原文所指规定执行。 -/
inductive Actor where
  | agency | association | enterprise | publicInstitution | citizen (eligibleAge : Bool) | other

def listedActor : Actor → Bool
  | .agency | .association | .enterprise | .publicInstitution => true
  | .citizen eligibleAge => eligibleAge
  | .other => false

def ordinaryScope (inProvince voluntaryPlanting : Bool) (actor : Actor) : Bool :=
  inProvince && voluntaryPlanting && listedActor actor

theorem ordinary_scope_of_eligible_actor (actor : Actor) (h : listedActor actor = true) :
    ordinaryScope true true actor = true := by
  simpa [ordinaryScope] using h

example : ordinaryScope true true (.citizen true) = true := by decide
example : ordinaryScope true true (.citizen false) = false := by decide
example : ordinaryScope false true .agency = false := by decide
```

</details>

> 第十五条　在义务植树工作中做出显著成绩的，由县级以上人民政府或者绿化委员会给予表彰和奖励。

[第 15 条 · 表彰奖励 · 查看 Lean 形式化](江苏省全民义务植树条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励。义务植树工作中成绩显著时，由县级以上人民政府或者绿化委员会给予表彰和奖励。 -/
inductive AwardBody where
  | government (countyLevelOrAbove : Bool) | greeningCommittee | other

def authorizedAwardBody : AwardBody → Bool
  | .government countyLevelOrAbove => countyLevelOrAbove
  | .greeningCommittee => true
  | .other => false

def recognitionCondition (distinguished : Bool) (body : AwardBody) : Bool :=
  distinguished && authorizedAwardBody body

theorem committee_recognition_of_distinction (distinguished : Bool) :
    recognitionCondition distinguished .greeningCommittee = distinguished := by
  cases distinguished <;> rfl

example : recognitionCondition true (.government true) = true := by decide
example : recognitionCondition true (.government false) = false := by decide
example : recognitionCondition false .greeningCommittee = false := by decide
```

</details>

### [江苏省全民健身条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81)

索引公布日 2010-09-29。

> 第十七条　全民健身设施应当全年向社会开放，并公布开放时间。在法定节假日和学校寒暑假期间应当延长开放时间，并增设适应学生特点的全民健身项目。
> 不需要增加投入和专门服务的公益性全民健身设施，应当免费开放；需要消耗水、电、气或者器材有损耗的，可以适当收费，但不得以营利为目的。收费标准由省物价部门会同有关部门共同制定。
> 收费的全民健身设施应当对学生、老年人、残疾人、军人实行优惠。

[第 17 条 · 公益性全民健身设施免费开放 · 查看 Lean 形式化](江苏省全民健身条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益性全民健身设施免费开放。公益性设施不需增加投入且不需专门服务的，应当免费开放。 -/
def FreeOpeningRequired (publicBenefit extraInvestment specializedService : Bool) : Prop :=
  publicBenefit = true ∧ extraInvestment = false ∧ specializedService = false

theorem freeOpeningConditions {publicBenefit extraInvestment specializedService : Bool}
    (h : FreeOpeningRequired publicBenefit extraInvestment specializedService) :
    extraInvestment = false ∧ specializedService = false := h.2

example : FreeOpeningRequired true false false := by
  unfold FreeOpeningRequired
  decide
example : ¬ FreeOpeningRequired true false true := by
  unfold FreeOpeningRequired
  decide
```

</details>

> 第十九条　学校的体育健身场地应当在法定节假日和学校寒暑假期间向学生开放。在不影响教学和学校安全的情况下，学校的体育健身场地应当向社会开放。

[第 19 条 · 学校体育健身场地对学生的开放 · 查看 Lean 形式化](江苏省全民健身条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校体育健身场地对学生的开放。学校体育健身场地应在法定节假日或学校寒暑假期间向学生开放。 -/
def StudentOpeningRequired (schoolFitnessSite statutoryHoliday winterBreak summerBreak : Bool) : Prop :=
  schoolFitnessSite = true ∧
    (statutoryHoliday = true ∨ winterBreak = true ∨ summerBreak = true)

theorem winterBreakRequiresOpening :
    StudentOpeningRequired true false true false :=
  ⟨rfl, Or.inr (Or.inl rfl)⟩

example : StudentOpeningRequired true true false false := by
  unfold StudentOpeningRequired
  decide
example : ¬ StudentOpeningRequired true false false false := by
  unfold StudentOpeningRequired
  decide
```

</details>

### [江苏省公共交通治安管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e)

索引公布日 2022-01-14，施行日 2022-05-01。

> 第四条　县级以上地方人民政府应当加强对本行政区域内公共交通治安管理工作的领导，统筹推进城乡公共交通治安防控体系建设，将应当由政府承担的公共交通治安管理经费列入本级财政预算。

[第 4 条 · 第四条的财政预算义务 · 查看 Lean 形式化](江苏省公共交通治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四条的财政预算义务。县级以上地方人民政府应将应由政府承担的相关管理经费列入本级财政预算。 -/
def transitBudgetApplies (countyLevelOrAbove governmentBears : Bool) : Bool :=
  countyLevelOrAbove && governmentBears

theorem transitBudgetApplies_iff (countyLevelOrAbove governmentBears : Bool) :
    transitBudgetApplies countyLevelOrAbove governmentBears = true ↔
      countyLevelOrAbove = true ∧ governmentBears = true := by
  simp [transitBudgetApplies]

example : transitBudgetApplies true true = true := rfl
example : transitBudgetApplies true false = false := rfl
```

</details>

> 第二十六条　乘客乘坐公共交通工具时，不得抢占、霸占为老年人、残疾人、孕妇、携带婴幼儿乘客等设置的专座，或者以其他方式扰乱公共交通工具内的秩序。

[第 26 条 · 第二十六条的专座保护 · 查看 Lean 形式化](江苏省公共交通治安管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十六条的专座保护。乘客乘坐公共交通工具期间，不得抢占或霸占为有关乘客群体设置的专座。 -/
def prioritySeatProhibited (riding prioritySeat seizing occupying : Bool) : Bool :=
  riding && prioritySeat && (seizing || occupying)

theorem prioritySeatProhibited_iff (riding prioritySeat seizing occupying : Bool) :
    prioritySeatProhibited riding prioritySeat seizing occupying = true ↔
      (riding = true ∧ prioritySeat = true) ∧ (seizing = true ∨ occupying = true) := by
  simp [prioritySeatProhibited]

example : prioritySeatProhibited true true false true = true := rfl
example : prioritySeatProhibited true false true false = false := rfl
```

</details>

### [江苏省公共图书馆条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5)

索引公布日 2025-09-30，施行日 2025-12-01。

> 第十一条　政府设立的公共图书馆应当位于人口相对集中、环境相对安静、交通便利的区域。馆舍选址、设计方案应当经过科学论证，并征集社会公众意见。

[第 11 条 · 政府设立的公共图书馆的馆舍选址和设计方案 · 查看 Lean 形式化](江苏省公共图书馆条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府设立的公共图书馆的馆舍选址和设计方案。选址须兼具人口相对集中、环境相对安静、交通便利三项条件，馆舍选址及设计方案均须经过科学论证并征集公众意见。 -/
def SiteAndDesignComply
    (populationConcentrated quiet transportConvenient siteReviewed
     siteConsulted designReviewed designConsulted : Bool) : Prop :=
  populationConcentrated = true ∧ quiet = true ∧ transportConvenient = true ∧
    siteReviewed = true ∧ siteConsulted = true ∧ designReviewed = true ∧
    designConsulted = true

theorem siteReviewRequiresDesignConsultation
    {populationConcentrated quiet transportConvenient siteReviewed
     siteConsulted designReviewed designConsulted : Bool}
    (h : SiteAndDesignComply populationConcentrated quiet transportConvenient siteReviewed
      siteConsulted designReviewed designConsulted) : designConsulted = true :=
  h.2.2.2.2.2.2

example : SiteAndDesignComply true true true true true true true := by
  unfold SiteAndDesignComply
  decide
example : ¬ SiteAndDesignComply true true true true true true false := by
  unfold SiteAndDesignComply
  decide
```

</details>

> 第四十六条　读者应当遵守公共图书馆下列规定：
> （一）遵守文明行为规范，不得扰乱公共图书馆秩序、影响其他读者；
> （二）爱护公共图书馆的文献信息和设施设备，合法利用文献信息；
> （三）妥善保管借阅的文献信息并按照规定期限归还；
> （四）遵守相关法律、法规和公共图书馆的相关规定。
> 对破坏公共图书馆文献信息、设施设备，或者扰乱公共图书馆秩序的，公共图书馆工作人员有权予以劝阻、制止；经劝阻、制止无效的，公共图书馆可以停止为其提供服务。

[第 46 条 · 公共图书馆因损坏资源设施或扰乱秩序停止向该读者提供服务的条件 · 查看 Lean 形式化](江苏省公共图书馆条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共图书馆因损坏资源设施或扰乱秩序停止向该读者提供服务的条件。对破坏文献信息、设施设备或者扰乱秩序的读者，经劝阻、制止无效，公共图书馆可以停止提供服务。 -/
def MaySuspendLibraryService
    (damagesResources damagesFacilities disruptsOrder interventionFailed : Bool) : Prop :=
  (damagesResources = true ∨ damagesFacilities = true ∨ disruptsOrder = true) ∧
    interventionFailed = true

theorem suspensionRequiresFailedIntervention
    {damagesResources damagesFacilities disruptsOrder interventionFailed : Bool}
    (h : MaySuspendLibraryService damagesResources damagesFacilities disruptsOrder
      interventionFailed) : interventionFailed = true :=
  h.2

example : MaySuspendLibraryService false false true true := by
  unfold MaySuspendLibraryService
  decide
example : ¬ MaySuspendLibraryService true false false false := by
  unfold MaySuspendLibraryService
  decide
```

</details>

### [江苏省公共场所治安管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8)

索引公布日 2025-09-30，施行日 2025-09-30。

> 第六条　在公共场所活动的人员，应当遵守国家法律、法规，协助公安机关和有关部门维护公共场所治安秩序。
> 制止、举报公共场所中违法犯罪活动的行为，受法律保护。

[第 6 条 · 公共场所行为的法律保护 · 查看 Lean 形式化](江苏省公共场所治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所行为的法律保护。在公共场所制止或者举报违法犯罪活动的行为受法律保护。 -/
def publicPlaceConductProtected (isPublicPlace stops reports : Bool) : Bool :=
  isPublicPlace && (stops || reports)

theorem publicPlaceReportProtected (stops : Bool) :
    publicPlaceConductProtected true stops true = true := by
  cases stops <;> decide

example : publicPlaceConductProtected true true false = true := by decide
example : publicPlaceConductProtected true false false = false := by decide
```

</details>

> 第二十二条　有关部门应当相互配合、互通信息，发现公共场所有违法行为，依法属于其他职能部门查处范围的，应当及时通报相关职能部门。

[第 22 条 · 部门之间的一般行政通报义务 · 查看 Lean 形式化](江苏省公共场所治安管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门之间的一般行政通报义务。有关部门发现公共场所有违法行为且依法属于其他职能部门查处范围时，须及时通报相关职能部门。 -/
def departmentReferralRequired (foundPublicPlaceViolation otherDepartmentHasJurisdiction : Bool) : Bool :=
  foundPublicPlaceViolation && otherDepartmentHasJurisdiction

theorem referralRequiredWhenBothConditionsHold :
    departmentReferralRequired true true = true := by decide

example : departmentReferralRequired true true = true := by decide
example : departmentReferralRequired true false = false := by decide
```

</details>

### [江苏省公共文化服务促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a)

索引公布日 2015-12-04。

> 第二十八条　公共文化设施的建设用地，依法纳入土地利用总体规划和城乡规划，按照节约集约原则，依据法定程序审批。
> 因特殊情况需要调整公共文化设施建设预留地的，应当依法调整城乡规划，并依照前款规定重新确定建设预留地，重新确定的公共文化设施建设预留地不得少于原有面积。
> 新建、改建、扩建居民住宅区，应当按照国家和省有关规定，规划和建设配套的公共文化设施。

[第 28 条 · 公共文化设施建设预留地调整 · 查看 Lean 形式化](江苏省公共文化服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共文化设施建设预留地调整。特殊情况需要调整时依法调整城乡规划，依法重新确定预留地且不得减少面积。 -/
def compliesWithReserveAdjustment (specialNeed lawfulPlanChange lawfulRedesignation : Bool)
    (originalArea revisedArea : Nat) : Bool :=
  specialNeed && lawfulPlanChange && lawfulRedesignation && decide (originalArea ≤ revisedArea)

theorem adjustment_preserves_reserved_area {specialNeed lawfulPlanChange lawfulRedesignation : Bool}
    {originalArea revisedArea : Nat}
    (h : compliesWithReserveAdjustment specialNeed lawfulPlanChange lawfulRedesignation originalArea revisedArea = true) :
    originalArea ≤ revisedArea := by
  simp [compliesWithReserveAdjustment] at h
  exact h.2

example : compliesWithReserveAdjustment true true true 100 100 = true := by decide
example : compliesWithReserveAdjustment true true true 100 99 = false := by decide
example : compliesWithReserveAdjustment true false true 100 101 = false := by decide
```

</details>

> 第四十五条　县级以上地方人民政府牵头建立由文化等有关部门参加的公共文化服务体系建设协调机制，协调推进公共文化服务政策、标准的制定、实施和考核，统筹实施公共文化服务重大工程，推动基层公共文化资源共建共享，促进公共文化服务均等化发展。

[第 45 条 · 公共文化服务体系建设协调机制 · 查看 Lean 形式化](江苏省公共文化服务促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共文化服务体系建设协调机制。县级以上地方人民政府牵头建立协调机制，文化等有关部门参加。 -/
def hasRequiredCultureCoordination (ledByCountyOrHigherLocalGovernment cultureDepartmentParticipates : Bool) : Bool :=
  ledByCountyOrHigherLocalGovernment && cultureDepartmentParticipates

theorem coordination_requires_culture_department {governmentLead cultureDepartmentParticipates : Bool}
    (h : hasRequiredCultureCoordination governmentLead cultureDepartmentParticipates = true) :
    cultureDepartmentParticipates = true := by
  simp [hasRequiredCultureCoordination] at h
  exact h.2

example : hasRequiredCultureCoordination true true = true := by decide
example : hasRequiredCultureCoordination true false = false := by decide
example : hasRequiredCultureCoordination false true = false := by decide
```

</details>

### [江苏省公共法律服务条例](https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539)

索引公布日 2022-09-29，施行日 2022-12-01。

> 第九条　地方各级人民政府、有关部门和单位，人民法院、人民检察院，应当开展公共法律服务宣传，提高公民、法人和其他组织对公共法律服务的知晓率。
> 新闻媒体应当开展公共法律服务公益宣传，加强舆论引导和监督。

[第 9 条 · 公共法律服务宣传 · 查看 Lean 形式化](江苏省公共法律服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共法律服务宣传。区分一般宣传和新闻媒体公益宣传 -/
inductive PublicityActor where
  | localGovernment | relevantBody | court | procuratorate | newsMedia

def publicityCompliant (actor : PublicityActor)
    (raisesAwareness servesPublicInterest guidesOpinion providesOversight : Bool) : Bool :=
  match actor with
  | .newsMedia => servesPublicInterest && guidesOpinion && providesOversight
  | _ => raisesAwareness

theorem media_publicity_requires_guidance_and_oversight
    (raisesAwareness servesPublicInterest : Bool) :
    publicityCompliant .newsMedia raisesAwareness servesPublicInterest true false = false ∧
    publicityCompliant .newsMedia raisesAwareness servesPublicInterest false true = false := by
  simp [publicityCompliant]

example : publicityCompliant .court true false false false = true := rfl
example : publicityCompliant .newsMedia true false true true = false := rfl
```

</details>

> 第二十三条　县（市、区）人民政府应当为村（居）配备法律顾问。村（居）法律顾问根据需求提供法治宣传教育、法律咨询、矛盾纠纷化解等服务，提供法律援助指引和多元化专业化公共法律服务指引。

[第 23 条 · 基层法律顾问服务 · 查看 Lean 形式化](江苏省公共法律服务条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层法律顾问服务。县级相应政府为村居配备法律顾问，顾问根据需求提供服务及指引 -/
structure CounselDemand where
  legalEducation : Bool
  legalConsultation : Bool
  disputeResolution : Bool
  legalAidReferral : Bool
  specializedPublicServiceReferral : Bool

def villageCounselCompliant (appointed : Bool) (needed provided : CounselDemand) : Bool :=
  appointed &&
  (!needed.legalEducation || provided.legalEducation) &&
  (!needed.legalConsultation || provided.legalConsultation) &&
  (!needed.disputeResolution || provided.disputeResolution) &&
  (!needed.legalAidReferral || provided.legalAidReferral) &&
  (!needed.specializedPublicServiceReferral || provided.specializedPublicServiceReferral)

theorem appointment_alone_does_not_satisfy_unmet_referral (needed provided : CounselDemand)
    (hNeeded : needed.legalAidReferral = true) (hMissing : provided.legalAidReferral = false) :
    villageCounselCompliant true needed provided = false := by
  simp [villageCounselCompliant, hNeeded, hMissing]

example : villageCounselCompliant true ⟨false, true, false, false, false⟩
    ⟨false, true, false, false, false⟩ = true := rfl
example : villageCounselCompliant false ⟨false, false, false, false, false⟩
    ⟨false, false, false, false, false⟩ = false := rfl
```

</details>

### [江苏省公证条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967)

索引公布日 2011-09-23。

> 第十条　因不可抗力或者其他正当理由，执业区域范围内的公证机构无法受理或者办理公证业务的，设区的市人民政府司法行政部门可以明确由符合条件的其他公证机构办理；公证业务跨设区的市行政区域的，由省人民政府司法行政部门予以明确。

[第 10 条 · 公证业务指定办理 · 查看 Lean 形式化](江苏省公证条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公证业务指定办理。原辖区机构因不可抗力或者其他正当理由无法受理或办理时，按是否跨市确定指定办理的司法行政层级。 -/
inductive DesignatingLevel where
  | city | province
  deriving DecidableEq

def designatingLevel (unable forceMajeure otherJustification crossCity : Bool) :
    Option DesignatingLevel :=
  if unable && (forceMajeure || otherJustification) then
    if crossCity then some .province else some .city
  else none

theorem crossCityUsesProvince (forceMajeure otherJustification : Bool)
    (reason : (forceMajeure || otherJustification) = true) :
    designatingLevel true forceMajeure otherJustification true = some .province := by
  cases forceMajeure <;> cases otherJustification <;> simp_all [designatingLevel]

example : designatingLevel true true false false = some .city := by decide
example : designatingLevel true false false true = none := by decide
```

</details>

> 第十六条　自然人、法人或者其他组织申请办理公证，可以向住所地、经常居住地、行为地或者事实发生地的公证机构提出。
> 申请办理涉及不动产的公证，应当向不动产所在地的公证机构提出；申请办理涉及不动产的委托、声明、赠与、遗嘱的公证，可以适用前款规定。
> 申请办理公证的当事人应当向公证机构如实说明申请公证事项的有关情况，提供真实、合法、充分的证明材料。

[第 16 条 · 公证申请地点 · 查看 Lean 形式化](江苏省公证条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公证申请地点。用四类一般联系地点和不动产所在地表达可申请地点，委托、声明、赠与、遗嘱涉及不动产时可适用一般规则。 -/
def validApplicationLocation (realEstate exception atSitus domicile habitualResidence
    actLocation factLocation : Bool) : Bool :=
  let ordinaryLocation := domicile || habitualResidence || actLocation || factLocation
  if realEstate then atSitus || (exception && ordinaryLocation) else ordinaryLocation

theorem ordinaryRealEstateRequiresSitus (domicile habitualResidence actLocation factLocation : Bool) :
    validApplicationLocation true false false domicile habitualResidence actLocation factLocation =
      false := by
  rfl

example : validApplicationLocation true true false false true false false = true := by decide
example : validApplicationLocation false false true false false false false = false := by decide
```

</details>

### [江苏省公路条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第二十四条　公路工程保修期和保修范围由合同约定，在保修期和保修范围内发生因施工原因造成的质量问题的，施工单位应当履行保修义务，并对造成的损失依法承担赔偿责任。

[第 24 条 · 公路工程保修与赔偿 · 查看 Lean 形式化](江苏省公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公路工程保修与赔偿。以合同约定的保修期间、范围和施工原因共同限定保修；施工单位对造成的损失依法承担赔偿责任。 -/
def mustRepair (withinPeriod withinScope causedByConstruction : Bool) : Bool :=
  withinPeriod && withinScope && causedByConstruction

def mustCompensate (withinPeriod withinScope causedByConstruction causedLoss : Bool) : Bool :=
  mustRepair withinPeriod withinScope causedByConstruction && causedLoss

theorem warrantyAndCompensation (p s c : Bool) (h : mustRepair p s c = true) :
    mustCompensate p s c true = true := by
  simp [mustCompensate, h]

example : mustCompensate true true true true = true := by decide
example : mustCompensate true true true false = false := by decide
example : mustRepair true false true = false := by decide
```

</details>

> 第五十七条　公路经营企业投资建设公路取得公路收费权或者依法受让公路收费权，应当与有关交通运输主管部门签订协议。协议中不得承诺投资收益回报率，交通运输主管部门或者其授权的机构不得为投资者融资提供担保。

[第 57 条 · 公路收费权取得及协议 · 查看 Lean 形式化](江苏省公路条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公路收费权取得及协议。投资建设取得收费权或者依法受让收费权时应签订协议，协议不得承诺投资收益回报率，主管部门及其授权机构不得提供融资担保。 -/
def observesTollRightRules (obtainedByConstruction lawfullyTransferred agreement promisesReturn providesGuarantee : Bool) : Bool :=
  (!(obtainedByConstruction || lawfullyTransferred) || (agreement && !promisesReturn)) &&
    !providesGuarantee

theorem acquisitionRequiresAgreement (construction transfer promises guarantee : Bool)
    (h : (construction || transfer) = true) :
    observesTollRightRules construction transfer false promises guarantee = false := by
  simp [observesTollRightRules, h]

example : observesTollRightRules false true true false false = true := by decide
example : observesTollRightRules true false true true false = false := by decide
example : observesTollRightRules true false true false true = false := by decide
```

</details>

### [江苏省养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a)

索引公布日 2022-09-29，施行日 2022-12-01。

> 第八条　赡养人应当履行对老年人经济上供养、生活上照料和精神上慰藉的义务，关心老年人健康，照顾老年人的特殊需要。扶养人应当依法对老年人履行扶养义务。
> 家庭应当树立优良家风，弘扬孝亲敬老传统美德。家庭成员应当尊重、照料和关心老年人。

[第 8 条 · 赡养义务 · 查看 Lean 形式化](江苏省养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 赡养义务。赡养人应当履行经济供养、生活照料和精神慰藉义务。 -/
def supportDutiesMet (economic daily emotional : Bool) : Bool :=
  economic && daily && emotional

theorem supportIncludesAllThree (economic daily emotional : Bool) :
    supportDutiesMet economic daily emotional = true ↔
      economic = true ∧ daily = true ∧ emotional = true := by
  cases economic <;> cases daily <;> cases emotional <;> decide

example : supportDutiesMet true true true = true := by decide
example : supportDutiesMet true true false = false := by decide
```

</details>

> 第三十四条　县级以上地方人民政府应当采取措施，引导社会力量利用自身资源、发挥自身优势开展居家社区养老服务：
> （一）鼓励社会力量利用居住区附近闲置设施开展养老服务；
> （二）鼓励从事家政、物业等服务的市场主体发挥自身贴近居民生活的优势，为老年人提供多样化养老服务；
> （三）鼓励国家机关、人民团体、企业事业单位和社会组织开放所属就餐、文化、娱乐、健身等场所，为老年人提供相应服务。

[第 34 条 · 开放所属场所 · 查看 Lean 形式化](江苏省养老服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开放所属场所。县级以上地方人民政府应当引导社会力量开展居家社区养老服务，其中包括鼓励所列主体开放所属场所并为老年人提供相应服务。 -/
def venueMeasure (listedEntity ownVenueOpened correspondingServiceForOlderPeople : Bool) : Bool :=
  listedEntity && ownVenueOpened && correspondingServiceForOlderPeople

theorem venueMeasureRequiresAllConditions (listedEntity ownVenueOpened correspondingServiceForOlderPeople : Bool) :
    venueMeasure listedEntity ownVenueOpened correspondingServiceForOlderPeople = true ↔
      listedEntity = true ∧ ownVenueOpened = true ∧ correspondingServiceForOlderPeople = true := by
  cases listedEntity <;> cases ownVenueOpened <;> cases correspondingServiceForOlderPeople <;> decide

example : venueMeasure true true true = true := by decide
example : venueMeasure true true false = false := by decide
```

</details>

### [江苏省内河水域船舶污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二条　在本省内河水域（不含长江水域）航行、停泊、作业的船舶以及从事船舶修造、拆解、装卸等与内河水域环境有关作业活动的单位或者个人，应当遵守本条例。

[第 2 条 · 江苏省内河水域船舶及相关作业主体 · 查看 Lean 形式化](江苏省内河水域船舶污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 江苏省内河水域船舶及相关作业主体。非长江的本省内河范围内，航行、停泊或作业的船舶，以及从事与该水域环境有关作业的单位或个人适用本条例。 -/
def coveredByInlandRule (inProvinceInland onYangtze : Bool)
    (vesselNavigating vesselMoored vesselOperating : Bool)
    (unitOrIndividual environmentRelatedWork : Bool) : Bool :=
  inProvinceInland && !onYangtze &&
    (vesselNavigating || vesselMoored || vesselOperating ||
      (unitOrIndividual && environmentRelatedWork))

theorem yangtze_excluded (inland navigation moored operating unit work : Bool) :
    coveredByInlandRule inland true navigation moored operating unit work = false := by
  cases inland <;> rfl

example : coveredByInlandRule true false false true false false false = true := rfl
example : coveredByInlandRule true false false false false true true = true := rfl
example : coveredByInlandRule true false false false false true false = false := rfl
example : coveredByInlandRule true true true false false false false = false := rfl
```

</details>

> 第六条　交通运输主管部门、海事管理机构应当加强船舶污染防治法律、法规和本条例的宣传，在航道沿岸设置宣传设施，免费发放宣传资料；加大监督检查力度，贯彻处罚与教育相结合的原则，增强船员等水上作业人员的污染防治意识。
> 交通运输主管部门、海事管理机构、市容环卫管理部门应当建立健全内河水域船舶污染防治的行政执法责任制度，依法行政，文明执法，加强服务，公布举报电话、信箱或者电子邮件地址，受理对船舶污染行为的举报，并及时予以处理。

[第 6 条 · 交通运输、海事和市容环卫管理部门的举报办理 · 查看 Lean 形式化](江苏省内河水域船舶污染防治条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通运输、海事和市容环卫管理部门的举报办理。第二款的举报办理要求包括至少公开一种联系渠道、受理举报并及时处理。 -/
def reportingDutiesMet (phone mailbox email accepted timely : Bool) : Bool :=
  (phone || mailbox || email) && accepted && timely

theorem late_handling_fails (phone mailbox email : Bool) :
    reportingDutiesMet phone mailbox email true false = false := by
  cases phone <;> cases mailbox <;> cases email <;> rfl

example : reportingDutiesMet false false true true true = true := rfl
example : reportingDutiesMet false false false true true = false := rfl
example : reportingDutiesMet true false false false true = false := rfl
```

</details>

### [江苏省农业机械安全监督管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f)

索引公布日 2013-09-27。

> 第二十六条　拖拉机驾驶培训实行社会化。拖拉机驾驶培训机构应当具备国家规定的与其培训活动相适应的场地、设备、人员、规章制度等条件，取得省农业机械化主管部门颁发的驾驶培训资格证书，方可从事相关培训活动。

[第 26 条 · 拖拉机驾驶培训机构的行政资格 · 查看 Lean 形式化](江苏省农业机械安全监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拖拉机驾驶培训机构的行政资格。核对机构场地、设备、人员、制度等国家规定条件及省级驾驶培训资格证书。 -/
def trainingQualified (venue equipment staff rules otherConditions certificate : Bool) : Bool :=
  venue && equipment && staff && rules && otherConditions && certificate

theorem certificate_required_for_training_qualification
    (venue equipment staff rules otherConditions : Bool) :
    trainingQualified venue equipment staff rules otherConditions false = false := by
  simp [trainingQualified]

example : trainingQualified true true true true true true = true := rfl
example : trainingQualified true true false true true true = false := rfl
```

</details>

> 第三十四条　农业机械事故应当由两名以上农业机械事故处理人员处理；无人员伤亡或者直接经济损失一千元以下的农业机械事故，可以由一名农业机械事故处理人员处理。

[第 34 条 · 事故处理人员配备 · 查看 Lean 形式化](江苏省农业机械安全监督管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事故处理人员配备。通常至少配备两名处理人员。无人伤亡或直接经济损失符合条文所列金额条件时，可由一名处理。金额条件作为外部判定输入。 -/
def handlerCountAllowed (noInjuryOrDeath lossMeetsThreshold : Bool) (handlers : Nat) : Bool :=
  decide (2 ≤ handlers) ||
    (decide (handlers = 1) && (noInjuryOrDeath || lossMeetsThreshold))

theorem one_handler_requires_exception (noInjuryOrDeath lossMeetsThreshold : Bool) :
    handlerCountAllowed noInjuryOrDeath lossMeetsThreshold 1 =
      (noInjuryOrDeath || lossMeetsThreshold) := by
  simp [handlerCountAllowed]

example : handlerCountAllowed false true 1 = true := rfl
example : handlerCountAllowed false false 1 = false := rfl
example : handlerCountAllowed false false 2 = true := rfl
```

</details>

### [江苏省农业机械管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第十一条　农业机械科研、推广、培训和安全监理所需事业经费，列入地方各级人民政府财政预算。
> 农业机械科研、推广、培训和安全生产设施基本建设项目列入地方各级人民政府的基本建设计划。

[第 11 条 · 地方财政预算与基本建设计划 · 查看 Lean 形式化](江苏省农业机械管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方财政预算与基本建设计划。分别建模科研、推广和培训的事业经费与基本建设项目 -/
inductive CivilProgram where
  | research | extension | training

inductive ProgramItem where
  | operatingExpense | capitalProject

inductive LocalPlan where
  | fiscalBudget | capitalPlan
  deriving DecidableEq

def allocation (_program : CivilProgram) : ProgramItem → LocalPlan
  | .operatingExpense => .fiscalBudget
  | .capitalProject => .capitalPlan

theorem research_and_training_allocation :
    allocation .research .operatingExpense = .fiscalBudget ∧
    allocation .training .capitalProject = .capitalPlan := by decide

example : allocation .extension .capitalProject = .capitalPlan := by decide
example : allocation .extension .capitalProject ≠ .fiscalBudget := by decide
```

</details>

> 第四十条　违反本条例第七条规定推广农业机械产品，造成农业生产损失或者其他损失的，应当依法赔偿损失。

[第 40 条 · 推广违规导致损失的赔偿 · 查看 Lean 形式化](江苏省农业机械管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 推广违规导致损失的赔偿。采用第七条违规为外部事实，并区分农业生产损失及其他损失 -/
def compensationDue (violatesArticle7 agriculturalLoss otherLoss : Bool) : Bool :=
  violatesArticle7 && (agriculturalLoss || otherLoss)

theorem compensation_for_either_loss (other : Bool) :
    compensationDue true true other = true ∧ compensationDue true other true = true := by
  cases other <;> decide

example : compensationDue true false true = true := by decide
example : compensationDue false true true = false := by decide
```

</details>

### [江苏省农业生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二条　在本省行政区域内从事对农业生态环境有影响活动的单位和个人，必须遵守本条例。

[第 2 条 · 本省行政区域内有影响活动的单位和个人 · 查看 Lean 形式化](江苏省农业生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本省行政区域内有影响活动的单位和个人。将活动所在地及活动是否影响农业生态环境作为适用条件。 -/
def subjectMustComply (insideProvince activityAffectsEnvironment : Bool) : Bool :=
  insideProvince && activityAffectsEnvironment

theorem regionalObligationConditions (insideProvince activityAffectsEnvironment : Bool) :
    subjectMustComply insideProvince activityAffectsEnvironment = true ↔
      insideProvince = true ∧ activityAffectsEnvironment = true := by
  cases insideProvince <;> cases activityAffectsEnvironment <;> decide

example : subjectMustComply true true = true := by decide
example : subjectMustComply false true = false := by decide
```

</details>

> 第三十五条　对违反本条例其他规定的行为，有关法律、法规规定应当给予行政处罚的，依照有关法律、法规的规定执行。

[第 35 条 · 违反本条例其他规定的行为与行政处罚依据 · 查看 Lean 形式化](江苏省农业生态环境保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反本条例其他规定的行为与行政处罚依据。其他条款违法并且有关法律或者法规规定应予行政处罚的，适用有关规定。 -/
def applyExternalPenalty (otherProvisionViolated penaltyRequiredByLaw
    penaltyRequiredByRegulation : Bool) : Bool :=
  otherProvisionViolated && (penaltyRequiredByLaw || penaltyRequiredByRegulation)

theorem noExternalPenaltyWithoutLegalBasis (otherProvisionViolated : Bool) :
    applyExternalPenalty otherProvisionViolated false false = false := by
  cases otherProvisionViolated <;> decide

example : applyExternalPenalty true false true = true := by decide
example : applyExternalPenalty false true true = false := by decide
```

</details>

### [江苏省农业综合开发管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5)

索引公布日 2018-03-28，施行日 2018-05-01。

> 第二十条　农业综合开发财政资金应当按照国家和省农业综合开发主管部门规定的使用范围和财务、会计制度进行管理，实行专人管理、专账核算、专款专用。
> 农业综合开发财政资金的使用实行县级报账制。

[第 20 条 · 财政资金管理及报账 · 查看 Lean 形式化](江苏省农业综合开发管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政资金管理及报账。资金须遵守规定的使用范围和财务、会计制度，并落实三项专门管理要求及县级报账。 -/
def FundAdministration (scope finance accounting dedicatedStaff separateAccounts earmarked countyClaims : Prop) : Prop :=
  scope ∧ finance ∧ accounting ∧ dedicatedStaff ∧ separateAccounts ∧ earmarked ∧ countyClaims

theorem fundAdministrationNeedsAccountsAndCountyClaims
    {scope finance accounting dedicatedStaff separateAccounts earmarked countyClaims : Prop}
    (h : FundAdministration scope finance accounting dedicatedStaff separateAccounts earmarked countyClaims) :
    separateAccounts ∧ countyClaims :=
  ⟨h.2.2.2.2.1, h.2.2.2.2.2.2⟩

example : FundAdministration True True True True True True True := by
  unfold FundAdministration
  decide

example : ¬ FundAdministration True True True True True True False := by
  unfold FundAdministration
  decide
```

</details>

> 第二十二条　农业综合开发项目竣工后，由开发县审计机关，或者由农业综合开发主管部门通过政府采购随机选择具有相应资质的中介机构，对项目资金使用情况进行审计。
> 开发县农业综合开发主管部门应当将下一年度需要由审计机关进行竣工审计的农业综合开发项目提前函告同级审计机关，由审计机关依法安排年度审计项目计划及时予以审计。

[第 22 条 · 竣工后项目资金使用审计的承办方式 · 查看 Lean 形式化](江苏省农业综合开发管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工后项目资金使用审计的承办方式。开发县审计机关可以承办，也可以由主管部门通过政府采购随机选择有相应资质的中介机构承办。 -/
def CompletionAuditRoute
    (countyAudit authoritySelection procurement randomSelection qualified : Prop) : Prop :=
  countyAudit ∨ (authoritySelection ∧ procurement ∧ randomSelection ∧ qualified)

theorem intermediaryAuditNeedsAllSelectionConditions
    {countyAudit authoritySelection procurement randomSelection qualified : Prop}
    (h : CompletionAuditRoute countyAudit authoritySelection procurement randomSelection qualified)
    (noCountyAudit : ¬ countyAudit) :
    authoritySelection ∧ procurement ∧ randomSelection ∧ qualified :=
  h.resolve_left noCountyAudit

example : CompletionAuditRoute False True True True True := by
  unfold CompletionAuditRoute
  decide

example : ¬ CompletionAuditRoute False True True False True := by
  unfold CompletionAuditRoute
  decide
```

</details>

### [江苏省农产品质量安全条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5)

索引公布日 2026-02-06，施行日 2026-05-01。

> 第五十五条　省农业农村主管部门、市场监管部门依法制定行政处罚裁量基准，规范行使行政处罚裁量权。行政处罚裁量基准应当向社会公布。

[第 55 条 · 省级裁量基准制定与公布 · 查看 Lean 形式化](江苏省农产品质量安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省级裁量基准制定与公布。省农业农村主管部门和市场监管部门依法制定行政处罚裁量基准；裁量基准应向社会公布。 -/
def benchmarkRequirementsMet (lawfullyEstablished publiclyDisclosed : Bool) : Bool :=
  lawfullyEstablished && publiclyDisclosed

theorem internalCirculationInsufficient (lawfullyEstablished : Bool) :
    benchmarkRequirementsMet lawfullyEstablished false = false := by
  cases lawfullyEstablished <;> rfl

example : benchmarkRequirementsMet true true = true := rfl
example : benchmarkRequirementsMet false true = false := rfl
```

</details>

> 第五十七条　上级人民政府应当督促下级人民政府履行农产品质量安全职责，对农产品质量安全责任落实不力、问题突出的地区，可以对其人民政府主要负责人进行责任约谈。

[第 57 条 · 上级政府责任约谈 · 查看 Lean 形式化](江苏省农产品质量安全条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上级政府责任约谈。地区责任落实不力且问题突出时，上级政府可以约谈该地区政府主要负责人。 -/
def mayInterviewPrincipal (weakImplementation prominentProblems : Bool) : Bool :=
  weakImplementation && prominentProblems

theorem interviewRequiresBothConditions (weakImplementation prominentProblems : Bool)
    (eligible : mayInterviewPrincipal weakImplementation prominentProblems = true) :
    weakImplementation = true ∧ prominentProblems = true := by
  cases weakImplementation <;> cases prominentProblems <;> simp_all [mayInterviewPrincipal]

example : mayInterviewPrincipal true true = true := rfl
example : mayInterviewPrincipal true false = false := rfl
```

</details>

### [江苏省农村公路条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60)

索引公布日 2020-03-03，施行日 2020-06-01。

> 第十二条　农村公路规划包括县道规划、乡道规划、村道规划。村道规划和乡道规划可以合并编制。
> 县道规划、乡道规划的编制和批准，按照有关法律、法规规定执行。
> 村道规划由乡镇人民政府编制，县（市、区）交通运输主管部门提供技术指导，报县（市、区）人民政府批准，并报设区的市交通运输主管部门备案。编制村道规划，应当征求村民委员会和村民意见。
> 经批准的村道规划需要修改的，由原编制机关提出修改方案，并按照原程序批准和备案。

[第 12 条 · 经批准的村道规划修改 · 查看 Lean 形式化](江苏省农村公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准的村道规划修改。原编制机关提出修改方案，沿用原程序批准和备案。 -/
def VillageRoadPlanAmendment
    (proposedByOriginalBody approvedUnderOriginalProcedure
      filedUnderOriginalProcedure : Bool) : Prop :=
  proposedByOriginalBody = true ∧ approvedUnderOriginalProcedure = true ∧
    filedUnderOriginalProcedure = true

theorem villageRoadPlanAmendment_iff (proposed approved filed : Bool) :
    VillageRoadPlanAmendment proposed approved filed ↔
      (proposed && approved && filed) = true := by
  cases proposed <;> cases approved <;> cases filed <;>
    simp [VillageRoadPlanAmendment]

example : VillageRoadPlanAmendment true true true := by
  simp [VillageRoadPlanAmendment]

example : ¬ VillageRoadPlanAmendment true true false := by
  simp [VillageRoadPlanAmendment]
```

</details>

> 第十五条　县（市、区）人民政府应当确定农村公路两侧自边沟（截水沟、坡脚护坡道、隔离栅，下同）外缘起向外不少于一米范围的公路用地，并向社会公告。
> 村道的用地范围因客观原因不能符合前款规定标准的，由乡镇人民政府提出方案报县（市、区）人民政府确定，并向社会公告。

[第 15 条 · 农村公路用地范围及公告 · 查看 Lean 形式化](江苏省农村公路条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村公路用地范围及公告。通常从边沟外缘向外不少于一米并公告。村道因客观原因达不到该标准时，由乡镇政府提出方案，报县级政府确定并公告。 -/
def RuralRoadLandScope (widthCm : Nat)
    (countyDetermined publiclyAnnounced villageRoad objectiveObstacle
      townshipProposed : Bool) : Prop :=
  countyDetermined = true ∧ publiclyAnnounced = true ∧
    (100 ≤ widthCm ∨
      (villageRoad = true ∧ objectiveObstacle = true ∧ townshipProposed = true))

theorem shortRuralRoadLand_iff (widthCm : Nat) (short : widthCm < 100)
    (villageRoad objectiveObstacle townshipProposed : Bool) :
    RuralRoadLandScope widthCm true true villageRoad objectiveObstacle townshipProposed ↔
      villageRoad = true ∧ objectiveObstacle = true ∧ townshipProposed = true := by
  simp [RuralRoadLandScope, Nat.not_le_of_lt short]

example : RuralRoadLandScope 100 true true false false false := by
  simp [RuralRoadLandScope]

example : ¬ RuralRoadLandScope 99 true true true true false := by
  simp [RuralRoadLandScope]

example : RuralRoadLandScope 99 true true true true true := by
  simp [RuralRoadLandScope]
```

</details>

### [江苏省农村土地承包经营权保护条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第十三条　承包期内，妇女结婚，在新居住地未取得承包地的，发包方不得收回其原承包地；妇女离婚或者丧偶，仍在原居住地生活或者不在原居住地生活但在新居住地未取得承包地的，发包方不得收回其原承包地。
> 因结婚男方到女方家落户的，适用前款规定。

[第 13 条 · 第十三条 · 查看 Lean 形式化](江苏省农村土地承包经营权保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条。承包期内，结婚后在新居住地未取得承包地，或者离婚、丧偶后仍在原居住地生活或在新居住地未取得承包地，触发原承包地不得收回规则。规定适用的妇女及因结婚到女方家落户的男方纳入主体范围 -/
inductive HouseholdChange where
  | marriage
  | divorceOrWidowhood
  deriving DecidableEq

def originalLandProtected (inTerm coveredPerson : Bool) (change : HouseholdChange)
    (livesAtOriginalResidence obtainedLandAtNewResidence : Bool) : Bool :=
  inTerm && coveredPerson && (match change with
    | .marriage => !obtainedLandAtNewResidence
    | .divorceOrWidowhood => livesAtOriginalResidence || !obtainedLandAtNewResidence)

theorem originalLandProtectedAfterSeparationAtOriginalResidence (obtained : Bool) :
    originalLandProtected true true .divorceOrWidowhood true obtained = true := rfl

example : originalLandProtected true true .marriage false false = true := by decide
example : originalLandProtected true true .divorceOrWidowhood false true = false := by decide
example : originalLandProtected false true .divorceOrWidowhood true false = false := by decide
```

</details>

> 第三十四条　确有生活困难的农户发生土地承包经营纠纷需要代理的，可以向其住所地的法律援助机构申请法律援助，有关的法律援助机构应当依法为其提供法律援助。
> 对确有生活困难的农村土地承包纠纷案件当事人，人民法院、农村土地承包仲裁委员会应当根据其申请，缓收、减收或者免收案件受理费和其他诉讼、仲裁费用。

[第 34 条 · 第三十四条 · 查看 Lean 形式化](江苏省农村土地承包经营权保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十四条。确有生活困难的农户因土地承包经营纠纷需要代理的，可向住所地法律援助机构申请。确有生活困难的农村土地承包纠纷当事人提出申请时，法院或仲裁委员会应缓收、减收或免收案件受理费及其他相关费用 -/
def mayApplyForLandDisputeLegalAid (farmingHousehold financialHardship
    landContractDispute needsRepresentation : Bool) : Bool :=
  farmingHousehold && financialHardship && landContractDispute && needsRepresentation

def mustDeferReduceOrWaiveLandDisputeFees (ruralLandContractDisputeParty
    financialHardship requested : Bool) : Bool :=
  ruralLandContractDisputeParty && financialHardship && requested

theorem feeAccommodationForHardshipPartyRequiresApplication (requested : Bool) :
    mustDeferReduceOrWaiveLandDisputeFees true true requested = requested := rfl

example : mayApplyForLandDisputeLegalAid true true true true = true := by decide
example : mayApplyForLandDisputeLegalAid true true true false = false := by decide
example : mustDeferReduceOrWaiveLandDisputeFees true true true = true := by decide
example : mustDeferReduceOrWaiveLandDisputeFees true false true = false := by decide
```

</details>

### [江苏省农村扶贫开发条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714)

索引公布日 2015-01-16。

> 第十三条　县级以上地方人民政府对低收入农户相对集中和经济薄弱村较多的地区，可以作为扶贫开发重点区域，统筹各类涉农资金和社会帮扶资源，实行重点帮扶和连片开发。

[第 13 条 · 重点区域确定权限 · 查看 Lean 形式化](江苏省农村扶贫开发条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点区域确定权限。县级以上地方人民政府对低收入农户相对集中且经济薄弱村较多的地区，可以将其作为扶贫开发重点区域。 -/
def priorityAreaPermission (localGovAtOrAboveCounty lowIncomeConcentrated manyEconomicallyWeakVillages : Bool) : Bool :=
  localGovAtOrAboveCounty && lowIncomeConcentrated && manyEconomicallyWeakVillages

theorem priorityAreaPermitted (localGovAtOrAboveCounty lowIncomeConcentrated manyEconomicallyWeakVillages : Bool) :
    priorityAreaPermission localGovAtOrAboveCounty lowIncomeConcentrated manyEconomicallyWeakVillages = true ↔
      localGovAtOrAboveCounty = true ∧ lowIncomeConcentrated = true ∧ manyEconomicallyWeakVillages = true := by
  cases localGovAtOrAboveCounty <;> cases lowIncomeConcentrated <;>
    cases manyEconomicallyWeakVillages <;> decide

example : priorityAreaPermission true true true = true := by decide
example : priorityAreaPermission true true false = false := by decide
```

</details>

> 第二十三条　县级以上地方人民政府应当建立农村扶贫开发资金管理机制，实行统一管理，专款专用，任何单位和个人不得截留、挪用或者侵占。

[第 23 条 · 扶贫开发资金管理与使用 · 查看 Lean 形式化](江苏省农村扶贫开发条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扶贫开发资金管理与使用。农村扶贫开发资金实行统一管理、专款专用，禁止截留、挪用和侵占。 -/
def fundHandlingCompliant (unified earmarked withheld diverted appropriated : Bool) : Bool :=
  unified && earmarked && !withheld && !diverted && !appropriated

theorem fundHandlingMeetsRequirements (unified earmarked withheld diverted appropriated : Bool) :
    fundHandlingCompliant unified earmarked withheld diverted appropriated = true ↔
      unified = true ∧ earmarked = true ∧ withheld = false ∧ diverted = false ∧ appropriated = false := by
  cases unified <;> cases earmarked <;> cases withheld <;> cases diverted <;>
    cases appropriated <;> decide

example : fundHandlingCompliant true true false false false = true := by decide
example : fundHandlingCompliant true true false true false = false := by decide
```

</details>

### [江苏省农村水利条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754)

索引公布日 2020-11-27，施行日 2021-02-01。

> 第十五条　对验收合格的农村水利工程设施，县（市、区）人民政府水行政、农业农村等主管部门应当组织造册存档、移交相关工程资料，落实管护责任主体。

[第 15 条 · 验收合格的农村水利工程设施 · 查看 Lean 形式化](江苏省农村水利条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 验收合格的农村水利工程设施。验收合格时，相关主管部门须组织造册存档、移交工程资料并落实管护责任主体。 -/
def afterAcceptance (accepted filed transferred caretakerAssigned : Bool) : Bool :=
  !accepted || (filed && transferred && caretakerAssigned)

theorem acceptedProjectRequiresAllHandoverSteps (filed transferred caretakerAssigned : Bool)
    (h : afterAcceptance true filed transferred caretakerAssigned = true) :
    filed = true ∧ transferred = true ∧ caretakerAssigned = true := by
  cases filed <;> cases transferred <;> cases caretakerAssigned <;> simp_all [afterAcceptance]

example : afterAcceptance true true true true = true := rfl
example : afterAcceptance true true false true = false := rfl
```

</details>

> 第三十条　农田灌溉用水实行有偿使用、分类定价和计量收费制度。
> 农田灌溉用水价格按照价格管理权限实行分级管理，供水价格应当达到运行维护成本水平。大中型灌区骨干工程农田灌溉用水价格实行政府定价；大中型灌区末级渠系和小型灌区农田灌溉用水价格实行政府定价或者由供需双方协商定价。

[第 30 条 · 不同灌区工程的农业灌溉供水定价 · 查看 Lean 形式化](江苏省农村水利条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不同灌区工程的农业灌溉供水定价。大中型灌区骨干工程实行政府定价，末级渠系和小型灌区可以政府定价或供需双方协商定价。供水价格应达到运行维护成本。 -/
inductive IrrigationFacility where
  | largeOrMediumBackbone
  | largeOrMediumTerminal
  | smallDistrict

inductive IrrigationPricing where
  | government
  | mutualAgreement

def irrigationPricingAllowed (facility : IrrigationFacility) (pricing : IrrigationPricing)
    (tariff cost : Nat) : Prop :=
  cost ≤ tariff ∧
    match facility with
    | .largeOrMediumBackbone => pricing = .government
    | .largeOrMediumTerminal | .smallDistrict => True

theorem backbonePricingRequiresGovernmentAndCostCoverage (pricing : IrrigationPricing)
    (tariff cost : Nat)
    (h : irrigationPricingAllowed .largeOrMediumBackbone pricing tariff cost) :
    pricing = .government ∧ cost ≤ tariff :=
  ⟨h.2, h.1⟩

example : irrigationPricingAllowed .smallDistrict .mutualAgreement 20 20 := by
  unfold irrigationPricingAllowed
  decide
example : ¬ irrigationPricingAllowed .largeOrMediumBackbone .mutualAgreement 20 20 := by
  intro h
  cases h.2
example : ¬ irrigationPricingAllowed .largeOrMediumTerminal .government 19 20 := by
  unfold irrigationPricingAllowed
  decide
```

</details>

### [江苏省农村集体资产管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33)

索引公布日 2018-05-31，施行日 2018-10-01。

> 第三十七条　农村集体经济组织只能开设一个基本存款账户，用于办理日常转账结算和现金收付；除土地补偿费专门账户外，不得开设其他专用或者临时账户，禁止多头开户。
> 乡镇有关机构代理两个以上农村集体经济组织会计业务的，应当以农村集体经济组织为独立会计核算主体，分设银行账户。

[第 37 条 · 基本存款账户与其他账户 · 查看 Lean 形式化](江苏省农村集体资产管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基本存款账户与其他账户。基本账户至多一个，专用或临时账户仅建模土地补偿费专门账户例外。 -/
def accountsWithinLimits (basic otherSpecialOrTemporary : Nat) : Bool :=
  decide (basic ≤ 1) && decide (otherSpecialOrTemporary = 0)

theorem accountLimitsUnderBasicCap {basic other : Nat} (h : basic ≤ 1) :
    accountsWithinLimits basic other = true ↔ other = 0 := by
  simp [accountsWithinLimits, h]

example : accountsWithinLimits 1 0 = true := by decide
example : accountsWithinLimits 1 1 = false := by decide
example : accountsWithinLimits 2 0 = false := by decide
```

</details>

> 第四十五条　折股量化到农村集体经济组织成员的农村集体资产股份，作为成员参与集体收益分配的依据。
> 农村集体资产股份可以在本集体经济组织成员之间转让，也可以由本集体经济组织赎回，但不得向本集体经济组织成员之外的人员转让。
> 农村集体资产股份可以依法继承。本集体经济组织成员之外的人员通过继承取得股份的，不享有表决权，但章程另有规定的除外。

[第 45 条 · 组织外继承人表决权 · 查看 Lean 形式化](江苏省农村集体资产管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织外继承人表决权。已依法继承股份的组织外人员，表决权受章程例外支配。 -/
def outsideHeirHasVotingRight (lawfullyInherited charterException : Bool) : Bool :=
  lawfullyInherited && charterException

theorem outsideHeirVotingException (charterException : Bool) :
    outsideHeirHasVotingRight true charterException = charterException := by
  rfl

example : outsideHeirHasVotingRight true true = true := by decide
example : outsideHeirHasVotingRight true false = false := by decide
```

</details>

### [江苏省农民专业合作社条例](https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0)

索引公布日 2021-03-31，施行日 2021-07-01。

> 第十七条　农民专业合作社可分配盈余依法按照成员与本社的交易量（额）比例返还的，返还总额不得低于可分配盈余的百分之六十。
> 具体分配办法按照章程规定或者经成员大会决议确定。

[第 17 条 · 可分配盈余按交易量（额）比例返还 · 查看 Lean 形式化](江苏省农民专业合作社条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可分配盈余按交易量（额）比例返还。返还总额至少为可分配盈余的百分之六十，具体分配办法由章程或成员大会决议确定。 -/
def surplusReturn (surplus returned : Nat) (inCharter byResolution : Bool) : Prop :=
  3 * surplus ≤ 5 * returned ∧ (inCharter = true ∨ byResolution = true)

theorem resolutionMeetsSurplusReturn (surplus returned : Nat)
    (minimum : 3 * surplus ≤ 5 * returned) :
    surplusReturn surplus returned false true :=
  ⟨minimum, Or.inr rfl⟩

example : surplusReturn 100 60 false true := by unfold surplusReturn; decide
example : ¬ surplusReturn 100 59 true true := by unfold surplusReturn; decide
example : ¬ surplusReturn 100 60 false false := by unfold surplusReturn; decide
```

</details>

> 第十八条　农民专业合作社接受财政直接补助和他人捐赠形成的财产，应当用于农民专业合作社的建设和发展。
> 财政直接补助和他人捐赠形成的财产应当按照成员数平均量化为每个成员的份额，分别记入成员账户；成员退社的，量化份额应当在会计年度终了时重新平均量化到本社其余成员，并记入成员账户。
> 农民专业合作社接受财政直接补助形成的财产，在解散、破产清算时，不得作为可分配剩余资产分配给成员，具体处置办法按照国家有关规定执行。

[第 18 条 · 合作社解散或破产清算时的剩余资产分配 · 查看 Lean 形式化](江苏省农民专业合作社条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合作社解散或破产清算时的剩余资产分配。财政直接补助形成的财产不得作为可分配剩余资产分配给成员。 -/
def subsidyDistributionBarred
    (fromDirectFiscalSubsidy dissolving bankruptcyLiquidation : Bool) : Prop :=
  fromDirectFiscalSubsidy = true ∧ (dissolving = true ∨ bankruptcyLiquidation = true)

theorem dissolutionBarsSubsidyDistribution (bankruptcyLiquidation : Bool) :
    subsidyDistributionBarred true true bankruptcyLiquidation :=
  ⟨rfl, Or.inl rfl⟩

example : subsidyDistributionBarred true false true := by
  unfold subsidyDistributionBarred
  decide
example : ¬ subsidyDistributionBarred true false false := by
  unfold subsidyDistributionBarred
  decide
```

</details>

### [江苏省制定和批准地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e)

索引公布日 2024-01-26，施行日 2024-03-01。

> 第二十六条　省人民代表大会代表十人以上联名，可以向省人民代表大会提出地方性法规案，由主席团决定是否列入会议议程，或者先交有关专门委员会审议、提出是否列入会议议程的意见，再决定是否列入会议议程。
> 专门委员会审议时，可以邀请提案人列席会议，发表意见；根据需要，可以要求有关机关、组织派有关负责人说明情况。

[第 26 条 · 省人大代表联名提出地方性法规案 · 查看 Lean 形式化](江苏省制定和批准地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省人大代表联名提出地方性法规案。省人大代表联名人数至少十人时可提出法规案；是否列入议程仍由主席团决定。 -/
def meetsJointProposalThreshold (delegateCount : Nat) : Prop :=
  10 ≤ delegateCount

theorem tenDelegatesMeetJointProposalThreshold : meetsJointProposalThreshold 10 := by
  unfold meetsJointProposalThreshold
  decide

example : meetsJointProposalThreshold 12 := by
  unfold meetsJointProposalThreshold
  decide

example : ¬ meetsJointProposalThreshold 9 := by
  unfold meetsJointProposalThreshold
  decide
```

</details>

> 第五十九条　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满一年的，或者因暂不付表决经过一年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，并向常务委员会报告；必要时，主任会议也可以决定延期审议。

[第 59 条 · 常委会审议的地方性法规案终止审议条件 · 查看 Lean 形式化](江苏省制定和批准地方性法规条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会审议的地方性法规案终止审议条件。重大问题存在较大分歧且搁置满一年，或因暂不付表决经过一年仍未再次列入会议议程时，主任会议可以决定终止审议。按已满年数计算。 -/
def mayTerminateReview
    (shelvedForMajorDisagreement voteDeferred relisted : Bool)
    (elapsedYears : Nat) : Prop :=
  1 ≤ elapsedYears ∧
    (shelvedForMajorDisagreement = true ∨ (voteDeferred = true ∧ relisted = false))

theorem unlistedDeferredVoteAllowsTermination :
    mayTerminateReview false true false 1 := by
  unfold mayTerminateReview
  decide

example : mayTerminateReview true false false 1 := by
  unfold mayTerminateReview
  decide

example : ¬ mayTerminateReview true false false 0 := by
  unfold mayTerminateReview
  decide

example : ¬ mayTerminateReview false true true 1 := by
  unfold mayTerminateReview
  decide
```

</details>

### [江苏省动物防疫条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c)

索引公布日 2025-03-27，施行日 2025-03-27。

> 第六条　支持保险机构开展动物疫病保险业务，鼓励动物饲养场和农村散养户参加动物疫病保险。
> 保险机构应当依据本省农业保险政策，落实动物养殖业保险措施，并依据保险合同及时赔偿动物饲养场和农村散养户承保范围内的损失。

[第 6 条 · 农业保险赔付 · 查看 Lean 形式化](江苏省动物防疫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业保险赔付。保险机构按照省农业保险政策落实措施，并及时赔付合同承保的损失。 -/
def insuranceDutiesMet (policyImplemented coveredLoss timelyPayment : Bool) : Bool :=
  policyImplemented && (!coveredLoss || timelyPayment)

theorem coveredLossRequiresTimelyPayment (implemented paid : Bool) :
    insuranceDutiesMet implemented true paid = (implemented && paid) := by
  cases implemented <;> cases paid <;> decide

example : insuranceDutiesMet true true true = true := by decide
example : insuranceDutiesMet true true false = false := by decide
example : insuranceDutiesMet true false false = true := by decide
```

</details>

> 第二十三条　省人民政府批准设立的临时性动物卫生监督检查站作为省外动物进入本省境内的指定通道。运载动物进入本省，应当凭有效检疫证明以及检疫标识，经指定通道接受动物卫生监督检查站查证、验物和消毒。运载的动物在取得通道检查签章后，方可进入本省。检查站所需经费纳入财政预算。
> 未经指定通道检查、消毒、签章的动物，不得运入本省。任何单位和个人不得接收未经指定通道检查签章运入本省的动物。

[第 23 条 · 检查站财政预算 · 查看 Lean 形式化](江苏省动物防疫条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检查站财政预算。第一款规定，省人民政府批准设立的临时性动物卫生监督检查站所需经费应纳入财政预算。 -/
def stationBudgetCompliant (temporary provincialApproval requiredExpense budgeted : Bool) : Bool :=
  !(temporary && provincialApproval && requiredExpense) || budgeted

theorem approvedStationNeedsBudget (budgeted : Bool) :
    stationBudgetCompliant true true true budgeted = budgeted := by
  cases budgeted <;> decide

example : stationBudgetCompliant true true true true = true := by decide
example : stationBudgetCompliant true true true false = false := by decide
example : stationBudgetCompliant true true false false = true := by decide
```

</details>

### [江苏省劳动合同条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8)

索引公布日 2013-01-15。

> 第十七条　按照用人单位与劳动者的约定，劳动合同期满后自动续延的，视为双方连续订立劳动合同。
> 用人单位与劳动者协商延长劳动合同期限，累计超过六个月的，视为双方连续订立劳动合同。

[第 17 条 · 劳动合同连续订立的认定 · 查看 Lean 形式化](江苏省劳动合同条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劳动合同连续订立的认定。约定期满自动续延，或者协商延长期限累计超过六个月，均视为连续订立。 -/
def DeemedContinuous (automaticRenewal : Prop) (agreedExtensionMonths : Nat) : Prop :=
  automaticRenewal ∨ 6 < agreedExtensionMonths

theorem sixMonthsAloneIsInsufficient {automaticRenewal : Prop}
    (noRenewal : ¬ automaticRenewal) : ¬ DeemedContinuous automaticRenewal 6 := by
  intro qualifies
  rcases qualifies with renewed | extended
  · exact noRenewal renewed
  · exact (by decide : ¬ 6 < 6) extended

example : DeemedContinuous False 7 := Or.inr (by decide)
example : ¬ DeemedContinuous False 6 := sixMonthsAloneIsInsufficient (by decide)
```

</details>

> 第三十二条　用人单位依法选择额外支付劳动者一个月工资解除劳动合同的，其额外支付的工资应当按照该劳动者上一个月的工资标准确定。上一个月工资不能反映正常工资水平的，按照劳动者在劳动合同解除前十二个月的月平均工资确定；不满十二个月的，按照实际月平均工资确定。月平均工资低于当地最低工资标准的，按照最低工资标准确定。

[第 32 条 · 额外支付一个月工资时的标准 · 查看 Lean 形式化](江苏省劳动合同条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 额外支付一个月工资时的标准。上月工资能反映正常工资水平时取上月工资，否则取相应期间月平均工资与当地最低工资的较高值。实际平均工资作为输入。 -/
def ExtraMonthWage (lastMonthRepresentative : Bool)
    (lastMonth applicableAverage localMinimum : Nat) : Nat :=
  if lastMonthRepresentative then lastMonth else max applicableAverage localMinimum

theorem minimumAppliesBelowFloor (lastMonth applicableAverage localMinimum : Nat)
    (below : applicableAverage < localMinimum) :
    ExtraMonthWage false lastMonth applicableAverage localMinimum = localMinimum := by
  simp [ExtraMonthWage, Nat.max_eq_right (Nat.le_of_lt below)]

example : ExtraMonthWage false 3000 1700 2000 = 2000 := by decide
example : ExtraMonthWage false 3000 2500 2000 ≠ 2000 := by decide
```

</details>

### [江苏省医疗保障条例](https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1)

索引公布日 2023-01-19，施行日 2023-06-01。

> 第十七条　职工依法办理退休手续、参加职工基本医疗保险的灵活就业人员达到国家规定的退休年龄时，参加职工基本医疗保险累计缴费年限（包含按照国家规定认可的视同缴费年限和实际缴费年限）男性满二十五年、女性满二十年的，按照规定享受退休人员基本医疗保险待遇；未达到规定年限的，可以继续按月缴费至规定年限后享受退休人员基本医疗保险待遇，继续缴费期间享受在职职工基本医疗保险待遇，也可以按照规定一次性缴纳至规定年限后享受退休人员基本医疗保险待遇。

[第 17 条 · 职工基本医疗保险退休待遇的缴费年限条件 · 查看 Lean 形式化](江苏省医疗保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工基本医疗保险退休待遇的缴费年限条件。男性累计缴费满二十五年、女性满二十年，实际与认可的视同缴费年限合并计算。 -/
def retirementContributionThreshold (male : Bool) : Nat :=
  if male then 25 else 20

def retirementInsuranceEligible (retirementCondition male : Bool) (actualYears creditedYears : Nat) : Bool :=
  retirementCondition && decide (retirementContributionThreshold male ≤ actualYears + creditedYears)

theorem retirementEligibilityAtContributionThreshold (male : Bool) (actualYears creditedYears : Nat)
    (h : retirementContributionThreshold male ≤ actualYears + creditedYears) :
    retirementInsuranceEligible true male actualYears creditedYears = true := by
  simp [retirementInsuranceEligible, h]

example : retirementInsuranceEligible true true 21 4 = true := by decide
example : retirementInsuranceEligible true false 19 0 = false := by decide
example : retirementInsuranceEligible false false 20 1 = false := by decide
```

</details>

> 第五十四条　医疗保障行政部门、医疗保障经办机构应当会同有关部门，在各级政务服务中心设立医疗保障服务窗口，提供一站式医疗保障公共服务；建立乡镇（街道）、村（社区）基层医疗保障公共服务站点，提供便利可及的医疗保障公共服务。
> 医疗保障公共服务应当推行新型服务方式，运用互联网、大数据、人工智能等数字技术，实现服务事项网上办理；同步提供传统服务方式，加强适老化和无障碍设施建设，满足多样化办事需求。

[第 54 条 · 公共服务办理渠道 · 查看 Lean 形式化](江苏省医疗保障条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共服务办理渠道。本条第二款要求实现网上办理，同时提供传统服务方式。 -/
def hasRequiredServiceChannels (online traditional : Bool) : Bool :=
  online && traditional

theorem onlineServiceWithoutTraditionalFails (online : Bool) :
    hasRequiredServiceChannels online false = false := by
  simp [hasRequiredServiceChannels]

example : hasRequiredServiceChannels true true = true := by decide
example : hasRequiredServiceChannels true false = false := by decide
```

</details>

### [江苏省医疗纠纷预防与处理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d)

索引公布日 2025-03-27，施行日 2025-03-27。

> 第三十七条　医患双方协商、调解不成，或者就和解、调解协议的内容、履行发生争议的，患方当事人可以依法向人民法院提起诉讼。患方当事人也可以在医疗纠纷发生后直接向人民法院提起诉讼。

[第 37 条 · 患方当事人提起诉讼的途径 · 查看 Lean 形式化](江苏省医疗纠纷预防与处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 患方当事人提起诉讼的途径。区分纠纷发生后直接起诉与协商、调解不成或协议争议后的起诉。 -/
def mayBringSuit (disputeOccurred settlementFailed agreementDisputed : Bool) : Bool :=
  disputeOccurred || settlementFailed || agreementDisputed

theorem directSuitAvailable (settlementFailed agreementDisputed : Bool) :
    mayBringSuit true settlementFailed agreementDisputed = true := by
  rfl

example : mayBringSuit true false false = true := by decide
example : mayBringSuit false false false = false := by decide
```

</details>

> 第五十二条　推行医疗责任保险制度的，医疗机构应当与承保机构签订保险合同明确具体权利义务，并按照保险合同的约定向承保机构支付保险费，保险费按照规定计入成本。

[第 52 条 · 推行责任保险制度时的合同和费用 · 查看 Lean 形式化](江苏省医疗纠纷预防与处理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 推行责任保险制度时的合同和费用。推行责任保险制度时，应签订明确权利义务的合同，按约付费并依规计入成本。 -/
def meetsInsuranceDuties (schemeApplies contractSpecifiesRightsAndDuties
    premiumPaidAsAgreed premiumRecordedAsCost : Bool) : Bool :=
  !schemeApplies ||
    (contractSpecifiesRightsAndDuties && premiumPaidAsAgreed && premiumRecordedAsCost)

theorem premiumPaymentRequired (contractSpecifiesRightsAndDuties premiumRecordedAsCost : Bool) :
    meetsInsuranceDuties true contractSpecifiesRightsAndDuties false premiumRecordedAsCost =
      false := by
  cases contractSpecifiesRightsAndDuties <;> rfl

example : meetsInsuranceDuties true true true true = true := by decide
example : meetsInsuranceDuties true true true false = false := by decide
```

</details>

### [江苏省华侨捐赠条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4)

索引公布日 2000-03-03，施行日 2000-04-01。

> 第十六条　对华侨捐赠的外汇或者人民币，受赠人应当按照用途，在所在地有关银行专户储存，专款专用。

[第 16 条 · 捐赠资金管理 · 查看 Lean 形式化](江苏省华侨捐赠条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐赠资金管理。华侨捐赠的外汇或人民币须按用途在所在地有关银行专户储存，并专款专用。 -/
def article16FundsCompliant (foreignCurrency renminbi localSpecialAccount dedicatedUse : Bool) : Bool :=
  !(foreignCurrency || renminbi) || (localSpecialAccount && dedicatedUse)

theorem segregatedDonationFunds (foreignCurrency renminbi : Bool) :
    article16FundsCompliant foreignCurrency renminbi true true = true := by
  simp [article16FundsCompliant]

example : article16FundsCompliant true false true true = true := by decide
example : article16FundsCompliant false true true false = false := by decide
```

</details>

> 第二十三条　受赠人未征得捐赠人的许可，擅自改变捐赠财产的性质、用途的，由县级以上地方人民政府有关部门责令改正，给予警告。拒不改正的，经征求捐赠人的意见，由县级以上地方人民政府将捐赠财产交由与其宗旨相同或者相似的公益性社会团体、公益性非营利的事业单位使用和管理。

[第 23 条 · 拒不改正后的捐赠财产移交 · 查看 Lean 形式化](江苏省华侨捐赠条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不改正后的捐赠财产移交。未经许可擅自改变捐赠财产性质或用途、拒不改正且征求捐赠人意见后，财产交由宗旨相同或相似的公益性社会团体或公益性非营利事业单位管理和使用。 -/
def article23Transfer (changedNature changedUse permission refusedCorrection consulted
    samePurpose similarPurpose publicInterestGroup nonprofitPublicInstitution : Bool) : Bool :=
  (changedNature || changedUse) && !permission && refusedCorrection && consulted &&
    (samePurpose || similarPurpose) && (publicInterestGroup || nonprofitPublicInstitution)

theorem transferRequiresDonorConsultation (nature use permission refused same similar group institution : Bool) :
    article23Transfer nature use permission refused false same similar group institution = false := by
  simp [article23Transfer]

example : article23Transfer false true false true true false true true false = true := by decide
example : article23Transfer true false true true true true false false true = false := by decide
```

</details>

### [江苏省历史文化名城名镇保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808)

索引公布日 2010-09-29。

> 第十八条　编制历史文化名城、名镇和历史文化保护区保护规划，应当向社会公布，广泛征求专家、学者和社会公众以及有关部门的意见，进行科学论证。必要时，可以召开听证会。

[第 18 条 · 保护规划的编制程序 · 查看 Lean 形式化](江苏省历史文化名城名镇保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护规划的编制程序。编制保护规划应公开并广泛征求专家学者、公众和有关部门意见，并进行科学论证。必要时可以听证。 -/
def planningProcedureMet (published experts publicInput departments assessment : Bool) : Bool :=
  published && experts && publicInput && departments && assessment

theorem publicConsultationRequired (published experts departments assessment : Bool) :
    planningProcedureMet published experts false departments assessment = false := by
  cases published <;> cases experts <;> rfl

example : planningProcedureMet true true true true true = true := by decide
example : planningProcedureMet true true true false true = false := by decide
```

</details>

> 第二十条　经依法批准的历史文化名城、名镇和历史文化保护区保护规划不得擅自修改；确需修改的，保护规划的组织编制机关应当向原审批机关提出专题报告，经同意后，方可编制修改方案。修改后的保护规划，应当按照原审批程序报送审批。

[第 20 条 · 已依法批准的保护规划修改 · 查看 Lean 形式化](江苏省历史文化名城名镇保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已依法批准的保护规划修改。组织编制机关仅在确需修改、向原审批机关作专题报告并获同意后，方可编制修改方案。修改后仍按原审批程序报送。 -/
def canDraftPlanRevision (necessary reported agreed : Bool) : Bool :=
  necessary && reported && agreed

def planRevisionProcedureMet (necessary reported agreed originalProcess : Bool) : Bool :=
  canDraftPlanRevision necessary reported agreed && originalProcess

theorem originalApprovalRequired :
    canDraftPlanRevision true true false = false := by decide

example : planRevisionProcedureMet true true true true = true := by decide
example : planRevisionProcedureMet true true true false = false := by decide
```

</details>

### [江苏省反家庭暴力条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f)

索引公布日 2025-01-14，施行日 2025-01-14。

> 第三十八条　人民法院审理涉及家庭暴力的案件，应当安排具有婚姻家庭或者反家庭暴力专业知识的审判人员审理。
> 当事人申请或者人民法院认为必要时，人民法院可以委托家事调查员对家庭暴力案件进行调查或者签发律师调查令进行取证。

[第 38 条 · 第二款家事调查与调查令程序 · 查看 Lean 形式化](江苏省反家庭暴力条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款家事调查与调查令程序。当事人提出申请或者法院认为必要，法院可以委托家事调查员调查或者签发律师调查令取证。 -/
def familyInquiryAvailable (partyRequested courtDeemsNecessary : Bool) : Bool :=
  partyRequested || courtDeemsNecessary

theorem family_inquiry_when_court_deems_necessary (partyRequested : Bool) :
    familyInquiryAvailable partyRequested true = true := by
  cases partyRequested <;> rfl

example : familyInquiryAvailable true false = true := rfl
example : familyInquiryAvailable false false = false := rfl
```

</details>

> 第五十二条　有关部门、单位不履行反家庭暴力工作职责，致使社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。

[第 52 条 · 公益诉讼的职责及利益条件 · 查看 Lean 形式化](江苏省反家庭暴力条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益诉讼的职责及利益条件。有关部门或单位未履行工作职责并因此损害社会公共利益时，检察院可以依法提起公益诉讼。 -/
def publicInterestSuitConditions (dutyUnfulfilled resultingPublicHarm : Bool) : Bool :=
  dutyUnfulfilled && resultingPublicHarm

theorem public_interest_suit_requires_resulting_harm (dutyUnfulfilled : Bool) :
    publicInterestSuitConditions dutyUnfulfilled false = false := by
  cases dutyUnfulfilled <;> rfl

example : publicInterestSuitConditions true true = true := rfl
example : publicInterestSuitConditions true false = false := rfl
```

</details>

### [江苏省发展规划条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd)

索引公布日 2024-07-31，施行日 2024-11-01。

> 第十一条　发展规划由县级以上地方人民政府组织编制，发展改革部门会同有关部门负责拟订发展规划草案。
> 重点专项规划由县级以上地方人民政府组织编制，有关部门负责拟订专项规划草案。一般专项规划由有关部门依据职责组织编制；涉及多个部门职责的，由本级人民政府确定的部门组织编制。
> 区域规划由所涉及行政区域的共同上级人民政府组织编制，上级人民政府有关部门会同区域内有关人民政府负责拟订区域规划草案。

[第 11 条 · 一般专项规划组织编制 · 查看 Lean 形式化](江苏省发展规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般专项规划组织编制。一般专项规划由有关部门依据职责组织编制，涉及多个部门职责时由本级政府确定部门。 -/
def generalSpecialPlanOrganizerComplies
    (multipleDepartments withinDuties designatedByGovernment : Bool) : Bool :=
  if multipleDepartments then designatedByGovernment else withinDuties

theorem crossDepartmentPlanRequiresDesignation (withinDuties designatedByGovernment : Bool)
    (h : generalSpecialPlanOrganizerComplies true withinDuties designatedByGovernment = true) :
    designatedByGovernment = true := h

example : generalSpecialPlanOrganizerComplies true false true = true := by decide
example : generalSpecialPlanOrganizerComplies true true false = false := by decide
```

</details>

> 第二十一条　发展规划经批准后，规划编制机关应当根据规划实施要求，明确责任分工，确定序时进度，落实具体措施。

[第 21 条 · 发展规划批准后的实施准备 · 查看 Lean 形式化](江苏省发展规划条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展规划批准后的实施准备。规划编制机关依实施要求明确责任分工、确定序时进度并落实具体措施。 -/
def implementationPreparationComplies
    (approved responsibilities schedule measures : Bool) : Prop :=
  approved = true →
    responsibilities = true ∧ schedule = true ∧ measures = true

theorem approvedPlanRequiresAllPreparations
    {approved responsibilities schedule measures : Bool}
    (h : implementationPreparationComplies approved responsibilities schedule measures)
    (approval : approved = true) :
    responsibilities = true ∧ schedule = true ∧ measures = true :=
  h approval

example : implementationPreparationComplies true true true true := by
  unfold implementationPreparationComplies
  decide
example : ¬ implementationPreparationComplies true true true false := by
  unfold implementationPreparationComplies
  decide
```

</details>

### [江苏省发展高新技术条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第十六条　高新技术企业的资格认定和有效期按照国家有关规定执行。
> 高新技术企业应当在期满前三个月内提出复审申请，不提出复审申请或者复审不合格的，其高新技术企业资格到期失效。

[第 16 条 · 期满复审 · 查看 Lean 形式化](江苏省发展高新技术条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 期满复审。高新技术企业未申请复审或者复审不合格，资格于期满时失效。 -/
def losesQualificationAtExpiry (termEnded reviewRequested reviewPassed : Bool) : Bool :=
  termEnded && (!reviewRequested || !reviewPassed)

theorem expiryWithoutApplication (reviewPassed : Bool) :
    losesQualificationAtExpiry true false reviewPassed = true := by
  cases reviewPassed <;> decide

example : losesQualificationAtExpiry true true false = true := by decide
example : losesQualificationAtExpiry true true true = false := by decide
example : losesQualificationAtExpiry false false false = false := by decide
```

</details>

> 第四十二条　采用股份制形式的高新技术企业，可以将对发展高新技术及其产业化作出突出贡献的科技人员的奖励，按照国家有关规定折算为股份或者出资比例，受奖励人依据其所持股份或者出资比例分享收益。
> 前款所称奖励性质的股份或者出资比例总额最高可以达到企业净资产中无形资产的百分之三十。有关事项应当载入公司章程。

[第 42 条 · 奖励折股 · 查看 Lean 形式化](江苏省发展高新技术条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 奖励折股。股份制高新技术企业对有突出贡献的科技人员奖励折股或者折算出资，须符合国家规定，奖励总额不得超过净资产中无形资产的百分之三十，并应将有关事项载入章程。 -/
def meetsEquityAwardConditions (jointStock distinguished nationalRules charterRecorded : Bool)
    (award intangibleAssets : Nat) : Prop :=
  jointStock = true ∧ distinguished = true ∧ nationalRules = true ∧
    charterRecorded = true ∧ 100 * award ≤ 30 * intangibleAssets

theorem awardAtThirtyPercentMaximum (assets : Nat) :
    meetsEquityAwardConditions true true true true (30 * assets) (100 * assets) := by
  refine ⟨rfl, rfl, rfl, rfl, ?_⟩
  rw [← Nat.mul_assoc, ← Nat.mul_assoc]
  exact Nat.le_refl _

example : meetsEquityAwardConditions true true true true 30 100 := by
  unfold meetsEquityAwardConditions
  decide

example : ¬ meetsEquityAwardConditions true true true true 31 100 := by
  unfold meetsEquityAwardConditions
  decide
```

</details>

### [江苏省司法鉴定管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696)

索引公布日 2016-12-02，施行日 2017-05-01。

> 第十条　个人申请从事司法鉴定业务的，应当品行良好，遵守法律、法规和社会公德，并具备下列条件之一：
> （一）具有与所申请从事的司法鉴定业务相关的高级专业技术职称；
> （二）具有与所申请从事的司法鉴定业务相关的专业执业资格或者高等院校相关专业本科以上学历，从事相关工作五年以上；
> （三）具有与所申请从事的司法鉴定业务相关工作十年以上经历，具有较强的专业技能。

[第 10 条 · 个人申请资格 · 查看 Lean 形式化](江苏省司法鉴定管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人申请资格。品行和守法要求之外，满足职称、五年从业路径或十年技能路径之一。 -/
def personalEligibility (goodConduct compliant senior licensed degree skilled : Bool)
    (years : Nat) : Bool :=
  goodConduct && compliant &&
    (senior || ((licensed || degree) && decide (5 ≤ years)) ||
      (decide (10 ≤ years) && skilled))

theorem qualificationWithFiveYears (senior degree skilled : Bool) (years : Nat)
    (h : 5 ≤ years) :
    personalEligibility true true senior true degree skilled years = true := by
  simp [personalEligibility, h]

example : personalEligibility true true false false true false 5 = true := by decide
example : personalEligibility true true false true false false 4 = false := by decide
example : personalEligibility false true true false false true 10 = false := by decide
```

</details>

> 第四十一条　案件当事人或者其他利害关系人对鉴定人、鉴定机构的下列行为，可以向司法行政部门投诉：
> （一）超出登记的业务范围从事司法鉴定活动；
> （二）违反司法鉴定程序规则和技术规范；
> （三）因不负责任给当事人合法权益造成损失；
> （四）鉴定机构无正当理由拒绝接受司法鉴定委托；
> （五）鉴定人经人民法院通知，无正当理由拒绝出庭作证；
> （六）鉴定人故意作出虚假鉴定；
> （七）违反司法鉴定管理规定的其他行为。

[第 41 条 · 超出登记范围的投诉 · 查看 Lean 形式化](江苏省司法鉴定管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超出登记范围的投诉。案件当事人或其他利害关系人可向司法行政部门投诉超出登记范围的鉴定活动。 -/
def mayComplainOutsideScope (caseParty interestedPerson appraisalActivity outsideScope : Bool) :
    Bool :=
  (caseParty || interestedPerson) && appraisalActivity && outsideScope

theorem partyMayComplainOutsideScope (interestedPerson : Bool) :
    mayComplainOutsideScope true interestedPerson true true = true := by
  simp [mayComplainOutsideScope]

example : mayComplainOutsideScope false true true true = true := by decide
example : mayComplainOutsideScope false false true true = false := by decide
example : mayComplainOutsideScope true false true false = false := by decide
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

### [江苏省各级人民代表大会常务委员会规范性文件备案审查条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639)

索引公布日 2024-11-28，施行日 2025-07-01。

> 第十六条　国家机关、社会团体、企业事业组织和公民对本条例第十条、第十一条所列规范性文件，可以向接收备案的人民代表大会常务委员会提出审查建议。
> 审查建议应当包括建议审查的规范性文件名称、建议审查的事项和理由。
> 审查建议应当书面提出，注明审查建议提出人的基本信息、联系方式。审查建议可以以公文、信函等方式提出，也可以通过备案审查信息平台提出。

[第 16 条 · 审查建议的书面材料 · 查看 Lean 形式化](江苏省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审查建议的书面材料。书面建议须载明文件名称、审查事项、理由、提出人基本信息和联系方式。 -/
def completeReviewSuggestion (written namesDocument statesIssue givesReasons identifiesProposer providesContact : Bool) : Bool :=
  written && namesDocument && statesIssue && givesReasons && identifiesProposer && providesContact

theorem reviewSuggestionWithoutReasons (written namesDocument statesIssue identifiesProposer providesContact : Bool) :
    completeReviewSuggestion written namesDocument statesIssue false identifiesProposer providesContact = false := by
  simp [completeReviewSuggestion]

example : completeReviewSuggestion true true true true true true = true := rfl
example : completeReviewSuggestion true true true true true false = false := rfl
```

</details>

> 第三十六条　对备案登记的规范性文件和接收登记的审查建议，应当自登记之日起三个月内完成审查研究工作，提出审查研究意见；有特殊情况的，经备案审查工作机构负责人同意，可以延长一个月。

[第 36 条 · 审查研究期限 · 查看 Lean 形式化](江苏省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审查研究期限。登记后通常为三个月，特殊情况经备案审查工作机构负责人同意可延长一个月。 -/
def permittedReviewMonths (specialCircumstances headAgrees : Bool) : Nat :=
  if specialCircumstances && headAgrees then 4 else 3

theorem reviewPeriodWithoutApproval (specialCircumstances : Bool) :
    permittedReviewMonths specialCircumstances false = 3 := by
  simp [permittedReviewMonths]

example : permittedReviewMonths true true = 4 := rfl
example : permittedReviewMonths false true = 3 := rfl
```

</details>

### [江苏省各级人民代表大会选举实施细则](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31)

索引公布日 2026-05-27，施行日 2026-05-27。

> 第十九条　设区的市和县级人民代表大会应选上一级人民代表大会代表的名额，由根据人口数计算确定的名额数、相同的地区基本名额数和其他应选名额数构成。根据人口数计算确定的名额数原则上不低于代表名额总数的三分之二，相同的地区基本名额数一般占代表名额总数的百分之十至十五，其他应选名额数原则上不超过代表名额总数的百分之二十。
> 县、乡两级人民代表大会代表名额按人口数分配。

[第 19 条 · 设区的市和县级人大应选上一级人大代表的名额构成 · 查看 Lean 形式化](江苏省各级人民代表大会选举实施细则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设区的市和县级人大应选上一级人大代表的名额构成。名额分为按人口计算、地区基本和其他三类，并规定原则上适用的比例。 -/
def StandardSeatAllocation (total population regional other : Nat) : Prop :=
  0 < total ∧ population + regional + other = total ∧
  2 * total ≤ 3 * population ∧ 10 * total ≤ 100 * regional ∧
  100 * regional ≤ 15 * total ∧ 100 * other ≤ 20 * total

theorem standardSeatAllocation : StandardSeatAllocation 60 42 6 12 := by
  unfold StandardSeatAllocation
  decide

example : ¬ StandardSeatAllocation 60 41 6 13 := by
  unfold StandardSeatAllocation
  decide

example : ¬ StandardSeatAllocation 60 44 5 11 := by
  unfold StandardSeatAllocation
  decide
```

</details>

> 第五十二条　各级人民代表大会代表的选举，一律采取无记名投票的方法。选举人对于代表候选人可以投赞成票，可以投反对票，也可以投弃权票；表示反对的，可以另选他人。
> 选民或者代表如果是文盲或者因残疾不能写选票的，可以委托除代表候选人之外的他所信任的人代写，代写人应当按照委托人的意愿代写。

[第 52 条 · 选民或者代表委托代写选票 · 查看 Lean 形式化](江苏省各级人民代表大会选举实施细则.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选民或者代表委托代写选票。文盲或者因残疾不能写选票的人可以委托信任的非候选人代写。 -/
def CanDelegateBallotWriting (illiterate unableDueToDisability trusted candidate : Bool) :
    Bool :=
  (illiterate || unableDueToDisability) && trusted && !candidate

theorem candidateCannotWriteBallot (illiterate : Bool) :
    CanDelegateBallotWriting illiterate true true true = false := by
  cases illiterate <;> decide

example : CanDelegateBallotWriting true false true false = true := by decide
example : CanDelegateBallotWriting false false true false = false := by decide
example : CanDelegateBallotWriting false true false false = false := by decide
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

### [江苏省城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二条　本省行政区域内城市市容和环境卫生（以下简称市容环卫）管理及其相关活动，适用本条例。
> 依照本条例实施市容环卫管理的区域范围，包括设市城市和县城的建成区，以及设区的市、县（市）人民政府决定实施市容环卫管理的建制镇和集镇的建成区。具体范围由设区的市、县（市）人民政府根据人民群众生产生活需要和城镇化进程确定，并向社会公布。

[第 2 条 · 市容环卫管理区域 · 查看 Lean 形式化](江苏省城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容环卫管理区域。判断本省建成区是否符合第二款列举的区域类别条件。 -/
def includedSanitationArea
    (inProvince builtUp cityOrCountySeat townOrMarketTown governmentDecision : Bool) : Bool :=
  inProvince && builtUp && (cityOrCountySeat || (townOrMarketTown && governmentDecision))

theorem townBuiltUpAreaNeedsGovernmentDecision (governmentDecision : Bool) :
    includedSanitationArea true true false true governmentDecision = governmentDecision := by
  cases governmentDecision <;> decide

example : includedSanitationArea true true true false false = true := by decide
example : includedSanitationArea true false false true true = false := by decide
```

</details>

> 第九条　市容环卫责任人应当保持责任区内地面干净、立面整洁、设施完好，具体要求由设区的市人民政府制定并向社会公布。
> 市容环卫责任人对责任区内损害市容环卫的行为，应当予以劝阻、制止；劝阻、制止无效的，向所在地城市管理等有关部门或者乡镇人民政府报告。

[第 9 条 · 劝阻制止无效后的报告 · 查看 Lean 形式化](江苏省城市市容和环境卫生管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劝阻制止无效后的报告。判断市容环卫责任人向所在地有权部门或者乡镇人民政府报告的条件。 -/
def requiresSanitationReport
    (responsiblePerson withinArea harmfulConduct interventionFailed : Bool) : Bool :=
  responsiblePerson && withinArea && harmfulConduct && interventionFailed

theorem failedInterventionRequiresReporting (interventionFailed : Bool) :
    requiresSanitationReport true true true interventionFailed = interventionFailed := by
  cases interventionFailed <;> decide

example : requiresSanitationReport true true true true = true := by decide
example : requiresSanitationReport true false true true = false := by decide
```

</details>

### [江苏省城市房地产交易管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第二十条　房地产抵押，是指抵押人以其合法的房地产，以不转移占有的方式向抵押权人提供担保的行为。
> 合法拥有的房地产、在建工程以及预购的商品房，可以设定抵押权。
> 以在建工程、预购的商品房设定抵押权，所担保的债权仅限于建造该工程、购买该商品房的贷款。但已以自有资金付清该工程全部建造款、该商品房全部购房款的不在此限。

[第 20 条 · 在建工程及预购商品房抵押的债权限缩 · 查看 Lean 形式化](江苏省城市房地产交易管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在建工程及预购商品房抵押的债权限缩。在建工程或预购商品房所担保债权限于相应的建造或购买贷款，以自有资金付清全部价款时为例外。 -/
inductive SpecialMortgageCollateral where
  | constructionProject | presoldHome

inductive MortgageDebtPurpose where
  | buildThatProject | purchaseThatHome | other
  deriving DecidableEq

def satisfiesMortgageDebtLimit (collateral : SpecialMortgageCollateral)
    (purpose : MortgageDebtPurpose) (fullyPaidWithOwnFunds : Bool) : Prop :=
  fullyPaidWithOwnFunds = true ∨
    purpose = match collateral with
    | .constructionProject => .buildThatProject
    | .presoldHome => .purchaseThatHome

theorem unpaidProjectRequiresConstructionLoan (purpose : MortgageDebtPurpose) :
    satisfiesMortgageDebtLimit .constructionProject purpose false ↔
      purpose = .buildThatProject := by
  simp [satisfiesMortgageDebtLimit]

example : satisfiesMortgageDebtLimit .presoldHome .other true := by
  unfold satisfiesMortgageDebtLimit
  decide

example : ¬ satisfiesMortgageDebtLimit .presoldHome .buildThatProject false := by
  unfold satisfiesMortgageDebtLimit
  decide
```

</details>

> 第三十一条　公有住房和廉租房租金按照国家和省有关规定执行，其他房屋租金由租赁双方协商议定。
> 以营利为目的，房屋所有权人将以划拨方式取得使用权的国有土地上建设的房屋出租的，应当按照国务院的规定将租金中所含土地收益上缴国家。

[第 31 条 · 租金所含土地收益的上缴条件 · 查看 Lean 形式化](江苏省城市房地产交易管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 租金所含土地收益的上缴条件。房屋所有权人为营利出租建在以划拨方式取得使用权的国有土地上的房屋，应依规定将租金所含土地收益上缴国家。 -/
def mustRemitRentLandProceeds (ownerLeasesHome forProfit stateOwnedLand
    landUseAcquiredByAllocation : Bool) : Prop :=
  ownerLeasesHome = true ∧ forProfit = true ∧ stateOwnedLand = true ∧
    landUseAcquiredByAllocation = true

theorem nonAllocatedLandDoesNotTriggerRemittance (ownerLeasesHome forProfit stateOwnedLand : Bool) :
    ¬ mustRemitRentLandProceeds ownerLeasesHome forProfit stateOwnedLand false := by
  simp [mustRemitRentLandProceeds]

example : mustRemitRentLandProceeds true true true true := by
  unfold mustRemitRentLandProceeds
  decide

example : ¬ mustRemitRentLandProceeds true false true true := by
  unfold mustRemitRentLandProceeds
  decide
```

</details>

### [江苏省城市绿化管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第十四条　城市新建、扩建、改建工程项目和住宅区开发项目，需要绿化的，其基本建设投资中应当包括配套的绿化建设投资，并统一安排绿化工程施工，在不迟于主体工程建成后的第一个绿化季节完成绿化任务。

[第 14 条 · 配套绿化投资和工期 · 查看 Lean 形式化](江苏省城市绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套绿化投资和工期。新建、扩建、改建工程及住宅区开发项目需要绿化的，应在基本建设投资中包含配套绿化投资，统一安排施工，并至迟在主体工程建成后的第一个绿化季节完成。 -/
def article14Compliance
    (coveredProject needsGreening includesInvestment coordinated meetsDeadline : Bool) : Bool :=
  !(coveredProject && needsGreening) || (includesInvestment && coordinated && meetsDeadline)

theorem missing_investment_fails (coordinated meetsDeadline : Bool) :
    article14Compliance true true false coordinated meetsDeadline = false := rfl

example : article14Compliance true true true true true = true := by decide
example : article14Compliance true true true true false = false := by decide
example : article14Compliance true false false false false = true := by decide
```

</details>

> 第十九条　在城市公共绿地内开设商业服务摊点的，必须持市场监督管理部门核发的营业执照，在公共绿地管理单位指定地点从事经营活动，并遵守公共绿地和市场监督管理的规定。

[第 19 条 · 公共绿地商业服务摊点 · 查看 Lean 形式化](江苏省城市绿化管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共绿地商业服务摊点。持市场监督管理部门核发的营业执照，在公共绿地管理单位指定地点经营，并遵守公共绿地与市场监督管理规定。 -/
def stallCompliance (licensed designatedSite followsGreenSpaceRules followsMarketRules : Bool) :
    Bool :=
  licensed && designatedSite && followsGreenSpaceRules && followsMarketRules

theorem designated_site_required (designatedSite : Bool) :
    stallCompliance true designatedSite true true = designatedSite := by
  cases designatedSite <;> rfl

example : stallCompliance true true true true = true := by decide
example : stallCompliance true false true true = false := by decide
example : stallCompliance true true true false = false := by decide
```

</details>

### [江苏省基层卫生条例](https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a)

索引公布日 2023-05-31，施行日 2023-09-01。

> 第四十五条　县级以上地方人民政府应当根据基层医疗卫生机构发展建设规划，对政府举办的基层医疗卫生机构的基本建设和设备购置等发展建设支出给予足额安排；按照规定落实基本公共卫生服务和基本药物制度财政投入政策，并建立与经济社会发展相适应的调节机制，保障符合规定的人员经费、离退休人员费用以及人员培训和招聘等费用。
> 县级以上地方人民政府应当对基层医疗卫生机构承担的突发公共卫生事件处置任务，按照服务成本核定后给予补助。

[第 45 条 · 政府举办的基层医疗卫生机构发展建设经费 · 查看 Lean 形式化](江苏省基层卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府举办的基层医疗卫生机构发展建设经费。县级以上地方人民政府根据发展建设规划，对政府举办机构的基本建设和设备购置等发展建设支出给予足额安排。 -/
def FullDevelopmentFundingRequired (countyLevelOrAbove governmentFounded developmentExpenditure : Bool) : Prop :=
  countyLevelOrAbove = true ∧ governmentFounded = true ∧ developmentExpenditure = true

theorem developmentFundingConditions {countyLevelOrAbove governmentFounded developmentExpenditure : Bool}
    (h : FullDevelopmentFundingRequired countyLevelOrAbove governmentFounded developmentExpenditure) :
    governmentFounded = true ∧ developmentExpenditure = true := h.2

example : FullDevelopmentFundingRequired true true true := by
  unfold FullDevelopmentFundingRequired
  decide
example : ¬ FullDevelopmentFundingRequired true false true := by
  unfold FullDevelopmentFundingRequired
  decide
```

</details>

> 第五十一条　县（市、区）卫生健康部门应当建立健全基层医疗卫生机构绩效评估制度，组织对政府举办的基层医疗卫生机构服务质量、医疗技术、药品和医用设备使用等情况进行评估，评估结果依法向社会公开，并作为核定基层医疗卫生机构绩效工资总量、主要负责人绩效工资或者薪酬的重要依据。
> 推行社区卫生服务中心和社区卫生服务站、乡镇卫生院和村卫生室的机构、业务、人员、药械、财务、绩效考核等一体化管理。

[第 51 条 · 政府举办机构绩效评估结果的公开和工资核定用途 · 查看 Lean 形式化](江苏省基层卫生条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府举办机构绩效评估结果的公开和工资核定用途。县（市、区）卫生健康部门组织对政府举办机构的绩效评估，评估结果依法公开，并作为绩效工资总量及主要负责人绩效工资或者薪酬核定的重要依据。 -/
def AssessmentResultHandled
    (publishAccordingToLaw useForPayrollTotal useForPrincipalCompensation : Prop) : Prop :=
  publishAccordingToLaw ∧ useForPayrollTotal ∧ useForPrincipalCompensation

theorem assessmentResultsRequireDisclosureAndUse {publishAccordingToLaw useForPayrollTotal useForPrincipalCompensation : Prop}
    (h : AssessmentResultHandled publishAccordingToLaw useForPayrollTotal useForPrincipalCompensation) :
    publishAccordingToLaw ∧ useForPrincipalCompensation := ⟨h.1, h.2.2⟩

example : AssessmentResultHandled True True True := by
  unfold AssessmentResultHandled
  decide
example : ¬ AssessmentResultHandled True False True := by
  unfold AssessmentResultHandled
  decide
```

</details>

### [江苏省基本农田保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969)

索引公布日 2010-09-29。

> 第四条　基本农田保护区内的土地，除法律规定属于国家所有即全民所有的以外，属于乡（镇）或村农民集体所有。农业生产经营组织和农田承包经营者有权在不违背国家有关法律、法规和本条例规定的前提下，自主经营并按规定获取收益，同时必须履行法定的义务，服从土地管理部门和农业有关行政主管部门的指导、监督和管理。

[第 4 条 · 第四条第二句的经营与收益权益 · 查看 Lean 形式化](江苏省基本农田保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四条第二句的经营与收益权益。农业生产经营组织或农田承包经营者在遵守适用法律法规及本条例的前提下，有权自主经营并按规定获取收益。 -/
def farmlandOperatingRights (agriculturalOrganization contractor complies : Bool) : Bool :=
  (agriculturalOrganization || contractor) && complies

theorem farmlandOperatingRights_iff (agriculturalOrganization contractor complies : Bool) :
    farmlandOperatingRights agriculturalOrganization contractor complies = true ↔
      (agriculturalOrganization = true ∨ contractor = true) ∧ complies = true := by
  simp [farmlandOperatingRights]

example : farmlandOperatingRights false true true = true := rfl
example : farmlandOperatingRights true false false = false := rfl
```

</details>

> 第七条　对基本农田建设、保护和管理作出显著贡献的单位和个人，由县级以上地方人民政府给予奖励和表彰。
> 一切单位和个人都有保护基本农田的义务，对侵占、破坏基本农田以及其他违反本条例的行为有检举、控告的权利。

[第 7 条 · 第七条第一款的奖励表彰 · 查看 Lean 形式化](江苏省基本农田保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条第一款的奖励表彰。县级以上地方人民政府对基本农田建设、保护和管理作出显著贡献的单位和个人给予奖励和表彰。 -/
def farmlandCommendationEligible (unit individual significantFarmlandContribution : Bool) : Bool :=
  (unit || individual) && significantFarmlandContribution

theorem farmlandCommendationEligible_iff (unit individual significantFarmlandContribution : Bool) :
    farmlandCommendationEligible unit individual significantFarmlandContribution = true ↔
      (unit = true ∨ individual = true) ∧ significantFarmlandContribution = true := by
  simp [farmlandCommendationEligible]

example : farmlandCommendationEligible true false true = true := rfl
example : farmlandCommendationEligible false true false = false := rfl
```

</details>

### [江苏省大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第七条　省人民政府对国家大气环境质量标准和大气污染物排放标准中未作规定的项目，可以制定地方标准；对国家大气环境质量标准和大气污染物排放标准中已作规定的项目，可以根据本省实际情况制定严于国家标准的地方标准。地方大气环境质量标准和地方大气污染物排放标准应当报国务院生态环境主管部门备案。

[第 7 条 · 江苏省人民政府制定地方大气环境质量标准和大气污染物排放标准的条件及备案 · 查看 Lean 形式化](江苏省大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 江苏省人民政府制定地方大气环境质量标准和大气污染物排放标准的条件及备案。国家标准未规定的项目可制定地方标准；已有规定的项目须根据本省实际情况制定更严格的地方标准；地方标准须向国务院生态环境主管部门备案。 -/
def LocalStandardComplies
    (nationallyRegulated reflectsProvincialConditions stricter filed : Bool) : Prop :=
  (nationallyRegulated = false ∨
    (reflectsProvincialConditions = true ∧ stricter = true)) ∧ filed = true

theorem nationallyRegulatedItemRequiresStricterLocalStandard
    {nationallyRegulated reflectsProvincialConditions stricter filed : Bool}
    (hNational : nationallyRegulated = true)
    (h : LocalStandardComplies nationallyRegulated reflectsProvincialConditions stricter filed) :
    stricter = true := by
  rcases h.1 with hUnregulated | hLocal
  · rw [hNational] at hUnregulated
    contradiction
  · exact hLocal.2

example : LocalStandardComplies false false false true := by
  unfold LocalStandardComplies
  decide
example : ¬ LocalStandardComplies true true false true := by
  unfold LocalStandardComplies
  decide
```

</details>

> 第四十三条　设区的市、县（市）人民政府可以根据大气污染防治的需要和经济社会发展规划、城市规划，合理控制燃油机动车保有量，限制市区燃油摩托车的保有量。
> 采取控制燃油机动车保有量的措施，应当公开征求公众的意见，经同级人民代表大会常务委员会审议，并在实施三十日以前向社会公告。

[第 43 条 · 设区的市、县（市）人民政府实施燃油机动车保有量控制措施的程序 · 查看 Lean 形式化](江苏省大气污染防治条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设区的市、县（市）人民政府实施燃油机动车保有量控制措施的程序。采取控制措施须公开征求公众意见，经同级人大常委会审议，并至少提前三十日向社会公告。 -/
def VehicleControlProcedureComplies
    (publicConsulted standingCommitteeReviewed publiclyAnnounced : Bool)
    (daysOfNotice : Nat) : Prop :=
  publicConsulted = true ∧ standingCommitteeReviewed = true ∧
    publiclyAnnounced = true ∧ 30 ≤ daysOfNotice

theorem vehicleControlRequiresThirtyDayNotice
    {publicConsulted standingCommitteeReviewed publiclyAnnounced : Bool} {daysOfNotice : Nat}
    (h : VehicleControlProcedureComplies publicConsulted standingCommitteeReviewed
      publiclyAnnounced daysOfNotice) : 30 ≤ daysOfNotice :=
  h.2.2.2

example : VehicleControlProcedureComplies true true true 30 := by
  unfold VehicleControlProcedureComplies
  decide
example : ¬ VehicleControlProcedureComplies true true true 29 := by
  unfold VehicleControlProcedureComplies
  decide
```

</details>

### [江苏省太湖水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第九条　太湖流域的一切单位和个人，应当遵守本条例，并有权对污染和破坏水环境的行为进行检举、控告。
> 在太湖流域水污染防治工作中作出显著成绩的单位和个人，由县级以上地方人民政府或者有关部门给予表彰和奖励。

[第 9 条 · 显著贡献的表彰和奖励 · 查看 Lean 形式化](江苏省太湖水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 显著贡献的表彰和奖励。单位和个人在太湖流域水污染防治工作中作出显著成绩，由县级以上地方人民政府或者有关部门给予表彰和奖励。 -/
inductive AwardSubject where
  | organization
  | individual
  | other

def basinAwardEligible (subject : AwardSubject) (basinPrevention significant : Bool) : Bool :=
  match subject with
  | .organization | .individual => basinPrevention && significant
  | .other => false

theorem significantContributionQualifies (subject : AwardSubject) :
    basinAwardEligible subject true true = (match subject with
      | .organization | .individual => true
      | .other => false) := by
  cases subject <;> decide

example : basinAwardEligible .individual true true = true := by decide
example : basinAwardEligible .organization true false = false := by decide
```

</details>

> 第十五条　省生态环境主管部门应当会同水利部门科学规划、合理设定太湖流域水环境质量监测点位（断面），制定水环境和污染监控系统建设计划，在日供水一万吨以上水厂所在的饮用水水源地、主要出入湖河道和市、县（市、区）行政交界断面，设立水质自动监控系统，定期组织水质状况监测、评价，并报告省人民政府，通报有关地方人民政府和省有关部门。自动监控系统所需的建设、运行、维护经费，列入各级部门预算。

[第 15 条 · 自动监控系统经费的部门预算归属 · 查看 Lean 形式化](江苏省太湖水污染防治条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自动监控系统经费的部门预算归属。该系统所需的建设、运行和维护经费列入各级部门预算。 -/
inductive SystemExpense where
  | construction
  | operation
  | maintenance
  | other

def includeInDepartmentBudget (expense : SystemExpense) (requiredForSystem : Bool) : Bool :=
  match expense with
  | .construction | .operation | .maintenance => requiredForSystem
  | .other => false

theorem requiredOperatingCostsBudgeted :
    includeInDepartmentBudget .operation true = true := by decide

example : includeInDepartmentBudget .maintenance true = true := by decide
example : includeInDepartmentBudget .construction false = false := by decide
```

</details>

### [江苏省太湖风景名胜区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6)

索引公布日 2007-03-30，施行日 2007-06-01。

> 第十九条　在太湖风景名胜区内从事风景名胜区管理法律、行政法规禁止范围以外的建设活动，投资额在一千万元以上或者占地面积五千平方米以上的建设项目以及在核心景区建设的项目，经省管理机构审核后，依照有关法律、法规办理审批手续；其他建设项目经市、县管理机构审核后，依照有关法律、法规办理审批手续。市、县管理机构办理审核的建设项目应当报省管理机构备案。
> 前款规定建设项目的具体标准，因情况变化需要调整的，由省人民政府决定。

[第 19 条 · 太湖风景名胜区非禁止建设项目的审核分工 · 查看 Lean 形式化](江苏省太湖风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 太湖风景名胜区非禁止建设项目的审核分工。现行条文列明投资、用地或核心景区任一触发省管理机构审核，否则由市、县审核并报省备案。 -/
inductive TaihuConstructionRoute where
  | outsideRule
  | provincialReview
  | localReviewAndProvincialFiling
  deriving DecidableEq

def taihuConstructionReview (insideScenicArea permitted coreArea : Bool)
    (investmentYuan areaSquareMetres : Nat) : TaihuConstructionRoute :=
  if insideScenicArea && permitted then
    if coreArea || decide (10000000 ≤ investmentYuan) || decide (5000 ≤ areaSquareMetres) then
      .provincialReview
    else .localReviewAndProvincialFiling
  else .outsideRule

theorem core_project_requires_provincial_review (investmentYuan areaSquareMetres : Nat) :
    taihuConstructionReview true true true investmentYuan areaSquareMetres = .provincialReview := by
  simp [taihuConstructionReview]

example : taihuConstructionReview true true false 10000000 4999 = .provincialReview := by decide
example : taihuConstructionReview true true false 9999999 5000 = .provincialReview := by decide
example : taihuConstructionReview true true false 9999999 4999 = .localReviewAndProvincialFiling := by decide
example : taihuConstructionReview true false true 10000000 5000 = .outsideRule := by decide
```

</details>

> 第二十七条　在太湖风景名胜区内，已建博物馆、保管所或者辟为参观游览场所的国有文物保护单位，不得作为企业资产经营。对涉及不可移动文物的工程项目，应当依据文物保护法律、法规办理审批手续。
> 太湖风景名胜区内设立宗教活动场所，应当依照有关法律、法规办理审批手续。

[第 27 条 · 太湖风景名胜区国有文物保护单位的企业资产经营 · 查看 Lean 形式化](江苏省太湖风景名胜区条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 太湖风景名胜区国有文物保护单位的企业资产经营。景区内已建博物馆、保管所或者已辟为参观游览场所的国有文物保护单位，禁止作为企业资产经营。 -/
def prohibitedHeritageAssetOperation (insideScenicArea stateOwnedProtectedUnit museum
    repository openForVisiting : Bool) : Bool :=
  insideScenicArea && stateOwnedProtectedUnit && (museum || repository || openForVisiting)

theorem museum_triggers_asset_operation_ban (repository openForVisiting : Bool) :
    prohibitedHeritageAssetOperation true true true repository openForVisiting = true := by
  simp [prohibitedHeritageAssetOperation]

example : prohibitedHeritageAssetOperation true true false false true = true := by decide
example : prohibitedHeritageAssetOperation true false false false true = false := by decide
example : prohibitedHeritageAssetOperation true true false false false = false := by decide
```

</details>

### [江苏省奖励和保护见义勇为人员条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9)

索引公布日 2018-11-23，施行日 2019-01-01。

> 第二十一条　国家机关、企业事业单位、人民团体和其他社会组织按照规定可以对本系统、本单位的见义勇为人员给予除见义勇为称号以外的奖励。
> 工会、共青团、妇联等人民团体可以根据见义勇为人员的事迹，授予“五一劳动奖章”“青年五四奖章”“三八红旗手”等称号。

[第 21 条 · 系统或单位奖励 · 查看 Lean 形式化](江苏省奖励和保护见义勇为人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 系统或单位奖励。列明类型的单位依规定可奖励本系统或本单位人员，并排除见义勇为称号这一奖励类型 -/
inductive OrganizationAward where
  | braveryTitle | otherAward

def organizationAwardPermitted (sameSystem sameUnit followsRules : Bool)
    (award : OrganizationAward) : Bool :=
  (sameSystem || sameUnit) && followsRules && (match award with
    | .braveryTitle => false
    | .otherAward => true)

theorem own_organization_cannot_use_general_award_for_title
    (sameSystem sameUnit followsRules : Bool) :
    organizationAwardPermitted sameSystem sameUnit followsRules .braveryTitle = false := by
  simp [organizationAwardPermitted]

example : organizationAwardPermitted false true true .otherAward = true := rfl
example : organizationAwardPermitted false false true .otherAward = false := rfl
```

</details>

> 第三十五条　住房城乡建设部门应当按照有关规定帮助符合住房保障条件的见义勇为人员家庭解决住房困难，对符合住房保障条件的见义勇为人员家庭，优先配租、配售保障性住房；对见义勇为人员家庭符合城市棚户区、农村危房改造条件的，优先安置、安排。

[第 35 条 · 家庭住房保障 · 查看 Lean 形式化](江苏省奖励和保护见义勇为人员条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭住房保障。符合住房保障条件的家庭优先配租或配售，符合城市棚户区或农村危房改造条件的家庭优先安置或安排 -/
inductive HousingPriority where
  | allocation | renovation

def receivesHousingPriority (recognizedFamily housingEligible urbanEligible ruralEligible : Bool) :
    HousingPriority → Bool
  | .allocation => recognizedFamily && housingEligible
  | .renovation => recognizedFamily && (urbanEligible || ruralEligible)

theorem rural_renovation_qualifies_for_priority (housingEligible urbanEligible : Bool) :
    receivesHousingPriority true housingEligible urbanEligible true .renovation = true := by
  simp [receivesHousingPriority]

example : receivesHousingPriority true true false false .allocation = true := rfl
example : receivesHousingPriority true true false false .renovation = false := rfl
```

</details>

### [江苏省妇女权益保障条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597)

索引公布日 2025-07-30，施行日 2025-10-01。

> 第二十九条　教育、人力资源社会保障等有关部门和学校、用人单位应当执行国家有关规定，保障妇女在入学、升学、授予学位、派出留学、就业指导和服务等方面享有与男子平等的权利。
> 学校在录取学生时，除国家规定的特殊专业外，不得以性别为由拒绝录取女性或者提高对女性的录取标准。

[第 29 条 · 学校录取中的性别限制 · 查看 Lean 形式化](江苏省妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校录取中的性别限制。除国家规定的特殊专业外，学校不得以性别为由拒绝录取女性或者提高录取标准。 -/
def prohibitedAdmissionTreatment (nationalSpecialMajor sexBased refusal higherStandard : Bool) :
    Bool :=
  !nationalSpecialMajor && sexBased && (refusal || higherStandard)

theorem sexBasedHigherStandardProhibited (refusal : Bool) :
    prohibitedAdmissionTreatment false true refusal true = true := by
  cases refusal <;> decide

example : prohibitedAdmissionTreatment false true true false = true := by decide
example : prohibitedAdmissionTreatment true true true false = false := by decide
```

</details>

> 第四十四条　农村集体经济组织章程、村民自治章程、村规民约，农村集体经济组织成员大会、成员代表大会、村民委员会、村民会议、村民代表会议的决定以及其他涉及村民利益事项的决定，不得以妇女未婚、结婚、离婚、丧偶、户无男性等为由，侵害妇女在农村集体经济组织中的各项权益。
> 农村集体经济组织不得因妇女离婚、丧偶，取消其农村集体经济组织成员身份。妇女结婚，未取得其他农村集体经济组织成员身份的，原农村集体经济组织不得取消其成员身份。

[第 44 条 · 农村集体经济组织成员身份 · 查看 Lean 形式化](江苏省妇女权益保障条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村集体经济组织成员身份。对以离婚或丧偶为由取消成员身份，以及以结婚为由取消尚未取得其他组织成员身份的妇女成员身份，规定禁止。 -/
inductive MembershipCancellationGround where
  | divorce | widowhood | marriage | other

def cancellationProhibitedOnGround (ground : MembershipCancellationGround)
    (otherMembership : Bool) : Bool :=
  match ground with
  | .divorce | .widowhood => true
  | .marriage => !otherMembership
  | .other => false

theorem marriageWithoutOtherMembershipProtected :
    cancellationProhibitedOnGround .marriage false = true := by
  rfl

example : cancellationProhibitedOnGround .widowhood true = true := by decide
example : cancellationProhibitedOnGround .marriage true = false := by decide
```

</details>

### [江苏省学生体质健康促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a)

索引公布日 2025-11-27，施行日 2025-11-27。

> 第十条　学校应当根据国家和省有关规定，将体育课和课外体育活动列入学校的教学计划，不得削减或者挤占体育课时。
> 体育课和课外体育活动应当加强学生身体素质和体能练习，并以室外活动为主。

[第 10 条 · 学校体育教学计划和课时 · 查看 Lean 形式化](江苏省学生体质健康促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校体育教学计划和课时。学校须将体育课及课外体育活动纳入教学计划，且不得削减或挤占体育课时。 -/
def followsPlanAndHoursRule (classesPlanned extracurricularPlanned reducedHours displacedHours : Bool) : Bool :=
  classesPlanned && extracurricularPlanned && !reducedHours && !displacedHours

theorem plannedClassesStillProtected (reduced : Bool) :
    followsPlanAndHoursRule true true reduced true = false := by
  simp [followsPlanAndHoursRule]

example : followsPlanAndHoursRule true true false false = true := by decide
example : followsPlanAndHoursRule true false false false = false := by decide
example : followsPlanAndHoursRule true true true false = false := by decide
```

</details>

> 第三十七条　共青团、妇联、工会应当协助政府及其有关部门做好学生体质健康促进工作。
> 青少年活动中心、少年宫、妇女儿童中心等机构，应当把开展青少年体育活动作为重要内容。

[第 37 条 · 群团组织协助及活动机构职责 · 查看 Lean 形式化](江苏省学生体质健康促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 群团组织协助及活动机构职责。共青团、妇联、工会承担协助职责，青少年活动中心、少年宫、妇女儿童中心等机构应将青少年体育活动作为重要内容。 -/
def meetsParticipationDuties (massOrganization activityInstitution assists prioritizesSports : Bool) : Bool :=
  (!massOrganization || assists) && (!activityInstitution || prioritizesSports)

theorem bothRolesRequireBothDuties (assists prioritizes : Bool) :
    meetsParticipationDuties true true assists prioritizes = (assists && prioritizes) := by
  simp [meetsParticipationDuties]

example : meetsParticipationDuties false true false true = true := by decide
example : meetsParticipationDuties false true true false = false := by decide
example : meetsParticipationDuties true false false true = false := by decide
```

</details>

### [江苏省安全生产条例](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8)

索引公布日 2023-03-30，施行日 2023-07-01。

> 第九条　工会依法对安全生产工作进行监督，参与生产安全事故调查，提出保障安全生产的建议，维护职工在安全生产方面的合法权益。
> 生产经营单位的工会依法组织职工参加本单位安全生产工作的民主管理和民主监督，生产经营单位制定或者修改安全生产规章制度、作出有关安全生产的决定，应当听取工会的意见。未组建工会的生产经营单位，由职工和其他从业人员的代表参与本单位安全生产工作的民主管理和民主监督。

[第 9 条 · 工会意见与职工参与 · 查看 Lean 形式化](江苏省安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会意见与职工参与。制定、修改相关规章制度或者作出相关决定时应听取工会意见。未组建工会时，由职工和其他从业人员的代表参与民主管理和民主监督。 -/
def mustHearUnion (hasUnion makesRule revisesRule makesDecision : Bool) : Bool :=
  hasUnion && (makesRule || revisesRule || makesDecision)

def representativesParticipate (hasUnion : Bool) : Bool :=
  !hasUnion

theorem unionOpinionTriggers (hasUnion makesRule revisesRule makesDecision : Bool) :
    mustHearUnion hasUnion makesRule revisesRule makesDecision = true ↔
      hasUnion = true ∧ (makesRule = true ∨ revisesRule = true ∨ makesDecision = true) := by
  cases hasUnion <;> cases makesRule <;> cases revisesRule <;> cases makesDecision <;> decide

example : mustHearUnion true false true false = true := by decide
example : mustHearUnion false true false false = false ∧ representativesParticipate false = true := by decide
```

</details>

> 第五十八条　人民检察院在履行职责中发现负有安全生产监督管理职责的部门违法行使职权或者未依法履行职责，致使国家利益或者社会公共利益受到侵害的，应当提出检察建议，督促其依法履行职责；拒不履行职责的，人民检察院依法向人民法院提起行政公益诉讼。

[第 58 条 · 检察建议与行政公益诉讼 · 查看 Lean 形式化](江苏省安全生产条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检察建议与行政公益诉讼。履职中发现监管部门违法行权或未依法履职并致规定利益受损时应提出检察建议；拒不履职的，依法提起行政公益诉讼。 -/
def recommendationRequired (foundInDuties unlawfulExercise failureToPerform injuryFromConduct : Bool) : Bool :=
  foundInDuties && (unlawfulExercise || failureToPerform) && injuryFromConduct

def publicInterestSuitRequired
    (foundInDuties unlawfulExercise failureToPerform injuryFromConduct refusesAfterRecommendation : Bool) : Bool :=
  recommendationRequired foundInDuties unlawfulExercise failureToPerform injuryFromConduct &&
    refusesAfterRecommendation

theorem publicInterestSuitRequiresRefusal
    (foundInDuties unlawfulExercise failureToPerform injuryFromConduct refusesAfterRecommendation : Bool) :
    publicInterestSuitRequired foundInDuties unlawfulExercise failureToPerform injuryFromConduct refusesAfterRecommendation = true ↔
      recommendationRequired foundInDuties unlawfulExercise failureToPerform injuryFromConduct = true ∧
        refusesAfterRecommendation = true := by
  unfold publicInterestSuitRequired
  simp

example : publicInterestSuitRequired true false true true true = true := by decide
example : recommendationRequired true true false true = true ∧
    publicInterestSuitRequired true true false true false = false := by decide
```

</details>

### [江苏省宗教事务条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796)

索引公布日 2019-11-29，施行日 2020-03-01。

> 第二十五条　风景名胜区等旅游景区内有宗教活动场所的，景区管理机构或者经营者应当为宗教活动场所开展正常宗教活动提供便利条件，并按照国家有关规定对下列人员免收门票：
> （一）该宗教活动场所的宗教教职人员和工作人员；
> （二）信仰该宗教活动场所所属宗教的非本场所宗教教职人员；
> （三）信仰该宗教活动场所所属宗教，举行过入教仪式并持有效证件的信教公民。

[第 25 条 · 内设宗教活动场所的旅游景区门票 · 查看 Lean 形式化](江苏省宗教事务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 内设宗教活动场所的旅游景区门票。按国家有关规定，免票人员包括本场所教职人员和工作人员、信仰相同宗教的非本场所教职人员，以及信仰相同宗教且举行过入教仪式并持有效证件的信教公民。 -/
def exemptFromAdmission (scenicSiteHasVenue ownClergy ownStaff : Bool)
    (sameFaith outsideClergy believingCitizen initiated validDocument : Bool) : Bool :=
  scenicSiteHasVenue &&
    (ownClergy || ownStaff ||
      (sameFaith && (outsideClergy || (believingCitizen && initiated && validDocument))))

theorem admission_third_category_requires_document :
    exemptFromAdmission true false false true false true true false = false := rfl

example : exemptFromAdmission true false true false false false false false = true := rfl
example : exemptFromAdmission true false false true true false false false = true := rfl
example : exemptFromAdmission true false false true false true true true = true := rfl
example : exemptFromAdmission true false false true false true false true = false := rfl
```

</details>

> 第四十五条　宗教团体、宗教院校、宗教活动场所应当按照银行结算账户管理规定，向银行业金融机构申请开立单位银行结算账户。各项收入应当存入本单位银行结算账户，禁止存入其他组织和个人的账户。
> 经批准筹备设立、尚未登记的宗教活动场所，可以向银行业金融机构申请开立临时存款账户。

[第 45 条 · 宗教活动场所申请临时存款账户 · 查看 Lean 形式化](江苏省宗教事务条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宗教活动场所申请临时存款账户。经批准筹备设立而尚未登记的宗教活动场所，可以向银行业金融机构申请开立临时存款账户。 -/
def mayApplyForTemporaryAccount (religiousVenue approvedPreparation registered : Bool) :
    Bool :=
  religiousVenue && approvedPreparation && !registered

theorem registered_venue_outside_temporary_account_rule (venue approved : Bool) :
    mayApplyForTemporaryAccount venue approved true = false := by
  cases venue <;> cases approved <;> rfl

example : mayApplyForTemporaryAccount true true false = true := rfl
example : mayApplyForTemporaryAccount true false false = false := rfl
example : mayApplyForTemporaryAccount true true true = false := rfl
```

</details>

### [江苏省实施《中华人民共和国义务教育法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc)

索引公布日 2019-03-29，施行日 2019-05-01。

> 第十一条　流动人口的适龄子女在居住地接受义务教育的，由其父母或者其他监护人按照居住地县级教育行政部门的规定申请就读，居住地县级教育行政部门应当统筹解决。
> 前款所称流动人口，是指离开户籍所在地的县 (市、区)，以工作、生活为目的的人员，不包括在设区的市的行政区域内区与区之间异地居住的人员。

[第 11 条 · 流动人口适龄子女在居住地申请义务教育 · 查看 Lean 形式化](江苏省实施《中华人民共和国义务教育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流动人口适龄子女在居住地申请义务教育。判断是否离开户籍地县级行政区域，是否以工作或生活为目的，并排除同一设区市内区与区之间的异地居住。申请由监护人按居住地规定提出。 -/
def residenceCoordinationRequired
    (leftHomeCounty workOrLiving sameCityInterdistrict schoolAge guardianAppliedInOrder : Bool) : Bool :=
  leftHomeCounty && workOrLiving && !sameCityInterdistrict && schoolAge &&
    guardianAppliedInOrder

theorem within_city_district_move_excluded
    (leftHomeCounty workOrLiving schoolAge guardianAppliedInOrder : Bool) :
    residenceCoordinationRequired leftHomeCounty workOrLiving true schoolAge
      guardianAppliedInOrder = false := by
  simp [residenceCoordinationRequired]

example : residenceCoordinationRequired true true false true true = true := rfl
example : residenceCoordinationRequired true true true true true = false := rfl
```

</details>

> 第四十一条　省人民政府制定不低于国家标准的学生人均公用经费基准定额标准和校舍维修改造经费基准定额标准。学生人均公用经费和校舍维修改造经费定额，由设区的市、县（市、区）人民政府财政部门会同同级教育行政部门根据国家和省规定的标准确定。
> 特殊教育学校（班）的学生人均公用经费标准应当高于普通学校学生人均公用经费标准。

[第 41 条 · 省级经费基准及特殊教育公用经费标准 · 查看 Lean 形式化](江苏省实施《中华人民共和国义务教育法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省级经费基准及特殊教育公用经费标准。两项省级基准均不得低于相应国家标准，特殊教育学校或班的人均公用经费标准须严格高于普通学校。 -/
def fundingStandardsMeetArticle (nationalStudent provincialStudent nationalBuilding
    provincialBuilding regularStudent specialStudent : Nat) : Bool :=
  decide (nationalStudent ≤ provincialStudent) &&
    decide (nationalBuilding ≤ provincialBuilding) && decide (regularStudent < specialStudent)

theorem equal_special_and_regular_standards_insufficient
    (nationalStudent provincialStudent nationalBuilding provincialBuilding regularStudent : Nat) :
    fundingStandardsMeetArticle nationalStudent provincialStudent nationalBuilding
      provincialBuilding regularStudent regularStudent = false := by
  simp [fundingStandardsMeetArticle]

example : fundingStandardsMeetArticle 10 10 20 20 10 11 = true := rfl
example : fundingStandardsMeetArticle 10 10 20 20 10 10 = false := rfl
example : fundingStandardsMeetArticle 10 10 20 19 10 11 = false := rfl
```

</details>

### [江苏省实施《中华人民共和国人民防空法》办法](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第二十九条　人民防空经费是进行人民防空战备建设的专项经费，由国家和社会共同负担，人防主管部门统筹管理，接受上级政府人防主管部门和同级审计、财政、市场监督管理等部门的监督。
> 县级以上地方人民政府负担的人民防空建设经费，应当列入同级财政预算，主要用于指挥工程、通信设施建设与管理和重大演习保障等。
> 社会负担的人民防空经费包括：
> （一）结合城市新建民用建筑修建防空地下室的经费或者易地建设费；
> （二）维护本单位人民防空工程的经费；
> （三）国家和省人民政府规定应当由社会负担的其他人民防空经费。

[第 29 条 · 地方政府负担的经费列入财政预算 · 查看 Lean 形式化](江苏省实施《中华人民共和国人民防空法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府负担的经费列入财政预算。仅建模县级以上地方政府所负担份额的预算归属 -/
inductive LocalBudgetLevel where
  | township | county | municipal | provincial

def sameLevelBudgetDue (level : LocalBudgetLevel) (fundedByLocalGovernment : Bool) : Bool :=
  match level with
  | .township => false
  | .county | .municipal | .provincial => fundedByLocalGovernment

theorem local_share_budget (funded : Bool) :
    sameLevelBudgetDue .county funded = funded ∧
    sameLevelBudgetDue .municipal funded = funded ∧
    sameLevelBudgetDue .provincial funded = funded := by
  cases funded <;> decide

example : sameLevelBudgetDue .county true = true := by decide
example : sameLevelBudgetDue .county false = false := by decide
example : sameLevelBudgetDue .township true = false := by decide
```

</details>

> 第三十一条　人防主管部门负责人民防空国有资产的专业管理，接受上级人防部门的监督。其中经同级人民政府授权，用于经营的人民防空国有资产还应当接受同级国有资产管理机构的监督。

[第 31 条 · 经营性国有资产的追加监督 · 查看 Lean 形式化](江苏省实施《中华人民共和国人民防空法》办法.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营性国有资产的追加监督。对经同级政府授权且用于经营的资产叠加同级国资管理机构监督 -/
inductive AssetSupervisor where
  | higherCompetentDepartment | peerStateAssetAgency

def assetOversight (peerGovernmentAuthorized usedForBusiness : Bool) : AssetSupervisor → Bool
  | .higherCompetentDepartment => true
  | .peerStateAssetAgency => peerGovernmentAuthorized && usedForBusiness

theorem asset_oversight_requirements (authorized business : Bool) :
    assetOversight authorized business .higherCompetentDepartment = true ∧
    (assetOversight authorized business .peerStateAssetAgency = true ↔
      authorized = true ∧ business = true) := by
  cases authorized <;> cases business <;> decide

example : assetOversight true true .peerStateAssetAgency = true := by decide
example : assetOversight false true .peerStateAssetAgency = false := by decide
```

</details>

### [江苏省实施《中华人民共和国传染病防治法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3)

索引公布日 1997-07-31。

> 第三十六条　传染病管理监督员、传染病管理检查员因工作调动或者其他原因停聘、解聘，其有关证件必须交回原发证机关，有关传染病防治监督管理材料、档案全部交回所在单位或者移交接任者。

[第 36 条 · 停聘或解聘后的证件交回和档案移交 · 查看 Lean 形式化](江苏省实施《中华人民共和国传染病防治法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停聘或解聘后的证件交回和档案移交。以是否停聘、解聘为触发条件。证件须交回原发证机关，材料档案须全部交回所在单位或者移交接任者。 -/
def separationHandoverComplies (appointmentSuspended appointmentEnded
    credentialReturnedToIssuer allFilesReturnedToUnit allFilesHandedToSuccessor : Bool) : Bool :=
  !(appointmentSuspended || appointmentEnded) ||
    (credentialReturnedToIssuer && (allFilesReturnedToUnit || allFilesHandedToSuccessor))

theorem separationRequiresCredentialReturn (returnedToUnit handedToSuccessor : Bool) :
    separationHandoverComplies true false false returnedToUnit handedToSuccessor = false := by
  rfl

example : separationHandoverComplies false true true false true = true := by decide
example : separationHandoverComplies true false true false false = false := by decide
```

</details>

> 第四十二条　经营、销售境外旧服装的，由县级以上政府工商行政管理部门没收旧服装和违法所得，可并处旧服装等值百分之二十的罚款，责令停业整顿或者吊销营业执照。没收的旧服装应当集中销毁。

[第 42 条 · 经营或销售境外旧服装所涉拟并处罚款金额 · 查看 Lean 形式化](江苏省实施《中华人民共和国传染病防治法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营或销售境外旧服装所涉拟并处罚款金额。以旧服装总价值为计价基础，拟并处罚款时金额为该价值的百分之二十。使用非负有理数的自然数分子表示金额，分母固定为五。 -/
def matchesAdditionalFine (operates sells : Bool) (clothingValue fineFifths : Nat) : Prop :=
  (operates = true ∨ sells = true) ∧ fineFifths = clothingValue

theorem additionalFineIsOneFifthOfValue (operates sells : Bool)
    (clothingValue fineFifths : Nat)
    (eligibility : matchesAdditionalFine operates sells clothingValue fineFifths) :
    fineFifths = clothingValue :=
  eligibility.2

example : matchesAdditionalFine false true 103 103 := by
  unfold matchesAdditionalFine
  decide
example : ¬ matchesAdditionalFine true false 103 100 := by
  unfold matchesAdditionalFine
  decide
```

</details>

### [江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19)

索引公布日 2026-01-20，施行日 2026-01-20。

> 第九条　代表按照人民代表大会会议日程，参加大会全体会议、代表团全体会议、小组会议，审议列入会议议程的各项议案、报告和其他议题。
> 代表可以被推选或者受邀请列席主席团会议、专门委员会会议，发表意见。
> 代表要求在大会全体会议上发言的，应当在会前向大会秘书处报名，由大会执行主席安排发言。在大会全体会议上临时要求发言的，经大会执行主席同意始得发言。
> 代表应当围绕会议议题发表意见，遵守议事规则。

[第 9 条 · 大会全体会议发言程序 · 查看 Lean 形式化](江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大会全体会议发言程序。会前提出发言要求的须向大会秘书处报名并由执行主席安排，会上临时提出的须经执行主席同意。 -/
def PlenarySpeakingProcedure
    (registeredBeforeMeeting chairScheduled requestedDuringMeeting chairConsented : Prop) : Prop :=
  (registeredBeforeMeeting ∧ chairScheduled) ∨ (requestedDuringMeeting ∧ chairConsented)

theorem withoutConsentNeedsAdvanceRegistration
    {registeredBeforeMeeting chairScheduled requestedDuringMeeting chairConsented : Prop}
    (h : PlenarySpeakingProcedure registeredBeforeMeeting chairScheduled requestedDuringMeeting chairConsented)
    (noConsent : ¬ chairConsented) : registeredBeforeMeeting ∧ chairScheduled :=
  h.resolve_right (fun temporary => noConsent temporary.2)

example : PlenarySpeakingProcedure False False True True := by
  unfold PlenarySpeakingProcedure
  decide

example : ¬ PlenarySpeakingProcedure True False True False := by
  unfold PlenarySpeakingProcedure
  decide
```

</details>

> 第二十五条　省、设区的市人民代表大会代表开展闭会期间的活动，一般在原选举单位的行政区域内进行；根据履职需要和本级人民代表大会常务委员会的安排，也可以在本行政区域内跨原选举单位进行视察、开展专题调研活动。

[第 25 条 · 省和设区的市人大代表跨原选举单位活动 · 查看 Lean 形式化](江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省和设区的市人大代表跨原选举单位活动。闭会期间跨原选举单位进行视察或专题调研须有履职需要、本级常委会安排，并在本行政区域内进行。 -/
def CrossElectoralUnitActivity
    (insideJurisdiction dutyNeed arranged inspection targetedResearch : Prop) : Prop :=
  insideJurisdiction ∧ dutyNeed ∧ arranged ∧ (inspection ∨ targetedResearch)

theorem crossElectoralUnitNeedsDutyAndArrangement
    {insideJurisdiction dutyNeed arranged inspection targetedResearch : Prop}
    (h : CrossElectoralUnitActivity insideJurisdiction dutyNeed arranged inspection targetedResearch) :
    dutyNeed ∧ arranged :=
  ⟨h.2.1, h.2.2.1⟩

example : CrossElectoralUnitActivity True True True False True := by
  unfold CrossElectoralUnitActivity
  decide

example : ¬ CrossElectoralUnitActivity True True False True False := by
  unfold CrossElectoralUnitActivity
  decide
```

</details>

### [江苏省实施《中华人民共和国农业技术推广法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca)

索引公布日 2017-01-18，施行日 2017-05-01。

> 第十三条　地方各级国家农业技术推广机构的专业技术人员应当具有相应的专业技术水平，符合岗位职责要求。
> 除国家另有规定外，地方各级国家农业技术推广机构新聘用人员应当面向社会公开招聘。招聘的专业技术人员应当具有有关专业大专以上学历。

[第 13 条 · 推广机构公开招聘及学历条件 · 查看 Lean 形式化](江苏省实施《中华人民共和国农业技术推广法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 推广机构公开招聘及学历条件。地方各级国家农业技术推广机构新聘人员，除国家另有规定外应公开招聘；招聘的专业技术人员须具有有关专业大专以上学历。 -/
def recruitmentRequirementsMet
    (nationalException publicRecruitment professionalRole relevantCollegeDegree : Bool) : Bool :=
  (nationalException || publicRecruitment) && (!professionalRole || relevantCollegeDegree)

theorem recruitmentExceptionRetainsEducation (publicRecruitment relevantCollegeDegree : Bool) :
    recruitmentRequirementsMet true publicRecruitment true relevantCollegeDegree =
      relevantCollegeDegree := rfl

example : recruitmentRequirementsMet false true true true = true := rfl
example : recruitmentRequirementsMet false false true true = false := rfl
example : recruitmentRequirementsMet true false true false = false := rfl
```

</details>

> 第二十九条　地方各级人民政府应当按照下列途径筹集农业技术推广专项资金，实行专款专用：
> （一）财政拨款；
> （二）农业发展基金中提取一定比例的资金；
> （三）各类组织提供的贷款、捐赠等。
> 省级财政对重大农业技术推广给予补助。

[第 29 条 · 专项资金筹集渠道与专款专用 · 查看 Lean 形式化](江苏省实施《中华人民共和国农业技术推广法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项资金筹集渠道与专款专用。财政拨款、农业发展基金按比例提取、各类组织贷款或捐赠等为列明的筹资途径，资金实行专款专用。 -/
inductive FundingChannel where
  | budgetAppropriation
  | agriculturalFundShare
  | organizationalFinancing
  | other

def listedChannelWithDedicatedUse (channel : FundingChannel) (dedicatedUse : Bool) : Bool :=
  match channel with
  | .budgetAppropriation | .agriculturalFundShare | .organizationalFinancing => dedicatedUse
  | .other => false

theorem diversionFailsDedicatedUse (channel : FundingChannel) :
    listedChannelWithDedicatedUse channel false = false := by
  cases channel <;> rfl

example : listedChannelWithDedicatedUse .budgetAppropriation true = true := rfl
example : listedChannelWithDedicatedUse .agriculturalFundShare false = false := rfl
```

</details>

### [江苏省实施《中华人民共和国反不正当竞争法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b)

索引公布日 2012-01-12。

> 第六条　经营者不得擅自使用他人的企业名称或者姓名以及代表他人的企业名称或者姓名的文字、图形、代号，引人误认为是他人的商品。

[第 6 条 · 经营者擅用他人名称、姓名或其标识 · 查看 Lean 形式化](江苏省实施《中华人民共和国反不正当竞争法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者擅用他人名称、姓名或其标识。禁止擅用他人企业名称或姓名及其代表性文字、图形或代号，引人误认商品来源。 -/
def ProhibitedIdentifierUse
    (operator usedOthersNameOrIdentifier authorized misidentifiedGoods : Bool) : Prop :=
  operator = true ∧ usedOthersNameOrIdentifier = true ∧
    authorized = false ∧ misidentifiedGoods = true

theorem authorizedIdentifierUse (operator used misidentified : Bool) :
    ¬ ProhibitedIdentifierUse operator used true misidentified := by
  simp [ProhibitedIdentifierUse]

example : ProhibitedIdentifierUse true true false true := by
  simp [ProhibitedIdentifierUse]

example : ¬ ProhibitedIdentifierUse true true false false := by
  simp [ProhibitedIdentifierUse]
```

</details>

> 第十三条　经营者不得片面就商品的质量、性能、价格、交易条件等与其他经营者的同类商品作对比宣传，以损害竞争对手的商业信誉、商品声誉。

[第 13 条 · 同类商品的片面对比宣传 · 查看 Lean 形式化](江苏省实施《中华人民共和国反不正当竞争法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同类商品的片面对比宣传。经营者不得通过片面对比宣传损害竞争对手的商业信誉或商品声誉。 -/
def ProhibitedComparison
    (operator comparedSameKindInAdvertising oneSided
      businessReputationHarmed productReputationHarmed : Bool) : Prop :=
  operator = true ∧ comparedSameKindInAdvertising = true ∧ oneSided = true ∧
    (businessReputationHarmed = true ∨ productReputationHarmed = true)

theorem oneSidedComparisonHarm_iff (businessHarm productHarm : Bool) :
    ProhibitedComparison true true true businessHarm productHarm ↔
      (businessHarm || productHarm) = true := by
  cases businessHarm <;> cases productHarm <;> simp [ProhibitedComparison]

example : ProhibitedComparison true true true false true := by
  simp [ProhibitedComparison]

example : ¬ ProhibitedComparison true true false true true := by
  simp [ProhibitedComparison]
```

</details>

### [江苏省实施《中华人民共和国国家通用语言文字法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d)

索引公布日 2006-01-12，施行日 2006-03-01。

> 第十二条　提倡公共服务行业从业人员使用普通话。其中以普通话为工作语言的直接面向公众服务的从事播音、解说、话务、导游等特定工作的人员应当达到普通话二级水平。
> 国家行业主管部门对有关公共服务行业从业人员普通话等级标准有规定的，从其规定。

[第 12 条 · 第十二条第二、三句 · 查看 Lean 形式化](江苏省实施《中华人民共和国国家通用语言文字法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条第二、三句。以普通话为工作语言、直接面向公众服务并从事条文所列等特定工作的公共服务人员应达到二级。国家行业主管部门有等级标准时，适用其规定 -/
inductive PutonghuaStandard where
  | levelTwo
  | nationalIndustryStandard
  deriving DecidableEq

def requiredPublicServicePutonghuaStandard (publicServiceEmployee putonghuaWorkingLanguage
    servesPublicDirectly specifiedWork nationalStandardApplies : Bool) :
    Option PutonghuaStandard :=
  if publicServiceEmployee && nationalStandardApplies then some .nationalIndustryStandard
  else if publicServiceEmployee && putonghuaWorkingLanguage && servesPublicDirectly && specifiedWork
    then some .levelTwo
  else none

theorem nationalIndustryStandardTakesPrecedence (workLang servesPublic specifiedWork : Bool) :
    requiredPublicServicePutonghuaStandard true workLang servesPublic specifiedWork true =
      some .nationalIndustryStandard := rfl

example : requiredPublicServicePutonghuaStandard true true true true false =
    some .levelTwo := by decide
example : requiredPublicServicePutonghuaStandard true true false true false = none := by decide
```

</details>

> 第二十二条　县级以上地方语言文字工作部门和其他有关部门及其工作人员滥用职权或者不履行监督管理职责的，由所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予行政处分。

[第 22 条 · 第二十二条 · 查看 Lean 形式化](江苏省实施《中华人民共和国国家通用语言文字法》办法.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条。县级以上地方语言文字工作部门或其他有关部门及其工作人员滥用职权或不履行监督管理职责时，所在单位或上级主管部门对直接负责的主管人员和其他直接责任人员给予行政处分 -/
def mustImposeLanguageAdministrationDiscipline (coveredDepartmentOrStaff abuseOfPower
    failureToSupervise directlyResponsible : Bool) : Bool :=
  coveredDepartmentOrStaff && (abuseOfPower || failureToSupervise) && directlyResponsible

theorem disciplineTriggeredByFailureToSupervise (abuseOfPower : Bool) :
    mustImposeLanguageAdministrationDiscipline true abuseOfPower true true = true := by
  cases abuseOfPower <;> decide

example : mustImposeLanguageAdministrationDiscipline true true false true = true := by decide
example : mustImposeLanguageAdministrationDiscipline true true true false = false := by decide
example : mustImposeLanguageAdministrationDiscipline true false false true = false := by decide
```

</details>

### [江苏省实施《中华人民共和国工会法》办法](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第十一条　工会委员会由会员大会或者会员代表大会民主选举产生。企业法定代表人、主要行政负责人、合伙人以及他们的近亲属不得作为本企业工会委员会成员的人选，分管劳动、工资、人事的企业负责人不宜兼任工会主席、副主席。
> 工会主席、副主席实行任期制，可以连选连任。上级工会可以推荐基层工会主席候选人。

[第 11 条 · 本企业工会委员会人选资格限制 · 查看 Lean 形式化](江苏省实施《中华人民共和国工会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本企业工会委员会人选资格限制。企业法定代表人、主要行政负责人、合伙人以及他们的近亲属不得作为本企业工会委员会成员人选。 -/
def barredFromEnterpriseUnionCommittee (legalRepresentative chiefAdministrator partner closeRelativeOfAny : Bool) : Bool :=
  legalRepresentative || chiefAdministrator || partner || closeRelativeOfAny

theorem candidateExclusionApplies (legalRepresentative chiefAdministrator partner closeRelativeOfAny : Bool) :
    barredFromEnterpriseUnionCommittee legalRepresentative chiefAdministrator partner closeRelativeOfAny = true ↔
      legalRepresentative = true ∨ chiefAdministrator = true ∨ partner = true ∨ closeRelativeOfAny = true := by
  cases legalRepresentative <;> cases chiefAdministrator <;> cases partner <;>
    cases closeRelativeOfAny <;> decide

example : barredFromEnterpriseUnionCommittee false false false true = true := by decide
example : barredFromEnterpriseUnionCommittee false false false false = false := by decide
```

</details>

> 第三十二条　用人单位少拨缴或者拖延拨缴工会经费的，基层工会或者上级工会应当及时催缴，经催缴无效的，从欠缴之日起按照国家有关规定加收滞纳金。

[第 32 条 · 工会经费催缴和滞纳金 · 查看 Lean 形式化](江苏省实施《中华人民共和国工会法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工会经费催缴和滞纳金。用人单位少拨缴或拖延拨缴工会经费时，基层工会或上级工会应及时催缴。催缴无效的，按国家规定从欠缴之日起加收滞纳金。 -/
def unionDuesCollectionRequired (underpaid delayed : Bool) : Bool :=
  underpaid || delayed

def unionDuesLateFeeApplies (underpaid delayed collectionFailed : Bool) : Bool :=
  unionDuesCollectionRequired underpaid delayed && collectionFailed

theorem lateFeeRequiresFailedCollection (underpaid delayed collectionFailed : Bool) :
    unionDuesLateFeeApplies underpaid delayed collectionFailed = true ↔
      (underpaid = true ∨ delayed = true) ∧ collectionFailed = true := by
  cases underpaid <;> cases delayed <;> cases collectionFailed <;> decide

example : unionDuesLateFeeApplies false true true = true := by decide
example : unionDuesLateFeeApplies true false false = false := by decide
```

</details>

### [江苏省实施《中华人民共和国归侨侨眷权益保护法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3)

索引公布日 2002-12-19。

> 第四条　归侨、侨眷的身份，由户籍所在地县级或者县级以上人民政府侨务部门审核认定。必要时，可以由我国驻外国的代表机关、领事机关或者归国华侨联合会提供协助。
> 华侨、归侨死亡后，其国内眷属依法确认的侨眷身份不变。
> 同华侨、归侨有五年以上扶养关系的其他亲属，在申请认定侨眷身份时仍保持扶养关系的，其侨眷身份，经公证机关出具扶养公证后审核认定。

[第 4 条 · 其他亲属依据扶养关系申请侨眷身份认定 · 查看 Lean 形式化](江苏省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他亲属依据扶养关系申请侨眷身份认定。与华侨或归侨有五年以上扶养关系、申请时仍保持该关系且取得扶养公证的其他亲属，可依本款进入审核认定。 -/
def kinshipSupportReview (years : Nat) (stillSupported notarized : Bool) : Prop :=
  5 ≤ years ∧ stillSupported = true ∧ notarized = true

theorem kinshipReviewRequiresContinuingNotarizedSupport (years : Nat)
    (stillSupported notarized : Bool)
    (h : kinshipSupportReview years stillSupported notarized) :
    notarized = true ∧ stillSupported = true ∧ 5 ≤ years :=
  ⟨h.2.2, h.2.1, h.1⟩

example : kinshipSupportReview 5 true true := by
  unfold kinshipSupportReview
  decide
example : ¬ kinshipSupportReview 4 true true := by
  unfold kinshipSupportReview
  decide
example : ¬ kinshipSupportReview 8 false true := by
  unfold kinshipSupportReview
  decide
```

</details>

> 第十二条　归侨、侨眷职工依照本省规定享受住房租金补贴和住房补贴。用人单位应当在同等条件下优先帮助归侨、侨眷职工解决住房困难。
> 归侨、侨眷职工出境定居，原在本省购买的房产权属不变；在职期间个人账户的住房公积金和未领取的住房补贴本息余额，应当准予一次性提取；租住公有住房的，其配偶及直系亲属凡同住一年以上者，可以继续承租，并在实行房改出售时，按照当地房改政策购买。

[第 12 条 · 出境定居的归侨、侨眷职工家庭续租公有住房 · 查看 Lean 形式化](江苏省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出境定居的归侨、侨眷职工家庭续租公有住房。职工租住公有住房并出境定居时，与其同住一年以上的配偶或直系亲属可以继续承租。 -/
inductive HouseholdRelation where
  | spouse
  | directRelative
  | otherRelative

def canContinuePublicTenancy (publicRental settledAbroad : Bool) (cohabitationMonths : Nat)
    (relation : HouseholdRelation) : Prop :=
  publicRental = true ∧ settledAbroad = true ∧ 12 ≤ cohabitationMonths ∧
    match relation with
    | .spouse | .directRelative => True
    | .otherRelative => False

theorem continuedTenancyRequiresQualifyingRelative (publicRental settledAbroad : Bool)
    (cohabitationMonths : Nat) (relation : HouseholdRelation)
    (h : canContinuePublicTenancy publicRental settledAbroad cohabitationMonths relation) :
    publicRental = true ∧ settledAbroad = true ∧ 12 ≤ cohabitationMonths ∧
      (relation = .spouse ∨ relation = .directRelative) := by
  refine ⟨h.1, h.2.1, h.2.2.1, ?_⟩
  cases relation
  · exact Or.inl rfl
  · exact Or.inr rfl
  · exact False.elim h.2.2.2

example : canContinuePublicTenancy true true 12 .spouse := by
  unfold canContinuePublicTenancy
  decide
example : ¬ canContinuePublicTenancy true true 11 .directRelative := by
  unfold canContinuePublicTenancy
  decide
example : ¬ canContinuePublicTenancy true true 24 .otherRelative := by
  unfold canContinuePublicTenancy
  decide
```

</details>

### [江苏省实施《中华人民共和国教师法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7)

国家库快照版本 4028abcc612777930161283b59da7ac7。

> 第二十条　为了保证教师有一定时间总结教学经验，开展学术交流和研究，中小学特级教师和有条件的高等学校教学任务较重的副教授以上的教师，实行学术休假制度。

[第 20 条 · 学术休假适用范围 · 查看 Lean 形式化](江苏省实施《中华人民共和国教师法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学术休假适用范围。特级中小学教师适用，高校教师须同时满足学校具备条件、教学任务较重及副教授以上。 -/
def academicLeaveApplies
    (schoolSpecialGrade eligibleUniversity heavyTeaching associateProfessorOrHigher : Bool) : Bool :=
  schoolSpecialGrade || (eligibleUniversity && heavyTeaching && associateProfessorOrHigher)

theorem higherEducationLeaveConditions (eligible heavy rank : Bool) :
    academicLeaveApplies false eligible heavy rank = true ↔
      eligible = true ∧ heavy = true ∧ rank = true := by
  simp [academicLeaveApplies, Bool.and_eq_true, and_assoc]

example : academicLeaveApplies false true true true = true := by decide
example : academicLeaveApplies false true false true = false := by decide
```

</details>

> 第三十二条　教龄满三十年的教师或者教龄满二十五年实行五十五周岁退休的女教师，其退休金可以补足到本人退休前原工资的百分之百。

[第 32 条 · 退休金补足资格 · 查看 Lean 形式化](江苏省实施《中华人民共和国教师法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退休金补足资格。教龄满三十年，或者女教师教龄满二十五年且实行五十五周岁退休，可以补足。 -/
def pensionTopUpEligible (years : Nat) (female retiresAtFiftyFive : Bool) : Bool :=
  decide (30 ≤ years) || (female && retiresAtFiftyFive && decide (25 ≤ years))

theorem pensionTopUpBelowThirtyYears {years : Nat} (h : years < 30)
    (female retiresAtFiftyFive : Bool) :
    pensionTopUpEligible years female retiresAtFiftyFive = true ↔
      female = true ∧ retiresAtFiftyFive = true ∧ 25 ≤ years := by
  simp [pensionTopUpEligible, Nat.not_le.mpr h, Bool.and_eq_true, and_assoc]

example : pensionTopUpEligible 25 true true = true := by decide
example : pensionTopUpEligible 25 true false = false := by decide
example : pensionTopUpEligible 30 false false = true := by decide
```

</details>

### [江苏省实施《中华人民共和国村民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac)

索引公布日 2026-05-27，施行日 2026-05-27。

> 第十四条　村可以设立村民代表会议。村民代表会议由村民代表、村民委员会成员组成。村民代表应当占村民代表会议组成人员的五分之四以上，妇女村民代表应当占村民代表会议组成人员的三分之一以上。
> 村民代表会议经村民会议授权，行使本办法第十二条第二款除第二项、第三项规定以外的职权，讨论决定本办法第十三条第一款规定的事项。
> 村民会议授权村民代表会议行使的职权和讨论决定的事项，可以在村民自治章程或者村民会议决定中明确。

[第 14 条 · 村民代表会议的组成人员比例 · 查看 Lean 形式化](江苏省实施《中华人民共和国村民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民代表会议的组成人员比例。村民代表至少占组成人员的五分之四，妇女村民代表至少占组成人员的三分之一。 -/
def representativeMeetingRatios (total representatives womenRepresentatives : Nat) : Prop :=
  0 < total ∧ 4 * total ≤ 5 * representatives ∧ total ≤ 3 * womenRepresentatives

theorem womenBelowThresholdFailsComposition (total representatives womenRepresentatives : Nat)
    (below : 3 * womenRepresentatives < total) :
    ¬ representativeMeetingRatios total representatives womenRepresentatives :=
  fun ratios => (Nat.not_le_of_lt below) ratios.2.2

example : representativeMeetingRatios 15 12 5 := by
  unfold representativeMeetingRatios
  decide
example : ¬ representativeMeetingRatios 15 12 4 := by
  unfold representativeMeetingRatios
  decide
```

</details>

> 第十八条　村民委员会可以根据本村的规模、村民的居住状况、集体土地所有权关系等分设若干村民小组。
> 村民小组的设立、撤销、范围调整，由村民委员会提出，经村民会议或者村民代表会议讨论同意，报乡镇人民政府和县（市、区）基层群众自治指导监督部门、民政部门备案。村民小组的撤销、范围调整，应当先经相关村民小组会议讨论同意。

[第 18 条 · 村民小组的设立、撤销或范围调整 · 查看 Lean 形式化](江苏省实施《中华人民共和国村民委员会组织法》办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民小组的设立、撤销或范围调整。由村民委员会提出，经村民会议或村民代表会议同意并报三类机关备案；撤销或范围调整还须事先经相关村民小组会议同意。 -/
def groupChangeProcedure (removingOrAdjusting proposed villageConsent representativeConsent
    townshipFiled supervisionFiled civilAffairsFiled priorGroupConsent : Bool) : Prop :=
  proposed = true ∧ (villageConsent = true ∨ representativeConsent = true) ∧
    townshipFiled = true ∧ supervisionFiled = true ∧ civilAffairsFiled = true ∧
    (removingOrAdjusting = false ∨ priorGroupConsent = true)

theorem removalOrAdjustmentRequiresPriorConsent
    (proposed villageConsent representativeConsent townshipFiled supervisionFiled
      civilAffairsFiled priorGroupConsent : Bool)
    (procedure : groupChangeProcedure true proposed villageConsent representativeConsent
      townshipFiled supervisionFiled civilAffairsFiled priorGroupConsent) :
    priorGroupConsent = true := by
  rcases procedure.2.2.2.2.2 with impossible | consent
  · cases impossible
  · exact consent

example : groupChangeProcedure false true false true true true true false := by
  unfold groupChangeProcedure
  decide
example : ¬ groupChangeProcedure true true false true true true true false := by
  unfold groupChangeProcedure
  decide
```

</details>

### [江苏省实施《中华人民共和国森林法》办法](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第九条　森林资源属于国家所有，法律规定属于集体所有的除外。
> 林地和林地上的森林、林木的所有权、使用权，由县级以上地方人民政府不动产登记机构按照不动产登记法律、法规登记。

[第 9 条 · 森林资源国家所有及法定集体所有例外 · 查看 Lean 形式化](江苏省实施《中华人民共和国森林法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林资源国家所有及法定集体所有例外。森林资源原则上为国家所有；法律规定属于集体所有时适用例外。 -/
inductive ForestResourceOwner where
  | state
  | collective
  deriving DecidableEq

def forestResourceOwner (statutoryCollectiveOwnership : Bool) : ForestResourceOwner :=
  if statutoryCollectiveOwnership then .collective else .state

theorem collectiveOwnershipFollowsStatutoryException :
    forestResourceOwner true = .collective := rfl

example : forestResourceOwner false = .state := rfl
example : forestResourceOwner true ≠ .state := by decide
```

</details>

> 第二十四条　森林、林木、林地依法转让、出租，作价入股或者作为合资、合作造林、经营林木的出资、合作条件的，应当进行森林资源资产评估。林业主管部门应当依法加强森林资源资产使用的监督管理工作。
> 对利用国有林场森林资源开发旅游项目的，项目审批机关在审批前应当征求林业主管部门的意见。

[第 24 条 · 森林资源资产评估适用情形 · 查看 Lean 形式化](江苏省实施《中华人民共和国森林法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林资源资产评估适用情形。森林、林木、林地依法转让、出租、作价入股或作为合资合作造林、经营林木的出资或合作条件，应进行森林资源资产评估。 -/
def requiresForestAssetValuation
    (lawfulTransfer lawfulLease equityContribution jointContributionOrCondition : Bool) :
    Bool :=
  lawfulTransfer || lawfulLease || equityContribution || jointContributionOrCondition

theorem lawfulLeaseRequiresForestAssetValuation (transfer equity joint : Bool) :
    requiresForestAssetValuation transfer true equity joint = true := by
  simp [requiresForestAssetValuation]

example : requiresForestAssetValuation false false true false = true := rfl
example : requiresForestAssetValuation false false false true = true := rfl
example : requiresForestAssetValuation false false false false = false := rfl
```

</details>

### [江苏省实施《中华人民共和国母婴保健法》办法](https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679)

索引公布日 2022-05-31，施行日 2022-05-31。

> 第十九条　机关、企业事业单位、社会组织以及有雇工的个体工商户（以下简称用人单位）应当按照国家有关规定，为女职工孕产期保健提供必要的条件和保障。人力资源社会保障部门应当监督用人单位依法履行维护女职工健康权益的义务。

[第 19 条 · 女职工孕产期劳动权益 · 查看 Lean 形式化](江苏省实施《中华人民共和国母婴保健法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 女职工孕产期劳动权益。机关、企业事业单位、社会组织和有雇工的个体工商户应依国家规定提供必要的条件和保障。 -/
inductive Employer where
  | publicOrgan | enterpriseOrInstitution | socialOrganization | individualBusiness (hasEmployees : Bool)

def coveredEmployer : Employer → Bool
  | .individualBusiness hasEmployees => hasEmployees
  | _ => true

def employmentProtectionMet (employer : Employer) (pregnancyOrMaternity conditions protections : Bool) : Bool :=
  !(coveredEmployer employer && pregnancyOrMaternity) || (conditions && protections)

theorem individualEmployerMustProvideBoth (conditions protections : Bool) :
    employmentProtectionMet (.individualBusiness true) true conditions protections =
      (conditions && protections) := by
  cases conditions <;> cases protections <;> decide

example : employmentProtectionMet .publicOrgan true true true = true := by decide
example : employmentProtectionMet .socialOrganization true true false = false := by decide
example : employmentProtectionMet (.individualBusiness false) true false false = true := by decide
```

</details>

> 第三十三条　县级以上地方人民政府不得以租赁、合作、组建医疗集团等形式改变妇幼保健计划生育服务机构的独立法人资格和所有权性质，不得以其他名称进行执业登记。设区的市、县（市、区）妇幼保健计划生育服务机构变更应当告知省卫生健康行政部门。

[第 33 条 · 机构变更行政告知 · 查看 Lean 形式化](江苏省实施《中华人民共和国母婴保健法》办法.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构变更行政告知。设区的市、县（市、区）妇幼保健计划生育服务机构发生变更，应告知省卫生健康行政部门。 -/
inductive ServiceLevel where
  | province | districtDividedCity | county

def changeNoticeMet (level : ServiceLevel) (changed notifiedProvince : Bool) : Bool :=
  match level with
  | .province => true
  | .districtDividedCity | .county => !changed || notifiedProvince

theorem changesAtBothLocalLevelsRequireNotice (notified : Bool) :
    changeNoticeMet .districtDividedCity true notified = notified ∧
      changeNoticeMet .county true notified = notified := by
  cases notified <;> decide

example : changeNoticeMet .districtDividedCity true true = true := by decide
example : changeNoticeMet .county true false = false := by decide
example : changeNoticeMet .county false false = true := by decide
```

</details>

### [江苏省实施《中华人民共和国集会游行示威法》办法](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40)

索引公布日 2004-04-16，施行日 2004-05-01。

> 第六条　举行集会、游行、示威必须向主管机关提出申请并获得许可。依照《中华人民共和国集会游行示威法》第七条规定不需申请的除外。

[第 6 条 · 活动申请和许可的一般条件 · 查看 Lean 形式化](江苏省实施《中华人民共和国集会游行示威法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动申请和许可的一般条件。依法免于申请的活动满足本条程序条件，其余活动须同时提出申请并获得许可。 -/
def ApplicationCondition (exempt applied permitted : Prop) : Prop :=
  exempt ∨ (applied ∧ permitted)

theorem withoutApplicationNeedsExemption (exempt permitted : Prop) :
    ApplicationCondition exempt False permitted ↔ exempt := by
  simp [ApplicationCondition]

example : ApplicationCondition True False False := Or.inl True.intro
example : ¬ ApplicationCondition False True False := by
  simp [ApplicationCondition]
```

</details>

> 第八条　举行集会、游行、示威，必须有负责人，负责人为两人以上的，应当确定一人为主要负责人。

[第 8 条 · 活动负责人及主要负责人 · 查看 Lean 形式化](江苏省实施《中华人民共和国集会游行示威法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动负责人及主要负责人。须有负责人，负责人达到两人时须确定一人为主要负责人。 -/
def LeadershipCondition (leaders designatedPrincipals : Nat) : Prop :=
  0 < leaders ∧ (2 ≤ leaders → designatedPrincipals = 1)

theorem multipleLeadersWithOnePrincipal (leaders : Nat)
    (multiple : 2 ≤ leaders) : LeadershipCondition leaders 1 :=
  ⟨Nat.lt_of_lt_of_le (by decide : 0 < 2) multiple, fun _ => rfl⟩

example : LeadershipCondition 2 1 := multipleLeadersWithOnePrincipal 2 (by decide)
example : ¬ LeadershipCondition 2 0 := by
  unfold LeadershipCondition
  decide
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

### [江苏省家庭农场促进条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea)

索引公布日 2023-09-27，施行日 2024-01-01。

> 第九条　土地经营权流转的方式、期限、价款以及相关投资补偿、违约责任、期满续约等具体内容，由流转双方依法平等协商确定并签订土地经营权流转合同。
> 农业农村部门应当推广使用国家和省发布的土地经营权流转合同示范文本。

[第 9 条 · 土地经营权流转双方确定具体内容的程序 · 查看 Lean 形式化](江苏省家庭农场促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地经营权流转双方确定具体内容的程序。双方依法平等协商确定具体内容并签订流转合同。 -/
def transferProcedureComplete (agreedByLawfulEqualNegotiation signedContract : Bool) : Bool :=
  agreedByLawfulEqualNegotiation && signedContract

theorem unsignedTransferProcedureIncomplete (agreedByLawfulEqualNegotiation : Bool) :
    transferProcedureComplete agreedByLawfulEqualNegotiation false = false := by
  simp [transferProcedureComplete]

example : transferProcedureComplete true true = true := by decide
example : transferProcedureComplete true false = false := by decide
```

</details>

> 第二十八条　家庭农场按照规定享受税收、有关行政事业性收费减免的优惠政策。
> 税务等有关部门应当为家庭农场办理涉税、减费事项提供便利。

[第 28 条 · 家庭农场税收与有关行政事业性收费减免 · 查看 Lean 形式化](江苏省家庭农场促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家庭农场税收与有关行政事业性收费减免。两类优惠分别以适用规定为依据。 -/
def familyFarmRelief (meetsTaxRules meetsFeeRules : Bool) : Bool × Bool :=
  (meetsTaxRules, meetsFeeRules)

theorem feeReliefFollowsApplicableRules (meetsTaxRules : Bool) :
    (familyFarmRelief meetsTaxRules true).2 = true := by rfl

example : familyFarmRelief true false = (true, false) := by decide
example : familyFarmRelief false true = (false, true) := by decide
```

</details>

### [江苏省家庭教育促进条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第九条　父母或者其他监护人是实施家庭教育的主体和直接责任人，应当履行家庭教育义务，共同生活的具有完全民事行为能力的其他家庭成员应当予以协助。
> 父母或者其他监护人应当加强自身道德修养，增强法治观念，树立正确的家庭教育理念，掌握必备的家庭教育知识和科学的家庭教育方法，提高家庭教育能力。

[第 9 条 · 其他家庭成员的协助义务 · 查看 Lean 形式化](江苏省家庭教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他家庭成员的协助义务。共同生活且具有完全民事行为能力的其他家庭成员负有协助义务。 -/
def owesFamilyEducationAssistance (livesTogether hasFullCivilCapacity : Bool) : Bool :=
  livesTogether && hasFullCivilCapacity

theorem cohabitationRequiredForAssistance (hasFullCivilCapacity : Bool) :
    owesFamilyEducationAssistance false hasFullCivilCapacity = false := by
  rfl

example : owesFamilyEducationAssistance true true = true := by decide
example : owesFamilyEducationAssistance true false = false := by decide
```

</details>

> 第三十条　父母或者其他监护人未按照要求参加学校家庭教育指导活动的，幼儿园、中小学、中等职业学校应当及时与其联系和沟通，对开展家庭教育有困难的，提供必要的指导和帮助。

[第 30 条 · 学校联系监护人及提供指导帮助 · 查看 Lean 形式化](江苏省家庭教育促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校联系监护人及提供指导帮助。在规定的学校范围内，未按要求参加活动触发及时联系沟通，有家庭教育困难时提供必要指导和帮助。 -/
def schoolFamilyEducationDuties
    (coveredSchool missedRequiredActivity needsHelp : Bool) : Bool × Bool :=
  (coveredSchool && missedRequiredActivity,
    coveredSchool && missedRequiredActivity && needsHelp)

theorem bothSchoolDutiesApply :
    schoolFamilyEducationDuties true true true = (true, true) := by
  rfl

example : schoolFamilyEducationDuties true true false = (true, false) := by decide
example : schoolFamilyEducationDuties false true true = (false, false) := by decide
```

</details>

### [江苏省对台经济文化交流合作促进条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第九条　鼓励台湾同胞依法在本省投资。台湾同胞投资可以举办台湾同胞投资企业，也可以采用法律、行政法规或者国务院规定的其他投资形式。
> 台湾同胞投资应当符合国家和本省产业政策规定，依法进入除市场准入负面清单和国家规定实施特别管理措施以外的行业、领域。

[第 9 条 · 投资行业及领域准入 · 查看 Lean 形式化](江苏省对台经济文化交流合作促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投资行业及领域准入。台湾同胞在本省投资须符合国家及本省产业政策，并依法进入市场准入负面清单及国家特别管理措施范围以外的行业、领域。 -/
def article9GeneralAccess (nationalPolicy provincialPolicy lawfulEntry negativeList specialMeasures : Bool) : Bool :=
  nationalPolicy && provincialPolicy && lawfulEntry && !negativeList && !specialMeasures

theorem specialMeasuresExcludeGeneralAccess (national provincial lawful listed : Bool) :
    article9GeneralAccess national provincial lawful listed true = false := by
  simp [article9GeneralAccess]

example : article9GeneralAccess true true true false false = true := by decide
example : article9GeneralAccess true true true true false = false := by decide
```

</details>

> 第四十四条　持有居住证的台湾同胞可以按照居住地的规定与居住地居民同等享受购房、住房保障待遇。

[第 44 条 · 同等购房和住房保障待遇 · 查看 Lean 形式化](江苏省对台经济文化交流合作促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同等购房和住房保障待遇。持有居住证的台湾同胞按照居住地规定同等享受购房或住房保障待遇。 -/
def article44EqualTreatment (taiwanCompatriot holdsPermit meetsLocalRules : Bool) : Bool :=
  taiwanCompatriot && holdsPermit && meetsLocalRules

theorem housingTreatmentRequiresLocalRules (isCompatriot holdsPermit : Bool) :
    article44EqualTreatment isCompatriot holdsPermit false = false := by
  simp [article44EqualTreatment]

example : article44EqualTreatment true true true = true := by decide
example : article44EqualTreatment true false true = false := by decide
```

</details>

### [江苏省就业促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9)

索引公布日 2022-01-23，施行日 2022-05-01。

> 第十六条　县级以上地方人民政府建立公共投资和重大项目带动就业的评估机制，在规划编制、投资审批、资金安排、项目管理时，把增加就业岗位和优化人力资源配置作为评价项目的重要指标。在审批政府投资项目和重大基础设施项目、申请和安排财政资金时，同等条件下优先安排就业带动能力强和就业质量高的项目。

[第 16 条 · 同等条件下项目安排的就业优先 · 查看 Lean 形式化](江苏省就业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同等条件下项目安排的就业优先。在条文列明的项目审批和财政资金安排情形下，同等条件下优先安排就业带动能力强且就业质量高的项目。 -/
def qualifiesForEmploymentPriority (covered comparable strongJobs qualityJobs : Bool) : Bool :=
  covered && comparable && strongJobs && qualityJobs

theorem employmentQualityRequired :
    qualifiesForEmploymentPriority true true true false = false := by decide

example : qualifiesForEmploymentPriority true true true true = true := by decide
example : qualifiesForEmploymentPriority true false true true = false := by decide
```

</details>

> 第四十八条　国家机关、事业单位和国有企业招用人员，不得将毕业院校、国（境）外学习经历、学习方式（全日制和非全日制）等作为限制性条件，国家另有规定的除外。
> 经过国家学历学位认证的留学回国高校毕业生，同等享受本省给予高校毕业生的就业创业政策。

[第 48 条 · 特定主体招聘条件及留学回国毕业生政策 · 查看 Lean 形式化](江苏省就业促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定主体招聘条件及留学回国毕业生政策。国家机关、事业单位和国有企业招聘不得将列举的学习经历等设为限制性条件，国家另有规定的除外。留学回国高校毕业生经国家学历学位认证，同等享受省高校毕业生就业创业政策。 -/
def hiringRestrictionProhibited (coveredEmployer listedRestriction nationalException : Bool) : Bool :=
  coveredEmployer && listedRestriction && !nationalException

def equalGraduatePolicyApplies (returningGraduate credentialCertified : Bool) : Bool :=
  returningGraduate && credentialCertified

theorem listedRestrictionProhibited :
    hiringRestrictionProhibited true true false = true := by decide

example : hiringRestrictionProhibited true true true = false := by decide
example : equalGraduatePolicyApplies true true = true := by decide
example : equalGraduatePolicyApplies true false = false := by decide
```

</details>

### [江苏省工会劳动法律监督条例](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108)

索引公布日 2020-07-31，施行日 2020-07-31。

> 第十四条　用人单位应当保障劳动法律监督组织成员履行职责所需的工作条件。劳动法律监督组织成员履行职责需要占用工作时间的，用人单位应当同意，并不得以占用工作时间等为由扣减其工资福利。
> 劳动法律监督组织成员在任期内，用人单位不得无故调动其工作岗位、降低职级、免除职务或者解除劳动合同；其劳动合同期限短于任期的，自动延长至任期期满，但是个人有严重违反劳动纪律或者规章制度等行为、退休或者本人不愿延长的除外。

[第 14 条 · 第二款劳动合同自动延长条件 · 查看 Lean 形式化](江苏省工会劳动法律监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款劳动合同自动延长条件。合同短于任期且无本款例外时，劳动合同自动延长至任期期满。例外包括严重违反劳动纪律或规章制度等行为、退休或本人不愿延长。 -/
def automaticExtension
    (contractEnd termEnd : Nat) (seriousMisconduct retiring declines : Bool) : Bool :=
  decide (contractEnd < termEnd) && !seriousMisconduct && !retiring && !declines

theorem refusal_precludes_automatic_extension (contractEnd termEnd : Nat)
    (seriousMisconduct retiring : Bool) :
    automaticExtension contractEnd termEnd seriousMisconduct retiring true = false := by
  simp [automaticExtension]

example : automaticExtension 3 5 false false false = true := rfl
example : automaticExtension 3 5 false true false = false := rfl
example : automaticExtension 5 5 false false false = false := rfl
```

</details>

> 第二十二条　用人单位违反集体合同，侵犯职工劳动权益的，工会可以依法要求用人单位纠正、承担责任；因履行集体合同发生争议，经协商解决不成的，工会可以依法申请仲裁、提起诉讼。

[第 22 条 · 集体合同履行争议中的仲裁和诉讼条件 · 查看 Lean 形式化](江苏省工会劳动法律监督条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体合同履行争议中的仲裁和诉讼条件。因履行集体合同发生争议，经协商解决不成，工会可以依法申请仲裁或提起诉讼。 -/
def collectiveDisputeRecourse (performanceDispute negotiationsFailed : Bool) : Bool :=
  performanceDispute && negotiationsFailed

theorem collective_dispute_requires_failed_negotiations (performanceDispute : Bool) :
    collectiveDisputeRecourse performanceDispute false = false := by
  cases performanceDispute <;> rfl

example : collectiveDisputeRecourse true true = true := rfl
example : collectiveDisputeRecourse true false = false := rfl
```

</details>

### [江苏省工资支付条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a)

索引公布日 2026-05-27，施行日 2026-05-27。

> 第十一条　实行计件工资制的，用人单位确定、调整劳动定额或者计件报酬标准应当遵循科学合理的原则；确定、调整的劳动定额应当使本单位同岗位百分之九十以上劳动者在法定工作时间内能够完成。

[第 11 条 · 计件工资制下劳动定额的可完成比例 · 查看 Lean 形式化](江苏省工资支付条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计件工资制下劳动定额的可完成比例。以同岗位劳动者总人数和在法定工作时间内能够完成定额的人数，检查百分之九十的下限。 -/
def pieceworkQuotaMeetsThreshold (workers ableToFinish : Nat) : Bool :=
  decide (0 < workers ∧ ableToFinish ≤ workers ∧ 90 * workers ≤ 100 * ableToFinish)

theorem pieceworkQuotaAcceptsExactThreshold (workers ableToFinish : Nat)
    (hWorkers : 0 < workers) (hCount : ableToFinish ≤ workers)
    (hExact : 100 * ableToFinish = 90 * workers) :
    pieceworkQuotaMeetsThreshold workers ableToFinish = true := by
  unfold pieceworkQuotaMeetsThreshold
  exact decide_eq_true ⟨hWorkers, hCount, Nat.le_of_eq hExact.symm⟩

example : pieceworkQuotaMeetsThreshold 10 9 = true := by decide
example : pieceworkQuotaMeetsThreshold 100 89 = false := by decide
```

</details>

> 第三十七条　用人单位按照劳动合同约定或者经与劳动者协商一致指派劳动者到其他单位（以下称实际用人单位）工作，实际用人单位克扣、无故拖欠劳动者工资的，由用人单位承担对劳动者的义务，实际用人单位承担连带责任。

[第 37 条 · 指派到其他单位工作的欠薪责任 · 查看 Lean 形式化](江苏省工资支付条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指派到其他单位工作的欠薪责任。指派有劳动合同约定或经劳动者同意，且实际用人单位克扣或无故拖欠工资时，原用人单位承担义务，实际用人单位承担连带责任。 -/
def wageAssignmentLiability
    (contractAgreed workerConsented withheldWages delayedWithoutCause : Bool) :
    Bool × Bool :=
  let applies := (contractAgreed || workerConsented) &&
    (withheldWages || delayedWithoutCause)
  (applies, applies)

theorem wageAssignmentLiabilityForContractualAssignment (workerConsented withheldWages : Bool) :
    wageAssignmentLiability true workerConsented withheldWages true = (true, true) := by
  cases withheldWages <;> rfl

example : wageAssignmentLiability false true true false = (true, true) := by decide
example : wageAssignmentLiability false false true true = (false, false) := by decide
example : wageAssignmentLiability true false false false = (false, false) := by decide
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

### [江苏省广告条例](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63)

索引公布日 2019-01-11，施行日 2019-03-01。

> 第三十六条　广告主、广告经营者、广告发布者的合法权益受法律保护，任何单位和个人不得侵犯。
> 任何单位和个人不得擅自占用、拆除经批准设置的户外广告设施，不得涂改、污损、遮盖户外广告。依法拆除有效期内的户外广告设施的，应当给予补偿。

[第 36 条 · 拆除户外广告设施的补偿 · 查看 Lean 形式化](江苏省广告条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆除户外广告设施的补偿。依法拆除且设施尚处有效期内时，应当补偿。 -/
def outdoorAdCompensationRequired (lawfulRemoval withinValidTerm : Bool) : Bool :=
  lawfulRemoval && withinValidTerm

theorem lawfulRemovalDuringValidTermRequiresCompensation
    {lawfulRemoval withinValidTerm : Bool}
    (lawful : lawfulRemoval = true) (validTerm : withinValidTerm = true) :
    outdoorAdCompensationRequired lawfulRemoval withinValidTerm = true := by
  simp [outdoorAdCompensationRequired, lawful, validTerm]

example : outdoorAdCompensationRequired true true = true := by decide
example : outdoorAdCompensationRequired true false = false := by decide
```

</details>

> 第三十九条　编制户外广告设置规划，应当规划一定比例的公益广告专用设施。
> 利用公共空间、公共设施设置户外广告设施的，有关部门、单位在进行招标、拍卖或者协议出让户外广告设施经营权时，应当将发布一定数量、时长或者比例的公益广告作为条件。

[第 39 条 · 公共资源户外广告设施经营权出让 · 查看 Lean 形式化](江苏省广告条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共资源户外广告设施经营权出让。利用公共空间或公共设施设置户外广告设施，经招标、拍卖或协议出让经营权时，须附数量、时长或比例条件。 -/
inductive OutdoorAdTransferMethod where
  | tender
  | auction
  | agreement
  | other

def publicInterestAdConditionComplies
    (publicSpace publicFacility : Bool) (method : OutdoorAdTransferMethod)
    (quantity duration proportion : Bool) : Prop :=
  (publicSpace = true ∨ publicFacility = true) →
    match method with
    | .tender | .auction | .agreement =>
        quantity = true ∨ duration = true ∨ proportion = true
    | .other => True

theorem publicResourceAuctionRequiresPublicInterestCondition
    {publicSpace publicFacility quantity duration proportion : Bool}
    (h : publicInterestAdConditionComplies
        publicSpace publicFacility .auction quantity duration proportion)
    (publicResource : publicSpace = true ∨ publicFacility = true) :
    quantity = true ∨ duration = true ∨ proportion = true :=
  h publicResource

example : publicInterestAdConditionComplies true false .tender false true false := by
  unfold publicInterestAdConditionComplies
  decide
example : ¬ publicInterestAdConditionComplies false true .agreement false false false := by
  unfold publicInterestAdConditionComplies
  decide
```

</details>

### [江苏省广播电视管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7)

索引公布日 2018-01-24，施行日 2018-05-01。

> 第十七条　新建、改建、扩建住宅区以及公共设施，应当按照国家和省有关规定，规划和建设配套的广播电视播出传输覆盖设施，并与主体工程同时施工和验收。
> 没有广播电视配套设施的已建住宅区、办公楼、商住楼及其他建筑物，需要接入广播电视信号的，应当按照规定标准进行广播电视配套设施建设。

[第 17 条 · 既有建筑广播电视配套设施 · 查看 Lean 形式化](江苏省广播电视管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有建筑广播电视配套设施。既有建筑没有配套设施且需要接入广播电视信号时，应当依规定标准建设配套设施。 -/
def mustInstallBroadcastFacilities (existing hasFacilities needsSignal : Bool) : Bool :=
  existing && !hasFacilities && needsSignal

theorem existingFacilitiesExcludeRetrofit (needsSignal : Bool) :
    mustInstallBroadcastFacilities true true needsSignal = false := by
  cases needsSignal <;> decide

example : mustInstallBroadcastFacilities true false true = true := by decide
example : mustInstallBroadcastFacilities true false false = false := by decide
```

</details>

> 第二十四条　信息网络传播视听节目服务单位应当履行对用户的承诺，保护用户信息，不得进行虚假宣传或者误导用户，不得做出对用户不公平不合理的规定。
> 信息网络传播视听节目服务单位提供有偿服务时，应当以显著方式公布所提供服务的种类、范围、资费标准和时限，并告知用户中止或者取消服务的条件和方式。

[第 24 条 · 有偿视听服务告知 · 查看 Lean 形式化](江苏省广播电视管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有偿视听服务告知。信息网络传播视听节目服务单位提供有偿服务时，须显著公布种类、范围、资费和时限，并告知中止或取消条件及方式。 -/
def meetsPaidServiceDisclosure (paid typesShown scopeShown ratesShown durationShown
    exitConditionsNotified exitMethodsNotified : Bool) : Bool :=
  !paid || (typesShown && scopeShown && ratesShown && durationShown &&
    exitConditionsNotified && exitMethodsNotified)

theorem paidServiceWithoutPublishedRates :
    meetsPaidServiceDisclosure true true true false true true true = false := by decide

example : meetsPaidServiceDisclosure true true true true true true true = true := by decide
example : meetsPaidServiceDisclosure true true true true true true false = false := by decide
```

</details>

### [江苏省建筑市场管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552)

索引公布日 2004-08-20。

> 第九条　工程项目发包时，发包人应当有相应的资金或者资金来源已经落实。发包人发包时应当提供开户银行出具的到位资金证明、付款保函或者其他第三方出具的担保证明。

[第 9 条 · 项目发包资金证明 · 查看 Lean 形式化](江苏省建筑市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目发包资金证明。有相应资金或资金来源已落实，同时须提供到位资金证明、付款保函或第三方担保证明之一。 -/
def awardFundingCompliant (hasFunds securedSource bankProof paymentGuarantee thirdPartyProof :
    Bool) : Bool :=
  (hasFunds || securedSource) && (bankProof || paymentGuarantee || thirdPartyProof)

theorem securedFundingWithPaymentGuarantee (hasFunds bankProof thirdPartyProof : Bool) :
    awardFundingCompliant hasFunds true bankProof true thirdPartyProof = true := by
  simp [awardFundingCompliant]

example : awardFundingCompliant true false false false true = true := by decide
example : awardFundingCompliant true false false false false = false := by decide
example : awardFundingCompliant false false true false false = false := by decide
```

</details>

> 第三十五条　发包人应当按照合同的约定及时进行工程结算，支付价款；合同对结算期限和价款支付没有约定的，承包人应当在单位工程验收后一个月内编制完成结算书，发包人应当在接到承包人结算书之日起三个月内完成审核工作，并办理完毕工程结算。
> 支付工程价款，应当使用税务部门监制的江苏省工程建设专用发票。

[第 35 条 · 无合同约定时的工程结算期限 · 查看 Lean 形式化](江苏省建筑市场管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无合同约定时的工程结算期限。本条默认期限适用于合同对结算期限和价款支付均未约定的情形。以相应起算点后的月数记录两个动作的完成时间。 -/
def defaultSettlementTimely (noContractTerms : Bool)
    (statementMonths afterReceiptMonths : Nat) : Bool :=
  noContractTerms && decide (statementMonths ≤ 1) && decide (afterReceiptMonths ≤ 3)

theorem defaultSettlementDeadlinesMet (statementMonths afterReceiptMonths : Nat)
    (statementOnTime : statementMonths ≤ 1) (reviewOnTime : afterReceiptMonths ≤ 3) :
    defaultSettlementTimely true statementMonths afterReceiptMonths = true := by
  simp [defaultSettlementTimely, statementOnTime, reviewOnTime]

example : defaultSettlementTimely true 1 3 = true := by decide
example : defaultSettlementTimely true 2 3 = false := by decide
example : defaultSettlementTimely true 1 4 = false := by decide
```

</details>

### [江苏省开发区条例](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e)

索引公布日 2018-01-24，施行日 2018-05-01。

> 第十条　对利用现有工业用地新建厂房或者改造原有厂房、增加容积率的，不增收土地出让价款。
> 经批准后允许工业用地使用权人按照有关规定对土地进行重大产业项目再开发，涉及原划拨土地使用权转让需补办出让手续的，可以采取规定方式办理并按照市场价格缴纳土地出让价款。

[第 10 条 · 厂房建设或改造不增收土地出让价款 · 查看 Lean 形式化](江苏省开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 厂房建设或改造不增收土地出让价款。利用现有工业用地新建或改造厂房，并增加容积率，不增收土地出让价款。 -/
def qualifiesForNoAdditionalPremium (existingIndustrialLand buildsFactory renovatesFactory increasesRatio : Bool) : Bool :=
  existingIndustrialLand && (buildsFactory || renovatesFactory) && increasesRatio

theorem unchangedDensityDoesNotQualify (existingIndustrialLand buildsFactory renovatesFactory : Bool) :
    qualifiesForNoAdditionalPremium existingIndustrialLand buildsFactory renovatesFactory false = false := by
  simp [qualifiesForNoAdditionalPremium]

example : qualifiesForNoAdditionalPremium true false true true = true := rfl
example : qualifiesForNoAdditionalPremium false true false true = false := rfl
```

</details>

> 第三十四条　开发区管理机构对权限范围内的审批事项，应当简化审批流程，推行一个窗口受理、集中办理、限时办结，为企业、投资创业者提供一站式、代办制等优质、便捷服务。
> 开发区管理机构对受理的权限范围外的审批事项，负责统一向审批部门转报。
> 开发区可以经批准成立集中审批机构，集中承办审批事项。

[第 34 条 · 受理审批事项的办理路径 · 查看 Lean 形式化](江苏省开发区条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受理审批事项的办理路径。管理机构对权限内事项简化审批流程，对已受理的权限外事项统一转报。 -/
inductive ApprovalRoute where
  | streamlined
  | forward
  deriving DecidableEq

def approvalRoute (accepted withinAuthority : Bool) : Option ApprovalRoute :=
  if accepted then
    some (if withinAuthority then .streamlined else .forward)
  else none

theorem acceptedApplicationHasProcessingRoute (withinAuthority : Bool) :
    approvalRoute true withinAuthority = some .streamlined ∨
      approvalRoute true withinAuthority = some .forward := by
  cases withinAuthority <;> simp [approvalRoute]

example : approvalRoute true false = some .forward := rfl
example : approvalRoute false false = none := rfl
```

</details>

### [江苏省征兵工作条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306)

索引公布日 2025-11-27，施行日 2026-01-01。

> 第十三条　应征公民参加体格检查、政治考核、役前教育，其所在单位按正常出勤对待，不得以此为由扣减其工资、奖金以及各种福利、补贴等，或者解除劳动关系。

[第 13 条 · 应征公民所在单位的劳动权益保障 · 查看 Lean 形式化](江苏省征兵工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应征公民所在单位的劳动权益保障。因参加本条所列事项，所在单位按正常出勤对待，不得以此扣减待遇或者解除劳动关系。 -/
def AttendanceTreatmentComplies (coveredAttendance normalAttendance
    reducedBenefits terminatedEmployment : Bool) : Bool :=
  !coveredAttendance || (normalAttendance && !reducedBenefits && !terminatedEmployment)

theorem reducedBenefitsViolateAttendanceProtection :
    AttendanceTreatmentComplies true true true false = false := by decide

example : AttendanceTreatmentComplies true true false false = true := by decide
example : AttendanceTreatmentComplies true false false false = false := by decide
example : AttendanceTreatmentComplies true true false true = false := by decide
```

</details>

### [江苏省循环经济促进条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第五十四条　县级以上地方人民政府有关主管部门及其工作人员违反本条例规定，有下列行为之一的，由本级人民政府或者上一级人民政府有关主管部门责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分:
> （一）发现违反本条例的行为或者接到对违法行为的举报后不予查处的；
> （二）违法审批、核准项目的；
> （三）其他不依法履行职责的行为。

[第 54 条 · 本条例第五十四条列举情形 · 查看 Lean 形式化](江苏省循环经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条例第五十四条列举情形。发现违法或接报后不查处、违法审批或核准项目、其他不依法履职，任一情形触发责令限期改正和依法处分。 -/
def article54RequiresCorrectionAndDiscipline
    (discoveredViolation receivedReport investigated unlawfulApproval otherFailure : Bool) : Bool :=
  ((discoveredViolation || receivedReport) && !investigated) || unlawfulApproval || otherFailure

theorem discoveredViolationLeftUninvestigated
    (receivedReport unlawfulApproval otherFailure : Bool) :
    article54RequiresCorrectionAndDiscipline true receivedReport false unlawfulApproval otherFailure = true := by
  rfl

example : article54RequiresCorrectionAndDiscipline false true false false false = true := by decide
example : article54RequiresCorrectionAndDiscipline true true true false false = false := by decide
```

</details>

> 第五十七条　违反本条例第十二条第二款规定，生产单位超过单位产品能耗限额标准用能，情节严重，经限期治理逾期不治理或者没有达到治理要求的，由县级以上地方人民政府有关部门提出意见，报经有批准权的人民政府批准，责令停业整顿或者关闭。

[第 57 条 · 超过单位产品能耗限额的生产单位，部门已提出处置意见 · 查看 Lean 形式化](江苏省循环经济促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超过单位产品能耗限额的生产单位，部门已提出处置意见。严重超限且逾期未治理或未达到治理要求，经有批准权的政府批准，责令停业整顿或关闭。 -/
def article57RequiresSuspensionOrClosure
    (exceedsLimit serious missedDeadline missedRemediationTarget authorizedApproval : Bool) : Bool :=
  exceedsLimit && serious && (missedDeadline || missedRemediationTarget) && authorizedApproval

theorem article57ApprovalRequired (exceedsLimit serious missedDeadline missedRemediationTarget : Bool) :
    article57RequiresSuspensionOrClosure exceedsLimit serious missedDeadline missedRemediationTarget false = false := by
  simp [article57RequiresSuspensionOrClosure]

example : article57RequiresSuspensionOrClosure true true false true true = true := by decide
example : article57RequiresSuspensionOrClosure true true false false true = false := by decide
```

</details>

### [江苏省志愿服务条例](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c)

索引公布日 2021-01-15，施行日 2021-03-05。

> 第二十九条　志愿服务经费来源包括：
> （一）政府财政支持；
> （二）社会捐赠、资助；
> （三）其他合法来源。
> 志愿服务经费应当用于开展志愿服务活动，志愿服务运营管理，为志愿者参与志愿服务活动购买人身意外伤害保险以及提供交通、食宿等必要的开支，任何组织和个人不得侵占、私分、挪用。
> 志愿服务经费的筹集、使用和管理情况应当向社会公开，并接受政府有关部门、捐赠者、资助者、志愿者以及社会的监督。

[第 29 条 · 经费支出用途与禁止行为 · 查看 Lean 形式化](江苏省志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费支出用途与禁止行为。活动开展、运营管理、志愿者意外保险和必要开支属于列举用途，经费不得被侵占、私分或挪用 -/
inductive VolunteerExpense where
  | activity | administration | accidentInsurance | necessaryExpense | other
  deriving DecidableEq

def volunteerExpensePermitted (expense : VolunteerExpense)
    (appropriated privatelyDivided diverted : Bool) : Bool :=
  expense != .other && !appropriated && !privatelyDivided && !diverted

theorem diversion_disqualifies_operating_expense (appropriated privatelyDivided : Bool) :
    volunteerExpensePermitted .administration appropriated privatelyDivided true = false := by
  simp [volunteerExpensePermitted]

example : volunteerExpensePermitted .accidentInsurance false false false = true := by decide
example : volunteerExpensePermitted .necessaryExpense false true false = false := by decide
```

</details>

> 第四十八条　志愿服务组织违反本条例第十一条第二款规定，违背自然人的意愿将其注册为志愿者的，由民政部门予以警告，责令限期改正；情节严重的，责令限期停止活动，并可以向社会和有关单位通报。
> 国家公职人员违反本条例第十一条第二款规定，违背自然人的意愿将其注册为志愿者的，依法给予处分。

[第 48 条 · 组织违背意愿注册的行政处理 · 查看 Lean 形式化](江苏省志愿服务条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织违背意愿注册的行政处理。组织违背自然人意愿注册志愿者时应受警告、责令限期改正，情节严重时另须责令限期停止活动，并可通报 -/
def volunteerOrganizationMeasures (involuntary serious : Bool) : Bool × Bool × Bool × Bool :=
  (involuntary, involuntary, involuntary && serious, involuntary && serious)

theorem serious_involuntary_registration_adds_measures :
    (volunteerOrganizationMeasures true true).2.2 = (true, true) := by decide

example : volunteerOrganizationMeasures true false = (true, true, false, false) := by decide
example : volunteerOrganizationMeasures false true = (false, false, false, false) := by decide
```

</details>

### [江苏省惩治生产销售假冒伪劣商品行为条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第五条　禁止生产、销售假冒伪劣商品；禁止为生产、销售假冒伪劣商品提供条件和便利；禁止利用假冒伪劣商品提供经营性服务。
> 任何单位和个人有权对违反前款规定的行为进行监督和举报。

[第 5 条 · 第二款 · 查看 Lean 形式化](江苏省惩治生产销售假冒伪劣商品行为条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。任何单位或个人均可对违反第一款的行为监督和举报。 -/
def reportingRight (isUnit isIndividual firstParagraphViolation : Bool) : Prop :=
  (isUnit = true ∨ isIndividual = true) ∧ firstParagraphViolation = true

theorem reporting_right_iff (isUnit isIndividual firstParagraphViolation : Bool) :
    reportingRight isUnit isIndividual firstParagraphViolation ↔
      (isUnit = true ∧ firstParagraphViolation = true) ∨
      (isIndividual = true ∧ firstParagraphViolation = true) := by
  unfold reportingRight
  constructor
  · rintro ⟨h | h, violation⟩
    · exact Or.inl ⟨h, violation⟩
    · exact Or.inr ⟨h, violation⟩
  · rintro (⟨h, violation⟩ | ⟨h, violation⟩)
    · exact ⟨Or.inl h, violation⟩
    · exact ⟨Or.inr h, violation⟩

example : reportingRight false true true := by unfold reportingRight; decide
example : ¬ reportingRight true false false := by unfold reportingRight; decide
```

</details>

> 第三十条　违反本条例规定，损害他人权益的，应当依法承担民事责任。承担民事赔偿责任和缴纳罚款、罚金，其财产不足以同时支付时，先承担民事赔偿责任。

[第 30 条 · 第二句 · 查看 Lean 形式化](江苏省惩治生产销售假冒伪劣商品行为条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。同时承担民事赔偿和缴纳罚款、罚金且财产不足以同时支付时，民事赔偿优先。 -/
def civilPaymentPriority (civilDue sanctionDue : Bool) (assets damages sanctions : Nat) : Prop :=
  civilDue = true ∧ sanctionDue = true ∧ assets < damages + sanctions

theorem civil_payment_priority_iff (assets damages sanctions : Nat) :
    civilPaymentPriority true true assets damages sanctions ↔ assets < damages + sanctions := by
  simp [civilPaymentPriority]

example : civilPaymentPriority true true 99 75 25 := by unfold civilPaymentPriority; decide
example : ¬ civilPaymentPriority true true 100 75 25 := by unfold civilPaymentPriority; decide
```

</details>

### [江苏省招标投标条例](https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99)

索引公布日 2023-01-12，施行日 2023-03-01。

> 第六十五条　招标投标行政监督部门应当建立投诉处理机制，依法受理招标投标活动相关投诉，对投诉进行调查、核实和处理。处理投诉期间，不暂停招标投标活动将难以保证公平公正的，招标投标行政监督部门应当责令暂停，但暂停将对国家利益、公共利益造成重大损害的除外。

[第 65 条 · 第二句 · 查看 Lean 形式化](江苏省招标投标条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。处理投诉期间，继续招标投标活动将难以保证公平公正时应责令暂停，但暂停将造成法定重大损害的除外。 -/
def suspensionRequired (handlingComplaint fairnessAtRisk majorHarmToState majorHarmToPublic : Bool) : Bool :=
  handlingComplaint && fairnessAtRisk && !(majorHarmToState || majorHarmToPublic)

theorem noSuspensionDutyWhenMajorHarm (handlingComplaint fairnessAtRisk : Bool) :
    suspensionRequired handlingComplaint fairnessAtRisk true false = false ∧
    suspensionRequired handlingComplaint fairnessAtRisk false true = false := by
  cases handlingComplaint <;> cases fairnessAtRisk <;> decide

example : suspensionRequired true true false false = true := by decide
example : suspensionRequired true false false false = false := by decide
```

</details>

> 第八十条　不属于依法必须进行招标的项目，由采购人自主确定采购方式，任何单位和个人不得强制其进行招标；采购人采用招标方式采购的，可以简化招标程序，但应当在招标文件中载明，并不得违反法律、行政法规的强制性规定，不得损害国家利益、公共利益和他人合法权益。

[第 80 条 · 第二句 · 查看 Lean 形式化](江苏省招标投标条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。非依法必须招标项目采用招标方式时，简化程序须在招标文件载明，且不得违反强制性规定或损害规定利益、权益。 -/
def simplifiedProcedureAllowed
    (mandatoryTender usesTender disclosed violatesMandatoryRule harmsProtectedInterest : Bool) : Bool :=
  !mandatoryTender && usesTender && disclosed && !violatesMandatoryRule && !harmsProtectedInterest

theorem simplificationRequiresDisclosure
    (mandatoryTender usesTender violatesMandatoryRule harmsProtectedInterest : Bool) :
    simplifiedProcedureAllowed mandatoryTender usesTender false violatesMandatoryRule harmsProtectedInterest =
      false := by
  cases mandatoryTender <;> cases usesTender <;> cases violatesMandatoryRule <;> cases harmsProtectedInterest <;> decide

example : simplifiedProcedureAllowed false true true false false = true := by decide
example : simplifiedProcedureAllowed false true true false true = false := by decide
```

</details>

### [江苏省推进长三角区域社会保障卡居民服务一卡通规定](https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76)

索引公布日 2022-09-29，施行日 2022-10-01。

> 第十条　社会保障卡可以作为办理公共服务、政务服务以及住宿登记等事项的有效身份凭证，法律、行政法规另有规定的除外。

[第 10 条 · 社会保障卡作为身份凭证 · 查看 Lean 形式化](江苏省推进长三角区域社会保障卡居民服务一卡通规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会保障卡作为身份凭证。公共服务、政务服务及住宿登记等事项原则上可使用社会保障卡作为有效身份凭证，法律或行政法规另有规定时，排除本条的一般许可。 -/
inductive IdentityUse where
  | publicService | governmentService | lodgingRegistration | otherListedMatter | outsideScope

def cardCredentialAllowed (matter : IdentityUse) (otherwiseProvided : Bool) : Bool :=
  match matter with
  | .outsideScope => false
  | _ => !otherwiseProvided

theorem governmentServiceCredentialUnlessOtherwiseProvided (otherwiseProvided : Bool) :
    cardCredentialAllowed .governmentService otherwiseProvided = true ↔
      otherwiseProvided = false := by
  cases otherwiseProvided <;> decide

example : cardCredentialAllowed .lodgingRegistration false = true := by decide
example : cardCredentialAllowed .governmentService true = false := by decide
example : cardCredentialAllowed .outsideScope false = false := by decide
```

</details>

> 第十三条　长三角区域社会保障卡持卡人可以凭已加载交通功能的社会保障卡，乘坐公共汽车、电车、轨道交通、轮渡等公共交通工具。

[第 13 条 · 公共交通用卡 · 查看 Lean 形式化](江苏省推进长三角区域社会保障卡居民服务一卡通规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共交通用卡。长三角区域社会保障卡持卡人可以凭已加载交通功能的卡乘坐公共交通工具。 -/
def canUseCardForPublicTransit (regionalCardholder transitEnabled : Bool) : Bool :=
  regionalCardholder && transitEnabled

theorem transitFunctionRequired (regionalCardholder : Bool) :
    canUseCardForPublicTransit regionalCardholder false = false := by
  cases regionalCardholder <;> decide

example : canUseCardForPublicTransit true true = true := by decide
example : canUseCardForPublicTransit true false = false := by decide
example : canUseCardForPublicTransit false true = false := by decide
```

</details>

### [江苏省收费公路管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第二十条　收费公路经营管理者在实施收费前，应当依法领取收费票据，并在收费公路及相关收费设施交工验收合格后，按照批准的收费标准和收费期限，收取车辆通行费。

[第 20 条 · 第二十条车辆通行费的收费条件 · 查看 Lean 形式化](江苏省收费公路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条车辆通行费的收费条件。实施收费前依法领取票据，公路与相关设施均须交工验收合格，并按批准标准及期限收费。 -/
def tollConditions
    (ticketsReceived roadAccepted facilitiesAccepted approvedRate approvedPeriod : Bool) : Bool :=
  ticketsReceived && roadAccepted && facilitiesAccepted && approvedRate && approvedPeriod

theorem tollConditionsFailWithoutBothAcceptances
    (ticketsReceived roadAccepted facilitiesAccepted approvedRate approvedPeriod : Bool)
    (missing : roadAccepted = false ∨ facilitiesAccepted = false) :
    tollConditions ticketsReceived roadAccepted facilitiesAccepted approvedRate approvedPeriod = false := by
  rcases missing with h | h <;> simp [tollConditions, h]

example : tollConditions true true true true true = true := by decide
example : tollConditions true true false true true = false := by decide
example : tollConditions true true true true false = false := by decide
```

</details>

> 第三十条　政府还贷公路收取的车辆通行费，除必要的管理、养护等费用从财政部门批准的车辆通行费预算中列支外，应当全部用于偿还贷款和有偿集资款，不得挪作他用。
> 经营性公路收取的车辆通行费应当按照企业章程、投资经营协议和转让协议使用。

[第 30 条 · 第三十条第一款政府还贷公路通行费用途 · 查看 Lean 形式化](江苏省收费公路管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十条第一款政府还贷公路通行费用途。通行费可用于偿还贷款或有偿集资款。必要管理养护等费用须从财政部门批准的通行费预算中列支。 -/
def governmentTollSpendingAllowed
    (repaysLoan repaysPaidFundraising necessaryExpense approvedTollBudget : Bool) : Bool :=
  repaysLoan || repaysPaidFundraising || (necessaryExpense && approvedTollBudget)

theorem otherGovernmentTollSpendingRequiresBothConditions
    (necessaryExpense approvedTollBudget : Bool) :
    governmentTollSpendingAllowed false false necessaryExpense approvedTollBudget = true ↔
      necessaryExpense = true ∧ approvedTollBudget = true := by
  simp [governmentTollSpendingAllowed]

example : governmentTollSpendingAllowed false false true true = true := by decide
example : governmentTollSpendingAllowed false false true false = false := by decide
example : governmentTollSpendingAllowed false true false false = true := by decide
```

</details>

### [江苏省教育督导条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17)

索引公布日 2022-01-14，施行日 2022-04-01。

> 第九条　县级以上地方人民政府设立总督学和副总督学。总督学由教育行政部门主要负责人担任。
> 县级以上地方人民政府根据教育督导工作需要，任命专职督学，聘任兼职督学。兼职督学的任期为三年，可以连续任职，连续任职不得超过三个任期。

[第 9 条 · 兼职督学连续任职的任期约束 · 查看 Lean 形式化](江苏省教育督导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 兼职督学连续任职的任期约束。每个任期三年，连续任职不得超过三个任期 -/
def PartTimeTenure (termYears consecutiveTerms : Nat) : Prop :=
  termYears = 3 ∧ consecutiveTerms ≤ 3

theorem partTimeTenure_totalYearsBound (termYears consecutiveTerms : Nat)
    (h : PartTimeTenure termYears consecutiveTerms) :
    consecutiveTerms * termYears ≤ 9 := by
  obtain ⟨rfl, hCount⟩ := h
  exact Nat.mul_le_mul_right 3 hCount

example : PartTimeTenure 3 3 := by unfold PartTimeTenure; decide
example : ¬ PartTimeTenure 3 4 := by unfold PartTimeTenure; decide
example : ¬ PartTimeTenure 2 2 := by unfold PartTimeTenure; decide
```

</details>

> 第二十四条　教育督导机构作出的督导意见书应当包括对被督导单位的评价、存在的问题、整改要求和建议等内容。

[第 24 条 · 督导意见书的列明内容 · 查看 Lean 形式化](江苏省教育督导条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 督导意见书的列明内容。评价、存在的问题、整改要求和建议均是应当包括的内容 -/
def OpinionContents (evaluation problems rectification recommendation : Bool) : Bool :=
  evaluation && problems && rectification && recommendation

theorem opinionContents_impliesRecommendation
    (evaluation problems rectification recommendation : Bool)
    (h : OpinionContents evaluation problems rectification recommendation = true) :
    recommendation = true := by
  cases recommendation <;> simp_all [OpinionContents]

example : OpinionContents true true true true = true := by decide
example : OpinionContents true true true false = false := by decide
```

</details>

### [江苏省数字经济促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052)

索引公布日 2025-01-14，施行日 2025-01-14。

> 第十四条　支持数字技术创新产品和服务的应用推广，将符合条件的数字技术产品和服务认定为首台（套）装备、首批次新材料、首版次软件，列入创新产品目录。
> 省人民政府或者其授权的单位可以根据需要，将数字技术产品和服务列入全省集中采购目录。确因数字技术产品和服务应用推广需要，政府采购达到公开招标限额标准的首台（套）装备、首批次新材料、首版次软件的，经依法批准，可以通过非公开招标方式进行采购。

[第 14 条 · 第二款非公开招标采购 · 查看 Lean 形式化](江苏省数字经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款非公开招标采购。将应用推广需要、达到公开招标限额、属于列举的创新产品类别和依法批准作为本款许可条件。 -/
def mayUseNonPublicProcurement
    (promotionNecessary reachesThreshold listedCategory approved : Bool) : Bool :=
  promotionNecessary && reachesThreshold && listedCategory && approved

theorem nonPublicProcurementRequiresApproval (need threshold category : Bool) :
    mayUseNonPublicProcurement need threshold category false = false := by
  simp [mayUseNonPublicProcurement]

example : mayUseNonPublicProcurement true true true true = true := by decide
example : mayUseNonPublicProcurement true true false true = false := by decide
```

</details>

> 第八十三条　省、设区的市人民政府定期对本级数字经济发展情况进行评估，对下一级人民政府数字经济发展情况开展监督检查。数字经济发展情况评估可以委托第三方机构开展。评估情况向社会公布。

[第 83 条 · 省与设区的市政府的评估和监督职责 · 查看 Lean 形式化](江苏省数字经济促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省与设区的市政府的评估和监督职责。省和设区的市政府定期评估本级发展情况，并对下一级政府发展情况开展监督检查。 -/
inductive DigitalGovernmentLevel where
  | province | prefectureCity | county
  deriving DecidableEq

inductive DigitalAssessmentTarget where
  | ownLevel | nextLowerLevel
  deriving DecidableEq

inductive DigitalAssessmentAssignment where
  | periodicAssessment | supervisoryInspection
  deriving DecidableEq

def digitalAssessmentAssignment
    (level : DigitalGovernmentLevel) (target : DigitalAssessmentTarget) :
    Option DigitalAssessmentAssignment :=
  match level, target with
  | .province, .ownLevel | .prefectureCity, .ownLevel => some .periodicAssessment
  | .province, .nextLowerLevel | .prefectureCity, .nextLowerLevel =>
    some .supervisoryInspection
  | .county, _ => none

theorem provinceAndCityShareAssessmentAssignment (target : DigitalAssessmentTarget) :
    digitalAssessmentAssignment .province target =
      digitalAssessmentAssignment .prefectureCity target := by
  cases target <;> rfl

example : digitalAssessmentAssignment .province .nextLowerLevel =
    some .supervisoryInspection := by decide
example : digitalAssessmentAssignment .county .ownLevel = none := by decide
```

</details>

### [江苏省数据条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb)

索引公布日 2025-01-22，施行日 2025-04-01。

> 第十四条　省数据主管部门按照国家规定统筹建设全省数据产权登记体系，推进数据产权登记工作，负责数据产权登记管理。
> 鼓励个人、组织在依法设立的登记机构对数据的持有、使用、经营等权益进行登记。经登记机构审查后取得的数据权益登记凭证，可以作为开展或者参与数据流通交易、数据资产会计处理、数据企业认定、融资担保等活动的证明。法律、行政法规和国家另有规定的，从其规定。
> 数据主管部门应当对本行政区域内数据权益登记活动进行指导和监督。

[第 14 条 · 第二款 · 查看 Lean 形式化](江苏省数据条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。登记机构审查后取得的登记凭证可以用于列举的证明活动，另有规定的从其规定。 -/
inductive RegistrationProofUse where
  | transaction | accounting | enterpriseRecognition | financingGuarantee | other
  deriving DecidableEq

def defaultProofUse (certificateAfterReview otherRules : Bool)
    (purpose : RegistrationProofUse) : Bool :=
  certificateAfterReview && !otherRules && decide (purpose ≠ .other)

theorem otherRulesDisplaceDefaultProofRule (reviewed : Bool) (purpose : RegistrationProofUse) :
    defaultProofUse reviewed true purpose = false := by
  cases reviewed <;> rfl

example : defaultProofUse true false .financingGuarantee = true := by decide
example : defaultProofUse true false .other = false := by decide
```

</details>

> 第十七条　网络平台服务提供者不得利用网络数据、算法以及平台规则等从事下列活动：
> （一）通过误导、欺诈、胁迫等方式处理用户在平台上产生的网络数据；
> （二）无正当理由限制用户访问、使用其自身在平台上产生的网络数据；
> （三）对用户实施不合理的差别待遇，损害用户合法权益；
> （四）法律、行政法规禁止的其他活动。

[第 17 条 · 第三项 · 查看 Lean 形式化](江苏省数据条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项。平台服务提供者不得利用网络数据、算法以及平台规则等对用户实施不合理差别待遇并损害其合法权益。 -/
def prohibitedDifferentialTreatment (unreasonable harmsLawfulRights : Bool) : Bool :=
  unreasonable && harmsLawfulRights

theorem differentialTreatmentRequiresHarm (unreasonable : Bool) :
    prohibitedDifferentialTreatment unreasonable false = false := by
  cases unreasonable <;> rfl

example : prohibitedDifferentialTreatment true true = true := by decide
example : prohibitedDifferentialTreatment false true = false := by decide
```

</details>

### [江苏省文物保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09)

索引公布日 2025-09-30，施行日 2025-09-30。

> 第二十三条　因进行基本建设和生产建设需要进行考古调查、勘探、发掘的，所需经费应当列入建设工程预算，并由建设单位支付。具体办法按照国家有关规定执行。

[第 23 条 · 考古工作经费列支 · 查看 Lean 形式化](江苏省文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 考古工作经费列支。因基本建设或生产建设需要开展考古调查、勘探或发掘的，经费列入建设工程预算并由建设单位支付。 -/
def archaeologyCostDuties (basic production investigation exploration excavation : Bool) :
    Bool × Bool :=
  let required := (basic || production) && (investigation || exploration || excavation)
  (required, required)

theorem productionSurveyTriggersBothDuties (basic investigation excavation : Bool) :
    archaeologyCostDuties basic true investigation true excavation = (true, true) := by
  cases basic <;> cases investigation <;> rfl

example : archaeologyCostDuties true false false false true = (true, true) := by rfl
example : archaeologyCostDuties true false false false false = (false, false) := by rfl
example : archaeologyCostDuties false false true false false = (false, false) := by rfl
```

</details>

> 第二十九条　文物收藏单位应当将其文物收藏清单报主管的文物行政部门备案；其中，珍贵文物收藏情况如有变动，应当及时报告原备案的文物行政部门。

[第 29 条 · 收藏清单备案与报告 · 查看 Lean 形式化](江苏省文物保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收藏清单备案与报告。收藏单位应当备案收藏清单，珍贵文物收藏情况变动时还须向原备案部门及时报告。 -/
def collectionDuties (collectingUnit preciousCollectionChanged : Bool) : Bool × Bool :=
  (collectingUnit, collectingUnit && preciousCollectionChanged)

theorem collectionChangeAddsReporting :
    collectionDuties true true = (true, true) ∧
    collectionDuties true false = (true, false) := by decide

example : (collectionDuties true true).2 = true := by rfl
example : (collectionDuties true false).2 = false := by rfl
example : collectionDuties false true = (false, false) := by rfl
```

</details>

### [江苏省旅游条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd)

索引公布日 2015-12-04。

> 第三十九条　旅游经营者在旅游经营活动中享有下列权利：
> （一）自主经营权受法律保护，拒绝违法的检查、收费、集资、摊派等；
> （二）知识产权受法律保护，任何单位和个人不得非法获取、使用或者披露旅游经营者尚未公开的旅游路线、营销计划、销售渠道、客户信息以及其他商业秘密；
> （三）拒绝旅游者提出的违法或者违反公序良俗的要求；
> （四）法律、法规规定的其他权利。

[第 39 条 · 第三项，拒绝旅游者要求 · 查看 Lean 形式化](江苏省旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项，拒绝旅游者要求。违法或违反公序良俗的旅游者要求，旅游经营者有权拒绝。 -/
def mayRefuseTouristDemand (unlawful violatesPublicOrder : Bool) : Bool :=
  unlawful || violatesPublicOrder

theorem publicOrderViolationSuffices (unlawful : Bool) :
    mayRefuseTouristDemand unlawful true = true := by
  cases unlawful <;> decide

example : mayRefuseTouristDemand true false = true := by decide
example : mayRefuseTouristDemand false false = false := by decide
```

</details>

> 第五十二条　县级以上地方人民政府旅游主管部门应当通过企业信用信息公示系统等途径向社会公示其在履行职责过程中产生的旅游经营者的下列信息：
> （一）行政许可准予、变更、延续信息；
> （二）行政处罚信息；
> （三）其他依法应当公示的信息。
> 旅游经营者应当按照国务院《企业信息公示暂行条例》的有关规定，自觉履行法定的信息公示义务，及时、真实公示其有关信息。

[第 52 条 · 第一款，主管部门公示事项 · 查看 Lean 形式化](江苏省旅游条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，主管部门公示事项。旅游主管部门在履职过程中产生的经营者许可准予、变更、延续和行政处罚信息，以及其他依法应公示的信息，属于公示范围。 -/
inductive OperatorInformation where
  | permitGranted
  | permitChanged
  | permitExtended
  | penalty
  | other

def departmentMustDisclose (producedInOfficialDuties : Bool)
    (information : OperatorInformation) (otherLegallyPublic : Bool) : Bool :=
  producedInOfficialDuties &&
    (match information with
     | .permitGranted | .permitChanged | .permitExtended | .penalty => true
     | .other => otherLegallyPublic)

theorem officialPenaltyMustBeDisclosed (otherLegallyPublic : Bool) :
    departmentMustDisclose true .penalty otherLegallyPublic = true := rfl

example : departmentMustDisclose true .permitExtended false = true := by decide
example : departmentMustDisclose true .other false = false := by decide
example : departmentMustDisclose false .penalty true = false := by decide
```

</details>

### [江苏省无线电管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c)

索引公布日 2026-05-27，施行日 2026-07-01。

> 第十一条　无线电管理部门应当建立健全无线电频率使用率评价制度，根据不同用频性质开展频率使用率评价，并将评价结果作为科学配置和管理无线电频谱资源的依据。
> 除因不可抗力外，取得无线电频率使用许可后超过两年不使用，或者频率使用率达不到许可证规定要求的，无线电管理部门有权撤销其作出的无线电频率使用许可，收回无线电频率。

[第 11 条 · 第二款的无线电频率使用许可撤销和频率收回 · 查看 Lean 形式化](江苏省无线电管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的无线电频率使用许可撤销和频率收回。已取得许可且不存在不可抗力时，获许可后连续不使用时间超过两年，或者使用率低于许可要求，管理部门有权撤销其作出的许可并收回频率。以月为时间单位。 -/
def mayWithdrawFrequencyPermit (licensed forceMajeure meetsRequiredUtilization : Bool)
    (unusedMonths : Nat) : Prop :=
  licensed = true ∧ forceMajeure = false ∧
    (24 < unusedMonths ∨ meetsRequiredUtilization = false)

theorem frequencyPermitAtTwoYearBoundary :
    ¬ mayWithdrawFrequencyPermit true false true 24 := by
  unfold mayWithdrawFrequencyPermit
  decide

example : mayWithdrawFrequencyPermit true false true 25 := by
  unfold mayWithdrawFrequencyPermit
  decide

example : mayWithdrawFrequencyPermit true false false 6 := by
  unfold mayWithdrawFrequencyPermit
  decide

example : ¬ mayWithdrawFrequencyPermit true true false 25 := by
  unfold mayWithdrawFrequencyPermit
  decide
```

</details>

> 第三十五条　无线电管理部门应当创新无线电管理领域行政许可服务方式，优化办理流程，为单位和个人提供规范、便利和高效服务。

[第 35 条 · 无线电管理部门行政许可服务要求 · 查看 Lean 形式化](江苏省无线电管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无线电管理部门行政许可服务要求。将创新服务方式、优化办理流程及向单位和个人提供规范便利高效服务作为并行要求。 -/
def radioLicensingServiceMeetsRequirements (innovated optimized entityService individualService : Bool) : Prop :=
  innovated = true ∧ optimized = true ∧ entityService = true ∧ individualService = true

theorem licensingServiceMustCoverIndividuals :
    ¬ radioLicensingServiceMeetsRequirements true true true false := by
  unfold radioLicensingServiceMeetsRequirements
  decide

example : radioLicensingServiceMeetsRequirements true true true true := by
  unfold radioLicensingServiceMeetsRequirements
  decide

example : ¬ radioLicensingServiceMeetsRequirements true false true true := by
  unfold radioLicensingServiceMeetsRequirements
  decide
```

</details>

### [江苏省未成年人保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a)

索引公布日 2009-01-18，施行日 2009-06-01。

> 第十一条　父母或者其他监护人应当妥善管理和保护未成年人的财产，除为未成年人的利益外，不得处理未成年人的财产。在依法处理涉及限制民事行为能力未成年人的财产时，应当听取其意见。

[第 11 条 · 监护人处理未成年人财产 · 查看 Lean 形式化](江苏省未成年人保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监护人处理未成年人财产。财产处理以未成年人利益为前提。涉及限制民事行为能力未成年人时须听取其意见。 -/
def propertyDisposalConditions (benefitsMinor limitedCapacity heardMinor : Bool) : Bool :=
  benefitsMinor && (!limitedCapacity || heardMinor)

theorem propertyDisposalRequiresHearing (benefitsMinor : Bool) :
    propertyDisposalConditions benefitsMinor true false = false := by
  cases benefitsMinor <;> decide

example : propertyDisposalConditions true true true = true := by decide
example : propertyDisposalConditions false false true = false := by decide
```

</details>

> 第十四条　父母或者其他监护人不履行监护职责和抚养义务或者侵害未成年人人身、财产以及其他合法权益，经教育不改的，未成年人的近亲属、未成年人父母所在单位、未成年人住所地的居民委员会、村民委员会或者民政部门等有关人员或者有关单位，可以向人民法院申请撤销其监护人的资格。
> 人民法院撤销监护人资格的，依法另行指定监护人。被撤销监护资格的父母应当依法继续负担未成年人的抚养费用。
> 父母或者其他监护人被撤销监护人资格的，载入个人户籍信息。

[第 14 条 · 申请撤销监护资格 · 查看 Lean 形式化](江苏省未成年人保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请撤销监护资格。有关人员或者单位申请撤销监护资格，须有不履行监护职责和抚养义务或者侵害未成年人合法权益的情形，并且经教育不改。 -/
def guardianshipApplicationConditions
    (eligibleApplicant failedDuties infringedRights failedToReform : Bool) : Bool :=
  eligibleApplicant && (failedDuties || infringedRights) && failedToReform

theorem guardianshipApplicationRequiresFailureToReform
    (eligibleApplicant failedDuties infringedRights : Bool) :
    guardianshipApplicationConditions eligibleApplicant failedDuties infringedRights false =
      false := by
  cases eligibleApplicant <;> cases failedDuties <;> cases infringedRights <;> decide

example : guardianshipApplicationConditions true false true true = true := by decide
example : guardianshipApplicationConditions true false false true = false := by decide
```

</details>

### [江苏省机动车和非道路移动机械排气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十四条　设区的市、县（市）人民政府可以根据大气环境质量状况，确定禁止高排放机动车行驶的区域、时段，制定绕行方案，划定绕行路线，并向社会公布。
> 采取前款规定的交通管理措施应当公开征求公众意见，并在实施三十日前向社会公告。
> 高排放机动车的范围由省人民政府结合大气污染防治工作需要，根据国家有关要求确定，并向社会公布。

[第 14 条 · 第二款的公众参与程序 · 查看 Lean 形式化](江苏省机动车和非道路移动机械排气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的公众参与程序。采取第一款措施时，应公开征求公众意见，并至少提前三十日向社会公告。 -/
def consultationProcedure (publicConsultation : Bool) (advanceNoticeDays : Nat) : Prop :=
  publicConsultation = true ∧ 30 ≤ advanceNoticeDays

theorem noticeBoundary :
    consultationProcedure true 30 ∧ ¬ consultationProcedure true 29 := by
  unfold consultationProcedure
  decide

example : consultationProcedure true 42 := by
  unfold consultationProcedure
  decide

example : ¬ consultationProcedure false 30 := by
  unfold consultationProcedure
  decide
```

</details>

> 第四十五条　依法行使监督管理职权的部门及其工作人员不得干涉机动车所有人、使用人选择排放检验检测机构、汽车排放性能维护（维修）站，不得推销或者指定使用机动车和非道路移动机械排气污染治理的产品，不得参与或者变相参与机动车排放检验经营、机动车维修经营。

[第 45 条 · 选择机构的行政约束 · 查看 Lean 形式化](江苏省机动车和非道路移动机械排气污染防治条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选择机构的行政约束。部门及工作人员依法行使监督管理职权时，不得干涉机动车所有人或使用人选择排放检验检测机构或维护维修站。 -/
def prohibitedInterference (exercisesOversight interferesWithInspectionChoice
    interferesWithRepairChoice : Bool) : Prop :=
  exercisesOversight = true ∧
    (interferesWithInspectionChoice = true ∨ interferesWithRepairChoice = true)

theorem eitherInterferenceProhibited (inspection repair : Bool) :
    prohibitedInterference true inspection repair ↔
      inspection = true ∨ repair = true := by
  simp [prohibitedInterference]

example : prohibitedInterference true false true := by
  unfold prohibitedInterference
  decide

example : ¬ prohibitedInterference true false false := by
  unfold prohibitedInterference
  decide
```

</details>

### [江苏省机动车维修管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第十四条　机动车维修费用由材料费、工时费、加工费、维修诊断费和检测费等组成，结算时应当分项计算。
> 机动车维修经营者收取维修费用，不得超过公示的收费项目和收费标准，不得虚报维修项目、维修工时、诊断、加工、检测费用以及材料费用。

[第 14 条 · 维修结算 · 查看 Lean 形式化](江苏省机动车维修管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维修结算。分项计算，且收费项目和金额受公示约束，禁止虚报 -/
def settlementAllowed (itemized listed accurate : Bool) (charge posted : Nat) : Prop :=
  itemized = true ∧ listed = true ∧ charge ≤ posted ∧ accurate = true

theorem unlistedChargeFails (itemized accurate : Bool) (charge posted : Nat) :
    ¬ settlementAllowed itemized false accurate charge posted := by
  intro h
  cases h.2.1

example : settlementAllowed true true true 80 100 := by unfold settlementAllowed; decide
example : ¬ settlementAllowed true true true 101 100 := by unfold settlementAllowed; decide
```

</details>

> 第二十八条　交通运输主管部门实施机动车维修管理所需经费应当列入预算，由同级财政予以安排。

[第 28 条 · 维修管理经费 · 查看 Lean 形式化](江苏省机动车维修管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维修管理经费。经费列入预算并由同级财政安排 -/
def managementFundingComplies (budgeted : Bool) (agencyLevel financeLevel : Nat) : Prop :=
  budgeted = true ∧ agencyLevel = financeLevel

theorem fundingRequiresBudgetEntry {budgeted : Bool} {agencyLevel financeLevel : Nat}
    (h : managementFundingComplies budgeted agencyLevel financeLevel) : budgeted = true :=
  h.1

example : managementFundingComplies true 2 2 := by unfold managementFundingComplies; decide
example : ¬ managementFundingComplies true 2 1 := by unfold managementFundingComplies; decide
```

</details>

### [江苏省村民委员会选举办法](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b)

索引公布日 2026-05-27，施行日 2026-05-27。

> 第二十六条　委托人办理委托投票手续，应当在选举日的五日前提交村民选举委员会。
> 村民选举委员会应当在选举日的二日前，对委托投票情况进行审核确认，并公布委托人和受委托人的名单。未经审核确认并公布的委托无效。
> 受委托人应当按照委托人的意愿投票。

[第 26 条 · 委托投票手续 · 查看 Lean 形式化](江苏省村民委员会选举办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委托投票手续。提交委托应至少提前五日，委员会应至少提前二日审核确认并公布名单。 -/
def proxyScheduleMet (daysBeforeSubmission daysBeforeReviewAndPublication : Nat) : Prop :=
  5 ≤ daysBeforeSubmission ∧ 2 ≤ daysBeforeReviewAndPublication

def proxyInvalidUnderArticle26 (confirmed published : Bool) : Prop :=
  ¬ (confirmed = true ∧ published = true)

theorem unconfirmed_or_unpublished_proxy (confirmed published : Bool)
    (missing : confirmed = false ∨ published = false) :
    proxyInvalidUnderArticle26 confirmed published := by
  cases confirmed <;> cases published <;> simp_all [proxyInvalidUnderArticle26]

example : proxyScheduleMet 5 2 := by unfold proxyScheduleMet; decide
example : ¬ proxyScheduleMet 5 1 := by unfold proxyScheduleMet; decide
example : proxyInvalidUnderArticle26 true false := by unfold proxyInvalidUnderArticle26; decide
example : ¬ proxyInvalidUnderArticle26 true true := by unfold proxyInvalidUnderArticle26; decide
```

</details>

> 第三十八条　罢免村民委员会成员，应当有登记参加选举的村民过半数投票，并应当经过投票的村民过半数通过，始得有效。罢免结果应当予以公告。

[第 38 条 · 村民委员会成员罢免表决 · 查看 Lean 形式化](江苏省村民委员会选举办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会成员罢免表决。登记参加选举的村民过半数投票，且投票村民过半数通过，方达到罢免的表决门槛。 -/
def recallVotingThreshold (registered voted inFavor : Nat) : Prop :=
  registered < 2 * voted ∧ voted < 2 * inFavor

theorem either_exact_half_defeats_recall (registered voted inFavor : Nat)
    (half : registered = 2 * voted ∨ voted = 2 * inFavor) :
    ¬ recallVotingThreshold registered voted inFavor := by
  intro reached
  rcases half with turnout | support
  · exact (Nat.ne_of_lt reached.1) turnout
  · exact (Nat.ne_of_lt reached.2) support

example : recallVotingThreshold 100 51 26 := by unfold recallVotingThreshold; decide
example : ¬ recallVotingThreshold 100 50 26 := by unfold recallVotingThreshold; decide
example : ¬ recallVotingThreshold 100 52 26 := by unfold recallVotingThreshold; decide
```

</details>

### [江苏省林业有害生物防治条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746)

索引公布日 2024-09-27，施行日 2024-12-01。

> 第十一条　对在林业有害生物防治工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。

[第 11 条 · 表彰奖励 · 查看 Lean 形式化](江苏省林业有害生物防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励。突出贡献者可以是单位或个人，表彰奖励须遵守国家和省有关规定 -/
inductive Contributor
  | organization
  | individual
  | other

def recognitionEligible (contributor : Contributor)
    (outstanding meetsNationalRules meetsProvincialRules : Bool) : Bool :=
  match contributor with
  | .organization | .individual => outstanding && meetsNationalRules && meetsProvincialRules
  | .other => false

theorem individualEligibleForRecognition :
    recognitionEligible .individual true true true = true := rfl

example : recognitionEligible .organization true true true = true := rfl
example : recognitionEligible .individual true true false = false := rfl
example : recognitionEligible .organization false true true = false := rfl
```

</details>

### [江苏省档案管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第十三条　按照国家规定应当形成档案的机关、团体、企业事业单位和其他组织，应当建立档案工作责任制，确定档案工作组织结构、职责分工，落实档案工作领导责任、管理责任、执行责任，健全单位主要负责人承担档案完整与安全第一责任人职责相关制度，明确档案管理、档案基础设施建设、档案信息化等工作要求。
> 机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时，按照国家规定的归属与流向及时进行档案的清理、移交。

[第 13 条 · 机构变动后的档案清理移交 · 查看 Lean 形式化](江苏省档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构变动后的档案清理移交。机关、团体、企业事业单位和其他组织发生机构变动、撤销或者合并等情形时，须按照国家规定的归属与流向及时清理、移交档案。 -/
def transferOnOrganizationalChange
    (reorganized dissolved merged cleanedTimely transferredTimely prescribedRoute : Bool) : Prop :=
  (reorganized = true ∨ dissolved = true ∨ merged = true) →
    cleanedTimely = true ∧ transferredTimely = true ∧ prescribedRoute = true

theorem transferOnOrganizationalChange_iff
    (reorganized dissolved merged cleanedTimely transferredTimely prescribedRoute : Bool) :
    transferOnOrganizationalChange
      reorganized dissolved merged cleanedTimely transferredTimely prescribedRoute ↔
    (reorganized = false ∧ dissolved = false ∧ merged = false) ∨
      (cleanedTimely = true ∧ transferredTimely = true ∧ prescribedRoute = true) := by
  cases reorganized <;> cases dissolved <;> cases merged <;>
    simp [transferOnOrganizationalChange]

example : transferOnOrganizationalChange false false true true true true := by
  simp [transferOnOrganizationalChange]

example : ¬ transferOnOrganizationalChange false true false true true false := by
  simp [transferOnOrganizationalChange]
```

</details>

> 第十六条　按照国家规定应当立卷归档的材料，必须由形成者收集齐全并整理立卷，定期移交本单位档案机构或者档案工作人员，集中管理，任何个人不得据为己有。国家规定不得归档的材料，禁止擅自归档。

[第 16 条 · 材料立卷归档与禁止擅自归档 · 查看 Lean 形式化](江苏省档案管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 材料立卷归档与禁止擅自归档。应立卷归档的材料须由形成者收集齐全并整理立卷，定期移交并集中管理，个人不得据为己有；国家规定不得归档的材料不得擅自归档。 -/
def recordsHandling
    (required prohibited collected filed transferred centralized privatelyKept
      filedWithoutAuthorization : Bool) : Prop :=
  (required = true →
    collected = true ∧ filed = true ∧ transferred = true ∧ centralized = true ∧
      privatelyKept = false) ∧
  (prohibited = true → filedWithoutAuthorization = false)

theorem requiredRecordsNotPrivatelyKept
    {required prohibited collected filed transferred centralized privatelyKept
      filedWithoutAuthorization : Bool}
    (compliant : recordsHandling required prohibited collected filed transferred centralized
      privatelyKept filedWithoutAuthorization)
    (isRequired : required = true) :
    privatelyKept = false :=
  (compliant.1 isRequired).2.2.2.2

example : recordsHandling true false true true true true false false := by
  simp [recordsHandling]

example : ¬ recordsHandling true false true true true true true false := by
  simp [recordsHandling]

example : ¬ recordsHandling false true false false false false false true := by
  simp [recordsHandling]
```

</details>

### [江苏省检验检测条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08)

索引公布日 2025-09-30，施行日 2026-01-01。

> 第二十八条　向社会公布检验检测数据、结果，或者在网络直播营销、广告宣传等商业活动中展示、引用检验检测数据、结果的，应当保证检验检测数据、结果真实、完整，不得作虚假或者引人误解的宣传。

[第 28 条 · 公开或者商业展示、引用数据结果的宣传要求 · 查看 Lean 形式化](江苏省检验检测条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公开或者商业展示、引用数据结果的宣传要求。公开发布或者在商业活动中展示、引用时，结果须真实、完整，宣传不得虚假或者引人误解。 -/
def MeetsPublicationDuty
    (publicRelease commercialUse truthful complete falsePromotion misleading : Bool) : Bool :=
  !(publicRelease || commercialUse) ||
    (truthful && complete && !falsePromotion && !misleading)

theorem commercialCitationWithIncompleteResultsFails
    (publicRelease falsePromotion misleading : Bool) :
    MeetsPublicationDuty publicRelease true true false falsePromotion misleading = false := by
  cases publicRelease <;> rfl

example : MeetsPublicationDuty false true true true false false = true := by decide
example : MeetsPublicationDuty true false true true false true = false := by decide
```

</details>

> 第四十四条　省市场监管部门应当会同有关部门开展检验检测服务业统计分析，定期发布检验检测服务业发展报告，报告内容包括：
> （一）检验检测机构的数量、分布、种类；
> （二）检验检测服务业业务开展情况；
> （三）检验检测服务业存在的问题、原因及相应对策；
> （四）其他需要进行服务业统计的情况。
> 检验检测机构应当依法报送相关统计信息。能够通过公共数据共享获得的信息，不得要求检验检测机构重复提供。

[第 44 条 · 统计信息重复报送 · 查看 Lean 形式化](江苏省检验检测条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统计信息重复报送。机构依法报送统计信息，已经可通过公共数据共享获取的信息不得要求重复提供。 -/
def DuplicateSubmissionProhibited
    (statisticalInformation availableThroughPublicSharing duplicateRequest : Bool) : Bool :=
  statisticalInformation && availableThroughPublicSharing && duplicateRequest

theorem sharedInformationBarsDuplicateRequest (duplicateRequest : Bool) :
    DuplicateSubmissionProhibited true true duplicateRequest = duplicateRequest := by
  rfl

example : DuplicateSubmissionProhibited true true true = true := by decide
example : DuplicateSubmissionProhibited true false true = false := by decide
```

</details>

### [江苏省残疾人保障条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb)

索引公布日 2025-03-27，施行日 2025-03-27。

> 第二十六条　财政、教育等部门和残疾人联合会应当加大特殊教育学校经费投入，确保特殊教育学校正常运转。义务教育阶段特殊教育学生人均公用经费应当按照当地普通学校学生人均公用经费的八倍以上安排，且不低于国家和省规定的定额标准。学前教育和高中教育阶段参照执行。

[第 26 条 · 义务教育阶段特殊教育学生人均公用经费 · 查看 Lean 形式化](江苏省残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 义务教育阶段特殊教育学生人均公用经费。经费达到本地普通学校基准的八倍，同时达到国家与省的定额标准。 -/
def specialEducationFunding (ordinary national provincial allocated : Nat) : Prop :=
  8 * ordinary ≤ allocated ∧ national ≤ allocated ∧ provincial ≤ allocated

theorem specialEducationFunding_of_standards_le_multiplier
    (ordinary national provincial allocated : Nat)
    (hn : national ≤ 8 * ordinary) (hp : provincial ≤ 8 * ordinary)
    (ha : 8 * ordinary ≤ allocated) :
    specialEducationFunding ordinary national provincial allocated :=
  ⟨ha, Nat.le_trans hn ha, Nat.le_trans hp ha⟩

example : specialEducationFunding 100 750 800 800 := by
  unfold specialEducationFunding
  decide

example : ¬ specialEducationFunding 100 750 810 800 := by
  unfold specialEducationFunding
  decide
```

</details>

> 第四十一条　残疾人凭残疾人证免费进入政府投资主办的公园、动物园、植物园、博物馆、纪念馆、图书馆、美术馆、展览馆、文化活动中心和体育活动中心等旅游景区、公共活动场所。盲人、重度残疾人等需要陪护的，陪护人员可以免费进入上述场所。
> 鼓励非政府投资主办的上述场所为残疾人进入减免费用。

[第 41 条 · 政府投资主办的所列场所免费入场 · 查看 Lean 形式化](江苏省残疾人保障条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资主办的所列场所免费入场。在所列政府投资主办场所，持残疾人证的残疾人免费入场；其需要陪护时，陪护人员可以免费入场。本模型限于持证入场情形。 -/
def freeHolderAdmission (coveredPublicVenue holdsDisabilityCard : Bool) : Bool :=
  coveredPublicVenue && holdsDisabilityCard

def freeCompanionAdmission (coveredPublicVenue holdsDisabilityCard needsCompanion : Bool) : Bool :=
  freeHolderAdmission coveredPublicVenue holdsDisabilityCard && needsCompanion

theorem freeCompanionAdmission_implies_holderAdmission
    (venue card needsCompanion : Bool)
    (h : freeCompanionAdmission venue card needsCompanion = true) :
    freeHolderAdmission venue card = true :=
  (Bool.and_eq_true_iff.mp h).1

example : freeCompanionAdmission true true true = true := by decide
example : freeCompanionAdmission true true false = false := by decide
```

</details>

### [江苏省殡葬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c)

索引公布日 2021-03-31，施行日 2021-06-01。

> 第三十条　公墓、骨灰堂的运营管理单位提供墓（格）位应当凭死亡证明或者遗体火化证明，但按照国家和省有关规定向特殊人群提供墓（格）位并确保自用的除外。
> 设区的市、县（市、区）人民政府以及乡镇人民政府、街道办事处建设的公益性公墓和骨灰堂，应当按照民政部门批准建设时确定的服务区域提供服务，不得向户籍不在服务区域内的人员提供墓（格）位，但配偶的户籍、本人或者配偶的原籍在服务区域内的除外。

[第 30 条 · 公益性公墓、骨灰堂服务区域 · 查看 Lean 形式化](江苏省殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益性公墓、骨灰堂服务区域。本人或配偶的户籍、原籍在服务区域内，即可满足区域条件。 -/
def meetsServiceArea
    (residence spouseResidence origin spouseOrigin : Bool) : Bool :=
  residence || spouseResidence || origin || spouseOrigin

theorem eligibleBySpouseResidence (origin spouseOrigin : Bool) :
    meetsServiceArea false true origin spouseOrigin = true := by
  rfl

example : meetsServiceArea false false false true = true := by decide
example : meetsServiceArea false false false false = false := by decide
```

</details>

> 第三十三条　经营性公墓和骨灰堂的运营管理单位应当提取墓葬费的百分之五建立维护基金，实行专账管理，在当地民政部门的监督下专门用于墓（格）位的维护和管理。

[第 33 条 · 经营性公墓和骨灰堂维护基金 · 查看 Lean 形式化](江苏省殡葬管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营性公墓和骨灰堂维护基金。提取额按墓葬费的百分之五计算，采用交叉相乘表达比例。 -/
def meetsMaintenanceShare (burialFee contribution : Nat) : Prop :=
  100 * contribution = 5 * burialFee

theorem maintenanceSharePerTwenty (n : Nat) :
    meetsMaintenanceShare (20 * n) n := by
  unfold meetsMaintenanceShare
  rw [← Nat.mul_assoc]

example : meetsMaintenanceShare 200 10 := by
  unfold meetsMaintenanceShare
  decide
example : ¬ meetsMaintenanceShare 200 9 := by
  unfold meetsMaintenanceShare
  decide
```

</details>

### [江苏省民用航空条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862)

索引公布日 2017-01-18，施行日 2017-07-01。

> 第二十四条　运输机场地区零售、餐饮、航空地面服务等经营性业务，机场管理机构可以按照国家规定有偿转让经营权。机场管理机构应当按照公平竞争、满足大众消费需求的原则，与取得经营权的零售、餐饮等经营者签订协议，明确服务标准、价格水平、安全规范和责任等事项。

[第 24 条 · 第二句的零售、餐饮经营协议 · 查看 Lean 形式化](江苏省民用航空条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句的零售、餐饮经营协议。检验取得经营权后订约的公平竞争与大众消费原则及规定事项 -/
def concessionAgreementMeetsObligation
    (hasOperatingRight agreementSigned fairCompetition meetsPublicDemand
      serviceStandards priceLevel safetyTerms allocationOfResponsibility : Bool) : Bool :=
  !hasOperatingRight ||
    (agreementSigned && fairCompetition && meetsPublicDemand && serviceStandards &&
      priceLevel && safetyTerms && allocationOfResponsibility)

theorem agreementMissingPriceFails
    (signed fair demand standards safety responsibility : Bool) :
    concessionAgreementMeetsObligation true signed fair demand standards false safety responsibility =
      false := by
  simp [concessionAgreementMeetsObligation, Bool.and_assoc]

example : concessionAgreementMeetsObligation true true true true true true true true = true := by decide
example : concessionAgreementMeetsObligation true true true false true true true true = false := by decide
```

</details>

> 第五十九条　违反本条例规定的违法行为，有关法律、法规已有处罚规定的，按照有关规定实施行政处罚。
> 违反本条例第十三条规定，机场管理机构、航空运输企业以及其他驻场单位不按照有关规定提供相应服务的，按照《中华人民共和国民用航空法》、国务院《民用机场管理条例》的规定处理。

[第 59 条 · 第一款的处罚衔接 · 查看 Lean 形式化](江苏省民用航空条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的处罚衔接。对违反本条例的违法行为，判定已有法律法规处罚规定的适用路径 -/
def applyExistingPenaltyProvision (violatesOrdinance hasExistingPenaltyProvision : Bool) : Bool :=
  violatesOrdinance && hasExistingPenaltyProvision

theorem existingPenaltyRouteRequiresBoth (violates existing : Bool)
    (applies : applyExistingPenaltyProvision violates existing = true) :
    violates = true ∧ existing = true := by
  simpa [applyExistingPenaltyProvision] using applies

example : applyExistingPenaltyProvision true true = true := by decide
example : applyExistingPenaltyProvision true false = false := by decide
```

</details>

### [江苏省民营经济促进条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6)

索引公布日 2026-02-06，施行日 2026-05-20。

> 第十五条　本省完善公共资源交易管理制度，加强公共资源交易平台建设，平等设置各类经济组织参与公共资源交易条件，优化交易服务流程，依法公开公共资源交易规则、流程、结果、监管和信用等信息，保障民营经济组织公平参与公共资源交易。
> 除法律、行政法规和国家另有规定外，列入公共资源交易目录的项目应当依法采用招标、拍卖、挂牌等竞争性方式在公共资源交易平台进行交易。

[第 15 条 · 第二款 · 查看 Lean 形式化](江苏省民营经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。列入目录且无特别规定的项目依法在平台竞争交易 -/
def requiresPlatformTrading (listed specialRule : Bool) : Bool :=
  listed && !specialRule

theorem listedProjectRequiresCompetitiveTrading (specialRule : Bool) :
    requiresPlatformTrading true specialRule = !specialRule := rfl

example : requiresPlatformTrading true false = true := by decide
example : requiresPlatformTrading true true = false := by decide
example : requiresPlatformTrading false false = false := by decide
```

</details>

> 第四十二条　县级以上地方人民政府以及有关部门应当建立完善支持政策直达快享机制，对符合条件的各类经济组织实行支持政策免予申请、直接享受；确需提出申请的，应当简化申请手续，实行一次申请、全程网办、快速兑现。

[第 42 条 · 支持政策办理 · 查看 Lean 形式化](江苏省民营经济促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 支持政策办理。符合条件且确需申请时适用简化办理，其他符合条件的组织免申直享 -/
inductive PolicyRoute where
  | directBenefit
  | simplifiedApplication
  deriving DecidableEq

def policyRoute (eligible applicationNecessary : Bool) : Option PolicyRoute :=
  if eligible then
    some (if applicationNecessary then .simplifiedApplication else .directBenefit)
  else none

theorem eligibleOrganizationPolicyRoute (applicationNecessary : Bool) :
    policyRoute true applicationNecessary =
      some (if applicationNecessary then .simplifiedApplication else .directBenefit) := rfl

example : policyRoute true false = some .directBenefit := by decide
example : policyRoute true true = some .simplifiedApplication := by decide
example : policyRoute false true = none := by decide
```

</details>

### [江苏省气候资源保护和开发利用条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18)

索引公布日 2017-06-03，施行日 2017-07-01。

> 第十六条　城乡规划、生态建设规划、国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目应当进行气候可行性论证。

[第 16 条 · 气候可行性论证范围 · 查看 Lean 形式化](江苏省气候资源保护和开发利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气候可行性论证范围。城乡规划、生态建设规划及列举的三类项目应当进行气候可行性论证。 -/
def RequiresAssessment (urbanRuralPlan ecologicalPlan nationalKeyProject regionalMajorProject largeClimateProject : Prop) : Prop :=
  urbanRuralPlan ∨ ecologicalPlan ∨ nationalKeyProject ∨ regionalMajorProject ∨ largeClimateProject

theorem assessmentRequiredForListedCategory {urbanRuralPlan ecologicalPlan nationalKeyProject regionalMajorProject largeClimateProject : Prop}
    (h : nationalKeyProject) :
    RequiresAssessment urbanRuralPlan ecologicalPlan nationalKeyProject regionalMajorProject largeClimateProject :=
  Or.inr (Or.inr (Or.inl h))

example : RequiresAssessment False False False False True := by unfold RequiresAssessment; decide
example : ¬ RequiresAssessment False False False False False := by unfold RequiresAssessment; decide
```

</details>

> 第二十一条　城乡规划、生态建设规划的编制单位应当将专家评审通过的气候可行性论证报告作为编制规划的基础资料。
> 国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目的建设单位在报送项目可行性研究报告时应当附有专家评审通过的气候可行性论证报告。有关部门应当在项目审批或者核准时统筹考虑气候可行性论证结论。

[第 21 条 · 建设项目报送可行性研究报告 · 查看 Lean 形式化](江苏省气候资源保护和开发利用条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目报送可行性研究报告。列举的建设项目报送可行性研究报告时，应附经专家评审通过的气候可行性论证报告。 -/
def MeetsAttachmentRequirement (coveredProject submittingStudy attachedClimateReport expertApproved : Prop) : Prop :=
  (coveredProject ∧ submittingStudy) → attachedClimateReport ∧ expertApproved

theorem coveredSubmissionNeedsReviewedAttachment {coveredProject submittingStudy attachedClimateReport expertApproved : Prop}
    (h : MeetsAttachmentRequirement coveredProject submittingStudy attachedClimateReport expertApproved)
    (project : coveredProject) (submission : submittingStudy) :
    attachedClimateReport ∧ expertApproved :=
  h ⟨project, submission⟩

example : MeetsAttachmentRequirement True True True True := by unfold MeetsAttachmentRequirement; decide
example : ¬ MeetsAttachmentRequirement True True True False := by unfold MeetsAttachmentRequirement; decide
```

</details>

### [江苏省气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第二十条　气象主管机构应当会同有关部门和单位建立气象信息共享平台，监测网络成员单位应当向气象信息共享平台提供与气象有关的大气、水文、海洋、环境、生态等数据信息。
> 气象主管机构对气象灾害网络成员单位的气象灾害监测工作实行统一监督、指导。

[第 20 条 · 监测网络成员单位提供数据的义务 · 查看 Lean 形式化](江苏省气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监测网络成员单位提供数据的义务。监测网络成员单位应向气象信息共享平台提供与气象有关的数据。 -/
def platformDataDuty (networkMember weatherRelated : Bool) : Bool :=
  networkMember && weatherRelated

theorem nonMemberNoPlatformDataDuty (weatherRelated : Bool) :
    platformDataDuty false weatherRelated = false := by
  rfl

example : platformDataDuty true true = true := by decide
example : platformDataDuty true false = false := by decide
```

</details>

> 第二十四条　广播、电视、报纸、电信和互联网等各类新闻媒体和信息服务单位应当根据法律、法规的规定以及与当地气象主管机构所属的气象台站的协议，准确、及时传播当地气象主管机构所属的气象台站直接提供的适时气象信息或者气象预报节目。
> 前款规定的新闻媒体和信息服务单位通过传播气象信息获得收益的，应当提取一部分支持地方气象事业的发展。

[第 24 条 · 传播气象信息收益的提取义务 · 查看 Lean 形式化](江苏省气象灾害防御条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传播气象信息收益的提取义务。本条第一款所列媒体和信息服务单位通过传播气象信息获得收益时，应提取部分收益支持地方气象事业。 -/
def weatherRevenueContributionDue
    (coveredPublisher disseminatesWeatherInfo earnsFromDissemination : Bool) : Bool :=
  coveredPublisher && disseminatesWeatherInfo && earnsFromDissemination

theorem coveredPublisherWithRevenueTriggersDuty
    (disseminatesWeatherInfo earnsFromDissemination : Bool) :
    weatherRevenueContributionDue true disseminatesWeatherInfo earnsFromDissemination =
      (disseminatesWeatherInfo && earnsFromDissemination) := by
  rfl

example : weatherRevenueContributionDue true true true = true := by decide
example : weatherRevenueContributionDue true true false = false := by decide
```

</details>

### [江苏省水上搜寻救助条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd)

索引公布日 2009-10-14，施行日 2010-01-01。

> 第六条　县级以上地方人民政府及其水上搜救中心应当加强水上搜寻救助的宣传教育工作，增强公众的水上风险防范意识和救助意识，对在水上搜寻救助工作中做出显著贡献的单位和个人给予表彰、奖励。

[第 6 条 · 表彰奖励 · 查看 Lean 形式化](江苏省水上搜寻救助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励。表彰奖励对象为作出显著贡献的单位或个人。 -/
def mayReceiveRescueRecognition (unit individual significant : Bool) : Bool :=
  (unit || individual) && significant

theorem recognition_requires_significant_contribution (unit individual : Bool) :
    mayReceiveRescueRecognition unit individual false = false := by
  simp [mayReceiveRescueRecognition]

example : mayReceiveRescueRecognition true false true = true := by decide
example : mayReceiveRescueRecognition false true false = false := by decide
```

</details>

> 第七条　县级以上地方人民政府根据需要设立水上搜救中心，负责组织、协调、指挥水上搜寻救助工作。经省水上搜救中心批准，水上搜救中心可以按照水域联合设立。水上搜救中心可以设立搜救分中心。
> 市、县水上搜寻救助区域由省水上搜救中心提出划定方案，经省人民政府批准后公布，并报国家海上搜救中心备案。

[第 7 条 · 区域划定的行政程序 · 查看 Lean 形式化](江苏省水上搜寻救助条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域划定的行政程序。市、县区域划定由省水上搜救中心提出方案，省人民政府批准后公布，并向国家海上搜救中心备案。 -/
def designationComplete (proposal approval publishedAfterApproval filed : Bool) : Bool :=
  proposal && approval && publishedAfterApproval && filed

theorem completed_designation_requires_filing (proposal approval publishedAfterApproval : Bool) :
    designationComplete proposal approval publishedAfterApproval false = false := by
  simp [designationComplete]

example : designationComplete true true true true = true := by decide
example : designationComplete true false true true = false := by decide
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

### [江苏省水土保持条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第十七条　在水土流失重点预防区、重点治理区和水土保持规划确定的容易发生水土流失的其他区域开办基础设施建设、矿产资源开发、城镇建设、房地产开发、旅游开发等生产建设项目，生产建设单位应当编制水土保持方案，在项目开工前报水行政主管部门审批。但是，按照国家有关规定不再办理水土保持方案审批手续的除外。

[第 17 条 · 水土保持方案审批 · 查看 Lean 形式化](江苏省水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水土保持方案审批。规定区域内的生产建设项目须在开工前报批方案，国家规定免办审批的除外。 -/
def requiresPreconstructionApproval
    (inDesignatedArea isConstructionProject exemptByNationalRule : Bool) : Bool :=
  inDesignatedArea && isConstructionProject && !exemptByNationalRule

theorem nationalExemptionRemovesApprovalDuty (inDesignatedArea isConstructionProject : Bool) :
    requiresPreconstructionApproval inDesignatedArea isConstructionProject true = false := by
  cases inDesignatedArea <;> cases isConstructionProject <;> rfl

example : requiresPreconstructionApproval true true false = true := by decide
example : requiresPreconstructionApproval false true false = false := by decide
example : requiresPreconstructionApproval true true true = false := by decide
```

</details>

> 第二十九条　财政资金扶持建设的水土保持工程竣工后，水行政主管部门应当按照国家和省有关技术规范与要求组织验收，并建立档案，设立标志，明确管理主体。
> 水土保持工程设施的所有权人或者使用权人应当加强水土保持设施的管理，建立和完善运行管理制度，落实管理责任，建立管理台帐，做好日常维护，保证水土保持设施功能正常发挥。

[第 29 条 · 财政资金扶持工程的竣工管理 · 查看 Lean 形式化](江苏省水土保持条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政资金扶持工程的竣工管理。财政资金扶持建设的工程竣工后，水行政主管部门组织验收、建立档案、设立标志并明确管理主体。 -/
def satisfiesCompletionDuties
    (fiscallySupported completed inspected archived marked managerDesignated : Bool) : Bool :=
  !(fiscallySupported && completed) ||
    (inspected && archived && marked && managerDesignated)

theorem fundedCompletionRequiresArchive (inspected marked managerDesignated : Bool) :
    satisfiesCompletionDuties true true inspected false marked managerDesignated = false := by
  cases inspected <;> rfl

example : satisfiesCompletionDuties true true true true true true = true := by decide
example : satisfiesCompletionDuties true true true true true false = false := by decide
example : satisfiesCompletionDuties true false false false false false = true := by decide
```

</details>

### [江苏省水库管理条例](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3)

索引公布日 2023-03-30，施行日 2023-05-01。

> 第十六条　已建水库未注册登记的，管理单位应当在本条例实施后六个月内向水行政主管部门申报注册登记；新建水库的管理单位应当在工程竣工验收后三个月内向水行政主管部门申报注册登记。

[第 16 条 · 注册登记申报期限 · 查看 Lean 形式化](江苏省水库管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 注册登记申报期限。已建且未注册登记的水库自条例实施起六个月内申报，新建水库自竣工验收起三个月内申报。 -/
def filingWithinDeadline (newlyBuilt : Bool) (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ if newlyBuilt then 3 else 6

theorem new_reservoir_filing_late (months : Nat) (late : 3 < months) :
    ¬ filingWithinDeadline true months := by
  exact Nat.not_le_of_gt late

example : filingWithinDeadline false 6 := by
  unfold filingWithinDeadline
  decide
example : ¬ filingWithinDeadline true 4 := by
  unfold filingWithinDeadline
  decide
```

</details>

### [江苏省水文条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9)

索引公布日 2017-06-03，施行日 2017-07-01。

> 第二十四条　水文监测资料实行统一汇交制度。从事水文监测的单位应当按照下列规定汇交监测资料：
> （一）国家基本水文测站的当年监测资料由市水文机构整编后，于次年一月底前向省水文机构汇交；
> （二）其他从事水文监测的单位的当年水文监测资料由监测单位整编后，于次年二月底前向所在地市水文机构汇交。

[第 24 条 · 当年水文监测资料的汇交 · 查看 Lean 形式化](江苏省水文条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 当年水文监测资料的汇交。依国家基本水文测站与其他监测单位区分整编主体、截止月份和接收机构。月份编号从一开始，限定在次年。 -/
def hydrologySubmission (basicStation : Bool) (month : Nat)
    (compiledByCity receivedByProvince compiledByMonitor receivedByLocalCity : Bool) : Prop :=
  if basicStation then
    compiledByCity = true ∧ receivedByProvince = true ∧ 1 ≤ month ∧ month ≤ 1
  else
    compiledByMonitor = true ∧ receivedByLocalCity = true ∧ 1 ≤ month ∧ month ≤ 2

theorem basicStationSubmission (month : Nat) (compiledByCity receivedByProvince compiledByMonitor receivedByLocalCity : Bool)
    (h : hydrologySubmission true month compiledByCity receivedByProvince compiledByMonitor receivedByLocalCity) :
    compiledByCity = true ∧ receivedByProvince = true ∧ month = 1 := by
  unfold hydrologySubmission at h
  exact ⟨h.1, h.2.1, Nat.le_antisymm h.2.2.2 h.2.2.1⟩

example : hydrologySubmission false 2 false false true true := by
  unfold hydrologySubmission
  decide

example : ¬ hydrologySubmission true 2 true true false false := by
  unfold hydrologySubmission
  decide
```

</details>

> 第二十六条　编制重要规划、进行重点项目建设和水资源管理等使用的水文监测资料应当完整、可靠、一致。

[第 26 条 · 重要规划、重点项目建设或水资源管理中使用的水文监测资料 · 查看 Lean 形式化](江苏省水文条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重要规划、重点项目建设或水资源管理中使用的水文监测资料。所用资料须同时完整、可靠和一致。 -/
def hydrologyDataRequirement (specifiedUse complete reliable consistent : Bool) : Prop :=
  specifiedUse = true → complete = true ∧ reliable = true ∧ consistent = true

theorem inconsistencyPreventsCompliance (complete reliable : Bool) :
    ¬ hydrologyDataRequirement true complete reliable false := by
  intro h
  have inconsistent := (h rfl).2.2
  contradiction

example : hydrologyDataRequirement true true true true := by
  unfold hydrologyDataRequirement
  decide

example : ¬ hydrologyDataRequirement true true false true := by
  unfold hydrologyDataRequirement
  decide
```

</details>

### [江苏省水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十五条　新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当依法进行生态环境影响评价，并符合国家和省有关生态保护红线、生态环境准入清单、生态环境质量和资源利用的要求。

[第 15 条 · 建设项目和其他水上设施生态环境影响评价 · 查看 Lean 形式化](江苏省水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目和其他水上设施生态环境影响评价。新建、改建或扩建，且直接或间接向水体排污的建设项目和其他水上设施须依法进行生态环境影响评价。 -/
def article15AssessmentRequired (newBuild alteration expansion directDischarge indirectDischarge : Bool) : Bool :=
  (newBuild || alteration || expansion) && (directDischarge || indirectDischarge)

theorem indirectDischargeRequiresAssessment (newBuild alteration expansion directDischarge : Bool)
    (h : (newBuild || alteration || expansion) = true) :
    article15AssessmentRequired newBuild alteration expansion directDischarge true = true := by
  simp [article15AssessmentRequired, h]

example : article15AssessmentRequired false true false false true = true := by decide
example : article15AssessmentRequired false true false false false = false := by decide
```

</details>

> 第六十八条　实行地表水行政区界上下游水体断面水质交接责任制度。设区的市、县（市、区）人民政府应当保证河流交接断面水质达到控制目标要求。水质未达到控制目标要求的，责任方应当采取有效措施，限期达标。
> 以河流中心线为行政区划界限的共有河段，由相邻设区的市、县（市、区）人民政府共同承担保护责任并采取有效措施，确保水质达到目标要求。

[第 68 条 · 河流交接断面水质责任 · 查看 Lean 形式化](江苏省水污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河流交接断面水质责任。河流交接断面水质未达到控制目标的，由责任方采取有效措施并限期达标。 -/
def article68MeasuresRequired (isResponsible isTransferSection meetsTarget : Bool) : Bool :=
  isResponsible && isTransferSection && !meetsTarget

theorem missedSectionTargetRequiresMeasures :
    article68MeasuresRequired true true false = true := by decide

example : article68MeasuresRequired true true false = true := by decide
example : article68MeasuresRequired true true true = false := by decide
```

</details>

### [江苏省水资源管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef)

索引公布日 2025-01-14，施行日 2025-01-14。

> 第三十四条　直接从江河、湖泊、水库或者地下取用水资源的单位和个人，应当向水行政主管部门申领取水许可证，按照取水许可规定条件取水，并缴纳水资源费，取得取水权。
> 下列取水不需要办理取水许可：
> （一）农村集体经济组织及其成员使用本集体经济组织的水塘、水库中的水的；
> （二）家庭生活和零星散养、圈养畜禽饮用等少量取水的；
> （三）法律、行政法规规定的其他情形。
> 农业灌溉用水、农村改水可以按照省人民政府的规定暂缓征收或者减征水资源费。

[第 34 条 · 取水许可及豁免 · 查看 Lean 形式化](江苏省水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取水许可及豁免。直接从法定水源取水一般须办理许可，符合列举情形之一的除外。 -/
def permitRequired (directFromListedSource collectiveUsesOwnPondOrReservoir smallListedUse otherStatutoryException : Bool) : Bool :=
  directFromListedSource && !(collectiveUsesOwnPondOrReservoir || smallListedUse || otherStatutoryException)

theorem permitRequired_iff (direct collective small other : Bool) :
    permitRequired direct collective small other = true ↔
      direct = true ∧ collective = false ∧ small = false ∧ other = false := by
  cases direct <;> cases collective <;> cases small <;> cases other <;> decide

example : permitRequired true false false false = true := by decide
example : permitRequired true true false false = false := by decide
example : permitRequired true false true false = false := by decide
```

</details>

> 第三十五条　新建、改建、扩建的建设项目，需要申请取水许可的，建设单位应当向有审批权限的水行政主管部门提出取水许可申请。取水许可申请经水行政主管部门批准后，建设单位方可兴建取水工程或者设施。

[第 35 条 · 建设项目取水工程的许可前置要求 · 查看 Lean 形式化](江苏省水资源管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目取水工程的许可前置要求。新建、改建、扩建且须申领取水许可的项目，应先取得水行政主管部门的取水许可申请批准再兴建取水工程或者设施。 -/
def constructionBarred (isNewAlteredOrExpanded requiresPermit applicationApproved : Bool) : Bool :=
  isNewAlteredOrExpanded && requiresPermit && !applicationApproved

theorem constructionBarred_iff (project required approved : Bool) :
    constructionBarred project required approved = true ↔
      project = true ∧ required = true ∧ approved = false := by
  cases project <;> cases required <;> cases approved <;> decide

example : constructionBarred true true false = true := by decide
example : constructionBarred true true true = false := by decide
example : constructionBarred true false false = false := by decide
```

</details>

### [江苏省水路交通运输条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885)

索引公布日 2025-03-27，施行日 2025-03-27。

> 第十六条　需同时使用土地、港口岸线和水域的港口设施项目，其所需的土地、港口岸线、水域应当由同一主体使用，使用期限应当一致。

[第 16 条 · 同时使用三类资源的港口设施项目 · 查看 Lean 形式化](江苏省水路交通运输条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同时使用三类资源的港口设施项目。土地、港口岸线和水域由同一主体使用，使用期限一致。 -/
def Art16ResourceAgreement (landUser shoreUser waterUser landTerm shoreTerm waterTerm : Nat) : Prop :=
  landUser = shoreUser ∧ shoreUser = waterUser ∧
    landTerm = shoreTerm ∧ shoreTerm = waterTerm

theorem art16_land_water_agree (lu su wu lt st wt : Nat)
    (h : Art16ResourceAgreement lu su wu lt st wt) : lu = wu ∧ lt = wt :=
  ⟨h.1.trans h.2.1, h.2.2.1.trans h.2.2.2⟩

example : Art16ResourceAgreement 1 1 1 30 30 30 := by
  unfold Art16ResourceAgreement
  decide

example : ¬ Art16ResourceAgreement 1 1 1 30 30 20 := by
  unfold Art16ResourceAgreement
  decide
```

</details>

> 第五十二条　内河交通事故引起的损害赔偿争议，可以申请交通运输综合执法机构调解。已经起诉或者申请仲裁的，交通运输综合执法机构不受理调解申请；已经受理的，终止调解。

[第 52 条 · 内河交通事故损害赔偿争议调解 · 查看 Lean 形式化](江苏省水路交通运输条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 内河交通事故损害赔偿争议调解。当事人已经起诉或者申请仲裁的，未受理的调解申请不予受理，已经受理的终止调解。 -/
inductive Art52MediationAction where
  | refuseApplication
  | terminateMediation
  | noProceduralBar
  deriving DecidableEq

def art52MediationAction (litigation arbitration accepted : Bool) : Art52MediationAction :=
  if litigation || arbitration then
    if accepted then .terminateMediation else .refuseApplication
  else .noProceduralBar

theorem art52_arbitration_ends_pending_mediation (litigation : Bool) :
    art52MediationAction litigation true true = .terminateMediation := by
  cases litigation <;> rfl

example : art52MediationAction true false false = .refuseApplication := rfl

example : art52MediationAction false false true ≠ .terminateMediation := by
  decide
```

</details>

### [江苏省河道管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第三十条　在河道管理范围内确需建设跨河、穿河、穿堤、临河的建筑物、构筑物等工程设施的，其工程建设方案以及工程位置和界限应当经水行政主管部门批准，但由流域管理机构审批的除外。

[第 30 条 · 河道管理范围内确需建设的相关工程设施 · 查看 Lean 形式化](江苏省河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道管理范围内确需建设的相关工程设施。跨河、穿河、穿堤、临河的相关工程设施确需在河道管理范围内建设时，工程建设方案以及工程位置和界限应经水行政主管部门批准，由流域管理机构审批的除外。 -/
def requiresWaterAuthorityApproval
    (inManagedArea necessary specifiedFacility basinApproval : Bool) : Bool :=
  inManagedArea && necessary && specifiedFacility && !basinApproval

theorem basinApprovalExceptsWaterAuthorityRequirement
    (inManagedArea necessary specifiedFacility : Bool) :
    requiresWaterAuthorityApproval inManagedArea necessary specifiedFacility true = false := by
  simp [requiresWaterAuthorityApproval]

example : requiresWaterAuthorityApproval true true true false = true := by decide
example : requiresWaterAuthorityApproval true true true true = false := by decide
example : requiresWaterAuthorityApproval true false true false = false := by decide
```

</details>

> 第三十三条　建设单位或者个人应当自取得水行政主管部门批准文件之日起三年内开工建设；逾期未开工建设的，原批准文件失效，水行政主管部门应当予以注销。

[第 33 条 · 水行政主管部门批准文件逾期开工处理 · 查看 Lean 形式化](江苏省河道管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水行政主管部门批准文件逾期开工处理。以是否在批准之日起三年内开工以及是否已逾期为输入。逾期且未在期限内开工的，原批准文件失效，水行政主管部门应予注销。 -/
def expiresAndMustBeCancelled (deadlinePassed startedWithinThreeYears : Bool) : Bool :=
  deadlinePassed && !startedWithinThreeYears

theorem timelyStartPrecludesCancellationForDelay (deadlinePassed : Bool) :
    expiresAndMustBeCancelled deadlinePassed true = false := by
  simp [expiresAndMustBeCancelled]

example : expiresAndMustBeCancelled true false = true := by decide
example : expiresAndMustBeCancelled true true = false := by decide
example : expiresAndMustBeCancelled false false = false := by decide
```

</details>

### [江苏省法律援助条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c)

索引公布日 2024-09-27，施行日 2025-01-01。

> 第二十六条　申请法律援助应当有合理的请求以及事实依据。因经济困难申请代理、刑事辩护法律援助的，申请人应当按照国家规定提交下列材料：
> （一）法律援助申请表；
> （二）居民身份证或者其他有效身份证件，代为申请的还应当提交有代理权的材料；
> （三）经济困难状况说明；
> （四）与所申请法律援助事项有关的其他材料。

[第 26 条 · 法律援助申请及因经济困难申请代理、刑事辩护的材料 · 查看 Lean 形式化](江苏省法律援助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律援助申请及因经济困难申请代理、刑事辩护的材料。合理请求和事实依据是一般要求。因经济困难申请代理、刑事辩护时另核对申请表、身份和相关材料、经济困难说明，代办还需代理权材料。 -/
def meetsArticle26 (reasonable factBasis economic representationOrDefense form identity
    submittedByRepresentative authority statement related : Bool) : Bool :=
  reasonable && factBasis && (!(economic && representationOrDefense) ||
    (form && identity && (!submittedByRepresentative || authority) && statement && related))
theorem representative_without_authority_fails (reasonable factBasis form identity statement related : Bool) :
    meetsArticle26 reasonable factBasis true true form identity true false statement related = false := by
  cases reasonable <;> cases factBasis <;> cases form <;> cases identity <;> rfl
example : meetsArticle26 true true true true true true false false true true = true := by decide
example : meetsArticle26 true true true true true true true false true true = false := by decide
```

</details>

> 第四十一条　法律援助人员凭法律援助公函或者介绍信要求使用案卷材料、档案资料的，除涉及国家秘密等依法不得公开的资料外，有关机关、单位应当配合，并按照规定免收相关费用。

[第 41 条 · 法律援助人员使用案卷材料、档案资料 · 查看 Lean 形式化](江苏省法律援助条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律援助人员使用案卷材料、档案资料。持法律援助公函或者介绍信且资料可依法公开时，有关机关、单位应当配合并按规定免收相关费用。 -/
def cooperationAndFeeWaiverRequired (officialLetter introductionLetter legallyWithheld : Bool) : Bool :=
  (officialLetter || introductionLetter) && !legallyWithheld
theorem introduction_letter_suffices_for_document (withheld : Bool) :
    cooperationAndFeeWaiverRequired false true withheld = !withheld := rfl
example : cooperationAndFeeWaiverRequired true false false = true := by decide
example : cooperationAndFeeWaiverRequired true true true = false := by decide
```

</details>

### [江苏省洪泽湖保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十二条　相关设区的市、县（区）国土空间规划应当体现洪泽湖保护范围和水域岸线功能分类保护要求。
> 洪泽湖集水汇水区域生态保护红线划定、永久基本农田划定、城镇开发边界划定，应当服从防洪总体安排，预留防洪设施建设空间。

[第 12 条 · 第二款所列三类边界划定 · 查看 Lean 形式化](江苏省洪泽湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款所列三类边界划定。集水汇水区域内划定生态保护红线、永久基本农田或城镇开发边界时，须服从防洪总体安排并预留防洪设施建设空间。 -/
inductive PlanningBoundary where
  | ecologicalRedline | permanentFarmland | urbanDevelopment | other

def meetsFloodPlanningRequirements
    (boundary : PlanningBoundary) (inCatchment followsArrangement reservesSpace : Bool) : Bool :=
  match boundary with
  | .ecologicalRedline | .permanentFarmland | .urbanDevelopment =>
    !inCatchment || (followsArrangement && reservesSpace)
  | .other => true

theorem urbanBoundaryRequiresReservedSpace :
    meetsFloodPlanningRequirements .urbanDevelopment true true false = false := by rfl

example : meetsFloodPlanningRequirements .ecologicalRedline true true true = true := by decide
example : meetsFloodPlanningRequirements .permanentFarmland true false true = false := by decide
```

</details>

> 第五十二条　因污染洪泽湖环境、破坏生态造成他人损害的，侵权人应当依法承担侵权责任。
> 违反规定造成洪泽湖生态环境损害的，国家规定的机关或者法律规定的组织依法有权请求侵权人承担修复责任、赔偿损失和有关费用。

[第 52 条 · 第二款生态环境损害请求权 · 查看 Lean 形式化](江苏省洪泽湖保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款生态环境损害请求权。违反规定造成洪泽湖生态环境损害的，国家规定的机关或者法律规定的组织可依法提出生态环境损害请求。 -/
def mayClaimEcologicalRemedies
    (violatedRules causedEcologicalDamage stateDesignatedAuthority statutoryOrganization : Bool) : Bool :=
  violatedRules && causedEcologicalDamage && (stateDesignatedAuthority || statutoryOrganization)

theorem statutoryOrganizationMayClaim (stateDesignatedAuthority : Bool) :
    mayClaimEcologicalRemedies true true stateDesignatedAuthority true = true := by
  cases stateDesignatedAuthority <;> rfl

example : mayClaimEcologicalRemedies true true true false = true := by decide
example : mayClaimEcologicalRemedies true false true false = false := by decide
example : mayClaimEcologicalRemedies true true false false = false := by decide
```

</details>

### [江苏省测绘地理信息条例](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594)

索引公布日 2018-01-24，施行日 2018-05-01。

> 第二十六条　使用财政资金的测绘地理信息项目和涉及测绘地理信息的其他使用财政资金的项目，应当充分使用已有的适宜的测绘成果，不得重复测绘。
> 对前款所指项目，批准立项的有关部门应当在受理申请后五个工作日内书面征求同级测绘地理信息主管部门意见。测绘地理信息主管部门应当在五个工作日内提出书面意见。

[第 26 条 · 财政资金项目立项征询 · 查看 Lean 形式化](江苏省测绘地理信息条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政资金项目立项征询。对使用财政资金且涉及测绘地理信息的项目，立项部门在受理后五个工作日内书面征询同级主管部门意见。 -/
def projectConsultationTimely
    (publiclyFunded involvesSurveying written sameLevel : Bool) (workdays : Nat) : Bool :=
  publiclyFunded && involvesSurveying && written && sameLevel && (workdays <= 5)

theorem projectConsultationLate (workdays : Nat) (h : 5 < workdays) :
    projectConsultationTimely true true true true workdays = false := by
  simp [projectConsultationTimely, Nat.not_le.mpr h]

example : projectConsultationTimely true true true true 5 = true := by decide
example : projectConsultationTimely true true true false 4 = false := by decide
```

</details>

> 第六十一条　违反本条例第四十九条第二款规定，承包单位将测绘地理信息项目违法分包的，由测绘地理信息主管部门责令改正，没收违法所得，可以并处分包项目金额千分之五以上千分之十以下罚款；对使用财政资金的测绘地理信息项目，相关部门可以暂停财政资金拨付。

[第 61 条 · 违法分包并处罚款 · 查看 Lean 形式化](江苏省测绘地理信息条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法分包并处罚款。违法分包可并处罚款，金额介于分包项目金额千分之五至千分之十，含两个端点。 -/
def subcontractFineInRange (illegalSubcontract : Bool) (projectAmount fine : Nat) : Bool :=
  illegalSubcontract && (5 * projectAmount <= 1000 * fine) &&
    (1000 * fine <= 10 * projectAmount)

theorem subcontractFineAboveMaximum (projectAmount fine : Nat)
    (h : 10 * projectAmount < 1000 * fine) :
    subcontractFineInRange true projectAmount fine = false := by
  simp [subcontractFineInRange, Nat.not_le.mpr h]

example : subcontractFineInRange true 1000 5 = true := by decide
example : subcontractFineInRange true 1000 11 = false := by decide
```

</details>

### [江苏省海域使用管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第二十二条　对依法应当实行有偿使用的项目用海，同一宗海域有两个以上的单位或者个人申请海域使用权的，可以采用招标、拍卖等方式出让海域使用权。

[第 22 条 · 同一宗海域的项目用海出让 · 查看 Lean 形式化](江苏省海域使用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同一宗海域的项目用海出让。依法有偿使用的项目用海有两个以上申请人时，可以采用招标、拍卖等方式。 -/
def competitiveGrantPermitted (paidUse : Bool) (applicantCount : Nat) : Prop :=
  paidUse = true ∧ 2 ≤ applicantCount

theorem auctionPermittedForTwoApplicants : competitiveGrantPermitted true 2 := by
  unfold competitiveGrantPermitted
  decide

example : competitiveGrantPermitted true 5 := by
  unfold competitiveGrantPermitted
  decide

example : ¬ competitiveGrantPermitted true 1 := by
  unfold competitiveGrantPermitted
  decide

example : ¬ competitiveGrantPermitted false 3 := by
  unfold competitiveGrantPermitted
  decide
```

</details>

> 第二十六条　已批准使用的海域，海域使用权人一年以上未开发利用的，由自然资源行政主管部门责令开发利用；连续二年未开发利用的，由批准该海域使用权的人民政府收回海域使用权。

[第 26 条 · 已批准使用海域的连续闲置期限 · 查看 Lean 形式化](江苏省海域使用管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批准使用海域的连续闲置期限。满一个周年未开发利用触发责令开发利用，连续满两个周年触发收回海域使用权。 -/
def developmentOrderDue (approved : Prop) (completedUnusedYears : Nat) : Prop :=
  approved ∧ 1 ≤ completedUnusedYears

def revocationDue (approved : Prop) (completedUnusedYears : Nat) : Prop :=
  approved ∧ 2 ≤ completedUnusedYears

theorem revocationAtTwoYears (approved : Prop) (h : approved) :
    revocationDue approved 2 := ⟨h, Nat.le_refl 2⟩

example : developmentOrderDue True 1 ∧ ¬ revocationDue True 1 := by
  unfold developmentOrderDue revocationDue
  decide

example : ¬ developmentOrderDue True 0 ∧ revocationDue True 3 := by
  unfold developmentOrderDue revocationDue
  decide
```

</details>

### [江苏省海洋环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二十三条　沿海县级以上地方人民政府及其有关部门，在其组织编制的国土空间规划和区域、流域、海域的建设、开发利用规划的生态环境影响的篇章或者说明中，应当包括海洋生态环境影响评价的内容。
> 前款规定的规划草案，其生态环境影响的篇章或者说明中未包括海洋生态环境影响评价内容的，审批机关不予审批。

[第 23 条 · 规划草案审批 · 查看 Lean 形式化](江苏省海洋环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划草案审批。相关机关组织编制的指定规划须在环境影响篇章或说明中纳入海洋生态环境影响评价。 -/
def rejectPlan (coveredPlan hasAssessment : Bool) : Bool :=
  coveredPlan && !hasAssessment

theorem plan_rejection_requires_missing_assessment (coveredPlan hasAssessment : Bool)
    (h : rejectPlan coveredPlan hasAssessment = true) : hasAssessment = false := by
  cases coveredPlan <;> cases hasAssessment <;> simp_all [rejectPlan]

example : rejectPlan true false = true := by decide
example : rejectPlan true true = false := by decide
example : rejectPlan false false = false := by decide
```

</details>

> 第二十八条　海岸工程、海洋工程建设项目可能对海洋生态环境造成重大影响的，建设单位在报请批准生态环境影响报告书前，应当征求有关单位、专家和公众的意见。国家规定不予公开的情形除外。

[第 28 条 · 报告书报批前公众参与 · 查看 Lean 形式化](江苏省海洋环境保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告书报批前公众参与。可能有重大海洋生态环境影响的海岸或海洋工程须在报告书报批前征求意见，国家规定不予公开的除外。 -/
def consultBeforeSubmission (coveredProject majorImpactPossible nondisclosure : Bool) : Bool :=
  coveredProject && majorImpactPossible && !nondisclosure

theorem nondisclosure_exempts_consultation (coveredProject majorImpactPossible : Bool) :
    consultBeforeSubmission coveredProject majorImpactPossible true = false := by
  simp [consultBeforeSubmission]

example : consultBeforeSubmission true true false = true := by decide
example : consultBeforeSubmission true true true = false := by decide
example : consultBeforeSubmission true false false = false := by decide
```

</details>

### [江苏省海洋经济促进条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9)

索引公布日 2019-03-29，施行日 2019-06-01。

> 第二十二条　发挥高等院校、科研机构职能作用，推进海洋综合研究机构建设，鼓励和支持国家级科研机构在本省设立海洋科教基地，促进产学研融合。
> 引导涉海企业建立海洋科技研发中心，提高海洋科技创新能力。涉海企业承担国家重点实验室、国家技术创新中心等平台建设任务的，由相关专项资金给予一定支持。
> 沿海、沿江设区的市、县（市、区）人民政府、涉海开发区应当建设海洋经济众创空间，加快与互联网融合创新，扶持培育新型创业创新服务机构。

[第 22 条 · 第二款专项资金支持 · 查看 Lean 形式化](江苏省海洋经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款专项资金支持。涉海企业承担条文所列类型的国家级平台建设任务，由相关专项资金给予支持。 -/
def platformSupport (marineEnterprise coveredPlatformTask : Bool) : Bool :=
  marineEnterprise && coveredPlatformTask

theorem supportForPlatformTask : platformSupport true true = true := by decide

example : platformSupport false true = false := by decide
example : platformSupport true false = false := by decide
```

</details>

> 第二十九条　发展海洋经济应当严格执行生态保护红线制度，实行生态保护红线分类管控，建立和完善海洋环境保护区域限批制度。
> 生态脆弱和敏感区域、资源超载区域等限批区域，禁止新增除生态修复、污染治理外的工程建设项目。

[第 29 条 · 第二款限批区域新增工程 · 查看 Lean 形式化](江苏省海洋经济促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款限批区域新增工程。限批区域禁止新增工程建设项目，生态修复或污染治理工程属于例外。 -/
def restrictedAreaBan (restrictedArea newConstruction restoration pollutionControl : Bool) : Bool :=
  restrictedArea && newConstruction && !(restoration || pollutionControl)

theorem restrictedAreaExceptions (restoration pollutionControl : Bool)
    (exception : (restoration || pollutionControl) = true) :
    restrictedAreaBan true true restoration pollutionControl = false := by
  simp [restrictedAreaBan, exception]

example : restrictedAreaBan true true false false = true := by decide
example : restrictedAreaBan true true false true = false := by decide
```

</details>

### [江苏省消费者权益保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11)

索引公布日 2025-09-30，施行日 2025-09-30。

> 第十八条　未经消费者同意、请求，或者消费者明确表示拒绝的，经营者不得向其发送商业性信息或者拨打商业性推销电话。
> 消费者同意经营者向其发送商业性信息的，除双方另有约定外，不得增加消费者的费用。

[第 18 条 · 商业性信息与商业性推销电话 · 查看 Lean 形式化](江苏省消费者权益保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商业性信息与商业性推销电话。未经同意或请求，或者消费者明确拒绝的，经营者不得发送或拨打。 -/
def solicitationProhibited (consented requested refused : Bool) : Bool :=
  (!(consented || requested)) || refused

theorem refusalBarsSolicitation (consented requested : Bool) :
    solicitationProhibited consented requested true = true := by
  simp [solicitationProhibited]

example : solicitationProhibited false false false = true := by decide
example : solicitationProhibited false true false = false := by decide
```

</details>

> 第四十条　修理、加工业经营者应当在修理、加工前告知消费者所需要的零部件、材料、期限、费用等真实情况；不得偷换或者故意损坏零部件，使用的零部件和材料不得以次充好、以假充真；不得虚列修理、加工项目。
> 已经修理、加工的部位在三十日内出现质量问题的，经营者应当免费再修理、加工。国家有规定或者经营者与消费者有约定的，从其规定或者约定。

[第 40 条 · 已修理或加工部位的免费返工 · 查看 Lean 形式化](江苏省消费者权益保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已修理或加工部位的免费返工。已修理、加工的部位在三十日内出现质量问题，应当免费返工。国家有规定或者双方有约定的，从其规定或者约定。 -/
def defaultFreeRework (samePart qualityIssue nationalRule agreement : Bool)
    (elapsedDays : Nat) : Bool :=
  samePart && qualityIssue && decide (elapsedDays ≤ 30) && !nationalRule && !agreement

theorem freeReworkOnDayThirty :
    defaultFreeRework true true false false 30 = true := by decide

example : defaultFreeRework true true false false 15 = true := by decide
example : defaultFreeRework true true false false 31 = false := by decide
example : defaultFreeRework true true false true 30 = false := by decide
```

</details>

### [江苏省消防条例](https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61)

索引公布日 2023-01-12，施行日 2023-05-01。

> 第二十二条　符合条件的政府专职消防救援队登记为事业单位法人。政府专职消防救援队应当与国家综合性消防救援队伍实行统一指挥、统一纪律、统一训练、统一荣誉。
> 政府专职消防员实行员额管理和岗位等级任期制度，其工资待遇应当与专业技术能力和职业风险等相适应，享有各项社会保险、住房公积金等社会保障待遇。消防救援机构根据岗位需要，为政府专职消防员办理人身意外伤害保险。

[第 22 条 · 第二款末句 · 查看 Lean 形式化](江苏省消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款末句。消防救援机构以政府专职消防员的岗位需要为条件办理人身意外伤害保险 -/
def occupationalInsuranceRequired (governmentFullTime postNeedsInsurance : Bool) : Bool :=
  governmentFullTime && postNeedsInsurance

theorem insuranceForNeededPost (postNeedsInsurance : Bool) :
    occupationalInsuranceRequired true postNeedsInsurance = postNeedsInsurance := rfl

example : occupationalInsuranceRequired true true = true := by decide
example : occupationalInsuranceRequired true false = false := by decide
example : occupationalInsuranceRequired false true = false := by decide
```

</details>

> 第二十七条　本省按照国家和省有关规定建立健全尊崇消防救援职业的荣誉体系。
> 国家综合性消防救援队伍人员和政府专职消防员（以下统称消防救援人员）根据国家和省有关规定，享有职业荣誉、生活待遇、社会优待等职业保障。
> 消防救援人员因战因公牺牲、致残或者病故的，对其家属在住房、医疗、教育、就业等方面提供照顾和帮助。

[第 27 条 · 第三款 · 查看 Lean 形式化](江苏省消防条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。消防救援人员因战因公牺牲、致残或者病故的，其家属获得照顾和帮助 -/
def familySupportRequired (coveredPersonnel deathInService disability deathFromIllness : Bool) : Bool :=
  coveredPersonnel && (deathInService || disability || deathFromIllness)

theorem familySupportForListedCircumstances
    (deathInService disability deathFromIllness : Bool) :
    familySupportRequired true deathInService disability deathFromIllness =
      (deathInService || disability || deathFromIllness) := rfl

example : familySupportRequired true false false true = true := by decide
example : familySupportRequired true false false false = false := by decide
example : familySupportRequired false true false false = false := by decide
```

</details>

### [江苏省渔业港口和渔业船舶管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242)

索引公布日 2026-05-27，施行日 2026-05-27。

> 第五条　渔业港口规划应当根据国民经济和社会发展的需要编制，合理利用岸线资源，符合国土空间规划、流域综合规划，并与防洪规划、海上交通资源规划、生态环境保护有关规划以及法律、法规规定的其他有关规划相衔接、协调。
> 渔业港口规划包括渔业港口布局规划和渔业港口总体规划。

[第 5 条 · 渔业港口规划的编制要求 · 查看 Lean 形式化](江苏省渔业港口和渔业船舶管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 渔业港口规划的编制要求。编制规划时应考虑发展需要、合理利用岸线，符合国土空间规划和流域综合规划，并与相关规划衔接协调。 -/
def FisheryPortPlanningRequirements (development shoreline territorial basin coordination : Bool) : Prop :=
  development = true ∧ shoreline = true ∧ territorial = true ∧
    basin = true ∧ coordination = true

theorem fisheryPortPlanningFitsBothPlans {development shoreline territorial basin coordination : Bool}
    (h : FisheryPortPlanningRequirements development shoreline territorial basin coordination) :
    territorial = true ∧ basin = true :=
  ⟨h.2.2.1, h.2.2.2.1⟩

example : FisheryPortPlanningRequirements true true true true true := by
  unfold FisheryPortPlanningRequirements
  decide

example : ¬ FisheryPortPlanningRequirements true true true false true := by
  unfold FisheryPortPlanningRequirements
  decide
```

</details>

> 第三十三条　渔业船舶所有人应当持有渔业船网工具指标，取得渔业船舶检验证书、所有权登记证书、国籍证书，方可依法申领渔业捕捞许可证。

[第 33 条 · 申领捕捞许可证的前置凭证 · 查看 Lean 形式化](江苏省渔业港口和渔业船舶管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申领捕捞许可证的前置凭证。船舶所有人须持有船网工具指标，并取得检验、所有权登记和国籍证书。 -/
def FishingLicenceDocuments (quota inspection ownership nationality : Bool) : Prop :=
  quota = true ∧ inspection = true ∧ ownership = true ∧ nationality = true

theorem fishingLicenceRequiresOwnershipCertificate (quota inspection nationality : Bool) :
    ¬ FishingLicenceDocuments quota inspection false nationality := by
  intro h
  cases h.2.2.1

example : FishingLicenceDocuments true true true true := by
  unfold FishingLicenceDocuments
  decide

example : ¬ FishingLicenceDocuments true true true false := by
  unfold FishingLicenceDocuments
  decide
```

</details>

### [江苏省渔业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a)

索引公布日 2026-05-27，施行日 2026-05-27。

> 第六条　本省沿海“机动渔船底拖网禁渔区线”内侧海域、长江水域和太湖、滆湖、骆马湖、高邮湖、邵伯湖、宝应湖、洪泽湖等湖泊的渔业，由省人民政府渔业渔政主管部门及其所属的渔政渔港监督管理机构监督管理。
> 其他跨行政区域或者行政区域不明确的水域、滩涂渔业，可以由有关县级以上地方人民政府协商制定管理办法，明确监督管理机构，或者由共同上一级人民政府的渔业渔政主管部门及其所属的渔政渔港监督管理机构监督管理。

[第 6 条 · 第六条第二款 · 查看 Lean 形式化](江苏省渔业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六条第二款。其他跨行政区域或者行政区域不明确的水域、滩涂渔业适用该款的监督管理安排。 -/
def fallsUnderSecondParagraph (listed crosses unclear : Bool) : Bool :=
  !listed && (crosses || unclear)

theorem secondParagraphExcluded (listed crosses unclear : Bool) :
    fallsUnderSecondParagraph listed crosses unclear = false ↔
      listed = true ∨ (crosses = false ∧ unclear = false) := by
  cases listed <;> cases crosses <;> cases unclear <;> decide

example : fallsUnderSecondParagraph false false true = true := by decide
example : fallsUnderSecondParagraph true true false = false := by decide
```

</details>

> 第二十七条　从事渔业活动的受益单位和个人，均应当依法缴纳渔业资源增殖保护费。其征收和使用办法按照国家有关规定执行。
> 因水工建设、疏航、勘探、兴建锚地、爆破、排污、倾废等行为对渔业资源造成损失的，应当予以赔偿；对渔业水域生态环境造成损害的，应当采取补救措施，并依法予以补偿，对依法从事渔业生产的单位或者个人造成损失的，应当承担赔偿责任。

[第 27 条 · 第二十七条第二款 · 查看 Lean 形式化](江苏省渔业管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十七条第二款。对渔业水域生态环境造成损害的，应当采取补救措施并依法予以补偿。对依法从事渔业生产的单位或者个人造成损失的，应当承担赔偿责任。 -/
def ecologicalResponse (ecologicalDamage : Bool) : Bool × Bool :=
  (ecologicalDamage, ecologicalDamage)

def producerCompensation (lawfulProduction producerLoss : Bool) : Bool :=
  lawfulProduction && producerLoss

theorem ecologicalAndProducerObligations (damage lawful loss : Bool) :
    (ecologicalResponse damage = (true, true) ∧ producerCompensation lawful loss = true) ↔
      (damage = true ∧ lawful = true ∧ loss = true) := by
  cases damage <;> cases lawful <;> cases loss <;> decide

example : ecologicalResponse true = (true, true) ∧
    producerCompensation true true = true := by decide
example : producerCompensation false true = false := by decide
```

</details>

### [江苏省湖泊保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第六条　本省境内的洪泽湖、太湖、骆马湖、微山湖、里下河腹部地区湖泊湖荡、白马湖、高邮湖、宝应湖、邵伯湖、滆湖、长荡湖、石臼湖、固城湖，除水利部流域管理机构直接管理的外，由省水行政主管部门管理。
> 其他湖泊由设区的市、县（市、区，下同）水行政主管部门管理，城市市区内的湖泊按照现有管理权限进行管理。
> 跨行政区域的湖泊，由共同的上一级水行政主管部门或者其授权的水行政主管部门实施管理。

[第 6 条 · 第一款通常省级管理的范围 · 查看 Lean 形式化](江苏省湖泊保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款通常省级管理的范围。仅对所列湖泊在非跨行政区域且不由流域管理机构直接管理时适用第一款的省级管理分配 -/
def provincialLakeManagement (listed directlyManaged crossRegional : Bool) : Bool :=
  listed && !directlyManaged && !crossRegional

theorem listed_lake_provincial_scope (listed directlyManaged crossRegional : Bool) :
    provincialLakeManagement listed directlyManaged crossRegional = true ↔
      listed = true ∧ directlyManaged = false ∧ crossRegional = false := by
  cases listed <;> cases directlyManaged <;> cases crossRegional <;> decide

example : provincialLakeManagement true false false = true := by decide
example : provincialLakeManagement true true false = false := by decide
example : provincialLakeManagement true false true = false := by decide
```

</details>

> 第二十三条　城市规划区内或者风景名胜区内的湖泊的管理，法律、法规另有规定的，从其规定。

[第 23 条 · 特别规定的适用 · 查看 Lean 形式化](江苏省湖泊保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特别规定的适用。位于城市规划区或风景名胜区内且法律法规另有管理规定的，适用该特别规定 -/
def useSpecialLakeRules (inPlanningArea inScenicArea hasSpecialRules : Bool) : Bool :=
  (inPlanningArea || inScenicArea) && hasSpecialRules

theorem special_lake_rules_apply (inPlanningArea inScenicArea hasSpecialRules : Bool) :
    useSpecialLakeRules inPlanningArea inScenicArea hasSpecialRules = true ↔
      (inPlanningArea = true ∨ inScenicArea = true) ∧ hasSpecialRules = true := by
  cases inPlanningArea <;> cases inScenicArea <;> cases hasSpecialRules <;> decide

example : useSpecialLakeRules false true true = true := by decide
example : useSpecialLakeRules true true false = false := by decide
example : useSpecialLakeRules false false true = false := by decide
```

</details>

### [江苏省湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第四条　县级以上地方人民政府对本行政区域内的湿地保护负责，将湿地保护纳入国民经济和社会发展规划，加大湿地保护投入，加强湿地保护协调工作，研究解决湿地保护工作中的重大问题，并将开展湿地保护工作所需经费按照事权划分原则列入本级财政预算。
> 乡镇人民政府（街道办事处）组织群众做好湿地保护相关工作，村（居）民委员会依法予以协助。

[第 4 条 · 湿地保护经费 · 查看 Lean 形式化](江苏省湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地保护经费。县级以上地方政府按事权划分将湿地保护工作所需经费列入本级财政预算。 -/
def wetlandBudgetRequired (countyOrAbove wetlandWorkCost assignedToThisLevel : Bool) : Bool :=
  countyOrAbove && wetlandWorkCost && assignedToThisLevel

theorem budgetRequiredForAssignedWetlandCosts :
    wetlandBudgetRequired true true true = true := rfl

example : wetlandBudgetRequired true true false = false := rfl
example : wetlandBudgetRequired false true true = false := rfl
```

</details>

> 第十七条　省林业、标准化主管部门会同省自然资源、水行政、住房城乡建设、生态环境、农业农村主管部门，可以依法组织对湿地保护相关国家标准未作规定的事项制定地方标准并备案。

[第 17 条 · 湿地地方标准制定备案 · 查看 Lean 形式化](江苏省湿地保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地地方标准制定备案。国家标准未作规定的事项，由省林业、标准化主管部门会同列举主管部门依法组织制定地方标准并备案。 -/
def wetlandLocalStandardPermitted
    (nationalStandardCovers jointProvincialAction lawfulProcedure : Bool) : Bool :=
  !nationalStandardCovers && jointProvincialAction && lawfulProcedure

theorem localStandardForUncoveredMatter :
    wetlandLocalStandardPermitted false true true = true := rfl

example : wetlandLocalStandardPermitted true true true = false := rfl
example : wetlandLocalStandardPermitted false false true = false := rfl
```

</details>

### [江苏省燃气管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11)

索引公布日 2025-01-14，施行日 2025-01-14。

> 第五条　县级以上地方人民政府住房和城乡建设行政主管部门或者政府确定的行政主管部门（以下简称燃气主管部门）负责本行政区域内的燃气管理工作。
> 发展改革、教育、工业和信息化、公安、规划、生态环境、交通运输、商务、卫生健康、应急管理、市场监督管理、城市管理等主管部门以及消防救援机构，依据法律、法规和同级人民政府规定的职责分工，负责燃气管理的相关工作。

[第 5 条 · 燃气管理主管部门和协作部门 · 查看 Lean 形式化](江苏省燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气管理主管部门和协作部门。县级以上地方人民政府的行政主管部门由住建部门或者政府确定的部门担任，相关部门及消防救援机构按职责分工负责相关工作。 -/
def CompetentAgency (countyOrAbove housing designated : Bool) : Prop :=
  countyOrAbove = true ∧ (housing = true ∨ designated = true)

theorem competentAgencyIffHousingOrDesignated (housing designated : Bool) :
    CompetentAgency true housing designated ↔ housing = true ∨ designated = true := by
  simp [CompetentAgency]

example : CompetentAgency true false true := by simp [CompetentAgency]
example : ¬ CompetentAgency false true true := by simp [CompetentAgency]
```

</details>

### [江苏省爱国卫生条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3)

索引公布日 2013-09-27。

> 第五条　地方各级人民政府应当动员本行政区域内的单位和个人开展和参加爱国卫生工作，可以对爱国卫生工作中作出显著成绩的单位和个人给予表彰*、*奖励。

[第 5 条 · 显著成绩表彰奖励 · 查看 Lean 形式化](江苏省爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 显著成绩表彰奖励。地方各级人民政府可以对爱国卫生工作中取得显著成绩的单位和个人给予表彰、奖励。 -/
inductive Participant where
  | unit
  | individual

def recognitionPermitted (participant : Participant) (significantAchievement : Bool) : Bool :=
  match participant with
  | .unit | .individual => significantAchievement

theorem recognition_for_units_and_individuals (significant : Bool) :
    recognitionPermitted .unit significant = significant ∧
    recognitionPermitted .individual significant = significant := ⟨rfl, rfl⟩

example : recognitionPermitted .individual true = true := rfl
example : recognitionPermitted .unit false = false := rfl
```

</details>

> 第十七条　农村生活污水处理、公厕、生活垃圾收集和中转等卫生基础设施的用地布局和建设要求，应当纳入镇规划、乡规划、村庄规划。
> 县（市、区）人民政府以及乡镇人民政府、街道办事处应当统筹规划建设卫生基础设施，逐步实现城乡环境卫生服务一体化。

[第 17 条 · 农村卫生基础设施规划 · 查看 Lean 形式化](江苏省爱国卫生条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村卫生基础设施规划。镇规划、乡规划和村庄规划均应纳入用地布局和建设要求。 -/
def planIncludesRequirements (landLayout constructionRequirements : Bool) : Bool :=
  landLayout && constructionRequirements

def planningRequirementMet (townLand townConstruction townshipLand townshipConstruction
    villageLand villageConstruction : Bool) : Bool :=
  planIncludesRequirements townLand townConstruction &&
    planIncludesRequirements townshipLand townshipConstruction &&
    planIncludesRequirements villageLand villageConstruction

theorem all_plans_cover_land_and_construction (a b c d e f : Bool) :
    planningRequirementMet a b c d e f = true ↔
      a = true ∧ b = true ∧ c = true ∧ d = true ∧ e = true ∧ f = true := by
  simp [planningRequirementMet, planIncludesRequirements, Bool.and_eq_true, and_assoc]

example : planningRequirementMet true true true true true true = true := rfl
example : planningRequirementMet true true true true true false = false := rfl
```

</details>

### [江苏省物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第十三条　符合下列条件之一的，应当召开首次业主大会或者业主代表大会（以下统称业主大会）会议：
> （一）物业管理区域内房屋出售并交付使用的建筑面积达到百分之五十以上的；
> （二）物业管理区域内业主已入住户数的比例达到百分之五十以上的。

[第 13 条 · 物业管理区域内首次业主大会会议，两类比例以非零分母计算 · 查看 Lean 形式化](江苏省物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理区域内首次业主大会会议，两类比例以非零分母计算。已出售并交付的建筑面积比例或业主已入住户数比例达到百分之五十，任一项成立即应当召开。 -/
def article13RequiresFirstMeeting
    (soldAndDeliveredArea totalArea occupiedHouseholds totalHouseholds : Nat) : Bool :=
  (decide (0 < totalArea) && decide (totalArea ≤ 2 * soldAndDeliveredArea)) ||
    (decide (0 < totalHouseholds) && decide (totalHouseholds ≤ 2 * occupiedHouseholds))

theorem article13ExactHalfAreaSuffices (soldAndDeliveredArea occupiedHouseholds totalHouseholds : Nat)
    (positive : 0 < 2 * soldAndDeliveredArea) :
    article13RequiresFirstMeeting soldAndDeliveredArea (2 * soldAndDeliveredArea)
      occupiedHouseholds totalHouseholds = true := by
  simp [article13RequiresFirstMeeting, positive]

example : article13RequiresFirstMeeting 49 100 50 100 = true := by decide
example : article13RequiresFirstMeeting 49 100 49 100 = false := by decide
```

</details>

> 第三十二条　  住宅物业的建设单位，应当通过招投标的方式选聘物业服务企业。
> 投标人少于三个或者住宅规模建筑面积小于三万平方米的，经物业所在地的县（市、区）物业管理行政主管部门批准，可以采用协议方式选聘物业服务企业。
> 建设单位应当提供前期物业管理开办费，用于购买物业办公设备等固定资产。所购资产归全体业主所有，由物业服务企业使用。

[第 32 条 · 住宅物业建设单位选聘物业服务企业的协议方式例外 · 查看 Lean 形式化](江苏省物业管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅物业建设单位选聘物业服务企业的协议方式例外。投标人少于三人或住宅规模建筑面积小于三万平方米，且经物业所在地主管部门批准，可以协议选聘。 -/
def article32AllowsSelectionByAgreement
    (bidders : Nat) (residentialAreaBelow30000SquareMeters localAuthorityApproved : Bool) : Bool :=
  (decide (bidders < 3) || residentialAreaBelow30000SquareMeters) && localAuthorityApproved

theorem article32ExactThresholdsRequireBidding (localAuthorityApproved : Bool) :
    article32AllowsSelectionByAgreement 3 false localAuthorityApproved = false := by
  simp [article32AllowsSelectionByAgreement]

example : article32AllowsSelectionByAgreement 4 true true = true := by decide
example : article32AllowsSelectionByAgreement 2 false false = false := by decide
```

</details>

### [江苏省特种设备安全条例](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348)

索引公布日 2021-05-27，施行日 2021-05-27。

> 第十二条　进口特种设备的采购者应当在签订采购合同前，告知进口地设区的市特种设备安全监督管理部门。特种设备安全监督管理部门应当提供政策咨询和风险警示。

[第 12 条 · 进口采购者的签约前告知 · 查看 Lean 形式化](江苏省特种设备安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进口采购者的签约前告知。进口特种设备的采购者应在签约前告知进口地设区的市特种设备安全监督管理部门 -/
def importNoticeSatisfied (notifiedImportCityDepartment beforeSigning : Bool) : Bool :=
  notifiedImportCityDepartment && beforeSigning

theorem notice_after_contract_is_insufficient (notifiedImportCityDepartment : Bool) :
    importNoticeSatisfied notifiedImportCityDepartment false = false := by
  simp [importNoticeSatisfied]

example : importNoticeSatisfied true true = true := by decide
example : importNoticeSatisfied false true = false := by decide
```

</details>

> 第二十五条　在本省销售境外制造的电梯，制造单位没有在境内设立直销机构的，应当明确在境内注册的代理商，由代理商承担法律、法规规定的制造单位的安全责任。

[第 25 条 · 境外制造电梯的省内销售代理 · 查看 Lean 形式化](江苏省特种设备安全条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 境外制造电梯的省内销售代理。在江苏出售境外制造的电梯且制造单位未在境内设立直销机构时，应明确境内注册代理商，由代理商承担法律法规规定的制造单位责任 -/
def domesticAgencyRequirementSatisfied
    (provincialSale foreignManufacture domesticDirectSales identifiedDomesticAgent : Bool) :
    Bool :=
  !(provincialSale && foreignManufacture && !domesticDirectSales) || identifiedDomesticAgent

theorem unregistered_agent_fails_requirement :
    domesticAgencyRequirementSatisfied true true false false = false := by decide

example : domesticAgencyRequirementSatisfied true true false true = true := by decide
example : domesticAgencyRequirementSatisfied true true true false = true := by decide
example : domesticAgencyRequirementSatisfied true false false false = true := by decide
```

</details>

### [江苏省献血条例](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9)

索引公布日 2021-05-27，施行日 2021-05-27。

> 第三十一条　县级以上地方人民政府设立献血奖。符合下列情形之一的，由县级以上地方人民政府和红十字会给予表彰和奖励：
> （一）无偿献血量累计一千毫升以上的个人；
> （二）超额完成年度献血计划的单位；
> （三）在献血宣传、教育、组织动员以及采供血、医疗临床用血工作中成绩显著的单位和个人；
> （四）在医疗临床用血新技术的研究和推广中成绩显著的单位和个人；
> （五）对献血事业捐赠或者作出特殊贡献的单位和个人。

[第 31 条 · 第五项 · 查看 Lean 形式化](江苏省献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项。个人或者单位为献血事业作出捐赠或者特殊贡献的，属于表彰和奖励对象。 -/
def contributionRecognition (isIndividual isUnit donated specialContribution : Bool) : Prop :=
  (isIndividual = true ∨ isUnit = true) ∧ (donated = true ∨ specialContribution = true)

theorem recognition_for_contribution_iff (donated specialContribution : Bool) :
    contributionRecognition true false donated specialContribution ↔
      donated = true ∨ specialContribution = true := by
  simp [contributionRecognition]

example : contributionRecognition false true true false := by unfold contributionRecognition; decide
example : ¬ contributionRecognition true false false false := by unfold contributionRecognition; decide
```

</details>

> 第三十二条　在本省获得国家无偿献血奉献奖、无偿捐献造血干细胞奖和无偿献血志愿服务终身荣誉奖的个人，可以凭相关证件免费游览政府投资主办的公园、旅游风景区等场所，到政府举办的医疗机构就诊免交普通门诊诊察费，免费乘坐城市公共交通工具。
> 前款规定的国家奖项评出前，在本省无偿献血、无偿捐献造血干细胞、无偿献血志愿服务达到相关奖项标准的，享受前款规定的免费待遇。
> 设区的市、县（市、区)可以根据本地实际，制定本行政区域关爱献血者的具体措施。

[第 32 条 · 前两款所列免费乘坐城市公共交通和免费游览待遇 · 查看 Lean 形式化](江苏省献血条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前两款所列免费乘坐城市公共交通和免费游览待遇。在本省获得条文所列国家奖项的个人，凭相关证件享受两项待遇。在奖项评出前，在本省达到相关奖项标准的个人也享受两项待遇。 -/
def freePublicTravelOrAdmission
    (awardInProvince hasCredential awardPending meetsStandardInProvince : Bool) : Prop :=
  (awardInProvince = true ∧ hasCredential = true) ∨
  (awardPending = true ∧ meetsStandardInProvince = true)

theorem advance_access_iff (awardPending meetsStandardInProvince : Bool) :
    freePublicTravelOrAdmission false false awardPending meetsStandardInProvince ↔
      awardPending = true ∧ meetsStandardInProvince = true := by
  simp [freePublicTravelOrAdmission]

example : freePublicTravelOrAdmission true true false false := by unfold freePublicTravelOrAdmission; decide
example : freePublicTravelOrAdmission false false true true := by unfold freePublicTravelOrAdmission; decide
example : ¬ freePublicTravelOrAdmission false false false true := by unfold freePublicTravelOrAdmission; decide
```

</details>

### [江苏省生产经营单位安全风险管理条例](https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc)

索引公布日 2024-05-29，施行日 2024-11-01。

> 第七条　生产经营单位是安全风险管理的责任主体，应当将安全风险辨识、评估和管控作为安全生产管理的重要内容，并将其纳入本单位全员安全生产责任制，加强监督考核。
> 生产经营单位主要负责人对本单位安全风险管理全面负责。其他负责人对职责范围内的安全风险管理工作负责。
> 生产经营单位向职工大会或者职工代表大会报告安全生产工作，应当包括安全风险辨识、评估和管控情况。

[第 7 条 · 第三款 · 查看 Lean 形式化](江苏省生产经营单位安全风险管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。生产经营单位向职工大会或职工代表大会报告安全生产工作时，报告应当包括风险辨识、评估及管控情况。 -/
def staffReportComplies
    (toStaffAssembly toStaffRepresentatives identification assessment management : Bool) : Bool :=
  !(toStaffAssembly || toStaffRepresentatives) || (identification && assessment && management)

theorem staffReportRequiresAssessment (identification management : Bool) :
    staffReportComplies true false identification false management = false ∧
    staffReportComplies false true identification false management = false := by
  cases identification <;> cases management <;> decide

example : staffReportComplies true false true true true = true := by decide
example : staffReportComplies false true true true false = false := by decide
```

</details>

> 第十五条　生产经营单位应当按照要求填报较大以上安全风险信息；没有较大以上安全风险的，也应当按照要求进行确认。
> 生产经营单位主要负责人对本单位填报的安全风险信息的真实性、准确性负责，并签署安全风险报告承诺书，在填报安全风险信息时一并提交。

[第 15 条 · 第一款 · 查看 Lean 形式化](江苏省生产经营单位安全风险管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。有较大以上安全风险的单位应按要求填报信息，没有该等级风险的单位也应按要求确认。 -/
def reportingObligationMet (hasReportableRisk filedAsRequired confirmedAsRequired : Bool) : Bool :=
  if hasReportableRisk then filedAsRequired else confirmedAsRequired

theorem absenceRequiresConfirmation (filedAsRequired : Bool) :
    reportingObligationMet false filedAsRequired false = false := by
  rfl

example : reportingObligationMet false false true = true := by decide
example : reportingObligationMet true false true = false := by decide
```

</details>

### [江苏省生态公益林条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25)

索引公布日 2017-06-03，施行日 2017-07-01。

> 第七条　任何单位和个人都有保护生态公益林的义务，有权检举和制止破坏生态公益林的行为。
> 在生态公益林建设、保护和管理工作中成绩显著的单位和个人，地方各级人民政府应当给予表彰、奖励。

[第 7 条 · 表彰奖励 · 查看 Lean 形式化](江苏省生态公益林条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励。在生态公益林建设、保护和管理工作中成绩显著的单位或个人，地方各级人民政府应当给予表彰、奖励。 -/
inductive RecognitionCandidate where
  | organization | person

def recognitionRequired (candidate : RecognitionCandidate)
    (significantAchievementsInCoveredWork : Bool) : Bool :=
  match candidate with
  | .organization | .person => significantAchievementsInCoveredWork

theorem unitsAndPersonsSameRecognitionCriterion (significantAchievementsInCoveredWork : Bool) :
    recognitionRequired .organization significantAchievementsInCoveredWork =
      recognitionRequired .person significantAchievementsInCoveredWork := by
  rfl

example : recognitionRequired .organization true = true := by decide
example : recognitionRequired .person false = false := by decide
```

</details>

> 第二十条　因占用减少的国家级、省级生态公益林的面积，由所在地县级林业行政主管部门按照“占一补一”的原则，在本行政区域内组织异地恢复，本行政区域内异地恢复困难的，应当向上一级林业行政主管部门提出申请，由上一级林业行政主管部门在本级行政区域内组织异地恢复，异地恢复所需费用由提出申请的县（市、区）人民政府承担。

[第 20 条 · 占用后的异地恢复和经费 · 查看 Lean 形式化](江苏省生态公益林条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 占用后的异地恢复和经费。占用造成国家级、省级生态公益林面积减少时，按减少面积等量异地恢复。县域内恢复困难时，县级林业行政主管部门申请上一级林业行政主管部门在本级行政区域内组织恢复，费用由申请地县（市、区）人民政府承担。 -/
inductive RestorationPlan where
  | countyOrganized (area : Nat)
  | upperLevelOnCountyApplication (area : Nat) (applicantCountyPays : Bool)
  deriving DecidableEq

def restorationForAreaLost (lostArea : Nat) (countyRestorationDifficult : Bool) :
    Option RestorationPlan :=
  match lostArea with
  | 0 => none
  | area + 1 =>
      if countyRestorationDifficult then
        some (.upperLevelOnCountyApplication (area + 1) true)
      else
        some (.countyOrganized (area + 1))

theorem upwardRestorationPreservesAreaAndAssignsCost (lostArea : Nat) (positive : 0 < lostArea) :
    restorationForAreaLost lostArea true =
      some (.upperLevelOnCountyApplication lostArea true) := by
  cases lostArea with
  | zero => exact False.elim (Nat.not_lt_zero 0 positive)
  | succ area => rfl

example : restorationForAreaLost 7 true =
    some (.upperLevelOnCountyApplication 7 true) := by decide
example : restorationForAreaLost 7 false =
    some (.countyOrganized 7) := by decide
example : restorationForAreaLost 0 true = none := by decide
```

</details>

### [江苏省生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十七条　本省实施建设项目生态环境影响评价区域限批制度。对存在法律、法规和国家规定要求实施区域限批情形的区域，省生态环境主管部门应当暂停审批该区域新增重点污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表。

[第 17 条 · 第十七条区域限批暂停审批条件 · 查看 Lean 形式化](江苏省生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条区域限批暂停审批条件。规定要求区域限批且项目新增重点污染物排放总量时，省生态环境主管部门暂停审批环境影响报告书或报告表。 -/
inductive AssessmentDocument where
  | impactReport
  | impactForm
  | other

def regionalApprovalSuspended
    (regionalRestriction increasesKeyPollutants : Bool) (document : AssessmentDocument) : Bool :=
  regionalRestriction && increasesKeyPollutants &&
    (match document with
     | .impactReport | .impactForm => true
     | .other => false)

theorem regionalSuspensionTreatsReportAndFormAlike
    (regionalRestriction increasesKeyPollutants : Bool) :
    regionalApprovalSuspended regionalRestriction increasesKeyPollutants .impactReport =
      regionalApprovalSuspended regionalRestriction increasesKeyPollutants .impactForm := rfl

example : regionalApprovalSuspended true true .impactForm = true := by decide
example : regionalApprovalSuspended true false .impactReport = false := by decide
example : regionalApprovalSuspended true true .other = false := by decide
```

</details>

> 第二十六条　对突出生态环境问题查处不力和群众反映强烈的事项，省人民政府可以挂牌督办。对重大生态环境违法案件，上级生态环境主管部门可以挂牌督办。
> 挂牌督办情况按照规定向社会公开。

[第 26 条 · 第二十六条第一款挂牌督办权限 · 查看 Lean 形式化](江苏省生态环境保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十六条第一款挂牌督办权限。省人民政府可以挂牌督办突出生态环境问题查处不力且群众反映强烈的事项，上级生态环境主管部门可以挂牌督办重大生态环境违法案件。 -/
inductive ListingAuthority where
  | provincialGovernment
  | higherEnvironmentalDepartment

def canListForSupervision (authority : ListingAuthority)
    (inadequateHandling strongPublicReaction majorViolation : Bool) : Bool :=
  match authority with
  | .provincialGovernment => inadequateHandling && strongPublicReaction
  | .higherEnvironmentalDepartment => majorViolation

theorem provincialListingRequiresBothFindings
    (inadequateHandling strongPublicReaction majorViolation : Bool) :
    canListForSupervision .provincialGovernment inadequateHandling strongPublicReaction majorViolation = true ↔
      inadequateHandling = true ∧ strongPublicReaction = true := by
  simp [canListForSupervision]

example : canListForSupervision .provincialGovernment true true false = true := by decide
example : canListForSupervision .provincialGovernment true false true = false := by decide
example : canListForSupervision .higherEnvironmentalDepartment false false true = true := by decide
```

</details>

### [江苏省生活饮用水卫生监督条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6)

索引公布日 2024-09-27，施行日 2025-01-01。

> 第十八条　生产、销售的涉水产品应当依法取得卫生许可，国家规定不需要取得卫生许可的除外。涉水产品应当符合国家卫生标准和卫生规范。
> 禁止伪造、变造或者冒用涉水产品卫生许可批准文件、卫生安全检验报告和其他相关证明文件。

[第 18 条 · 涉水产品生产销售的卫生许可要求及国家规定例外 · 查看 Lean 形式化](江苏省生活饮用水卫生监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉水产品生产销售的卫生许可要求及国家规定例外。生产或销售涉水产品触发许可要求，但国家规定无需许可时除外 -/
def PermitRequired (produces sells nationalExemption : Bool) : Bool :=
  (produces || sells) && !nationalExemption

theorem nationalExemption_excludesPermitRequirement (produces sells : Bool) :
    PermitRequired produces sells true = false := by
  simp [PermitRequired]

example : PermitRequired false true false = true := by decide
example : PermitRequired true true true = false := by decide
example : PermitRequired false false false = false := by decide
```

</details>

> 第二十一条　涉水产品的标签和说明书应当符合下列规定：
> （一）标注产品的名称、生产日期或者生产批号、产品卫生许可批准文号以及生产企业信息、注意事项等内容；委托生产加工或者境外进口的，同时标注委托方或者进口总代理商信息。
> （二）标注卫生许可批准的技术参数。
> （三）不得标注具有防治疾病作用或者夸大功能的内容。
> （四）国家对涉水产品标签、说明书管理的其他规定。

[第 21 条 · 涉水产品标签和说明书中的日期或批号及附加主体信息 · 查看 Lean 形式化](江苏省生活饮用水卫生监督条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉水产品标签和说明书中的日期或批号及附加主体信息。日期和批号择一即可，委托生产加工或境外进口时还须标注相应主体信息 -/
def IdentificationFields
    (hasDate hasBatch commissioned imported hasPrincipal hasImporter : Bool) : Bool :=
  (hasDate || hasBatch) && (!commissioned || hasPrincipal) && (!imported || hasImporter)

theorem missingPrincipal_failsIdentification
    (hasDate hasBatch imported hasImporter : Bool) :
    IdentificationFields hasDate hasBatch true imported false hasImporter = false := by
  simp [IdentificationFields]

example : IdentificationFields false true true false true false = true := by decide
example : IdentificationFields true true true false false false = false := by decide
example : IdentificationFields true false false true false false = false := by decide
```

</details>

### [江苏省生物多样性保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十条　县级以上地方人民政府应当优先保护本行政区域内具有高自然价值、功能价值、经济价值、文化价值的典型生态系统，包括长江、太湖、淮河、京杭大运河、里下河湖荡、沿海滩涂等流域区域典型湿地生态系统，老山山脉、宁镇山脉、茅山山脉、宜溧山脉、云台山脉等低山丘陵区域典型森林生态系统，入海河口、海湾、海岛、牡蛎礁等典型海洋生态系统。

[第 10 条 · 典型生态系统优先保护的行政责任 · 查看 Lean 形式化](江苏省生物多样性保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 典型生态系统优先保护的行政责任。按行政层级、本行政区域和具备条文所指价值的典型生态系统判定本条行政责任。 -/
def owesPriorityProtection
    (countyOrAbove withinJurisdiction qualifiesAsTypicalEcosystem : Bool) : Bool :=
  countyOrAbove && withinJurisdiction && qualifiesAsTypicalEcosystem

theorem priorityProtectionRequiresLocalJurisdiction (level ecosystem : Bool) :
    owesPriorityProtection level false ecosystem = false := by
  simp [owesPriorityProtection]

example : owesPriorityProtection true true true = true := by decide
example : owesPriorityProtection false true true = false := by decide
```

</details>

> 第四十二条　县级以上地方人民政府每五年开展一次生物多样性本底调查，掌握本行政区域生物多样性现状，完善更新生物多样性本底数据。
> 省人民政府应当组织生态环境、农业农村、林业、自然资源、住房城乡建设（园林）等部门对生物多样性保护重点区域和重点保护野生动植物、外来入侵物种、生态环境质量指示物种等持续开展专项调查，定期发布调查报告。

[第 42 条 · 第一款本底调查职责与周期 · 查看 Lean 形式化](江苏省生物多样性保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款本底调查职责与周期。以距上次调查经过的整年数表示五年周期，县级以上地方人民政府达到该周期时应当开展本底调查。 -/
def baselineSurveyDue (countyOrAbove : Bool) (wholeYearsSinceSurvey : Nat) : Bool :=
  countyOrAbove && decide (5 ≤ wholeYearsSinceSurvey)

theorem baselineSurveyDueAtFiveYears :
    baselineSurveyDue true 5 = true := by decide

example : baselineSurveyDue true 4 = false := by decide
example : baselineSurveyDue false 7 = false := by decide
example : baselineSurveyDue true 7 = true := by decide
```

</details>

### [江苏省电力条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2)

索引公布日 2020-01-09，施行日 2020-05-01。

> 第九条　编制电力规划应当广泛征求政府部门、电力企业等有关单位、社会公众和专家的意见，进行科学评估论证，按照法定程序报经批准后实施。
> 任何单位和个人不得擅自变更电力规划；确需变更的，应当由原规划编制部门组织开展专题研究、评估论证，并报原批准机关批准。

[第 9 条 · 第二款 · 查看 Lean 形式化](江苏省电力条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。确需变更的，由原规划编制部门组织专题研究、评估论证，并报原批准机关批准。 -/
def planningChangeConditions (necessary studyByOriginalDepartment
    assessmentByOriginalDepartment approvalByOriginalAuthority : Bool) : Prop :=
  necessary = true ∧ studyByOriginalDepartment = true ∧
    assessmentByOriginalDepartment = true ∧ approvalByOriginalAuthority = true

theorem planningChangeRequiresOriginalApproval {necessary study assessment approval : Bool}
    (conditions : planningChangeConditions necessary study assessment approval) :
    approval = true :=
  conditions.2.2.2

example : planningChangeConditions true true true true := by
  unfold planningChangeConditions
  decide

example : ¬ planningChangeConditions true true false true := by
  unfold planningChangeConditions
  decide
```

</details>

> 第四十九条　供电企业不得有下列损害用户权益的行为：
> （一）无法律、法规依据，拒绝向用户供电；
> （二）在发电、供电系统正常的情况下中断向用户供电；
> （三）未按照国家电能质量标准供电；
> （四）未按照国家和省核准的电价、用电计量装置的记录计收电费；
> （五）对用户受电工程指定设计单位、施工单位和设备材料供应单位；
> （六）对用户投诉、咨询推诿塞责，不及时处理投诉、举报；
> （七）其他损害用户权益的行为。

[第 49 条 · 第四项 · 查看 Lean 形式化](江苏省电力条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项。供电企业计收电费须按照核准的电价与用电计量装置的记录。 -/
def prohibitedBilling (followsApprovedTariff followsMeterRecord : Bool) : Bool :=
  !(followsApprovedTariff && followsMeterRecord)

theorem billingAgainstMeterRecordIsProhibited (followsApprovedTariff : Bool) :
    prohibitedBilling followsApprovedTariff false = true := by
  cases followsApprovedTariff <;> rfl

example : prohibitedBilling true false = true := by decide
example : prohibitedBilling true true = false := by decide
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

### [江苏省知识产权促进和保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8)

索引公布日 2022-01-14，施行日 2022-04-26。

> 第三十五条　推行调查令制度。在知识产权诉讼和执行案件中，当事人因客观原因不能自行收集证据，经申请，人民法院可以签发调查令。被调查人应当根据调查令指定的调查内容及时提供有关证据。

[第 35 条 · 调查令签发条件 · 查看 Lean 形式化](江苏省知识产权促进和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查令签发条件。在知识产权诉讼或执行案件中，当事人因客观原因不能自行收集证据并提出申请时，人民法院可以签发调查令。 -/
def mayIssueInvestigationOrder
    (ipLitigation ipEnforcement objectiveInability applied : Bool) : Bool :=
  (ipLitigation || ipEnforcement) && objectiveInability && applied

theorem investigationOrderRequiresApplication (litigation enforcement inability applied : Bool)
    (h : mayIssueInvestigationOrder litigation enforcement inability applied = true) :
    applied = true := by
  cases litigation <;> cases enforcement <;> cases inability <;> cases applied <;>
    simp_all [mayIssueInvestigationOrder]

example : mayIssueInvestigationOrder false true true true = true := by rfl
example : mayIssueInvestigationOrder true false true false = false := by rfl
example : mayIssueInvestigationOrder true false false true = false := by rfl
```

</details>

> 第四十六条　禁止下列行为：
> 不以保护创新为目的的非正常专利申请；
> 不以使用为目的的恶意商标注册；
> （三）违反诚信原则的作品登记申请。
> 知识产权代理机构知道或者应当知道委托人存在前款规定情形的，不得接受委托。

[第 46 条 · 知识产权代理委托限制 · 查看 Lean 形式化](江苏省知识产权促进和保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权代理委托限制。委托人存在条文列举的任一禁止行为，且代理机构知道或应当知道时，不得接受委托。 -/
def representationProhibited
    (abnormalPatentWithoutInnovationPurpose maliciousTrademarkWithoutUsePurpose
      dishonestWorkRegistration actualKnowledge constructiveKnowledge : Bool) : Bool :=
  (abnormalPatentWithoutInnovationPurpose || maliciousTrademarkWithoutUsePurpose ||
    dishonestWorkRegistration) && (actualKnowledge || constructiveKnowledge)

theorem constructiveKnowledgeTriggersRefusal (patent trademark workRegistration knows : Bool)
    (h : (patent || trademark || workRegistration) = true) :
    representationProhibited patent trademark workRegistration knows true = true := by
  simp [representationProhibited, h]

example : representationProhibited false true false false true = true := by rfl
example : representationProhibited false true false false false = false := by rfl
example : representationProhibited false false false true true = false := by rfl
```

</details>

### [江苏省社会保险基金监督条例](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f)

索引公布日 2020-07-31，施行日 2020-07-31。

> 第三十一条　社会保险行政部门、财政部门、审计机关、税务机关对社会保险基金举报等问题线索，应当组织核查，符合立案条件的，应当及时立案。

[第 31 条 · 线索核查和立案 · 查看 Lean 形式化](江苏省社会保险基金监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 线索核查和立案。所列监督机关对社会保险基金问题线索组织核查，符合立案条件则应及时立案。 -/
def mustVerifyFundClue (listedAuthority hasFundClue : Bool) : Bool :=
  listedAuthority && hasFundClue

def mustFileFundCasePromptly (listedAuthority hasFundClue meetsFilingConditions : Bool) :
    Bool :=
  mustVerifyFundClue listedAuthority hasFundClue && meetsFilingConditions

theorem verificationDoesNotDependOnFiling :
    mustVerifyFundClue true true = true ∧
    mustFileFundCasePromptly true true false = false := by decide

example : mustFileFundCasePromptly true true true = true := by decide
example : mustFileFundCasePromptly true false true = false := by decide
```

</details>

> 第四十一条　社会保险费征收机构应当建立健全社会保险费征收检查制度，对参保单位下列事项开展重点检查，发现未足额缴纳社会保险费的，应当责令其限期缴纳或者补足，涉及缴费基数和人数等调整的，应当将相关信息提交社会保险经办机构重新核定：
> （一）缴费单位实际的职工工资总额与单位缴费基数之间的差异情况；
> （二）各险种缴费人数之间的差异情况；
> （三）长期拖欠社会保险费情况。

[第 41 条 · 未足额缴费后的处理 · 查看 Lean 形式化](江苏省社会保险基金监督条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未足额缴费后的处理。征收机构发现参保单位未足额缴费，应责令限期缴纳或补足。涉及缴费基数、人数等调整时，还应向经办机构提交相关信息重新核定。 -/
def mustOrderPaymentByDeadline (foundUnderpayment : Bool) : Bool :=
  foundUnderpayment

def mustReferForReassessment (foundUnderpayment adjustmentInvolved : Bool) : Bool :=
  foundUnderpayment && adjustmentInvolved

theorem referralRequiresPaymentOrder (foundUnderpayment adjustmentInvolved : Bool) :
    mustReferForReassessment foundUnderpayment adjustmentInvolved = true →
    mustOrderPaymentByDeadline foundUnderpayment = true := by
  cases foundUnderpayment <;> cases adjustmentInvolved <;> decide

example : mustReferForReassessment true true = true := by decide
example : mustReferForReassessment true false = false := by decide
```

</details>

### [江苏省社会保险费征缴条例](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160)

索引公布日 2020-07-31，施行日 2020-07-31。

> 第十四条　缴费单位有下列情况之一的，由社会保险经办机构依照国家规定核定其应当缴纳的社会保险费数额：
> （一）未依法申报社会保险费数额的；
> （二）不设置账簿的；
> （三）账簿账目混乱、原始凭证残缺不全，难以计算的；
> （四）拒不提供财务、劳动分配资料或者销毁账簿、凭证的；
> （五）申报的社会保险费数据与实际明显偏低，又无正当理由的。

[第 14 条 · 缴费单位社会保险费数额核定的触发条件 · 查看 Lean 形式化](江苏省社会保险费征缴条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 缴费单位社会保险费数额核定的触发条件。缴费单位有任一法定情形，由社会保险经办机构依照国家规定核定应缴费额。将本条第（三）项整体作为一个事实输入。 -/
def contributionAssessmentRequired (unlawfullyUndeclared missingBooks
    disorderAndIncompleteRecordsPreventCalculation refusesRecords destroysRecords
    materiallyUnderreported hasJustification : Bool) : Prop :=
  unlawfullyUndeclared = true ∨ missingBooks = true ∨
    disorderAndIncompleteRecordsPreventCalculation = true ∨ refusesRecords = true ∨
    destroysRecords = true ∨ (materiallyUnderreported = true ∧ hasJustification = false)

theorem justifiedLowDeclarationAloneDoesNotTriggerAssessment :
    ¬ contributionAssessmentRequired false false false false false true true := by
  unfold contributionAssessmentRequired
  decide

example : contributionAssessmentRequired false false false false false true false := by
  unfold contributionAssessmentRequired
  decide

example : contributionAssessmentRequired false true false false false false true := by
  unfold contributionAssessmentRequired
  decide

example : ¬ contributionAssessmentRequired false false false false false false false := by
  unfold contributionAssessmentRequired
  decide
```

</details>

> 第十九条　社会保险经办机构应当依法履行职责，认真审核缴费单位的缴费基数，不得不核、少核、漏核；做好个人账户的记录和管理工作；每年至少向缴费个人发送一次基本养老保险、基本医疗保险个人账户清单和失业保险缴费清单，反映缴费个人缴费年限和个人账户累计储存额；保存缴费和支付记录资料，并保证其完整、安全。
> 税务机关每年应当向缴费单位发送一次缴费清单。

[第 19 条 · 社会保险经办机构每年向缴费个人发送清单的最低频次 · 查看 Lean 形式化](江苏省社会保险费征缴条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会保险经办机构每年向缴费个人发送清单的最低频次。基本养老保险、基本医疗保险个人账户清单和失业保险缴费清单在同一年度均须至少发送一次。 -/
def annualIndividualStatementMinimum (pensionStatements medicalStatements
    unemploymentStatements : Nat) : Prop :=
  1 ≤ pensionStatements ∧ 1 ≤ medicalStatements ∧ 1 ≤ unemploymentStatements

theorem missingUnemploymentStatementPreventsCompliance (pensionStatements medicalStatements : Nat) :
    ¬ annualIndividualStatementMinimum pensionStatements medicalStatements 0 := by
  intro compliant
  exact (by decide : ¬ 1 ≤ 0) compliant.2.2

example : annualIndividualStatementMinimum 1 1 1 := by
  unfold annualIndividualStatementMinimum
  decide

example : ¬ annualIndividualStatementMinimum 2 0 2 := by
  unfold annualIndividualStatementMinimum
  decide
```

</details>

### [江苏省社会信用条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036)

索引公布日 2025-01-14，施行日 2025-01-14。

> 第二十七条　认定失信行为应当以下列具有法律效力的文书为依据：
> （一）生效的裁判文书、仲裁文书；
> （二）行政处罚、行政强制、行政裁决等行政行为决定文书；
> （三）法律、法规或者国家有关文件规定可以作为认定失信行为依据的其他文书。

[第 27 条 · 认定失信行为的文书依据 · 查看 Lean 形式化](江苏省社会信用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 认定失信行为的文书依据。认定失信行为须依据具有法律效力的裁判或仲裁文书、行政行为决定文书，或者法律、法规或国家有关文件规定可用的其他文书。 -/
inductive CreditDocumentKind where
  | judgmentOrArbitration
  | administrativeDecision
  | other

def creditDocumentQualifies (kind : CreditDocumentKind)
    (legallyEffective authorizedOther : Bool) : Bool :=
  legallyEffective && (match kind with
    | .judgmentOrArbitration | .administrativeDecision => true
    | .other => authorizedOther)

theorem otherDocumentRequiresAuthorization (legallyEffective : Bool) :
    creditDocumentQualifies .other legallyEffective false = false := by
  cases legallyEffective <;> decide

example : creditDocumentQualifies .administrativeDecision true false = true := by decide
example : creditDocumentQualifies .judgmentOrArbitration false true = false := by decide
```

</details>

> 第三十六条　纳入地方公共信用信息补充目录的失信信息应当限制在下列范围：
> （一）行政处罚、行政强制、行政裁决等行政行为中反映信用主体违法失信的信息；
> （二）在信用承诺中虚假承诺或者不履行承诺的信息；
> （三）提供虚假材料、隐瞒事实真相、瞒报谎报信息等弄虚作假行为的信息；
> （四）违反诚信执业相关规范造成不良影响的信息；
> （五）拒不履行生效法律文书确定义务的信息；
> （六）地方性法规规定的其他失信行为的信息。

[第 36 条 · 纳入地方公共信用信息补充目录的失信信息范围 · 查看 Lean 形式化](江苏省社会信用条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纳入地方公共信用信息补充目录的失信信息范围。信息须属于本条六类范围之一。违反诚信执业规范须造成不良影响，拒不履行的义务须由生效法律文书确定。 -/
def supplementalCatalogScope
    (administrativeRecord brokenCreditCommitment falsification professionalBreach
      adverseImpact refusedEffectiveLegalDuty otherLocalStatutoryAct : Bool) : Bool :=
  administrativeRecord || brokenCreditCommitment || falsification ||
    (professionalBreach && adverseImpact) || refusedEffectiveLegalDuty ||
    otherLocalStatutoryAct

theorem professionalBreachRequiresAdverseImpact (professionalBreach adverseImpact : Bool) :
    supplementalCatalogScope false false false professionalBreach adverseImpact false false =
      (professionalBreach && adverseImpact) := by
  cases professionalBreach <;> cases adverseImpact <;> decide

example : supplementalCatalogScope false false false true true false false = true := by decide
example : supplementalCatalogScope false false false true false false false = false := by decide
```

</details>

### [江苏省社会治安综合治理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687)

索引公布日 1991-12-13，施行日 1991-12-10。

> 第二十九条　国家工作人员和企业事业单位职工因同违法犯罪行为作斗争误工的，视同出勤；致伤致残的，按工伤处理；死亡但不符合批准烈士条件的，按因公牺牲处理。
> 其他公民因同违法犯罪行为作斗争致伤或者死亡但不符合批准烈士条件的，其治疗、生活补助和家属的抚恤费用由当地人民政府负责解决，致残符合评残条件的，按照国家有关参战残废民兵民工的规定办理。
> 对同违法犯罪行为作斗争作出贡献或者致残尚有工作能力的待业人员，劳动、民政等部门应当优先安置其就业。

[第 29 条 · 第二款的优先就业安置 · 查看 Lean 形式化](江苏省社会治安综合治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的优先就业安置。待业人员符合该款贡献条件，或因该款情形致残且尚有工作能力，由劳动、民政等部门优先安置就业。 -/
def priorityEmployment (unemployed qualifyingContribution qualifyingDisability
    retainsWorkCapacity : Bool) : Prop :=
  unemployed = true ∧
    (qualifyingContribution = true ∨
      (qualifyingDisability = true ∧ retainsWorkCapacity = true))

theorem contributionQualifies (disability capacity : Bool) :
    priorityEmployment true true disability capacity := by
  exact ⟨rfl, Or.inl rfl⟩

example : priorityEmployment true false true true := by
  unfold priorityEmployment
  decide

example : ¬ priorityEmployment true false true false := by
  unfold priorityEmployment
  decide

example : ¬ priorityEmployment false true true true := by
  unfold priorityEmployment
  decide
```

</details>

> 第三十一条　社会治安综合治理工作责任，应当同单位和个人的政治荣誉、经济利益紧密结合，并作为考核政绩、评选先进的重要依据。

[第 31 条 · 政绩考核与先进评选的行政要求 · 查看 Lean 形式化](江苏省社会治安综合治理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政绩考核与先进评选的行政要求。工作责任应同时与政治荣誉和经济利益紧密结合，并作为政绩考核及先进评选的重要依据。 -/
def responsibilityAssessment (honorLinked interestsLinked usedForPerformance
    usedForRecognition : Bool) : Prop :=
  honorLinked = true ∧ interestsLinked = true ∧
    usedForPerformance = true ∧ usedForRecognition = true

theorem bothAssessmentUsesRequired (performance recognition : Bool) :
    responsibilityAssessment true true performance recognition ↔
      performance = true ∧ recognition = true := by
  simp [responsibilityAssessment]

example : responsibilityAssessment true true true true := by
  unfold responsibilityAssessment
  decide

example : ¬ responsibilityAssessment true true true false := by
  unfold responsibilityAssessment
  decide
```

</details>

### [江苏省社会科学普及促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648)

索引公布日 2016-07-29。

> 第十三条　工会、共青团、妇联、科协等团体应当按照本地区社会科学普及规划和工作计划，根据工作对象的特点开展社会科学普及活动。

[第 13 条 · 相关团体的普及活动 · 查看 Lean 形式化](江苏省社会科学普及促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关团体的普及活动。活动遵循本地区普及规划、工作计划并考虑对象特点 -/
def groupActivityComplies (regionalPlan workPlan audienceFit : Bool) : Prop :=
  regionalPlan = true ∧ workPlan = true ∧ audienceFit = true

theorem missingWorkPlanFails (regionalPlan audienceFit : Bool) :
    ¬ groupActivityComplies regionalPlan false audienceFit := by
  intro h
  cases h.2.1

example : groupActivityComplies true true true := by unfold groupActivityComplies; decide
example : ¬ groupActivityComplies true true false := by unfold groupActivityComplies; decide
```

</details>

> 第二十七条　社会科学普及经费和社会组织、个人资助社会科学普及事业的财产，应当用于社会科学普及事业，任何单位和个人不得挤占、截留、挪用。

[第 27 条 · 普及经费及资助财产 · 查看 Lean 形式化](江苏省社会科学普及促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普及经费及资助财产。财产应当用于社会科学普及事业，同时不得挤占、截留或挪用 -/
def useComplies (forPopularization encroached withheld diverted : Bool) : Prop :=
  forPopularization = true ∧ encroached = false ∧ withheld = false ∧ diverted = false

theorem withholdingFails (forPopularization encroached diverted : Bool) :
    ¬ useComplies forPopularization encroached true diverted := by
  intro h
  cases h.2.2.1

example : useComplies true false false false := by unfold useComplies; decide
example : ¬ useComplies false false false false := by unfold useComplies; decide
```

</details>

### [江苏省社区矫正工作条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d)

索引公布日 2023-09-27，施行日 2024-01-01。

> 第四条　县级以上地方人民政府对本行政区域内社区矫正工作负责，将社区矫正工作纳入国民经济和社会发展规划，健全完善社区矫正工作体制机制，保障社区矫正工作场所、人员和经费，鼓励和支持社会力量参与社区矫正工作。
> 乡镇人民政府、街道办事处按照职责做好社区矫正相关工作。

[第 4 条 · 县级以上地方人民政府的规划和资源保障 · 查看 Lean 形式化](江苏省社区矫正工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上地方人民政府的规划和资源保障。县级以上地方人民政府应将社区矫正工作纳入发展规划，并保障场所、人员和经费。 -/
def planningAndResourcesProvided (inPlan premises staff funding : Bool) : Prop :=
  inPlan = true ∧ premises = true ∧ staff = true ∧ funding = true

theorem planning_and_resources_include_staff_and_funding
    (inPlan premises staff funding : Bool)
    (provided : planningAndResourcesProvided inPlan premises staff funding) :
    staff = true ∧ funding = true :=
  provided.2.2

example : planningAndResourcesProvided true true true true := by unfold planningAndResourcesProvided; decide
example : ¬ planningAndResourcesProvided true true true false := by unfold planningAndResourcesProvided; decide
```

</details>

> 第十二条　社区矫正机构工作人员、社区矫正专职社会工作者应当严格遵守宪法和法律，忠于职守，严守纪律，清正廉洁。
> 社区矫正机构工作人员、社区矫正专职社会工作者和其他参与社区矫正工作的人员，依法开展社区矫正工作，其人身安全和职业尊严受法律保护。

[第 12 条 · 依法开展社区矫正工作的人员权益 · 查看 Lean 形式化](江苏省社区矫正工作条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法开展社区矫正工作的人员权益。依法开展社区矫正工作的机构工作人员、专职社会工作者和其他参与人员的人身安全和职业尊严受法律保护。 -/
def workerProtectionApplies
    (agencyWorker dedicatedSocialWorker otherParticipant lawfulWork : Bool) : Prop :=
  lawfulWork = true ∧
    (agencyWorker = true ∨ dedicatedSocialWorker = true ∨ otherParticipant = true)

theorem lawful_other_participant_is_covered
    (agencyWorker dedicatedSocialWorker otherParticipant lawfulWork : Bool)
    (participates : otherParticipant = true) (lawful : lawfulWork = true) :
    workerProtectionApplies agencyWorker dedicatedSocialWorker otherParticipant lawfulWork :=
  ⟨lawful, Or.inr (Or.inr participates)⟩

example : workerProtectionApplies false false true true := by unfold workerProtectionApplies; decide
example : ¬ workerProtectionApplies false false false true := by unfold workerProtectionApplies; decide
example : ¬ workerProtectionApplies true false false false := by unfold workerProtectionApplies; decide
```

</details>

### [江苏省禁毒条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8)

索引公布日 2019-03-29，施行日 2019-05-01。

> 第十二条　司法行政部门负责组织、指导、检查禁毒法律、法规的宣传教育工作，将其纳入法制宣传教育规划。
> 公安、民政、司法行政等部门应当指导基层组织将禁毒宣传教育纳入社区建设和管理内容。

[第 12 条 · 第一款普法宣传 · 查看 Lean 形式化](江苏省禁毒条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款普法宣传。司法行政部门负责组织、指导、检查相关法律法规宣传教育，并将其纳入法制宣传教育规划 -/
def publicityDutiesFulfilled
    (organized guided inspected includedInPlan : Bool) : Bool :=
  organized && guided && inspected && includedInPlan

theorem planningIsRequired (organized guided inspected : Bool) :
    publicityDutiesFulfilled organized guided inspected false = false := by
  simp [publicityDutiesFulfilled]

example : publicityDutiesFulfilled true true true true = true := rfl
example : publicityDutiesFulfilled true false true true = false := rfl
```

</details>

> 第四十八条　戒毒人员在强制隔离戒毒期间的生活费用、医疗费用等，按照国家和省有关规定执行。
> 县级以上地方人民政府应当对戒毒药物维持治疗工作所需费用给予补助。

[第 48 条 · 第二款财政补助 · 查看 Lean 形式化](江苏省禁毒条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款财政补助。县级以上地方人民政府对条文所列工作所需费用负有补助义务 -/
def subsidyDuty (localGovernment atLeastCountyLevel necessaryExpense : Bool) : Bool :=
  localGovernment && atLeastCountyLevel && necessaryExpense

theorem subsidyForRequiredCosts (necessaryExpense : Bool) :
    subsidyDuty true true necessaryExpense = necessaryExpense := rfl

example : subsidyDuty true true true = true := rfl
example : subsidyDuty true false true = false := rfl
example : subsidyDuty true true false = false := rfl
```

</details>

### [江苏省科学技术普及条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1)

索引公布日 2001-10-30。

> 第十六条　企业应当采取多种形式对全体职工进行各类科普教育；结合技术革新、新产品开发和新技术、新工艺推广应用，组织开展职工岗位技能培训、技术竞赛等活动。

[第 16 条 · 企业职工科普教育与技能活动 · 查看 Lean 形式化](江苏省科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业职工科普教育与技能活动。企业须以多种形式对全体职工开展各类科普教育，并结合相关技术和产品活动组织岗位技能培训、技术竞赛等活动。 -/
def employeeOutreach (multipleFormats allEmployees variedEducation linkedSkillsActivities : Bool) :
    Prop :=
  multipleFormats = true ∧ allEmployees = true ∧ variedEducation = true ∧
    linkedSkillsActivities = true

theorem employeeOutreachWithSkills_iff
    (multipleFormats allEmployees variedEducation : Bool) :
    employeeOutreach multipleFormats allEmployees variedEducation true ↔
      multipleFormats = true ∧ allEmployees = true ∧ variedEducation = true := by
  simp [employeeOutreach]

example : employeeOutreach true true true true := by
  simp [employeeOutreach]

example : ¬ employeeOutreach true false true true := by
  simp [employeeOutreach]
```

</details>

> 第三十一条　政府有关部门、社会团体和企业事业单位应当安排必要的人力、物力和财力用于科普工作，保证科普事业的发展。

[第 31 条 · 科普工作资源配置 · 查看 Lean 形式化](江苏省科学技术普及条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科普工作资源配置。政府有关部门、社会团体和企业事业单位须安排必要的人力、物力和财力用于科普工作。 -/
def scienceOutreachResources (staff materials funding : Bool) : Prop :=
  staff = true ∧ materials = true ∧ funding = true

theorem scienceOutreachMaterialResourcesRequired (staff materials funding : Bool)
    (compliant : scienceOutreachResources staff materials funding) : materials = true :=
  compliant.2.1

example : scienceOutreachResources true true true := by
  simp [scienceOutreachResources]

example : ¬ scienceOutreachResources true false true := by
  simp [scienceOutreachResources]
```

</details>

### [江苏省科学技术进步条例](https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2)

索引公布日 2023-01-12，施行日 2023-03-01。

> 第二十二条　利用财政性资金设立的科学技术研究开发机构、高等学校以市场委托方式取得的横向委托项目经费，实行有别于纵向科研项目经费的管理方式，可以自主确定使用范围和标准以及分配方式，且作为项目评估评审或者审计检查等依据。

[第 22 条 · 横向委托项目经费的自主确定权限 · 查看 Lean 形式化](江苏省科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 横向委托项目经费的自主确定权限。对以财政性资金设立的科研开发机构和高校，市场委托取得的横向项目经费可自主确定使用范围、标准和分配方式。 -/
def MaySetFundingTerms
    (researchInstitution university publiclyEstablished marketCommission horizontalProject : Bool) : Bool :=
  (researchInstitution || university) && publiclyEstablished && marketCommission && horizontalProject

theorem marketCommissionAloneDoesNotQualify (researchInstitution university : Bool) :
    MaySetFundingTerms researchInstitution university false true true = false := by
  cases researchInstitution <;> cases university <;> rfl

example : MaySetFundingTerms false true true true true = true := by decide
example : MaySetFundingTerms true false true false true = false := by decide
```

</details>

> 第七十四条　县级以上地方人民政府在科技创新规划和重大政策制定、科学技术重大项目确定等决策过程中，应当听取科学技术人员的意见，发挥智库作用，扩大公众参与，开展风险评估，鼓励建立意见反馈机制。

[第 74 条 · 县级以上地方政府科技决策中的公众参与等义务 · 查看 Lean 形式化](江苏省科学技术进步条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上地方政府科技决策中的公众参与等义务。科技创新规划、重大政策或者科学技术重大项目等决策应听取科技人员意见、发挥智库作用、扩大公众参与并开展风险评估。 -/
def MeetsDecisionDuties
    (countyOrHigherGovernment coveredDecision heardExperts usedThinkTanks
      expandedPublicParticipation assessedRisk : Bool) : Bool :=
  !(countyOrHigherGovernment && coveredDecision) ||
    (heardExperts && usedThinkTanks && expandedPublicParticipation && assessedRisk)

theorem missingRiskAssessmentLeavesDutyUnmet :
    MeetsDecisionDuties true true true true true false = false := by decide

example : MeetsDecisionDuties true true true true true true = true := by decide
example : MeetsDecisionDuties true true false true true true = false := by decide
```

</details>

### [江苏省粮食流通条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101)

索引公布日 2025-01-14，施行日 2025-01-14。

> 第十条　从事粮食收购的经营主体，应当具备与其收购粮食品种、数量相适应的能力。
> 从事粮食收购的企业，应当向收购地的县级人民政府粮食部门备案企业名称、地址、负责人以及仓储设施等信息，备案内容发生变化的，应当及时变更备案。

[第 10 条 · 粮食收购企业备案更新义务 · 查看 Lean 形式化](江苏省粮食流通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 粮食收购企业备案更新义务。从事粮食收购的企业向收购地县级粮食部门备案，备案内容变化时应及时变更。 -/
def initialPurchaseFilingRequired (isEnterprise purchasesGrain : Bool) : Bool :=
  isEnterprise && purchasesGrain

def purchaseFilingUpdateRequired
    (isEnterprise purchasesGrain filingContentsChanged : Bool) : Bool :=
  initialPurchaseFilingRequired isEnterprise purchasesGrain && filingContentsChanged

theorem purchaseFilingUpdate_implies_initialScope
    (enterprise purchaser changed : Bool)
    (h : purchaseFilingUpdateRequired enterprise purchaser changed = true) :
    initialPurchaseFilingRequired enterprise purchaser = true :=
  (Bool.and_eq_true_iff.mp h).1

example : purchaseFilingUpdateRequired true true true = true := by decide
example : purchaseFilingUpdateRequired true true false = false := by decide
```

</details>

> 第四十五条　从事粮食收购、加工、销售的规模以上经营主体，应当执行特定情况下的粮食库存量。具体标准和实施时间由省粮食部门提出，报省人民政府批准后向社会公布并实施。

[第 45 条 · 特定情形粮食库存标准义务范围 · 查看 Lean 形式化](江苏省粮食流通条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定情形粮食库存标准义务范围。特定情形下，规模以上从事粮食收购、加工或销售的经营主体应执行粮食库存量要求。特定情形是否适用作为输入。 -/
def stockQuantityRequired
    (aboveSize applicableSituation purchases processes sells : Bool) : Bool :=
  aboveSize && applicableSituation && (purchases || processes || sells)

theorem stockQuantityRequired_of_sales (purchases processes : Bool) :
    stockQuantityRequired true true purchases processes true = true := by
  cases purchases <;> cases processes <;> decide

example : stockQuantityRequired true true false true false = true := by decide
example : stockQuantityRequired true false true true true = false := by decide
```

</details>

### [江苏省精神卫生条例](https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058)

索引公布日 2022-05-31，施行日 2022-09-01。

> 第十条　县级以上地方人民政府和省有关部门对在精神卫生工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。

[第 10 条 · 突出贡献表彰、奖励 · 查看 Lean 形式化](江苏省精神卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突出贡献表彰、奖励。组织或个人在精神卫生工作中作出突出贡献，且依国家和省有关规定符合要求时，适用表彰、奖励。 -/
inductive Contributor where
  | organization
  | individual

def qualifiesForRecognition (_ : Contributor)
    (outstandingContribution meetsApplicableRules : Bool) : Bool :=
  outstandingContribution && meetsApplicableRules

theorem noAwardWithoutOutstandingContribution (contributor : Contributor) :
    qualifiesForRecognition contributor false true = false := by
  rfl

example : qualifiesForRecognition .organization true true = true := by decide
example : qualifiesForRecognition .individual true false = false := by decide
```

</details>

> 第三十二条　经法定程序鉴定依法不负刑事责任的精神障碍患者，有继续危害社会可能、需要强制医疗的，依照法律规定执行。
> 公安机关根据人民法院强制医疗决定书，依法做好送交执行、协助转诊等工作，指导医疗机构加强安全防范。
> 对解除强制医疗的人员，任何组织和个人不得歧视，有关部门和单位应当按照规定给予帮扶。

[第 32 条 · 第三款解除强制医疗后的权益 · 查看 Lean 形式化](江苏省精神卫生条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款解除强制医疗后的权益。对解除强制医疗的人员，有关部门和单位应按规定给予帮扶，任何组织和个人均不得歧视。 -/
inductive ReleaseActor where
  | relevantDepartmentOrUnit
  | otherOrganizationOrIndividual

def mustProvideSupport (released : Bool) (actor : ReleaseActor) : Bool :=
  match actor with
  | .relevantDepartmentOrUnit => released
  | .otherOrganizationOrIndividual => false

def discriminationProhibitedByParagraph (released : Bool) (_ : ReleaseActor) : Bool :=
  released

theorem supportAndNonDiscriminationAfterRelease :
    mustProvideSupport true .relevantDepartmentOrUnit = true ∧
    discriminationProhibitedByParagraph true .relevantDepartmentOrUnit = true := by
  decide

example : discriminationProhibitedByParagraph true .otherOrganizationOrIndividual = true := by
  decide
example : mustProvideSupport true .otherOrganizationOrIndividual = false := by
  decide
```

</details>

### [江苏省红十字会条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886)

索引公布日 2021-09-29，施行日 2022-01-01。

> 第四十条　县级以上地方红十字会应当加强对红十字会基层组织建设和工作的指导，为其开展活动提供支持。
> 红十字会基层组织所在单位应当为其开展工作配备专职或者兼职工作人员，提供必要的经费和活动场所。

[第 40 条 · 基层组织所在单位的支持义务 · 查看 Lean 形式化](江苏省红十字会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层组织所在单位的支持义务。开展工作须配备专职或兼职人员，并提供必要经费与活动场所。 -/
def grassrootsHostSupport (fullTime partTime funding space : Bool) : Bool :=
  (fullTime || partTime) && funding && space

theorem partTimeSupportRequiresFundingAndSpace (funding space : Bool) :
    grassrootsHostSupport false true funding space = (funding && space) := by
  rfl

example : grassrootsHostSupport false true true true = true := by decide
example : grassrootsHostSupport true false true false = false := by decide
```

</details>

> 第四十一条　机关、团体、企业事业单位和其他组织应当支持红十字会开展公益活动。
> 文化场所、体育场馆、车站、码头、机场、公园、商场等公共场所应当为红十字会开展公益活动提供便利，减免相关费用。

[第 41 条 · 公共场所对红十字会公益活动的支持 · 查看 Lean 形式化](江苏省红十字会条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所对红十字会公益活动的支持。公共场所为红十字会开展公益活动提供便利，并减免相关费用。 -/
def publicVenueActivitySupport
    (publicVenue redCrossPublicBenefit convenience feeRelief : Bool) : Bool :=
  !(publicVenue && redCrossPublicBenefit) || (convenience && feeRelief)

theorem coveredActivityRequiresBothFormsOfSupport (convenience feeRelief : Bool) :
    publicVenueActivitySupport true true convenience feeRelief = (convenience && feeRelief) := by
  rfl

example : publicVenueActivitySupport true true true true = true := by decide
example : publicVenueActivitySupport true true true false = false := by decide
```

</details>

### [江苏省红色资源保护利用条例](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35)

索引公布日 2024-01-12，施行日 2024-03-01。

> 第十二条　红色资源名录实行动态调整。
> 对已列入名录的红色资源，宣传部门可以根据红色资源保护利用的实际并结合专家意见，提出调整建议，由本级人民政府核定后向社会公布。
> 对新增的红色资源，依照本条例规定列入红色资源名录。

[第 12 条 · 第二款的在册资源调整 · 查看 Lean 形式化](江苏省红色资源保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的在册资源调整。检验以实际和专家意见为依据的调整建议经本级政府核定后的公布流程 -/
def catalogAdjustmentReadyToPublish (listed actualNeeds expertOpinions proposalByPublicityDepartment
    approvedBySameLevelGovernment : Bool) : Bool :=
  listed && actualNeeds && expertOpinions && proposalByPublicityDepartment &&
    approvedBySameLevelGovernment

theorem adjustmentWithoutGovernmentApprovalFails (listed needs opinions proposed : Bool) :
    catalogAdjustmentReadyToPublish listed needs opinions proposed false = false := by
  simp [catalogAdjustmentReadyToPublish]

example : catalogAdjustmentReadyToPublish true true true true true = true := by decide
example : catalogAdjustmentReadyToPublish true true false true true = false := by decide
```

</details>

> 第三十一条　红色资源主题展览应当以史实为基础，坚持政治性、思想性、艺术性相统一，做到主题突出、导向鲜明、内涵丰富。
> 红色资源主题展览应当坚持节俭办展、绿色办展，不断丰富陈列展览内容，创新载体形式，运用现代科技手段，增强互动性、体验感。
> 展览内容和解说词应当准确、完整、权威，按照国家有关规定履行报批或者备案手续。

[第 31 条 · 第三款的展览内容、解说词和手续 · 查看 Lean 形式化](江苏省红色资源保护利用条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的展览内容、解说词和手续。合取内容与解说词要求，手续按国家规定选择报批或备案 -/
inductive ExhibitionProcedure where
  | approval
  | filing

def exhibitionThirdParagraphCompliant
    (contentAccurate contentComplete contentAuthoritative scriptAccurate scriptComplete
      scriptAuthoritative : Bool)
    (procedure : ExhibitionProcedure) (approvalCompleted filingCompleted : Bool) : Bool :=
  let procedureCompleted := match procedure with
    | .approval => approvalCompleted
    | .filing => filingCompleted
  contentAccurate && contentComplete && contentAuthoritative && scriptAccurate &&
    scriptComplete && scriptAuthoritative && procedureCompleted

theorem exhibitionWithoutRequiredProcedureFails (procedure : ExhibitionProcedure) :
    exhibitionThirdParagraphCompliant true true true true true true procedure false false =
      false := by
  cases procedure <;> decide

example : exhibitionThirdParagraphCompliant true true true true true true .filing false true =
    true := by decide
example : exhibitionThirdParagraphCompliant true true true true true true .approval false true =
    false := by decide
```

</details>

### [江苏省统计条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701)

索引公布日 2026-09-30，施行日 2026-11-01。

> 第二十条　接受委托实施政府统计调查活动的民间统计调查组织，主管统计业务的负责人应当具有与统计专业相关的中级以上职称。

[第 20 条 · 受委托组织的负责人职称 · 查看 Lean 形式化](江苏省统计条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受委托组织的负责人职称。受委托实施政府统计调查时，主管统计业务负责人须具有统计专业相关的中级以上职称 -/
def meetsQualificationRule (commissioned relevantTitle intermediateOrHigher : Bool) : Bool :=
  !commissioned || (relevantTitle && intermediateOrHigher)

theorem commissionedOrganizationQualification (relevantTitle intermediateOrHigher : Bool) :
    meetsQualificationRule true relevantTitle intermediateOrHigher =
      (relevantTitle && intermediateOrHigher) := rfl

example : meetsQualificationRule true true true = true := by decide
example : meetsQualificationRule true false true = false := by decide
example : meetsQualificationRule true true false = false := by decide
```

</details>

> 第四十六条　违反本条例第二十二条规定，应当公布统计资料而未公布，或者公布统计资料不符合规定要求的，对负有责任的领导人员和直接责任人员由任免机关或者监察机关依法给予处分。

[第 46 条 · 公布统计资料违规的处分 · 查看 Lean 形式化](江苏省统计条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公布统计资料违规的处分。应公布而未公布或公布不合规的，依法处分负有责任的领导人员和直接责任人员 -/
def subjectToDisclosureDiscipline
    (required published meetsRequirements responsibleLeader directlyResponsible : Bool) : Bool :=
  ((required && !published) || (published && !meetsRequirements)) &&
    (responsibleLeader || directlyResponsible)

theorem disclosureDisciplineRequiresViolationAndRole
    (required published meetsRequirements responsibleLeader directlyResponsible : Bool)
    (discipline : subjectToDisclosureDiscipline required published meetsRequirements
      responsibleLeader directlyResponsible = true) :
    ((required && !published) || (published && !meetsRequirements)) = true ∧
      (responsibleLeader || directlyResponsible) = true := by
  exact Bool.and_eq_true_iff.mp discipline

example : subjectToDisclosureDiscipline true false false true false = true := by decide
example : subjectToDisclosureDiscipline true true false false true = true := by decide
example : subjectToDisclosureDiscipline true true true true false = false := by decide
example : subjectToDisclosureDiscipline true false false false false = false := by decide
```

</details>

### [江苏省绿色建筑发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159)

索引公布日 2025-01-14，施行日 2025-01-14。

> 第十一条　绿色建筑按照国家规定实行等级管理。
> 本省新建民用建筑的规划、设计、建设，应当采用基本级以上绿色建筑标准。
> 政府投资的公共建筑，应当采用二星级以上的绿色建筑标准进行规划、设计、建设。其他使用国有资金投资或者国家融资的大型公共建筑，应当采用高于基本级的绿色建筑标准进行规划、设计、建设。
> 鼓励其他建筑按照高于基本级的绿色建筑标准进行规划、设计、建设。

[第 11 条 · 新建民用建筑绿色建筑等级 · 查看 Lean 形式化](江苏省绿色建筑发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建民用建筑绿色建筑等级。新建民用建筑至少达到基本级，政府投资公共建筑至少为二星级，其他使用国有资金投资或者国家融资的大型公共建筑须高于基本级。 -/
def MeetsGreenGrade (governmentPublic otherStateFundedLargePublic : Prop) (stars : Nat) : Prop :=
  (governmentPublic → 2 ≤ stars) ∧ (otherStateFundedLargePublic → 1 ≤ stars)

theorem twoStarsMeetGovernmentBuildingThreshold {governmentPublic otherStateFundedLargePublic : Prop} {stars : Nat}
    (h : 2 ≤ stars) : MeetsGreenGrade governmentPublic otherStateFundedLargePublic stars :=
  ⟨fun _ => h, fun _ => Nat.le_trans (by decide) h⟩

example : MeetsGreenGrade False True 1 := by unfold MeetsGreenGrade; decide
example : ¬ MeetsGreenGrade True False 1 := by unfold MeetsGreenGrade; decide
```

</details>

> 第三十四条　使用国有资金投资或者国家融资的大型公共建筑，未达到设计使用年限，确需提前拆除的，应当向社会公示征求意见，并报本级人民政府批准后，向上一级人民政府建设主管部门备案。

[第 34 条 · 大型公共建筑提前拆除程序 · 查看 Lean 形式化](江苏省绿色建筑发展条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型公共建筑提前拆除程序。国有资金投资或者国家融资的大型公共建筑，在设计使用年限届满前确需拆除的，应公开征求意见，报本级政府批准后向上一级政府建设主管部门备案。 -/
def MeetsEarlyDemolitionProcedure
    (stateInvestment stateFinancing largePublic beforeDesignLife necessary
      publicConsultation localApproval thenFiledWithHigherAuthority : Prop) : Prop :=
  ((stateInvestment ∨ stateFinancing) ∧ largePublic ∧ beforeDesignLife ∧ necessary) →
    publicConsultation ∧ localApproval ∧ thenFiledWithHigherAuthority

theorem earlyDemolitionNeedsThreeProceduralSteps
    {stateInvestment stateFinancing largePublic beforeDesignLife necessary
      publicConsultation localApproval thenFiledWithHigherAuthority : Prop}
    (h : MeetsEarlyDemolitionProcedure stateInvestment stateFinancing largePublic beforeDesignLife necessary
      publicConsultation localApproval thenFiledWithHigherAuthority)
    (funding : stateInvestment ∨ stateFinancing) (building : largePublic)
    (early : beforeDesignLife) (need : necessary) :
    publicConsultation ∧ localApproval ∧ thenFiledWithHigherAuthority :=
  h ⟨funding, building, early, need⟩

example : MeetsEarlyDemolitionProcedure False True True True True True True True := by
  unfold MeetsEarlyDemolitionProcedure
  decide
example : ¬ MeetsEarlyDemolitionProcedure True False True True True True True False := by
  unfold MeetsEarlyDemolitionProcedure
  decide
```

</details>

### [江苏省老年人权益保障条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7)

索引公布日 2025-01-14，施行日 2025-01-14。

> 第十七条　老年人与子女或者其他亲属共同出资购买、建造房屋的，按照出资比例或者约定，依法享有相应的物权。调换、拆迁、改建共有房屋，应当保障老年人享有与子女或者其他亲属同等的权益，并照顾老年人的特殊需要。
> 居住老年人房屋的成年子女或者其他亲属自租、自购房屋后，老年人不同意其继续居住的，应当迁出。
> 老年人自有房屋破损的，赡养人应当维修。

[第 17 条 · 成年子女或者其他亲属迁出老年人房屋的义务 · 查看 Lean 形式化](江苏省老年人权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成年子女或者其他亲属迁出老年人房屋的义务。适用的居住亲属自租或自购房屋后，老年人不同意其继续居住的，应当迁出。 -/
def moveOutRequired
    (coveredRelativeResides selfRented selfPurchased olderPersonConsents : Bool) : Bool :=
  coveredRelativeResides && (selfRented || selfPurchased) && !olderPersonConsents

theorem consentPrecludesMoveOutDuty
    (coveredRelativeResides selfRented selfPurchased : Bool) :
    moveOutRequired coveredRelativeResides selfRented selfPurchased true = false := by
  simp [moveOutRequired]

example : moveOutRequired true false true false = true := by decide
example : moveOutRequired true false false false = false := by decide
```

</details>

> 第三十一条　依照本条例规定为老年人提供优待服务的单位，应当采取措施落实对老年人的优待服务，明示优待服务内容，工作人员在提供服务时应当向老年人告知相关优待规定。
> 依照本条例规定为老年人提供优待服务致使收入减少的，设区的市、县（市、区）人民政府应当给予补助。

[第 31 条 · 提供优待服务致使收入减少时的补助 · 查看 Lean 形式化](江苏省老年人权益保障条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提供优待服务致使收入减少时的补助。单位依本条例为老年人提供优待服务且由此减收的，设区的市、县（市、区）人民政府应当给予补助。 -/
def preferentialServiceSubsidyDue
    (providesStatutoryPreference serviceCausedRevenueLoss : Bool) : Bool :=
  providesStatutoryPreference && serviceCausedRevenueLoss

theorem preferentialServiceSubsidyDependsOnRevenueLoss (serviceCausedRevenueLoss : Bool) :
    preferentialServiceSubsidyDue true serviceCausedRevenueLoss =
      serviceCausedRevenueLoss := by
  rfl

example : preferentialServiceSubsidyDue true true = true := by decide
example : preferentialServiceSubsidyDue true false = false := by decide
```

</details>

### [江苏省耕地质量管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb)

索引公布日 2011-11-26。

> 第八条　对在耕地质量建设、保护以及相关工作中取得显著成绩的单位和个人，由县级以上地方人民政府及其有关部门给予表彰。

[第 8 条 · 表彰对象 · 查看 Lean 形式化](江苏省耕地质量管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰对象。单位或个人须在相关工作中取得显著成绩。 -/
def qualifiesForFarmlandRecognition (unit individual significant : Bool) : Bool :=
  (unit || individual) && significant

theorem recognition_depends_on_achievement (unit individual : Bool) :
    qualifiesForFarmlandRecognition unit individual false = false := by
  simp [qualifiesForFarmlandRecognition]

example : qualifiesForFarmlandRecognition true false true = true := by decide
example : qualifiesForFarmlandRecognition false false true = false := by decide
```

</details>

> 第十五条　耕地使用者应当保护和合理利用耕地，保持和培肥地力。土地承包经营权流转后，受让方应当承担耕地质量保护的义务。

[第 15 条 · 流转后的义务承担 · 查看 Lean 形式化](江苏省耕地质量管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流转后的义务承担。土地承包经营权流转后，受让方承担耕地质量保护义务。 -/
def owesProtectionUnderTransferClause (transferCompleted isTransferee : Bool) : Bool :=
  transferCompleted && isTransferee

theorem transfer_duty_requires_transferee (transferCompleted : Bool) :
    owesProtectionUnderTransferClause transferCompleted false = false := by
  simp [owesProtectionUnderTransferClause]

example : owesProtectionUnderTransferClause true true = true := by decide
example : owesProtectionUnderTransferClause false true = false := by decide
```

</details>

### [江苏省职业教育校企合作促进条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4)

索引公布日 2019-03-29，施行日 2019-05-01。

> 第二十九条　公办学校在核定岗位总量内，可以按照有关规定自主招聘符合教育教学要求的合作企业的经营管理人员、专业技术人员和高技能人才。
> 从企业招聘的学校专职教师可以按照有关规定申请职称同级转评，从非教师系列职称转评为教师系列职称。
> 中等职业学校可以先行聘用特殊紧缺岗位的专业课教师，被聘用人员应当在聘用之日起三年内取得相应教师资格。

[第 29 条 · 公办学校自主招聘 · 查看 Lean 形式化](江苏省职业教育校企合作促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公办学校自主招聘。公办学校在核定岗位总量内，按规定自主招聘符合教育教学要求的合作企业经营管理人员、专业技术人员和高技能人才。 -/
def mayRecruitFromPartner
    (publicSchool withinPostQuota followsRules meetsTeachingRequirements fromPartner
      eligiblePersonnel : Bool) : Bool :=
  publicSchool && withinPostQuota && followsRules && meetsTeachingRequirements &&
    fromPartner && eligiblePersonnel

theorem recruitmentRequiresAvailablePost
    (publicSchool followsRules meetsTeachingRequirements fromPartner eligiblePersonnel : Bool) :
    mayRecruitFromPartner publicSchool false followsRules meetsTeachingRequirements
      fromPartner eligiblePersonnel = false := by
  cases publicSchool <;> rfl

example : mayRecruitFromPartner true true true true true true = true := by decide
example : mayRecruitFromPartner true false true true true true = false := by decide
example : mayRecruitFromPartner true true true true false true = false := by decide
```

</details>

> 第三十二条　学校教师、专业技术人员在履行好岗位职责、完成本职工作的前提下，经所在学校同意，可以按照合作协议约定或者有关规定，在企业或者其他高校、科研机构、社会组织兼职，并直接取得合法报酬。

[第 32 条 · 学校人员兼职及报酬 · 查看 Lean 形式化](江苏省职业教育校企合作促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校人员兼职及报酬。学校教师和专业技术人员须履行岗位职责、完成本职工作并取得学校同意，方可依协议或有关规定在条文所列单位兼职并直接取得合法报酬。 -/
def mayTakePaidOutsideWork
    (eligibleStaff performedDuties completedRegularWork schoolConsents
      underAgreement underRules eligibleHost lawfulPay : Bool) : Bool :=
  eligibleStaff && performedDuties && completedRegularWork && schoolConsents &&
    (underAgreement || underRules) && eligibleHost && lawfulPay

theorem paidOutsideWorkRequiresSchoolConsent
    (underAgreement underRules eligibleHost lawfulPay : Bool) :
    mayTakePaidOutsideWork true true true false underAgreement underRules
      eligibleHost lawfulPay = false := by rfl

example : mayTakePaidOutsideWork true true true true false true true true = true := by decide
example : mayTakePaidOutsideWork true true true false true false true true = false := by decide
example : mayTakePaidOutsideWork true true true true false false true true = false := by decide
```

</details>

### [江苏省职业病防治条例](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f)

索引公布日 2024-01-12，施行日 2024-05-01。

> 第九条　地方各级总工会依法对职业病防治工作进行民主监督，维护劳动者的合法权益。
> 基层工会依法组织劳动者参与本单位职业病防治工作的民主管理和民主监督。未组建工会的用人单位，由劳动者代表参与本单位职业病防治工作的民主管理和民主监督。
> 用人单位制定或者修改有关职业病防治的规章制度、作出有关职业病防治的决定，应当听取工会组织、劳动者的意见。

[第 9 条 · 用人单位内部民主管理和意见征询 · 查看 Lean 形式化](江苏省职业病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用人单位内部民主管理和意见征询。已组建工会时，基层工会组织劳动者参与。未组建时，由劳动者代表参与。制定、修改相关制度或作出相关决定时须听取意见。 -/
def representativeParticipation (unionFormed : Bool) : Bool :=
  !unionFormed

def consultationRequired (adoptsRule amendsRule makesDecision : Bool) : Bool :=
  adoptsRule || amendsRule || makesDecision

theorem representativesAndConsultationOnDecision :
    representativeParticipation false = true ∧
      consultationRequired false false true = true := by decide

example : representativeParticipation true = false := by decide
example : consultationRequired false false false = false := by decide
example : consultationRequired false true false = true := by decide
```

</details>

> 第十一条　对在职业病防治工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。

[第 11 条 · 表彰奖励 · 查看 Lean 形式化](江苏省职业病防治条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励。做出显著成绩的单位或个人按国家和省有关规定获得表彰奖励。 -/
def recognitionConditions (organization individual significantAchievement followsRules : Bool) : Bool :=
  (organization || individual) && significantAchievement && followsRules

theorem qualifyingOrganizationRecognized :
    recognitionConditions true false true true = true := by decide

example : recognitionConditions false true true true = true := by decide
example : recognitionConditions true false false true = false := by decide
example : recognitionConditions false true true false = false := by decide
```

</details>

### [江苏省艾滋病防治条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063)

索引公布日 2004-08-20。

> 第七条　对在艾滋病防治工作中作出突出贡献的单位、个人，地方各级人民政府以及卫生行政部门应当给予表彰和奖励。

[第 7 条 · 突出贡献表彰奖励 · 查看 Lean 形式化](江苏省艾滋病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突出贡献表彰奖励。地方各级人民政府及卫生行政部门应对作出突出贡献的单位和个人给予表彰和奖励。 -/
def contributionAwardFulfilled (outstanding recognized rewarded : Bool) : Prop :=
  outstanding = true → recognized = true ∧ rewarded = true

theorem recognition_alone_insufficient : ¬ contributionAwardFulfilled true true false := by
  intro fulfilled
  exact Bool.noConfusion ((fulfilled rfl).2)

example : contributionAwardFulfilled true true true := by
  unfold contributionAwardFulfilled
  decide
example : ¬ contributionAwardFulfilled true false true := by
  unfold contributionAwardFulfilled
  decide
```

</details>

> 第二十八条　任何单位和个人不得歧视艾滋病病人及病毒感染者及其亲属；不得侵犯其依法享有的获得医疗服务、劳动就业、学习和参加社会活动等合法权利。

[第 28 条 · 劳动就业权益 · 查看 Lean 形式化](江苏省艾滋病防治条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劳动就业权益。任何单位和个人不得歧视所列当事人及其亲属，也不得侵犯其依法享有的劳动就业权利。 -/
def employmentProtectionSatisfied
    (protectedPerson discriminated employmentInfringed : Bool) : Prop :=
  protectedPerson = true → discriminated = false ∧ employmentInfringed = false

theorem employment_infringement_violates (discriminated : Bool) :
    ¬ employmentProtectionSatisfied true discriminated true := by
  intro satisfied
  exact Bool.noConfusion ((satisfied rfl).2)

example : employmentProtectionSatisfied true false false := by
  unfold employmentProtectionSatisfied
  decide
example : ¬ employmentProtectionSatisfied true true false := by
  unfold employmentProtectionSatisfied
  decide
```

</details>

### [江苏省节约用水条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299)

索引公布日 2025-01-14，施行日 2025-01-14。

> 第十四条　计划用水户应当按照国家和省规定的要求安装和使用合格的用水计量设施，对不同性质的用水分别分类计量。
> 年取用地表水十万立方米以上或者取用地下水五万立方米以上的计划用水户的用水计量设施应当符合水资源远程监控要求，并与水行政主管部门的水资源管理信息系统联网运行。

[第 14 条 · 计划用水户的用水计量设施 · 查看 Lean 形式化](江苏省节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划用水户的用水计量设施。计划用水户的年取用地表水量达到十万立方米或地下水量达到五万立方米，即触发远程监控和联网要求。 -/
def waterRemoteRequirement (planned : Bool) (surface groundwater : Nat)
    (remoteCapable connected : Bool) : Prop :=
  planned = true ∧ (100000 ≤ surface ∨ 50000 ≤ groundwater) →
    remoteCapable = true ∧ connected = true

theorem groundwaterThresholdRequiresBoth (surface groundwater : Nat) (remoteCapable connected : Bool)
    (threshold : 50000 ≤ groundwater)
    (h : waterRemoteRequirement true surface groundwater remoteCapable connected) :
    remoteCapable = true ∧ connected = true :=
  h ⟨rfl, Or.inr threshold⟩

example : waterRemoteRequirement true 99999 49999 false false := by
  unfold waterRemoteRequirement
  decide

example : ¬ waterRemoteRequirement true 100000 0 true false := by
  unfold waterRemoteRequirement
  decide
```

</details>

> 第三十二条　城乡绿化、环境卫生、建筑施工、道路以及车辆冲洗等市政用水，冷却、洗涤等企业生产用水，观赏性景观、生态湿地等环境用水，有条件使用再生水的，应当使用再生水。集中办公的机关、学校、宾馆饭店、住宅小区等适宜使用再生水的，鼓励使用再生水。

[第 32 条 · 市政、企业生产和环境用途的再生水使用义务 · 查看 Lean 形式化](江苏省节约用水条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政、企业生产和环境用途的再生水使用义务。列明的用水用途有条件使用再生水时承担使用义务。 -/
def reclaimedWaterRequirement (municipal industrial environmental feasible usesReclaimed : Bool) : Prop :=
  (municipal = true ∨ industrial = true ∨ environmental = true) ∧ feasible = true →
    usesReclaimed = true

theorem eligibleProductionRequiresReclaimedWater (municipal environmental usesReclaimed : Bool)
    (h : reclaimedWaterRequirement municipal true environmental true usesReclaimed) : usesReclaimed = true :=
  h ⟨Or.inr (Or.inl rfl), rfl⟩

example : reclaimedWaterRequirement true false false false false := by
  unfold reclaimedWaterRequirement
  decide

example : ¬ reclaimedWaterRequirement false false true true false := by
  unfold reclaimedWaterRequirement
  decide
```

</details>

### [江苏省节约能源条例](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c)

索引公布日 2021-09-29，施行日 2021-09-29。

> 第三十二条　服务行业应当在保证服务功能的前提下，选用能源利用效率高、能耗低的产品或者服务方式、服务项目，并加强对耗能设备使用和维修的管理。

[第 32 条 · 服务行业用能选用要求 · 查看 Lean 形式化](江苏省节约能源条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务行业用能选用要求。服务行业须在保证服务功能的前提下选用能源利用效率高、能耗低的产品、服务方式或项目。 -/
def article32ChoiceMeetsCriteria (preservesFunction highEfficiency lowConsumption : Bool) : Bool :=
  preservesFunction && highEfficiency && lowConsumption

theorem efficientServiceChoiceMeetsCriteria (preservesFunction : Bool) :
    article32ChoiceMeetsCriteria preservesFunction true true = preservesFunction := by
  cases preservesFunction <;> decide

example : article32ChoiceMeetsCriteria true true true = true := by decide
example : article32ChoiceMeetsCriteria true true false = false := by decide
```

</details>

> 第四十九条　违反本条例第十五条第三款规定，设计、建设单位使用国家明令淘汰的用能设备或者生产工艺的，由节能主管部门责令停止使用，没收国家明令淘汰的用能设备；情节严重的，可以由节能主管部门提出意见，报请本级人民政府按照国务院规定的权限责令停业整顿或者关闭。

[第 49 条 · 严重节能违法的报请条件 · 查看 Lean 形式化](江苏省节约能源条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严重节能违法的报请条件。设计、建设单位违规使用国家明令淘汰的用能设备或生产工艺，且情节严重时，节能主管部门可提出意见并报请本级人民政府依权限处理。 -/
def article49ReferralPermitted (designOrConstructionUnit violatesArticle15Paragraph3
    eliminatedEquipment eliminatedProcess serious : Bool) : Bool :=
  designOrConstructionUnit && violatesArticle15Paragraph3 &&
    (eliminatedEquipment || eliminatedProcess) && serious

theorem seriousUseOfEliminatedProcessPermitsReferral (eliminatedEquipment : Bool) :
    article49ReferralPermitted true true eliminatedEquipment true true = true := by
  cases eliminatedEquipment <;> decide

example : article49ReferralPermitted true true true false true = true := by decide
example : article49ReferralPermitted true true true true false = false := by decide
```

</details>

### [江苏省行业协会条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第十一条　行业协会实行会员制。在本省注册登记的经济组织可以申请加入行业协会。
> 在本省连续营业六个月以上的非本省注册登记的企业分支机构或者其他经济组织，可以申请加入本省的行业协会。

[第 11 条 · 经济组织申请入会资格 · 查看 Lean 形式化](江苏省行业协会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经济组织申请入会资格。本省注册经济组织可申请入会，非本省注册企业分支机构或者其他经济组织须在本省连续营业至少六个月。 -/
def organizationMayApply (registeredLocally nonlocalEligibleType : Bool) (continuousLocalMonths : Nat) : Prop :=
  registeredLocally = true ∨ (nonlocalEligibleType = true ∧ 6 ≤ continuousLocalMonths)

theorem nonlocalApplication_iff (eligible : Bool) (months : Nat) :
    organizationMayApply false eligible months ↔ eligible = true ∧ 6 ≤ months := by
  simp [organizationMayApply]

example : organizationMayApply true false 0 := by unfold organizationMayApply; decide
example : organizationMayApply false true 6 := by unfold organizationMayApply; decide
example : ¬ organizationMayApply false true 5 := by unfold organizationMayApply; decide
```

</details>

> 第十三条　符合本条例第十一条规定条件的经济组织，以及农村承包经营户和与本行业有关的专家、学者等个人，承认协会章程，提出书面申请，并经理事会批准同意，可以成为该协会会员。行业协会吸收个人会员加入的，个人会员比例不得超过会员总数的百分之十。

[第 13 条 · 个人入会及比例上限 · 查看 Lean 形式化](江苏省行业协会条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人入会及比例上限。符合个人申请主体范围、承认章程、书面申请、经理事会批准的个人可以入会，吸收后个人会员不得超过协会会员总数的百分之十。 -/
def individualMayJoin (eligibleIndividual acceptsCharter writtenApplication boardApproval : Bool)
    (individualsAfter totalAfter : Nat) : Prop :=
  eligibleIndividual = true ∧ acceptsCharter = true ∧ writtenApplication = true ∧
    boardApproval = true ∧ individualsAfter * 10 ≤ totalAfter

theorem individualAdmission_requiresCap (eligible charter written approved : Bool)
    (individuals total : Nat) (admission : individualMayJoin eligible charter written approved individuals total) :
    individuals * 10 ≤ total :=
  admission.2.2.2.2

example : individualMayJoin true true true true 1 10 := by unfold individualMayJoin; decide
example : ¬ individualMayJoin true true true true 1 9 := by unfold individualMayJoin; decide
example : ¬ individualMayJoin true true false true 1 20 := by unfold individualMayJoin; decide
```

</details>

### [江苏省行政程序条例](https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8)

索引公布日 2022-07-29，施行日 2022-11-01。

> 第十九条　当事人、利害关系人可以委托一至二名代理人参与行政程序；法律、法规、规章明确规定当事人、利害关系人必须亲自参与行政程序的，应当亲自参与。
> 无民事行为能力或者限制民事行为能力的公民参与行政程序，参照《中华人民共和国民事诉讼法》等相关规定执行。
> 当事人、利害关系人人数众多的，可以委托共同代理人，也可以推选二至五名代表人参与行政程序。
> 代表人的选定、增减、更换，应当以书面形式告知行政机关。

[第 19 条 · 当事人和利害关系人的委托代理与推选代表 · 查看 Lean 形式化](江苏省行政程序条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 当事人和利害关系人的委托代理与推选代表。委托一至二名代理人且无法定亲自参加要求。人数众多时，可推选二至五名代表人。 -/
def Art19OrdinaryAgency (mustAttend : Bool) (agents : Nat) : Prop :=
  mustAttend = false ∧ 1 ≤ agents ∧ agents ≤ 2

def Art19ElectedRepresentatives (numerous : Bool) (representatives : Nat) : Prop :=
  numerous = true ∧ 2 ≤ representatives ∧ representatives ≤ 5

theorem art19_mandatory_presence_precludes_representation (agents : Nat) :
    ¬ Art19OrdinaryAgency true agents :=
  fun h => Bool.noConfusion h.1

example : Art19OrdinaryAgency false 2 ∧ Art19ElectedRepresentatives true 5 := by
  unfold Art19OrdinaryAgency Art19ElectedRepresentatives
  decide

example : ¬ Art19OrdinaryAgency false 3 ∧ ¬ Art19ElectedRepresentatives true 6 := by
  unfold Art19OrdinaryAgency Art19ElectedRepresentatives
  decide
```

</details>

> 第四十八条　对事实清楚、证据确凿、依据充分，当事人对权利义务关系没有异议的，行政机关可以采用简易程序作出行政决定。
> 行政机关采用简易程序作出行政决定，可以口头告知当事人行政决定的事实、依据和理由，当场听取当事人的陈述与申辩，并可以当场采用格式化的方式作出。

[第 48 条 · 简易程序作出行政决定的适用条件 · 查看 Lean 形式化](江苏省行政程序条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 简易程序作出行政决定的适用条件。事实清楚、证据确凿、依据充分且当事人对权利义务关系没有异议时，可以采用简易程序。 -/
def Art48SimplifiedDecision (clearFacts conclusiveEvidence sufficientBasis noObjection : Bool) : Prop :=
  clearFacts = true ∧ conclusiveEvidence = true ∧ sufficientBasis = true ∧ noObjection = true

theorem art48_objection_bars_simplified_procedure (facts evidence basis : Bool) :
    ¬ Art48SimplifiedDecision facts evidence basis false :=
  fun h => Bool.noConfusion h.2.2.2

example : Art48SimplifiedDecision true true true true := by
  unfold Art48SimplifiedDecision
  decide

example : ¬ Art48SimplifiedDecision true false true true := by
  unfold Art48SimplifiedDecision
  decide
```

</details>

### [江苏省财会监督条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72)

索引公布日 2026-01-20，施行日 2026-03-01。

> 第二十七条　因与检查调查事项有关的数据、资料、实物等灭失、损毁，无法实施财会监督的，经部门负责人批准，财政部门、有关部门可以终止检查调查程序，并依照法律、法规的规定处理。

[第 27 条 · 财会监督检查调查程序终止 · 查看 Lean 形式化](江苏省财会监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财会监督检查调查程序终止。与检查调查事项有关的数据、资料或实物等灭失、损毁，因而无法实施财会监督，且经部门负责人批准的，可以终止检查调查程序，并依法处理。 -/
def mayTerminateInvestigation
    (relatedMaterialLostOrDamaged preventsSupervision headApproval : Bool) : Bool :=
  relatedMaterialLostOrDamaged && preventsSupervision && headApproval

theorem terminationStillRequiresDepartmentHeadApproval (headApproval : Bool) :
    mayTerminateInvestigation true true headApproval = headApproval := by
  simp [mayTerminateInvestigation]

example : mayTerminateInvestigation true true true = true := by decide
example : mayTerminateInvestigation true true false = false := by decide
example : mayTerminateInvestigation true false true = false := by decide
```

</details>

> 第三十四条　财政部门、有关部门应当建立健全财政、财务、会计活动投诉、举报处理机制。对属于本部门职责范围的投诉、举报，应当受理并在规定时限内办理；对不属于本部门职责范围的投诉、举报，告知投诉人、举报人向有权处理的部门反映或者移交有权处理的部门处理。投诉、举报事项已经进入司法程序、行政复议程序、仲裁程序的，按照国家和省有关规定予以处理。

[第 34 条 · 财政、财务、会计活动投诉举报的处理分支 · 查看 Lean 形式化](江苏省财会监督条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政、财务、会计活动投诉举报的处理分支。事项已进入司法、行政复议或仲裁程序的，按国家和省有关规定处理。其余事项属于本部门职责的，应受理并按时办理，超出职责的则告知向有权部门反映或者移交。 -/
inductive ComplaintHandling where
  | acceptAndHandleInTime
  | directToCompetentDepartmentOrTransfer
  | followNationalAndProvincialRules
  deriving DecidableEq

def complaintHandling (inExistingProceeding withinDepartmentDuties : Bool) :
    ComplaintHandling :=
  if inExistingProceeding then .followNationalAndProvincialRules
  else if withinDepartmentDuties then .acceptAndHandleInTime
  else .directToCompetentDepartmentOrTransfer

theorem existingProceedingUsesApplicableRules (withinDepartmentDuties : Bool) :
    complaintHandling true withinDepartmentDuties = .followNationalAndProvincialRules := by
  rfl

example : complaintHandling false true = .acceptAndHandleInTime := by decide
example : complaintHandling false false = .directToCompetentDepartmentOrTransfer := by decide
example : complaintHandling true true ≠ .acceptAndHandleInTime := by decide
```

</details>

### [江苏省贸易计量监督管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074)

索引公布日 2025-01-14，施行日 2025-01-14。

> 第十一条　经营者在经营商品或者提供服务时，凡以商品、服务的量值作为结算依据的，应当使用计量器具测量量值，不得估量计费，但不具备计量条件并经贸易当事人同意的除外。

[第 11 条 · 以商品、服务量值作为结算依据的交易 · 查看 Lean 形式化](江苏省贸易计量监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以商品、服务量值作为结算依据的交易。适用估量计费例外须同时缺乏计量条件并经贸易当事人同意。 -/
def estimationException (measurementAvailable partiesConsent : Bool) : Bool :=
  !measurementAvailable && partiesConsent
def mustMeasure (quantityBased measurementAvailable partiesConsent : Bool) : Bool :=
  quantityBased && !estimationException measurementAvailable partiesConsent
theorem consent_alone_does_not_exempt (consent : Bool) :
    mustMeasure true true consent = true := rfl
example : mustMeasure true false false = true := by decide
example : mustMeasure true false true = false := by decide
```

</details>

> 第十九条　经营者在经营活动中，发生商品量、服务量短缺的，应当给用户、消费者补足缺量或者补偿损失。
> 销售者在补足缺量或者补偿损失后，属于生产者、供货者责任的，销售者有权追偿。
> 经营者在经营活动中，有计量欺诈行为的，应当按照有关法律、法规关于欺诈行为的赔偿规定，予以赔偿。

[第 19 条 · 商品量、服务量短缺后的追偿 · 查看 Lean 形式化](江苏省贸易计量监督管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商品量、服务量短缺后的追偿。销售者已经补足缺量或者补偿损失，且属于生产者或供货者责任时，有权追偿。 -/
def maySeekRecourse (shortfall replenished compensated producerResponsible supplierResponsible : Bool) : Bool :=
  shortfall && (replenished || compensated) && (producerResponsible || supplierResponsible)
theorem recourse_requires_prior_remedy (shortfall producer supplier : Bool) :
    maySeekRecourse shortfall false false producer supplier = false := by
  cases shortfall <;> rfl
example : maySeekRecourse true false true false true = true := by decide
example : maySeekRecourse true true false false false = false := by decide
```

</details>

### [江苏省软件产业促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413)

索引公布日 2025-01-14，施行日 2025-05-01。

> 第四十三条　企业用于软件研发人员的薪酬，购买或者租用自主安全可控的软件以及云服务、数据服务、算力服务的费用，可以纳入技术改造和技术创新投入成本，按照规定享受相关优惠政策。
> 利用财政性资金设立的软件产业领域科研和产业项目，承担项目人员的人力资源成本费用可以按照规定从项目经费中支出。劳务费预算不单设比例限制，由项目承担单位和科研人员据实编制。

[第 43 条 · 第二款项目人员人力资源成本支出 · 查看 Lean 形式化](江苏省软件产业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款项目人员人力资源成本支出。利用财政性资金设立的软件产业领域科研和产业项目，可依规定从项目经费中支出承担项目人员的人力资源成本。 -/
def mayPayFromSoftwareProjectFunds
    (publiclyFunded coveredSoftwareProject projectPersonnelCost compliesWithRules : Bool) : Bool :=
  publiclyFunded && coveredSoftwareProject && projectPersonnelCost && compliesWithRules

theorem requiresProjectPersonnelCosts :
    mayPayFromSoftwareProjectFunds true true false true = false := by rfl

example : mayPayFromSoftwareProjectFunds true true true true = true := by decide
example : mayPayFromSoftwareProjectFunds false true true true = false := by decide
```

</details>

> 第四十四条　县级以上地方人民政府以及工业和信息化、发展改革、科技、财政、税务等部门应当做好软件产业相关优惠政策的宣传和辅导，采取有效措施确保财政、税收等优惠政策及时兑现。符合条件的软件产业重大项目可以按照规定纳入政府投资计划。
> 鼓励运用数字化手段精准计算软件企业需求与优惠政策的匹配度，将匹配的优惠政策直接推送相关企业。对符合条件的企业实行优惠政策免予申请、直接兑现；确需企业提出申请的优惠政策，应当简化申请手续，快速办理。

[第 44 条 · 第一款纳入政府投资计划 · 查看 Lean 形式化](江苏省软件产业促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款纳入政府投资计划。符合条件的软件产业重大项目可以按照规定纳入政府投资计划。 -/
def mayIncludeInGovernmentInvestmentPlan
    (softwareIndustry majorProject eligible followsInclusionRules : Bool) : Bool :=
  softwareIndustry && majorProject && eligible && followsInclusionRules

theorem majorProjectRequiresCompliance (followsInclusionRules : Bool) :
    mayIncludeInGovernmentInvestmentPlan true true true followsInclusionRules =
      followsInclusionRules := by
  rfl

example : mayIncludeInGovernmentInvestmentPlan true true true true = true := by decide
example : mayIncludeInGovernmentInvestmentPlan true true false true = false := by decide
example : mayIncludeInGovernmentInvestmentPlan true false true true = false := by decide
```

</details>

### [江苏省辐射污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第六条　对辐射污染行为，任何单位和个人都有权向生态环境、卫生健康、公安等部门投诉、举报。
> 对有关辐射污染行为的投诉和举报，生态环境、卫生健康、公安等部门应当按照国家规定调查处理，或者移送有关部门调查处理，并将处理情况告知投诉人或者举报人。

[第 6 条 · 投诉举报处理反馈 · 查看 Lean 形式化](江苏省辐射污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报处理反馈。部门依法自行调查处理或移送调查处理，并将处理情况告知投诉人或举报人。 -/
def complaintHandled
    (received handledDirectly referred notified : Bool) : Bool :=
  !received || ((handledDirectly || referred) && notified)

theorem complaintReferralNeedsNotice :
    complaintHandled true false true false = false := by decide

example : complaintHandled true false true true = true := by decide
example : complaintHandled true false false true = false := by decide
```

</details>

> 第二十条　省生态环境主管部门负责城市放射性废物暂存库的建设。城市放射性废物暂存库的建设、运行和维护费用由省级财政预算安排。
> 省生态环境主管部门应当加强对城市放射性废物暂存库的监督管理，设置安全警示标志，采取安全防护措施。

[第 20 条 · 省级财政预算安排 · 查看 Lean 形式化](江苏省辐射污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省级财政预算安排。城市放射性废物暂存库的建设、运行和维护费用均由省级财政预算安排。 -/
def provincialBudgetCoversCosts
    (constructionBudget operatingBudget maintenanceBudget : Bool) : Bool :=
  constructionBudget && operatingBudget && maintenanceBudget

theorem provincialBudgetNeedsOperations (construction maintenance : Bool) :
    provincialBudgetCoversCosts construction false maintenance = false := by
  simp [provincialBudgetCoversCosts]

example : provincialBudgetCoversCosts true true true = true := by decide
example : provincialBudgetCoversCosts true true false = false := by decide
```

</details>

### [江苏省通榆河水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二十一条　对超过规定的重点水污染物排放总量控制指标或者未完成水生态环境质量目标的地区，省生态环境主管部门应当会同有关部门约谈该地区人民政府的主要负责人，并暂停审批新增重点水污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表。约谈整改情况应当向社会公开。

[第 21 条 · 地区环境目标与新增重点水污染物排放项目审批 · 查看 Lean 形式化](江苏省通榆河水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地区环境目标与新增重点水污染物排放项目审批。超总量指标或未完成质量目标的地区触发约谈，且新增重点水污染物排放总量的建设项目环评文件暂停审批。 -/
def interviewDue (exceedsLimit missedTarget : Prop) : Prop :=
  exceedsLimit ∨ missedTarget

def reviewSuspended (exceedsLimit missedTarget addsDischarge : Prop) : Prop :=
  interviewDue exceedsLimit missedTarget ∧ addsDischarge

theorem missedTargetSuspendsAddedDischargeReview
    (exceedsLimit missedTarget addsDischarge : Prop)
    (missed : missedTarget) (adds : addsDischarge) :
    reviewSuspended exceedsLimit missedTarget addsDischarge :=
  ⟨Or.inr missed, adds⟩

example : reviewSuspended True False True := by
  unfold reviewSuspended interviewDue
  decide

example : interviewDue True False ∧ ¬ reviewSuspended True False False := by
  unfold reviewSuspended interviewDue
  decide
```

</details>

> 第四十六条　沿线地区县级以上地方人民政府违反本条例规定，未完成地表水生态环境质量达标责任制以及行政区界上下游水体断面水质交接责任制所规定的地表水生态环境质量目标的，由上级人民政府给予通报；造成环境污染或者水环境功能退化的，对有关责任人依法给予处分或者处理。

[第 46 条 · 沿线地区县级以上地方人民政府的地表水生态环境质量目标责任 · 查看 Lean 形式化](江苏省通榆河水污染防治条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沿线地区县级以上地方人民政府的地表水生态环境质量目标责任。违反条例并未完成相应责任制所规定的地表水生态环境质量目标时由上级政府通报，造成环境污染或水环境功能退化时依法处分或处理有关责任人。 -/
def reportDue (violatedRegulation missedRequiredTarget : Prop) : Prop :=
  violatedRegulation ∧ missedRequiredTarget

def personnelActionDue
    (violatedRegulation missedRequiredTarget causedPollution causedDegradation : Prop) : Prop :=
  reportDue violatedRegulation missedRequiredTarget ∧ (causedPollution ∨ causedDegradation)

theorem degradationTriggersPersonnelAction
    (violatedRegulation missedRequiredTarget causedPollution causedDegradation : Prop)
    (report : reportDue violatedRegulation missedRequiredTarget)
    (degradation : causedDegradation) :
    personnelActionDue violatedRegulation missedRequiredTarget causedPollution causedDegradation :=
  ⟨report, Or.inr degradation⟩

example : personnelActionDue True True True False := by
  unfold personnelActionDue reportDue
  decide

example : reportDue True True ∧ ¬ personnelActionDue True True False False := by
  unfold personnelActionDue reportDue
  decide
```

</details>

### [江苏省道路交通安全条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe)

索引公布日 2023-07-27，施行日 2024-01-01。

> 第二十三条　道路运输站（场）经营者应当健全和落实安全管理制度，不得允许无号牌或者无车辆行驶证、车辆营运证（依法不需要办理车辆营运证的除外）的车辆进站（场）运输旅客或者装载配载货物，并采取措施防止超限超载车辆或者未经安全检查的车辆出站。

[第 23 条 · 运输站场进站证件 · 查看 Lean 形式化](江苏省道路交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输站场进站证件。车辆进站运输旅客或装载配载货物须具备号牌和行驶证，依法无需办理营运证的车辆适用营运证例外。 -/
def stationDocumentsMet (plate registration operatingPermit permitExempt : Bool) : Bool :=
  plate && registration && (operatingPermit || permitExempt)

theorem permit_exemption_preserves_plate_and_registration
    (plate registration operatingPermit : Bool) :
    stationDocumentsMet plate registration operatingPermit true = (plate && registration) := by
  simp [stationDocumentsMet]

example : stationDocumentsMet true true false true = true := by decide
example : stationDocumentsMet true true false false = false := by decide
example : stationDocumentsMet true false false true = false := by decide
```

</details>

> 第四十条　道路沿线单位、居住区的机动车出入口，应当设置在交通流量相对较小的路段上，并按照有关标准设置停车让行或者减速让行的交通标志、交通标线。
> 在道路上增设、改造平面交叉道口、出入口，应当符合有关规定，并依法办理审批手续。

[第 40 条 · 道路平面交叉道口和出入口审批 · 查看 Lean 形式化](江苏省道路交通安全条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路平面交叉道口和出入口审批。在道路上增设或改造平面交叉道口、出入口须符合有关规定并依法办理审批手续。 -/
inductive RoadAccessWork where
  | addIntersection | rebuildIntersection | addAccess | rebuildAccess

def roadAccessWorkMeetsRequirements (_work : RoadAccessWork)
    (meetsRegulations approvalHandled : Bool) : Bool :=
  meetsRegulations && approvalHandled

theorem access_reconstruction_requires_approval (meetsRegulations : Bool) :
    roadAccessWorkMeetsRequirements .rebuildAccess meetsRegulations false = false := by
  simp [roadAccessWorkMeetsRequirements]

example : roadAccessWorkMeetsRequirements .addIntersection true true = true := by decide
example : roadAccessWorkMeetsRequirements .rebuildAccess true false = false := by decide
example : roadAccessWorkMeetsRequirements .addAccess false true = false := by decide
```

</details>

### [江苏省道路运输条例](https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89)

索引公布日 2024-05-29，施行日 2024-09-01。

> 第二十二条　线路在县（市、区）境内或者毗邻县（市、区）间，起讫地至少有一端在乡（镇）、村，有道路旅客运输站（以下称客运站）或者固定发车点，并具备道路通行条件的，可以开行农村客运班线。
> 农村客运班线可以根据农村居民生产生活实际需求，实行循环营运、专线营运、公交化营运和预约营运等方式。

[第 22 条 · 第一款农村客运班线 · 查看 Lean 形式化](江苏省道路运输条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款农村客运班线。线路范围、乡村端点、客运站或固定发车点及道路通行条件均须符合规定。 -/
def ruralRouteEligible (sameCounty adjacentCounties ruralEndpoint passengerStation
    fixedDeparture roadPassable : Bool) : Bool :=
  (sameCounty || adjacentCounties) && ruralEndpoint &&
    (passengerStation || fixedDeparture) && roadPassable

theorem adjacentCountiesWithFixedDeparture :
    ruralRouteEligible false true true false true true = true := by decide

example : ruralRouteEligible true false true true false true = true := by decide
example : ruralRouteEligible true false false true true true = false := by decide
```

</details>

> 第四十三条　从事道路货物运输站（场）经营、机动车维修经营、机动车驾驶人员培训等经营活动，应当具备国家规定的条件；在依法向市场监管部门办理有关登记手续后，向所在地县（市、区）交通运输主管部门进行备案。交通运输主管部门应当将备案结果向社会公示。

[第 43 条 · 备案时序和主管机关 · 查看 Lean 形式化](江苏省道路运输条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 备案时序和主管机关。所列经营活动应具备国家规定的条件，并在市场登记后向所在地县级交通运输主管部门备案。 -/
def filingDue (coveredActivity marketRegistrationComplete : Bool) : Bool :=
  coveredActivity && marketRegistrationComplete

theorem listedActivityAfterRegistration : filingDue true true = true := by decide

example : filingDue true false = false := by decide
example : filingDue false true = false := by decide
```

</details>

### [江苏省邮政条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第二十三条　邮政企业从业人员投交包裹和给据印刷品时，收件人或者代收人确认包装完好、重量相符的，应当予以签收；发现外包装破损等异常情况时，有权要求当面开拆验视，对内件短少、损毁或者与运单不符的，可以拒绝签收，并在运单上注明原因、时间，签署姓名。邮政企业与寄件人另有约定的，从其约定。

[第 23 条 · 包裹及给据印刷品的拒签 · 查看 Lean 形式化](江苏省邮政条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 包裹及给据印刷品的拒签。外包装异常时可要求当面开拆验视。验视发现内件短少、损毁或与运单不符时，可拒签并在运单记录原因、时间和姓名。另有约定的从约定。 -/
def defaultRefusalAllowed
    (inspected short damaged mismatch agreement : Bool) : Bool :=
  inspected && (short || damaged || mismatch) && !agreement

theorem waybillMismatchAllowsRefusal (short damaged : Bool) :
    defaultRefusalAllowed true short damaged true false = true := by
  simp [defaultRefusalAllowed]

example : defaultRefusalAllowed true true false false false = true := by decide
example : defaultRefusalAllowed true false false false false = false := by decide
example : defaultRefusalAllowed true false true false true = false := by decide
```

</details>

> 第二十八条　邮政企业设置提供邮政普遍服务的邮政营业场所，应当在正式营业前五日内书面报邮政管理部门备案。
> 邮政企业撤销提供邮政普遍服务的邮政营业场所或者停止办理、限制办理邮政普遍服务业务，应当经邮政管理部门批准后向社会公告。
> 邮政企业设置邮政普遍服务代办网点，或者将邮政普遍服务自办网点转为代办网点，应当报邮政管理部门备案。

[第 28 条 · 邮政普遍服务的审批及公告 · 查看 Lean 形式化](江苏省邮政条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 邮政普遍服务的审批及公告。邮政企业撤销邮政普遍服务营业场所或者停止、限制办理邮政普遍服务业务，须获邮政管理部门批准后向社会公告。 -/
def approvalAndNoticeSatisfied (withdraw stop restrict approved announced : Bool)
    (approvalOrder announcementOrder : Nat) : Bool :=
  !(withdraw || stop || restrict) ||
    (approved && announced && decide (approvalOrder < announcementOrder))

theorem priorAnnouncementFails (approved announced : Bool)
    (approvalOrder announcementOrder : Nat) (h : announcementOrder ≤ approvalOrder) :
    approvalAndNoticeSatisfied true false false approved announced
      approvalOrder announcementOrder = false := by
  have notLater : ¬ approvalOrder < announcementOrder := Nat.not_lt.mpr h
  simp [approvalAndNoticeSatisfied, notLater]

example : approvalAndNoticeSatisfied false true false true true 1 2 = true := by decide
example : approvalAndNoticeSatisfied false false true false true 1 2 = false := by decide
```

</details>

### [江苏省野生动物保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第七条　县级以上地方人民政府林业、渔业渔政主管部门（以下统称野生动物保护主管部门）分别主管本行政区域内陆生、水生野生动物保护工作。
> 县级以上地方人民政府有关部门按照职责分工，共同做好野生动物保护工作。
> 乡镇人民政府、街道办事处协助做好本行政区域内野生动物保护工作。

[第 7 条 · 第一款 · 查看 Lean 形式化](江苏省野生动物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。县级以上地方人民政府林业和渔业渔政主管部门分别主管本行政区域内陆生和水生野生动物保护工作 -/
inductive ProtectionAuthority where
  | forestry
  | fishery
  deriving DecidableEq

def protectionAuthority (countyOrAbove withinJurisdiction terrestrial : Bool) :
    Option ProtectionAuthority :=
  if countyOrAbove && withinJurisdiction then
    some (if terrestrial then .forestry else .fishery)
  else none

theorem forestryForTerrestrialMatters :
    protectionAuthority true true true = some .forestry := rfl

example : protectionAuthority true true false = some .fishery := by decide
example : protectionAuthority true false true = none := by decide
example : protectionAuthority false true false = none := by decide
```

</details>

> 第八条　任何单位和个人都有保护野生动物及其栖息地的义务，有权制止和举报虐待、伤害、非法利用野生动物以及侵占、破坏野生动物资源等违法行为。
> 对在野生动物保护、救助、宣传教育、科学研究、人工繁育等工作中做出显著成绩的单位和个人，按照国家和省有关规定予以表彰、奖励。

[第 8 条 · 第二款 · 查看 Lean 形式化](江苏省野生动物保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。在条款所列工作中做出显著成绩的单位和个人，按照国家和省有关规定予以表彰、奖励 -/
def recognitionApplies (organization individual significantAchievement applicableRequirementsMet : Bool) :
    Bool :=
  (organization || individual) && significantAchievement && applicableRequirementsMet

theorem recognitionForOrganizationsOrIndividuals (individual : Bool) :
    recognitionApplies true individual true true = true := by
  cases individual <;> decide

example : recognitionApplies false true true true = true := by decide
example : recognitionApplies false true false true = false := by decide
example : recognitionApplies true false true false = false := by decide
```

</details>

### [江苏省铁路安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be)

索引公布日 2021-12-02，施行日 2022-05-01。

> 第十三条　从事铁路建设工程勘察、设计、施工、监理活动的单位应当依法取得相应资质，在其资质等级许可的范围内从事铁路工程建设活动，并加强对从业人员的资格管理。
> 铁路建设单位应当选择具备相应资质等级的勘察、设计、施工、监理单位进行工程建设，督促勘察、设计、施工、监理单位以及其他与铁路建设工程安全生产有关的单位实施安全风险管控和安全隐患排查治理，并对建设工程的质量安全进行监督检查，制作检查记录留存备查。

[第 13 条 · 铁路工程单位的资质与人员资格管理 · 查看 Lean 形式化](江苏省铁路安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 铁路工程单位的资质与人员资格管理。从事勘察、设计、施工、监理的单位应依法取得相应资质，在许可范围内从事活动并加强人员资格管理。 -/
def RailwayEngineeringQualification (credential withinScope personnelManagement : Bool) : Prop :=
  credential = true ∧ withinScope = true ∧ personnelManagement = true

theorem railwayEngineeringRequiresLicensedScope {credential withinScope personnelManagement : Bool}
    (h : RailwayEngineeringQualification credential withinScope personnelManagement) :
    withinScope = true :=
  h.2.1

example : RailwayEngineeringQualification true true true := by
  unfold RailwayEngineeringQualification
  decide

example : ¬ RailwayEngineeringQualification true false true := by
  unfold RailwayEngineeringQualification
  decide
```

</details>

> 第五十四条　编制本省铁路建设规划时，应当征求长江三角洲等区域相关省（市）的意见，推动区域内铁路建设规划相互协调。

[第 54 条 · 编制本省铁路建设规划时的区域协商 · 查看 Lean 形式化](江苏省铁路安全管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 编制本省铁路建设规划时的区域协商。编制本省铁路建设规划时须征求长三角等区域相关省市意见，并推动区域建设规划相互协调。 -/
def ProvincialRailwayCoordination (drafting consulted promotesCoordination : Bool) : Prop :=
  drafting = true → consulted = true ∧ promotesCoordination = true

theorem provincialRailwayPlanningRequiresConsultation {consulted promotesCoordination : Bool}
    (h : ProvincialRailwayCoordination true consulted promotesCoordination) :
    consulted = true :=
  (h rfl).1

example : ProvincialRailwayCoordination true true true := by
  unfold ProvincialRailwayCoordination
  decide

example : ¬ ProvincialRailwayCoordination true false true := by
  unfold ProvincialRailwayCoordination
  decide
```

</details>

### [江苏省长江水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第二十条　因控制不力导致重点水污染物排放总量超过控制指标，造成下游水域地表水功能区水质达不到规定标准且造成严重后果的，由有关人民政府根据国家和省有关规定进行地区间横向生态保护补偿。

[第 20 条 · 第二十条 · 查看 Lean 形式化](江苏省长江水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条。地区间横向生态保护补偿须有控制不力导致总量超标、下游水质未达标和严重后果。 -/
def triggersHorizontalCompensation
    (weakControlCausedExcess downstreamBelowStandard seriousConsequences : Bool) : Bool :=
  weakControlCausedExcess && downstreamBelowStandard && seriousConsequences

theorem noCompensationWithoutSeriousConsequences (weakControlCausedExcess downstreamBelowStandard : Bool) :
    triggersHorizontalCompensation weakControlCausedExcess downstreamBelowStandard false = false := by
  cases weakControlCausedExcess <;> cases downstreamBelowStandard <;> decide

example : triggersHorizontalCompensation true true true = true := by decide
example : triggersHorizontalCompensation true false true = false := by decide
```

</details>

> 第二十五条　超过重点水污染物排放总量控制指标的地区，下达控制指标的生态环境主管部门应当责令该地区人民政府限期削减辖区内重点水污染物排放总量。

[第 25 条 · 第二十五条 · 查看 Lean 形式化](江苏省长江水污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十五条。只有超过总量控制指标才触发下达指标的生态环境主管部门作出限期削减命令。 -/
def triggersReductionOrder (total indicator : Nat) : Bool :=
  decide (indicator < total)

theorem atIndicatorNoReductionOrder (indicator : Nat) :
    triggersReductionOrder indicator indicator = false := by
  simp [triggersReductionOrder]

example : triggersReductionOrder 121 120 = true := by decide
example : triggersReductionOrder 119 120 = false := by decide
```

</details>

### [江苏省长江船舶污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十二条　沿江设区的市、县（市、区）人民政府应当统筹规划建设船舶污染物、废弃物的接收、转运和处置设施，每两年评估一次船舶污染物、废弃物接收、转运和处置能力，并根据评估结果动态调整完善接收、转运和处置设施。
> 沿江县级以上地方人民政府应当对船舶洗舱站和水上绿色综合服务区等港口综合保障体系建设和运行管理，给予必要的资金支持和政策扶持。

[第 12 条 · 第一款的定期评估 · 查看 Lean 形式化](江苏省长江船舶污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的定期评估。沿江设区的市、县级人民政府每两年评估一次相关接收、转运和处置能力，以距上一次评估的整年数表示周期 -/
def capacityAssessmentDue (coveredGovernment : Bool) (yearsSinceAssessment : Nat) : Prop :=
  coveredGovernment = true ∧ 2 ≤ yearsSinceAssessment

theorem biennial_capacity_assessment_due (yearsSinceAssessment : Nat) :
    capacityAssessmentDue true yearsSinceAssessment ↔ 2 ≤ yearsSinceAssessment := by
  simp [capacityAssessmentDue]

example : capacityAssessmentDue true 2 := by
  unfold capacityAssessmentDue
  decide
example : ¬ capacityAssessmentDue true 1 := by
  unfold capacityAssessmentDue
  decide
example : ¬ capacityAssessmentDue false 3 := by
  unfold capacityAssessmentDue
  decide
```

</details>

> 第六十六条　违反国家规定造成长江水域生态环境损害的，国家规定的机关或者法律规定的组织有权请求侵权人承担修复责任、赔偿损失和有关费用。
> 违反国家规定造成长江水域生态环境损害，需要修复、赔偿的，省、设区的市人民政府或者其指定的部门、机构应当与造成环境污染和生态破坏的企业事业单位和其他生产经营者就损害赔偿进行磋商。
> 地方人民政府依法获得的生态环境损害赔偿资金，按照国家有关规定管理和使用。

[第 66 条 · 第一款的生态环境损害请求权 · 查看 Lean 形式化](江苏省长江船舶污染防治条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的生态环境损害请求权。违反国家规定并造成长江水域生态环境损害时，国家规定的机关或者法律规定的组织有权请求侵权人承担修复责任、赔偿损失和有关费用 -/
def hasRestorationClaim
    (violation causedYangtzeDamage designatedAgency statutoryOrganization : Bool) : Bool :=
  violation && causedYangtzeDamage && (designatedAgency || statutoryOrganization)

theorem restoration_claim_requires_eligible_claimant
    (violation causedYangtzeDamage designatedAgency statutoryOrganization : Bool)
    (claim : hasRestorationClaim violation causedYangtzeDamage designatedAgency
      statutoryOrganization = true) :
    designatedAgency = true ∨ statutoryOrganization = true := by
  cases violation <;> cases causedYangtzeDamage <;> cases designatedAgency <;>
    cases statutoryOrganization <;> simp_all [hasRestorationClaim]

example : hasRestorationClaim true true false true = true := by decide
example : hasRestorationClaim true true false false = false := by decide
example : hasRestorationClaim true false true false = false := by decide
```

</details>

### [江苏省防洪条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第十七条　本省防洪区分为蓄滞洪区、防洪保护区、洪泛区。
> 本省蓄滞洪区、防洪保护区、洪泛区的范围由省水行政主管部门在防洪规划或者防御洪水方案中划定，经省以上人民政府批准后予以公告。

[第 17 条 · 防洪区划定与公告 · 查看 Lean 形式化](江苏省防洪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防洪区划定与公告。省水行政主管部门在防洪规划或者防御洪水方案中划定相关防洪区范围，经省以上人民政府批准后公告。 -/
def floodZoneAnnouncementReady
    (provincialWaterAuthority inFloodPlan inDefensePlan approvedAtLeastProvincially : Bool) : Bool :=
  provincialWaterAuthority && (inFloodPlan || inDefensePlan) && approvedAtLeastProvincially

theorem announcementAfterApprovedDelineation :
    floodZoneAnnouncementReady true true false true = true ∧
    floodZoneAnnouncementReady true false true true = true := ⟨rfl, rfl⟩

example : floodZoneAnnouncementReady true true true false = false := rfl
example : floodZoneAnnouncementReady true false false true = false := rfl
```

</details>

> 第三十六条　河道、湖泊以及海堤的治理和防洪工程设施的建设和维护管理所需资金，按照事权和财权相统一的原则，分级负责。除中央财政投入外，省财政预算中安排的资金，主要用于省重点工程的建设以及省管工程的维护管理。设区的市、县财政应当承担本地区内防洪工程设施的建设和维护管理所需资金。城市防洪工程设施的建设和维护管理所需资金，由城市人民政府承担。

[第 36 条 · 城市防洪工程设施经费 · 查看 Lean 形式化](江苏省防洪条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市防洪工程设施经费。城市人民政府承担城市防洪工程设施建设和维护管理所需经费。 -/
def cityMustFund (urbanFloodWork construction maintenanceManagement : Bool) : Bool :=
  urbanFloodWork && (construction || maintenanceManagement)

theorem cityFundsUrbanFloodWorks :
    cityMustFund true true false = true ∧ cityMustFund true false true = true := ⟨rfl, rfl⟩

example : cityMustFund false true true = false := rfl
example : cityMustFund true false false = false := rfl
```

</details>

### [江苏省防震减灾条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1)

索引公布日 2017-06-03，施行日 2017-07-01。

> 第十三条　地震监测台网实行统一规划，分级、分类建设和管理。地震监测台网密度应当满足地震监测预报工作的需要。
> 全省地震监测台网由省级地震监测台网和市、县级地震监测台网组成，其建设资金和运行经费应当列入财政预算。

[第 13 条 · 省级和市、县级地震监测台网的财政预算 · 查看 Lean 形式化](江苏省防震减灾条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省级和市、县级地震监测台网的财政预算。全省地震监测台网由省级和市、县级台网组成，其建设资金与运行经费均应列入财政预算。 -/
inductive NetworkLevel where
  | province | city | county | other

inductive NetworkExpense where
  | construction | operation

def InBudgetScope (level : NetworkLevel) (_expense : NetworkExpense) : Bool :=
  match level with
  | .province | .city | .county => true
  | .other => false

theorem localNetworkFundsBelongInBudget (expense : NetworkExpense) :
    InBudgetScope .city expense = true ∧ InBudgetScope .county expense = true :=
  ⟨rfl, rfl⟩

example : InBudgetScope .province .construction = true := rfl
example : InBudgetScope .other .operation = false := rfl
```

</details>

> 第十七条　省人民政府负责管理地震工作的部门应当组织召开震情会商会，对地震预测意见和可能与地震有关的异常现象进行分析研究，形成震情会商意见，报省人民政府；经震情会商形成地震预报意见的，在报省人民政府前，应当组织专家进行评审，作出评审结果，并提出对策建议。
> 设区的市人民政府负责管理地震工作的部门可以组织召开震情会商会，形成的会商意见向省人民政府负责管理地震工作的部门报告。

[第 17 条 · 震情会商意见的报送与预报意见的报前评审 · 查看 Lean 形式化](江苏省防震减灾条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 震情会商意见的报送与预报意见的报前评审。省级会商形成预报意见时，报省政府前应组织专家评审，形成评审结果并提出对策建议。 -/
def ForecastReviewComplete (expertReview reviewResult advice : Bool) : Bool :=
  expertReview && reviewResult && advice

theorem forecastRequiresAllReviewSteps (expertReview reviewResult advice : Bool) :
    ForecastReviewComplete expertReview reviewResult advice = true ↔
      expertReview = true ∧ reviewResult = true ∧ advice = true := by
  simp [ForecastReviewComplete, Bool.and_eq_true, and_assoc]

example : ForecastReviewComplete true true true = true := rfl
example : ForecastReviewComplete true true false = false := rfl
```

</details>

### [江苏省院前医疗急救条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634)

索引公布日 2022-03-31，施行日 2022-05-01。

> 第九条　急救中心应当遵守医疗卫生管理法律、法规，按照院前医疗急救工作准则和质量控制规范制定相应的规章制度。
> 急救中心应当设置与院前医疗急救需求相适应的呼叫线路，实行二十四小时值班制度，及时接听、接收呼叫电话和文字信息。
> 调度呼叫电话录音、文字信息、派车记录等资料应当至少保存三年。救护车出车、运行的视频资料应当至少保存三个月。

[第 9 条 · 档案最低保留期限 · 查看 Lean 形式化](江苏省院前医疗急救条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案最低保留期限。调度呼叫电话录音、文字信息和派车记录至少保留三年，救护车出车、运行视频至少保留三个月。 -/
def retentionCompliant (dispatchYears videoMonths : Nat) : Prop :=
  3 ≤ dispatchYears ∧ 3 ≤ videoMonths

theorem both_retention_minima_required (dispatchYears videoMonths : Nat) :
    retentionCompliant dispatchYears videoMonths ↔
      dispatchYears ≥ 3 ∧ videoMonths ≥ 3 := Iff.rfl

example : retentionCompliant 3 3 := by unfold retentionCompliant; decide
example : ¬ retentionCompliant 4 2 := by unfold retentionCompliant; decide
```

</details>

> 第十三条　任何单位和个人不得骚扰、恶意拨打“120”呼叫号码和谎报急救信息，不得阻碍救护车、急救人员执行院前医疗急救任务，不得侮辱、殴打急救人员或者以其他方式扰乱院前医疗急救秩序。

[第 13 条 · 公共呼叫秩序 · 查看 Lean 形式化](江苏省院前医疗急救条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共呼叫秩序。任何单位和个人不得骚扰、恶意拨打公共急救呼叫号码或谎报急救信息。 -/
def prohibitedCallConduct (harassment maliciousCall falseReport : Bool) : Bool :=
  harassment || maliciousCall || falseReport

theorem any_listed_call_misconduct_is_prohibited (harassment maliciousCall falseReport : Bool) :
    prohibitedCallConduct harassment maliciousCall falseReport = true ↔
      harassment = true ∨ maliciousCall = true ∨ falseReport = true := by
  simp [prohibitedCallConduct, Bool.or_eq_true, or_assoc]

example : prohibitedCallConduct false false true = true := rfl
example : prohibitedCallConduct false false false = false := rfl
```

</details>

### [江苏省集体协商条例](https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf)

索引公布日 2023-01-12，施行日 2023-05-01。

> 第二十七条　用人单位和职工方可以聘请本单位以外的有关专业人员作为本方协商代表参加协商，但人数不得超过本方代表总数的三分之一，且不得担任首席协商代表。

[第 27 条 · 外聘协商代表 · 查看 Lean 形式化](江苏省集体协商条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外聘协商代表。外聘人数不得超过本方代表总数的三分之一，外聘人员不得担任首席代表。 -/
def outsideRepresentativesAllowed (outside total : Nat) (outsideChief : Bool) : Bool :=
  decide (3 * outside ≤ total) && !outsideChief

theorem outsideRepresentatives_requireBoth (outside total : Nat) (outsideChief : Bool)
    (allowed : outsideRepresentativesAllowed outside total outsideChief = true) :
    3 * outside ≤ total ∧ outsideChief = false := by
  simp [outsideRepresentativesAllowed] at allowed
  exact allowed

example : outsideRepresentativesAllowed 2 6 false = true := by decide
example : outsideRepresentativesAllowed 2 5 false = false := by decide
example : outsideRepresentativesAllowed 1 6 true = false := by decide
```

</details>

> 第三十条　用人单位应当保障协商代表履行职责所必要的工作条件和工作时间。协商代表因履行职责占用工作时间，视为提供正常劳动。
> 协商代表在任期内，用人单位无正当理由不得扣发、降低其工资和福利，不得调动其工作岗位和免除职务、降低职级。
> 协商代表在任期内，用人单位不得单方变更或者解除其劳动合同；其劳动合同期限短于任期的，自动延长至任期期满。个人有严重违反劳动纪律或者用人单位规章制度等重大过失行为、退休或者本人不愿延长劳动合同期限的除外。

[第 30 条 · 协商代表的劳动合同自动延长 · 查看 Lean 形式化](江苏省集体协商条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协商代表的劳动合同自动延长。劳动合同期限短于任期时自动延长至任期期满，但重大过失、退休或本人不愿延长时除外。期限用同一时间轴上的终点表示。 -/
def contractExtends (contractEnd termEnd : Nat)
    (seriousFault retired declines : Bool) : Bool :=
  decide (contractEnd < termEnd) && !(seriousFault || retired || declines)

theorem contractExtension_blockedByException (contractEnd termEnd : Nat)
    (seriousFault retired declines : Bool)
    (exceptionApplies : (seriousFault || retired || declines) = true) :
    contractExtends contractEnd termEnd seriousFault retired declines = false := by
  simp [contractExtends, exceptionApplies]

example : contractExtends 12 15 false false false = true := by decide
example : contractExtends 12 15 false true false = false := by decide
example : contractExtends 15 15 false false false = false := by decide
```

</details>

### [江苏省非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662)

索引公布日 2013-01-15。

> 第十四条　文化主管部门和其他有关部门对在调查中取得的非物质文化遗产资料和实物，应当妥善保存，防止损毁、流失；其他有关部门取得的资料复制件、实物图片及电子档案，应当汇总后提交同级文化主管部门保存。

[第 14 条 · 调查资料的汇总提交 · 查看 Lean 形式化](江苏省非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查资料的汇总提交。其他有关部门在调查中取得的资料复制件、实物图片、电子档案应汇总后提交同级文化主管部门保存 -/
def mustSubmitSurveyCopies (otherDepartment obtainedInSurvey : Bool)
    (documentCopy objectPhoto digitalRecord : Bool) : Prop :=
  otherDepartment = true ∧ obtainedInSurvey = true ∧
    (documentCopy = true ∨ objectPhoto = true ∨ digitalRecord = true)

theorem submission_requires_listed_material
    {department survey copy photo record : Bool}
    (h : mustSubmitSurveyCopies department survey copy photo record) :
    department = true ∧ (copy = true ∨ photo = true ∨ record = true) :=
  ⟨h.1, h.2.2⟩

example : mustSubmitSurveyCopies true true false true false := by
  unfold mustSubmitSurveyCopies
  decide

example : ¬ mustSubmitSurveyCopies true false true false false := by
  unfold mustSubmitSurveyCopies
  decide
```

</details>

> 第二十五条　对列入非物质文化遗产代表性项目名录的项目，文化主管部门可以认定保护单位和代表性传承人。
> 认定保护单位和代表性传承人，应当经五名以上专家评议、专家评审委员会审议并公示。公示有异议的，按照本条例第二十条第二款的规定处理。

[第 25 条 · 名录项目的认定程序 · 查看 Lean 形式化](江苏省非物质文化遗产保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 名录项目的认定程序。保护单位或代表性传承人的认定要求项目列入名录，至少五名专家评议，经专家评审委员会审议并公示，如有异议须按第二十条第二款处理 -/
def recognitionRequirements (listed : Bool) (expertCount : Nat)
    (committeeDeliberated publicized objection processedUnderArticle20 : Bool) : Prop :=
  listed = true ∧ 5 ≤ expertCount ∧ committeeDeliberated = true ∧
    publicized = true ∧ (objection = false ∨ processedUnderArticle20 = true)

theorem unresolved_objection_blocks_recognition
    (listed : Bool) (experts : Nat) (deliberated publicized : Bool) :
    ¬ recognitionRequirements listed experts deliberated publicized true false := by
  intro h
  rcases h.2.2.2.2 with impossible | impossible <;> contradiction

example : recognitionRequirements true 5 true true false false := by
  unfold recognitionRequirements
  decide

example : ¬ recognitionRequirements true 4 true true false false := by
  unfold recognitionRequirements
  decide
```

</details>

### [江苏省非税收入管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3)

索引公布日 2025-01-14，施行日 2025-01-14。

> 第八条　设立涉企行政事业性收费，应当有法律、行政法规依据或者经国务院批准。
> 省人民政府及其财政、价格主管部门设立前款规定以外的行政事业性收费项目，应当遵循法律、法规和国务院及其财政、价格主管部门的规定，并根据经济社会发展情况适时取消、停止执行本省设立的行政事业性收费项目或者降低执收标准，减轻公民、法人和其他组织的负担。
> 对依法设立的行政事业性收费，实行目录清单管理。目录清单之外的，一律不得收取。

[第 8 条 · 第一、三款 · 查看 Lean 形式化](江苏省非税收入管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、三款。涉企收费项目须有法律或行政法规依据，或者经国务院批准；收费项目一律受目录清单约束。 -/
def meetsEnterpriseFeeRequirements
    (statutoryBasis stateCouncilApproval listed : Bool) : Bool :=
  (statutoryBasis || stateCouncilApproval) && listed

theorem unlistedEnterpriseFeeBarred (statutoryBasis stateCouncilApproval : Bool) :
    meetsEnterpriseFeeRequirements statutoryBasis stateCouncilApproval false = false := by
  simp [meetsEnterpriseFeeRequirements]

example : meetsEnterpriseFeeRequirements false true true = true := by decide
example : meetsEnterpriseFeeRequirements false false true = false := by decide
example : meetsEnterpriseFeeRequirements true false false = false := by decide
```

</details>

> 第十二条　公民、法人或者其他组织（以下简称缴款人）应当按照规定履行非税收入缴纳义务，不得拒绝缴纳。
> 对违法设立非税收入项目、扩大执收范围、提高执收标准以及违法使用票据执收非税收入的，缴款人有权拒绝缴纳并向有关部门举报。

[第 12 条 · 第二款 · 查看 Lean 形式化](江苏省非税收入管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。违法设立项目、扩大执收范围、提高执收标准、违法使用票据执收四种事由任一成立，缴款人即有权拒缴并举报。 -/
def hasArticle12RefusalAndReportGround
    (unlawfulEstablishment expandedScope raisedStandard unlawfulReceipt : Bool) : Bool :=
  unlawfulEstablishment || expandedScope || raisedStandard || unlawfulReceipt

theorem unlawfulReceiptSuffices
    (unlawfulEstablishment expandedScope raisedStandard : Bool) :
    hasArticle12RefusalAndReportGround
      unlawfulEstablishment expandedScope raisedStandard true = true := by
  simp [hasArticle12RefusalAndReportGround]

example : hasArticle12RefusalAndReportGround false false true false = true := by decide
example : hasArticle12RefusalAndReportGround false false false false = false := by decide
```

</details>

### [江苏省预防化解矛盾纠纷条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad)

索引公布日 2025-05-30，施行日 2025-07-01。

> 第十一条　对跨行政区域、部门、行业或者涉及人数众多、社会影响较大的矛盾纠纷应当建立会商机制，加强协调配合和工作联动，共同进行化解；必要时，可以由共同的上级机关或者有关组织协调推动化解。

[第 11 条 · 会商机制的建立条件 · 查看 Lean 形式化](江苏省预防化解矛盾纠纷条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会商机制的建立条件。跨行政区域、部门或行业，或者涉及人数众多、社会影响较大的纠纷，应建立会商机制。 -/
def requiresConsultation (crossRegion crossDepartment crossIndustry manyPeople majorImpact : Bool) : Bool :=
  crossRegion || crossDepartment || crossIndustry || manyPeople || majorImpact

theorem many_participants_trigger_consultation (crossRegion crossDepartment crossIndustry majorImpact : Bool) :
    requiresConsultation crossRegion crossDepartment crossIndustry true majorImpact = true := by
  cases crossRegion <;> cases crossDepartment <;> cases crossIndustry <;> rfl

example : requiresConsultation false false true false false = true := by decide
example : requiresConsultation false false false false false = false := by decide
```

</details>

> 第三十三条　公证机构根据当事人申请，依法办理公证事项和公证事务，及时明确权利义务，预防化解矛盾纠纷。
> 公证机构可以根据当事人申请或者人民法院委托，依法对有关事项进行核实，对矛盾纠纷进行调解。
> 公证机构出具的具有强制执行力的公证债权文书，一方当事人逾期不履行或者履行不适当的，对方当事人可以依法向有管辖权的人民法院申请执行。

[第 33 条 · 第三款公证债权文书的执行申请 · 查看 Lean 形式化](江苏省预防化解矛盾纠纷条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款公证债权文书的执行申请。公证机构出具的公证债权文书具有强制执行力，且一方逾期不履行或履行不适当时，对方可以依法向有管辖权的法院申请执行。 -/
def canApplyForExecution (notarialDebtInstrument enforceable overdueNonperformance improperPerformance courtHasJurisdiction : Bool) : Bool :=
  notarialDebtInstrument && enforceable && (overdueNonperformance || improperPerformance) && courtHasJurisdiction

theorem non_enforceable_instrument_bars_application_under_article (instrument overdue improper jurisdiction : Bool) :
    canApplyForExecution instrument false overdue improper jurisdiction = false := by
  cases instrument <;> rfl

example : canApplyForExecution true true false true true = true := by decide
example : canApplyForExecution true true true false false = false := by decide
```

</details>

### [江苏省预防未成年人犯罪条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d)

索引公布日 2024-07-31，施行日 2024-09-01。

> 第二十七条　对有严重不良行为的未成年人，父母或者其他监护人、所在学校无力管教或者管教无效的，可以向教育部门提出申请，经专门教育指导委员会评估同意，由教育部门决定送入专门学校接受专门教育。

[第 27 条 · 专门教育申请与审查 · 查看 Lean 形式化](江苏省预防未成年人犯罪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专门教育申请与审查。有严重不良行为且无力管教或管教无效时，监护人或所在学校可以申请；教育部门送入专门学校须经委员会评估同意。 -/
def article27MayApply (serious unable ineffective : Bool) : Bool :=
  serious && (unable || ineffective)

def article27MayOrderPlacement (serious unable ineffective application approved : Bool) : Bool :=
  article27MayApply serious unable ineffective && application && approved

theorem article27_noPlacementWithoutApproval (serious unable ineffective application : Bool) :
    article27MayOrderPlacement serious unable ineffective application false = false := by
  simp [article27MayOrderPlacement]

example : article27MayOrderPlacement true false true true true = true := by decide
example : article27MayOrderPlacement true true false false true = false := by decide
```

</details>

> 第三十六条　对刑满释放的未成年人，未成年犯管教所应当提前通知其父母或者其他监护人按时将其接回，并协助落实安置帮教措施或者其他后续措施；没有父母或者其他监护人、无法查明其父母或者其他监护人的，原执行机关应当提前通知未成年人原户籍所在地或者居住地的司法行政部门组织相关人员按时将其接回，所在地人民政府和有关部门、居（村）民委员会应当对其妥善安置。

[第 36 条 · 未成年人刑满释放接回通知 · 查看 Lean 形式化](江苏省预防未成年人犯罪条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未成年人刑满释放接回通知。刑满释放时通常提前通知父母或其他监护人；没有该亲属或监护人，或者无法查明的，提前通知相应司法行政部门。 -/
inductive Article36NoticeRecipient where
  | guardian | judicialAdministration
  deriving DecidableEq

def article36NoticeRecipient (released guardianExists guardianIdentifiable : Bool) :
    Option Article36NoticeRecipient :=
  if released then
    if guardianExists && guardianIdentifiable then some .guardian
    else some .judicialAdministration
  else none

theorem article36_unidentifiedGuardianNotice (guardianExists : Bool) :
    article36NoticeRecipient true guardianExists false = some .judicialAdministration := by
  simp [article36NoticeRecipient]

example : article36NoticeRecipient true true true = some .guardian := by decide
example : article36NoticeRecipient true false false = some .judicialAdministration := by decide
example : article36NoticeRecipient false false false = none := by decide
```

</details>

### [江苏省风景名胜区管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第十四条　在风景名胜区内从事法律、法规禁止范围以外的建设活动，应当经风景名胜区管理机构审核后，依照有关法律、法规的规定办理审批手续。

[第 14 条 · 风景名胜区内法律、法规禁止范围以外的建设活动 · 查看 Lean 形式化](江苏省风景名胜区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景名胜区内法律、法规禁止范围以外的建设活动。先经风景名胜区管理机构审核，再依法办理审批手续。 -/
def constructionProcedureSatisfied (inArea outsideProhibitions
    managementReviewed lawfulApprovalAfterReview : Bool) : Bool :=
  !(inArea && outsideProhibitions) || (managementReviewed && lawfulApprovalAfterReview)

theorem reviewAloneDoesNotCompleteConstructionProcedure :
    constructionProcedureSatisfied true true true false = false := by
  decide

example : constructionProcedureSatisfied true true true true = true := by decide
example : constructionProcedureSatisfied true true false true = false := by decide
```

</details>

> 第二十七条　在风景名胜区内为游览活动服务的商业、饮食、交通运输等行业和个体摊贩应当经风景名胜区管理机构同意，在规定的地点和营业范围内经营。

[第 27 条 · 风景名胜区内为游览活动服务的经营 · 查看 Lean 形式化](江苏省风景名胜区管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景名胜区内为游览活动服务的经营。须经管理机构同意，并在规定地点和营业范围内经营。 -/
def visitorBusinessRequirementsMet
    (managementConsent prescribedLocation prescribedBusinessScope : Bool) : Bool :=
  managementConsent && prescribedLocation && prescribedBusinessScope

theorem consentAndLocationDoNotExcuseExceedingBusinessScope :
    visitorBusinessRequirementsMet true true false = false := by
  decide

example : visitorBusinessRequirementsMet true true true = true := by decide
example : visitorBusinessRequirementsMet false true true = false := by decide
```

</details>

### [江苏省食品安全条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8)

索引公布日 2024-01-26，施行日 2024-06-01。

> 第二十二条　对就餐人数在五十人以下的单位食堂的食品安全管理，适用本省关于小餐饮的相关规定，依法需要取得食品经营许可的学校、托幼机构、养老机构食堂除外。

[第 22 条 · 单位食堂适用小餐饮规定 · 查看 Lean 形式化](江苏省食品安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位食堂适用小餐饮规定。就餐人数不超过五十人的单位食堂适用小餐饮规定，但依法需要许可的学校、托幼机构、养老机构食堂除外。 -/
def smallDiningRulesApply (diners : Nat) (specifiedInstitution licenseRequired : Bool) : Bool :=
  decide (diners ≤ 50) && !(specifiedInstitution && licenseRequired)

theorem licensedSpecifiedCanteenExcluded (diners : Nat) :
    smallDiningRulesApply diners true true = false := by
  simp [smallDiningRulesApply]

example : smallDiningRulesApply 50 true false = true := by decide
example : smallDiningRulesApply 51 false false = false := by decide
example : smallDiningRulesApply 20 true true = false := by decide
```

</details>

> 第三十三条　食品生产者应当按照规定标注生产日期、保质期。有两层以上包装的，鼓励食品生产者在与食品直接接触的包装上标注封口日期。
> 采用分装形式生产的食品，标注的生产日期应当为所分装食品的生产日期或者分装日期，标注的保质期不得超过所分装食品的保质期。

[第 33 条 · 分装食品的日期标注 · 查看 Lean 形式化](江苏省食品安全条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分装食品的日期标注。分装食品标注原食品生产日期或分装日期，且标注保质期不超过原食品保质期。 -/
def repackedLabelComplies (originalDate repackDate markedDate originalLife markedLife : Nat) : Bool :=
  ((markedDate == originalDate) || (markedDate == repackDate)) &&
    decide (markedLife ≤ originalLife)

theorem repackedShelfLifeCannotExceedOriginal
    (originalDate repackDate markedDate originalLife markedLife : Nat)
    (tooLong : originalLife < markedLife) :
    repackedLabelComplies originalDate repackDate markedDate originalLife markedLife = false := by
  simp [repackedLabelComplies, Nat.not_le.mpr tooLong]

example : repackedLabelComplies 10 12 12 30 30 = true := by decide
example : repackedLabelComplies 10 12 10 30 28 = true := by decide
example : repackedLabelComplies 10 12 11 30 28 = false := by decide
example : repackedLabelComplies 10 12 10 30 31 = false := by decide
```

</details>

### [江苏省食品小作坊和食品摊贩管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893)

索引公布日 2025-03-27，施行日 2025-03-27。

> 第二十一条　食品小作坊应当在生产加工场所的显著位置明示营业执照、食品小作坊登记证、食品安全承诺书、从业人员健康证明和使用的食品添加剂目录。

[第 21 条 · 食品小作坊在生产加工场所明示材料 · 查看 Lean 形式化](江苏省食品小作坊和食品摊贩管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 食品小作坊在生产加工场所明示材料。场所显著位置应明示五项列举材料。 -/
def article21Display (prominent license registration pledge healthProof additiveList : Bool) : Bool :=
  prominent && license && registration && pledge && healthProof && additiveList

theorem article21_requires_additive_list (additiveList : Bool) :
    article21Display true true true true true additiveList = additiveList := by
  rfl

example : article21Display true true true true true true = true := by decide
example : article21Display true true true true true false = false := by decide
example : article21Display false true true true true true = false := by decide
```

</details>

> 第二十二条　县级人民政府和乡镇人民政府、街道办事处应当根据实际需要，按照方便群众、合理布局的原则，在征求社会公众意见后，划定食品摊贩经营区域、确定经营时段，并向社会公布。
> 在划定区域外，乡镇人民政府、街道办事处根据群众需求，在不影响安全、交通、市容环保等情况下，可以在城市非主干道两侧临时指定一定路段、时段供食品摊贩经营。

[第 22 条 · 划定区域外的食品摊贩临时经营安排 · 查看 Lean 形式化](江苏省食品小作坊和食品摊贩管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划定区域外的食品摊贩临时经营安排。乡镇人民政府、街道办事处可按群众需求，在不影响安全、交通、市容环保等情况下，于城市非主干道两侧临时指定相应路段和时段。 -/
def article22TemporaryDesignation (outsideDesignated localAuthority publicDemand
    noSafetyImpact noTrafficImpact noAppearanceOrEnvironmentalImpact otherConditions
    urbanNonMainRoadside : Bool) : Bool :=
  outsideDesignated && localAuthority && publicDemand && noSafetyImpact &&
    noTrafficImpact && noAppearanceOrEnvironmentalImpact && otherConditions &&
    urbanNonMainRoadside

theorem article22_excludes_main_roads
    (outside authority demand safety traffic appearance other : Bool) :
    article22TemporaryDesignation outside authority demand safety traffic appearance other false =
      false := by
  simp [article22TemporaryDesignation]

example : article22TemporaryDesignation true true true true true true true true = true := by decide
example : article22TemporaryDesignation true true true true false true true true = false := by decide
```

</details>

### [江苏省高速公路条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3)

索引公布日 2025-09-30，施行日 2025-09-30。

> 第十二条　高速公路改建、扩建工程和高速公路互通出入口、服务区增设的建设管理应当按照新建高速公路的建设要求和管理规定实施。
> 高速公路经营管理单位增设、关停收费站或者变更收费站名称，应当经省人民政府批准；关停收费站以外的互通出入口、服务区或者变更服务区名称，应当经省交通运输部门批准。

[第 12 条 · 第二款 · 查看 Lean 形式化](江苏省高速公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。区分高速公路经营管理单位办理收费站事项和互通出入口、服务区事项的审批机关。 -/
inductive OperatorAction where
  | addTollStation | closeTollStation | renameTollStation
  | closeOtherInterchange | closeServiceArea | renameServiceArea

inductive ApprovalAuthority where
  | provincialGovernment | provincialTransportDepartment
  deriving DecidableEq

def requiredApproval : OperatorAction → ApprovalAuthority
  | .addTollStation | .closeTollStation | .renameTollStation => .provincialGovernment
  | .closeOtherInterchange | .closeServiceArea | .renameServiceArea =>
    .provincialTransportDepartment

theorem renaming_approvals_are_distinct :
    requiredApproval .renameTollStation = .provincialGovernment ∧
    requiredApproval .renameServiceArea = .provincialTransportDepartment := by
  exact ⟨rfl, rfl⟩

example : requiredApproval .closeOtherInterchange = .provincialTransportDepartment := rfl
example : requiredApproval .closeTollStation ≠ .provincialTransportDepartment := by decide
```

</details>

> 第二十三条　高速公路改建、扩建，需要移动、拆除在高速公路、公路用地、建筑控制区范围内的桥梁、渡槽、管线、电缆等设施的，高速公路建设单位应当按照不低于该设施原有的技术标准予以修复，或者给予相应的经济补偿。

[第 23 条 · 全条 · 查看 Lean 形式化](江苏省高速公路条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。高速公路改建、扩建需移动或拆除规定范围内设施时，核验建设单位的修复标准或相应经济补偿。 -/
def facilityDutyMet (reconstructionOrExpansion removalOrRelocation inCoveredArea
    repaired : Bool) (originalStandard repairedStandard : Nat)
    (correspondingCompensation : Bool) : Bool :=
  !(reconstructionOrExpansion && removalOrRelocation && inCoveredArea) ||
    (repaired && decide (originalStandard ≤ repairedStandard)) ||
    correspondingCompensation

theorem repair_required_without_compensation (repaired : Bool)
    (originalStandard repairedStandard : Nat) :
    facilityDutyMet true true true repaired originalStandard repairedStandard false = true ↔
      repaired = true ∧ originalStandard ≤ repairedStandard := by
  cases repaired <;> simp [facilityDutyMet]

example : facilityDutyMet true true true true 5 4 true = true := by decide
example : facilityDutyMet true true true true 5 4 false = false := by decide
```

</details>

### [江苏省高速公路灭火与应急救援条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438)

索引公布日 2023-07-27，施行日 2023-09-01。

> 第十条　高速公路建设单位应当根据有关规定在建设高速公路时同步配置消防设施；已建成通车高速公路的消防设施不足或者不能适应实际需要的，由高速公路经营管理单位增建、改建、配置或者进行技术改造。高速公路越江桥梁、特长隧道在建成通车前，建设单位应当会同当地消防救援机构进行灭火与应急救援测试、演练。
> 设有危险化学品运输车辆和大型客货运输车辆专用停车区的高速公路服务区，应当就近配置与灭火救援相适应的消防器材、灭火药剂。

[第 10 条 · 第一款已建成通车高速公路的消防设施 · 查看 Lean 形式化](江苏省高速公路灭火与应急救援条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款已建成通车高速公路的消防设施。已通车且设施不足或不能适应实际需要时，经营管理单位应落实设施改善。 -/
def requiresFacilityImprovement (openToTraffic insufficient unsuitable : Bool) : Bool :=
  openToTraffic && (insufficient || unsuitable)

theorem inadequateOperationalFacilitiesRequireImprovement (insufficient : Bool) :
    requiresFacilityImprovement true insufficient true = true := by
  cases insufficient <;> decide

example : requiresFacilityImprovement true true false = true := by decide
example : requiresFacilityImprovement false true true = false := by decide
example : requiresFacilityImprovement true false false = false := by decide
```

</details>

> 第十四条　高速公路消防救援队的人员招录、培训考核以及消防员岗位等级、退出转岗等实行统一管理。
> 高速公路消防救援队应当建立符合高速公路灭火与应急救援需要的执勤战备秩序，保持二十四小时驻勤备战；在依法保证人员休息休假权利的基础上，实行弹性工作时间制。

[第 14 条 · 第二款弹性工作时间制与休息休假、驻勤备战 · 查看 Lean 形式化](江苏省高速公路灭火与应急救援条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款弹性工作时间制与休息休假、驻勤备战。消防救援队在依法保证人员休息休假权利的基础上实行弹性工作时间制，同时保持二十四小时驻勤备战。 -/
def satisfiesDutySchedule (coverageHours : Nat) (restRights flexibleHours : Bool) : Bool :=
  decide (24 ≤ coverageHours) && restRights && flexibleHours

theorem flexibleDutyPreservesRestRights (coverageHours : Nat) (restRights : Bool)
    (covered : 24 ≤ coverageHours) :
    satisfiesDutySchedule coverageHours restRights true = restRights := by
  simp [satisfiesDutySchedule, covered]

example : satisfiesDutySchedule 24 true true = true := by decide
example : satisfiesDutySchedule 23 true true = false := by decide
example : satisfiesDutySchedule 24 false true = false := by decide
```

</details>

### [苏南国家自主创新示范区条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294)

索引公布日 2017-12-02，施行日 2018-02-01。

> 第二十八条　示范区内利用财政性资金设立的科技计划项目，可以按照国家和省规定的比例在项目经费中列支间接费用；间接费用的绩效支出纳入项目承担单位绩效工资总量管理的，不计入绩效工资总额基数。

[第 28 条 · 第二十八条前段 · 查看 Lean 形式化](苏南国家自主创新示范区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十八条前段。示范区内财政性资金设立的科技计划项目，可以按国家和省规定的比例列支间接费用 -/
def indirectCostsAllowed (inZone publiclyFunded sciencePlan : Prop)
    (claimed regulatorLimit : Nat) : Prop :=
  inZone ∧ publiclyFunded ∧ sciencePlan ∧ claimed ≤ regulatorLimit

theorem indirectCostsDeniedAboveLimit (inZone publiclyFunded sciencePlan : Prop)
    (claimed regulatorLimit : Nat) (above : regulatorLimit < claimed) :
    ¬ indirectCostsAllowed inZone publiclyFunded sciencePlan claimed regulatorLimit :=
  fun allowed => Nat.not_lt_of_ge allowed.2.2.2 above

example : indirectCostsAllowed True True True 20 20 :=
  ⟨True.intro, True.intro, True.intro, by decide⟩

example : ¬ indirectCostsAllowed True True True 21 20 :=
  indirectCostsDeniedAboveLimit True True True 21 20 (by decide)
```

</details>

> 第三十九条　政府设立的高等院校、研究开发机构等事业单位科研人员可以按照规定离岗创业，在示范区内创办科技型企业或者到企业从事科技成果转化，离岗期间保留人事关系和职称，三年内可以在原单位按照规定正常申报职称，其创业或者兼职期间工作业绩作为职称评审的依据。

[第 39 条 · 第三十九条职称申报 · 查看 Lean 形式化](苏南国家自主创新示范区条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十九条职称申报。符合规定离岗创业且在示范区从事所列活动的事业单位科研人员，可在三年内按规定在原单位正常申报职称 -/
def mayApplyAtOriginalUnit (eligibleResearcher compliantLeave compliantFiling
    inZone startedTechCompany transfersResults atOriginalUnit withinThreeYears : Prop) : Prop :=
  eligibleResearcher ∧ compliantLeave ∧ compliantFiling ∧ inZone ∧
    atOriginalUnit ∧ withinThreeYears ∧ (startedTechCompany ∨ transfersResults)

theorem eitherActivityQualifiesWithinWindow
    (eligibleResearcher compliantLeave compliantFiling inZone startedTechCompany
      transfersResults atOriginalUnit withinThreeYears : Prop)
    (researcher : eligibleResearcher) (leave : compliantLeave) (filing : compliantFiling)
    (location : inZone) (unit : atOriginalUnit) (time : withinThreeYears) :
    (startedTechCompany → mayApplyAtOriginalUnit eligibleResearcher compliantLeave
      compliantFiling inZone startedTechCompany transfersResults atOriginalUnit withinThreeYears) ∧
    (transfersResults → mayApplyAtOriginalUnit eligibleResearcher compliantLeave
      compliantFiling inZone startedTechCompany transfersResults atOriginalUnit withinThreeYears) :=
  ⟨fun company => ⟨researcher, leave, filing, location, unit, time, Or.inl company⟩,
   fun transfer => ⟨researcher, leave, filing, location, unit, time, Or.inr transfer⟩⟩

example : mayApplyAtOriginalUnit True True True True False True True True := by
  unfold mayApplyAtOriginalUnit
  decide

example : ¬ mayApplyAtOriginalUnit True True True True True True True False := by
  unfold mayApplyAtOriginalUnit
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [中国（江苏）自由贸易试验区条例](原文/中国（江苏）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230) | 73 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [6](中国（江苏）自由贸易试验区条例.lean#L11) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 9 条 · 分项义务](条文补录301.lean#L14) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L13) · [14](中国（江苏）自由贸易试验区条例.lean#L26) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 21 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 23 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 24 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 25 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 28 条 · 鼓励事项](条文补录1501.lean#L12) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 30 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 33 条 · 可选行为记录](条文补录14824.lean#L12) · [第 34 条 · 前件和对应事项之事前办理](条文补录19501.lean#L8) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 41 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 42 条 · 支持事项](条文补录1501.lean#L26) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 44 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 45 条 · 支持事项](条文补录1501.lean#L40) · [第 46 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 47 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 48 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 49 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 50 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 51 条 · 支持事项](条文补录1501.lean#L54) · [第 52 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 53 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 54 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 55 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 56 条 · 工作措施与目标分列核对](条文补录10401.lean#L259) · [第 57 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [第 58 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L31) · [第 60 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 64 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 65 条 · 及时办理](条文补录1201.lean#L26) · [第 66 条 · 单项政策用词核对](条文补录6401.lean#L105) · [第 67 条 · 单项政策用词核对](条文补录6401.lean#L124) · [第 68 条 · 单项政策用词核对](条文补录6401.lean#L143) · [第 69 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 70 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 71 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L26) · [第 72 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 73 条 · 施行日](条文补录14401.lean#L14) |
| [昆山深化两岸产业合作试验区条例](原文/昆山深化两岸产业合作试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 3 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L19) · [6](昆山深化两岸产业合作试验区条例.lean#L11) · [第 7 条 · 并列三项任务](条文补录1101.lean#L13) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 9 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 10 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [第 11 条 · 支持事项](条文补录1501.lean#L68) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [13](昆山深化两岸产业合作试验区条例.lean#L40) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L49) · [第 15 条 · 支持事项](条文补录1501.lean#L82) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L67) · [第 17 条 · 支持事项](条文补录1501.lean#L96) · [第 18 条 · 支持事项](条文补录1501.lean#L110) · [第 19 条 · 单项政策用词核对](条文补录6401.lean#L162) · [第 20 条 · 推动职责核对](条文补录2801.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L23) · [第 22 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L85) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L103) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 27 条 · 征求职责核对](条文补录2801.lean#L26) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 30 条 · 支持事项](条文补录1501.lean#L124) · [第 31 条 · 支持事项](条文补录1501.lean#L138) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L297) · [第 33 条 · 主体许可行为](条文补录901.lean#L12) · [第 34 条 · 支持事项](条文补录1501.lean#L152) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 37 条 · 条件义务](条文补录401.lean#L15) · [第 38 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 39 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L121) · [第 40 条 · 并列行为核对](条文补录2301.lean#L12) · [第 41 条 · 分句条件义务](条文补录601.lean#L14) · [第 42 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 43 条 · 法律法规转致](条文补录1001.lean#L13) · [第 44 条 · 工作措施与目标分列核对](条文补录10401.lean#L316) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 46 条 · 可选行为记录](条文补录9901.lean#L12) · [第 47 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 48 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 49 条 · 鼓励事项](条文补录1501.lean#L166) · [第 50 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 51 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 52 条 · 施行日](条文补录14401.lean#L28) |
| [江苏省12345热线条例](原文/江苏省12345热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L12) · [第 4 条 · 义务](行为规范002.lean#L1074) · [第 5 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [7](江苏省12345热线条例.lean#L11) · [第 8 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 9 条 · 如实提供](条文补录1201.lean#L39) · [第 10 条 · 义务](行为规范002.lean#L1078) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 12 条 · 工作日数余量](条文补录001.lean#L14) · [13](江苏省12345热线条例.lean#L34) · [第 14 条 · 期限余量](数值规则.lean#L11) · [第 15 条 · 列举情形之一](条文补录301.lean#L35) · [第 16 条 · 义务](行为规范002.lean#L1082) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 18 条 · 义务](行为规范002.lean#L1086) · [第 19 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 21 条 · 县级以上职责](条文补录701.lean#L14) · [第 22 条 · 直接负责事项](条文补录801.lean#L11) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 24 条 · 阶段义务](条文补录501.lean#L15) · [第 25 条 · 义务](行为规范002.lean#L1090) · [第 26 条 · 义务](行为规范002.lean#L1094) · [第 27 条 · 并列三项任务](条文补录1101.lean#L26) · [第 28 条 · 并列两项任务](条文补录1101.lean#L39) · [第 29 条 · 明示途径核对](条文补录2701.lean#L25) · [第 30 条 · 并列四项任务](条文补录1101.lean#L52) · [第 31 条 · 义务](行为规范002.lean#L1098) · [第 32 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 36 条 · 施行日](条文补录001.lean#L30) |
| [江苏省不动产登记条例](原文/江苏省不动产登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d) | 110 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 4 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L139) · [第 5 条 · 按分工核对职责与协同记录](条文补录14811.lean#L11) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 9 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 10 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 11 条 · 义务](行为规范003.lean#L12) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 13 条 · 义务](行为规范003.lean#L16) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 15 条 · 任一情形](条文补录001.lean#L43) · [第 16 条 · 任一情形](条文补录001.lean#L65) · [第 17 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [18](江苏省不动产登记条例.lean#L11) · [第 19 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 21 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 22 条 · 数量上限](条文补录101.lean#L13) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 24 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 25 条 · 许可条件与完整事项](条文补录14803.lean#L12) · [第 26 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L28) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 28 条 · 数量下限](条文补录101.lean#L24) · [第 29 条 · 工作日数余量](条文补录001.lean#L85) · [第 30 条 · 明确要求的前件与履行记录](条文补录17201.lean#L157) · [第 31 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L45) · [32](江苏省不动产登记条例.lean#L27) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 35 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 36 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 38 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 39 条 · 期限余量](数值规则.lean#L27) · [第 40 条 · 前件和对应事项之同时办理](条文补录19501.lean#L80) · [第 41 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 42 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 44 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L11) · [第 45 条 · 前件合读与选择办理](条文补录15301.lean#L101) · [第 46 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 47 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L9) · [第 48 条 · 首项明确行为的选择办理](条文补录18401.lean#L28) · [第 49 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 50 条 · 前件合读与选择办理](条文补录15301.lean#L137) · [第 52 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 53 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 54 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L29) · [第 55 条 · 前件合读与选择办理](条文补录15301.lean#L191) · [第 56 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 57 条 · 适用语境与履行义务](条文补录14832.lean#L11) · [第 58 条 · 前件合读与选择办理](条文补录15301.lean#L209) · [第 59 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 60 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 61 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 62 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 63 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L47) · [第 64 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 65 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 66 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 67 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 68 条 · 前件合读与选择办理](条文补录15301.lean#L317) · [第 69 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 70 条 · 报告报送要求](条文补录2401.lean#L11) · [第 71 条 · 前件合读与选择办理](条文补录15301.lean#L353) · [第 72 条 · 前件合读与选择办理](条文补录15301.lean#L371) · [第 73 条 · 前件和对应事项之事后办理](条文补录19501.lean#L116) · [第 74 条 · 前件合读与选择办理](条文补录15301.lean#L389) · [第 75 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 76 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 77 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 78 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 79 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 80 条 · 完整前件与应办分支](条文补录14808.lean#L11) · [第 81 条 · 前件合读与选择办理](条文补录15301.lean#L461) · [第 82 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 83 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 84 条 · 前件合读与选择办理](条文补录15301.lean#L515) · [第 85 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L45) · [第 86 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L62) · [第 87 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L79) · [第 88 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L96) · [第 89 条 · 日数余量](条文补录001.lean#L100) · [第 90 条 · 书面方式](条文补录1201.lean#L52) · [第 91 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L114) · [第 92 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 93 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 94 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L79) · [第 95 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 96 条 · 义务](行为规范003.lean#L20) · [第 97 条 · 正向行为及其限定核对](条文补录14828.lean#L12) · [第 98 条 · 单独分句中的选择办理](条文补录16401.lean#L47) · [第 99 条 · 可选申请及提议](条文补录14810.lean#L12) · [第 100 条 · 前件合读与选择办理](条文补录15301.lean#L569) · [第 101 条 · 前件合读与选择办理](条文补录15301.lean#L587) · [第 102 条 · 工作日数余量](条文补录001.lean#L114) · [第 103 条 · 主体许可行为](条文补录901.lean#L25) · [第 104 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 105 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L11) · [第 106 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 107 条 · 罚款区间](条文补录001.lean#L128) · [第 108 条 · 列明范围的单向归入](条文补录19401.lean#L30) · [第 109 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L113) · [第 110 条 · 施行日](条文补录14202.lean#L14) |
| [江苏省专业技术人员继续教育条例](原文/江苏省专业技术人员继续教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L56) · [第 3 条 · 办理程度核对](条文补录2501.lean#L13) · [第 4 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 5 条 · 义务](行为规范003.lean#L27) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 7 条 · 并列两项任务](条文补录1101.lean#L65) · [第 8 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 10 条 · 条件许可行为](条文补录901.lean#L38) · [第 11 条 · 分项义务](条文补录301.lean#L73) · [第 12 条 · 规定要求核对](条文补录1401.lean#L26) · [第 13 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 14 条 · 义务](行为规范003.lean#L31) · [15](江苏省专业技术人员继续教育条例.lean#L11) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 17 条 · 全部条件](条文补录001.lean#L141) · [第 18 条 · 如实提供](条文补录1201.lean#L65) · [第 19 条 · 义务](行为规范003.lean#L35) · [第 20 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [21](江苏省专业技术人员继续教育条例.lean#L29) · [第 22 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 23 条 · 鼓励事项](条文补录1501.lean#L194) · [第 24 条 · 两项措施逐项核对](条文补录10401.lean#L335) · [第 25 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 26 条 · 期限余量](数值规则.lean#L40) · [第 27 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 28 条 · 限期指令核对](条文补录2601.lean#L12) · [第 29 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 30 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 31 条 · 施行日](条文补录14202.lean#L28) |
| [江苏省专利促进条例](原文/江苏省专利促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c25f04220cd) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L94) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 义务](行为规范003.lean#L42) · [第 5 条 · 义务](行为规范003.lean#L46) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 两项政策用词核对](条文补录6401.lean#L181) · [第 8 条 · 并列四项任务](条文补录1101.lean#L78) · [第 9 条 · 义务](行为规范003.lean#L50) · [10](江苏省专利促进条例.lean#L11) · [第 11 条 · 奖励适用对象核对](条文补录4801.lean#L27) · [第 12 条 · 义务](行为规范003.lean#L54) · [第 13 条 · 两项政策用词核对](条文补录6401.lean#L200) · [第 14 条 · 鼓励事项](条文补录1501.lean#L208) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L219) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 17 条 · 条件许可行为](条文补录901.lean#L51) · [第 18 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 19 条 · 阶段义务](条文补录501.lean#L28) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 22 条 · 任一情形](条文补录001.lean#L159) · [第 23 条 · 条件义务](条文补录401.lean#L28) · [第 24 条 · 列举情形之一](条文补录301.lean#L110) · [第 25 条 · 义务](行为规范003.lean#L58) · [第 26 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 27 条 · 阶段义务](条文补录501.lean#L41) · [第 28 条 · 义务](行为规范003.lean#L62) · [第 29 条 · 条件许可行为](条文补录901.lean#L64) · [第 30 条 · 期限余量](数值规则.lean#L53) · [第 31 条 · 任一情形](条文补录001.lean#L176) · [32](江苏省专利促进条例.lean#L34) · [第 33 条 · 条件许可行为](条文补录901.lean#L77) · [第 34 条 · 义务](行为规范003.lean#L66) · [第 35 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 36 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L130) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 38 条 · 施行日](条文补录14202.lean#L42) |
| [江苏省中医药条例](原文/江苏省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4) | 77 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L130) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 4 条 · 义务](行为规范003.lean#L73) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 7 条 · 义务](行为规范003.lean#L77) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 10 条 · 鼓励事项](条文补录1501.lean#L236) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 12 条 · 义务](行为规范003.lean#L81) · [第 13 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 14 条 · 义务](行为规范003.lean#L85) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 17 条 · 条件义务](条文补录401.lean#L41) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 21 条 · 义务](行为规范003.lean#L89) · [第 22 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L88) · [第 23 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L175) · [第 24 条 · 义务](行为规范003.lean#L93) · [第 25 条 · 义务](行为规范003.lean#L97) · [第 26 条 · 义务](行为规范003.lean#L101) · [第 27 条 · 标准规范核对](条文补录1401.lean#L52) · [第 28 条 · 义务](行为规范003.lean#L105) · [第 29 条 · 义务](行为规范003.lean#L109) · [第 30 条 · 义务](行为规范003.lean#L113) · [第 31 条 · 并列两项任务](条文补录1101.lean#L91) · [第 33 条 · 义务](行为规范003.lean#L117) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 37 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 39 条 · 分句条件义务](条文补录601.lean#L40) · [第 40 条 · 义务](行为规范003.lean#L121) · [第 41 条 · 县级以上职责](条文补录701.lean#L27) · [第 42 条 · 县级以上职责](条文补录701.lean#L40) · [第 43 条 · 义务](行为规范003.lean#L125) · [第 44 条 · 义务](行为规范003.lean#L129) · [第 45 条 · 义务](行为规范003.lean#L133) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 47 条 · 义务](行为规范003.lean#L137) · [第 48 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 49 条 · 义务](行为规范003.lean#L141) · [第 50 条 · 鼓励事项](条文补录1501.lean#L250) · [第 51 条 · 义务](行为规范003.lean#L145) · [第 52 条 · 义务](行为规范003.lean#L149) · [第 53 条 · 义务](行为规范003.lean#L153) · [第 54 条 · 义务](行为规范003.lean#L157) · [第 55 条 · 义务](行为规范003.lean#L161) · [第 56 条 · 鼓励事项](条文补录1501.lean#L264) · [第 57 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 58 条 · 义务](行为规范003.lean#L165) · [59](江苏省中医药条例.lean#L11) · [第 60 条 · 鼓励事项](条文补录1501.lean#L292) · [第 61 条 · 义务](行为规范003.lean#L169) · [62](江苏省中医药条例.lean#L27) · [第 64 条 · 主体许可行为](条文补录901.lean#L90) · [第 65 条 · 义务](行为规范003.lean#L173) · [第 66 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 67 条 · 鼓励事项](条文补录1501.lean#L306) · [第 68 条 · 任一情形](条文补录001.lean#L195) · [第 69 条 · 义务](行为规范003.lean#L177) · [第 70 条 · 义务](行为规范003.lean#L181) · [第 71 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 72 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 74 条 · 罚款区间](数值规则.lean#L66) · [第 75 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 76 条 · 列明范围的单向归入](条文补录19401.lean#L52) · [第 77 条 · 施行日](条文补录14401.lean#L42) |
| [江苏省中小企业促进条例](原文/江苏省中小企业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 4 条 · 县级以上职责](条文补录701.lean#L53) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L30) · [第 7 条 · 义务](行为规范001.lean#L34) · [第 8 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L38) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 12 条 · 引导职责核对](条文补录2801.lean#L65) · [第 13 条 · 义务](行为规范001.lean#L42) · [第 14 条 · 义务](行为规范001.lean#L46) · [第 15 条 · 义务](行为规范001.lean#L50) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 18 条 · 义务](行为规范001.lean#L54) · [第 19 条 · 支持事项](条文补录1501.lean#L334) · [第 20 条 · 及时办理](条文补录1201.lean#L78) · [第 21 条 · 县级以上职责](条文补录701.lean#L66) · [第 22 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 23 条 · 单项政策用词核对](条文补录6401.lean#L238) · [第 24 条 · 义务](行为规范001.lean#L58) · [25](江苏省中小企业促进条例.lean#L11) · [第 26 条 · 单项政策用词核对](条文补录6401.lean#L257) · [第 27 条 · 义务](行为规范001.lean#L62) · [28](江苏省中小企业促进条例.lean#L34) · [第 29 条 · 可选行为记录](条文补录9901.lean#L31) · [第 30 条 · 单项政策用词核对](条文补录6401.lean#L276) · [第 31 条 · 义务](行为规范001.lean#L66) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L354) · [第 33 条 · 鼓励事项](条文补录1501.lean#L348) · [第 34 条 · 单项政策用词核对](条文补录6401.lean#L295) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 36 条 · 鼓励事项](条文补录1501.lean#L362) · [第 37 条 · 义务](行为规范001.lean#L70) · [第 38 条 · 义务](行为规范001.lean#L74) · [第 39 条 · 义务](行为规范001.lean#L78) · [第 40 条 · 义务](行为规范001.lean#L82) · [第 41 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 42 条 · 比例下限](条文补录101.lean#L43) · [第 43 条 · 义务](行为规范001.lean#L86) · [第 44 条 · 义务](行为规范001.lean#L90) · [第 45 条 · 单项政策用词核对](条文补录6401.lean#L314) · [第 46 条 · 义务](行为规范001.lean#L94) · [第 47 条 · 义务](行为规范001.lean#L98) · [第 48 条 · 支持职责核对](条文补录2801.lean#L78) · [第 49 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L12) · [第 50 条 · 义务](行为规范001.lean#L102) · [第 51 条 · 义务](行为规范001.lean#L106) · [第 52 条 · 义务](行为规范001.lean#L110) · [第 53 条 · 义务](行为规范001.lean#L114) · [第 54 条 · 义务](行为规范001.lean#L118) · [第 55 条 · 及时办理](条文补录1201.lean#L91) · [第 56 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 57 条 · 义务](行为规范001.lean#L122) · [第 58 条 · 义务](行为规范001.lean#L126) · [第 59 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 60 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 61 条 · 义务](行为规范001.lean#L130) · [第 62 条 · 义务与禁止](条文补录601.lean#L53) · [第 63 条 · 义务与禁止](条文补录601.lean#L66) · [第 64 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 65 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 66 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 67 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [第 68 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 69 条 · 义务](行为规范001.lean#L134) · [第 70 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 71 条 · 义务](行为规范001.lean#L138) · [第 72 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 73 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 74 条 · 施行日](条文补录14202.lean#L56) |
| [江苏省中小学生人身伤害事故预防与处理条例](原文/江苏省中小学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888) | 40 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L146) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 4 条 · 义务](行为规范003.lean#L188) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 6 条 · 义务](行为规范003.lean#L192) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 8 条 · 分项义务](条文补录301.lean#L162) · [第 9 条 · 义务](行为规范003.lean#L196) · [第 10 条 · 会同办理](条文补录1201.lean#L117) · [第 11 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 12 条 · 义务](行为规范003.lean#L200) · [第 13 条 · 义务](行为规范003.lean#L204) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 15 条 · 义务](行为规范003.lean#L208) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 17 条 · 义务](行为规范003.lean#L212) · [第 18 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 19 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L145) · [第 20 条 · 立即办理](条文补录1201.lean#L130) · [第 21 条 · 条件义务](条文补录401.lean#L54) · [第 22 条 · 日数余量](条文补录001.lean#L214) · [第 23 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L30) · [第 24 条 · 日数余量](条文补录001.lean#L228) · [第 25 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 26 条 · 期限余量](数值规则.lean#L79) · [第 28 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L9) · [29](江苏省中小学生人身伤害事故预防与处理条例.lean#L11) · [30](江苏省中小学生人身伤害事故预防与处理条例.lean#L27) · [第 31 条 · 义务](行为规范003.lean#L216) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 35 条 · 条件许可行为](条文补录901.lean#L103) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 39 条 · 前件合读与选择办理](条文补录15301.lean#L767) · [第 40 条 · 施行日](条文补录14401.lean#L56) |
| [江苏省乡村振兴促进条例](原文/江苏省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213) | 88 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L181) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 层级职责核对](条文补录4701.lean#L13) · [第 7 条 · 义务](行为规范001.lean#L145) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L149) · [第 11 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 13 条 · 义务](行为规范001.lean#L153) · [第 14 条 · 义务](行为规范001.lean#L157) · [第 15 条 · 各级职责](条文补录701.lean#L79) · [第 16 条 · 义务](行为规范001.lean#L161) · [第 17 条 · 县级以上职责](条文补录701.lean#L92) · [第 18 条 · 支持职责核对](条文补录2801.lean#L91) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 21 条 · 义务](行为规范001.lean#L165) · [第 22 条 · 义务](行为规范001.lean#L169) · [第 23 条 · 义务](行为规范001.lean#L173) · [第 24 条 · 义务](行为规范001.lean#L177) · [第 25 条 · 各级职责](条文补录701.lean#L105) · [第 26 条 · 义务](行为规范001.lean#L181) · [第 27 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 28 条 · 并列两项任务](条文补录1101.lean#L104) · [第 29 条 · 并列三项任务](条文补录1101.lean#L117) · [第 30 条 · 义务](行为规范001.lean#L185) · [第 31 条 · 义务](行为规范001.lean#L189) · [第 32 条 · 义务](行为规范001.lean#L193) · [第 33 条 · 义务](行为规范001.lean#L197) · [第 34 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 35 条 · 义务](行为规范001.lean#L201) · [第 36 条 · 义务](行为规范001.lean#L205) · [第 37 条 · 并列两项任务](条文补录1101.lean#L130) · [第 38 条 · 义务](行为规范001.lean#L209) · [第 39 条 · 义务](行为规范001.lean#L213) · [第 40 条 · 义务](行为规范001.lean#L217) · [第 41 条 · 义务](行为规范001.lean#L221) · [第 42 条 · 义务](行为规范001.lean#L225) · [第 43 条 · 加强工作](条文补录1701.lean#L12) · [第 44 条 · 义务](行为规范001.lean#L229) · [第 45 条 · 义务](行为规范001.lean#L233) · [第 46 条 · 义务](行为规范001.lean#L237) · [第 47 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 48 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 49 条 · 义务](行为规范001.lean#L241) · [第 50 条 · 义务](行为规范001.lean#L245) · [第 51 条 · 义务](行为规范001.lean#L249) · [第 52 条 · 义务](行为规范001.lean#L253) · [第 53 条 · 并列三项任务](条文补录1101.lean#L143) · [第 54 条 · 义务](行为规范001.lean#L257) · [第 55 条 · 制定文件](条文补录1601.lean#L64) · [第 56 条 · 并列四项任务](条文补录1101.lean#L156) · [第 57 条 · 义务](行为规范001.lean#L261) · [第 58 条 · 各级职责](条文补录701.lean#L118) · [第 59 条 · 义务](行为规范001.lean#L265) · [第 60 条 · 义务](行为规范001.lean#L269) · [第 61 条 · 义务](行为规范001.lean#L273) · [第 62 条 · 义务](行为规范001.lean#L277) · [第 63 条 · 并列两项任务](条文补录1101.lean#L169) · [第 64 条 · 义务](行为规范001.lean#L281) · [第 65 条 · 义务](行为规范001.lean#L285) · [66](江苏省乡村振兴促进条例.lean#L11) · [第 67 条 · 义务](行为规范001.lean#L289) · [第 68 条 · 义务](行为规范001.lean#L293) · [第 69 条 · 义务](行为规范001.lean#L297) · [第 70 条 · 各级职责](条文补录701.lean#L131) · [第 71 条 · 义务](行为规范001.lean#L301) · [第 72 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 73 条 · 并列原则核对](条文补录1401.lean#L65) · [第 74 条 · 义务](行为规范001.lean#L305) · [第 75 条 · 义务](行为规范001.lean#L309) · [第 76 条 · 义务](行为规范001.lean#L313) · [第 77 条 · 义务](行为规范001.lean#L317) · [78](江苏省乡村振兴促进条例.lean#L29) · [第 79 条 · 义务](行为规范001.lean#L321) · [第 80 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L43) · [第 81 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 82 条 · 鼓励事项](条文补录1501.lean#L376) · [第 83 条 · 义务](行为规范001.lean#L325) · [第 84 条 · 义务](行为规范001.lean#L329) · [第 85 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 86 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 87 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 88 条 · 施行日](条文补录14202.lean#L70) |
| [江苏省乡镇人民代表大会工作条例](原文/江苏省乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd7e7163ab9) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 每届会议任期起止核对](条文补录14819.lean#L10) · [第 3 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 5 条 · 清单职权适用](条文补录2001.lean#L13) · [第 6 条 · 行使条件与完整事项](条文补录2101.lean#L64) · [第 7 条 · 可选事项正反记录核对](条文补录9701.lean#L72) · [第 8 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 13 条 · 清单职权适用](条文补录2001.lean#L27) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 15 条 · 并列行为核对](条文补录2301.lean#L26) · [第 16 条 · 可选申请及提议](条文补录3101.lean#L68) · [17](江苏省乡镇人民代表大会工作条例.lean#L11) · [第 18 条 · 提请决定与决定记录](条文补录11601.lean#L13) · [第 19 条 · 提请决定与决定记录](条文补录11601.lean#L30) · [20](江苏省乡镇人民代表大会工作条例.lean#L28) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 23 条 · 分句条件义务](条文补录601.lean#L79) · [24](江苏省乡镇人民代表大会工作条例.lean#L45) · [第 25 条 · 全体过半数核对](条文补录3601.lean#L28) · [第 26 条 · 清单职责适用](条文补录2001.lean#L41) · [第 27 条 · 分项义务](条文补录301.lean#L197) · [第 28 条 · 向特定机关报告或申请](条文补录29201.lean#L8) · [第 29 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 30 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 31 条 · 分项义务](条文补录301.lean#L224) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 33 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 35 条 · 直接负责事项](条文补录801.lean#L71) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 38 条 · 施行日](条文补录14202.lean#L84) |
| [江苏省云台山风景名胜区管理条例](原文/江苏省云台山风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 明示办理依据和办理记录](条文补录14805.lean#L12) · [第 6 条 · 义务](行为规范003.lean#L223) · [第 7 条 · 义务](行为规范003.lean#L227) · [第 8 条 · 分类列举的正向归入](条文补录21201.lean#L12) · [第 9 条 · 并列行为核对](条文补录2301.lean#L40) · [第 10 条 · 义务](行为规范003.lean#L231) · [11](江苏省云台山风景名胜区管理条例.lean#L11) · [第 12 条 · 义务](行为规范003.lean#L235) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 15 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 16 条 · 禁止行为](条文补录001.lean#L243) · [第 17 条 · 义务](行为规范003.lean#L239) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 20 条 · 并列两项任务](条文补录1101.lean#L182) · [第 21 条 · 前件和对应事项之事后办理](条文补录19501.lean#L152) · [22](江苏省云台山风景名胜区管理条例.lean#L26) · [第 23 条 · 及时办理](条文补录1201.lean#L156) · [第 24 条 · 义务](行为规范003.lean#L243) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 27 条 · 义务](行为规范003.lean#L247) · [第 28 条 · 义务](行为规范003.lean#L251) · [第 29 条 · 义务](行为规范003.lean#L255) · [第 30 条 · 义务](行为规范003.lean#L259) · [第 31 条 · 义务](行为规范003.lean#L263) · [第 32 条 · 义务](行为规范003.lean#L267) · [第 33 条 · 罚款区间](数值规则.lean#L92) · [第 34 条 · 司法机关追究分支](条文补录1001.lean#L91) · [第 35 条 · 施行日](条文补录001.lean#L266) |
| [江苏省交通建设工程质量和安全生产监督管理条例](原文/江苏省交通建设工程质量和安全生产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da018431e3551f0fda) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L247) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 义务](行为规范003.lean#L274) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 7 条 · 两项政策用词核对](条文补录6401.lean#L333) · [第 8 条 · 义务](行为规范003.lean#L278) · [第 9 条 · 规定要求核对](条文补录1401.lean#L78) · [10](江苏省交通建设工程质量和安全生产监督管理条例.lean#L11) · [第 11 条 · 义务](行为规范003.lean#L282) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 13 条 · 义务](行为规范003.lean#L286) · [第 14 条 · 义务](行为规范003.lean#L290) · [第 15 条 · 义务](行为规范003.lean#L294) · [第 16 条 · 并列义务](条文补录401.lean#L67) · [第 17 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 18 条 · 并列行为核对](条文补录2301.lean#L54) · [第 19 条 · 并列行为核对](条文补录2301.lean#L68) · [第 20 条 · 分句条件义务](条文补录601.lean#L92) · [第 22 条 · 签署事项核对](条文补录3001.lean#L12) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 24 条 · 两项禁止](条文补录601.lean#L105) · [第 25 条 · 条件义务](条文补录401.lean#L80) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 29 条 · 义务](行为规范003.lean#L298) · [第 30 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L30) · [第 31 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 32 条 · 清单职责适用](条文补录2001.lean#L55) · [第 33 条 · 分句条件义务](条文补录601.lean#L118) · [第 34 条 · 义务](行为规范003.lean#L302) · [第 35 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 36 条 · 期限余量](数值规则.lean#L109) · [37](江苏省交通建设工程质量和安全生产监督管理条例.lean#L29) · [第 38 条 · 日数余量](条文补录001.lean#L279) · [第 39 条 · 日数余量](条文补录001.lean#L293) · [第 40 条 · 义务](行为规范003.lean#L306) · [第 41 条 · 义务](行为规范003.lean#L310) · [第 42 条 · 义务](行为规范003.lean#L314) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L104) · [第 44 条 · 罚款区间](条文补录001.lean#L307) · [第 45 条 · 罚款区间](条文补录001.lean#L320) · [第 46 条 · 罚款区间](条文补录001.lean#L333) · [第 47 条 · 罚款区间](条文补录001.lean#L346) · [第 48 条 · 罚款区间](条文补录001.lean#L363) · [第 49 条 · 罚款区间](条文补录001.lean#L376) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 51 条 · 前件合读与选择办理](条文补录15301.lean#L803) · [第 52 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 53 条 · 施行日](条文补录14202.lean#L98) |
| [江苏省产业技术研究院发展促进条例](原文/江苏省产业技术研究院发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714) | 32 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 4 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L193) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 分项义务](条文补录301.lean#L265) · [第 8 条 · 分项义务](条文补录301.lean#L288) · [第 9 条 · 按项核对权利行使](条文补录9301.lean#L29) · [第 10 条 · 分项义务](条文补录301.lean#L311) · [第 12 条 · 支持事项](条文补录1501.lean#L390) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 14 条 · 可选行为记录](条文补录9901.lean#L50) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [16](江苏省产业技术研究院发展促进条例.lean#L11) · [第 17 条 · 鼓励事项](条文补录1501.lean#L404) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L373) · [第 19 条 · 单项政策用词核对](条文补录6401.lean#L352) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L392) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 22 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 23 条 · 单项政策用词核对](条文补录6401.lean#L371) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L411) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 27 条 · 县级以上职责](条文补录701.lean#L144) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L103) · [30](江苏省产业技术研究院发展促进条例.lean#L27) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L430) · [第 32 条 · 施行日](条文补录001.lean#L389) |
| [江苏省人力资源市场条例](原文/江苏省人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L332) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 义务](行为规范003.lean#L321) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 义务](行为规范003.lean#L325) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L449) · [第 9 条 · 义务](行为规范003.lean#L329) · [第 10 条 · 义务](行为规范003.lean#L333) · [第 11 条 · 义务](行为规范003.lean#L337) · [第 12 条 · 义务](行为规范003.lean#L341) · [第 13 条 · 义务](行为规范003.lean#L345) · [第 14 条 · 单项政策用词核对](条文补录6401.lean#L390) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L409) · [第 16 条 · 单项政策用词核对](条文补录6401.lean#L428) · [第 17 条 · 政策表述与事项](条文补录14206.lean#L13) · [第 18 条 · 义务](行为规范003.lean#L349) · [第 19 条 · 单项政策用词核对](条文补录6401.lean#L447) · [20](江苏省人力资源市场条例.lean#L11) · [第 21 条 · 义务](行为规范003.lean#L353) · [第 22 条 · 并列三项任务](条文补录1101.lean#L195) · [第 23 条 · 义务](行为规范003.lean#L357) · [第 24 条 · 单项政策用词核对](条文补录6401.lean#L466) · [第 25 条 · 义务](行为规范003.lean#L361) · [第 26 条 · 县级以上职责](条文补录701.lean#L157) · [第 27 条 · 义务](行为规范003.lean#L365) · [第 28 条 · 义务](行为规范003.lean#L369) · [第 29 条 · 义务](行为规范003.lean#L373) · [第 30 条 · 义务](行为规范003.lean#L377) · [第 31 条 · 鼓励事项](条文补录1501.lean#L418) · [第 32 条 · 如实提供](条文补录1201.lean#L182) · [第 33 条 · 义务与禁止](条文补录601.lean#L131) · [第 34 条 · 分句条件义务](条文补录601.lean#L144) · [35](江苏省人力资源市场条例.lean#L26) · [第 36 条 · 义务](行为规范003.lean#L381) · [第 37 条 · 未满周岁](条文补录101.lean#L58) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 39 条 · 规定要求核对](条文补录1401.lean#L91) · [第 40 条 · 并列两项任务](条文补录1101.lean#L208) · [第 41 条 · 义务](行为规范003.lean#L385) · [第 42 条 · 并列行为核对](条文补录2301.lean#L82) · [第 43 条 · 义务](行为规范003.lean#L389) · [第 44 条 · 义务](行为规范003.lean#L393) · [第 45 条 · 义务](行为规范003.lean#L397) · [第 46 条 · 义务](行为规范003.lean#L401) · [第 47 条 · 义务](行为规范003.lean#L405) · [第 48 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 49 条 · 法律法规转致](条文补录1001.lean#L130) · [第 50 条 · 施行日](条文补录001.lean#L402) |
| [江苏省人口与计划生育条例](原文/江苏省人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 县级以上职责](条文补录701.lean#L170) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 5 条 · 明示途径核对](条文补录2701.lean#L90) · [第 6 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 8 条 · 义务](行为规范003.lean#L412) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 10 条 · 直接负责事项](条文补录801.lean#L116) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 12 条 · 组织开展活动](条文补录1701.lean#L25) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 14 条 · 义务](行为规范003.lean#L416) · [第 15 条 · 明确事项核对](条文补录3001.lean#L25) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 17 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [18](江苏省人口与计划生育条例.lean#L11) · [第 19 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 20 条 · 制定编制主体](条文补录2201.lean#L12) · [第 21 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 24 条 · 数量下限](条文补录101.lean#L83) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L468) · [第 26 条 · 义务](行为规范003.lean#L420) · [第 27 条 · 义务](行为规范003.lean#L424) · [第 28 条 · 义务](行为规范003.lean#L428) · [第 29 条 · 义务](行为规范003.lean#L432) · [第 30 条 · 县级以上职责](条文补录701.lean#L183) · [31](江苏省人口与计划生育条例.lean#L36) · [第 32 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 33 条 · 义务](行为规范003.lean#L436) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 35 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L487) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 38 条 · 单独分句中的禁止行为](条文补录16401.lean#L101) · [第 39 条 · 可选办理方式](条文补录3101.lean#L82) · [第 40 条 · 办理管理主体](条文补录2201.lean#L25) · [第 41 条 · 完整前件与指定办理分支](条文补录14808.lean#L28) · [第 42 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L96) · [第 43 条 · 罚款区间](数值规则.lean#L123) · [第 44 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 45 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 46 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 47 条 · 施行日](条文补录14202.lean#L112) |
| [江苏省人民代表大会专门委员会工作条例（试行）](原文/江苏省人民代表大会专门委员会工作条例（试行）.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c86a170949) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 决定审批主体](条文补录2201.lean#L38) · [第 3 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 4 条 · 领导关系与事项归属](条文补录23201.lean#L8) · [第 5 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L506) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [9](江苏省人民代表大会专门委员会工作条例（试行）.lean#L11) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 12 条 · 决定审批主体](条文补录2201.lean#L51) · [13](江苏省人民代表大会专门委员会工作条例（试行）.lean#L28) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 15 条 · 本地机关的归属和特定职务](条文补录31401.lean#L25) · [第 16 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 17 条 · 本地机关的归属和特定职务](条文补录31401.lean#L41) · [第 18 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 19 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L57) · [第 20 条 · 本地机关的归属和特定职务](条文补录31401.lean#L73) · [第 21 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 24 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L89) · [第 25 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 28 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L105) · [第 29 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L121) · [30](江苏省人民代表大会专门委员会工作条例（试行）.lean#L44) · [31](江苏省人民代表大会专门委员会工作条例（试行）.lean#L58) · [第 33 条 · 单独分句中的履行义务](条文补录16401.lean#L119) · [第 34 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 35 条 · 条件许可行为](条文补录901.lean#L116) · [第 36 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 37 条 · 施行日](条文补录14202.lean#L126) |
| [江苏省人民代表大会代表建议、批评和意见处理办法](原文/江苏省人民代表大会代表建议、批评和意见处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd685dd3aad) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 向特定机关报告或申请](条文补录29201.lean#L26) · [第 3 条 · 向特定机关报告或申请](条文补录29201.lean#L44) · [第 5 条 · 义务](行为规范003.lean#L443) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L157) · [8](江苏省人民代表大会代表建议、批评和意见处理办法.lean#L11) · [第 9 条 · 明示途径核对](条文补录2701.lean#L103) · [第 10 条 · 主体许可行为](条文补录901.lean#L129) · [第 11 条 · 办理管理主体](条文补录2201.lean#L64) · [第 12 条 · 任一情形](条文补录001.lean#L415) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 义务](行为规范003.lean#L447) · [第 16 条 · 义务](行为规范003.lean#L451) · [第 17 条 · 条件义务](条文补录401.lean#L106) · [18](江苏省人民代表大会代表建议、批评和意见处理办法.lean#L26) · [第 19 条 · 并列行为核对](条文补录2301.lean#L96) · [第 20 条 · 数量上限](条文补录101.lean#L97) · [第 21 条 · 并列两项任务](条文补录1101.lean#L221) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 23 条 · 主体许可行为](条文补录901.lean#L142) · [第 24 条 · 分句条件义务](条文补录601.lean#L170) · [第 25 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 27 条 · 施行日](条文补录14202.lean#L143) |
| [江苏省人民代表大会代表议案处理办法](原文/江苏省人民代表大会代表议案处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954159a9052821) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [2](江苏省人民代表大会代表议案处理办法.lean#L11) · [第 3 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 5 条 · 分句条件义务](条文补录601.lean#L183) · [第 6 条 · 义务](行为规范001.lean#L336) · [第 7 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 9 条 · 条件许可行为](条文补录901.lean#L155) · [第 10 条 · 条件许可行为](条文补录901.lean#L168) · [第 11 条 · 阶段义务](条文补录501.lean#L67) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 16 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 17 条 · 按项核对可选方式](条文补录9301.lean#L63) · [第 18 条 · 阶段义务](条文补录501.lean#L80) · [第 19 条 · 并列义务](条文补录401.lean#L119) · [第 20 条 · 督促职责核对](条文补录2801.lean#L117) · [21](江苏省人民代表大会代表议案处理办法.lean#L31) · [第 22 条 · 施行日](条文补录14202.lean#L157) |
| [江苏省人民代表大会常务委员会联系省人民代表大会代表办法](原文/江苏省人民代表大会常务委员会联系省人民代表大会代表办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128349cd574a7) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 本地机关的归属和特定职务](条文补录31401.lean#L137) · [第 3 条 · 直接负责事项](条文补录801.lean#L131) · [第 4 条 · 本地机关的归属和特定职务](条文补录31401.lean#L153) · [5](江苏省人民代表大会常务委员会联系省人民代表大会代表办法.lean#L11) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 7 条 · 条件许可行为](条文补录901.lean#L181) · [第 8 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 11 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 12 条 · 组织活动](条文补录1701.lean#L38) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 14 条 · 义务](行为规范001.lean#L343) · [第 15 条 · 直接负责事项](条文补录801.lean#L146) · [第 16 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 17 条 · 本地机关的归属和特定职务](条文补录31401.lean#L169) · [第 18 条 · 条件许可行为](条文补录901.lean#L194) · [19](江苏省人民代表大会常务委员会联系省人民代表大会代表办法.lean#L26) · [第 20 条 · 施行日](条文补录14202.lean#L171) |
| [江苏省人民代表大会常务委员会议事规则](原文/江苏省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e) | 68 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 5 条 · 办理程度核对](条文补录2501.lean#L78) · [第 6 条 · 条件许可行为](条文补录901.lean#L207) · [第 7 条 · 前件和对应事项之事后办理](条文补录19501.lean#L188) · [第 8 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 9 条 · 事前履责分支核对](条文补录3701.lean#L54) · [第 10 条 · 过半数](条文补录101.lean#L108) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 13 条 · 可选决策程序](条文补录3101.lean#L96) · [第 14 条 · 所据情况和办理记录](条文补录10901.lean#L63) · [第 15 条 · 决定审批主体](条文补录2201.lean#L77) · [第 16 条 · 条件义务](条文补录401.lean#L132) · [第 17 条 · 义务](行为规范003.lean#L458) · [第 18 条 · 会议公开和议程暂缓条件](条文补录11401.lean#L11) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 20 条 · 分句条件义务](条文补录601.lean#L209) · [21](江苏省人民代表大会常务委员会议事规则.lean#L11) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 23 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 24 条 · 可选办理方式](条文补录3101.lean#L110) · [第 25 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 27 条 · 期间授权分支核对](条文补录3701.lean#L68) · [第 28 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 29 条 · 条件许可行为](条文补录901.lean#L220) · [第 30 条 · 可选行为记录](条文补录9901.lean#L69) · [第 31 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 32 条 · 暂缓表决记录](条文补录9901.lean#L88) · [第 33 条 · 可选行为记录](条文补录9901.lean#L107) · [第 34 条 · 决定审批主体](条文补录2201.lean#L90) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 36 条 · 可选行为记录](条文补录9901.lean#L126) · [第 37 条 · 可选委托记录](条文补录9901.lean#L145) · [第 38 条 · 条件许可行为](条文补录901.lean#L233) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 40 条 · 可选事项正反记录核对](条文补录9701.lean#L132) · [第 41 条 · 当时履责分支核对](条文补录3701.lean#L82) · [第 42 条 · 可选议事与提交程序](条文补录3101.lean#L124) · [第 43 条 · 可选行为记录](条文补录9901.lean#L164) · [44](江苏省人民代表大会常务委员会议事规则.lean#L31) · [第 45 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 46 条 · 条件义务](条文补录401.lean#L145) · [第 47 条 · 可选决策程序](条文补录3101.lean#L138) · [第 48 条 · 可选行为记录](条文补录9901.lean#L183) · [第 49 条 · 决定审批主体](条文补录2201.lean#L103) · [第 50 条 · 可选行为记录](条文补录9901.lean#L202) · [第 51 条 · 义务](行为规范003.lean#L462) · [第 52 条 · 过半数](条文补录101.lean#L122) · [第 53 条 · 期间授权分支核对](条文补录3701.lean#L96) · [第 54 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 55 条 · 过半数](条文补录101.lean#L136) · [第 56 条 · 过半数](条文补录101.lean#L149) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 58 条 · 日数余量](条文补录001.lean#L432) · [第 59 条 · 登记备案要求](条文补录2401.lean#L24) · [第 60 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 61 条 · 登记备案要求](条文补录2401.lean#L37) · [第 62 条 · 期限余量](数值规则.lean#L137) · [第 63 条 · 义务](行为规范003.lean#L466) · [第 64 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 65 条 · 可选申请及提议](条文补录3101.lean#L152) · [第 66 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 67 条 · 义务](行为规范003.lean#L470) · [第 68 条 · 施行日](条文补录14202.lean#L185) |
| [江苏省人民代表大会议事规则](原文/江苏省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L100) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L80) · [5](江苏省人民代表大会议事规则.lean#L11) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 7 条 · 比例下限](条文补录101.lean#L163) · [第 8 条 · 按项核对列明工作](条文补录9301.lean#L80) · [第 9 条 · 前件和对应事项之事前办理](条文补录19501.lean#L206) · [第 10 条 · 办理程度核对](条文补录2501.lean#L91) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 12 条 · 可选行为记录](条文补录9901.lean#L221) · [第 13 条 · 过半数](条文补录101.lean#L176) · [第 14 条 · 本地机关的归属和特定职务](条文补录31401.lean#L185) · [第 15 条 · 过半数](条文补录101.lean#L190) · [第 16 条 · 按项核对审议与决定事项](条文补录9301.lean#L97) · [第 17 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 18 条 · 决定审批主体](条文补录2201.lean#L116) · [第 19 条 · 报告报送要求](条文补录2401.lean#L50) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 21 条 · 可选行为记录](条文补录9901.lean#L240) · [第 22 条 · 义务](行为规范001.lean#L350) · [第 23 条 · 条件义务](条文补录401.lean#L158) · [第 24 条 · 会议信息公开项目核对](条文补录11401.lean#L30) · [第 25 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 26 条 · 办理程度核对](条文补录2501.lean#L104) · [第 27 条 · 可选行为记录](条文补录9901.lean#L259) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 29 条 · 并列行为核对](条文补录2301.lean#L110) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 31 条 · 及时办理](条文补录1201.lean#L195) · [第 32 条 · 数量下限](条文补录101.lean#L205) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L224) · [第 36 条 · 可选申请及提议](条文补录3101.lean#L180) · [第 37 条 · 报告报送要求](条文补录2401.lean#L63) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 39 条 · 邀请职责核对](条文补录2801.lean#L130) · [第 40 条 · 及时办理](条文补录1201.lean#L208) · [第 41 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L113) · [第 42 条 · 按参照援引核对办理](条文补录9401.lean#L107) · [第 43 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 44 条 · 如实提供](条文补录1201.lean#L221) · [第 45 条 · 数量下限](条文补录101.lean#L217) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 47 条 · 公示公开要求](条文补录2401.lean#L76) · [第 48 条 · 组织实施主体](条文补录2201.lean#L129) · [第 49 条 · 阶段义务](条文补录501.lean#L93) · [第 50 条 · 登记备案要求](条文补录2401.lean#L89) · [第 51 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 53 条 · 条件许可行为](条文补录901.lean#L246) · [第 54 条 · 分句条件义务](条文补录601.lean#L222) · [55](江苏省人民代表大会议事规则.lean#L33) · [第 56 条 · 条件义务](条文补录401.lean#L171) · [第 57 条 · 可选行为记录](条文补录9901.lean#L278) · [第 58 条 · 主体许可行为](条文补录901.lean#L259) · [第 59 条 · 条件义务](条文补录401.lean#L184) · [第 60 条 · 义务](行为规范001.lean#L354) · [第 61 条 · 代表发言表决范围](条文补录18601.lean#L9) · [第 62 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 63 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 64 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 65 条 · 过半数](条文补录101.lean#L229) · [第 66 条 · 投票表决方式与适用事项](条文补录23101.lean#L8) · [第 67 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 68 条 · 施行日](条文补录14202.lean#L202) |
| [江苏省人民调解条例](原文/江苏省人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 可选行为记录](条文补录9901.lean#L297) · [第 4 条 · 分项义务](条文补录301.lean#L348) · [第 5 条 · 义务](行为规范003.lean#L477) · [第 6 条 · 义务](行为规范003.lean#L481) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L485) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L194) · [第 11 条 · 村居委员会职责](条文补录701.lean#L196) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L208) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 14 条 · 适用语境与选择办理](条文补录13801.lean#L62) · [第 15 条 · 日数余量](条文补录001.lean#L445) · [第 16 条 · 义务](行为规范003.lean#L485) · [第 17 条 · 制定编制主体](条文补录2201.lean#L142) · [18](江苏省人民调解条例.lean#L11) · [第 19 条 · 任一情形](条文补录001.lean#L460) · [第 20 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 21 条 · 事后授权分支核对](条文补录3701.lean#L110) · [第 22 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 23 条 · 通知告知要求](条文补录2401.lean#L102) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L222) · [第 25 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 26 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 27 条 · 清单义务适用](条文补录2001.lean#L69) · [第 28 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 29 条 · 义务限定核对·实施方](条文补录10001.lean#L54) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L129) · [31](江苏省人民调解条例.lean#L40) · [第 32 条 · 工作日数余量](条文补录001.lean#L480) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 34 条 · 阶段义务](条文补录501.lean#L106) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L124) · [第 36 条 · 期限余量](数值规则.lean#L150) · [第 37 条 · 阶段义务](条文补录501.lean#L119) · [第 38 条 · 义务](行为规范003.lean#L489) · [第 39 条 · 义务](行为规范003.lean#L493) · [第 40 条 · 义务](行为规范003.lean#L497) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 42 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 44 条 · 施行日](条文补录14202.lean#L219) |
| [江苏省企业事业单位内部治安保卫条例](原文/江苏省企业事业单位内部治安保卫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1) | 40 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L366) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 4 条 · 义务](行为规范003.lean#L504) · [第 5 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L9) · [6](江苏省企业事业单位内部治安保卫条例.lean#L11) · [第 7 条 · 工作日数余量](条文补录001.lean#L494) · [第 9 条 · 义务](行为规范003.lean#L508) · [第 10 条 · 义务](行为规范003.lean#L512) · [第 11 条 · 前件合读与禁止行为](条文补录15301.lean#L911) · [第 12 条 · 数量下限](条文补录101.lean#L243) · [第 13 条 · 义务](行为规范003.lean#L516) · [第 14 条 · 义务](行为规范003.lean#L520) · [第 15 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 16 条 · 义务](行为规范003.lean#L524) · [第 17 条 · 期限余量](数值规则.lean#L164) · [第 18 条 · 年满周岁](条文补录101.lean#L256) · [19](江苏省企业事业单位内部治安保卫条例.lean#L26) · [第 20 条 · 分项义务](条文补录301.lean#L382) · [第 21 条 · 禁止行为](条文补录001.lean#L521) · [第 22 条 · 义务](行为规范003.lean#L528) · [第 23 条 · 标准规范核对](条文补录1401.lean#L104) · [第 24 条 · 分项义务](条文补录301.lean#L404) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 26 条 · 所引规范类别与依据范围](条文补录31701.lean#L39) · [第 27 条 · 数量上限](条文补录101.lean#L267) · [第 28 条 · 数量上限](条文补录101.lean#L278) · [第 29 条 · 条件义务](条文补录401.lean#L197) · [第 30 条 · 条件义务](条文补录401.lean#L210) · [第 31 条 · 任一情形](条文补录001.lean#L542) · [第 32 条 · 任一情形](条文补录001.lean#L563) · [第 33 条 · 罚款区间](条文补录001.lean#L580) · [第 34 条 · 罚款区间](条文补录001.lean#L593) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 36 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L47) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 39 条 · 义务](行为规范003.lean#L532) · [第 40 条 · 施行日](条文补录14401.lean#L70) |
| [江苏省企业技术进步条例](原文/江苏省企业技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14814.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14831.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L361) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 义务](行为规范001.lean#L365) · [第 7 条 · 机构身份与应办事项记录](条文补录14823.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L369) · [第 9 条 · 两项措施逐项核对](条文补录14826.lean#L12) · [第 10 条 · 县级以上职责](条文补录701.lean#L209) · [第 11 条 · 列举首项与共同条件之按项核对政策支持](条文补录18701.lean#L12) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 13 条 · 义务](行为规范001.lean#L373) · [第 14 条 · 义务履行逐份记录核对](条文补录14829.lean#L12) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 17 条 · 工作措施与目标分列核对](条文补录14826.lean#L31) · [第 18 条 · 转引依据与办理记录](条文补录14817.lean#L10) · [19](江苏省企业技术进步条例.lean#L11) · [第 20 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [21](江苏省企业技术进步条例.lean#L37) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 工作措施与目标分列核对](条文补录14826.lean#L50) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L525) · [第 25 条 · 列明手段与对应事项核对](条文补录14816.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L377) · [第 27 条 · 可选行为记录](条文补录14824.lean#L31) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 29 条 · 主体许可行为](条文补录901.lean#L272) · [第 30 条 · 义务](行为规范001.lean#L381) · [第 31 条 · 义务](行为规范001.lean#L385) · [第 32 条 · 义务](行为规范001.lean#L389) · [第 33 条 · 指定主体实际经办的核对](条文补录14821.lean#L10) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 35 条 · 施行日](条文补录14202.lean#L233) |
| [江苏省企业民主管理条例](原文/江苏省企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf44d58f1141) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L118) · [第 5 条 · 义务](行为规范003.lean#L539) · [第 6 条 · 逐项职权核对](条文补录4301.lean#L44) · [第 7 条 · 逐项权利行使核对](条文补录7901.lean#L12) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 9 条 · 数量下限](条文补录101.lean#L289) · [第 10 条 · 义务](行为规范003.lean#L543) · [11](江苏省企业民主管理条例.lean#L11) · [12](江苏省企业民主管理条例.lean#L34) · [第 13 条 · 过半数](条文补录101.lean#L306) · [第 14 条 · 报告报送要求](条文补录2401.lean#L115) · [第 15 条 · 可选行为记录](条文补录9901.lean#L316) · [第 16 条 · 逐项职权核对](条文补录4301.lean#L60) · [第 17 条 · 义务限定核对·用途限定](条文补录10001.lean#L75) · [第 18 条 · 可选行为记录](条文补录9901.lean#L335) · [第 19 条 · 禁止行为与对象同案核对](条文补录7601.lean#L124) · [第 20 条 · 听取职责核对](条文补录2801.lean#L143) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 22 条 · 按项核对可选方式](条文补录9301.lean#L131) · [第 23 条 · 义务](行为规范003.lean#L547) · [第 24 条 · 分项义务](条文补录301.lean#L422) · [第 25 条 · 阶段义务](条文补录501.lean#L132) · [第 26 条 · 义务](行为规范003.lean#L551) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 28 条 · 罚款区间](数值规则.lean#L179) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 31 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 32 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 33 条 · 施行日](条文补录14202.lean#L247) |
| [江苏省优化营商环境条例](原文/江苏省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d) | 82 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L445) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 4 条 · 义务](行为规范003.lean#L558) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 8 条 · 各级职责](条文补录701.lean#L222) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 11 条 · 两项措施逐项核对](条文补录10401.lean#L544) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L504) · [第 13 条 · 工作日数余量](条文补录001.lean#L606) · [第 14 条 · 各级职责](条文补录701.lean#L235) · [第 15 条 · 县级以上职责](条文补录701.lean#L248) · [第 16 条 · 鼓励事项](条文补录1501.lean#L432) · [第 17 条 · 期限余量](数值规则.lean#L195) · [第 18 条 · 义务](行为规范003.lean#L562) · [第 19 条 · 并列义务](条文补录401.lean#L223) · [第 20 条 · 义务](行为规范003.lean#L566) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L523) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 23 条 · 加强工作](条文补录1701.lean#L51) · [第 24 条 · 义务](行为规范003.lean#L570) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L113) · [第 26 条 · 县级以上职责](条文补录701.lean#L261) · [第 27 条 · 义务](行为规范003.lean#L574) · [第 28 条 · 及时办理](条文补录1201.lean#L234) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 30 条 · 县级以上职责](条文补录701.lean#L274) · [第 31 条 · 县级以上职责](条文补录701.lean#L287) · [第 32 条 · 义务](行为规范003.lean#L578) · [第 33 条 · 条件义务](条文补录401.lean#L236) · [第 34 条 · 各级职责](条文补录701.lean#L300) · [第 35 条 · 义务](行为规范003.lean#L582) · [第 36 条 · 义务](行为规范003.lean#L586) · [第 37 条 · 义务](行为规范003.lean#L590) · [第 38 条 · 义务](行为规范003.lean#L594) · [第 39 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 40 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 41 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 42 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 43 条 · 并列分句核对禁止与禁止](条文补录16501.lean#L12) · [第 44 条 · 义务](行为规范003.lean#L598) · [第 45 条 · 数量上限](条文补录101.lean#L320) · [第 46 条 · 条件许可行为](条文补录901.lean#L285) · [第 47 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 48 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 49 条 · 并列三项任务](条文补录1101.lean#L234) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 51 条 · 义务与禁止](条文补录601.lean#L261) · [第 52 条 · 办理程度核对](条文补录2501.lean#L130) · [第 53 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 54 条 · 义务](行为规范003.lean#L602) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 56 条 · 县级以上职责](条文补录701.lean#L313) · [第 57 条 · 县级以上职责](条文补录701.lean#L326) · [第 58 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 59 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 60 条 · 鼓励事项](条文补录1501.lean#L446) · [第 61 条 · 义务](行为规范003.lean#L606) · [第 62 条 · 条件许可行为](条文补录901.lean#L298) · [第 63 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [64](江苏省优化营商环境条例.lean#L11) · [65](江苏省优化营商环境条例.lean#L30) · [第 66 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 67 条 · 数量下限](条文补录101.lean#L332) · [第 68 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 69 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 70 条 · 当时履责分支核对](条文补录3701.lean#L138) · [第 71 条 · 数量下限](条文补录101.lean#L344) · [第 72 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 73 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 74 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 75 条 · 并列两项任务](条文补录1101.lean#L247) · [第 76 条 · 可选行为逐份记录核对](条文补录9101.lean#L84) · [第 77 条 · 可选行为记录](条文补录9901.lean#L354) · [第 78 条 · 义务](行为规范003.lean#L610) · [第 79 条 · 义务](行为规范003.lean#L614) · [第 80 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 81 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L65) · [第 82 条 · 施行日](条文补录14202.lean#L261) |
| [江苏省传统工艺美术保护和发展条例](原文/江苏省传统工艺美术保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [2](江苏省传统工艺美术保护和发展条例.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 4 条 · 义务](行为规范003.lean#L621) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L460) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 8 条 · 加强工作](条文补录1701.lean#L64) · [第 9 条 · 义务](行为规范003.lean#L625) · [第 10 条 · 义务](行为规范003.lean#L629) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 12 条 · 鼓励事项](条文补录1501.lean#L474) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 14 条 · 两项措施逐项核对](条文补录10401.lean#L563) · [第 15 条 · 义务](行为规范003.lean#L633) · [第 16 条 · 并列两项任务](条文补录1101.lean#L260) · [第 17 条 · 结合情形核对](条文补录2701.lean#L129) · [第 18 条 · 鼓励事项](条文补录1501.lean#L488) · [第 19 条 · 义务](行为规范003.lean#L637) · [第 20 条 · 支持事项](条文补录1501.lean#L502) · [第 21 条 · 并列原则核对](条文补录1401.lean#L130) · [第 22 条 · 义务](行为规范003.lean#L641) · [23](江苏省传统工艺美术保护和发展条例.lean#L38) · [第 24 条 · 普遍禁止](条文补录701.lean#L339) · [第 25 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 26 条 · 任一情形](条文补录001.lean#L622) · [第 27 条 · 施行日](条文补录14202.lean#L275) |
| [江苏省促进和保护外商投资条例](原文/江苏省促进和保护外商投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L461) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 6 条 · 职责分工事项](条文补录801.lean#L191) · [第 7 条 · 为字限定与同案行为核对](条文补录8101.lean#L56) · [8](江苏省促进和保护外商投资条例.lean#L11) · [第 9 条 · 义务](行为规范003.lean#L648) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L582) · [第 11 条 · 主体许可行为](条文补录901.lean#L311) · [第 12 条 · 可选事项明示除外核对](条文补录8601.lean#L11) · [第 13 条 · 义务](行为规范003.lean#L652) · [第 14 条 · 义务](行为规范003.lean#L656) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 16 条 · 义务](行为规范003.lean#L660) · [第 17 条 · 义务](行为规范003.lean#L664) · [第 18 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 19 条 · 会同办理](条文补录1201.lean#L260) · [第 20 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 21 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 22 条 · 义务与禁止](条文补录601.lean#L274) · [第 23 条 · 鼓励事项](条文补录1501.lean#L516) · [第 24 条 · 先义务后禁止分句核对](条文补录4901.lean#L63) · [第 25 条 · 县级以上职责](条文补录701.lean#L352) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 27 条 · 义务](行为规范003.lean#L668) · [28](江苏省促进和保护外商投资条例.lean#L35) · [第 29 条 · 义务](行为规范003.lean#L672) · [第 30 条 · 义务](行为规范003.lean#L676) · [第 31 条 · 义务](行为规范003.lean#L680) · [第 32 条 · 会同办理](条文补录1201.lean#L273) · [第 33 条 · 条件许可行为](条文补录901.lean#L324) · [第 34 条 · 鼓励事项](条文补录1501.lean#L530) · [第 35 条 · 义务](行为规范003.lean#L684) · [第 36 条 · 义务](行为规范003.lean#L688) · [第 37 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 38 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L39) · [第 39 条 · 施行日](条文补录001.lean#L638) |
| [江苏省促进政务服务便利化条例](原文/江苏省促进政务服务便利化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 5 条 · 义务](行为规范003.lean#L695) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 7 条 · 义务](行为规范003.lean#L699) · [第 8 条 · 表彰适用对象核对](条文补录4801.lean#L42) · [第 9 条 · 义务](行为规范003.lean#L703) · [第 10 条 · 会同办理](条文补录1201.lean#L286) · [第 11 条 · 办理程度核对](条文补录2501.lean#L156) · [第 12 条 · 义务事项明示除外核对](条文补录8601.lean#L47) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L140) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 15 条 · 条件义务](条文补录401.lean#L249) · [16](江苏省促进政务服务便利化条例.lean#L11) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L247) · [第 18 条 · 另有规定例外核对](条文补录8001.lean#L101) · [19](江苏省促进政务服务便利化条例.lean#L30) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 21 条 · 工作日数余量](条文补录001.lean#L651) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 23 条 · 可选事项正反记录核对](条文补录9701.lean#L192) · [第 24 条 · 条件义务](条文补录401.lean#L262) · [第 25 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L242) · [第 27 条 · 义务](行为规范003.lean#L707) · [第 28 条 · 层级履行核对](条文补录4701.lean#L28) · [第 29 条 · 会同分工核对](条文补录4401.lean#L12) · [第 30 条 · 义务](行为规范003.lean#L711) · [第 31 条 · 分句条件义务](条文补录601.lean#L300) · [第 32 条 · 期限余量](数值规则.lean#L210) · [第 33 条 · 义务](行为规范003.lean#L715) · [第 34 条 · 鼓励事项](条文补录1501.lean#L544) · [第 35 条 · 义务](行为规范003.lean#L719) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 37 条 · 按参照援引核对办理](条文补录9401.lean#L145) · [第 38 条 · 可选行为记录](条文补录9901.lean#L373) · [第 39 条 · 并列义务](条文补录401.lean#L275) · [第 40 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 42 条 · 另有规定例外核对](条文补录8001.lean#L116) · [第 43 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 44 条 · 可选办理方式](条文补录3101.lean#L236) · [第 45 条 · 义务](行为规范003.lean#L723) · [第 46 条 · 义务](行为规范003.lean#L727) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 48 条 · 义务](行为规范003.lean#L731) · [第 49 条 · 义务](行为规范003.lean#L735) · [第 50 条 · 义务](行为规范003.lean#L739) · [第 51 条 · 制定文件](条文补录1601.lean#L155) · [第 52 条 · 义务](行为规范003.lean#L743) · [第 53 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 54 条 · 可选组织及规划](条文补录3101.lean#L250) · [第 55 条 · 义务](行为规范003.lean#L747) · [第 56 条 · 义务](行为规范003.lean#L751) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 58 条 · 施行日](条文补录14202.lean#L289) |
| [江苏省促进科技成果转化条例](原文/江苏省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533) | 62 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L477) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 4 条 · 义务](行为规范003.lean#L758) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 10 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L601) · [第 12 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 13 条 · 逐项权限核对](条文补录4301.lean#L76) · [第 14 条 · 条件许可行为](条文补录901.lean#L337) · [第 15 条 · 按项核对可选方式](条文补录9301.lean#L148) · [第 16 条 · 逐项权限核对](条文补录4301.lean#L92) · [第 17 条 · 支持事项](条文补录1501.lean#L558) · [第 18 条 · 明确事项核对](条文补录3001.lean#L51) · [第 19 条 · 数量下限](条文补录101.lean#L355) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [第 22 条 · 逐项权限核对](条文补录4301.lean#L108) · [第 23 条 · 并列两项任务](条文补录1101.lean#L273) · [第 24 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 25 条 · 任一情形](条文补录001.lean#L665) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 27 条 · 两类引用要求核对](条文补录5201.lean#L177) · [第 28 条 · 比例下限](条文补录101.lean#L372) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [31](江苏省促进科技成果转化条例.lean#L11) · [第 32 条 · 可选办理方式](条文补录3101.lean#L264) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 34 条 · 并列原则核对](条文补录1401.lean#L143) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 37 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 38 条 · 义务](行为规范003.lean#L762) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L620) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 42 条 · 单项政策用词核对](条文补录6401.lean#L542) · [第 43 条 · 义务](行为规范003.lean#L766) · [第 44 条 · 义务](行为规范003.lean#L770) · [第 45 条 · 并列两项任务](条文补录1101.lean#L286) · [第 46 条 · 义务](行为规范003.lean#L774) · [第 47 条 · 义务](行为规范003.lean#L778) · [第 48 条 · 分句条件义务](条文补录601.lean#L313) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 50 条 · 鼓励事项](条文补录1501.lean#L572) · [51](江苏省促进科技成果转化条例.lean#L30) · [第 52 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 53 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 54 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 55 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 56 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 57 条 · 义务](行为规范003.lean#L782) · [第 58 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 59 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 60 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 61 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 62 条 · 施行日](条文补录001.lean#L683) |
| [江苏省促进长三角政务服务“一网通办”规定](原文/江苏省促进长三角政务服务“一网通办”规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db83440ff461b) | 15 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 4 条 · 明确事项核对](条文补录3001.lean#L64) · [第 5 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [6](江苏省促进长三角政务服务“一网通办”规定.lean#L11) · [第 7 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L126) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L316) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [13](江苏省促进长三角政务服务“一网通办”规定.lean#L30) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L354) · [第 15 条 · 施行日](条文补录001.lean#L696) |
| [江苏省促进长三角生态绿色一体化发展示范区高质量发展条例](原文/江苏省促进长三角生态绿色一体化发展示范区高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8) | 66 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 4 条 · 义务](行为规范001.lean#L396) · [第 5 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 10 条 · 分项义务](条文补录301.lean#L495) · [第 11 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 12 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 13 条 · 明列依据与可选行为核对](条文补录7401.lean#L101) · [14](江苏省促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L11) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 16 条 · 制度建设动作核对](条文补录7201.lean#L56) · [17](江苏省促进长三角生态绿色一体化发展示范区高质量发展条例.lean#L37) · [第 18 条 · 制度建设动作核对](条文补录7201.lean#L71) · [第 19 条 · 规划方案核对](条文补录1401.lean#L156) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 21 条 · 办理程度核对](条文补录2501.lean#L169) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L639) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L192) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L354) · [第 26 条 · 制度建设动作核对](条文补录7201.lean#L86) · [第 27 条 · 义务](行为规范001.lean#L400) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 33 条 · 工作措施与目标分列核对](条文补录15004.lean#L12) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 36 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L136) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L373) · [第 40 条 · 支持事项](条文补录1501.lean#L586) · [第 41 条 · 支持事项](条文补录1501.lean#L600) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 54 条 · 可选决策程序](条文补录3101.lean#L278) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 57 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 58 条 · 明列依据与可选行为核对](条文补录7401.lean#L131) · [第 59 条 · 义务](行为规范001.lean#L404) · [第 60 条 · 义务](行为规范001.lean#L408) · [第 61 条 · 指定主体共同办理的核对](条文补录13901.lean#L112) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 63 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 65 条 · 文内指定范围与参照适用](条文补录21301.lean#L25) · [第 66 条 · 施行日](条文补录14202.lean#L303) |
| [江苏省保护和促进华侨投资条例](原文/江苏省保护和促进华侨投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 3 条 · 普遍禁止](条文补录701.lean#L365) · [第 4 条 · 义务](行为规范003.lean#L789) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 6 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L312) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 15 条 · 义务](行为规范003.lean#L793) · [第 16 条 · 鼓励事项](条文补录1501.lean#L614) · [第 17 条 · 同一记录可选事项核对](条文补录6701.lean#L171) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L292) · [第 19 条 · 条件许可行为](条文补录901.lean#L350) · [第 20 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L1037) · [第 22 条 · 条件许可行为](条文补录901.lean#L363) · [23](江苏省保护和促进华侨投资条例.lean#L11) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L260) · [26](江苏省保护和促进华侨投资条例.lean#L32) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 28 条 · 期限余量](数值规则.lean#L224) · [第 29 条 · 鼓励事项](条文补录1501.lean#L628) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 31 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L83) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 33 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 34 条 · 施行日](条文补录14202.lean#L317) |
| [江苏省保护和促进台湾同胞投资条例](原文/江苏省保护和促进台湾同胞投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L147) · [第 3 条 · 普遍禁止](条文补录701.lean#L378) · [第 4 条 · 义务](行为规范003.lean#L800) · [第 5 条 · 层级权限核对](条文补录4701.lean#L43) · [第 6 条 · 可选组织及规划](条文补录3101.lean#L306) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L166) · [8](江苏省保护和促进台湾同胞投资条例.lean#L11) · [第 9 条 · 可选组织及规划](条文补录3101.lean#L320) · [第 10 条 · 逐项权限核对](条文补录4301.lean#L124) · [第 11 条 · 规定要求核对](条文补录1401.lean#L169) · [第 12 条 · 义务](行为规范003.lean#L804) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 15 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 16 条 · 主体许可行为](条文补录901.lean#L376) · [第 17 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 18 条 · 可选行为记录](条文补录9901.lean#L392) · [第 19 条 · 并列行为核对](条文补录2301.lean#L124) · [第 20 条 · 前件合读与选择办理](条文补录15301.lean#L1055) · [第 21 条 · 可选议事与提交程序](条文补录3101.lean#L334) · [第 22 条 · 前件合读与选择办理](条文补录15301.lean#L1073) · [23](江苏省保护和促进台湾同胞投资条例.lean#L26) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 25 条 · 义务](行为规范003.lean#L808) · [第 26 条 · 义务](行为规范003.lean#L812) · [第 27 条 · 期限余量](数值规则.lean#L239) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L207) · [第 29 条 · 条件授权分支核对](条文补录3701.lean#L180) · [第 30 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 31 条 · 列举情形之一](条文补录301.lean#L516) · [第 32 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 33 条 · 施行日](条文补录14202.lean#L331) |
| [江苏省保护和促进香港澳门投资条例](原文/江苏省保护和促进香港澳门投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7aa0dc4868) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L164) · [第 3 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 5 条 · 义务](行为规范001.lean#L415) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 7 条 · 明示办理依据和办理记录](条文补录10901.lean#L131) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L222) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L392) · [第 10 条 · 鼓励事项](条文补录1501.lean#L642) · [第 11 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L9) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 13 条 · 政策表述与资格](条文补录1901.lean#L741) · [第 14 条 · 鼓励事项](条文补录1501.lean#L656) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L561) · [第 16 条 · 主体许可行为](条文补录901.lean#L389) · [第 17 条 · 主体许可行为](条文补录901.lean#L402) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L237) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 21 条 · 鼓励事项](条文补录1501.lean#L670) · [第 22 条 · 鼓励事项](条文补录1501.lean#L684) · [23](江苏省保护和促进香港澳门投资条例.lean#L11) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 25 条 · 义务](行为规范001.lean#L419) · [第 26 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L43) · [第 27 条 · 鼓励事项](条文补录1501.lean#L698) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L1091) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 30 条 · 单类引用要求核对](条文补录5201.lean#L252) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L278) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 34 条 · 义务与禁止](条文补录601.lean#L326) · [第 35 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L47) · [第 36 条 · 可选行为记录](条文补录9901.lean#L411) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 38 条 · 主体许可行为](条文补录901.lean#L415) · [第 39 条 · 鼓励事项](条文补录1501.lean#L712) · [第 40 条 · 义务](行为规范001.lean#L423) · [第 41 条 · 可选议事与提交程序](条文补录3101.lean#L348) · [第 42 条 · 两类引用要求核对](条文补录5201.lean#L282) · [第 43 条 · 条件许可行为](条文补录901.lean#L428) · [45](江苏省保护和促进香港澳门投资条例.lean#L32) · [第 46 条 · 义务](行为规范001.lean#L427) · [第 47 条 · 义务](行为规范001.lean#L431) · [第 48 条 · 主体许可行为](条文补录901.lean#L441) · [第 49 条 · 条件许可行为](条文补录901.lean#L454) · [第 50 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 51 条 · 追责前提及认定核对](条文补录13701.lean#L47) · [第 52 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 53 条 · 施行日](条文补录14202.lean#L345) |
| [江苏省保障和促进宜兴陶瓷高质量发展条例](原文/江苏省保障和促进宜兴陶瓷高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 完整前件与应办分支](条文补录13201.lean#L62) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L182) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 并列两项任务](条文补录1101.lean#L299) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L181) · [8](江苏省保障和促进宜兴陶瓷高质量发展条例.lean#L11) · [第 9 条 · 分句条件义务](条文补录601.lean#L352) · [第 10 条 · 义务](行为规范003.lean#L819) · [第 11 条 · 分句条件义务](条文补录601.lean#L365) · [12](江苏省保障和促进宜兴陶瓷高质量发展条例.lean#L28) · [第 13 条 · 并列两项任务](条文补录1101.lean#L312) · [第 14 条 · 并列两项任务](条文补录1101.lean#L325) · [第 15 条 · 并列两项任务](条文补录1101.lean#L338) · [第 16 条 · 鼓励事项](条文补录1501.lean#L726) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 18 条 · 加强工作](条文补录1701.lean#L90) · [第 19 条 · 义务](行为规范003.lean#L823) · [第 20 条 · 并列三项任务](条文补录1101.lean#L351) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L373) · [第 22 条 · 并列两项任务](条文补录1101.lean#L364) · [第 23 条 · 推动职责核对](条文补录2801.lean#L182) · [第 24 条 · 并列三项任务](条文补录1101.lean#L377) · [第 25 条 · 加强工作](条文补录1701.lean#L103) · [第 26 条 · 推动职责核对](条文补录2801.lean#L195) · [第 27 条 · 并列四项任务](条文补录1101.lean#L390) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L411) · [第 29 条 · 普遍禁止](条文补录701.lean#L391) · [第 30 条 · 义务](行为规范003.lean#L827) · [第 31 条 · 制度建设动作核对](条文补录7201.lean#L101) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L430) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L658) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L677) · [第 36 条 · 义务](行为规范003.lean#L831) · [第 37 条 · 并列两项任务](条文补录1101.lean#L403) · [第 38 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 40 条 · 施行日](条文补录001.lean#L709) |
| [江苏省信访条例](原文/江苏省信访条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279) | 73 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 4 条 · 逐项履行核对](条文补录4301.lean#L140) · [第 5 条 · 义务](行为规范003.lean#L838) · [第 6 条 · 义务](行为规范003.lean#L842) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 8 条 · 义务](行为规范003.lean#L846) · [第 9 条 · 两项禁止](条文补录601.lean#L378) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 12 条 · 义务](行为规范003.lean#L850) · [第 13 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 14 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 16 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 17 条 · 义务](行为规范003.lean#L854) · [第 18 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 19 条 · 义务](行为规范003.lean#L858) · [第 20 条 · 义务](行为规范003.lean#L862) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L156) · [第 22 条 · 义务](行为规范003.lean#L866) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 24 条 · 数量上限](条文补录101.lean#L390) · [第 25 条 · 前件合读与选择办理](条文补录15301.lean#L1109) · [第 26 条 · 条件义务](条文补录401.lean#L288) · [第 27 条 · 期限余量](数值规则.lean#L252) · [28](江苏省信访条例.lean#L11) · [第 29 条 · 工作日数余量](条文补录001.lean#L722) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 31 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L11) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L265) · [第 34 条 · 条件义务](条文补录401.lean#L301) · [第 35 条 · 公示公开要求](条文补录2401.lean#L128) · [第 36 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [37](江苏省信访条例.lean#L49) · [第 38 条 · 并列行为核对](条文补录2301.lean#L138) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L325) · [第 40 条 · 日数余量](条文补录001.lean#L739) · [第 41 条 · 工作日数余量](条文补录001.lean#L753) · [第 42 条 · 日数余量](条文补录001.lean#L770) · [第 43 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 44 条 · 任一情形](条文补录001.lean#L785) · [第 45 条 · 任一情形](条文补录001.lean#L803) · [第 46 条 · 义务](行为规范003.lean#L870) · [第 47 条 · 可选行为记录](条文补录9901.lean#L430) · [第 48 条 · 任一情形](条文补录001.lean#L821) · [第 49 条 · 局部规范选项与范围](条文补录21701.lean#L9) · [第 50 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 51 条 · 义务](行为规范003.lean#L874) · [第 52 条 · 义务](行为规范003.lean#L878) · [第 53 条 · 义务](行为规范003.lean#L882) · [第 54 条 · 义务](行为规范003.lean#L886) · [第 55 条 · 义务](行为规范003.lean#L890) · [第 56 条 · 日数余量](条文补录001.lean#L838) · [第 57 条 · 日数余量](条文补录001.lean#L852) · [第 58 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 59 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 60 条 · 分项禁止](条文补录301.lean#L536) · [第 61 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 62 条 · 前件合读与选择办理](条文补录15301.lean#L1145) · [第 63 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 64 条 · 前件合读与履行义务](条文补录15301.lean#L1163) · [第 65 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 66 条 · 及时办理](条文补录1201.lean#L338) · [第 67 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 68 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 69 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 70 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 71 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 72 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 73 条 · 施行日](条文补录14202.lean#L359) |
| [江苏省全民义务植树条例](原文/江苏省全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd25b062899) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [2](江苏省全民义务植树条例.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L438) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 义务](行为规范001.lean#L442) · [第 7 条 · 年满周岁](条文补录101.lean#L404) · [第 8 条 · 义务](行为规范001.lean#L446) · [第 9 条 · 义务](行为规范001.lean#L450) · [第 10 条 · 义务](行为规范001.lean#L454) · [第 11 条 · 义务](行为规范001.lean#L458) · [第 12 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L181) · [第 13 条 · 完整前件与指定办理分支](条文补录13201.lean#L79) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [15](江苏省全民义务植树条例.lean#L36) · [第 16 条 · 年满周岁](条文补录101.lean#L417) · [第 17 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L198) · [第 18 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 19 条 · 施行日](条文补录14202.lean#L373) |
| [江苏省全民健身条例](原文/江苏省全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域和事项](条文补录301.lean#L562) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L404) · [第 5 条 · 义务](行为规范001.lean#L465) · [第 6 条 · 义务](行为规范001.lean#L469) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 8 条 · 地方活动日的日期和历法](条文补录31101.lean#L8) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 10 条 · 义务](行为规范001.lean#L473) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 12 条 · 义务](行为规范001.lean#L477) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 14 条 · 义务](行为规范001.lean#L481) · [第 15 条 · 鼓励事项](条文补录1501.lean#L740) · [第 16 条 · 标准规范核对](条文补录1401.lean#L195) · [17](江苏省全民健身条例.lean#L11) · [第 18 条 · 义务限定核对·所涉对象](条文补录10001.lean#L96) · [19](江苏省全民健身条例.lean#L32) · [第 20 条 · 鼓励事项](条文补录1501.lean#L754) · [第 21 条 · 禁止](行为规范001.lean#L485) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 23 条 · 义务](行为规范001.lean#L489) · [第 24 条 · 义务](行为规范001.lean#L493) · [第 25 条 · 同版引款前件](条文补录10201.lean#L12) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 27 条 · 施行日](条文补录14202.lean#L390) |
| [江苏省公共交通治安管理条例](原文/江苏省公共交通治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb597245684e) | 50 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L579) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L392) · [4](江苏省公共交通治安管理条例.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L221) · [第 6 条 · 义务](行为规范003.lean#L897) · [第 7 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L30) · [第 8 条 · 义务](行为规范003.lean#L901) · [第 9 条 · 明示的遵守事项与依据](条文补录25501.lean#L25) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L1181) · [第 11 条 · 义务](行为规范003.lean#L905) · [第 12 条 · 分句条件义务](条文补录601.lean#L404) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 14 条 · 数量下限](条文补录101.lean#L429) · [第 15 条 · 明示主体的整句履行义务](条文补录15006.lean#L11) · [第 16 条 · 义务](行为规范003.lean#L909) · [第 17 条 · 义务](行为规范003.lean#L913) · [第 18 条 · 义务](行为规范003.lean#L917) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [第 20 条 · 分句条件义务](条文补录601.lean#L417) · [第 21 条 · 分句条件义务](条文补录601.lean#L430) · [第 22 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 23 条 · 完整引文语境下的履行义务](条文补录17801.lean#L65) · [第 24 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L32) · [第 25 条 · 分句条件义务](条文补录601.lean#L443) · [26](江苏省公共交通治安管理条例.lean#L27) · [第 27 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 28 条 · 分项禁止](条文补录301.lean#L596) · [第 29 条 · 义务](行为规范003.lean#L921) · [第 30 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 31 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 32 条 · 完整引文语境下的履行义务](条文补录17801.lean#L83) · [第 33 条 · 阶段义务](条文补录501.lean#L145) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 35 条 · 义务](行为规范003.lean#L925) · [第 36 条 · 条件义务](条文补录401.lean#L314) · [第 37 条 · 义务](行为规范003.lean#L929) · [第 38 条 · 义务](行为规范003.lean#L933) · [第 39 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L101) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L449) · [第 41 条 · 另有规定援引核对](条文补录8001.lean#L146) · [第 42 条 · 罚款区间](条文补录001.lean#L866) · [第 43 条 · 罚款区间](条文补录001.lean#L883) · [第 44 条 · 罚款区间](条文补录001.lean#L896) · [第 45 条 · 罚款区间](数值规则.lean#L265) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 48 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 50 条 · 施行日](条文补录14401.lean#L84) |
| [江苏省公共图书馆条例](原文/江苏省公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5203554d1bb5) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L620) · [第 3 条 · 将字限定与同案行为核对](条文补录8101.lean#L101) · [第 4 条 · 义务](行为规范003.lean#L940) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L696) · [第 7 条 · 义务](行为规范003.lean#L944) · [第 8 条 · 义务](行为规范003.lean#L948) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 10 条 · 义务](行为规范003.lean#L952) · [11](江苏省公共图书馆条例.lean#L11) · [第 12 条 · 标准规范核对](条文补录1401.lean#L208) · [第 13 条 · 按项核对列明工作](条文补录9301.lean#L165) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 15 条 · 政策表述与资格](条文补录1901.lean#L839) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L297) · [第 17 条 · 两项禁止](条文补录601.lean#L456) · [第 18 条 · 规定要求核对](条文补录1401.lean#L221) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 20 条 · 条件许可行为](条文补录901.lean#L467) · [第 21 条 · 期限余量](数值规则.lean#L278) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 23 条 · 周期办理](条文补录1201.lean#L351) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 25 条 · 层级履行核对](条文补录4701.lean#L58) · [第 26 条 · 条件义务](条文补录401.lean#L327) · [第 27 条 · 数量下限](条文补录101.lean#L440) · [第 28 条 · 支持事项](条文补录1501.lean#L768) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L283) · [第 30 条 · 政策表述与资格](条文补录1901.lean#L881) · [第 31 条 · 加强工作](条文补录1701.lean#L116) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L302) · [第 34 条 · 可选行为记录](条文补录9901.lean#L449) · [第 35 条 · 支持事项](条文补录1501.lean#L782) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 37 条 · 鼓励事项](条文补录1501.lean#L796) · [第 38 条 · 义务](行为规范003.lean#L956) · [第 39 条 · 义务](行为规范003.lean#L960) · [第 40 条 · 义务](行为规范003.lean#L964) · [第 41 条 · 鼓励事项](条文补录1501.lean#L810) · [第 42 条 · 义务](行为规范003.lean#L968) · [第 43 条 · 周期办理](条文补录1201.lean#L364) · [第 44 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 45 条 · 规定要求核对](条文补录1401.lean#L234) · [46](江苏省公共图书馆条例.lean#L37) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 48 条 · 法律法规转致](条文补录1001.lean#L299) · [第 49 条 · 施行日](条文补录001.lean#L909) |
| [江苏省公共场所治安管理条例](原文/江苏省公共场所治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8) | 28 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L411) · [第 4 条 · 义务](行为规范003.lean#L975) · [第 5 条 · 义务](行为规范003.lean#L979) · [6](江苏省公共场所治安管理条例.lean#L11) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 8 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L181) · [第 11 条 · 分项义务](条文补录301.lean#L638) · [第 12 条 · 全部条件](条文补录001.lean#L922) · [第 13 条 · 分项义务](条文补录301.lean#L659) · [第 14 条 · 义务](行为规范003.lean#L983) · [第 15 条 · 日数余量](条文补录001.lean#L940) · [第 16 条 · 工作日数余量](条文补录001.lean#L953) · [第 17 条 · 工作日数余量](条文补录001.lean#L970) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 19 条 · 义务](行为规范003.lean#L987) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 21 条 · 义务](行为规范003.lean#L991) · [22](江苏省公共场所治安管理条例.lean#L27) · [第 23 条 · 法律行政法规转致](条文补录1001.lean#L312) · [第 24 条 · 罚款区间](数值规则.lean#L293) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 26 条 · 罚款区间](条文补录001.lean#L983) · [第 27 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L101) · [第 28 条 · 施行日](条文补录14401.lean#L98) |
| [江苏省公共文化服务促进条例](原文/江苏省公共文化服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L678) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 5 条 · 义务](行为规范001.lean#L500) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 7 条 · 直接负责事项](条文补录801.lean#L251) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L468) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L824) · [第 10 条 · 义务](行为规范001.lean#L504) · [第 11 条 · 义务](行为规范001.lean#L508) · [第 12 条 · 免费办理](条文补录1201.lean#L377) · [第 13 条 · 义务](行为规范001.lean#L512) · [第 14 条 · 鼓励事项](条文补录1501.lean#L838) · [第 15 条 · 无偿办理](条文补录1201.lean#L390) · [第 16 条 · 义务](行为规范001.lean#L516) · [第 17 条 · 义务](行为规范001.lean#L520) · [第 18 条 · 义务](行为规范001.lean#L524) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 20 条 · 义务](行为规范001.lean#L528) · [第 21 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 22 条 · 义务](行为规范001.lean#L532) · [第 23 条 · 义务](行为规范001.lean#L536) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 25 条 · 并列行为核对](条文补录2301.lean#L152) · [第 26 条 · 义务](行为规范001.lean#L540) · [第 27 条 · 义务](行为规范001.lean#L544) · [28](江苏省公共文化服务促进条例.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L548) · [第 30 条 · 提前量](条文补录101.lean#L457) · [第 31 条 · 普遍禁止](条文补录701.lean#L417) · [第 32 条 · 义务](行为规范001.lean#L552) · [第 33 条 · 两项禁止](条文补录601.lean#L482) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 35 条 · 各级职责](条文补录701.lean#L430) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 40 条 · 各级职责](条文补录701.lean#L443) · [第 41 条 · 义务](行为规范001.lean#L556) · [第 42 条 · 会同办理](条文补录1201.lean#L403) · [第 43 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L487) · [第 44 条 · 直接负责事项](条文补录801.lean#L266) · [45](江苏省公共文化服务促进条例.lean#L33) · [第 46 条 · 义务](行为规范001.lean#L560) · [第 47 条 · 义务](行为规范001.lean#L564) · [第 48 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 49 条 · 两类引用要求核对](条文补录5201.lean#L312) · [第 50 条 · 义务](行为规范001.lean#L568) · [第 51 条 · 义务](行为规范001.lean#L572) · [第 52 条 · 义务](行为规范001.lean#L576) · [第 53 条 · 义务](行为规范001.lean#L580) · [第 54 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 56 条 · 倍数罚款](条文补录101.lean#L468) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 60 条 · 施行日](条文补录14202.lean#L404) |
| [江苏省公共法律服务条例](原文/江苏省公共法律服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L694) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 4 条 · 义务](行为规范001.lean#L587) · [第 5 条 · 职责分工事项](条文补录801.lean#L281) · [第 6 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 7 条 · 并列两项任务](条文补录1101.lean#L416) · [第 8 条 · 完整引文语境下的行使权利](条文补录17801.lean#L119) · [9](江苏省公共法律服务条例.lean#L11) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L327) · [第 11 条 · 义务](行为规范001.lean#L591) · [第 12 条 · 义务](行为规范001.lean#L595) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 14 条 · 义务](行为规范001.lean#L599) · [第 15 条 · 义务](行为规范001.lean#L603) · [第 16 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 17 条 · 义务](行为规范001.lean#L607) · [第 18 条 · 地方治理明确措施的记录](条文补录21101.lean#L164) · [第 19 条 · 标准规范核对](条文补录1401.lean#L247) · [第 20 条 · 义务](行为规范001.lean#L611) · [第 21 条 · 义务](行为规范001.lean#L615) · [第 22 条 · 各级职责](条文补录701.lean#L456) · [23](江苏省公共法律服务条例.lean#L35) · [第 24 条 · 各级职责](条文补录701.lean#L469) · [第 25 条 · 会同办理](条文补录1201.lean#L416) · [第 26 条 · 层级履行核对](条文补录4701.lean#L73) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L506) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L525) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L1217) · [第 30 条 · 工作措施与目标分列核对](条文补录15004.lean#L31) · [第 31 条 · 义务](行为规范001.lean#L619) · [第 32 条 · 县级以上职责](条文补录701.lean#L482) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 34 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 35 条 · 义务](行为规范001.lean#L623) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 37 条 · 义务](行为规范001.lean#L627) · [第 38 条 · 义务](行为规范001.lean#L631) · [第 39 条 · 义务](行为规范001.lean#L635) · [第 40 条 · 鼓励事项](条文补录1501.lean#L852) · [第 41 条 · 鼓励事项](条文补录1501.lean#L866) · [第 42 条 · 地方治理明确措施的记录](条文补录21101.lean#L183) · [第 43 条 · 义务](行为规范001.lean#L639) · [第 44 条 · 义务](行为规范001.lean#L643) · [第 45 条 · 义务](行为规范001.lean#L647) · [第 46 条 · 义务](行为规范001.lean#L651) · [第 47 条 · 义务](行为规范001.lean#L655) · [第 48 条 · 法律法规转致](条文补录1001.lean#L364) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 50 条 · 施行日](条文补录14202.lean#L418) |
| [江苏省公证条例](原文/江苏省公证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967) | 48 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 3 条 · 法律行政法规转致](条文补录1001.lean#L390) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L161) · [第 5 条 · 机构定位的正向归入](条文补录21201.lean#L56) · [第 6 条 · 职责分工事项](条文补录801.lean#L296) · [第 7 条 · 义务](行为规范003.lean#L998) · [第 8 条 · 义务](行为规范003.lean#L1002) · [第 9 条 · 条件义务](条文补录401.lean#L340) · [10](江苏省公证条例.lean#L11) · [第 11 条 · 分句条件义务](条文补录601.lean#L495) · [第 12 条 · 义务](行为规范003.lean#L1006) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L1235) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L362) · [第 15 条 · 可选行为逐份记录核对](条文补录9101.lean#L120) · [16](江苏省公证条例.lean#L34) · [第 17 条 · 义务](行为规范003.lean#L1010) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 19 条 · 期限余量](数值规则.lean#L307) · [第 20 条 · 数量上限](条文补录101.lean#L482) · [第 21 条 · 列举情形之一](条文补录301.lean#L711) · [第 22 条 · 规定要求核对](条文补录1401.lean#L260) · [第 23 条 · 义务事项明示除外核对](条文补录8601.lean#L65) · [第 24 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L215) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 26 条 · 阶段义务](条文补录501.lean#L158) · [第 27 条 · 事后授权分支核对](条文补录3701.lean#L194) · [第 28 条 · 工作日数余量](条文补录001.lean#L1000) · [第 29 条 · 条件授权分支核对](条文补录3701.lean#L208) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L376) · [第 31 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 32 条 · 主体许可行为](条文补录901.lean#L480) · [第 33 条 · 义务](行为规范003.lean#L1014) · [第 34 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 35 条 · 义务](行为规范003.lean#L1018) · [第 36 条 · 义务](行为规范003.lean#L1022) · [第 37 条 · 义务](行为规范003.lean#L1026) · [第 38 条 · 限定方式与履行义务](条文补录13801.lean#L113) · [第 39 条 · 书面方式](条文补录1201.lean#L429) · [第 40 条 · 义务](行为规范003.lean#L1030) · [第 41 条 · 义务](行为规范003.lean#L1034) · [第 42 条 · 义务](行为规范003.lean#L1038) · [第 43 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 44 条 · 条件义务](条文补录401.lean#L353) · [第 45 条 · 赔偿和致损归属核对](条文补录13701.lean#L83) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 48 条 · 施行日](条文补录14202.lean#L432) |
| [江苏省公路条例](原文/江苏省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 各级职责](条文补录701.lean#L495) · [第 4 条 · 职责分工事项](条文补录801.lean#L311) · [第 5 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 6 条 · 义务](行为规范003.lean#L1045) · [第 7 条 · 禁止](行为规范003.lean#L1049) · [第 8 条 · 规划方案核对](条文补录1401.lean#L273) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 10 条 · 规划方案核对](条文补录1401.lean#L286) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 12 条 · 义务](行为规范003.lean#L1053) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 15 条 · 分句条件禁止](条文补录601.lean#L521) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 17 条 · 分句条件义务](条文补录601.lean#L534) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L320) · [第 20 条 · 义务](行为规范003.lean#L1057) · [第 21 条 · 加强工作](条文补录1701.lean#L129) · [第 22 条 · 阶段义务](条文补录501.lean#L171) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L547) · [24](江苏省公路条例.lean#L11) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L1253) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L338) · [第 27 条 · 分句条件义务](条文补录601.lean#L560) · [第 28 条 · 条件义务](条文补录401.lean#L366) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L356) · [第 30 条 · 条件义务](条文补录401.lean#L379) · [第 31 条 · 及时办理](条文补录1201.lean#L442) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 33 条 · 义务](行为规范003.lean#L1061) · [第 34 条 · 期限余量](数值规则.lean#L321) · [第 35 条 · 数量下限](条文补录101.lean#L493) · [第 37 条 · 分项禁止](条文补录301.lean#L730) · [第 38 条 · 数量下限](条文补录101.lean#L506) · [第 39 条 · 并列行为核对](条文补录2301.lean#L166) · [第 40 条 · 加强工作](条文补录1701.lean#L142) · [第 41 条 · 阶段义务](条文补录501.lean#L184) · [第 42 条 · 规定要求核对](条文补录1401.lean#L299) · [第 43 条 · 义务](行为规范003.lean#L1065) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L1271) · [第 45 条 · 义务](行为规范003.lean#L1069) · [第 46 条 · 条件义务](条文补录401.lean#L392) · [第 47 条 · 数量下限](条文补录101.lean#L519) · [第 48 条 · 前件合读与禁止行为](条文补录15301.lean#L1289) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 50 条 · 条件下的义务与禁止](条文补录601.lean#L573) · [第 51 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 52 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 53 条 · 会同办理](条文补录1201.lean#L455) · [第 54 条 · 义务](行为规范003.lean#L1073) · [第 55 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 56 条 · 规定要求核对](条文补录1401.lean#L312) · [57](江苏省公路条例.lean#L30) · [第 58 条 · 数量上限](条文补录101.lean#L531) · [第 59 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 60 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 61 条 · 普遍禁止](条文补录701.lean#L508) · [第 62 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 63 条 · 罚款区间](条文补录001.lean#L1018) · [第 64 条 · 罚款区间](条文补录001.lean#L1031) · [第 65 条 · 罚款区间](条文补录001.lean#L1049) · [第 66 条 · 罚款区间](条文补录001.lean#L1062) · [第 67 条 · 罚款区间](条文补录001.lean#L1075) · [第 68 条 · 分句条件义务](条文补录601.lean#L586) · [第 69 条 · 责令事项核对](条文补录2601.lean#L26) · [第 70 条 · 罚款区间](条文补录001.lean#L1089) · [第 71 条 · 罚款区间](条文补录001.lean#L1103) · [第 72 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 73 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 74 条 · 条件许可行为](条文补录901.lean#L493) · [第 75 条 · 条件义务](条文补录401.lean#L405) · [第 76 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 77 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 78 条 · 施行日](条文补录14202.lean#L446) |
| [江苏省养老服务条例](原文/江苏省养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a) | 86 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L752) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L715) · [第 5 条 · 义务](行为规范004.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L326) · [第 7 条 · 支持事项](条文补录1501.lean#L880) · [8](江苏省养老服务条例.lean#L11) · [第 9 条 · 义务](行为规范004.lean#L16) · [第 10 条 · 并列四项任务](条文补录1101.lean#L429) · [第 11 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L87) · [第 12 条 · 加强工作](条文补录1701.lean#L155) · [第 13 条 · 义务](行为规范004.lean#L20) · [第 14 条 · 加强工作](条文补录1701.lean#L168) · [第 15 条 · 义务](行为规范004.lean#L24) · [第 16 条 · 乡镇和街道职责](条文补录701.lean#L521) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 18 条 · 义务](行为规范004.lean#L28) · [第 19 条 · 义务](行为规范004.lean#L32) · [第 20 条 · 义务](行为规范004.lean#L36) · [第 21 条 · 义务](行为规范004.lean#L40) · [第 22 条 · 分句条件义务](条文补录601.lean#L599) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 25 条 · 单独分句中的禁止行为](条文补录16401.lean#L155) · [第 26 条 · 并列两项任务](条文补录1101.lean#L442) · [第 27 条 · 义务](行为规范004.lean#L44) · [第 28 条 · 义务](行为规范004.lean#L48) · [第 29 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 30 条 · 义务](行为规范004.lean#L52) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L468) · [第 32 条 · 普遍禁止](条文补录701.lean#L534) · [第 33 条 · 乡镇和街道职责](条文补录701.lean#L547) · [34](江苏省养老服务条例.lean#L28) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 37 条 · 并列两项任务](条文补录1101.lean#L455) · [第 38 条 · 义务](行为规范004.lean#L56) · [第 39 条 · 义务](行为规范004.lean#L60) · [第 40 条 · 阶段义务](条文补录501.lean#L197) · [第 41 条 · 义务](行为规范004.lean#L64) · [第 42 条 · 并列两项任务](条文补录1101.lean#L468) · [第 43 条 · 义务](行为规范004.lean#L68) · [第 44 条 · 义务](行为规范004.lean#L72) · [第 45 条 · 义务](行为规范004.lean#L76) · [第 46 条 · 义务](行为规范004.lean#L80) · [第 47 条 · 日数余量](条文补录001.lean#L1118) · [第 48 条 · 提前量](条文补录101.lean#L544) · [第 49 条 · 义务](行为规范004.lean#L84) · [第 50 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 51 条 · 并列义务](条文补录401.lean#L418) · [第 52 条 · 主体许可行为](条文补录901.lean#L506) · [第 53 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L430) · [第 54 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 55 条 · 义务](行为规范004.lean#L88) · [第 56 条 · 并列两项任务](条文补录1101.lean#L481) · [第 57 条 · 义务](行为规范004.lean#L92) · [第 58 条 · 义务](行为规范004.lean#L96) · [第 59 条 · 鼓励事项](条文补录1501.lean#L894) · [第 60 条 · 县级以上职责](条文补录701.lean#L560) · [第 61 条 · 制度建立和完善分项核对](条文补录7201.lean#L131) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 63 条 · 前件合读与履行义务](条文补录15301.lean#L1307) · [第 64 条 · 县级以上职责](条文补录701.lean#L573) · [第 65 条 · 并列义务](条文补录401.lean#L431) · [第 66 条 · 义务](行为规范004.lean#L100) · [第 67 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L544) · [第 68 条 · 义务](行为规范004.lean#L104) · [第 69 条 · 义务](行为规范004.lean#L108) · [第 70 条 · 义务](行为规范004.lean#L112) · [第 71 条 · 义务](行为规范004.lean#L116) · [第 72 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L563) · [第 73 条 · 义务](行为规范004.lean#L120) · [第 74 条 · 义务](行为规范004.lean#L124) · [第 75 条 · 义务](行为规范004.lean#L128) · [第 76 条 · 义务](行为规范004.lean#L132) · [第 77 条 · 义务](行为规范004.lean#L136) · [第 78 条 · 逐项权限核对](条文补录4301.lean#L172) · [第 79 条 · 法律行政法规转致](条文补录1001.lean#L442) · [第 80 条 · 罚款区间](数值规则.lean#L335) · [第 81 条 · 罚款区间](条文补录001.lean#L1134) · [第 82 条 · 罚款区间](条文补录001.lean#L1153) · [第 83 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 84 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 85 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 86 条 · 施行日](条文补录14202.lean#L460) |
| [江苏省内河水域船舶污染防治条例](原文/江苏省内河水域船舶污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb997a41604) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [2](江苏省内河水域船舶污染防治条例.lean#L11) · [第 3 条 · 义务](行为规范004.lean#L143) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L146) · [第 5 条 · 原则适用核对](条文补录3801.lean#L40) · [6](江苏省内河水域船舶污染防治条例.lean#L32) · [第 7 条 · 规定要求核对](条文补录1401.lean#L325) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L173) · [第 12 条 · 分句条件义务](条文补录601.lean#L612) · [第 13 条 · 并列行为核对](条文补录2301.lean#L180) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 16 条 · 行使选择权的主体范围](条文补录27201.lean#L9) · [第 17 条 · 明示途径核对](条文补录2701.lean#L194) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L1325) · [第 20 条 · 会同办理](条文补录1201.lean#L481) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L342) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L625) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 25 条 · 条件授权分支核对](条文补录3701.lean#L236) · [第 26 条 · 条件义务](条文补录401.lean#L444) · [第 27 条 · 条件下的义务与禁止](条文补录601.lean#L638) · [第 28 条 · 法律法规转致](条文补录1001.lean#L481) · [第 29 条 · 罚款区间](条文补录001.lean#L1166) · [第 30 条 · 罚款区间](条文补录001.lean#L1181) · [第 31 条 · 罚款区间](数值规则.lean#L348) · [第 32 条 · 罚款区间](条文补录001.lean#L1194) · [第 33 条 · 两类引用要求核对](条文补录5201.lean#L357) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L259) · [第 36 条 · 施行日](条文补录14202.lean#L474) |
| [江苏省农业机械安全监督管理条例](原文/江苏省农业机械安全监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c962059f) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 4 条 · 义务](行为规范004.lean#L150) · [第 5 条 · 职责分工事项](条文补录801.lean#L341) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L908) · [第 7 条 · 义务](行为规范004.lean#L154) · [第 8 条 · 分句条件义务](条文补录601.lean#L651) · [第 9 条 · 数量下限](条文补录101.lean#L555) · [第 10 条 · 数量下限](条文补录101.lean#L568) · [第 11 条 · 条件义务](条文补录401.lean#L457) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L664) · [第 13 条 · 义务](行为规范004.lean#L158) · [第 14 条 · 数量下限](条文补录101.lean#L581) · [第 15 条 · 阶段义务](条文补录501.lean#L210) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 17 条 · 义务](行为规范004.lean#L162) · [第 19 条 · 义务](行为规范004.lean#L166) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 21 条 · 义务](行为规范004.lean#L170) · [第 22 条 · 事后履责分支核对](条文补录3701.lean#L264) · [第 23 条 · 未满周岁](条文补录101.lean#L594) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L1343) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L494) · [26](江苏省农业机械安全监督管理条例.lean#L11) · [第 27 条 · 义务](行为规范004.lean#L174) · [第 28 条 · 义务](行为规范004.lean#L178) · [第 29 条 · 及时办理](条文补录1201.lean#L507) · [第 30 条 · 条件义务](条文补录401.lean#L470) · [第 31 条 · 并列两项任务](条文补录1101.lean#L494) · [第 32 条 · 义务](行为规范004.lean#L182) · [第 33 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [34](江苏省农业机械安全监督管理条例.lean#L27) · [第 35 条 · 条件义务](条文补录401.lean#L483) · [第 36 条 · 及时办理](条文补录1201.lean#L520) · [第 37 条 · 罚款区间](数值规则.lean#L361) · [第 38 条 · 罚款区间](条文补录001.lean#L1207) · [第 39 条 · 罚款区间](条文补录001.lean#L1220) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 41 条 · 释义及其明列示例核对](条文补录9201.lean#L26) · [第 42 条 · 施行日](条文补录14202.lean#L488) |
| [江苏省农业机械管理条例](原文/江苏省农业机械管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 3 条 · 地域和事项](条文补录301.lean#L769) · [第 4 条 · 县级以上职责](条文补录701.lean#L586) · [第 5 条 · 加强工作](条文补录1701.lean#L181) · [第 6 条 · 义务](行为规范004.lean#L189) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L374) · [第 8 条 · 义务](行为规范004.lean#L193) · [第 9 条 · 并列时效核对](条文补录2301.lean#L194) · [第 10 条 · 加强工作](条文补录1701.lean#L194) · [11](江苏省农业机械管理条例.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 14 条 · 义务](行为规范004.lean#L197) · [第 15 条 · 明示必要前提与行为顺序](条文补录23301.lean#L24) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 17 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 18 条 · 符合要求核对](条文补录3801.lean#L68) · [第 19 条 · 免费办理](条文补录1201.lean#L533) · [第 20 条 · 义务](行为规范004.lean#L201) · [第 21 条 · 直接负责事项](条文补录801.lean#L356) · [第 22 条 · 任一情形](条文补录001.lean#L1233) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L372) · [第 24 条 · 义务](行为规范004.lean#L205) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L1361) · [第 26 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L55) · [第 27 条 · 规定要求核对](条文补录1401.lean#L338) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L1379) · [第 29 条 · 鼓励事项](条文补录1501.lean#L922) · [第 30 条 · 全部条件](条文补录001.lean#L1251) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 32 条 · 当时履责分支核对](条文补录3701.lean#L278) · [第 33 条 · 义务](行为规范004.lean#L209) · [第 34 条 · 并列两项任务](条文补录1101.lean#L507) · [第 35 条 · 义务](行为规范004.lean#L213) · [第 36 条 · 义务](行为规范004.lean#L217) · [第 37 条 · 义务](行为规范004.lean#L221) · [第 38 条 · 并列三项任务](条文补录1101.lean#L520) · [第 39 条 · 免费办理](条文补录1201.lean#L546) · [40](江苏省农业机械管理条例.lean#L38) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 42 条 · 倍数罚款](条文补录101.lean#L605) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 44 条 · 施行日](条文补录14202.lean#L502) |
| [江苏省农业生态环境保护条例](原文/江苏省农业生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [2](江苏省农业生态环境保护条例.lean#L11) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L662) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L161) · [第 6 条 · 义务](行为规范001.lean#L666) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L449) · [第 9 条 · 义务](行为规范001.lean#L670) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L176) · [第 11 条 · 义务](行为规范001.lean#L674) · [第 12 条 · 义务](行为规范001.lean#L678) · [第 13 条 · 义务](行为规范001.lean#L682) · [第 14 条 · 义务](行为规范001.lean#L686) · [第 15 条 · 义务](行为规范001.lean#L690) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L694) · [第 18 条 · 各级职责](条文补录701.lean#L599) · [第 19 条 · 及时办理](条文补录1201.lean#L559) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L1397) · [第 23 条 · 义务](行为规范001.lean#L698) · [第 24 条 · 义务](行为规范001.lean#L702) · [第 25 条 · 加强工作](条文补录1701.lean#L207) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 27 条 · 条件义务](条文补录401.lean#L496) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L1415) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L387) · [第 30 条 · 义务](行为规范001.lean#L706) · [第 31 条 · 如实提供](条文补录1201.lean#L572) · [第 32 条 · 立即办理](条文补录1201.lean#L585) · [第 33 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L42) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [35](江苏省农业生态环境保护条例.lean#L27) · [第 36 条 · 条件许可行为](条文补录901.lean#L519) · [第 37 条 · 条件许可行为](条文补录901.lean#L532) · [第 38 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L29) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 40 条 · 施行日](条文补录14202.lean#L516) |
| [江苏省农业综合开发管理条例](原文/江苏省农业综合开发管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L785) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 4 条 · 两类引用要求核对](条文补录5201.lean#L402) · [第 5 条 · 加强工作](条文补录1701.lean#L220) · [第 6 条 · 职责分工事项](条文补录801.lean#L371) · [第 7 条 · 义务](行为规范004.lean#L228) · [第 8 条 · 列明范围的单向归入](条文补录19401.lean#L74) · [第 9 条 · 全部条件](条文补录001.lean#L1269) · [第 10 条 · 全部条件](条文补录001.lean#L1287) · [第 11 条 · 全部条件](条文补录001.lean#L1306) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 13 条 · 义务](行为规范004.lean#L232) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L598) · [第 15 条 · 阶段义务](条文补录501.lean#L223) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 19 条 · 义务](行为规范004.lean#L236) · [20](江苏省农业综合开发管理条例.lean#L11) · [第 21 条 · 另有规定转致核对](条文补录3301.lean#L54) · [22](江苏省农业综合开发管理条例.lean#L34) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 24 条 · 并列分句核对权利与义务](条文补录16501.lean#L30) · [第 25 条 · 并列三项任务](条文补录1101.lean#L533) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 27 条 · 义务](行为规范004.lean#L240) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L137) · [第 29 条 · 罚款区间](数值规则.lean#L374) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 32 条 · 参照执行与事项核对](条文补录8501.lean#L123) · [第 33 条 · 施行日](条文补录14202.lean#L530) |
| [江苏省农产品质量安全条例](原文/江苏省农产品质量安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 条件义务](条文补录401.lean#L509) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 4 条 · 县级以上职责](条文补录701.lean#L612) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 义务](行为规范004.lean#L247) · [第 7 条 · 义务](行为规范004.lean#L251) · [第 8 条 · 义务](行为规范004.lean#L255) · [第 9 条 · 各级职责](条文补录701.lean#L625) · [第 10 条 · 奖励适用对象核对](条文补录4801.lean#L102) · [第 11 条 · 义务](行为规范004.lean#L259) · [第 12 条 · 义务](行为规范004.lean#L263) · [第 13 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 14 条 · 分句条件义务](条文补录601.lean#L677) · [第 15 条 · 义务](行为规范004.lean#L267) · [第 16 条 · 义务](行为规范004.lean#L271) · [第 17 条 · 县级以上职责](条文补录701.lean#L638) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L611) · [第 20 条 · 完整引文语境下的履行义务](条文补录17801.lean#L137) · [第 21 条 · 义务](行为规范004.lean#L275) · [第 22 条 · 义务](行为规范004.lean#L279) · [第 23 条 · 报请办理环节与受文机关](条文补录29201.lean#L62) · [第 24 条 · 条件义务](条文补录401.lean#L522) · [第 25 条 · 义务](行为规范004.lean#L283) · [第 26 条 · 义务](行为规范004.lean#L287) · [第 27 条 · 分句条件义务](条文补录601.lean#L690) · [第 28 条 · 并列三项任务](条文补录1101.lean#L546) · [第 29 条 · 禁止行为](条文补录001.lean#L1324) · [第 30 条 · 义务](行为规范004.lean#L291) · [第 31 条 · 县级以上职责](条文补录701.lean#L651) · [第 32 条 · 义务](行为规范004.lean#L295) · [第 33 条 · 规定要求核对](条文补录1401.lean#L351) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L703) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 36 条 · 分句条件义务](条文补录601.lean#L716) · [第 37 条 · 普遍禁止](条文补录701.lean#L664) · [第 38 条 · 各级职责](条文补录701.lean#L677) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 40 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 42 条 · 条件义务](条文补录401.lean#L535) · [第 43 条 · 条件履责分支核对](条文补录3701.lean#L292) · [第 44 条 · 义务](行为规范004.lean#L299) · [第 45 条 · 立即办理](条文补录1201.lean#L624) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L1433) · [第 47 条 · 义务](行为规范004.lean#L303) · [第 48 条 · 义务](行为规范004.lean#L307) · [第 49 条 · 义务与禁止](条文补录601.lean#L729) · [第 50 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 51 条 · 义务](行为规范004.lean#L311) · [第 52 条 · 义务](行为规范004.lean#L315) · [第 53 条 · 义务](行为规范004.lean#L319) · [第 54 条 · 义务](行为规范004.lean#L323) · [55](江苏省农产品质量安全条例.lean#L11) · [第 56 条 · 主体权利行使](条文补录901.lean#L545) · [57](江苏省农产品质量安全条例.lean#L26) · [第 58 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 59 条 · 法律法规转致](条文补录1001.lean#L572) · [第 60 条 · 罚款区间](条文补录001.lean#L1347) · [第 61 条 · 罚款区间](数值规则.lean#L387) · [第 62 条 · 罚款区间](条文补录001.lean#L1360) · [第 63 条 · 条内完整释义与用语一致性](条文补录19401.lean#L96) · [第 64 条 · 施行日](条文补录14202.lean#L544) |
| [江苏省农村公路条例](原文/江苏省农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60) | 58 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 地域和事项](条文补录301.lean#L802) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L29) · [第 4 条 · 义务](行为规范004.lean#L330) · [第 5 条 · 职责分工事项](条文补录801.lean#L401) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 7 条 · 县级以上职责](条文补录701.lean#L690) · [第 8 条 · 县级以上职责](条文补录701.lean#L703) · [第 9 条 · 义务](行为规范004.lean#L334) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 规划方案核对](条文补录1401.lean#L364) · [12](江苏省农村公路条例.lean#L11) · [第 13 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 14 条 · 依法办理主体核对](条文补录5501.lean#L12) · [15](江苏省农村公路条例.lean#L37) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 19 条 · 鼓励事项](条文补录1501.lean#L936) · [第 20 条 · 义务](行为规范004.lean#L338) · [第 21 条 · 分句条件义务](条文补录601.lean#L742) · [第 22 条 · 分句条件义务](条文补录601.lean#L755) · [第 23 条 · 禁止行为与对象同案核对](条文补录7601.lean#L268) · [第 24 条 · 并列两项任务](条文补录1101.lean#L559) · [第 25 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 26 条 · 条件义务](条文补录401.lean#L548) · [第 27 条 · 分项禁止](条文补录301.lean#L819) · [第 28 条 · 前件合读与禁止行为](条文补录15301.lean#L1451) · [第 29 条 · 并列三项任务](条文补录1101.lean#L572) · [第 30 条 · 同句分段核对义务与义务](条文补录14825.lean#L12) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 32 条 · 义务](行为规范004.lean#L342) · [第 33 条 · 完整前件与指定办理分支](条文补录13201.lean#L96) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 36 条 · 义务限定核对·依据或标准](条文补录10001.lean#L117) · [第 37 条 · 并列三项任务](条文补录1101.lean#L585) · [第 38 条 · 周期办理](条文补录1201.lean#L637) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 40 条 · 组织职责核对](条文补录2801.lean#L234) · [第 41 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L212) · [第 42 条 · 并列五项任务](条文补录1101.lean#L598) · [第 43 条 · 县级以上职责](条文补录701.lean#L716) · [第 44 条 · 义务](行为规范004.lean#L346) · [第 45 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L230) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 47 条 · 结合特定情况办理](条文补录1801.lean#L194) · [第 48 条 · 县级以上职责](条文补录701.lean#L729) · [第 49 条 · 罚款区间](条文补录001.lean#L1377) · [第 50 条 · 罚款区间](条文补录001.lean#L1390) · [第 51 条 · 罚款区间](条文补录001.lean#L1404) · [第 52 条 · 罚款区间](数值规则.lean#L400) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 55 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 56 条 · 授权范围和办理记录](条文补录10901.lean#L148) · [第 57 条 · 两类引用要求核对](条文补录5201.lean#L417) · [第 58 条 · 施行日](条文补录14202.lean#L558) |
| [江苏省农村土地承包经营权保护条例](原文/江苏省农村土地承包经营权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 3 条 · 普遍禁止](条文补录701.lean#L742) · [第 4 条 · 同句分段核对权利与权利](条文补录13001.lean#L48) · [第 5 条 · 规定要求核对](条文补录1401.lean#L377) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 7 条 · 直接负责事项](条文补录801.lean#L416) · [第 8 条 · 义务与禁止](条文补录601.lean#L768) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 11 条 · 另有规定例外核对](条文补录8001.lean#L161) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L468) · [13](江苏省农村土地承包经营权保护条例.lean#L11) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L432) · [第 15 条 · 两项禁止](条文补录601.lean#L781) · [第 16 条 · 数量上限](条文补录101.lean#L620) · [第 17 条 · 条件许可行为](条文补录901.lean#L558) · [第 18 条 · 依法许可事项核对](条文补录5501.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L561) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 21 条 · 分句条件义务](条文补录601.lean#L794) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 23 条 · 义务](行为规范004.lean#L353) · [第 24 条 · 义务](行为规范004.lean#L357) · [第 25 条 · 并列依据核对](条文补录2301.lean#L208) · [第 26 条 · 义务](行为规范004.lean#L361) · [第 27 条 · 条件义务](条文补录401.lean#L574) · [第 28 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 29 条 · 适用语境与行使权利](条文补录13801.lean#L130) · [第 30 条 · 条件下的两项禁止](条文补录601.lean#L807) · [第 31 条 · 分句条件义务](条文补录601.lean#L820) · [第 32 条 · 期限余量](数值规则.lean#L414) · [第 33 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [34](江苏省农村土地承包经营权保护条例.lean#L35) · [第 35 条 · 逐项权利核对](条文补录4301.lean#L188) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L232) · [第 37 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 38 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 39 条 · 施行日](条文补录14202.lean#L572) |
| [江苏省农村扶贫开发条例](原文/江苏省农村扶贫开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L845) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L55) · [第 5 条 · 义务](行为规范004.lean#L368) · [第 6 条 · 义务](行为规范004.lean#L372) · [第 7 条 · 义务](行为规范004.lean#L376) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L390) · [第 9 条 · 期限余量](数值规则.lean#L429) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 11 条 · 义务](行为规范004.lean#L380) · [第 12 条 · 义务](行为规范004.lean#L384) · [13](江苏省农村扶贫开发条例.lean#L11) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 15 条 · 义务](行为规范004.lean#L388) · [第 16 条 · 结合情形核对](条文补录2701.lean#L207) · [第 17 条 · 义务](行为规范004.lean#L392) · [第 18 条 · 义务](行为规范004.lean#L396) · [第 19 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 20 条 · 义务](行为规范004.lean#L400) · [第 21 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 22 条 · 义务](行为规范004.lean#L404) · [23](江苏省农村扶贫开发条例.lean#L28) · [第 24 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 25 条 · 义务](行为规范004.lean#L408) · [第 26 条 · 义务](行为规范004.lean#L412) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 31 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 32 条 · 施行日](条文补录14202.lean#L586) |
| [江苏省农村水利条例](原文/江苏省农村水利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L862) · [第 3 条 · 原则适用核对](条文补录3801.lean#L82) · [第 4 条 · 义务](行为规范004.lean#L419) · [第 5 条 · 职责分工事项](条文补录801.lean#L431) · [第 6 条 · 主体权利行使](条文补录901.lean#L571) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L833) · [第 8 条 · 主体许可行为](条文补录901.lean#L584) · [第 9 条 · 阶段义务](条文补录501.lean#L236) · [第 10 条 · 阶段义务](条文补录501.lean#L249) · [第 11 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 12 条 · 规划方案核对](条文补录1401.lean#L390) · [第 13 条 · 义务](行为规范004.lean#L423) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [15](江苏省农村水利条例.lean#L11) · [第 16 条 · 并列三项任务](条文补录1101.lean#L611) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L447) · [第 18 条 · 组织开展活动](条文补录1701.lean#L233) · [第 19 条 · 职责分工事项](条文补录801.lean#L446) · [第 20 条 · 并列三项任务](条文补录1101.lean#L624) · [第 21 条 · 义务](行为规范004.lean#L427) · [第 22 条 · 义务](行为规范004.lean#L431) · [第 23 条 · 组织职责核对](条文补录2801.lean#L247) · [第 24 条 · 主体许可行为](条文补录901.lean#L597) · [第 25 条 · 义务](行为规范004.lean#L435) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 27 条 · 政策表述与方式](条文补录1901.lean#L1063) · [第 28 条 · 义务](行为规范004.lean#L439) · [第 29 条 · 县级以上职责](条文补录701.lean#L755) · [30](江苏省农村水利条例.lean#L27) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 32 条 · 禁止](行为规范004.lean#L443) · [第 33 条 · 义务](行为规范004.lean#L447) · [第 34 条 · 明示办理依据和办理记录](条文补录10901.lean#L165) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 36 条 · 条件义务](条文补录401.lean#L587) · [第 37 条 · 分句条件义务](条文补录601.lean#L846) · [第 38 条 · 普遍禁止](条文补录701.lean#L768) · [第 39 条 · 义务](行为规范004.lean#L451) · [第 40 条 · 分句条件义务](条文补录601.lean#L859) · [第 41 条 · 政策表述与资格](条文补录1901.lean#L1077) · [第 42 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 43 条 · 义务](行为规范004.lean#L455) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 45 条 · 并列两项任务](条文补录1101.lean#L637) · [第 46 条 · 制定文件](条文补录1601.lean#L337) · [第 47 条 · 县级以上职责](条文补录701.lean#L781) · [第 48 条 · 明示途径核对](条文补录2701.lean#L233) · [第 49 条 · 义务](行为规范004.lean#L459) · [第 50 条 · 义务](行为规范004.lean#L463) · [第 52 条 · 义务](行为规范004.lean#L467) · [第 53 条 · 并列三项任务](条文补录1101.lean#L650) · [第 54 条 · 义务](行为规范004.lean#L471) · [第 55 条 · 加强工作](条文补录1701.lean#L246) · [第 56 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 57 条 · 罚款区间](数值规则.lean#L448) · [第 58 条 · 罚款区间](条文补录001.lean#L1421) · [第 59 条 · 追责前提及认定核对](条文补录13701.lean#L119) · [第 60 条 · 前件和对应事项之事实前提](条文补录19501.lean#L296) · [第 61 条 · 列明范围的单向归入](条文补录19401.lean#L114) · [第 62 条 · 施行日](条文补录14202.lean#L600) |
| [江苏省农村集体资产管理条例](原文/江苏省农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和事项](条文补录301.lean#L879) · [第 3 条 · 适用语境与禁止行为](条文补录13801.lean#L147) · [第 4 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 5 条 · 县级以上职责](条文补录701.lean#L794) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L462) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 8 条 · 分项义务](条文补录301.lean#L897) · [第 9 条 · 义务](行为规范004.lean#L478) · [第 10 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L66) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 12 条 · 比例下限](条文补录101.lean#L632) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 14 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L138) · [第 15 条 · 同句分段核对义务与义务](条文补录13001.lean#L84) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 17 条 · 办理程度核对](条文补录2501.lean#L208) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L404) · [第 19 条 · 义务](行为规范004.lean#L482) · [第 20 条 · 规定要求核对](条文补录1401.lean#L403) · [第 21 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 22 条 · 义务](行为规范004.lean#L486) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 24 条 · 条件许可行为](条文补录901.lean#L610) · [第 25 条 · 可选办理方式](条文补录3101.lean#L418) · [第 26 条 · 义务](行为规范004.lean#L490) · [第 27 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L1469) · [第 29 条 · 义务](行为规范004.lean#L494) · [第 30 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 31 条 · 加强工作](条文补录1701.lean#L259) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L350) · [第 33 条 · 任一情形](条文补录001.lean#L1434) · [第 34 条 · 数量下限](条文补录101.lean#L647) · [第 35 条 · 义务](行为规范004.lean#L498) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L320) · [37](江苏省农村集体资产管理条例.lean#L11) · [第 38 条 · 期限余量](数值规则.lean#L461) · [第 39 条 · 义务](行为规范004.lean#L502) · [第 40 条 · 义务](行为规范004.lean#L506) · [第 41 条 · 前件合读与选择办理](条文补录15301.lean#L1487) · [第 42 条 · 工作日数余量](条文补录001.lean#L1452) · [第 44 条 · 前件和对应事项之事实前提](条文补录19501.lean#L314) · [45](江苏省农村集体资产管理条例.lean#L28) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L650) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 49 条 · 行动合法性核对](条文补录2501.lean#L221) · [第 50 条 · 直接负责事项](条文补录801.lean#L461) · [第 51 条 · 义务](行为规范004.lean#L510) · [第 52 条 · 义务](行为规范004.lean#L514) · [第 53 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 54 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L60) · [第 55 条 · 可选行为及其限定核对](条文补录7601.lean#L284) · [第 56 条 · 义务](行为规范004.lean#L518) · [第 57 条 · 法律行政法规转致](条文补录1001.lean#L663) · [第 58 条 · 条件许可行为](条文补录901.lean#L623) · [第 59 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 60 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 61 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 62 条 · 法律行政法规转致](条文补录1001.lean#L676) · [第 63 条 · 施行日](条文补录14202.lean#L614) |
| [江苏省农民专业合作社条例](原文/江苏省农民专业合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0) | 48 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 地域和事项](条文补录301.lean#L926) · [第 3 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 4 条 · 普遍禁止](条文补录701.lean#L807) · [第 5 条 · 义务](行为规范001.lean#L713) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L582) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L392) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L202) · [第 9 条 · 条件义务](条文补录401.lean#L600) · [第 10 条 · 义务](行为规范001.lean#L717) · [第 11 条 · 规定要求核对](条文补录1401.lean#L416) · [第 12 条 · 义务限定核对·依据或标准](条文补录10001.lean#L159) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 14 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 15 条 · 条件许可行为](条文补录901.lean#L636) · [第 16 条 · 可选行为记录](条文补录9901.lean#L468) · [17](江苏省农民专业合作社条例.lean#L11) · [18](江苏省农民专业合作社条例.lean#L29) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 20 条 · 实际情况和需要核对](条文补录7401.lean#L191) · [第 21 条 · 条件义务](条文补录401.lean#L613) · [第 22 条 · 义务](行为规范001.lean#L721) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 24 条 · 义务](行为规范001.lean#L725) · [第 25 条 · 鼓励事项](条文补录1501.lean#L950) · [第 26 条 · 义务](行为规范001.lean#L729) · [第 27 条 · 义务](行为规范001.lean#L733) · [第 28 条 · 义务](行为规范001.lean#L737) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 30 条 · 义务](行为规范001.lean#L741) · [第 31 条 · 义务](行为规范001.lean#L745) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 33 条 · 前件和对应事项之事实前提](条文补录19501.lean#L332) · [第 34 条 · 义务](行为规范001.lean#L749) · [第 35 条 · 鼓励事项](条文补录1501.lean#L964) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 38 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 39 条 · 义务](行为规范001.lean#L753) · [第 40 条 · 义务](行为规范001.lean#L757) · [第 41 条 · 义务](行为规范001.lean#L761) · [第 42 条 · 列举情形之一](条文补录301.lean#L943) · [第 43 条 · 行动合法性核对](条文补录2501.lean#L234) · [第 44 条 · 支持事项](条文补录1501.lean#L978) · [第 45 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L130) · [第 46 条 · 条件许可行为](条文补录901.lean#L649) · [第 47 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 48 条 · 施行日](条文补录14202.lean#L628) |
| [江苏省制定和批准地方性法规条例](原文/江苏省制定和批准地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e) | 92 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 10 条 · 机构身份与职责记录](条文补录13401.lean#L64) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L86) · [第 12 条 · 办理程度核对](条文补录2501.lean#L247) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 14 条 · 分句条件义务](条文补录601.lean#L872) · [第 15 条 · 加强工作](条文补录1701.lean#L272) · [第 16 条 · 日数余量](条文补录001.lean#L1467) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 18 条 · 行动时效性核对](条文补录2501.lean#L260) · [第 19 条 · 可选行为记录](条文补录9901.lean#L487) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 21 条 · 同一记录办理事项核对](条文补录14802.lean#L11) · [第 22 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 23 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 24 条 · 按项核对地方立法事项](条文补录9301.lean#L216) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L68) · [26](江苏省制定和批准地方性法规条例.lean#L11) · [第 27 条 · 数量下限](条文补录101.lean#L659) · [第 28 条 · 听取职责核对](条文补录2801.lean#L260) · [第 29 条 · 派员职责核对](条文补录2801.lean#L273) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L432) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L57) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L446) · [第 35 条 · 过半数](条文补录101.lean#L672) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L278) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 38 条 · 条件许可行为](条文补录901.lean#L662) · [第 39 条 · 条件义务](条文补录401.lean#L626) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 41 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 42 条 · 阶段义务](条文补录501.lean#L262) · [第 43 条 · 可选议事与提交程序](条文补录3101.lean#L460) · [第 44 条 · 制定编制主体](条文补录14204.lean#L12) · [第 45 条 · 机关与会议行为对应](条文补录29201.lean#L80) · [第 46 条 · 派员职责核对](条文补录2801.lean#L286) · [第 47 条 · 可选委托、授权及邀请](条文补录3101.lean#L474) · [第 48 条 · 条件义务](条文补录401.lean#L639) · [第 49 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L48) · [第 50 条 · 报告报送要求](条文补录2401.lean#L141) · [第 51 条 · 分句条件义务](条文补录601.lean#L885) · [第 52 条 · 数量下限](条文补录101.lean#L685) · [第 53 条 · 指定事件之前的办理记录](条文补录13601.lean#L26) · [第 54 条 · 表决前撤回程序核对](条文补录3901.lean#L72) · [第 55 条 · 暂缓表决记录](条文补录9901.lean#L506) · [第 56 条 · 过半数](条文补录101.lean#L698) · [第 57 条 · 可选决策程序](条文补录3101.lean#L488) · [第 58 条 · 可选办理方式](条文补录3101.lean#L502) · [59](江苏省制定和批准地方性法规条例.lean#L32) · [第 60 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 61 条 · 阶段义务](条文补录501.lean#L275) · [第 62 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 63 条 · 可选委托、授权及邀请](条文补录3101.lean#L516) · [第 64 条 · 对字限定与同案行为核对](条文补录8101.lean#L116) · [第 65 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 66 条 · 书面方式](条文补录1201.lean#L650) · [第 67 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L147) · [第 68 条 · 按明文援引核对办理](条文补录9401.lean#L297) · [第 69 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 70 条 · 期限余量](数值规则.lean#L477) · [第 71 条 · 日数余量](条文补录001.lean#L1481) · [第 72 条 · 择一事由和适用性核对](条文补录7901.lean#L44) · [第 73 条 · 过半数](条文补录101.lean#L711) · [第 74 条 · 日数余量](条文补录001.lean#L1494) · [第 75 条 · 前件合读与选择办理](条文补录15301.lean#L1505) · [第 76 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 77 条 · 逐项权限核对](条文补录4301.lean#L204) · [第 78 条 · 制度建设动作核对](条文补录7201.lean#L191) · [第 79 条 · 可选行为记录](条文补录9901.lean#L525) · [第 80 条 · 数量下限](条文补录101.lean#L727) · [第 81 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 82 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 83 条 · 可选组织及规划](条文补录3101.lean#L530) · [第 84 条 · 加强工作](条文补录1701.lean#L285) · [第 85 条 · 义务](行为规范004.lean#L525) · [第 86 条 · 条件义务](条文补录401.lean#L652) · [第 87 条 · 报告报送要求](条文补录2401.lean#L154) · [第 88 条 · 可选决策程序](条文补录3101.lean#L544) · [第 89 条 · 阶段义务](条文补录501.lean#L288) · [第 90 条 · 主体许可行为](条文补录901.lean#L675) · [第 91 条 · 及时办理](条文补录1201.lean#L663) · [第 92 条 · 施行日](条文补录14202.lean#L642) |
| [江苏省动物防疫条例](原文/江苏省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b78215b182c) | 49 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 3 条 · 义务](行为规范004.lean#L532) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 5 条 · 义务](行为规范004.lean#L536) · [6](江苏省动物防疫条例.lean#L11) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 8 条 · 义务](行为规范004.lean#L540) · [第 9 条 · 义务](行为规范004.lean#L544) · [第 10 条 · 义务](行为规范004.lean#L548) · [第 12 条 · 义务](行为规范004.lean#L552) · [第 13 条 · 明确适用的标准或规范](条文补录25501.lean#L41) · [第 14 条 · 明确要求的前件与履行记录](条文补录17201.lean#L248) · [第 15 条 · 义务](行为规范004.lean#L556) · [第 17 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 18 条 · 单独分句中的选择办理](条文补录16401.lean#L191) · [第 19 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 20 条 · 分项义务](条文补录301.lean#L962) · [第 21 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L201) · [第 22 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [23](江苏省动物防疫条例.lean#L28) · [第 24 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L51) · [第 25 条 · 所引规范类别与依据范围](条文补录31701.lean#L54) · [第 26 条 · 单独分句中的履行义务](条文补录16401.lean#L209) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L676) · [第 28 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L155) · [第 30 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 32 条 · 行为限制对象与共同例外](条文补录27201.lean#L30) · [第 33 条 · 义务](行为规范004.lean#L560) · [第 34 条 · 并列行为核对](条文补录2301.lean#L222) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L689) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 37 条 · 义务](行为规范004.lean#L564) · [第 38 条 · 罚款区间](条文补录001.lean#L1508) · [第 39 条 · 罚款区间](条文补录001.lean#L1521) · [第 40 条 · 罚款区间](条文补录001.lean#L1534) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 42 条 · 罚款区间](条文补录001.lean#L1548) · [第 43 条 · 罚款区间](条文补录001.lean#L1561) · [第 44 条 · 罚款区间](条文补录001.lean#L1574) · [第 45 条 · 罚款区间](数值规则.lean#L493) · [第 46 条 · 罚款区间](条文补录001.lean#L1588) · [第 47 条 · 罚款区间](条文补录001.lean#L1601) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 49 条 · 施行日](条文补录18101.lean#L14) |
| [江苏省劳动合同条例](原文/江苏省劳动合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L182) · [第 3 条 · 签署事项核对](条文补录3001.lean#L77) · [第 4 条 · 义务与禁止](条文补录601.lean#L898) · [第 5 条 · 义务](行为规范004.lean#L571) · [第 6 条 · 层级职责核对](条文补录4701.lean#L88) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L154) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L734) · [第 9 条 · 促进职责核对](条文补录2801.lean#L299) · [第 10 条 · 义务](行为规范004.lean#L575) · [第 11 条 · 如实提供](条文补录1201.lean#L702) · [第 12 条 · 期限余量](数值规则.lean#L506) · [第 13 条 · 列明单位的具体履职事项](条文补录23601.lean#L10) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 16 条 · 书面方式](条文补录1201.lean#L715) · [17](江苏省劳动合同条例.lean#L11) · [第 18 条 · 前件和对应事项之事前办理](条文补录19501.lean#L350) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L368) · [第 20 条 · 义务](行为规范004.lean#L579) · [第 21 条 · 义务](行为规范004.lean#L583) · [第 22 条 · 适用语境与禁止行为](条文补录13801.lean#L164) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L911) · [第 24 条 · 条件义务](条文补录401.lean#L665) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L165) · [第 26 条 · 另有约定援引核对](条文补录8001.lean#L176) · [第 27 条 · 数量上限](条文补录101.lean#L740) · [第 28 条 · 数量上限](条文补录101.lean#L752) · [第 29 条 · 日数余量](条文补录001.lean#L1614) · [第 30 条 · 列举情形之一](条文补录301.lean#L984) · [第 31 条 · 符合要求核对](条文补录3801.lean#L96) · [32](江苏省劳动合同条例.lean#L30) · [第 33 条 · 明示办理依据和办理记录](条文补录10901.lean#L199) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L1523) · [第 35 条 · 转引依据与办理记录](条文补录14817.lean#L26) · [第 36 条 · 前件合读与禁止行为](条文补录15301.lean#L1541) · [第 37 条 · 义务](行为规范004.lean#L587) · [第 38 条 · 条件义务](条文补录401.lean#L678) · [第 39 条 · 义务](行为规范004.lean#L591) · [第 40 条 · 阶段义务](条文补录501.lean#L301) · [第 41 条 · 数量上限](条文补录101.lean#L765) · [第 42 条 · 前件合读与禁止行为](条文补录15301.lean#L1559) · [第 43 条 · 义务](行为规范004.lean#L595) · [第 44 条 · 义务](行为规范004.lean#L599) · [第 45 条 · 义务](行为规范004.lean#L603) · [第 46 条 · 义务](行为规范004.lean#L607) · [第 47 条 · 义务](行为规范004.lean#L611) · [第 48 条 · 义务](行为规范004.lean#L615) · [第 49 条 · 职责分工事项](条文补录801.lean#L476) · [第 50 条 · 可选议事与提交程序](条文补录3101.lean#L558) · [第 51 条 · 周期办理](条文补录1201.lean#L728) · [第 52 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L369) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 54 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 55 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 56 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L249) · [第 57 条 · 分句条件义务](条文补录601.lean#L924) · [第 58 条 · 分句条件义务](条文补录601.lean#L937) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 60 条 · 施行日](条文补录14202.lean#L656) |
| [江苏省医疗保障条例](原文/江苏省医疗保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1) | 83 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L83) · [第 2 条 · 地域和事项](条文补录301.lean#L1005) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1577) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L601) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L273) · [第 6 条 · 义务](行为规范004.lean#L622) · [第 7 条 · 县级以上职责](条文补录701.lean#L820) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 9 条 · 并列三项任务](条文补录1101.lean#L663) · [第 10 条 · 两项禁止](条文补录601.lean#L950) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L410) · [第 12 条 · 期限余量](数值规则.lean#L521) · [第 13 条 · 条件义务](条文补录401.lean#L691) · [第 14 条 · 条件义务](条文补录401.lean#L704) · [第 15 条 · 数量上限](条文补录101.lean#L777) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [17](江苏省医疗保障条例.lean#L11) · [第 18 条 · 前件合读与选择办理](条文补录15301.lean#L1595) · [第 19 条 · 条件义务](条文补录401.lean#L717) · [第 20 条 · 范围含有明示项目](条文补录21201.lean#L78) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L316) · [第 22 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 23 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 24 条 · 义务](行为规范004.lean#L626) · [第 25 条 · 义务](行为规范004.lean#L630) · [第 26 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 27 条 · 义务](行为规范004.lean#L634) · [第 28 条 · 鼓励事项](条文补录1501.lean#L992) · [第 29 条 · 鼓励事项](条文补录1501.lean#L1006) · [第 30 条 · 支持事项](条文补录1501.lean#L1020) · [第 31 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L468) · [第 32 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L376) · [第 34 条 · 标准规范核对](条文补录1401.lean#L429) · [第 35 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L620) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L639) · [第 38 条 · 条件权利行使](条文补录901.lean#L688) · [第 39 条 · 地方治理明确措施的记录](条文补录21101.lean#L221) · [第 40 条 · 义务](行为规范004.lean#L638) · [第 41 条 · 及时办理](条文补录1201.lean#L741) · [第 42 条 · 阶段义务](条文补录501.lean#L314) · [第 43 条 · 义务](行为规范004.lean#L642) · [第 44 条 · 义务](行为规范004.lean#L646) · [第 45 条 · 分项禁止](条文补录301.lean#L1021) · [第 46 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L266) · [第 47 条 · 义务](行为规范004.lean#L650) · [第 48 条 · 禁止](行为规范004.lean#L654) · [第 49 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L658) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 52 条 · 并列四项任务](条文补录1101.lean#L676) · [第 53 条 · 明示主体的整句履行义务](条文补录14901.lean#L181) · [54](江苏省医疗保障条例.lean#L31) · [第 55 条 · 义务](行为规范004.lean#L658) · [第 56 条 · 条件许可行为](条文补录901.lean#L701) · [第 57 条 · 明示主体的整句履行义务](条文补录14901.lean#L198) · [第 58 条 · 义务](行为规范004.lean#L662) · [第 59 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L172) · [第 60 条 · 义务](行为规范004.lean#L666) · [第 61 条 · 义务](行为规范004.lean#L670) · [第 62 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 63 条 · 义务](行为规范004.lean#L674) · [第 64 条 · 主体权利行使](条文补录901.lean#L714) · [第 65 条 · 条件许可行为](条文补录901.lean#L727) · [第 66 条 · 条件义务](条文补录401.lean#L730) · [第 67 条 · 义务](行为规范004.lean#L678) · [第 68 条 · 义务](行为规范004.lean#L682) · [第 69 条 · 法律行政法规转致](条文补录1001.lean#L728) · [第 70 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 71 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L266) · [第 72 条 · 罚款区间](条文补录001.lean#L1628) · [第 73 条 · 倍数罚款](条文补录101.lean#L791) · [第 74 条 · 罚款区间](条文补录001.lean#L1643) · [第 75 条 · 倍数罚款](条文补录101.lean#L814) · [第 76 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L137) · [第 77 条 · 倍数罚款](条文补录101.lean#L833) · [第 78 条 · 倍数罚款](条文补录101.lean#L854) · [第 79 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L155) · [第 82 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [第 83 条 · 施行日](条文补录14401.lean#L112) |
| [江苏省医疗纠纷预防与处理条例](原文/江苏省医疗纠纷预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d) | 66 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L1043) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1613) · [第 4 条 · 义务](行为规范004.lean#L689) · [第 5 条 · 义务](行为规范004.lean#L693) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L1631) · [第 7 条 · 义务](行为规范004.lean#L697) · [第 8 条 · 义务](行为规范004.lean#L701) · [第 9 条 · 加强工作](条文补录1701.lean#L298) · [第 10 条 · 义务](行为规范004.lean#L705) · [第 11 条 · 规定要求核对](条文补录1401.lean#L442) · [第 12 条 · 义务](行为规范004.lean#L709) · [第 13 条 · 义务](行为规范004.lean#L713) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L963) · [第 15 条 · 禁止行为](条文补录001.lean#L1664) · [第 16 条 · 分项义务](条文补录301.lean#L1060) · [第 17 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L283) · [第 18 条 · 阶段义务](条文补录501.lean#L327) · [第 19 条 · 义务](行为规范004.lean#L717) · [第 20 条 · 义务](行为规范004.lean#L721) · [第 21 条 · 义务](行为规范004.lean#L725) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L976) · [第 23 条 · 条件义务](条文补录401.lean#L743) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L403) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L1649) · [第 26 条 · 数量上限](条文补录101.lean#L869) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [第 29 条 · 前件合读与选择办理](条文补录15301.lean#L1667) · [第 30 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 31 条 · 义务](行为规范004.lean#L729) · [第 32 条 · 明示主体的整句履行义务](条文补录14901.lean#L215) · [第 33 条 · 义务](行为规范004.lean#L733) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L437) · [第 35 条 · 数量上限](条文补录101.lean#L882) · [第 36 条 · 条件禁止](条文补录401.lean#L756) · [37](江苏省医疗纠纷预防与处理条例.lean#L11) · [第 38 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L190) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L1685) · [第 40 条 · 条件许可行为](条文补录901.lean#L740) · [第 41 条 · 前件合读与选择办理](条文补录15301.lean#L1703) · [第 42 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L173) · [第 43 条 · 条件许可行为](条文补录901.lean#L753) · [第 44 条 · 数量下限](条文补录101.lean#L898) · [第 45 条 · 条件许可行为](条文补录901.lean#L766) · [第 46 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 47 条 · 主体许可行为](条文补录901.lean#L779) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 49 条 · 事项与原文指定办理方](条文补录18801.lean#L130) · [第 50 条 · 明示主体的整句履行义务](条文补录14901.lean#L232) · [第 51 条 · 义务](行为规范004.lean#L737) · [52](江苏省医疗纠纷预防与处理条例.lean#L26) · [第 53 条 · 条件义务](条文补录401.lean#L769) · [第 54 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L454) · [第 55 条 · 义务](行为规范004.lean#L741) · [第 56 条 · 鼓励事项](条文补录1501.lean#L1034) · [第 57 条 · 义务](行为规范004.lean#L745) · [第 58 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 59 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L191) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 61 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L300) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L767) · [第 64 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L209) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 66 条 · 施行日](条文补录14401.lean#L126) |
| [江苏省华侨捐赠条例](原文/江苏省华侨捐赠条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L192) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 3 条 · 按条内指引核对完整前件与禁止分支](条文补录18501.lean#L164) · [第 4 条 · 义务限定核对·依据或标准](条文补录10001.lean#L180) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 6 条 · 义务](行为规范004.lean#L752) · [第 7 条 · 职责分工事项](条文补录801.lean#L491) · [第 8 条 · 权利和权利分句分别核对](条文补录10301.lean#L44) · [第 9 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L77) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L477) · [第 11 条 · 前件和对应事项之事后办理](条文补录19501.lean#L386) · [第 12 条 · 行动优先性核对](条文补录2501.lean#L286) · [第 13 条 · 日数余量](条文补录001.lean#L1682) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L492) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L989) · [16](江苏省华侨捐赠条例.lean#L11) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 18 条 · 及时办理](条文补录1201.lean#L754) · [第 19 条 · 分句条件义务](条文补录601.lean#L1002) · [第 20 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 21 条 · 逐年办理](条文补录1201.lean#L767) · [第 22 条 · 可选办理方式](条文补录3101.lean#L572) · [23](江苏省华侨捐赠条例.lean#L26) · [第 24 条 · 罚款区间](数值规则.lean#L536) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 27 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 28 条 · 参照执行与事项核对](条文补录8501.lean#L165) · [第 29 条 · 施行日](条文补录001.lean#L1696) |
| [江苏省历史文化名城名镇保护条例](原文/江苏省历史文化名城名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L1083) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 4 条 · 并列原则核对](条文补录1401.lean#L455) · [第 5 条 · 行政区域与归属范围](条文补录31601.lean#L26) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L117) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L300) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L317) · [第 11 条 · 全部条件](条文补录001.lean#L1709) · [第 12 条 · 可选行为记录](条文补录9901.lean#L544) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L507) · [第 14 条 · 分句条件义务](条文补录601.lean#L1015) · [第 15 条 · 组织职责核对](条文补录2801.lean#L312) · [第 16 条 · 列举前两项分别核对](条文补录6101.lean#L130) · [第 17 条 · 各级职责](条文补录701.lean#L833) · [18](江苏省历史文化名城名镇保护条例.lean#L11) · [第 19 条 · 分句条件义务](条文补录601.lean#L1028) · [20](江苏省历史文化名城名镇保护条例.lean#L26) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 22 条 · 并列行为核对](条文补录2301.lean#L236) · [第 23 条 · 规划方案核对](条文补录1401.lean#L468) · [第 24 条 · 阶段义务](条文补录501.lean#L340) · [第 25 条 · 禁止行为与对象同案核对](条文补录7601.lean#L412) · [第 26 条 · 条件下的义务与禁止](条文补录601.lean#L1041) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L1721) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 30 条 · 明示途径核对](条文补录2701.lean#L246) · [第 31 条 · 明示途径核对](条文补录2701.lean#L259) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 33 条 · 并列两项任务](条文补录1101.lean#L689) · [第 34 条 · 明示途径核对](条文补录2701.lean#L272) · [第 35 条 · 禁止行为](条文补录001.lean#L1725) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 37 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 38 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 39 条 · 处分对象及认定核对](条文补录13701.lean#L137) · [第 40 条 · 罚款区间](数值规则.lean#L549) · [第 41 条 · 罚款区间](条文补录001.lean#L1745) · [第 42 条 · 同版引条前件](条文补录10201.lean#L30) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 44 条 · 施行日](条文补录14202.lean#L670) |
| [江苏省反家庭暴力条例](原文/江苏省反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f) | 55 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L1102) · [第 4 条 · 并列主体权利核对](条文补录5401.lean#L11) · [第 5 条 · 条件义务](条文补录401.lean#L782) · [第 6 条 · 义务](行为规范004.lean#L759) · [第 7 条 · 分项义务](条文补录301.lean#L1118) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L299) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L1048) · [第 10 条 · 义务](行为规范004.lean#L763) · [第 11 条 · 并列两项任务](条文补录1101.lean#L702) · [第 12 条 · 整句前提与履行义务](条文补录27101.lean#L28) · [第 13 条 · 整句前提与履行义务](条文补录27101.lean#L45) · [第 14 条 · 义务](行为规范004.lean#L767) · [第 15 条 · 并列行为核对](条文补录2301.lean#L250) · [第 16 条 · 乡镇和街道职责](条文补录701.lean#L846) · [第 17 条 · 义务](行为规范004.lean#L771) · [第 18 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 19 条 · 义务](行为规范004.lean#L775) · [第 20 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L78) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 22 条 · 义务](行为规范004.lean#L779) · [第 23 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L59) · [第 24 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L71) · [第 25 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L92) · [第 26 条 · 及时办理](条文补录1201.lean#L780) · [第 27 条 · 任一情形](条文补录001.lean#L1759) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L1739) · [第 29 条 · 义务](行为规范004.lean#L783) · [第 30 条 · 及时办理](条文补录1201.lean#L793) · [第 31 条 · 阶段义务](条文补录501.lean#L353) · [第 32 条 · 单位和所属人员的关联身份](条文补录31801.lean#L8) · [第 33 条 · 整句前提与选择办理](条文补录27101.lean#L62) · [第 34 条 · 及时办理](条文补录1201.lean#L806) · [第 35 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 36 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L1062) · [38](江苏省反家庭暴力条例.lean#L11) · [第 39 条 · 主体许可行为](条文补录901.lean#L792) · [第 40 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L101) · [第 41 条 · 条件与行为同案核对](条文补录14822.lean#L11) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 43 条 · 行动合法性核对](条文补录2501.lean#L312) · [第 44 条 · 列举的两种以上主体身份](条文补录31801.lean#L22) · [第 45 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L66) · [第 46 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 47 条 · 义务](行为规范004.lean#L787) · [第 48 条 · 条件许可行为](条文补录901.lean#L805) · [第 49 条 · 治安管理处罚转引记录](条文补录19101.lean#L28) · [第 50 条 · 罚款上限](条文补录101.lean#L909) · [第 51 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L227) · [52](江苏省反家庭暴力条例.lean#L27) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 54 条 · 非家庭成员共同生活关系的参照条件](条文补录29301.lean#L8) · [第 55 条 · 施行日](条文补录14401.lean#L140) |
| [江苏省发展规划条例](原文/江苏省发展规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域和事项](条文补录301.lean#L1156) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1757) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 5 条 · 义务](行为规范004.lean#L794) · [第 6 条 · 会同办理](条文补录1201.lean#L832) · [第 7 条 · 分项义务](条文补录301.lean#L1173) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L471) · [第 9 条 · 分项义务](条文补录301.lean#L1195) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [11](江苏省发展规划条例.lean#L11) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 13 条 · 分句条件禁止](条文补录601.lean#L1054) · [第 14 条 · 征求职责核对](条文补录2801.lean#L325) · [第 15 条 · 分句条件义务](条文补录601.lean#L1067) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L428) · [第 17 条 · 分项义务](条文补录301.lean#L1217) · [第 18 条 · 工作日数余量](条文补录001.lean#L1777) · [第 19 条 · 会同分工核对](条文补录4401.lean#L60) · [第 20 条 · 期限余量](数值规则.lean#L563) · [21](江苏省发展规划条例.lean#L29) · [第 22 条 · 义务](行为规范004.lean#L798) · [第 23 条 · 规划方案核对](条文补录1401.lean#L481) · [第 24 条 · 义务](行为规范004.lean#L802) · [第 25 条 · 会同分工核对](条文补录4401.lean#L76) · [第 26 条 · 会同办理](条文补录1201.lean#L845) · [第 27 条 · 义务](行为规范004.lean#L806) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L586) · [第 29 条 · 列举情形之一](条文补录301.lean#L1236) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L325) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 33 条 · 责令事项及前提核对](条文补录13701.lean#L155) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 35 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L48) · [第 36 条 · 施行日](条文补录001.lean#L1793) |
| [江苏省发展高新技术条例](原文/江苏省发展高新技术条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 3 条 · 义务](行为规范004.lean#L813) · [第 4 条 · 职责分工事项](条文补录801.lean#L506) · [第 5 条 · 地域和事项](条文补录301.lean#L1260) · [第 6 条 · 事项与原文指定办理方](条文补录18801.lean#L147) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L1775) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L446) · [第 10 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L217) · [第 11 条 · 义务](行为规范004.lean#L817) · [第 12 条 · 义务](行为规范004.lean#L821) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L677) · [第 14 条 · 并列行为核对](条文补录2301.lean#L264) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1076) · [16](江苏省发展高新技术条例.lean#L11) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L537) · [第 18 条 · 义务](行为规范004.lean#L825) · [第 19 条 · 同句分段核对义务与义务](条文补录13001.lean#L102) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1090) · [第 21 条 · 义务](行为规范004.lean#L829) · [第 22 条 · 义务](行为规范004.lean#L833) · [第 23 条 · 义务](行为规范004.lean#L837) · [第 24 条 · 明确事项核对](条文补录3001.lean#L90) · [第 25 条 · 会同分工核对](条文补录4401.lean#L92) · [第 26 条 · 明示办理依据和办理记录](条文补录10901.lean#L216) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1203) · [第 28 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 29 条 · 事项与原文指定办理方](条文补录18801.lean#L164) · [第 30 条 · 前件合读与选择办理](条文补录15301.lean#L1793) · [第 31 条 · 可选事项正反记录核对](条文补录9701.lean#L452) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L402) · [第 33 条 · 义务](行为规范004.lean#L841) · [第 34 条 · 义务](行为规范004.lean#L845) · [第 35 条 · 可选组织及规划](条文补录3101.lean#L600) · [第 36 条 · 义务](行为规范004.lean#L849) · [第 37 条 · 逐年办理](条文补录1201.lean#L858) · [第 38 条 · 义务](行为规范004.lean#L853) · [第 39 条 · 根据实际情况办理](条文补录1801.lean#L259) · [第 40 条 · 义务](行为规范004.lean#L857) · [第 41 条 · 义务](行为规范004.lean#L861) · [42](江苏省发展高新技术条例.lean#L28) · [第 43 条 · 可选行为记录](条文补录9901.lean#L563) · [第 44 条 · 罚款区间](数值规则.lean#L577) · [第 45 条 · 责令事项及前提核对](条文补录13701.lean#L173) · [第 46 条 · 司法机关追究分支](条文补录1001.lean#L871) · [第 47 条 · 条件许可行为](条文补录901.lean#L818) · [第 48 条 · 可选行为逐份记录核对](条文补录9101.lean#L156) · [第 49 条 · 施行日](条文补录14202.lean#L698) |
| [江苏省司法鉴定管理条例](原文/江苏省司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 法律法规转致](条文补录1001.lean#L884) · [第 3 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 4 条 · 并列原则核对](条文补录1401.lean#L494) · [第 5 条 · 条件义务](条文补录401.lean#L795) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 8 条 · 主体许可行为](条文补录901.lean#L831) · [第 9 条 · 分句条件禁止](条文补录601.lean#L1080) · [10](江苏省司法鉴定管理条例.lean#L11) · [第 11 条 · 任一情形](条文补录001.lean#L1806) · [第 12 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L317) · [第 13 条 · 当时授权分支核对](条文补录3701.lean#L334) · [第 14 条 · 条件义务](条文补录401.lean#L808) · [第 15 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L334) · [第 16 条 · 任一情形](条文补录001.lean#L1824) · [第 17 条 · 参加职责核对](条文补录2801.lean#L338) · [第 18 条 · 义务](行为规范004.lean#L868) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 20 条 · 分句条件义务](条文补录601.lean#L1093) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 22 条 · 任一情形](条文补录001.lean#L1841) · [第 23 条 · 对字限定与同案行为核对](条文补录8101.lean#L131) · [第 24 条 · 逐项权利核对](条文补录4301.lean#L220) · [第 25 条 · 逐项分工核对](条文补录4301.lean#L236) · [第 26 条 · 任一情形](条文补录001.lean#L1860) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 29 条 · 工作日数余量](条文补录001.lean#L1877) · [第 30 条 · 列举情形之一](条文补录301.lean#L1276) · [第 31 条 · 列举情形之一](条文补录301.lean#L1295) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L1106) · [第 33 条 · 数量下限](条文补录101.lean#L921) · [第 34 条 · 条件义务](条文补录401.lean#L821) · [第 35 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 36 条 · 条件义务](条文补录401.lean#L834) · [第 37 条 · 义务](行为规范004.lean#L872) · [第 38 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 39 条 · 义务](行为规范004.lean#L876) · [第 40 条 · 义务](行为规范004.lean#L880) · [41](江苏省司法鉴定管理条例.lean#L34) · [第 42 条 · 任一情形](条文补录001.lean#L1893) · [第 43 条 · 日数余量](条文补录001.lean#L1911) · [第 44 条 · 义务](行为规范004.lean#L884) · [第 45 条 · 罚款区间](数值规则.lean#L590) · [第 46 条 · 任一情形](条文补录001.lean#L1925) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 49 条 · 条件许可行为](条文补录901.lean#L844) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L910) · [第 51 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L351) · [第 52 条 · 完整前件与适用依据分支](条文补录13201.lean#L113) · [第 53 条 · 施行日](条文补录14202.lean#L715) |
| [江苏省各级人民代表大会常务委员会人事任免工作条例](原文/江苏省各级人民代表大会常务委员会人事任免工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edd716782e40) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L487) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L464) · [第 6 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 7 条 · 提请或提名与具体人事事项](条文补录23101.lean#L27) · [第 8 条 · 提请或提名与具体人事事项](条文补录23101.lean#L46) · [第 9 条 · 提请或提名与具体人事事项](条文补录23101.lean#L65) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L348) · [第 11 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 12 条 · 在字限定与同案行为核对](条文补录8101.lean#L146) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 14 条 · 条件禁止](条文补录401.lean#L847) · [15](江苏省各级人民代表大会常务委员会人事任免工作条例.lean#L11) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L362) · [17](江苏省各级人民代表大会常务委员会人事任免工作条例.lean#L25) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1119) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L482) · [第 20 条 · 条件许可行为](条文补录901.lean#L857) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 22 条 · 派员职责核对](条文补录2801.lean#L351) · [第 23 条 · 单独分句中的选择办理](条文补录16401.lean#L227) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L404) · [第 25 条 · 事后授权分支核对](条文补录3701.lean#L376) · [第 26 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 31 条 · 决定审批主体](条文补录2201.lean#L155) · [第 32 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L84) · [第 33 条 · 可选决策程序](条文补录3101.lean#L614) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L422) · [35](江苏省各级人民代表大会常务委员会人事任免工作条例.lean#L42) · [第 36 条 · 书面方式](条文补录1201.lean#L871) · [第 37 条 · 加强工作](条文补录1701.lean#L311) · [第 38 条 · 明示办理依据和办理记录](条文补录10901.lean#L233) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 41 条 · 机构身份与可选事项记录](条文补录13401.lean#L100) · [第 42 条 · 施行日](条文补录14202.lean#L729) |
| [江苏省各级人民代表大会常务委员会规范性文件备案审查条例](原文/江苏省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194168c3da86639) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L753) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 5 条 · 听取职责核对](条文补录2801.lean#L364) · [第 6 条 · 义务](行为规范004.lean#L891) · [第 7 条 · 授权范围和办理记录](条文补录10901.lean#L250) · [第 8 条 · 义务](行为规范004.lean#L895) · [第 9 条 · 义务](行为规范004.lean#L899) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L148) · [第 13 条 · 日数余量](条文补录001.lean#L1948) · [第 14 条 · 工作日数余量](条文补录001.lean#L1963) · [第 15 条 · 义务](行为规范004.lean#L903) · [16](江苏省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11) · [第 17 条 · 工作日数余量](条文补录001.lean#L1978) · [第 18 条 · 期限余量](数值规则.lean#L603) · [第 19 条 · 工作日数余量](条文补录001.lean#L1992) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L1132) · [第 21 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 22 条 · 明列事项的承办核对](条文补录10601.lean#L165) · [第 23 条 · 会同分工核对](条文补录4401.lean#L108) · [第 24 条 · 条件许可行为](条文补录901.lean#L870) · [第 25 条 · 任一情形](条文补录001.lean#L2011) · [第 26 条 · 条件授权分支核对](条文补录3701.lean#L390) · [第 27 条 · 可选组织及规划](条文补录3101.lean#L628) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L267) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 30 条 · 义务](行为规范004.lean#L907) · [第 31 条 · 并列义务](条文补录401.lean#L860) · [第 32 条 · 可选行为记录](条文补录9901.lean#L582) · [第 33 条 · 明示前提的承办核对](条文补录10601.lean#L182) · [第 34 条 · 加强工作力度核对](条文补录2801.lean#L377) · [第 35 条 · 明示前提的承办核对](条文补录10601.lean#L199) · [36](江苏省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L28) · [第 37 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L66) · [第 38 条 · 义务接收对象核对](条文补录2901.lean#L110) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L488) · [第 40 条 · 日数余量](条文补录001.lean#L2030) · [第 41 条 · 按明文援引核对办理](条文补录9401.lean#L335) · [第 42 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L368) · [第 43 条 · 分句条件义务](条文补录601.lean#L1145) · [第 44 条 · 分句条件义务](条文补录601.lean#L1158) · [第 45 条 · 报告报送要求](条文补录2401.lean#L167) · [第 46 条 · 义务](行为规范004.lean#L911) · [第 47 条 · 义务](行为规范004.lean#L915) · [第 48 条 · 义务](行为规范004.lean#L919) · [第 49 条 · 制度建立和完善分项核对](条文补录7201.lean#L206) · [第 50 条 · 义务](行为规范004.lean#L923) · [第 51 条 · 当时履责分支核对](条文补录3701.lean#L404) · [第 52 条 · 指定主体实际经办的核对](条文补录13901.lean#L265) · [第 53 条 · 义务](行为规范004.lean#L927) · [第 54 条 · 义务](行为规范004.lean#L931) · [第 55 条 · 选项和选项分句分别核对](条文补录10301.lean#L60) · [第 56 条 · 可选行为记录](条文补录9901.lean#L601) · [第 57 条 · 施行日](条文补录001.lean#L2043) |
| [江苏省各级人民代表大会选举实施细则](原文/江苏省各级人民代表大会选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31) | 73 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 方针原则的适用记录](条文补录21101.lean#L240) · [第 3 条 · 事项与原文指定办理方](条文补录18801.lean#L181) · [第 4 条 · 年满周岁](条文补录101.lean#L937) · [第 5 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 6 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L282) · [第 8 条 · 领导关系与事项归属](条文补录23201.lean#L29) · [第 10 条 · 事前履责分支核对](条文补录3701.lean#L418) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L259) · [第 12 条 · 可选行为记录](条文补录9901.lean#L620) · [第 13 条 · 前件和对应事项之同时办理](条文补录19501.lean#L440) · [第 14 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 15 条 · 指定事件之后的办理记录](条文补录13601.lean#L42) · [第 16 条 · 数量上限](条文补录101.lean#L949) · [第 18 条 · 明列事项的承办核对](条文补录10601.lean#L216) · [19](江苏省各级人民代表大会选举实施细则.lean#L11) · [第 20 条 · 日数余量](条文补录001.lean#L2056) · [第 21 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L26) · [第 22 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 23 条 · 条件许可行为](条文补录901.lean#L883) · [第 24 条 · 条件许可行为](条文补录901.lean#L896) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L500) · [第 27 条 · 年满周岁](条文补录101.lean#L965) · [第 28 条 · 义务](行为规范004.lean#L938) · [第 29 条 · 前件合读与选择办理](条文补录15302.lean#L11) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 33 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 34 条 · 条件义务](条文补录401.lean#L873) · [第 35 条 · 条件义务](条文补录401.lean#L886) · [第 36 条 · 前件和对应事项之事实前提](条文补录19501.lean#L458) · [第 37 条 · 指定事件之后的办理记录](条文补录13601.lean#L58) · [第 38 条 · 义务限定核对·接收方](条文补录10001.lean#L201) · [第 40 条 · 如实提供](条文补录1201.lean#L884) · [第 41 条 · 条件义务](条文补录401.lean#L899) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 43 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 44 条 · 数量下限](条文补录101.lean#L977) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 46 条 · 普遍禁止](条文补录701.lean#L859) · [第 47 条 · 逐项履行核对](条文补录4301.lean#L252) · [第 48 条 · 办理程度核对](条文补录2501.lean#L338) · [第 49 条 · 期限余量](数值规则.lean#L616) · [第 50 条 · 数量上限](条文补录101.lean#L991) · [第 51 条 · 数量下限](条文补录101.lean#L1005) · [52](江苏省各级人民代表大会选举实施细则.lean#L34) · [第 53 条 · 投出票数与投票人数的上界](条文补录21801.lean#L8) · [第 54 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 55 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 56 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 57 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L208) · [第 58 条 · 禁止](行为规范004.lean#L942) · [第 59 条 · 主体权利行使](条文补录901.lean#L909) · [第 60 条 · 条件义务](条文补录401.lean#L912) · [第 61 条 · 当时授权分支核对](条文补录3701.lean#L432) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 63 条 · 条件许可行为](条文补录901.lean#L922) · [第 64 条 · 可选组织及规划](条文补录3101.lean#L642) · [第 65 条 · 事项发生阶段核对](条文补录7001.lean#L161) · [第 66 条 · 并列行为核对](条文补录2301.lean#L278) · [第 67 条 · 条件许可行为](条文补录901.lean#L935) · [第 68 条 · 按参照援引核对办理](条文补录9401.lean#L354) · [第 69 条 · 事项与原文指定办理方](条文补录18801.lean#L198) · [第 71 条 · 完整前件与适用依据分支](条文补录13201.lean#L130) · [第 72 条 · 及时办理](条文补录1201.lean#L897) · [第 73 条 · 施行日](条文补录14202.lean#L743) |
| [江苏省哲学社会科学促进条例](原文/江苏省哲学社会科学促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 地域和事项](条文补录301.lean#L1316) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 4 条 · 义务](行为规范001.lean#L783) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 6 条 · 明示办理依据和办理记录](条文补录10901.lean#L267) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L552) · [第 8 条 · 加强工作](条文补录1701.lean#L324) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L518) · [第 10 条 · 并列行动分别核对](条文补录6001.lean#L160) · [第 11 条 · 县级以上职责](条文补录701.lean#L872) · [第 12 条 · 并列四项任务](条文补录1101.lean#L741) · [第 13 条 · 义务](行为规范001.lean#L787) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L390) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1217) · [第 16 条 · 单项政策用词核对](条文补录6401.lean#L580) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1231) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L29) · [第 19 条 · 支持事项](条文补录1501.lean#L1104) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1118) · [第 21 条 · 义务](行为规范001.lean#L791) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L1245) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1259) · [第 24 条 · 义务](行为规范001.lean#L795) · [第 25 条 · 义务](行为规范001.lean#L799) · [第 26 条 · 义务](行为规范001.lean#L803) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L1132) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1146) · [第 29 条 · 义务](行为规范001.lean#L807) · [第 30 条 · 义务](行为规范001.lean#L811) · [第 31 条 · 免费办理](条文补录1201.lean#L910) · [第 32 条 · 义务](行为规范001.lean#L815) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 34 条 · 义务](行为规范001.lean#L819) · [第 35 条 · 并列原则核对](条文补录1401.lean#L507) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1273) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L403) · [第 39 条 · 义务](行为规范001.lean#L823) · [第 40 条 · 制度建立和完善分项核对](条文补录7201.lean#L221) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L415) · [42](江苏省哲学社会科学促进条例.lean#L11) · [第 43 条 · 制度建设动作核对](条文补录7201.lean#L236) · [44](江苏省哲学社会科学促进条例.lean#L33) · [第 45 条 · 条件许可行为](条文补录901.lean#L948) · [第 46 条 · 施行日](条文补录14202.lean#L760) |
| [江苏省固体废物污染环境防治条例](原文/江苏省固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7) | 84 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L385) · [第 3 条 · 并列原则核对](条文补录1401.lean#L520) · [第 4 条 · 县级以上职责](条文补录701.lean#L885) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L299) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L1160) · [7](江苏省固体废物污染环境防治条例.lean#L11) · [第 8 条 · 义务](行为规范004.lean#L949) · [第 9 条 · 义务](行为规范004.lean#L953) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L351) · [第 11 条 · 县级以上职责](条文补录701.lean#L898) · [12](江苏省固体废物污染环境防治条例.lean#L28) · [第 13 条 · 条件义务](条文补录401.lean#L925) · [第 14 条 · 两项禁止](条文补录601.lean#L1171) · [第 15 条 · 如实提供](条文补录1201.lean#L923) · [第 16 条 · 义务](行为规范004.lean#L957) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 18 条 · 义务](行为规范004.lean#L961) · [第 19 条 · 阶段义务](条文补录501.lean#L366) · [第 20 条 · 义务](行为规范004.lean#L965) · [第 21 条 · 督促职责核对](条文补录2801.lean#L416) · [第 22 条 · 条件许可行为](条文补录901.lean#L961) · [第 23 条 · 规定要求核对](条文补录1401.lean#L533) · [第 24 条 · 并列义务](条文补录401.lean#L938) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1174) · [第 26 条 · 县级以上职责](条文补录701.lean#L911) · [第 27 条 · 义务](行为规范004.lean#L969) · [第 28 条 · 义务](行为规范004.lean#L973) · [第 29 条 · 义务](行为规范004.lean#L977) · [第 30 条 · 明列事项的承办核对](条文补录10601.lean#L233) · [第 31 条 · 明示办理依据和办理记录](条文补录10901.lean#L284) · [第 32 条 · 分句条件义务](条文补录601.lean#L1184) · [第 33 条 · 义务](行为规范004.lean#L981) · [第 34 条 · 义务](行为规范004.lean#L985) · [第 35 条 · 义务](行为规范004.lean#L989) · [第 36 条 · 指定主体共同办理的核对](条文补录13901.lean#L316) · [第 37 条 · 义务](行为规范004.lean#L993) · [第 38 条 · 义务](行为规范004.lean#L997) · [第 39 条 · 职责分工事项](条文补录801.lean#L521) · [第 40 条 · 义务](行为规范004.lean#L1001) · [第 41 条 · 义务](行为规范004.lean#L1005) · [第 42 条 · 及时办理](条文补录1201.lean#L936) · [第 43 条 · 禁止](行为规范004.lean#L1009) · [第 44 条 · 县级以上职责](条文补录701.lean#L924) · [第 45 条 · 并列义务](条文补录401.lean#L951) · [第 46 条 · 义务](行为规范004.lean#L1013) · [第 47 条 · 条件义务](条文补录401.lean#L964) · [第 48 条 · 义务](行为规范004.lean#L1017) · [第 49 条 · 义务](行为规范004.lean#L1021) · [第 50 条 · 鼓励事项](条文补录1501.lean#L1188) · [第 51 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 52 条 · 义务](行为规范004.lean#L1025) · [第 53 条 · 县级以上职责](条文补录701.lean#L937) · [第 54 条 · 并列三项任务](条文补录1101.lean#L754) · [第 55 条 · 并列两项任务](条文补录1101.lean#L767) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 57 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 59 条 · 义务](行为规范004.lean#L1029) · [第 60 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 61 条 · 条件义务](条文补录401.lean#L977) · [第 62 条 · 组织活动](条文补录1701.lean#L337) · [第 63 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 64 条 · 条件禁止](条文补录401.lean#L990) · [第 65 条 · 义务](行为规范004.lean#L1033) · [第 66 条 · 义务](行为规范004.lean#L1037) · [第 67 条 · 依指定依据办理](条文补录1201.lean#L949) · [第 68 条 · 依指定依据办理](条文补录1201.lean#L962) · [第 69 条 · 义务](行为规范004.lean#L1041) · [第 70 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 71 条 · 条件义务](条文补录401.lean#L1003) · [第 72 条 · 条件下的两项义务](条文补录601.lean#L1197) · [第 73 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 74 条 · 条件义务](条文补录401.lean#L1016) · [第 75 条 · 义务](行为规范004.lean#L1045) · [第 76 条 · 义务](行为规范004.lean#L1049) · [第 77 条 · 义务](行为规范004.lean#L1053) · [第 78 条 · 义务](行为规范004.lean#L1057) · [第 79 条 · 法律法规转致](条文补录1001.lean#L923) · [第 80 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 81 条 · 倍数罚款](条文补录101.lean#L1019) · [第 82 条 · 罚款区间](条文补录001.lean#L2071) · [第 83 条 · 罚款区间](数值规则.lean#L629) · [第 84 条 · 施行日](条文补录14202.lean#L774) |
| [江苏省国防教育条例](原文/江苏省国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce) | 37 | [第 6 条 · 分项义务](条文补录301.lean#L1332) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 9 条 · 义务](行为规范004.lean#L1064) · [第 11 条 · 村居委员会职责](条文补录701.lean#L950) · [第 12 条 · 并列两项任务](条文补录1101.lean#L780) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 14 条 · 义务](行为规范004.lean#L1068) · [15](江苏省国防教育条例.lean#L11) · [第 19 条 · 义务](行为规范004.lean#L1072) · [第 24 条 · 义务](行为规范004.lean#L1076) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1202) · [第 26 条 · 义务](行为规范004.lean#L1080) · [第 29 条 · 义务](行为规范004.lean#L1084) · [第 31 条 · 分句条件义务](条文补录601.lean#L1210) · [32](江苏省国防教育条例.lean#L34) · [第 36 条 · 任一情形](条文补录001.lean#L2084) |
| [江苏省土地管理条例](原文/江苏省土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L87) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L47) · [第 4 条 · 义务](行为规范004.lean#L1091) · [第 5 条 · 直接负责事项](条文补录801.lean#L536) · [第 6 条 · 义务与禁止](条文补录601.lean#L1223) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L567) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L364) · [第 12 条 · 明确事项核对](条文补录3001.lean#L103) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L250) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1315) · [第 15 条 · 义务和禁令分句分别核对](条文补录10301.lean#L76) · [第 16 条 · 义务](行为规范004.lean#L1095) · [第 17 条 · 义务](行为规范004.lean#L1099) · [第 18 条 · 义务](行为规范004.lean#L1103) · [第 19 条 · 义务](行为规范004.lean#L1107) · [第 20 条 · 县级以上职责](条文补录701.lean#L963) · [第 21 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L42) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L1236) · [第 23 条 · 明确转引的办理依据及事项](条文补录21601.lean#L42) · [第 24 条 · 义务](行为规范004.lean#L1111) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L284) · [第 27 条 · 分句条件义务](条文补录601.lean#L1249) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 29 条 · 可选申请及提议](条文补录3101.lean#L656) · [第 30 条 · 两类引用要求核对](条文补录5201.lean#L582) · [第 31 条 · 办理程度核对](条文补录2501.lean#L377) · [第 32 条 · 分句条件义务](条文补录601.lean#L1262) · [第 33 条 · 主体许可行为](条文补录901.lean#L974) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 35 条 · 数量下限](条文补录101.lean#L1033) · [第 36 条 · 条件义务](条文补录401.lean#L1029) · [第 37 条 · 数量下限](条文补录101.lean#L1045) · [第 38 条 · 条件义务](条文补录401.lean#L1042) · [第 39 条 · 可选行为记录](条文补录9901.lean#L639) · [第 40 条 · 数量下限](条文补录101.lean#L1060) · [第 41 条 · 县级以上职责](条文补录701.lean#L976) · [42](江苏省土地管理条例.lean#L11) · [第 43 条 · 分句条件义务](条文补录601.lean#L1275) · [第 44 条 · 分句条件义务](条文补录601.lean#L1288) · [第 45 条 · 工作日数余量](条文补录001.lean#L2102) · [第 46 条 · 期限余量](数值规则.lean#L642) · [第 47 条 · 参照依据与可比性记录](条文补录13501.lean#L58) · [第 48 条 · 条件义务](条文补录401.lean#L1055) · [第 49 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L402) · [第 50 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 51 条 · 及时办理](条文补录1201.lean#L975) · [第 52 条 · 主体许可行为](条文补录901.lean#L987) · [第 53 条 · 明列依据与办理记录核对](条文补录7401.lean#L281) · [第 54 条 · 条件履责分支核对](条文补录3701.lean#L446) · [第 55 条 · 分句条件义务](条文补录601.lean#L1301) · [第 56 条 · 并列行为核对](条文补录2301.lean#L292) · [第 57 条 · 选择分支的明文例外](条文补录11501.lean#L30) · [58](江苏省土地管理条例.lean#L30) · [第 59 条 · 条件义务](条文补录401.lean#L1068) · [第 60 条 · 规划方案核对](条文补录1401.lean#L546) · [第 61 条 · 并列义务](条文补录401.lean#L1081) · [第 62 条 · 规划方案核对](条文补录1401.lean#L559) · [第 63 条 · 可选组织及规划](条文补录3101.lean#L670) · [第 64 条 · 数量上限](条文补录101.lean#L1072) · [第 65 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 66 条 · 组织活动](条文补录1701.lean#L350) · [第 67 条 · 组织活动](条文补录1701.lean#L363) · [第 68 条 · 组织活动](条文补录1701.lean#L376) · [第 69 条 · 事项与原文指定办理方](条文补录18801.lean#L215) · [第 70 条 · 报告报送要求](条文补录2401.lean#L180) · [第 71 条 · 义务](行为规范004.lean#L1115) · [第 72 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 73 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L102) · [第 74 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 75 条 · 责令事项及前提核对](条文补录13701.lean#L191) · [第 76 条 · 事项与原文指定办理方](条文补录18801.lean#L232) · [第 77 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L245) · [第 78 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 79 条 · 追责前提及认定核对](条文补录13701.lean#L209) · [第 80 条 · 法律行政法规转致](条文补录1001.lean#L949) · [第 81 条 · 完整前件与适用依据分支](条文补录13201.lean#L147) · [第 82 条 · 施行日](条文补录14202.lean#L788) |
| [江苏省土壤污染防治条例](原文/江苏省土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地域和事项](条文补录301.lean#L1353) · [第 3 条 · 原则适用核对](条文补录3801.lean#L110) · [第 4 条 · 明示途径核对](条文补录2701.lean#L285) · [第 5 条 · 并列两项任务](条文补录1101.lean#L793) · [第 6 条 · 职责分工事项](条文补录801.lean#L551) · [第 7 条 · 义务](行为规范005.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1329) · [第 10 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [第 11 条 · 义务](行为规范005.lean#L16) · [第 12 条 · 义务](行为规范005.lean#L20) · [第 13 条 · 加强工作](条文补录1701.lean#L389) · [第 14 条 · 层级权限核对](条文补录4701.lean#L103) · [第 15 条 · 义务](行为规范005.lean#L24) · [第 16 条 · 义务](行为规范005.lean#L28) · [第 17 条 · 阶段义务](条文补录501.lean#L379) · [第 18 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L113) · [第 19 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L51) · [第 20 条 · 义务](行为规范005.lean#L32) · [第 21 条 · 义务](行为规范005.lean#L36) · [第 22 条 · 义务](行为规范005.lean#L40) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L65) · [第 24 条 · 并列两项任务](条文补录1101.lean#L806) · [第 25 条 · 会同职责核对](条文补录2801.lean#L429) · [第 26 条 · 并列义务](条文补录401.lean#L1094) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1216) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 29 条 · 义务](行为规范005.lean#L44) · [第 30 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L390) · [第 32 条 · 并列行为核对](条文补录2301.lean#L306) · [第 33 条 · 主体许可行为](条文补录901.lean#L1000) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L988) · [第 35 条 · 编制文件](条文补录1601.lean#L467) · [第 36 条 · 登记备案要求](条文补录2401.lean#L193) · [第 37 条 · 单类引用要求核对](条文补录5201.lean#L597) · [第 38 条 · 义务](行为规范005.lean#L48) · [第 39 条 · 条件禁止](条文补录401.lean#L1107) · [第 40 条 · 义务](行为规范005.lean#L52) · [第 41 条 · 义务与禁止](条文补录601.lean#L1314) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L1230) · [第 43 条 · 标准规范核对](条文补录1401.lean#L572) · [第 44 条 · 行动与明示依据核对](条文补录2501.lean#L403) · [第 45 条 · 并列行为核对](条文补录2301.lean#L320) · [第 46 条 · 义务](行为规范005.lean#L56) · [47](江苏省土壤污染防治条例.lean#L11) · [第 48 条 · 及时办理](条文补录1201.lean#L1001) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 50 条 · 条件义务](条文补录401.lean#L1120) · [第 51 条 · 条件履责分支核对](条文补录3701.lean#L460) · [第 52 条 · 义务](行为规范005.lean#L60) · [第 53 条 · 并列行为核对](条文补录2301.lean#L334) · [第 54 条 · 条件义务](条文补录401.lean#L1133) · [第 55 条 · 义务](行为规范005.lean#L64) · [56](江苏省土壤污染防治条例.lean#L30) · [第 57 条 · 阶段禁止](条文补录501.lean#L392) · [第 58 条 · 及时办理](条文补录1201.lean#L1014) · [第 59 条 · 义务](行为规范005.lean#L68) · [第 60 条 · 义务](行为规范005.lean#L72) · [第 61 条 · 义务](行为规范005.lean#L76) · [第 62 条 · 列举情形之一](条文补录301.lean#L1369) · [第 63 条 · 义务](行为规范005.lean#L80) · [第 64 条 · 义务](行为规范005.lean#L84) · [第 65 条 · 可选行为及其限定核对](条文补录7601.lean#L492) · [第 66 条 · 义务](行为规范005.lean#L88) · [第 67 条 · 义务](行为规范005.lean#L92) · [第 68 条 · 义务](行为规范005.lean#L96) · [第 69 条 · 数量下限](条文补录101.lean#L1085) · [第 70 条 · 条件义务](条文补录401.lean#L1146) · [第 71 条 · 主体权利行使](条文补录901.lean#L1013) · [第 72 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 73 条 · 处分对象及认定核对](条文补录13701.lean#L227) · [第 74 条 · 罚款区间](条文补录001.lean#L2117) · [第 75 条 · 罚款区间](数值规则.lean#L655) · [第 76 条 · 单类引用要求核对](条文补录5201.lean#L612) · [第 77 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 78 条 · 施行日](条文补录14202.lean#L802) |
| [江苏省地下水管理条例](原文/江苏省地下水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 地域和事项](条文补录301.lean#L1390) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L480) · [第 5 条 · 直接负责事项](条文补录801.lean#L566) · [第 6 条 · 义务](行为规范005.lean#L103) · [第 7 条 · 义务](行为规范005.lean#L107) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L1244) · [第 9 条 · 义务](行为规范005.lean#L111) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L772) · [第 11 条 · 适应关系核对](条文补录2701.lean#L298) · [第 12 条 · 义务](行为规范005.lean#L115) · [第 13 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [14](江苏省地下水管理条例.lean#L11) · [第 15 条 · 义务](行为规范005.lean#L119) · [第 16 条 · 义务事项明示除外核对](条文补录8601.lean#L83) · [第 17 条 · 义务](行为规范005.lean#L123) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1327) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L627) · [第 20 条 · 义务与禁止](条文补录601.lean#L1340) · [第 21 条 · 分句条件义务](条文补录601.lean#L1353) · [第 22 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [第 23 条 · 期限余量](数值规则.lean#L668) · [第 24 条 · 义务](行为规范005.lean#L127) · [第 25 条 · 义务](行为规范005.lean#L131) · [第 26 条 · 义务](行为规范005.lean#L135) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L416) · [第 28 条 · 日数余量](条文补录001.lean#L2131) · [29](江苏省地下水管理条例.lean#L31) · [第 30 条 · 义务限定核对·行为方式](条文补录10001.lean#L222) · [第 31 条 · 义务](行为规范005.lean#L139) · [第 32 条 · 义务](行为规范005.lean#L143) · [第 33 条 · 会同办理](条文补录1201.lean#L1027) · [第 34 条 · 义务](行为规范005.lean#L147) · [第 35 条 · 义务](行为规范005.lean#L151) · [第 36 条 · 单独分句中的履行义务](条文补录16401.lean#L245) · [第 37 条 · 义务](行为规范005.lean#L155) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L1366) · [第 39 条 · 明示途径核对](条文补录2701.lean#L311) · [第 40 条 · 县级以上职责](条文补录701.lean#L989) · [第 41 条 · 行动与明示依据核对](条文补录2501.lean#L429) · [第 42 条 · 义务](行为规范005.lean#L159) · [第 43 条 · 禁止](行为规范005.lean#L163) · [第 44 条 · 义务](行为规范005.lean#L167) · [第 45 条 · 义务](行为规范005.lean#L171) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L1379) · [第 47 条 · 制度建设动作核对](条文补录7201.lean#L251) · [第 48 条 · 及时办理](条文补录1201.lean#L1040) · [第 49 条 · 层级履行核对](条文补录4701.lean#L118) · [第 50 条 · 义务](行为规范005.lean#L175) · [第 51 条 · 法律法规转致](条文补录1001.lean#L975) · [第 52 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 53 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 54 条 · 施行日](条文补录14202.lean#L816) |
| [江苏省地名管理条例](原文/江苏省地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a51fb7de21b58) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 地域和事项](条文补录301.lean#L1406) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L505) · [第 4 条 · 批准或同意等前提](条文补录501.lean#L405) · [第 5 条 · 加强工作](条文补录1701.lean#L402) · [第 6 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L28) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L1392) · [第 8 条 · 规定要求核对](条文补录1401.lean#L585) · [第 9 条 · 条件义务](条文补录401.lean#L1159) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 11 条 · 分项义务](条文补录301.lean#L1422) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L1405) · [第 13 条 · 日数余量](条文补录001.lean#L2146) · [第 14 条 · 条件义务](条文补录401.lean#L1172) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L572) · [16](江苏省地名管理条例.lean#L11) · [第 17 条 · 义务](行为规范005.lean#L182) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L301) · [19](江苏省地名管理条例.lean#L34) · [第 20 条 · 规定要求核对](条文补录1401.lean#L598) · [第 21 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 22 条 · 及时办理](条文补录1201.lean#L1053) · [第 23 条 · 期限余量](数值规则.lean#L682) · [第 24 条 · 禁止行为](条文补录001.lean#L2160) · [第 25 条 · 日数余量](条文补录001.lean#L2177) · [第 26 条 · 义务](行为规范005.lean#L186) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L1258) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1343) · [第 29 条 · 义务](行为规范005.lean#L190) · [第 30 条 · 义务](行为规范005.lean#L194) · [第 31 条 · 条件义务](条文补录401.lean#L1185) · [第 32 条 · 义务](行为规范005.lean#L198) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1357) · [第 34 条 · 义务](行为规范005.lean#L202) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L493) · [第 36 条 · 法律法规转致](条文补录1001.lean#L988) · [第 37 条 · 罚款区间](条文补录001.lean#L2191) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1001) · [第 39 条 · 施行日](条文补录001.lean#L2205) |
| [江苏省地方志工作条例](原文/江苏省地方志工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 地域和事项](条文补录301.lean#L1442) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L136) · [第 4 条 · 并列两项任务](条文补录1101.lean#L819) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 7 条 · 及时办理](条文补录1201.lean#L1066) · [第 8 条 · 义务](行为规范005.lean#L209) · [第 9 条 · 普遍禁止](条文补录701.lean#L1002) · [第 10 条 · 并列行为核对](条文补录2301.lean#L348) · [第 11 条 · 义务](行为规范005.lean#L213) · [第 12 条 · 义务](行为规范005.lean#L217) · [第 13 条 · 可选事项明示除外核对](条文补录8601.lean#L101) · [第 14 条 · 义务与禁止](条文补录601.lean#L1418) · [第 15 条 · 公示公开要求](条文补录2401.lean#L206) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [17](江苏省地方志工作条例.lean#L11) · [第 18 条 · 义务](行为规范005.lean#L221) · [第 19 条 · 鼓励事项](条文补录1501.lean#L1272) · [第 20 条 · 义务](行为规范005.lean#L225) · [第 21 条 · 并列行为核对](条文补录2301.lean#L362) · [第 22 条 · 义务](行为规范005.lean#L229) · [第 23 条 · 义务](行为规范005.lean#L233) · [第 24 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L132) · [第 25 条 · 限期指令核对](条文补录2601.lean#L40) · [第 26 条 · 任一情形](条文补录001.lean#L2218) · [第 27 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [第 28 条 · 责令改正事项核对](条文补录8901.lean#L41) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 30 条 · 可选决策程序](条文补录3101.lean#L684) · [31](江苏省地方志工作条例.lean#L28) · [第 32 条 · 施行日](条文补录14202.lean#L830) |
| [江苏省地方金融条例](原文/江苏省地方金融条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd) | 65 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L101) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L191) · [第 3 条 · 并列原则核对](条文补录1401.lean#L611) · [第 4 条 · 义务](行为规范005.lean#L240) · [第 5 条 · 职责分工事项](条文补录801.lean#L581) · [第 6 条 · 义务](行为规范005.lean#L244) · [第 7 条 · 义务](行为规范005.lean#L248) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L642) · [第 9 条 · 义务](行为规范005.lean#L252) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L791) · [第 11 条 · 批准或同意等前提](条文补录501.lean#L418) · [12](江苏省地方金融条例.lean#L11) · [13](江苏省地方金融条例.lean#L41) · [第 14 条 · 义务](行为规范005.lean#L256) · [第 15 条 · 义务](行为规范005.lean#L260) · [第 16 条 · 阶段禁止](条文补录501.lean#L431) · [第 17 条 · 先义务后禁止分句核对](条文补录4901.lean#L80) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L522) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L539) · [第 20 条 · 逐项禁令核对](条文补录4301.lean#L268) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L1431) · [第 22 条 · 义务](行为规范005.lean#L264) · [第 23 条 · 义务](行为规范005.lean#L268) · [第 24 条 · 义务](行为规范005.lean#L272) · [第 25 条 · 义务](行为规范005.lean#L276) · [第 26 条 · 数量下限](条文补录101.lean#L1096) · [第 27 条 · 与字限定与同案行为核对](条文补录8101.lean#L161) · [第 28 条 · 义务](行为规范005.lean#L280) · [第 29 条 · 指定主体实际经办的核对](条文补录13901.lean#L333) · [第 30 条 · 条件许可行为](条文补录901.lean#L1026) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L1444) · [第 32 条 · 条件义务](条文补录401.lean#L1198) · [第 33 条 · 义务](行为规范005.lean#L284) · [第 34 条 · 义务](行为规范005.lean#L288) · [第 35 条 · 另有规定转致核对](条文补录3301.lean#L110) · [第 36 条 · 可选行为记录](条文补录9901.lean#L658) · [第 37 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 38 条 · 普遍禁止](条文补录701.lean#L1015) · [第 39 条 · 县级以上职责](条文补录701.lean#L1028) · [第 40 条 · 分句条件义务](条文补录601.lean#L1457) · [第 41 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L152) · [第 42 条 · 立即办理](条文补录1201.lean#L1079) · [第 43 条 · 禁止](行为规范005.lean#L292) · [第 44 条 · 禁止](行为规范005.lean#L296) · [第 45 条 · 逐项履行核对](条文补录4301.lean#L284) · [第 46 条 · 分句条件义务](条文补录601.lean#L1470) · [第 47 条 · 阶段义务](条文补录501.lean#L444) · [第 48 条 · 义务](行为规范005.lean#L300) · [第 49 条 · 义务](行为规范005.lean#L304) · [第 50 条 · 并列行为核对](条文补录2301.lean#L376) · [第 51 条 · 义务](行为规范005.lean#L308) · [第 52 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 53 条 · 义务](行为规范005.lean#L312) · [第 54 条 · 鼓励事项](条文补录1501.lean#L1286) · [第 55 条 · 义务](行为规范005.lean#L316) · [第 56 条 · 支持事项](条文补录1501.lean#L1300) · [第 57 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L696) · [第 58 条 · 罚款区间](条文补录001.lean#L2234) · [第 59 条 · 罚款区间](条文补录001.lean#L2253) · [第 60 条 · 罚款区间](条文补录001.lean#L2266) · [第 61 条 · 罚款区间](数值规则.lean#L695) · [第 62 条 · 另有规定例外核对](条文补录8001.lean#L206) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 64 条 · 可选行为记录](条文补录9901.lean#L677) · [第 65 条 · 施行日](条文补录14202.lean#L844) |
| [江苏省地质环境保护条例](原文/江苏省地质环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 地域和事项](条文补录301.lean#L1458) · [第 3 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L236) · [第 5 条 · 义务](行为规范005.lean#L323) · [第 6 条 · 直接负责事项](条文补录801.lean#L596) · [第 7 条 · 义务](行为规范005.lean#L327) · [第 8 条 · 义务](行为规范005.lean#L331) · [9](江苏省地质环境保护条例.lean#L11) · [第 10 条 · 符合要求核对](条文补录3801.lean#L138) · [第 11 条 · 普遍禁止](条文补录701.lean#L1041) · [第 12 条 · 义务](行为规范005.lean#L335) · [第 13 条 · 直接负责事项](条文补录801.lean#L611) · [第 14 条 · 阶段义务](条文补录501.lean#L457) · [第 15 条 · 义务](行为规范005.lean#L339) · [第 16 条 · 义务](行为规范005.lean#L343) · [第 17 条 · 县级以上职责](条文补录701.lean#L1054) · [第 18 条 · 立即办理](条文补录1201.lean#L1092) · [第 19 条 · 县级以上职责](条文补录701.lean#L1067) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 22 条 · 条件义务](条文补录401.lean#L1211) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 24 条 · 前件和对应事项之事前办理](条文补录19501.lean#L476) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L556) · [26](江苏省地质环境保护条例.lean#L36) · [第 27 条 · 立即办理](条文补录1201.lean#L1105) · [第 28 条 · 规定要求核对](条文补录1401.lean#L624) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 30 条 · 报批后两项程序核对](条文补录4501.lean#L38) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L83) · [第 32 条 · 会同分工核对](条文补录4401.lean#L124) · [第 33 条 · 前件合读与履行义务](条文补录15302.lean#L101) · [第 34 条 · 阶段义务](条文补录501.lean#L470) · [第 35 条 · 明示途径核对](条文补录2701.lean#L324) · [第 36 条 · 普遍禁止](条文补录701.lean#L1080) · [第 37 条 · 事后履责分支核对](条文补录3701.lean#L474) · [第 38 条 · 指定主体实际经办的核对](条文补录13901.lean#L350) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L82) · [第 40 条 · 罚款区间](条文补录001.lean#L2279) · [第 41 条 · 罚款区间](数值规则.lean#L708) · [第 42 条 · 罚款区间](条文补录001.lean#L2292) · [第 43 条 · 任一情形](条文补录001.lean#L2305) · [第 44 条 · 罚款区间](条文补录001.lean#L2321) · [第 45 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 46 条 · 施行日](条文补录14202.lean#L858) |
| [江苏省城乡供水管理条例](原文/江苏省城乡供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 地域和事项](条文补录301.lean#L1474) · [第 3 条 · 推进职责核对](条文补录2801.lean#L442) · [第 4 条 · 义务](行为规范005.lean#L350) · [第 5 条 · 职责分工事项](条文补录801.lean#L626) · [第 6 条 · 义务](行为规范005.lean#L354) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L455) · [第 8 条 · 义务](行为规范005.lean#L358) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L337) · [10](江苏省城乡供水管理条例.lean#L11) · [第 11 条 · 符合要求核对](条文补录3801.lean#L152) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 13 条 · 并列行为核对](条文补录2301.lean#L390) · [第 14 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L296) · [第 16 条 · 条件义务](条文补录401.lean#L1224) · [第 17 条 · 标准规范核对](条文补录1401.lean#L637) · [第 18 条 · 条件义务](条文补录401.lean#L1237) · [第 19 条 · 县级以上职责](条文补录701.lean#L1093) · [第 20 条 · 义务](行为规范005.lean#L362) · [第 21 条 · 并列两项任务](条文补录1101.lean#L832) · [第 22 条 · 义务](行为规范005.lean#L366) · [第 24 条 · 义务](行为规范005.lean#L370) · [第 25 条 · 义务](行为规范005.lean#L374) · [第 26 条 · 义务](行为规范005.lean#L378) · [第 27 条 · 义务](行为规范005.lean#L382) · [第 28 条 · 首项核对明列禁止](条文补录17501.lean#L96) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 31 条 · 义务](行为规范005.lean#L386) · [第 32 条 · 义务](行为规范005.lean#L390) · [第 33 条 · 义务](行为规范005.lean#L394) · [第 34 条 · 义务](行为规范005.lean#L398) · [第 35 条 · 义务](行为规范005.lean#L402) · [第 36 条 · 义务](行为规范005.lean#L406) · [第 37 条 · 义务](行为规范005.lean#L410) · [第 38 条 · 并列原则核对](条文补录1401.lean#L650) · [第 39 条 · 义务](行为规范005.lean#L414) · [第 40 条 · 义务](行为规范005.lean#L418) · [第 41 条 · 日数余量](条文补录001.lean#L2334) · [第 42 条 · 擅自行为限制](条文补录1301.lean#L676) · [第 43 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L573) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 45 条 · 两项义务分句核对](条文补录4901.lean#L97) · [46](江苏省城乡供水管理条例.lean#L27) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 48 条 · 行动优先性核对](条文补录2501.lean#L442) · [第 49 条 · 法律行政法规转致](条文补录1001.lean#L1040) · [第 50 条 · 罚款区间](数值规则.lean#L721) · [第 51 条 · 罚款区间](条文补录001.lean#L2347) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L1053) · [第 53 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 54 条 · 施行日](条文补录14202.lean#L872) |
| [江苏省城乡规划条例](原文/江苏省城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [第 2 条 · 地域和事项](条文补录301.lean#L1490) · [第 3 条 · 义务](行为规范005.lean#L425) · [第 4 条 · 职责分工事项](条文补录801.lean#L641) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 6 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L284) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L311) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L715) · [第 9 条 · 分项义务](条文补录301.lean#L1508) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 11 条 · 阶段义务](条文补录501.lean#L483) · [第 12 条 · 阶段义务](条文补录501.lean#L496) · [第 13 条 · 分句条件义务](条文补录601.lean#L1483) · [第 14 条 · 主体许可行为](条文补录901.lean#L1039) · [第 15 条 · 阶段义务](条文补录501.lean#L509) · [第 16 条 · 编制文件](条文补录1601.lean#L506) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 18 条 · 分句条件义务](条文补录601.lean#L1496) · [第 19 条 · 阶段义务](条文补录501.lean#L522) · [第 20 条 · 数量下限](条文补录101.lean#L1115) · [第 21 条 · 并列义务](条文补录401.lean#L1250) · [第 22 条 · 列举情形之一](条文补录301.lean#L1531) · [第 23 条 · 可选决策程序](条文补录3101.lean#L698) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1314) · [第 25 条 · 普遍禁止](条文补录701.lean#L1106) · [第 26 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L119) · [第 29 条 · 前件和对应事项之事实前提](条文补录19501.lean#L494) · [第 30 条 · 两项禁止](条文补录601.lean#L1509) · [第 31 条 · 分项义务](条文补录301.lean#L1553) · [32](江苏省城乡规划条例.lean#L11) · [第 33 条 · 数量下限](条文补录101.lean#L1128) · [第 34 条 · 条件义务](条文补录401.lean#L1263) · [第 35 条 · 分句条件禁止](条文补录601.lean#L1522) · [第 36 条 · 条件禁止](条文补录401.lean#L1276) · [第 37 条 · 数量上限](条文补录101.lean#L1144) · [第 38 条 · 分句条件义务](条文补录601.lean#L1535) · [第 39 条 · 分项义务](条文补录301.lean#L1574) · [第 40 条 · 数量下限](条文补录101.lean#L1157) · [第 41 条 · 条件义务](条文补录401.lean#L1289) · [第 42 条 · 按明文援引核对办理](条文补录9401.lean#L373) · [第 43 条 · 期限余量](数值规则.lean#L736) · [第 44 条 · 工作日数余量](条文补录001.lean#L2366) · [第 45 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L172) · [第 46 条 · 禁止行为与对象同案核对](条文补录7601.lean#L524) · [第 47 条 · 数量上限](条文补录101.lean#L1173) · [第 48 条 · 条件禁止](条文补录401.lean#L1302) · [第 49 条 · 前件合读与履行义务](条文补录15302.lean#L137) · [第 50 条 · 条件义务](条文补录401.lean#L1315) · [第 51 条 · 加强工作](条文补录1701.lean#L415) · [第 52 条 · 义务](行为规范005.lean#L429) · [第 53 条 · 首项明确行为的行使权利](条文补录18401.lean#L232) · [54](江苏省城乡规划条例.lean#L37) · [第 55 条 · 及时办理](条文补录1201.lean#L1118) · [第 56 条 · 条件义务](条文补录401.lean#L1328) · [第 57 条 · 列举情形择一核对](条文补录4201.lean#L193) · [第 58 条 · 列举行为择一核对](条文补录4201.lean#L207) · [第 59 条 · 列举情形择一核对](条文补录4201.lean#L221) · [第 60 条 · 列举行为择一核对](条文补录4201.lean#L235) · [第 61 条 · 倍数罚款](条文补录101.lean#L1185) · [第 62 条 · 责令停止事项核对](条文补录14809.lean#L11) · [第 63 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 64 条 · 罚款区间](条文补录001.lean#L2379) · [第 65 条 · 施行日](条文补录14202.lean#L886) |
| [江苏省城市市容和环境卫生管理条例](原文/江苏省城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [2](江苏省城市市容和环境卫生管理条例.lean#L11) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L192) · [第 4 条 · 义务](行为规范005.lean#L436) · [第 5 条 · 职责分工事项](条文补录801.lean#L656) · [第 6 条 · 普遍义务](条文补录701.lean#L1119) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L266) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L318) · [9](江苏省城市市容和环境卫生管理条例.lean#L28) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L249) · [第 11 条 · 标准规范核对](条文补录1401.lean#L663) · [第 12 条 · 分项义务](条文补录301.lean#L1596) · [第 13 条 · 条件义务](条文补录401.lean#L1341) · [第 14 条 · 分项义务](条文补录301.lean#L1616) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1328) · [第 16 条 · 分句条件义务](条文补录601.lean#L1548) · [第 17 条 · 立即办理](条文补录1201.lean#L1131) · [第 18 条 · 禁止](行为规范005.lean#L440) · [第 19 条 · 两项禁止](条文补录601.lean#L1561) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L326) · [第 21 条 · 条件义务](条文补录401.lean#L1354) · [第 22 条 · 鼓励事项](条文补录1501.lean#L1342) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L612) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L1574) · [第 25 条 · 禁止](行为规范005.lean#L444) · [第 26 条 · 并列原则核对](条文补录1401.lean#L676) · [第 27 条 · 并列两项任务](条文补录1101.lean#L845) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L632) · [第 29 条 · 义务](行为规范005.lean#L448) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L488) · [第 31 条 · 及时办理](条文补录1201.lean#L1144) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L502) · [第 33 条 · 义务](行为规范005.lean#L452) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 35 条 · 禁止事项明示除外核对](条文补录8601.lean#L119) · [第 36 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L60) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1356) · [第 38 条 · 并列义务](条文补录401.lean#L1367) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L1157) · [第 40 条 · 规定要求核对](条文补录1401.lean#L689) · [第 41 条 · 条件义务](条文补录401.lean#L1380) · [第 42 条 · 义务与禁止](条文补录601.lean#L1587) · [第 43 条 · 及时办理](条文补录1201.lean#L1170) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L590) · [第 45 条 · 分项义务](条文补录301.lean#L1636) · [第 46 条 · 鼓励事项](条文补录1501.lean#L1370) · [第 47 条 · 义务](行为规范005.lean#L456) · [第 48 条 · 村居委员会职责](条文补录701.lean#L1132) · [第 49 条 · 加强工作](条文补录1701.lean#L428) · [第 50 条 · 义务](行为规范005.lean#L460) · [第 51 条 · 明列依据与办理记录核对](条文补录7401.lean#L341) · [第 52 条 · 义务](行为规范005.lean#L464) · [第 53 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L303) · [第 54 条 · 义务](行为规范005.lean#L468) · [第 55 条 · 并列五项任务](条文补录1101.lean#L858) · [第 56 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 57 条 · 加强工作力度核对](条文补录2801.lean#L468) · [第 58 条 · 分项禁止](条文补录301.lean#L1661) · [第 59 条 · 义务](行为规范005.lean#L472) · [第 60 条 · 义务](行为规范005.lean#L476) · [第 61 条 · 法律行政法规转致](条文补录1001.lean#L1066) · [第 62 条 · 罚款区间](数值规则.lean#L750) · [第 63 条 · 罚款区间](条文补录001.lean#L2392) · [第 64 条 · 罚款区间](条文补录001.lean#L2416) · [第 65 条 · 罚款区间](条文补录001.lean#L2436) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L1079) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L1092) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L1105) · [第 69 条 · 两类引用要求核对](条文补录5201.lean#L657) · [第 70 条 · 前件合读与选择办理](条文补录15302.lean#L155) · [第 71 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 72 条 · 施行日](条文补录14202.lean#L900) |
| [江苏省城市房地产交易管理条例](原文/江苏省城市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d13b783256f0) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L210) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 3 条 · 符合要求核对](条文补录3801.lean#L180) · [第 4 条 · 并列原则核对](条文补录1401.lean#L702) · [第 5 条 · 职责分工事项](条文补录801.lean#L671) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 7 条 · 主体权利行使](条文补录901.lean#L1052) · [第 8 条 · 义务](行为规范005.lean#L483) · [第 9 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 10 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L92) · [第 11 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L120) · [第 12 条 · 分项义务](条文补录301.lean#L1683) · [第 13 条 · 日数余量](条文补录001.lean#L2454) · [第 14 条 · 日数余量](条文补录001.lean#L2474) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L672) · [第 16 条 · 登记备案要求](条文补录2401.lean#L219) · [第 17 条 · 释义的正向归入](条文补录21201.lean#L100) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1600) · [第 19 条 · 一致关系核对](条文补录2701.lean#L350) · [20](江苏省城市房地产交易管理条例.lean#L11) · [第 21 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L607) · [第 22 条 · 工作日数余量](条文补录001.lean#L2488) · [第 23 条 · 另有规定例外核对](条文补录8001.lean#L221) · [第 24 条 · 分项义务](条文补录301.lean#L1707) · [第 25 条 · 将字限定与同案行为核对](条文补录8101.lean#L176) · [第 26 条 · 办理事项与权限核对](条文补录9801.lean#L138) · [第 27 条 · 日数余量](条文补录001.lean#L2504) · [第 28 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 29 条 · 任一情形](条文补录001.lean#L2517) · [第 30 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [31](江苏省城市房地产交易管理条例.lean#L45) · [第 32 条 · 日数余量](条文补录001.lean#L2536) · [第 33 条 · 另有约定援引核对](条文补录8001.lean#L236) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L190) · [第 35 条 · 期限余量](数值规则.lean#L763) · [第 36 条 · 禁止行为](条文补录001.lean#L2549) · [第 37 条 · 条件义务](条文补录401.lean#L1393) · [第 38 条 · 义务](行为规范005.lean#L487) · [第 39 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L263) · [第 40 条 · 罚款区间](条文补录001.lean#L2568) · [第 41 条 · 罚款区间](条文补录001.lean#L2581) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L281) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1118) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L179) · [第 45 条 · 施行日](条文补录14202.lean#L914) |
| [江苏省城市绿化管理条例](原文/江苏省城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L228) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 直接负责事项](条文补录801.lean#L686) · [第 4 条 · 义务](行为规范005.lean#L494) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L1183) · [第 6 条 · 义务](行为规范005.lean#L498) · [第 7 条 · 分项义务](条文补录301.lean#L1725) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 9 条 · 办理程度核对](条文补录2501.lean#L455) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L715) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L687) · [14](江苏省城市绿化管理条例.lean#L11) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L516) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1613) · [19](江苏省城市绿化管理条例.lean#L27) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L1196) · [第 22 条 · 条件义务](条文补录401.lean#L1406) · [第 23 条 · 倍数罚款](条文补录101.lean#L1202) · [第 24 条 · 罚款区间](数值规则.lean#L777) · [第 25 条 · 罚款区间](条文补录001.lean#L2594) · [第 26 条 · 施行日](条文补录14202.lean#L928) |
| [江苏省基层卫生条例](原文/江苏省基层卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a) | 60 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L119) · [第 2 条 · 地域和事项](条文补录301.lean#L1748) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L243) · [第 4 条 · 义务](行为规范005.lean#L505) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L1145) · [第 6 条 · 义务](行为规范005.lean#L509) · [第 7 条 · 义务](行为规范005.lean#L513) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1371) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L702) · [第 10 条 · 义务](行为规范005.lean#L517) · [第 11 条 · 义务](行为规范005.lean#L521) · [第 12 条 · 义务](行为规范005.lean#L525) · [第 13 条 · 义务](行为规范005.lean#L529) · [第 14 条 · 义务](行为规范005.lean#L533) · [第 15 条 · 前件合读与履行义务](条文补录15302.lean#L173) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L249) · [第 17 条 · 义务](行为规范005.lean#L537) · [第 18 条 · 义务](行为规范005.lean#L541) · [第 19 条 · 义务](行为规范005.lean#L545) · [第 20 条 · 义务](行为规范005.lean#L549) · [第 21 条 · 义务](行为规范005.lean#L553) · [第 22 条 · 义务](行为规范005.lean#L557) · [第 23 条 · 前件合读与选择办理](条文补录15302.lean#L191) · [第 24 条 · 义务](行为规范005.lean#L561) · [第 25 条 · 义务](行为规范005.lean#L565) · [第 26 条 · 义务](行为规范005.lean#L569) · [第 27 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L124) · [第 28 条 · 并列行为核对](条文补录2301.lean#L404) · [第 29 条 · 义务](行为规范005.lean#L573) · [第 30 条 · 义务](行为规范005.lean#L577) · [第 31 条 · 并列两项任务](条文补录1101.lean#L871) · [第 32 条 · 义务](行为规范005.lean#L581) · [第 33 条 · 支持事项](条文补录1501.lean#L1384) · [第 34 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L321) · [第 35 条 · 义务](行为规范005.lean#L585) · [第 36 条 · 义务](行为规范005.lean#L589) · [第 37 条 · 义务](行为规范005.lean#L593) · [第 38 条 · 条件许可行为](条文补录901.lean#L1065) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L519) · [第 40 条 · 明示主体的整句履行义务](条文补录14901.lean#L249) · [第 41 条 · 义务](行为规范005.lean#L597) · [第 42 条 · 义务](行为规范005.lean#L601) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L532) · [第 44 条 · 年满周岁](条文补录101.lean#L1219) · [45](江苏省基层卫生条例.lean#L11) · [第 46 条 · 条件义务](条文补录401.lean#L1419) · [第 47 条 · 义务](行为规范005.lean#L605) · [第 48 条 · 纳入或列入事项](条文补录1601.lean#L545) · [第 49 条 · 义务](行为规范005.lean#L609) · [第 50 条 · 明示主体的整句履行义务](条文补录14901.lean#L266) · [51](江苏省基层卫生条例.lean#L31) · [第 52 条 · 义务](行为规范005.lean#L613) · [第 53 条 · 义务](行为规范005.lean#L617) · [第 54 条 · 立即办理](条文补录1201.lean#L1209) · [第 55 条 · 法律行政法规转致](条文补录1001.lean#L1131) · [第 56 条 · 罚款区间](数值规则.lean#L790) · [第 57 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L10) · [第 58 条 · 罚款区间](条文补录001.lean#L2607) · [第 59 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L419) · [第 60 条 · 施行日](条文补录14202.lean#L945) |
| [江苏省基本农田保护条例](原文/江苏省基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 地域和事项](条文补录301.lean#L1765) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L46) · [4](江苏省基本农田保护条例.lean#L11) · [第 5 条 · 义务](行为规范005.lean#L624) · [第 6 条 · 直接负责事项](条文补录801.lean#L701) · [7](江苏省基本农田保护条例.lean#L27) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 9 条 · 按项核对列明范围](条文补录9301.lean#L335) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 11 条 · 义务](行为规范005.lean#L628) · [第 12 条 · 义务](行为规范005.lean#L632) · [第 13 条 · 义务](行为规范005.lean#L636) · [第 14 条 · 分工和明示地域核对](条文补录6801.lean#L115) · [第 15 条 · 义务](行为规范005.lean#L640) · [第 16 条 · 义务](行为规范005.lean#L644) · [第 17 条 · 各级职责](条文补录701.lean#L1158) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L1626) · [第 19 条 · 条件义务](条文补录401.lean#L1432) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L536) · [第 21 条 · 禁止行为](条文补录001.lean#L2625) · [第 22 条 · 前件与履行记录](条文补录10701.lean#L554) · [第 23 条 · 义务](行为规范005.lean#L648) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 25 条 · 会同分工核对](条文补录4401.lean#L140) · [第 26 条 · 义务](行为规范005.lean#L652) · [第 27 条 · 罚款上限](条文补录101.lean#L1232) · [第 28 条 · 前件和对应事项之事实前提](条文补录19501.lean#L512) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L299) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 31 条 · 倍数罚款](条文补录101.lean#L1243) · [第 32 条 · 责令事项及前提核对](条文补录13701.lean#L245) · [第 33 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [第 34 条 · 罚款区间](数值规则.lean#L803) · [第 35 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L317) · [第 36 条 · 条件许可行为](条文补录901.lean#L1078) · [第 37 条 · 司法机关追究分支](条文补录1001.lean#L1144) · [第 38 条 · 司法机关追究分支](条文补录1001.lean#L1157) · [第 39 条 · 可选行为逐份记录核对](条文补录9101.lean#L192) · [第 40 条 · 施行日](条文补录14202.lean#L959) |
| [江苏省大气污染防治条例](原文/江苏省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db) | 87 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 地域和事项](条文补录301.lean#L1781) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L367) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L251) · [第 5 条 · 职责分工事项](条文补录801.lean#L716) · [第 6 条 · 义务](行为规范005.lean#L659) · [7](江苏省大气污染防治条例.lean#L11) · [第 8 条 · 义务](行为规范005.lean#L663) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L572) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L392) · [第 11 条 · 可选办理方式](条文补录3101.lean#L712) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 13 条 · 义务](行为规范005.lean#L667) · [第 14 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L72) · [第 15 条 · 义务](行为规范005.lean#L671) · [第 16 条 · 县级以上职责](条文补录701.lean#L1171) · [第 17 条 · 义务](行为规范005.lean#L675) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L384) · [第 19 条 · 公示公开要求](条文补录2401.lean#L232) · [第 20 条 · 义务](行为规范005.lean#L679) · [第 21 条 · 义务](行为规范005.lean#L683) · [第 22 条 · 分句条件义务](条文补录601.lean#L1639) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L124) · [第 24 条 · 条件权利行使](条文补录901.lean#L1091) · [第 25 条 · 县级以上职责](条文补录701.lean#L1184) · [第 26 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 27 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L28) · [第 28 条 · 条件义务](条文补录401.lean#L1445) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 30 条 · 工作措施与目标分列核对](条文补录10401.lean#L810) · [第 31 条 · 并列义务](条文补录401.lean#L1458) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L156) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L389) · [第 34 条 · 义务](行为规范005.lean#L687) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L1222) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 37 条 · 社会公开](条文补录1201.lean#L1235) · [第 38 条 · 前件合读与履行义务](条文补录15302.lean#L209) · [第 39 条 · 普遍禁止](条文补录701.lean#L1197) · [第 40 条 · 义务](行为规范005.lean#L691) · [第 41 条 · 义务](行为规范005.lean#L695) · [第 42 条 · 义务](行为规范005.lean#L699) · [43](江苏省大气污染防治条例.lean#L38) · [第 44 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 45 条 · 行使选择权的主体范围](条文补录27201.lean#L51) · [第 46 条 · 直接负责事项](条文补录801.lean#L731) · [第 47 条 · 分句条件义务](条文补录601.lean#L1652) · [第 48 条 · 并列三项任务](条文补录1101.lean#L884) · [第 49 条 · 及时办理](条文补录1201.lean#L1248) · [第 50 条 · 义务](行为规范005.lean#L703) · [第 51 条 · 单独分句中的履行义务](条文补录16401.lean#L263) · [第 52 条 · 及时办理](条文补录1201.lean#L1261) · [第 53 条 · 及时办理](条文补录1201.lean#L1274) · [第 54 条 · 并列行为核对](条文补录2301.lean#L418) · [第 55 条 · 并列三项任务](条文补录1101.lean#L897) · [第 56 条 · 按项核对明列禁止](条文补录9301.lean#L352) · [第 57 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 58 条 · 应为事项正反记录核对](条文补录9701.lean#L692) · [第 59 条 · 义务](行为规范005.lean#L707) · [第 60 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 61 条 · 义务](行为规范005.lean#L711) · [第 62 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 63 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L147) · [第 65 条 · 义务](行为规范005.lean#L715) · [第 66 条 · 义务](行为规范005.lean#L719) · [第 67 条 · 指定主体实际经办的核对](条文补录13901.lean#L401) · [第 68 条 · 指定主体共同办理的核对](条文补录13901.lean#L418) · [第 69 条 · 义务](行为规范005.lean#L723) · [第 70 条 · 县级以上职责](条文补录701.lean#L1210) · [第 71 条 · 适用语境与履行义务](条文补录13801.lean#L300) · [第 72 条 · 所引规范类别与依据范围](条文补录31701.lean#L69) · [第 73 条 · 法律行政法规转致](条文补录1001.lean#L1170) · [第 74 条 · 罚款区间](条文补录001.lean#L2642) · [第 75 条 · 罚款区间](条文补录002.lean#L14) · [第 76 条 · 任一情形](条文补录002.lean#L27) · [第 77 条 · 罚款区间](条文补录002.lean#L42) · [第 78 条 · 责令事项核对](条文补录2601.lean#L54) · [第 79 条 · 罚款区间](数值规则.lean#L816) · [第 80 条 · 罚款区间](条文补录002.lean#L55) · [第 81 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L335) · [第 82 条 · 罚款区间](条文补录002.lean#L68) · [第 83 条 · 罚款区间](条文补录002.lean#L86) · [第 84 条 · 追责前提及认定核对](条文补录13701.lean#L263) · [第 85 条 · 条件许可行为](条文补录901.lean#L1104) · [第 86 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 87 条 · 施行日](条文补录14202.lean#L976) |
| [江苏省太湖水污染防治条例](原文/江苏省太湖水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 义务](行为规范005.lean#L730) · [第 4 条 · 义务](行为规范005.lean#L734) · [第 5 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L435) · [第 7 条 · 义务](行为规范005.lean#L738) · [第 8 条 · 并列三项任务](条文补录1101.lean#L910) · [9](江苏省太湖水污染防治条例.lean#L11) · [第 10 条 · 规划方案核对](条文补录1401.lean#L715) · [第 11 条 · 并列行为核对](条文补录2301.lean#L432) · [第 12 条 · 报批后两项程序核对](条文补录4501.lean#L64) · [第 13 条 · 主体许可行为](条文补录901.lean#L1117) · [第 14 条 · 及时办理](条文补录1201.lean#L1287) · [15](江苏省太湖水污染防治条例.lean#L36) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 17 条 · 分句条件禁止](条文补录601.lean#L1665) · [第 18 条 · 条件义务](条文补录401.lean#L1471) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L419) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L530) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 22 条 · 分句条件禁止](条文补录601.lean#L1678) · [第 23 条 · 单独分句中的禁止行为](条文补录16401.lean#L281) · [第 24 条 · 条件义务](条文补录401.lean#L1484) · [第 25 条 · 加强工作](条文补录1701.lean#L441) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L544) · [第 27 条 · 分句条件义务](条文补录601.lean#L1691) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 30 条 · 机构身份与禁止事项记录](条文补录13401.lean#L118) · [第 31 条 · 义务](行为规范005.lean#L742) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L266) · [第 33 条 · 义务](行为规范005.lean#L746) · [第 34 条 · 明示途径核对](条文补录2701.lean#L402) · [第 35 条 · 条件义务](条文补录401.lean#L1497) · [第 36 条 · 组织活动](条文补录1701.lean#L454) · [第 37 条 · 义务](行为规范005.lean#L750) · [第 38 条 · 及时办理](条文补录1201.lean#L1300) · [第 39 条 · 办理程度核对](条文补录2501.lean#L468) · [第 40 条 · 加强工作](条文补录1701.lean#L467) · [第 41 条 · 适用语境与履行义务](条文补录13801.lean#L317) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L556) · [第 43 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L436) · [第 44 条 · 分项禁止](条文补录301.lean#L1797) · [第 45 条 · 禁止行为](条文补录002.lean#L99) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L712) · [第 47 条 · 义务](行为规范005.lean#L754) · [第 48 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L1704) · [第 50 条 · 义务](行为规范005.lean#L758) · [第 51 条 · 立即办理](条文补录1201.lean#L1313) · [第 52 条 · 义务](行为规范005.lean#L762) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L453) · [第 55 条 · 罚款上限](条文补录101.lean#L1257) · [第 56 条 · 罚款区间](条文补录002.lean#L116) · [第 57 条 · 同版引款前件](条文补录10201.lean#L48) · [第 58 条 · 罚款区间](条文补录002.lean#L130) · [第 59 条 · 罚款区间](条文补录002.lean#L143) · [第 60 条 · 罚款区间](条文补录002.lean#L156) · [第 61 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 62 条 · 罚款区间](数值规则.lean#L829) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L1183) · [第 64 条 · 追责前提及认定核对](条文补录13701.lean#L281) · [第 65 条 · 处罚条件及认定核对](条文补录13701.lean#L299) · [第 66 条 · 规定要求核对](条文补录1401.lean#L728) · [第 67 条 · 施行日](条文补录14202.lean#L990) |
| [江苏省太湖风景名胜区条例](原文/江苏省太湖风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5f7d306c6) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L881) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L266) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 5 条 · 直接负责事项](条文补录801.lean#L746) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 7 条 · 分类列举的正向归入](条文补录21201.lean#L122) · [第 8 条 · 并列原则分项复核](条文补录5901.lean#L281) · [第 9 条 · 规划方案核对](条文补录1401.lean#L741) · [第 10 条 · 会同分工核对](条文补录4401.lean#L156) · [第 11 条 · 会同办理](条文补录1201.lean#L1326) · [第 12 条 · 义务](行为规范005.lean#L769) · [第 13 条 · 义务](行为规范005.lean#L773) · [第 14 条 · 义务](行为规范005.lean#L777) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L572) · [第 17 条 · 原列首项的适用要件与按项核对明列禁止](条文补录21901.lean#L12) · [第 18 条 · 禁令和义务分句分别核对](条文补录10301.lean#L108) · [19](江苏省太湖风景名胜区条例.lean#L11) · [第 20 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L369) · [第 22 条 · 制定文件](条文补录1601.lean#L571) · [第 23 条 · 周期办理](条文补录1201.lean#L1339) · [第 24 条 · 义务](行为规范005.lean#L781) · [第 25 条 · 分句条件义务](条文补录601.lean#L1717) · [第 26 条 · 法律行政法规转致](条文补录1001.lean#L1196) · [27](江苏省太湖风景名胜区条例.lean#L40) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 29 条 · 并列四项任务](条文补录1101.lean#L923) · [第 30 条 · 义务](行为规范005.lean#L785) · [第 31 条 · 列举行为处分核对](条文补录3401.lean#L96) · [第 32 条 · 责令事项核对](条文补录2601.lean#L68) · [第 33 条 · 罚款区间](条文补录002.lean#L169) · [第 34 条 · 罚款区间](数值规则.lean#L842) · [第 35 条 · 罚款区间](条文补录002.lean#L186) · [第 36 条 · 责令事项及前提核对](条文补录13701.lean#L317) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1209) · [第 38 条 · 罚款区间](条文补录002.lean#L199) · [第 39 条 · 条件许可行为](条文补录901.lean#L1130) · [第 40 条 · 施行日](条文补录002.lean#L212) |
| [江苏省奖励和保护见义勇为人员条例](原文/江苏省奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L896) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L226) · [第 5 条 · 按分工核对职责与配合记录](条文补录14811.lean#L27) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L624) · [第 7 条 · 加强工作](条文补录1701.lean#L480) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1398) · [第 9 条 · 义务](行为规范005.lean#L792) · [第 10 条 · 任一情形](条文补录002.lean#L225) · [第 11 条 · 分句条件义务](条文补录601.lean#L1730) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L283) · [第 13 条 · 期限余量](数值规则.lean#L855) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L386) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L174) · [第 16 条 · 及时办理](条文补录1201.lean#L1352) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L590) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L522) · [第 20 条 · 可选办理方式](条文补录3101.lean#L726) · [21](江苏省奖励和保护见义勇为人员条例.lean#L11) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L227) · [第 23 条 · 义务](行为规范005.lean#L796) · [第 24 条 · 明确要求的前件与履行记录](条文补录17201.lean#L339) · [第 25 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L62) · [第 26 条 · 转引依据与办理记录](条文补录14817.lean#L42) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L470) · [第 28 条 · 分句条件义务](条文补录601.lean#L1743) · [第 29 条 · 对字限定与同案行为核对](条文补录8101.lean#L191) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1412) · [第 31 条 · 前件和对应事项之同时办理](条文补录19501.lean#L530) · [第 32 条 · 义务](行为规范005.lean#L800) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 34 条 · 同案两步履行核对](条文补录6001.lean#L205) · [35](江苏省奖励和保护见义勇为人员条例.lean#L34) · [第 36 条 · 前件和对应事项之事实前提](条文补录19501.lean#L548) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1426) · [第 38 条 · 条件义务](条文补录401.lean#L1510) · [第 39 条 · 可选办理方式](条文补录3101.lean#L740) · [第 40 条 · 义务](行为规范005.lean#L804) · [第 41 条 · 普遍禁止](条文补录701.lean#L1223) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 43 条 · 鼓励事项](条文补录1501.lean#L1440) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L249) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1222) · [第 46 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L28) · [第 47 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L353) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1235) · [第 49 条 · 明示办理依据和办理记录](条文补录10901.lean#L301) · [第 50 条 · 施行日](条文补录14202.lean#L1004) |
| [江苏省妇女权益保障条例](原文/江苏省妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L911) · [第 2 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 3 条 · 各级职责](条文补录701.lean#L1236) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L481) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 6 条 · 并列行为核对](条文补录2301.lean#L446) · [第 7 条 · 会同职责核对](条文补录2801.lean#L481) · [第 8 条 · 义务](行为规范005.lean#L811) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L717) · [第 10 条 · 比例下限](条文补录101.lean#L1268) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L138) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L245) · [第 13 条 · 鼓励事项](条文补录1501.lean#L1454) · [第 14 条 · 各级职责](条文补录701.lean#L1249) · [第 15 条 · 义务](行为规范005.lean#L815) · [第 16 条 · 分句条件义务](条文补录601.lean#L1756) · [第 17 条 · 分项禁止](条文补录301.lean#L1819) · [第 18 条 · 分项禁止](条文补录301.lean#L1839) · [第 19 条 · 条件许可行为](条文补录901.lean#L1143) · [第 20 条 · 并列义务](条文补录401.lean#L1523) · [第 21 条 · 义务](行为规范005.lean#L819) · [第 22 条 · 逐项履行核对](条文补录4301.lean#L300) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 24 条 · 及时办理](条文补录1201.lean#L1365) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L263) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L1468) · [第 27 条 · 阶段义务](条文补录501.lean#L535) · [第 28 条 · 依法履行事项核对](条文补录5501.lean#L68) · [29](江苏省妇女权益保障条例.lean#L11) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L389) · [第 31 条 · 义务](行为规范005.lean#L823) · [第 32 条 · 义务](行为规范005.lean#L827) · [第 33 条 · 另有规定例外核对](条文补录8001.lean#L251) · [第 34 条 · 阶段义务](条文补录501.lean#L548) · [第 35 条 · 听取职责核对](条文补录2801.lean#L494) · [第 36 条 · 义务](行为规范005.lean#L831) · [第 37 条 · 并列两项任务](条文补录1101.lean#L936) · [第 38 条 · 适用语境与禁止行为](条文补录13801.lean#L334) · [第 39 条 · 义务](行为规范005.lean#L835) · [第 40 条 · 义务](行为规范005.lean#L839) · [第 41 条 · 各级职责](条文补录701.lean#L1262) · [第 42 条 · 条件义务](条文补录401.lean#L1536) · [第 43 条 · 同案两步履行核对](条文补录6001.lean#L220) · [44](江苏省妇女权益保障条例.lean#L28) · [第 45 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 46 条 · 开展活动](条文补录1701.lean#L493) · [第 47 条 · 普遍禁止](条文补录701.lean#L1275) · [第 48 条 · 条件义务](条文补录401.lean#L1549) · [第 49 条 · 前件与履行记录](条文补录10701.lean#L608) · [第 50 条 · 条件权利行使](条文补录901.lean#L1156) · [第 51 条 · 纳入或列入事项](条文补录1601.lean#L597) · [第 52 条 · 及时办理](条文补录1201.lean#L1378) · [第 53 条 · 条件下的两项义务](条文补录601.lean#L1769) · [第 54 条 · 鼓励事项](条文补录1501.lean#L1482) · [第 55 条 · 分句条件义务](条文补录601.lean#L1782) · [第 56 条 · 条件许可行为](条文补录901.lean#L1169) · [第 57 条 · 可选行为及其限定核对](条文补录7601.lean#L588) · [第 58 条 · 义务](行为规范005.lean#L843) · [第 59 条 · 条件许可行为](条文补录901.lean#L1182) · [第 60 条 · 条件与规范方向核对](条文补录7001.lean#L176) · [第 61 条 · 处理依据转引核对](条文补录13701.lean#L335) · [第 62 条 · 处分对象及认定核对](条文补录13701.lean#L353) · [第 63 条 · 处分对象与直接责任核对](条文补录8701.lean#L91) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L1248) · [第 65 条 · 施行日](条文补录002.lean#L243) |
| [江苏省学生体质健康促进条例](原文/江苏省学生体质健康促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L926) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 3 条 · 义务](行为规范005.lean#L850) · [第 4 条 · 职责分工事项](条文补录801.lean#L761) · [第 5 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L147) · [第 6 条 · 义务](行为规范005.lean#L854) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1496) · [第 8 条 · 义务](行为规范005.lean#L858) · [第 9 条 · 义务](行为规范005.lean#L862) · [10](江苏省学生体质健康促进条例.lean#L11) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 12 条 · 义务](行为规范005.lean#L866) · [第 13 条 · 义务](行为规范005.lean#L870) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L281) · [第 15 条 · 转引依据与办理记录](条文补录13501.lean#L90) · [第 16 条 · 义务](行为规范005.lean#L874) · [第 17 条 · 义务](行为规范005.lean#L878) · [第 18 条 · 义务](行为规范005.lean#L882) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L299) · [第 20 条 · 义务](行为规范005.lean#L886) · [第 21 条 · 义务](行为规范005.lean#L890) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 23 条 · 义务](行为规范005.lean#L894) · [第 24 条 · 前件合读与履行义务](条文补录15302.lean#L317) · [第 25 条 · 义务](行为规范005.lean#L898) · [第 26 条 · 义务](行为规范005.lean#L902) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L1795) · [第 28 条 · 并列两项任务](条文补录1101.lean#L949) · [第 29 条 · 义务](行为规范005.lean#L906) · [第 30 条 · 义务](行为规范005.lean#L910) · [第 31 条 · 义务](行为规范005.lean#L914) · [第 32 条 · 义务](行为规范005.lean#L918) · [第 33 条 · 义务](行为规范005.lean#L922) · [第 34 条 · 义务](行为规范005.lean#L926) · [第 35 条 · 前件合读与履行义务](条文补录15302.lean#L335) · [第 36 条 · 义务](行为规范005.lean#L930) · [37](江苏省学生体质健康促进条例.lean#L28) · [第 38 条 · 并列行动分别核对](条文补录6001.lean#L235) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L1385) · [第 40 条 · 义务](行为规范005.lean#L934) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 42 条 · 责令事项核对](条文补录2601.lean#L82) · [第 43 条 · 任一情形](条文补录002.lean#L256) · [第 44 条 · 施行日](条文补录14202.lean#L1018) |
| [江苏省安全生产条例](原文/江苏省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L941) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L436) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L351) · [第 4 条 · 列明范围的单向归入](条文补录19401.lean#L158) · [第 5 条 · 加强工作](条文补录1701.lean#L506) · [第 6 条 · 可选组织及规划](条文补录3101.lean#L754) · [第 7 条 · 县级以上职责](条文补录701.lean#L1288) · [第 8 条 · 各级职责](条文补录701.lean#L1301) · [9](江苏省安全生产条例.lean#L11) · [第 10 条 · 鼓励事项](条文补录1501.lean#L1510) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L610) · [第 12 条 · 制度建设动作核对](条文补录7201.lean#L281) · [第 13 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L162) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L623) · [第 15 条 · 分项义务](条文补录301.lean#L1859) · [第 16 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L453) · [第 17 条 · 分项义务](条文补录301.lean#L1879) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L1391) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L368) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L353) · [第 22 条 · 分句条件义务](条文补录601.lean#L1808) · [第 23 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L170) · [第 24 条 · 参照事件与行动次序核对](条文补录14822.lean#L26) · [第 25 条 · 义务](行为规范005.lean#L941) · [第 26 条 · 制定文件](条文补录1601.lean#L636) · [第 27 条 · 义务](行为规范005.lean#L945) · [第 28 条 · 义务](行为规范005.lean#L949) · [第 29 条 · 前件合读与禁止行为](条文补录15302.lean#L371) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L1821) · [第 31 条 · 鼓励事项](条文补录1501.lean#L1524) · [第 32 条 · 义务](行为规范005.lean#L953) · [第 33 条 · 义务](行为规范005.lean#L957) · [第 34 条 · 分句条件义务](条文补录602.lean#L14) · [第 35 条 · 前件合读与履行义务](条文补录15302.lean#L389) · [第 36 条 · 义务](行为规范005.lean#L961) · [第 38 条 · 单类引用要求核对](条文补录5201.lean#L732) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L538) · [第 40 条 · 分工和事项分别核对](条文补录6801.lean#L130) · [第 41 条 · 义务](行为规范005.lean#L965) · [第 42 条 · 逐项分工核对](条文补录4301.lean#L316) · [第 43 条 · 义务](行为规范005.lean#L969) · [第 44 条 · 乡镇和街道职责](条文补录701.lean#L1314) · [第 45 条 · 层级权限核对](条文补录4701.lean#L133) · [第 46 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L134) · [第 47 条 · 义务](行为规范005.lean#L973) · [第 48 条 · 义务](行为规范005.lean#L977) · [第 49 条 · 义务](行为规范005.lean#L981) · [第 50 条 · 首项明确行为的履行义务](条文补录18401.lean#L300) · [第 51 条 · 义务](行为规范005.lean#L985) · [第 52 条 · 义务](行为规范005.lean#L989) · [第 53 条 · 县级以上职责](条文补录701.lean#L1327) · [第 54 条 · 义务](行为规范005.lean#L993) · [第 55 条 · 义务](行为规范005.lean#L997) · [第 56 条 · 义务](行为规范005.lean#L1001) · [第 57 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L120) · [58](江苏省安全生产条例.lean#L31) · [第 59 条 · 义务](行为规范005.lean#L1005) · [第 60 条 · 制定文件](条文补录1601.lean#L649) · [第 61 条 · 义务](行为规范005.lean#L1009) · [第 62 条 · 义务](行为规范005.lean#L1013) · [第 63 条 · 依指定依据办理](条文补录1201.lean#L1404) · [第 64 条 · 义务](行为规范005.lean#L1017) · [第 65 条 · 义务](行为规范005.lean#L1021) · [第 66 条 · 法律法规转致](条文补录1001.lean#L1261) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L1274) · [第 68 条 · 罚款区间](数值规则.lean#L870) · [第 69 条 · 罚款区间](条文补录002.lean#L273) · [第 70 条 · 罚款区间](条文补录002.lean#L286) · [第 71 条 · 罚款区间](条文补录002.lean#L299) · [第 72 条 · 罚款区间](条文补录002.lean#L312) · [第 73 条 · 罚款区间](条文补录002.lean#L325) · [第 74 条 · 罚款区间](条文补录002.lean#L342) · [第 75 条 · 另有规定援引核对](条文补录8001.lean#L266) · [第 77 条 · 施行日](条文补录14202.lean#L1032) |
| [江苏省宗教事务条例](原文/江苏省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L956) · [第 2 条 · 两项禁止](条文补录602.lean#L27) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L506) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L296) · [第 6 条 · 义务](行为规范005.lean#L1028) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L1417) · [第 8 条 · 义务](行为规范005.lean#L1032) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 10 条 · 义务](行为规范005.lean#L1036) · [第 11 条 · 义务](行为规范005.lean#L1040) · [第 12 条 · 期限余量](数值规则.lean#L883) · [第 13 条 · 义务](行为规范005.lean#L1044) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 15 条 · 首项明确行为的选择办理](条文补录18401.lean#L317) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L1430) · [第 17 条 · 数量上限](条文补录101.lean#L1284) · [第 18 条 · 日数余量](条文补录002.lean#L355) · [第 19 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L193) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L675) · [第 21 条 · 立即办理](条文补录1201.lean#L1443) · [第 22 条 · 阶段义务](条文补录501.lean#L561) · [第 23 条 · 协调关系核对](条文补录2701.lean#L441) · [第 24 条 · 条件义务](条文补录401.lean#L1562) · [25](江苏省宗教事务条例.lean#L11) · [第 26 条 · 数量下限](条文补录101.lean#L1296) · [第 27 条 · 分句条件义务](条文补录602.lean#L40) · [第 28 条 · 并列行为核对](条文补录2301.lean#L460) · [第 29 条 · 登记备案要求](条文补录2401.lean#L245) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L732) · [第 31 条 · 日数余量](条文补录002.lean#L378) · [第 32 条 · 任一情形](条文补录002.lean#L393) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L385) · [第 34 条 · 在字限定与同案行为核对](条文补录14806.lean#L11) · [第 35 条 · 两项禁止](条文补录602.lean#L53) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 37 条 · 普遍禁止](条文补录701.lean#L1340) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L1456) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 40 条 · 明确转引的办理依据及事项](条文补录21601.lean#L58) · [第 41 条 · 条件义务](条文补录401.lean#L1575) · [第 42 条 · 并列义务](条文补录401.lean#L1588) · [第 43 条 · 单类引用要求核对](条文补录5201.lean#L747) · [第 44 条 · 行动合法性核对](条文补录2501.lean#L494) · [45](江苏省宗教事务条例.lean#L33) · [第 46 条 · 义务](行为规范005.lean#L1048) · [第 47 条 · 正向行为及其限定核对](条文补录7601.lean#L604) · [第 48 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 49 条 · 禁止](行为规范005.lean#L1052) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 51 条 · 依指定依据办理](条文补录1201.lean#L1469) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L752) · [第 53 条 · 可选行为记录](条文补录9901.lean#L696) · [第 54 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 55 条 · 并列禁止记录核对](条文补录10101.lean#L132) · [第 56 条 · 义务](行为规范005.lean#L1056) · [第 57 条 · 义务](行为规范005.lean#L1060) · [第 58 条 · 义务](行为规范005.lean#L1064) · [第 59 条 · 分项义务](条文补录301.lean#L1898) · [第 60 条 · 配合职责核对](条文补录2801.lean#L507) · [第 61 条 · 义务](行为规范005.lean#L1068) · [第 62 条 · 按引导语核对前两项的归属](条文补录16301.lean#L521) · [第 63 条 · 首项核对列明范围](条文补录17501.lean#L117) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L1287) · [第 65 条 · 罚款区间](条文补录002.lean#L409) · [第 66 条 · 限期指令核对](条文补录2601.lean#L96) · [第 67 条 · 处罚条件及认定核对](条文补录13701.lean#L371) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L1300) · [第 69 条 · 单类引用要求核对](条文补录5201.lean#L762) · [第 70 条 · 施行日](条文补录14202.lean#L1046) |
| [江苏省实施《中华人民共和国义务教育法》办法](原文/江苏省实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc) | 55 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L137) · [第 2 条 · 地域和事项](条文补录301.lean#L1920) · [第 3 条 · 各级职责](条文补录701.lean#L1353) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L620) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L1366) · [第 6 条 · 义务](行为规范001.lean#L830) · [第 7 条 · 义务](行为规范001.lean#L834) · [第 8 条 · 年满周岁](条文补录101.lean#L1313) · [第 9 条 · 义务](行为规范001.lean#L838) · [第 10 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L27) · [11](江苏省实施《中华人民共和国义务教育法》办法.lean#L11) · [第 12 条 · 两项禁止](条文补录602.lean#L66) · [第 13 条 · 条件义务](条文补录401.lean#L1601) · [第 14 条 · 义务](行为规范001.lean#L842) · [第 15 条 · 义务](行为规范001.lean#L846) · [第 16 条 · 条件禁止](条文补录401.lean#L1614) · [第 17 条 · 义务](行为规范001.lean#L850) · [第 18 条 · 义务](行为规范001.lean#L854) · [第 19 条 · 义务](行为规范001.lean#L858) · [第 20 条 · 义务](行为规范001.lean#L862) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 22 条 · 并列行为核对](条文补录2301.lean#L474) · [第 23 条 · 义务](行为规范001.lean#L866) · [第 24 条 · 义务](行为规范001.lean#L870) · [第 25 条 · 义务](行为规范001.lean#L874) · [第 26 条 · 分句条件义务](条文补录602.lean#L79) · [第 27 条 · 义务与禁止](条文补录602.lean#L92) · [第 28 条 · 义务](行为规范001.lean#L878) · [第 29 条 · 县级以上职责](条文补录701.lean#L1379) · [第 30 条 · 并列两项任务](条文补录1101.lean#L962) · [第 31 条 · 可选行为记录](条文补录9901.lean#L715) · [第 32 条 · 两项禁止](条文补录602.lean#L105) · [第 33 条 · 普遍禁止](条文补录701.lean#L1392) · [第 34 条 · 义务](行为规范001.lean#L882) · [第 35 条 · 依法履行事项核对](条文补录5501.lean#L82) · [第 36 条 · 义务](行为规范001.lean#L886) · [第 37 条 · 普遍禁止](条文补录701.lean#L1405) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L554) · [第 39 条 · 县级以上职责](条文补录701.lean#L1418) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L772) · [41](江苏省实施《中华人民共和国义务教育法》办法.lean#L31) · [第 42 条 · 义务](行为规范001.lean#L890) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1399) · [第 44 条 · 两类引用要求核对](条文补录5201.lean#L777) · [第 45 条 · 两项禁止](条文补录602.lean#L118) · [第 46 条 · 限期指令核对](条文补录2601.lean#L110) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L263) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L277) · [第 49 条 · 条件许可行为](条文补录901.lean#L1195) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L570) · [第 51 条 · 完整前件与指定办理分支](条文补录13201.lean#L164) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L1313) · [第 53 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 54 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [第 55 条 · 施行日](条文补录14202.lean#L1060) |
| [江苏省实施《中华人民共和国人民防空法》办法](原文/江苏省实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4) | 39 | [第 2 条 · 县级以上职责](条文补录701.lean#L1431) · [第 7 条 · 县级以上职责](条文补录701.lean#L1444) · [第 8 条 · 义务](行为规范005.lean#L1075) · [第 9 条 · 并列义务](条文补录401.lean#L1627) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L402) · [第 13 条 · 期限余量](数值规则.lean#L897) · [第 16 条 · 义务](行为规范005.lean#L1079) · [第 17 条 · 义务接收对象核对](条文补录2901.lean#L152) · [第 19 条 · 义务](行为规范005.lean#L1083) · [第 20 条 · 逐年办理](条文补录1201.lean#L1482) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L419) · [第 24 条 · 义务](行为规范005.lean#L1087) · [第 28 条 · 义务](行为规范005.lean#L1091) · [29](江苏省实施《中华人民共和国人民防空法》办法.lean#L11) · [第 30 条 · 条件义务](条文补录401.lean#L1640) · [31](江苏省实施《中华人民共和国人民防空法》办法.lean#L39) · [第 32 条 · 义务](行为规范005.lean#L1095) · [第 33 条 · 条件下的两项义务](条文补录602.lean#L131) · [第 37 条 · 条件许可行为](条文补录901.lean#L1208) · [第 38 条 · 主体许可行为](条文补录901.lean#L1221) · [第 39 条 · 施行日](条文补录14202.lean#L1074) |
| [江苏省实施《中华人民共和国传染病防治法》办法](原文/江苏省实施《中华人民共和国传染病防治法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835fe0475e3) | 45 | [第 2 条 · 首项明确行为的履行义务](条文补录18401.lean#L334) · [第 3 条 · 本地机关的归属和特定职务](条文补录31401.lean#L233) · [第 6 条 · 明示办理机关与程序步骤](条文补录29201.lean#L98) · [第 7 条 · 并列义务](条文补录401.lean#L1653) · [第 8 条 · 义务](行为规范005.lean#L1102) · [第 9 条 · 义务](行为规范005.lean#L1106) · [第 10 条 · 前件合读与禁止行为](条文补录15302.lean#L407) · [第 11 条 · 前件合读与履行义务](条文补录15302.lean#L425) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L356) · [第 13 条 · 本地机关的归属和特定职务](条文补录31401.lean#L249) · [第 14 条 · 条件禁止](条文补录401.lean#L1666) · [第 16 条 · 本地机关的归属和特定职务](条文补录31401.lean#L265) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 19 条 · 前件合读与禁止行为](条文补录15302.lean#L443) · [第 20 条 · 义务](行为规范005.lean#L1110) · [第 22 条 · 阶段义务](条文补录501.lean#L574) · [第 26 条 · 本地机关的归属和特定职务](条文补录31401.lean#L281) · [第 27 条 · 经指定机关办理的程序前提](条文补录29201.lean#L116) · [第 28 条 · 明示必办分句的履行与缺失](条文补录30201.lean#L216) · [第 30 条 · 须事先办理手续](条文补录1301.lean#L897) · [第 32 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L45) · [第 33 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L155) · [36](江苏省实施《中华人民共和国传染病防治法》办法.lean#L11) · [第 37 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L103) · [第 38 条 · 罚款区间](条文补录002.lean#L422) · [第 39 条 · 罚款区间](数值规则.lean#L913) · [第 40 条 · 责令限期改正事项核对](条文补录8901.lean#L56) · [第 41 条 · 罚款区间](条文补录002.lean#L436) · [42](江苏省实施《中华人民共和国传染病防治法》办法.lean#L28) · [第 43 条 · 本地机关的归属和特定职务](条文补录31401.lean#L297) · [第 44 条 · 罚款区间](条文补录002.lean#L453) · [第 45 条 · 施行日](条文补录18101.lean#L28) |
| [江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93fb9d090f19) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L119) · [第 2 条 · 单类引用要求核对](条文补录5201.lean#L792) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L436) · [第 4 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 6 条 · 并列三项任务](条文补录1101.lean#L975) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L452) · [第 8 条 · 义务](行为规范001.lean#L897) · [9](江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L626) · [第 11 条 · 条件许可行为](条文补录901.lean#L1234) · [第 12 条 · 本地机关的归属和特定职务](条文补录31401.lean#L313) · [第 13 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L138) · [第 14 条 · 条件权利行使](条文补录901.lean#L1247) · [第 15 条 · 条件权利行使](条文补录901.lean#L1260) · [第 16 条 · 条件权利行使](条文补录901.lean#L1273) · [第 17 条 · 完整引文语境下的选择办理](条文补录17801.lean#L173) · [第 18 条 · 条件权利行使](条文补录901.lean#L1286) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L829) · [第 20 条 · 主体许可行为](条文补录901.lean#L1299) · [第 21 条 · 数量下限](条文补录101.lean#L1327) · [第 22 条 · 主体许可行为](条文补录901.lean#L1312) · [第 23 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L525) · [第 24 条 · 通知告知要求](条文补录2401.lean#L258) · [25](江苏省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L37) · [第 26 条 · 主体许可行为](条文补录901.lean#L1325) · [第 27 条 · 条件权利行使](条文补录901.lean#L1338) · [第 28 条 · 代表发言表决范围](条文补录18601.lean#L43) · [第 29 条 · 立即办理](条文补录1201.lean#L1495) · [第 30 条 · 并列行为核对](条文补录2301.lean#L488) · [第 31 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L586) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 34 条 · 健全或完善事项](条文补录1601.lean#L688) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L848) · [第 36 条 · 本地机关的归属和特定职务](条文补录31401.lean#L329) · [第 37 条 · 可选委托、授权及邀请](条文补录3101.lean#L768) · [第 38 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 39 条 · 义务](行为规范001.lean#L901) · [第 40 条 · 明确事项核对](条文补录3001.lean#L116) · [第 41 条 · 参加职责核对](条文补录2801.lean#L520) · [第 42 条 · 条件下的两项义务](条文补录602.lean#L144) · [第 43 条 · 督促职责核对](条文补录2801.lean#L533) · [第 44 条 · 明列事项的承办核对](条文补录10601.lean#L267) · [第 45 条 · 明示途径核对](条文补录2701.lean#L454) · [第 46 条 · 义务](行为规范001.lean#L905) · [第 47 条 · 同一记录办理事项核对](条文补录6701.lean#L523) · [第 48 条 · 及时办理](条文补录1201.lean#L1508) · [第 49 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L84) · [第 50 条 · 施行日](条文补录14202.lean#L1091) |
| [江苏省实施《中华人民共和国农业技术推广法》办法](原文/江苏省实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca) | 42 | [第 1 条 · 并列立法目的分项核对](条文补录7101.lean#L971) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L132) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L264) · [第 5 条 · 义务](行为规范006.lean#L12) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L371) · [第 8 条 · 办理程度核对](条文补录2501.lean#L507) · [第 9 条 · 可选行为及其限定核对](条文补录7601.lean#L636) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L164) · [第 11 条 · 义务和禁令分句分别核对](条文补录10301.lean#L124) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L910) · [13](江苏省实施《中华人民共和国农业技术推广法》办法.lean#L11) · [第 14 条 · 义务](行为规范006.lean#L16) · [第 15 条 · 分项义务](条文补录301.lean#L1936) · [第 16 条 · 可选手段及所属事项核对](条文补录9001.lean#L101) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1413) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L1427) · [第 19 条 · 义务](行为规范006.lean#L20) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L558) · [第 21 条 · 可选手段及所属事项核对](条文补录9001.lean#L116) · [第 22 条 · 义务](行为规范006.lean#L24) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L152) · [第 24 条 · 签署事项核对](条文补录3001.lean#L129) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1441) · [第 26 条 · 前件合读与选择办理](条文补录15302.lean#L461) · [第 27 条 · 县级以上职责](条文补录701.lean#L1457) · [第 28 条 · 义务](行为规范006.lean#L28) · [29](江苏省实施《中华人民共和国农业技术推广法》办法.lean#L29) · [第 30 条 · 义务](行为规范006.lean#L32) · [第 31 条 · 会同办理事项与权限核对](条文补录9801.lean#L192) · [第 32 条 · 禁止](行为规范006.lean#L36) · [第 33 条 · 层级履行核对](条文补录4701.lean#L148) · [第 34 条 · 并列三项任务](条文补录1101.lean#L988) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L1538) · [第 36 条 · 择一事由和适用性核对](条文补录7901.lean#L77) · [第 37 条 · 处分对象与直接责任核对](条文补录8701.lean#L107) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L291) · [第 39 条 · 同版引款前件](条文补录10201.lean#L66) · [第 40 条 · 同版引款前件](条文补录10201.lean#L84) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1326) · [第 42 条 · 施行日](条文补录002.lean#L466) |
| [江苏省实施《中华人民共和国反不正当竞争法》办法](原文/江苏省实施《中华人民共和国反不正当竞争法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b) | 34 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L47) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L44) · [第 3 条 · 义务](行为规范006.lean#L43) · [第 4 条 · 直接负责事项](条文补录801.lean#L776) · [第 5 条 · 禁止行为明示修饰语核对](条文补录14828.lean#L28) · [6](江苏省实施《中华人民共和国反不正当竞争法》办法.lean#L11) · [第 7 条 · 单项禁止记录核对](条文补录14804.lean#L12) · [第 8 条 · 适用语境与禁止行为](条文补录13801.lean#L453) · [第 9 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L33) · [第 10 条 · 禁止](行为规范006.lean#L47) · [第 11 条 · 普遍禁止](条文补录701.lean#L1470) · [第 12 条 · 机构身份与禁止事项记录](条文补录14823.lean#L28) · [13](江苏省实施《中华人民共和国反不正当竞争法》办法.lean#L31) · [第 14 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L54) · [第 15 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L75) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L172) · [第 17 条 · 如实提供](条文补录1201.lean#L1521) · [第 18 条 · 日数余量](条文补录002.lean#L479) · [第 19 条 · 义务](行为规范006.lean#L51) · [第 20 条 · 明确要求的前件与履行记录](条文补录17201.lean#L357) · [第 21 条 · 倍数罚款](条文补录101.lean#L1341) · [第 22 条 · 倍数罚款](条文补录101.lean#L1356) · [第 23 条 · 倍数罚款](条文补录101.lean#L1370) · [第 24 条 · 罚款区间](条文补录002.lean#L492) · [第 25 条 · 罚款区间](条文补录002.lean#L505) · [第 26 条 · 罚款区间](数值规则.lean#L927) · [第 27 条 · 倍数罚款](条文补录101.lean#L1384) · [第 28 条 · 条件义务](条文补录401.lean#L1679) · [第 29 条 · 明列经办方与办理记录](条文补录12401.lean#L87) · [第 30 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L46) · [第 32 条 · 条件许可行为](条文补录901.lean#L1351) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L1339) · [第 34 条 · 施行日](条文补录14202.lean#L1108) |
| [江苏省实施《中华人民共和国国家通用语言文字法》办法](原文/江苏省实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d) | 23 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L137) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L147) · [第 3 条 · 各级职责](条文补录701.lean#L1483) · [第 4 条 · 义务](行为规范006.lean#L58) · [第 5 条 · 义务](行为规范006.lean#L62) · [第 6 条 · 标准规范核对](条文补录1401.lean#L754) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L652) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L701) · [第 9 条 · 标准规范核对](条文补录1401.lean#L767) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L538) · [第 11 条 · 年满周岁](条文补录101.lean#L1398) · [12](江苏省实施《中华人民共和国国家通用语言文字法》办法.lean#L11) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L403) · [第 14 条 · 分项义务](条文补录302.lean#L14) · [第 15 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L156) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 17 条 · 及时办理](条文补录1201.lean#L1534) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L782) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L1547) · [第 20 条 · 法律法规转致](条文补录1001.lean#L1352) · [第 21 条 · 分句条件义务](条文补录602.lean#L157) · [22](江苏省实施《中华人民共和国国家通用语言文字法》办法.lean#L38) · [第 23 条 · 施行日](条文补录002.lean#L518) |
| [江苏省实施《中华人民共和国工会法》办法](原文/江苏省实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94) | 45 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L155) · [第 2 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 3 条 · 办理程度核对](条文补录2501.lean#L520) · [第 4 条 · 县级以上职责](条文补录701.lean#L1496) · [第 5 条 · 前件合读与履行义务](条文补录15302.lean#L479) · [第 6 条 · 可选组织及规划](条文补录3101.lean#L796) · [第 7 条 · 主体许可行为](条文补录901.lean#L1364) · [第 8 条 · 两项义务分句核对](条文补录4901.lean#L114) · [第 9 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L470) · [第 10 条 · 分句条件义务](条文补录602.lean#L170) · [11](江苏省实施《中华人民共和国工会法》办法.lean#L11) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L810) · [第 13 条 · 并列义务](条文补录401.lean#L1692) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L714) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L668) · [第 16 条 · 报告报送要求](条文补录2401.lean#L271) · [第 17 条 · 支持职责核对](条文补录2801.lean#L546) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L572) · [第 19 条 · 并列依据核对](条文补录2301.lean#L502) · [第 20 条 · 期限余量](数值规则.lean#L940) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L586) · [第 22 条 · 并列两项任务](条文补录1101.lean#L1001) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L1560) · [第 24 条 · 权利和选项分句分别核对](条文补录10301.lean#L140) · [第 25 条 · 机构身份与职责记录](条文补录13401.lean#L136) · [第 26 条 · 阶段义务](条文补录501.lean#L587) · [第 27 条 · 义务](行为规范006.lean#L69) · [第 28 条 · 触发事实下的义务记录](条文补录12301.lean#L47) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L386) · [第 30 条 · 数量上限](条文补录101.lean#L1414) · [第 31 条 · 督促职责核对](条文补录2801.lean#L559) · [32](江苏省实施《中华人民共和国工会法》办法.lean#L29) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 34 条 · 分句条件义务](条文补录602.lean#L183) · [第 35 条 · 条件义务](条文补录401.lean#L1705) · [第 37 条 · 条件授权分支核对](条文补录3701.lean#L600) · [第 38 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L102) · [第 39 条 · 任一情形](条文补录002.lean#L531) · [第 40 条 · 完整前件与适用依据分支](条文补录13201.lean#L181) · [第 41 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L487) · [第 42 条 · 可选程序对象核对](条文补录2901.lean#L166) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1365) · [第 44 条 · 文内指定范围与直接适用](条文补录21301.lean#L39) · [第 45 条 · 施行日](条文补录14202.lean#L1122) |
| [江苏省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/江苏省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3) | 28 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L246) · [第 2 条 · 义务](行为规范001.lean#L912) · [第 3 条 · 分工和事项分别核对](条文补录6801.lean#L145) · [4](江苏省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L644) · [第 6 条 · 各级职责](条文补录701.lean#L1509) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L807) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L792) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L250) · [第 11 条 · 另有约定援引核对](条文补录8001.lean#L281) · [12](江苏省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L37) · [第 13 条 · 义务和义务分句分别核对](条文补录10301.lean#L156) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L533) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L299) · [第 16 条 · 条件下的两项禁止](条文补录602.lean#L196) · [第 17 条 · 转引依据与办理记录](条文补录13501.lean#L106) · [第 18 条 · 明列事项的承办核对](条文补录10601.lean#L284) · [第 19 条 · 阶段禁止](条文补录501.lean#L600) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L614) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L822) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L923) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L662) · [第 24 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L628) · [第 26 条 · 条件义务](条文补录401.lean#L1718) · [第 27 条 · 参照执行与事项核对](条文补录8501.lean#L221) · [第 28 条 · 施行日](条文补录14202.lean#L1136) |
| [江苏省实施《中华人民共和国教师法》办法](原文/江苏省实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L986) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 义务](行为规范001.lean#L919) · [第 4 条 · 两类引用要求核对](条文补录5201.lean#L837) · [第 5 条 · 义务](行为规范001.lean#L923) · [第 6 条 · 义务](行为规范001.lean#L927) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L602) · [第 9 条 · 禁止](行为规范001.lean#L931) · [第 10 条 · 阶段义务](条文补录501.lean#L613) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L852) · [第 12 条 · 县级以上职责](条文补录701.lean#L1522) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L402) · [第 14 条 · 数量下限](条文补录101.lean#L1427) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L626) · [第 16 条 · 义务](行为规范001.lean#L935) · [第 17 条 · 制定文件](条文补录1601.lean#L727) · [第 18 条 · 前件和对应事项之事实前提](条文补录19501.lean#L566) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L824) · [20](江苏省实施《中华人民共和国教师法》办法.lean#L11) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L838) · [第 22 条 · 义务](行为规范001.lean#L939) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L680) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L867) · [第 26 条 · 可选办理方式](条文补录3101.lean#L852) · [第 27 条 · 两类引用要求核对](条文补录5201.lean#L882) · [第 28 条 · 义务](行为规范001.lean#L943) · [第 29 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 30 条 · 义务和选项分句分别核对](条文补录10301.lean#L172) · [第 31 条 · 义务](行为规范001.lean#L947) · [32](江苏省实施《中华人民共和国教师法》办法.lean#L28) · [第 33 条 · 两类引用要求核对](条文补录5201.lean#L897) · [第 34 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L177) · [第 36 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 37 条 · 同版引款前件](条文补录10201.lean#L102) · [第 38 条 · 责令事项核对](条文补录2601.lean#L124) · [第 39 条 · 机关承办候选逐项核对](条文补录6601.lean#L90) · [第 40 条 · 施行日](条文补录14202.lean#L1153) |
| [江苏省实施《中华人民共和国村民委员会组织法》办法](原文/江苏省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1001) · [第 2 条 · 并列措施记录核对](条文补录11101.lean#L46) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L469) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L544) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L154) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [第 7 条 · 条件与规范方向核对](条文补录7001.lean#L191) · [第 8 条 · 义务](行为规范006.lean#L76) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L198) · [第 10 条 · 义务](行为规范006.lean#L80) · [第 11 条 · 明示办理依据和办理记录](条文补录10901.lean#L318) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L215) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L641) · [14](江苏省实施《中华人民共和国村民委员会组织法》办法.lean#L11) · [第 15 条 · 比例下限](条文补录101.lean#L1439) · [第 16 条 · 义务](行为规范006.lean#L84) · [第 17 条 · 过半数](条文补录101.lean#L1454) · [18](江苏省实施《中华人民共和国村民委员会组织法》办法.lean#L33) · [第 19 条 · 年满周岁](条文补录101.lean#L1469) · [第 20 条 · 期限余量](数值规则.lean#L954) · [第 21 条 · 分项义务](条文补录302.lean#L33) · [第 22 条 · 年满周岁](条文补录101.lean#L1481) · [第 23 条 · 及时办理](条文补录1201.lean#L1573) · [第 24 条 · 分句条件义务](条文补录602.lean#L209) · [第 25 条 · 义务](行为规范006.lean#L88) · [第 26 条 · 并列义务](条文补录401.lean#L1731) · [第 27 条 · 条件义务](条文补录401.lean#L1744) · [第 28 条 · 列举前两项归类核对](条文补录6101.lean#L232) · [第 29 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L401) · [第 31 条 · 普遍禁止](条文补录701.lean#L1535) · [第 32 条 · 义务](行为规范006.lean#L92) · [第 33 条 · 各级职责](条文补录701.lean#L1548) · [第 34 条 · 县级以上职责](条文补录701.lean#L1561) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L305) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L319) · [第 38 条 · 责令事项核对](条文补录2601.lean#L138) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L698) · [第 40 条 · 施行日](条文补录14202.lean#L1167) |
| [江苏省实施《中华人民共和国森林法》办法](原文/江苏省实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832) | 39 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L194) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L311) · [第 4 条 · 并列两项任务](条文补录1101.lean#L1014) · [第 5 条 · 各级职责](条文补录701.lean#L1574) · [第 6 条 · 义务](行为规范006.lean#L99) · [第 7 条 · 可选决策程序](条文补录3101.lean#L866) · [第 8 条 · 义务](行为规范006.lean#L103) · [9](江苏省实施《中华人民共和国森林法》办法.lean#L11) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L555) · [第 11 条 · 前件合读与禁止行为](条文补录15302.lean#L497) · [第 12 条 · 期限余量](数值规则.lean#L968) · [第 13 条 · 义务](行为规范006.lean#L107) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L515) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L618) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L1586) · [第 17 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L72) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 19 条 · 可选办理方式](条文补录3101.lean#L880) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L912) · [第 21 条 · 条件禁止](条文补录401.lean#L1757) · [第 22 条 · 阶段义务](条文补录501.lean#L639) · [第 23 条 · 条件义务](条文补录401.lean#L1770) · [24](江苏省实施《中华人民共和国森林法》办法.lean#L31) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L470) · [第 26 条 · 各级职责](条文补录701.lean#L1587) · [第 27 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L134) · [第 28 条 · 分句条件禁止](条文补录602.lean#L222) · [第 29 条 · 列举的两种以上主体身份](条文补录31801.lean#L37) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 31 条 · 义务](行为规范006.lean#L111) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 33 条 · 日数余量](条文补录002.lean#L548) · [第 34 条 · 法律法规转致](条文补录1001.lean#L1378) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L1391) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1404) · [第 38 条 · 转引依据与办理记录](条文补录13501.lean#L122) · [第 39 条 · 施行日](条文补录14202.lean#L1181) |
| [江苏省实施《中华人民共和国母婴保健法》办法](原文/江苏省实施《中华人民共和国母婴保健法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1016) · [第 2 条 · 地域和事项](条文补录302.lean#L53) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 4 条 · 义务](行为规范006.lean#L118) · [第 5 条 · 职责分工事项](条文补录801.lean#L791) · [第 6 条 · 任一情形](条文补录002.lean#L566) · [第 7 条 · 各级职责](条文补录701.lean#L1600) · [第 8 条 · 前件合读与履行义务](条文补录15302.lean#L533) · [第 9 条 · 前件合读与履行义务](条文补录15302.lean#L551) · [第 10 条 · 事项与原文指定办理方](条文补录18801.lean#L249) · [第 12 条 · 义务](行为规范006.lean#L122) · [第 13 条 · 义务](行为规范006.lean#L126) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L283) · [第 15 条 · 义务](行为规范006.lean#L130) · [第 16 条 · 义务](行为规范006.lean#L134) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L317) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L546) · [19](江苏省实施《中华人民共和国母婴保健法》办法.lean#L11) · [第 20 条 · 列明范围的单向归入](条文补录19401.lean#L180) · [第 21 条 · 义务](行为规范006.lean#L138) · [第 22 条 · 义务](行为规范006.lean#L142) · [第 23 条 · 义务](行为规范006.lean#L146) · [第 24 条 · 义务](行为规范006.lean#L150) · [第 25 条 · 义务](行为规范006.lean#L154) · [第 26 条 · 明示主体的整句履行义务](条文补录14901.lean#L300) · [第 27 条 · 局部禁止事项与适用对象](条文补录21701.lean#L26) · [第 28 条 · 未满周岁](条文补录101.lean#L1493) · [第 29 条 · 义务](行为规范006.lean#L158) · [第 30 条 · 义务](行为规范006.lean#L162) · [第 32 条 · 明示途径核对](条文补录2701.lean#L467) · [33](江苏省实施《中华人民共和国母婴保健法》办法.lean#L35) · [第 34 条 · 义务](行为规范006.lean#L166) · [第 35 条 · 义务](行为规范006.lean#L170) · [第 36 条 · 义务](行为规范006.lean#L174) · [第 38 条 · 并列行为核对](条文补录2301.lean#L516) · [第 39 条 · 可选组织及规划](条文补录3101.lean#L894) · [第 40 条 · 制度建设动作核对](条文补录7201.lean#L296) · [第 41 条 · 罚款区间](数值规则.lean#L984) · [第 42 条 · 罚款上限](条文补录101.lean#L1505) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L371) · [第 44 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L30) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1417) · [第 46 条 · 处分对象与直接责任核对](条文补录8701.lean#L123) · [第 47 条 · 施行日](条文补录14202.lean#L1198) |
| [江苏省实施《中华人民共和国集会游行示威法》办法](原文/江苏省实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40) | 28 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L155) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L249) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L559) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [6](江苏省实施《中华人民共和国集会游行示威法》办法.lean#L11) · [第 7 条 · 禁止](行为规范006.lean#L181) · [8](江苏省实施《中华人民共和国集会游行示威法》办法.lean#L27) · [第 9 条 · 分句条件义务](条文补录602.lean#L235) · [第 10 条 · 立即办理](条文补录1201.lean#L1599) · [第 11 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L285) · [第 12 条 · 任一情形](条文补录002.lean#L582) · [第 13 条 · 任一情形](条文补录002.lean#L602) · [第 14 条 · 条件许可行为](条文补录901.lean#L1377) · [第 15 条 · 条件许可行为](条文补录901.lean#L1390) · [第 16 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L345) · [第 17 条 · 任一情形](条文补录002.lean#L619) · [第 18 条 · 并列分句核对义务与义务](条文补录16501.lean#L48) · [第 19 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L28) · [第 20 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L138) · [第 21 条 · 任一情形](条文补录002.lean#L636) · [第 23 条 · 首项核对列明范围](条文补录17501.lean#L138) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L812) · [第 25 条 · 追责前提及认定核对](条文补录13701.lean#L389) · [第 26 条 · 须事先取得批准](条文补录1301.lean#L949) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L634) · [第 28 条 · 施行日](条文补录14202.lean#L1212) |
| [江苏省实施宪法宣誓制度办法](原文/江苏省实施宪法宣誓制度办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd3d0573a96) | 10 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L173) · [2](江苏省实施宪法宣誓制度办法.lean#L11) · [第 4 条 · 组织实施主体](条文补录2201.lean#L168) · [第 5 条 · 组织实施主体](条文补录2201.lean#L181) · [6](江苏省实施宪法宣誓制度办法.lean#L42) · [第 7 条 · 组织实施主体](条文补录2201.lean#L194) · [第 8 条 · 组织实施主体](条文补录2201.lean#L207) · [第 9 条 · 可选委托、授权及邀请](条文补录3101.lean#L908) · [第 10 条 · 施行日](条文补录14202.lean#L1229) |
| [江苏省家庭农场促进条例](原文/江苏省家庭农场促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea47fc206ea) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1031) · [第 2 条 · 地域和事项](条文补录302.lean#L69) · [第 3 条 · 义务](行为规范006.lean#L188) · [第 4 条 · 依规办理核对](条文补录3801.lean#L208) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1040) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1552) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1566) · [第 8 条 · 义务](行为规范006.lean#L192) · [9](江苏省家庭农场促进条例.lean#L11) · [第 10 条 · 义务](行为规范006.lean#L196) · [第 11 条 · 义务](行为规范006.lean#L200) · [第 12 条 · 义务](行为规范006.lean#L204) · [第 13 条 · 可选事项正反记录核对](条文补录9701.lean#L832) · [第 14 条 · 义务](行为规范006.lean#L208) · [第 15 条 · 义务](行为规范006.lean#L212) · [第 16 条 · 义务](行为规范006.lean#L216) · [第 17 条 · 义务](行为规范006.lean#L220) · [第 18 条 · 义务](行为规范006.lean#L224) · [第 19 条 · 义务](行为规范006.lean#L228) · [第 20 条 · 义务](行为规范006.lean#L232) · [第 21 条 · 义务](行为规范006.lean#L236) · [第 22 条 · 鼓励事项](条文补录1501.lean#L1580) · [第 23 条 · 鼓励事项](条文补录1501.lean#L1594) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1455) · [第 25 条 · 义务](行为规范006.lean#L240) · [第 26 条 · 并列两项任务](条文补录1101.lean#L1053) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1608) · [28](江苏省家庭农场促进条例.lean#L27) · [第 29 条 · 义务](行为规范006.lean#L244) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1622) · [第 31 条 · 两项义务分句核对](条文补录4901.lean#L131) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1469) · [第 33 条 · 义务](行为规范006.lean#L248) · [第 34 条 · 义务](行为规范006.lean#L252) · [第 35 条 · 义务](行为规范006.lean#L256) · [第 36 条 · 义务](行为规范006.lean#L260) · [第 37 条 · 阶段义务](条文补录501.lean#L652) · [第 38 条 · 分项禁止](条文补录302.lean#L86) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1430) · [第 40 条 · 施行日](条文补录002.lean#L653) |
| [江苏省家庭教育促进条例](原文/江苏省家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5) | 48 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L264) · [第 2 条 · 地域和事项](条文补录302.lean#L108) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L212) · [第 5 条 · 义务](行为规范001.lean#L954) · [第 6 条 · 直接负责事项](条文补录801.lean#L806) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L192) · [第 8 条 · 逐年活动所在周核对](条文补录11301.lean#L11) · [9](江苏省家庭教育促进条例.lean#L11) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L852) · [第 11 条 · 两项义务分句核对](条文补录4901.lean#L148) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L487) · [第 13 条 · 分项义务](条文补录302.lean#L124) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L165) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 16 条 · 县级以上职责](条文补录701.lean#L1613) · [第 17 条 · 义务](行为规范001.lean#L958) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L1636) · [第 19 条 · 义务](行为规范001.lean#L962) · [第 20 条 · 义务](行为规范001.lean#L966) · [第 21 条 · 分项义务](条文补录302.lean#L144) · [第 22 条 · 义务](行为规范001.lean#L970) · [第 23 条 · 义务](行为规范001.lean#L974) · [第 24 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L1626) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L650) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [第 29 条 · 机构身份与应办事项记录](条文补录13401.lean#L172) · [30](江苏省家庭教育促进条例.lean#L27) · [第 31 条 · 及时办理](条文补录1201.lean#L1612) · [第 32 条 · 及时办理](条文补录1201.lean#L1625) · [第 33 条 · 鼓励事项](条文补录1501.lean#L1650) · [第 34 条 · 义务](行为规范001.lean#L978) · [第 35 条 · 义务](行为规范001.lean#L982) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [第 37 条 · 义务](行为规范001.lean#L986) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1664) · [第 39 条 · 并列行动分别核对](条文补录6001.lean#L265) · [第 40 条 · 鼓励事项](条文补录1501.lean#L1678) · [第 41 条 · 义务和义务分句分别核对](条文补录10301.lean#L188) · [第 42 条 · 及时办理](条文补录1201.lean#L1638) · [第 43 条 · 前件和对应事项之事实前提](条文补录19501.lean#L584) · [第 44 条 · 条件许可行为](条文补录901.lean#L1403) · [第 45 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L389) · [第 46 条 · 列举情形择一核对](条文补录4201.lean#L333) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L347) · [第 48 条 · 施行日](条文补录14202.lean#L1243) |
| [江苏省对台经济文化交流合作促进条例](原文/江苏省对台经济文化交流合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c612883b5a) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1046) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L263) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L569) · [第 4 条 · 同案履行及禁止核对](条文补录6001.lean#L280) · [第 5 条 · 义务](行为规范001.lean#L993) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L278) · [第 7 条 · 支持事项](条文补录1501.lean#L1692) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L927) · [9](江苏省对台经济文化交流合作促进条例.lean#L11) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L486) · [第 12 条 · 鼓励事项](条文补录1501.lean#L1706) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L942) · [第 14 条 · 鼓励事项](条文补录1501.lean#L1720) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1734) · [第 17 条 · 鼓励事项](条文补录1501.lean#L1748) · [第 18 条 · 可选申请及提议](条文补录3101.lean#L922) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1483) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L1497) · [第 21 条 · 主体许可行为](条文补录901.lean#L1416) · [第 22 条 · 主体许可行为](条文补录901.lean#L1429) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1511) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1525) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1539) · [第 26 条 · 主体许可行为](条文补录901.lean#L1442) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1553) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1762) · [第 29 条 · 支持事项](条文补录1501.lean#L1776) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1567) · [第 31 条 · 支持事项](条文补录1501.lean#L1790) · [第 32 条 · 支持事项](条文补录1501.lean#L1804) · [第 33 条 · 鼓励事项](条文补录1501.lean#L1818) · [第 34 条 · 主体许可行为](条文补录901.lean#L1455) · [第 36 条 · 可选行为记录](条文补录14824.lean#L50) · [第 37 条 · 条件许可行为](条文补录901.lean#L1468) · [第 38 条 · 支持事项](条文补录1501.lean#L1832) · [第 39 条 · 鼓励事项](条文补录1501.lean#L1846) · [第 40 条 · 同句分段核对可选行为与禁止](条文补录14825.lean#L30) · [第 42 条 · 逐项履行核对](条文补录4301.lean#L332) · [第 43 条 · 逐项权利行使核对](条文补录7901.lean#L95) · [44](江苏省对台经济文化交流合作促进条例.lean#L27) · [第 45 条 · 施行日](条文补录14202.lean#L1257) |
| [江苏省就业促进条例](原文/江苏省就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9) | 90 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1061) · [第 2 条 · 地域和事项](条文补录302.lean#L163) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L563) · [第 4 条 · 鼓励事项](条文补录1501.lean#L1860) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 6 条 · 义务](行为规范006.lean#L267) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L1639) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L207) · [第 9 条 · 义务](行为规范006.lean#L271) · [第 10 条 · 义务](行为规范006.lean#L275) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L1581) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L582) · [第 13 条 · 县级以上职责](条文补录701.lean#L1652) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1595) · [第 15 条 · 义务](行为规范006.lean#L279) · [16](江苏省就业促进条例.lean#L11) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L734) · [第 18 条 · 义务](行为规范006.lean#L283) · [第 19 条 · 义务](行为规范006.lean#L287) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L480) · [第 21 条 · 义务](行为规范006.lean#L291) · [第 22 条 · 义务](行为规范006.lean#L295) · [第 23 条 · 义务](行为规范006.lean#L299) · [第 24 条 · 义务](行为规范006.lean#L303) · [第 25 条 · 义务](行为规范006.lean#L307) · [第 26 条 · 义务](行为规范006.lean#L311) · [第 27 条 · 义务](行为规范006.lean#L315) · [第 28 条 · 义务](行为规范006.lean#L319) · [第 29 条 · 义务](行为规范006.lean#L323) · [第 30 条 · 义务](行为规范006.lean#L327) · [第 31 条 · 义务](行为规范006.lean#L331) · [第 32 条 · 前件合读与履行义务](条文补录15302.lean#L587) · [第 33 条 · 义务](行为规范006.lean#L335) · [第 34 条 · 义务](行为规范006.lean#L339) · [第 35 条 · 义务](行为规范006.lean#L343) · [第 36 条 · 依指定依据办理](条文补录1201.lean#L1651) · [第 37 条 · 义务](行为规范006.lean#L347) · [第 38 条 · 义务](行为规范006.lean#L351) · [第 39 条 · 义务](行为规范006.lean#L355) · [第 40 条 · 义务](行为规范006.lean#L359) · [第 41 条 · 义务](行为规范006.lean#L363) · [第 42 条 · 义务接收对象核对](条文补录2901.lean#L180) · [第 43 条 · 单独分句中的禁止行为](条文补录16401.lean#L335) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L872) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L975) · [48](江苏省就业促进条例.lean#L25) · [第 49 条 · 行动合法性核对](条文补录2501.lean#L572) · [第 50 条 · 义务](行为规范006.lean#L367) · [第 51 条 · 义务](行为规范006.lean#L371) · [第 52 条 · 单项政策用词核对](条文补录6401.lean#L599) · [第 53 条 · 义务](行为规范006.lean#L375) · [第 54 条 · 主体许可行为](条文补录901.lean#L1481) · [第 55 条 · 禁止行为](条文补录002.lean#L666) · [第 56 条 · 义务](行为规范006.lean#L379) · [第 57 条 · 县级以上职责](条文补录701.lean#L1665) · [第 58 条 · 义务](行为规范006.lean#L383) · [第 59 条 · 县级以上职责](条文补录701.lean#L1678) · [第 60 条 · 义务](行为规范006.lean#L387) · [第 61 条 · 义务](行为规范006.lean#L391) · [第 62 条 · 义务](行为规范006.lean#L395) · [第 63 条 · 可选行为记录](条文补录9901.lean#L734) · [第 64 条 · 义务](行为规范006.lean#L399) · [第 65 条 · 义务](行为规范006.lean#L403) · [第 66 条 · 建立与健全事项](条文补录1601.lean#L740) · [第 67 条 · 政策表述与事项](条文补录1901.lean#L1609) · [第 68 条 · 县级以上职责](条文补录701.lean#L1691) · [第 69 条 · 义务](行为规范006.lean#L407) · [第 70 条 · 义务](行为规范006.lean#L411) · [第 71 条 · 义务](行为规范006.lean#L415) · [第 72 条 · 协同原则与两端核对](条文补录7701.lean#L56) · [第 73 条 · 义务](行为规范006.lean#L419) · [第 74 条 · 义务](行为规范006.lean#L423) · [第 75 条 · 义务](行为规范006.lean#L427) · [第 76 条 · 按明文援引核对办理](条文补录9401.lean#L411) · [第 77 条 · 分句条件义务](条文补录602.lean#L248) · [第 78 条 · 义务](行为规范006.lean#L431) · [第 79 条 · 义务](行为规范006.lean#L435) · [第 80 条 · 义务](行为规范006.lean#L439) · [第 81 条 · 县级以上职责](条文补录701.lean#L1704) · [第 82 条 · 义务](行为规范006.lean#L443) · [第 83 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 84 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L753) · [第 85 条 · 刑事责任分支](条文补录1001.lean#L1443) · [第 86 条 · 处分对象与直接责任核对](条文补录8701.lean#L139) · [第 87 条 · 罚款区间](条文补录002.lean#L685) · [第 88 条 · 罚款区间](数值规则.lean#L997) · [第 89 条 · 刑事责任分支](条文补录1001.lean#L1456) · [第 90 条 · 施行日](条文补录14202.lean#L1271) |
| [江苏省工会劳动法律监督条例](原文/江苏省工会劳动法律监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf4111d71108) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1076) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L162) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L190) · [第 5 条 · 义务](行为规范006.lean#L450) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L716) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L684) · [第 8 条 · 条件许可行为](条文补录901.lean#L1494) · [第 9 条 · 分项义务](条文补录302.lean#L179) · [第 10 条 · 分项义务](条文补录302.lean#L199) · [第 11 条 · 可选委托、授权及邀请](条文补录3101.lean#L936) · [第 12 条 · 义务](行为规范006.lean#L454) · [第 13 条 · 单独分句中的履行义务](条文补录16401.lean#L353) · [14](江苏省工会劳动法律监督条例.lean#L11) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L892) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L206) · [第 17 条 · 分句条件义务](条文补录602.lean#L261) · [第 18 条 · 听取职责核对](条文补录2801.lean#L572) · [第 19 条 · 可选办理方式](条文补录3101.lean#L950) · [第 20 条 · 工作日数余量](条文补录002.lean#L698) · [第 21 条 · 条件授权分支核对](条文补录3701.lean#L642) · [22](江苏省工会劳动法律监督条例.lean#L30) · [第 23 条 · 工作日数余量](条文补录002.lean#L712) · [第 24 条 · 阶段义务](条文补录501.lean#L665) · [第 25 条 · 义务](行为规范006.lean#L458) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L504) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L372) · [第 28 条 · 罚款区间](数值规则.lean#L1010) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L1469) · [第 30 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L407) · [第 31 条 · 责令事项核对](条文补录2601.lean#L152) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L210) · [第 33 条 · 施行日](条文补录14202.lean#L1285) |
| [江苏省工资支付条例](原文/江苏省工资支付条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a) | 65 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L282) · [第 2 条 · 规定要求核对](条文补录1401.lean#L780) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L766) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L295) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L867) · [第 6 条 · 前件合读与履行义务](条文补录15302.lean#L605) · [第 7 条 · 分项义务](条文补录302.lean#L219) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L348) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L700) · [第 10 条 · 分句前提与独立义务核查](条文补录19701.lean#L45) · [11](江苏省工资支付条例.lean#L11) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L912) · [第 13 条 · 义务](行为规范006.lean#L465) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L390) · [第 15 条 · 完整引文语境下的履行义务](条文补录17801.lean#L191) · [第 16 条 · 与字限定与同案行为核对](条文补录8101.lean#L221) · [第 17 条 · 义务](行为规范006.lean#L469) · [第 18 条 · 义务](行为规范006.lean#L473) · [第 19 条 · 工作日数余量](条文补录002.lean#L726) · [第 20 条 · 数量上限](条文补录101.lean#L1521) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L656) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L430) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L603) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L670) · [第 25 条 · 前件和对应事项之事实前提](条文补录19501.lean#L602) · [第 26 条 · 任一情形](条文补录002.lean#L740) · [第 27 条 · 前件合读与禁止行为](条文补录15302.lean#L623) · [第 29 条 · 阶段义务](条文补录501.lean#L678) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L589) · [第 31 条 · 分句条件义务](条文补录602.lean#L274) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L620) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L521) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L716) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L606) · [第 36 条 · 期限余量](数值规则.lean#L1026) · [37](江苏省工资支付条例.lean#L29) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L619) · [第 39 条 · 日数余量](条文补录002.lean#L756) · [第 40 条 · 条件义务](条文补录401.lean#L1783) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L932) · [第 42 条 · 前件和对应事项之事实前提](条文补录19501.lean#L638) · [第 43 条 · 义务](行为规范006.lean#L477) · [第 44 条 · 日数余量](条文补录002.lean#L770) · [第 45 条 · 并列两项任务](条文补录1101.lean#L1079) · [第 46 条 · 义务](行为规范006.lean#L481) · [第 47 条 · 条件授权分支核对](条文补录3701.lean#L684) · [第 48 条 · 及时办理](条文补录1201.lean#L1664) · [第 49 条 · 任一情形](条文补录002.lean#L784) · [第 50 条 · 可选事项正反记录核对](条文补录9701.lean#L952) · [第 51 条 · 条件授权分支核对](条文补录3701.lean#L698) · [第 52 条 · 分句条件义务](条文补录602.lean#L287) · [第 53 条 · 按引导语核对前两项的归属](条文补录16301.lean#L623) · [第 54 条 · 罚款区间](条文补录002.lean#L803) · [第 55 条 · 条件许可行为](条文补录901.lean#L1507) · [第 56 条 · 罚款区间](条文补录002.lean#L817) · [第 57 条 · 罚款区间](条文补录002.lean#L830) · [第 58 条 · 罚款区间](条文补录002.lean#L843) · [第 59 条 · 任一情形](条文补录002.lean#L856) · [第 60 条 · 按引导语核对前两项的归属](条文补录16301.lean#L640) · [第 61 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 62 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 63 条 · 按引导语核对前两项的归属](条文补录16301.lean#L657) · [第 64 条 · 条件义务](条文补录401.lean#L1796) · [第 65 条 · 施行日](条文补录14202.lean#L1299) |
| [江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例](原文/江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99e0b0182edd897593ac4) | 19 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L300) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L972) · [第 3 条 · 分项义务](条文补录302.lean#L239) · [第 4 条 · 清单职责适用](条文补录2001.lean#L83) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L118) · [6](江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例.lean#L11) · [第 7 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 8 条 · 所据情况和办理记录](条文补录10901.lean#L335) · [9](江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例.lean#L27) · [第 10 条 · 同一记录可选事项核对](条文补录6701.lean#L635) · [第 11 条 · 分句条件义务](条文补录602.lean#L300) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L779) · [第 13 条 · 主体许可行为](条文补录901.lean#L1520) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L585) · [16](江苏省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例.lean#L41) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L732) · [第 18 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L244) · [第 19 条 · 施行日](条文补录14202.lean#L1313) |
| [江苏省广告条例](原文/江苏省广告条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1091) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L277) · [第 3 条 · 义务](行为规范006.lean#L488) · [第 4 条 · 职责分工事项](条文补录801.lean#L821) · [第 5 条 · 对应履行行为与禁止行为](条文补录9501.lean#L75) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L416) · [第 7 条 · 适用语境与履行义务](条文补录14832.lean#L28) · [第 8 条 · 规定要求核对](条文补录1401.lean#L793) · [第 9 条 · 规定要求核对](条文补录1401.lean#L806) · [第 10 条 · 按项核对明列禁止](条文补录9301.lean#L420) · [第 11 条 · 任一情形](条文补录002.lean#L873) · [第 12 条 · 前件合读与禁止行为](条文补录15302.lean#L641) · [第 13 条 · 明确适用的标准或规范](条文补录25501.lean#L57) · [第 14 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L658) · [第 16 条 · 规定要求核对](条文补录1401.lean#L819) · [第 17 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 18 条 · 分项义务](条文补录302.lean#L260) · [第 19 条 · 依法履行事项核对](条文补录5501.lean#L96) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L585) · [第 21 条 · 签署事项核对](条文补录3001.lean#L142) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L792) · [第 23 条 · 公示公开要求](条文补录2401.lean#L284) · [第 24 条 · 禁止行为与对象同案核对](条文补录7601.lean#L748) · [第 25 条 · 条件义务](条文补录401.lean#L1809) · [第 26 条 · 条件下的两项义务](条文补录602.lean#L313) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L538) · [第 28 条 · 义务](行为规范006.lean#L492) · [第 29 条 · 任一情形](条文补录002.lean#L894) · [第 30 条 · 条件禁止](条文补录401.lean#L1822) · [第 31 条 · 及时办理](条文补录1201.lean#L1677) · [第 32 条 · 义务](行为规范006.lean#L496) · [第 33 条 · 义务](行为规范006.lean#L500) · [第 34 条 · 主体许可行为](条文补录901.lean#L1533) · [第 35 条 · 主体许可行为](条文补录901.lean#L1546) · [36](江苏省广告条例.lean#L11) · [第 37 条 · 义务](行为规范006.lean#L504) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1874) · [39](江苏省广告条例.lean#L29) · [第 40 条 · 条件义务](条文补录402.lean#L15) · [第 41 条 · 可选组织及规划](条文补录3101.lean#L964) · [第 42 条 · 分项义务](条文补录302.lean#L281) · [第 43 条 · 分项义务](条文补录302.lean#L301) · [第 44 条 · 工作日数余量](条文补录002.lean#L915) · [第 45 条 · 列举前两项归类核对](条文补录6101.lean#L249) · [第 46 条 · 工作日数余量](条文补录002.lean#L929) · [第 47 条 · 阶段义务](条文补录501.lean#L691) · [第 48 条 · 行动与明示依据核对](条文补录2501.lean#L598) · [第 49 条 · 义务](行为规范006.lean#L508) · [第 50 条 · 建立或设立事项](条文补录1601.lean#L805) · [第 51 条 · 条件义务](条文补录402.lean#L28) · [第 52 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L666) · [第 54 条 · 责令事项及前提核对](条文补录13701.lean#L407) · [第 55 条 · 责令停止事项核对](条文补录14809.lean#L26) · [第 56 条 · 罚款区间](数值规则.lean#L1039) · [第 57 条 · 罚款区间](条文补录002.lean#L944) · [第 58 条 · 罚款区间](条文补录002.lean#L957) · [第 59 条 · 按引导语核对前两项的归属](条文补录16301.lean#L674) · [第 60 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L504) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L1482) · [第 62 条 · 施行日](条文补录14202.lean#L1327) |
| [江苏省广播电视管理条例](原文/江苏省广播电视管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1106) · [第 2 条 · 地域和事项](条文补录302.lean#L319) · [第 3 条 · 义务](行为规范006.lean#L515) · [第 4 条 · 直接负责事项](条文补录801.lean#L836) · [第 5 条 · 义务](行为规范006.lean#L519) · [第 6 条 · 义务](行为规范006.lean#L523) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L408) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L957) · [第 9 条 · 规定要求核对](条文补录1401.lean#L832) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 11 条 · 并列行为核对](条文补录2301.lean#L530) · [第 12 条 · 并列禁止记录核对](条文补录10101.lean#L192) · [第 13 条 · 义务](行为规范006.lean#L527) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L1690) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L704) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L1703) · [17](江苏省广播电视管理条例.lean#L11) · [第 18 条 · 条件义务](条文补录402.lean#L41) · [第 19 条 · 义务接收对象核对](条文补录2901.lean#L194) · [第 20 条 · 条件义务](条文补录402.lean#L54) · [第 21 条 · 义务](行为规范006.lean#L531) · [第 22 条 · 禁止](行为规范006.lean#L535) · [第 23 条 · 并列行为核对](条文补录2301.lean#L544) · [24](江苏省广播电视管理条例.lean#L27) · [第 25 条 · 日数余量](条文补录002.lean#L970) · [第 26 条 · 义务](行为规范006.lean#L539) · [第 27 条 · 数量下限](条文补录101.lean#L1536) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L712) · [第 29 条 · 义务限定核对·原则要求](条文补录10001.lean#L306) · [第 30 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L691) · [第 31 条 · 禁止事项正反记录核对](条文补录9701.lean#L992) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1092) · [第 33 条 · 立即办理](条文补录1201.lean#L1716) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L1729) · [第 35 条 · 两类引用要求核对](条文补录5201.lean#L972) · [第 36 条 · 明确事项核对](条文补录3001.lean#L155) · [第 37 条 · 直接负责事项](条文补录801.lean#L851) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L1742) · [第 39 条 · 义务](行为规范006.lean#L543) · [第 40 条 · 义务](行为规范006.lean#L547) · [第 41 条 · 义务](行为规范006.lean#L551) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L1495) · [第 43 条 · 罚款区间](数值规则.lean#L1052) · [第 44 条 · 罚款区间](条文补录002.lean#L984) · [第 45 条 · 罚款区间](条文补录002.lean#L997) · [第 46 条 · 罚款区间](条文补录002.lean#L1010) · [第 47 条 · 罚款区间](条文补录002.lean#L1023) · [第 48 条 · 罚款区间](条文补录002.lean#L1036) · [第 49 条 · 罚款区间](条文补录002.lean#L1050) · [第 50 条 · 罚款区间](条文补录002.lean#L1066) · [第 51 条 · 责令改正事项核对](条文补录8901.lean#L71) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L1508) · [第 53 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 54 条 · 施行日](条文补录14202.lean#L1341) |
| [江苏省建筑市场管理条例](原文/江苏省建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552) | 55 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L191) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L222) · [第 3 条 · 县级以上职责](条文补录701.lean#L1717) · [第 4 条 · 前件和对应事项之事实前提](条文补录19501.lean#L656) · [第 5 条 · 职责分工事项](条文补录801.lean#L866) · [第 6 条 · 两项禁止](条文补录602.lean#L326) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L764) · [第 8 条 · 分句条件义务](条文补录602.lean#L339) · [9](江苏省建筑市场管理条例.lean#L11) · [第 10 条 · 依规办理核对](条文补录3801.lean#L236) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L1012) · [第 12 条 · 分项禁止](条文补录302.lean#L335) · [第 13 条 · 任一情形](条文补录002.lean#L1079) · [第 14 条 · 任一情形](条文补录002.lean#L1097) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L1755) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L659) · [第 17 条 · 阶段义务](条文补录501.lean#L717) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L708) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L364) · [第 20 条 · 阶段义务](条文补录501.lean#L730) · [第 21 条 · 分项禁止](条文补录302.lean#L362) · [第 22 条 · 义务与禁止](条文补录602.lean#L352) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L493) · [第 24 条 · 分项禁止](条文补录302.lean#L386) · [第 25 条 · 阶段禁止](条文补录501.lean#L743) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L437) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L454) · [第 28 条 · 分句条件义务](条文补录602.lean#L365) · [第 29 条 · 事项发生阶段核对](条文补录7001.lean#L206) · [第 30 条 · 义务](行为规范006.lean#L558) · [第 31 条 · 可选办理方式](条文补录3101.lean#L978) · [第 32 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 34 条 · 可选行为及其限定核对](条文补录7601.lean#L780) · [35](江苏省建筑市场管理条例.lean#L28) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L228) · [第 37 条 · 制度运行与推行核对](条文补录7201.lean#L311) · [第 38 条 · 义务](行为规范006.lean#L562) · [第 39 条 · 义务](行为规范006.lean#L566) · [第 40 条 · 义务](行为规范006.lean#L570) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L651) · [第 42 条 · 义务](行为规范006.lean#L574) · [第 43 条 · 机构身份与应办事项记录](条文补录13401.lean#L208) · [第 44 条 · 禁止](行为规范006.lean#L578) · [第 45 条 · 义务](行为规范006.lean#L582) · [第 46 条 · 已有规定转致核对](条文补录3301.lean#L124) · [第 47 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L46) · [第 48 条 · 罚款区间](数值规则.lean#L1065) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L682) · [第 50 条 · 罚款区间](条文补录002.lean#L1116) · [第 51 条 · 完整前件与可选分支](条文补录14808.lean#L45) · [第 52 条 · 罚款区间](条文补录002.lean#L1129) · [第 53 条 · 司法机关追究分支](条文补录1001.lean#L1521) · [第 54 条 · 条件许可行为](条文补录901.lean#L1559) · [第 55 条 · 施行日](条文补录14202.lean#L1355) |
| [江苏省开发区条例](原文/江苏省开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5aad95e059e) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1121) · [第 2 条 · 地域和事项](条文补录302.lean#L406) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L326) · [第 4 条 · 职责分工事项](条文补录801.lean#L881) · [第 5 条 · 规划方案核对](条文补录1401.lean#L845) · [第 6 条 · 义务](行为规范001.lean#L1000) · [第 7 条 · 义务](行为规范001.lean#L1004) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L1888) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L734) · [10](江苏省开发区条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L1008) · [第 12 条 · 条件义务](条文补录402.lean#L67) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L351) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L818) · [第 16 条 · 鼓励事项](条文补录1501.lean#L1902) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L796) · [第 18 条 · 条件下的两项义务](条文补录602.lean#L378) · [第 19 条 · 义务](行为规范001.lean#L1012) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L752) · [第 21 条 · 义务](行为规范001.lean#L1016) · [第 22 条 · 支持事项](条文补录1501.lean#L1916) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1623) · [第 24 条 · 逐项分工核对](条文补录4301.lean#L380) · [第 25 条 · 两类引用要求核对](条文补录5201.lean#L987) · [第 26 条 · 义务](行为规范001.lean#L1020) · [第 27 条 · 义务](行为规范001.lean#L1024) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L726) · [第 29 条 · 义务](行为规范001.lean#L1028) · [第 30 条 · 义务](行为规范001.lean#L1032) · [第 31 条 · 义务](行为规范001.lean#L1036) · [第 32 条 · 支持事项](条文补录1501.lean#L1930) · [第 33 条 · 并列两项任务](条文补录1101.lean#L1105) · [34](江苏省开发区条例.lean#L27) · [第 35 条 · 义务](行为规范001.lean#L1040) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1637) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1944) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L831) · [第 39 条 · 可选办理依据核对](条文补录6301.lean#L42) · [第 40 条 · 禁止](行为规范001.lean#L1044) · [第 41 条 · 义务](行为规范001.lean#L1048) · [第 42 条 · 禁止](行为规范001.lean#L1052) · [第 43 条 · 可选参照与事项核对](条文补录8501.lean#L291) · [第 44 条 · 施行日](条文补录14202.lean#L1369) |
| [江苏省征兵工作条例](原文/江苏省征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71e80f844306) | 34 | [第 1 条 · 所引规范类别与依据范围](条文补录31701.lean#L84) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L95) · [第 4 条 · 义务](行为规范006.lean#L589) · [第 5 条 · 前件合读与履行义务](条文补录15302.lean#L677) · [第 6 条 · 单独分句中的选择办理](条文补录16401.lean#L371) · [第 7 条 · 义务](行为规范006.lean#L593) · [第 8 条 · 并列行为核对](条文补录2301.lean#L558) · [第 9 条 · 年满周岁](条文补录101.lean#L1547) · [第 11 条 · 阶段义务](条文补录501.lean#L756) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L698) · [13](江苏省征兵工作条例.lean#L11) · [第 14 条 · 数量下限](条文补录101.lean#L1559) · [第 15 条 · 阶段义务](条文补录501.lean#L769) · [第 16 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L96) · [第 17 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L113) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L695) · [第 19 条 · 比例下限](条文补录101.lean#L1572) · [第 20 条 · 所引规范类别与依据范围](条文补录31701.lean#L99) · [第 22 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 23 条 · 义务](行为规范006.lean#L597) · [第 24 条 · 义务](行为规范006.lean#L601) · [第 25 条 · 义务与禁止](条文补录602.lean#L391) · [第 26 条 · 义务](行为规范006.lean#L605) · [第 27 条 · 法律法规转致](条文补录1001.lean#L1534) · [第 28 条 · 罚款区间](数值规则.lean#L1078) · [第 29 条 · 罚款区间](条文补录002.lean#L1142) · [第 30 条 · 罚款区间](条文补录002.lean#L1156) · [第 31 条 · 罚款区间](条文补录002.lean#L1172) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 33 条 · 同级机关与参照层级的匹配](条文补录30401.lean#L63) · [第 34 条 · 施行日](条文补录002.lean#L1190) |
| [江苏省循环经济促进条例](原文/江苏省循环经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1136) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L305) · [第 3 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L327) · [第 4 条 · 县级以上职责](条文补录701.lean#L1730) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L352) · [第 6 条 · 义务](行为规范006.lean#L612) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 8 条 · 条件下的两项义务](条文补录602.lean#L404) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L506) · [第 10 条 · 义务](行为规范006.lean#L616) · [第 11 条 · 义务](行为规范006.lean#L620) · [第 12 条 · 指定主体共同办理的核对](条文补录13901.lean#L503) · [第 13 条 · 义务](行为规范006.lean#L624) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L431) · [第 15 条 · 义务](行为规范006.lean#L628) · [第 16 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L156) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 18 条 · 义务](行为规范006.lean#L632) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1651) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1958) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L812) · [第 22 条 · 规划方案核对](条文补录1401.lean#L858) · [第 23 条 · 义务](行为规范006.lean#L636) · [第 24 条 · 义务](行为规范006.lean#L640) · [第 25 条 · 规定要求核对](条文补录1401.lean#L871) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 27 条 · 办理要求中的列举方式核对](条文补录9001.lean#L131) · [第 28 条 · 义务](行为规范006.lean#L644) · [第 29 条 · 义务](行为规范006.lean#L648) · [第 30 条 · 义务](行为规范006.lean#L652) · [第 31 条 · 鼓励事项](条文补录1502.lean#L12) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1118) · [第 33 条 · 义务](行为规范006.lean#L656) · [第 34 条 · 义务](行为规范006.lean#L660) · [第 35 条 · 分句条件义务](条文补录602.lean#L417) · [第 36 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 37 条 · 义务](行为规范006.lean#L664) · [第 38 条 · 义务](行为规范006.lean#L668) · [第 39 条 · 义务](行为规范006.lean#L672) · [第 40 条 · 鼓励事项](条文补录1502.lean#L26) · [第 41 条 · 条件义务](条文补录402.lean#L80) · [第 42 条 · 鼓励事项](条文补录1502.lean#L40) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L844) · [第 44 条 · 鼓励事项](条文补录1502.lean#L54) · [第 45 条 · 义务](行为规范006.lean#L676) · [第 46 条 · 义务](行为规范006.lean#L680) · [第 47 条 · 义务](行为规范006.lean#L684) · [第 48 条 · 义务](行为规范006.lean#L688) · [第 49 条 · 义务](行为规范006.lean#L692) · [第 50 条 · 支持事项](条文补录1502.lean#L68) · [第 51 条 · 条件义务](条文补录402.lean#L93) · [第 52 条 · 义务](行为规范006.lean#L696) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1547) · [54](江苏省循环经济促进条例.lean#L11) · [第 55 条 · 同版引款前件](条文补录10201.lean#L120) · [第 56 条 · 责令事项及前提核对](条文补录13701.lean#L425) · [57](江苏省循环经济促进条例.lean#L31) · [第 58 条 · 罚款区间](条文补录002.lean#L1203) · [第 59 条 · 罚款区间](条文补录002.lean#L1216) · [第 60 条 · 罚款区间](数值规则.lean#L1091) · [第 61 条 · 施行日](条文补录14202.lean#L1383) |
| [江苏省志愿服务条例](原文/江苏省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1151) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L319) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L667) · [第 5 条 · 义务](行为规范001.lean#L1059) · [第 6 条 · 义务](行为规范001.lean#L1063) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L828) · [第 8 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 9 条 · 鼓励与支持事项](条文补录1502.lean#L82) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 11 条 · 普遍禁止](条文补录701.lean#L1743) · [第 12 条 · 逐项权利核对](条文补录4301.lean#L396) · [第 13 条 · 分项义务](条文补录302.lean#L423) · [第 14 条 · 主体许可行为](条文补录901.lean#L1572) · [第 15 条 · 分项义务](条文补录302.lean#L445) · [第 16 条 · 义务](行为规范001.lean#L1067) · [第 17 条 · 义务](行为规范001.lean#L1071) · [第 18 条 · 主体许可行为](条文补录901.lean#L1585) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L446) · [第 20 条 · 普遍禁止](条文补录701.lean#L1756) · [第 21 条 · 工作措施与目标分列核对](条文补录15004.lean#L50) · [第 22 条 · 两项措施逐项核对](条文补录10401.lean#L886) · [第 23 条 · 义务](行为规范001.lean#L1075) · [第 24 条 · 义务](行为规范001.lean#L1079) · [第 25 条 · 会同办理](条文补录1201.lean#L1768) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 27 条 · 及时办理](条文补录1201.lean#L1781) · [第 28 条 · 主体许可行为](条文补录901.lean#L1598) · [29](江苏省志愿服务条例.lean#L11) · [第 30 条 · 单类引用要求核对](条文补录5201.lean#L1002) · [第 31 条 · 适用语境与选择办理](条文补录13801.lean#L555) · [第 32 条 · 鼓励事项](条文补录1502.lean#L96) · [第 33 条 · 义务](行为规范001.lean#L1083) · [第 34 条 · 义务](行为规范001.lean#L1087) · [第 35 条 · 鼓励与支持事项](条文补录1502.lean#L110) · [第 36 条 · 主体许可行为](条文补录901.lean#L1611) · [第 37 条 · 阶段义务](条文补录501.lean#L782) · [第 38 条 · 可选办理依据核对](条文补录6301.lean#L74) · [第 39 条 · 主体许可行为](条文补录901.lean#L1624) · [第 40 条 · 鼓励事项](条文补录1502.lean#L124) · [第 41 条 · 鼓励事项](条文补录1502.lean#L138) · [第 42 条 · 分句条件义务](条文补录602.lean#L430) · [第 43 条 · 前件和对应事项之同时办理](条文补录19501.lean#L674) · [第 44 条 · 前件和对应事项之事实前提](条文补录19501.lean#L692) · [第 45 条 · 指定主体共同办理的核对](条文补录14821.lean#L27) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L1560) · [第 47 条 · 责令事项核对](条文补录2601.lean#L166) · [48](江苏省志愿服务条例.lean#L36) · [第 49 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L521) · [第 51 条 · 义务](行为规范001.lean#L1091) · [第 52 条 · 明示办理依据和办理记录](条文补录10901.lean#L369) · [第 53 条 · 按参照援引核对办理](条文补录9401.lean#L449) · [第 54 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 55 条 · 施行日](条文补录14202.lean#L1397) |
| [江苏省惩治生产销售假冒伪劣商品行为条例](原文/江苏省惩治生产销售假冒伪劣商品行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L318) · [第 2 条 · 地域和事项](条文补录302.lean#L470) · [第 3 条 · 义务](行为规范006.lean#L703) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L598) · [5](江苏省惩治生产销售假冒伪劣商品行为条例.lean#L11) · [第 6 条 · 任一情形](条文补录002.lean#L1230) · [第 7 条 · 任一情形](条文补录002.lean#L1254) · [第 8 条 · 任一情形](条文补录002.lean#L1272) · [第 9 条 · 前件和对应事项之事实前提](条文补录19501.lean#L710) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L675) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L692) · [第 12 条 · 普遍禁止](条文补录701.lean#L1769) · [第 13 条 · 日数余量](条文补录002.lean#L1292) · [第 14 条 · 条件义务](条文补录402.lean#L106) · [第 15 条 · 期限余量](数值规则.lean#L1104) · [第 16 条 · 日数余量](条文补录002.lean#L1305) · [第 17 条 · 分句条件义务](条文补录602.lean#L443) · [第 18 条 · 义务](行为规范006.lean#L707) · [第 19 条 · 责令事项及前提核对](条文补录13701.lean#L443) · [第 20 条 · 罚款区间](条文补录002.lean#L1318) · [第 21 条 · 罚款区间](条文补录002.lean#L1332) · [第 22 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L47) · [第 23 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L120) · [第 24 条 · 处理依据转引核对](条文补录13701.lean#L461) · [第 25 条 · 完整引文语境下的履行义务](条文补录17801.lean#L209) · [第 26 条 · 另有规定援引核对](条文补录8001.lean#L296) · [第 27 条 · 列举行为处分核对](条文补录3401.lean#L124) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1573) · [第 29 条 · 完整前件与应办分支](条文补录13201.lean#L198) · [30](江苏省惩治生产销售假冒伪劣商品行为条例.lean#L36) · [第 31 条 · 向字限定与同案行为核对](条文补录8101.lean#L236) · [第 32 条 · 条件许可行为](条文补录901.lean#L1637) · [第 33 条 · 前件和对应事项之事实前提](条文补录19501.lean#L728) · [第 34 条 · 施行日](条文补录14202.lean#L1411) |
| [江苏省招标投标条例](原文/江苏省招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1166) · [第 2 条 · 地域和事项](条文补录302.lean#L486) · [第 3 条 · 并列原则核对](条文补录1401.lean#L884) · [第 4 条 · 遵守执行核对](条文补录3801.lean#L250) · [第 5 条 · 完整前件与适用依据分支](条文补录13201.lean#L215) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L326) · [第 7 条 · 规定要求核对](条文补录1401.lean#L897) · [第 8 条 · 条内完整释义与用语一致性](条文补录19401.lean#L202) · [第 9 条 · 及时办理](条文补录1201.lean#L1794) · [第 10 条 · 任一情形](条文补录002.lean#L1348) · [第 11 条 · 首项核对列明范围](条文补录17501.lean#L159) · [第 12 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L348) · [第 13 条 · 前件和对应事项之事前办理](条文补录19501.lean#L746) · [第 14 条 · 主体许可行为](条文补录901.lean#L1650) · [第 15 条 · 数量上限](条文补录101.lean#L1589) · [第 16 条 · 两项禁止](条文补录602.lean#L456) · [第 17 条 · 义务](行为规范006.lean#L714) · [第 18 条 · 鼓励事项](条文补录1502.lean#L152) · [第 19 条 · 禁止行为](条文补录002.lean#L1364) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L1665) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L572) · [第 22 条 · 条件义务](条文补录402.lean#L119) · [第 23 条 · 可选办理方式](条文补录3101.lean#L992) · [第 24 条 · 及时办理](条文补录1201.lean#L1807) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L1679) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L471) · [第 27 条 · 条件下的两项义务](条文补录602.lean#L469) · [第 28 条 · 鼓励事项](条文补录1502.lean#L166) · [第 29 条 · 数量下限](条文补录101.lean#L1601) · [第 30 条 · 分句条件禁止](条文补录602.lean#L482) · [第 31 条 · 可选行为及其限定核对](条文补录7601.lean#L844) · [第 32 条 · 条件义务](条文补录402.lean#L132) · [第 33 条 · 条件义务](条文补录402.lean#L145) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L764) · [第 35 条 · 列举情形之一](条文补录302.lean#L502) · [第 36 条 · 数量下限](条文补录101.lean#L1613) · [第 37 条 · 并列义务](条文补录402.lean#L158) · [第 38 条 · 逐项权利核对](条文补录4301.lean#L412) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 40 条 · 禁止行为](条文补录002.lean#L1384) · [第 41 条 · 任一情形](条文补录002.lean#L1404) · [第 42 条 · 普遍禁止](条文补录701.lean#L1782) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 44 条 · 清单义务适用](条文补录2001.lean#L97) · [第 45 条 · 清单义务适用](条文补录2001.lean#L111) · [第 46 条 · 义务](行为规范006.lean#L718) · [第 47 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L181) · [第 48 条 · 禁止行为](条文补录002.lean#L1424) · [第 49 条 · 任一情形](条文补录002.lean#L1448) · [第 50 条 · 按项核对办理规定](条文补录9301.lean#L488) · [第 51 条 · 可选行为记录](条文补录9901.lean#L753) · [第 52 条 · 单项禁止记录核对](条文补录10101.lean#L212) · [第 53 条 · 条件义务](条文补录402.lean#L171) · [第 54 条 · 两项禁止](条文补录602.lean#L495) · [第 55 条 · 日数余量](条文补录002.lean#L1465) · [第 56 条 · 分句条件义务](条文补录602.lean#L508) · [第 57 条 · 日数余量](条文补录002.lean#L1480) · [第 58 条 · 期限余量](数值规则.lean#L1117) · [第 59 条 · 及时办理](条文补录1201.lean#L1820) · [第 60 条 · 择一事由的触发](条文补录12801.lean#L97) · [第 61 条 · 义务](行为规范006.lean#L722) · [第 62 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 63 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 64 条 · 义务](行为规范006.lean#L726) · [65](江苏省招标投标条例.lean#L11) · [第 66 条 · 任一情形](条文补录002.lean#L1493) · [第 67 条 · 任一情形](条文补录002.lean#L1512) · [第 68 条 · 按项核对明列职责](条文补录9301.lean#L505) · [第 69 条 · 前件合读与选择办理](条文补录15302.lean#L713) · [第 70 条 · 禁止行为](条文补录002.lean#L1530) · [第 71 条 · 义务](行为规范006.lean#L730) · [第 72 条 · 法律行政法规转致](条文补录1001.lean#L1586) · [第 73 条 · 罚款区间](条文补录002.lean#L1547) · [第 74 条 · 罚款区间](条文补录002.lean#L1560) · [第 75 条 · 罚款区间](条文补录002.lean#L1573) · [第 76 条 · 责令改正事项核对](条文补录8901.lean#L86) · [第 77 条 · 罚款区间](条文补录002.lean#L1586) · [第 78 条 · 刑事责任分支](条文补录1001.lean#L1599) · [第 79 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L138) · [80](江苏省招标投标条例.lean#L27) · [第 81 条 · 前件和对应事项之事实前提](条文补录19501.lean#L782) · [第 82 条 · 施行日](条文补录14202.lean#L1425) |
| [江苏省推进长三角区域社会保障卡居民服务一卡通规定](原文/江苏省推进长三角区域社会保障卡居民服务一卡通规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76) | 26 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L173) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L905) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L341) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L601) · [第 6 条 · 义务](行为规范001.lean#L1098) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L589) · [第 8 条 · 义务](行为规范001.lean#L1102) · [第 9 条 · 会同办理](条文补录1202.lean#L13) · [10](江苏省推进长三角区域社会保障卡居民服务一卡通规定.lean#L11) · [第 11 条 · 前件合读与选择办理](条文补录15302.lean#L731) · [第 12 条 · 前件和对应事项之事后办理](条文补录19501.lean#L800) · [13](江苏省推进长三角区域社会保障卡居民服务一卡通规定.lean#L33) · [第 14 条 · 可选行为记录](条文补录9901.lean#L772) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1693) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L620) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L639) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L1707) · [第 19 条 · 依法履行事项核对](条文补录5501.lean#L110) · [第 20 条 · 并列五项任务](条文补录1101.lean#L1131) · [第 21 条 · 义务限定核对·所涉对象](条文补录10001.lean#L369) · [第 22 条 · 义务](行为规范001.lean#L1106) · [第 23 条 · 追责前提及认定核对](条文补录13701.lean#L479) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L1612) · [第 25 条 · 列明手段与对应事项核对](条文补录9001.lean#L146) · [第 26 条 · 施行日](条文补录14202.lean#L1439) |
| [江苏省收费公路管理条例](原文/江苏省收费公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e) | 59 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L209) · [第 2 条 · 地域和事项](条文补录302.lean#L522) · [第 3 条 · 义务](行为规范006.lean#L737) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L160) · [第 5 条 · 县级以上职责](条文补录701.lean#L1795) · [第 6 条 · 义务](行为规范006.lean#L741) · [第 7 条 · 条件义务](条文补录402.lean#L184) · [第 8 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L611) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L118) · [第 11 条 · 可选决策程序](条文补录3101.lean#L1006) · [第 12 条 · 数量上限](条文补录101.lean#L1626) · [第 13 条 · 义务](行为规范006.lean#L745) · [第 14 条 · 条件义务](条文补录402.lean#L197) · [第 15 条 · 制定文件](条文补录1601.lean#L857) · [第 16 条 · 条件义务](条文补录402.lean#L210) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L725) · [第 18 条 · 书面方式](条文补录1202.lean#L26) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L208) · [20](江苏省收费公路管理条例.lean#L11) · [第 21 条 · 义务](行为规范006.lean#L749) · [第 22 条 · 条件下的两项义务](条文补录602.lean#L521) · [第 23 条 · 单独分句中的履行义务](条文补录16401.lean#L389) · [第 24 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 25 条 · 可选决策程序](条文补录3101.lean#L1020) · [第 26 条 · 两项禁止](条文补录602.lean#L534) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L860) · [第 28 条 · 分句条件义务](条文补录602.lean#L547) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L770) · [30](江苏省收费公路管理条例.lean#L30) · [第 31 条 · 依法履行事项核对](条文补录5501.lean#L124) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L876) · [第 33 条 · 阶段义务](条文补录501.lean#L795) · [第 34 条 · 分句条件义务](条文补录602.lean#L560) · [第 35 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 36 条 · 义务](行为规范006.lean#L753) · [第 37 条 · 提前量](条文补录101.lean#L1637) · [第 38 条 · 条件义务](条文补录402.lean#L223) · [第 39 条 · 义务](行为规范006.lean#L757) · [第 40 条 · 条件许可行为](条文补录901.lean#L1663) · [第 41 条 · 职责分工事项](条文补录801.lean#L896) · [第 42 条 · 及时办理](条文补录1202.lean#L39) · [第 43 条 · 明列依据与办理记录核对](条文补录7401.lean#L461) · [第 44 条 · 义务](行为规范006.lean#L761) · [第 45 条 · 义务](行为规范006.lean#L765) · [第 46 条 · 条件义务](条文补录402.lean#L236) · [第 47 条 · 并列五项任务](条文补录1101.lean#L1144) · [第 48 条 · 主体权利行使](条文补录901.lean#L1676) · [第 49 条 · 罚款区间](数值规则.lean#L1130) · [第 50 条 · 罚款区间](条文补录002.lean#L1599) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L1625) · [第 52 条 · 罚款区间](条文补录002.lean#L1612) · [第 53 条 · 罚款区间](条文补录002.lean#L1625) · [第 54 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L156) · [第 55 条 · 罚款区间](条文补录002.lean#L1638) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L361) · [第 57 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L138) · [第 58 条 · 数量上限](条文补录101.lean#L1649) · [第 59 条 · 施行日](条文补录14203.lean#L14) |
| [江苏省教育督导条例](原文/江苏省教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L227) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L177) · [第 3 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L375) · [第 4 条 · 义务](行为规范006.lean#L772) · [第 5 条 · 鼓励与支持事项](条文补录1502.lean#L180) · [第 6 条 · 义务](行为规范006.lean#L776) · [第 7 条 · 分项义务](条文补录302.lean#L541) · [第 8 条 · 分项义务](条文补录302.lean#L561) · [9](江苏省教育督导条例.lean#L11) · [第 10 条 · 义务](行为规范006.lean#L780) · [第 11 条 · 全部条件](条文补录002.lean#L1651) · [第 12 条 · 列举情形之一](条文补录302.lean#L581) · [第 13 条 · 完整引文语境下的履行义务](条文补录17801.lean#L227) · [第 14 条 · 会同机构与办理环节](条文补录7501.lean#L71) · [第 15 条 · 义务](行为规范006.lean#L784) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L476) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L709) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L742) · [第 19 条 · 义务](行为规范006.lean#L788) · [第 20 条 · 逐项职权核对](条文补录4301.lean#L428) · [第 21 条 · 地方治理明确措施的记录](条文补录21101.lean#L297) · [第 22 条 · 依指定依据办理](条文补录1202.lean#L52) · [第 23 条 · 期限余量](数值规则.lean#L1143) · [24](江苏省教育督导条例.lean#L30) · [第 25 条 · 义务](行为规范006.lean#L792) · [第 26 条 · 数量下限](条文补录101.lean#L1664) · [第 27 条 · 义务](行为规范006.lean#L796) · [第 28 条 · 分句条件义务](条文补录602.lean#L573) · [第 29 条 · 义务](行为规范006.lean#L800) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L749) · [第 31 条 · 分句明示机构与承办事项](条文补录16201.lean#L136) · [第 32 条 · 列举情形之一](条文补录302.lean#L603) · [第 33 条 · 任一情形](条文补录002.lean#L1670) · [第 34 条 · 并列义务](条文补录402.lean#L249) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L375) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1638) · [第 37 条 · 施行日](条文补录14203.lean#L28) |
| [江苏省数字经济促进条例](原文/江苏省数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052) | 85 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1181) · [第 2 条 · 地域和事项](条文补录302.lean#L627) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L683) · [第 4 条 · 义务](行为规范002.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L911) · [第 6 条 · 义务](行为规范002.lean#L16) · [第 7 条 · 鼓励与支持事项](条文补录1502.lean#L194) · [第 8 条 · 义务](行为规范002.lean#L20) · [第 9 条 · 明示义务主体与共同条件](条文补录27201.lean#L93) · [第 10 条 · 义务](行为规范002.lean#L24) · [第 11 条 · 义务](行为规范002.lean#L28) · [第 12 条 · 县级以上职责](条文补录701.lean#L1808) · [第 13 条 · 支持职责核对](条文补录2801.lean#L624) · [14](江苏省数字经济促进条例.lean#L11) · [第 15 条 · 义务](行为规范002.lean#L32) · [第 16 条 · 义务](行为规范002.lean#L36) · [第 17 条 · 统筹职责核对](条文补录2801.lean#L637) · [第 18 条 · 义务](行为规范002.lean#L40) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L1017) · [第 20 条 · 义务](行为规范002.lean#L44) · [第 21 条 · 义务](行为规范002.lean#L48) · [第 22 条 · 政策表述与资格](条文补录1901.lean#L1721) · [第 23 条 · 义务](行为规范002.lean#L52) · [第 24 条 · 义务](行为规范002.lean#L56) · [第 25 条 · 义务](行为规范002.lean#L60) · [第 26 条 · 条件义务](条文补录402.lean#L262) · [第 27 条 · 义务](行为规范002.lean#L64) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L788) · [第 29 条 · 县级以上职责](条文补录701.lean#L1821) · [第 30 条 · 结合情形核对](条文补录2701.lean#L519) · [第 31 条 · 并列三项任务](条文补录1101.lean#L1157) · [第 32 条 · 义务](行为规范002.lean#L68) · [第 33 条 · 县级以上职责](条文补录702.lean#L14) · [第 34 条 · 义务](行为规范002.lean#L72) · [第 35 条 · 鼓励事项](条文补录1502.lean#L208) · [第 36 条 · 义务](行为规范002.lean#L76) · [第 37 条 · 义务](行为规范002.lean#L80) · [第 38 条 · 义务](行为规范002.lean#L84) · [第 39 条 · 并列四项任务](条文补录1101.lean#L1170) · [第 40 条 · 义务](行为规范002.lean#L88) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L1735) · [第 42 条 · 义务](行为规范002.lean#L92) · [第 43 条 · 义务](行为规范002.lean#L96) · [第 44 条 · 义务](行为规范002.lean#L100) · [第 45 条 · 义务](行为规范002.lean#L104) · [第 46 条 · 义务](行为规范002.lean#L108) · [第 47 条 · 义务](行为规范002.lean#L112) · [第 48 条 · 另有规定例外核对](条文补录8001.lean#L311) · [第 49 条 · 义务](行为规范002.lean#L116) · [第 50 条 · 义务](行为规范002.lean#L120) · [第 51 条 · 义务](行为规范002.lean#L124) · [第 52 条 · 义务](行为规范002.lean#L128) · [第 53 条 · 并列六项任务](条文补录1101.lean#L1183) · [第 54 条 · 义务](行为规范002.lean#L132) · [第 55 条 · 县级以上职责](条文补录702.lean#L27) · [第 56 条 · 义务](行为规范002.lean#L136) · [第 57 条 · 义务](行为规范002.lean#L140) · [第 58 条 · 义务](行为规范002.lean#L144) · [第 59 条 · 义务](行为规范002.lean#L148) · [第 60 条 · 义务](行为规范002.lean#L152) · [第 61 条 · 义务](行为规范002.lean#L156) · [第 62 条 · 义务](行为规范002.lean#L160) · [第 63 条 · 遵照依据核对](条文补录2701.lean#L532) · [第 64 条 · 禁止行为与对象同案核对](条文补录7601.lean#L892) · [第 65 条 · 直接禁止行为](条文补录1301.lean#L1118) · [第 66 条 · 并列三项任务](条文补录1101.lean#L1196) · [第 67 条 · 政策表述与事项](条文补录1901.lean#L1749) · [第 68 条 · 政策表述与事项](条文补录1901.lean#L1763) · [第 69 条 · 义务](行为规范002.lean#L164) · [第 70 条 · 县级以上职责](条文补录702.lean#L40) · [第 71 条 · 义务](行为规范002.lean#L168) · [第 72 条 · 政策表述与事项](条文补录1901.lean#L1777) · [第 73 条 · 义务](行为规范002.lean#L172) · [第 74 条 · 前件合读与履行义务](条文补录15302.lean#L767) · [第 75 条 · 义务](行为规范002.lean#L176) · [第 76 条 · 义务](行为规范002.lean#L180) · [第 77 条 · 义务](行为规范002.lean#L184) · [第 78 条 · 义务](行为规范002.lean#L188) · [第 79 条 · 义务](行为规范002.lean#L192) · [第 80 条 · 义务](行为规范002.lean#L196) · [第 81 条 · 义务](行为规范002.lean#L200) · [第 82 条 · 首项明确行为的履行义务](条文补录18401.lean#L368) · [83](江苏省数字经济促进条例.lean#L28) · [第 84 条 · 处分对象及认定核对](条文补录13701.lean#L497) · [第 85 条 · 施行日](条文补录14203.lean#L42) |
| [江苏省数据条例](原文/江苏省数据条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1196) · [第 2 条 · 地域和事项](条文补录302.lean#L644) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L759) · [第 4 条 · 原则适用核对](条文补录3801.lean#L264) · [第 5 条 · 义务](行为规范006.lean#L807) · [第 6 条 · 直接负责事项](条文补录801.lean#L926) · [第 7 条 · 制度建设动作核对](条文补录7201.lean#L341) · [第 8 条 · 与字限定与同案行为核对](条文补录8101.lean#L251) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L222) · [第 10 条 · 可选行为记录](条文补录9901.lean#L791) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L924) · [第 12 条 · 前件和对应事项之事实前提](条文补录19501.lean#L818) · [第 13 条 · 阶段义务](条文补录501.lean#L808) · [14](江苏省数据条例.lean#L11) · [第 15 条 · 条件义务](条文补录402.lean#L275) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L740) · [17](江苏省数据条例.lean#L33) · [第 18 条 · 会同职责核对](条文补录2801.lean#L650) · [第 19 条 · 条件禁止](条文补录402.lean#L288) · [第 20 条 · 制定编制主体](条文补录2201.lean#L220) · [第 21 条 · 分句条件义务](条文补录602.lean#L586) · [第 22 条 · 制定文件](条文补录1601.lean#L870) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L545) · [第 24 条 · 地方治理明确措施的记录](条文补录21101.lean#L316) · [第 25 条 · 义务](行为规范006.lean#L811) · [第 26 条 · 县级以上职责](条文补录702.lean#L53) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1791) · [第 28 条 · 义务](行为规范006.lean#L815) · [第 29 条 · 义务](行为规范006.lean#L819) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1805) · [第 31 条 · 职责分工事项](条文补录801.lean#L941) · [第 32 条 · 会同办理](条文补录1202.lean#L65) · [第 33 条 · 按明文援引核对办理](条文补录9401.lean#L468) · [第 34 条 · 两类引用要求核对](条文补录5201.lean#L1032) · [第 35 条 · 会同办理](条文补录1202.lean#L78) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1819) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L699) · [第 38 条 · 任一情形](条文补录002.lean#L1691) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L908) · [第 40 条 · 鼓励事项](条文补录1502.lean#L222) · [第 41 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L658) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1833) · [第 43 条 · 可选组织及规划](条文补录3101.lean#L1034) · [第 44 条 · 并列三项任务](条文补录1101.lean#L1209) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L1847) · [第 46 条 · 前件合读与履行义务](条文补录15302.lean#L785) · [第 47 条 · 工作措施与目标分列核对](条文补录10401.lean#L943) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1861) · [第 49 条 · 鼓励事项](条文补录1502.lean#L236) · [第 50 条 · 工作措施与目标分列核对](条文补录10401.lean#L962) · [第 51 条 · 许可条件与方式](条文补录2101.lean#L220) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1875) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L1889) · [第 54 条 · 并列四项任务](条文补录1101.lean#L1222) · [第 55 条 · 各级职责](条文补录702.lean#L66) · [第 56 条 · 并列两项任务](条文补录1101.lean#L1235) · [第 57 条 · 县级以上职责](条文补录702.lean#L79) · [第 58 条 · 各级职责](条文补录702.lean#L92) · [第 59 条 · 政策表述与事项](条文补录1901.lean#L1903) · [第 60 条 · 各级职责](条文补录702.lean#L105) · [第 61 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L677) · [第 62 条 · 依指定依据办理](条文补录1202.lean#L91) · [第 63 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 64 条 · 单类引用要求核对](条文补录5201.lean#L1047) · [第 65 条 · 支持事项](条文补录1502.lean#L250) · [第 66 条 · 并列六项任务](条文补录1101.lean#L1248) · [第 67 条 · 义务](行为规范006.lean#L823) · [第 68 条 · 支持事项](条文补录1502.lean#L264) · [第 69 条 · 县级以上职责](条文补录702.lean#L118) · [第 70 条 · 健全或完善事项](条文补录1601.lean#L883) · [第 71 条 · 义务](行为规范006.lean#L827) · [第 72 条 · 县级以上职责](条文补录702.lean#L131) · [第 73 条 · 义务](行为规范006.lean#L831) · [第 74 条 · 制度建立和完善分项核对](条文补录7201.lean#L356) · [第 75 条 · 法律法规转致](条文补录1001.lean#L1651) · [第 76 条 · 列举行为择一核对](条文补录4201.lean#L389) · [第 77 条 · 列举行为择一核对](条文补录4201.lean#L403) · [第 78 条 · 刑事责任分支](条文补录1001.lean#L1664) · [第 79 条 · 施行日](条文补录002.lean#L1707) |
| [江苏省文物保护条例](原文/江苏省文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1211) · [第 2 条 · 地域和事项](条文补录302.lean#L660) · [第 3 条 · 职责分工事项](条文补录801.lean#L956) · [第 4 条 · 鼓励事项](条文补录1502.lean#L278) · [第 5 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L237) · [第 6 条 · 组织实施主体](条文补录2201.lean#L233) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L493) · [第 8 条 · 义务](行为规范006.lean#L838) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L86) · [第 10 条 · 条件义务](条文补录402.lean#L301) · [第 11 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L43) · [第 12 条 · 协调关系核对](条文补录2701.lean#L558) · [第 13 条 · 日数余量](条文补录002.lean#L1720) · [第 14 条 · 条件义务](条文补录402.lean#L314) · [第 15 条 · 可选事项正反记录核对](条文补录9701.lean#L1032) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L714) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L571) · [第 18 条 · 指定事件之后的办理记录](条文补录13601.lean#L74) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L1048) · [第 20 条 · 日数余量](条文补录002.lean#L1733) · [第 21 条 · 日数余量](条文补录002.lean#L1748) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L1062) · [23](江苏省文物保护条例.lean#L11) · [第 24 条 · 日数余量](条文补录002.lean#L1762) · [第 25 条 · 依法履行事项核对](条文补录5501.lean#L138) · [第 26 条 · 日数余量](条文补录002.lean#L1776) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L730) · [第 28 条 · 主体许可行为](条文补录901.lean#L1689) · [29](江苏省文物保护条例.lean#L29) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L746) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L1052) · [第 32 条 · 依指定依据办理](条文补录1202.lean#L104) · [第 33 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L696) · [第 34 条 · 义务](行为规范006.lean#L842) · [第 35 条 · 义务](行为规范006.lean#L846) · [第 36 条 · 单类引用要求核对](条文补录5201.lean#L1062) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L803) · [第 38 条 · 法律行政法规转致](条文补录1001.lean#L1677) · [第 39 条 · 罚款区间](条文补录002.lean#L1789) · [第 40 条 · 罚款区间](数值规则.lean#L1165) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1690) · [第 42 条 · 施行日](条文补录14203.lean#L56) |
| [江苏省旅游条例](原文/江苏省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1226) · [第 2 条 · 地域和事项](条文补录302.lean#L676) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L715) · [第 4 条 · 义务](行为规范006.lean#L853) · [第 5 条 · 县级以上职责](条文补录702.lean#L144) · [第 6 条 · 加强工作](条文补录1701.lean#L519) · [第 7 条 · 义务](行为规范006.lean#L857) · [第 8 条 · 义务](行为规范006.lean#L861) · [第 9 条 · 规划方案核对](条文补录1401.lean#L910) · [第 10 条 · 层级职责核对](条文补录4701.lean#L163) · [第 11 条 · 规划方案核对](条文补录1401.lean#L923) · [第 12 条 · 条件义务](条文补录402.lean#L327) · [第 13 条 · 并列原则核对](条文补录1401.lean#L936) · [第 14 条 · 义务](行为规范006.lean#L865) · [第 15 条 · 义务](行为规范006.lean#L869) · [第 16 条 · 义务](行为规范006.lean#L873) · [第 17 条 · 义务](行为规范006.lean#L877) · [第 18 条 · 义务](行为规范006.lean#L881) · [第 19 条 · 义务](行为规范006.lean#L885) · [第 20 条 · 义务](行为规范006.lean#L889) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L896) · [第 22 条 · 义务](行为规范006.lean#L893) · [第 23 条 · 义务](行为规范006.lean#L897) · [第 24 条 · 义务](行为规范006.lean#L901) · [第 25 条 · 义务](行为规范006.lean#L905) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L1917) · [第 27 条 · 义务](行为规范006.lean#L909) · [第 28 条 · 可选办理方式](条文补录3101.lean#L1076) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L1077) · [第 30 条 · 义务](行为规范006.lean#L913) · [第 31 条 · 义务](行为规范006.lean#L917) · [第 32 条 · 义务](行为规范006.lean#L921) · [第 33 条 · 义务](行为规范006.lean#L925) · [第 34 条 · 义务](行为规范006.lean#L929) · [第 35 条 · 义务](行为规范006.lean#L933) · [第 36 条 · 义务](行为规范006.lean#L937) · [第 37 条 · 许可条件与方式](条文补录2101.lean#L233) · [第 38 条 · 单项政策用词核对](条文补录6401.lean#L618) · [39](江苏省旅游条例.lean#L11) · [第 40 条 · 分项义务](条文补录302.lean#L692) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L1131) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L1072) · [第 43 条 · 条件义务](条文补录402.lean#L340) · [第 44 条 · 遵照依据核对](条文补录2701.lean#L584) · [第 45 条 · 阶段义务](条文补录501.lean#L821) · [第 46 条 · 条件义务](条文补录402.lean#L353) · [第 47 条 · 条件义务](条文补录402.lean#L366) · [第 48 条 · 条件义务](条文补录402.lean#L379) · [第 49 条 · 逐项履行和适用性核对](条文补录7901.lean#L135) · [第 50 条 · 分项义务](条文补录302.lean#L714) · [第 51 条 · 义务](行为规范006.lean#L941) · [52](江苏省旅游条例.lean#L30) · [第 53 条 · 义务](行为规范006.lean#L945) · [第 54 条 · 义务](行为规范006.lean#L949) · [第 55 条 · 禁止行为](条文补录002.lean#L1802) · [第 56 条 · 义务](行为规范006.lean#L953) · [第 57 条 · 分工和事项分别核对](条文补录14812.lean#L10) · [第 58 条 · 义务](行为规范006.lean#L957) · [第 59 条 · 分句条件义务](条文补录602.lean#L599) · [第 60 条 · 义务](行为规范006.lean#L961) · [第 61 条 · 规定要求核对](条文补录1401.lean#L949) · [第 62 条 · 义务](行为规范006.lean#L965) · [第 63 条 · 义务](行为规范006.lean#L969) · [第 64 条 · 县级以上职责](条文补录702.lean#L157) · [第 65 条 · 完整引文语境下的行使权利](条文补录17801.lean#L245) · [第 66 条 · 义务](行为规范006.lean#L973) · [第 67 条 · 义务](行为规范006.lean#L977) · [第 68 条 · 工作日数余量](条文补录002.lean#L1822) · [第 69 条 · 另有规定援引核对](条文补录8001.lean#L326) · [第 70 条 · 罚款区间](数值规则.lean#L1178) · [第 71 条 · 罚款区间](条文补录002.lean#L1837) · [第 72 条 · 罚款区间](条文补录002.lean#L1850) · [第 73 条 · 罚款区间](条文补录002.lean#L1865) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L1703) · [第 75 条 · 追责前提及认定核对](条文补录13701.lean#L515) · [第 76 条 · 施行日](条文补录14203.lean#L70) |
| [江苏省无线电管理条例](原文/江苏省无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1241) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L538) · [第 3 条 · 原则适用核对](条文补录3801.lean#L278) · [第 4 条 · 义务](行为规范006.lean#L984) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1261) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L317) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L335) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L1092) · [11](江苏省无线电管理条例.lean#L11) · [第 12 条 · 两项禁止](条文补录602.lean#L612) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1931) · [第 14 条 · 规定要求核对](条文补录1401.lean#L962) · [第 15 条 · 并列三项任务](条文补录1101.lean#L1274) · [第 16 条 · 条件义务](条文补录402.lean#L392) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L407) · [第 18 条 · 普遍禁止](条文补录702.lean#L170) · [第 19 条 · 禁止](行为规范006.lean#L988) · [第 20 条 · 分句条件义务](条文补录602.lean#L625) · [第 21 条 · 清单职责适用](条文补录2001.lean#L125) · [第 22 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L263) · [第 23 条 · 可选办理方式](条文补录3101.lean#L1090) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L310) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L1107) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L821) · [第 27 条 · 并列四项任务](条文补录1101.lean#L1287) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L839) · [第 29 条 · 义务](行为规范006.lean#L992) · [第 30 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L262) · [第 31 条 · 加强工作](条文补录1701.lean#L532) · [第 32 条 · 义务](行为规范006.lean#L996) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L981) · [第 34 条 · 加强工作](条文补录1701.lean#L545) · [35](江苏省无线电管理条例.lean#L39) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L597) · [第 37 条 · 法律法规转致](条文补录1001.lean#L1716) · [第 38 条 · 罚款区间](数值规则.lean#L1191) · [第 39 条 · 罚款区间](条文补录002.lean#L1878) · [第 40 条 · 罚款区间](条文补录002.lean#L1891) · [第 41 条 · 罚款区间](条文补录002.lean#L1904) · [第 42 条 · 主体许可行为](条文补录901.lean#L1702) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1729) · [第 44 条 · 施行日](条文补录002.lean#L1917) |
| [江苏省未成年人保护条例](原文/江苏省未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1256) · [第 2 条 · 未满周岁](条文补录101.lean#L1676) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L354) · [第 4 条 · 义务](行为规范006.lean#L1003) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L183) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L491) · [第 7 条 · 明示途径核对](条文补录2701.lean#L610) · [第 8 条 · 履行时间限定核对](条文补录6201.lean#L58) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L182) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L606) · [11](江苏省未成年人保护条例.lean#L11) · [第 12 条 · 条件义务](条文补录402.lean#L405) · [第 13 条 · 禁止行为](条文补录002.lean#L1930) · [14](江苏省未成年人保护条例.lean#L26) · [第 15 条 · 并列分句核对义务与禁止](条文补录16501.lean#L66) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 17 条 · 义务](行为规范006.lean#L1007) · [第 18 条 · 规定要求核对](条文补录1401.lean#L975) · [第 19 条 · 义务](行为规范006.lean#L1011) · [第 20 条 · 义务](行为规范006.lean#L1015) · [第 21 条 · 义务](行为规范006.lean#L1019) · [第 22 条 · 义务](行为规范006.lean#L1023) · [第 23 条 · 义务](行为规范006.lean#L1027) · [第 24 条 · 如实提供](条文补录1202.lean#L117) · [第 25 条 · 分项义务](条文补录302.lean#L735) · [第 26 条 · 逐项履行核对](条文补录4301.lean#L444) · [第 27 条 · 县级以上职责](条文补录702.lean#L196) · [第 28 条 · 义务](行为规范006.lean#L1031) · [第 29 条 · 义务](行为规范006.lean#L1035) · [第 30 条 · 义务](行为规范006.lean#L1039) · [第 31 条 · 条件义务](条文补录402.lean#L418) · [第 32 条 · 并列义务](条文补录402.lean#L431) · [第 33 条 · 义务](行为规范006.lean#L1043) · [第 34 条 · 加强工作](条文补录1701.lean#L558) · [第 35 条 · 义务](行为规范006.lean#L1047) · [第 36 条 · 适用语境与选择办理](条文补录15006.lean#L28) · [第 37 条 · 分句前提与独立义务核查](条文补录19701.lean#L62) · [第 38 条 · 鼓励事项](条文补录1502.lean#L292) · [第 39 条 · 周期办理](条文补录1202.lean#L130) · [第 40 条 · 条件义务](条文补录402.lean#L444) · [第 41 条 · 两项禁止](条文补录602.lean#L638) · [第 42 条 · 阶段义务](条文补录501.lean#L834) · [第 43 条 · 另有规定例外核对](条文补录8001.lean#L341) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L1945) · [第 45 条 · 条件权利行使](条文补录901.lean#L1715) · [第 46 条 · 首项明确行为的选择办理](条文补录18401.lean#L385) · [第 47 条 · 适用语境与履行义务](条文补录13801.lean#L623) · [第 48 条 · 义务](行为规范006.lean#L1051) · [第 49 条 · 义务与禁止](条文补录602.lean#L651) · [第 50 条 · 及时办理](条文补录1202.lean#L143) · [第 51 条 · 条件义务](条文补录402.lean#L457) · [第 52 条 · 义务](行为规范006.lean#L1055) · [第 53 条 · 对字限定与同案行为核对](条文补录8101.lean#L266) · [第 54 条 · 列举情形择一核对](条文补录4201.lean#L417) · [第 55 条 · 责令事项核对](条文补录2601.lean#L180) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L1742) · [第 57 条 · 罚款区间](数值规则.lean#L1204) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1755) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L1768) · [第 60 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 61 条 · 施行日](条文补录14203.lean#L84) |
| [江苏省机动车和非道路移动机械排气污染防治条例](原文/江苏省机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df) | 61 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L336) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L109) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L356) · [第 4 条 · 义务](行为规范006.lean#L1062) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L43) · [第 6 条 · 义务](行为规范006.lean#L1066) · [第 7 条 · 鼓励事项](条文补录1502.lean#L306) · [第 8 条 · 分句条件义务](条文补录602.lean#L664) · [第 9 条 · 条件义务](条文补录402.lean#L470) · [第 10 条 · 义务](行为规范006.lean#L1070) · [第 11 条 · 义务](行为规范006.lean#L1074) · [第 12 条 · 义务](行为规范006.lean#L1078) · [第 13 条 · 许可条件与方式](条文补录2101.lean#L246) · [14](江苏省机动车和非道路移动机械排气污染防治条例.lean#L11) · [第 15 条 · 明示办理依据和办理记录](条文补录10901.lean#L386) · [第 16 条 · 并列义务](条文补录402.lean#L483) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1959) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L402) · [第 19 条 · 依指定依据办理](条文补录1202.lean#L156) · [第 20 条 · 完整引文语境下的履行义务](条文补录17801.lean#L281) · [第 21 条 · 鼓励事项](条文补录1502.lean#L320) · [第 22 条 · 条件义务](条文补录402.lean#L496) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L857) · [第 24 条 · 完整前件与适用依据分支](条文补录13201.lean#L232) · [第 25 条 · 并列义务](条文补录402.lean#L509) · [第 26 条 · 分项义务](条文补录302.lean#L757) · [第 27 条 · 禁止行为](条文补录002.lean#L1950) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L875) · [第 29 条 · 书面方式](条文补录1202.lean#L169) · [第 30 条 · 义务](行为规范006.lean#L1082) · [第 31 条 · 分项义务](条文补录302.lean#L781) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L1000) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L754) · [第 35 条 · 主体许可行为](条文补录901.lean#L1728) · [第 36 条 · 适用语境与选择办理](条文补录13801.lean#L640) · [第 37 条 · 分句条件禁止](条文补录602.lean#L677) · [第 38 条 · 条件义务](条文补录402.lean#L522) · [第 39 条 · 义务](行为规范006.lean#L1086) · [第 40 条 · 对字限定与同案行为核对](条文补录8101.lean#L281) · [第 42 条 · 协助职责核对](条文补录2801.lean#L663) · [第 43 条 · 义务](行为规范006.lean#L1090) · [第 44 条 · 如实提供](条文补录1202.lean#L182) · [45](江苏省机动车和非道路移动机械排气污染防治条例.lean#L34) · [第 46 条 · 单独分句中的履行义务](条文补录16401.lean#L425) · [第 47 条 · 明示主体的整句履行义务](条文补录14901.lean#L334) · [第 48 条 · 义务](行为规范006.lean#L1094) · [第 49 条 · 义务](行为规范006.lean#L1098) · [第 50 条 · 处罚转致核对](条文补录3301.lean#L138) · [第 51 条 · 罚款区间](条文补录002.lean#L1972) · [第 52 条 · 罚款区间](条文补录002.lean#L1985) · [第 53 条 · 罚款区间](数值规则.lean#L1219) · [第 54 条 · 责令事项核对](条文补录2601.lean#L194) · [第 55 条 · 责令事项及前提核对](条文补录13701.lean#L533) · [第 56 条 · 罚款区间](条文补录002.lean#L1998) · [第 57 条 · 责令事项核对](条文补录2601.lean#L208) · [第 58 条 · 罚款区间](条文补录002.lean#L2017) · [第 59 条 · 处罚条件及认定核对](条文补录13701.lean#L551) · [第 60 条 · 履职行为处分核对](条文补录3401.lean#L138) · [第 61 条 · 施行日](条文补录14203.lean#L98) |
| [江苏省机动车维修管理条例](原文/江苏省机动车维修管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L354) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L333) · [第 3 条 · 直接负责事项](条文补录801.lean#L971) · [第 4 条 · 并列原则核对](条文补录1401.lean#L988) · [第 5 条 · 条件义务](条文补录402.lean#L535) · [第 6 条 · 条件下的两项义务](条文补录602.lean#L690) · [第 7 条 · 期限余量](数值规则.lean#L1232) · [第 8 条 · 条件义务](条文补录402.lean#L548) · [第 9 条 · 义务](行为规范006.lean#L1105) · [第 10 条 · 义务](行为规范006.lean#L1109) · [第 11 条 · 办理事项与权限核对](条文补录9801.lean#L246) · [第 12 条 · 普遍禁止](条文补录702.lean#L209) · [第 13 条 · 条件许可行为](条文补录901.lean#L1741) · [14](江苏省机动车维修管理条例.lean#L11) · [第 15 条 · 分句条件义务](条文补录602.lean#L703) · [第 16 条 · 制度运行与推行核对](条文补录14818.lean#L11) · [第 17 条 · 及时办理](条文补录1202.lean#L195) · [第 18 条 · 义务](行为规范006.lean#L1113) · [第 19 条 · 条件义务](条文补录402.lean#L561) · [第 20 条 · 阶段义务](条文补录501.lean#L847) · [第 21 条 · 义务](行为规范006.lean#L1117) · [第 22 条 · 义务](行为规范006.lean#L1121) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L909) · [第 24 条 · 逐项职权核对](条文补录4301.lean#L460) · [第 25 条 · 主体许可行为](条文补录901.lean#L1754) · [第 26 条 · 义务](行为规范006.lean#L1125) · [第 27 条 · 义务](行为规范006.lean#L1129) · [28](江苏省机动车维修管理条例.lean#L28) · [第 29 条 · 事项与原文指定办理方](条文补录18801.lean#L266) · [第 30 条 · 罚款区间](条文补录002.lean#L2030) · [第 31 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L174) · [第 32 条 · 处理依据转引核对](条文补录13701.lean#L569) · [第 33 条 · 罚款区间](条文补录002.lean#L2043) · [第 34 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 35 条 · 罚款区间](条文补录002.lean#L2056) · [第 36 条 · 施行日](条文补录14203.lean#L112) |
| [江苏省村民委员会选举办法](原文/江苏省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1271) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L371) · [第 3 条 · 普遍禁止](条文补录702.lean#L222) · [第 4 条 · 数量上限](条文补录101.lean#L1687) · [第 5 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 6 条 · 职责分工事项](条文补录801.lean#L986) · [第 7 条 · 清单职责适用](条文补录2001.lean#L139) · [第 8 条 · 禁止事项正反记录核对](条文补录9701.lean#L1092) · [第 9 条 · 义务](行为规范007.lean#L12) · [第 10 条 · 分项义务](条文补录302.lean#L800) · [第 11 条 · 清单义务适用](条文补录2001.lean#L153) · [第 12 条 · 年满周岁](条文补录101.lean#L1700) · [第 13 条 · 条件禁止](条文补录402.lean#L574) · [第 14 条 · 日数余量](条文补录002.lean#L2069) · [第 15 条 · 条件义务](条文补录402.lean#L587) · [第 16 条 · 过半数](条文补录101.lean#L1712) · [第 17 条 · 分句条件禁止](条文补录602.lean#L716) · [第 18 条 · 日数余量](条文补录002.lean#L2083) · [第 19 条 · 分句条件义务](条文补录602.lean#L729) · [第 20 条 · 义务](行为规范007.lean#L16) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L476) · [第 22 条 · 明列事项的承办核对](条文补录10601.lean#L301) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L492) · [第 24 条 · 两条可选路径核对](条文补录5301.lean#L81) · [第 25 条 · 数量上限](条文补录101.lean#L1726) · [26](江苏省村民委员会选举办法.lean#L11) · [第 27 条 · 可选申请及提议](条文补录3101.lean#L1104) · [第 28 条 · 列举情形之一](条文补录302.lean#L827) · [第 29 条 · 任一情形](条文补录002.lean#L2096) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L221) · [第 31 条 · 日数余量](条文补录002.lean#L2118) · [第 32 条 · 条件义务](条文补录402.lean#L600) · [第 33 条 · 制度运行与推行核对](条文补录7201.lean#L371) · [第 34 条 · 层级履行核对](条文补录4701.lean#L178) · [第 35 条 · 日数余量](条文补录002.lean#L2133) · [第 36 条 · 任一情形](条文补录002.lean#L2147) · [第 37 条 · 义务](行为规范007.lean#L20) · [38](江苏省村民委员会选举办法.lean#L34) · [第 39 条 · 同句分段核对义务与权利](条文补录13001.lean#L174) · [第 40 条 · 期限余量](数值规则.lean#L1245) · [第 41 条 · 列举情形之一](条文补录302.lean#L848) · [第 42 条 · 过半数](条文补录101.lean#L1738) · [第 43 条 · 条件义务](条文补录402.lean#L613) · [第 44 条 · 两类引用要求核对](条文补录5201.lean#L1122) · [第 45 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L280) · [第 46 条 · 义务](行为规范007.lean#L24) · [第 47 条 · 义务](行为规范007.lean#L28) · [第 48 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L130) · [第 49 条 · 任一情形](条文补录002.lean#L2166) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1781) · [第 51 条 · 主语或事项与履行记录](条文补录10701.lean#L807) · [第 52 条 · 施行日](条文补录14203.lean#L126) |
| [江苏省林业有害生物防治条例](原文/江苏省林业有害生物防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746) | 69 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L65) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L62) · [第 4 条 · 义务](行为规范007.lean#L35) · [第 5 条 · 行政区域与归属范围](条文补录31601.lean#L80) · [第 8 条 · 义务](行为规范007.lean#L39) · [第 9 条 · 义务](行为规范007.lean#L43) · [第 10 条 · 普遍禁止](条文补录702.lean#L235) · [11](江苏省林业有害生物防治条例.lean#L11) · [第 12 条 · 义务](行为规范007.lean#L47) · [第 13 条 · 义务](行为规范007.lean#L51) · [第 14 条 · 义务](行为规范007.lean#L55) · [第 15 条 · 义务](行为规范007.lean#L59) · [第 16 条 · 义务](行为规范007.lean#L63) · [第 17 条 · 义务](行为规范007.lean#L67) · [第 18 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L239) · [第 19 条 · 义务](行为规范007.lean#L71) · [第 20 条 · 义务](行为规范007.lean#L75) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L893) · [第 22 条 · 义务](行为规范007.lean#L79) · [第 23 条 · 条件义务](条文补录402.lean#L626) · [第 24 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L43) · [第 25 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L93) · [第 26 条 · 条件义务](条文补录402.lean#L639) · [第 27 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L60) · [第 29 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L72) · [第 30 条 · 条件义务](条文补录402.lean#L652) · [第 31 条 · 明确适用的标准或规范](条文补录25501.lean#L73) · [第 33 条 · 经指定机关办理的程序前提](条文补录29201.lean#L134) · [第 34 条 · 义务](行为规范007.lean#L83) · [第 35 条 · 前件合读与禁止行为](条文补录15302.lean#L911) · [第 36 条 · 首项明确行为的履行义务](条文补录18401.lean#L419) · [第 37 条 · 分项义务](条文补录302.lean#L868) · [第 38 条 · 完整引文语境下的履行义务](条文补录17801.lean#L299) · [第 39 条 · 条件义务](条文补录402.lean#L665) · [第 40 条 · 分句条件义务](条文补录602.lean#L742) · [第 41 条 · 前件合读与履行义务](条文补录15302.lean#L929) · [第 42 条 · 明示义务主体与共同条件](条文补录27201.lean#L114) · [第 43 条 · 义务](行为规范007.lean#L87) · [第 44 条 · 事项与原文指定办理方](条文补录18801.lean#L283) · [第 46 条 · 义务](行为规范007.lean#L91) · [第 47 条 · 义务](行为规范007.lean#L95) · [第 49 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L52) · [第 50 条 · 明示义务主体与共同条件](条文补录27201.lean#L135) · [第 51 条 · 义务](行为规范007.lean#L99) · [第 53 条 · 主体许可行为](条文补录901.lean#L1767) · [第 54 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L772) · [第 55 条 · 条件义务](条文补录402.lean#L678) · [第 56 条 · 禁止](行为规范007.lean#L103) · [第 58 条 · 法律行政法规转致](条文补录1001.lean#L1794) · [第 59 条 · 罚款区间](条文补录002.lean#L2182) · [第 60 条 · 任一情形](条文补录002.lean#L2195) · [第 61 条 · 罚款区间](条文补录002.lean#L2211) · [第 62 条 · 罚款区间](数值规则.lean#L1258) · [第 63 条 · 罚款区间](条文补录002.lean#L2224) · [第 64 条 · 罚款区间](条文补录002.lean#L2237) · [第 65 条 · 罚款区间](条文补录002.lean#L2250) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L1807) · [第 69 条 · 施行日](条文补录002.lean#L2263) |
| [江苏省档案管理条例](原文/江苏省档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L245) · [第 2 条 · 地域和事项](条文补录302.lean#L892) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L386) · [第 4 条 · 加强工作](条文补录1701.lean#L571) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L1152) · [第 6 条 · 分项义务](条文补录302.lean#L909) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L519) · [第 8 条 · 义务](行为规范002.lean#L246) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L793) · [第 10 条 · 指定办理主体与事项](条文补录19601.lean#L29) · [第 11 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L1019) · [13](江苏省档案管理条例.lean#L11) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L222) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L1167) · [16](江苏省档案管理条例.lean#L37) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L657) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L935) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L1112) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L674) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L924) · [第 22 条 · 所引规范类别与依据范围](条文补录31701.lean#L114) · [第 23 条 · 周期办理](条文补录1202.lean#L221) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L1182) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L731) · [第 26 条 · 清单许可适用](条文补录2001.lean#L167) · [第 27 条 · 依指定依据办理](条文补录1202.lean#L234) · [第 28 条 · 处罚转致核对](条文补录3301.lean#L152) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L810) · [第 30 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L425) · [第 31 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 32 条 · 施行日](条文补录14203.lean#L140) |
| [江苏省检验检测条例](原文/江苏省检验检测条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1286) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L137) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 4 条 · 规定要求核对](条文补录1401.lean#L1014) · [第 5 条 · 加强工作](条文补录1701.lean#L584) · [第 6 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L555) · [第 7 条 · 义务](行为规范007.lean#L110) · [第 9 条 · 义务](行为规范007.lean#L114) · [第 10 条 · 义务](行为规范007.lean#L118) · [第 11 条 · 条件下的两项义务](条文补录602.lean#L755) · [第 12 条 · 分句条件义务](条文补录602.lean#L768) · [第 13 条 · 条件义务](条文补录402.lean#L691) · [第 14 条 · 义务](行为规范007.lean#L122) · [第 15 条 · 数量下限](条文补录101.lean#L1753) · [第 16 条 · 特定人义务与承担记录](条文补录21401.lean#L94) · [第 17 条 · 义务](行为规范007.lean#L126) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1183) · [第 19 条 · 另有规定转致核对](条文补录3301.lean#L166) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L443) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L623) · [第 22 条 · 前件合读与禁止行为](条文补录15302.lean#L1037) · [第 23 条 · 义务](行为规范007.lean#L130) · [第 24 条 · 禁止行为](条文补录002.lean#L2276) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1196) · [第 26 条 · 立即办理](条文补录1202.lean#L247) · [第 27 条 · 条件义务](条文补录402.lean#L704) · [28](江苏省检验检测条例.lean#L11) · [第 29 条 · 会同办理](条文补录1202.lean#L260) · [第 30 条 · 义务](行为规范007.lean#L134) · [第 31 条 · 义务](行为规范007.lean#L138) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L726) · [第 33 条 · 义务](行为规范007.lean#L142) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 35 条 · 条件下的两项义务](条文补录602.lean#L781) · [第 36 条 · 义务](行为规范007.lean#L146) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L1055) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L13) · [第 39 条 · 政策表述与事项](条文补录1902.lean#L27) · [第 40 条 · 鼓励事项](条文补录1502.lean#L334) · [第 41 条 · 义务](行为规范007.lean#L150) · [第 42 条 · 支持事项](条文补录1502.lean#L348) · [第 43 条 · 县级以上职责](条文补录702.lean#L248) · [44](江苏省检验检测条例.lean#L29) · [第 45 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L443) · [第 46 条 · 罚款区间](数值规则.lean#L1271) · [第 47 条 · 罚款区间](条文补录002.lean#L2292) · [第 48 条 · 罚款区间](条文补录002.lean#L2305) · [第 49 条 · 罚款区间](条文补录002.lean#L2319) · [第 50 条 · 罚款区间](条文补录002.lean#L2332) · [第 51 条 · 罚款区间](条文补录002.lean#L2348) · [第 52 条 · 任一情形](条文补录002.lean#L2361) · [第 53 条 · 罚款区间](条文补录002.lean#L2377) · [第 54 条 · 刑事责任分支](条文补录1002.lean#L13) · [第 55 条 · 施行日](条文补录002.lean#L2390) |
| [江苏省残疾人保障条例](原文/江苏省残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb) | 67 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L372) · [第 2 条 · 直接禁止行为](条文补录1301.lean#L1209) · [第 3 条 · 义务](行为规范007.lean#L157) · [第 4 条 · 县级以上职责](条文补录702.lean#L261) · [第 5 条 · 义务](行为规范007.lean#L161) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L373) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L426) · [第 8 条 · 鼓励事项](条文补录1502.lean#L362) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L791) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L506) · [第 11 条 · 义务](行为规范007.lean#L165) · [第 12 条 · 义务](行为规范007.lean#L169) · [第 13 条 · 制定文件](条文补录1601.lean#L948) · [第 14 条 · 义务](行为规范007.lean#L173) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L961) · [第 16 条 · 义务](行为规范007.lean#L177) · [第 17 条 · 义务](行为规范007.lean#L181) · [第 18 条 · 义务](行为规范007.lean#L185) · [第 19 条 · 义务](行为规范007.lean#L189) · [第 20 条 · 鼓励与支持事项](条文补录1502.lean#L376) · [第 21 条 · 义务](行为规范007.lean#L193) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L974) · [第 23 条 · 义务](行为规范007.lean#L197) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L940) · [第 25 条 · 义务](行为规范007.lean#L201) · [26](江苏省残疾人保障条例.lean#L11) · [第 27 条 · 义务](行为规范007.lean#L205) · [第 28 条 · 义务](行为规范007.lean#L209) · [第 29 条 · 义务](行为规范007.lean#L213) · [第 30 条 · 义务](行为规范007.lean#L217) · [第 31 条 · 义务](行为规范007.lean#L221) · [第 32 条 · 义务](行为规范007.lean#L225) · [第 33 条 · 义务](行为规范007.lean#L229) · [第 34 条 · 条件义务](条文补录402.lean#L717) · [第 35 条 · 依法履行事项核对](条文补录5501.lean#L152) · [第 36 条 · 义务](行为规范007.lean#L233) · [第 37 条 · 义务](行为规范007.lean#L237) · [第 38 条 · 鼓励与支持事项](条文补录1502.lean#L390) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L987) · [第 40 条 · 义务](行为规范007.lean#L241) · [41](江苏省残疾人保障条例.lean#L34) · [第 42 条 · 义务](行为规范007.lean#L245) · [第 43 条 · 义务和选项分句分别核对](条文补录10301.lean#L204) · [第 44 条 · 并列行动分别核对](条文补录6001.lean#L325) · [第 45 条 · 义务](行为规范007.lean#L249) · [第 46 条 · 免费办理](条文补录1202.lean#L273) · [第 47 条 · 义务](行为规范007.lean#L253) · [第 48 条 · 义务](行为规范007.lean#L257) · [第 49 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L743) · [第 50 条 · 义务](行为规范007.lean#L261) · [第 51 条 · 比例下限](条文补录101.lean#L1764) · [第 52 条 · 县级以上职责](条文补录702.lean#L274) · [第 53 条 · 支持事项](条文补录1502.lean#L404) · [第 54 条 · 义务](行为规范007.lean#L265) · [第 55 条 · 标准规范核对](条文补录1401.lean#L1027) · [第 56 条 · 义务](行为规范007.lean#L269) · [第 57 条 · 分句条件义务](条文补录602.lean#L794) · [第 58 条 · 禁止](行为规范007.lean#L273) · [第 59 条 · 正向行为及其限定核对](条文补录7601.lean#L956) · [第 60 条 · 健全或完善事项](条文补录1601.lean#L1000) · [第 61 条 · 数量下限](条文补录101.lean#L1777) · [第 62 条 · 任一情形](条文补录002.lean#L2403) · [第 63 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L461) · [第 64 条 · 刑事责任分支](条文补录1002.lean#L26) · [第 65 条 · 责令事项核对](条文补录2601.lean#L222) · [第 66 条 · 刑事责任分支](条文补录1002.lean#L39) · [第 67 条 · 施行日](条文补录14203.lean#L154) |
| [江苏省殡葬管理条例](原文/江苏省殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1301) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L356) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1040) · [第 4 条 · 义务](行为规范007.lean#L280) · [第 5 条 · 直接负责事项](条文补录801.lean#L1001) · [第 6 条 · 条件义务](条文补录402.lean#L730) · [第 7 条 · 义务](行为规范007.lean#L284) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L532) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L545) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L972) · [第 11 条 · 义务](行为规范007.lean#L288) · [第 12 条 · 条件禁止](条文补录402.lean#L743) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1222) · [第 14 条 · 条件义务](条文补录402.lean#L756) · [第 15 条 · 分句条件义务](条文补录602.lean#L807) · [第 16 条 · 完整前件与适用依据分支](条文补录13201.lean#L249) · [第 17 条 · 及时办理](条文补录1202.lean#L286) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L1073) · [第 19 条 · 日数余量](条文补录002.lean#L2422) · [第 20 条 · 数量上限](条文补录101.lean#L1791) · [第 22 条 · 期限余量](数值规则.lean#L1284) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L747) · [第 24 条 · 条件义务](条文补录402.lean#L769) · [第 25 条 · 说明与告知内容核对](条文补录3001.lean#L168) · [第 26 条 · 制定编制主体](条文补录2201.lean#L272) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L988) · [第 28 条 · 并列义务](条文补录402.lean#L782) · [第 29 条 · 义务](行为规范007.lean#L292) · [30](江苏省殡葬管理条例.lean#L11) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 32 条 · 会同办理](条文补录1202.lean#L299) · [33](江苏省殡葬管理条例.lean#L28) · [第 34 条 · 义务](行为规范007.lean#L296) · [第 35 条 · 义务](行为规范007.lean#L300) · [第 36 条 · 并列原则核对](条文补录1401.lean#L1053) · [第 37 条 · 鼓励事项](条文补录1502.lean#L418) · [第 38 条 · 禁止事项明示除外核对](条文补录8601.lean#L137) · [第 39 条 · 规定要求核对](条文补录1401.lean#L1066) · [第 40 条 · 禁止事项明示除外核对](条文补录8601.lean#L155) · [第 41 条 · 义务](行为规范007.lean#L304) · [第 42 条 · 义务](行为规范007.lean#L308) · [第 43 条 · 义务](行为规范007.lean#L312) · [第 44 条 · 逐年办理](条文补录1202.lean#L312) · [第 45 条 · 清单许可适用](条文补录2001.lean#L181) · [第 46 条 · 阶段义务](条文补录501.lean#L873) · [第 47 条 · 限期指令核对](条文补录2601.lean#L236) · [第 48 条 · 罚款区间](条文补录002.lean#L2435) · [第 49 条 · 罚款区间](条文补录002.lean#L2448) · [第 50 条 · 倍数罚款](条文补录101.lean#L1803) · [第 51 条 · 限期指令核对](条文补录2601.lean#L250) · [第 52 条 · 罚款区间](条文补录002.lean#L2461) · [第 53 条 · 刑事责任分支](条文补录1002.lean#L52) · [第 54 条 · 施行日](条文补录14203.lean#L168) |
| [江苏省民用航空条例](原文/江苏省民用航空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1316) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L521) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L401) · [第 4 条 · 义务](行为规范007.lean#L330) · [第 5 条 · 职责分工事项](条文补录801.lean#L1016) · [第 6 条 · 义务](行为规范007.lean#L334) · [第 7 条 · 鼓励与支持事项](条文补录1502.lean#L432) · [第 8 条 · 规定要求核对](条文补录1401.lean#L1079) · [第 9 条 · 分句明示机构与承办事项](条文补录16201.lean#L172) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L1013) · [第 11 条 · 普遍禁止](条文补录702.lean#L287) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L1004) · [第 13 条 · 义务](行为规范007.lean#L338) · [第 14 条 · 义务](行为规范007.lean#L342) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L768) · [第 16 条 · 义务](行为规范007.lean#L346) · [第 17 条 · 义务](行为规范007.lean#L350) · [第 18 条 · 禁止行为](条文补录002.lean#L2500) · [第 19 条 · 义务](行为规范007.lean#L354) · [第 20 条 · 条件义务](条文补录402.lean#L795) · [第 21 条 · 分句条件义务](条文补录602.lean#L820) · [第 22 条 · 义务](行为规范007.lean#L358) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L1091) · [24](江苏省民用航空条例.lean#L11) · [第 25 条 · 规定要求核对](条文补录1401.lean#L1092) · [第 26 条 · 义务](行为规范007.lean#L362) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L636) · [第 28 条 · 条件义务](条文补录402.lean#L808) · [第 29 条 · 书面方式](条文补录1202.lean#L325) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L1109) · [第 31 条 · 会同分工核对](条文补录4401.lean#L172) · [第 32 条 · 禁止行为](条文补录002.lean#L2522) · [第 33 条 · 立即办理](条文补录1202.lean#L338) · [第 34 条 · 并列义务](条文补录402.lean#L821) · [第 35 条 · 义务与禁止](条文补录602.lean#L833) · [第 36 条 · 义务](行为规范007.lean#L366) · [第 37 条 · 明示办理依据和办理记录](条文补录10901.lean#L403) · [第 38 条 · 依指定依据办理](条文补录1202.lean#L351) · [第 39 条 · 政策表述与资格](条文补录1902.lean#L41) · [第 40 条 · 支持事项](条文补录1502.lean#L446) · [第 41 条 · 义务](行为规范007.lean#L370) · [第 42 条 · 义务](行为规范007.lean#L374) · [第 43 条 · 适用语境与履行义务](条文补录13801.lean#L691) · [第 44 条 · 前件合读与履行义务](条文补录15302.lean#L1127) · [第 45 条 · 义务](行为规范007.lean#L378) · [第 46 条 · 义务](行为规范007.lean#L382) · [第 47 条 · 根据实际情况办理](条文补录1801.lean#L558) · [第 48 条 · 政策表述与事项](条文补录1902.lean#L55) · [第 49 条 · 义务](行为规范007.lean#L386) · [第 50 条 · 阶段义务](条文补录501.lean#L886) · [第 51 条 · 义务](行为规范007.lean#L390) · [第 52 条 · 并列五项任务](条文补录1101.lean#L1313) · [第 53 条 · 鼓励事项](条文补录1502.lean#L460) · [第 54 条 · 县级以上职责](条文补录702.lean#L300) · [第 55 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L810) · [第 56 条 · 县级以上职责](条文补录702.lean#L313) · [第 57 条 · 鼓励事项](条文补录1502.lean#L474) · [第 58 条 · 政策表述与事项](条文补录1902.lean#L69) · [59](江苏省民用航空条例.lean#L32) · [第 60 条 · 罚款区间](数值规则.lean#L1311) · [第 61 条 · 阶段义务](条文补录501.lean#L899) · [第 62 条 · 责令改正事项核对](条文补录8901.lean#L101) · [第 63 条 · 刑事责任分支](条文补录1002.lean#L78) · [第 64 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L64) · [第 65 条 · 条内完整释义与用语一致性](条文补录19401.lean#L220) · [第 66 条 · 施行日](条文补录14203.lean#L182) |
| [江苏省民营经济促进条例](原文/江苏省民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1331) · [第 2 条 · 地域和事项](条文补录302.lean#L930) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L416) · [第 4 条 · 义务](行为规范007.lean#L397) · [第 5 条 · 直接负责事项](条文补录801.lean#L1031) · [第 6 条 · 义务](行为规范007.lean#L401) · [第 7 条 · 转引依据与办理记录](条文补录13501.lean#L138) · [第 8 条 · 县级以上职责](条文补录702.lean#L326) · [第 9 条 · 制度建立和完善分项核对](条文补录7201.lean#L386) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L392) · [第 11 条 · 两项禁止](条文补录602.lean#L846) · [第 12 条 · 义务](行为规范007.lean#L405) · [第 13 条 · 两项措施逐项核对](条文补录10401.lean#L1019) · [第 14 条 · 义务](行为规范007.lean#L409) · [15](江苏省民营经济促进条例.lean#L11) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L1038) · [第 17 条 · 义务限定核对·行为方式](条文补录10001.lean#L390) · [第 18 条 · 对应履行行为与禁止行为](条文补录9501.lean#L96) · [第 19 条 · 义务](行为规范007.lean#L413) · [第 20 条 · 义务](行为规范007.lean#L417) · [第 21 条 · 义务](行为规范007.lean#L421) · [第 22 条 · 义务](行为规范007.lean#L425) · [第 23 条 · 并列四项任务](条文补录1101.lean#L1326) · [第 24 条 · 明示途径核对](条文补录2701.lean#L649) · [第 25 条 · 义务](行为规范007.lean#L429) · [第 26 条 · 义务](行为规范007.lean#L433) · [第 27 条 · 义务](行为规范007.lean#L437) · [第 28 条 · 义务](行为规范007.lean#L441) · [第 29 条 · 义务](行为规范007.lean#L445) · [第 30 条 · 义务](行为规范007.lean#L449) · [第 31 条 · 义务](行为规范007.lean#L453) · [第 32 条 · 义务](行为规范007.lean#L457) · [第 33 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L829) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L848) · [第 35 条 · 义务](行为规范007.lean#L461) · [第 36 条 · 政策表述与事项](条文补录1902.lean#L83) · [第 37 条 · 政策表述与事项](条文补录1902.lean#L97) · [第 38 条 · 义务](行为规范007.lean#L465) · [第 39 条 · 义务](行为规范007.lean#L469) · [第 40 条 · 前件合读与履行义务](条文补录15302.lean#L1145) · [第 41 条 · 义务](行为规范007.lean#L473) · [42](江苏省民营经济促进条例.lean#L27) · [第 43 条 · 健全或完善事项](条文补录1601.lean#L1026) · [第 44 条 · 义务](行为规范007.lean#L477) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L1132) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L1039) · [第 47 条 · 前件合读与履行义务](条文补录15302.lean#L1163) · [第 48 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L760) · [第 49 条 · 明示义务主体与共同条件](条文补录27201.lean#L156) · [第 50 条 · 义务](行为规范007.lean#L481) · [第 51 条 · 按明文援引核对办理](条文补录9401.lean#L487) · [第 52 条 · 分句条件禁止](条文补录602.lean#L859) · [第 53 条 · 工作措施与目标分列核对](条文补录10401.lean#L1057) · [第 54 条 · 义务](行为规范007.lean#L485) · [第 55 条 · 义务](行为规范007.lean#L489) · [第 56 条 · 期限余量](数值规则.lean#L1326) · [第 57 条 · 义务](行为规范007.lean#L493) · [第 58 条 · 可选行为记录](条文补录9901.lean#L810) · [第 59 条 · 政策表述与事项](条文补录14827.lean#L13) · [第 60 条 · 权利和选项分句分别核对](条文补录10301.lean#L220) · [第 61 条 · 禁止](行为规范007.lean#L497) · [第 62 条 · 逐项禁令核对](条文补录4301.lean#L508) · [第 63 条 · 逐项禁令核对](条文补录4301.lean#L524) · [第 64 条 · 及时办理](条文补录1202.lean#L364) · [第 65 条 · 明示途径核对](条文补录2701.lean#L662) · [第 66 条 · 义务与禁止](条文补录602.lean#L872) · [第 67 条 · 县级以上职责](条文补录702.lean#L339) · [第 68 条 · 义务](行为规范007.lean#L501) · [第 69 条 · 条件禁止](条文补录402.lean#L834) · [第 70 条 · 另有规定例外核对](条文补录8001.lean#L371) · [第 71 条 · 分句条件义务](条文补录602.lean#L885) · [第 72 条 · 条件义务](条文补录402.lean#L847) · [第 73 条 · 义务](行为规范007.lean#L505) · [第 74 条 · 处罚转致核对](条文补录3301.lean#L180) · [第 75 条 · 施行日](条文补录002.lean#L2540) |
| [江苏省气候资源保护和开发利用条例](原文/江苏省气候资源保护和开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18) | 37 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L101) · [第 2 条 · 条件履责分支核对](条文补录3701.lean#L782) · [第 3 条 · 义务](行为规范007.lean#L512) · [第 4 条 · 县级以上职责](条文补录702.lean#L352) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L825) · [第 6 条 · 两项措施逐项核对](条文补录10401.lean#L1076) · [第 7 条 · 义务](行为规范007.lean#L516) · [第 8 条 · 授权范围和办理记录](条文补录10901.lean#L420) · [第 9 条 · 分句条件禁止](条文补录602.lean#L898) · [第 10 条 · 规定要求核对](条文补录1401.lean#L1105) · [第 11 条 · 义务](行为规范007.lean#L520) · [第 12 条 · 义务](行为规范007.lean#L524) · [第 13 条 · 义务](行为规范007.lean#L528) · [第 14 条 · 明示途径核对](条文补录2701.lean#L675) · [第 15 条 · 义务](行为规范007.lean#L532) · [16](江苏省气候资源保护和开发利用条例.lean#L11) · [第 17 条 · 符合要求核对](条文补录3801.lean#L292) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L1152) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L1020) · [第 20 条 · 并列义务](条文补录402.lean#L860) · [21](江苏省气候资源保护和开发利用条例.lean#L27) · [第 22 条 · 向字限定与同案行为核对](条文补录8101.lean#L296) · [第 23 条 · 义务](行为规范007.lean#L536) · [第 24 条 · 县级以上职责](条文补录702.lean#L365) · [第 25 条 · 义务](行为规范007.lean#L540) · [第 26 条 · 义务](行为规范007.lean#L544) · [第 27 条 · 条件义务](条文补录402.lean#L873) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L1172) · [第 29 条 · 县级以上职责](条文补录702.lean#L378) · [第 30 条 · 政策表述与事项](条文补录1902.lean#L111) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L1192) · [第 32 条 · 义务](行为规范007.lean#L548) · [第 33 条 · 罚款区间](条文补录002.lean#L2553) · [第 34 条 · 罚款区间](数值规则.lean#L1340) · [第 35 条 · 刑事责任分支](条文补录1002.lean#L91) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L827) · [第 37 条 · 施行日](条文补录14203.lean#L196) |
| [江苏省气象灾害防御条例](原文/江苏省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc9bf5f5740e7) | 45 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L347) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 4 条 · 行政区域与归属范围](条文补录31601.lean#L98) · [第 5 条 · 义务](行为规范007.lean#L555) · [第 6 条 · 义务](行为规范007.lean#L559) · [第 7 条 · 义务](行为规范007.lean#L563) · [第 8 条 · 义务](行为规范007.lean#L567) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L298) · [第 10 条 · 义务](行为规范007.lean#L571) · [第 11 条 · 义务](行为规范007.lean#L575) · [第 12 条 · 义务](行为规范007.lean#L579) · [第 13 条 · 义务](行为规范007.lean#L583) · [第 14 条 · 义务](行为规范007.lean#L587) · [第 15 条 · 义务](行为规范007.lean#L591) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L1181) · [第 17 条 · 鼓励事项](条文补录1502.lean#L488) · [第 18 条 · 义务](行为规范007.lean#L595) · [第 19 条 · 义务](行为规范007.lean#L599) · [20](江苏省气象灾害防御条例.lean#L11) · [第 21 条 · 条件义务](条文补录402.lean#L886) · [第 22 条 · 义务](行为规范007.lean#L603) · [第 23 条 · 分句条件义务](条文补录602.lean#L911) · [24](江苏省气象灾害防御条例.lean#L27) · [第 25 条 · 符合要求核对](条文补录3801.lean#L306) · [第 26 条 · 阶段义务](条文补录501.lean#L912) · [第 27 条 · 义务](行为规范007.lean#L607) · [第 28 条 · 事项与原文指定办理方](条文补录18801.lean#L300) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L708) · [第 30 条 · 义务](行为规范007.lean#L611) · [第 31 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L317) · [第 32 条 · 义务](行为规范007.lean#L615) · [第 33 条 · 义务](行为规范007.lean#L619) · [第 34 条 · 义务](行为规范007.lean#L623) · [第 35 条 · 并列分句核对义务与禁止](条文补录16501.lean#L84) · [第 36 条 · 义务](行为规范007.lean#L627) · [第 37 条 · 数量下限](条文补录101.lean#L1834) · [第 38 条 · 罚款区间](条文补录003.lean#L14) · [第 39 条 · 罚款区间](条文补录003.lean#L27) · [第 40 条 · 会同机构与办理环节](条文补录7501.lean#L101) · [第 41 条 · 任一情形](条文补录003.lean#L40) · [第 42 条 · 罚款区间](数值规则.lean#L1353) · [第 43 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L147) · [第 44 条 · 列举行为处分核对](条文补录3401.lean#L152) · [第 45 条 · 施行日](条文补录14203.lean#L210) |
| [江苏省水上搜寻救助条例](原文/江苏省水上搜寻救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd) | 45 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L209) · [第 2 条 · 地域和事项](条文补录302.lean#L946) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L715) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L431) · [第 5 条 · 义务](行为规范007.lean#L634) · [6](江苏省水上搜寻救助条例.lean#L11) · [7](江苏省水上搜寻救助条例.lean#L26) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L266) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L844) · [第 10 条 · 义务](行为规范007.lean#L638) · [第 11 条 · 分项义务](条文补录302.lean#L963) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L1052) · [第 13 条 · 分项义务](条文补录302.lean#L985) · [第 14 条 · 组织开展职责核对](条文补录2801.lean#L702) · [第 15 条 · 义务](行为规范007.lean#L642) · [第 16 条 · 鼓励事项](条文补录1502.lean#L502) · [第 17 条 · 依法办理主体核对](条文补录5501.lean#L166) · [第 18 条 · 条件义务](条文补录402.lean#L899) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L444) · [第 20 条 · 义务](行为规范007.lean#L646) · [第 21 条 · 普遍禁止](条文补录702.lean#L391) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L777) · [第 23 条 · 条件义务](条文补录402.lean#L912) · [第 24 条 · 立即办理](条文补录1202.lean#L377) · [第 25 条 · 明示途径核对](条文补录2701.lean#L688) · [第 26 条 · 办理场合与履行记录](条文补录10701.lean#L843) · [第 27 条 · 立即办理](条文补录1202.lean#L390) · [第 28 条 · 普遍禁止](条文补录702.lean#L404) · [第 29 条 · 当时授权分支核对](条文补录3701.lean#L796) · [第 30 条 · 分句条件义务](条文补录602.lean#L924) · [第 31 条 · 及时办理](条文补录1202.lean#L403) · [第 32 条 · 分句条件义务](条文补录602.lean#L937) · [第 33 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L164) · [第 34 条 · 条件义务](条文补录402.lean#L925) · [第 35 条 · 普遍禁止](条文补录702.lean#L417) · [第 36 条 · 义务](行为规范007.lean#L650) · [第 37 条 · 刑事责任分支](条文补录1002.lean#L104) · [第 38 条 · 任一情形](条文补录003.lean#L56) · [第 39 条 · 罚款区间](数值规则.lean#L1366) · [第 40 条 · 刑事责任分支](条文补录1002.lean#L117) · [第 41 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L479) · [第 42 条 · 追责前提及认定核对](条文补录13701.lean#L587) · [第 43 条 · 两类引用要求核对](条文补录5201.lean#L1212) · [第 44 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L114) · [第 45 条 · 施行日](条文补录003.lean#L75) |
| [江苏省水利工程管理条例](原文/江苏省水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1346) · [第 2 条 · 地域和事项](条文补录302.lean#L1006) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L734) · [第 5 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 6 条 · 两处明示条件及对应事项核对](条文补录14807.lean#L12) · [7](江苏省水利工程管理条例.lean#L11) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L861) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L316) · [第 10 条 · 办理管理主体](条文补录2201.lean#L285) · [第 11 条 · 职责分配中的具体承办事项](条文补录21501.lean#L31) · [第 12 条 · 办理管理主体](条文补录2201.lean#L298) · [第 13 条 · 办理管理主体](条文补录2201.lean#L311) · [第 14 条 · 适用语境与禁止行为](条文补录13801.lean#L725) · [15](江苏省水利工程管理条例.lean#L24) · [第 16 条 · 条件义务](条文补录402.lean#L938) · [第 18 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L197) · [第 19 条 · 同一事项的多项并列要求](条文补录31901.lean#L23) · [第 20 条 · 地方治理明确措施的记录](条文补录21101.lean#L411) · [第 21 条 · 擅自行为限制](条文补录1301.lean#L1235) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1248) · [第 23 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 24 条 · 条件义务](条文补录402.lean#L951) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L701) · [第 26 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 27 条 · 制定编制主体](条文补录2201.lean#L324) · [第 28 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 29 条 · 法律法规转致](条文补录1002.lean#L130) · [第 30 条 · 刑事责任分支](条文补录1002.lean#L143) · [第 31 条 · 条件许可行为](条文补录901.lean#L1780) · [32](江苏省水利工程管理条例.lean#L41) · [第 33 条 · 刑事责任分支](条文补录1002.lean#L156) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L753) · [第 35 条 · 施行日](条文补录14203.lean#L224) |
| [江苏省水土保持条例](原文/江苏省水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a) | 37 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L227) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L320) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L446) · [第 4 条 · 义务](行为规范007.lean#L657) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L430) · [第 6 条 · 义务](行为规范007.lean#L661) · [第 7 条 · 公告发布主体](条文补录2201.lean#L337) · [第 8 条 · 义务](行为规范007.lean#L665) · [第 9 条 · 义务](行为规范007.lean#L669) · [第 10 条 · 数量下限](条文补录101.lean#L1847) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L810) · [第 12 条 · 义务](行为规范007.lean#L673) · [第 13 条 · 条件义务](条文补录402.lean#L964) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L236) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1261) · [第 16 条 · 义务](行为规范007.lean#L677) · [17](江苏省水土保持条例.lean#L11) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L824) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L1227) · [第 20 条 · 按条内指引核对完整前件与禁止分支](条文补录18501.lean#L198) · [第 21 条 · 条件义务](条文补录402.lean#L977) · [第 22 条 · 义务](行为规范007.lean#L681) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L794) · [第 24 条 · 规定要求核对](条文补录1401.lean#L1118) · [第 25 条 · 义务](行为规范007.lean#L685) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L861) · [第 27 条 · 条件义务](条文补录402.lean#L990) · [第 28 条 · 义务](行为规范007.lean#L689) · [29](江苏省水土保持条例.lean#L28) · [第 30 条 · 义务](行为规范007.lean#L693) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L838) · [第 32 条 · 普遍禁止](条文补录702.lean#L443) · [第 33 条 · 义务](行为规范007.lean#L697) · [第 34 条 · 罚款区间](数值规则.lean#L1385) · [第 35 条 · 罚款区间](条文补录003.lean#L88) · [第 36 条 · 任一情形](条文补录003.lean#L101) · [第 37 条 · 施行日](条文补录14203.lean#L238) |
| [江苏省水库管理条例](原文/江苏省水库管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3) | 46 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L192) · [第 3 条 · 各级职责](条文补录702.lean#L456) · [第 4 条 · 县级以上职责](条文补录702.lean#L469) · [第 5 条 · 规划方案核对](条文补录1401.lean#L1131) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L794) · [第 7 条 · 办理管理主体](条文补录2201.lean#L350) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L267) · [第 9 条 · 决定审批主体](条文补录2201.lean#L363) · [第 10 条 · 条件义务](条文补录402.lean#L1016) · [第 11 条 · 加强工作](条文补录1701.lean#L597) · [第 12 条 · 义务](行为规范007.lean#L743) · [第 13 条 · 并列义务](条文补录402.lean#L1029) · [第 14 条 · 前件合读与禁止行为](条文补录15302.lean#L1343) · [第 15 条 · 直接负责事项](条文补录801.lean#L1061) · [16](江苏省水库管理条例.lean#L11) · [第 17 条 · 任一情形](条文补录003.lean#L213) · [第 18 条 · 任一情形](条文补录003.lean#L229) · [第 19 条 · 及时办理](条文补录1202.lean#L416) · [第 20 条 · 阶段义务](条文补录501.lean#L925) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L401) · [第 22 条 · 并列义务](条文补录402.lean#L1042) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L1242) · [第 24 条 · 并列义务](条文补录402.lean#L1055) · [第 25 条 · 事前履责分支核对](条文补录3701.lean#L852) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1274) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L506) · [第 28 条 · 数量上限](条文补录101.lean#L1870) · [第 29 条 · 义务](行为规范007.lean#L747) · [第 30 条 · 义务](行为规范007.lean#L751) · [第 31 条 · 义务](行为规范007.lean#L755) · [第 32 条 · 义务](行为规范007.lean#L759) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L763) · [第 34 条 · 义务](行为规范007.lean#L763) · [第 35 条 · 首项核对明列禁止](条文补录17501.lean#L222) · [第 36 条 · 义务](行为规范007.lean#L767) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L1036) · [第 38 条 · 加强工作](条文补录1701.lean#L610) · [第 39 条 · 规定要求核对](条文补录1401.lean#L1144) · [第 40 条 · 法律法规转致](条文补录1002.lean#L169) · [第 41 条 · 罚款区间](数值规则.lean#L1411) · [第 42 条 · 任一情形](条文补录003.lean#L246) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L810) · [第 44 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L102) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L826) · [第 46 条 · 施行日](条文补录14203.lean#L252) |
| [江苏省水文条例](原文/江苏省水文条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9) | 35 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L119) · [第 2 条 · 适用语境与履行义务](条文补录13801.lean#L742) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1078) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L779) · [第 5 条 · 义务](行为规范007.lean#L774) · [第 6 条 · 义务](行为规范007.lean#L778) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L571) · [第 8 条 · 条件义务](条文补录402.lean#L1068) · [第 9 条 · 决定审批主体](条文补录2201.lean#L376) · [第 10 条 · 分项义务](条文补录302.lean#L1059) · [第 11 条 · 阶段义务](条文补录501.lean#L938) · [第 12 条 · 两项禁止](条文补录602.lean#L950) · [第 13 条 · 义务](行为规范007.lean#L782) · [第 14 条 · 并列两项任务](条文补录1101.lean#L1339) · [第 15 条 · 并列两项任务](条文补录1101.lean#L1352) · [第 16 条 · 义务](行为规范007.lean#L786) · [第 17 条 · 义务](行为规范007.lean#L790) · [第 18 条 · 依指定依据办理](条文补录1202.lean#L429) · [第 19 条 · 普遍禁止](条文补录702.lean#L482) · [第 20 条 · 义务](行为规范007.lean#L794) · [第 21 条 · 会同分工核对](条文补录4401.lean#L188) · [第 22 条 · 组织实施主体](条文补录2201.lean#L389) · [第 23 条 · 符合要求核对](条文补录3801.lean#L334) · [24](江苏省水文条例.lean#L11) · [第 25 条 · 条件义务](条文补录402.lean#L1081) · [26](江苏省水文条例.lean#L39) · [第 27 条 · 两项禁止](条文补录602.lean#L963) · [第 28 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 29 条 · 义务](行为规范007.lean#L798) · [第 30 条 · 首项核对明列禁止](条文补录17501.lean#L243) · [第 31 条 · 依指定依据办理](条文补录1202.lean#L442) · [第 32 条 · 处罚转致核对](条文补录3301.lean#L194) · [第 33 条 · 罚款区间](数值规则.lean#L1427) · [第 34 条 · 罚款区间](条文补录003.lean#L265) · [第 35 条 · 施行日](条文补录14203.lean#L266) |
| [江苏省水污染防治条例](原文/江苏省水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a) | 84 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1361) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L361) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L461) · [第 4 条 · 义务](行为规范007.lean#L805) · [第 5 条 · 职责分工事项](条文补录801.lean#L1076) · [第 6 条 · 义务](行为规范007.lean#L809) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L759) · [第 8 条 · 规定要求核对](条文补录1401.lean#L1157) · [第 9 条 · 义务](行为规范007.lean#L813) · [第 10 条 · 各级职责](条文补录702.lean#L495) · [第 11 条 · 义务](行为规范007.lean#L817) · [第 12 条 · 义务](行为规范007.lean#L821) · [第 13 条 · 条件义务](条文补录402.lean#L1094) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L175) · [15](江苏省水污染防治条例.lean#L11) · [第 16 条 · 条件义务](条文补录402.lean#L1107) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L416) · [第 18 条 · 分句条件义务](条文补录602.lean#L976) · [第 19 条 · 对字限定与同案行为核对](条文补录8101.lean#L311) · [第 20 条 · 义务](行为规范007.lean#L825) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1287) · [第 22 条 · 分句条件义务](条文补录602.lean#L989) · [第 23 条 · 义务](行为规范007.lean#L829) · [第 24 条 · 分句条件义务](条文补录602.lean#L1002) · [第 25 条 · 条件义务](条文补录402.lean#L1120) · [第 26 条 · 分句条件义务](条文补录602.lean#L1015) · [第 27 条 · 义务](行为规范007.lean#L833) · [第 28 条 · 完整引文语境下的履行义务](条文补录17801.lean#L335) · [第 29 条 · 义务](行为规范007.lean#L837) · [第 30 条 · 义务](行为规范007.lean#L841) · [第 31 条 · 义务](行为规范007.lean#L845) · [第 32 条 · 前件合读与履行义务](条文补录15302.lean#L1361) · [第 33 条 · 条件义务](条文补录402.lean#L1133) · [第 34 条 · 义务](行为规范007.lean#L849) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L355) · [第 36 条 · 单类引用要求核对](条文补录5201.lean#L1257) · [第 37 条 · 明示必要前提与行为顺序](条文补录23301.lean#L40) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L867) · [第 39 条 · 义务](行为规范007.lean#L853) · [第 40 条 · 义务](行为规范007.lean#L857) · [第 41 条 · 义务](行为规范007.lean#L861) · [第 42 条 · 义务](行为规范007.lean#L865) · [第 43 条 · 条件义务](条文补录402.lean#L1146) · [第 44 条 · 首项明确行为的履行义务](条文补录18401.lean#L436) · [第 45 条 · 统筹职责核对](条文补录2801.lean#L715) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L1300) · [第 47 条 · 分句条件义务](条文补录602.lean#L1028) · [第 48 条 · 鼓励事项](条文补录1502.lean#L516) · [第 49 条 · 同一记录办理事项核对](条文补录6701.lean#L795) · [第 50 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L28) · [第 51 条 · 并列两项任务](条文补录1101.lean#L1365) · [第 52 条 · 义务](行为规范007.lean#L869) · [第 53 条 · 义务](行为规范007.lean#L873) · [第 54 条 · 义务](行为规范007.lean#L877) · [第 55 条 · 组织开展活动](条文补录1701.lean#L623) · [第 56 条 · 应为事项正反记录核对](条文补录9701.lean#L1212) · [第 57 条 · 义务](行为规范007.lean#L881) · [第 58 条 · 规定要求核对](条文补录1401.lean#L1170) · [第 59 条 · 义务](行为规范007.lean#L885) · [第 60 条 · 义务](行为规范007.lean#L889) · [第 61 条 · 义务](行为规范007.lean#L893) · [第 62 条 · 参照办理的可比性及事项](条文补录21601.lean#L90) · [第 63 条 · 统筹职责核对](条文补录2801.lean#L728) · [第 64 条 · 依指定依据办理](条文补录1202.lean#L455) · [第 65 条 · 前件合读与履行义务](条文补录15302.lean#L1379) · [第 66 条 · 加强工作](条文补录1701.lean#L636) · [第 67 条 · 义务](行为规范007.lean#L897) · [68](江苏省水污染防治条例.lean#L27) · [第 69 条 · 制定编制主体](条文补录2201.lean#L402) · [第 70 条 · 义务](行为规范007.lean#L901) · [第 71 条 · 义务](行为规范007.lean#L905) · [第 72 条 · 组织职责核对](条文补录2801.lean#L741) · [第 73 条 · 义务](行为规范007.lean#L909) · [第 74 条 · 条件下的两项义务](条文补录602.lean#L1041) · [第 75 条 · 条件义务](条文补录402.lean#L1159) · [第 76 条 · 处罚转致核对](条文补录3301.lean#L208) · [第 77 条 · 罚款区间](数值规则.lean#L1443) · [第 78 条 · 罚款区间](条文补录003.lean#L282) · [第 79 条 · 罚款区间](条文补录003.lean#L295) · [第 80 条 · 罚款区间](条文补录003.lean#L308) · [第 81 条 · 条件义务](条文补录402.lean#L1172) · [第 82 条 · 刑事责任分支](条文补录1002.lean#L182) · [第 83 条 · 规定要求核对](条文补录1401.lean#L1183) · [第 84 条 · 施行日](条文补录14203.lean#L280) |
| [江苏省水资源管理条例](原文/江苏省水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef) | 50 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L46) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L375) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L232) · [第 4 条 · 义务](行为规范007.lean#L916) · [第 5 条 · 直接负责事项](条文补录801.lean#L1091) · [第 6 条 · 办理管理主体](条文补录2201.lean#L415) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L1232) · [第 8 条 · 会同机构与办理环节](条文补录7501.lean#L116) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L754) · [第 10 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L411) · [第 11 条 · 鼓励事项](条文补录1502.lean#L530) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L1052) · [第 13 条 · 报请办理环节与受文机关](条文补录29201.lean#L152) · [第 14 条 · 组织实施主体](条文补录2201.lean#L428) · [第 15 条 · 义务](行为规范007.lean#L920) · [第 16 条 · 条件下的两项禁止](条文补录602.lean#L1054) · [第 17 条 · 条件义务](条文补录402.lean#L1185) · [第 18 条 · 明示途径核对](条文补录2701.lean#L714) · [第 19 条 · 义务](行为规范007.lean#L924) · [第 20 条 · 并列义务](条文补录402.lean#L1198) · [第 21 条 · 义务](行为规范007.lean#L928) · [第 22 条 · 义务](行为规范007.lean#L932) · [第 23 条 · 明示办理依据和办理记录](条文补录10901.lean#L437) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1313) · [第 25 条 · 义务](行为规范007.lean#L936) · [第 26 条 · 义务](行为规范007.lean#L940) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L879) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L866) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L880) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1326) · [第 31 条 · 义务](行为规范007.lean#L944) · [第 32 条 · 主体权利行使](条文补录901.lean#L1806) · [第 33 条 · 义务](行为规范007.lean#L948) · [34](江苏省水资源管理条例.lean#L11) · [35](江苏省水资源管理条例.lean#L33) · [第 36 条 · 两类引用要求核对](条文补录5201.lean#L1272) · [第 37 条 · 并列三项任务](条文补录1101.lean#L1378) · [第 38 条 · 擅自行为限制](条文补录1301.lean#L1339) · [第 39 条 · 义务](行为规范007.lean#L952) · [第 40 条 · 办理管理主体](条文补录2201.lean#L441) · [第 41 条 · 依指定依据办理](条文补录1202.lean#L468) · [第 42 条 · 法律法规转致](条文补录1002.lean#L195) · [第 43 条 · 列举行为处分核对](条文补录3401.lean#L166) · [第 44 条 · 责令事项及前提核对](条文补录13701.lean#L605) · [第 45 条 · 罚款区间](数值规则.lean#L1456) · [第 46 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L192) · [第 47 条 · 罚款区间](条文补录003.lean#L321) · [第 48 条 · 罚款区间](条文补录003.lean#L337) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L842) · [第 50 条 · 施行日](条文补录14203.lean#L294) |
| [江苏省水路交通运输条例](原文/江苏省水路交通运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1376) · [第 2 条 · 地域和事项](条文补录302.lean#L1080) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1196) · [第 4 条 · 义务](行为规范007.lean#L959) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L536) · [第 6 条 · 义务](行为规范007.lean#L963) · [第 7 条 · 义务](行为规范007.lean#L967) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L370) · [第 9 条 · 规划方案核对](条文补录1401.lean#L1209) · [第 10 条 · 县级以上职责](条文补录702.lean#L508) · [第 11 条 · 依法履行事项核对](条文补录5501.lean#L180) · [第 12 条 · 办理管理主体](条文补录2201.lean#L454) · [第 13 条 · 并列行动分别核对](条文补录6001.lean#L385) · [第 14 条 · 义务](行为规范007.lean#L971) · [第 15 条 · 义务](行为规范007.lean#L975) · [16](江苏省水路交通运输条例.lean#L11) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L522) · [第 18 条 · 数量上限](条文补录101.lean#L1882) · [第 19 条 · 义务](行为规范007.lean#L979) · [第 20 条 · 义务](行为规范007.lean#L983) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L811) · [第 22 条 · 办理管理主体](条文补录2201.lean#L467) · [第 23 条 · 会同职责核对](条文补录2801.lean#L767) · [第 24 条 · 规定要求核对](条文补录1401.lean#L1222) · [第 25 条 · 另有规定例外核对](条文补录8001.lean#L386) · [第 26 条 · 逐项履行和适用性核对](条文补录7901.lean#L152) · [第 27 条 · 义务](行为规范007.lean#L987) · [第 28 条 · 依指定依据办理](条文补录1202.lean#L481) · [第 29 条 · 禁止行为](条文补录003.lean#L350) · [第 30 条 · 禁止行为](条文补录003.lean#L371) · [第 31 条 · 任一情形](条文补录003.lean#L391) · [第 32 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 33 条 · 前件合读与履行义务](条文补录15302.lean#L1397) · [第 34 条 · 义务接收对象核对](条文补录2901.lean#L236) · [第 35 条 · 依指定依据办理](条文补录1202.lean#L494) · [第 36 条 · 单独分句中的履行义务](条文补录16401.lean#L461) · [第 37 条 · 义务](行为规范007.lean#L991) · [第 38 条 · 并列两项任务](条文补录1101.lean#L1391) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 40 条 · 任一情形](条文补录003.lean#L407) · [第 41 条 · 义务](行为规范007.lean#L995) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L597) · [第 43 条 · 按明文援引核对办理](条文补录9401.lean#L525) · [第 44 条 · 义务](行为规范007.lean#L999) · [第 45 条 · 组织实施主体](条文补录2201.lean#L480) · [第 46 条 · 首项明确行为的履行义务](条文补录18401.lean#L453) · [第 47 条 · 分句条件义务](条文补录602.lean#L1067) · [第 48 条 · 主语或事项与履行记录](条文补录10701.lean#L897) · [第 49 条 · 禁止行为](条文补录003.lean#L426) · [第 50 条 · 分句条件禁止](条文补录602.lean#L1080) · [第 51 条 · 日数余量](条文补录003.lean#L448) · [52](江苏省水路交通运输条例.lean#L32) · [第 53 条 · 并列三项任务](条文补录1101.lean#L1404) · [第 54 条 · 地方治理明确措施的记录](条文补录21101.lean#L430) · [第 55 条 · 政策表述与事项](条文补录1902.lean#L125) · [第 56 条 · 义务](行为规范007.lean#L1003) · [第 57 条 · 义务](行为规范007.lean#L1007) · [第 58 条 · 义务](行为规范007.lean#L1011) · [第 59 条 · 同一记录办理事项核对](条文补录6701.lean#L827) · [第 60 条 · 义务](行为规范007.lean#L1015) · [第 61 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L1068) · [第 62 条 · 明列事项的承办核对](条文补录10601.lean#L318) · [第 63 条 · 义务](行为规范007.lean#L1019) · [第 64 条 · 首项明确行为的选择办理](条文补录18401.lean#L470) · [第 66 条 · 义务](行为规范007.lean#L1023) · [第 67 条 · 义务](行为规范007.lean#L1027) · [第 68 条 · 罚款区间](条文补录003.lean#L462) · [第 69 条 · 任一情形](条文补录003.lean#L483) · [第 70 条 · 罚款区间](数值规则.lean#L1469) · [第 71 条 · 处理依据转引核对](条文补录13701.lean#L623) · [第 72 条 · 列举行为处分核对](条文补录3401.lean#L180) · [第 73 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L215) · [第 74 条 · 前件合读与履行义务](条文补录15302.lean#L1415) · [第 75 条 · 按引导语核对前两项的归属](条文补录16301.lean#L895) · [第 76 条 · 施行日](条文补录14203.lean#L308) |
| [江苏省河道管理条例](原文/江苏省河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626) | 58 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L137) · [第 2 条 · 地域和事项](条文补录302.lean#L1097) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L476) · [第 4 条 · 义务](行为规范007.lean#L1034) · [第 5 条 · 职责分工事项](条文补录801.lean#L1106) · [第 6 条 · 乡镇和街道职责](条文补录702.lean#L521) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L772) · [第 8 条 · 主体权利行使](条文补录901.lean#L1819) · [第 9 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L156) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L520) · [第 11 条 · 义务](行为规范007.lean#L1038) · [第 12 条 · 依指定依据办理](条文补录1202.lean#L507) · [第 13 条 · 义务](行为规范007.lean#L1042) · [第 14 条 · 义务](行为规范007.lean#L1046) · [第 15 条 · 义务](行为规范007.lean#L1050) · [第 16 条 · 义务](行为规范007.lean#L1054) · [第 17 条 · 义务](行为规范007.lean#L1058) · [第 18 条 · 义务](行为规范007.lean#L1062) · [第 19 条 · 条件下的两项义务](条文补录602.lean#L1093) · [第 20 条 · 义务](行为规范007.lean#L1066) · [第 21 条 · 义务](行为规范007.lean#L1070) · [第 22 条 · 义务](行为规范007.lean#L1074) · [第 23 条 · 义务](行为规范007.lean#L1078) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L400) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1352) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1365) · [第 27 条 · 首项核对明列禁止](条文补录17501.lean#L264) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1378) · [第 29 条 · 义务](行为规范007.lean#L1082) · [30](江苏省河道管理条例.lean#L11) · [第 31 条 · 条件义务](条文补录402.lean#L1211) · [第 32 条 · 条件义务](条文补录402.lean#L1224) · [33](江苏省河道管理条例.lean#L29) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L415) · [第 35 条 · 报请办理环节与受文机关](条文补录29201.lean#L170) · [第 36 条 · 规划方案核对](条文补录1401.lean#L1235) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L894) · [第 38 条 · 义务](行为规范007.lean#L1086) · [第 39 条 · 直接负责事项](条文补录801.lean#L1121) · [第 40 条 · 许可条件与依据](条文补录2101.lean#L298) · [第 41 条 · 分句条件义务](条文补录602.lean#L1106) · [第 42 条 · 条件义务](条文补录402.lean#L1237) · [第 43 条 · 明示条件下不受特定限制](条文补录23201.lean#L50) · [第 44 条 · 依指定依据办理](条文补录1202.lean#L520) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L1391) · [第 46 条 · 列举行为处分核对](条文补录3401.lean#L194) · [第 47 条 · 罚款区间](数值规则.lean#L1483) · [第 48 条 · 罚款区间](条文补录003.lean#L502) · [第 49 条 · 罚款区间](条文补录003.lean#L516) · [第 50 条 · 罚款区间](条文补录003.lean#L530) · [第 51 条 · 罚款区间](条文补录003.lean#L544) · [第 52 条 · 罚款区间](条文补录003.lean#L557) · [第 53 条 · 罚款区间](条文补录003.lean#L570) · [第 54 条 · 罚款区间](条文补录003.lean#L586) · [第 55 条 · 罚款区间](条文补录003.lean#L602) · [第 56 条 · 处理依据转引核对](条文补录13701.lean#L641) · [第 57 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 58 条 · 施行日](条文补录14203.lean#L322) |
| [江苏省法律援助条例](原文/江苏省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1391) · [第 2 条 · 地域和事项](条文补录302.lean#L1113) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L491) · [第 4 条 · 义务](行为规范008.lean#L12) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L551) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L351) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L462) · [第 8 条 · 政策表述与事项](条文补录1902.lean#L139) · [第 9 条 · 义务](行为规范008.lean#L16) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L1287) · [第 11 条 · 义务](行为规范008.lean#L20) · [第 12 条 · 实际情况和需要核对](条文补录7401.lean#L566) · [第 13 条 · 实际情况和需要核对](条文补录7401.lean#L581) · [第 14 条 · 会同办理](条文补录1202.lean#L533) · [第 15 条 · 义务](行为规范008.lean#L24) · [第 16 条 · 对应履行行为与禁止行为](条文补录14820.lean#L12) · [第 17 条 · 逐项权限核对](条文补录4301.lean#L540) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L828) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L912) · [第 20 条 · 任一情形](条文补录003.lean#L616) · [第 21 条 · 分句条件义务](条文补录602.lean#L1119) · [第 22 条 · 适用语境与选择办理](条文补录13801.lean#L776) · [第 23 条 · 义务](行为规范008.lean#L28) · [第 24 条 · 首项明确行为的选择办理](条文补录18401.lean#L487) · [第 25 条 · 主体许可行为](条文补录902.lean#L12) · [26](江苏省法律援助条例.lean#L11) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L843) · [第 28 条 · 分句条件义务](条文补录602.lean#L1132) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L929) · [第 30 条 · 任一情形](条文补录003.lean#L634) · [第 31 条 · 期限余量](数值规则.lean#L1496) · [第 32 条 · 及时办理](条文补录1202.lean#L546) · [第 33 条 · 阶段禁止](条文补录501.lean#L951) · [第 34 条 · 义务](行为规范008.lean#L32) · [第 35 条 · 日数余量](条文补录003.lean#L650) · [第 36 条 · 义务](行为规范008.lean#L36) · [第 37 条 · 义务](行为规范008.lean#L40) · [第 38 条 · 可选行为记录](条文补录9901.lean#L829) · [第 39 条 · 义务](行为规范008.lean#L44) · [第 40 条 · 条件义务](条文补录402.lean#L1250) · [41](江苏省法律援助条例.lean#L30) · [第 42 条 · 可选组织及规划](条文补录3101.lean#L1118) · [第 43 条 · 义务](行为规范008.lean#L48) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L1091) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L1104) · [第 46 条 · 义务](行为规范008.lean#L52) · [第 47 条 · 地方治理明确措施的记录](条文补录21101.lean#L449) · [第 48 条 · 另有规定援引核对](条文补录8001.lean#L401) · [第 49 条 · 刑事责任分支](条文补录1002.lean#L208) · [第 50 条 · 施行日](条文补录003.lean#L664) |
| [江苏省洪泽湖保护条例](原文/江苏省洪泽湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbae774391a) | 56 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L155) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L348) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L506) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1117) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L59) · [第 6 条 · 义务](行为规范008.lean#L59) · [第 7 条 · 鼓励与支持事项](条文补录1502.lean#L544) · [第 8 条 · 义务](行为规范008.lean#L63) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L468) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L282) · [第 11 条 · 义务](行为规范008.lean#L67) · [12](江苏省洪泽湖保护条例.lean#L11) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L610) · [第 14 条 · 分项禁止](条文补录302.lean#L1130) · [第 15 条 · 义务](行为规范008.lean#L71) · [第 16 条 · 义务](行为规范008.lean#L75) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1404) · [第 18 条 · 规划方案核对](条文补录1401.lean#L1248) · [第 19 条 · 直接负责事项](条文补录801.lean#L1136) · [第 20 条 · 义务](行为规范008.lean#L79) · [第 21 条 · 并列义务](条文补录402.lean#L1263) · [第 22 条 · 统筹职责核对](条文补录2801.lean#L780) · [第 23 条 · 义务](行为规范008.lean#L83) · [第 24 条 · 义务](行为规范008.lean#L87) · [第 25 条 · 义务](行为规范008.lean#L91) · [第 26 条 · 层级履行核对](条文补录4701.lean#L193) · [第 27 条 · 条件义务](条文补录402.lean#L1276) · [第 28 条 · 义务](行为规范008.lean#L95) · [第 29 条 · 义务](行为规范008.lean#L99) · [第 30 条 · 义务](行为规范008.lean#L103) · [第 31 条 · 层级履行核对](条文补录4701.lean#L208) · [第 32 条 · 义务](行为规范008.lean#L107) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L537) · [第 34 条 · 许可条件与依据](条文补录2101.lean#L311) · [第 35 条 · 组织开展活动](条文补录1701.lean#L649) · [第 36 条 · 许可条件与依据](条文补录2101.lean#L324) · [第 37 条 · 义务](行为规范008.lean#L111) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L1417) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L1430) · [第 40 条 · 义务](行为规范008.lean#L115) · [第 41 条 · 义务](行为规范008.lean#L119) · [第 42 条 · 义务](行为规范008.lean#L123) · [第 43 条 · 义务](行为规范008.lean#L127) · [第 44 条 · 义务](行为规范008.lean#L131) · [第 45 条 · 加强工作](条文补录1701.lean#L662) · [第 46 条 · 根据实际情况办理](条文补录1801.lean#L623) · [第 47 条 · 义务](行为规范008.lean#L135) · [第 48 条 · 义务](行为规范008.lean#L139) · [第 49 条 · 法律法规转致](条文补录1002.lean#L221) · [第 50 条 · 刑事责任分支](条文补录1002.lean#L234) · [第 51 条 · 罚款区间](数值规则.lean#L1509) · [52](江苏省洪泽湖保护条例.lean#L33) · [第 53 条 · 义务](行为规范008.lean#L143) · [第 54 条 · 适用语境与选择办理](条文补录13801.lean#L793) · [第 55 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 56 条 · 施行日](条文补录14203.lean#L336) |
| [江苏省测绘地理信息条例](原文/江苏省测绘地理信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c5a7de120594) | 64 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L173) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L362) · [第 3 条 · 义务](行为规范008.lean#L150) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L454) · [第 5 条 · 义务](行为规范008.lean#L154) · [第 6 条 · 直接负责事项](条文补录801.lean#L1151) · [第 7 条 · 并列义务](条文补录402.lean#L1289) · [第 8 条 · 义务](行为规范008.lean#L158) · [第 9 条 · 义务](行为规范008.lean#L162) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L908) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L1084) · [第 12 条 · 条件义务](条文补录402.lean#L1302) · [第 13 条 · 义务](行为规范008.lean#L166) · [第 14 条 · 条件义务](条文补录402.lean#L1315) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L727) · [第 16 条 · 条件义务](条文补录402.lean#L1328) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L430) · [第 18 条 · 多项原则分项复核](条文补录5901.lean#L521) · [第 19 条 · 条件义务](条文补录402.lean#L1341) · [第 20 条 · 条件义务](条文补录402.lean#L1354) · [第 21 条 · 同句分段核对禁止与义务](条文补录13001.lean#L192) · [第 22 条 · 条件下的两项义务](条文补录602.lean#L1145) · [第 23 条 · 规定要求核对](条文补录1401.lean#L1261) · [第 24 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L232) · [第 25 条 · 义务](行为规范008.lean#L170) · [26](江苏省测绘地理信息条例.lean#L11) · [第 27 条 · 加强工作](条文补录1701.lean#L675) · [第 28 条 · 依指定依据办理](条文补录1202.lean#L559) · [第 29 条 · 义务](行为规范008.lean#L174) · [第 30 条 · 分句条件义务](条文补录602.lean#L1158) · [第 31 条 · 工作日数余量](条文补录003.lean#L677) · [第 32 条 · 义务](行为规范008.lean#L178) · [第 33 条 · 会同机构与办理环节](条文补录7501.lean#L131) · [第 34 条 · 义务](行为规范008.lean#L182) · [第 35 条 · 义务](行为规范008.lean#L186) · [第 36 条 · 组织活动](条文补录1701.lean#L688) · [第 37 条 · 并列义务](条文补录402.lean#L1367) · [第 38 条 · 禁止](行为规范008.lean#L190) · [第 39 条 · 按项核对列明范围](条文补录9301.lean#L539) · [第 40 条 · 义务](行为规范008.lean#L194) · [第 41 条 · 义务](行为规范008.lean#L198) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L740) · [第 43 条 · 义务](行为规范008.lean#L202) · [第 44 条 · 分句条件义务](条文补录602.lean#L1171) · [第 45 条 · 义务](行为规范008.lean#L206) · [第 46 条 · 组织实施主体](条文补录2201.lean#L493) · [第 47 条 · 两类引用要求核对](条文补录5201.lean#L1302) · [第 48 条 · 禁止](行为规范008.lean#L210) · [第 49 条 · 条件义务](条文补录402.lean#L1380) · [第 50 条 · 工作日数余量](条文补录003.lean#L691) · [第 51 条 · 义务](行为规范008.lean#L214) · [第 52 条 · 义务](行为规范008.lean#L218) · [第 53 条 · 逐年办理](条文补录1202.lean#L572) · [第 54 条 · 义务](行为规范008.lean#L222) · [第 55 条 · 义务](行为规范008.lean#L226) · [第 56 条 · 建立或设立事项](条文补录1601.lean#L1130) · [第 57 条 · 刑事责任分支](条文补录1002.lean#L247) · [第 58 条 · 罚款区间](数值规则.lean#L1524) · [第 59 条 · 罚款区间](条文补录003.lean#L704) · [第 60 条 · 罚款区间](条文补录003.lean#L717) · [61](江苏省测绘地理信息条例.lean#L28) · [第 62 条 · 责令事项核对](条文补录2601.lean#L264) · [第 63 条 · 另有规定援引核对](条文补录8001.lean#L416) · [第 64 条 · 施行日](条文补录14203.lean#L350) |
| [江苏省海域使用管理条例](原文/江苏省海域使用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1406) · [第 2 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L151) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L1100) · [第 5 条 · 并列三项任务](条文补录1101.lean#L1417) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L190) · [第 7 条 · 义务](行为规范008.lean#L233) · [第 8 条 · 备案报送路径与载明机关](条文补录7801.lean#L40) · [第 9 条 · 明示前提的承办核对](条文补录10601.lean#L335) · [第 10 条 · 期限余量](数值规则.lean#L1537) · [第 11 条 · 义务](行为规范008.lean#L237) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L1433) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L352) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L250) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L858) · [第 16 条 · 工作日数余量](条文补录003.lean#L730) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L922) · [第 18 条 · 义务](行为规范008.lean#L241) · [第 19 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L946) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L810) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L936) · [22](江苏省海域使用管理条例.lean#L11) · [第 23 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 24 条 · 对字限定与同案行为核对](条文补录14806.lean#L26) · [第 25 条 · 条件禁止](条文补录402.lean#L1393) · [26](江苏省海域使用管理条例.lean#L35) · [第 27 条 · 加强工作](条文补录1701.lean#L701) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L845) · [第 29 条 · 分项义务](条文补录302.lean#L1153) · [第 30 条 · 规定要求核对](条文补录1401.lean#L1274) · [第 31 条 · 按明文援引核对办理](条文补录9401.lean#L544) · [第 32 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 33 条 · 阶段义务](条文补录501.lean#L964) · [第 34 条 · 义务](行为规范008.lean#L245) · [第 35 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L285) · [第 36 条 · 倍数罚款](条文补录101.lean#L1896) · [第 37 条 · 限期指令核对](条文补录2601.lean#L278) · [第 38 条 · 倍数罚款](条文补录101.lean#L1910) · [第 39 条 · 罚款区间](条文补录003.lean#L745) · [第 40 条 · 分句条件义务](条文补录602.lean#L1184) · [第 41 条 · 列举行为处分核对](条文补录3401.lean#L208) · [第 42 条 · 处理依据转引核对](条文补录13701.lean#L659) · [第 43 条 · 事项与原文指定办理方](条文补录18801.lean#L317) · [第 44 条 · 施行日](条文补录14203.lean#L364) |
| [江苏省海洋环境保护条例](原文/江苏省海洋环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1421) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L376) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1252) · [第 4 条 · 义务](行为规范008.lean#L252) · [第 5 条 · 条件义务](条文补录402.lean#L1406) · [第 6 条 · 逐年办理](条文补录1202.lean#L585) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1430) · [第 8 条 · 义务](行为规范008.lean#L256) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L827) · [第 10 条 · 义务](行为规范008.lean#L260) · [第 11 条 · 义务](行为规范008.lean#L264) · [第 12 条 · 义务](行为规范008.lean#L268) · [第 13 条 · 义务](行为规范008.lean#L272) · [第 14 条 · 义务](行为规范008.lean#L276) · [第 15 条 · 同一记录可选事项核对](条文补录6701.lean#L859) · [第 16 条 · 义务](行为规范008.lean#L280) · [第 17 条 · 首项核对列明范围](条文补录17501.lean#L285) · [第 18 条 · 义务](行为规范008.lean#L284) · [第 19 条 · 分句条件义务](条文补录602.lean#L1197) · [第 20 条 · 义务](行为规范008.lean#L288) · [第 21 条 · 条件下的两项义务](条文补录602.lean#L1210) · [第 22 条 · 办理管理主体](条文补录2201.lean#L506) · [23](江苏省海洋环境保护条例.lean#L11) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1443) · [第 25 条 · 义务](行为规范008.lean#L292) · [第 26 条 · 明示办理依据核对](条文补录6301.lean#L106) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L1116) · [28](江苏省海洋环境保护条例.lean#L28) · [第 29 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L572) · [第 30 条 · 同案两步履行核对](条文补录6001.lean#L445) · [第 31 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 32 条 · 单项禁止记录核对](条文补录10101.lean#L232) · [第 33 条 · 法律行政法规转致](条文补录1002.lean#L260) · [第 34 条 · 罚款区间](条文补录003.lean#L758) · [第 35 条 · 罚款区间](条文补录003.lean#L771) · [第 36 条 · 罚款区间](数值规则.lean#L1552) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L431) · [第 38 条 · 施行日](条文补录14203.lean#L378) |
| [江苏省海洋经济促进条例](原文/江苏省海洋经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1436) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L389) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L536) · [第 5 条 · 可选组织及规划](条文补录3101.lean#L1132) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L205) · [第 7 条 · 县级以上职责](条文补录702.lean#L534) · [第 8 条 · 健全或完善事项](条文补录1601.lean#L1143) · [第 9 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L361) · [第 10 条 · 义务](行为规范002.lean#L253) · [第 11 条 · 鼓励与支持事项](条文补录1502.lean#L558) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L886) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L793) · [第 14 条 · 政策表述与事项](条文补录1902.lean#L153) · [第 15 条 · 义务](行为规范002.lean#L257) · [第 16 条 · 义务](行为规范002.lean#L261) · [第 17 条 · 报批后单项程序核对](条文补录4501.lean#L90) · [第 18 条 · 义务](行为规范002.lean#L265) · [第 19 条 · 义务](行为规范002.lean#L269) · [第 20 条 · 义务](行为规范002.lean#L273) · [第 21 条 · 义务限定核对·原则要求](条文补录10001.lean#L432) · [22](江苏省海洋经济促进条例.lean#L11) · [第 23 条 · 义务](行为规范002.lean#L277) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L905) · [第 25 条 · 义务](行为规范002.lean#L281) · [第 26 条 · 义务](行为规范002.lean#L285) · [第 27 条 · 义务](行为规范002.lean#L289) · [第 28 条 · 义务](行为规范002.lean#L293) · [29](江苏省海洋经济促进条例.lean#L26) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L915) · [第 31 条 · 义务](行为规范002.lean#L297) · [第 32 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L791) · [第 33 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L810) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L1156) · [第 35 条 · 义务](行为规范002.lean#L301) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L924) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L943) · [第 38 条 · 义务](行为规范002.lean#L305) · [第 39 条 · 鼓励事项](条文补录1502.lean#L572) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L1095) · [第 41 条 · 义务](行为规范002.lean#L309) · [第 42 条 · 义务](行为规范002.lean#L313) · [第 43 条 · 会同机构与办理环节](条文补录7501.lean#L146) · [第 44 条 · 支持事项](条文补录1502.lean#L586) · [第 45 条 · 并列原则分项复核](条文补录5901.lean#L551) · [第 46 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L829) · [第 47 条 · 义务](行为规范002.lean#L317) · [第 48 条 · 义务](行为规范002.lean#L321) · [第 49 条 · 义务](行为规范002.lean#L325) · [第 50 条 · 并列四项任务](条文补录1101.lean#L1443) · [第 51 条 · 义务](行为规范002.lean#L329) · [第 52 条 · 施行日](条文补录14203.lean#L392) |
| [江苏省消费者权益保护条例](原文/江苏省消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a520c49ed0d11) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1451) · [第 2 条 · 适用语境与履行义务](条文补录13801.lean#L844) · [第 3 条 · 同案履行及禁止核对](条文补录6001.lean#L460) · [第 4 条 · 并列三项任务](条文补录1101.lean#L1456) · [第 5 条 · 主体权利行使](条文补录902.lean#L25) · [第 6 条 · 完整引文语境下的行使权利](条文补录17801.lean#L353) · [第 7 条 · 分句条件义务](条文补录602.lean#L1223) · [第 8 条 · 义务限定核对·用途限定](条文补录10001.lean#L453) · [第 9 条 · 及时办理](条文补录1202.lean#L598) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L1272) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L475) · [第 12 条 · 条件下的两项义务](条文补录602.lean#L1236) · [第 13 条 · 阶段义务](条文补录501.lean#L977) · [第 14 条 · 条件许可行为](条文补录902.lean#L38) · [第 15 条 · 分句条件义务](条文补录602.lean#L1249) · [第 16 条 · 规定要求核对](条文补录1401.lean#L1287) · [第 17 条 · 立即办理](条文补录1202.lean#L611) · [18](江苏省消费者权益保护条例.lean#L11) · [第 19 条 · 数量下限](条文补录101.lean#L1927) · [第 20 条 · 期限余量](数值规则.lean#L1565) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L1292) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L854) · [第 23 条 · 任一情形](条文补录003.lean#L784) · [第 24 条 · 任一情形](条文补录003.lean#L804) · [第 25 条 · 任一情形](条文补录003.lean#L824) · [第 27 条 · 条件义务](条文补录402.lean#L1419) · [第 28 条 · 日数余量](条文补录003.lean#L843) · [第 29 条 · 与字限定与同案行为核对](条文补录8101.lean#L326) · [第 30 条 · 同案两步履行核对](条文补录6001.lean#L490) · [第 31 条 · 日数余量](条文补录003.lean#L859) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L875) · [第 33 条 · 分句条件义务](条文补录602.lean#L1262) · [第 34 条 · 阶段义务](条文补录501.lean#L990) · [第 35 条 · 义务](行为规范008.lean#L299) · [第 36 条 · 义务](行为规范008.lean#L303) · [第 37 条 · 义务](行为规范008.lean#L307) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L1312) · [第 39 条 · 数量下限](条文补录101.lean#L1939) · [40](江苏省消费者权益保护条例.lean#L27) · [第 41 条 · 条件下的两项义务](条文补录602.lean#L1275) · [第 42 条 · 任一情形](条文补录003.lean#L874) · [第 43 条 · 条件权利行使](条文补录902.lean#L51) · [第 44 条 · 完整引文语境下的履行义务](条文补录17801.lean#L371) · [第 45 条 · 义务](行为规范008.lean#L311) · [第 46 条 · 并列三项任务](条文补录1101.lean#L1469) · [第 47 条 · 同句分段核对义务与权利](条文补录14825.lean#L48) · [第 48 条 · 义务](行为规范008.lean#L315) · [第 49 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L862) · [第 50 条 · 按项核对办理要求](条文补录9301.lean#L556) · [第 51 条 · 支持职责核对](条文补录2801.lean#L806) · [第 52 条 · 分项义务](条文补录302.lean#L1177) · [第 53 条 · 主体许可行为](条文补录902.lean#L64) · [第 54 条 · 工作日数余量](条文补录003.lean#L892) · [第 55 条 · 许可条件与完整事项](条文补录2101.lean#L337) · [第 56 条 · 鼓励事项](条文补录1502.lean#L600) · [第 57 条 · 工作日数余量](条文补录003.lean#L906) · [第 58 条 · 工作日数余量](条文补录003.lean#L919) · [第 59 条 · 法律转致](条文补录1002.lean#L273) · [第 60 条 · 同案履行及禁止核对](条文补录6001.lean#L505) · [第 61 条 · 罚款区间](条文补录003.lean#L933) · [第 62 条 · 罚款区间](条文补录003.lean#L949) · [第 63 条 · 罚款区间](条文补录003.lean#L962) · [第 64 条 · 刑事责任分支](条文补录1002.lean#L286) · [第 65 条 · 参照执行与事项核对](条文补录8501.lean#L403) · [第 66 条 · 施行日](条文补录14203.lean#L406) |
| [江苏省消防条例](原文/江苏省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61) | 94 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1466) · [第 2 条 · 地域和事项](条文补录302.lean#L1198) · [第 3 条 · 明示工作方针与协调关系](条文补录25101.lean#L29) · [第 4 条 · 直接负责事项](条文补录801.lean#L1166) · [第 5 条 · 义务](行为规范008.lean#L322) · [第 6 条 · 普遍义务](条文补录702.lean#L547) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L297) · [第 8 条 · 地方活动月的月份和历法](条文补录31101.lean#L23) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L368) · [第 10 条 · 首项核对办理要求](条文补录17501.lean#L306) · [第 11 条 · 明确事项核对](条文补录3001.lean#L181) · [第 12 条 · 分项义务](条文补录302.lean#L1214) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L556) · [第 14 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L879) · [第 15 条 · 明示主体的整句选择办理](条文补录14901.lean#L385) · [第 16 条 · 各级职责](条文补录702.lean#L560) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L963) · [第 18 条 · 分项义务](条文补录302.lean#L1234) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L1451) · [第 20 条 · 清单义务适用](条文补录2001.lean#L195) · [第 21 条 · 义务](行为规范008.lean#L326) · [22](江苏省消防条例.lean#L11) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L891) · [第 24 条 · 义务](行为规范008.lean#L330) · [第 25 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L334) · [第 26 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L79) · [27](江苏省消防条例.lean#L27) · [第 28 条 · 标准规范核对](条文补录1401.lean#L1300) · [第 29 条 · 条件义务](条文补录402.lean#L1432) · [第 30 条 · 条件义务](条文补录402.lean#L1445) · [第 31 条 · 义务](行为规范008.lean#L334) · [第 32 条 · 乡镇和街道职责](条文补录702.lean#L573) · [第 33 条 · 前件合读与履行义务](条文补录15302.lean#L1469) · [第 34 条 · 前件和对应事项之同时办理](条文补录19501.lean#L872) · [第 35 条 · 规定要求核对](条文补录1401.lean#L1313) · [第 36 条 · 前件合读与履行义务](条文补录15302.lean#L1487) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 38 条 · 县级以上职责](条文补录702.lean#L586) · [第 39 条 · 明示办理依据核对](条文补录6301.lean#L122) · [第 40 条 · 条件义务](条文补录402.lean#L1458) · [第 41 条 · 前件合读与履行义务](条文补录15302.lean#L1505) · [第 42 条 · 及时办理](条文补录1202.lean#L624) · [第 43 条 · 分句条件义务](条文补录602.lean#L1288) · [第 44 条 · 两项义务分句核对](条文补录4901.lean#L199) · [第 45 条 · 阶段义务](条文补录501.lean#L1003) · [第 46 条 · 单独分句中的履行义务](条文补录16401.lean#L479) · [第 47 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L177) · [第 48 条 · 加强工作力度核对](条文补录2801.lean#L819) · [第 49 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L411) · [第 50 条 · 分句条件义务](条文补录602.lean#L1301) · [第 51 条 · 义务](行为规范008.lean#L338) · [第 52 条 · 规定要求核对](条文补录1401.lean#L1326) · [第 53 条 · 直接禁止行为](条文补录1301.lean#L1456) · [第 54 条 · 明确要求的前件与履行记录](条文补录17201.lean#L429) · [第 55 条 · 义务](行为规范008.lean#L342) · [第 56 条 · 周期办理](条文补录1202.lean#L637) · [第 57 条 · 组织职责核对](条文补录2801.lean#L832) · [第 58 条 · 义务](行为规范008.lean#L346) · [第 59 条 · 加强工作力度核对](条文补录2801.lean#L845) · [第 60 条 · 义务](行为规范008.lean#L350) · [第 61 条 · 并列两项任务](条文补录1101.lean#L1482) · [第 62 条 · 义务](行为规范008.lean#L354) · [第 63 条 · 建立或设立事项](条文补录1601.lean#L1169) · [第 64 条 · 义务](行为规范008.lean#L358) · [第 65 条 · 立即办理](条文补录1202.lean#L650) · [第 66 条 · 阶段义务](条文补录501.lean#L1016) · [第 67 条 · 办理管理主体](条文补录2201.lean#L519) · [第 68 条 · 分句条件义务](条文补录602.lean#L1314) · [第 69 条 · 义务](行为规范008.lean#L362) · [第 70 条 · 数量下限](条文补录101.lean#L1952) · [第 71 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L962) · [第 72 条 · 前件合读与选择办理](条文补录15302.lean#L1523) · [第 73 条 · 制定编制主体](条文补录2201.lean#L532) · [第 74 条 · 义务](行为规范008.lean#L366) · [第 75 条 · 明示主体的整句履行义务](条文补录14901.lean#L402) · [第 76 条 · 法律行政法规转致](条文补录1002.lean#L299) · [第 77 条 · 罚款区间](条文补录003.lean#L979) · [第 78 条 · 罚款区间](条文补录003.lean#L992) · [第 79 条 · 罚款区间](条文补录003.lean#L1006) · [第 80 条 · 罚款区间](条文补录003.lean#L1019) · [第 81 条 · 限期指令核对](条文补录2601.lean#L292) · [第 82 条 · 罚款区间](条文补录003.lean#L1032) · [第 83 条 · 罚款区间](条文补录003.lean#L1045) · [第 84 条 · 罚款区间](条文补录003.lean#L1061) · [第 85 条 · 罚款区间](条文补录003.lean#L1074) · [第 86 条 · 罚款区间](数值规则.lean#L1578) · [第 87 条 · 罚款区间](条文补录003.lean#L1087) · [第 88 条 · 罚款区间](条文补录003.lean#L1100) · [第 89 条 · 罚款区间](条文补录003.lean#L1113) · [第 90 条 · 刑事责任分支](条文补录1002.lean#L312) · [第 91 条 · 列举情形之一](条文补录302.lean#L1254) · [第 92 条 · 单类引用要求核对](条文补录5201.lean#L1317) · [第 93 条 · 单独分句中的履行义务](条文补录16401.lean#L497) · [第 94 条 · 施行日](条文补录14401.lean#L182) |
| [江苏省渔业港口和渔业船舶管理条例](原文/江苏省渔业港口和渔业船舶管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1481) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L417) · [第 3 条 · 县级以上职责](条文补录702.lean#L599) · [第 4 条 · 义务](行为规范008.lean#L373) · [5](江苏省渔业港口和渔业船舶管理条例.lean#L11) · [第 6 条 · 义务](行为规范008.lean#L377) · [第 7 条 · 规划方案核对](条文补录1401.lean#L1339) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L563) · [第 9 条 · 鼓励事项](条文补录1502.lean#L614) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L363) · [第 11 条 · 义务](行为规范008.lean#L381) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L504) · [第 13 条 · 制定编制主体](条文补录2201.lean#L545) · [第 14 条 · 禁止](行为规范008.lean#L385) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L1332) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L1132) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L596) · [第 18 条 · 义务](行为规范008.lean#L389) · [第 19 条 · 义务](行为规范008.lean#L393) · [第 20 条 · 条件义务](条文补录402.lean#L1471) · [第 21 条 · 义务](行为规范008.lean#L397) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L907) · [第 23 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L113) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L923) · [第 25 条 · 义务](行为规范008.lean#L401) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L431) · [第 27 条 · 义务](行为规范008.lean#L405) · [第 28 条 · 层级职责核对](条文补录4701.lean#L223) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L753) · [第 30 条 · 依法履行事项核对](条文补录5501.lean#L194) · [第 31 条 · 条件义务](条文补录402.lean#L1484) · [第 32 条 · 义务](行为规范008.lean#L409) · [33](江苏省渔业港口和渔业船舶管理条例.lean#L34) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L520) · [第 35 条 · 日数余量](条文补录003.lean#L1126) · [第 36 条 · 单类引用要求核对](条文补录5201.lean#L1332) · [第 37 条 · 义务](行为规范008.lean#L413) · [第 38 条 · 条件义务](条文补录402.lean#L1497) · [第 39 条 · 两项禁止](条文补录602.lean#L1327) · [第 40 条 · 义务](行为规范008.lean#L417) · [第 41 条 · 条件下的两项义务](条文补录602.lean#L1340) · [第 42 条 · 义务](行为规范008.lean#L421) · [第 43 条 · 法律法规转致](条文补录1002.lean#L325) · [第 44 条 · 罚款区间](条文补录003.lean#L1145) · [第 45 条 · 罚款区间](条文补录003.lean#L1158) · [第 46 条 · 罚款区间](条文补录003.lean#L1171) · [第 47 条 · 罚款区间](条文补录003.lean#L1184) · [第 48 条 · 罚款区间](数值规则.lean#L1591) · [第 49 条 · 责令事项核对](条文补录2601.lean#L306) · [第 50 条 · 罚款区间](条文补录003.lean#L1197) · [第 51 条 · 列举行为处分核对](条文补录3401.lean#L222) · [第 52 条 · 分项释义同一对象核对](条文补录9201.lean#L116) · [第 53 条 · 施行日](条文补录14203.lean#L420) |
| [江苏省渔业管理条例](原文/江苏省渔业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1496) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L390) · [第 3 条 · 义务](行为规范008.lean#L428) · [第 4 条 · 职责分工事项](条文补录801.lean#L1181) · [第 5 条 · 义务](行为规范008.lean#L432) · [6](江苏省渔业管理条例.lean#L11) · [第 7 条 · 分项义务](条文补录302.lean#L1275) · [第 8 条 · 分句条件义务](条文补录602.lean#L1353) · [第 9 条 · 明示依据与义务适用事项](条文补录25501.lean#L89) · [第 10 条 · 义务](行为规范008.lean#L436) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L1469) · [第 12 条 · 阶段义务](条文补录501.lean#L1029) · [第 13 条 · 任一情形](条文补录003.lean#L1210) · [第 14 条 · 条件许可行为](条文补录902.lean#L77) · [第 15 条 · 制定编制主体](条文补录2201.lean#L558) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L874) · [第 17 条 · 转引依据与办理记录](条文补录15002.lean#L10) · [第 18 条 · 分句条件义务](条文补录602.lean#L1366) · [第 19 条 · 单项禁止记录核对](条文补录15001.lean#L12) · [第 20 条 · 禁止性分句的行为核对](条文补录30201.lean#L308) · [第 21 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L389) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L1352) · [第 23 条 · 任一情形](条文补录003.lean#L1228) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1482) · [第 25 条 · 前件合读与禁止行为](条文补录15302.lean#L1541) · [第 26 条 · 明示同意或批准门槛核对](条文补录6901.lean#L25) · [27](江苏省渔业管理条例.lean#L28) · [第 28 条 · 义务](行为规范008.lean#L440) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1495) · [第 30 条 · 阶段义务](条文补录501.lean#L1042) · [第 31 条 · 县级以上职责](条文补录702.lean#L612) · [第 32 条 · 并列四项任务](条文补录1101.lean#L1495) · [第 33 条 · 条件禁止](条文补录402.lean#L1510) · [第 34 条 · 并列两项任务](条文补录1101.lean#L1508) · [第 35 条 · 义务](行为规范008.lean#L444) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L1148) · [第 37 条 · 罚款区间](条文补录003.lean#L1245) · [第 38 条 · 倍数罚款](条文补录101.lean#L1964) · [第 39 条 · 罚款区间](数值规则.lean#L1604) · [第 40 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L515) · [第 41 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L533) · [第 42 条 · 罚款上限](条文补录101.lean#L1978) · [第 43 条 · 罚款区间](条文补录003.lean#L1258) · [第 44 条 · 已有规定转致核对](条文补录3301.lean#L222) · [第 45 条 · 条件许可行为](条文补录902.lean#L90) · [第 46 条 · 刑事责任分支](条文补录1002.lean#L338) · [第 47 条 · 施行日](条文补录14203.lean#L434) |
| [江苏省湖泊保护条例](原文/江苏省湖泊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606) | 24 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L191) · [第 2 条 · 纳入或列入事项](条文补录1601.lean#L1182) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1352) · [第 4 条 · 义务](行为规范002.lean#L336) · [第 5 条 · 县级以上职责](条文补录702.lean#L625) · [6](江苏省湖泊保护条例.lean#L11) · [第 7 条 · 并列义务](条文补录402.lean#L1523) · [第 8 条 · 会同办理](条文补录1202.lean#L663) · [第 9 条 · 会同分工核对](条文补录4401.lean#L204) · [第 10 条 · 义务](行为规范002.lean#L340) · [第 11 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L168) · [第 12 条 · 分项禁止](条文补录302.lean#L1295) · [第 13 条 · 义务](行为规范002.lean#L344) · [第 14 条 · 规划方案核对](条文补录1401.lean#L1365) · [第 15 条 · 及时办理](条文补录1202.lean#L676) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1508) · [第 17 条 · 条件下的两项禁止](条文补录602.lean#L1379) · [第 18 条 · 义务](行为规范002.lean#L348) · [第 19 条 · 义务](行为规范002.lean#L352) · [第 20 条 · 义务](行为规范002.lean#L356) · [第 21 条 · 列举行为处分核对](条文补录3401.lean#L236) · [第 22 条 · 事项与原文指定办理方](条文补录18801.lean#L334) · [23](江苏省湖泊保护条例.lean#L30) · [第 24 条 · 施行日](条文补录14203.lean#L448) |
| [江苏省湿地保护条例](原文/江苏省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853) | 56 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L209) · [第 2 条 · 数量上限](条文补录101.lean#L1989) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L1559) · [4](江苏省湿地保护条例.lean#L11) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L220) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L1114) · [第 7 条 · 并列三项任务](条文补录1101.lean#L1521) · [第 8 条 · 鼓励与支持事项](条文补录1502.lean#L628) · [第 9 条 · 义务](行为规范008.lean#L451) · [第 10 条 · 各级职责](条文补录702.lean#L638) · [第 11 条 · 义务](行为规范008.lean#L455) · [第 12 条 · 义务](行为规范008.lean#L459) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L376) · [第 14 条 · 制定编制主体](条文补录2201.lean#L571) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L861) · [第 16 条 · 义务](行为规范008.lean#L463) · [17](江苏省湿地保护条例.lean#L26) · [第 18 条 · 条件义务](条文补录402.lean#L1536) · [第 19 条 · 工作日数余量](条文补录003.lean#L1272) · [第 20 条 · 条件义务](条文补录402.lean#L1549) · [第 21 条 · 数量上限](条文补录101.lean#L2002) · [第 22 条 · 义务](行为规范008.lean#L467) · [第 23 条 · 县级以上职责](条文补录702.lean#L651) · [第 24 条 · 条件许可行为](条文补录902.lean#L103) · [第 25 条 · 可选行为记录](条文补录9901.lean#L848) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L167) · [第 27 条 · 条件下的两项义务](条文补录602.lean#L1392) · [第 28 条 · 加强工作](条文补录1701.lean#L714) · [第 29 条 · 义务](行为规范008.lean#L471) · [第 30 条 · 各级职责](条文补录702.lean#L664) · [第 31 条 · 义务](行为规范008.lean#L475) · [第 32 条 · 立即办理](条文补录1202.lean#L689) · [第 33 条 · 鼓励事项](条文补录1502.lean#L642) · [第 34 条 · 义务](行为规范008.lean#L479) · [第 35 条 · 义务](行为规范008.lean#L483) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L636) · [第 37 条 · 义务](行为规范008.lean#L487) · [第 38 条 · 主体许可行为](条文补录902.lean#L116) · [第 39 条 · 义务](行为规范008.lean#L491) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L890) · [第 41 条 · 义务](行为规范008.lean#L495) · [第 42 条 · 义务](行为规范008.lean#L499) · [第 43 条 · 义务](行为规范008.lean#L503) · [第 44 条 · 公示材料内容核对](条文补录3001.lean#L194) · [第 45 条 · 义务](行为规范008.lean#L507) · [第 46 条 · 义务](行为规范008.lean#L511) · [第 47 条 · 正向行为及其限定核对](条文补录7601.lean#L1164) · [第 48 条 · 法律行政法规转致](条文补录1002.lean#L351) · [第 49 条 · 罚款区间](条文补录003.lean#L1289) · [第 50 条 · 罚款区间](数值规则.lean#L1621) · [第 51 条 · 同版引条前件](条文补录10201.lean#L138) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L906) · [第 53 条 · 依法许可事项核对](条文补录5501.lean#L208) · [第 54 条 · 条件许可行为](条文补录902.lean#L129) · [第 55 条 · 刑事责任分支](条文补录1002.lean#L364) · [第 56 条 · 施行日](条文补录14203.lean#L462) |
| [江苏省燃气管理条例](原文/江苏省燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1511) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L431) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1378) · [第 4 条 · 义务](行为规范008.lean#L518) · [5](江苏省燃气管理条例.lean#L11) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L554) · [第 7 条 · 义务](行为规范008.lean#L522) · [第 8 条 · 义务](行为规范008.lean#L526) · [第 9 条 · 义务](行为规范008.lean#L530) · [第 10 条 · 义务](行为规范008.lean#L534) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L950) · [第 12 条 · 转引依据与办理记录](条文补录13501.lean#L154) · [第 13 条 · 规定要求核对](条文补录1401.lean#L1391) · [第 14 条 · 依指定依据办理](条文补录1202.lean#L702) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L933) · [第 16 条 · 期限余量](数值规则.lean#L1634) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L446) · [第 18 条 · 办理管理主体](条文补录2201.lean#L584) · [第 19 条 · 阶段义务](条文补录501.lean#L1055) · [第 20 条 · 清单义务适用](条文补录2001.lean#L209) · [第 21 条 · 分项义务](条文补录302.lean#L1314) · [第 22 条 · 列举情形之一](条文补录302.lean#L1337) · [第 23 条 · 分项义务](条文补录302.lean#L1358) · [第 24 条 · 义务与禁止](条文补录602.lean#L1405) · [第 25 条 · 县级以上职责](条文补录702.lean#L677) · [第 26 条 · 分项义务](条文补录302.lean#L1381) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L964) · [第 28 条 · 义务](行为规范008.lean#L538) · [第 29 条 · 义务](行为规范008.lean#L542) · [第 30 条 · 提前量](条文补录101.lean#L2015) · [第 31 条 · 规定要求核对](条文补录1401.lean#L1404) · [第 32 条 · 义务](行为规范008.lean#L546) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L573) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1521) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L1195) · [第 36 条 · 鼓励事项](条文补录1502.lean#L656) · [第 37 条 · 分项禁止](条文补录302.lean#L1400) · [第 38 条 · 条件下的两项义务](条文补录602.lean#L1418) · [第 39 条 · 条件与行为同案核对](条文补录8201.lean#L56) · [第 40 条 · 事项与原文指定办理方](条文补录18801.lean#L351) · [第 41 条 · 并列义务](条文补录402.lean#L1562) · [第 42 条 · 分句条件义务](条文补录602.lean#L1431) · [第 43 条 · 阶段义务](条文补录501.lean#L1068) · [第 44 条 · 义务](行为规范008.lean#L550) · [第 45 条 · 义务](行为规范008.lean#L554) · [第 46 条 · 工作日数余量](条文补录003.lean#L1302) · [第 47 条 · 条件义务](条文补录402.lean#L1575) · [第 48 条 · 条件下的两项义务](条文补录602.lean#L1444) · [第 49 条 · 义务](行为规范008.lean#L558) · [第 50 条 · 义务](行为规范008.lean#L562) · [第 51 条 · 完整引文语境下的选择办理](条文补录17801.lean#L407) · [第 52 条 · 立即办理](条文补录1202.lean#L715) · [第 53 条 · 加强工作](条文补录1701.lean#L727) · [第 54 条 · 义务](行为规范008.lean#L566) · [第 55 条 · 义务](行为规范008.lean#L570) · [第 56 条 · 同案两步履行核对](条文补录6001.lean#L535) · [第 57 条 · 条件下的两项义务](条文补录602.lean#L1457) · [第 58 条 · 义务](行为规范008.lean#L574) · [第 59 条 · 日数余量](条文补录003.lean#L1315) · [第 60 条 · 罚款区间](条文补录003.lean#L1329) · [第 61 条 · 罚款区间](条文补录003.lean#L1342) · [第 62 条 · 罚款区间](条文补录003.lean#L1356) · [第 63 条 · 罚款上限](条文补录101.lean#L2027) · [第 64 条 · 罚款区间](条文补录003.lean#L1369) · [第 65 条 · 按引导语核对前两项的归属](条文补录16301.lean#L980) · [第 66 条 · 办理事项与权限核对](条文补录9801.lean#L264) · [第 67 条 · 施行日](条文补录14203.lean#L476) |
| [江苏省爱国卫生条例](原文/江苏省爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3) | 59 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L390) · [第 2 条 · 地域和事项](条文补录302.lean#L1427) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L848) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L571) · [5](江苏省爱国卫生条例.lean#L11) · [第 6 条 · 逐年活动月份核对](条文补录11301.lean#L26) · [第 7 条 · 乡镇和街道职责](条文补录702.lean#L690) · [第 8 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L896) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L997) · [第 10 条 · 义务](行为规范008.lean#L581) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L1208) · [第 12 条 · 义务](行为规范008.lean#L585) · [第 13 条 · 前件合读与履行义务](条文补录15302.lean#L1577) · [第 14 条 · 义务](行为规范008.lean#L589) · [第 15 条 · 义务](行为规范008.lean#L593) · [第 16 条 · 义务](行为规范008.lean#L597) · [17](江苏省爱国卫生条例.lean#L31) · [第 18 条 · 义务](行为规范008.lean#L601) · [第 19 条 · 义务](行为规范008.lean#L605) · [第 20 条 · 义务](行为规范008.lean#L609) · [第 21 条 · 义务](行为规范008.lean#L613) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L649) · [第 23 条 · 义务](行为规范008.lean#L617) · [第 24 条 · 义务](行为规范008.lean#L621) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L1595) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L611) · [第 27 条 · 义务](行为规范008.lean#L625) · [第 28 条 · 结合特定情况办理](条文补录1801.lean#L662) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L1613) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L1372) · [第 31 条 · 职责分工事项](条文补录801.lean#L1196) · [第 32 条 · 周期办理](条文补录1202.lean#L728) · [第 33 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L913) · [第 34 条 · 清单义务适用](条文补录2001.lean#L223) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L1133) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L1534) · [第 37 条 · 分句条件义务](条文补录602.lean#L1470) · [第 38 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L331) · [第 39 条 · 根据实际情况办理](条文补录1801.lean#L675) · [第 40 条 · 村居委员会职责](条文补录702.lean#L703) · [第 41 条 · 义务](行为规范008.lean#L629) · [第 42 条 · 前件合读与履行义务](条文补录15302.lean#L1631) · [第 43 条 · 并列义务](条文补录402.lean#L1588) · [第 44 条 · 前件合读与履行义务](条文补录15302.lean#L1649) · [第 46 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L93) · [第 47 条 · 期限余量](数值规则.lean#L1647) · [第 48 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L867) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L1221) · [第 50 条 · 社会公开](条文补录1202.lean#L741) · [第 51 条 · 加强工作力度核对](条文补录2801.lean#L858) · [第 52 条 · 阶段义务](条文补录501.lean#L1081) · [第 53 条 · 义务](行为规范008.lean#L633) · [第 54 条 · 罚款区间](条文补录003.lean#L1383) · [第 55 条 · 限期指令核对](条文补录2601.lean#L320) · [第 56 条 · 罚款区间](条文补录003.lean#L1396) · [第 57 条 · 罚款区间](条文补录003.lean#L1420) · [第 58 条 · 刑事责任分支](条文补录1002.lean#L377) · [第 59 条 · 施行日](条文补录14203.lean#L490) |
| [江苏省物业管理条例](原文/江苏省物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e) | 95 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1526) · [第 2 条 · 地域和事项](条文补录302.lean#L1444) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1234) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L471) · [第 5 条 · 义务](行为规范008.lean#L640) · [第 6 条 · 义务](行为规范008.lean#L644) · [第 7 条 · 阶段义务](条文补录501.lean#L1094) · [第 8 条 · 条件下的两项义务](条文补录602.lean#L1483) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L1247) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L1392) · [第 11 条 · 明示前提的承办核对](条文补录10601.lean#L369) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L389) · [13](江苏省物业管理条例.lean#L11) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L572) · [第 15 条 · 日数余量](条文补录003.lean#L1437) · [第 16 条 · 日数余量](条文补录003.lean#L1451) · [第 17 条 · 日数余量](条文补录003.lean#L1466) · [第 18 条 · 组织职责核对](条文补录2801.lean#L871) · [第 19 条 · 并列义务](条文补录402.lean#L1601) · [第 20 条 · 主体许可行为](条文补录902.lean#L142) · [第 21 条 · 可选行为及其限定核对](条文补录7601.lean#L1180) · [第 22 条 · 日数余量](条文补录003.lean#L1487) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L588) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L251) · [第 25 条 · 两条可选路径核对](条文补录5301.lean#L95) · [第 26 条 · 书面方式](条文补录1202.lean#L754) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L978) · [第 28 条 · 分项义务](条文补录302.lean#L1461) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L1260) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L1667) · [第 31 条 · 与字限定与同案行为核对](条文补录8101.lean#L341) · [32](江苏省物业管理条例.lean#L32) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L1412) · [第 34 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L589) · [第 35 条 · 制定编制主体](条文补录2201.lean#L597) · [第 36 条 · 条件义务](条文补录402.lean#L1614) · [第 37 条 · 分句条件义务](条文补录602.lean#L1496) · [第 38 条 · 向字限定与同案行为核对](条文补录8101.lean#L356) · [第 39 条 · 义务](行为规范008.lean#L648) · [第 40 条 · 阶段义务](条文补录501.lean#L1107) · [第 41 条 · 日数余量](条文补录003.lean#L1505) · [第 42 条 · 日数余量](条文补录003.lean#L1526) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L1196) · [第 44 条 · 期限余量](数值规则.lean#L1661) · [第 45 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L192) · [第 46 条 · 义务](行为规范008.lean#L652) · [第 47 条 · 义务](行为规范008.lean#L656) · [第 48 条 · 义务](行为规范008.lean#L660) · [第 49 条 · 并列义务](条文补录402.lean#L1627) · [第 50 条 · 条件下的两项义务](条文补录602.lean#L1509) · [第 51 条 · 数量上限](条文补录101.lean#L2038) · [第 52 条 · 义务](行为规范008.lean#L664) · [第 53 条 · 同案履行及禁止核对](条文补录6001.lean#L550) · [第 54 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L111) · [第 55 条 · 提前量](条文补录101.lean#L2051) · [第 56 条 · 提前量](条文补录101.lean#L2063) · [第 57 条 · 日数余量](条文补录003.lean#L1540) · [第 58 条 · 加强工作力度核对](条文补录2801.lean#L884) · [第 59 条 · 义务](行为规范008.lean#L668) · [第 60 条 · 适用语境与选择办理](条文补录13801.lean#L878) · [第 61 条 · 同一记录办理事项核对](条文补录6701.lean#L939) · [第 62 条 · 单项禁止记录核对](条文补录10101.lean#L252) · [第 63 条 · 数量上限](条文补录101.lean#L2077) · [第 64 条 · 明列事项的承办核对](条文补录10601.lean#L386) · [第 65 条 · 条件义务](条文补录402.lean#L1640) · [第 66 条 · 必经手续要求](条文补录3501.lean#L41) · [第 67 条 · 数量上限](条文补录101.lean#L2091) · [第 68 条 · 分项禁止](条文补录302.lean#L1481) · [第 69 条 · 前件合读与履行义务](条文补录15302.lean#L1685) · [第 70 条 · 业主参与及四分之三同意](条文补录201.lean#L13) · [第 71 条 · 条件义务](条文补录402.lean#L1653) · [第 72 条 · 办理管理主体](条文补录2201.lean#L610) · [第 73 条 · 义务](行为规范008.lean#L672) · [第 74 条 · 条件义务](条文补录402.lean#L1666) · [第 75 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1212) · [第 76 条 · 前件合读与履行义务](条文补录15302.lean#L1703) · [第 77 条 · 首项核对列明范围](条文补录17501.lean#L327) · [第 78 条 · 分句条件义务](条文补录602.lean#L1522) · [第 79 条 · 工作日数余量](条文补录003.lean#L1559) · [第 80 条 · 适用语境与履行义务](条文补录13801.lean#L895) · [第 81 条 · 可选组织及规划](条文补录3101.lean#L1146) · [第 82 条 · 责令限期改正事项核对](条文补录8901.lean#L116) · [第 83 条 · 限期指令核对](条文补录2601.lean#L334) · [第 84 条 · 罚款区间](条文补录003.lean#L1574) · [第 85 条 · 条件许可行为](条文补录902.lean#L155) · [第 86 条 · 罚款区间](条文补录003.lean#L1587) · [第 87 条 · 限期指令核对](条文补录2601.lean#L348) · [第 88 条 · 罚款区间](条文补录003.lean#L1600) · [第 89 条 · 罚款区间](条文补录003.lean#L1616) · [第 90 条 · 罚款区间](条文补录003.lean#L1630) · [第 91 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L551) · [第 92 条 · 明列前提下的处分对象及认定核对](条文补录17101.lean#L65) · [第 93 条 · 前件和对应事项之事实前提](条文补录19501.lean#L890) · [第 94 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L606) · [第 95 条 · 施行日](条文补录14203.lean#L504) |
| [江苏省特种设备安全条例](原文/江苏省特种设备安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c0026c0348) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1541) · [第 2 条 · 地域和事项](条文补录302.lean#L1509) · [第 3 条 · 原则适用核对](条文补录3801.lean#L404) · [第 4 条 · 义务](行为规范008.lean#L679) · [第 5 条 · 直接负责事项](条文补录801.lean#L1211) · [第 6 条 · 机构定位的正向归入](条文补录21201.lean#L144) · [第 7 条 · 明示必要前提与行为顺序](条文补录23301.lean#L56) · [第 8 条 · 义务](行为规范008.lean#L683) · [第 9 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L210) · [第 10 条 · 条件义务](条文补录402.lean#L1679) · [第 11 条 · 义务接收对象核对](条文补录2901.lean#L264) · [12](江苏省特种设备安全条例.lean#L11) · [第 13 条 · 分项义务](条文补录302.lean#L1526) · [第 14 条 · 条件义务](条文补录402.lean#L1692) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L992) · [第 16 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 17 条 · 工作日数余量](条文补录003.lean#L1643) · [第 18 条 · 主体许可行为](条文补录902.lean#L168) · [第 19 条 · 条件许可行为](条文补录902.lean#L181) · [第 20 条 · 规定要求核对](条文补录1401.lean#L1417) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L1432) · [第 22 条 · 义务与禁止](条文补录602.lean#L1535) · [第 23 条 · 义务](行为规范008.lean#L687) · [第 24 条 · 义务](行为规范008.lean#L691) · [25](江苏省特种设备安全条例.lean#L26) · [第 26 条 · 义务接收对象核对](条文补录2901.lean#L278) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L266) · [第 28 条 · 触发事实下的义务记录](条文补录12301.lean#L64) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L922) · [第 30 条 · 义务](行为规范008.lean#L695) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L626) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L1006) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L955) · [第 34 条 · 义务](行为规范008.lean#L699) · [第 35 条 · 任一情形](条文补录003.lean#L1656) · [第 36 条 · 任一情形](条文补录003.lean#L1674) · [第 37 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L447) · [第 38 条 · 义务](行为规范008.lean#L703) · [第 39 条 · 明示主体的整句履行义务](条文补录14901.lean#L419) · [第 40 条 · 法律行政法规转致](条文补录1002.lean#L390) · [第 41 条 · 罚款区间](条文补录003.lean#L1690) · [第 42 条 · 罚款区间](条文补录003.lean#L1703) · [第 43 条 · 任一情形](条文补录003.lean#L1716) · [第 44 条 · 罚款区间](数值规则.lean#L1675) · [第 45 条 · 罚款区间](条文补录003.lean#L1732) · [第 46 条 · 限期指令核对](条文补录2601.lean#L362) · [第 47 条 · 罚款区间](条文补录003.lean#L1747) · [第 48 条 · 罚款区间](条文补录003.lean#L1760) · [第 49 条 · 施行日](条文补录14203.lean#L518) |
| [江苏省献血条例](原文/江苏省献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9) | 40 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L119) · [第 2 条 · 制度运行与推行核对](条文补录15003.lean#L11) · [第 3 条 · 义务](行为规范008.lean#L710) · [第 4 条 · 职责主体与前置条件](条文补录19601.lean#L51) · [第 5 条 · 职责分工事项](条文补录801.lean#L1226) · [第 6 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L165) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L688) · [第 8 条 · 乡镇和街道职责](条文补录702.lean#L716) · [第 9 条 · 限定方式与选择办理](条文补录13801.lean#L912) · [第 10 条 · 完整引文语境下的选择办理](条文补录17801.lean#L425) · [第 11 条 · 列举的两种以上主体身份](条文补录31801.lean#L52) · [第 12 条 · 义务](行为规范008.lean#L714) · [第 13 条 · 条件禁止](条文补录402.lean#L1705) · [第 14 条 · 义务](行为规范008.lean#L718) · [第 15 条 · 鼓励事项](条文补录1502.lean#L670) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1547) · [第 17 条 · 经指定机关办理的程序前提](条文补录29201.lean#L188) · [第 18 条 · 义务](行为规范008.lean#L722) · [第 19 条 · 义务](行为规范008.lean#L726) · [第 20 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L77) · [第 21 条 · 义务](行为规范008.lean#L730) · [第 25 条 · 制度运行与推行核对](条文补录7201.lean#L461) · [第 26 条 · 分句条件义务](条文补录602.lean#L1548) · [第 27 条 · 事项与原文指定办理方](条文补录18801.lean#L368) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L1721) · [第 29 条 · 经指定机关办理的程序前提](条文补录29201.lean#L206) · [第 30 条 · 鼓励事项](条文补录1502.lean#L684) · [31](江苏省献血条例.lean#L11) · [32](江苏省献血条例.lean#L32) · [第 33 条 · 罚款区间](条文补录003.lean#L1773) · [第 34 条 · 罚款区间](数值规则.lean#L1688) · [第 35 条 · 任一情形](条文补录003.lean#L1787) · [第 36 条 · 罚款区间](条文补录003.lean#L1802) · [第 37 条 · 明确要求的前件与履行记录](条文补录17201.lean#L465) · [第 38 条 · 刑事责任分支](条文补录1002.lean#L403) · [第 39 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L64) · [第 40 条 · 施行日](条文补录14203.lean#L532) |
| [江苏省生产经营单位安全风险管理条例](原文/江苏省生产经营单位安全风险管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e69170190729eeef53bcc) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L408) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L236) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L252) · [第 4 条 · 义务](行为规范008.lean#L737) · [第 5 条 · 职责分工事项](条文补录801.lean#L1241) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L565) · [7](江苏省生产经营单位安全风险管理条例.lean#L11) · [第 8 条 · 义务](行为规范008.lean#L741) · [第 9 条 · 义务](行为规范008.lean#L745) · [第 10 条 · 条件下的义务与禁止](条文补录602.lean#L1561) · [第 11 条 · 规定要求核对](条文补录1401.lean#L1430) · [第 12 条 · 列举情形之一](条文补录302.lean#L1545) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L897) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L480) · [15](江苏省生产经营单位安全风险管理条例.lean#L30) · [第 16 条 · 义务](行为规范008.lean#L749) · [第 17 条 · 义务](行为规范008.lean#L753) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L766) · [第 19 条 · 对字限定与同案行为核对](条文补录8101.lean#L371) · [第 20 条 · 义务](行为规范008.lean#L757) · [第 21 条 · 义务](行为规范008.lean#L761) · [第 22 条 · 义务](行为规范008.lean#L765) · [第 23 条 · 加强工作](条文补录1701.lean#L740) · [第 24 条 · 罚款区间](条文补录003.lean#L1818) · [第 25 条 · 罚款区间](条文补录003.lean#L1836) · [第 26 条 · 罚款区间](数值规则.lean#L1701) · [第 27 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L174) · [第 28 条 · 制定编制主体](条文补录2201.lean#L623) · [第 29 条 · 施行日](条文补录003.lean#L1849) |
| [江苏省生态公益林条例](原文/江苏省生态公益林条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1556) · [第 2 条 · 分类列举的正向归入](条文补录21201.lean#L166) · [第 3 条 · 法律法规转致](条文补录1002.lean#L416) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L971) · [第 5 条 · 直接负责事项](条文补录801.lean#L1256) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L910) · [7](江苏省生态公益林条例.lean#L11) · [第 8 条 · 协调关系核对](条文补录2701.lean#L779) · [第 9 条 · 条件义务](条文补录402.lean#L1718) · [第 10 条 · 决定审批主体](条文补录2201.lean#L636) · [第 11 条 · 组织实施主体](条文补录2201.lean#L649) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L580) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L476) · [第 14 条 · 可选办理方式](条文补录3101.lean#L1160) · [第 15 条 · 分句条件义务](条文补录602.lean#L1574) · [第 16 条 · 鼓励事项](条文补录1502.lean#L698) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L701) · [第 18 条 · 义务事项明示除外核对](条文补录8601.lean#L173) · [第 19 条 · 组织职责核对](条文补录2801.lean#L923) · [20](江苏省生态公益林条例.lean#L33) · [第 21 条 · 按项核对明列禁止](条文补录9301.lean#L590) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1014) · [第 23 条 · 条件义务](条文补录402.lean#L1731) · [第 24 条 · 条件义务](条文补录402.lean#L1744) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L1452) · [第 26 条 · 义务](行为规范002.lean#L363) · [第 27 条 · 协同原则与两端核对](条文补录7701.lean#L71) · [第 28 条 · 义务](行为规范002.lean#L367) · [第 29 条 · 会同机构与办理环节](条文补录7501.lean#L161) · [第 30 条 · 限期指令核对](条文补录2601.lean#L376) · [第 31 条 · 倍数罚款](条文补录101.lean#L2104) · [第 32 条 · 倍数罚款](条文补录101.lean#L2118) · [第 33 条 · 列举行为行政处分核对](条文补录3401.lean#L250) · [第 34 条 · 处理依据转引核对](条文补录13701.lean#L677) |
| [江苏省生态环境保护条例](原文/江苏省生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563) | 87 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L426) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L445) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L272) · [第 4 条 · 各级职责](条文补录702.lean#L729) · [第 5 条 · 义务](行为规范008.lean#L772) · [第 6 条 · 并列义务](条文补录402.lean#L1757) · [第 7 条 · 鼓励事项](条文补录1502.lean#L712) · [第 8 条 · 依指定依据办理](条文补录1202.lean#L767) · [第 9 条 · 义务](行为规范008.lean#L776) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L498) · [第 11 条 · 义务](行为规范008.lean#L780) · [第 12 条 · 奖励适用对象核对](条文补录4801.lean#L312) · [第 13 条 · 义务](行为规范008.lean#L784) · [第 14 条 · 备案报送路径与载明机关](条文补录7801.lean#L55) · [第 15 条 · 县级以上职责](条文补录702.lean#L742) · [第 16 条 · 符合要求核对](条文补录3801.lean#L418) · [17](江苏省生态环境保护条例.lean#L11) · [第 18 条 · 配合职责核对](条文补录2801.lean#L936) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L951) · [第 20 条 · 义务](行为规范008.lean#L788) · [第 21 条 · 适用语境与选择办理](条文补录13801.lean#L929) · [第 22 条 · 义务](行为规范008.lean#L792) · [第 23 条 · 两项措施逐项核对](条文补录10401.lean#L1152) · [第 24 条 · 同一义务下的连续要求记录](条文补录13301.lean#L62) · [第 25 条 · 义务](行为规范008.lean#L796) · [26](江苏省生态环境保护条例.lean#L37) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L1273) · [第 28 条 · 逐年办理](条文补录1202.lean#L780) · [第 29 条 · 鼓励与支持事项](条文补录1502.lean#L726) · [第 30 条 · 清单义务适用](条文补录2001.lean#L237) · [第 31 条 · 阶段义务](条文补录501.lean#L1120) · [第 32 条 · 义务](行为规范008.lean#L800) · [第 33 条 · 义务](行为规范008.lean#L804) · [第 34 条 · 义务](行为规范008.lean#L808) · [第 35 条 · 义务](行为规范008.lean#L812) · [第 36 条 · 义务](行为规范008.lean#L816) · [第 37 条 · 义务](行为规范008.lean#L820) · [第 38 条 · 义务](行为规范008.lean#L824) · [第 39 条 · 义务](行为规范008.lean#L828) · [第 40 条 · 明示途径核对](条文补录2701.lean#L792) · [第 41 条 · 义务](行为规范008.lean#L832) · [第 42 条 · 编制文件](条文补录1601.lean#L1286) · [第 43 条 · 县级以上职责](条文补录702.lean#L755) · [第 44 条 · 制度建设动作核对](条文补录7201.lean#L491) · [第 45 条 · 两类引用要求核对](条文补录5201.lean#L1347) · [第 46 条 · 鼓励事项](条文补录1502.lean#L740) · [第 47 条 · 并列三项任务](条文补录1101.lean#L1534) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L1020) · [第 49 条 · 可选办理方式](条文补录3101.lean#L1174) · [第 50 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L292) · [第 51 条 · 首项核对办理要求](条文补录17501.lean#L348) · [第 52 条 · 单独分句中的禁止行为](条文补录16401.lean#L515) · [第 53 条 · 分句条件禁止](条文补录602.lean#L1587) · [第 54 条 · 会同办理](条文补录1202.lean#L793) · [第 55 条 · 县级以上职责](条文补录702.lean#L768) · [第 56 条 · 依明示要求办理](条文补录1801.lean#L714) · [第 57 条 · 推动职责核对](条文补录2801.lean#L949) · [第 58 条 · 数量下限](条文补录101.lean#L2132) · [第 59 条 · 依指定依据办理](条文补录1202.lean#L806) · [第 60 条 · 清单禁止适用](条文补录2001.lean#L251) · [第 61 条 · 条件义务](条文补录402.lean#L1770) · [第 62 条 · 义务](行为规范008.lean#L836) · [第 63 条 · 加强工作](条文补录1701.lean#L753) · [第 64 条 · 义务](行为规范008.lean#L840) · [第 65 条 · 会同办理](条文补录1202.lean#L819) · [第 66 条 · 鼓励事项](条文补录1502.lean#L754) · [第 67 条 · 直接禁止行为](条文补录1301.lean#L1560) · [第 68 条 · 工作日数余量](条文补录003.lean#L1862) · [第 69 条 · 政策表述与事项](条文补录1902.lean#L181) · [第 70 条 · 义务](行为规范008.lean#L844) · [第 71 条 · 义务](行为规范008.lean#L848) · [第 72 条 · 鼓励与支持事项](条文补录1502.lean#L768) · [第 73 条 · 并列四项任务](条文补录1101.lean#L1547) · [第 74 条 · 义务](行为规范008.lean#L852) · [第 75 条 · 并列义务](条文补录402.lean#L1783) · [第 76 条 · 直接禁止行为](条文补录1301.lean#L1573) · [第 77 条 · 义务](行为规范008.lean#L856) · [第 78 条 · 义务](行为规范008.lean#L860) · [第 79 条 · 单项政策用词核对](条文补录6401.lean#L637) · [第 80 条 · 义务](行为规范008.lean#L864) · [第 81 条 · 法律法规转致](条文补录1002.lean#L429) · [第 82 条 · 罚款区间](数值规则.lean#L1714) · [第 83 条 · 罚款区间](条文补录003.lean#L1877) · [第 84 条 · 罚款区间](条文补录003.lean#L1890) · [第 85 条 · 履职行为处分核对](条文补录3401.lean#L264) · [第 86 条 · 刑事责任分支](条文补录1002.lean#L442) · [第 87 条 · 施行日](条文补录14203.lean#L546) |
| [江苏省生活饮用水卫生监督条例](原文/江苏省生活饮用水卫生监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6) | 39 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L137) · [第 2 条 · 地域和事项](条文补录302.lean#L1565) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L566) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L1472) · [第 5 条 · 义务](行为规范008.lean#L871) · [第 6 条 · 直接负责事项](条文补录801.lean#L1271) · [第 7 条 · 义务](行为规范008.lean#L875) · [第 8 条 · 义务](行为规范008.lean#L879) · [第 9 条 · 义务](行为规范008.lean#L883) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L1492) · [第 11 条 · 分项义务](条文补录302.lean#L1581) · [第 12 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L623) · [第 13 条 · 单独分句中的履行义务](条文补录16401.lean#L533) · [第 14 条 · 规定要求核对](条文补录1401.lean#L1443) · [第 15 条 · 义务](行为规范008.lean#L887) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L969) · [第 17 条 · 适用语境与选择办理](条文补录13801.lean#L946) · [18](江苏省生活饮用水卫生监督条例.lean#L11) · [第 19 条 · 义务与禁止](条文补录602.lean#L1600) · [第 20 条 · 先义务后禁止分句核对](条文补录4901.lean#L216) · [21](江苏省生活饮用水卫生监督条例.lean#L28) · [第 22 条 · 义务](行为规范008.lean#L891) · [第 23 条 · 义务](行为规范008.lean#L895) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L1739) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L1757) · [第 27 条 · 并列三项任务](条文补录1101.lean#L1560) · [第 28 条 · 条件许可行为](条文补录902.lean#L194) · [第 29 条 · 前件合读与履行义务](条文补录15302.lean#L1775) · [第 30 条 · 义务](行为规范008.lean#L899) · [第 31 条 · 法律行政法规转致](条文补录1002.lean#L455) · [第 32 条 · 刑事责任分支](条文补录1002.lean#L468) · [第 33 条 · 任一情形](条文补录003.lean#L1904) · [第 34 条 · 任一情形](条文补录003.lean#L1920) · [第 35 条 · 罚款区间](数值规则.lean#L1727) · [第 36 条 · 罚款区间](条文补录003.lean#L1936) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1031) · [第 38 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L181) · [第 39 条 · 施行日](条文补录003.lean#L1950) |
| [江苏省生物多样性保护条例](原文/江苏省生物多样性保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3) | 54 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L227) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L165) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L1793) · [第 4 条 · 义务](行为规范002.lean#L374) · [第 5 条 · 职责分工事项](条文补录801.lean#L1286) · [第 6 条 · 义务](行为规范002.lean#L378) · [第 7 条 · 义务](行为规范002.lean#L382) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L981) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L1171) · [10](江苏省生物多样性保护条例.lean#L11) · [第 11 条 · 前件合读与履行义务](条文补录15303.lean#L11) · [第 12 条 · 前件合读与履行义务](条文补录15303.lean#L29) · [第 13 条 · 前件合读与履行义务](条文补录15303.lean#L47) · [第 14 条 · 义务](行为规范002.lean#L386) · [第 15 条 · 义务](行为规范002.lean#L390) · [第 16 条 · 义务](行为规范002.lean#L394) · [第 17 条 · 义务](行为规范002.lean#L398) · [第 18 条 · 义务](行为规范002.lean#L402) · [第 19 条 · 义务](行为规范002.lean#L406) · [第 20 条 · 会同办理](条文补录1202.lean#L832) · [第 21 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L1000) · [第 22 条 · 分句明示机构与承办事项](条文补录16201.lean#L208) · [第 23 条 · 前件合读与履行义务](条文补录15303.lean#L65) · [第 24 条 · 义务](行为规范002.lean#L410) · [第 25 条 · 县级以上职责](条文补录702.lean#L781) · [第 26 条 · 前件合读与履行义务](条文补录15303.lean#L83) · [第 27 条 · 及时办理](条文补录1202.lean#L845) · [第 28 条 · 会同办理](条文补录1202.lean#L858) · [第 29 条 · 提前量](条文补录101.lean#L2143) · [第 30 条 · 义务](行为规范002.lean#L414) · [第 31 条 · 义务](行为规范002.lean#L418) · [第 32 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L354) · [第 33 条 · 义务](行为规范002.lean#L422) · [第 34 条 · 义务](行为规范002.lean#L426) · [第 35 条 · 义务](行为规范002.lean#L430) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1019) · [第 37 条 · 义务](行为规范002.lean#L434) · [第 38 条 · 义务](行为规范002.lean#L438) · [第 39 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L1038) · [第 40 条 · 县级以上职责](条文补录702.lean#L794) · [第 41 条 · 义务](行为规范002.lean#L442) · [42](江苏省生物多样性保护条例.lean#L27) · [第 43 条 · 县级以上职责](条文补录702.lean#L807) · [第 44 条 · 义务](行为规范002.lean#L446) · [第 45 条 · 义务](行为规范002.lean#L450) · [第 46 条 · 义务](行为规范002.lean#L454) · [第 47 条 · 纳入或列入事项](条文补录1601.lean#L1299) · [第 48 条 · 分句条件义务](条文补录602.lean#L1613) · [第 49 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L196) · [第 50 条 · 县级以上职责](条文补录702.lean#L820) · [第 51 条 · 并列两项任务](条文补录1101.lean#L1573) · [第 52 条 · 法律法规转致](条文补录1002.lean#L481) · [第 53 条 · 刑事责任分支](条文补录1002.lean#L494) · [第 54 条 · 施行日](条文补录18101.lean#L45) |
| [江苏省电力条例](原文/江苏省电力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1571) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L459) · [第 3 条 · 义务](行为规范008.lean#L906) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1456) · [第 5 条 · 鼓励事项](条文补录1502.lean#L782) · [第 6 条 · 义务](行为规范008.lean#L910) · [第 7 条 · 义务](行为规范008.lean#L914) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L402) · [9](江苏省电力条例.lean#L11) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L962) · [第 11 条 · 推进职责核对](条文补录2801.lean#L975) · [第 12 条 · 引导职责核对](条文补录2801.lean#L988) · [第 13 条 · 义务](行为规范008.lean#L918) · [第 14 条 · 并列原则分项复核](条文补录5901.lean#L581) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L1228) · [第 16 条 · 义务](行为规范008.lean#L922) · [第 17 条 · 义务](行为规范008.lean#L926) · [第 18 条 · 依指定依据办理](条文补录1202.lean#L871) · [第 19 条 · 禁止](行为规范008.lean#L930) · [第 20 条 · 分句条件义务](条文补录602.lean#L1626) · [第 21 条 · 履行时间限定核对](条文补录6201.lean#L90) · [第 22 条 · 清单义务适用](条文补录2001.lean#L265) · [第 23 条 · 义务](行为规范008.lean#L934) · [第 24 条 · 义务](行为规范008.lean#L938) · [第 25 条 · 条件义务](条文补录402.lean#L1796) · [第 26 条 · 依指定依据办理](条文补录1202.lean#L884) · [第 27 条 · 义务](行为规范008.lean#L942) · [第 28 条 · 义务](行为规范008.lean#L946) · [第 29 条 · 义务](行为规范008.lean#L950) · [第 30 条 · 义务](行为规范008.lean#L954) · [第 31 条 · 条件权利行使](条文补录902.lean#L207) · [第 32 条 · 义务](行为规范008.lean#L958) · [第 33 条 · 可选办理方式](条文补录3101.lean#L1188) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L805) · [第 35 条 · 分项禁止](条文补录302.lean#L1605) · [第 36 条 · 前件合读与履行义务](条文补录15303.lean#L101) · [第 37 条 · 义务履行逐份记录核对](条文补录9101.lean#L516) · [第 38 条 · 禁止](行为规范008.lean#L962) · [第 39 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L886) · [第 40 条 · 义务](行为规范008.lean#L966) · [第 41 条 · 地方治理明确措施的记录](条文补录21101.lean#L487) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L818) · [第 43 条 · 义务](行为规范008.lean#L970) · [第 44 条 · 义务](行为规范008.lean#L974) · [第 45 条 · 义务](行为规范008.lean#L978) · [第 46 条 · 义务](行为规范008.lean#L982) · [第 47 条 · 义务](行为规范008.lean#L986) · [第 48 条 · 期限余量](数值规则.lean#L1740) · [49](江苏省电力条例.lean#L35) · [第 50 条 · 列举情形之一](条文补录302.lean#L1633) · [第 51 条 · 分句条件义务](条文补录602.lean#L1639) · [第 52 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L930) · [第 53 条 · 正向行为及其限定核对](条文补录7601.lean#L1244) · [第 54 条 · 义务](行为规范008.lean#L990) · [第 55 条 · 标准规范核对](条文补录1401.lean#L1469) · [第 56 条 · 依法履行事项核对](条文补录5501.lean#L222) · [第 57 条 · 鼓励事项](条文补录1502.lean#L796) · [第 58 条 · 罚款区间](条文补录003.lean#L1963) · [第 59 条 · 同版引款前件](条文补录10201.lean#L156) · [第 60 条 · 责令改正事项核对](条文补录8901.lean#L131) · [第 61 条 · 刑事责任分支](条文补录1002.lean#L507) · [第 62 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 63 条 · 刑事责任分支](条文补录1002.lean#L520) · [第 64 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L131) · [第 65 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L146) · [第 66 条 · 施行日](条文补录14203.lean#L560) |
| [江苏省电动自行车管理条例](原文/江苏省电动自行车管理条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/sjfg/202005/t20200515_1221158.shtml) | 46 | [20](江苏省电动自行车管理条例.lean#L11) · [21](江苏省电动自行车管理条例.lean#L32) |
| [江苏省知识产权促进和保护条例](原文/江苏省知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1586) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L207) · [第 3 条 · 普遍禁止](条文补录702.lean#L833) · [第 4 条 · 县级以上职责](条文补录702.lean#L846) · [第 5 条 · 职责分工事项](条文补录801.lean#L1301) · [第 6 条 · 义务](行为规范008.lean#L997) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1057) · [第 8 条 · 鼓励事项](条文补录1502.lean#L810) · [第 9 条 · 义务](行为规范008.lean#L1001) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L1190) · [第 11 条 · 义务](行为规范008.lean#L1005) · [第 12 条 · 政策表述与事项](条文补录1902.lean#L195) · [第 13 条 · 政策表述与事项](条文补录1902.lean#L209) · [第 14 条 · 可选办理方式](条文补录3101.lean#L1202) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L1312) · [第 17 条 · 义务](行为规范008.lean#L1009) · [第 18 条 · 政策表述与事项](条文补录1902.lean#L223) · [第 19 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L312) · [第 20 条 · 可选办理方式](条文补录3101.lean#L1216) · [第 21 条 · 支持事项](条文补录1502.lean#L824) · [第 22 条 · 政策表述与资格](条文补录1902.lean#L237) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L1362) · [第 24 条 · 政策表述与事项](条文补录1902.lean#L251) · [第 25 条 · 义务](行为规范008.lean#L1013) · [第 26 条 · 许可条件与方式](条文补录2101.lean#L415) · [第 27 条 · 健全或完善事项](条文补录1601.lean#L1325) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L1338) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L428) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1076) · [第 31 条 · 工作日数余量](条文补录003.lean#L1976) · [第 32 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 33 条 · 单独分句中的履行义务](条文补录16401.lean#L551) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1095) · [35](江苏省知识产权促进和保护条例.lean#L11) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L1351) · [第 37 条 · 主体许可行为](条文补录902.lean#L220) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L265) · [第 39 条 · 义务](行为规范008.lean#L1017) · [第 40 条 · 期限余量](数值规则.lean#L1754) · [第 41 条 · 阶段义务](条文补录501.lean#L1133) · [第 42 条 · 前件合读与履行义务](条文补录15303.lean#L119) · [第 43 条 · 地方治理明确措施的记录](条文补录21101.lean#L506) · [第 44 条 · 义务](行为规范008.lean#L1021) · [第 45 条 · 对应履行行为与禁止行为](条文补录9501.lean#L117) · [46](江苏省知识产权促进和保护条例.lean#L30) · [第 47 条 · 义务与禁止](条文补录602.lean#L1652) · [第 48 条 · 义务](行为规范008.lean#L1025) · [第 49 条 · 义务](行为规范008.lean#L1029) · [第 50 条 · 义务](行为规范008.lean#L1033) · [第 51 条 · 义务](行为规范008.lean#L1037) · [第 52 条 · 义务](行为规范008.lean#L1041) · [第 53 条 · 直接负责事项](条文补录801.lean#L1316) · [第 54 条 · 义务](行为规范008.lean#L1045) · [第 55 条 · 义务](行为规范008.lean#L1049) · [第 56 条 · 并列两项任务](条文补录1101.lean#L1586) · [第 57 条 · 鼓励事项](条文补录1502.lean#L838) · [第 58 条 · 支持事项](条文补录1502.lean#L852) · [第 59 条 · 鼓励事项](条文补录1502.lean#L866) · [第 60 条 · 主体许可行为](条文补录902.lean#L233) · [第 61 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1114) · [第 62 条 · 罚款区间](条文补录003.lean#L1990) · [第 63 条 · 罚款区间](条文补录003.lean#L2003) · [第 64 条 · 罚款上限](条文补录101.lean#L2156) · [第 65 条 · 分句条件义务](条文补录602.lean#L1665) · [第 66 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L640) · [第 67 条 · 刑事责任分支](条文补录1002.lean#L533) · [第 68 条 · 施行日](条文补录14203.lean#L574) |
| [江苏省社会保险基金监督条例](原文/江苏省社会保险基金监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1601) · [第 2 条 · 地域和事项](条文补录302.lean#L1658) · [第 3 条 · 禁止事项正反记录核对](条文补录9701.lean#L1512) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L283) · [第 5 条 · 并列原则核对](条文补录1401.lean#L1482) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L352) · [第 7 条 · 义务](行为规范002.lean#L461) · [第 8 条 · 职责分工事项](条文补录801.lean#L1331) · [第 9 条 · 义务](行为规范002.lean#L465) · [第 11 条 · 义务](行为规范002.lean#L469) · [第 12 条 · 书面办理要求核对](条文补录5801.lean#L10) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L534) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L300) · [第 15 条 · 清单职责适用](条文补录2001.lean#L279) · [第 16 条 · 清单职责适用](条文补录2001.lean#L293) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L947) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L605) · [第 20 条 · 义务](行为规范002.lean#L473) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L1364) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L964) · [第 24 条 · 列举前两项分别核对](条文补录6101.lean#L317) · [第 25 条 · 列举前两项分别核对](条文补录6101.lean#L334) · [第 26 条 · 义务](行为规范002.lean#L477) · [第 27 条 · 职责分工事项](条文补录801.lean#L1346) · [第 28 条 · 条件义务](条文补录402.lean#L1809) · [第 29 条 · 义务](行为规范002.lean#L481) · [第 30 条 · 分句条件义务](条文补录602.lean#L1678) · [31](江苏省社会保险基金监督条例.lean#L11) · [第 32 条 · 阶段义务](条文补录501.lean#L1146) · [第 33 条 · 条件下的两项义务](条文补录602.lean#L1691) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L987) · [第 35 条 · 义务](行为规范002.lean#L485) · [第 36 条 · 义务](行为规范002.lean#L489) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L1377) · [第 38 条 · 阶段义务](条文补录501.lean#L1159) · [第 39 条 · 周期办理](条文补录1202.lean#L897) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L981) · [41](江苏省社会保险基金监督条例.lean#L30) · [第 42 条 · 义务](行为规范002.lean#L493) · [第 43 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L128) · [第 44 条 · 列举前两项归类核对](条文补录6101.lean#L351) · [第 45 条 · 义务](行为规范002.lean#L497) · [第 46 条 · 义务](行为规范002.lean#L501) · [第 47 条 · 报请批准或通过与结果记录](条文补录11601.lean#L47) · [第 48 条 · 义务](行为规范002.lean#L505) · [第 49 条 · 主体许可行为](条文补录902.lean#L246) · [第 50 条 · 社会公开](条文补录1202.lean#L910) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L445) · [第 52 条 · 责令限期改正事项核对](条文补录8901.lean#L146) · [第 53 条 · 列举行为择一核对](条文补录4201.lean#L459) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L473) · [第 55 条 · 倍数罚款](条文补录101.lean#L2171) · [第 56 条 · 倍数罚款](条文补录102.lean#L13) · [第 57 条 · 倍数罚款](条文补录102.lean#L27) · [第 58 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1048) · [第 59 条 · 履职行为处分核对](条文补录3401.lean#L278) · [第 60 条 · 追责前提及认定核对](条文补录13701.lean#L695) · [第 61 条 · 两类引用要求核对](条文补录5201.lean#L1377) · [第 62 条 · 另有规定转致核对](条文补录3301.lean#L250) · [第 63 条 · 参照依据与可比性记录](条文补录13501.lean#L170) · [第 64 条 · 施行日](条文补录14203.lean#L588) |
| [江苏省社会保险费征缴条例](原文/江苏省社会保险费征缴条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1616) · [第 2 条 · 地域和事项](条文补录302.lean#L1675) · [第 3 条 · 列举的两种以上主体身份](条文补录31801.lean#L67) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L79) · [第 5 条 · 禁止事项正反记录核对](条文补录9701.lean#L1532) · [第 6 条 · 直接负责事项](条文补录801.lean#L1361) · [第 7 条 · 列明手段与对应事项核对](条文补录9001.lean#L161) · [第 8 条 · 前件合读与禁止行为](条文补录15303.lean#L137) · [第 9 条 · 期限余量](数值规则.lean#L1769) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 11 条 · 可选申请及提议](条文补录3101.lean#L1230) · [第 12 条 · 及时办理](条文补录1202.lean#L923) · [第 13 条 · 条件许可行为](条文补录902.lean#L259) · [14](江苏省社会保险费征缴条例.lean#L11) · [第 15 条 · 数量上限](条文补录102.lean#L41) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L938) · [第 17 条 · 阶段义务](条文补录501.lean#L1172) · [第 18 条 · 明示办理依据核对](条文补录6301.lean#L138) · [19](江苏省社会保险费征缴条例.lean#L45) · [第 20 条 · 加强工作](条文补录1701.lean#L766) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L831) · [第 22 条 · 义务](行为规范008.lean#L1056) · [第 23 条 · 分句条件义务](条文补录602.lean#L1704) · [第 24 条 · 加强工作](条文补录1701.lean#L779) · [第 25 条 · 义务](行为规范008.lean#L1060) · [第 26 条 · 义务](行为规范008.lean#L1064) · [第 27 条 · 县级以上职责](条文补录702.lean#L859) · [第 28 条 · 罚款区间](条文补录003.lean#L2016) · [第 29 条 · 罚款区间](条文补录003.lean#L2029) · [第 30 条 · 可选行为逐份记录核对](条文补录9101.lean#L552) · [第 31 条 · 罚款区间](条文补录003.lean#L2042) · [第 32 条 · 刑事责任分支](条文补录1002.lean#L546) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L1586) · [第 34 条 · 单类引用要求核对](条文补录5201.lean#L1392) · [第 35 条 · 许可条件与依据](条文补录2101.lean#L454) · [第 36 条 · 施行日](条文补录14203.lean#L602) |
| [江苏省社会信用条例](原文/江苏省社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036) | 73 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1631) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L431) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L161) · [第 4 条 · 同版术语与属类核对](条文补录10801.lean#L63) · [第 5 条 · 并列原则核对](条文补录1401.lean#L1495) · [第 6 条 · 义务](行为规范009.lean#L12) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L332) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L327) · [第 9 条 · 制度建立和完善分项核对](条文补录7201.lean#L506) · [第 10 条 · 义务与禁止](条文补录602.lean#L1717) · [第 11 条 · 县级以上职责](条文补录702.lean#L872) · [第 12 条 · 义务](行为规范009.lean#L16) · [第 13 条 · 义务](行为规范009.lean#L20) · [第 14 条 · 义务](行为规范009.lean#L24) · [第 15 条 · 义务](行为规范009.lean#L28) · [第 16 条 · 义务](行为规范009.lean#L32) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L1209) · [第 18 条 · 义务](行为规范009.lean#L36) · [第 19 条 · 分项义务](条文补录302.lean#L1691) · [第 20 条 · 分项义务](条文补录302.lean#L1713) · [第 21 条 · 明示办理依据和办理记录](条文补录10901.lean#L488) · [第 22 条 · 义务](行为规范009.lean#L40) · [第 23 条 · 义务](行为规范009.lean#L44) · [第 24 条 · 鼓励事项](条文补录1502.lean#L880) · [第 25 条 · 两类引用要求核对](条文补录5201.lean#L1407) · [第 26 条 · 义务](行为规范009.lean#L48) · [27](江苏省社会信用条例.lean#L11) · [第 28 条 · 条件许可行为](条文补录902.lean#L272) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L607) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L987) · [第 31 条 · 分句条件义务](条文补录602.lean#L1730) · [第 32 条 · 条件义务](条文补录402.lean#L1822) · [第 33 条 · 许可条件与依据](条文补录2101.lean#L467) · [第 34 条 · 义务](行为规范009.lean#L52) · [第 35 条 · 征求职责核对](条文补录2801.lean#L1001) · [36](江苏省社会信用条例.lean#L37) · [第 37 条 · 义务](行为规范009.lean#L56) · [第 38 条 · 县级以上职责](条文补录702.lean#L885) · [第 39 条 · 并列三项任务](条文补录1101.lean#L1599) · [第 40 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L352) · [第 41 条 · 及时办理](条文补录1202.lean#L936) · [第 42 条 · 并列原则核对](条文补录1401.lean#L1508) · [第 43 条 · 并列四项任务](条文补录1101.lean#L1612) · [第 44 条 · 多项原则分项复核](条文补录5901.lean#L596) · [第 45 条 · 征求职责核对](条文补录2801.lean#L1014) · [第 46 条 · 按项核对办理要求](条文补录9301.lean#L624) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L1599) · [第 48 条 · 义务](行为规范009.lean#L60) · [第 49 条 · 政策表述与事项](条文补录1902.lean#L279) · [第 50 条 · 义务](行为规范009.lean#L64) · [第 51 条 · 义务](行为规范009.lean#L68) · [第 52 条 · 鼓励事项](条文补录1502.lean#L894) · [第 53 条 · 政策表述与事项](条文补录1902.lean#L293) · [第 54 条 · 并列原则核对](条文补录1401.lean#L1521) · [第 55 条 · 并列两项任务](条文补录1101.lean#L1625) · [第 56 条 · 义务](行为规范009.lean#L72) · [第 57 条 · 政策表述与事项](条文补录1902.lean#L307) · [第 58 条 · 义务](行为规范009.lean#L76) · [第 59 条 · 逐项权限核对](条文补录4301.lean#L588) · [第 60 条 · 建立与健全事项](条文补录1601.lean#L1390) · [第 61 条 · 禁止行为](条文补录003.lean#L2055) · [第 62 条 · 但书及除外情形与一般规则](条文补录23301.lean#L72) · [第 63 条 · 明示途径核对](条文补录2701.lean#L844) · [第 64 条 · 条件义务](条文补录403.lean#L15) · [第 65 条 · 期限余量](数值规则.lean#L1784) · [第 66 条 · 条件义务](条文补录403.lean#L28) · [第 67 条 · 条件下的两项义务](条文补录602.lean#L1743) · [第 68 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 69 条 · 按明文援引核对办理](条文补录9401.lean#L582) · [第 70 条 · 罚款区间](条文补录003.lean#L2073) · [第 71 条 · 条件许可行为](条文补录902.lean#L285) · [第 72 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 73 条 · 施行日](条文补录14203.lean#L616) |
| [江苏省社会治安综合治理条例](原文/江苏省社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687) | 35 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L245) · [第 2 条 · 单独分句中的履行义务](条文补录16401.lean#L569) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L905) · [第 4 条 · 首项核对列明范围](条文补录17501.lean#L369) · [第 5 条 · 义务](行为规范002.lean#L512) · [第 6 条 · 前件合读与履行义务](条文补录15303.lean#L155) · [第 7 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L998) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L1403) · [第 10 条 · 列举的两种以上主体身份](条文补录31801.lean#L82) · [第 11 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L60) · [第 12 条 · 适用语境与履行义务](条文补录14832.lean#L45) · [第 13 条 · 义务](行为规范002.lean#L516) · [第 14 条 · 义务](行为规范002.lean#L520) · [第 15 条 · 义务](行为规范002.lean#L524) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L436) · [第 17 条 · 义务](行为规范002.lean#L528) · [第 18 条 · 义务](行为规范002.lean#L532) · [第 19 条 · 义务](行为规范002.lean#L536) · [第 20 条 · 对字限定与同案行为核对](条文补录8101.lean#L386) · [第 22 条 · 义务](行为规范002.lean#L540) · [第 23 条 · 村居委员会职责](条文补录702.lean#L898) · [第 24 条 · 并列三项任务](条文补录1101.lean#L1638) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1612) · [第 26 条 · 明示义务主体与共同条件](条文补录27201.lean#L177) · [第 27 条 · 义务](行为规范002.lean#L544) · [第 28 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L657) · [29](江苏省社会治安综合治理条例.lean#L11) · [第 30 条 · 条件义务](条文补录403.lean#L41) · [31](江苏省社会治安综合治理条例.lean#L40) · [第 32 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1015) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1065) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L954) · [第 35 条 · 施行日](条文补录14401.lean#L196) |
| [江苏省社会科学普及促进条例](原文/江苏省社会科学普及促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1646) · [第 2 条 · 地域和事项](条文补录302.lean#L1735) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L372) · [第 4 条 · 政策表述与事项](条文补录1902.lean#L321) · [第 5 条 · 普遍禁止](条文补录702.lean#L911) · [第 6 条 · 义务](行为规范002.lean#L551) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L525) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L1416) · [第 9 条 · 分项义务](条文补录302.lean#L1752) · [第 10 条 · 首项核对列明范围](条文补录17501.lean#L390) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L368) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L1260) · [13](江苏省社会科学普及促进条例.lean#L11) · [第 14 条 · 阶段义务](条文补录501.lean#L1185) · [第 15 条 · 义务](行为规范002.lean#L555) · [第 16 条 · 义务](行为规范002.lean#L559) · [第 17 条 · 加强工作](条文补录1701.lean#L792) · [第 18 条 · 加强工作](条文补录1701.lean#L805) · [第 19 条 · 前件合读与履行义务](条文补录15303.lean#L173) · [第 20 条 · 义务](行为规范002.lean#L563) · [第 21 条 · 阶段义务](条文补录501.lean#L1198) · [第 22 条 · 县级以上职责](条文补录702.lean#L924) · [第 23 条 · 义务](行为规范002.lean#L567) · [第 24 条 · 并列行动分别核对](条文补录6001.lean#L595) · [第 25 条 · 明示途径核对](条文补录2701.lean#L857) · [第 26 条 · 主体许可行为](条文补录902.lean#L298) · [27](江苏省社会科学普及促进条例.lean#L27) · [第 28 条 · 义务](行为规范002.lean#L571) · [第 29 条 · 义务](行为规范002.lean#L575) · [第 30 条 · 义务](行为规范002.lean#L579) · [第 31 条 · 刑事责任分支](条文补录1002.lean#L559) · [第 32 条 · 责令限期改正事项核对](条文补录8901.lean#L161) · [第 33 条 · 刑事责任分支](条文补录1002.lean#L572) · [第 34 条 · 刑事责任分支](条文补录1002.lean#L585) · [第 35 条 · 施行日](条文补录14203.lean#L630) |
| [江苏省社区矫正工作条例](原文/江苏省社区矫正工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1661) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L924) · [4](江苏省社区矫正工作条例.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L622) · [第 6 条 · 职责分工事项](条文补录801.lean#L1376) · [第 7 条 · 义务](行为规范009.lean#L83) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L1422) · [第 9 条 · 制定编制主体](条文补录2201.lean#L662) · [第 10 条 · 义务](行为规范009.lean#L87) · [第 11 条 · 义务](行为规范009.lean#L91) · [12](江苏省社区矫正工作条例.lean#L29) · [第 13 条 · 义务](行为规范009.lean#L95) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L1276) · [第 15 条 · 并列两项任务](条文补录1101.lean#L1651) · [第 16 条 · 义务](行为规范009.lean#L99) · [第 17 条 · 阶段义务](条文补录501.lean#L1211) · [第 18 条 · 义务](行为规范009.lean#L103) · [第 19 条 · 期限余量](数值规则.lean#L1797) · [第 20 条 · 阶段义务](条文补录501.lean#L1224) · [第 21 条 · 义务](行为规范009.lean#L107) · [第 22 条 · 义务](行为规范009.lean#L111) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L1034) · [第 24 条 · 分句条件义务](条文补录602.lean#L1756) · [第 25 条 · 义务](行为规范009.lean#L115) · [第 26 条 · 许可条件与依据](条文补录2101.lean#L480) · [第 27 条 · 并列义务](条文补录403.lean#L54) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L493) · [第 29 条 · 义务](行为规范009.lean#L119) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1133) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L506) · [第 32 条 · 主体许可行为](条文补录902.lean#L311) · [第 33 条 · 前件合读与履行义务](条文补录15303.lean#L191) · [第 34 条 · 制定编制主体](条文补录2201.lean#L675) · [第 35 条 · 义务](行为规范009.lean#L123) · [第 36 条 · 义务](行为规范009.lean#L127) · [第 37 条 · 各级职责](条文补录702.lean#L937) · [第 38 条 · 适用语境与履行义务](条文补录13801.lean#L963) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L727) · [第 40 条 · 义务](行为规范009.lean#L131) · [第 41 条 · 义务](行为规范009.lean#L135) · [第 42 条 · 并列两项任务](条文补录1101.lean#L1664) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L1228) · [第 44 条 · 义务](行为规范009.lean#L139) · [第 45 条 · 各级职责](条文补录702.lean#L950) · [第 46 条 · 义务](行为规范009.lean#L143) · [第 47 条 · 义务](行为规范009.lean#L147) · [第 48 条 · 分句条件义务](条文补录602.lean#L1769) · [第 49 条 · 义务](行为规范009.lean#L151) · [第 50 条 · 法律法规转致](条文补录1002.lean#L598) · [第 51 条 · 责令改正主体](条文补录2201.lean#L688) · [第 52 条 · 责令事项核对](条文补录2601.lean#L390) · [第 53 条 · 刑事责任分支](条文补录1002.lean#L611) · [第 54 条 · 前件合读与履行义务](条文补录15303.lean#L209) · [第 55 条 · 施行日](条文补录003.lean#L2094) |
| [江苏省禁毒条例](原文/江苏省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb086c0c74f8) | 60 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L155) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L1292) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L943) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L962) · [第 6 条 · 义务](行为规范009.lean#L158) · [第 7 条 · 鼓励事项](条文补录1502.lean#L908) · [第 8 条 · 前件合读与履行义务](条文补录15303.lean#L227) · [第 9 条 · 鼓励与支持事项](条文补录1502.lean#L922) · [第 10 条 · 义务](行为规范009.lean#L162) · [第 11 条 · 义务](行为规范009.lean#L166) · [12](江苏省禁毒条例.lean#L11) · [第 13 条 · 义务](行为规范009.lean#L170) · [第 14 条 · 并列两项任务](条文补录1101.lean#L1677) · [第 15 条 · 义务](行为规范009.lean#L174) · [第 16 条 · 数量下限](条文补录102.lean#L53) · [第 18 条 · 明示义务主体与共同条件](条文补录27201.lean#L198) · [第 19 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L76) · [第 20 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L114) · [第 21 条 · 日数余量](条文补录003.lean#L2107) · [第 22 条 · 日数余量](条文补录003.lean#L2120) · [第 23 条 · 数量下限](条文补录102.lean#L64) · [第 24 条 · 义务](行为规范009.lean#L178) · [第 25 条 · 行为限制对象与共同例外](条文补录27201.lean#L219) · [第 26 条 · 期限余量](数值规则.lean#L1811) · [第 27 条 · 完整引文语境下的履行义务](条文补录17801.lean#L443) · [第 28 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L483) · [第 29 条 · 依指定依据办理](条文补录1202.lean#L949) · [第 30 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L501) · [第 31 条 · 日数余量](条文补录003.lean#L2133) · [第 32 条 · 日数余量](条文补录003.lean#L2148) · [第 33 条 · 条件许可行为](条文补录902.lean#L324) · [第 34 条 · 办理管理主体](条文补录2201.lean#L701) · [第 35 条 · 义务](行为规范009.lean#L182) · [第 36 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L79) · [第 37 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L249) · [第 38 条 · 前件和对应事项之事实前提](条文补录19501.lean#L908) · [第 39 条 · 数量上限](条文补录102.lean#L76) · [第 40 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L93) · [第 41 条 · 首项明确行为的履行义务](条文补录18401.lean#L521) · [第 42 条 · 义务](行为规范009.lean#L186) · [第 43 条 · 义务](行为规范009.lean#L190) · [第 44 条 · 义务](行为规范009.lean#L194) · [第 45 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L519) · [第 46 条 · 义务](行为规范009.lean#L198) · [48](江苏省禁毒条例.lean#L28) · [第 49 条 · 义务](行为规范009.lean#L202) · [第 50 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L60) · [第 51 条 · 主体许可行为](条文补录902.lean#L337) · [第 52 条 · 罚款区间](条文补录003.lean#L2162) · [第 53 条 · 罚款区间](条文补录003.lean#L2177) · [第 54 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L83) · [第 55 条 · 罚款区间](条文补录003.lean#L2190) · [第 56 条 · 罚款区间](条文补录003.lean#L2203) · [第 57 条 · 前件和对应事项之事实前提](条文补录19501.lean#L926) · [第 58 条 · 刑事责任分支](条文补录1002.lean#L624) · [第 59 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L101) · [第 60 条 · 施行日](条文补录14401.lean#L213) |
| [江苏省科学技术普及条例](原文/江苏省科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L462) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L120) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L1324) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L1625) · [第 5 条 · 义务](行为规范002.lean#L586) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L235) · [第 7 条 · 地域和事项](条文补录302.lean#L1811) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L250) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L740) · [第 10 条 · 结合特定情况办理](条文补录1801.lean#L753) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L1552) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L1340) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1082) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L385) · [第 15 条 · 并列主体义务核对](条文补录5401.lean#L39) · [16](江苏省科学技术普及条例.lean#L11) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L538) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L1429) · [第 19 条 · 加强工作](条文补录1701.lean#L844) · [第 20 条 · 结合特定情况办理](条文补录1801.lean#L766) · [第 21 条 · 义务](行为规范002.lean#L590) · [第 22 条 · 义务](行为规范002.lean#L594) · [第 23 条 · 义务](行为规范002.lean#L598) · [第 24 条 · 义务](行为规范002.lean#L602) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L610) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L1356) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L1372) · [第 28 条 · 义务](行为规范002.lean#L606) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L1388) · [第 30 条 · 县级以上职责](条文补录702.lean#L1015) · [31](江苏省科学技术普及条例.lean#L33) · [第 32 条 · 义务](行为规范002.lean#L610) · [第 33 条 · 两项措施逐项核对](条文补录10401.lean#L1247) · [第 34 条 · 义务](行为规范002.lean#L614) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L1027) · [第 36 条 · 义务](行为规范002.lean#L618) · [第 37 条 · 逐年活动指定周核对](条文补录11301.lean#L41) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L519) · [第 39 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L691) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L587) · [第 41 条 · 刑事责任分支](条文补录1002.lean#L637) · [第 42 条 · 施行日](条文补录14203.lean#L658) |
| [江苏省科学技术进步条例](原文/江苏省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2) | 89 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L263) · [第 2 条 · 地域和事项](条文补录302.lean#L1827) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L1404) · [第 4 条 · 政策表述与事项](条文补录1902.lean#L335) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L981) · [第 7 条 · 加强工作](条文补录1701.lean#L857) · [第 8 条 · 职责分配中的具体承办事项](条文补录21501.lean#L53) · [第 9 条 · 义务](行为规范002.lean#L625) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L1266) · [第 11 条 · 义务](行为规范002.lean#L629) · [第 12 条 · 义务](行为规范002.lean#L633) · [第 13 条 · 前件合读与选择办理](条文补录15303.lean#L263) · [第 14 条 · 政策表述与事项](条文补录1902.lean#L349) · [第 15 条 · 义务](行为规范002.lean#L637) · [第 16 条 · 义务](行为规范002.lean#L641) · [第 17 条 · 促进职责核对](条文补录2801.lean#L1040) · [第 18 条 · 义务](行为规范002.lean#L645) · [第 19 条 · 政策表述与事项](条文补录1902.lean#L363) · [第 20 条 · 单独分句中的选择办理](条文补录16401.lean#L587) · [第 21 条 · 比例下限](条文补录102.lean#L87) · [22](江苏省科学技术进步条例.lean#L11) · [第 23 条 · 义务](行为规范002.lean#L649) · [第 24 条 · 义务](行为规范002.lean#L653) · [第 25 条 · 义务](行为规范002.lean#L657) · [第 27 条 · 政策表述与事项](条文补录1902.lean#L377) · [第 28 条 · 义务](行为规范002.lean#L661) · [第 29 条 · 义务](行为规范002.lean#L665) · [第 30 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L406) · [第 31 条 · 鼓励和支持措施的记录](条文补录21101.lean#L544) · [第 32 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L377) · [第 33 条 · 义务](行为规范002.lean#L669) · [第 34 条 · 义务](行为规范002.lean#L673) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L1285) · [第 36 条 · 义务](行为规范002.lean#L677) · [第 37 条 · 政策表述与事项](条文补录1902.lean#L391) · [第 38 条 · 义务](行为规范002.lean#L681) · [第 39 条 · 县级以上职责](条文补录702.lean#L1028) · [第 40 条 · 加强工作](条文补录1701.lean#L870) · [第 41 条 · 义务](行为规范002.lean#L685) · [第 42 条 · 义务](行为规范002.lean#L689) · [第 43 条 · 鼓励事项](条文补录1502.lean#L936) · [第 44 条 · 可选办理依据核对](条文补录6301.lean#L154) · [第 45 条 · 义务](行为规范002.lean#L693) · [第 46 条 · 义务](行为规范002.lean#L697) · [第 47 条 · 鼓励事项](条文补录1502.lean#L950) · [第 48 条 · 义务](行为规范002.lean#L701) · [第 49 条 · 义务](行为规范002.lean#L705) · [第 50 条 · 义务](行为规范002.lean#L709) · [第 51 条 · 义务](行为规范002.lean#L713) · [第 52 条 · 制度建设动作核对](条文补录7201.lean#L521) · [第 53 条 · 主语或事项与履行记录](条文补录10701.lean#L1005) · [第 54 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L77) · [第 55 条 · 义务](行为规范002.lean#L717) · [第 56 条 · 支持事项](条文补录1502.lean#L964) · [第 57 条 · 指定主体实际经办的核对](条文补录13901.lean#L639) · [第 58 条 · 政策表述与资格](条文补录1902.lean#L405) · [第 59 条 · 政策表述与事项](条文补录1902.lean#L419) · [第 60 条 · 政策表述与事项](条文补录1902.lean#L433) · [第 61 条 · 义务](行为规范002.lean#L721) · [第 62 条 · 鼓励与支持事项](条文补录1502.lean#L978) · [第 63 条 · 支持事项](条文补录1502.lean#L992) · [第 64 条 · 义务](行为规范002.lean#L725) · [第 65 条 · 义务](行为规范002.lean#L729) · [第 66 条 · 义务](行为规范002.lean#L733) · [第 67 条 · 可选组织及规划](条文补录3101.lean#L1244) · [第 68 条 · 鼓励与支持事项](条文补录1502.lean#L1006) · [第 69 条 · 义务](行为规范002.lean#L737) · [第 70 条 · 工作措施与目标分列核对](条文补录10401.lean#L1304) · [第 71 条 · 义务](行为规范002.lean#L741) · [第 73 条 · 义务](行为规范002.lean#L745) · [74](江苏省科学技术进步条例.lean#L27) · [第 75 条 · 普遍禁止](条文补录702.lean#L1041) · [第 76 条 · 义务](行为规范002.lean#L749) · [第 77 条 · 义务](行为规范002.lean#L753) · [第 78 条 · 单类引用要求核对](条文补录5201.lean#L1452) · [第 79 条 · 义务](行为规范002.lean#L757) · [第 80 条 · 健全或完善事项](条文补录1601.lean#L1442) · [第 81 条 · 义务](行为规范002.lean#L761) · [第 83 条 · 规定要求核对](条文补录1401.lean#L1547) · [第 84 条 · 另有规定援引核对](条文补录8001.lean#L446) · [第 85 条 · 履职行为处分核对](条文补录3401.lean#L292) · [第 86 条 · 列举情形择一核对](条文补录4201.lean#L487) · [第 87 条 · 列举情形之一](条文补录302.lean#L1843) · [第 88 条 · 明列经办方与办理记录](条文补录12401.lean#L102) · [第 89 条 · 施行日](条文补录14203.lean#L672) |
| [江苏省粮食流通条例](原文/江苏省粮食流通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1676) · [第 2 条 · 地域和事项](条文补录302.lean#L1864) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L1003) · [第 4 条 · 义务](行为规范009.lean#L248) · [第 5 条 · 职责分工事项](条文补录801.lean#L1391) · [第 6 条 · 义务](行为规范009.lean#L252) · [第 7 条 · 义务](行为规范009.lean#L256) · [第 8 条 · 县级以上职责](条文补录702.lean#L1054) · [第 9 条 · 条内完整释义与用语一致性](条文补录19401.lean#L238) · [10](江苏省粮食流通条例.lean#L11) · [第 11 条 · 分项义务](条文补录302.lean#L1882) · [第 12 条 · 分项义务](条文补录302.lean#L1901) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L555) · [第 14 条 · 规定要求核对](条文补录1401.lean#L1560) · [第 15 条 · 分项义务](条文补录302.lean#L1919) · [第 16 条 · 禁止行为](条文补录003.lean#L2231) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L401) · [第 18 条 · 前件合读与履行义务](条文补录15303.lean#L281) · [第 19 条 · 条件义务](条文补录403.lean#L132) · [第 20 条 · 义务](行为规范009.lean#L260) · [第 21 条 · 义务](行为规范009.lean#L264) · [第 22 条 · 义务](行为规范009.lean#L268) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1638) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L625) · [第 25 条 · 义务](行为规范009.lean#L272) · [第 26 条 · 办理管理主体](条文补录2201.lean#L714) · [第 27 条 · 义务](行为规范009.lean#L276) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L532) · [第 29 条 · 义务](行为规范009.lean#L280) · [第 30 条 · 必经手续要求](条文补录3501.lean#L55) · [第 31 条 · 支持事项](条文补录1502.lean#L1020) · [第 32 条 · 义务](行为规范009.lean#L284) · [第 33 条 · 义务](行为规范009.lean#L288) · [第 34 条 · 义务](行为规范009.lean#L292) · [第 35 条 · 义务](行为规范009.lean#L296) · [第 36 条 · 政策表述与事项](条文补录1902.lean#L447) · [第 37 条 · 政策表述与事项](条文补录1902.lean#L461) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L475) · [第 39 条 · 条件义务](条文补录403.lean#L145) · [第 40 条 · 义务](行为规范009.lean#L300) · [第 41 条 · 义务](行为规范009.lean#L304) · [第 42 条 · 义务](行为规范009.lean#L308) · [第 43 条 · 向特定机关报告或申请](条文补录29201.lean#L224) · [第 44 条 · 条件义务](条文补录403.lean#L158) · [45](江苏省粮食流通条例.lean#L33) · [第 46 条 · 义务](行为规范009.lean#L312) · [第 47 条 · 义务](行为规范009.lean#L316) · [第 48 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1032) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L970) · [第 50 条 · 分工和事项分别核对](条文补录6801.lean#L265) · [第 51 条 · 分项义务](条文补录302.lean#L1937) · [第 52 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L424) · [第 53 条 · 逐项权限核对](条文补录4301.lean#L604) · [第 54 条 · 义务](行为规范009.lean#L320) · [第 55 条 · 刑事责任分支](条文补录1002.lean#L650) · [第 56 条 · 罚款区间](数值规则.lean#L1837) · [第 57 条 · 罚款区间](条文补录003.lean#L2254) · [第 58 条 · 罚款区间](条文补录003.lean#L2267) · [第 59 条 · 罚款区间](条文补录003.lean#L2280) · [第 60 条 · 罚款区间](条文补录003.lean#L2293) · [第 61 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L138) · [第 63 条 · 施行日](条文补录14203.lean#L686) |
| [江苏省精神卫生条例](原文/江苏省精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1691) · [第 2 条 · 地域和事项](条文补录302.lean#L1957) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1000) · [第 4 条 · 普遍禁止](条文补录702.lean#L1067) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L656) · [第 6 条 · 直接负责事项](条文补录801.lean#L1406) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L1323) · [第 8 条 · 政策表述与事项](条文补录1902.lean#L489) · [第 9 条 · 并列三项任务](条文补录1101.lean#L1690) · [10](江苏省精神卫生条例.lean#L11) · [第 11 条 · 义务](行为规范009.lean#L327) · [第 12 条 · 义务](行为规范009.lean#L331) · [第 13 条 · 义务](行为规范009.lean#L335) · [第 14 条 · 阶段义务](条文补录501.lean#L1237) · [第 15 条 · 义务](行为规范009.lean#L339) · [第 16 条 · 鼓励事项](条文补录1502.lean#L1034) · [第 17 条 · 义务](行为规范009.lean#L343) · [第 18 条 · 各级职责](条文补录702.lean#L1080) · [第 19 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L96) · [第 20 条 · 条件义务](条文补录403.lean#L171) · [第 21 条 · 义务](行为规范009.lean#L347) · [第 22 条 · 义务](行为规范009.lean#L351) · [第 23 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L537) · [第 24 条 · 另有规定例外核对](条文补录8001.lean#L461) · [第 25 条 · 条件下的两项义务](条文补录602.lean#L1808) · [第 26 条 · 明确要求的前件与履行记录](条文补录17201.lean#L555) · [第 27 条 · 任一情形](条文补录003.lean#L2306) · [第 28 条 · 义务](行为规范009.lean#L355) · [第 29 条 · 义务](行为规范009.lean#L359) · [第 30 条 · 义务](行为规范009.lean#L363) · [第 31 条 · 前件合读与禁止行为](条文补录15303.lean#L299) · [32](江苏省精神卫生条例.lean#L31) · [第 33 条 · 义务](行为规范009.lean#L367) · [第 34 条 · 分项义务](条文补录302.lean#L1973) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L1455) · [第 36 条 · 义务](行为规范009.lean#L371) · [第 37 条 · 义务](行为规范009.lean#L375) · [第 38 条 · 义务](行为规范009.lean#L379) · [第 39 条 · 义务](行为规范009.lean#L383) · [第 40 条 · 义务](行为规范009.lean#L387) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L779) · [第 42 条 · 及时办理](条文补录1202.lean#L975) · [第 43 条 · 并列义务](条文补录403.lean#L184) · [第 44 条 · 事项与原文指定办理方](条文补录18801.lean#L385) · [第 45 条 · 事项与原文指定办理方](条文补录18801.lean#L402) · [第 46 条 · 义务](行为规范009.lean#L391) · [第 47 条 · 义务](行为规范009.lean#L395) · [第 48 条 · 鼓励事项](条文补录1502.lean#L1048) · [第 49 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1152) · [第 50 条 · 义务](行为规范009.lean#L399) · [第 51 条 · 义务](行为规范009.lean#L403) · [第 52 条 · 义务](行为规范009.lean#L407) · [第 53 条 · 县级以上职责](条文补录702.lean#L1093) · [第 54 条 · 义务](行为规范009.lean#L411) · [第 55 条 · 县级以上职责](条文补录702.lean#L1106) · [第 56 条 · 分句条件义务](条文补录602.lean#L1821) · [第 57 条 · 刑事责任分支](条文补录1002.lean#L663) · [第 58 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1099) · [第 59 条 · 前件合读与履行义务](条文补录15303.lean#L317) · [第 60 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L605) · [第 61 条 · 施行日](条文补录14203.lean#L700) |
| [江苏省红十字会条例](原文/江苏省红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1706) · [第 2 条 · 地域和事项](条文补录303.lean#L14) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L505) · [第 4 条 · 义务](行为规范002.lean#L768) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L392) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1019) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L563) · [第 8 条 · 义务](行为规范002.lean#L772) · [第 9 条 · 明示主体的整句选择办理](条文补录14901.lean#L453) · [第 10 条 · 可选议事与提交程序](条文补录3101.lean#L1258) · [第 11 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L46) · [第 12 条 · 组织构成及任职来源](条文补录23101.lean#L84) · [第 13 条 · 明确事项核对](条文补录3001.lean#L207) · [第 14 条 · 依指定依据办理](条文补录1202.lean#L988) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L573) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L572) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L1468) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L589) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L591) · [第 20 条 · 协同职责核对](条文补录2801.lean#L1053) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L1019) · [第 22 条 · 义务](行为规范002.lean#L776) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1116) · [第 24 条 · 清单许可适用](条文补录2001.lean#L321) · [第 25 条 · 并列禁止记录核对](条文补录10101.lean#L272) · [第 26 条 · 条件义务](条文补录403.lean#L197) · [第 27 条 · 分句条件义务](条文补录603.lean#L14) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L1467) · [第 29 条 · 禁止](行为规范002.lean#L780) · [第 30 条 · 义务](行为规范002.lean#L784) · [第 31 条 · 义务](行为规范002.lean#L788) · [第 32 条 · 义务](行为规范002.lean#L792) · [第 33 条 · 义务](行为规范002.lean#L796) · [第 34 条 · 义务](行为规范002.lean#L800) · [第 35 条 · 义务](行为规范002.lean#L804) · [第 36 条 · 县级以上职责](条文补录702.lean#L1119) · [第 37 条 · 义务](行为规范002.lean#L808) · [第 38 条 · 义务](行为规范002.lean#L812) · [第 39 条 · 前件合读与履行义务](条文补录15303.lean#L335) · [40](江苏省红十字会条例.lean#L11) · [41](江苏省红十字会条例.lean#L27) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L1420) · [第 43 条 · 须事先办理手续](条文补录1301.lean#L1651) · [第 44 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1436) · [第 45 条 · 义务](行为规范002.lean#L816) · [第 46 条 · 义务](行为规范002.lean#L820) · [第 47 条 · 健全或完善事项](条文补录1601.lean#L1481) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L1494) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L792) · [第 50 条 · 同案两步履行核对](条文补录6001.lean#L640) · [第 51 条 · 建立与健全事项](条文补录1601.lean#L1507) · [第 52 条 · 及时办理](条文补录1202.lean#L1001) · [第 53 条 · 及时办理](条文补录1202.lean#L1014) · [第 54 条 · 列举情形择一核对](条文补录4201.lean#L501) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1133) · [第 56 条 · 刑事责任分支](条文补录1002.lean#L676) · [第 57 条 · 另有规定援引核对](条文补录8001.lean#L476) · [第 58 条 · 施行日](条文补录14203.lean#L714) |
| [江苏省红色资源保护利用条例](原文/江苏省红色资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1721) · [第 2 条 · 完整前件与应办分支](条文补录13201.lean#L266) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L611) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L522) · [第 6 条 · 直接负责事项](条文补录801.lean#L1421) · [第 7 条 · 直接负责事项](条文补录801.lean#L1436) · [第 8 条 · 鼓励与支持事项](条文补录1502.lean#L1062) · [第 9 条 · 制定编制主体](条文补录2201.lean#L727) · [第 10 条 · 义务](行为规范009.lean#L418) · [第 11 条 · 数量下限](条文补录102.lean#L101) · [12](江苏省红色资源保护利用条例.lean#L11) · [第 13 条 · 义务](行为规范009.lean#L422) · [第 14 条 · 许可条件与依据](条文补录2101.lean#L545) · [第 15 条 · 义务](行为规范009.lean#L426) · [第 16 条 · 禁止行为](条文补录003.lean#L2322) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L655) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L1066) · [第 19 条 · 及时办理](条文补录1202.lean#L1027) · [第 20 条 · 依指定依据办理](条文补录1202.lean#L1040) · [第 21 条 · 条件义务](条文补录403.lean#L210) · [第 22 条 · 标准规范核对](条文补录1401.lean#L1573) · [第 23 条 · 县级以上职责](条文补录702.lean#L1132) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L536) · [第 25 条 · 配合职责核对](条文补录2801.lean#L1079) · [第 26 条 · 条件义务](条文补录403.lean#L223) · [第 27 条 · 鼓励事项](条文补录1502.lean#L1076) · [第 28 条 · 制度建设动作核对](条文补录7201.lean#L551) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L1342) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L1092) · [31](江苏省红色资源保护利用条例.lean#L30) · [第 32 条 · 鼓励事项](条文补录1502.lean#L1090) · [第 33 条 · 鼓励事项](条文补录1502.lean#L1104) · [第 34 条 · 义务](行为规范009.lean#L430) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L570) · [第 36 条 · 鼓励事项](条文补录1502.lean#L1118) · [第 37 条 · 义务](行为规范009.lean#L434) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L1105) · [第 39 条 · 义务](行为规范009.lean#L438) · [第 40 条 · 政策表述与事项](条文补录1902.lean#L503) · [第 41 条 · 义务](行为规范009.lean#L442) · [第 42 条 · 鼓励事项](条文补录1502.lean#L1132) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L1361) · [第 44 条 · 义务](行为规范009.lean#L446) · [第 45 条 · 义务](行为规范009.lean#L450) · [第 46 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L412) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L1572) · [第 48 条 · 义务](行为规范009.lean#L454) · [第 49 条 · 同一义务下的连续要求记录](条文补录13301.lean#L96) · [第 50 条 · 阶段义务](条文补录501.lean#L1250) · [第 51 条 · 可选申请及提议](条文补录3101.lean#L1272) · [第 52 条 · 刑事责任分支](条文补录1002.lean#L689) · [第 53 条 · 刑事责任分支](条文补录1002.lean#L702) · [第 54 条 · 施行日](条文补录003.lean#L2340) |
| [江苏省统计条例](原文/江苏省统计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1736) · [第 2 条 · 地域和事项](条文补录303.lean#L30) · [第 3 条 · 义务](行为规范009.lean#L461) · [第 4 条 · 普遍禁止](条文补录702.lean#L1145) · [第 5 条 · 直接负责事项](条文补录801.lean#L1451) · [第 6 条 · 义务](行为规范009.lean#L465) · [第 7 条 · 义务](行为规范009.lean#L469) · [第 8 条 · 义务](行为规范009.lean#L473) · [第 9 条 · 县级以上职责](条文补录702.lean#L1158) · [第 10 条 · 条件义务](条文补录403.lean#L236) · [第 11 条 · 义务事项明示除外核对](条文补录8601.lean#L191) · [第 12 条 · 条件禁止](条文补录403.lean#L249) · [第 13 条 · 义务](行为规范009.lean#L477) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L1592) · [第 15 条 · 任一情形](条文补录003.lean#L2353) · [第 16 条 · 条件义务](条文补录403.lean#L262) · [第 17 条 · 分项禁止](条文补录303.lean#L46) · [第 18 条 · 义务](行为规范009.lean#L481) · [第 19 条 · 许可条件与依据](条文补录2101.lean#L558) · [20](江苏省统计条例.lean#L11) · [第 21 条 · 前件和对应事项之事实前提](条文补录19501.lean#L962) · [第 22 条 · 单独分句中的履行义务](条文补录16401.lean#L605) · [第 23 条 · 及时办理](条文补录1202.lean#L1053) · [第 24 条 · 单独分句中的履行义务](条文补录16401.lean#L623) · [第 25 条 · 同句分段核对权利与可选行为](条文补录13001.lean#L210) · [第 26 条 · 任一情形](条文补录003.lean#L2371) · [第 27 条 · 禁止](行为规范009.lean#L485) · [第 28 条 · 适用语境与选择办理](条文补录14832.lean#L62) · [第 29 条 · 期限余量](数值规则.lean#L1850) · [第 30 条 · 完整引文语境下的履行义务](条文补录17801.lean#L461) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L588) · [第 32 条 · 所据情况和办理记录](条文补录10901.lean#L539) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L606) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L606) · [第 35 条 · 并列两项任务](条文补录1101.lean#L1703) · [第 36 条 · 义务](行为规范009.lean#L489) · [第 37 条 · 义务](行为规范009.lean#L493) · [第 38 条 · 义务](行为规范009.lean#L497) · [第 39 条 · 义务](行为规范009.lean#L501) · [第 40 条 · 分句条件义务](条文补录603.lean#L27) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L515) · [第 42 条 · 罚款区间](条文补录003.lean#L2389) · [第 43 条 · 处分对象及认定核对](条文补录13701.lean#L731) · [第 44 条 · 罚款区间](条文补录003.lean#L2402) · [第 45 条 · 罚款区间](条文补录003.lean#L2415) · [46](江苏省统计条例.lean#L27) · [第 47 条 · 任一情形](条文补录003.lean#L2433) · [第 48 条 · 单类引用要求核对](条文补录5201.lean#L1482) · [第 49 条 · 施行日](条文补录14203.lean#L728) |
| [江苏省绿色建筑发展条例](原文/江苏省绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1751) · [第 2 条 · 地域和事项](条文补录303.lean#L69) · [第 3 条 · 义务](行为规范009.lean#L508) · [第 4 条 · 义务](行为规范009.lean#L512) · [第 5 条 · 直接负责事项](条文补录801.lean#L1466) · [第 6 条 · 制定编制主体](条文补录2201.lean#L740) · [第 7 条 · 义务](行为规范009.lean#L516) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L342) · [第 9 条 · 并列行动分别核对](条文补录6001.lean#L670) · [第 10 条 · 县级以上职责](条文补录702.lean#L1171) · [11](江苏省绿色建筑发展条例.lean#L11) · [第 12 条 · 条件下的两项义务](条文补录603.lean#L40) · [第 13 条 · 义务](行为规范009.lean#L520) · [第 14 条 · 阶段义务](条文补录501.lean#L1263) · [第 15 条 · 工作日数余量](条文补录003.lean#L2448) · [第 16 条 · 先义务后禁止分句核对](条文补录4901.lean#L233) · [第 17 条 · 阶段义务](条文补录501.lean#L1276) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L656) · [第 19 条 · 标准规范核对](条文补录1401.lean#L1586) · [第 20 条 · 义务](行为规范009.lean#L524) · [第 21 条 · 义务](行为规范009.lean#L528) · [第 22 条 · 义务](行为规范009.lean#L532) · [第 23 条 · 条件禁止](条文补录403.lean#L275) · [第 24 条 · 条件禁止](条文补录403.lean#L288) · [第 25 条 · 义务](行为规范009.lean#L536) · [第 26 条 · 分项义务](条文补录303.lean#L87) · [第 27 条 · 分句条件义务](条文补录603.lean#L53) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L1023) · [第 29 条 · 义务](行为规范009.lean#L540) · [第 30 条 · 条件义务](条文补录403.lean#L301) · [第 31 条 · 义务](行为规范009.lean#L544) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L1452) · [第 33 条 · 县级以上职责](条文补录702.lean#L1184) · [34](江苏省绿色建筑发展条例.lean#L29) · [第 35 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L432) · [第 36 条 · 同案履行及禁止核对](条文补录6001.lean#L685) · [第 37 条 · 履行方式限定核对](条文补录6201.lean#L106) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L1041) · [第 39 条 · 履行方式限定核对](条文补录6201.lean#L122) · [第 40 条 · 义务](行为规范009.lean#L548) · [第 41 条 · 义务](行为规范009.lean#L552) · [第 42 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1049) · [第 43 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1066) · [第 44 条 · 及时办理](条文补录1202.lean#L1066) · [第 45 条 · 政策表述与事项](条文补录1902.lean#L517) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1171) · [第 47 条 · 条件许可行为](条文补录902.lean#L389) · [第 48 条 · 鼓励事项](条文补录1502.lean#L1146) · [第 49 条 · 鼓励事项](条文补录1502.lean#L1160) · [第 50 条 · 政策表述与事项](条文补录1902.lean#L531) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L1520) · [第 52 条 · 刑事责任分支](条文补录1002.lean#L715) · [第 53 条 · 任一情形](条文补录003.lean#L2461) · [第 54 条 · 罚款区间](条文补录003.lean#L2477) · [第 55 条 · 任一情形](条文补录003.lean#L2490) · [第 56 条 · 罚款区间](数值规则.lean#L1863) · [第 57 条 · 罚款区间](条文补录003.lean#L2505) · [第 58 条 · 限期指令核对](条文补录2601.lean#L404) · [第 59 条 · 单独分句中的履行义务](条文补录16401.lean#L641) · [第 60 条 · 定义的属类与限定语核对](条文补录7301.lean#L176) · [第 61 条 · 参照执行与事项核对](条文补录8501.lean#L473) · [第 62 条 · 施行日](条文补录14203.lean#L742) |
| [江苏省老年人权益保障条例](原文/江苏省老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1766) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L191) · [第 3 条 · 单项禁止记录核对](条文补录10101.lean#L292) · [第 4 条 · 义务](行为规范002.lean#L827) · [第 5 条 · 县级以上职责](条文补录702.lean#L1197) · [第 6 条 · 村居委员会职责](条文补录702.lean#L1210) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L700) · [第 8 条 · 对字限定与同案行为核对](条文补录8101.lean#L416) · [第 9 条 · 义务](行为规范002.lean#L831) · [第 10 条 · 义务](行为规范002.lean#L835) · [第 11 条 · 地方活动日的日期和历法](条文补录31101.lean#L38) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L1035) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L980) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L1468) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L281) · [第 16 条 · 事项发生阶段核对](条文补录7001.lean#L296) · [17](江苏省老年人权益保障条例.lean#L11) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1664) · [第 19 条 · 义务](行为规范002.lean#L839) · [第 20 条 · 义务](行为规范002.lean#L843) · [第 21 条 · 条件义务](条文补录403.lean#L314) · [第 22 条 · 义务](行为规范002.lean#L847) · [第 23 条 · 县级以上职责](条文补录702.lean#L1223) · [第 24 条 · 层级权限核对](条文补录4701.lean#L238) · [第 25 条 · 义务](行为规范002.lean#L851) · [第 26 条 · 条件义务](条文补录403.lean#L327) · [第 27 条 · 义务](行为规范002.lean#L855) · [第 28 条 · 未满周岁](条文补录102.lean#L114) · [第 29 条 · 义务](行为规范002.lean#L859) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L1051) · [31](江苏省老年人权益保障条例.lean#L30) · [第 32 条 · 义务](行为规范002.lean#L863) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L1118) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L805) · [第 35 条 · 政策表述与事项](条文补录1902.lean#L545) · [第 36 条 · 义务](行为规范002.lean#L867) · [第 37 条 · 并列两项任务](条文补录1101.lean#L1716) · [第 38 条 · 须事先取得批准](条文补录1301.lean#L1677) · [第 39 条 · 义务](行为规范002.lean#L871) · [第 40 条 · 义务](行为规范002.lean#L875) · [第 41 条 · 县级以上职责](条文补录702.lean#L1236) · [第 42 条 · 义务履行逐份记录核对](条文补录9101.lean#L624) · [第 43 条 · 鼓励事项](条文补录1502.lean#L1174) · [第 44 条 · 义务](行为规范002.lean#L879) · [第 45 条 · 义务](行为规范002.lean#L883) · [第 46 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1083) · [第 47 条 · 义务与禁止](条文补录603.lean#L66) · [第 48 条 · 可选申请及提议](条文补录3101.lean#L1286) · [第 49 条 · 刑事责任分支](条文补录1002.lean#L728) · [第 51 条 · 刑事责任分支](条文补录1002.lean#L741) · [第 52 条 · 责令事项核对](条文补录2601.lean#L418) · [第 53 条 · 刑事责任分支](条文补录1002.lean#L754) · [第 54 条 · 施行日](条文补录14203.lean#L756) |
| [江苏省耕地质量管理条例](原文/江苏省耕地质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1781) · [第 2 条 · 地域和事项](条文补录303.lean#L107) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L626) · [第 4 条 · 义务](行为规范009.lean#L559) · [第 5 条 · 县级以上职责](条文补录702.lean#L1249) · [第 6 条 · 义务](行为规范009.lean#L563) · [第 7 条 · 义务](行为规范009.lean#L567) · [8](江苏省耕地质量管理条例.lean#L11) · [第 9 条 · 义务](行为规范009.lean#L571) · [第 10 条 · 义务](行为规范009.lean#L575) · [第 11 条 · 义务](行为规范009.lean#L579) · [第 12 条 · 并列义务](条文补录403.lean#L340) · [第 13 条 · 县级以上职责](条文补录702.lean#L1262) · [第 14 条 · 义务](行为规范009.lean#L583) · [15](江苏省耕地质量管理条例.lean#L26) · [第 16 条 · 并列两项任务](条文补录1101.lean#L1729) · [第 17 条 · 分句条件义务](条文补录603.lean#L79) · [第 18 条 · 条件义务](条文补录403.lean#L353) · [第 19 条 · 县级以上职责](条文补录702.lean#L1275) · [第 20 条 · 会同办理](条文补录1202.lean#L1079) · [第 21 条 · 标准规范核对](条文补录1401.lean#L1599) · [第 22 条 · 义务](行为规范009.lean#L587) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L601) · [第 24 条 · 义务](行为规范009.lean#L591) · [第 25 条 · 义务](行为规范009.lean#L595) · [第 26 条 · 义务](行为规范009.lean#L599) · [第 27 条 · 义务](行为规范009.lean#L603) · [第 28 条 · 义务](行为规范009.lean#L607) · [第 29 条 · 并列义务](条文补录403.lean#L366) · [第 30 条 · 禁止](行为规范009.lean#L611) · [第 31 条 · 条件下的义务与禁止](条文补录603.lean#L92) · [第 32 条 · 罚款区间](条文补录003.lean#L2519) · [第 33 条 · 罚款区间](数值规则.lean#L1876) · [第 34 条 · 刑事责任分支](条文补录1002.lean#L767) · [第 35 条 · 罚款区间](条文补录003.lean#L2532) · [第 36 条 · 刑事责任分支](条文补录1002.lean#L780) · [第 37 条 · 施行日](条文补录14203.lean#L770) |
| [江苏省职业教育校企合作促进条例](原文/江苏省职业教育校企合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1796) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L222) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1612) · [第 4 条 · 主体许可行为](条文补录902.lean#L402) · [第 5 条 · 义务](行为规范002.lean#L890) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L280) · [第 7 条 · 义务](行为规范002.lean#L894) · [第 8 条 · 前件合读与履行义务](条文补录15303.lean#L353) · [第 9 条 · 主体许可行为](条文补录902.lean#L415) · [第 10 条 · 主体许可行为](条文补录902.lean#L428) · [第 11 条 · 主体许可行为](条文补录902.lean#L441) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L571) · [第 13 条 · 主体许可行为](条文补录902.lean#L454) · [第 14 条 · 数量下限](条文补录102.lean#L128) · [第 15 条 · 义务](行为规范002.lean#L898) · [第 16 条 · 鼓励事项](条文补录1502.lean#L1188) · [第 17 条 · 数量上限](条文补录102.lean#L141) · [第 18 条 · 义务](行为规范002.lean#L902) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L1067) · [第 20 条 · 鼓励事项](条文补录1502.lean#L1202) · [第 21 条 · 义务](行为规范002.lean#L906) · [第 22 条 · 鼓励事项](条文补录1502.lean#L1216) · [第 23 条 · 制定编制主体](条文补录2201.lean#L753) · [第 24 条 · 义务](行为规范002.lean#L910) · [第 25 条 · 义务](行为规范002.lean#L914) · [第 26 条 · 比例下限](条文补录102.lean#L153) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L620) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L1048) · [29](江苏省职业教育校企合作促进条例.lean#L11) · [第 30 条 · 鼓励事项](条文补录1502.lean#L1230) · [第 31 条 · 按明文援引核对办理](条文补录9401.lean#L639) · [32](江苏省职业教育校企合作促进条例.lean#L34) · [第 33 条 · 政策表述与事项](条文补录1902.lean#L559) · [第 34 条 · 义务](行为规范002.lean#L918) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L671) · [第 36 条 · 义务](行为规范002.lean#L922) · [第 37 条 · 义务](行为规范002.lean#L926) · [第 38 条 · 义务](行为规范002.lean#L930) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L1533) · [第 40 条 · 推进职责核对](条文补录2801.lean#L1131) · [第 41 条 · 并列两项任务](条文补录1101.lean#L1742) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L584) · [第 43 条 · 义务](行为规范002.lean#L934) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L1690) · [第 45 条 · 刑事责任分支](条文补录1002.lean#L793) · [第 46 条 · 可选参照与事项核对](条文补录8501.lean#L487) · [第 47 条 · 施行日](条文补录14203.lean#L784) |
| [江苏省职业病防治条例](原文/江苏省职业病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f) | 43 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L263) · [第 2 条 · 地域和事项](条文补录303.lean#L124) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L582) · [第 4 条 · 首项明确行为的履行义务](条文补录18401.lean#L623) · [第 5 条 · 义务](行为规范009.lean#L618) · [第 6 条 · 授权范围和办理记录](条文补录10901.lean#L556) · [第 7 条 · 直接负责事项](条文补录801.lean#L1481) · [第 8 条 · 县级以上职责](条文补录702.lean#L1288) · [9](江苏省职业病防治条例.lean#L11) · [第 10 条 · 并列三项任务](条文补录1101.lean#L1755) · [11](江苏省职业病防治条例.lean#L32) · [第 12 条 · 义务](行为规范009.lean#L622) · [第 13 条 · 义务](行为规范009.lean#L626) · [第 14 条 · 前件合读与履行义务](条文补录15303.lean#L371) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L1612) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L1484) · [第 17 条 · 义务](行为规范009.lean#L630) · [第 18 条 · 前件合读与履行义务](条文补录15303.lean#L389) · [第 19 条 · 及时办理](条文补录1202.lean#L1092) · [第 20 条 · 先义务后禁止分句核对](条文补录4901.lean#L250) · [第 21 条 · 义务](行为规范009.lean#L634) · [第 22 条 · 义务](行为规范009.lean#L638) · [第 23 条 · 阶段义务](条文补录501.lean#L1289) · [第 24 条 · 分句条件义务](条文补录603.lean#L105) · [第 25 条 · 条件义务](条文补录403.lean#L379) · [第 26 条 · 义务](行为规范009.lean#L642) · [第 27 条 · 条件禁止](条文补录403.lean#L392) · [第 28 条 · 日数余量](条文补录003.lean#L2545) · [第 29 条 · 前件合读与选择办理](条文补录15303.lean#L407) · [第 30 条 · 整句前提与履行义务](条文补录27101.lean#L79) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L470) · [第 32 条 · 义务](行为规范009.lean#L646) · [第 33 条 · 义务](行为规范009.lean#L650) · [第 35 条 · 义务](行为规范009.lean#L654) · [第 36 条 · 义务](行为规范009.lean#L658) · [第 37 条 · 分句明示机构与承办事项](条文补录16201.lean#L226) · [第 38 条 · 义务](行为规范009.lean#L662) · [第 39 条 · 义务](行为规范009.lean#L666) · [第 40 条 · 期限余量](数值规则.lean#L1889) · [第 41 条 · 罚款区间](条文补录004.lean#L14) · [第 42 条 · 法律行政法规转致](条文补录1002.lean#L806) · [第 43 条 · 施行日](条文补录004.lean#L27) |
| [江苏省艾滋病防治条例](原文/江苏省艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063) | 40 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L173) · [第 2 条 · 地域和事项](条文补录303.lean#L141) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L1059) · [第 4 条 · 县级以上职责](条文补录702.lean#L1301) · [第 5 条 · 前件合读与履行义务](条文补录15303.lean#L425) · [7](江苏省艾滋病防治条例.lean#L11) · [第 8 条 · 义务](行为规范009.lean#L673) · [第 9 条 · 义务](行为规范009.lean#L677) · [第 10 条 · 机构身份与应办事项记录](条文补录14823.lean#L46) · [第 13 条 · 前件合读与履行义务](条文补录15303.lean#L443) · [第 14 条 · 义务](行为规范009.lean#L681) · [第 15 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L94) · [第 16 条 · 义务](行为规范009.lean#L685) · [第 18 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L218) · [第 19 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L227) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1038) · [第 22 条 · 义务](行为规范009.lean#L689) · [第 23 条 · 义务](行为规范009.lean#L693) · [第 24 条 · 义务](行为规范009.lean#L697) · [第 25 条 · 直接负责事项](条文补录801.lean#L1496) · [第 26 条 · 义务](行为规范009.lean#L701) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L673) · [28](江苏省艾滋病防治条例.lean#L30) · [第 29 条 · 禁止](行为规范009.lean#L705) · [第 30 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L198) · [第 31 条 · 明确要求的前件与履行记录](条文补录17201.lean#L609) · [第 33 条 · 罚款区间](数值规则.lean#L1905) · [第 34 条 · 刑事责任分支](条文补录1002.lean#L819) · [第 35 条 · 罚款区间](条文补录004.lean#L40) · [第 36 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L119) · [第 37 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L708) · [第 38 条 · 机关承办候选逐项核对](条文补录6601.lean#L106) · [第 40 条 · 施行日](条文补录14203.lean#L798) |
| [江苏省节约用水条例](原文/江苏省节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1811) · [第 2 条 · 地域和事项](条文补录303.lean#L157) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L641) · [第 4 条 · 义务](行为规范009.lean#L712) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L295) · [第 6 条 · 义务](行为规范009.lean#L716) · [第 7 条 · 义务](行为规范009.lean#L720) · [第 8 条 · 县级以上职责](条文补录702.lean#L1314) · [第 9 条 · 制定编制主体](条文补录2201.lean#L766) · [第 10 条 · 工作日数余量](条文补录004.lean#L53) · [第 11 条 · 县级以上职责](条文补录702.lean#L1327) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L658) · [第 13 条 · 条件下的两项义务](条文补录603.lean#L118) · [14](江苏省节约用水条例.lean#L11) · [第 15 条 · 义务](行为规范009.lean#L724) · [第 16 条 · 义务](行为规范009.lean#L728) · [第 17 条 · 分句条件义务](条文补录603.lean#L131) · [第 18 条 · 义务](行为规范009.lean#L732) · [第 19 条 · 义务](行为规范009.lean#L736) · [第 20 条 · 义务](行为规范009.lean#L740) · [第 21 条 · 义务](行为规范009.lean#L744) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L1500) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L1516) · [第 24 条 · 并列行动分别核对](条文补录6001.lean#L715) · [第 25 条 · 条件义务](条文补录403.lean#L405) · [第 26 条 · 两项义务分句核对](条文补录4901.lean#L267) · [第 27 条 · 分句条件义务](条文补录603.lean#L144) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1703) · [第 29 条 · 义务](行为规范009.lean#L748) · [第 30 条 · 义务](行为规范009.lean#L752) · [第 31 条 · 鼓励事项](条文补录1502.lean#L1244) · [32](江苏省节约用水条例.lean#L36) · [第 33 条 · 阶段义务](条文补录501.lean#L1302) · [第 34 条 · 义务](行为规范009.lean#L756) · [第 35 条 · 义务](行为规范009.lean#L760) · [第 36 条 · 义务](行为规范009.lean#L764) · [第 37 条 · 义务](行为规范009.lean#L768) · [第 38 条 · 任一情形](条文补录004.lean#L68) · [第 39 条 · 罚款区间](条文补录004.lean#L87) · [第 40 条 · 罚款区间](条文补录004.lean#L100) · [第 41 条 · 罚款区间](条文补录004.lean#L113) · [第 42 条 · 罚款区间](数值规则.lean#L1918) · [第 43 条 · 罚款区间](条文补录004.lean#L126) · [第 44 条 · 刑事责任分支](条文补录1002.lean#L832) · [第 45 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L192) · [第 46 条 · 施行日](条文补录14203.lean#L812) |
| [江苏省节约能源条例](原文/江苏省节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1826) · [第 2 条 · 地域和事项](条文补录303.lean#L173) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L1083) · [第 4 条 · 县级以上职责](条文补录702.lean#L1340) · [第 5 条 · 县级以上职责](条文补录702.lean#L1353) · [第 6 条 · 义务](行为规范009.lean#L775) · [第 7 条 · 义务](行为规范009.lean#L779) · [第 8 条 · 义务](行为规范009.lean#L783) · [第 9 条 · 义务](行为规范009.lean#L787) · [第 10 条 · 义务](行为规范009.lean#L791) · [第 11 条 · 义务](行为规范009.lean#L795) · [第 12 条 · 义务](行为规范009.lean#L799) · [第 13 条 · 义务](行为规范009.lean#L803) · [第 14 条 · 义务](行为规范009.lean#L807) · [第 15 条 · 义务与禁止](条文补录603.lean#L157) · [第 16 条 · 义务](行为规范009.lean#L811) · [第 17 条 · 层级职责核对](条文补录4701.lean#L253) · [第 18 条 · 义务](行为规范009.lean#L815) · [第 19 条 · 层级职责核对](条文补录4701.lean#L268) · [第 20 条 · 义务](行为规范009.lean#L819) · [第 21 条 · 层级职责核对](条文补录4701.lean#L283) · [第 22 条 · 义务](行为规范009.lean#L823) · [第 23 条 · 分工和事项分别核对](条文补录6801.lean#L310) · [第 24 条 · 义务](行为规范009.lean#L827) · [第 25 条 · 义务](行为规范009.lean#L831) · [第 26 条 · 义务](行为规范009.lean#L835) · [第 27 条 · 鼓励事项](条文补录1502.lean#L1258) · [第 28 条 · 鼓励与支持事项](条文补录1502.lean#L1272) · [第 29 条 · 义务](行为规范009.lean#L839) · [第 30 条 · 义务](行为规范009.lean#L843) · [第 31 条 · 义务](行为规范009.lean#L847) · [32](江苏省节约能源条例.lean#L11) · [第 33 条 · 义务](行为规范009.lean#L851) · [第 34 条 · 义务](行为规范009.lean#L855) · [第 35 条 · 义务](行为规范009.lean#L859) · [第 36 条 · 义务](行为规范009.lean#L863) · [第 37 条 · 义务](行为规范009.lean#L867) · [第 38 条 · 义务](行为规范009.lean#L871) · [第 39 条 · 禁止行为](条文补录004.lean#L139) · [第 40 条 · 义务](行为规范009.lean#L875) · [第 41 条 · 会同办理](条文补录1202.lean#L1105) · [第 42 条 · 义务](行为规范009.lean#L879) · [第 43 条 · 政策表述与事项](条文补录1902.lean#L573) · [第 44 条 · 义务](行为规范009.lean#L883) · [第 45 条 · 两类引用要求核对](条文补录5201.lean#L1497) · [第 46 条 · 义务](行为规范009.lean#L887) · [第 47 条 · 指定主体实际经办的核对](条文补录13901.lean#L690) · [第 48 条 · 义务](行为规范009.lean#L891) · [49](江苏省节约能源条例.lean#L26) · [第 50 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L623) · [第 51 条 · 罚款区间](数值规则.lean#L1931) · [第 52 条 · 罚款区间](条文补录004.lean#L156) · [第 53 条 · 追责前提及认定核对](条文补录13701.lean#L749) · [第 54 条 · 施行日](条文补录14203.lean#L826) |
| [江苏省行业协会条例](原文/江苏省行业协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L480) · [第 2 条 · 地域和事项](条文补录303.lean#L189) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L210) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1057) · [第 5 条 · 义务](行为规范009.lean#L898) · [第 6 条 · 义务](行为规范009.lean#L902) · [第 7 条 · 直接负责事项](条文补录801.lean#L1511) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L1532) · [第 9 条 · 义务](行为规范009.lean#L906) · [第 10 条 · 义务](行为规范009.lean#L910) · [11](江苏省行业协会条例.lean#L11) · [第 12 条 · 主体许可行为](条文补录902.lean#L467) · [13](江苏省行业协会条例.lean#L28) · [第 14 条 · 逐项权利行使核对](条文补录7901.lean#L185) · [第 15 条 · 主体许可行为](条文补录902.lean#L480) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1716) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1100) · [第 18 条 · 禁止行为](条文补录004.lean#L169) · [第 19 条 · 条件许可行为](条文补录902.lean#L493) · [第 20 条 · 义务](行为规范009.lean#L914) · [第 21 条 · 条件义务](条文补录403.lean#L418) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1729) · [第 23 条 · 可选行为逐份记录核对](条文补录9101.lean#L642) · [第 24 条 · 条件义务](条文补录403.lean#L431) · [第 25 条 · 比例下限](条文补录102.lean#L168) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L1546) · [第 27 条 · 义务](行为规范009.lean#L918) · [第 28 条 · 义务](行为规范009.lean#L922) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1150) · [第 30 条 · 处罚条件及认定核对](条文补录13701.lean#L767) · [第 31 条 · 刑事责任分支](条文补录1002.lean#L845) · [第 32 条 · 刑事责任分支](条文补录1002.lean#L858) · [第 33 条 · 已有规定转致核对](条文补录3301.lean#L264) · [第 34 条 · 施行日](条文补录14203.lean#L840) |
| [江苏省行政程序条例](原文/江苏省行政程序条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8) | 166 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1841) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L432) · [第 3 条 · 义务](行为规范009.lean#L929) · [第 4 条 · 义务](行为规范009.lean#L933) · [第 5 条 · 义务](行为规范009.lean#L937) · [第 6 条 · 原则适用核对](条文补录3801.lean#L446) · [第 7 条 · 义务](行为规范009.lean#L941) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L1742) · [第 9 条 · 行使条件与完整事项](条文补录2101.lean#L597) · [第 10 条 · 义务](行为规范009.lean#L945) · [第 11 条 · 条件义务](条文补录403.lean#L444) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L1512) · [第 13 条 · 另有规定例外核对](条文补录8001.lean#L491) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L1300) · [第 16 条 · 分项义务](条文补录303.lean#L205) · [第 17 条 · 定义的列明主体择一核对](条文补录7301.lean#L206) · [第 18 条 · 说明与告知内容核对](条文补录3001.lean#L220) · [19](江苏省行政程序条例.lean#L11) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L1099) · [第 22 条 · 条件义务](条文补录403.lean#L457) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1167) · [第 24 条 · 及时办理](条文补录1202.lean#L1118) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L1062) · [第 26 条 · 加强工作](条文补录1701.lean#L883) · [第 27 条 · 条件许可行为](条文补录902.lean#L506) · [第 28 条 · 列举情形之一](条文补录303.lean#L225) · [第 29 条 · 条件义务](条文补录403.lean#L470) · [第 30 条 · 任一情形](条文补录004.lean#L189) · [第 31 条 · 列举情形之一](条文补录303.lean#L246) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L986) · [第 33 条 · 说明与告知内容核对](条文补录3001.lean#L233) · [第 34 条 · 分项义务](条文补录303.lean#L264) · [第 35 条 · 条件义务](条文补录403.lean#L483) · [第 36 条 · 前件合读与履行义务](条文补录15303.lean#L461) · [第 37 条 · 适用语境与履行义务](条文补录14832.lean#L79) · [第 38 条 · 任一情形](条文补录004.lean#L205) · [第 39 条 · 条件义务](条文补录403.lean#L496) · [第 40 条 · 条件下的两项义务](条文补录603.lean#L170) · [第 41 条 · 指定事件之后的办理记录](条文补录14815.lean#L10) · [第 42 条 · 义务](行为规范009.lean#L949) · [第 43 条 · 分句条件义务](条文补录603.lean#L183) · [第 44 条 · 列举前两项归类核对](条文补录6101.lean#L402) · [第 45 条 · 条件与规范方向核对](条文补录7001.lean#L311) · [第 46 条 · 另有规定例外核对](条文补录8001.lean#L506) · [第 47 条 · 分句条件禁止](条文补录603.lean#L196) · [48](江苏省行政程序条例.lean#L37) · [第 50 条 · 条件义务](条文补录403.lean#L509) · [第 52 条 · 列举情形之一](条文补录303.lean#L286) · [第 53 条 · 日数余量](条文补录004.lean#L221) · [第 54 条 · 分句条件义务](条文补录603.lean#L209) · [第 55 条 · 分句条件义务](条文补录603.lean#L222) · [第 56 条 · 将字限定与同案行为核对](条文补录8101.lean#L431) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L610) · [第 58 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L210) · [第 59 条 · 条件义务](条文补录403.lean#L522) · [第 60 条 · 前件和对应事项之事实前提](条文补录19501.lean#L980) · [第 61 条 · 列举情形之一](条文补录303.lean#L307) · [第 62 条 · 列举情形之一](条文补录303.lean#L329) · [第 63 条 · 分句条件义务](条文补录603.lean#L235) · [第 64 条 · 列举情形之一](条文补录303.lean#L354) · [第 65 条 · 列举情形之一](条文补录303.lean#L374) · [第 66 条 · 单项禁止记录核对](条文补录10101.lean#L312) · [第 67 条 · 依明示要求办理](条文补录1801.lean#L818) · [第 68 条 · 分句条件禁止](条文补录603.lean#L248) · [第 69 条 · 两类引用要求核对](条文补录5201.lean#L1527) · [第 70 条 · 备案报送路径与载明机关](条文补录7801.lean#L70) · [第 71 条 · 义务](行为规范009.lean#L953) · [第 72 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L228) · [第 73 条 · 应为事项正反记录核对](条文补录9701.lean#L1632) · [第 74 条 · 必经手续要求](条文补录3501.lean#L69) · [第 75 条 · 阶段义务](条文补录501.lean#L1315) · [第 76 条 · 并列义务](条文补录403.lean#L535) · [第 77 条 · 分句条件义务](条文补录603.lean#L261) · [第 78 条 · 前件合读与履行义务](条文补录15303.lean#L479) · [第 79 条 · 义务](行为规范009.lean#L957) · [第 80 条 · 应为事项正反记录核对](条文补录9701.lean#L1652) · [第 81 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L452) · [第 82 条 · 会同分工核对](条文补录4401.lean#L220) · [第 83 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L94) · [第 84 条 · 义务](行为规范009.lean#L961) · [第 85 条 · 单独分句中的履行义务](条文补录16401.lean#L659) · [第 86 条 · 直接禁止行为](条文补录1301.lean#L1755) · [第 87 条 · 前件和对应事项之事实前提](条文补录19501.lean#L998) · [第 88 条 · 同一记录办理事项核对](条文补录6701.lean#L1115) · [第 89 条 · 列举前两项归类核对](条文补录6101.lean#L419) · [第 90 条 · 同案两步履行核对](条文补录6001.lean#L730) · [第 91 条 · 分句条件义务](条文补录603.lean#L274) · [第 92 条 · 提前量](条文补录102.lean#L181) · [第 93 条 · 条件下的两项义务](条文补录603.lean#L287) · [第 94 条 · 两类引用要求核对](条文补录5201.lean#L1542) · [第 95 条 · 列举前两项归类核对](条文补录6101.lean#L436) · [第 96 条 · 列举前两项归类核对](条文补录6101.lean#L453) · [第 97 条 · 阶段义务](条文补录501.lean#L1328) · [第 98 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L246) · [第 99 条 · 同版术语与属类核对](条文补录10801.lean#L80) · [第 100 条 · 列举前两项归类核对](条文补录6101.lean#L470) · [第 101 条 · 及时办理](条文补录1202.lean#L1131) · [第 102 条 · 定义的属类与限定语核对](条文补录7301.lean#L221) · [第 103 条 · 前件合读与履行义务](条文补录15303.lean#L497) · [第 104 条 · 义务](行为规范009.lean#L965) · [第 105 条 · 条件履责分支核对](条文补录3701.lean#L1076) · [第 106 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1184) · [第 107 条 · 条件义务](条文补录403.lean#L548) · [第 108 条 · 义务](行为规范009.lean#L969) · [第 109 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L246) · [第 110 条 · 义务](行为规范009.lean#L973) · [第 111 条 · 两条可选路径核对](条文补录5301.lean#L109) · [第 112 条 · 清单许可适用](条文补录2001.lean#L335) · [第 113 条 · 条件义务](条文补录403.lean#L561) · [第 114 条 · 主语或事项与履行记录](条文补录10701.lean#L1077) · [第 115 条 · 首项明确行为的履行义务](条文补录18401.lean#L640) · [第 116 条 · 同版术语与属类核对](条文补录10801.lean#L97) · [第 117 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 118 条 · 并列原则核对](条文补录1401.lean#L1625) · [第 119 条 · 所引规范类别与依据范围](条文补录31701.lean#L129) · [第 120 条 · 另有规定例外核对](条文补录8001.lean#L521) · [第 121 条 · 相邻行为分别核对权利与禁止](条文补录17701.lean#L264) · [第 122 条 · 履行时间限定核对](条文补录6201.lean#L138) · [第 123 条 · 两条可选路径核对](条文补录5301.lean#L123) · [第 124 条 · 定义的属类与限定语核对](条文补录7301.lean#L236) · [第 125 条 · 列举前两项归类核对](条文补录6101.lean#L487) · [第 126 条 · 义务](行为规范009.lean#L977) · [第 127 条 · 所引规范类别与依据范围](条文补录31701.lean#L144) · [第 128 条 · 条件下的两项义务](条文补录603.lean#L300) · [第 129 条 · 列举情形之一](条文补录303.lean#L393) · [第 130 条 · 定义的属类与限定语核对](条文补录7301.lean#L251) · [第 131 条 · 明列依据与办理记录核对](条文补录7401.lean#L686) · [第 132 条 · 所引规范类别与依据范围](条文补录31701.lean#L159) · [第 133 条 · 按项核对办理规定](条文补录9301.lean#L675) · [第 134 条 · 条件许可行为](条文补录902.lean#L519) · [第 135 条 · 两条可选路径核对](条文补录5301.lean#L137) · [第 136 条 · 分句条件义务](条文补录603.lean#L313) · [第 137 条 · 条件许可行为](条文补录902.lean#L532) · [第 138 条 · 可选办理方式](条文补录3101.lean#L1314) · [第 139 条 · 条件义务](条文补录403.lean#L574) · [第 140 条 · 条件授权分支核对](条文补录3701.lean#L1090) · [第 141 条 · 定义的属类与限定语核对](条文补录7301.lean#L266) · [第 142 条 · 应为事项正反记录核对](条文补录9701.lean#L1672) · [第 143 条 · 日数余量](条文补录004.lean#L234) · [第 144 条 · 条件许可行为](条文补录902.lean#L545) · [第 145 条 · 期限余量](数值规则.lean#L1944) · [第 146 条 · 主语或事项与履行记录](条文补录14813.lean#L12) · [第 147 条 · 条件许可行为](条文补录902.lean#L558) · [第 148 条 · 另有规定例外核对](条文补录8001.lean#L536) · [第 149 条 · 义务](行为规范009.lean#L981) · [第 150 条 · 义务](行为规范009.lean#L985) · [第 151 条 · 日数余量](条文补录004.lean#L249) · [第 152 条 · 可选委托、授权及邀请](条文补录3101.lean#L1328) · [第 153 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L228) · [第 154 条 · 义务](行为规范009.lean#L989) · [第 155 条 · 主体权利行使](条文补录902.lean#L571) · [第 156 条 · 清单义务适用](条文补录2001.lean#L349) · [第 157 条 · 条件义务](条文补录403.lean#L587) · [第 158 条 · 条件义务](条文补录403.lean#L600) · [第 159 条 · 任一情形](条文补录004.lean#L263) · [第 160 条 · 义务](行为规范009.lean#L993) · [第 161 条 · 县级以上职责](条文补录702.lean#L1366) · [第 162 条 · 条件义务](条文补录403.lean#L613) · [第 163 条 · 刑事责任分支](条文补录1002.lean#L871) · [第 164 条 · 另有规定转致核对](条文补录3301.lean#L278) · [第 166 条 · 施行日](条文补录14203.lean#L854) |
| [江苏省财会监督条例](原文/江苏省财会监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L498) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L292) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L656) · [第 4 条 · 县级以上职责](条文补录702.lean#L1379) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L325) · [第 6 条 · 并列三项任务](条文补录1101.lean#L1768) · [第 7 条 · 前件合读与履行义务](条文补录15303.lean#L515) · [第 8 条 · 明示途径核对](条文补录2701.lean#L870) · [第 9 条 · 并列义务](条文补录403.lean#L626) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L504) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L521) · [第 12 条 · 列举前两项归类核对](条文补录6101.lean#L538) · [第 13 条 · 加强工作](条文补录1701.lean#L896) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L1144) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L1131) · [第 16 条 · 行动合法性核对](条文补录14207.lean#L13) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L883) · [第 18 条 · 授权范围和办理记录](条文补录10901.lean#L573) · [第 19 条 · 编制文件](条文补录1601.lean#L1559) · [第 20 条 · 日数余量](条文补录004.lean#L280) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L292) · [第 22 条 · 数量下限](条文补录102.lean#L192) · [第 23 条 · 工作日数余量](条文补录004.lean#L299) · [第 24 条 · 条件许可行为](条文补录902.lean#L584) · [第 25 条 · 义务](行为规范009.lean#L1000) · [第 26 条 · 义务](行为规范009.lean#L1004) · [27](江苏省财会监督条例.lean#L11) · [第 28 条 · 明示义务主体与共同条件](条文补录27201.lean#L261) · [第 29 条 · 义务](行为规范009.lean#L1008) · [第 30 条 · 义务](行为规范009.lean#L1012) · [第 31 条 · 义务](行为规范009.lean#L1016) · [第 32 条 · 义务](行为规范009.lean#L1020) · [第 33 条 · 禁止行为](条文补录004.lean#L312) · [34](江苏省财会监督条例.lean#L28) · [第 35 条 · 及时办理](条文补录1202.lean#L1144) · [第 36 条 · 公示材料内容核对](条文补录3001.lean#L246) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L1104) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L1147) · [第 39 条 · 加强工作力度核对](条文补录2801.lean#L1157) · [第 40 条 · 法律法规转致](条文补录1002.lean#L884) · [第 41 条 · 罚款区间](条文补录004.lean#L331) · [第 42 条 · 罚款区间](数值规则.lean#L1957) · [第 43 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L641) · [第 44 条 · 刑事责任分支](条文补录1002.lean#L897) · [第 45 条 · 施行日](条文补录004.lean#L348) |
| [江苏省贸易计量监督管理条例](原文/江苏省贸易计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2469312074) | 38 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L516) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L460) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L1163) · [第 4 条 · 两类引用要求核对](条文补录5201.lean#L1557) · [第 5 条 · 义务](行为规范009.lean#L1027) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L831) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L1170) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L1768) · [第 9 条 · 单项禁止记录核对](条文补录10101.lean#L332) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L1183) · [11](江苏省贸易计量监督管理条例.lean#L11) · [第 12 条 · 分句条件义务](条文补录603.lean#L326) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L1548) · [第 14 条 · 条件义务](条文补录403.lean#L639) · [第 15 条 · 义务和禁令分句分别核对](条文补录10301.lean#L236) · [第 16 条 · 对应履行行为与禁止行为](条文补录9501.lean#L138) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L896) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L352) · [19](江苏省贸易计量监督管理条例.lean#L25) · [第 20 条 · 义务](行为规范009.lean#L1031) · [第 21 条 · 义务](行为规范009.lean#L1035) · [第 22 条 · 层级履行核对](条文补录4701.lean#L298) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L1564) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L1179) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1781) · [第 26 条 · 数量下限](条文补录102.lean#L203) · [第 27 条 · 分句条件义务](条文补录603.lean#L339) · [第 28 条 · 罚款上限](条文补录102.lean#L214) · [第 29 条 · 罚款上限](条文补录102.lean#L225) · [第 30 条 · 罚款区间](数值规则.lean#L1970) · [第 31 条 · 倍数罚款](条文补录102.lean#L236) · [第 32 条 · 倍数罚款](条文补录102.lean#L250) · [第 33 条 · 罚款上限](条文补录102.lean#L264) · [第 34 条 · 履职行为处分核对](条文补录3401.lean#L306) · [第 35 条 · 组织实施主体](条文补录2201.lean#L779) · [第 36 条 · 追责前提及认定核对](条文补录13701.lean#L785) · [第 37 条 · 条件许可行为](条文补录902.lean#L597) · [第 38 条 · 施行日](条文补录14203.lean#L868) |
| [江苏省软件产业促进条例](原文/江苏省软件产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1856) · [第 2 条 · 地域和事项](条文补录303.lean#L413) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L671) · [第 4 条 · 义务](行为规范009.lean#L1042) · [第 5 条 · 职责分工事项](条文补录801.lean#L1526) · [第 6 条 · 义务](行为规范009.lean#L1046) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1190) · [第 8 条 · 义务](行为规范009.lean#L1050) · [第 9 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L239) · [第 10 条 · 县级以上职责](条文补录702.lean#L1392) · [第 11 条 · 县级以上职责](条文补录702.lean#L1405) · [第 12 条 · 政策表述与事项](条文补录1902.lean#L587) · [第 13 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L442) · [第 14 条 · 支持事项](条文补录1502.lean#L1286) · [第 15 条 · 政策表述与事项](条文补录1902.lean#L601) · [第 16 条 · 各级职责](条文补录702.lean#L1418) · [第 17 条 · 鼓励事项](条文补录1502.lean#L1300) · [第 18 条 · 地方治理明确措施的记录](条文补录21101.lean#L601) · [第 19 条 · 政策表述与事项](条文补录1902.lean#L615) · [第 20 条 · 机构身份与应办事项记录](条文补录13401.lean#L226) · [第 21 条 · 义务](行为规范009.lean#L1054) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L1380) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L1399) · [第 24 条 · 义务](行为规范009.lean#L1058) · [第 25 条 · 义务](行为规范009.lean#L1062) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L629) · [第 27 条 · 鼓励事项](条文补录1502.lean#L1314) · [第 28 条 · 支持事项](条文补录1502.lean#L1328) · [第 29 条 · 列明手段与对应事项核对](条文补录9001.lean#L176) · [第 30 条 · 政策表述与事项](条文补录1902.lean#L643) · [第 31 条 · 县级以上职责](条文补录702.lean#L1431) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1209) · [第 33 条 · 义务](行为规范009.lean#L1066) · [第 34 条 · 并列两项任务](条文补录1101.lean#L1781) · [第 35 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L246) · [第 36 条 · 义务](行为规范009.lean#L1070) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1228) · [第 38 条 · 义务](行为规范009.lean#L1074) · [第 39 条 · 政策表述与事项](条文补录1902.lean#L657) · [第 40 条 · 前件合读与履行义务](条文补录15303.lean#L533) · [第 41 条 · 根据实际情况办理](条文补录1801.lean#L844) · [第 42 条 · 支持事项](条文补录1502.lean#L1342) · [43](江苏省软件产业促进条例.lean#L11) · [44](江苏省软件产业促进条例.lean#L27) · [第 45 条 · 许可条件与依据](条文补录2101.lean#L623) · [第 46 条 · 分句条件义务](条文补录603.lean#L352) · [第 47 条 · 义务](行为规范009.lean#L1078) · [第 48 条 · 义务](行为规范009.lean#L1082) · [第 50 条 · 支持事项](条文补录1502.lean#L1356) · [第 51 条 · 法律行政法规转致](条文补录1002.lean#L910) · [第 52 条 · 施行日](条文补录004.lean#L361) |
| [江苏省辐射污染防治条例](原文/江苏省辐射污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901) | 44 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L191) · [第 2 条 · 地域和事项](条文补录303.lean#L430) · [第 3 条 · 义务](行为规范009.lean#L1089) · [第 4 条 · 职责分工事项](条文补录801.lean#L1541) · [第 5 条 · 义务](行为规范009.lean#L1093) · [6](江苏省辐射污染防治条例.lean#L11) · [第 7 条 · 前件合读与履行义务](条文补录15303.lean#L551) · [第 8 条 · 并列义务](条文补录403.lean#L652) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L707) · [第 10 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L377) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L677) · [第 12 条 · 日数余量](条文补录004.lean#L374) · [第 14 条 · 日数余量](条文补录004.lean#L388) · [第 15 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L135) · [第 16 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L113) · [第 17 条 · 前件合读与履行义务](条文补录15303.lean#L569) · [第 18 条 · 义务](行为规范009.lean#L1097) · [第 19 条 · 义务](行为规范009.lean#L1101) · [20](江苏省辐射污染防治条例.lean#L27) · [第 21 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L58) · [第 22 条 · 前件合读与禁止行为](条文补录15303.lean#L587) · [第 23 条 · 单独分句中的履行义务](条文补录16401.lean#L695) · [第 24 条 · 单独分句中的禁止行为](条文补录16401.lean#L713) · [第 25 条 · 义务](行为规范009.lean#L1105) · [第 26 条 · 前件合读与履行义务](条文补录15303.lean#L605) · [第 27 条 · 办理程度核对](条文补录14207.lean#L26) · [第 28 条 · 前件合读与履行义务](条文补录15303.lean#L623) · [第 29 条 · 条件义务](条文补录403.lean#L665) · [第 30 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L110) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L326) · [第 32 条 · 阶段义务](条文补录501.lean#L1341) · [第 33 条 · 前件合读与履行义务](条文补录15303.lean#L641) · [第 34 条 · 法律行政法规转致](条文补录1002.lean#L923) · [第 35 条 · 列举行为处分核对](条文补录3401.lean#L320) · [第 36 条 · 罚款区间](数值规则.lean#L1983) · [第 37 条 · 罚款区间](条文补录004.lean#L403) · [第 38 条 · 罚款区间](条文补录004.lean#L416) · [第 39 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L283) · [第 40 条 · 任一情形](条文补录004.lean#L429) · [第 41 条 · 罚款区间](条文补录004.lean#L444) · [第 42 条 · 分项释义同一对象核对](条文补录9201.lean#L176) · [第 43 条 · 所引规范类别与依据范围](条文补录31701.lean#L174) · [第 44 条 · 施行日](条文补录14203.lean#L882) |
| [江苏省通榆河水污染防治条例](原文/江苏省通榆河水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1871) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L501) · [第 3 条 · 标准规范核对](条文补录1401.lean#L1638) · [第 4 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1201) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1572) · [第 6 条 · 义务](行为规范010.lean#L12) · [第 7 条 · 明示办理依据核对](条文补录6301.lean#L170) · [第 8 条 · 周期办理](条文补录1202.lean#L1157) · [第 9 条 · 鼓励与支持事项](条文补录1502.lean#L1370) · [第 10 条 · 组织开展活动](条文补录1701.lean#L909) · [第 11 条 · 义务](行为规范010.lean#L16) · [第 12 条 · 周期办理](条文补录1202.lean#L1170) · [第 13 条 · 并列行动分别核对](条文补录6001.lean#L745) · [第 14 条 · 实际情况和需要核对](条文补录7401.lean#L701) · [第 15 条 · 禁止事项明示除外核对](条文补录8601.lean#L209) · [第 16 条 · 符合要求核对](条文补录3801.lean#L474) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L857) · [第 18 条 · 会同机构与办理环节](条文补录7501.lean#L176) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L909) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1794) · [21](江苏省通榆河水污染防治条例.lean#L11) · [第 22 条 · 义务](行为规范010.lean#L20) · [第 23 条 · 多项原则分项复核](条文补录5901.lean#L686) · [第 24 条 · 并列原则分项复核](条文补录5901.lean#L701) · [第 25 条 · 义务](行为规范010.lean#L24) · [第 26 条 · 立即办理](条文补录1202.lean#L1183) · [第 27 条 · 并列义务](条文补录403.lean#L678) · [第 28 条 · 义务](行为规范010.lean#L28) · [第 29 条 · 义务](行为规范010.lean#L32) · [第 30 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L156) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L997) · [第 32 条 · 直接禁止行为](条文补录15005.lean#L13) · [第 33 条 · 加强工作](条文补录1701.lean#L922) · [第 34 条 · 规定要求核对](条文补录1401.lean#L1651) · [第 35 条 · 分项禁止](条文补录303.lean#L447) · [第 36 条 · 义务](行为规范010.lean#L36) · [第 37 条 · 规划方案核对](条文补录1401.lean#L1664) · [第 38 条 · 指定主体共同办理的核对](条文补录13901.lean#L724) · [第 39 条 · 义务](行为规范010.lean#L40) · [第 40 条 · 明示途径核对](条文补录2701.lean#L922) · [第 41 条 · 义务](行为规范010.lean#L44) · [第 42 条 · 义务](行为规范010.lean#L48) · [第 43 条 · 法律法规转致](条文补录1002.lean#L936) · [第 44 条 · 罚款区间](条文补录004.lean#L457) · [第 45 条 · 罚款区间](数值规则.lean#L1996) · [46](江苏省通榆河水污染防治条例.lean#L36) · [第 47 条 · 刑事责任分支](条文补录1002.lean#L949) · [第 48 条 · 施行日](条文补录14203.lean#L896) |
| [江苏省道路交通安全条例](原文/江苏省道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe) | 89 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1886) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L488) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L716) · [第 4 条 · 乡镇和街道职责](条文补录702.lean#L1444) · [第 5 条 · 义务](行为规范010.lean#L55) · [第 6 条 · 条件许可行为](条文补录902.lean#L610) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L1585) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L1418) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L1437) · [第 10 条 · 义务](行为规范010.lean#L59) · [第 11 条 · 义务](行为规范010.lean#L63) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L1218) · [第 13 条 · 义务](行为规范010.lean#L67) · [第 14 条 · 依指定依据办理](条文补录1202.lean#L1196) · [第 15 条 · 标准规范核对](条文补录1401.lean#L1677) · [第 16 条 · 依指定依据办理](条文补录1202.lean#L1209) · [第 17 条 · 禁止](行为规范010.lean#L71) · [第 18 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L282) · [第 19 条 · 两项禁止](条文补录603.lean#L365) · [第 20 条 · 条件义务](条文补录403.lean#L691) · [第 21 条 · 义务](行为规范010.lean#L75) · [第 22 条 · 并列三项任务](条文补录1101.lean#L1794) · [23](江苏省道路交通安全条例.lean#L11) · [第 24 条 · 分句条件禁止](条文补录603.lean#L378) · [第 25 条 · 逐项要求的履行记录](条文补录12801.lean#L131) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1117) · [第 27 条 · 条件义务](条文补录403.lean#L704) · [第 28 条 · 普遍禁止](条文补录702.lean#L1457) · [第 29 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L725) · [第 30 条 · 列举情形之一](条文补录303.lean#L473) · [第 31 条 · 未满周岁](条文补录102.lean#L275) · [第 32 条 · 年满周岁](条文补录102.lean#L288) · [第 33 条 · 鼓励事项](条文补录1502.lean#L1384) · [第 34 条 · 义务](行为规范010.lean#L79) · [第 35 条 · 义务](行为规范010.lean#L83) · [第 36 条 · 提前量](条文补录102.lean#L301) · [第 37 条 · 义务](行为规范010.lean#L87) · [第 38 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L627) · [第 39 条 · 条件义务](条文补录403.lean#L717) · [40](江苏省道路交通安全条例.lean#L28) · [第 41 条 · 鼓励事项](条文补录1502.lean#L1398) · [第 42 条 · 条件许可行为](条文补录902.lean#L623) · [第 43 条 · 前件合读与履行义务](条文补录15303.lean#L659) · [第 44 条 · 分句条件义务](条文补录603.lean#L391) · [第 45 条 · 数量下限](条文补录102.lean#L313) · [第 46 条 · 义务](行为规范010.lean#L91) · [第 47 条 · 列举禁令的行为命中](条文补录12801.lean#L148) · [第 48 条 · 阶段义务](条文补录501.lean#L1354) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L1807) · [第 50 条 · 分项义务](条文补录303.lean#L496) · [第 51 条 · 阶段义务](条文补录501.lean#L1367) · [第 52 条 · 数量上限](条文补录102.lean#L328) · [第 53 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L228) · [第 54 条 · 单独分句中的履行义务](条文补录16401.lean#L731) · [第 55 条 · 条件与规范方向核对](条文补录7001.lean#L341) · [第 56 条 · 完整引文语境下的履行义务](条文补录17801.lean#L479) · [第 57 条 · 直接禁止行为](条文补录1301.lean#L1820) · [第 58 条 · 条件义务](条文补录403.lean#L730) · [第 59 条 · 按明文援引核对办理](条文补录9401.lean#L658) · [第 60 条 · 数量下限](条文补录102.lean#L341) · [第 61 条 · 义务](行为规范010.lean#L95) · [第 62 条 · 立即办理](条文补录1202.lean#L1222) · [第 63 条 · 适用语境与履行义务](条文补录13801.lean#L1014) · [第 64 条 · 列举情形之一](条文补录303.lean#L517) · [第 65 条 · 义务与禁止](条文补录603.lean#L404) · [第 66 条 · 及时办理](条文补录1202.lean#L1235) · [第 67 条 · 前件合读与履行义务](条文补录15303.lean#L677) · [第 68 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L659) · [第 69 条 · 义务](行为规范010.lean#L99) · [第 70 条 · 义务](行为规范010.lean#L103) · [第 71 条 · 义务](行为规范010.lean#L107) · [第 72 条 · 义务](行为规范010.lean#L111) · [第 73 条 · 条件义务](条文补录403.lean#L743) · [第 75 条 · 期限余量](数值规则.lean#L2012) · [第 76 条 · 义务](行为规范010.lean#L115) · [第 77 条 · 会同办理](条文补录1202.lean#L1248) · [第 78 条 · 法律行政法规转致](条文补录1002.lean#L962) · [第 79 条 · 处罚条件及认定核对](条文补录13701.lean#L803) · [第 80 条 · 条件许可行为](条文补录902.lean#L636) · [第 81 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1134) · [第 82 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1151) · [第 83 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L1168) · [第 84 条 · 处罚条件及认定核对](条文补录13701.lean#L821) · [第 85 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L677) · [第 86 条 · 刑事责任分支](条文补录1002.lean#L975) · [第 88 条 · 已有规定转致核对](条文补录3301.lean#L306) · [第 89 条 · 施行日](条文补录004.lean#L471) |
| [江苏省道路运输条例](原文/江苏省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1901) · [第 2 条 · 完整前件与应办分支](条文补录13201.lean#L283) · [第 3 条 · 普遍禁止](条文补录702.lean#L1470) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1690) · [第 5 条 · 义务](行为规范010.lean#L122) · [第 6 条 · 直接负责事项](条文补录801.lean#L1556) · [第 7 条 · 义务](行为规范010.lean#L126) · [第 8 条 · 义务](行为规范010.lean#L130) · [第 9 条 · 鼓励事项](条文补录1502.lean#L1412) · [第 10 条 · 义务](行为规范010.lean#L134) · [第 11 条 · 义务](行为规范010.lean#L138) · [第 12 条 · 提前量](条文补录102.lean#L352) · [第 13 条 · 义务](行为规范010.lean#L142) · [第 14 条 · 前件合读与履行义务](条文补录15303.lean#L695) · [第 15 条 · 禁止行为](条文补录004.lean#L484) · [第 16 条 · 义务](行为规范010.lean#L146) · [第 17 条 · 义务](行为规范010.lean#L150) · [第 18 条 · 数量上限](条文补录102.lean#L365) · [第 19 条 · 条件义务](条文补录403.lean#L756) · [第 20 条 · 明示办理依据核对](条文补录6301.lean#L186) · [第 21 条 · 依指定依据办理](条文补录1202.lean#L1261) · [22](江苏省道路运输条例.lean#L11) · [第 23 条 · 先义务后禁止分句核对](条文补录4901.lean#L284) · [第 24 条 · 可选办理方式](条文补录3101.lean#L1342) · [第 25 条 · 义务](行为规范010.lean#L154) · [第 26 条 · 条件义务](条文补录403.lean#L769) · [第 27 条 · 提前量](条文补录102.lean#L376) · [第 28 条 · 条件义务](条文补录403.lean#L782) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L935) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1807) · [第 31 条 · 阶段义务](条文补录501.lean#L1380) · [第 32 条 · 条件义务](条文补录403.lean#L795) · [第 33 条 · 义务](行为规范010.lean#L158) · [第 34 条 · 禁止](行为规范010.lean#L162) · [第 35 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L203) · [第 36 条 · 规定要求核对](条文补录1401.lean#L1703) · [第 37 条 · 条件义务](条文补录403.lean#L808) · [第 38 条 · 明列依据与办理记录核对](条文补录7401.lean#L716) · [第 39 条 · 义务](行为规范010.lean#L166) · [第 40 条 · 义务](行为规范010.lean#L170) · [第 41 条 · 鼓励事项](条文补录1502.lean#L1426) · [第 42 条 · 提前量](条文补录102.lean#L388) · [43](江苏省道路运输条例.lean#L28) · [第 44 条 · 县级以上职责](条文补录702.lean#L1483) · [第 45 条 · 义务](行为规范010.lean#L174) · [第 46 条 · 两类引用要求核对](条文补录5201.lean#L1572) · [第 47 条 · 义务](行为规范010.lean#L178) · [第 48 条 · 义务](行为规范010.lean#L182) · [第 49 条 · 义务](行为规范010.lean#L186) · [第 50 条 · 直接负责事项](条文补录801.lean#L1571) · [第 51 条 · 义务](行为规范010.lean#L190) · [第 52 条 · 义务](行为规范010.lean#L194) · [第 53 条 · 义务](行为规范010.lean#L198) · [第 54 条 · 规定要求核对](条文补录1401.lean#L1716) · [第 55 条 · 分句条件禁止](条文补录603.lean#L417) · [第 56 条 · 鼓励事项](条文补录1502.lean#L1440) · [第 57 条 · 规定要求核对](条文补录1401.lean#L1729) · [第 58 条 · 适用语境与禁止行为](条文补录13801.lean#L1031) · [第 59 条 · 前件合读与履行义务](条文补录15303.lean#L713) · [第 60 条 · 义务](行为规范010.lean#L202) · [第 61 条 · 义务](行为规范010.lean#L206) · [第 62 条 · 建立与健全事项](条文补录1601.lean#L1598) · [第 63 条 · 义务](行为规范010.lean#L210) · [第 64 条 · 义务](行为规范010.lean#L214) · [第 65 条 · 依指定依据办理](条文补录1202.lean#L1274) · [第 67 条 · 义务](行为规范010.lean#L218) · [第 68 条 · 义务](行为规范010.lean#L222) · [第 69 条 · 法律行政法规转致](条文补录1002.lean#L988) · [第 70 条 · 罚款区间](条文补录004.lean#L501) · [第 71 条 · 罚款区间](数值规则.lean#L2026) · [第 72 条 · 罚款区间](条文补录004.lean#L515) · [第 73 条 · 刑事责任分支](条文补录1002.lean#L1001) · [第 74 条 · 施行日](条文补录004.lean#L528) |
| [江苏省邮政条例](原文/江苏省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1916) · [第 2 条 · 地域和事项](条文补录303.lean#L539) · [第 3 条 · 各级职责](条文补录702.lean#L1496) · [第 4 条 · 定义的属类与限定语核对](条文补录7301.lean#L281) · [第 5 条 · 职责分工事项](条文补录801.lean#L1586) · [第 6 条 · 原则适用核对](条文补录3801.lean#L502) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L948) · [第 8 条 · 首项明确行为的履行义务](条文补录18401.lean#L657) · [第 9 条 · 义务](行为规范010.lean#L229) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L1118) · [第 11 条 · 直接禁止行为](条文补录1302.lean#L13) · [第 12 条 · 政策表述与事项](条文补录1902.lean#L671) · [第 13 条 · 办理管理主体](条文补录2201.lean#L792) · [第 14 条 · 义务](行为规范010.lean#L233) · [第 15 条 · 条件下的义务与禁止](条文补录603.lean#L430) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L1580) · [第 17 条 · 条件义务](条文补录403.lean#L821) · [第 18 条 · 义务](行为规范010.lean#L237) · [第 19 条 · 期限余量](数值规则.lean#L2039) · [第 20 条 · 任一情形](条文补录004.lean#L541) · [第 21 条 · 条件义务](条文补录403.lean#L834) · [第 22 条 · 条件义务](条文补录403.lean#L847) · [23](江苏省邮政条例.lean#L11) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L1587) · [第 25 条 · 日数余量](条文补录004.lean#L559) · [第 26 条 · 禁止行为](条文补录004.lean#L574) · [第 27 条 · 分句条件义务](条文补录603.lean#L443) · [28](江苏省邮政条例.lean#L28) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L961) · [第 30 条 · 禁止行为](条文补录004.lean#L598) · [第 31 条 · 禁止行为](条文补录004.lean#L615) · [第 32 条 · 提前量](条文补录102.lean#L400) · [第 33 条 · 条件义务](条文补录403.lean#L860) · [第 34 条 · 规定要求核对](条文补录1401.lean#L1742) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L1132) · [第 36 条 · 鼓励事项](条文补录1502.lean#L1454) · [第 37 条 · 明示途径核对](条文补录2701.lean#L974) · [第 38 条 · 条件下的两项义务](条文补录603.lean#L456) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L1195) · [第 40 条 · 政策表述与事项](条文补录1902.lean#L685) · [第 42 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L82) · [第 43 条 · 并列主体禁令核对](条文补录5401.lean#L53) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L1611) · [第 45 条 · 同案两步履行核对](条文补录6001.lean#L760) · [第 46 条 · 首项明确行为的履行义务](条文补录18401.lean#L674) · [第 47 条 · 阶段义务](条文补录501.lean#L1393) · [第 48 条 · 前件合读与选择办理](条文补录15303.lean#L731) · [第 49 条 · 并列义务](条文补录403.lean#L873) · [第 50 条 · 义务](行为规范010.lean#L241) · [第 51 条 · 义务](行为规范010.lean#L245) · [第 52 条 · 前件合读与履行义务](条文补录15303.lean#L749) · [第 53 条 · 限期指令核对](条文补录2601.lean#L432) · [第 54 条 · 罚款区间](条文补录004.lean#L633) · [第 55 条 · 罚款区间](条文补录004.lean#L646) · [第 56 条 · 罚款区间](条文补录004.lean#L659) · [第 57 条 · 罚款区间](条文补录004.lean#L674) · [第 58 条 · 刑事责任分支](条文补录1002.lean#L1014) · [第 59 条 · 罚款区间](条文补录004.lean#L687) · [第 60 条 · 罚款区间](条文补录004.lean#L700) · [第 61 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L695) · [第 62 条 · 罚款区间](条文补录004.lean#L713) · [第 63 条 · 罚款区间](条文补录004.lean#L726) · [第 64 条 · 刑事责任分支](条文补录1002.lean#L1027) · [第 65 条 · 施行日](条文补录14203.lean#L910) |
| [江苏省野生动物保护条例](原文/江苏省野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b) | 39 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L63) · [第 2 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L62) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L555) · [第 6 条 · 县级以上职责](条文补录702.lean#L1509) · [7](江苏省野生动物保护条例.lean#L11) · [8](江苏省野生动物保护条例.lean#L36) · [第 9 条 · 并列两项任务](条文补录1101.lean#L1820) · [第 10 条 · 义务](行为规范010.lean#L252) · [第 11 条 · 义务](行为规范010.lean#L256) · [第 12 条 · 前件合读与选择办理](条文补录15303.lean#L767) · [第 13 条 · 义务](行为规范010.lean#L260) · [第 14 条 · 普遍禁止](条文补录702.lean#L1522) · [第 15 条 · 组织实施主体](条文补录2201.lean#L805) · [第 16 条 · 及时办理](条文补录1202.lean#L1287) · [第 17 条 · 条件义务](条文补录403.lean#L886) · [第 18 条 · 义务](行为规范010.lean#L264) · [第 19 条 · 义务](行为规范010.lean#L268) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L1602) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L1211) · [第 22 条 · 列举情形之一](条文补录303.lean#L555) · [第 23 条 · 前件合读与履行义务](条文补录15303.lean#L785) · [第 24 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L79) · [第 25 条 · 可选行为记录](条文补录9901.lean#L867) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L1146) · [第 27 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L130) · [第 28 条 · 单独分句中的禁止行为](条文补录16401.lean#L749) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L1624) · [第 30 条 · 首项核对明列禁止](条文补录17501.lean#L411) · [第 31 条 · 明示依据与义务适用事项](条文补录25501.lean#L105) · [第 32 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L96) · [第 34 条 · 处罚转致核对](条文补录3301.lean#L320) · [第 35 条 · 罚款区间](数值规则.lean#L2054) · [第 36 条 · 罚款区间](条文补录004.lean#L739) · [第 37 条 · 倍数罚款](条文补录102.lean#L412) · [第 38 条 · 刑事责任分支](条文补录1002.lean#L1040) · [第 39 条 · 施行日](条文补录14401.lean#L227) |
| [江苏省铁路安全管理条例](原文/江苏省铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1931) · [第 2 条 · 地域和事项](条文补录303.lean#L579) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L63) · [第 4 条 · 职责分工事项](条文补录801.lean#L1601) · [第 5 条 · 义务](行为规范010.lean#L275) · [第 6 条 · 职责分工事项](条文补录801.lean#L1616) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L1596) · [第 8 条 · 加强工作](条文补录1701.lean#L935) · [第 9 条 · 职责分工事项](条文补录801.lean#L1631) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L357) · [第 11 条 · 分句条件义务](条文补录603.lean#L469) · [第 12 条 · 规划方案核对](条文补录1401.lean#L1755) · [13](江苏省铁路安全管理条例.lean#L11) · [第 14 条 · 义务](行为规范010.lean#L279) · [第 15 条 · 义务](行为规范010.lean#L283) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L1160) · [第 17 条 · 分句条件义务](条文补录603.lean#L482) · [第 18 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L113) · [第 19 条 · 依指定依据办理](条文补录1202.lean#L1300) · [第 20 条 · 依指定依据办理](条文补录1202.lean#L1313) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L731) · [第 22 条 · 普遍禁止](条文补录702.lean#L1535) · [第 23 条 · 条件下的两项义务](条文补录603.lean#L495) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L1174) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L1612) · [第 26 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L130) · [第 27 条 · 明示义务主体与共同条件](条文补录27201.lean#L282) · [第 28 条 · 义务](行为规范010.lean#L287) · [第 29 条 · 普遍禁止](条文补录702.lean#L1548) · [第 30 条 · 条件下的两项义务](条文补录603.lean#L508) · [第 31 条 · 分句条件义务](条文补录603.lean#L521) · [第 32 条 · 义务](行为规范010.lean#L291) · [第 33 条 · 条件义务](条文补录403.lean#L899) · [第 34 条 · 义务](行为规范010.lean#L295) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L1002) · [第 36 条 · 义务](行为规范010.lean#L299) · [第 37 条 · 义务](行为规范010.lean#L303) · [第 38 条 · 指定主体实际经办的核对](条文补录13901.lean#L741) · [第 39 条 · 前件合读与履行义务](条文补录15303.lean#L803) · [第 40 条 · 义务](行为规范010.lean#L307) · [第 41 条 · 明示依据与义务适用事项](条文补录25501.lean#L121) · [第 42 条 · 义务](行为规范010.lean#L311) · [第 44 条 · 并列三项任务](条文补录1102.lean#L13) · [第 45 条 · 两项义务分句核对](条文补录4901.lean#L301) · [第 46 条 · 规定要求核对](条文补录1401.lean#L1768) · [第 47 条 · 禁止行为](条文补录004.lean#L752) · [第 48 条 · 条件义务](条文补录403.lean#L912) · [第 49 条 · 义务](行为规范010.lean#L315) · [第 50 条 · 单类引用要求核对](条文补录5201.lean#L1617) · [第 51 条 · 加强工作](条文补录1701.lean#L948) · [第 52 条 · 首项明确行为的履行义务](条文补录18401.lean#L691) · [第 53 条 · 义务](行为规范010.lean#L319) · [54](江苏省铁路安全管理条例.lean#L33) · [第 55 条 · 义务](行为规范010.lean#L323) · [第 56 条 · 义务](行为规范010.lean#L327) · [第 57 条 · 法律行政法规转致](条文补录1002.lean#L1053) · [第 58 条 · 罚款区间](条文补录004.lean#L769) · [第 59 条 · 罚款区间](条文补录004.lean#L782) · [第 60 条 · 罚款区间](条文补录004.lean#L795) · [第 61 条 · 罚款区间](数值规则.lean#L2067) · [第 62 条 · 刑事责任分支](条文补录1002.lean#L1066) · [第 63 条 · 参照执行与事项核对](条文补录8501.lean#L515) · [第 64 条 · 施行日](条文补录14203.lean#L924) |
| [江苏省长江水污染防治条例](原文/江苏省长江水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1946) · [第 2 条 · 地域和事项](条文补录303.lean#L595) · [第 3 条 · 义务](行为规范002.lean#L941) · [第 4 条 · 职责分工事项](条文补录801.lean#L1646) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1637) · [第 6 条 · 义务](行为规范002.lean#L945) · [第 7 条 · 义务](行为规范002.lean#L949) · [第 8 条 · 周期办理](条文补录1202.lean#L1326) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L372) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L1095) · [第 11 条 · 条件义务](条文补录403.lean#L925) · [第 12 条 · 会同分工核对](条文补录4401.lean#L236) · [第 13 条 · 义务](行为规范002.lean#L953) · [第 14 条 · 义务](行为规范002.lean#L957) · [第 15 条 · 义务](行为规范002.lean#L961) · [第 16 条 · 分工和事项分别核对](条文补录6801.lean#L340) · [第 17 条 · 义务](行为规范002.lean#L965) · [第 18 条 · 义务](行为规范002.lean#L969) · [第 19 条 · 组织实施主体](条文补录2201.lean#L818) · [20](江苏省长江水污染防治条例.lean#L11) · [第 21 条 · 主体许可行为](条文补录902.lean#L649) · [第 22 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L400) · [第 23 条 · 明示途径核对](条文补录2701.lean#L987) · [第 24 条 · 义务](行为规范002.lean#L973) · [25](江苏省长江水污染防治条例.lean#L27) · [第 26 条 · 直接禁止行为](条文补录1302.lean#L26) · [第 27 条 · 义务](行为规范002.lean#L977) · [第 28 条 · 义务](行为规范002.lean#L981) · [第 29 条 · 义务](行为规范002.lean#L985) · [第 30 条 · 义务](行为规范002.lean#L989) · [第 31 条 · 规定要求核对](条文补录1401.lean#L1781) · [第 32 条 · 前件合读与履行义务](条文补录15303.lean#L821) · [第 33 条 · 直接禁止行为](条文补录14830.lean#L13) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L1227) · [第 35 条 · 义务](行为规范002.lean#L993) · [第 36 条 · 义务](行为规范002.lean#L997) · [第 37 条 · 加强工作](条文补录1701.lean#L961) · [第 38 条 · 义务](行为规范002.lean#L1001) · [第 39 条 · 条件义务](条文补录403.lean#L938) · [第 40 条 · 直接负责事项](条文补录801.lean#L1661) · [第 41 条 · 义务](行为规范002.lean#L1005) · [第 42 条 · 法律法规转致](条文补录1002.lean#L1079) · [第 43 条 · 刑事责任分支](条文补录1002.lean#L1092) · [第 44 条 · 同版术语与属类核对](条文补录10801.lean#L114) · [第 45 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L25) · [第 46 条 · 施行日](条文补录14203.lean#L938) |
| [江苏省长江船舶污染防治条例](原文/江苏省长江船舶污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1961) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L516) · [第 3 条 · 原则适用核对](条文补录3801.lean#L530) · [第 4 条 · 义务](行为规范010.lean#L334) · [第 5 条 · 职责分工事项](条文补录801.lean#L1676) · [第 6 条 · 义务](行为规范010.lean#L338) · [第 7 条 · 主体权利行使](条文补录902.lean#L662) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L1243) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L1259) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L775) · [第 11 条 · 数量下限](条文补录102.lean#L426) · [12](江苏省长江船舶污染防治条例.lean#L11) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L1650) · [第 14 条 · 义务](行为规范010.lean#L342) · [第 15 条 · 加强工作](条文补录1701.lean#L974) · [第 16 条 · 义务](行为规范010.lean#L346) · [第 17 条 · 直接禁止行为](条文补录1302.lean#L39) · [第 18 条 · 政策表述与事项](条文补录1902.lean#L699) · [第 19 条 · 义务](行为规范010.lean#L350) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L1188) · [第 21 条 · 直接禁止行为](条文补录1302.lean#L52) · [第 22 条 · 前件合读与履行义务](条文补录15303.lean#L839) · [第 23 条 · 义务分支的明文例外](条文补录11501.lean#L48) · [第 24 条 · 条件义务](条文补录403.lean#L951) · [第 25 条 · 阶段禁止](条文补录501.lean#L1406) · [第 26 条 · 直接禁止行为](条文补录1302.lean#L65) · [第 27 条 · 鼓励事项](条文补录1502.lean#L1468) · [第 28 条 · 直接禁止行为](条文补录1302.lean#L78) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L1048) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L1000) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L1275) · [第 32 条 · 条件义务](条文补录403.lean#L964) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L1632) · [第 34 条 · 义务事项明示除外核对](条文补录8601.lean#L227) · [第 35 条 · 直接禁止行为](条文补录1302.lean#L91) · [第 36 条 · 规定要求核对](条文补录1401.lean#L1794) · [第 37 条 · 前件合读与履行义务](条文补录15303.lean#L857) · [第 38 条 · 前件合读与履行义务](条文补录15303.lean#L875) · [第 39 条 · 义务](行为规范010.lean#L354) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L1692) · [第 41 条 · 条件义务](条文补录403.lean#L977) · [第 42 条 · 义务](行为规范010.lean#L358) · [第 43 条 · 条件义务](条文补录403.lean#L990) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L1291) · [第 45 条 · 义务](行为规范010.lean#L362) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L870) · [第 47 条 · 立即办理](条文补录1202.lean#L1339) · [第 48 条 · 条件义务](条文补录403.lean#L1003) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L636) · [第 50 条 · 单类引用要求核对](条文补录5201.lean#L1647) · [第 51 条 · 主语或事项与履行记录](条文补录10701.lean#L1113) · [第 52 条 · 与字限定与同案行为核对](条文补录8101.lean#L446) · [第 53 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1247) · [第 54 条 · 建立或设立事项](条文补录1601.lean#L1663) · [第 55 条 · 法律行政法规转致](条文补录1002.lean#L1105) · [第 56 条 · 罚款区间](条文补录004.lean#L808) · [第 57 条 · 罚款区间](条文补录004.lean#L822) · [第 58 条 · 罚款区间](条文补录004.lean#L835) · [第 59 条 · 罚款区间](数值规则.lean#L2080) · [第 60 条 · 罚款区间](条文补录004.lean#L848) · [第 61 条 · 任一情形](条文补录004.lean#L861) · [第 62 条 · 罚款区间](条文补录004.lean#L877) · [第 63 条 · 罚款区间](条文补录004.lean#L891) · [第 64 条 · 罚款区间](条文补录004.lean#L904) · [第 65 条 · 罚款区间](条文补录004.lean#L917) · [66](江苏省长江船舶污染防治条例.lean#L34) · [第 67 条 · 刑事责任分支](条文补录1002.lean#L1118) · [第 68 条 · 首项核对列明范围](条文补录17501.lean#L432) · [第 69 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L219) · [第 70 条 · 施行日](条文补录14203.lean#L952) |
| [江苏省防洪条例](原文/江苏省防洪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934) | 46 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L80) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L529) · [第 3 条 · 义务](行为规范010.lean#L369) · [第 4 条 · 明示办理依据和办理记录](条文补录10901.lean#L590) · [第 5 条 · 办理管理主体](条文补录2201.lean#L831) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L746) · [第 7 条 · 决定审批主体](条文补录2201.lean#L844) · [第 8 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L111) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L1676) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L300) · [第 11 条 · 制定编制主体](条文补录2201.lean#L857) · [第 12 条 · 可选行为记录](条文补录9901.lean#L886) · [第 13 条 · 明示并列义务同案核对](条文补录8801.lean#L27) · [第 14 条 · 规划方案核对](条文补录1401.lean#L1807) · [第 15 条 · 分句条件义务](条文补录603.lean#L534) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L1712) · [17](江苏省防洪条例.lean#L11) · [第 18 条 · 前件与履行记录](条文补录10701.lean#L1131) · [第 19 条 · 并列禁止记录核对](条文补录10101.lean#L372) · [第 20 条 · 依指定依据办理](条文补录1202.lean#L1352) · [第 21 条 · 阶段义务](条文补录501.lean#L1419) · [第 22 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L497) · [第 23 条 · 义务](行为规范010.lean#L373) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L572) · [第 25 条 · 义务](行为规范010.lean#L377) · [第 26 条 · 列举前两项归类核对](条文补录6101.lean#L589) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L883) · [第 28 条 · 阶段义务](条文补录501.lean#L1432) · [第 29 条 · 阶段义务](条文补录501.lean#L1445) · [第 30 条 · 事项发生阶段核对](条文补录7001.lean#L356) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L790) · [第 32 条 · 多项原则分项复核](条文补录5901.lean#L731) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L1307) · [第 34 条 · 义务](行为规范010.lean#L381) · [第 35 条 · 加强工作](条文补录1701.lean#L987) · [36](江苏省防洪条例.lean#L28) · [第 37 条 · 在字限定与同案行为核对](条文补录8101.lean#L461) · [第 38 条 · 县级以上职责](条文补录702.lean#L1561) · [第 39 条 · 责令事项及前提核对](条文补录13701.lean#L839) · [第 40 条 · 罚款区间](数值规则.lean#L2093) · [第 41 条 · 同版引条前件](条文补录10201.lean#L174) · [第 42 条 · 刑事责任分支](条文补录1002.lean#L1131) · [第 43 条 · 条件许可行为](条文补录902.lean#L675) · [第 44 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L74) · [第 45 条 · 单独分句中的履行义务](条文补录16401.lean#L767) · [第 46 条 · 施行日](条文补录14203.lean#L966) |
| [江苏省防震减灾条例](原文/江苏省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1) | 56 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L97) · [第 2 条 · 地域和事项](条文补录303.lean#L611) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L86) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1689) · [第 5 条 · 义务](行为规范010.lean#L388) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L355) · [第 7 条 · 义务](行为规范010.lean#L392) · [第 8 条 · 鼓励与支持事项](条文补录1502.lean#L1482) · [第 9 条 · 义务](行为规范010.lean#L396) · [第 10 条 · 义务](行为规范010.lean#L400) · [第 11 条 · 依指定依据办理](条文补录1202.lean#L1365) · [第 12 条 · 义务](行为规范010.lean#L404) · [13](江苏省防震减灾条例.lean#L11) · [第 14 条 · 依指定依据办理](条文补录1202.lean#L1378) · [第 15 条 · 可选办理方式](条文补录3101.lean#L1356) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L306) · [17](江苏省防震减灾条例.lean#L35) · [第 18 条 · 普遍禁止](条文补录702.lean#L1574) · [第 19 条 · 组织职责核对](条文补录2801.lean#L1196) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L896) · [第 21 条 · 依规办理核对](条文补录3801.lean#L544) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L1149) · [第 23 条 · 分工和事项分别核对](条文补录6801.lean#L370) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L1628) · [第 25 条 · 并列义务](条文补录403.lean#L1016) · [第 26 条 · 义务](行为规范010.lean#L408) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L1167) · [第 28 条 · 条件下的两项禁止](条文补录603.lean#L547) · [第 29 条 · 义务](行为规范010.lean#L412) · [第 30 条 · 前件合读与履行义务](条文补录15303.lean#L893) · [第 31 条 · 义务](行为规范010.lean#L416) · [第 32 条 · 鼓励事项](条文补录1502.lean#L1496) · [第 33 条 · 义务](行为规范010.lean#L420) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L1702) · [第 35 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L393) · [第 36 条 · 逐年办理](条文补录1202.lean#L1391) · [第 37 条 · 义务](行为规范010.lean#L424) · [第 38 条 · 多项原则分项复核](条文补录5901.lean#L746) · [第 39 条 · 直接负责事项](条文补录801.lean#L1691) · [第 40 条 · 前件合读与履行义务](条文补录15303.lean#L911) · [第 41 条 · 义务](行为规范010.lean#L428) · [第 42 条 · 义务](行为规范010.lean#L432) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L909) · [第 44 条 · 义务](行为规范010.lean#L436) · [第 45 条 · 加强工作](条文补录1701.lean#L1000) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L922) · [第 47 条 · 义务](行为规范010.lean#L440) · [第 48 条 · 县级以上职责](条文补录702.lean#L1587) · [第 49 条 · 县级以上职责](条文补录702.lean#L1600) · [第 50 条 · 义务](行为规范010.lean#L444) · [第 51 条 · 任一情形](条文补录004.lean#L930) · [第 52 条 · 罚款区间](条文补录004.lean#L947) · [第 53 条 · 罚款区间](数值规则.lean#L2106) · [第 54 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L713) · [第 55 条 · 责令事项及前提核对](条文补录13701.lean#L857) · [第 56 条 · 施行日](条文补录14203.lean#L980) |
| [江苏省院前医疗急救条例](原文/江苏省院前医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634) | 18 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L281) · [第 2 条 · 地域和事项](条文补录303.lean#L627) · [第 3 条 · 县级以上职责](条文补录702.lean#L1613) · [第 4 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L147) · [第 5 条 · 义务](行为规范002.lean#L1012) · [第 6 条 · 普遍禁止](条文补录702.lean#L1626) · [第 7 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L742) · [第 8 条 · 数量下限](条文补录102.lean#L438) · [9](江苏省院前医疗急救条例.lean#L11) · [第 10 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L164) · [第 11 条 · 前件合读与履行义务](条文补录15303.lean#L929) · [第 12 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L645) · [13](江苏省院前医疗急救条例.lean#L28) · [第 14 条 · 政策表述与事项](条文补录1902.lean#L713) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L663) · [第 16 条 · 履职行为处分核对](条文补录3401.lean#L334) · [第 17 条 · 刑事责任分支](条文补录1002.lean#L1144) · [第 18 条 · 施行日](条文补录14401.lean#L241) |
| [江苏省集体协商条例](原文/江苏省集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf) | 59 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L534) · [第 2 条 · 地域和事项](条文补录303.lean#L644) · [第 3 条 · 义务](行为规范010.lean#L451) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L1323) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L1185) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L1715) · [第 7 条 · 义务](行为规范010.lean#L455) · [第 8 条 · 同一义务下的连续要求记录](条文补录13301.lean#L113) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L660) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L649) · [第 11 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L387) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L692) · [第 13 条 · 任一情形](条文补录004.lean#L961) · [第 14 条 · 条件许可行为](条文补录902.lean#L688) · [第 15 条 · 日数余量](条文补录004.lean#L979) · [第 16 条 · 数量上限](条文补录102.lean#L452) · [第 17 条 · 签署事项核对](条文补录3001.lean#L259) · [第 18 条 · 日数余量](条文补录004.lean#L995) · [第 19 条 · 日数余量](条文补录004.lean#L1010) · [第 20 条 · 主体许可行为](条文补录902.lean#L701) · [第 21 条 · 条件义务](条文补录403.lean#L1029) · [第 22 条 · 义务与禁止](条文补录603.lean#L560) · [第 23 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L1185) · [第 24 条 · 日数余量](条文补录004.lean#L1023) · [第 25 条 · 直接禁止行为](条文补录1302.lean#L104) · [第 26 条 · 过半数](条文补录102.lean#L464) · [27](江苏省集体协商条例.lean#L11) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L662) · [第 29 条 · 分项义务](条文补录303.lean#L660) · [30](江苏省集体协商条例.lean#L29) · [第 31 条 · 两条可选路径核对](条文补录5301.lean#L151) · [第 32 条 · 列举情形之一](条文补录303.lean#L682) · [第 33 条 · 同版术语与属类核对](条文补录10801.lean#L131) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L1644) · [第 35 条 · 日数余量](条文补录004.lean#L1038) · [第 36 条 · 期限余量](数值规则.lean#L2119) · [第 37 条 · 日数余量](条文补录004.lean#L1052) · [第 38 条 · 条件许可行为](条文补录902.lean#L714) · [第 39 条 · 按明文援引核对办理](条文补录9401.lean#L677) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L675) · [第 41 条 · 组织实施主体](条文补录2201.lean#L870) · [第 42 条 · 按项核对可选方式](条文补录9301.lean#L709) · [第 43 条 · 并列行为核对](条文补录2301.lean#L572) · [第 44 条 · 日数余量](条文补录004.lean#L1072) · [第 45 条 · 首项明确行为的选择办理](条文补录18401.lean#L708) · [第 46 条 · 义务](行为规范010.lean#L459) · [第 47 条 · 选项和义务分句分别核对](条文补录10301.lean#L252) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L1728) · [第 49 条 · 周期办理](条文补录1202.lean#L1404) · [第 50 条 · 可选议事与提交程序](条文补录3101.lean#L1370) · [第 51 条 · 日数余量](条文补录004.lean#L1086) · [第 52 条 · 前件合读与履行义务](条文补录15303.lean#L947) · [第 53 条 · 条件许可行为](条文补录902.lean#L727) · [第 54 条 · 刑事责任分支](条文补录1002.lean#L1157) · [第 55 条 · 罚款区间](条文补录004.lean#L1100) · [第 56 条 · 刑事责任分支](条文补录1002.lean#L1170) · [第 57 条 · 刑事责任分支](条文补录1002.lean#L1183) · [第 58 条 · 可选事项正反记录核对](条文补录9701.lean#L1732) · [第 59 条 · 施行日](条文补录14203.lean#L994) |
| [江苏省非物质文化遗产保护条例](原文/江苏省非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1976) · [第 2 条 · 地域和事项](条文补录303.lean#L703) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L300) · [第 4 条 · 明示工作方针与并列要求](条文补录25101.lean#L46) · [第 5 条 · 义务](行为规范010.lean#L466) · [第 6 条 · 直接负责事项](条文补录801.lean#L1706) · [第 7 条 · 鼓励与支持事项](条文补录1502.lean#L1510) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L402) · [第 9 条 · 所据情况和办理记录](条文补录14805.lean#L29) · [第 10 条 · 期限余量](数值规则.lean#L2132) · [第 11 条 · 条件义务](条文补录403.lean#L1042) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L1660) · [第 13 条 · 及时办理](条文补录1202.lean#L1417) · [14](江苏省非物质文化遗产保护条例.lean#L11) · [第 15 条 · 义务](行为规范010.lean#L470) · [第 16 条 · 主体许可行为](条文补录902.lean#L740) · [第 17 条 · 分项义务](条文补录303.lean#L719) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L678) · [第 19 条 · 义务](行为规范010.lean#L474) · [第 20 条 · 日数余量](条文补录004.lean#L1121) · [第 21 条 · 登记备案要求](条文补录2401.lean#L297) · [第 22 条 · 机构身份与可选事项记录](条文补录13401.lean#L244) · [第 23 条 · 所据情况和办理记录](条文补录10901.lean#L607) · [第 24 条 · 报请议决环节与受文机关](条文补录29201.lean#L242) · [25](江苏省非物质文化遗产保护条例.lean#L35) · [第 26 条 · 全部条件](条文补录004.lean#L1135) · [第 27 条 · 分项义务](条文补录303.lean#L738) · [第 28 条 · 逐项权利核对](条文补录4301.lean#L620) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1202) · [第 30 条 · 逐项权利核对](条文补录4301.lean#L636) · [第 31 条 · 清单义务适用](条文补录2001.lean#L363) · [第 32 条 · 义务](行为规范010.lean#L478) · [第 33 条 · 决定审批主体](条文补录2201.lean#L883) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1219) · [第 35 条 · 义务和选项分句分别核对](条文补录10301.lean#L268) · [第 36 条 · 义务](行为规范010.lean#L482) · [第 37 条 · 鼓励与支持事项](条文补录1502.lean#L1524) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L727) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L1676) · [第 40 条 · 鼓励与支持事项](条文补录1502.lean#L1538) · [第 41 条 · 普遍禁止](条文补录702.lean#L1639) · [第 42 条 · 两类引用要求核对](条文补录5201.lean#L1662) · [第 43 条 · 依指定依据办理](条文补录1202.lean#L1430) · [第 45 条 · 义务](行为规范010.lean#L486) · [第 46 条 · 义务](行为规范010.lean#L490) · [第 47 条 · 县级以上职责](条文补录702.lean#L1652) · [第 48 条 · 义务](行为规范010.lean#L494) · [第 49 条 · 两类引用要求核对](条文补录5201.lean#L1677) · [第 50 条 · 政策表述与事项](条文补录1902.lean#L741) · [第 51 条 · 条件义务](条文补录403.lean#L1055) · [第 52 条 · 县级以上职责](条文补录702.lean#L1665) · [第 53 条 · 义务](行为规范010.lean#L498) · [第 54 条 · 分句条件义务](条文补录603.lean#L573) · [第 55 条 · 罚款区间](条文补录004.lean#L1151) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L1018) · [第 57 条 · 罚款区间](条文补录004.lean#L1164) · [第 58 条 · 列举行为行政处分核对](条文补录3401.lean#L348) · [第 59 条 · 施行日](条文补录14203.lean#L1008) |
| [江苏省非税收入管理条例](原文/江苏省非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1991) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L237) · [第 3 条 · 公告发布主体](条文补录2201.lean#L896) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1820) · [第 5 条 · 义务](行为规范010.lean#L505) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L761) · [第 7 条 · 并列原则核对](条文补录1402.lean#L13) · [8](江苏省非税收入管理条例.lean#L11) · [第 9 条 · 分句条件禁止](条文补录603.lean#L586) · [第 10 条 · 义务与禁止](条文补录603.lean#L599) · [第 11 条 · 分项义务](条文补录303.lean#L757) · [12](江苏省非税收入管理条例.lean#L30) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L1752) · [第 14 条 · 义务](行为规范010.lean#L509) · [第 15 条 · 义务](行为规范010.lean#L513) · [第 16 条 · 义务](行为规范010.lean#L517) · [第 17 条 · 及时办理](条文补录1202.lean#L1443) · [第 18 条 · 批准或同意等前提](条文补录501.lean#L1458) · [第 19 条 · 直接禁止行为](条文补录1302.lean#L117) · [第 20 条 · 义务](行为规范010.lean#L521) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L1065) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L1082) · [第 23 条 · 擅自行为限制](条文补录1302.lean#L130) · [第 24 条 · 直接禁止行为](条文补录1302.lean#L143) · [第 25 条 · 列举情形之一](条文补录303.lean#L777) · [第 26 条 · 单项禁止记录核对](条文补录10101.lean#L392) · [第 27 条 · 同案履行及禁止核对](条文补录6001.lean#L805) · [第 28 条 · 义务](行为规范010.lean#L525) · [第 29 条 · 义务](行为规范010.lean#L529) · [第 30 条 · 义务](行为规范010.lean#L533) · [第 31 条 · 义务](行为规范010.lean#L537) · [第 32 条 · 义务](行为规范010.lean#L541) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L1741) · [第 34 条 · 主体权利行使](条文补录902.lean#L753) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L529) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L1034) · [第 37 条 · 任一情形](条文补录004.lean#L1177) · [第 38 条 · 列举行为处分核对](条文补录3401.lean#L362) · [第 39 条 · 施行日](条文补录14203.lean#L1022) |
| [江苏省预防化解矛盾纠纷条例](原文/江苏省预防化解矛盾纠纷条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L2006) · [第 2 条 · 地域和事项](条文补录303.lean#L798) · [第 3 条 · 前件合读与履行义务](条文补录15303.lean#L965) · [第 4 条 · 分项义务](条文补录303.lean#L814) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L1754) · [第 6 条 · 义务](行为规范010.lean#L548) · [第 7 条 · 职责分工事项](条文补录801.lean#L1721) · [第 8 条 · 义务](行为规范010.lean#L552) · [第 9 条 · 并列四项任务](条文补录1102.lean#L26) · [第 10 条 · 并列两项任务](条文补录1102.lean#L39) · [11](江苏省预防化解矛盾纠纷条例.lean#L11) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L1203) · [第 13 条 · 义务](行为规范010.lean#L556) · [第 14 条 · 义务](行为规范010.lean#L560) · [第 15 条 · 义务](行为规范010.lean#L564) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L696) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L611) · [第 18 条 · 前件合读与履行义务](条文补录15303.lean#L983) · [第 19 条 · 义务](行为规范010.lean#L568) · [第 20 条 · 义务](行为规范010.lean#L572) · [第 21 条 · 义务](行为规范010.lean#L576) · [第 22 条 · 清单许可适用](条文补录2001.lean#L377) · [第 23 条 · 两项措施逐项核对](条文补录10401.lean#L1456) · [第 24 条 · 义务](行为规范010.lean#L580) · [第 25 条 · 义务](行为规范010.lean#L584) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L755) · [第 27 条 · 政策表述与事项](条文补录1902.lean#L769) · [第 28 条 · 主体许可行为](条文补录902.lean#L766) · [第 29 条 · 条件义务](条文补录403.lean#L1068) · [第 30 条 · 分句条件义务](条文补录603.lean#L612) · [第 31 条 · 条件许可行为](条文补录902.lean#L779) · [第 32 条 · 鼓励事项](条文补录1502.lean#L1552) · [33](江苏省预防化解矛盾纠纷条例.lean#L26) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L688) · [第 35 条 · 鼓励事项](条文补录1502.lean#L1566) · [第 36 条 · 前件合读与履行义务](条文补录15303.lean#L1001) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L701) · [第 38 条 · 同一义务下的连续要求记录](条文补录13301.lean#L130) · [第 39 条 · 同一义务下的连续要求记录](条文补录13301.lean#L147) · [第 40 条 · 前件合读与履行义务](条文补录15303.lean#L1019) · [第 41 条 · 义务](行为规范010.lean#L588) · [第 42 条 · 适用语境与履行义务](条文补录13801.lean#L1099) · [第 43 条 · 义务](行为规范010.lean#L592) · [第 44 条 · 依指定依据办理](条文补录1202.lean#L1456) · [第 45 条 · 义务](行为规范010.lean#L596) · [第 46 条 · 周期办理](条文补录1202.lean#L1469) · [第 47 条 · 义务](行为规范010.lean#L600) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L543) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L557) · [第 50 条 · 施行日](条文补录004.lean#L1194) |
| [江苏省预防未成年人犯罪条例](原文/江苏省预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d) | 53 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L299) · [第 2 条 · 地域和事项](条文补录303.lean#L835) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L1339) · [第 4 条 · 前件合读与履行义务](条文补录15303.lean#L1037) · [第 5 条 · 分项义务](条文补录303.lean#L851) · [第 6 条 · 协助职责核对](条文补录14205.lean#L13) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L1767) · [第 8 条 · 制度建立和完善分项核对](条文补录7201.lean#L566) · [第 9 条 · 明确转引的办理依据及事项](条文补录21601.lean#L106) · [第 10 条 · 遵照依据核对](条文补录14201.lean#L12) · [第 11 条 · 及时办理](条文补录1202.lean#L1482) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L1780) · [第 13 条 · 义务](行为规范010.lean#L607) · [第 14 条 · 义务](行为规范010.lean#L611) · [第 15 条 · 义务](行为规范010.lean#L615) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L476) · [第 17 条 · 义务](行为规范010.lean#L619) · [第 18 条 · 义务](行为规范010.lean#L623) · [第 19 条 · 首项核对列明范围](条文补录17501.lean#L453) · [第 20 条 · 条件义务](条文补录403.lean#L1081) · [第 21 条 · 前件合读与履行义务](条文补录15303.lean#L1055) · [第 22 条 · 及时办理](条文补录1202.lean#L1495) · [第 23 条 · 首项核对列明范围](条文补录17501.lean#L474) · [第 24 条 · 条件义务](条文补录403.lean#L1094) · [第 25 条 · 条件下的两项义务](条文补录603.lean#L625) · [第 26 条 · 同句分段核对义务与禁止](条文补录14825.lean#L66) · [27](江苏省预防未成年人犯罪条例.lean#L11) · [第 28 条 · 任一情形](条文补录004.lean#L1207) · [第 29 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L759) · [第 30 条 · 单独分句中的履行义务](条文补录16401.lean#L785) · [第 31 条 · 条件义务](条文补录403.lean#L1107) · [第 32 条 · 适用语境与选择办理](条文补录13801.lean#L1116) · [第 33 条 · 年满周岁](条文补录102.lean#L479) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L1133) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L1202) · [36](江苏省预防未成年人犯罪条例.lean#L29) · [第 37 条 · 义务](行为规范010.lean#L627) · [第 38 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L300) · [第 39 条 · 义务](行为规范010.lean#L631) · [第 40 条 · 依法履行事项核对](条文补录5501.lean#L236) · [第 42 条 · 分句条件义务](条文补录603.lean#L638) · [第 43 条 · 鼓励与支持事项](条文补录1502.lean#L1580) · [第 44 条 · 义务](行为规范010.lean#L635) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L714) · [第 46 条 · 并列三项任务](条文补录1102.lean#L52) · [第 47 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L130) · [第 48 条 · 前件合读与履行义务](条文补录15303.lean#L1073) · [第 49 条 · 及时办理](条文补录1202.lean#L1508) · [第 50 条 · 处分对象与直接责任核对](条文补录8701.lean#L155) · [第 51 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L318) · [第 52 条 · 刑事责任分支](条文补录1002.lean#L1196) · [第 53 条 · 施行日](条文补录004.lean#L1224) |
| [江苏省风景名胜区管理条例](原文/江苏省风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L2021) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L148) · [第 3 条 · 地域和事项](条文补录303.lean#L874) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L776) · [第 5 条 · 义务](行为规范010.lean#L642) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L758) · [第 7 条 · 分类列举的正向归入](条文补录21201.lean#L188) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L820) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L1692) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L791) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L1221) · [第 12 条 · 条件下的两项义务](条文补录603.lean#L651) · [第 13 条 · 义务](行为规范010.lean#L646) · [14](江苏省风景名胜区管理条例.lean#L11) · [第 15 条 · 与字限定与同案行为核对](条文补录8101.lean#L491) · [第 16 条 · 规划方案核对](条文补录1402.lean#L26) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L1708) · [第 19 条 · 单项禁止记录核对](条文补录10101.lean#L412) · [第 20 条 · 对应履行行为与禁止行为](条文补录9501.lean#L159) · [第 21 条 · 原列首项的适用要件与按项核对明列禁止](条文补录21901.lean#L33) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L715) · [第 23 条 · 适用语境与禁止行为](条文补录13801.lean#L1150) · [第 24 条 · 前件合读与履行义务](条文补录15303.lean#L1091) · [第 25 条 · 直接禁止行为](条文补录1302.lean#L156) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L1724) · [27](江苏省风景名胜区管理条例.lean#L27) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L1355) · [第 29 条 · 列举条件择一核对](条文补录4201.lean#L571) · [第 30 条 · 罚款区间](条文补录004.lean#L1237) · [第 31 条 · 罚款区间](数值规则.lean#L2146) · [第 32 条 · 任一情形](条文补录004.lean#L1250) · [第 33 条 · 罚款区间](条文补录004.lean#L1266) · [第 34 条 · 施行日](条文补录14203.lean#L1036) |
| [江苏省食品安全条例](原文/江苏省食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8) | 80 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L2036) · [第 2 条 · 前件合读与履行义务](条文补录15303.lean#L1109) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L1239) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L806) · [第 5 条 · 县级以上职责](条文补录702.lean#L1678) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L244) · [第 7 条 · 直接负责事项](条文补录801.lean#L1736) · [第 8 条 · 乡镇和街道职责](条文补录702.lean#L1691) · [第 9 条 · 义务](行为规范010.lean#L653) · [第 10 条 · 义务](行为规范010.lean#L657) · [第 11 条 · 条件义务](条文补录403.lean#L1120) · [第 12 条 · 并列两项任务](条文补录1102.lean#L65) · [第 13 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L417) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L1235) · [第 15 条 · 条件下的两项义务](条文补录603.lean#L664) · [第 16 条 · 义务](行为规范010.lean#L661) · [第 17 条 · 前件和对应事项之事前办理](条文补录19501.lean#L1016) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L1216) · [第 19 条 · 数量下限](条文补录102.lean#L491) · [第 20 条 · 鼓励事项](条文补录1502.lean#L1594) · [第 21 条 · 并列行为核对](条文补录2301.lean#L586) · [22](江苏省食品安全条例.lean#L11) · [第 23 条 · 分项义务](条文补录303.lean#L890) · [第 24 条 · 及时办理](条文补录1202.lean#L1521) · [第 25 条 · 义务](行为规范010.lean#L665) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L1258) · [第 27 条 · 分句条件义务](条文补录603.lean#L677) · [第 28 条 · 义务](行为规范010.lean#L669) · [第 29 条 · 条件下的义务与禁止](条文补录603.lean#L690) · [第 30 条 · 数量下限](条文补录102.lean#L503) · [第 31 条 · 并列两项任务](条文补录1102.lean#L78) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L1167) · [33](江苏省食品安全条例.lean#L27) · [第 34 条 · 义务](行为规范010.lean#L673) · [第 35 条 · 分句条件义务](条文补录603.lean#L703) · [第 36 条 · 数量下限](条文补录102.lean#L519) · [第 37 条 · 分句条件义务](条文补录603.lean#L716) · [第 38 条 · 前件合读与履行义务](条文补录15303.lean#L1127) · [第 39 条 · 对应履行行为与禁止行为](条文补录9501.lean#L180) · [第 40 条 · 条件义务](条文补录403.lean#L1133) · [第 41 条 · 义务](行为规范010.lean#L677) · [第 42 条 · 义务和义务分句分别核对](条文补录10301.lean#L284) · [第 43 条 · 按明文援引核对办理](条文补录9401.lean#L734) · [第 44 条 · 行动合法性核对](条文补录2501.lean#L624) · [第 45 条 · 数量下限](条文补录102.lean#L531) · [第 46 条 · 鼓励事项](条文补录1502.lean#L1608) · [第 47 条 · 分项义务](条文补录303.lean#L912) · [第 48 条 · 分句条件义务](条文补录603.lean#L729) · [第 49 条 · 条件义务](条文补录403.lean#L1146) · [第 50 条 · 义务](行为规范010.lean#L681) · [第 51 条 · 义务](行为规范010.lean#L685) · [第 52 条 · 主语或事项与履行记录](条文补录10701.lean#L1276) · [第 53 条 · 义务](行为规范010.lean#L689) · [第 54 条 · 前件合读与履行义务](条文补录15303.lean#L1145) · [第 55 条 · 同一记录办理事项核对](条文补录6701.lean#L1371) · [第 56 条 · 条件义务](条文补录403.lean#L1159) · [第 57 条 · 条件义务](条文补录403.lean#L1172) · [第 58 条 · 主体许可行为](条文补录902.lean#L792) · [第 59 条 · 分句条件义务](条文补录603.lean#L742) · [第 60 条 · 分工和事项分别核对](条文补录6801.lean#L385) · [第 61 条 · 义务](行为规范010.lean#L693) · [第 62 条 · 义务](行为规范010.lean#L697) · [第 63 条 · 义务](行为规范010.lean#L701) · [第 64 条 · 义务](行为规范010.lean#L705) · [第 65 条 · 义务](行为规范010.lean#L709) · [第 66 条 · 期限余量](数值规则.lean#L2159) · [第 67 条 · 并列行为核对](条文补录2301.lean#L600) · [第 68 条 · 规定要求核对](条文补录1402.lean#L39) · [第 69 条 · 法律法规转致](条文补录1002.lean#L1209) · [第 70 条 · 罚款区间](条文补录004.lean#L1279) · [第 71 条 · 罚款区间](条文补录004.lean#L1297) · [第 72 条 · 罚款区间](条文补录004.lean#L1313) · [第 73 条 · 罚款区间](条文补录004.lean#L1326) · [第 74 条 · 罚款区间](条文补录004.lean#L1340) · [第 75 条 · 罚款区间](条文补录004.lean#L1354) · [第 76 条 · 罚款区间](条文补录004.lean#L1367) · [第 77 条 · 罚款区间](条文补录004.lean#L1380) · [第 78 条 · 刑事责任分支](条文补录1002.lean#L1222) · [第 79 条 · 条内完整释义与用语一致性](条文补录19401.lean#L256) · [第 80 条 · 施行日](条文补录004.lean#L1393) |
| [江苏省食品小作坊和食品摊贩管理条例](原文/江苏省食品小作坊和食品摊贩管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893) | 53 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L552) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L179) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L164) · [第 4 条 · 各级职责](条文补录702.lean#L1704) · [第 5 条 · 职责分工事项](条文补录801.lean#L1751) · [第 6 条 · 村居委员会职责](条文补录702.lean#L1717) · [第 7 条 · 主体权利行使](条文补录902.lean#L805) · [第 8 条 · 鼓励事项](条文补录1502.lean#L1622) · [第 9 条 · 义务](行为规范010.lean#L716) · [第 10 条 · 分项义务](条文补录303.lean#L933) · [第 11 条 · 义务](行为规范010.lean#L720) · [第 12 条 · 分句条件义务](条文补录603.lean#L755) · [第 13 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 14 条 · 义务](行为规范010.lean#L724) · [第 15 条 · 分项义务](条文补录303.lean#L952) · [第 16 条 · 数量下限](条文补录102.lean#L543) · [第 17 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 18 条 · 分句条件义务](条文补录603.lean#L768) · [第 19 条 · 禁止行为](条文补录004.lean#L1406) · [第 20 条 · 条件义务](条文补录403.lean#L1185) · [21](江苏省食品小作坊和食品摊贩管理条例.lean#L11) · [22](江苏省食品小作坊和食品摊贩管理条例.lean#L27) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L727) · [第 24 条 · 乡镇和街道职责](条文补录702.lean#L1730) · [第 25 条 · 乡镇和街道职责](条文补录702.lean#L1743) · [第 26 条 · 并列行为核对](条文补录2301.lean#L614) · [第 27 条 · 分项义务](条文补录303.lean#L976) · [第 28 条 · 禁止行为](条文补录004.lean#L1431) · [第 29 条 · 鼓励事项](条文补录1502.lean#L1636) · [第 30 条 · 义务](行为规范010.lean#L728) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L1236) · [第 32 条 · 义务](行为规范010.lean#L732) · [第 33 条 · 标准规范核对](条文补录1402.lean#L52) · [第 34 条 · 义务](行为规范010.lean#L736) · [第 35 条 · 条件义务](条文补录403.lean#L1198) · [第 36 条 · 义务](行为规范010.lean#L740) · [第 37 条 · 义务](行为规范010.lean#L744) · [第 38 条 · 乡镇和街道职责](条文补录702.lean#L1756) · [第 39 条 · 义务](行为规范010.lean#L748) · [第 40 条 · 县级以上职责](条文补录702.lean#L1769) · [第 41 条 · 罚款区间](条文补录004.lean#L1447) · [第 42 条 · 罚款区间](条文补录004.lean#L1460) · [第 43 条 · 罚款区间](条文补录004.lean#L1473) · [第 44 条 · 罚款区间](条文补录004.lean#L1486) · [第 45 条 · 罚款区间](数值规则.lean#L2174) · [第 46 条 · 罚款区间](条文补录004.lean#L1499) · [第 47 条 · 依法办理主体核对](条文补录5501.lean#L250) · [第 48 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L100) · [第 49 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L776) · [第 50 条 · 前件和对应事项之事实前提](条文补录19501.lean#L1034) · [第 51 条 · 履职行为处分核对](条文补录3401.lean#L376) · [第 52 条 · 刑事责任分支](条文补录1002.lean#L1235) · [第 53 条 · 施行日](条文补录14203.lean#L1053) |
| [江苏省高速公路条例](原文/江苏省高速公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L2051) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L558) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L191) · [第 4 条 · 职责分工事项](条文补录801.lean#L1766) · [第 5 条 · 指定事项与负责主体](条文补录19601.lean#L73) · [第 7 条 · 明示主体的整句履行义务](条文补录14901.lean#L487) · [第 8 条 · 义务](行为规范010.lean#L755) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L1692) · [第 10 条 · 依指定依据办理](条文补录1202.lean#L1534) · [第 11 条 · 分句条件义务](条文补录603.lean#L781) · [12](江苏省高速公路条例.lean#L11) · [第 13 条 · 义务](行为规范010.lean#L759) · [第 14 条 · 分句条件义务](条文补录603.lean#L794) · [第 15 条 · 分句条件义务](条文补录603.lean#L807) · [第 16 条 · 义务](行为规范010.lean#L763) · [第 17 条 · 条件义务](条文补录403.lean#L1211) · [第 18 条 · 加强工作](条文补录1701.lean#L1013) · [第 19 条 · 会同办理事项与权限核对](条文补录9801.lean#L318) · [第 20 条 · 直接禁止行为](条文补录1302.lean#L169) · [第 21 条 · 分句条件义务](条文补录603.lean#L820) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L1772) · [23](江苏省高速公路条例.lean#L38) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L1792) · [第 25 条 · 禁止事项明示除外核对](条文补录8601.lean#L245) · [第 26 条 · 主体许可行为](条文补录902.lean#L818) · [第 27 条 · 条件义务](条文补录403.lean#L1224) · [第 28 条 · 条件下的两项义务](条文补录603.lean#L833) · [第 29 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1740) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L1387) · [第 31 条 · 前件合读与禁止行为](条文补录15303.lean#L1163) · [第 32 条 · 阶段义务](条文补录501.lean#L1471) · [第 33 条 · 办理场合与履行记录](条文补录10701.lean#L1294) · [第 34 条 · 明示记载内容核对](条文补录3001.lean#L272) · [第 35 条 · 单独分句中的禁止行为](条文补录16401.lean#L803) · [第 36 条 · 禁止事项明示除外核对](条文补录8601.lean#L263) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L1312) · [第 38 条 · 并列行为核对](条文补录2301.lean#L628) · [第 39 条 · 直接禁止行为](条文补录14830.lean#L26) · [第 40 条 · 及时办理](条文补录1202.lean#L1547) · [第 41 条 · 直接负责事项](条文补录801.lean#L1781) · [第 42 条 · 前件合读与履行义务](条文补录15303.lean#L1181) · [第 43 条 · 义务](行为规范010.lean#L767) · [第 44 条 · 阶段义务](条文补录501.lean#L1484) · [第 45 条 · 对字限定与同案行为核对](条文补录8101.lean#L506) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L1330) · [第 47 条 · 义务](行为规范010.lean#L771) · [第 48 条 · 制定文件](条文补录1601.lean#L1793) · [第 49 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L681) · [第 50 条 · 条件义务](条文补录403.lean#L1237) · [第 51 条 · 普遍禁止](条文补录702.lean#L1782) · [第 52 条 · 义务](行为规范010.lean#L775) · [第 53 条 · 同句分段核对义务与禁止](条文补录14825.lean#L84) · [第 54 条 · 罚款上限](条文补录102.lean#L555) · [第 55 条 · 罚款区间](条文补录004.lean#L1512) · [第 56 条 · 罚款区间](条文补录004.lean#L1525) · [第 57 条 · 罚款上限](条文补录102.lean#L567) · [第 58 条 · 罚款上限](条文补录102.lean#L578) · [第 59 条 · 条件义务](条文补录403.lean#L1250) · [第 60 条 · 任一情形](条文补录004.lean#L1538) · [第 61 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L118) · [第 62 条 · 罚款区间](数值规则.lean#L2187) · [第 63 条 · 罚款区间](条文补录004.lean#L1560) · [第 64 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L137) · [第 65 条 · 义务](行为规范010.lean#L779) · [第 66 条 · 范围含有明示项目](条文补录21201.lean#L210) · [第 67 条 · 施行日](条文补录14203.lean#L1067) |
| [江苏省高速公路灭火与应急救援条例](原文/江苏省高速公路灭火与应急救援条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L2066) · [第 2 条 · 地域和事项](条文补录303.lean#L997) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L761) · [第 4 条 · 并列四项任务](条文补录1102.lean#L91) · [第 5 条 · 立即办理](条文补录1202.lean#L1560) · [第 6 条 · 阶段义务](条文补录501.lean#L1497) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L1806) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L835) · [第 9 条 · 分句条件义务](条文补录603.lean#L846) · [10](江苏省高速公路灭火与应急救援条例.lean#L11) · [第 11 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L699) · [第 13 条 · 直接负责事项](条文补录801.lean#L1796) · [14](江苏省高速公路灭火与应急救援条例.lean#L28) · [第 15 条 · 前件合读与履行义务](条文补录15303.lean#L1199) · [第 16 条 · 施行日](条文补录004.lean#L1573) |
| [苏南国家自主创新示范区条例](原文/苏南国家自主创新示范区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f24147294) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L2081) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L543) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L1348) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L1819) · [第 5 条 · 义务](行为规范002.lean#L1019) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L696) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L1367) · [第 8 条 · 组织实施主体](条文补录2201.lean#L909) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L1184) · [第 10 条 · 义务限定核对·所涉对象](条文补录10001.lean#L474) · [第 11 条 · 义务](行为规范002.lean#L1023) · [第 12 条 · 制度建设动作核对](条文补录7201.lean#L581) · [第 13 条 · 规划方案核对](条文补录1402.lean#L65) · [第 14 条 · 义务](行为规范002.lean#L1027) · [第 15 条 · 直接禁止行为](条文补录1302.lean#L182) · [第 16 条 · 义务](行为规范002.lean#L1031) · [第 17 条 · 许可条件与方式](条文补录2101.lean#L740) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1266) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L1707) · [第 20 条 · 支持事项](条文补录1502.lean#L1650) · [第 21 条 · 支持事项](条文补录1502.lean#L1664) · [第 22 条 · 主体许可行为](条文补录902.lean#L831) · [第 23 条 · 主体许可行为](条文补录902.lean#L844) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L1722) · [第 25 条 · 政策表述与事项](条文补录1902.lean#L783) · [第 26 条 · 义务](行为规范002.lean#L1035) · [第 27 条 · 比例下限](条文补录102.lean#L589) · [28](苏南国家自主创新示范区条例.lean#L11) · [第 29 条 · 义务](行为规范002.lean#L1039) · [第 30 条 · 可选行为记录](条文补录9901.lean#L905) · [第 31 条 · 政策表述与事项](条文补录1902.lean#L797) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L753) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L775) · [第 34 条 · 支持事项](条文补录1502.lean#L1678) · [第 35 条 · 义务](行为规范002.lean#L1043) · [第 36 条 · 鼓励事项](条文补录1502.lean#L1692) · [第 37 条 · 为字限定与同案行为核对](条文补录8101.lean#L521) · [第 38 条 · 主体许可行为](条文补录902.lean#L857) · [39](苏南国家自主创新示范区条例.lean#L31) · [第 40 条 · 鼓励事项](条文补录1502.lean#L1706) · [第 41 条 · 许可条件与方式](条文补录2101.lean#L753) · [第 42 条 · 义务](行为规范002.lean#L1047) · [第 43 条 · 可选行为逐份记录核对](条文补录9101.lean#L714) · [第 44 条 · 义务](行为规范002.lean#L1051) · [第 45 条 · 鼓励事项](条文补录1502.lean#L1720) · [第 46 条 · 政策表述与事项](条文补录1902.lean#L811) · [第 47 条 · 鼓励事项](条文补录1502.lean#L1734) · [第 48 条 · 支持事项](条文补录1502.lean#L1748) · [第 49 条 · 单项政策用词核对](条文补录6401.lean#L656) · [第 50 条 · 单类引用要求核对](条文补录5201.lean#L1737) · [第 51 条 · 支持事项](条文补录1502.lean#L1762) · [第 52 条 · 支持事项](条文补录1502.lean#L1776) · [第 53 条 · 指定主体实际经办的核对](条文补录13901.lean#L792) · [第 54 条 · 并列三项任务](条文补录1102.lean#L104) · [第 55 条 · 工作措施与目标分列核对](条文补录10401.lean#L1475) · [第 56 条 · 可选办理依据核对](条文补录6301.lean#L202) · [第 57 条 · 义务](行为规范002.lean#L1055) · [第 58 条 · 义务](行为规范002.lean#L1059) · [第 59 条 · 办理事项与权限核对](条文补录9801.lean#L336) · [第 60 条 · 义务](行为规范002.lean#L1063) · [第 61 条 · 义务](行为规范002.lean#L1067) · [第 62 条 · 条件许可行为](条文补录902.lean#L870) · [第 63 条 · 直接适用与事项核对](条文补录8501.lean#L557) · [第 64 条 · 施行日](条文补录14203.lean#L1081) |
| [江苏省反间谍安全防范工作条例](原文/江苏省反间谍安全防范工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a40ca2e3ee6) | 20 | [第 2 条 · 地域和事项](条文补录301.lean#L1139) · [第 4 条 · 义务](行为规范001.lean#L768) · [第 5 条 · 会同办理](条文补录1201.lean#L819) · [第 9 条 · 并列两项任务](条文补录1101.lean#L715) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L522) · [第 11 条 · 并列四项任务](条文补录1101.lean#L728) · [第 12 条 · 义务](行为规范001.lean#L772) · [第 15 条 · 义务](行为规范001.lean#L776) · [第 18 条 · 机构身份与可选事项记录](条文补录13401.lean#L82) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 20 条 · 施行日](条文补录14202.lean#L684) |
| [江苏省核事故预防和应急管理条例](原文/江苏省核事故预防和应急管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409) | 40 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L83) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L123) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1001) · [第 4 条 · 义务](行为规范002.lean#L207) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 6 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L252) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L154) · [第 8 条 · 办理管理主体](条文补录2201.lean#L246) · [第 9 条 · 明确转引的办理依据及事项](条文补录21601.lean#L74) · [第 10 条 · 义务](行为规范002.lean#L211) · [第 11 条 · 依指定依据办理](条文补录1202.lean#L208) · [第 12 条 · 义务](行为规范002.lean#L215) · [第 13 条 · 义务](行为规范002.lean#L219) · [第 14 条 · 义务](行为规范002.lean#L223) · [第 15 条 · 组织开展职责核对](条文补录2801.lean#L676) · [第 16 条 · 义务](行为规范002.lean#L227) · [第 17 条 · 义务](行为规范002.lean#L231) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L762) · [第 19 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 20 条 · 配合职责核对](条文补录2801.lean#L689) · [第 21 条 · 义务](行为规范002.lean#L235) · [第 22 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L393) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L947) · [第 24 条 · 制定文件](条文补录1601.lean#L922) · [第 25 条 · 义务](行为规范002.lean#L239) · [第 26 条 · 办理管理主体](条文补录2201.lean#L259) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L965) · [第 29 条 · 前件合读与选择办理](条文补录15302.lean#L983) · [第 30 条 · 前件合读与履行义务](条文补录15302.lean#L1001) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L778) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 33 条 · 两类引用要求核对](条文补录5201.lean#L1137) · [第 34 条 · 前件和对应事项之事后办理](条文补录19501.lean#L836) · [第 35 条 · 阶段义务](条文补录501.lean#L860) · [第 36 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L176) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L776) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1820) · [第 40 条 · 施行日](条文补录14401.lean#L154) |
| [江苏省民兵预备役工作条例](原文/江苏省民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c87a6b095a) | 37 | [第 5 条 · 义务](行为规范007.lean#L319) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L1197) · [第 21 条 · 数量下限](条文补录101.lean#L1821) · [第 25 条 · 义务](行为规范007.lean#L323) · [第 32 条 · 罚款区间](条文补录002.lean#L2474) · [第 33 条 · 罚款区间](数值规则.lean#L1298) · [第 35 条 · 刑事责任分支](条文补录1002.lean#L65) · [第 37 条 · 施行日](条文补录002.lean#L2487) |
| [江苏省水域治安管理条例](原文/江苏省水域治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8) | 45 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [第 2 条 · 地域和事项](条文补录302.lean#L1022) · [第 3 条 · 义务](行为规范007.lean#L704) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L190) · [第 5 条 · 职责分工事项](条文补录801.lean#L1046) · [第 6 条 · 义务](行为规范007.lean#L708) · [第 7 条 · 义务](行为规范007.lean#L712) · [第 8 条 · 义务](行为规范007.lean#L716) · [第 9 条 · 义务](行为规范007.lean#L720) · [第 10 条 · 首项核对办理要求](条文补录17501.lean#L180) · [第 11 条 · 首项核对办理要求](条文补录17501.lean#L201) · [第 12 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L135) · [第 13 条 · 条件禁止](条文补录402.lean#L1003) · [第 14 条 · 前件合读与履行义务](条文补录15302.lean#L1199) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L340) · [第 17 条 · 义务](行为规范007.lean#L724) · [第 18 条 · 数量下限](条文补录101.lean#L1859) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L1217) · [第 20 条 · 义务](行为规范007.lean#L728) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L1235) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L1253) · [第 23 条 · 前件合读与履行义务](条文补录15302.lean#L1271) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L1065) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L1289) · [第 26 条 · 义务](行为规范007.lean#L732) · [第 27 条 · 义务](行为规范007.lean#L736) · [第 28 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L811) · [第 29 条 · 条件许可行为](条文补录901.lean#L1793) · [第 30 条 · 列举情形之一](条文补录302.lean#L1038) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L1307) · [第 32 条 · 前件合读与禁止行为](条文补录15302.lean#L1325) · [第 33 条 · 禁止行为](条文补录003.lean#L121) · [第 34 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L174) · [第 35 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L262) · [第 36 条 · 罚款区间](条文补录003.lean#L144) · [第 37 条 · 罚款区间](条文补录003.lean#L158) · [第 38 条 · 罚款区间](条文补录003.lean#L172) · [第 39 条 · 罚款区间](条文补录003.lean#L186) · [第 40 条 · 罚款区间](数值规则.lean#L1398) · [第 41 条 · 罚款区间](条文补录003.lean#L199) · [第 42 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L497) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L878) · [第 44 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L156) · [第 45 条 · 施行日](条文补录14401.lean#L168) |
| [江苏省种子条例](原文/江苏省种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701) | 53 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L444) · [第 2 条 · 地域和事项](条文补录302.lean#L1773) · [第 3 条 · 义务](行为规范009.lean#L209) · [第 4 条 · 义务](行为规范009.lean#L213) · [第 5 条 · 义务](行为规范009.lean#L217) · [第 6 条 · 标准规范核对](条文补录1401.lean#L1534) · [第 7 条 · 分句条件义务](条文补录602.lean#L1782) · [第 8 条 · 加强工作](条文补录1701.lean#L818) · [第 9 条 · 加强工作](条文补录1701.lean#L831) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L641) · [第 11 条 · 条件义务](条文补录403.lean#L67) · [第 12 条 · 分句条件义务](条文补录602.lean#L1795) · [第 14 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L370) · [第 15 条 · 县级以上职责](条文补录702.lean#L963) · [第 16 条 · 条件义务](条文补录403.lean#L80) · [第 17 条 · 前件合读与履行义务](条文补录15303.lean#L245) · [第 18 条 · 列举情形之一](条文补录302.lean#L1790) · [第 19 条 · 办理事项与权限核对](条文补录9801.lean#L282) · [第 20 条 · 依指定依据办理](条文补录1202.lean#L962) · [第 21 条 · 前件和对应事项之事实前提](条文补录19501.lean#L944) · [第 22 条 · 县级以上职责](条文补录702.lean#L976) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L1437) · [第 24 条 · 条件义务](条文补录403.lean#L93) · [第 25 条 · 条件义务](条文补录403.lean#L106) · [第 26 条 · 义务](行为规范009.lean#L221) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L1308) · [第 28 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L228) · [第 30 条 · 条件义务](条文补录403.lean#L119) · [第 31 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L569) · [第 32 条 · 义务](行为规范009.lean#L225) · [第 33 条 · 县级以上职责](条文补录702.lean#L989) · [第 34 条 · 主体许可行为](条文补录902.lean#L350) · [第 35 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L266) · [第 36 条 · 条件许可行为](条文补录902.lean#L363) · [第 37 条 · 条件许可行为](条文补录902.lean#L376) · [第 38 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L388) · [第 39 条 · 义务](行为规范009.lean#L229) · [第 40 条 · 明示义务主体与共同条件](条文补录27201.lean#L240) · [第 41 条 · 义务](行为规范009.lean#L233) · [第 42 条 · 义务](行为规范009.lean#L237) · [第 43 条 · 义务](行为规范009.lean#L241) · [第 44 条 · 县级以上职责](条文补录702.lean#L1002) · [第 45 条 · 清单义务适用](条文补录2001.lean#L307) · [第 47 条 · 罚款区间](数值规则.lean#L1824) · [第 48 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L674) · [第 49 条 · 罚款区间](条文补录003.lean#L2217) · [第 50 条 · 处理依据转引核对](条文补录13701.lean#L713) · [第 52 条 · 明列依据与办理记录核对](条文补录7401.lean#L641) · [第 53 条 · 施行日](条文补录14203.lean#L644) |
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
