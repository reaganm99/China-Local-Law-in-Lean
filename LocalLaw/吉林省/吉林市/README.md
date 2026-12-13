# 吉林市地方性法规

[返回吉林省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 42 件**　共归档 42 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,640 / 1,640 个可计条号，其中 1,598 条涉及具体规则，另有 42 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [吉林市中小学校校园校舍管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e)

索引公布日 2017-08-18，施行日 2017-10-01。

> 第十七条　任何部门、单位和个人不得擅自将校园校舍出卖、转让、抵押、兑换、出租等，确需改变使用性质或转变产权关系的，须经市、县（市）教育行政部门同意，报经本级人民政府批准，方可办理有关手续。

[第 17 条 · 确需改变使用性质或产权的手续 · 查看 Lean 形式化](吉林市中小学校校园校舍管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确需改变使用性质或产权的手续。确需改变校园校舍使用性质或转变产权关系时，办理手续前须取得教育行政部门同意和本级政府批准 -/
def CampusChangeProcedureReady (useChangeNeeded ownershipChangeNeeded educationConsent
    governmentApproval : Bool) : Prop :=
  (useChangeNeeded = true ∨ ownershipChangeNeeded = true) ∧
    educationConsent = true ∧ governmentApproval = true

theorem campusChangeRequiresBothApprovals
    (useChangeNeeded ownershipChangeNeeded educationConsent governmentApproval : Bool)
    (ready : CampusChangeProcedureReady useChangeNeeded ownershipChangeNeeded educationConsent
      governmentApproval) :
    educationConsent = true ∧ governmentApproval = true :=
  ready.2

example : CampusChangeProcedureReady false true true true := by
  simp [CampusChangeProcedureReady]
example : ¬ CampusChangeProcedureReady true false true false := by
  simp [CampusChangeProcedureReady]
```

</details>

> 第十八条　因新建、改建、扩建和翻建学校而拆除原房舍所得的旧建筑材料，留给教育部门用于校园校舍建设。

[第 18 条 · 全文 · 查看 Lean 形式化](吉林市中小学校校园校舍管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。校舍改扩新翻建拆除所得旧料留给教育部门用于校园校舍建设。 -/
def schoolRecoveredMaterial18 (newSchool renovation expansion reconstruction originalSchoolDemolished oldMaterials retainsForEducationDepartment : Bool) : Bool := (newSchool || renovation || expansion || reconstruction) && originalSchoolDemolished && oldMaterials && retainsForEducationDepartment
theorem schoolRecoveredMaterial18Positive : schoolRecoveredMaterial18 false false false true true true true = true := rfl
example : schoolRecoveredMaterial18 false false false true true true true = true := rfl
example : schoolRecoveredMaterial18 false false false true true true false = false := rfl
```

</details>

### [吉林市人民代表大会专门委员会工作条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470)

索引公布日 2023-08-08，施行日 2023-08-08。

> 第二条　吉林市人民代表大会各专门委员会，是市人民代表大会的组成部分和常设的专门机构，行使市人民代表大会及其常务委员会的部分职权。

[第 2 条 · 专门委员会性质及职权 · 查看 Lean 形式化](吉林市人民代表大会专门委员会工作条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专门委员会性质及职权。各专门委员会作为市人大的组成部分和常设机构，行使市人大及其常委会的部分职权。 -/
def congressSpecialCommitteeStatus (partOfCityCongress standingSpecializedBody exercisesPartOfCongressPowers exercisesPartOfStandingCommitteePowers : Bool) : Bool :=
  partOfCityCongress && standingSpecializedBody && exercisesPartOfCongressPowers && exercisesPartOfStandingCommitteePowers

theorem congressSpecialCommitteeStatusIff (partOfCityCongress standingSpecializedBody exercisesPartOfCongressPowers exercisesPartOfStandingCommitteePowers : Bool) :
    congressSpecialCommitteeStatus partOfCityCongress standingSpecializedBody exercisesPartOfCongressPowers exercisesPartOfStandingCommitteePowers = true ↔ partOfCityCongress = true ∧ standingSpecializedBody = true ∧ exercisesPartOfCongressPowers = true ∧ exercisesPartOfStandingCommitteePowers = true := by
  simp [congressSpecialCommitteeStatus, Bool.and_eq_true, and_assoc]

example : congressSpecialCommitteeStatus true true true true = true := by decide
example : congressSpecialCommitteeStatus false true true true = false := by decide
example : congressSpecialCommitteeStatus true false true true = false := by decide
example : congressSpecialCommitteeStatus true true false true = false := by decide
example : congressSpecialCommitteeStatus true true true false = false := by decide
```

</details>

> 第五条　各专门委员会，要依据法律赋予的职责和市人民代表大会的有关决议、决定，市人民代表大会常务委员会的总体安排开展工作。

[第 5 条 · 工作依据 · 查看 Lean 形式化](吉林市人民代表大会专门委员会工作条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作依据。各专门委员会依照法定职责、市人大有关决议决定及常委会总体安排开展工作。 -/
def specialCommitteeWorkBasis (followsStatutoryDuties followsCityCongressResolutionsAndDecisions followsStandingCommitteeArrangement : Bool) : Bool :=
  followsStatutoryDuties && followsCityCongressResolutionsAndDecisions && followsStandingCommitteeArrangement

theorem specialCommitteeWorkBasisIff (followsStatutoryDuties followsCityCongressResolutionsAndDecisions followsStandingCommitteeArrangement : Bool) :
    specialCommitteeWorkBasis followsStatutoryDuties followsCityCongressResolutionsAndDecisions followsStandingCommitteeArrangement = true ↔ followsStatutoryDuties = true ∧ followsCityCongressResolutionsAndDecisions = true ∧ followsStandingCommitteeArrangement = true := by
  simp [specialCommitteeWorkBasis, Bool.and_eq_true, and_assoc]

example : specialCommitteeWorkBasis true true true = true := by decide
example : specialCommitteeWorkBasis false true true = false := by decide
example : specialCommitteeWorkBasis true false true = false := by decide
example : specialCommitteeWorkBasis true true false = false := by decide
```

</details>

> 第十一条　专门委员会主任委员主持委员会的工作，副主任委员协助主任委员工作。

[第 11 条 · 主任与副主任职责 · 查看 Lean 形式化](吉林市人民代表大会专门委员会工作条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主任与副主任职责。主任委员主持委员会工作，副主任委员协助主任委员。 -/
inductive CommitteeRole where
  | chair | deputyChair | member
  deriving DecidableEq
inductive CommitteeFunction where
  | presides | assistsChair | unspecified
  deriving DecidableEq
def committeeFunction : CommitteeRole → CommitteeFunction
  | .chair => .presides
  | .deputyChair => .assistsChair
  | .member => .unspecified
theorem chairPresidesIff (role : CommitteeRole) : committeeFunction role = .presides ↔ role = .chair := by
  cases role <;> decide
example : committeeFunction .deputyChair = .assistsChair := by decide
example : committeeFunction .deputyChair ≠ .presides := by decide
```

</details>

> 第十九条　专门委员会实行例会制。专门委员会会议，一般每季度举行一次。必要时，可随时召集。
> 专门委员会二分之一以上的组成人员提议召开专门委员会会议，主任委员应当召集。

[第 19 条 · 第二款 · 查看 Lean 形式化](吉林市人民代表大会专门委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。达到组成人员二分之一的成员提议召开会议时，主任委员应当召集 -/
def CommitteeMembersTriggerMeeting (members proposers : Nat) : Prop :=
  0 < members ∧ proposers ≤ members ∧ members ≤ 2 * proposers

theorem oddCommitteeFloorHalfFallsShort (half : Nat) :
    ¬ CommitteeMembersTriggerMeeting (2 * half + 1) half := by
  unfold CommitteeMembersTriggerMeeting
  omega

example : CommitteeMembersTriggerMeeting 6 3 := by
  unfold CommitteeMembersTriggerMeeting
  decide
example : ¬ CommitteeMembersTriggerMeeting 7 3 := by
  unfold CommitteeMembersTriggerMeeting
  decide
example : CommitteeMembersTriggerMeeting 7 4 := by
  unfold CommitteeMembersTriggerMeeting
  decide
```

</details>

### [吉林市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2)

索引公布日 2019-04-10，施行日 2019-04-10。

> 第十条　市人民代表大会举行会议时，市人民代表大会代表应当出席，因病或者其他特殊原因不能出席的，必须向代表团召集人请假，并由代表团书面报告大会秘书处。
> 未经批准两次不出席会议的，其代表资格终止。

[第 10 条 · 未经批准缺席会议 · 查看 Lean 形式化](吉林市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经批准缺席会议。市人大代表未经批准两次不出席会议，其代表资格终止。 -/
def mandateEndsForUnapprovedAbsence (unapprovedAbsences : Nat) : Bool :=
  decide (2 ≤ unapprovedAbsences)

theorem mandateEndsAtTwoUnapprovedAbsences (unapprovedAbsences : Nat)
    (threshold : 2 ≤ unapprovedAbsences) :
    mandateEndsForUnapprovedAbsence unapprovedAbsences = true := by
  simp [mandateEndsForUnapprovedAbsence, threshold]

example : mandateEndsForUnapprovedAbsence 2 = true := by decide
example : mandateEndsForUnapprovedAbsence 1 = false := by decide
```

</details>

> 第三十二条　主席团、各政党组织、人民团体或者代表联合提名的全部候选人名单，应提交代表团酝酿协商，如果提名的候选人人数超过选举办法规定的差额数，由主席团提交代表酝酿、讨论后，进行预选，根据在预选中得票多少的顺序，按照选举办法规定的差额数，主席团确定正式候选人名单。

[第 32 条 · 超过差额数的候选人预选 · 查看 Lean 形式化](吉林市人民代表大会议事规则.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超过差额数的候选人预选。提名人数超过选举办法规定的差额数时，由主席团提交代表酝酿讨论后进行预选。 -/
def candidatePreselectionRequired (nominationCount prescribedCount : Nat) : Bool :=
  decide (prescribedCount < nominationCount)

theorem candidatePreselectionRequiresStrictExcess (nominationCount prescribedCount : Nat)
    (withinCount : nominationCount ≤ prescribedCount) :
    candidatePreselectionRequired nominationCount prescribedCount = false := by
  simp [candidatePreselectionRequired, Nat.not_lt.mpr withinCount]

example : candidatePreselectionRequired 6 5 = true := by decide
example : candidatePreselectionRequired 5 5 = false := by decide
```

</details>

### [吉林市人民防空工程设施管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第一条　为加强人民防空工程设施的建设、管理和使用，适应未来战争需要，充分发挥社会和经济效益，根据有关法律、法规，结合我市实际，制定本条例。

[第 1 条 · 立法目的的管理层面 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的的管理层面。加强人防设施建设管理使用，发挥社会和经济效益，依据有关法规并结合地方实际。 -/
def civilDefenseEnactmentPurposes (strengthensConstructionGovernance strengthensManagement strengthensUseGovernance promotesSocialBenefit promotesEconomicBenefit followsLegalFramework reflectsLocalConditions : Bool) : Bool :=
  strengthensConstructionGovernance && strengthensManagement && strengthensUseGovernance && promotesSocialBenefit && promotesEconomicBenefit && followsLegalFramework && reflectsLocalConditions

theorem civilDefenseEnactmentPurposesIff (strengthensConstructionGovernance strengthensManagement strengthensUseGovernance promotesSocialBenefit promotesEconomicBenefit followsLegalFramework reflectsLocalConditions : Bool) :
    civilDefenseEnactmentPurposes strengthensConstructionGovernance strengthensManagement strengthensUseGovernance promotesSocialBenefit promotesEconomicBenefit followsLegalFramework reflectsLocalConditions = true ↔ strengthensConstructionGovernance = true ∧ strengthensManagement = true ∧ strengthensUseGovernance = true ∧ promotesSocialBenefit = true ∧ promotesEconomicBenefit = true ∧ followsLegalFramework = true ∧ reflectsLocalConditions = true := by
  simp [civilDefenseEnactmentPurposes, Bool.and_eq_true, and_assoc]

example : civilDefenseEnactmentPurposes true true true true true true true = true := by decide
example : civilDefenseEnactmentPurposes false true true true true true true = false := by decide
example : civilDefenseEnactmentPurposes true false true true true true true = false := by decide
example : civilDefenseEnactmentPurposes true true false true true true true = false := by decide
example : civilDefenseEnactmentPurposes true true true false true true true = false := by decide
example : civilDefenseEnactmentPurposes true true true true false true true = false := by decide
example : civilDefenseEnactmentPurposes true true true true true false true = false := by decide
example : civilDefenseEnactmentPurposes true true true true true true false = false := by decide
```

</details>

> 第二条　本条例所称人民防空工程设施（以下简称人防工程设施）是指以各种形式投资建设的防空地道、坑道、地下室、大中型平战结合地下工程和口部伪装房、管理房及工程附属设施。

[第 2 条 · 设施定义的投资与用途范围 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施定义的投资与用途范围。本条例定义不限制投资形式；模型核对已归入条文明列类别的工程、管理用房或附属设施。 -/
inductive CivilFacilityCategory where
  | listedCivilDefenseProject | listedSupportBuilding | attachedFacility | other
  deriving DecidableEq
inductive FacilityInvestment where
  | publicFunds | privateFunds | mixedOrOther
def civilFacilityDefinition (_investment : FacilityInvestment) (category : CivilFacilityCategory) : Bool :=
  category != .other
theorem facilityCategoryIndependentOfInvestment (investment : FacilityInvestment) (category : CivilFacilityCategory) :
    civilFacilityDefinition investment category = true ↔ category ≠ .other := by
  cases category <;> simp [civilFacilityDefinition]
example : civilFacilityDefinition .privateFunds .attachedFacility = true := by decide
example : civilFacilityDefinition .publicFunds .other = false := by decide
```

</details>

> 第四条　人防工程设施的建设应着眼未来战争需要，实行长期准备、重点建设、平战结合的方针，坚持与城市建设相结合的原则。

[第 4 条 · 建设管理方针 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设管理方针。建设按长期准备、重点建设、平战结合方针，并与城市建设相结合。 -/
def civilDefenseConstructionPolicy (longTermPreparation prioritizesKeyConstruction integratesPeaceAndWartimeUse integratesWithUrbanConstruction : Bool) : Bool :=
  longTermPreparation && prioritizesKeyConstruction && integratesPeaceAndWartimeUse && integratesWithUrbanConstruction

theorem civilDefenseConstructionPolicyIff (longTermPreparation prioritizesKeyConstruction integratesPeaceAndWartimeUse integratesWithUrbanConstruction : Bool) :
    civilDefenseConstructionPolicy longTermPreparation prioritizesKeyConstruction integratesPeaceAndWartimeUse integratesWithUrbanConstruction = true ↔ longTermPreparation = true ∧ prioritizesKeyConstruction = true ∧ integratesPeaceAndWartimeUse = true ∧ integratesWithUrbanConstruction = true := by
  simp [civilDefenseConstructionPolicy, Bool.and_eq_true, and_assoc]

example : civilDefenseConstructionPolicy true true true true = true := by decide
example : civilDefenseConstructionPolicy false true true true = false := by decide
example : civilDefenseConstructionPolicy true false true true = false := by decide
example : civilDefenseConstructionPolicy true true false true = false := by decide
example : civilDefenseConstructionPolicy true true true false = false := by decide
```

</details>

> 第五条　市人民防空办公室是本市人防工程设施的主管部门。其主要职责是：
> （一）贯彻执行有关人防工程设施的法律、法规、规章及政策；
> （二）负责人防工程设施建设规划、计划的编制、审查工作；
> （三）负责公用人防工程设施的建设、管理和使用；
> （四）负责民用建筑防空地下室的新建、改建、扩建的审批；
> （五）组织人防工程设施管理保护的宣传教育；
> （六）监督检查指导各县（市、区）及单位人防工程设施的建设、管理和使用工作；
> （七）会同有关部门查处破坏、危害人防工程设施的违法行为；
> （八）有关法律、法规规定的其他职责。
> 各县级人防主管部门，负责本辖区人防工程设施的建设、管理和使用工作。
> 住房和城乡建设、发展和改革、规划和自然资源、市场监督管理、公安等有关部门，应按各自的职责配合人防主管部门做好人防工程设施的建设、管理和使用工作。

[第 5 条 · 主管部门和协作分工 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门和协作分工。市人防主管部门负责法规执行、规划、公共设施、审批、宣传、监督和协同查处；县级主管部门主管辖区工作，其他部门依职配合。 -/
def civilDefenseAdministrativeResponsibilities (cityOfficeLeads implementsRules plansAndReviews administersPublicFacilities handlesRequiredApprovals organizesEducation supervisesAndGuides coordinatesEnforcement countiesAdministerOwnJurisdictions peerAuthoritiesCooperateWithinRemits : Bool) : Bool :=
  cityOfficeLeads && implementsRules && plansAndReviews && administersPublicFacilities && handlesRequiredApprovals && organizesEducation && supervisesAndGuides && coordinatesEnforcement && countiesAdministerOwnJurisdictions && peerAuthoritiesCooperateWithinRemits

theorem civilDefenseAdministrativeResponsibilitiesIff (cityOfficeLeads implementsRules plansAndReviews administersPublicFacilities handlesRequiredApprovals organizesEducation supervisesAndGuides coordinatesEnforcement countiesAdministerOwnJurisdictions peerAuthoritiesCooperateWithinRemits : Bool) :
    civilDefenseAdministrativeResponsibilities cityOfficeLeads implementsRules plansAndReviews administersPublicFacilities handlesRequiredApprovals organizesEducation supervisesAndGuides coordinatesEnforcement countiesAdministerOwnJurisdictions peerAuthoritiesCooperateWithinRemits = true ↔ cityOfficeLeads = true ∧ implementsRules = true ∧ plansAndReviews = true ∧ administersPublicFacilities = true ∧ handlesRequiredApprovals = true ∧ organizesEducation = true ∧ supervisesAndGuides = true ∧ coordinatesEnforcement = true ∧ countiesAdministerOwnJurisdictions = true ∧ peerAuthoritiesCooperateWithinRemits = true := by
  simp [civilDefenseAdministrativeResponsibilities, Bool.and_eq_true, and_assoc]

example : civilDefenseAdministrativeResponsibilities true true true true true true true true true true = true := by decide
example : civilDefenseAdministrativeResponsibilities false true true true true true true true true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true false true true true true true true true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true false true true true true true true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true true false true true true true true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true true true false true true true true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true true true true false true true true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true true true true true false true true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true true true true true true false true true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true true true true true true true false true = false := by decide
example : civilDefenseAdministrativeResponsibilities true true true true true true true true true false = false := by decide
```

</details>

> 第六条　公民战时有使用人防工程设施和享有人民防空保护的权利；平时有建设和保护人防工程设施的义务。

[第 6 条 · 公民权利与义务 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L170)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民权利与义务。战时公民享有设施使用权和人防保护权；平时承担建设与保护义务。 -/
inductive CivilDefensePeriod where
  | peacetime | wartime
inductive CitizenPosition where
  | useRight | protectionRight | constructionDuty | preservationDuty
  deriving DecidableEq
def civilDefenseCitizenPosition : CivilDefensePeriod → List CitizenPosition
  | .peacetime => [.constructionDuty, .preservationDuty]
  | .wartime => [.useRight, .protectionRight]
theorem civilDefenseRightsAndDutiesByPeriod :
    CitizenPosition.useRight ∈ civilDefenseCitizenPosition .wartime ∧
    CitizenPosition.preservationDuty ∈ civilDefenseCitizenPosition .peacetime := by decide
example : CitizenPosition.protectionRight ∈ civilDefenseCitizenPosition .wartime := by decide
example : CitizenPosition.protectionRight ∉ civilDefenseCitizenPosition .peacetime := by decide
```

</details>

> 第八条　各级人民政府应将人防工程设施建设纳入国民经济和社会发展计划，根据未来战备需要按规定组织修建各种类型、配套的人防工程设施。

[第 8 条 · 政府规划义务 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L189)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府规划义务。各级政府将设施建设纳入国民经济和社会发展计划，依法依需组织配套建设。 -/
def civilDefensePlanningDuty (governmentAtEachLevel includedInEconomicAndSocialPlan organizesConstructionUnderRules providesSupportingFacilitiesBasedOnNeed : Bool) : Bool :=
  governmentAtEachLevel && includedInEconomicAndSocialPlan && organizesConstructionUnderRules && providesSupportingFacilitiesBasedOnNeed

theorem civilDefensePlanningDutyIff (governmentAtEachLevel includedInEconomicAndSocialPlan organizesConstructionUnderRules providesSupportingFacilitiesBasedOnNeed : Bool) :
    civilDefensePlanningDuty governmentAtEachLevel includedInEconomicAndSocialPlan organizesConstructionUnderRules providesSupportingFacilitiesBasedOnNeed = true ↔ governmentAtEachLevel = true ∧ includedInEconomicAndSocialPlan = true ∧ organizesConstructionUnderRules = true ∧ providesSupportingFacilitiesBasedOnNeed = true := by
  simp [civilDefensePlanningDuty, Bool.and_eq_true, and_assoc]

example : civilDefensePlanningDuty true true true true = true := by decide
example : civilDefensePlanningDuty false true true true = false := by decide
example : civilDefensePlanningDuty true false true true = false := by decide
example : civilDefensePlanningDuty true true false true = false := by decide
example : civilDefensePlanningDuty true true true false = false := by decide
```

</details>

> 第十一条　结合民用建筑修建防空地下室的，必须列入该建设项目计划，所需资金应纳入建设项目的总投资计划。

[第 11 条 · 建设项目计划与总投资计划 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目计划与总投资计划。结合民用建筑修建防空地下室时，建设事项和所需资金分别纳入项目计划和总投资计划。 -/
def planningRequirementsSatisfied
    (builtWithCivilBuilding includedInProjectPlan includedInTotalInvestmentPlan : Bool) : Bool :=
  !builtWithCivilBuilding || (includedInProjectPlan && includedInTotalInvestmentPlan)

theorem projectPlanAloneInsufficient :
    planningRequirementsSatisfied true true false = false := rfl

example : planningRequirementsSatisfied true true true = true := rfl
example : planningRequirementsSatisfied true false true = false := rfl
example : planningRequirementsSatisfied false false false = true := rfl
```

</details>

> 第二十一条　任何单位和个人，必须遵守下列规定：
> （一）不准向人防工程设施内及孔口附近排泄废水、废气、倾倒垃圾和便溺；
> （二）不准在人防工程设施内存放易燃、易爆、剧毒、放射性和腐蚀性物品；
> （三）不准损坏人防工程及其附属设备、设施；
> （四）不准占用人防工程设施战备功能控制用地范围内的土地。

[第 21 条 · 使用和保护禁令 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L207)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用和保护禁令。按条文分别核对设施内及孔口附近排放、存放危险物、损坏设施及占用控制用地的禁令。 -/
inductive FacilityConduct where
  | dischargeOrDump | storeProhibitedMatter | damageFacility | occupyControlledLand | other
def civilFacilityConductBanned (conduct : FacilityConduct) (inside nearOpening isFacilityOrAttachment
    controlledLand : Bool) : Bool :=
  match conduct with
  | .dischargeOrDump => inside || nearOpening
  | .storeProhibitedMatter => inside
  | .damageFacility => isFacilityOrAttachment
  | .occupyControlledLand => controlledLand
  | .other => false
theorem facilityPollutionProhibitionIff (inside nearOpening a b : Bool) :
    civilFacilityConductBanned .dischargeOrDump inside nearOpening a b = true ↔
    inside = true ∨ nearOpening = true := by
  simp [civilFacilityConductBanned, Bool.or_eq_true]
example : civilFacilityConductBanned .dischargeOrDump false true false false = true := by decide
example : civilFacilityConductBanned .storeProhibitedMatter false true false false = false := by decide
```

</details>

> 第二十四条　市人防主管部门，应对管理范围内人防工程设施建立档案，建立健全人防工程设施管理制度，并实施监督检查。

[第 24 条 · 档案制度及监督 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L233)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案制度及监督。市人防主管部门对管理范围内设施建档、健全制度、监督检查。 -/
def municipalFacilityOversight (underManagement archived governanceSystem inspections : Bool) : Bool :=
  !underManagement || (archived && governanceSystem && inspections)
theorem facilityRecordsAndOversightIff (archived governanceSystem inspections : Bool) :
    municipalFacilityOversight true archived governanceSystem inspections = true ↔
    archived = true ∧ governanceSystem = true ∧ inspections = true := by
  simp [municipalFacilityOversight, Bool.and_eq_true, and_assoc]
example : municipalFacilityOversight true true true true = true := by decide
example : municipalFacilityOversight true true true false = false := by decide
```

</details>

> 第二十五条　人防工程设施，除重要的指挥、通信枢纽工程设施外，均可有偿使用。

[第 25 条 · 有偿使用例外 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L247)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有偿使用例外。重要指挥工程与重要通信枢纽工程设施排除于本条有偿使用范围。 -/
def facilityPaidUse (civilFacility importantCommand importantCommunicationsHub : Bool) : Bool :=
  civilFacility && !importantCommand && !importantCommunicationsHub
theorem facilityPaidUseIff (civilFacility importantCommand importantCommunicationsHub : Bool) :
    facilityPaidUse civilFacility importantCommand importantCommunicationsHub = true ↔
    civilFacility = true ∧ importantCommand = false ∧ importantCommunicationsHub = false := by
  cases civilFacility <;> cases importantCommand <;> cases importantCommunicationsHub <;> decide
example : facilityPaidUse true false false = true := by decide
example : facilityPaidUse true false true = false := by decide
```

</details>

> 第二十七条　使用公用人防工程设施的，须经人防主管部门批准，签订使用合同。使用单位人防工程设施的，须经人防主管部门审查同意。
> 未经人防主管部门批准，任何单位和个人不得转让和转租公用人防工程设施。

[第 27 条 · 设施使用手续 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施使用手续。公用设施使用须经主管部门批准并签订合同，单位设施使用须经主管部门审查同意。 -/
inductive FacilityOwnership where
  | publicFacility | unitFacility

def useProceduresSatisfied (ownership : FacilityOwnership)
    (approved reviewedAndAgreed contractSigned : Bool) : Bool :=
  match ownership with
  | .publicFacility => approved && contractSigned
  | .unitFacility => reviewedAndAgreed

theorem publicUseApprovalRequiresContract (reviewedAndAgreed : Bool) :
    useProceduresSatisfied .publicFacility true reviewedAndAgreed false = false := rfl

example : useProceduresSatisfied .publicFacility true false true = true := rfl
example : useProceduresSatisfied .publicFacility false true true = false := rfl
example : useProceduresSatisfied .unitFacility false true false = true := rfl
example : useProceduresSatisfied .unitFacility true false true = false := rfl
```

</details>

> 第三十一条　利用人防战备设施、设备等为社会服务所收取的使用费（租金）的标准和使用办法，按国家有关规定执行。

[第 31 条 · 收费规范 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L261)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费规范。用于社会服务所收使用费或租金的标准和使用办法均依国家有关规定。 -/
def civilDefenseFacilityFeeCompliance (feeStandardFollowsNationalRule feeUseFollowsNationalRule : Bool) : Bool :=
  feeStandardFollowsNationalRule && feeUseFollowsNationalRule

theorem civilDefenseFacilityFeeComplianceIff (feeStandardFollowsNationalRule feeUseFollowsNationalRule : Bool) :
    civilDefenseFacilityFeeCompliance feeStandardFollowsNationalRule feeUseFollowsNationalRule = true ↔ feeStandardFollowsNationalRule = true ∧ feeUseFollowsNationalRule = true := by
  simp [civilDefenseFacilityFeeCompliance, Bool.and_eq_true]

example : civilDefenseFacilityFeeCompliance true true = true := by decide
example : civilDefenseFacilityFeeCompliance false true = false := by decide
example : civilDefenseFacilityFeeCompliance true false = false := by decide
```

</details>

> 第三十二条　对违反本条例的，由人防主管部门会同有关部门或提请有关部门，按下列规定予以处罚；涉嫌犯罪的，依法追究刑事责任。
> （一）违反第十二条规定，给予警告，并责令限期修建或者补建，不能修建、补建的，应当按照应建地下室工程造价交纳易地建设费，由人民防空主管部门统一修建；逾期不修建、补建或者不交纳易地建设费的，按应建地下室工程造价的百分之五并处罚款，但最高不得超过十万元。
> （二）违反第十三条、第十七条规定，建设、维护人防工程设施未达到规定标准的，由县级以上人民防空主管部门对当事人给予警告，并责令限期改正违法行为，可以对个人并处五千元以下的罚款、对单位并处一万元至五万元的罚款；造成损失的，应当依法赔偿损失。
> （三）违反第十九条规定，随意侵占或拆除人防工程设施的，应对当事人予以警告，并责令限期改正违法行为，侵占人民防空工程面积一百平方米以下的，对个人处以三千元以下罚款，对单位处以一万元以上三万元以下罚款；侵占一百平方米以上的，对个人处以三千元以上五千元以下罚款，对单位处以三万元以上五万元以下罚款。
> （四）违反第二十条规定，不按规定回填或封闭已报废人防工程设施的，除限期回填或封闭外，并视情节，处以五千元至一万元的罚款。
> （五）违反第二十一条第一项规定，向人防工程设施内排泄废水、废气、倾倒垃圾的，除责令限期清除外，对个人处以三千元以下罚款，对单位处以一万元以上三万元以下罚款；情节严重的，对个人处以三千元以上五千元以下罚款，对单位处以三万元以上五万元以下罚款。
> （六）违反第二十一条第二项规定，在人防工程设施内存放易燃、易爆、剧毒等物品尚不构成犯罪的，依照《中华人民共和国治安管理处罚法》的有关规定处罚。
> （七）违反第二十一条第三项规定，损坏人防工程设施及附属设备的，对当事人给予警告，并责令限期改正违法行为，可以对个人并处五千元以下的罚款、对单位并处一万元至五万元的罚款；造成损失的，应当依法赔偿损失。
> （八）违反第二十一条第四项规定，占用人防工程设施战备功能控制用地修建建（构）筑物的，对当事人给予警告，并责令限期改正违法行为，可以对个人并处五千元以下的罚款、对单位并处一万元至五万元的罚款；造成损失的，应当依法赔偿损失。
> （九）违反第二十二条规定，在危及人防工程设施安全范围内采石、挖沙、取土，擅自埋设管线及修建地面工程设施的，对当事人给予警告，并责令限期改正违法行为，可以对个人并处五千元以下的罚款、对单位并处一万元至五万元的罚款；造成损失的，应当依法赔偿损失。
> （十）违反第二十三条规定，擅自改造人防工程设施的，对当事人给予警告，并责令限期改正违法行为，可以对个人并处五千元以下的罚款、对单位并处一万元至五万元的罚款；造成损失的，应当依法赔偿损失。
> （十一）违反第二十九条规定，按安全防火有关规定处罚。

[第 32 条 · 执法程序与分支节选 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L277)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法程序与分支节选。人防主管部门会同或提请有关部门处罚，涉嫌犯罪依法追责；以排污分支核对限期清除及按个人、单位和情节区分的罚款。 -/
def civilFacilityEnforcement (ordinanceViolation suspectedCrime cooperates requestsOtherAuthority
    pursuesCriminalResponsibilityLawfully : Bool) : Bool :=
  (!ordinanceViolation || cooperates || requestsOtherAuthority) &&
  (!suspectedCrime || pursuesCriminalResponsibilityLawfully)
def pollutionPenalty (organization serious : Bool) (amount : Nat) : Prop :=
  match organization, serious with
  | false, false => amount ≤ 3000
  | false, true => 3000 ≤ amount ∧ amount ≤ 5000
  | true, false => 10000 ≤ amount ∧ amount ≤ 30000
  | true, true => 30000 ≤ amount ∧ amount ≤ 50000
def pollutionRemedy (organization serious removalOrdered : Bool) (amount : Nat) : Prop :=
  removalOrdered = true ∧ pollutionPenalty organization serious amount
theorem seriousOrganizationPollutionPenalty (removalOrdered : Bool) (amount : Nat) :
    pollutionRemedy true true removalOrdered amount ↔
    removalOrdered = true ∧ 30000 ≤ amount ∧ amount ≤ 50000 := by rfl
example : pollutionRemedy true true true 50000 := by unfold pollutionRemedy pollutionPenalty; decide
example : ¬ pollutionRemedy true true true 50001 := by unfold pollutionRemedy pollutionPenalty; decide
example : civilFacilityEnforcement true true true false false = false := by decide
```

</details>

> 第三十三条　当事人对处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。逾期不申请复议，不提起诉讼，又不履行行政处罚决定的，依照有关法律规定予以强制执行。

[第 33 条 · 处罚决定救济及强制执行条件 · 查看 Lean 形式化](吉林市人民防空工程设施管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚决定救济及强制执行条件。当事人不服处罚决定可依法申请复议或提起诉讼；逾期未申请复议、未提起诉讼且未履行决定时依法强制执行。 -/
def defaultEnforcementConditions
    (deadlineExpired requestedReconsideration broughtLitigation complied : Bool) : Bool :=
  deadlineExpired && !requestedReconsideration && !broughtLitigation && !complied

theorem reconsiderationPrecludesDefaultEnforcement
    (deadlineExpired broughtLitigation complied : Bool) :
    defaultEnforcementConditions deadlineExpired true broughtLitigation complied = false := by
  simp [defaultEnforcementConditions]

example : defaultEnforcementConditions true false false false = true := rfl
example : defaultEnforcementConditions true false true false = false := rfl
example : defaultEnforcementConditions false false false false = false := rfl
example : defaultEnforcementConditions true false false true = false := rfl
```

</details>

### [吉林市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9)

索引公布日 2025-10-10，施行日 2025-10-10。

> 第八条　房屋的所有权人为业主。本条例所称业主还包括其他符合法律、法规规定的单位或者个人。

[第 8 条 · 业主范围 · 查看 Lean 形式化](吉林市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主范围。房屋所有权人及其他符合法律、法规规定的单位或个人均为业主。 -/
def isPropertyOwner (hasTitle otherwiseLegallyQualified : Bool) : Bool :=
  hasTitle || otherwiseLegallyQualified

theorem otherQualifiedOwner : isPropertyOwner false true = true := by rfl

example : isPropertyOwner true false = true := by decide
example : isPropertyOwner false false = false := by decide
```

</details>

> 第十九条　协议选聘前期物业服务人的，需经物业所在地的县（市、区）人民政府物业主管部门批准。

[第 19 条 · 协议选聘前期物业服务人 · 查看 Lean 形式化](吉林市住宅物业管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协议选聘前期物业服务人。协议选聘须经物业所在地县市区人民政府物业主管部门批准。 -/
inductive PropertyApproval where
  | none | otherAuthority | localCountyPropertyAuthority

def satisfiesAgreementSelection (byAgreement : Bool) (approval : PropertyApproval) : Bool :=
  match approval with
  | .localCountyPropertyAuthority => true
  | _ => !byAgreement

theorem localApprovalRequired : satisfiesAgreementSelection true .otherAuthority = false := by rfl

example : satisfiesAgreementSelection true .localCountyPropertyAuthority = true := by decide
example : satisfiesAgreementSelection true .none = false := by decide
```

</details>

> 第二十四条　物业服务人应当按照相关规定制定安全防范应急预案，落实安全责任，建立共用部位和共用设施设备的日常巡查、检查制度。
> 物业管理区域内出现下列情形之一的，物业服务人应当采取应急措施，立即向相关部门、街道办事处、乡镇人民政府或者专业经营单位报告，并协助做好处置工作：
> （一）发生火灾、水患、爆炸、自然灾害等危及人身、建筑物安全或者造成人员伤亡的；
> （二）发生群体性安全、卫生事件或者重大人身伤亡事件；
> （三）发现擅自变动建筑主体和承重结构、违法搭建建筑物、构筑物或者私挖地下空间等严重危及房屋使用安全的行为；
> （四）建筑物及其附属设施存在安全隐患，严重危及业主、物业使用人以及建筑物安全；
> （五）其他严重影响业主、物业使用人正常生活和危及人身安全的事件。

[第 24 条 · 物业服务人的报告与协助义务 · 查看 Lean 形式化](吉林市住宅物业管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务人的报告与协助义务。物业管理区域内发生本条列举情形之一，物业服务人须立即向条列接受主体报告并协助处置。 -/
inductive ReportRecipient where
  | relevantDepartment | subdistrictOffice | townshipGovernment | professionalOperator | other

def propertyIncidentDuties (inManagedArea listedIncident : Bool) : Bool × Bool :=
  (inManagedArea && listedIncident, inManagedArea && listedIncident)

def validIncidentRecipient (recipient : ReportRecipient) : Bool :=
  match recipient with
  | .other => false
  | _ => true

theorem incidentRequiresReportAndAssistance : propertyIncidentDuties true true = (true, true) := by rfl

example : propertyIncidentDuties false true = (false, false) := by decide
example : validIncidentRecipient .townshipGovernment = true := by decide
example : validIncidentRecipient .other = false := by decide
```

</details>

> 第三十九条　本条例自公告之日起施行。

[第 39 条 · 何时开始施行 · 查看 Lean 形式化](吉林市住宅物业管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按档案公告日2025年10月10日纳入起算，当日前一日不纳入。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def propertyStartReached (dateYYYYMMDD : Nat) : Bool :=
  decide (20251010 ≤ dateYYYYMMDD)

theorem propertyAnnouncementIncluded : propertyStartReached 20251010 = true := by decide

example : propertyStartReached 20251011 = true := by decide
example : propertyStartReached 20251009 = false := by decide
```

</details>

### [吉林市住房公积金管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第三条　本市行政区域内的国家机关、事业单位、社会团体、企业、民办非企业单位、其他经济组织（以下简称单位）及其在职职工均须缴存住房公积金。

[第 3 条 · 本市单位及其在职职工 · 查看 Lean 形式化](吉林市住房公积金管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市单位及其在职职工。适用单位类型及其在职职工均有缴存义务 -/
inductive FundUnitKind where
  | stateOrgan | publicInstitution | socialGroup | enterprise
  | privateNonEnterprise | otherEconomicOrganization | other
def unitFundDuty (inCity : Bool) : FundUnitKind → Bool
  | .other => false
  | _ => inCity
def employeeFundDuty (inCity : Bool) (kind : FundUnitKind) (employed : Bool) : Bool :=
  unitFundDuty inCity kind && employed
theorem outsideCityNoArticleThreeDuty (kind : FundUnitKind) (employed : Bool) :
    employeeFundDuty false kind employed = false := by cases kind <;> rfl
example : employeeFundDuty true .enterprise true = true := rfl
example : employeeFundDuty true .enterprise false = false := rfl
```

</details>

> 第十二条　单位发生合并、分立、撤销、破产或者解散等情况，应当为职工补缴以前欠缴（包括未缴和少缴）的住房公积金，对无力补缴住房公积金的单位，应当依法清理住房公积金缴存情况后方可办理有关手续。

[第 12 条 · 单位变动及欠缴 · 查看 Lean 形式化](吉林市住房公积金管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位变动及欠缴。欠缴须补缴，无力补缴者办理有关手续前须依法清理 -/
def fundArrears (unpaid underpaid : Bool) : Bool := unpaid || underpaid
def makeUpFundArrears (unitChange unpaid underpaid : Bool) : Bool :=
  unitChange && fundArrears unpaid underpaid
def fundClearanceCondition (unitChange arrears unable cleared : Bool) : Bool :=
  !(unitChange && arrears && unable) || cleared
theorem unclearedArrearsBlockProcedures :
    fundClearanceCondition true true true false = false := rfl
example : makeUpFundArrears true false true = true := rfl
example : fundClearanceCondition true true true true = true := rfl
example : makeUpFundArrears true false false = false := rfl
```

</details>

> 第十三条　职工住房公积金的月缴存额为职工本人上一年度月平均工资乘以职工住房公积金缴存比例。单位为职工缴存的住房公积金的月缴存额为职工本人上一年度月平均工资乘以单位住房公积金缴存比例。
> 缴存单位应于每年1月31日前持《住房公积金缴存登记证》办理住房公积金年度缴存调整手续。

[第 13 条 · 月缴存额及年度调整 · 查看 Lean 形式化](吉林市住房公积金管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 月缴存额及年度调整。分别按上年月平均工资与各自比例计算，年度调整须持证且在1月31日前 -/
def housingFundMonthlyAmounts (averageWage employeeRate unitRate : Nat) : Nat × Nat :=
  (averageWage * employeeRate, averageWage * unitRate)
def fundAnnualAdjustment (month day : Nat) (certificate : Bool) : Bool :=
  certificate && (month == 1) && decide (0 < day ∧ day < 31)
theorem equalRatesEqualContributions (averageWage rate : Nat) :
    (housingFundMonthlyAmounts averageWage rate rate).1 =
      (housingFundMonthlyAmounts averageWage rate rate).2 := rfl
example : housingFundMonthlyAmounts 2000 2 3 = (4000, 6000) := rfl
example : fundAnnualAdjustment 1 30 true = true := rfl
example : fundAnnualAdjustment 1 31 true = false := rfl
```

</details>

> 第十七条　每个单位、每个职工只能设一个住房公积金账户。

[第 17 条 · 单位及职工账户 · 查看 Lean 形式化](吉林市住房公积金管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位及职工账户。单位和职工各自账户上限为一 -/
def housingFundAccountLimit (accounts : Nat) : Bool := decide (accounts ≤ 1)
theorem twoAccountsExceedLimit (extra : Nat) :
    housingFundAccountLimit (extra + 2) = false := by
  unfold housingFundAccountLimit
  simp
example : housingFundAccountLimit 1 = true := rfl
example : housingFundAccountLimit 2 = false := rfl
```

</details>

> 第二十条　单位发生撤销、破产或者解散等情况，欠缴职工的住房公积金本息须按所欠职工工资对待，依法优先清偿。

[第 20 条 · 单位终止情形 · 查看 Lean 形式化](吉林市住房公积金管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位终止情形。撤销、破产、解散等情形下欠缴本息按所欠工资依法优先清偿 -/
def wagePriorityForFund (unitTermination : Bool) (principal interest : Nat) : Bool :=
  unitTermination && decide (0 < principal + interest)
theorem noAmountsNoFundPriority (termination : Bool) :
    wagePriorityForFund termination 0 0 = false := by cases termination <;> rfl
example : wagePriorityForFund true 10 1 = true := rfl
example : wagePriorityForFund false 10 1 = false := rfl
```

</details>

### [吉林市国有土地上房屋征收与补偿条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第十四条　市、县级人民政府作出房屋征收决定后，三日内在吉林市住房和城乡建设局网站和房屋征收范围内公告。公告应当载明下列事项：
> （一）征收的目的和依据；
> （二）征收的地点和范围；
> （三）征收补偿方案；
> （四）房屋征收实施单位名称；
> （五）行政复议、行政诉讼权利；
> （六）其他应当公告的事项；

[第 14 条 · 征收决定作出后的公告时限、渠道与事项 · 查看 Lean 形式化](吉林市国有土地上房屋征收与补偿条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征收决定作出后的公告时限、渠道与事项。三日内在指定网站和征收范围内公告，并载明法定事项。 -/
def completeNotice (days : Nat) (onWebsite inArea purposeAndBasis locationAndScope
    compensationPlan implementationUnit reviewAndLitigation otherRequiredItems : Bool) : Prop :=
  days ≤ 3 ∧ onWebsite = true ∧ inArea = true ∧ purposeAndBasis = true ∧
    locationAndScope = true ∧ compensationPlan = true ∧ implementationUnit = true ∧
    reviewAndLitigation = true ∧ otherRequiredItems = true

theorem notice_has_both_channels {days : Nat} {website area purpose location plan unit rights other : Bool}
    (h : completeNotice days website area purpose location plan unit rights other) :
    website = true ∧ area = true := ⟨h.2.1, h.2.2.1⟩

example : completeNotice 3 true true true true true true true true := by
  unfold completeNotice
  decide
example : ¬ completeNotice 3 true false true true true true true true := by
  unfold completeNotice
  decide
```

</details>

> 第三十条　新建用于产权调换的住宅房屋，设计户型的套内建筑面积，一室不得低于四十平方米，二室不得低于五十四平方米，三室不得低于六十九平方米。

[第 30 条 · 新建产权调换住宅的一室、二室、三室设计户型 · 查看 Lean 形式化](吉林市国有土地上房屋征收与补偿条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建产权调换住宅的一室、二室、三室设计户型。按户型确定套内建筑面积的最低值。 -/
inductive Layout where
  | oneRoom | twoRoom | threeRoom

def minimumArea : Layout → Nat
  | .oneRoom => 40
  | .twoRoom => 54
  | .threeRoom => 69

def meetsArea (layout : Layout) (squareMeters : Rat) : Prop :=
  (minimumArea layout : Rat) ≤ squareMeters

theorem two_room_minimum (area : Rat) : meetsArea .twoRoom area ↔ 54 ≤ area := by
  rfl

example : meetsArea .threeRoom 69 := by unfold meetsArea minimumArea; decide
example : ¬ meetsArea .twoRoom 53 := by unfold meetsArea minimumArea; decide
```

</details>

### [吉林市国民经济和社会发展计划审批监督条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce)

国家库快照版本 4028abcc612777930161282e6aea71ce。

> 第十四条　在市人民代表大会会议期间，市人民代表大会代表可以就国民经济和社会发展计划及计划执行中的有关问题提出询问，受询问的市人民政府及有关部门须在会议期间给予说明；代表十人以上联名，可以就计划及计划执行中的有关问题提出书面质询案，受质询的市人民政府及有关部门必须在会议期间给予答复。

[第 14 条 · 大会会议期间的书面质询 · 查看 Lean 形式化](吉林市国民经济和社会发展计划审批监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大会会议期间的书面质询。关于计划或其执行的问题，由十名以上代表联名提出书面质询案时，受质询机关须在会议期间答复。 -/
def meetingReplyRequired (duringMeeting planRelated written : Bool) (signatories : Nat) : Bool :=
  duringMeeting && planRelated && written && decide (10 ≤ signatories)

theorem writtenInterpellationRequiresMeetingReply (signatories : Nat) (h : 10 ≤ signatories) :
    meetingReplyRequired true true true signatories = true := by
  simp [meetingReplyRequired, h]

example : meetingReplyRequired true true true 10 = true := by decide
example : meetingReplyRequired true true true 9 = false := by decide
example : meetingReplyRequired false true true 12 = false := by decide
```

</details>

> 第二十一条　市人民政府在年度国民经济和社会发展计划执行过程中，有下列情况之一的，应当按照法定程序提出调整：
> (一)主要计划指标需要调整的；
> (二)关系本市国民经济全局的重点建设项目，需要推迟或者取消的；
> (三)使用地方财力新安排重大建设项目的；
> (四)需要新增加指令性计划指标或者关系本市国民经济全局的重点建设项目的；
> (五)其他重大事项需要调整的。

[第 21 条 · 年度计划执行过程中的调整 · 查看 Lean 形式化](吉林市国民经济和社会发展计划审批监督条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度计划执行过程中的调整。五类调整事由任一出现，市人民政府应依法提出调整。第二项和第四项中的重点项目均以关系全市国民经济全局为前提。 -/
def annualAdjustmentRequired (duringExecution mainIndicatorChange postponeOrCancelCitywideKeyProject
    newMajorProjectUsingLocalFunds newMandatoryIndicator newCitywideKeyProject otherMajorChange : Bool) : Bool :=
  duringExecution && (mainIndicatorChange || postponeOrCancelCitywideKeyProject ||
    newMajorProjectUsingLocalFunds || newMandatoryIndicator || newCitywideKeyProject || otherMajorChange)

theorem addingCitywideKeyProjectTriggersAdjustment :
    annualAdjustmentRequired true false false false false true false = true := by decide

example : annualAdjustmentRequired true false false true false false false = true := by decide
example : annualAdjustmentRequired true false false false false false false = false := by decide
example : annualAdjustmentRequired false true false false false false false = false := by decide
```

</details>

### [吉林市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第十条　年度立法计划的编制，由常务委员会法制工作机构征求其他专门委员会和市人民政府的意见，通过研究论证，提出计划草案，经市人民代表大会常务委员会主任会议讨论通过后，印发市人民代表大会常务委员会会议。

[第 10 条 · 年度立法计划 · 查看 Lean 形式化](吉林市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度立法计划。法制工作机构征求其他专门委员会和市政府意见并研究论证，提出草案经主任会议讨论通过后印发常委会会议 -/
def annualPlanReadyToCirculate (otherCommitteesConsulted cityGovernmentConsulted
    researchedAndEvaluated draftProposed directorsApproved : Bool) : Bool :=
  otherCommitteesConsulted && cityGovernmentConsulted && researchedAndEvaluated &&
    draftProposed && directorsApproved

theorem annualPlanRequiresDirectorsApproval (committees government research draft : Bool) :
    annualPlanReadyToCirculate committees government research draft false = false := by
  simp [annualPlanReadyToCirculate]

example : annualPlanReadyToCirculate true true true true true = true := by decide
example : annualPlanReadyToCirculate true false true true true = false := by decide
```

</details>

### [吉林市城区养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497)

索引公布日 2023-06-28，施行日 2023-08-01。

> 第四条　本市城市建成区内允许饲养小型犬，限制饲养中型犬，禁止饲养烈性犬、大型犬。
> 饲养导盲犬、扶助犬、工作犬除外。

[第 4 条 · 城市建成区养犬分类及例外 · 查看 Lean 形式化](吉林市城区养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建成区养犬分类及例外。城市建成区内一般禁止饲养烈性犬、大型犬，但导盲犬、扶助犬、工作犬除外 -/
def UrbanDogKeepingProhibited (builtUpArea fierce large guide assistance working : Bool) : Prop :=
  builtUpArea = true ∧ (fierce = true ∨ large = true) ∧
    guide = false ∧ assistance = false ∧ working = false

theorem serviceDogExemptFromArticleFourBan
    (builtUpArea fierce large guide assistance working : Bool)
    (exempt : guide = true ∨ assistance = true ∨ working = true) :
    ¬ UrbanDogKeepingProhibited builtUpArea fierce large guide assistance working := by
  intro prohibited
  rcases prohibited with ⟨_, _, notGuide, notAssistance, notWorking⟩
  rcases exempt with guideDog | assistanceDog | workingDog
  · simp [guideDog] at notGuide
  · simp [assistanceDog] at notAssistance
  · simp [workingDog] at notWorking

example : UrbanDogKeepingProhibited true false true false false false := by
  simp [UrbanDogKeepingProhibited]
example : ¬ UrbanDogKeepingProhibited true false true true false false := by
  simp [UrbanDogKeepingProhibited]
```

</details>

### [吉林市城市园林绿化条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第十七条　符合下列条件之一的树木，树木所有者和管理单位须及时申请，经市、区城市园林绿化管理机构鉴定，报市城市园林绿化行政主管部门批准后方可砍伐、更新。
> （一）发生严重病虫害已无法挽救或者自然枯死的；
> （二）严重枯朽或者倾斜，妨碍交通或者危及人身、建筑物以及其它设施安全的；
> （三）已达到更新期的。

[第 17 条 · 树木砍伐和更新 · 查看 Lean 形式化](吉林市城市园林绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 树木砍伐和更新。列举情形之一成立时，树木所有者和管理单位须及时申请，市、区园林绿化管理机构鉴定并经市主管部门批准后方可砍伐、更新 -/
def groundsForGardenTreeRenewal (irrecoverablePests naturallyDead severelyDecayed leaning
    obstructsTraffic endangersSafety renewalDue : Bool) : Bool :=
  irrecoverablePests || naturallyDead ||
    ((severelyDecayed || leaning) && (obstructsTraffic || endangersSafety)) || renewalDue

def gardenTreeFellingAndRenewalAllowed (listedGround timelyApplication assessed cityApproved :
    Bool) : Bool :=
  listedGround && timelyApplication && assessed && cityApproved

theorem fellingAndRenewalRequireApproval (ground applied assessed : Bool) :
    gardenTreeFellingAndRenewalAllowed ground applied assessed false = false := by
  simp [gardenTreeFellingAndRenewalAllowed]

example : gardenTreeFellingAndRenewalAllowed
    (groundsForGardenTreeRenewal false false false true true false false)
    true true true = true := by decide
example : gardenTreeFellingAndRenewalAllowed
    (groundsForGardenTreeRenewal false false false true false false false)
    true true true = false := by decide
```

</details>

> 第十九条　在城市公共绿地、居住区绿地、生产绿地、防护绿地、风景林地内，未经市、区城市园林绿化行政主管部门批准，不得擅自设置广告、进行宿营和动火等活动，不得擅自喂食动物。

[第 19 条 · 指定绿地内未经批准的活动 · 查看 Lean 形式化](吉林市城市园林绿化条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定绿地内未经批准的活动。对城市公共绿地、居住区绿地、生产绿地、防护绿地及风景林地内擅自进行的列举活动应用禁令 -/
inductive GardenGreenSpace where
  | publicGreen | residential | production | protective | scenicWoodland | other

def isListedGardenGreenSpace : GardenGreenSpace → Bool
  | .other => false
  | _ => true

def unauthorizedGardenActivity (space : GardenGreenSpace)
    (advertising camping openFlame feedingAnimals comparableActivity approved : Bool) : Bool :=
  isListedGardenGreenSpace space &&
    (advertising || camping || openFlame || feedingAnimals || comparableActivity) && !approved

theorem approvalPreventsUnauthorizedActivity (space : GardenGreenSpace)
    (advertising camping openFlame feeding comparableActivity : Bool) :
    unauthorizedGardenActivity space advertising camping openFlame feeding comparableActivity
      true = false := by
  simp [unauthorizedGardenActivity]

example : unauthorizedGardenActivity .publicGreen false false false true false false = true := by
  decide
example : unauthorizedGardenActivity .scenicWoodland true false false false false true = false := by
  decide
```

</details>

> 第二十五条　本条例自公告之日起施行。

[第 25 条 · 何时开始施行 · 查看 Lean 形式化](吉林市城市园林绿化条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。条文以公告日为施行起点。以归档版本所列2025年4月15日和前一日核验，不推定历史首发日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def appliesFromAnnouncementGarden (announcementDay day : Nat) : Bool :=
  decide (announcementDay ≤ day)

theorem announcementBoundaryGarden (previousDay : Nat) :
    appliesFromAnnouncementGarden (previousDay + 1) (previousDay + 1) = true ∧
    appliesFromAnnouncementGarden (previousDay + 1) previousDay = false := by
  simp [appliesFromAnnouncementGarden, Nat.not_succ_le_self]

example : appliesFromAnnouncementGarden 20250415 20250415 = true := by decide
example : appliesFromAnnouncementGarden 20250415 20250414 = false := by decide
```

</details>

### [吉林市城市房屋安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b)

索引公布日 2009-12-01。

> 第十二条　房屋所有权人履行房屋的安全检查、维修、养护责任。
> 共有的房屋，其所有权共有人履行房屋的安全检查、维修、养护责任。
> 异产毗连的房屋，异产毗连部位的所有权共有人履行房屋的安全检查、维修、养护责任。
> 房屋所有权不清或者房屋所有权人下落不明的，房屋使用人履行房屋的安全检查、维修、养护责任。
> 城市拆迁范围内的房屋在房屋拆迁协议签订之日起至拆迁工作完毕期间由房屋拆迁人履行房屋安全责任。

[第 12 条 · 全文 · 查看 Lean 形式化](吉林市城市房屋安全管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。业主、共有部位共有人、产权不清或业主失联时的使用人，以及协议生效后至完工期间的拆迁人分别承担责任。 -/
inductive HouseDutyHolder12 where
  | owner | coowner | user | demolisher
def houseDuty12 (holder : HouseDutyHolder12)
    (jointOrAdjoining unclearOwnership ownerMissing demolitionArea agreementSigned demolitionFinished : Bool) : Bool :=
  if demolitionArea && agreementSigned && !demolitionFinished then
    match holder with | .demolisher => true | _ => false
  else
    match holder with
    | .owner => !jointOrAdjoining && !(unclearOwnership || ownerMissing)
    | .coowner => jointOrAdjoining && !(unclearOwnership || ownerMissing)
    | .user => unclearOwnership || ownerMissing
    | .demolisher => false
theorem demolisherDutyDuringTransition12 : houseDuty12 .demolisher false false false true true false = true := rfl
example : houseDuty12 .user false false true false false false = true := rfl
example : houseDuty12 .demolisher false false false true true true = false := rfl
```

</details>

> 第十八条　房屋所有权有争议、已列入拆迁范围、经鉴定为危险房屋或者存在安全隐患的，县（市）区房屋安全行政主管部门不得受理房屋结构拆改申请。

[第 18 条 · 县（市）区主管部门受理房屋结构拆改申请的排除情形 · 查看 Lean 形式化](吉林市城市房屋安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（市）区主管部门受理房屋结构拆改申请的排除情形。存在权属争议、列入拆迁范围、鉴定为危房或存在隐患时，不得受理。 -/
def acceptanceBarred (ownershipDisputed slatedForDemolition assessedDangerous hasHazard : Bool) : Bool :=
  ownershipDisputed || slatedForDemolition || assessedDangerous || hasHazard

theorem hazard_bars_acceptance : acceptanceBarred false false false true = true := rfl

example : acceptanceBarred false true false false = true := rfl
example : acceptanceBarred false false false false = false := rfl
```

</details>

> 第二十五条　教育、卫生、体育、文化、交通、商贸服务、洗浴、室内公共游泳场馆等公共场所房屋拆改的，达到房屋拆改竣工验收报告确定的可以继续正常使用年限后，进行房屋安全鉴定。
> 超过设计使用年限的公共场所，每年进行一次房屋安全鉴定。

[第 25 条 · 公共场所房屋拆改后的鉴定和超过设计使用年限后的年度鉴定 · 查看 Lean 形式化](吉林市城市房屋安全管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所房屋拆改后的鉴定和超过设计使用年限后的年度鉴定。拆改后达到验收报告确定年限时应鉴定，超过设计使用年限的公共场所每年鉴定一次。 -/
def assessmentDuties (publicVenue altered reportTermReached designLifeExceeded : Bool) : Bool × Bool :=
  (publicVenue && altered && reportTermReached, publicVenue && designLifeExceeded)

theorem annual_regardless_of_alteration (altered reached : Bool) :
    (assessmentDuties true altered reached true).2 = true := rfl

example : assessmentDuties true true true true = (true, true) := rfl
example : assessmentDuties true true false false = (false, false) := rfl
```

</details>

### [吉林市城镇国有土地有偿使用条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第二条　凡本市城镇范围内国有土地的有偿使用和管理，均适用于本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](吉林市城镇国有土地有偿使用条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市城镇范围内国有土地有偿使用和管理受本条例约束。 -/
inductive LandActivity where
  | paidUse | paidUseManagement | other
  deriving DecidableEq
def paidLandRuleApplies (urban stateOwned : Bool) (activity : LandActivity) : Bool :=
  urban && stateOwned && (activity != .other)
theorem urbanLandManagementCoveredIff (urban stateOwned : Bool) :
    paidLandRuleApplies urban stateOwned .paidUseManagement = true ↔ urban = true ∧ stateOwned = true := by
  simp [paidLandRuleApplies, Bool.and_eq_true]
example : paidLandRuleApplies true true .paidUse = true := by decide
example : paidLandRuleApplies true false .paidUse = false := by decide
```

</details>

> 第三条　本市城镇范围内的国有土地，除法律、行政法规规定可以批准划拨使用的以外，一律实行有偿使用。

[第 3 条 · 有偿使用与划拨例外 · 查看 Lean 形式化](吉林市城镇国有土地有偿使用条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有偿使用与划拨例外。城镇国有土地原则上有偿使用，法律、行政法规允许批准划拨时适用例外。 -/
def paidLandUseRequired (urban stateOwned statutoryAllocationApproval regulatoryAllocationApproval : Bool) : Bool :=
  urban && stateOwned && !(statutoryAllocationApproval || regulatoryAllocationApproval)
theorem paidUseAllocationException (statutoryAllocationApproval regulatoryAllocationApproval : Bool) :
    paidLandUseRequired true true statutoryAllocationApproval regulatoryAllocationApproval = true ↔
    statutoryAllocationApproval = false ∧ regulatoryAllocationApproval = false := by
  cases statutoryAllocationApproval <;> cases regulatoryAllocationApproval <;> decide
example : paidLandUseRequired true true false false = true := by decide
example : paidLandUseRequired true true false true = false := by decide
```

</details>

> 第二十五条　国有土地租赁，可采取招标、拍卖或者协议的方式。
> 采取协议租赁国有土地的租金，不得低于租赁底价和政府公布的基准地价折算的最低租金标准。

[第 25 条 · 协议租赁国有土地的租金下限 · 查看 Lean 形式化](吉林市城镇国有土地有偿使用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协议租赁国有土地的租金下限。协议租金同时受租赁底价和按政府公布基准地价折算的最低租金标准约束。 -/
def agreedRentMeetsFloors (rent leaseFloor convertedFloor : Nat) : Prop :=
  leaseFloor ≤ rent ∧ convertedFloor ≤ rent

theorem rent_meets_maximum_floor (rent leaseFloor convertedFloor : Nat) :
    agreedRentMeetsFloors rent leaseFloor convertedFloor ↔ max leaseFloor convertedFloor ≤ rent := by
  exact Nat.max_le.symm

example : agreedRentMeetsFloors 120 100 120 := by unfold agreedRentMeetsFloors; decide
example : ¬ agreedRentMeetsFloors 110 100 120 := by unfold agreedRentMeetsFloors; decide
```

</details>

> 第二十九条　因社会公共利益的需要，政府依照法律程序提前收回承租土地使用权的，应在收回前由自然资源主管部门以书面形式通知土地使用者，同时在租赁地块范围内进行公告，并对土地使用者给予相应补偿。

[第 29 条 · 政府为公共利益依法提前收回承租土地使用权时的手续 · 查看 Lean 形式化](吉林市城镇国有土地有偿使用条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府为公共利益依法提前收回承租土地使用权时的手续。自然资源主管部门须在收回前书面通知土地使用者，同时在地块内公告，并给予补偿。 -/
def recoveryProcedure (writtenNoticeBeforeRecovery simultaneousPostingInParcel compensation : Bool) : Prop :=
  writtenNoticeBeforeRecovery = true ∧ simultaneousPostingInParcel = true ∧ compensation = true

theorem recovery_requires_notice_and_posting {notice posting compensation : Bool}
    (h : recoveryProcedure notice posting compensation) : notice = true ∧ posting = true :=
  ⟨h.1, h.2.1⟩

example : recoveryProcedure true true true := by unfold recoveryProcedure; decide
example : ¬ recoveryProcedure true false true := by unfold recoveryProcedure; decide
```

</details>

> 第四十条　土地使用权出租时，地上建筑物、其它附着物随之出租；地上建筑物、其它附着物出租时，其使用范围内的土地使用权随之出租。

[第 40 条 · 出租的随同关系 · 查看 Lean 形式化](吉林市城镇国有土地有偿使用条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租的随同关系。土地使用权与地上建筑物、附着物相互随同出租；由地上物触发时限于其使用范围内的土地使用权。 -/
def landBundleLease (landRightPrimary abovegroundPrimary withinUseArea isAttachment : Bool) : Bool × Bool :=
  (abovegroundPrimary && withinUseArea, landRightPrimary && isAttachment)
theorem landBundleLeaseWithinUseArea (landRightPrimary abovegroundPrimary withinUseArea isAttachment : Bool) :
    (landBundleLease landRightPrimary abovegroundPrimary withinUseArea isAttachment).1 = true ↔
    abovegroundPrimary = true ∧ withinUseArea = true := by
  simp [landBundleLease, Bool.and_eq_true]
example : landBundleLease false true true false = (true, false) := by decide
example : landBundleLease false true false false = (false, false) := by decide
example : landBundleLease true false false true = (false, true) := by decide
```

</details>

> 第四十四条　土地使用权抵押时，地上建筑物、其它附着物随之抵押；地上建筑物、其它附着物抵押时，其使用范围内的土地使用权随之抵押。

[第 44 条 · 抵押的随同关系 · 查看 Lean 形式化](吉林市城镇国有土地有偿使用条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抵押的随同关系。土地使用权与地上建筑物、附着物相互随同抵押；由地上物触发时限于其使用范围内的土地使用权。 -/
def landBundleMortgage (landRightPrimary abovegroundPrimary withinUseArea isAttachment : Bool) : Bool × Bool :=
  (abovegroundPrimary && withinUseArea, landRightPrimary && isAttachment)
theorem landBundleMortgageWithinUseArea (landRightPrimary abovegroundPrimary withinUseArea isAttachment : Bool) :
    (landBundleMortgage landRightPrimary abovegroundPrimary withinUseArea isAttachment).1 = true ↔
    abovegroundPrimary = true ∧ withinUseArea = true := by
  simp [landBundleMortgage, Bool.and_eq_true]
example : landBundleMortgage false true true false = (true, false) := by decide
example : landBundleMortgage false true false false = (false, false) := by decide
example : landBundleMortgage true false false true = (false, true) := by decide
```

</details>

> 第六十二条　本条例自公告之日起施行。

[第 62 条 · 何时开始施行 · 查看 Lean 形式化](吉林市城镇国有土地有偿使用条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文自公告之日起施行；档案版本公布和施行日期均为2025年4月15日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def landRegulationEffective (announcement day : Nat) : Bool := decide (announcement ≤ day)
theorem landRegulationEffectiveBoundary (dayBefore : Nat) :
    landRegulationEffective (dayBefore + 1) (dayBefore + 1) = true ∧
    landRegulationEffective (dayBefore + 1) dayBefore = false := by
  simp [landRegulationEffective]
example : landRegulationEffective 20250415 20250415 = true := by decide
example : landRegulationEffective 20250415 20250414 = false := by decide
```

</details>

### [吉林市工业节约能源条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb)

索引公布日 2023-06-28，施行日 2023-08-01。

> 第十一条　市、县（市）区人民政府应当每年向本级人民代表大会或者其常务委员会报告工业节能目标完成情况。
> 县（市）区人民政府和开发区管委会应当每年向市人民政府报告工业节能目标完成情况。
> 市、县（市）区和开发区工业节能主管部门应当每季度向本级人民政府或者开发区管委会报告工业节能目标完成情况。

[第 11 条 · 工业节能目标完成情况报告 · 查看 Lean 形式化](吉林市工业节约能源条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业节能目标完成情况报告。市政府、县（市）区政府每年向本级人大或其常委会报告，县（市）区政府和开发区管委会还每年向市政府报告，主管部门每季度向本级政府或管委会报告。 -/
inductive ReportingBody where
  | cityGovernment | countyGovernment | developmentCommittee | energyDepartment
  deriving DecidableEq

inductive ReportRecipient where
  | localCongressOrStandingCommittee | cityGovernment | localGovernmentOrCommittee
  deriving DecidableEq

def reportDue (body : ReportingBody) (recipient : ReportRecipient)
    (quarterly : Bool) : Bool :=
  match body, recipient with
  | .cityGovernment, .localCongressOrStandingCommittee
  | .countyGovernment, .localCongressOrStandingCommittee
  | .countyGovernment, .cityGovernment
  | .developmentCommittee, .cityGovernment => !quarterly
  | .energyDepartment, .localGovernmentOrCommittee => quarterly
  | _, _ => false

theorem countyReportsAnnual (quarterly : Bool) :
    reportDue .countyGovernment .localCongressOrStandingCommittee quarterly = !quarterly ∧
    reportDue .countyGovernment .cityGovernment quarterly = !quarterly := by
  exact ⟨rfl, rfl⟩

example : reportDue .energyDepartment .localGovernmentOrCommittee true = true := by decide
example : reportDue .developmentCommittee .localCongressOrStandingCommittee false = false := by decide
```

</details>

> 第二十条　工业用能单位可以自行制定严于国家标准的内部节能标准，经市市场监督管理部门备案后执行。

[第 20 条 · 工业用能单位自行制定的内部节能标准 · 查看 Lean 形式化](吉林市工业节约能源条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业用能单位自行制定的内部节能标准。工业用能单位可以自行制定严于国家标准的内部节能标准，经市市场监督管理部门备案后执行。 -/
def internalStandardMayApply (stricterThanNational filedWithMunicipalMarketRegulator : Bool) : Bool :=
  stricterThanNational && filedWithMunicipalMarketRegulator

theorem internalStandardRequiresFiling (stricter : Bool) :
    internalStandardMayApply stricter false = false := by
  cases stricter <;> decide

example : internalStandardMayApply true true = true := by decide
example : internalStandardMayApply false true = false := by decide
```

</details>

### [吉林市市政设施管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第十一条　市政设施新建、改建、扩建及维修、养护工程的设计与施工，必须执行国家的技术标准、规范和操作规程，并按照国家规定，实行招投标制度、质量保修制度和工程监理制度。
> 承担市政工程设计、施工、监理的单位必须具备相应资质。

[第 11 条 · 市政设施工程设计施工与有关单位资质 · 查看 Lean 形式化](吉林市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政设施工程设计施工与有关单位资质。设计施工执行国家技术要求和相关制度，设计、施工和监理单位均具备相应资质。 -/
def meetsEngineeringRequirements (technicalRules bidding warranty supervision
    designerQualified contractorQualified supervisorQualified : Bool) : Bool :=
  technicalRules && bidding && warranty && supervision &&
    designerQualified && contractorQualified && supervisorQualified

theorem missing_contractor_qualification (technicalRules bidding warranty supervision designer supervisor : Bool) :
    meetsEngineeringRequirements technicalRules bidding warranty supervision designer false supervisor = false := by
  simp [meetsEngineeringRequirements]

example : meetsEngineeringRequirements true true true true true true true = true := rfl
example : meetsEngineeringRequirements true true false true true true true = false := rfl
```

</details>

> 第十二条　城市道路、桥涵、排水等市政设施的建设，实行施工许可制度。凡进行建设的，必须经市市政设施行政主管部门批准并核发市政设施施工许可证后，方可开工。

[第 12 条 · 市政设施建设的开工许可条件 · 查看 Lean 形式化](吉林市市政设施管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政设施建设的开工许可条件。开工前经市市政设施行政主管部门批准并取得市政设施施工许可证。 -/
def mayStartConstruction (approvedByMunicipalAgency permitIssuedBeforeStart : Bool) : Bool :=
  approvedByMunicipalAgency && permitIssuedBeforeStart

theorem approval_without_permit_insufficient (approved : Bool) :
    mayStartConstruction approved false = false := by simp [mayStartConstruction]

example : mayStartConstruction true true = true := rfl
example : mayStartConstruction false true = false := rfl
```

</details>

### [吉林市房屋权属登记条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447)

国家库快照版本 4028abcc61277793016127c3684e0447。

> 第七条　房屋权属登记按照权属范围以幢、套（间）以及有权属界线的部分为基本单位进行。

[第 7 条 · 登记的基本单位 · 查看 Lean 形式化](吉林市房屋权属登记条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记的基本单位。按权属范围以幢、套间及有权属界线的部分为基本单位。 -/
inductive BuildingUnit where
  | wholeBuilding | apartmentOrRoom | part
def validRegistrationUnit (unit : BuildingUnit) (withinTitleScope hasTitleBoundary : Bool) : Bool :=
  withinTitleScope && match unit with
  | .wholeBuilding | .apartmentOrRoom => true
  | .part => hasTitleBoundary
theorem partRegistrationRequiresBoundary (withinTitleScope hasTitleBoundary : Bool) :
    validRegistrationUnit .part withinTitleScope hasTitleBoundary = true ↔
      withinTitleScope = true ∧ hasTitleBoundary = true := by
  simp [validRegistrationUnit, Bool.and_eq_true]
example : validRegistrationUnit .apartmentOrRoom true false = true := by decide
example : validRegistrationUnit .part true false = false := by decide
```

</details>

> 第八条　房屋权属登记分为：初始登记、转移登记、变更登记、他项权利登记、注销登记以及其他登记。

[第 8 条 · 房屋权属登记类型 · 查看 Lean 形式化](吉林市房屋权属登记条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋权属登记类型。分类包括初始、转移、变更、他项权利、注销以及其他登记。 -/
inductive TitleRegistrationAction where
  | establishesTitle | transfersTitle | changesTitle | registersEncumbrance | cancelsTitle | other
inductive TitleRegistrationCategory where
  | initial | transfer | alteration | encumbrance | cancellation | other
  deriving DecidableEq
def titleRegistrationCategory : TitleRegistrationAction → TitleRegistrationCategory
  | .establishesTitle => .initial
  | .transfersTitle => .transfer
  | .changesTitle => .alteration
  | .registersEncumbrance => .encumbrance
  | .cancelsTitle => .cancellation
  | .other => .other
theorem titleRegistrationClassification :
    titleRegistrationCategory .registersEncumbrance = .encumbrance ∧
    titleRegistrationCategory .cancelsTitle = .cancellation := by decide
example : titleRegistrationCategory .establishesTitle = .initial := by decide
example : titleRegistrationCategory .cancelsTitle ≠ .transfer := by decide
```

</details>

> 第二十五条　尚未办理初始登记的房屋，一般不予办理转移登记、变更登记、他项权利登记、注销登记以及其他登记。

[第 25 条 · 先行初始登记原则 · 查看 Lean 形式化](吉林市房屋权属登记条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 先行初始登记原则。尚未办初始登记，一般不办其他五类登记。 -/
inductive RegistrationRequest where
  | initial | transfer | variation | encumbrance | cancellation | other
  deriving DecidableEq
def blockedByMissingInitialTitle (request : RegistrationRequest) (initialCompleted : Bool) : Bool :=
  (request != .initial) && !initialCompleted
theorem defaultTitleTransferBlockIff (initialCompleted : Bool) :
    blockedByMissingInitialTitle .transfer initialCompleted = true ↔ initialCompleted = false := by
  cases initialCompleted <;> decide
example : blockedByMissingInitialTitle .cancellation false = true := by decide
example : blockedByMissingInitialTitle .initial false = false := by decide
```

</details>

> 第四十四条　人民法院预查封法律规定范围内、尚未进行权属登记的房屋，登记机关应当办理预查封登记。
> 人民法院办理房屋预查封登记，除法律文书外，还应当依法向登记机关提供准确的预查封房屋的有关资料。

[第 44 条 · 房屋预查封登记 · 查看 Lean 形式化](吉林市房屋权属登记条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋预查封登记。人民法院预查封法定范围内、尚未登记权属的房屋，登记机关应办理预查封登记。 -/
def advanceSeizureRegistrationRequired (courtAdvanceSeized inLegalScope registered : Bool) :
    Bool :=
  courtAdvanceSeized && inLegalScope && !registered

theorem existingTitleExcludesAdvanceSeizureRegistration (courtAdvanceSeized inLegalScope : Bool) :
    advanceSeizureRegistrationRequired courtAdvanceSeized inLegalScope true = false := by
  simp [advanceSeizureRegistrationRequired]

example : advanceSeizureRegistrationRequired true true false = true := rfl
example : advanceSeizureRegistrationRequired true true true = false := rfl
```

</details>

### [吉林市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b)

索引公布日 2020-08-07，施行日 2020-08-07。

> 第十二条　市精神文明建设工作机构可以根据文明行为促进工作需要，确定其他需要重点治理的不文明行为，经本级精神文明建设委员会讨论通过后向社会公布；根据本区域文明行为促进工作的现状和目标，提出重点治理工作方案，经本级精神文明建设委员会同意后组织实施；根据文明行为促进工作的实际，可以对重点治理的不文明行为以适当形式予以曝光。
> 推进与保障

[第 12 条 · 重点治理行为公布与方案实施 · 查看 Lean 形式化](吉林市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点治理行为公布与方案实施。市精神文明建设工作机构公布根据工作需要确定的其他重点治理行为，须经本级委员会讨论通过；实施根据本区域现状和目标提出的工作方案，须经本级委员会同意。 -/
def mayPublishPriorityConduct (promotionNeeds committeePassed : Bool) : Prop :=
  promotionNeeds = true ∧ committeePassed = true

def mayImplementPriorityPlan (basedOnLocalConditionsAndGoals committeeAgreed : Bool) : Prop :=
  basedOnLocalConditionsAndGoals = true ∧ committeeAgreed = true

theorem publication_requires_committee_passage {needs passed : Bool}
    (h : mayPublishPriorityConduct needs passed) : passed = true := h.2

example : mayPublishPriorityConduct true true := by unfold mayPublishPriorityConduct; decide
example : ¬ mayPublishPriorityConduct true false := by unfold mayPublishPriorityConduct; decide
example : mayImplementPriorityPlan true true := by unfold mayImplementPriorityPlan; decide
example : ¬ mayImplementPriorityPlan true false := by unfold mayImplementPriorityPlan; decide
```

</details>

> 第十五条　市、县（市）区人民政府及有关部门应当制定关爱道德模范、身边好人、优秀志愿者等文明行为先进人物的政策，对生活有困难的文明行为先进人物给予帮扶；对因实施文明行为遇到纠纷的先进人物提供必要的法律援助或司法救助。
> 鼓励用人单位在同等条件下优先录用或者聘用文明行为先进人物。

[第 15 条 · 先进人物帮扶与法律援助或司法救助 · 查看 Lean 形式化](吉林市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 先进人物帮扶与法律援助或司法救助。困难帮扶以先进人物生活困难为条件，救助义务以先进人物因实施文明行为遇到纠纷为条件。 -/
def livelihoodSupportRequired (recognized hardship : Bool) : Prop :=
  recognized = true ∧ hardship = true

def legalSupportRequired (recognized disputeFromCivilConduct : Bool) : Prop :=
  recognized = true ∧ disputeFromCivilConduct = true

theorem civil_conduct_dispute_triggers_assistance : legalSupportRequired true true :=
  ⟨rfl, rfl⟩

example : livelihoodSupportRequired true true := by unfold livelihoodSupportRequired; decide
example : ¬ livelihoodSupportRequired true false := by unfold livelihoodSupportRequired; decide
example : legalSupportRequired true true := by unfold legalSupportRequired; decide
example : ¬ legalSupportRequired true false := by unfold legalSupportRequired; decide
```

</details>

> 第十九条　违反本条例文明行为规定，情节恶劣、社会影响较大的，行政执法部门可以依法将单位或者个人不文明行为纳入信用记录，必要时可以向其上级主管部门或者所在单位通报。

[第 19 条 · 信用记录与必要时通报 · 查看 Lean 形式化](吉林市文明行为促进条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用记录与必要时通报。行政执法部门依法纳入信用记录须具备违反条例、情节恶劣和社会影响较大等条件；如需通报，还须有必要性，通报对象为上级主管部门或所在单位。 -/
def creditEntryEligible (violation egregious majorImpact lawful : Bool) : Prop :=
  violation = true ∧ egregious = true ∧ majorImpact = true ∧ lawful = true

def notificationEligible (violation egregious majorImpact lawful necessary : Bool) : Prop :=
  creditEntryEligible violation egregious majorImpact lawful ∧ necessary = true

theorem notification_requires_necessity {violation egregious majorImpact lawful necessary : Bool}
    (h : notificationEligible violation egregious majorImpact lawful necessary) :
    necessary = true := h.2

example : creditEntryEligible true true true true := by unfold creditEntryEligible; decide
example : ¬ creditEntryEligible true true false true := by unfold creditEntryEligible; decide
example : notificationEligible true true true true true := by
  unfold notificationEligible creditEntryEligible
  decide
example : ¬ notificationEligible true true true true false := by
  unfold notificationEligible creditEntryEligible
  decide
```

</details>

### [吉林市旅游条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5)

索引公布日 2007-01-31，施行日 2007-04-01。

> 第四十九条　旅游经营者对旅游活动中可能危及旅游者人身和财产安全的情况，应当事先向旅游者做出真实说明和明确警示。

[第 49 条 · 旅游经营者在可能危及旅游者人身或财产安全的活动中的事前告知 · 查看 Lean 形式化](吉林市旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游经营者在可能危及旅游者人身或财产安全的活动中的事前告知。可能危及人身或财产安全时，经营者须事先真实说明并明确警示。 -/
def article49Notice (personalRisk propertyRisk truthfulEarly clearEarly : Bool) : Bool :=
  !(personalRisk || propertyRisk) || (truthfulEarly && clearEarly)

theorem article49_warning_met (personalRisk propertyRisk truthfulEarly clearEarly : Bool)
    (risk : personalRisk = true ∨ propertyRisk = true)
    (explanation : truthfulEarly = true) (warning : clearEarly = true) :
    article49Notice personalRisk propertyRisk truthfulEarly clearEarly = true := by
  rcases risk with h | h <;> simp [article49Notice, h, explanation, warning]

example : article49Notice false true true true = true := by decide
example : article49Notice true false true false = false := by decide
```

</details>

> 第五十一条　旅游景区、景点管理机构对具有一定危险性的区域或者项目应当设立明显的提示或者警示标志，并设置必要的安全保护设施。

[第 51 条 · 旅游景区、景点管理机构对具有一定危险性的区域或项目的管理 · 查看 Lean 形式化](吉林市旅游条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游景区、景点管理机构对具有一定危险性的区域或项目的管理。具有一定危险性的区域或项目须有明显提示或警示标志，并有必要的安全保护设施。 -/
def article51Measures (dangerousArea dangerousActivity visibleNotice visibleWarning
    facilities : Bool) : Bool :=
  !(dangerousArea || dangerousActivity) || ((visibleNotice || visibleWarning) && facilities)

theorem article51_requires_facilities
    (dangerousArea dangerousActivity visibleNotice visibleWarning facilities : Bool)
    (risk : dangerousArea = true ∨ dangerousActivity = true)
    (missing : facilities = false) :
    article51Measures dangerousArea dangerousActivity visibleNotice visibleWarning facilities = false := by
  rcases risk with h | h <;> simp [article51Measures, h, missing]

example : article51Measures true false false true true = true := by decide
example : article51Measures false true true false false = false := by decide
```

</details>

### [吉林市无偿献血条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf9ba50024d7)

索引公布日 2023-06-28，施行日 2023-08-01。

> 第一条　为动员和组织公民无偿献血，保证医疗临床用血需要和献血者、用血者身体健康，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](吉林市无偿献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。动员、组织公民无偿献血并保障临床用血需求是条例所列目的。 -/
def servesDonationAndDemand (organizesDonation meetsClinicalDemand : Bool) : Bool :=
  organizesDonation && meetsClinicalDemand

theorem servesDonationAndDemandWhen (meetsClinicalDemand : Bool) : servesDonationAndDemand true meetsClinicalDemand = meetsClinicalDemand := by
  simp [servesDonationAndDemand]

example : servesDonationAndDemand true true = true := by decide
example : servesDonationAndDemand true false = false := by decide
```

</details>

> 第四条　市卫生健康主管部门是本市献血工作的主管部门，负责血液采集、使用和血液质量安全的监督管理以及血液调剂的管理。
> 县（市）、区卫生健康主管部门按照职责分工负责本辖区的献血相关工作。

[第 4 条 · 第二款职责分工 · 查看 Lean 形式化](吉林市无偿献血条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款职责分工。县（市）、区卫生健康主管部门依职责分工负责辖区献血工作。 -/
def localHealthAuthorityAssignment (withinJurisdiction withinAssignedDuties : Bool) : Bool :=
  withinJurisdiction && withinAssignedDuties

theorem localHealthAuthorityAssignmentWhen (withinAssignedDuties : Bool) : localHealthAuthorityAssignment true withinAssignedDuties = withinAssignedDuties := by
  simp [localHealthAuthorityAssignment]

example : localHealthAuthorityAssignment true true = true := by decide
example : localHealthAuthorityAssignment true false = false := by decide
```

</details>

> 第五条　市、县（市）、区人民政府有关部门和有关单位应当按照各自职责，协同做好献血相关工作：
> （一）财政部门应当按照预算安排保障献血工作的日常和专项经费；
> （二）规划和自然资源主管部门应当将固定献血点的设置纳入城乡规划体系，并符合规定的交通便利、人流密集等条件；
> （三）城市管理行政执法部门和公安交通管理部门应当保障流动献血点设置在交通便利、人流密集的区域，并为采血、取血车辆停靠提供便利条件；
> （四）市政公用设施主管部门应当配合做好固定献血点相关配套设施建设工作；
> （五）教育主管部门和学校应当将献血的科学知识纳入学生健康卫生教育内容；
> （六）工会、共产主义青年团、妇女联合会、红十字会等团体、社区居民（村民）委员会和企业事业单位应当依法积极参与、推动献血工作；
> （七）广播、电视、报刊、网络等媒体和公共场所的广告媒介和宣传栏应当开展献血的社会公益性宣传，及时发布相关信息。

[第 5 条 · 第一项经费保障 · 查看 Lean 形式化](吉林市无偿献血条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项经费保障。财政部门按预算安排保障日常和专项经费。 -/
def fundingBudgetCoverage (dailyFunds specialFunds : Bool) : Bool :=
  dailyFunds && specialFunds

theorem fundingBudgetCoverageWhen (specialFunds : Bool) : fundingBudgetCoverage true specialFunds = specialFunds := by
  simp [fundingBudgetCoverage]

example : fundingBudgetCoverage true true = true := by decide
example : fundingBudgetCoverage true false = false := by decide
```

</details>

> 第八条　公民的献血年龄、献血间隔、献血数量按照国家和省有关规定执行。

[第 8 条 · 国家和省规定的适用项目 · 查看 Lean 形式化](吉林市无偿献血条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家和省规定的适用项目。献血年龄、间隔、数量均适用国家和省有关规定。 -/
def donationRequirementsCompliant (ageComplies intervalComplies quantityComplies : Bool) : Bool :=
  ageComplies && intervalComplies && quantityComplies

theorem donationRequirementsCompliantWhen (quantityComplies : Bool) : donationRequirementsCompliant true true quantityComplies = quantityComplies := by
  simp [donationRequirementsCompliant]

example : donationRequirementsCompliant true true true = true := by decide
example : donationRequirementsCompliant true true false = false := by decide
```

</details>

> 第十条　在本市献血的献血者及其配偶、父母、子女临床用血的，按照下列规定免费用血，免费用血量累计计算：
> （一）全血献血量累计不足1000毫升或者单采血小板不足5个治疗量的，献血者可享受献血量2倍的免费用血，其配偶、父母、子女可享受献血量等量的免费用血；
> （二）全血献血量累计1000毫升至2000毫升或者单采血小板5至10个治疗量（均含本数）的，献血者可享受献血量3倍的免费用血，其配偶、父母、子女可享受献血量等量的免费用血；
> （三）献血累计10次以上的，献血者可终生免费用血，其配偶、父母、子女可享受献血量2倍的免费用血；
> （四）献血者死亡的，不影响其配偶、父母、子女享受的免费用血量；
> 全血和单采血小板可累计计算，1个治疗量单采血小板按200毫升全血计算。

[第 10 条 · 第四项额度维持 · 查看 Lean 形式化](吉林市无偿献血条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项额度维持。捐献者死亡时维持其配偶、父母、子女的免费用血额度。 -/
def survivingFamilyAllowanceProtected (donorDeceased isListedRelative : Bool) : Bool :=
  donorDeceased && isListedRelative

theorem survivingFamilyAllowanceProtectedWhen (isListedRelative : Bool) : survivingFamilyAllowanceProtected true isListedRelative = isListedRelative := by
  simp [survivingFamilyAllowanceProtected]

example : survivingFamilyAllowanceProtected true true = true := by decide
example : survivingFamilyAllowanceProtected true false = false := by decide
```

</details>

> 第十一条　吉林市红十字中心血站（以下称市中心血站）是本市行政区域内唯一法定的采供血机构。其主要职责是：
> （一）按照相关规划和要求在市、县（市）、区设置固定、流动献血点，为献血者提供安全、卫生的环境和符合相关标准的采血设施设备；
> （二）按照上级卫生健康主管部门的要求，在规定范围内开展献血者的招募、血液的采集与制备、储存、临床用血供应以及用血的业务指导等工作；
> （三）承担吉林市中心血站桦甸分站（以下简称桦甸分站）和储血分库的质量控制以及业务培训和指导；
> （四）承担采集血液的集中检测。
> 桦甸分站负责本辖区的血液采集、制备、储存、临床用血供应工作。
> 其他单位和个人不得从事采供血活动。

[第 11 条 · 第三款禁止规定 · 查看 Lean 形式化](吉林市无偿献血条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款禁止规定。其他单位和个人不得从事采供血活动。 -/
def otherSupplierProhibited (isOtherSupplier undertakesSupply : Bool) : Bool :=
  isOtherSupplier && undertakesSupply

theorem otherSupplierProhibitedWhen (undertakesSupply : Bool) : otherSupplierProhibited true undertakesSupply = undertakesSupply := by
  simp [otherSupplierProhibited]

example : otherSupplierProhibited true true = true := by decide
example : otherSupplierProhibited true false = false := by decide
```

</details>

> 第十二条　从事采供血工作的人员和储血分库的专业技术人员必须具备相应的执业资格并符合从业规定。

[第 12 条 · 从业资格 · 查看 Lean 形式化](吉林市无偿献血条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从业资格。相关人员同时须具备相应执业资格并符合从业规定。 -/
def staffQualificationCompliant (hasLicense meetsPracticeRules : Bool) : Bool :=
  hasLicense && meetsPracticeRules

theorem staffQualificationCompliantWhen (meetsPracticeRules : Bool) : staffQualificationCompliant true meetsPracticeRules = meetsPracticeRules := by
  simp [staffQualificationCompliant]

example : staffQualificationCompliant true true = true := by decide
example : staffQualificationCompliant true false = false := by decide
```

</details>

> 第十三条　市中心血站及其桦甸分站、储血分库必须根据国家规定的标准进行血液采集、检测、制备、储存、运输，保障临床用血安全。
> 禁止向医疗机构提供不符合国家规定标准的血液。

[第 13 条 · 第二款供应禁止 · 查看 Lean 形式化](吉林市无偿献血条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款供应禁止。禁止向医疗机构提供未达到国家规定标准的血液。 -/
def supplyToMedicalFacilityProhibited (medicalFacility failsNationalStandard : Bool) : Bool :=
  medicalFacility && failsNationalStandard

theorem supplyToMedicalFacilityProhibitedWhen (failsNationalStandard : Bool) : supplyToMedicalFacilityProhibited true failsNationalStandard = failsNationalStandard := by
  simp [supplyToMedicalFacilityProhibited]

example : supplyToMedicalFacilityProhibited true true = true := by decide
example : supplyToMedicalFacilityProhibited true false = false := by decide
```

</details>

> 第十四条　市中心血站及其桦甸分站应当对符合献血条件的有献血意愿人员登记相关信息，建立全血、成分血捐献者信息数据库，并为献血者保密。
> 未经许可，任何单位和个人不得擅自采集和传播他人的采血、供血、用血信息。

[第 14 条 · 第二款信息保护 · 查看 Lean 形式化](吉林市无偿献血条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款信息保护。未经许可擅自采集或传播他人采血、供血、用血信息受禁止。 -/
def unauthorizedInformationActionProhibited (unauthorized collectsOrSharesOthersData : Bool) : Bool :=
  unauthorized && collectsOrSharesOthersData

theorem unauthorizedInformationActionProhibitedWhen (collectsOrSharesOthersData : Bool) : unauthorizedInformationActionProhibited true collectsOrSharesOthersData = collectsOrSharesOthersData := by
  simp [unauthorizedInformationActionProhibited]

example : unauthorizedInformationActionProhibited true true = true := by decide
example : unauthorizedInformationActionProhibited true false = false := by decide
```

</details>

> 第十六条　医疗机构开展自身输血工作必须符合相关技术规范要求，其血液不得用于他人。

[第 16 条 · 他人使用禁止 · 查看 Lean 形式化](吉林市无偿献血条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 他人使用禁止。自身输血所用血液不得用于他人。 -/
def bloodUseProhibited (fromAutologousTransfusion intendedForAnotherPerson : Bool) : Bool :=
  fromAutologousTransfusion && intendedForAnotherPerson

theorem bloodUseProhibitedWhen (intendedForAnotherPerson : Bool) : bloodUseProhibited true intendedForAnotherPerson = intendedForAnotherPerson := by
  simp [bloodUseProhibited]

example : bloodUseProhibited true true = true := by decide
example : bloodUseProhibited true false = false := by decide
```

</details>

> 第十七条　在本市献血的献血者及其配偶、父母、子女在本地或者异地临床用血的，可按照本条例第十条规定的免费用血量，到市中心血站报销用血费用。报销时应当提供下列材料：
> （一）献血者本人用血的，提供献血者身份证、献血证和医疗机构临床用血收据的原件及复印件；
> （二）献血者配偶、父母、子女用血的，提供献血者身份证、用血者身份证、献血证、户口簿或者公安机关出具的亲属关系证明和医疗机构临床用血收据的原件及复印件。献血者死亡的，用血者须提供死亡证明材料。
> 按照前款规定，献血者异地用血无法提供医疗机构临床用血收据原件的，应当提供加盖报销单位印章的复印件及报销情况证明材料。
> 禁止冒用、借用、租用他人献血证。

[第 17 条 · 第一项本人报销材料 · 查看 Lean 形式化](吉林市无偿献血条例.lean#L172)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项本人报销材料。本人申请报销时提交身份证、献血证和医疗机构临床用血收据原件和复印件。 -/
def selfReimbursementDocumentsComplete (hasId hasDonationCertificate hasClinicalReceipt : Bool) : Bool :=
  hasId && hasDonationCertificate && hasClinicalReceipt

theorem selfReimbursementDocumentsCompleteWhen (hasClinicalReceipt : Bool) : selfReimbursementDocumentsComplete true true hasClinicalReceipt = hasClinicalReceipt := by
  simp [selfReimbursementDocumentsComplete]

example : selfReimbursementDocumentsComplete true true true = true := by decide
example : selfReimbursementDocumentsComplete true true false = false := by decide
```

</details>

> 第十八条　临床用血时，医疗机构应当为用血者提供单独的用血收据。

[第 18 条 · 单独出具用血收据 · 查看 Lean 形式化](吉林市无偿献血条例.lean#L190)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单独出具用血收据。医疗机构在临床用血时须单独向用血者提供用血收据。 -/
def receiptDutyApplies (medicalFacility clinicalBloodUse : Bool) : Bool :=
  medicalFacility && clinicalBloodUse

theorem receiptDutyAppliesWhen (clinicalBloodUse : Bool) : receiptDutyApplies true clinicalBloodUse = clinicalBloodUse := by
  simp [receiptDutyApplies]

example : receiptDutyApplies true true = true := by decide
example : receiptDutyApplies true false = false := by decide
```

</details>

> 第二十条　违反本条例规定，有下列行为的，由市卫生健康主管部门予以处罚；同一个违法行为违反多个法律规范应当给予罚款处罚的，按照罚款数额高的规定处罚；涉嫌犯罪的，移交司法机关处理：
> （一）违反第九条第二款、第十一条第三款规定，买卖无偿献血的血液或者擅自从事采供血活动的，没收违法所得，并处以50000元至100000元的罚款。
> （二）违反第十五条第一款规定，医疗临床用血运输、储存不符合国家规定标准的，责令改正，并处以5000元至10000元的罚款。
> （三）违反第十七条第三款规定，冒用、借用、租用他人献血证的，没收违法所得，并处以1000元的罚款。
> 违反第九条第三款、第四款规定，冒名顶替献血造成严重后果或者恶意献血的，依法承担法律责任。
> 违反第十四条第二款规定，擅自采集他人献血相关信息的，由市卫生健康主管部门责令改正；传播他人献血相关信息的，依法承担相应的法律责任。
> 违反第十五条第三款规定，医疗机构临床用血擅自调剂造成严重后果的，依法承担相应的法律责任。

[第 20 条 · 第一款移交司法机关 · 查看 Lean 形式化](吉林市无偿献血条例.lean#L204)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款移交司法机关。条例所涉违法行为涉嫌犯罪的，移交司法机关。 -/
def referSuspectedViolation (coveredViolation suspectedCrime : Bool) : Bool :=
  coveredViolation && suspectedCrime

theorem referSuspectedViolationWhen (suspectedCrime : Bool) : referSuspectedViolation true suspectedCrime = suspectedCrime := by
  simp [referSuspectedViolation]

example : referSuspectedViolation true true = true := by decide
example : referSuspectedViolation true false = false := by decide
```

</details>

> 第二十一条　卫生健康主管部门、市中心血站及其工作人员违反本条例有关规定的，依据有关法律、法规予以处罚；涉嫌犯罪的，移交司法机关处理。

[第 21 条 · 涉嫌犯罪时移交 · 查看 Lean 形式化](吉林市无偿献血条例.lean#L224)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉嫌犯罪时移交。所列机关、机构或工作人员违反条例且涉嫌犯罪的，须移交司法机关。 -/
def referSuspectedStaffViolation (coveredActorViolation suspectedCrime : Bool) : Bool :=
  coveredActorViolation && suspectedCrime

theorem referSuspectedStaffViolationWhen (suspectedCrime : Bool) : referSuspectedStaffViolation true suspectedCrime = suspectedCrime := by
  simp [referSuspectedStaffViolation]

example : referSuspectedStaffViolation true true = true := by decide
example : referSuspectedStaffViolation true false = false := by decide
```

</details>

> 第二十二条　本条例下列用语的含义是：
> （一）高危行为献血者，是指具有静脉药瘾史、男男性行为或者具有经血液传播疾病（艾滋病、丙型肝炎、乙型肝炎、梅毒等）风险的献血者；
> （二）单采血小板，是指使用血细胞分离机在全封闭的条件下自动将符合要求的献血者血液中的血小板分离并去除白细胞后悬浮于一定量的血浆内的单采成分血；
> （三）免费用血，是指累计临床用血量在本条例第十条规定数量内，无偿献血者及其配偶、父母、子女用血时，不承担采供血机构血液采集、储存、分离、检验等成本费用，但承担医疗机构配血、储血等相关费用。
> （四）自身输血，是指采用患者自身的血液或者血液成分，以满足本人手术或者紧急情况需要的一种输血治疗。

[第 22 条 · 第三项费用范围 · 查看 Lean 形式化](吉林市无偿献血条例.lean#L238)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项费用范围。无偿献血者和列明亲属在第十条额度内免负担采供血机构所列成本。 -/
def collectionCostsWaived (coveredBeneficiary withinAllowance : Bool) : Bool :=
  coveredBeneficiary && withinAllowance

theorem collectionCostsWaivedWhen (withinAllowance : Bool) : collectionCostsWaived true withinAllowance = withinAllowance := by
  simp [collectionCostsWaived]

example : collectionCostsWaived true true = true := by decide
example : collectionCostsWaived true false = false := by decide
```

</details>

### [吉林市无规定动物疫病区建设管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b)

索引公布日 2011-10-09。

> 第一条　为有效预防、控制和扑灭动物疫病，保障吉林（中国—新加坡）食品区（以下简称食品区）建设的顺利进行，促进畜牧业、食品加工业发展，根据《中华人民共和国动物防疫法》和有关法律、法规，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例旨在保障食品区建设并促进畜牧和食品加工业发展。 -/
def supportsFoodZoneAndIndustry (supportsFoodZone promotesIndustry : Bool) : Bool :=
  supportsFoodZone && promotesIndustry

theorem supportsFoodZoneAndIndustryWhen (promotesIndustry : Bool) : supportsFoodZoneAndIndustry true promotesIndustry = promotesIndustry := by
  simp [supportsFoodZoneAndIndustry]

example : supportsFoodZoneAndIndustry true true = true := by decide
example : supportsFoodZoneAndIndustry true false = false := by decide
```

</details>

> 第二条　本市按照国家规定的条件和标准，以食品区（包括永吉县岔路河镇、万昌镇、一拉溪镇、金家乡、黄榆乡全部行政区域和双河镇、西阳镇部分行政区域，面积为1450平方公里）为核心，在永吉县行政区域内建设无规定动物疫病区（以下简称无疫区），在磐石市、桦甸市、船营区、丰满区的行政区域内建设无疫区的缓冲区。

[第 2 条 · 缓冲区范围中的两市 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 缓冲区范围中的两市。磐石市和桦甸市行政区域均为条例所列缓冲区。 -/
def bufferAreaJurisdiction (inPanshi inHuadian : Bool) : Bool :=
  inPanshi || inHuadian

theorem bufferAreaJurisdictionWhen (inHuadian : Bool) : bufferAreaJurisdiction true inHuadian = true := by
  simp [bufferAreaJurisdiction]

example : bufferAreaJurisdiction false true = true := by decide
example : bufferAreaJurisdiction false false = false := by decide
```

</details>

> 第五条　永吉县人民政府和管委会兽医主管部门（以下简称兽医主管部门）按照职责分工负责无疫区建设、管理工作。
> 动物卫生监督机构负责动物、动物产品的检疫工作和其他有关动物防疫的监督管理执法工作。
> 动物疫病预防控制机构负责动物疫病的监测、检测、诊断、流行病学调查、疫情报告及其他预防、控制等技术工作。
> 交通运输、卫生等部门按照各自职责，依法做好无疫区建设、管理有关工作。

[第 5 条 · 首款职责 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款职责。永吉县人民政府及管委会兽医主管部门按分工负责建设、管理。 -/
def veterinaryDepartmentAssignment (listedDepartment withinAssignedDuties : Bool) : Bool :=
  listedDepartment && withinAssignedDuties

theorem veterinaryDepartmentAssignmentWhen (withinAssignedDuties : Bool) : veterinaryDepartmentAssignment true withinAssignedDuties = withinAssignedDuties := by
  simp [veterinaryDepartmentAssignment]

example : veterinaryDepartmentAssignment true true = true := by decide
example : veterinaryDepartmentAssignment true false = false := by decide
```

</details>

> 第六条　吉林市人民政府、永吉县人民政府和管委会应当建立稳定的投入机制，保证基础设施、设备建设和日常运转维护的经费投入，将规定动物疫病预防、控制、扑灭、检疫和监督管理等无疫区建设所需经费纳入本级财政预算，保证动物卫生监督机构和动物疫病预防控制机构的人员和设施设备的配置达到国家规定的标准，具备相应的动物卫生监督管理能力和动物疫病预防、控制能力。

[第 6 条 · 财政投入 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政投入。列明的政府与管委会应将无疫区建设所需经费纳入本级财政预算。 -/
def constructionBudgetDuty (listedGovernmentOrCommittee zoneConstructionExpenditure : Bool) : Bool :=
  listedGovernmentOrCommittee && zoneConstructionExpenditure

theorem constructionBudgetDutyWhen (zoneConstructionExpenditure : Bool) : constructionBudgetDuty true zoneConstructionExpenditure = zoneConstructionExpenditure := by
  simp [constructionBudgetDuty]

example : constructionBudgetDuty true true = true := by decide
example : constructionBudgetDuty true false = false := by decide
```

</details>

> 第八条　永吉县人民政府和管委会应当根据畜牧业生产现状，在准确掌握动物繁育、饲养、流通、进出口、屠宰、加工和疫情信息等基本情况的基础上，按照国家、省规定的条件和技术规范组织制定无疫区建设规划，经批准后实施。

[第 8 条 · 规划批准程序 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划批准程序。无疫区建设规划组织制定后，须经批准方可实施。 -/
def planImplementationAllowed (planFormulated planApproved : Bool) : Bool :=
  planFormulated && planApproved

theorem planImplementationAllowedWhen (planApproved : Bool) : planImplementationAllowed true planApproved = planApproved := by
  simp [planImplementationAllowed]

example : planImplementationAllowed true true = true := by decide
example : planImplementationAllowed true false = false := by decide
```

</details>

> 第十条　永吉县人民政府和管委会应当设立动物、动物产品过境和进入无疫区的指定通道。
> 在进入无疫区的主要交通道口及口岸设立动物卫生监督检查站，配备检疫、消毒、交通和信息传输的设施设备，完善运行机制，对动物及其产品实施严格的监督检查，并且向社会公布。
> 进入无疫区的主要公路和饲养、交易集中区应当在明显位置设置无疫区警示标志。

[第 10 条 · 第三款警示标志 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款警示标志。进区主要公路及饲养、交易集中区明显位置均须设置警示标志。 -/
def warningSignRequired (mainAccessRoad concentratedSite : Bool) : Bool :=
  mainAccessRoad || concentratedSite

theorem warningSignRequiredWhen (concentratedSite : Bool) : warningSignRequired true concentratedSite = true := by
  simp [warningSignRequired]

example : warningSignRequired false true = true := by decide
example : warningSignRequired false false = false := by decide
```

</details>

> 第十一条　无疫区建成后的申报工作，按照国家有关规定执行。
> 第3章 规定动物疫病的预防

[第 11 条 · 建成后申报 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建成后申报。建成后的无疫区申报执行国家有关规定。 -/
def nationalFilingRulesApply (zoneCompleted submittingApplication : Bool) : Bool :=
  zoneCompleted && submittingApplication

theorem nationalFilingRulesApplyWhen (submittingApplication : Bool) : nationalFilingRulesApply true submittingApplication = submittingApplication := by
  simp [nationalFilingRulesApply]

example : nationalFilingRulesApply true true = true := by decide
example : nationalFilingRulesApply true false = false := by decide
```

</details>

> 第十三条　动物饲养场所、隔离场所、屠宰加工场所、无害化处理场所，应当符合国家规定的动物防疫标准，并且取得动物防疫合格证。

[第 13 条 · 场所合规条件 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场所合规条件。列明场所须达到国家规定标准且取得动物防疫合格证。 -/
def premisesConditionsSatisfied (meetsNationalStandard holdsCertificate : Bool) : Bool :=
  meetsNationalStandard && holdsCertificate

theorem premisesConditionsSatisfiedWhen (holdsCertificate : Bool) : premisesConditionsSatisfied true holdsCertificate = holdsCertificate := by
  simp [premisesConditionsSatisfied]

example : premisesConditionsSatisfied true true = true := by decide
example : premisesConditionsSatisfied true false = false := by decide
```

</details>

> 第十四条　兽医主管部门应当规范疫情确认程序，健全疫情报告制度，完善疫情测报预警体系；有针对性地开展区域内流行病学监测与调查，掌握相关基础情况，并且按照有关规定及时、准确报告疫情。

[第 14 条 · 报告义务 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告义务。依有关规定报告疫情应兼具及时性和准确性。 -/
def reportingDutyFulfilled (timely accurate : Bool) : Bool :=
  timely && accurate

theorem reportingDutyFulfilledWhen (accurate : Bool) : reportingDutyFulfilled true accurate = accurate := by
  simp [reportingDutyFulfilled]

example : reportingDutyFulfilled true true = true := by decide
example : reportingDutyFulfilled true false = false := by decide
```

</details>

> 第十八条　无疫区内生产经营或者使用的动物饲料和饲料添加剂必须符合国家规定的标准，动物源性原料必须经检疫合格后，方可以使用。

[第 18 条 · 饲料和饲料添加剂标准 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饲料和饲料添加剂标准。无疫区中生产经营或使用的动物饲料及饲料添加剂须符合国家标准。 -/
def feedStandardApplies (inDiseaseFreeZone coveredFeedActivity : Bool) : Bool :=
  inDiseaseFreeZone && coveredFeedActivity

theorem feedStandardAppliesWhen (coveredFeedActivity : Bool) : feedStandardApplies true coveredFeedActivity = coveredFeedActivity := by
  simp [feedStandardApplies]

example : feedStandardApplies true true = true := by decide
example : feedStandardApplies true false = false := by decide
```

</details>

> 第十九条　从事动物饲养、屠宰、经营、隔离、运输及动物产品生产、经营、加工、贮藏等活动的单位和个人对动物疫病预防控制机构依法实施的动物疫病监测、检测和免疫，应当予以配合，不得拒绝或者阻碍。
> 第4章 规定动物疫病的控制和扑灭

[第 19 条 · 配合义务 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L157)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配合义务。列明主体应配合机构依法开展的列明工作，不得拒绝或阻碍。 -/
def cooperationDutyApplies (coveredActor authorizedAgencyAction : Bool) : Bool :=
  coveredActor && authorizedAgencyAction

theorem cooperationDutyAppliesWhen (authorizedAgencyAction : Bool) : cooperationDutyApplies true authorizedAgencyAction = authorizedAgencyAction := by
  simp [cooperationDutyApplies]

example : cooperationDutyApplies true true = true := by decide
example : cooperationDutyApplies true false = false := by decide
```

</details>

> 第二十二条　任何单位和个人不得瞒报、谎报、迟报动物疫情，不得授意他人瞒报、谎报、迟报动物疫情，不得阻碍他人报告动物疫情。
> 动物疫情按照国家规定统一发布，任何单位和个人不得擅自发布。

[第 22 条 · 第二款擅自发布 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L172)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款擅自发布。单位或个人未经授权不得发布动物疫情。 -/
def publicationProhibited (publishesOutbreak unauthorized : Bool) : Bool :=
  publishesOutbreak && unauthorized

theorem publicationProhibitedWhen (unauthorized : Bool) : publicationProhibited true unauthorized = unauthorized := by
  simp [publicationProhibited]

example : publicationProhibited true true = true := by decide
example : publicationProhibited true false = false := by decide
```

</details>

> 第二十三条　发生规定动物疫病时，兽医主管部门应当立即启动规定动物疫病控制应急预案，组织调查疫源，划定疫点、疫区和受威胁区，并且报请永吉县人民政府和管委会按照规定程序发布疫区封锁令，对疫点、疫区实行封锁。

[第 23 条 · 报请程序 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L187)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报请程序。发生规定动物疫病时，兽医主管部门须报请永吉县人民政府和管委会依程序发布封锁令。 -/
def lockdownOrderRequestDuty (listedOutbreak responsibleVeterinaryAuthority : Bool) : Bool :=
  listedOutbreak && responsibleVeterinaryAuthority

theorem lockdownOrderRequestDutyWhen (responsibleVeterinaryAuthority : Bool) : lockdownOrderRequestDuty true responsibleVeterinaryAuthority = responsibleVeterinaryAuthority := by
  simp [lockdownOrderRequestDuty]

example : lockdownOrderRequestDuty true true = true := by decide
example : lockdownOrderRequestDuty true false = false := by decide
```

</details>

> 第二十四条　吉林市人民政府、永吉县人民政府和管委会应当组织有关部门对疫点、疫区采取下列控制、扑灭措施：
> （一）在出入疫区的道路设立检疫消毒点，对出入人员、运输工具及有关物品采取消毒和其他限制性措施；
> （二）禁止与疫情有关的动物、动物产品的交易活动；
> （三）按照国家有关规定，对相关易感动物进行紧急免疫接种和疫情监测；
> （四）对染疫动物产品和病死、死因不明的动物尸体进行无害化处理；
> （五）对染疫和疑似染疫动物及同群动物进行扑杀，并且进行无害化处理；
> （六）对疫点、疫区内的动物饲养圈舍、场地、运载工具等进行消毒，对粪便及污染物品进行无害化处理。
> 疫区内有关单位和个人，应当遵守依法作出的有关控制、扑灭动物疫病的规定，不得拒绝扑杀和无害化处理。

[第 24 条 · 第一款第二项交易禁止 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L201)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第二项交易禁止。疫点、疫区禁止与疫情有关的动物、动物产品交易。 -/
def transactionProhibited (inAffectedArea outbreakRelatedTrade : Bool) : Bool :=
  inAffectedArea && outbreakRelatedTrade

theorem transactionProhibitedWhen (outbreakRelatedTrade : Bool) : transactionProhibited true outbreakRelatedTrade = outbreakRelatedTrade := by
  simp [transactionProhibited]

example : transactionProhibited true true = true := by decide
example : transactionProhibited true false = false := by decide
```

</details>

> 第二十六条　疫情扑灭并符合国家的有关规定后，逐级上报申请恢复无疫区资格。
> 第5章 动物和动物产品检疫

[第 26 条 · 资格恢复申请 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L222)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资格恢复申请。疫情扑灭且符合国家有关规定后逐级上报申请恢复资格。 -/
def restorationApplicationCondition (outbreakEnded nationalConditionsMet : Bool) : Bool :=
  outbreakEnded && nationalConditionsMet

theorem restorationApplicationConditionWhen (nationalConditionsMet : Bool) : restorationApplicationCondition true nationalConditionsMet = nationalConditionsMet := by
  simp [restorationApplicationCondition]

example : restorationApplicationCondition true true = true := by decide
example : restorationApplicationCondition true false = false := by decide
```

</details>

> 第二十八条　屠宰、出售或者运输动物及出售或者运输动物产品前，货主应当申报检疫。
> 动物卫生监督机构检疫合格的，出具检疫证明、加施检疫标志，并且对检疫结果负责。
> 禁止转让、涂改或者伪造检疫证明、检疫标志。

[第 28 条 · 第三款证明与标志 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L237)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款证明与标志。禁止涂改检疫证明和检疫标志。 -/
def documentAlterationProhibited (quarantineDocumentOrMark altered : Bool) : Bool :=
  quarantineDocumentOrMark && altered

theorem documentAlterationProhibitedWhen (altered : Bool) : documentAlterationProhibited true altered = altered := by
  simp [documentAlterationProhibited]

example : documentAlterationProhibited true true = true := by decide
example : documentAlterationProhibited true false = false := by decide
```

</details>

> 第三十条　动物、动物产品经检疫不合格的，应当按照国家有关规定，进行无害化处理。
> 第6章 监督管理

[第 30 条 · 检疫不合格后的规则 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L253)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检疫不合格后的规则。动物、动物产品检疫不合格的，按国家规定进行无害化处理。 -/
def nationalDispositionRulesApply (animalOrAnimalProduct failedInspection : Bool) : Bool :=
  animalOrAnimalProduct && failedInspection

theorem nationalDispositionRulesApplyWhen (failedInspection : Bool) : nationalDispositionRulesApply true failedInspection = failedInspection := by
  simp [nationalDispositionRulesApply]

example : nationalDispositionRulesApply true true = true := by decide
example : nationalDispositionRulesApply true false = false := by decide
```

</details>

> 第三十一条　动物卫生监督机构依照本条例规定，对动物饲养、屠宰、经营、隔离、运输及动物产品生产、经营、加工、贮藏、运输等活动中的动物防疫实施监督管理。

[第 31 条 · 监督管理职责 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L268)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督管理职责。动物卫生监督机构依条例对列明活动中的动物防疫实施监督管理。 -/
def oversightMandateApplies (coveredActivity animalHealthOversightBody : Bool) : Bool :=
  coveredActivity && animalHealthOversightBody

theorem oversightMandateAppliesWhen (animalHealthOversightBody : Bool) : oversightMandateApplies true animalHealthOversightBody = animalHealthOversightBody := by
  simp [oversightMandateApplies]

example : oversightMandateApplies true true = true := by decide
example : oversightMandateApplies true false = false := by decide
```

</details>

> 第三十二条　动物卫生监督机构执行监督检查任务，可以采取下列措施，有关单位和个人不得拒绝或者阻碍：
> （一）对动物、动物产品按照规定采样、留验、抽检；
> （二）对感染规定动物疫病或者疑似感染规定动物疫病的动物、动物产品及相关物品进行隔离、查封、扣押和处理；
> （三）对依法应当检疫而未经检疫的动物实施补检；
> （四）对依法应当检疫而未经检疫的动物产品，具备补检条件的实施补检，不具备补检条件的予以没收销毁；
> （五）查验检疫证明、检疫标志和畜禽标识；
> （六）进入有关场所调查取证，查阅、复制与动物防疫有关的资料。

[第 32 条 · 第五项查验权 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L282)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项查验权。动物卫生监督机构执行监督检查任务时可以查验检疫证明。 -/
def inspectCertificateAuthorityApplies (animalHealthOversightBody performingInspection : Bool) : Bool :=
  animalHealthOversightBody && performingInspection

theorem inspectCertificateAuthorityAppliesWhen (performingInspection : Bool) : inspectCertificateAuthorityApplies true performingInspection = performingInspection := by
  simp [inspectCertificateAuthorityApplies]

example : inspectCertificateAuthorityApplies true true = true := by decide
example : inspectCertificateAuthorityApplies true false = false := by decide
```

</details>

> 第三十三条　经无疫区内公路运输动物、动物产品的，托运人必须取得检疫合格证明，承运人必须凭检疫合格证明承运。检疫证明必须随货同行。

[第 33 条 · 检疫合格证明随货 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L302)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检疫合格证明随货。托运人须取得证明，承运人凭证明承运，证明随货同行。 -/
def roadTransportDocumentsCompliant (shipperHasCertificate carrierReliesOnCertificate certificateAccompaniesCargo : Bool) : Bool :=
  shipperHasCertificate && carrierReliesOnCertificate && certificateAccompaniesCargo

theorem roadTransportDocumentsCompliantWhen (certificateAccompaniesCargo : Bool) : roadTransportDocumentsCompliant true true certificateAccompaniesCargo = certificateAccompaniesCargo := by
  simp [roadTransportDocumentsCompliant]

example : roadTransportDocumentsCompliant true true true = true := by decide
example : roadTransportDocumentsCompliant true true false = false := by decide
```

</details>

> 第三十七条　当事人对行政处罚决定不服的,可以依法申请行政复议或者提起行政诉讼。

[第 37 条 · 救济方式 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L316)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 救济方式。不服行政处罚的当事人可依法申请行政复议或者提起行政诉讼。 -/
def selectsStatutoryRemedy (seeksReconsideration filesAdministrativeSuit : Bool) : Bool :=
  seeksReconsideration || filesAdministrativeSuit

theorem selectsStatutoryRemedyWhen (filesAdministrativeSuit : Bool) : selectsStatutoryRemedy true filesAdministrativeSuit = true := by
  simp [selectsStatutoryRemedy]

example : selectsStatutoryRemedy false true = true := by decide
example : selectsStatutoryRemedy false false = false := by decide
```

</details>

> 第三十八条　动物卫生监督机构、动物疫病预防控制机构及其工作人员有下列行为之一的,由有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分，构成犯罪的，依法追究刑事责任：
> （一）未按照规定实施检疫、检测的；
> （二）出具虚假检疫证明或者动物疫病检测健康证明的；
> （三）未履行动物防疫、检疫、防疫监督、动物疫病监测、检测职责的；
> （四）其他玩忽职守、滥用职权、徇私舞弊等行为。
> 第8章 附则

[第 38 条 · 责令改正 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L330)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正。所列机构及人员有列明行为之一，由有关部门责令改正。 -/
def orderToCorrectRequired (listedInstitutionOrStaff listedMisconduct : Bool) : Bool :=
  listedInstitutionOrStaff && listedMisconduct

theorem orderToCorrectRequiredWhen (listedMisconduct : Bool) : orderToCorrectRequired true listedMisconduct = listedMisconduct := by
  simp [orderToCorrectRequired]

example : orderToCorrectRequired true true = true := by decide
example : orderToCorrectRequired true false = false := by decide
```

</details>

> 第四十条　本条例自2012年1月1日起施行。
> PAGE
> - 1 -

[第 40 条 · 何时开始施行 · 查看 Lean 形式化](吉林市无规定动物疫病区建设管理条例.lean#L349)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。本条例自2012年1月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasCommenced (calendarDate : Nat) : Bool :=
  decide (20120101 ≤ calendarDate)

theorem commencementBoundary : hasCommenced 20120101 = true ∧ hasCommenced 20111231 = false := by
  decide

example : hasCommenced 20120101 = true := by decide
example : hasCommenced 20111231 = false := by decide
```

</details>

### [吉林市档案管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第三条　本市行政区域内档案的收集、整理、保护、开发、利用及其相关管理活动适用于本条例。

[第 3 条 · 档案活动 · 查看 Lean 形式化](吉林市档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案活动。地域与活动类别共同确定适用范围 -/
inductive ArchiveActivity where
  | collect | organize | protect | develop | use | administer | unrelated
def archiveScope (inCity : Bool) : ArchiveActivity → Bool
  | .unrelated => false
  | _ => inCity
theorem localArchiveProtectionCovered :
    archiveScope true .protect = true := rfl
example : archiveScope true .administer = true := rfl
example : archiveScope false .protect = false := rfl
```

</details>

> 第二十五条　可以通过报纸、刊物、图书和广播、电视播放、公用计算机信息网络刊登档案原文，陈列、展览、公开出售档案复印件和复制品等形式公布档案。

[第 25 条 · 列举的档案公布方式 · 查看 Lean 形式化](吉林市档案管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的档案公布方式。列举纸媒、广播电视和公共网络传播原文以及展示和公开出售复制品 -/
inductive ArchivePublicationForm where
  | printOriginal | broadcastOriginal | publicNetworkOriginal
  | displayCopies | exhibitCopies | publicSaleOfCopies | other
def enumeratedPublication : ArchivePublicationForm → Bool
  | .other => false
  | _ => true
theorem networkPublicationEnumerated :
    enumeratedPublication .publicNetworkOriginal = true := rfl
example : enumeratedPublication .publicSaleOfCopies = true := rfl
example : enumeratedPublication .other = false := rfl
```

</details>

> 第三十六条　本条例自公告之日起施行。

[第 36 条 · 何时开始施行 · 查看 Lean 形式化](吉林市档案管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。公告日起施行，归档公布及施行日期均为2025年4月15日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def archiveCommencementReached (dateYYYYMMDD : Nat) : Bool :=
  decide (20250415 ≤ dateYYYYMMDD)
theorem archiveCommencementBoundary :
    archiveCommencementReached 20250414 = false ∧
      archiveCommencementReached 20250415 = true := ⟨rfl, rfl⟩
example : archiveCommencementReached 20250416 = true := rfl
example : archiveCommencementReached 20250413 = false := rfl
```

</details>

### [吉林市森林资源管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第二条　本条例所称森林资源包括森林、林木、林地。

[第 2 条 · 森林资源构成 · 查看 Lean 形式化](吉林市森林资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林资源构成。森林、林木、林地均纳入本条例所称森林资源。 -/
def forestResourceIncluded (forest trees woodland : Bool) : Bool :=
  forest || trees || woodland

theorem forestResourceIncludedWhen (trees woodland : Bool) : forestResourceIncluded true trees woodland = true := by
  simp [forestResourceIncluded]

example : forestResourceIncluded false false true = true := by decide
example : forestResourceIncluded false false false = false := by decide
```

</details>

> 第十四条　森林植被恢复费专款专用，专项用于林业主管部门组织的植树造林、恢复森林植被。

[第 14 条 · 恢复费专款专用 · 查看 Lean 形式化](吉林市森林资源管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 恢复费专款专用。恢复费专项用于林业主管部门组织的植树造林及植被恢复。 -/
def restorationFeeUseEligible (organizedByForestryDepartment qualifyingRestorationUse : Bool) : Bool :=
  organizedByForestryDepartment && qualifyingRestorationUse

theorem restorationFeeUseEligibleWhen (qualifyingRestorationUse : Bool) : restorationFeeUseEligible true qualifyingRestorationUse = qualifyingRestorationUse := by
  simp [restorationFeeUseEligible]

example : restorationFeeUseEligible true true = true := by decide
example : restorationFeeUseEligible true false = false := by decide
```

</details>

> 第十六条　森林、林木所有权或者使用权和林地使用权在依法、自愿、有偿的前提下，可以采取承包、转包、出租、转让等方式流转，也可以依法将其作价入股或者作为合资、合作造林、经营林木的出资、合作条件，或者用于依法融资抵押。

[第 16 条 · 林权流转基本条件 · 查看 Lean 形式化](吉林市森林资源管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林权流转基本条件。列明的森林、林木权利及林地使用权流转须依法、自愿、有偿。 -/
def transferConditionsMet (lawful voluntary compensated : Bool) : Bool :=
  lawful && voluntary && compensated

theorem transferConditionsMetWhen (compensated : Bool) : transferConditionsMet true true compensated = compensated := by
  simp [transferConditionsMet]

example : transferConditionsMet true true true = true := by decide
example : transferConditionsMet true true false = false := by decide
```

</details>

> 第二十九条　烧柴主要包括：
> （一）采伐剩余物；
> （二）造材剩余物；
> （三）木材加工剩余物；
> （四）林中可做烧柴的下灌木、蒿草；
> （五）林木生长过程中自然坠落的枯枝；
> （六）林中胸径六厘米以下的枯倒木、枯立木；
> （七）薪炭林；
> （八）不可造商品材的病虫害木、过火林木。
> 拣集超过前款第六项规定的枯倒木、枯立木应当经林业主管部门批准。
> 任何单位和个人不得砍伐或者拣拾可造商品材的林木做烧柴。

[第 29 条 · 第三款商品材禁用 · 查看 Lean 形式化](吉林市森林资源管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款商品材禁用。禁止为烧柴砍伐或者拣拾能够制作商品材的林木。 -/
def fuelwoodCollectionProhibited (merchantableTimber cutOrCollectedForFuel : Bool) : Bool :=
  merchantableTimber && cutOrCollectedForFuel

theorem fuelwoodCollectionProhibitedWhen (cutOrCollectedForFuel : Bool) : fuelwoodCollectionProhibited true cutOrCollectedForFuel = cutOrCollectedForFuel := by
  simp [fuelwoodCollectionProhibited]

example : fuelwoodCollectionProhibited true true = true := by decide
example : fuelwoodCollectionProhibited true false = false := by decide
```

</details>

> 第三十一条　市、县级人民政府为保护林地植被，在一定的期限内对划定的林地区域实行封山禁牧。下列区域应当实行封山禁牧：
> （一）国家和省级重点公益林地；
> （二）天然林保护、退耕还林、三北防护林等林业重点工程区的林地；
> （三）未成林造林地、幼龄林地、冠下造林地；
> （四）城镇、村屯、道路绿化形成的林地；
> （五）划定的湿地。

[第 31 条 · 第一项与第五项 · 查看 Lean 形式化](吉林市森林资源管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项与第五项。国家和省级重点公益林地及划定湿地须封山禁牧。 -/
def grazingClosureMandatory (nationalOrProvincialKeyPublicForest delineatedWetland : Bool) : Bool :=
  nationalOrProvincialKeyPublicForest || delineatedWetland

theorem grazingClosureMandatoryWhen (delineatedWetland : Bool) : grazingClosureMandatory true delineatedWetland = true := by
  simp [grazingClosureMandatory]

example : grazingClosureMandatory false true = true := by decide
example : grazingClosureMandatory false false = false := by decide
```

</details>

> 第三十四条　违反本条例的，由市、县级林业主管部门按照下列规定予以处罚；构成犯罪的，依法追究刑事责任。
> （一）违反第九条第三款规定，砍伐有争议林木的，责令停止砍伐，扣留砍伐的林木，待争议解决后交还所有权人，并处砍伐林木价值一倍至三倍的罚款；在有争议的林地上从事改变林地自然形态的其他生产经营活动的，责令限期退出，并处从事经营活动所占林地面积每平方米十元至二十元的罚款。
> （二）违反第十条、第十一条第三款规定，未经林业主管部门审核同意擅自改变林地用途，临时占用林地逾期不归还的，责令限期恢复原状，并处每平方米十元至三十元的罚款。
> （三）违反第十一条第二款规定，造成所占用林地或者周边林地植被破坏、滑坡、塌陷、水土流失，责令限期采取保护措施，恢复原状，赔偿损失，并处损毁林地面积每平方米十元以下的罚款。
> （四）违反第十一条第四款规定，擅自开垦林地以及本条例实施前未经批准已经开垦且不属于基本农田的林地或者在林地内挖塘及从事采石、采砂、取土等活动，致使森林、林木毁坏的，责令停止违法行为，补种毁坏株数一倍以上三倍以下的树木，并处毁坏林木价值一倍至五倍的罚款，拒不补种或者补种不符合国家规定的，由林业主管部门代为补种，所需费用由违法者支付；擅自开垦或者挖塘，未毁坏森林、林木或者林地上无森林、林木的，责令停止违法行为，限期恢复原貌，并根据依法确认的破坏林地面积及占用年限，第一年处每平方米二元以下的罚款；拒不停止违法行为持续违法的，第二年处每平方米二元至四元的罚款，第三年处每平方米四元至六元的罚款，第四年处每平方米六元至八元的罚款，五年以上处每平方米八元至十元的罚款。
> （五）违反第二十一条规定，采伐林木的集体和个人未按照规定完成更新造林任务的，给予警告，责令限期完成更新造林任务；逾期仍未完成更新造林任务，由林业主管部门代为完成，所需费用从其交纳的更新造林保证金中支付。
> （六）违反第二十三条规定，未完成更新造林任务的，责令其限期完成；逾期仍未完成的，处应完成而未完成造林任务所需费用二倍以下的罚款。
> （七）违反第二十四条、第二十九条第三款规定，盗伐森林和林木的，依法赔偿损失，责令补种盗伐株数一倍至五倍的树木，没收盗伐的林木或者变卖所得，并处盗伐林木价值五倍至十倍的罚款；滥伐森林和林木的，责令补种滥伐株数一倍至三倍的树木，并处滥伐林木价值三倍至五倍的罚款。盗挖树木的，处树木价值十倍的罚款；滥挖树木的，处树木价值五倍的罚款；砍伐或者拣拾可造商品材的林木做烧柴的，按照盗伐或者滥伐林木处罚。
> （八）违反第二十五条第三款规定，收购无合法来源证明木材的，责令停止违法行为，没收违法收购的木材或者变卖所得，并处违法收购木材价款三倍以下的罚款。
> （九）违反第二十六条规定，未取得木材经营（加工）许可证从事木材经营（加工）活动的，没收非法经营（加工）的木材和违法所得，并处违法所得一倍至二倍的罚款。
> （十）违反第三十条规定，未在林业主管部门指定区域内拣集烧柴，运输拣集的烧材没有当地国有林场、林业工作站或者护林员出具的烧柴来源证明的，没收其全部拣集物或者运输的烧柴。
> （十一）违反第三十三条第一项规定，在封山禁牧区域内放养牛、马、羊等牲畜的，责令停止违法行为，并按照每只羊五十元至一百元、其他牲畜每头（匹）一百元至三百元处以罚款。造成森林、林木损毁的，补种损毁株数一倍至三倍的树木；拒不补种的处林木价值一倍至三倍的罚款。对赶入封山禁牧区无放牧人看管的牲畜，由林业行政执法人员将其赶到临时饲养地喂养，所发生的饲养费用由牲畜主人承担，并在主要媒体上发布公告。公告七日后无人认领接受处罚的，依法拍卖，并按照有关法律规定处置。
> （十二）违反第三十三条第二项规定，擅自移动、损毁封山禁牧标志、设施的，责令恢复原状，并处二百元至一千元的罚款；逾期不恢复的，由林业主管部门代为恢复，所需费用由违法者承担。

[第 34 条 · 第十二项逾期代为恢复 · 查看 Lean 形式化](吉林市森林资源管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二项逾期代为恢复。擅自移动、损毁封山禁牧标志或者设施且逾期不复原，由林业主管部门代为恢复。 -/
def authorityMayRestoreMarkers (unauthorizedMarkerInterference restorationOverdue : Bool) : Bool :=
  unauthorizedMarkerInterference && restorationOverdue

theorem authorityMayRestoreMarkersWhen (restorationOverdue : Bool) : authorityMayRestoreMarkers true restorationOverdue = restorationOverdue := by
  simp [authorityMayRestoreMarkers]

example : authorityMayRestoreMarkers true true = true := by decide
example : authorityMayRestoreMarkers true false = false := by decide
```

</details>

> 第三十七条　本条例所称林木、木材价值的确定，有国家规定价格的，按照国家规定价格计算；没有国家规定价格的，按照主管部门规定的价格计算；没有国家或者主管部门规定价格的，按照市场价格计算；进入流通领域的，按照实际销售价格计算；实际销售价格低于国家或者主管部门规定价格的，按照国家或者主管部门规定的价格计算；实际销售价格低于市场价格，又没有国家或者主管部门规定价格的，按照市场价格计算，但不能按照违法行为销赃的价格计算。

[第 37 条 · 非流通领域定价顺位 · 查看 Lean 形式化](吉林市森林资源管理条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非流通领域定价顺位。没有国家规定价格而有主管部门规定价格时，按主管部门规定价格计算。 -/
def useDepartmentPrice (hasNational hasDepartment : Bool) : Bool :=
  !hasNational && hasDepartment

theorem useDepartmentPriceWhen (hasDepartment : Bool) : useDepartmentPrice false hasDepartment = hasDepartment := by
  simp [useDepartmentPrice]

example : useDepartmentPrice false true = true := by decide
example : useDepartmentPrice true true = false := by decide
```

</details>

> 第三十九条　本条例自2013年1月1日起施行。1999年12月29日公布施行的《吉林市森林资源保护条例》同时废止。

[第 39 条 · 何时开始施行 · 查看 Lean 形式化](吉林市森林资源管理条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。本条例自2013年1月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasCommenced (calendarDate : Nat) : Bool :=
  decide (20130101 ≤ calendarDate)

theorem commencementBoundary : hasCommenced 20130101 = true ∧ hasCommenced 20121231 = false := by
  decide

example : hasCommenced 20130101 = true := by decide
example : hasCommenced 20121231 = false := by decide
```

</details>

### [吉林市殡葬管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第九条　骨灰可寄存在骨灰堂或者纪念堂内，也可葬在公共墓地。
> 在公共墓地以外埋葬骨灰的，必须在指定地点深埋，不准立碑、留坟头。
> 严禁将骨灰装入棺椁乱埋乱葬。

[第 9 条 · 公共墓地以外的骨灰埋葬 · 查看 Lean 形式化](吉林市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共墓地以外的骨灰埋葬。地点是否指定及是否深埋按事实输入，并检查立碑、坟头和将骨灰装入棺椁乱埋乱葬。 -/
def ashesBurialOutside (designated deep marker mound disorderlyCoffinBurial : Bool) :
    Bool :=
  designated && deep && !marker && !mound && !disorderlyCoffinBurial

theorem outsideBurialRequirements (d b m u c : Bool) :
    ashesBurialOutside d b m u c = true ↔
      d = true ∧ b = true ∧ m = false ∧ u = false ∧ c = false := by
  cases d <;> cases b <;> cases m <;> cases u <;> cases c <;> decide

example : ashesBurialOutside true true false false false = true := by decide
example : ashesBurialOutside true true true false false = false := by decide
```

</details>

> 第十二条　信教群众为办丧事举行的宗教仪式，必须在政府批准的宗教活动场所或殡仪场所内进行。

[第 12 条 · 信教群众为办丧事举行宗教仪式的场所 · 查看 Lean 形式化](吉林市殡葬管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信教群众为办丧事举行宗教仪式的场所。政府批准的宗教活动场所或殡仪场所，两个选项满足其一即可。 -/
def funeralRiteLocation (religious governmentApproved funeralVenue : Bool) : Bool :=
  (religious && governmentApproved) || funeralVenue

theorem funeralRiteLocationRequirements (r a v : Bool) :
    funeralRiteLocation r a v = true ↔
      (r = true ∧ a = true) ∨ v = true := by
  cases r <;> cases a <;> cases v <;> decide

example : funeralRiteLocation false false true = true := by decide
example : funeralRiteLocation true false false = false := by decide
```

</details>

> 第十六条　建设墓地须经民政部门审查同意并按有关规定办理审批手续后，方可建设，任何单位和个人不得擅自建造、出租、转让、买卖墓地和墓穴。
> 墓地应当利用荒山瘠地，不得占用耕地、林地。
> 农村乡镇应逐步建立公益性骨灰堂。

[第 16 条 · 建设墓地的审查、审批及用地 · 查看 Lean 形式化](吉林市殡葬管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设墓地的审查、审批及用地。民政审查同意、按有关规定办理审批是外部事实，另检查荒山瘠地及禁占地类。 -/
def cemeteryConstruction (civilAffairsApproved otherApprovals barren cultivated forest : Bool)
    : Bool :=
  civilAffairsApproved && otherApprovals && barren && !cultivated && !forest

theorem cemeteryConstructionRequirements (c a b f w : Bool) :
    cemeteryConstruction c a b f w = true ↔
      c = true ∧ a = true ∧ b = true ∧ f = false ∧ w = false := by
  cases c <;> cases a <;> cases b <;> cases f <;> cases w <;> decide

example : cemeteryConstruction true true true false false = true := by decide
example : cemeteryConstruction true false true false false = false := by decide
example : cemeteryConstruction true true true false true = false := by decide
```

</details>

> 第十七条　禁止在下列地区建造坟墓：
> （一）耕地、林地；
> （二）城市公园、风景名胜区和文物保护区；
> （三）水库及河流堤坝附近和水源保护区；
> （四）铁路、公路主干线两侧。
> 前款规定区域内现有的坟墓，除受国家保护的具有历史、艺术、科学价值的墓地予以保留外，应当限期迁移或者深埋，不留坟头。
> 禁止恢复、建立宗族墓地或者返迁、重建已经迁移、平复的坟墓。

[第 17 条 · 禁止区域内现有坟墓的处置 · 查看 Lean 形式化](吉林市殡葬管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止区域内现有坟墓的处置。国家保护及历史、艺术、科学价值的判定作为外部事实，期限由外部输入。 -/
def existingGraveTreatment (restricted nationallyProtected qualifyingValue
    movedOnTime deeplyBuriedOnTime mound : Bool) : Bool :=
  !restricted || (nationallyProtected && qualifyingValue) ||
    ((movedOnTime || deeplyBuriedOnTime) && !mound)

theorem restrictedGraveRemediation (p v m b u : Bool) (h : (p && v) = false) :
    existingGraveTreatment true p v m b u = true ↔
      (m = true ∨ b = true) ∧ u = false := by
  simp [existingGraveTreatment, h]

example : existingGraveTreatment true true true false false true = true := by decide
example : existingGraveTreatment true false true false true false = true := by decide
example : existingGraveTreatment true false true false true true = false := by decide
```

</details>

> 第十八条　在公墓中安葬骨灰的单人墓穴或者双人合葬墓穴，占地面积不得超过一平方米。

[第 18 条 · 公墓内单人或双人合葬骨灰墓穴 · 查看 Lean 形式化](吉林市殡葬管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公墓内单人或双人合葬骨灰墓穴。面积采用有理数，单位为平方米。 -/
def cemeteryPlotArea (publicCemetery ashes single doubleJoint : Bool) (area : Rat) : Prop :=
  (publicCemetery = true ∧ ashes = true ∧ (single = true ∨ doubleJoint = true)) →
    area ≤ 1

theorem cemeteryPlotAreaLimit (single doubleJoint : Bool) (area : Rat)
    (kind : single = true ∨ doubleJoint = true) :
    cemeteryPlotArea true true single doubleJoint area ↔ area ≤ 1 := by
  constructor
  · intro h
    exact h ⟨rfl, rfl, kind⟩
  · intro h _
    exact h

example : cemeteryPlotArea true true false true 1 := by unfold cemeteryPlotArea; decide
example : ¬ cemeteryPlotArea true true true false (11 / 10) := by unfold cemeteryPlotArea; decide +kernel
```

</details>

### [吉林市民办教育促进条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a)

索引公布日 2007-06-04。

> 第十九条　允许公办学校、民办学校的教师按照依法有序的原则进行合理流动，但须征得有关行政主管部门的同意并按照人事管理权限办理相应的手续。

[第 19 条 · 公办或民办学校教师的合理流动 · 查看 Lean 形式化](吉林市民办教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公办或民办学校教师的合理流动。将依法有序、有关行政主管部门同意、按人事管理权限办理手续作为三个条件。 -/
def teacherTransferAllowed (lawfulAndOrderly consent completedProcedure : Bool) : Bool :=
  lawfulAndOrderly && consent && completedProcedure

theorem teacherTransferRequiresConsentAndProcedure (lawful consent procedure : Bool)
    (allowed : teacherTransferAllowed lawful consent procedure = true) :
    consent = true ∧ procedure = true := by
  cases lawful <;> cases consent <;> cases procedure <;> simp_all [teacherTransferAllowed]

example : teacherTransferAllowed true true true = true := rfl
example : teacherTransferAllowed true false true = false := rfl
example : teacherTransferAllowed true true false = false := rfl
```

</details>

> 第二十四条　民办学校的受教育者在升学、评优、社会优待等方面，享有与同级同类公办学校的受教育者同等的权利。

[第 24 条 · 与同级同类公办学校受教育者比较 · 查看 Lean 形式化](吉林市民办教育促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 与同级同类公办学校受教育者比较。对升学、评优、社会优待三项考察同等权利规则。 -/
inductive StudentRightArea where
  | furtherEducation | meritSelection | socialPreference | other

def listedEqualRight (sameLevel sameType : Bool) (area : StudentRightArea) : Bool :=
  match area with
  | .furtherEducation | .meritSelection | .socialPreference => sameLevel && sameType
  | .other => false

theorem comparableSchoolsHaveEqualRights :
    listedEqualRight true true .furtherEducation = true ∧
    listedEqualRight true true .meritSelection = true ∧
    listedEqualRight true true .socialPreference = true := by decide

example : listedEqualRight true true .furtherEducation = true := rfl
example : listedEqualRight true false .meritSelection = false := rfl
```

</details>

### [吉林市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b)

索引公布日 2016-12-01，施行日 2017-01-01。

> 第九条　市、县（市）气象主管机构根据气象灾害防御装备计划建设气象灾害监测预警、气象雷达、气象卫星综合应用、自动气象探测系统和闪电定位、气象信息传输网络等气象灾害信息监测设施。

[第 9 条 · 气象灾害信息监测设施建设 · 查看 Lean 形式化](吉林市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象灾害信息监测设施建设。市、县（市）气象主管机构根据气象灾害防御装备计划建设监测设施。 -/
inductive WeatherAuthority where
  | municipal | countyOrCountyLevelCity | other

def weatherMonitoringConstruction (authority : WeatherAuthority) (underEquipmentPlan : Bool) : Bool :=
  match authority with
  | .municipal | .countyOrCountyLevelCity => underEquipmentPlan
  | .other => false

theorem countyConstructionFollowsPlan :
    weatherMonitoringConstruction .countyOrCountyLevelCity true = true := by rfl

example : weatherMonitoringConstruction .municipal true = true := by decide
example : weatherMonitoringConstruction .municipal false = false := by decide
example : weatherMonitoringConstruction .other true = false := by decide
```

</details>

> 第二十六条　新建、扩建、改建的建（构）筑物和其他设施必须安装的雷电灾害防护装置（以下简称防雷装置），应当符合国务院气象主管机构规定的使用要求，并由具有防雷工程专业设计或施工资质的单位承担设计或施工。

[第 26 条 · 依法必须安装的防雷装置 · 查看 Lean 形式化](吉林市气象灾害防御条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法必须安装的防雷装置。新建、扩建、改建项目依法必须安装的防雷装置须符合国务院气象主管机构的使用要求，由具有相应防雷工程专业资质的单位设计或施工。 -/
inductive ConstructionWork where
  | newBuild | extension | reconstruction | other

def lightningDeviceRequirements (work : ConstructionWork)
    (installationRequired meetsNationalUseRules professionallyQualified : Bool) : Bool :=
  match work with
  | .newBuild | .extension | .reconstruction =>
      !installationRequired || (meetsNationalUseRules && professionallyQualified)
  | .other => true

theorem requiredDeviceNeedsQualification :
    lightningDeviceRequirements .extension true true false = false := by rfl

example : lightningDeviceRequirements .reconstruction true true true = true := by decide
example : lightningDeviceRequirements .newBuild true false true = false := by decide
```

</details>

> 第三十八条　本条例下列用语的含义是：
> 气象灾害防御，是指对气象灾害的监测、预警、预报、预防和减灾活动。
> 气象灾害，主要是指因暴雨（雪）、寒潮、大风（沙尘暴）、低温、高温、干旱、雷电、冰雹、霜冻和大雾等所造成的灾害，以及由上述气象原因引起的农业灾害、森林火灾、城市火灾、洪涝、泥石流、山体滑坡、大气污染、交通事故和疫病传播等衍生灾害。
> 人工影响天气，是指为避免或减轻气象灾害，合理利用气候资源，在适当条件下通过科技手段对局部大气的物理、化学过程进行人工影响，实现增雨（雪）、防雹、消雨、消雾、防霜等目的的活动。
> 防雷装置，是指接闪器、引下线、接地装置、电涌保护器以及其他连接导体等防雷产品和设施的总称。

[第 38 条 · 气象灾害条例用语 · 查看 Lean 形式化](吉林市气象灾害防御条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象灾害条例用语。建模气象灾害防御活动、灾害的气象因果来源、人工影响天气的目的条件与防雷装置类别。 -/
inductive WeatherActivity where
  | monitoring | warning | forecasting | prevention | mitigation | other

def isWeatherDefense (activity : WeatherActivity) : Bool :=
  match activity with
  | .other => false
  | _ => true

def isWeatherDisaster (disaster fromMeteorologicalCause : Bool) : Bool :=
  disaster && fromMeteorologicalCause

def isWeatherModification (appropriateConditions scientificLocalIntervention
    avoidsOrMitigatesDisaster rationalClimateUse : Bool) : Bool :=
  appropriateConditions && scientificLocalIntervention &&
    (avoidsOrMitigatesDisaster || rationalClimateUse)

inductive LightningDeviceKind where
  | airTerminal | downConductor | groundingDevice | surgeProtector | otherConnectingConductor | other

def isLightningDevice (kind : LightningDeviceKind) : Bool :=
  match kind with
  | .other => false
  | _ => true

theorem weatherModificationToMitigate : isWeatherModification true true true false = true := by rfl

example : isWeatherDefense .mitigation = true := by decide
example : isWeatherDefense .other = false := by decide
example : isWeatherDisaster true true = true := by decide
example : isWeatherDisaster true false = false := by decide
example : isWeatherModification false true true true = false := by decide
example : isLightningDevice .groundingDevice = true := by decide
example : isLightningDevice .other = false := by decide
```

</details>

### [吉林市水土保持条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第一条　为预防和治理水土流失，保护和合理利用水土资源，减轻自然灾害，改善生态环境，发展生产，根据《中华人民共和国水土保持法》、《中华人民共和国水土保持法实施条例》和《吉林省水土保持条例》，结合我市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](吉林市水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例旨在预防治理水土流失及保护合理利用水土资源。 -/
def conservationPurpose (controlsErosion conservesResources : Bool) : Bool :=
  controlsErosion && conservesResources

theorem conservationPurposeWhen (conservesResources : Bool) : conservationPurpose true conservesResources = conservesResources := by
  simp [conservationPurpose]

example : conservationPurpose true true = true := by decide
example : conservationPurpose true false = false := by decide
```

</details>

> 第三条　凡在本市行政区域内的单位和个人，均须遵守本条例。

[第 3 条 · 地域及主体范围 · 查看 Lean 形式化](吉林市水土保持条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及主体范围。位于本市行政区域内的单位和个人均须遵守条例。 -/
def ordinanceApplies (inCity organizationOrIndividual : Bool) : Bool :=
  inCity && organizationOrIndividual

theorem ordinanceAppliesWhen (organizationOrIndividual : Bool) : ordinanceApplies true organizationOrIndividual = organizationOrIndividual := by
  simp [ordinanceApplies]

example : ordinanceApplies true true = true := by decide
example : ordinanceApplies true false = false := by decide
```

</details>

> 第八条　各级人民政府每年都应安排一定数额的水土保持资金，并要在小型农田水利补助费中提取百分之二十用于水土保持。

[第 8 条 · 农田水利补助经费提取 · 查看 Lean 形式化](吉林市水土保持条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农田水利补助经费提取。小型农田水利补助费的百分之二十用于水土保持。 -/
def conservationAllocation (subsidy allocation : Nat) : Bool :=
  decide (allocation * 100 = subsidy * 20)

theorem oneHundredSubsidy (allocation : Nat) :
    conservationAllocation 100 allocation = true ↔ allocation = 20 := by
  simp [conservationAllocation]
  omega

example : conservationAllocation 200 40 = true := by decide
example : conservationAllocation 200 20 = false := by decide
```

</details>

> 第九条　各级人民政府应组织全民植树种草，增加植被，保持水土，涵养水源，防治水土流失。
> 各机关、团体、部队、学校、企事业单位和农村集体经济组织应加强水土保持的宣传和教育，增强水土保持意识，并有计划地植树种草、美化环境，防治水土流失。
> 农、林、牧场和农村集体经济组织，积极营造水土保持林、水源涵养林、防风固沙林、农田防护林等，防治水土流失。

[第 9 条 · 第二款宣传教育 · 查看 Lean 形式化](吉林市水土保持条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款宣传教育。列明机关、团体等须加强水土保持宣传与教育。 -/
def educationOutreachCompliant (publicizesConservation strengthensEducation : Bool) : Bool :=
  publicizesConservation && strengthensEducation

theorem educationOutreachCompliantWhen (strengthensEducation : Bool) : educationOutreachCompliant true strengthensEducation = strengthensEducation := by
  simp [educationOutreachCompliant]

example : educationOutreachCompliant true true = true := by decide
example : educationOutreachCompliant true false = false := by decide
```

</details>

> 第十一条　在风力侵蚀地区，应营造网格林带，设置人工沙障等防风固沙体系，保护水土资源。

[第 11 条 · 风力侵蚀防治 · 查看 Lean 形式化](吉林市水土保持条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风力侵蚀防治。在风力侵蚀地区营造网格林带并设置人工沙障等设施。 -/
def windErosionMeasures (hasGridShelterbelts hasSandBarrierSystem : Bool) : Bool :=
  hasGridShelterbelts && hasSandBarrierSystem

theorem windErosionMeasuresWhen (hasSandBarrierSystem : Bool) : windErosionMeasures true hasSandBarrierSystem = hasSandBarrierSystem := by
  simp [windErosionMeasures]

example : windErosionMeasures true true = true := by decide
example : windErosionMeasures true false = false := by decide
```

</details>

> 第十三条　五度以上二十度以下的坡耕地，应采取修筑梯田、串植物带、挖筑环山截水沟等措施防止水土流失。
> 冲刷沟内须修筑谷坊，进行沟头防护。边坡应采取植物护坡或其他工程措施防治水土流失。

[第 13 条 · 第二款冲刷沟治理 · 查看 Lean 形式化](吉林市水土保持条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款冲刷沟治理。冲刷沟内须修筑谷坊并进行沟头防护。 -/
def gullyProtectionCompliant (hasCheckDam protectsGullyHead : Bool) : Bool :=
  hasCheckDam && protectsGullyHead

theorem gullyProtectionCompliantWhen (protectsGullyHead : Bool) : gullyProtectionCompliant true protectsGullyHead = protectsGullyHead := by
  simp [gullyProtectionCompliant]

example : gullyProtectionCompliant true true = true := by decide
example : gullyProtectionCompliant true false = false := by decide
```

</details>

> 第十五条　集体所有的土地承包给个人使用的，应将防治水土流失责任列入承包合同。

[第 15 条 · 集体土地个人承包 · 查看 Lean 形式化](吉林市水土保持条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集体土地个人承包。集体所有的土地承包给个人时，应在合同列明防治水土流失责任。 -/
def contractClauseRequired (collectivelyOwned contractedToIndividual : Bool) : Bool :=
  collectivelyOwned && contractedToIndividual

theorem contractClauseRequiredWhen (contractedToIndividual : Bool) : contractClauseRequired true contractedToIndividual = contractedToIndividual := by
  simp [contractClauseRequired]

example : contractClauseRequired true true = true := by decide
example : contractClauseRequired true false = false := by decide
```

</details>

> 第三十条　水土保持监督管理人员应守职尽责，模范遵守本条例。对不认真履行职责、滥用职权、违法渎职的，视其情节，由水行政主管部门给予行政处分或经济处罚；涉嫌犯罪的，依法追究刑事责任。

[第 30 条 · 涉嫌犯罪的责任 · 查看 Lean 形式化](吉林市水土保持条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉嫌犯罪的责任。水土保持监督管理人员相关失职违法行为涉嫌犯罪的，依法追究刑事责任。 -/
def suspectedCrimePursued (coveredStaffMisconduct suspectedCrime : Bool) : Bool :=
  coveredStaffMisconduct && suspectedCrime

theorem suspectedCrimePursuedWhen (suspectedCrime : Bool) : suspectedCrimePursued true suspectedCrime = suspectedCrime := by
  simp [suspectedCrimePursued]

example : suspectedCrimePursued true true = true := by decide
example : suspectedCrimePursued true false = false := by decide
```

</details>

> 第三十一条　本条例自公告之日起施行。

[第 31 条 · 何时开始施行 · 查看 Lean 形式化](吉林市水土保持条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按本地档案公告日2025年4月15日建模，条例自公告之日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasCommenced (calendarDate : Nat) : Bool :=
  decide (20250415 ≤ calendarDate)

theorem commencementBoundary : hasCommenced 20250415 = true ∧ hasCommenced 20250414 = false := by
  decide

example : hasCommenced 20250415 = true := by decide
example : hasCommenced 20250414 = false := by decide
```

</details>

### [吉林市河道管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2)

索引公布日 2020-03-27，施行日 2020-05-01。

> 第十五条　跨县（市）、区的河道和界河，未经有关各方达成协议或者上级河道主管部门批准,禁止单方修建排水、阻水、引水、蓄水工程及河道整治工程。
> 现已给对岸或上、下游造成危害的前款所指工程，由原建设单位采取补救措施，不能采取补救措施的，应限期拆除。

[第 15 条 · 第一款所列工程在跨县（市）、区河道或界河上的单方修建 · 查看 Lean 形式化](吉林市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所列工程在跨县（市）、区河道或界河上的单方修建。单方修建此类工程须有各方协议或上级河道主管部门批准。 -/
def article15Prohibited (crossCountyOrDistrict boundaryRiver unilateral agreement approval : Bool) : Bool :=
  (crossCountyOrDistrict || boundaryRiver) && unilateral && !(agreement || approval)

theorem article15_agreement_or_approval (crossCountyOrDistrict boundaryRiver agreement approval : Bool)
    (authorized : agreement = true ∨ approval = true) :
    article15Prohibited crossCountyOrDistrict boundaryRiver true agreement approval = false := by
  rcases authorized with h | h <;> simp [article15Prohibited, h]

example : article15Prohibited false true true false false = true := by decide
example : article15Prohibited true false true false true = false := by decide
```

</details>

> 第三十条　禁止在河道管理范围内进行下列活动：
> (一)修筑围堤、阻水渠道和阻水道路等建筑物；
> (二)修建厂房、仓库等工业和民用建筑物（堤防管理房除外）；
> (三)种植高杆农作物和树木(护堤护岸林除外)；
> (四)设置拦河渔具；
> (五)弃置和倾倒矿渣、石渣、砂石、淤泥、煤灰、残土、垃圾等废物。

[第 30 条 · 河道管理范围内修建厂房、仓库等工业和民用建筑物的第二项禁令 · 查看 Lean 形式化](吉林市河道管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道管理范围内修建厂房、仓库等工业和民用建筑物的第二项禁令。河道管理范围内禁止修建此类建筑物，堤防管理房除外。 -/
def article30BuildingProhibited (inManagedArea industrialOrCivil managementBuilding : Bool) : Bool :=
  inManagedArea && industrialOrCivil && !managementBuilding

theorem article30_management_building_exception (inManagedArea industrialOrCivil managementBuilding : Bool)
    (exception : managementBuilding = true) :
    article30BuildingProhibited inManagedArea industrialOrCivil managementBuilding = false := by
  simp [article30BuildingProhibited, exception]

example : article30BuildingProhibited true true false = true := by decide
example : article30BuildingProhibited true true true = false := by decide
```

</details>

> 第三十一条　禁止在堤防和护堤地上开荒种地、放牧、堆放物料、晒粮、开展集市贸易、建窑、修渠、埋坟、取土、采石、打井、挖洞、开沟、爆破、挖筑鱼塘、开采地下资源、进行考古发掘以及其他影响河道、堤防安全等活动。

[第 31 条 · 区域及禁令 · 查看 Lean 形式化](吉林市河道管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域及禁令。堤防和护堤地禁止列举活动以及其他影响河道堤防安全的活动。 -/
def leveeLandConductBar31 (levee leveeProtectionLand enumeratedConduct threatensRiverOrLeveeSafety : Bool) : Bool := (levee || leveeProtectionLand) && (enumeratedConduct || threatensRiverOrLeveeSafety)
theorem leveeLandConductBar31Positive : leveeLandConductBar31 false true false true = true := rfl
example : leveeLandConductBar31 false true false true = true := rfl
example : leveeLandConductBar31 false false false true = false := rfl
```

</details>

### [吉林市清真食品管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879)

索引公布日 2002-06-11。

> 第七条　申请开办清真饮食服务企业和食品生产、经营企业， 应到当地民族事务主管部门核准资格，领取民族事务主管部门统一核发的清真标识，并到工商、税务等行政管理部门办理有关证照后，方可营业。

[第 7 条 · 开办清真食品企业 · 查看 Lean 形式化](吉林市清真食品管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开办清真食品企业。须取得当地民族事务主管部门资格核准和统一标识，并办理有关证照后营业。 -/
def mayOpenHalalBusiness (qualified officialMark relevantLicenses : Bool) : Bool :=
  qualified && officialMark && relevantLicenses

theorem requiresUnifiedMark (qualified licenses : Bool) :
    mayOpenHalalBusiness qualified false licenses = false := by
  cases qualified <;> cases licenses <;> rfl

example : mayOpenHalalBusiness true true true = true := by decide
example : mayOpenHalalBusiness true true false = false := by decide
```

</details>

> 第八条　已经开办的清真饮食服务企业和食品生产、经营企业，在出租、出兑、出售或者发生其他形式转让 时，未改变清真性质的应重新核准资格，改变清真性质的必须交回清真标识。
> 禁止出租、伪造、买卖、借用清真标识，经营非清真食品的不得使用清真标识。

[第 8 条 · 转让及标识管理 · 查看 Lean 形式化](吉林市清真食品管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 转让及标识管理。已开办企业转让时，清真性质未改变须重新核准，改变须交回标识。禁止出租、伪造、买卖、借用标识和将其用于经营非清真食品。 -/
def halalTransferDuties (alreadyOpen transferred retainedHalal : Bool) : Bool × Bool :=
  (alreadyOpen && transferred && retainedHalal, alreadyOpen && transferred && !retainedHalal)

def prohibitedMarkConduct (rented forged traded borrowed usedForNonHalal : Bool) : Bool :=
  rented || forged || traded || borrowed || usedForNonHalal

theorem transferChangeRequiresReturn : halalTransferDuties true true false = (false, true) := by rfl

example : halalTransferDuties true true true = (true, false) := by decide
example : halalTransferDuties true false false = (false, false) := by decide
example : prohibitedMarkConduct false false false false true = true := by decide
example : prohibitedMarkConduct false false false false false = false := by decide
```

</details>

### [吉林市烟草专卖管理若干规定](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a)

索引公布日 2017-08-18，施行日 2017-10-01。

> 第二条　凡在本市行政区域内从事烟草专卖品生产、经营和专卖管理活动的单位和个人，均须遵守本规定。

[第 2 条 · 地域及活动 · 查看 Lean 形式化](吉林市烟草专卖管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及活动。市内三类烟草专卖活动主体均适用 -/
inductive TobaccoActivity where
  | production | business | monopolyAdministration | other
def tobaccoScope (inCity : Bool) : TobaccoActivity → Bool
  | .other => false
  | _ => inCity
theorem outsideTobaccoScope (activity : TobaccoActivity) :
    tobaccoScope false activity = false := by cases activity <;> rfl
example : tobaccoScope true .production = true := rfl
example : tobaccoScope true .other = false := rfl
```

</details>

> 第十条　取得烟草专卖零售许可证的单位和个人，必须在当地的烟草专卖批发企业进货，不得通过其他渠道进货，不得销售无供货标识、非法生产和其他渠道进货的烟草制品。

[第 10 条 · 持证零售者 · 查看 Lean 形式化](吉林市烟草专卖管理若干规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 持证零售者。当地烟草专卖批发进货并销售标识齐全且合法生产的烟草制品 -/
def tobaccoSaleRequirements (localMonopolyWholesaler marked lawful : Bool) : Bool :=
  localMonopolyWholesaler && marked && lawful
theorem outsideChannelBarsSale (marked lawful : Bool) :
    tobaccoSaleRequirements false marked lawful = false := rfl
example : tobaccoSaleRequirements true true true = true := rfl
example : tobaccoSaleRequirements true false true = false := rfl
```

</details>

> 第十二条　经营烟草制品的零售店（点），不得在同一店（点）内经营或者存放易燃易爆危险品和有毒有害产品。

[第 12 条 · 烟草零售门店 · 查看 Lean 形式化](吉林市烟草专卖管理若干规定.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烟草零售门店。同一店点经营或存放条文所列类别受到禁止 -/
def tobaccoShopProhibition
    (sameShop listedCategory sells stores : Bool) : Bool :=
  sameShop && listedCategory && (sells || stores)
theorem sameShopStorageProhibited (sells : Bool) :
    tobaccoShopProhibition true true sells true = true := by cases sells <;> rfl
example : tobaccoShopProhibition true true true false = true := rfl
example : tobaccoShopProhibition false true true true = false := rfl
```

</details>

### [吉林市爱国卫生工作条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1)

索引公布日 2024-08-15，施行日 2024-08-15。

> 第二十四条　居民饲养宠物应当遵守法律、法规、规章相关规定进行检疫、免疫。宠物在道路和其他公共场所排泄的粪便，饲养人应当立即清除，不得影响环境卫生。
> 携带犬、猫等动物外出的，应当由成年人用束犬链（绳）等牵领或者装入笼内，主动避让行人。

[第 24 条 · 宠物排泄物清除 · 查看 Lean 形式化](吉林市爱国卫生工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宠物排泄物清除。宠物在道路或其他公共场所排泄粪便时，饲养人应立即清除。 -/
def keeperImmediateCleanupRequired (onRoad inOtherPublicPlace petDefecated : Bool) : Bool :=
  (onRoad || inOtherPublicPlace) && petDefecated

theorem keeperCleanupAtEitherPublicLocation (onRoad inOtherPublicPlace : Bool)
    (location : onRoad = true ∨ inOtherPublicPlace = true) :
    keeperImmediateCleanupRequired onRoad inOtherPublicPlace true = true := by
  rcases location with road | other
  · simp [keeperImmediateCleanupRequired, road]
  · simp [keeperImmediateCleanupRequired, other]

example : keeperImmediateCleanupRequired false true true = true := rfl
example : keeperImmediateCleanupRequired false false true = false := rfl
```

</details>

### [吉林市物业管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e)

国家库快照版本 4028abcc6127779301612824c167670e。

> 第十六条　业主大会会议决定事项可以采用集体讨论，也可以采用书面征求意见的方式，并实行投票表决；但是，应当有物业管理区域内专有部分占建筑物总面积过半数的业主且占总人数过半数的业主参加。
> 住宅物业的业主（物业买受人）投票权按套计算，每套住宅计一票。
> 非住宅物业的业主（物业买受人）投票权按建筑面积计算，100平方米以下（含本数）的有一票投票权，每超过100平方米再计一票。

[第 16 条 · 业主大会参加门槛 · 查看 Lean 形式化](吉林市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主大会参加门槛。参加会议的业主所代表的专有部分面积和业主人数须分别超过各自总数的一半。 -/
def ownersMeetingParticipation (area totalArea owners totalOwners : Nat) : Bool :=
  decide (totalArea < 2 * area) && decide (totalOwners < 2 * owners)

theorem ownersMeetingRejectsEitherShortfall (area totalArea owners totalOwners : Nat)
    (shortfall : 2 * area ≤ totalArea ∨ 2 * owners ≤ totalOwners) :
    ownersMeetingParticipation area totalArea owners totalOwners = false := by
  rcases shortfall with areaShort | ownerShort
  · simp [ownersMeetingParticipation, Nat.not_lt.mpr areaShort]
  · simp [ownersMeetingParticipation, Nat.not_lt.mpr ownerShort]

example : ownersMeetingParticipation 51 100 11 20 = true := by decide
example : ownersMeetingParticipation 51 100 10 20 = false := by decide
```

</details>

> 第二十九条　物业服务企业应当按照物业服务合同约定提供服务，违反物业服务合同，有下列行为之一的，由业主申请，经市、县（市）物业行政主管部门审查核实后，扣减物业服务保证金，并依法对受侵害的业主给予补偿。
> （一）未返还向业主收取的服务期限以外的物业服务费的；
> （二）未按合同约定的标准提供服务的；
> （三）擅自撤出物业服务项目的；
> （四）违反规定向业主收取不应该收取的费用的；
> （五）损害物业管理区域内共用部位、共用设施设备的。

[第 29 条 · 物业服务保证金扣减 · 查看 Lean 形式化](吉林市物业管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务保证金扣减。物业服务企业违反合同并出现所列行为之一的，须有业主申请及主管部门核实，方触发扣减。 -/
def listedPropertyConduct (feeNotReturned serviceBelowStandard unauthorizedExit
    improperCharge commonPropertyDamage : Bool) : Bool :=
  feeNotReturned || serviceBelowStandard || unauthorizedExit ||
    improperCharge || commonPropertyDamage

def propertyGuaranteeDeduction (contractBreach listedConduct ownerApplied verified : Bool) :
    Bool :=
  contractBreach && listedConduct && ownerApplied && verified

theorem guaranteeDeductionForAnyListedConduct (feeNotReturned serviceBelowStandard
    unauthorizedExit improperCharge commonPropertyDamage : Bool) :
    propertyGuaranteeDeduction true
      (listedPropertyConduct feeNotReturned serviceBelowStandard unauthorizedExit
        improperCharge commonPropertyDamage) true true =
    listedPropertyConduct feeNotReturned serviceBelowStandard unauthorizedExit
      improperCharge commonPropertyDamage := by
  simp [propertyGuaranteeDeduction]

example : propertyGuaranteeDeduction true
    (listedPropertyConduct false false true false false) true true = true := rfl
example : propertyGuaranteeDeduction true
    (listedPropertyConduct false false true false false) false true = false := rfl
```

</details>

> 第七十七条　使用物业专项维修资金时，由物业服务企业或业主委员会提出使用计划，并制定维修、更新改造方案，经业主委员会和专有部分占建筑物总面积2/3以上的业主且占总人数2/3以上的业主同意，并报市、县（市）物业行政主管部门备案后方可使用。

[第 77 条 · 物业专项维修资金使用 · 查看 Lean 形式化](吉林市物业管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业专项维修资金使用。方案由物业服务企业或业主委员会提出，获委员会同意、两项业主表决均达到三分之二并完成备案。 -/
def specialMaintenanceFundsUse (planAndSchemeByAuthorizedParty committeeAgreed filed : Bool)
    (area totalArea owners totalOwners : Nat) : Bool :=
  planAndSchemeByAuthorizedParty && committeeAgreed && decide (2 * totalArea ≤ 3 * area) &&
    decide (2 * totalOwners ≤ 3 * owners) && filed

theorem maintenanceFundsAtOrAboveBothThresholds (area totalArea owners totalOwners : Nat)
    (areaAgrees : 2 * totalArea ≤ 3 * area) (ownersAgree : 2 * totalOwners ≤ 3 * owners) :
    specialMaintenanceFundsUse true true true area totalArea owners totalOwners = true := by
  simp [specialMaintenanceFundsUse, areaAgrees, ownersAgree]

example : specialMaintenanceFundsUse true true true 200 300 20 30 = true := by decide
example : specialMaintenanceFundsUse true true false 200 300 20 30 = false := by decide
```

</details>

### [吉林市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2)

2025年11月18日通过，2026年3月24日吉林省人大常委会批准，2026年3月27日公布。

> 第十二条　电梯销售单位销售的电梯和电梯部件，应当符合安全技术规范及相关标准的要求；其设计文件、产品质量合格证明、安装及使用维护保养说明等相关技术资料和文件应当齐全。

[第 12 条 · 全文 · 查看 Lean 形式化](吉林市电梯安全管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsSaleRequirements (safetyStandardsMet documentsComplete : Bool) : Prop :=
  safetyStandardsMet = true ∧ documentsComplete = true

theorem incomplete_documents_preclude_compliance (safetyStandardsMet : Bool) :
    ¬ meetsSaleRequirements safetyStandardsMet false := by
  intro meets
  cases meets.2

example : meetsSaleRequirements true true := by unfold meetsSaleRequirements; decide
example : ¬ meetsSaleRequirements true false := by unfold meetsSaleRequirements; decide
example : ¬ meetsSaleRequirements false true := by unfold meetsSaleRequirements; decide
```

</details>

### [吉林市科学技术协会条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3)

索引公布日 1999-05-14。

> 第三条　科协是科学技术工作者的群众组织，是代表科学技术工作者的人民团体，是发展科学技术事业的重要社会力量。

[第 3 条 · 科协的组织属性 · 查看 Lean 形式化](吉林市科学技术协会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科协的组织属性。科协是科技工作者的群众组织和代表科技工作者的人民团体 -/
inductive AssociationAttribute where
  | massOrganizationOfScienceWorkers | representsScienceWorkers | advancesScience
  | governmentOrgan
def articleThreeAssociationAttribute : AssociationAttribute → Bool
  | .governmentOrgan => false
  | _ => true
theorem associationHasBothRoles :
    articleThreeAssociationAttribute .massOrganizationOfScienceWorkers = true ∧
    articleThreeAssociationAttribute .representsScienceWorkers = true := ⟨rfl, rfl⟩
example : articleThreeAssociationAttribute .advancesScience = true := rfl
example : articleThreeAssociationAttribute .governmentOrgan = false := rfl
```

</details>

> 第四条　科协要动员和组织科学技术工作者贯彻国家法律、法规和国家科学技术方面的基本方针，推动科学技术繁荣与发展，普及推广科学知识和科学技术，提高劳动者科学文化素质，促进科学技术与经济结合，为社会主义物质文明和精神文明建设服务。

[第 4 条 · 组织动员职责 · 查看 Lean 形式化](吉林市科学技术协会条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织动员职责。动员与组织科技工作者贯彻国家法律法规及国家科技基本方针 -/
def implementationMobilization
    (mobilizesOrganizesWorker lawsAndRegulations basicSciencePolicy : Bool) : Bool :=
  mobilizesOrganizesWorker && lawsAndRegulations && basicSciencePolicy
theorem mobilizationRequiresSciencePolicy (workers legal : Bool) :
    implementationMobilization workers legal false = false := by simp [implementationMobilization]
example : implementationMobilization true true true = true := rfl
example : implementationMobilization true false true = false := rfl
```

</details>

> 第十一条　科协要经常开展群众性、社会性的科学普及工作，传播科学知识、科学方法和科学思想。

[第 11 条 · 社会科普义务 · 查看 Lean 形式化](吉林市科学技术协会条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会科普义务。经常开展群众性社会性科普并传播知识、方法和思想 -/
def associationScienceOutreach
    (regular massBased societal knowledge methods ideas : Bool) : Bool :=
  regular && massBased && societal && knowledge && methods && ideas
theorem scienceOutreachRequiresMethods (regular massBased societal knowledge ideas : Bool) :
    associationScienceOutreach regular massBased societal knowledge false ideas = false := by
  simp [associationScienceOutreach]
example : associationScienceOutreach true true true true true true = true := rfl
example : associationScienceOutreach false true true true true true = false := rfl
```

</details>

### [吉林市科学技术进步条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第二十四条　市、县级人民政府及有关行政主管部门应当鼓励和支持科学技术研究开发机构、高等院校、企业、事业单位的实验室对社会开放，促进科学技术资源的有效利用。

[第 24 条 · 鼓励和支持的行政主体与机构范围 · 查看 Lean 形式化](吉林市科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励和支持的行政主体与机构范围。将市、县级人民政府及有关行政主管部门，与条文列明的四类机构配对，判断是否落入鼓励和支持的职责范围。 -/
inductive ResourceDutyActor where
  | cityGovernment | countyGovernment | relevantDepartment | other

inductive ResourceInstitution where
  | researchAndDevelopment | higherEducation | enterprise | publicInstitution | other

def resourceSupportDuty (actor : ResourceDutyActor) (institution : ResourceInstitution) : Bool :=
  match actor, institution with
  | .other, _ | _, .other => false
  | _, _ => true

theorem localGovernmentsCoverResearchAndHigherEducation :
    resourceSupportDuty .cityGovernment .researchAndDevelopment = true ∧
    resourceSupportDuty .cityGovernment .higherEducation = true ∧
    resourceSupportDuty .countyGovernment .researchAndDevelopment = true ∧
    resourceSupportDuty .countyGovernment .higherEducation = true := by decide

example : resourceSupportDuty .relevantDepartment .publicInstitution = true := rfl
example : resourceSupportDuty .other .enterprise = false := rfl
```

</details>

> 第三十七条　经认定为国家级或者省级企业技术中心、工程技术（研究）中心、重点实验室的科学技术研究机构，依法享受财税等有关优惠政策。

[第 37 条 · 研究机构的认定级别与类型 · 查看 Lean 形式化](吉林市科学技术进步条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 研究机构的认定级别与类型。对科学技术研究机构，将国家级、省级认定与所列三类机构结合，判断是否纳入依法享受财税等有关优惠的条文范围。 -/
inductive RecognitionLevel where
  | national | provincial | other

inductive RecognizedInstitution where
  | enterpriseTechnologyCenter | engineeringTechnologyCenter | keyLaboratory | other

def recognitionPreferenceApplies
    (level : RecognitionLevel) (kind : RecognizedInstitution) : Bool :=
  match level, kind with
  | .other, _ | _, .other => false
  | _, _ => true

theorem preferenceRequiresListedRecognitionLevel (level : RecognitionLevel)
    (kind : RecognizedInstitution) (eligible : recognitionPreferenceApplies level kind = true) :
    level = .national ∨ level = .provincial := by
  cases level <;> cases kind <;> simp_all [recognitionPreferenceApplies]

example : recognitionPreferenceApplies .provincial .engineeringTechnologyCenter = true := rfl
example : recognitionPreferenceApplies .other .enterpriseTechnologyCenter = false := rfl
```

</details>

> 第四十一条　企业取得符合条件的技术转让所得在一个纳税年度内不超过五百万元的部分，免征企业所得税；超过五百万元的部分，减半征收企业所得税。

[第 41 条 · 单个纳税年度内符合条件的技术转让所得 · 查看 Lean 形式化](吉林市科学技术进步条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单个纳税年度内符合条件的技术转让所得。以元为单位，将适用条文的企业所得划分为免征部分和减半征收部分。 -/
def technologyTransferTaxBands (qualifying : Bool) (annualIncome : Nat) :
    Option (Nat × Nat) :=
  if qualifying then some (min annualIncome 5000000, annualIncome - 5000000) else none

theorem noHalfTaxedIncomeAtOrBelowThreshold (annualIncome : Nat)
    (withinThreshold : annualIncome ≤ 5000000) :
    technologyTransferTaxBands true annualIncome = some (annualIncome, 0) := by
  simp [technologyTransferTaxBands, Nat.min_eq_left withinThreshold,
    Nat.sub_eq_zero_of_le withinThreshold]

example : technologyTransferTaxBands true 5000000 = some (5000000, 0) := by decide
example : technologyTransferTaxBands true 5000001 = some (5000000, 1) := by decide
example : technologyTransferTaxBands false 5000000 = none := rfl
```

</details>

> 第四十六条　科学技术经费和科学技术奖励经费依法免税。

[第 46 条 · 依法免税的经费类别 · 查看 Lean 形式化](吉林市科学技术进步条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法免税的经费类别。判断经费是否属于条文明示依法免税的科学技术经费或科学技术奖励经费。 -/
inductive ResearchFundKind where
  | scienceAndTechnology | scienceAndTechnologyAward | other

def listedStatutoryExemption (kind : ResearchFundKind) : Bool :=
  match kind with
  | .scienceAndTechnology | .scienceAndTechnologyAward => true
  | .other => false

theorem bothListedFundsHaveStatutoryExemption :
    listedStatutoryExemption .scienceAndTechnology = true ∧
    listedStatutoryExemption .scienceAndTechnologyAward = true := by decide

example : listedStatutoryExemption .scienceAndTechnologyAward = true := rfl
example : listedStatutoryExemption .other = false := rfl
```

</details>

### [吉林市绿化管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第十八条　凡从外地引进的绿化种子、苗木和花草，必须依法经过有关主管部门检验和检疫，达到规定质量和检疫标准，方可使用。

[第 18 条 · 外地引进绿化材料 · 查看 Lean 形式化](吉林市绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外地引进绿化材料。外地引进绿化种子、苗木和花草的使用须经过主管部门依法检验、检疫并达两项规定标准 -/
def outsideGreeneryUseCondition (lawfullyInspected lawfullyQuarantined
    meetsQualityStandard meetsQuarantineStandard : Bool) : Bool :=
  lawfullyInspected && lawfullyQuarantined && meetsQualityStandard && meetsQuarantineStandard

theorem outsideMaterialsRequireQuarantineStandard (inspected quarantined quality : Bool) :
    outsideGreeneryUseCondition inspected quarantined quality false = false := by
  simp [outsideGreeneryUseCondition]

example : outsideGreeneryUseCondition true true true true = true := by decide
example : outsideGreeneryUseCondition true true false true = false := by decide
```

</details>

> 第二十四条　绿化的林木、林地和绿地所有者或经营管理单位，应加强对林木、林地和绿地的保护管理工作，按国家规定标准，配备专职或兼职管护人员，实行常年管护，并建立健全管护制度，完善各项预防措施，防止损坏以及火灾、病虫鼠害的发生。

[第 24 条 · 绿化管护职责 · 查看 Lean 形式化](吉林市绿化管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿化管护职责。所有者或经营管理单位须按国家标准配备专职或兼职人员，并落实常年管护、管护制度及预防措施 -/
def greeneryCareDutiesMet (fullTimeStaff partTimeStaff nationalStaffingStandard
    yearRoundCare careSystem preventiveMeasures : Bool) : Bool :=
  (fullTimeStaff || partTimeStaff) && nationalStaffingStandard && yearRoundCare &&
    careSystem && preventiveMeasures

theorem seasonalCareFailsYearRoundDuty (fullTime partTime standards system prevention : Bool) :
    greeneryCareDutiesMet fullTime partTime standards false system prevention = false := by
  simp [greeneryCareDutiesMet]

example : greeneryCareDutiesMet false true true true true true = true := by decide
example : greeneryCareDutiesMet true false true true true false = false := by decide
```

</details>

> 第三十条　城市绿化主管部门应加强对城市规划区内树木的管理，对有下列情况之一的树木，应及时组织砍伐、更新：
> （一）树木发生严重病虫害已无法挽救或自然枯死的；
> （二）树木严重枯朽或倾斜，妨碍交通或危及人身、建筑物以及其它设施安全的；
> （三）树龄、树容已达到更新期的；
> （四）因其它原因确需砍伐的。

[第 30 条 · 城市规划区内树木处置 · 查看 Lean 形式化](吉林市绿化管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市规划区内树木处置。城市绿化主管部门对规划区内符合四类情形之一的树木应及时组织砍伐、更新 -/
def timelyTreeReplacementRequired (withinUrbanPlan irrecoverablePests naturallyDead
    severelyDecayed leaning obstructsTraffic endangersSafety renewalDue otherNecessaryFelling :
    Bool) : Bool :=
  withinUrbanPlan && (irrecoverablePests || naturallyDead ||
    ((severelyDecayed || leaning) && (obstructsTraffic || endangersSafety)) ||
    renewalDue || otherNecessaryFelling)

theorem independentNecessaryFellingGround (pests dead decay lean traffic safety due : Bool) :
    timelyTreeReplacementRequired true pests dead decay lean traffic safety due true = true := by
  simp [timelyTreeReplacementRequired]

example : timelyTreeReplacementRequired true false false false true false true false false =
    true := by decide
example : timelyTreeReplacementRequired false true false false false false false false true =
    false := by decide
```

</details>

> 第三十六条　本条例自公告之日起施行。

[第 36 条 · 何时开始施行 · 查看 Lean 形式化](吉林市绿化管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。条文以公告日为施行起点。以归档版本所列2025年4月15日和前一日核验，不推定历史首发日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def appliesFromAnnouncementManagement (announcementDay day : Nat) : Bool :=
  decide (announcementDay ≤ day)

theorem announcementBoundaryManagement (previousDay : Nat) :
    appliesFromAnnouncementManagement (previousDay + 1) (previousDay + 1) = true ∧
    appliesFromAnnouncementManagement (previousDay + 1) previousDay = false := by
  simp [appliesFromAnnouncementManagement, Nat.not_succ_le_self]

example : appliesFromAnnouncementManagement 20250415 20250415 = true := by decide
example : appliesFromAnnouncementManagement 20250415 20250414 = false := by decide
```

</details>

### [吉林市防洪条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7)

索引公布日 2023-08-08，施行日 2023-08-08。

> 第十九条　对水源涵养林、水土保持林等防护林须加强管理和保护，只准进行抚育和更新性质的采伐。

[第 19 条 · 全文 · 查看 Lean 形式化](吉林市防洪条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。水源涵养林等防护林仅准抚育更新性质采伐。 -/
def protectedForestFelling19 (protectedForest tendingFelling renewalFelling : Bool) : Bool := protectedForest && (tendingFelling || renewalFelling)
theorem protectedForestFelling19Positive : protectedForestFelling19 true false true = true := rfl
example : protectedForestFelling19 true false true = true := rfl
example : protectedForestFelling19 true false false = false := rfl
```

</details>

> 第二十条　县级以上人民政府应依据有关规定，筹集防洪工程建设和维护、河道整治、防洪规划制定、防汛抢险物资储备及防汛现代化建设等所需资金和安排劳务。
> 水利建设基金、小型农田水利补助费应优先安排防洪工程建设和维护、河道整治、防洪规划制定、防汛抢险物资储备及防汛现代化建设所需资金。
> 对投资较大、本级财政无力安排的防洪工程项目，在采取临时应急度汛措施的同时，按其立项程序逐级请批，列入水利建设计划。

[第 20 条 · 第三款 · 查看 Lean 形式化](吉林市防洪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。投资较大且本级财政无力安排时，防洪工程应采取临时应急度汛措施、依立项程序逐级请批并列入水利建设计划 -/
def FloodProjectResponseRequired (largeInvestment localFundingAvailable : Bool) : Prop :=
  largeInvestment = true ∧ localFundingAvailable = false

def FloodProjectResponseComplete (temporaryMeasures approvalRequestedByLevel includedInPlan : Bool) : Prop :=
  temporaryMeasures = true ∧ approvalRequestedByLevel = true ∧ includedInPlan = true

def FloodProjectMeetsResponseRule (largeInvestment localFundingAvailable temporaryMeasures
    approvalRequestedByLevel includedInPlan : Bool) : Prop :=
  FloodProjectResponseRequired largeInvestment localFundingAvailable →
    FloodProjectResponseComplete temporaryMeasures approvalRequestedByLevel includedInPlan

theorem largeUnfundedFloodProjectRequiresAllMeasures
    (largeInvestment localFundingAvailable temporaryMeasures approvalRequestedByLevel includedInPlan : Bool)
    (large : largeInvestment = true) (unfunded : localFundingAvailable = false)
    (complies : FloodProjectMeetsResponseRule largeInvestment localFundingAvailable temporaryMeasures
      approvalRequestedByLevel includedInPlan) :
    temporaryMeasures = true ∧ approvalRequestedByLevel = true ∧ includedInPlan = true :=
  complies ⟨large, unfunded⟩

example : FloodProjectMeetsResponseRule true false true true true := by
  simp [FloodProjectMeetsResponseRule, FloodProjectResponseRequired, FloodProjectResponseComplete]
example : ¬ FloodProjectMeetsResponseRule true false true false true := by
  simp [FloodProjectMeetsResponseRule, FloodProjectResponseRequired, FloodProjectResponseComplete]
example : FloodProjectMeetsResponseRule true true false false false := by
  simp [FloodProjectMeetsResponseRule, FloodProjectResponseRequired]
```

</details>

> 第二十四条　本条例自公告之日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](吉林市防洪条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。自公告之日起施行，档案公布和施行同为2023年8月8日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def floodRuleCommenced24 (date : Nat) : Bool := decide (20230808 ≤ date)
theorem floodRuleAnnouncement24 : floodRuleCommenced24 20230808 = true := by decide
example : floodRuleCommenced24 20230809 = true := by decide
example : floodRuleCommenced24 20230807 = false := by decide
```

</details>

### [吉林市餐厨垃圾管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462)

索引公布日 2016-04-01。

> 第三条　本条例所称餐厨垃圾，是指除居民家庭生活以外的食品生产加工及销售、单位供餐、餐饮服务等活动过程中产生的加工废料、食物残余和废弃食用油脂等废弃物。
> 前款所称废弃食用油脂，是指不能再食用的动植物油脂和各类油水混合物。

[第 3 条 · 餐厨垃圾和废弃食用油脂 · 查看 Lean 形式化](吉林市餐厨垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐厨垃圾和废弃食用油脂。排除居民家庭生活来源，按食品相关活动和废弃物类别认定。 -/
def discardedCookingOil (inedibleAnimalOrPlantOil oilWaterMixture : Bool) : Bool :=
  inedibleAnimalOrPlantOil || oilWaterMixture

def isKitchenWaste (household foodActivity scraps leftovers discardedOil similarWaste : Bool) : Bool :=
  !household && foodActivity && (scraps || leftovers || discardedOil || similarWaste)

theorem householdExcluded (activity scraps leftovers oil similar : Bool) :
    isKitchenWaste true activity scraps leftovers oil similar = false := by rfl

example : isKitchenWaste false true false false (discardedCookingOil true false) false = true := by decide
example : isKitchenWaste true true true false false false = false := by decide
```

</details>

> 第二十五条　餐厨垃圾排放单位违反本条例有关规定的，由城市管理行政执法部门按照下列规定予以处罚：
> （一）违反第八条第二款、第十条第（五）项规定，未将餐厨垃圾交由取得特许经营权的企业收运，或者随意倾倒、堆放的，责令改正，处5000元至20000元的罚款；
> （二）违反第十条第（一）项规定，拒不与餐厨垃圾收运企业签订餐厨垃圾收运协议或者未将收运协议报区环境卫生行政主管部门备案的，责令限期改正；逾期不改正的，处2000元的罚款；
> （三）违反第十条第（二）项、第（三）项、第（四）项规定，餐厨垃圾产生后24小时内未将其交给餐厨垃圾收运企业，将餐厨垃圾混入其它垃圾，或者收集容器未保持完好、密闭、整洁的，责令改正，处500元至1000元的罚款；
> （四）违反第十七条规定，未执行转运联单管理有关规定的，责令改正，处1000元至5000元的罚款。

[第 25 条 · 排放单位行政处罚 · 查看 Lean 形式化](吉林市餐厨垃圾管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排放单位行政处罚。按四类违法行为确定责令改正、限期改正和罚款区间，主管机关为城市管理行政执法部门。 -/
inductive DischargerBreach where
  | unauthorizedCollectionOrDumping | refusalOrMissingFiling | lateMixedOrBadContainer | missingManifest

def dischargerPenalty (breach : DischargerBreach) (deadlineMissed : Bool) :
    Bool × Option (Nat × Nat) :=
  match breach with
  | .unauthorizedCollectionOrDumping => (false, some (5000, 20000))
  | .refusalOrMissingFiling => (true, if deadlineMissed then some (2000, 2000) else none)
  | .lateMixedOrBadContainer => (false, some (500, 1000))
  | .missingManifest => (false, some (1000, 5000))
-- The first component records whether the correction order has a specified deadline.
theorem timelyFilingNoFine :
    (dischargerPenalty .refusalOrMissingFiling false).2 = none := by rfl

example : dischargerPenalty .refusalOrMissingFiling true = (true, some (2000, 2000)) := by decide
example : dischargerPenalty .lateMixedOrBadContainer false ≠ (false, some (1000, 5000)) := by decide
```

</details>

> 第二十六条　餐厨垃圾收运和处置企业违反本条例有关规定的，由城市管理行政执法部门按照下列规定予以处罚：
> （一）违反第十二条第（一）项、第（二）项、第（三）项规定，未按照环境卫生作业标准、规范和收运协议约定收运餐厨垃圾，或者收集餐厨垃圾作业后未清理作业场所的，责令改正，处2000元的罚款；收运餐厨垃圾未使用专用密闭车辆，运输车辆及相关设施未保持完好、整洁，或者在运输过程中出现滴漏、撒落的，责令改正，处5000元至10000元的罚款；
> （二）违反第十二条第（四）项、第十六条第（四）项规定，未按照规定的时间和路线将餐厨垃圾运至餐厨垃圾处置企业的，责令改正，给予警告；将其他物质混入餐厨垃圾或者擅自倾倒、买卖、处置餐厨垃圾以及非法掏捞、交易餐厨垃圾的，责令改正，处30000元的罚款；
> （三）违反第十四条第（一）项、第（二）项、第（三）项和第（五）项规定，未按要求配备处置设施、设备或者配备的设施、设备不能正常运行，或者未按照规定设立安全机构、配备安全管理人员、执行安全管理制度的，责令改正，处30000元至50000元的罚款；未按照国家有关规定和技术标准处置餐厨垃圾，将餐厨垃圾转交其他单位或者个人处置，或者未定期对餐厨垃圾处置设施的性能和环保指标进行检测、评价的，责令改正，处50000元至100000元的罚款；
> （四）违反第十五条规定，未经市环境卫生行政主管部门同意擅自停业或者歇业的，责令改正，每停业或者歇业1日处10000元的罚款；造成损失的，依法承担赔偿责任；
> （五）违反第十七条、第十八条、第二十条第一款规定，未执行转运联单管理有关规定，未建立收运、处置台账或者台账记载不真实、完整，或者擅自拆除、改装、闲置、损毁在线视频监控设备的，责令改正，处10000元至30000元的罚款。

[第 26 条 · 收运与处置企业的行政处罚 · 查看 Lean 形式化](吉林市餐厨垃圾管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收运与处置企业的行政处罚。按违法类别确定罚款或警告，责令改正。未经同意停歇业按日计罚，造成损失承担赔偿责任。 -/
inductive OperatorBreach where
  | collectionStandardsAgreementOrCleanup | vehiclesFacilitiesOrSpillage
  | deliveryTimeOrRoute | mixingOrUnauthorizedHandling | disposalEquipmentOrStaffing
  | disposalStandardsTransferOrEvaluation | unauthorizedClosure | manifestsOrRecords

inductive OperatorSanction where
  | warning
  | fine (minimum maximum : Nat) (compensate : Bool)
  deriving DecidableEq

def operatorSanction (breach : OperatorBreach) (closedDays : Nat) (loss : Bool) : OperatorSanction :=
  match breach with
  | .collectionStandardsAgreementOrCleanup => .fine 2000 2000 false
  | .vehiclesFacilitiesOrSpillage => .fine 5000 10000 false
  | .deliveryTimeOrRoute => .warning
  | .mixingOrUnauthorizedHandling => .fine 30000 30000 false
  | .disposalEquipmentOrStaffing => .fine 30000 50000 false
  | .disposalStandardsTransferOrEvaluation => .fine 50000 100000 false
  | .unauthorizedClosure => .fine (10000 * closedDays) (10000 * closedDays) loss
  | .manifestsOrRecords => .fine 10000 30000 false

theorem closureFinePerDay (days : Nat) (loss : Bool) :
    operatorSanction .unauthorizedClosure days loss =
      .fine (10000 * days) (10000 * days) loss := by rfl

example : operatorSanction .unauthorizedClosure 2 true = .fine 20000 20000 true := by decide
example : operatorSanction .deliveryTimeOrRoute 0 false ≠ .fine 2000 2000 false := by decide
```

</details>

> 第二十八条　因违反本条例规定被依法处理的，作为不良信用记录纳入有关诚信机制管理。

[第 28 条 · 不良信用记录 · 查看 Lean 形式化](吉林市餐厨垃圾管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不良信用记录。因违反本条例规定被依法处理的，纳入有关诚信机制。 -/
def recordAdverseCredit (violatedRegulation lawfullyHandledForViolation : Bool) : Bool :=
  violatedRegulation && lawfullyHandledForViolation

theorem requiresLawfulHandling (violated : Bool) :
    recordAdverseCredit violated false = false := by cases violated <;> rfl

example : recordAdverseCredit true true = true := by decide
example : recordAdverseCredit true false = false := by decide
```

</details>

### [吉林市高危体育经营活动管理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134)

索引公布日 2023-06-28，施行日 2023-08-01。

> 第十三条　违反第九条第三款、第十条第（一）项、第（二）项规定的，由公安、卫生健康、生态环境等部门按照有关规定予以处罚。

[第 13 条 · 列举违法的处罚衔接 · 查看 Lean 形式化](吉林市高危体育经营活动管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举违法的处罚衔接。违反第九条第三款、第十条第一项或第二项的，由公安、卫生健康、生态环境等部门按有关规定处罚 -/
def referForPenaltyUnderRelevantRules (article9Paragraph3 article10Item1 article10Item2 : Bool) :
    Bool :=
  article9Paragraph3 || article10Item1 || article10Item2

theorem enumeratedPenaltyRequiresListedViolation (a b c : Bool) :
    referForPenaltyUnderRelevantRules a b c = true ↔ a = true ∨ b = true ∨ c = true := by
  cases a <;> cases b <;> cases c <;> decide

example : referForPenaltyUnderRelevantRules false true false = true := by decide
example : referForPenaltyUnderRelevantRules false false false = false := by decide
```

</details>

### [吉林市工业遗产保护与利用条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325)

索引公布日 2026-08-04。

> 第三十一条　本条例自2026年8月15日起施行。

[第 31 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [吉林市中小学校校园校舍管理条例](原文/吉林市中小学校校园校舍管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 职责分工事项](条文补录801.lean#L11) · [第 4 条 · 适用语境与履行义务](条文补录14819.lean#L11) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 7 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 9 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 10 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 11 条 · 决定审批主体](条文补录2201.lean#L12) · [第 12 条 · 明示承办与办理环节](条文补录14801.lean#L10) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 16 条 · 禁止](行为规范001.lean#L12) · [17](吉林市中小学校校园校舍管理条例.lean#L11) · [18](吉林市中小学校校园校舍管理条例.lean#L43) · [第 19 条 · 义务履行逐份记录核对](条文补录14817.lean#L12) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 23 条 · 禁止](行为规范001.lean#L16) · [第 24 条 · 禁止](行为规范001.lean#L20) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 条件许可行为](条文补录901.lean#L12) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 30 条 · 何时开始施行](条文补录14203.lean#L14) |
| [吉林市人民代表大会专门委员会工作条例](原文/吉林市人民代表大会专门委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470) | 28 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [2](吉林市人民代表大会专门委员会工作条例.lean#L45) · [第 3 条 · 决定审批主体](条文补录2201.lean#L25) · [第 4 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [5](吉林市人民代表大会专门委员会工作条例.lean#L63) · [第 6 条 · 决定审批主体](条文补录2201.lean#L38) · [第 7 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 8 条 · 明示任期相同时段核对](条文补录21801.lean#L8) · [第 9 条 · 条件义务](条文补录401.lean#L15) · [第 10 条 · 禁止](行为规范001.lean#L27) · [11](吉林市人民代表大会专门委员会工作条例.lean#L80) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 15 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 16 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 17 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 18 条 · 报告报送要求](条文补录2401.lean#L11) · [19](吉林市人民代表大会专门委员会工作条例.lean#L11) · [第 20 条 · 过半数](条文补录101.lean#L13) · [第 21 条 · 阶段义务](条文补录501.lean#L28) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 23 条 · 过半数](条文补录101.lean#L29) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 25 条 · 并列行为核对](条文补录2301.lean#L12) · [第 26 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 27 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 28 条 · 何时开始施行](条文补录14203.lean#L31) |
| [吉林市人民代表大会议事规则](原文/吉林市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 3 条 · 过半数](条文补录101.lean#L45) · [第 4 条 · 分期最低次数核对](条文补录5701.lean#L25) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 6 条 · 首项核对列明工作](条文补录17501.lean#L12) · [第 7 条 · 及时办理](条文补录1201.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L34) · [第 9 条 · 比例下限](条文补录101.lean#L58) · [10](吉林市人民代表大会议事规则.lean#L11) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 12 条 · 可选行为记录](条文补录9901.lean#L12) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 14 条 · 过半数](条文补录101.lean#L71) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 16 条 · 清单职权适用](条文补录2001.lean#L13) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 18 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 21 条 · 条件义务](条文补录401.lean#L41) · [第 22 条 · 分句条件义务](条文补录601.lean#L27) · [第 23 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 24 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 25 条 · 组织实施主体](条文补录2201.lean#L51) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 29 条 · 交付表决与表决记录](条文补录11601.lean#L13) · [第 30 条 · 转引依据与办理记录](条文补录14204.lean#L10) · [第 31 条 · 主体许可行为](条文补录901.lean#L25) · [32](吉林市人民代表大会议事规则.lean#L28) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 36 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 37 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 38 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 39 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 41 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 42 条 · 主体许可行为](条文补录901.lean#L38) · [第 43 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L30) · [第 44 条 · 义务](行为规范001.lean#L38) · [第 45 条 · 条件许可行为](条文补录901.lean#L51) · [第 46 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 47 条 · 通知告知要求](条文补录2401.lean#L24) · [第 48 条 · 条件权利行使](条文补录901.lean#L64) · [第 49 条 · 数量上限](条文补录101.lean#L85) · [第 50 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 51 条 · 代表发言表决范围](条文补录18601.lean#L9) · [第 52 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 53 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 54 条 · 过半数](条文补录101.lean#L98) · [第 55 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 56 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 57 条 · 何时开始施行](条文补录14203.lean#L48) |
| [吉林市人民防空工程设施管理条例](原文/吉林市人民防空工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2) | 37 | [1](吉林市人民防空工程设施管理条例.lean#L79) · [2](吉林市人民防空工程设施管理条例.lean#L100) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [4](吉林市人民防空工程设施管理条例.lean#L118) · [5](吉林市人民防空工程设施管理条例.lean#L136) · [6](吉林市人民防空工程设施管理条例.lean#L170) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [8](吉林市人民防空工程设施管理条例.lean#L189) · [第 9 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 10 条 · 组织实施主体](条文补录2201.lean#L64) · [11](吉林市人民防空工程设施管理条例.lean#L11) · [第 12 条 · 条件义务](条文补录401.lean#L54) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 14 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 16 条 · 办理管理主体](条文补录2201.lean#L77) · [第 17 条 · 清单义务适用](条文补录2001.lean#L27) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 19 条 · 禁止事项正反记录核对](条文补录9701.lean#L72) · [第 20 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [21](吉林市人民防空工程设施管理条例.lean#L207) · [第 22 条 · 两项禁止](条文补录601.lean#L40) · [第 23 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [24](吉林市人民防空工程设施管理条例.lean#L233) · [25](吉林市人民防空工程设施管理条例.lean#L247) · [第 26 条 · 办理管理主体](条文补录2201.lean#L90) · [27](吉林市人民防空工程设施管理条例.lean#L27) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [31](吉林市人民防空工程设施管理条例.lean#L261) · [32](吉林市人民防空工程设施管理条例.lean#L277) · [33](吉林市人民防空工程设施管理条例.lean#L50) · [第 34 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 35 条 · 定义的地域分支](条文补录48103.lean#L8) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 37 条 · 何时开始施行](条文补录14203.lean#L65) |
| [吉林市住宅物业管理条例](原文/吉林市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 日数余量](条文补录001.lean#L14) · [第 5 条 · 义务](行为规范001.lean#L158) · [第 6 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L162) · [8](吉林市住宅物业管理条例.lean#L11) · [第 9 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 11 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 12 条 · 数量下限](条文补录101.lean#L113) · [第 13 条 · 可选行为逐份记录核对](条文补录9101.lean#L102) · [第 14 条 · 数量下限](条文补录101.lean#L125) · [第 15 条 · 列举情形之一](条文补录301.lean#L31) · [第 16 条 · 义务](行为规范001.lean#L166) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 18 条 · 日数余量](条文补录001.lean#L27) · [19](吉林市住宅物业管理条例.lean#L24) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 21 条 · 日数余量](条文补录001.lean#L40) · [第 22 条 · 日数余量](条文补录001.lean#L53) · [第 23 条 · 数量下限](条文补录101.lean#L137) · [24](吉林市住宅物业管理条例.lean#L42) · [第 25 条 · 及时办理](条文补录1201.lean#L26) · [第 26 条 · 义务](行为规范001.lean#L170) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 28 条 · 提前量](条文补录101.lean#L148) · [第 29 条 · 分句条件义务](条文补录601.lean#L53) · [第 30 条 · 分句条件义务](条文补录601.lean#L66) · [第 31 条 · 阶段禁止](条文补录501.lean#L41) · [第 32 条 · 指导职责核对](条文补录2801.lean#L13) · [第 33 条 · 层级履行核对](条文补录4701.lean#L13) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 35 条 · 义务](行为规范001.lean#L174) · [第 36 条 · 当时授权分支核对](条文补录3701.lean#L12) · [第 37 条 · 期限余量](数值规则.lean#L11) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [39](吉林市住宅物业管理条例.lean#L70) |
| [吉林市住房公积金管理条例](原文/吉林市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L51) · [3](吉林市住房公积金管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 普遍禁止](条文补录701.lean#L14) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 7 条 · 义务与禁止](条文补录601.lean#L79) · [第 8 条 · 周期办理](条文补录1201.lean#L39) · [第 9 条 · 权利和权利分句分别核对](条文补录10301.lean#L28) · [第 10 条 · 日数余量](条文补录001.lean#L67) · [第 11 条 · 日数余量](条文补录001.lean#L80) · [12](吉林市住房公积金管理条例.lean#L29) · [13](吉林市住房公积金管理条例.lean#L45) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 15 条 · 工作日数余量](条文补录001.lean#L95) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L55) · [17](吉林市住房公积金管理条例.lean#L62) · [第 18 条 · 日数余量](条文补录001.lean#L109) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L25) · [20](吉林市住房公积金管理条例.lean#L75) · [第 21 条 · 数量上限](条文补录101.lean#L161) · [第 22 条 · 列举情形之一](条文补录301.lean#L67) · [第 23 条 · 工作日数余量](条文补录001.lean#L122) · [第 24 条 · 普遍禁止](条文补录701.lean#L27) · [第 25 条 · 期限余量](数值规则.lean#L25) · [第 26 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 31 条 · 何时开始施行](条文补录14203.lean#L79) |
| [吉林市国有土地上房屋征收与补偿条例](原文/吉林市国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5) | 73 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 5 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 8 条 · 条件禁止](条文补录401.lean#L67) · [第 9 条 · 日数余量](条文补录001.lean#L135) · [第 10 条 · 制定编制主体](条文补录2201.lean#L103) · [第 11 条 · 任一情形](条文补录001.lean#L149) · [第 12 条 · 分项义务](条文补录301.lean#L91) · [第 13 条 · 义务](行为规范001.lean#L181) · [14](吉林市国有土地上房屋征收与补偿条例.lean#L11) · [第 15 条 · 数量上限](条文补录101.lean#L172) · [第 16 条 · 日数余量](条文补录001.lean#L165) · [第 17 条 · 提前量](条文补录101.lean#L190) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 19 条 · 条件义务](条文补录401.lean#L80) · [第 20 条 · 义务](行为规范001.lean#L185) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 22 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L189) · [第 24 条 · 期限余量](数值规则.lean#L38) · [第 25 条 · 日数余量](条文补录001.lean#L179) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 27 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 28 条 · 完整前件与禁止分支](条文补录13201.lean#L28) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [30](吉林市国有土地上房屋征收与补偿条例.lean#L39) · [第 31 条 · 选项和选项分句分别核对](条文补录10301.lean#L44) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 34 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 36 条 · 分句条件禁止](条文补录601.lean#L92) · [第 37 条 · 比例上限](条文补录101.lean#L202) · [第 38 条 · 明示前提的承办核对](条文补录10601.lean#L80) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 40 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 41 条 · 日数余量](条文补录001.lean#L194) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 43 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 44 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 45 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 46 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 47 条 · 数量上限](条文补录101.lean#L215) · [第 48 条 · 条件许可行为](条文补录901.lean#L77) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 50 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 51 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 52 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 53 条 · 前件和对应事项之同时办理](条文补录19501.lean#L44) · [第 54 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 55 条 · 日数余量](条文补录001.lean#L208) · [第 56 条 · 条件义务](条文补录401.lean#L93) · [第 57 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 58 条 · 条件义务](条文补录401.lean#L106) · [第 59 条 · 附件内容核对](条文补录3001.lean#L25) · [第 60 条 · 义务](行为规范001.lean#L193) · [第 61 条 · 主体许可行为](条文补录901.lean#L90) · [第 62 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 63 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 64 条 · 损害赔偿的分支记录](条文补录19101.lean#L10) · [第 65 条 · 治安管理处罚转引记录](条文补录19101.lean#L28) · [第 66 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 67 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 68 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L47) · [第 69 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 70 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 71 条 · 主体许可行为](条文补录901.lean#L103) · [第 72 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 73 条 · 何时开始施行](条文补录14203.lean#L93) |
| [吉林市国民经济和社会发展计划审批监督条例](原文/吉林市国民经济和社会发展计划审批监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 层级职责核对](条文补录4701.lean#L28) · [第 5 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 7 条 · 义务](行为规范001.lean#L45) · [第 8 条 · 义务](行为规范001.lean#L49) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 12 条 · 组织实施主体](条文补录2201.lean#L116) · [第 13 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [14](吉林市国民经济和社会发展计划审批监督条例.lean#L11) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 17 条 · 听取职责核对](条文补录2801.lean#L26) · [第 18 条 · 层级履行核对](条文补录4701.lean#L43) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 20 条 · 义务](行为规范001.lean#L53) · [21](吉林市国民经济和社会发展计划审批监督条例.lean#L27) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 23 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 24 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 25 条 · 本地机关的归属和特定职务](条文补录31401.lean#L25) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 27 条 · 何时开始施行](条文补录14203.lean#L107) |
| [吉林市地方立法条例](原文/吉林市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 可选行为记录](条文补录9901.lean#L31) · [第 4 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 6 条 · 义务](行为规范001.lean#L200) · [第 7 条 · 义务](行为规范001.lean#L204) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [10](吉林市地方立法条例.lean#L11) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 12 条 · 按项核对地方立法事项](条文补录9301.lean#L63) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 16 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 17 条 · 条件许可行为](条文补录901.lean#L116) · [第 18 条 · 派员职责核对](条文补录2801.lean#L39) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L124) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 23 条 · 过半数](条文补录101.lean#L227) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 25 条 · 条件许可行为](条文补录901.lean#L129) · [第 26 条 · 条件义务](条文补录401.lean#L119) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 28 条 · 条件许可行为](条文补录901.lean#L142) · [第 29 条 · 分句条件义务](条文补录601.lean#L105) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 31 条 · 阶段义务](条文补录501.lean#L54) · [第 32 条 · 条件义务](条文补录401.lean#L132) · [第 33 条 · 数量下限](条文补录101.lean#L240) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 35 条 · 报告报送要求](条文补录2401.lean#L37) · [第 36 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 37 条 · 派员职责核对](条文补录2801.lean#L65) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 39 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 40 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 41 条 · 过半数](条文补录101.lean#L251) · [第 42 条 · 可选办理方式](条文补录3101.lean#L138) · [第 43 条 · 事前履责分支核对](条文补录3701.lean#L82) · [第 44 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 45 条 · 义务](行为规范001.lean#L208) · [第 46 条 · 决定审批主体](条文补录2201.lean#L129) · [第 47 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 48 条 · 期限余量](数值规则.lean#L52) · [第 49 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 50 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 51 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 52 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 53 条 · 日数余量](条文补录001.lean#L222) · [第 54 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 55 条 · 主体权利行使](条文补录901.lean#L155) · [第 56 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 57 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 58 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 59 条 · 办理程度核对](条文补录2501.lean#L13) · [第 60 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 61 条 · 报告报送要求](条文补录2401.lean#L50) · [第 62 条 · 条件义务](条文补录401.lean#L145) · [第 63 条 · 职责分工事项](条文补录801.lean#L71) · [第 64 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 65 条 · 条件义务](条文补录401.lean#L158) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 67 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 68 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 69 条 · 何时开始施行](条文补录14203.lean#L121) |
| [吉林市城区养犬管理条例](原文/吉林市城区养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497) | 24 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 监督、指导与职权范围](条文补录21501.lean#L9) · [4](吉林市城区养犬管理条例.lean#L11) · [第 5 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 6 条 · 数量上限](条文补录101.lean#L266) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 9 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 11 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L65) · [第 12 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 13 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 14 条 · 条件义务](条文补录401.lean#L249) · [第 15 条 · 阶段义务](条文补录501.lean#L119) · [第 16 条 · 主体许可行为](条文补录901.lean#L168) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 18 条 · 制定编制主体](条文补录2201.lean#L155) · [第 19 条 · 罚款区间](数值规则.lean#L78) · [第 20 条 · 条件义务](条文补录401.lean#L262) · [第 21 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 22 条 · 本法规术语与完整定义的双向比对](条文补录14806.lean#L12) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 24 条 · 何时开始施行](条文补录14203.lean#L152) |
| [吉林市城市园林绿化条例](原文/吉林市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 义务](行为规范001.lean#L246) · [第 4 条 · 相邻行为分别核对义务与权利](条文补录17701.lean#L12) · [第 5 条 · 组织实施主体](条文补录2201.lean#L168) · [第 6 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L44) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 9 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 10 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 11 条 · 并列行为核对](条文补录2301.lean#L40) · [第 12 条 · 义务](行为规范001.lean#L250) · [第 13 条 · 直接负责事项](条文补录801.lean#L101) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [第 15 条 · 禁止](行为规范001.lean#L254) · [第 16 条 · 在字限定与同案行为核对](条文补录8101.lean#L71) · [17](吉林市城市园林绿化条例.lean#L11) · [第 18 条 · 禁止行为](条文补录001.lean#L371) · [19](吉林市城市园林绿化条例.lean#L39) · [第 20 条 · 完整前件与指定办理分支](条文补录13201.lean#L62) · [第 21 条 · 处分对象及认定核对](条文补录13701.lean#L29) · [第 22 条 · 条件许可行为](条文补录901.lean#L181) · [第 23 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [25](吉林市城市园林绿化条例.lean#L67) |
| [吉林市城市房屋安全管理条例](原文/吉林市城市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L185) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L80) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 9 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 11 条 · 阶段义务](条文补录501.lean#L145) · [12](吉林市城市房屋安全管理条例.lean#L49) · [第 13 条 · 义务](行为规范001.lean#L272) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 15 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 17 条 · 期限余量](数值规则.lean#L113) · [18](吉林市城市房屋安全管理条例.lean#L11) · [第 19 条 · 条件义务](条文补录401.lean#L288) · [第 20 条 · 条件义务](条文补录401.lean#L301) · [第 21 条 · 条件义务](条文补录401.lean#L314) · [第 22 条 · 义务](行为规范001.lean#L276) · [第 23 条 · 阶段义务](条文补录501.lean#L158) · [第 24 条 · 条件义务](条文补录401.lean#L327) · [25](吉林市城市房屋安全管理条例.lean#L24) · [第 26 条 · 条件义务](条文补录401.lean#L340) · [第 27 条 · 及时办理](条文补录1201.lean#L78) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 29 条 · 工作日数余量](条文补录001.lean#L460) · [第 30 条 · 立即办理](条文补录1201.lean#L91) · [第 31 条 · 阶段义务](条文补录501.lean#L171) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 33 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L30) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 35 条 · 立即办理](条文补录1201.lean#L117) · [第 36 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 37 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 38 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 39 条 · 日数余量](条文补录001.lean#L473) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 43 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 44 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 46 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 47 条 · 加强工作](条文补录1701.lean#L51) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 49 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 51 条 · 何时开始施行](条文补录14203.lean#L183) |
| [吉林市城镇国有土地有偿使用条例](原文/吉林市城镇国有土地有偿使用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [2](吉林市城镇国有土地有偿使用条例.lean#L52) · [3](吉林市城镇国有土地有偿使用条例.lean#L68) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 6 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L11) · [第 7 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 8 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 9 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 10 条 · 通过字限定与同案行为核对](条文补录8101.lean#L86) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 12 条 · 条件义务](条文补录401.lean#L353) · [第 13 条 · 日数余量](条文补录001.lean#L486) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 15 条 · 日数余量](条文补录001.lean#L504) · [第 16 条 · 适用语境与行使权利](条文补录13801.lean#L96) · [第 17 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 18 条 · 义务](行为规范001.lean#L283) · [第 19 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L48) · [第 20 条 · 日数余量](条文补录001.lean#L521) · [第 21 条 · 同一记录可选事项核对](条文补录6701.lean#L155) · [第 22 条 · 制定编制主体](条文补录2201.lean#L194) · [第 23 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 24 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L28) · [25](吉林市城镇国有土地有偿使用条例.lean#L11) · [第 26 条 · 数量上限](条文补录101.lean#L284) · [第 27 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 28 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [29](吉林市城镇国有土地有偿使用条例.lean#L27) · [第 30 条 · 同一记录可选事项核对](条文补录6701.lean#L171) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 32 条 · 释义及其明列示例核对](条文补录9201.lean#L71) · [第 33 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 34 条 · 日数余量](条文补录001.lean#L534) · [第 35 条 · 前件和对应事项之同时办理](条文补录19501.lean#L116) · [第 36 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [第 37 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 38 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 39 条 · 日数余量](条文补录001.lean#L551) · [40](吉林市城镇国有土地有偿使用条例.lean#L82) · [第 41 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 42 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 43 条 · 日数余量](条文补录001.lean#L567) · [44](吉林市城镇国有土地有偿使用条例.lean#L97) · [第 45 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 46 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 47 条 · 全部条件](条文补录001.lean#L583) · [第 48 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 49 条 · 两处明示条件及对应事项核对](条文补录14201.lean#L12) · [第 50 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 51 条 · 比例上限](条文补录101.lean#L296) · [第 52 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 53 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 54 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L84) · [第 55 条 · 责令事项及前提核对](条文补录13701.lean#L65) · [第 56 条 · 罚款区间](条文补录001.lean#L600) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 59 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 60 条 · 罚款区间](数值规则.lean#L135) · [第 61 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [62](吉林市城镇国有土地有偿使用条例.lean#L112) |
| [吉林市工业节约能源条例](原文/吉林市工业节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14804.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14818.lean#L11) · [第 3 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 4 条 · 加强工作力度核对](条文补录14812.lean#L13) · [第 5 条 · 机构身份与职责记录](条文补录14810.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L60) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 8 条 · 机构身份与应办事项记录](条文补录14810.lean#L28) · [第 9 条 · 机构身份与应办事项记录](条文补录14810.lean#L46) · [第 10 条 · 同句分段核对义务与义务](条文补录14811.lean#L12) · [11](吉林市工业节约能源条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L64) · [第 13 条 · 义务](行为规范001.lean#L68) · [第 14 条 · 适用语境与履行义务](条文补录14819.lean#L28) · [第 15 条 · 制度运行与推行核对](条文补录14808.lean#L11) · [第 16 条 · 办理管理主体](条文补录14803.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L72) · [第 18 条 · 义务](行为规范001.lean#L76) · [第 19 条 · 义务履行逐份记录核对](条文补录14817.lean#L30) · [20](吉林市工业节约能源条例.lean#L44) · [第 21 条 · 义务](行为规范001.lean#L80) · [第 22 条 · 制度运行与推行核对](条文补录14808.lean#L26) · [第 23 条 · 机构身份与禁止事项记录](条文补录14810.lean#L64) · [第 24 条 · 两项措施逐项核对](条文补录14814.lean#L12) · [第 25 条 · 适用语境与履行义务](条文补录14819.lean#L45) · [第 26 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L84) · [第 28 条 · 本项后果与明列前提下的责令事项及前提核对](条文补录19301.lean#L10) · [第 29 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L45) · [第 30 条 · 条件许可行为](条文补录14813.lean#L12) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 32 条 · 处分对象及认定核对](条文补录14802.lean#L29) · [第 33 条 · 指定主体实际经办的核对](条文补录14809.lean#L10) · [第 34 条 · 何时开始施行](条文补录14203.lean#L197) |
| [吉林市市政设施管理条例](原文/吉林市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 表彰或奖励适用对象核对](条文补录4801.lean#L27) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 9 条 · 征求职责核对](条文补录2801.lean#L91) · [第 10 条 · 协调关系核对](条文补录2701.lean#L38) · [11](吉林市市政设施管理条例.lean#L11) · [12](吉林市市政设施管理条例.lean#L29) · [第 13 条 · 条件禁止](条文补录401.lean#L366) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 16 条 · 及时办理](条文补录1201.lean#L130) · [第 17 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 19 条 · 阶段义务](条文补录501.lean#L184) · [第 20 条 · 阶段义务](条文补录501.lean#L197) · [第 21 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 23 条 · 数量上限](条文补录101.lean#L309) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L169) · [第 25 条 · 义务和义务分句分别核对](条文补录10301.lean#L76) · [第 26 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 28 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 30 条 · 禁止行为](条文补录001.lean#L673) · [第 31 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 33 条 · 阶段义务](条文补录501.lean#L210) · [第 34 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 35 条 · 分句条件义务](条文补录601.lean#L209) · [第 36 条 · 禁止行为](条文补录001.lean#L692) · [第 37 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 38 条 · 并列原则核对](条文补录1401.lean#L26) · [第 39 条 · 条件义务](条文补录401.lean#L379) · [第 40 条 · 条件义务](条文补录401.lean#L392) · [第 41 条 · 全部条件](条文补录001.lean#L713) · [第 42 条 · 条件义务](条文补录401.lean#L405) · [第 43 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 44 条 · 禁止行为](条文补录001.lean#L731) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 46 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 47 条 · 义务](行为规范001.lean#L309) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 49 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 50 条 · 义务](行为规范001.lean#L313) · [第 51 条 · 及时办理](条文补录1201.lean#L156) · [第 52 条 · 禁止行为](条文补录001.lean#L748) · [第 53 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 54 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 55 条 · 禁止](行为规范001.lean#L317) · [第 56 条 · 禁止](行为规范001.lean#L321) · [第 57 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 58 条 · 列举禁令的行为命中](条文补录12801.lean#L63) · [第 59 条 · 赔偿和致损归属核对](条文补录14802.lean#L47) · [第 60 条 · 阶段义务](条文补录501.lean#L223) · [第 61 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 62 条 · 处分对象及认定核对](条文补录13701.lean#L83) · [第 63 条 · 条件许可行为](条文补录901.lean#L220) · [第 64 条 · 制定编制主体](条文补录2201.lean#L233) · [第 65 条 · 参照执行与事项核对](条文补录8501.lean#L123) · [第 66 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 67 条 · 何时开始施行](条文补录14203.lean#L211) |
| [吉林市房屋权属登记条例](原文/吉林市房屋权属登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 地域和事项](条文补录301.lean#L201) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 6 条 · 义务](行为规范001.lean#L328) · [7](吉林市房屋权属登记条例.lean#L38) · [8](吉林市房屋权属登记条例.lean#L56) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 10 条 · 条件义务](条文补录401.lean#L418) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 12 条 · 报告报送要求](条文补录2401.lean#L63) · [第 13 条 · 条件义务](条文补录401.lean#L431) · [第 14 条 · 报告报送要求](条文补录2401.lean#L76) · [第 15 条 · 条件义务](条文补录401.lean#L444) · [第 16 条 · 数量上限](条文补录101.lean#L324) · [第 17 条 · 工作日数余量](条文补录001.lean#L768) · [第 18 条 · 择一事由和适用性核对](条文补录7901.lean#L80) · [第 19 条 · 列举情形之一](条文补录301.lean#L217) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 21 条 · 义务](行为规范001.lean#L332) · [第 22 条 · 期限余量](数值规则.lean#L148) · [第 23 条 · 可选办理依据核对](条文补录6301.lean#L26) · [第 24 条 · 依规办理核对](条文补录3801.lean#L26) · [25](吉林市房屋权属登记条例.lean#L79) · [第 26 条 · 条件义务](条文补录401.lean#L457) · [第 27 条 · 法律法规转致](条文补录1001.lean#L156) · [第 28 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 29 条 · 事后履责分支核对](条文补录3701.lean#L110) · [第 30 条 · 任一情形](条文补录001.lean#L789) · [第 31 条 · 清单义务适用](条文补录2001.lean#L41) · [第 32 条 · 日数余量](条文补录001.lean#L806) · [第 33 条 · 清单义务适用](条文补录2001.lean#L55) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 35 条 · 分句条件义务](条文补录601.lean#L248) · [第 36 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 37 条 · 列举情形之一](条文补录301.lean#L236) · [第 38 条 · 完整前件与指定办理分支](条文补录14202.lean#L11) · [第 39 条 · 条件义务](条文补录401.lean#L470) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 41 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 42 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 43 条 · 数量上限](条文补录101.lean#L335) · [44](吉林市房屋权属登记条例.lean#L11) · [第 45 条 · 条件义务](条文补录401.lean#L483) · [第 46 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 47 条 · 义务](行为规范001.lean#L336) · [第 48 条 · 条件义务](条文补录401.lean#L496) · [第 49 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 50 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 51 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 52 条 · 明示前提的承办核对](条文补录10601.lean#L114) · [第 53 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 56 条 · 何时开始施行](条文补录14203.lean#L225) |
| [吉林市文明行为促进条例](原文/吉林市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b) | 21 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 6 条 · 义务履行逐份记录核对](条文补录14817.lean#L48) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [12](吉林市文明行为促进条例.lean#L11) · [第 13 条 · 层级履行核对](条文补录4701.lean#L88) · [第 14 条 · 阶段义务](条文补录501.lean#L236) · [15](吉林市文明行为促进条例.lean#L31) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 17 条 · 办理程度核对](条文补录2501.lean#L91) · [第 18 条 · 处罚条件及认定核对](条文补录13701.lean#L155) · [19](吉林市文明行为促进条例.lean#L51) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 21 条 · 何时开始施行](条文补录14203.lean#L239) |
| [吉林市旅游条例](原文/吉林市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L131) · [第 3 条 · 地域和事项](条文补录301.lean#L257) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 并列三项任务](条文补录1101.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L343) · [第 8 条 · 在字限定与同案行为核对](条文补录8101.lean#L101) · [第 9 条 · 分句条件义务](条文补录601.lean#L261) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 11 条 · 义务](行为规范001.lean#L347) · [第 12 条 · 办理程度核对](条文补录2501.lean#L104) · [第 13 条 · 支持事项](条文补录1501.lean#L26) · [第 14 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 17 条 · 鼓励事项](条文补录1501.lean#L40) · [第 18 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 20 条 · 规划方案核对](条文补录1401.lean#L39) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 23 条 · 鼓励事项](条文补录1501.lean#L54) · [第 24 条 · 鼓励事项](条文补录1501.lean#L68) · [第 25 条 · 并列两项任务](条文补录1101.lean#L39) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 28 条 · 义务](行为规范001.lean#L351) · [第 29 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L355) · [第 31 条 · 依规办理核对](条文补录3801.lean#L40) · [第 32 条 · 条件义务](条文补录401.lean#L522) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 35 条 · 禁止](行为规范001.lean#L359) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 38 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 39 条 · 登记备案要求](条文补录2401.lean#L89) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 42 条 · 依规办理核对](条文补录3801.lean#L54) · [第 43 条 · 阶段义务](条文补录501.lean#L249) · [第 44 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 45 条 · 分项义务](条文补录301.lean#L273) · [第 46 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 47 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 48 条 · 义务](行为规范001.lean#L363) · [49](吉林市旅游条例.lean#L11) · [第 50 条 · 义务](行为规范001.lean#L367) · [51](吉林市旅游条例.lean#L28) · [第 52 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 53 条 · 并列行为核对](条文补录2301.lean#L54) · [第 54 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 55 条 · 义务](行为规范001.lean#L371) · [第 56 条 · 义务](行为规范001.lean#L375) · [第 57 条 · 日数余量](条文补录001.lean#L833) · [第 58 条 · 期限余量](数值规则.lean#L177) · [第 59 条 · 责令事项及前提核对](条文补录13701.lean#L173) · [第 60 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L45) · [第 61 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 63 条 · 何时开始施行](条文补录18101.lean#L14) |
| [吉林市无偿献血条例](原文/吉林市无偿献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf9ba50024d7) | 24 | [1](吉林市无偿献血条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [4](吉林市无偿献血条例.lean#L25) · [5](吉林市无偿献血条例.lean#L40) · [第 6 条 · 义务](行为规范001.lean#L91) · [第 7 条 · 义务](行为规范001.lean#L95) · [8](吉林市无偿献血条例.lean#L61) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L195) · [10](吉林市无偿献血条例.lean#L75) · [11](吉林市无偿献血条例.lean#L94) · [12](吉林市无偿献血条例.lean#L114) · [13](吉林市无偿献血条例.lean#L128) · [14](吉林市无偿献血条例.lean#L143) · [第 15 条 · 义务](行为规范001.lean#L99) · [16](吉林市无偿献血条例.lean#L158) · [17](吉林市无偿献血条例.lean#L172) · [18](吉林市无偿献血条例.lean#L190) · [第 19 条 · 义务](行为规范001.lean#L103) · [20](吉林市无偿献血条例.lean#L204) · [21](吉林市无偿献血条例.lean#L224) · [22](吉林市无偿献血条例.lean#L238) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 24 条 · 何时开始施行](条文补录14203.lean#L256) |
| [吉林市无规定动物疫病区建设管理条例](原文/吉林市无规定动物疫病区建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b) | 40 | [1](吉林市无规定动物疫病区建设管理条例.lean#L11) · [2](吉林市无规定动物疫病区建设管理条例.lean#L25) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L51) · [5](吉林市无规定动物疫病区建设管理条例.lean#L39) · [6](吉林市无规定动物疫病区建设管理条例.lean#L56) · [第 7 条 · 义务](行为规范001.lean#L110) · [8](吉林市无规定动物疫病区建设管理条例.lean#L70) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [10](吉林市无规定动物疫病区建设管理条例.lean#L84) · [11](吉林市无规定动物疫病区建设管理条例.lean#L100) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L145) · [13](吉林市无规定动物疫病区建设管理条例.lean#L115) · [14](吉林市无规定动物疫病区建设管理条例.lean#L129) · [第 15 条 · 义务](行为规范001.lean#L114) · [第 16 条 · 义务](行为规范001.lean#L118) · [第 17 条 · 条件义务](条文补录401.lean#L535) · [18](吉林市无规定动物疫病区建设管理条例.lean#L143) · [19](吉林市无规定动物疫病区建设管理条例.lean#L157) · [第 20 条 · 义务](行为规范001.lean#L122) · [第 21 条 · 条件义务](条文补录401.lean#L548) · [22](吉林市无规定动物疫病区建设管理条例.lean#L172) · [23](吉林市无规定动物疫病区建设管理条例.lean#L187) · [24](吉林市无规定动物疫病区建设管理条例.lean#L201) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L169) · [26](吉林市无规定动物疫病区建设管理条例.lean#L222) · [第 27 条 · 义务](行为规范001.lean#L126) · [28](吉林市无规定动物疫病区建设管理条例.lean#L237) · [第 29 条 · 条件义务](条文补录401.lean#L561) · [30](吉林市无规定动物疫病区建设管理条例.lean#L253) · [31](吉林市无规定动物疫病区建设管理条例.lean#L268) · [32](吉林市无规定动物疫病区建设管理条例.lean#L282) · [33](吉林市无规定动物疫病区建设管理条例.lean#L302) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 35 条 · 罚款上限](条文补录101.lean#L347) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L182) · [37](吉林市无规定动物疫病区建设管理条例.lean#L316) · [38](吉林市无规定动物疫病区建设管理条例.lean#L330) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L522) · [40](吉林市无规定动物疫病区建设管理条例.lean#L349) |
| [吉林市档案管理条例](原文/吉林市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L146) · [3](吉林市档案管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 鼓励事项](条文补录1501.lean#L82) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L42) · [第 8 条 · 并列依据核对](条文补录2301.lean#L68) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 11 条 · 义务](行为规范001.lean#L382) · [第 12 条 · 义务](行为规范001.lean#L386) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 14 条 · 任一情形](条文补录001.lean#L851) · [第 15 条 · 任一情形](条文补录001.lean#L869) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 17 条 · 并列行为核对](条文补录2301.lean#L82) · [第 18 条 · 义务](行为规范001.lean#L390) · [第 19 条 · 主体许可行为](条文补录901.lean#L233) · [第 20 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 22 条 · 期限余量](数值规则.lean#L190) · [第 23 条 · 适用语境与选择办理](条文补录13801.lean#L130) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L64) · [25](吉林市档案管理条例.lean#L26) · [第 26 条 · 可选办理方式](条文补录3101.lean#L180) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 28 条 · 主体许可行为](条文补录901.lean#L246) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 30 条 · 处罚条件及认定核对](条文补录13701.lean#L191) · [第 31 条 · 罚款区间](条文补录001.lean#L888) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 34 条 · 条件许可行为](条文补录901.lean#L259) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L538) · [36](吉林市档案管理条例.lean#L42) |
| [吉林市森林资源管理条例](原文/吉林市森林资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [2](吉林市森林资源管理条例.lean#L11) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L87) · [第 4 条 · 层级职责核对](条文补录4701.lean#L103) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 6 条 · 制定编制主体](条文补录2201.lean#L246) · [第 7 条 · 适用语境与禁止行为](条文补录13801.lean#L147) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L554) · [第 9 条 · 前置时点下的禁令记录](条文补录12301.lean#L47) · [第 10 条 · 分句条件禁止](条文补录601.lean#L287) · [第 11 条 · 数量上限](条文补录101.lean#L364) · [第 12 条 · 条件义务](条文补录401.lean#L574) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L102) · [14](吉林市森林资源管理条例.lean#L25) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [16](吉林市森林资源管理条例.lean#L39) · [第 17 条 · 组织实施主体](条文补录2201.lean#L259) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 19 条 · 直接负责事项](条文补录801.lean#L221) · [第 20 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 21 条 · 条件义务](条文补录401.lean#L587) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 23 条 · 比例下限](条文补录101.lean#L382) · [第 24 条 · 禁止](行为规范001.lean#L133) · [第 25 条 · 普遍禁止](条文补录701.lean#L53) · [第 26 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 28 条 · 协助职责核对](条文补录2801.lean#L104) · [29](吉林市森林资源管理条例.lean#L53) · [第 30 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [31](吉林市森林资源管理条例.lean#L77) · [第 32 条 · 公示公开要求](条文补录2401.lean#L102) · [第 33 条 · 清单禁止适用](条文补录2001.lean#L69) · [34](吉林市森林资源管理条例.lean#L96) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 36 条 · 条件许可行为](条文补录901.lean#L272) · [37](吉林市森林资源管理条例.lean#L122) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L570) · [39](吉林市森林资源管理条例.lean#L136) |
| [吉林市殡葬管理条例](原文/吉林市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 直接负责事项](条文补录801.lean#L236) · [第 5 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 6 条 · 条件义务](条文补录401.lean#L600) · [第 7 条 · 同句分段核对义务与禁止](条文补录14811.lean#L30) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [9](吉林市殡葬管理条例.lean#L11) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L221) · [12](吉林市殡葬管理条例.lean#L30) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 14 条 · 办理程度核对](条文补录2501.lean#L143) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [16](吉林市殡葬管理条例.lean#L46) · [17](吉林市殡葬管理条例.lean#L66) · [18](吉林市殡葬管理条例.lean#L91) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 23 条 · 条件许可行为](条文补录901.lean#L285) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L586) · [第 27 条 · 何时开始施行](条文补录14203.lean#L270) |
| [吉林市民办教育促进条例](原文/吉林市民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 地域和事项](条文补录301.lean#L293) · [第 4 条 · 直接负责事项](条文补录801.lean#L251) · [第 5 条 · 义务](行为规范001.lean#L397) · [第 6 条 · 登记备案要求](条文补录2401.lean#L115) · [第 7 条 · 批准或同意等前提](条文补录501.lean#L262) · [第 8 条 · 禁止事项正反记录核对](条文补录9701.lean#L212) · [第 9 条 · 可选行为记录](条文补录9901.lean#L50) · [第 10 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 12 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 14 条 · 送交审议或审核与办理记录](条文补录11601.lean#L30) · [第 15 条 · 义务](行为规范001.lean#L401) · [第 16 条 · 并列两项任务](条文补录1101.lean#L52) · [第 17 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 18 条 · 可选行为记录](条文补录9901.lean#L69) · [19](吉林市民办教育促进条例.lean#L11) · [第 20 条 · 办理管理主体](条文补录2201.lean#L272) · [第 21 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L120) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L54) · [24](吉林市民办教育促进条例.lean#L28) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 26 条 · 并列义务](条文补录401.lean#L613) · [第 27 条 · 期限余量](数值规则.lean#L211) · [第 28 条 · 条件义务](条文补录401.lean#L626) · [第 29 条 · 并列行为核对](条文补录2301.lean#L96) · [第 30 条 · 鼓励事项](条文补录1501.lean#L96) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 32 条 · 前件和对应事项之同时办理](条文补录19501.lean#L152) · [第 33 条 · 支持事项](条文补录1501.lean#L110) · [第 34 条 · 阶段义务](条文补录501.lean#L275) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 37 条 · 条件许可行为](条文补录901.lean#L298) · [第 38 条 · 履职行为行政处分核对](条文补录3401.lean#L54) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L602) · [第 41 条 · 何时开始施行](条文补录14401.lean#L14) |
| [吉林市气象灾害防御条例](原文/吉林市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 3 条 · 及时办理](条文补录1201.lean#L182) · [第 4 条 · 直接负责事项](条文补录801.lean#L266) · [第 5 条 · 周期办理](条文补录1201.lean#L195) · [第 6 条 · 分句条件义务](条文补录601.lean#L300) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 8 条 · 义务](行为规范001.lean#L408) · [9](吉林市气象灾害防御条例.lean#L11) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 11 条 · 义务](行为规范001.lean#L412) · [第 12 条 · 并列两项任务](条文补录1101.lean#L65) · [第 13 条 · 阶段义务](条文补录501.lean#L288) · [第 14 条 · 及时办理](条文补录1201.lean#L208) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 16 条 · 义务](行为规范001.lean#L416) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 18 条 · 数量下限](条文补录101.lean#L395) · [第 19 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 22 条 · 行动时效性核对](条文补录2501.lean#L156) · [第 23 条 · 全部条件](条文补录001.lean#L901) · [第 24 条 · 分句条件禁止](条文补录601.lean#L313) · [第 25 条 · 并列义务](条文补录401.lean#L639) · [26](吉林市气象灾害防御条例.lean#L31) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 28 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 29 条 · 义务](行为规范001.lean#L420) · [第 30 条 · 条件禁止](条文补录401.lean#L652) · [第 31 条 · 明列事项的承办核对](条文补录10601.lean#L148) · [第 32 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 34 条 · 普遍禁止](条文补录701.lean#L66) · [第 35 条 · 期限余量](数值规则.lean#L226) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 37 条 · 履职行为行政处分核对](条文补录3401.lean#L68) · [38](吉林市气象灾害防御条例.lean#L52) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L618) · [第 40 条 · 何时开始施行](条文补录14203.lean#L287) |
| [吉林市水土保持条例](原文/吉林市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1) | 31 | [1](吉林市水土保持条例.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [3](吉林市水土保持条例.lean#L25) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L634) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L90) · [8](吉林市水土保持条例.lean#L39) · [9](吉林市水土保持条例.lean#L55) · [第 10 条 · 擅自行为限制](条文补录1301.lean#L260) · [11](吉林市水土保持条例.lean#L71) · [第 12 条 · 必经手续要求](条文补录3501.lean#L55) · [13](吉林市水土保持条例.lean#L85) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L273) · [15](吉林市水土保持条例.lean#L100) · [第 16 条 · 条件义务](条文补录401.lean#L665) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 19 条 · 编制文件](条文补录1601.lean#L103) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 21 条 · 必经手续要求](条文补录3501.lean#L69) · [第 22 条 · 按项核对明列禁止](条文补录9301.lean#L131) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 24 条 · 办理管理主体](条文补录2201.lean#L285) · [第 25 条 · 阶段义务](条文补录501.lean#L301) · [第 26 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 27 条 · 罚款区间](数值规则.lean#L239) · [第 28 条 · 条件许可行为](条文补录901.lean#L311) · [第 29 条 · 禁止](行为规范001.lean#L427) · [30](吉林市水土保持条例.lean#L114) · [31](吉林市水土保持条例.lean#L128) |
| [吉林市河道管理条例](原文/吉林市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L309) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L78) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 10 条 · 条件禁止](条文补录401.lean#L678) · [第 11 条 · 条件义务](条文补录401.lean#L691) · [第 12 条 · 符合要求核对](条文补录3801.lean#L96) · [第 13 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 14 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L138) · [15](吉林市河道管理条例.lean#L11) · [第 16 条 · 条件义务](条文补录401.lean#L704) · [第 17 条 · 周期办理](条文补录1201.lean#L221) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 19 条 · 并列公开核对](条文补录2301.lean#L110) · [第 20 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L119) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L312) · [第 23 条 · 事项发生阶段核对](条文补录7001.lean#L146) · [第 24 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L156) · [第 25 条 · 会同办理](条文补录1201.lean#L234) · [第 26 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 29 条 · 普遍禁止](条文补录701.lean#L92) · [30](吉林市河道管理条例.lean#L28) · [31](吉林市河道管理条例.lean#L59) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 33 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L650) · [第 35 条 · 阶段义务](条文补录501.lean#L314) · [第 36 条 · 擅自行为限制](条文补录1301.lean#L351) · [第 37 条 · 首项核对列明范围](条文补录17501.lean#L96) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L666) · [第 40 条 · 何时开始施行](条文补录001.lean#L918) |
| [吉林市清真食品管理条例](原文/吉林市清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879) | 16 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L161) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 支持职责核对](条文补录2801.lean#L117) · [第 6 条 · 比例要求的包含式下限](条文补录11701.lean#L11) · [7](吉林市清真食品管理条例.lean#L11) · [8](吉林市清真食品管理条例.lean#L26) · [第 9 条 · 前件合读与禁止行为](条文补录15301.lean#L137) · [第 10 条 · 罚款区间](条文补录001.lean#L931) · [第 11 条 · 罚款区间](数值规则.lean#L260) · [第 12 条 · 罚款区间](条文补录001.lean#L944) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L682) · [第 16 条 · 何时开始施行](条文补录18101.lean#L28) |
| [吉林市烟草专卖管理若干规定](原文/吉林市烟草专卖管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [2](吉林市烟草专卖管理若干规定.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 4 条 · 职责分工事项](条文补录801.lean#L296) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 6 条 · 直接负责事项](条文补录801.lean#L311) · [第 7 条 · 期限余量](数值规则.lean#L273) · [第 8 条 · 符合要求核对](条文补录3801.lean#L124) · [第 9 条 · 普遍禁止](条文补录701.lean#L105) · [10](吉林市烟草专卖管理若干规定.lean#L26) · [第 11 条 · 并列行为核对](条文补录2301.lean#L124) · [12](吉林市烟草专卖管理若干规定.lean#L38) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 14 条 · 倍数罚款](条文补录101.lean#L407) · [第 15 条 · 任一情形](条文补录001.lean#L957) · [第 16 条 · 办理管理主体](条文补录2201.lean#L298) · [第 17 条 · 何时开始施行](条文补录14203.lean#L301) |
| [吉林市爱国卫生工作条例](原文/吉林市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1) | 39 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 5 条 · 义务](行为规范001.lean#L434) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L215) · [第 10 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 11 条 · 首项核对明列职责](条文补录17501.lean#L117) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L194) · [第 13 条 · 并列四项任务](条文补录1101.lean#L78) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 15 条 · 并列义务](条文补录401.lean#L717) · [第 16 条 · 健全或完善事项](条文补录1601.lean#L142) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 18 条 · 并列义务](条文补录401.lean#L730) · [第 19 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 21 条 · 分项义务](条文补录301.lean#L325) · [第 22 条 · 分项义务](条文补录301.lean#L351) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L60) · [24](吉林市爱国卫生工作条例.lean#L11) · [第 25 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 26 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 29 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L48) · [第 30 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 32 条 · 并列行为核对](条文补录2301.lean#L138) · [第 33 条 · 可选办理方式](条文补录3101.lean#L208) · [第 34 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 36 条 · 周期办理](条文补录1201.lean#L247) · [第 37 条 · 处分对象及认定核对](条文补录13701.lean#L209) · [第 38 条 · 罚款区间](数值规则.lean#L287) · [第 39 条 · 何时开始施行](条文补录001.lean#L973) |
| [吉林市物业管理条例](原文/吉林市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e) | 91 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L374) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [第 5 条 · 阶段义务](条文补录501.lean#L327) · [第 6 条 · 直接负责事项](条文补录801.lean#L341) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 10 条 · 适用语境与履行义务](条文补录14819.lean#L62) · [第 11 条 · 转引依据与办理记录](条文补录14204.lean#L26) · [第 12 条 · 及时办理](条文补录1201.lean#L260) · [第 13 条 · 阶段义务](条文补录501.lean#L340) · [第 14 条 · 日数余量](条文补录001.lean#L986) · [第 15 条 · 办理管理主体](条文补录2201.lean#L311) · [16](吉林市物业管理条例.lean#L11) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 18 条 · 责令事项及前提核对](条文补录13701.lean#L227) · [第 19 条 · 可选行为记录](条文补录9901.lean#L88) · [第 20 条 · 清单职责适用](条文补录2001.lean#L83) · [第 21 条 · 期限余量](数值规则.lean#L303) · [第 22 条 · 义务](行为规范001.lean#L441) · [第 23 条 · 义务](行为规范001.lean#L445) · [第 24 条 · 可选行为记录](条文补录9901.lean#L107) · [第 25 条 · 可选程序对象核对](条文补录14816.lean#L12) · [第 26 条 · 日数余量](条文补录001.lean#L1000) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 28 条 · 义务](行为规范001.lean#L449) · [29](吉林市物业管理条例.lean#L31) · [第 30 条 · 与字限定与同案行为核对](条文补录8101.lean#L116) · [第 31 条 · 逐项权利行使核对](条文补录7901.lean#L96) · [第 32 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L165) · [第 33 条 · 说明与告知内容核对](条文补录3001.lean#L64) · [第 34 条 · 批准或同意等前提](条文补录501.lean#L353) · [第 35 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 36 条 · 义务](行为规范001.lean#L453) · [第 37 条 · 条件义务](条文补录401.lean#L743) · [第 38 条 · 日数余量](条文补录001.lean#L1015) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 40 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 41 条 · 向字限定与同案行为核对](条文补录8101.lean#L131) · [第 42 条 · 日数余量](条文补录001.lean#L1038) · [第 43 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 44 条 · 日数余量](条文补录001.lean#L1056) · [第 45 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 46 条 · 义务和义务分句分别核对](条文补录14820.lean#L12) · [第 47 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 48 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 49 条 · 提前量](条文补录101.lean#L427) · [第 50 条 · 清单义务适用](条文补录2001.lean#L97) · [第 51 条 · 并列行为核对](条文补录2301.lean#L152) · [第 52 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [第 53 条 · 条件义务](条文补录401.lean#L756) · [第 54 条 · 条件义务](条文补录401.lean#L769) · [第 55 条 · 分句条件义务](条文补录601.lean#L352) · [第 56 条 · 会同办理](条文补录1201.lean#L273) · [第 57 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 58 条 · 同句分段核对义务与禁止](条文补录14811.lean#L48) · [第 59 条 · 义务](行为规范001.lean#L457) · [第 60 条 · 办理场合下的义务记录](条文补录12301.lean#L64) · [第 61 条 · 列举禁令的行为命中](条文补录12801.lean#L114) · [第 62 条 · 阶段禁止](条文补录501.lean#L366) · [第 63 条 · 禁止行为](条文补录001.lean#L1074) · [第 64 条 · 办理管理主体](条文补录2201.lean#L324) · [第 65 条 · 义务与禁止](条文补录601.lean#L365) · [第 66 条 · 办理管理主体](条文补录2201.lean#L337) · [第 67 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 68 条 · 前件和对应事项之事后办理](条文补录19501.lean#L170) · [第 69 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 70 条 · 与字限定与同案行为核对](条文补录8101.lean#L146) · [第 71 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L174) · [第 72 条 · 条件与规范方向核对](条文补录7001.lean#L161) · [第 73 条 · 并列行为核对](条文补录2301.lean#L166) · [第 74 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 75 条 · 并列两项任务](条文补录1101.lean#L91) · [第 76 条 · 牵头方与会同方的同案记录](条文补录12401.lean#L27) · [77](吉林市物业管理条例.lean#L64) · [第 78 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 79 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L192) · [第 80 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 81 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L216) · [第 82 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 83 条 · 条件许可行为](条文补录901.lean#L324) · [第 84 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 85 条 · 罚款上限](条文补录101.lean#L439) · [第 86 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [第 87 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 88 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L30) · [第 89 条 · 义务](行为规范001.lean#L461) · [第 90 条 · 明示承办与办理环节](条文补录6501.lean#L698) · [第 91 条 · 何时开始施行](条文补录14203.lean#L315) |
| [吉林市电梯安全管理条例](原文/吉林市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L390) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L356) · [第 6 条 · 并列行为核对](条文补录2301.lean#L180) · [第 7 条 · 鼓励事项](条文补录1501.lean#L124) · [第 8 条 · 加强工作](条文补录1701.lean#L116) · [第 9 条 · 条件义务](条文补录401.lean#L782) · [第 10 条 · 义务与禁止](条文补录601.lean#L378) · [第 11 条 · 并列行为核对](条文补录2301.lean#L194) · [12](吉林市电梯安全管理条例.lean#L15) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 14 条 · 分项义务](条文补录301.lean#L406) · [第 15 条 · 指定事件之后的办理记录](条文补录13601.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L468) · [第 17 条 · 分项禁止](条文补录301.lean#L431) · [第 18 条 · 分项义务](条文补录301.lean#L455) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L176) · [第 20 条 · 立即办理](条文补录1201.lean#L286) · [第 21 条 · 义务](行为规范001.lean#L472) · [第 22 条 · 列举情形之一](条文补录301.lean#L480) · [第 23 条 · 条件许可行为](条文补录901.lean#L337) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 25 条 · 并列行为核对](条文补录2301.lean#L208) · [第 26 条 · 义务](行为规范001.lean#L476) · [第 27 条 · 义务](行为规范001.lean#L480) · [第 28 条 · 义务](行为规范001.lean#L484) · [第 29 条 · 条件义务](条文补录401.lean#L795) · [第 30 条 · 并列行为核对](条文补录2301.lean#L222) · [第 31 条 · 义务](行为规范001.lean#L488) · [第 32 条 · 权利行使对象核对](条文补录2901.lean#L68) · [第 33 条 · 罚款区间](条文补录001.lean#L1092) · [第 34 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 35 条 · 何时开始施行](条文补录001.lean#L1112) |
| [吉林市科学技术协会条例](原文/吉林市科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [3](吉林市科学技术协会条例.lean#L11) · [4](吉林市科学技术协会条例.lean#L28) · [第 5 条 · 并列义务](条文补录401.lean#L808) · [第 6 条 · 参照依据与可比性记录](条文补录13501.lean#L26) · [第 7 条 · 可选组织及规划](条文补录3101.lean#L222) · [第 8 条 · 义务](行为规范001.lean#L140) · [第 9 条 · 组织职责核对](条文补录2801.lean#L130) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L208) · [11](吉林市科学技术协会条例.lean#L41) · [第 12 条 · 义务](行为规范001.lean#L144) · [第 13 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 14 条 · 可选行为及其限定核对](条文补录7601.lean#L188) · [第 15 条 · 对字限定与同案行为核对](条文补录8101.lean#L161) · [第 16 条 · 选项和义务分句分别核对](条文补录10301.lean#L92) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L714) · [第 23 条 · 何时开始施行](条文补录14203.lean#L329) |
| [吉林市科学技术进步条例](原文/吉林市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L499) · [第 3 条 · 并列义务](条文补录401.lean#L821) · [第 4 条 · 直接负责事项](条文补录801.lean#L371) · [第 5 条 · 鼓励事项](条文补录1501.lean#L152) · [第 6 条 · 并列行为核对](条文补录2301.lean#L236) · [第 7 条 · 并列两项任务](条文补录1101.lean#L104) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 9 条 · 层级履行核对](条文补录4701.lean#L118) · [第 10 条 · 鼓励职责核对](条文补录2801.lean#L143) · [第 11 条 · 鼓励支持职责核对](条文补录2801.lean#L156) · [第 12 条 · 支持事项](条文补录1501.lean#L166) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 14 条 · 许可条件与方式](条文补录2101.lean#L168) · [第 15 条 · 鼓励支持职责核对](条文补录2801.lean#L169) · [第 16 条 · 并列两项任务](条文补录1101.lean#L117) · [第 17 条 · 组织职责核对](条文补录2801.lean#L182) · [第 18 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 19 条 · 鼓励职责核对](条文补录2801.lean#L195) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 21 条 · 并列三项任务](条文补录1101.lean#L130) · [第 22 条 · 并列两项任务](条文补录1101.lean#L143) · [第 23 条 · 鼓励职责核对](条文补录2801.lean#L208) · [24](吉林市科学技术进步条例.lean#L11) · [第 25 条 · 并列两项任务](条文补录1101.lean#L156) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 27 条 · 并列三项任务](条文补录1101.lean#L169) · [第 28 条 · 主体许可行为](条文补录901.lean#L350) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 30 条 · 并列两项任务](条文补录1101.lean#L182) · [第 31 条 · 义务](行为规范001.lean#L151) · [第 32 条 · 比例下限](条文补录101.lean#L456) · [第 33 条 · 鼓励职责核对](条文补录2801.lean#L221) · [第 34 条 · 条件义务](条文补录401.lean#L834) · [第 35 条 · 加强工作](条文补录1701.lean#L129) · [第 36 条 · 健全或完善事项](条文补录1601.lean#L194) · [37](吉林市科学技术进步条例.lean#L36) · [第 38 条 · 主体许可行为](条文补录901.lean#L363) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 40 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [41](吉林市科学技术进步条例.lean#L61) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 43 条 · 数量下限](条文补录101.lean#L470) · [第 44 条 · 条件许可行为](条文补录901.lean#L376) · [第 45 条 · 条件许可行为](条文补录901.lean#L389) · [46](吉林市科学技术进步条例.lean#L80) · [第 47 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 48 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 49 条 · 层级履行核对](条文补录4701.lean#L133) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 51 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L730) · [第 53 条 · 何时开始施行](条文补录14203.lean#L346) |
| [吉林市绿化管理条例](原文/吉林市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 3 条 · 地域和事项](条文补录301.lean#L515) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 5 条 · 办理管理主体](条文补录2201.lean#L350) · [第 6 条 · 授权范围和办理记录](条文补录10901.lean#L80) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 9 条 · 义务](行为规范001.lean#L495) · [第 10 条 · 阶段禁止](条文补录501.lean#L379) · [第 11 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L210) · [第 12 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 13 条 · 组织实施主体](条文补录2201.lean#L363) · [第 14 条 · 义务](行为规范001.lean#L499) · [第 15 条 · 同句分段核对义务与禁止](条文补录13001.lean#L30) · [第 16 条 · 义务限定核对·依据或标准](条文补录10001.lean#L75) · [第 17 条 · 义务履行逐份记录核对](条文补录14817.lean#L66) · [18](吉林市绿化管理条例.lean#L11) · [第 19 条 · 直接负责事项](条文补录801.lean#L386) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 22 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 23 条 · 条件许可行为](条文补录901.lean#L402) · [24](吉林市绿化管理条例.lean#L27) · [第 25 条 · 禁止行为](条文补录001.lean#L1125) · [第 26 条 · 禁止](行为规范001.lean#L503) · [第 27 条 · 在字限定与同案行为核对](条文补录8101.lean#L176) · [第 28 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [30](吉林市绿化管理条例.lean#L44) · [第 31 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L228) · [第 32 条 · 完整前件与指定办理分支](条文补录13201.lean#L96) · [第 33 条 · 处分对象及认定核对](条文补录13701.lean#L245) · [第 34 条 · 条件许可行为](条文补录901.lean#L415) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L746) · [36](吉林市绿化管理条例.lean#L69) |
| [吉林市防洪条例](原文/吉林市防洪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7) | 24 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L531) · [第 3 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 4 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 5 条 · 转引依据与办理记录](条文补录14807.lean#L10) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 8 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L41) · [第 9 条 · 前件合读与禁止行为](条文补录15301.lean#L227) · [第 10 条 · 办理管理主体](条文补录2201.lean#L376) · [第 11 条 · 并列行为核对](条文补录2301.lean#L250) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L762) · [第 13 条 · 备案报送路径与载明机关](条文补录14805.lean#L10) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L778) · [第 15 条 · 未办手续禁止分支](条文补录3501.lean#L83) · [第 16 条 · 禁止](行为规范001.lean#L510) · [第 17 条 · 制定编制主体](条文补录2201.lean#L389) · [第 18 条 · 完整引文语境下的行使权利](条文补录17801.lean#L11) · [19](吉林市防洪条例.lean#L54) · [20](吉林市防洪条例.lean#L11) · [第 21 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 22 条 · 罚款区间](数值规则.lean#L321) · [第 23 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [24](吉林市防洪条例.lean#L64) |
| [吉林市餐厨垃圾管理条例](原文/吉林市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [3](吉林市餐厨垃圾管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L401) · [第 5 条 · 制定编制主体](条文补录2201.lean#L402) · [第 6 条 · 义务](行为规范001.lean#L517) · [第 7 条 · 及时办理](条文补录1201.lean#L312) · [第 8 条 · 将字限定与同案行为核对](条文补录8101.lean#L191) · [第 9 条 · 义务](行为规范001.lean#L521) · [第 10 条 · 分项义务](条文补录301.lean#L547) · [第 11 条 · 全部条件](条文补录001.lean#L1144) · [第 12 条 · 分项义务](条文补录301.lean#L567) · [第 13 条 · 全部条件](条文补录001.lean#L1163) · [第 14 条 · 分项义务](条文补录301.lean#L586) · [第 15 条 · 禁止](行为规范001.lean#L525) · [第 16 条 · 分项禁止](条文补录301.lean#L606) · [第 17 条 · 如实提供](条文补录1201.lean#L325) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 19 条 · 义务](行为规范001.lean#L529) · [第 20 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 22 条 · 义务](行为规范001.lean#L533) · [第 23 条 · 列举行为行政处分核对](条文补录3401.lean#L82) · [第 24 条 · 责令事项核对](条文补录2601.lean#L12) · [25](吉林市餐厨垃圾管理条例.lean#L29) · [26](吉林市餐厨垃圾管理条例.lean#L55) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [28](吉林市餐厨垃圾管理条例.lean#L93) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L794) · [第 30 条 · 何时开始施行](条文补录14203.lean#L360) |
| [吉林市高危体育经营活动管理条例](原文/吉林市高危体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 3 条 · 地域和事项](条文补录301.lean#L626) · [第 4 条 · 直接负责事项](条文补录801.lean#L416) · [第 5 条 · 全部条件](条文补录001.lean#L1182) · [第 6 条 · 期限余量](数值规则.lean#L338) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 8 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 10 条 · 分项义务](条文补录301.lean#L642) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 12 条 · 罚款区间](条文补录001.lean#L1200) · [13](吉林市高危体育经营活动管理条例.lean#L11) · [第 14 条 · 条件许可行为](条文补录901.lean#L428) · [第 15 条 · 履职行为行政处分核对](条文补录3401.lean#L96) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L810) · [第 17 条 · 何时开始施行](条文补录14203.lean#L374) |
| [吉林市城区供热管理条例](原文/吉林市城区供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 6 条 · 义务](行为规范001.lean#L215) · [第 7 条 · 义务](行为规范001.lean#L219) · [第 8 条 · 阶段义务](条文补录501.lean#L67) · [第 9 条 · 阶段义务](条文补录501.lean#L80) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 12 条 · 义务](行为规范001.lean#L223) · [第 13 条 · 分句条件义务](条文补录601.lean#L118) · [第 14 条 · 并列义务](条文补录401.lean#L171) · [第 15 条 · 分句条件义务](条文补录601.lean#L131) · [第 16 条 · 条件禁止](条文补录401.lean#L184) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 19 条 · 加强工作](条文补录1701.lean#L12) · [第 20 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 21 条 · 期限余量](数值规则.lean#L65) · [第 22 条 · 条件义务](条文补录401.lean#L197) · [第 23 条 · 义务](行为规范001.lean#L227) · [第 24 条 · 阶段禁止](条文补录501.lean#L93) · [第 25 条 · 分项义务](条文补录301.lean#L119) · [第 26 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L231) · [第 28 条 · 条件义务](条文补录401.lean#L210) · [第 29 条 · 办理管理主体](条文补录2201.lean#L142) · [第 30 条 · 日数余量](条文补录001.lean#L236) · [第 31 条 · 禁止](行为规范001.lean#L235) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 33 条 · 并列行为核对](条文补录2301.lean#L26) · [第 34 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 35 条 · 条件义务](条文补录401.lean#L223) · [第 36 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 37 条 · 任一情形](条文补录001.lean#L249) · [第 38 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 39 条 · 配合职责核对](条文补录2801.lean#L78) · [第 40 条 · 禁止行为](条文补录001.lean#L266) · [第 41 条 · 首项核对明列禁止](条文补录17501.lean#L33) · [第 42 条 · 义务](行为规范001.lean#L239) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 44 条 · 周期办理](条文补录1201.lean#L52) · [第 45 条 · 阶段义务](条文补录501.lean#L106) · [第 46 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 47 条 · 条件义务](条文补录401.lean#L236) · [第 48 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 50 条 · 制定文件](条文补录1601.lean#L38) · [第 51 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 52 条 · 及时办理](条文补录1201.lean#L65) · [第 53 条 · 组织活动](条文补录1701.lean#L25) · [第 54 条 · 罚款区间](条文补录001.lean#L286) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 56 条 · 任一情形](条文补录001.lean#L299) · [第 57 条 · 任一情形](条文补录001.lean#L319) · [第 58 条 · 罚款区间](条文补录001.lean#L334) · [第 59 条 · 罚款区间](条文补录001.lean#L352) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 61 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 64 条 · 何时开始施行](条文补录14203.lean#L138) |
| [吉林市城市客运出租汽车管理条例](原文/吉林市城市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 8 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 9 条 · 全部条件](条文补录001.lean#L389) · [第 10 条 · 全部条件](条文补录001.lean#L408) · [第 11 条 · 分项义务](条文补录301.lean#L144) · [第 12 条 · 日数余量](条文补录001.lean#L425) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 15 条 · 条件禁止](条文补录401.lean#L275) · [第 16 条 · 义务](行为规范001.lean#L261) · [第 17 条 · 义务](行为规范001.lean#L265) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 19 条 · 分项义务](条文补录301.lean#L164) · [第 20 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 21 条 · 任一情形](条文补录001.lean#L443) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 23 条 · 义务和禁令分句分别核对](条文补录10301.lean#L60) · [第 24 条 · 逐项履行和适用性核对](条文补录7901.lean#L44) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L156) · [第 26 条 · 批准或同意等前提](条文补录501.lean#L132) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 28 条 · 择一事由和适用性核对](条文补录7901.lean#L63) · [第 29 条 · 制定编制主体](条文补录2201.lean#L181) · [第 30 条 · 条件许可行为](条文补录901.lean#L194) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 32 条 · 期限余量](数值规则.lean#L99) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 34 条 · 追责前提及认定核对](条文补录14802.lean#L11) · [第 35 条 · 条件许可行为](条文补录901.lean#L207) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 38 条 · 何时开始施行](条文补录14203.lean#L166) |
| [吉林市工业遗产保护与利用条例](原文/吉林市工业遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L116) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 5 条 · 加强工作](条文补录1701.lean#L64) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L290) · [第 9 条 · 制定编制主体](条文补录2201.lean#L207) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 11 条 · 义务](行为规范001.lean#L294) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L298) · [第 14 条 · 工作日数余量](条文补录001.lean#L613) · [第 15 条 · 义务](行为规范001.lean#L302) · [第 16 条 · 公告发布主体](条文补录2201.lean#L220) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 18 条 · 层级权限核对](条文补录4701.lean#L58) · [第 19 条 · 工作日数余量](条文补录001.lean#L627) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 21 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 政策表述与事项](条文补录14815.lean#L13) · [第 27 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 28 条 · 禁止行为](条文补录001.lean#L640) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 30 条 · 罚款区间](条文补录001.lean#L658) · [31](施行日期.lean#L1) |
| [吉林市文明祭祀管理条例](原文/吉林市文明祭祀管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460) | 14 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 3 条 · 并列三项任务](条文补录1101.lean#L13) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 5 条 · 开展活动](条文补录1701.lean#L77) · [第 6 条 · 层级履行核对](条文补录4701.lean#L73) · [第 7 条 · 按项核对明列禁止](条文补录9301.lean#L97) · [第 8 条 · 条件义务](条文补录401.lean#L509) · [第 9 条 · 罚款区间](数值规则.lean#L161) · [第 10 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 11 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 12 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 13 条 · 可选行为及其限定核对](条文补录7601.lean#L92) · [第 14 条 · 何时开始施行](条文补录001.lean#L820) |
