# 嘉兴市地方性法规

[返回浙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 24 件**　共归档 24 件，其中 3 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 560 / 560 个可计条号，其中 539 条涉及具体规则，另有 21 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [嘉兴市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9)

索引公布日 2026-04-02，施行日 2026-04-02。

> 第二条　本条例所称住宅物业管理（以下简称物业管理），是指住宅物业业主选聘物业服务人，按照物业服务合同的约定，对建筑物及其附属设施的维修养护、环境卫生和相关秩序的管理维护。

[第 2 条 · 住宅物业管理定义 · 查看 Lean 形式化](嘉兴市住宅物业管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅物业管理定义。业主选聘物业服务人，并按物业服务合同维护建筑物及附属设施、环境卫生和相关秩序 -/
def qualifiesAsResidentialPropertyManagement
    (selectedByOwners pursuantToContract facilityMaintenance sanitation orderMaintenance : Bool) : Bool :=
  selectedByOwners && pursuantToContract && facilityMaintenance && sanitation && orderMaintenance

theorem propertyManagementRequiresContract :
    qualifiesAsResidentialPropertyManagement true false true true true = false := rfl
example : qualifiesAsResidentialPropertyManagement true true true true true = true := rfl
example : qualifiesAsResidentialPropertyManagement false true true true true = false := rfl
```

</details>

> 第二十七条　首套房屋交付之日起两年后尚未出售的规划用于停放汽车的车位、车库，业主提出租赁要求的，应当出租。分期开发的，以本期首套房屋交付之日起算。

[第 27 条 · 规划用于停放汽车的未售车位、车库出租 · 查看 Lean 形式化](嘉兴市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划用于停放汽车的未售车位、车库出租。按项目或本期首套房交付确定两年期限，期后未售且业主提出租赁要求时应当出租 -/
def mustLeaseCarParking (phased projectTwoYearsPassed phaseTwoYearsPassed
    plannedCarParking unsold requestedByOwner : Bool) : Bool :=
  (if phased then phaseTwoYearsPassed else projectTwoYearsPassed) &&
    plannedCarParking && unsold && requestedByOwner

theorem phasedParkingUsesPhaseDelivery (projectTwoYearsPassed phaseTwoYearsPassed : Bool) :
    mustLeaseCarParking true projectTwoYearsPassed phaseTwoYearsPassed true true true =
      phaseTwoYearsPassed := by
  cases phaseTwoYearsPassed <;> rfl

example : mustLeaseCarParking false true false true true true = true := by decide
example : mustLeaseCarParking true true false true true true = false := by decide
example : mustLeaseCarParking true true true true false true = false := by decide
```

</details>

> 第三十二条　全体业主共有的供水、供电、供气、供热、通信、有线电视等设施验收合格后，经业主共同决定可以移交给相关专业单位，相关专业单位应当接收，并承担维修、更新、养护责任。

[第 32 条 · 全体业主共有设施移交专业单位 · 查看 Lean 形式化](嘉兴市住宅物业管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全体业主共有设施移交专业单位。设施验收合格且经业主共同决定后可以移交，移交时专业单位应接收并承担维修、更新和养护责任 -/
def mayTransferCommonFacilities (allOwnersShare passedInspection jointlyDecided : Bool) : Bool :=
  allOwnersShare && passedInspection && jointlyDecided

def mustAcceptAndMaintainCommonFacilities (allOwnersShare passedInspection jointlyDecided
    submittedForTransfer : Bool) : Bool :=
  mayTransferCommonFacilities allOwnersShare passedInspection jointlyDecided &&
    submittedForTransfer

theorem acceptanceRequiresJointDecision (submittedForTransfer : Bool) :
    mustAcceptAndMaintainCommonFacilities true true false submittedForTransfer = false := by
  rfl

example : mustAcceptAndMaintainCommonFacilities true true true true = true := by decide
example : mustAcceptAndMaintainCommonFacilities true true true false = false := by decide
example : mustAcceptAndMaintainCommonFacilities true false true true = false := by decide
```

</details>

### [嘉兴市住房租赁管理若干规定](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc6b468b71ae)

索引公布日 2018-04-17，施行日 2018-08-01。

> 第六条　村规民约可以根据本地实际居住人口数量约定收取生活垃圾清运费。
> 生活垃圾清运费应当由业主交纳。住房租赁合同约定由承租人交纳生活垃圾清运费，业主负连带交纳责任的，从其约定。

[第 6 条 · 生活垃圾清运费的租赁合同约定 · 查看 Lean 形式化](嘉兴市住房租赁管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾清运费的租赁合同约定。清运费默认由业主交纳；合同约定承租人交纳且业主负连带交纳责任时，从其约定。 -/
inductive WasteFeePayer where
  | owner
  | tenantWithOwnerJointLiability
  deriving DecidableEq

def wasteFeePayer (tenantPaymentClause ownerJointLiabilityClause : Bool) : WasteFeePayer :=
  if tenantPaymentClause && ownerJointLiabilityClause then
    .tenantWithOwnerJointLiability
  else
    .owner

theorem wasteCollectionTenantClauseNeedsJointLiability (tenantPaymentClause : Bool) :
    wasteFeePayer tenantPaymentClause false = .owner := by
  cases tenantPaymentClause <;> rfl

example : wasteFeePayer true true = .tenantWithOwnerJointLiability := rfl
example : wasteFeePayer true false = .owner := rfl
```

</details>

> 第七条　实行物业服务的租赁住房，物业服务费应当由业主交纳。住房租赁合同约定由承租人交纳物业服务费，业主负连带交纳责任的，从其约定。

[第 7 条 · 实行物业服务的租赁住房 · 查看 Lean 形式化](嘉兴市住房租赁管理若干规定.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实行物业服务的租赁住房。在实行物业服务的租赁住房，业主原则上交纳物业服务费；合同约定由承租人交纳且业主负连带交纳责任时，从其约定。 -/
inductive PropertyFeePayer where
  | owner
  | tenantWithOwnerJointLiability
  deriving DecidableEq

def propertyFeePayer (hasPropertyService tenantPaymentClause ownerJointLiabilityClause : Bool) :
    Option PropertyFeePayer :=
  if hasPropertyService then
    if tenantPaymentClause && ownerJointLiabilityClause then
      some .tenantWithOwnerJointLiability
    else
      some .owner
  else
    none

theorem propertyServiceTenantPaymentRequiresService (hasPropertyService : Bool) :
    propertyFeePayer hasPropertyService true true = some .tenantWithOwnerJointLiability ↔
      hasPropertyService = true := by
  cases hasPropertyService <;> decide

example : propertyFeePayer true true true = some .tenantWithOwnerJointLiability := rfl
example : propertyFeePayer true true false = some .owner := rfl
example : propertyFeePayer false true true = none := rfl
```

</details>

### [嘉兴市儿童友好城市建设促进条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3)

索引公布日 2026-06-04，施行日 2026-06-15。

> 第九条　市、县（市、区）人民政府以及镇人民政府、街道办事处应当将儿童友好理念融入年度民生实事候选项目的征集、确定工作，建立儿童实事项目常态化征集机制和儿童实事项目储备库。

[第 9 条 · 所列机关的年度民生实事工作 · 查看 Lean 形式化](嘉兴市儿童友好城市建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列机关的年度民生实事工作。征集和确定两个环节都要融入儿童友好理念，并建立常态征集机制和项目储备库 -/
def meetsChildFriendlyProjectDuties
    (friendlySolicitation friendlySelection regularSolicitation projectReserve : Bool) : Bool :=
  friendlySolicitation && friendlySelection && regularSolicitation && projectReserve

theorem projectWorkRequiresReserve (solicitation selection regular : Bool) :
    meetsChildFriendlyProjectDuties solicitation selection regular false = false := by
  simp [meetsChildFriendlyProjectDuties]

example : meetsChildFriendlyProjectDuties true true true true = true := by decide

example : meetsChildFriendlyProjectDuties true false true true = false := by decide
```

</details>

> 第二十一条　实行儿童友好空间管理人制度。
> 儿童友好空间管理人按照下列规定确定：
> （一）政府投资建设的设施、场所，政府及其有关部门确定的单位为管理人；
> （二）社会力量投资建设的设施、场所，产权人或者由其确定的单位为管理人；
> （三）社会捐赠建设的设施、场所，受捐赠单位为管理人；
> （四）居民住宅区配套建设的设施、场所，业主为管理人，委托物业服务人的，物业服务人为管理人；
> （五）村集体出资建设的设施、场所，村民委员会为管理人。
> 按照前款规定不能确定管理人的，由县（市、区）人民政府负责妇女儿童工作的机构会同所在地的镇人民政府、街道办事处确定。

[第 21 条 · 第二款第四项的居民住宅区配套设施、场所 · 查看 Lean 形式化](嘉兴市儿童友好城市建设促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款第四项的居民住宅区配套设施、场所。由业主管理，委托物业服务人时由该物业服务人管理 -/
inductive ResidentialSpaceManager where
  | owner
  | propertyService (provider : Nat)
  deriving DecidableEq

def residentialSpaceManager (appointedProvider : Option Nat) : ResidentialSpaceManager :=
  match appointedProvider with
  | none => .owner
  | some provider => .propertyService provider

theorem residentialManagerFollowsAppointment (provider : Nat) :
    residentialSpaceManager (some provider) = .propertyService provider ∧
    residentialSpaceManager none = .owner := by
  exact ⟨rfl, rfl⟩

example : residentialSpaceManager (some 1) = .propertyService 1 := by decide

example : residentialSpaceManager (some 1) ≠ .owner := by decide
```

</details>

### [嘉兴市全民健身服务保障条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8)

索引公布日 2023-04-18，施行日 2023-05-01。

> 第十条　实行全民健身设施管理人制度。
> 全民健身设施管理人按照下列规定确定：
> （一）政府出资建设的，政府及其有关部门确定的单位为管理人；
> （二）社会力量投资的，产权人或者由其确定的单位为管理人；
> （三）社会捐赠的，受捐赠单位为管理人；
> （四）居民住宅区配套的，业主为管理人，委托物业服务人的，物业服务人为管理人；
> （五）村集体出资建设的，村民委员会为管理人。
> 按照前款规定不能确定管理人的，由体育主管部门会同所在地的镇人民政府、街道办事处确定。

[第 10 条 · 居民住宅区配套设施的管理人及兜底确定 · 查看 Lean 形式化](嘉兴市全民健身服务保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民住宅区配套设施的管理人及兜底确定。居民住宅区配套设施原则上由业主管理，委托物业服务人的由物业服务人管理。前款无法确定管理人的，由体育主管部门会同属地镇人民政府或街道办事处确定。 -/
inductive ResidentialFacilityManager where
  | owners
  | entrustedPropertyService
  | designatedWithLocalAuthority
  deriving DecidableEq

def residentialFacilityManager (determinableUnderListedRules entrustedPropertyService : Bool) :
    ResidentialFacilityManager :=
  if !determinableUnderListedRules then .designatedWithLocalAuthority
  else if entrustedPropertyService then .entrustedPropertyService
  else .owners

theorem entrusted_property_service_manages :
    residentialFacilityManager true true = .entrustedPropertyService := by rfl

example : residentialFacilityManager true false = .owners := by decide
example : residentialFacilityManager false false = .designatedWithLocalAuthority := by decide
example : residentialFacilityManager true false ≠ .entrustedPropertyService := by decide
```

</details>

> 第二十六条　违反本条例第十三条规定，学校未按照规定开放体育设施的，由教育主管部门责令限期改正；逾期不改正的，对负有责任的主管人员和其他直接责任人员依法给予处分。

[第 26 条 · 学校未按第十三条开放体育设施的处理 · 查看 Lean 形式化](嘉兴市全民健身服务保障条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校未按第十三条开放体育设施的处理。违反第十三条的，由教育主管部门责令限期改正。超过限期仍未改正的，对负有责任的主管人员和其他直接责任人员依法给予处分。 -/
def schoolOpeningCorrectionRequired (violatesArticle13 : Bool) : Bool := violatesArticle13

def schoolOpeningDisciplineRequired
    (violatesArticle13 deadlinePassed remainsUncorrected accountablePerson : Bool) : Bool :=
  violatesArticle13 && deadlinePassed && remainsUncorrected && accountablePerson

theorem no_discipline_without_uncorrected_deadline (responsible : Bool) :
    schoolOpeningDisciplineRequired true true false responsible = false ∧
    schoolOpeningDisciplineRequired true false true responsible = false := by
  simp [schoolOpeningDisciplineRequired]

example : schoolOpeningDisciplineRequired true true true true = true := by decide
example : schoolOpeningDisciplineRequired true true true false = false := by decide
```

</details>

### [嘉兴市公共文化服务均衡发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717)

索引公布日 2024-12-10，施行日 2025-01-01。

> 第十一条　市、县（市、区）人民政府应当完善公共图书馆、文化馆“中心馆-总分馆制”。中心馆统筹协调全市公共图书馆、文化馆运行管理，指导和支持总分馆业务建设，组织开展技能培训、创新实践、服务提升和绩效评价等工作。总馆承担辖区内分馆运行的统筹、协调、指导、援助等功能，分馆根据要求提供与总馆质量相当的服务。
> 市文化主管部门应当会同有关部门制定公共图书馆、文化馆“中心馆-总分馆制”建设标准和服务规范。

[第 11 条 · 第二款市文化主管部门制定标准和规范 · 查看 Lean 形式化](嘉兴市公共文化服务均衡发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款市文化主管部门制定标准和规范。市文化主管部门应当会同有关部门制定公共图书馆和文化馆中心馆-总分馆制的建设标准及服务规范 -/
structure FacilityRules where
  constructionStandards : Bool
  serviceNorms : Bool

def networkRulesComplete (jointlyPrepared : Bool)
    (libraries culturalCenters : FacilityRules) : Bool :=
  jointlyPrepared && libraries.constructionStandards && culturalCenters.constructionStandards &&
    (libraries.serviceNorms && culturalCenters.serviceNorms)

theorem bothFacilityServiceNormsRequired (jointlyPrepared : Bool)
    (libraries culturalCenters : FacilityRules)
    (complete : networkRulesComplete jointlyPrepared libraries culturalCenters = true) :
    libraries.serviceNorms = true ∧ culturalCenters.serviceNorms = true := by
  exact Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp complete).2

example : networkRulesComplete true ⟨true, true⟩ ⟨true, true⟩ = true := by decide
example : networkRulesComplete true ⟨true, true⟩ ⟨true, false⟩ = false := by decide
example : networkRulesComplete false ⟨true, true⟩ ⟨true, true⟩ = false := by decide
```

</details>

> 第十八条　加强公共文化品牌建设，传承和发扬红色文化、古镇文化、运河文化、名人文化等特色文化，促进公共文化服务高质量发展。

[第 18 条 · 公共文化品牌建设中的特色文化范围 · 查看 Lean 形式化](嘉兴市公共文化服务均衡发展促进条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共文化品牌建设中的特色文化范围。传承和发扬红色文化、古镇文化、运河文化、名人文化等特色文化；其他类型是否属于特色文化作为待核定事实 -/
inductive CulturalCategory where
  | revolutionary | ancientTown | canal | notablePeople
  | other (isDistinctive : Bool)

def coveredDistinctiveCulture : CulturalCategory → Bool
  | .revolutionary | .ancientTown | .canal | .notablePeople => true
  | .other isDistinctive => isDistinctive

theorem distinctiveCultureCoverage (category : CulturalCategory) :
    coveredDistinctiveCulture category = true ↔
      category = .revolutionary ∨ category = .ancientTown ∨ category = .canal ∨
        category = .notablePeople ∨ category = .other true := by
  cases category with
  | revolutionary | ancientTown | canal | notablePeople => simp [coveredDistinctiveCulture]
  | other isDistinctive => cases isDistinctive <;> simp [coveredDistinctiveCulture]

example : coveredDistinctiveCulture .canal = true := by decide
example : coveredDistinctiveCulture (.other true) = true := by decide
example : coveredDistinctiveCulture (.other false) = false := by decide
```

</details>

### [嘉兴市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc)

索引公布日 2021-10-13，施行日 2021-10-13。

> 第五条　重点管理区内实行犬只狂犬病免疫和养犬准养登记制度。未经狂犬病免疫和准养登记，任何单位和个人不得饲养犬只。
> 一般管理区内实行犬只狂犬病免疫制度。

[第 5 条 · 分区养犬行政条件 · 查看 Lean 形式化](嘉兴市养犬管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分区养犬行政条件。两类区域均实行免疫制度，重点管理区另要求准养登记，此处仅使用免疫状态 -/
inductive DogManagementZone where
  | key
  | general

def meetsDogKeepingRequirements (zone : DogManagementZone) (immunized registered : Bool) : Bool :=
  match zone with
  | .key => immunized && registered
  | .general => immunized

theorem keyZoneRequiresRegistration :
    meetsDogKeepingRequirements .key true false = false := rfl
example : meetsDogKeepingRequirements .key true true = true := rfl
example : meetsDogKeepingRequirements .key false true = false := rfl
example : meetsDogKeepingRequirements .general true false = true := rfl
example : meetsDogKeepingRequirements .general false true = false := rfl
```

</details>

> 第十一条　养犬准养登记有效期为一年。养犬人应当于养犬准养登记有效期届满三十日前，凭养犬准养登记证明和狂犬病免疫证明向养犬主管部门申请办理延续。
> 养犬准养登记证明、犬牌、犬只电子身份标识毁损或者灭失的，养犬人应当申请补发或者重新植入。

[第 11 条 · 准养登记延续申请的时点和证明 · 查看 Lean 形式化](嘉兴市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 准养登记延续申请的时点和证明。养犬人应于有效期届满三十日前，凭准养登记证明和狂犬病免疫证明向主管部门申请延续 -/
def renewalFiling (daysBeforeExpiry : Nat)
    (registrationProof immunityProof competentDepartment : Bool) : Bool :=
  decide (30 ≤ daysBeforeExpiry) && registrationProof && immunityProof && competentDepartment

theorem renewalFiling_iff (daysBeforeExpiry : Nat)
    (registrationProof immunityProof competentDepartment : Bool) :
    renewalFiling daysBeforeExpiry registrationProof immunityProof competentDepartment = true ↔
      30 ≤ daysBeforeExpiry ∧ registrationProof = true ∧ immunityProof = true ∧
        competentDepartment = true := by
  simp [renewalFiling, Bool.and_eq_true, and_assoc]

example : renewalFiling 30 true true true = true := by decide
example : renewalFiling 29 true true true = false := by decide
example : renewalFiling 30 true false true = false := by decide
```

</details>

> 第十七条　县（市、区）人民政府、嘉兴经济技术开发区（国际商务区）管委会、嘉兴港区管委会应当建立犬只收容、救助、领养制度，收容、救助弃养犬、走失犬、流浪犬和相关职能部门没收的犬只。
> 对收容、救助的犬只应当采取必要的免疫措施，登记造册，并采取必要措施控制收容犬只的数量。依法登记的走失犬只，应当通知养犬人在三个工作日内认领，养犬人无正当理由逾期不认领的，视为弃养。对弃养、没收或者依法发布认领公告后三个工作日内无人认领的犬只，经检疫合格的，可以由符合本条例第七条、第八条规定的个人和单位领养。

[第 17 条 · 收容救助犬只的领养条件 · 查看 Lean 形式化](嘉兴市养犬管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收容救助犬只的领养条件。弃养、没收或者依法发布认领公告后三个工作日内无人认领的犬只，经检疫合格，可以由符合第七条、第八条规定的个人和单位领养 -/
def adoptionRoute (abandoned confiscated unclaimedAfterLawfulNotice
    passedQuarantine qualifiedAdopter : Bool) : Bool :=
  (abandoned || confiscated || unclaimedAfterLawfulNotice) && passedQuarantine &&
    qualifiedAdopter

theorem adoptionRoute_iff (abandoned confiscated unclaimedAfterLawfulNotice
    passedQuarantine qualifiedAdopter : Bool) :
    adoptionRoute abandoned confiscated unclaimedAfterLawfulNotice passedQuarantine
        qualifiedAdopter = true ↔
      (abandoned = true ∨ confiscated = true ∨ unclaimedAfterLawfulNotice = true) ∧
        passedQuarantine = true ∧ qualifiedAdopter = true := by
  simp [adoptionRoute, Bool.and_eq_true, Bool.or_eq_true, and_assoc, or_assoc]

example : adoptionRoute false false true true true = true := by decide
example : adoptionRoute true false false false true = false := by decide
example : adoptionRoute false true false true false = false := by decide
```

</details>

### [嘉兴市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58)

索引公布日 2024-06-11，施行日 2024-06-11。

> 第二十九条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在常务委员会会议举行五日前，将地方性法规草案及有关材料发给常务委员会组成人员。

[第 29 条 · 常委会会议材料的发送时限 · 查看 Lean 形式化](嘉兴市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议材料的发送时限。议程内法规案在无特殊情形时须至少提前五日向常委会组成人员发送法规草案及有关材料 -/
def circulationTimingSatisfied (onAgenda exceptional : Bool) (daysBeforeMeeting : Nat) : Bool :=
  !onAgenda || exceptional || decide (5 ≤ daysBeforeMeeting)

theorem fourDaysFailsOrdinaryCirculation (daysBeforeMeeting : Nat) (h : daysBeforeMeeting ≤ 4) :
    circulationTimingSatisfied true false daysBeforeMeeting = false := by
  have short : ¬ 5 ≤ daysBeforeMeeting := by omega
  simp [circulationTimingSatisfied, short]

example : circulationTimingSatisfied true false 5 = true := by decide
example : circulationTimingSatisfied true false 4 = false := by decide
example : circulationTimingSatisfied true true 4 = true := by decide
```

</details>

> 第三十一条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致，或者遇有紧急情形的，经主任会议决定，可以经一次常务委员会会议审议后交付表决。
> 实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。

[第 31 条 · 一次常委会审议后交付表决 · 查看 Lean 形式化](嘉兴市制定地方性法规条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一次常委会审议后交付表决。针对调整事项单一或仅作部分修改且意见较一致的议案，或遇紧急情形，经主任会议决定可一次审议后交付表决 -/
def eligibleForSingleReview (singleSubject partialRevision broadAgreement urgent directorMeetingDecision : Bool) : Bool :=
  directorMeetingDecision && (((singleSubject || partialRevision) && broadAgreement) || urgent)

theorem urgencyWithDecisionAllowsSingleReview (singleSubject partialRevision broadAgreement : Bool) :
    eligibleForSingleReview singleSubject partialRevision broadAgreement true true = true := by
  simp [eligibleForSingleReview]

example : eligibleForSingleReview false true true false true = true := by decide
example : eligibleForSingleReview true false false false true = false := by decide
example : eligibleForSingleReview true false true true false = false := by decide
```

</details>

### [嘉兴市南湖保护条例](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1)

索引公布日 2024-06-11，施行日 2024-06-11。

> 第十八条　禁止在西南湖西侧沿岸水域（南至鸳鸯桥，北至梅湾桥）垂钓。
> 禁止在前款规定以外的西南湖水域使用抛竿垂钓。
> 前款所称抛竿是指由渔轮、钓线、铅坠、钓钩等钓组构成的用于捕获水生动物的钓具。

[第 18 条 · 西南湖水域的垂钓禁令 · 查看 Lean 形式化](嘉兴市南湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 西南湖水域的垂钓禁令。自鸳鸯桥至梅湾桥的西侧沿岸水域禁止垂钓，西南湖其余水域只触发本条使用抛竿垂钓的禁令。抛竿的认定采用本条第三款定义。 -/
inductive FishingWaters where
  | specifiedWestShore
  | otherSouthwestLake
  | outsideSouthwestLake

def fishingProhibited (waters : FishingWaters) (usesCastingRod : Bool) : Bool :=
  match waters with
  | .specifiedWestShore => true
  | .otherSouthwestLake => usesCastingRod
  | .outsideSouthwestLake => false

theorem castingRodFishingProhibitedAcrossSouthwestLake (waters : FishingWaters)
    (within : waters = .specifiedWestShore ∨ waters = .otherSouthwestLake) :
    fishingProhibited waters true = true := by
  rcases within with same | same <;> simp [same, fishingProhibited]

example : fishingProhibited .specifiedWestShore false = true := by decide
example : fishingProhibited .otherSouthwestLake false = false := by decide
example : fishingProhibited .otherSouthwestLake true = true := by decide
```

</details>

> 第二十一条　在南湖范围内进行下列活动，有关部门在依法审批前，应当征求南湖管理机构意见：
> （一）改变园林绿地、水资源、水环境、河湖岸线等自然状态的；
> （二）举办大型民俗文化活动的；
> （三）拍摄商业性影视作品的；
> （四）其他可能影响南湖保护的活动。

[第 21 条 · 南湖范围内活动的审批前征求意见 · 查看 Lean 形式化](嘉兴市南湖保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 南湖范围内活动的审批前征求意见。有关部门依法审批时，南湖范围内改变自然状态、举办大型民俗文化活动、拍摄商业性影视作品或进行其他可能影响南湖保护的活动，须先征求南湖管理机构意见。 -/
inductive NanhuActivity where
  | alterNaturalConditions
  | largeFolkCultureEvent
  | commercialFilming
  | other (mayAffectProtection : Bool)

def priorConsultationRequired (inNanhu lawfulApprovalApplies : Bool)
    (activity : NanhuActivity) : Bool :=
  inNanhu && lawfulApprovalApplies && (match activity with
    | .other mayAffectProtection => mayAffectProtection
    | _ => true)

theorem commercialFilmingRequiresConsultationBeforeApproval
    (inNanhu lawfulApprovalApplies : Bool) :
    priorConsultationRequired inNanhu lawfulApprovalApplies .commercialFilming = true ↔
      inNanhu = true ∧ lawfulApprovalApplies = true := by
  simp [priorConsultationRequired]

example : priorConsultationRequired true true (.other true) = true := by decide
example : priorConsultationRequired true true (.other false) = false := by decide
example : priorConsultationRequired false true .largeFolkCultureEvent = false := by decide
```

</details>

### [嘉兴市危险化学品安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804efda436040a)

索引公布日 2022-04-02，施行日 2022-05-01。

> 第一条　为了加强危险化学品的安全管理，防止和减少危险化学品事故，保障人民群众生命财产安全，保护环境，根据《中华人民共和国安全生产法》、国务院《危险化学品安全管理条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](嘉兴市危险化学品安全管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。将管理、事故防控、生命财产安全和环境保护作为并列目的 -/
def coversLegislativePurposes (management accidentPrevention publicSafety environmentalProtection : Bool) : Bool :=
  management && accidentPrevention && publicSafety && environmentalProtection
theorem purposeIncludesEnvironmentalProtection :
    coversLegislativePurposes true true true false = false := rfl
example : coversLegislativePurposes true true true true = true := rfl
example : coversLegislativePurposes false true true true = false := rfl
```

</details>

> 第二条　本市行政区域内危险化学品的生产、贮存、使用、经营、运输和废弃处置的安全管理，适用本条例。
> 危险化学品的具体范围，按照国务院应急管理部门会同有关部门确定、公布的目录执行。

[第 2 条 · 行政区域适用范围 · 查看 Lean 形式化](嘉兴市危险化学品安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政区域适用范围。本市区域内属于条例所列事项的管理，按国务院应急管理部门会同有关部门确定并公布的目录判断对象是否属于范围 -/
def ordinanceApplies (withinCity coveredManagementMatter inOfficialCatalog : Bool) : Bool :=
  withinCity && coveredManagementMatter && inOfficialCatalog

theorem localCoveredMatterFollowsCatalog (inOfficialCatalog : Bool) :
    ordinanceApplies true true inOfficialCatalog = true ↔ inOfficialCatalog = true := by
  simp [ordinanceApplies]

example : ordinanceApplies true true true = true := rfl
example : ordinanceApplies false true true = false := rfl
example : ordinanceApplies true true false = false := rfl
```

</details>

> 第三条　市、县（市、区）人民政府，嘉兴经济技术开发区（国际商务区）、嘉兴港区管委会应当加强对危险化学品安全管理工作的领导，协调解决重大问题，并将所需经费纳入财政预算。
> 镇人民政府、街道办事处应当按照职责，加强对本区域内危险化学品安全状况的监督检查，协助人民政府有关部门依法履行危险化学品安全监督管理职责。

[第 3 条 · 第一款所列机关的领导、协调和预算职责 · 查看 Lean 形式化](嘉兴市危险化学品安全管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所列机关的领导、协调和预算职责。市和县级人民政府及条例列明的两个管委会均有加强领导、协调解决重大问题和将所需经费纳入财政预算的职责 -/
inductive AdministrativeBody where
  | municipalGovernment | countyGovernment | developmentZoneCommittee | portZoneCommittee
  | townshipGovernment | subdistrictOffice
  deriving DecidableEq

def hasFirstParagraphDuties : AdministrativeBody → Bool
  | .municipalGovernment | .countyGovernment | .developmentZoneCommittee | .portZoneCommittee =>
    true
  | .townshipGovernment | .subdistrictOffice => false

def meetsFirstParagraphDuties (body : AdministrativeBody)
    (strengthensLeadership coordinatesMajorIssues budgetsFunds : Bool) : Bool :=
  !hasFirstParagraphDuties body ||
    (strengthensLeadership && coordinatesMajorIssues && budgetsFunds)

theorem budgetAuthorityMustDischargeAllThreeDuties (body : AdministrativeBody)
    (covered : hasFirstParagraphDuties body = true)
    (leadership coordination budget : Bool) :
    meetsFirstParagraphDuties body leadership coordination budget = true ↔
      leadership = true ∧ coordination = true ∧ budget = true := by
  simp [meetsFirstParagraphDuties, covered, and_assoc]

example : meetsFirstParagraphDuties .developmentZoneCommittee true true true = true := rfl
example : meetsFirstParagraphDuties .portZoneCommittee true true false = false := rfl
example : hasFirstParagraphDuties .townshipGovernment = false := rfl
```

</details>

> 第七条　市、县（市、区）人民政府应当统筹规划，合理布局用于危险化学品生产、贮存的化工园区（集聚区）。
> 鼓励工业园区划定区域，专门用于危险化学品使用单位装卸和贮存危险化学品。

[第 7 条 · 政府规划职责与园区鼓励事项 · 查看 Lean 形式化](嘉兴市危险化学品安全管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府规划职责与园区鼓励事项。市级及县级政府承担统筹规划和合理布局职责，工业园区划区属于鼓励事项 -/
inductive PlanningActor where
  | municipalGovernment
  | countyLevelGovernment
  | industrialPark
  | other
  deriving DecidableEq

inductive PlanningRule where
  | coordinatePlanningAndLayout
  | encourageDesignatedArea
  | noRule
  deriving DecidableEq

def planningRule : PlanningActor → PlanningRule
  | .municipalGovernment | .countyLevelGovernment => .coordinatePlanningAndLayout
  | .industrialPark => .encourageDesignatedArea
  | .other => .noRule

theorem industrialParkHasEncouragement :
    planningRule .industrialPark = .encourageDesignatedArea := rfl
example : planningRule .municipalGovernment = .coordinatePlanningAndLayout := rfl
example : planningRule .countyLevelGovernment = .coordinatePlanningAndLayout := rfl
example : planningRule .other ≠ .coordinatePlanningAndLayout := by decide
```

</details>

> 第八条　禁止在化工园区（集聚区）外新建、改建、扩建危险化学品生产、贮存项目，加油（气、氢）站、港口（铁路、航空）危险化学品建设项目、危险化学品输送管道和危险化学品使用单位的配套项目除外。

[第 8 条 · 项目区位禁止 · 查看 Lean 形式化](嘉兴市危险化学品安全管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目区位禁止。将原文适用的新建、改建或扩建项目及法定例外资格作为已判定的输入 -/
def projectLocationProhibited (coveredProject outsidePark statutoryException : Bool) : Bool :=
  coveredProject && outsidePark && !statutoryException
theorem coveredOutsideProjectProhibited :
    projectLocationProhibited true true false = true := rfl
example : projectLocationProhibited true false false = false := rfl
example : projectLocationProhibited true true true = false := rfl
example : projectLocationProhibited false true false = false := rfl
```

</details>

> 第十二条　贮存危险化学品的场所（包括专用仓库、专用场地、专用贮存室）设置应当符合国家规定，并经过安全评价。市应急管理部门根据法律、行政法规和有关国家标准、行业标准，会同有关部门制定专用场地和专用贮存室安全管理的具体规范，报市人民政府批准后公布实施。
> 贮存剧毒、易制爆危险化学品的场所，还应当符合法律、法规、规章以及有关公共安全行业标准的要求。

[第 12 条 · 场所行政要求与规范制定程序 · 查看 Lean 形式化](嘉兴市危险化学品安全管理条例.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场所行政要求与规范制定程序。以符合国家规定和通过安全评价为一般条件，特殊类别另须满足适用标准要求，专题规范由应急管理部门会同有关部门制定并经市政府批准后公布实施 -/
def storageAdministrativeRequirements
    (nationalCompliance assessment specialCategory additionalCompliance : Bool) : Bool :=
  nationalCompliance && assessment && (!specialCategory || additionalCompliance)

def municipalStandardsProcedure
    (draftedJointly municipalApprovalBeforePublication publishedForImplementation : Bool) : Bool :=
  draftedJointly && municipalApprovalBeforePublication && publishedForImplementation

theorem specialStorageRequiresAdditionalCompliance :
    storageAdministrativeRequirements true true true false = false := rfl
example : storageAdministrativeRequirements true true false false = true := rfl
example : storageAdministrativeRequirements true false false true = false := rfl
example : municipalStandardsProcedure true true true = true := rfl
example : municipalStandardsProcedure true false true = false := rfl
```

</details>

> 第十三条　从事危险化学品运输的，应当依法取得有关运输许可证，配备专职安全管理人员，并向市场监督管理部门办理登记手续。
> 禁止危险化学品运输车辆挂靠经营。

[第 13 条 · 运输经营行政条件 · 查看 Lean 形式化](嘉兴市危险化学品安全管理条例.lean#L146)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输经营行政条件。运输经营须具备依法取得的运输许可、专职安全管理人员和市场监督管理登记，并排除挂靠经营 -/
def transportAdministrativeRequirements
    (licensed fullTimeSafetyStaff marketRegistration affiliatedOperation : Bool) : Bool :=
  licensed && fullTimeSafetyStaff && marketRegistration && !affiliatedOperation

theorem affiliationFailsTransportRequirements :
    transportAdministrativeRequirements true true true true = false := rfl
example : transportAdministrativeRequirements true true true false = true := rfl
example : transportAdministrativeRequirements true false true false = false := rfl
example : transportAdministrativeRequirements true true false false = false := rfl
```

</details>

> 第二十条　本条例自2022年5月1日起施行。
> —
> 1
> —
> —
> 1
> —

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](嘉兴市危险化学品安全管理条例.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以年月日的八位整数比较施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachesCommencement (yyyymmdd : Nat) : Bool :=
  20220501 ≤ yyyymmdd
theorem commencementIncludesMayFirst : reachesCommencement 20220501 = true := by decide
example : reachesCommencement 20220430 = false := by decide
example : reachesCommencement 20220502 = true := by decide
```

</details>

### [嘉兴市城乡网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381)

索引公布日 2024-01-08，施行日 2024-04-01。

> 第六条　市网格化服务管理主管部门应当制定网格划分和调整的具体办法，可以根据工作需要在网格内设立微网格。
> 镇人民政府、街道办事处根据具体办法划分和调整网格、微网格。
> 其他部门、单位不得在村（社区）另行划分网格、微网格，法律、法规另有规定的除外。

[第 6 条 · 第三款的另行划分限制 · 查看 Lean 形式化](嘉兴市城乡网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的另行划分限制。其他部门、单位在村或社区另行划分网格、微网格原则上受禁，法律、法规另有规定的除外 -/
def separateDivisionProhibited
    (otherDepartmentOrUnit inVillageOrCommunity statutoryException : Bool) : Bool :=
  otherDepartmentOrUnit && inVillageOrCommunity && !statutoryException

theorem separateDivisionException (otherDepartmentOrUnit inVillageOrCommunity : Bool) :
    separateDivisionProhibited otherDepartmentOrUnit inVillageOrCommunity true = false := by
  simp [separateDivisionProhibited]

example : separateDivisionProhibited true true false = true := rfl
example : separateDivisionProhibited true false false = false := rfl
```

</details>

> 第七条　网格化服务管理人员一般由网格长、专职网格员、兼职网格员、网格指导员、微网格长等组成。
> 网格长负责并统筹协调网格内的服务管理工作。
> 专职网格员协助网格长做好信息收集、隐患排查、矛盾调解、走访服务、应急处置、平安宣传等工作。
> 兼职网格员协助网格长、专职网格员处理网格内日常事务。
> 网格指导员负责指导、督促、协调、参与网格化服务管理工作。
> 微网格长承担微网格内的相关任务。

[第 7 条 · 典型人员和职责 · 查看 Lean 形式化](嘉兴市城乡网格化服务管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 典型人员和职责。本条列举网格长、专兼职网格员、指导员、微网格长及相应职责。 -/
inductive GridRole where
  | chief | fullTimeMember | partTimeMember | advisor | microGridChief
  deriving DecidableEq

inductive GridDuty where
  | overseesAndCoordinates
  | assistsWithInformationRisksMediationVisitsEmergenciesAndOutreach
  | supportsChiefInRoutineMatters
  | supportsFullTimeMemberInRoutineMatters
  | guidesSupervisesCoordinatesAndParticipates
  | handlesMicroGridTasks
  deriving DecidableEq

def listedGridDuties : GridRole → List GridDuty
  | .chief => [.overseesAndCoordinates]
  | .fullTimeMember => [.assistsWithInformationRisksMediationVisitsEmergenciesAndOutreach]
  | .partTimeMember => [.supportsChiefInRoutineMatters, .supportsFullTimeMemberInRoutineMatters]
  | .advisor => [.guidesSupervisesCoordinatesAndParticipates]
  | .microGridChief => [.handlesMicroGridTasks]

theorem partTimeDuties (duty : GridDuty) :
    duty ∈ listedGridDuties .partTimeMember ↔
      duty = .supportsChiefInRoutineMatters ∨ duty = .supportsFullTimeMemberInRoutineMatters := by
  cases duty <;> decide

example : GridDuty.handlesMicroGridTasks ∈ listedGridDuties .microGridChief := by decide
example : GridDuty.overseesAndCoordinates ∉ listedGridDuties .fullTimeMember := by decide
```

</details>

> 第二十条　统一招聘的专职网格员纳入村（社区）工作者队伍管理，其薪酬参照村（社区）工作者合理确定。
> 对表现优秀、成绩突出的专职网格员，可以优先招录为村（社区）工作者；在招聘事业单位或者国有企业工作人员时，同等条件下可以优先考虑。

[第 20 条 · 第二款的两类招聘优先情形 · 查看 Lean 形式化](嘉兴市城乡网格化服务管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的两类招聘优先情形。两类优先均要求专职网格员表现优秀、成绩突出，事业单位和国有企业招聘还要求同等条件 -/
inductive GridRecruitmentRoute where
  | communityWorker
  | publicInstitution
  | stateOwnedEnterprise

def gridPriorityAvailable (route : GridRecruitmentRoute)
    (excellentPerformance outstandingResults equalConditions : Bool) : Bool :=
  excellentPerformance && outstandingResults &&
    (match route with
     | .communityWorker => true
     | .publicInstitution | .stateOwnedEnterprise => equalConditions)

theorem institutionalPriorityRequiresEqualConditions (performance results : Bool) :
    gridPriorityAvailable .publicInstitution performance results false = false ∧
      gridPriorityAvailable .stateOwnedEnterprise performance results false = false := by
  simp [gridPriorityAvailable]

example : gridPriorityAvailable .communityWorker true true false = true := rfl
example : gridPriorityAvailable .publicInstitution true true true = true := rfl
example : gridPriorityAvailable .stateOwnedEnterprise true false true = false := rfl
```

</details>

### [嘉兴市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16)

索引公布日 2022-12-05，施行日 2023-03-01。

> 第八条　实行永久性绿地保护制度。
> 具有重要自然生态功能的绿地和历史文化价值的园林等，应当确定为永久性绿地。
> 市、县（市、区）应当设立永久性绿地，永久性绿地由建设主管部门会同有关部门确定，报同级人民政府批准后公布。
> 永久性绿地应当严格保护，不得占用和改变，国家批准的重大工程建设以及法律、行政法规规定的情形除外。

[第 8 条 · 第四款 · 查看 Lean 形式化](嘉兴市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四款。永久性绿地不得占用、改变，国家批准的重大工程建设及法律、行政法规规定的情形除外。 -/
def Article8Exception
    (nationallyApprovedMajorProject statutoryCircumstance administrativeRegulationCircumstance :
      Prop) : Prop :=
  nationallyApprovedMajorProject ∨ statutoryCircumstance ∨ administrativeRegulationCircumstance

def Article8ProhibitsOccupationOrAlteration
    (permanentGreenSpace nationallyApprovedMajorProject statutoryCircumstance
      administrativeRegulationCircumstance : Prop) : Prop :=
  permanentGreenSpace ∧
    ¬ Article8Exception nationallyApprovedMajorProject statutoryCircumstance
      administrativeRegulationCircumstance

theorem permanentGreenSpace_protectedWithoutException
    {permanentGreenSpace majorProject statute regulation : Prop}
    (permanent : permanentGreenSpace)
    (noProject : ¬ majorProject) (noStatute : ¬ statute) (noRegulation : ¬ regulation) :
    Article8ProhibitsOccupationOrAlteration permanentGreenSpace majorProject statute regulation :=
  ⟨permanent, fun exception =>
    exception.elim noProject (fun legalBasis => legalBasis.elim noStatute noRegulation)⟩

example : Article8ProhibitsOccupationOrAlteration True False False False :=
  permanentGreenSpace_protectedWithoutException trivial id id id

example : ¬ Article8ProhibitsOccupationOrAlteration True False False True :=
  fun prohibition => prohibition.2 (Or.inr (Or.inr trivial))
```

</details>

> 第十条　禁止擅自迁移、砍伐树木。
> 有下列情形之一，修剪无法消除影响的，经建设主管部门同意，可以迁移树木；无迁移价值的，经建设主管部门同意，可以砍伐树木：
> （一）影响城市建设的；
> （二）威胁公共安全、居住安全的；
> （三）严重影响建筑物通风、采光的。
> 迁移树木应当在适宜树木生长的季节按照迁移技术规程进行。

[第 10 条 · 第二款 · 查看 Lean 形式化](嘉兴市城市绿化条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。有列举情形之一、修剪无法消除影响且建设主管部门同意的，可迁移树木，无迁移价值的可砍伐。 -/
def TreeInterventionGround
    (affectsConstruction threatensPublicOrResidentialSafety seriouslyAffectsVentilationOrDaylight :
      Prop) : Prop :=
  affectsConstruction ∨ threatensPublicOrResidentialSafety ∨ seriouslyAffectsVentilationOrDaylight

def Article10MayRelocate (listedGround pruningInsufficient authorityConsent : Prop) : Prop :=
  listedGround ∧ pruningInsufficient ∧ authorityConsent

def Article10MayFell
    (listedGround pruningInsufficient authorityConsent lacksRelocationValue : Prop) : Prop :=
  Article10MayRelocate listedGround pruningInsufficient authorityConsent ∧ lacksRelocationValue

theorem mayFell_iff_conditions (listedGround pruningInsufficient authorityConsent lacksRelocationValue :
    Prop) :
    Article10MayFell listedGround pruningInsufficient authorityConsent lacksRelocationValue ↔
      listedGround ∧ pruningInsufficient ∧ authorityConsent ∧ lacksRelocationValue := by
  constructor
  · rintro ⟨⟨ground, insufficient, consent⟩, noValue⟩
    exact ⟨ground, insufficient, consent, noValue⟩
  · rintro ⟨ground, insufficient, consent, noValue⟩
    exact ⟨⟨ground, insufficient, consent⟩, noValue⟩

example : Article10MayFell (TreeInterventionGround False True False) True True True :=
  ⟨⟨Or.inr (Or.inl trivial), trivial, trivial⟩, trivial⟩

example : ¬ Article10MayFell (TreeInterventionGround False True False) True True False :=
  fun permission => permission.2
```

</details>

### [嘉兴市大运河世界文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6)

索引公布日 2021-10-13，施行日 2021-10-13。

> 第三条　大运河遗产保护遵循"统一规划、分级负责、属地管理、合理利用"的原则，维护大运河遗产的真实性、完整性和延续性。

[第 3 条 · 保护原则及保护目标 · 查看 Lean 形式化](嘉兴市大运河世界文化遗产保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护原则及保护目标。保护遵循统一规划、分级负责、属地管理、合理利用，并维护真实性、完整性与延续性 -/
def meetsCanalProtectionPrinciples
    (unifiedPlanning tieredResponsibility territorialManagement reasonableUse : Bool) : Bool :=
  unifiedPlanning && tieredResponsibility && territorialManagement && reasonableUse

def meetsCanalProtectionArticle
    (observesPrinciples authenticity integrity continuity : Bool) : Bool :=
  observesPrinciples && authenticity && integrity && continuity

theorem canalProtectionRequiresContinuity :
    meetsCanalProtectionArticle (meetsCanalProtectionPrinciples true true true true) true true false = false := rfl
example : meetsCanalProtectionArticle (meetsCanalProtectionPrinciples true true true true) true true true = true := rfl
example : meetsCanalProtectionArticle (meetsCanalProtectionPrinciples true false true true) true true true = false := rfl
```

</details>

> 第十一条　市、县两级文物主管部门应当根据市大运河遗产保护规划设置大运河遗产标志牌以及大运河遗产区、缓冲区边界界桩，并建立大运河遗产所在地标识系统，向公众提供真实、完整的大运河遗产信息。

[第 11 条 · 文物主管部门依规划设置的设施和面向公众的信息 · 查看 Lean 形式化](嘉兴市大运河世界文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文物主管部门依规划设置的设施和面向公众的信息。设置标志牌、两类边界界桩，建立标识系统，并提供真实完整的信息 -/
def identificationRequirements (sign heritageBoundary bufferBoundary system truthful complete : Bool) : Bool :=
  sign && heritageBoundary && bufferBoundary && system && truthful && complete

theorem heritageMarkersIncludeBufferBoundary (a b c d e f : Bool)
    (h : identificationRequirements a b c d e f = true) : c = true := by
  cases c <;> simp [identificationRequirements] at h ⊢

example : identificationRequirements true true true true true true = true := by decide
example : identificationRequirements true true false true true true = false := by decide
```

</details>

> 第十二条　在大运河遗产区内，除大运河遗产保护和展示、景观维护、防洪排涝、清淤疏浚、水工设施维护、水文水质监测设施建设、航道和港口设施建设、跨河桥梁和隧道建设、游船码头和建筑物修缮等必要的建设工程外，不得进行其他工程建设或者爆破、钻探、挖掘、采石等作业。
> 在大运河遗产区内进行工程建设，应当符合市大运河遗产保护规划，避开大运河水工遗存相关古迹、遗址，并采取对大运河遗产影响最小的施工工艺。因特殊情况不能避开的，应当按照有关法律、法规的规定采取保护措施，实施原址保护。

[第 12 条 · 第二款遗产区内工程建设 · 查看 Lean 形式化](嘉兴市大运河世界文化遗产保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款遗产区内工程建设。符合规划并采用影响最小的施工工艺，且避开相关古迹、遗址，特殊情况不能避开时依法采取措施并原址保护 -/
def heritageConstructionRequirements (plan minimalImpact avoidsSite specialCase lawfulMeasures inPlace : Bool) : Bool :=
  plan && minimalImpact && (avoidsSite || (specialCase && lawfulMeasures && inPlace))

theorem unavoidableSiteNeedsInPlaceProtection (plan minimalImpact specialCase lawfulMeasures inPlace : Bool)
    (h : heritageConstructionRequirements plan minimalImpact false specialCase lawfulMeasures inPlace = true) :
    inPlace = true := by
  cases inPlace <;> simp [heritageConstructionRequirements] at h ⊢

example : heritageConstructionRequirements true true false true true true = true := by decide
example : heritageConstructionRequirements true true false true true false = false := by decide
```

</details>

### [嘉兴市居家养老服务条例](https://www.jxrenda.gov.cn/dflf/fgqw/202503/t20250306_3112086.shtml)

2023年12月28日市人大常委会通过，2024年3月29日省人大常委会批准。

> 第十一条　新建住宅小区的居家养老服务用房应当按照套内建筑面积不少于该项目总建筑面积的千分之二，且每百户不少于二十平方米的标准集中配套建设，并与住宅小区同步规划、同步建设、同步验收、同步交付。自然资源和规划部门应当在规划条件或者相关文件中明确居家养老服务用房的建设要求、建筑面积等内容。
> 已建成住宅小区的居家养老服务用房应当按照套内建筑面积不少于该项目总建筑面积的千分之二，且每百户不少于二十平方米的标准集中配置；未达到配置标准的，县（市、区）人民政府应当通过补建、购置、置换、租赁等方式，在本条例施行后三年内配置到位。
> 鼓励以社区为单元统筹若干个住宅小区的配套建设指标，就近就便集中配置居家养老服务用房，每处不少于二百平方米。
> 鼓励农村集体经济组织依法使用集体土地为本组织成员建设非营利性居家养老服务用房。

[第 11 条 · 第一款首句中的面积标准 · 查看 Lean 形式化](嘉兴市居家养老服务条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsArea (total hundreds inside : Nat) : Prop :=
  total * 2 ≤ inside * 1000 ∧ hundreds * 20 ≤ inside

theorem stricterThreshold (total hundreds inside : Nat) :
    meetsArea total hundreds inside ↔
    if hundreds * 10000 ≤ total then total * 2 ≤ inside * 1000
    else hundreds * 20 ≤ inside := by
  unfold meetsArea
  split <;> omega

example : meetsArea 30000 3 60 := by unfold meetsArea; omega
example : ¬ meetsArea 30001 3 60 := by unfold meetsArea; omega
example : ¬ meetsArea 20000 3 40 := by unfold meetsArea; omega
```

</details>

### [嘉兴市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855)

索引公布日 2019-10-09，施行日 2020-01-01。

> 第八条　鼓励无偿献血和自愿捐献造血干细胞、遗体、人体器官（组织）的行为。

[第 8 条 · 捐献鼓励范围 · 查看 Lean 形式化](嘉兴市文明行为促进条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献鼓励范围。鼓励无偿献血以及自愿捐献造血干细胞、遗体、人体器官或组织。 -/
inductive DonationKind where
  | blood | hematopoieticStemCells | body | humanOrganOrTissue | other
  deriving DecidableEq

def encouragesDonation (kind : DonationKind) (unpaid voluntary : Bool) : Bool :=
  match kind with
  | .blood => unpaid
  | .hematopoieticStemCells | .body | .humanOrganOrTissue => voluntary
  | .other => false

theorem organDonationEncouragementIff (unpaid voluntary : Bool) :
    encouragesDonation .humanOrganOrTissue unpaid voluntary = true ↔ voluntary = true := by
  rfl

example : encouragesDonation .blood true true = true := by decide
example : encouragesDonation .blood false true = false := by decide
example : encouragesDonation .body true false = false := by decide
```

</details>

> 第十条　禁止下列不文明行为：
> （一）从建筑物、车辆上向外抛撒垃圾以及其他废弃物；
> （二）行人通过路口或者横穿道路时浏览手持电子设备、嬉闹；
> （三）不按公共停车泊位标识方向停放或者越线停放机动车；
> （四）妨碍他人使用机动车公共充电桩；\
> （五）机动车进入绿道，残疾人机动轮椅车以外的非机动车进入步行绿道；
> （六）在医院、图书馆、博物馆、影剧院等需要保持安静的公共场所喧哗；
> （七）在法律、法规以及规章规定的禁止吸烟区域和市、县（市、区）人民政府划定的禁止吸烟区域吸烟；
> （八）在城市住宅小区公共区域堆放物品；
> （九）在城市绿地内攀爬树木。

[第 10 条 · 第五项的绿道车辆通行禁止 · 查看 Lean 形式化](嘉兴市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项的绿道车辆通行禁止。机动车进入绿道属于禁止行为，非机动车进入步行绿道时适用残疾人机动轮椅车例外 -/
inductive GreenwayVehicle where
  | motor
  | nonmotor (poweredWheelchairForDisabledPeople : Bool)

def greenwayEntryProhibited (vehicle : GreenwayVehicle) (pedestrianGreenway : Bool) : Bool :=
  match vehicle with
  | .motor => true
  | .nonmotor wheelchair => pedestrianGreenway && !wheelchair

theorem nonmotor_vehicle_pedestrian_greenway_exception (wheelchair : Bool) :
    greenwayEntryProhibited (.nonmotor wheelchair) true = true ↔ wheelchair = false := by
  cases wheelchair <;> decide

example : greenwayEntryProhibited (.nonmotor false) true = true := by decide

example : greenwayEntryProhibited (.nonmotor true) true = false := by decide
```

</details>

> 第十三条　市、县（市、区）人民政府及其有关工作部门应当科学规划、合理布局，建设完善下列设施：
> （一）公共交通工具、交通标志标线、电子监控等交通设施；
> （二）人行横道、过街天桥、地下通道、停车泊位等市政设施；
> （三）公共厕所、生活垃圾分类处置和污水收集处理等环卫设施；
> （四）盲道、缘石坡道等无障碍设施；
> （五）其他与文明行为促进工作有关的设施。
> 前款规定的设施，管理方应当加强日常检查，保证设施完好、整洁有序。

[第 13 条 · 第二款所列设施管理义务 · 查看 Lean 形式化](嘉兴市文明行为促进条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款所列设施管理义务。设施属于第一款所列范围时，管理方须加强日常检查，并保证设施完好、整洁有序 -/
def facilityManagementSatisfied
    (covered strengthenedInspection intact cleanAndOrderly : Bool) : Bool :=
  !covered || (strengthenedInspection && intact && cleanAndOrderly)

theorem inspection_does_not_cure_disrepair (cleanAndOrderly : Bool) :
    facilityManagementSatisfied true true false cleanAndOrderly = false := by
  rfl

example : facilityManagementSatisfied true true true true = true := by decide

example : facilityManagementSatisfied true false true true = false := by decide
```

</details>

### [嘉兴市智能网联车辆道路测试与应用促进条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83)

索引公布日 2026-04-02，施行日 2026-05-01。

> 第九条　智能网联车辆的道路测试与应用主体应当在经确认的安全性自我声明载明的项目、时段、路段或者区域进行道路测试、应用活动。

[第 9 条 · 经确认的安全性自我声明限定的活动范围 · 查看 Lean 形式化](嘉兴市智能网联车辆道路测试与应用促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经确认的安全性自我声明限定的活动范围。声明经确认，且项目、时段和所涉路段或区域分别符合声明载明范围 -/
def withinDeclaredScope (confirmed project time location : Bool) : Bool :=
  confirmed && project && time && location

theorem outOfTimeFailsDeclaredScope (confirmed project location : Bool) :
    withinDeclaredScope confirmed project false location = false := by
  simp [withinDeclaredScope]

example : withinDeclaredScope true true true true = true := by decide
example : withinDeclaredScope false true true true = false := by decide
```

</details>

> 第二十三条　智能网联车辆车载设备、路侧设备、监管平台等记录车辆运行状态和周边环境的客观信息，经公安机关交通管理部门调查核实无误后，可以作为认定交通违法行为和事故责任的依据。

[第 23 条 · 记录的客观信息作为认定依据 · 查看 Lean 形式化](嘉兴市智能网联车辆道路测试与应用促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 记录的客观信息作为认定依据。设备或平台等记录的客观运行与周边信息，经公安机关交通管理部门调查核实无误后具备本条所赋的依据资格 -/
def recordUsableAsBasis (objectiveRecord verifiedByTrafficAuthority : Bool) : Bool :=
  objectiveRecord && verifiedByTrafficAuthority

theorem basisRequiresTrafficAuthorityVerification (objectiveRecord : Bool) :
    recordUsableAsBasis objectiveRecord false = false := by
  simp [recordUsableAsBasis]

example : recordUsableAsBasis true true = true := by decide
example : recordUsableAsBasis true false = false := by decide
```

</details>

### [嘉兴市机动车停车场条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348)

索引公布日 2026-08-05，施行日 2026-09-01。

> 第六条　市、县（市）住房和城乡建设部门应当按需组织编制停车场专项规划，经同级自然资源和规划部门开展国土空间规划一致性审查后，报本级人民政府批准实施，其主要内容纳入国土空间详细规划。

[第 6 条 · 停车场专项规划编制、审批与纳入详细规划 · 查看 Lean 形式化](嘉兴市机动车停车场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车场专项规划编制、审批与纳入详细规划。住建部门按需组织编制，同级自然资源和规划部门开展一致性审查后报同级政府批准实施，主要内容纳入国土空间详细规划。以节点顺序和纳入状态表示已开展的规划流程。 -/
def article6PlanningStepsFollowed
    (reviewStep submissionStep : Nat) (approved mainContentInDetailedPlan : Bool) : Bool :=
  decide (reviewStep < submissionStep) && approved && mainContentInDetailedPlan

theorem article6_requires_review_before_submission
    (step : Nat) (approved included : Bool) :
    article6PlanningStepsFollowed step step approved included = false := by
  simp [article6PlanningStepsFollowed]

example : article6PlanningStepsFollowed 1 2 true true = true := by decide
example : article6PlanningStepsFollowed 2 1 true true = false := by decide
example : article6PlanningStepsFollowed 1 2 true false = false := by decide
```

</details>

> 第十三条　国家机关、事业单位、国有企业等专用停车场在具备安全条件、满足自身合理停车需求的前提下，应当向社会错时免费开放。
> 鼓励在国家法定节假日期间，公共停车场和道路停车泊位免收停车费。

[第 13 条 · 第一款，专用停车场错时免费开放 · 查看 Lean 形式化](嘉兴市机动车停车场条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，专用停车场错时免费开放。国家机关、事业单位、国有企业等专用停车场具备安全条件且满足自身合理停车需求时，应当向社会错时免费开放。 -/
def article13MustOpenFreeAtStaggeredTimes
    (coveredDedicatedParking safe ownReasonableParkingNeedsMet : Bool) : Bool :=
  coveredDedicatedParking && safe && ownReasonableParkingNeedsMet

theorem article13_requires_own_parking_needs_met (covered safe : Bool) :
    article13MustOpenFreeAtStaggeredTimes covered safe false = false := by
  simp [article13MustOpenFreeAtStaggeredTimes]

example : article13MustOpenFreeAtStaggeredTimes true true true = true := by decide
example : article13MustOpenFreeAtStaggeredTimes true false true = false := by decide
example : article13MustOpenFreeAtStaggeredTimes false true true = false := by decide
```

</details>

> 第十八条　本条例自2026年9月1日起施行。

[第 18 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [嘉兴市科创金融促进条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b)

索引公布日 2025-06-09，施行日 2025-07-01。

> 第七条　科创类引导基金应当在收益分配、损失分担等方面公平维护各方出资人利益，保护社会资本合法权益。
> 对于科创类引导基金，可以在基金组建方案中结合实际约定适度让利。

[第 7 条 · 科创类引导基金的出资人权益和组建方案的约定 · 查看 Lean 形式化](嘉兴市科创金融促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科创类引导基金的出资人权益和组建方案的约定。基金应公平维护各方出资人利益并保护社会资本合法权益；有适度让利约定时，将结合实际的约定纳入组建方案 -/
def guidedFundTermsCompliant (fairToContributors protectsSocialCapital
    providesConcession inFormationPlan suitableToCircumstances moderate : Bool) : Prop :=
  fairToContributors = true ∧ protectsSocialCapital = true ∧
    (providesConcession = true →
      inFormationPlan = true ∧ suitableToCircumstances = true ∧ moderate = true)

theorem concessionDoesNotCureUnfairTreatment :
    ¬ guidedFundTermsCompliant false true true true true true := by
  intro compliant
  have h := compliant.1
  cases h

example : guidedFundTermsCompliant true true false false false false := by
  unfold guidedFundTermsCompliant
  decide
example : guidedFundTermsCompliant true true true true true true := by
  unfold guidedFundTermsCompliant
  decide
example : ¬ guidedFundTermsCompliant true true true false true true := by
  unfold guidedFundTermsCompliant
  decide
```

</details>

> 第二十一条　单位或者个人以提供虚假证明材料或者其他不正当手段，骗取科创金融奖励、补偿、补贴等资金的，由有关部门依法追回；涉嫌犯罪的，依法移送司法机关处理。

[第 21 条 · 不正当手段骗取科创金融资金后的处理 · 查看 Lean 形式化](嘉兴市科创金融促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不正当手段骗取科创金融资金后的处理。以虚假证明材料或其他不正当手段骗取相关资金的，依法追回；同时涉嫌犯罪的，依法移送司法机关处理 -/
def sciTechFundsRecoveryRequired (obtainedFunds falseProof otherImproperMeans : Bool) :
    Prop :=
  obtainedFunds = true ∧ (falseProof = true ∨ otherImproperMeans = true)

def sciTechFundsReferralRequired (obtainedFunds falseProof otherImproperMeans
    suspectedCrime : Bool) : Prop :=
  sciTechFundsRecoveryRequired obtainedFunds falseProof otherImproperMeans ∧
    suspectedCrime = true

theorem falseProofWithSuspectedCrimeTriggersBoth (otherImproperMeans : Bool) :
    sciTechFundsRecoveryRequired true true otherImproperMeans ∧
      sciTechFundsReferralRequired true true otherImproperMeans true := by
  have recovery : sciTechFundsRecoveryRequired true true otherImproperMeans :=
    ⟨rfl, Or.inl rfl⟩
  exact ⟨recovery, ⟨recovery, rfl⟩⟩

example : sciTechFundsRecoveryRequired true false true := by
  unfold sciTechFundsRecoveryRequired
  decide
example : ¬ sciTechFundsReferralRequired true false true false := by
  unfold sciTechFundsReferralRequired sciTechFundsRecoveryRequired
  decide
example : ¬ sciTechFundsRecoveryRequired false true false := by
  unfold sciTechFundsRecoveryRequired
  decide
```

</details>

### [嘉兴市秸秆露天禁烧和综合利用条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c)

索引公布日 2016-04-11。

> 第十条　村民委员会应当根据本地的实际情况做好以下工作：
> （一）制定秸秆露天禁烧公约，并组织实施；
> （二）在本村范围内发现有秸秆露天焚烧的，应当予以劝阻，并及时报告；
> （三）引导农业经营主体综合利用秸秆。

[第 10 条 · 村委会对本村露天焚烧秸秆的处置 · 查看 Lean 形式化](嘉兴市秸秆露天禁烧和综合利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村委会对本村露天焚烧秸秆的处置。发现本村范围内露天焚烧秸秆时，应劝阻并及时报告 -/
def fulfillsBurningResponse (discoveredLocalBurning discouraged promptlyReported : Bool) : Bool :=
  !discoveredLocalBurning || (discouraged && promptlyReported)

theorem discouragementAloneInsufficient :
    fulfillsBurningResponse true true false = false := by decide

example : fulfillsBurningResponse true true true = true := by decide
example : fulfillsBurningResponse true false true = false := by decide
example : fulfillsBurningResponse false false false = true := by decide
```

</details>

> 第十五条　市、县（市、区）人民政府应当将下列秸秆综合利用的技术、设备、项目纳入政策优惠和资金补贴的扶持范围：
> （一）购置秸秆综合利用机械的；
> （二）设立秸秆收贮点的；
> （三）研发和推广应用秸秆综合利用技术的；
> （四）实施秸秆肥料化、能源化、原料化、饲料化、基料化利用项目的。
> 前款规定政府扶持的具体目录由市人民政府制定。

[第 15 条 · 应纳入政策优惠和资金补贴的扶持范围 · 查看 Lean 形式化](嘉兴市秸秆露天禁烧和综合利用条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应纳入政策优惠和资金补贴的扶持范围。购置综合利用机械、设立收贮点、研发推广应用技术或实施列明的综合利用项目，任一分支成立即属于应纳入扶持范围的类型 -/
def listedSupportCategory (machinery collectionSite technicalWork listedUseProject : Bool) : Bool :=
  machinery || collectionSite || technicalWork || listedUseProject

theorem collectionSiteIndependentlyQualifies (machinery technicalWork listedUseProject : Bool) :
    listedSupportCategory machinery true technicalWork listedUseProject = true := by
  cases machinery <;> rfl

example : listedSupportCategory false true false false = true := by decide
example : listedSupportCategory false false false false = false := by decide
```

</details>

### [嘉兴市综合查一次若干规定](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8980cf46ca)

索引公布日 2024-10-11，施行日 2025-01-01。

> 第十一条　综合查一次检查发现问题的，依照法定程序处理。对检查发现的涉及行业性、区域性严重违法行为或者重大危险隐患，由牵头部门及时通报同级相关部门和属地人民政府。

[第 11 条 · 第十一条第二句的牵头部门通报 · 查看 Lean 形式化](嘉兴市综合查一次若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条第二句的牵头部门通报。涉及行业性或区域性的严重违法行为，或者重大危险隐患，触发牵头部门及时通报同级相关部门和属地人民政府 -/
def jointInspectionNotificationDuty (industryWide regional severeViolation majorHazard : Bool)
    (timelyPeerDepartments timelyLocalGovernment : Prop) : Prop :=
  (((industryWide = true ∨ regional = true) ∧ severeViolation = true) ∨ majorHazard = true) →
    timelyPeerDepartments ∧ timelyLocalGovernment

theorem majorHazardRequiresBothNotifications
    {industryWide regional severeViolation : Bool} {peerDepartments localGovernment : Prop}
    (fulfilled : jointInspectionNotificationDuty industryWide regional severeViolation true
      peerDepartments localGovernment) :
    peerDepartments ∧ localGovernment :=
  fulfilled (Or.inr rfl)

example : jointInspectionNotificationDuty true false true false True True := by
  intro _
  exact ⟨True.intro, True.intro⟩

example : ¬ jointInspectionNotificationDuty false false false true True False := by
  intro fulfilled
  exact (majorHazardRequiresBothNotifications fulfilled).2
```

</details>

### [嘉兴市西塘古镇保护条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787)

索引公布日 2023-08-09，施行日 2023-10-01。

> 第二条　西塘古镇的规划、建设、管理和利用等活动，适用本条例。
> 本条例所称的西塘古镇，是指《嘉善县西塘中国历史文化名镇保护规划》确定的古镇核心保护范围和古镇建设控制地带组成的区域。
> 法律、法规对文物、非物质文化遗产和古树名木保护有特别规定的，依照其规定执行。

[第 2 条 · 前两款所列典型活动及范围 · 查看 Lean 形式化](嘉兴市西塘古镇保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前两款所列典型活动及范围。在保护规划确定的核心保护范围或建设控制地带内进行规划、建设、管理或利用活动时适用条例 -/
inductive ListedTownActivity where
  | planning | construction | management | use

def townActivityCovered (activity : ListedTownActivity) (inCore inControlZone : Bool) : Bool :=
  match activity with
  | .planning | .construction | .management | .use => inCore || inControlZone

theorem controlZoneActivityCovered (activity : ListedTownActivity) :
    townActivityCovered activity false true = true := by
  cases activity <;> rfl

example : townActivityCovered .construction true false = true := rfl
example : townActivityCovered .use false false = false := rfl
```

</details>

> 第二十条　本条例所称的传统风貌建筑，是指除文物、历史建筑以外，经嘉善县人民政府确定公布，空间格局、景观形态、建筑样式等具有一定保护价值和建成历史，能够反映西塘古镇历史风貌、文化内涵和地方特色的建筑物、构筑物。

[第 20 条 · 传统风貌建筑定义 · 查看 Lean 形式化](嘉兴市西塘古镇保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统风貌建筑定义。对建筑物或构筑物，结合文物和历史建筑排除项、县政府确定公布、保护价值、建成历史及风貌文化特色判断 -/
def traditionalCharacterBuilding (culturalRelic historicBuilding countyListed protectionValue
    constructionHistory reflectsTownCharacter : Bool) : Bool :=
  !culturalRelic && !historicBuilding && countyListed && protectionValue &&
  constructionHistory && reflectsTownCharacter

theorem historicBuildingExcluded (culturalRelic countyListed protectionValue constructionHistory
    reflectsTownCharacter : Bool) :
    traditionalCharacterBuilding culturalRelic true countyListed protectionValue
      constructionHistory reflectsTownCharacter = false := by
  simp [traditionalCharacterBuilding]

example : traditionalCharacterBuilding false false true true true true = true := rfl
example : traditionalCharacterBuilding false false false true true true = false := rfl
```

</details>

### [嘉兴市餐饮业油烟管理办法](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc)

索引公布日 2020-04-10，施行日 2020-07-01。

> 第二条　本市城市建成区和实行城市化管理的区域，餐饮业油烟污染防治及其相关监督管理，适用本办法。

[第 2 条 · 地域与事项适用范围 · 查看 Lean 形式化](嘉兴市餐饮业油烟管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与事项适用范围。本市内的城市建成区与实行城市化管理的区域均纳入地域范围；事项限于餐饮业油烟污染防治及相关监督管理 -/
def withinFumeRuleScope (withinMunicipality builtUp urbanManagement coveredMatter : Bool) : Bool :=
  withinMunicipality && (builtUp || urbanManagement) && coveredMatter

theorem fumeScopeEitherUrbanArea (builtUp urbanManagement : Bool) :
    withinFumeRuleScope true builtUp urbanManagement true = true ↔
      builtUp = true ∨ urbanManagement = true := by
  cases builtUp <;> cases urbanManagement <;> decide

example : withinFumeRuleScope true false true true = true := by decide
example : withinFumeRuleScope false true true true = false := by decide
```

</details>

> 第六条　市场监督管理部门在核准登记涉及第五条第一款规定的餐饮服务项目营业执照时，应当在营业执照经营范围后标注"（不产生油烟）"。实施相对集中行政许可的区域，由行使相对集中行政审批权的部门标注。

[第 6 条 · 营业执照经营范围后标注 · 查看 Lean 形式化](嘉兴市餐饮业油烟管理办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营业执照经营范围后标注。核准登记第五条第一款所指项目营业执照时，须在经营范围后标注“不产生油烟”；标注机关随区域是否实行相对集中行政许可确定 -/
inductive FumeNotationOffice where
  | marketSupervision
  | centralizedApproval
  deriving DecidableEq

def noFumeNotationOffice (approvingRegistration articleFiveProject centralizedRegion : Bool) :
    Option FumeNotationOffice :=
  if approvingRegistration && articleFiveProject then
    some (if centralizedRegion then .centralizedApproval else .marketSupervision)
  else none

theorem centralizedNotationRequiresRegistrationAndCoveredProject
    (approvingRegistration articleFiveProject : Bool) :
    noFumeNotationOffice approvingRegistration articleFiveProject true = some .centralizedApproval ↔
      approvingRegistration = true ∧ articleFiveProject = true := by
  cases approvingRegistration <;> cases articleFiveProject <;> decide

example : noFumeNotationOffice true true false = some .marketSupervision := by decide
example : noFumeNotationOffice true true true = some .centralizedApproval := by decide
example : noFumeNotationOffice true false true = none := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [嘉兴市住宅物业管理条例](原文/嘉兴市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](嘉兴市住宅物业管理条例.lean#L61) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L16) · [第 7 条 · 义务](行为规范001.lean#L20) · [第 8 条 · 日数余量](条文补录001.lean#L14) · [第 9 条 · 日数余量](条文补录001.lean#L28) · [第 10 条 · 日数余量](条文补录001.lean#L41) · [第 11 条 · 日数余量](条文补录001.lean#L55) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 期限余量](数值规则.lean#L11) · [第 14 条 · 日数余量](条文补录001.lean#L68) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 16 条 · 条件义务](条文补录401.lean#L15) · [第 17 条 · 数量下限](条文补录101.lean#L13) · [第 18 条 · 条件许可行为](条文补录901.lean#L12) · [第 19 条 · 任一情形](条文补录001.lean#L82) · [第 20 条 · 可选办理方式](条文补录3101.lean#L12) · [第 21 条 · 列举情形之一](条文补录301.lean#L14) · [第 22 条 · 条件义务](条文补录401.lean#L28) · [第 23 条 · 列举情形之一](条文补录301.lean#L36) · [第 24 条 · 条件义务](条文补录401.lean#L41) · [第 25 条 · 日数余量](条文补录001.lean#L99) · [第 26 条 · 逐年办理](条文补录1201.lean#L13) · [27](嘉兴市住宅物业管理条例.lean#L11) · [第 28 条 · 数量上限](条文补录101.lean#L26) · [第 29 条 · 义务](行为规范001.lean#L24) · [第 30 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 31 条 · 义务](行为规范001.lean#L28) · [32](嘉兴市住宅物业管理条例.lean#L30) · [第 33 条 · 责任转致核对](条文补录3301.lean#L12) · [第 34 条 · 罚款区间](条文补录001.lean#L114) · [第 35 条 · 罚款区间](条文补录001.lean#L127) · [第 36 条 · 罚款区间](条文补录001.lean#L140) · [第 37 条 · 罚款区间](条文补录001.lean#L154) · [第 38 条 · 罚款区间](条文补录001.lean#L167) · [第 39 条 · 罚款区间](条文补录001.lean#L180) · [第 40 条 · 罚款区间](条文补录001.lean#L193) · [第 41 条 · 罚款区间](条文补录001.lean#L206) · [第 42 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 43 条 · 何时开始施行](条文补录14201.lean#L14) |
| [嘉兴市住房租赁管理若干规定](原文/嘉兴市住房租赁管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc6b468b71ae) | 14 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L35) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 5 条 · 禁止](行为规范001.lean#L39) · [6](嘉兴市住房租赁管理若干规定.lean#L11) · [7](嘉兴市住房租赁管理若干规定.lean#L35) · [第 8 条 · 条件义务](条文补录401.lean#L54) · [第 9 条 · 工作日数余量](条文补录001.lean#L219) · [第 10 条 · 法律法规转致](条文补录1001.lean#L13) · [第 11 条 · 责令事项核对](条文补录2601.lean#L12) · [第 12 条 · 罚款区间](条文补录001.lean#L233) · [第 13 条 · 罚款区间](数值规则.lean#L24) · [第 14 条 · 何时开始施行](条文补录001.lean#L246) |
| [嘉兴市儿童友好城市建设促进条例](原文/嘉兴市儿童友好城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f3ba4db0936d3) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L56) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 6 条 · 并列四项任务](条文补录1101.lean#L13) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L12) · [9](嘉兴市儿童友好城市建设促进条例.lean#L11) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 11 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 13 条 · 推动职责核对](条文补录2801.lean#L13) · [第 14 条 · 并列两项任务](条文补录1101.lean#L39) · [第 15 条 · 加强工作](条文补录1701.lean#L12) · [第 16 条 · 并列三项任务](条文补录1101.lean#L52) · [第 17 条 · 层级履行核对](条文补录4701.lean#L13) · [第 18 条 · 并列两项任务](条文补录1101.lean#L65) · [第 19 条 · 并列两项任务](条文补录1101.lean#L78) · [第 20 条 · 并列三项任务](条文补录1101.lean#L91) · [21](嘉兴市儿童友好城市建设促进条例.lean#L28) · [第 22 条 · 分项义务](条文补录301.lean#L73) · [第 23 条 · 并列五项任务](条文补录1101.lean#L104) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L46) · [第 26 条 · 加强工作](条文补录1701.lean#L25) · [第 27 条 · 加强工作](条文补录1701.lean#L38) · [第 28 条 · 并列两项任务](条文补录1101.lean#L117) · [第 29 条 · 并列四项任务](条文补录1101.lean#L130) · [第 30 条 · 层级履行核对](条文补录4701.lean#L28) · [第 31 条 · 并列两项任务](条文补录1101.lean#L143) · [第 32 条 · 层级履行核对](条文补录4701.lean#L43) · [第 33 条 · 何时开始施行](条文补录001.lean#L259) |
| [嘉兴市全民健身服务保障条例](原文/嘉兴市全民健身服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L92) · [第 3 条 · 并列四项任务](条文补录1101.lean#L156) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 6 条 · 规定要求核对](条文补录1401.lean#L13) · [第 7 条 · 分项义务](条文补录301.lean#L109) · [第 8 条 · 分句条件义务](条文补录601.lean#L14) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [10](嘉兴市全民健身服务保障条例.lean#L11) · [第 11 条 · 分项义务](条文补录301.lean#L127) · [第 12 条 · 制定编制主体](条文补录2201.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L53) · [第 14 条 · 义务](行为规范001.lean#L57) · [第 15 条 · 义务](行为规范001.lean#L61) · [第 16 条 · 义务](行为规范001.lean#L65) · [第 17 条 · 并列两项任务](条文补录1101.lean#L169) · [第 18 条 · 统筹职责核对](条文补录2801.lean#L26) · [第 19 条 · 并列两项任务](条文补录1101.lean#L182) · [第 20 条 · 并列两项任务](条文补录1101.lean#L195) · [第 21 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 22 条 · 并列两项任务](条文补录1101.lean#L208) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 24 条 · 责任转致核对](条文补录3301.lean#L26) · [第 25 条 · 罚款区间](数值规则.lean#L37) · [26](嘉兴市全民健身服务保障条例.lean#L42) · [第 27 条 · 何时开始施行](条文补录001.lean#L272) |
| [嘉兴市公共文化服务均衡发展促进条例](原文/嘉兴市公共文化服务均衡发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019449be89040717) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L147) · [第 3 条 · 村居委员会职责](条文补录701.lean#L14) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 并列公开核对](条文补录2301.lean#L12) · [第 6 条 · 组织活动](条文补录1701.lean#L51) · [第 7 条 · 标准规范核对](条文补录1401.lean#L26) · [第 8 条 · 条件义务](条文补录401.lean#L67) · [第 9 条 · 加强工作](条文补录1701.lean#L64) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L27) · [11](嘉兴市公共文化服务均衡发展促进条例.lean#L11) · [第 12 条 · 分项义务](条文补录301.lean#L164) · [第 13 条 · 各级职责](条文补录701.lean#L27) · [第 14 条 · 并列两项任务](条文补录1101.lean#L221) · [第 15 条 · 义务](行为规范001.lean#L72) · [第 16 条 · 指导职责核对](条文补录2801.lean#L39) · [第 17 条 · 支持职责核对](条文补录2801.lean#L52) · [18](嘉兴市公共文化服务均衡发展促进条例.lean#L36) · [第 19 条 · 并列两项任务](条文补录1101.lean#L234) · [第 20 条 · 鼓励事项](条文补录1501.lean#L12) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 22 条 · 义务](行为规范001.lean#L76) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 25 条 · 何时开始施行](条文补录001.lean#L285) |
| [嘉兴市养犬管理条例](原文/嘉兴市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 4 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [5](嘉兴市养犬管理条例.lean#L65) · [第 6 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L83) · [第 8 条 · 分项义务](条文补录301.lean#L184) · [第 9 条 · 日数余量](条文补录001.lean#L298) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L27) · [11](嘉兴市养犬管理条例.lean#L11) · [第 12 条 · 期限余量](数值规则.lean#L52) · [第 13 条 · 条件义务](条文补录401.lean#L80) · [第 14 条 · 分项义务](条文补录301.lean#L207) · [第 15 条 · 分项义务](条文补录301.lean#L226) · [第 16 条 · 条件义务](条文补录401.lean#L93) · [17](嘉兴市养犬管理条例.lean#L32) · [第 18 条 · 责任转致核对](条文补录3301.lean#L40) · [第 19 条 · 罚款区间](条文补录001.lean#L312) · [第 20 条 · 罚款区间](条文补录001.lean#L325) · [第 21 条 · 罚款区间](条文补录001.lean#L338) · [第 22 条 · 罚款区间](条文补录001.lean#L351) · [第 23 条 · 罚款上限](条文补录101.lean#L37) · [第 24 条 · 罚款区间](条文补录001.lean#L365) · [第 25 条 · 责令事项核对](条文补录2601.lean#L26) · [第 26 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 28 条 · 何时开始施行](条文补录14201.lean#L28) |
| [嘉兴市制定地方性法规条例](原文/嘉兴市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L90) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L106) · [第 8 条 · 条件义务](条文补录401.lean#L119) · [第 9 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 12 条 · 条件义务](条文补录401.lean#L132) · [第 13 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 14 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 派员职责核对](条文补录2801.lean#L78) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 18 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 19 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 20 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 22 条 · 过半数](条文补录101.lean#L51) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 25 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 26 条 · 条件许可行为](条文补录901.lean#L25) · [第 27 条 · 条件义务](条文补录401.lean#L145) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [29](嘉兴市制定地方性法规条例.lean#L11) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [31](嘉兴市制定地方性法规条例.lean#L28) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 33 条 · 派员职责核对](条文补录2801.lean#L91) · [第 34 条 · 邀请职责核对](条文补录2801.lean#L104) · [第 35 条 · 数量下限](条文补录101.lean#L64) · [第 36 条 · 报告报送要求](条文补录2401.lean#L11) · [第 37 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 38 条 · 条件义务](条文补录401.lean#L158) · [第 39 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 40 条 · 过半数](条文补录101.lean#L77) · [第 41 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 42 条 · 可选决策程序](条文补录3101.lean#L68) · [第 43 条 · 可选办理方式](条文补录3101.lean#L82) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 45 条 · 报告报送要求](条文补录2401.lean#L24) · [第 46 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 49 条 · 期限余量](数值规则.lean#L66) · [第 50 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 51 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 52 条 · 指定主体共同办理的核对](条文补录13901.lean#L27) · [第 53 条 · 清单义务适用](条文补录2001.lean#L27) · [第 54 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 55 条 · 条件义务](条文补录401.lean#L171) · [第 56 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 57 条 · 主体许可行为](条文补录901.lean#L38) · [第 58 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 59 条 · 义务](行为规范001.lean#L94) · [第 60 条 · 可选决策程序](条文补录3101.lean#L96) · [第 61 条 · 过半数](条文补录101.lean#L92) · [第 62 条 · 何时开始施行](条文补录14201.lean#L42) |
| [嘉兴市南湖保护条例](原文/嘉兴市南湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 4 条 · 协同职责核对](条文补录2801.lean#L117) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 7 条 · 义务](行为规范001.lean#L101) · [第 8 条 · 分项义务](条文补录301.lean#L249) · [第 9 条 · 规划方案核对](条文补录1401.lean#L39) · [第 10 条 · 义务](行为规范001.lean#L105) · [第 11 条 · 义务](行为规范001.lean#L109) · [第 12 条 · 义务](行为规范001.lean#L113) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 14 条 · 义务](行为规范001.lean#L117) · [第 15 条 · 义务](行为规范001.lean#L121) · [第 16 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L26) · [18](嘉兴市南湖保护条例.lean#L11) · [第 19 条 · 直接禁止行为](条文补录14802.lean#L13) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [21](嘉兴市南湖保护条例.lean#L38) · [第 22 条 · 义务](行为规范001.lean#L125) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 24 条 · 责任转致核对](条文补录3301.lean#L54) · [第 25 条 · 罚款区间](数值规则.lean#L79) · [第 26 条 · 罚款上限](条文补录101.lean#L110) · [第 27 条 · 罚款区间](条文补录001.lean#L382) · [第 28 条 · 罚款区间](条文补录001.lean#L396) · [第 29 条 · 罚款区间](条文补录001.lean#L409) · [第 30 条 · 罚款区间](条文补录001.lean#L423) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 32 条 · 何时开始施行](条文补录14201.lean#L59) |
| [嘉兴市危险化学品安全管理条例](原文/嘉兴市危险化学品安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804efda436040a) | 20 | [1](嘉兴市危险化学品安全管理条例.lean#L70) · [2](嘉兴市危险化学品安全管理条例.lean#L11) · [3](嘉兴市危险化学品安全管理条例.lean#L28) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 并列义务](条文补录401.lean#L184) · [第 6 条 · 义务](行为规范001.lean#L132) · [7](嘉兴市危险化学品安全管理条例.lean#L82) · [8](嘉兴市危险化学品安全管理条例.lean#L112) · [第 9 条 · 周期办理](条文补录1201.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L136) · [第 11 条 · 义务](行为规范001.lean#L140) · [12](嘉兴市危险化学品安全管理条例.lean#L125) · [13](嘉兴市危险化学品安全管理条例.lean#L146) · [第 14 条 · 分项义务](条文补录301.lean#L272) · [第 15 条 · 义务](行为规范001.lean#L144) · [第 16 条 · 责任转致核对](条文补录3301.lean#L68) · [第 17 条 · 罚款区间](条文补录001.lean#L436) · [第 18 条 · 罚款区间](条文补录001.lean#L449) · [第 19 条 · 罚款区间](数值规则.lean#L92) · [20](嘉兴市危险化学品安全管理条例.lean#L162) |
| [嘉兴市城乡网格化服务管理条例](原文/嘉兴市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L292) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 5 条 · 鼓励事项](条文补录1501.lean#L54) · [6](嘉兴市城乡网格化服务管理条例.lean#L11) · [7](嘉兴市城乡网格化服务管理条例.lean#L66) · [第 8 条 · 义务](行为规范001.lean#L151) · [第 9 条 · 条件许可行为](条文补录901.lean#L51) · [第 10 条 · 义务](行为规范001.lean#L155) · [第 11 条 · 义务与禁止](条文补录601.lean#L40) · [第 12 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 13 条 · 禁止行为](条文补录001.lean#L462) · [第 14 条 · 分句条件义务](条文补录601.lean#L53) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 16 条 · 义务](行为规范001.lean#L159) · [第 17 条 · 义务](行为规范001.lean#L163) · [第 18 条 · 为字限定与同案行为核对](条文补录8101.lean#L26) · [第 19 条 · 会同办理事项与权限核对](条文补录9801.lean#L12) · [20](嘉兴市城乡网格化服务管理条例.lean#L29) · [第 21 条 · 义务](行为规范001.lean#L167) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 23 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 24 条 · 同版引条前件](条文补录10201.lean#L12) · [第 25 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 26 条 · 何时开始施行](条文补录001.lean#L480) |
| [嘉兴市城市绿化条例](原文/嘉兴市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 会同办理](条文补录1201.lean#L39) · [第 5 条 · 义务](行为规范001.lean#L174) · [第 6 条 · 日数余量](条文补录001.lean#L493) · [第 7 条 · 义务](行为规范001.lean#L178) · [8](嘉兴市城市绿化条例.lean#L11) · [第 9 条 · 规定要求核对](条文补录1401.lean#L52) · [10](嘉兴市城市绿化条例.lean#L45) · [第 11 条 · 数量上限](条文补录101.lean#L121) · [第 12 条 · 禁止行为](条文补录001.lean#L507) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 14 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 15 条 · 会同分工核对](条文补录4401.lean#L12) · [第 16 条 · 并列三项任务](条文补录1101.lean#L247) · [第 17 条 · 责任转致核对](条文补录3301.lean#L96) · [第 18 条 · 罚款区间](数值规则.lean#L105) · [第 19 条 · 罚款区间](条文补录001.lean#L525) · [第 20 条 · 罚款区间](条文补录001.lean#L539) · [第 21 条 · 何时开始施行](条文补录001.lean#L552) |
| [嘉兴市大运河世界文化遗产保护条例](原文/嘉兴市大运河世界文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L310) · [3](嘉兴市大运河世界文化遗产保护条例.lean#L53) · [第 4 条 · 义务](行为规范001.lean#L185) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 7 条 · 层级履行核对](条文补录4701.lean#L58) · [第 8 条 · 义务](行为规范001.lean#L189) · [第 9 条 · 规划方案核对](条文补录1401.lean#L65) · [第 10 条 · 清单义务适用](条文补录2001.lean#L41) · [11](嘉兴市大运河世界文化遗产保护条例.lean#L11) · [12](嘉兴市大运河世界文化遗产保护条例.lean#L26) · [第 13 条 · 协调关系核对](条文补录2701.lean#L25) · [第 14 条 · 层级履行核对](条文补录4701.lean#L73) · [第 15 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 16 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 17 条 · 法律法规转致](条文补录1001.lean#L26) · [第 18 条 · 罚款区间](数值规则.lean#L118) · [第 19 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 20 条 · 组织实施主体](条文补录2201.lean#L25) · [第 21 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 22 条 · 何时开始施行](条文补录14201.lean#L73) |
| [嘉兴市居家养老服务条例](原文/嘉兴市居家养老服务条例.md) | [法源](https://www.jxrenda.gov.cn/dflf/fgqw/202503/t20250306_3112086.shtml) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L32) · [第 2 条 · 地域和事项](条文补录48101.lean#L60) · [第 3 条 · 依明示要求办理](条文补录48101.lean#L88) · [第 4 条 · 分项义务](条文补录48101.lean#L127) · [第 5 条 · 指定主体实际经办的核对](条文补录48101.lean#L177) · [第 6 条 · 分项义务](条文补录48101.lean#L148) · [第 7 条 · 按项核对列明工作](条文补录48101.lean#L205) · [第 8 条 · 列明手段与对应事项核对](条文补录48101.lean#L232) · [第 9 条 · 编制文件](条文补录48101.lean#L258) · [第 10 条 · 依明示要求办理](条文补录48101.lean#L101) · [11](嘉兴市居家养老服务条例.lean#L14) · [第 12 条 · 工作日数余量](条文补录48101.lean#L283) · [第 13 条 · 政策表述与事项](条文补录48101.lean#L309) · [第 14 条 · 主语或事项与履行记录](条文补录48101.lean#L348) · [第 15 条 · 支持事项](条文补录48101.lean#L377) · [第 16 条 · 首项核对列明范围](条文补录48101.lean#L430) · [第 17 条 · 建立或设立事项](条文补录48101.lean#L462) · [第 18 条 · 会同办理](条文补录48101.lean#L487) · [第 19 条 · 支持事项](条文补录48101.lean#L391) · [第 20 条 · 支持事项](条文补录48101.lean#L405) · [第 21 条 · 政策表述与事项](条文补录48101.lean#L323) · [第 22 条 · 明示主体的整句履行义务](条文补录48101.lean#L510) · [第 23 条 · 鼓励事项](条文补录48101.lean#L538) · [第 24 条 · 行动合法性核对](条文补录48101.lean#L592) · [第 25 条 · 比例下限](条文补录48101.lean#L617) · [第 26 条 · 鼓励事项](条文补录48101.lean#L552) · [第 27 条 · 鼓励事项](条文补录48101.lean#L566) · [第 28 条 · 同案两步履行核对](条文补录48101.lean#L640) · [第 29 条 · 条件义务](条文补录48101.lean#L669) · [第 30 条 · 义务与禁止](条文补录48101.lean#L695) · [第 31 条 · 同句分段核对义务与义务](条文补录48101.lean#L719) · [第 32 条 · 并列两项任务](条文补录48101.lean#L749) · [第 33 条 · 责任转致核对](条文补录48101.lean#L773) · [第 34 条 · 罚款区间](条文补录48101.lean#L799) · [第 35 条 · 倍数罚款](条文补录48101.lean#L837) · [第 36 条 · 罚款区间](条文补录48101.lean#L812) · [第 37 条 · 何时开始施行](条文补录48101.lean#L863) |
| [嘉兴市文明行为促进条例](原文/嘉兴市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e910bc80b6855) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L329) · [第 3 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 5 条 · 鼓励事项](条文补录1501.lean#L68) · [第 6 条 · 义务](行为规范001.lean#L196) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [8](嘉兴市文明行为促进条例.lean#L75) · [第 9 条 · 鼓励事项](条文补录1501.lean#L82) · [10](嘉兴市文明行为促进条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L200) · [第 12 条 · 提前量](条文补录101.lean#L134) · [13](嘉兴市文明行为促进条例.lean#L42) · [第 14 条 · 并列三项任务](条文补录1101.lean#L260) · [第 15 条 · 层级履行核对](条文补录4701.lean#L88) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 17 条 · 主体许可行为](条文补录901.lean#L64) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 19 条 · 义务](行为规范001.lean#L204) · [第 20 条 · 责任转致核对](条文补录3301.lean#L124) · [第 21 条 · 罚款区间](条文补录001.lean#L565) · [第 22 条 · 罚款区间](条文补录001.lean#L583) · [第 23 条 · 罚款区间](数值规则.lean#L131) · [第 24 条 · 制定编制主体](条文补录2201.lean#L38) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 26 条 · 何时开始施行](条文补录001.lean#L602) |
| [嘉兴市智能网联车辆道路测试与应用促进条例](原文/嘉兴市智能网联车辆道路测试与应用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 义务](行为规范001.lean#L211) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L215) · [第 7 条 · 社会公开](条文补录1201.lean#L52) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L65) · [9](嘉兴市智能网联车辆道路测试与应用促进条例.lean#L11) · [第 10 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 13 条 · 义务](行为规范001.lean#L219) · [第 14 条 · 支持事项](条文补录1501.lean#L96) · [第 15 条 · 义务](行为规范001.lean#L223) · [第 16 条 · 义务](行为规范001.lean#L227) · [第 17 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 18 条 · 义务](行为规范001.lean#L231) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 20 条 · 立即办理](条文补录1201.lean#L78) · [第 21 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 22 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [23](嘉兴市智能网联车辆道路测试与应用促进条例.lean#L26) · [第 24 条 · 鼓励事项](条文补录1501.lean#L110) · [第 25 条 · 层级履行核对](条文补录4701.lean#L103) · [第 26 条 · 责任转致核对](条文补录3301.lean#L138) · [第 27 条 · 列举情形之一](条文补录301.lean#L345) · [第 28 条 · 任一情形](条文补录001.lean#L615) · [第 29 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 30 条 · 何时开始施行](条文补录001.lean#L633) |
| [嘉兴市机动车停车场条例](原文/嘉兴市机动车停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录14801.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 并列两项任务](条文补录1101.lean#L273) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [6](嘉兴市机动车停车场条例.lean#L11) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 9 条 · 条件义务](条文补录401.lean#L197) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 11 条 · 鼓励事项](条文补录1501.lean#L124) · [第 12 条 · 标准规范核对](条文补录1401.lean#L91) · [13](嘉兴市机动车停车场条例.lean#L29) · [第 14 条 · 义务](行为规范001.lean#L238) · [第 15 条 · 分项义务](条文补录301.lean#L368) · [第 16 条 · 责任转致核对](条文补录3301.lean#L152) · [第 17 条 · 罚款区间](条文补录001.lean#L646) · [18](施行日期.lean#L1) |
| [嘉兴市科创金融促进条例](原文/嘉兴市科创金融促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1f0240776b) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L388) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 并列两项任务](条文补录1101.lean#L286) · [7](嘉兴市科创金融促进条例.lean#L11) · [第 8 条 · 并列三项任务](条文补录1101.lean#L299) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 11 条 · 并列三项任务](条文补录1101.lean#L312) · [第 12 条 · 分句条件义务](条文补录601.lean#L66) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 14 条 · 义务](行为规范001.lean#L245) · [第 15 条 · 层级履行核对](条文补录4701.lean#L118) · [第 16 条 · 并列两项任务](条文补录1101.lean#L325) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 18 条 · 并列五项任务](条文补录1101.lean#L338) · [第 19 条 · 责任转致核对](条文补录3301.lean#L166) · [第 20 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [21](嘉兴市科创金融促进条例.lean#L39) · [第 22 条 · 何时开始施行](条文补录001.lean#L659) |
| [嘉兴市秸秆露天禁烧和综合利用条例](原文/嘉兴市秸秆露天禁烧和综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d00b84d7c) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 公示公开要求](条文补录2401.lean#L37) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L252) · [第 7 条 · 鼓励事项](条文补录1501.lean#L138) · [第 8 条 · 分句条件义务](条文补录601.lean#L79) · [第 9 条 · 及时办理](条文补录1201.lean#L91) · [10](嘉兴市秸秆露天禁烧和综合利用条例.lean#L11) · [第 11 条 · 组织活动](条文补录1701.lean#L103) · [第 12 条 · 义务](行为规范001.lean#L256) · [第 13 条 · 全部条件](条文补录001.lean#L672) · [第 14 条 · 义务](行为规范001.lean#L260) · [15](嘉兴市秸秆露天禁烧和综合利用条例.lean#L29) · [第 16 条 · 并列义务](条文补录401.lean#L210) · [第 17 条 · 责任转致核对](条文补录3301.lean#L180) · [第 18 条 · 罚款区间](数值规则.lean#L144) · [第 19 条 · 罚款区间](条文补录001.lean#L687) · [第 20 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 21 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 22 条 · 何时开始施行](条文补录14201.lean#L87) |
| [嘉兴市综合查一次若干规定](原文/嘉兴市综合查一次若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8980cf46ca) | 14 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L405) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 并列两项任务](条文补录1101.lean#L351) · [第 5 条 · 列举情形之一](条文补录301.lean#L422) · [第 6 条 · 义务](行为规范001.lean#L267) · [第 7 条 · 组织活动](条文补录1701.lean#L116) · [第 8 条 · 义务](行为规范001.lean#L271) · [第 9 条 · 义务](行为规范001.lean#L275) · [第 10 条 · 义务](行为规范001.lean#L279) · [11](嘉兴市综合查一次若干规定.lean#L11) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 13 条 · 义务](行为规范001.lean#L283) · [第 14 条 · 何时开始施行](条文补录001.lean#L700) |
| [嘉兴市西塘古镇保护条例](原文/嘉兴市西塘古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787) | 21 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [2](嘉兴市西塘古镇保护条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 义务](行为规范001.lean#L290) · [第 5 条 · 分项义务](条文补录301.lean#L441) · [第 6 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L294) · [第 9 条 · 分句条件义务](条文补录601.lean#L92) · [第 10 条 · 行动优先性核对](条文补录2501.lean#L52) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 12 条 · 义务](行为规范001.lean#L298) · [第 13 条 · 加强工作](条文补录1701.lean#L129) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 16 条 · 义务](行为规范001.lean#L302) · [第 17 条 · 按项核对政策支持](条文补录9301.lean#L97) · [第 18 条 · 责任转致核对](条文补录3301.lean#L194) · [第 19 条 · 罚款区间](数值规则.lean#L157) · [20](嘉兴市西塘古镇保护条例.lean#L32) · [第 21 条 · 何时开始施行](条文补录001.lean#L713) |
| [嘉兴市餐饮业油烟管理办法](原文/嘉兴市餐饮业油烟管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c52472a40cdc) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [2](嘉兴市餐饮业油烟管理办法.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L161) · [第 4 条 · 义务](行为规范001.lean#L309) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L39) · [6](嘉兴市餐饮业油烟管理办法.lean#L27) · [第 7 条 · 并列义务](条文补录401.lean#L223) · [第 8 条 · 数量下限](条文补录101.lean#L148) · [第 9 条 · 义务](行为规范001.lean#L313) · [第 10 条 · 法律法规转致](条文补录1001.lean#L39) · [第 11 条 · 罚款区间](条文补录001.lean#L726) · [第 12 条 · 罚款上限](条文补录101.lean#L160) · [第 13 条 · 罚款上限](条文补录101.lean#L171) · [第 14 条 · 罚款区间](数值规则.lean#L170) · [第 15 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 16 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 17 条 · 何时开始施行](条文补录001.lean#L739) |
| [嘉兴市建筑垃圾管理条例](原文/嘉兴市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b80770179633db80e2432) | 待核 | [原文第 26 行](原文/嘉兴市建筑垃圾管理条例.md?plain=1#L26) · [节选 · 适用范围](条文节选.lean#L8) |
| [嘉兴市户外广告和招牌设置条例](原文/嘉兴市户外广告和招牌设置条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c55ea4e80d37) | 待核 | [原文第 44 行](原文/嘉兴市户外广告和招牌设置条例.md?plain=1#L44) · [节选 · 适用范围](条文节选.lean#L28) |
| [嘉兴市生活垃圾分类管理条例](原文/嘉兴市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d097430017d0ccb544504a7) | 待核 | [原文第 46 行](原文/嘉兴市生活垃圾分类管理条例.md?plain=1#L46) · [节选 · 适用范围](条文节选.lean#L48) |
