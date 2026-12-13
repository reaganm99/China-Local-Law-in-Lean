# 黑龙江省地方性法规

[返回黑龙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **198 件**。其中 185 件合计 **8,612 条**，13 件条数待核。已开始 185 件，含 6313 条规则和 155 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [黑龙江省人口与计划生育条例](https://www.tangyuan.gov.cn/tyx/c101951/202203/c04_269390.shtml)

2021年10月29日第六次修正。

> 第三十四条　依法办理结婚登记的夫妻享受婚假十五日，参加婚前医学检查的，增加婚假十日，假期工资照发。
> 女职工享受产假一百八十日，不影响聘任、工资调整、职级晋升，假期待遇按照《黑龙江省女职工劳动保护条例》执行;男职工享受护理假十五日，特殊情况可以参照医疗单位意见适当延长，护理假期间工资照发。
> 用人单位每年给予三周岁以下婴幼儿的父母各十日育儿假，假期工资照发。
> 公民实行计划生育手术，享受国家规定的休假。休假期间工资照发，不影响聘任、工资调整、职级晋升及原有福利待遇。

[第 34 条 · 第一款 · 查看 Lean 形式化](黑龙江省人口与计划生育条例.lean#L17)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def quota (screened : Bool) : Nat := if screened then 15 + 10 else 15

theorem both_cases_iff (days : Nat) :
    (∀ screened, quota screened ≤ days) ↔ 25 ≤ days := by
  constructor
  · intro h
    exact h true
  · intro h screened
    cases screened <;> simp [quota] <;> omega
```

</details>

> 第四十九条　本条例所称农村居民是指户籍所在地在乡村的人员。
> 本条例第二章规定的生育子女数是指夫妻双方共同生育、送养子女的存活数。
> 本条例假期所称的“日”，除产假以外，均指工作日，不含法定休假日。

[第 49 条 · 第三款 · 查看 Lean 形式化](黑龙江省人口与计划生育条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def counted (scheduled overlap : Nat) : Nat := scheduled - overlap

theorem holiday_iff (screened : Bool) (overlap : Nat) :
    counted (quota screened) overlap < quota screened ↔ 0 < overlap := by
  cases screened <;> simp [counted, quota] <;> omega

example : quota true = 25 ∧ quota false = 15 := by decide
example : counted 25 1 < quota true ∧ counted 26 1 = quota true := by decide
```

</details>

### [黑龙江省企业事业单位公开管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b)

国家库快照版本 4028abcc61277793016127e63ab7255b。

> 第八条　国有、集体企业及其控股的混合所有制企业以外的其他企业下列事项应当公开：
> （一）规章制度；
> （二）辞退和处分职工的情况及理由；
> （三）职工养老、医疗等社会保障基金的缴纳情况；
> （四）劳动、安全、卫生保护情况；
> （五）集体合同和工资集体协议的签订、续订、变更和履行情况；
> （六）涉及职工合法权益的其他事项；
> （七）企业经营者和工会经协商同意公开的其他事项。

[第 8 条 · 第七项 · 查看 Lean 形式化](黑龙江省企业事业单位公开管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七项。其他企业的其他事项，经经营者与工会协商同意公开的，应当公开，公开仍受第四条保密原则约束 -/
def agreedMatterDisclosure (otherEnterprise agreedAfterConsultation
    disclosureAllowed : Bool) : Bool :=
  otherEnterprise && agreedAfterConsultation && disclosureAllowed

theorem disclosureRequiresConsultationAgreement (otherEnterprise agreed allowed : Bool)
    (h : agreedMatterDisclosure otherEnterprise agreed allowed = true) : agreed = true := by
  cases agreed
  · simp [agreedMatterDisclosure] at h
  · rfl

example : agreedMatterDisclosure true true true = true := by decide
example : agreedMatterDisclosure true false true = false := by decide
example : agreedMatterDisclosure true true false = false := by decide
```

</details>

> 第九条　国有、集体企业及其控股的混合所有制企业应当成立由有关领导人员组成的公开管理领导小组，负责公开管理的组织领导工作
> ;
> 应当成立由内部有关部门人员和职工代表组成的公开管理监督小组，负责组织职工对公开管理工作进行评议和检查等监督工作。

[第 9 条 · 两个小组及其组成 · 查看 Lean 形式化](黑龙江省企业事业单位公开管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两个小组及其组成。国有、集体企业及其控股的混合所有制企业应设置由有关领导人员组成的领导小组和由内部有关部门人员及职工代表组成的监督小组 -/
def groupsComply (covered leadershipEstablished leadersOnLeadership
    supervisionEstablished departmentStaffOnSupervision workersOnSupervision : Bool) : Bool :=
  !covered || (leadershipEstablished && leadersOnLeadership && supervisionEstablished &&
    departmentStaffOnSupervision && workersOnSupervision)

theorem coveredEnterpriseNeedsWorkerRepresentatives (leadership leaders supervision staff : Bool) :
    groupsComply true leadership leaders supervision staff false = false := by
  simp [groupsComply]

example : groupsComply true true true true true true = true := by decide
example : groupsComply true true true true true false = false := by decide
```

</details>

> 第十条　国有、集体企业及其控股的混合所有制企业以外的其他企业和教育、科技、文化、卫生、体育等事业单位，应当结合单位的实际确定相应的公开管理组织机构或者管理人员。

[第 10 条 · 机构或管理人员 · 查看 Lean 形式化](黑龙江省企业事业单位公开管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构或管理人员。其他企业及事业单位应结合实际确定公开管理组织机构或者管理人员 -/
inductive DisclosureUnit where
  | stateCollectiveOrControlled | otherEnterprise | publicInstitution

def designationComplies (unit : DisclosureUnit)
    (appropriateBody appropriateStaff : Bool) : Bool :=
  match unit with
  | .stateCollectiveOrControlled => true
  | .otherEnterprise | .publicInstitution => appropriateBody || appropriateStaff

theorem designatedStaffCanSatisfyArticle (unit : DisclosureUnit) :
    designationComplies unit false true = true := by
  cases unit <;> decide

example : designationComplies .publicInstitution false true = true := by decide
example : designationComplies .otherEnterprise false false = false := by decide
```

</details>

> 第十五条　省、市（地）、县（市、区）公开管理的机构对违反本条例规定，不实行公开管理或者搞假公开的，责令限期改正；拒不改正的，可以对其法定代表人或者主要负责人通报批评；情节严重的，可以建议主管部门给予相关责任人行政或者纪律处分，并取消单位和相关责任人当年评选先进、授予荣誉称号的资格。

[第 15 条 · 责令改正和后续处理 · 查看 Lean 形式化](黑龙江省企业事业单位公开管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正和后续处理。违反条例且不实行公开管理或搞假公开时责令限期改正，拒不改正的可通报批评，情节严重的可建议主管部门给予处分，并取消当年有关评优授荣资格 -/
structure DisclosureEnforcement where
  correctionOrderRequired : Bool
  criticismPermitted : Bool
  disciplineRecommendationPermitted : Bool
  currentYearHonorsDisqualificationRequired : Bool

def disclosureEnforcement (violatesRegulation omitsDisclosure fakeDisclosure
    refusesCorrection serious : Bool) : DisclosureEnforcement :=
  let covered := violatesRegulation && (omitsDisclosure || fakeDisclosure)
  ⟨covered, covered && refusesCorrection, covered && serious, covered && serious⟩

theorem criticismRequiresRefusalToCorrect (violation omission fake serious : Bool) :
    (disclosureEnforcement violation omission fake false serious).criticismPermitted = false := by
  simp [disclosureEnforcement]

example : (disclosureEnforcement true false true true true).criticismPermitted = true := by decide
example : (disclosureEnforcement true true false false false).criticismPermitted = false := by decide
example : (disclosureEnforcement true false true false true).currentYearHonorsDisqualificationRequired =
    true := by decide
example : (disclosureEnforcement true true false true false).disciplineRecommendationPermitted =
    false := by decide
```

</details>

### [黑龙江省体育场所管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748)

索引公布日 2018-04-26，施行日 2018-04-26。

> 第八条　城市、村镇新建的居住区，应当按人均不低于０．２平方米的用地标准规划建设公共体育场所。\

[第 8 条 · 新建居住区公共体育场所规划 · 查看 Lean 形式化](黑龙江省体育场所管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建居住区公共体育场所规划。以整数平方米计用地，每五人至少一平方米。 -/
def adequateSportsLand (residents squareMeters : Nat) : Prop :=
  residents ≤ 5 * squareMeters

theorem insufficientSportsLand {residents squareMeters : Nat}
    (shortfall : 5 * squareMeters < residents) :
    ¬ adequateSportsLand residents squareMeters :=
  Nat.not_le_of_lt shortfall

example : adequateSportsLand 125 25 := by unfold adequateSportsLand; decide
example : ¬ adequateSportsLand 126 25 := by unfold adequateSportsLand; decide
```

</details>

> 第十七条　临时占用公共体育场所的辅助设施开展非体育活动的，应当经县级以上体育行政部门同意，并不得影响公共体育场所的开放和使用。临时占用期满后，应当限定时间恢复公共体育场所辅助设施的原有功能，保证体育场所完好。\

[第 17 条 · 临时占用公共体育场所辅助设施开展非体育活动 · 查看 Lean 形式化](黑龙江省体育场所管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时占用公共体育场所辅助设施开展非体育活动。须取得县级以上体育行政部门同意，且不影响场所开放和使用。 -/
def meetsTemporaryUseConditions
    (approved preservesOpening preservesUse : Bool) : Bool :=
  approved && preservesOpening && preservesUse

theorem consentDoesNotAllowDisruption (preservesOpening : Bool) :
    meetsTemporaryUseConditions true preservesOpening false = false := by
  cases preservesOpening <;> rfl

example : meetsTemporaryUseConditions true true true = true := rfl
example : meetsTemporaryUseConditions true false true = false := rfl
```

</details>

### [黑龙江省农村合作经济承包合同管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69)

国家库快照版本 4028abcc61277793016127cd42440d69。

> 第十条　订立承包合同必须由发包方法定代表人和承包人或承包方法定代表人签字或盖章，发包方须加盖合作经济组织印章。 \

[第 10 条 · 订立承包合同的签章 · 查看 Lean 形式化](黑龙江省农村合作经济承包合同管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 订立承包合同的签章。发包方法定代表人及承包人或承包方法定代表人各自签字或盖章，且发包方须另外加盖合作经济组织印章。 -/
def contractExecutionComplete (issuerRepresentativeSignedOrSealed
    contractorSignedOrSealed contractorRepresentativeSignedOrSealed organizationSeal : Bool) :
    Bool :=
  issuerRepresentativeSignedOrSealed &&
    (contractorSignedOrSealed || contractorRepresentativeSignedOrSealed) && organizationSeal

theorem organizationSealRequired :
    contractExecutionComplete true true false false = false := by decide

example : contractExecutionComplete true false true true = true := by decide
example : contractExecutionComplete true false false true = false := by decide
```

</details>

> 第十八条　当事人一方需要变更或解除承包合同，应当及时以书面形式通知对方。对方应在接到通知后十五天内答复，除当事人另有约定外，逾期不答复者视为默认。\

[第 18 条 · 变更或解除承包合同通知的逾期默认 · 查看 Lean 形式化](黑龙江省农村合作经济承包合同管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 变更或解除承包合同通知的逾期默认。一方应及时书面通知对方，收悉后十五天内应答复。以收到该书面通知且已核定期间经过天数为前提，无另约且逾期未答复才适用本条默认规则。 -/
def defaultByLateNonresponse (receivedWrittenNotice replied otherwiseAgreed : Bool)
    (elapsedDays : Nat) : Bool :=
  receivedWrittenNotice && !replied && !otherwiseAgreed && decide (15 < elapsedDays)

theorem fifteenthDayNotOverdue :
    defaultByLateNonresponse true false false 15 = false := by decide

example : defaultByLateNonresponse true false false 16 = true := by decide
example : defaultByLateNonresponse true false true 16 = false := by decide
example : defaultByLateNonresponse true true false 16 = false := by decide
```

</details>

> 第十九条　变更或解除承包合同应当经双方协商同意，并订立新的协议书，由双方签字或盖章，并报乡（镇）承包合同管理部门备案。\

[第 19 条 · 承包合同的协议变更或解除 · 查看 Lean 形式化](黑龙江省农村合作经济承包合同管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承包合同的协议变更或解除。双方应协商同意，订立新协议书并各自签字或盖章，再报乡镇承包合同管理部门备案。 -/
def amendmentProcedureComplete (mutualConsent newWrittenAgreement
    issuerSignedOrSealed contractorSignedOrSealed filedWithTownshipDepartment : Bool) : Bool :=
  mutualConsent && newWrittenAgreement && issuerSignedOrSealed &&
    contractorSignedOrSealed && filedWithTownshipDepartment

theorem filingRequiredForCompleteProcedure :
    amendmentProcedureComplete true true true true false = false := by decide

example : amendmentProcedureComplete true true true true true = true := by decide
example : amendmentProcedureComplete true true false true true = false := by decide
```

</details>

> 第二十条　承包方在承包合同有效期间将承包的项目部分或全部转包给第三者，必须经发包方同意，由承包方同第三者订立转包合同，重新明确原承包合同中承包方承担义务的履行人和相互间的经济补偿。已经转包的项目，第三者不得再转包。 \

[第 20 条 · 有效承包合同的项目转包 · 查看 Lean 形式化](黑龙江省农村合作经济承包合同管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有效承包合同的项目转包。合同有效期间首次向第三者部分或全部转包，须取得发包方同意、订立转包合同，并重新明确原义务履行人和相互经济补偿。第三者不得再转包。 -/
def subcontractMeetsArticle (originalContractInForce alreadySubcontracted issuerConsented
    subcontractConcluded performancePartySpecified compensationSpecified : Bool) : Bool :=
  originalContractInForce && !alreadySubcontracted && issuerConsented &&
    subcontractConcluded && performancePartySpecified && compensationSpecified

theorem onwardSubcontractProhibited :
    subcontractMeetsArticle true true true true true true = false := by decide

example : subcontractMeetsArticle true false true true true true = true := by decide
example : subcontractMeetsArticle true false true true true false = false := by decide
```

</details>

### [黑龙江省唐渤海国上京龙泉府遗址保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad)

国家库快照版本 4028abcc61277793016128468f5905ad。

> 第十条　渤海上京遗址的保护经费、专项资金、事业性收入、国内外捐赠的资金和物品以及其他款项，应当专门用于渤海上京遗址保护，不得挪作他用。　　\

[第 10 条 · 保护经费及物资用途 · 查看 Lean 形式化](黑龙江省唐渤海国上京龙泉府遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护经费及物资用途。列明的保护资源专供遗址保护。 -/
inductive ProtectionResource where
  | protectionExpense | specialFunding | operatingIncome | donatedFunds | donatedGoods | otherPayment | unrelatedResource

def restrictedResource : ProtectionResource → Bool
  | .unrelatedResource => false
  | _ => true

def resourceUseSatisfiesRestriction (resource : ProtectionResource) (forSiteProtection : Bool) : Bool :=
  !restrictedResource resource || forSiteProtection

theorem specialFundingForOtherUseFails :
    resourceUseSatisfiesRestriction .specialFunding false = false := by decide

example : resourceUseSatisfiesRestriction .donatedGoods true = true := by decide
example : resourceUseSatisfiesRestriction .operatingIncome false = false := by decide
```

</details>

> 第二十五条　在保护范围和建设控制地带内，应当按照与渤海上京遗址保护规划相协调的原则依法编制村镇建设规划。　　\
> 未列入村镇建设规划的建设项目，应当经省文化（文物）行政部门同意后，按照法定程序批准实施。　　\

[第 25 条 · 村镇建设规划及项目审批 · 查看 Lean 形式化](黑龙江省唐渤海国上京龙泉府遗址保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村镇建设规划及项目审批。区域内未列入村镇建设规划的项目，须经省文化（文物）行政部门同意后依法获批。 -/
def unlistedProjectProcedureSatisfied
    (inProtectionArea inConstructionControlZone listedInPlan consentThenLawfulApproval : Bool) : Bool :=
  !(inProtectionArea || inConstructionControlZone) || listedInPlan || consentThenLawfulApproval

theorem unlistedProjectNeedsApprovalAfterConsent
    (inProtectionArea inConstructionControlZone : Bool)
    (inside : (inProtectionArea || inConstructionControlZone) = true) :
    unlistedProjectProcedureSatisfied inProtectionArea inConstructionControlZone false false = false := by
  unfold unlistedProjectProcedureSatisfied
  rw [inside]
  decide

example : unlistedProjectProcedureSatisfied true false false true = true := by decide
example : unlistedProjectProcedureSatisfied false true false false = false := by decide
```

</details>

### [黑龙江省国防教育条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734)

国家库快照版本 4028abcc61277793016127c668a10734。

> 第三条　国防教育是国民教育的组成部分，应当纳入整个国民教育体系。\

[第 3 条 · 国民教育体系的课程归属 · 查看 Lean 形式化](黑龙江省国防教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国民教育体系的课程归属。第三条要求将本条例所指教育纳入国民教育体系。 -/
def educationInclusionSatisfied (coveredEducation includedInNationalSystem : Bool) : Bool :=
  !coveredEducation || includedInNationalSystem

theorem education_inclusion_satisfies_article (coveredEducation : Bool) :
    educationInclusionSatisfied coveredEducation true = true := by
  simp [educationInclusionSatisfied]

example : educationInclusionSatisfied true true = true := by decide
example : educationInclusionSatisfied true false = false := by decide
```

</details>

> 第十五条　国防教育的经常性费用，分别列入同级财政计划，财政部门应当予以保证。举办大型国防教育活动所需经费，一事一报批。\
> 各部门、各单位的国防教育经费，由本部门、本单位的经费开支。学校的国防教育经费，按分级办学的原则，予以解决。鼓励各种社会组织和个人自愿资助国防教育事业。 \

[第 15 条 · 教育经费保障及审批 · 查看 Lean 形式化](黑龙江省国防教育条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育经费保障及审批。经常性费用列入同级财政计划并由财政部门保障，大型教育活动经费逐项报批。部门、单位的经费由各自负担，学校经费按分级办学原则解决。 -/
def educationBudgetSatisfied (sameLevelPlan fundingGuaranteed largeEvent separatelySubmitted : Bool) :
    Bool :=
  sameLevelPlan && fundingGuaranteed && (!largeEvent || separatelySubmitted)

def educationFundingResponsibilitySatisfied (school ownBudget schoolLevelFunding : Bool) :
    Bool :=
  if school then schoolLevelFunding else ownBudget

theorem large_event_requires_separate_submission (sameLevelPlan fundingGuaranteed : Bool) :
    educationBudgetSatisfied sameLevelPlan fundingGuaranteed true false = false := by
  simp [educationBudgetSatisfied]

example : educationBudgetSatisfied true true true true = true := by decide
example : educationBudgetSatisfied true true true false = false := by decide
example : educationBudgetSatisfied true false false false = false := by decide
example : educationFundingResponsibilitySatisfied true false true = true := by decide
example : educationFundingResponsibilitySatisfied false false true = false := by decide
```

</details>

> 第十八条　开展国防教育可以利用院校、民兵预备役训练基地和\"民兵青年之家\"等相对固定的国防教育场所。\
> 革命历史纪念馆（堂）和烈士陵园等场所应为国防教育活动提供方便。\

[第 18 条 · 纪念场所提供教育活动便利 · 查看 Lean 形式化](黑龙江省国防教育条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纪念场所提供教育活动便利。仅建模第二款的公共场所协助义务。革命历史纪念馆（堂）、烈士陵园等场所应为本条例所指教育活动提供便利。 -/
def memorialSiteFacilitationRequired (coveredMemorialSite coveredEducationActivity : Bool) :
    Bool :=
  coveredMemorialSite && coveredEducationActivity

theorem memorial_site_facilitation_required :
    memorialSiteFacilitationRequired true true = true := by decide

example : memorialSiteFacilitationRequired true true = true := by decide
example : memorialSiteFacilitationRequired false true = false := by decide
example : memorialSiteFacilitationRequired true false = false := by decide
```

</details>

### [黑龙江省城市民族工作条例](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd)

索引公布日 2018-06-28，施行日 2018-06-28。

> 第九条　凡是以经营生产少数民族特需用品为主的企业，以少数民族为主要服务对象的企业，由少数民族兴办并以少数民族职工为主的企业均属民族企业。\
> 城市民族企业由市有关主管部门申报工商行政管理部门和民族工作部门共同认定。非民族企业不得以少数民族的族称或标志组成企业名称和悬挂牌匾。\
> 对民族企业和民族贸易网点进行异地搬迁改造，应事先征得当地民族工作部门的同意。\

[第 9 条 · 民族企业实体类别 · 查看 Lean 形式化](黑龙江省城市民族工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民族企业实体类别。建模实体分类条件，另款有关部门共同认定的程序独立适用 -/
def meetsEthnicEnterpriseCategory (mainlySpecialGoods mainlyServesMinorities
    foundedByMinorities mainlyMinorityEmployees : Bool) : Bool :=
  mainlySpecialGoods || mainlyServesMinorities ||
    (foundedByMinorities && mainlyMinorityEmployees)

theorem qualifiesByFoundersAndWorkforce (goods services : Bool) :
    meetsEthnicEnterpriseCategory goods services true true = true := by
  cases goods <;> cases services <;> decide

example : meetsEthnicEnterpriseCategory false false true true = true := by decide
example : meetsEthnicEnterpriseCategory false false true false = false := by decide
```

</details>

> 第十条　民族企业的承包或租赁，在同等条件下，相应的少数民族职工优先。\
> 承包、租赁民族企业的经营者不得随意改变企业的经营方向。\

[第 10 条 · 民族企业承包或租赁 · 查看 Lean 形式化](黑龙江省城市民族工作条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民族企业承包或租赁。在同等条件下给予相应少数民族职工优先 -/
def ethnicEnterpriseContractPriority (isEthnicEnterprise isContracting isLeasing
    equalConditions eligibleEmployee : Bool) : Bool :=
  isEthnicEnterprise && (isContracting || isLeasing) && equalConditions && eligibleEmployee

theorem priorityUnderEqualConditions (contract lease : Bool)
    (h : (contract || lease) = true) :
    ethnicEnterpriseContractPriority true contract lease true true = true := by
  simp [ethnicEnterpriseContractPriority, h]

example : ethnicEnterpriseContractPriority true false true true true = true := by decide
example : ethnicEnterpriseContractPriority true true false false true = false := by decide
```

</details>

> 第二十五条　各级人民政府及有关部门对各少数民族联合举办的大型文体活动和各民族的传统文体活动应给予支持。\

[第 25 条 · 文体活动支持 · 查看 Lean 形式化](黑龙江省城市民族工作条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文体活动支持。联合举办的大型文体活动和各民族传统文体活动各为一类 -/
def culturalActivitySupportRequired (isCulturalOrSportsActivity
    jointlyHeldByMinorities isLarge isEthnicTraditional : Bool) : Bool :=
  isCulturalOrSportsActivity && ((jointlyHeldByMinorities && isLarge) || isEthnicTraditional)

theorem traditionalActivityGetsSupport (joint large : Bool) :
    culturalActivitySupportRequired true joint large true = true := by
  cases joint <;> cases large <;> decide

example : culturalActivitySupportRequired true true true false = true := by decide
example : culturalActivitySupportRequired true true false false = false := by decide
```

</details>

> 第三十二条　县人民政府所在地的镇、较大的镇的民族工作，参照本条例执行。\

[第 32 条 · 镇的民族工作 · 查看 Lean 形式化](黑龙江省城市民族工作条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 镇的民族工作。县人民政府所在地的镇或较大的镇参照执行，镇的规模分类由事实给出 -/
def townEthnicWorkByReference (isTown isEthnicWork
    isCountyGovernmentSeat isLargeTown : Bool) : Bool :=
  isTown && isEthnicWork && (isCountyGovernmentSeat || isLargeTown)

theorem countySeatTownReferenced (large : Bool) :
    townEthnicWorkByReference true true true large = true := by
  cases large <;> decide

example : townEthnicWorkByReference true true false true = true := by decide
example : townEthnicWorkByReference true true false false = false := by decide
```

</details>

### [黑龙江省失业保险条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b)

索引公布日 2018-04-26，施行日 2018-04-26。

> 第二十四条　失业人员具备下列条件的，可以享受失业保险待遇：\
> （一）单位及其个人按照规定参加失业保险1年以上并足额缴纳失业保险费的；\
> （二）非因本人意愿中断就业的；\
> （三）按照规定进行失业登记，并有求职要求的。\
> 失业人员在领取失业保险金期间，按照规定同时享受其他失业保险待遇。\

[第 24 条 · 失业保险待遇 · 查看 Lean 形式化](黑龙江省失业保险条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 失业保险待遇。参保满一年并足额缴费、非自愿失业、登记且有求职要求时可以享受待遇。 -/
def benefitsEligible (months : Nat) (paid involuntary registered seeking : Bool) : Bool :=
  decide (12 ≤ months) && paid && involuntary && registered && seeking

theorem noBenefitWithoutJobSeeking (months : Nat) (paid involuntary registered : Bool) :
    benefitsEligible months paid involuntary registered false = false := by
  simp [benefitsEligible]

example : benefitsEligible 12 true true true true = true := by decide
example : benefitsEligible 11 true true true true = false := by decide
```

</details>

> 第二十七条　失业人员符合城市居民最低生活保障条件的，按照规定享受城市居民最低生活保障待遇。\
> 享受失业保险待遇期满仍未重新就业的失业人员，距法定退休年龄不足两年的，可以继续享受失业保险待遇，其领取失业保险金标准为原标准的80%，达到法定退休年龄后，停止领取失业保险金，按照规定享受养老保险待遇。\

[第 27 条 · 待遇期满后的延续 · 查看 Lean 形式化](黑龙江省失业保险条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 待遇期满后的延续。待遇期满仍未重新就业、尚未达到法定退休年龄且距该年龄不足两年时，可以按原标准的80%继续领取。 -/
def extendedBenefitPercent (expired unemployed : Bool) (monthsToRetirement : Nat) :
    Option Nat :=
  if expired && unemployed && decide (0 < monthsToRetirement ∧ monthsToRetirement < 24)
  then some 80 else none

theorem noExtensionAtRetirement (expired unemployed : Bool) :
    extendedBenefitPercent expired unemployed 0 = none := by
  simp [extendedBenefitPercent]

example : extendedBenefitPercent true true 23 = some 80 := by decide
example : extendedBenefitPercent true true 24 = none := by decide
```

</details>

### [黑龙江省实施《中华人民共和国义务教育法》条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748)

国家库快照版本 4028abcc6127779301612837c4707748。

> 第三十条　在正常情况下，省、市、县地方机动财力应安排百分之二十以上作为教育专项补助费，并对边远山区、贫困地区给予特殊照顾。城市维护费中应安排一定比例用于义务教育。 \

[第 30 条 · 省、市、县地方机动财力的教育专项补助费 · 查看 Lean 形式化](黑龙江省实施《中华人民共和国义务教育法》条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省、市、县地方机动财力的教育专项补助费。在正常情况下，教育专项补助费至少占地方机动财力的百分之二十。 -/
def educationSubsidyCompliant (normal : Bool) (available subsidy : Nat) : Prop :=
  normal = true → available ≤ 5 * subsidy

theorem educationSubsidyThreshold (available subsidy : Nat) :
    educationSubsidyCompliant true available subsidy ↔ available ≤ 5 * subsidy := by
  simp [educationSubsidyCompliant]

example : educationSubsidyCompliant true 100 20 := by
  unfold educationSubsidyCompliant
  decide

example : ¬ educationSubsidyCompliant true 100 19 := by
  unfold educationSubsidyCompliant
  decide
```

</details>

> 第三十八条　凡企业、事业单位和其他社会力量举办中小学校必须具备固定的教学场所，必要的教学设备，胜任教育、教学工作的教师和有保证的资金来源，并须经县级以上教育行政部门批准。\

[第 38 条 · 社会力量举办中小学校的办学条件 · 查看 Lean 形式化](黑龙江省实施《中华人民共和国义务教育法》条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会力量举办中小学校的办学条件。固定教学场所、必要设备、胜任教师、有保证的资金来源和县级以上教育行政部门批准均为必要条件。 -/
def schoolConditions (venue equipment teachers funding approval : Bool) : Prop :=
  venue = true ∧ equipment = true ∧ teachers = true ∧ funding = true ∧ approval = true

theorem schoolConditionsRequireFundingAndApproval (venue equipment teachers funding approval : Bool)
    (h : schoolConditions venue equipment teachers funding approval) :
    funding = true ∧ approval = true :=
  h.2.2.2

example : schoolConditions true true true true true := by
  unfold schoolConditions
  decide

example : ¬ schoolConditions true true true true false := by
  unfold schoolConditions
  decide
```

</details>

### [黑龙江省实施《中华人民共和国公益事业捐赠法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659)

国家库快照版本 4028abcc61277793016127d760381659。

> 第十条　受赠人对受赠款物应当登记造册，为捐赠人开具合法有效收据，并填报捐赠款物清单报主管部门备案。\
> 用于紧急救灾等事项的捐赠，受赠人可以先行接受捐赠，并在事后一个月内补办手续。\
> 价值10万元人民币以上的捐赠，受赠人应当向主管部门呈报捐赠报告表、捐赠意愿资料或捐赠协议，并根据捐赠人的意愿，由受赠人制定专项的管理办法。 \

[第 10 条 · 大额捐赠 · 查看 Lean 形式化](黑龙江省实施《中华人民共和国公益事业捐赠法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大额捐赠。价值十万元人民币以上适用额外呈报和专项管理义务。 -/
def largeDonation (valueYuan : Nat) : Prop :=
  100000 ≤ valueYuan

theorem largeDonation_threshold : largeDonation 100000 := by
  unfold largeDonation
  decide

example : largeDonation 120000 := by unfold largeDonation; decide
example : ¬ largeDonation 99999 := by unfold largeDonation; decide
```

</details>

> 第十四条　捐赠、受赠双方可以签订协议，约定捐赠物品的仓储、运输等必要费用，如无协议，由受赠人负责。受赠人确有困难的，由当地人民政府帮助解决。\

[第 14 条 · 仓储运输必要费用 · 查看 Lean 形式化](黑龙江省实施《中华人民共和国公益事业捐赠法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仓储运输必要费用。没有费用协议时由受赠人负责，受赠人确有困难时由当地人民政府帮助解决。 -/
def localAssistance (hasExpenseAgreement recipientHasDifficulty : Bool) : Prop :=
  hasExpenseAgreement = false ∧ recipientHasDifficulty = true

theorem localAssistance_iff (difficulty : Bool) :
    localAssistance false difficulty ↔ difficulty = true := by
  simp [localAssistance]

example : localAssistance false true := by unfold localAssistance; decide
example : ¬ localAssistance false false := by unfold localAssistance; decide
```

</details>

### [黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc)

国家库快照版本 4028abcc61277793016127d259ab11bc。

> 第十条　对台湾同胞投资企业采取下列保障措施:\
> （一）合资、合作的生产型企业所需配套资金，以企业自筹为主，确有困难的，由地方人民政府和有关部门协助筹措;\
> （二）企业所需的银行贷款，经开户行审核同意后优先给予解决;\
> （三）企业生产经营所需的水、电、热、气和省内运输、通讯等，有关部门应当优先安排;\
> （四）企业属于本省鼓励投资的项目，外汇平衡有困难的，经有关部门批准，可以采取综合补偿的办法解决。\

[第 10 条 · 本条第四项所述的台胞投资企业外汇平衡 · 查看 Lean 形式化](黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条第四项所述的台胞投资企业外汇平衡。本省鼓励投资项目出现外汇平衡困难且经有关部门批准时，可采用综合补偿。 -/
def allowsCompensatorySettlement
    (encouragedInProvince foreignExchangeDifficulty departmentApproved : Bool) : Bool :=
  encouragedInProvince && foreignExchangeDifficulty && departmentApproved

theorem compensatorySettlementWithApproval
    (encouragedInProvince foreignExchangeDifficulty departmentApproved : Bool)
    (encouraged : encouragedInProvince = true)
    (difficulty : foreignExchangeDifficulty = true)
    (approved : departmentApproved = true) :
    allowsCompensatorySettlement encouragedInProvince foreignExchangeDifficulty departmentApproved = true := by
  simp [allowsCompensatorySettlement, encouraged, difficulty, approved]

example : allowsCompensatorySettlement true true true = true := by decide
example : allowsCompensatorySettlement true true false = false := by decide
example : allowsCompensatorySettlement false true true = false := by decide
```

</details>

> 第十二条　台湾同胞投资者在本省省辖市区每投资十万美元的，或者在本省县级市、县城和乡镇每投资五万美元的，可以将其在农村的亲属一人转到企业所在城镇落户，但最多不得超过六人。落户时免收城市社会事业设施增容费。\

[第 12 条 · 台湾同胞投资者将农村亲属迁至企业所在城镇落户的人数上限，金额按整美元计 · 查看 Lean 形式化](黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 台湾同胞投资者将农村亲属迁至企业所在城镇落户的人数上限，金额按整美元计。省辖市区每十万美元对应一人，县级市、县城和乡镇每五万美元对应一人，两类地点均以六人为上限。 -/
def settlementQuota (inProvincialCityDistrict : Bool) (investedUSD : Nat) : Nat :=
  min (investedUSD / (if inProvincialCityDistrict then 100000 else 50000)) 6

theorem settlementQuotaAtMostSix (inProvincialCityDistrict : Bool) (investedUSD : Nat) :
    settlementQuota inProvincialCityDistrict investedUSD ≤ 6 := by
  unfold settlementQuota
  exact Nat.min_le_right _ _

example : settlementQuota true 99999 = 0 := by decide
example : settlementQuota true 100000 = 1 := by decide
example : settlementQuota false 50000 = 1 := by decide
example : settlementQuota false 350000 = 6 := by decide
```

</details>

> 第二十一条　本省各级对外贸易经济合作主管部门会同同级台湾事务主管部门，负责受理台湾同胞投资者的投拆、依法保护其合法权益。\
> 有关部门接到投拆后应当及时调查，并在三十日内将处理答复投诉人。\

[第 21 条 · 有关部门接到台湾同胞投资者投诉后的处理答复时限 · 查看 Lean 形式化](黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门接到台湾同胞投资者投诉后的处理答复时限。以接到投诉后经过的日数计算，第三十日仍在答复期限内。 -/
def complaintReplyWithinDeadline (elapsedDaysFromReceipt : Nat) : Bool :=
  decide (elapsedDaysFromReceipt ≤ 30)

theorem complaintReplyDeadlineBoundary :
    complaintReplyWithinDeadline 30 = true ∧ complaintReplyWithinDeadline 31 = false := by
  decide

example : complaintReplyWithinDeadline 29 = true := by decide
example : complaintReplyWithinDeadline 45 = false := by decide
```

</details>

### [黑龙江省实施《中华人民共和国城市居民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b)

索引公布日 2018-04-26，施行日 2018-04-26。

> 第六条　居民委员会由主任、副主任和委员共五至九人组成。成员职数由不设区的市、市（地）辖区、县人民政府根据居民委员会的规模确定。\
> 多民族居住的地区，居民委员会中应当有人数较少的民族的成员。\

[第 6 条 · 居民委员会人数与代表性 · 查看 Lean 形式化](黑龙江省实施《中华人民共和国城市居民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民委员会人数与代表性。成员总数须在五至九人之间，多民族居住地区须有居民人数较少的民族的成员。 -/
def committeeComposition (members : Nat) (multiEthnic hasSmallerGroupMember : Bool) : Bool :=
  decide (5 ≤ members ∧ members ≤ 9) && (!multiEthnic || hasSmallerGroupMember)

theorem mixedAreaRequiresMinorityMember (members : Nat) :
    committeeComposition members true false = false := by
  simp [committeeComposition]

example : committeeComposition 9 true true = true := by decide
example : committeeComposition 10 false false = false := by decide
```

</details>

> 第十条　居民委员会兴办的便民利民生产、生活服务单位按不高于年终企业分配利润总额１０％的比例向居民委员会缴纳管理费。居民委员会收缴的管理费，主要用于发展便民利民生产、生活服务业，兴办本居住地区的公益福利事业，增加居民委员会成员生活补贴和改善办公条件。其它部门和单位不得再重复向居民委员会兴办的便民利民生产、生活服务单位收缴管理费。\

[第 10 条 · 管理费上限 · 查看 Lean 形式化](黑龙江省实施《中华人民共和国城市居民委员会组织法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理费上限。管理费不得超过年终企业分配利润总额的百分之十，费用和利润使用相同货币单位。 -/
def managementFeeWithinCap (fee distributableProfit : Nat) : Bool :=
  decide (10 * fee ≤ distributableProfit)

theorem managementFeeBoundary (fee : Nat) :
    managementFeeWithinCap fee (10 * fee) = true := by
  simp [managementFeeWithinCap]

example : managementFeeWithinCap 10 100 = true := by decide
example : managementFeeWithinCap 11 100 = false := by decide
```

</details>

> 第十七条　居民会议由十八周岁以上的居民组成。\
> 居民会议可以由全体十八周岁以上的居民或者每户派代表参加，也可以由每个居民小组选举代表二至三人参加。\
> 居民会议必须有全体十八周岁以上的居民、户的代表或者居民小组选举的代表的过半数出席，才能举行。会议的决定，由出席人的过半数通过。\

[第 17 条 · 居民会议出席与表决 · 查看 Lean 形式化](黑龙江省实施《中华人民共和国城市居民委员会组织法》办法.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民会议出席与表决。按采用的参加方式计算应计总人数，会议须有过半数出席，决定须经出席人过半数通过。 -/
def meetingDecisionPasses (eligible present votesFor : Nat) : Bool :=
  decide (present ≤ eligible ∧ votesFor ≤ present ∧ eligible < 2 * present ∧ present < 2 * votesFor)

theorem halfAttendanceCannotPass (eligible votesFor : Nat) :
    meetingDecisionPasses eligible (2 * votesFor) votesFor = false := by
  simp [meetingDecisionPasses]

example : meetingDecisionPasses 10 6 4 = true := by decide
example : meetingDecisionPasses 10 5 5 = false := by decide
example : meetingDecisionPasses 10 6 3 = false := by decide
```

</details>

> 第十九条　居民会议由居民委员会召集和主持，每年至少召开一次。有五分之一以上的十八周岁以上的居民、五分之一以上的户或者三分之一以上的居民小组提议，应随时召集居民会议。涉及全体居民利益的重要问题，居民委员会必须提请居民会议讨论决定。\

[第 19 条 · 提议召集居民会议 · 查看 Lean 形式化](黑龙江省实施《中华人民共和国城市居民委员会组织法》办法.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提议召集居民会议。年满十八周岁居民或住户达到五分之一，或居民小组达到三分之一时，应随时召集居民会议。 -/
def conveningPetition (adultTotal adultPetitions householdTotal householdPetitions
    groupTotal groupPetitions : Nat) : Bool :=
  decide (0 < adultTotal ∧ adultTotal ≤ 5 * adultPetitions) ||
    decide (0 < householdTotal ∧ householdTotal ≤ 5 * householdPetitions) ||
    decide (0 < groupTotal ∧ groupTotal ≤ 3 * groupPetitions)

theorem groupThresholdSuffices (adults adultVotes households householdVotes groups groupVotes : Nat)
    (positive : 0 < groups) (threshold : groups ≤ 3 * groupVotes) :
    conveningPetition adults adultVotes households householdVotes groups groupVotes = true := by
  simp [conveningPetition, positive, threshold]

example : conveningPetition 100 0 30 0 9 3 = true := by decide
example : conveningPetition 100 19 30 5 9 2 = false := by decide
```

</details>

### [黑龙江省实施《中华人民共和国教师法》条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080)

国家库快照版本 4028abcc6127779301612840fc840080。

> 第五条　高等学校、中等专业学校、技工学校及依法设立的民办学校对本校的教师进行自主管理。有条件的中小学校经县级以上人民政府教育行政部门批准，对教师的聘任、考核、奖惩、培训等进行自主管理;不具备条件的中小学校教师的管理工作由县级人民政府教育行政部门负责。成人学校及其他教育机构参照前款规定办理。\

[第 5 条 · 具备条件的中小学 · 查看 Lean 形式化](黑龙江省实施《中华人民共和国教师法》条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具备条件的中小学。经县级以上教育行政部门批准，可自主管理聘任、考核、奖惩和培训。 -/
def mayManageTeachers (eligible approvedByEducationAuthority : Bool) : Bool :=
  eligible && approvedByEducationAuthority

theorem selfManagementRequiresApproval (eligible approved : Bool)
    (h : mayManageTeachers eligible approved = true) : approved = true := by
  cases approved <;> simp [mayManageTeachers] at *

example : mayManageTeachers true true = true := by decide
example : mayManageTeachers true false = false := by decide
```

</details>

> 第十九条　教师培养与培训所需经费，按教师工资总额百分之二的比例安排，各级人民政府应予以保证。\
> 每年应从城乡教育费附加中提取百分之十以上用于教师培训。社会力量举办的学校，教师培训所需经费由办学者负责。任何部门和学校不得侵占、挪用教师培训经费。\

[第 19 条 · 教师培训经费 · 查看 Lean 形式化](黑龙江省实施《中华人民共和国教师法》条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教师培训经费。工资总额按百分之二安排培养培训经费，每年教育费附加至少提取百分之十用于培训。 -/
def fundingMeetsRatios (wages allocation surcharge training : Nat) : Prop :=
  allocation * 100 = wages * 2 ∧ surcharge * 10 ≤ training * 100

theorem teacherFundingAtThresholds (wageUnit surchargeUnit : Nat) :
    fundingMeetsRatios (wageUnit * 100) (wageUnit * 2)
      (surchargeUnit * 100) (surchargeUnit * 10) := by
  unfold fundingMeetsRatios
  constructor <;> simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

example : fundingMeetsRatios 1000 20 200 20 := by
  unfold fundingMeetsRatios
  decide

example : ¬ fundingMeetsRatios 1000 20 200 19 := by
  unfold fundingMeetsRatios
  decide
```

</details>

### [黑龙江省实施《中华人民共和国红十字会法》条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0)

国家库快照版本 4028abcc61277793016127d25fa611c0。

> 第三条　本省境内的中华人民共和国公民，承认中国红十字会章程并缴纳会费的，可以自愿加入红十字会。 \

[第 3 条 · 红十字会个人入会资格 · 查看 Lean 形式化](黑龙江省实施《中华人民共和国红十字会法》条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红十字会个人入会资格。本省境内的中国公民承认中国红十字会章程并缴纳会费，可以自愿入会。 -/
def membershipEligible (inProvince chineseCitizen acceptsCharter paidDues : Bool) : Bool :=
  inProvince && chineseCitizen && (acceptsCharter && paidDues)

theorem membership_requires_charter_and_dues {inProvince chineseCitizen acceptsCharter paidDues : Bool}
    (eligible : membershipEligible inProvince chineseCitizen acceptsCharter paidDues = true) :
    acceptsCharter = true ∧ paidDues = true := by
  simp [membershipEligible] at eligible
  exact eligible.2

example : membershipEligible true true true true = true := rfl
example : membershipEligible true true true false = false := rfl
```

</details>

> 第十一条　地方各级红十字会兴办与其宗旨相符的社会福利事业，人民政府及有关部门应当给予扶持。\
> 前款规定的社会福利事业单位，按照国家税法的有关规定，可享受减、免税待遇。\

[第 11 条 · 红十字会兴办社会福利事业的扶持和税收待遇 · 查看 Lean 形式化](黑龙江省实施《中华人民共和国红十字会法》条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红十字会兴办社会福利事业的扶持和税收待遇。地方红十字会兴办与宗旨相符的社会福利事业应获政府及有关部门扶持，相关事业单位的减免税待遇依国家税法。 -/
def eligibleForWelfareSupport (localRedCrossProject alignedWithMission : Bool) : Bool :=
  localRedCrossProject && alignedWithMission

def eligibleForWelfareTaxRelief (localRedCrossProject alignedWithMission meetsNationalTaxLaw : Bool) : Bool :=
  eligibleForWelfareSupport localRedCrossProject alignedWithMission && meetsNationalTaxLaw

theorem support_does_not_remove_tax_requirements {localRedCrossProject alignedWithMission : Bool}
    (supported : eligibleForWelfareSupport localRedCrossProject alignedWithMission = true) :
    eligibleForWelfareTaxRelief localRedCrossProject alignedWithMission false = false := by
  simp [eligibleForWelfareTaxRelief, supported]

example : eligibleForWelfareTaxRelief true true true = true := rfl
example : eligibleForWelfareTaxRelief true true false = false := rfl
```

</details>

### [黑龙江省审计条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2)

索引公布日 2002-06-13，施行日 2002-09-01。

> 第二十条　审计机关对国有企业的资产、负债、损益，依法进行监督。审计机关对与国计民生有重大关系的国有企业，接受财政补贴较多或者亏损数额较大的国有企业，本级人民政府指定的其他国有企业以及国有资产占控股地位或者主导地位的企业的资产、负债、损益情况，依法有计划地进行审计监督。\
> 国有资产占控股地位或者主导地位的企业，包括国有资本占企业资本总额50%以上的企业和国有资本占企业资本总额不足50%但是国有资产投资者实质上拥有控制权的企业。\

[第 20 条 · 国有资产控股或主导的认定 · 查看 Lean 形式化](黑龙江省审计条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有资产控股或主导的认定。国有资本占资本总额至少一半，或者低于一半但国有资产投资者拥有实际控制权 -/
def stateCapitalControl (stateCapital totalCapital : Nat)
    (actualControl : Prop) : Prop :=
  0 < totalCapital ∧
    (totalCapital ≤ 2 * stateCapital ∨
      (2 * stateCapital < totalCapital ∧ actualControl))

theorem stateCapitalControlIff (stateCapital totalCapital : Nat)
    (actualControl : Prop) (positive : 0 < totalCapital) :
    stateCapitalControl stateCapital totalCapital actualControl ↔
      totalCapital ≤ 2 * stateCapital ∨ actualControl := by
  unfold stateCapitalControl
  constructor
  · rintro ⟨_, majority | ⟨_, control⟩⟩
    · exact Or.inl majority
    · exact Or.inr control
  · intro eligible
    refine ⟨positive, ?_⟩
    by_cases majority : totalCapital ≤ 2 * stateCapital
    · exact Or.inl majority
    · have below : 2 * stateCapital < totalCapital := by omega
      exact Or.inr ⟨below, eligible.resolve_left majority⟩

example : stateCapitalControl 50 100 False := by
  unfold stateCapitalControl
  decide

example : stateCapitalControl 49 100 True := by
  unfold stateCapitalControl
  decide

example : ¬ stateCapitalControl 49 100 False := by
  unfold stateCapitalControl
  decide
```

</details>

> 第三十六条　审计机关认为被审计单位所执行的上级主管部门的有关财政收支、财务收支的规定与法律、法规相抵触的，应当建议有关主管部门纠正;有关主管部门不予纠正的，审计机关应当提请有权处理的机关依法处理。有权处理的机关应当在接到提请书之日起10日内，将处理结果报给提请的审计机关。\

[第 36 条 · 提请机关处理后的反馈期限 · 查看 Lean 形式化](黑龙江省审计条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提请机关处理后的反馈期限。有权处理的机关从收到提请书起十日内向提请的审计机关报告处理结果 -/
def auditReferralWindow (receivedDay reportDay : Nat) : Prop :=
  receivedDay ≤ reportDay ∧ reportDay ≤ receivedDay + 10

theorem auditReferralWindowIff (receivedDay reportDay : Nat) :
    auditReferralWindow receivedDay reportDay ↔
      ∃ elapsed : Nat, elapsed ≤ 10 ∧ reportDay = receivedDay + elapsed := by
  unfold auditReferralWindow
  constructor
  · rintro ⟨_, _⟩
    exact ⟨reportDay - receivedDay, by omega, by omega⟩
  · rintro ⟨elapsed, _, rfl⟩
    omega

example : auditReferralWindow 12 22 := by
  unfold auditReferralWindow
  decide

example : ¬ auditReferralWindow 12 23 := by
  unfold auditReferralWindow
  decide
```

</details>

### [黑龙江省民族乡条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492)

国家库快照版本 4028abcc612777930161288e39064492。

> 第二条　民族乡以一个或两个以上少数民族聚居区为基础建立。\
> 建立民族乡，少数民族人口比例一般应占全乡总人口的百分之三十以上，特殊情况可低于这个比例。建立民族乡应按有关规定履行审批手续。民族乡的名称，按照地方名称、民族名称、行政地位的顺序组成。\

[第 2 条 · 建立民族乡的聚居区基础、人口比例和审批 · 查看 Lean 形式化](黑龙江省民族乡条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建立民族乡的聚居区基础、人口比例和审批。至少一个少数民族聚居区为基础，少数民族比例通常达到30%，特殊情况可低于30%，且仍须履行审批手续。 -/
def ethnicTownshipConditions (areas minorityPopulation totalPopulation : Nat)
    (special approved : Bool) : Prop :=
  0 < areas ∧ 0 < totalPopulation ∧ minorityPopulation ≤ totalPopulation ∧
    (30 * totalPopulation ≤ 100 * minorityPopulation ∨ special = true) ∧ approved = true

theorem ethnicTownshipNeedsApproval (areas minorityPopulation totalPopulation : Nat)
    (special approved : Bool)
    (h : ethnicTownshipConditions areas minorityPopulation totalPopulation special approved) :
    approved = true := h.2.2.2.2

example : ethnicTownshipConditions 1 29 100 true true := by
  unfold ethnicTownshipConditions
  decide

example : ¬ ethnicTownshipConditions 1 29 100 false true := by
  unfold ethnicTownshipConditions
  decide

example : ¬ ethnicTownshipConditions 1 30 100 true false := by
  unfold ethnicTownshipConditions
  decide
```

</details>

> 第十条　民族乡人民政府设乡长、副乡长。民族乡乡长应由建立民族乡的少数民族公民担任，副乡长中应至少有一名建乡民族的公民担任。\

[第 10 条 · 民族乡人民政府乡长和副乡长人选 · 查看 Lean 形式化](黑龙江省民族乡条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民族乡人民政府乡长和副乡长人选。乡长应为建乡民族公民，副乡长中至少有一名建乡民族公民。 -/
def ethnicTownshipLeadership (headFromFoundingEthnicity : Bool)
    (deputiesFromFoundingEthnicity : List Bool) : Bool :=
  headFromFoundingEthnicity && deputiesFromFoundingEthnicity.any id

theorem emptyDeputiesDoNotQualify (headFromFoundingEthnicity : Bool) :
    ethnicTownshipLeadership headFromFoundingEthnicity [] = false := by
  cases headFromFoundingEthnicity <;> rfl

example : ethnicTownshipLeadership true [false, true] = true := rfl

example : ethnicTownshipLeadership false [true] = false := rfl

example : ethnicTownshipLeadership true [false, false] = false := rfl
```

</details>

> 第十一条　民族乡的编制，应略多于同等规模的一般乡。\
> 民族乡人民政府工作人员中，少数民族应占百分之三十以上，特殊情况经批准可低于百分之三十。\

[第 11 条 · 民族乡人民政府工作人员中少数民族比例 · 查看 Lean 形式化](黑龙江省民族乡条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民族乡人民政府工作人员中少数民族比例。少数民族比例达到30%即可满足该比例要求；低于30%须有特殊情况并经批准。 -/
def ethnicTownshipStaffRatio (minorityStaff totalStaff : Nat)
    (special approved : Bool) : Prop :=
  0 < totalStaff ∧ minorityStaff ≤ totalStaff ∧
    (30 * totalStaff ≤ 100 * minorityStaff ∨ (special = true ∧ approved = true))

theorem unapprovedStaffingNeedsThreshold (minorityStaff totalStaff : Nat) (special : Bool)
    (h : ethnicTownshipStaffRatio minorityStaff totalStaff special false) :
    30 * totalStaff ≤ 100 * minorityStaff := by
  rcases h.2.2 with meets | ⟨_, approval⟩
  · exact meets
  · contradiction

example : ethnicTownshipStaffRatio 3 10 false false := by
  unfold ethnicTownshipStaffRatio
  decide

example : ethnicTownshipStaffRatio 2 10 true true := by
  unfold ethnicTownshipStaffRatio
  decide

example : ¬ ethnicTownshipStaffRatio 2 10 true false := by
  unfold ethnicTownshipStaffRatio
  decide
```

</details>

### [黑龙江省民族教育条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249)

索引公布日 2015-06-19，施行日 2015-06-19。

> 第九条　民族学校、民族班(以下统称民族学校)的设置、撤并，应当经县级以上人民政府批准，并报省、市(地)人民政府(行署)教育行政部门备案。\
> 民族学校的名称按照地方名称加民族名称、学校类别名称的顺序组成。\
> 民族学校的主要行政领导一般应当由相应的少数民族公民担任。\

[第 9 条 · 民族学校和民族班的设置、撤并程序 · 查看 Lean 形式化](黑龙江省民族教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民族学校和民族班的设置、撤并程序。设置或撤并须有县级以上人民政府批准，并向省与市（地）教育行政部门备案。 -/
def schoolProcedure (countyOrHigherApproval provincialFiling municipalFiling : Bool) : Bool :=
  countyOrHigherApproval && provincialFiling && municipalFiling

theorem school_filing_required (approval provincial municipal : Bool)
    (h : schoolProcedure approval provincial municipal = true) :
    provincial = true ∧ municipal = true := by
  cases approval <;> cases provincial <;> cases municipal <;> simp_all [schoolProcedure]

example : schoolProcedure true true true = true := rfl
example : schoolProcedure true true false = false := rfl
```

</details>

> 第二十三条　省人民政府每年应当拨出专项资金，用于发展民族教育事业。\
> 市(地)人民政府(行署)和民族学校较多、民族教育任务较重的县(市、区)人民政府应当设立民族教育专项补助经费，对少数民族教育给予专项扶持。\

[第 23 条 · 市（地）与县（市、区）的民族教育专项补助经费 · 查看 Lean 形式化](黑龙江省民族教育条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市（地）与县（市、区）的民族教育专项补助经费。市（地）政府应设专项补助经费。县级政府在民族学校较多、民族教育任务较重两个条件同时具备时应设立。 -/
def specialSubsidyRequired (isPrefectural manySchools heavyEducationWorkload : Bool) : Bool :=
  isPrefectural || (manySchools && heavyEducationWorkload)

theorem county_subsidy_requires_both (schools workload : Bool) :
    specialSubsidyRequired false schools workload = true ↔
      schools = true ∧ workload = true := by
  cases schools <;> cases workload <;> decide

example : specialSubsidyRequired true false false = true := rfl
example : specialSubsidyRequired false true true = true := rfl
example : specialSubsidyRequired false true false = false := rfl
```

</details>

### [黑龙江省汉语言文字应用管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4)

国家库快照版本 4028abcc612777930161284cf0080bb4。

> 第十二条　因公共服务需要，招牌、广告、告示、标志牌等使用外国文字或者少数民族文字时，应当同时使用规范汉字。\

[第 12 条 · 公共服务标牌等 · 查看 Lean 形式化](黑龙江省汉语言文字应用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共服务标牌等。公共服务需要下使用外国文字或少数民族文字时，须并用规范汉字。 -/
def parallelUseRequired (publicService publicSign foreignScript minorityScript : Bool) : Bool :=
  publicService && publicSign && (foreignScript || minorityScript)

theorem minorityScriptTriggersParallelUse (foreignScript : Bool) :
    parallelUseRequired true true foreignScript true = true := by
  cases foreignScript <;> rfl

example : parallelUseRequired true true false true = true := rfl
example : parallelUseRequired false true true false = false := rfl
```

</details>

> 第十六条　下列情况可以使用方言:\
> （一）国家机关的工作人员执行公务时确需使用的;\
> （二）戏曲、影视等艺术形式中需要使用的;\
> （三）出版、教学、研究中确需使用的。\

[第 16 条 · 国家机关工作人员执行公务使用方言 · 查看 Lean 形式化](黑龙江省汉语言文字应用管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家机关工作人员执行公务使用方言。执行公务且确需使用方言时，国家机关工作人员可以使用方言。 -/
def officialDialectPermitted (stateOrganStaff onOfficialDuty dialectNecessary : Bool) : Bool :=
  stateOrganStaff && onOfficialDuty && dialectNecessary

theorem necessaryOfficialDialectUsePermitted (staff duty necessary : Bool)
    (hStaff : staff = true) (hDuty : duty = true) (hNecessary : necessary = true) :
    officialDialectPermitted staff duty necessary = true := by
  simp [officialDialectPermitted, hStaff, hDuty, hNecessary]

example : officialDialectPermitted true true true = true := rfl
example : officialDialectPermitted true true false = false := rfl
```

</details>

> 第三十二条　当事人对行政处罚决定不服的，可以依法申请行政复议或提起行政诉讼。\
> 当事人逾期不申请复议，不提起诉讼，又不履行处罚决定的，由做出处罚决定的机关申请人民法院强制执行。

[第 32 条 · 处罚决定机关申请法院强制执行 · 查看 Lean 形式化](黑龙江省汉语言文字应用管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚决定机关申请法院强制执行。当事人逾期未申请复议、未提起诉讼且未履行处罚决定时，由决定机关申请人民法院强制执行。 -/
def agencyAppliesForCourtEnforcement
    (periodExpired reviewRequested litigationFiled penaltyPerformed : Bool) : Bool :=
  periodExpired && !reviewRequested && !litigationFiled && !penaltyPerformed

theorem litigationPrecludesThisEnforcementGround (expired review performed : Bool) :
    agencyAppliesForCourtEnforcement expired review true performed = false := by
  simp [agencyAppliesForCourtEnforcement]

example : agencyAppliesForCourtEnforcement true false false false = true := rfl
example : agencyAppliesForCourtEnforcement true false true false = false := rfl
```

</details>

### [黑龙江省科学技术协会条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7)

国家库快照版本 4028abcc61277793016127e6928c25b7。

> 第十一条　科协对违反法律、法规，侵犯科学技术工作者及科学技术社会团体合法权益的行为，有权建议行为发生单位或有关部门认真处理。县级以上科协（含县级，下同）对侵犯科学技术工作者及其团体合法权益的行为可以参与调查并提出处理意见。\

[第 11 条 · 科协参与权益侵害调查 · 查看 Lean 形式化](黑龙江省科学技术协会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科协参与权益侵害调查。县级以上科协可参与调查科技工作者及其团体合法权益遭受侵害的行为。 -/
def mayInvestigate (countyOrAbove infringesProtectedRights : Bool) : Bool :=
  countyOrAbove && infringesProtectedRights

theorem mayInvestigate_of_countyLevel_and_infringement
    (countyOrAbove infringesProtectedRights : Bool)
    (level : countyOrAbove = true) (infringement : infringesProtectedRights = true) :
    mayInvestigate countyOrAbove infringesProtectedRights = true := by
  simp [mayInvestigate, level, infringement]

example : mayInvestigate true true = true := by decide
example : mayInvestigate false true = false := by decide
example : mayInvestigate true false = false := by decide
```

</details>

> 第十五条　科协基层组织和各级学会的专职工作人员，应当享受其所在单位同级同类工作人员的同等待遇。\
> 科协、学会兼职工作人员的所在单位，应当将兼职人员从事科协、学会工作的实绩视为其本职工作的业绩，他们的行政职务晋升、专业技术职务评聘和工资福利、社会保险等待遇与其他工作人员同等对待。 \
> 县级以上科协机关的专职工作人员，可以评定技术职务任职资格。\

[第 15 条 · 科协机关专职人员任职资格 · 查看 Lean 形式化](黑龙江省科学技术协会条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科协机关专职人员任职资格。县级以上科协机关的专职工作人员可以评定技术职务任职资格。 -/
def mayAssessTechnicalQualification (countyOrAboveAssociationOffice fullTime : Bool) : Bool :=
  countyOrAboveAssociationOffice && fullTime

theorem mayAssessTechnicalQualification_of_countyLevel_and_fullTime
    (countyOrAboveAssociationOffice fullTime : Bool)
    (office : countyOrAboveAssociationOffice = true) (staff : fullTime = true) :
    mayAssessTechnicalQualification countyOrAboveAssociationOffice fullTime = true := by
  simp [mayAssessTechnicalQualification, office, staff]

example : mayAssessTechnicalQualification true true = true := by decide
example : mayAssessTechnicalQualification true false = false := by decide
example : mayAssessTechnicalQualification false true = false := by decide
```

</details>

### [黑龙江省职业教育条例](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32)

索引公布日 2018-06-28，施行日 2018-06-28。

> 第十七条　行业组织和企业、事业单位可以根据自身的特点和条件，通过举办、联合举办或者委托职业学校、职业培训机构实施职业教育。\
> 联合办学或者委托办学的，应当签订合同，明确经费、师资、设施、专业设置、教学管理和毕业生录（聘）用等内容。\

[第 17 条 · 第二款，联合办学或委托办学的合同要求 · 查看 Lean 形式化](黑龙江省职业教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，联合办学或委托办学的合同要求。联合办学或委托办学应签订合同，并明确经费、师资、设施、专业设置、教学管理和毕业生录（聘）用。 -/
def article17ContractCompliant
    (joint entrusted signed funding teachers facilities programs management hiring : Bool) : Bool :=
  !(joint || entrusted) ||
    (signed && funding && teachers && facilities && programs && management && hiring)

theorem jointContractNeedsGraduateHiring
    (entrusted signed funding teachers facilities programs management : Bool) :
    article17ContractCompliant true entrusted signed funding teachers facilities programs management false =
      false := by
  simp [article17ContractCompliant]

example : article17ContractCompliant false true true true true true true true true = true := by decide
example : article17ContractCompliant false true false true true true true true true = false := by decide
```

</details>

> 第三十四条　职业学校和职业培训机构举办者应当按照学生人数平均经费标准足额拨付职业教育经费，具体标准由省教育行政部门会同省财政部门制定。\

[第 34 条 · 举办者按学生人数和适用生均标准足额拨付 · 查看 Lean 形式化](黑龙江省职业教育条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举办者按学生人数和适用生均标准足额拨付。以同一经费单位表示生均标准和实拨金额，足额拨付要求实拨金额至少达到学生人数乘以标准。 -/
def article34AllocationSufficient (students perStudent allocated : Nat) : Prop :=
  students * perStudent ≤ allocated

theorem exactPerStudentAllocationIsSufficient (students perStudent : Nat) :
    article34AllocationSufficient students perStudent (students * perStudent) :=
  Nat.le_refl _

example : article34AllocationSufficient 120 500 60000 := by
  unfold article34AllocationSufficient
  decide
example : ¬ article34AllocationSufficient 120 500 59999 := by
  unfold article34AllocationSufficient
  decide
```

</details>

### [黑龙江省边境经济合作区管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748)

国家库快照版本 4028abcc61277793016127d851121748。

> 第十五条　在合作区投资经营可以采取下列方式:\
> （一）外商独资、中外合资、中外合作经营;\
> （二）国有、集体、个体、私营经济组织独资、合资、股份制以及股份合作制经营;\
> （三）租赁、委托经营;\
> （四）来料加工、来样加工、来件装配和补偿贸易;\
> （五）购买合作区的债券和股票;\
> （六）法律、法规允许的其他经营方式。\

[第 15 条 · 合作区投资经营方式 · 查看 Lean 形式化](黑龙江省边境经济合作区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合作区投资经营方式。本条列举投资经营方式，并允许法律、法规准许的其他经营方式。 -/
inductive InvestmentMode where
  | foreignInvestment | domesticOrganization | leaseOrEntrustment
  | processingOrCompensationTrade | zoneBondsOrShares | other
  deriving DecidableEq

def allowedInvestmentMode (mode : InvestmentMode) (otherAllowedByLaw : Bool) : Bool :=
  match mode with
  | .other => otherAllowedByLaw
  | _ => true

theorem otherInvestmentMode (otherAllowedByLaw : Bool) :
    allowedInvestmentMode .other otherAllowedByLaw = otherAllowedByLaw := rfl

example : allowedInvestmentMode .zoneBondsOrShares false = true := rfl
example : allowedInvestmentMode .other false = false := rfl
```

</details>

> 第十六条　在合作区兴办企业应当向管委会提出申请，经国家规定的审查批准机关批准后，到工商行政管理部门办理营业执照。\

[第 16 条 · 在合作区兴办企业 · 查看 Lean 形式化](黑龙江省边境经济合作区管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在合作区兴办企业。依次向管委会提出申请，经国家规定的审查批准机关批准，再向工商行政管理部门办理营业执照。 -/
def licensePrerequisites (appliedToCommittee approvedByCompetentAuthority : Bool) : Bool :=
  appliedToCommittee && approvedByCompetentAuthority

theorem approvalRequired (appliedToCommittee : Bool) :
    licensePrerequisites appliedToCommittee false = false := by
  cases appliedToCommittee <;> rfl

example : licensePrerequisites true true = true := rfl
example : licensePrerequisites false true = false := rfl
example : licensePrerequisites true false = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [黑龙江省人口与计划生育条例](原文/黑龙江省人口与计划生育条例.md) | [法源](https://www.tangyuan.gov.cn/tyx/c101951/202203/c04_269390.shtml) | 50 | [34](黑龙江省人口与计划生育条例.lean#L17) · [49](黑龙江省人口与计划生育条例.lean#L33) |
| [黑龙江省企业事业单位公开管理条例](原文/黑龙江省企业事业单位公开管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e63ab7255b) | 17 | [第 3 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [8](黑龙江省企业事业单位公开管理条例.lean#L11) · [9](黑龙江省企业事业单位公开管理条例.lean#L37) · [10](黑龙江省企业事业单位公开管理条例.lean#L56) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L292) · [15](黑龙江省企业事业单位公开管理条例.lean#L77) · [第 16 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 17 条 · 施行日](条文补录14201.lean#L160) |
| [黑龙江省体育场所管理条例](原文/黑龙江省体育场所管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748) | 29 | [第 4 条 · 义务](行为规范001.lean#L112) · [第 7 条 · 义务](行为规范001.lean#L116) · [8](黑龙江省体育场所管理条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L120) · [17](黑龙江省体育场所管理条例.lean#L27) · [第 19 条 · 义务](行为规范001.lean#L124) · [第 21 条 · 义务](行为规范001.lean#L128) · [第 22 条 · 义务](行为规范001.lean#L132) |
| [黑龙江省农村合作经济承包合同管理条例](原文/黑龙江省农村合作经济承包合同管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69) | 27 | [10](黑龙江省农村合作经济承包合同管理条例.lean#L11) · [18](黑龙江省农村合作经济承包合同管理条例.lean#L28) · [19](黑龙江省农村合作经济承包合同管理条例.lean#L44) · [20](黑龙江省农村合作经济承包合同管理条例.lean#L60) · [第 27 条 · 施行日](条文补录14201.lean#L317) |
| [黑龙江省唐渤海国上京龙泉府遗址保护条例](原文/黑龙江省唐渤海国上京龙泉府遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad) | 33 | [第 5 条 · 义务](行为规范001.lean#L357) · [第 8 条 · 义务](行为规范001.lean#L361) · [10](黑龙江省唐渤海国上京龙泉府遗址保护条例.lean#L11) · [25](黑龙江省唐渤海国上京龙泉府遗址保护条例.lean#L32) · [第 33 条 · 施行日](条文补录14201.lean#L485) |
| [黑龙江省国防教育条例](原文/黑龙江省国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c668a10734) | 25 | [3](黑龙江省国防教育条例.lean#L11) · [15](黑龙江省国防教育条例.lean#L26) · [18](黑龙江省国防教育条例.lean#L50) |
| [黑龙江省城市民族工作条例](原文/黑龙江省城市民族工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd) | 34 | [9](黑龙江省城市民族工作条例.lean#L11) · [10](黑龙江省城市民族工作条例.lean#L30) · [25](黑龙江省城市民族工作条例.lean#L48) · [32](黑龙江省城市民族工作条例.lean#L64) · [第 34 条 · 施行日](条文补录14201.lean#L583) |
| [黑龙江省失业保险条例](原文/黑龙江省失业保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b) | 51 | [第 4 条 · 义务](行为规范001.lean#L442) · [第 6 条 · 义务](行为规范001.lean#L446) · [第 12 条 · 义务](行为规范001.lean#L450) · [第 23 条 · 制定编制主体](条文补录2201.lean#L584) · [24](黑龙江省失业保险条例.lean#L11) · [27](黑龙江省失业保险条例.lean#L30) · [第 31 条 · 明示前提的承办核对](条文补录10601.lean#L233) · [第 49 条 · 追责前提及认定核对](条文补录13701.lean#L443) · [第 51 条 · 施行日](条文补录14201.lean#L656) |
| [黑龙江省实施《中华人民共和国义务教育法》条例](原文/黑龙江省实施《中华人民共和国义务教育法》条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837c4707748) | 46 | [第 4 条 · 义务](行为规范001.lean#L488) · [第 24 条 · 义务](行为规范001.lean#L492) · [30](黑龙江省实施《中华人民共和国义务教育法》条例.lean#L11) · [第 36 条 · 禁止](行为规范001.lean#L496) · [38](黑龙江省实施《中华人民共和国义务教育法》条例.lean#L31) · [第 46 条 · 施行日](条文补录14201.lean#L698) |
| [黑龙江省实施《中华人民共和国公益事业捐赠法》办法](原文/黑龙江省实施《中华人民共和国公益事业捐赠法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659) | 32 | [第 3 条 · 义务](行为规范001.lean#L534) · [10](黑龙江省实施《中华人民共和国公益事业捐赠法》办法.lean#L11) · [14](黑龙江省实施《中华人民共和国公益事业捐赠法》办法.lean#L28) · [第 32 条 · 施行日](条文补录14201.lean#L726) |
| [黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法](原文/黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc) | 26 | [10](黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法.lean#L11) · [12](黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法.lean#L36) · [21](黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法.lean#L54) |
| [黑龙江省实施《中华人民共和国城市居民委员会组织法》办法](原文/黑龙江省实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b) | 29 | [6](黑龙江省实施《中华人民共和国城市居民委员会组织法》办法.lean#L11) · [10](黑龙江省实施《中华人民共和国城市居民委员会组织法》办法.lean#L27) · [17](黑龙江省实施《中华人民共和国城市居民委员会组织法》办法.lean#L42) · [19](黑龙江省实施《中华人民共和国城市居民委员会组织法》办法.lean#L60) |
| [黑龙江省实施《中华人民共和国教师法》条例](原文/黑龙江省实施《中华人民共和国教师法》条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080) | 37 | [5](黑龙江省实施《中华人民共和国教师法》条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L541) · [19](黑龙江省实施《中华人民共和国教师法》条例.lean#L26) · [第 37 条 · 施行日](条文补录14201.lean#L768) |
| [黑龙江省实施《中华人民共和国红十字会法》条例](原文/黑龙江省实施《中华人民共和国红十字会法》条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0) | 24 | [3](黑龙江省实施《中华人民共和国红十字会法》条例.lean#L11) · [11](黑龙江省实施《中华人民共和国红十字会法》条例.lean#L28) · [第 21 条 · 禁止](行为规范001.lean#L548) · [第 24 条 · 施行日](条文补录14201.lean#L810) |
| [黑龙江省审计条例](原文/黑龙江省审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2) | 56 | [第 7 条 · 义务](行为规范001.lean#L555) · [第 8 条 · 义务](行为规范001.lean#L559) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L852) · [20](黑龙江省审计条例.lean#L11) · [36](黑龙江省审计条例.lean#L51) · [第 38 条 · 义务](行为规范001.lean#L563) · [第 44 条 · 义务](行为规范001.lean#L567) · [第 55 条 · 追责前提及认定核对](条文补录13701.lean#L533) · [第 56 条 · 施行日](条文补录14201.lean#L824) |
| [黑龙江省民族乡条例](原文/黑龙江省民族乡条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492) | 39 | [2](黑龙江省民族乡条例.lean#L11) · [10](黑龙江省民族乡条例.lean#L39) · [11](黑龙江省民族乡条例.lean#L58) · [第 39 条 · 施行日](条文补录14201.lean#L1023) |
| [黑龙江省民族教育条例](原文/黑龙江省民族教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249) | 37 | [第 6 条 · 义务](行为规范001.lean#L617) · [第 7 条 · 义务](行为规范001.lean#L621) · [第 8 条 · 义务](行为规范001.lean#L625) · [9](黑龙江省民族教育条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L629) · [第 22 条 · 义务](行为规范001.lean#L633) · [23](黑龙江省民族教育条例.lean#L29) · [第 27 条 · 义务](行为规范001.lean#L637) · [第 28 条 · 义务](行为规范001.lean#L641) · [第 29 条 · 义务](行为规范001.lean#L645) · [第 30 条 · 义务](行为规范001.lean#L649) · [第 31 条 · 义务](行为规范001.lean#L653) · [第 32 条 · 义务](行为规范001.lean#L657) · [第 33 条 · 义务](行为规范001.lean#L661) · [第 37 条 · 施行日](条文补录14201.lean#L1037) |
| [黑龙江省汉语言文字应用管理条例](原文/黑龙江省汉语言文字应用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4) | 33 | [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [12](黑龙江省汉语言文字应用管理条例.lean#L11) · [16](黑龙江省汉语言文字应用管理条例.lean#L26) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L787) · [第 28 条 · 阶段义务](条文补录501.lean#L769) · [32](黑龙江省汉语言文字应用管理条例.lean#L45) · [第 33 条 · 施行日](条文补录14201.lean#L1121) |
| [黑龙江省科学技术协会条例](原文/黑龙江省科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7) | 24 | [11](黑龙江省科学技术协会条例.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L942) · [15](黑龙江省科学技术协会条例.lean#L29) · [第 19 条 · 义务](行为规范001.lean#L946) · [第 21 条 · 义务](行为规范001.lean#L950) · [第 24 条 · 施行日](条文补录14201.lean#L1289) |
| [黑龙江省职业教育条例](原文/黑龙江省职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32) | 47 | [第 7 条 · 义务](行为规范002.lean#L12) · [第 8 条 · 义务](行为规范002.lean#L16) · [第 12 条 · 义务](行为规范002.lean#L20) · [第 16 条 · 义务](行为规范002.lean#L24) · [17](黑龙江省职业教育条例.lean#L11) · [第 19 条 · 义务](行为规范002.lean#L28) · [第 20 条 · 义务](行为规范002.lean#L32) · [第 21 条 · 义务](行为规范002.lean#L36) · [第 29 条 · 义务](行为规范002.lean#L40) · [第 31 条 · 义务](行为规范002.lean#L44) · [第 32 条 · 义务](行为规范002.lean#L48) · [第 33 条 · 义务](行为规范002.lean#L52) · [34](黑龙江省职业教育条例.lean#L31) · [第 35 条 · 义务](行为规范002.lean#L56) · [第 39 条 · 义务](行为规范002.lean#L60) · [第 47 条 · 施行日](条文补录14201.lean#L1359) |
| [黑龙江省边境经济合作区管理条例](原文/黑龙江省边境经济合作区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748) | 28 | [第 14 条 · 办理程度核对](条文补录2501.lean#L650) · [15](黑龙江省边境经济合作区管理条例.lean#L11) · [16](黑龙江省边境经济合作区管理条例.lean#L38) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L311) · [第 24 条 · 义务](行为规范002.lean#L67) · [第 26 条 · 行使条件与完整事项](条文补录2101.lean#L1039) · [第 28 条 · 施行日](条文补录14202.lean#L28) |
| [中国（黑龙江）自由贸易试验区条例](原文/中国（黑龙江）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 法律行政法规转致](条文补录1001.lean#L13) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 6 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 7 条 · 层级职责核对](条文补录4701.lean#L13) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 9 条 · 义务](行为规范002.lean#L133) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 11 条 · 义务](行为规范002.lean#L137) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 13 条 · 办理管理主体](条文补录2201.lean#L12) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 16 条 · 义务](行为规范002.lean#L141) · [第 18 条 · 义务](行为规范002.lean#L145) · [第 19 条 · 义务](行为规范002.lean#L149) · [第 20 条 · 鼓励事项](条文补录1501.lean#L12) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 22 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 24 条 · 制定文件](条文补录1601.lean#L38) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 26 条 · 义务](行为规范002.lean#L153) · [第 28 条 · 规定要求核对](条文补录1401.lean#L13) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 30 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 31 条 · 支持事项](条文补录1501.lean#L26) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 36 条 · 义务](行为规范002.lean#L157) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 39 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 40 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 44 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 46 条 · 义务](行为规范002.lean#L161) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 48 条 · 支持事项](条文补录1501.lean#L40) · [第 49 条 · 施行日](条文补录001.lean#L14) |
| [黑龙江省专利保护条例](原文/黑龙江省专利保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 义务](行为规范002.lean#L168) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 7 条 · 鼓励事项](条文补录1501.lean#L54) · [第 8 条 · 鼓励事项](条文补录1501.lean#L68) · [第 11 条 · 列举情形之一](条文补录301.lean#L30) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 14 条 · 任一情形](条文补录001.lean#L27) · [第 15 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 16 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 17 条 · 办理管理主体](条文补录2201.lean#L25) · [第 18 条 · 分项义务](条文补录301.lean#L51) · [第 19 条 · 日数余量](条文补录001.lean#L45) · [第 20 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 21 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 22 条 · 日数余量](条文补录001.lean#L59) · [第 23 条 · 按项核对明列职责](条文补录9301.lean#L12) · [第 24 条 · 事后授权分支核对](条文补录3701.lean#L12) · [第 25 条 · 及时办理](条文补录1201.lean#L13) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 27 条 · 普遍禁止](条文补录701.lean#L14) · [第 28 条 · 罚款上限](条文补录101.lean#L13) · [第 29 条 · 罚款区间](条文补录001.lean#L72) · [第 30 条 · 罚款区间](数值规则.lean#L11) · [第 31 条 · 罚款区间](条文补录001.lean#L85) · [第 33 条 · 列举情形之一](条文补录301.lean#L71) · [第 34 条 · 施行日](条文补录14201.lean#L14) |
| [黑龙江省中医药条例](原文/黑龙江省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5) | 63 | [第 2 条 · 地域和事项](条文补录301.lean#L94) · [第 3 条 · 义务](行为规范002.lean#L175) · [第 4 条 · 清单职责适用](条文补录2001.lean#L13) · [第 5 条 · 义务](行为规范002.lean#L179) · [第 6 条 · 县级以上职责](条文补录701.lean#L27) · [第 8 条 · 义务](行为规范002.lean#L183) · [第 11 条 · 条件许可行为](条文补录901.lean#L12) · [第 14 条 · 义务](行为规范002.lean#L187) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 18 条 · 义务](行为规范002.lean#L191) · [第 19 条 · 义务](行为规范002.lean#L195) · [第 21 条 · 义务](行为规范002.lean#L199) · [第 22 条 · 鼓励事项](条文补录1501.lean#L82) · [第 23 条 · 义务](行为规范002.lean#L203) · [第 24 条 · 义务](行为规范002.lean#L207) · [第 29 条 · 义务](行为规范002.lean#L211) · [第 30 条 · 条件义务](条文补录401.lean#L15) · [第 31 条 · 义务](行为规范002.lean#L215) · [第 32 条 · 义务](行为规范002.lean#L219) · [第 33 条 · 义务](行为规范002.lean#L223) · [第 34 条 · 义务](行为规范002.lean#L227) · [第 35 条 · 义务](行为规范002.lean#L231) · [第 36 条 · 县级以上职责](条文补录701.lean#L40) · [第 37 条 · 义务](行为规范002.lean#L235) · [第 40 条 · 义务](行为规范002.lean#L239) · [第 41 条 · 义务](行为规范002.lean#L243) · [第 42 条 · 义务](行为规范002.lean#L247) · [第 43 条 · 义务](行为规范002.lean#L251) · [第 44 条 · 分句条件义务](条文补录601.lean#L14) · [第 45 条 · 义务](行为规范002.lean#L255) · [第 46 条 · 义务](行为规范002.lean#L259) · [第 47 条 · 并列两项任务](条文补录1101.lean#L13) · [第 48 条 · 义务](行为规范002.lean#L263) · [第 49 条 · 义务](行为规范002.lean#L267) · [第 50 条 · 义务](行为规范002.lean#L271) · [第 51 条 · 义务](行为规范002.lean#L275) · [第 52 条 · 义务](行为规范002.lean#L279) · [第 53 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 56 条 · 义务](行为规范002.lean#L283) · [第 57 条 · 义务](行为规范002.lean#L287) · [第 58 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 60 条 · 倍数罚款](条文补录101.lean#L24) · [第 62 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 63 条 · 施行日](条文补录001.lean#L98) |
| [黑龙江省乡村振兴促进条例](原文/黑龙江省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 各级职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 8 条 · 义务](行为规范002.lean#L294) · [第 9 条 · 义务](行为规范002.lean#L298) · [第 10 条 · 义务](行为规范002.lean#L302) · [第 11 条 · 并列两项任务](条文补录1101.lean#L26) · [第 12 条 · 并列两项任务](条文补录1101.lean#L39) · [第 13 条 · 义务](行为规范002.lean#L306) · [第 14 条 · 义务](行为规范002.lean#L310) · [第 15 条 · 鼓励职责核对](条文补录2801.lean#L26) · [第 16 条 · 义务](行为规范002.lean#L314) · [第 17 条 · 义务](行为规范002.lean#L318) · [第 18 条 · 义务](行为规范002.lean#L322) · [第 19 条 · 义务](行为规范002.lean#L326) · [第 20 条 · 义务](行为规范002.lean#L330) · [第 21 条 · 义务](行为规范002.lean#L334) · [第 22 条 · 义务](行为规范002.lean#L338) · [第 24 条 · 义务](行为规范002.lean#L342) · [第 25 条 · 义务](行为规范002.lean#L346) · [第 26 条 · 义务](行为规范002.lean#L350) · [第 27 条 · 义务](行为规范002.lean#L354) · [第 28 条 · 义务](行为规范002.lean#L358) · [第 29 条 · 义务](行为规范002.lean#L362) · [第 30 条 · 义务](行为规范002.lean#L366) · [第 31 条 · 义务](行为规范002.lean#L370) · [第 32 条 · 义务](行为规范002.lean#L374) · [第 33 条 · 义务](行为规范002.lean#L378) · [第 34 条 · 义务](行为规范002.lean#L382) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 36 条 · 义务](行为规范002.lean#L386) · [第 37 条 · 义务](行为规范002.lean#L390) · [第 38 条 · 义务](行为规范002.lean#L394) · [第 40 条 · 义务](行为规范002.lean#L398) · [第 41 条 · 义务](行为规范002.lean#L402) · [第 42 条 · 并列两项任务](条文补录1101.lean#L52) · [第 43 条 · 义务](行为规范002.lean#L406) · [第 44 条 · 义务](行为规范002.lean#L410) · [第 45 条 · 义务](行为规范002.lean#L414) · [第 46 条 · 义务](行为规范002.lean#L418) · [第 47 条 · 义务](行为规范002.lean#L422) · [第 48 条 · 义务](行为规范002.lean#L426) · [第 49 条 · 义务](行为规范002.lean#L430) · [第 51 条 · 义务](行为规范002.lean#L434) · [第 52 条 · 义务](行为规范002.lean#L438) · [第 53 条 · 并列三项任务](条文补录1101.lean#L65) · [第 54 条 · 义务](行为规范002.lean#L442) · [第 55 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 57 条 · 并列三项任务](条文补录1101.lean#L78) · [第 58 条 · 并列六项任务](条文补录1101.lean#L91) · [第 59 条 · 义务](行为规范002.lean#L446) · [第 60 条 · 义务](行为规范002.lean#L450) · [第 61 条 · 义务](行为规范002.lean#L454) · [第 62 条 · 义务](行为规范002.lean#L458) · [第 63 条 · 义务](行为规范002.lean#L462) · [第 64 条 · 义务](行为规范002.lean#L466) · [第 65 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 66 条 · 义务](行为规范002.lean#L470) · [第 67 条 · 职责分工事项](条文补录801.lean#L41) · [第 68 条 · 义务](行为规范002.lean#L474) · [第 69 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 70 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 71 条 · 施行日](条文补录001.lean#L111) |
| [黑龙江省乡镇人民代表大会工作条例](原文/黑龙江省乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c77014cf2) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 3 条 · 明示预算列入核对](条文补录12101.lean#L11) · [第 7 条 · 清单职权适用](条文补录2001.lean#L27) · [第 8 条 · 数量下限](条文补录101.lean#L38) · [第 10 条 · 分句条件义务](条文补录601.lean#L27) · [第 11 条 · 决定审批主体](条文补录2201.lean#L38) · [第 12 条 · 过半数](条文补录101.lean#L50) · [第 13 条 · 主体许可行为](条文补录901.lean#L25) · [第 14 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 15 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 16 条 · 通知告知要求](条文补录2401.lean#L11) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 18 条 · 分句条件义务](条文补录601.lean#L40) · [第 20 条 · 列举情形之一](条文补录301.lean#L111) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 22 条 · 分项义务](条文补录301.lean#L134) · [第 23 条 · 分项义务](条文补录301.lean#L160) · [第 24 条 · 过半数](条文补录101.lean#L63) · [第 28 条 · 立即办理](条文补录1201.lean#L26) · [第 29 条 · 本级或同级预算列入核对](条文补录12101.lean#L27) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 31 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 32 条 · 分项义务](条文补录301.lean#L189) · [第 34 条 · 过半数](条文补录101.lean#L76) · [第 35 条 · 过半数](条文补录101.lean#L93) · [第 36 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 37 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 38 条 · 施行日](条文补录14201.lean#L28) |
| [黑龙江省五大连池世界地质公园保护条例](原文/黑龙江省五大连池世界地质公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 6 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 7 条 · 义务](行为规范002.lean#L481) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 16 条 · 禁止行为](条文补录001.lean#L124) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 22 条 · 条件义务](条文补录401.lean#L28) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 27 条 · 日数余量](条文补录001.lean#L140) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 30 条 · 明示途径核对](条文补录2701.lean#L51) · [第 31 条 · 周期办理](条文补录1201.lean#L39) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 35 条 · 任一情形](条文补录001.lean#L156) · [第 36 条 · 罚款区间](数值规则.lean#L24) · [第 37 条 · 罚款区间](条文补录001.lean#L173) · [第 38 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L26) · [第 41 条 · 施行日](条文补录14201.lean#L42) |
| [黑龙江省产品质量条例](原文/黑龙江省产品质量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf) | 51 | [第 7 条 · 期限余量](数值规则.lean#L37) · [第 13 条 · 义务](行为规范002.lean#L488) · [第 14 条 · 义务](行为规范002.lean#L492) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 26 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 50 条 · 条件许可行为](条文补录901.lean#L38) · [第 51 条 · 施行日](条文补录14201.lean#L56) |
| [黑龙江省人民代表大会专门委员会工作条例](原文/黑龙江省人民代表大会专门委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51) | 38 | [第 2 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 4 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 6 条 · 阶段义务](条文补录501.lean#L28) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 9 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L41) · [第 11 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 12 条 · 禁止](行为规范001.lean#L12) · [第 16 条 · 制定编制主体](条文补录2201.lean#L51) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 20 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 25 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 26 条 · 义务](行为规范001.lean#L16) · [第 27 条 · 义务](行为规范001.lean#L20) · [第 29 条 · 提前量](条文补录101.lean#L106) · [第 30 条 · 阶段义务](条文补录501.lean#L41) · [第 31 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 32 条 · 条件许可行为](条文补录901.lean#L51) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 34 条 · 义务限定核对·实施方](条文补录10001.lean#L12) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 36 条 · 义务](行为规范001.lean#L24) · [第 37 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 38 条 · 施行日](条文补录14201.lean#L70) |
| [黑龙江省人民代表大会代表建议、批评和意见办理工作条例](原文/黑龙江省人民代表大会代表建议、批评和意见办理工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b842b7af0) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 3 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 4 条 · 义务](行为规范002.lean#L499) · [第 6 条 · 可选办理方式](条文补录3101.lean#L40) · [第 7 条 · 协助职责核对](条文补录2801.lean#L52) · [第 8 条 · 明示途径核对](条文补录2701.lean#L64) · [第 9 条 · 主体许可行为](条文补录901.lean#L64) · [第 10 条 · 办理管理主体](条文补录2201.lean#L64) · [第 11 条 · 办理管理主体](条文补录2201.lean#L77) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 13 条 · 办理管理主体](条文补录2201.lean#L90) · [第 14 条 · 期限余量](数值规则.lean#L52) · [第 15 条 · 分句条件义务](条文补录601.lean#L53) · [第 16 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 17 条 · 数量上限](条文补录101.lean#L117) · [第 18 条 · 直接负责事项](条文补录801.lean#L56) · [第 19 条 · 及时办理](条文补录1201.lean#L52) · [第 20 条 · 主体许可行为](条文补录901.lean#L77) · [第 21 条 · 分句条件义务](条文补录601.lean#L66) · [第 22 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 23 条 · 施行日](条文补录14201.lean#L84) |
| [黑龙江省人民代表大会及其常务委员会立法条例](原文/黑龙江省人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6) | 107 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 10 条 · 义务](行为规范002.lean#L506) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 12 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 15 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 16 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 17 条 · 主体权利行使](条文补录901.lean#L90) · [第 20 条 · 条件义务](条文补录401.lean#L54) · [第 21 条 · 可选决策程序](条文补录3101.lean#L68) · [第 22 条 · 主体权利行使](条文补录901.lean#L103) · [第 23 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 24 条 · 义务](行为规范002.lean#L510) · [第 25 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 27 条 · 义务](行为规范002.lean#L514) · [第 28 条 · 任一情形](条文补录001.lean#L191) · [第 29 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 30 条 · 及时办理](条文补录1201.lean#L65) · [第 31 条 · 办理程度核对](条文补录2501.lean#L26) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 34 条 · 可选办理方式](条文补录3101.lean#L82) · [第 35 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 36 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 37 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 38 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 39 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 40 条 · 派员职责核对](条文补录2801.lean#L65) · [第 41 条 · 决定审批主体](条文补录2201.lean#L103) · [第 42 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 43 条 · 可选议事与提交程序](条文补录3101.lean#L110) · [第 44 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 45 条 · 过半数](条文补录101.lean#L136) · [第 46 条 · 公告发布主体](条文补录2201.lean#L116) · [第 47 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 48 条 · 主体许可行为](条文补录901.lean#L116) · [第 49 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 50 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 51 条 · 条件义务](条文补录401.lean#L67) · [第 52 条 · 条件义务](条文补录401.lean#L80) · [第 53 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 54 条 · 条件许可行为](条文补录901.lean#L129) · [第 55 条 · 在字限定与同案行为核对](条文补录8101.lean#L56) · [第 56 条 · 派员职责核对](条文补录2801.lean#L78) · [第 57 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 58 条 · 阶段义务](条文补录501.lean#L54) · [第 59 条 · 数量下限](条文补录101.lean#L150) · [第 61 条 · 并列行为核对](条文补录2301.lean#L12) · [第 62 条 · 可选决策程序](条文补录3101.lean#L138) · [第 63 条 · 分项义务](条文补录301.lean#L211) · [第 64 条 · 条件义务](条文补录401.lean#L93) · [第 65 条 · 所列场合的承办核对](条文补录10601.lean#L29) · [第 66 条 · 所列节点之后的承办核对](条文补录10601.lean#L46) · [第 67 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 68 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 69 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 70 条 · 条件许可行为](条文补录901.lean#L142) · [第 71 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 72 条 · 过半数](条文补录101.lean#L162) · [第 73 条 · 可选决策程序](条文补录3101.lean#L166) · [第 74 条 · 可选办理方式](条文补录3101.lean#L180) · [第 76 条 · 期限余量](数值规则.lean#L65) · [第 77 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 78 条 · 义务](行为规范002.lean#L518) · [第 79 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 80 条 · 阶段义务](条文补录501.lean#L67) · [第 81 条 · 决定审批主体](条文补录2201.lean#L129) · [第 82 条 · 制定编制主体](条文补录2201.lean#L142) · [第 83 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 84 条 · 文书及材料核对](条文补录3001.lean#L51) · [第 86 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 87 条 · 分项义务](条文补录301.lean#L231) · [第 88 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 89 条 · 可选事项正反记录核对](条文补录9701.lean#L112) · [第 91 条 · 条件许可行为](条文补录901.lean#L155) · [第 92 条 · 制定编制主体](条文补录2201.lean#L155) · [第 93 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 94 条 · 过半数](条文补录101.lean#L175) · [第 96 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 97 条 · 日数余量](条文补录001.lean#L209) · [第 98 条 · 日数余量](条文补录001.lean#L224) · [第 99 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 100 条 · 条件许可行为](条文补录901.lean#L168) · [第 101 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 102 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 103 条 · 所据情况和办理记录](条文补录10901.lean#L63) · [第 104 条 · 主体许可行为](条文补录901.lean#L181) · [第 105 条 · 办理管理主体](条文补录2201.lean#L168) · [第 106 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 107 条 · 施行日](条文补录14201.lean#L98) |
| [黑龙江省人民代表大会常务委员会人事任免条例](原文/黑龙江省人民代表大会常务委员会人事任免条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b26a21e07dde) | 28 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 5 条 · 活动期间的办理记录](条文补录13601.lean#L26) · [第 6 条 · 阶段义务](条文补录501.lean#L80) · [第 10 条 · 所列场合的承办核对](条文补录10601.lean#L63) · [第 13 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 16 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 17 条 · 指定事件之后的办理记录](条文补录13601.lean#L42) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 20 条 · 可选承办与办理环节](条文补录6501.lean#L74) · [第 21 条 · 过半数](条文补录101.lean#L188) · [第 22 条 · 许可条件与方式](条文补录2101.lean#L64) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 25 条 · 可选行为记录](条文补录9901.lean#L12) · [第 26 条 · 可选办理方式](条文补录3101.lean#L194) |
| [黑龙江省人民代表大会常务委员会会议公民旁听办法](原文/黑龙江省人民代表大会常务委员会会议公民旁听办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f01ed92fe6) | 12 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L29) · [第 2 条 · 年满周岁](条文补录101.lean#L202) · [第 4 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 5 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 6 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L125) |
| [黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例](原文/黑龙江省人民代表大会常务委员会大兴安岭地区工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190b921273d0085) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 5 条 · 过半数](条文补录101.lean#L213) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 7 条 · 义务](行为规范001.lean#L31) · [第 8 条 · 条件许可行为](条文补录901.lean#L194) · [第 9 条 · 阶段义务](条文补录501.lean#L93) · [第 10 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 12 条 · 阶段义务](条文补录501.lean#L106) · [第 14 条 · 可选行为记录](条文补录9901.lean#L31) · [第 15 条 · 施行日](条文补录14201.lean#L112) |
| [黑龙江省人民代表大会常务委员会组成人员守则](原文/黑龙江省人民代表大会常务委员会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494540f772ba) | 25 | [第 2 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 3 条 · 义务](行为规范001.lean#L38) · [第 4 条 · 义务](行为规范001.lean#L42) · [第 5 条 · 义务](行为规范001.lean#L46) · [第 6 条 · 义务](行为规范001.lean#L50) · [第 7 条 · 义务](行为规范001.lean#L54) · [第 8 条 · 义务](行为规范001.lean#L58) · [第 9 条 · 义务](行为规范001.lean#L62) · [第 10 条 · 义务](行为规范001.lean#L66) · [第 11 条 · 义务](行为规范001.lean#L70) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 13 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 14 条 · 办理程度核对](条文补录2501.lean#L39) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 16 条 · 义务](行为规范001.lean#L74) · [第 17 条 · 义务](行为规范001.lean#L78) · [第 18 条 · 义务](行为规范001.lean#L82) · [第 19 条 · 办理程度核对](条文补录2501.lean#L52) · [第 20 条 · 义务](行为规范001.lean#L86) · [第 21 条 · 义务](行为规范001.lean#L90) · [第 22 条 · 义务](行为规范001.lean#L94) · [第 23 条 · 报告报送要求](条文补录2401.lean#L24) · [第 24 条 · 条件义务](条文补录401.lean#L106) |
| [黑龙江省人民代表大会常务委员会议事规则](原文/黑龙江省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116) | 61 | [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 5 条 · 办理程度核对](条文补录2501.lean#L65) · [第 6 条 · 决定审批主体](条文补录2201.lean#L181) · [第 7 条 · 过半数](条文补录101.lean#L227) · [第 8 条 · 决定审批主体](条文补录2201.lean#L194) · [第 10 条 · 所据情况和办理记录](条文补录10901.lean#L80) · [第 11 条 · 可选决策程序](条文补录3101.lean#L208) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 13 条 · 及时办理](条文补录1201.lean#L91) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L222) · [第 15 条 · 分句条件义务](条文补录601.lean#L92) · [第 16 条 · 会议公开和议程暂缓条件](条文补录11401.lean#L11) · [第 19 条 · 所据情况和办理记录](条文补录10901.lean#L97) · [第 20 条 · 分句条件义务](条文补录601.lean#L105) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 23 条 · 附件内容核对](条文补录3001.lean#L77) · [第 24 条 · 可选办理方式](条文补录3101.lean#L236) · [第 25 条 · 期间授权分支核对](条文补录3701.lean#L54) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 29 条 · 可选行为记录](条文补录9901.lean#L50) · [第 30 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 31 条 · 暂缓表决记录](条文补录9901.lean#L69) · [第 32 条 · 可选行为记录](条文补录9901.lean#L88) · [第 33 条 · 可选行为记录](条文补录9901.lean#L107) · [第 34 条 · 按项核对审议与决定事项](条文补录9301.lean#L63) · [第 35 条 · 指定事件之前的办理记录](条文补录13601.lean#L58) · [第 36 条 · 期限余量](数值规则.lean#L80) · [第 37 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 39 条 · 日数余量](条文补录001.lean#L237) · [第 40 条 · 可选申请及提议](条文补录3101.lean#L250) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 42 条 · 及时办理](条文补录1201.lean#L104) · [第 43 条 · 可选行为记录](条文补录9901.lean#L126) · [第 44 条 · 所列场合的承办核对](条文补录10601.lean#L80) · [第 45 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 46 条 · 明示记载内容核对](条文补录3001.lean#L90) · [第 48 条 · 条件义务](条文补录401.lean#L119) · [第 49 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 50 条 · 可选决策程序](条文补录3101.lean#L264) · [第 51 条 · 过半数](条文补录101.lean#L241) · [第 53 条 · 可选行为记录](条文补录9901.lean#L145) · [第 54 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 56 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 57 条 · 公告发布主体](条文补录2201.lean#L207) · [第 59 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 60 条 · 法律转致](条文补录1001.lean#L39) · [第 61 条 · 施行日](条文补录14201.lean#L126) |
| [黑龙江省人民代表大会议事规则](原文/黑龙江省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8) | 70 | [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 3 条 · 义务](行为规范001.lean#L101) · [第 4 条 · 决定审批主体](条文补录2201.lean#L220) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 6 条 · 比例下限](条文补录101.lean#L256) · [第 7 条 · 指定事件之前的办理记录](条文补录13601.lean#L74) · [第 8 条 · 明示途径核对](条文补录2701.lean#L103) · [第 9 条 · 条件许可行为](条文补录901.lean#L207) · [第 10 条 · 并列行为核对](条文补录2301.lean#L26) · [第 12 条 · 可选行为逐份记录核对](条文补录9101.lean#L120) · [第 13 条 · 按项核对列明工作](条文补录9301.lean#L80) · [第 14 条 · 可选行为记录](条文补录9901.lean#L164) · [第 15 条 · 过半数](条文补录101.lean#L269) · [第 16 条 · 过半数](条文补录101.lean#L284) · [第 17 条 · 按项核对审议与决定事项](条文补录9301.lean#L97) · [第 18 条 · 条件义务](条文补录401.lean#L132) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 20 条 · 报告报送要求](条文补录2401.lean#L37) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 23 条 · 报告报送要求](条文补录2401.lean#L50) · [第 24 条 · 条件义务](条文补录401.lean#L145) · [第 25 条 · 制定编制主体](条文补录2201.lean#L233) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L278) · [第 27 条 · 决定审批主体](条文补录2201.lean#L246) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 29 条 · 办理程度核对](条文补录2501.lean#L78) · [第 30 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 31 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 33 条 · 义务接收对象核对](条文补录2901.lean#L82) · [第 34 条 · 及时办理](条文补录1201.lean#L117) · [第 35 条 · 数量下限](条文补录101.lean#L299) · [第 36 条 · 条件许可行为](条文补录901.lean#L220) · [第 37 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 39 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 40 条 · 通知告知要求](条文补录2401.lean#L63) · [第 41 条 · 报告报送要求](条文补录2401.lean#L76) · [第 42 条 · 分句条件义务](条文补录601.lean#L118) · [第 43 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 45 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [第 46 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 48 条 · 数量下限](条文补录101.lean#L311) · [第 49 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L12) · [第 50 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 53 条 · 明示前提的承办核对](条文补录10601.lean#L131) · [第 55 条 · 条件许可行为](条文补录901.lean#L233) · [第 57 条 · 条件义务](条文补录401.lean#L158) · [第 58 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 60 条 · 条件义务](条文补录401.lean#L171) · [第 61 条 · 义务](行为规范001.lean#L105) · [第 62 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 63 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 64 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 65 条 · 过半数](条文补录101.lean#L322) · [第 67 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 68 条 · 公告发布主体](条文补录2201.lean#L259) · [第 69 条 · 公示公开要求](条文补录2401.lean#L89) · [第 70 条 · 施行日](条文补录14201.lean#L143) |
| [黑龙江省企业事业单位职工代表大会条例](原文/黑龙江省企业事业单位职工代表大会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfd6b21eba) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L250) · [第 4 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 7 条 · 及时办理](条文补录1201.lean#L130) · [第 9 条 · 过半数](条文补录101.lean#L337) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 12 条 · 报告报送要求](条文补录2401.lean#L102) · [第 13 条 · 并列两项任务](条文补录1101.lean#L104) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L148) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 17 条 · 比例下限](条文补录101.lean#L351) · [第 19 条 · 事项发生阶段核对](条文补录7001.lean#L71) · [第 20 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 23 条 · 主体许可行为](条文补录901.lean#L246) · [第 24 条 · 逐项职权核对](条文补录4301.lean#L28) · [第 25 条 · 清单职权适用](条文补录2001.lean#L41) · [第 26 条 · 逐项职权核对](条文补录4301.lean#L44) · [第 27 条 · 清单职权适用](条文补录2001.lean#L55) · [第 29 条 · 禁止](行为规范002.lean#L525) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 31 条 · 罚款区间](数值规则.lean#L93) · [第 33 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 34 条 · 施行日](条文补录001.lean#L252) |
| [黑龙江省优化营商环境条例](原文/黑龙江省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11) | 99 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 义务](行为规范002.lean#L532) · [第 6 条 · 义务](行为规范002.lean#L536) · [第 7 条 · 义务](行为规范002.lean#L540) · [第 8 条 · 义务](行为规范002.lean#L544) · [第 9 条 · 义务](行为规范002.lean#L548) · [第 10 条 · 逐年活动所在周核对](条文补录11301.lean#L11) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 12 条 · 义务](行为规范002.lean#L552) · [第 13 条 · 义务](行为规范002.lean#L556) · [第 14 条 · 并列义务](条文补录401.lean#L184) · [第 15 条 · 义务](行为规范002.lean#L560) · [第 16 条 · 义务](行为规范002.lean#L564) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 19 条 · 指导职责核对](条文补录2801.lean#L91) · [第 20 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 22 条 · 健全或完善事项](条文补录1601.lean#L129) · [第 23 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 25 条 · 义务](行为规范002.lean#L568) · [第 26 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 29 条 · 日数余量](条文补录001.lean#L265) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 31 条 · 义务](行为规范002.lean#L572) · [第 32 条 · 义务](行为规范002.lean#L576) · [第 33 条 · 县级以上职责](条文补录701.lean#L66) · [第 34 条 · 分项义务](条文补录301.lean#L266) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 36 条 · 义务](行为规范002.lean#L580) · [第 37 条 · 会同办理](条文补录1201.lean#L143) · [第 38 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 40 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 42 条 · 分句条件义务](条文补录601.lean#L131) · [第 43 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 44 条 · 分句条件义务](条文补录601.lean#L144) · [第 45 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 47 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 48 条 · 两项禁止](条文补录601.lean#L157) · [第 49 条 · 义务](行为规范002.lean#L584) · [第 50 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 51 条 · 并列义务](条文补录401.lean#L197) · [第 52 条 · 义务](行为规范002.lean#L588) · [第 53 条 · 义务](行为规范002.lean#L592) · [第 54 条 · 义务](行为规范002.lean#L596) · [第 55 条 · 条件义务](条文补录401.lean#L210) · [第 56 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 57 条 · 日数余量](条文补录001.lean#L286) · [第 58 条 · 义务](行为规范002.lean#L600) · [第 59 条 · 期限余量](数值规则.lean#L111) · [第 60 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 61 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 62 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 63 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 64 条 · 义务](行为规范002.lean#L604) · [第 65 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 66 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 67 条 · 义务](行为规范002.lean#L608) · [第 68 条 · 义务](行为规范002.lean#L612) · [第 69 条 · 并列三项任务](条文补录1101.lean#L117) · [第 70 条 · 义务](行为规范002.lean#L616) · [第 71 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 72 条 · 义务](行为规范002.lean#L620) · [第 73 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 74 条 · 义务](行为规范002.lean#L624) · [第 76 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 77 条 · 条件义务](条文补录401.lean#L223) · [第 79 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 80 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 81 条 · 条件下的义务与禁止](条文补录601.lean#L183) · [第 82 条 · 义务](行为规范002.lean#L628) · [第 83 条 · 分句条件义务](条文补录601.lean#L196) · [第 84 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 85 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 86 条 · 分句条件义务](条文补录601.lean#L209) · [第 87 条 · 义务](行为规范002.lean#L632) · [第 90 条 · 禁止行为](条文补录001.lean#L302) · [第 91 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 92 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [第 93 条 · 任一情形](条文补录001.lean#L327) · [第 94 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 97 条 · 责令事项及前提核对](条文补录13701.lean#L83) · [第 98 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 99 条 · 施行日](条文补录001.lean#L348) |
| [黑龙江省住宅物业管理条例](原文/黑龙江省住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f6058cada21ac) | 86 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L287) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 义务](行为规范002.lean#L639) · [第 5 条 · 分项义务](条文补录301.lean#L305) · [第 6 条 · 义务](行为规范002.lean#L643) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 8 条 · 分句条件义务](条文补录601.lean#L222) · [第 9 条 · 义务](行为规范002.lean#L647) · [第 10 条 · 批准或同意等前提](条文补录501.lean#L119) · [第 11 条 · 阶段义务](条文补录501.lean#L132) · [第 12 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 14 条 · 并列义务](条文补录401.lean#L236) · [第 15 条 · 日数余量](条文补录001.lean#L361) · [第 16 条 · 日数余量](条文补录001.lean#L379) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 18 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 19 条 · 日数余量](条文补录001.lean#L401) · [第 20 条 · 日数余量](条文补录001.lean#L424) · [第 21 条 · 分项义务](条文补录301.lean#L329) · [第 22 条 · 比例下限](条文补录101.lean#L366) · [第 23 条 · 数量下限](条文补录101.lean#L381) · [第 24 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 25 条 · 完整前件与应办分支](条文补录13201.lean#L45) · [第 26 条 · 分项禁止](条文补录301.lean#L356) · [第 27 条 · 日数余量](条文补录001.lean#L445) · [第 28 条 · 数量上限](条文补录101.lean#L393) · [第 29 条 · 公示公开要求](条文补录2401.lean#L115) · [第 30 条 · 明示前提的承办核对](条文补录10601.lean#L165) · [第 31 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 32 条 · 义务](行为规范002.lean#L651) · [第 33 条 · 办理管理主体](条文补录2201.lean#L272) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 35 条 · 分句条件义务](条文补录601.lean#L235) · [第 36 条 · 义务](行为规范002.lean#L655) · [第 37 条 · 期限余量](数值规则.lean#L125) · [第 38 条 · 可选事项正反记录核对](条文补录9701.lean#L252) · [第 39 条 · 日数余量](条文补录001.lean#L468) · [第 40 条 · 条件义务](条文补录401.lean#L249) · [第 41 条 · 可选行为记录](条文补录9901.lean#L183) · [第 42 条 · 主体权利行使](条文补录901.lean#L259) · [第 43 条 · 条件义务](条文补录401.lean#L262) · [第 44 条 · 数量上限](条文补录101.lean#L410) · [第 45 条 · 条件义务](条文补录401.lean#L275) · [第 46 条 · 阶段义务](条文补录501.lean#L145) · [第 47 条 · 日数余量](条文补录001.lean#L486) · [第 48 条 · 日数余量](条文补录001.lean#L501) · [第 49 条 · 分句条件义务](条文补录601.lean#L248) · [第 50 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 51 条 · 并列义务](条文补录401.lean#L288) · [第 52 条 · 数量上限](条文补录101.lean#L425) · [第 53 条 · 分项禁止](条文补录301.lean#L381) · [第 55 条 · 分句条件义务](条文补录601.lean#L261) · [第 56 条 · 分句条件义务](条文补录601.lean#L274) · [第 57 条 · 条件义务](条文补录401.lean#L301) · [第 58 条 · 数量上限](条文补录101.lean#L437) · [第 61 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 62 条 · 条件禁止](条文补录401.lean#L314) · [第 64 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 65 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 66 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 67 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 68 条 · 任一情形](条文补录001.lean#L516) · [第 69 条 · 罚款区间](条文补录001.lean#L533) · [第 70 条 · 罚款区间](条文补录001.lean#L546) · [第 71 条 · 罚款区间](条文补录001.lean#L559) · [第 72 条 · 罚款上限](条文补录101.lean#L450) · [第 73 条 · 限期指令核对](条文补录2601.lean#L12) · [第 74 条 · 罚款区间](条文补录001.lean#L577) · [第 75 条 · 罚款区间](条文补录001.lean#L590) · [第 76 条 · 罚款区间](条文补录001.lean#L607) · [第 77 条 · 罚款区间](条文补录001.lean#L622) · [第 78 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 79 条 · 罚款区间](条文补录001.lean#L642) · [第 80 条 · 罚款区间](条文补录001.lean#L656) · [第 81 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 82 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 85 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 86 条 · 施行日](条文补录14201.lean#L174) |
| [黑龙江省体育发展条例](原文/黑龙江省体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L415) · [第 3 条 · 职责分工事项](条文补录801.lean#L71) · [第 4 条 · 义务](行为规范002.lean#L662) · [第 5 条 · 义务](行为规范002.lean#L666) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 7 条 · 义务](行为规范002.lean#L670) · [第 8 条 · 直接负责事项](条文补录801.lean#L86) · [第 9 条 · 会同职责核对](条文补录2801.lean#L104) · [第 10 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 11 条 · 义务](行为规范002.lean#L674) · [第 12 条 · 各级职责](条文补录701.lean#L79) · [第 13 条 · 义务](行为规范002.lean#L678) · [第 14 条 · 义务](行为规范002.lean#L682) · [第 15 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 17 条 · 可选办理方式](条文补录3101.lean#L306) · [第 18 条 · 义务](行为规范002.lean#L686) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 21 条 · 义务](行为规范002.lean#L690) · [第 22 条 · 数量下限](条文补录101.lean#L461) · [第 23 条 · 义务](行为规范002.lean#L694) · [第 24 条 · 义务](行为规范002.lean#L698) · [第 25 条 · 义务](行为规范002.lean#L702) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 27 条 · 义务](行为规范002.lean#L706) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 29 条 · 政策表述与资格](条文补录1901.lean#L139) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 31 条 · 可选办理方式](条文补录3101.lean#L320) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 37 条 · 鼓励事项](条文补录1501.lean#L96) · [第 38 条 · 立即指令核对](条文补录2601.lean#L26) · [第 40 条 · 罚款区间](数值规则.lean#L147) · [第 43 条 · 条件许可行为](条文补录901.lean#L272) · [第 44 条 · 施行日](条文补录14201.lean#L188) |
| [黑龙江省体育经营活动管理条例](原文/黑龙江省体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a642e6f0b87) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 7 条 · 清单义务适用](条文补录2001.lean#L69) · [第 8 条 · 条件义务](条文补录401.lean#L327) · [第 9 条 · 清单义务适用](条文补录2001.lean#L83) · [第 10 条 · 决定审批主体](条文补录2201.lean#L285) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 15 条 · 义务](行为规范001.lean#L139) · [第 16 条 · 禁止](行为规范001.lean#L143) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 19 条 · 义务](行为规范001.lean#L147) · [第 20 条 · 条件义务](条文补录401.lean#L340) · [第 21 条 · 义务](行为规范001.lean#L151) · [第 23 条 · 责令事项及前提核对](条文补录13701.lean#L101) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 26 条 · 条件许可行为](条文补录901.lean#L285) · [第 27 条 · 施行日](条文补录14201.lean#L202) |
| [黑龙江省促进中小企业发展条例](原文/黑龙江省促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23) | 60 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 4 条 · 义务](行为规范001.lean#L158) · [第 5 条 · 义务](行为规范001.lean#L162) · [第 6 条 · 义务](行为规范001.lean#L166) · [第 7 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 8 条 · 义务](行为规范001.lean#L170) · [第 9 条 · 义务](行为规范001.lean#L174) · [第 10 条 · 义务](行为规范001.lean#L178) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 12 条 · 县级以上职责](条文补录701.lean#L92) · [第 13 条 · 义务](行为规范001.lean#L182) · [第 14 条 · 义务](行为规范001.lean#L186) · [第 15 条 · 义务](行为规范001.lean#L190) · [第 16 条 · 县级以上职责](条文补录701.lean#L105) · [第 17 条 · 义务](行为规范001.lean#L194) · [第 18 条 · 义务](行为规范001.lean#L198) · [第 19 条 · 县级以上职责](条文补录701.lean#L118) · [第 20 条 · 义务](行为规范001.lean#L202) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 23 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 24 条 · 层级权限核对](条文补录4701.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L206) · [第 26 条 · 鼓励事项](条文补录1501.lean#L110) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 28 条 · 会同办理](条文补录1201.lean#L182) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 31 条 · 义务](行为规范001.lean#L210) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 33 条 · 义务](行为规范001.lean#L214) · [第 34 条 · 义务](行为规范001.lean#L218) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 36 条 · 义务](行为规范001.lean#L222) · [第 37 条 · 义务](行为规范001.lean#L226) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 39 条 · 义务](行为规范001.lean#L230) · [第 40 条 · 义务](行为规范001.lean#L234) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 42 条 · 义务](行为规范001.lean#L238) · [第 43 条 · 及时办理](条文补录1201.lean#L195) · [第 44 条 · 支持事项](条文补录1501.lean#L124) · [第 45 条 · 县级以上职责](条文补录701.lean#L131) · [第 46 条 · 义务](行为规范001.lean#L242) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 48 条 · 义务](行为规范001.lean#L246) · [第 50 条 · 义务](行为规范001.lean#L250) · [第 51 条 · 义务](行为规范001.lean#L254) · [第 52 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 53 条 · 义务](行为规范001.lean#L258) · [第 54 条 · 义务](行为规范001.lean#L262) · [第 55 条 · 鼓励事项](条文补录1501.lean#L138) · [第 56 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 57 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 58 条 · 机构身份与应办事项记录](条文补录13401.lean#L64) · [第 59 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 60 条 · 施行日](条文补录14201.lean#L216) |
| [黑龙江省促进大数据发展应用条例](原文/黑龙江省促进大数据发展应用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775) | 70 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 4 条 · 县级以上职责](条文补录701.lean#L144) · [第 5 条 · 义务](行为规范002.lean#L713) · [第 6 条 · 鼓励事项](条文补录1501.lean#L152) · [第 7 条 · 可选事项明示除外核对](条文补录8601.lean#L47) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 11 条 · 义务](行为规范002.lean#L717) · [第 12 条 · 义务](行为规范002.lean#L721) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 14 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 15 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 16 条 · 并列义务](条文补录401.lean#L353) · [第 17 条 · 义务](行为规范002.lean#L725) · [第 18 条 · 义务](行为规范002.lean#L729) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 20 条 · 条件义务](条文补录401.lean#L366) · [第 21 条 · 义务](行为规范002.lean#L733) · [第 23 条 · 义务](行为规范002.lean#L737) · [第 24 条 · 条件义务](条文补录401.lean#L379) · [第 25 条 · 义务](行为规范002.lean#L741) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 27 条 · 可选办理方式](条文补录3101.lean#L334) · [第 28 条 · 义务](行为规范002.lean#L745) · [第 29 条 · 直接负责事项](条文补录801.lean#L116) · [第 30 条 · 义务](行为规范002.lean#L749) · [第 31 条 · 义务](行为规范002.lean#L753) · [第 32 条 · 义务](行为规范002.lean#L757) · [第 33 条 · 义务](行为规范002.lean#L761) · [第 34 条 · 主体许可行为](条文补录901.lean#L298) · [第 35 条 · 并列行为核对](条文补录2301.lean#L40) · [第 36 条 · 鼓励事项](条文补录1501.lean#L166) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 40 条 · 许可条件与依据](条文补录2101.lean#L233) · [第 41 条 · 县级以上职责](条文补录701.lean#L157) · [第 43 条 · 义务](行为规范002.lean#L765) · [第 44 条 · 义务](行为规范002.lean#L769) · [第 45 条 · 义务](行为规范002.lean#L773) · [第 46 条 · 义务](行为规范002.lean#L777) · [第 47 条 · 义务](行为规范002.lean#L781) · [第 48 条 · 义务](行为规范002.lean#L785) · [第 50 条 · 义务](行为规范002.lean#L789) · [第 51 条 · 义务](行为规范002.lean#L793) · [第 52 条 · 义务](行为规范002.lean#L797) · [第 53 条 · 义务](行为规范002.lean#L801) · [第 54 条 · 义务](行为规范002.lean#L805) · [第 55 条 · 鼓励事项](条文补录1501.lean#L180) · [第 56 条 · 义务](行为规范002.lean#L809) · [第 57 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 59 条 · 支持事项](条文补录1501.lean#L194) · [第 60 条 · 分句条件义务](条文补录601.lean#L287) · [第 61 条 · 支持事项](条文补录1501.lean#L208) · [第 62 条 · 直接负责事项](条文补录801.lean#L131) · [第 63 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 64 条 · 并列行为核对](条文补录2301.lean#L54) · [第 65 条 · 义务](行为规范002.lean#L813) · [第 66 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 67 条 · 完整前件与指定办理分支](条文补录13201.lean#L62) · [第 68 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 69 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 70 条 · 施行日](条文补录001.lean#L669) |
| [黑龙江省促进散装水泥发展条例](原文/黑龙江省促进散装水泥发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L431) · [第 3 条 · 并列行为核对](条文补录2301.lean#L68) · [第 4 条 · 义务](行为规范002.lean#L820) · [第 5 条 · 办理管理主体](条文补录2201.lean#L298) · [第 6 条 · 职责分工事项](条文补录801.lean#L146) · [第 7 条 · 义务](行为规范002.lean#L824) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 9 条 · 任一情形](条文补录001.lean#L682) · [第 11 条 · 义务](行为规范002.lean#L828) · [第 12 条 · 义务](行为规范002.lean#L832) · [第 13 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 14 条 · 义务](行为规范002.lean#L836) · [第 15 条 · 义务](行为规范002.lean#L840) · [第 16 条 · 义务](行为规范002.lean#L844) · [第 17 条 · 将字限定与同案行为核对](条文补录8101.lean#L101) · [第 19 条 · 义务](行为规范002.lean#L848) · [第 20 条 · 层级履行核对](条文补录4701.lean#L43) · [第 21 条 · 任一情形](条文补录001.lean#L699) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 23 条 · 义务](行为规范002.lean#L852) · [第 24 条 · 依规办理核对](条文补录3801.lean#L54) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 28 条 · 明示途径核对](条文补录2701.lean#L142) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 30 条 · 义务](行为规范002.lean#L856) · [第 31 条 · 义务](行为规范002.lean#L860) · [第 32 条 · 罚款区间](条文补录001.lean#L716) · [第 33 条 · 罚款区间](条文补录001.lean#L729) · [第 34 条 · 罚款区间](条文补录001.lean#L742) · [第 36 条 · 罚款区间](条文补录001.lean#L755) · [第 37 条 · 限期指令核对](条文补录2601.lean#L40) · [第 38 条 · 罚款区间](数值规则.lean#L160) · [第 39 条 · 倍数罚款](条文补录101.lean#L472) · [第 40 条 · 罚款区间](条文补录001.lean#L768) · [第 42 条 · 施行日](条文补录14201.lean#L233) |
| [黑龙江省促进旅游业发展条例](原文/黑龙江省促进旅游业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L451) · [第 4 条 · 义务](行为规范002.lean#L867) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 6 条 · 义务](行为规范002.lean#L871) · [第 7 条 · 层级权限核对](条文补录4701.lean#L58) · [第 8 条 · 义务](行为规范002.lean#L875) · [第 9 条 · 县级以上职责](条文补录701.lean#L183) · [第 10 条 · 办理程度核对](条文补录2501.lean#L130) · [第 11 条 · 义务](行为规范002.lean#L879) · [第 12 条 · 义务](行为规范002.lean#L883) · [第 14 条 · 县级以上职责](条文补录701.lean#L196) · [第 15 条 · 义务](行为规范002.lean#L887) · [第 16 条 · 并列行为核对](条文补录2301.lean#L82) · [第 17 条 · 义务](行为规范002.lean#L891) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 19 条 · 义务](行为规范002.lean#L895) · [第 20 条 · 义务](行为规范002.lean#L899) · [第 21 条 · 义务](行为规范002.lean#L903) · [第 22 条 · 县级以上职责](条文补录701.lean#L209) · [第 23 条 · 县级以上职责](条文补录701.lean#L222) · [第 24 条 · 义务](行为规范002.lean#L907) · [第 25 条 · 义务](行为规范002.lean#L911) · [第 26 条 · 义务](行为规范002.lean#L915) · [第 27 条 · 义务](行为规范002.lean#L919) · [第 28 条 · 义务](行为规范002.lean#L923) · [第 29 条 · 义务](行为规范002.lean#L927) · [第 30 条 · 义务](行为规范002.lean#L931) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 32 条 · 义务](行为规范002.lean#L935) · [第 33 条 · 义务](行为规范002.lean#L939) · [第 34 条 · 许可条件与依据](条文补录2101.lean#L259) · [第 35 条 · 义务](行为规范002.lean#L943) · [第 36 条 · 并列四项任务](条文补录1101.lean#L130) · [第 37 条 · 义务](行为规范002.lean#L947) · [第 38 条 · 义务](行为规范002.lean#L951) · [第 39 条 · 义务](行为规范002.lean#L955) · [第 40 条 · 并列两项任务](条文补录1101.lean#L143) · [第 41 条 · 义务](行为规范002.lean#L959) · [第 42 条 · 县级以上职责](条文补录701.lean#L235) · [第 43 条 · 义务](行为规范002.lean#L963) · [第 44 条 · 义务](行为规范002.lean#L967) · [第 45 条 · 义务](行为规范002.lean#L971) · [第 46 条 · 公示公开要求](条文补录2401.lean#L128) · [第 47 条 · 可选委托、授权及邀请](条文补录3101.lean#L348) · [第 48 条 · 会同办理](条文补录1201.lean#L208) · [第 49 条 · 加强工作](条文补录1701.lean#L12) · [第 50 条 · 与字限定与同案行为核对](条文补录8101.lean#L116) · [第 51 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 53 条 · 义务](行为规范002.lean#L975) · [第 54 条 · 义务](行为规范002.lean#L979) · [第 55 条 · 期限余量](数值规则.lean#L173) · [第 56 条 · 义务](行为规范002.lean#L983) · [第 57 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 59 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 60 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 62 条 · 施行日](条文补录14201.lean#L247) |
| [黑龙江省促进科技成果转化条例](原文/黑龙江省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L467) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 县级以上职责](条文补录701.lean#L248) · [第 5 条 · 义务](行为规范002.lean#L990) · [第 6 条 · 义务](行为规范002.lean#L994) · [第 8 条 · 义务](行为规范002.lean#L998) · [第 10 条 · 义务](行为规范002.lean#L1002) · [第 11 条 · 义务](行为规范002.lean#L1006) · [第 12 条 · 逐项权限核对](条文补录4301.lean#L92) · [第 13 条 · 数量下限](条文补录101.lean#L486) · [第 14 条 · 分句条件义务](条文补录601.lean#L313) · [第 15 条 · 禁止行为与对象同案核对](条文补录7601.lean#L220) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L131) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 20 条 · 义务](行为规范002.lean#L1010) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L362) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 23 条 · 义务](行为规范002.lean#L1014) · [第 24 条 · 义务](行为规范002.lean#L1018) · [第 25 条 · 义务](行为规范002.lean#L1022) · [第 26 条 · 义务](行为规范002.lean#L1026) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 28 条 · 支持事项](条文补录1501.lean#L222) · [第 29 条 · 并列两项任务](条文补录1101.lean#L156) · [第 30 条 · 义务](行为规范002.lean#L1030) · [第 31 条 · 义务](行为规范002.lean#L1034) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 33 条 · 义务](行为规范002.lean#L1038) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 36 条 · 比例下限](条文补录101.lean#L499) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 38 条 · 义务](行为规范002.lean#L1042) · [第 39 条 · 义务](行为规范002.lean#L1046) · [第 40 条 · 义务](行为规范002.lean#L1050) · [第 41 条 · 义务](行为规范002.lean#L1054) · [第 42 条 · 并列义务](条文补录401.lean#L392) · [第 43 条 · 义务](行为规范002.lean#L1058) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 45 条 · 义务](行为规范002.lean#L1062) · [第 46 条 · 追责前提及认定核对](条文补录13701.lean#L119) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 49 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 50 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 51 条 · 施行日](条文补录001.lean#L781) |
| [黑龙江省全民义务植树条例](原文/黑龙江省全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 4 条 · 年满周岁](条文补录101.lean#L518) · [第 5 条 · 义务](行为规范002.lean#L1069) · [第 6 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 7 条 · 义务](行为规范002.lean#L1073) · [第 8 条 · 可选决策程序](条文补录3101.lean#L376) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 10 条 · 义务](行为规范002.lean#L1077) · [第 11 条 · 并列义务](条文补录401.lean#L405) · [第 12 条 · 义务](行为规范002.lean#L1081) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 14 条 · 对字限定与同案行为核对](条文补录8101.lean#L146) · [第 15 条 · 义务](行为规范002.lean#L1085) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 19 条 · 组织职责核对](条文补录2801.lean#L143) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 21 条 · 对字限定与同案行为核对](条文补录8101.lean#L161) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 24 条 · 任一情形](条文补录001.lean#L794) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 27 条 · 施行日](条文补录14201.lean#L261) |
| [黑龙江省公共场所和特种行业治安管理条例](原文/黑龙江省公共场所和特种行业治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813) | 48 | [第 2 条 · 地域和事项](条文补录301.lean#L483) · [第 6 条 · 分项义务](条文补录301.lean#L499) · [第 7 条 · 分项义务](条文补录301.lean#L519) · [第 8 条 · 日数余量](条文补录001.lean#L812) · [第 9 条 · 条件义务](条文补录401.lean#L418) · [第 12 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 15 条 · 立即办理](条文补录1201.lean#L221) · [第 16 条 · 分项义务](条文补录301.lean#L540) · [第 18 条 · 分项义务](条文补录301.lean#L563) · [第 19 条 · 分项义务](条文补录301.lean#L582) · [第 20 条 · 分项义务](条文补录301.lean#L600) · [第 21 条 · 分项义务](条文补录301.lean#L619) · [第 22 条 · 分项义务](条文补录301.lean#L638) · [第 23 条 · 分项义务](条文补录301.lean#L656) · [第 24 条 · 条件义务](条文补录401.lean#L431) · [第 25 条 · 分项义务](条文补录301.lean#L673) · [第 29 条 · 分项义务](条文补录301.lean#L690) · [第 32 条 · 罚款区间](条文补录001.lean#L825) · [第 33 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 35 条 · 罚款区间](条文补录001.lean#L840) · [第 36 条 · 任一情形](条文补录001.lean#L853) · [第 37 条 · 任一情形](条文补录001.lean#L870) · [第 38 条 · 任一情形](条文补录001.lean#L891) · [第 39 条 · 罚款区间](条文补录001.lean#L907) · [第 41 条 · 罚款区间](条文补录001.lean#L921) · [第 42 条 · 罚款区间](数值规则.lean#L188) · [第 44 条 · 数量上限](条文补录101.lean#L531) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L91) |
| [黑龙江省公共安全技术防范条例](原文/黑龙江省公共安全技术防范条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888) | 41 | [第 2 条 · 地域和事项](条文补录301.lean#L710) · [第 4 条 · 普遍禁止](条文补录701.lean#L261) · [第 5 条 · 义务](行为规范002.lean#L1092) · [第 8 条 · 义务](行为规范002.lean#L1096) · [第 12 条 · 普遍禁止](条文补录701.lean#L274) · [第 17 条 · 条件禁止](条文补录401.lean#L444) · [第 19 条 · 义务](行为规范002.lean#L1100) · [第 20 条 · 分项义务](条文补录301.lean#L726) · [第 22 条 · 禁止行为](条文补录001.lean#L935) · [第 23 条 · 数量下限](条文补录101.lean#L542) · [第 26 条 · 数量下限](条文补录101.lean#L553) · [第 27 条 · 禁止行为](条文补录001.lean#L952) · [第 28 条 · 义务](行为规范002.lean#L1104) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 32 条 · 法律行政法规转致](条文补录1001.lean#L104) · [第 33 条 · 罚款区间](条文补录001.lean#L968) · [第 34 条 · 罚款区间](条文补录001.lean#L981) · [第 36 条 · 罚款区间](数值规则.lean#L201) · [第 37 条 · 罚款区间](条文补录001.lean#L998) · [第 38 条 · 罚款区间](条文补录001.lean#L1011) |
| [黑龙江省公安机关警务辅助人员条例](原文/黑龙江省公安机关警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3) | 50 | [第 2 条 · 地域和事项](条文补录301.lean#L745) · [第 4 条 · 县级以上职责](条文补录701.lean#L287) · [第 5 条 · 义务](行为规范003.lean#L12) · [第 6 条 · 条件禁止](条文补录401.lean#L457) · [第 7 条 · 义务](行为规范003.lean#L16) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 10 条 · 任一情形](条文补录001.lean#L1024) · [第 11 条 · 任一情形](条文补录001.lean#L1041) · [第 13 条 · 可选行为记录](条文补录9901.lean#L202) · [第 14 条 · 义务](行为规范003.lean#L20) · [第 16 条 · 分项义务](条文补录301.lean#L763) · [第 23 条 · 逐项权利核对](条文补录4301.lean#L108) · [第 24 条 · 义务](行为规范003.lean#L24) · [第 25 条 · 义务](行为规范003.lean#L28) · [第 26 条 · 义务](行为规范003.lean#L32) · [第 29 条 · 义务](行为规范003.lean#L36) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 32 条 · 义务](行为规范003.lean#L40) · [第 33 条 · 义务](行为规范003.lean#L44) · [第 34 条 · 义务](行为规范003.lean#L48) · [第 36 条 · 义务](行为规范003.lean#L52) · [第 37 条 · 阶段义务](条文补录501.lean#L158) · [第 39 条 · 义务](行为规范003.lean#L56) · [第 41 条 · 义务](行为规范003.lean#L60) · [第 43 条 · 主体权利行使](条文补录901.lean#L311) · [第 44 条 · 任一情形](条文补录001.lean#L1060) · [第 47 条 · 阶段义务](条文补录501.lean#L171) · [第 48 条 · 义务](行为规范003.lean#L64) · [第 49 条 · 参照执行与事项核对](条文补录8501.lean#L95) |
| [黑龙江省公路条例](原文/黑龙江省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 并重原则与两端核对](条文补录7701.lean#L11) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 7 条 · 制定编制主体](条文补录2201.lean#L311) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 9 条 · 数量下限](条文补录101.lean#L567) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 15 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L48) · [第 16 条 · 批准或同意等前提](条文补录501.lean#L184) · [第 17 条 · 标准规范核对](条文补录1401.lean#L39) · [第 18 条 · 办理管理主体](条文补录2201.lean#L324) · [第 20 条 · 办理管理主体](条文补录2201.lean#L337) · [第 21 条 · 数量下限](条文补录101.lean#L580) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 23 条 · 禁止](行为规范003.lean#L71) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 26 条 · 禁止行为](条文补录001.lean#L1081) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 30 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 31 条 · 必经手续要求](条文补录3501.lean#L13) · [第 32 条 · 禁止](行为规范003.lean#L75) · [第 35 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 37 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 38 条 · 罚款上限](条文补录101.lean#L598) · [第 39 条 · 罚款区间](数值规则.lean#L214) · [第 40 条 · 追责前提及认定核对](条文补录13701.lean#L155) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L117) |
| [黑龙江省内部审计条例](原文/黑龙江省内部审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 义务](行为规范003.lean#L82) · [第 7 条 · 普遍禁止](条文补录701.lean#L300) · [第 9 条 · 义务](行为规范003.lean#L86) · [第 11 条 · 数量下限](条文补录101.lean#L613) · [第 12 条 · 分项义务](条文补录301.lean#L782) · [第 13 条 · 两项禁止](条文补录601.lean#L326) · [第 14 条 · 规定要求核对](条文补录1401.lean#L52) · [第 15 条 · 分项义务](条文补录301.lean#L801) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 20 条 · 事后履责分支核对](条文补录3701.lean#L82) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 27 条 · 阶段义务](条文补录501.lean#L197) · [第 28 条 · 可选事项正反记录核对](条文补录9701.lean#L372) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 30 条 · 期限余量](数值规则.lean#L235) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 33 条 · 分句条件义务](条文补录601.lean#L339) · [第 34 条 · 可选事项正反记录核对](条文补录9701.lean#L392) · [第 35 条 · 施行日](条文补录14201.lean#L275) |
| [黑龙江省农产品气候品质评价促进条例](原文/黑龙江省农产品气候品质评价促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L825) · [第 4 条 · 义务](行为规范003.lean#L93) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 7 条 · 义务](行为规范003.lean#L97) · [第 8 条 · 义务](行为规范003.lean#L101) · [第 9 条 · 义务](行为规范003.lean#L105) · [第 10 条 · 义务](行为规范003.lean#L109) · [第 11 条 · 义务](行为规范003.lean#L113) · [第 12 条 · 义务](行为规范003.lean#L117) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 14 条 · 县级以上职责](条文补录701.lean#L313) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 16 条 · 条件许可行为](条文补录901.lean#L324) · [第 17 条 · 全部条件](条文补录001.lean#L1097) · [第 18 条 · 条件义务](条文补录401.lean#L470) · [第 19 条 · 义务](行为规范003.lean#L121) · [第 20 条 · 义务](行为规范003.lean#L125) · [第 22 条 · 义务](行为规范003.lean#L129) · [第 24 条 · 义务](行为规范003.lean#L133) · [第 27 条 · 按项核对可选方式](条文补录9301.lean#L131) · [第 28 条 · 普遍禁止](条文补录701.lean#L326) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 30 条 · 处理依据转引核对](条文补录13701.lean#L173) · [第 31 条 · 排除适用与事项核对](条文补录8501.lean#L109) · [第 32 条 · 施行日](条文补录001.lean#L1115) |
| [黑龙江省农村公路条例](原文/黑龙江省农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L841) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L115) · [第 4 条 · 义务](行为规范003.lean#L140) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 6 条 · 县级以上职责](条文补录701.lean#L339) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 8 条 · 阶段义务](条文补录501.lean#L210) · [第 9 条 · 义务](行为规范003.lean#L144) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L247) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 13 条 · 条件义务](条文补录401.lean#L483) · [第 14 条 · 报告报送要求](条文补录2401.lean#L141) · [第 15 条 · 义务](行为规范003.lean#L148) · [第 16 条 · 并列两项任务](条文补录1101.lean#L169) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 18 条 · 组织实施主体](条文补录2201.lean#L350) · [第 19 条 · 条件禁止](条文补录401.lean#L496) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 23 条 · 组织实施主体](条文补录2201.lean#L363) · [第 24 条 · 数量下限](条文补录101.lean#L625) · [第 25 条 · 阶段义务](条文补录501.lean#L223) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L194) · [第 27 条 · 逐年办理](条文补录1201.lean#L260) · [第 28 条 · 义务](行为规范003.lean#L152) · [第 29 条 · 数量下限](条文补录101.lean#L638) · [第 30 条 · 义务](行为规范003.lean#L156) · [第 31 条 · 直接负责事项](条文补录801.lean#L191) · [第 32 条 · 禁止行为](条文补录001.lean#L1128) · [第 33 条 · 期限余量](数值规则.lean#L248) · [第 34 条 · 义务](行为规范003.lean#L160) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 36 条 · 逐年活动日期核对](条文补录11301.lean#L26) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L273) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L130) · [第 42 条 · 罚款区间](条文补录001.lean#L1145) · [第 43 条 · 罚款上限](条文补录101.lean#L649) · [第 44 条 · 任一情形](条文补录001.lean#L1163) · [第 45 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 46 条 · 施行日](条文补录14201.lean#L289) |
| [黑龙江省农村可再生能源开发利用条例](原文/黑龙江省农村可再生能源开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 4 条 · 可选委托、授权及邀请](条文补录3101.lean#L390) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 6 条 · 义务限定核对·原则要求](条文补录10001.lean#L54) · [第 7 条 · 表彰奖励适用对象核对](条文补录4801.lean#L27) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 9 条 · 条件义务](条文补录401.lean#L509) · [第 11 条 · 并列行动分别核对](条文补录6001.lean#L130) · [第 12 条 · 并列两项任务](条文补录1101.lean#L182) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 14 条 · 义务](行为规范003.lean#L167) · [第 15 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 16 条 · 义务](行为规范003.lean#L171) · [第 17 条 · 标准规范核对](条文补录1401.lean#L65) · [第 18 条 · 分句条件禁止](条文补录601.lean#L352) · [第 19 条 · 并列行为核对](条文补录2301.lean#L96) · [第 20 条 · 登记备案要求](条文补录2401.lean#L154) · [第 22 条 · 义务](行为规范003.lean#L175) · [第 23 条 · 义务](行为规范003.lean#L179) · [第 24 条 · 义务](行为规范003.lean#L183) · [第 25 条 · 办理管理主体](条文补录2201.lean#L376) · [第 26 条 · 义务](行为规范003.lean#L187) · [第 27 条 · 义务](行为规范003.lean#L191) · [第 28 条 · 鼓励事项](条文补录1501.lean#L250) · [第 29 条 · 清单义务适用](条文补录2001.lean#L97) · [第 30 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 33 条 · 指定事件之后的办理记录](条文补录13601.lean#L90) · [第 34 条 · 义务](行为规范003.lean#L195) · [第 35 条 · 处分对象及认定核对](条文补录13701.lean#L191) · [第 36 条 · 任一情形](条文补录001.lean#L1181) · [第 37 条 · 罚款上限](条文补录101.lean#L662) · [第 38 条 · 完整前件与行权分支](条文补录13201.lean#L79) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 40 条 · 罚款区间](数值规则.lean#L265) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 42 条 · 分句条件义务](条文补录601.lean#L365) · [第 43 条 · 施行日](条文补录14201.lean#L303) |
| [黑龙江省农村扶贫开发条例](原文/黑龙江省农村扶贫开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1) | 25 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L858) · [第 3 条 · 层级履行核对](条文补录4701.lean#L73) · [第 4 条 · 县级以上职责](条文补录701.lean#L352) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 义务](行为规范003.lean#L202) · [第 7 条 · 义务](行为规范003.lean#L206) · [第 8 条 · 加强工作](条文补录1701.lean#L25) · [第 9 条 · 义务](行为规范003.lean#L210) · [第 10 条 · 义务](行为规范003.lean#L214) · [第 11 条 · 义务](行为规范003.lean#L218) · [第 12 条 · 并列两项任务](条文补录1101.lean#L195) · [第 13 条 · 义务](行为规范003.lean#L222) · [第 14 条 · 期限余量](数值规则.lean#L278) · [第 15 条 · 分句条件义务](条文补录601.lean#L378) · [第 16 条 · 义务](行为规范003.lean#L226) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 19 条 · 普遍禁止](条文补录701.lean#L365) · [第 20 条 · 义务](行为规范003.lean#L230) · [第 21 条 · 义务](行为规范003.lean#L234) · [第 22 条 · 如实提供](条文补录1201.lean#L286) · [第 23 条 · 责令事项核对](条文补录2601.lean#L54) · [第 24 条 · 责令改正主体](条文补录2201.lean#L389) · [第 25 条 · 施行日](条文补录14201.lean#L331) |
| [黑龙江省农村集体经济组织条例](原文/黑龙江省农村集体经济组织条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17) | 57 | [第 2 条 · 地域和事项](条文补录301.lean#L875) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 机构身份与应办事项记录](条文补录13401.lean#L82) · [第 5 条 · 义务](行为规范003.lean#L241) · [第 6 条 · 两项禁止](条文补录601.lean#L391) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L298) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 9 条 · 义务](行为规范003.lean#L245) · [第 11 条 · 可选行为记录](条文补录9901.lean#L221) · [第 12 条 · 比例上限](条文补录101.lean#L673) · [第 13 条 · 可选行为中的两个分支](条文补录11801.lean#L12) · [第 15 条 · 年满周岁](条文补录101.lean#L687) · [第 16 条 · 逐项权利行使核对](条文补录7901.lean#L30) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 18 条 · 义务](行为规范003.lean#L249) · [第 19 条 · 主体许可行为](条文补录901.lean#L337) · [第 20 条 · 直接负责事项](条文补录801.lean#L221) · [第 21 条 · 分句条件禁止](条文补录601.lean#L404) · [第 22 条 · 阶段义务](条文补录501.lean#L236) · [第 23 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 25 条 · 禁止](行为规范003.lean#L253) · [第 26 条 · 分句条件义务](条文补录601.lean#L417) · [第 27 条 · 必经手续要求](条文补录3501.lean#L27) · [第 28 条 · 条件许可行为](条文补录901.lean#L350) · [第 29 条 · 及时办理](条文补录1201.lean#L312) · [第 30 条 · 乡镇和街道职责](条文补录701.lean#L378) · [第 31 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 32 条 · 期限余量](数值规则.lean#L293) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 34 条 · 义务](行为规范003.lean#L257) · [第 35 条 · 义务](行为规范003.lean#L261) · [第 36 条 · 并列禁止记录核对](条文补录10101.lean#L72) · [第 37 条 · 义务](行为规范003.lean#L265) · [第 38 条 · 各级职责](条文补录701.lean#L391) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L311) · [第 41 条 · 加强工作](条文补录1701.lean#L38) · [第 42 条 · 数量下限](条文补录101.lean#L699) · [第 43 条 · 数量下限](条文补录101.lean#L711) · [第 44 条 · 义务](行为规范003.lean#L269) · [第 45 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 46 条 · 法律法规转致](条文补录1001.lean#L156) · [第 47 条 · 任一情形](条文补录001.lean#L1199) · [第 48 条 · 罚款区间](条文补录001.lean#L1220) · [第 49 条 · 罚款区间](条文补录001.lean#L1234) · [第 50 条 · 罚款区间](条文补录001.lean#L1248) · [第 51 条 · 罚款区间](条文补录001.lean#L1261) · [第 52 条 · 罚款区间](条文补录001.lean#L1274) · [第 53 条 · 责令事项及前提核对](条文补录13701.lean#L209) · [第 54 条 · 责令事项及前提核对](条文补录13701.lean#L227) · [第 55 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 56 条 · 制定编制主体](条文补录2201.lean#L402) · [第 57 条 · 施行日](条文补录14201.lean#L345) |
| [黑龙江省农民专业合作社条例](原文/黑龙江省农民专业合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 分工和明示地域核对](条文补录6801.lean#L55) · [第 4 条 · 义务](行为规范001.lean#L269) · [第 5 条 · 选项和选项分句分别核对](条文补录10301.lean#L60) · [第 6 条 · 可选事项正反记录核对](条文补录9701.lean#L432) · [第 7 条 · 义务](行为规范001.lean#L273) · [第 8 条 · 可选行为记录](条文补录9901.lean#L240) · [第 9 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 11 条 · 可选行为记录](条文补录9901.lean#L259) · [第 12 条 · 义务](行为规范001.lean#L277) · [第 13 条 · 组织职责核对](条文补录2801.lean#L156) · [第 14 条 · 义务](行为规范001.lean#L281) · [第 15 条 · 义务](行为规范001.lean#L285) · [第 16 条 · 加强工作](条文补录1701.lean#L51) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 18 条 · 义务](行为规范001.lean#L289) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 20 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 21 条 · 县级以上职责](条文补录701.lean#L404) · [第 23 条 · 按项核对政策支持](条文补录9301.lean#L148) · [第 25 条 · 义务](行为规范001.lean#L293) · [第 26 条 · 两项禁止](条文补录601.lean#L430) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 29 条 · 施行日](条文补录14201.lean#L359) |
| [黑龙江省农田水利条例](原文/黑龙江省农田水利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L891) · [第 3 条 · 义务](行为规范003.lean#L276) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 5 条 · 层级履行核对](条文补录4701.lean#L88) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L138) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 10 条 · 直接负责事项](条文补录801.lean#L236) · [第 11 条 · 各级职责](条文补录701.lean#L417) · [第 12 条 · 义务](行为规范003.lean#L280) · [第 13 条 · 义务](行为规范003.lean#L284) · [第 14 条 · 各级职责](条文补录701.lean#L430) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 17 条 · 并列两项任务](条文补录1101.lean#L208) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 19 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 20 条 · 通过字限定与同案行为核对](条文补录8101.lean#L176) · [第 22 条 · 义务](行为规范003.lean#L288) · [第 23 条 · 分句条件义务](条文补录601.lean#L443) · [第 24 条 · 分句条件义务](条文补录601.lean#L456) · [第 25 条 · 条件义务](条文补录401.lean#L522) · [第 26 条 · 禁止行为](条文补录001.lean#L1290) · [第 27 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 28 条 · 义务](行为规范003.lean#L292) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 30 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 32 条 · 普遍禁止](条文补录701.lean#L443) · [第 33 条 · 义务](行为规范003.lean#L296) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 35 条 · 义务](行为规范003.lean#L300) · [第 36 条 · 义务](行为规范003.lean#L304) · [第 37 条 · 决定审批主体](条文补录2201.lean#L415) · [第 38 条 · 任一情形](条文补录001.lean#L1308) · [第 39 条 · 责令事项核对](条文补录2601.lean#L68) · [第 40 条 · 罚款区间](数值规则.lean#L307) · [第 41 条 · 罚款区间](条文补录001.lean#L1326) · [第 44 条 · 法律行政法规转致](条文补录1001.lean#L182) · [第 45 条 · 施行日](条文补录14201.lean#L373) |
| [黑龙江省制止不正当价格行为和牟取暴利条例](原文/黑龙江省制止不正当价格行为和牟取暴利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7) | 20 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 7 条 · 及时办理](条文补录1201.lean#L325) · [第 8 条 · 任一情形](条文补录001.lean#L1339) · [第 9 条 · 择一事由和适用性核对](条文补录7901.lean#L52) · [第 10 条 · 明列事项的承办核对](条文补录10601.lean#L182) · [第 11 条 · 清单职权适用](条文补录2001.lean#L111) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 16 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 17 条 · 分句条件义务](条文补录601.lean#L469) · [第 18 条 · 追责前提及认定核对](条文补录13701.lean#L245) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L298) |
| [黑龙江省动物防疫条例](原文/黑龙江省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb) | 42 | [第 7 条 · 义务](行为规范003.lean#L311) · [第 8 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 9 条 · 义务](行为规范003.lean#L315) · [第 10 条 · 义务](行为规范003.lean#L319) · [第 11 条 · 义务](行为规范003.lean#L323) · [第 12 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 14 条 · 义务](行为规范003.lean#L327) · [第 17 条 · 义务](行为规范003.lean#L331) · [第 19 条 · 阶段义务](条文补录501.lean#L249) · [第 20 条 · 义务](行为规范003.lean#L335) · [第 21 条 · 条件义务](条文补录401.lean#L535) · [第 22 条 · 义务](行为规范003.lean#L339) · [第 30 条 · 县级以上职责](条文补录701.lean#L456) · [第 34 条 · 义务](行为规范003.lean#L343) · [第 36 条 · 义务](行为规范003.lean#L347) · [第 38 条 · 罚款区间](数值规则.lean#L320) · [第 39 条 · 倍数罚款](条文补录101.lean#L724) · [第 40 条 · 罚款区间](条文补录001.lean#L1359) · [第 42 条 · 施行日](条文补录001.lean#L1373) |
| [黑龙江省劳动保障监察条例](原文/黑龙江省劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 3 条 · 直接负责事项](条文补录801.lean#L251) · [第 4 条 · 主体许可行为](条文补录901.lean#L363) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L324) · [第 6 条 · 听取职责核对](条文补录2801.lean#L169) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 8 条 · 义务](行为规范003.lean#L354) · [第 10 条 · 主体许可行为](条文补录901.lean#L376) · [第 11 条 · 可选办理方式](条文补录3101.lean#L404) · [第 13 条 · 工作日数余量](条文补录001.lean#L1386) · [第 14 条 · 加强工作](条文补录1701.lean#L64) · [第 15 条 · 义务](行为规范003.lean#L358) · [第 16 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 17 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 18 条 · 期限余量](数值规则.lean#L333) · [第 19 条 · 任一情形](条文补录001.lean#L1399) · [第 20 条 · 数量下限](条文补录101.lean#L738) · [第 21 条 · 工作日数余量](条文补录001.lean#L1417) · [第 22 条 · 任一情形](条文补录001.lean#L1430) · [第 23 条 · 条件义务](条文补录401.lean#L548) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 25 条 · 数量上限](条文补录101.lean#L749) · [第 26 条 · 立即办理](条文补录1201.lean#L338) · [第 28 条 · 义务](行为规范003.lean#L362) · [第 29 条 · 义务](行为规范003.lean#L366) · [第 30 条 · 义务](行为规范003.lean#L370) · [第 31 条 · 工作日数余量](条文补录001.lean#L1451) · [第 32 条 · 罚款上限](条文补录101.lean#L760) · [第 33 条 · 分句条件义务](条文补录601.lean#L482) · [第 34 条 · 罚款区间](条文补录001.lean#L1464) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L263) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 37 条 · 罚款区间](条文补录001.lean#L1477) · [第 38 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 39 条 · 罚款区间](条文补录001.lean#L1490) · [第 40 条 · 罚款区间](条文补录001.lean#L1506) · [第 41 条 · 罚款区间](条文补录001.lean#L1519) · [第 42 条 · 罚款区间](条文补录001.lean#L1539) · [第 43 条 · 罚款区间](条文补录001.lean#L1556) · [第 44 条 · 倍数罚款](条文补录101.lean#L771) · [第 45 条 · 倍数罚款](条文补录101.lean#L792) · [第 46 条 · 列举情形之一](条文补录301.lean#L907) · [第 47 条 · 罚款区间](条文补录001.lean#L1569) · [第 49 条 · 列举情形之一](条文补录301.lean#L925) · [第 50 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 51 条 · 法律行政法规转致](条文补录1001.lean#L195) · [第 53 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 54 条 · 施行日](条文补录14201.lean#L387) |
| [黑龙江省劳动力市场管理条例](原文/黑龙江省劳动力市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 义务](行为规范003.lean#L377) · [第 5 条 · 职责分工事项](条文补录801.lean#L266) · [第 6 条 · 义务](行为规范003.lean#L381) · [第 7 条 · 组织及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 可选行为记录](条文补录9901.lean#L278) · [第 9 条 · 阶段义务](条文补录501.lean#L262) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 11 条 · 可选办理方式](条文补录3101.lean#L418) · [第 12 条 · 条件权利行使](条文补录901.lean#L389) · [第 13 条 · 按项核对可选方式](条文补录9301.lean#L165) · [第 14 条 · 禁止行为](条文补录001.lean#L1582) · [第 15 条 · 阶段义务](条文补录501.lean#L275) · [第 16 条 · 义务](行为规范003.lean#L385) · [第 17 条 · 义务](行为规范003.lean#L389) · [第 18 条 · 数量上限](条文补录101.lean#L808) · [第 19 条 · 期限余量](数值规则.lean#L346) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 21 条 · 全部条件](条文补录001.lean#L1601) · [第 22 条 · 直接负责事项](条文补录801.lean#L281) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 24 条 · 按项核对可选方式](条文补录9301.lean#L182) · [第 25 条 · 禁止行为](条文补录001.lean#L1618) · [第 26 条 · 并列义务](条文补录401.lean#L561) · [第 27 条 · 义务](行为规范003.lean#L393) · [第 28 条 · 提前量](条文补录101.lean#L821) · [第 29 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 30 条 · 并列行为核对](条文补录2301.lean#L110) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 33 条 · 处罚条件及认定核对](条文补录13701.lean#L281) · [第 34 条 · 限期指令核对](条文补录2601.lean#L82) · [第 35 条 · 任一情形](条文补录001.lean#L1638) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 37 条 · 处罚条件及认定核对](条文补录13701.lean#L299) · [第 38 条 · 任一情形](条文补录001.lean#L1656) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 40 条 · 条件许可行为](条文补录901.lean#L402) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L221) · [第 42 条 · 施行日](条文补录14201.lean#L401) |
| [黑龙江省医疗保障基金监督管理条例](原文/黑龙江省医疗保障基金监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4) | 65 | [第 2 条 · 地域和事项](条文补录301.lean#L947) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 义务](行为规范003.lean#L400) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 7 条 · 并列四项任务](条文补录1101.lean#L221) · [第 8 条 · 县级以上职责](条文补录701.lean#L469) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 10 条 · 登记备案要求](条文补录2401.lean#L167) · [第 11 条 · 禁止行为](条文补录001.lean#L1676) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 13 条 · 县级以上职责](条文补录701.lean#L482) · [第 14 条 · 义务](行为规范003.lean#L404) · [第 17 条 · 县级以上职责](条文补录701.lean#L495) · [第 18 条 · 义务](行为规范003.lean#L408) · [第 19 条 · 义务](行为规范003.lean#L412) · [第 20 条 · 义务](行为规范003.lean#L416) · [第 21 条 · 义务](行为规范003.lean#L420) · [第 22 条 · 义务](行为规范003.lean#L424) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 24 条 · 义务](行为规范003.lean#L428) · [第 25 条 · 义务](行为规范003.lean#L432) · [第 26 条 · 日数余量](条文补录001.lean#L1695) · [第 27 条 · 工作日数余量](条文补录001.lean#L1709) · [第 28 条 · 义务](行为规范003.lean#L436) · [第 29 条 · 义务](行为规范003.lean#L440) · [第 30 条 · 义务](行为规范003.lean#L444) · [第 31 条 · 义务](行为规范003.lean#L448) · [第 33 条 · 支持事项](条文补录1501.lean#L292) · [第 34 条 · 义务](行为规范003.lean#L452) · [第 35 条 · 义务](行为规范003.lean#L456) · [第 36 条 · 义务](行为规范003.lean#L460) · [第 37 条 · 规定要求核对](条文补录1401.lean#L91) · [第 41 条 · 分项禁止](条文补录301.lean#L964) · [第 43 条 · 义务](行为规范003.lean#L464) · [第 44 条 · 禁止](行为规范003.lean#L468) · [第 46 条 · 义务](行为规范003.lean#L472) · [第 47 条 · 县级以上职责](条文补录701.lean#L508) · [第 48 条 · 义务](行为规范003.lean#L476) · [第 49 条 · 主体许可行为](条文补录901.lean#L415) · [第 50 条 · 县级以上职责](条文补录701.lean#L521) · [第 51 条 · 义务](行为规范003.lean#L480) · [第 52 条 · 义务](行为规范003.lean#L484) · [第 53 条 · 完整前件与适用依据分支](条文补录13201.lean#L96) · [第 54 条 · 清单许可适用](条文补录2001.lean#L125) · [第 55 条 · 义务](行为规范003.lean#L488) · [第 56 条 · 义务](行为规范003.lean#L492) · [第 57 条 · 义务](行为规范003.lean#L496) · [第 58 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 60 条 · 倍数罚款](条文补录101.lean#L833) · [第 61 条 · 罚款区间](条文补录001.lean#L1723) · [第 62 条 · 罚款区间](数值规则.lean#L359) · [第 65 条 · 施行日](条文补录001.lean#L1736) |
| [黑龙江省历史文化建筑保护条例](原文/黑龙江省历史文化建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05) | 45 | [第 2 条 · 地域和事项](条文补录301.lean#L986) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 直接负责事项](条文补录801.lean#L311) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 6 条 · 公示公开要求](条文补录2401.lean#L180) · [第 7 条 · 义务](行为规范003.lean#L503) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L147) · [第 10 条 · 择一事由和适用性核对](条文补录7901.lean#L68) · [第 11 条 · 组织活动](条文补录1701.lean#L77) · [第 13 条 · 日数余量](条文补录001.lean#L1749) · [第 14 条 · 期限余量](数值规则.lean#L372) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 17 条 · 规定要求核对](条文补录1401.lean#L117) · [第 18 条 · 限定方式与行使权利](条文补录13801.lean#L62) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 20 条 · 阶段义务](条文补录501.lean#L288) · [第 21 条 · 义务](行为规范003.lean#L507) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 25 条 · 禁令和义务分句分别核对](条文补录10301.lean#L76) · [第 27 条 · 分句条件义务](条文补录601.lean#L495) · [第 28 条 · 条件义务](条文补录401.lean#L574) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 31 条 · 义务](行为规范003.lean#L511) · [第 32 条 · 条件义务](条文补录401.lean#L587) · [第 33 条 · 清单许可适用](条文补录2001.lean#L139) · [第 34 条 · 明列事项的承办核对](条文补录10601.lean#L199) · [第 35 条 · 鼓励事项](条文补录1501.lean#L306) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 38 条 · 罚款区间](条文补录001.lean#L1763) · [第 39 条 · 罚款区间](条文补录001.lean#L1776) · [第 40 条 · 罚款区间](条文补录001.lean#L1789) · [第 41 条 · 罚款区间](条文补录001.lean#L1802) · [第 42 条 · 罚款区间](条文补录001.lean#L1815) · [第 43 条 · 分项释义同一对象核对](条文补录9201.lean#L26) |
| [黑龙江省县、乡两级人民代表大会代表选举工作实施细则](原文/黑龙江省县、乡两级人民代表大会代表选举工作实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e) | 60 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L65) · [第 9 条 · 并列原则分项复核](条文补录5901.lean#L101) · [第 11 条 · 报告报送要求](条文补录2401.lean#L193) · [第 14 条 · 及时办理](条文补录1201.lean#L351) · [第 17 条 · 指定事件之后的办理记录](条文补录13601.lean#L106) · [第 18 条 · 数量上限](条文补录101.lean#L848) · [第 19 条 · 决定审批主体](条文补录2201.lean#L428) · [第 20 条 · 期限余量](数值规则.lean#L385) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 23 条 · 可选行为记录](条文补录9901.lean#L297) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 28 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L432) · [第 36 条 · 文件送达要求](条文补录2401.lean#L206) · [第 38 条 · 条件义务](条文补录401.lean#L600) · [第 39 条 · 比例下限](条文补录101.lean#L861) · [第 41 条 · 公示公开要求](条文补录2401.lean#L219) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 44 条 · 普遍禁止](条文补录701.lean#L534) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 47 条 · 数量上限](条文补录101.lean#L874) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L572) · [第 49 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 51 条 · 禁止](行为规范003.lean#L518) · [第 53 条 · 行使条件与完整事项](条文补录2101.lean#L337) · [第 54 条 · 过半数](条文补录101.lean#L887) · [第 55 条 · 条件义务](条文补录401.lean#L613) · [第 56 条 · 指定事件之后的办理记录](条文补录13601.lean#L122) · [第 60 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) |
| [黑龙江省反不正当竞争条例](原文/黑龙江省反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L160) · [第 4 条 · 义务](行为规范003.lean#L525) · [第 5 条 · 主体权利行使](条文补录901.lean#L428) · [第 6 条 · 禁止](行为规范003.lean#L529) · [第 7 条 · 逐项禁令核对](条文补录4301.lean#L124) · [第 8 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 9 条 · 禁止行为与对象同案核对](条文补录7601.lean#L380) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 13 条 · 禁止行为与对象同案核对](条文补录7601.lean#L396) · [第 16 条 · 条件义务](条文补录401.lean#L626) · [第 18 条 · 阶段禁止](条文补录501.lean#L301) · [第 20 条 · 按项核对明列禁止](条文补录9301.lean#L199) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L140) · [第 22 条 · 列举禁令的行为命中](条文补录12801.lean#L63) · [第 23 条 · 数量上限](条文补录101.lean#L905) · [第 24 条 · 日数余量](条文补录001.lean#L1828) · [第 26 条 · 如实提供](条文补录1201.lean#L364) · [第 27 条 · 条件许可行为](条文补录901.lean#L441) · [第 28 条 · 倍数罚款](条文补录101.lean#L920) · [第 29 条 · 罚款区间](条文补录001.lean#L1841) · [第 30 条 · 罚款区间](条文补录001.lean#L1857) · [第 31 条 · 倍数罚款](条文补录101.lean#L934) · [第 32 条 · 罚款区间](数值规则.lean#L399) · [第 33 条 · 罚款区间](条文补录001.lean#L1871) · [第 34 条 · 倍数罚款](条文补录101.lean#L949) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L317) · [第 37 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 38 条 · 条件许可行为](条文补录901.lean#L454) · [第 39 条 · 赔偿和致损归属核对](条文补录13701.lean#L335) · [第 40 条 · 追责前提及认定核对](条文补录13701.lean#L353) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L247) · [第 42 条 · 施行日](条文补录14201.lean#L415) |
| [黑龙江省反家庭暴力条例](原文/黑龙江省反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c) | 42 | [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 4 条 · 条件义务](条文补录401.lean#L639) · [第 5 条 · 义务](行为规范001.lean#L300) · [第 6 条 · 县级以上职责](条文补录701.lean#L547) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 8 条 · 义务](行为规范001.lean#L304) · [第 9 条 · 并列行为核对](条文补录2301.lean#L124) · [第 10 条 · 并列两项任务](条文补录1101.lean#L234) · [第 11 条 · 义务](行为规范001.lean#L308) · [第 12 条 · 义务](行为规范001.lean#L312) · [第 13 条 · 义务](行为规范001.lean#L316) · [第 15 条 · 并列行动分别核对](条文补录6001.lean#L175) · [第 16 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 17 条 · 义务](行为规范001.lean#L320) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L190) · [第 21 条 · 条件义务](条文补录401.lean#L652) · [第 23 条 · 列举情形之一](条文补录301.lean#L1003) · [第 26 条 · 条件许可行为](条文补录901.lean#L467) · [第 27 条 · 数量上限](条文补录101.lean#L963) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 32 条 · 县级以上职责](条文补录701.lean#L560) · [第 33 条 · 分项义务](条文补录301.lean#L1025) · [第 34 条 · 适用语境与选择办理](条文补录13801.lean#L79) · [第 35 条 · 县级以上职责](条文补录701.lean#L573) · [第 37 条 · 办理程度核对](条文补录2501.lean#L169) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L273) |
| [黑龙江省反窃电条例](原文/黑龙江省反窃电条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 各级职责](条文补录701.lean#L586) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 7 条 · 义务](行为规范003.lean#L536) · [第 8 条 · 义务](行为规范003.lean#L540) · [第 9 条 · 与字限定与同案行为核对](条文补录8101.lean#L191) · [第 10 条 · 及时办理](条文补录1201.lean#L377) · [第 11 条 · 事项发生阶段核对](条文补录7001.lean#L101) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 13 条 · 办理管理主体](条文补录2201.lean#L441) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 15 条 · 任一情形](条文补录001.lean#L1884) · [第 17 条 · 义务分支的明文例外](条文补录11501.lean#L30) · [第 18 条 · 数量上限](条文补录101.lean#L975) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 24 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 25 条 · 数量下限](条文补录101.lean#L988) · [第 26 条 · 禁止](行为规范003.lean#L544) · [第 27 条 · 义务](行为规范003.lean#L548) · [第 28 条 · 条件义务](条文补录401.lean#L665) · [第 29 条 · 日数余量](条文补录001.lean#L1907) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 32 条 · 分项义务](条文补录301.lean#L1045) · [第 33 条 · 工作日数余量](条文补录001.lean#L1924) · [第 34 条 · 逐项职权核对](条文补录4301.lean#L156) · [第 35 条 · 日数余量](条文补录001.lean#L1939) · [第 36 条 · 义务](行为规范003.lean#L552) · [第 38 条 · 分句条件义务](条文补录601.lean#L508) · [第 40 条 · 期限余量](数值规则.lean#L412) · [第 41 条 · 倍数罚款](条文补录101.lean#L1004) · [第 42 条 · 罚款区间](条文补录001.lean#L1955) · [第 43 条 · 罚款区间](条文补录001.lean#L1969) · [第 44 条 · 任一情形](条文补录001.lean#L1982) · [第 45 条 · 任一情形](条文补录001.lean#L1997) · [第 46 条 · 任一情形](条文补录001.lean#L2013) · [第 47 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 48 条 · 分句条件义务](条文补录601.lean#L521) · [第 50 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) |
| [黑龙江省反间谍安全防范条例](原文/黑龙江省反间谍安全防范条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d) | 44 | [第 2 条 · 地域和事项](条文补录301.lean#L1064) · [第 7 条 · 义务](行为规范003.lean#L559) · [第 8 条 · 义务](行为规范003.lean#L563) · [第 10 条 · 义务](行为规范003.lean#L567) · [第 11 条 · 义务](行为规范003.lean#L571) · [第 12 条 · 义务](行为规范003.lean#L575) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 15 条 · 及时办理](条文补录1201.lean#L403) · [第 23 条 · 村居委员会职责](条文补录701.lean#L599) · [第 25 条 · 义务](行为规范003.lean#L579) · [第 27 条 · 逐年办理](条文补录1201.lean#L416) · [第 28 条 · 义务](行为规范003.lean#L583) · [第 29 条 · 义务](行为规范003.lean#L587) · [第 30 条 · 义务](行为规范003.lean#L591) · [第 34 条 · 义务](行为规范003.lean#L595) · [第 36 条 · 义务](行为规范003.lean#L599) · [第 44 条 · 施行日](条文补录001.lean#L2032) |
| [黑龙江省发展乡镇企业条例](原文/黑龙江省发展乡镇企业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9) | 34 | [第 3 条 · 义务](行为规范001.lean#L327) · [第 5 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 11 条 · 义务](行为规范001.lean#L331) · [第 13 条 · 义务](行为规范001.lean#L335) · [第 22 条 · 义务](行为规范001.lean#L339) · [第 26 条 · 义务](行为规范001.lean#L343) · [第 31 条 · 条件许可行为](条文补录901.lean#L480) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L299) · [第 34 条 · 施行日](条文补录14201.lean#L429) |
| [黑龙江省司法鉴定管理条例](原文/黑龙江省司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 义务](行为规范003.lean#L606) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 6 条 · 直接负责事项](条文补录801.lean#L341) · [第 7 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 9 条 · 并列行为核对](条文补录2301.lean#L138) · [第 10 条 · 日数余量](条文补录001.lean#L2045) · [第 12 条 · 义务](行为规范003.lean#L610) · [第 14 条 · 分句条件禁止](条文补录601.lean#L534) · [第 15 条 · 全部条件](条文补录001.lean#L2061) · [第 16 条 · 列举情形之一](条文补录301.lean#L1080) · [第 18 条 · 工作日数余量](条文补录001.lean#L2079) · [第 19 条 · 任一情形](条文补录001.lean#L2095) · [第 20 条 · 任一情形](条文补录001.lean#L2113) · [第 21 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 22 条 · 分项义务](条文补录301.lean#L1102) · [第 23 条 · 分项义务](条文补录301.lean#L1126) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 25 条 · 列举情形之一](条文补录301.lean#L1152) · [第 27 条 · 列举情形之一](条文补录301.lean#L1175) · [第 29 条 · 列举情形之一](条文补录301.lean#L1194) · [第 30 条 · 任一情形](条文补录001.lean#L2133) · [第 31 条 · 列举情形之一](条文补录301.lean#L1218) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 34 条 · 在字限定与同案行为核对](条文补录8101.lean#L206) · [第 35 条 · 义务](行为规范003.lean#L614) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L216) · [第 37 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 38 条 · 期限余量](数值规则.lean#L425) · [第 39 条 · 责令停止事项核对](条文补录8901.lean#L41) · [第 40 条 · 罚款区间](条文补录001.lean#L2150) · [第 41 条 · 罚款区间](条文补录001.lean#L2173) · [第 43 条 · 办理事项与权限核对](条文补录9801.lean#L156) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 45 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 47 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 48 条 · 施行日](条文补录14201.lean#L443) |
| [黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例](原文/黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 6 条 · 义务](行为规范003.lean#L621) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L265) · [第 8 条 · 明确事项核对](条文补录3001.lean#L103) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L250) · [第 12 条 · 日数余量](条文补录001.lean#L2196) · [第 13 条 · 日数余量](条文补录001.lean#L2212) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 15 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 16 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 17 条 · 义务](行为规范003.lean#L625) · [第 18 条 · 工作日数余量](条文补录001.lean#L2226) · [第 19 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L48) · [第 20 条 · 直接负责事项](条文补录801.lean#L356) · [第 21 条 · 日数余量](条文补录001.lean#L2240) · [第 22 条 · 阶段义务](条文补录501.lean#L314) · [第 23 条 · 条件许可行为](条文补录901.lean#L493) · [第 24 条 · 条件义务](条文补录401.lean#L678) · [第 25 条 · 可选办理方式](条文补录3101.lean#L446) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L363) · [第 27 条 · 可选行为记录](条文补录9901.lean#L316) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L267) · [第 29 条 · 完整前件与指定办理分支](条文补录13201.lean#L113) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 32 条 · 条件义务](条文补录401.lean#L691) · [第 34 条 · 日数余量](条文补录001.lean#L2259) · [第 35 条 · 期限余量](数值规则.lean#L441) · [第 38 条 · 条件授权分支核对](条文补录3701.lean#L152) · [第 39 条 · 义务](行为规范003.lean#L629) · [第 40 条 · 义务](行为规范003.lean#L633) · [第 41 条 · 义务](行为规范003.lean#L637) · [第 42 条 · 义务](行为规范003.lean#L641) · [第 44 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 45 条 · 施行日](条文补录14201.lean#L457) |
| [黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定](原文/黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L284) · [第 6 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 8 条 · 义务](行为规范001.lean#L350) · [第 9 条 · 清单义务适用](条文补录2001.lean#L153) · [第 10 条 · 可选行为记录](条文补录9901.lean#L335) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 12 条 · 分句条件义务](条文补录601.lean#L560) · [第 13 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 15 条 · 事项发生阶段核对](条文补录7001.lean#L131) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L283) · [第 17 条 · 条件许可行为](条文补录901.lean#L506) · [第 18 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 19 条 · 报告报送要求](条文补录2401.lean#L232) · [第 21 条 · 条件许可行为](条文补录901.lean#L519) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L612) · [第 25 条 · 许可条件与依据](条文补录2101.lean#L376) · [第 26 条 · 施行日](条文补录14201.lean#L471) |
| [黑龙江省合同格式条款监督条例](原文/黑龙江省合同格式条款监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284da3ee0c5d) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 地域和事项](条文补录301.lean#L1241) · [第 4 条 · 职责分工事项](条文补录801.lean#L371) · [第 5 条 · 并列原则分项复核](条文补录5901.lean#L116) · [第 6 条 · 日数余量](条文补录001.lean#L2272) · [第 7 条 · 日数余量](条文补录001.lean#L2294) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 10 条 · 条件授权分支核对](条文补录3701.lean#L180) · [第 11 条 · 条件义务](条文补录401.lean#L704) · [第 12 条 · 日数余量](条文补录001.lean#L2307) · [第 13 条 · 日数余量](条文补录001.lean#L2322) · [第 14 条 · 期限余量](数值规则.lean#L454) · [第 15 条 · 日数余量](条文补录001.lean#L2336) · [第 16 条 · 条件授权分支核对](条文补录3701.lean#L194) · [第 18 条 · 条件许可行为](条文补录901.lean#L532) · [第 19 条 · 处罚条件及认定核对](条文补录13701.lean#L371) · [第 20 条 · 罚款区间](条文补录001.lean#L2349) · [第 21 条 · 任一情形](条文补录001.lean#L2362) · [第 22 条 · 参照执行与事项核对](条文补录8501.lean#L165) |
| [黑龙江省哈尔滨新区条例](原文/黑龙江省哈尔滨新区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 4 条 · 并列三项任务](条文补录1101.lean#L247) · [第 5 条 · 明示办理依据和办理记录](条文补录10901.lean#L131) · [第 6 条 · 主体许可行为](条文补录901.lean#L545) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L632) · [第 8 条 · 义务和选项分句分别核对](条文补录10301.lean#L92) · [第 9 条 · 义务](行为规范003.lean#L648) · [第 10 条 · 须事先取得批准](条文补录1301.lean#L403) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L301) · [第 12 条 · 义务](行为规范003.lean#L652) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L389) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 15 条 · 统筹职责核对](条文补录2801.lean#L195) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 17 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 19 条 · 义务](行为规范003.lean#L656) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L429) · [第 21 条 · 主体许可行为](条文补录901.lean#L558) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L301) · [第 23 条 · 并列三项任务](条文补录1101.lean#L260) · [第 24 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L402) · [第 28 条 · 许可条件与方式](条文补录2101.lean#L415) · [第 29 条 · 制定文件](条文补录1601.lean#L311) · [第 30 条 · 支持职责核对](条文补录2801.lean#L221) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 33 条 · 办理程度核对](条文补录2501.lean#L182) · [第 35 条 · 鼓励事项](条文补录1501.lean#L334) · [第 36 条 · 义务](行为规范003.lean#L660) · [第 37 条 · 制定文件](条文补录1601.lean#L324) · [第 38 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 39 条 · 禁止事项正反记录核对](条文补录9701.lean#L652) · [第 40 条 · 主体许可行为](条文补录901.lean#L571) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 43 条 · 许可条件与方式](条文补录2101.lean#L428) · [第 45 条 · 制定文件](条文补录1601.lean#L350) · [第 46 条 · 可选办理方式](条文补录3101.lean#L460) · [第 47 条 · 鼓励事项](条文补录1501.lean#L348) · [第 48 条 · 主语或事项与履行记录](条文补录10701.lean#L319) · [第 49 条 · 主体许可行为](条文补录901.lean#L584) · [第 50 条 · 主语或事项与履行记录](条文补录10701.lean#L337) · [第 51 条 · 办理程度核对](条文补录2501.lean#L195) · [第 53 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 54 条 · 条件许可行为](条文补录901.lean#L597) · [第 55 条 · 并列两项任务](条文补录1101.lean#L273) · [第 56 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 57 条 · 健全或完善事项](条文补录1601.lean#L376) · [第 58 条 · 及时办理](条文补录1201.lean#L442) · [第 59 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 60 条 · 施行日](条文补录001.lean#L2380) |
| [黑龙江省哲学社会科学普及条例](原文/黑龙江省哲学社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L1257) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L152) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 9 条 · 义务](行为规范003.lean#L667) · [第 11 条 · 分项义务](条文补录301.lean#L1274) · [第 12 条 · 义务](行为规范003.lean#L671) · [第 13 条 · 义务](行为规范003.lean#L675) · [第 14 条 · 义务](行为规范003.lean#L679) · [第 15 条 · 义务](行为规范003.lean#L683) · [第 16 条 · 县级以上职责](条文补录701.lean#L612) · [第 17 条 · 义务](行为规范003.lean#L687) · [第 18 条 · 县级以上职责](条文补录701.lean#L625) · [第 19 条 · 结合特定情况办理](条文补录1801.lean#L142) · [第 21 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L66) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L372) · [第 23 条 · 并列两项任务](条文补录1101.lean#L286) · [第 24 条 · 并列行动分别核对](条文补录6001.lean#L205) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L208) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 28 条 · 并列行动分别核对](条文补录6001.lean#L220) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 31 条 · 普遍禁止](条文补录701.lean#L638) · [第 32 条 · 义务](行为规范003.lean#L691) · [第 33 条 · 义务](行为规范003.lean#L695) · [第 34 条 · 义务](行为规范003.lean#L699) · [第 35 条 · 义务](行为规范003.lean#L703) · [第 36 条 · 县级以上职责](条文补录701.lean#L651) · [第 37 条 · 可选手段及所属事项核对](条文补录9001.lean#L41) · [第 38 条 · 义务](行为规范003.lean#L707) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L402) · [第 40 条 · 普遍禁止](条文补录701.lean#L664) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 42 条 · 倍数罚款](条文补录101.lean#L1018) · [第 43 条 · 责令限期改正事项核对](条文补录8901.lean#L56) · [第 44 条 · 责令改正事项核对](条文补录8901.lean#L71) · [第 45 条 · 另有规定转致核对](条文补录3301.lean#L110) · [第 46 条 · 施行日](条文补录001.lean#L2393) |
| [黑龙江省固体废物污染防治条例](原文/黑龙江省固体废物污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 4 条 · 普遍义务](条文补录701.lean#L677) · [第 5 条 · 义务](行为规范001.lean#L368) · [第 6 条 · 职责分工事项](条文补录801.lean#L386) · [第 7 条 · 义务](行为规范001.lean#L372) · [第 8 条 · 政策表述与资格](条文补录1901.lean#L433) · [第 9 条 · 并列行为核对](条文补录2301.lean#L152) · [第 10 条 · 义务](行为规范001.lean#L376) · [第 11 条 · 主体许可行为](条文补录901.lean#L610) · [第 12 条 · 义务](行为规范001.lean#L380) · [第 13 条 · 义务](行为规范001.lean#L384) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 15 条 · 并列行为核对](条文补录2301.lean#L166) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 17 条 · 同句分段核对禁止与义务](条文补录13001.lean#L84) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 19 条 · 鼓励事项](条文补录1501.lean#L362) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L455) · [第 23 条 · 条件义务](条文补录401.lean#L717) · [第 24 条 · 数量上限](条文补录101.lean#L1033) · [第 28 条 · 县级以上职责](条文补录701.lean#L690) · [第 29 条 · 义务](行为规范001.lean#L388) · [第 31 条 · 义务](行为规范001.lean#L392) · [第 32 条 · 义务](行为规范001.lean#L396) · [第 33 条 · 县级以上职责](条文补录701.lean#L703) · [第 34 条 · 义务](行为规范001.lean#L400) · [第 35 条 · 普遍义务](条文补录701.lean#L716) · [第 36 条 · 义务](行为规范001.lean#L404) · [第 37 条 · 可选组织及规划](条文补录3101.lean#L474) · [第 38 条 · 县级以上职责](条文补录701.lean#L729) · [第 39 条 · 义务](行为规范001.lean#L408) · [第 40 条 · 完整前件与指定办理分支](条文补录13201.lean#L130) · [第 41 条 · 施行日](条文补录14201.lean#L499) |
| [黑龙江省国家工作人员宪法宣誓办法](原文/黑龙江省国家工作人员宪法宣誓办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01661e32434f01f6) | 11 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L120) · [第 2 条 · 履行方式限定核对](条文补录6201.lean#L90) · [第 4 条 · 组织实施主体](条文补录2201.lean#L454) · [第 5 条 · 组织实施主体](条文补录2201.lean#L467) · [第 6 条 · 组织实施主体](条文补录2201.lean#L480) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L174) · [第 8 条 · 组织实施主体](条文补录2201.lean#L493) · [第 9 条 · 事项发生阶段核对](条文补录7001.lean#L146) · [第 10 条 · 参照依据与可比性记录](条文补录13501.lean#L42) · [第 11 条 · 施行日](条文补录001.lean#L2406) |
| [黑龙江省土地管理条例](原文/黑龙江省土地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L1295) · [第 3 条 · 加强工作](条文补录1701.lean#L90) · [第 4 条 · 直接负责事项](条文补录801.lean#L401) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 6 条 · 分项义务](条文补录301.lean#L1311) · [第 7 条 · 规划方案核对](条文补录1401.lean#L130) · [第 8 条 · 决定审批主体](条文补录2201.lean#L506) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [第 10 条 · 义务](行为规范001.lean#L415) · [第 11 条 · 义务](行为规范001.lean#L419) · [第 12 条 · 义务](行为规范001.lean#L423) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 14 条 · 办理程度核对](条文补录2501.lean#L221) · [第 15 条 · 分句条件义务](条文补录601.lean#L573) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 17 条 · 条件义务](条文补录401.lean#L730) · [第 18 条 · 条件义务](条文补录401.lean#L743) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 22 条 · 另有规定转致核对](条文补录3301.lean#L124) · [第 23 条 · 并列行为核对](条文补录2301.lean#L180) · [第 24 条 · 规划方案核对](条文补录1401.lean#L143) · [第 25 条 · 义务](行为规范001.lean#L427) · [第 26 条 · 必经手续要求](条文补录3501.lean#L41) · [第 27 条 · 办理事项与权限核对](条文补录9801.lean#L192) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 33 条 · 按参照援引核对办理](条文补录9401.lean#L202) · [第 34 条 · 事前手续条件分支](条文补录3501.lean#L55) · [第 35 条 · 可选委托、授权及邀请](条文补录3101.lean#L488) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 38 条 · 义务](行为规范001.lean#L431) · [第 39 条 · 完整前件与适用依据分支](条文补录13201.lean#L147) · [第 40 条 · 规划方案核对](条文补录1401.lean#L156) · [第 42 条 · 分句条件义务](条文补录601.lean#L586) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 45 条 · 直接负责事项](条文补录801.lean#L416) · [第 46 条 · 义务](行为规范001.lean#L435) · [第 48 条 · 条件许可行为](条文补录901.lean#L623) · [第 50 条 · 可选行为记录](条文补录9901.lean#L354) · [第 51 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 52 条 · 条件义务](条文补录401.lean#L756) · [第 53 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 56 条 · 已有规定转致核对](条文补录3301.lean#L138) · [第 57 条 · 施行日](条文补录14201.lean#L513) |
| [黑龙江省地方各级人民代表大会代表工作条例](原文/黑龙江省地方各级人民代表大会代表工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403) | 63 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L390) · [第 5 条 · 义务](行为规范003.lean#L714) · [第 6 条 · 义务](行为规范003.lean#L718) · [第 7 条 · 逐项权利核对](条文补录4301.lean#L172) · [第 8 条 · 分项义务](条文补录301.lean#L1331) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 11 条 · 各级职责](条文补录701.lean#L742) · [第 13 条 · 义务](行为规范003.lean#L722) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L454) · [第 15 条 · 主体权利行使](条文补录901.lean#L636) · [第 16 条 · 条件许可行为](条文补录901.lean#L649) · [第 18 条 · 条件许可行为](条文补录901.lean#L662) · [第 19 条 · 主体权利行使](条文补录901.lean#L675) · [第 20 条 · 主体权利行使](条文补录901.lean#L688) · [第 21 条 · 主体权利行使](条文补录901.lean#L701) · [第 23 条 · 主体权利行使](条文补录901.lean#L714) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 25 条 · 主体许可行为](条文补录901.lean#L727) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L692) · [第 29 条 · 可选行为记录](条文补录9901.lean#L373) · [第 30 条 · 及时办理](条文补录1201.lean#L468) · [第 31 条 · 主体权利行使](条文补录901.lean#L740) · [第 33 条 · 主体许可行为](条文补录901.lean#L753) · [第 34 条 · 明示办理依据和办理记录](条文补录10901.lean#L148) · [第 35 条 · 条件权利行使](条文补录901.lean#L766) · [第 38 条 · 立即办理](条文补录1201.lean#L481) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 40 条 · 所据情况和办理记录](条文补录10901.lean#L165) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 43 条 · 义务](行为规范003.lean#L726) · [第 44 条 · 义务](行为规范003.lean#L730) · [第 45 条 · 及时办理](条文补录1201.lean#L494) · [第 46 条 · 义务](行为规范003.lean#L734) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L712) · [第 49 条 · 主语或事项与履行记录](条文补录10701.lean#L355) · [第 50 条 · 通知告知要求](条文补录2401.lean#L245) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L467) · [第 52 条 · 阶段义务](条文补录501.lean#L327) · [第 53 条 · 阶段义务](条文补录501.lean#L340) · [第 54 条 · 处分对象及认定核对](条文补录13701.lean#L389) · [第 55 条 · 明示途径核对](条文补录2701.lean#L272) · [第 56 条 · 义务](行为规范003.lean#L738) · [第 57 条 · 义务](行为规范003.lean#L742) · [第 58 条 · 义务和禁令分句分别核对](条文补录10301.lean#L108) · [第 59 条 · 主体权利行使](条文补录901.lean#L779) · [第 60 条 · 列举情形之一](条文补录301.lean#L1354) · [第 61 条 · 列举情形之一](条文补录301.lean#L1372) · [第 63 条 · 施行日](条文补录001.lean#L2419) |
| [黑龙江省城乡规划条例](原文/黑龙江省城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d) | 58 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 义务](行为规范003.lean#L749) · [第 5 条 · 义务](行为规范003.lean#L753) · [第 6 条 · 县级以上职责](条文补录701.lean#L755) · [第 7 条 · 规定要求核对](条文补录1401.lean#L182) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 10 条 · 事前履责分支核对](条文补录3701.lean#L250) · [第 11 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 13 条 · 规划方案核对](条文补录1401.lean#L195) · [第 14 条 · 会同职责核对](条文补录2801.lean#L234) · [第 15 条 · 会同分工核对](条文补录4401.lean#L28) · [第 16 条 · 标准规范核对](条文补录1401.lean#L208) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 18 条 · 分句条件义务](条文补录601.lean#L599) · [第 19 条 · 义务](行为规范003.lean#L757) · [第 20 条 · 任一情形](条文补录001.lean#L2432) · [第 21 条 · 任一情形](条文补录001.lean#L2449) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 23 条 · 登记备案要求](条文补录2401.lean#L258) · [第 24 条 · 义务](行为规范003.lean#L761) · [第 25 条 · 分项义务](条文补录301.lean#L1395) · [第 26 条 · 分项义务](条文补录301.lean#L1414) · [第 27 条 · 条件义务](条文补录401.lean#L769) · [第 28 条 · 对字限定与同案行为核对](条文补录8101.lean#L221) · [第 29 条 · 分项义务](条文补录301.lean#L1433) · [第 30 条 · 条件义务](条文补录401.lean#L782) · [第 31 条 · 日数余量](条文补录001.lean#L2465) · [第 32 条 · 任一情形](条文补录001.lean#L2481) · [第 33 条 · 条件禁止](条文补录401.lean#L795) · [第 34 条 · 期限余量](数值规则.lean#L468) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 36 条 · 条件义务](条文补录401.lean#L808) · [第 37 条 · 单项禁止记录核对](条文补录10101.lean#L132) · [第 38 条 · 条件义务](条文补录401.lean#L821) · [第 39 条 · 并列义务](条文补录401.lean#L834) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L732) · [第 41 条 · 日数余量](条文补录001.lean#L2501) · [第 42 条 · 日数余量](条文补录001.lean#L2515) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 44 条 · 单项禁止记录核对](条文补录10101.lean#L152) · [第 45 条 · 义务](行为规范003.lean#L765) · [第 46 条 · 逐年办理](条文补录1201.lean#L507) · [第 47 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 48 条 · 义务](行为规范003.lean#L769) · [第 49 条 · 分句条件义务](条文补录601.lean#L612) · [第 50 条 · 数量下限](条文补录101.lean#L1044) · [第 51 条 · 任一情形](条文补录001.lean#L2529) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 53 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 54 条 · 任一情形](条文补录001.lean#L2548) · [第 55 条 · 任一情形](条文补录001.lean#L2565) · [第 56 条 · 条件与规范方向核对](条文补录7001.lean#L161) · [第 58 条 · 施行日](条文补录14201.lean#L527) |
| [黑龙江省城市供热条例](原文/黑龙江省城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7) | 61 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 4 条 · 并列行为核对](条文补录2301.lean#L194) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 6 条 · 义务](行为规范003.lean#L776) · [第 7 条 · 并列原则核对](条文补录1401.lean#L221) · [第 8 条 · 禁止](行为规范003.lean#L780) · [第 9 条 · 义务](行为规范003.lean#L784) · [第 10 条 · 并列义务](条文补录401.lean#L847) · [第 11 条 · 规划方案核对](条文补录1401.lean#L234) · [第 12 条 · 普遍禁止](条文补录701.lean#L768) · [第 13 条 · 并列义务](条文补录401.lean#L860) · [第 14 条 · 条件义务](条文补录401.lean#L873) · [第 15 条 · 分句条件禁止](条文补录601.lean#L625) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 18 条 · 办理管理主体](条文补录2201.lean#L519) · [第 19 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 21 条 · 分项义务](条文补录301.lean#L1454) · [第 22 条 · 分项义务](条文补录301.lean#L1477) · [第 23 条 · 日数余量](条文补录001.lean#L2581) · [第 24 条 · 列举情形之一](条文补录301.lean#L1498) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 26 条 · 义务](行为规范003.lean#L788) · [第 27 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 28 条 · 及时办理](条文补录1201.lean#L520) · [第 29 条 · 数量下限](条文补录101.lean#L1055) · [第 30 条 · 批准或同意等前提](条文补录501.lean#L353) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 33 条 · 日数余量](条文补录001.lean#L2594) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L752) · [第 35 条 · 义务](行为规范003.lean#L792) · [第 36 条 · 分项禁止](条文补录301.lean#L1524) · [第 37 条 · 条件义务](条文补录401.lean#L886) · [第 38 条 · 义务履行逐份记录核对](条文补录9101.lean#L408) · [第 39 条 · 数量下限](条文补录101.lean#L1066) · [第 40 条 · 分句条件义务](条文补录601.lean#L638) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 43 条 · 可选行为记录](条文补录9901.lean#L392) · [第 45 条 · 并列两项任务](条文补录1101.lean#L299) · [第 46 条 · 义务](行为规范003.lean#L796) · [第 47 条 · 禁止行为](条文补录001.lean#L2613) · [第 48 条 · 未办手续禁止分支](条文补录3501.lean#L69) · [第 49 条 · 分句条件义务](条文补录601.lean#L651) · [第 50 条 · 遵照依据核对](条文补录2701.lean#L298) · [第 51 条 · 条件禁止](条文补录401.lean#L899) · [第 52 条 · 办理管理主体](条文补录2201.lean#L532) · [第 53 条 · 当时履责分支核对](条文补录3701.lean#L264) · [第 54 条 · 阶段义务](条文补录501.lean#L366) · [第 55 条 · 条件下的两项义务](条文补录601.lean#L664) · [第 56 条 · 罚款区间](条文补录001.lean#L2631) · [第 57 条 · 罚款区间](条文补录001.lean#L2647) · [第 58 条 · 罚款区间](条文补录001.lean#L2671) · [第 59 条 · 罚款区间](数值规则.lean#L481) · [第 60 条 · 任一情形](条文补录001.lean#L2687) · [第 61 条 · 施行日](条文补录14201.lean#L541) |
| [黑龙江省城市市容和环境卫生管理条例](原文/黑龙江省城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 3 条 · 县级以上职责](条文补录701.lean#L781) · [第 4 条 · 义务](行为规范003.lean#L803) · [第 5 条 · 义务](行为规范003.lean#L807) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 7 条 · 义务](行为规范003.lean#L811) · [第 8 条 · 义务](行为规范003.lean#L815) · [第 9 条 · 办理管理主体](条文补录2201.lean#L545) · [第 10 条 · 主体许可行为](条文补录901.lean#L792) · [第 12 条 · 义务](行为规范003.lean#L819) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 14 条 · 同句分段核对义务与义务](条文补录13001.lean#L102) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 17 条 · 及时办理](条文补录1201.lean#L533) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L690) · [第 19 条 · 并列义务](条文补录401.lean#L912) · [第 20 条 · 义务](行为规范003.lean#L823) · [第 21 条 · 并列行为核对](条文补录2301.lean#L208) · [第 22 条 · 及时办理](条文补录1201.lean#L546) · [第 23 条 · 事项发生阶段核对](条文补录7001.lean#L176) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 25 条 · 义务](行为规范003.lean#L827) · [第 26 条 · 普遍禁止](条文补录701.lean#L794) · [第 27 条 · 并列义务](条文补录401.lean#L925) · [第 28 条 · 义务](行为规范003.lean#L831) · [第 29 条 · 免费办理](条文补录1201.lean#L559) · [第 30 条 · 禁止分支的明文例外](条文补录11501.lean#L48) · [第 31 条 · 条件许可行为](条文补录901.lean#L805) · [第 32 条 · 条件义务](条文补录401.lean#L938) · [第 33 条 · 并列义务](条文补录401.lean#L951) · [第 34 条 · 并列两项任务](条文补录1101.lean#L312) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L572) · [第 36 条 · 擅自行为限制](条文补录1301.lean#L468) · [第 37 条 · 及时办理](条文补录1201.lean#L585) · [第 38 条 · 同案履行及禁止核对](条文补录6001.lean#L235) · [第 40 条 · 罚款区间](数值规则.lean#L494) · [第 41 条 · 罚款区间](条文补录001.lean#L2705) · [第 42 条 · 罚款区间](条文补录002.lean#L14) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L325) · [第 47 条 · 参照执行与事项核对](条文补录8501.lean#L193) · [第 48 条 · 施行日](条文补录14201.lean#L555) |
| [黑龙江省城市房地产开发管理条例](原文/黑龙江省城市房地产开发管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d) | 32 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L373) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 5 条 · 规划方案核对](条文补录1401.lean#L247) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L115) · [第 7 条 · 并列三项任务](条文补录1101.lean#L325) · [第 8 条 · 并列原则分项复核](条文补录5901.lean#L146) · [第 10 条 · 规定要求核对](条文补录1401.lean#L260) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L426) · [第 12 条 · 义务](行为规范003.lean#L838) · [第 14 条 · 分句条件义务](条文补录601.lean#L703) · [第 15 条 · 条件下的义务与禁止](条文补录601.lean#L716) · [第 16 条 · 义务](行为规范003.lean#L842) · [第 17 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L234) · [第 20 条 · 阶段义务](条文补录501.lean#L379) · [第 21 条 · 规定要求核对](条文补录1401.lean#L273) · [第 22 条 · 办理程度核对](条文补录2501.lean#L247) · [第 23 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [第 24 条 · 罚款区间](条文补录002.lean#L46) · [第 25 条 · 处罚条件及认定核对](条文补录13701.lean#L407) · [第 26 条 · 罚款区间](数值规则.lean#L507) · [第 27 条 · 责令事项核对](条文补录2601.lean#L96) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 29 条 · 阶段义务](条文补录501.lean#L392) · [第 30 条 · 参照执行与事项核对](条文补录8501.lean#L207) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L338) · [第 32 条 · 施行日](条文补录14201.lean#L569) |
| [黑龙江省城市清除冰雪条例](原文/黑龙江省城市清除冰雪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L182) · [第 5 条 · 本级或同级预算列入核对](条文补录12101.lean#L43) · [第 6 条 · 办理管理主体](条文补录2201.lean#L558) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L210) · [第 8 条 · 可选行为及其限定核对](条文补录7601.lean#L524) · [第 9 条 · 并列行为核对](条文补录2301.lean#L222) · [第 10 条 · 阶段义务](条文补录501.lean#L405) · [第 11 条 · 期限余量](数值规则.lean#L520) · [第 12 条 · 及时办理](条文补录1201.lean#L598) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L391) · [第 14 条 · 明示前提的承办核对](条文补录10601.lean#L216) · [第 15 条 · 标准规范核对](条文补录1401.lean#L286) · [第 16 条 · 义务](行为规范003.lean#L849) · [第 17 条 · 阶段义务](条文补录501.lean#L418) · [第 18 条 · 阶段禁止](条文补录501.lean#L431) · [第 19 条 · 并列义务](条文补录401.lean#L964) · [第 20 条 · 义务](行为规范003.lean#L853) · [第 21 条 · 任一情形](条文补录002.lean#L59) · [第 22 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 23 条 · 责令事项及前提核对](条文补录13701.lean#L425) · [第 26 条 · 参照执行与事项核对](条文补录8501.lean#L235) · [第 27 条 · 可选行为逐份记录核对](条文补录9101.lean#L444) · [第 28 条 · 施行日](条文补录14201.lean#L600) |
| [黑龙江省城镇公有房产管理条例](原文/黑龙江省城镇公有房产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08) | 47 | [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L249) · [第 9 条 · 完整前件与指定办理分支](条文补录13201.lean#L164) · [第 12 条 · 指定事件之后的办理记录](条文补录13601.lean#L138) · [第 14 条 · 可选行为记录](条文补录9901.lean#L411) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 16 条 · 可选行为记录](条文补录9901.lean#L430) · [第 19 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L502) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L462) · [第 30 条 · 办理管理主体](条文补录2201.lean#L571) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L228) · [第 34 条 · 同版引条前件](条文补录10201.lean#L12) · [第 35 条 · 机关承办候选逐项核对](条文补录6601.lean#L90) · [第 36 条 · 罚款区间](数值规则.lean#L538) · [第 37 条 · 罚款上限](条文补录101.lean#L1080) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 44 条 · 可选参照与事项核对](条文补录8501.lean#L263) · [第 45 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 47 条 · 施行日](条文补录14201.lean#L614) |
| [黑龙江省城镇燃气管理条例](原文/黑龙江省城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L1546) · [第 3 条 · 并列原则核对](条文补录1401.lean#L299) · [第 4 条 · 义务](行为规范003.lean#L860) · [第 5 条 · 职责分工事项](条文补录801.lean#L431) · [第 6 条 · 义务](行为规范003.lean#L864) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L250) · [第 8 条 · 加强工作](条文补录1701.lean#L103) · [第 9 条 · 义务](行为规范003.lean#L868) · [第 10 条 · 条件义务](条文补录401.lean#L977) · [第 11 条 · 工作日数余量](条文补录002.lean#L77) · [第 12 条 · 日数余量](条文补录002.lean#L91) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L409) · [第 14 条 · 明确事项核对](条文补录3001.lean#L116) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L207) · [第 16 条 · 公示公开要求](条文补录2401.lean#L271) · [第 18 条 · 分项义务](条文补录301.lean#L1562) · [第 19 条 · 工作日数余量](条文补录002.lean#L106) · [第 20 条 · 分项义务](条文补录301.lean#L1584) · [第 21 条 · 分项义务](条文补录301.lean#L1604) · [第 23 条 · 分句条件义务](条文补录601.lean#L729) · [第 24 条 · 并列义务](条文补录401.lean#L990) · [第 25 条 · 条件义务](条文补录401.lean#L1003) · [第 26 条 · 期限余量](数值规则.lean#L553) · [第 27 条 · 条件许可行为](条文补录901.lean#L818) · [第 28 条 · 日数余量](条文补录002.lean#L126) · [第 29 条 · 工作日数余量](条文补录002.lean#L140) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L428) · [第 31 条 · 分项义务](条文补录301.lean#L1623) · [第 33 条 · 规定要求核对](条文补录1401.lean#L312) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L265) · [第 35 条 · 主体权利行使](条文补录901.lean#L831) · [第 36 条 · 阶段义务](条文补录501.lean#L444) · [第 37 条 · 并列行为核对](条文补录2301.lean#L236) · [第 38 条 · 条件义务](条文补录401.lean#L1016) · [第 39 条 · 立即办理](条文补录1201.lean#L611) · [第 42 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 44 条 · 分句条件禁止](条文补录601.lean#L742) · [第 45 条 · 罚款区间](条文补录002.lean#L153) · [第 46 条 · 罚款区间](条文补录002.lean#L166) · [第 47 条 · 罚款区间](条文补录002.lean#L179) · [第 48 条 · 罚款区间](条文补录002.lean#L192) · [第 49 条 · 罚款区间](条文补录002.lean#L205) · [第 50 条 · 限期指令核对](条文补录2601.lean#L110) · [第 51 条 · 罚款区间](条文补录002.lean#L218) · [第 52 条 · 罚款区间](条文补录002.lean#L231) · [第 53 条 · 罚款区间](条文补录002.lean#L244) · [第 54 条 · 释义及其明列示例核对](条文补录9201.lean#L41) · [第 55 条 · 参照执行与事项核对](条文补录8501.lean#L277) · [第 56 条 · 施行日](条文补录14201.lean#L628) |
| [黑龙江省大气污染防治条例](原文/黑龙江省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和事项](条文补录301.lean#L1642) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L427) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 6 条 · 义务](行为规范003.lean#L875) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L376) · [第 8 条 · 标准规范核对](条文补录1401.lean#L325) · [第 9 条 · 事前履责分支核对](条文补录3701.lean#L278) · [第 10 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 11 条 · 义务](行为规范003.lean#L879) · [第 13 条 · 并列行为核对](条文补录2301.lean#L250) · [第 14 条 · 条件义务](条文补录401.lean#L1029) · [第 15 条 · 义务](行为规范003.lean#L883) · [第 17 条 · 规定要求核对](条文补录1401.lean#L338) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L755) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 20 条 · 义务](行为规范003.lean#L887) · [第 22 条 · 义务](行为规范003.lean#L891) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 26 条 · 机构职责及分工核对](条文补录8401.lean#L26) · [第 27 条 · 分句条件义务](条文补录601.lean#L768) · [第 28 条 · 办理程度核对](条文补录2501.lean#L260) · [第 30 条 · 义务](行为规范003.lean#L895) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 32 条 · 义务](行为规范003.lean#L899) · [第 33 条 · 义务](行为规范003.lean#L903) · [第 34 条 · 义务](行为规范003.lean#L907) · [第 35 条 · 义务](行为规范003.lean#L911) · [第 36 条 · 加强工作](条文补录1701.lean#L116) · [第 37 条 · 义务](行为规范003.lean#L915) · [第 38 条 · 义务](行为规范003.lean#L919) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 41 条 · 主体许可行为](条文补录901.lean#L844) · [第 42 条 · 条件禁止](条文补录401.lean#L1042) · [第 43 条 · 及时办理](条文补录1201.lean#L624) · [第 44 条 · 义务](行为规范003.lean#L923) · [第 45 条 · 义务](行为规范003.lean#L927) · [第 46 条 · 标准规范核对](条文补录1401.lean#L351) · [第 47 条 · 义务和义务分句分别核对](条文补录10301.lean#L124) · [第 48 条 · 义务](行为规范003.lean#L931) · [第 49 条 · 义务](行为规范003.lean#L935) · [第 50 条 · 义务](行为规范003.lean#L939) · [第 51 条 · 许可条件与依据](条文补录2101.lean#L480) · [第 52 条 · 义务](行为规范003.lean#L943) · [第 53 条 · 制定文件](条文补录1601.lean#L467) · [第 54 条 · 分句条件义务](条文补录601.lean#L781) · [第 55 条 · 义务](行为规范003.lean#L947) · [第 56 条 · 义务履行逐份记录核对](条文补录9101.lean#L480) · [第 57 条 · 义务分支的明文例外](条文补录11501.lean#L66) · [第 58 条 · 制度建立和完善分项核对](条文补录7201.lean#L116) · [第 59 条 · 制定文件](条文补录1601.lean#L480) · [第 60 条 · 分句条件义务](条文补录601.lean#L794) · [第 62 条 · 责任转致核对](条文补录3301.lean#L152) · [第 63 条 · 罚款区间](条文补录002.lean#L257) · [第 66 条 · 罚款区间](条文补录002.lean#L270) · [第 67 条 · 罚款区间](数值规则.lean#L567) · [第 68 条 · 罚款区间](条文补录002.lean#L285) · [第 69 条 · 责令事项核对](条文补录2601.lean#L124) · [第 70 条 · 同案两步履行核对](条文补录6001.lean#L280) · [第 71 条 · 可选行为及其限定核对](条文补录7601.lean#L556) · [第 72 条 · 施行日](条文补录14201.lean#L642) |
| [黑龙江省女职工劳动保护条例](原文/黑龙江省女职工劳动保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L1658) · [第 3 条 · 义务](行为规范003.lean#L954) · [第 4 条 · 分项义务](条文补录301.lean#L1674) · [第 5 条 · 义务](行为规范003.lean#L958) · [第 6 条 · 义务](行为规范003.lean#L962) · [第 7 条 · 禁止行为](条文补录002.lean#L298) · [第 8 条 · 明确事项核对](条文补录3001.lean#L129) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 10 条 · 分项义务](条文补录301.lean#L1695) · [第 11 条 · 分句条件义务](条文补录601.lean#L807) · [第 12 条 · 办理管理主体](条文补录2201.lean#L597) · [第 13 条 · 主体许可行为](条文补录901.lean#L857) · [第 14 条 · 未满周岁](条文补录101.lean#L1091) · [第 15 条 · 鼓励事项](条文补录1501.lean#L390) · [第 17 条 · 义务](行为规范003.lean#L966) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L637) · [第 22 条 · 日数余量](条文补录002.lean#L316) · [第 24 条 · 罚款区间](数值规则.lean#L580) · [第 25 条 · 责令事项及前提核对](条文补录13701.lean#L461) · [第 26 条 · 罚款区间](条文补录002.lean#L329) · [第 27 条 · 罚款区间](条文补录002.lean#L344) · [第 30 条 · 施行日](条文补录002.lean#L357) |
| [黑龙江省奶业条例](原文/黑龙江省奶业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533) | 55 | [第 5 条 · 义务](行为规范001.lean#L457) · [第 6 条 · 义务](行为规范001.lean#L461) · [第 9 条 · 义务](行为规范001.lean#L465) · [第 14 条 · 义务](行为规范001.lean#L469) · [第 18 条 · 义务](行为规范001.lean#L473) · [第 23 条 · 义务](行为规范001.lean#L477) · [第 32 条 · 义务](行为规范001.lean#L481) · [第 36 条 · 同案履行及禁止核对](条文补录6001.lean#L295) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 43 条 · 及时办理](条文补录1201.lean#L650) · [第 55 条 · 施行日](条文补录14201.lean#L670) |
| [黑龙江省宗教事务条例](原文/黑龙江省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L166) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L172) · [第 4 条 · 规定要求核对](条文补录1401.lean#L364) · [第 5 条 · 加强工作](条文补录1701.lean#L129) · [第 6 条 · 义务](行为规范003.lean#L973) · [第 7 条 · 义务](行为规范003.lean#L977) · [第 8 条 · 义务](行为规范003.lean#L981) · [第 9 条 · 义务](行为规范003.lean#L985) · [第 10 条 · 义务](行为规范003.lean#L989) · [第 11 条 · 公示公开要求](条文补录2401.lean#L284) · [第 12 条 · 义务](行为规范003.lean#L993) · [第 13 条 · 并列行为核对](条文补录2301.lean#L264) · [第 14 条 · 义务](行为规范003.lean#L997) · [第 15 条 · 分句条件义务](条文补录601.lean#L820) · [第 16 条 · 期限余量](数值规则.lean#L593) · [第 17 条 · 任一情形](条文补录002.lean#L370) · [第 18 条 · 日数余量](条文补录002.lean#L386) · [第 19 条 · 义务](行为规范003.lean#L1001) · [第 20 条 · 义务](行为规范003.lean#L1005) · [第 21 条 · 行使条件与依据](条文补录2101.lean#L493) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L663) · [第 23 条 · 数量上限](条文补录101.lean#L1109) · [第 24 条 · 并列原则核对](条文补录1401.lean#L377) · [第 25 条 · 条件义务](条文补录401.lean#L1055) · [第 26 条 · 数量上限](条文补录101.lean#L1122) · [第 27 条 · 条件义务](条文补录401.lean#L1068) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L259) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L493) · [第 30 条 · 阶段义务](条文补录501.lean#L457) · [第 32 条 · 条件义务](条文补录401.lean#L1081) · [第 33 条 · 分句条件义务](条文补录601.lean#L833) · [第 34 条 · 普遍禁止](条文补录701.lean#L807) · [第 35 条 · 并列禁止记录核对](条文补录10101.lean#L172) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 37 条 · 并列义务](条文补录401.lean#L1094) · [第 38 条 · 义务](行为规范003.lean#L1009) · [第 41 条 · 分句条件义务](条文补录601.lean#L846) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 43 条 · 法律法规转致](条文补录1001.lean#L351) · [第 44 条 · 责令事项核对](条文补录2601.lean#L138) · [第 45 条 · 罚款区间](条文补录002.lean#L399) · [第 46 条 · 施行日](条文补录14201.lean#L684) |
| [黑龙江省实施《中华人民共和国人民防空法》条例](原文/黑龙江省实施《中华人民共和国人民防空法》条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed001d6472b41) | 32 | [第 5 条 · 职责分工事项](条文补录801.lean#L446) · [第 6 条 · 义务](行为规范001.lean#L503) · [第 8 条 · 义务](行为规范001.lean#L507) · [第 9 条 · 周期办理](条文补录1201.lean#L676) · [第 16 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 18 条 · 义务](行为规范001.lean#L511) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L506) · [第 20 条 · 义务](行为规范001.lean#L515) · [第 22 条 · 义务](行为规范001.lean#L519) · [第 23 条 · 义务](行为规范001.lean#L523) · [第 24 条 · 指定主体实际经办的核对](条文补录13901.lean#L265) · [第 25 条 · 义务](行为规范001.lean#L527) · [第 30 条 · 阶段义务](条文补录501.lean#L470) · [第 32 条 · 施行日](条文补录14201.lean#L712) |
| [黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L445) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L282) · [第 6 条 · 各级职责](条文补录701.lean#L820) · [第 7 条 · 并列两项任务](条文补录1101.lean#L338) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L299) · [第 9 条 · 报告报送要求](条文补录2401.lean#L297) · [第 12 条 · 主体许可行为](条文补录901.lean#L870) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L516) · [第 16 条 · 日数余量](条文补录002.lean#L416) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L519) · [第 18 条 · 阶段义务](条文补录501.lean#L483) · [第 19 条 · 日数余量](条文补录002.lean#L432) · [第 20 条 · 分句条件义务](条文补录601.lean#L859) · [第 21 条 · 可选决策程序](条文补录3101.lean#L530) · [第 22 条 · 期限余量](数值规则.lean#L608) · [第 23 条 · 义务](行为规范003.lean#L1016) · [第 24 条 · 阶段义务](条文补录501.lean#L496) · [第 25 条 · 明示办理依据和办理记录](条文补录10901.lean#L199) · [第 26 条 · 条件许可行为](条文补录901.lean#L883) · [第 27 条 · 义务](行为规范003.lean#L1020) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 29 条 · 分句条件义务](条文补录601.lean#L872) · [第 30 条 · 义务](行为规范003.lean#L1024) · [第 31 条 · 条件许可行为](条文补录901.lean#L896) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L532) · [第 33 条 · 义务](行为规范003.lean#L1028) · [第 34 条 · 义务](行为规范003.lean#L1032) · [第 35 条 · 义务](行为规范003.lean#L1036) · [第 36 条 · 义务](行为规范003.lean#L1040) · [第 37 条 · 义务](行为规范003.lean#L1044) · [第 38 条 · 可选组织及规划](条文补录3101.lean#L544) · [第 39 条 · 日数余量](条文补录002.lean#L445) · [第 42 条 · 明列事项的承办核对](条文补录10601.lean#L250) · [第 43 条 · 条件许可行为](条文补录901.lean#L909) · [第 44 条 · 主体许可行为](条文补录901.lean#L922) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L545) · [第 46 条 · 可选行为记录](条文补录9901.lean#L449) · [第 47 条 · 及时办理](条文补录1201.lean#L689) · [第 48 条 · 日数余量](条文补录002.lean#L460) · [第 49 条 · 当时履责分支核对](条文补录3701.lean#L292) · [第 50 条 · 当场办理](条文补录1201.lean#L702) · [第 51 条 · 可选议事与提交程序](条文补录3101.lean#L558) · [第 52 条 · 可选行为记录](条文补录9901.lean#L468) · [第 53 条 · 及时办理](条文补录1201.lean#L715) · [第 54 条 · 及时办理](条文补录1201.lean#L728) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L142) · [第 56 条 · 行使条件与完整事项](条文补录2101.lean#L558) · [第 57 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [第 59 条 · 许可条件与完整事项](条文补录2101.lean#L571) · [第 60 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 61 条 · 办理事项与权限核对](条文补录9801.lean#L246) · [第 62 条 · 许可条件与完整事项](条文补录2101.lean#L584) · [第 63 条 · 条件义务](条文补录401.lean#L1107) · [第 64 条 · 义务](行为规范003.lean#L1048) · [第 65 条 · 条件许可行为](条文补录901.lean#L935) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L597) · [第 67 条 · 明示记载内容核对](条文补录3001.lean#L155) · [第 68 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 69 条 · 过半数](条文补录101.lean#L1143) · [第 70 条 · 可选决策程序](条文补录3101.lean#L572) · [第 72 条 · 按参照援引核对办理](条文补录9401.lean#L278) · [第 73 条 · 按明文援引核对办理](条文补录9401.lean#L297) · [第 74 条 · 明示办理依据和办理记录](条文补录10901.lean#L216) · [第 75 条 · 施行日](条文补录14201.lean#L740) |
| [黑龙江省实施《中华人民共和国妇女权益保障法》办法](原文/黑龙江省实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c) | 48 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 3 条 · 义务](行为规范003.lean#L1055) · [第 4 条 · 义务](行为规范003.lean#L1059) · [第 6 条 · 听取职责核对](条文补录2801.lean#L247) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L498) · [第 9 条 · 阶段义务](条文补录501.lean#L509) · [第 10 条 · 义务](行为规范003.lean#L1063) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L463) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L516) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L311) · [第 14 条 · 单项禁止记录核对](条文补录10101.lean#L192) · [第 15 条 · 并列三项任务](条文补录1101.lean#L351) · [第 16 条 · 另有规定例外核对](条文补录8001.lean#L116) · [第 17 条 · 分句条件禁止](条文补录601.lean#L885) · [第 18 条 · 禁止事项正反记录核对](条文补录9701.lean#L772) · [第 20 条 · 可选办理方式](条文补录3101.lean#L586) · [第 22 条 · 禁止分支的明文例外](条文补录11501.lean#L84) · [第 23 条 · 义务](行为规范003.lean#L1067) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L481) · [第 29 条 · 禁止行为](条文补录002.lean#L475) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 31 条 · 并列义务](条文补录401.lean#L1120) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 34 条 · 条件与规范方向核对](条文补录7001.lean#L191) · [第 35 条 · 履行时间限定核对](条文补录6201.lean#L106) · [第 36 条 · 阶段义务](条文补录501.lean#L522) · [第 37 条 · 同版引条前件](条文补录10201.lean#L30) · [第 38 条 · 责令改正事项核对](条文补录8901.lean#L86) · [第 39 条 · 罚款区间](数值规则.lean#L622) · [第 40 条 · 责令事项核对](条文补录2601.lean#L152) · [第 43 条 · 机关承办候选逐项核对](条文补录6601.lean#L106) · [第 44 条 · 责令事项核对](条文补录2601.lean#L166) · [第 45 条 · 追责前提及认定核对](条文补录13701.lean#L479) · [第 48 条 · 施行日](条文补录14201.lean#L754) |
| [黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a) | 28 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L192) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 3 条 · 可选承办与办理环节](条文补录6501.lean#L506) · [第 4 条 · 直接负责事项](条文补录801.lean#L461) · [第 5 条 · 根据实际情况办理](条文补录1801.lean#L194) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L499) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L222) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L522) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L792) · [第 12 条 · 履行方式限定核对](条文补录6201.lean#L122) · [第 15 条 · 履行方式限定核对](条文补录6201.lean#L138) · [第 16 条 · 两项禁止](条文补录601.lean#L898) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L610) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L237) · [第 19 条 · 普遍禁止](条文补录701.lean#L833) · [第 20 条 · 期限余量](数值规则.lean#L636) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L252) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L320) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L324) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L572) · [第 26 条 · 处分对象及认定核对](条文补录13701.lean#L497) · [第 27 条 · 列举情形择一核对](条文补录4201.lean#L151) |
| [黑龙江省实施《中华人民共和国民族区域自治法》办法](原文/黑龙江省实施《中华人民共和国民族区域自治法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2f88532df) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L210) · [第 2 条 · 义务](行为规范004.lean#L12) · [第 3 条 · 义务](行为规范004.lean#L16) · [第 4 条 · 期限余量](数值规则.lean#L652) · [第 5 条 · 义务](行为规范004.lean#L20) · [第 6 条 · 条件下的两项义务](条文补录601.lean#L911) · [第 7 条 · 义务](行为规范004.lean#L24) · [第 8 条 · 义务](行为规范004.lean#L28) · [第 9 条 · 义务](行为规范004.lean#L32) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L264) · [第 11 条 · 义务](行为规范004.lean#L36) · [第 12 条 · 义务](行为规范004.lean#L40) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L534) · [第 15 条 · 义务](行为规范004.lean#L44) · [第 16 条 · 义务](行为规范004.lean#L48) · [第 17 条 · 义务](行为规范004.lean#L52) · [第 18 条 · 义务](行为规范004.lean#L56) · [第 19 条 · 义务](行为规范004.lean#L60) · [第 20 条 · 义务](行为规范004.lean#L64) · [第 21 条 · 义务](行为规范004.lean#L68) · [第 22 条 · 义务](行为规范004.lean#L72) · [第 23 条 · 分句条件义务](条文补录601.lean#L924) · [第 24 条 · 阶段义务](条文补录501.lean#L535) · [第 25 条 · 实际情况和需要核对](条文补录7401.lean#L86) · [第 26 条 · 义务](行为规范004.lean#L76) · [第 27 条 · 义务](行为规范004.lean#L80) · [第 28 条 · 义务](行为规范004.lean#L84) · [第 29 条 · 参照事件与行动次序核对](条文补录8201.lean#L56) · [第 30 条 · 义务](行为规范004.lean#L88) · [第 31 条 · 义务](行为规范004.lean#L92) · [第 32 条 · 指定主体实际经办的核对](条文补录13901.lean#L316) · [第 33 条 · 施行日](条文补录14201.lean#L782) |
| [黑龙江省实施《中华人民共和国气象法》办法](原文/黑龙江省实施《中华人民共和国气象法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb73cd0e0f53) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L101) · [第 2 条 · 直接负责事项](条文补录801.lean#L476) · [第 3 条 · 办理程度核对](条文补录2501.lean#L273) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L506) · [第 5 条 · 办理管理主体](条文补录2201.lean#L610) · [第 6 条 · 义务](行为规范004.lean#L99) · [第 7 条 · 义务](行为规范004.lean#L103) · [第 8 条 · 义务](行为规范004.lean#L107) · [第 11 条 · 批准或同意等前提](条文补录501.lean#L548) · [第 12 条 · 禁止事项正反记录核对](条文补录9701.lean#L812) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L316) · [第 15 条 · 分句条件义务](条文补录601.lean#L937) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 17 条 · 义务](行为规范004.lean#L111) · [第 18 条 · 义务](行为规范004.lean#L115) · [第 19 条 · 义务](行为规范004.lean#L119) · [第 20 条 · 阶段义务](条文补录501.lean#L561) · [第 21 条 · 条件义务](条文补录401.lean#L1133) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L741) · [第 23 条 · 符合要求核对](条文补录3801.lean#L166) · [第 25 条 · 分句条件义务](条文补录601.lean#L950) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L538) · [第 28 条 · 限期指令核对](条文补录2601.lean#L180) · [第 29 条 · 罚款区间](数值规则.lean#L665) · [第 30 条 · 任一情形](条文补录002.lean#L495) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L364) |
| [黑龙江省实施《中华人民共和国水法》条例](原文/黑龙江省实施《中华人民共和国水法》条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域和事项](条文补录301.lean#L1715) · [第 3 条 · 义务](行为规范004.lean#L126) · [第 4 条 · 义务](行为规范004.lean#L130) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L130) · [第 6 条 · 制定文件](条文补录1601.lean#L519) · [第 7 条 · 义务](行为规范004.lean#L134) · [第 8 条 · 义务](行为规范004.lean#L138) · [第 9 条 · 办理管理主体](条文补录2201.lean#L623) · [第 10 条 · 明列事项的承办核对](条文补录10601.lean#L267) · [第 11 条 · 条件义务](条文补录401.lean#L1146) · [第 12 条 · 未办手续禁止分支](条文补录3501.lean#L83) · [第 13 条 · 义务](行为规范004.lean#L142) · [第 14 条 · 会同分工核对](条文补录4401.lean#L44) · [第 15 条 · 并列行为核对](条文补录2301.lean#L278) · [第 16 条 · 义务](行为规范004.lean#L146) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L267) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L588) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L832) · [第 21 条 · 并列行为核对](条文补录2301.lean#L292) · [第 22 条 · 各级职责](条文补录701.lean#L846) · [第 23 条 · 义务](行为规范004.lean#L150) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L963) · [第 25 条 · 条件禁止](条文补录401.lean#L1159) · [第 26 条 · 阶段义务](条文补录501.lean#L574) · [第 27 条 · 规定要求核对](条文补录1401.lean#L390) · [第 28 条 · 及时办理](条文补录1201.lean#L754) · [第 29 条 · 义务](行为规范004.lean#L154) · [第 30 条 · 县级以上职责](条文补录701.lean#L859) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L282) · [第 32 条 · 义务](行为规范004.lean#L158) · [第 33 条 · 条件义务](条文补录401.lean#L1172) · [第 34 条 · 义务](行为规范004.lean#L162) · [第 35 条 · 鼓励事项](条文补录1501.lean#L404) · [第 36 条 · 制定文件](条文补录1601.lean#L532) · [第 37 条 · 义务](行为规范004.lean#L166) · [第 38 条 · 加强工作](条文补录1701.lean#L142) · [第 39 条 · 禁止行为](条文补录002.lean#L511) · [第 40 条 · 义务](行为规范004.lean#L170) · [第 41 条 · 许可条件与依据](条文补录2101.lean#L623) · [第 42 条 · 罚款区间](条文补录002.lean#L530) · [第 43 条 · 罚款区间](条文补录002.lean#L544) · [第 44 条 · 罚款区间](条文补录002.lean#L557) · [第 45 条 · 罚款区间](条文补录002.lean#L571) · [第 46 条 · 罚款区间](数值规则.lean#L682) · [第 47 条 · 任一情形](条文补录002.lean#L588) · [第 48 条 · 任一情形](条文补录002.lean#L606) · [第 49 条 · 法律行政法规转致](条文补录1001.lean#L377) · [第 50 条 · 施行日](条文补录14201.lean#L796) |
| [黑龙江省实施《中华人民共和国种子法》条例](原文/黑龙江省实施《中华人民共和国种子法》条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168272a61800145) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L228) · [第 2 条 · 地域和事项](条文补录301.lean#L1732) · [第 3 条 · 义务](行为规范004.lean#L177) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L233) · [第 5 条 · 义务](行为规范004.lean#L181) · [第 6 条 · 直接负责事项](条文补录801.lean#L491) · [第 7 条 · 禁止](行为规范004.lean#L185) · [第 8 条 · 义务](行为规范004.lean#L189) · [第 9 条 · 义务](行为规范004.lean#L193) · [第 12 条 · 许可条件与依据](条文补录2101.lean#L636) · [第 14 条 · 义务](行为规范004.lean#L197) · [第 15 条 · 条件义务](条文补录401.lean#L1185) · [第 16 条 · 条件义务](条文补录401.lean#L1198) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L286) · [第 19 条 · 条件许可行为](条文补录901.lean#L948) · [第 20 条 · 义务](行为规范004.lean#L201) · [第 21 条 · 条件下的义务与禁止](条文补录601.lean#L976) · [第 22 条 · 义务](行为规范004.lean#L205) · [第 23 条 · 条件权利行使](条文补录901.lean#L961) · [第 25 条 · 禁止行为](条文补录002.lean#L626) · [第 26 条 · 义务](行为规范004.lean#L209) · [第 27 条 · 义务](行为规范004.lean#L213) · [第 28 条 · 义务](行为规范004.lean#L217) · [第 29 条 · 义务](行为规范004.lean#L221) · [第 31 条 · 罚款区间](数值规则.lean#L695) · [第 32 条 · 已有规定转致核对](条文补录3301.lean#L180) · [第 33 条 · 施行日](条文补录002.lean#L642) |
| [黑龙江省实施《中华人民共和国防洪法》条例](原文/黑龙江省实施《中华人民共和国防洪法》条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d) | 47 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L180) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L333) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L250) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L554) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L517) · [第 9 条 · 义务](行为规范004.lean#L228) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L570) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L297) · [第 13 条 · 并列行动分别核对](条文补录6001.lean#L310) · [第 14 条 · 事后履责分支核对](条文补录3701.lean#L334) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L206) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L604) · [第 18 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 19 条 · 直接负责事项](条文补录801.lean#L506) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L260) · [第 21 条 · 授权范围和办理记录](条文补录10901.lean#L267) · [第 24 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L649) · [第 27 条 · 组织职责核对](条文补录2801.lean#L273) · [第 28 条 · 分工和事项分别核对](条文补录6801.lean#L145) · [第 30 条 · 并列原则分项复核](条文补录5901.lean#L176) · [第 32 条 · 制定编制主体](条文补录2201.lean#L636) · [第 35 条 · 义务](行为规范004.lean#L232) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L282) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L620) · [第 38 条 · 义务](行为规范004.lean#L236) · [第 39 条 · 禁止](行为规范004.lean#L240) · [第 41 条 · 罚款区间](数值规则.lean#L710) · [第 45 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L390) |
| [黑龙江省实验动物管理条例](原文/黑龙江省实验动物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992) | 40 | [第 3 条 · 地域和事项](条文补录301.lean#L1748) · [第 13 条 · 全部条件](条文补录002.lean#L655) · [第 14 条 · 期限余量](数值规则.lean#L723) · [第 20 条 · 数量下限](条文补录101.lean#L1156) · [第 30 条 · 义务](行为规范004.lean#L247) · [第 31 条 · 罚款区间](条文补录002.lean#L673) · [第 32 条 · 罚款区间](条文补录002.lean#L686) · [第 38 条 · 追责前提及认定核对](条文补录13701.lean#L515) |
| [黑龙江省居家和社区养老服务条例](原文/黑龙江省居家和社区养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 法律行政法规转致](条文补录1001.lean#L403) · [第 3 条 · 普遍禁止](条文补录701.lean#L872) · [第 4 条 · 义务](行为规范004.lean#L254) · [第 5 条 · 直接负责事项](条文补录801.lean#L521) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L418) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L299) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 9 条 · 县级以上职责](条文补录701.lean#L885) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L535) · [第 11 条 · 明示途径核对](条文补录2701.lean#L337) · [第 12 条 · 义务](行为规范004.lean#L258) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 14 条 · 鼓励事项](条文补录1501.lean#L432) · [第 15 条 · 义务](行为规范004.lean#L262) · [第 16 条 · 两项措施逐项核对](条文补录10401.lean#L183) · [第 17 条 · 乡镇和街道职责](条文补录701.lean#L898) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L312) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L188) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 23 条 · 义务](行为规范004.lean#L266) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 25 条 · 立即办理](条文补录1201.lean#L767) · [第 26 条 · 义务](行为规范004.lean#L270) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L312) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 29 条 · 义务](行为规范004.lean#L274) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 32 条 · 并列三项任务](条文补录1101.lean#L364) · [第 33 条 · 义务](行为规范004.lean#L278) · [第 35 条 · 阶段义务](条文补录501.lean#L587) · [第 36 条 · 主体许可行为](条文补录901.lean#L974) · [第 37 条 · 义务](行为规范004.lean#L282) · [第 38 条 · 义务](行为规范004.lean#L286) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L545) · [第 40 条 · 并列三项任务](条文补录1101.lean#L377) · [第 41 条 · 逐项权限核对](条文补录4301.lean#L204) · [第 42 条 · 义务](行为规范004.lean#L290) · [第 43 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L66) · [第 44 条 · 罚款区间](数值规则.lean#L737) · [第 45 条 · 倍数罚款](条文补录101.lean#L1167) · [第 47 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 48 条 · 施行日](条文补录002.lean#L710) |
| [黑龙江省工会条例](原文/黑龙江省工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019467958af20449) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L146) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L286) · [第 5 条 · 分项义务](条文补录301.lean#L1764) · [第 6 条 · 义务](行为规范004.lean#L297) · [第 7 条 · 义务](行为规范004.lean#L301) · [第 8 条 · 主体权利行使](条文补录901.lean#L987) · [第 9 条 · 分句条件义务](条文补录601.lean#L989) · [第 10 条 · 条件许可行为](条文补录901.lean#L1000) · [第 12 条 · 直接负责事项](条文补录801.lean#L536) · [第 13 条 · 阶段义务](条文补录501.lean#L600) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L636) · [第 15 条 · 期限余量](数值规则.lean#L751) · [第 16 条 · 工作日数余量](条文补录002.lean#L723) · [第 17 条 · 义务与禁止](条文补录601.lean#L1002) · [第 18 条 · 阶段义务](条文补录501.lean#L613) · [第 19 条 · 主体许可行为](条文补录901.lean#L1013) · [第 21 条 · 推动职责核对](条文补录2801.lean#L299) · [第 22 条 · 许可条件与方式](条文补录2101.lean#L662) · [第 23 条 · 许可条件与方式](条文补录2101.lean#L675) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L327) · [第 25 条 · 义务](行为规范004.lean#L305) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L688) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 30 条 · 义务](行为规范004.lean#L309) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L342) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 33 条 · 两类引用要求核对](条文补录5201.lean#L357) · [第 34 条 · 完整前件与行权分支](条文补录13201.lean#L181) · [第 35 条 · 任一情形](条文补录002.lean#L744) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 38 条 · 施行日](条文补录14201.lean#L838) |
| [黑龙江省建筑市场管理条例](原文/黑龙江省建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ac7ad15f7e8b) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 地域和事项](条文补录301.lean#L1783) · [第 3 条 · 并列原则核对](条文补录1401.lean#L403) · [第 4 条 · 直接负责事项](条文补录801.lean#L551) · [第 5 条 · 义务](行为规范004.lean#L316) · [第 6 条 · 义务](行为规范004.lean#L320) · [第 7 条 · 义务](行为规范004.lean#L324) · [第 8 条 · 主体许可行为](条文补录901.lean#L1026) · [第 9 条 · 条件义务](条文补录401.lean#L1211) · [第 10 条 · 鼓励事项](条文补录1501.lean#L446) · [第 11 条 · 条件义务](条文补录401.lean#L1224) · [第 12 条 · 逐项禁令核对](条文补录4301.lean#L220) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L236) · [第 14 条 · 禁止行为](条文补录002.lean#L763) · [第 15 条 · 禁止行为](条文补录002.lean#L783) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L325) · [第 17 条 · 符合要求核对](条文补录3801.lean#L194) · [第 18 条 · 义务](行为规范004.lean#L328) · [第 19 条 · 分项义务](条文补录301.lean#L1801) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 22 条 · 公示公开要求](条文补录2401.lean#L310) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L372) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 25 条 · 条件义务](条文补录401.lean#L1237) · [第 27 条 · 条件义务](条文补录401.lean#L1250) · [第 28 条 · 义务](行为规范004.lean#L332) · [第 29 条 · 禁止行为](条文补录002.lean#L800) · [第 30 条 · 条件义务](条文补录401.lean#L1263) · [第 31 条 · 条件义务](条文补录401.lean#L1276) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 33 条 · 鼓励事项](条文补录1501.lean#L460) · [第 34 条 · 日数余量](条文补录002.lean#L818) · [第 35 条 · 分句条件义务](条文补录601.lean#L1015) · [第 36 条 · 工作日数余量](条文补录002.lean#L834) · [第 37 条 · 并列禁止记录核对](条文补录10101.lean#L212) · [第 38 条 · 义务](行为规范004.lean#L336) · [第 39 条 · 义务](行为规范004.lean#L340) · [第 40 条 · 义务](行为规范004.lean#L344) · [第 41 条 · 义务](行为规范004.lean#L348) · [第 42 条 · 义务](行为规范004.lean#L352) · [第 43 条 · 义务](行为规范004.lean#L356) · [第 44 条 · 按项核对办理要求](条文补录9301.lean#L318) · [第 45 条 · 依指定依据办理](条文补录1201.lean#L780) · [第 46 条 · 条件履责分支核对](条文补录3701.lean#L348) · [第 47 条 · 清单许可适用](条文补录2001.lean#L167) · [第 48 条 · 分句条件义务](条文补录601.lean#L1028) · [第 49 条 · 义务](行为规范004.lean#L360) · [第 50 条 · 义务](行为规范004.lean#L364) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 52 条 · 任一情形](条文补录002.lean#L850) · [第 53 条 · 罚款区间](条文补录002.lean#L869) · [第 54 条 · 罚款区间](条文补录002.lean#L882) · [第 55 条 · 责令事项核对](条文补录2601.lean#L194) · [第 56 条 · 罚款区间](数值规则.lean#L765) · [第 57 条 · 处理依据转引核对](条文补录13701.lean#L551) · [第 59 条 · 另有规定援引核对](条文补录8001.lean#L161) · [第 60 条 · 施行日](条文补录14201.lean#L852) |
| [黑龙江省建设工程勘察设计条例](原文/黑龙江省建设工程勘察设计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L119) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L46) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L208) · [第 4 条 · 规定要求核对](条文补录1401.lean#L416) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 6 条 · 直接负责事项](条文补录801.lean#L566) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L652) · [第 8 条 · 全部条件](条文补录002.lean#L895) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L387) · [第 11 条 · 分句条件禁止](条文补录601.lean#L1041) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L872) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 16 条 · 义务](行为规范004.lean#L371) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L892) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 20 条 · 日数余量](条文补录002.lean#L914) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L325) · [第 22 条 · 义务](行为规范004.lean#L375) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L571) · [第 24 条 · 清单义务适用](条文补录2001.lean#L181) · [第 25 条 · 分项义务](条文补录301.lean#L1821) · [第 26 条 · 明示并列义务同案核对](条文补录8801.lean#L27) · [第 27 条 · 义务](行为规范004.lean#L379) · [第 28 条 · 条件义务](条文补录401.lean#L1289) · [第 29 条 · 条件义务](条文补录401.lean#L1302) · [第 30 条 · 并列行为核对](条文补录2301.lean#L306) · [第 31 条 · 普遍禁止](条文补录701.lean#L911) · [第 32 条 · 办理管理主体](条文补录2201.lean#L649) · [第 33 条 · 并列禁止记录核对](条文补录10101.lean#L232) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L793) · [第 35 条 · 义务](行为规范004.lean#L383) · [第 36 条 · 任一情形](条文补录002.lean#L928) · [第 37 条 · 任一情形](条文补录002.lean#L948) · [第 38 条 · 倍数罚款](条文补录101.lean#L1181) · [第 39 条 · 罚款区间](数值规则.lean#L778) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L429) · [第 43 条 · 施行日](条文补录14201.lean#L866) |
| [黑龙江省建设工程质量监督管理条例](原文/黑龙江省建设工程质量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed5a1a660099) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L222) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 4 条 · 依指定依据办理](条文补录1201.lean#L806) · [第 5 条 · 逐项分工核对](条文补录4301.lean#L252) · [第 6 条 · 办理管理主体](条文补录2201.lean#L662) · [第 7 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 8 条 · 义务](行为规范004.lean#L390) · [第 9 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 10 条 · 工作日数余量](条文补录002.lean#L963) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L1054) · [第 13 条 · 条件义务](条文补录401.lean#L1315) · [第 14 条 · 文书及材料核对](条文补录3001.lean#L168) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L335) · [第 16 条 · 分项义务](条文补录301.lean#L1842) · [第 18 条 · 并列行为核对](条文补录2301.lean#L320) · [第 19 条 · 工作日数余量](条文补录002.lean#L977) · [第 20 条 · 立即办理](条文补录1201.lean#L819) · [第 21 条 · 条件义务](条文补录401.lean#L1328) · [第 22 条 · 并列行为核对](条文补录2301.lean#L334) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 24 条 · 义务](行为规范004.lean#L394) · [第 25 条 · 工作日数余量](条文补录002.lean#L993) · [第 26 条 · 日数余量](条文补录002.lean#L1008) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L668) · [第 28 条 · 两类引用要求核对](条文补录5201.lean#L402) · [第 29 条 · 事项发生阶段核对](条文补录7001.lean#L221) · [第 30 条 · 限定方式与禁止行为](条文补录13801.lean#L249) · [第 31 条 · 向字限定与同案行为核对](条文补录8101.lean#L236) · [第 32 条 · 工作日数余量](条文补录002.lean#L1031) · [第 33 条 · 阶段义务](条文补录501.lean#L626) · [第 34 条 · 期限余量](数值规则.lean#L793) · [第 35 条 · 工作日数余量](条文补录002.lean#L1044) · [第 36 条 · 事后履责分支核对](条文补录3701.lean#L362) · [第 37 条 · 责令事项核对](条文补录2601.lean#L208) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L586) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L602) · [第 40 条 · 罚款区间](条文补录002.lean#L1057) · [第 41 条 · 罚款区间](条文补录002.lean#L1070) · [第 42 条 · 追责前提及认定核对](条文补录13701.lean#L569) · [第 43 条 · 任一情形](条文补录002.lean#L1083) · [第 45 条 · 施行日](条文补录14201.lean#L880) |
| [黑龙江省志愿服务条例](原文/黑龙江省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 地域和事项](条文补录301.lean#L1862) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L553) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L523) · [第 5 条 · 义务](行为规范004.lean#L401) · [第 6 条 · 直接负责事项](条文补录801.lean#L581) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 8 条 · 办理程度核对](条文补录2501.lean#L338) · [第 9 条 · 期间履责分支核对](条文补录3701.lean#L376) · [第 10 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L600) · [第 13 条 · 条件义务](条文补录401.lean#L1341) · [第 14 条 · 逐项权利核对](条文补录4301.lean#L268) · [第 15 条 · 分项义务](条文补录301.lean#L1879) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 17 条 · 鼓励事项](条文补录1501.lean#L474) · [第 18 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 19 条 · 县级以上职责](条文补录701.lean#L924) · [第 20 条 · 分项义务](条文补录301.lean#L1901) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 22 条 · 主体许可行为](条文补录901.lean#L1039) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L488) · [第 24 条 · 义务](行为规范004.lean#L405) · [第 25 条 · 两项政策用词核对](条文补录6401.lean#L48) · [第 26 条 · 与字限定与同案行为核对](条文补录8101.lean#L251) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L340) · [第 28 条 · 任一情形](条文补录002.lean#L1103) · [第 29 条 · 条件义务](条文补录401.lean#L1354) · [第 30 条 · 阶段义务](条文补录501.lean#L639) · [第 31 条 · 普遍禁止](条文补录701.lean#L937) · [第 32 条 · 鼓励事项](条文补录1501.lean#L502) · [第 33 条 · 义务](行为规范004.lean#L409) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 35 条 · 义务](行为规范004.lean#L413) · [第 36 条 · 县级以上职责](条文补录701.lean#L950) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L701) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 39 条 · 鼓励事项](条文补录1501.lean#L516) · [第 40 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 41 条 · 义务](行为规范004.lean#L417) · [第 42 条 · 鼓励事项](条文补录1501.lean#L530) · [第 43 条 · 县级以上职责](条文补录701.lean#L963) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 46 条 · 义务](行为规范004.lean#L421) · [第 47 条 · 义务](行为规范004.lean#L425) · [第 49 条 · 普遍禁止](条文补录701.lean#L976) · [第 50 条 · 两项禁止](条文补录601.lean#L1067) · [第 51 条 · 条件许可行为](条文补录901.lean#L1052) · [第 52 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 54 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L84) · [第 55 条 · 任一情形](条文补录002.lean#L1122) · [第 56 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L714) · [第 58 条 · 另有规定转致核对](条文补录3301.lean#L194) · [第 59 条 · 施行日](条文补录002.lean#L1140) |
| [黑龙江省技术市场管理条例](原文/黑龙江省技术市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9) | 27 | [第 11 条 · 期限余量](数值规则.lean#L806) · [第 17 条 · 条件授权分支核对](条文补录3701.lean#L390) · [第 26 条 · 条件许可行为](条文补录901.lean#L1065) · [第 27 条 · 施行日](条文补录14201.lean#L894) |
| [黑龙江省投资促进和服务保障条例](原文/黑龙江省投资促进和服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 并列原则核对](条文补录1401.lean#L429) · [第 4 条 · 县级以上职责](条文补录701.lean#L989) · [第 5 条 · 县级以上职责](条文补录701.lean#L1002) · [第 6 条 · 同一义务下的连续要求记录](条文补录13301.lean#L62) · [第 7 条 · 义务](行为规范004.lean#L432) · [第 8 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L312) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L571) · [第 12 条 · 义务限定核对·行为方式](条文补录10001.lean#L75) · [第 13 条 · 开展活动](条文补录1701.lean#L155) · [第 14 条 · 条件义务](条文补录401.lean#L1367) · [第 15 条 · 义务](行为规范004.lean#L436) · [第 16 条 · 县级以上职责](条文补录701.lean#L1015) · [第 17 条 · 义务](行为规范004.lean#L440) · [第 18 条 · 义务](行为规范004.lean#L444) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L912) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L589) · [第 22 条 · 当场办理](条文补录1201.lean#L832) · [第 23 条 · 并列两项任务](条文补录1101.lean#L390) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 25 条 · 加强工作](条文补录1701.lean#L168) · [第 26 条 · 义务](行为规范004.lean#L448) · [第 27 条 · 县级以上职责](条文补录701.lean#L1028) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 29 条 · 义务](行为规范004.lean#L452) · [第 30 条 · 义务](行为规范004.lean#L456) · [第 31 条 · 义务与禁止](条文补录601.lean#L1080) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L845) · [第 33 条 · 禁止](行为规范004.lean#L460) · [第 34 条 · 义务](行为规范004.lean#L464) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L618) · [第 37 条 · 另有规定转致核对](条文补录3301.lean#L208) · [第 38 条 · 施行日](条文补录002.lean#L1153) |
| [黑龙江省政府非税收入管理条例](原文/黑龙江省政府非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L291) · [第 4 条 · 并列原则核对](条文补录1401.lean#L442) · [第 5 条 · 义务](行为规范004.lean#L471) · [第 7 条 · 义务](行为规范004.lean#L475) · [第 8 条 · 义务](行为规范004.lean#L479) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L300) · [第 11 条 · 分项义务](条文补录301.lean#L1922) · [第 12 条 · 禁止](行为规范004.lean#L483) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L684) · [第 14 条 · 条件权利行使](条文补录901.lean#L1078) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L389) · [第 16 条 · 批准或同意等前提](条文补录501.lean#L652) · [第 17 条 · 列举情形之一](条文补录301.lean#L1941) · [第 18 条 · 各级职责](条文补录701.lean#L1041) · [第 19 条 · 期限余量](数值规则.lean#L820) · [第 20 条 · 权利和选项分句分别核对](条文补录10301.lean#L140) · [第 21 条 · 禁止行为](条文补录002.lean#L1166) · [第 22 条 · 义务](行为规范004.lean#L487) · [第 23 条 · 义务](行为规范004.lean#L491) · [第 24 条 · 义务](行为规范004.lean#L495) · [第 25 条 · 义务](行为规范004.lean#L499) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 27 条 · 义务](行为规范004.lean#L503) · [第 28 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 29 条 · 义务](行为规范004.lean#L507) · [第 30 条 · 适用语境与选择办理](条文补录13801.lean#L266) · [第 31 条 · 列举行为择一核对](条文补录4201.lean#L193) · [第 32 条 · 追责前提及认定核对](条文补录13701.lean#L587) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L404) · [第 34 条 · 另有规定转致核对](条文补录3301.lean#L222) · [第 35 条 · 施行日](条文补录14201.lean#L911) |
| [黑龙江省教育督导条例](原文/黑龙江省教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L132) · [第 3 条 · 按项核对办理要求](条文补录9301.lean#L352) · [第 4 条 · 加强工作](条文补录1701.lean#L181) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L160) · [第 6 条 · 义务](行为规范004.lean#L514) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L544) · [第 8 条 · 义务](行为规范004.lean#L518) · [第 9 条 · 全部条件](条文补录002.lean#L1184) · [第 10 条 · 分项义务](条文补录301.lean#L1962) · [第 11 条 · 择一事由和适用性核对](条文补录7901.lean#L86) · [第 12 条 · 义务](行为规范004.lean#L522) · [第 13 条 · 义务](行为规范004.lean#L526) · [第 14 条 · 义务](行为规范004.lean#L530) · [第 15 条 · 义务](行为规范004.lean#L534) · [第 16 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L369) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L386) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L403) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L420) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L437) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L454) · [第 24 条 · 义务](行为规范004.lean#L538) · [第 25 条 · 义务](行为规范004.lean#L542) · [第 26 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 27 条 · 逐项职权核对](条文补录4301.lean#L284) · [第 28 条 · 数量下限](条文补录101.lean#L1195) · [第 29 条 · 义务和选项分句分别核对](条文补录10301.lean#L156) · [第 30 条 · 期限余量](数值规则.lean#L834) · [第 31 条 · 工作日数余量](条文补录002.lean#L1203) · [第 32 条 · 义务](行为规范004.lean#L546) · [第 33 条 · 义务](行为规范004.lean#L550) · [第 34 条 · 义务](行为规范004.lean#L554) · [第 35 条 · 县级以上职责](条文补录701.lean#L1054) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L597) · [第 37 条 · 义务](行为规范004.lean#L558) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 39 条 · 及时办理](条文补录1201.lean#L858) · [第 40 条 · 任一情形](条文补录002.lean#L1216) · [第 41 条 · 列举情形之一](条文补录301.lean#L1981) · [第 42 条 · 列举情形择一核对](条文补录4201.lean#L207) · [第 43 条 · 另有规定援引核对](条文补录8001.lean#L176) · [第 44 条 · 施行日](条文补录002.lean#L1237) |
| [黑龙江省数字经济促进条例](原文/黑龙江省数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626) | 86 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L236) · [第 3 条 · 并列原则核对](条文补录1401.lean#L455) · [第 4 条 · 义务](行为规范004.lean#L565) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 6 条 · 义务](行为规范004.lean#L569) · [第 7 条 · 义务](行为规范004.lean#L573) · [第 8 条 · 义务](行为规范004.lean#L577) · [第 9 条 · 义务](行为规范004.lean#L581) · [第 10 条 · 义务](行为规范004.lean#L585) · [第 11 条 · 义务](行为规范004.lean#L589) · [第 12 条 · 义务](行为规范004.lean#L593) · [第 13 条 · 义务](行为规范004.lean#L597) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L325) · [第 15 条 · 义务](行为规范004.lean#L601) · [第 16 条 · 义务](行为规范004.lean#L605) · [第 17 条 · 义务](行为规范004.lean#L609) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L871) · [第 20 条 · 义务](行为规范004.lean#L613) · [第 21 条 · 义务](行为规范004.lean#L617) · [第 22 条 · 义务](行为规范004.lean#L621) · [第 23 条 · 县级以上职责](条文补录701.lean#L1067) · [第 25 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 26 条 · 义务](行为规范004.lean#L625) · [第 27 条 · 义务](行为规范004.lean#L629) · [第 28 条 · 义务](行为规范004.lean#L633) · [第 29 条 · 义务](行为规范004.lean#L637) · [第 30 条 · 义务](行为规范004.lean#L641) · [第 31 条 · 义务](行为规范004.lean#L645) · [第 32 条 · 义务](行为规范004.lean#L649) · [第 33 条 · 义务](行为规范004.lean#L653) · [第 34 条 · 义务](行为规范004.lean#L657) · [第 35 条 · 义务](行为规范004.lean#L661) · [第 36 条 · 义务](行为规范004.lean#L665) · [第 37 条 · 义务](行为规范004.lean#L669) · [第 38 条 · 层级履行核对](条文补录4701.lean#L103) · [第 39 条 · 明示途径核对](条文补录2701.lean#L402) · [第 40 条 · 明示途径核对](条文补录2701.lean#L415) · [第 41 条 · 义务](行为规范004.lean#L673) · [第 42 条 · 支持职责核对](条文补录2801.lean#L338) · [第 43 条 · 义务](行为规范004.lean#L677) · [第 44 条 · 义务](行为规范004.lean#L681) · [第 45 条 · 义务](行为规范004.lean#L685) · [第 46 条 · 义务](行为规范004.lean#L689) · [第 47 条 · 义务](行为规范004.lean#L693) · [第 48 条 · 义务](行为规范004.lean#L697) · [第 49 条 · 县级以上职责](条文补录701.lean#L1080) · [第 50 条 · 并列四项任务](条文补录1101.lean#L403) · [第 51 条 · 并列三项任务](条文补录1101.lean#L416) · [第 52 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 53 条 · 义务](行为规范004.lean#L701) · [第 54 条 · 义务](行为规范004.lean#L705) · [第 55 条 · 义务履行逐份记录核对](条文补录9101.lean#L552) · [第 56 条 · 义务](行为规范004.lean#L709) · [第 57 条 · 义务](行为规范004.lean#L713) · [第 58 条 · 义务](行为规范004.lean#L717) · [第 59 条 · 义务](行为规范004.lean#L721) · [第 60 条 · 义务](行为规范004.lean#L725) · [第 61 条 · 义务](行为规范004.lean#L729) · [第 62 条 · 义务](行为规范004.lean#L733) · [第 63 条 · 义务](行为规范004.lean#L737) · [第 64 条 · 机构身份与应办事项记录](条文补录13401.lean#L100) · [第 65 条 · 义务](行为规范004.lean#L741) · [第 66 条 · 推进职责核对](条文补录2801.lean#L351) · [第 67 条 · 义务](行为规范004.lean#L745) · [第 68 条 · 义务](行为规范004.lean#L749) · [第 69 条 · 义务](行为规范004.lean#L753) · [第 70 条 · 义务](行为规范004.lean#L757) · [第 71 条 · 义务](行为规范004.lean#L761) · [第 72 条 · 义务](行为规范004.lean#L765) · [第 73 条 · 义务](行为规范004.lean#L769) · [第 74 条 · 义务](行为规范004.lean#L773) · [第 75 条 · 义务](行为规范004.lean#L777) · [第 76 条 · 义务](行为规范004.lean#L781) · [第 78 条 · 义务](行为规范004.lean#L785) · [第 79 条 · 义务](行为规范004.lean#L789) · [第 80 条 · 义务](行为规范004.lean#L793) · [第 81 条 · 义务](行为规范004.lean#L797) · [第 82 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 83 条 · 义务](行为规范004.lean#L801) · [第 84 条 · 义务](行为规范004.lean#L805) · [第 86 条 · 施行日](条文补录002.lean#L1250) |
| [黑龙江省文明单位建设条例](原文/黑龙江省文明单位建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d668ee8101e) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L79) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L175) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L700) · [第 8 条 · 义务](行为规范004.lean#L812) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 10 条 · 义务](行为规范004.lean#L816) · [第 11 条 · 办理程度核对](条文补录2501.lean#L351) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 15 条 · 阶段义务](条文补录501.lean#L665) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L716) · [第 18 条 · 期限余量](数值规则.lean#L854) · [第 19 条 · 条件授权分支核对](条文补录3701.lean#L418) · [第 20 条 · 可选行为记录](条文补录9901.lean#L487) · [第 21 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [第 24 条 · 义务](行为规范004.lean#L820) · [第 25 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L120) · [第 26 条 · 义务](行为规范004.lean#L824) · [第 28 条 · 并列公开核对](条文补录2301.lean#L348) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L932) · [第 32 条 · 条件授权分支核对](条文补录3701.lean#L432) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 35 条 · 可选事项正反记录核对](条文补录9701.lean#L952) · [第 36 条 · 施行日](条文补录002.lean#L1263) |
| [黑龙江省文物管理条例](原文/黑龙江省文物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09) | 40 | [第 15 条 · 期限余量](数值规则.lean#L871) · [第 40 条 · 施行日](条文补录14201.lean#L925) |
| [黑龙江省未成年人保护条例](原文/黑龙江省未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907) | 68 | [第 2 条 · 地域和事项](条文补录302.lean#L14) · [第 3 条 · 阶段义务](条文补录501.lean#L678) · [第 4 条 · 清单职权适用](条文补录2001.lean#L195) · [第 6 条 · 义务](行为规范001.lean#L574) · [第 7 条 · 行使条件与完整事项](条文补录2101.lean#L727) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L364) · [第 10 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 11 条 · 义务与禁止](条文补录601.lean#L1093) · [第 15 条 · 并列行动分别核对](条文补录6001.lean#L355) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L732) · [第 18 条 · 办理程度核对](条文补录2501.lean#L377) · [第 19 条 · 并列义务](条文补录401.lean#L1380) · [第 20 条 · 义务](行为规范001.lean#L578) · [第 21 条 · 义务](行为规范001.lean#L582) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L370) · [第 23 条 · 先义务后禁止分句核对](条文补录4901.lean#L80) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L748) · [第 25 条 · 义务](行为规范001.lean#L586) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L972) · [第 28 条 · 单项禁止记录核对](条文补录10101.lean#L252) · [第 29 条 · 禁止](行为规范001.lean#L590) · [第 30 条 · 对字限定与同案行为核对](条文补录8101.lean#L266) · [第 31 条 · 明示途径核对](条文补录2701.lean#L441) · [第 32 条 · 及时办理](条文补录1201.lean#L884) · [第 33 条 · 及时办理](条文补录1201.lean#L897) · [第 34 条 · 单项禁止记录核对](条文补录10101.lean#L272) · [第 35 条 · 义务](行为规范001.lean#L594) · [第 36 条 · 义务](行为规范001.lean#L598) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 42 条 · 禁止](行为规范001.lean#L602) · [第 43 条 · 禁止](行为规范001.lean#L606) · [第 44 条 · 数量下限](条文补录101.lean#L1208) · [第 47 条 · 义务](行为规范001.lean#L610) · [第 48 条 · 按项核对办理要求](条文补录9301.lean#L471) · [第 51 条 · 分句条件义务](条文补录601.lean#L1106) · [第 52 条 · 可选行为及其限定核对](条文补录7601.lean#L764) · [第 53 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 55 条 · 责令事项核对](条文补录2601.lean#L222) · [第 57 条 · 责令事项核对](条文补录2601.lean#L236) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 59 条 · 责令事项核对](条文补录2601.lean#L250) · [第 60 条 · 责令事项核对](条文补录2601.lean#L264) · [第 61 条 · 责令事项核对](条文补录2601.lean#L278) · [第 62 条 · 单类引用要求核对](条文补录5201.lean#L417) · [第 63 条 · 责令事项核对](条文补录2601.lean#L292) · [第 64 条 · 处罚条件及认定核对](条文补录13701.lean#L605) · [第 65 条 · 机关承办候选逐项核对](条文补录6601.lean#L122) · [第 66 条 · 同版引条前件](条文补录10201.lean#L48) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 68 条 · 施行日](条文补录14201.lean#L939) |
| [黑龙江省机关事务管理条例](原文/黑龙江省机关事务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L246) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L250) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 4 条 · 义务](行为规范004.lean#L831) · [第 6 条 · 县级以上职责](条文补录701.lean#L1093) · [第 7 条 · 义务](行为规范004.lean#L835) · [第 8 条 · 清单义务适用](条文补录2001.lean#L209) · [第 9 条 · 分项义务](条文补录302.lean#L30) · [第 10 条 · 县级以上职责](条文补录701.lean#L1106) · [第 11 条 · 义务](行为规范004.lean#L839) · [第 12 条 · 县级以上职责](条文补录701.lean#L1119) · [第 13 条 · 义务](行为规范004.lean#L843) · [第 14 条 · 标准规范核对](条文补录1401.lean#L468) · [第 15 条 · 可选办理方式](条文补录3101.lean#L614) · [第 16 条 · 层级职责核对](条文补录4701.lean#L118) · [第 17 条 · 分项禁止](条文补录302.lean#L49) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 19 条 · 条件义务](条文补录401.lean#L1393) · [第 20 条 · 县级以上职责](条文补录701.lean#L1132) · [第 21 条 · 义务](行为规范004.lean#L847) · [第 22 条 · 义务](行为规范004.lean#L851) · [第 23 条 · 义务](行为规范004.lean#L855) · [第 24 条 · 义务](行为规范004.lean#L859) · [第 25 条 · 义务](行为规范004.lean#L863) · [第 26 条 · 授权范围和办理记录](条文补录10901.lean#L284) · [第 27 条 · 义务](行为规范004.lean#L867) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L634) · [第 29 条 · 义务](行为规范004.lean#L871) · [第 30 条 · 义务与禁止](条文补录601.lean#L1119) · [第 31 条 · 义务](行为规范004.lean#L875) · [第 32 条 · 义务](行为规范004.lean#L879) · [第 33 条 · 义务](行为规范004.lean#L883) · [第 34 条 · 义务](行为规范004.lean#L887) · [第 35 条 · 任一情形](条文补录002.lean#L1276) · [第 36 条 · 处分对象及认定核对](条文补录13701.lean#L623) · [第 37 条 · 可选行为逐份记录核对](条文补录9101.lean#L570) · [第 38 条 · 施行日](条文补录002.lean#L1295) |
| [黑龙江省林长制条例](原文/黑龙江省林长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L264) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L264) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L236) · [第 7 条 · 义务](行为规范004.lean#L894) · [第 8 条 · 授权范围和办理记录](条文补录10901.lean#L301) · [第 10 条 · 分项义务](条文补录302.lean#L69) · [第 11 条 · 分项义务](条文补录302.lean#L90) · [第 12 条 · 分项义务](条文补录302.lean#L111) · [第 14 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L910) · [第 17 条 · 义务](行为规范004.lean#L898) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L432) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L447) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [第 21 条 · 并列三项任务](条文补录1101.lean#L429) · [第 22 条 · 义务](行为规范004.lean#L902) · [第 23 条 · 任一情形](条文补录002.lean#L1308) · [第 24 条 · 施行日](条文补录002.lean#L1325) |
| [黑龙江省档案条例](原文/黑龙江省档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1) | 61 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L282) · [第 2 条 · 地域和事项](条文补录302.lean#L132) · [第 3 条 · 并列五项任务](条文补录1101.lean#L442) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L364) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 7 条 · 任一情形](条文补录002.lean#L1338) · [第 8 条 · 分项义务](条文补录302.lean#L149) · [第 9 条 · 分项义务](条文补录302.lean#L169) · [第 10 条 · 义务](行为规范004.lean#L909) · [第 11 条 · 分项义务](条文补录302.lean#L187) · [第 12 条 · 分项义务](条文补录302.lean#L205) · [第 13 条 · 义务](行为规范004.lean#L913) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L780) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L488) · [第 17 条 · 及时办理](条文补录1201.lean#L923) · [第 18 条 · 适用语境与选择办理](条文补录13801.lean#L283) · [第 19 条 · 鼓励事项](条文补录1501.lean#L558) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L572) · [第 21 条 · 义务](行为规范004.lean#L917) · [第 22 条 · 义务](行为规范004.lean#L921) · [第 23 条 · 两项禁止](条文补录601.lean#L1132) · [第 24 条 · 周期办理](条文补录1201.lean#L936) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 26 条 · 可选行为中的两个分支](条文补录11801.lean#L30) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L454) · [第 28 条 · 选项和选项分句分别核对](条文补录10301.lean#L172) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L377) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L586) · [第 31 条 · 条件义务](条文补录401.lean#L1406) · [第 32 条 · 许可条件与依据](条文补录2101.lean#L740) · [第 33 条 · 可选办理方式](条文补录3101.lean#L628) · [第 34 条 · 分句条件义务](条文补录601.lean#L1145) · [第 35 条 · 规定要求核对](条文补录1401.lean#L481) · [第 36 条 · 加强工作力度核对](条文补录2801.lean#L390) · [第 37 条 · 义务和选项分句分别核对](条文补录10301.lean#L188) · [第 38 条 · 遵守执行核对](条文补录3801.lean#L236) · [第 39 条 · 义务](行为规范004.lean#L925) · [第 40 条 · 办理程度核对](条文补录2501.lean#L390) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L603) · [第 42 条 · 条件义务](条文补录401.lean#L1419) · [第 43 条 · 在字限定与同案行为核对](条文补录8101.lean#L281) · [第 44 条 · 政策表述与资格](条文补录1901.lean#L671) · [第 45 条 · 义务](行为规范004.lean#L929) · [第 46 条 · 建立与健全事项](条文补录1601.lean#L610) · [第 47 条 · 条件义务](条文补录401.lean#L1432) · [第 48 条 · 条件义务](条文补录401.lean#L1445) · [第 49 条 · 规定要求核对](条文补录1401.lean#L494) · [第 50 条 · 条件与行为同案核对](条文补录8201.lean#L71) · [第 51 条 · 分句条件义务](条文补录601.lean#L1158) · [第 52 条 · 条件义务](条文补录401.lean#L1458) · [第 53 条 · 并列两项任务](条文补录1101.lean#L455) · [第 55 条 · 报告报送要求](条文补录2401.lean#L323) · [第 56 条 · 条件许可行为](条文补录901.lean#L1091) · [第 57 条 · 义务](行为规范004.lean#L933) · [第 58 条 · 义务](行为规范004.lean#L937) · [第 59 条 · 另有规定转致核对](条文补录3301.lean#L278) · [第 60 条 · 列举行为择一核对](条文补录4201.lean#L221) · [第 61 条 · 施行日](条文补录002.lean#L1357) |
| [黑龙江省森林植物园保护条例](原文/黑龙江省森林植物园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 3 条 · 条件履责分支核对](条文补录3701.lean#L446) · [第 4 条 · 直接负责事项](条文补录801.lean#L596) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L796) · [第 6 条 · 规定要求核对](条文补录1401.lean#L507) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L992) · [第 9 条 · 义务](行为规范004.lean#L944) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L619) · [第 11 条 · 禁止](行为规范004.lean#L948) · [第 12 条 · 指定事件之后的办理记录](条文补录13601.lean#L154) · [第 14 条 · 义务](行为规范004.lean#L952) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L753) · [第 16 条 · 义务](行为规范004.lean#L956) · [第 17 条 · 义务](行为规范004.lean#L960) · [第 18 条 · 任一情形](条文补录002.lean#L1370) · [第 19 条 · 施行日](条文补录14201.lean#L953) |
| [黑龙江省森林防火条例](原文/黑龙江省森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L305) · [第 10 条 · 义务](行为规范004.lean#L967) · [第 11 条 · 义务](行为规范004.lean#L971) · [第 12 条 · 义务](行为规范004.lean#L975) · [第 13 条 · 义务](行为规范004.lean#L979) · [第 14 条 · 义务](行为规范004.lean#L983) · [第 15 条 · 义务](行为规范004.lean#L987) · [第 16 条 · 义务](行为规范004.lean#L991) · [第 17 条 · 主体许可行为](条文补录901.lean#L1104) · [第 18 条 · 义务](行为规范004.lean#L995) · [第 21 条 · 条件义务](条文补录401.lean#L1471) · [第 22 条 · 并列行为核对](条文补录2301.lean#L362) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L403) · [第 25 条 · 及时办理](条文补录1201.lean#L949) · [第 26 条 · 县级以上职责](条文补录701.lean#L1145) · [第 27 条 · 禁止行为](条文补录002.lean#L1386) · [第 28 条 · 义务](行为规范004.lean#L999) · [第 29 条 · 鼓励事项](条文补录1501.lean#L600) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L635) · [第 31 条 · 县级以上职责](条文补录701.lean#L1158) · [第 32 条 · 义务](行为规范004.lean#L1003) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L467) · [第 34 条 · 组织实施主体](条文补录2201.lean#L675) · [第 36 条 · 立即办理](条文补录1201.lean#L962) · [第 37 条 · 组织实施主体](条文补录2201.lean#L688) · [第 38 条 · 办理管理主体](条文补录2201.lean#L701) · [第 39 条 · 义务](行为规范004.lean#L1007) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L235) · [第 42 条 · 罚款区间](条文补录002.lean#L1403) · [第 43 条 · 罚款区间](数值规则.lean#L885) · [第 44 条 · 任一情形](条文补录002.lean#L1419) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L481) · [第 48 条 · 明列事项的承办核对](条文补录10601.lean#L284) · [第 49 条 · 施行日](条文补录14201.lean#L967) |
| [黑龙江省残疾人保障条例](原文/黑龙江省残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e) | 60 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L300) · [第 2 条 · 地域和事项](条文补录302.lean#L225) · [第 3 条 · 并列两项任务](条文补录1101.lean#L468) · [第 4 条 · 直接负责事项](条文补录801.lean#L611) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L766) · [第 6 条 · 义务](行为规范004.lean#L1014) · [第 7 条 · 义务](行为规范004.lean#L1018) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L403) · [第 10 条 · 义务](行为规范004.lean#L1022) · [第 11 条 · 义务](行为规范004.lean#L1026) · [第 12 条 · 义务](行为规范004.lean#L1030) · [第 13 条 · 义务](行为规范004.lean#L1034) · [第 14 条 · 义务](行为规范004.lean#L1038) · [第 16 条 · 义务](行为规范004.lean#L1042) · [第 17 条 · 条件许可行为](条文补录901.lean#L1117) · [第 18 条 · 义务](行为规范004.lean#L1046) · [第 19 条 · 义务](行为规范004.lean#L1050) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L779) · [第 21 条 · 各级职责](条文补录701.lean#L1171) · [第 22 条 · 义务](行为规范004.lean#L1054) · [第 23 条 · 各级职责](条文补录701.lean#L1184) · [第 25 条 · 义务](行为规范004.lean#L1058) · [第 26 条 · 当时履责分支核对](条文补录3701.lean#L460) · [第 27 条 · 两类引用要求核对](条文补录5201.lean#L462) · [第 28 条 · 义务](行为规范004.lean#L1062) · [第 29 条 · 义务](行为规范004.lean#L1066) · [第 31 条 · 按项核对办理要求](条文补录9301.lean#L505) · [第 32 条 · 义务](行为规范004.lean#L1070) · [第 33 条 · 可选行为记录](条文补录9901.lean#L506) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L607) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L625) · [第 38 条 · 义务](行为规范004.lean#L1074) · [第 40 条 · 义务](行为规范004.lean#L1078) · [第 42 条 · 义务](行为规范004.lean#L1082) · [第 43 条 · 义务](行为规范004.lean#L1086) · [第 44 条 · 为字限定与同案行为核对](条文补录8101.lean#L296) · [第 45 条 · 义务](行为规范004.lean#L1090) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 47 条 · 义务](行为规范004.lean#L1094) · [第 48 条 · 许可条件与依据](条文补录2101.lean#L792) · [第 49 条 · 义务](行为规范004.lean#L1098) · [第 50 条 · 制度建立和完善分项核对](条文补录7201.lean#L146) · [第 51 条 · 阶段义务](条文补录501.lean#L691) · [第 52 条 · 条件义务](条文补录401.lean#L1484) · [第 53 条 · 期限余量](数值规则.lean#L899) · [第 56 条 · 限期指令核对](条文补录2601.lean#L306) · [第 57 条 · 列举行为择一核对](条文补录4201.lean#L249) · [第 58 条 · 责令限期改正事项核对](条文补录8901.lean#L101) · [第 60 条 · 施行日](条文补录14201.lean#L981) |
| [黑龙江省母婴保健条例](原文/黑龙江省母婴保健条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0) | 58 | [第 3 条 · 遵守执行核对](条文补录3801.lean#L250) · [第 5 条 · 义务](行为规范005.lean#L12) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L480) · [第 12 条 · 并列行为核对](条文补录2301.lean#L376) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L474) · [第 17 条 · 任一情形](条文补录002.lean#L1436) · [第 18 条 · 并列义务](条文补录401.lean#L1497) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L643) · [第 21 条 · 日数余量](条文补录002.lean#L1452) · [第 22 条 · 义务](行为规范005.lean#L16) · [第 23 条 · 禁止](行为规范005.lean#L20) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L661) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L679) · [第 29 条 · 义务](行为规范005.lean#L24) · [第 30 条 · 阶段义务](条文补录501.lean#L704) · [第 33 条 · 并列行为核对](条文补录2301.lean#L390) · [第 34 条 · 日数余量](条文补录002.lean#L1465) · [第 37 条 · 分句条件义务](条文补录601.lean#L1171) · [第 38 条 · 义务](行为规范005.lean#L28) · [第 39 条 · 组织实施主体](条文补录2201.lean#L714) · [第 40 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 42 条 · 阶段义务](条文补录501.lean#L717) · [第 44 条 · 直接负责事项](条文补录801.lean#L626) · [第 45 条 · 罚款区间](条文补录002.lean#L1479) · [第 46 条 · 罚款区间](条文补录002.lean#L1492) · [第 47 条 · 罚款区间](条文补录002.lean#L1505) · [第 49 条 · 罚款区间](条文补录002.lean#L1518) · [第 52 条 · 机关承办候选逐项核对](条文补录6601.lean#L138) · [第 53 条 · 罚款区间](数值规则.lean#L913) · [第 54 条 · 罚款区间](条文补录002.lean#L1531) · [第 56 条 · 条件许可行为](条文补录901.lean#L1130) · [第 57 条 · 法律行政法规转致](条文补录1001.lean#L494) · [第 58 条 · 施行日](条文补录14201.lean#L995) |
| [黑龙江省民办教育促进条例](原文/黑龙江省民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 4 条 · 义务](行为规范005.lean#L35) · [第 5 条 · 义务](行为规范005.lean#L39) · [第 6 条 · 直接负责事项](条文补录801.lean#L641) · [第 7 条 · 义务](行为规范005.lean#L43) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L1012) · [第 10 条 · 工作日数余量](条文补录002.lean#L1547) · [第 11 条 · 事前手续条件分支](条文补录3501.lean#L97) · [第 12 条 · 批准或同意等前提](条文补录501.lean#L730) · [第 13 条 · 义务](行为规范005.lean#L47) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L335) · [第 15 条 · 期限余量](数值规则.lean#L926) · [第 16 条 · 义务](行为规范005.lean#L51) · [第 17 条 · 义务](行为规范005.lean#L55) · [第 18 条 · 可选行为记录](条文补录9901.lean#L525) · [第 19 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L204) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L697) · [第 21 条 · 义务](行为规范005.lean#L59) · [第 22 条 · 义务](行为规范005.lean#L63) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 25 条 · 义务](行为规范005.lean#L67) · [第 26 条 · 义务](行为规范005.lean#L71) · [第 27 条 · 县级以上职责](条文补录701.lean#L1197) · [第 28 条 · 直接负责事项](条文补录801.lean#L656) · [第 29 条 · 当时授权分支核对](条文补录3701.lean#L488) · [第 30 条 · 义务](行为规范005.lean#L75) · [第 31 条 · 日数余量](条文补录002.lean#L1567) · [第 32 条 · 义务](行为规范005.lean#L79) · [第 33 条 · 义务](行为规范005.lean#L83) · [第 34 条 · 单类引用要求核对](条文补录5201.lean#L477) · [第 36 条 · 社会公开](条文补录1201.lean#L975) · [第 37 条 · 条件义务](条文补录401.lean#L1510) · [第 38 条 · 义务](行为规范005.lean#L87) · [第 39 条 · 义务](行为规范005.lean#L91) · [第 41 条 · 义务](行为规范005.lean#L95) · [第 43 条 · 依指定依据办理](条文补录1201.lean#L988) · [第 44 条 · 义务](行为规范005.lean#L99) · [第 46 条 · 阶段义务](条文补录501.lean#L743) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L623) · [第 48 条 · 条件下的两项义务](条文补录601.lean#L1184) · [第 49 条 · 分句条件义务](条文补录601.lean#L1197) · [第 50 条 · 义务](行为规范005.lean#L103) · [第 51 条 · 条件下的两项义务](条文补录601.lean#L1210) · [第 54 条 · 倍数罚款](条文补录101.lean#L1219) · [第 55 条 · 任一情形](条文补录002.lean#L1581) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L263) · [第 57 条 · 法律行政法规转致](条文补录1001.lean#L507) · [第 58 条 · 施行日](条文补录14201.lean#L1009) |
| [黑龙江省民营经济发展促进条例](原文/黑龙江省民营经济发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [第 2 条 · 地域和事项](条文补录302.lean#L241) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L96) · [第 4 条 · 义务](行为规范005.lean#L110) · [第 5 条 · 直接负责事项](条文补录801.lean#L671) · [第 6 条 · 义务](行为规范005.lean#L114) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L715) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L493) · [第 9 条 · 义务](行为规范005.lean#L118) · [第 10 条 · 分项义务](条文补录302.lean#L259) · [第 11 条 · 义务](行为规范005.lean#L122) · [第 12 条 · 当时履责分支核对](条文补录3701.lean#L502) · [第 13 条 · 各级职责](条文补录701.lean#L1210) · [第 14 条 · 义务](行为规范005.lean#L126) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L354) · [第 16 条 · 统筹职责核对](条文补录2801.lean#L416) · [第 17 条 · 义务](行为规范005.lean#L130) · [第 18 条 · 义务](行为规范005.lean#L134) · [第 19 条 · 义务](行为规范005.lean#L138) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L233) · [第 21 条 · 层级履行核对](条文补录4701.lean#L133) · [第 22 条 · 县级以上职责](条文补录701.lean#L1223) · [第 23 条 · 列举前两项分别核对](条文补录6101.lean#L147) · [第 24 条 · 义务](行为规范005.lean#L142) · [第 25 条 · 机构身份与应办事项记录](条文补录13401.lean#L118) · [第 26 条 · 条件义务](条文补录401.lean#L1523) · [第 27 条 · 义务](行为规范005.lean#L146) · [第 28 条 · 义务](行为规范005.lean#L150) · [第 29 条 · 机构身份与应办事项记录](条文补录13401.lean#L136) · [第 30 条 · 县级以上职责](条文补录701.lean#L1236) · [第 31 条 · 义务](行为规范005.lean#L154) · [第 32 条 · 义务](行为规范005.lean#L158) · [第 33 条 · 义务](行为规范005.lean#L162) · [第 34 条 · 义务](行为规范005.lean#L166) · [第 35 条 · 义务](行为规范005.lean#L170) · [第 36 条 · 义务](行为规范005.lean#L174) · [第 37 条 · 义务](行为规范005.lean#L178) · [第 38 条 · 县级以上职责](条文补录701.lean#L1249) · [第 39 条 · 列举情形之一](条文补录302.lean#L280) · [第 40 条 · 并列两项任务](条文补录1101.lean#L481) · [第 41 条 · 义务](行为规范005.lean#L182) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L1032) · [第 43 条 · 义务](行为规范005.lean#L186) · [第 44 条 · 义务](行为规范005.lean#L190) · [第 45 条 · 条件禁止](条文补录401.lean#L1536) · [第 46 条 · 义务](行为规范005.lean#L194) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 48 条 · 期限余量](数值规则.lean#L939) · [第 49 条 · 义务](行为规范005.lean#L198) · [第 50 条 · 义务](行为规范005.lean#L202) · [第 51 条 · 义务](行为规范005.lean#L206) · [第 52 条 · 规定要求核对](条文补录1401.lean#L520) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 54 条 · 义务](行为规范005.lean#L210) · [第 56 条 · 另有规定例外核对](条文补录8001.lean#L191) · [第 57 条 · 县级以上职责](条文补录701.lean#L1262) · [第 58 条 · 同案履行及禁止核对](条文补录6001.lean#L385) · [第 59 条 · 及时办理](条文补录1201.lean#L1001) · [第 60 条 · 建立与健全事项](条文补录1601.lean#L636) · [第 61 条 · 可选申请及提议](条文补录3101.lean#L642) · [第 63 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 64 条 · 义务](行为规范005.lean#L214) · [第 65 条 · 义务](行为规范005.lean#L218) · [第 66 条 · 义务](行为规范005.lean#L222) · [第 67 条 · 义务](行为规范005.lean#L226) · [第 68 条 · 建立或设立事项](条文补录1601.lean#L649) · [第 69 条 · 义务](行为规范005.lean#L230) · [第 70 条 · 义务](行为规范005.lean#L234) · [第 71 条 · 并列两项任务](条文补录1101.lean#L494) · [第 72 条 · 并列两项任务](条文补录1101.lean#L507) · [第 73 条 · 义务](行为规范005.lean#L238) · [第 74 条 · 组织开展活动](条文补录1701.lean#L194) · [第 76 条 · 办理程度核对](条文补录2501.lean#L416) · [第 77 条 · 义务](行为规范005.lean#L242) · [第 78 条 · 事项发生阶段核对](条文补录7001.lean#L236) · [第 79 条 · 义务](行为规范005.lean#L246) · [第 80 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 81 条 · 另有规定转致核对](条文补录3301.lean#L292) · [第 82 条 · 施行日](条文补录002.lean#L1597) |
| [黑龙江省气候资源探测和保护条例](原文/黑龙江省气候资源探测和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [第 2 条 · 条件履责分支核对](条文补录3701.lean#L516) · [第 3 条 · 义务限定核对·依据或标准](条文补录10001.lean#L96) · [第 4 条 · 直接负责事项](条文补录801.lean#L686) · [第 5 条 · 义务](行为规范005.lean#L253) · [第 6 条 · 义务](行为规范005.lean#L257) · [第 7 条 · 书面办理要求核对](条文补录5801.lean#L24) · [第 8 条 · 清单义务适用](条文补录2001.lean#L223) · [第 9 条 · 规定要求核对](条文补录1401.lean#L533) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L1014) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L651) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L733) · [第 13 条 · 义务](行为规范005.lean#L261) · [第 15 条 · 义务](行为规范005.lean#L265) · [第 16 条 · 罚款区间](条文补录002.lean#L1610) · [第 17 条 · 任一情形](条文补录002.lean#L1623) · [第 18 条 · 罚款区间](数值规则.lean#L954) · [第 19 条 · 任一情形](条文补录002.lean#L1639) · [第 20 条 · 任一情形](条文补录002.lean#L1655) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L506) · [第 22 条 · 施行日](条文补录14201.lean#L1051) |
| [黑龙江省气象信息服务管理条例](原文/黑龙江省气象信息服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d642870a3) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L264) · [第 3 条 · 原则适用核对](条文补录3801.lean#L278) · [第 4 条 · 直接负责事项](条文补录801.lean#L701) · [第 5 条 · 标准规范核对](条文补录1401.lean#L546) · [第 6 条 · 义务](行为规范005.lean#L272) · [第 7 条 · 条件义务](条文补录401.lean#L1549) · [第 8 条 · 办理程度核对](条文补录2501.lean#L429) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 11 条 · 条件下的两项禁止](条文补录601.lean#L1223) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L812) · [第 13 条 · 义务](行为规范005.lean#L276) · [第 14 条 · 义务](行为规范005.lean#L280) · [第 15 条 · 义务](行为规范005.lean#L284) · [第 16 条 · 阶段义务](条文补录501.lean#L756) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 18 条 · 及时办理](条文补录1201.lean#L1027) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 20 条 · 义务](行为规范005.lean#L288) · [第 21 条 · 义务事项明示除外核对](条文补录8601.lean#L65) · [第 23 条 · 制度运行与推行核对](条文补录7201.lean#L161) · [第 24 条 · 制定编制主体](条文补录2201.lean#L727) · [第 25 条 · 并列行为核对](条文补录2301.lean#L404) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L176) · [第 29 条 · 义务](行为规范005.lean#L292) · [第 30 条 · 任一情形](条文补录002.lean#L1673) · [第 31 条 · 罚款区间](数值规则.lean#L967) · [第 32 条 · 条件许可行为](条文补录901.lean#L1143) · [第 34 条 · 施行日](条文补录002.lean#L1691) |
| [黑龙江省气象灾害防御条例](原文/黑龙江省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa) | 35 | [第 6 条 · 义务](行为规范001.lean#L668) · [第 7 条 · 义务](行为规范001.lean#L672) · [第 8 条 · 义务](行为规范001.lean#L676) · [第 9 条 · 义务](行为规范001.lean#L680) · [第 10 条 · 义务](行为规范001.lean#L684) · [第 13 条 · 义务](行为规范001.lean#L688) · [第 17 条 · 立即办理](条文补录1201.lean#L1040) · [第 19 条 · 义务](行为规范001.lean#L692) · [第 20 条 · 义务](行为规范001.lean#L696) · [第 21 条 · 义务](行为规范001.lean#L700) · [第 23 条 · 义务](行为规范001.lean#L704) · [第 27 条 · 义务与禁止](条文补录601.lean#L1236) · [第 34 条 · 法律行政法规转致](条文补录1001.lean#L520) · [第 35 条 · 施行日](条文补录14201.lean#L1065) |
| [黑龙江省水上搜寻救助条例](原文/黑龙江省水上搜寻救助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c) | 44 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L292) · [第 3 条 · 履行方式限定核对](条文补录6201.lean#L154) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L251) · [第 5 条 · 义务](行为规范005.lean#L299) · [第 6 条 · 义务](行为规范005.lean#L303) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L751) · [第 11 条 · 清单义务适用](条文补录2001.lean#L237) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L662) · [第 13 条 · 义务](行为规范005.lean#L307) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L300) · [第 15 条 · 当时履责分支核对](条文补录3701.lean#L530) · [第 16 条 · 条件义务](条文补录401.lean#L1562) · [第 18 条 · 立即办理](条文补录1201.lean#L1053) · [第 19 条 · 明示途径核对](条文补录2701.lean#L519) · [第 20 条 · 并列行为核对](条文补录2301.lean#L418) · [第 21 条 · 立即办理](条文补录1201.lean#L1066) · [第 22 条 · 普遍禁止](条文补录701.lean#L1275) · [第 23 条 · 配合职责核对](条文补录2801.lean#L429) · [第 24 条 · 分句条件义务](条文补录601.lean#L1249) · [第 25 条 · 列举情形之一](条文补录302.lean#L300) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L544) · [第 27 条 · 普遍禁止](条文补录701.lean#L1288) · [第 28 条 · 及时办理](条文补录1201.lean#L1079) · [第 29 条 · 清单义务适用](条文补录2001.lean#L251) · [第 30 条 · 并列两项任务](条文补录1101.lean#L520) · [第 31 条 · 周期办理](条文补录1201.lean#L1092) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L442) · [第 34 条 · 义务](行为规范005.lean#L311) · [第 36 条 · 条件义务](条文补录401.lean#L1575) · [第 37 条 · 机关承办候选逐项核对](条文补录6601.lean#L154) · [第 38 条 · 任一情形](条文补录002.lean#L1704) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L277) · [第 42 条 · 两类引用要求核对](条文补录5201.lean#L492) · [第 44 条 · 施行日](条文补录002.lean#L1722) |
| [黑龙江省水利工程管理条例](原文/黑龙江省水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L319) · [第 3 条 · 直接负责事项](条文补录801.lean#L716) · [第 5 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 8 条 · 为字限定与同案行为核对](条文补录8101.lean#L311) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L522) · [第 11 条 · 禁止行为](条文补录002.lean#L1735) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L301) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L667) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L558) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 24 条 · 规定要求核对](条文补录1401.lean#L559) · [第 25 条 · 办理管理主体](条文补录2201.lean#L740) · [第 26 条 · 办理程度核对](条文补录2501.lean#L442) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L769) · [第 30 条 · 义务](行为规范005.lean#L318) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L683) · [第 32 条 · 指定主体实际经办的核对](条文补录13901.lean#L350) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L650) · [第 34 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 35 条 · 同版引条前件](条文补录10201.lean#L66) · [第 36 条 · 司法机关追究分支](条文补录1001.lean#L533) · [第 37 条 · 司法机关追究分支](条文补录1001.lean#L546) · [第 39 条 · 施行日](条文补录14201.lean#L1079) |
| [黑龙江省水土保持条例](原文/黑龙江省水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7) | 54 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L306) · [第 4 条 · 义务](行为规范005.lean#L325) · [第 5 条 · 职责分工事项](条文补录801.lean#L731) · [第 6 条 · 义务](行为规范005.lean#L329) · [第 7 条 · 义务](行为规范005.lean#L333) · [第 8 条 · 义务](行为规范005.lean#L337) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L1052) · [第 10 条 · 义务](行为规范005.lean#L341) · [第 11 条 · 明确事项核对](条文补录3001.lean#L181) · [第 12 条 · 义务](行为规范005.lean#L345) · [第 15 条 · 协调关系核对](条文补录2701.lean#L532) · [第 16 条 · 并列行为核对](条文补录2301.lean#L432) · [第 17 条 · 义务](行为规范005.lean#L349) · [第 18 条 · 义务](行为规范005.lean#L353) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L317) · [第 20 条 · 普遍禁止](条文补录701.lean#L1301) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 22 条 · 分句条件义务](条文补录601.lean#L1262) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L828) · [第 24 条 · 条件义务](条文补录401.lean#L1588) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L291) · [第 26 条 · 报告报送要求](条文补录2401.lean#L336) · [第 27 条 · 分项义务](条文补录302.lean#L320) · [第 28 条 · 列举前两项分别核对](条文补录6101.lean#L164) · [第 29 条 · 义务](行为规范005.lean#L357) · [第 30 条 · 条件义务](条文补录401.lean#L1601) · [第 31 条 · 义务](行为规范005.lean#L361) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L699) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L1275) · [第 36 条 · 及时办理](条文补录1201.lean#L1105) · [第 37 条 · 条件义务](条文补录401.lean#L1614) · [第 38 条 · 列举前两项分别核对](条文补录6101.lean#L181) · [第 39 条 · 义务](行为规范005.lean#L365) · [第 40 条 · 义务](行为规范005.lean#L369) · [第 42 条 · 同案履行及禁止核对](条文补录6001.lean#L400) · [第 43 条 · 义务](行为规范005.lean#L373) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L715) · [第 45 条 · 社会公开](条文补录1201.lean#L1118) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L305) · [第 47 条 · 罚款区间](条文补录002.lean#L1752) · [第 48 条 · 责令事项核对](条文补录2601.lean#L320) · [第 49 条 · 罚款区间](条文补录002.lean#L1767) · [第 50 条 · 罚款区间](数值规则.lean#L982) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L666) · [第 52 条 · 另有规定转致核对](条文补录3301.lean#L306) · [第 54 条 · 施行日](条文补录14201.lean#L1093) |
| [黑龙江省水污染防治条例](原文/黑龙江省水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 地域和事项](条文补录302.lean#L339) · [第 3 条 · 行动优先性核对](条文补录2501.lean#L455) · [第 4 条 · 县级以上职责](条文补录701.lean#L1314) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L367) · [第 6 条 · 公示公开要求](条文补录2401.lean#L349) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L507) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L415) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L731) · [第 11 条 · 义务](行为规范005.lean#L380) · [第 12 条 · 会同机构与办理环节](条文补录7501.lean#L71) · [第 13 条 · 义务](行为规范005.lean#L384) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L468) · [第 15 条 · 义务](行为规范005.lean#L388) · [第 16 条 · 鼓励事项](条文补录1501.lean#L614) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L430) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L572) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L445) · [第 20 条 · 义务](行为规范005.lean#L392) · [第 21 条 · 义务](行为规范005.lean#L396) · [第 22 条 · 普遍禁止](条文补录701.lean#L1327) · [第 24 条 · 义务](行为规范005.lean#L400) · [第 26 条 · 并列行为核对](条文补录2301.lean#L446) · [第 27 条 · 义务](行为规范005.lean#L404) · [第 28 条 · 义务](行为规范005.lean#L408) · [第 29 条 · 义务](行为规范005.lean#L412) · [第 30 条 · 义务和选项分句分别核对](条文补录10301.lean#L220) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 32 条 · 义务](行为规范005.lean#L416) · [第 33 条 · 义务](行为规范005.lean#L420) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L272) · [第 35 条 · 两项义务分句核对](条文补录4901.lean#L97) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L844) · [第 37 条 · 义务](行为规范005.lean#L424) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L747) · [第 40 条 · 立即办理](条文补录1201.lean#L1131) · [第 41 条 · 单类引用要求核对](条文补录5201.lean#L522) · [第 42 条 · 罚款区间](数值规则.lean#L998) · [第 43 条 · 罚款区间](条文补录002.lean#L1788) · [第 44 条 · 另有规定转致核对](条文补录3301.lean#L320) · [第 47 条 · 施行日](条文补录14201.lean#L1107) |
| [黑龙江省河道管理条例](原文/黑龙江省河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354) | 41 | [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L147) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L805) · [第 4 条 · 加强工作](条文补录1701.lean#L207) · [第 5 条 · 职责分工事项](条文补录801.lean#L746) · [第 6 条 · 条件义务](条文补录401.lean#L1627) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L537) · [第 8 条 · 义务](行为规范001.lean#L711) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L552) · [第 10 条 · 县级以上职责](条文补录701.lean#L1340) · [第 11 条 · 县级以上职责](条文补录701.lean#L1353) · [第 13 条 · 义务](行为规范001.lean#L715) · [第 14 条 · 义务](行为规范001.lean#L719) · [第 16 条 · 分句条件义务](条文补录601.lean#L1288) · [第 17 条 · 义务](行为规范001.lean#L723) · [第 18 条 · 会同办理](条文补录1201.lean#L1144) · [第 19 条 · 两项禁止](条文补录601.lean#L1301) · [第 20 条 · 义务](行为规范001.lean#L727) · [第 21 条 · 条件义务](条文补录401.lean#L1640) · [第 22 条 · 条件义务](条文补录401.lean#L1653) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L545) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L823) · [第 26 条 · 及时办理](条文补录1201.lean#L1157) · [第 27 条 · 擅自行为限制](条文补录1301.lean#L871) · [第 29 条 · 义务](行为规范001.lean#L731) · [第 30 条 · 义务](行为规范001.lean#L735) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 32 条 · 义务](行为规范001.lean#L739) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L1314) · [第 34 条 · 义务](行为规范001.lean#L743) · [第 35 条 · 义务](行为规范001.lean#L747) · [第 36 条 · 单类引用要求核对](条文补录5201.lean#L567) · [第 37 条 · 条件许可行为](条文补录901.lean#L1156) · [第 38 条 · 义务](行为规范001.lean#L751) · [第 40 条 · 条件义务](条文补录401.lean#L1666) · [第 41 条 · 施行日](条文补录14201.lean#L1135) |
| [黑龙江省法律援助条例](原文/黑龙江省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d859a22587725) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L881) · [第 2 条 · 地域和事项](条文补录302.lean#L355) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L266) · [第 4 条 · 义务](行为规范005.lean#L431) · [第 5 条 · 职责分工事项](条文补录801.lean#L761) · [第 6 条 · 并列三项任务](条文补录1101.lean#L533) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 9 条 · 义务](行为规范005.lean#L435) · [第 10 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 11 条 · 许可条件与依据](条文补录2101.lean#L805) · [第 12 条 · 义务](行为规范005.lean#L439) · [第 13 条 · 逐项权限核对](条文补录4301.lean#L300) · [第 15 条 · 条件义务](条文补录401.lean#L1679) · [第 17 条 · 阶段禁止](条文补录501.lean#L782) · [第 19 条 · 清单义务适用](条文补录2001.lean#L265) · [第 21 条 · 任一情形](条文补录002.lean#L1801) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L384) · [第 23 条 · 日数余量](条文补录002.lean#L1821) · [第 24 条 · 条件义务](条文补录401.lean#L1692) · [第 25 条 · 指定主体共同办理的核对](条文补录13901.lean#L401) · [第 27 条 · 日数余量](条文补录002.lean#L1835) · [第 28 条 · 列举情形之一](条文补录302.lean#L372) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L319) · [第 30 条 · 期限余量](数值规则.lean#L1011) · [第 31 条 · 义务](行为规范005.lean#L443) · [第 32 条 · 条件义务](条文补录401.lean#L1705) · [第 33 条 · 日数余量](条文补录002.lean#L1853) · [第 34 条 · 列举情形之一](条文补录302.lean#L392) · [第 35 条 · 日数余量](条文补录002.lean#L1874) · [第 36 条 · 组织实施主体](条文补录2201.lean#L753) · [第 37 条 · 分工和事项分别核对](条文补录6801.lean#L190) · [第 38 条 · 并列三项任务](条文补录1101.lean#L546) · [第 39 条 · 义务](行为规范005.lean#L447) · [第 40 条 · 义务](行为规范005.lean#L451) · [第 41 条 · 义务](行为规范005.lean#L455) · [第 43 条 · 日数余量](条文补录002.lean#L1889) · [第 44 条 · 条件与规范方向核对](条文补录7001.lean#L251) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L1327) · [第 46 条 · 两项义务分句核对](条文补录4901.lean#L114) · [第 47 条 · 条件下的义务与禁止](条文补录601.lean#L1340) · [第 48 条 · 义务](行为规范005.lean#L459) · [第 49 条 · 义务](行为规范005.lean#L463) · [第 50 条 · 完整前件与适用依据分支](条文补录13201.lean#L198) · [第 51 条 · 完整前件与指定办理分支](条文补录13201.lean#L215) · [第 52 条 · 另有规定转致核对](条文补录3301.lean#L334) · [第 53 条 · 施行日](条文补录002.lean#L1905) |
| [黑龙江省测绘地理信息条例](原文/黑龙江省测绘地理信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89) | 44 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L320) · [第 3 条 · 义务](行为规范001.lean#L758) · [第 4 条 · 直接负责事项](条文补录801.lean#L776) · [第 5 条 · 义务](行为规范001.lean#L762) · [第 6 条 · 义务](行为规范001.lean#L766) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L860) · [第 8 条 · 义务](行为规范001.lean#L770) · [第 9 条 · 义务](行为规范001.lean#L774) · [第 10 条 · 义务](行为规范001.lean#L778) · [第 11 条 · 义务](行为规范001.lean#L782) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L373) · [第 16 条 · 数量上限](条文补录101.lean#L1237) · [第 17 条 · 义务](行为规范001.lean#L786) · [第 19 条 · 义务](行为规范001.lean#L790) · [第 20 条 · 并列义务](条文补录401.lean#L1718) · [第 21 条 · 条件义务](条文补录401.lean#L1731) · [第 22 条 · 义务](行为规范001.lean#L794) · [第 23 条 · 义务](行为规范001.lean#L798) · [第 24 条 · 书面方式](条文补录1201.lean#L1170) · [第 25 条 · 义务](行为规范001.lean#L802) · [第 26 条 · 义务](行为规范001.lean#L806) · [第 27 条 · 义务](行为规范001.lean#L810) · [第 28 条 · 规定要求核对](条文补录1401.lean#L572) · [第 29 条 · 并列义务](条文补录401.lean#L1744) · [第 30 条 · 条件义务](条文补录401.lean#L1757) · [第 31 条 · 条件义务](条文补录401.lean#L1770) · [第 32 条 · 规定要求核对](条文补录1401.lean#L585) · [第 33 条 · 义务](行为规范001.lean#L814) · [第 34 条 · 阶段义务](条文补录501.lean#L795) · [第 35 条 · 条件义务](条文补录401.lean#L1783) · [第 36 条 · 义务](行为规范001.lean#L818) · [第 37 条 · 县级以上职责](条文补录701.lean#L1366) · [第 38 条 · 禁止事项正反记录核对](条文补录9701.lean#L1072) · [第 39 条 · 义务](行为规范001.lean#L822) · [第 40 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 42 条 · 决定审批主体](条文补录2201.lean#L766) · [第 43 条 · 另有规定转致核对](条文补录3301.lean#L348) · [第 44 条 · 施行日](条文补录14201.lean#L1149) |
| [黑龙江省消费者权益保护条例](原文/黑龙江省消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280618e747c6) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L896) · [第 2 条 · 适用语境与履行义务](条文补录13801.lean#L334) · [第 3 条 · 义务](行为规范005.lean#L470) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L481) · [第 6 条 · 分句条件义务](条文补录601.lean#L1353) · [第 7 条 · 条件权利行使](条文补录901.lean#L1169) · [第 8 条 · 条件权利行使](条文补录901.lean#L1182) · [第 9 条 · 主体权利行使](条文补录901.lean#L1195) · [第 11 条 · 主体权利行使](条文补录901.lean#L1208) · [第 12 条 · 主体权利行使](条文补录901.lean#L1221) · [第 13 条 · 条件权利行使](条文补录901.lean#L1234) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L266) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 18 条 · 立即办理](条文补录1201.lean#L1183) · [第 19 条 · 并列行为核对](条文补录2301.lean#L460) · [第 20 条 · 明示记载内容核对](条文补录3001.lean#L194) · [第 21 条 · 分句条件义务](条文补录601.lean#L1366) · [第 22 条 · 阶段义务](条文补录501.lean#L808) · [第 23 条 · 分句条件义务](条文补录601.lean#L1379) · [第 24 条 · 数量下限](条文补录101.lean#L1253) · [第 25 条 · 数量下限](条文补录101.lean#L1264) · [第 28 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L102) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L1392) · [第 30 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L586) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L588) · [第 33 条 · 批准或同意等前提](条文补录501.lean#L821) · [第 34 条 · 立即办理](条文补录1201.lean#L1196) · [第 35 条 · 禁止行为](条文补录002.lean#L1918) · [第 36 条 · 同案两步履行核对](条文补录6001.lean#L460) · [第 37 条 · 分项禁止](条文补录302.lean#L419) · [第 38 条 · 分项义务](条文补录302.lean#L441) · [第 39 条 · 先义务后禁止分句核对](条文补录4901.lean#L131) · [第 40 条 · 并列行为核对](条文补录2301.lean#L474) · [第 41 条 · 提前量](条文补录101.lean#L1277) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L600) · [第 43 条 · 赔偿和致损归属核对](条文补录13701.lean#L641) · [第 47 条 · 公示公开要求](条文补录2401.lean#L362) · [第 49 条 · 义务](行为规范005.lean#L474) · [第 50 条 · 履行方式限定核对](条文补录6201.lean#L170) · [第 51 条 · 办理程度核对](条文补录2501.lean#L494) · [第 52 条 · 工作日数余量](条文补录002.lean#L1936) · [第 53 条 · 依法许可事项核对](条文补录5501.lean#L54) · [第 55 条 · 条件许可行为](条文补录901.lean#L1247) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 57 条 · 支持职责核对](条文补录2801.lean#L455) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 59 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 60 条 · 期限余量](数值规则.lean#L1025) · [第 61 条 · 工作日数余量](条文补录002.lean#L1950) · [第 62 条 · 条件许可行为](条文补录901.lean#L1260) · [第 63 条 · 阶段义务](条文补录501.lean#L834) · [第 65 条 · 已有规定转致核对](条文补录3301.lean#L362) · [第 66 条 · 罚款区间](条文补录002.lean#L1965) · [第 67 条 · 罚款区间](条文补录002.lean#L1978) · [第 68 条 · 责令事项核对](条文补录2601.lean#L334) · [第 69 条 · 罚款区间](条文补录002.lean#L1991) · [第 70 条 · 罚款区间](条文补录002.lean#L2004) · [第 72 条 · 施行日](条文补录14201.lean#L1163) |
| [黑龙江省消防条例](原文/黑龙江省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L911) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L376) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L205) · [第 7 条 · 义务](行为规范005.lean#L481) · [第 8 条 · 义务](行为规范005.lean#L485) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 10 条 · 清单义务适用](条文补录2001.lean#L279) · [第 12 条 · 清单义务适用](条文补录2001.lean#L293) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L582) · [第 14 条 · 义务](行为规范005.lean#L489) · [第 16 条 · 期限余量](数值规则.lean#L1040) · [第 18 条 · 义务](行为规范005.lean#L493) · [第 19 条 · 义务](行为规范005.lean#L497) · [第 22 条 · 并列两项任务](条文补录1101.lean#L559) · [第 23 条 · 分句条件义务](条文补录601.lean#L1405) · [第 24 条 · 并列六项任务](条文补录1101.lean#L572) · [第 25 条 · 条件义务](条文补录401.lean#L1796) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 27 条 · 义务](行为规范005.lean#L501) · [第 29 条 · 数量下限](条文补录101.lean#L1293) · [第 31 条 · 并列义务](条文补录401.lean#L1809) · [第 34 条 · 义务](行为规范005.lean#L505) · [第 35 条 · 办理管理主体](条文补录2201.lean#L779) · [第 36 条 · 适应关系核对](条文补录2701.lean#L558) · [第 37 条 · 义务](行为规范005.lean#L509) · [第 38 条 · 阶段义务](条文补录501.lean#L847) · [第 39 条 · 行动优先性核对](条文补录2501.lean#L507) · [第 41 条 · 义务](行为规范005.lean#L513) · [第 42 条 · 分句条件义务](条文补录601.lean#L1418) · [第 43 条 · 阶段义务](条文补录501.lean#L860) · [第 44 条 · 义务](行为规范005.lean#L517) · [第 47 条 · 行使条件与完整事项](条文补录2101.lean#L818) · [第 48 条 · 遵照依据核对](条文补录2701.lean#L571) · [第 49 条 · 可选组织及规划](条文补录3101.lean#L656) · [第 50 条 · 遵照依据核对](条文补录2701.lean#L584) · [第 51 条 · 罚款区间](条文补录002.lean#L2017) · [第 52 条 · 限期指令核对](条文补录2601.lean#L348) · [第 53 条 · 列举行为择一核对](条文补录4201.lean#L333) · [第 54 条 · 罚款区间](条文补录002.lean#L2039) · [第 55 条 · 罚款区间](条文补录002.lean#L2055) · [第 56 条 · 罚款区间](条文补录002.lean#L2072) · [第 57 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 59 条 · 单类引用要求核对](条文补录5201.lean#L597) · [第 60 条 · 施行日](条文补录002.lean#L2087) |
| [黑龙江省涉案物价格鉴证条例](原文/黑龙江省涉案物价格鉴证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34) | 32 | [第 7 条 · 普遍禁止](条文补录701.lean#L1379) · [第 11 条 · 义务](行为规范005.lean#L524) · [第 18 条 · 义务](行为规范005.lean#L528) · [第 25 条 · 期限余量](数值规则.lean#L1058) |
| [黑龙江省清真食品生产经营管理条例](原文/黑龙江省清真食品生产经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a5f81056285) | 17 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L318) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L334) · [第 4 条 · 职责分工事项](条文补录801.lean#L791) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L351) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L520) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L539) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L923) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L841) · [第 10 条 · 罚款区间](数值规则.lean#L1071) · [第 11 条 · 罚款区间](条文补录002.lean#L2100) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L281) · [第 13 条 · 办理管理主体](条文补录2201.lean#L792) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 16 条 · 法律行政法规转致](条文补录1001.lean#L572) · [第 17 条 · 施行日](条文补录14201.lean#L1177) |
| [黑龙江省爱国卫生条例](原文/黑龙江省爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L926) · [第 3 条 · 各级职责](条文补录701.lean#L1392) · [第 4 条 · 义务](行为规范001.lean#L829) · [第 7 条 · 按项核对列明范围](条文补录9301.lean#L556) · [第 8 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L191) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L468) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L597) · [第 15 条 · 周期办理](条文补录1201.lean#L1209) · [第 16 条 · 制定编制主体](条文补录2201.lean#L805) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L763) · [第 19 条 · 直接负责事项](条文补录801.lean#L806) · [第 20 条 · 制定编制主体](条文补录2201.lean#L818) · [第 21 条 · 职责清单中适用项目的记录](条文补录12801.lean#L131) · [第 22 条 · 并列两项任务](条文补录1101.lean#L585) · [第 23 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 26 条 · 责令事项及前提核对](条文补录13701.lean#L659) · [第 27 条 · 同版引条前件](条文补录10201.lean#L84) · [第 28 条 · 同版引款前件](条文补录10201.lean#L102) · [第 29 条 · 同版引款前件](条文补录10201.lean#L120) · [第 30 条 · 同版引条前件](条文补录10201.lean#L138) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L682) · [第 33 条 · 履职行为行政处分核对](条文补录3401.lean#L110) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 35 条 · 施行日](条文补录14201.lean#L1191) |
| [黑龙江省献血条例](原文/黑龙江省献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04) | 47 | [第 5 条 · 义务](行为规范001.lean#L836) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L533) · [第 17 条 · 义务](行为规范001.lean#L840) · [第 18 条 · 义务](行为规范001.lean#L844) · [第 24 条 · 两项禁止](条文补录601.lean#L1431) · [第 27 条 · 义务](行为规范001.lean#L848) · [第 36 条 · 义务](行为规范001.lean#L852) · [第 47 条 · 施行日](条文补录14201.lean#L1205) |
| [黑龙江省电信设施建设与保护条例](原文/黑龙江省电信设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L941) · [第 2 条 · 地域和事项](条文补录302.lean#L459) · [第 3 条 · 义务](行为规范005.lean#L535) · [第 4 条 · 直接负责事项](条文补录801.lean#L821) · [第 6 条 · 义务](行为规范005.lean#L539) · [第 7 条 · 义务](行为规范005.lean#L543) · [第 8 条 · 义务](行为规范005.lean#L547) · [第 9 条 · 义务](行为规范005.lean#L551) · [第 10 条 · 义务](行为规范005.lean#L555) · [第 11 条 · 规定要求核对](条文补录1401.lean#L598) · [第 12 条 · 县级以上职责](条文补录701.lean#L1405) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L876) · [第 15 条 · 为字限定与同案行为核对](条文补录8101.lean#L326) · [第 16 条 · 义务](行为规范005.lean#L559) · [第 17 条 · 义务](行为规范005.lean#L563) · [第 18 条 · 当时履责分支核对](条文补录3701.lean#L614) · [第 19 条 · 分句条件义务](条文补录601.lean#L1444) · [第 20 条 · 条件义务](条文补录401.lean#L1822) · [第 21 条 · 履行方式限定核对](条文补录6201.lean#L186) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L628) · [第 23 条 · 分句条件义务](条文补录601.lean#L1457) · [第 24 条 · 义务](行为规范005.lean#L567) · [第 25 条 · 义务](行为规范005.lean#L571) · [第 26 条 · 配合职责核对](条文补录2801.lean#L481) · [第 27 条 · 分项义务](条文补录302.lean#L475) · [第 31 条 · 擅自行为限制](条文补录1301.lean#L936) · [第 32 条 · 阶段义务](条文补录501.lean#L873) · [第 33 条 · 普遍禁止](条文补录701.lean#L1418) · [第 35 条 · 数量下限](条文补录101.lean#L1305) · [第 36 条 · 义务](行为规范005.lean#L575) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L347) · [第 38 条 · 罚款区间](条文补录002.lean#L2113) · [第 40 条 · 倍数罚款](条文补录101.lean#L1317) · [第 41 条 · 罚款区间](数值规则.lean#L1084) · [第 42 条 · 罚款区间](条文补录002.lean#L2126) · [第 43 条 · 罚款区间](条文补录002.lean#L2141) · [第 44 条 · 责任转致核对](条文补录3301.lean#L390) · [第 45 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 46 条 · 两类引用要求核对](条文补录5201.lean#L612) · [第 47 条 · 施行日](条文补录14201.lean#L1219) |
| [黑龙江省电力设施建设与保护条例](原文/黑龙江省电力设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L956) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L281) · [第 4 条 · 许可条件与依据](条文补录2101.lean#L831) · [第 6 条 · 适用语境与选择办理](条文补录13801.lean#L368) · [第 7 条 · 征求职责核对](条文补录2801.lean#L494) · [第 8 条 · 办理程度核对](条文补录2501.lean#L546) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 10 条 · 规定要求核对](条文补录1401.lean#L611) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L670) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L559) · [第 13 条 · 条件许可行为](条文补录901.lean#L1273) · [第 14 条 · 日数余量](条文补录002.lean#L2156) · [第 17 条 · 及时办理](条文补录1201.lean#L1222) · [第 18 条 · 分项禁止](条文补录302.lean#L493) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L892) · [第 27 条 · 清单义务适用](条文补录2001.lean#L307) · [第 28 条 · 禁止行为](条文补录002.lean#L2170) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L296) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 31 条 · 期限余量](数值规则.lean#L1097) · [第 32 条 · 列举事项的分项归属](条文补录12801.lean#L148) · [第 33 条 · 条件义务](条文补录402.lean#L15) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L475) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 36 条 · 条件义务](条文补录402.lean#L28) · [第 38 条 · 义务](行为规范005.lean#L582) · [第 40 条 · 日数余量](条文补录002.lean#L2186) · [第 41 条 · 及时办理](条文补录1201.lean#L1235) · [第 42 条 · 同版引款前件](条文补录10201.lean#L156) · [第 43 条 · 限期指令核对](条文补录2601.lean#L362) · [第 44 条 · 罚款区间](条文补录002.lean#L2203) · [第 45 条 · 罚款区间](条文补录002.lean#L2216) · [第 47 条 · 罚款区间](条文补录002.lean#L2229) · [第 48 条 · 列举行为行政处分核对](条文补录3401.lean#L124) · [第 50 条 · 分项释义同一对象核对](条文补录9201.lean#L56) · [第 51 条 · 施行日](条文补录14201.lean#L1233) |
| [黑龙江省电动车管理条例](原文/黑龙江省电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L971) · [第 2 条 · 地域和事项](条文补录302.lean#L511) · [第 4 条 · 规定要求核对](条文补录1401.lean#L624) · [第 5 条 · 义务](行为规范005.lean#L589) · [第 6 条 · 职责分工事项](条文补录801.lean#L836) · [第 7 条 · 义务](行为规范005.lean#L593) · [第 8 条 · 义务](行为规范005.lean#L597) · [第 9 条 · 标准规范核对](条文补录1401.lean#L637) · [第 10 条 · 条件许可行为](条文补录901.lean#L1286) · [第 12 条 · 日数余量](条文补录002.lean#L2242) · [第 14 条 · 未满周岁](条文补录101.lean#L1333) · [第 15 条 · 鼓励事项](条文补录1501.lean#L628) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L1248) · [第 17 条 · 分句条件禁止](条文补录601.lean#L1470) · [第 18 条 · 另有规定转致核对](条文补录3301.lean#L404) · [第 19 条 · 鼓励事项](条文补录1501.lean#L642) · [第 20 条 · 分句条件义务](条文补录601.lean#L1483) · [第 21 条 · 义务与禁止](条文补录601.lean#L1496) · [第 24 条 · 组织活动](条文补录1701.lean#L220) · [第 25 条 · 处罚条件及认定核对](条文补录13701.lean#L677) · [第 27 条 · 罚款区间](数值规则.lean#L1115) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L138) · [第 29 条 · 分句条件禁止](条文补录601.lean#L1509) · [第 30 条 · 施行日](条文补录002.lean#L2258) |
| [黑龙江省电梯安全条例](原文/黑龙江省电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L986) · [第 2 条 · 地域和事项](条文补录302.lean#L527) · [第 3 条 · 并列两项任务](条文补录1101.lean#L598) · [第 4 条 · 直接负责事项](条文补录801.lean#L851) · [第 5 条 · 并列两项任务](条文补录1101.lean#L611) · [第 6 条 · 加强工作](条文补录1701.lean#L233) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 9 条 · 义务](行为规范005.lean#L604) · [第 10 条 · 分项义务](条文补录302.lean#L544) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L610) · [第 12 条 · 鼓励事项](条文补录1501.lean#L656) · [第 13 条 · 条件禁止](条文补录402.lean#L41) · [第 14 条 · 条件义务](条文补录402.lean#L54) · [第 15 条 · 日数余量](条文补录002.lean#L2271) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L1522) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L573) · [第 18 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 19 条 · 日数余量](条文补录002.lean#L2285) · [第 20 条 · 条件义务](条文补录402.lean#L67) · [第 21 条 · 分句条件义务](条文补录601.lean#L1535) · [第 22 条 · 逐项履行和适用性核对](条文补录7901.lean#L118) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L316) · [第 25 条 · 日数余量](条文补录002.lean#L2300) · [第 26 条 · 分项禁止](条文补录302.lean#L562) · [第 28 条 · 并列原则核对](条文补录1401.lean#L650) · [第 29 条 · 义务和禁令分句分别核对](条文补录10301.lean#L236) · [第 30 条 · 数量下限](条文补录101.lean#L1354) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 33 条 · 条件义务](条文补录402.lean#L80) · [第 34 条 · 列举情形之一](条文补录302.lean#L589) · [第 35 条 · 义务](行为规范005.lean#L608) · [第 37 条 · 事项发生阶段核对](条文补录7001.lean#L311) · [第 38 条 · 条件许可行为](条文补录901.lean#L1299) · [第 39 条 · 义务](行为规范005.lean#L612) · [第 40 条 · 义务](行为规范005.lean#L616) · [第 41 条 · 义务](行为规范005.lean#L620) · [第 42 条 · 阶段义务](条文补录501.lean#L886) · [第 43 条 · 罚款区间](数值规则.lean#L1128) · [第 44 条 · 任一情形](条文补录002.lean#L2314) · [第 45 条 · 罚款区间](条文补录002.lean#L2334) · [第 46 条 · 任一情形](条文补录002.lean#L2355) · [第 47 条 · 另有规定转致核对](条文补录3301.lean#L418) · [第 48 条 · 施行日](条文补录14201.lean#L1247) |
| [黑龙江省畜禽屠宰管理条例](原文/黑龙江省畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1001) · [第 2 条 · 地域和事项](条文补录302.lean#L610) · [第 5 条 · 义务](行为规范005.lean#L627) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L1431) · [第 7 条 · 义务与禁止](条文补录601.lean#L1548) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 9 条 · 规划方案核对](条文补录1401.lean#L663) · [第 11 条 · 全部条件](条文补录002.lean#L2372) · [第 12 条 · 普遍禁止](条文补录701.lean#L1444) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L684) · [第 14 条 · 并列行为核对](条文补录2301.lean#L488) · [第 15 条 · 工作日数余量](条文补录002.lean#L2393) · [第 16 条 · 期限余量](数值规则.lean#L1141) · [第 17 条 · 数量下限](条文补录101.lean#L1374) · [第 19 条 · 数量下限](条文补录101.lean#L1387) · [第 20 条 · 数量下限](条文补录101.lean#L1408) · [第 21 条 · 事项发生阶段核对](条文补录7001.lean#L326) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L675) · [第 26 条 · 数量下限](条文补录101.lean#L1420) · [第 27 条 · 条件义务](条文补录402.lean#L93) · [第 28 条 · 条件义务](条文补录402.lean#L106) · [第 31 条 · 普遍禁止](条文补录701.lean#L1457) · [第 32 条 · 禁止](行为规范005.lean#L631) · [第 33 条 · 义务](行为规范005.lean#L635) · [第 34 条 · 义务](行为规范005.lean#L639) · [第 35 条 · 禁止](行为规范005.lean#L643) · [第 36 条 · 同案两步履行核对](条文补录6001.lean#L490) · [第 37 条 · 罚款区间](条文补录002.lean#L2406) · [第 38 条 · 罚款区间](条文补录002.lean#L2420) · [第 39 条 · 罚款区间](条文补录002.lean#L2433) · [第 40 条 · 罚款区间](条文补录002.lean#L2446) · [第 42 条 · 罚款区间](条文补录002.lean#L2467) · [第 43 条 · 罚款区间](条文补录002.lean#L2480) · [第 44 条 · 罚款区间](条文补录002.lean#L2494) · [第 45 条 · 罚款区间](条文补录002.lean#L2507) · [第 48 条 · 追责前提及认定核对](条文补录13701.lean#L695) · [第 49 条 · 两类引用要求核对](条文补录5201.lean#L627) · [第 50 条 · 法律行政法规转致](条文补录1001.lean#L598) · [第 51 条 · 施行日](条文补录002.lean#L2520) |
| [黑龙江省知识产权保护条例](原文/黑龙江省知识产权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1016) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L432) · [第 4 条 · 批准或同意等前提](条文补录501.lean#L899) · [第 5 条 · 义务](行为规范005.lean#L650) · [第 6 条 · 直接负责事项](条文补录801.lean#L866) · [第 7 条 · 义务](行为规范005.lean#L654) · [第 8 条 · 并列五项任务](条文补录1101.lean#L624) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 10 条 · 义务](行为规范005.lean#L658) · [第 11 条 · 义务](行为规范005.lean#L662) · [第 12 条 · 义务](行为规范005.lean#L666) · [第 13 条 · 义务](行为规范005.lean#L670) · [第 14 条 · 义务](行为规范005.lean#L674) · [第 15 条 · 义务](行为规范005.lean#L678) · [第 16 条 · 义务](行为规范005.lean#L682) · [第 17 条 · 义务](行为规范005.lean#L686) · [第 18 条 · 义务](行为规范005.lean#L690) · [第 19 条 · 并列五项任务](条文补录1101.lean#L637) · [第 20 条 · 义务](行为规范005.lean#L694) · [第 22 条 · 义务](行为规范005.lean#L698) · [第 23 条 · 另有规定例外核对](条文补录8001.lean#L206) · [第 24 条 · 义务](行为规范005.lean#L702) · [第 25 条 · 义务](行为规范005.lean#L706) · [第 26 条 · 义务](行为规范005.lean#L710) · [第 27 条 · 两项义务分句核对](条文补录4901.lean#L148) · [第 28 条 · 加强工作](条文补录1701.lean#L246) · [第 29 条 · 条件许可行为](条文补录901.lean#L1312) · [第 31 条 · 义务](行为规范005.lean#L714) · [第 33 条 · 制定文件](条文补录1601.lean#L688) · [第 34 条 · 并列行动分别核对](条文补录6001.lean#L505) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L908) · [第 36 条 · 义务](行为规范005.lean#L718) · [第 37 条 · 义务](行为规范005.lean#L722) · [第 38 条 · 义务](行为规范005.lean#L726) · [第 39 条 · 义务](行为规范005.lean#L730) · [第 40 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 41 条 · 义务](行为规范005.lean#L734) · [第 42 条 · 主体许可行为](条文补录901.lean#L1325) · [第 43 条 · 义务](行为规范005.lean#L738) · [第 44 条 · 义务](行为规范005.lean#L742) · [第 45 条 · 义务](行为规范005.lean#L746) · [第 46 条 · 义务](行为规范005.lean#L750) · [第 47 条 · 义务](行为规范005.lean#L754) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 51 条 · 清单义务适用](条文补录2001.lean#L321) · [第 52 条 · 任一情形](条文补录002.lean#L2533) · [第 53 条 · 施行日](条文补录002.lean#L2549) |
| [黑龙江省石油天然气勘探开发环境保护条例](原文/黑龙江省石油天然气勘探开发环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1031) · [第 2 条 · 地域和事项](条文补录302.lean#L626) · [第 3 条 · 义务](行为规范005.lean#L761) · [第 5 条 · 义务](行为规范005.lean#L765) · [第 6 条 · 规划方案核对](条文补录1401.lean#L676) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L859) · [第 8 条 · 日数余量](条文补录002.lean#L2562) · [第 9 条 · 义务](行为规范005.lean#L769) · [第 10 条 · 日数余量](条文补录002.lean#L2576) · [第 11 条 · 义务](行为规范005.lean#L773) · [第 12 条 · 义务](行为规范005.lean#L777) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 14 条 · 义务](行为规范005.lean#L781) · [第 15 条 · 条件义务](条文补录402.lean#L119) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L642) · [第 18 条 · 明示途径核对](条文补录2701.lean#L623) · [第 20 条 · 条件义务](条文补录402.lean#L132) · [第 21 条 · 义务](行为规范005.lean#L785) · [第 22 条 · 及时办理](条文补录1201.lean#L1261) · [第 23 条 · 条件义务](条文补录402.lean#L145) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L779) · [第 26 条 · 日数余量](条文补录002.lean#L2594) · [第 28 条 · 禁止行为](条文补录002.lean#L2608) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L572) · [第 30 条 · 两类引用要求核对](条文补录5201.lean#L642) · [第 31 条 · 办理程度核对](条文补录2501.lean#L585) · [第 32 条 · 条件义务](条文补录402.lean#L158) · [第 33 条 · 条件义务](条文补录402.lean#L171) · [第 34 条 · 义务](行为规范005.lean#L789) · [第 35 条 · 条件许可行为](条文补录901.lean#L1338) · [第 36 条 · 罚款区间](条文补录002.lean#L2624) · [第 38 条 · 同版引条前件](条文补录10201.lean#L174) · [第 39 条 · 罚款区间](数值规则.lean#L1155) · [第 40 条 · 同版引条前件](条文补录10201.lean#L192) · [第 41 条 · 罚款区间](条文补录002.lean#L2637) · [第 42 条 · 罚款区间](条文补录003.lean#L14) · [第 43 条 · 罚款区间](条文补录003.lean#L27) · [第 44 条 · 罚款区间](条文补录003.lean#L40) · [第 45 条 · 任一情形](条文补录003.lean#L53) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L624) · [第 47 条 · 施行日](条文补录14201.lean#L1261) |
| [黑龙江省石油天然气田治安保卫条例](原文/黑龙江省石油天然气田治安保卫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f) | 25 | [第 2 条 · 地域和事项](条文补录302.lean#L642) · [第 7 条 · 义务](行为规范005.lean#L796) · [第 8 条 · 义务](行为规范005.lean#L800) · [第 9 条 · 加强工作](条文补录1701.lean#L259) · [第 10 条 · 义务](行为规范005.lean#L804) · [第 11 条 · 义务](行为规范005.lean#L808) · [第 12 条 · 分项义务](条文补录302.lean#L659) · [第 13 条 · 义务](行为规范005.lean#L812) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L385) · [第 16 条 · 罚款区间](条文补录003.lean#L70) · [第 17 条 · 罚款区间](条文补录003.lean#L84) · [第 18 条 · 罚款区间](条文补录003.lean#L99) · [第 19 条 · 罚款区间](条文补录003.lean#L118) · [第 20 条 · 罚款区间](条文补录003.lean#L138) · [第 22 条 · 任一情形](条文补录003.lean#L156) · [第 23 条 · 罚款区间](数值规则.lean#L1168) |
| [黑龙江省矿产资源管理条例](原文/黑龙江省矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1046) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L348) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L598) · [第 4 条 · 遵守执行核对](条文补录3801.lean#L362) · [第 5 条 · 职责分工事项](条文补录801.lean#L881) · [第 6 条 · 义务](行为规范005.lean#L819) · [第 7 条 · 义务](行为规范005.lean#L823) · [第 8 条 · 办理管理主体](条文补录2201.lean#L831) · [第 9 条 · 可选行为记录](条文补录9901.lean#L544) · [第 10 条 · 直接负责事项](条文补录801.lean#L896) · [第 11 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L102) · [第 12 条 · 清单义务适用](条文补录2001.lean#L335) · [第 13 条 · 义务](行为规范005.lean#L827) · [第 14 条 · 登记备案要求](条文补录2401.lean#L375) · [第 15 条 · 义务](行为规范005.lean#L831) · [第 16 条 · 制定编制主体](条文补录2201.lean#L844) · [第 17 条 · 列举情形择一核对](条文补录4201.lean#L361) · [第 18 条 · 文书及材料核对](条文补录3001.lean#L207) · [第 19 条 · 阶段义务](条文补录501.lean#L912) · [第 20 条 · 单项禁止记录核对](条文补录10101.lean#L292) · [第 21 条 · 适应关系核对](条文补录2701.lean#L636) · [第 22 条 · 清单义务适用](条文补录2001.lean#L349) · [第 23 条 · 期限余量](数值规则.lean#L1181) · [第 25 条 · 阶段义务](条文补录501.lean#L925) · [第 26 条 · 任一情形](条文补录003.lean#L175) · [第 27 条 · 完整前件与应办分支](条文补录13201.lean#L232) · [第 29 条 · 单项禁止记录核对](条文补录10101.lean#L312) · [第 30 条 · 分项义务](条文补录302.lean#L678) · [第 31 条 · 分项义务](条文补录302.lean#L699) · [第 32 条 · 清单义务适用](条文补录2001.lean#L363) · [第 33 条 · 义务](行为规范005.lean#L835) · [第 35 条 · 按项核对办理规定](条文补录9301.lean#L590) · [第 36 条 · 直接负责事项](条文补录801.lean#L911) · [第 37 条 · 周期办理](条文补录1201.lean#L1274) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L1287) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L877) · [第 40 条 · 明示途径核对](条文补录2701.lean#L649) · [第 41 条 · 义务](行为规范005.lean#L839) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 43 条 · 同案两步履行核对](条文补录6001.lean#L520) · [第 44 条 · 明列依据与办理记录核对](条文补录7401.lean#L281) · [第 45 条 · 普遍禁止](条文补录701.lean#L1470) · [第 47 条 · 责令事项及前提核对](条文补录13701.lean#L713) · [第 48 条 · 责令事项及前提核对](条文补录13701.lean#L731) · [第 50 条 · 责令事项及前提核对](条文补录13701.lean#L749) · [第 52 条 · 责令事项及前提核对](条文补录13701.lean#L767) · [第 53 条 · 条件与行为同案核对](条文补录8201.lean#L86) · [第 54 条 · 许可条件与完整事项](条文补录2101.lean#L844) · [第 57 条 · 责令事项及前提核对](条文补录13701.lean#L785) · [第 58 条 · 分句条件义务](条文补录601.lean#L1561) · [第 61 条 · 处分对象及认定核对](条文补录13701.lean#L803) · [第 62 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 63 条 · 追责前提及认定核对](条文补录13701.lean#L821) · [第 64 条 · 法律行政法规转致](条文补录1001.lean#L637) |
| [黑龙江省社会信用条例](原文/黑龙江省社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1061) · [第 2 条 · 地域和事项](条文补录302.lean#L719) · [第 3 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 4 条 · 并列原则核对](条文补录1401.lean#L689) · [第 5 条 · 义务](行为规范005.lean#L846) · [第 6 条 · 义务](行为规范005.lean#L850) · [第 7 条 · 会同办理义务核对](条文补录4401.lean#L60) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L192) · [第 9 条 · 义务](行为规范005.lean#L854) · [第 10 条 · 义务](行为规范005.lean#L858) · [第 11 条 · 义务](行为规范005.lean#L862) · [第 12 条 · 义务](行为规范005.lean#L866) · [第 13 条 · 义务](行为规范005.lean#L870) · [第 14 条 · 义务](行为规范005.lean#L874) · [第 15 条 · 义务](行为规范005.lean#L878) · [第 16 条 · 义务](行为规范005.lean#L882) · [第 17 条 · 并列原则核对](条文补录1401.lean#L702) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L795) · [第 21 条 · 工作日数余量](条文补录003.lean#L193) · [第 23 条 · 县级以上职责](条文补录701.lean#L1483) · [第 24 条 · 义务](行为规范005.lean#L886) · [第 25 条 · 义务](行为规范005.lean#L890) · [第 26 条 · 义务](行为规范005.lean#L894) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L1574) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 32 条 · 条件义务](条文补录402.lean#L184) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L656) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 35 条 · 工作日数余量](条文补录003.lean#L213) · [第 36 条 · 禁止行为](条文补录003.lean#L227) · [第 37 条 · 单类引用要求核对](条文补录5201.lean#L657) · [第 38 条 · 工作日数余量](条文补录003.lean#L245) · [第 39 条 · 工作日数余量](条文补录003.lean#L260) · [第 40 条 · 阶段义务](条文补录501.lean#L938) · [第 41 条 · 期限余量](数值规则.lean#L1197) · [第 42 条 · 义务](行为规范005.lean#L898) · [第 43 条 · 义务](行为规范005.lean#L902) · [第 44 条 · 按项核对办理要求](条文补录9301.lean#L607) · [第 45 条 · 分句条件义务](条文补录601.lean#L1587) · [第 46 条 · 义务](行为规范005.lean#L906) · [第 47 条 · 许可条件与完整事项](条文补录2101.lean#L857) · [第 48 条 · 按项核对办理要求](条文补录9301.lean#L624) · [第 49 条 · 义务](行为规范005.lean#L910) · [第 50 条 · 义务](行为规范005.lean#L914) · [第 52 条 · 罚款区间](条文补录003.lean#L275) · [第 53 条 · 另有规定转致核对](条文补录3301.lean#L446) · [第 55 条 · 施行日](条文补录14201.lean#L1275) |
| [黑龙江省社会治安综合治理条例](原文/黑龙江省社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2) | 53 | [第 2 条 · 地域和事项](条文补录302.lean#L735) · [第 3 条 · 义务](行为规范001.lean#L859) · [第 5 条 · 义务](行为规范001.lean#L863) · [第 6 条 · 义务](行为规范001.lean#L867) · [第 9 条 · 村居委员会职责](条文补录701.lean#L1496) · [第 14 条 · 义务](行为规范001.lean#L871) · [第 15 条 · 义务](行为规范001.lean#L875) · [第 16 条 · 并列两项任务](条文补录1101.lean#L650) · [第 17 条 · 义务](行为规范001.lean#L879) · [第 21 条 · 并列三项任务](条文补录1101.lean#L663) · [第 22 条 · 义务](行为规范001.lean#L883) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L701) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L662) · [第 25 条 · 加强工作](条文补录1701.lean#L272) · [第 26 条 · 义务](行为规范001.lean#L887) · [第 30 条 · 并列行动分别核对](条文补录6001.lean#L535) · [第 31 条 · 义务](行为规范001.lean#L891) · [第 32 条 · 义务](行为规范001.lean#L895) · [第 33 条 · 并列两项任务](条文补录1101.lean#L676) · [第 34 条 · 义务](行为规范001.lean#L899) · [第 35 条 · 义务](行为规范001.lean#L903) · [第 36 条 · 义务](行为规范001.lean#L907) · [第 37 条 · 义务](行为规范001.lean#L911) · [第 38 条 · 义务](行为规范001.lean#L915) · [第 39 条 · 义务](行为规范001.lean#L919) · [第 41 条 · 义务](行为规范001.lean#L923) · [第 43 条 · 义务](行为规范001.lean#L927) · [第 44 条 · 义务](行为规范001.lean#L931) · [第 45 条 · 鼓励事项](条文补录1501.lean#L670) · [第 47 条 · 县级以上职责](条文补录701.lean#L1509) · [第 48 条 · 义务](行为规范001.lean#L935) |
| [黑龙江省社会矛盾纠纷多元化解条例](原文/黑龙江省社会矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1076) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L333) · [第 3 条 · 逐项履行核对](条文补录4301.lean#L332) · [第 4 条 · 逐项权利核对](条文补录4301.lean#L348) · [第 5 条 · 分项义务](条文补录302.lean#L751) · [第 6 条 · 义务](行为规范005.lean#L921) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L714) · [第 11 条 · 分工和事项分别核对](条文补录6801.lean#L220) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L235) · [第 13 条 · 义务](行为规范005.lean#L925) · [第 14 条 · 两项明确义务](条文补录601.lean#L1600) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L611) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L675) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L870) · [第 19 条 · 健全或完善事项](条文补录1601.lean#L727) · [第 20 条 · 所据情况和办理记录](条文补录10901.lean#L318) · [第 21 条 · 义务](行为规范005.lean#L929) · [第 22 条 · 主体许可行为](条文补录901.lean#L1351) · [第 23 条 · 义务](行为规范005.lean#L933) · [第 24 条 · 条件许可行为](条文补录901.lean#L1364) · [第 25 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L138) · [第 26 条 · 两条可选路径核对](条文补录5301.lean#L81) · [第 27 条 · 同一记录可选事项核对](条文补录6701.lean#L811) · [第 28 条 · 分句条件义务](条文补录601.lean#L1613) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L698) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L712) · [第 31 条 · 主体许可行为](条文补录901.lean#L1377) · [第 32 条 · 许可条件与方式](条文补录2101.lean#L883) · [第 34 条 · 条件义务](条文补录402.lean#L197) · [第 35 条 · 条件许可行为](条文补录901.lean#L1390) · [第 36 条 · 条件义务](条文补录402.lean#L210) · [第 37 条 · 及时办理](条文补录1201.lean#L1300) · [第 39 条 · 条件许可行为](条文补录901.lean#L1403) · [第 40 条 · 分句条件义务](条文补录601.lean#L1626) · [第 41 条 · 条件许可行为](条文补录901.lean#L1416) · [第 43 条 · 并列两项任务](条文补录1101.lean#L689) · [第 44 条 · 开展活动](条文补录1701.lean#L285) · [第 45 条 · 同一记录办理事项核对](条文补录6701.lean#L827) · [第 46 条 · 并列三项任务](条文补录1101.lean#L702) · [第 47 条 · 主体许可行为](条文补录901.lean#L1429) · [第 48 条 · 期限余量](数值规则.lean#L1211) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 50 条 · 另有规定例外核对](条文补录8001.lean#L221) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L896) · [第 54 条 · 条件许可行为](条文补录901.lean#L1442) · [第 55 条 · 正向行为及其限定核对](条文补录7601.lean#L924) · [第 56 条 · 许可条件与方式](条文补录2101.lean#L909) · [第 57 条 · 义务](行为规范005.lean#L937) · [第 58 条 · 分句条件义务](条文补录601.lean#L1639) · [第 59 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 61 条 · 列举行为择一核对](条文补录4201.lean#L375) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L698) · [第 65 条 · 施行日](条文补录003.lean#L292) |
| [黑龙江省禁毒条例](原文/黑龙江省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d) | 51 | [第 2 条 · 正向行为及其限定核对](条文补录7601.lean#L940) · [第 3 条 · 义务](行为规范005.lean#L944) · [第 4 条 · 义务](行为规范005.lean#L948) · [第 5 条 · 义务](行为规范005.lean#L952) · [第 7 条 · 义务](行为规范005.lean#L956) · [第 9 条 · 义务](行为规范005.lean#L960) · [第 10 条 · 并列行为核对](条文补录2301.lean#L502) · [第 11 条 · 义务](行为规范005.lean#L964) · [第 12 条 · 义务](行为规范005.lean#L968) · [第 15 条 · 义务](行为规范005.lean#L972) · [第 16 条 · 义务](行为规范005.lean#L976) · [第 18 条 · 数量下限](条文补录101.lean#L1433) · [第 19 条 · 数量下限](条文补录101.lean#L1444) · [第 21 条 · 分项禁止](条文补录302.lean#L770) · [第 23 条 · 数量下限](条文补录101.lean#L1457) · [第 24 条 · 义务](行为规范005.lean#L980) · [第 26 条 · 条件义务](条文补录402.lean#L223) · [第 27 条 · 县级以上职责](条文补录701.lean#L1522) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L670) · [第 29 条 · 主体许可行为](条文补录901.lean#L1455) · [第 30 条 · 义务](行为规范005.lean#L984) · [第 31 条 · 主体许可行为](条文补录901.lean#L1468) · [第 33 条 · 义务](行为规范005.lean#L988) · [第 38 条 · 期限余量](数值规则.lean#L1224) · [第 42 条 · 完整前件与适用依据分支](条文补录13201.lean#L249) · [第 43 条 · 罚款区间](条文补录003.lean#L305) · [第 44 条 · 罚款区间](条文补录003.lean#L318) · [第 46 条 · 罚款区间](条文补录003.lean#L331) · [第 47 条 · 罚款区间](条文补录003.lean#L345) |
| [黑龙江省科学技术普及条例](原文/黑龙江省科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1091) · [第 3 条 · 地域和事项](条文补录302.lean#L790) · [第 5 条 · 并列禁止记录核对](条文补录10101.lean#L332) · [第 6 条 · 义务](行为规范001.lean#L957) · [第 7 条 · 义务](行为规范001.lean#L961) · [第 8 条 · 分项义务](条文补录302.lean#L806) · [第 9 条 · 县级以上职责](条文补录701.lean#L1535) · [第 10 条 · 义务](行为规范001.lean#L965) · [第 11 条 · 义务](行为规范001.lean#L969) · [第 12 条 · 义务](行为规范001.lean#L973) · [第 14 条 · 义务](行为规范001.lean#L977) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L740) · [第 16 条 · 义务](行为规范001.lean#L981) · [第 17 条 · 县级以上职责](条文补录701.lean#L1548) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L956) · [第 19 条 · 义务](行为规范001.lean#L985) · [第 20 条 · 义务](行为规范001.lean#L989) · [第 21 条 · 逐年办理](条文补录1201.lean#L1313) · [第 22 条 · 义务](行为规范001.lean#L993) · [第 23 条 · 义务](行为规范001.lean#L997) · [第 24 条 · 义务](行为规范001.lean#L1001) · [第 25 条 · 义务](行为规范001.lean#L1005) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L922) · [第 27 条 · 鼓励事项](条文补录1501.lean#L684) · [第 28 条 · 义务](行为规范001.lean#L1009) · [第 29 条 · 逐年办理](条文补录1201.lean#L1326) · [第 30 条 · 并列义务](条文补录402.lean#L236) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L606) · [第 33 条 · 阶段义务](条文补录501.lean#L951) · [第 34 条 · 结合情形核对](条文补录2701.lean#L688) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L972) · [第 36 条 · 义务](行为规范001.lean#L1013) · [第 37 条 · 鼓励事项](条文补录1501.lean#L698) · [第 38 条 · 义务限定核对·依据或标准](条文补录10001.lean#L117) · [第 39 条 · 义务](行为规范001.lean#L1017) · [第 40 条 · 县级以上职责](条文补录701.lean#L1561) · [第 41 条 · 免费办理](条文补录1201.lean#L1339) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L712) · [第 44 条 · 义务](行为规范001.lean#L1021) · [第 45 条 · 义务履行逐份记录核对](条文补录9101.lean#L624) · [第 46 条 · 机关承办候选逐项核对](条文补录6601.lean#L170) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 49 条 · 责令改正主体](条文补录2201.lean#L857) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 51 条 · 施行日](条文补录14201.lean#L1303) |
| [黑龙江省科学技术进步条例](原文/黑龙江省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1106) · [第 2 条 · 地域和事项](条文补录302.lean#L827) · [第 4 条 · 义务](行为规范005.lean#L995) · [第 5 条 · 直接负责事项](条文补录801.lean#L926) · [第 6 条 · 义务](行为规范005.lean#L999) · [第 8 条 · 义务](行为规范005.lean#L1003) · [第 9 条 · 鼓励事项](条文补录1501.lean#L726) · [第 10 条 · 制定文件](条文补录1601.lean#L753) · [第 11 条 · 义务](行为规范005.lean#L1007) · [第 12 条 · 义务](行为规范005.lean#L1011) · [第 13 条 · 鼓励事项](条文补录1501.lean#L740) · [第 14 条 · 义务](行为规范005.lean#L1015) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 16 条 · 义务](行为规范005.lean#L1019) · [第 17 条 · 可选办理方式](条文补录3101.lean#L726) · [第 18 条 · 可选办理方式](条文补录3101.lean#L740) · [第 19 条 · 制定文件](条文补录1601.lean#L766) · [第 20 条 · 县级以上职责](条文补录701.lean#L1574) · [第 21 条 · 义务](行为规范005.lean#L1023) · [第 22 条 · 义务](行为规范005.lean#L1027) · [第 23 条 · 主体许可行为](条文补录901.lean#L1481) · [第 25 条 · 义务](行为规范005.lean#L1031) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L843) · [第 28 条 · 义务](行为规范005.lean#L1035) · [第 29 条 · 鼓励事项](条文补录1501.lean#L754) · [第 30 条 · 县级以上职责](条文补录701.lean#L1587) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L672) · [第 32 条 · 期限余量](数值规则.lean#L1238) · [第 33 条 · 鼓励事项](条文补录1501.lean#L768) · [第 34 条 · 并列三项任务](条文补录1101.lean#L715) · [第 35 条 · 义务](行为规范005.lean#L1039) · [第 36 条 · 鼓励事项](条文补录1501.lean#L782) · [第 37 条 · 义务](行为规范005.lean#L1043) · [第 38 条 · 义务](行为规范005.lean#L1047) · [第 39 条 · 义务](行为规范005.lean#L1051) · [第 40 条 · 鼓励事项](条文补录1501.lean#L796) · [第 41 条 · 鼓励事项](条文补录1501.lean#L810) · [第 42 条 · 阶段义务](条文补录501.lean#L964) · [第 43 条 · 许可条件与依据](条文补录2101.lean#L935) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L779) · [第 45 条 · 按项核对办理规定](条文补录9301.lean#L641) · [第 46 条 · 县级以上职责](条文补录701.lean#L1600) · [第 47 条 · 适用语境与选择办理](条文补录13801.lean#L402) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L1092) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 50 条 · 义务](行为规范005.lean#L1055) · [第 51 条 · 同一记录办理事项核对](条文补录6701.lean#L859) · [第 52 条 · 义务](行为规范005.lean#L1059) · [第 53 条 · 义务](行为规范005.lean#L1063) · [第 55 条 · 县级以上职责](条文补录701.lean#L1613) · [第 56 条 · 鼓励与支持事项](条文补录1501.lean#L824) · [第 57 条 · 义务](行为规范005.lean#L1067) · [第 58 条 · 列举行为择一核对](条文补录4201.lean#L389) · [第 59 条 · 列举行为择一核对](条文补录4201.lean#L403) · [第 60 条 · 机关承办候选逐项核对](条文补录6601.lean#L186) · [第 61 条 · 施行日](条文补录14201.lean#L1317) |
| [黑龙江省税收保障条例](原文/黑龙江省税收保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L336) · [第 2 条 · 地域和事项](条文补录302.lean#L843) · [第 3 条 · 义务](行为规范005.lean#L1074) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L250) · [第 5 条 · 义务](行为规范005.lean#L1078) · [第 7 条 · 条件义务](条文补录402.lean#L249) · [第 8 条 · 条件下的义务与禁止](条文补录601.lean#L1652) · [第 9 条 · 义务](行为规范005.lean#L1082) · [第 10 条 · 义务](行为规范005.lean#L1086) · [第 11 条 · 条件义务](条文补录402.lean#L262) · [第 12 条 · 条件义务](条文补录402.lean#L275) · [第 13 条 · 阶段义务](条文补录501.lean#L977) · [第 14 条 · 分句条件义务](条文补录601.lean#L1665) · [第 15 条 · 分句条件义务](条文补录601.lean#L1678) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L298) · [第 17 条 · 义务](行为规范005.lean#L1090) · [第 18 条 · 义务与禁止](条文补录601.lean#L1691) · [第 19 条 · 义务](行为规范005.lean#L1094) · [第 20 条 · 义务](行为规范005.lean#L1098) · [第 21 条 · 义务](行为规范005.lean#L1102) · [第 22 条 · 义务](行为规范005.lean#L1106) · [第 23 条 · 禁止行为与对象同案核对](条文补录7601.lean#L988) · [第 24 条 · 义务](行为规范005.lean#L1110) · [第 25 条 · 县级以上职责](条文补录701.lean#L1626) · [第 26 条 · 条件义务](条文补录402.lean#L288) · [第 30 条 · 施行日](条文补录003.lean#L358) |
| [黑龙江省粮食安全保障条例](原文/黑龙江省粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1121) · [第 2 条 · 地域及另有规定](条文补录302.lean#L859) · [第 4 条 · 义务](行为规范006.lean#L12) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L296) · [第 6 条 · 义务](行为规范006.lean#L16) · [第 7 条 · 义务](行为规范006.lean#L20) · [第 8 条 · 义务](行为规范006.lean#L24) · [第 9 条 · 县级以上职责](条文补录701.lean#L1639) · [第 10 条 · 组织活动](条文补录1701.lean#L298) · [第 11 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 12 条 · 条件义务](条文补录402.lean#L301) · [第 13 条 · 实施事项](条文补录1701.lean#L311) · [第 14 条 · 义务](行为规范006.lean#L28) · [第 15 条 · 义务](行为规范006.lean#L32) · [第 16 条 · 义务](行为规范006.lean#L36) · [第 17 条 · 义务](行为规范006.lean#L40) · [第 18 条 · 义务](行为规范006.lean#L44) · [第 19 条 · 义务](行为规范006.lean#L48) · [第 20 条 · 义务](行为规范006.lean#L52) · [第 21 条 · 义务](行为规范006.lean#L56) · [第 22 条 · 义务](行为规范006.lean#L60) · [第 23 条 · 义务](行为规范006.lean#L64) · [第 24 条 · 义务](行为规范006.lean#L68) · [第 25 条 · 义务](行为规范006.lean#L72) · [第 26 条 · 义务](行为规范006.lean#L76) · [第 27 条 · 义务](行为规范006.lean#L80) · [第 28 条 · 加强工作](条文补录1701.lean#L324) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L1352) · [第 30 条 · 并列两项任务](条文补录1101.lean#L728) · [第 31 条 · 义务](行为规范006.lean#L84) · [第 32 条 · 义务](行为规范006.lean#L88) · [第 33 条 · 条件许可行为](条文补录901.lean#L1494) · [第 34 条 · 义务](行为规范006.lean#L92) · [第 35 条 · 义务](行为规范006.lean#L96) · [第 36 条 · 义务](行为规范006.lean#L100) · [第 37 条 · 义务](行为规范006.lean#L104) · [第 38 条 · 依指定依据办理](条文补录1201.lean#L1365) · [第 39 条 · 义务](行为规范006.lean#L108) · [第 40 条 · 义务](行为规范006.lean#L112) · [第 42 条 · 条件义务](条文补录402.lean#L314) · [第 43 条 · 义务](行为规范006.lean#L116) · [第 44 条 · 义务](行为规范006.lean#L120) · [第 45 条 · 义务](行为规范006.lean#L124) · [第 46 条 · 义务](行为规范006.lean#L128) · [第 47 条 · 义务](行为规范006.lean#L132) · [第 48 条 · 直接负责事项](条文补录801.lean#L941) · [第 49 条 · 县级以上职责](条文补录701.lean#L1652) · [第 50 条 · 义务](行为规范006.lean#L136) · [第 51 条 · 义务](行为规范006.lean#L140) · [第 52 条 · 义务](行为规范006.lean#L144) · [第 53 条 · 会同办理义务核对](条文补录4401.lean#L76) · [第 54 条 · 履职行为处分核对](条文补录3401.lean#L152) · [第 55 条 · 罚款区间](数值规则.lean#L1252) |
| [黑龙江省绿色食品管理条例](原文/黑龙江省绿色食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8) | 46 | [第 4 条 · 义务](行为规范001.lean#L1028) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L87) · [第 15 条 · 义务](行为规范001.lean#L1032) · [第 17 条 · 义务](行为规范001.lean#L1036) · [第 27 条 · 义务](行为规范001.lean#L1040) · [第 29 条 · 义务](行为规范001.lean#L1044) · [第 33 条 · 分句条件义务](条文补录601.lean#L1704) · [第 44 条 · 追责前提及认定核对](条文补录13701.lean#L839) · [第 45 条 · 法律行政法规转致](条文补录1001.lean#L689) · [第 46 条 · 施行日](条文补录14201.lean#L1331) |
| [黑龙江省老年人权益保障条例](原文/黑龙江省老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1136) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L162) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L875) · [第 5 条 · 义务](行为规范001.lean#L1051) · [第 6 条 · 分项义务](条文补录302.lean#L878) · [第 7 条 · 义务](行为规范001.lean#L1055) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L687) · [第 9 条 · 县级以上职责](条文补录701.lean#L1665) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L891) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 12 条 · 阶段义务](条文补录501.lean#L990) · [第 13 条 · 阶段义务](条文补录501.lean#L1003) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 15 条 · 鼓励事项](条文补录1501.lean#L838) · [第 17 条 · 适用语境与行使权利](条文补录13801.lean#L419) · [第 19 条 · 分句条件义务](条文补录601.lean#L1717) · [第 20 条 · 及时办理](条文补录1201.lean#L1378) · [第 21 条 · 义务](行为规范001.lean#L1059) · [第 22 条 · 义务](行为规范001.lean#L1063) · [第 23 条 · 义务](行为规范001.lean#L1067) · [第 24 条 · 义务](行为规范001.lean#L1071) · [第 25 条 · 义务](行为规范001.lean#L1075) · [第 26 条 · 行动优先性核对](条文补录2501.lean#L624) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L948) · [第 28 条 · 义务](行为规范001.lean#L1079) · [第 29 条 · 义务](行为规范001.lean#L1083) · [第 30 条 · 并列行为核对](条文补录2301.lean#L516) · [第 31 条 · 义务](行为规范001.lean#L1087) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L1678) · [第 33 条 · 义务](行为规范001.lean#L1091) · [第 34 条 · 县级以上职责](条文补录701.lean#L1691) · [第 35 条 · 义务](行为规范001.lean#L1095) · [第 36 条 · 义务](行为规范001.lean#L1099) · [第 37 条 · 县级以上职责](条文补录701.lean#L1704) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L961) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 40 条 · 单类引用要求核对](条文补录5201.lean#L702) · [第 41 条 · 并列义务](条文补录402.lean#L327) · [第 42 条 · 义务](行为规范001.lean#L1103) · [第 43 条 · 义务](行为规范001.lean#L1107) · [第 44 条 · 适用语境与履行义务](条文补录13801.lean#L436) · [第 45 条 · 条件授权分支核对](条文补录3701.lean#L684) · [第 47 条 · 禁止](行为规范001.lean#L1111) · [第 48 条 · 义务](行为规范001.lean#L1115) · [第 49 条 · 条件许可行为](条文补录901.lean#L1507) · [第 50 条 · 义务](行为规范001.lean#L1119) · [第 51 条 · 义务](行为规范001.lean#L1123) · [第 52 条 · 义务](行为规范001.lean#L1127) · [第 53 条 · 层级履行核对](条文补录4701.lean#L148) · [第 54 条 · 条件义务](条文补录402.lean#L340) · [第 55 条 · 普遍禁止](条文补录701.lean#L1717) · [第 56 条 · 义务](行为规范001.lean#L1131) · [第 57 条 · 义务](行为规范001.lean#L1135) · [第 58 条 · 组织活动](条文补录1701.lean#L337) · [第 59 条 · 义务](行为规范001.lean#L1139) · [第 60 条 · 义务](行为规范001.lean#L1143) · [第 61 条 · 义务](行为规范001.lean#L1147) · [第 62 条 · 履行时间限定核对](条文补录6201.lean#L202) · [第 65 条 · 处罚条件及认定核对](条文补录13701.lean#L857) · [第 66 条 · 责令事项核对](条文补录2601.lean#L376) · [第 67 条 · 施行日](条文补录14201.lean#L1345) |
| [黑龙江省耕地保护条例](原文/黑龙江省耕地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5) | 61 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L354) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L376) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L176) · [第 4 条 · 原则适用核对](条文补录3801.lean#L390) · [第 5 条 · 并列义务](条文补录402.lean#L353) · [第 6 条 · 职责分工事项](条文补录801.lean#L956) · [第 7 条 · 县级以上职责](条文补录701.lean#L1730) · [第 10 条 · 加强工作](条文补录1701.lean#L350) · [第 11 条 · 义务](行为规范006.lean#L151) · [第 12 条 · 阶段义务](条文补录501.lean#L1016) · [第 13 条 · 指定主体共同办理的核对](条文补录13901.lean#L418) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L717) · [第 15 条 · 分工和事项分别核对](条文补录6801.lean#L265) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 17 条 · 义务](行为规范006.lean#L155) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L364) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L1004) · [第 20 条 · 义务](行为规范006.lean#L159) · [第 21 条 · 分句条件义务](条文补录601.lean#L1730) · [第 22 条 · 义务](行为规范006.lean#L163) · [第 23 条 · 义务](行为规范006.lean#L167) · [第 24 条 · 义务](行为规范006.lean#L171) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 26 条 · 义务](行为规范006.lean#L175) · [第 27 条 · 义务与禁止](条文补录601.lean#L1743) · [第 28 条 · 义务](行为规范006.lean#L179) · [第 29 条 · 及时办理](条文补录1201.lean#L1391) · [第 30 条 · 会同办理](条文补录1201.lean#L1404) · [第 31 条 · 标准规范核对](条文补录1401.lean#L715) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L1756) · [第 34 条 · 并列行为核对](条文补录2301.lean#L530) · [第 35 条 · 义务](行为规范006.lean#L183) · [第 36 条 · 义务](行为规范006.lean#L187) · [第 37 条 · 义务](行为规范006.lean#L191) · [第 38 条 · 义务](行为规范006.lean#L195) · [第 39 条 · 义务](行为规范006.lean#L199) · [第 40 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L138) · [第 41 条 · 义务](行为规范006.lean#L203) · [第 42 条 · 义务](行为规范006.lean#L207) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 44 条 · 行动合法性核对](条文补录2501.lean#L637) · [第 45 条 · 两类引用要求核对](条文补录5201.lean#L732) · [第 46 条 · 当时履责分支核对](条文补录3701.lean#L698) · [第 47 条 · 义务](行为规范006.lean#L211) · [第 48 条 · 义务和义务分句分别核对](条文补录10301.lean#L252) · [第 49 条 · 义务](行为规范006.lean#L215) · [第 50 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 51 条 · 县级以上职责](条文补录701.lean#L1743) · [第 52 条 · 清单许可适用](条文补录2001.lean#L377) · [第 53 条 · 两项义务分句核对](条文补录4901.lean#L165) · [第 54 条 · 责任转致核对](条文补录3301.lean#L460) · [第 55 条 · 任一情形](条文补录003.lean#L371) · [第 56 条 · 任一情形](条文补录003.lean#L390) · [第 58 条 · 责令事项及前提核对](条文补录13701.lean#L875) · [第 60 条 · 责令事项及前提核对](条文补录13701.lean#L893) · [第 61 条 · 施行日](条文补录003.lean#L406) |
| [黑龙江省航道管理条例](原文/黑龙江省航道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04f94b176e4) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1151) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L347) · [第 3 条 · 义务](行为规范006.lean#L222) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L280) · [第 5 条 · 办理事项与权限核对](条文补录9801.lean#L318) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L550) · [第 7 条 · 义务和义务分句分别核对](条文补录10301.lean#L268) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L1769) · [第 9 条 · 并列行为核对](条文补录2301.lean#L544) · [第 10 条 · 义务事项明示除外核对](条文补录8601.lean#L83) · [第 11 条 · 规定要求核对](条文补录1401.lean#L728) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 13 条 · 义务](行为规范006.lean#L226) · [第 14 条 · 两项禁止](条文补录601.lean#L1782) · [第 15 条 · 制定编制主体](条文补录2201.lean#L870) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L341) · [第 19 条 · 分句条件义务](条文补录601.lean#L1795) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L1112) · [第 21 条 · 单项禁止记录核对](条文补录10101.lean#L352) · [第 22 条 · 及时办理](条文补录1201.lean#L1417) · [第 23 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 24 条 · 义务](行为规范006.lean#L230) · [第 25 条 · 如实提供](条文补录1201.lean#L1430) · [第 26 条 · 罚款区间](条文补录003.lean#L419) · [第 27 条 · 罚款区间](数值规则.lean#L1265) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L166) · [第 29 条 · 法律行政法规转致](条文补录1001.lean#L702) · [第 31 条 · 施行日](条文补录14201.lean#L1373) |
| [黑龙江省节约用水条例](原文/黑龙江省节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1166) · [第 2 条 · 地域和事项](条文补录302.lean#L901) · [第 3 条 · 并列原则核对](条文补录1401.lean#L741) · [第 4 条 · 义务](行为规范006.lean#L237) · [第 5 条 · 直接负责事项](条文补录801.lean#L971) · [第 6 条 · 义务](行为规范006.lean#L241) · [第 7 条 · 及时办理](条文补录1201.lean#L1443) · [第 8 条 · 县级以上职责](条文补录701.lean#L1756) · [第 9 条 · 义务](行为规范006.lean#L245) · [第 10 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L212) · [第 11 条 · 义务](行为规范006.lean#L249) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L565) · [第 13 条 · 条件义务](条文补录402.lean#L366) · [第 14 条 · 义务](行为规范006.lean#L253) · [第 15 条 · 义务](行为规范006.lean#L257) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L206) · [第 17 条 · 义务](行为规范006.lean#L261) · [第 18 条 · 义务](行为规范006.lean#L265) · [第 19 条 · 义务](行为规范006.lean#L269) · [第 20 条 · 义务](行为规范006.lean#L273) · [第 21 条 · 义务](行为规范006.lean#L277) · [第 22 条 · 义务](行为规范006.lean#L281) · [第 23 条 · 义务](行为规范006.lean#L285) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L580) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L792) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L1020) · [第 27 条 · 制定文件](条文补录1601.lean#L805) · [第 28 条 · 义务](行为规范006.lean#L289) · [第 29 条 · 鼓励事项](条文补录1501.lean#L852) · [第 30 条 · 履行方式限定核对](条文补录6201.lean#L218) · [第 31 条 · 义务](行为规范006.lean#L293) · [第 32 条 · 义务](行为规范006.lean#L297) · [第 33 条 · 并列三项任务](条文补录1101.lean#L741) · [第 34 条 · 义务](行为规范006.lean#L301) · [第 35 条 · 许可条件与依据](条文补录2101.lean#L974) · [第 37 条 · 义务](行为规范006.lean#L305) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L818) · [第 39 条 · 义务](行为规范006.lean#L309) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L417) · [第 41 条 · 处分对象及认定核对](条文补录13701.lean#L911) · [第 42 条 · 罚款区间](条文补录003.lean#L436) · [第 43 条 · 罚款区间](数值规则.lean#L1278) · [第 44 条 · 罚款区间](条文补录003.lean#L449) · [第 45 条 · 罚款区间](条文补录003.lean#L463) · [第 46 条 · 任一情形](条文补录003.lean#L476) · [第 48 条 · 另有规定转致核对](条文补录3301.lean#L474) · [第 50 条 · 施行日](条文补录003.lean#L491) |
| [黑龙江省节约能源条例](原文/黑龙江省节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1181) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L177) · [第 3 条 · 并列原则核对](条文补录1401.lean#L754) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L907) · [第 5 条 · 义务](行为规范006.lean#L316) · [第 6 条 · 义务](行为规范006.lean#L320) · [第 7 条 · 义务](行为规范006.lean#L324) · [第 8 条 · 义务](行为规范006.lean#L328) · [第 9 条 · 义务](行为规范006.lean#L332) · [第 10 条 · 义务](行为规范006.lean#L336) · [第 11 条 · 义务](行为规范006.lean#L340) · [第 12 条 · 会同办理许可核对](条文补录4401.lean#L92) · [第 13 条 · 义务](行为规范006.lean#L344) · [第 15 条 · 制定编制主体](条文补录2201.lean#L883) · [第 16 条 · 两项措施逐项核对](条文补录10401.lean#L259) · [第 17 条 · 会同机构与办理环节](条文补录7501.lean#L86) · [第 18 条 · 义务](行为规范006.lean#L348) · [第 21 条 · 义务](行为规范006.lean#L352) · [第 22 条 · 并列四项任务](条文补录1101.lean#L754) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 25 条 · 义务](行为规范006.lean#L356) · [第 26 条 · 鼓励事项](条文补录1501.lean#L866) · [第 27 条 · 分句条件义务](条文补录601.lean#L1808) · [第 28 条 · 义务](行为规范006.lean#L360) · [第 29 条 · 条件禁止](条文补录402.lean#L379) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L701) · [第 31 条 · 义务](行为规范006.lean#L364) · [第 32 条 · 分句条件禁止](条文补录601.lean#L1821) · [第 33 条 · 并列行为核对](条文补录2301.lean#L558) · [第 34 条 · 加强工作](条文补录1701.lean#L363) · [第 35 条 · 义务](行为规范006.lean#L368) · [第 36 条 · 办理管理主体](条文补录2201.lean#L896) · [第 37 条 · 适用语境与履行义务](条文补录13801.lean#L453) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 39 条 · 义务](行为规范006.lean#L372) · [第 40 条 · 义务](行为规范006.lean#L376) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 45 条 · 义务](行为规范006.lean#L380) · [第 46 条 · 义务](行为规范006.lean#L384) · [第 47 条 · 义务](行为规范006.lean#L388) · [第 48 条 · 制度运行与推行核对](条文补录7201.lean#L221) · [第 49 条 · 义务](行为规范006.lean#L392) · [第 50 条 · 义务](行为规范006.lean#L396) · [第 51 条 · 义务](行为规范006.lean#L400) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 53 条 · 义务](行为规范006.lean#L404) · [第 54 条 · 义务](行为规范006.lean#L408) · [第 55 条 · 义务](行为规范006.lean#L412) · [第 56 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [第 57 条 · 村居委员会职责](条文补录701.lean#L1769) · [第 58 条 · 直接禁止行为](条文补录1301.lean#L1118) · [第 59 条 · 正向行为及其限定核对](条文补录7601.lean#L1036) · [第 60 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 61 条 · 许可条件与完整事项](条文补录2101.lean#L987) · [第 62 条 · 选项和选项分句分别核对](条文补录10301.lean#L284) · [第 63 条 · 鼓励与支持事项](条文补录1501.lean#L880) · [第 64 条 · 鼓励支持职责核对](条文补录2801.lean#L507) · [第 65 条 · 罚款区间](数值规则.lean#L1291) · [第 66 条 · 限期指令核对](条文补录2601.lean#L390) · [第 67 条 · 罚款区间](条文补录003.lean#L504) · [第 68 条 · 罚款区间](条文补录003.lean#L517) · [第 69 条 · 罚款区间](条文补录003.lean#L531) · [第 70 条 · 追责前提及认定核对](条文补录13701.lean#L929) · [第 71 条 · 法律行政法规转致](条文补录1001.lean#L715) · [第 72 条 · 施行日](条文补录14201.lean#L1390) |
| [黑龙江省行政执法与监督条例](原文/黑龙江省行政执法与监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L372) · [第 2 条 · 地域和事项](条文补录302.lean#L917) · [第 3 条 · 并列原则核对](条文补录1401.lean#L767) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L295) · [第 5 条 · 义务](行为规范006.lean#L419) · [第 6 条 · 义务](行为规范006.lean#L423) · [第 7 条 · 义务](行为规范006.lean#L427) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L923) · [第 9 条 · 义务](行为规范006.lean#L431) · [第 10 条 · 义务](行为规范006.lean#L435) · [第 11 条 · 义务](行为规范006.lean#L439) · [第 12 条 · 义务](行为规范006.lean#L443) · [第 13 条 · 履行方式限定核对](条文补录6201.lean#L234) · [第 14 条 · 任一情形](条文补录003.lean#L544) · [第 15 条 · 阶段义务](条文补录501.lean#L1029) · [第 17 条 · 条件下的两项义务](条文补录602.lean#L14) · [第 18 条 · 期限余量](数值规则.lean#L1304) · [第 19 条 · 义务](行为规范006.lean#L447) · [第 20 条 · 义务](行为规范006.lean#L451) · [第 21 条 · 义务](行为规范006.lean#L455) · [第 22 条 · 条件义务](条文补录402.lean#L392) · [第 23 条 · 条件义务](条文补录402.lean#L405) · [第 24 条 · 列举禁令的行为命中](条文补录12801.lean#L165) · [第 25 条 · 义务](行为规范006.lean#L459) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L1132) · [第 27 条 · 义务](行为规范006.lean#L463) · [第 28 条 · 决定审批主体](条文补录2201.lean#L909) · [第 29 条 · 清单职责适用](条文补录2001.lean#L391) · [第 30 条 · 义务](行为规范006.lean#L467) · [第 32 条 · 义务](行为规范006.lean#L471) · [第 33 条 · 条件许可行为](条文补录901.lean#L1520) · [第 34 条 · 分工和事项分别核对](条文补录6801.lean#L310) · [第 36 条 · 主体许可行为](条文补录901.lean#L1533) · [第 37 条 · 分句条件义务](条文补录602.lean#L27) · [第 38 条 · 及时办理](条文补录1201.lean#L1456) · [第 39 条 · 机关承办候选逐项核对](条文补录6601.lean#L202) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L431) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L445) · [第 42 条 · 定义的属类与限定语核对](条文补录7301.lean#L191) · [第 43 条 · 施行日](条文补录14201.lean#L1404) |
| [黑龙江省规范行政许可条例](原文/黑龙江省规范行政许可条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1196) · [第 2 条 · 地域和事项](条文补录302.lean#L933) · [第 3 条 · 分工和事项分别核对](条文补录6801.lean#L325) · [第 4 条 · 并列原则核对](条文补录1401.lean#L780) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L1131) · [第 6 条 · 听取职责核对](条文补录2801.lean#L520) · [第 7 条 · 列举禁令的行为命中](条文补录12801.lean#L182) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 9 条 · 分项义务](条文补录302.lean#L949) · [第 10 条 · 列举禁令的行为命中](条文补录12801.lean#L199) · [第 11 条 · 义务](行为规范006.lean#L478) · [第 12 条 · 义务](行为规范006.lean#L482) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L380) · [第 14 条 · 日数余量](条文补录003.lean#L560) · [第 15 条 · 义务](行为规范006.lean#L486) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L714) · [第 18 条 · 义务](行为规范006.lean#L490) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L939) · [第 22 条 · 义务](行为规范006.lean#L494) · [第 23 条 · 并列行为核对](条文补录2301.lean#L572) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L1000) · [第 25 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L120) · [第 26 条 · 条件义务](条文补录402.lean#L418) · [第 27 条 · 条件义务](条文补录402.lean#L431) · [第 28 条 · 条件义务](条文补录402.lean#L444) · [第 29 条 · 分句条件义务](条文补录602.lean#L40) · [第 30 条 · 日数余量](条文补录003.lean#L573) · [第 31 条 · 日数余量](条文补录003.lean#L586) · [第 32 条 · 条件下的两项义务](条文补录602.lean#L53) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L1052) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1183) · [第 35 条 · 禁止](行为规范006.lean#L498) · [第 36 条 · 并列义务](条文补录402.lean#L457) · [第 37 条 · 分句条件义务](条文补录602.lean#L66) · [第 39 条 · 单类引用要求核对](条文补录5201.lean#L747) · [第 40 条 · 逐项履行和适用性核对](条文补录7901.lean#L135) · [第 41 条 · 义务](行为规范006.lean#L502) · [第 42 条 · 主体许可行为](条文补录901.lean#L1546) · [第 43 条 · 义务](行为规范006.lean#L506) · [第 44 条 · 任一情形](条文补录003.lean#L601) · [第 45 条 · 经准许或通过后的事项时序](条文补录11201.lean#L84) · [第 46 条 · 期限余量](数值规则.lean#L1318) · [第 47 条 · 义务](行为规范006.lean#L510) · [第 48 条 · 主体许可行为](条文补录901.lean#L1559) · [第 49 条 · 义务](行为规范006.lean#L514) · [第 50 条 · 授权范围和办理记录](条文补录10901.lean#L335) · [第 51 条 · 按项核对审议与决定事项](条文补录9301.lean#L658) · [第 53 条 · 并列义务](条文补录402.lean#L470) · [第 54 条 · 主体权利行使](条文补录901.lean#L1572) · [第 55 条 · 义务](行为规范006.lean#L518) · [第 56 条 · 另有规定转致核对](条文补录3301.lean#L488) · [第 58 条 · 分句条件义务](条文补录602.lean#L79) · [第 59 条 · 义务](行为规范006.lean#L522) · [第 60 条 · 任一情形](条文补录003.lean#L621) · [第 61 条 · 列举情形择一核对](条文补录4201.lean#L459) · [第 62 条 · 列举情形择一核对](条文补录4201.lean#L473) · [第 63 条 · 机关承办候选逐项核对](条文补录6601.lean#L218) · [第 64 条 · 任一情形](条文补录003.lean#L639) · [第 65 条 · 任一情形](条文补录003.lean#L659) · [第 66 条 · 列举情形择一核对](条文补录4201.lean#L487) · [第 67 条 · 任一情形](条文补录003.lean#L679) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 69 条 · 列举情形择一核对](条文补录4201.lean#L501) · [第 70 条 · 追责前提及认定核对](条文补录13701.lean#L947) · [第 71 条 · 任一情形](条文补录003.lean#L695) · [第 74 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 76 条 · 施行日](条文补录14201.lean#L1418) |
| [黑龙江省调解条例](原文/黑龙江省调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a) | 65 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L390) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L236) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L206) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L113) · [第 5 条 · 义务](行为规范006.lean#L529) · [第 6 条 · 义务](行为规范006.lean#L533) · [第 7 条 · 直接负责事项](条文补录801.lean#L986) · [第 8 条 · 义务](行为规范006.lean#L537) · [第 9 条 · 并列公开核对](条文补录2301.lean#L586) · [第 10 条 · 条件禁止](条文补录402.lean#L483) · [第 11 条 · 分句条件义务](条文补录602.lean#L92) · [第 12 条 · 并列两项任务](条文补录1101.lean#L767) · [第 13 条 · 义务](行为规范006.lean#L541) · [第 14 条 · 定义的属类与限定语核对](条文补录7301.lean#L221) · [第 15 条 · 村居委员会职责](条文补录701.lean#L1782) · [第 17 条 · 日数余量](条文补录003.lean#L712) · [第 18 条 · 义务](行为规范006.lean#L545) · [第 19 条 · 定义的属类与限定语核对](条文补录7301.lean#L236) · [第 20 条 · 义务](行为规范006.lean#L549) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L1013) · [第 22 条 · 义务](行为规范006.lean#L553) · [第 23 条 · 分项义务](条文补录302.lean#L969) · [第 24 条 · 分句条件义务](条文补录602.lean#L105) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1196) · [第 26 条 · 定义的属类与限定语核对](条文补录7301.lean#L251) · [第 27 条 · 义务](行为规范006.lean#L557) · [第 28 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L159) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L1026) · [第 30 条 · 分句条件义务](条文补录602.lean#L118) · [第 31 条 · 事前授权分支核对](条文补录3701.lean#L712) · [第 32 条 · 定义的属类与限定语核对](条文补录7301.lean#L266) · [第 33 条 · 条件义务](条文补录402.lean#L496) · [第 34 条 · 健全或完善事项](条文补录1601.lean#L831) · [第 35 条 · 可选委托、授权及邀请](条文补录3101.lean#L754) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L768) · [第 37 条 · 依指定依据办理](条文补录1201.lean#L1469) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L895) · [第 39 条 · 主体许可行为](条文补录901.lean#L1585) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L727) · [第 41 条 · 禁止行为](条文补录003.lean#L725) · [第 42 条 · 义务和义务分句分别核对](条文补录10301.lean#L300) · [第 43 条 · 及时办理](条文补录1201.lean#L1482) · [第 44 条 · 登记备案要求](条文补录2401.lean#L388) · [第 45 条 · 期限余量](数值规则.lean#L1333) · [第 46 条 · 条件义务](条文补录402.lean#L509) · [第 47 条 · 登记备案要求](条文补录2401.lean#L401) · [第 48 条 · 逐项可选行为核对](条文补录7901.lean#L154) · [第 50 条 · 条件许可行为](条文补录901.lean#L1598) · [第 53 条 · 任一情形](条文补录003.lean#L746) · [第 54 条 · 如实提供](条文补录1201.lean#L1495) · [第 55 条 · 触发事实下的可选路径记录](条文补录12301.lean#L30) · [第 56 条 · 并列行为核对](条文补录2301.lean#L600) · [第 57 条 · 日数余量](条文补录003.lean#L765) · [第 58 条 · 义务](行为规范006.lean#L561) · [第 59 条 · 主体许可行为](条文补录901.lean#L1611) · [第 61 条 · 鼓励事项](条文补录1501.lean#L894) · [第 62 条 · 应为事项正反记录核对](条文补录9701.lean#L1152) · [第 63 条 · 分项义务](条文补录302.lean#L989) · [第 64 条 · 责令事项及前提核对](条文补录13701.lean#L965) · [第 65 条 · 施行日](条文补录003.lean#L781) |
| [黑龙江省边境管理条例](原文/黑龙江省边境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1211) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L404) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L296) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L844) · [第 7 条 · 义务](行为规范006.lean#L568) · [第 8 条 · 擅自行为限制](条文补录1301.lean#L1209) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L1222) · [第 10 条 · 单项禁止记录核对](条文补录10101.lean#L372) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L1235) · [第 13 条 · 及时办理](条文补录1201.lean#L1508) · [第 14 条 · 须事先取得批准](条文补录1301.lean#L1248) · [第 15 条 · 普遍禁止](条文补录701.lean#L1795) · [第 16 条 · 条件义务](条文补录402.lean#L522) · [第 17 条 · 明示途径核对](条文补录2701.lean#L740) · [第 20 条 · 义务](行为规范006.lean#L572) · [第 21 条 · 普遍禁止](条文补录701.lean#L1808) · [第 23 条 · 分句条件义务](条文补录602.lean#L131) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1261) · [第 25 条 · 组织活动](条文补录1701.lean#L376) · [第 26 条 · 并列行为核对](条文补录2301.lean#L614) · [第 27 条 · 统筹职责核对](条文补录2801.lean#L533) · [第 28 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L232) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L1172) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L913) · [第 31 条 · 义务](行为规范006.lean#L576) · [第 32 条 · 与字限定与同案行为核对](条文补录8101.lean#L341) · [第 33 条 · 条件义务](条文补录402.lean#L535) · [第 34 条 · 罚款区间](条文补录003.lean#L794) · [第 35 条 · 罚款区间](条文补录003.lean#L807) · [第 37 条 · 罚款区间](条文补录003.lean#L820) · [第 38 条 · 罚款区间](数值规则.lean#L1346) · [第 40 条 · 罚款区间](条文补录003.lean#L833) · [第 41 条 · 罚款区间](条文补录003.lean#L846) · [第 42 条 · 任一情形](条文补录003.lean#L863) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 44 条 · 完整前件与适用依据分支](条文补录13201.lean#L266) · [第 45 条 · 施行日](条文补录14202.lean#L14) |
| [黑龙江省道路交通安全条例](原文/黑龙江省道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83) | 157 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1226) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L418) · [第 3 条 · 义务](行为规范006.lean#L583) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L470) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L1274) · [第 6 条 · 义务](行为规范006.lean#L587) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L487) · [第 8 条 · 义务](行为规范006.lean#L591) · [第 9 条 · 并列义务](条文补录402.lean#L548) · [第 11 条 · 直接负责事项](条文补录801.lean#L1001) · [第 12 条 · 义务](行为规范006.lean#L595) · [第 13 条 · 义务](行为规范006.lean#L599) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L857) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L595) · [第 22 条 · 禁止](行为规范006.lean#L603) · [第 23 条 · 分项义务](条文补录302.lean#L1012) · [第 24 条 · 日数余量](条文补录003.lean#L881) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L663) · [第 26 条 · 义务](行为规范006.lean#L607) · [第 27 条 · 义务](行为规范006.lean#L611) · [第 28 条 · 分项义务](条文补录302.lean#L1029) · [第 30 条 · 分项义务](条文补录302.lean#L1052) · [第 31 条 · 适用语境与履行义务](条文补录13801.lean#L504) · [第 32 条 · 禁止](行为规范006.lean#L615) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L1287) · [第 34 条 · 规定要求核对](条文补录1401.lean#L793) · [第 35 条 · 条件义务](条文补录402.lean#L561) · [第 37 条 · 日数余量](条文补录003.lean#L895) · [第 39 条 · 期限余量](数值规则.lean#L1359) · [第 41 条 · 擅自行为限制](条文补录1301.lean#L1300) · [第 42 条 · 日数余量](条文补录003.lean#L909) · [第 44 条 · 当时履责分支核对](条文补录3701.lean#L726) · [第 46 条 · 条件义务](条文补录402.lean#L574) · [第 47 条 · 及时办理](条文补录1201.lean#L1521) · [第 49 条 · 条件义务](条文补录402.lean#L587) · [第 50 条 · 条件义务](条文补录402.lean#L600) · [第 51 条 · 并列行为核对](条文补录2301.lean#L628) · [第 52 条 · 禁止](行为规范006.lean#L619) · [第 53 条 · 条件履责分支核对](条文补录3701.lean#L740) · [第 54 条 · 普遍禁止](条文补录701.lean#L1821) · [第 55 条 · 并列行为核对](条文补录2301.lean#L642) · [第 57 条 · 直接禁止行为](条文补录1301.lean#L1313) · [第 58 条 · 直接禁止行为](条文补录1301.lean#L1326) · [第 59 条 · 义务](行为规范006.lean#L623) · [第 60 条 · 数量下限](条文补录101.lean#L1469) · [第 61 条 · 按项核对办理要求](条文补录9301.lean#L675) · [第 62 条 · 鼓励事项](条文补录1501.lean#L908) · [第 64 条 · 按明文援引核对办理](条文补录9401.lean#L392) · [第 66 条 · 分句条件义务](条文补录602.lean#L144) · [第 68 条 · 日数余量](条文补录003.lean#L922) · [第 70 条 · 主语或事项与履行记录](条文补录10701.lean#L932) · [第 71 条 · 事项发生阶段核对](条文补录7001.lean#L356) · [第 72 条 · 按项核对办理要求](条文补录9301.lean#L692) · [第 73 条 · 事项发生阶段核对](条文补录7001.lean#L371) · [第 74 条 · 分项义务](条文补录302.lean#L1070) · [第 75 条 · 直接禁止行为](条文补录1301.lean#L1339) · [第 76 条 · 条件履责分支核对](条文补录3701.lean#L754) · [第 77 条 · 列举前两项分别核对](条文补录6101.lean#L198) · [第 78 条 · 义务限定核对·依据或标准](条文补录10001.lean#L180) · [第 79 条 · 阶段义务](条文补录501.lean#L1042) · [第 80 条 · 阶段禁止](条文补录501.lean#L1055) · [第 81 条 · 条件履责分支核对](条文补录3701.lean#L768) · [第 82 条 · 阶段义务](条文补录501.lean#L1068) · [第 83 条 · 条件义务](条文补录402.lean#L613) · [第 84 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1068) · [第 85 条 · 条件下的义务与禁止](条文补录602.lean#L157) · [第 86 条 · 分句条件义务](条文补录602.lean#L170) · [第 87 条 · 分项义务](条文补录302.lean#L1090) · [第 88 条 · 分项义务](条文补录302.lean#L1111) · [第 89 条 · 分项义务](条文补录302.lean#L1129) · [第 90 条 · 条件义务](条文补录402.lean#L626) · [第 91 条 · 正向行为及其限定核对](条文补录7601.lean#L1084) · [第 92 条 · 分项义务](条文补录302.lean#L1147) · [第 93 条 · 直接禁止行为](条文补录1301.lean#L1352) · [第 95 条 · 阶段义务](条文补录501.lean#L1081) · [第 96 条 · 分项义务](条文补录302.lean#L1167) · [第 97 条 · 分项义务](条文补录302.lean#L1190) · [第 98 条 · 直接禁止行为](条文补录1301.lean#L1365) · [第 99 条 · 阶段义务](条文补录501.lean#L1094) · [第 100 条 · 应为事项正反记录核对](条文补录9701.lean#L1192) · [第 103 条 · 阶段义务](条文补录501.lean#L1107) · [第 105 条 · 义务](行为规范006.lean#L627) · [第 106 条 · 及时办理](条文补录1201.lean#L1534) · [第 107 条 · 阶段义务](条文补录501.lean#L1120) · [第 114 条 · 任一情形](条文补录003.lean#L936) · [第 115 条 · 数量上限](条文补录101.lean#L1484) · [第 116 条 · 日数余量](条文补录003.lean#L953) · [第 117 条 · 日数余量](条文补录003.lean#L967) · [第 118 条 · 同案履行及禁止核对](条文补录6001.lean#L610) · [第 120 条 · 立即办理](条文补录1201.lean#L1547) · [第 121 条 · 阶段义务](条文补录501.lean#L1133) · [第 122 条 · 日数余量](条文补录003.lean#L981) · [第 126 条 · 两项禁止](条文补录602.lean#L183) · [第 127 条 · 义务](行为规范006.lean#L631) · [第 129 条 · 立即办理](条文补录1201.lean#L1560) · [第 130 条 · 列举情形之一](条文补录302.lean#L1210) · [第 131 条 · 条件许可行为](条文补录901.lean#L1624) · [第 134 条 · 列举情形之一](条文补录302.lean#L1236) · [第 136 条 · 按参照援引核对办理](条文补录9401.lean#L411) · [第 137 条 · 任一情形](条文补录003.lean#L994) · [第 139 条 · 处罚条件及认定核对](条文补录13701.lean#L983) · [第 144 条 · 任一情形](条文补录003.lean#L1009) · [第 145 条 · 列举情形之一](条文补录302.lean#L1265) · [第 157 条 · 施行日](条文补录14202.lean#L42) |
| [黑龙江省道路运输条例](原文/黑龙江省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12) | 88 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1241) · [第 2 条 · 地域和事项](条文补录302.lean#L1286) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L311) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 5 条 · 县级以上职责](条文补录702.lean#L14) · [第 6 条 · 义务](行为规范006.lean#L638) · [第 7 条 · 义务](行为规范006.lean#L642) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L1052) · [第 9 条 · 义务](行为规范006.lean#L646) · [第 10 条 · 两项禁止](条文补录602.lean#L196) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L950) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L782) · [第 13 条 · 义务](行为规范006.lean#L650) · [第 14 条 · 会同职责核对](条文补录2801.lean#L546) · [第 15 条 · 义务](行为规范006.lean#L654) · [第 16 条 · 并列行为核对](条文补录2301.lean#L656) · [第 17 条 · 义务](行为规范006.lean#L658) · [第 18 条 · 按参照援引核对办理](条文补录9401.lean#L430) · [第 19 条 · 与字限定与同案行为核对](条文补录8101.lean#L356) · [第 20 条 · 义务](行为规范006.lean#L662) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L363) · [第 22 条 · 条件下的义务与禁止](条文补录602.lean#L209) · [第 25 条 · 分项义务](条文补录302.lean#L1305) · [第 26 条 · 分项义务](条文补录302.lean#L1326) · [第 27 条 · 义务](行为规范006.lean#L666) · [第 28 条 · 义务](行为规范006.lean#L670) · [第 29 条 · 义务](行为规范006.lean#L674) · [第 30 条 · 禁止行为](条文补录003.lean#L1026) · [第 32 条 · 义务](行为规范006.lean#L678) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L796) · [第 36 条 · 明示并列义务同案核对](条文补录8801.lean#L43) · [第 37 条 · 条件下的两项义务](条文补录602.lean#L222) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L1212) · [第 40 条 · 列举前两项分别核对](条文补录6101.lean#L215) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L1100) · [第 42 条 · 先义务后禁止分句核对](条文补录4901.lean#L182) · [第 43 条 · 义务](行为规范006.lean#L682) · [第 44 条 · 并列行为核对](条文补录2301.lean#L670) · [第 45 条 · 义务](行为规范006.lean#L686) · [第 46 条 · 禁止](行为规范006.lean#L690) · [第 47 条 · 阶段义务](条文补录501.lean#L1146) · [第 48 条 · 义务](行为规范006.lean#L694) · [第 49 条 · 公示公开要求](条文补录2401.lean#L414) · [第 50 条 · 同案履行及禁止核对](条文补录6001.lean#L625) · [第 51 条 · 日数余量](条文补录003.lean#L1044) · [第 52 条 · 分项义务](条文补录302.lean#L1350) · [第 53 条 · 分项禁止](条文补录302.lean#L1372) · [第 54 条 · 逐项履行核对](条文补录4301.lean#L396) · [第 55 条 · 义务](行为规范006.lean#L698) · [第 57 条 · 义务](行为规范006.lean#L702) · [第 58 条 · 依指定依据办理](条文补录1201.lean#L1573) · [第 59 条 · 条件禁止](条文补录402.lean#L639) · [第 60 条 · 义务](行为规范006.lean#L706) · [第 61 条 · 禁止行为](条文补录003.lean#L1058) · [第 62 条 · 义务](行为规范006.lean#L710) · [第 63 条 · 义务](行为规范006.lean#L714) · [第 64 条 · 义务](行为规范006.lean#L718) · [第 65 条 · 义务](行为规范006.lean#L722) · [第 66 条 · 义务](行为规范006.lean#L726) · [第 67 条 · 并列行为核对](条文补录2301.lean#L684) · [第 68 条 · 义务](行为规范006.lean#L730) · [第 69 条 · 并列行为核对](条文补录2301.lean#L698) · [第 70 条 · 任一情形](条文补录003.lean#L1076) · [第 71 条 · 责令事项核对](条文补录2601.lean#L404) · [第 72 条 · 明示承办与办理环节](条文补录6501.lean#L714) · [第 73 条 · 罚款区间](条文补录003.lean#L1096) · [第 74 条 · 罚款区间](数值规则.lean#L1373) · [第 75 条 · 处罚条件及认定核对](条文补录13701.lean#L1001) · [第 76 条 · 任一情形](条文补录003.lean#L1111) · [第 77 条 · 责令事项核对](条文补录2601.lean#L418) · [第 78 条 · 任一情形](条文补录003.lean#L1127) · [第 79 条 · 责令事项核对](条文补录2601.lean#L432) · [第 80 条 · 责令事项核对](条文补录2601.lean#L446) · [第 81 条 · 限期指令核对](条文补录2601.lean#L460) · [第 82 条 · 任一情形](条文补录003.lean#L1142) · [第 83 条 · 任一情形](条文补录003.lean#L1160) · [第 84 条 · 任一情形](条文补录003.lean#L1177) · [第 85 条 · 法律行政法规转致](条文补录1001.lean#L754) · [第 86 条 · 分项释义同一对象核对](条文补录9201.lean#L71) · [第 87 条 · 另有规定转致核对](条文补录3301.lean#L502) · [第 88 条 · 施行日](条文补录14202.lean#L56) |
| [黑龙江省遗体和眼角膜捐献条例](原文/黑龙江省遗体和眼角膜捐献条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280) | 39 | [第 3 条 · 并列原则核对](条文补录1401.lean#L806) · [第 7 条 · 义务](行为规范006.lean#L737) · [第 15 条 · 期限余量](数值规则.lean#L1386) · [第 18 条 · 义务](行为规范006.lean#L741) · [第 22 条 · 同句分段核对义务与义务](条文补录13001.lean#L156) · [第 23 条 · 义务](行为规范006.lean#L745) · [第 25 条 · 义务](行为规范006.lean#L749) · [第 39 条 · 施行日](条文补录003.lean#L1194) |
| [黑龙江省邮政条例](原文/黑龙江省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be2ecdad33205) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1256) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L361) · [第 3 条 · 直接负责事项](条文补录801.lean#L1016) · [第 4 条 · 义务](行为规范006.lean#L756) · [第 5 条 · 义务](行为规范006.lean#L760) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 7 条 · 义务](行为规范006.lean#L764) · [第 8 条 · 阶段义务](条文补录501.lean#L1159) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L753) · [第 10 条 · 鼓励事项](条文补录1501.lean#L922) · [第 11 条 · 义务](行为规范006.lean#L768) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L762) · [第 13 条 · 分句条件禁止](条文补录602.lean#L235) · [第 14 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 15 条 · 义务](行为规范006.lean#L772) · [第 16 条 · 义务](行为规范006.lean#L776) · [第 17 条 · 义务](行为规范006.lean#L780) · [第 18 条 · 义务](行为规范006.lean#L784) · [第 19 条 · 标准规范核对](条文补录1401.lean#L819) · [第 21 条 · 义务](行为规范006.lean#L788) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L326) · [第 23 条 · 日数余量](条文补录003.lean#L1207) · [第 24 条 · 许可条件与依据](条文补录2101.lean#L1065) · [第 25 条 · 及时办理](条文补录1201.lean#L1586) · [第 26 条 · 义务](行为规范006.lean#L792) · [第 27 条 · 条件义务](条文补录402.lean#L652) · [第 28 条 · 期限余量](数值规则.lean#L1399) · [第 29 条 · 禁止行为](条文补录003.lean#L1223) · [第 31 条 · 批准或同意等前提](条文补录501.lean#L1172) · [第 32 条 · 规定要求核对](条文补录1401.lean#L832) · [第 33 条 · 鼓励事项](条文补录1501.lean#L936) · [第 34 条 · 阶段义务](条文补录501.lean#L1185) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L640) · [第 36 条 · 分项禁止](条文补录302.lean#L1391) · [第 38 条 · 并列两项任务](条文补录1101.lean#L780) · [第 39 条 · 逐项履行和适用性核对](条文补录7901.lean#L174) · [第 40 条 · 数量下限](条文补录101.lean#L1495) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L870) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L1078) · [第 47 条 · 依指定依据办理](条文补录1201.lean#L1599) · [第 48 条 · 义务](行为规范006.lean#L796) · [第 49 条 · 罚款区间](条文补录003.lean#L1245) · [第 50 条 · 任一情形](条文补录003.lean#L1258) · [第 51 条 · 任一情形](条文补录003.lean#L1273) · [第 52 条 · 处理依据转引核对](条文补录13701.lean#L1019) · [第 53 条 · 法律行政法规转致](条文补录1001.lean#L767) · [第 54 条 · 施行日](条文补录14202.lean#L70) |
| [黑龙江省野生动物保护条例](原文/黑龙江省野生动物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd) | 27 | [第 3 条 · 多项原则分项复核](条文补录5901.lean#L326) · [第 4 条 · 义务](行为规范006.lean#L803) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 6 条 · 义务](行为规范006.lean#L807) · [第 7 条 · 任一情形](条文补录003.lean#L1290) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L642) · [第 9 条 · 义务](行为规范006.lean#L811) · [第 10 条 · 义务](行为规范006.lean#L815) · [第 12 条 · 义务](行为规范006.lean#L819) · [第 13 条 · 制定编制主体](条文补录2201.lean#L922) · [第 17 条 · 任一情形](条文补录003.lean#L1307) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L449) · [第 21 条 · 并列义务](条文补录402.lean#L665) · [第 22 条 · 条件义务](条文补录402.lean#L678) · [第 25 条 · 罚款区间](数值规则.lean#L1412) · [第 26 条 · 已有规定转致核对](条文补录3301.lean#L516) |
| [黑龙江省野生药材资源保护条例](原文/黑龙江省野生药材资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732) | 36 | [第 6 条 · 义务](行为规范006.lean#L826) · [第 7 条 · 义务](行为规范006.lean#L830) · [第 8 条 · 义务](行为规范006.lean#L834) · [第 12 条 · 条件义务](条文补录402.lean#L691) · [第 17 条 · 条件义务](条文补录402.lean#L704) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L883) · [第 20 条 · 并列原则核对](条文补录1401.lean#L845) · [第 21 条 · 义务](行为规范006.lean#L838) · [第 22 条 · 义务](行为规范006.lean#L842) · [第 24 条 · 义务](行为规范006.lean#L846) · [第 25 条 · 义务](行为规范006.lean#L850) · [第 27 条 · 罚款区间](数值规则.lean#L1425) · [第 28 条 · 倍数罚款](条文补录101.lean#L1506) · [第 29 条 · 分句条件义务](条文补录602.lean#L248) · [第 30 条 · 处分对象及认定核对](条文补录13701.lean#L1037) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L780) |
| [黑龙江省防沙治沙条例](原文/黑龙江省防沙治沙条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179) | 45 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L432) · [第 5 条 · 层级职责核对](条文补录4701.lean#L163) · [第 6 条 · 条件下的两项义务](条文补录602.lean#L261) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L896) · [第 8 条 · 分句条件义务](条文补录602.lean#L274) · [第 9 条 · 义务](行为规范006.lean#L857) · [第 10 条 · 义务](行为规范006.lean#L861) · [第 11 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 12 条 · 规划方案核对](条文补录1401.lean#L858) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L968) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L1232) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1378) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1391) · [第 19 条 · 周期办理](条文补录1201.lean#L1612) · [第 20 条 · 条件下的两项义务](条文补录602.lean#L287) · [第 21 条 · 义务](行为规范006.lean#L865) · [第 22 条 · 义务](行为规范006.lean#L869) · [第 24 条 · 义务](行为规范006.lean#L873) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L655) · [第 26 条 · 县级以上职责](条文补录702.lean#L27) · [第 27 条 · 义务](行为规范006.lean#L877) · [第 29 条 · 办理程度核对](条文补录2501.lean#L676) · [第 32 条 · 各级职责](条文补录702.lean#L40) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L1252) · [第 34 条 · 依规办理核对](条文补录3801.lean#L446) · [第 35 条 · 事前手续条件分支](条文补录3501.lean#L111) · [第 36 条 · 并列措施记录核对](条文补录11101.lean#L29) · [第 37 条 · 办理程度核对](条文补录2501.lean#L689) · [第 38 条 · 制定文件](条文补录1601.lean#L909) · [第 39 条 · 分句条件义务](条文补录602.lean#L300) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 41 条 · 任一情形](条文补录003.lean#L1323) · [第 42 条 · 罚款上限](条文补录101.lean#L1521) · [第 43 条 · 分句条件义务](条文补录602.lean#L313) · [第 45 条 · 施行日](条文补录14202.lean#L84) |
| [黑龙江省防震减灾条例](原文/黑龙江省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb36ba7b7f03) | 54 | [第 2 条 · 地域和事项](条文补录302.lean#L1412) · [第 3 条 · 义务](行为规范006.lean#L884) · [第 5 条 · 办理管理主体](条文补录2201.lean#L935) · [第 6 条 · 义务](行为规范006.lean#L888) · [第 7 条 · 义务](行为规范006.lean#L892) · [第 8 条 · 义务](行为规范006.lean#L896) · [第 10 条 · 义务](行为规范006.lean#L900) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L1625) · [第 12 条 · 分句条件义务](条文补录602.lean#L326) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L435) · [第 17 条 · 义务](行为规范006.lean#L904) · [第 18 条 · 分项义务](条文补录302.lean#L1428) · [第 19 条 · 主体许可行为](条文补录901.lean#L1637) · [第 21 条 · 分工和事项分别核对](条文补录6801.lean#L340) · [第 23 条 · 义务](行为规范006.lean#L908) · [第 24 条 · 履行方式限定核对](条文补录6201.lean#L250) · [第 25 条 · 列举前两项分别核对](条文补录6101.lean#L232) · [第 26 条 · 义务](行为规范006.lean#L912) · [第 27 条 · 义务](行为规范006.lean#L916) · [第 28 条 · 支持事项](条文补录1501.lean#L950) · [第 29 条 · 并列两项任务](条文补录1101.lean#L793) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L922) · [第 31 条 · 义务](行为规范006.lean#L920) · [第 32 条 · 义务](行为规范006.lean#L924) · [第 33 条 · 义务](行为规范006.lean#L928) · [第 34 条 · 登记备案要求](条文补录2401.lean#L427) · [第 36 条 · 并列行为核对](条文补录2301.lean#L712) · [第 37 条 · 主体许可行为](条文补录901.lean#L1650) · [第 38 条 · 会同分工核对](条文补录4401.lean#L108) · [第 40 条 · 义务](行为规范006.lean#L932) · [第 41 条 · 义务](行为规范006.lean#L936) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L389) · [第 43 条 · 义务](行为规范006.lean#L940) · [第 45 条 · 义务](行为规范006.lean#L944) · [第 46 条 · 事后履责分支核对](条文补录3701.lean#L810) · [第 47 条 · 任一情形](条文补录003.lean#L1341) · [第 48 条 · 罚款区间](条文补录003.lean#L1359) · [第 49 条 · 罚款区间](数值规则.lean#L1439) · [第 50 条 · 罚款区间](条文补录003.lean#L1375) · [第 51 条 · 任一情形](条文补录003.lean#L1388) · [第 52 条 · 赔偿和致损归属核对](条文补录13701.lean#L1055) · [第 54 条 · 施行日](条文补录14202.lean#L98) |
| [黑龙江省集体合同条例](原文/黑龙江省集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8) | 50 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L408) · [第 2 条 · 行动合法性核对](条文补录2501.lean#L702) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 4 条 · 并列原则核对](条文补录1401.lean#L871) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L730) · [第 6 条 · 适用语境与禁止行为](条文补录13801.lean#L521) · [第 7 条 · 数量下限](条文补录101.lean#L1533) · [第 8 条 · 比例下限](条文补录101.lean#L1545) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L1272) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L1116) · [第 11 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L174) · [第 13 条 · 清单义务适用](条文补录2001.lean#L405) · [第 14 条 · 分项义务](条文补录302.lean#L1446) · [第 15 条 · 比例下限](条文补录101.lean#L1559) · [第 16 条 · 如实提供](条文补录1201.lean#L1638) · [第 18 条 · 可选行为逐份记录核对](条文补录9101.lean#L660) · [第 19 条 · 逐年办理](条文补录1201.lean#L1651) · [第 20 条 · 同一记录可选事项核对](条文补录6701.lean#L955) · [第 21 条 · 日数余量](条文补录003.lean#L1404) · [第 22 条 · 义务](行为规范006.lean#L951) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L709) · [第 24 条 · 日数余量](条文补录003.lean#L1417) · [第 25 条 · 明列事项的承办核对](条文补录10601.lean#L318) · [第 26 条 · 比例下限](条文补录101.lean#L1575) · [第 27 条 · 日数余量](条文补录003.lean#L1432) · [第 28 条 · 数量下限](条文补录101.lean#L1590) · [第 29 条 · 可选申请及提议](条文补录3101.lean#L782) · [第 30 条 · 条件许可行为](条文补录901.lean#L1663) · [第 31 条 · 条件下的义务与禁止](条文补录602.lean#L339) · [第 32 条 · 可选行为逐份记录核对](条文补录9101.lean#L678) · [第 34 条 · 按项核对可选方式](条文补录9301.lean#L726) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L986) · [第 36 条 · 任一情形](条文补录003.lean#L1445) · [第 37 条 · 期限余量](数值规则.lean#L1452) · [第 41 条 · 并列行为核对](条文补录2301.lean#L726) · [第 42 条 · 日数余量](条文补录003.lean#L1462) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L1004) · [第 44 条 · 日数余量](条文补录003.lean#L1480) · [第 45 条 · 罚款区间](条文补录003.lean#L1493) · [第 47 条 · 条件履责分支核对](条文补录3701.lean#L824) · [第 48 条 · 条件与规范方向核对](条文补录7001.lean#L386) · [第 49 条 · 按明文援引核对办理](条文补录9401.lean#L468) · [第 50 条 · 施行日](条文补录003.lean#L1513) |
| [黑龙江省非物质文化遗产条例](原文/黑龙江省非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1271) · [第 2 条 · 地域和事项](条文补录302.lean#L1465) · [第 5 条 · 义务](行为规范006.lean#L958) · [第 6 条 · 乡镇和街道职责](条文补录702.lean#L53) · [第 7 条 · 义务](行为规范006.lean#L962) · [第 8 条 · 两项措施逐项核对](条文补录10401.lean#L297) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L777) · [第 10 条 · 义务](行为规范006.lean#L966) · [第 11 条 · 全部条件](条文补录003.lean#L1526) · [第 12 条 · 分项义务](条文补录302.lean#L1481) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L1091) · [第 14 条 · 义务](行为规范006.lean#L970) · [第 15 条 · 期限余量](数值规则.lean#L1465) · [第 16 条 · 义务](行为规范006.lean#L974) · [第 17 条 · 分项义务](条文补录302.lean#L1502) · [第 18 条 · 制定编制主体](条文补录2201.lean#L948) · [第 19 条 · 逐项权利核对](条文补录4301.lean#L412) · [第 20 条 · 分项义务](条文补录302.lean#L1522) · [第 22 条 · 义务](行为规范006.lean#L978) · [第 23 条 · 县级以上职责](条文补录702.lean#L66) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L935) · [第 25 条 · 明示途径核对](条文补录2701.lean#L766) · [第 26 条 · 义务](行为规范006.lean#L982) · [第 27 条 · 会同办理](条文补录1201.lean#L1664) · [第 28 条 · 县级以上职责](条文补录702.lean#L79) · [第 29 条 · 规划方案核对](条文补录1401.lean#L884) · [第 30 条 · 义务](行为规范006.lean#L986) · [第 31 条 · 清单义务适用](条文补录2001.lean#L419) · [第 32 条 · 义务](行为规范006.lean#L990) · [第 33 条 · 义务](行为规范006.lean#L994) · [第 34 条 · 县级以上职责](条文补录702.lean#L92) · [第 35 条 · 县级以上职责](条文补录702.lean#L105) · [第 36 条 · 可选办理方式](条文补录3101.lean#L796) · [第 37 条 · 支持事项](条文补录1501.lean#L964) · [第 39 条 · 任一情形](条文补录003.lean#L1544) · [第 40 条 · 责令事项及前提核对](条文补录13701.lean#L1073) · [第 43 条 · 施行日](条文补录14202.lean#L112) |
| [黑龙江省革命老区振兴发展促进条例](原文/黑龙江省革命老区振兴发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L426) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L192) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L341) · [第 4 条 · 义务](行为规范007.lean#L12) · [第 5 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L201) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 8 条 · 义务](行为规范007.lean#L16) · [第 9 条 · 义务](行为规范007.lean#L20) · [第 10 条 · 并列两项任务](条文补录1101.lean#L806) · [第 11 条 · 义务](行为规范007.lean#L24) · [第 12 条 · 义务](行为规范007.lean#L28) · [第 13 条 · 义务](行为规范007.lean#L32) · [第 14 条 · 义务](行为规范007.lean#L36) · [第 15 条 · 义务](行为规范007.lean#L40) · [第 16 条 · 义务](行为规范007.lean#L44) · [第 17 条 · 义务](行为规范007.lean#L48) · [第 18 条 · 义务](行为规范007.lean#L52) · [第 19 条 · 义务](行为规范007.lean#L56) · [第 20 条 · 义务](行为规范007.lean#L60) · [第 21 条 · 义务](行为规范007.lean#L64) · [第 22 条 · 义务](行为规范007.lean#L68) · [第 23 条 · 义务](行为规范007.lean#L72) · [第 24 条 · 义务](行为规范007.lean#L76) · [第 25 条 · 义务](行为规范007.lean#L80) · [第 26 条 · 义务](行为规范007.lean#L84) · [第 27 条 · 义务](行为规范007.lean#L88) · [第 28 条 · 义务](行为规范007.lean#L92) · [第 29 条 · 义务](行为规范007.lean#L96) · [第 30 条 · 义务](行为规范007.lean#L100) · [第 31 条 · 义务](行为规范007.lean#L104) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L948) · [第 33 条 · 义务](行为规范007.lean#L108) · [第 34 条 · 义务](行为规范007.lean#L112) · [第 35 条 · 义务](行为规范007.lean#L116) · [第 36 条 · 义务](行为规范007.lean#L120) · [第 37 条 · 并列两项任务](条文补录1101.lean#L819) · [第 38 条 · 两类引用要求核对](条文补录5201.lean#L792) · [第 39 条 · 义务](行为规范007.lean#L124) · [第 40 条 · 职责分工事项](条文补录801.lean#L1031) · [第 41 条 · 周期办理](条文补录1201.lean#L1677) · [第 42 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [第 43 条 · 另有规定转致核对](条文补录3301.lean#L530) · [第 44 条 · 施行日](条文补录003.lean#L1562) |
| [黑龙江省预算审查监督条例](原文/黑龙江省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099) | 53 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L444) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L316) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L1292) · [第 5 条 · 明确事项核对](条文补录3001.lean#L220) · [第 6 条 · 各级职责](条文补录702.lean#L118) · [第 7 条 · 办理程度核对](条文补录2501.lean#L715) · [第 8 条 · 阶段义务](条文补录501.lean#L1198) · [第 9 条 · 及时办理](条文补录1201.lean#L1690) · [第 10 条 · 义务](行为规范002.lean#L74) · [第 12 条 · 及时办理](条文补录1201.lean#L1703) · [第 13 条 · 义务](行为规范002.lean#L78) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L428) · [第 15 条 · 阶段义务](条文补录501.lean#L1211) · [第 17 条 · 义务](行为规范002.lean#L82) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L444) · [第 19 条 · 组织职责核对](条文补录2801.lean#L559) · [第 21 条 · 列举前两项分别核对](条文补录6101.lean#L249) · [第 22 条 · 义务](行为规范002.lean#L86) · [第 23 条 · 义务和选项分句分别核对](条文补录10301.lean#L316) · [第 24 条 · 义务](行为规范002.lean#L90) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L743) · [第 26 条 · 义务](行为规范002.lean#L94) · [第 27 条 · 阶段义务](条文补录501.lean#L1224) · [第 28 条 · 义务](行为规范002.lean#L98) · [第 29 条 · 层级履行核对](条文补录4701.lean#L178) · [第 30 条 · 义务](行为规范002.lean#L102) · [第 31 条 · 许可条件与方式](条文补录2101.lean#L1104) · [第 32 条 · 分句条件义务](条文补录602.lean#L352) · [第 33 条 · 县级以上职责](条文补录702.lean#L131) · [第 34 条 · 义务](行为规范002.lean#L106) · [第 35 条 · 逐项履行和适用性核对](条文补录7901.lean#L190) · [第 36 条 · 按项核对审议与决定事项](条文补录9301.lean#L760) · [第 37 条 · 义务](行为规范002.lean#L110) · [第 38 条 · 义务](行为规范002.lean#L114) · [第 39 条 · 阶段义务](条文补录501.lean#L1237) · [第 40 条 · 义务](行为规范002.lean#L118) · [第 41 条 · 义务](行为规范002.lean#L122) · [第 43 条 · 义务](行为规范002.lean#L126) · [第 44 条 · 阶段义务](条文补录501.lean#L1250) · [第 45 条 · 阶段义务](条文补录501.lean#L1263) · [第 46 条 · 按项核对办理要求](条文补录9301.lean#L777) · [第 47 条 · 主体许可行为](条文补录901.lean#L1676) · [第 48 条 · 选项和选项分句分别核对](条文补录10301.lean#L332) · [第 49 条 · 并列行为核对](条文补录2301.lean#L740) · [第 50 条 · 阶段义务](条文补录501.lean#L1276) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 53 条 · 施行日](条文补录14202.lean#L126) |
| [黑龙江省食品安全条例](原文/黑龙江省食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0) | 133 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1286) · [第 2 条 · 列举前两项分别核对](条文补录6101.lean#L266) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L341) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L961) · [第 6 条 · 分项义务](条文补录302.lean#L1542) · [第 7 条 · 乡镇和街道职责](条文补录702.lean#L144) · [第 8 条 · 义务](行为规范007.lean#L131) · [第 9 条 · 主体许可行为](条文补录901.lean#L1689) · [第 10 条 · 义务](行为规范007.lean#L135) · [第 11 条 · 义务](行为规范007.lean#L139) · [第 12 条 · 义务](行为规范007.lean#L143) · [第 14 条 · 结合特定情况办理](条文补录1801.lean#L415) · [第 15 条 · 条件义务](条文补录402.lean#L717) · [第 16 条 · 办理管理主体](条文补录2201.lean#L961) · [第 17 条 · 禁止行为逐份记录核对](条文补录9101.lean#L696) · [第 18 条 · 并列两项任务](条文补录1101.lean#L832) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L538) · [第 20 条 · 禁止](行为规范007.lean#L147) · [第 21 条 · 义务](行为规范007.lean#L151) · [第 22 条 · 义务](行为规范007.lean#L155) · [第 23 条 · 鼓励事项](条文补录1501.lean#L978) · [第 25 条 · 义务](行为规范007.lean#L159) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L555) · [第 27 条 · 任一情形](条文补录003.lean#L1575) · [第 28 条 · 并列行为核对](条文补录2301.lean#L754) · [第 29 条 · 义务](行为规范007.lean#L163) · [第 31 条 · 义务](行为规范007.lean#L167) · [第 32 条 · 分项义务](条文补录302.lean#L1563) · [第 33 条 · 禁止行为](条文补录003.lean#L1594) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L974) · [第 37 条 · 并列行为核对](条文补录2301.lean#L768) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 39 条 · 义务](行为规范007.lean#L171) · [第 40 条 · 如实提供](条文补录1201.lean#L1716) · [第 41 条 · 数量下限](条文补录101.lean#L1601) · [第 42 条 · 义务](行为规范007.lean#L175) · [第 43 条 · 数量下限](条文补录101.lean#L1613) · [第 44 条 · 逐项履行和适用性核对](条文补录7901.lean#L208) · [第 45 条 · 数量下限](条文补录101.lean#L1626) · [第 46 条 · 分项义务](条文补录302.lean#L1590) · [第 48 条 · 条件与规范方向核对](条文补录7001.lean#L401) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L987) · [第 50 条 · 期限余量](数值规则.lean#L1479) · [第 51 条 · 条件义务](条文补录402.lean#L730) · [第 52 条 · 应为事项正反记录核对](条文补录9701.lean#L1312) · [第 53 条 · 条件义务](条文补录402.lean#L743) · [第 55 条 · 义务](行为规范007.lean#L179) · [第 56 条 · 数量下限](条文补录101.lean#L1639) · [第 57 条 · 条件义务](条文补录402.lean#L756) · [第 58 条 · 县级以上职责](条文补录702.lean#L157) · [第 59 条 · 直接负责事项](条文补录801.lean#L1046) · [第 61 条 · 义务](行为规范007.lean#L183) · [第 62 条 · 制定文件](条文补录1601.lean#L1000) · [第 63 条 · 层级履行核对](条文补录4701.lean#L193) · [第 64 条 · 义务](行为规范007.lean#L187) · [第 65 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 66 条 · 直接禁止行为](条文补录1301.lean#L1404) · [第 71 条 · 鼓励事项](条文补录1501.lean#L992) · [第 72 条 · 全部条件](条文补录003.lean#L1609) · [第 73 条 · 全部条件](条文补录003.lean#L1627) · [第 74 条 · 工作日数余量](条文补录003.lean#L1644) · [第 75 条 · 分项义务](条文补录302.lean#L1613) · [第 78 条 · 数量下限](条文补录101.lean#L1658) · [第 79 条 · 分项义务](条文补录302.lean#L1634) · [第 81 条 · 分项义务](条文补录302.lean#L1657) · [第 82 条 · 义务](行为规范007.lean#L191) · [第 83 条 · 两项义务分句核对](条文补录4901.lean#L199) · [第 84 条 · 分项义务](条文补录302.lean#L1675) · [第 85 条 · 清单义务适用](条文补录2001.lean#L433) · [第 86 条 · 登记备案要求](条文补录2401.lean#L440) · [第 87 条 · 数量下限](条文补录101.lean#L1674) · [第 88 条 · 单项禁止记录核对](条文补录10101.lean#L392) · [第 89 条 · 分项义务](条文补录302.lean#L1698) · [第 90 条 · 义务](行为规范007.lean#L195) · [第 91 条 · 并列三项任务](条文补录1101.lean#L845) · [第 92 条 · 义务](行为规范007.lean#L199) · [第 93 条 · 义务](行为规范007.lean#L203) · [第 94 条 · 义务](行为规范007.lean#L207) · [第 95 条 · 提前量](条文补录101.lean#L1694) · [第 96 条 · 义务](行为规范007.lean#L211) · [第 97 条 · 阶段义务](条文补录501.lean#L1289) · [第 98 条 · 直接禁止行为](条文补录1301.lean#L1417) · [第 99 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 100 条 · 县级以上职责](条文补录702.lean#L170) · [第 101 条 · 义务](行为规范007.lean#L215) · [第 102 条 · 义务](行为规范007.lean#L219) · [第 103 条 · 责任转致核对](条文补录3301.lean#L544) · [第 104 条 · 责令事项核对](条文补录2601.lean#L474) · [第 105 条 · 罚款区间](条文补录003.lean#L1659) · [第 106 条 · 罚款区间](条文补录003.lean#L1675) · [第 107 条 · 罚款区间](条文补录003.lean#L1690) · [第 108 条 · 罚款区间](条文补录003.lean#L1708) · [第 109 条 · 罚款区间](条文补录003.lean#L1722) · [第 110 条 · 倍数罚款](条文补录101.lean#L1710) · [第 111 条 · 罚款上限](条文补录101.lean#L1725) · [第 112 条 · 罚款区间](条文补录003.lean#L1746) · [第 113 条 · 罚款区间](条文补录003.lean#L1767) · [第 114 条 · 罚款区间](条文补录003.lean#L1780) · [第 115 条 · 罚款区间](条文补录003.lean#L1794) · [第 116 条 · 罚款区间](条文补录003.lean#L1810) · [第 117 条 · 罚款区间](条文补录003.lean#L1823) · [第 118 条 · 罚款区间](条文补录003.lean#L1836) · [第 120 条 · 处罚条件及认定核对](条文补录13701.lean#L1091) · [第 121 条 · 罚款区间](条文补录003.lean#L1849) · [第 122 条 · 罚款区间](条文补录003.lean#L1865) · [第 123 条 · 罚款区间](条文补录003.lean#L1879) · [第 124 条 · 罚款区间](条文补录003.lean#L1896) · [第 125 条 · 罚款区间](条文补录003.lean#L1909) · [第 126 条 · 罚款区间](条文补录003.lean#L1924) · [第 127 条 · 明示承办与办理环节](条文补录6501.lean#L746) · [第 129 条 · 任一情形](条文补录003.lean#L1937) · [第 132 条 · 制定编制主体](条文补录2201.lean#L974) · [第 133 条 · 施行日](条文补录003.lean#L1956) |
| [黑龙江省高速公路管理条例](原文/黑龙江省高速公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1301) · [第 2 条 · 地域和事项](条文补录302.lean#L1720) · [第 3 条 · 并列原则核对](条文补录1401.lean#L897) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L355) · [第 6 条 · 办理管理主体](条文补录2201.lean#L987) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L714) · [第 8 条 · 登记备案要求](条文补录2401.lean#L453) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L971) · [第 10 条 · 提前量](条文补录101.lean#L1736) · [第 11 条 · 条件下的两项义务](条文补录602.lean#L365) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L987) · [第 13 条 · 数量下限](条文补录101.lean#L1749) · [第 14 条 · 及时办理](条文补录1201.lean#L1729) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L670) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L732) · [第 17 条 · 会同机构与办理环节](条文补录7501.lean#L101) · [第 18 条 · 阶段义务](条文补录501.lean#L1302) · [第 19 条 · 条件义务](条文补录402.lean#L769) · [第 20 条 · 逐项禁令核对](条文补录4301.lean#L460) · [第 21 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1132) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L750) · [第 24 条 · 义务](行为规范007.lean#L226) · [第 25 条 · 义务](行为规范007.lean#L230) · [第 26 条 · 条件下的两项义务](条文补录602.lean#L378) · [第 27 条 · 分项禁止](条文补录302.lean#L1736) · [第 28 条 · 会同办理事项与权限核对](条文补录9801.lean#L336) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L768) · [第 32 条 · 禁止事项明示除外核对](条文补录8601.lean#L101) · [第 33 条 · 分句条件义务](条文补录602.lean#L391) · [第 34 条 · 分句条件义务](条文补录602.lean#L404) · [第 35 条 · 义务](行为规范007.lean#L234) · [第 36 条 · 前件与履行记录](条文补录10701.lean#L1022) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L1430) · [第 39 条 · 及时办理](条文补录1201.lean#L1742) · [第 40 条 · 分句条件义务](条文补录602.lean#L417) · [第 41 条 · 义务](行为规范007.lean#L238) · [第 42 条 · 及时办理](条文补录1201.lean#L1755) · [第 43 条 · 法律法规转致](条文补录1001.lean#L806) · [第 44 条 · 罚款区间](数值规则.lean#L1492) · [第 45 条 · 条件义务](条文补录402.lean#L782) · [第 46 条 · 赔偿和致损归属核对](条文补录13701.lean#L1109) · [第 47 条 · 及时办理](条文补录1201.lean#L1768) · [第 48 条 · 条件义务](条文补录402.lean#L795) · [第 50 条 · 任一情形](条文补录003.lean#L1969) · [第 52 条 · 按明文援引核对办理](条文补录9401.lean#L487) · [第 53 条 · 释义及其明列示例核对](条文补录9201.lean#L86) · [第 54 条 · 施行日](条文补录14202.lean#L140) |
| [黑龙江省黑土地保护利用条例](原文/黑龙江省黑土地保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514) | 73 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L462) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L558) · [第 3 条 · 并列原则核对](条文补录1401.lean#L910) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L1013) · [第 5 条 · 县级以上职责](条文补录702.lean#L183) · [第 6 条 · 直接负责事项](条文补录801.lean#L1061) · [第 7 条 · 并列依据核对](条文补录2301.lean#L782) · [第 8 条 · 县级以上职责](条文补录702.lean#L196) · [第 9 条 · 义务](行为规范007.lean#L245) · [第 10 条 · 鼓励事项](条文补录1501.lean#L1006) · [第 11 条 · 义务](行为规范007.lean#L249) · [第 12 条 · 义务](行为规范007.lean#L253) · [第 13 条 · 义务](行为规范007.lean#L257) · [第 14 条 · 各级职责](条文补录702.lean#L209) · [第 15 条 · 组织及个人监督权核对](条文补录4001.lean#L56) · [第 16 条 · 义务](行为规范007.lean#L261) · [第 17 条 · 义务](行为规范007.lean#L265) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L572) · [第 19 条 · 义务](行为规范007.lean#L269) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L1148) · [第 21 条 · 义务](行为规范007.lean#L273) · [第 22 条 · 县级以上职责](条文补录702.lean#L222) · [第 23 条 · 义务](行为规范007.lean#L277) · [第 25 条 · 县级以上职责](条文补录702.lean#L235) · [第 26 条 · 阶段义务](条文补录501.lean#L1315) · [第 27 条 · 义务](行为规范007.lean#L281) · [第 28 条 · 义务](行为规范007.lean#L285) · [第 29 条 · 义务](行为规范007.lean#L289) · [第 30 条 · 义务](行为规范007.lean#L293) · [第 31 条 · 县级以上职责](条文补录702.lean#L248) · [第 32 条 · 县级以上职责](条文补录702.lean#L261) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L1443) · [第 34 条 · 义务](行为规范007.lean#L297) · [第 35 条 · 直接负责事项](条文补录801.lean#L1076) · [第 36 条 · 义务](行为规范007.lean#L301) · [第 37 条 · 义务](行为规范007.lean#L305) · [第 39 条 · 义务](行为规范007.lean#L309) · [第 40 条 · 义务](行为规范007.lean#L313) · [第 41 条 · 县级以上职责](条文补录702.lean#L274) · [第 42 条 · 条件下的两项义务](条文补录602.lean#L430) · [第 43 条 · 禁止行为](条文补录003.lean#L1992) · [第 44 条 · 条件下的两项义务](条文补录602.lean#L443) · [第 45 条 · 条件义务](条文补录402.lean#L808) · [第 46 条 · 义务](行为规范007.lean#L317) · [第 47 条 · 义务](行为规范007.lean#L321) · [第 48 条 · 条件义务](条文补录402.lean#L821) · [第 49 条 · 县级以上职责](条文补录702.lean#L287) · [第 50 条 · 义务](行为规范007.lean#L325) · [第 51 条 · 义务](行为规范007.lean#L329) · [第 52 条 · 义务](行为规范007.lean#L333) · [第 53 条 · 办理程度核对](条文补录2501.lean#L728) · [第 54 条 · 直接禁止行为](条文补录1301.lean#L1456) · [第 55 条 · 义务](行为规范007.lean#L337) · [第 56 条 · 义务](行为规范007.lean#L341) · [第 57 条 · 义务](行为规范007.lean#L345) · [第 58 条 · 义务](行为规范007.lean#L349) · [第 59 条 · 层级履行核对](条文补录4701.lean#L208) · [第 60 条 · 授权范围和办理记录](条文补录10901.lean#L352) · [第 61 条 · 逐年办理](条文补录1201.lean#L1781) · [第 62 条 · 公示公开要求](条文补录2401.lean#L466) · [第 63 条 · 义务](行为规范007.lean#L353) · [第 64 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L252) · [第 65 条 · 可选申请及提议](条文补录3101.lean#L810) · [第 66 条 · 列举情形择一核对](条文补录4201.lean#L515) · [第 67 条 · 条件义务](条文补录402.lean#L834) · [第 69 条 · 罚款区间](条文补录003.lean#L2009) · [第 70 条 · 罚款区间](条文补录003.lean#L2023) · [第 71 条 · 罚款区间](条文补录003.lean#L2036) · [第 72 条 · 罚款区间](数值规则.lean#L1505) · [第 73 条 · 施行日](条文补录003.lean#L2049) |
| [龙凤山区域大气本底站气象设施和气象探测环境保护条例](原文/龙凤山区域大气本底站气象设施和气象探测环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1316) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L281) · [第 4 条 · 义务](行为规范007.lean#L360) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 6 条 · 义务](行为规范007.lean#L364) · [第 7 条 · 加强工作](条文补录1701.lean#L389) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L807) · [第 10 条 · 普遍禁止](条文补录702.lean#L300) · [第 11 条 · 清单许可适用](条文补录2001.lean#L447) · [第 12 条 · 列举行为择一核对](条文补录4201.lean#L529) · [第 13 条 · 罚款区间](数值规则.lean#L1518) · [第 14 条 · 罚款区间](条文补录003.lean#L2062) · [第 16 条 · 已有规定转致核对](条文补录3301.lean#L572) · [第 17 条 · 施行日](条文补录14202.lean#L154) |
| [黑龙江省人大常委会关于加强同省人民代表联系的规定](原文/黑龙江省人大常委会关于加强同省人民代表联系的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d02e700fff) | 待核 | — |
| [黑龙江省人大常委会关于政府规章罚款限额的规定](原文/黑龙江省人大常委会关于政府规章罚款限额的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d84a6b1740) | 待核 | — |
| [黑龙江省人民代表大会常务委员会关于加强老年人保健产品等消费领域消费者权益保护工作的决议](原文/黑龙江省人民代表大会常务委员会关于加强老年人保健产品等消费领域消费者权益保护工作的决议.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bdad8f35f2ede) | 待核 | — |
| [黑龙江省人民代表大会常务委员会关于黑龙江省耕地占用税适用税额的决定](原文/黑龙江省人民代表大会常务委员会关于黑龙江省耕地占用税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d3e13b7b126a5) | 待核 | — |
| [黑龙江省人民代表大会常务委员会授予荣誉称号的规定](原文/黑龙江省人民代表大会常务委员会授予荣誉称号的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce465d0e3e) | 待核 | — |
| [黑龙江省学校安全条例](原文/黑龙江省学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb24ec247a7d) | 待核 | — |
| [黑龙江省安全生产条例](原文/黑龙江省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d0a0f75334e5) | 待核 | — |
| [黑龙江省村民委员会选举办法](原文/黑龙江省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a46a5c30aee) | 待核 | — |
| [黑龙江省法治宣传教育条例](原文/黑龙江省法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164a1b0bc1602d4) | 待核 | — |
| [黑龙江省生活饮用水卫生监督管理条例](原文/黑龙江省生活饮用水卫生监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d5c0d640e5e) | 待核 | — |
| [黑龙江省罚没和扣押财物管理条例](原文/黑龙江省罚没和扣押财物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3d4ef65278e) | 待核 | — |
| [黑龙江省草原条例](原文/黑龙江省草原条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed49c90e13e63) | 待核 | — |
| [黑龙江省计量条例](原文/黑龙江省计量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d11bde1e6042b) | 待核 | — |
