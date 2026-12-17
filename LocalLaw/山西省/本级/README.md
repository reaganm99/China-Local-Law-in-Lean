# 山西省地方性法规

[返回山西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 216 件**　共归档 216 件，其中 11 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 8,559 / 8,559 个可计条号，其中 8,355 条涉及具体规则，另有 204 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [山西省一枚印章管审批条例](https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5)

索引公布日 2021-03-31，施行日 2021-05-01。

> 第六条　省人民政府制定集中划转审批事项基本目录，适时更新，并向社会公布。
> 设区的市、县（市、区）人民政府按照基本目录开展行政审批事项划转工作，也可以结合实际，划转基本目录以外的行政审批事项，并向社会公布。

[第 6 条 · 地方政府增列划转事项 · 查看 Lean 形式化](山西省一枚印章管审批条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府增列划转事项。设区的市和县级政府可结合实际划转基本目录之外的行政审批事项，并向社会公布 -/
def extraTransferConditions (withinLocalScope outsideBasicCatalog fitsLocalNeeds published : Bool) : Prop :=
  withinLocalScope = true ∧ outsideBasicCatalog = true ∧ fitsLocalNeeds = true ∧ published = true

theorem extraTransfer_requiresPublication {withinLocalScope outsideBasicCatalog fitsLocalNeeds published : Bool}
    (eligible : extraTransferConditions withinLocalScope outsideBasicCatalog fitsLocalNeeds published) :
    published = true :=
  eligible.2.2.2

example : extraTransferConditions true true true true := by
  unfold extraTransferConditions
  decide

example : ¬ extraTransferConditions true true true false := by
  unfold extraTransferConditions
  decide
```

</details>

> 第十四条　省人民政府行政审批服务管理部门负责建设全省电子证照管理系统、电子印章系统，并与国家政务服务平台电子证照系统、电子印章系统进行对接。
> 电子证照和加盖电子印章的电子材料可以作为办理行政审批事项的依据，法律、行政法规另有规定的除外。

[第 14 条 · 电子材料作为审批依据 · 查看 Lean 形式化](山西省一枚印章管审批条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电子材料作为审批依据。电子证照或者加盖电子印章的电子材料可以作为依据，法律或行政法规另有规定的情形除外 -/
def generalElectronicBasis (electronicCredential electronicallySealed statutoryException : Bool) : Bool :=
  (electronicCredential || electronicallySealed) && !statutoryException

theorem electronicMaterial_exceptionOverrides (electronicCredential electronicallySealed : Bool) :
    generalElectronicBasis electronicCredential electronicallySealed true = false := by
  simp [generalElectronicBasis]

example : generalElectronicBasis false true false = true := by decide
example : generalElectronicBasis true false true = false := by decide
```

</details>

### [山西省万家寨引黄工程保护条例](https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7)

索引公布日 2020-09-30，施行日 2020-09-30。

> 第十条　万家寨水库、各级泵站、头马营出水口等具有文化价值的水利工程，应当按照其原有的功能、建筑特点和风貌进行管理和保护。

[第 10 条 · 具有文化价值的水利工程 · 查看 Lean 形式化](山西省万家寨引黄工程保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具有文化价值的水利工程。管理和保护同时按照原有功能、建筑特点和风貌 -/
def heritageProtectionBasis (originalFunction architecturalFeatures originalAppearance : Bool) : Bool :=
  originalFunction && architecturalFeatures && originalAppearance

theorem heritageProtectionRequirements (f a s : Bool) :
    heritageProtectionBasis f a s = true ↔ f = true ∧ a = true ∧ s = true := by
  simp [heritageProtectionBasis, and_assoc]

example : heritageProtectionBasis true true true = true := by decide
example : heritageProtectionBasis true true false = false := by decide
```

</details>

> 第十二条　在引黄工程保护范围内，沿线群众可以从事农业生产等活动，但不得影响工程设施的安全及水质。

[第 12 条 · 引黄工程保护范围内沿线群众的农业生产 · 查看 Lean 形式化](山西省万家寨引黄工程保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 引黄工程保护范围内沿线群众的农业生产。农业生产须同时满足不影响工程设施安全和不影响水质 -/
def agricultureSafeguards (affectsFacilitySafety affectsWaterQuality : Bool) : Bool :=
  !affectsFacilitySafety && !affectsWaterQuality

theorem agricultureRequiresBothSafeguards (safety water : Bool) :
    agricultureSafeguards safety water = true ↔ safety = false ∧ water = false := by
  cases safety <;> cases water <;> decide

example : agricultureSafeguards false false = true := by decide
example : agricultureSafeguards true false = false := by decide
example : agricultureSafeguards false true = false := by decide
```

</details>

### [山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例](https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d26446067b)

索引公布日 2021-05-28，施行日 2021-07-01。

> 第二条　不设区的市、市辖区人民代表大会常务委员会（以下简称常务委员会）可以在街道设立人大街道工委。
> 人大街道工委是常务委员会的工作机构，在常务委员会的领导下开展工作，对常务委员会负责，并向其报告工作。

[第 2 条 · 街道人大工作机构 · 查看 Lean 形式化](山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街道人大工作机构。不设区的市或市辖区人大常委会可在街道设立工委。工委对常委会承担领导关系、负责和报告要求。 -/
def streetCommitteeRequirements (countyLevelCity cityDistrict underLeadership accountable reports : Bool) : Prop :=
  (countyLevelCity = true ∨ cityDistrict = true) ∧
    underLeadership = true ∧ accountable = true ∧ reports = true

theorem qualifyingCommitteeReports {city district leadership accountable reports : Bool}
    (h : streetCommitteeRequirements city district leadership accountable reports) :
    reports = true := h.2.2.2

example : streetCommitteeRequirements false true true true true := by
  unfold streetCommitteeRequirements
  decide

example : ¬ streetCommitteeRequirements true false true true false := by
  unfold streetCommitteeRequirements
  decide
```

</details>

> 第四条　人大街道工委由主任、副主任和若干名委员组成，至少配备一名专职工作人员。
> 人大街道工委的组成人员由常务委员会主任会议提名，常务委员会任免；其中主任应当专职配备，从不设区的市、市辖区的人大代表中提名。

[第 4 条 · 街道人大工委人员要求 · 查看 Lean 形式化](山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街道人大工委人员要求。工委至少配备一名专职工作人员。组成人员由常委会主任会议提名、常委会任免，主任专职并从本级人大代表中提名。 -/
def committeeStaffing (fullTimeStaff : Nat)
    (nominatedByChairMeeting appointedByStandingCommittee chairFullTime chairLocalDeputy : Bool) : Prop :=
  1 ≤ fullTimeStaff ∧ nominatedByChairMeeting = true ∧
    appointedByStandingCommittee = true ∧ chairFullTime = true ∧ chairLocalDeputy = true

theorem committeeRequiresFullTimeStaff {staff : Nat} {nomination appointment chair deputy : Bool}
    (h : committeeStaffing staff nomination appointment chair deputy) : 1 ≤ staff := h.1

example : committeeStaffing 1 true true true true := by
  unfold committeeStaffing
  decide

example : ¬ committeeStaffing 0 true true true true := by
  unfold committeeStaffing
  decide
```

</details>

### [山西省专利实施和保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7)

索引公布日 2024-09-28，施行日 2024-09-28。

> 第十九条　专利应当作为专业技术人员职称评审的依据之一。

[第 19 条 · 职称评审 · 查看 Lean 形式化](山西省专利实施和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职称评审。专利列为专业技术人员职称评审的依据之一。 -/
def professionalReviewComplies (professionalReview : Bool) (criteria : List String) : Bool :=
  !professionalReview || criteria.contains "专利"

theorem review_without_patents_fails (criteria : List String)
    (h : criteria.contains "专利" = false) :
    professionalReviewComplies true criteria = false := by
  exact h

example : professionalReviewComplies true ["专利", "业绩"] = true := by decide
example : professionalReviewComplies true ["业绩"] = false := by decide
```

</details>

> 第二十八条　专利行政主管部门处理专利侵权纠纷案件，应当有三名以上持有行政执法证件的人员。

[第 28 条 · 专利行政处理人员数量 · 查看 Lean 形式化](山西省专利实施和保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专利行政处理人员数量。专利行政主管部门处理专利侵权纠纷案件，至少三名人员持有行政执法证件。 -/
def staffingMeetsMinimum (certificates : List Bool) : Bool :=
  decide ((certificates.filter id).length ≥ 3)

theorem uncertified_person_does_not_change_minimum (certificates : List Bool) :
    staffingMeetsMinimum (false :: certificates) = staffingMeetsMinimum certificates := by
  simp [staffingMeetsMinimum]

example : staffingMeetsMinimum [true, true, true] = true := by decide
example : staffingMeetsMinimum [true, true, false] = false := by decide
```

</details>

### [山西省中医药条例](https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732)

索引公布日 2022-05-27，施行日 2022-08-01。

> 第九条　对在中医药事业中做出突出贡献的组织和个人，按照国家和本省有关规定给予表彰、奖励。

[第 9 条 · 表彰奖励适用对象 · 查看 Lean 形式化](山西省中医药条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励适用对象。依据国家和本省有关规定，对在中医药事业中做出突出贡献的组织和个人给予表彰、奖励。 -/
inductive AwardApplicant where
  | organization
  | individual
  | other

def qualifiesForContributionAward (applicant : AwardApplicant)
    (outstandingContribution meetsApplicableRules : Bool) : Bool :=
  match applicant with
  | .organization | .individual => outstandingContribution && meetsApplicableRules
  | .other => false

theorem outstandingContributionAwards :
    qualifiesForContributionAward .organization true true = true ∧
    qualifiesForContributionAward .individual true true = true :=
  ⟨rfl, rfl⟩

example : qualifiesForContributionAward .individual true true = true := rfl
example : qualifiesForContributionAward .organization false true = false := rfl
example : qualifiesForContributionAward .individual true false = false := rfl
```

</details>

> 第三十二条　省、设区的市人民政府应当设立中医药科技专项，由同级人民政府中医药主管部门统筹实施。
> 省人民政府科技主管部门应当会同中医药主管部门，完善中医药创新激励政策，促进中医药理论创新和科研成果转化。

[第 32 条 · 第一款科技专项行政职责 · 查看 Lean 形式化](山西省中医药条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款科技专项行政职责。省和设区的市人民政府设立中医药科技专项，由同级中医药主管部门统筹实施。 -/
inductive ProjectGovernmentLevel where
  | province
  | cityWithDistricts
  | county
  deriving DecidableEq

def mustEstablishSpecialProject : ProjectGovernmentLevel → Bool
  | .province | .cityWithDistricts => true
  | .county => false

def meetsProjectAssignment (government department : ProjectGovernmentLevel)
    (projectEstablished departmentCoordinates : Bool) : Bool :=
  mustEstablishSpecialProject government && decide (government = department) &&
    projectEstablished && departmentCoordinates

theorem sameLevelProjectCoordination (government department : ProjectGovernmentLevel)
    (established coordinates : Bool)
    (h : meetsProjectAssignment government department established coordinates = true) :
    government = department := by
  simp [meetsProjectAssignment] at h
  exact h.1.1.2

example : meetsProjectAssignment .cityWithDistricts .cityWithDistricts true true = true := by decide
example : meetsProjectAssignment .province .cityWithDistricts true true = false := by decide
```

</details>

### [山西省乡村振兴促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1)

索引公布日 2025-03-26，施行日 2025-07-01。

> 第三十一条　村民委员会、农村集体经济组织等应当在乡镇党委和村党组织的领导下，实行村民自治，发展集体所有制经济，维护农民合法权益，并应当接受村民监督。

[第 31 条 · 村民委员会、农村集体经济组织的村民监督 · 查看 Lean 形式化](山西省乡村振兴促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会、农村集体经济组织的村民监督。两类已明列组织在符合本条其他治理要求时，仍须接受村民监督 -/
def article31DutiesFulfilled (townshipLeadership villageLeadership villagersAutonomy
    developsCollectiveEconomy protectsFarmersRights acceptsVillagerSupervision : Bool) : Bool :=
  townshipLeadership && villageLeadership && villagersAutonomy &&
    developsCollectiveEconomy && protectsFarmersRights && acceptsVillagerSupervision

theorem villageGovernanceRequiresVillagerSupervision (accepts : Bool) :
    article31DutiesFulfilled true true true true true accepts = true ↔ accepts = true := by
  cases accepts <;> decide

example : article31DutiesFulfilled true true true true true true = true := by decide
example : article31DutiesFulfilled true true true true true false = false := by decide
```

</details>

> 第四十八条　街道办事处、居民委员会履行乡村振兴促进工作相关职责的，适用本条例。

[第 48 条 · 街道办事处与居民委员会适用范围 · 查看 Lean 形式化](山西省乡村振兴促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街道办事处与居民委员会适用范围。本条将条例适用至履行乡村振兴促进工作相关职责的两类机构 -/
def coveredByArticle48 (isSubdistrictOffice isResidentsCommittee performingRelevantDuties : Bool) : Bool :=
  (isSubdistrictOffice || isResidentsCommittee) && performingRelevantDuties

theorem article48RequiresRuralRevitalizationDuties (office committee : Bool) :
    coveredByArticle48 office committee false = false := by
  simp [coveredByArticle48]

example : coveredByArticle48 false true true = true := by decide
example : coveredByArticle48 true false false = false := by decide
example : coveredByArticle48 false false true = false := by decide
```

</details>

### [山西省乡镇人民代表大会工作条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff)

索引公布日 2024-11-22，施行日 2025-01-01。

> 第十四条　乡镇人民代表大会会议举行的十日前，主席团应当公布会议召开的日期和建议议程，并通知代表。
> 临时召开的乡镇人民代表大会会议，不适用前款规定。

[第 14 条 · 普通会议的提前公布与通知 · 查看 Lean 形式化](山西省乡镇人民代表大会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通会议的提前公布与通知。临时会议不适用本款，普通会议须提前至少十天公布日期、建议议程并通知代表 -/
def meetingNoticeComplies (temporary : Bool) (daysBefore : Nat)
    (datePublished agendaPublished representativesNotified : Bool) : Bool :=
  temporary || (decide (10 ≤ daysBefore) && datePublished &&
    agendaPublished && representativesNotified)

theorem regularMeetingBelowTenDaysFails (days : Nat) (h : days < 10)
    (datePublished agendaPublished representativesNotified : Bool) :
    meetingNoticeComplies false days datePublished agendaPublished representativesNotified =
      false := by
  have early : ¬ 10 ≤ days := Nat.not_le_of_lt h
  simp [meetingNoticeComplies, early]

example : meetingNoticeComplies false 10 true true true = true := by decide
example : meetingNoticeComplies false 10 true false true = false := by decide
example : meetingNoticeComplies true 0 false false false = true := by decide
```

</details>

> 第二十四条　在第一次选举中未选出主席、乡长、镇长，或者副主席、副乡长、副镇长未选足名额时，未选出的和不足的名额，另行选举。另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照法定程序另行提名，确定候选人。

[第 24 条 · 第一次选举后的缺额 · 查看 Lean 形式化](山西省乡镇人民代表大会工作条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一次选举后的缺额。各职位第一次选举未选出的名额均须另行选举，按各职位应选和已选名额单独计算 -/
def seatsForAnotherElection (requiredSeats electedSeats : Nat) : Nat :=
  requiredSeats - electedSeats

theorem shortfallRequiresAnotherElection (requiredSeats electedSeats : Nat)
    (shortfall : electedSeats < requiredSeats) :
    0 < seatsForAnotherElection requiredSeats electedSeats := by
  unfold seatsForAnotherElection
  omega

example : seatsForAnotherElection 3 1 = 2 := by decide
example : seatsForAnotherElection 3 3 = 0 := by decide
```

</details>

### [山西省五台山文化景观保护条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3)

索引公布日 2024-05-30，施行日 2024-06-26。

> 第十七条　文物的保护和管理应当严格按照有关法律、法规进行；对未核定公布为文物保护单位的不可移动文物，由五台县人民政府、繁峙县人民政府、五台山管委会划定必要的保护范围，制定相应的保护措施，并公告施行。

[第 17 条 · 未核定公布为保护单位的不可移动文物 · 查看 Lean 形式化](山西省五台山文化景观保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未核定公布为保护单位的不可移动文物。主管机关须划定必要保护范围、制定相应措施并公告施行 -/
def unlistedSiteDutiesMet (immovable listed scopeSet measuresSet announced : Bool) : Bool :=
  !(immovable && !listed) || (scopeSet && measuresSet && announced)

theorem designationWithoutAnnouncementFails :
    unlistedSiteDutiesMet true false true true false = false := by decide

example : unlistedSiteDutiesMet true false true true true = true := by decide
example : unlistedSiteDutiesMet true false false true true = false := by decide
example : unlistedSiteDutiesMet true true false false false = true := by decide
```

</details>

> 第三十一条　五台山文化景观保护范围内产生的污水、废气，应当实现达标排放；生活垃圾应当按照国家和本省有关规定分类投放，并进行回收利用、资源化利用或者无害化处理，属于危险废物的，按照危险废物处理。

[第 31 条 · 保护范围内非危险生活垃圾 · 查看 Lean 形式化](山西省五台山文化景观保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内非危险生活垃圾。按规定分类投放，并在回收利用、资源化利用、无害化处理三类方式中至少采取一种 -/
def ordinaryHouseholdWasteDutiesMet
    (sorted recycled resourceRecovered harmlesslyTreated : Bool) : Bool :=
  sorted && (recycled || resourceRecovered || harmlesslyTreated)

theorem sortingAloneInsufficient :
    ordinaryHouseholdWasteDutiesMet true false false false = false := by decide

example : ordinaryHouseholdWasteDutiesMet true false true false = true := by decide
example : ordinaryHouseholdWasteDutiesMet true false false true = true := by decide
example : ordinaryHouseholdWasteDutiesMet false true false false = false := by decide
```

</details>

### [山西省人力资源市场条例](https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d)

索引公布日 2025-07-30，施行日 2025-10-01。

> 第二十八条　用人单位和人力资源服务机构应当对求职者的个人信息资料予以保密，不得泄露、篡改、损毁所收集的个人信息，不得非法出售或者非法向他人提供所收集的个人信息，并采取必要措施防范盗取个人信息等违法行为。

[第 28 条 · 用人单位及人力资源服务机构对求职者个人信息的处理 · 查看 Lean 形式化](山西省人力资源市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用人单位及人力资源服务机构对求职者个人信息的处理。以保密、防盗措施和列举的禁止行为为合规条件，非法出售、非法提供分别判断。 -/
structure ApplicantDataHandling where
  confidential : Bool
  safeguards : Bool
  disclosed : Bool
  altered : Bool
  destroyed : Bool
  unlawfullySold : Bool
  unlawfullyProvided : Bool

def respectsApplicantData (h : ApplicantDataHandling) : Bool :=
  h.confidential && h.safeguards &&
    !(h.disclosed || h.altered || h.destroyed ||
      h.unlawfullySold || h.unlawfullyProvided)

theorem disclosureFails (h : ApplicantDataHandling) (disclosed : h.disclosed = true) :
    respectsApplicantData h = false := by
  simp [respectsApplicantData, disclosed]

example : respectsApplicantData ⟨true, true, false, false, false, false, false⟩ = true := by decide
example : respectsApplicantData ⟨true, true, false, false, false, false, true⟩ = false := by decide
example : respectsApplicantData ⟨true, false, false, false, false, false, false⟩ = false := by decide
```

</details>

> 第三十条　经营性人力资源服务机构不得向求职者收取明示服务项目以外的服务费用，不得以各种名目诱导、强迫求职者参与贷款、入股、集资等活动。
> 经营性人力资源服务机构不得向求职者收取押金，或者以担保等名义变相收取押金。

[第 30 条 · 经营性人力资源服务机构与求职者之间的收费和活动安排 · 查看 Lean 形式化](山西省人力资源市场条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营性人力资源服务机构与求职者之间的收费和活动安排。分别检查明示项目外服务收费、受诱导或强迫参与集资等活动以及直接或变相收取押金。 -/
structure ApplicantCharges where
  undisclosedServiceFee : Bool
  inducedFinancingActivity : Bool
  coercedFinancingActivity : Bool
  deposit : Bool
  disguisedDeposit : Bool

def respectsApplicantCharges (c : ApplicantCharges) : Bool :=
  !(c.undisclosedServiceFee || c.inducedFinancingActivity ||
    c.coercedFinancingActivity || c.deposit || c.disguisedDeposit)

theorem disguisedDepositFails (c : ApplicantCharges) (charged : c.disguisedDeposit = true) :
    respectsApplicantCharges c = false := by
  simp [respectsApplicantCharges, charged]

example : respectsApplicantCharges ⟨false, false, false, false, false⟩ = true := by decide
example : respectsApplicantCharges ⟨false, false, false, false, true⟩ = false := by decide
example : respectsApplicantCharges ⟨false, false, true, false, false⟩ = false := by decide
```

</details>

### [山西省人口和计划生育条例](https://wjw.shanxi.gov.cn/zfxxgk/fdzdgknr/flfg/dfxfg/202505/t20250509_9831056.shtml)

2021年9月29日第二次修订。

> 第一条　为了促进人口长期均衡发展，实现人口与经济、社会、资源、环境协调……发展，根据《中华人民共和国人口与计划生育法》等有关法律、行政法规，结合本省实际，制定本条例……

[第 1 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 立法目的中长期均衡和协调发展与依据、本省实际的并列关系
def branch_d7fa891ed120_1 (balancedPopulation coordinatedDevelopment statutoryBasis localContext : Bool) : Bool :=
  balancedPopulation && (coordinatedDevelopment && (statutoryBasis && localContext))

theorem rule_d7fa891ed120_1 (balancedPopulation coordinatedDevelopment statutoryBasis localContext : Bool) :
    branch_d7fa891ed120_1 balancedPopulation coordinatedDevelopment statutoryBasis localContext = true ↔
      balancedPopulation = true ∧ (coordinatedDevelopment = true ∧ (statutoryBasis = true ∧ localContext = true)) := by
  simp [branch_d7fa891ed120_1]
example : branch_d7fa891ed120_1 true true true true = true := by decide
example : branch_d7fa891ed120_1 false true true true = false := by decide
example : branch_d7fa891ed120_1 true false true true = false := by decide
example : branch_d7fa891ed120_1 true true false true = false := by decide
example : branch_d7fa891ed120_1 true true true false = false := by decide
```

</details>

> 第二条　……本省行政区域内的机关、社会团体、企业事业单位和其他组织……户籍在本省的公民……流动人口的计划生育工作由其户籍所在地和现居住地的人民政府共同负责管理，以现居住地为主……

[第 2 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 本省内列明组织与本省户籍公民分别构成适用范围，流动人口另核
def branch_d7fa891ed120_2 (inProvince listedOrg citizen provincialHousehold : Bool) : Bool :=
  (inProvince && listedOrg) || (citizen && provincialHousehold)

theorem rule_d7fa891ed120_2 (inProvince listedOrg citizen provincialHousehold : Bool) :
    branch_d7fa891ed120_2 inProvince listedOrg citizen provincialHousehold = true ↔
      (inProvince = true ∧ listedOrg = true) ∨ (citizen = true ∧ provincialHousehold = true) := by
  simp [branch_d7fa891ed120_2]
example : branch_d7fa891ed120_2 true true false false = true := by decide
example : branch_d7fa891ed120_2 false true false false = false := by decide
example : branch_d7fa891ed120_2 true false false false = false := by decide
example : branch_d7fa891ed120_2 false false true true = true := by decide
example : branch_d7fa891ed120_2 false false false true = false := by decide
example : branch_d7fa891ed120_2 false false true false = false := by decide
```

</details>

> 第三条　……当坚持人口与发展综合决策，坚持国家指导与群众自愿、宣传教育与利益导向、依法管理与优质服务相结合，采取综合措施，调控人口数量，提高人口素质，推动实现适度生育水平，优化人口……

[第 3 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 人口与发展综合决策和国家指导、群众自愿结合的原则
def branch_d7fa891ed120_3 (integratedDecisions govtGuidance publicVolition : Bool) : Bool :=
  integratedDecisions && (govtGuidance && publicVolition)

theorem rule_d7fa891ed120_3 (integratedDecisions govtGuidance publicVolition : Bool) :
    branch_d7fa891ed120_3 integratedDecisions govtGuidance publicVolition = true ↔
      integratedDecisions = true ∧ (govtGuidance = true ∧ publicVolition = true) := by
  simp [branch_d7fa891ed120_3]
example : branch_d7fa891ed120_3 true true true = true := by decide
example : branch_d7fa891ed120_3 false true true = false := by decide
example : branch_d7fa891ed120_3 true false true = false := by decide
example : branch_d7fa891ed120_3 true true false = false := by decide
```

</details>

> 第四条　公民有依法实行计划生育的义务。公民实行计划生育享有的合法权益受法律保护……

[第 4 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 公民实行计划生育中合法权益的保护范围
def branch_d7fa891ed120_4 (citizen lawfulFamilyPlanning legalInterest : Bool) : Bool :=
  citizen && (lawfulFamilyPlanning && legalInterest)

theorem rule_d7fa891ed120_4 (citizen lawfulFamilyPlanning legalInterest : Bool) :
    branch_d7fa891ed120_4 citizen lawfulFamilyPlanning legalInterest = true ↔
      citizen = true ∧ (lawfulFamilyPlanning = true ∧ legalInterest = true) := by
  simp [branch_d7fa891ed120_4]
example : branch_d7fa891ed120_4 true true true = true := by decide
example : branch_d7fa891ed120_4 false true true = false := by decide
example : branch_d7fa891ed120_4 true false true = false := by decide
example : branch_d7fa891ed120_4 true true false = false := by decide
```

</details>

> 第五条　县级以上人民政府应当将人口发展规划纳入国民经济和社会发展规划……制定和完善有利于统筹解决人口数量、素质、结构等问题的政策，组织、协调有关部门共同做好人口和计划生育工作……

[第 5 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 县级以上政府同时纳入发展规划和本级预算的事项
def branch_d7fa891ed120_5 (countyOrHigher populationPlanInDevelopment costsInBudget : Bool) : Bool :=
  countyOrHigher && (populationPlanInDevelopment && costsInBudget)

theorem rule_d7fa891ed120_5 (countyOrHigher populationPlanInDevelopment costsInBudget : Bool) :
    branch_d7fa891ed120_5 countyOrHigher populationPlanInDevelopment costsInBudget = true ↔
      countyOrHigher = true ∧ (populationPlanInDevelopment = true ∧ costsInBudget = true) := by
  simp [branch_d7fa891ed120_5]
example : branch_d7fa891ed120_5 true true true = true := by decide
example : branch_d7fa891ed120_5 false true true = false := by decide
example : branch_d7fa891ed120_5 true false true = false := by decide
example : branch_d7fa891ed120_5 true true false = false := by decide
```

</details>

> 第六条　县级以上人民政府应当采取……积极生育支持措施……普惠托育服务体系，发展……

[第 6 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L151)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 县级以上政府生育支持、普惠托育与家政服务三项措施
def branch_d7fa891ed120_6 (countyOrHigher birthSupport inclusiveChildcare domesticServices : Bool) : Bool :=
  countyOrHigher && (birthSupport && (inclusiveChildcare && domesticServices))

theorem rule_d7fa891ed120_6 (countyOrHigher birthSupport inclusiveChildcare domesticServices : Bool) :
    branch_d7fa891ed120_6 countyOrHigher birthSupport inclusiveChildcare domesticServices = true ↔
      countyOrHigher = true ∧ (birthSupport = true ∧ (inclusiveChildcare = true ∧ domesticServices = true)) := by
  simp [branch_d7fa891ed120_6]
example : branch_d7fa891ed120_6 true true true true = true := by decide
example : branch_d7fa891ed120_6 false true true true = false := by decide
example : branch_d7fa891ed120_6 true false true true = false := by decide
example : branch_d7fa891ed120_6 true true false true = false := by decide
example : branch_d7fa891ed120_6 true true true false = false := by decide
```

</details>

> 第七条　……人口和计划生育工作目标管理责任制的实施情况，应当作为考核各级人民政府及其主要负责人政绩的重要内容。

[第 7 条 · 主语或事项与履行记录 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L174)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的主语或事项与履行记录。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_7 : Rule :=
  ⟨"人口和计划生育工作目标管理责任制的实施情况，", .subject, "应当作为考核各级人民政府及其主要负责人政绩的重要内容"⟩
theorem rule_d7fa891ed120_7 (e : Evidence) :
    review check_d7fa891ed120_7 e = .supports ↔ e.scope check_d7fa891ed120_7.lead = .yes ∧
      e.subject check_d7fa891ed120_7.lead = .yes ∧ frameMatches check_d7fa891ed120_7 e = .yes ∧ e.excepted = .no ∧
      found check_d7fa891ed120_7 e true = true ∧ found check_d7fa891ed120_7 e false = false :=
  support_iff check_d7fa891ed120_7 e
example : tests check_d7fa891ed120_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl
```

</details>

> 第八条　……县级以上人民政府其他部门应当根据职责分工，做好有关的人口和计划生育工作。

[第 8 条 · 县级以上职责 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L195)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的县级以上职责。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_8 : Rule := ⟨.countyUp, "县级以上人民政府其他部门", "根据职责分工，做好有关的人口和计划生育工作", false⟩
theorem rule_d7fa891ed120_8 (xs : List Entry) :
    review check_d7fa891ed120_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7fa891ed120_8 x :=
  witness _ _
example : tests check_d7fa891ed120_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第九条　村民委员会、居民委员会应当依法做好人口……机关、社会团体、企业事业单位和其他组织应当安排必要的……做好本单位的人口……

[第 9 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L210)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 列明单位安排必要经费并做好本单位工作，村居委会职责另核
def branch_d7fa891ed120_9 (governmentBody socialGroup enterpriseOrInstitution otherOrg funding inhouseWork : Bool) : Bool :=
  (governmentBody || (socialGroup || (enterpriseOrInstitution || otherOrg))) && (funding && inhouseWork)

theorem rule_d7fa891ed120_9 (governmentBody socialGroup enterpriseOrInstitution otherOrg funding inhouseWork : Bool) :
    branch_d7fa891ed120_9 governmentBody socialGroup enterpriseOrInstitution otherOrg funding inhouseWork = true ↔
      (governmentBody = true ∨ (socialGroup = true ∨ (enterpriseOrInstitution = true ∨ otherOrg = true))) ∧ (funding = true ∧ inhouseWork = true) := by
  simp [branch_d7fa891ed120_9]
example : branch_d7fa891ed120_9 true false false false true true = true := by decide
example : branch_d7fa891ed120_9 false false false false true true = false := by decide
example : branch_d7fa891ed120_9 false true false false true true = true := by decide
example : branch_d7fa891ed120_9 false false true false true true = true := by decide
example : branch_d7fa891ed120_9 false false false true true true = true := by decide
example : branch_d7fa891ed120_9 false false false true false true = false := by decide
example : branch_d7fa891ed120_9 false false false true true false = false := by decide
```

</details>

> 第十条　工会、共产主义青年团、妇女联合会……和计划生育协会等社会团体、企业事业单位、其他组织以及公民，应当协助……人民政府开展人口和计划生育工作……

[第 10 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L233)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 列明组织或公民协助政府工作的义务
def branch_d7fa891ed120_10 (socialOrg enterpriseOrInstitution otherOrg citizen assistsGovt : Bool) : Bool :=
  (socialOrg || (enterpriseOrInstitution || (otherOrg || citizen))) && assistsGovt

theorem rule_d7fa891ed120_10 (socialOrg enterpriseOrInstitution otherOrg citizen assistsGovt : Bool) :
    branch_d7fa891ed120_10 socialOrg enterpriseOrInstitution otherOrg citizen assistsGovt = true ↔
      (socialOrg = true ∨ (enterpriseOrInstitution = true ∨ (otherOrg = true ∨ citizen = true))) ∧ assistsGovt = true := by
  simp [branch_d7fa891ed120_10]
example : branch_d7fa891ed120_10 true false false false true = true := by decide
example : branch_d7fa891ed120_10 false false false false true = false := by decide
example : branch_d7fa891ed120_10 false true false false true = true := by decide
example : branch_d7fa891ed120_10 false false true false true = true := by decide
example : branch_d7fa891ed120_10 false false false true true = true := by decide
example : branch_d7fa891ed120_10 false false false true false = false := by decide
```

</details>

> 第十一条　提倡适龄婚育、优生优育。一对夫妻可以生育三个子女。夫妻现有三个子女，其中一个子女因意外原因或者患有非遗传性疾病，经鉴定为残疾的，可以再生育一个子女……再婚夫妻再婚前生育的子女，不合并计算……

[第 11 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L255)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 已有三个子女，其中同一子女因规定原因被鉴定残疾的再生育一人分支
def branch_d7fa891ed120_11 (threeChildren accident nonHereditary assessedDisability : Bool) : Bool :=
  threeChildren && ((accident || nonHereditary) && assessedDisability)

theorem rule_d7fa891ed120_11 (threeChildren accident nonHereditary assessedDisability : Bool) :
    branch_d7fa891ed120_11 threeChildren accident nonHereditary assessedDisability = true ↔
      threeChildren = true ∧ ((accident = true ∨ nonHereditary = true) ∧ assessedDisability = true) := by
  simp [branch_d7fa891ed120_11]
example : branch_d7fa891ed120_11 true false true true = true := by decide
example : branch_d7fa891ed120_11 false false true true = false := by decide
example : branch_d7fa891ed120_11 true true false true = true := by decide
example : branch_d7fa891ed120_11 true false false true = false := by decide
example : branch_d7fa891ed120_11 true false true false = false := by decide
```

</details>

> 第十二条　……子女的，应当到一方户籍所在地或者现居住地村（居）民委员会免费办理生育服务登记……提供真实、有效的证明材料……

[第 12 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L276)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 一方户籍地或现居地村居办理及网上申请两种途径，材料另核
def branch_d7fa891ed120_12 (birth online localCommittee registeredPlace currentResidence : Bool) : Bool :=
  birth && (online || (localCommittee && (registeredPlace || currentResidence)))

theorem rule_d7fa891ed120_12 (birth online localCommittee registeredPlace currentResidence : Bool) :
    branch_d7fa891ed120_12 birth online localCommittee registeredPlace currentResidence = true ↔
      birth = true ∧ (online = true ∨ (localCommittee = true ∧ (registeredPlace = true ∨ currentResidence = true))) := by
  simp [branch_d7fa891ed120_12]
example : branch_d7fa891ed120_12 true false true false true = true := by decide
example : branch_d7fa891ed120_12 false false true false true = false := by decide
example : branch_d7fa891ed120_12 true true false false false = true := by decide
example : branch_d7fa891ed120_12 true false false false false = false := by decide
example : branch_d7fa891ed120_12 true false false false true = false := by decide
example : branch_d7fa891ed120_12 true false true true false = true := by decide
example : branch_d7fa891ed120_12 true false true false false = false := by decide
```

</details>

> 第十三条　县级以上人民政府应当……提高生育服务……管理规范化、便利化水平……

[第 13 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L299)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 县级以上政府提高登记管理规范化与便利化水平
def branch_d7fa891ed120_13 (countyOrHigher standardization convenience : Bool) : Bool :=
  countyOrHigher && (standardization && convenience)

theorem rule_d7fa891ed120_13 (countyOrHigher standardization convenience : Bool) :
    branch_d7fa891ed120_13 countyOrHigher standardization convenience = true ↔
      countyOrHigher = true ∧ (standardization = true ∧ convenience = true) := by
  simp [branch_d7fa891ed120_13]
example : branch_d7fa891ed120_13 true true true = true := by decide
example : branch_d7fa891ed120_13 false true true = false := by decide
example : branch_d7fa891ed120_13 true false true = false := by decide
example : branch_d7fa891ed120_13 true true false = false := by decide
```

</details>

> 第十四条　各级人民政府应当……健全计划生育服务网络……推进各级妇幼保健机构标准化建设和规范化管理，加强……

[第 14 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L319)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 各级政府健全服务网络并推进妇幼机构标准化和规范管理
def branch_d7fa891ed120_14 (government serviceNetwork standardizedFacilities normalizedManagement : Bool) : Bool :=
  government && (serviceNetwork && (standardizedFacilities && normalizedManagement))

theorem rule_d7fa891ed120_14 (government serviceNetwork standardizedFacilities normalizedManagement : Bool) :
    branch_d7fa891ed120_14 government serviceNetwork standardizedFacilities normalizedManagement = true ↔
      government = true ∧ (serviceNetwork = true ∧ (standardizedFacilities = true ∧ normalizedManagement = true)) := by
  simp [branch_d7fa891ed120_14]
example : branch_d7fa891ed120_14 true true true true = true := by decide
example : branch_d7fa891ed120_14 false true true true = false := by decide
example : branch_d7fa891ed120_14 true false true true = false := by decide
example : branch_d7fa891ed120_14 true true false true = false := by decide
example : branch_d7fa891ed120_14 true true true false = false := by decide
```

</details>

> 第十五条　实行计划生育的育龄夫妻免费享受国家规定的基本项目的计划生育技术服务……

[第 15 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L340)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 实行计划生育的育龄夫妻免费享受国家基本项目的条件
def branch_d7fa891ed120_15 (reproductiveAgeCouple practicingPolicy basicStateItem : Bool) : Bool :=
  reproductiveAgeCouple && (practicingPolicy && basicStateItem)

theorem rule_d7fa891ed120_15 (reproductiveAgeCouple practicingPolicy basicStateItem : Bool) :
    branch_d7fa891ed120_15 reproductiveAgeCouple practicingPolicy basicStateItem = true ↔
      reproductiveAgeCouple = true ∧ (practicingPolicy = true ∧ basicStateItem = true) := by
  simp [branch_d7fa891ed120_15]
example : branch_d7fa891ed120_15 true true true = true := by decide
example : branch_d7fa891ed120_15 false true true = false := by decide
example : branch_d7fa891ed120_15 true false true = false := by decide
example : branch_d7fa891ed120_15 true true false = false := by decide
```

</details>

> 第十六条　医疗卫生机构施行计划生育手术……应当严格遵守与执业有关的法律、法规、规章、技术常规、职业道德规范和管理制度，保障受术者的……安全和健康。禁止个体行医者和未取得执业资格的人员施行计划生育手术……

[第 16 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L360)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 医疗卫生机构开展本条服务的执业规范、职业道德和管理制度要求
def branch_d7fa891ed120_16 (provider coveredProcedure professionalRules ethics managementRules : Bool) : Bool :=
  provider && (coveredProcedure && (professionalRules && (ethics && managementRules)))

theorem rule_d7fa891ed120_16 (provider coveredProcedure professionalRules ethics managementRules : Bool) :
    branch_d7fa891ed120_16 provider coveredProcedure professionalRules ethics managementRules = true ↔
      provider = true ∧ (coveredProcedure = true ∧ (professionalRules = true ∧ (ethics = true ∧ managementRules = true))) := by
  simp [branch_d7fa891ed120_16]
example : branch_d7fa891ed120_16 true true true true true = true := by decide
example : branch_d7fa891ed120_16 false true true true true = false := by decide
example : branch_d7fa891ed120_16 true false true true true = false := by decide
example : branch_d7fa891ed120_16 true true false true true = false := by decide
example : branch_d7fa891ed120_16 true true true false true = false := by decide
example : branch_d7fa891ed120_16 true true true true false = false := by decide
```

</details>

> 第十七条　各级人民政府应当采取措施，健全出生缺陷防治网络，落实三级预防措施，做好出生缺陷患儿基本医疗和康复救助工作……

[第 17 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L382)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 各级政府落实防治网络、三级预防和医疗康复救助
def branch_d7fa891ed120_17 (government preventionNetwork threeLevels basicCare rehabilitationAid : Bool) : Bool :=
  government && (preventionNetwork && (threeLevels && (basicCare && rehabilitationAid)))

theorem rule_d7fa891ed120_17 (government preventionNetwork threeLevels basicCare rehabilitationAid : Bool) :
    branch_d7fa891ed120_17 government preventionNetwork threeLevels basicCare rehabilitationAid = true ↔
      government = true ∧ (preventionNetwork = true ∧ (threeLevels = true ∧ (basicCare = true ∧ rehabilitationAid = true))) := by
  simp [branch_d7fa891ed120_17]
example : branch_d7fa891ed120_17 true true true true true = true := by decide
example : branch_d7fa891ed120_17 false true true true true = false := by decide
example : branch_d7fa891ed120_17 true false true true true = false := by decide
example : branch_d7fa891ed120_17 true true false true true = false := by decide
example : branch_d7fa891ed120_17 true true true false true = false := by decide
example : branch_d7fa891ed120_17 true true true true false = false := by decide
```

</details>

> 第十八条　医疗卫生机构及其……工作：（一）……普及避孕、节育、优生、优育和生殖保健知识……

[第 18 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L404)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 医疗卫生机构或其人员承担第一项知识普及及咨询工作
def branch_d7fa891ed120_18 (provider staff education consultation : Bool) : Bool :=
  (provider || staff) && (education && consultation)

theorem rule_d7fa891ed120_18 (provider staff education consultation : Bool) :
    branch_d7fa891ed120_18 provider staff education consultation = true ↔
      (provider = true ∨ staff = true) ∧ (education = true ∧ consultation = true) := by
  simp [branch_d7fa891ed120_18]
example : branch_d7fa891ed120_18 true false true true = true := by decide
example : branch_d7fa891ed120_18 false false true true = false := by decide
example : branch_d7fa891ed120_18 false true true true = true := by decide
example : branch_d7fa891ed120_18 false true false true = false := by decide
example : branch_d7fa891ed120_18 false true true false = false := by decide
```

</details>

> 第十九条　……已经怀孕的，应当告知其终止妊娠。……

[第 19 条 · 分句条件义务 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L426)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的分句条件义务。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_19 : Branch := ⟨.d, "已经怀孕的", "", "告知其终止妊娠", ""⟩
theorem rule_d7fa891ed120_19 (e) :
    evaluate check_d7fa891ed120_19 e = .opposed ↔ Violated check_d7fa891ed120_19 e :=
  conflict_iff _ _
example : tests check_d7fa891ed120_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl
```

</details>

> 第二十条　……国家实施一对夫妻可以生育三个子女政策之前……符合本条例规定……要求生育的，由受术者提出申请，经县（市、区）人民政府卫生……

[第 20 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L441)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 三孩政策前的规定情形下，符合生育要求且由受术者本人申请。后续程序另核
def branch_d7fa891ed120_20 (beforePolicy previousProcedure eligible requestByRecipient : Bool) : Bool :=
  beforePolicy && (previousProcedure && (eligible && requestByRecipient))

theorem rule_d7fa891ed120_20 (beforePolicy previousProcedure eligible requestByRecipient : Bool) :
    branch_d7fa891ed120_20 beforePolicy previousProcedure eligible requestByRecipient = true ↔
      beforePolicy = true ∧ (previousProcedure = true ∧ (eligible = true ∧ requestByRecipient = true)) := by
  simp [branch_d7fa891ed120_20]
example : branch_d7fa891ed120_20 true true true true = true := by decide
example : branch_d7fa891ed120_20 false true true true = false := by decide
example : branch_d7fa891ed120_20 true false true true = false := by decide
example : branch_d7fa891ed120_20 true true false true = false := by decide
example : branch_d7fa891ed120_20 true true true false = false := by decide
```

</details>

> 第二十一条　……经依法鉴定确因计划生育手术引起并发症的，给予免费治疗，治疗费用由……不能从事重体力劳动的，所在单位或者乡（镇）人民政府、街道办事处应当在工作和生活上予以照顾；丧失劳动能力、生活确有困难的，民政部门……

[第 21 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L462)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 三孩政策前经法定鉴定符合所列因果关系时免费治疗并由县级政府负担
def branch_d7fa891ed120_21 (beforePolicy legallyAssessed causalComplication freeCare countyPays : Bool) : Bool :=
  beforePolicy && (legallyAssessed && (causalComplication && (freeCare && countyPays)))

theorem rule_d7fa891ed120_21 (beforePolicy legallyAssessed causalComplication freeCare countyPays : Bool) :
    branch_d7fa891ed120_21 beforePolicy legallyAssessed causalComplication freeCare countyPays = true ↔
      beforePolicy = true ∧ (legallyAssessed = true ∧ (causalComplication = true ∧ (freeCare = true ∧ countyPays = true))) := by
  simp [branch_d7fa891ed120_21]
example : branch_d7fa891ed120_21 true true true true true = true := by decide
example : branch_d7fa891ed120_21 false true true true true = false := by decide
example : branch_d7fa891ed120_21 true false true true true = false := by decide
example : branch_d7fa891ed120_21 true true false true true = false := by decide
example : branch_d7fa891ed120_21 true true true false true = false := by decide
example : branch_d7fa891ed120_21 true true true true false = false := by decide
```

</details>

> 第二十二条　严禁利用超声技术和其他技术手段进行非医学需要的胎儿性别鉴定；严禁非医学需要的选择性别的人工终止妊娠……

[第 22 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L484)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 两类禁止行为共同受非医学需要限定
def branch_d7fa891ed120_22 (nonMedical sexIdentification selectiveTermination : Bool) : Bool :=
  nonMedical && (sexIdentification || selectiveTermination)

theorem rule_d7fa891ed120_22 (nonMedical sexIdentification selectiveTermination : Bool) :
    branch_d7fa891ed120_22 nonMedical sexIdentification selectiveTermination = true ↔
      nonMedical = true ∧ (sexIdentification = true ∨ selectiveTermination = true) := by
  simp [branch_d7fa891ed120_22]
example : branch_d7fa891ed120_22 true false true = true := by decide
example : branch_d7fa891ed120_22 false false true = false := by decide
example : branch_d7fa891ed120_22 true true false = true := by decide
example : branch_d7fa891ed120_22 true false false = false := by decide
```

</details>

> 第二十三条　县级以上人民政府卫生健康主管部门负责……避孕药具发放、供应的管理……

[第 23 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L504)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 县级以上卫生健康部门管理国家免费药具的发放与供应
def branch_d7fa891ed120_23 (countyOrHigher healthAuthority stateFreeItems distributionManaged supplyManaged : Bool) : Bool :=
  countyOrHigher && (healthAuthority && (stateFreeItems && (distributionManaged && supplyManaged)))

theorem rule_d7fa891ed120_23 (countyOrHigher healthAuthority stateFreeItems distributionManaged supplyManaged : Bool) :
    branch_d7fa891ed120_23 countyOrHigher healthAuthority stateFreeItems distributionManaged supplyManaged = true ↔
      countyOrHigher = true ∧ (healthAuthority = true ∧ (stateFreeItems = true ∧ (distributionManaged = true ∧ supplyManaged = true))) := by
  simp [branch_d7fa891ed120_23]
example : branch_d7fa891ed120_23 true true true true true = true := by decide
example : branch_d7fa891ed120_23 false true true true true = false := by decide
example : branch_d7fa891ed120_23 true false true true true = false := by decide
example : branch_d7fa891ed120_23 true true false true true = false := by decide
example : branch_d7fa891ed120_23 true true true false true = false := by decide
example : branch_d7fa891ed120_23 true true true true false = false := by decide
```

</details>

> 第二十四条　妇女怀孕、生育和哺乳期间，按照国家和本省有关规定享受特殊劳动保护并可以获得帮助和补偿……人民政府应当保障妇女就业合法权益，为因生育影响就业的妇女提供就业服务……

[第 24 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L526)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 三个保护期间内用人单位实施列明降薪辞退或解约的禁止分支
def branch_d7fa891ed120_24 (pregnant childbirth nursing wageCut dismissal contractEnded : Bool) : Bool :=
  (pregnant || (childbirth || nursing)) && (wageCut || (dismissal || contractEnded))

theorem rule_d7fa891ed120_24 (pregnant childbirth nursing wageCut dismissal contractEnded : Bool) :
    branch_d7fa891ed120_24 pregnant childbirth nursing wageCut dismissal contractEnded = true ↔
      (pregnant = true ∨ (childbirth = true ∨ nursing = true)) ∧ (wageCut = true ∨ (dismissal = true ∨ contractEnded = true)) := by
  simp [branch_d7fa891ed120_24]
example : branch_d7fa891ed120_24 true false false false false true = true := by decide
example : branch_d7fa891ed120_24 false false false false false true = false := by decide
example : branch_d7fa891ed120_24 false true false false false true = true := by decide
example : branch_d7fa891ed120_24 false false true false false true = true := by decide
example : branch_d7fa891ed120_24 false false true true false false = true := by decide
example : branch_d7fa891ed120_24 false false true false false false = false := by decide
example : branch_d7fa891ed120_24 false false true false true false = true := by decide
```

</details>

> 第二十五条第二款　符合本条例规定生育且子女不满三周岁的，夫妻双方所在单位分别给予每年十五日的育儿假。……

[第 25 条 · 第二款 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def annual (lawful : Bool) (months : Nat) : Option (Nat × Nat) :=
  if lawful = true ∧ months < 3 * 12 then some (15, 15) else none

theorem both_iff (lawful : Bool) (months : Nat) :
    annual lawful months = some (15, 15) ↔ lawful = true ∧ months ≤ 35 := by
  simp [annual]
  omega

example : annual true 35 = some (15, 15) := by decide
example : annual true 36 = none ∧ annual false 35 = none := by decide
```

</details>

> 第二十六条　县级以上人民政府应当将婴幼儿照护服务纳入经济社会发展规划……完善土地、住房、财政、金融、人才等支持措施……鼓励和引导社会力量兴办托育机构，支持幼儿园和机关、企业事业单位、社区提供托育服务，支持……

[第 26 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L549)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 县级以上政府将照护纳入发展规划并落实支持和多元供给
def branch_d7fa891ed120_26 (countyOrHigher childcareInPlan supportMeasures diverseProvision : Bool) : Bool :=
  countyOrHigher && (childcareInPlan && (supportMeasures && diverseProvision))

theorem rule_d7fa891ed120_26 (countyOrHigher childcareInPlan supportMeasures diverseProvision : Bool) :
    branch_d7fa891ed120_26 countyOrHigher childcareInPlan supportMeasures diverseProvision = true ↔
      countyOrHigher = true ∧ (childcareInPlan = true ∧ (supportMeasures = true ∧ diverseProvision = true)) := by
  simp [branch_d7fa891ed120_26]
example : branch_d7fa891ed120_26 true true true true = true := by decide
example : branch_d7fa891ed120_26 false true true true = false := by decide
example : branch_d7fa891ed120_26 true false true true = false := by decide
example : branch_d7fa891ed120_26 true true false true = false := by decide
example : branch_d7fa891ed120_26 true true true false = false := by decide
```

</details>

> 第二十七条　托育机构的设置和服务应当符合托育服务相关标准和规范，并……县级以上人民政府应当加强对托育机构的监管，建立健全登记备案、信息公示、评估、应急处置等监管制度……

[第 27 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L570)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 托育机构设置服务达标及向县级卫生健康部门依法备案
def branch_d7fa891ed120_27 (childcareProvider meetsStandards countyHealthFiling : Bool) : Bool :=
  childcareProvider && (meetsStandards && countyHealthFiling)

theorem rule_d7fa891ed120_27 (childcareProvider meetsStandards countyHealthFiling : Bool) :
    branch_d7fa891ed120_27 childcareProvider meetsStandards countyHealthFiling = true ↔
      childcareProvider = true ∧ (meetsStandards = true ∧ countyHealthFiling = true) := by
  simp [branch_d7fa891ed120_27]
example : branch_d7fa891ed120_27 true true true = true := by decide
example : branch_d7fa891ed120_27 false true true = false := by decide
example : branch_d7fa891ed120_27 true false true = false := by decide
example : branch_d7fa891ed120_27 true true false = false := by decide
```

</details>

> 第二十八条　县级以上人民政府应当在城乡社区建设改造中……建设与常住人口规模相适应的婴幼儿活动场所及配套服务设施。公共场所……应当按照规定配置母婴设施……

[第 28 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L590)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 城乡社区建设改造时配套与常住人口相适应的活动场所和设施
def branch_d7fa891ed120_28 (countyOrHigher communityWorks capacityMatched activitySpace facilities : Bool) : Bool :=
  countyOrHigher && (communityWorks && (capacityMatched && (activitySpace && facilities)))

theorem rule_d7fa891ed120_28 (countyOrHigher communityWorks capacityMatched activitySpace facilities : Bool) :
    branch_d7fa891ed120_28 countyOrHigher communityWorks capacityMatched activitySpace facilities = true ↔
      countyOrHigher = true ∧ (communityWorks = true ∧ (capacityMatched = true ∧ (activitySpace = true ∧ facilities = true))) := by
  simp [branch_d7fa891ed120_28]
example : branch_d7fa891ed120_28 true true true true true = true := by decide
example : branch_d7fa891ed120_28 false true true true true = false := by decide
example : branch_d7fa891ed120_28 true false true true true = false := by decide
example : branch_d7fa891ed120_28 true true false true true = false := by decide
example : branch_d7fa891ed120_28 true true true false true = false := by decide
example : branch_d7fa891ed120_28 true true true true false = false := by decide
```

</details>

> 第二十九条　县级以上人民政府应当加强对家庭婴幼儿照护的支持和指导，增强家庭的科学育儿能力。医疗卫生机构应当按照规定为婴幼儿家庭开展预防接种、疾病防控等服务，提供膳食营养、生长发育等……

[第 29 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L612)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 县级以上政府向婴幼儿家庭提供支持和指导
def branch_d7fa891ed120_29 (countyOrHigher familySupport familyGuidance : Bool) : Bool :=
  countyOrHigher && (familySupport && familyGuidance)

theorem rule_d7fa891ed120_29 (countyOrHigher familySupport familyGuidance : Bool) :
    branch_d7fa891ed120_29 countyOrHigher familySupport familyGuidance = true ↔
      countyOrHigher = true ∧ (familySupport = true ∧ familyGuidance = true) := by
  simp [branch_d7fa891ed120_29]
example : branch_d7fa891ed120_29 true true true = true := by decide
example : branch_d7fa891ed120_29 false true true = false := by decide
example : branch_d7fa891ed120_29 true false true = false := by decide
example : branch_d7fa891ed120_29 true true false = false := by decide
```

</details>

> 第三十条　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育或者依法只收养一个子女的夫妻，领取《独生子女父母光荣证》的，享受下列奖励和优待……周岁止，非农业人口从领取《独生子女父母光荣证》起到独生子女……

[第 30 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L632)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 独生子女政策期间符合终身生育或收养限定且领证的奖励优待范围
def branch_d7fa891ed120_30 (policyPeriod voluntaryOnlyBirth lawfulOnlyAdoption certificate : Bool) : Bool :=
  policyPeriod && ((voluntaryOnlyBirth || lawfulOnlyAdoption) && certificate)

theorem rule_d7fa891ed120_30 (policyPeriod voluntaryOnlyBirth lawfulOnlyAdoption certificate : Bool) :
    branch_d7fa891ed120_30 policyPeriod voluntaryOnlyBirth lawfulOnlyAdoption certificate = true ↔
      policyPeriod = true ∧ ((voluntaryOnlyBirth = true ∨ lawfulOnlyAdoption = true) ∧ certificate = true) := by
  simp [branch_d7fa891ed120_30]
example : branch_d7fa891ed120_30 true false true true = true := by decide
example : branch_d7fa891ed120_30 false false true true = false := by decide
example : branch_d7fa891ed120_30 true true false true = true := by decide
example : branch_d7fa891ed120_30 true false false true = false := by decide
example : branch_d7fa891ed120_30 true false true false = false := by decide
```

</details>

> 第三十一条　……条规定享受奖励和优待的夫妻，一方或者双方为农业人口的，还享受下列优待……在项目、资金、技术等方面予以扶持……水利、科技、供销等部门在技术服务、提供信息、农业生产资料供应等方面予以优待；（三）在劳务输出或者招工时，同等条件下……

[第 31 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L653)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 符合第三十条且至少一方属农业人口的项目、资金及技术优先扶持
def branch_d7fa891ed120_31 (articleThirty eitherRural projectPriority fundingPriority technicalPriority : Bool) : Bool :=
  articleThirty && (eitherRural && (projectPriority && (fundingPriority && technicalPriority)))

theorem rule_d7fa891ed120_31 (articleThirty eitherRural projectPriority fundingPriority technicalPriority : Bool) :
    branch_d7fa891ed120_31 articleThirty eitherRural projectPriority fundingPriority technicalPriority = true ↔
      articleThirty = true ∧ (eitherRural = true ∧ (projectPriority = true ∧ (fundingPriority = true ∧ technicalPriority = true))) := by
  simp [branch_d7fa891ed120_31]
example : branch_d7fa891ed120_31 true true true true true = true := by decide
example : branch_d7fa891ed120_31 false true true true true = false := by decide
example : branch_d7fa891ed120_31 true false true true true = false := by decide
example : branch_d7fa891ed120_31 true true false true true = false := by decide
example : branch_d7fa891ed120_31 true true true false true = false := by decide
example : branch_d7fa891ed120_31 true true true true false = false := by decide
```

</details>

> 第三十二条　在国家提倡一对夫妻生育一个子女期间，夫妻符合规定可以生育第二个子女，但自愿终身只生育一个子女，领取《独生子女父母光荣证》且子女满……元的一次性奖励金；夫妻双方均为农业人口的……

[第 32 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L675)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 政策期间可生二孩而自愿终身只育一孩、持证、子女满十周岁且双方均农业人口的特别奖励分支
def branch_d7fa891ed120_32 (policyPeriod allowedSecond voluntaryOnlyChild certificate ageTen bothRural : Bool) : Bool :=
  policyPeriod && (allowedSecond && (voluntaryOnlyChild && (certificate && (ageTen && bothRural))))

theorem rule_d7fa891ed120_32 (policyPeriod allowedSecond voluntaryOnlyChild certificate ageTen bothRural : Bool) :
    branch_d7fa891ed120_32 policyPeriod allowedSecond voluntaryOnlyChild certificate ageTen bothRural = true ↔
      policyPeriod = true ∧ (allowedSecond = true ∧ (voluntaryOnlyChild = true ∧ (certificate = true ∧ (ageTen = true ∧ bothRural = true)))) := by
  simp [branch_d7fa891ed120_32]
example : branch_d7fa891ed120_32 true true true true true true = true := by decide
example : branch_d7fa891ed120_32 false true true true true true = false := by decide
example : branch_d7fa891ed120_32 true false true true true true = false := by decide
example : branch_d7fa891ed120_32 true true false true true true = false := by decide
example : branch_d7fa891ed120_32 true true true false true true = false := by decide
example : branch_d7fa891ed120_32 true true true true false true = false := by decide
example : branch_d7fa891ed120_32 true true true true true false = false := by decide
```

</details>

> 第三十三条　在国家提倡一对夫妻生育一个子女期间，自愿终身只生育或者依法只收养一个子女，且领取《独生子女父母光荣证》的夫妻，独生子女死亡或者被依法鉴定为二级以上残疾的，由人民政府按照……

[第 33 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L698)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 已满足本条前段政策期间、生育收养与领证条件时，一次性补助的死亡或法定残疾等级条件
def branch_d7fa891ed120_33 (eligibleCertificate childDied gradeTwoOrAbove : Bool) : Bool :=
  eligibleCertificate && (childDied || gradeTwoOrAbove)

theorem rule_d7fa891ed120_33 (eligibleCertificate childDied gradeTwoOrAbove : Bool) :
    branch_d7fa891ed120_33 eligibleCertificate childDied gradeTwoOrAbove = true ↔
      eligibleCertificate = true ∧ (childDied = true ∨ gradeTwoOrAbove = true) := by
  simp [branch_d7fa891ed120_33]
example : branch_d7fa891ed120_33 true false true = true := by decide
example : branch_d7fa891ed120_33 false false true = false := by decide
example : branch_d7fa891ed120_33 true true false = true := by decide
example : branch_d7fa891ed120_33 true false false = false := by decide
```

</details>

> 第三十四条　夫妻双方均为农业人口，在国家提倡一对夫妻生育两个子女之前，符合计划生育法律、法规和政策规定生育，在国家提倡一对夫妻生育两个子女之后没有生育或者收养子女且具有下列情形之一……

[第 34 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L718)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 双方均农业人口，在二孩政策前依法生育、其后未再生育收养，年满六十且符合所列情形。国家另有规定时排除本分支
def branch_d7fa891ed120_34 (bothRural compliantBefore noBirthAfter noAdoptionAfter listedCase ageSixty otherStateRule : Bool) : Bool :=
  bothRural && (compliantBefore && (noBirthAfter && (noAdoptionAfter && (listedCase && (ageSixty && !otherStateRule)))))

theorem rule_d7fa891ed120_34 (bothRural compliantBefore noBirthAfter noAdoptionAfter listedCase ageSixty otherStateRule : Bool) :
    branch_d7fa891ed120_34 bothRural compliantBefore noBirthAfter noAdoptionAfter listedCase ageSixty otherStateRule = true ↔
      bothRural = true ∧ (compliantBefore = true ∧ (noBirthAfter = true ∧ (noAdoptionAfter = true ∧ (listedCase = true ∧ (ageSixty = true ∧ otherStateRule = false))))) := by
  simp [branch_d7fa891ed120_34]
example : branch_d7fa891ed120_34 true true true true true true false = true := by decide
example : branch_d7fa891ed120_34 false true true true true true false = false := by decide
example : branch_d7fa891ed120_34 true false true true true true false = false := by decide
example : branch_d7fa891ed120_34 true true false true true true false = false := by decide
example : branch_d7fa891ed120_34 true true true false true true false = false := by decide
example : branch_d7fa891ed120_34 true true true true false true false = false := by decide
example : branch_d7fa891ed120_34 true true true true true false false = false := by decide
example : branch_d7fa891ed120_34 true true true true true true true = false := by decide
```

</details>

> 第三十五条　独生子女父母奖励费、一次性奖励金、特别扶助金以及奖励扶助金的具体发放办法由省人民政府制定。

[第 35 条 · 制定编制主体 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L743)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的制定编制主体。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_35 : Rule := ⟨"独生子女父母奖励费、一次性奖励金、特别扶助金以及奖励扶助金的具体发放办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_d7fa891ed120_35 (e : Evidence) :
    review check_d7fa891ed120_35 e = .missing ↔ gap check_d7fa891ed120_35 e :=
  gap_iff check_d7fa891ed120_35 e
example : tests check_d7fa891ed120_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl
```

</details>

> 第三十六条　夫妻领取《独生子女父母光荣证》，享受各项优待和奖励后生育或者收养第二个子女的，收回证件，并从生育或者收养第二个子女之月起停止享受……

[第 36 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L758)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 已领证并享受待遇后生育或收养第二个子女，收证并自当月停享
def branch_d7fa891ed120_36 (certified benefitsReceived secondBirth secondAdoption : Bool) : Bool :=
  certified && (benefitsReceived && (secondBirth || secondAdoption))

theorem rule_d7fa891ed120_36 (certified benefitsReceived secondBirth secondAdoption : Bool) :
    branch_d7fa891ed120_36 certified benefitsReceived secondBirth secondAdoption = true ↔
      certified = true ∧ (benefitsReceived = true ∧ (secondBirth = true ∨ secondAdoption = true)) := by
  simp [branch_d7fa891ed120_36]
example : branch_d7fa891ed120_36 true true false true = true := by decide
example : branch_d7fa891ed120_36 false true false true = false := by decide
example : branch_d7fa891ed120_36 true false false true = false := by decide
example : branch_d7fa891ed120_36 true true true false = true := by decide
example : branch_d7fa891ed120_36 true true false false = false := by decide
```

</details>

> 第三十七条　完成人口和计划生育工作目标管理责任指标的人民政府及其主要负责人，以及在人口和计划生育工作中做出显著成绩的单位和个人，由上级人民政府……按照有关规定给予奖励……

[第 37 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L779)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 上级政府奖励的达标政府及主要负责人、显著成绩单位或个人两类
def branch_d7fa891ed120_37 (government leadOfficer targetMet unitOrPerson outstanding : Bool) : Bool :=
  ((government || leadOfficer) && targetMet) || (unitOrPerson && outstanding)

theorem rule_d7fa891ed120_37 (government leadOfficer targetMet unitOrPerson outstanding : Bool) :
    branch_d7fa891ed120_37 government leadOfficer targetMet unitOrPerson outstanding = true ↔
      ((government = true ∨ leadOfficer = true) ∧ targetMet = true) ∨ (unitOrPerson = true ∧ outstanding = true) := by
  simp [branch_d7fa891ed120_37]
example : branch_d7fa891ed120_37 true false true false false = true := by decide
example : branch_d7fa891ed120_37 false false true false false = false := by decide
example : branch_d7fa891ed120_37 false true true false false = true := by decide
example : branch_d7fa891ed120_37 false true false false false = false := by decide
example : branch_d7fa891ed120_37 false false false true true = true := by decide
example : branch_d7fa891ed120_37 false false false false true = false := by decide
example : branch_d7fa891ed120_37 false false false true false = false := by decide
```

</details>

> 第三十八条　……县级以上人民政府及其部门制定与人口有关的规范性文件时，应当统筹考虑人口和计划生育工作。

[第 38 条 · 阶段义务 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L803)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的阶段义务。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_38 : Clause := .duty "县级以上人民政府及其部门制定与人口有关的规范性文件时" "" "统筹考虑人口和计划生育工作"
theorem rule_d7fa891ed120_38 (f : Key → Fact) :
    evaluate check_d7fa891ed120_38 f = .opposed ↔ Opposed check_d7fa891ed120_38 f :=
  opposed_iff _ _
example : probes check_d7fa891ed120_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide
```

</details>

> 第三十九条　县级以上人民政府应当建立人口……信息资源共享制度……部门应当加强协作……

[第 39 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L818)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 县级以上政府建立信息共享制度，列明部门加强协作
def branch_d7fa891ed120_39 (countyOrHigher sharingSystem namedAgencies cooperate : Bool) : Bool :=
  countyOrHigher && (sharingSystem && (namedAgencies && cooperate))

theorem rule_d7fa891ed120_39 (countyOrHigher sharingSystem namedAgencies cooperate : Bool) :
    branch_d7fa891ed120_39 countyOrHigher sharingSystem namedAgencies cooperate = true ↔
      countyOrHigher = true ∧ (sharingSystem = true ∧ (namedAgencies = true ∧ cooperate = true)) := by
  simp [branch_d7fa891ed120_39]
example : branch_d7fa891ed120_39 true true true true = true := by decide
example : branch_d7fa891ed120_39 false true true true = false := by decide
example : branch_d7fa891ed120_39 true false true true = false := by decide
example : branch_d7fa891ed120_39 true true false true = false := by decide
example : branch_d7fa891ed120_39 true true true false = false := by decide
```

</details>

> 第四十条　乡（镇）人民政府、街道办事处应当……人口和计划生育工作专职人员，负责人口和计划生育的具体工作。城市建立属地管理、单位负责、居民自治、社区服务的人口和计划生育服务和管理机制……

[第 40 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L839)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 乡镇或街道配备至少一名专职人员，人数和专职身份须对应
def branch_d7fa891ed120_40 (township streetOffice fullTime atLeastOne : Bool) : Bool :=
  (township || streetOffice) && (fullTime && atLeastOne)

theorem rule_d7fa891ed120_40 (township streetOffice fullTime atLeastOne : Bool) :
    branch_d7fa891ed120_40 township streetOffice fullTime atLeastOne = true ↔
      (township = true ∨ streetOffice = true) ∧ (fullTime = true ∧ atLeastOne = true) := by
  simp [branch_d7fa891ed120_40]
example : branch_d7fa891ed120_40 true false true true = true := by decide
example : branch_d7fa891ed120_40 false false true true = false := by decide
example : branch_d7fa891ed120_40 false true true true = true := by decide
example : branch_d7fa891ed120_40 false true false true = false := by decide
example : branch_d7fa891ed120_40 false true true false = false := by decide
```

</details>

> 第四十一条　各级人民政府及其工作人员应当按照法律、法规规定的职责和程序开展人口和计划生育工作，不得侵犯公民的合法权益。……

[第 41 条 · 义务与禁止 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L861)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的义务与禁止。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_41 : Branch := ⟨.db, "", "各级人民政府及其工作人员", "按照法律、法规规定的职责和程序开展人口和计划生育工作", "侵犯公民的合法权益"⟩
theorem rule_d7fa891ed120_41 (e) :
    evaluate check_d7fa891ed120_41 e = .opposed ↔ Violated check_d7fa891ed120_41 e :=
  conflict_iff _ _
example : tests check_d7fa891ed120_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl
```

</details>

> 第四十二条　……律、法规，将人口和计划生育工作纳入村（居）民自治内容，教育和督促村（居）民履行计划生育义务……人口和计划生育服务员，承办人口和计划生育的具体工作。村民委员会人口和计划生育服务员的报酬应当不低于所在村民委员会的主要负责人报……

[第 42 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L876)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 村居委会宣传、纳入自治和教育督促的并列职责
def branch_d7fa891ed120_42 (village urbanCommittee publicity selfGovernance education supervision : Bool) : Bool :=
  (village || urbanCommittee) && (publicity && (selfGovernance && (education && supervision)))

theorem rule_d7fa891ed120_42 (village urbanCommittee publicity selfGovernance education supervision : Bool) :
    branch_d7fa891ed120_42 village urbanCommittee publicity selfGovernance education supervision = true ↔
      (village = true ∨ urbanCommittee = true) ∧ (publicity = true ∧ (selfGovernance = true ∧ (education = true ∧ supervision = true))) := by
  simp [branch_d7fa891ed120_42]
example : branch_d7fa891ed120_42 true false true true true true = true := by decide
example : branch_d7fa891ed120_42 false false true true true true = false := by decide
example : branch_d7fa891ed120_42 false true true true true true = true := by decide
example : branch_d7fa891ed120_42 false true false true true true = false := by decide
example : branch_d7fa891ed120_42 false true true false true true = false := by decide
example : branch_d7fa891ed120_42 false true true true false true = false := by decide
example : branch_d7fa891ed120_42 false true true true true false = false := by decide
```

</details>

> 第四十三条　机关、社会团体、企业事业单位和其他组织的人口和计划生育工作，由其法定代表人或者主要负责人负责。……

[第 43 条 · 明列事项的承办核对 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L901)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的明列事项的承办核对。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_43 : Rule :=
  ⟨"机关、社会团体、企业事业单位和其他组织的人口和计划生育工作", .matter, "其法定代表人或者主要负责人负责"⟩
theorem rule_d7fa891ed120_43 (e : Evidence) :
    review check_d7fa891ed120_43 e = .recorded ↔ e.scope check_d7fa891ed120_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d7fa891ed120_43 e = .yes ∧ e.office check_d7fa891ed120_43.handling = .yes ∧
      e.action check_d7fa891ed120_43.handling = .yes :=
  recorded_iff check_d7fa891ed120_43 e
example : tests check_d7fa891ed120_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl
```

</details>

> 第四十四条　……任何组织和个人不得虚报、瞒报、伪造、篡改人口和计划生育统计数据。

[第 44 条 · 普遍禁止 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L921)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅核对节选中的普遍禁止。适用前提、是否属于例外及其他款项另核。
def check_d7fa891ed120_44 : Rule := ⟨.publicActors, "任何组织和个人", "虚报、瞒报、伪造、篡改人口和计划生育统计数据", true⟩
theorem rule_d7fa891ed120_44 (xs : List Entry) :
    review check_d7fa891ed120_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7fa891ed120_44 x :=
  witness _ _
example : tests check_d7fa891ed120_44 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl
```

</details>

> 第四十五条　……有下列行为之一的，由县级以上人民政府卫生健康主管部门责令改正，给予警告，没收违法所得；违法所得一万元以上的，处违法所得二倍以上六倍以下的罚款；没有违法所得或者违法所得不……

[第 45 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L936)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 列明违法行为由县级以上卫生健康部门责改、警告并没收违法所得，金额分支另核
def branch_d7fa891ed120_45 (violation listedAct countyHealth correction warning confiscateProceeds : Bool) : Bool :=
  violation && (listedAct && (countyHealth && (correction && (warning && confiscateProceeds))))

theorem rule_d7fa891ed120_45 (violation listedAct countyHealth correction warning confiscateProceeds : Bool) :
    branch_d7fa891ed120_45 violation listedAct countyHealth correction warning confiscateProceeds = true ↔
      violation = true ∧ (listedAct = true ∧ (countyHealth = true ∧ (correction = true ∧ (warning = true ∧ confiscateProceeds = true)))) := by
  simp [branch_d7fa891ed120_45]
example : branch_d7fa891ed120_45 true true true true true true = true := by decide
example : branch_d7fa891ed120_45 false true true true true true = false := by decide
example : branch_d7fa891ed120_45 true false true true true true = false := by decide
example : branch_d7fa891ed120_45 true true false true true true = false := by decide
example : branch_d7fa891ed120_45 true true true false true true = false := by decide
example : branch_d7fa891ed120_45 true true true true false true = false := by decide
example : branch_d7fa891ed120_45 true true true true true false = false := by decide
```

</details>

> 第四十六条　托育机构违反托育服务相关标准和规范的，由卫生健康主管部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，责令停止托育服务，并处五万元以上十万元……

[第 46 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L959)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 违反托育标准且经责改拒改时的罚款前件，严重情节另核
def branch_d7fa891ed120_46 (childcareProvider breach correctionOrder refused : Bool) : Bool :=
  childcareProvider && (breach && (correctionOrder && refused))

theorem rule_d7fa891ed120_46 (childcareProvider breach correctionOrder refused : Bool) :
    branch_d7fa891ed120_46 childcareProvider breach correctionOrder refused = true ↔
      childcareProvider = true ∧ (breach = true ∧ (correctionOrder = true ∧ refused = true)) := by
  simp [branch_d7fa891ed120_46]
example : branch_d7fa891ed120_46 true true true true = true := by decide
example : branch_d7fa891ed120_46 false true true true = false := by decide
example : branch_d7fa891ed120_46 true false true true = false := by decide
example : branch_d7fa891ed120_46 true true false true = false := by decide
example : branch_d7fa891ed120_46 true true true false = false := by decide
```

</details>

> 第四十七条　……不履行协助人口和计划生育管理义务的……由县级以上人民政府责令改正，并给予通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分……

[第 47 条 · 适用条件与行为分支 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L980)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 不履行协助义务由县级以上政府责改并通报批评，人员责任另核
def branch_d7fa891ed120_47 (assistanceDue nonperformance countyGovt correction publicCriticism : Bool) : Bool :=
  assistanceDue && (nonperformance && (countyGovt && (correction && publicCriticism)))

theorem rule_d7fa891ed120_47 (assistanceDue nonperformance countyGovt correction publicCriticism : Bool) :
    branch_d7fa891ed120_47 assistanceDue nonperformance countyGovt correction publicCriticism = true ↔
      assistanceDue = true ∧ (nonperformance = true ∧ (countyGovt = true ∧ (correction = true ∧ publicCriticism = true))) := by
  simp [branch_d7fa891ed120_47]
example : branch_d7fa891ed120_47 true true true true true = true := by decide
example : branch_d7fa891ed120_47 false true true true true = false := by decide
example : branch_d7fa891ed120_47 true false true true true = false := by decide
example : branch_d7fa891ed120_47 true true false true true = false := by decide
example : branch_d7fa891ed120_47 true true true false true = false := by decide
example : branch_d7fa891ed120_47 true true true true false = false := by decide
```

</details>

> 第四十八条　本条例自公布之日起施行。

[第 48 条 · 何时开始施行 · 查看 Lean 形式化](山西省人口和计划生育条例.lean#L1003)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 只比较所引起算日，公布事件由外部提供。起算日不代表修正时间或现行效力。
def check_d7fa891ed120_48 (published day : Nat) := reached published day
theorem rule_d7fa891ed120_48 (published d later : Nat) (h : check_d7fa891ed120_48 published d) (le : d ≤ later) :
    check_d7fa891ed120_48 published later := reached_later h le
example : ¬ check_d7fa891ed120_48 20240229 20240228 := by
  unfold check_d7fa891ed120_48 reached
  decide
example : check_d7fa891ed120_48 20240229 20240229 ∧ check_d7fa891ed120_48 20240229 20240301 := by
  unfold check_d7fa891ed120_48 reached
  decide
```

</details>

### [山西省人工影响天气管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5)

索引公布日 2024-11-22，施行日 2025-01-01。

> 第四条　县级以上气象主管机构在同级人民政府的领导和协调下，负责组织实施和指导管理本行政区域内的人工影响天气工作。
> 县级以上人民政府发展改革、科学技术、工业和信息化、公安、财政、自然资源、生态环境、交通运输、水行政、农业农村、应急管理、广播电视、林业和草原等部门以及通信、民航和飞行管制部门，按照各自职责做好人工影响天气相关工作。

[第 4 条 · 第一款气象主管机构及同级人民政府的行政分工 · 查看 Lean 形式化](山西省人工影响天气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款气象主管机构及同级人民政府的行政分工。县级以上气象主管机构在本行政区域内承担组织实施和指导管理职责，由同级人民政府领导和协调 -/
inductive WeatherAuthority where
  | meteorologicalAgency
  | government
  deriving DecidableEq

def assignmentsMeetArticle4
    (atLeastCounty inJurisdiction sameLevel : Bool)
    (organizer supervisor : WeatherAuthority) : Bool :=
  if atLeastCounty && inJurisdiction then
    sameLevel && decide (organizer = .meteorologicalAgency) &&
      decide (supervisor = .government)
  else true

theorem exchangingLocalRolesFails (sameLevel : Bool) :
    assignmentsMeetArticle4 true true sameLevel .government .meteorologicalAgency =
      false := by
  cases sameLevel <;> rfl

example : assignmentsMeetArticle4 true true true .meteorologicalAgency .government =
    true := rfl
example : assignmentsMeetArticle4 true true false .meteorologicalAgency .government =
    false := rfl
```

</details>

> 第十七条　实施人工影响天气作业，作业地的气象主管机构应当根据具体情况提前公告，其内容包括作业起止时间、作业区域、作业设备类型、发现故障弹药的处理方式、意外事故的报告方式等。
> 实施人工影响天气作业前，作业地的公安机关应当做好安全保卫工作，公安机关交通管理部门应当做好道路交通安全管理工作。

[第 17 条 · 第一款作业地气象主管机构的提前公告义务 · 查看 Lean 形式化](山西省人工影响天气管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款作业地气象主管机构的提前公告义务。依据具体情况在实施作业前发布公告，本模型检查公告的提前性及是否列明起止时间和区域 -/
def noticeMeetsTimingAndLocationCheck
    (noticeTime startTime : Nat) (statesInterval statesRegion : Bool) : Bool :=
  decide (noticeTime < startTime) && statesInterval && statesRegion

theorem lateNoticeFailsTimingCheck (noticeTime startTime : Nat)
    (h : startTime ≤ noticeTime) :
    noticeMeetsTimingAndLocationCheck noticeTime startTime true true = false := by
  have noAdvance := Nat.not_lt.mpr h
  simp [noticeMeetsTimingAndLocationCheck, noAdvance]

example : noticeMeetsTimingAndLocationCheck 1 2 true true = true := rfl
example : noticeMeetsTimingAndLocationCheck 1 2 true false = false := rfl
example : noticeMeetsTimingAndLocationCheck 2 2 true true = false := rfl
```

</details>

### [山西省人才市场管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7)

索引公布日 2004-04-01。

> 第二十条　经人事行政部门授权，人才中介服务机构可以在核准的业务范围内接受用人单位和个人的委托，提供下列人事代理服务:
> （一）人事档案管理;
> （二）因私出国有关材料的审查;
> （三）专业技术职务任职资格的评审申报;
> （四）转正定级和工龄核定;
> （五）接收高等学校和中等专业学校毕业生的有关手续;
> （六）其他人事代理事项。

[第 20 条 · 人事代理服务 · 查看 Lean 形式化](山西省人才市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人事代理服务。授权与核准业务范围共同约束受托服务 -/
def mayAcceptPersonnelAgency (authorized inApprovedScope : Bool) : Bool :=
  authorized && inApprovedScope

theorem outsideApprovedScopeBarsPersonnelAgency (authorized : Bool) :
    mayAcceptPersonnelAgency authorized false = false := by
  cases authorized <;> rfl

example : mayAcceptPersonnelAgency true true = true := rfl
example : mayAcceptPersonnelAgency false true = false := rfl
example : mayAcceptPersonnelAgency true false = false := rfl
```

</details>

> 第三十九条　人才流动过程中发生的人事争议，有合同的，按照合同办理;没有合同的，当事人可以协商解决;协商不成的，可以向人事行政部门申请调解;不愿协商、调解或者协商、调解不成的，可以依法申请仲裁、提起诉讼。

[第 39 条 · 人才流动中的人事争议 · 查看 Lean 形式化](山西省人才市场管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人才流动中的人事争议。无合同且协商不成时，可申请调解，亦可依法申请仲裁或提起诉讼；无合同且不愿协商或调解，也可依法申请仲裁或提起诉讼 -/
inductive ResolutionStatus where
  | pending
  | declined
  | unsuccessful
  | resolved

def attemptDeclinedOrFailed : ResolutionStatus → Bool
  | .declined | .unsuccessful => true
  | .pending | .resolved => false

def mayRequestMediation (hasContract : Bool) (negotiation : ResolutionStatus) : Bool :=
  !hasContract && (match negotiation with
    | .unsuccessful => true
    | _ => false)

def mayPursueArbitrationOrLitigation (hasContract : Bool)
    (negotiation mediation : ResolutionStatus) : Bool :=
  !hasContract && (attemptDeclinedOrFailed negotiation || attemptDeclinedOrFailed mediation)

theorem unsuccessfulNegotiationAllowsMediationAndFormalRemedies (mediation : ResolutionStatus) :
    mayRequestMediation false .unsuccessful = true ∧
    mayPursueArbitrationOrLitigation false .unsuccessful mediation = true := by
  exact ⟨rfl, rfl⟩

example : mayPursueArbitrationOrLitigation false .pending .declined = true := rfl
example : mayPursueArbitrationOrLitigation false .pending .pending = false := rfl
example : mayRequestMediation true .unsuccessful = false := rfl
```

</details>

### [山西省人民代表大会代表建议、批评和意见的提出和处理办法](https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a)

索引公布日 2021-01-23，施行日 2021-03-01。

> 第三十一条　承办单位对代表建议、批评和意见的答复，应当送人事代表工作委员会；属于省人民政府职权范围内的，还应当送省人民政府办公厅。

[第 31 条 · 承办单位答复的送达 · 查看 Lean 形式化](山西省人民代表大会代表建议、批评和意见的提出和处理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承办单位答复的送达。答复均须送人事代表工作委员会，属于省政府职权范围的还须送省政府办公厅。 -/
def replyDeliveryComplete (inGovernmentScope sentToCommittee sentToGeneralOffice : Bool) : Bool :=
  sentToCommittee && (!inGovernmentScope || sentToGeneralOffice)

theorem governmentReplyNeedsBothRecipients (committee office : Bool) :
    replyDeliveryComplete true committee office = true ↔ committee = true ∧ office = true := by
  cases committee <;> cases office <;> decide

example : replyDeliveryComplete false true false = true := by decide
example : replyDeliveryComplete true true false = false := by decide
example : replyDeliveryComplete false false true = false := by decide
```

</details>

> 第三十六条　省人民代表大会常务委员会应当建立"省人大代表建议直通车"制度。
> 人事代表工作委员会应当对代表在省人民代表大会闭会期间提出的或者其他需要重点办理的建议、批评和意见，通过"省人大代表建议直通车"的形式交有关机关、组织重点办理。

[第 36 条 · 人事代表工作委员会交办建议 · 查看 Lean 形式化](山西省人民代表大会代表建议、批评和意见的提出和处理办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人事代表工作委员会交办建议。闭会期间提出或者其他需要重点办理的代表建议、批评和意见，通过直通车交有关机关、组织重点办理。 -/
def requiresDirectReferral (submittedDuringRecess otherwiseNeedsPriority : Bool) : Bool :=
  submittedDuringRecess || otherwiseNeedsPriority

theorem eitherGroundTriggersDirectReferral (recess priority : Bool) :
    requiresDirectReferral recess priority = true ↔ recess = true ∨ priority = true := by
  cases recess <;> cases priority <;> decide

example : requiresDirectReferral true false = true := by decide
example : requiresDirectReferral false true = true := by decide
example : requiresDirectReferral false false = false := by decide
```

</details>

### [山西省人民代表大会代表议案的提出和处理办法](https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696)

索引公布日 2021-01-23，施行日 2021-03-01。

> 第二条　本办法所称代表议案，是指省人民代表大会会议期间代表团或者代表十人以上联名，向省人民代表大会提出属于省人民代表大会职权范围内的议事原案。

[第 2 条 · 省人民代表大会代表议案的构成条件 · 查看 Lean 形式化](山西省人民代表大会代表议案的提出和处理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省人民代表大会代表议案的构成条件。会议期间向省人大提出其职权范围内的议事原案，提出主体为代表团或至少十人联名的代表。 -/
def isRepresentativeMotion (duringSession submittedToCongress withinAuthority byDelegation : Bool)
    (jointSigners : Nat) : Bool :=
  duringSession && submittedToCongress && withinAuthority &&
    (byDelegation || decide (10 ≤ jointSigners))

theorem belowTenWithoutDelegation (a b c : Bool) (n : Nat) (h : n < 10) :
    isRepresentativeMotion a b c false n = false := by
  have insufficient : ¬ 10 ≤ n := Nat.not_le_of_lt h
  simp [isRepresentativeMotion, insufficient]

example : isRepresentativeMotion true true true false 10 = true := by decide
example : isRepresentativeMotion true true true false 9 = false := by decide
example : isRepresentativeMotion false true true true 0 = false := by decide
```

</details>

> 第二十三条　主席团审议决定作为议案但不列入本次会议议程的，交省人民代表大会专门委员会在本次会议闭会后审议，或者由常务委员会交有关工作机构和办事机构处理。省人民代表大会专门委员会、常务委员会工作机构和办事机构应当在闭会后六个月内提出审议结果报告或者处理情况报告。

[第 23 条 · 议案已决定作为议案但未列入本次会议议程后的报告期限 · 查看 Lean 形式化](山西省人民代表大会代表议案的提出和处理办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案已决定作为议案但未列入本次会议议程后的报告期限。由专门委员会审议或常务委员会交其相关机构处理，闭会后六个月内出具相应报告。以已过去的月数表示期限。 -/
inductive Article23Route where
  | committeeReview
  | standingCommitteeReferral
  deriving DecidableEq

def article23ReportMeetsRequirement (route : Article23Route)
    (reviewReport handlingReport : Bool) (monthsAfterClosure : Nat) : Bool :=
  decide (monthsAfterClosure ≤ 6) && (match route with
    | .committeeReview => reviewReport
    | .standingCommitteeReferral => handlingReport)

theorem lateReportFails (route : Article23Route) (review handling : Bool)
    (months : Nat) (h : 6 < months) :
    article23ReportMeetsRequirement route review handling months = false := by
  have late : ¬ months ≤ 6 := Nat.not_le_of_lt h
  simp [article23ReportMeetsRequirement, late]

example : article23ReportMeetsRequirement .committeeReview true false 6 = true := by decide
example : article23ReportMeetsRequirement .standingCommitteeReferral false true 7 = false := by decide
example : article23ReportMeetsRequirement .standingCommitteeReferral true false 5 = false := by decide
```

</details>

### [山西省人民代表大会及其常务委员会讨论、决定重大事项的规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f)

索引公布日 2017-09-29，施行日 2017-09-29。

> 第八条　省人民代表大会主席团、常务委员会、各专门委员会，省人民政府、省高级人民法院、省人民检察院，省人民代表大会代表十人以上联名或者一个以上代表团，可以向省人民代表大会提出属于其职权范围内的重大事项的议案或者报告。
> 常务委员会主任会议、各专门委员会，省人民政府、省高级人民法院、省人民检察院，常务委员会组成人员五人以上联名可以向常务委员会提出属于其职权范围内的重大事项的议案或者报告。

[第 8 条 · 代表和常委会组成人员联名提出重大事项议案或者报告 · 查看 Lean 形式化](山西省人民代表大会及其常务委员会讨论、决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表和常委会组成人员联名提出重大事项议案或者报告。人大代表十人联名、常委会组成人员五人联名，事项须分别属于接收机关职权范围。 -/
def assemblyJointSubmission (withinPower : Bool) (representatives : Nat) : Bool :=
  withinPower && decide (10 ≤ representatives)

def committeeJointSubmission (withinPower : Bool) (members : Nat) : Bool :=
  withinPower && decide (5 ≤ members)

theorem five_members_may_submit : committeeJointSubmission true 5 = true := by decide

example : assemblyJointSubmission true 10 = true := by decide
example : assemblyJointSubmission true 9 = false := by decide
example : committeeJointSubmission true 4 = false := by decide
example : committeeJointSubmission false 5 = false := by decide
```

</details>

> 第九条　提请省人民代表大会或者常务委员会讨论、决定的重大事项的议案或者报告，应当包括以下主要内容：
> （一）基本情况；
> （二）有关的法律、法规、规章和政策依据；
> （三）有关的决策方案及其说明；
> （四）有关的统计数据、调查分析等资料。

[第 9 条 · 重大事项议案或者报告的主要内容 · 查看 Lean 形式化](山西省人民代表大会及其常务委员会讨论、决定重大事项的规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项议案或者报告的主要内容。主要内容包括基本情况、有关法律政策等依据、决策方案及说明、统计数据与调查分析等资料。 -/
def hasRequiredContent (background basis proposal materials : Bool) : Bool :=
  background && basis && proposal && materials

theorem missing_materials_fails (background basis proposal : Bool) :
    hasRequiredContent background basis proposal false = false := by
  cases background <;> cases basis <;> cases proposal <;> decide

example : hasRequiredContent true true true true = true := by decide
example : hasRequiredContent true false true true = false := by decide
```

</details>

> 第十一条　省人民代表大会及其常务委员会对专业性、技术性较强的重大事项，应当组织专家、专业机构进行论证和评估；对社会关注度高的重大事项，应当公开相关信息、进行解释说明，可以通过网络、报刊等媒体向社会公开征求意见。

[第 11 条 · 重大事项的论证、评估和公开说明 · 查看 Lean 形式化](山西省人民代表大会及其常务委员会讨论、决定重大事项的规定.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项的论证、评估和公开说明。专业性或技术性较强的重大事项触发专家、专业机构论证评估，社会关注度高的重大事项触发公开信息及解释说明。 -/
def majorMatterDuties (specialized highPublicAttention : Bool) : Bool × Bool :=
  (specialized, highPublicAttention)

def satisfiesMajorMatterDuties (specialized highPublicAttention evaluated explained : Bool) :
    Bool :=
  let duties := majorMatterDuties specialized highPublicAttention
  (!duties.1 || evaluated) && (!duties.2 || explained)

theorem both_duties_apply (evaluated explained : Bool) :
    satisfiesMajorMatterDuties true true evaluated explained = (evaluated && explained) := by
  rfl

example : satisfiesMajorMatterDuties false true false true = true := by decide
example : satisfiesMajorMatterDuties true true true false = false := by decide
```

</details>

### [山西省人民代表大会常务委员会人事任免办法](https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396)

索引公布日 2023-05-26，施行日 2023-05-26。

> 第十一条　提请常务委员会决定任命、任命、批准任命的地方国家机关工作人员，如果两次提名未获通过，不得再提名其为同一职务的人选。

[第 11 条 · 再次提名限制 · 查看 Lean 形式化](山西省人民代表大会常务委员会人事任免办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 再次提名限制。两次或以上未获通过时限制同一职务的再次提名。 -/
def renominationBlocked (failed : Nat) (sameOffice : Bool) : Bool :=
  sameOffice && decide (2 ≤ failed)

theorem sameOfficeBlockedAfterTwo (failed : Nat) (h : 2 ≤ failed) :
    renominationBlocked failed true = true := by simp [renominationBlocked, h]

example : renominationBlocked 2 true = true := by decide
example : renominationBlocked 1 true = false := by decide
example : renominationBlocked 2 false = false := by decide
```

</details>

> 第十二条　提请常务委员会任免地方国家机关工作人员，提请机关应当在常务委员会会议召开十日前将人事任免案报送常务委员会。
> 提请常务委员会会议审议的人事任免案，应当附有拟任免人员的工作简历、任免理由等书面材料；属于合并、增设机构或者机构名称改变的，还应当附有有关机关的批准或者决定文件；提请批准任免的，应当附选举结果报告、接受辞职和罢免的决定及表决结果报告。

[第 12 条 · 报送时限和材料 · 查看 Lean 形式化](山西省人民代表大会常务委员会人事任免办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报送时限和材料。核验十日前报送、简历、任免理由及其余书面材料，并在相应情形核验机构文件或批准任免所需报告材料。 -/
def submissionReady (leadDays : Nat)
    (resume reasons otherMaterials institutionChanged institutionDocument
      approvalRequested approvalMaterials : Bool) : Bool :=
  decide (10 ≤ leadDays) && resume && reasons && otherMaterials &&
    (!institutionChanged || institutionDocument) && (!approvalRequested || approvalMaterials)

theorem missingInstitutionDocumentFails (days : Nat) (a b c d e : Bool) :
    submissionReady days a b c true false d e = false := by simp [submissionReady]

example : submissionReady 10 true true true true true true true = true := by decide
example : submissionReady 9 true true true true true true true = false := by decide
example : submissionReady 10 true true true false false true false = false := by decide
```

</details>

> 第二十六条　常务委员会决定任命、任命、批准任命的地方国家机关工作人员，因工作变动或者不符合有关法律规定情形的，应当由常务委员会免职后，再行办理离职或者退休手续；在任职期间去世的，原提请任命的机关应当及时报常务委员会备案。

[第 26 条 · 离职退休顺序和在任去世备案 · 查看 Lean 形式化](山西省人民代表大会常务委员会人事任免办法.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 离职退休顺序和在任去世备案。对规定范围内的工作人员，因工作变动或不符合法律规定情形时要求先免职再办手续，在任去世时要求原提请机关及时备案。 -/
def departureOrderSatisfied (workChange legallyIneligible removedFirst : Bool) : Bool :=
  (!(workChange || legallyIneligible)) || removedFirst

def deathFilingSatisfied (diedInOffice originalAgencyTimelyFiled : Bool) : Bool :=
  !diedInOffice || originalAgencyTimelyFiled

theorem workChangeWithoutRemovalFails (legallyIneligible : Bool) :
    departureOrderSatisfied true legallyIneligible false = false := by
  simp [departureOrderSatisfied]

example : departureOrderSatisfied false true true = true := by decide
example : departureOrderSatisfied false true false = false := by decide
example : deathFilingSatisfied true false = false := by decide
example : deathFilingSatisfied true true = true := by decide
```

</details>

### [山西省人民代表大会常务委员会工作条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c)

国家库快照版本 4028abcc61277793016128728807308c。

> 第六条　常务委员会负责召集省人民代表大会会议，主持省人民代表大会的预备会议。
> 常务委员会应当在省人民代表大会会议举行30日前，将开会日期和会议建议议程通知省人民代表大会代表。
> 临时召集的省人民代表大会会议不适用前款的规定。

[第 6 条 · 省人大会议预先通知 · 查看 Lean 形式化](山西省人民代表大会常务委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省人大会议预先通知。非临时召集时，须提前至少30日向代表通知日期和建议议程。 -/
def satisfiesSessionNotice (speciallyConvene dateAndAgendaNotified : Bool) (daysBefore : Nat) : Bool :=
  speciallyConvene || (dateAndAgendaNotified && decide (30 ≤ daysBefore))

theorem ordinarySessionDay29Fails : satisfiesSessionNotice false true 29 = false := by decide

example : satisfiesSessionNotice false true 30 = true := by decide
example : satisfiesSessionNotice false false 31 = false := by decide
example : satisfiesSessionNotice true false 0 = true := by decide
```

</details>

> 第二十五条　常务委员会会议审议议案或有关工作报告时，常务委员会组成人员有权对省人民政府及其所属工作部门、省高级人民法院、省人民检察院提出询问;被询问机关的负责人应当到会回答询问。

[第 25 条 · 常委会会议审议时的询问 · 查看 Lean 形式化](山西省人民代表大会常务委员会工作条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议审议时的询问。常委会组成人员在会议审议议案或有关工作报告时，可询问列明机关。有符合该范围的询问时，被询问机关负责人须到会回答。 -/
def hasInquiryRight (isMember deliberatingBill deliberatingWorkReport isListedAgency : Bool) : Bool :=
  isMember && (deliberatingBill || deliberatingWorkReport) && isListedAgency

def headMustAttendAndAnswer (inquiryMade isMember deliberatingBill deliberatingWorkReport isListedAgency : Bool) : Bool :=
  inquiryMade && hasInquiryRight isMember deliberatingBill deliberatingWorkReport isListedAgency

theorem listedAgencyMustAnswer : headMustAttendAndAnswer true true false true true = true := by decide

example : headMustAttendAndAnswer true true true false true = true := by decide
example : headMustAttendAndAnswer true true false false true = false := by decide
example : headMustAttendAndAnswer true true false true false = false := by decide
```

</details>

### [山西省人民代表大会常务委员会组成人员守则](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b)

索引公布日 2018-08-03，施行日 2018-08-03。

> 第十三条　在专门委员会和工作委员会任职的常委会组成人员，应当积极从事专门委员会和工作委员会的工作，遵守专门委员会和工作委员会工作规则和制度。

[第 13 条 · 在专门委员会或工作委员会任职的常委会组成人员 · 查看 Lean 形式化](山西省人民代表大会常务委员会组成人员守则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在专门委员会或工作委员会任职的常委会组成人员。任职触发积极从事工作及遵守相应规则制度两项要求 -/
def article13Compliant (special working active followsRules : Bool) : Bool :=
  !(special || working) || (active && followsRules)

theorem article13BothRequirements (active followsRules : Bool) :
    article13Compliant false true active followsRules = (active && followsRules) := rfl

example : article13Compliant true false true true = true := rfl
example : article13Compliant true false true false = false := rfl
```

</details>

> 第十五条　常委会组成人员在外事活动中，应当模范地遵守外事纪律，维护国家尊严和利益。

[第 15 条 · 常委会组成人员的外事活动 · 查看 Lean 形式化](山西省人民代表大会常务委员会组成人员守则.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会组成人员的外事活动。在外事活动中合取要求为遵守外事纪律并维护国家尊严和利益 -/
def article15Compliant (foreignActivity observesDiscipline safeguardsDignityAndInterests : Bool) : Bool :=
  !foreignActivity || (observesDiscipline && safeguardsDignityAndInterests)

theorem article15ForeignActivityRequirements (discipline safeguards : Bool) :
    article15Compliant true discipline safeguards = (discipline && safeguards) := rfl

example : article15Compliant true true true = true := rfl
example : article15Compliant true false true = false := rfl
```

</details>

### [山西省人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d)

索引公布日 2023-09-22，施行日 2023-09-22。

> 第二十一条　提请常务委员会会议审议的议案，应当在会议召开十日前将议案文本和说明提交常务委员会。本省地方性法规对相关议案提交时间另有规定的，从其规定。
> 临时召集的常务委员会会议不适用前款规定。

[第 21 条 · 议案提交期限及例外 · 查看 Lean 形式化](山西省人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案提交期限及例外。临时召集会议不适用本条提交要求。其他会议须提交议案文本和说明，默认提前至少十日，省地方性法规另有规定时使用其规定期限。 -/
def submissionMeetsArticle21 (temporaryMeeting textSubmitted explanationSubmitted : Bool)
    (daysInAdvance : Nat) (specialDeadlineDays : Option Nat) : Prop :=
  temporaryMeeting = true ∨
    (textSubmitted = true ∧ explanationSubmitted = true ∧
      specialDeadlineDays.getD 10 ≤ daysInAdvance)

theorem ordinaryMeetingUsesSpecialDeadline {days deadline : Nat} (h : deadline ≤ days) :
    submissionMeetsArticle21 false true true days (some deadline) :=
  Or.inr ⟨rfl, rfl, h⟩

example : submissionMeetsArticle21 false true true 7 (some 7) := by
  unfold submissionMeetsArticle21
  decide

example : ¬ submissionMeetsArticle21 false true true 7 none := by
  unfold submissionMeetsArticle21
  decide

example : ¬ submissionMeetsArticle21 false true false 10 none := by
  unfold submissionMeetsArticle21
  decide

example : submissionMeetsArticle21 true false false 0 none := Or.inl rfl
```

</details>

> 第四十五条　提出质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，可以提出要求，经主任会议决定，由受质询机关再作答复。

[第 45 条 · 质询案的再次答复 · 查看 Lean 形式化](山西省人民代表大会常务委员会议事规则.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 质询案的再次答复。不满意答复的组成人员超过提出质询案的组成人员半数，且已提出要求并经主任会议决定，由受质询机关再次答复。 -/
def secondReplyRequired (proposers dissatisfied : Nat) (requested decided : Bool) : Prop :=
  dissatisfied ≤ proposers ∧ proposers < 2 * dissatisfied ∧
    requested = true ∧ decided = true

theorem exactHalfCannotTriggerSecondReply (half : Nat) :
    ¬ secondReplyRequired (2 * half) half true true := by
  intro h
  exact Nat.lt_irrefl _ h.2.1

example : secondReplyRequired 5 3 true true := by
  unfold secondReplyRequired
  decide

example : ¬ secondReplyRequired 6 3 true true := exactHalfCannotTriggerSecondReply 3

example : ¬ secondReplyRequired 5 3 true false := by
  unfold secondReplyRequired
  decide
```

</details>

### [山西省人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b)

索引公布日 2024-01-27，施行日 2024-01-27。

> 第六条　代表大会会议每年至少举行一次，一般于每年第一季度举行。会议召开的日期由省人民代表大会常务委员会（以下简称常务委员会）决定并予以公布。
> 遇有特殊情况，常务委员会可以决定提前或者推迟召开会议。提前或者推迟召开会议的日期不能在当次会议上决定的，常务委员会可以另行决定，或者授权常务委员会主任会议决定并予以公布。
> 常务委员会认为必要，或者经过五分之一以上代表提议，可以临时召开代表大会会议。

[第 6 条 · 临时召开代表大会会议的启动条件 · 查看 Lean 形式化](山西省人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时召开代表大会会议的启动条件。常委会认为必要或五分之一以上代表提议，可以临时召开会议。 -/
def specialMeetingAllowed (committeeDeemsNecessary : Bool) (proposers total : Nat) : Bool :=
  committeeDeemsNecessary || decide (total ≤ 5 * proposers)

theorem specialMeetingOfCommittee (proposers total : Nat) :
    specialMeetingAllowed true proposers total = true := by
  rfl

example : specialMeetingAllowed false 20 100 = true := by decide
example : specialMeetingAllowed false 19 100 = false := by decide
```

</details>

> 第二十九条　代表十人以上联名可以对列入会议议程的议案或者准备交付大会表决的决议草案提出书面修正案，由主席团决定是否提交代表团审议和提请全体会议表决。

[第 29 条 · 书面修正案的提出条件 · 查看 Lean 形式化](山西省人民代表大会议事规则.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面修正案的提出条件。十名以上代表联名可就已列入议程的议案或者准备交付表决的决议草案提出书面修正案。 -/
def writtenAmendmentAllowed (signers : Nat) (isWritten onAgenda readyDraftResolution : Bool) : Bool :=
  decide (10 ≤ signers) && isWritten && (onAgenda || readyDraftResolution)

theorem amendmentNeedsTen (signers : Nat) (isWritten onAgenda readyDraftResolution : Bool)
    (tooFew : signers < 10) :
    writtenAmendmentAllowed signers isWritten onAgenda readyDraftResolution = false := by
  have belowThreshold : ¬ 10 ≤ signers := Nat.not_le_of_lt tooFew
  simp [writtenAmendmentAllowed, belowThreshold]

example : writtenAmendmentAllowed 10 true false true = true := by decide
example : writtenAmendmentAllowed 11 true false false = false := by decide
```

</details>

> 第五十九条　主席团认为必要时，可以召开全体会议进行大会发言。
> 代表要求在大会全体会议上发言的，应当在会前向大会秘书处报名；临时要求发言的，应当经大会执行主席同意。
> 代表在全体会议上发言的，每人可以就同一议题发言两次，每次不超过十分钟；经大会执行主席同意，可以适当延长发言时间。

[第 59 条 · 全体会议同一议题发言的次数和时间 · 查看 Lean 形式化](山西省人民代表大会议事规则.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全体会议同一议题发言的次数和时间。同一议题每人至多发言两次，每次至多十分钟，经大会执行主席同意可以延长时间。 -/
def plenarySpeechWithinLimits
    (priorSpeeches minutes : Nat) (extensionApproved : Bool) : Bool :=
  decide (priorSpeeches < 2) && (decide (minutes ≤ 10) || extensionApproved)

theorem extensionDoesNotPermitThirdSpeech (minutes : Nat) :
    plenarySpeechWithinLimits 2 minutes true = false := by
  rfl

example : plenarySpeechWithinLimits 1 11 true = true := by decide
example : plenarySpeechWithinLimits 1 11 false = false := by decide
```

</details>

### [山西省人民防空工程建设条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e)

索引公布日 2018-09-30，施行日 2018-09-30。

> 第九条　鼓励和支持企业、事业单位、社会团体和个人以合资、合作、股份制、独资等多种形式投资建设人民防空工程。
> 人民防空工程建设项目（包括配套设施及附属工程）依法享受国防工程和社会公益性项目的有关优惠政策。

[第 9 条 · 建设项目优惠政策的适用范围 · 查看 Lean 形式化](山西省人民防空工程建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目优惠政策的适用范围。依法适用的优惠政策涵盖主体项目、配套设施和附属工程，项目归属及其他法定条件作为判断前提。 -/
inductive ProjectComponent where
  | main | supporting | ancillary | unrelated

def projectPreference (component : ProjectComponent) (qualifyingProject lawful : Bool) : Bool :=
  match component with
  | .main | .supporting | .ancillary => qualifyingProject && lawful
  | .unrelated => false

theorem ancillaryProjectPreference (component : ProjectComponent)
    (h : component = .supporting ∨ component = .ancillary) (qualifyingProject lawful : Bool) :
    projectPreference component qualifyingProject lawful = (qualifyingProject && lawful) := by
  rcases h with rfl | rfl <;> rfl

example : projectPreference .supporting true true = true := rfl
example : projectPreference .ancillary false true = false := rfl
example : projectPreference .unrelated true true = false := rfl
```

</details>

> 第二十二条　县级以上人民政府和同级军事机关，对在人民防空工程建设和管理工作中做出显著成绩的组织和个人，给予表彰和奖励。

[第 22 条 · 显著成绩的表彰和奖励 · 查看 Lean 形式化](山西省人民防空工程建设条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 显著成绩的表彰和奖励。评定对象为组织或个人，适用条件为在本条规定的建设或管理工作范围内做出显著成绩。 -/
inductive AwardRecipient where
  | organization | individual | outsideScope

def awardRequired (recipient : AwardRecipient) (withinScope significant : Bool) : Bool :=
  match recipient with
  | .organization | .individual => withinScope && significant
  | .outsideScope => false

theorem noAwardWithoutSignificantAchievement (recipient : AwardRecipient) (withinScope : Bool) :
    awardRequired recipient withinScope false = false := by
  cases recipient <;> cases withinScope <;> rfl

example : awardRequired .individual true true = true := rfl
example : awardRequired .organization true false = false := rfl
example : awardRequired .individual false true = false := rfl
```

</details>

### [山西省企业工资集体协商条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f)

索引公布日 2014-09-20，施行日 2015-01-01。

> 第六条　工资集体合同中本企业或者本区域、本行业的最低工资标准不得低于省人民政府规定的最低标准。
> 企业与职工订立的劳动合同中工资标准不得低于工资集体合同规定的标准。
> 区域或者行业已订立工资集体合同的，区域或者行业内各企业的职工方，可以与本企业协商签订补充协议。跨地区或者跨行业的企业已签订工资集体合同的，企业下属各单位的职工方，可以与本企业协商签订补充协议。补充协议中工资标准不得低于本企业或者本区域、本行业工资集体合同规定的标准。

[第 6 条 · 工资标准的三项下限 · 查看 Lean 形式化](山西省企业工资集体协商条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工资标准的三项下限。集体合同不得低于省级最低标准，适用的劳动合同与补充协议均不得低于集体合同。 -/
def WageFloors (provincial collective individual supplemental : Nat) : Prop :=
  provincial ≤ collective ∧ collective ≤ individual ∧ collective ≤ supplemental

theorem underCollectiveFails (p c i s : Nat) (h : i < c ∨ s < c) :
    ¬ WageFloors p c i s := by
  intro floors
  rcases h with hi | hs
  · exact Nat.not_le_of_gt hi floors.2.1
  · exact Nat.not_le_of_gt hs floors.2.2

example : WageFloors 1800 2000 2200 2000 := by
  unfold WageFloors
  decide
example : ¬ WageFloors 1800 2000 2200 1999 := by
  unfold WageFloors
  decide
```

</details>

> 第二十九条　工资集体合同期限一般为一年。协商双方应当在合同期满前六十日内，按照本条例规定的程序协商续签或者重新签订工资集体合同。

[第 29 条 · 期满前协商窗口 · 查看 Lean 形式化](山西省企业工资集体协商条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 期满前协商窗口。到期前六十日内按条例程序协商续签或重新签订。输入为距期满整日数，并假设已开始协商。 -/
def RenewalNegotiation (daysBeforeExpiry : Nat)
    (followsProcedure renew renegotiate : Bool) : Prop :=
  0 < daysBeforeExpiry ∧ daysBeforeExpiry ≤ 60 ∧
    followsProcedure = true ∧ (renew = true ∨ renegotiate = true)

theorem sixtyDaysQualifies (renew renegotiate : Bool)
    (h : renew = true ∨ renegotiate = true) :
    RenewalNegotiation 60 true renew renegotiate := by
  exact ⟨by decide, by decide, rfl, h⟩

example : RenewalNegotiation 60 true false true := by
  unfold RenewalNegotiation
  decide
example : ¬ RenewalNegotiation 61 true true false := by
  unfold RenewalNegotiation
  decide
```

</details>

### [山西省企业投资项目承诺制规定](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f)

索引公布日 2019-05-30，施行日 2019-07-01。

> 第十七条　企业投资项目涉及的行政事业性收费和政府性基金实行清单管理，统一收费依据、收费项目、收费标准。
> 收费清单在在线政务服务平台、省投资项目在线审批监管平台实时发布，实行动态调整。

[第 17 条 · 收费清单管理 · 查看 Lean 形式化](山西省企业投资项目承诺制规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费清单管理。行政事业性收费和政府性基金统一收费依据、项目和标准，并在两个平台实时发布、动态调整 -/
inductive ProjectCharge where
  | administrativeFee | governmentFund | other

def chargeRegisterRequired : ProjectCharge → Bool
  | .administrativeFee | .governmentFund => true
  | .other => false

def chargeRegisterCompliant (uniformBasis uniformItems uniformRates
    governmentPortalRealtime investmentPortalRealtime updated : Bool) : Bool :=
  uniformBasis && uniformItems && uniformRates &&
    governmentPortalRealtime && investmentPortalRealtime && updated

theorem covered_charge_requires_register :
    chargeRegisterRequired .administrativeFee = true ∧
    chargeRegisterRequired .governmentFund = true := by decide

example : chargeRegisterCompliant true true true true true true = true := by decide
example : chargeRegisterCompliant true true true true false true = false := by decide
```

</details>

> 第二十五条　在推进企业投资项目承诺制过程中出现工作失误，并符合下列条件的，对有关单位和个人不作负面评价，免除相关责任：
> （一）符合国家和省确定的改革方向；
> （二）决策程序合法；
> （三）勤勉尽责且未牟取私利；
> （四）及时校正工作失误，主动挽回损失、消除不良影响或者有效阻止危害结果发生。

[第 25 条 · 工作失误的评价与责任 · 查看 Lean 形式化](山西省企业投资项目承诺制规定.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作失误的评价与责任。在推进承诺制中出现工作失误，符合改革方向、程序合法、勤勉且无私利并及时校正，且达到规定的补救条件之一 -/
def mistakeRelief (inImplementation mistake reformDirection lawfulProcedure diligent
    privateGain corrected recoveredLoss removedImpact preventedHarm : Bool) : Bool :=
  inImplementation && mistake && reformDirection && lawfulProcedure && diligent &&
    !privateGain && corrected && (recoveredLoss || removedImpact || preventedHarm)

theorem preventing_harm_completes_relief_conditions (recoveredLoss removedImpact : Bool) :
    mistakeRelief true true true true true false true recoveredLoss removedImpact true =
      true := by
  simp [mistakeRelief]

example : mistakeRelief true true true true true false true false true false = true := by decide
example : mistakeRelief true true true true true true true false true false = false := by decide
```

</details>

### [山西省企业权益保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2)

索引公布日 2007-07-26。

> 第十三条　行政机关向企业收取行政事业性费用，应当具有价格主管部门颁发的收费许可证并使用财政部门统一制发的行政事业性收费票据;依法征税的应当使用税务部门统一印制的完税凭证。

[第 13 条 · 行政事业性收费的许可证与票据 · 查看 Lean 形式化](山西省企业权益保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政事业性收费的许可证与票据。向企业收取行政事业性费用须同时持有价格主管部门颁发的收费许可证和使用财政部门统一制发的收费票据 -/
def feeDocumentsSatisfied (priceAuthorityLicense financeAuthorityReceipt : Bool) : Bool :=
  priceAuthorityLicense && financeAuthorityReceipt

theorem feeDocumentsFailWithoutLicense (receipt : Bool) :
    feeDocumentsSatisfied false receipt = false := rfl

example : feeDocumentsSatisfied true true = true := rfl
example : feeDocumentsSatisfied true false = false := rfl
example : feeDocumentsSatisfied false true = false := rfl
```

</details>

> 第二十二条　企业认为行政机关及其工作人员的具体行政行为侵犯其合法权益的，可以依法向行政机关提出行政复议申请或者向人民法院提起行政诉讼;对行政机关及其工作人员违法行使行政职权，侵犯其合法权益，造成损害的，可以依法申请国家赔偿。

[第 22 条 · 企业依法申请国家赔偿的条文列举情形 · 查看 Lean 形式化](山西省企业权益保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业依法申请国家赔偿的条文列举情形。行政机关及其工作人员违法行使职权、侵犯企业合法权益并造成损害时，企业可以依法申请国家赔偿 -/
def compensationConditions (unlawfulExercise rightsInfringement damage : Bool) : Bool :=
  unlawfulExercise && rightsInfringement && damage

theorem compensationFailsWithoutDamage (unlawfulExercise rightsInfringement : Bool) :
    compensationConditions unlawfulExercise rightsInfringement false = false := by
  cases unlawfulExercise <;> cases rightsInfringement <;> rfl

example : compensationConditions true true true = true := rfl
example : compensationConditions true true false = false := rfl
example : compensationConditions false true true = false := rfl
```

</details>

### [山西省企业民主管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395)

索引公布日 2005-05-31。

> 第十五条　职工代表依法行使职权，任何组织和个人不得阻挠和打击报复。
> 职工代表自任职后，尚未履行的劳动合同期限短于其任期的，经征得职工代表同意后，劳动合同期限延长至任期届满，但任职期间有侵害职工利益的行为或者达到法定退休年龄以及国家另有规定的除外。

[第 15 条 · 第二款 · 查看 Lean 形式化](山西省企业民主管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。职工代表剩余劳动合同期限短于任期且本人同意的，无三项例外时延长至任期届满 -/
def extendRepresentativesContract (remainingContract term : Nat)
    (consents harmedWorkers reachedRetirement nationalProvision : Bool) : Bool :=
  decide (remainingContract < term) && consents &&
    !harmedWorkers && !reachedRetirement && !nationalProvision

theorem nationalProvisionBlocksExtension (remainingContract term : Nat)
    (consents harmedWorkers reachedRetirement : Bool) :
    extendRepresentativesContract remainingContract term
      consents harmedWorkers reachedRetirement true = false := by
  simp [extendRepresentativesContract]

example : extendRepresentativesContract 1 2 true false false false = true := by decide
example : extendRepresentativesContract 2 2 true false false false = false := by decide
example : extendRepresentativesContract 1 2 true true false false = false := by decide
```

</details>

> 第二十一条　职工（代表）大会应当有全体职工（代表）2/3以上出席，方可召开。会议的议案等主要文件，应当在会议召开7日前发给职工（代表），并由职工代表向职工征求意见。

[第 21 条 · 召开会议及会前程序 · 查看 Lean 形式化](山西省企业民主管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 召开会议及会前程序。至少三分之二出席，主要文件至少提前七日发给职工或职工代表，代表向职工征求意见 -/
def meetingConditions (attendees eligible noticeDays : Nat)
    (consulted : Bool) : Prop :=
  2 * eligible ≤ 3 * attendees ∧ 7 ≤ noticeDays ∧ consulted = true

theorem noticeDeadlineWithQuorum (attendees eligible noticeDays : Nat)
    (quorum : 2 * eligible ≤ 3 * attendees) :
    meetingConditions attendees eligible noticeDays true ↔ 7 ≤ noticeDays := by
  simp [meetingConditions, quorum]

example : meetingConditions 6 9 7 true := by unfold meetingConditions; decide
example : ¬ meetingConditions 5 9 7 true := by unfold meetingConditions; decide
example : ¬ meetingConditions 6 9 6 true := by unfold meetingConditions; decide
```

</details>

### [山西省企业集体合同条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8)

索引公布日 1998-11-30，施行日 1999-01-01。

> 第八条　双方可以根据实际签订综合性集体合同或单项集体合同。
> 集体合同的期限为一至三年。

[第 8 条 · 第二款 · 查看 Lean 形式化](山西省企业集体合同条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。以整年表示合同期限时，适用一至三年的闭区间 -/
def validWholeYearTerm (years : Nat) : Prop := 1 ≤ years ∧ years ≤ 3

theorem term_at_most_three {years : Nat}
    (valid : validWholeYearTerm years) : years ≤ 3 := valid.2

example : validWholeYearTerm 1 := by unfold validWholeYearTerm; decide
example : validWholeYearTerm 3 := by unfold validWholeYearTerm; decide
example : ¬ validWholeYearTerm 4 := by unfold validWholeYearTerm; decide
```

</details>

> 第十三条　企业应保证职工协商代表履行职责必要的工作时间。
> 职工协商代表在劳动合同期内，除具有《劳动法》规定的有关情形外，企业不得与其解除劳动合同。
> 企业不得对协商代表进行打击报复。
> 企业经济性裁减人员，协商代表有保留工作的优先权。

[第 13 条 · 第二款 · 查看 Lean 形式化](山西省企业集体合同条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。职工协商代表在劳动合同期内，且不存在劳动法规定的有关情形时，企业受到解除限制 -/
def dismissalRestricted (employeeRepresentative contractInForce statutoryException : Bool) :
    Bool :=
  employeeRepresentative && contractInForce && !statutoryException

theorem exception_excludes_dismissal_restriction (representative inForce : Bool) :
    dismissalRestricted representative inForce true = false := by
  cases representative <;> cases inForce <;> rfl

example : dismissalRestricted true true false = true := rfl
example : dismissalRestricted true true true = false := rfl
example : dismissalRestricted true false false = false := rfl
```

</details>

### [山西省优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232)

索引公布日 2020-01-18，施行日 2020-03-01。

> 第三十一条　全省一体化在线政务服务平台，应当为市场主体提供全流程一体化在线服务，实现网上咨询、申报、审查、办理、反馈。除法律、法规另有规定或者涉及国家秘密等情形外，政务服务事项应当纳入政务服务平台办理。
> 市场主体可以通过在线政务服务平台提交申请材料的，不再提交纸质申请材料。
> 国家统一电子印章系统制发的电子印章与实物印章具有同等法律效力。电子证照、电子证件、电子证明是市场主体取得相关资格的合法凭证，与纸质版本具有同等法律效力。

[第 31 条 · 第三十一条第二款 · 查看 Lean 形式化](山西省优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十一条第二款。市场主体能够在在线政务服务平台提交申请材料时，不再提交纸质申请材料。 -/
def paperRequestConflicts (platformAcceptsApplicationMaterials paperRequested : Bool) : Bool :=
  platformAcceptsApplicationMaterials && paperRequested

theorem paperRequestConflictsWhenPlatformAccepts (paperRequested : Bool) :
    paperRequestConflicts true paperRequested = paperRequested := rfl

example : paperRequestConflicts true true = true := rfl
example : paperRequestConflicts true false = false := rfl
example : paperRequestConflicts false true = false := rfl
```

</details>

> 第三十七条　县级以上人民政府应当通过加强信息集成共享，实现不动产登记、交易“一窗受理，并行办理”，实现不动产登记信息网上查询和现场自助查询，查封、抵押、注销登记即时办理，转移登记三日内办结，其他登记五日内办结；对企业间转让非住宅不动产转移登记设立绿色通道。

[第 37 条 · 第三十七条登记办结期限 · 查看 Lean 形式化](山西省优化营商环境条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十七条登记办结期限。对本条列举的登记类别分别判断即时、三日内或五日内办结。 -/
inductive RegistrationKind where
  | seizure | mortgage | cancellation | transfer | other

def completionTimely (kind : RegistrationKind) (immediate : Bool) (days : Nat) : Bool :=
  match kind with
  | .seizure | .mortgage | .cancellation => immediate
  | .transfer => decide (days ≤ 3)
  | .other => decide (days ≤ 5)

theorem transferDeadlineBoundary (immediate : Bool) :
    completionTimely .transfer immediate 3 = true ∧
    completionTimely .transfer immediate 4 = false := by
  exact ⟨rfl, rfl⟩

example : completionTimely .mortgage true 0 = true := rfl
example : completionTimely .cancellation false 0 = false := rfl
example : completionTimely .other false 5 = true := by decide
example : completionTimely .other false 6 = false := by decide
```

</details>

### [山西省传统村落保护条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f)

索引公布日 2021-11-25，施行日 2022-03-01。

> 第二十条　传统村落保护范围内新建、扩建、改建和修缮等建设活动，应当经乡（镇）人民政府、街道办事处初审后，按照有关规定报县（市、区）人民政府住房和城乡建设、规划主管部门同意。

[第 20 条 · 保护范围内建设活动的审批程序 · 查看 Lean 形式化](山西省传统村落保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内建设活动的审批程序。建设活动应当先经乡镇人民政府或街道办事处初审，再按规定报县级住房和城乡建设、规划主管部门同意。 -/
def satisfiesConstructionProcedure
    (inProtectedArea reviewBeforeSubmission competentApproval : Bool) : Bool :=
  !inProtectedArea || (reviewBeforeSubmission && competentApproval)

theorem approval_without_preliminary_review_insufficient :
    satisfiesConstructionProcedure true false true = false := by
  decide

example : satisfiesConstructionProcedure true true true = true := by decide
example : satisfiesConstructionProcedure true true false = false := by decide
```

</details>

> 第三十四条　村（居）民委员会可以在所有权人自愿的前提下，通过以旧换新或者产权置换等方式，保护利用闲置传统建筑。

[第 34 条 · 村（居）民委员会对闲置传统建筑的保护利用 · 查看 Lean 形式化](山西省传统村落保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村（居）民委员会对闲置传统建筑的保护利用。以旧换新或产权置换属于列举方式，适用对象为闲置传统建筑，并以所有权人自愿为前提。 -/
inductive ListedReuseMethod where
  | replaceOld
  | exchangeTitle

def mayReuseTraditionalBuilding
    (idleTraditionalBuilding ownerVoluntary : Bool)
    (_method : ListedReuseMethod) : Bool :=
  idleTraditionalBuilding && ownerVoluntary

theorem exchange_requires_owner_consent (idle : Bool) :
    mayReuseTraditionalBuilding idle false .exchangeTitle = false := by
  cases idle <;> decide

example : mayReuseTraditionalBuilding true true .replaceOld = true := by decide
example : mayReuseTraditionalBuilding false true .exchangeTitle = false := by decide
```

</details>

### [山西省体育发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf)

索引公布日 2024-09-28，施行日 2025-01-01。

> 第三十八条　设区的市、县（市、区）人民政府和有关部门根据国民经济和社会发展规划、国土空间规划，规范和引导体育产业园区、体育运动类特色小镇、体育商业综合体等建设，促进体育产业集聚发展。

[第 38 条 · 列举项目建设的规划依据 · 查看 Lean 形式化](山西省体育发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举项目建设的规划依据。有关主体规范和引导列举项目建设，须以国民经济和社会发展规划、国土空间规划为依据 -/
def article38PlanningBasis (developmentPlan spatialPlan : Bool) : Prop :=
  developmentPlan = true ∧ spatialPlan = true

theorem article38_planning_basis (developmentPlan spatialPlan : Bool)
    (h : article38PlanningBasis developmentPlan spatialPlan) : spatialPlan = true :=
  h.2

example : article38PlanningBasis true true := ⟨rfl, rfl⟩
example : ¬ article38PlanningBasis true false := by
  intro h
  cases h.2
```

</details>

> 第五十二条　县级以上人民政府体育行政部门依法对本行政区域内的体育赛事、体育经营等活动进行监督管理。
> 县级以上人民政府教育、公安、文化和旅游、卫生健康、应急管理、市场监督管理等部门，按照各自职责做好体育赛事、体育经营、学校体育等活动的相关工作。

[第 52 条 · 第一款体育赛事和体育经营的地域监督 · 查看 Lean 形式化](山西省体育发展条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款体育赛事和体育经营的地域监督。对列举活动，监督主体为县级以上人民政府体育行政部门，且活动在其行政区域内；依法监督管理 -/
def article52Oversight (countyOrAbove sportsDepartment inJurisdiction listedActivity : Bool) : Prop :=
  countyOrAbove = true ∧ sportsDepartment = true ∧ inJurisdiction = true ∧ listedActivity = true

theorem article52_local_oversight (countyOrAbove sportsDepartment listedActivity : Bool) :
    ¬ article52Oversight countyOrAbove sportsDepartment false listedActivity := by
  intro h
  cases h.2.2.1

example : article52Oversight true true true true := ⟨rfl, rfl, rfl, rfl⟩
example : ¬ article52Oversight false true true true := by
  intro h
  cases h.1
```

</details>

### [山西省体育设施条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02)

索引公布日 2010-11-26，施行日 2011-01-01。

> 第十八条　公共体育设施应当向公众开放，每周正常开放时间不得少于35个小时;在国家全民健身日应当免费向公众开放;在国家法定节假日和学校寒暑假期间，应当适当延长开放时间;对学生、老年人、残疾人、现役军人等予以免费或者优惠。

[第 18 条 · 公共体育设施开放义务 · 查看 Lean 形式化](山西省体育设施条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共体育设施开放义务。规定正常周开放时间底线及全民健身日免费、法定节假日和学校寒暑假适当延时、指定人群免费或优惠的义务 -/
structure PublicFacilityAccess where
  openToPublic : Prop
  normalWeeklyHours : Nat
  freeOnNationalFitnessDay : Prop
  suitablyExtendsOnStatutoryHolidays : Prop
  suitablyExtendsOnSchoolVacations : Prop
  freeOrDiscountedForEligibleGroups : Prop

def publicFacilityAccessCompliant (plan : PublicFacilityAccess) : Prop :=
  plan.openToPublic ∧ 35 ≤ plan.normalWeeklyHours ∧ plan.freeOnNationalFitnessDay ∧
    plan.suitablyExtendsOnStatutoryHolidays ∧ plan.suitablyExtendsOnSchoolVacations ∧
    plan.freeOrDiscountedForEligibleGroups

theorem thirtyFourHoursInsufficient (plan : PublicFacilityAccess)
    (hours : plan.normalWeeklyHours = 34) : ¬ publicFacilityAccessCompliant plan := by
  intro compliant
  have minimum := compliant.2.1
  rw [hours] at minimum
  exact (by decide : ¬ 35 ≤ 34) minimum

example : publicFacilityAccessCompliant ⟨True, 35, True, True, True, True⟩ := by
  unfold publicFacilityAccessCompliant
  decide

example : ¬ publicFacilityAccessCompliant ⟨True, 40, False, True, True, True⟩ := by
  unfold publicFacilityAccessCompliant
  decide
```

</details>

> 第十九条　有条件的国家机关、社会团体、企业事业单位可以向公众开放内部的体育设施;向公众开放的，应当采取措施避免发生事故。
> 学校应当在课余时间和节假日向学生开放体育设施，有条件的可以向公众开放;向公众开放的，县级以上人民政府应当依法为其办理有关责任保险。

[第 19 条 · 学校体育设施开放及责任保险 · 查看 Lean 形式化](山西省体育设施条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校体育设施开放及责任保险。课余时间和节假日均须向学生开放，向公众开放时须具备条件且由县级以上人民政府依法为学校办理有关责任保险 -/
def schoolFacilityAccessCompliant (openAfterClass openOnHolidays openToPublic
    meetsOpeningConditions governmentArrangedInsurance : Prop) : Prop :=
  openAfterClass ∧ openOnHolidays ∧
    (openToPublic → meetsOpeningConditions ∧ governmentArrangedInsurance)

theorem publicSchoolAccessRequiresInsurance
    {afterClass holidays toPublic conditions insured : Prop}
    (compliant : schoolFacilityAccessCompliant afterClass holidays toPublic conditions insured)
    (publicAccess : toPublic) : insured :=
  (compliant.2.2 publicAccess).2

example : schoolFacilityAccessCompliant True True False False False := by
  unfold schoolFacilityAccessCompliant
  decide

example : ¬ schoolFacilityAccessCompliant True True True True False := by
  unfold schoolFacilityAccessCompliant
  decide
```

</details>

### [山西省供热管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e)

索引公布日 2026-04-14，施行日 2026-07-01。

> 第十六条　热用户最迟应当在采暖供热期开始十五日内向供热单位或者供热单位委托的收费机构预先交纳热费。

[第 16 条 · 预交热费的期限和收款方 · 查看 Lean 形式化](山西省供热管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预交热费的期限和收款方。在采暖供热期开始后，以第十五日为期限，并限于供热单位或其委托的收费机构。 -/
inductive HeatFeeRecipient where
  | heatingProvider
  | commissionedCollector
  | other

def timelyHeatFeePayment (daysSinceStart : Nat) (recipient : HeatFeeRecipient) : Bool :=
  decide (daysSinceStart ≤ 15) &&
    match recipient with
    | .heatingProvider | .commissionedCollector => true
    | .other => false

theorem authorizedCollectionOnDayFifteen :
    timelyHeatFeePayment 15 .commissionedCollector = true := by decide

example : timelyHeatFeePayment 16 .heatingProvider = false := by decide
example : timelyHeatFeePayment 10 .other = false := by decide
example : timelyHeatFeePayment 10 .heatingProvider = true := by decide
```

</details>

> 第二十八条　设区的市、县级人民政府供热主管部门应当建立并实施供热单位服务质量评价制度，评价结果可以作为发放供热补贴的依据。

[第 28 条 · 供热服务质量评价制度的责任机关及履行要求 · 查看 Lean 形式化](山西省供热管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热服务质量评价制度的责任机关及履行要求。设区的市和县级人民政府的供热主管部门应建立并实施该评价制度。 -/
inductive HeatingAuthority where
  | cityWithDistricts
  | countyLevel
  | other

def serviceEvaluationDutyApplies (authority : HeatingAuthority) : Prop :=
  match authority with
  | .cityWithDistricts | .countyLevel => True
  | .other => False

def serviceEvaluationDutyMet (authority : HeatingAuthority)
    (established implemented : Bool) : Prop :=
  serviceEvaluationDutyApplies authority → established = true ∧ implemented = true

theorem evaluationRequiresEstablishmentAndImplementation
    (authority : HeatingAuthority) (established implemented : Bool)
    (duty : serviceEvaluationDutyApplies authority)
    (met : serviceEvaluationDutyMet authority established implemented) :
    established = true ∧ implemented = true := met duty

example : serviceEvaluationDutyMet .cityWithDistricts true true := by
  intro _
  exact ⟨rfl, rfl⟩

example : ¬ serviceEvaluationDutyMet .countyLevel true false := by
  intro met
  cases (met True.intro).2
```

</details>

### [山西省促进中小企业发展条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669446f2370e2)

索引公布日 2020-07-31，施行日 2020-10-01。

> 第一条　为了促进中小企业高质量发展，根据《中华人民共和国中小企业促进法》等法律、行政法规，结合本省实际，制定本条例。

[第 1 条 · 制定依据与目的 · 查看 Lean 形式化](山西省促进中小企业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据与目的。记录首条明示的制定目的、上位法依据和本省实际 -/
def statesDraftingRationale (seeksQualityDevelopment citesPromotionLaw reflectsProvincialContext : Bool) : Bool :=
  seeksQualityDevelopment && citesPromotionLaw && reflectsProvincialContext

theorem omittingProvincialContextLeavesRationaleIncomplete
    (seeksQualityDevelopment citesPromotionLaw : Bool) :
    statesDraftingRationale seeksQualityDevelopment citesPromotionLaw false = false := by
  cases seeksQualityDevelopment <;> cases citesPromotionLaw <;> decide

example : statesDraftingRationale true true true = true := by decide
example : statesDraftingRationale true false true = false := by decide
```

</details>

> 第四条　本省执行全国统一的市场准入负面清单制度。市场准入负面清单以外的行业、领域、业务，中小企业均可依法平等进入。

[第 4 条 · 负面清单以外的平等准入 · 查看 Lean 形式化](山西省促进中小企业发展条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 负面清单以外的平等准入。中小企业可以依法平等进入全国统一负面清单以外的行业、领域、业务 -/
def coveredByEqualAccessClause (isSME listed meetsApplicableLaw : Bool) : Bool :=
  isSME && !listed && meetsApplicableLaw

theorem listedActivityOutsideEqualAccessClause (isSME meetsApplicableLaw : Bool) :
    coveredByEqualAccessClause isSME true meetsApplicableLaw = false := by
  cases isSME <;> cases meetsApplicableLaw <;> decide

example : coveredByEqualAccessClause true false true = true := by decide
example : coveredByEqualAccessClause true false false = false := by decide
```

</details>

### [山西省促进科技成果转化条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337)

索引公布日 2019-11-29，施行日 2020-01-01。

> 第二十七条　省人民政府可以通过奖励、补助等方式，支持科技成果转化：
> （一）省内企业、研究开发机构、高等院校通过省科技成果转化公共交易服务平台转让科技成果，并在省内转化的，给予技术输出方补助；
> （二）省内企业通过省科技成果转化公共交易服务平台受让省外先进技术成果，并在省内转化、产业化的，给予该企业补助；
> （三）省内研究开发机构、高等院校以科技成果作价投资设立企业，开展后续试验、开发应用的，可以给予该企业奖励。

[第 27 条 · 第二项省内企业受让补助 · 查看 Lean 形式化](山西省促进科技成果转化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项省内企业受让补助。交易须经省科技成果转化公共交易服务平台，标的须为省外先进技术成果，且在省内转化、产业化 -/
def incomingSubsidyEligible
    (localEnterprise viaPlatform advancedExternalAcquisition localConversion localIndustrialization : Bool) :
    Prop :=
  localEnterprise = true ∧ viaPlatform = true ∧ advancedExternalAcquisition = true ∧
    localConversion = true ∧ localIndustrialization = true

theorem incomingSubsidyRequiresPlatformAndIndustrialization
    {localEnterprise viaPlatform advancedExternalAcquisition localConversion localIndustrialization : Bool}
    (h : incomingSubsidyEligible localEnterprise viaPlatform advancedExternalAcquisition
      localConversion localIndustrialization) :
    viaPlatform = true ∧ localIndustrialization = true :=
  ⟨h.2.1, h.2.2.2.2⟩

example : incomingSubsidyEligible true true true true true := by
  unfold incomingSubsidyEligible
  decide

example : ¬ incomingSubsidyEligible true true true true false := by
  unfold incomingSubsidyEligible
  decide
```

</details>

> 第三十七条　利用财政资金设立的研究开发机构、高等院校未按照本条例规定对完成职务科技成果转化做出重要贡献的人员给予奖励和报酬的，由其主管部门责令限期改正；逾期未改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 37 条 · 奖励报酬缺失后的整改与处分 · 查看 Lean 形式化](山西省促进科技成果转化条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 奖励报酬缺失后的整改与处分。对财政设立的研究开发机构、高校未依法向重要贡献人员发放奖励和报酬的，主管部门责令限期改正，逾期未改正则依法处分直接责任人员 -/
inductive RewardInstitution where
  | researchInstitute
  | higherEducation
  | other

def rewardCorrectionRequired (institution : RewardInstitution)
    (publiclyEstablished requiredRewardOrRemunerationMissing : Bool) : Bool :=
  match institution with
  | .researchInstitute | .higherEducation =>
      publiclyEstablished && requiredRewardOrRemunerationMissing
  | .other => false

def responsiblePersonnelDisciplineRequired (institution : RewardInstitution)
    (publiclyEstablished requiredRewardOrRemunerationMissing deadlineMissed : Bool) : Bool :=
  rewardCorrectionRequired institution publiclyEstablished requiredRewardOrRemunerationMissing &&
    deadlineMissed

theorem disciplineImpliesCorrectionGrounds {institution : RewardInstitution}
    {publiclyEstablished requiredRewardOrRemunerationMissing deadlineMissed : Bool}
    (h : responsiblePersonnelDisciplineRequired institution publiclyEstablished
      requiredRewardOrRemunerationMissing deadlineMissed = true) :
    rewardCorrectionRequired institution publiclyEstablished requiredRewardOrRemunerationMissing = true := by
  exact (Bool.and_eq_true_iff.mp h).1

example : responsiblePersonnelDisciplineRequired .higherEducation true true true = true := by decide
example : responsiblePersonnelDisciplineRequired .researchInstitute true true false = false := by decide
```

</details>

### [山西省促进雁门关农牧交错带发展条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f)

索引公布日 2019-11-29，施行日 2020-01-01。

> 第十五条　雁门关农牧交错带内设区的市、县（市、区）人民政府应当对适宜耕种的农田坡度以下的缓坡耕地、破碎耕地进行连片整治，达到机械耕作和规模经营条件，发展有机旱作农业，推广抗旱节水优良有机杂粮品种，建设集雨补灌、节水灌溉等设施，推广艺机一体化耕作技术，培育有机旱作农业品牌。

[第 15 条 · 带内地方政府的耕地连片整治 · 查看 Lean 形式化](山西省促进雁门关农牧交错带发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 带内地方政府的耕地连片整治。带内设区的市或县级政府对条文所列适宜耕地进行连片整治，达到机械耕作和规模经营条件。 -/
def landConsolidationOutcome (mechanizedCultivation largeScaleOperation : Bool) : Bool :=
  mechanizedCultivation && largeScaleOperation

theorem consolidatedLandSupportsBothUses (mechanizedCultivation largeScaleOperation : Bool)
    (h : landConsolidationOutcome mechanizedCultivation largeScaleOperation = true) :
    mechanizedCultivation = true ∧ largeScaleOperation = true := by
  simpa [landConsolidationOutcome] using h

example : landConsolidationOutcome true true = true := by decide
example : landConsolidationOutcome true false = false := by decide
```

</details>

> 第三十一条　省人民政府和雁门关农牧交错带内设区的市、县（市、区）人民政府应当制定并实施农业支持保护、饲草种植、草食畜养殖、畜禽良种推广、畜禽粪污资源化利用、农机购置、生态保护补贴等扶持政策。

[第 31 条 · 扶持政策义务的政府范围 · 查看 Lean 形式化](山西省促进雁门关农牧交错带发展条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扶持政策义务的政府范围。省人民政府以及交错带内设区的市、县（市、区）人民政府承担扶持政策制定和实施义务。 -/
inductive SupportGovernment where
  | provincial
  | prefectureLevelCity
  | countyLevel
  | other

def owesSupportPolicy : SupportGovernment → Bool → Bool
  | .provincial, _ => true
  | .prefectureLevelCity, inZone => inZone
  | .countyLevel, inZone => inZone
  | .other, _ => false

theorem localSupportRequiresLocationInZone (inZone : Bool)
    (h : owesSupportPolicy .prefectureLevelCity inZone = true ∨
      owesSupportPolicy .countyLevel inZone = true) : inZone = true := by
  simpa [owesSupportPolicy] using h

example : owesSupportPolicy .countyLevel true = true := by decide
example : owesSupportPolicy .prefectureLevelCity false = false := by decide
```

</details>

### [山西省保障和促进县域医疗卫生一体化办法](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864)

索引公布日 2020-11-27，施行日 2021-01-01。

> 第二十四条　乡村医生收入由基本公共卫生服务补助、基本药物专项补助、岗位补助以及承担的其他医疗卫生服务相关补助、医疗收入等组成。
> 省人民政府应当制定乡村医生岗位补助标准，建立乡村医生收入和老年退养村医生活补助定期增长机制。
> 县（市、区）人民政府在核算乡村医生补助经费时，凡按照服务人口核算的补助经费，服务人口不足800人的，按照800人补助标准核定并补足。

[第 24 条 · 第三款 · 查看 Lean 形式化](山西省保障和促进县域医疗卫生一体化办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。按服务人口核算的乡村医生补助，以800人为最低核算人数。 -/
def servicePopulationBasis (population : Nat) : Nat :=
  if population < 800 then 800 else population

theorem servicePopulationBasis_eq (population : Nat) :
    (population < 800 → servicePopulationBasis population = 800) ∧
    (800 ≤ population → servicePopulationBasis population = population) := by
  constructor
  · intro h
    simp [servicePopulationBasis, h]
  · intro h
    simp [servicePopulationBasis, Nat.not_lt.mpr h]

example : servicePopulationBasis 799 = 800 := by decide
example : servicePopulationBasis 801 = 801 := by decide
```

</details>

> 第二十六条　县级医疗集团应当在保证乡镇卫生院服务能力的前提下，在编制总量内对人员实行统一管理、使用和调配，人员编制调整情况应当报县（市、区）机构编制部门备案。

[第 26 条 · 人员统筹及编制调整备案 · 查看 Lean 形式化](山西省保障和促进县域医疗卫生一体化办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人员统筹及编制调整备案。县级医疗集团在保证乡镇卫生院服务能力并受编制总量约束的条件下统筹人员，编制调整须向县级机构编制部门备案。 -/
def staffCoordinationCompliant (capacityPreserved withinStaffLimit
    staffingChanged filedWithCountyStaffingOffice : Bool) : Bool :=
  capacityPreserved && withinStaffLimit &&
    (!staffingChanged || filedWithCountyStaffingOffice)

theorem staffCoordinationRequirements (capacityPreserved withinStaffLimit
    staffingChanged filedWithCountyStaffingOffice : Bool) :
    staffCoordinationCompliant capacityPreserved withinStaffLimit staffingChanged
      filedWithCountyStaffingOffice = true ↔
    capacityPreserved = true ∧ withinStaffLimit = true ∧
      (staffingChanged = true → filedWithCountyStaffingOffice = true) := by
  cases capacityPreserved <;> cases withinStaffLimit <;> cases staffingChanged <;>
    cases filedWithCountyStaffingOffice <;> decide

example : staffCoordinationCompliant true true true true = true := by decide
example : staffCoordinationCompliant true true true false = false := by decide
```

</details>

### [山西省信息化促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd)

索引公布日 2013-08-01，施行日 2013-10-01。

> 第十三条　省质量技术监督部门会同省信息化主管部门根据国家信息化建设标准和技术规范，制定本省信息化建设标准和技术规范并监督实施。

[第 13 条 · 地方信息化标准 · 查看 Lean 形式化](山西省信息化促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方信息化标准。制定工作由省质量技术监督部门会同省信息化主管部门进行，并以国家标准及技术规范为依据 -/
def conformsToStandardMakingRule (qualityDepartment informationDepartment
    usesNationalStandards usesNationalSpecifications : Bool) : Bool :=
  qualityDepartment && informationDepartment &&
    usesNationalStandards && usesNationalSpecifications

theorem missingNationalSpecifications (qualityDepartment informationDepartment
    usesNationalStandards : Bool) :
    conformsToStandardMakingRule qualityDepartment informationDepartment
      usesNationalStandards false = false := by
  simp [conformsToStandardMakingRule]

example : conformsToStandardMakingRule true true true true = true := by decide
example : conformsToStandardMakingRule true false true true = false := by decide
```

</details>

> 第四十九条　违反本条例规定，未取得相应资质，从事信息基础设施建设、计算机信息系统集成、信息系统工程监理等信息化服务和工程建设、监理活动的，由信息化主管部门责令限期改正，没收违法所得，并处合同标的价款百分之三的罚款。
> 违反本条例规定，建设单位将信息工程发包给不具备相应资质单位的，由信息化主管部门责令改正；有关部门对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 49 条 · 无资质从事所列活动的罚款 · 查看 Lean 形式化](山西省信息化促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无资质从事所列活动的罚款。第一款的罚款以合同标的价款的百分之三计算，以最小货币单位的一百分之一表示以避免预设舍入方式 -/
def unqualifiedFineHundredths (conductedCoveredActivity hasQualification : Bool)
    (contractPrice : Nat) : Nat :=
  if conductedCoveredActivity && !hasQualification then 3 * contractPrice else 0

theorem unqualifiedFineIncreases (contractPrice : Nat) :
    unqualifiedFineHundredths true false (contractPrice + 1) =
      unqualifiedFineHundredths true false contractPrice + 3 := by
  simp [unqualifiedFineHundredths, Nat.mul_add]

example : unqualifiedFineHundredths true false 101 = 303 := by decide
example : unqualifiedFineHundredths true true 101 = 0 := by decide
```

</details>

### [山西省全民阅读促进条例](https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d)

索引公布日 2021-05-28，施行日 2021-07-01。

> 第十条　国家机关、企业事业单位和社会团体应当设立职工书屋、图书（阅览）室或者书报刊架等，为本单位人员提供阅读服务，可以结合工作性质、特点，向公众开放。

[第 10 条 · 职工阅读服务 · 查看 Lean 形式化](山西省全民阅读促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职工阅读服务。适用单位应设置阅读载体并为本单位人员提供阅读服务，向公众开放属于可选事项。 -/
def employeeReadingService (hasStaffLibrary hasReadingRoom hasPeriodicalRack
    hasOtherReadingFacility servesStaff : Bool) : Bool :=
  (hasStaffLibrary || hasReadingRoom || hasPeriodicalRack || hasOtherReadingFacility) &&
    servesStaff

theorem employeeReadingServiceWithRack (library room other : Bool) :
    employeeReadingService library room true other true = true := by
  cases library <;> cases room <;> rfl

example : employeeReadingService false true false false true = true := by decide
example : employeeReadingService true false false false false = false := by decide
example : employeeReadingService false false false false true = false := by decide
```

</details>

> 第十七条　每年7月至9月为"书香三晋·文化山西"全民读书季。
> 新闻出版、教育、科技、农业农村、文化和旅游等有关部门，社会团体、公共图书馆、实体书店和其他阅读服务组织应当通过主题论坛、图书展览、优秀读物推介、阅读品牌展示等形式，在"书香三晋·文化山西"全民读书季，组织开展具有地方、行业特色的公益性、普惠性阅读活动。

[第 17 条 · 全民读书季活动 · 查看 Lean 形式化](山西省全民阅读促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全民读书季活动。所列组织在每年七至九月开展兼具公益性和普惠性，并具有地方或行业特色的阅读活动。 -/
def readingSeasonEvent (month : Nat) (publicInterest inclusive localFeature
    industryFeature : Bool) : Bool :=
  decide (7 ≤ month ∧ month ≤ 9) && publicInterest && inclusive &&
    (localFeature || industryFeature)

theorem industryReadingEventInSeptember (localFeature : Bool) :
    readingSeasonEvent 9 true true localFeature true = true := by
  cases localFeature <;> rfl

example : readingSeasonEvent 7 true true true false = true := by decide
example : readingSeasonEvent 10 true true true true = false := by decide
example : readingSeasonEvent 8 true false true true = false := by decide
example : readingSeasonEvent 8 true true false false = false := by decide
```

</details>

### [山西省公共图书馆条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a)

索引公布日 2025-11-26，施行日 2026-01-01。

> 第二十五条　政府设立的公共图书馆应当为读者提供文献信息咨询服务，根据自身条件为本地区企业事业单位、社会组织、公众提供专题信息咨询服务。
> 省、市级公共图书馆应当为本地区国家机关立法、决策、重要会议提供信息咨询服务。

[第 25 条 · 国家机关信息咨询服务 · 查看 Lean 形式化](山西省公共图书馆条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家机关信息咨询服务。省、市级公共图书馆为本地区国家机关的立法、决策、重要会议提供信息咨询 -/
inductive LibraryLevel where
  | provincial | municipal | other
  deriving DecidableEq

inductive ConsultationPurpose where
  | legislation | decision | importantMeeting | other
  deriving DecidableEq

def institutionalConsultationRequired (level : LibraryLevel) (localStateOrgan : Bool)
    (purpose : ConsultationPurpose) : Prop :=
  (level = .provincial ∨ level = .municipal) ∧
    localStateOrgan = true ∧
    (purpose = .legislation ∨ purpose = .decision ∨ purpose = .importantMeeting)

theorem provincialLibraryAdvisesOnImportantMeeting :
    institutionalConsultationRequired .provincial true .importantMeeting :=
  ⟨Or.inl rfl, rfl, Or.inr (Or.inr rfl)⟩

example : institutionalConsultationRequired .municipal true .legislation := by
  unfold institutionalConsultationRequired
  decide
example : ¬ institutionalConsultationRequired .municipal false .decision := by
  unfold institutionalConsultationRequired
  decide
```

</details>

> 第三十三条　公共图书馆应当向社会公开年度报告、服务范围、服务网点、开放时间、服务内容、借阅规则、收费项目及标准等内容。
> 服务网点、开放时间发生调整的，应当及时更新，并在图书馆显著位置以及网站、微信公众号等新媒体平台向社会公告。
> 因故闭馆或者更改开放时间的，除遇不可抗力外，应当提前进行公告。

[第 33 条 · 第三款提前公告 · 查看 Lean 形式化](山西省公共图书馆条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款提前公告。因故闭馆或更改开放时间时应提前公告，遇不可抗力除外 -/
def advanceNoticeRequired (closing hoursChanged forceMajeure : Bool) : Prop :=
  (closing = true ∨ hoursChanged = true) ∧ forceMajeure = false

theorem forceMajeureExceptsAdvanceNotice (closing hoursChanged : Bool) :
    ¬ advanceNoticeRequired closing hoursChanged true := by
  intro h
  have impossible : true = false := h.2
  cases impossible

example : advanceNoticeRequired false true false := by
  unfold advanceNoticeRequired
  decide
example : ¬ advanceNoticeRequired false false false := by
  unfold advanceNoticeRequired
  decide
```

</details>

### [山西省公共文化服务保障条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c)

索引公布日 2023-07-29，施行日 2023-10-01。

> 第三条　公共文化服务应当坚持社会主义先进文化前进方向，遵循政府主导、社会参与、开放共享、服务群众的原则。

[第 3 条 · 公共文化服务原则 · 查看 Lean 形式化](山西省公共文化服务保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共文化服务原则。政府主导、社会参与、开放共享和服务群众均须落实 -/
def servicePrinciples (advancedDirection governmentLed socialParticipation openSharing servesPublic : Bool) : Bool :=
  advancedDirection && governmentLed && socialParticipation && openSharing && servesPublic

theorem noComplianceWithoutOpenSharing (direction government participation publicService : Bool) :
    servicePrinciples direction government participation false publicService = false := by
  simp [servicePrinciples]

example : servicePrinciples true true true true true = true := by decide
example : servicePrinciples true true true false true = false := by decide
```

</details>

> 第七条　各级人民政府应当按照国家和本省有关标准、规定，建设下列公共文化设施，并及时公布公共文化设施目录和有关信息：
> （一）设区的市建有公共图书馆、博物馆、文化馆、美术馆、科技馆、纪念馆、体育场馆、工人文化宫、青少年宫、妇女儿童活动中心、老年人活动中心、广播电视播出传输覆盖设施、非物质文化遗产展示馆等；
> （二）县（市、区）建有公共图书馆、博物馆、文化馆、科技馆、纪念馆、体育场馆、工人文化宫、公共阅报栏、电子阅读屏、广播电视播出传输覆盖设施、非物质文化遗产展示场所等；
> （三）乡（镇）、街道、村（社区）建有基层综合性文化服务中心，完善乡镇电影放映和应急广播等设施，按照标准配置图书报刊、文体器材、数字文化服务设施，结合当地实际建设村史馆、民俗馆等乡村文化场所。
> 有条件的地区可以根据当地经济社会发展水平，建设前款规定以外的公共文化服务设施，提高设施建设标准。

[第 7 条 · 第二款的扩建选择 · 查看 Lean 形式化](山西省公共文化服务保障条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的扩建选择。有条件的地区可以建设第一款之外的设施；模型核对所建额外设施和当地经济社会发展水平两个前提 -/
def mayBuildExtraFacilities (hasCapacity outsideRequiredList matchesLocalDevelopment : Bool) : Bool :=
  hasCapacity && outsideRequiredList && matchesLocalDevelopment

theorem extraFacilitiesRequireLocalCapacity (outsideRequiredList matchesLocalDevelopment : Bool) :
    mayBuildExtraFacilities false outsideRequiredList matchesLocalDevelopment = false := by
  rfl

example : mayBuildExtraFacilities true true true = true := by decide
example : mayBuildExtraFacilities true true false = false := by decide
```

</details>

### [山西省公路条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61)

索引公布日 2012-11-29，施行日 2013-01-01。

> 第三条　县级以上人民政府应当加强对公路工作的组织领导，将公路事业的发展纳入国民经济和社会发展规划，将公路（收费公路除外）的建设、养护和公路管理机构工作经费列入财政预算，并随着本级财政收入的增长逐步增加。

[第 3 条 · 财政预算 · 查看 Lean 形式化](山西省公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算。县级以上政府将非收费公路建设和养护经费列入预算 -/
def roadBudgetRequired (countyOrAbove tollRoad : Bool) : Bool :=
  countyOrAbove && !tollRoad

theorem untolledRoadBudgetRequired (countyOrAbove tollRoad : Bool)
    (hLevel : countyOrAbove = true) (hUntolled : tollRoad = false) :
    roadBudgetRequired countyOrAbove tollRoad = true := by
  simp [roadBudgetRequired, hLevel, hUntolled]

example : roadBudgetRequired true false = true := by decide
example : roadBudgetRequired true true = false := by decide
example : roadBudgetRequired false false = false := by decide
```

</details>

> 第三十一条　专用公路用于社会公共运输的，经专用公路主管部门申请，省公路管理机构可以决定向该专用公路派驻公路管理人员，实施路政管理。

[第 31 条 · 专用公路路政管理 · 查看 Lean 形式化](山西省公路条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专用公路路政管理。专用公路用于社会公共运输时，经主管部门申请，省公路管理机构可派驻人员 -/
def mayAssignRoadManagers (publicTransport authorityApplied : Bool) : Bool :=
  publicTransport && authorityApplied

theorem noAssignmentWithoutApplication (publicTransport : Bool) :
    mayAssignRoadManagers publicTransport false = false := by
  simp [mayAssignRoadManagers]

example : mayAssignRoadManagers true true = true := by decide
example : mayAssignRoadManagers false true = false := by decide
example : mayAssignRoadManagers true false = false := by decide
```

</details>

### [山西省军事设施保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee)

索引公布日 2024-09-28，施行日 2025-01-01。

> 第五条　县级以上国防动员委员会负责组织指导协调本行政区域军事设施保护工作，建立健全工作协调机制，协调解决军事设施保护工作中的问题。
> 县级以上人民政府发展改革、工业和信息化、公安、国家安全、民政、自然资源、生态环境、住房和城乡建设、城市管理、交通运输、水行政、农业农村、商务、应急管理、行政审批服务管理和保密等有关部门在各自职责范围内，做好军事设施保护工作。
> 县级以上国防动员委员会设立办事机构，负责军事设施保护日常工作。

[第 5 条 · 第三款的一般行政职责 · 查看 Lean 形式化](山西省军事设施保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的一般行政职责。县级以上国防动员委员会设立的办事机构负责日常工作 -/
def dailyAdministrativeRemit (countyOrAbove committeeOffice : Bool) : Bool :=
  countyOrAbove && committeeOffice

theorem dailyRemitRequiresOffice (countyOrAbove committeeOffice : Bool)
    (h : dailyAdministrativeRemit countyOrAbove committeeOffice = true) :
    countyOrAbove = true ∧ committeeOffice = true := by
  cases countyOrAbove <;> cases committeeOffice <;> simp [dailyAdministrativeRemit] at *

example : dailyAdministrativeRemit true true = true := by decide
example : dailyAdministrativeRemit false true = false := by decide
example : dailyAdministrativeRemit true false = false := by decide
```

</details>

> 第八条　保护军事设施是国家机关、军队、社会组织、企业事业单位和公民的共同责任和义务。
> 禁止任何组织或者个人破坏、危害军事设施。
> 任何组织或者个人对破坏、危害军事设施的行为，都有权检举和控告。

[第 8 条 · 第三款的检举和控告权 · 查看 Lean 形式化](山西省军事设施保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的检举和控告权。行为属于该款事项时，组织和个人均可行使检举权或控告权 -/
inductive Complainant where
  | organization
  | individual

inductive ComplaintRoute where
  | report
  | accusation
deriving DecidableEq

def mayRaiseComplaint (withinSubjectMatter : Bool) (_ : Complainant)
    (route : Option ComplaintRoute) : Bool :=
  withinSubjectMatter && route.isSome

theorem bothComplaintRoutes (complainant : Complainant) :
    mayRaiseComplaint true complainant (some .report) = true ∧
    mayRaiseComplaint true complainant (some .accusation) = true := by
  cases complainant <;> decide

example : mayRaiseComplaint true .individual (some .accusation) = true := by decide
example : mayRaiseComplaint false .organization (some .report) = false := by decide
```

</details>

### [山西省农业机械化条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955)

索引公布日 2006-08-04。

> 第十五条　农业机械科研、生产等单位应当根据农业生产需要研制和开发先进、适用的农业机械产品，其产品鉴定由农业机械试验鉴定机构按照国家有关规定执行。

[第 15 条 · 农业机械产品鉴定 · 查看 Lean 形式化](山西省农业机械化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业机械产品鉴定。将鉴定机构及国家规定两项要求建模。 -/
def appraisalCompliant (testingInstitution followsNationalRules : Bool) : Bool :=
  testingInstitution && followsNationalRules

theorem appraisalNeedsNationalRules (testingInstitution : Bool) :
    appraisalCompliant testingInstitution false = false := by
  cases testingInstitution <;> decide

example : appraisalCompliant true true = true := by decide
example : appraisalCompliant true false = false := by decide
```

</details>

> 第四十条　农机安全监理人员依法执行公务时，应当佩戴标志，出示有效执法证件，文明执法，接受群众监督。

[第 40 条 · 农机安全监理人员依法执行公务 · 查看 Lean 形式化](山西省农业机械化条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农机安全监理人员依法执行公务。将佩戴标志、出示有效执法证件、文明执法和接受群众监督并列建模。 -/
def officialConductCompliant (badge validCredentials civilConduct publicOversight : Bool) : Bool :=
  badge && validCredentials && civilConduct && publicOversight

theorem officialConductNeedsCredentials (badge civilConduct publicOversight : Bool) :
    officialConductCompliant badge false civilConduct publicOversight = false := by
  cases badge <;> cases civilConduct <;> cases publicOversight <;> decide

example : officialConductCompliant true true true true = true := by decide
example : officialConductCompliant true false true true = false := by decide
```

</details>

### [山西省农产品质量安全条例](https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430)

索引公布日 2023-09-22，施行日 2024-01-01。

> 第十二条　县级以上人民政府农业农村、林业草原主管部门应当会同生态环境、自然资源主管部门对下列农产品产地进行重点监测：
> （一）作为粮食生产功能区、特色农产品优势区的；
> （二）位于城市郊区、工矿企业周边的；
> （三）位于国道、省道等重要交通干线两旁的；
> （四）其他依法需要重点监测的。

[第 12 条 · 农产品产地重点监测范围 · 查看 Lean 形式化](山西省农产品质量安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农产品产地重点监测范围。功能区、优势区、城市郊区、工矿企业周边、重要交通干线两旁或其他依法需要重点监测的产地纳入重点监测 -/
structure OriginCharacteristics where
  grainProductionZone : Bool
  specialtyAdvantageZone : Bool
  urbanOutskirts : Bool
  nearIndustrialOrMiningEnterprise : Bool
  besideMajorTransportRoute : Bool
  otherLegalGround : Bool

def requiresPriorityMonitoring (origin : OriginCharacteristics) : Bool :=
  origin.urbanOutskirts || origin.grainProductionZone || origin.specialtyAdvantageZone ||
    origin.nearIndustrialOrMiningEnterprise || origin.besideMajorTransportRoute ||
    origin.otherLegalGround

theorem urbanOutskirtsRequirePriorityMonitoring (origin : OriginCharacteristics)
    (h : origin.urbanOutskirts = true) : requiresPriorityMonitoring origin = true := by
  simp [requiresPriorityMonitoring, h]

example : requiresPriorityMonitoring ⟨false, false, false, false, false, true⟩ = true := by decide
example : requiresPriorityMonitoring ⟨false, false, false, false, false, false⟩ = false := by decide
```

</details>

> 第十六条　县级以上人民政府农业农村、林业草原主管部门应当根据本地区实际情况，制定保障农产品质量安全的生产技术要求和操作规程并组织实施，加强对农产品生产经营者的培训、指导和监督。

[第 16 条 · 主管部门的组织与服务职责 · 查看 Lean 形式化](山西省农产品质量安全条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门的组织与服务职责。农业农村及林业草原主管部门应结合本地实际制定要求与规程、组织实施，并加强对生产经营者的培训、指导和监督 -/
structure AdministrativeMeasures where
  adaptedToLocalConditions : Bool
  setsProductionRequirements : Bool
  setsOperatingRules : Bool
  organizesImplementation : Bool
  strengthensTraining : Bool
  strengthensGuidance : Bool
  strengthensSupervision : Bool

def fulfillsAdministrativeDuties (measures : AdministrativeMeasures) : Bool :=
  measures.adaptedToLocalConditions && measures.setsProductionRequirements &&
    measures.setsOperatingRules && measures.organizesImplementation &&
    measures.strengthensTraining && measures.strengthensGuidance &&
    measures.strengthensSupervision

theorem allAdministrativeElementsSuffice (m : AdministrativeMeasures)
    (hLocal : m.adaptedToLocalConditions = true)
    (hRequirements : m.setsProductionRequirements = true)
    (hRules : m.setsOperatingRules = true)
    (hImplementation : m.organizesImplementation = true)
    (hTraining : m.strengthensTraining = true)
    (hGuidance : m.strengthensGuidance = true)
    (hSupervision : m.strengthensSupervision = true) :
    fulfillsAdministrativeDuties m = true := by
  simp [fulfillsAdministrativeDuties, hLocal, hRequirements, hRules, hImplementation,
    hTraining, hGuidance, hSupervision]

example : fulfillsAdministrativeDuties ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : fulfillsAdministrativeDuties ⟨true, true, true, false, true, true, true⟩ = false := by decide
```

</details>

### [山西省农作物种子条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da)

索引公布日 2025-09-24，施行日 2025-09-24。

> 第十七条　省级审定未通过的主要农作物品种，申请人有异议的，可以向省农作物品种审定委员会申请复审。

[第 17 条 · 主要农作物品种的省级审定复审 · 查看 Lean 形式化](山西省农作物种子条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主要农作物品种的省级审定复审。申请人对未通过的省级审定有异议时，可以向省农作物品种审定委员会申请复审 -/
def mayRequestReview (passed objection : Bool) : Bool :=
  !passed && objection

theorem reviewAvailable : mayRequestReview false true = true := by decide

example : mayRequestReview true true = false := by decide
example : mayRequestReview false false = false := by decide
```

</details>

> 第二十九条　农作物种子使用者因种子质量问题与种子生产经营者发生争议的，可以与种子生产经营者协商解决，也可以依法向当地人民政府农业农村主管部门投诉、举报、申请调解，或者通过诉讼途径解决。

[第 29 条 · 农作物种子质量争议 · 查看 Lean 形式化](山西省农作物种子条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农作物种子质量争议。种子使用者因质量与生产经营者发生争议时，可以协商、依法向当地农业农村主管部门投诉举报或申请调解，或者诉讼 -/
inductive DisputeRoute where
  | negotiation | complaint | report | mediation | litigation

def routeAvailable (qualityIssue disputeWithOperator : Bool) : DisputeRoute → Bool
  | .negotiation | .complaint | .report | .mediation | .litigation =>
    qualityIssue && disputeWithOperator

theorem allQualityDisputeRoutes (route : DisputeRoute) :
    routeAvailable true true route = true := by
  cases route <;> decide

example : routeAvailable true true .mediation = true := by decide
example : routeAvailable true false .litigation = false := by decide
example : routeAvailable false true .complaint = false := by decide
```

</details>

### [山西省农民专业合作社条例](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac)

索引公布日 2020-09-30，施行日 2020-09-30。

> 第六条　农民专业合作社成员中，农民至少应当占成员总数的百分之八十。
> 国有农场、牧场、林场、渔场等企业、事业单位中实行承包经营从事农业生产经营服务的职工，依法取得农村土地承包经营权直接从事农业生产经营服务的城镇居民，以及到农村任职的高等院校毕业生，创办或者加入农民专业合作社，可以农民成员计算比例。

[第 6 条 · 农民成员比例 · 查看 Lean 形式化](山西省农民专业合作社条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农民成员比例。实际农民及依法可按农民成员计算的其他成员合计应至少达到成员总数的百分之八十。两类计数互不重叠 -/
def farmerShareSatisfied (farmers eligibleOther total : Nat) : Prop :=
  4 * total ≤ 5 * (farmers + eligibleOther)

theorem tenMemberFarmerThreshold (eligibleOther : Nat) :
    farmerShareSatisfied 6 eligibleOther 10 ↔ 2 ≤ eligibleOther := by
  unfold farmerShareSatisfied
  omega

example : farmerShareSatisfied 6 2 10 := by
  unfold farmerShareSatisfied
  decide

example : ¬ farmerShareSatisfied 6 1 10 := by
  unfold farmerShareSatisfied
  decide
```

</details>

> 第三十一条　三个以上农民专业合作社在自愿的基础上，可以出资设立农民专业合作社联合社，领取农民专业合作社联合社法人营业执照。农民专业合作社联合社的登记、生产经营以及对其指导、扶持、服务等活动，依照本条例的有关规定执行。

[第 31 条 · 联合社出资设立 · 查看 Lean 形式化](山西省农民专业合作社条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联合社出资设立。三个及以上农民专业合作社可在自愿基础上出资设立联合社 -/
def mayFundFederation (cooperatives : Nat) (voluntary : Bool) : Prop :=
  3 ≤ cooperatives ∧ voluntary = true

theorem threeCooperativesStillNeedVoluntaryConsent (voluntary : Bool) :
    mayFundFederation 3 voluntary ↔ voluntary = true := by
  simp [mayFundFederation]

example : mayFundFederation 3 true := by
  unfold mayFundFederation
  decide

example : ¬ mayFundFederation 2 true := by
  unfold mayFundFederation
  decide

example : ¬ mayFundFederation 4 false := by
  unfold mayFundFederation
  decide
```

</details>

### [山西省农民工权益保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0)

索引公布日 2007-03-30。

> 第十六条　农民工与本单位其他职工实行同工同酬。农民工工资的确定和增长与本单位其他职工同等对待。
> 农民工提供正常劳动后，当月收入除延长工作时间工资，在中班、夜班、高温、低温、井下、有毒有害等特殊工作环境、条件下的津贴，法律、法规和国家规定的福利待遇之外，不得低于当地同行业最低工资标准。
> 农民工试用期工资不得低于当地最低工资标准。

[第 16 条 · 正常劳动的月收入及试用期工资 · 查看 Lean 形式化](山西省农民工权益保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 正常劳动的月收入及试用期工资。将延时工资、特殊津贴和福利与正常劳动计薪分开，试用期另按当地最低工资标准判断。 -/
def monthlyWageMeetsFloor (ordinaryPay overtime specialAllowance benefits industryFloor : Nat) : Bool :=
  decide (industryFloor ≤ ordinaryPay + overtime + specialAllowance + benefits - (overtime + specialAllowance + benefits))

def probationWageMeetsFloor (pay localFloor : Nat) : Bool :=
  decide (localFloor ≤ pay)

theorem excludedPayDoesNotRaiseComparableWage (ordinaryPay overtime specialAllowance benefits industryFloor : Nat) :
    monthlyWageMeetsFloor ordinaryPay overtime specialAllowance benefits industryFloor =
      decide (industryFloor ≤ ordinaryPay) := by
  unfold monthlyWageMeetsFloor
  have h : ordinaryPay + overtime + specialAllowance + benefits -
      (overtime + specialAllowance + benefits) = ordinaryPay := by omega
  rw [h]

example : monthlyWageMeetsFloor 2100 300 100 50 2100 = true := by decide
example : monthlyWageMeetsFloor 2099 300 100 50 2100 = false := by decide
example : probationWageMeetsFloor 1999 2000 = false := by decide
```

</details>

> 第三十五条　用人单位与农民工建立劳动关系未依法签订劳动合同，或者劳动合同期满后存在劳动关系而未续订劳动合同的，由县级以上人民政府劳动和社会保障部门给予警告，责令限期改正;逾期不改正的，对用人单位按照未签订或者未续订劳动合同人数，每涉及1人500元的标准处以罚款。

[第 35 条 · 逾期未改正的劳动合同罚款 · 查看 Lean 形式化](山西省农民工权益保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期未改正的劳动合同罚款。人数分别计入未签和劳动关系仍存在时未续签两类，逾期未改正按每人500元计算。 -/
def contractFine (uncorrectedAfterDeadline : Bool) (unsigned unrenewed : Nat) : Nat :=
  if uncorrectedAfterDeadline then 500 * (unsigned + unrenewed) else 0

theorem noFineWhenCorrected (unsigned unrenewed : Nat) :
    contractFine false unsigned unrenewed = 0 := rfl

example : contractFine true 2 3 = 2500 := by decide
example : contractFine false 2 3 = 0 := by decide
```

</details>

### [山西省创新驱动高质量发展条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb)

索引公布日 2020-05-15，施行日 2020-07-01。

> 第九条　省人民政府应当在重点优势领域建设省实验室或者省重点实验室。
> 省实验室可以自主决策孵化企业投资，其自主设立的科技项目视同省科技计划项目，重点引进的人才团队纳入省重大人才工程。
> 符合事业单位法人条件的省实验室，可依法申请事业单位法人登记。

[第 9 条 · 省实验室建设 · 查看 Lean 形式化](山西省创新驱动高质量发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省实验室建设。重点优势领域由省人民政府建设省实验室或者省重点实验室 -/
def labConstructionSatisfied (priorityField provincialLab keyLab : Bool) : Bool :=
  !priorityField || provincialLab || keyLab

theorem priorityFieldLabRequirement (provincialLab keyLab : Bool) :
    labConstructionSatisfied true provincialLab keyLab = (provincialLab || keyLab) := rfl

example : labConstructionSatisfied true false true = true := rfl
example : labConstructionSatisfied true false false = false := rfl
```

</details>

> 第四十二条　省、设区的市人民政府可以依法发起设立或者参与设立创业投资引导基金，对投向种子期、初创期科技型企业的基金，可以分类设置不同比例的容错率，支持种子期、初创期科技型企业和具有良好市场前景的创新型项目。
> 建立健全政府性融资担保体系，支持设立融资担保基金，完善融资风险补偿机制。

[第 42 条 · 创业投资引导基金 · 查看 Lean 形式化](山西省创新驱动高质量发展条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 创业投资引导基金。省或设区的市人民政府可依法发起设立或者参与设立引导基金，并对投向种子期或初创期科技型企业的基金分类设置容错率 -/
inductive FundGovernment where
  | province | cityWithDistricts | county

def mayEstablishGuidanceFund (government : FundGovernment) (lawful : Bool) : Bool :=
  match government with
  | .province | .cityWithDistricts => lawful
  | .county => false

theorem eligibleGovernmentMayEstablishFund (lawful : Bool) :
    mayEstablishGuidanceFund .province lawful = lawful ∧
    mayEstablishGuidanceFund .cityWithDistricts lawful = lawful := ⟨rfl, rfl⟩

example : mayEstablishGuidanceFund .cityWithDistricts true = true := rfl
example : mayEstablishGuidanceFund .province false = false := rfl
example : mayEstablishGuidanceFund .county true = false := rfl
```

</details>

### [山西省制造业高质量发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686)

索引公布日 2024-03-28，施行日 2024-05-01。

> 第十七条　省人民政府及其有关部门应当建立健全产业技术创新体系，支持制造业企业、高等院校、科研机构创建制造业创新中心、企业技术中心、技术创新中心、工程研究中心、重点实验室、新型研发机构等制造业创新平台，开展重点领域关键共性技术攻关；支持国家重大科技基础设施、国家制造业创新中心、国家实验室、全国重点实验室、国家技术创新中心、国家产业创新中心等重大创新平台在本省落户或者设立分中心。
> 县级以上人民政府应当建立健全创新成果产业化管理服务机制，支持中试基地建设，承接创新成果转化落地。

[第 17 条 · 第二款县级以上人民政府的产业化措施 · 查看 Lean 形式化](山西省制造业高质量发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款县级以上人民政府的产业化措施。县级以上人民政府应建立健全创新成果产业化管理服务机制并支持中试基地建设，以承接成果转化落地 -/
inductive GovernmentLevel where
  | township
  | county
  | prefecture
  | province
  deriving DecidableEq

inductive CommercializationDuty where
  | improveManagementAndServices
  | supportPilotBaseConstruction
  deriving DecidableEq

def commercializationDuties : GovernmentLevel → List CommercializationDuty
  | .township => []
  | .county | .prefecture | .province =>
      [.improveManagementAndServices, .supportPilotBaseConstruction]

theorem countyAndProvincialGovernmentsHaveBothDuties :
    CommercializationDuty.improveManagementAndServices ∈ commercializationDuties .county ∧
    CommercializationDuty.supportPilotBaseConstruction ∈ commercializationDuties .county ∧
    CommercializationDuty.improveManagementAndServices ∈ commercializationDuties .province ∧
    CommercializationDuty.supportPilotBaseConstruction ∈ commercializationDuties .province := by
  decide

example : CommercializationDuty.supportPilotBaseConstruction ∈
    commercializationDuties .prefecture := by decide
example : CommercializationDuty.supportPilotBaseConstruction ∉
    commercializationDuties .township := by decide
```

</details>

> 第三十二条　对制造业企业依法取得的既有工业用地，改造开发后提高厂房容积率但不改变用途的，不再增缴土地价款；在现有厂区内改建、翻建厂房或者建设地下厂房的，免收城市基础设施配套费；在现有厂区内扩建、新建厂房的，减半征收城市基础设施配套费。

[第 32 条 · 既有工业用地改造的土地价款 · 查看 Lean 形式化](山西省制造业高质量发展促进条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有工业用地改造的土地价款。制造业企业依法取得的既有工业用地，改造开发后提高厂房容积率且用途不变时，不再增缴土地价款 -/
def qualifiesForNoAdditionalLandPrice
    (manufacturingEnterprise lawfulExistingIndustrialLand redeveloped increasedRatio
      useUnchanged : Bool) : Bool :=
  manufacturingEnterprise && lawfulExistingIndustrialLand && redeveloped &&
    increasedRatio && useUnchanged

theorem changedUseDefeatsLandPriceRelief
    (manufacturingEnterprise lawfulExistingIndustrialLand redeveloped increasedRatio : Bool) :
    qualifiesForNoAdditionalLandPrice manufacturingEnterprise lawfulExistingIndustrialLand
      redeveloped increasedRatio false = false := by
  simp [qualifiesForNoAdditionalLandPrice]

example : qualifiesForNoAdditionalLandPrice true true true true true = true := rfl
example : qualifiesForNoAdditionalLandPrice true true true false true = false := rfl
```

</details>

### [山西省动物防疫条例](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940)

索引公布日 2026-06-05，施行日 2026-06-05。

> 第五条　县级以上人民政府应当将下列动物防疫工作经费纳入本级预算：
> （一）动物疫病预防、监测、检测、流行病学调查、控制、净化、消灭以及应急物资储备经费；
> （二）动物疫苗冷链体系建设、维护和运行经费；
> （三）动物防疫执法经费；
> （四）动物和动物产品检疫、检测经费；
> （五）病死动物以及病害动物产品无害化处理工作经费；
> （六）指定通道的动物防疫监督检查站建设、维护和运行经费；
> （七）动物检疫证、章、标志工本费；
> （八）畜牧兽医医疗卫生津贴、村级防疫员劳务报酬；
> （九）其他动物防疫工作经费。

[第 5 条 · 人员经费的预算义务 · 查看 Lean 形式化](山西省动物防疫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人员经费的预算义务。县级以上人民政府应将畜牧兽医医疗卫生津贴及村级防疫员劳务报酬纳入本级预算 -/
def personnelBudgetSatisfied (countyOrAbove allowanceBudgeted payBudgeted : Bool) : Prop :=
  countyOrAbove = true → allowanceBudgeted = true ∧ payBudgeted = true

theorem personnelBudgetRequiresBoth (allowanceBudgeted payBudgeted : Bool)
    (satisfied : personnelBudgetSatisfied true allowanceBudgeted payBudgeted) :
    allowanceBudgeted = true ∧ payBudgeted = true := satisfied rfl

example : personnelBudgetSatisfied true true true := by
  unfold personnelBudgetSatisfied
  decide
example : ¬ personnelBudgetSatisfied true false true := by
  unfold personnelBudgetSatisfied
  decide
```

</details>

> 第二十九条　承担动物检疫职责的机构及其工作人员违反本条例规定，有下列行为之一，由本级人民政府或者农业农村主管部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
> （一）无正当理由不履行检疫职责的；
> （二）对未经检疫或者检疫不合格的动物、动物产品出具动物检疫证明、加施检疫标志，或者对检疫合格的动物、动物产品拒不出具动物检疫证明、加施检疫标志的；
> （三）对附有动物检疫证明、检疫标志的动物、动物产品重复检疫的；
> （四）从事与动物防疫有关的经营性活动，或者违法收取费用的；
> （五）跨管辖区域出具动物检疫证明的；
> （六）将检疫出证账号出借他人使用的；
> （七）倒卖动物检疫证、章、标志的；
> （八）其他未依照法律、法规履行职责的行为。

[第 29 条 · 违法收费和经营活动的行政责任 · 查看 Lean 形式化](山西省动物防疫条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法收费和经营活动的行政责任。法定责任主体从事本条禁止的经营活动或者违法收取费用的，由本级人民政府或者农业农村主管部门责令改正并通报批评 -/
def requiresCorrectionAndCriticism (coveredActor businessActivity unlawfulFee : Bool) : Bool :=
  coveredActor && (businessActivity || unlawfulFee)

theorem unlawfulFeeTriggersCorrectionAndCriticism (businessActivity : Bool) :
    requiresCorrectionAndCriticism true businessActivity true = true := by
  cases businessActivity <;> rfl

example : requiresCorrectionAndCriticism true true false = true := by decide
example : requiresCorrectionAndCriticism true false false = false := by decide
```

</details>

### [山西省劳动合同条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21)

索引公布日 2009-02-24，施行日 2010-01-01。

> 第七条　用人单位有权了解劳动者与劳动合同直接相关的健康状况、工作经历、知识技能等基本情况，核对劳动者的居民身份证或者其他有效证件，劳动者应当如实说明或者提供。
> 用人单位应当对劳动者的个人信息予以保密，除依法公开的内容外，未经劳动者本人同意，不得公开其个人信息。

[第 7 条 · 劳动者个人信息公开 · 查看 Lean 形式化](山西省劳动合同条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劳动者个人信息公开。用人单位原则上应当保密，依法公开或劳动者本人同意的内容不受本条未经同意不得公开的限制。 -/
def disclosureBarred (lawfulDisclosure workerConsents : Bool) : Prop :=
  lawfulDisclosure = false ∧ workerConsents = false

theorem disclosureBarredWithoutEitherGround {lawful consent : Bool}
    (noLawfulDisclosure : lawful = false) (noConsent : consent = false) :
    disclosureBarred lawful consent :=
  ⟨noLawfulDisclosure, noConsent⟩

example : disclosureBarred false false := by
  unfold disclosureBarred
  decide

example : ¬ disclosureBarred true false := by
  unfold disclosureBarred
  decide

example : ¬ disclosureBarred false true := by
  unfold disclosureBarred
  decide
```

</details>

> 第二十四条　协商中止履行劳动合同的，双方应当书面约定劳动合同恢复履行的期限或者条件。
> 中止履行劳动合同的期间，不计入劳动者在用人单位的工作年限。
> 中止履行劳动合同的情形消失，除劳动合同已经无法履行外，劳动合同应当恢复履行。

[第 24 条 · 劳动合同中止后的恢复 · 查看 Lean 形式化](山西省劳动合同条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劳动合同中止后的恢复。劳动合同中止履行情形消失且合同仍可履行时，应当恢复履行。 -/
def requiresResumedPerformance (groundsEnded performancePossible : Bool) : Prop :=
  groundsEnded = true ∧ performancePossible = true

theorem noResumptionDutyWhenPerformanceImpossible (groundsEnded : Bool) :
    ¬ requiresResumedPerformance groundsEnded false := by
  intro required
  have possible : false = true := required.2
  cases possible

example : requiresResumedPerformance true true := by
  unfold requiresResumedPerformance
  decide

example : ¬ requiresResumedPerformance false true := by
  unfold requiresResumedPerformance
  decide
```

</details>

### [山西省历史文化名城名镇名村保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130)

索引公布日 2017-12-01，施行日 2018-01-01。

> 第十四条　对符合本条例第十条、第十一条规定的条件而未申报省级历史文化名城、名镇、名村和街区的城市、镇、村庄，省人民政府住房城乡建设主管部门会同文物主管部门可以直接向省人民政府提出建议，由省人民政府批准公布。

[第 14 条 · 对符合条件但未申报者的直接建议 · 查看 Lean 形式化](山西省历史文化名城名镇名村保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对符合条件但未申报者的直接建议。具备所援引条文的条件且未申报时，省住房城乡建设主管部门会同省文物主管部门可直接向省人民政府提出建议 -/
def mayRecommendDirectly (meetsReferencedConditions alreadyApplied jointlyProposed : Bool) :
    Bool :=
  meetsReferencedConditions && !alreadyApplied && jointlyProposed

theorem directRecommendationRequiresNoApplication
    (meets jointlyProposed : Bool) :
    mayRecommendDirectly meets true jointlyProposed = false := by
  simp [mayRecommendDirectly]

example : mayRecommendDirectly true false true = true := by decide
example : mayRecommendDirectly true true true = false := by decide
example : mayRecommendDirectly true false false = false := by decide
```

</details>

> 第二十三条　保护规划报送审批前，应当征求有关部门、专家和公众的意见，必要时，可以举行听证，并按照国家和省有关规定进行公示。
> 编制历史文化名镇、名村保护规划除符合前款规定外，还应当征求所在地乡（镇）人民政府的意见；编制历史文化名村保护规划，还应当征求所在地村民委员会的意见。

[第 23 条 · 保护规划报批前的征求意见和公示 · 查看 Lean 形式化](山西省历史文化名城名镇名村保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护规划报批前的征求意见和公示。各类规划均须征求部门、专家、公众意见并按规定公示；名镇及名村增加乡镇政府，名村再增加村民委员会 -/
inductive PlanKind where
  | city
  | town
  | village
  | district

def baselineConsultation
    (departments experts publicOpinion notice : Bool) : Bool :=
  departments && experts && publicOpinion && notice

def consultationReady (kind : PlanKind)
    (departments experts publicOpinion notice township villageCommittee : Bool) : Bool :=
  baselineConsultation departments experts publicOpinion notice &&
    match kind with
    | .city | .district => true
    | .town => township
    | .village => township && villageCommittee

theorem villageConsultationIncludesTownRequirements
    (departments experts publicOpinion notice township villageCommittee : Bool)
    (h : consultationReady .village departments experts publicOpinion notice township
      villageCommittee = true) :
    consultationReady .town departments experts publicOpinion notice township
      villageCommittee = true := by
  simp only [consultationReady, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, h.2.1⟩

example : consultationReady .village true true true true true true = true := by decide
example : consultationReady .village true true true true true false = false := by decide
example : consultationReady .town true true true true false true = false := by decide
```

</details>

### [山西省反不正当竞争条例](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82)

索引公布日 2022-09-28，施行日 2022-12-01。

> 第十一条　监督检查部门对依据职权或者通过投诉、举报、其他部门移送、上级交办等途径发现的不正当竞争行为线索，应当予以登记并在规定时限内核查，决定是否立案。

[第 11 条 · 监督检查部门发现不正当竞争行为线索后的处理 · 查看 Lean 形式化](山西省反不正当竞争条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督检查部门发现不正当竞争行为线索后的处理。监督检查部门依据职权或者经投诉、举报、其他部门移送、上级交办等途径发现相关线索，应登记并在规定时限内核查，决定是否立案。 -/
structure Article11Response where
  registerLead : Bool
  verifyWithinDeadline : Bool
  decideWhetherToFile : Bool
  deriving DecidableEq

inductive Article11LeadSource where
  | officialAuthority
  | complaint
  | report
  | interdepartmentalTransfer
  | superiorAssignment
  | otherDiscovery
  | undiscovered

def article11Response (supervisoryInspectionDepartment unfairCompetitionLead : Bool)
    (source : Article11LeadSource) : Article11Response :=
  let discovered := match source with
    | .undiscovered => false
    | _ => true
  let applies := supervisoryInspectionDepartment && unfairCompetitionLead && discovered
  ⟨applies, applies, applies⟩

theorem transferred_lead_requires_registration_and_review :
    article11Response true true .interdepartmentalTransfer = ⟨true, true, true⟩ := rfl

example : article11Response true true .complaint = ⟨true, true, true⟩ := rfl
example : article11Response true true .undiscovered = ⟨false, false, false⟩ := rfl
example : article11Response true false .report = ⟨false, false, false⟩ := rfl
example : article11Response false true .superiorAssignment = ⟨false, false, false⟩ := rfl
```

</details>

> 第十八条　监督检查部门发现国家机关工作人员涉嫌支持、包庇不正当竞争行为的，应当将有关线索通报具有管理权限的部门，由其依法处理。

[第 18 条 · 发现国家机关工作人员涉嫌支持、包庇不正当竞争时的通报 · 查看 Lean 形式化](山西省反不正当竞争条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现国家机关工作人员涉嫌支持、包庇不正当竞争时的通报。监督检查部门发现国家机关工作人员涉嫌支持或包庇不正当竞争行为，应将有关线索通报具有管理权限的部门。 -/
def article18NotifyCompetentDepartment
    (stateOrganStaff suspectedSupport suspectedShielding : Bool) : Bool :=
  stateOrganStaff && (suspectedSupport || suspectedShielding)

theorem either_kind_of_suspicion_requires_notification :
    article18NotifyCompetentDepartment true true false = true ∧
    article18NotifyCompetentDepartment true false true = true := ⟨rfl, rfl⟩

example : article18NotifyCompetentDepartment true true true = true := rfl
example : article18NotifyCompetentDepartment true false false = false := rfl
example : article18NotifyCompetentDepartment false true true = false := rfl
```

</details>

### [山西省各级人民代表大会常务委员会专题询问办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edff742dc2)

索引公布日 2016-05-31。

> 第十条　  询问人提出的问题应当围绕询问提纲，结合应询单位职责，紧扣议题、抓住关键、明确具体，不得事先告知应询单位。

[第 10 条 · 询问内容和事先告知 · 查看 Lean 形式化](山西省各级人民代表大会常务委员会专题询问办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 询问内容和事先告知。询问须围绕提纲、结合应询单位职责、紧扣议题、抓住关键、明确具体，且问题不得事先告知应询单位 -/
structure InquiryQuestion where
  followsOutline : Prop
  reflectsRespondentDuties : Prop
  sticksToTopic : Prop
  addressesKeyPoints : Prop
  clearAndSpecific : Prop
  disclosedToRespondentInAdvance : Prop

def meetsArticle10 (question : InquiryQuestion) : Prop :=
  question.followsOutline ∧ question.reflectsRespondentDuties ∧
    question.sticksToTopic ∧ question.addressesKeyPoints ∧
    question.clearAndSpecific ∧ ¬ question.disclosedToRespondentInAdvance

theorem noncompliantAfterAdvanceDisclosure {question : InquiryQuestion}
    (disclosed : question.disclosedToRespondentInAdvance) :
    ¬ meetsArticle10 question :=
  fun complies => complies.2.2.2.2.2 disclosed

example : meetsArticle10 ⟨True, True, True, True, True, False⟩ :=
  ⟨trivial, trivial, trivial, trivial, trivial, id⟩

example : ¬ meetsArticle10 ⟨True, True, True, True, True, True⟩ :=
  noncompliantAfterAdvanceDisclosure trivial
```

</details>

> 第十一条　根据询问议题所涉及的工作，人民政府、人民法院、人民检察院有关负责人应当到会回答询问，其所属部门的主要负责人同时到会回答询问。
> 询问问题涉及多个部门的，应当由承担主要职责的部门为主答复，其他有关部门补充答复。

[第 11 条 · 跨部门问题的答复分工 · 查看 Lean 形式化](山西省各级人民代表大会常务委员会专题询问办法.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨部门问题的答复分工。询问涉及多个部门时，承担主要职责的部门主答，其他有关部门补充答复 -/
structure DepartmentalInquiry where
  involvesMultipleDepartments : Prop
  responsibleDepartmentLeadsReply : Prop
  otherRelevantDepartmentsSupplementReply : Prop

def meetsArticle11ResponseAllocation (inquiry : DepartmentalInquiry) : Prop :=
  inquiry.involvesMultipleDepartments →
    inquiry.responsibleDepartmentLeadsReply ∧
    inquiry.otherRelevantDepartmentsSupplementReply

theorem multipleDepartmentsRequireLeadAndSupplement {inquiry : DepartmentalInquiry}
    (complies : meetsArticle11ResponseAllocation inquiry)
    (multiple : inquiry.involvesMultipleDepartments) :
    inquiry.responsibleDepartmentLeadsReply ∧
    inquiry.otherRelevantDepartmentsSupplementReply :=
  complies multiple

example : meetsArticle11ResponseAllocation ⟨True, True, True⟩ :=
  fun _ => ⟨trivial, trivial⟩

example : ¬ meetsArticle11ResponseAllocation ⟨True, True, False⟩ :=
  fun complies => (multipleDepartmentsRequireLeadAndSupplement complies trivial).2
```

</details>

### [山西省各级人民代表大会常务委员会监督司法工作办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8)

索引公布日 2016-05-31。

> 第八条　各级人民代表大会内务司法委员会或者常务委员会有关工作机构应当在常务委员会听取和审议司法专项工作报告二十日前就有关事项组织调研，调研报告印发常务委员会会议。
> 调研可以采取听取专项汇报、召开座谈会、个别走访、随机抽查、实地察看、专家论证等多种形式进行。

[第 8 条 · 司法专项工作报告听取审议前的调研时限 · 查看 Lean 形式化](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 司法专项工作报告听取审议前的调研时限。以内务司法委员会或有关工作机构为适用主体，调研须在报告听取审议至少二十日前组织。 -/
def researchLeadTime (daysBefore : Nat) : Bool := decide (20 ≤ daysBefore)

theorem research_lead_time_short (daysBefore : Nat) (h : daysBefore < 20) :
    researchLeadTime daysBefore = false := by
  simp [researchLeadTime, Nat.not_le.mpr h]

example : researchLeadTime 20 = true := by decide
example : researchLeadTime 19 = false := by decide
```

</details>

> 第九条　常务委员会听取和审议司法专项工作报告后，主任会议可以决定进行满意度测评。
> 常务委员会全体组成人员过半数对司法专项工作报告不满意的，常务委员会责成报告机关限期整改并重新报告。

[第 9 条 · 满意度测评后限期整改并重新报告的触发条件 · 查看 Lean 形式化](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 满意度测评后限期整改并重新报告的触发条件。对司法专项工作报告不满意的人数超过常务委员会全体组成人员的一半。 -/
def rectificationRequired (dissatisfied total : Nat) : Bool :=
  decide (total < 2 * dissatisfied)

theorem half_does_not_trigger_rectification (dissatisfied total : Nat)
    (h : total = 2 * dissatisfied) : rectificationRequired dissatisfied total = false := by
  simp [rectificationRequired, h]

example : rectificationRequired 11 20 = true := by decide
example : rectificationRequired 10 20 = false := by decide
example : rectificationRequired 10 19 = true := by decide
```

</details>

> 第十一条　常务委员会对属于其职权范围内涉及司法工作的重大事项，需要作出决定、决议，但有关重大事实不清的，可以依据有关法律、法规的规定组织特定问题调查委员会。
> 特定问题调查委员会应当向常务委员会提出调查报告，作为常务委员会作出相应决议、决定和处理意见的依据。

[第 11 条 · 组成特定问题调查委员会的条内情形 · 查看 Lean 形式化](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组成特定问题调查委员会的条内情形。涉及司法工作的重大事项属于常委会职权范围，需要作出决定或决议，且有关重大事实不清。 -/
def investigationCondition (withinPowers majorJudicialMatter decisionNeeded factsUnclear : Bool) :
    Bool := withinPowers && majorJudicialMatter && decisionNeeded && factsUnclear

theorem investigation_requires_unclear_material_facts
    (withinPowers majorJudicialMatter decisionNeeded : Bool) :
    investigationCondition withinPowers majorJudicialMatter decisionNeeded false = false := by
  simp [investigationCondition]

example : investigationCondition true true true true = true := by decide
example : investigationCondition false true true true = false := by decide
example : investigationCondition true true true false = false := by decide
```

</details>

> 第十八条　常务委员会监督司法工作情况应当通过公报、网络、报刊、广播、电视、新闻发布会等途径向社会公开，接受人大代表和社会各界的监督，但涉及国家机密、商业秘密、个人隐私和其他不宜公开的事项除外。

[第 18 条 · 司法工作监督情况的公开义务与例外 · 查看 Lean 形式化](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 司法工作监督情况的公开义务与例外。公开义务排除涉及国家机密、商业秘密、个人隐私和其他不宜公开的事项。 -/
def disclosureRequired (stateSecret tradeSecret privacy otherwiseUnsuitable : Bool) : Bool :=
  !(stateSecret || tradeSecret || privacy || otherwiseUnsuitable)

theorem disclosure_exceptions_remove_duty (stateSecret tradeSecret privacy otherwiseUnsuitable : Bool)
    (h : (stateSecret || tradeSecret || privacy || otherwiseUnsuitable) = true) :
    disclosureRequired stateSecret tradeSecret privacy otherwiseUnsuitable = false := by
  simp [disclosureRequired, h]

example : disclosureRequired false false false false = true := by decide
example : disclosureRequired false true false false = false := by decide
example : disclosureRequired false false false true = false := by decide
```

</details>

### [山西省各级人民代表大会常务委员会规范性文件备案审查条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d)

索引公布日 2024-07-26，施行日 2024-10-01。

> 第三条　本条例所称规范性文件，是指本省行政区域内有关国家机关依照法定权限和程序制定的，涉及公民、法人和其他组织权利、义务，具有普遍约束力，可以反复适用的文件。
> 制定机关内部的工作制度、机构编制、工作分工、任务分解、人事任免、奖惩、请示、报告等不具有普遍约束力的文件，不属于本条例所称的规范性文件。

[第 3 条 · 规范性文件的认定 · 查看 Lean 形式化](山西省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规范性文件的认定。模型分别记录本省有关国家机关制定、法定权限与程序、涉及权利义务、普遍约束力及反复适用。 -/
def normativeDocument
    (regionalAuthority lawfulAuthority lawfulProcedure affectsRightsOrDuties
      generallyBinding repeatedlyApplicable : Bool) : Bool :=
  regionalAuthority && lawfulAuthority && lawfulProcedure && affectsRightsOrDuties &&
    generallyBinding && repeatedlyApplicable

theorem lacksGeneralBinding_excluded
    (regionalAuthority lawfulAuthority lawfulProcedure affectsRightsOrDuties
      repeatedlyApplicable : Bool) :
    normativeDocument regionalAuthority lawfulAuthority lawfulProcedure
      affectsRightsOrDuties false repeatedlyApplicable = false := by
  simp [normativeDocument]

example : normativeDocument true true true true true true = true := by decide
example : normativeDocument true true true true true false = false := by decide
```

</details>

> 第三十五条　经审查认为，规范性文件存在本条例第二十二条、第二十三条所列情形，需要予以纠正的，备案审查工作机构在提出书面审查意见前，可以与制定机关沟通，要求制定机关及时修改或者废止。制定机关同意对规范性文件进行修改或者废止，并书面提出明确处理计划和时限的，审查中止。

[第 35 条 · 沟通纠正阶段的审查中止 · 查看 Lean 形式化](山西省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沟通纠正阶段的审查中止。在本条的沟通纠正阶段，制定机关同意修改或废止，并书面提出明确处理计划和时限，审查中止。 -/
def suspensionUnderArticle35
    (agreesToAmend agreesToRepeal writtenClearPlan writtenDeadline : Bool) : Bool :=
  (agreesToAmend || agreesToRepeal) && writtenClearPlan && writtenDeadline

theorem noWrittenPlan_noSuspension
    (agreesToAmend agreesToRepeal writtenDeadline : Bool) :
    suspensionUnderArticle35 agreesToAmend agreesToRepeal false writtenDeadline = false := by
  simp [suspensionUnderArticle35]

example : suspensionUnderArticle35 false true true true = true := by decide
example : suspensionUnderArticle35 true false true false = false := by decide
```

</details>

### [山西省各级人民代表大会选举实施细则](https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346)

索引公布日 2025-06-04，施行日 2025-06-04。

> 第十七条　选区的大小，按照每一选区选一至三名代表划分。
> 本行政区域内各选区的每一位代表所代表的人口数应当大体相等。

[第 17 条 · 每一选区应选代表数 · 查看 Lean 形式化](山西省各级人民代表大会选举实施细则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 每一选区应选代表数。每区的应选名额下界为一，上界为三 -/
def districtSeatRange (seats : Nat) : Prop :=
  1 ≤ seats ∧ seats ≤ 3

theorem districtSeats_fourOutOfRange {seats : Nat}
    (h : districtSeatRange seats) (atMaximum : seats = 3) :
    ¬ districtSeatRange (seats + 1) := by
  subst seats
  unfold districtSeatRange
  decide

example : districtSeatRange 1 := by
  unfold districtSeatRange
  decide

example : ¬ districtSeatRange 0 := by
  unfold districtSeatRange
  decide
```

</details>

> 第三十四条　各政党、各人民团体或者选民、代表十人以上联名推荐的代表候选人，都应当列入代表候选人名单，选举委员会或人民代表大会主席团及任何个人，都不得调换或者增减。

[第 34 条 · 候选人名单的推荐路径 · 查看 Lean 形式化](山西省各级人民代表大会选举实施细则.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 候选人名单的推荐路径。政党或人民团体推荐，或者由十名以上选民或代表联名推荐的，应列入候选人名单 -/
def requiredCandidateListing (recommendedByParty recommendedByPeopleGroup : Bool)
    (qualifiedJointRecommenders : Nat) : Prop :=
  recommendedByParty = true ∨ recommendedByPeopleGroup = true ∨ 10 ≤ qualifiedJointRecommenders

theorem candidateList_jointThreshold :
    ¬ requiredCandidateListing false false 9 ∧ requiredCandidateListing false false 10 := by
  unfold requiredCandidateListing
  decide

example : requiredCandidateListing false true 0 := by
  unfold requiredCandidateListing
  decide

example : ¬ requiredCandidateListing false false 8 := by
  unfold requiredCandidateListing
  decide
```

</details>

### [山西省哲学社会科学普及条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4)

索引公布日 2019-03-22，施行日 2019-06-01。

> 第二十二条　各级人民政府可以通过购买服务、项目补贴或者奖励等方式，支持社会组织和个人开展哲学社会科学普及活动。
> 鼓励社会组织和个人依法设立哲学社会科学普及基金会，或者依法采用捐赠、投资等形式支持哲学社会科学普及活动。

[第 22 条 · 各级人民政府支持社会组织和个人开展哲学社会科学普及活动 · 查看 Lean 形式化](山西省哲学社会科学普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级人民政府支持社会组织和个人开展哲学社会科学普及活动。对符合条款主体及活动范围的情形，购买服务、项目补贴和奖励是所列的可选支持方式 -/
inductive SupportRecipient
  | socialOrganization | individual | other
  deriving DecidableEq

inductive ListedSupportMethod
  | servicePurchase | projectSubsidy | award
  deriving DecidableEq

def listedGovernmentSupport (recipient : SupportRecipient) (outreach : Bool)
    (_method : ListedSupportMethod) : Bool :=
  match recipient with
  | .socialOrganization | .individual => outreach
  | .other => false

theorem listedSupportRequiresEligibleOutreach
    (recipient : SupportRecipient) (outreach : Bool) (method : ListedSupportMethod) :
    listedGovernmentSupport recipient outreach method = true ↔
      (recipient = .socialOrganization ∨ recipient = .individual) ∧ outreach = true := by
  cases recipient <;> cases outreach <;> cases method <;> decide

example : listedGovernmentSupport .individual true .award = true := by decide
example : listedGovernmentSupport .socialOrganization false .projectSubsidy = false := by decide
example : listedGovernmentSupport .other true .servicePurchase = false := by decide
```

</details>

> 第二十五条　哲学社会科学普及经费和捐赠款物应当专项使用，任何组织和个人不得侵占、截留、挪用。

[第 25 条 · 哲学社会科学普及经费和捐赠款物 · 查看 Lean 形式化](山西省哲学社会科学普及条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 哲学社会科学普及经费和捐赠款物。经费和捐赠款物须专项使用，并分别禁止侵占、截留和挪用 -/
def dedicatedFundUse (earmarked misappropriated withheld diverted : Bool) : Bool :=
  earmarked && !misappropriated && !withheld && !diverted

theorem fundUseRequirements (e m w d : Bool) :
    dedicatedFundUse e m w d = true ↔
      e = true ∧ m = false ∧ w = false ∧ d = false := by
  cases e <;> cases m <;> cases w <;> cases d <;> decide

example : dedicatedFundUse true false false false = true := by decide
example : dedicatedFundUse false false false false = false := by decide
example : dedicatedFundUse true false true false = false := by decide
```

</details>

### [山西省国有土地上房屋征收与补偿条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193)

索引公布日 2015-09-24。

> 第十七条　设区的市、县（市、区）人民政府在作出房屋征收决定后，应当对被征收人给予以下补偿：
> （一）被征收房屋价值的补偿；
> （二）因征收房屋造成搬迁的补偿；
> （三）因征收房屋造成临时安置的补偿；
> （四）因征收房屋造成的停产停业损失的补偿。
> 对被征收房屋价值的补偿，不得低于房屋征收决定公告之日与被征收房屋的区位、用途、权属性质、规模、建筑结构等类似房地产的市场价格。

[第 17 条 · 被征收房屋价值补偿下限 · 查看 Lean 形式化](山西省国有土地上房屋征收与补偿条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 被征收房屋价值补偿下限。征收决定作出后，房屋价值补偿不得低于公告当日类似房地产的市场价格。 -/
def valueCompensationFloor (decisionMade : Bool) (compensation comparableMarketPrice : Nat) : Prop :=
  decisionMade = true → comparableMarketPrice ≤ compensation

theorem belowMarketFailsAfterDecision {compensation market : Nat} (h : compensation < market) :
    ¬ valueCompensationFloor true compensation market :=
  fun compliant => Nat.not_le_of_lt h (compliant rfl)

example : valueCompensationFloor true 100 100 := by
  unfold valueCompensationFloor
  decide

example : ¬ valueCompensationFloor true 99 100 := by
  unfold valueCompensationFloor
  decide
```

</details>

> 第二十二条　被征收人在等待期房安置过渡期间，房屋征收部门应当支付其自搬迁之月起至用于产权调换房屋交付后六个月内的临时安置补助费。非因被征收人原因延长过渡期限的，还应当自逾期之月起按照设区的市、县（市、区）人民政府公布标准的二倍支付临时安置补助费，并逐年按照一定比例递增，但是因自然灾害等不可抗力因素延长过渡期限的除外。

[第 22 条 · 期房安置逾期补助 · 查看 Lean 形式化](山西省国有土地上房屋征收与补偿条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 期房安置逾期补助。从逾期之月起，非因被征收人原因且非不可抗力延长时，适用二倍起算标准，并逐年按一定比例递增。模型仅计算逾期起算月的档位。 -/
def overdueDoubleRate (overdue claimantCaused forceMajeure : Bool) : Bool :=
  overdue && !claimantCaused && !forceMajeure

def initialOverdueAllowance (standard : Nat) (overdue claimantCaused forceMajeure : Bool) : Nat :=
  if overdueDoubleRate overdue claimantCaused forceMajeure then 2 * standard else standard

theorem forceMajeureExcludesDoubleRate (standard : Nat) :
    initialOverdueAllowance standard true false true = standard := rfl

example : initialOverdueAllowance 100 true false false = 200 := rfl

example : initialOverdueAllowance 100 true true false = 100 := rfl
```

</details>

### [山西省土地整治条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076)

索引公布日 2014-05-29，施行日 2014-10-01。

> 第九条　除土地权利人自筹资金以外，使用其他民间资本进行土地整治的，县（市、区）人民政府国土资源主管部门应当公告土地整治项目要求、双方权利义务等事项，通过公开、竞争等方式确定项目实施人，并签订合同。

[第 9 条 · 其他民间资本土地整治的实施人确定 · 查看 Lean 形式化](山西省土地整治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他民间资本土地整治的实施人确定。其他民间资本项目适用公告、公开竞争等方式确定实施人及签约要求。土地权利人自筹项目属于本条例外。 -/
def privateProjectProcess (ownerFunded otherPrivateCapital announced
    publiclySelected signed : Bool) : Bool :=
  !(otherPrivateCapital && !ownerFunded) || (announced && publiclySelected && signed)

theorem private_project_without_contract_fails (announced publiclySelected : Bool) :
    privateProjectProcess false true announced publiclySelected false = false := by
  simp [privateProjectProcess]

example : privateProjectProcess false true true true true = true := by decide
example : privateProjectProcess false true false true true = false := by decide
example : privateProjectProcess true false false false false = true := by decide
```

</details>

> 第三十一条　使用设区的市、县（市、区）耕地开垦费整治土地形成的新增耕地指标，经设区的市人民政府国土资源主管部门同意，可以通过有偿方式流转。

[第 31 条 · 新增耕地指标有偿流转 · 查看 Lean 形式化](山西省土地整治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新增耕地指标有偿流转。用设区的市或县级耕地开垦费整治形成的新增耕地指标，经设区的市人民政府国土资源主管部门同意，可以有偿流转。 -/
def article31AllowsPaidTransfer
    (newQuota cityFee countyFee municipalConsent : Bool) : Bool :=
  newQuota && (cityFee || countyFee) && municipalConsent

theorem consent_required_for_paid_transfer (newQuota cityFee countyFee : Bool) :
    article31AllowsPaidTransfer newQuota cityFee countyFee false = false := by
  simp [article31AllowsPaidTransfer]

example : article31AllowsPaidTransfer true false true true = true := by decide
example : article31AllowsPaidTransfer true true false false = false := by decide
```

</details>

### [山西省土壤污染防治条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385)

索引公布日 2019-11-29，施行日 2020-01-01。

> 第二十八条　建设用地地块有下列情形之一的，土地使用权人应当按照规定进行土壤污染状况调查:
> （一）用途拟变更为住宅、公共管理与公共服务用地的；
> （二）用途拟变更为食品加工储存用地或者农用地的；
> （三）土壤污染重点监管单位生产经营用地用途拟变更或者土地使用权拟收回、转让的；
> （四）焦化、钢铁、化工、煤焦油加工、火力发电、燃气生产和供应、垃圾焚烧、有色金属矿采选、有色金属冶炼、电镀、制革、铅蓄电池、农药等企业关停、搬迁的；
> （五）垃圾填埋场、污泥处置场、危险废物填埋场等关闭或者封场的;
> （六）土壤污染状况普查、详查和监测、现场检查表明有土壤污染风险的；
> （七）法律法规规定的其他情形。

[第 28 条 · 建设用地调查义务第一至七项 · 查看 Lean 形式化](山西省土壤污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设用地调查义务第一至七项。建设用地出现任一列明情形，土地使用权人应当按规定进行土壤污染状况调查。 -/
def investigationRequired (constructionLand residentialOrPublicUse foodOrAgriculturalUse
    regulatedSiteDisposition listedEnterpriseShutdownOrMove listedFacilityClosure
    documentedRisk otherLegalTrigger : Bool) : Bool :=
  constructionLand &&
    (residentialOrPublicUse || foodOrAgriculturalUse || regulatedSiteDisposition ||
      listedEnterpriseShutdownOrMove || listedFacilityClosure || documentedRisk || otherLegalTrigger)

theorem documentedRiskRequiresInvestigation (residentialOrPublicUse foodOrAgriculturalUse
    regulatedSiteDisposition listedEnterpriseShutdownOrMove listedFacilityClosure otherLegalTrigger : Bool) :
    investigationRequired true residentialOrPublicUse foodOrAgriculturalUse
      regulatedSiteDisposition listedEnterpriseShutdownOrMove listedFacilityClosure true
      otherLegalTrigger = true := by
  simp [investigationRequired]

example : investigationRequired true false true false false false false false = true := rfl
example : investigationRequired true false false false false false false false = false := rfl
example : investigationRequired false true false false false false false false = false := rfl
```

</details>

> 第三十八条　生态环境主管部门及其环境执法机构和其他负有土壤污染防治监督管理职责的部门，有权对从事可能造成土壤污染活动的企业事业单位和其他生产经营者进行现场检查、取样，要求被检查者提供有关资料、就有关问题作出说明。

[第 38 条 · 土壤污染防治现场监督权限 · 查看 Lean 形式化](山西省土壤污染防治条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土壤污染防治现场监督权限。生态环境主管部门及其环境执法机构和其他负有相应监督管理职责的部门，可以对从事可能造成土壤污染活动的法定对象现场检查、取样，并要求提供资料或作出说明。 -/
def mayExerciseSoilOversight (environmentDepartment environmentalEnforcement otherResponsibleDepartment
    enterpriseOrInstitution otherOperator possiblyPollutingActivity : Bool) : Bool :=
  (environmentDepartment || environmentalEnforcement || otherResponsibleDepartment) &&
    (enterpriseOrInstitution || otherOperator) && possiblyPollutingActivity

theorem soilOversightRequiresApplicableScope (department enforcement otherDepartment institution operator activity : Bool)
    (h : mayExerciseSoilOversight department enforcement otherDepartment institution operator activity = true) :
    (department || enforcement || otherDepartment) = true ∧
      (institution || operator) = true ∧ activity = true := by
  simp [mayExerciseSoilOversight] at h ⊢
  exact ⟨h.1.1, h.1.2, h.2⟩

example : mayExerciseSoilOversight false true false false true true = true := rfl
example : mayExerciseSoilOversight false false false true false true = false := rfl
example : mayExerciseSoilOversight true false false true false false = false := rfl
```

</details>

### [山西省地方志工作条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c)

索引公布日 2011-05-27。

> 第七条　省编纂的地方志书应当报省人民政府批准出版;设区的市编纂的地方志书应当报省地方志办公室审查验收后，由本级人民政府批准出版;县（市、区）编纂的地方志书应当报设区的市人民政府负责地方志工作的机构审查验收，并经省地方志办公室审核后，由本级人民政府批准出版。
> 从事乡（镇）志、村志编纂活动的，应当接受县级以上人民政府负责地方志工作的机构的指导;从事部门志、行业志、专门志编纂活动的，应当接受本级人民政府负责地方志工作的机构的指导。

[第 7 条 · 县（市、区）编纂的地方志书出版 · 查看 Lean 形式化](山西省地方志工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县（市、区）编纂的地方志书出版。设区的市人民政府负责地方志工作的机构须审查验收，省地方志办公室须审核，并由县级人民政府批准出版 -/
def countyGazettePublicationRequirementsMet
    (cityGazetteAgencyAccepted provincialGazetteOfficeReviewed countyGovernmentApproved : Bool) : Bool :=
  cityGazetteAgencyAccepted && provincialGazetteOfficeReviewed && countyGovernmentApproved

theorem countyGazetteRequiresProvincialReview (reviewed : Bool) :
    countyGazettePublicationRequirementsMet true reviewed true = true ↔ reviewed = true := by
  cases reviewed <;> decide

example : countyGazettePublicationRequirementsMet true true true = true := by decide
example : countyGazettePublicationRequirementsMet true false true = false := by decide
example : countyGazettePublicationRequirementsMet false true true = false := by decide
```

</details>

> 第十条　本省行政区域内的公共图书馆、国家档案馆、国有博物馆为地方志编纂工作提供资料，不得收取费用，但法律法规另有规定的除外。
> 地方志出版后应当向提供资料的国家档案馆、公共图书馆、国有博物馆无偿提供馆藏书。

[第 10 条 · 三类场馆提供地方志编纂资料时的收费限制 · 查看 Lean 形式化](山西省地方志工作条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类场馆提供地方志编纂资料时的收费限制。省内公共图书馆、国家档案馆、国有博物馆为地方志编纂提供资料时应免收费，但法律法规另有规定的除外 -/
inductive GazetteMaterialProvider where
  | publicLibrary | stateArchive | stateOwnedMuseum | other

def gazetteMaterialsFeeProhibited (provider : GazetteMaterialProvider)
    (inProvince suppliesCompilationMaterials otherLegalProvision : Bool) : Bool :=
  match provider with
  | .publicLibrary | .stateArchive | .stateOwnedMuseum =>
    inProvince && suppliesCompilationMaterials && !otherLegalProvision
  | .other => false

theorem gazetteMaterialsFeeBanSubjectToLegalException
    (provider : GazetteMaterialProvider) (inProvince suppliesCompilationMaterials : Bool) :
    gazetteMaterialsFeeProhibited provider inProvince suppliesCompilationMaterials true = false := by
  cases provider <;> simp [gazetteMaterialsFeeProhibited]

example : gazetteMaterialsFeeProhibited .stateOwnedMuseum true true false = true := by decide
example : gazetteMaterialsFeeProhibited .publicLibrary true true true = false := by decide
example : gazetteMaterialsFeeProhibited .stateArchive false true false = false := by decide
```

</details>

### [山西省地方病防治条例](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff)

索引公布日 2023-09-22，施行日 2023-12-01。

> 第十七条　社区卫生服务中心（站）、乡镇卫生院和村卫生室应当配合做好线索调查、信息录入、建立档案、地方病患者健康管理和开展健康教育等工作，并按照国家规定将大骨节病、氟骨症和克山病等地方病患者纳入家庭医生签约服务管理。
> 城市二级以上医院和县级医疗集团应当做好地方病患者诊断治疗、信息报告工作，并对基层医疗卫生机构进行技术指导和培训。

[第 17 条 · 基层机构的信息录入与建档协作 · 查看 Lean 形式化](山西省地方病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层机构的信息录入与建档协作。社区卫生服务中心（站）、乡镇卫生院和村卫生室均应配合做好信息录入和建立档案，本模型只覆盖两项行政协作事项 -/
inductive RecordInstitution where
  | communityHealthCenterOrStation
  | townshipHealthCenter
  | villageClinic
  | other

def localRecordDutiesMet (institution : RecordInstitution)
    (assistedEntry assistedFiling : Bool) : Bool :=
  match institution with
  | .communityHealthCenterOrStation | .townshipHealthCenter | .villageClinic =>
      assistedEntry && assistedFiling
  | .other => true

theorem entryAloneDoesNotMeetRecordDuties :
    localRecordDutiesMet .communityHealthCenterOrStation true false = false ∧
    localRecordDutiesMet .townshipHealthCenter true false = false ∧
    localRecordDutiesMet .villageClinic true false = false := by decide

example : localRecordDutiesMet .villageClinic true true = true := by decide
example : localRecordDutiesMet .townshipHealthCenter false true = false := by decide
```

</details>

> 第二十条　地方病防治工作中监测、健康教育等适宜由社会力量承接的公共卫生服务事项，可以采用政府购买服务等方式，保障防治工作正常开展。

[第 20 条 · 政府购买公共卫生服务的适用事项 · 查看 Lean 形式化](山西省地方病防治条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府购买公共卫生服务的适用事项。本款允许政府购买地方病防治工作中适宜由社会力量承接的公共卫生服务 -/
def mayPurchaseUnderArticle20 (withinEndemicDiseaseWork publicHealthService
    suitableForSocialProviders : Bool) : Bool :=
  withinEndemicDiseaseWork && publicHealthService && suitableForSocialProviders

theorem unsuitableServiceFailsPurchaseConditions
    (withinEndemicDiseaseWork publicHealthService : Bool) :
    mayPurchaseUnderArticle20 withinEndemicDiseaseWork publicHealthService false = false := by
  simp [mayPurchaseUnderArticle20]

example : mayPurchaseUnderArticle20 true true true = true := by decide
example : mayPurchaseUnderArticle20 true false true = false := by decide
```

</details>

### [山西省地方立法条例](https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4)

索引公布日 2023-05-26，施行日 2023-05-26。

> 第八条　地方立法应当遵循立法法确立的基本原则；防止不适当地强调地方和部门利益，避免不合理地规定公民、法人、其他组织的义务和国家机关的权力；除规范机构编制的专项法规外，不得规定机构设置、人员编制等内容。
> 制定法规、规章，应当从实际出发，突出地方特色；内容应当明确、具体，具有针对性和可操作性；对上位法已经明确规定的内容，一般不作重复性规定。

[第 8 条 · 地方立法中的机构设置与人员编制规定 · 查看 Lean 形式化](山西省地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方立法中的机构设置与人员编制规定。只有规范机构编制的专项法规可以免于本条对该类内容的禁止 -/
def meetsInstitutionalContentRestriction
    (specialStaffingRegulation setsInstitutions setsStaffing : Bool) : Bool :=
  specialStaffingRegulation || !(setsInstitutions || setsStaffing)

theorem institutionalSetupOutsideSpecialRegulation (setsStaffing : Bool) :
    meetsInstitutionalContentRestriction false true setsStaffing = false := by
  cases setsStaffing <;> decide

example : meetsInstitutionalContentRestriction true true true = true := by decide
example : meetsInstitutionalContentRestriction false false true = false := by decide
example : meetsInstitutionalContentRestriction false false false = true := by decide
```

</details>

> 第四十五条　法规案经两次常务委员会会议审议，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，可以暂不交付表决，交法制委员会进一步审议，并交有关专门委员会审议或者常务委员会有关工作机构研究。

[第 45 条 · 两次审议后仍有重大问题的法规案 · 查看 Lean 形式化](山西省地方立法条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两次审议后仍有重大问题的法规案。主任会议提出并经联组会议或者全体会议同意，可以暂不交付表决 -/
def mayDeferVote
    (twoReviews majorIssueNeedsStudy chairsProposed jointGroupAgreed plenaryAgreed : Bool) : Bool :=
  twoReviews && majorIssueNeedsStudy && chairsProposed && (jointGroupAgreed || plenaryAgreed)

theorem proposalWithoutMeetingConsentInsufficient :
    mayDeferVote true true true false false = false := by decide

example : mayDeferVote true true true true false = true := by decide
example : mayDeferVote true true true false true = true := by decide
example : mayDeferVote true true false true true = false := by decide
```

</details>

### [山西省地质灾害防治条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58)

索引公布日 2011-12-01。

> 第九条　编制地质灾害易发区的城市和镇总体规划、乡规划、村庄规划，应当对规划区进行地质灾害危险性评估。

[第 9 条 · 地质灾害易发区内规定种类的规划编制 · 查看 Lean 形式化](山西省地质灾害防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地质灾害易发区内规定种类的规划编制。易发区与规划种类同时满足时，必须对规划区进行地质灾害危险性评估。 -/
inductive PlanKind where
  | cityMaster | townMaster | township | village | other

def requiresHazardAssessment (proneArea : Bool) (kind : PlanKind) : Bool :=
  proneArea && match kind with
  | .cityMaster | .townMaster | .township | .village => true
  | .other => false

theorem villagePlanInProneAreaRequiresAssessment :
    requiresHazardAssessment true .village = true := by decide

example : requiresHazardAssessment true .townMaster = true := by decide
example : requiresHazardAssessment false .cityMaster = false := by decide
example : requiresHazardAssessment true .other = false := by decide
```

</details>

> 第二十七条　县级人民政府或者其委托的乡（镇）人民政府、街道办事处应当事先与避让搬迁的村（居）民签订搬迁安置协议，就搬迁安置补助金额、安置用房面积、搬迁过渡方式和过渡期限、村民原有宅基地的处置、解决争议的方法等作出明确约定。

[第 27 条 · 避让搬迁居民与县级政府或受委托机关之间的搬迁安置协议 · 查看 Lean 形式化](山西省地质灾害防治条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 避让搬迁居民与县级政府或受委托机关之间的搬迁安置协议。要求由规定主体事先签约，并逐项检查条文明列的安置约定。 -/
inductive ResettlementOffice where
  | county | townshipOrTown | subdistrict | other

def canSignResettlementAgreement (office : ResettlementOffice) (delegated : Bool) : Bool :=
  match office with
  | .county => true
  | .townshipOrTown | .subdistrict => delegated
  | .other => false

structure ResettlementAgreement where
  office : ResettlementOffice
  delegated : Bool
  signedInAdvance : Bool
  subsidyAmount : Bool
  housingArea : Bool
  transitionMethod : Bool
  transitionDuration : Bool
  villageHomesteadDisposition : Bool
  disputeMethod : Bool

def meetsResettlementRequirements (a : ResettlementAgreement) (villageHomesteadApplies : Bool) : Bool :=
  canSignResettlementAgreement a.office a.delegated &&
    a.signedInAdvance && a.subsidyAmount && a.housingArea &&
    a.transitionMethod && a.transitionDuration &&
    (!villageHomesteadApplies || a.villageHomesteadDisposition) && a.disputeMethod

theorem missingDisputeMethodFails (a : ResettlementAgreement) (applies : Bool)
    (missing : a.disputeMethod = false) :
    meetsResettlementRequirements a applies = false := by
  simp [meetsResettlementRequirements, missing]

example : meetsResettlementRequirements
    ⟨.subdistrict, true, true, true, true, true, true, false, true⟩ false = true := by decide
example : meetsResettlementRequirements
    ⟨.subdistrict, true, true, true, true, true, true, false, true⟩ true = false := by decide
example : meetsResettlementRequirements
    ⟨.townshipOrTown, false, true, true, true, true, true, true, true⟩ true = false := by decide
```

</details>

### [山西省城乡垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587)

索引公布日 2023-11-30，施行日 2024-01-01。

> 第十九条　生活垃圾分类投放实行管理责任人制度。管理责任人按照下列规定确定：
> （一）国家机关、企业事业单位、社会团体等单位的办公和生产经营场所，本单位或者其委托的物业服务企业为管理责任人；
> （二）道路、公园、广场、机场、客运站以及旅游景区、公共文化服务设施、商场等公共场所，管理单位或者其委托的物业服务企业为管理责任人；
> （三）住宅小区，物业服务企业或者其他管理人为管理责任人。
> 按照前款规定无法确定管理责任人的，由所在地乡（镇）人民政府、街道办事处管理或者由其确定管理责任人。

[第 19 条 · 管理责任人无法确定时的兜底 · 查看 Lean 形式化](山西省城乡垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理责任人无法确定时的兜底。按场所责任主体规则无法确定管理责任人时，所在地乡镇政府或街道办可直接管理或确定责任人 -/
inductive ManagerResolution where
  | existingManager
  | directLocalManagement
  | designatedByLocalAuthority
  deriving DecidableEq

def resolveManager (identified designated : Bool) : ManagerResolution :=
  if identified then .existingManager
  else if designated then .designatedByLocalAuthority
  else .directLocalManagement

theorem identifiedManagerIsRetained (designated : Bool) :
    resolveManager true designated = .existingManager := rfl

example : resolveManager false false = .directLocalManagement := rfl
example : resolveManager false true = .designatedByLocalAuthority := rfl
example : resolveManager true true ≠ .designatedByLocalAuthority := by decide
```

</details>

> 第四十一条　县（市、区）人民政府农村垃圾管理部门，应当根据农村生活垃圾产生量与存放点污染防治能力等确定农村生活垃圾运输频次。有条件的乡镇，农村生活垃圾应当每日收集、清运。

[第 41 条 · 有条件乡镇每日收集、清运义务 · 查看 Lean 形式化](山西省城乡垃圾管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有条件乡镇每日收集、清运义务。对有条件的乡镇检查农村生活垃圾是否同时每日收集和每日清运 -/
def meetsDailyDuty (eligible dailyCollection dailyRemoval : Bool) : Bool :=
  !eligible || (dailyCollection && dailyRemoval)

theorem dailyCollectionAloneIsInsufficient :
    meetsDailyDuty true true false = false := rfl

example : meetsDailyDuty true true true = true := rfl
example : meetsDailyDuty true false true = false := rfl
example : meetsDailyDuty false false false = true := rfl
```

</details>

### [山西省城乡居民补充养老保险条例](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6)

索引公布日 2020-11-27，施行日 2021-01-01。

> 第七条　对无子女或者子女无赡养能力，且未纳入低保、特困人员救助范围的六十五周岁以上的低收入参保人，省人民政府应当提高其待遇补贴，保障年收入在政府发布的低收入标准之上。

[第 7 条 · 特定低收入参保人的待遇补贴 · 查看 Lean 形式化](山西省城乡居民补充养老保险条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定低收入参保人的待遇补贴。六十五周岁以上且未纳入低保、特困人员救助范围的低收入参保人，须无子女或子女无赡养能力，方触发提高待遇补贴的义务 -/
def mustRaiseBenefitSubsidy (age : Nat) (lowIncomeInsured hasChildren
    childrenCanSupport inMinimumIncomeAssistance inHardshipAssistance : Bool) : Bool :=
  decide (65 ≤ age) && lowIncomeInsured && (!hasChildren || !childrenCanSupport) &&
    !inMinimumIncomeAssistance && !inHardshipAssistance

theorem age65QualifiesOnlyOutsideBothAssistancePrograms (minimumIncome hardship : Bool) :
    mustRaiseBenefitSubsidy 65 true true false minimumIncome hardship =
      (!minimumIncome && !hardship) := by
  cases minimumIncome <;> cases hardship <;> rfl

example : mustRaiseBenefitSubsidy 65 true false false false false = true := rfl
example : mustRaiseBenefitSubsidy 64 true false false false false = false := rfl
example : mustRaiseBenefitSubsidy 70 true true true false false = false := rfl
example : mustRaiseBenefitSubsidy 70 true true false true false = false := rfl
```

</details>

> 第十七条　参保人在领取保险待遇期间死亡的，保险待遇从次月起停止支付。
> 参保人个人账户余额可以依法继承。

[第 17 条 · 待遇领取期间死亡后的支付 · 查看 Lean 形式化](山西省城乡居民补充养老保险条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 待遇领取期间死亡后的支付。参保人在领取期间死亡时，死亡次月起停止支付。月份以连续月序号表示 -/
def mustStopPayments (diedWhileReceiving : Bool) (deathMonth paymentMonth : Nat) : Bool :=
  diedWhileReceiving && decide (deathMonth + 1 ≤ paymentMonth)

theorem cessationStartsMonthAfterDeath (deathMonth : Nat) :
    mustStopPayments true deathMonth deathMonth = false ∧
    mustStopPayments true deathMonth (deathMonth + 1) = true := by
  simp [mustStopPayments, Nat.not_succ_le_self]

example : mustStopPayments true 12 13 = true := rfl
example : mustStopPayments true 12 12 = false := rfl
example : mustStopPayments false 12 13 = false := rfl
```

</details>

### [山西省城乡环境综合治理条例](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7)

索引公布日 2020-05-15，施行日 2020-05-15。

> 第九条　城乡环境综合治理规划应当以城乡规划为依据，与土地利用总体规划、生态环境功能区规划、历史文化保护规划等相衔接，与城市生态修复、城市修补规划和城市设计相协调，划定特色风貌分区，体现文化特色。

[第 9 条 · 城乡环境综合治理规划 · 查看 Lean 形式化](山西省城乡环境综合治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡环境综合治理规划。规划以城乡规划为依据，与相关规划衔接，与城市修复、修补规划和城市设计协调，并划定特色风貌分区、体现文化特色。 -/
def environmentalPlanComplies
    (basedOnUrbanRuralPlan linkedToRelevantPlans coordinatedWithCityPlansAndDesign
      designatesCharacterZones reflectsCulturalFeatures : Bool) : Bool :=
  basedOnUrbanRuralPlan && linkedToRelevantPlans && coordinatedWithCityPlansAndDesign &&
    designatesCharacterZones && reflectsCulturalFeatures

theorem planningRequiresCharacterZoningAndCulture (zones culture : Bool) :
    environmentalPlanComplies true true true zones culture = true ↔
      zones = true ∧ culture = true := by
  cases zones <;> cases culture <;> decide

example : environmentalPlanComplies true true true true true = true := by decide
example : environmentalPlanComplies true true true true false = false := by decide
example : environmentalPlanComplies true false true true true = false := by decide
```

</details>

> 第三十七条　城乡水域水体应当保持清洁；水域堤岸应当绿化美化；桥梁、管道、闸门、亲水平台等附属设施应当整洁完好。

[第 37 条 · 城乡水域、堤岸与附属设施 · 查看 Lean 形式化](山西省城乡环境综合治理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡水域、堤岸与附属设施。水域水体保持清洁，堤岸应绿化美化，附属设施应整洁完好。 -/
def watersideComplies (waterClean banksLandscaped facilitiesTidy facilitiesIntact : Bool) : Bool :=
  waterClean && banksLandscaped && facilitiesTidy && facilitiesIntact

theorem watersideFacilitiesNeedTidinessAndGoodRepair (tidy intact : Bool) :
    watersideComplies true true tidy intact = true ↔ tidy = true ∧ intact = true := by
  cases tidy <;> cases intact <;> decide

example : watersideComplies true true true true = true := by decide
example : watersideComplies true true false true = false := by decide
example : watersideComplies true true true false = false := by decide
```

</details>

### [山西省城市供水和节约用水管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f)

索引公布日 2024-09-28，施行日 2024-09-28。

> 第十四条　自建设施对外供水的单位，由县级以上人民政府城市供水主管部门统一安排供水计划。

[第 14 条 · 自建设施对外供水单位纳入供水计划的条件与主管主体 · 查看 Lean 形式化](山西省城市供水和节约用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自建设施对外供水单位纳入供水计划的条件与主管主体。单位以自建设施对外供水时，由县级以上人民政府城市供水主管部门统一安排供水计划。 -/
def fallsUnderUnifiedWaterSupplyPlan (selfBuiltFacility suppliesOutside
    authorityAtOrAboveCounty isUrbanWaterAuthority : Bool) : Bool :=
  selfBuiltFacility && suppliesOutside && authorityAtOrAboveCounty && isUrbanWaterAuthority

theorem externalSupplyRequired (selfBuilt county waterAuthority : Bool) :
    fallsUnderUnifiedWaterSupplyPlan selfBuilt false county waterAuthority = false := by
  simp [fallsUnderUnifiedWaterSupplyPlan]

example : fallsUnderUnifiedWaterSupplyPlan true true true true = true := by decide
example : fallsUnderUnifiedWaterSupplyPlan true true false true = false := by decide
example : fallsUnderUnifiedWaterSupplyPlan true false true true = false := by decide
```

</details>

> 第三十九条　县级以上人民政府城市供水主管部门可以委托符合行政处罚法规定条件的单位行使本条例规定的行政处罚权。

[第 39 条 · 城市供水主管部门委托行使条例规定的行政处罚权 · 查看 Lean 形式化](山西省城市供水和节约用水管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市供水主管部门委托行使条例规定的行政处罚权。委托机关为县级以上人民政府城市供水主管部门，受托单位须符合法定条件，委托权力限于本条例规定的行政处罚权。法定受托条件以参数表示。 -/
def article39PermitsDelegation (atOrAboveCounty isUrbanWaterAuthority
    eligibleEntity penaltyUnderRegulation : Bool) : Bool :=
  atOrAboveCounty && isUrbanWaterAuthority && eligibleEntity && penaltyUnderRegulation

theorem ineligibleEntityCannotReceiveDelegation (county waterAuthority covered : Bool) :
    article39PermitsDelegation county waterAuthority false covered = false := by
  simp [article39PermitsDelegation]

example : article39PermitsDelegation true true true true = true := by decide
example : article39PermitsDelegation true true false true = false := by decide
example : article39PermitsDelegation true true true false = false := by decide
```

</details>

### [山西省城市房地产交易管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e)

索引公布日 2002-12-02。

> 第十条　下列房地产，不得转让:
> （一）不符合本条例第十一条规定条件的;
> （二）未依法登记领取权属证书的;
> （三）权属有争议的;
> （四）共有房地产，未经其他共有人书面同意的;
> （五）依法收回土地使用权的;
> （六）司法机关和行政机关依法裁定、决定查封或者以其他形式限制房地产权利的;
> （七）法律、行政法规规定禁止转让的其他情形。

[第 10 条 · 禁止转让的情形 · 查看 Lean 形式化](山西省城市房地产交易管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止转让的情形。任一项法定情形成立即不得转让，共有房地产欠缺其他共有人书面同意属于其中一项。 -/
def barsRealEstateTransfer
    (meetsArticle11 registeredWithTitle titleDisputed jointlyOwned writtenConsent : Bool)
    (landUseRightRecovered rightsRestricted otherLegalProhibition : Bool) : Bool :=
  !meetsArticle11 || !registeredWithTitle || titleDisputed || (jointlyOwned && !writtenConsent)
    || landUseRightRecovered || rightsRestricted || otherLegalProhibition

theorem missingWrittenConsentBarsTransfer :
    barsRealEstateTransfer true true false true false false false false = true := by decide

example : barsRealEstateTransfer true true false true true false false false = false := by decide
example : barsRealEstateTransfer true true false false false false true false = true := by decide
example : barsRealEstateTransfer true true false false false false false false = false := by decide
```

</details>

> 第二十七条　以房地产设定抵押权的，应当由具备房地产价格评估资质的中介服务机构评估其价值，但抵押人和抵押权人另有约定的除外。

[第 27 条 · 房地产抵押的价值评估 · 查看 Lean 形式化](山西省城市房地产交易管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房地产抵押的价值评估。设定房地产抵押权原则上须由具备房地产价格评估资质的中介机构评估，抵押双方另有约定时适用例外。 -/
def requiresQualifiedRealEstateAppraisal (createsRealEstateMortgage partiesOtherwiseAgree : Bool) : Bool :=
  createsRealEstateMortgage && !partiesOtherwiseAgree

theorem agreementExceptsAppraisal : requiresQualifiedRealEstateAppraisal true true = false := by decide

example : requiresQualifiedRealEstateAppraisal true false = true := by decide
example : requiresQualifiedRealEstateAppraisal false false = false := by decide
```

</details>

### [山西省城市更新条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c)

索引公布日 2026-04-14，施行日 2026-05-01。

> 第十五条　列入历史文化街区、不可移动文物、历史建筑、工业遗产、古树名木等保护名录的历史文化资源，应当按照有关法律、法规和经批准的保护规划实施保护。
> 对未列入保护名录的老城区、老街区、建（构）筑物、历史环境要素等历史文化资源，应当在城市更新专项规划、片区策划中明确相应的保护措施。

[第 15 条 · 城市更新中的历史文化资源保护 · 查看 Lean 形式化](山西省城市更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市更新中的历史文化资源保护。列入名录的资源依照有关法律法规及经批准的保护规划实施保护，未列入名录的资源在专项规划、片区策划中明确相应保护措施 -/
def article15Protection (listed compliesWithLaw followsApprovedPlan
    specifiedInSpecialPlan specifiedInAreaPlan : Bool) : Bool :=
  if listed then compliesWithLaw && followsApprovedPlan
  else specifiedInSpecialPlan && specifiedInAreaPlan

theorem article15ListedResourceRequirements (area special : Bool) :
    article15Protection true true false special area = false := rfl

example : article15Protection false false false true true = true := rfl
example : article15Protection false true true true false = false := rfl
```

</details>

> 第二十条　城市更新项目应当按照以下规定确定实施主体：
> （一）涉及单一物业权利人的，由物业权利人自行确定实施主体；
> （二）涉及两个以上物业权利人的，通过协商或者表决的方式确定实施主体；
> （三）涉及公共利益确需实施的城市更新项目，无法依据前两项规定确定实施主体的，由设区的市、县级人民政府充分征询物业权利人、利害关系人意见，依法确定实施主体，并通过政府门户网站公示。

[第 20 条 · 城市更新中政府依法确定项目实施主体的分支 · 查看 Lean 形式化](山西省城市更新条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市更新中政府依法确定项目实施主体的分支。公共利益确需实施且无法通过权利人自行确定、协商或表决确定时，政府须充分征询权利人、利害关系人意见，依法确定并在政府门户网站公示 -/
def article20GovernmentRoute (necessaryForPublicInterest ownerRouteAvailable
    ownersConsulted interestedPartiesConsulted lawfullyDetermined publishedOnPortal : Bool) : Bool :=
  necessaryForPublicInterest && !ownerRouteAvailable && ownersConsulted &&
    interestedPartiesConsulted && lawfullyDetermined && publishedOnPortal

theorem article20OwnerRouteBarsGovernmentRoute (necessary owners parties lawful published : Bool) :
    article20GovernmentRoute necessary true owners parties lawful published = false := by
  cases necessary <;> rfl

example : article20GovernmentRoute true false true true true true = true := rfl
example : article20GovernmentRoute true false true false true true = false := rfl
```

</details>

### [山西省外商投资企业工会条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a)

索引公布日 1997-07-30，施行日 1997-07-30。

> 第十二条　外商投资企业职工人数在二百人以上的，配备专职工会工作人员;不足二百人的，根据工作需要配备专职或兼职工会工作人员。

[第 12 条 · 专职及兼职工会工作人员配备 · 查看 Lean 形式化](山西省外商投资企业工会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专职及兼职工会工作人员配备。职工达到二百人的外商投资企业须配备专职工会工作人员。不足二百人的，根据工作需要配备专职或兼职人员。 -/
def unionStaffingMeetsArticle12 (employees : Nat)
    (workRequiresStaff fullTimeAssigned partTimeAssigned : Bool) : Prop :=
  if 200 ≤ employees then fullTimeAssigned = true
  else workRequiresStaff = false ∨ fullTimeAssigned = true ∨ partTimeAssigned = true

theorem partTimeAloneFailsAtThreshold {employees : Nat} (h : 200 ≤ employees) :
    ¬ unionStaffingMeetsArticle12 employees true false true := by
  simp [unionStaffingMeetsArticle12, h]

example : unionStaffingMeetsArticle12 199 true false true := by
  unfold unionStaffingMeetsArticle12
  decide

example : unionStaffingMeetsArticle12 200 true true false := by
  unfold unionStaffingMeetsArticle12
  decide

example : ¬ unionStaffingMeetsArticle12 200 true false true :=
  partTimeAloneFailsAtThreshold (Nat.le_refl 200)
```

</details>

> 第三十五条　外商投资企业工会组织职工开展活动，一般应当在生产时间以外进行;特殊情况需要占用生产时间的，应当事先征得企业的同意。
> 经企业同意参加工会活动的职工和企业工会兼职工作人员的工资、奖金及各种津贴，由企业照发，其他待遇不受影响。

[第 35 条 · 占用生产时间开展工会活动 · 查看 Lean 形式化](山西省外商投资企业工会条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 占用生产时间开展工会活动。一般在生产时间以外组织活动。特殊情况需要占用生产时间时，须事先征得企业同意。 -/
def unionActivitySchedulingMeetsArticle35
    (usesProductionTime specialNeed priorEnterpriseConsent : Bool) : Prop :=
  usesProductionTime = false ∨ (specialNeed = true ∧ priorEnterpriseConsent = true)

theorem productionTimeNeedsBothConditions {specialNeed priorEnterpriseConsent : Bool}
    (h : unionActivitySchedulingMeetsArticle35 true specialNeed priorEnterpriseConsent) :
    specialNeed = true ∧ priorEnterpriseConsent = true := by
  simpa [unionActivitySchedulingMeetsArticle35] using h

example : unionActivitySchedulingMeetsArticle35 true true true := by
  unfold unionActivitySchedulingMeetsArticle35
  decide

example : unionActivitySchedulingMeetsArticle35 false false false := by
  unfold unionActivitySchedulingMeetsArticle35
  decide

example : ¬ unionActivitySchedulingMeetsArticle35 true true false := by
  unfold unionActivitySchedulingMeetsArticle35
  decide
```

</details>

### [山西省外来投资促进条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659)

索引公布日 2021-11-25，施行日 2022-01-01。

> 第二十条　供水、供电、供热、供气、排水与污水处理、通信、邮政等公共服务机构，应当向外来投资者提供安全、方便、快捷、稳定和价格合理的公共服务。

[第 20 条 · 外来投资者公共服务标准 · 查看 Lean 形式化](山西省外来投资促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外来投资者公共服务标准。公共服务机构向外来投资者提供服务时应同时满足安全、方便、快捷、稳定及价格合理五项要求。 -/
def investmentPublicServiceCompliant
    (safe convenient prompt stable reasonablyPriced : Bool) : Bool :=
  safe && convenient && prompt && stable && reasonablyPriced

theorem unreasonablePriceFailsServiceDuty (safe convenient prompt stable : Bool) :
    investmentPublicServiceCompliant safe convenient prompt stable false = false := by
  simp [investmentPublicServiceCompliant]

example : investmentPublicServiceCompliant true true true true true = true := rfl
example : investmentPublicServiceCompliant true true true true false = false := rfl
example : investmentPublicServiceCompliant true false true true true = false := rfl
```

</details>

### [山西省大数据发展应用促进条例](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd)

索引公布日 2020-05-15，施行日 2020-07-01。

> 第二十三条　县级以上人民政府应当支持和促进大数据产业园区配套建设可再生能源发电和大型储能项目，形成园区并网型微电网，实现"源-网-荷-储"一体化运营；主动协调解决配电网规划、建设等问题，完善道路、管网、市政等配套基础设施建设。

[第 23 条 · 园区配套建设与政府协调 · 查看 Lean 形式化](山西省大数据发展应用促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园区配套建设与政府协调。模型记录县级以上人民政府对两类配套项目的支持促进、配电网协调及配套基础设施完善。 -/
def ParkSupport (countyOrAbove renewable storage gridCoordination infrastructure : Bool) :
    Prop :=
  countyOrAbove = true →
    renewable = true ∧ storage = true ∧ gridCoordination = true ∧ infrastructure = true

theorem coordinationRequired (renewable storage infrastructure : Bool) :
    ¬ ParkSupport true renewable storage false infrastructure := by
  intro h
  have coordination := (h rfl).2.2.1
  cases coordination

example : ParkSupport true true true true true := by
  unfold ParkSupport
  decide
example : ¬ ParkSupport true true true false true := by
  unfold ParkSupport
  decide
```

</details>

> 第三十二条　数据采集、存储、开发、应用、服务、管理等单位应当按照国家网络安全等级保护、关键信息基础设施保护制度的要求，落实相关安全保护制度、标准和技术措施等。
> 产生、使用数据的程序、软件、系统和平台，在开发阶段应当进行安全可控修复手段的检测，保障数据的安全。

[第 32 条 · 单位行政义务与开发阶段要求 · 查看 Lean 形式化](山西省大数据发展应用促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位行政义务与开发阶段要求。模型仅记录单位是否从事所列数据活动、制度是否落实，以及开发阶段检测是否完成。 -/
def DataCompliance (coveredUnit relevantDevelopment implementsRequirements
    completesReview : Bool) : Prop :=
  (coveredUnit = true → implementsRequirements = true) ∧
    (relevantDevelopment = true → completesReview = true)

theorem bothDutiesApply (requirements review : Bool)
    (h : DataCompliance true true requirements review) :
    requirements = true ∧ review = true :=
  ⟨h.1 rfl, h.2 rfl⟩

example : DataCompliance true false true false := by
  unfold DataCompliance
  decide
example : ¬ DataCompliance true true true false := by
  unfold DataCompliance
  decide
```

</details>

### [山西省大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67)

索引公布日 2018-11-30，施行日 2019-01-01。

> 第十四条　县级以上人民政府在控制重点大气污染物排放总量的前提下，按照有利于总量减少的原则，对重点大气污染物排放总量控制指标实行排污权交易。

[第 14 条 · 排污权交易 · 查看 Lean 形式化](山西省大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排污权交易。县级以上政府在控制重点大气污染物排放总量的前提下，按有利于总量减少的原则实行总量指标交易 -/
def quotaTradingConditions (countyLevelOrAbove keyPollutantQuota totalControlled
    favorsReduction : Bool) : Bool :=
  countyLevelOrAbove && keyPollutantQuota && totalControlled && favorsReduction

theorem trade_requires_total_emission_control
    (countyLevelOrAbove keyPollutantQuota favorsReduction : Bool) :
    quotaTradingConditions countyLevelOrAbove keyPollutantQuota false favorsReduction =
      false := by
  simp [quotaTradingConditions]

example : quotaTradingConditions true true true true = true := by decide
example : quotaTradingConditions true true true false = false := by decide
```

</details>

> 第十八条　有下列情形之一的，省人民政府生态环境主管部门应当会同有关部门约谈所在地设区的市人民政府或者县（市、区）人民政府主要负责人，约谈情况应当向社会公开。
> （一）未完成国家和省确定的大气环境质量目标的；
> （二）大气污染物排放量超过总量控制指标的；
> （三）发生重大大气环境污染事故的；
> （四）执行国家和省环境保护政策和工作部署不力，致使本地区大气环境问题突出的；
> （五）未完成环境保护督查整改任务的。
> 有前款（一）（二）项情形之一的，还应当暂停审批该地区新增重点大气污染物排放总量的建设项目环境影响评价文件。

[第 18 条 · 公开约谈和暂停审批 · 查看 Lean 形式化](山西省大气污染防治条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公开约谈和暂停审批。五类情形均触发公开约谈，其中目标未达或总量超标还触发指定环评文件暂停审批 -/
def pauseAddedEmissionAssessment (goalUnmet exceedsQuota : Bool) : Bool :=
  goalUnmet || exceedsQuota

def publicInterviewRequired (goalUnmet exceedsQuota majorAccident weakImplementation
    rectificationIncomplete : Bool) : Bool :=
  pauseAddedEmissionAssessment goalUnmet exceedsQuota ||
    majorAccident || weakImplementation || rectificationIncomplete

theorem approval_pause_implies_public_interview
    (goalUnmet exceedsQuota majorAccident weakImplementation rectificationIncomplete : Bool)
    (h : pauseAddedEmissionAssessment goalUnmet exceedsQuota = true) :
    publicInterviewRequired goalUnmet exceedsQuota majorAccident weakImplementation
      rectificationIncomplete = true := by
  simp [publicInterviewRequired, h]

example : publicInterviewRequired false false true false false = true := by decide
example : publicInterviewRequired false false false false false = false := by decide
example : pauseAddedEmissionAssessment false false = false := by decide
example : pauseAddedEmissionAssessment false true = true := by decide
```

</details>

### [山西省女职工劳动保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084)

索引公布日 2015-07-30。

> 第二十四条　用人单位违反本条例规定，侵害女职工合法权益的，经县级以上人民政府人力资源社会保障行政部门责令改正逾期不改的，由其记入社会保障守法诚信档案并向社会公布。

[第 24 条 · 责令改正逾期未改后的诚信档案与公布 · 查看 Lean 形式化](山西省女职工劳动保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正逾期未改后的诚信档案与公布。用人单位违反条例并侵害女职工权益，经县级以上人社行政部门责令改正且逾期不改的，由该部门记入诚信档案并向社会公布 -/
def recordAndPublishConditions
    (violatesRegulation infringesRights qualifyingCorrectionOrder uncorrectedAfterDeadline : Bool) :
    Bool :=
  violatesRegulation && infringesRights && qualifyingCorrectionOrder && uncorrectedAfterDeadline

theorem noDisclosureWithoutUncorrectedDeadline
    (violatesRegulation infringesRights qualifyingCorrectionOrder : Bool) :
    recordAndPublishConditions violatesRegulation infringesRights qualifyingCorrectionOrder
      false = false := by
  cases violatesRegulation <;> cases infringesRights <;> cases qualifyingCorrectionOrder <;> rfl

example : recordAndPublishConditions true true true true = true := rfl
example : recordAndPublishConditions true true true false = false := rfl
example : recordAndPublishConditions true true false true = false := rfl
```

</details>

> 第二十七条　用人单位违反本条例规定，侵害女职工合法权益的，女职工可以依法投诉、举报、申诉，依法向劳动人事争议调解仲裁机构申请调解仲裁，对仲裁裁决不服的，依法向人民法院提起诉讼。

[第 27 条 · 女职工对仲裁裁决不服时的诉讼途径 · 查看 Lean 形式化](山西省女职工劳动保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 女职工对仲裁裁决不服时的诉讼途径。用人单位违反条例并侵害女职工合法权益的，对仲裁裁决不服的女职工可以依法向人民法院提起诉讼 -/
def postArbitrationLawsuitConditions
    (violatesRegulation infringesRights dissatisfiedWithAward : Bool) : Bool :=
  violatesRegulation && infringesRights && dissatisfiedWithAward

theorem lawsuitRequiresInfringement (violatesRegulation dissatisfiedWithAward : Bool) :
    postArbitrationLawsuitConditions violatesRegulation false dissatisfiedWithAward = false := by
  cases violatesRegulation <;> rfl

example : postArbitrationLawsuitConditions true true true = true := rfl
example : postArbitrationLawsuitConditions true true false = false := rfl
example : postArbitrationLawsuitConditions true false true = false := rfl
```

</details>

### [山西省学校安全条例](https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5)

索引公布日 2025-07-30，施行日 2025-09-01。

> 第十九条　教育行政部门或者普通中小学校等学校聘任的法治副校长应当协助学校开展法治教育、学生保护、安全管理、预防犯罪、依法治理等工作。

[第 19 条 · 法治副校长聘任及协助 · 查看 Lean 形式化](山西省学校安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法治副校长聘任及协助。由教育行政部门或普通中小学校等学校聘任的法治副校长，应协助学校开展法治教育等工作，模型仅取其中法治教育及依法治理 -/
def selectedLegalAssistanceDuties (appointedByEducationAuthority appointedBySchool : Bool) :
    List String :=
  if appointedByEducationAuthority || appointedBySchool then
    ["法治教育", "依法治理"]
  else []

theorem schoolAppointmentRequiresBoth (appointedByEducationAuthority : Bool) :
    "法治教育" ∈ selectedLegalAssistanceDuties appointedByEducationAuthority true ∧
    "依法治理" ∈ selectedLegalAssistanceDuties appointedByEducationAuthority true := by
  simp [selectedLegalAssistanceDuties]

example : "法治教育" ∈ selectedLegalAssistanceDuties true false := by decide
example : "依法治理" ∉ selectedLegalAssistanceDuties false false := by decide
```

</details>

> 第五十三条　违反本条例规定，县级以上人民政府有关部门未履行学校安全管理职责的，由本级人民政府或者上级主管部门责令限期改正；逾期不改正的，予以通报批评；造成学校安全事故的，对负有责任的领导人员和直接责任人员，依法给予处分。

[第 53 条 · 未履职部门行政问责 · 查看 Lean 形式化](山西省学校安全条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未履职部门行政问责。县级以上有关部门未履职时责令限期改正，逾期未改予以通报批评，造成事故对负有责任的领导人员和直接责任人员依法处分 -/
def departmentalAccountability (breachedDuty overdueUncorrected causedAccident : Bool) :
    List String :=
  if breachedDuty then
    ["限期改正"] ++ (if overdueUncorrected then ["通报批评"] else []) ++
      (if causedAccident then ["依法处分责任人员"] else [])
  else []

theorem accidentDisciplineWithoutOverdue :
    "依法处分责任人员" ∈ departmentalAccountability true false true := by decide

example : departmentalAccountability true true false = ["限期改正", "通报批评"] := by decide
example : "依法处分责任人员" ∉ departmentalAccountability true true false := by decide
```

</details>

### [山西省安全生产条例](https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c)

索引公布日 2022-12-09，施行日 2023-03-01。

> 第十五条　矿山、金属冶炼、道路运输和危险物品的生产、储存、装卸单位应当有注册安全工程师从事安全生产管理工作。
> 鼓励其他生产经营单位配备或者聘用注册安全工程师从事安全生产管理工作。
> 安全生产中介机构应当按照不少于安全生产专业服务人员百分之三十的比例配备注册安全工程师。

[第 15 条 · 第三款 · 查看 Lean 形式化](山西省安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。对安全生产专业服务人员总数为正的中介机构，用人数交叉相乘表示注册安全工程师比例不少于百分之三十 -/
def meetsEngineerRatio (engineers personnel : Nat) : Prop :=
  0 < personnel ∧ engineers ≤ personnel ∧ 30 * personnel ≤ 100 * engineers

theorem ratio_preserved_when_engineer_added {engineers personnel : Nat}
    (valid : meetsEngineerRatio engineers personnel) :
    meetsEngineerRatio (engineers + 1) (personnel + 1) := by
  unfold meetsEngineerRatio at *
  omega

example : meetsEngineerRatio 3 10 := by unfold meetsEngineerRatio; decide
example : ¬ meetsEngineerRatio 2 10 := by unfold meetsEngineerRatio; decide
```

</details>

> 第五十二条　具备安全培训条件的生产经营单位，应当以自主培训为主；不具备安全生产培训条件的生产经营单位，应当委托具备安全培训条件的安全培训机构，对从业人员进行安全培训。

[第 52 条 · 全条 · 查看 Lean 形式化](山西省安全生产条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。具备条件的生产经营单位以自主培训为主，否则委托具备条件的安全培训机构 -/
inductive TrainingArrangement where
  | mainlyInHouse
  | delegated

def compliantArrangement (employerQualified providerQualified : Bool) :
    TrainingArrangement → Bool
  | .mainlyInHouse => employerQualified
  | .delegated => !employerQualified && providerQualified

theorem neither_arrangement_complies_without_qualified_provider
    (arrangement : TrainingArrangement) :
    compliantArrangement false false arrangement = false := by
  cases arrangement <;> rfl

example : compliantArrangement true false .mainlyInHouse = true := rfl
example : compliantArrangement false true .delegated = true := rfl
example : compliantArrangement false false .delegated = false := rfl
```

</details>

### [山西省宗教事务条例](https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3)

索引公布日 2020-03-31，施行日 2020-07-01。

> 第十四条　宗教活动场所筹备设立、扩建、异地重建的，或者在宗教活动场所内新建、改建建筑物的，应当依法办理规划、建设、消防、环保、文物等相关手续。
> 宗教活动场所应当根据国家和省有关规定，建立健全与其规模相适应的人员、财务、资产、会计、治安、消防、文物保护、卫生防疫等管理制度，维护宗教活动场所正常秩序和安全。

[第 14 条 · 第十四条第一款规划手续 · 查看 Lean 形式化](山西省宗教事务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条第一款规划手续。列举的场所变更或场所内建筑变更触发依法办理相关规划手续的要求。 -/
def planningProceduresTriggered (preparatoryEstablishment expansion
    relocationReconstruction onSiteNewBuilding onSiteAlteration : Bool) : Bool :=
  preparatoryEstablishment || expansion || relocationReconstruction ||
    onSiteNewBuilding || onSiteAlteration

theorem expansionAndOnSiteAlterationTriggerPlanning :
    planningProceduresTriggered false true false false false = true ∧
    planningProceduresTriggered false false false false true = true := by
  decide

example : planningProceduresTriggered false false true false false = true := rfl
example : planningProceduresTriggered false false false false false = false := rfl
```

</details>

> 第十九条　宗教教职人员跨设区的市担任宗教活动场所主要教职的，应当由拟任用地的宗教活动场所征得场所所在地的宗教团体同意后，经县（市、区）宗教事务部门报设区的市宗教事务部门，设区的市宗教事务部门征求该宗教教职人员所在地设区的市宗教事务部门意见后，予以备案。
> 宗教教职人员跨省、自治区、直辖市担任宗教活动场所主要教职的，应当由拟任用地的宗教活动场所征得该场所所在地的宗教团体同意后，报县（市、区）宗教事务部门。县（市、区）宗教事务部门逐级报省宗教事务部门，省宗教事务部门征求该宗教教职人员所在地省宗教事务部门意见后，予以备案。

[第 19 条 · 第十九条跨区域担任场所主要教职的备案前置条件 · 查看 Lean 形式化](山西省宗教事务条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条跨区域担任场所主要教职的备案前置条件。两类跨区域情形均须征得拟任用场所所在地宗教团体同意，并由相应层级的宗教事务部门征求人员所在地同级部门意见。 -/
structure AppointmentFilingFacts where
  localGroupConsent : Bool
  originCityConsulted : Bool
  originProvinceConsulted : Bool

def modeledFilingConditions (crossProvince : Bool) (facts : AppointmentFilingFacts) : Bool :=
  facts.localGroupConsent &&
    (if crossProvince then facts.originProvinceConsulted else facts.originCityConsulted)

theorem bothFilingRoutesRequireConsentAndConsultation (crossProvince : Bool)
    (facts : AppointmentFilingFacts) (ready : modeledFilingConditions crossProvince facts = true) :
    facts.localGroupConsent = true ∧
    (if crossProvince then facts.originProvinceConsulted else facts.originCityConsulted) = true := by
  exact Bool.and_eq_true_iff.mp ready

example : modeledFilingConditions false ⟨true, true, false⟩ = true := rfl
example : modeledFilingConditions true ⟨true, true, false⟩ = false := rfl
example : modeledFilingConditions true ⟨false, true, true⟩ = false := rfl
```

</details>

### [山西省实施《中华人民共和国义务教育法》办法](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09)

索引公布日 2020-09-30，施行日 2020-09-30。

> 第十六条　适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当持县级以上医疗机构证明提出申请，由县（市、区）人民政府教育行政部门批准。

[第 16 条 · 延缓入学或者休学的申请与批准手续 · 查看 Lean 形式化](山西省实施《中华人民共和国义务教育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 延缓入学或者休学的申请与批准手续。本条适用的申请应由父母或其他法定监护人持县级以上医疗机构证明提出，并由县级政府教育行政部门批准。 -/
def completesDeferralProcedure
    (guardianApplied eligibleCertificate countyEducationApproved : Bool) : Bool :=
  guardianApplied && eligibleCertificate && countyEducationApproved

theorem approval_does_not_replace_certificate :
    completesDeferralProcedure true false true = false := by
  decide

example : completesDeferralProcedure true true true = true := by decide
example : completesDeferralProcedure true true false = false := by decide
```

</details>

> 第四十六条　学校和教师不得违反规定组织学生考试，不得公开学生考试成绩，不得按照考试成绩排列名次。

[第 46 条 · 学校与教师的学生考试管理 · 查看 Lean 形式化](山西省实施《中华人民共和国义务教育法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校与教师的学生考试管理。学校和教师不得违规组织考试、公开学生考试成绩或按考试成绩排列名次。 -/
def compliesWithExamRule
    (organizedAgainstRules publishedStudentScores rankedByScore : Bool) : Bool :=
  !(organizedAgainstRules || publishedStudentScores || rankedByScore)

theorem ranking_violates_exam_rule
    (organizedAgainstRules publishedStudentScores : Bool) :
    compliesWithExamRule organizedAgainstRules publishedStudentScores true = false := by
  cases organizedAgainstRules <;> cases publishedStudentScores <;> decide

example : compliesWithExamRule false false false = true := by decide
example : compliesWithExamRule false true false = false := by decide
```

</details>

### [山西省实施《中华人民共和国人民防空法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4)

索引公布日 1998-11-30，施行日 1999-01-01。

> 第九条　人民防空经费由县级以上人民政府和社会共同负担。
> 县级以上人民政府负担的人民防空经费，根据国家有关规定，由人民防空行政主管部门编制年度计划，按规定程序批准后，列入同级财政年度预算予以保障。
> 社会负担的人民防空经费，其具体筹措和使用管理办法，由省人民政府另行制定。

[第 9 条 · 政府负担经费的财政预算 · 查看 Lean 形式化](山西省实施《中华人民共和国人民防空法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府负担经费的财政预算。县级以上人民政府负担的经费，由主管部门编制年度计划，经规定程序批准后列入同级财政年度预算。 -/
def meetsAnnualBudgetEntryConditions
    (governmentShare planPreparedByCompetentDepartment approvedByProcedure sameLevel : Bool) : Bool :=
  governmentShare && planPreparedByCompetentDepartment && approvedByProcedure && sameLevel

theorem annualBudgetEntry_requires_procedural_approval (share prepared sameLevel : Bool) :
    meetsAnnualBudgetEntryConditions share prepared false sameLevel = false := by
  cases share <;> cases prepared <;> rfl

example : meetsAnnualBudgetEntryConditions true true true true = true := rfl
example : meetsAnnualBudgetEntryConditions true true true false = false := rfl
```

</details>

> 第三十四条　县级以上人民防空行政主管部门应根据国家人民防空行政主管部门制定的群众防空组织训练大纲，制定本行政区域的训练计划，并组织实施。
> 群众防空组织脱产训练期间的工资、奖金和福利，按在岗人员同等对待。

[第 34 条 · 脱产训练期间的工资、奖金和福利 · 查看 Lean 形式化](山西省实施《中华人民共和国人民防空法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 脱产训练期间的工资、奖金和福利。群众防空组织人员脱产训练期间，其工资、奖金和福利按在岗人员同等对待。 -/
def meetsTrainingCompensationRule
    (memberInFullTimeTraining equalPay equalBonus equalBenefits : Bool) : Bool :=
  !(memberInFullTimeTraining) || (equalPay && equalBonus && equalBenefits)

theorem fullTimeTrainingPay_requires_equal_benefits (pay bonus : Bool) :
    meetsTrainingCompensationRule true pay bonus false = false := by
  cases pay <;> cases bonus <;> rfl

example : meetsTrainingCompensationRule true true true true = true := rfl
example : meetsTrainingCompensationRule true true true false = false := rfl
```

</details>

### [山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede)

索引公布日 2021-01-23，施行日 2021-03-01。

> 第十六条　县级以上的各级人民代表大会会议期间，十分之一以上代表书面联名，可以向本级人民代表大会提议组织关于特定问题的调查委员会，由主席团提请全体会议决定。

[第 16 条 · 书面联名提议组织调查委员会 · 查看 Lean 形式化](山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面联名提议组织调查委员会。县级以上人大会议期间，十分之一以上代表书面联名可以向本级人大提出关于特定问题的提议 -/
def article16Proposal (countyOrAbove inSession writtenJoint atOwnLevel specificIssue : Bool)
    (signers total : Nat) : Prop :=
  countyOrAbove = true ∧ inSession = true ∧ writtenJoint = true ∧ atOwnLevel = true ∧
    specificIssue = true ∧ 0 < total ∧ signers ≤ total ∧ total ≤ 10 * signers

theorem article16_written_proposal (countyOrAbove inSession atOwnLevel specificIssue : Bool)
    (signers total : Nat) :
    ¬ article16Proposal countyOrAbove inSession false atOwnLevel specificIssue signers total := by
  intro h
  cases h.2.2.1

example : article16Proposal true true true true true 10 100 := by
  unfold article16Proposal
  decide
example : ¬ article16Proposal true true true true true 9 100 := by
  unfold article16Proposal
  decide
```

</details>

> 第三十五条　代表联络站（点）应当跟踪意见建议办理情况，及时、主动向进站代表和群众反馈。除涉及国家秘密外，群众反映的问题以及相关部门的处理情况应当予以公示。

[第 35 条 · 公示义务的例外 · 查看 Lean 形式化](山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公示义务的例外。对群众反映的问题及相关部门的处理情况，除涉及国家秘密外应当公示 -/
def article35PublicationRequired (coveredMatter involvesStateSecret : Bool) : Prop :=
  coveredMatter = true ∧ involvesStateSecret = false

theorem article35_publication_exception (coveredMatter : Bool) :
    ¬ article35PublicationRequired coveredMatter true := by
  intro h
  cases h.2

example : article35PublicationRequired true false := ⟨rfl, rfl⟩
example : ¬ article35PublicationRequired true true := article35_publication_exception true
```

</details>

### [山西省实施《中华人民共和国农业技术推广法》办法](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76)

索引公布日 2026-06-05，施行日 2026-09-01。

> 第二十条　农业技术推广活动应当按照试验、示范、培训、推广、反馈的规范程序进行，执行相应的技术标准或者规程，保证推广工作的质量。

[第 20 条 · 推广活动程序及质量义务 · 查看 Lean 形式化](山西省实施《中华人民共和国农业技术推广法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 推广活动程序及质量义务。按试验、示范、培训、推广、反馈的顺序建模，并同时要求执行相应标准或规程及保证工作质量 -/
inductive PromotionStage where
  | trial | demonstration | training | dissemination | feedback
  deriving DecidableEq

def promotionProcessCompliant (stages : List PromotionStage)
    (followsStandardOrProcedure ensuresQuality : Prop) : Prop :=
  stages = [.trial, .demonstration, .training, .dissemination, .feedback] ∧
    followsStandardOrProcedure ∧ ensuresQuality

theorem promotionWithoutFeedbackNoncompliant (standards quality : Prop) :
    ¬ promotionProcessCompliant [.trial, .demonstration, .training, .dissemination]
      standards quality := by
  intro compliant
  exact (by decide : ([.trial, .demonstration, .training, .dissemination] :
    List PromotionStage) ≠ [.trial, .demonstration, .training, .dissemination, .feedback])
    compliant.1

example : promotionProcessCompliant [.trial, .demonstration, .training, .dissemination, .feedback]
    True True := by
  unfold promotionProcessCompliant
  decide

example : ¬ promotionProcessCompliant
    [.trial, .training, .demonstration, .dissemination, .feedback] True True := by
  unfold promotionProcessCompliant
  decide
```

</details>

> 第二十一条　各类农业技术推广主体可以通过技术培训、现场观摩、实地指导、信息推送等方式，向农业劳动者和农业生产经营组织推广农业技术。
> 向农业劳动者和农业生产经营组织推广的农业技术，应当在推广地区或者与其自然生态条件相似的地区进行试验，证明其具有先进性、适用性和安全性。

[第 21 条 · 推广前试验的区域及证明要求 · 查看 Lean 形式化](山西省实施《中华人民共和国农业技术推广法》办法.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 推广前试验的区域及证明要求。向农业劳动者和农业生产经营组织推广的技术须在推广地区或与其自然生态条件相似的地区试验，且证明先进性、适用性和安全性 -/
def promotionTrialSufficient (trialInTargetRegion trialInSimilarEcologyRegion
    provesAdvancement provesApplicability provesSafety : Prop) : Prop :=
  (trialInTargetRegion ∨ trialInSimilarEcologyRegion) ∧
    provesAdvancement ∧ provesApplicability ∧ provesSafety

theorem trialOutsideTargetRequiresSimilarEcology
    {inTarget similar advanced applicable safe : Prop}
    (sufficient : promotionTrialSufficient inTarget similar advanced applicable safe)
    (outsideTarget : ¬ inTarget) : similar :=
  sufficient.1.resolve_left outsideTarget

example : promotionTrialSufficient False True True True True := by
  unfold promotionTrialSufficient
  decide

example : ¬ promotionTrialSufficient True False True True False := by
  unfold promotionTrialSufficient
  decide
```

</details>

### [山西省实施《中华人民共和国农村土地承包法》办法](https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561)

索引公布日 2025-07-30，施行日 2025-09-01。

> 第十六条　承包土地被征收、发包方依法调整承包土地或者承包方消亡的，发包方应当变更或者终止承包合同。
> 除前款规定的情形外，承包合同变更、终止的，承包方应当向发包方提出申请，并提交以下材料：
> （一）变更、终止承包合同的书面申请；
> （二）原承包合同；
> （三）承包方分立或者合并的协议，交回承包土地的书面通知或者协议，土地承包经营权互换、转让协议等相关证明材料；
> （四）具有土地承包经营权的全部家庭成员同意变更、终止承包合同的书面材料；
> （五）法律、法规规定的其他材料。
> 承包合同变更、终止的，应当依法申请办理权属登记或者注销。

[第 16 条 · 承包合同变更或终止的申请程序及提交材料 · 查看 Lean 形式化](山西省实施《中华人民共和国农村土地承包法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承包合同变更或终止的申请程序及提交材料。在第一款所列情形以外，承包方应向发包方申请，并提交本条所列材料。 -/
structure ContractChangeDocuments where
  writtenApplication : Prop
  originalContract : Prop
  relevantEvidence : Prop
  writtenConsentOfAllEntitledFamilyMembers : Prop
  otherDocumentsRequiredByLaw : Prop

def contractChangeApplicationComplies (firstParagraphApplies : Prop)
    (appliedToIssuer : Prop) (documents : ContractChangeDocuments) : Prop :=
  ¬ firstParagraphApplies →
    appliedToIssuer ∧ documents.writtenApplication ∧ documents.originalContract ∧
      documents.relevantEvidence ∧ documents.writtenConsentOfAllEntitledFamilyMembers ∧
      documents.otherDocumentsRequiredByLaw

theorem applicationRequiresWrittenConsentOfAllEntitledFamilyMembers
    {firstParagraphApplies appliedToIssuer : Prop} {documents : ContractChangeDocuments}
    (outsideFirstParagraph : ¬ firstParagraphApplies)
    (complies : contractChangeApplicationComplies firstParagraphApplies appliedToIssuer documents) :
    documents.writtenConsentOfAllEntitledFamilyMembers :=
  (complies outsideFirstParagraph).2.2.2.2.1

example : contractChangeApplicationComplies False True ⟨True, True, True, True, True⟩ :=
  fun _ => ⟨trivial, trivial, trivial, trivial, trivial, trivial⟩

example : ¬ contractChangeApplicationComplies False True ⟨True, True, True, False, True⟩ := by
  intro complies
  exact applicationRequiresWrittenConsentOfAllEntitledFamilyMembers id complies
```

</details>

> 第二十三条　以其他方式承包农村土地的，在同等条件下，本集体经济组织成员有权优先承包。

[第 23 条 · 以其他方式承包农村土地的优先权 · 查看 Lean 形式化](山西省实施《中华人民共和国农村土地承包法》办法.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以其他方式承包农村土地的优先权。承包采用其他方式且双方条件同等时，本集体经济组织成员享有优先承包权。 -/
def otherMethodContractingPriority (otherMethod equalTerms collectiveMember : Bool) : Bool :=
  otherMethod && equalTerms && collectiveMember

theorem equalTermsGiveCollectiveMembersContractingPriority
    (otherMethod equalTerms collectiveMember : Bool)
    (method : otherMethod = true) (terms : equalTerms = true)
    (member : collectiveMember = true) :
    otherMethodContractingPriority otherMethod equalTerms collectiveMember = true := by
  simp [otherMethodContractingPriority, method, terms, member]

example : otherMethodContractingPriority true true true = true := by decide
example : otherMethodContractingPriority true false true = false := by decide
example : otherMethodContractingPriority true true false = false := by decide
```

</details>

### [山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976)

索引公布日 2010-05-27，施行日 2010-10-01。

> 第九条　专项工作报告由人民政府、人民法院或者人民检察院负责人向常务委员会报告。人民政府可以委托有关部门主要负责人报告，但涉及全局性、综合性的工作除外。
> 负有行政执法和社会管理职能的垂直管理部门的专项工作报告，由其主要负责人向常务委员会报告。
> 常务委员会会议审议专项工作报告时，可以邀请参加视察或者专题调查研究的代表列席会议，提出意见。

[第 9 条 · 人民政府委托报告 · 查看 Lean 形式化](山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民政府委托报告。政府可以委托有关部门主要负责人报告，涉及全局性、综合性的工作除外 -/
def permitsGovernmentDelegation
    (isRelevantDepartmentPrincipal involvesOverallWork involvesComprehensiveWork : Bool) : Bool :=
  isRelevantDepartmentPrincipal && !involvesOverallWork && !involvesComprehensiveWork

theorem overallWorkExcludedFromDelegation
    (isRelevantDepartmentPrincipal involvesComprehensiveWork : Bool) :
    permitsGovernmentDelegation isRelevantDepartmentPrincipal true involvesComprehensiveWork = false := by
  cases isRelevantDepartmentPrincipal <;> cases involvesComprehensiveWork <;> decide

example : permitsGovernmentDelegation true false false = true := by decide
example : permitsGovernmentDelegation true false true = false := by decide
```

</details>

> 第四十条　人民政府、人民法院和人民检察院应当自收到审议意见之日起三个月内，向常务委员会书面报告研究处理情况。
> 研究处理情况报告应当事先送人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见。

[第 40 条 · 审议意见书面处理报告 · 查看 Lean 形式化](山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审议意见书面处理报告。收到审议意见后三个月内向常委会书面报告，报告事先送相关专门委员会或工作机构征求意见 -/
def meetsProcessingReportRequirements
    (withinThreeMonths writtenToStandingCommittee
      consultedSpecialCommittee consultedWorkingBody : Bool) : Bool :=
  withinThreeMonths && writtenToStandingCommittee &&
    (consultedSpecialCommittee || consultedWorkingBody)

theorem priorConsultationCannotCureLateReport
    (writtenToStandingCommittee consultedSpecialCommittee consultedWorkingBody : Bool) :
    meetsProcessingReportRequirements false writtenToStandingCommittee
      consultedSpecialCommittee consultedWorkingBody = false := by
  rfl

example : meetsProcessingReportRequirements true true false true = true := by decide
example : meetsProcessingReportRequirements true true false false = false := by decide
```

</details>

### [山西省实施《中华人民共和国国家通用语言文字法》办法](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407)

索引公布日 2021-07-29，施行日 2021-07-29。

> 第二十五条　违反本办法有关规定，不按照国家通用语言文字规范和标准使用语言文字的，语言文字工作委员会聘请的监督员及其他公民可以提出批评和建议，县级以上人民政府语言文字工作委员会和有关部门应当及时受理。

[第 25 条 · 监督员及公民的批评建议与受理 · 查看 Lean 形式化](山西省实施《中华人民共和国国家通用语言文字法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督员及公民的批评建议与受理。有违反办法所规定的语言文字使用规范情形且监督员或其他公民提出批评或建议时，县级以上人民政府语言文字工作委员会及有关部门应当及时受理 -/
inductive LanguageObserver where
  | appointedSupervisor
  | otherCitizen
  | other

def maySubmitLanguageFeedback (observer : LanguageObserver)
    (useViolatesMeasures : Bool) : Bool :=
  match observer with
  | .appointedSupervisor | .otherCitizen => useViolatesMeasures
  | .other => false

def promptLanguageFeedbackAcceptanceRequired (observer : LanguageObserver)
    (useViolatesMeasures submittedCriticismOrSuggestion : Bool) : Bool :=
  maySubmitLanguageFeedback observer useViolatesMeasures && submittedCriticismOrSuggestion

theorem citizenMaySubmitOnNonstandardUse {observer : LanguageObserver}
    {useViolatesMeasures submittedCriticismOrSuggestion : Bool}
    (h : promptLanguageFeedbackAcceptanceRequired observer useViolatesMeasures
      submittedCriticismOrSuggestion = true) :
    maySubmitLanguageFeedback .otherCitizen useViolatesMeasures = true := by
  cases observer <;> simp_all [promptLanguageFeedbackAcceptanceRequired, maySubmitLanguageFeedback]

example : promptLanguageFeedbackAcceptanceRequired .otherCitizen true true = true := by decide
example : promptLanguageFeedbackAcceptanceRequired .appointedSupervisor true false = false := by decide
```

</details>

> 第二十六条　国家机关工作人员，学校及其他教育机构的教师，广播电视播出机构的播音员、节目主持人和影视话剧演员，违反本办法有关规定的，由其所在单位给予批评教育;拒不改正的，由其所在单位做出处理。
> 城镇公共场所的设施、招牌、广告用字违反本办法有关规定的，由县级以上人民政府有关行政主管部门责令改正;拒不改正的，予以警告，并督促其限期改正。

[第 26 条 · 第二款城镇公共场所用字整改 · 查看 Lean 形式化](山西省实施《中华人民共和国国家通用语言文字法》办法.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款城镇公共场所用字整改。城镇公共场所设施、招牌、广告的用字违反办法的，由县级以上人民政府有关行政主管部门责令改正；拒不改正的，予以警告并督促限期改正 -/
inductive UrbanTextMedium where
  | facility
  | signboard
  | advertisement
  | other

def urbanPublicTextCorrectionRequired (medium : UrbanTextMedium)
    (urbanPublicPlace textViolatesMeasures : Bool) : Bool :=
  match medium with
  | .facility | .signboard | .advertisement => urbanPublicPlace && textViolatesMeasures
  | .other => false

def urbanTextWarningAndFollowUpRequired (medium : UrbanTextMedium)
    (urbanPublicPlace textViolatesMeasures refusedCorrection : Bool) : Bool :=
  urbanPublicTextCorrectionRequired medium urbanPublicPlace textViolatesMeasures && refusedCorrection

theorem publicSignWarningRequiresRefusal {medium : UrbanTextMedium}
    {urbanPublicPlace textViolatesMeasures refusedCorrection : Bool}
    (h : urbanTextWarningAndFollowUpRequired medium urbanPublicPlace textViolatesMeasures
      refusedCorrection = true) :
    urbanPublicTextCorrectionRequired medium urbanPublicPlace textViolatesMeasures = true ∧
      refusedCorrection = true :=
  Bool.and_eq_true_iff.mp h

example : urbanTextWarningAndFollowUpRequired .advertisement true true true = true := by decide
example : urbanTextWarningAndFollowUpRequired .facility true true false = false := by decide
```

</details>

### [山西省实施《中华人民共和国国防动员法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318)

索引公布日 2013-08-01，施行日 2013-10-01。

> 第五条　国防动员所需经费由县级以上人民政府予以保障，按照事权划分的原则，列入财政预算。

[第 5 条 · 经费财政预算管理 · 查看 Lean 形式化](山西省实施《中华人民共和国国防动员法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费财政预算管理。县级以上人民政府保障所需经费，并按事权划分原则列入财政预算。 -/
def budgetCompliant (includedInBudget followsResponsibilities : Bool) : Bool :=
  includedInBudget && followsResponsibilities

theorem budgetFollowsAssignmentOfResponsibilities
    (includedInBudget followsResponsibilities : Bool)
    (h : budgetCompliant includedInBudget followsResponsibilities = true) :
    includedInBudget = true ∧ followsResponsibilities = true := by
  simpa [budgetCompliant] using h

example : budgetCompliant true true = true := by decide
example : budgetCompliant true false = false := by decide
```

</details>

> 第四十四条　高等学校、普通高中和中等职业学校应当将国防动员教育作为国防教育的重要内容，采取课堂教学、军事训练等方式，普及国防动员知识，掌握必要技能。

[第 44 条 · 学校教育内容的适用范围 · 查看 Lean 形式化](山西省实施《中华人民共和国国防动员法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校教育内容的适用范围。高等学校、普通高中和中等职业学校应将该教育纳入国防教育的重要内容。 -/
inductive EducationInstitution where
  | higherEducation
  | generalSeniorSecondary
  | secondaryVocational
  | other

def mustIncludeSubject : EducationInstitution → Bool
  | .higherEducation | .generalSeniorSecondary | .secondaryVocational => true
  | .other => false

theorem listedSchoolsMustIncludeSubject (school : EducationInstitution) :
    mustIncludeSubject school = true ↔ school = .higherEducation ∨
      school = .generalSeniorSecondary ∨ school = .secondaryVocational := by
  cases school <;> simp [mustIncludeSubject]

example : mustIncludeSubject .secondaryVocational = true := by decide
example : mustIncludeSubject .other = false := by decide
```

</details>

### [山西省实施《中华人民共和国国防教育法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41)

索引公布日 2008-07-31。

> 第六条　省和设区的市的广播电台、电视台、综合性日报、政府网站应当开设节目或者栏目，宣传国防教育，并不得收取任何费用。

[第 6 条 · 省和设区的市所列媒体 · 查看 Lean 形式化](山西省实施《中华人民共和国国防教育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省和设区的市所列媒体。所列媒体须以节目或栏目宣传国防教育，且不得收费。 -/
def publicityCompliant (hasProgramme hasColumn : Bool) (charge : Nat) : Prop :=
  (hasProgramme = true ∨ hasColumn = true) ∧ charge = 0

theorem publicityRequirements (hasProgramme hasColumn : Bool) (charge : Nat)
    (h : publicityCompliant hasProgramme hasColumn charge) :
    charge = 0 ∧ (hasProgramme = false → hasColumn = true) := by
  refine ⟨h.2, ?_⟩
  intro absent
  rcases h.1 with present | column
  · simp [absent] at present
  · exact column

example : publicityCompliant false true 0 := by unfold publicityCompliant; decide
example : ¬ publicityCompliant true false 1 := by unfold publicityCompliant; decide
```

</details>

> 第二十一条　国防教育教员分为专职教员和兼职教员。
> 国防教育教员应当从能够胜任国防教育工作的人员中选任，其中，专职教员还应当具备教师资格。

[第 21 条 · 国防教育教员选任条件 · 查看 Lean 形式化](山西省实施《中华人民共和国国防教育法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国防教育教员选任条件。专职、兼职教员均须胜任相关教育工作，专职另须具备教师资格。 -/
def instructorEligible (canPerform fullTime hasTeacherCredential : Bool) : Bool :=
  canPerform && (!fullTime || hasTeacherCredential)

theorem eligibilityWithoutCredential (canPerform fullTime : Bool) :
    instructorEligible canPerform fullTime false = true ↔
      canPerform = true ∧ fullTime = false := by
  cases canPerform <;> cases fullTime <;> decide

example : instructorEligible true false false = true := by decide
example : instructorEligible true true false = false := by decide
```

</details>

### [山西省实施《中华人民共和国土地管理法》办法](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562)

索引公布日 2024-03-28，施行日 2024-05-01。

> 第十八条　禁止在下列区域开垦耕地：
> （一）生态保护红线、森林、草原、湿地、河道湖区等范围内；
> （二）严重沙化、水土流失严重、生态脆弱、污染严重难以恢复的区域内；
> （三）二十五度以上陡坡地、重要水源地十五度以上坡地；
> （四）法律、法规禁止的其他区域。

[第 18 条 · 开垦耕地的坡度禁限 · 查看 Lean 形式化](山西省实施《中华人民共和国土地管理法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开垦耕地的坡度禁限。坡度禁项按二十五度和重要水源地十五度两个含本数门槛判断，坡度以整数百分之一度输入 -/
def slopeProhibitsReclamation (hundredthsOfDegree : Nat)
    (importantWaterSource : Bool) : Bool :=
  decide (2500 ≤ hundredthsOfDegree) ||
    (importantWaterSource && decide (1500 ≤ hundredthsOfDegree))

theorem intermediateSlopeDependsOnWaterSource (slope : Nat) (important : Bool)
    (lower : 1500 ≤ slope) (upper : slope < 2500) :
    slopeProhibitsReclamation slope important = important := by
  simp [slopeProhibitsReclamation, lower, Nat.not_le.mpr upper]

example : slopeProhibitsReclamation 1500 true = true := by decide
example : slopeProhibitsReclamation 1500 false = false := by decide
example : slopeProhibitsReclamation 2500 false = true := by decide
```

</details>

> 第二十八条　拟征收土地的所有权人、使用权人应当在公告载明的办理补偿登记期限内，持不动产权属证明等材料办理补偿登记。未在规定期限内办理补偿登记的，以土地现状调查结果作为征地补偿安置依据。

[第 28 条 · 征地补偿登记 · 查看 Lean 形式化](山西省实施《中华人民共和国土地管理法》办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征地补偿登记。拟征收土地的所有权人和使用权人未在公告期限内完成登记时，以土地现状调查结果作为补偿安置依据 -/
def usesSurveyForCompensation (isLandRightHolder : Bool) (deadline : Nat)
    (registrationDay : Option Nat) : Bool :=
  isLandRightHolder &&
    match registrationDay with
    | none => true
    | some day => decide (deadline < day)

theorem lateRegistrationUsesSurvey (deadline day : Nat) (late : deadline < day) :
    usesSurveyForCompensation true deadline (some day) = true := by
  simp [usesSurveyForCompensation, late]

example : usesSurveyForCompensation true 10 (some 11) = true := by decide
example : usesSurveyForCompensation true 10 (some 10) = false := by decide
example : usesSurveyForCompensation true 10 none = true := by decide
```

</details>

### [山西省实施《中华人民共和国城市居民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504)

索引公布日 1995-05-18，施行日 1995-05-18。

> 第五条　居民会议由居民委员会召集和主持。18周岁以上居民参加的会议、户代表会议，每年至少举行两次，居民小组代表会议每年至少举行四次。

[第 5 条 · 年度居民会议次数 · 查看 Lean 形式化](山西省实施《中华人民共和国城市居民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度居民会议次数。居民会议中，居民小组代表会议每年最少四次，年满十八周岁的居民参加的会议和户代表会议每年最少两次。 -/
inductive ResidentsMeetingKind where
  | adultResidents
  | householdRepresentatives
  | groupRepresentatives

def meetsAnnualMeetingMinimum (kind : ResidentsMeetingKind) (meetings : Nat) : Bool :=
  match kind with
  | .adultResidents | .householdRepresentatives => decide (2 ≤ meetings)
  | .groupRepresentatives => decide (4 ≤ meetings)

theorem group_representatives_need_four_meetings :
    meetsAnnualMeetingMinimum .groupRepresentatives 4 = true := by decide

example : meetsAnnualMeetingMinimum .groupRepresentatives 3 = false := by decide
example : meetsAnnualMeetingMinimum .householdRepresentatives 2 = true := by decide
```

</details>

> 第八条　居民委员会成员应由热心为居民服务、依法办事、作风民主、不谋私利、有一定办事能力的人担任。
> 居民委员会成员的职数一般按下列规定设置:居民300户以下的设5人;301户至500户的设7人;501户以上的设9人。
> 多民族居住地区，居民委员会中应当有人数较少的民族的成员。

[第 8 条 · 居民委员会一般职数 · 查看 Lean 形式化](山西省实施《中华人民共和国城市居民委员会组织法》办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民委员会一般职数。三百户及以下设五人，三百零一户至五百户设七人，五百零一户起设九人。 -/
def standardCommitteeSeats (households : Nat) : Nat :=
  if households ≤ 300 then 5 else if households ≤ 500 then 7 else 9

theorem three_hundred_one_households_have_seven_seats :
    standardCommitteeSeats 301 = 7 := by decide

example : standardCommitteeSeats 300 = 5 := by decide
example : standardCommitteeSeats 500 = 7 := by decide
example : standardCommitteeSeats 501 = 9 := by decide
```

</details>

> 第十四条　居民委员会成员的选举，采用无记名投票的方式进行。
> 居民委员会成员的选举，必须由18周岁以上的居民过半数、户代表的过半数或者三分之二以上的居民小组代表参加，方为有效。候选人获得过半数选票，始得当选。
> 当选证书由当地人民政府民政主管部门颁发。

[第 14 条 · 选举出席和当选票数 · 查看 Lean 形式化](山西省实施《中华人民共和国城市居民委员会组织法》办法.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选举出席和当选票数。居民或户代表参加须严格过半，居民小组代表参加须达到三分之二，候选人须取得过半数选票。 -/
def meetsElectionAttendance (groupRepresentatives : Bool) (present eligible : Nat) : Bool :=
  if groupRepresentatives then decide (2 * eligible ≤ 3 * present)
  else decide (eligible < 2 * present)

def meetsCandidateVoteThreshold (votesFor totalVotes : Nat) : Bool :=
  decide (totalVotes < 2 * votesFor)

theorem six_of_nine_group_representatives_meet_quorum :
    meetsElectionAttendance true 6 9 = true := by decide

example : meetsElectionAttendance true 5 9 = false := by decide
example : meetsElectionAttendance false 5 10 = false := by decide
example : meetsCandidateVoteThreshold 4 6 = true := by decide
example : meetsCandidateVoteThreshold 3 6 = false := by decide
```

</details>

### [山西省实施《中华人民共和国妇女权益保障法》办法](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d)

索引公布日 2025-09-24，施行日 2025-12-01。

> 第七条　发展和改革、教育、公安、民政、司法、财政、人力资源和社会保障、农业农村、卫生健康、市场监督管理、医疗保障、统计、网信等有关部门，应当在各自职责范围内做好妇女权益保障工作。

[第 7 条 · 有关部门的职责范围 · 查看 Lean 形式化](山西省实施《中华人民共和国妇女权益保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关部门的职责范围。有关部门应在各自职责范围内做好妇女权益保障工作，以部门适用性和事项职责归属界定本条义务。 -/
def departmentalProtectionDuty (isRelevantDepartment withinCompetence : Bool) : Bool :=
  isRelevantDepartment && withinCompetence

theorem departmentDutyRequiresCompetence (relevant : Bool) :
    departmentalProtectionDuty relevant false = false := by
  cases relevant <;> rfl

example : departmentalProtectionDuty true true = true := by decide
example : departmentalProtectionDuty true false = false := by decide
example : departmentalProtectionDuty false true = false := by decide
```

</details>

> 第二十一条　禁止诋毁、侮辱大龄未婚女性，禁止歧视、虐待生育女婴或者残疾婴儿的妇女以及不育妇女。

[第 21 条 · 禁止针对规定对象的侵害 · 查看 Lean 形式化](山西省实施《中华人民共和国妇女权益保障法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止针对规定对象的侵害。对大龄未婚女性禁止诋毁、侮辱，对生育女婴或残疾婴儿的妇女及不育妇女禁止歧视、虐待。 -/
def prohibitedTreatment (olderUnmarried gaveBirthToGirl gaveBirthToDisabledInfant
    infertile defames insults discriminates abuses : Bool) : Bool :=
  (olderUnmarried && (defames || insults)) ||
    ((gaveBirthToGirl || gaveBirthToDisabledInfant || infertile) &&
      (discriminates || abuses))

theorem discriminationAgainstInfertileWomanProhibited (older girl disabled : Bool) :
    prohibitedTreatment older girl disabled true false false true false = true := by
  cases older <;> cases girl <;> cases disabled <;> rfl

example : prohibitedTreatment true false false false false true false false = true := by decide
example : prohibitedTreatment false true false false false false false true = true := by decide
example : prohibitedTreatment true false false false false false true false = false := by decide
example : prohibitedTreatment false true false false true false false false = false := by decide
```

</details>

### [山西省实施《中华人民共和国工会法》办法](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16)

索引公布日 2022-05-27，施行日 2022-07-01。

> 第十九条　企业职工人数二百人以上的，一般按照不低于职工总人数千分之三的比例配备工会专职工作人员，具体人数由工会与企业协商确定；不足二百人的，根据工作需要配备工会专职或者兼职工作人员。
> 企业职工人数二百人以上的乡镇、街道以及一百人以上的村、社区建立的基层工会，可以配备工会专职工作人员或者社会化工会工作者。

[第 19 条 · 第二款基层工会专职人员配备门槛 · 查看 Lean 形式化](山西省实施《中华人民共和国工会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款基层工会专职人员配备门槛。乡镇、街道企业职工满二百人，村、社区满一百人，所建立的基层工会可以配备工会专职工作人员或者社会化工会工作者 -/
inductive UnionLocality where
  | townshipOrSubdistrict | villageOrCommunity

def localUnionStaffThreshold (locality : UnionLocality) : Nat :=
  match locality with
  | .townshipOrSubdistrict => 200
  | .villageOrCommunity => 100

def localUnionStaffPermitted (locality : UnionLocality) (enterpriseWorkers : Nat)
    (unionEstablished : Bool) : Prop :=
  unionEstablished = true ∧ localUnionStaffThreshold locality ≤ enterpriseWorkers

theorem oneHundredMeetsVillageThreshold :
    localUnionStaffPermitted .villageOrCommunity 100 true ∧
      ¬ localUnionStaffPermitted .townshipOrSubdistrict 100 true := by
  unfold localUnionStaffPermitted localUnionStaffThreshold
  decide

example : localUnionStaffPermitted .townshipOrSubdistrict 200 true := by
  unfold localUnionStaffPermitted localUnionStaffThreshold
  decide
example : ¬ localUnionStaffPermitted .villageOrCommunity 100 false := by
  unfold localUnionStaffPermitted localUnionStaffThreshold
  decide
```

</details>

> 第四十条　企业、社会组织自上级工会批准筹备建立工会的次月起，应当每月按照全部职工工资总额的百分之二向上一级工会拨缴建会筹备金，用于工会筹建工作。
> 筹备金中属于新建工会的留成部分，应当自批准工会成立的当月起二个月内，按照规定返还。

[第 40 条 · 第一款建会筹备金拨缴起点和比例 · 查看 Lean 形式化](山西省实施《中华人民共和国工会法》办法.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款建会筹备金拨缴起点和比例。企业、社会组织自上级工会批准筹备的次月起按月向上一级工会拨缴全部职工工资总额百分之二 -/
def preparationContributionDue (eligibleOrganization approved : Bool)
    (monthsSinceApproval : Nat) : Prop :=
  eligibleOrganization = true ∧ approved = true ∧ 1 ≤ monthsSinceApproval

def preparationContributionAmount (totalWages contribution : Nat) : Prop :=
  contribution * 100 = totalWages * 2

theorem nextMonthTriggersPreparationContribution (totalWages contribution : Nat)
    (atStatutoryRate : preparationContributionAmount totalWages contribution) :
    preparationContributionDue true true 1 ∧
      preparationContributionAmount totalWages contribution :=
  ⟨⟨rfl, rfl, Nat.le_refl 1⟩, atStatutoryRate⟩

example : preparationContributionDue true true 1 ∧
    preparationContributionAmount 10000 200 := by
  unfold preparationContributionDue preparationContributionAmount
  decide
example : ¬ preparationContributionDue true true 0 := by
  unfold preparationContributionDue
  decide
```

</details>

### [山西省实施《中华人民共和国归侨侨眷权益保护法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11)

索引公布日 2007-03-30。

> 第八条　归侨、侨眷对其私有房屋，依法享有占有、使用、收益和处分的权利，任何组织或者个人不得侵犯。
> 依法征用、拆迁归侨、侨眷私有房屋的，征用或者拆迁人应当依法对归侨、侨眷进行妥善安置，给予补偿。补偿可以实行货币补偿，也可以实行房屋产权调换;除国家另有规定外，归侨、侨眷可以自主选择补偿方式。货币补偿的金额和所调换房屋的价格，根据房屋的区位、用途、结构型式、建筑面积、装饰装修等因素，由归侨、侨眷与征用、拆迁人协商确定;协商不成的，以房地产市场评估价格确定。
> 归侨、侨眷获准出境定居的，出境定居前与其共同居住的配偶、子女、父母，可以继续租用归侨、侨眷原居住的公房，但应当将归侨、侨眷出境定居的情况告知公房出租单位;出境定居前按照国家和本省住房制度改革的规定购买的房屋，出境定居后权属不变。

[第 8 条 · 第二款的补偿定价 · 查看 Lean 形式化](山西省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的补偿定价。依法征用或拆迁归侨、侨眷私有房屋时，货币补偿金额或调换房屋价格经协商确定，协商不成按市场评估价格确定 -/
inductive CompensationPricing where
  | negotiated
  | marketAppraisal
  deriving DecidableEq

def compensationPricing (coveredOwner privateHome lawfulTakingOrDemolition agreement : Bool) :
    Option CompensationPricing :=
  if coveredOwner && privateHome && lawfulTakingOrDemolition then
    some (if agreement then .negotiated else .marketAppraisal)
  else none

theorem failedNegotiationUsesAppraisedPrice :
    compensationPricing true true true false = some .marketAppraisal := by
  rfl

example : compensationPricing true true true true = some .negotiated := by decide
example : compensationPricing true false true false = none := by decide
```

</details>

> 第九条　归侨学生、归侨子女和华侨在国内的子女，凭侨务行政主管部门出具的身份证明，报考本省由国家举办的非义务教育的中等学校的，其总分加15分，在同等条件下优先录取;报考本省由国家举办的非义务教育的高等学校的，其总分加10分，在同等条件下优先录取。
> 符合加分条件的考生，教育行政主管部门应当公示，接受公众监督。

[第 9 条 · 招生加分及同等条件下优先录取 · 查看 Lean 形式化](山西省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 招生加分及同等条件下优先录取。所列身份考生持侨务主管部门证明，报考本省国家举办的非义务教育中等或高等学校，分别加十五分或十分，并在同等条件下优先录取 -/
inductive AdmissionLevel where
  | secondary
  | higher

def statutoryAdmissionBenefit
    (coveredStudent officialProof inProvince stateRun nonCompulsory : Bool)
    (level : AdmissionLevel) : Nat × Bool :=
  if coveredStudent && officialProof && inProvince && stateRun && nonCompulsory then
    match level with
    | .secondary => (15, true)
    | .higher => (10, true)
  else (0, false)

theorem secondaryBonusExceedsHigherByFive :
    let secondary := statutoryAdmissionBenefit true true true true true .secondary
    let higher := statutoryAdmissionBenefit true true true true true .higher
    secondary.1 = higher.1 + 5 ∧ secondary.2 = true ∧ higher.2 = true := by
  decide

example : statutoryAdmissionBenefit true true true true true .secondary = (15, true) := by decide
example : statutoryAdmissionBenefit true false true true true .higher = (0, false) := by decide
```

</details>

### [山西省实施《中华人民共和国教师法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf)

索引公布日 1996-08-01。

> 第十三条　教育行政部门、学校主管部门应制定本地区、本部门教师的进修培训规划和实施方案;学校及其他教育机构应有计划地安排教师参加进修培训，对教师至少每三年培训一次;教师应接受规定的进修培训任务。
> 技工学校教师的进修培训规划和方案，由劳动行政部门制定和实施。

[第 13 条 · 教师进修培训 · 查看 Lean 形式化](山西省实施《中华人民共和国教师法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教师进修培训。学校及其他教育机构至少每三年安排一次教师培训 -/
def meetsTrainingFrequency (intervalYears : Nat) : Prop :=
  intervalYears ≤ 3

theorem intervalAboveThreeYearsFails (intervalYears : Nat) (h : 3 < intervalYears) :
    ¬ meetsTrainingFrequency intervalYears := by
  exact Nat.not_le_of_gt h

example : meetsTrainingFrequency 3 := by unfold meetsTrainingFrequency; decide
example : ¬ meetsTrainingFrequency 4 := by unfold meetsTrainingFrequency; decide
```

</details>

> 第十六条　教师的平均工资水平应当不低于或高于国家公务员的平均工资水平。国家补助、集体支付工资的教师的工资不得低于当地职工工资最低限额标准，逐步做到与当地国家支付工资的教师同工同酬。

[第 16 条 · 教师工资下限 · 查看 Lean 形式化](山西省实施《中华人民共和国教师法》办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教师工资下限。国家补助且由集体支付工资的教师适用当地职工工资最低限额 -/
def satisfiesLocalWageFloor (stateSubsidized collectivePay : Bool)
    (wage localMinimum : Nat) : Prop :=
  stateSubsidized = true → collectivePay = true → localMinimum ≤ wage

theorem coveredWageBelowMinimumFails (wage localMinimum : Nat) (h : wage < localMinimum) :
    ¬ satisfiesLocalWageFloor true true wage localMinimum := by
  intro complies
  exact Nat.not_le_of_gt h (complies rfl rfl)

example : satisfiesLocalWageFloor true true 100 100 := by
  intro _ _
  decide

example : ¬ satisfiesLocalWageFloor true true 99 100 := by
  exact coveredWageBelowMinimumFails 99 100 (by decide)
```

</details>

### [山西省实施《中华人民共和国村民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b)

索引公布日 2018-11-30，施行日 2019-01-01。

> 第十二条　人数较多或者居住分散的村，可以设立由村民委员会成员和村民代表组成的村民代表会议，讨论决定村民会议授权的事项.但是本办法第十一条第一项、第二项、第三项、第七项、第八项规定的职权应当由村民会议行使。
> 村民会议授权村民代表会议行使的职权可以在村民自治章程中明确。

[第 12 条 · 第一款的会议设立和授权范围 · 查看 Lean 形式化](山西省实施《中华人民共和国村民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的会议设立和授权范围。人数较多或居住分散的村可设村民代表会议，会议讨论决定的须为获授权事项，且不得涉及保留职权 -/
def isReservedVillagePower (item : Nat) : Bool :=
  [1, 2, 3, 7, 8].contains item

def mayDecideAsRepresentatives (manyResidents dispersed authorized : Bool)
    (item : Nat) : Bool :=
  (manyResidents || dispersed) && authorized && !isReservedVillagePower item

theorem reservedPowersStayWithVillageMeeting (manyResidents dispersed authorized : Bool)
    (item : Nat) (h : isReservedVillagePower item = true) :
    mayDecideAsRepresentatives manyResidents dispersed authorized item = false := by
  simp [mayDecideAsRepresentatives, h]

example : mayDecideAsRepresentatives false true true 4 = true := by decide
example : mayDecideAsRepresentatives true true true 8 = false := by decide
example : mayDecideAsRepresentatives true false false 4 = false := by decide
```

</details>

> 第十三条　村民代表的具体人数由村民会议讨论决定。
> 村民代表由村民按每五户至十五户推选一人，或者由各村民小组推选若干人。
> 按户推选村民代表的，应当由推选户十八周岁以上的户代表参加推选，具体推选户数由村民会议决定。
> 村民小组推选村民代表的，应当召开村民小组会议，由本村民小组有选举权的三分之二以上村民或者三分之二以上的户的代表参加，采用无记名投票或者举手表决方式，按得票数从高到低产生，但是每户只能产生一名村民代表。

[第 13 条 · 第四款的村民小组推选 · 查看 Lean 形式化](山西省实施《中华人民共和国村民委员会组织法》办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四款的村民小组推选。村民小组会议须满足有选举权村民或户代表达到对应总数三分之二的任一出席门槛，每户至多产生一名代表 -/
def reachesTwoThirds (present total : Nat) : Bool :=
  decide (2 * total ≤ 3 * present)

def meetsGroupSelectionChecks (votersPresent votersTotal householdsRepresented
    householdsTotal maxSelectedPerHousehold : Nat) : Bool :=
  (reachesTwoThirds votersPresent votersTotal ||
    reachesTwoThirds householdsRepresented householdsTotal) &&
  decide (maxSelectedPerHousehold ≤ 1)

theorem eitherQuorumSufficesWithHouseholdLimit
    (votersPresent votersTotal householdsRepresented householdsTotal maxSelectedPerHousehold : Nat)
    (quorum : reachesTwoThirds votersPresent votersTotal = true ∨
      reachesTwoThirds householdsRepresented householdsTotal = true)
    (limit : maxSelectedPerHousehold ≤ 1) :
    meetsGroupSelectionChecks votersPresent votersTotal householdsRepresented
      householdsTotal maxSelectedPerHousehold = true := by
  rcases quorum with first | second
  · simp [meetsGroupSelectionChecks, first, limit]
  · simp [meetsGroupSelectionChecks, second, limit]

example : meetsGroupSelectionChecks 4 9 4 6 1 = true := by decide
example : meetsGroupSelectionChecks 5 9 3 6 1 = false := by decide
example : meetsGroupSelectionChecks 6 9 4 6 2 = false := by decide
```

</details>

### [山西省实施《中华人民共和国森林法》办法](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d)

索引公布日 2021-07-29，施行日 2021-07-29。

> 第十三条　下列森林、林木和林地使用权不得转让:
> （一）权属不清的;
> （二）名胜古迹和革命纪念地内的;
> （三）自然保护区核心区、缓冲区内的;
> （四）属于珍贵、稀有、古老树木的;
> （五）其他依法禁止转让的。
> 除前款规定以外的森林、林木和林地使用权可以依法转让，也可以依法作价入股或者作为合资、合作造林、经营林木的出资、合作条件，但不得将林地改为非林地。
> 森林、林木和林地使用权的转让，按照国家有关规定执行。

[第 13 条 · 森林、林木和林地使用权转让 · 查看 Lean 形式化](山西省实施《中华人民共和国森林法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林、林木和林地使用权转让。将五类转让禁限情形与国家规定及不得改变林地用途的要求列入转让条件。 -/
def transferPermitted (unclearTitle historicSite reserveCoreOrBuffer protectedTrees
    otherLegalBan followsNationalRules preservesForestland : Bool) : Bool :=
  !(unclearTitle || historicSite || reserveCoreOrBuffer || protectedTrees || otherLegalBan) &&
    followsNationalRules && preservesForestland

theorem unclearTitleBarsTransfer (historicSite reserveCoreOrBuffer protectedTrees
    otherLegalBan followsNationalRules preservesForestland : Bool) :
    transferPermitted true historicSite reserveCoreOrBuffer protectedTrees otherLegalBan
      followsNationalRules preservesForestland = false := by
  rfl

example : transferPermitted false false false false false true true = true := by decide
example : transferPermitted false false true false false true true = false := by decide
```

</details>

> 第十六条　森林覆盖率达20%以上的县（市、区），经省人民政府批准，可以划为林区县（市、区）。

[第 16 条 · 县、市、区划为林区的条件 · 查看 Lean 形式化](山西省实施《中华人民共和国森林法》办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县、市、区划为林区的条件。用万分比表达森林覆盖率的输入，将达到百分之二十与省人民政府批准并列建模。 -/
def forestDistrictEligible (coverageBasisPoints : Nat) (provincialApproval : Bool) : Bool :=
  decide (2000 ≤ coverageBasisPoints) && provincialApproval

theorem designationNeedsProvincialApproval (coverageBasisPoints : Nat) :
    forestDistrictEligible coverageBasisPoints false = false := by
  unfold forestDistrictEligible
  simp

example : forestDistrictEligible 2000 true = true := by decide
example : forestDistrictEligible 1999 true = false := by decide
example : forestDistrictEligible 2100 false = false := by decide
```

</details>

### [山西省实施《中华人民共和国民办教育促进法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950)

索引公布日 2006-05-26。

> 第二十二条　民办学校对接受学历教育的受教育者收取费用的项目和标准，应当报人民政府价格主管部门批准并公示;对其他受教育者收取费用的项目和标准，应当报人民政府价格主管部门备案并公示。

[第 22 条 · 民办学校收费项目和标准的报批备案与公示 · 查看 Lean 形式化](山西省实施《中华人民共和国民办教育促进法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民办学校收费项目和标准的报批备案与公示。学历教育收费须由价格主管部门批准并公示，其他受教育者收费须报该部门备案并公示 -/
structure FeeProcedure where
  approvedByPriceAuthority : Bool
  filedWithPriceAuthority : Bool
  publiclyDisclosed : Bool

def meetsFeeProcedure (academicEducation : Bool) (steps : FeeProcedure) : Bool :=
  steps.publiclyDisclosed &&
    (if academicEducation then steps.approvedByPriceAuthority else steps.filedWithPriceAuthority)

theorem publicationRequiredForEveryFeeCategory (academicEducation : Bool) (steps : FeeProcedure)
    (h : steps.publiclyDisclosed = false) : meetsFeeProcedure academicEducation steps = false := by
  simp [meetsFeeProcedure, h]

example : meetsFeeProcedure true ⟨true, false, true⟩ = true := by decide
example : meetsFeeProcedure true ⟨false, true, true⟩ = false := by decide
example : meetsFeeProcedure false ⟨false, true, true⟩ = true := by decide
example : meetsFeeProcedure false ⟨true, false, true⟩ = false := by decide
```

</details>

> 第三十二条　人民政府教育行政部门或者劳动和社会保障行政部门对擅自举办但符合法律、法规规定条件的民办学校，可以责令其限期补办审批手续;对擅自举办且不符合法律、法规规定条件的民办学校，应当责令其限期整改，对逾期仍达不到法律、法规规定条件的，应当责令其停止办学。

[第 32 条 · 擅自举办民办学校的后续行政处置 · 查看 Lean 形式化](山西省实施《中华人民共和国民办教育促进法》办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自举办民办学校的后续行政处置。符合条件的可责令限期补办审批；不符合条件的应责令限期整改，逾期仍不符合的应责令停止办学 -/
inductive SchoolDisposition where
  | outsideArticle
  | mayOrderApprovalApplication
  | mustOrderRectification
  | mustOrderCessation
  deriving DecidableEq

def schoolDisposition (unauthorized meetsLegalConditions rectificationPeriodElapsed : Bool) :
    SchoolDisposition :=
  if !unauthorized then .outsideArticle
  else if meetsLegalConditions then .mayOrderApprovalApplication
  else if rectificationPeriodElapsed then .mustOrderCessation
  else .mustOrderRectification

theorem continuedNoncomplianceAfterDeadlineRequiresCessation :
    schoolDisposition true false true = .mustOrderCessation := by decide

example : schoolDisposition true false false = .mustOrderRectification := by decide
example : schoolDisposition true true false = .mayOrderApprovalApplication := by decide
example : schoolDisposition false false true = .outsideArticle := by decide
```

</details>

### [山西省实施《中华人民共和国渔业法》办法](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504)

索引公布日 2024-07-26，施行日 2024-07-26。

> 第十条　对于下列情形，各级人民政府应当采取具体措施，予以鼓励和扶持：
> （一）利用新开发的荒水、低洼地、盐碱地、荒滩地从事养殖业的；
> （二）从事渔业科学技术研究和新技术、新品种推广的；
> （三）专门从事水生动物、水生植物苗种生产的。

[第 10 条 · 各级人民政府的鼓励和扶持 · 查看 Lean 形式化](山西省实施《中华人民共和国渔业法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级人民政府的鼓励和扶持。利用列举的新开发土地或水面养殖、从事列举的渔业科研推广活动，或者专门生产水生生物苗种，任一情形触发鼓励和扶持义务 -/
def supportRequired (qualifyingNewSiteAquaculture researchOrPromotion dedicatedSeedProduction : Bool) :
    Bool :=
  qualifyingNewSiteAquaculture || researchOrPromotion || dedicatedSeedProduction

theorem dedicatedSeedProductionSuffices (newSite research : Bool) :
    supportRequired newSite research true = true := by
  cases newSite <;> cases research <;> decide

example : supportRequired true false false = true := by decide
example : supportRequired false false false = false := by decide
```

</details>

> 第十二条　依法取得全民所有或者集体所有的水域、滩地使用权从事养殖业和承包他人依法享有使用权的水域、滩地从事养殖业的，都负有保护和合理利用水域、滩地的义务，不得荒芜；无正当理由未从事养殖生产，或者放养量低于所在县（市、区）的同类养殖水域平均放养量60％的，应当视为荒芜。

[第 12 条 · 依法取得使用权或承包相关水域、滩地从事养殖的荒芜认定 · 查看 Lean 形式化](山西省实施《中华人民共和国渔业法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法取得使用权或承包相关水域、滩地从事养殖的荒芜认定。无正当理由未从事养殖生产，或者放养量低于所在县同类养殖水域平均放养量的百分之六十，应视为荒芜 -/
def deemedAbandoned (noProductionWithoutGoodReason : Bool)
    (stocking countyAverage : Nat) : Bool :=
  noProductionWithoutGoodReason || decide (5 * stocking < 3 * countyAverage)

theorem thresholdIsStrict (stocking countyAverage : Nat)
    (h : 5 * stocking = 3 * countyAverage) :
    deemedAbandoned false stocking countyAverage = false := by
  simp [deemedAbandoned, h]

example : deemedAbandoned false 59 100 = true := by decide
example : deemedAbandoned false 60 100 = false := by decide
example : deemedAbandoned true 60 100 = true := by decide
```

</details>

### [山西省实施《中华人民共和国科学技术普及法》办法](https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188)

索引公布日 2020-09-30，施行日 2020-09-30。

> 第十四条　报刊、广播、电视等新闻媒体应当开设科普宣传专版、专栏和专题节目，制作、发布公益性科普广告;省级电视台应当在专门频道中开展科普宣传。影视生产、发行和放映单位应当加强科普影视作品的制作、发行和放映;书刊出版、发行单位应当扶持科普书刊的出版、发行;综合性互联网站应当开设科普网页。

[第 14 条 · 新闻媒体和省级电视台 · 查看 Lean 形式化](山西省实施《中华人民共和国科学技术普及法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新闻媒体和省级电视台。省级电视台同时承担新闻媒体的一般科普宣传义务和在专门频道开展宣传的义务 -/
def mediaPublicityCompliant (provincialTv generalPublicity dedicatedChannel : Bool) :
    Prop :=
  generalPublicity = true ∧ (provincialTv = true → dedicatedChannel = true)

theorem provincialTelevisionMustMeetBothDuties (generalPublicity dedicatedChannel : Bool) :
    mediaPublicityCompliant true generalPublicity dedicatedChannel ↔
      generalPublicity = true ∧ dedicatedChannel = true := by
  simp [mediaPublicityCompliant]

example : mediaPublicityCompliant true true true := by
  unfold mediaPublicityCompliant
  decide

example : ¬ mediaPublicityCompliant true true false := by
  unfold mediaPublicityCompliant
  decide

example : mediaPublicityCompliant false true false := by
  unfold mediaPublicityCompliant
  decide
```

</details>

> 第二十六条　违反本办法规定，将政府投资建设的科普场馆、设施擅自改为他用的，由县级以上人民政府科学技术行政主管部门责令限期改正;情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分。侵占、毁损科普场馆、设施的，依法责令其停止侵害、恢复原状或者赔偿损失;构成犯罪的，依法追究刑事责任。

[第 26 条 · 政府投资科普场馆设施擅自改用 · 查看 Lean 形式化](山西省实施《中华人民共和国科学技术普及法》办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资科普场馆设施擅自改用。政府投资建设的科普场馆设施被擅自改为他用时，由县级以上政府科技行政主管部门责令限期改正。情节严重时依法处分相关直接责任人员 -/
def deadlineCorrectionRequired (publiclyFunded unauthorizedRepurposing : Bool) : Prop :=
  publiclyFunded = true ∧ unauthorizedRepurposing = true

def repurposingDisciplineRequired
    (publiclyFunded unauthorizedRepurposing serious : Bool) : Prop :=
  deadlineCorrectionRequired publiclyFunded unauthorizedRepurposing ∧ serious = true

theorem seriousRepurposingDisciplineImpliesCorrection
    (publiclyFunded unauthorizedRepurposing serious : Bool)
    (h : repurposingDisciplineRequired publiclyFunded unauthorizedRepurposing serious) :
    deadlineCorrectionRequired publiclyFunded unauthorizedRepurposing :=
  h.1

example : repurposingDisciplineRequired true true true := by
  unfold repurposingDisciplineRequired deadlineCorrectionRequired
  decide

example : ¬ repurposingDisciplineRequired true true false := by
  unfold repurposingDisciplineRequired deadlineCorrectionRequired
  decide

example : ¬ deadlineCorrectionRequired true false := by
  unfold deadlineCorrectionRequired
  decide
```

</details>

### [山西省实施《中华人民共和国老年人权益保障法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670)

索引公布日 2016-09-30。

> 第十五条　赡养人不履行赡养义务，经劝导、调解拒不改正的，县级以上人民政府负责老龄工作的机构可以帮助老年人申请法律援助，还可以向赡养人所在单位通报。

[第 15 条 · 协助申请法律援助及向单位通报的条件 · 查看 Lean 形式化](山西省实施《中华人民共和国老年人权益保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协助申请法律援助及向单位通报的条件。以未履行赡养义务以及经劝导、调解仍拒不改正为判断条件。 -/
def assistanceAllowed (failedDuty refusedAfterCounselingAndMediation : Bool) : Bool :=
  failedDuty && refusedAfterCounselingAndMediation

theorem failureRequiredForAssistance (refused : Bool) :
    assistanceAllowed false refused = false := rfl

example : assistanceAllowed true true = true := by decide
example : assistanceAllowed true false = false := by decide
```

</details>

> 第二十九条　养老机构的建设和运营依法享受税收优惠。
> 除法律、行政法规另有规定外，公益性养老机构建设免征有关行政事业性收费，对经营性养老机构建设减半征收有关行政事业性收费。养老机构用水、用电、用气、用热按居民生活类价格执行，使用电信、邮政、广播电视有线传输业务应当给予优惠。

[第 29 条 · 养老机构建设中的行政事业性收费 · 查看 Lean 形式化](山西省实施《中华人民共和国老年人权益保障法》办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老机构建设中的行政事业性收费。以收费减免比例及上位法例外建模，比例为相对于原应缴收费的百分数。 -/
def constructionFeePercent (hasLegalException isPublicBenefit : Bool) : Option Nat :=
  if hasLegalException then none else if isPublicBenefit then some 0 else some 50

theorem exceptionOverridesFeeRates (isPublicBenefit : Bool) :
    constructionFeePercent true isPublicBenefit = none := rfl

example : constructionFeePercent false true = some 0 := by decide
example : constructionFeePercent false false = some 50 := by decide
example : constructionFeePercent true true ≠ some 0 := by decide
```

</details>

### [山西省实施《中华人民共和国职业教育法》办法](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf)

索引公布日 2026-07-30，施行日 2026-09-01。

> 第十六条　举办职业学校和职业培训机构应当按照下列规定办理审批手续：
> （一）中等职业学校（技工学校除外）由所在地设区的市人民政府审批并向省人民政府教育行政部门备案；
> （二）技工学校由省人民政府人力资源社会保障行政部门审批；
> （三）技师学院由省人民政府审批；
> （四）职业培训机构由省人民政府人力资源社会保障行政部门、设区的市人民政府行政审批服务管理部门、县级人民政府行政审批服务管理部门按照有关规定审批；
> （五）高等职业学校按照国家和省有关规定办理。
> 本办法实施前设立的中等职业学校的变更和终止，由原审批机关按照程序办理。

[第 16 条 · 中等职业学校审批 · 查看 Lean 形式化](山西省实施《中华人民共和国职业教育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中等职业学校审批。新举办的非技工类中等职业学校由所在地设区的市人民政府审批，并向省人民政府教育行政部门备案 -/
def ordinarySecondaryVocationalSchoolProcedure
    (approvedByLocalCityGovernment filedWithProvincialEducationDepartment : Bool) : Bool :=
  approvedByLocalCityGovernment && filedWithProvincialEducationDepartment

theorem ordinarySecondaryVocationalSchoolRequiresBoth (approved filed : Bool) :
    ordinarySecondaryVocationalSchoolProcedure approved filed = true ↔
      approved = true ∧ filed = true := by
  cases approved <;> cases filed <;> decide

example : ordinarySecondaryVocationalSchoolProcedure true true = true := rfl
example : ordinarySecondaryVocationalSchoolProcedure true false = false := rfl
example : ordinarySecondaryVocationalSchoolProcedure false true = false := rfl
```

</details>

> 第三十五条　职业学校的教学设施建设符合条件的，按照有关规定免缴城市基础设施配套费。

[第 35 条 · 城市基础设施配套费 · 查看 Lean 形式化](山西省实施《中华人民共和国职业教育法》办法.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市基础设施配套费。职业学校的教学设施建设符合规定条件时免缴城市基础设施配套费 -/
def qualifiesForInfrastructureFeeExemption
    (vocationalSchool teachingFacilityConstruction meetsConditions : Bool) : Bool :=
  vocationalSchool && teachingFacilityConstruction && meetsConditions

theorem teachingConstructionQualifiesWhenConditionsMet (meetsConditions : Bool) :
    qualifiesForInfrastructureFeeExemption true true meetsConditions = meetsConditions := rfl

example : qualifiesForInfrastructureFeeExemption true true true = true := rfl
example : qualifiesForInfrastructureFeeExemption true true false = false := rfl
example : qualifiesForInfrastructureFeeExemption true false true = false := rfl
```

</details>

### [山西省实施《中华人民共和国道路交通安全法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1)

索引公布日 2013-08-01。

> 第二十三条　驾驶大、中型客车从事长途运输的驾驶人，应当有3年以上驾驶经历并在最近3年内无重大以上交通责任事故记录。

[第 23 条 · 大中型客车长途运输驾驶人 · 查看 Lean 形式化](山西省实施《中华人民共和国道路交通安全法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大中型客车长途运输驾驶人。须同时达到三年驾驶经历门槛以及最近三年无重大以上交通责任事故记录的要求 -/
def meetsLongDistanceDriverRequirements
    (drivingYears : Nat) (recentMajorResponsibilityAccident : Bool) : Prop :=
  3 ≤ drivingYears ∧ recentMajorResponsibilityAccident = false

theorem longDistanceDriverRequirements (years : Nat) (recent : Bool)
    (h : meetsLongDistanceDriverRequirements years recent) :
    3 ≤ years ∧ recent = false := h

example : meetsLongDistanceDriverRequirements 3 false := by
  unfold meetsLongDistanceDriverRequirements
  decide

example : ¬ meetsLongDistanceDriverRequirements 2 false := by
  unfold meetsLongDistanceDriverRequirements
  decide

example : ¬ meetsLongDistanceDriverRequirements 8 true := by
  unfold meetsLongDistanceDriverRequirements
  decide
```

</details>

> 第六十五条　公安机关交通管理部门及其交通警察对违反道路交通安全法律、行政法规和本办法规定的行为，应当及时纠正并依法予以处罚;情节轻微未影响道路通行的，应当指出其违法行为，给予口头警告后放行。

[第 65 条 · 违法行为的轻微情节分支 · 查看 Lean 形式化](山西省实施《中华人民共和国道路交通安全法》办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法行为的轻微情节分支。有道路交通违法行为、情节轻微且未影响道路通行时适用指出违法并口头警告后放行的分支 -/
def warningAndReleaseApplies
    (roadTrafficViolation minorCircumstances affectsPassage : Bool) : Bool :=
  roadTrafficViolation && minorCircumstances && !affectsPassage

theorem trafficImpactExcludesWarningAndRelease :
    warningAndReleaseApplies true true true = false := rfl

example : warningAndReleaseApplies true true false = true := rfl
example : warningAndReleaseApplies true false false = false := rfl
example : warningAndReleaseApplies false true false = false := rfl
```

</details>

### [山西省实施《中华人民共和国野生动物保护法》办法](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1)

索引公布日 2020-03-31，施行日 2020-03-31。

> 第十五条　禁止在相关自然保护区域建设法律法规规定不得建设的项目。兴建工业、民用设施或采石、开矿的，环境影响评价文件的审批部门在审批时，涉及国家和省重点保护野生动物的，按《野生动物保护法》相关规定执行。

[第 15 条 · 环境影响评价审批 · 查看 Lean 形式化](山西省实施《中华人民共和国野生动物保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境影响评价审批。工业、民用设施及采石、开矿项目在环评审批涉及国家或省重点保护野生动物时按上位法相关规定执行 -/
def appliesWildlifeReview (listedProject reviewing nationalProtected provincialProtected : Bool) : Bool :=
  listedProject && reviewing && (nationalProtected || provincialProtected)

theorem provincialProtectedReview :
    appliesWildlifeReview true true false true = true := rfl

example : appliesWildlifeReview true true true false = true := rfl
example : appliesWildlifeReview true false true true = false := rfl
example : appliesWildlifeReview false true true true = false := rfl
```

</details>

> 第三十六条　从省外引进的非国家重点保护的野生动物及其制品，应当经县级野生动物保护主管部门核准，其野生动物及其制品的保护和管理适用于本实施办法。

[第 36 条 · 引进事项核准 · 查看 Lean 形式化](山西省实施《中华人民共和国野生动物保护法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 引进事项核准。从省外引进非国家重点保护野生动物或其制品须经县级野生动物保护主管部门核准 -/
def introductionApprovalMet
    (fromOutside coveredObject nationallyProtected countyApproved : Bool) : Bool :=
  !(fromOutside && coveredObject && !nationallyProtected) || countyApproved

theorem outsideIntroductionNeedsApproval :
    introductionApprovalMet true true false false = false := rfl

example : introductionApprovalMet true true false true = true := rfl
example : introductionApprovalMet false true false false = true := rfl
example : introductionApprovalMet true true true false = true := rfl
```

</details>

### [山西省实施《中华人民共和国集会游行示威法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450)

索引公布日 1990-02-28。

> 第五条　在本省境内举行集会、游行、示威，除法律规定不需要申请的以外，必须依法向公安机关提出申请并获得许可。

[第 5 条 · 本省境内活动的申请许可义务 · 查看 Lean 形式化](山西省实施《中华人民共和国集会游行示威法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本省境内活动的申请许可义务。法律免于申请的情形适用例外，其余情形同时要求依法申请与获得许可 -/
def applicationRequirementMet (exempt applied authorized : Bool) : Bool :=
  exempt || (applied && authorized)

theorem permissionAloneDoesNotSuffice :
    applicationRequirementMet false false true = false := by decide

example : applicationRequirementMet true false false = true := by decide
example : applicationRequirementMet false true false = false := by decide
example : applicationRequirementMet false true true = true := by decide
```

</details>

> 第十一条　申请举行集会、游行、示威要求解决具体问题的，公安机关可以通知有关机关或者单位同集会、游行、示威的负责人协商解决问题，并可以将申请举行的时间推迟五日。
> 有关机关或者单位，对申请举行集会、游行、示威要求解决的具体问题，应当认真负责地协商解决或者作出负责的答复，不得推诿、拖延，并应在推迟日期的三日前将协商结果报告公安机关。

[第 11 条 · 协商结果报告期限 · 查看 Lean 形式化](山西省实施《中华人民共和国集会游行示威法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协商结果报告期限。按推迟日期前的剩余日数记录是否达到至少三日的要求 -/
def timelyConsultationReport (daysBeforePostponedDate : Nat) : Bool :=
  decide (3 ≤ daysBeforePostponedDate)

theorem threeDaysMeetsReportingDeadline :
    timelyConsultationReport 3 = true := by decide

example : timelyConsultationReport 6 = true := by decide
example : timelyConsultationReport 2 = false := by decide
```

</details>

### [山西省实施《中华人民共和国高等教育法》办法](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304)

索引公布日 2020-03-31，施行日 2020-09-01。

> 第十四条　高等学校可以根据实际需要和精简、效能原则，自主确定教学、科学研究、行政职能部门等内设机构的设置和人员配备，并按照有关规定设置流动岗位，用于吸引有创新实践经验的高层次人才到学校兼职。

[第 14 条 · 内设机构和人员配备 · 查看 Lean 形式化](山西省实施《中华人民共和国高等教育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 内设机构和人员配备。高校根据实际需要，并遵循精简和效能原则，自主确定内设机构及人员配备 -/
def internalPlanningAllowed (needed streamlined efficient : Bool) : Bool :=
  needed && streamlined && efficient

theorem internalPlanningRequiresEfficiency (needed streamlined : Bool) :
    internalPlanningAllowed needed streamlined false = false := by
  simp [internalPlanningAllowed]

example : internalPlanningAllowed true true true = true := by decide
example : internalPlanningAllowed true false true = false := by decide
```

</details>

> 第三十五条　省人民政府应当建立统筹协调工作机制，鼓励和支持本省高等学校之间教师互聘、学科专业共建、图书资料与实验室开放共享。

[第 35 条 · 高校校际合作 · 查看 Lean 形式化](山西省实施《中华人民共和国高等教育法》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高校校际合作。统筹机制条款列举教师互聘、学科专业共建、图书资料开放共享和实验室开放共享，合作发生于本省高校之间 -/
inductive Collaboration where
  | facultyHiring | disciplineDevelopment | librarySharing | laboratorySharing

def listedProvincialSupport (firstLocal secondLocal : Bool) (_ : Collaboration) : Bool :=
  firstLocal && secondLocal

theorem interUniversitySupportRequiresBothLocal (firstLocal : Bool) (activity : Collaboration) :
    listedProvincialSupport firstLocal false activity = false := by
  simp [listedProvincialSupport]

example : listedProvincialSupport true true .librarySharing = true := by decide
example : listedProvincialSupport false true .facultyHiring = false := by decide
```

</details>

### [山西省家庭教育促进条例](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095)

索引公布日 2018-05-31，施行日 2018-09-01。

> 第十条　父母或者其他监护人应当向幼儿园、学校了解未成年人的学习、生活情况，配合幼儿园、学校做好未成年人的教育工作。

[第 10 条 · 监护人与幼儿园、学校的教育配合 · 查看 Lean 形式化](山西省家庭教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监护人与幼儿园、学校的教育配合。父母或其他监护人应当向幼儿园、学校了解未成年人的学习和生活情况，并配合有关教育工作。 -/
def guardianEducationDutiesMet (askedAboutStudy askedAboutLife cooperated : Bool) : Bool :=
  askedAboutStudy && askedAboutLife && cooperated

theorem inquiryWithoutCooperationIsInsufficient (askedAboutStudy askedAboutLife : Bool) :
    guardianEducationDutiesMet askedAboutStudy askedAboutLife false = false := by
  simp [guardianEducationDutiesMet]

example : guardianEducationDutiesMet true true true = true := by decide
example : guardianEducationDutiesMet true false true = false := by decide
```

</details>

> 第三十五条　违反本条例规定，政府举办的幼儿园、中小学、中等职业学校以营利为目的开展家庭教育活动的，由县级以上人民政府教育行政部门责令改正，没收违法所得，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 35 条 · 政府举办学校以营利为目的开展家庭教育活动的处理 · 查看 Lean 形式化](山西省家庭教育促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府举办学校以营利为目的开展家庭教育活动的处理。所列情形由县级以上人民政府教育行政部门责令改正、没收违法所得，并对直接责任人员依法处分。 -/
inductive EducationProvider where
  | kindergarten
  | primaryOrSecondarySchool
  | secondaryVocationalSchool
  | other

def article35Response (provider : EducationProvider)
    (governmentRun familyEducationActivity profitPurpose : Bool) : Bool :=
  match provider with
  | .kindergarten | .primaryOrSecondarySchool | .secondaryVocationalSchool =>
    governmentRun && familyEducationActivity && profitPurpose
  | .other => false

theorem publicKindergartenWithoutProfitFallsOutsideArticle :
    article35Response .kindergarten true true false = false := by decide

example : article35Response .secondaryVocationalSchool true true true = true := by decide
example : article35Response .primaryOrSecondarySchool false true true = false := by decide
```

</details>

### [山西省家庭暴力预防和处置办法](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907)

索引公布日 2021-01-15，施行日 2021-03-01。

> 第七条　用人单位应当将反家庭暴力纳入员工行为规范，发现本单位人员有家庭暴力倾向的，应当给予批评教育，并做好家庭矛盾纠纷的调解、化解工作。

[第 7 条 · 用人单位发现本单位人员有家庭暴力倾向后的处理义务 · 查看 Lean 形式化](山西省家庭暴力预防和处置办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用人单位发现本单位人员有家庭暴力倾向后的处理义务。将批评教育、调解和化解分别纳入条件义务 -/
def employerFollowUp (tendencyFound education mediation resolution : Bool) : Bool :=
  !tendencyFound || (education && mediation && resolution)

theorem educationAloneDoesNotDischargeEmployerDuties (mediation resolution : Bool) :
    employerFollowUp true true mediation resolution = (mediation && resolution) := rfl

example : employerFollowUp true true true true = true := by decide
example : employerFollowUp true true true false = false := by decide
example : employerFollowUp false false false false = true := by decide
```

</details>

> 第十五条　家庭暴力情节较轻,依法不给予治安管理处罚的,由公安机关对加害人给予批评教育；具有下列情形之一的,应当出具告诫书:
> （一）受害人要求出具的；
> （二）未能取得受害人谅解的;
> （三）对未成年人、老年人、残疾人、孕期和哺乳期妇女、重病患者实施家庭暴力的;
> （四）因实施家庭暴力曾经被公安机关给予批评教育的;
> （五）其他依法应当出具告诫书的。

[第 15 条 · 情节较轻且依法不给予治安管理处罚时的告诫书 · 查看 Lean 形式化](山西省家庭暴力预防和处置办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 情节较轻且依法不给予治安管理处罚时的告诫书。将五项法定情形作为并列触发条件 -/
def writtenWarningRequired
    (minor noPublicOrderPenalty victimRequest noForgiveness
      protectedVictim previousPoliceEducation otherLegalGround : Bool) : Bool :=
  minor && noPublicOrderPenalty &&
    (victimRequest || noForgiveness || protectedVictim ||
      previousPoliceEducation || otherLegalGround)

theorem victimRequestSufficesForWrittenWarning
    (noForgiveness protectedVictim previousPoliceEducation otherLegalGround : Bool) :
    writtenWarningRequired true true true noForgiveness
      protectedVictim previousPoliceEducation otherLegalGround = true := rfl

example : writtenWarningRequired true true false false true false false = true := by decide
example : writtenWarningRequired true true false false false false false = false := by decide
example : writtenWarningRequired true false true false false false false = false := by decide
```

</details>

### [山西省小杂粮保护促进条例](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347)

索引公布日 2022-07-22，施行日 2022-10-01。

> 第二十六条　县级以上人民政府商务、农业农村、粮食和储备、供销等部门和单位应当通过举办或者组织小杂粮生产经营主体参加展销会、交易会、博览会、品牌发布会、专题推介会等形式，展示推介小杂粮产品。

[第 26 条 · 县级以上有关部门和单位的展示推介义务 · 查看 Lean 形式化](山西省小杂粮保护促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上有关部门和单位的展示推介义务。可以自行举办或组织生产经营主体参加展销会、交易会等活动，展示推介产品 -/
def usesListedPromotionAction (holdsEvent arrangesProducerParticipation : Bool) : Bool :=
  holdsEvent || arrangesProducerParticipation

theorem promotionNeedsListedAction :
    usesListedPromotionAction false false = false := rfl

example : usesListedPromotionAction true false = true := rfl
example : usesListedPromotionAction false true = true := rfl
example : usesListedPromotionAction false false = false := rfl
```

</details>

> 第二十九条　县级以上人民政府对参加小杂粮种植保险的投保人给予财政补贴。

[第 29 条 · 县级以上人民政府对投保人的财政补贴 · 查看 Lean 形式化](山西省小杂粮保护促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府对投保人的财政补贴。本条补贴以参加小杂粮种植保险为依据 -/
def subsidyApplies (participates isMinorGrainPlantingInsurance : Bool) : Bool :=
  participates && isMinorGrainPlantingInsurance

theorem otherInsuranceDoesNotTriggerSubsidy (participates : Bool) :
    subsidyApplies participates false = false := by
  cases participates <;> rfl

example : subsidyApplies true true = true := rfl
example : subsidyApplies true false = false := rfl
example : subsidyApplies false true = false := rfl
```

</details>

### [山西省就业促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181)

索引公布日 2012-11-29。

> 第九条　用人单位吸纳劳动者就业的，可以享受以下扶持政策:
> （一）属于劳动密集型小企业的，向所在地人力资源和社会保障行政部门申请小额担保贷款，由政府给予贴息支持;
> （二）吸纳就业困难人员的，按照国家和本省有关规定享受岗位补贴和社会保险补贴;
> （三）企业组织新录用人员培训的，享受职业培训补贴;
> （四）国家规定的税收优惠;
> （五）其他扶持政策。

[第 9 条 · 第二项 · 查看 Lean 形式化](山西省就业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。吸纳就业困难人员的用人单位按有关规定享受岗位补贴和社会保险补贴 -/
def qualifiesForHiringSubsidies (hiredWorkerWithDifficulty meetsApplicableRules : Bool) : Bool :=
  hiredWorkerWithDifficulty && meetsApplicableRules

theorem subsidies_require_hiring_worker_with_difficulty (meetsApplicableRules : Bool) :
    qualifiesForHiringSubsidies false meetsApplicableRules = false := by
  rfl

example : qualifiesForHiringSubsidies true true = true := by decide
example : qualifiesForHiringSubsidies true false = false := by decide
```

</details>

> 第十条　劳动者自主创业的，可以享受以下扶持政策:
> （一）向所在地人力资源和社会保障行政部门申请小额担保
> 贷款，政府对规定行业的项目给予贴息支持;
> （二）在创业初期参加创业培训的，享受创业培训补贴;
> （三）就业困难人员从事个体经营或者实现灵活就业的，享受社会保险补贴;
> （四）税收优惠和行政事业性收费减免;
> （五）其他扶持政策。

[第 10 条 · 第三项 · 查看 Lean 形式化](山西省就业促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项。就业困难人员从事个体经营或者实现灵活就业的，享受社会保险补贴 -/
def qualifiesForSocialInsuranceSubsidy (hasEmploymentDifficulty selfEmployed flexiblyEmployed : Bool) :
    Bool :=
  hasEmploymentDifficulty && (selfEmployed || flexiblyEmployed)

theorem either_employment_path_qualifies (selfEmployed flexiblyEmployed : Bool)
    (h : selfEmployed = true ∨ flexiblyEmployed = true) :
    qualifiesForSocialInsuranceSubsidy true selfEmployed flexiblyEmployed = true := by
  rcases h with h | h
  · simp [qualifiesForSocialInsuranceSubsidy, h]
  · simp [qualifiesForSocialInsuranceSubsidy, h]

example : qualifiesForSocialInsuranceSubsidy true false true = true := by decide
example : qualifiesForSocialInsuranceSubsidy false true true = false := by decide
```

</details>

### [山西省工程建设项目招标投标条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941)

索引公布日 2005-09-29。

> 第二十四条　评标委员会确定中标候选人后，招标人应当在5日内退还其他投标人交纳的投标保证金;在签订中标合同5日内，将投标保证金退还中标人和其他中标候选人。

[第 24 条 · 投标保证金返还 · 查看 Lean 形式化](山西省工程建设项目招标投标条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投标保证金返还。区分其他投标人与中标人及其他候选人，两组分别从候选人确定或合同签订起计算五日 -/
inductive BidderGroup where
  | nonCandidate
  | winnerOrOtherCandidate

def depositReturnedOnTime (group : BidderGroup)
    (daysSinceSelection daysSinceContract : Nat) : Prop :=
  match group with
  | .nonCandidate => daysSinceSelection ≤ 5
  | .winnerOrOtherCandidate => daysSinceContract ≤ 5

theorem bidDepositDeadline (selection contract : Nat) :
    depositReturnedOnTime .nonCandidate selection contract ∧
      depositReturnedOnTime .winnerOrOtherCandidate selection contract ↔
    selection ≤ 5 ∧ contract ≤ 5 := Iff.rfl

example : depositReturnedOnTime .winnerOrOtherCandidate 9 5 := by
  unfold depositReturnedOnTime
  decide

example : ¬ depositReturnedOnTime .nonCandidate 6 2 := by
  unfold depositReturnedOnTime
  decide
```

</details>

> 第二十九条　投标人认为工程建设项目招标投标活动不符合法律、法规规定的，有权向招标人提出异议，可以依法向有关行政监督部门投诉。有关行政监督部门应当根据各自的职责，按照规定进行调查、核实和处理，并将结果告知投诉人。

[第 29 条 · 投标人异议、投诉与结果告知 · 查看 Lean 形式化](山西省工程建设项目招标投标条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投标人异议、投诉与结果告知。投标人认为活动不合法时可异议及依法投诉，收到投诉的有关部门按职责处理并告知投诉人 -/
def bidderMayObject (believesActivityUnlawful : Bool) : Bool :=
  believesActivityUnlawful

def bidderMayFileComplaint (believesActivityUnlawful legalFilingConditionsMet : Bool) :
    Bool :=
  believesActivityUnlawful && legalFilingConditionsMet

def mustHandleAndNotify (complaintReceived withinDepartmentDuties : Bool) : Bool :=
  complaintReceived && withinDepartmentDuties

theorem complaintHandlingRequiresReceiptAndCompetence
    (complaintReceived withinDepartmentDuties : Bool) :
    mustHandleAndNotify complaintReceived withinDepartmentDuties = true ↔
      complaintReceived = true ∧ withinDepartmentDuties = true := by
  cases complaintReceived <;> cases withinDepartmentDuties <;> decide

example : bidderMayObject true = true ∧ bidderMayFileComplaint true true = true ∧
    mustHandleAndNotify true true = true := by decide

example : bidderMayFileComplaint true false = false ∧
    mustHandleAndNotify true false = false := by decide
```

</details>

### [山西省平安建设条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28)

索引公布日 2023-07-29，施行日 2023-09-01。

> 第十五条　有关国家机关应当对影响社会治安和稳定的突出问题开展专项整治，在专项整治中发现影响社会稳定的隐患和问题的，应当向相关主管部门提出书面意见和建议，相关主管部门应当及时处理并反馈。

[第 15 条 · 第十五条专项整治书面转办及反馈 · 查看 Lean 形式化](山西省平安建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十五条专项整治书面转办及反馈。有关国家机关在专项整治中发现影响社会稳定的隐患或问题时须提出书面意见和建议，相关主管部门须及时处理并反馈 -/
def art15Triggered (relevantAgency inSpecialReview affectsStability : Bool) : Bool :=
  relevantAgency && inSpecialReview && affectsStability

def art15ReferralCompliant (triggered writtenInput timelyHandling feedback : Bool) : Bool :=
  !triggered || (writtenInput && timelyHandling && feedback)

theorem art15_feedbackRequired (writtenInput : Bool) :
    art15ReferralCompliant true writtenInput true false = false := by
  cases writtenInput <;> decide

example : art15ReferralCompliant (art15Triggered true true true) true true true = true := by
  decide
example : art15ReferralCompliant (art15Triggered true true true) false true true = false := by
  decide
example : art15ReferralCompliant (art15Triggered true false true) false false false = true := by
  decide
```

</details>

> 第二十九条　任何组织和个人使用网络应当遵守法律、法规，遵守公共秩序，尊重社会公德，不得利用网络从事编造、传播虚假信息扰乱经济秩序和社会秩序的活动，不得在网络上发布侮辱、诽谤、侵犯他人隐私等信息。
> 有关国家机关应当依法惩治利用网络侵害他人合法权益的违法犯罪行为，维护正常网络秩序。

[第 29 条 · 第二十九条第一款禁止发布侵害权益的信息 · 查看 Lean 形式化](山西省平安建设条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十九条第一款禁止发布侵害权益的信息。将网络发布与侮辱、诽谤或侵犯他人隐私三类情形结合判断 -/
def art29ProhibitedPublication (onlinePublication insult defamation invadesPrivacy : Bool) : Bool :=
  onlinePublication && (insult || defamation || invadesPrivacy)

theorem art29_privacyAloneSuffices (insult defamation : Bool) :
    art29ProhibitedPublication true insult defamation true = true := by
  cases insult <;> cases defamation <;> decide

example : art29ProhibitedPublication true false true false = true := by decide
example : art29ProhibitedPublication true false false false = false := by decide
example : art29ProhibitedPublication false false false true = false := by decide
```

</details>

### [山西省平遥古城保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6)

索引公布日 2018-09-30，施行日 2018-12-03。

> 第十三条　古城区内除下列情形外，不得新增加建筑物，不得改建、扩建二层以上建筑物，不得建设地下空间：
> （一）古城保护规划确定为改造片区；
> （二）基础设施和公共服务设施建设需要；
> （三）原址曾有传统建筑，经论证可以复原，且不影响相邻关系。

[第 13 条 · 古城区内列举建设行为的复原例外 · 查看 Lean 形式化](山西省平遥古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古城区内列举建设行为的复原例外。在没有改造片区和设施建设事由时，传统建筑复原须满足原址、论证和相邻关系三个条件 -/
def constructionException (renewalArea facilityNeed priorTraditionalBuilding
    assessedRestorable preservesNeighborRelations : Bool) : Bool :=
  renewalArea || facilityNeed ||
    (priorTraditionalBuilding && assessedRestorable && preservesNeighborRelations)

theorem neighborImpactBlocksRestorationException (prior assessed : Bool) :
    constructionException false false prior assessed false = false := by
  cases prior <;> cases assessed <;> decide

example : constructionException false false true true true = true := by decide
example : constructionException false false true false true = false := by decide
example : constructionException true false false false false = true := by decide
```

</details>

> 第三十一条　公民、法人和其他组织自愿投资保护和修缮市、县级文物保护单位、未定级的不可移动文物、历史建筑的，在不改变所有权的前提下，可以依法享有一定期限的使用权。

[第 31 条 · 社会投资保护修缮的使用权 · 查看 Lean 形式化](山西省平遥古城保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会投资保护修缮的使用权。合格主体自愿投资保护和修缮列举对象并维持所有权时，可以依法享有一定期限的使用权 -/
inductive HeritageObject where
  | municipalOrCountyProtected
  | ungradedImmovableRelic
  | historicBuilding
  | other

def eligibleForTermUse (object : HeritageObject)
    (voluntaryProtectionAndRepairInvestment ownershipUnchanged : Bool) : Bool :=
  match object with
  | .municipalOrCountyProtected | .ungradedImmovableRelic | .historicBuilding =>
    voluntaryProtectionAndRepairInvestment && ownershipUnchanged
  | .other => false

theorem changedOwnershipBarsConditionalUse (object : HeritageObject) :
    eligibleForTermUse object true false = false := by
  cases object <;> decide

example : eligibleForTermUse .historicBuilding true true = true := by decide
example : eligibleForTermUse .other true true = false := by decide
```

</details>

### [山西省康养产业促进条例](https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce)

索引公布日 2021-09-29，施行日 2021-12-01。

> 第二条　本条例所称康养产业，是指以提高人民群众健康水平为核心形成的综合性产业，包括直接或者间接为康养活动提供物质或者非物质服务的养老、养生以及医疗、文化、体育、旅居等产业。

[第 2 条 · 产业定义所列服务方式 · 查看 Lean 形式化](山西省康养产业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业定义所列服务方式。以提高健康水平为核心，并直接或间接为康养活动提供物质或非物质服务 -/
def coversWellnessService (healthFocus direct indirect material intangible : Bool) : Bool :=
  healthFocus && (direct || indirect) && (material || intangible)

theorem indirectIntangibleHealthService :
    coversWellnessService true false true false true = true ∧
    coversWellnessService false false true false true = false :=
  ⟨rfl, rfl⟩

example : coversWellnessService true true false true false = true := rfl
example : coversWellnessService true true false false false = false := rfl
```

</details>

> 第十四条　鼓励康养产业经营者将小杂粮、红枣、核桃、沙棘等特色农产品以及连翘、黄芩、黄芪、党参、远志、款冬花、柴胡等道地优势中药材与康养项目相融合，开发具有山西特色的康养产业项目。

[第 14 条 · 特色农产品融合方向 · 查看 Lean 形式化](山西省康养产业促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特色农产品融合方向。对经营者将特色农产品与康养项目融合以开发山西特色项目作鼓励性规定 -/
def encouragedProductProject (operator integratesLocalProduce developsShanxiProject : Bool) : Bool :=
  operator && integratesLocalProduce && developsShanxiProject

theorem encouragesLocalProductIntegration (operator integrated localProject : Bool)
    (hOperator : operator = true) (hIntegrated : integrated = true)
    (hLocal : localProject = true) :
    encouragedProductProject operator integrated localProject = true := by
  simp [encouragedProductProject, hOperator, hIntegrated, hLocal]

example : encouragedProductProject true true true = true := rfl
example : encouragedProductProject true false true = false := rfl
```

</details>

### [山西省建筑市场管理条例](https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9)

索引公布日 2024-07-26，施行日 2024-10-01。

> 第三十八条　县级以上人民政府住房和城乡建设主管部门对建设工程企业资质依法实施监督管理时，通过单位注册登记的信息无法联系到建筑市场主体，向社会公告三个月后，相关建筑市场主体未作出回应的，可以按照不再符合资质标准要求予以处置。

[第 38 条 · 建设工程企业资质监督管理 · 查看 Lean 形式化](山西省建筑市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程企业资质监督管理。登记信息无法联系、向社会公告满三个月且未回应时，主管部门可以按不再符合资质标准要求处置 -/
def mayDisposeQualification (unreachable announced unanswered : Bool) (months : Nat) : Bool :=
  unreachable && announced && decide (3 ≤ months) && unanswered

theorem qualificationDispositionConditions (unreachable announced unanswered : Bool) (months : Nat) :
    mayDisposeQualification unreachable announced unanswered months = true ↔
      unreachable = true ∧ announced = true ∧ 3 ≤ months ∧ unanswered = true := by
  simp [mayDisposeQualification, Bool.and_eq_true, and_assoc]

example : mayDisposeQualification true true true 3 = true := by decide
example : mayDisposeQualification true true true 2 = false := by decide
example : mayDisposeQualification true true false 3 = false := by decide
```

</details>

> 第四十条　建设工程项目取得施工许可证后不再满足开工条件的，县级以上人民政府住房和城乡建设主管部门应当责令停止建设，限期整改。

[第 40 条 · 施工许可后开工条件监督 · 查看 Lean 形式化](山西省建筑市场管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工许可后开工条件监督。取得施工许可证后不再满足开工条件的，主管部门须同时责令停建和限期整改 -/
def requiredConstructionOrders (permit lostConditions : Bool) : Bool × Bool :=
  (permit && lostConditions, permit && lostConditions)

theorem postPermitOrdersRequired (permit lostConditions : Bool) :
    requiredConstructionOrders permit lostConditions = (true, true) ↔
      permit = true ∧ lostConditions = true := by
  cases permit <;> cases lostConditions <;> decide

example : requiredConstructionOrders true true = (true, true) := by decide
example : requiredConstructionOrders true false = (false, false) := by decide
```

</details>

### [山西省建设工程勘察设计管理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0)

索引公布日 2019-05-30，施行日 2019-05-30。

> 第四十三条　依照本条例规定，给予单位罚款处罚的，对单位直接负责的主管人员和其他直接责任人员处单位罚款数额百分之五以上百分之十以下的罚款。

[第 43 条 · 单位罚款与直接责任人员的个人罚款 · 查看 Lean 形式化](山西省建设工程勘察设计管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位罚款与直接责任人员的个人罚款。单位受罚且个人属于两类直接责任人员之一时，以单位罚款数额为基数适用百分之五至百分之十的闭区间 -/
inductive PersonnelRole where
  | directlyResponsibleManager
  | otherDirectlyResponsiblePerson
  | other
  deriving DecidableEq

def personnelFineWithinRange (unitFinedUnderRegulation : Bool) (role : PersonnelRole)
    (unitFine personalFine : Nat) : Prop :=
  unitFinedUnderRegulation = true ∧
    (role = .directlyResponsibleManager ∨ role = .otherDirectlyResponsiblePerson) ∧
    5 * unitFine ≤ 100 * personalFine ∧ 100 * personalFine ≤ 10 * unitFine

theorem personalFineRequiresUnitFineAndUpperBound {unitFined : Bool}
    {role : PersonnelRole} {unitFine personalFine : Nat}
    (h : personnelFineWithinRange unitFined role unitFine personalFine) :
    unitFined = true ∧ 100 * personalFine ≤ 10 * unitFine :=
  ⟨h.1, h.2.2.2⟩

example : personnelFineWithinRange true .directlyResponsibleManager 1000 50 := by
  unfold personnelFineWithinRange
  decide

example : ¬ personnelFineWithinRange true .otherDirectlyResponsiblePerson 1000 101 := by
  unfold personnelFineWithinRange
  decide
```

</details>

> 第四十六条　本条例规定的责令停业整顿、降低资质等级和吊销资质证书、资格证书的行政处罚，由颁发资质证书、资格证书的机关决定；其他行政处罚，由县级以上人民政府有关行政监督部门依据法定职权范围决定。

[第 46 条 · 行政处罚决定机关的权限分配 · 查看 Lean 形式化](山西省建设工程勘察设计管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚决定机关的权限分配。列明的停业整顿、降级和吊销事项由发证机关决定，其他处罚要求相关行政监督部门达到县级以上并依法享有该职权 -/
inductive SurveyDesignPenalty where
  | suspensionForRectification
  | qualificationDowngrade
  | organizationCertificateRevocation
  | practitionerCertificateRevocation
  | other

def authorizedPenaltyAuthority (penalty : SurveyDesignPenalty)
    (certificateIssuer relevantSupervisoryDepartment countyLevelOrHigher
      withinStatutoryPowers : Bool) : Prop :=
  match penalty with
  | .suspensionForRectification | .qualificationDowngrade
  | .organizationCertificateRevocation | .practitionerCertificateRevocation =>
    certificateIssuer = true
  | .other =>
    relevantSupervisoryDepartment = true ∧ countyLevelOrHigher = true ∧
      withinStatutoryPowers = true

theorem otherPenaltyRequiresStatutoryJurisdiction
    {issuer department county powers : Bool}
    (h : authorizedPenaltyAuthority .other issuer department county powers) :
    department = true ∧ county = true ∧ powers = true :=
  h

example : authorizedPenaltyAuthority .qualificationDowngrade true false false false := by
  unfold authorizedPenaltyAuthority
  decide

example : ¬ authorizedPenaltyAuthority .other true true true false := by
  unfold authorizedPenaltyAuthority
  decide
```

</details>

### [山西省建设工程抗震设防条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9)

索引公布日 2019-05-30，施行日 2019-05-30。

> 第十二条　建设工程的项目申请报告或者可行性研究报告应当包含抗震设防要求的内容；未包含经确定的抗震设防要求内容的，项目审批部门不予批复。

[第 12 条 · 项目审批的报告内容 · 查看 Lean 形式化](山西省建设工程抗震设防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目审批的报告内容。所提交的项目申请报告或可行性研究报告未包含经确定的抗震设防要求时，审批部门不予批复 -/
inductive ProjectReportKind where
  | application
  | feasibilityStudy
  deriving DecidableEq

def article12BarsApproval (kind : ProjectReportKind)
    (containsDeterminedRequirements : Bool) : Bool :=
  ((kind == .application) || (kind == .feasibilityStudy)) &&
    !containsDeterminedRequirements

theorem missingRequirementsBarsBothReportKinds (kind : ProjectReportKind) :
    article12BarsApproval kind false = true := by
  cases kind <;> rfl

example : article12BarsApproval .application false = true := rfl
example : article12BarsApproval .feasibilityStudy true = false := rfl
```

</details>

> 第十六条　省住房和城乡建设主管部门应当组织抗震设防专家委员会对下列建设工程在初步设计阶段进行抗震设防专项审查：
> (一)超限高层建筑工程；
> (二)《建筑抗震设计规范》规定以外结构形式的建筑工程；
> (三)采用国家标准以外的新技术、新材料的建筑工程；
> (四)国家建筑工程抗震设防分类标准中特殊设防类建筑工程。

[第 16 条 · 初步设计专项审查 · 查看 Lean 形式化](山西省建设工程抗震设防条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 初步设计专项审查。四类工程任一符合时，省住房和城乡建设主管部门应组织专家委员会在初步设计阶段专项审查 -/
def article16RequiresExpertReview (preliminaryDesign limitExceedingHighRise
    structureOutsideDesignCode technologyOrMaterialOutsideNationalStandard
    specialClassification : Bool) : Bool :=
  preliminaryDesign && (limitExceedingHighRise || structureOutsideDesignCode ||
    technologyOrMaterialOutsideNationalStandard || specialClassification)

theorem specialClassificationTriggersPreliminaryReview (highRise structureForm innovation : Bool) :
    article16RequiresExpertReview true highRise structureForm innovation true = true := by
  cases highRise <;> cases structureForm <;> cases innovation <;> rfl

example : article16RequiresExpertReview true false true false false = true := rfl
example : article16RequiresExpertReview false true true true true = false := rfl
example : article16RequiresExpertReview true false false false false = false := rfl
```

</details>

### [山西省开发区条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40)

索引公布日 2026-09-24，施行日 2026-09-24。

> 第十七条　县级以上人民政府应当明确开发区财政体制，完善开发区财政预算管理制度，有条件的开发区可以实行财政独立核算。
> 设区的市、县（市、区）人民政府应当与开发区建立合理的投入和收益分配制度，支持和促进开发区可持续发展。
> 县级以上人民政府应当建立健全开发区资产、负债登记管理制度，加强对开发区管理机构以及运营公司举债、融资的约束和监督，防范化解债务风险。

[第 17 条 · 开发区财政核算及收益分配 · 查看 Lean 形式化](山西省开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区财政核算及收益分配。区分开发区独立核算的条件与所在地政府建立投入和收益分配制度的职责 -/
inductive LocalGovernment where
  | prefectureCity | countyLevel | other

def independentAccountingPermitted (hasConditions : Bool) : Bool :=
  hasConditions

def investmentAndRevenueSystemRequired : LocalGovernment → Bool
  | .prefectureCity | .countyLevel => true
  | .other => false

theorem distributionDutyDespiteNoIndependentAccounting (government : LocalGovernment)
    (h : government = .prefectureCity ∨ government = .countyLevel) :
    independentAccountingPermitted false = false ∧
      investmentAndRevenueSystemRequired government = true := by
  rcases h with h | h <;> subst government <;> decide

example : independentAccountingPermitted true = true ∧
    investmentAndRevenueSystemRequired .countyLevel = true := by decide
example : independentAccountingPermitted false = false ∧
    investmentAndRevenueSystemRequired .other = false := by decide
```

</details>

> 第十九条　开发区管理机构对权限范围内的审批事项，应当简化审批流程，推行一个窗口受理、集中办理、限时办结，为企业、投资创业者提供一站式、代办制等优质、便捷服务，其他建设、运营、服务等事务，可以通过市场化方式委托给专业机构办理。

[第 19 条 · 开发区审批与其他事务办理 · 查看 Lean 形式化](山西省开发区条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区审批与其他事务办理。权限范围内的审批事项适用窗口受理、集中办理和限时办结；其他建设、运营、服务事务可按市场化方式委托专业机构 -/
inductive ZoneMatter where
  | approvalWithinAuthority | approvalOutsideAuthority
  | otherConstruction | otherOperation | otherService
  deriving DecidableEq

structure ApprovalDuties where
  singleWindow : Bool
  centralizedProcessing : Bool
  timeLimitedCompletion : Bool
  deriving DecidableEq

def approvalDuties (matter : ZoneMatter) : ApprovalDuties :=
  let applicable := decide (matter = .approvalWithinAuthority)
  ⟨applicable, applicable, applicable⟩

def marketEntrustmentPermitted : ZoneMatter → Bool
  | .otherConstruction | .otherOperation | .otherService => true
  | .approvalWithinAuthority | .approvalOutsideAuthority => false

theorem approvalDutiesAndOtherEntrustment :
    approvalDuties .approvalWithinAuthority = ⟨true, true, true⟩ ∧
    marketEntrustmentPermitted .otherConstruction = true ∧
    marketEntrustmentPermitted .otherOperation = true ∧
    marketEntrustmentPermitted .otherService = true := by decide

example : (approvalDuties .approvalWithinAuthority).singleWindow = true := by decide
example : approvalDuties .approvalOutsideAuthority = ⟨false, false, false⟩ ∧
    marketEntrustmentPermitted .approvalOutsideAuthority = false := by decide
```

</details>

### [山西省征兵工作条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e)

索引公布日 2025-09-24，施行日 2025-10-01。

> 第五条　县级以上人民政府将征兵工作所需经费列入本级财政预算，专款专用。

[第 5 条 · 县级以上政府征兵经费 · 查看 Lean 形式化](山西省征兵工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上政府征兵经费。所需经费列入本级财政预算并专款专用 -/
def fundingCompliant (inSameLevelBudget earmarked : Bool) : Bool :=
  inSameLevelBudget && earmarked

theorem funding_requires_both (inSameLevelBudget earmarked : Bool)
    (h : fundingCompliant inSameLevelBudget earmarked = true) :
    inSameLevelBudget = true ∧ earmarked = true := by
  cases inSameLevelBudget <;> cases earmarked <;> simp_all [fundingCompliant]

example : fundingCompliant true true = true := by decide
example : fundingCompliant true false = false := by decide
```

</details>

> 第二十七条　县级以上人民政府可以为应征公民购买人身意外伤害保险。
> 应征公民按照兵役机关通知，返乡、返校参加应征的，县级人民政府兵役机关可以给予差旅费补助。

[第 27 条 · 应征公民差旅费补助 · 查看 Lean 形式化](山西省征兵工作条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应征公民差旅费补助。应征公民按照兵役机关通知返乡或返校参加应征时，县级兵役机关可以给予差旅费补助 -/
def travelSubsidyAllowed (perNotice returnedHome returnedToSchool participated : Bool) : Bool :=
  perNotice && (returnedHome || returnedToSchool) && participated

theorem notified_school_return_allows_subsidy (returnedHome : Bool) :
    travelSubsidyAllowed true returnedHome true true = true := by
  cases returnedHome <;> rfl

example : travelSubsidyAllowed true true false true = true := by decide
example : travelSubsidyAllowed false false true true = false := by decide
example : travelSubsidyAllowed true false true false = false := by decide
```

</details>

### [山西省律师执业条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7)

索引公布日 2000-09-27。

> 第十一条　律师承办业务，由律师事务所统一接受委托，签订书面委托合同。当事人指明律师的，律师事务所一般应当予以满足。
> 律师承办业务，由律师事务所依照国家规定的收费项目统一收费，收费标准除政府定价和政府指导价外，其余由双方协商确定。律师事务所不得收取国家规定项目之外的费用。
> 律师承办业务，应当出示律师执业证书、律师事务所专用介绍信、当事人委托书等相关证件。

[第 11 条 · 第二款收费规则 · 查看 Lean 形式化](山西省律师执业条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款收费规则。收费须属于国家规定项目并由律师事务所统一收取，政府定价和政府指导价之外须双方协商 -/
def lawyerFeeComplies (listed collectedByFirm governmentPrice guidedPrice negotiated : Bool) : Bool :=
  listed && collectedByFirm && (governmentPrice || guidedPrice || negotiated)

theorem unlistedFeeFails (firm government guided negotiated : Bool) :
    lawyerFeeComplies false firm government guided negotiated = false := by
  rfl

example : lawyerFeeComplies true true false false true = true := by decide
example : lawyerFeeComplies true true false false false = false := by decide
```

</details>

> 第二十八条　任何单位和公民都有权向律师事务所、律师协会或者司法行政部门检举律师在执业中的违法违纪行为，受理机关和组织应当依法查处并在三个月内予以答复。

[第 28 条 · 检举答复 · 查看 Lean 形式化](山西省律师执业条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检举答复。受理机关或组织应依法查处并在三个月内答复 -/
def complaintHandlingComplies (lawfullyHandled : Bool) (replyMonths : Nat) : Prop :=
  lawfullyHandled = true ∧ replyMonths ≤ 3

theorem lawfulHandlingRequired {months : Nat}
    (h : complaintHandlingComplies false months) : False := by
  cases h.1

example : complaintHandlingComplies true 3 := by
  unfold complaintHandlingComplies
  decide
example : ¬ complaintHandlingComplies true 4 := by
  unfold complaintHandlingComplies
  decide
```

</details>

### [山西省志愿服务条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a)

索引公布日 2019-07-31，施行日 2019-10-01。

> 第十七条　需要志愿服务的组织或者个人，可以通过志愿服务信息系统发布所需志愿服务真实、准确、完整的信息，并说明在志愿服务过程中可能发生的风险，也可以向志愿服务组织提出申请。志愿服务组织对志愿服务需求信息进行核实和风险评估，并及时予以回复。

[第 17 条 · 信息系统发布途径 · 查看 Lean 形式化](山西省志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息系统发布途径。在信息系统发布需求时，信息须真实、准确、完整并说明可能发生的风险 -/
def eligibleSystemListing (truthful accurate complete riskDisclosed : Bool) : Bool :=
  truthful && accurate && complete && riskDisclosed

theorem eligibleSystemListingDisclosesRisk (truthful accurate complete riskDisclosed : Bool)
    (h : eligibleSystemListing truthful accurate complete riskDisclosed = true) :
    riskDisclosed = true := by
  exact (Bool.and_eq_true_iff.mp h).2

example : eligibleSystemListing true true true true = true := by decide
example : eligibleSystemListing true true true false = false := by decide
```

</details>

> 第二十七条　公共文化场所、交通枢纽场站、旅游景区等场所的管理者或者经营者应当为志愿者开展志愿服务活动提供支持和帮助。
> 鼓励国家机关、企业事业单位、社会团体以及基层群众性自治组织利用单位职工活动中心等场所，设立志愿服务站，为志愿者开展志愿服务活动提供支持和帮助。

[第 27 条 · 明确列举场所的支持义务 · 查看 Lean 形式化](山西省志愿服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 明确列举场所的支持义务。公共文化场所、交通枢纽场站和旅游景区的管理者或经营者应为志愿者在该场所开展志愿服务活动提供支持和帮助 -/
def venueSupportDuty (listedVenue manager operator volunteerActivity : Bool) : Bool :=
  listedVenue && (manager || operator) && volunteerActivity

theorem scenicAreaOperatorMustSupport (manager : Bool) :
    venueSupportDuty true manager true true = true := by
  cases manager <;> decide

example : venueSupportDuty true false true true = true := by decide
example : venueSupportDuty true false true false = false := by decide
```

</details>

### [山西省慈善事业促进条例](https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761)

索引公布日 2021-03-31，施行日 2021-07-01。

> 第十七条　慈善组织自设立登记或者认定时起，可以凭标注慈善组织属性的登记证书向财政部门申领公益事业捐赠票据。

[第 17 条 · 慈善组织申领公益事业捐赠票据 · 查看 Lean 形式化](山西省慈善事业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 慈善组织申领公益事业捐赠票据。自设立登记或认定时起，凭标注慈善组织属性的登记证书向财政部门申领 -/
def mayApplyForDonationReceipts
    (registered recognized certificateMarked : Bool) : Bool :=
  (registered || recognized) && certificateMarked

theorem recognized_may_apply (registered : Bool) :
    mayApplyForDonationReceipts registered true true = true := by
  cases registered <;> rfl

example : mayApplyForDonationReceipts true false true = true := rfl
example : mayApplyForDonationReceipts false true false = false := rfl
example : mayApplyForDonationReceipts false false true = false := rfl
```

</details>

> 第二十条　省人民政府设立"山西慈善奖"，每两年表彰一次。
> 设区的市、县（市、区）人民政府根据国家和省有关规定，对在慈善事业发展中做出突出贡献的自然人、法人和非法人组织给予表彰。
> 受到县级以上人民政府慈善事业相关表彰奖励的个人，因本人或者家庭生活遇到困难的，民政部门或者慈善组织应当优先给予救助。

[第 20 条 · 个人优先救助 · 查看 Lean 形式化](山西省慈善事业促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人优先救助。个人获县级以上人民政府慈善事业相关表彰奖励，且本人或家庭生活困难，民政部门或慈善组织应当优先给予救助 -/
def hasPriorityForRelief
    (individual awardedByCountyOrAbove ownHardship familyHardship : Bool) : Bool :=
  individual && awardedByCountyOrAbove && (ownHardship || familyHardship)

theorem recognized_person_with_family_hardship_has_priority (ownHardship : Bool) :
    hasPriorityForRelief true true ownHardship true = true := by
  cases ownHardship <;> rfl

example : hasPriorityForRelief true true true false = true := rfl
example : hasPriorityForRelief true false false true = false := rfl
example : hasPriorityForRelief true true false false = false := rfl
```

</details>

### [山西省技术市场管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d)

索引公布日 2006-08-04，施行日 2006-08-04。

> 第十六条　凡有利于生产力的发展，能够取得经济效益和社会效益，产权明确，符合有关法律、法规和政策规定的技术，均可以进行贸易，不受地域、部门和所有制形式的限制。

[第 16 条 · 一般技术贸易准入 · 查看 Lean 形式化](山西省技术市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般技术贸易准入。技术须有利于生产力发展，能取得经济和社会效益，产权明确，并符合法律、法规和政策规定 -/
def article16TradePermitted (productivity economicBenefit socialBenefit
    clearTitle compliant : Bool) : Bool :=
  productivity && economicBenefit && socialBenefit && clearTitle && compliant

theorem tradePermittedWithAllConditions
    (productivity economicBenefit socialBenefit clearTitle compliant : Bool)
    (hProductivity : productivity = true) (hEconomic : economicBenefit = true)
    (hSocial : socialBenefit = true) (hTitle : clearTitle = true)
    (hCompliant : compliant = true) :
    article16TradePermitted productivity economicBenefit socialBenefit
      clearTitle compliant = true := by
  simp [article16TradePermitted, hProductivity, hEconomic, hSocial, hTitle, hCompliant]

example : article16TradePermitted true true true true true = true := rfl
example : article16TradePermitted true true true false true = false := rfl
example : article16TradePermitted true true false true true = false := rfl
```

</details>

> 第二十五条　技术合同的出让方可以向所在地技术合同登记机构申请登记。
> 技术受让方可在签订技术合同后到当地技术合同登记机构备案。

[第 25 条 · 技术合同登记与备案 · 查看 Lean 形式化](山西省技术市场管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术合同登记与备案。出让方可向所在地技术合同登记机构申请登记，受让方签订合同后可向当地技术合同登记机构备案 -/
inductive Article25Party where
  | transferor
  | transferee

inductive Article25Request where
  | registration
  | filing

def article25MayApply (party : Article25Party) (request : Article25Request)
    (localAgency signed : Bool) : Bool :=
  match party, request with
  | .transferor, .registration => localAgency
  | .transferee, .filing => localAgency && signed
  | _, _ => false

theorem localRecordFilingRequiresSignedContract (signed : Bool) :
    article25MayApply .transferee .filing true signed = signed := rfl

example : article25MayApply .transferee .filing true false = false := rfl
example : article25MayApply .transferor .registration true true = true := rfl
example : article25MayApply .transferee .filing false true = false := rfl
example : article25MayApply .transferee .filing true true = true := rfl
```

</details>

### [山西省抗旱条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f)

索引公布日 2011-05-27。

> 第十六条　县级以上人民政府水行政主管部门应当组织做好下列水源工程及其配套设施的建设、管理和维护，保障严重干旱期间辖区居民基本生活用水和重点生产用水需求:
> （一）人口相对集中区、成片饮用浅层井水区和季节性缺水区的城镇抗旱应急备用水源工程;
> （二）农村饮用水抗旱应急备用水源工程;
> （三）粮食主产区、商品粮基地、经济作物商品基地、畜牧业生产基地的抗旱应急水源工程。
> 抗旱应急水源由县级以上人民政府防汛抗旱指挥机构负责启用和调度。

[第 16 条 · 第一款所列水源工程的组织管理 · 查看 Lean 形式化](山西省抗旱条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所列水源工程的组织管理。按城镇应急备用、农村饮用备用和重点生产应急三类工程判定是否列入水行政主管部门的建设、管理和维护职责 -/
inductive SourceProject where
  | urbanEmergencyReserve (inConcentratedPopulation shallowWellDrinking seasonalShortage : Bool)
  | ruralDrinkingEmergencyReserve
  | productionEmergency (mainGrain commodityGrain commercialCrop livestockBase : Bool)
  | other

def requiresWaterDepartmentManagement : SourceProject → Bool
  | .urbanEmergencyReserve concentrated shallow seasonal => concentrated || shallow || seasonal
  | .ruralDrinkingEmergencyReserve => true
  | .productionEmergency mainGrain commodityGrain commercialCrop livestock =>
      mainGrain || commodityGrain || commercialCrop || livestock
  | .other => false

theorem mainGrainEmergencySourceCovered (commodityGrain commercialCrop livestock : Bool) :
    requiresWaterDepartmentManagement (.productionEmergency true commodityGrain commercialCrop livestock) =
      true := rfl

example : requiresWaterDepartmentManagement (.urbanEmergencyReserve false false true) = true := rfl
example : requiresWaterDepartmentManagement (.productionEmergency false false false false) = false := rfl
```

</details>

> 第二十四条　发布严重干旱或者特大干旱预警后，县级以上人民政府防汛抗旱指挥机构除采取本条例第二十三条第一款规定的措施外，还应当向本级人民政府申请采取下列措施:
> （一）压减供水指标;
> （二）限制或者暂停高耗水的工业、服务业等行业用水;
> （三）限制或者暂停排放工业污水;
> （四）缩小农业供水范围或者减少农业供水量;
> （五）限时或者限量供应城镇居民生活用水;
> （六）其他措施。
> 有关部门和单位应当在采取前款规定的措施三日前发布公告，告知有关单位和个人。

[第 24 条 · 第二款的提前公告 · 查看 Lean 形式化](山西省抗旱条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的提前公告。对属于第一款的措施，按措施采取日前至少三日发布公告并告知有关单位和个人检查公告义务 -/
def satisfiesAdvanceNotice (coveredMeasure announcementIssued partiesInformed : Bool)
    (daysBefore : Nat) : Bool :=
  !coveredMeasure || (announcementIssued && partiesInformed && decide (3 ≤ daysBefore))

theorem twoDaysNoticeInsufficient : satisfiesAdvanceNotice true true true 2 = false := rfl

example : satisfiesAdvanceNotice true true true 3 = true := rfl
example : satisfiesAdvanceNotice true true false 4 = false := rfl
```

</details>

### [山西省政务数据管理与应用办法](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54)

索引公布日 2020-11-27，施行日 2021-01-01。

> 第七条　省人民政府应当依托全省一体化在线政务服务平台，推动政务数据应用，加强业务协同，优化服务流程，提升"一网通办"服务效能。
> 全省政务服务事项应当全部纳入全省一体化在线政务服务平台，实现咨询、申请、受理、审查、决定、收费、证照制作等全流程在线办理。
> 县级以上人民政府及其有关部门政务服务业务办理系统应当与全省一体化在线政务服务平台全面对接，并依托其支撑能力，实现系统间事项集中发布、服务集中提供、功能深度融合、业务协同办理。

[第 7 条 · 第二款：事项纳入与在线办理 · 查看 Lean 形式化](山西省政务数据管理与应用办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款：事项纳入与在线办理。以省内政务服务事项为适用条件，要求纳入统一平台并支持各办理阶段 -/
def onlineServiceCompliant (provincialService onUnifiedPlatform allApplicableStepsOnline : Bool) : Bool :=
  !provincialService || (onUnifiedPlatform && allApplicableStepsOnline)

theorem incompleteOnlineServiceFails :
    onlineServiceCompliant true true false = false := by decide

example : onlineServiceCompliant true true true = true := by decide
example : onlineServiceCompliant true false true = false := by decide
```

</details>

> 第十四条　政务服务实施机构应当在确保国家安全、商业秘密和个人合法权益不受损害的前提下，及时确定可开放的政务数据，但是依法不予公开的除外。
> 依法不予公开的政务数据涉及特定自然人、法人和非法人组织重大利益关系的，经利害关系人申请，根据有关规定可以向其开放。

[第 14 条 · 第二款：定向开放 · 查看 Lean 形式化](山西省政务数据管理与应用办法.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款：定向开放。以依法不予公开、重大利益关系、利害关系人申请和有关规定允许为定向开放条件 -/
def targetedOpeningAllowed
    (legallyNonpublic significantInterest interestedPartyApplied rulesPermit : Bool) : Bool :=
  legallyNonpublic && significantInterest && interestedPartyApplied && rulesPermit

theorem targetedOpeningNeedsApplication (nonpublic related permitted : Bool) :
    targetedOpeningAllowed nonpublic related false permitted = false := by
  simp [targetedOpeningAllowed]

example : targetedOpeningAllowed true true true true = true := by decide
example : targetedOpeningAllowed true false true true = false := by decide
```

</details>

### [山西省教育督导条例](https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3)

索引公布日 2022-07-22，施行日 2022-10-01。

> 第十条　兼职督学的通信、交通、食宿、劳务等教育督导工作费用，由组织实施教育督导的机构承担。

[第 10 条 · 兼职督学的教育督导工作费用 · 查看 Lean 形式化](山西省教育督导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 兼职督学的教育督导工作费用。兼职督学因教育督导工作产生的通信、交通、食宿、劳务等费用，由组织实施教育督导的机构承担 -/
def organizerPaysExpense (partTimeSupervisor educationSupervisionExpense : Bool) : Bool :=
  partTimeSupervisor && educationSupervisionExpense

theorem organizerPaysPartTimeExpense (partTimeSupervisor educationSupervisionExpense : Bool) :
    organizerPaysExpense partTimeSupervisor educationSupervisionExpense = true ↔
      partTimeSupervisor = true ∧ educationSupervisionExpense = true := by
  cases partTimeSupervisor <;> cases educationSupervisionExpense <;> decide

example : organizerPaysExpense true true = true := rfl
example : organizerPaysExpense true false = false := rfl
example : organizerPaysExpense false true = false := rfl
```

</details>

> 第二十四条　督导报告应当作为县级以上人民政府或者相关主管部门考核、评价被督导单位以及考核、奖惩其主要负责人的重要依据。

[第 24 条 · 督导报告作为考核评价及奖惩的重要依据 · 查看 Lean 形式化](山西省教育督导条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 督导报告作为考核评价及奖惩的重要依据。县级以上人民政府或相关主管部门在考核评价被督导单位、考核奖惩其主要负责人时，应当将督导报告作为重要依据 -/
def usesReportAsImportantBasis (countyOrHigherGovernment competentDepartment
    unitEvaluation principalAssessmentOrRewardDiscipline : Bool) : Bool :=
  (countyOrHigherGovernment || competentDepartment) &&
    (unitEvaluation || principalAssessmentOrRewardDiscipline)

theorem departmentUsesReportForPrincipal (countyOrHigherGovernment unitEvaluation : Bool) :
    usesReportAsImportantBasis countyOrHigherGovernment true unitEvaluation true = true := by
  cases countyOrHigherGovernment <;> cases unitEvaluation <;> rfl

example : usesReportAsImportantBasis true false true false = true := rfl
example : usesReportAsImportantBasis false true false true = true := rfl
example : usesReportAsImportantBasis false false false true = false := rfl
example : usesReportAsImportantBasis true false false false = false := rfl
```

</details>

### [山西省数字经济促进条例](https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88)

索引公布日 2022-12-09，施行日 2023-01-01。

> 第四十条　省人民政府及政务信息管理部门应当统筹推进全省一体化在线政务服务平台等建设，推动"一网通办"政务服务、"一网协同"政府运行、"一网统管"省域治理。
> 鼓励和支持推进"多卡合一"、"多码合一"基本公共服务数字化应用，建立多元参与、功能完备的数字化生活网络。

[第 40 条 · 省级一体化在线政务服务 · 查看 Lean 形式化](山西省数字经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省级一体化在线政务服务。对省人民政府及政务信息管理部门，检查平台建设和三项推进事项 -/
def onlineGovernanceComplete (platform services operations governance : Bool) : Bool :=
  platform && services && operations && governance

theorem onlineGovernanceRequiresAllThree (platform services operations governance : Bool)
    (h : onlineGovernanceComplete platform services operations governance = true) :
    services = true ∧ operations = true ∧ governance = true := by
  cases platform <;> cases services <;> cases operations <;> cases governance <;>
    simp_all [onlineGovernanceComplete]

example : onlineGovernanceComplete true true true true = true := by decide
example : onlineGovernanceComplete true true true false = false := by decide
```

</details>

> 第四十七条　数据资源开发利用应当遵守法律、法规，尊重社会公德和伦理，遵守商业道德和职业道德，诚实守信，履行数据安全保护义务，承担社会责任，不得危害国家安全、公共利益，不得损害个人、组织的合法权益。

[第 47 条 · 数据资源开发利用的权益保护 · 查看 Lean 形式化](山西省数字经济促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数据资源开发利用的权益保护。仅检查公共利益及个人、组织合法权益受到侵害的情形 -/
def dataUsePassesRightsCheck (publicHarm individualHarm organizationHarm : Bool) : Bool :=
  !publicHarm && !individualHarm && !organizationHarm

theorem individualHarmFailsRightsCheck (publicHarm organizationHarm : Bool) :
    dataUsePassesRightsCheck publicHarm true organizationHarm = false := by
  simp [dataUsePassesRightsCheck]

example : dataUsePassesRightsCheck false false false = true := by decide
example : dataUsePassesRightsCheck false false true = false := by decide
```

</details>

### [山西省整沟治理促进条例](https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59)

索引公布日 2022-12-09，施行日 2023-01-01。

> 第八条　整沟治理可以通过开展全域土地综合整治，实施农用地整理、建设用地整理、生态保护修复、土地复垦等，促进耕地保护和土地集约节约利用，改善生态环境。

[第 8 条 · 全域土地综合整治路径 · 查看 Lean 形式化](山西省整沟治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全域土地综合整治路径。列举四种可用于整沟治理的整治活动 -/
inductive LandMeasure where
  | farmland | constructionLand | ecologicalRestoration | reclamation | other
  deriving DecidableEq

def listedLandMeasure (measure : LandMeasure) : Bool :=
  measure == .farmland || measure == .constructionLand ||
    measure == .ecologicalRestoration || measure == .reclamation

theorem listedLandMeasures :
    listedLandMeasure .farmland = true ∧ listedLandMeasure .constructionLand = true ∧
      listedLandMeasure .ecologicalRestoration = true ∧ listedLandMeasure .reclamation = true := by
  decide

example : listedLandMeasure .reclamation = true := by decide
example : listedLandMeasure .other = false := by decide
```

</details>

> 第二十一条　县级以上人民政府及其有关部门在整沟治理促进工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任；对直接负责的主管人员和其他直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任。

[第 21 条 · 整沟治理职责追究 · 查看 Lean 形式化](山西省整沟治理促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 整沟治理职责追究。适用主体在整沟治理促进工作中不履职或不正确履职，触发依法追责 -/
def accountabilityApplies (coveredAuthority promotionWork omitted improper : Bool) : Bool :=
  coveredAuthority && promotionWork && (omitted || improper)

theorem improperPerformanceTriggersAccountability (omitted : Bool) :
    accountabilityApplies true true omitted true = true := by
  cases omitted <;> decide

example : accountabilityApplies true true true false = true := by decide
example : accountabilityApplies true false true false = false := by decide
example : accountabilityApplies true true false false = false := by decide
```

</details>

### [山西省文物保护条例](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553)

索引公布日 2025-06-04，施行日 2025-07-01。

> 第十四条　国有不可移动文物由使用人负责管理；没有使用人的，根据文物保护单位的级别，由县级以上人民政府设置专门机构或者指定机构负责管理。
> 非国有不可移动文物由所有人或者使用人负责管理。

[第 14 条 · 不可移动文物管理责任 · 查看 Lean 形式化](山西省文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动文物管理责任。区分所有制和使用人是否存在，确定可负责管理的主体 -/
inductive RelicManager
  | user | owner | governmentEstablishedOrDesignatedInstitution
  deriving DecidableEq

def relicCanBeManagedBy (stateOwned hasUser : Bool) (manager : RelicManager) : Prop :=
  match stateOwned, hasUser with
  | true, true => manager = .user
  | true, false => manager = .governmentEstablishedOrDesignatedInstitution
  | false, true => manager = .owner ∨ manager = .user
  | false, false => manager = .owner

theorem unusedStateOwnedRelicRequiresDesignatedInstitution {manager : RelicManager}
    (h : relicCanBeManagedBy true false manager) :
    manager = .governmentEstablishedOrDesignatedInstitution := h

example : relicCanBeManagedBy false true .owner := Or.inl rfl
example : ¬ relicCanBeManagedBy true true .owner := by
  intro h
  cases h
```

</details>

> 第二十三条　国有省级文物保护单位中的纪念建筑物或者古建筑，除可以建立博物馆、文物保管所或者辟为参观游览场所外，改作其他用途的，应当由设区的市人民政府征得省人民政府文物行政部门审核同意后，报省人民政府批准。

[第 23 条 · 国有省级文物建筑改作其他用途的审批 · 查看 Lean 形式化](山西省文物保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有省级文物建筑改作其他用途的审批。纪念建筑物和古建筑改作其他用途时，设区的市人民政府先取得省文物行政部门审核同意，再报省人民政府批准 -/
inductive ProtectedBuildingUse
  | museum | relicRepository | visitorSite | other
  deriving DecidableEq

def satisfiesReuseApproval (stateOwnedProvincialProtected historicalBuilding : Bool)
    (newUse : ProtectedBuildingUse) (municipalSubmissionAfterReview provincialApproval : Bool) : Prop :=
  (stateOwnedProvincialProtected = true ∧ historicalBuilding = true ∧ newUse = .other) →
    municipalSubmissionAfterReview = true ∧ provincialApproval = true

theorem otherUseNeedsProvincialApproval {submitted approved : Bool}
    (h : satisfiesReuseApproval true true .other submitted approved) : approved = true :=
  (h ⟨rfl, rfl, rfl⟩).2

example : satisfiesReuseApproval true true .other true true :=
  fun _ => ⟨rfl, rfl⟩
example : ¬ satisfiesReuseApproval true true .other true false := by
  intro h
  cases otherUseNeedsProvincialApproval h
```

</details>

### [山西省旅游发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc)

索引公布日 2024-07-26，施行日 2024-11-01。

> 第三条　旅游业发展坚持中国共产党的领导，贯彻新发展理念，坚持守正创新、提质增效、融合发展，统筹政府与市场、供给与需求、保护与开发、国内与国际、发展与安全，实现社会效益、经济效益和生态效益相统一。

[第 3 条 · 条末三类效益统一 · 查看 Lean 形式化](山西省旅游发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条末三类效益统一。以社会、经济、生态效益均纳入统一目标为本模型的合取检验 -/
def unifiedTourismBenefits (social economic ecological : Bool) : Bool :=
  social && economic && ecological

theorem missingEcologicalBenefitFails (social economic : Bool) :
    unifiedTourismBenefits social economic false = false := by
  cases social <;> cases economic <;> rfl

example : unifiedTourismBenefits true true true = true := rfl
example : unifiedTourismBenefits true true false = false := rfl
```

</details>

### [山西省旅游条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538)

索引公布日 2017-12-01，施行日 2018-01-01。

> 第四十一条　旅行社组织旅游，除不可抗力的原因外，未经旅游者书面同意，不得擅自改变线路，变更服务项目，降低服务标准和加收费用。因服务项目价格下调或者不可抗力而减少服务项目的，旅行社应当退还相应的费用。
> 旅行社组织旅游，应当投保旅行社责任保险，向旅游者推荐相关的旅游者个人保险。

[第 41 条 · 首款擅自变更限制 · 查看 Lean 形式化](山西省旅游条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款擅自变更限制。旅行社组织旅游时，擅自变更线路或服务项目、降低标准或加收费用，且没有不可抗力及旅游者书面同意，构成该款禁止的情形 -/
def unauthorizedTourChange
    (forceMajeure writtenConsent routeChanged serviceChanged loweredStandard extraFee : Bool) : Bool :=
  !forceMajeure && !writtenConsent && (routeChanged || serviceChanged || loweredStandard || extraFee)

theorem serviceChangeProhibited (forceMajeure writtenConsent : Bool) :
    unauthorizedTourChange forceMajeure writtenConsent false true false false =
      (!forceMajeure && !writtenConsent) := by
  cases forceMajeure <;> cases writtenConsent <;> decide

example : unauthorizedTourChange false false false true false false = true := by decide
example : unauthorizedTourChange false true false true false false = false := by decide
example : unauthorizedTourChange true false false true false false = false := by decide
```

</details>

> 第五十一条　旅游管理部门发现旅游经营者的服务质量不符合国家标准或者行业标准的，应当通知其限期整改;经整改仍不符合要求，通知有关主管部门进行处理;属于旅游经营诚信单位的，应当取消其旅游经营诚信单位资格，并向社会公告。

[第 51 条 · 旅游经营诚信单位资格处理 · 查看 Lean 形式化](山西省旅游条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游经营诚信单位资格处理。对服务质量不符国家标准或者行业标准且经整改仍不符合要求的诚信单位，旅游管理部门应取消诚信单位资格并向社会公告 -/
def requiresQualificationRevocationAndNotice
    (failsNational failsIndustry stillFailsAfterCorrection integrityOperator : Bool) : Bool :=
  (failsNational || failsIndustry) && stillFailsAfterCorrection && integrityOperator

theorem persistentDefectQualificationAction
    (stillFailsAfterCorrection integrityOperator : Bool) :
    requiresQualificationRevocationAndNotice false true stillFailsAfterCorrection integrityOperator =
      (stillFailsAfterCorrection && integrityOperator) := by
  cases stillFailsAfterCorrection <;> cases integrityOperator <;> decide

example : requiresQualificationRevocationAndNotice true false true true = true := by decide
example : requiresQualificationRevocationAndNotice true false false true = false := by decide
example : requiresQualificationRevocationAndNotice false true true false = false := by decide
```

</details>

### [山西省无线电管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c)

索引公布日 2017-05-19，施行日 2017-09-01。

> 第二十一条　广播电视、公安、气象、民航、铁路、电力、轨道交通、公众移动通信等设台较多的单位，应当确定专职人员，做好本单位无线电管理工作。

[第 21 条 · 设台较多单位的内部管理 · 查看 Lean 形式化](山西省无线电管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设台较多单位的内部管理。以是否设台较多判定是否负有确定专职人员的义务，专职人员负责本单位无线电管理 -/
inductive RadioSector where
  | broadcasting | meteorology | railway | electricity | other

structure RadioOrganization where
  sector : RadioSector
  operatesManyStations : Bool

def requiresDedicatedRadioStaff (organization : RadioOrganization) : Bool :=
  organization.operatesManyStations

theorem radioSectorAloneDoesNotRequireStaff (sector : RadioSector) :
    requiresDedicatedRadioStaff ⟨sector, false⟩ = false := by
  rfl

example : requiresDedicatedRadioStaff ⟨.railway, true⟩ = true := by decide
example : requiresDedicatedRadioStaff ⟨.broadcasting, false⟩ = false := by decide
```

</details>

> 第二十二条　除微功率短距离无线电发射设备外，生产或者进口其他无线电发射设备的，应当按照国家规定取得型号核准证，设备应当具有型号核准代码。

[第 22 条 · 无线电发射设备型号核准 · 查看 Lean 形式化](山西省无线电管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无线电发射设备型号核准。对生产、进口的无线电发射设备适用型号核准证及型号核准代码要求，微功率短距离无线电发射设备除外 -/
inductive EquipmentActivity where
  | manufacture | importation | other

def radioTypeApprovalRequired (activity : EquipmentActivity)
    (isLowPowerShortRange : Bool) : Bool :=
  match activity with
  | .manufacture | .importation => !isLowPowerShortRange
  | .other => false

def satisfiesRadioTypeApproval (activity : EquipmentActivity)
    (isLowPowerShortRange hasCertificate hasApprovalCode : Bool) : Bool :=
  !radioTypeApprovalRequired activity isLowPowerShortRange ||
    (hasCertificate && hasApprovalCode)

theorem shortRangeLowPowerExemption :
    radioTypeApprovalRequired .manufacture true = false ∧
    radioTypeApprovalRequired .importation true = false := by
  decide

example : satisfiesRadioTypeApproval .importation false true true = true := by decide
example : satisfiesRadioTypeApproval .manufacture false true false = false := by decide
```

</details>

### [山西省未成年人保护条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919)

索引公布日 2023-09-22，施行日 2024-01-01。

> 第二十九条　营业性娱乐场所、酒吧、互联网上网服务、电竞酒店等营业场所应当在显著位置设置未成年人禁入、限入标志，设立专人专岗管理；对难以判明是否是未成年人的，应当要求其出示身份证件。
> 剧本娱乐经营场所应当在经营场所和剧本脚本的显著位置标注娱乐活动内容、场景适龄提示。除国家法定节假日、休息日以及寒暑假期外，不得向未成年人提供剧本娱乐服务。

[第 29 条 · 第二款服务日期限制 · 查看 Lean 形式化](山西省未成年人保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款服务日期限制。向未成年人提供剧本娱乐服务时，法定节假日、休息日及寒暑假期均属于日期例外 -/
def scriptEntertainmentProhibited (servesMinor statutoryHoliday restDay schoolVacation : Bool) : Bool :=
  servesMinor && !(statutoryHoliday || restDay || schoolVacation)

theorem scriptEntertainmentOnOrdinaryDay :
    scriptEntertainmentProhibited true false false false = true := by decide

example : scriptEntertainmentProhibited true false true false = false := by decide
example : scriptEntertainmentProhibited true false false true = false := by decide
example : scriptEntertainmentProhibited false false false false = false := by decide
```

</details>

> 第三十六条　网络产品和服务提供者应当建立健全未成年人保护机制和网络合规制度，明确专门负责未成年人保护的人员及岗位职责，依法履行未成年人保护义务，并遵守下列规定：
> （一）建立便捷、合理、有效的投诉和举报渠道，向社会公开投诉、举报方式等信息，及时受理、处理涉及未成年人的投诉、举报；
> （二）建立网络信息生产和传播自查、内部审核制度，发现存在可能影响、危害未成年人身心健康或者利用网络对未成年人实施违法犯罪行为的，应当及时采取必要措施；
> （三）设置防沉迷技术措施，不得向未成年人提供诱导沉迷的产品和服务，针对未成年人使用产品和服务设置时间管理、权限管理、消费管理等功能，提示在上网服务设施和智能终端产品上安装未成年人网络保护软件，不得在每日二十二时至次日八时向未成年人提供网络游戏服务；
> （四）建立未成年人个人信息保护制度，发现未成年人通过网络发布私密信息的，应当及时提示，并采取必要的保护措施；
> （五）建立未成年人网络欺凌预警预防机制，设立紧急防护功能；设置便利未成年人及其监护人保全遭受网络欺凌证据、行使通知权利的功能、渠道；
> （六）向未成年人提供人工智能产品和算法推荐服务的，应当便于未成年人获取有益身心健康的信息，不得推送可能引发模仿不安全行为、诱导不良嗜好或者违反社会公德等影响未成年人身心健康的信息；
> （七）法律、行政法规关于未成年人网络保护的其他规定。

[第 36 条 · 第三项网络游戏夜间服务限制 · 查看 Lean 形式化](山西省未成年人保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项网络游戏夜间服务限制。在合法小时取值内，每日二十二时起至次日八时前，禁止向未成年人提供网络游戏服务 -/
def minorGameServiceProhibited (servesMinor : Bool) (hour : Fin 24) : Bool :=
  servesMinor && (decide (22 ≤ hour.val) || decide (hour.val < 8))

theorem minorGameServiceOvernightBoundary :
    minorGameServiceProhibited true 22 = true ∧
    minorGameServiceProhibited true 7 = true ∧
    minorGameServiceProhibited true 8 = false := by decide

example : minorGameServiceProhibited true 0 = true := by decide
example : minorGameServiceProhibited true 21 = false := by decide
example : minorGameServiceProhibited false 23 = false := by decide
```

</details>

### [山西省机关运行保障条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17)

索引公布日 2020-11-27，施行日 2020-11-27。

> 第六条　县级以上机关事务管理部门是机关运行保障工作的主管部门，负责本级机关运行保障的组织实施，指导下级机关运行保障工作。
> 省机关事务管理部门制定全省机关运行保障制度、标准和集中统一管理事项指导目录，对全省机关运行保障工作进行统筹指导和监督管理。
> 县级以上人民政府发展和改革、财政、自然资源、住房和城乡建设等部门根据职责分工，负责机关运行保障相关工作。

[第 6 条 · 机关事务主管职责 · 查看 Lean 形式化](山西省机关运行保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关事务主管职责。县级以上机关事务管理部门组织实施本级机关运行保障并指导下级 -/
inductive GovernmentTier where
  | township | county | prefecture | province
  deriving DecidableEq

inductive SupportRole where
  | implement | guide
  deriving DecidableEq

inductive SupportLevel where
  | same | lower | other
  deriving DecidableEq

def hasSupportRole (tier : GovernmentTier) (agencyAffairs : Bool)
    (role : SupportRole) (level : SupportLevel) : Bool :=
  tier != .township && agencyAffairs &&
    ((role == .implement && level == .same) || (role == .guide && level == .lower))

theorem county_and_province_support_roles :
    hasSupportRole .county true .implement .same = true ∧
    hasSupportRole .province true .guide .lower = true := by decide

example : hasSupportRole .prefecture true .guide .lower = true := by decide
example : hasSupportRole .township true .implement .same = false := by decide
example : hasSupportRole .county false .implement .same = false := by decide
```

</details>

> 第二十一条　机关公务用车实行统一制度规范，分级分类管理。县级以上机关事务管理部门对本级机关公务用车的编制、配备、更新、使用、处置等实行集中统一管理，推动公务出行本级统一服务保障和异地联动服务保障。

[第 21 条 · 公务用车集中管理 · 查看 Lean 形式化](山西省机关运行保障条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公务用车集中管理。县级以上机关事务管理部门集中统一管理本级机关公务用车的编制、配备、更新、使用和处置 -/
inductive VehicleMatter where
  | quota | allocation | replacement | use | disposal | other

def centrallyManagedVehicleMatter (tier : GovernmentTier) (agencyAffairs
    sameLevel officialVehicle : Bool) (matter : VehicleMatter) : Bool :=
  let listed := match matter with
    | .quota | .allocation | .replacement | .use | .disposal => true
    | .other => false
  tier != .township && agencyAffairs && sameLevel && officialVehicle && listed

theorem same_level_official_vehicle_management (tier : GovernmentTier)
    (eligible : tier ≠ .township) :
    centrallyManagedVehicleMatter tier true true true .replacement = true ∧
    centrallyManagedVehicleMatter tier true true true .disposal = true := by
  cases tier <;> first | exact (eligible rfl).elim | decide

example : centrallyManagedVehicleMatter .county true true true .allocation = true := by decide
example : centrallyManagedVehicleMatter .province true false true .use = false := by decide
```

</details>

### [山西省村民委员会选举办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828)

索引公布日 2011-07-28，施行日 2011-07-28。

> 第五条　村民委员会每届任期三年，届满后应当在三个月内进行换届选举。
> 村民委员会因特殊原因不能按时换届选举的，乡（镇）人民政府应当报县（市、区）人民政府批准，但选举工作最迟应当在上届村民委员会任期届满之日起六个月内完成。

[第 5 条 · 换届选举完成期限 · 查看 Lean 形式化](山西省村民委员会选举办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 换届选举完成期限。任期三年。一般应在届满后三个月内完成；因特殊原因不能按时换届的，乡镇政府应报县级政府批准，最迟期限为届满后六个月 -/
def electionTimely (monthsAfterTerm : Nat) (specialCause countyApproval : Bool) : Prop :=
  monthsAfterTerm ≤ 3 ∨
    (specialCause = true ∧ countyApproval = true ∧ monthsAfterTerm ≤ 6)

theorem lateElectionExceedsMaximum (months : Nat) (specialCause countyApproval : Bool)
    (late : 6 < months) : ¬ electionTimely months specialCause countyApproval := by
  intro timely
  rcases timely with ordinary | ⟨_, _, extension⟩
  · omega
  · omega

example : electionTimely 3 false false := by
  exact Or.inl (by decide)
example : electionTimely 6 true true := by
  exact Or.inr ⟨rfl, rfl, by decide⟩
example : ¬ electionTimely 4 true false := by
  unfold electionTimely
  decide
```

</details>

> 第二十三条　村民委员会成员的候选人，由本村选民直接投票提名产生。
> 村民委员会成员候选人的名额应当多于应选名额。主任、副主任的候选人应当分别比应选人数多一人;委员的候选人应当比应选人数多一至三人。

[第 23 条 · 直接投票提名和候选人名额 · 查看 Lean 形式化](山西省村民委员会选举办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接投票提名和候选人名额。由本村选民直接投票提名；主任、副主任候选人各比应选人数多一人，委员候选人多一至三人 -/
def nominationComplies (directVillageVote : Bool)
    (chiefSeats deputySeats memberSeats chiefCandidates deputyCandidates memberCandidates : Nat) : Prop :=
  directVillageVote = true ∧ chiefCandidates = chiefSeats + 1 ∧
    deputyCandidates = deputySeats + 1 ∧ memberSeats + 1 ≤ memberCandidates ∧
    memberCandidates ≤ memberSeats + 3

theorem nominationsExceedSeats (direct : Bool) (cs ds ms cc dc mc : Nat)
    (valid : nominationComplies direct cs ds ms cc dc mc) :
    cs < cc ∧ ds < dc ∧ ms < mc := by
  rcases valid with ⟨_, chiefs, deputies, members, _⟩
  exact ⟨by omega, by omega, by omega⟩

example : nominationComplies true 1 1 3 2 2 6 := by
  unfold nominationComplies
  decide
example : ¬ nominationComplies true 1 1 3 2 2 7 := by
  unfold nominationComplies
  decide
```

</details>

### [山西省林木种子条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784)

索引公布日 2025-09-24，施行日 2025-09-24。

> 第七条　财政投资或者以财政投资为主的造林项目和国有林业单位造林，应当根据林业和草原主管部门制定的计划使用适宜本生态区域的林木良种，并优先选用当地的良种壮苗，实行合同管理。

[第 7 条 · 财政出资或国有林业单位造林的合同管理 · 查看 Lean 形式化](山西省林木种子条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政出资或国有林业单位造林的合同管理。财政投资、以财政投资为主或由国有林业单位造林的项目实行合同管理 -/
def contractManagementRequired (publicInvestment mainlyPublic stateForestry : Bool) : Bool :=
  publicInvestment || mainlyPublic || stateForestry

theorem contractManagementForMainPublicFunding (publicInvestment stateForestry : Bool) :
    contractManagementRequired publicInvestment true stateForestry = true := by
  cases publicInvestment <;> rfl

example : contractManagementRequired false false true = true := by decide
example : contractManagementRequired false false false = false := by decide
```

</details>

> 第八条　县级以上林业和草原主管部门应当根据需要对下列种质资源确定保护范围，设立保护标志，加强保护和管理：
> （一）优树、良种采穗圃、种子园、母树林、科学实验林、省级采种基地；
> （二）优良林分和珍稀、濒危树种的林木种质资源；
> （三）其他依法应当保护的林木种质资源。

[第 8 条 · 县级以上林草主管部门划定保护范围的条件 · 查看 Lean 形式化](山西省林木种子条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上林草主管部门划定保护范围的条件。县级以上林草主管部门根据需要，为条文列举或其他依法应保护的资源划定保护范围 -/
def protectionScopeRequired (competentAuthority needed listed otherwiseProtected : Bool) : Bool :=
  competentAuthority && needed && (listed || otherwiseProtected)

theorem scopeForOtherwiseProtectedResource (listed : Bool) :
    protectionScopeRequired true true listed true = true := by
  cases listed <;> rfl

example : protectionScopeRequired true true true false = true := by decide
example : protectionScopeRequired true false true false = false := by decide
```

</details>

### [山西省标准化条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402)

索引公布日 2020-09-30，施行日 2020-12-01。

> 第七条　制定标准应当有利于科学合理利用资源，推广科学技术成果，增强产品的安全性、通用性、可替换性，提高经济效益、社会效益、生态效益，做到技术上先进、经济上合理。

[第 7 条 · 制定标准的技术与经济要求 · 查看 Lean 形式化](山西省标准化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定标准的技术与经济要求。制定标准应当做到技术上先进、经济上合理 -/
def meetsTechnicalEconomicRequirements (technicallyAdvanced economicallyReasonable : Bool) : Bool :=
  technicallyAdvanced && economicallyReasonable

theorem technicalOrEconomicShortfall (advanced reasonable : Bool)
    (h : advanced = false ∨ reasonable = false) :
    meetsTechnicalEconomicRequirements advanced reasonable = false := by
  rcases h with h | h <;> simp [meetsTechnicalEconomicRequirements, h]

example : meetsTechnicalEconomicRequirements true true = true := by decide
example : meetsTechnicalEconomicRequirements true false = false := by decide
```

</details>

> 第十六条　企业可以根据生产经营活动的需要，自行制定或者与其他企业联合制定企业标准。
> 鼓励制定具有国内、国际先进水平的企业标准，引导企业将科技创新成果及时转化为企业标准。
> 实施企业标准"领跑者"制度，支持拥有自主创新技术、取得良好实施效益的先进企业标准成为本行业"领跑者"标准。

[第 16 条 · 企业标准的领跑者支持 · 查看 Lean 形式化](山西省标准化条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业标准的领跑者支持。领跑者支持条款面向拥有自主创新技术、取得良好实施效益的先进企业标准 -/
def withinLeaderSupport (advanced independentlyInnovated goodImplementationResults : Bool) : Bool :=
  advanced && independentlyInnovated && goodImplementationResults

theorem leaderSupportRequiresAllFeatures (advanced innovative effective : Bool)
    (h : withinLeaderSupport advanced innovative effective = true) :
    advanced = true ∧ innovative = true ∧ effective = true := by
  simpa [withinLeaderSupport, Bool.and_eq_true, and_assoc] using h

example : withinLeaderSupport true true true = true := by decide
example : withinLeaderSupport true false true = false := by decide
```

</details>

### [山西省档案管理条例](https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c)

索引公布日 2023-04-01，施行日 2023-06-01。

> 第二十条　档案馆应当根据职责权限和馆藏档案实际，会同档案形成单位或者移交单位依法确定延期向社会开放的档案目录，并报同级档案主管部门审核。

[第 20 条 · 延期开放目录的确定与报审 · 查看 Lean 形式化](山西省档案管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 延期开放目录的确定与报审。档案馆应结合职责权限和馆藏实际，会同形成或移交单位依法确定目录，再报同级档案主管部门审核 -/
def deferredListRequirements (withinDuties reflectsHoldings formationUnit transferUnit
    lawfullyDetermined submittedToPeerAuthority : Prop) : Prop :=
  withinDuties ∧ reflectsHoldings ∧ (formationUnit ∨ transferUnit) ∧
    lawfullyDetermined ∧ submittedToPeerAuthority

theorem deferredListRequiresConsultation {withinDuties reflectsHoldings formationUnit transferUnit
    lawfullyDetermined submittedToPeerAuthority : Prop}
    (h : deferredListRequirements withinDuties reflectsHoldings formationUnit transferUnit
      lawfullyDetermined submittedToPeerAuthority) :
    formationUnit ∨ transferUnit :=
  h.2.2.1

example : deferredListRequirements True True False True True True := by
  simp [deferredListRequirements]
example : ¬ deferredListRequirements True True True False True False := by
  simp [deferredListRequirements]
```

</details>

> 第三十六条　违反本条例规定，擅自改变档案馆馆舍的建筑功能和用途的，由县级以上档案主管部门责令限期改正；逾期未改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 36 条 · 擅自改变档案馆馆舍建筑功能和用途后的处理 · 查看 Lean 形式化](山西省档案管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自改变档案馆馆舍建筑功能和用途后的处理。擅自改变的由县级以上档案主管部门责令限期改正，逾期未改正时依法处分直接负责的主管人员和其他直接责任人员 -/
def correctionOrderGround (unauthorizedChange : Prop) : Prop :=
  unauthorizedChange

def disciplinaryGround (unauthorizedChange notCorrectedByDeadline : Prop) : Prop :=
  correctionOrderGround unauthorizedChange ∧ notCorrectedByDeadline

theorem disciplinaryGroundImpliesCorrectionGround {unauthorizedChange notCorrectedByDeadline : Prop}
    (h : disciplinaryGround unauthorizedChange notCorrectedByDeadline) :
    correctionOrderGround unauthorizedChange :=
  h.1

example : disciplinaryGround True True := by
  simp [disciplinaryGround, correctionOrderGround]
example : ¬ disciplinaryGround True False := by
  simp [disciplinaryGround, correctionOrderGround]
```

</details>

### [山西省森林公园条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4)

索引公布日 2013-08-01，施行日 2013-10-01。

> 第十七条　森林公园管理单位在林业主管部门和森林公园管理机构的监督指导下，负责组织编制、实施森林公园总体规划。
> 编制或者修编森林公园总体规划的设计（咨询）单位，应当具有工程规划设计国家乙级以上资质。

[第 17 条 · 森林公园总体规划设计资质 · 查看 Lean 形式化](山西省森林公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林公园总体规划设计资质。编制或修编总体规划的设计咨询单位须具备国家工程规划设计乙级以上资质 -/
def meetsPlanningQualification (drafts revises hasGradeBOrHigher : Bool) : Bool :=
  !(drafts || revises) || hasGradeBOrHigher

theorem gradeBelowB_failsForPlanning (drafts revises : Bool)
    (assigned : (drafts || revises) = true) :
    meetsPlanningQualification drafts revises false = false := by
  simp [meetsPlanningQualification, assigned]

example : meetsPlanningQualification true false true = true := by decide
example : meetsPlanningQualification false true false = false := by decide
```

</details>

> 第三十五条　国有林单位设立的森林公园，其门票以及相关收入应当上缴同级财政，实行收支两条线管理，专项用于森林公园建设、维护和管理。
> 森林公园门票收入的百分之三统一上缴省财政，统筹用于全省森林风景资源调查、监测、建档和森林公园的管理工作。

[第 35 条 · 森林公园门票收入上缴省财政比例 · 查看 Lean 形式化](山西省森林公园条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林公园门票收入上缴省财政比例。按精确比例核验，收入和上缴额使用同一计量单位 -/
def provincialShare (ticketRevenue remittance : Nat) : Prop :=
  100 * remittance = 3 * ticketRevenue

theorem provincialShare_unique (ticketRevenue first second : Nat)
    (hFirst : provincialShare ticketRevenue first)
    (hSecond : provincialShare ticketRevenue second) : first = second := by
  unfold provincialShare at hFirst hSecond
  omega

example : provincialShare 2500 75 := by unfold provincialShare; decide
example : ¬ provincialShare 2500 76 := by unfold provincialShare; decide
```

</details>

### [山西省残疾人保障条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132)

索引公布日 2010-07-16，施行日 2010-10-01。

> 第三十条　各级人民政府和社会应当采取下列措施，丰富残疾人的精神文化生活:
> （一）培养残疾人文艺体育人才;
> （二）组织、扶持残疾人开展群众性文化、体育、娱乐活动;
> （三）组织和扶持盲文读物、盲人有声读物和其他残疾人读物的编写和出版，县级以上公共图书馆根据盲人的实际需要设立盲文读物及盲人有声读物图书室;
> （四）文化、体育、娱乐和其他公共活动场所，为残疾人提供方便和照顾;
> （五）省、市级电视台开办手语节目;
> （六）其他措施。

[第 30 条 · 第三项公共图书馆 · 查看 Lean 形式化](山西省残疾人保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项公共图书馆。以县级以上公共图书馆及实际需要为范围，记录盲文和有声读物图书室的设立要求 -/
def accessibleReadingRooms (countyLevelOrAbove actualNeed : Bool) : Bool × Bool :=
  let required := countyLevelOrAbove && actualNeed
  (required, required)

theorem countyLibraryProvidesBothFormats :
    accessibleReadingRooms true true = (true, true) := rfl

example : accessibleReadingRooms true false = (false, false) := rfl
example : accessibleReadingRooms false true = (false, false) := rfl
```

</details>

> 第三十九条　从事公共服务的企业事业单位和其他社会组织应当开办方便残疾人的优惠服务项目，减免贫困残疾人家庭的基本生活所用水、电、暖、气、物业、卫生、有线电视网络维护和固定电话月租费等费用。
> 盲人读物邮件免费寄递。

[第 39 条 · 第一款基本生活费用 · 查看 Lean 形式化](山西省残疾人保障条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款基本生活费用。对由公共服务主体收取、属于贫困残疾人家庭基本生活用费的列明费用适用减免 -/
inductive ListedBasicLivingFee where
  | water | electricity | heating | gas | propertyManagement
  | sanitation | cableMaintenance | landlineMonthlyRent

def listedFeeReduction (publicServiceProvider eligibleHousehold basicLivingUse : Bool)
    (_fee : ListedBasicLivingFee) : Bool :=
  publicServiceProvider && eligibleHousehold && basicLivingUse

theorem qualifyingHouseholdWaterFeeIsReducible :
    listedFeeReduction true true true .water = true := rfl

example : listedFeeReduction true true true .gas = true := rfl
example : listedFeeReduction true false true .water = false := rfl
example : listedFeeReduction true true false .electricity = false := rfl
```

</details>

### [山西省民用建筑节能条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a)

索引公布日 2008-09-25。

> 第十二条　设区的市、县（市、区）人民政府城乡规划主管部门下达的民用建设工程项目规划设计条件，应当包含节能、节地、节材等民用建筑节能指标。
> 设区的市、县（市、区）城乡规划主管部门依法对民用建筑进行规划审查，应当对其设计方案是否符合民用建筑节能强制性标准征求同级建设主管部门的意见;不符合民用建筑节能强制性标准的，不得颁发建设工程规划许可证。

[第 12 条 · 规划审查与许可 · 查看 Lean 形式化](山西省民用建筑节能条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划审查与许可。民用建筑设计方案不符合节能强制性标准时，规划主管部门不得颁发建设工程规划许可证 -/
def article12PermitBar (civilBuilding planningReview complies : Bool) : Bool :=
  civilBuilding && planningReview && !complies

def article12ConsultationDuty (civilBuilding planningReview : Bool) : Bool :=
  civilBuilding && planningReview

theorem consultationDoesNotRemoveEnergyStandardBar :
    article12ConsultationDuty true true = true ∧
      article12PermitBar true true false = true := by decide

example : article12PermitBar true true false = true := by decide
example : article12PermitBar true true true = false := by decide
example : article12ConsultationDuty true false = false := by decide
```

</details>

> 第二十条　民用建筑节能测评机构依法取得相应的资质和计量认定合格证后，方可从事建筑能效测评。
> 民用建筑节能测评机构应当对其测评报告的真实性和准确性负责。

[第 20 条 · 建筑能效测评准入 · 查看 Lean 形式化](山西省民用建筑节能条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑能效测评准入。测评机构必须同时依法取得相应资质和计量认定合格证 -/
def article20AssessmentCredentials (qualified certified : Bool) : Bool :=
  qualified && certified

theorem assessmentRequiresBothCredentials (qualified certified : Bool)
    (eligible : article20AssessmentCredentials qualified certified = true) :
    qualified = true ∧ certified = true := by
  cases qualified <;> cases certified <;>
    simp_all [article20AssessmentCredentials]

example : article20AssessmentCredentials true true = true := by decide
example : article20AssessmentCredentials true false = false := by decide
example : article20AssessmentCredentials false true = false := by decide
```

</details>

### [山西省民营经济发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b)

索引公布日 2023-11-30，施行日 2024-01-01。

> 第十二条　县级以上人民政府及其有关部门实施下列行为，不得因所有制形式不同设置或者变相设置差别化标准或者条件：
> （一）制定、实施规划和产业政策；
> （二）供应土地；
> （三）实施公共数据开放；
> （四）分配产能、能耗指标；
> （五）法律、法规规定的其他行为。

[第 12 条 · 公共管理中的所有制平等 · 查看 Lean 形式化](山西省民营经济发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共管理中的所有制平等。具体事项中因所有制形式设置或变相设置差别化标准或条件，属于本条禁止行为 -/
inductive PublicAction where
  | planningOrIndustrialPolicy | landSupply | openPublicData
  | allocateCapacityOrEnergyQuota | otherStatutoryAction | outsideScope

def coveredAction : PublicAction → Bool
  | .outsideScope => false
  | _ => true

def discriminatoryAdministration (coveredAuthority : Bool) (action : PublicAction)
    (ownershipBased expressDifference disguisedDifference : Bool) : Bool :=
  coveredAuthority && coveredAction action && ownershipBased &&
    (expressDifference || disguisedDifference)

theorem landSupplyDisguisedDiscrimination :
    discriminatoryAdministration true .landSupply true false true = true := by decide

example : discriminatoryAdministration true .openPublicData true true false = true := by decide
example : discriminatoryAdministration true .landSupply false true true = false := by decide
example : discriminatoryAdministration true .outsideScope true true true = false := by decide
```

</details>

> 第四十三条　国家机关、事业单位和国有企业不得违反法律、法规的规定和合同的约定，迟延支付民营企业和个体工商户的货物、工程、服务等账款，不得要求民营企业和个体工商户接受不合理的付款期限、方式、条件和违约责任等交易条件。

[第 43 条 · 民营企业和个体工商户账款保护 · 查看 Lean 形式化](山西省民营经济发展促进条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民营企业和个体工商户账款保护。对本条覆盖的付款主体和收款主体，违规迟延支付或要求接受不合理交易条件分别触发禁止 -/
def forbiddenPaymentConduct (coveredPayer coveredPayee coveredAccount : Bool)
    (latePayment violatesGoverningTerms demandsUnreasonableTerms : Bool) : Bool :=
  coveredPayer && coveredPayee &&
    ((coveredAccount && latePayment && violatesGoverningTerms) || demandsUnreasonableTerms)

theorem unreasonablePaymentTermsIndependentlyForbidden (coveredAccount : Bool) :
    forbiddenPaymentConduct true true coveredAccount false false true = true := by
  cases coveredAccount <;> decide

example : forbiddenPaymentConduct true true true true true false = true := by decide
example : forbiddenPaymentConduct true true true true false false = false := by decide
example : forbiddenPaymentConduct true false true true true true = false := by decide
```

</details>

### [山西省气候资源开发利用和保护条例](https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145)

索引公布日 2020-09-30，施行日 2020-09-30。

> 第十六条　列入国家可再生能源产业发展指导目录、公共基础设施项目企业所得税优惠目录等符合条件的太阳能、风能开发利用项目，享受国家规定的税收优惠政策;符合信贷条件的，享受国家规定的财政贴息优惠贷款政策。

[第 16 条 · 太阳能、风能开发利用项目的优惠 · 查看 Lean 形式化](山西省气候资源开发利用和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 太阳能、风能开发利用项目的优惠。符合目录等税收优惠条件与符合信贷条件分别对应两种优惠 -/
inductive EnergySource where
  | solar | wind | other

def coveredEnergySource : EnergySource → Bool
  | .solar | .wind => true
  | .other => false

def energyProjectBenefits (source : EnergySource)
    (taxConditionsMet creditConditionsMet : Bool) : Bool × Bool :=
  (coveredEnergySource source && taxConditionsMet,
   coveredEnergySource source && creditConditionsMet)

theorem eligibleEnergyProjectGetsBothBenefits (source : EnergySource)
    (h : coveredEnergySource source = true) :
    energyProjectBenefits source true true = (true, true) := by
  simp [energyProjectBenefits, h]

example : energyProjectBenefits .solar true true = (true, true) := by decide
example : energyProjectBenefits .wind true false = (true, false) := by decide
example : energyProjectBenefits .other true true = (false, false) := by decide
```

</details>

> 第十八条　公共建筑和其他民用建筑应当配套设计、安装雨（雪）水回收利用设施。有条件的地区和单位应当兴建蓄水设施，拦蓄雨（雪）、洪（沥）水。

[第 18 条 · 雨雪水利用设施和蓄水设施 · 查看 Lean 形式化](山西省气候资源开发利用和保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 雨雪水利用设施和蓄水设施。公共及其他民用建筑有配套设计安装义务，具备条件的地区和单位有蓄水设施兴建义务 -/
inductive BuildingUse where
  | publicBuilding | otherCivilBuilding | nonCivilBuilding

def requiresRecoveryDesignAndInstallation : BuildingUse → Bool
  | .publicBuilding | .otherCivilBuilding => true
  | .nonCivilBuilding => false

def waterFacilityDuties (building : BuildingUse)
    (regionOrEntityCanBuildStorage : Bool) : Bool × Bool :=
  (requiresRecoveryDesignAndInstallation building, regionOrEntityCanBuildStorage)

theorem publicBuildingAndEligibleEntityTriggerBothDuties :
    waterFacilityDuties .publicBuilding true = (true, true) := by decide

example : waterFacilityDuties .otherCivilBuilding false = (true, false) := by decide
example : waterFacilityDuties .nonCivilBuilding true = (false, true) := by decide
```

</details>

### [山西省气象条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af)

索引公布日 1998-09-29，施行日 1998-09-29。

> 第五条　县级以上人民政府应加强对气象工作的领导和气象基础设施的建设，将地方气象事业项目所需基本建设投资、气象事业经费分别纳入本级国民经济和社会发展计划及财政预算，并逐步增加对气象科学研究的投资。地方规定的津贴、补贴应由当地政府统筹安排解决。

[第 5 条 · 气象事业项目投入 · 查看 Lean 形式化](山西省气象条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象事业项目投入。县级以上政府须将地方气象事业项目所需基本建设投资纳入本级国民经济和社会发展计划，将气象事业经费纳入本级财政预算。 -/
def weatherFundingAllocation (capitalInDevelopmentPlan operatingInBudget : Bool) : Bool :=
  capitalInDevelopmentPlan && operatingInBudget

theorem weatherFundingRequiresBothAllocations (capitalInDevelopmentPlan operatingInBudget : Bool) :
    weatherFundingAllocation capitalInDevelopmentPlan operatingInBudget = true ↔
      capitalInDevelopmentPlan = true ∧ operatingInBudget = true := by
  simp [weatherFundingAllocation]

example : weatherFundingAllocation true true = true := by decide
example : weatherFundingAllocation false true = false := by decide
example : weatherFundingAllocation true false = false := by decide
```

</details>

> 第十四条　无线寻呼系统、声讯服务系统、计算机网络、电子屏幕等媒体，在经营活动中传播的气象预报和灾害性天气警报，必须是当地气象主管部门所属台站直接提供的适时气象信息。

[第 14 条 · 媒体经营活动中的气象信息传播 · 查看 Lean 形式化](山西省气象条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体经营活动中的气象信息传播。在条文所列媒体的经营活动中传播气象预报及灾害性天气警报时，信息应由当地气象主管部门所属台站直接提供，且须适时。 -/
def mediaWeatherInformation (directFromLocalAuthorityStation timely : Bool) : Bool :=
  directFromLocalAuthorityStation && timely

theorem mediaWeatherInformationRequiresStationAndTimeliness
    (directFromLocalAuthorityStation timely : Bool) :
    mediaWeatherInformation directFromLocalAuthorityStation timely = true ↔
      directFromLocalAuthorityStation = true ∧ timely = true := by
  simp [mediaWeatherInformation]

example : mediaWeatherInformation true true = true := by decide
example : mediaWeatherInformation true false = false := by decide
example : mediaWeatherInformation false true = false := by decide
```

</details>

### [山西省气象灾害防御条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988)

索引公布日 2009-07-30，施行日 2009-10-01。

> 第八条　在气象灾害防御工作中做出突出贡献的单位和个人，县级以上人民政府应当给予表彰或者奖励。

[第 8 条 · 突出贡献的表彰与奖励 · 查看 Lean 形式化](山西省气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突出贡献的表彰与奖励。县级以上人民政府应对气象灾害防御工作中的突出贡献单位或个人给予表彰或者奖励。 -/
def art8RecognitionDutyMet (isUnitOrPerson outstandingCommended rewarded : Bool)
    (outstandingContribution : Bool) : Bool :=
  !(isUnitOrPerson && outstandingContribution) || outstandingCommended || rewarded

theorem art8_reward_satisfies_recognition_duty (commended : Bool) :
    art8RecognitionDutyMet true commended true true = true := by
  cases commended <;> decide

example : art8RecognitionDutyMet true true false true = true := by decide
example : art8RecognitionDutyMet true false false true = false := by decide
```

</details>

> 第十七条　建（构）筑物，生产、储存易燃易爆物品的场所，计算机网络，通信和广播电视设施，电力设施等应当按照国家规定安装防雷装置。防雷装置的设计审核和竣工验收由县级以上气象主管机构负责。
> 从事防雷装置检测、防雷工程专业设计和施工的单位应当取得国家或者省气象主管机构颁发的资质证书。
> 防雷装置所有者应当按照国家和省的有关规定，委托具有防雷装置检测资质的单位对防雷装置实施定期检测。

[第 17 条 · 相关单位的资质证书来源 · 查看 Lean 形式化](山西省气象灾害防御条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关单位的资质证书来源。从事条列业务的单位应持有国家或省气象主管机构颁发的资质证书。 -/
def art17QualificationMet (listedActivity nationalCertificate provincialCertificate : Bool) : Bool :=
  !listedActivity || nationalCertificate || provincialCertificate

theorem art17_missing_authorized_certificate_fails (national provincial : Bool)
    (h : art17QualificationMet true national provincial = true) :
    national = true ∨ provincial = true := by
  cases national <;> cases provincial <;> simp_all [art17QualificationMet]

example : art17QualificationMet true false true = true := by decide
example : art17QualificationMet true false false = false := by decide
```

</details>

### [山西省水工程管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec)

索引公布日 1990-11-16。

> 第八条　灌区、排水区、滞洪区应实行民主管理。由受益单位和群众推举代表，定期召开受益区代表会，听取管理单位的工作报告，反映受益单位和群众的意见，检查监督管理工作。

[第 8 条 · 受益区代表会的议程 · 查看 Lean 形式化](山西省水工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受益区代表会的议程。灌区、排水区、滞洪区的代表会听取报告、反映意见并检查监督管理工作 -/
inductive BeneficiaryArea where
  | irrigation | drainage | floodRetention | other

def beneficiaryMeetingAgenda (area : BeneficiaryArea) (report feedback oversight : Bool) : Bool :=
  match area with
  | .other => true
  | _ => report && feedback && oversight

theorem beneficiaryMeeting_requiresFeedback (area : BeneficiaryArea)
    (covered : area ≠ .other) (report oversight : Bool) :
    beneficiaryMeetingAgenda area report false oversight = false := by
  cases area <;> simp_all [beneficiaryMeetingAgenda, Bool.and_false]

example : beneficiaryMeetingAgenda .irrigation true true true = true := by decide
example : beneficiaryMeetingAgenda .drainage true true false = false := by decide
```

</details>

> 第二十一条　划定的水工程管理范围，县级人民政府发给水工程管理单位土地使用证书，水工程管理单位应制图划界、树立标志。划定的保护范围，水工程管理单位与村民委员会及有关单位共同签订保护协议。

[第 21 条 · 划定范围后的手续 · 查看 Lean 形式化](山西省水工程管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划定范围后的手续。管理范围需要发给土地使用证书、制图划界并设立标志；保护范围适用共同签订保护协议的要求 -/
inductive WaterBoundary where
  | management | protection

def waterBoundaryFormalities (boundary : WaterBoundary)
    (certificate mapped marked agreement : Bool) : Bool :=
  match boundary with
  | .management => certificate && mapped && marked
  | .protection => agreement

theorem managementBoundary_requiresCertificate (mapped marked agreement : Bool) :
    waterBoundaryFormalities .management false mapped marked agreement = false := by
  simp [waterBoundaryFormalities]

example : waterBoundaryFormalities .protection false false false true = true := by decide
example : waterBoundaryFormalities .management true true false true = false := by decide
```

</details>

### [山西省水污染防治条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9)

索引公布日 2019-07-31，施行日 2019-10-01。

> 第六条　省、市、县、乡实行河长制，分级分段组织领导本行政区域河流、湖泊的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复、水环境风险防控等工作。

[第 6 条 · 河长制分级分段组织 · 查看 Lean 形式化](山西省水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河长制分级分段组织。省、市、县、乡对本行政区域内河流、湖泊分级分段组织相关治理工作 -/
inductive RiverChiefLevel where
  | province | city | county | township | other
  deriving DecidableEq

inductive WaterBody where
  | river | lake | other
  deriving DecidableEq

def riverChiefOrganizationApplies (level : RiverChiefLevel)
    (water : WaterBody) (inJurisdiction : Bool) : Bool :=
  inJurisdiction && level != .other && water != .other

theorem allFourLevelsCoverLocalRiversAndLakes (level : RiverChiefLevel)
    (supported : level ≠ .other) :
    riverChiefOrganizationApplies level .river true = true ∧
    riverChiefOrganizationApplies level .lake true = true := by
  cases level <;> first | contradiction | decide

example : riverChiefOrganizationApplies .township .lake true = true := by decide
example : riverChiefOrganizationApplies .county .river false = false := by decide
```

</details>

> 第二十六条　道路交通除雪铲冰作业应当以机械及人工除雪为主、融雪剂融雪为辅，严格控制融雪剂使用量，减少融雪剂对水环境的影响。

[第 26 条 · 道路交通除雪铲冰 · 查看 Lean 形式化](山西省水污染防治条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路交通除雪铲冰。机械及人工除雪为主，使用融雪剂时仅作辅助并严格控制用量 -/
structure SnowRemovalPlan where
  mechanicalAndManualPrimary : Bool
  usesDeicer : Bool
  deicerSupplemental : Bool
  deicerQuantityControlled : Bool

def snowRemovalConforms (plan : SnowRemovalPlan) : Bool :=
  plan.mechanicalAndManualPrimary &&
    (!plan.usesDeicer || (plan.deicerSupplemental && plan.deicerQuantityControlled))

theorem supplementalDeicerRequiresPrimaryRemovalAndControl (plan : SnowRemovalPlan)
    (used : plan.usesDeicer = true) (conforms : snowRemovalConforms plan = true) :
    plan.mechanicalAndManualPrimary = true ∧ plan.deicerSupplemental = true ∧
      plan.deicerQuantityControlled = true := by
  simpa [snowRemovalConforms, used, Bool.and_eq_true] using conforms

example : snowRemovalConforms ⟨true, true, true, true⟩ = true := by decide
example : snowRemovalConforms ⟨true, true, true, false⟩ = false := by decide
example : snowRemovalConforms ⟨true, false, false, false⟩ = true := by decide
```

</details>

### [山西省水资源管理条例](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae)

索引公布日 2024-07-26，施行日 2024-07-26。

> 第三十七条　取水单位和个人通过采取节水措施节约的水资源，在取水许可的有效期和取水限额内，经原审批机关批准，可以依法有偿转让。

[第 37 条 · 节水资源有偿转让 · 查看 Lean 形式化](山西省水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节水资源有偿转让。取水单位或个人采取节水措施节约的水资源，须符合许可有效期、取水限额和原审批机关批准，方可依法有偿转让 -/
def transferRequirements (savedByMeasures permitCurrent withinLimit approvedByOriginalAuthority : Bool) : Bool :=
  savedByMeasures && permitCurrent && withinLimit && approvedByOriginalAuthority

theorem outsideLimitBlocksTransfer (savedByMeasures permitCurrent : Bool) :
    transferRequirements savedByMeasures permitCurrent false true = false := by
  cases savedByMeasures <;> cases permitCurrent <;> decide

example : transferRequirements true true true true = true := by decide
example : transferRequirements true true true false = false := by decide
```

</details>

> 第四十七条　有关单位和个人对水政监督检查人员的监督检查工作应当给予配合，并如实提供有关资料和情况，不得拒绝或者阻碍水政监督检查人员依法执行职务。

[第 47 条 · 依法开展水政监督检查 · 查看 Lean 形式化](山西省水资源管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法开展水政监督检查。有关单位和个人应配合检查，如实提供资料和情况，且不得拒绝或者阻碍依法执行职务 -/
def inspectionCompliance (cooperates truthfulMaterials truthfulAccount refuses obstructs : Bool) : Bool :=
  cooperates && truthfulMaterials && truthfulAccount && !refuses && !obstructs

theorem refusalDefeatsInspectionCompliance (obstructs : Bool) :
    inspectionCompliance true true true true obstructs = false := by
  cases obstructs <;> decide

example : inspectionCompliance true true true false false = true := by decide
example : inspectionCompliance true true false false false = false := by decide
```

</details>

### [山西省永久性生态公益林保护条例](https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9)

索引公布日 2021-07-29，施行日 2021-07-29。

> 第十二条　在本条例第十条规定的林地范围内，集体所有的森林、林木和林地，个人所有的林木和使用的林地，拟划为永久性生态公益林的，在坚持生态优先的前提下，依法保护林权权利人的合法利益，经征得林权权利人的同意后，由县级人民政府林业主管部门与其签订协议，协议应当包括管护、经营、收益分配等内容。

[第 12 条 · 第十条范围内拟划为永久性生态公益林的相关集体林权或个人林权 · 查看 Lean 形式化](山西省永久性生态公益林保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条范围内拟划为永久性生态公益林的相关集体林权或个人林权。以生态优先为前提，保护合法利益并征得权利人同意，由县级林业主管部门签订载明指定事项的协议 -/
def designationAgreement
    (ecologyFirst protectsInterests consent countyForestry care management proceeds : Bool) : Bool :=
  ecologyFirst && protectsInterests && consent && countyForestry && care && management && proceeds

theorem agreementFailsWithoutConsent (e p c a m r : Bool) :
    designationAgreement e p false c a m r = false := by
  simp [designationAgreement]

example : designationAgreement true true true true true true true = true := by decide
example : designationAgreement true true false true true true true = false := by decide
```

</details>

> 第三十二条　在永久性生态公益林范围内，除法律法规禁止开发的区域外，在不改变林地用途、不破坏森林生态系统功能的前提下，经县级人民政府林业主管部门或者省、设区的市直属国有林管理机构同意，可以适度开展林下种植、养殖、森林游憩等非木质资源开发利用。

[第 32 条 · 永久性生态公益林内适度开展非木质资源开发利用 · 查看 Lean 形式化](山西省永久性生态公益林保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 永久性生态公益林内适度开展非木质资源开发利用。法定禁止区域除外，须保持林地用途和生态系统功能，并取得县级林业主管部门或相应直属国有林管理机构同意 -/
def nonTimberUseEligible
    (prohibited sameLandUse ecosystemIntact countyApproval stateForestApproval : Bool) : Bool :=
  !prohibited && sameLandUse && ecosystemIntact && (countyApproval || stateForestApproval)

theorem eligibleWithStateForestApproval (countyApproval : Bool) :
    nonTimberUseEligible false true true countyApproval true = true := by
  simp [nonTimberUseEligible]

example : nonTimberUseEligible false true true false true = true := by decide
example : nonTimberUseEligible true true true true true = false := by decide
```

</details>

### [山西省汾河中上游流域水资源管理和水环境保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e)

索引公布日 2007-12-20，施行日 2008-03-01。

> 第二条　本条例所称汾河中上游流域是指宁武县汾河源头雷鸣寺泉至灵石县王家庄断面汾河干流及其支流流经的相关区域。
> 本条例适用于汾河中上游流域的地表水、地下水和万家寨引黄工程引入汾河的黄河水（以下简称引黄水）水资源管理和水环境保护。

[第 2 条 · 适用的水资源管理和水环境保护范围 · 查看 Lean 形式化](山西省汾河中上游流域水资源管理和水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用的水资源管理和水环境保护范围。须处于汾河中上游流域并属于条文列举的水体 -/
inductive FenWaterKind where
  | surface | groundwater | wanjiazhaiDiversion | other

def fenWaterWithinScope (inBasin : Bool) (water : FenWaterKind) : Bool :=
  inBasin && match water with
  | .surface | .groundwater | .wanjiazhaiDiversion => true
  | .other => false

theorem divertedWaterOutsideBasin :
    fenWaterWithinScope false .wanjiazhaiDiversion = false := rfl

example : fenWaterWithinScope true .wanjiazhaiDiversion = true := rfl
example : fenWaterWithinScope true .other = false := rfl
```

</details>

> 第四条　山西省汾河中上游流域水资源管理和水环境保护委员会（以下简称委员会），由省人民政府、省发展和改革、财政、国土资源、建设、农业、林业、水利、环境保护、价格、引黄工程管理机构等单位负责人和流域内设区的市人民政府负责人组成。委员会主任由省人民政府副省长担任。委员会按照省人民政府确定的职责实行定期议事制度，及时协调解决流域水资源管理和水环境保护的重大问题。
> 委员会下设执行办公室，负责委员会的日常工作。

[第 4 条 · 委员会组成条款中的设区市代表及主任 · 查看 Lean 形式化](山西省汾河中上游流域水资源管理和水环境保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委员会组成条款中的设区市代表及主任。市级席位面向流域内设区市人民政府负责人，主任由副省长担任 -/
def fenCommitteeAppointments
    (cityInBasin cityHasDistricts isCityGovernmentLeader chairIsViceGovernor : Bool) : Bool :=
  cityInBasin && cityHasDistricts && isCityGovernmentLeader && chairIsViceGovernor

theorem qualifiedLocalRepresentativeAndChair (inBasin hasDistricts governmentLeader viceGovernor : Bool)
    (hb : inBasin = true) (hd : hasDistricts = true)
    (hl : governmentLeader = true) (hv : viceGovernor = true) :
    fenCommitteeAppointments inBasin hasDistricts governmentLeader viceGovernor = true := by
  simp [fenCommitteeAppointments, hb, hd, hl, hv]

example : fenCommitteeAppointments true true true true = true := rfl
example : fenCommitteeAppointments true false true true = false := rfl
example : fenCommitteeAppointments true true true false = false := rfl
```

</details>

### [山西省汾河流域水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99)

索引公布日 2018-09-30，施行日 2018-09-30。

> 第二十七条　省人民政府环境保护行政主管部门和汾河流域市、县（市、区）人民政府环境保护行政主管部门，应当在当地主要媒体上，定期公布排放污染物超过国家或者地方规定的排放标准，或者污染物排放总量超过规定限额的单位的名单。

[第 27 条 · 排放超限名单公布 · 查看 Lean 形式化](山西省汾河流域水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排放超限名单公布。主管部门在当地主要媒体定期公布排放标准或排放总量超限单位的名单 -/
def listForPublication (exceedsStandard exceedsTotalLimit : Bool) : Bool :=
  exceedsStandard || exceedsTotalLimit

theorem either_excess_requires_listing (exceedsStandard exceedsTotalLimit : Bool)
    (h : exceedsStandard = true ∨ exceedsTotalLimit = true) :
    listForPublication exceedsStandard exceedsTotalLimit = true := by
  rcases h with h | h
  · simp [listForPublication, h]
  · simp [listForPublication, h]

example : listForPublication false true = true := by decide
example : listForPublication false false = false := by decide
```

</details>

> 第二十九条　违反本条例有关规定，《中华人民共和国水污染防治法》等有关法律、行政法规有处罚规定的，从其规定。

[第 29 条 · 违反本条例时的处罚依据 · 查看 Lean 形式化](山西省汾河流域水污染防治条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反本条例时的处罚依据。存在本条例有关违规且法律或行政法规已有处罚规定时从其规定 -/
def followExternalPenalty (ordinanceViolated statutoryPenalty administrativePenalty : Bool) : Bool :=
  ordinanceViolated && (statutoryPenalty || administrativePenalty)

theorem existing_penalty_rule_applies (lawPenalty regulationPenalty : Bool)
    (h : lawPenalty = true ∨ regulationPenalty = true) :
    followExternalPenalty true lawPenalty regulationPenalty = true := by
  rcases h with h | h
  · simp [followExternalPenalty, h]
  · simp [followExternalPenalty, h]

example : followExternalPenalty true false true = true := by decide
example : followExternalPenalty false true true = false := by decide
```

</details>

### [山西省汾河流域生态修复与保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83)

索引公布日 2017-01-11，施行日 2017-03-01。

> 第二条　本条例所称汾河流域，是指汾河干流及其支流汇水面积内的水域和陆域，以及出露带在流域范围内的岩溶泉域、跨流域向汾河补水的水源和输水工程沿线管理范围。

[第 2 条 · 跨流域补水水源与输水工程管理范围 · 查看 Lean 形式化](山西省汾河流域生态修复与保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨流域补水水源与输水工程管理范围。即使在干支流汇水面积以外，跨流域向汾河补水的水源仍归入条例所称流域 -/
def fenRiverBasin (withinCatchment springOutcropWithinBasin
    interbasinSourceForFen withinTransferManagementArea : Bool) : Bool :=
  withinCatchment || springOutcropWithinBasin ||
    interbasinSourceForFen || withinTransferManagementArea

theorem interbasin_water_scope (source managementArea : Bool) :
    fenRiverBasin false false source managementArea = (source || managementArea) := rfl

example : fenRiverBasin false false true false = true := by decide
example : fenRiverBasin false false false false = false := by decide
```

</details>

> 第三十五条　禁止在下列区域开采矿产资源：
> （一）汾河源头、主要支流源头、岩溶泉域重点保护区，饮用水水源一、二级保护区；
> （二）风景名胜区、重点文物保护区、地质遗迹保护区、自然保护区、森林公园、湿地公园；
> （三）一级国家保护公益林地、工程设施安全区；
> （四）法律、法规禁止开采矿产资源的其他区域。

[第 35 条 · 饮用水水源保护区的矿产资源开采禁令 · 查看 Lean 形式化](山西省汾河流域生态修复与保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源保护区的矿产资源开采禁令。在饮用水水源一级或二级保护区禁止开采矿产资源 -/
inductive DrinkingWaterProtectionLevel where
  | primary | secondary | outsidePrimaryAndSecondary

def miningProhibitedByWaterProtection (level : DrinkingWaterProtectionLevel) : Bool :=
  match level with
  | .primary | .secondary => true
  | .outsidePrimaryAndSecondary => false

theorem mining_prohibited_at_either_water_protection_level
    (level : DrinkingWaterProtectionLevel) :
    miningProhibitedByWaterProtection level = true ↔
      level = .primary ∨ level = .secondary := by
  cases level <;> simp [miningProhibitedByWaterProtection]

example : miningProhibitedByWaterProtection .secondary = true := by decide
example : miningProhibitedByWaterProtection .outsidePrimaryAndSecondary = false := by decide
```

</details>

### [山西省河道管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e)

索引公布日 2023-07-29，施行日 2023-12-01。

> 第十条　省管河道的护堤地宽度为堤防外坡脚线向外水平延伸十米至二十米，其他河道的护堤地宽度为堤防外坡脚线向外水平延伸五米至十米。

[第 10 条 · 护堤地宽度 · 查看 Lean 形式化](山西省河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 护堤地宽度。从堤防外坡脚线向外水平计量，省管河道为十至二十米，其他河道为五至十米 -/
def embankmentProtectionWidth (provinciallyManaged : Bool) (meters : Nat) : Prop :=
  if provinciallyManaged then 10 ≤ meters ∧ meters ≤ 20
  else 5 ≤ meters ∧ meters ≤ 10

theorem sharedEmbankmentProtectionWidth (meters : Nat)
    (provincial : embankmentProtectionWidth true meters)
    (other : embankmentProtectionWidth false meters) : meters = 10 :=
  Nat.le_antisymm other.2 provincial.1

example : embankmentProtectionWidth true 10 ∧ embankmentProtectionWidth false 10 := by
  unfold embankmentProtectionWidth
  decide

example : ¬ embankmentProtectionWidth false 11 := by
  unfold embankmentProtectionWidth
  decide

example : ¬ embankmentProtectionWidth true 9 := by
  unfold embankmentProtectionWidth
  decide
```

</details>

> 第十九条　在河道管理范围内进行下列活动，应当报经水行政主管部门批准；涉及其他部门的，由水行政主管部门会同有关部门批准：
> （一）采砂、取土、淘金、弃置砂石或者淤泥；
> （二）爆破、钻探、挖筑鱼塘；
> （三）在河道滩地存放物料、修建厂房或者其他建筑设施；
> （四）在河道滩地开采地下资源以及进行考古发掘。

[第 19 条 · 河道滩地存放物料的审批 · 查看 Lean 形式化](山西省河道管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道滩地存放物料的审批。在河道管理范围内的河道滩地存放物料须经水行政主管部门批准，涉及其他部门时由水行政主管部门会同有关部门批准 -/
inductive FloodplainStorageApproval where
  | outsideProvision
  | waterAuthority
  | jointlyWithOtherDepartments
  deriving DecidableEq

def floodplainStorageApproval
    (inManagedArea onFloodplain involvesOtherDepartments : Bool) : FloodplainStorageApproval :=
  if inManagedArea && onFloodplain then
    if involvesOtherDepartments then .jointlyWithOtherDepartments else .waterAuthority
  else .outsideProvision

theorem floodplainStorageRequiresJointApproval
    (inManagedArea onFloodplain involvesOtherDepartments : Bool)
    (inArea : inManagedArea = true) (isFloodplain : onFloodplain = true)
    (otherDepartments : involvesOtherDepartments = true) :
    floodplainStorageApproval inManagedArea onFloodplain involvesOtherDepartments =
      .jointlyWithOtherDepartments := by
  simp [floodplainStorageApproval, inArea, isFloodplain, otherDepartments]

example : floodplainStorageApproval true true false = .waterAuthority := rfl
example : floodplainStorageApproval true false true = .outsideProvision := rfl
example : floodplainStorageApproval false true true = .outsideProvision := rfl
```

</details>

### [山西省泉域水资源保护条例](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f)

索引公布日 2022-09-28，施行日 2022-12-01。

> 第十条　在泉域保护范围内，应当控制利用孔隙裂隙地下水和岩溶地下水开采，限制新建、改建、扩建高耗水的建设项目。

[第 10 条 · 高耗水建设项目限制 · 查看 Lean 形式化](山西省泉域水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高耗水建设项目限制。泉域保护范围内限制新建、改建、扩建高耗水建设项目 -/
inductive ConstructionChange where
  | newBuild | rebuild | expand | other

def restrictedProject (inProtectedArea highWaterUse : Bool) (change : ConstructionChange) : Bool :=
  inProtectedArea && highWaterUse &&
    match change with
    | .newBuild | .rebuild | .expand => true
    | .other => false

theorem expansionUnderRestriction :
    restrictedProject true true .expand = true := rfl

example : restrictedProject true true .rebuild = true := rfl
example : restrictedProject true false .newBuild = false := rfl
example : restrictedProject false true .expand = false := rfl
```

</details>

> 第二十三条　在泉域保护范围内进行水文地质勘探，应当持有自然资源主管部门颁发的勘查许可证，并向当地县（市、区）人民政府水行政主管部门备案。勘探结束后，除须留作长期监测和科学实验的钻孔外，其他钻孔应当限期封闭。未经水行政主管部门批准，任何单位和个人不得擅自将勘探孔变更为水源井。
> 水行政主管部门协助自然资源主管部门对泉域内地质勘探进行监督。

[第 23 条 · 勘探许可与备案 · 查看 Lean 形式化](山西省泉域水资源保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 勘探许可与备案。在泉域保护范围内开展水文地质勘探时应同时取得自然资源主管部门颁发的许可证并向当地县级水行政主管部门备案 -/
def explorationDocumentationMet (inProtectedArea hasPermit locallyFiled : Bool) : Bool :=
  !inProtectedArea || (hasPermit && locallyFiled)

theorem explorationNeedsPermitAndFiling (hasPermit locallyFiled : Bool) :
    explorationDocumentationMet true hasPermit locallyFiled = (hasPermit && locallyFiled) := rfl

example : explorationDocumentationMet true true true = true := rfl
example : explorationDocumentationMet true true false = false := rfl
example : explorationDocumentationMet true false true = false := rfl
```

</details>

### [山西省法律援助条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6)

索引公布日 2024-11-22，施行日 2025-01-01。

> 第十七条　申请法律援助可以由本人或者其近亲属、代理人现场提出，也可以采用邮寄或者网络申请等方式提出，并向法律援助机构提交下列材料：
> （一）法律援助申请表；
> （二）居民身份证或者其他有效身份证明，代理申请人应当提交代理权证明；
> （三）经济困难状况说明材料，或者依法不受经济困难条件限制的证明材料；
> （四）与所申请法律援助事项有关的其他材料。

[第 17 条 · 法律援助申请材料 · 查看 Lean 形式化](山西省法律援助条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律援助申请材料。要求申请表、有效身份证明、经济困难说明或法定豁免证明以及其他相关材料，代理申请另须代理权证明 -/
def aidMaterialsComplete
    (form identity proxy authority hardship exemption otherMaterials : Bool) : Bool :=
  form && identity && (!proxy || authority) && (hardship || exemption) && otherMaterials

theorem proxyApplicationNeedsAuthority :
    aidMaterialsComplete true true true false true false true = false := by decide

example : aidMaterialsComplete true true false false false true true = true := by decide
example : aidMaterialsComplete true true true true true false true = true := by decide
example : aidMaterialsComplete true true false false false false true = false := by decide
```

</details>

> 第二十六条　法律援助人员办理法律援助案件过程中，需要有关部门、单位和组织提供相关材料的，有关部门、单位和组织应当予以配合；需要异地调查取证、送达文书等，相关法律援助机构应当予以协助。
> 人民法院、人民检察院、公安机关应当保障法律援助人员依法执业的权利，案件办理需要翻译的，及时安排翻译人员。

[第 26 条 · 法律援助案件办理中的异地协助 · 查看 Lean 形式化](山西省法律援助条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律援助案件办理中的异地协助。对于异地调查取证、送达文书等需要，相关法律援助机构应当协助 -/
def localAidAgencyAssistance
    (remoteEvidence remoteService otherRemoteTask : Bool) : Bool :=
  remoteEvidence || remoteService || otherRemoteTask

theorem remoteServiceTriggersAssistance :
    localAidAgencyAssistance false true false = true := by decide

example : localAidAgencyAssistance true false false = true := by decide
example : localAidAgencyAssistance false false false = false := by decide
```

</details>

### [山西省消费者权益保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57)

索引公布日 2023-11-30，施行日 2024-01-01。

> 第三十三条　县级以上人民政府有关部门应当与消费者协会和其他消费者组织加强沟通，对反映的消费者合法权益受到损害的问题，应当及时处理并反馈处理结果。

[第 33 条 · 消费者权益问题处理和反馈 · 查看 Lean 形式化](山西省消费者权益保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消费者权益问题处理和反馈。县级以上人民政府有关部门应及时处理消费者协会或其他消费者组织反映的消费者合法权益受损问题，并反馈处理结果 -/
def completesResponse (countyOrAbove relevantDepartment fromConsumerOrganization
    rightsHarmed timelyHandling resultReturned : Bool) : Bool :=
  !(countyOrAbove && relevantDepartment && fromConsumerOrganization && rightsHarmed) ||
    (timelyHandling && resultReturned)

theorem timelyHandlingAloneInsufficient :
    completesResponse true true true true true false = false := by decide

example : completesResponse true true true true true true = true := by decide
example : completesResponse true true true true false true = false := by decide
```

</details>

> 第三十四条　对侵害众多消费者合法权益的行为，省消费者协会可以依法向人民法院提起诉讼，设区的市、县（市、区）消费者协会和其他消费者组织可以向省消费者协会提出提起诉讼的建议。

[第 34 条 · 提起诉讼与提出建议 · 查看 Lean 形式化](山西省消费者权益保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提起诉讼与提出建议。侵害众多消费者合法权益时，省消费者协会可以依法起诉，设区的市、县级消费者协会及其他消费者组织可向省消费者协会提出起诉建议 -/
inductive ConsumerBody where
  | provincialAssociation | districtCityAssociation | countyAssociation | otherOrganization

def mayFile (body : ConsumerBody) (manyConsumersHarmed : Bool) : Bool :=
  match body with
  | .provincialAssociation => manyConsumersHarmed
  | _ => false

def mayRecommend (body : ConsumerBody) (manyConsumersHarmed : Bool) : Bool :=
  match body with
  | .provincialAssociation => false
  | _ => manyConsumersHarmed

theorem cityAssociationMayRecommend :
    mayRecommend .districtCityAssociation true = true ∧
      mayFile .districtCityAssociation true = false := by decide

example : mayFile .provincialAssociation true = true := by decide
example : mayRecommend .countyAssociation false = false := by decide
```

</details>

### [山西省消防条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1)

索引公布日 2025-03-26，施行日 2025-07-01。

> 第四条　县级以上人民政府按照国家和省确定的标准将消防业务费列入本级财政预算，并保障国家和省确定的消防专项资金。

[第 4 条 · 县级以上人民政府的本级预算与专项资金保障 · 查看 Lean 形式化](山西省消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府的本级预算与专项资金保障。县级以上人民政府按照国家和省确定的标准把消防业务费列入本级财政预算，并保障国家和省确定的消防专项资金。 -/
def fiscalDutiesMet (operatingCostsBudgetedToStandard specialFundsSecured : Bool) : Bool :=
  operatingCostsBudgetedToStandard && specialFundsSecured

theorem budgetInclusionAloneIsInsufficient :
    fiscalDutiesMet true false = false := by decide

example : fiscalDutiesMet true true = true := by decide
example : fiscalDutiesMet false true = false := by decide
```

</details>

> 第十九条　公众聚集场所在投入使用、营业前，经建设工程消防设计审查验收主管部门消防验收合格或者备案通过后，建设单位或者使用单位应当向所在地的县级以上人民政府消防救援机构申请消防安全检查。
> 消防安全检查实行告知承诺管理，申请人可自主选择是否采用告知承诺方式办理。消防救援机构按照申请的方式依法予以办理。
> 消防救援机构可以根据公众聚集场所的性质、建筑面积、火灾风险程度等因素，开展分类分级消防安全检查。

[第 19 条 · 第二款申请人选择办理方式 · 查看 Lean 形式化](山西省消防条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款申请人选择办理方式。申请人可自主选择是否采用告知承诺方式，消防救援机构依申请的方式依法办理。 -/
inductive ApplicationMode where
  | notificationAndCommitment
  | withoutNotificationAndCommitment
  deriving DecidableEq

def followsApplicantChoice (requested handled : ApplicationMode) : Bool :=
  decide (handled = requested)

theorem differentProcessingModesDoNotMatch (requested handled : ApplicationMode)
    (different : handled ≠ requested) : followsApplicantChoice requested handled = false := by
  simp [followsApplicantChoice, different]

example : followsApplicantChoice .withoutNotificationAndCommitment
    .withoutNotificationAndCommitment = true := by decide
example : followsApplicantChoice .withoutNotificationAndCommitment
    .notificationAndCommitment = false := by decide
```

</details>

### [山西省涉及国家安全事项建设项目管理条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b)

索引公布日 2025-11-26，施行日 2026-01-01。

> 第十一条　设区的市国家安全机关对申请人提出的许可申请，应当根据下列情况分别作出处理：
> （一）申请材料存在错误可以当场更正的，应当允许申请人当场更正；
> （二）申请材料不齐全或者不符合法定形式的，应当当场或者在五个工作日内一次性告知申请人需要补正的全部内容，逾期未告知的，自收到申请材料之日起即为受理；
> （三）申请事项属于国家安全机关职权范围，申请材料齐全、符合法定形式，或者申请人按照要求提交全部补正申请材料的，应当予以受理，并当场出具书面凭证。

[第 11 条 · 申请材料不齐全或不符合法定形式时的补正告知 · 查看 Lean 形式化](山西省涉及国家安全事项建设项目管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请材料不齐全或不符合法定形式时的补正告知。将当场或五个工作日内一次性告知全部补正内容作为有效告知，逾期未有效告知则自收件日起受理 -/
def correctionNoticeRequired (complete legallyFormatted : Bool) : Bool :=
  !complete || !legallyFormatted

def timelyCompleteNotice (notice : Option (Nat × Bool)) : Bool :=
  match notice with
  | none => false
  | some (elapsedWorkdays, allCorrectionsInOneNotice) =>
    decide (elapsedWorkdays ≤ 5) && allCorrectionsInOneNotice

def deemedAcceptedFromReceipt
    (complete legallyFormatted periodExpired : Bool) (notice : Option (Nat × Bool)) : Bool :=
  correctionNoticeRequired complete legallyFormatted &&
    periodExpired && !timelyCompleteNotice notice

theorem sixthWorkdayNoticeTriggersReceiptDateAcceptance (legallyFormatted : Bool) :
    deemedAcceptedFromReceipt false legallyFormatted true (some (6, true)) = true := rfl

example : deemedAcceptedFromReceipt true false true none = true := by decide
example : deemedAcceptedFromReceipt false true true (some (5, true)) = false := by decide
example : deemedAcceptedFromReceipt false true false none = false := by decide
example : deemedAcceptedFromReceipt false true true (some (5, false)) = true := by decide
```

</details>

> 第二十五条　涉及国家安全事项建设项目的投资人、所有人、管理人、使用人应当按照许可确定的条件和国家安全机关的要求进行项目建设、管理、使用等活动，履行维护国家安全义务，保守国家秘密。
> 国家安全机关工作人员实施监督检查，对国家秘密、商业秘密和个人隐私负有保密义务。

[第 25 条 · 国家安全机关工作人员实施监督检查时的保密义务 · 查看 Lean 形式化](山西省涉及国家安全事项建设项目管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家安全机关工作人员实施监督检查时的保密义务。将商业秘密和个人隐私与国家秘密并列纳入应保密事项 -/
def inspectionConfidentialityRequired
    (duringInspection stateSecret commercialSecret personalPrivacy : Bool) : Bool :=
  duringInspection && (stateSecret || commercialSecret || personalPrivacy)

theorem commercialSecretsAndPrivacyIndependentlyProtected :
    inspectionConfidentialityRequired true false true false = true ∧
    inspectionConfidentialityRequired true false false true = true :=
  ⟨rfl, rfl⟩

example : inspectionConfidentialityRequired true true false false = true := by decide
example : inspectionConfidentialityRequired true false false false = false := by decide
example : inspectionConfidentialityRequired false false true true = false := by decide
```

</details>

### [山西省清真食品监督管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03)

索引公布日 2006-09-28。

> 第十四条　未领取清真食品生产经营许可证和清真标志牌的，不得生产经营清真食品，不得在招牌、食品包装上使用“清真”字样或者标有清真含义的符号。
> 清真食品生产经营许可证和清真标志牌，由省人民政府民族事务行政主管部门监制。
> 县级以上人民政府民族事务行政主管部门核发清真食品生产经营许可证和清真标志牌，不得收取费用。

[第 14 条 · 县级以上民族事务行政主管部门核发证牌的收费禁令 · 查看 Lean 形式化](山西省清真食品监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上民族事务行政主管部门核发证牌的收费禁令。核发清真食品生产经营许可证或清真标志牌均不得收费 -/
def issuanceFeeProhibited
    (competentDepartment issuesPermit issuesSign : Bool) : Bool :=
  competentDepartment && (issuesPermit || issuesSign)

theorem signIssuanceAlsoBarsFees :
    issuanceFeeProhibited true false true = true := rfl

example : issuanceFeeProhibited true true false = true := rfl
example : issuanceFeeProhibited true false false = false := rfl
```

</details>

> 第十五条　生产经营清真食品的企业和个体工商户，应当对从业人员进行有关法律、法规和民族政策的教育和培训。

[第 15 条 · 清真食品经营主体对从业人员的教育培训义务 · 查看 Lean 形式化](山西省清真食品监督管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 清真食品经营主体对从业人员的教育培训义务。从事清真食品生产经营的企业或个体工商户应教育培训从业人员 -/
def trainingRequired (enterprise individualBusiness operatesHalalFood : Bool) : Bool :=
  (enterprise || individualBusiness) && operatesHalalFood

theorem trainingNeedsHalalFoodBusiness (enterprise individualBusiness : Bool) :
    trainingRequired enterprise individualBusiness false = false := by
  cases enterprise <;> cases individualBusiness <;> rfl

example : trainingRequired false true true = true := rfl
example : trainingRequired true false true = true := rfl
example : trainingRequired true false false = false := rfl
```

</details>

### [山西省湿地保护条例](https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8)

索引公布日 2023-04-01，施行日 2023-06-01。

> 第十二条　湿地符合下列条件之一，并且面积二十公顷以上的，可以认定为省级重要湿地：
> （一）国家和本省重点保护野生动植物集中分布的；
> （二）国家级、省级湿地类型自然保护区和湿地公园的；
> （三）鸟类集中繁殖地、越冬地、迁徙停歇地的；
> （四）鱼类等水生动物产卵场、索饵场、越冬场和洄游通道的；
> （五）位于河流及其源头区或者其他重要水源地，具有重要生态功能和生态价值的；
> （六）其他具有特殊保护价值的。

[第 12 条 · 认定门槛及备选条件 · 查看 Lean 形式化](山西省湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 认定门槛及备选条件。面积至少二十公顷且符合任一列举条件，可以认定为省级重要湿地 -/
def meetsProvincialWetlandCriteria (areaHectares : Rat)
    (protectedSpecies reserveOrPark birdHabitat aquaticHabitat importantWaterSource specialValue : Bool) :
    Bool :=
  decide (20 ≤ areaHectares) &&
    (protectedSpecies || reserveOrPark || birdHabitat || aquaticHabitat ||
      importantWaterSource || specialValue)

theorem area_below_twenty_precludes_recognition (areaHectares : Rat)
    (protectedSpecies reserveOrPark birdHabitat aquaticHabitat importantWaterSource specialValue : Bool)
    (h : areaHectares < 20) :
    meetsProvincialWetlandCriteria areaHectares protectedSpecies reserveOrPark birdHabitat
      aquaticHabitat importantWaterSource specialValue = false := by
  simp [meetsProvincialWetlandCriteria, Rat.not_le.mpr h]

example : meetsProvincialWetlandCriteria 20 false false false false false true = true := by decide
example : meetsProvincialWetlandCriteria (19.5) true false false false false false = false := by decide +kernel
```

</details>

> 第十八条　一般湿地的名录以及范围由设区的市、县级人民政府或者县级以上人民政府授权的部门发布，并报省人民政府林业草原主管部门备案。

[第 18 条 · 一般湿地名录和范围的发布与备案 · 查看 Lean 形式化](山西省湿地保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般湿地名录和范围的发布与备案。设区的市政府、县级政府或县级以上政府授权的部门发布名录和范围，并报省人民政府林业草原主管部门备案 -/
def completesWetlandPublication (cityWithDistricts countyGovernment authorizedDepartment
    filedWithProvincialForestryAndGrasslandAuthority : Bool) : Bool :=
  (cityWithDistricts || countyGovernment || authorizedDepartment) &&
    filedWithProvincialForestryAndGrasslandAuthority

theorem authorized_publication_still_requires_filing
    (cityWithDistricts countyGovernment authorizedDepartment : Bool)
    (h : completesWetlandPublication cityWithDistricts countyGovernment authorizedDepartment false = true) :
    False := by
  simp [completesWetlandPublication] at h

example : completesWetlandPublication false false true true = true := by decide
example : completesWetlandPublication false false false true = false := by decide +kernel
```

</details>

### [山西省煤炭清洁高效利用促进条例](https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a)

索引公布日 2022-12-09，施行日 2023-01-01。

> 第二十条　[省人民政府应当制定煤矸石井下充填、地面回填等技术标准，规范煤矸石综合利用。]{.mark}
> [将煤矸石和粉煤灰用于绿色建材生产和工程建设的，县级以上人民政府应当给予支持。]{.mark}

[第 20 条 · 县级以上人民政府对资源利用的支持 · 查看 Lean 形式化](山西省煤炭清洁高效利用促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府对资源利用的支持。分别记录煤矸石、粉煤灰在绿色建材生产和工程建设中的用途，以两类材料和两类用途均满足的情形建模 -/
def coversBothResourceUses (gangueUsed flyAshUsed greenMaterials construction : Bool) :
    Bool :=
  gangueUsed && flyAshUsed && greenMaterials && construction

def governmentSupportRequired (countyLevelOrAbove qualifyingUse : Bool) : Bool :=
  countyLevelOrAbove && qualifyingUse

theorem qualifyingUseRequiresGovernmentSupport (countyLevelOrAbove : Bool) :
    governmentSupportRequired countyLevelOrAbove (coversBothResourceUses true true true true) =
      countyLevelOrAbove := by
  cases countyLevelOrAbove <;> decide

example : governmentSupportRequired true (coversBothResourceUses true true true true) =
    true := by decide

example : governmentSupportRequired false (coversBothResourceUses true true true true) =
    false := by decide
```

</details>

> 第二十六条　[省人民政府能源主管部门应当建立煤炭清洁高效利用公共服务平台，向社会提供法律法规、政策文件、标准规范、金融服务、权益保障等信息咨询服务。]{.mark}

[第 26 条 · 公共服务平台与社会信息咨询 · 查看 Lean 形式化](山西省煤炭清洁高效利用促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共服务平台与社会信息咨询。省人民政府能源主管部门须建平台，并向社会提供包括权益保障在内的所列五类信息咨询 -/
structure PublicConsultation where
  platformEstablished : Bool
  legalRules : Bool
  policyDocuments : Bool
  standards : Bool
  financialServices : Bool
  rightsProtection : Bool

def providesRequiredConsultation (service : PublicConsultation) : Bool :=
  service.platformEstablished && service.legalRules && service.policyDocuments &&
    service.standards && service.financialServices && service.rightsProtection

theorem platformWithoutRightsInformationIsInsufficient (service : PublicConsultation)
    (missing : service.rightsProtection = false) :
    providesRequiredConsultation service = false := by
  simp [providesRequiredConsultation, missing]

example : providesRequiredConsultation ⟨true, true, true, true, true, true⟩ =
    true := by decide

example : providesRequiredConsultation ⟨true, true, true, true, true, false⟩ =
    false := by decide
```

</details>

### [山西省燃气管理条例](https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0)

索引公布日 2022-03-30，施行日 2022-07-01。

> 第十二条　设区的市、县（市）人民政府可以根据燃气发展和燃气管网建设情况，划定禁止使用瓶装液化石油气的区域，制定瓶装液化石油气的替代措施，并向社会公布。

[第 12 条 · 第十二条瓶装液化石油气禁用区划定 · 查看 Lean 形式化](山西省燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条瓶装液化石油气禁用区划定。设区的市或县（市）人民政府行使划定权限时，以燃气发展和管网建设为依据，制定替代措施并向社会公布 -/
def art12DesignationCompliant (authorizedGovernment designated consideredGasDevelopment
    consideredNetwork alternativeMeasures published : Bool) : Bool :=
  !designated ||
    (authorizedGovernment && consideredGasDevelopment && consideredNetwork &&
      alternativeMeasures && published)

theorem art12_publicationRequired :
    art12DesignationCompliant true true true true true = id := by
  funext published
  cases published <;> decide

example : art12DesignationCompliant true true true true true true = true := by decide
example : art12DesignationCompliant true true true false true true = false := by decide
example : art12DesignationCompliant true false false false false false = true := by decide
```

</details>

> 第三十五条　燃气器具销售者应当为消费者提供安装、维修服务。从事燃气器具安装维修的人员，应当经培训合格后持证上岗。
> 燃气器具安装维修单位取得燃气燃烧器具安装维修资质后，方可从事安装维修业务。

[第 35 条 · 第三十五条销售者服务义务及安装维修从业条件 · 查看 Lean 形式化](山西省燃气管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十五条销售者服务义务及安装维修从业条件。分别检验销售者提供安装和维修服务、从业人员培训合格和持证、从业单位取得安装维修资质三项要求 -/
def art35SellerServices (installation repair : Bool) : Bool :=
  installation && repair

def art35ProviderConditions (qualifiedTraining holdsCertificate qualifiedUnit : Bool) : Bool :=
  qualifiedTraining && holdsCertificate && qualifiedUnit

theorem art35_trainingRequired (qualifiedTraining : Bool)
    (compliant : art35ProviderConditions qualifiedTraining true true = true) :
    qualifiedTraining = true := by
  simpa [art35ProviderConditions] using compliant

example : art35SellerServices true true = true := by decide
example : art35SellerServices true false = false := by decide
example : art35ProviderConditions true true true = true := by decide
example : art35ProviderConditions true true false = false := by decide
```

</details>

### [山西省物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694)

索引公布日 2025-11-26，施行日 2026-01-01。

> 第二十八条　已竣工验收合格但尚未出售或者尚未交付的物业，物业费由建设单位承担。
> 出售物业交付之日的次月至前期物业服务合同终止之日的当月发生的物业费，由业主承担，商品房买卖合同另有约定的除外。
> 新建物业自首套物业交付一年内，县级以上人民政府物业管理主管部门应当组织街道办事处或者乡镇人民政府、居（村）民委员会、业主代表对物业服务等级达标情况进行实地核查，根据核查结果重新核定服务等级，并督促物业服务企业执行与服务等级对应的收费标准。

[第 28 条 · 交付后前期物业费的业主承担期间 · 查看 Lean 形式化](山西省物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交付后前期物业费的业主承担期间。已出售物业从交付次月至前期服务合同终止当月发生的物业费由业主承担，但买卖合同另有约定的除外 -/
def ownerPaysUnderDefaultRule (sold contrarySaleAgreement : Bool)
    (deliveryMonth endMonth feeMonth : Nat) : Bool :=
  sold && !contrarySaleAgreement &&
    decide (deliveryMonth < feeMonth ∧ feeMonth ≤ endMonth)

theorem deliveryMonthExcludedFromOwnerPeriod
    (sold agreement : Bool) (deliveryMonth endMonth : Nat) :
    ownerPaysUnderDefaultRule sold agreement deliveryMonth endMonth deliveryMonth = false := by
  simp [ownerPaysUnderDefaultRule]

example : ownerPaysUnderDefaultRule true false 2 5 5 = true := by decide
example : ownerPaysUnderDefaultRule true true 2 5 3 = false := by decide
example : ownerPaysUnderDefaultRule true false 2 5 6 = false := by decide
```

</details>

> 第二十九条　建设单位在销售物业前，应当制定临时管理规约，作为商品房买卖合同的附件，并在销售场所显著位置公示。
> 临时管理规约违反有关规定或者侵害业主合法权益的，由物业所在地的县级人民政府物业管理主管部门责令建设单位重新制定。

[第 29 条 · 临时管理规约的重新制定 · 查看 Lean 形式化](山西省物业管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时管理规约的重新制定。规约违反有关规定或侵害业主合法权益，物业所在地县级物业管理主管部门即应责令建设单位重新制定 -/
def mustOrderRedrafting (violatesApplicableRules infringesOwnersRights : Bool) : Bool :=
  violatesApplicableRules || infringesOwnersRights

theorem infringementIndependentlyRequiresRedrafting (violates : Bool) :
    mustOrderRedrafting violates true = true := by
  cases violates <;> decide

example : mustOrderRedrafting true false = true := by decide
example : mustOrderRedrafting false true = true := by decide
example : mustOrderRedrafting false false = false := by decide
```

</details>

### [山西省生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1)

索引公布日 2025-11-26，施行日 2026-01-01。

> 第十条　省、设区的市人民政府生态环境主管部门会同有关部门，根据国家生态环境保护规划的要求，编制本行政区域的生态环境保护规划，报同级人民政府批准并公布实施。
> 生态环境保护规划的内容包括污染防治、生态保护和应对气候变化的目标、任务、保障措施等，并与国土空间规划等相衔接。

[第 10 条 · 生态环境保护规划编制和实施流程 · 查看 Lean 形式化](山西省生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境保护规划编制和实施流程。会同有关部门按国家规划要求编制本行政区域规划，报同级人民政府批准并公布实施 -/
def planningProcessComplete (jointDraft followsNationalPlan sameLevelApproval publishedForImplementation : Bool) :
    Bool :=
  jointDraft && followsNationalPlan && sameLevelApproval && publishedForImplementation

theorem publicationWithoutApprovalInsufficient (jointDraft followsNationalPlan : Bool) :
    planningProcessComplete jointDraft followsNationalPlan false true = false := by
  simp [planningProcessComplete]

example : planningProcessComplete true true true true = true := rfl
example : planningProcessComplete true false true true = false := rfl
```

</details>

> 第二十六条　重点排污单位、其他法定应当披露生态环境信息的企业事业单位和其他生产经营者应当依法、及时、真实、准确、完整地披露污染物排放信息、温室气体排放信息等生态环境信息。

[第 26 条 · 信息披露义务主体及质量要求 · 查看 Lean 形式化](山西省生态环境保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息披露义务主体及质量要求。重点排污单位和其他法定披露主体须依法、及时、真实、准确、完整地披露生态环境信息 -/
def disclosureSatisfied
    (keyPolluter otherwiseRequired lawful timely truthful accurate complete : Bool) : Bool :=
  !(keyPolluter || otherwiseRequired) || (lawful && timely && truthful && accurate && complete)

theorem requiredDisclosureCannotBeIncomplete
    (keyPolluter otherwiseRequired lawful timely truthful accurate : Bool)
    (required : (keyPolluter || otherwiseRequired) = true) :
    disclosureSatisfied keyPolluter otherwiseRequired lawful timely truthful accurate false = false := by
  simp [disclosureSatisfied, required]

example : disclosureSatisfied false true true true true true true = true := rfl
example : disclosureSatisfied true false true false true true true = false := rfl
```

</details>

### [山西省电力设施保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e)

索引公布日 2014-07-25，施行日 2014-09-01。

> 第十七条　通信、广播等线路设施需要交叉跨越电力线路设施的，建设单位应当征得电力线路设施所有权人同意，并采取安全措施，保证电力线路安全。

[第 17 条 · 通信或广播线路交叉跨越的所有权人同意 · 查看 Lean 形式化](山西省电力设施保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通信或广播线路交叉跨越的所有权人同意。通信、广播等线路需要交叉跨越电力线路时，建设单位须取得电力线路设施所有权人同意 -/
inductive CrossingLineKind where
  | communications | broadcast | similar | unrelated

def ownerConsentRequired (kind : CrossingLineKind) (crossesPowerLine : Bool) : Bool :=
  match kind with
  | .communications | .broadcast | .similar => crossesPowerLine
  | .unrelated => false

theorem ownerConsentForCommunicationsOrBroadcast (crossesPowerLine : Bool) :
    (ownerConsentRequired .communications crossesPowerLine = true ∧
      ownerConsentRequired .broadcast crossesPowerLine = true) ↔
      crossesPowerLine = true := by
  cases crossesPowerLine <;> decide

example : ownerConsentRequired .broadcast true = true := by decide
example : ownerConsentRequired .communications false = false := by decide
```

</details>

> 第二十条　露天开采煤炭等矿产资源，确需对电力线路设施进行迁移的，开采企业应当提前与电力设施所有权人协商，迁移所需费用由开采企业承担。

[第 20 条 · 露天采矿所需迁移的权责 · 查看 Lean 形式化](山西省电力设施保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 露天采矿所需迁移的权责。露天开采矿产资源确需迁移电力线路设施时，企业须提前协商并承担迁移费用 -/
def miningRelocationDuties (openPitMining necessaryRelocation : Bool) : Bool × Bool :=
  (openPitMining && necessaryRelocation, openPitMining && necessaryRelocation)

theorem miningRelocationObligations (openPitMining necessaryRelocation : Bool) :
    miningRelocationDuties openPitMining necessaryRelocation = (true, true) ↔
      openPitMining = true ∧ necessaryRelocation = true := by
  cases openPitMining <;> cases necessaryRelocation <;> decide

example : miningRelocationDuties true true = (true, true) := by decide
example : miningRelocationDuties true false = (false, false) := by decide
```

</details>

### [山西省电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2)

索引公布日 2026-07-30，施行日 2026-09-15。

> 第十四条　电动自行车上道路行驶，应当向设区的市、县（市、区）人民政府公安机关交通管理部门申请办理登记，并取得号牌。
> 号牌包括正式通行号牌和临时通行号牌，式样由省人民政府公安机关交通管理部门规定。

[第 14 条 · 道路通行的登记与号牌要求 · 查看 Lean 形式化](山西省电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路通行的登记与号牌要求。对电动自行车上道路行驶，核对是否向列明层级的公安机关交通管理部门申请办理登记，并取得正式或临时通行号牌 -/
inductive RegistrationOffice where
  | cityWithDistrictsTrafficManagement
  | countyLevelTrafficManagement
  | other
  deriving DecidableEq

inductive BicyclePlate where
  | formalPassage
  | temporaryPassage
  | none
  deriving DecidableEq

def roadRegistrationCompliant (onRoad : Bool) (office : RegistrationOffice)
    (applicationFiled : Bool) (plate : BicyclePlate) : Prop :=
  onRoad = true →
    applicationFiled = true ∧
      (office = .cityWithDistrictsTrafficManagement ∨ office = .countyLevelTrafficManagement) ∧
      (plate = .formalPassage ∨ plate = .temporaryPassage)

theorem plateDoesNotReplaceRegistrationApplication {office : RegistrationOffice}
    {applicationFiled : Bool} {plate : BicyclePlate}
    (h : roadRegistrationCompliant true office applicationFiled plate) :
    applicationFiled = true ∧
      (office = .cityWithDistrictsTrafficManagement ∨ office = .countyLevelTrafficManagement) :=
  ⟨(h rfl).1, (h rfl).2.1⟩

example : roadRegistrationCompliant true .countyLevelTrafficManagement true .temporaryPassage := by
  unfold roadRegistrationCompliant
  decide

example : ¬ roadRegistrationCompliant true .other true .formalPassage := by
  unfold roadRegistrationCompliant
  decide
```

</details>

> 第四十二条　违反本条例规定，过渡期截止后仍驾驶悬挂临时通行号牌的电动自行车上道路行驶的，由公安机关交通管理部门责令改正，处五十元罚款。

[第 42 条 · 过渡期届满后临时号牌的上路处罚 · 查看 Lean 形式化](山西省电动自行车管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 过渡期届满后临时号牌的上路处罚。同时具备过渡期已截止、悬挂临时号牌和驾驶上道路三个事实时，适用责令改正并处五十元罚款 -/
def temporaryPlateEnforcement (transitionEnded temporaryPlate drivenOnRoad : Bool) :
    Option (Bool × Nat) :=
  if transitionEnded && temporaryPlate && drivenOnRoad then some (true, 50) else none

theorem temporaryPlateViolationRequiresCorrectionAndFine
    {transitionEnded temporaryPlate drivenOnRoad : Bool}
    (ended : transitionEnded = true) (temporary : temporaryPlate = true)
    (driven : drivenOnRoad = true) :
    temporaryPlateEnforcement transitionEnded temporaryPlate drivenOnRoad = some (true, 50) := by
  simp [temporaryPlateEnforcement, ended, temporary, driven]

example : temporaryPlateEnforcement true true true = some (true, 50) := by decide

example : temporaryPlateEnforcement false true true = none := by decide
```

</details>

### [山西省畜禽屠宰管理条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f)

索引公布日 2024-05-30，施行日 2024-09-01。

> 第二十七条　畜禽定点屠宰厂（场）应当按照国家统计调查制度的要求，向县（市、区）人民政府农业农村主管部门报送畜禽屠宰、畜禽产品销售等相关信息。
> 畜禽定点屠宰厂（场）每年一月底前将上一年度的生产经营情况和管理制度执行情况向县（市、区）人民政府农业农村主管部门报告。

[第 27 条 · 上一年度情况的报告 · 查看 Lean 形式化](山西省畜禽屠宰管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上一年度情况的报告。定点厂场应在每年一月底前向属地县级农业农村主管部门报告上一年度生产经营及管理制度执行情况 -/
def article27MeetsAnnualReportingRequirement (byEndOfJanuary
    toLocalAgricultureAuthority coversPriorOperations coversPriorManagement : Bool) : Bool :=
  byEndOfJanuary && toLocalAgricultureAuthority && coversPriorOperations &&
    coversPriorManagement

theorem annualReportRequiresManagementInformation (onTime recipient operations : Bool) :
    article27MeetsAnnualReportingRequirement onTime recipient operations false = false := by
  cases onTime <;> cases recipient <;> cases operations <;> rfl

example : article27MeetsAnnualReportingRequirement true true true true = true := rfl
example : article27MeetsAnnualReportingRequirement true false true true = false := rfl
```

</details>

> 第四十二条　猪、牛、羊、鸡以外其他人工饲养的畜禽屠宰活动及其监督管理，参照本条例执行。

[第 42 条 · 其他人工饲养畜禽的参照执行 · 查看 Lean 形式化](山西省畜禽屠宰管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他人工饲养畜禽的参照执行。猪、牛、羊、鸡以外其他人工饲养畜禽的屠宰与监督管理，参照条例执行 -/
inductive Article42Species where
  | pig
  | cattle
  | sheep
  | chicken
  | otherLivestockOrPoultry

def article42AppliesByReference (species : Article42Species)
    (artificiallyReared : Bool) : Bool :=
  match species with
  | .otherLivestockOrPoultry => artificiallyReared
  | _ => false

theorem listedSpeciesDoNotUseReferenceRoute (artificiallyReared : Bool) :
    article42AppliesByReference .pig artificiallyReared = false ∧
    article42AppliesByReference .cattle artificiallyReared = false ∧
    article42AppliesByReference .sheep artificiallyReared = false ∧
    article42AppliesByReference .chicken artificiallyReared = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

example : article42AppliesByReference .otherLivestockOrPoultry true = true := rfl
example : article42AppliesByReference .otherLivestockOrPoultry false = false := rfl
```

</details>

### [山西省知识产权保护工作条例](https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827)

索引公布日 2021-05-28，施行日 2021-07-01。

> 第二十六条　企业、高等学校、科研机构以及其他从事科研活动的单位和个人应当执行知识产权管理国家标准，提高知识产权创造、运用、保护能力，依法维护自身合法权益。
> 企业、高等学校、科研机构以及其他从事创新、创造和创作活动的单位应当依法完善知识产权收益分配制度，保障职务发明创造、职务育种、职务作品等相关人员的合法权益。

[第 26 条 · 知识产权管理标准和收益分配 · 查看 Lean 形式化](山西省知识产权保护工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权管理标准和收益分配。依主体类别和活动分别认定执行国家标准、完善收益分配制度的义务 -/
inductive ResearchActor where
  | enterprise | university | researchInstitute | otherOrganization | individual

def followsManagementStandard (actor : ResearchActor) (conductsResearch : Bool) : Bool :=
  match actor with
  | .enterprise | .university | .researchInstitute => true
  | .otherOrganization | .individual => conductsResearch

def improvesRevenueDistribution (actor : ResearchActor) (conductsCreativeActivity : Bool) : Bool :=
  match actor with
  | .enterprise | .university | .researchInstitute => true
  | .otherOrganization => conductsCreativeActivity
  | .individual => false

theorem researchIndividualAndInnovatingUnitDuties :
    followsManagementStandard .individual true = true ∧
    improvesRevenueDistribution .individual true = false ∧
    followsManagementStandard .otherOrganization true = true ∧
    improvesRevenueDistribution .otherOrganization true = true := by decide

example : followsManagementStandard .university false = true ∧
    improvesRevenueDistribution .university false = true := by decide
example : followsManagementStandard .individual false = false ∧
    improvesRevenueDistribution .otherOrganization false = false := by decide
```

</details>

> 第四十一条　技术调查官有下列行为之一的，应当予以解聘，并从专家库中除名；给当事人造成损失的，依法承担民事责任：
> （一）泄露在知识产权案件调查过程中知悉的保密信息；
> （二）提供失实的技术认定意见；
> （三）其他妨碍案件公正处理的行为。

[第 41 条 · 技术调查官的解聘、除名与民事责任 · 查看 Lean 形式化](山西省知识产权保护工作条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 技术调查官的解聘、除名与民事责任。任一列明行为触发解聘和专家库除名；造成当事人损失时另依法承担民事责任 -/
structure InvestigationConduct where
  disclosedProtectedInformation : Bool
  gaveInaccurateTechnicalOpinion : Bool
  otherwiseObstructedFairHandling : Bool

structure InvestigationConsequences where
  dismissal : Bool
  expertRegisterRemoval : Bool
  statutoryCivilLiability : Bool
  deriving DecidableEq

def investigationConsequences (conduct : InvestigationConduct)
    (causedPartyLoss : Bool) : InvestigationConsequences :=
  let enumeratedConduct := conduct.disclosedProtectedInformation ||
    conduct.gaveInaccurateTechnicalOpinion || conduct.otherwiseObstructedFairHandling
  ⟨enumeratedConduct, enumeratedConduct, enumeratedConduct && causedPartyLoss⟩

theorem allConsequencesWhenEnumeratedConductCausesLoss
    (conduct : InvestigationConduct)
    (h : (conduct.disclosedProtectedInformation || conduct.gaveInaccurateTechnicalOpinion ||
      conduct.otherwiseObstructedFairHandling) = true) :
    investigationConsequences conduct true = ⟨true, true, true⟩ := by
  simp [investigationConsequences, h]

example : investigationConsequences ⟨false, true, false⟩ false = ⟨true, true, false⟩ := by decide
example : investigationConsequences ⟨false, false, false⟩ true = ⟨false, false, false⟩ := by decide
```

</details>

### [山西省矿产资源管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa)

索引公布日 1998-09-29。

> 第四十条　违反本条例规定，未取得采矿许可证擅自采矿的，擅自进入国家规划矿区、对国民经济具有重要价值的矿区和他人矿区范围采矿的，擅自开采国家规定实行保护性开采的特定矿种，经责令停止开采后拒不停止开采，造成矿产资源破坏，价值总额在10万元以上的，或者采取破坏性的开采方法开采，造成矿产资源严重破坏，价值总额在50万元以上的，当地地质矿产主管部门应当移送司法机关依法追究刑事责任。

[第 40 条 · 矿产资源破坏案件移送 · 查看 Lean 形式化](山西省矿产资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 矿产资源破坏案件移送。所列擅自采矿经责令停止后拒不停止并造成价值十万元以上破坏，或以破坏性方法造成价值五十万元以上严重破坏，应当移送司法机关 -/
def referralRequired (specifiedUnauthorizedMining stopOrdered refusedToStop resourceDamage
    destructiveMethod seriousDamage : Bool) (damageYuan : Nat) : Bool :=
  (specifiedUnauthorizedMining && stopOrdered && refusedToStop && resourceDamage &&
    decide (100000 ≤ damageYuan)) ||
  (destructiveMethod && seriousDamage && decide (500000 ≤ damageYuan))

theorem referral_includes_thresholds :
    referralRequired true true true true false false 100000 = true ∧
    referralRequired false false false false true true 500000 = true := by decide

example : referralRequired true true true true false false 100000 = true := by decide
example : referralRequired true true false true false false 100000 = false := by decide
example : referralRequired true true true true false false 99999 = false := by decide
example : referralRequired false false false false true true 499999 = false := by decide
```

</details>

> 第四十二条　违反本条例规定，在矿区收购明知是非法开采的矿产品进行经营的，由县级以上地质矿产主管部门没收收购的矿产品和违法所得，可以并处违法所得百分之五十以下的罚款。

[第 42 条 · 收购非法开采矿产品的处分 · 查看 Lean 形式化](山西省矿产资源管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收购非法开采矿产品的处分。在矿区收购明知非法开采的矿产品用于经营时，没收产品和违法所得，可以并处不超过违法所得一半的罚款 -/
def confiscationRequired (inMiningArea purchasedForBusiness knewIllegallyMined : Bool) : Bool :=
  inMiningArea && purchasedForBusiness && knewIllegallyMined

def additionalFineAllowed (inMiningArea purchasedForBusiness knewIllegallyMined : Bool)
    (proceeds fine : Nat) : Prop :=
  confiscationRequired inMiningArea purchasedForBusiness knewIllegallyMined = true ∧
    2 * fine ≤ proceeds

theorem additional_fine_within_limit (inMiningArea purchasedForBusiness knewIllegallyMined : Bool)
    (proceeds fine : Nat)
    (h : additionalFineAllowed inMiningArea purchasedForBusiness knewIllegallyMined proceeds fine) :
    2 * fine ≤ proceeds :=
  h.2

example : additionalFineAllowed true true true 100 50 := by
  unfold additionalFineAllowed
  decide
example : ¬ additionalFineAllowed true true true 100 51 := by
  unfold additionalFineAllowed
  decide
example : ¬ additionalFineAllowed true true false 100 50 := by
  unfold additionalFineAllowed
  decide
```

</details>

### [山西省社会信用条例](https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff)

索引公布日 2022-05-27，施行日 2022-10-01。

> 第三十二条　有关部门和单位应当根据失信行为的性质和对社会危害的严重程度，采取轻重适度的惩戒措施，但不得在法律、法规或者国家有关规定之外增设惩戒措施，不
> 得在法定惩戒标准上加重惩戒。

[第 32 条 · 惩戒限度 · 查看 Lean 形式化](山西省社会信用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 惩戒限度。惩戒须与行为性质和社会危害程度相称，有规定依据且不超出法定标准 -/
def creditPenaltyComplies (proportionate authorized exceedsStandard : Bool) : Bool :=
  proportionate && authorized && !exceedsStandard

theorem excessivePenaltyFails (proportionate authorized : Bool) :
    creditPenaltyComplies proportionate authorized true = false := by
  cases proportionate <;> cases authorized <;> rfl

example : creditPenaltyComplies true true false = true := by decide
example : creditPenaltyComplies true false false = false := by decide
```

</details>

> 第四十一条　公共信用信息提供单位、非公共信用信息
> 收集单位以及社会信用工作机构，应当将社会信用信息的异议受理情况和处理结果及时告知提出异议的信用主体。
> 信用主体有权知晓其社会信用信息的收集、共享及相关
> 使用、评价等情况，有权知晓自身信用报告载明的信息来源和变动理由。

[第 41 条 · 第一款异议告知 · 查看 Lean 形式化](山西省社会信用条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款异议告知。应向提出异议的信用主体及时告知受理情况和处理结果 -/
def objectionNoticeComplies (timelyToObjector acceptanceStatus result : Bool) : Prop :=
  timelyToObjector = true ∧ acceptanceStatus = true ∧ result = true

theorem objectionNoticeIncludesBoth {timely status result : Bool}
    (h : objectionNoticeComplies timely status result) :
    status = true ∧ result = true :=
  h.2

example : objectionNoticeComplies true true true := by
  unfold objectionNoticeComplies
  decide
example : ¬ objectionNoticeComplies true true false := by
  unfold objectionNoticeComplies
  decide
```

</details>

### [山西省社区居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1)

索引公布日 2022-09-28，施行日 2023-01-01。

> 第二十四条　社区居家养老服务机构用水、用电、用气、用热，享受居民生活类价格标准。

[第 24 条 · 居民生活类价格 · 查看 Lean 形式化](山西省社区居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民生活类价格。社区居家养老服务机构的水、电、气、热适用居民生活类价格标准 -/
inductive Utility where
  | water | electricity | gas | heat | other
  deriving DecidableEq

def residentialUtilityRate (eligibleProvider : Bool) (utility : Utility) : Bool :=
  eligibleProvider && (utility != .other)

theorem eligibleProviderReceivesListedUtilityRates (utility : Utility)
    (listed : utility ≠ .other) : residentialUtilityRate true utility = true := by
  cases utility <;> first | decide | exact (listed rfl).elim

example : residentialUtilityRate true .gas = true := by decide
example : residentialUtilityRate false .water = false := by decide
example : residentialUtilityRate true .other = false := by decide
```

</details>

> 第三十六条　本条例下列用语的含义:
> (一)社区居家养老服务机构，是指从事社区居家养老服务的法人或者非法人组织。
> (二)社区居家养老服务设施，是指专门为居家老年人提供生活照料、康复护理、文体娱乐、托养等服务的场地、房屋等。
> (三)失能老年人，是指按照国家规定评估确认的生活不
> 能自理或者不能完全自理的老年人，包含失智老年人。
> (四)特殊困难老年人，是指经济困难家庭的孤寡、失能、
> 高龄等老年人以及计划生育特殊家庭老年人。

[第 36 条 · 第一项的机构定义 · 查看 Lean 形式化](山西省社区居家养老服务条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项的机构定义。提供社区居家养老服务的法人或非法人组织属于社区居家养老服务机构 -/
def communityHomeCareProvider (serves legalPerson unincorporated : Bool) : Bool :=
  serves && (legalPerson || unincorporated)

theorem providerRequiresServiceAndOrganization (serves legalPerson unincorporated : Bool)
    (h : communityHomeCareProvider serves legalPerson unincorporated = true) :
    serves = true ∧ (legalPerson = true ∨ unincorporated = true) := by
  have conditions := Bool.and_eq_true_iff.mp h
  exact ⟨conditions.1, Bool.or_eq_true_iff.mp conditions.2⟩

example : communityHomeCareProvider true false true = true := by decide
example : communityHomeCareProvider false true false = false := by decide
example : communityHomeCareProvider true false false = false := by decide
```

</details>

### [山西省禁止公共场所随地吐痰的规定](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4)

索引公布日 2020-05-15，施行日 2020-06-01。

> 第三条　本规定所称公共场所，是指本省行政区域内的景区（点）和城市规划区内人员相对集中的下列活动场所：
> （一）图书馆、博物馆、文化馆、科技馆、美术馆、展览馆、青（少）年活动中心、体育场（馆）、影剧院等文体活动场所；
> （二）各类医疗卫生、教育教学工作场所；
> （三）机关、团体、企业事业单位和其他组织的办公、生产场所；
> （四）书店、超市、商场、商店、农贸市场、酒店、饭馆、宾馆等经营场所；
> （五）歌舞厅、咖啡厅、酒吧、网吧等休闲娱乐场所；
> （六）道路、机场、车站、码头、停车场、高速公路服务区等；
> （七）广场、公园和居民小区、零散住宅群、城中村的公共活动场所；
> （八）公共交通工具、电梯轿厢等公共密闭空间；
> （九）其他公共活动场所。

[第 3 条 · 公共场所的范围 · 查看 Lean 形式化](山西省禁止公共场所随地吐痰的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所的范围。本省行政区域内的景区（点）属于公共场所；其余按本省城市规划区内人员相对集中且属于规定活动场所筛选 -/
def isPublicPlace
    (inProvince scenicSite inUrbanPlanningArea relativelyCrowded coveredVenue : Bool) : Bool :=
  inProvince && (scenicSite || (inUrbanPlanningArea && relativelyCrowded && coveredVenue))

theorem qualifying_urban_venue_is_public (scenicSite : Bool) :
    isPublicPlace true scenicSite true true true = true := by
  cases scenicSite <;> rfl

example : isPublicPlace true true false false false = true := rfl
example : isPublicPlace true false true false true = false := rfl
example : isPublicPlace false true true true true = false := rfl
```

</details>

> 第九条　机关、团体、企业事业单位和其他组织应当按照《山西省城乡环境综合治理条例》的规定，在本责任区内设置禁止公共场所随地吐痰明显标识，劝阻随地吐痰行为，及时清除痰渍，并建立健全本单位禁止公共场所随地吐痰的规章制度，对所属工作人员在本单位公共场所随地吐痰的行为进行处理。

[第 9 条 · 单位对工作人员行为的内部处理 · 查看 Lean 形式化](山西省禁止公共场所随地吐痰的规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位对工作人员行为的内部处理。本条处理义务适用于所列单位的所属工作人员在本单位公共场所随地吐痰的行为 -/
def mustHandleStaffConduct
    (coveredOrganization ownStaff ownPublicPlace spittingOccurred : Bool) : Bool :=
  coveredOrganization && ownStaff && ownPublicPlace && spittingOccurred

theorem organization_must_handle_covered_staff_conduct
    (coveredOrganization : Bool) (covered : coveredOrganization = true) :
    mustHandleStaffConduct coveredOrganization true true true = true := by
  subst coveredOrganization
  rfl

example : mustHandleStaffConduct true true true true = true := rfl
example : mustHandleStaffConduct true false true true = false := rfl
example : mustHandleStaffConduct true true false true = false := rfl
```

</details>

### [山西省禁牧轮牧休牧条例](https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863)

索引公布日 2022-12-09，施行日 2023-01-01。

> 第十条　下列区域应当划定为禁牧区：
> （一）封育期的林地；
> （二）人工造林二十年以内的林地；
> （三）严重退化、沙化、盐碱化的草地；
> （四）修复改良期内的草地；
> （五）划定为种质资源区的草地；
> （六）法律、法规规定禁牧的其他区域。

[第 10 条 · 禁牧区的法定划定范围 · 查看 Lean 形式化](山西省禁牧轮牧休牧条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁牧区的法定划定范围。依列举的林地、草地或其他法定情形确定是否应当划定为禁牧区 -/
def mustDesignateGrazingProhibition
    (forestInEnclosure : Bool) (plantedForestAge : Option Nat)
    (severelyDegraded desertified salinized underRestoration germplasmArea otherLegalGround : Bool) :
    Bool :=
  let youngPlantation := match plantedForestAge with
    | some age => decide (age ≤ 20)
    | none => false
  forestInEnclosure || youngPlantation || severelyDegraded || desertified ||
    salinized || underRestoration || germplasmArea || otherLegalGround

theorem twentyYearPlantationCovered :
    mustDesignateGrazingProhibition false (some 20) false false false false false false = true := rfl

example :
    mustDesignateGrazingProhibition false (some 21) false false false false false false = false := rfl
example :
    mustDesignateGrazingProhibition false none false false false true false false = true := rfl
```

</details>

### [山西省私营企业工会条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656)

索引公布日 1999-11-30。

> 第六条　私营企业职工有权依照《中华人民共和国工会法》和《中国工会章程》组织和参加工会，任何单位和个人不得阻挠、干涉。
> 私营企业中以工资收入为主要生活来源的职工，承认工会章程，均可自愿加入工会;在原单位已加入工会组织的，私营企业工会应当承认其会员资格。

[第 6 条 · 第二款：入会资格与既有会员资格 · 查看 Lean 形式化](山西省私营企业工会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款：入会资格与既有会员资格。以工资为主要生活来源且承认章程的职工可以自愿入会，已在原单位入会的职工享有会员资格获承认的权利 -/
def voluntaryMembershipEligible (mainIncomeIsWages acceptsUnionCharter : Bool) : Bool :=
  mainIncomeIsWages && acceptsUnionCharter

def membershipRights (mainIncomeIsWages acceptsUnionCharter previouslyJoined : Bool) : Bool × Bool :=
  (voluntaryMembershipEligible mainIncomeIsWages acceptsUnionCharter, previouslyJoined)

theorem priorMembershipRequiresRecognition (acceptsCharter : Bool) :
    (membershipRights false acceptsCharter true).2 = true := rfl

example : membershipRights true true false = (true, false) := by decide
example : membershipRights true false false = (false, false) := by decide
```

</details>

> 第二十六条　私营企业工会主席、副主席任期未满时，不得随意变动其主席、副主席职务。因工作需要变动时，应当征得本企业工会委员会和上一级工会的同意。
> 私营企业工会主席、副主席任期内，除法定事由外，企业提前与其解除劳动合同的，应当征得本企业工会委员会和上一级工会同意。

[第 26 条 · 第二款：提前解除劳动合同的工会同意 · 查看 Lean 形式化](山西省私营企业工会条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款：提前解除劳动合同的工会同意。主席或副主席任期内提前解除劳动合同且无法定事由时，须取得本企业工会委员会和上一级工会同意 -/
def meetsTerminationConsentRule
    (officerInTerm earlyTermination statutoryGround committeeConsent higherUnionConsent : Bool) : Bool :=
  !(officerInTerm && earlyTermination && !statutoryGround) || (committeeConsent && higherUnionConsent)

theorem earlyTerminationNeedsHigherUnionConsent :
    meetsTerminationConsentRule true true false true false = false := by decide

example : meetsTerminationConsentRule true true false true true = true := by decide
example : meetsTerminationConsentRule true true false false true = false := by decide
example : meetsTerminationConsentRule true true true false false = true := by decide
```

</details>

### [山西省科学技术协会条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5)

索引公布日 1998-01-05，施行日 1998-01-05。

> 第七条　省、市（地）、县（市、区）应建立科协。省科协由省级学会和市（地）科协组成;市（地）科协由市（地）级学会和县（市、区）科协组成;县（市、区）科协由县（市、区）级学会和基层科协组成。
> 县级以上科协机关工作人员参照《国家公务员暂行条例》进行管理。

[第 7 条 · 地方科协层级与组成 · 查看 Lean 形式化](山西省科学技术协会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方科协层级与组成。省、市（地）、县（市、区）各自建立科协，同级学会与下一级科协构成该级科协。 -/
inductive AssociationLevel where
  | province | prefecture | county | grassroots
  deriving DecidableEq

def establishmentRequired : AssociationLevel → Bool
  | .province | .prefecture | .county => true
  | .grassroots => false

def composition : AssociationLevel → Option (AssociationLevel × AssociationLevel)
  | .province => some (.province, .prefecture)
  | .prefecture => some (.prefecture, .county)
  | .county => some (.county, .grassroots)
  | .grassroots => none

theorem county_association_composition :
    composition .county = some (.county, .grassroots) := rfl

example : establishmentRequired .prefecture = true := by decide
example : composition .province ≠ some (.province, .county) := by decide
```

</details>

> 第二十三条　县级以上人民政府应根据当地经济、科学技术和社会发展的需要，保障科学技术馆、青少年科学技术活动中心等科学技术普及设施的建设，充分发挥其示范作用。

[第 23 条 · 地方科普设施建设保障 · 查看 Lean 形式化](山西省科学技术协会条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方科普设施建设保障。按当地经济、科技和社会发展的需要，由县级以上政府保障科学技术馆、青少年科学技术活动中心等科普设施建设。 -/
inductive FacilityKind where
  | scienceMuseum | youthScienceCenter | otherScienceEducation | unrelated

structure DevelopmentNeeds where
  economic : Bool
  scientific : Bool
  social : Bool

def constructionSafeguardRequired (countyOrAbove : Bool) (facility : FacilityKind)
    (needs : DevelopmentNeeds) : Bool :=
  let scienceEducation := match facility with
    | .unrelated => false
    | _ => true
  countyOrAbove && scienceEducation && (needs.economic || needs.scientific || needs.social)

theorem county_government_safeguards_needed_science_museum (needs : DevelopmentNeeds)
    (h : (needs.economic || needs.scientific || needs.social) = true) :
    constructionSafeguardRequired true .scienceMuseum needs = true := by
  simpa [constructionSafeguardRequired] using h

example : constructionSafeguardRequired true .youthScienceCenter ⟨false, true, false⟩ = true := by decide
example : constructionSafeguardRequired false .scienceMuseum ⟨true, true, true⟩ = false := by decide
example : constructionSafeguardRequired true .unrelated ⟨true, true, true⟩ = false := by decide
```

</details>

### [山西省科学技术进步条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c)

索引公布日 2025-09-24，施行日 2026-01-01。

> 第十六条　利用财政性资金设立的高等学校、科学技术研究开发机构等单位应当确定专业队伍、委托独立的专业服务机构或者采取其他方式，开展科技成果转化工作。

[第 16 条 · 财政性资金设立单位的科技成果转化 · 查看 Lean 形式化](山西省科学技术进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政性资金设立单位的科技成果转化。利用财政性资金设立的适用单位，应当通过确定专业队伍、委托独立专业服务机构或者其他方式开展科技成果转化 -/
def fulfillsConversionDuty (publiclyEstablished coveredInstitution conductsConversion
    professionalTeam independentService otherMethod : Bool) : Bool :=
  !(publiclyEstablished && coveredInstitution) ||
    (conductsConversion && (professionalTeam || independentService || otherMethod))

theorem independentServiceMeetsConversionRequirement (professionalTeam otherMethod : Bool) :
    fulfillsConversionDuty true true true professionalTeam true otherMethod = true := by
  cases professionalTeam <;> cases otherMethod <;> rfl

example : fulfillsConversionDuty true true true false false true = true := rfl
example : fulfillsConversionDuty true true true false false false = false := rfl
example : fulfillsConversionDuty true true false true false false = false := rfl
```

</details>

> 第四十条　县级以上人民政府引导企业和社会组织完善体现知识、技术等创新要素价值的收益分配机制，提高科学技术人员的收入水平和福利待遇，鼓励事业单位性质的科学技术研究开发机构等在核定的绩效工资总量内绩效工资分配向科研人员倾斜。

[第 40 条 · 事业单位性质科研机构等的绩效工资倾斜 · 查看 Lean 形式化](山西省科学技术进步条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事业单位性质科研机构等的绩效工资倾斜。鼓励适用的事业单位性质科研机构等在核定的绩效工资总量内向科研人员倾斜 -/
def encouragesResearchPayTilt (coveredPublicInstitution favorsResearchStaff : Bool)
    (distributedTotal approvedTotal : Nat) : Bool :=
  coveredPublicInstitution && favorsResearchStaff && decide (distributedTotal ≤ approvedTotal)

theorem aboveApprovedTotalOutsideEncouragement (distributedTotal approvedTotal : Nat)
    (exceeds : approvedTotal < distributedTotal) :
    encouragesResearchPayTilt true true distributedTotal approvedTotal = false := by
  have outside : ¬ distributedTotal ≤ approvedTotal := Nat.not_le_of_gt exceeds
  simp [encouragesResearchPayTilt, outside]

example : encouragesResearchPayTilt true true 100 100 = true := by decide
example : encouragesResearchPayTilt true true 101 100 = false := by decide
example : encouragesResearchPayTilt true false 80 100 = false := by decide
```

</details>

### [山西省科技创新促进条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0)

索引公布日 2017-09-29，施行日 2017-12-01。

> 第二十条　科技计划（专项、基金等）项目实施期间，年度结余资金可以结转下一年度继续使用。项目通过验收后，结余资金在两年内由项目承担单位统筹安排，用于科研活动的直接支出，两年后仍有剩余的，按规定收回。

[第 20 条 · 通过验收后的科技计划项目结余资金 · 查看 Lean 形式化](山西省科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通过验收后的科技计划项目结余资金。两年内由项目承担单位统筹安排用于科研活动的直接支出，两年后仍有结余则按规定收回 -/
def requiresRecovery (accepted : Bool) (elapsedYears remainingFunds : Nat) : Prop :=
  accepted = true ∧ 2 < elapsedYears ∧ 0 < remainingFunds

theorem recoverAfterTwoYearsIffBalanceRemains (elapsedYears remainingFunds : Nat)
    (h : 2 < elapsedYears) :
    requiresRecovery true elapsedYears remainingFunds ↔ 0 < remainingFunds := by
  simp [requiresRecovery, h]

example : requiresRecovery true 3 1 := by unfold requiresRecovery; decide
example : ¬ requiresRecovery true 3 0 := by unfold requiresRecovery; decide
example : ¬ requiresRecovery true 2 1 := by unfold requiresRecovery; decide
```

</details>

> 第二十四条　具有实用价值的科技成果形成后一年以上没有转让、许可他人使用或者作价投资的，在不改变职务成果权属的前提下，科研人员可以与本单位签订协议，实施该项科技成果的转化，并享有协议约定的权益。

[第 24 条 · 职务科技成果的协议转化 · 查看 Lean 形式化](山西省科技创新促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职务科技成果的协议转化。以有实用价值、满一年未转让许可或作价投资且权属不变作为与本单位签订转化协议的条件 -/
def mayAgreeToTransform (practical : Bool) (elapsedMonths : Nat)
    (transferred licensed invested ownershipUnchanged : Bool) : Prop :=
  practical = true ∧ 12 ≤ elapsedMonths ∧ transferred = false ∧ licensed = false ∧
    invested = false ∧ ownershipUnchanged = true

theorem priorLicenseBlocksAgreementRoute (practical : Bool) (elapsedMonths : Nat)
    (transferred invested ownershipUnchanged : Bool) :
    ¬ mayAgreeToTransform practical elapsedMonths transferred true invested ownershipUnchanged := by
  simp [mayAgreeToTransform]

example : mayAgreeToTransform true 12 false false false true := by
  unfold mayAgreeToTransform
  decide

example : ¬ mayAgreeToTransform true 11 false false false true := by
  unfold mayAgreeToTransform
  decide
```

</details>

### [山西省突发事件应对条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab)

索引公布日 2012-03-28，施行日 2012-06-01。

> 第四十二条　县级以上人民政府因应对突发事件采取措施造成公民、法人和其他组织财产损失的，应当按照国家规定给予补偿;国家没有规定的，省人民政府应当制定补偿办法。

[第 42 条 · 应对措施所致财产损失 · 查看 Lean 形式化](山西省突发事件应对条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应对措施所致财产损失。县级以上政府的应对措施造成财产损失时按国家规定补偿，国家无规定时由省政府制定补偿办法 -/
inductive CompensationRoute where
  | underNationalRules | provincialRulesToBeMade | outsideScope
  deriving DecidableEq

def compensationRoute (coveredGovernment responseMeasure causedPropertyLoss nationalRules : Bool) :
    CompensationRoute :=
  if coveredGovernment && responseMeasure && causedPropertyLoss then
    if nationalRules then .underNationalRules else .provincialRulesToBeMade
  else .outsideScope

theorem provinceSetsCompensationRules :
    compensationRoute true true true false = .provincialRulesToBeMade := by decide

example : compensationRoute true true true true = .underNationalRules := by decide
example : compensationRoute true true false false = .outsideScope := by decide
```

</details>

> 第四十三条　突发事件发生地受灾人员需要过渡性安置的，县级以上人民政府应当根据实际情况，做好安置工作。
> 过渡性安置点应当设置在交通便利、方便受灾人员恢复生产和生活的区域，并采取相应的防灾、防疫措施，建设必要的配套基础设施和公共服务设施，保障受灾人员的安全和基本生活需要。

[第 43 条 · 受灾人员过渡性安置 · 查看 Lean 形式化](山西省突发事件应对条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受灾人员过渡性安置。突发事件发生地受灾人员需要过渡性安置时，县级以上政府应结合实际做好安置 -/
def placementDuty (inAffectedLocation disasterAffected needsPlacement : Bool) : Bool :=
  inAffectedLocation && disasterAffected && needsPlacement

theorem affectedPeopleNeedingPlacement (inAffectedLocation disasterAffected needsPlacement : Bool) :
    placementDuty inAffectedLocation disasterAffected needsPlacement = true ↔
      inAffectedLocation = true ∧ disasterAffected = true ∧ needsPlacement = true := by
  cases inAffectedLocation <;> cases disasterAffected <;> cases needsPlacement <;> decide

example : placementDuty true true true = true := by decide
example : placementDuty true true false = false := by decide
```

</details>

### [山西省粮食安全保障条例](https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5)

索引公布日 2025-07-30，施行日 2025-10-01。

> 第四条　县级以上人民政府承担保障粮食安全的具体责任，将粮食安全保障纳入国民经济和社会发展规划，建立健全粮食安全保障投入机制，加强科技创新能力和信息化建设，将粮食安全保障工作所需经费列入同级财政预算；建立健全粮食安全保障协调机制，研究解决粮食安全保障工作的重大问题。
> 乡镇人民政府、街道办事处按照职责做好保护耕地、促进粮食生产、应急供应等粮食安全保障相关工作。

[第 4 条 · 县级以上粮食安全保障的规划及经费 · 查看 Lean 形式化](山西省粮食安全保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上粮食安全保障的规划及经费。县级以上人民政府须将粮食安全保障纳入发展规划，并将工作所需经费列入同级财政预算 -/
def satisfiesGrainPlanningAndBudget
    (countyOrAbove includedInDevelopmentPlan includedInSameLevelBudget : Bool) : Prop :=
  countyOrAbove = true →
    includedInDevelopmentPlan = true ∧ includedInSameLevelBudget = true

theorem countyAndAboveRequiresSameLevelBudget {planning budget : Bool}
    (h : satisfiesGrainPlanningAndBudget true planning budget) : budget = true :=
  (h rfl).2

example : satisfiesGrainPlanningAndBudget true true true := fun _ => ⟨rfl, rfl⟩
example : ¬ satisfiesGrainPlanningAndBudget true true false := by
  intro h
  cases countyAndAboveRequiresSameLevelBudget h
```

</details>

> 第十六条　政府粮食储备以省级粮食储备为主，设区的市级、县级粮食储备为辅，分级负责、分级储备、分级管理。

[第 16 条 · 政府粮食储备层级与分级责任 · 查看 Lean 形式化](山西省粮食安全保障条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府粮食储备层级与分级责任。以省级储备为主、设区的市级和县级为辅，三个储备层级实行分级负责、分级储备和分级管理 -/
inductive ReserveTier
  | provincial | cityWithDistricts | county
  deriving DecidableEq

def satisfiesReserveOrganization (primary : ReserveTier) (auxiliary : ReserveTier → Prop)
    (tieredResponsibility tieredStorage tieredAdministration : Bool) : Prop :=
  primary = .provincial ∧ auxiliary .cityWithDistricts ∧ auxiliary .county ∧
    tieredResponsibility = true ∧ tieredStorage = true ∧ tieredAdministration = true

theorem tieredAdministrationRequired {primary : ReserveTier} {auxiliary : ReserveTier → Prop}
    {responsibility storage administration : Bool}
    (h : satisfiesReserveOrganization primary auxiliary responsibility storage administration) :
    administration = true := h.2.2.2.2.2

example : satisfiesReserveOrganization .provincial (· ≠ .provincial) true true true := by
  unfold satisfiesReserveOrganization
  decide
example : ¬ satisfiesReserveOrganization .provincial (· ≠ .provincial) true true false := by
  intro h
  cases tieredAdministrationRequired h
```

</details>

### [山西省红十字会条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc)

索引公布日 2024-09-28，施行日 2025-01-01。

> 第十七条　县级以上红十字会应当发展红十字志愿服务组织和志愿者，规范志愿者管理与服务，组织开展志愿者培训，为志愿服务活动提供必要的条件和保障，维护志愿者的合法权益。

[第 17 条 · 县级以上红十字会志愿服务职责 · 查看 Lean 形式化](山西省红十字会条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上红十字会志愿服务职责。仅检验活动必要条件和保障与维护志愿者合法权益两项职责 -/
def meetsVolunteerProtectionDuties (activityGuarantees rightsProtected : Bool) : Bool :=
  activityGuarantees && rightsProtected

theorem guaranteesWithoutRightsAreInsufficient :
    meetsVolunteerProtectionDuties true false = false := rfl

example : meetsVolunteerProtectionDuties true true = true := rfl
example : meetsVolunteerProtectionDuties false true = false := rfl
```

</details>

> 第二十一条　红十字会财产的主要来源：
> （一）红十字会会员缴纳的会费；
> （二）境内外组织和个人捐赠的款物；
> （三）动产和不动产的收入；
> （四）人民政府的拨款；
> （五）其他合法收入。
> 红十字会的财产受法律保护，任何组织和个人不得私分、挪用、截留或者侵占。

[第 21 条 · 第二款财产保护 · 查看 Lean 形式化](山西省红十字会条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款财产保护。任何组织和个人对红十字会财产实施私分、挪用、截留或侵占中的任一种均触及禁止 -/
def redCrossPropertyConductProhibited
    (redCrossProperty privateDistribution misuse withholding appropriation : Bool) : Bool :=
  redCrossProperty && (privateDistribution || misuse || withholding || appropriation)

theorem withholdingRedCrossPropertyIsProhibited :
    redCrossPropertyConductProhibited true false false true false = true := rfl

example : redCrossPropertyConductProhibited true false true false false = true := rfl
example : redCrossPropertyConductProhibited false false false true false = false := rfl
```

</details>

### [山西省红色文化遗址保护利用条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c)

索引公布日 2019-09-27，施行日 2019-10-01。

> 第十五条　省人民政府文物、退役军人事务行政主管部门会同同级城乡规划等有关主管部门，结合本行政区域内红色文化遗址的类别、内容、规模以及周边环境的历史和现实情况，编制全省红色文化遗址保护总体规划，报省人民政府批准后实施。

[第 15 条 · 保护总体规划实施程序 · 查看 Lean 形式化](山西省红色文化遗址保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护总体规划实施程序。省级文物、退役军人事务部门会同同级城乡规划等有关部门编制的保护总体规划须报省政府批准后实施 -/
def protectionPlanProcedureMet
    (compiledJointly approvedByProvincialGovernment : Bool) : Bool :=
  compiledJointly && approvedByProvincialGovernment

theorem approvalRequiredForPlanImplementation (compiledJointly : Bool) :
    protectionPlanProcedureMet compiledJointly false = false := by
  cases compiledJointly <;> decide

example : protectionPlanProcedureMet true true = true := by decide
example : protectionPlanProcedureMet true false = false := by decide
example : protectionPlanProcedureMet false true = false := by decide
```

</details>

> 第十六条　列入各级保护名录的红色文化遗址自核定公布之日起一年内，由核定公布该红色文化遗址的人民政府根据红色文化遗址的历史和现实状况，合理划定保护范围。
> 列入各级保护名录的红色文化遗址自核定公布之日起一年内，经省人民政府批准，由核定公布该红色文化遗址的人民政府文物或者退役军人事务行政主管部门会同城乡规划主管部门划定建设控制地带并公布。

[第 16 条 · 建设控制地带划定和公布 · 查看 Lean 形式化](山西省红色文化遗址保护利用条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制地带划定和公布。对列入保护名录的遗址，经省政府批准，由核定公布该遗址的政府的文物或退役军人事务部门会同城乡规划主管部门，自核定公布之日起一年内划定并公布建设控制地带 -/
def listedSiteControlZoneProcedureMet
    (listed withinOneYear approved culturalRelics veterans planning published : Bool) : Bool :=
  listed && withinOneYear && approved && (culturalRelics || veterans) && planning && published

theorem controlZoneDepartmentRequirements (culturalRelics veterans planning : Bool) :
    listedSiteControlZoneProcedureMet true true true culturalRelics veterans planning true =
      ((culturalRelics || veterans) && planning) := by
  cases culturalRelics <;> cases veterans <;> cases planning <;> decide

example : listedSiteControlZoneProcedureMet true true true false true true true = true := by decide
example : listedSiteControlZoneProcedureMet true true true true false false true = false := by decide
example : listedSiteControlZoneProcedureMet true false true true false true true = false := by decide
```

</details>

### [山西省组织实施宪法宣誓办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281263a552f4)

索引公布日 2015-11-26。

> 第二条　本省各级人民代表大会及县级以上各级人民代表大会常务委员会选举或者任命、决定任命、批准任命的国家工作人员，以及各级人民政府、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。

[第 2 条 · 就职时公开宣誓 · 查看 Lean 形式化](山西省组织实施宪法宣誓办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 就职时公开宣誓。条文所列机关依所列方式产生的国家工作人员，在就职时应当公开宣誓。 -/
def publicOathDue (stateWorker coveredSelection takingOffice : Bool) : Bool :=
  stateWorker && coveredSelection && takingOffice

theorem oathRequiresTakingOffice (stateWorker coveredSelection : Bool) :
    publicOathDue stateWorker coveredSelection false = false := by
  cases stateWorker <;> cases coveredSelection <;> rfl

example : publicOathDue true true true = true := rfl
example : publicOathDue true false true = false := rfl
```

</details>

> 第八条　设区的市、县（市、区）人民代表大会及其常务委员会选举或者任命、决定任命、批准任命的国家工作人员，乡（镇）人民代表大会选举的国家工作人员，在依照法定程序产生后，分别由选举或者任命、决定任命的机关参照本办法组织进行宪法宣誓。
> 县级以上人民政府及其部门、人民法院、人民检察院以及乡镇人民政府任命的国家工作人员，在就职时进行宪法宣誓，宣誓仪式由任命机关组织。

[第 8 条 · 县级以上有关机关和乡镇政府任命人员的宣誓 · 查看 Lean 形式化](山西省组织实施宪法宣誓办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上有关机关和乡镇政府任命人员的宣誓。对第二款适用范围内任命的国家工作人员，由任命机关在就职时组织宣誓。 -/
def appointmentCeremonyConditions (coveredAppointment takingOffice : Bool)
    (appointingAuthority organizingAuthority : Nat) : Prop :=
  coveredAppointment = true ∧ takingOffice = true ∧ organizingAuthority = appointingAuthority

theorem differentOrganizerFails {coveredAppointment takingOffice : Bool}
    {appointingAuthority organizingAuthority : Nat}
    (h : organizingAuthority ≠ appointingAuthority) :
    ¬ appointmentCeremonyConditions coveredAppointment takingOffice
      appointingAuthority organizingAuthority :=
  fun conditions => h conditions.2.2

example : appointmentCeremonyConditions true true 1 1 := by
  unfold appointmentCeremonyConditions; decide
example : ¬ appointmentCeremonyConditions true true 1 2 := by
  unfold appointmentCeremonyConditions; decide
```

</details>

> 第九条　宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。
> 宣誓仪式可以采取单独宣誓或者集体宣誓的形式。单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。集体宣誓时，由负责组织宣誓仪式的机关指定一人领誓，领誓人左手抚按《中华人民共和国宪法》，右手举拳，领诵誓词；其他宣誓人整齐排列，右手举拳，跟诵誓词。
> 负责组织宣誓仪式的机关，可以根据本办法并结合实际情况，对宣誓的具体事项作出规定。

[第 9 条 · 宣誓场所和集体宣誓 · 查看 Lean 形式化](山西省组织实施宪法宣誓办法.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣誓场所和集体宣誓。场所须庄重严肃并悬挂国旗或者国徽。集体宣誓由组织机关指定一人领誓，领誓人和其他宣誓人须分别符合规定动作。 -/
def groupOathConditions (solemn flag emblem leaderActions groupActions : Bool)
    (designatedLeaders : Nat) : Prop :=
  solemn = true ∧ (flag = true ∨ emblem = true) ∧ designatedLeaders = 1 ∧
    leaderActions = true ∧ groupActions = true

theorem twoLeadersFail (solemn flag emblem leaderActions groupActions : Bool) :
    ¬ groupOathConditions solemn flag emblem leaderActions groupActions 2 :=
  fun h => (by decide : (2 : Nat) ≠ 1) h.2.2.1

example : groupOathConditions true false true true true 1 := by
  unfold groupOathConditions; decide
example : ¬ groupOathConditions true false false true true 1 := by
  unfold groupOathConditions; decide
```

</details>

### [山西省经济林发展条例](https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274)

索引公布日 2020-05-15，施行日 2020-07-01。

> 第二十一条　鼓励实行经济林产业股份制经营模式，可以将经济林、生产工具、技术、资金等要素入股，实行统一经营、风险共担、利益共享。

[第 21 条 · 经济林产业股份制经营 · 查看 Lean 形式化](山西省经济林发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经济林产业股份制经营。股份制经营可以以经济林、生产工具、技术或资金等要素入股，实行统一经营、风险共担、利益共享 -/
inductive ExpressShareContribution where
  | economicForest | equipment | technology | funds

structure EconomicForestShareArrangement where
  contribution : ExpressShareContribution
  unifiedOperations : Bool
  sharedRisks : Bool
  sharedBenefits : Bool

def followsShareArrangement (arrangement : EconomicForestShareArrangement) : Bool :=
  arrangement.unifiedOperations && arrangement.sharedRisks && arrangement.sharedBenefits

theorem technologyShareUsesCommonArrangement (unifiedOperations sharedRisks sharedBenefits : Bool) :
    followsShareArrangement ⟨.technology, unifiedOperations, sharedRisks, sharedBenefits⟩ = true ↔
      unifiedOperations = true ∧ sharedRisks = true ∧ sharedBenefits = true := by
  cases unifiedOperations <;> cases sharedRisks <;> cases sharedBenefits <;> decide

example : followsShareArrangement ⟨.equipment, true, true, true⟩ = true := by decide
example : followsShareArrangement ⟨.funds, true, false, true⟩ = false := by decide
```

</details>

> 第二十二条　设区的市、县（市、区）人民政府可以采取政府购买服务的方式，支持有资质的扶贫造林专业合作社参与经济林发展。
> 鼓励企业、合作社牵头建设经济林基地，推行"企业+合作社+基地+农户"的经济林发展模式。
> 鼓励实行"专业技术服务队+合作社+农户"的经济林管理模式，实现经济林专业化、标准化管理。
> 专业技术服务队可以开展有偿技术服务。

[第 22 条 · 政府购买服务支持经济林发展 · 查看 Lean 形式化](山西省经济林发展条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府购买服务支持经济林发展。设区的市或县级人民政府可以通过购买服务支持有资质的扶贫造林专业合作社参与经济林发展 -/
inductive PurchaseGovernmentLevel where
  | cityWithDistricts | countyLevel | other

def mayPurchaseForestrySupport (level : PurchaseGovernmentLevel)
    (isPovertyAlleviationAfforestationCooperative hasQualification : Bool) : Bool :=
  match level with
  | .cityWithDistricts | .countyLevel =>
    isPovertyAlleviationAfforestationCooperative && hasQualification
  | .other => false

theorem unqualifiedCooperativeOutsidePurchaseSupport
    (isPovertyAlleviationAfforestationCooperative : Bool) :
    mayPurchaseForestrySupport .cityWithDistricts
        isPovertyAlleviationAfforestationCooperative false = false ∧
      mayPurchaseForestrySupport .countyLevel
        isPovertyAlleviationAfforestationCooperative false = false := by
  cases isPovertyAlleviationAfforestationCooperative <;> decide

example : mayPurchaseForestrySupport .cityWithDistricts true true = true := by decide
example : mayPurchaseForestrySupport .other true true = false := by decide
```

</details>

### [山西省统计条例](https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d)

索引公布日 2021-03-31，施行日 2021-06-01。

> 第二十二条　县级以上人民政府统计机构和有关部门对统计调查取得的统计资料，依据部门职责实行共享，用于统计分析、统计咨询、统计监测评价等工作。

[第 22 条 · 统计资料部门共享 · 查看 Lean 形式化](山西省统计条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统计资料部门共享。县级以上人民政府统计机构和有关部门对调查取得的资料依据职责实行共享，供统计分析、咨询、监测评价等工作使用 -/
def surveySharingRequired (countyOrHigherAgency relevantDepartment surveyData withinDuties : Bool) : Bool :=
  (countyOrHigherAgency || relevantDepartment) && surveyData && withinDuties

theorem sharingRequiresDepartmentDuties (agency department surveyData : Bool) :
    surveySharingRequired agency department surveyData false = false := by
  simp [surveySharingRequired]

example : surveySharingRequired true false true true = true := by decide
example : surveySharingRequired false true false true = false := by decide
example : surveySharingRequired false false true true = false := by decide
```

</details>

> 第三十二条　违反本条例规定，有关部门拒绝提供数据需求内容和资料的，依法责令改正，通报批评；造成严重后果的，依法对责任人给予处分。

[第 32 条 · 拒绝提供统计资料的责任 · 查看 Lean 形式化](山西省统计条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒绝提供统计资料的责任。有关部门违规拒绝提供数据需求内容和资料时，责令改正并通报批评，造成严重后果时另对责任人处分 -/
structure StatisticsRefusalResponse where
  correction : Bool
  publicCriticism : Bool
  discipline : Bool
  deriving DecidableEq

def statisticsRefusalResponse (relevantDepartment unlawfulRefusal seriousConsequences : Bool) :
    StatisticsRefusalResponse :=
  let violation := relevantDepartment && unlawfulRefusal
  ⟨violation, violation, violation && seriousConsequences⟩

theorem seriousConsequencesAddDiscipline :
    statisticsRefusalResponse true true true = ⟨true, true, true⟩ := by decide

example : statisticsRefusalResponse true true false = ⟨true, true, false⟩ := by decide
example : statisticsRefusalResponse true false true = ⟨false, false, false⟩ := by decide
```

</details>

### [山西省绿色建筑发展条例](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4)

索引公布日 2022-09-28，施行日 2022-12-01。

> 第十三条　设区的市、县(市)人民政府住房和城乡建设主管部门应当对一星级以上绿色建筑施工图专项设计文件进行专家论证。

[第 13 条 · 施工图专家论证 · 查看 Lean 形式化](山西省绿色建筑发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工图专家论证。设区的市、县或县级市住建主管部门对一星级及以上绿色建筑施工图专项设计文件组织专家论证 -/
inductive ReviewJurisdiction where
  | districtCity | county | countyCity | other
  deriving DecidableEq

def requiresExpertReview (jurisdiction : ReviewJurisdiction)
    (housingAuthority specialDrawing greenBuilding : Bool) (stars : Nat) : Bool :=
  jurisdiction != .other && housingAuthority && specialDrawing &&
    greenBuilding && decide (1 ≤ stars)

theorem one_star_requires_expert_review :
    requiresExpertReview .districtCity true true true 1 = true ∧
    requiresExpertReview .county true true true 1 = true ∧
    requiresExpertReview .countyCity true true true 1 = true := by decide

example : requiresExpertReview .county true true true 2 = true := by decide
example : requiresExpertReview .county true true true 0 = false := by decide
example : requiresExpertReview .county true false true 2 = false := by decide
```

</details>

> 第十四条　建设单位编制的项目可行性研究报告或者项目申请报告，应当包含建筑能耗、可再生能源利用以及建筑碳排放分析报告等内容，明确绿色建筑建设指标和实施方案。

[第 14 条 · 建设项目报告内容 · 查看 Lean 形式化](山西省绿色建筑发展条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目报告内容。建设单位编制的项目可行性研究报告或项目申请报告须包含能耗、可再生能源利用和碳排放分析，并明确建设指标及实施方案 -/
inductive ProjectReportKind where
  | feasibility | application | other
  deriving DecidableEq

structure GreenReportContent where
  energyUse : Bool
  renewableUse : Bool
  carbonEmissions : Bool
  buildingTargets : Bool
  implementationPlan : Bool

def containsListedGreenContent (contents : GreenReportContent) : Bool :=
  contents.energyUse && contents.renewableUse && contents.carbonEmissions &&
    contents.buildingTargets && contents.implementationPlan

def meetsGreenReportRule (kind : ProjectReportKind) (preparedByDeveloper : Bool)
    (contents : GreenReportContent) : Bool :=
  !(preparedByDeveloper && kind != .other) || containsListedGreenContent contents

theorem both_reports_require_listed_content (contents : GreenReportContent) :
    meetsGreenReportRule .feasibility true contents = containsListedGreenContent contents ∧
    meetsGreenReportRule .application true contents = containsListedGreenContent contents := by
  exact ⟨rfl, rfl⟩

example : meetsGreenReportRule .application true ⟨true, true, true, true, true⟩ = true := by decide
example : meetsGreenReportRule .feasibility true ⟨true, true, false, true, true⟩ = false := by decide
```

</details>

### [山西省节约用水条例](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4)

索引公布日 2025-06-04，施行日 2025-07-01。

> 第十七条　列入国家、省、市三级重点监控用水单位名录的用水单位，应当定期开展水平衡测试。
> 未列入国家、省、市三级重点监控用水单位名录的用水单位有下列情形之一，应当及时开展水平衡测试：
> （一）实际用水量超过计划用水量一定比例的；
> （二）实际单位用水量超过用水定额的；
> （三）实际用水情况发生异常变化的。
> 用水单位应当根据水平衡测试结果制定节水方案和措施，实施节水改造。

[第 17 条 · 水平衡测试的触发和时效 · 查看 Lean 形式化](山西省节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水平衡测试的触发和时效。重点监控名录内单位定期测试；名录外单位在实际用水量超过计划规定比例、实际单位用水量超过定额或用水异常任一情形下及时测试 -/
inductive WaterBalanceTest where
  | periodic
  | prompt
  | noTrigger
  deriving DecidableEq

def waterBalanceTest (listed abovePlanThreshold aboveUnitQuota abnormalUse : Bool) :
    WaterBalanceTest :=
  if listed then .periodic
  else if abovePlanThreshold || aboveUnitQuota || abnormalUse then .prompt
  else .noTrigger

theorem unlistedAbnormalUseRequiresPromptTest (abovePlanThreshold aboveUnitQuota : Bool) :
    waterBalanceTest false abovePlanThreshold aboveUnitQuota true = .prompt := by
  simp [waterBalanceTest]

example : waterBalanceTest true false false false = .periodic := by decide
example : waterBalanceTest false false true false = .prompt := by decide
example : waterBalanceTest false false false false ≠ .prompt := by decide
```

</details>

> 第十八条　建设需要取水的地热能开发利用项目，应当对取水和回灌进行计量，实行同一含水层等量取水和回灌，不得对地下水造成污染。

[第 18 条 · 需取水的地热项目的用水合规 · 查看 Lean 形式化](山西省节约用水条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 需取水的地热项目的用水合规。项目须对取水和回灌分别计量，并满足同一含水层、取灌等量且不造成地下水污染 -/
def geothermalWaterComplies (withdrawalMetered rechargeMetered sameAquifer pollutes : Bool)
    (withdrawalVolume rechargeVolume : Nat) : Prop :=
  withdrawalMetered = true ∧ rechargeMetered = true ∧ sameAquifer = true ∧
    withdrawalVolume = rechargeVolume ∧ pollutes = false

theorem unequalGeothermalVolumesFail (withdrawalMetered rechargeMetered sameAquifer pollutes : Bool)
    (withdrawal recharge : Nat) (unequal : withdrawal ≠ recharge) :
    ¬ geothermalWaterComplies withdrawalMetered rechargeMetered sameAquifer pollutes withdrawal recharge := by
  intro compliance
  exact unequal compliance.2.2.2.1

example : geothermalWaterComplies true true true false 100 100 := by
  unfold geothermalWaterComplies
  decide
example : ¬ geothermalWaterComplies true true false false 100 100 := by
  unfold geothermalWaterComplies
  decide
```

</details>

### [山西省节约能源条例](https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352)

索引公布日 2023-09-22，施行日 2024-01-01。

> 第五条　县级以上人民政府管理节能工作的部门（以下简称节能主管部门）负责本行政区域内节能监督管理工作。
> 县级以上人民政府有关部门在各自职责范围内负责节能监督管理工作，并接受同级节能主管部门的指导。

[第 5 条 · 同级节能主管部门指导和有关部门职责 · 查看 Lean 形式化](山西省节约能源条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级节能主管部门指导和有关部门职责。县级以上人民政府有关部门在各自职责内开展节能监督管理，并接受同级节能主管部门指导 -/
def supervisionWithGuidance (countyOrAbove relevantDepartment withinDuties : Bool) : Bool :=
  countyOrAbove && relevantDepartment && withinDuties

theorem outsideAssignedDuties (countyOrAbove relevantDepartment : Bool) :
    supervisionWithGuidance countyOrAbove relevantDepartment false = false := by
  cases countyOrAbove <;> cases relevantDepartment <;> rfl

example : supervisionWithGuidance true true true = true := by decide
example : supervisionWithGuidance false true true = false := by decide
```

</details>

### [山西省行政执法条例](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39)

索引公布日 2019-07-31，施行日 2020-01-01。

> 第十六条　行政执法机关应当通过政府网站及政务新媒体、办事大厅公示栏、服务窗口等向社会及时公示执法依据、执法权限、执法程序、执法结果、监督方式等有关行政执法信息，涉及国家秘密、商业秘密和个人隐私的除外。

[第 16 条 · 执法信息及时公示与除外情形 · 查看 Lean 形式化](山西省行政执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法信息及时公示与除外情形。应及时向社会公示有关行政执法信息，涉及国家秘密、商业秘密或个人隐私的除外 -/
def timelyDisclosureRequired (enforcementInformation stateSecret tradeSecret personalPrivacy : Bool) :
    Bool :=
  enforcementInformation && !(stateSecret || tradeSecret || personalPrivacy)

theorem disclosureExceptionApplies (information stateSecret tradeSecret privacy : Bool)
    (h : stateSecret = true ∨ tradeSecret = true ∨ privacy = true) :
    timelyDisclosureRequired information stateSecret tradeSecret privacy = false := by
  rcases h with h | h | h <;> simp [timelyDisclosureRequired, h]

example : timelyDisclosureRequired true false false false = true := by decide
example : timelyDisclosureRequired true false false true = false := by decide
```

</details>

> 第二十七条　行政执法机关作出重大执法决定前，应当进行法制审核，未经法制审核或者审核未通过的，不得作出决定。
> 行政执法机关应当根据前款规定，结合本行业、本部门实际，编制重大执法决定法制审核目录清单，并向社会公示。

[第 27 条 · 重大执法决定前的法制审核 · 查看 Lean 形式化](山西省行政执法条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大执法决定前的法制审核。重大执法决定前应进行法制审核，未经审核或审核未通过均不得作出决定 -/
def clearsLegalReviewGate (major reviewedBeforeDecision passedReview : Bool) : Bool :=
  !major || (reviewedBeforeDecision && passedReview)

theorem majorDecisionRequiresPriorReview (reviewed passed : Bool)
    (h : clearsLegalReviewGate true reviewed passed = true) :
    reviewed = true ∧ passed = true := by
  simpa [clearsLegalReviewGate, Bool.and_eq_true] using h

example : clearsLegalReviewGate true true true = true := by decide
example : clearsLegalReviewGate true false true = false := by decide
example : clearsLegalReviewGate true true false = false := by decide
```

</details>

### [山西省见义勇为人员保护和奖励条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b)

索引公布日 2006-05-26。

> 第九条　公民实施见义勇为行为后，任何单位和个人都可以向见义勇为发生地县（市、区）人民政府确定的主管部门申报，申报时应当提供有关情况;本人及其亲属或者所在单位、居民委员会、村民委员会申报的，应当提供事迹材料和有关证明材料。

[第 9 条 · 见义勇为申报的材料要求 · 查看 Lean 形式化](山西省见义勇为人员保护和奖励条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 见义勇为申报的材料要求。一般申报须提供有关情况，本人、亲属、所在单位、居民委员会和村民委员会申报时还须提供事迹材料和有关证明材料 -/
def declarationMaterials (specifiedApplicant circumstances account evidence : Prop) : Prop :=
  circumstances ∧ (specifiedApplicant → account ∧ evidence)

theorem specifiedApplicantMustProvideBoth {specifiedApplicant circumstances account evidence : Prop}
    (h : declarationMaterials specifiedApplicant circumstances account evidence)
    (hs : specifiedApplicant) : account ∧ evidence :=
  h.2 hs

example : declarationMaterials False True False False := by
  simp [declarationMaterials]
example : declarationMaterials True True True True := by
  simp [declarationMaterials]
example : ¬ declarationMaterials True True True False := by
  simp [declarationMaterials]
```

</details>

> 第二十五条　奖励见义勇为人员应当公开进行，但被奖励人员要求保密或者依法需要保密的除外。

[第 25 条 · 奖励公开进行的义务及例外 · 查看 Lean 形式化](山西省见义勇为人员保护和奖励条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 奖励公开进行的义务及例外。奖励原则上应公开进行，但被奖励人员要求保密或依法需要保密时适用例外 -/
def publicRewardRequired (recipientRequestsSecrecy legalSecrecyRequired : Prop) : Prop :=
  ¬ recipientRequestsSecrecy ∧ ¬ legalSecrecyRequired

theorem confidentialityExceptionRemovesPublicityDuty {recipientRequestsSecrecy legalSecrecyRequired : Prop}
    (h : recipientRequestsSecrecy ∨ legalSecrecyRequired) :
    ¬ publicRewardRequired recipientRequestsSecrecy legalSecrecyRequired := by
  intro duty
  exact h.elim duty.1 duty.2

example : publicRewardRequired False False := by
  simp [publicRewardRequired]
example : ¬ publicRewardRequired True False := by
  simp [publicRewardRequired]
example : ¬ publicRewardRequired False True := by
  simp [publicRewardRequired]
```

</details>

### [山西省规章设定罚款限额规定](https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfe9e4b97431f)

索引公布日 2021-07-29，施行日 2021-07-29。

> 第二条　对违反行政管理秩序的行为，尚未制定法律、行政法规和地方性法规,山西省人民政府、设区的市人民政府制定规章需要设定罚款的，适用本规定。
> 对违反行政管理秩序的行为，法律、行政法规和地方性法规已经作出罚款规定，规章需要作具体规定的，应当在法律、行政法规和地方性法规规定的罚款幅度范围内作出规定。

[第 2 条 · 上位规范已规定罚款时地方政府规章细化罚款 · 查看 Lean 形式化](山西省规章设定罚款限额规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上位规范已规定罚款时地方政府规章细化罚款。地方政府规章作具体规定时，罚款幅度须处于上位规范规定的范围内。 -/
def fineRangeWithin (higherLow higherHigh ruleLow ruleHigh : Nat) : Prop :=
  higherLow ≤ ruleLow ∧ ruleLow ≤ ruleHigh ∧ ruleHigh ≤ higherHigh

theorem specificRangeWithinHigherRange {higherLow higherHigh ruleLow ruleHigh : Nat}
    (h : fineRangeWithin higherLow higherHigh ruleLow ruleHigh) :
    higherLow ≤ ruleHigh ∧ ruleLow ≤ higherHigh :=
  ⟨Nat.le_trans h.1 h.2.1, Nat.le_trans h.2.1 h.2.2⟩

example : fineRangeWithin 500 5000 1000 4000 := by unfold fineRangeWithin; decide
example : ¬ fineRangeWithin 500 5000 1000 5001 := by unfold fineRangeWithin; decide
```

</details>

> 第三条　规章对公民、法人和其他组织非经营活动中违反行政管理秩序的行为设定罚款，对公民不得超过二千元，对法人和其他组织不得超过一万元。
> 规章对公民、法人和其他组织经营活动中违反行政管理秩序的行为设定罚款，不得超过五万元，但是对涉及矿山企业安全生产、公共安全、生态环境保护、有限自然资源开发利用以及直接关系公民人身健康、生命财产安全方面违反行政管理秩序的行为，可以设定不得超过二十万元的罚款。

[第 3 条 · 地方政府规章对经营和非经营活动设定罚款的限额 · 查看 Lean 形式化](山西省规章设定罚款限额规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府规章对经营和非经营活动设定罚款的限额。非经营活动按主体区分二千元和一万元，经营活动通常五万元，对条文列举领域可至二十万元。 -/
def fineCap (business citizen listedField : Bool) : Nat :=
  if business then
    if listedField then 200000 else 50000
  else
    if citizen then 2000 else 10000

theorem listedFieldRaisesBusinessCap (citizen : Bool) :
    fineCap true citizen false < fineCap true citizen true := by cases citizen <;> decide

example : 200000 ≤ fineCap true false true := by decide
example : ¬ 2001 ≤ fineCap false true true := by decide
example : fineCap false false false = 10000 := by decide
```

</details>

> 第四条　对违反行政管理秩序的同一行为，设区的市人民政府制定的规章设定的罚款数额，不得超过省人民政府制定的规章设定的罚款数额。

[第 4 条 · 省政府与设区的市政府规章均就同一行为设定罚款 · 查看 Lean 形式化](山西省规章设定罚款限额规定.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省政府与设区的市政府规章均就同一行为设定罚款。设区的市政府规章所定数额不得超过省政府规章所定数额。 -/
def cityFineWithinProvince (provinceFine cityFine : Nat) : Prop :=
  cityFine ≤ provinceFine

theorem cityMaySetEqualAmount (provinceFine : Nat) :
    cityFineWithinProvince provinceFine provinceFine := Nat.le_refl _

example : cityFineWithinProvince 5000 5000 := by unfold cityFineWithinProvince; decide
example : ¬ cityFineWithinProvince 5000 5001 := by unfold cityFineWithinProvince; decide
```

</details>

### [山西省警务辅助人员条例](https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e)

索引公布日 2024-05-30，施行日 2024-05-30。

> 第十八条　辅警薪酬标准应当根据其职业特点、分类分级管理方式以及所从事工作，参照当地上年度在岗职工平均工资合理确定，并动态调整。

[第 18 条 · 辅警薪酬标准的确定和调整 · 查看 Lean 形式化](山西省警务辅助人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辅警薪酬标准的确定和调整。以布尔值记录职业特点、分类分级管理、所从事工作、上年当地在岗职工平均工资以及动态调整要求 -/
def meetsPayStandardRequirements
    (occupation categoryAndGrade assignedWork localPriorYearAverage dynamicAdjustment : Bool) :
    Bool :=
  occupation && categoryAndGrade && assignedWork && localPriorYearAverage && dynamicAdjustment

theorem missingWageReference_fails (occupation categoryAndGrade assignedWork dynamicAdjustment : Bool) :
    meetsPayStandardRequirements occupation categoryAndGrade assignedWork false dynamicAdjustment =
      false := by
  simp [meetsPayStandardRequirements]

example : meetsPayStandardRequirements true true true true true = true := by decide
example : meetsPayStandardRequirements true true true true false = false := by decide
```

</details>

> 第二十八条　辅警在履行职责过程中，遇有可能影响其公正履职的情形需要回避的，应当回避。当事人或者其法定代理人有权提出回避申请。
> 前款规定的回避，由辅警所在的公安机关决定。

[第 28 条 · 辅警履职回避义务和申请权 · 查看 Lean 形式化](山西省警务辅助人员条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 辅警履职回避义务和申请权。可能影响公正履职且需要回避时触发回避义务，当事人及其法定代理人均可申请，由辅警所在公安机关决定 -/
inductive RecusalApplicant where
  | party
  | legalRepresentative
  | other

def mayRequestRecusal : RecusalApplicant → Bool
  | .party | .legalRepresentative => true
  | .other => false

def mustRecuse (mayAffectImpartiality needsRecusal : Bool)
    (_application : Option RecusalApplicant) : Bool :=
  mayAffectImpartiality && needsRecusal

theorem recusalRequiredWithoutApplication :
    mustRecuse true true none = true := by decide

example : mayRequestRecusal .legalRepresentative = true := by decide
example : mayRequestRecusal .other = false := by decide
example : mustRecuse true false (some .party) = false := by decide
```

</details>

### [山西省计算机信息系统安全保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de)

索引公布日 2024-09-28，施行日 2024-09-28。

> 第二十六条　违反本条例第十六条规定的，由公安机关给予警告，并责令其限期改正。
> 违反本条例第十三条、第十八条规定，有关单位未报公安机关备案的，或者违反本条例第二十条规定，信息系统安全保护等级测评结果不符合等级保护要求而不进行整改的，由公安机关给予警告或者6个月以内停机整顿的处罚。

[第 26 条 · 第二款行政处罚事由 · 查看 Lean 形式化](山西省计算机信息系统安全保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款行政处罚事由。分别记录违反第十三条或第十八条的未备案情形，以及不符合等级保护要求且未整改的情形 -/
def secondParagraphGround (article13Or18Applies unfiled nonconformingAssessment
    uncorrected : Bool) : Bool :=
  (article13Or18Applies && unfiled) || (nonconformingAssessment && uncorrected)

theorem uncorrectedAssessmentTriggersSecondParagraph :
    secondParagraphGround false false true true = true := rfl

example : secondParagraphGround true true false false = true := rfl
example : secondParagraphGround false false true false = false := rfl
example : secondParagraphGround false true false false = false := rfl
```

</details>

> 第二十七条　公安机关及其工作人员在计算机信息系统安全保护工作中，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：
> （一）泄露计算机信息系统运营、使用单位或者个人的有关信息、资料或者数据文件的；
> （二）收到举报，未依据职责及时处理的；
> （三）收到备案材料，未按照国家规定或者未在规定的时限内处理的；
> （四）有徇私舞弊、滥用职权，不依法履行法定职责的其他情形的。

[第 27 条 · 第二项和第三项行政处分事由 · 查看 Lean 形式化](山西省计算机信息系统安全保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项和第三项行政处分事由。收到举报后未依法依责及时处理，或收到备案材料后处理不合规定或超出规定时限，分别构成处分事由 -/
def complaintOrFilingDisciplineGround (receivedComplaint complaintHandledAsRequiredOnTime
    receivedFiling filingHandledAsRequired filingHandledOnTime : Bool) : Bool :=
  (receivedComplaint && !complaintHandledAsRequiredOnTime) ||
    (receivedFiling && (!filingHandledAsRequired || !filingHandledOnTime))

theorem lateFilingHandlingTriggersDisciplineGround :
    complaintOrFilingDisciplineGround false true true true false = true := rfl

example : complaintOrFilingDisciplineGround true false false true true = true := rfl
example : complaintOrFilingDisciplineGround true true true false true = true := rfl
example : complaintOrFilingDisciplineGround true true true true true = false := rfl
example : complaintOrFilingDisciplineGround false false false false false = false := rfl
```

</details>

### [山西省计量监督管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11)

国家库快照版本 4028abcc612777930161281a1be45b11。

> 第二十四条　计量监督行政执法人员在进行计量监督检查时，应当有两名以上行政执法人员参加，并出示技术监督行政执法证件，使用规定的执法文书，按照规定的程序执法。

[第 24 条 · 计量监督检查程序 · 查看 Lean 形式化](山西省计量监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计量监督检查程序。计量监督检查须有两名以上行政执法人员参加、出示执法证件、使用规定文书并遵守规定程序 -/
def article24InspectionRequirements
    (officers : Nat) (credentialsShown prescribedForms procedureFollowed : Bool) : Bool :=
  decide (2 ≤ officers) && credentialsShown && prescribedForms && procedureFollowed

theorem oneInspectorIsInsufficient
    (credentialsShown prescribedForms procedureFollowed : Bool) :
    article24InspectionRequirements 1 credentialsShown prescribedForms procedureFollowed =
      false := by
  rfl

example : article24InspectionRequirements 2 true true true = true := by decide
example : article24InspectionRequirements 1 true true true = false := by decide
example : article24InspectionRequirements 2 false true true = false := by decide
```

</details>

> 第三十三条　违反本条例第九条规定，拖延检定期限的，应当按照送检单位要求，及时安排检定，并免收检定费;对送检单位造成损失的，承担相应民事责任。

[第 33 条 · 拖延检定期限的救济 · 查看 Lean 形式化](山西省计量监督管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拖延检定期限的救济。违反第九条拖延检定期限，按送检单位要求及时安排检定并免收检定费；造成送检单位损失的，承担相应民事责任 -/
def article33Consequences (unlawfulDelay requested lossCaused : Bool) : Bool × Bool × Bool :=
  (unlawfulDelay && requested, unlawfulDelay && requested, unlawfulDelay && lossCaused)

theorem verificationRemediesAndLossLiability (requested lossCaused : Bool) :
    article33Consequences true requested lossCaused = (requested, requested, lossCaused) := by
  rfl

example : article33Consequences true true false = (true, true, false) := by decide
example : article33Consequences true false true = (false, false, true) := by decide
example : article33Consequences false true true = (false, false, false) := by decide
```

</details>

### [山西省通信设施建设与保护条例](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d)

索引公布日 2025-06-04，施行日 2025-07-01。

> 第十五条　下列建设项目应当配套建设通信设施：
> （一）国家机关、事业单位、具有公共服务管理职能的组织、企业等的办公或者服务场所；
> （二）医院、学校、商场、公园、广场、旅游景区、文化体育场馆、应急避难场所等；
> （三）公路、铁路、桥梁、隧道、城市道路、城市轨道交通、机场、车站等；
> （四）住宅区、住宅建筑、商务楼宇等；
> （五）工业园区、农业园区等；
> （六）需要配套建设通信设施的其他建设项目。
> 前款所列建设项目用地范围内的通信管道以及建筑物内的通信管线和配线设施，应当纳入主体建设项目的设计文件，并随主体建设项目同步施工、同步验收，所需经费纳入建设项目概（预）算。
> 有关单位或者部门规划和建设公路、铁路、桥梁、隧道、城市道路、城市轨道交通等，应当事先通知省通信管理部门和电信业务经营者，协商预留通信管线等事宜。

[第 15 条 · 建设项目通信配套手续 · 查看 Lean 形式化](山西省通信设施建设与保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目通信配套手续。就第二款所列通信管道、管线和配线设施，设计文件、同步施工、同步验收及概算或预算均是独立要求 -/
def coordinatedProjectCompliance (listedProject coveredFacility inDesignFile
    simultaneousConstruction simultaneousAcceptance inEstimateOrBudget : Bool) : Bool :=
  !(listedProject && coveredFacility) ||
    (inDesignFile && simultaneousConstruction && simultaneousAcceptance && inEstimateOrBudget)

theorem acceptanceNeededForProjectCoordination (simultaneousAcceptance : Bool) :
    coordinatedProjectCompliance true true true true simultaneousAcceptance true =
      simultaneousAcceptance := by
  cases simultaneousAcceptance <;> decide

example : coordinatedProjectCompliance true true true true true true = true := by decide
example : coordinatedProjectCompliance true true true true true false = false := by decide
example : coordinatedProjectCompliance true true false true true true = false := by decide
```

</details>

> 第二十六条　供电企业应当以直供电方式为通信设施供电，因特殊原因采用转供电方式的，应当逐步改造为直供电方式。
> 采用转供电方式的，除规定的损耗费用外，转供电单位不得随电费加收其他费用。

[第 26 条 · 通信设施转供电收费 · 查看 Lean 形式化](山西省通信设施建设与保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通信设施转供电收费。就第二款，转供电单位随电费另收费用时，规定的损耗费用属于该款明确的例外 -/
inductive ElectricitySurcharge where
  | prescribedLoss | other

def forbiddenTransferSurcharge (transferSupply transferSupplier billedWithElectricity : Bool)
    (charge : ElectricitySurcharge) : Bool :=
  transferSupply && transferSupplier && billedWithElectricity &&
    (match charge with
    | .prescribedLoss => false
    | .other => true)

theorem otherTransferSurchargeForbidden :
    forbiddenTransferSurcharge true true true .other = true := by decide

example : forbiddenTransferSurcharge true true true .prescribedLoss = false := by decide
example : forbiddenTransferSurcharge true true false .other = false := by decide
example : forbiddenTransferSurcharge false false true .other = false := by decide
```

</details>

### [山西省道路运输条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8)

索引公布日 2023-07-29，施行日 2023-11-01。

> 第六条　县级以上人民政府交通运输主管部门（以下简称交通运输主管部门）负责本行政区域的道路运输管理工作。
> 县级以上人民政府发展改革、公安、财政、自然资源、生态环境、住房和城乡建设、文化和旅游、应急管理、市场监督管理、行政审批服务管理等部门，按照各自职责，做好道路运输管理的相关工作。

[第 6 条 · 道路运输管理职责分工 · 查看 Lean 形式化](山西省道路运输条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路运输管理职责分工。县级以上交通运输主管部门负责本行政区域管理，条文所列其他部门依各自职责参与 -/
inductive TransportManagementDepartment where
  | transportAuthority | otherListedDepartment | unlistedDepartment

inductive ManagementRole where
  | generalAdministration | relatedDuties | outsideRule
  deriving DecidableEq

def roadTransportManagementRole
    (department : TransportManagementDepartment)
    (countyLevelOrAbove withinJurisdiction : Bool) : ManagementRole :=
  if countyLevelOrAbove && withinJurisdiction then
    match department with
    | .transportAuthority => .generalAdministration
    | .otherListedDepartment => .relatedDuties
    | .unlistedDepartment => .outsideRule
  else .outsideRule

theorem countyLevelDepartmentsHaveDistinctRoles :
    roadTransportManagementRole .transportAuthority true true = .generalAdministration ∧
    roadTransportManagementRole .otherListedDepartment true true = .relatedDuties := by decide

example : roadTransportManagementRole .otherListedDepartment true true = .relatedDuties := by decide
example : roadTransportManagementRole .transportAuthority true false = .outsideRule := by decide
example : roadTransportManagementRole .transportAuthority false true = .outsideRule := by decide
```

</details>

> 第四十五条　设区的市、县（市、区）人民政府负责道路运输经营许可、备案的部门，应当将许可、备案的情况实时推送同级交通运输主管部门。

[第 45 条 · 道路运输经营许可和备案的通报 · 查看 Lean 形式化](山西省道路运输条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路运输经营许可和备案的通报。设区的市、县级人民政府相应职能部门应将有关许可、备案实时推送同级交通运输主管部门 -/
inductive ReportingLevel where
  | cityWithDistricts | countyLevel | other

inductive TransportRecord where
  | businessPermit | businessFiling | other

def eligibleReportingLevel : ReportingLevel → Bool
  | .cityWithDistricts | .countyLevel => true
  | .other => false

def coveredTransportRecord : TransportRecord → Bool
  | .businessPermit | .businessFiling => true
  | .other => false

def mustPushToPeerTransportAuthorityInRealTime (level : ReportingLevel)
    (responsibleDepartment : Bool) (record : TransportRecord) : Bool :=
  eligibleReportingLevel level && responsibleDepartment && coveredTransportRecord record

theorem cityDepartmentMustPushBothKindsOfRecord :
    mustPushToPeerTransportAuthorityInRealTime .cityWithDistricts true .businessPermit = true ∧
    mustPushToPeerTransportAuthorityInRealTime .cityWithDistricts true .businessFiling = true := by
  decide

example : mustPushToPeerTransportAuthorityInRealTime .countyLevel true .businessFiling = true := by decide
example : mustPushToPeerTransportAuthorityInRealTime .countyLevel false .businessFiling = false := by decide
example : mustPushToPeerTransportAuthorityInRealTime .other true .businessPermit = false := by decide
```

</details>

### [山西省邮政条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a)

索引公布日 2010-11-26。

> 第十三条　因城市建设需要征收、拆迁邮政营业场所或者邮件处理场所的，建设单位应当按照不少于原有面积在原址新建或者就近重建;不能在原址新建或者就近重建的，当地人民政府应当提供合理场所或者划拨土地重建，所需费用由征收、拆迁人承担。

[第 13 条 · 城市建设征收、拆迁邮政场所的重建 · 查看 Lean 形式化](山西省邮政条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建设征收、拆迁邮政场所的重建。因城市建设征收、拆迁邮政营业或邮件处理场所的，建设单位按不少于原面积在原址新建或就近重建。 -/
def postalDeveloperRebuild (atOriginalSite nearby : Bool) (oldArea newArea : Nat) : Bool :=
  (atOriginalSite || nearby) && decide (oldArea ≤ newArea)

theorem postalDeveloperRebuildRequiresLocationAndArea
    (atOriginalSite nearby : Bool) (oldArea newArea : Nat) :
    postalDeveloperRebuild atOriginalSite nearby oldArea newArea = true ↔
      (atOriginalSite = true ∨ nearby = true) ∧ oldArea ≤ newArea := by
  simp [postalDeveloperRebuild]

example : postalDeveloperRebuild false true 50 50 = true := by decide
example : postalDeveloperRebuild true false 50 49 = false := by decide
example : postalDeveloperRebuild false false 50 60 = false := by decide
```

</details>

> 第二十条　邮政企业从业人员为用户提供到户服务时，产权单位或者其委托的物业管理单位工作人员经用户同意，应当予以配合。

[第 20 条 · 邮政到户服务的配合 · 查看 Lean 形式化](山西省邮政条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 邮政到户服务的配合。邮政企业从业人员提供到户服务时，经用户同意，产权单位或者受产权单位委托的物业管理单位工作人员应予配合。 -/
def postalHomeServiceCooperation
    (homeServiceByPostalWorker userConsents ownerOrEntrustedPropertyManager : Bool) : Bool :=
  homeServiceByPostalWorker && (userConsents && ownerOrEntrustedPropertyManager)

theorem postalHomeServiceCooperationRequiresUserConsent
    (homeServiceByPostalWorker userConsents ownerOrEntrustedPropertyManager : Bool)
    (required : postalHomeServiceCooperation homeServiceByPostalWorker userConsents
      ownerOrEntrustedPropertyManager = true) : userConsents = true := by
  simp [postalHomeServiceCooperation] at required
  exact required.2.1

example : postalHomeServiceCooperation true true true = true := by decide
example : postalHomeServiceCooperation true false true = false := by decide
example : postalHomeServiceCooperation true true false = false := by decide
```

</details>

### [山西省防震减灾条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587)

索引公布日 2019-05-30，施行日 2019-05-30。

> 第五条　县级以上人民政府应将防震减灾工作纳入国民经济和社会发展计划，将防震减灾经费列入年度财政预算，并根据防震减灾的需要增加经费投入。

[第 5 条 · 县级以上政府的计划、预算及经费投入 · 查看 Lean 形式化](山西省防震减灾条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上政府的计划、预算及经费投入。政府应将工作和经费分别纳入发展计划和年度预算，并根据需要增加投入。 -/
def art5PlanningAndFundingMet (inPlan inBudget increaseNeeded fundingIncreased : Bool) : Bool :=
  inPlan && inBudget && (!increaseNeeded || fundingIncreased)

theorem art5_required_increase_cannot_be_omitted (inPlan inBudget : Bool) :
    art5PlanningAndFundingMet inPlan inBudget true false = false := by
  cases inPlan <;> cases inBudget <;> decide

example : art5PlanningAndFundingMet true true false false = true := by decide
example : art5PlanningAndFundingMet true true true false = false := by decide
```

</details>

> 第二十二条　抗震设防要求应纳入建设工程管理程序。
> 建设工程项目的可行性研究报告和初步设计报告应有经审定的抗震设防要求方面的内容。应进行场地地震安全性评价的建设工程，其建设项目的可行性研究报告和初步设计报告应附有地震安全性评价报告。
> 不符合前款规定的建设工程项目，审批部门不予批准。
> 建设工程的可行性研究论证、初步设计审查、竣工验收，应有县级以上地震工作主管部门的人员参加。

[第 22 条 · 建设工程审批的报告条件 · 查看 Lean 形式化](山西省防震减灾条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程审批的报告条件。可行性研究和初步设计报告均须包含经审定的抗震设防要求。应进行场地地震安全性评价时，两份报告均须附评价报告。 -/
def art22ReportsMeetRequirements
    (feasibilityReviewed designReviewed evaluationRequired feasibilityAttached designAttached : Bool) :
    Bool :=
  feasibilityReviewed && designReviewed &&
    (!evaluationRequired || (feasibilityAttached && designAttached))

theorem art22_required_evaluation_needs_both_attachments
    (feasibilityReviewed designReviewed feasibilityAttached designAttached : Bool)
    (h : art22ReportsMeetRequirements feasibilityReviewed designReviewed true
      feasibilityAttached designAttached = true) :
    feasibilityAttached = true ∧ designAttached = true := by
  simp [art22ReportsMeetRequirements] at h
  exact h.2

example : art22ReportsMeetRequirements true true false false false = true := by decide
example : art22ReportsMeetRequirements true true true true false = false := by decide
```

</details>

### [山西省非物质文化遗产条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771)

索引公布日 2026-04-14，施行日 2026-06-01。

> 第十六条　代表性项目保护单位、代表性传承人、代表性传承团体（群体）依法行使相应的权利，承担相应的保护义务。

[第 16 条 · 代表性主体的权利和保护义务 · 查看 Lean 形式化](山西省非物质文化遗产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表性主体的权利和保护义务。代表性项目保护单位、代表性传承人及代表性传承团体依法行使相应权利并承担相应保护义务 -/
inductive HeritageActor where
  | projectProtectionUnit | representativeInheritor | representativeGroup | other

def representativeRightsAndDuties (actor : HeritageActor)
    (lawfulExercise fulfillsProtectionDuties : Bool) : Bool :=
  match actor with
  | .other => true
  | _ => lawfulExercise && fulfillsProtectionDuties

theorem representativeRights_requireProtectionDuties (actor : HeritageActor)
    (covered : actor ≠ .other) :
    representativeRightsAndDuties actor true false = false := by
  cases actor <;> simp_all [representativeRightsAndDuties]

example : representativeRightsAndDuties .representativeGroup true true = true := by decide
example : representativeRightsAndDuties .projectProtectionUnit true false = false := by decide
```

</details>

> 第二十条　县级以上人民政府对传统文化历史积淀深厚、非物质文化遗产代表性项目集中、特色鲜明、形式和内涵保持完整的特定区域，在尊重当地居民意愿的前提下，实行区域性整体保护。

[第 20 条 · 区域性整体保护条件 · 查看 Lean 形式化](山西省非物质文化遗产条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域性整体保护条件。由县级以上人民政府对满足四项文化特征的特定区域，在尊重当地居民意愿的前提下实行区域性整体保护 -/
def regionalProtectionDuty (countyOrAbove historic concentrated distinctive intact
    respectsResidents : Bool) : Bool :=
  countyOrAbove && historic && concentrated && distinctive && intact && respectsResidents

theorem regionalProtection_respectsResidents (countyOrAbove historic concentrated distinctive
    intact : Bool) :
    regionalProtectionDuty countyOrAbove historic concentrated distinctive intact false = false := by
  simp [regionalProtectionDuty, Bool.and_false]

example : regionalProtectionDuty true true true true true true = true := by decide
example : regionalProtectionDuty true true true true true false = false := by decide
```

</details>

### [山西省预算审查监督条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab)

索引公布日 2021-09-29，施行日 2022-01-01。

> 第十四条　开展初步审查阶段，县级以上人民代表大会其他专门委员会和常务委员会其他工作机构可以围绕本地区方针政策和决策部署，对相关领域部门预算初步方案、转移支付资金和政策开展专项审查或者研究，提出专项审查意见或者专项研究意见，送有关专门委员会和常务委员会有关工作机构研究处理，必要时作为初步审查意见的附件印发本级人民代表大会会议。
> 专项审查意见或者专项研究意见中增加相关支出预算的建议，应当与减少其他支出预算的建议同时提出，以保持预算的平衡性、完整性和统一性。

[第 14 条 · 初步审查阶段的专项审查或研究意见 · 查看 Lean 形式化](山西省预算审查监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 初步审查阶段的专项审查或研究意见。意见建议增加相关支出预算的，应同时提出减少其他支出预算的建议 -/
def jointProposalConforms (proposesIncrease proposesOtherReductionAtSameTime : Bool) : Bool :=
  !proposesIncrease || proposesOtherReductionAtSameTime

theorem increaseAloneDoesNotMeetJointProposalRule
    (proposesIncrease proposesOtherReductionAtSameTime : Bool)
    (conforms : jointProposalConforms proposesIncrease proposesOtherReductionAtSameTime = true)
    (increase : proposesIncrease = true) :
    proposesOtherReductionAtSameTime = true := by
  simpa [jointProposalConforms, increase] using conforms

example : jointProposalConforms true true = true := by decide
example : jointProposalConforms true false = false := by decide
example : jointProposalConforms false false = true := by decide
```

</details>

> 第三十六条　县级以上人民政府财政部门提交的决算草案应当与预算相对应，按预算数、调整预算数、决算数分别列出，变化较大的应当作出说明，并提供下列材料：
> 1.  决算草案的报告；
> 2.  部门决算草案；
> 3.  政府重大投资项目预算执行情况表；
> 4.  财政转移支付预算执行情况表；
> 5.  政府债务规模、变动、结构、余额情况表；
> 6.  关于决算的其他材料。
> 一般公共预算支出应当按其功能分类编列到项，按其经济性质分类编列到款；本级政府性基金预算、国有资本经营预算、社会保险基金预算支出，应当按其功能分类编列到项。

[第 36 条 · 县级以上人民政府财政部门提交的决算草案列示及说明 · 查看 Lean 形式化](山西省预算审查监督条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府财政部门提交的决算草案列示及说明。决算草案对应预算并分别列出预算数、调整预算数和决算数，变化较大时须说明 -/
structure FinalAccountsPresentation where
  correspondsToBudget : Bool
  listsBudgetFigures : Bool
  listsAdjustedBudgetFigures : Bool
  listsFinalAccountsFigures : Bool
  substantialVariation : Bool
  providesExplanation : Bool

def finalAccountsPresentationConforms (draft : FinalAccountsPresentation) : Bool :=
  draft.correspondsToBudget && draft.listsBudgetFigures && draft.listsAdjustedBudgetFigures &&
    draft.listsFinalAccountsFigures && (!draft.substantialVariation || draft.providesExplanation)

theorem substantialVariationRequiresExplanation (draft : FinalAccountsPresentation)
    (variation : draft.substantialVariation = true)
    (conforms : finalAccountsPresentationConforms draft = true) :
    draft.providesExplanation = true := by
  simp [finalAccountsPresentationConforms, variation, Bool.and_eq_true] at conforms
  exact conforms.2

example : finalAccountsPresentationConforms ⟨true, true, true, true, true, true⟩ = true := by decide
example : finalAccountsPresentationConforms ⟨true, true, true, true, true, false⟩ = false := by decide
example : finalAccountsPresentationConforms ⟨true, true, true, true, false, false⟩ = true := by decide
```

</details>

### [山西省预防和制止餐饮浪费规定](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1)

索引公布日 2021-01-15，施行日 2021-03-01。

> 第七条　机关、群团组织、国有企业事业单位应当在公务接待、会议、培训等公务活动中执行公务用餐规定，按照健康、节约的要求合理安排饭菜数量。推行自助餐、份餐等标准化用餐。

[第 7 条 · 公务活动用餐安排 · 查看 Lean 形式化](山西省预防和制止餐饮浪费规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公务活动用餐安排。机关、群团组织及国有企业事业单位应执行公务用餐规定，并按健康和节约要求合理安排饭菜数量 -/
def officialMealCompliance (followsMealRules healthyQuantity economicalQuantity : Bool) : Bool :=
  followsMealRules && healthyQuantity && economicalQuantity

theorem officialMealRequiresBothQuantityStandards (healthyQuantity economicalQuantity : Bool) :
    officialMealCompliance true healthyQuantity economicalQuantity = true ↔
      healthyQuantity = true ∧ economicalQuantity = true := by
  cases healthyQuantity <;> cases economicalQuantity <;> decide

example : officialMealCompliance true true true = true := by decide
example : officialMealCompliance true true false = false := by decide
```

</details>

> 第十二条　职工食堂、教育机构食堂和餐饮服务经营者，应当在醒目位置设置节约用餐、适量取餐等方面的宣传标识。

[第 12 条 · 节约用餐宣传标识 · 查看 Lean 形式化](山西省预防和制止餐饮浪费规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节约用餐宣传标识。职工食堂、教育机构食堂和餐饮服务经营者应当在醒目位置设置宣传节约用餐、适量取餐等内容的标识 -/
def mealSignCompliance (conspicuous conservesFood encouragesModeratePortions : Bool) : Bool :=
  conspicuous && conservesFood && encouragesModeratePortions

theorem inconspicuousSignFailsRequirement :
    mealSignCompliance false true true = false := by decide

example : mealSignCompliance true true true = true := by decide
example : mealSignCompliance true false true = false := by decide
```

</details>

### [山西省预防未成年人犯罪条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0)

索引公布日 2026-07-30，施行日 2026-10-01。

> 第二十九条　对有严重不良行为的未成年人，公安机关采取矫治教育措施的，应当出具书面决定，告知未成年人及其监护人措施内容、期限、理由以及申诉途径。

[第 29 条 · 公安机关对有严重不良行为的未成年人采取矫治教育措施 · 查看 Lean 形式化](山西省预防未成年人犯罪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关对有严重不良行为的未成年人采取矫治教育措施。须出具书面决定，并向未成年人及其监护人告知措施内容、期限、理由及申诉途径 -/
def decisionAndNoticeComplete
    (written minor guardian content duration reasons appeal : Bool) : Bool :=
  written && minor && guardian && content && duration && reasons && appeal

theorem noticeFailsWithoutGuardian (w m c d r a : Bool) :
    decisionAndNoticeComplete w m false c d r a = false := by
  simp [decisionAndNoticeComplete]

example : decisionAndNoticeComplete true true true true true true true = true := by decide
example : decisionAndNoticeComplete true true false true true true true = false := by decide
```

</details>

> 第四十五条　公安机关、人民检察院、人民法院在办理涉及未成年人案件过程中，发现行业主管部门、乡镇人民政府、街道办事处、学校不依法履行或者怠于履行职责，致使未成年人合法权益受到损害或者存在损害危险的，应当及时提出书面建议，被建议单位应当作出相应处理并在一个月内书面回复。

[第 45 条 · 公安机关、人民检察院或人民法院办理涉及未成年人案件时发现有关单位失职 · 查看 Lean 形式化](山西省预防未成年人犯罪条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关、人民检察院或人民法院办理涉及未成年人案件时发现有关单位失职。失职造成合法权益受损或存在损害危险时须及时提出书面建议，被建议单位须相应处理且在一个月内书面回复 -/
def recommendationRequired
    (handlingCase neglectOrUnlawfulFailure resultingHarm resultingRisk : Bool) : Bool :=
  handlingCase && neglectOrUnlawfulFailure && (resultingHarm || resultingRisk)

def recommendationResponseComplete (handled written withinOneMonth : Bool) : Bool :=
  handled && written && withinOneMonth

theorem riskTriggersRecommendation :
    recommendationRequired true true false true = true := by decide

example : recommendationRequired true true true false = true := by decide
example : recommendationRequired true true false false = false := by decide
example : recommendationResponseComplete true true true = true := by decide
example : recommendationResponseComplete true true false = false := by decide
```

</details>

### [山西省预防职务犯罪工作条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688)

索引公布日 2008-07-31。

> 第九条　对在预防职务犯罪工作中做出突出贡献的单位和个人应当予以表彰。

[第 9 条 · 预防职务犯罪工作的表彰条件 · 查看 Lean 形式化](山西省预防职务犯罪工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预防职务犯罪工作的表彰条件。突出贡献和单位或个人身份共同构成本条表彰条件 -/
inductive CommendationRecipient where
  | unit | individual | other

def workContributionCommendation (recipient : CommendationRecipient)
    (outstandingContributionToPrevention : Bool) : Bool :=
  outstandingContributionToPrevention && match recipient with
  | .unit | .individual => true
  | .other => false

theorem individualWithoutOutstandingContributionNotCovered :
    workContributionCommendation .individual false = false := rfl

example : workContributionCommendation .unit true = true := rfl
example : workContributionCommendation .individual true = true := rfl
example : workContributionCommendation .other true = false := rfl
```

</details>

> 第十六条　国家机关应当采取下列措施预防职务犯罪:
> （一）建立健全市场准入退出制度，促进信用体系建设;
> （二）公开办事程序，公开投诉渠道，公开工作纪律;
> （三）推进电子政务建设，建立健全网上审批、网上招标、网上招生等技术系统;
> （四）完善行政执法责任制和执法过错责任追究制;
> （五）其他预防职务犯罪措施。

[第 16 条 · 第二项规定的国家机关公开义务 · 查看 Lean 形式化](山西省预防职务犯罪工作条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项规定的国家机关公开义务。公开办事程序、投诉渠道和工作纪律三项要求须分别满足 -/
def preventionDisclosures
    (proceduresPublished complaintChannelsPublished workDisciplinePublished : Bool) : Bool :=
  proceduresPublished && complaintChannelsPublished && workDisciplinePublished

theorem missingComplaintChannelsFailsDisclosure (proceduresPublished workDisciplinePublished : Bool) :
    preventionDisclosures proceduresPublished false workDisciplinePublished = false := by
  simp [preventionDisclosures]

example : preventionDisclosures true true true = true := rfl
example : preventionDisclosures true false true = false := rfl
example : preventionDisclosures false true true = false := rfl
```

</details>

### [山西省风景名胜区条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07)

索引公布日 2006-11-30。

> 第十七条　国家级风景名胜区规划的编制，应当选择具有风景名胜区规划编制甲级资质的单位承担;省级风景名胜区规划的编制，应当选择具有风景名胜区规划编制乙级以上资质的单位承担。
> 风景名胜区规划的编制单位，应当依法通过招标等公平竞争的方式确定。

[第 17 条 · 规划编制单位资质与确定方式 · 查看 Lean 形式化](山西省风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划编制单位资质与确定方式。国家级要求甲级，省级要求乙级以上，并须依法公平竞争 -/
inductive PlanningGrade where
  | gradeA | gradeB | belowGradeB

def planningUnitRequirements (national fairSelection : Bool) (grade : PlanningGrade) : Bool :=
  fairSelection && (match grade with
    | .gradeA => true
    | .gradeB => !national
    | .belowGradeB => false)

theorem grade_b_qualifies_for_provincial_plan :
    planningUnitRequirements false true .gradeB = true := by decide

example : planningUnitRequirements true true .gradeA = true := by decide
example : planningUnitRequirements true true .gradeB = false := by decide
example : planningUnitRequirements false false .gradeA = false := by decide
```

</details>

> 第五十条　本条例第四十五条、第四十六条规定的违法行为，有关部门依照法律、法规的规定已经处罚的，风景名胜区管理机构不再处罚。

[第 50 条 · 管理机构不再处罚的范围 · 查看 Lean 形式化](山西省风景名胜区条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理机构不再处罚的范围。第四十五条或第四十六条所列行为已由有关部门依法处罚时，管理机构不再处罚 -/
def barsRepeatPenalty (violationArticle : Nat) (priorLawfulPenalty : Bool) : Bool :=
  (violationArticle == 45 || violationArticle == 46) && priorLawfulPenalty

theorem covered_prior_penalty_bars_repeat (violationArticle : Nat)
    (h : violationArticle = 45 ∨ violationArticle = 46) :
    barsRepeatPenalty violationArticle true = true := by
  rcases h with h | h
  · subst violationArticle
    decide
  · subst violationArticle
    decide

example : barsRepeatPenalty 46 true = true := by decide
example : barsRepeatPenalty 45 false = false := by decide
example : barsRepeatPenalty 48 true = false := by decide
```

</details>

### [山西省食品小作坊小经营店小摊点管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468)

索引公布日 2021-07-29，施行日 2021-07-29。

> 第九条　任何组织和个人有权投诉、举报食品小作坊、小经营店和小摊点违反食品安全法律、法规的行为，依法向有关部门了解食品安全信息，提出监督管理和便民服务的意见和建议。
> 县级以上人民政府市场监督管理部门和其他有关部门应当公布举报电话、电子邮箱，接受咨询、投诉、举报，及时核实、处理、答复，对举报人的信息予以保密。

[第 9 条 · 县级以上相关部门的举报渠道公开义务 · 查看 Lean 形式化](山西省食品小作坊小经营店小摊点管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上相关部门的举报渠道公开义务。县级以上市场监督管理部门和其他有关部门均须公布举报电话及电子邮箱 -/
def reportingChannelsComply (countyLevelOrAbove relevantAgency phonePublished
    emailPublished : Bool) : Bool :=
  !(countyLevelOrAbove && relevantAgency) || (phonePublished && emailPublished)

theorem responsible_agency_must_publish_both_channels (phone email : Bool) :
    reportingChannelsComply true true phone email = (phone && email) := rfl

example : reportingChannelsComply true true true true = true := by decide
example : reportingChannelsComply true true true false = false := by decide
```

</details>

> 第十五条　取得食品小作坊许可证、食品小经营店备案证的食品生产经营者，可以通过第三方平台或者自建网站经营食品，并遵守网络食品经营的相关规定。

[第 15 条 · 持证食品小作坊通过第三方平台或自建网站经营 · 查看 Lean 形式化](山西省食品小作坊小经营店小摊点管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 持证食品小作坊通过第三方平台或自建网站经营。取得食品小作坊许可证的经营者可以使用规定的两类渠道经营食品，仍应遵守网络食品经营相关规定 -/
def workshopOnlineConditions (licensed thirdPartyPlatform ownWebsite
    followsOnlineRules : Bool) : Bool :=
  licensed && (thirdPartyPlatform || ownWebsite) && followsOnlineRules

theorem licensed_workshop_online_channels (thirdParty ownSite followsRules : Bool) :
    workshopOnlineConditions true thirdParty ownSite followsRules = true ↔
      (thirdParty = true ∨ ownSite = true) ∧ followsRules = true := by
  simp [workshopOnlineConditions]

example : workshopOnlineConditions true false true true = true := by decide
example : workshopOnlineConditions true true false false = false := by decide
```

</details>

### [山西省高速公路管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311)

索引公布日 2024-11-22，施行日 2025-01-01。

> 第十条　省人民政府交通运输主管部门应当制定高速公路养护工程预算定额并动态调整。
> 高速公路经营者应当按照前款规定的定额保障所需养护资金，编制年度养护实施计划，并向省人民政府交通运输主管部门报告。

[第 10 条 · 省级养护预算定额及高速公路经营者年度养护工作 · 查看 Lean 形式化](山西省高速公路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省级养护预算定额及高速公路经营者年度养护工作。经营者按定额保障养护资金，编制年度实施计划并向省交通运输主管部门报告。 -/
def annualMaintenanceComplete (fundedByQuota annualPlan reportToProvincialTransport : Bool) : Bool :=
  fundedByQuota && annualPlan && reportToProvincialTransport

theorem annualMaintenanceRequiresFundingPlanAndReport
    (funded planned reported : Bool) :
    annualMaintenanceComplete funded planned reported = true ↔
      funded = true ∧ planned = true ∧ reported = true := by
  cases funded <;> cases planned <;> cases reported <;> decide

example : annualMaintenanceComplete true true true = true := by decide
example : annualMaintenanceComplete true true false = false := by decide
```

</details>

> 第十六条　除高速公路及其附属设施外，上跨高速公路的桥梁、下穿高速公路的道路以及连接线，应当在建成验收合格后移交当地交通运输主管部门或者其他产权单位管理和养护。

[第 16 条 · 上跨桥梁、下穿道路及连接线的移交条件 · 查看 Lean 形式化](山西省高速公路管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上跨桥梁、下穿道路及连接线的移交条件。高速公路及其附属设施属于除外情形，适用设施建成且验收合格后移交。 -/
inductive CrossingFacility where
  | overheadBridge
  | underpassingRoad
  | connector
  | other
  deriving DecidableEq

def handoverRequired (facility : CrossingFacility)
    (expresswayOrAccessory completed accepted : Bool) : Bool :=
  match facility with
  | .overheadBridge | .underpassingRoad | .connector =>
    !expresswayOrAccessory && completed && accepted
  | .other => false

theorem handoverRequiresCompletionAndAcceptance
    (facility : CrossingFacility) (excluded completed accepted : Bool)
    (required : handoverRequired facility excluded completed accepted = true) :
    excluded = false ∧ completed = true ∧ accepted = true := by
  cases facility <;> cases excluded <;> cases completed <;> cases accepted <;>
    simp_all [handoverRequired]

example : handoverRequired .overheadBridge false true true = true := by decide
example : handoverRequired .underpassingRoad false true false = false := by decide
example : handoverRequired .connector true true true = false := by decide
```

</details>

### [山西省黄河流域生态保护和高质量发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b)

索引公布日 2024-07-26，施行日 2024-10-01。

> 第十六条　省人民政府、设区的市人民政府应当根据生态环境结构、功能、质量等区域特征，通过环境评价，在大气、水、土壤、生态、声等各生态环境要素管理分区的基础上，确定生态环境优先保护单元。
> 省人民政府、设区的市人民政府在生态环境质量改善压力大、资源能源消耗强度高、污染物排放集中、生态破坏严重、环境风险高的区域，通过科学识别，确定生态环境重点管控单元。
> 生态环境优先保护单元和生态环境重点管控单元以外的其他区域，实施一般管控，保持生态环境质量基本稳定。

[第 16 条 · 生态环境分区 · 查看 Lean 形式化](山西省黄河流域生态保护和高质量发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境分区。两类单元之外的区域实施一般管控 -/
def generalControlArea (priorityUnit keyUnit : Bool) : Bool :=
  !priorityUnit && !keyUnit

theorem keyUnitNotGeneral (priorityUnit : Bool) :
    generalControlArea priorityUnit true = false := by
  cases priorityUnit <;> rfl

example : generalControlArea false false = true := rfl
example : generalControlArea true false = false := rfl
```

</details>

> 第三十三条　省人民政府水行政主管部门会同有关部门，依照国务院水行政主管部门划定的黄河流域地下水超采区范围，编制地下水超采综合治理方案，经省人民政府批准后，依法报送备案。

[第 33 条 · 地下水超采综合治理方案的报备程序 · 查看 Lean 形式化](山西省黄河流域生态保护和高质量发展条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下水超采综合治理方案的报备程序。由省水行政主管部门会同有关部门，依照国务院水行政主管部门划定的范围编制方案，经省政府批准后报备案 -/
def overdraftPlanFilingConditions
    (jointlyPrepared followsNationalBoundary provincialApproval : Bool) : Bool :=
  provincialApproval && jointlyPrepared && followsNationalBoundary

theorem approvalRequiredForFiling
    (jointlyPrepared followsNationalBoundary : Bool) :
    overdraftPlanFilingConditions jointlyPrepared followsNationalBoundary false = false := rfl

example : overdraftPlanFilingConditions true true true = true := rfl
example : overdraftPlanFilingConditions true true false = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [山西省一枚印章管审批条例](原文/山西省一枚印章管审批条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 义务](行为规范002.lean#L87) · [第 5 条 · 层级职责核对](条文补录4701.lean#L13) · [6](山西省一枚印章管审批条例.lean#L11) · [第 7 条 · 义务](行为规范002.lean#L91) · [第 8 条 · 阶段义务](条文补录501.lean#L15) · [第 9 条 · 公示公开要求](条文补录2401.lean#L11) · [第 10 条 · 义务](行为规范002.lean#L95) · [第 11 条 · 制定文件](条文补录1601.lean#L12) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 13 条 · 层级履行核对](条文补录4701.lean#L28) · [14](山西省一枚印章管审批条例.lean#L33) · [第 15 条 · 义务](行为规范002.lean#L99) · [第 16 条 · 鼓励事项](条文补录1501.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L15) · [第 18 条 · 指定经费与列支范围之本级或同级预算列入核对](条文补录23401.lean#L11) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 21 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 23 条 · 并列义务](条文补录401.lean#L41) · [第 24 条 · 义务](行为规范002.lean#L103) · [第 25 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 26 条 · 义务](行为规范002.lean#L107) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 28 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 29 条 · 何时开始施行](条文补录001.lean#L14) |
| [山西省万家寨引黄工程保护条例](原文/山西省万家寨引黄工程保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L7) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 4 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 5 条 · 办理行为及其法定或书面要求](条文补录36401.lean#L10) · [第 6 条 · 引黄工程保护范围的界定](条文补录40201.lean#L7) · [第 7 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L24) · [第 8 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 9 条 · 义务](行为规范002.lean#L114) · [10](山西省万家寨引黄工程保护条例.lean#L11) · [第 11 条 · 逐项禁令核对](条文补录4301.lean#L12) · [12](山西省万家寨引黄工程保护条例.lean#L26) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 14 条 · 义务](行为规范002.lean#L118) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 16 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 19 条 · 罚款区间](条文补录001.lean#L27) · [第 20 条 · 罚款区间](条文补录001.lean#L40) · [第 21 条 · 罚款区间](数值规则.lean#L11) · [第 22 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 23 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 24 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 25 条 · 何时开始施行](条文补录14202.lean#L14) |
| [山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例](原文/山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d26446067b) | 13 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例.lean#L11) · [第 3 条 · 义务](行为规范002.lean#L125) · [4](山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例.lean#L33) · [第 5 条 · 分项义务](条文补录301.lean#L31) · [第 6 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L41) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 8 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 9 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 12 条 · 组织实施主体](条文补录2201.lean#L12) · [第 13 条 · 何时开始施行](条文补录001.lean#L53) |
| [山西省专利实施和保护条例](原文/山西省专利实施和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 义务](行为规范002.lean#L132) · [第 3 条 · 层级职责核对](条文补录4701.lean#L43) · [第 4 条 · 义务](行为规范002.lean#L136) · [第 5 条 · 义务](行为规范002.lean#L140) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 11 条 · 鼓励事项](条文补录1501.lean#L26) · [第 12 条 · 支持事项](条文补录1501.lean#L40) · [第 13 条 · 分句条件义务](条文补录601.lean#L40) · [第 14 条 · 比例下限](条文补录101.lean#L13) · [第 15 条 · 义务](行为规范002.lean#L144) · [第 16 条 · 条件义务](条文补录401.lean#L54) · [第 17 条 · 任一情形](条文补录001.lean#L66) · [第 18 条 · 并列三项任务](条文补录1101.lean#L26) · [19](山西省专利实施和保护条例.lean#L11) · [第 20 条 · 组织开展活动](条文补录1701.lean#L12) · [第 21 条 · 义务](行为规范002.lean#L148) · [第 22 条 · 义务](行为规范002.lean#L152) · [第 23 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L12) · [第 24 条 · 义务](行为规范002.lean#L156) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 27 条 · 直接负责事项](条文补录801.lean#L11) · [28](山西省专利实施和保护条例.lean#L27) · [第 29 条 · 全部条件](条文补录001.lean#L88) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 32 条 · 罚款区间](数值规则.lean#L24) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 35 条 · 何时开始施行](条文补录14202.lean#L28) |
| [山西省中医药条例](原文/山西省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732) | 49 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L54) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L16) · [第 7 条 · 义务](行为规范001.lean#L20) · [第 8 条 · 义务](行为规范001.lean#L24) · [9](山西省中医药条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L28) · [第 11 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L11) · [第 12 条 · 鼓励事项](条文补录1501.lean#L54) · [第 13 条 · 鼓励事项](条文补录1501.lean#L68) · [第 14 条 · 支持事项](条文补录1501.lean#L82) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 16 条 · 义务](行为规范001.lean#L32) · [第 17 条 · 义务](行为规范001.lean#L36) · [第 18 条 · 义务](行为规范001.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L44) · [第 20 条 · 并列两项任务](条文补录1101.lean#L39) · [第 21 条 · 县级以上职责](条文补录701.lean#L14) · [第 22 条 · 义务](行为规范001.lean#L48) · [第 23 条 · 支持事项](条文补录1501.lean#L96) · [第 24 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 25 条 · 义务](行为规范001.lean#L52) · [第 26 条 · 义务](行为规范001.lean#L56) · [第 27 条 · 义务](行为规范001.lean#L60) · [第 28 条 · 义务](行为规范001.lean#L64) · [第 29 条 · 义务](行为规范001.lean#L68) · [第 30 条 · 义务](行为规范001.lean#L72) · [第 31 条 · 义务](行为规范001.lean#L76) · [32](山西省中医药条例.lean#L36) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 34 条 · 义务](行为规范001.lean#L80) · [第 35 条 · 义务](行为规范001.lean#L84) · [第 36 条 · 义务](行为规范001.lean#L88) · [第 37 条 · 义务](行为规范001.lean#L92) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 39 条 · 义务](行为规范001.lean#L96) · [第 40 条 · 义务](行为规范001.lean#L100) · [第 41 条 · 义务](行为规范001.lean#L104) · [第 42 条 · 义务](行为规范001.lean#L108) · [第 43 条 · 义务](行为规范001.lean#L112) · [第 44 条 · 义务](行为规范001.lean#L116) · [第 45 条 · 义务](行为规范001.lean#L120) · [第 46 条 · 义务](行为规范001.lean#L124) · [第 47 条 · 义务](行为规范001.lean#L128) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 49 条 · 何时开始施行](条文补录14401.lean#L14) |
| [山西省乡村振兴促进条例](原文/山西省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf068de39c1) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 各级职责](条文补录701.lean#L27) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 层级职责核对](条文补录4701.lean#L58) · [第 5 条 · 义务](行为规范001.lean#L135) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L139) · [第 8 条 · 义务](行为规范001.lean#L143) · [第 9 条 · 义务](行为规范001.lean#L147) · [第 10 条 · 义务](行为规范001.lean#L151) · [第 11 条 · 义务](行为规范001.lean#L155) · [第 12 条 · 义务](行为规范001.lean#L159) · [第 13 条 · 义务](行为规范001.lean#L163) · [第 14 条 · 义务](行为规范001.lean#L167) · [第 15 条 · 义务](行为规范001.lean#L171) · [第 16 条 · 义务](行为规范001.lean#L175) · [第 17 条 · 义务](行为规范001.lean#L179) · [第 18 条 · 义务](行为规范001.lean#L183) · [第 19 条 · 义务](行为规范001.lean#L187) · [第 20 条 · 主体许可行为](条文补录901.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L191) · [第 22 条 · 并列两项任务](条文补录1101.lean#L52) · [第 23 条 · 义务](行为规范001.lean#L195) · [第 24 条 · 义务](行为规范001.lean#L199) · [第 25 条 · 组织开展活动](条文补录1701.lean#L25) · [第 26 条 · 义务](行为规范001.lean#L203) · [第 27 条 · 义务](行为规范001.lean#L207) · [第 28 条 · 义务](行为规范001.lean#L211) · [第 29 条 · 义务](行为规范001.lean#L215) · [第 30 条 · 义务](行为规范001.lean#L219) · [31](山西省乡村振兴促进条例.lean#L11) · [第 32 条 · 支持事项](条文补录1501.lean#L110) · [第 33 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 34 条 · 义务](行为规范001.lean#L223) · [第 35 条 · 义务](行为规范001.lean#L227) · [第 36 条 · 义务](行为规范001.lean#L231) · [第 37 条 · 义务](行为规范001.lean#L235) · [第 38 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 39 条 · 义务](行为规范001.lean#L239) · [第 40 条 · 推动职责核对](条文补录2801.lean#L13) · [第 41 条 · 义务](行为规范001.lean#L243) · [第 42 条 · 义务](行为规范001.lean#L247) · [第 43 条 · 义务](行为规范001.lean#L251) · [第 44 条 · 义务](行为规范001.lean#L255) · [第 45 条 · 义务](行为规范001.lean#L259) · [第 46 条 · 义务](行为规范001.lean#L263) · [第 47 条 · 义务](行为规范001.lean#L267) · [48](山西省乡村振兴促进条例.lean#L28) · [第 49 条 · 何时开始施行](条文补录14202.lean#L42) |
| [山西省乡镇人民代表大会工作条例](原文/山西省乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff) | 54 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 3 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 5 条 · 每届会议任期起止核对](条文补录4601.lean#L10) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 7 条 · 清单职权适用](条文补录2001.lean#L13) · [第 8 条 · 可选决策程序](条文补录3101.lean#L40) · [第 9 条 · 数量下限](条文补录101.lean#L31) · [第 10 条 · 比例下限](条文补录101.lean#L43) · [第 11 条 · 条件许可行为](条文补录901.lean#L25) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [14](山西省乡镇人民代表大会工作条例.lean#L11) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 16 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 17 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 分句条件义务](条文补录601.lean#L53) · [第 20 条 · 决定审批主体](条文补录2201.lean#L25) · [第 21 条 · 如实提供](条文补录1201.lean#L13) · [第 22 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 23 条 · 组织职责核对](条文补录2801.lean#L26) · [24](山西省乡镇人民代表大会工作条例.lean#L33) · [第 25 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 27 条 · 行使条件与完整事项](条文补录2101.lean#L38) · [第 28 条 · 向字限定与同案行为核对](条文补录14201.lean#L11) · [第 29 条 · 过半数](条文补录101.lean#L57) · [第 30 条 · 数量上限](条文补录101.lean#L71) · [第 31 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 32 条 · 分项义务](条文补录301.lean#L70) · [第 33 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 34 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 35 条 · 向特定机关报告或申请](条文补录29201.lean#L8) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 37 条 · 分项义务](条文补录301.lean#L96) · [第 38 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 39 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 40 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 41 条 · 直接负责事项](条文补录801.lean#L56) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 43 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 44 条 · 组织和机构的层级门槛](条文补录36301.lean#L11) · [第 45 条 · 决定审批主体](条文补录2201.lean#L38) · [第 46 条 · 义务](行为规范002.lean#L163) · [第 47 条 · 条件许可行为](条文补录901.lean#L38) · [第 48 条 · 参加职责核对](条文补录2801.lean#L39) · [第 49 条 · 条件权利行使](条文补录901.lean#L51) · [第 50 条 · 按时办理](条文补录1201.lean#L26) · [第 51 条 · 过半数](条文补录101.lean#L84) · [第 52 条 · 过半数](条文补录101.lean#L97) · [第 53 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 54 条 · 何时开始施行](条文补录001.lean#L106) |
| [山西省五台山文化景观保护条例](原文/山西省五台山文化景观保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 义务](行为规范002.lean#L170) · [第 5 条 · 并列义务](条文补录401.lean#L67) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 8 条 · 主体权利行使](条文补录901.lean#L64) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 义务](行为规范002.lean#L174) · [第 11 条 · 普遍禁止](条文补录701.lean#L40) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 13 条 · 规划方案核对](条文补录1401.lean#L26) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 16 条 · 编制文件](条文补录1601.lean#L90) · [17](山西省五台山文化景观保护条例.lean#L11) · [第 18 条 · 义务](行为规范002.lean#L178) · [第 19 条 · 条件下的义务与禁止](条文补录601.lean#L66) · [第 20 条 · 普遍禁止](条文补录701.lean#L53) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 23 条 · 并列两项任务](条文补录1101.lean#L65) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 26 条 · 并列两项任务](条文补录1101.lean#L78) · [第 27 条 · 并列三项任务](条文补录1101.lean#L91) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 29 条 · 制定文件](条文补录1601.lean#L103) · [第 30 条 · 并列行为核对](条文补录2301.lean#L12) · [31](山西省五台山文化景观保护条例.lean#L26) · [第 32 条 · 义务](行为规范002.lean#L182) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L78) · [第 34 条 · 罚款区间](数值规则.lean#L37) · [第 35 条 · 罚款区间](条文补录001.lean#L119) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 37 条 · 何时开始施行](条文补录001.lean#L132) |
| [山西省人力资源市场条例](原文/山西省人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L117) · [第 3 条 · 义务](行为规范002.lean#L189) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 6 条 · 义务](行为规范002.lean#L193) · [第 7 条 · 义务](行为规范002.lean#L197) · [第 8 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 9 条 · 义务](行为规范002.lean#L201) · [第 10 条 · 义务](行为规范002.lean#L205) · [第 11 条 · 义务](行为规范002.lean#L209) · [第 12 条 · 义务](行为规范002.lean#L213) · [第 13 条 · 义务](行为规范002.lean#L217) · [第 14 条 · 义务](行为规范002.lean#L221) · [第 15 条 · 义务](行为规范002.lean#L225) · [第 16 条 · 义务](行为规范002.lean#L229) · [第 17 条 · 义务](行为规范002.lean#L233) · [第 18 条 · 义务](行为规范002.lean#L237) · [第 19 条 · 义务](行为规范002.lean#L241) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 22 条 · 主体许可行为](条文补录901.lean#L77) · [第 23 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 25 条 · 阶段义务](条文补录501.lean#L28) · [第 26 条 · 禁止行为](条文补录001.lean#L145) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L25) · [28](山西省人力资源市场条例.lean#L11) · [第 29 条 · 禁止行为](条文补录001.lean#L165) · [30](山西省人力资源市场条例.lean#L38) · [第 31 条 · 义务](行为规范002.lean#L245) · [第 32 条 · 义务](行为规范002.lean#L249) · [第 33 条 · 并列行为核对](条文补录2301.lean#L26) · [第 34 条 · 义务](行为规范002.lean#L253) · [第 35 条 · 法律行政法规转致](条文补录1001.lean#L104) · [第 36 条 · 罚款区间](数值规则.lean#L50) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 38 条 · 何时开始施行](条文补录001.lean#L188) |
| [山西省人口和计划生育条例](原文/山西省人口和计划生育条例.md) | [法源](https://wjw.shanxi.gov.cn/zfxxgk/fdzdgknr/flfg/dfxfg/202505/t20250509_9831056.shtml) | 48 | [1](山西省人口和计划生育条例.lean#L48) · [2](山西省人口和计划生育条例.lean#L69) · [3](山西省人口和计划生育条例.lean#L91) · [4](山西省人口和计划生育条例.lean#L111) · [5](山西省人口和计划生育条例.lean#L131) · [6](山西省人口和计划生育条例.lean#L151) · [7](山西省人口和计划生育条例.lean#L174) · [8](山西省人口和计划生育条例.lean#L195) · [9](山西省人口和计划生育条例.lean#L210) · [10](山西省人口和计划生育条例.lean#L233) · [11](山西省人口和计划生育条例.lean#L255) · [12](山西省人口和计划生育条例.lean#L276) · [13](山西省人口和计划生育条例.lean#L299) · [14](山西省人口和计划生育条例.lean#L319) · [15](山西省人口和计划生育条例.lean#L340) · [16](山西省人口和计划生育条例.lean#L360) · [17](山西省人口和计划生育条例.lean#L382) · [18](山西省人口和计划生育条例.lean#L404) · [19](山西省人口和计划生育条例.lean#L426) · [20](山西省人口和计划生育条例.lean#L441) · [21](山西省人口和计划生育条例.lean#L462) · [22](山西省人口和计划生育条例.lean#L484) · [23](山西省人口和计划生育条例.lean#L504) · [24](山西省人口和计划生育条例.lean#L526) · [25](山西省人口和计划生育条例.lean#L24) · [26](山西省人口和计划生育条例.lean#L549) · [27](山西省人口和计划生育条例.lean#L570) · [28](山西省人口和计划生育条例.lean#L590) · [29](山西省人口和计划生育条例.lean#L612) · [30](山西省人口和计划生育条例.lean#L632) · [31](山西省人口和计划生育条例.lean#L653) · [32](山西省人口和计划生育条例.lean#L675) · [33](山西省人口和计划生育条例.lean#L698) · [34](山西省人口和计划生育条例.lean#L718) · [35](山西省人口和计划生育条例.lean#L743) · [36](山西省人口和计划生育条例.lean#L758) · [37](山西省人口和计划生育条例.lean#L779) · [38](山西省人口和计划生育条例.lean#L803) · [39](山西省人口和计划生育条例.lean#L818) · [40](山西省人口和计划生育条例.lean#L839) · [41](山西省人口和计划生育条例.lean#L861) · [42](山西省人口和计划生育条例.lean#L876) · [43](山西省人口和计划生育条例.lean#L901) · [44](山西省人口和计划生育条例.lean#L921) · [45](山西省人口和计划生育条例.lean#L936) · [46](山西省人口和计划生育条例.lean#L959) · [47](山西省人口和计划生育条例.lean#L980) · [48](山西省人口和计划生育条例.lean#L1003) |
| [山西省人工影响天气管理条例](原文/山西省人工影响天气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L133) · [第 3 条 · 义务](行为规范002.lean#L260) · [4](山西省人工影响天气管理条例.lean#L11) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 6 条 · 义务](行为规范002.lean#L264) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L42) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 义务](行为规范002.lean#L268) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L64) · [第 11 条 · 义务](行为规范002.lean#L272) · [第 12 条 · 全部条件](条文补录001.lean#L201) · [第 13 条 · 义务](行为规范002.lean#L276) · [第 14 条 · 全部条件](条文补录001.lean#L219) · [第 15 条 · 列举情形之一](条文补录301.lean#L150) · [第 16 条 · 制定编制主体](条文补录2201.lean#L51) · [17](山西省人工影响天气管理条例.lean#L40) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 19 条 · 义务](行为规范002.lean#L280) · [第 20 条 · 义务](行为规范002.lean#L284) · [第 21 条 · 及时办理](条文补录1201.lean#L39) · [第 22 条 · 义务](行为规范002.lean#L288) · [第 23 条 · 条件许可行为](条文补录901.lean#L90) · [第 24 条 · 义务](行为规范002.lean#L292) · [第 25 条 · 义务](行为规范002.lean#L296) · [第 26 条 · 义务](行为规范002.lean#L300) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 28 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L26) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 30 条 · 分项禁止](条文补录301.lean#L172) · [第 31 条 · 义务](行为规范002.lean#L304) · [第 32 条 · 法律行政法规转致](条文补录1001.lean#L130) · [第 33 条 · 罚款区间](数值规则.lean#L63) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 35 条 · 何时开始施行](条文补录001.lean#L238) |
| [山西省人才市场管理条例](原文/山西省人才市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 4 条 · 义务](行为规范002.lean#L311) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 统筹职责核对](条文补录2801.lean#L65) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 9 条 · 批准或同意等前提](条文补录501.lean#L41) · [第 10 条 · 并列原则核对](条文补录1401.lean#L39) · [第 11 条 · 期限余量](数值规则.lean#L76) · [第 12 条 · 条件禁止](条文补录401.lean#L80) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 14 条 · 义务](行为规范002.lean#L315) · [第 15 条 · 阶段义务](条文补录501.lean#L54) · [第 16 条 · 条件义务](条文补录401.lean#L93) · [第 17 条 · 事后履责分支核对](条文补录3701.lean#L12) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [20](山西省人才市场管理条例.lean#L11) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 22 条 · 主体许可行为](条文补录901.lean#L103) · [第 23 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 24 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 26 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 27 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 28 条 · 事后履责分支核对](条文补录3701.lean#L26) · [第 29 条 · 阶段义务](条文补录501.lean#L67) · [第 30 条 · 逐项禁令核对](条文补录4301.lean#L60) · [第 31 条 · 禁止](行为规范002.lean#L319) · [第 32 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 33 条 · 义务](行为规范002.lean#L323) · [第 34 条 · 规定要求核对](条文补录1401.lean#L52) · [第 35 条 · 工作日数余量](条文补录001.lean#L251) · [第 36 条 · 条件权利行使](条文补录901.lean#L116) · [第 37 条 · 条件义务](条文补录401.lean#L106) · [第 38 条 · 条件义务](条文补录401.lean#L119) · [39](山西省人才市场管理条例.lean#L33) · [第 40 条 · 罚款区间](条文补录001.lean#L265) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 42 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 43 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 44 条 · 履职行为行政处分核对](条文补录3401.lean#L26) · [第 45 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 46 条 · 何时开始施行](条文补录14202.lean#L56) |
| [山西省人民代表大会代表建议、批评和意见的提出和处理办法](原文/山西省人民代表大会代表建议、批评和意见的提出和处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 并列义务](条文补录401.lean#L132) · [第 5 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 8 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 9 条 · 义务](行为规范002.lean#L330) · [第 10 条 · 任一情形](条文补录001.lean#L285) · [第 11 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 12 条 · 义务](行为规范002.lean#L334) · [第 13 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 14 条 · 比例下限](条文补录101.lean#L112) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 16 条 · 条件义务](条文补录401.lean#L145) · [第 17 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 18 条 · 办理管理主体](条文补录2201.lean#L64) · [第 19 条 · 分句条件义务](条文补录601.lean#L92) · [第 20 条 · 期限余量](数值规则.lean#L92) · [第 21 条 · 义务](行为规范002.lean#L338) · [第 22 条 · 义务](行为规范002.lean#L342) · [第 23 条 · 加强工作](条文补录1701.lean#L38) · [第 24 条 · 义务](行为规范002.lean#L346) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 26 条 · 条件义务](条文补录401.lean#L158) · [第 27 条 · 通知告知要求](条文补录2401.lean#L24) · [第 28 条 · 通知告知要求](条文补录2401.lean#L37) · [第 29 条 · 义务](行为规范002.lean#L350) · [第 30 条 · 数量上限](条文补录101.lean#L125) · [31](山西省人民代表大会代表建议、批评和意见的提出和处理办法.lean#L11) · [第 32 条 · 条件义务](条文补录401.lean#L171) · [第 33 条 · 义务](行为规范002.lean#L354) · [第 34 条 · 任一情形](条文补录001.lean#L305) · [第 35 条 · 义务](行为规范002.lean#L358) · [36](山西省人民代表大会代表建议、批评和意见的提出和处理办法.lean#L27) · [第 37 条 · 清单义务适用](条文补录2001.lean#L41) · [第 38 条 · 分句条件义务](条文补录601.lean#L105) · [第 39 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 40 条 · 清单义务适用](条文补录2001.lean#L55) · [第 41 条 · 阶段义务](条文补录501.lean#L80) · [第 42 条 · 义务](行为规范002.lean#L362) · [第 43 条 · 义务](行为规范002.lean#L366) · [第 44 条 · 分句条件义务](条文补录601.lean#L118) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 46 条 · 可选行为记录](条文补录9901.lean#L12) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 48 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 49 条 · 何时开始施行](条文补录001.lean#L321) |
| [山西省人民代表大会代表议案的提出和处理办法](原文/山西省人民代表大会代表议案的提出和处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696) | 27 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L42) · [2](山西省人民代表大会代表议案的提出和处理办法.lean#L11) · [第 3 条 · 办理行为及其法定或书面要求](条文补录36401.lean#L29) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 5 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 8 条 · 分项义务](条文补录301.lean#L190) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 11 条 · 义务](行为规范002.lean#L373) · [第 12 条 · 过半数](条文补录101.lean#L137) · [第 13 条 · 义务](行为规范002.lean#L377) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 15 条 · 活动期间的办理记录](条文补录13601.lean#L10) · [第 16 条 · 条件许可行为](条文补录901.lean#L129) · [第 17 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 21 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [23](山西省人民代表大会代表议案的提出和处理办法.lean#L30) · [第 24 条 · 办理程度核对](条文补录2501.lean#L26) · [第 25 条 · 条件许可行为](条文补录901.lean#L142) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 27 条 · 何时开始施行](条文补录001.lean#L334) |
| [山西省人民代表大会及其常务委员会讨论、决定重大事项的规定](原文/山西省人民代表大会及其常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 4 条 · 按项核对审议与决定事项](条文补录9301.lean#L46) · [第 5 条 · 按项核对审议与决定事项](条文补录9301.lean#L63) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [8](山西省人民代表大会及其常务委员会讨论、决定重大事项的规定.lean#L11) · [9](山西省人民代表大会及其常务委员会讨论、决定重大事项的规定.lean#L30) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [11](山西省人民代表大会及其常务委员会讨论、决定重大事项的规定.lean#L49) · [第 12 条 · 公告发布主体](条文补录2201.lean#L77) · [第 13 条 · 并列行为核对](条文补录2301.lean#L40) · [第 14 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 15 条 · 分句条件义务](条文补录601.lean#L131) · [第 16 条 · 选项和选项分句分别核对](条文补录10301.lean#L60) · [第 17 条 · 何时开始施行](条文补录27401.lean#L14) |
| [山西省人民代表大会常务委员会人事任免办法](原文/山西省人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396) | 38 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 办理管理主体](条文补录2201.lean#L90) · [第 4 条 · 机关与会议行为对应](条文补录29201.lean#L26) · [第 5 条 · 活动期间的办理记录](条文补录13601.lean#L26) · [第 6 条 · 活动期间的办理记录](条文补录13601.lean#L42) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 10 条 · 阶段义务](条文补录501.lean#L93) · [11](山西省人民代表大会常务委员会人事任免办法.lean#L11) · [12](山西省人民代表大会常务委员会人事任免办法.lean#L26) · [第 13 条 · 决定审批主体](条文补录2201.lean#L103) · [第 14 条 · 所列节点之前的承办核对](条文补录10601.lean#L80) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 16 条 · 分句条件义务](条文补录601.lean#L144) · [第 17 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 18 条 · 过半数赞成条件](条文补录21801.lean#L8) · [第 19 条 · 可选行为记录](条文补录9901.lean#L31) · [第 20 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 21 条 · 公告发布主体](条文补录2201.lean#L116) · [第 22 条 · 阶段义务](条文补录501.lean#L106) · [第 23 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 24 条 · 阶段义务](条文补录501.lean#L119) · [第 25 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [26](山西省人民代表大会常务委员会人事任免办法.lean#L45) · [第 27 条 · 主体许可行为](条文补录901.lean#L155) · [第 28 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 29 条 · 条件义务](条文补录401.lean#L184) · [第 30 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 31 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 32 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 34 条 · 报告报送要求](条文补录2401.lean#L50) · [第 35 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 36 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 37 条 · 附件内容核对](条文补录3001.lean#L12) · [第 38 条 · 何时开始施行](条文补录14202.lean#L70) |
| [山西省人民代表大会常务委员会工作条例](原文/山西省人民代表大会常务委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128728807308c) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 4 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [第 5 条 · 委员会的设立记录](条文补录12001.lean#L12) · [6](山西省人民代表大会常务委员会工作条例.lean#L11) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 9 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L45) · [第 10 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 11 条 · 条件许可行为](条文补录901.lean#L168) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 13 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 14 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 15 条 · 主体许可行为](条文补录901.lean#L181) · [第 16 条 · 主体许可行为](条文补录901.lean#L194) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 19 条 · 前件和对应事项之期间办理](条文补录19501.lean#L26) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 21 条 · 前件和对应事项之事前办理](条文补录19501.lean#L44) · [第 22 条 · 阶段义务](条文补录501.lean#L132) · [第 23 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 24 条 · 书面可选程序核对](条文补录5801.lean#L10) · [25](山西省人民代表大会常务委员会工作条例.lean#L27) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 27 条 · 条件许可行为](条文补录901.lean#L207) · [第 28 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 29 条 · 过半数](条文补录101.lean#L151) · [第 30 条 · 代表发言表决范围](条文补录18601.lean#L9) · [第 31 条 · 义务](行为规范001.lean#L274) · [第 32 条 · 听取职责核对](条文补录2801.lean#L78) · [第 33 条 · 主体许可行为](条文补录901.lean#L220) · [第 34 条 · 向字限定与同案行为核对](条文补录14201.lean#L26) · [第 35 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 36 条 · 可选行为记录](条文补录9901.lean#L50) · [第 37 条 · 分期最低次数核对](条文补录5701.lean#L25) · [第 38 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 39 条 · 可选议事与提交程序](条文补录3101.lean#L138) · [第 40 条 · 前件和对应事项之期间办理](条文补录19501.lean#L62) · [第 41 条 · 职责分配中的具体承办事项](条文补录21501.lean#L9) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 43 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 44 条 · 领导关系与事项归属](条文补录23201.lean#L8) · [第 45 条 · 职责清单中适用项目的记录](条文补录12801.lean#L63) · [第 46 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 47 条 · 职责清单中适用项目的记录](条文补录12801.lean#L80) · [第 48 条 · 机构定位的正向归入](条文补录21201.lean#L56) · [第 49 条 · 职责清单中适用项目的记录](条文补录12801.lean#L97) · [第 50 条 · 职责清单中适用项目的记录](条文补录12801.lean#L114) · [第 51 条 · 职责清单中适用项目的记录](条文补录12801.lean#L131) · [第 52 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L58) · [第 53 条 · 何时开始施行](条文补录14202.lean#L84) |
| [山西省人民代表大会常务委员会组成人员守则](原文/山西省人民代表大会常务委员会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 4 条 · 义务](行为规范001.lean#L281) · [第 5 条 · 义务](行为规范001.lean#L285) · [第 6 条 · 义务](行为规范001.lean#L289) · [第 7 条 · 办理程度核对](条文补录2501.lean#L39) · [第 8 条 · 义务](行为规范001.lean#L293) · [第 9 条 · 条件义务](条文补录401.lean#L197) · [第 10 条 · 分句条件义务](条文补录601.lean#L157) · [第 11 条 · 并列义务](条文补录401.lean#L210) · [第 12 条 · 义务](行为规范001.lean#L297) · [13](山西省人民代表大会常务委员会组成人员守则.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L301) · [15](山西省人民代表大会常务委员会组成人员守则.lean#L25) · [第 16 条 · 分期最低次数核对](条文补录5701.lean#L39) · [第 17 条 · 报告报送要求](条文补录2401.lean#L63) · [第 18 条 · 义务](行为规范001.lean#L305) · [第 19 条 · 义务与禁止](条文补录601.lean#L170) · [第 20 条 · 义务](行为规范001.lean#L309) · [第 21 条 · 何时开始施行](条文补录18101.lean#L14) |
| [山西省人民代表大会常务委员会议事规则](原文/山西省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 5 条 · 办理程度核对](条文补录2501.lean#L52) · [第 6 条 · 条件许可行为](条文补录901.lean#L233) · [第 7 条 · 过半数](条文补录101.lean#L164) · [第 8 条 · 决定审批主体](条文补录2201.lean#L129) · [第 9 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 10 条 · 事前履责分支核对](条文补录3701.lean#L40) · [第 11 条 · 分句条件义务](条文补录601.lean#L183) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 14 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 15 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 16 条 · 及时办理](条文补录1201.lean#L52) · [第 17 条 · 义务](行为规范001.lean#L316) · [第 18 条 · 会议公开和议程暂缓条件](条文补录11401.lean#L11) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 20 条 · 分句条件义务](条文补录601.lean#L196) · [21](山西省人民代表大会常务委员会议事规则.lean#L11) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 23 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L11) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 25 条 · 可选办理方式](条文补录3101.lean#L180) · [第 26 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 27 条 · 可选行为记录](条文补录9901.lean#L69) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 32 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 33 条 · 按项核对审议与决定事项](条文补录9301.lean#L80) · [第 34 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 35 条 · 可选委托、授权及邀请](条文补录3101.lean#L194) · [第 36 条 · 可选行为记录](条文补录9901.lean#L88) · [第 37 条 · 可选决策程序](条文补录3101.lean#L208) · [第 38 条 · 报告报送要求](条文补录2401.lean#L76) · [第 39 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 41 条 · 可选议事与提交程序](条文补录3101.lean#L222) · [第 42 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 43 条 · 提请议决的对象和环节](条文补录29201.lean#L44) · [第 44 条 · 分句条件义务](条文补录601.lean#L209) · [45](山西省人民代表大会常务委员会议事规则.lean#L41) · [第 46 条 · 前件和对应事项之事实前提](条文补录19501.lean#L80) · [第 47 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 48 条 · 发言记录核对与会后处理](条文补录38601.lean#L7) · [第 49 条 · 可选行为及其限定核对](条文补录7601.lean#L44) · [第 50 条 · 可选行为记录](条文补录9901.lean#L107) · [第 51 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) · [第 52 条 · 义务](行为规范001.lean#L320) · [第 53 条 · 及时办理](条文补录1201.lean#L65) · [第 54 条 · 何时开始施行](条文补录14202.lean#L101) |
| [山西省人民代表大会议事规则](原文/山西省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b) | 68 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 3 条 · 监督主体与受监督对象](条文补录23201.lean#L29) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L65) · [6](山西省人民代表大会议事规则.lean#L11) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 8 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 9 条 · 清单义务适用](条文补录2001.lean#L69) · [第 10 条 · 办理程度核对](条文补录2501.lean#L78) · [第 11 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 14 条 · 本地机关的归属和特定职务](条文补录31401.lean#L25) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 16 条 · 按项核对审议与决定事项](条文补录9301.lean#L97) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L148) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L236) · [第 20 条 · 决定审批主体](条文补录2201.lean#L142) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 25 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 27 条 · 条件许可行为](条文补录901.lean#L246) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [29](山西省人民代表大会议事规则.lean#L28) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 31 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 32 条 · 阶段义务](条文补录501.lean#L145) · [第 33 条 · 邀请职责核对](条文补录2801.lean#L91) · [第 34 条 · 阶段义务](条文补录501.lean#L158) · [第 35 条 · 局部规范选项与范围](条文补录21701.lean#L9) · [第 36 条 · 报告报送要求](条文补录2401.lean#L89) · [第 37 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 38 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [第 39 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 40 条 · 单类引用要求核对](条文补录5201.lean#L72) · [第 41 条 · 并列行为核对](条文补录2301.lean#L54) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 43 条 · 计量要求的包含式下限](条文补录11701.lean#L11) · [第 44 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 45 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L12) · [第 46 条 · 组织职责核对](条文补录2801.lean#L104) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 48 条 · 事后履责分支核对](条文补录3701.lean#L54) · [第 49 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 50 条 · 条件义务](条文补录401.lean#L223) · [第 51 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 52 条 · 登记备案要求](条文补录2401.lean#L102) · [第 53 条 · 条件许可行为](条文补录901.lean#L259) · [第 54 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 55 条 · 条件义务](条文补录401.lean#L236) · [第 56 条 · 条件义务](条文补录401.lean#L249) · [第 57 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 58 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [59](山西省人民代表大会议事规则.lean#L45) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 61 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 62 条 · 前件和对应事项之同时办理](条文补录19501.lean#L134) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 64 条 · 投票表决方式与适用事项](条文补录23101.lean#L8) · [第 65 条 · 全体过半数核对](条文补录3601.lean#L28) · [第 66 条 · 分句条件义务](条文补录601.lean#L222) · [第 67 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 68 条 · 何时开始施行](条文补录14202.lean#L118) |
| [山西省人民防空工程建设条例](原文/山西省人民防空工程建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e) | 26 | [第 1 条 · 所引规范类别与依据范围](条文补录32004.lean#L9) · [第 2 条 · 条文明列的对象与对应事项](条文补录46401.lean#L7) · [第 3 条 · 条文明列的对象与对应事项](条文补录46401.lean#L24) · [第 4 条 · 组织和机构的层级门槛](条文补录36301.lean#L27) · [第 5 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 6 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L24) · [第 7 条 · 义务](行为规范002.lean#L384) · [第 8 条 · 办理管理主体](条文补录2201.lean#L155) · [9](山西省人民防空工程建设条例.lean#L11) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 11 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 12 条 · 日数余量](条文补录001.lean#L347) · [第 13 条 · 本地法规内部条款定位及引用条件](条文补录32201.lean#L8) · [第 14 条 · 地方程序中的时间与方式要求](条文补录32007.lean#L9) · [第 15 条 · 制定编制主体](条文补录2201.lean#L168) · [第 16 条 · 地方机关的辖区与机构类别](条文补录32008.lean#L9) · [第 17 条 · 地方分句中的行为和依据核对](条文补录32009.lean#L9) · [第 18 条 · 本地事项的依据条件与匹配结果](条文补录32005.lean#L9) · [第 19 条 · 阶段义务](条文补录501.lean#L171) · [第 20 条 · 日数余量](条文补录001.lean#L367) · [第 21 条 · 期限余量](数值规则.lean#L105) · [22](山西省人民防空工程建设条例.lean#L34) · [第 23 条 · 罚款上限](条文补录101.lean#L178) · [第 24 条 · 地方程序中的时间与方式要求](条文补录32007.lean#L30) · [第 25 条 · 列举行为行政处分核对](条文补录3401.lean#L40) · [第 26 条 · 何时开始施行](条文补录14202.lean#L135) |
| [山西省企业工资集体协商条例](原文/山西省企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f) | 44 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 义务](行为规范002.lean#L391) · [第 4 条 · 义务](行为规范002.lean#L395) · [第 5 条 · 并列四项任务](条文补录1101.lean#L104) · [6](山西省企业工资集体协商条例.lean#L11) · [第 7 条 · 数量下限](条文补录101.lean#L189) · [第 8 条 · 过半数](条文补录101.lean#L201) · [第 9 条 · 决定审批主体](条文补录2201.lean#L181) · [第 10 条 · 可选行为及其限定核对](条文补录7601.lean#L60) · [第 11 条 · 分项义务](条文补录301.lean#L208) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 13 条 · 分句条件义务](条文补录601.lean#L235) · [第 14 条 · 义务](行为规范002.lean#L399) · [第 15 条 · 义务与禁止](条文补录601.lean#L248) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 19 条 · 明示途径核对](条文补录2701.lean#L25) · [第 20 条 · 日数余量](条文补录001.lean#L380) · [第 21 条 · 并列行为核对](条文补录2301.lean#L68) · [第 22 条 · 义务与禁止](条文补录601.lean#L261) · [第 23 条 · 可选决策程序](条文补录3101.lean#L250) · [第 24 条 · 指定事件之后的办理记录](条文补录13601.lean#L58) · [第 25 条 · 过半数](条文补录101.lean#L217) · [第 26 条 · 日数余量](条文补录001.lean#L394) · [第 27 条 · 期限余量](数值规则.lean#L118) · [第 28 条 · 日数余量](条文补录001.lean#L408) · [29](山西省企业工资集体协商条例.lean#L35) · [第 30 条 · 逐年办理](条文补录1201.lean#L91) · [第 31 条 · 可选行为记录](条文补录9901.lean#L126) · [第 32 条 · 任一情形](条文补录001.lean#L421) · [第 33 条 · 任一情形](条文补录001.lean#L438) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 35 条 · 可选申请及提议](条文补录3101.lean#L264) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 38 条 · 日数余量](条文补录001.lean#L455) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 40 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L10) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 42 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 43 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 44 条 · 何时开始施行](条文补录001.lean#L468) |
| [山西省企业投资项目承诺制规定](原文/山西省企业投资项目承诺制规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 4 条 · 义务](行为规范002.lean#L406) · [第 5 条 · 分项义务](条文补录301.lean#L229) · [第 6 条 · 义务](行为规范002.lean#L410) · [第 7 条 · 义务](行为规范002.lean#L414) · [第 8 条 · 义务](行为规范002.lean#L418) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 10 条 · 义务](行为规范002.lean#L422) · [第 11 条 · 阶段义务](条文补录501.lean#L184) · [第 12 条 · 义务](行为规范002.lean#L426) · [第 13 条 · 义务](行为规范002.lean#L430) · [第 14 条 · 制定编制主体](条文补录2201.lean#L194) · [第 15 条 · 按时办理](条文补录1201.lean#L104) · [第 16 条 · 地方办理机关、事项与适用对象](条文补录38501.lean#L75) · [17](山西省企业投资项目承诺制规定.lean#L11) · [第 18 条 · 条件义务](条文补录401.lean#L262) · [第 19 条 · 义务](行为规范002.lean#L434) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 21 条 · 义务](行为规范002.lean#L438) · [第 22 条 · 直接负责事项](条文补录801.lean#L116) · [第 23 条 · 本级或同级预算列入核对](条文补录12101.lean#L27) · [第 24 条 · 义务](行为规范002.lean#L442) · [25](山西省企业投资项目承诺制规定.lean#L36) · [第 26 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 27 条 · 限期指令核对](条文补录2601.lean#L12) · [第 28 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 29 条 · 何时开始施行](条文补录001.lean#L481) |
| [山西省企业权益保护条例](原文/山西省企业权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L250) · [第 3 条 · 义务](行为规范001.lean#L327) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L331) · [第 6 条 · 义务](行为规范001.lean#L335) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 9 条 · 主体权利行使](条文补录901.lean#L272) · [第 10 条 · 条件权利行使](条文补录901.lean#L285) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 12 条 · 逐项禁令核对](条文补录4301.lean#L108) · [13](山西省企业权益保护条例.lean#L11) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 15 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 16 条 · 阶段义务](条文补录501.lean#L197) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 18 条 · 主体权利行使](条文补录901.lean#L298) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 20 条 · 赔偿和致损归属核对](条文补录13701.lean#L47) · [第 21 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [22](山西省企业权益保护条例.lean#L26) · [第 23 条 · 法律行政法规转致](条文补录1001.lean#L182) · [第 24 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L9) · [第 25 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 26 条 · 何时开始施行](条文补录14202.lean#L149) |
| [山西省企业民主管理条例](原文/山西省企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f396423395) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L266) · [第 3 条 · 义务](行为规范001.lean#L342) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 义务](行为规范001.lean#L346) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 9 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 10 条 · 可选事项正反记录核对](条文补录9701.lean#L92) · [第 11 条 · 过半数](条文补录101.lean#L232) · [第 12 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 13 条 · 逐项权利核对](条文补录4301.lean#L124) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L140) · [15](山西省企业民主管理条例.lean#L11) · [第 16 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 17 条 · 主体许可行为](条文补录901.lean#L311) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L278) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [21](山西省企业民主管理条例.lean#L32) · [第 22 条 · 过半数](条文补录101.lean#L247) · [第 23 条 · 阶段义务](条文补录501.lean#L210) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 25 条 · 按项核对列明工作](条文补录9301.lean#L131) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L292) · [第 27 条 · 补偿期间、支出承担与调换方式](条文补录36601.lean#L8) · [第 28 条 · 按项核对明列职责](条文补录9301.lean#L148) · [第 29 条 · 规定要求核对](条文补录1401.lean#L65) · [第 30 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 31 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L131) · [第 32 条 · 办理场合与履行记录](条文补录10701.lean#L138) · [第 33 条 · 义务](行为规范001.lean#L350) · [第 34 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 35 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 36 条 · 符合要求核对](条文补录3801.lean#L12) · [第 37 条 · 指定办理主体与事项](条文补录19601.lean#L29) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 42 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L46) · [第 43 条 · 损害赔偿的分支记录](条文补录19101.lean#L64) · [第 44 条 · 履职行为行政处分核对](条文补录3401.lean#L54) · [第 45 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L82) · [第 46 条 · 按参照援引核对办理](条文补录9401.lean#L69) · [第 47 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 48 条 · 何时开始施行](条文补录14202.lean#L163) |
| [山西省企业集体合同条例](原文/山西省企业集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 6 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 7 条 · 列举事项的分项归属](条文补录12801.lean#L165) · [8](山西省企业集体合同条例.lean#L11) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 10 条 · 协商代表人数与双方席次](条文补录34701.lean#L10) · [第 11 条 · 比例下限](条文补录101.lean#L260) · [第 12 条 · 日数余量](条文补录001.lean#L494) · [13](山西省企业集体合同条例.lean#L26) · [第 14 条 · 集体协商代表之间的资料义务](条文补录38201.lean#L7) · [第 15 条 · 比例下限](条文补录101.lean#L276) · [第 16 条 · 可选决策程序](条文补录3101.lean#L306) · [第 17 条 · 直接负责事项](条文补录801.lean#L146) · [第 18 条 · 日数余量](条文补录001.lean#L507) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 20 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L48) · [第 21 条 · 首席代表变动与合同稳定性](条文补录34702.lean#L10) · [第 22 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 24 条 · 工资协商与集体合同的适用分支](条文补录36501.lean#L8) · [第 25 条 · 提前量](条文补录101.lean#L290) · [第 26 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 28 条 · 期限余量](数值规则.lean#L131) · [第 29 条 · 日数余量](条文补录001.lean#L520) · [第 30 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 31 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 35 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L28) · [第 36 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L66) · [第 37 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 38 条 · 责令改正主体](条文补录2201.lean#L207) · [第 39 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 40 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 41 条 · 何时开始施行](条文补录14202.lean#L177) |
| [山西省优化营商环境条例](原文/山西省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 并列原则核对](条文补录1401.lean#L78) · [第 3 条 · 义务](行为规范002.lean#L449) · [第 4 条 · 义务](行为规范002.lean#L453) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 6 条 · 义务](行为规范002.lean#L457) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 8 条 · 义务](行为规范002.lean#L461) · [第 9 条 · 义务](行为规范002.lean#L465) · [第 10 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 12 条 · 义务](行为规范002.lean#L469) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 14 条 · 任一情形](条文补录001.lean#L533) · [第 15 条 · 分项义务](条文补录301.lean#L282) · [第 16 条 · 并列依据核对](条文补录2301.lean#L82) · [第 17 条 · 义务](行为规范002.lean#L473) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 19 条 · 条件义务](条文补录401.lean#L275) · [第 20 条 · 义务](行为规范002.lean#L477) · [第 21 条 · 义务](行为规范002.lean#L481) · [第 22 条 · 明示途径核对](条文补录2701.lean#L64) · [第 23 条 · 主体许可行为](条文补录901.lean#L324) · [第 24 条 · 义务](行为规范002.lean#L485) · [第 25 条 · 义务](行为规范002.lean#L489) · [第 26 条 · 义务](行为规范002.lean#L493) · [第 27 条 · 义务](行为规范002.lean#L497) · [第 28 条 · 条件义务](条文补录401.lean#L288) · [第 29 条 · 义务](行为规范002.lean#L501) · [第 30 条 · 义务](行为规范002.lean#L505) · [31](山西省优化营商环境条例.lean#L11) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 33 条 · 义务](行为规范002.lean#L509) · [第 34 条 · 义务](行为规范002.lean#L513) · [第 35 条 · 公示材料内容核对](条文补录3001.lean#L77) · [第 36 条 · 各级职责](条文补录701.lean#L66) · [37](山西省优化营商环境条例.lean#L28) · [第 38 条 · 并列三项任务](条文补录1101.lean#L117) · [第 39 条 · 义务](行为规范002.lean#L517) · [第 40 条 · 义务](行为规范002.lean#L521) · [第 41 条 · 义务](行为规范002.lean#L525) · [第 42 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 43 条 · 并列两项任务](条文补录1101.lean#L130) · [第 44 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 45 条 · 义务](行为规范002.lean#L529) · [第 46 条 · 分句条件义务](条文补录601.lean#L287) · [第 47 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 48 条 · 普遍禁止](条文补录701.lean#L79) · [第 49 条 · 期限余量](数值规则.lean#L144) · [第 50 条 · 义务](行为规范002.lean#L533) · [第 51 条 · 义务](行为规范002.lean#L537) · [第 52 条 · 条件下的义务与禁止](条文补录601.lean#L300) · [第 53 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 54 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 55 条 · 义务和义务分句分别核对](条文补录10301.lean#L76) · [第 56 条 · 逐项禁令核对](条文补录4301.lean#L156) · [第 57 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 59 条 · 何时开始施行](条文补录001.lean#L550) |
| [山西省传统村落保护条例](原文/山西省传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L302) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 义务](行为规范002.lean#L544) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 8 条 · 义务](行为规范002.lean#L548) · [第 9 条 · 制定编制主体](条文补录2201.lean#L220) · [第 10 条 · 制定编制主体](条文补录2201.lean#L233) · [第 11 条 · 阶段义务](条文补录501.lean#L223) · [第 12 条 · 期限余量](数值规则.lean#L158) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 14 条 · 普遍禁止](条文补录701.lean#L92) · [第 15 条 · 规划方案核对](条文补录1401.lean#L91) · [第 16 条 · 并列三项任务](条文补录1101.lean#L143) · [第 17 条 · 决定审批主体](条文补录2201.lean#L246) · [第 18 条 · 义务和选项分句分别核对](条文补录10301.lean#L92) · [第 19 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [20](山西省传统村落保护条例.lean#L11) · [第 21 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 22 条 · 条件义务](条文补录401.lean#L301) · [第 23 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L24) · [第 24 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 25 条 · 义务](行为规范002.lean#L552) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 27 条 · 条件义务](条文补录401.lean#L314) · [第 28 条 · 县级以上职责](条文补录701.lean#L105) · [第 29 条 · 与字限定与同案行为核对](条文补录14201.lean#L41) · [第 30 条 · 义务](行为规范002.lean#L556) · [第 31 条 · 义务](行为规范002.lean#L560) · [第 32 条 · 村居委员会职责](条文补录701.lean#L118) · [第 33 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [34](山西省传统村落保护条例.lean#L27) · [第 35 条 · 义务](行为规范002.lean#L564) · [第 36 条 · 义务](行为规范002.lean#L568) · [第 37 条 · 并列两项任务](条文补录1101.lean#L156) · [第 38 条 · 义务](行为规范002.lean#L572) · [第 39 条 · 会同职责核对](条文补录2801.lean#L117) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L208) · [第 41 条 · 罚款区间](条文补录001.lean#L563) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 43 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 44 条 · 何时开始施行](条文补录001.lean#L577) |
| [山西省体育发展条例](原文/山西省体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L319) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 义务](行为规范002.lean#L579) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 义务](行为规范002.lean#L583) · [第 7 条 · 义务](行为规范002.lean#L587) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 11 条 · 义务](行为规范002.lean#L591) · [第 12 条 · 义务](行为规范002.lean#L595) · [第 13 条 · 村居委员会职责](条文补录701.lean#L131) · [第 14 条 · 义务](行为规范002.lean#L599) · [第 15 条 · 义务](行为规范002.lean#L603) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 17 条 · 义务](行为规范002.lean#L607) · [第 18 条 · 义务](行为规范002.lean#L611) · [第 19 条 · 义务](行为规范002.lean#L615) · [第 20 条 · 县级以上职责](条文补录701.lean#L144) · [第 21 条 · 义务](行为规范002.lean#L619) · [第 22 条 · 义务](行为规范002.lean#L623) · [第 23 条 · 义务](行为规范002.lean#L627) · [第 24 条 · 县级以上职责](条文补录701.lean#L157) · [第 25 条 · 义务](行为规范002.lean#L631) · [第 26 条 · 义务](行为规范002.lean#L635) · [第 27 条 · 义务](行为规范002.lean#L639) · [第 28 条 · 鼓励事项](条文补录1501.lean#L152) · [第 29 条 · 义务](行为规范002.lean#L643) · [第 30 条 · 加强工作](条文补录1701.lean#L51) · [第 31 条 · 义务](行为规范002.lean#L647) · [第 32 条 · 县级以上职责](条文补录701.lean#L170) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 34 条 · 义务](行为规范002.lean#L651) · [第 35 条 · 义务](行为规范002.lean#L655) · [第 36 条 · 义务](行为规范002.lean#L659) · [第 37 条 · 义务](行为规范002.lean#L663) · [38](山西省体育发展条例.lean#L11) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 40 条 · 义务](行为规范002.lean#L667) · [第 41 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 42 条 · 义务](行为规范002.lean#L671) · [第 43 条 · 义务](行为规范002.lean#L675) · [第 44 条 · 义务](行为规范002.lean#L679) · [第 45 条 · 许可条件与方式](条文补录2101.lean#L194) · [第 46 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 47 条 · 办理管理主体](条文补录2201.lean#L259) · [第 48 条 · 数量下限](条文补录101.lean#L301) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 50 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 51 条 · 规划方案核对](条文补录1401.lean#L104) · [52](山西省体育发展条例.lean#L28) · [第 53 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 54 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 55 条 · 县级以上职责](条文补录701.lean#L183) · [第 56 条 · 条件义务](条文补录401.lean#L327) · [第 57 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 58 条 · 法律行政法规转致](条文补录1001.lean#L234) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 60 条 · 何时开始施行](条文补录001.lean#L590) |
| [山西省体育设施条例](原文/山西省体育设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 4 条 · 义务](行为规范002.lean#L686) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 义务](行为规范002.lean#L690) · [第 7 条 · 鼓励事项](条文补录1501.lean#L166) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L143) · [第 10 条 · 义务](行为规范002.lean#L694) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 13 条 · 必经手续要求](条文补录3501.lean#L27) · [第 14 条 · 期限余量](数值规则.lean#L172) · [第 15 条 · 义务](行为规范002.lean#L698) · [第 16 条 · 义务](行为规范002.lean#L702) · [第 17 条 · 周期办理](条文补录1201.lean#L117) · [18](山西省体育设施条例.lean#L11) · [19](山西省体育设施条例.lean#L44) · [第 20 条 · 鼓励事项](条文补录1501.lean#L180) · [第 21 条 · 义务](行为规范002.lean#L706) · [第 22 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 23 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 25 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 26 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L100) · [第 27 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L118) · [第 28 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L136) · [第 29 条 · 何时开始施行](条文补录14202.lean#L191) |
| [山西省供热管理条例](原文/山西省供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L335) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 义务](行为规范002.lean#L713) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 7 条 · 加强工作](条文补录1701.lean#L64) · [第 8 条 · 分句条件义务](条文补录601.lean#L313) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 10 条 · 规划方案核对](条文补录1401.lean#L117) · [第 11 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 12 条 · 条件义务](条文补录401.lean#L340) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 14 条 · 全部条件](条文补录001.lean#L603) · [第 15 条 · 义务](行为规范002.lean#L717) · [16](山西省供热管理条例.lean#L11) · [第 17 条 · 日数余量](条文补录001.lean#L621) · [第 18 条 · 办理管理主体](条文补录2201.lean#L272) · [第 19 条 · 制定编制主体](条文补录2201.lean#L285) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 21 条 · 日数余量](条文补录001.lean#L636) · [第 22 条 · 任一情形](条文补录001.lean#L651) · [第 23 条 · 义务](行为规范002.lean#L721) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 25 条 · 并列行为核对](条文补录2301.lean#L96) · [第 26 条 · 义务](行为规范002.lean#L725) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [28](山西省供热管理条例.lean#L34) · [第 29 条 · 期限余量](数值规则.lean#L185) · [第 30 条 · 禁止](行为规范002.lean#L729) · [第 31 条 · 禁止行为](条文补录001.lean#L667) · [第 32 条 · 禁止行为](条文补录001.lean#L688) · [第 33 条 · 阶段义务](条文补录501.lean#L236) · [第 34 条 · 条件义务](条文补录401.lean#L353) · [第 35 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 36 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 38 条 · 及时办理](条文补录1201.lean#L130) · [第 39 条 · 加强工作](条文补录1701.lean#L77) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 41 条 · 原列首项的适用要件与按项核对明列禁止](条文补录21901.lean#L12) · [第 42 条 · 并列义务](条文补录401.lean#L366) · [第 43 条 · 法律行政法规转致](条文补录1001.lean#L260) · [第 44 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 45 条 · 罚款区间](条文补录001.lean#L707) · [第 46 条 · 限期指令核对](条文补录2601.lean#L26) · [第 47 条 · 任一情形](条文补录001.lean#L720) · [第 48 条 · 罚款区间](条文补录001.lean#L736) · [第 49 条 · 罚款区间](条文补录001.lean#L751) · [第 50 条 · 罚款区间](条文补录001.lean#L764) · [第 51 条 · 罚款区间](条文补录001.lean#L780) · [第 52 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 54 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 55 条 · 何时开始施行](条文补录001.lean#L797) |
| [山西省促进中小企业发展条例](原文/山西省促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669446f2370e2) | 28 | [1](山西省促进中小企业发展条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 义务](行为规范002.lean#L736) · [4](山西省促进中小企业发展条例.lean#L27) · [第 5 条 · 义务](行为规范002.lean#L740) · [第 6 条 · 义务](行为规范002.lean#L744) · [第 7 条 · 义务](行为规范002.lean#L748) · [第 8 条 · 义务](行为规范002.lean#L752) · [第 9 条 · 义务](行为规范002.lean#L756) · [第 10 条 · 义务](行为规范002.lean#L760) · [第 11 条 · 主体许可行为](条文补录901.lean#L337) · [第 12 条 · 义务](行为规范002.lean#L764) · [第 13 条 · 义务](行为规范002.lean#L768) · [第 14 条 · 期限余量](数值规则.lean#L200) · [第 15 条 · 条件义务](条文补录401.lean#L379) · [第 16 条 · 义务](行为规范002.lean#L772) · [第 17 条 · 义务](行为规范002.lean#L776) · [第 18 条 · 义务](行为规范002.lean#L780) · [第 19 条 · 鼓励事项](条文补录1501.lean#L194) · [第 20 条 · 义务](行为规范002.lean#L784) · [第 21 条 · 义务](行为规范002.lean#L788) · [第 22 条 · 义务](行为规范002.lean#L792) · [第 23 条 · 义务](行为规范002.lean#L796) · [第 24 条 · 义务](行为规范002.lean#L800) · [第 25 条 · 义务](行为规范002.lean#L804) · [第 26 条 · 县级以上职责](条文补录701.lean#L196) · [第 27 条 · 义务](行为规范002.lean#L808) · [第 28 条 · 何时开始施行](条文补录14202.lean#L205) |
| [山西省促进科技成果转化条例](原文/山西省促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 层级职责核对](条文补录4701.lean#L73) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 10 条 · 许可条件与方式](条文补录2101.lean#L220) · [第 11 条 · 义务](行为规范002.lean#L815) · [第 12 条 · 义务](行为规范002.lean#L819) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 14 条 · 实际情况和需要核对](条文补录7401.lean#L116) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 17 条 · 鼓励事项](条文补录1501.lean#L208) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 19 条 · 条件义务](条文补录401.lean#L392) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 21 条 · 条件许可行为](条文补录901.lean#L350) · [第 22 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 23 条 · 义务](行为规范002.lean#L823) · [第 24 条 · 县级以上职责](条文补录701.lean#L209) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L320) · [第 26 条 · 普遍禁止](条文补录701.lean#L222) · [27](山西省促进科技成果转化条例.lean#L11) · [第 28 条 · 制度建立和完善分项核对](条文补录7201.lean#L26) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 30 条 · 指定经费与列支范围之部门预算列入核对](条文补录23401.lean#L27) · [第 31 条 · 主体许可行为](条文补录901.lean#L363) · [第 32 条 · 比例下限](条文补录101.lean#L314) · [第 33 条 · 责任转致核对](条文补录3301.lean#L12) · [第 34 条 · 倍数罚款](条文补录101.lean#L332) · [第 35 条 · 倍数罚款](条文补录101.lean#L346) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L286) · [37](山西省促进科技成果转化条例.lean#L40) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 39 条 · 何时开始施行](条文补录001.lean#L810) |
| [山西省促进雁门关农牧交错带发展条例](原文/山西省促进雁门关农牧交错带发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和事项](条文补录301.lean#L353) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 义务](行为规范002.lean#L830) · [第 6 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 7 条 · 义务](行为规范002.lean#L834) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L87) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 11 条 · 义务](行为规范002.lean#L838) · [第 12 条 · 分句条件义务](条文补录601.lean#L339) · [第 13 条 · 义务](行为规范002.lean#L842) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [15](山西省促进雁门关农牧交错带发展条例.lean#L11) · [第 16 条 · 决定审批主体](条文补录2201.lean#L298) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 18 条 · 分句条件禁止](条文补录601.lean#L352) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 20 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 21 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 22 条 · 义务](行为规范002.lean#L846) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 24 条 · 并列三项任务](条文补录1101.lean#L169) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 26 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 28 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 30 条 · 并列两项任务](条文补录1101.lean#L182) · [31](山西省促进雁门关农牧交错带发展条例.lean#L27) · [第 32 条 · 并列两项任务](条文补录1101.lean#L195) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 34 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 35 条 · 农机通行费免缴范围](条文补录36901.lean#L7) · [第 36 条 · 主体许可行为](条文补录901.lean#L376) · [第 37 条 · 法律行政法规转致](条文补录1001.lean#L312) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 39 条 · 罚款区间](条文补录001.lean#L823) · [第 40 条 · 罚款区间](数值规则.lean#L214) · [第 41 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 42 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 43 条 · 何时开始施行](条文补录001.lean#L836) |
| [山西省保障和促进县域医疗卫生一体化办法](原文/山西省保障和促进县域医疗卫生一体化办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 4 条 · 直接负责事项](条文补录801.lean#L221) · [第 5 条 · 鼓励事项](条文补录1501.lean#L222) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 8 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 9 条 · 明示途径核对](条文补录2701.lean#L90) · [第 10 条 · 制定文件](条文补录1601.lean#L181) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 12 条 · 鼓励事项](条文补录1501.lean#L236) · [第 13 条 · 鼓励事项](条文补录1501.lean#L250) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 15 条 · 数量下限](条文补录101.lean#L360) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 18 条 · 义务](行为规范002.lean#L853) · [第 19 条 · 义务](行为规范002.lean#L857) · [第 20 条 · 义务](行为规范002.lean#L861) · [第 21 条 · 并列三项任务](条文补录1101.lean#L208) · [第 22 条 · 县级以上职责](条文补录701.lean#L235) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [24](山西省保障和促进县域医疗卫生一体化办法.lean#L11) · [第 25 条 · 县级以上职责](条文补录701.lean#L248) · [26](山西省保障和促进县域医疗卫生一体化办法.lean#L33) · [第 27 条 · 义务](行为规范002.lean#L865) · [第 28 条 · 健全或完善事项](条文补录1601.lean#L194) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 30 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 31 条 · 义务](行为规范002.lean#L869) · [第 32 条 · 何时开始施行](条文补录001.lean#L849) |
| [山西省信息化促进条例](原文/山西省信息化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd) | 52 | [第 1 条 · 制定目的与概括依据核对](条文补录14203.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L369) · [第 3 条 · 义务](行为规范002.lean#L876) · [第 4 条 · 职责分配中的具体承办事项](条文补录21501.lean#L31) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 6 条 · 义务](行为规范002.lean#L880) · [第 7 条 · 义务](行为规范002.lean#L884) · [第 8 条 · 义务](行为规范002.lean#L888) · [第 9 条 · 普遍禁止](条文补录701.lean#L261) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L117) · [13](山西省信息化促进条例.lean#L11) · [第 14 条 · 数量下限](条文补录101.lean#L372) · [第 15 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 16 条 · 义务](行为规范002.lean#L892) · [第 17 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [第 18 条 · 义务](行为规范002.lean#L896) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 20 条 · 主体权利行使](条文补录901.lean#L389) · [第 21 条 · 义务](行为规范002.lean#L900) · [第 22 条 · 义务](行为规范002.lean#L904) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 24 条 · 鼓励事项](条文补录1501.lean#L278) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 26 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 27 条 · 义务](行为规范002.lean#L908) · [第 28 条 · 会同机构与办理环节](条文补录7501.lean#L71) · [第 29 条 · 义务](行为规范002.lean#L912) · [第 30 条 · 义务](行为规范002.lean#L916) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 32 条 · 义务](行为规范002.lean#L920) · [第 33 条 · 义务](行为规范002.lean#L924) · [第 34 条 · 义务](行为规范002.lean#L928) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 37 条 · 义务](行为规范002.lean#L932) · [第 38 条 · 义务](行为规范002.lean#L936) · [第 39 条 · 义务](行为规范002.lean#L940) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 42 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 43 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L365) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 46 条 · 义务](行为规范002.lean#L944) · [第 47 条 · 法律行政法规转致](条文补录1001.lean#L325) · [第 48 条 · 倍数罚款](条文补录101.lean#L384) · [49](山西省信息化促进条例.lean#L30) · [第 50 条 · 罚款区间](数值规则.lean#L227) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 52 条 · 何时开始施行](条文补录14202.lean#L219) |
| [山西省全民阅读促进条例](原文/山西省全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 3 条 · 直接负责事项](条文补录801.lean#L236) · [第 4 条 · 鼓励事项](条文补录1501.lean#L292) · [第 5 条 · 义务](行为规范002.lean#L951) · [第 6 条 · 义务](行为规范002.lean#L955) · [第 7 条 · 义务](行为规范002.lean#L959) · [第 8 条 · 义务](行为规范002.lean#L963) · [第 9 条 · 健全或完善事项](条文补录1601.lean#L259) · [10](山西省全民阅读促进条例.lean#L11) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 14 条 · 义务](行为规范002.lean#L967) · [第 15 条 · 义务](行为规范002.lean#L971) · [第 16 条 · 义务](行为规范002.lean#L975) · [17](山西省全民阅读促进条例.lean#L29) · [第 18 条 · 义务](行为规范002.lean#L979) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 21 条 · 义务](行为规范002.lean#L983) · [第 22 条 · 义务](行为规范002.lean#L987) · [第 23 条 · 可选行为记录](条文补录9901.lean#L145) · [第 24 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 28 条 · 义务](行为规范002.lean#L991) · [第 29 条 · 许可条件与方式](条文补录2101.lean#L259) · [第 30 条 · 义务](行为规范002.lean#L995) · [第 31 条 · 鼓励事项](条文补录1501.lean#L306) · [第 32 条 · 义务](行为规范002.lean#L999) · [第 33 条 · 何时开始施行](条文补录001.lean#L862) |
| [山西省公共图书馆条例](原文/山西省公共图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域和事项](条文补录301.lean#L385) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 4 条 · 义务](行为规范002.lean#L1006) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 义务](行为规范002.lean#L1010) · [第 7 条 · 义务](行为规范002.lean#L1014) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L177) · [第 10 条 · 义务](行为规范002.lean#L1018) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 12 条 · 条件义务](条文补录401.lean#L405) · [第 13 条 · 义务](行为规范002.lean#L1022) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 16 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L272) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 19 条 · 期限余量](数值规则.lean#L240) · [第 20 条 · 各级职责](条文补录701.lean#L274) · [第 21 条 · 分句条件义务](条文补录601.lean#L378) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L363) · [25](山西省公共图书馆条例.lean#L11) · [第 26 条 · 义务](行为规范002.lean#L1026) · [第 27 条 · 主体许可行为](条文补录901.lean#L402) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 29 条 · 逐项履行核对](条文补录4301.lean#L172) · [第 30 条 · 数量下限](条文补录101.lean#L398) · [第 31 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 32 条 · 鼓励事项](条文补录1501.lean#L320) · [33](山西省公共图书馆条例.lean#L42) · [第 34 条 · 县级以上职责](条文补录701.lean#L287) · [第 35 条 · 义务](行为规范002.lean#L1030) · [第 36 条 · 义务](行为规范002.lean#L1034) · [第 37 条 · 义务](行为规范002.lean#L1038) · [第 38 条 · 鼓励事项](条文补录1501.lean#L334) · [第 39 条 · 分项义务](条文补录301.lean#L401) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L351) · [第 42 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L65) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 45 条 · 何时开始施行](条文补录001.lean#L875) |
| [山西省公共文化服务保障条例](原文/山西省公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L420) · [3](山西省公共文化服务保障条例.lean#L11) · [第 4 条 · 义务](行为规范002.lean#L1045) · [第 5 条 · 职责分工事项](条文补录801.lean#L266) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [7](山西省公共文化服务保障条例.lean#L26) · [第 8 条 · 禁止](行为规范002.lean#L1049) · [第 9 条 · 条件义务](条文补录401.lean#L418) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 11 条 · 统筹推进职责核对](条文补录2801.lean#L195) · [第 12 条 · 义务](行为规范002.lean#L1053) · [第 13 条 · 义务](行为规范002.lean#L1057) · [第 14 条 · 义务](行为规范002.lean#L1061) · [第 15 条 · 数量下限](条文补录101.lean#L415) · [第 16 条 · 并列行为核对](条文补录2301.lean#L110) · [第 17 条 · 义务](行为规范002.lean#L1065) · [第 18 条 · 义务](行为规范002.lean#L1069) · [第 19 条 · 加强工作](条文补录1701.lean#L103) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 21 条 · 县级以上职责](条文补录701.lean#L300) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 23 条 · 义务](行为规范002.lean#L1073) · [第 24 条 · 义务](行为规范002.lean#L1077) · [第 25 条 · 义务](行为规范002.lean#L1081) · [第 26 条 · 义务](行为规范002.lean#L1085) · [第 27 条 · 义务](行为规范002.lean#L1089) · [第 28 条 · 义务](行为规范002.lean#L1093) · [第 29 条 · 主体许可行为](条文补录901.lean#L415) · [第 30 条 · 义务](行为规范002.lean#L1097) · [第 31 条 · 义务](行为规范002.lean#L1101) · [第 32 条 · 义务](行为规范002.lean#L1105) · [第 33 条 · 义务](行为规范002.lean#L1109) · [第 34 条 · 法律行政法规转致](条文补录1001.lean#L390) · [第 35 条 · 倍数罚款](条文补录101.lean#L428) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 37 条 · 何时开始施行](条文补录001.lean#L888) |
| [山西省公路条例](原文/山西省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [3](山西省公路条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 7 条 · 规划方案核对](条文补录1401.lean#L143) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 10 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 11 条 · 义务](行为规范003.lean#L12) · [第 12 条 · 阶段义务](条文补录501.lean#L249) · [第 13 条 · 期限余量](数值规则.lean#L254) · [第 14 条 · 条件义务](条文补录401.lean#L431) · [第 15 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 17 条 · 义务](行为规范003.lean#L16) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 19 条 · 阶段义务](条文补录501.lean#L262) · [第 20 条 · 义务](行为规范003.lean#L20) · [第 21 条 · 阶段义务](条文补录501.lean#L275) · [第 22 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 23 条 · 规定要求核对](条文补录1401.lean#L156) · [第 24 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L62) · [第 25 条 · 条件义务](条文补录401.lean#L444) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 27 条 · 普遍禁止](条文补录701.lean#L313) · [第 28 条 · 义务与禁止](条文补录601.lean#L391) · [第 29 条 · 阶段义务](条文补录501.lean#L288) · [第 30 条 · 并列义务](条文补录401.lean#L457) · [31](山西省公路条例.lean#L28) · [第 32 条 · 加强工作](条文补录1701.lean#L116) · [第 33 条 · 义务](行为规范003.lean#L24) · [第 34 条 · 层级职责核对](条文补录4701.lean#L88) · [第 35 条 · 适用语境与禁止行为](条文补录13801.lean#L62) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 37 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 38 条 · 一致关系核对](条文补录2701.lean#L142) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 40 条 · 条件义务](条文补录401.lean#L470) · [第 41 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 42 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 43 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 44 条 · 日数余量](条文补录001.lean#L901) · [第 45 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 46 条 · 条件义务](条文补录401.lean#L483) · [第 47 条 · 义务](行为规范003.lean#L28) · [第 48 条 · 并列义务](条文补录401.lean#L496) · [第 49 条 · 并列义务](条文补录401.lean#L509) · [第 50 条 · 义务](行为规范003.lean#L32) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 52 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 53 条 · 主体许可行为](条文补录901.lean#L428) · [第 54 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 55 条 · 条件下的义务与禁止](条文补录601.lean#L404) · [第 56 条 · 可选行为中的两个分支](条文补录11801.lean#L12) · [第 57 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L154) · [第 58 条 · 罚款区间](条文补录001.lean#L915) · [第 59 条 · 罚款区间](条文补录001.lean#L928) · [第 60 条 · 罚款区间](条文补录001.lean#L941) · [第 61 条 · 罚款区间](条文补录001.lean#L954) · [第 62 条 · 罚款区间](条文补录001.lean#L969) · [第 63 条 · 责令停止事项核对](条文补录15002.lean#L11) · [第 64 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 65 条 · 罚款区间](条文补录001.lean#L982) · [第 66 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 67 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 68 条 · 何时开始施行](条文补录14202.lean#L233) |
| [山西省军事设施保护条例](原文/山西省军事设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192f4db2a3677ee) | 28 | [第 1 条 · 所引规范类别与依据范围](条文补录32004.lean#L24) · [第 2 条 · 地域和事项](条文补录301.lean#L436) · [第 3 条 · 协作与治理中的角色分配](条文补录34501.lean#L9) · [第 4 条 · 地方机关的辖区与机构类别](条文补录32008.lean#L25) · [5](山西省军事设施保护条例.lean#L11) · [第 6 条 · 地方机关的辖区与机构类别](条文补录32008.lean#L41) · [第 7 条 · 义务](行为规范003.lean#L39) · [8](山西省军事设施保护条例.lean#L30) · [第 9 条 · 同一事项的多项并列要求](条文补录32010.lean#L8) · [第 10 条 · 条文明列的对象与对应事项](条文补录46401.lean#L41) · [第 11 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L28) · [第 12 条 · 义务](行为规范003.lean#L43) · [第 13 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L39) · [第 14 条 · 所引规范类别与依据范围](条文补录32004.lean#L39) · [第 15 条 · 针对授权或禁止的依据核验](条文补录32006.lean#L9) · [第 16 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L48) · [第 17 条 · 针对授权或禁止的依据核验](条文补录32006.lean#L24) · [第 18 条 · 针对授权或禁止的依据核验](条文补录32006.lean#L39) · [第 19 条 · 分项核对（通知义务缺项）](条文补录46402.lean#L7) · [第 20 条 · 分项核对（属地报告缺项）](条文补录47101.lean#L7) · [第 21 条 · 许可、同意及未获批准的前提](条文补录36801.lean#L9) · [第 22 条 · 地方程序中的时间与方式要求](条文补录32007.lean#L51) · [第 23 条 · 县级以上机关的属地与职能](条文补录32011.lean#L9) · [第 24 条 · 上下级机关和本级机构的对应](条文补录36302.lean#L11) · [第 25 条 · 地方机关的辖区与机构类别](条文补录32008.lean#L57) · [第 26 条 · 法律行政法规转致](条文补录1001.lean#L416) · [第 27 条 · 明示责任条件和处理类别](条文补录32301.lean#L8) · [第 28 条 · 何时开始施行](条文补录001.lean#L995) |
| [山西省农业机械化条例](原文/山西省农业机械化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807802e4955) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 3 条 · 义务](行为规范003.lean#L50) · [第 4 条 · 直接负责事项](条文补录801.lean#L296) · [第 5 条 · 义务](行为规范003.lean#L54) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 7 条 · 义务](行为规范003.lean#L58) · [第 8 条 · 义务](行为规范003.lean#L62) · [第 9 条 · 义务](行为规范003.lean#L66) · [第 10 条 · 并列义务](条文补录401.lean#L522) · [第 11 条 · 义务](行为规范003.lean#L70) · [第 12 条 · 并列行为核对](条文补录2301.lean#L124) · [第 13 条 · 县级以上职责](条文补录701.lean#L326) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [15](山西省农业机械化条例.lean#L11) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 17 条 · 义务](行为规范003.lean#L74) · [第 18 条 · 义务](行为规范003.lean#L78) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 20 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 21 条 · 义务](行为规范003.lean#L82) · [第 22 条 · 县级以上职责](条文补录701.lean#L339) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 24 条 · 鼓励事项](条文补录1501.lean#L348) · [第 25 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 26 条 · 义务](行为规范003.lean#L86) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 28 条 · 义务](行为规范003.lean#L90) · [第 29 条 · 义务](行为规范003.lean#L94) · [第 30 条 · 义务](行为规范003.lean#L98) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L192) · [第 32 条 · 许可条件与方式](条文补录2101.lean#L298) · [第 33 条 · 义务](行为规范003.lean#L102) · [第 34 条 · 义务](行为规范003.lean#L106) · [第 35 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 36 条 · 期限余量](数值规则.lean#L269) · [第 37 条 · 明示必要前提与行为顺序](条文补录23301.lean#L24) · [第 38 条 · 条件禁止](条文补录401.lean#L535) · [第 39 条 · 义务](行为规范003.lean#L110) · [40](山西省农业机械化条例.lean#L26) · [第 41 条 · 罚款区间](条文补录001.lean#L1008) · [第 42 条 · 罚款区间](条文补录001.lean#L1021) · [第 43 条 · 罚款区间](条文补录001.lean#L1034) · [第 44 条 · 履职行为行政处分核对](条文补录3401.lean#L82) · [第 45 条 · 何时开始施行](条文补录14202.lean#L247) |
| [山西省农产品质量安全条例](原文/山西省农产品质量安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L452) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 4 条 · 并列三项任务](条文补录1101.lean#L221) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 县级以上职责](条文补录701.lean#L352) · [第 7 条 · 义务](行为规范003.lean#L117) · [第 8 条 · 义务](行为规范003.lean#L121) · [第 9 条 · 义务](行为规范003.lean#L125) · [第 10 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L102) · [第 11 条 · 义务](行为规范003.lean#L129) · [12](山西省农产品质量安全条例.lean#L11) · [第 13 条 · 报批后两项程序核对](条文补录4501.lean#L64) · [第 14 条 · 及时办理](条文补录1201.lean#L156) · [第 15 条 · 普遍禁止](条文补录701.lean#L365) · [16](山西省农产品质量安全条例.lean#L40) · [第 17 条 · 加强工作](条文补录1701.lean#L129) · [第 18 条 · 数量下限](条文补录101.lean#L445) · [第 19 条 · 层级履行核对](条文补录4701.lean#L103) · [第 20 条 · 县级以上职责](条文补录701.lean#L378) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 22 条 · 义务](行为规范003.lean#L133) · [第 23 条 · 禁止行为](条文补录001.lean#L1047) · [第 24 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 25 条 · 及时办理](条文补录1201.lean#L169) · [第 26 条 · 条件义务](条文补录401.lean#L548) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 29 条 · 分句条件禁止](条文补录601.lean#L417) · [第 30 条 · 分句条件义务](条文补录601.lean#L430) · [第 31 条 · 立即办理](条文补录1201.lean#L195) · [第 32 条 · 义务](行为规范003.lean#L137) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 34 条 · 县级以上职责](条文补录701.lean#L391) · [第 35 条 · 期限余量](数值规则.lean#L284) · [第 36 条 · 义务](行为规范003.lean#L141) · [第 37 条 · 立即办理](条文补录1201.lean#L208) · [第 38 条 · 县级以上职责](条文补录701.lean#L404) · [第 39 条 · 条件义务](条文补录401.lean#L561) · [第 40 条 · 义务](行为规范003.lean#L145) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L429) · [第 42 条 · 罚款区间](条文补录001.lean#L1066) · [第 43 条 · 罚款区间](条文补录001.lean#L1081) · [第 44 条 · 罚款区间](条文补录001.lean#L1094) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 46 条 · 何时开始施行](条文补录001.lean#L1109) |
| [山西省农作物种子条例](原文/山西省农作物种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da) | 46 | [第 1 条 · 首条整组目的和明示背景核对](条文补录15003.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L468) · [第 3 条 · 义务](行为规范003.lean#L152) · [第 4 条 · 义务](行为规范003.lean#L156) · [第 5 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L41) · [第 6 条 · 义务](行为规范003.lean#L160) · [第 7 条 · 条件义务](条文补录401.lean#L574) · [第 8 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L216) · [第 10 条 · 义务](行为规范003.lean#L164) · [第 11 条 · 办理行为及其法定或书面要求](条文补录36401.lean#L48) · [第 12 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L7) · [第 13 条 · 分句条件禁止](条文补录601.lean#L443) · [第 14 条 · 全部条件](条文补录001.lean#L1122) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [17](山西省农作物种子条例.lean#L11) · [第 18 条 · 前件合读与选择办理](条文补录15301.lean#L209) · [第 19 条 · 任一情形](条文补录001.lean#L1141) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 21 条 · 条件下的两项禁止](条文补录601.lean#L456) · [第 22 条 · 制定编制主体](条文补录2201.lean#L311) · [第 23 条 · 办理管理主体](条文补录2201.lean#L324) · [第 24 条 · 列举情形之一](条文补录301.lean#L485) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 26 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 28 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L83) · [29](山西省农作物种子条例.lean#L24) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 31 条 · 义务](行为规范003.lean#L168) · [第 32 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L79) · [第 33 条 · 义务](行为规范003.lean#L172) · [第 34 条 · 义务](行为规范003.lean#L176) · [第 35 条 · 义务](行为规范003.lean#L180) · [第 36 条 · 义务](行为规范003.lean#L184) · [第 37 条 · 义务](行为规范003.lean#L188) · [第 38 条 · 义务](行为规范003.lean#L192) · [第 39 条 · 义务](行为规范003.lean#L196) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L455) · [第 41 条 · 罚款区间](数值规则.lean#L300) · [第 42 条 · 罚款区间](条文补录001.lean#L1158) · [第 43 条 · 罚款区间](条文补录001.lean#L1171) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 45 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 46 条 · 何时开始施行](条文补录14202.lean#L261) |
| [山西省农民专业合作社条例](原文/山西省农民专业合作社条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac) | 32 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L46) · [第 2 条 · 地域和事项](条文补录301.lean#L507) · [第 3 条 · 义务](行为规范001.lean#L357) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [第 5 条 · 两项禁止](条文补录601.lean#L469) · [6](山西省农民专业合作社条例.lean#L11) · [第 7 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 8 条 · 条件义务](条文补录401.lean#L587) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L207) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L350) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 13 条 · 在字限定与同案行为核对](条文补录14201.lean#L56) · [第 14 条 · 义务](行为规范001.lean#L361) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L101) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L233) · [第 17 条 · 可选委托记录](条文补录9901.lean#L164) · [第 18 条 · 义务](行为规范001.lean#L365) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 20 条 · 明示规范层次和符合性](条文补录34601.lean#L10) · [第 21 条 · 农机通行费免缴范围](条文补录36901.lean#L22) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 23 条 · 义务](行为规范001.lean#L369) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 25 条 · 义务](行为规范001.lean#L373) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 27 条 · 鼓励事项](条文补录1501.lean#L362) · [第 28 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 29 条 · 条件或办理时点对应的完整前件与排除分支](条文补录17401.lean#L45) · [第 30 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [31](山西省农民专业合作社条例.lean#L33) · [第 32 条 · 何时开始施行](条文补录14202.lean#L275) |
| [山西省农民工权益保护条例](原文/山西省农民工权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 义务](行为规范003.lean#L203) · [第 4 条 · 可选议事与提交程序](条文补录3101.lean#L334) · [第 5 条 · 禁止](行为规范003.lean#L207) · [第 6 条 · 条件权利行使](条文补录901.lean#L441) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 8 条 · 义务](行为规范003.lean#L211) · [第 9 条 · 并列禁止记录核对](条文补录10101.lean#L52) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 11 条 · 数量上限](条文补录101.lean#L462) · [第 12 条 · 义务](行为规范003.lean#L215) · [第 13 条 · 并列义务](条文补录401.lean#L600) · [第 14 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L119) · [16](山西省农民工权益保护条例.lean#L11) · [第 17 条 · 义务与禁止](条文补录601.lean#L482) · [第 18 条 · 义务](行为规范003.lean#L219) · [第 19 条 · 义务](行为规范003.lean#L223) · [第 20 条 · 义务](行为规范003.lean#L227) · [第 21 条 · 禁止](行为规范003.lean#L231) · [第 22 条 · 各级职责](条文补录701.lean#L417) · [第 23 条 · 义务](行为规范003.lean#L235) · [第 24 条 · 义务](行为规范003.lean#L239) · [第 25 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L96) · [第 26 条 · 完整引文语境下的行使权利](条文补录17801.lean#L11) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 28 条 · 义务](行为规范003.lean#L243) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 30 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 31 条 · 义务](行为规范003.lean#L247) · [第 32 条 · 义务](行为规范003.lean#L251) · [第 33 条 · 义务](行为规范003.lean#L255) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L221) · [35](山西省农民工权益保护条例.lean#L36) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 37 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L46) · [第 38 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 39 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L101) · [第 40 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [第 41 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 42 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L172) · [第 43 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L113) · [第 44 条 · 罚款区间](数值规则.lean#L313) · [第 45 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L64) · [第 46 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L45) · [第 47 条 · 何时开始施行](条文补录14202.lean#L289) |
| [山西省创新驱动高质量发展条例](原文/山西省创新驱动高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780fef7c482abb) | 53 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L461) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 3 条 · 义务](行为规范003.lean#L262) · [第 4 条 · 义务](行为规范003.lean#L266) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 义务](行为规范003.lean#L270) · [第 7 条 · 义务](行为规范003.lean#L274) · [第 8 条 · 义务](行为规范003.lean#L278) · [9](山西省创新驱动高质量发展条例.lean#L11) · [第 10 条 · 义务](行为规范003.lean#L282) · [第 11 条 · 义务](行为规范003.lean#L286) · [第 12 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L311) · [第 14 条 · 主体许可行为](条文补录901.lean#L454) · [第 15 条 · 义务](行为规范003.lean#L290) · [第 16 条 · 义务](行为规范003.lean#L294) · [第 17 条 · 可选事项正反记录核对](条文补录9701.lean#L232) · [第 18 条 · 并列两项任务](条文补录1101.lean#L234) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 21 条 · 义务](行为规范003.lean#L298) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L142) · [第 23 条 · 层级履行核对](条文补录4701.lean#L118) · [第 24 条 · 义务](行为规范003.lean#L302) · [第 25 条 · 义务](行为规范003.lean#L306) · [第 26 条 · 并列两项任务](条文补录1101.lean#L247) · [第 27 条 · 义务](行为规范003.lean#L310) · [第 28 条 · 义务](行为规范003.lean#L314) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 30 条 · 义务](行为规范003.lean#L318) · [第 31 条 · 义务](行为规范003.lean#L322) · [第 32 条 · 鼓励事项](条文补录1501.lean#L376) · [第 33 条 · 支持职责核对](条文补录2801.lean#L221) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 35 条 · 义务](行为规范003.lean#L326) · [第 36 条 · 主体许可行为](条文补录901.lean#L467) · [第 37 条 · 义务](行为规范003.lean#L330) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 39 条 · 义务](行为规范003.lean#L334) · [第 40 条 · 事后授权分支核对](条文补录3701.lean#L110) · [第 41 条 · 义务](行为规范003.lean#L338) · [42](山西省创新驱动高质量发展条例.lean#L27) · [第 43 条 · 主体许可行为](条文补录901.lean#L480) · [第 44 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 45 条 · 适用语境与履行义务](条文补录14818.lean#L11) · [第 46 条 · 义务](行为规范003.lean#L342) · [第 47 条 · 义务](行为规范003.lean#L346) · [第 48 条 · 义务](行为规范003.lean#L350) · [第 49 条 · 义务](行为规范003.lean#L354) · [第 50 条 · 层级履行核对](条文补录4701.lean#L133) · [第 51 条 · 义务](行为规范003.lean#L358) · [第 52 条 · 义务](行为规范003.lean#L362) · [第 53 条 · 何时开始施行](条文补录001.lean#L1184) |
| [山西省制造业高质量发展促进条例](原文/山西省制造业高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 义务](行为规范003.lean#L369) · [第 5 条 · 直接负责事项](条文补录801.lean#L341) · [第 6 条 · 义务](行为规范003.lean#L373) · [第 7 条 · 义务](行为规范003.lean#L377) · [第 8 条 · 义务](行为规范003.lean#L381) · [第 9 条 · 义务](行为规范003.lean#L385) · [第 10 条 · 义务](行为规范003.lean#L389) · [第 11 条 · 义务](行为规范003.lean#L393) · [第 12 条 · 义务](行为规范003.lean#L397) · [第 13 条 · 义务](行为规范003.lean#L401) · [第 14 条 · 义务](行为规范003.lean#L405) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L447) · [17](山西省制造业高质量发展促进条例.lean#L11) · [第 18 条 · 义务](行为规范003.lean#L409) · [第 19 条 · 义务](行为规范003.lean#L413) · [第 20 条 · 义务](行为规范003.lean#L417) · [第 21 条 · 义务](行为规范003.lean#L421) · [第 22 条 · 义务](行为规范003.lean#L425) · [第 23 条 · 鼓励事项](条文补录1501.lean#L390) · [第 24 条 · 并列四项任务](条文补录1101.lean#L260) · [第 25 条 · 义务](行为规范003.lean#L429) · [第 26 条 · 义务](行为规范003.lean#L433) · [第 27 条 · 义务](行为规范003.lean#L437) · [第 28 条 · 支持职责核对](条文补录2801.lean#L234) · [第 29 条 · 义务](行为规范003.lean#L441) · [第 30 条 · 义务](行为规范003.lean#L445) · [第 31 条 · 义务](行为规范003.lean#L449) · [32](山西省制造业高质量发展促进条例.lean#L46) · [第 33 条 · 义务](行为规范003.lean#L453) · [第 34 条 · 义务](行为规范003.lean#L457) · [第 35 条 · 县级以上职责](条文补录701.lean#L430) · [第 36 条 · 义务](行为规范003.lean#L461) · [第 37 条 · 义务](行为规范003.lean#L465) · [第 38 条 · 鼓励事项](条文补录1501.lean#L404) · [第 39 条 · 义务](行为规范003.lean#L469) · [第 40 条 · 分句条件义务](条文补录601.lean#L495) · [第 41 条 · 义务](行为规范003.lean#L473) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 43 条 · 何时开始施行](条文补录001.lean#L1197) |
| [山西省动物防疫条例](原文/山西省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49e821b57940) | 34 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L523) · [第 3 条 · 地方工作方针中的主次和定位](条文补录34502.lean#L9) · [第 4 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L72) · [5](山西省动物防疫条例.lean#L11) · [第 6 条 · 义务](行为规范003.lean#L480) · [第 7 条 · 所引规范类别与依据范围](条文补录31701.lean#L39) · [第 8 条 · 义务](行为规范003.lean#L484) · [第 9 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L10) · [第 10 条 · 阶段义务](条文补录501.lean#L301) · [第 11 条 · 条件禁止](条文补录401.lean#L613) · [第 12 条 · 种用乳用动物交易的检测禁令](条文补录43301.lean#L7) · [第 13 条 · 向特定机关报告或申请](条文补录29201.lean#L62) · [第 14 条 · 提前量](条文补录101.lean#L475) · [第 15 条 · 所在地适用对象与文件或任务的关系](条文补录43201.lean#L7) · [第 16 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 17 条 · 数量下限](条文补录101.lean#L488) · [第 18 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L68) · [第 19 条 · 数量下限](条文补录101.lean#L501) · [第 20 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 21 条 · 义务](行为规范003.lean#L488) · [第 22 条 · 数量下限](条文补录101.lean#L513) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 24 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L66) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 26 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L103) · [第 27 条 · 列举情形之一](条文补录301.lean#L539) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L29) · [29](山西省动物防疫条例.lean#L39) · [第 30 条 · 罚款区间](数值规则.lean#L326) · [第 31 条 · 罚款区间](条文补录001.lean#L1210) · [第 32 条 · 罚款区间](条文补录001.lean#L1223) · [第 33 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L9) · [第 34 条 · 何时开始施行](条文补录18101.lean#L31) |
| [山西省劳动合同条例](原文/山西省劳动合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd1c383e21) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 3 条 · 直接负责事项](条文补录801.lean#L356) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 5 条 · 义务](行为规范003.lean#L495) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L70) · [7](山西省劳动合同条例.lean#L11) · [第 8 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 9 条 · 可选办理方式](条文补录3101.lean#L348) · [第 10 条 · 所引规范类别与依据范围](条文补录31701.lean#L54) · [第 11 条 · 前件和对应事项之事实前提](条文补录19501.lean#L206) · [第 12 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 13 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L30) · [第 14 条 · 数量下限](条文补录101.lean#L527) · [第 15 条 · 可选办理方式](条文补录3101.lean#L362) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 17 条 · 条件义务](条文补录401.lean#L626) · [第 18 条 · 义务](行为规范003.lean#L499) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L224) · [第 20 条 · 数量下限](条文补录101.lean#L538) · [第 21 条 · 义务和禁令分句分别核对](条文补录14820.lean#L12) · [第 22 条 · 义务](行为规范003.lean#L503) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L324) · [24](山西省劳动合同条例.lean#L37) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 26 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 27 条 · 劳动合同期满终止时点](条文补录38401.lean#L6) · [第 28 条 · 提前量](条文补录101.lean#L550) · [第 29 条 · 单独分句中的履行义务](条文补录16401.lean#L155) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 31 条 · 办理场合与履行记录](条文补录10701.lean#L246) · [第 32 条 · 日数余量](条文补录001.lean#L1236) · [第 33 条 · 义务和义务分句分别核对](条文补录10301.lean#L108) · [第 34 条 · 义务](行为规范003.lean#L507) · [第 35 条 · 期限余量](数值规则.lean#L339) · [第 36 条 · 可选办理方式](条文补录3101.lean#L376) · [第 37 条 · 前件和对应事项之事实前提](条文补录19501.lean#L242) · [第 38 条 · 年满周岁](条文补录101.lean#L573) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 40 条 · 本项后果与明列前提下的赔偿和致损归属核对](条文补录19301.lean#L82) · [第 41 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L62) · [第 42 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 43 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L190) · [第 44 条 · 何时开始施行](条文补录14202.lean#L303) |
| [山西省历史文化名城名镇名村保护条例](原文/山西省历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和事项](条文补录301.lean#L558) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 村居委员会职责](条文补录701.lean#L443) · [第 5 条 · 职责分工事项](条文补录801.lean#L371) · [第 6 条 · 县级以上职责](条文补录701.lean#L456) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 8 条 · 义务](行为规范003.lean#L514) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L222) · [第 10 条 · 全部条件](条文补录001.lean#L1250) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 12 条 · 分项义务](条文补录301.lean#L574) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [14](山西省历史文化名城名镇名村保护条例.lean#L11) · [第 15 条 · 列举条件择一核对](条文补录4201.lean#L109) · [第 16 条 · 主体许可行为](条文补录901.lean#L493) · [第 17 条 · 决定审批主体](条文补录2201.lean#L337) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L237) · [第 19 条 · 分句条件义务](条文补录601.lean#L508) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L337) · [23](山西省历史文化名城名镇名村保护条例.lean#L29) · [第 24 条 · 阶段义务](条文补录501.lean#L314) · [第 25 条 · 列举情形之一](条文补录301.lean#L595) · [第 26 条 · 义务](行为规范003.lean#L518) · [第 27 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 29 条 · 县级以上职责](条文补录701.lean#L469) · [第 30 条 · 会同分工核对](条文补录4401.lean#L12) · [第 31 条 · 向字限定与同案行为核对](条文补录14201.lean#L71) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 33 条 · 限定方式与选择办理](条文补录13801.lean#L96) · [第 34 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 35 条 · 分项义务](条文补录301.lean#L616) · [第 36 条 · 逐项禁令核对](条文补录4301.lean#L188) · [第 37 条 · 逐项禁令核对](条文补录4301.lean#L204) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 39 条 · 条件义务](条文补录401.lean#L639) · [第 40 条 · 义务](行为规范003.lean#L522) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L247) · [第 42 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 43 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 45 条 · 义务](行为规范003.lean#L526) · [第 46 条 · 义务](行为规范003.lean#L530) · [第 47 条 · 组织活动](条文补录1701.lean#L142) · [第 48 条 · 义务](行为规范003.lean#L534) · [第 49 条 · 主体权利行使](条文补录901.lean#L506) · [第 50 条 · 法律行政法规转致](条文补录1001.lean#L494) · [第 51 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 52 条 · 罚款区间](数值规则.lean#L352) · [第 53 条 · 参照执行与事项核对](条文补录8501.lean#L123) · [第 54 条 · 何时开始施行](条文补录001.lean#L1266) |
| [山西省反不正当竞争条例](原文/山西省反不正当竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f63cbc5f4e82) | 20 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L637) · [第 3 条 · 义务和禁令分句分别核对](条文补录10301.lean#L124) · [第 4 条 · 义务](行为规范003.lean#L541) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L482) · [第 7 条 · 义务](行为规范003.lean#L545) · [第 8 条 · 义务](行为规范003.lean#L549) · [第 9 条 · 并列五项任务](条文补录1101.lean#L273) · [第 10 条 · 条件义务](条文补录401.lean#L652) · [11](山西省反不正当竞争条例.lean#L11) · [第 12 条 · 条件义务](条文补录401.lean#L665) · [第 13 条 · 条件义务](条文补录401.lean#L678) · [第 14 条 · 义务](行为规范003.lean#L553) · [第 15 条 · 义务](行为规范003.lean#L557) · [第 16 条 · 条件义务](条文补录401.lean#L691) · [第 17 条 · 义务](行为规范003.lean#L561) · [18](山西省反不正当竞争条例.lean#L47) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 20 条 · 何时开始施行](条文补录001.lean#L1279) |
| [山西省各级人民代表大会常务委员会专题询问办法](原文/山西省各级人民代表大会常务委员会专题询问办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edff742dc2) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 3 条 · 义务限定核对·所涉对象](条文补录10001.lean#L54) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 5 条 · 分期最低次数核对](条文补录5701.lean#L53) · [第 6 条 · 义务](行为规范003.lean#L568) · [第 7 条 · 义务](行为规范003.lean#L572) · [第 8 条 · 义务](行为规范003.lean#L576) · [第 9 条 · 可选委托、授权及邀请](条文补录3101.lean#L390) · [10](山西省各级人民代表大会常务委员会专题询问办法.lean#L11) · [11](山西省各级人民代表大会常务委员会专题询问办法.lean#L40) · [第 12 条 · 日数余量](条文补录001.lean#L1292) · [第 13 条 · 期限余量](数值规则.lean#L365) · [第 14 条 · 义务](行为规范003.lean#L580) · [第 15 条 · 义务限定核对·用途限定](条文补录10001.lean#L75) · [第 16 条 · 机构身份与应办事项记录](条文补录14810.lean#L10) |
| [山西省各级人民代表大会常务委员会监督司法工作办法](原文/山西省各级人民代表大会常务委员会监督司法工作办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L265) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 6 条 · 及时办理](条文补录1201.lean#L247) · [第 7 条 · 按项核对可选方式](条文补录9301.lean#L250) · [8](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L11) · [9](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L26) · [第 10 条 · 可选办理方式](条文补录3101.lean#L404) · [11](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L43) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L363) · [第 13 条 · 并列行为核对](条文补录2301.lean#L138) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L376) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L389) · [18](山西省各级人民代表大会常务委员会监督司法工作办法.lean#L61) · [第 19 条 · 可选申请及提议](条文补录3101.lean#L418) · [第 20 条 · 本项后果与明列前提下的责令事项及前提核对](条文补录19301.lean#L100) · [第 21 条 · 何时开始施行](条文补录14202.lean#L317) |
| [山西省各级人民代表大会常务委员会规范性文件备案审查条例](原文/山西省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [3](山西省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 5 条 · 听取职责核对](条文补录2801.lean#L260) · [第 6 条 · 并列三项任务](条文补录1101.lean#L286) · [第 7 条 · 并列五项任务](条文补录1101.lean#L299) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 9 条 · 加强工作](条文补录1701.lean#L155) · [第 10 条 · 授权范围和办理记录](条文补录10901.lean#L97) · [第 11 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L29) · [第 12 条 · 办理程度核对](条文补录2501.lean#L156) · [第 13 条 · 日数余量](条文补录001.lean#L1305) · [第 14 条 · 义务](行为规范003.lean#L587) · [第 15 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 16 条 · 列举前两项分别核对](条文补录6101.lean#L113) · [第 17 条 · 登记备案要求](条文补录2401.lean#L115) · [第 18 条 · 日数余量](条文补录001.lean#L1321) · [第 19 条 · 日数余量](条文补录001.lean#L1337) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 21 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L27) · [第 22 条 · 任一情形](条文补录001.lean#L1351) · [第 23 条 · 任一情形](条文补录001.lean#L1371) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L376) · [第 25 条 · 书面可选程序核对](条文补录5801.lean#L24) · [第 26 条 · 日数余量](条文补录001.lean#L1390) · [第 27 条 · 任一情形](条文补录001.lean#L1403) · [第 28 条 · 加强工作](条文补录1701.lean#L168) · [第 29 条 · 义务](行为规范003.lean#L591) · [第 30 条 · 期限余量](数值规则.lean#L378) · [第 31 条 · 日数余量](条文补录001.lean#L1422) · [第 32 条 · 日数余量](条文补录001.lean#L1437) · [第 33 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L79) · [第 34 条 · 加强工作力度核对](条文补录2801.lean#L273) · [35](山西省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L33) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 39 条 · 日数余量](条文补录001.lean#L1456) · [第 40 条 · 条件义务](条文补录401.lean#L704) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 42 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 43 条 · 何时开始施行](条文补录001.lean#L1470) |
| [山西省各级人民代表大会选举实施细则](原文/山西省各级人民代表大会选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346) | 65 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L63) · [第 2 条 · 协作与治理中的角色分配](条文补录34501.lean#L26) · [第 3 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 6 条 · 决定审批主体](条文补录2201.lean#L350) · [第 7 条 · 条件义务](条文补录401.lean#L717) · [第 8 条 · 日数余量](条文补录001.lean#L1483) · [第 9 条 · 职责清单中适用项目的记录](条文补录12801.lean#L182) · [第 10 条 · 职责清单中适用项目的记录](条文补录12801.lean#L199) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 12 条 · 数量上限](条文补录101.lean#L584) · [第 13 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L42) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 15 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 16 条 · 两条可选路径核对](条文补录5301.lean#L67) · [17](山西省各级人民代表大会选举实施细则.lean#L11) · [第 18 条 · 可选行为记录](条文补录9901.lean#L183) · [第 19 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L45) · [第 20 条 · 单独划分选区的一般情形](条文补录40202.lean#L7) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 22 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L260) · [第 25 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 26 条 · 选民登记所需的独立确认](条文补录33001.lean#L9) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 28 条 · 年满周岁](条文补录101.lean#L599) · [第 29 条 · 参照事件与行动次序核对](条文补录14204.lean#L11) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 31 条 · 期限余量](数值规则.lean#L392) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L152) · [34](山西省各级人民代表大会选举实施细则.lean#L35) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 36 条 · 公示公开要求](条文补录2401.lean#L128) · [第 37 条 · 数量下限](条文补录101.lean#L613) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 39 条 · 预选改变候选人排序依据](条文补录37101.lean#L6) · [第 40 条 · 普遍禁止](条文补录701.lean#L495) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 42 条 · 义务](行为规范003.lean#L598) · [第 43 条 · 过半数](条文补录101.lean#L624) · [第 44 条 · 本地机关的归属和特定职务](条文补录31401.lean#L41) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 46 条 · 数量上限](条文补录101.lean#L639) · [第 47 条 · 投出票数与投票人数的上界](条文补录21801.lean#L23) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 49 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 50 条 · 前件和对应事项之事后办理](条文补录19501.lean#L278) · [第 51 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 52 条 · 禁止](行为规范003.lean#L602) · [第 53 条 · 适用语境与行使权利](条文补录13801.lean#L113) · [第 54 条 · 明示记载内容核对](条文补录3001.lean#L90) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L103) · [第 56 条 · 投票表决方式与适用事项](条文补录23101.lean#L27) · [第 57 条 · 全体过半数核对](条文补录3601.lean#L44) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 59 条 · 条件义务](条文补录401.lean#L730) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 61 条 · 决定审批主体](条文补录2201.lean#L363) · [第 62 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 63 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 64 条 · 及时办理](条文补录1201.lean#L260) · [第 65 条 · 何时开始施行](条文补录14202.lean#L331) |
| [山西省哲学社会科学普及条例](原文/山西省哲学社会科学普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be007983e31c4) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域和事项](条文补录301.lean#L653) · [第 3 条 · 方针原则的适用记录](条文补录21101.lean#L88) · [第 4 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 5 条 · 义务](行为规范003.lean#L609) · [第 6 条 · 义务](行为规范003.lean#L613) · [第 7 条 · 清单职责适用](条文补录2001.lean#L83) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L508) · [第 9 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L7) · [第 10 条 · 清单许可适用](条文补录2001.lean#L97) · [第 11 条 · 结合特定情况办理](条文补录1801.lean#L168) · [第 12 条 · 主体许可行为](条文补录901.lean#L519) · [第 13 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 14 条 · 义务](行为规范003.lean#L617) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L402) · [第 16 条 · 并列行动分别核对](条文补录6001.lean#L100) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 18 条 · 义务](行为规范003.lean#L621) · [第 19 条 · 义务](行为规范003.lean#L625) · [第 20 条 · 义务](行为规范003.lean#L629) · [第 21 条 · 明示途径核对](条文补录2701.lean#L181) · [22](山西省哲学社会科学普及条例.lean#L11) · [第 23 条 · 义务](行为规范003.lean#L633) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [25](山西省哲学社会科学普及条例.lean#L41) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 29 条 · 何时开始施行](条文补录001.lean#L1507) |
| [山西省国有土地上房屋征收与补偿条例](原文/山西省国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L669) · [第 3 条 · 并列原则核对](条文补录1401.lean#L195) · [第 4 条 · 直接负责事项](条文补录801.lean#L401) · [第 5 条 · 义务](行为规范003.lean#L640) · [第 6 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 7 条 · 指定主体共同办理的核对](条文补录13901.lean#L282) · [第 8 条 · 明确事项核对](条文补录3001.lean#L116) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 10 条 · 数量上限](条文补录101.lean#L653) · [第 11 条 · 日数余量](条文补录001.lean#L1520) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 13 条 · 加强工作](条文补录1701.lean#L181) · [第 14 条 · 数量下限](条文补录101.lean#L665) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 16 条 · 日数余量](条文补录001.lean#L1535) · [17](山西省国有土地上房屋征收与补偿条例.lean#L11) · [第 18 条 · 条件义务](条文补录401.lean#L743) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L560) · [第 20 条 · 分项义务](条文补录301.lean#L685) · [第 21 条 · 数量上限](条文补录101.lean#L678) · [22](山西省国有土地上房屋征收与补偿条例.lean#L36) · [第 23 条 · 条件义务](条文补录401.lean#L756) · [第 24 条 · 制定编制主体](条文补录2201.lean#L376) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 26 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 27 条 · 明列事项的承办核对](条文补录10601.lean#L148) · [第 28 条 · 条件许可行为](条文补录901.lean#L532) · [第 29 条 · 条件授权分支核对](条文补录3701.lean#L180) · [第 30 条 · 分句条件义务](条文补录601.lean#L586) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L296) · [第 32 条 · 分句条件义务](条文补录601.lean#L599) · [第 33 条 · 主体许可行为](条文补录901.lean#L545) · [第 34 条 · 周期办理](条文补录1201.lean#L273) · [第 35 条 · 义务](行为规范003.lean#L644) · [第 36 条 · 并列义务](条文补录401.lean#L769) · [第 37 条 · 分项义务](条文补录301.lean#L703) · [第 38 条 · 明确事项核对](条文补录3001.lean#L129) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 40 条 · 义务](行为规范003.lean#L648) · [第 41 条 · 期限余量](数值规则.lean#L405) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 45 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 47 条 · 何时开始施行](条文补录14202.lean#L348) |
| [山西省土地整治条例](原文/山西省土地整治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 职责分工事项](条文补录801.lean#L416) · [第 5 条 · 鼓励事项](条文补录1501.lean#L418) · [第 6 条 · 衔接关系核对](条文补录2701.lean#L194) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 8 条 · 决定审批主体](条文补录2201.lean#L389) · [9](山西省土地整治条例.lean#L11) · [第 10 条 · 全部条件](条文补录001.lean#L1549) · [第 11 条 · 决定审批主体](条文补录2201.lean#L402) · [第 12 条 · 义务限定核对·实施方](条文补录10001.lean#L96) · [第 13 条 · 阶段义务](条文补录501.lean#L327) · [第 14 条 · 并列行为核对](条文补录2301.lean#L152) · [第 15 条 · 分句条件义务](条文补录601.lean#L612) · [第 16 条 · 按参照援引核对办理](条文补录9401.lean#L183) · [第 17 条 · 数量下限](条文补录101.lean#L689) · [第 18 条 · 义务](行为规范003.lean#L655) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 20 条 · 条件义务](条文补录401.lean#L782) · [第 21 条 · 制定文件](条文补录1601.lean#L389) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L314) · [第 23 条 · 办理管理主体](条文补录2201.lean#L415) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 26 条 · 职责分工事项](条文补录801.lean#L431) · [第 27 条 · 义务](行为规范003.lean#L659) · [第 28 条 · 条件义务](条文补录401.lean#L795) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L252) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [31](山西省土地整治条例.lean#L28) · [第 32 条 · 办理管理主体](条文补录2201.lean#L428) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L598) · [第 34 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 37 条 · 何时开始施行](条文补录001.lean#L1566) |
| [山西省土壤污染防治条例](原文/山西省土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df2c1a661385) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域和事项](条文补录301.lean#L724) · [第 3 条 · 义务](行为规范003.lean#L666) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 5 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 6 条 · 会同办理](条文补录1201.lean#L286) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L415) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L428) · [第 9 条 · 义务](行为规范003.lean#L670) · [第 10 条 · 义务](行为规范003.lean#L674) · [第 11 条 · 义务](行为规范003.lean#L678) · [第 12 条 · 分项义务](条文补录301.lean#L740) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 15 条 · 明示途径核对](条文补录2701.lean#L220) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 17 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L31) · [第 18 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 19 条 · 义务](行为规范003.lean#L682) · [第 20 条 · 义务](行为规范003.lean#L686) · [第 21 条 · 及时办理](条文补录1201.lean#L299) · [第 22 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L45) · [第 23 条 · 加强工作](条文补录1701.lean#L194) · [第 24 条 · 会同办理](条文补录1201.lean#L312) · [第 25 条 · 条件义务](条文补录401.lean#L808) · [第 26 条 · 会同办理](条文补录1201.lean#L325) · [第 27 条 · 编制文件](条文补录1601.lean#L402) · [28](山西省土壤污染防治条例.lean#L11) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L169) · [第 30 条 · 会同办理](条文补录1201.lean#L338) · [第 31 条 · 会同分工核对](条文补录4401.lean#L28) · [第 32 条 · 义务](行为规范003.lean#L690) · [第 33 条 · 义务](行为规范003.lean#L694) · [第 34 条 · 义务](行为规范003.lean#L698) · [第 35 条 · 义务](行为规范003.lean#L702) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 37 条 · 义务](行为规范003.lean#L706) · [38](山西省土壤污染防治条例.lean#L41) · [第 39 条 · 义务](行为规范003.lean#L710) · [第 40 条 · 鼓励事项](条文补录1501.lean#L432) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L637) · [第 42 条 · 罚款区间](数值规则.lean#L419) · [第 43 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 45 条 · 何时开始施行](条文补录001.lean#L1579) |
| [山西省地方志工作条例](原文/山西省地方志工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128020d2d439c) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录14819.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L380) · [第 4 条 · 逐项分工核对](条文补录4301.lean#L220) · [第 5 条 · 义务](行为规范001.lean#L384) · [第 6 条 · 普遍禁止](条文补录701.lean#L521) · [7](山西省地方志工作条例.lean#L11) · [第 8 条 · 地方综合年鉴编印周期](条文补录39101.lean#L6) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [10](山西省地方志工作条例.lean#L29) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L173) · [第 12 条 · 并列行为核对](条文补录2301.lean#L166) · [第 13 条 · 义务](行为规范001.lean#L388) · [第 14 条 · 义务](行为规范001.lean#L392) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 16 条 · 公示公开要求](条文补录2401.lean#L141) · [第 17 条 · 征求职责核对](条文补录2801.lean#L286) · [第 18 条 · 鼓励事项](条文补录1501.lean#L446) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 20 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L96) · [第 21 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L113) · [第 22 条 · 何时开始施行](条文补录14202.lean#L362) |
| [山西省地方病防治条例](原文/山西省地方病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdcaf685840ff) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 地域和事项](条文补录301.lean#L761) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L117) · [第 4 条 · 义务](行为规范003.lean#L717) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 义务](行为规范003.lean#L721) · [第 7 条 · 义务](行为规范003.lean#L725) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L117) · [第 9 条 · 义务](行为规范003.lean#L729) · [第 10 条 · 义务](行为规范003.lean#L733) · [第 11 条 · 并列公开核对](条文补录2301.lean#L180) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 14 条 · 义务](行为规范003.lean#L737) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 16 条 · 县级以上职责](条文补录701.lean#L534) · [17](山西省地方病防治条例.lean#L11) · [第 18 条 · 义务](行为规范003.lean#L741) · [第 19 条 · 义务](行为规范003.lean#L745) · [20](山西省地方病防治条例.lean#L38) · [第 21 条 · 义务](行为规范003.lean#L749) · [第 22 条 · 义务](行为规范003.lean#L753) · [第 23 条 · 县级以上职责](条文补录701.lean#L547) · [第 24 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L107) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 26 条 · 何时开始施行](条文补录001.lean#L1592) |
| [山西省地方立法条例](原文/山西省地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4) | 105 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 3 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L58) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L115) · [8](山西省地方立法条例.lean#L11) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 10 条 · 并列义务](条文补录401.lean#L821) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 13 条 · 首项明确行为的选择办理](条文补录18401.lean#L130) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [第 15 条 · 按项核对可选方式](条文补录9301.lean#L267) · [第 16 条 · 义务](行为规范003.lean#L760) · [第 17 条 · 直接负责事项](条文补录801.lean#L461) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 19 条 · 分句条件义务](条文补录601.lean#L625) · [第 20 条 · 行动时效性核对](条文补录2501.lean#L182) · [第 21 条 · 阶段义务](条文补录501.lean#L340) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L454) · [第 24 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 25 条 · 文件送达要求](条文补录2401.lean#L154) · [第 26 条 · 主体许可行为](条文补录901.lean#L558) · [第 27 条 · 派员职责核对](条文补录2801.lean#L299) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L432) · [第 31 条 · 并列行为核对](条文补录2301.lean#L194) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 33 条 · 过半数](条文补录101.lean#L705) · [第 34 条 · 公告发布主体](条文补录2201.lean#L441) · [第 35 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L29) · [第 36 条 · 条件许可行为](条文补录901.lean#L571) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L638) · [第 38 条 · 议程前撤回权核对](条文补录3901.lean#L57) · [第 39 条 · 可选委托、授权及邀请](条文补录3101.lean#L446) · [第 40 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 42 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 43 条 · 条件义务](条文补录401.lean#L834) · [第 44 条 · 所列节点之后的承办核对](条文补录10601.lean#L165) · [45](山西省地方立法条例.lean#L29) · [第 46 条 · 所列节点之后的承办核对](条文补录10601.lean#L182) · [第 47 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 48 条 · 可选议事与提交程序](条文补录3101.lean#L460) · [第 49 条 · 派员职责核对](条文补录2801.lean#L312) · [第 50 条 · 分句条件义务](条文补录601.lean#L651) · [第 51 条 · 条件义务](条文补录401.lean#L847) · [第 52 条 · 数量下限](条文补录101.lean#L718) · [第 53 条 · 会议议程入口核对](条文补录5101.lean#L96) · [第 54 条 · 议程及表决前阶段核对](条文补录5101.lean#L110) · [第 55 条 · 事前授权分支核对](条文补录3701.lean#L194) · [第 56 条 · 会议议程入口核对](条文补录5101.lean#L124) · [第 57 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L138) · [第 58 条 · 条件下的两项义务](条文补录601.lean#L664) · [第 59 条 · 可选办理方式](条文补录3101.lean#L474) · [第 60 条 · 过半数](条文补录101.lean#L729) · [第 61 条 · 主体许可行为](条文补录901.lean#L584) · [第 62 条 · 公告发布主体](条文补录2201.lean#L454) · [第 63 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L47) · [第 64 条 · 并列行为核对](条文补录2301.lean#L208) · [第 65 条 · 阶段义务](条文补录501.lean#L353) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L467) · [第 67 条 · 决定审批主体](条文补录2201.lean#L467) · [第 68 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 69 条 · 对字限定与同案行为核对](条文补录14201.lean#L86) · [第 70 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 71 条 · 并列行为核对](条文补录2301.lean#L222) · [第 72 条 · 过半数](条文补录101.lean#L744) · [第 73 条 · 期限余量](数值规则.lean#L432) · [第 74 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 75 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 76 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 77 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 78 条 · 送交审议或审核与办理记录](条文补录11601.lean#L30) · [第 79 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 80 条 · 过半数](条文补录101.lean#L757) · [第 81 条 · 指定主体实际经办的核对](条文补录13901.lean#L299) · [第 82 条 · 可选行为逐份记录核对](条文补录9101.lean#L210) · [第 83 条 · 条件禁止](条文补录401.lean#L860) · [第 84 条 · 登记备案要求](条文补录2401.lean#L167) · [第 85 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 86 条 · 设区市与省新规则冲突时的适用](条文补录38202.lean#L7) · [第 87 条 · 任一情形](条文补录001.lean#L1605) · [第 88 条 · 列举事项的分项归属](条文补录12801.lean#L216) · [第 89 条 · 日数余量](条文补录001.lean#L1623) · [第 90 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 91 条 · 日数余量](条文补录001.lean#L1636) · [第 92 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 93 条 · 所据情况和办理记录](条文补录10901.lean#L131) · [第 94 条 · 按明文援引核对办理](条文补录9401.lean#L259) · [第 95 条 · 并列公开核对](条文补录2301.lean#L236) · [第 96 条 · 日数余量](条文补录001.lean#L1650) · [第 97 条 · 条件义务](条文补录401.lean#L873) · [第 98 条 · 登记备案要求](条文补录2401.lean#L180) · [第 99 条 · 按明文援引核对办理](条文补录9401.lean#L278) · [第 100 条 · 日数余量](条文补录001.lean#L1665) · [第 101 条 · 制定编制主体](条文补录2201.lean#L480) · [第 102 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 103 条 · 所据情况和办理记录](条文补录10901.lean#L148) · [第 104 条 · 义务](行为规范003.lean#L764) · [第 105 条 · 何时开始施行](条文补录14202.lean#L376) |
| [山西省地质灾害防治条例](原文/山西省地质灾害防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287141342f58) | 34 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L80) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 义务](行为规范003.lean#L771) · [第 4 条 · 直接负责事项](条文补录801.lean#L476) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 6 条 · 县级以上职责](条文补录701.lean#L560) · [第 7 条 · 义务](行为规范003.lean#L775) · [第 8 条 · 义务](行为规范003.lean#L779) · [9](山西省地质灾害防治条例.lean#L11) · [第 10 条 · 义务](行为规范003.lean#L783) · [第 11 条 · 义务](行为规范003.lean#L787) · [第 12 条 · 义务](行为规范003.lean#L791) · [第 13 条 · 义务](行为规范003.lean#L795) · [第 14 条 · 并列行为核对](条文补录2301.lean#L250) · [第 15 条 · 办理依据核对](条文补录3801.lean#L54) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 18 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L130) · [第 19 条 · 条件许可行为](条文补录901.lean#L597) · [第 20 条 · 义务](行为规范003.lean#L799) · [第 21 条 · 及时办理](条文补录1201.lean#L364) · [第 22 条 · 及时办理](条文补录1201.lean#L377) · [第 23 条 · 义务](行为规范003.lean#L803) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 26 条 · 并列公开核对](条文补录2301.lean#L264) · [27](山西省地质灾害防治条例.lean#L31) · [第 28 条 · 义务](行为规范003.lean#L807) · [第 29 条 · 法律法规转致](条文补录1001.lean#L676) · [第 30 条 · 罚款区间](数值规则.lean#L445) · [第 31 条 · 条件或办理时点对应的完整前件与排除分支](条文补录17401.lean#L147) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 34 条 · 何时开始施行](条文补录14202.lean#L390) |
| [山西省城乡垃圾管理条例](原文/山西省城乡垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 地域和事项](条文补录301.lean#L778) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L100) · [第 4 条 · 义务](行为规范003.lean#L814) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [第 6 条 · 义务](行为规范003.lean#L818) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 8 条 · 相邻行为分别核对义务与权利](条文补录17701.lean#L48) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 10 条 · 规划方案核对](条文补录1401.lean#L208) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 15 条 · 条件义务](条文补录401.lean#L886) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [第 17 条 · 制定编制主体](条文补录2201.lean#L493) · [第 18 条 · 义务](行为规范003.lean#L822) · [19](山西省城乡垃圾管理条例.lean#L11) · [第 20 条 · 列举前两项分别核对](条文补录6101.lean#L130) · [第 21 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 23 条 · 根据实际情况办理](条文补录1801.lean#L220) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 26 条 · 分项义务](条文补录301.lean#L795) · [第 27 条 · 义务](行为规范003.lean#L826) · [第 28 条 · 条件义务](条文补录401.lean#L899) · [第 29 条 · 义务](行为规范003.lean#L830) · [第 30 条 · 办理程度核对](条文补录2501.lean#L208) · [第 31 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 32 条 · 义务](行为规范003.lean#L834) · [第 33 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 34 条 · 义务](行为规范003.lean#L838) · [第 35 条 · 鼓励事项](条文补录1501.lean#L460) · [第 36 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L474) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L480) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 40 条 · 周期办理](条文补录1201.lean#L403) · [41](山西省城乡垃圾管理条例.lean#L38) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 43 条 · 义务](行为规范003.lean#L842) · [第 44 条 · 履行时间限定核对](条文补录6201.lean#L74) · [第 45 条 · 规定要求核对](条文补录1401.lean#L221) · [第 46 条 · 并列义务](条文补录401.lean#L912) · [第 47 条 · 分项义务](条文补录301.lean#L815) · [第 48 条 · 义务](行为规范003.lean#L846) · [第 49 条 · 义务](行为规范003.lean#L850) · [第 50 条 · 条件许可行为](条文补录901.lean#L610) · [第 51 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 52 条 · 义务](行为规范003.lean#L854) · [第 53 条 · 法律行政法规转致](条文补录1001.lean#L689) · [第 54 条 · 罚款区间](条文补录001.lean#L1678) · [第 55 条 · 罚款区间](条文补录001.lean#L1691) · [第 56 条 · 罚款区间](条文补录001.lean#L1704) · [第 57 条 · 罚款区间](数值规则.lean#L458) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 59 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 60 条 · 何时开始施行](条文补录14202.lean#L404) |
| [山西省城乡居民补充养老保险条例](原文/山西省城乡居民补充养老保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 事后授权分支核对](条文补录3701.lean#L222) · [第 3 条 · 义务](行为规范003.lean#L861) · [第 4 条 · 制定编制主体](条文补录2201.lean#L506) · [第 5 条 · 条件义务](条文补录401.lean#L925) · [第 6 条 · 义务](行为规范003.lean#L865) · [7](山西省城乡居民补充养老保险条例.lean#L11) · [第 8 条 · 义务](行为规范003.lean#L869) · [第 9 条 · 鼓励事项](条文补录1501.lean#L488) · [第 10 条 · 鼓励事项](条文补录1501.lean#L502) · [第 11 条 · 村居委员会职责](条文补录701.lean#L573) · [第 12 条 · 条件授权分支核对](条文补录3701.lean#L236) · [第 13 条 · 义务](行为规范003.lean#L873) · [第 14 条 · 鼓励事项](条文补录1501.lean#L516) · [第 15 条 · 条件许可行为](条文补录901.lean#L623) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L316) · [17](山西省城乡居民补充养老保险条例.lean#L31) · [第 18 条 · 按时办理](条文补录1201.lean#L416) · [第 19 条 · 并列义务](条文补录401.lean#L938) · [第 20 条 · 义务](行为规范003.lean#L877) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 23 条 · 倍数罚款](条文补录101.lean#L771) · [第 24 条 · 列举行为处分核对](条文补录3401.lean#L124) · [第 25 条 · 何时开始施行](条文补录001.lean#L1717) |
| [山西省城乡环境综合治理条例](原文/山西省城乡环境综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 3 条 · 义务](行为规范003.lean#L884) · [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 义务](行为规范003.lean#L888) · [第 6 条 · 并列两项任务](条文补录1101.lean#L312) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 8 条 · 层级职责核对](条文补录4701.lean#L148) · [9](山西省城乡环境综合治理条例.lean#L11) · [第 10 条 · 义务](行为规范003.lean#L892) · [第 11 条 · 义务](行为规范003.lean#L896) · [第 12 条 · 义务](行为规范003.lean#L900) · [第 13 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L48) · [第 14 条 · 分项义务](条文补录301.lean#L835) · [第 15 条 · 义务](行为规范003.lean#L904) · [第 16 条 · 义务](行为规范003.lean#L908) · [第 17 条 · 义务](行为规范003.lean#L912) · [第 18 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 19 条 · 义务](行为规范003.lean#L916) · [第 20 条 · 鼓励事项](条文补录1501.lean#L530) · [第 21 条 · 加强工作](条文补录1701.lean#L207) · [第 22 条 · 明示途径核对](条文补录2701.lean#L233) · [第 23 条 · 规定要求核对](条文补录1401.lean#L234) · [第 24 条 · 条件禁止](条文补录401.lean#L951) · [第 25 条 · 主体许可行为](条文补录901.lean#L636) · [第 26 条 · 会同办理](条文补录1201.lean#L429) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L428) · [第 28 条 · 鼓励事项](条文补录1501.lean#L544) · [第 29 条 · 加强工作](条文补录1701.lean#L220) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 31 条 · 义务](行为规范003.lean#L920) · [第 32 条 · 禁止行为](条文补录001.lean#L1730) · [第 33 条 · 周期办理](条文补录1201.lean#L442) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 35 条 · 履行时间限定核对](条文补录6201.lean#L90) · [第 36 条 · 规划方案核对](条文补录1401.lean#L247) · [37](山西省城乡环境综合治理条例.lean#L31) · [第 38 条 · 普遍禁止](条文补录701.lean#L586) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 41 条 · 条件下的义务与禁止](条文补录601.lean#L677) · [第 42 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 43 条 · 标准规范核对](条文补录1401.lean#L260) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 45 条 · 条件义务](条文补录401.lean#L964) · [第 46 条 · 义务](行为规范003.lean#L924) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 48 条 · 规定要求核对](条文补录1401.lean#L273) · [第 49 条 · 义务](行为规范003.lean#L928) · [第 50 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 51 条 · 县级以上职责](条文补录701.lean#L599) · [第 52 条 · 义务](行为规范003.lean#L932) · [第 53 条 · 及时办理](条文补录1201.lean#L455) · [第 54 条 · 义务](行为规范003.lean#L936) · [第 55 条 · 禁止行为](条文补录001.lean#L1749) · [第 56 条 · 法律行政法规转致](条文补录1001.lean#L715) · [第 57 条 · 罚款区间](条文补录001.lean#L1767) · [第 58 条 · 罚款区间](条文补录001.lean#L1780) · [第 59 条 · 罚款区间](条文补录001.lean#L1793) · [第 60 条 · 罚款区间](条文补录001.lean#L1810) · [第 61 条 · 罚款区间](条文补录001.lean#L1825) · [第 62 条 · 罚款区间](条文补录001.lean#L1838) · [第 63 条 · 罚款区间](数值规则.lean#L471) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 66 条 · 何时开始施行](条文补录14202.lean#L418) |
| [山西省城市供水和节约用水管理条例](原文/山西省城市供水和节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L165) · [第 4 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 5 条 · 义务](行为规范003.lean#L943) · [第 6 条 · 县级以上职责](条文补录701.lean#L612) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L132) · [第 8 条 · 规划方案核对](条文补录1401.lean#L286) · [第 9 条 · 期限余量](数值规则.lean#L484) · [第 10 条 · 任一情形](条文补录001.lean#L1851) · [第 11 条 · 明确事项核对](条文补录3001.lean#L142) · [第 12 条 · 必经手续要求](条文补录3501.lean#L41) · [第 13 条 · 指定事件之后的办理记录](条文补录13601.lean#L74) · [14](山西省城市供水和节约用水管理条例.lean#L11) · [第 15 条 · 义务](行为规范003.lean#L947) · [第 16 条 · 义务](行为规范003.lean#L951) · [第 17 条 · 义务](行为规范003.lean#L955) · [第 18 条 · 并列两项任务](条文补录1101.lean#L325) · [第 19 条 · 提前量](条文补录101.lean#L785) · [第 20 条 · 义务](行为规范003.lean#L959) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L325) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 24 条 · 义务](行为规范003.lean#L963) · [第 25 条 · 县级以上职责](条文补录701.lean#L625) · [第 26 条 · 义务](行为规范003.lean#L967) · [第 27 条 · 义务与禁止](条文补录601.lean#L690) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L441) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 30 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 31 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 32 条 · 日数余量](条文补录001.lean#L1870) · [第 33 条 · 权利行使正反记录核对](条文补录9701.lean#L392) · [第 34 条 · 罚款区间](条文补录001.lean#L1883) · [第 35 条 · 罚款区间](条文补录001.lean#L1900) · [第 36 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 37 条 · 罚款区间](条文补录001.lean#L1919) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L165) · [39](山西省城市供水和节约用水管理条例.lean#L28) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 42 条 · 何时开始施行](条文补录14202.lean#L432) |
| [山西省城市房地产交易管理条例](原文/山西省城市房地产交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e) | 52 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L119) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 并列原则核对](条文补录1401.lean#L299) · [第 4 条 · 县级以上职责](条文补录701.lean#L638) · [第 5 条 · 前件和对应事项之同时办理](条文补录19501.lean#L332) · [第 6 条 · 单独分句中的禁止行为](条文补录16401.lean#L191) · [第 7 条 · 工作日数余量](条文补录001.lean#L1932) · [第 8 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 9 条 · 日数余量](条文补录001.lean#L1945) · [10](山西省城市房地产交易管理条例.lean#L11) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L236) · [第 12 条 · 当时履责分支核对](条文补录3701.lean#L264) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 16 条 · 登记备案要求](条文补录2401.lean#L193) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L282) · [第 19 条 · 条件义务](条文补录401.lean#L977) · [第 20 条 · 日数余量](条文补录001.lean#L1958) · [第 21 条 · 日数余量](条文补录001.lean#L1972) · [第 22 条 · 可选事项正反记录核对](条文补录9701.lean#L432) · [第 23 条 · 如实提供](条文补录1201.lean#L468) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 26 条 · 阶段义务](条文补录501.lean#L366) · [27](山西省城市房地产交易管理条例.lean#L36) · [第 28 条 · 触发事实下的禁令记录](条文补录12301.lean#L13) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 30 条 · 书面方式](条文补录1201.lean#L481) · [第 31 条 · 在建工程抵押债务限额](条文补录40601.lean#L6) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L350) · [第 33 条 · 单独分句中的禁止行为](条文补录16401.lean#L209) · [第 34 条 · 事项发生阶段核对](条文补录7001.lean#L71) · [第 35 条 · 签署事项核对](条文补录3001.lean#L155) · [第 36 条 · 期限余量](数值规则.lean#L498) · [第 37 条 · 标准规范核对](条文补录1401.lean#L312) · [第 38 条 · 条件禁止](条文补录401.lean#L990) · [第 39 条 · 条件义务](条文补录401.lean#L1003) · [第 40 条 · 按明文援引核对办理](条文补录9401.lean#L297) · [第 41 条 · 单类引用要求核对](条文补录5201.lean#L297) · [第 42 条 · 条件义务](条文补录401.lean#L1016) · [第 43 条 · 单独分句中的履行义务](条文补录16401.lean#L227) · [第 44 条 · 同版引条前件](条文补录10201.lean#L12) · [第 45 条 · 同版引款前件](条文补录10201.lean#L30) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 47 条 · 同版引款前件](条文补录10201.lean#L48) · [第 48 条 · 同版引款前件](条文补录10201.lean#L66) · [第 49 条 · 倍数罚款](条文补录101.lean#L797) · [第 50 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L208) · [第 51 条 · 参照执行与事项核对](条文补录8501.lean#L165) · [第 52 条 · 何时开始施行](条文补录14202.lean#L449) |
| [山西省城市更新条例](原文/山西省城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 地域和事项](条文补录301.lean#L855) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 4 条 · 义务](行为规范003.lean#L974) · [第 5 条 · 直接负责事项](条文补录801.lean#L521) · [第 6 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 7 条 · 义务](行为规范003.lean#L978) · [第 8 条 · 义务](行为规范003.lean#L982) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L147) · [第 10 条 · 并列两项任务](条文补录1101.lean#L338) · [第 11 条 · 条件义务](条文补录401.lean#L1029) · [第 12 条 · 明确事项核对](条文补录3001.lean#L168) · [第 13 条 · 分句条件义务](条文补录601.lean#L703) · [第 14 条 · 阶段义务](条文补录501.lean#L379) · [15](山西省城市更新条例.lean#L11) · [第 16 条 · 义务](行为规范003.lean#L986) · [第 17 条 · 义务](行为规范003.lean#L990) · [第 18 条 · 并列两项任务](条文补录1101.lean#L351) · [第 19 条 · 分项义务](条文补录301.lean#L872) · [20](山西省城市更新条例.lean#L28) · [第 21 条 · 可选行为记录](条文补录9901.lean#L202) · [第 22 条 · 并列行为核对](条文补录2301.lean#L278) · [第 23 条 · 县级以上职责](条文补录701.lean#L651) · [第 24 条 · 义务](行为规范003.lean#L994) · [第 25 条 · 条件义务](条文补录401.lean#L1042) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L292) · [第 27 条 · 条件义务](条文补录401.lean#L1055) · [第 28 条 · 条件义务](条文补录401.lean#L1068) · [第 29 条 · 义务](行为规范003.lean#L998) · [第 30 条 · 义务](行为规范003.lean#L1002) · [第 31 条 · 许可条件与方式](条文补录2101.lean#L493) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L454) · [第 34 条 · 可选行为及其限定核对](条文补录7601.lean#L348) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 36 条 · 并列两项任务](条文补录1101.lean#L364) · [第 37 条 · 加强工作](条文补录1701.lean#L233) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L246) · [第 39 条 · 县级以上职责](条文补录701.lean#L664) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L767) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 42 条 · 何时开始施行](条文补录001.lean#L1989) |
| [山西省外商投资企业工会条例](原文/山西省外商投资企业工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 3 条 · 机构定位的正向归入](条文补录21201.lean#L78) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L333) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 7 条 · 办理行为及其法定或书面要求](条文补录36401.lean#L67) · [第 8 条 · 阶段义务](条文补录501.lean#L392) · [第 9 条 · 前件和对应事项之事实前提](条文补录19501.lean#L368) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 11 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [12](山西省外商投资企业工会条例.lean#L11) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 14 条 · 阶段禁止](条文补录501.lean#L405) · [第 15 条 · 阶段禁止](条文补录501.lean#L418) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 17 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L26) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 20 条 · 事项发生阶段核对](条文补录7001.lean#L101) · [第 21 条 · 权利和选项分句分别核对](条文补录10301.lean#L140) · [第 22 条 · 许可条件与方式](条文补录2101.lean#L506) · [第 23 条 · 阶段义务](条文补录501.lean#L431) · [第 24 条 · 单独分句中的履行义务](条文补录16401.lean#L245) · [第 25 条 · 明示前提的承办核对](条文补录10601.lean#L199) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 28 条 · 组织职责核对](条文补录2801.lean#L325) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 30 条 · 支持职责核对](条文补录2801.lean#L338) · [第 31 条 · 当时履责分支核对](条文补录3701.lean#L320) · [第 32 条 · 义务](行为规范001.lean#L399) · [第 33 条 · 单独分句中的履行义务](条文补录16401.lean#L263) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L338) · [35](山西省外商投资企业工会条例.lean#L36) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 38 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L226) · [第 39 条 · 何时开始施行](条文补录14202.lean#L463) |
| [山西省外来投资促进条例](原文/山西省外来投资促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L137) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [第 4 条 · 义务](行为规范003.lean#L1009) · [第 5 条 · 义务](行为规范003.lean#L1013) · [第 6 条 · 义务](行为规范003.lean#L1017) · [第 7 条 · 义务](行为规范003.lean#L1021) · [第 8 条 · 义务](行为规范003.lean#L1025) · [第 9 条 · 义务](行为规范003.lean#L1029) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 11 条 · 义务](行为规范003.lean#L1033) · [第 12 条 · 义务](行为规范003.lean#L1037) · [第 13 条 · 义务](行为规范003.lean#L1041) · [第 14 条 · 义务](行为规范003.lean#L1045) · [第 15 条 · 义务](行为规范003.lean#L1049) · [第 16 条 · 义务](行为规范003.lean#L1053) · [第 17 条 · 义务与禁止](条文补录601.lean#L716) · [第 18 条 · 条件义务](条文补录401.lean#L1081) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L587) · [20](山西省外来投资促进条例.lean#L11) · [第 21 条 · 条件下的两项禁止](条文补录601.lean#L729) · [第 22 条 · 期限余量](数值规则.lean#L511) · [第 23 条 · 条件许可行为](条文补录901.lean#L649) · [第 24 条 · 义务](行为规范003.lean#L1057) · [第 25 条 · 义务](行为规范003.lean#L1061) · [第 26 条 · 义务](行为规范003.lean#L1065) · [第 27 条 · 义务](行为规范003.lean#L1069) · [第 28 条 · 分句条件义务](条文补录601.lean#L742) · [第 29 条 · 责令事项核对](条文补录2601.lean#L40) · [第 30 条 · 责令事项核对](条文补录2601.lean#L54) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 33 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 34 条 · 何时开始施行](条文补录001.lean#L2002) |
| [山西省大数据发展应用促进条例](原文/山西省大数据发展应用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a6880b601cd) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 地域和事项](条文补录301.lean#L898) · [第 3 条 · 协作与治理中的角色分配](条文补录34501.lean#L43) · [第 4 条 · 层级职责核对](条文补录4701.lean#L163) · [第 5 条 · 直接负责事项](条文补录801.lean#L536) · [第 6 条 · 义务](行为规范003.lean#L1076) · [第 7 条 · 层级职责核对](条文补录4701.lean#L178) · [第 8 条 · 义务和义务分句分别核对](条文补录10301.lean#L156) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 11 条 · 条件授权分支核对](条文补录3701.lean#L334) · [第 12 条 · 开展活动](条文补录1701.lean#L246) · [第 13 条 · 义务](行为规范003.lean#L1080) · [第 14 条 · 义务](行为规范003.lean#L1084) · [第 15 条 · 义务](行为规范003.lean#L1088) · [第 16 条 · 义务](行为规范003.lean#L1092) · [第 17 条 · 义务](行为规范003.lean#L1096) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 19 条 · 并列三项任务](条文补录1101.lean#L377) · [第 20 条 · 鼓励事项](条文补录1501.lean#L558) · [第 21 条 · 义务](行为规范003.lean#L1100) · [第 22 条 · 层级权限核对](条文补录4701.lean#L193) · [23](山西省大数据发展应用促进条例.lean#L11) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L316) · [第 25 条 · 许可条件与方式](条文补录2101.lean#L519) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 27 条 · 依法许可事项核对](条文补录5501.lean#L40) · [第 28 条 · 并列原则分项复核](条文补录5901.lean#L176) · [第 29 条 · 义务](行为规范003.lean#L1104) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L572) · [第 31 条 · 义务](行为规范003.lean#L1108) · [32](山西省大数据发展应用促进条例.lean#L34) · [第 33 条 · 义务](行为规范003.lean#L1112) · [第 34 条 · 何时开始施行](条文补录001.lean#L2015) |
| [山西省大气污染防治条例](原文/山西省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 地域和事项](条文补录301.lean#L915) · [第 3 条 · 义务](行为规范004.lean#L12) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 5 条 · 义务](行为规范004.lean#L16) · [第 6 条 · 制定编制主体](条文补录2201.lean#L519) · [第 7 条 · 鼓励事项](条文补录1501.lean#L586) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L351) · [第 9 条 · 义务](行为规范004.lean#L20) · [第 10 条 · 主体许可行为](条文补录901.lean#L662) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L350) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 13 条 · 条件禁止](条文补录401.lean#L1094) · [14](山西省大气污染防治条例.lean#L11) · [第 15 条 · 义务](行为规范004.lean#L24) · [第 16 条 · 直接负责事项](条文补录801.lean#L551) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L494) · [18](山西省大气污染防治条例.lean#L29) · [第 19 条 · 并列义务](条文补录401.lean#L1107) · [第 20 条 · 义务](行为规范004.lean#L28) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L488) · [第 22 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 23 条 · 义务](行为规范004.lean#L32) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 25 条 · 义务](行为规范004.lean#L36) · [第 26 条 · 义务](行为规范004.lean#L40) · [第 27 条 · 义务](行为规范004.lean#L44) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 29 条 · 条件义务](条文补录401.lean#L1120) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 31 条 · 义务](行为规范004.lean#L48) · [第 32 条 · 义务](行为规范004.lean#L52) · [第 33 条 · 义务](行为规范004.lean#L56) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 36 条 · 义务](行为规范004.lean#L60) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 38 条 · 义务](行为规范004.lean#L64) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L348) · [第 40 条 · 义务](行为规范004.lean#L68) · [第 41 条 · 义务](行为规范004.lean#L72) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 43 条 · 义务](行为规范004.lean#L76) · [第 44 条 · 义务](行为规范004.lean#L80) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 46 条 · 分句条件义务](条文补录601.lean#L755) · [第 47 条 · 制定文件](条文补录1601.lean#L467) · [第 48 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 50 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L134) · [第 51 条 · 义务](行为规范004.lean#L84) · [第 52 条 · 会同职责核对](条文补录2801.lean#L364) · [第 53 条 · 义务](行为规范004.lean#L88) · [第 54 条 · 分句条件义务](条文补录601.lean#L768) · [第 55 条 · 义务](行为规范004.lean#L92) · [第 56 条 · 责任转致核对](条文补录3301.lean#L40) · [第 57 条 · 倍数罚款](条文补录101.lean#L811) · [第 58 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 59 条 · 罚款区间](数值规则.lean#L526) · [第 60 条 · 罚款区间](条文补录001.lean#L2028) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 62 条 · 何时开始施行](条文补录001.lean#L2041) |
| [山西省女职工劳动保护条例](原文/山西省女职工劳动保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L155) · [第 2 条 · 地域和事项](条文补录301.lean#L931) · [第 3 条 · 义务](行为规范004.lean#L99) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 5 条 · 分项义务](条文补录301.lean#L947) · [第 6 条 · 书面方式](条文补录1201.lean#L507) · [第 7 条 · 义务](行为规范004.lean#L103) · [第 8 条 · 逐年办理](条文补录1201.lean#L520) · [第 9 条 · 义务](行为规范004.lean#L107) · [第 10 条 · 义务](行为规范004.lean#L111) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 12 条 · 可选事项正反记录核对](条文补录9701.lean#L532) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 14 条 · 前件合读与选择办理](条文补录15301.lean#L317) · [第 15 条 · 分句条件义务](条文补录601.lean#L781) · [第 16 条 · 未满周岁](条文补录101.lean#L825) · [第 17 条 · 数量上限](条文补录101.lean#L839) · [第 18 条 · 义务](行为规范004.lean#L115) · [第 19 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L130) · [第 20 条 · 办理管理主体](条文补录2201.lean#L532) · [第 21 条 · 补偿期间、支出承担与调换方式](条文补录36601.lean#L21) · [第 22 条 · 生育保险基金支付情形](条文补录36902.lean#L7) · [第 23 条 · 责任转致核对](条文补录3301.lean#L54) · [24](山西省女职工劳动保护条例.lean#L11) · [第 25 条 · 期限余量](数值规则.lean#L539) · [第 26 条 · 条件授权分支核对](条文补录3701.lean#L362) · [27](山西省女职工劳动保护条例.lean#L31) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 29 条 · 何时开始施行](条文补录14202.lean#L480) |
| [山西省学校安全条例](原文/山西省学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 地域和事项](条文补录301.lean#L968) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L677) · [第 5 条 · 直接负责事项](条文补录801.lean#L566) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 7 条 · 义务](行为规范004.lean#L122) · [第 8 条 · 规定要求核对](条文补录1401.lean#L325) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 11 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L165) · [第 12 条 · 加强工作](条文补录1701.lean#L259) · [第 13 条 · 直接负责事项](条文补录801.lean#L581) · [第 14 条 · 义务](行为规范004.lean#L126) · [第 15 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L120) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 17 条 · 义务](行为规范004.lean#L130) · [第 18 条 · 义务](行为规范004.lean#L134) · [19](山西省学校安全条例.lean#L11) · [第 20 条 · 义务](行为规范004.lean#L138) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 22 条 · 义务](行为规范004.lean#L142) · [第 23 条 · 义务](行为规范004.lean#L146) · [第 24 条 · 条件禁止](条文补录401.lean#L1133) · [第 25 条 · 前件合读与禁止行为](条文补录15301.lean#L335) · [第 26 条 · 并列义务](条文补录401.lean#L1146) · [第 27 条 · 义务](行为规范004.lean#L150) · [第 28 条 · 义务](行为规范004.lean#L154) · [第 29 条 · 义务](行为规范004.lean#L158) · [第 30 条 · 义务](行为规范004.lean#L162) · [第 31 条 · 义务](行为规范004.lean#L166) · [第 32 条 · 义务](行为规范004.lean#L170) · [第 33 条 · 义务](行为规范004.lean#L174) · [第 34 条 · 义务](行为规范004.lean#L178) · [第 35 条 · 义务](行为规范004.lean#L182) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L480) · [第 37 条 · 义务](行为规范004.lean#L186) · [第 38 条 · 义务](行为规范004.lean#L190) · [第 39 条 · 义务](行为规范004.lean#L194) · [第 40 条 · 义务](行为规范004.lean#L198) · [第 41 条 · 义务](行为规范004.lean#L202) · [第 42 条 · 义务](行为规范004.lean#L206) · [第 43 条 · 阶段义务](条文补录501.lean#L444) · [第 44 条 · 义务](行为规范004.lean#L210) · [第 45 条 · 及时办理](条文补录1201.lean#L533) · [第 46 条 · 阶段义务](条文补录501.lean#L457) · [第 47 条 · 可选办理方式](条文补录3101.lean#L502) · [第 48 条 · 义务](行为规范004.lean#L214) · [第 49 条 · 分句条件义务](条文补录601.lean#L794) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 51 条 · 鼓励事项](条文补录1501.lean#L600) · [第 52 条 · 法律行政法规转致](条文补录1001.lean#L832) · [53](山西省学校安全条例.lean#L30) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 57 条 · 参照依据与可比性记录](条文补录13501.lean#L42) · [第 58 条 · 何时开始施行](条文补录001.lean#L2054) |
| [山西省安全生产条例](原文/山西省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c) | 74 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L806) · [第 2 条 · 地域及另有规定](条文补录301.lean#L986) · [第 3 条 · 并列行为核对](条文补录2301.lean#L292) · [第 4 条 · 义务](行为规范004.lean#L221) · [第 5 条 · 直接负责事项](条文补录801.lean#L596) · [第 6 条 · 周期办理](条文补录1201.lean#L546) · [第 7 条 · 义务](行为规范004.lean#L225) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L162) · [第 9 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L249) · [第 11 条 · 义务](行为规范004.lean#L229) · [第 12 条 · 禁止行为](条文补录001.lean#L2067) · [第 13 条 · 逐年办理](条文补录1201.lean#L559) · [第 14 条 · 数量下限](条文补录101.lean#L850) · [15](山西省安全生产条例.lean#L11) · [第 16 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L9) · [第 17 条 · 期限余量](数值规则.lean#L552) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 19 条 · 义务](行为规范004.lean#L233) · [第 20 条 · 义务](行为规范004.lean#L237) · [第 21 条 · 及时办理](条文补录1201.lean#L572) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 23 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L24) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 25 条 · 分句条件义务](条文补录601.lean#L807) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L377) · [第 29 条 · 并列义务](条文补录401.lean#L1159) · [第 30 条 · 制定编制主体](条文补录2201.lean#L545) · [第 31 条 · 并列行为核对](条文补录2301.lean#L306) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 33 条 · 义务](行为规范004.lean#L241) · [第 34 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 35 条 · 义务与禁止](条文补录601.lean#L820) · [第 36 条 · 事前履责分支核对](条文补录3701.lean#L376) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L833) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 40 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L11) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 43 条 · 分句条件义务](条文补录601.lean#L846) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L585) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 46 条 · 单独分句中的禁止行为](条文补录16401.lean#L281) · [第 47 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 48 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 49 条 · 分项义务](条文补录301.lean#L1004) · [第 50 条 · 数量下限](条文补录101.lean#L864) · [第 51 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [52](山西省安全生产条例.lean#L30) · [第 53 条 · 及时办理](条文补录1201.lean#L598) · [第 54 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L138) · [第 55 条 · 义务](行为规范004.lean#L245) · [第 56 条 · 分项义务](条文补录301.lean#L1025) · [第 57 条 · 清单义务适用](条文补录2001.lean#L111) · [第 58 条 · 分项义务](条文补录301.lean#L1047) · [第 59 条 · 首项核对可选方式](条文补录17501.lean#L75) · [第 60 条 · 义务](行为规范004.lean#L249) · [第 61 条 · 指定主体实际经办的核对](条文补录13901.lean#L367) · [第 62 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 63 条 · 加强工作](条文补录1701.lean#L272) · [第 64 条 · 义务](行为规范004.lean#L253) · [第 65 条 · 义务](行为规范004.lean#L257) · [第 66 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 67 条 · 法律行政法规转致](条文补录1001.lean#L884) · [第 68 条 · 义务](行为规范004.lean#L261) · [第 69 条 · 办理管理主体](条文补录2201.lean#L558) · [第 70 条 · 法律行政法规转致](条文补录1001.lean#L897) · [第 71 条 · 罚款区间](条文补录001.lean#L2084) · [第 72 条 · 罚款区间](条文补录001.lean#L2097) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L910) · [第 74 条 · 何时开始施行](条文补录001.lean#L2112) |
| [山西省宗教事务条例](原文/山西省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 3 条 · 两项禁止](条文补录601.lean#L859) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 5 条 · 义务](行为规范004.lean#L268) · [第 6 条 · 规定要求核对](条文补录1401.lean#L338) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 8 条 · 分句条件义务](条文补录601.lean#L872) · [第 9 条 · 并列原则核对](条文补录1401.lean#L351) · [第 10 条 · 数量上限](条文补录101.lean#L876) · [第 11 条 · 阶段义务](条文补录501.lean#L470) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L312) · [第 13 条 · 期限余量](数值规则.lean#L568) · [14](山西省宗教事务条例.lean#L11) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L259) · [第 16 条 · 主语或事项与履行记录](条文补录14806.lean#L12) · [第 17 条 · 义务](行为规范004.lean#L272) · [第 18 条 · 条件义务](条文补录401.lean#L1172) · [19](山西省宗教事务条例.lean#L30) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L885) · [第 21 条 · 并列行为核对](条文补录2301.lean#L320) · [第 22 条 · 两项禁止](条文补录601.lean#L898) · [第 23 条 · 普遍禁止](条文补录701.lean#L690) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 25 条 · 义务](行为规范004.lean#L276) · [第 26 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L532) · [第 28 条 · 义务](行为规范004.lean#L280) · [第 29 条 · 何时开始施行](条文补录001.lean#L2125) |
| [山西省实施《中华人民共和国义务教育法》办法](原文/山西省实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09) | 62 | [第 1 条 · 制定目的与本地前提核对](条文补录14807.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14817.lean#L11) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 4 条 · 县级以上职责](条文补录701.lean#L703) · [第 5 条 · 直接负责事项](条文补录801.lean#L611) · [第 6 条 · 义务](行为规范001.lean#L406) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 8 条 · 履行时间限定核对](条文补录6201.lean#L106) · [第 9 条 · 县级以上职责](条文补录701.lean#L716) · [第 10 条 · 鼓励事项](条文补录1501.lean#L614) · [第 11 条 · 禁止](行为规范001.lean#L410) · [第 12 条 · 义务](行为规范001.lean#L414) · [第 13 条 · 年满周岁](条文补录101.lean#L889) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L216) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L247) · [16](山西省实施《中华人民共和国义务教育法》办法.lean#L11) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 18 条 · 分句条件义务](条文补录601.lean#L911) · [第 19 条 · 义务](行为规范001.lean#L418) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L354) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L260) · [第 22 条 · 县级以上职责](条文补录701.lean#L729) · [第 23 条 · 组织实施主体](条文补录2201.lean#L571) · [第 24 条 · 义务](行为规范001.lean#L422) · [第 25 条 · 义务](行为规范001.lean#L426) · [第 26 条 · 并列两项任务](条文补录1101.lean#L390) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L493) · [第 28 条 · 授权范围和办理记录](条文补录10901.lean#L182) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 30 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L29) · [第 31 条 · 义务](行为规范001.lean#L430) · [第 32 条 · 义务](行为规范001.lean#L434) · [第 33 条 · 禁止](行为规范001.lean#L438) · [第 34 条 · 两项禁止](条文补录601.lean#L924) · [第 35 条 · 禁止](行为规范001.lean#L442) · [第 36 条 · 义务](行为规范001.lean#L446) · [第 37 条 · 义务](行为规范001.lean#L450) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 39 条 · 周期办理](条文补录1201.lean#L611) · [第 40 条 · 禁止](行为规范001.lean#L454) · [第 41 条 · 禁止](行为规范001.lean#L458) · [第 42 条 · 并列行为核对](条文补录2301.lean#L334) · [第 43 条 · 义务](行为规范001.lean#L462) · [第 44 条 · 义务](行为规范001.lean#L466) · [第 45 条 · 义务](行为规范001.lean#L470) · [46](山西省实施《中华人民共和国义务教育法》办法.lean#L27) · [第 47 条 · 义务](行为规范001.lean#L474) · [第 48 条 · 义务](行为规范001.lean#L478) · [第 49 条 · 义务](行为规范001.lean#L482) · [第 50 条 · 各级职责](条文补录701.lean#L742) · [第 51 条 · 义务](行为规范001.lean#L486) · [第 52 条 · 义务](行为规范001.lean#L490) · [第 53 条 · 义务](行为规范001.lean#L494) · [第 54 条 · 义务](行为规范001.lean#L498) · [第 55 条 · 禁止](行为规范001.lean#L502) · [第 56 条 · 义务](行为规范001.lean#L506) · [第 57 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 58 条 · 列举情形择一核对](条文补录4201.lean#L193) · [第 59 条 · 责令事项及前提核对](条文补录13701.lean#L137) · [第 60 条 · 单类引用要求核对](条文补录5201.lean#L327) · [第 61 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 62 条 · 何时开始施行](条文补录14202.lean#L494) |
| [山西省实施《中华人民共和国人民防空法》办法](原文/山西省实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281507ff55b4) | 45 | [第 1 条 · 公共服务、行业职责与地方适用事项](条文补录40101.lean#L41) · [第 2 条 · 按并列称谓核对人员和机关范围](条文补录32012.lean#L8) · [第 3 条 · 县级以上地方机关的种类和层级](条文补录32013.lean#L9) · [第 4 条 · 县级以上机关的属地与职能](条文补录32011.lean#L25) · [第 5 条 · 地方机关的辖区与机构类别](条文补录32008.lean#L73) · [第 6 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L54) · [第 7 条 · 本级机关与本地层级的匹配](条文补录32014.lean#L9) · [第 8 条 · 按并列称谓核对人员和机关范围](条文补录32012.lean#L29) · [9](山西省实施《中华人民共和国人民防空法》办法.lean#L11) · [第 10 条 · 本地事项的依据条件与匹配结果](条文补录32005.lean#L26) · [第 11 条 · 条文明列的对象与对应事项](条文补录46401.lean#L58) · [第 12 条 · 地方机关的辖区与机构类别](条文补录32008.lean#L89) · [第 13 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L9) · [第 14 条 · 本地事项的依据条件与匹配结果](条文补录32005.lean#L43) · [第 15 条 · 本地事项的依据条件与匹配结果](条文补录32005.lean#L60) · [第 16 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L69) · [第 17 条 · 办事时间与组织方式的限定](条文补录36402.lean#L10) · [第 18 条 · 地方分句所列主体与事项类别](条文补录32015.lean#L8) · [第 19 条 · 列举的两种以上主体身份](条文补录32002.lean#L8) · [第 20 条 · 地方分句所列主体与事项类别](条文补录32015.lean#L29) · [第 21 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L84) · [第 22 条 · 地方机关的辖区与机构类别](条文补录32008.lean#L105) · [第 23 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L99) · [第 24 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L114) · [第 25 条 · 地方分句所列主体与事项类别](条文补录32015.lean#L50) · [第 26 条 · 按并列称谓核对人员和机关范围](条文补录32012.lean#L50) · [第 27 条 · 县级以上地方机关的种类和层级](条文补录32013.lean#L27) · [第 28 条 · 地方民生与行业管理的明确范围及对应职责](条文补录45001.lean#L7) · [第 29 条 · 县级以上地方机关的种类和层级](条文补录32013.lean#L45) · [第 30 条 · 有关部门协作的角色与方向](条文补录32901.lean#L9) · [第 31 条 · 条文明列的对象与对应事项](条文补录46401.lean#L75) · [第 32 条 · 县级以上机关的属地与职能](条文补录32011.lean#L41) · [第 33 条 · 县级以上机关的属地与职能](条文补录32011.lean#L57) · [34](山西省实施《中华人民共和国人民防空法》办法.lean#L29) · [第 35 条 · 组织和机构的层级门槛](条文补录36301.lean#L43) · [第 36 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L129) · [第 37 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L144) · [第 38 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L159) · [第 39 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L174) · [第 40 条 · 县级以上地方机关的种类和层级](条文补录32013.lean#L63) · [第 41 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L189) · [第 42 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L204) · [第 43 条 · 履职行为行政处分核对](条文补录3401.lean#L138) · [第 44 条 · 办理管理主体](条文补录2201.lean#L584) · [第 45 条 · 何时开始施行](条文补录14202.lean#L508) |
| [山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L173) · [第 2 条 · 并列行动分别核对](条文补录6001.lean#L160) · [第 3 条 · 逐项权利核对](条文补录4301.lean#L252) · [第 4 条 · 分项义务](条文补录301.lean#L1068) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 7 条 · 明示途径核对](条文补录2701.lean#L272) · [第 8 条 · 条件义务](条文补录401.lean#L1185) · [第 9 条 · 主体许可行为](条文补录901.lean#L675) · [第 10 条 · 义务](行为规范004.lean#L287) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 12 条 · 本地机关的归属和特定职务](条文补录31401.lean#L57) · [第 13 条 · 选项和义务分句分别核对](条文补录10301.lean#L172) · [第 14 条 · 行使条件与完整事项](条文补录2101.lean#L545) · [第 15 条 · 明示记载内容核对](条文补录3001.lean#L181) · [16](山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11) · [第 17 条 · 条件权利行使](条文补录901.lean#L688) · [第 18 条 · 条件权利行使](条文补录901.lean#L701) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 20 条 · 按项核对可选方式](条文补录9301.lean#L284) · [第 21 条 · 数量下限](条文补录101.lean#L902) · [第 22 条 · 主体许可行为](条文补录901.lean#L714) · [第 23 条 · 履行方式限定核对](条文补录6201.lean#L122) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L233) · [第 25 条 · 明示办理依据和办理记录](条文补录10901.lean#L199) · [第 26 条 · 主体许可行为](条文补录901.lean#L727) · [第 27 条 · 通知告知要求](条文补录2401.lean#L206) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 29 条 · 并列原则分项复核](条文补录5901.lean#L221) · [第 30 条 · 分项义务](条文补录301.lean#L1092) · [第 31 条 · 可选组织及规划](条文补录3101.lean#L516) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L372) · [第 33 条 · 组织构成及任职来源](条文补录23101.lean#L46) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [35](山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L34) · [第 36 条 · 义务](行为规范004.lean#L291) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L428) · [第 40 条 · 按明文援引核对办理](条文补录9401.lean#L335) · [第 41 条 · 义务](行为规范004.lean#L295) · [第 42 条 · 当时履责分支核对](条文补录3701.lean#L390) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 44 条 · 义务与禁止](条文补录601.lean#L937) · [第 45 条 · 列举情形之一](条文补录301.lean#L1112) · [第 46 条 · 任一情形](条文补录001.lean#L2138) · [第 47 条 · 条件义务](条文补录401.lean#L1198) · [第 48 条 · 条件义务](条文补录401.lean#L1211) · [第 49 条 · 书面可选程序核对](条文补录5801.lean#L38) · [第 50 条 · 何时开始施行](条文补录001.lean#L2158) |
| [山西省实施《中华人民共和国农业技术推广法》办法](原文/山西省实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76) | 37 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L1131) · [第 3 条 · 义务](行为规范004.lean#L302) · [第 4 条 · 职责分工事项](条文补录801.lean#L626) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 6 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L177) · [第 7 条 · 县级以上职责](条文补录701.lean#L755) · [第 8 条 · 清单义务适用](条文补录2001.lean#L125) · [第 9 条 · 义务](行为规范004.lean#L306) · [第 10 条 · 并列两项任务](条文补录1101.lean#L403) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L558) · [第 12 条 · 义务](行为规范004.lean#L310) · [第 13 条 · 义务](行为规范004.lean#L314) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 15 条 · 义务](行为规范004.lean#L318) · [第 16 条 · 义务](行为规范004.lean#L322) · [第 17 条 · 首项核对办理要求](条文补录17501.lean#L96) · [第 18 条 · 义务](行为规范004.lean#L326) · [第 19 条 · 义务](行为规范004.lean#L330) · [20](山西省实施《中华人民共和国农业技术推广法》办法.lean#L11) · [21](山西省实施《中华人民共和国农业技术推广法》办法.lean#L43) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L628) · [第 23 条 · 义务](行为规范004.lean#L334) · [第 24 条 · 办理程度核对](条文补录2501.lean#L273) · [第 25 条 · 制定编制主体](条文补录2201.lean#L597) · [第 26 条 · 义务](行为规范004.lean#L338) · [第 27 条 · 义务](行为规范004.lean#L342) · [第 28 条 · 义务](行为规范004.lean#L346) · [第 29 条 · 县级以上职责](条文补录701.lean#L768) · [第 30 条 · 会同办理](条文补录1201.lean#L624) · [第 31 条 · 义务](行为规范004.lean#L350) · [第 32 条 · 单类引用要求核对](条文补录5201.lean#L342) · [第 33 条 · 法律行政法规转致](条文补录1001.lean#L923) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 37 条 · 何时开始施行](条文补录001.lean#L2171) |
| [山西省实施《中华人民共和国农村土地承包法》办法](原文/山西省实施《中华人民共和国农村土地承包法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561) | 32 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L97) · [第 2 条 · 地域和事项](条文补录301.lean#L1147) · [第 3 条 · 可选行为及其限定核对](条文补录7601.lean#L444) · [第 4 条 · 直接负责事项](条文补录801.lean#L641) · [第 5 条 · 义务](行为规范004.lean#L357) · [第 6 条 · 义务](行为规范004.lean#L361) · [第 7 条 · 依法履行事项核对](条文补录5501.lean#L54) · [第 8 条 · 义务与禁止](条文补录601.lean#L950) · [第 9 条 · 条件义务](条文补录401.lean#L1224) · [第 10 条 · 任一情形](条文补录001.lean#L2184) · [第 11 条 · 工作日数余量](条文补录001.lean#L2202) · [第 12 条 · 数量上限](条文补录101.lean#L914) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 14 条 · 条件义务](条文补录401.lean#L1237) · [第 15 条 · 期限余量](数值规则.lean#L582) · [16](山西省实施《中华人民共和国农村土地承包法》办法.lean#L11) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 18 条 · 触发事实下的可选路径记录](条文补录12301.lean#L30) · [第 19 条 · 书面方式](条文补录1201.lean#L637) · [第 20 条 · 条件义务](条文补录401.lean#L1250) · [第 21 条 · 可选办理方式](条文补录3101.lean#L530) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L404) · [23](山西省实施《中华人民共和国农村土地承包法》办法.lean#L51) · [第 24 条 · 义务](行为规范004.lean#L365) · [第 25 条 · 义务](行为规范004.lean#L369) · [第 26 条 · 并列两项任务](条文补录1101.lean#L416) · [第 27 条 · 义务](行为规范004.lean#L373) · [第 28 条 · 义务](行为规范004.lean#L377) · [第 29 条 · 两条可选路径核对](条文补录5301.lean#L81) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L207) · [第 31 条 · 明示办理依据和办理记录](条文补录10901.lean#L216) · [第 32 条 · 何时开始施行](条文补录001.lean#L2222) |
| [山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976) | 47 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L209) · [第 2 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L118) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 6 条 · 事项发生阶段核对](条文补录7001.lean#L131) · [第 7 条 · 义务](行为规范004.lean#L384) · [第 8 条 · 同一记录可选事项核对](条文补录6701.lean#L523) · [9](山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L11) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L298) · [第 11 条 · 义务](行为规范004.lean#L388) · [第 12 条 · 按项核对审议与决定事项](条文补录9301.lean#L301) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L318) · [第 15 条 · 可选办理方式](条文补录3101.lean#L544) · [第 16 条 · 阶段义务](条文补录501.lean#L483) · [第 17 条 · 按项核对审议与决定事项](条文补录9301.lean#L335) · [第 18 条 · 按项核对审议与决定事项](条文补录9301.lean#L352) · [第 19 条 · 条件义务](条文补录401.lean#L1263) · [第 20 条 · 条件义务](条文补录401.lean#L1276) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L369) · [第 22 条 · 义务](行为规范004.lean#L392) · [第 23 条 · 可选办理方式](条文补录3101.lean#L558) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L572) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L571) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L354) · [第 27 条 · 期限余量](数值规则.lean#L596) · [第 28 条 · 附件内容核对](条文补录3001.lean#L194) · [第 29 条 · 按项核对择一事由](条文补录9301.lean#L386) · [第 30 条 · 日数余量](条文补录001.lean#L2235) · [第 31 条 · 明示记载内容核对](条文补录3001.lean#L207) · [第 32 条 · 数量下限](条文补录101.lean#L930) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L584) · [第 34 条 · 条件义务](条文补录401.lean#L1289) · [第 35 条 · 明示前提的承办核对](条文补录10601.lean#L233) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 37 条 · 义务](行为规范004.lean#L396) · [第 38 条 · 明列事项的承办核对](条文补录10601.lean#L250) · [第 39 条 · 日数余量](条文补录001.lean#L2251) · [40](山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.lean#L30) · [第 41 条 · 义务](行为规范004.lean#L400) · [第 42 条 · 前件和对应事项之同时办理](条文补录19501.lean#L386) · [第 43 条 · 按项核对办理要求](条文补录9301.lean#L403) · [第 44 条 · 按项核对可选方式](条文补录9301.lean#L420) · [第 45 条 · 可选委托、授权及邀请](条文补录3101.lean#L572) · [第 46 条 · 义务](行为规范004.lean#L404) · [第 47 条 · 何时开始施行](条文补录14202.lean#L522) |
| [山西省实施《中华人民共和国国家通用语言文字法》办法](原文/山西省实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407) | 28 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L227) · [第 2 条 · 标准规范核对](条文补录1401.lean#L364) · [第 3 条 · 各级职责](条文补录701.lean#L781) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 5 条 · 明确事项核对](条文补录3001.lean#L220) · [第 6 条 · 义务](行为规范001.lean#L513) · [第 7 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 8 条 · 义务](行为规范001.lean#L517) · [第 9 条 · 义务](行为规范001.lean#L521) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 11 条 · 标准规范核对](条文补录1401.lean#L377) · [第 12 条 · 阶段义务](条文补录501.lean#L496) · [第 13 条 · 条件下的义务与禁止](条文补录601.lean#L963) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 16 条 · 规定要求核对](条文补录1401.lean#L390) · [第 17 条 · 书写行款的横竖方向](条文补录38801.lean#L7) · [第 18 条 · 标准规范核对](条文补录1401.lean#L403) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 20 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 21 条 · 层级职责核对](条文补录4701.lean#L208) · [第 22 条 · 组织职责核对](条文补录2801.lean#L390) · [第 23 条 · 组织活动](条文补录1701.lean#L285) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [25](山西省实施《中华人民共和国国家通用语言文字法》办法.lean#L11) · [26](山西省实施《中华人民共和国国家通用语言文字法》办法.lean#L41) · [第 27 条 · 适用语境与选择办理](条文补录13801.lean#L181) · [第 28 条 · 何时开始施行](条文补录14202.lean#L536) |
| [山西省实施《中华人民共和国国防动员法》办法](原文/山西省实施《中华人民共和国国防动员法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318) | 54 | [第 1 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L7) · [第 2 条 · 地域和事项](条文补录301.lean#L1163) · [第 3 条 · 协作与治理中的角色分配](条文补录34501.lean#L60) · [第 4 条 · 义务](行为规范004.lean#L411) · [5](山西省实施《中华人民共和国国防动员法》办法.lean#L11) · [第 6 条 · 义务](行为规范004.lean#L415) · [第 7 条 · 本级机关与本地层级的匹配](条文补录32014.lean#L27) · [第 8 条 · 分项义务](条文补录301.lean#L1179) · [第 9 条 · 地方机关的辖区与机构类别](条文补录32008.lean#L121) · [第 10 条 · 组织和机构的层级门槛](条文补录36301.lean#L59) · [第 11 条 · 同级机关与参照层级的匹配](条文补录32016.lean#L9) · [第 12 条 · 义务](行为规范004.lean#L419) · [第 13 条 · 义务](行为规范004.lean#L423) · [第 14 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L88) · [第 15 条 · 明示途径核对](条文补录2701.lean#L311) · [第 16 条 · 如实提供](条文补录1201.lean#L650) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L246) · [第 18 条 · 县级以上地方机关的种类和层级](条文补录32013.lean#L81) · [第 19 条 · 县级以上地方机关的种类和层级](条文补录32013.lean#L99) · [第 20 条 · 普遍禁止](条文补录701.lean#L794) · [第 21 条 · 条文主体的权限与职责类型](条文补录32402.lean#L8) · [第 22 条 · 义务](行为规范004.lean#L427) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 24 条 · 义务](行为规范004.lean#L431) · [第 25 条 · 履行方式限定核对](条文补录6201.lean#L138) · [第 26 条 · 所据情况和办理记录](条文补录10901.lean#L233) · [第 27 条 · 县级以上地方机关的种类和层级](条文补录32013.lean#L117) · [第 28 条 · 地方分句所列主体与事项类别](条文补录32015.lean#L71) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L418) · [第 30 条 · 县级以上地方机关的种类和层级](条文补录32013.lean#L135) · [第 31 条 · 义务](行为规范004.lean#L435) · [第 32 条 · 条文明列的对象与对应事项](条文补录46401.lean#L92) · [第 33 条 · 义务](行为规范004.lean#L439) · [第 34 条 · 义务](行为规范004.lean#L443) · [第 35 条 · 义务](行为规范004.lean#L447) · [第 36 条 · 制定文件](条文补录1601.lean#L519) · [第 37 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L27) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L403) · [第 39 条 · 条文明列的对象与对应事项](条文补录46401.lean#L109) · [第 40 条 · 义务](行为规范004.lean#L451) · [第 41 条 · 县级以上地方机关的种类和层级](条文补录32013.lean#L153) · [第 42 条 · 地方机关的辖区与机构类别](条文补录32008.lean#L137) · [第 43 条 · 结合情形核对](条文补录2701.lean#L324) · [44](山西省实施《中华人民共和国国防动员法》办法.lean#L28) · [第 45 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 46 条 · 义务](行为规范004.lean#L455) · [第 47 条 · 地方机关的辖区与机构类别](条文补录32008.lean#L153) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 49 条 · 地方机关的辖区与机构类别](条文补录32008.lean#L169) · [第 50 条 · 责任转致核对](条文补录3301.lean#L82) · [第 51 条 · 列举的两种以上主体身份](条文补录32002.lean#L23) · [第 52 条 · 罚款区间](数值规则.lean#L610) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 54 条 · 何时开始施行](条文补录32003.lean#L14) |
| [山西省实施《中华人民共和国国防教育法》办法](原文/山西省实施《中华人民共和国国防教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d092a5e41) | 26 | [第 1 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L24) · [第 2 条 · 教育类别的明示区分](条文补录32501.lean#L8) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L532) · [第 4 条 · 县级以上地方机关的种类和层级](条文补录32013.lean#L171) · [第 5 条 · 按并列称谓核对人员和机关范围](条文补录32012.lean#L71) · [6](山西省实施《中华人民共和国国防教育法》办法.lean#L11) · [第 7 条 · 办事时间与组织方式的限定](条文补录36402.lean#L29) · [第 8 条 · 按并列称谓核对人员和机关范围](条文补录32012.lean#L92) · [第 9 条 · 列举的两种以上主体身份](条文补录32002.lean#L38) · [第 10 条 · 行政区域与归属范围](条文补录32001.lean#L8) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L545) · [第 12 条 · 教育方式结合与方针要素](条文补录32502.lean#L8) · [第 13 条 · 义务](行为规范001.lean#L528) · [第 14 条 · 义务](行为规范001.lean#L532) · [第 15 条 · 条款指定单位与人员的关系](条文补录32902.lean#L9) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L558) · [第 17 条 · 义务](行为规范001.lean#L536) · [第 18 条 · 明示文件的援引方式与条款定位](条文补录34101.lean#L10) · [第 19 条 · 县级以上职责](条文补录701.lean#L807) · [第 20 条 · 规定要求核对](条文补录1401.lean#L416) · [21](山西省实施《中华人民共和国国防教育法》办法.lean#L31) · [第 22 条 · 义务](行为规范001.lean#L540) · [第 23 条 · 义务](行为规范001.lean#L544) · [第 24 条 · 并列处理与改正命令](条文补录32302.lean#L8) · [第 25 条 · 明示责任条件和处理类别](条文补录32301.lean#L24) · [第 26 条 · 何时开始施行](条文补录32003.lean#L28) |
| [山西省实施《中华人民共和国土地管理法》办法](原文/山西省实施《中华人民共和国土地管理法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562) | 48 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L245) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L132) · [第 3 条 · 义务](行为规范004.lean#L462) · [第 4 条 · 职责分工事项](条文补录801.lean#L656) · [第 5 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L147) · [第 6 条 · 禁止](行为规范004.lean#L466) · [第 7 条 · 义务](行为规范004.lean#L470) · [第 8 条 · 义务](行为规范004.lean#L474) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 11 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 12 条 · 各级职责](条文补录701.lean#L820) · [第 13 条 · 制定编制主体](条文补录2201.lean#L610) · [第 14 条 · 义务](行为规范004.lean#L478) · [第 15 条 · 前件合读与禁止行为](条文补录15301.lean#L425) · [第 16 条 · 县级以上职责](条文补录701.lean#L833) · [第 17 条 · 普遍禁止](条文补录701.lean#L846) · [18](山西省实施《中华人民共和国土地管理法》办法.lean#L11) · [第 19 条 · 义务](行为规范004.lean#L482) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 21 条 · 组织实施主体](条文补录2201.lean#L623) · [第 22 条 · 规定要求核对](条文补录1401.lean#L429) · [第 23 条 · 条件义务](条文补录401.lean#L1302) · [第 24 条 · 事项及完整规范内容核对·选择办理](条文补录15201.lean#L47) · [第 25 条 · 数量下限](条文补录101.lean#L942) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 27 条 · 数量下限](条文补录101.lean#L956) · [28](山西省实施《中华人民共和国土地管理法》办法.lean#L34) · [第 29 条 · 条件义务](条文补录401.lean#L1315) · [第 30 条 · 期限余量](数值规则.lean#L623) · [第 31 条 · 并列依据核对](条文补录2301.lean#L348) · [第 32 条 · 分句条件禁止](条文补录601.lean#L976) · [第 33 条 · 日数余量](条文补录001.lean#L2264) · [第 34 条 · 义务](行为规范004.lean#L486) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L663) · [第 36 条 · 制定编制主体](条文补录2201.lean#L636) · [第 37 条 · 数量下限](条文补录101.lean#L969) · [第 38 条 · 依法办理主体核对](条文补录5501.lean#L68) · [第 39 条 · 行动优先性核对](条文补录2501.lean#L286) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 41 条 · 追责前提及认定核对](条文补录13701.lean#L155) · [第 42 条 · 义务](行为规范004.lean#L490) · [第 43 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L66) · [第 44 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L137) · [第 45 条 · 罚款区间](条文补录001.lean#L2278) · [第 46 条 · 列举行为处分核对](条文补录3401.lean#L152) · [第 47 条 · 参照依据与可比性记录](条文补录13501.lean#L58) · [第 48 条 · 何时开始施行](条文补录001.lean#L2295) |
| [山西省实施《中华人民共和国城市居民委员会组织法》办法](原文/山西省实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504) | 27 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L263) · [第 2 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L384) · [第 4 条 · 逐项权利行使核对](条文补录7901.lean#L12) · [5](山西省实施《中华人民共和国城市居民委员会组织法》办法.lean#L11) · [第 6 条 · 办理管理主体](条文补录2201.lean#L649) · [第 7 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L10) · [8](山西省实施《中华人民共和国城市居民委员会组织法》办法.lean#L32) · [第 9 条 · 决定审批主体](条文补录2201.lean#L662) · [第 10 条 · 前件和对应事项之同时办理](条文补录19501.lean#L404) · [第 11 条 · 逐项分工核对](条文补录4301.lean#L268) · [第 12 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L48) · [第 13 条 · 可选行为记录](条文补录9901.lean#L221) · [14](山西省实施《中华人民共和国城市居民委员会组织法》办法.lean#L49) · [第 15 条 · 组织实施主体](条文补录2201.lean#L675) · [第 16 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L74) · [第 17 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 18 条 · 分期最低次数核对](条文补录5701.lean#L67) · [第 19 条 · 适用语境与禁止行为](条文补录13801.lean#L215) · [第 20 条 · 各级职责](条文补录701.lean#L859) · [第 21 条 · 指定主体实际经办的核对](条文补录14809.lean#L10) · [第 22 条 · 明列事项的承办核对](条文补录10601.lean#L267) · [第 23 条 · 条件授权分支核对](条文补录3701.lean#L432) · [第 24 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 25 条 · 直接负责事项](条文补录801.lean#L671) · [第 26 条 · 办理管理主体](条文补录2201.lean#L688) · [第 27 条 · 何时开始施行](条文补录14202.lean#L550) |
| [山西省实施《中华人民共和国妇女权益保障法》办法](原文/山西省实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d) | 64 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L281) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 3 条 · 义务](行为规范004.lean#L497) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 5 条 · 义务](行为规范004.lean#L501) · [第 6 条 · 分项义务](条文补录301.lean#L1204) · [7](山西省实施《中华人民共和国妇女权益保障法》办法.lean#L11) · [第 8 条 · 各级职责](条文补录701.lean#L872) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L642) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 11 条 · 义务](行为规范004.lean#L505) · [第 12 条 · 义务](行为规范004.lean#L509) · [第 13 条 · 义务](行为规范004.lean#L513) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L357) · [第 15 条 · 主体权利行使](条文补录901.lean#L740) · [第 16 条 · 阶段义务](条文补录501.lean#L509) · [第 17 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L110) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 20 条 · 禁止行为](条文补录001.lean#L2308) · [21](山西省实施《中华人民共和国妇女权益保障法》办法.lean#L27) · [第 22 条 · 普遍禁止](条文补录701.lean#L885) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L989) · [第 24 条 · 义务](行为规范004.lean#L517) · [第 25 条 · 义务](行为规范004.lean#L521) · [第 26 条 · 根据实际情况办理](条文补录1801.lean#L272) · [第 27 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L32) · [第 28 条 · 义务](行为规范004.lean#L525) · [第 29 条 · 分句条件义务](条文补录601.lean#L1002) · [第 30 条 · 明示途径核对](条文补录2701.lean#L363) · [第 31 条 · 义务](行为规范004.lean#L529) · [第 32 条 · 义务](行为规范004.lean#L533) · [第 33 条 · 义务](行为规范004.lean#L537) · [第 34 条 · 未满周岁](条文补录101.lean#L987) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L597) · [第 36 条 · 义务与禁止](条文补录601.lean#L1015) · [第 37 条 · 条件许可行为](条文补录901.lean#L753) · [第 38 条 · 依法履行事项核对](条文补录5501.lean#L82) · [第 39 条 · 义务](行为规范004.lean#L541) · [第 40 条 · 义务](行为规范004.lean#L545) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 42 条 · 义务](行为规范004.lean#L549) · [第 43 条 · 分句条件义务](条文补录601.lean#L1028) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L1041) · [第 45 条 · 鼓励与支持事项](条文补录1501.lean#L656) · [第 46 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 47 条 · 普遍禁止](条文补录701.lean#L898) · [第 48 条 · 义务](行为规范004.lean#L553) · [第 49 条 · 禁止](行为规范004.lean#L557) · [第 50 条 · 普遍禁止](条文补录701.lean#L911) · [第 51 条 · 并列两项任务](条文补录1101.lean#L429) · [第 52 条 · 禁止行为与对象同案核对](条文补录7601.lean#L508) · [第 53 条 · 分句条件义务](条文补录601.lean#L1054) · [第 54 条 · 当时履责分支核对](条文补录3701.lean#L446) · [第 55 条 · 义务接收对象核对](条文补录2901.lean#L124) · [第 56 条 · 加强工作力度核对](条文补录2801.lean#L416) · [第 57 条 · 义务](行为规范004.lean#L561) · [第 58 条 · 义务](行为规范004.lean#L565) · [第 59 条 · 义务](行为规范004.lean#L569) · [第 60 条 · 义务](行为规范004.lean#L573) · [第 61 条 · 许可条件与完整事项](条文补录2101.lean#L610) · [第 62 条 · 责任转致核对](条文补录3301.lean#L96) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L988) · [第 64 条 · 何时开始施行](条文补录001.lean#L2326) |
| [山西省实施《中华人民共和国工会法》办法](原文/山西省实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16) | 48 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L299) · [第 2 条 · 地方治理明确措施的记录](条文补录21101.lean#L126) · [第 3 条 · 并列禁止记录核对](条文补录10101.lean#L132) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L62) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L372) · [第 6 条 · 县级以上职责](条文补录701.lean#L924) · [第 7 条 · 听取职责核对](条文补录2801.lean#L429) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 9 条 · 县级以上职责](条文补录701.lean#L937) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L460) · [第 11 条 · 期限余量](数值规则.lean#L637) · [第 12 条 · 义务](行为规范004.lean#L580) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L586) · [第 14 条 · 义务](行为规范004.lean#L584) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 16 条 · 数量上限](条文补录101.lean#L1000) · [第 17 条 · 义务](行为规范004.lean#L588) · [第 18 条 · 工作日数余量](条文补录001.lean#L2339) · [19](山西省实施《中华人民共和国工会法》办法.lean#L11) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 22 条 · 数量上限](条文补录101.lean#L1012) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L597) · [第 24 条 · 条件义务](条文补录401.lean#L1328) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [第 29 条 · 日数余量](条文补录001.lean#L2354) · [第 30 条 · 及时办理](条文补录1201.lean#L676) · [第 31 条 · 条件禁止](条文补录401.lean#L1341) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L612) · [第 33 条 · 义务](行为规范004.lean#L592) · [第 34 条 · 分句条件义务](条文补录601.lean#L1067) · [第 35 条 · 会同办理](条文补录1201.lean#L689) · [第 36 条 · 推动职责核对](条文补录2801.lean#L442) · [第 37 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L610) · [第 39 条 · 按明文援引核对办理](条文补录9401.lean#L373) · [40](山西省实施《中华人民共和国工会法》办法.lean#L42) · [第 41 条 · 义务](行为规范004.lean#L596) · [第 42 条 · 并列行为核对](条文补录2301.lean#L362) · [第 43 条 · 两项禁止](条文补录601.lean#L1080) · [第 44 条 · 禁止行为与对象同案核对](条文补录7601.lean#L524) · [第 45 条 · 条件下的两项义务](条文补录601.lean#L1093) · [第 46 条 · 法律行政法规转致](条文补录1001.lean#L1001) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L221) · [第 48 条 · 何时开始施行](条文补录14202.lean#L567) |
| [山西省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/山西省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11) | 18 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L114) · [第 2 条 · 义务](行为规范004.lean#L603) · [第 3 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 4 条 · 期限余量](数值规则.lean#L651) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L390) · [第 6 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L71) · [第 7 条 · 条件义务](条文补录401.lean#L1354) · [8](山西省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11) · [9](山西省实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L36) · [第 10 条 · 行动优先性核对](条文补录2501.lean#L299) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L312) · [第 12 条 · 条件禁止](条文补录401.lean#L1367) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L632) · [第 14 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L192) · [第 15 条 · 依法履行事项核对](条文补录5501.lean#L96) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 17 条 · 履职行为行政处分核对](条文补录3401.lean#L166) · [第 18 条 · 何时开始施行](条文补录14202.lean#L581) |
| [山西省实施《中华人民共和国教师法》办法](原文/山西省实施《中华人民共和国教师法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 可选参照与事项核对](条文补录8501.lean#L179) · [第 3 条 · 办理程度核对](条文补录2501.lean#L325) · [第 4 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 5 条 · 两类引用要求核对](条文补录5201.lean#L387) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 7 条 · 权利行使逐份记录核对](条文补录9101.lean#L282) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 9 条 · 指定事件之后的办理记录](条文补录13601.lean#L90) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 11 条 · 普遍禁止](条文补录701.lean#L950) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [13](山西省实施《中华人民共和国教师法》办法.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 15 条 · 义务](行为规范001.lean#L551) · [16](山西省实施《中华人民共和国教师法》办法.lean#L27) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 19 条 · 事项发生阶段核对](条文补录7001.lean#L146) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 21 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 22 条 · 可选行为及其限定核对](条文补录7601.lean#L540) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L402) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L417) · [第 25 条 · 两类引用要求核对](条文补录5201.lean#L432) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [第 27 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L164) · [第 28 条 · 本项后果与明列前提下的追责前提及认定核对](条文补录19301.lean#L118) · [第 29 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L244) · [第 30 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L84) · [第 31 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L369) · [第 32 条 · 制定编制主体](条文补录2201.lean#L701) · [第 33 条 · 办理管理主体](条文补录2201.lean#L714) · [第 34 条 · 何时开始施行](条文补录14202.lean#L595) |
| [山西省实施《中华人民共和国村民委员会组织法》办法](原文/山西省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b) | 39 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 并列措施记录核对](条文补录11101.lean#L29) · [第 3 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 4 条 · 同一事项的多项并列要求](条文补录31901.lean#L23) · [第 5 条 · 义务](行为规范004.lean#L610) · [第 6 条 · 同句分段核对义务与义务](条文补录14812.lean#L12) · [第 7 条 · 分项义务](条文补录301.lean#L1225) · [第 8 条 · 义务](行为规范004.lean#L614) · [第 9 条 · 比例下限](条文补录101.lean#L1024) · [第 10 条 · 提前量](条文补录101.lean#L1038) · [第 11 条 · 清单职权适用](条文补录2001.lean#L139) · [12](山西省实施《中华人民共和国村民委员会组织法》办法.lean#L11) · [13](山西省实施《中华人民共和国村民委员会组织法》办法.lean#L33) · [第 14 条 · 可选行为记录](条文补录9901.lean#L240) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 16 条 · 任一情形](条文补录001.lean#L2367) · [第 17 条 · 过半数](条文补录101.lean#L1050) · [第 18 条 · 备案报送与收件事实](条文补录11601.lean#L47) · [第 19 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 20 条 · 协助职责核对](条文补录2801.lean#L455) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L372) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L190) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L161) · [第 24 条 · 分句条件义务](条文补录601.lean#L1106) · [第 25 条 · 日数余量](条文补录001.lean#L2387) · [第 26 条 · 列举事项的分项归属](条文补录12801.lean#L250) · [第 27 条 · 按项核对权利行使](条文补录9301.lean#L437) · [第 28 条 · 期限余量](数值规则.lean#L665) · [第 29 条 · 义务](行为规范004.lean#L618) · [第 30 条 · 日数余量](条文补录001.lean#L2404) · [第 31 条 · 日数余量](条文补录001.lean#L2418) · [第 32 条 · 日数余量](条文补录001.lean#L2436) · [第 33 条 · 义务](行为规范004.lean#L622) · [第 34 条 · 义务](行为规范004.lean#L626) · [第 35 条 · 明列事项的承办核对](条文补录10601.lean#L284) · [第 36 条 · 责令改正主体](条文补录2201.lean#L727) · [第 37 条 · 明列依据与办理记录核对](条文补录7401.lean#L281) · [第 38 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L44) · [第 39 条 · 何时开始施行](条文补录14202.lean#L612) |
| [山西省实施《中华人民共和国森林法》办法](原文/山西省实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L317) · [第 2 条 · 明示的遵守事项与依据](条文补录25501.lean#L25) · [第 3 条 · 层级履行核对](条文补录4701.lean#L223) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L556) · [第 5 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L90) · [第 6 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L79) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 8 条 · 明列经办方与办理记录](条文补录12401.lean#L87) · [第 9 条 · 义务接收对象核对](条文补录2901.lean#L138) · [第 10 条 · 编制文件](条文补录1601.lean#L623) · [第 11 条 · 并列行为核对](条文补录2301.lean#L376) · [第 12 条 · 可选行为记录](条文补录9901.lean#L259) · [13](山西省实施《中华人民共和国森林法》办法.lean#L11) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 15 条 · 两项政策用词核对](条文补录6401.lean#L67) · [16](山西省实施《中华人民共和国森林法》办法.lean#L37) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 18 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L26) · [第 19 条 · 明示选择分句的行使与保留](条文补录30201.lean#L55) · [第 20 条 · 义务](行为规范004.lean#L633) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L447) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 23 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 24 条 · 单独分句中的禁止行为](条文补录16401.lean#L299) · [第 25 条 · 县级以上职责](条文补录701.lean#L963) · [第 26 条 · 并列禁止记录核对](条文补录10101.lean#L152) · [第 27 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L188) · [第 28 条 · 义务](行为规范004.lean#L637) · [第 29 条 · 必经手续要求](条文补录3501.lean#L55) · [第 30 条 · 各级职责](条文补录701.lean#L976) · [第 31 条 · 义务](行为规范004.lean#L641) · [第 32 条 · 可选行为记录](条文补录9901.lean#L278) · [第 33 条 · 义务](行为规范004.lean#L645) · [第 34 条 · 义务](行为规范004.lean#L649) · [第 35 条 · 各级职责](条文补录701.lean#L989) · [第 36 条 · 义务](行为规范004.lean#L653) · [第 37 条 · 普遍禁止](条文补录701.lean#L1002) · [第 38 条 · 首项核对办理要求](条文补录17501.lean#L117) · [第 39 条 · 禁止](行为规范004.lean#L657) · [第 40 条 · 倍数罚款](条文补录101.lean#L1064) · [第 41 条 · 罚款区间](数值规则.lean#L678) · [第 42 条 · 处理依据转引核对](条文补录13701.lean#L173) · [第 43 条 · 追责前提及认定核对](条文补录13701.lean#L191) · [第 44 条 · 办理事项与权限核对](条文补录9801.lean#L138) · [第 45 条 · 条件许可行为](条文补录901.lean#L766) · [第 46 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 47 条 · 办理管理主体](条文补录2201.lean#L740) · [第 48 条 · 何时开始施行](条文补录18101.lean#L45) |
| [山西省实施《中华人民共和国民办教育促进法》办法](原文/山西省实施《中华人民共和国民办教育促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950) | 37 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L131) · [第 2 条 · 民办教育与学校组织属性](条文补录37401.lean#L6) · [第 3 条 · 义务](行为规范004.lean#L664) · [第 4 条 · 义务](行为规范004.lean#L668) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 6 条 · 鼓励事项](条文补录1501.lean#L670) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 8 条 · 主体许可行为](条文补录901.lean#L779) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L474) · [第 10 条 · 义务](行为规范004.lean#L672) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L317) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 13 条 · 数量上限](条文补录101.lean#L1083) · [第 14 条 · 期限余量](数值规则.lean#L691) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L522) · [第 16 条 · 义务](行为规范004.lean#L676) · [第 17 条 · 义务](行为规范004.lean#L680) · [第 18 条 · 鼓励事项](条文补录1501.lean#L684) · [第 19 条 · 两项义务分句核对](条文补录4901.lean#L97) · [第 20 条 · 登记备案要求](条文补录2401.lean#L219) · [第 21 条 · 学生待遇的比较对象和相同事项](条文补录36602.lean#L8) · [22](山西省实施《中华人民共和国民办教育促进法》办法.lean#L11) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L296) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L408) · [第 25 条 · 两项禁止](条文补录601.lean#L1119) · [第 26 条 · 义务](行为规范004.lean#L684) · [第 27 条 · 分句条件义务](条文补录601.lean#L1132) · [第 28 条 · 主体许可行为](条文补录901.lean#L792) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L205) · [第 30 条 · 普遍禁止](条文补录701.lean#L1015) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L1145) · [32](山西省实施《中华人民共和国民办教育促进法》办法.lean#L34) · [第 33 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L262) · [第 34 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 35 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L280) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L572) · [第 37 条 · 何时开始施行](条文补录14202.lean#L626) |
| [山西省实施《中华人民共和国渔业法》办法](原文/山西省实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 地域和事项](条文补录301.lean#L1251) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 4 条 · 按引导语核对前两项义务](条文补录16301.lean#L300) · [第 5 条 · 办理管理主体](条文补录2201.lean#L753) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L488) · [第 9 条 · 条件义务](条文补录401.lean#L1380) · [10](山西省实施《中华人民共和国渔业法》办法.lean#L11) · [第 11 条 · 两条可选路径核对](条文补录5301.lean#L95) · [12](山西省实施《中华人民共和国渔业法》办法.lean#L30) · [第 13 条 · 单独分句中的履行义务](条文补录16401.lean#L335) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 16 条 · 条件禁止](条文补录401.lean#L1393) · [第 17 条 · 并列行为核对](条文补录2301.lean#L390) · [第 18 条 · 条件许可行为](条文补录901.lean#L805) · [第 19 条 · 条件义务](条文补录401.lean#L1406) · [第 20 条 · 县级以上职责](条文补录701.lean#L1028) · [第 21 条 · 条件义务](条文补录401.lean#L1419) · [第 22 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L41) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L403) · [第 24 条 · 义务](行为规范004.lean#L691) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 27 条 · 文书及材料核对](条文补录3001.lean#L233) · [第 28 条 · 条件许可行为](条文补录901.lean#L818) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 30 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L78) · [第 31 条 · 罚款上限](条文补录101.lean#L1096) · [第 32 条 · 罚款上限](条文补录101.lean#L1107) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 34 条 · 罚款上限](条文补录101.lean#L1118) · [第 35 条 · 罚款上限](条文补录101.lean#L1129) · [第 36 条 · 任一情形](条文补录001.lean#L2450) · [第 37 条 · 罚款上限](条文补录101.lean#L1140) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1014) · [第 39 条 · 何时开始施行](条文补录14202.lean#L640) |
| [山西省实施《中华人民共和国科学技术普及法》办法](原文/山西省实施《中华人民共和国科学技术普及法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d6e9851188) | 29 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L335) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L426) · [第 4 条 · 单独分句中的履行义务](条文补录16401.lean#L353) · [第 5 条 · 义务](行为规范001.lean#L558) · [第 6 条 · 义务](行为规范001.lean#L562) · [第 7 条 · 职责分工事项](条文补录801.lean#L686) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 10 条 · 义务限定核对·依据或标准](条文补录10001.lean#L159) · [第 11 条 · 并列行动分别核对](条文补录6001.lean#L220) · [第 12 条 · 普遍禁止](条文补录701.lean#L1041) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [14](山西省实施《中华人民共和国科学技术普及法》办法.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L566) · [第 16 条 · 义务](行为规范001.lean#L570) · [第 17 条 · 鼓励事项](条文补录1501.lean#L698) · [第 18 条 · 义务](行为规范001.lean#L574) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 20 条 · 数量下限](条文补录101.lean#L1151) · [第 21 条 · 义务](行为规范001.lean#L578) · [第 22 条 · 条件许可行为](条文补录901.lean#L831) · [第 23 条 · 鼓励事项](条文补录1501.lean#L712) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L462) · [第 25 条 · 层级履行核对](条文补录4701.lean#L238) · [26](山西省实施《中华人民共和国科学技术普及法》办法.lean#L37) · [第 27 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L298) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L180) · [第 29 条 · 何时开始施行](条文补录14202.lean#L657) |
| [山西省实施《中华人民共和国老年人权益保障法》办法](原文/山西省实施《中华人民共和国老年人权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670) | 49 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L353) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 4 条 · 义务](行为规范004.lean#L698) · [第 5 条 · 义务](行为规范004.lean#L702) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L1054) · [第 7 条 · 县级以上职责](条文补录701.lean#L1067) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L235) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L250) · [第 10 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L181) · [第 11 条 · 义务](行为规范004.lean#L706) · [第 12 条 · 同案履行及禁止核对](条文补录6001.lean#L265) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L176) · [第 14 条 · 并列禁止记录核对](条文补录10101.lean#L172) · [15](山西省实施《中华人民共和国老年人权益保障法》办法.lean#L11) · [第 16 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L92) · [第 17 条 · 义务](行为规范004.lean#L710) · [第 18 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [第 19 条 · 义务](行为规范004.lean#L714) · [第 20 条 · 鼓励事项](条文补录1501.lean#L726) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 22 条 · 履行方式限定核对](条文补录6201.lean#L154) · [第 23 条 · 义务](行为规范004.lean#L718) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L636) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 26 条 · 义务](行为规范004.lean#L722) · [第 27 条 · 分句条件义务](条文补录601.lean#L1158) · [第 28 条 · 可选办理方式](条文补录3101.lean#L600) · [29](山西省实施《中华人民共和国老年人权益保障法》办法.lean#L25) · [第 30 条 · 义务](行为规范004.lean#L726) · [第 31 条 · 义务](行为规范004.lean#L730) · [第 32 条 · 义务](行为规范004.lean#L734) · [第 33 条 · 义务](行为规范004.lean#L738) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L740) · [第 35 条 · 鼓励事项](条文补录1501.lean#L754) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [第 37 条 · 清单权利适用](条文补录2001.lean#L153) · [第 38 条 · 义务](行为规范004.lean#L742) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 40 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L96) · [第 41 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [第 42 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 43 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L66) · [第 44 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 45 条 · 罚款区间](数值规则.lean#L704) · [第 46 条 · 罚款区间](条文补录001.lean#L2466) · [第 47 条 · 责令事项核对](条文补录2601.lean#L68) · [第 48 条 · 适用语境与选择办理](条文补录13801.lean#L249) · [第 49 条 · 何时开始施行](条文补录14202.lean#L671) |
| [山西省实施《中华人民共和国职业教育法》办法](原文/山西省实施《中华人民共和国职业教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 地域和事项](条文补录301.lean#L1267) · [第 3 条 · 义务](行为规范004.lean#L749) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [第 5 条 · 职责分工事项](条文补录801.lean#L701) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L588) · [第 7 条 · 实际情况和需要核对](条文补录7401.lean#L311) · [第 8 条 · 支持事项](条文补录1501.lean#L768) · [第 9 条 · 鼓励事项](条文补录1501.lean#L782) · [第 10 条 · 义务](行为规范004.lean#L753) · [第 11 条 · 义务](行为规范004.lean#L757) · [第 12 条 · 办理程度核对](条文补录2501.lean#L338) · [第 13 条 · 两类引用要求核对](条文补录5201.lean#L477) · [第 14 条 · 支持事项](条文补录1501.lean#L796) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L389) · [16](山西省实施《中华人民共和国职业教育法》办法.lean#L11) · [第 17 条 · 义务](行为规范004.lean#L761) · [第 18 条 · 义务](行为规范004.lean#L765) · [第 19 条 · 依规办理核对](条文补录3801.lean#L68) · [第 20 条 · 义务](行为规范004.lean#L769) · [第 21 条 · 县级以上职责](条文补录701.lean#L1080) · [第 22 条 · 政策表述与资格](条文补录1901.lean#L783) · [第 23 条 · 鼓励事项](条文补录1501.lean#L810) · [第 24 条 · 义务](行为规范004.lean#L773) · [第 25 条 · 义务](行为规范004.lean#L777) · [第 26 条 · 义务](行为规范004.lean#L781) · [第 27 条 · 义务](行为规范004.lean#L785) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 29 条 · 义务](行为规范004.lean#L789) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L326) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 33 条 · 义务](行为规范004.lean#L793) · [第 34 条 · 义务](行为规范004.lean#L797) · [35](山西省实施《中华人民共和国职业教育法》办法.lean#L35) · [第 36 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L43) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 38 条 · 何时开始施行](条文补录001.lean#L2479) |
| [山西省实施《中华人民共和国道路交通安全法》办法](原文/山西省实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1) | 94 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L148) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 3 条 · 义务](行为规范004.lean#L804) · [第 4 条 · 义务](行为规范004.lean#L808) · [第 5 条 · 义务](行为规范004.lean#L812) · [第 6 条 · 直接负责事项](条文补录801.lean#L716) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 8 条 · 义务](行为规范004.lean#L816) · [第 9 条 · 逐年活动日期核对](条文补录14801.lean#L11) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 11 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L207) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L266) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 14 条 · 明示并列义务同案核对](条文补录15005.lean#L11) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L604) · [第 16 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L219) · [第 17 条 · 分句条件禁止](条文补录601.lean#L1171) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 19 条 · 可选行为记录](条文补录9901.lean#L297) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 21 条 · 义务](行为规范004.lean#L820) · [第 22 条 · 办理场合与履行记录](条文补录10701.lean#L444) · [23](山西省实施《中华人民共和国道路交通安全法》办法.lean#L11) · [第 24 条 · 阶段义务](条文补录501.lean#L535) · [第 25 条 · 周期办理](条文补录1201.lean#L702) · [第 26 条 · 条件义务](条文补录401.lean#L1432) · [第 27 条 · 擅自行为限制](条文补录1301.lean#L663) · [第 28 条 · 符合要求核对](条文补录3801.lean#L96) · [第 29 条 · 禁止](行为规范004.lean#L824) · [第 30 条 · 规定要求核对](条文补录1401.lean#L442) · [第 31 条 · 条件义务](条文补录401.lean#L1445) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L620) · [第 33 条 · 单独分句中的履行义务](条文补录16401.lean#L371) · [第 34 条 · 阶段义务](条文补录501.lean#L548) · [第 35 条 · 条件义务](条文补录401.lean#L1458) · [第 36 条 · 禁止行为与对象同案核对](条文补录7601.lean#L636) · [第 37 条 · 禁止](行为规范004.lean#L828) · [第 38 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L101) · [第 39 条 · 单项禁止记录核对](条文补录14803.lean#L12) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 41 条 · 逐项履行和适用性核对](条文补录7901.lean#L32) · [第 42 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 44 条 · 应急车道行驶停车禁令](条文补录40203.lean#L7) · [第 45 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 46 条 · 阶段义务](条文补录501.lean#L561) · [第 47 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L234) · [第 48 条 · 义务](行为规范004.lean#L832) · [第 49 条 · 并列三项任务](条文补录1101.lean#L442) · [第 50 条 · 义务](行为规范004.lean#L836) · [第 51 条 · 立即办理](条文补录1201.lean#L715) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L1184) · [第 53 条 · 分句条件义务](条文补录601.lean#L1197) · [第 54 条 · 制度运行与推行核对](条文补录7201.lean#L116) · [第 55 条 · 明列依据与办理记录核对](条文补录7401.lean#L341) · [第 56 条 · 前件和对应事项之事实前提](条文补录19501.lean#L422) · [第 57 条 · 单独分句中的履行义务](条文补录16401.lean#L389) · [第 58 条 · 义务](行为规范004.lean#L840) · [第 59 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 60 条 · 义务](行为规范004.lean#L844) · [第 61 条 · 日数余量](条文补录001.lean#L2492) · [第 62 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L102) · [第 63 条 · 禁止](行为规范004.lean#L848) · [第 64 条 · 义务](行为规范004.lean#L852) · [65](山西省实施《中华人民共和国道路交通安全法》办法.lean#L36) · [第 66 条 · 列举行为择一核对](条文补录4201.lean#L235) · [第 67 条 · 列举行为择一核对](条文补录4201.lean#L249) · [第 68 条 · 列举行为择一核对](条文补录4201.lean#L263) · [第 69 条 · 列举行为择一核对](条文补录4201.lean#L277) · [第 70 条 · 列举行为择一核对](条文补录4201.lean#L291) · [第 71 条 · 列举行为择一核对](条文补录4201.lean#L305) · [第 72 条 · 列举行为择一核对](条文补录4201.lean#L319) · [第 73 条 · 列举行为择一核对](条文补录4201.lean#L333) · [第 74 条 · 列举行为择一核对](条文补录4201.lean#L347) · [第 75 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 76 条 · 列举行为择一核对](条文补录4201.lean#L361) · [第 77 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L136) · [第 78 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L198) · [第 79 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L154) · [第 80 条 · 罚款区间](数值规则.lean#L717) · [第 81 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L173) · [第 82 条 · 处罚条件及认定核对](条文补录13701.lean#L209) · [第 83 条 · 单独分句中的选择办理](条文补录16401.lean#L407) · [第 84 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L113) · [第 85 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L11) · [第 86 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L164) · [第 87 条 · 单独分句中的禁止行为](条文补录16401.lean#L425) · [第 88 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 89 条 · 罚款区间](条文补录001.lean#L2506) · [第 90 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L437) · [第 91 条 · 限定方式与履行义务](条文补录13801.lean#L283) · [第 92 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 93 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L316) · [第 94 条 · 何时开始施行](条文补录14202.lean#L685) |
| [山西省实施《中华人民共和国野生动物保护法》办法](原文/山西省实施《中华人民共和国野生动物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1) | 37 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L165) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 并列义务](条文补录401.lean#L1471) · [第 4 条 · 野生动物交易的目的限制](条文补录38203.lean#L7) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 6 条 · 野生动物猎捕的目的限制](条文补录38204.lean#L7) · [第 7 条 · 履行时间限定核对](条文补录6201.lean#L170) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L603) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L492) · [第 10 条 · 办理程度核对](条文补录2501.lean#L351) · [第 11 条 · 义务](行为规范004.lean#L859) · [第 12 条 · 条件义务](条文补录401.lean#L1484) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L280) · [第 14 条 · 前件合读与禁止行为](条文补录15301.lean#L605) · [15](山西省实施《中华人民共和国野生动物保护法》办法.lean#L11) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L507) · [第 17 条 · 条件义务](条文补录401.lean#L1497) · [第 18 条 · 阶段义务](条文补录501.lean#L574) · [第 19 条 · 分项核对（科研例外）](条文补录46403.lean#L7) · [第 20 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 21 条 · 所在地适用对象与文件或任务的关系](条文补录43201.lean#L24) · [第 22 条 · 条件义务](条文补录401.lean#L1510) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L191) · [第 24 条 · 机关承办候选逐项核对](条文补录6601.lean#L90) · [第 25 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L191) · [第 26 条 · 罚款区间](条文补录001.lean#L2520) · [第 27 条 · 罚款区间](条文补录002.lean#L14) · [第 28 条 · 罚款区间](条文补录002.lean#L27) · [第 29 条 · 罚款区间](数值规则.lean#L731) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L351) · [第 31 条 · 倍数罚款](条文补录101.lean#L1168) · [第 32 条 · 事项与原文指定办理方](条文补录18801.lean#L130) · [第 33 条 · 同版引条前件](条文补录10201.lean#L84) · [第 34 条 · 司法机关追究分支](条文补录1001.lean#L1040) · [第 35 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L209) · [36](山西省实施《中华人民共和国野生动物保护法》办法.lean#L26) · [第 37 条 · 何时开始施行](条文补录14401.lean#L28) |
| [山西省实施《中华人民共和国集会游行示威法》办法](原文/山西省实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450) | 32 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L371) · [第 2 条 · 行动合法性核对](条文补录2501.lean#L364) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 4 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L24) · [5](山西省实施《中华人民共和国集会游行示威法》办法.lean#L11) · [第 6 条 · 禁止](行为规范004.lean#L866) · [第 7 条 · 主语或事项与履行记录](条文补录14806.lean#L30) · [第 8 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L454) · [第 9 条 · 条件义务](条文补录401.lean#L1523) · [第 10 条 · 条件权利行使](条文补录901.lean#L844) · [11](山西省实施《中华人民共和国集会游行示威法》办法.lean#L26) · [第 12 条 · 任一情形](条文补录002.lean#L40) · [第 13 条 · 任一情形](条文补录002.lean#L58) · [第 14 条 · 期限余量](数值规则.lean#L744) · [第 15 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L73) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 20 条 · 条件禁止](条文补录401.lean#L1536) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 23 条 · 任一情形](条文补录002.lean#L75) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L440) · [第 25 条 · 条文明列的对象与对应事项](条文补录46401.lean#L126) · [第 26 条 · 首项核对列明范围](条文补录17501.lean#L138) · [第 27 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L471) · [第 28 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L181) · [第 29 条 · 追责前提及认定核对](条文补录13701.lean#L227) · [第 30 条 · 须事先取得批准](条文补录1301.lean#L741) · [第 31 条 · 指定办理主体与事项](条文补录19601.lean#L51) · [第 32 条 · 何时开始施行](条文补录14202.lean#L699) |
| [山西省实施《中华人民共和国高等教育法》办法](原文/山西省实施《中华人民共和国高等教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L881) · [第 2 条 · 地域和事项](条文补录301.lean#L1283) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L462) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L401) · [第 6 条 · 职责分工事项](条文补录801.lean#L731) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L377) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L259) · [第 9 条 · 义务](行为规范004.lean#L873) · [第 10 条 · 义务](行为规范004.lean#L877) · [第 11 条 · 支持事项](条文补录1501.lean#L824) · [第 12 条 · 义务](行为规范004.lean#L881) · [第 13 条 · 义务](行为规范004.lean#L885) · [14](山西省实施《中华人民共和国高等教育法》办法.lean#L11) · [第 15 条 · 义务](行为规范004.lean#L889) · [第 16 条 · 义务](行为规范004.lean#L893) · [第 17 条 · 义务](行为规范004.lean#L897) · [第 18 条 · 义务](行为规范004.lean#L901) · [第 19 条 · 义务](行为规范004.lean#L905) · [第 20 条 · 义务](行为规范004.lean#L909) · [第 21 条 · 义务](行为规范004.lean#L913) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L619) · [第 23 条 · 义务](行为规范004.lean#L917) · [第 24 条 · 义务](行为规范004.lean#L921) · [第 25 条 · 义务](行为规范004.lean#L925) · [第 26 条 · 义务](行为规范004.lean#L929) · [第 27 条 · 义务](行为规范004.lean#L933) · [第 28 条 · 县级以上职责](条文补录701.lean#L1093) · [第 29 条 · 义务](行为规范004.lean#L937) · [第 30 条 · 鼓励事项](条文补录1501.lean#L838) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L298) · [第 32 条 · 义务](行为规范004.lean#L941) · [第 33 条 · 义务](行为规范004.lean#L945) · [第 34 条 · 制定编制主体](条文补录2201.lean#L766) · [35](山西省实施《中华人民共和国高等教育法》办法.lean#L26) · [第 36 条 · 义务](行为规范004.lean#L949) · [第 37 条 · 并列三项任务](条文补录1101.lean#L455) · [第 38 条 · 并列四项任务](条文补录1101.lean#L468) · [第 39 条 · 义务](行为规范004.lean#L953) · [第 40 条 · 列明单位的具体履职事项](条文补录23601.lean#L10) · [第 41 条 · 何时开始施行](条文补录002.lean#L91) |
| [山西省家庭教育促进条例](原文/山西省家庭教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130165e572c4130095) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L896) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L147) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 4 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 5 条 · 义务](行为规范001.lean#L585) · [第 6 条 · 层级职责核对](条文补录4701.lean#L253) · [第 7 条 · 直接负责事项](条文补录801.lean#L746) · [第 8 条 · 义务](行为规范001.lean#L589) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L114) · [10](山西省家庭教育促进条例.lean#L11) · [第 11 条 · 分项义务](条文补录301.lean#L1299) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L635) · [第 13 条 · 列举情形之一](条文补录301.lean#L1318) · [第 14 条 · 义务](行为规范001.lean#L593) · [第 15 条 · 义务](行为规范001.lean#L597) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L651) · [第 17 条 · 义务](行为规范001.lean#L601) · [第 18 条 · 义务](行为规范001.lean#L605) · [第 19 条 · 县级以上职责](条文补录701.lean#L1106) · [第 20 条 · 义务](行为规范001.lean#L609) · [第 21 条 · 县级以上职责](条文补录701.lean#L1119) · [第 22 条 · 主体许可行为](条文补录901.lean#L857) · [第 23 条 · 义务](行为规范001.lean#L613) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L649) · [第 25 条 · 及时办理](条文补录1201.lean#L728) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 28 条 · 引导职责核对](条文补录2801.lean#L468) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L390) · [第 30 条 · 鼓励事项](条文补录1501.lean#L852) · [第 31 条 · 义务](行为规范001.lean#L617) · [第 32 条 · 鼓励事项](条文补录1501.lean#L866) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L481) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1053) · [35](山西省家庭教育促进条例.lean#L26) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1066) · [第 37 条 · 何时开始施行](条文补录14202.lean#L716) |
| [山西省家庭暴力预防和处置办法](原文/山西省家庭暴力预防和处置办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017858da49bd7907) | 25 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L162) · [第 3 条 · 义务](行为规范001.lean#L624) · [第 4 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L196) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L115) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L1132) · [7](山西省家庭暴力预防和处置办法.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L628) · [第 9 条 · 义务](行为规范001.lean#L632) · [第 10 条 · 义务](行为规范001.lean#L636) · [第 11 条 · 主体许可行为](条文补录901.lean#L870) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L284) · [第 13 条 · 县级以上职责](条文补录701.lean#L1145) · [第 14 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L30) · [15](山西省家庭暴力预防和处置办法.lean#L26) · [第 16 条 · 及时办理](条文补录1201.lean#L741) · [第 17 条 · 及时办理](条文补录1201.lean#L754) · [第 18 条 · 及时办理](条文补录1201.lean#L767) · [第 19 条 · 数量上限](条文补录101.lean#L1182) · [第 20 条 · 数量上限](条文补录101.lean#L1194) · [第 21 条 · 义务](行为规范001.lean#L640) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L880) · [第 23 条 · 并列行动分别核对](条文补录6001.lean#L295) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L1079) · [第 25 条 · 何时开始施行](条文补录14401.lean#L45) |
| [山西省小杂粮保护促进条例](原文/山西省小杂粮保护促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L911) · [第 2 条 · 地域和事项](条文补录301.lean#L1337) · [第 3 条 · 并列原则核对](条文补录1401.lean#L455) · [第 4 条 · 义务](行为规范004.lean#L960) · [第 5 条 · 直接负责事项](条文补录801.lean#L761) · [第 6 条 · 义务](行为规范004.lean#L964) · [第 7 条 · 义务](行为规范004.lean#L968) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L222) · [第 9 条 · 结合特定情况办理](条文补录1801.lean#L311) · [第 10 条 · 直接负责事项](条文补录801.lean#L776) · [第 11 条 · 义务](行为规范004.lean#L972) · [第 12 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L41) · [第 13 条 · 义务](行为规范004.lean#L976) · [第 14 条 · 义务](行为规范004.lean#L980) · [第 15 条 · 义务](行为规范004.lean#L984) · [第 16 条 · 义务](行为规范004.lean#L988) · [第 17 条 · 义务](行为规范004.lean#L992) · [第 18 条 · 义务](行为规范004.lean#L996) · [第 19 条 · 义务](行为规范004.lean#L1000) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 21 条 · 县级以上职责](条文补录701.lean#L1158) · [第 22 条 · 义务](行为规范004.lean#L1004) · [第 23 条 · 义务](行为规范004.lean#L1008) · [第 24 条 · 义务](行为规范004.lean#L1012) · [第 25 条 · 义务](行为规范004.lean#L1016) · [26](山西省小杂粮保护促进条例.lean#L11) · [第 27 条 · 义务](行为规范004.lean#L1020) · [第 28 条 · 县级以上职责](条文补录701.lean#L1171) · [29](山西省小杂粮保护促进条例.lean#L26) · [第 30 条 · 义务](行为规范004.lean#L1024) · [第 31 条 · 义务](行为规范004.lean#L1028) · [第 32 条 · 单类引用要求核对](条文补录5201.lean#L522) · [第 33 条 · 办理事项与权限核对](条文补录9801.lean#L156) · [第 34 条 · 何时开始施行](条文补录002.lean#L104) |
| [山西省就业促进条例](原文/山西省就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L926) · [第 2 条 · 加强工作](条文补录1701.lean#L298) · [第 3 条 · 义务](行为规范004.lean#L1035) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L1184) · [第 5 条 · 义务](行为规范004.lean#L1039) · [第 6 条 · 义务](行为规范004.lean#L1043) · [第 7 条 · 义务](行为规范004.lean#L1047) · [第 8 条 · 义务](行为规范004.lean#L1051) · [9](山西省就业促进条例.lean#L11) · [10](山西省就业促进条例.lean#L31) · [第 11 条 · 实际情况和需要核对](条文补录7401.lean#L356) · [第 12 条 · 义务](行为规范004.lean#L1055) · [第 13 条 · 义务](行为规范004.lean#L1059) · [第 14 条 · 义务](行为规范004.lean#L1063) · [第 15 条 · 义务](行为规范004.lean#L1067) · [第 16 条 · 主体许可行为](条文补录901.lean#L883) · [第 17 条 · 义务](行为规范004.lean#L1071) · [第 18 条 · 义务](行为规范004.lean#L1075) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L300) · [第 20 条 · 可选办理方式](条文补录3101.lean#L614) · [第 21 条 · 期限余量](数值规则.lean#L757) · [第 22 条 · 日数余量](条文补录002.lean#L117) · [第 23 条 · 条件许可行为](条文补录901.lean#L896) · [第 24 条 · 义务](行为规范004.lean#L1079) · [第 25 条 · 转引依据与办理记录](条文补录13501.lean#L90) · [第 26 条 · 义务](行为规范004.lean#L1083) · [第 27 条 · 鼓励事项](条文补录1501.lean#L894) · [第 28 条 · 义务](行为规范004.lean#L1087) · [第 29 条 · 责任转致核对](条文补录3301.lean#L110) · [第 30 条 · 处分对象与直接责任核对](条文补录8701.lean#L91) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 32 条 · 罚款区间](条文补录002.lean#L131) · [第 33 条 · 罚款区间](条文补录002.lean#L144) · [第 34 条 · 罚款区间](条文补录002.lean#L157) · [第 35 条 · 列举行为处分核对](条文补录3401.lean#L194) · [第 36 条 · 何时开始施行](条文补录14202.lean#L730) |
| [山西省工程建设项目招标投标条例](原文/山西省工程建设项目招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L941) · [第 2 条 · 地域和事项](条文补录301.lean#L1353) · [第 3 条 · 按项核对办理要求](条文补录9301.lean#L454) · [第 4 条 · 并列原则核对](条文补录1401.lean#L468) · [第 5 条 · 条件与规范方向核对](条文补录7001.lean#L206) · [第 6 条 · 单独分句中的履行义务](条文补录16401.lean#L443) · [第 7 条 · 按明文援引核对办理](条文补录9401.lean#L392) · [第 8 条 · 条件义务](条文补录401.lean#L1549) · [第 9 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L204) · [第 10 条 · 禁止](行为规范004.lean#L1094) · [第 11 条 · 条件义务](条文补录401.lean#L1562) · [第 12 条 · 数量下限](条文补录101.lean#L1208) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 14 条 · 两项禁止](条文补录601.lean#L1210) · [第 15 条 · 逐项禁令核对](条文补录4301.lean#L316) · [第 16 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L49) · [第 17 条 · 普遍禁止](条文补录701.lean#L1197) · [第 18 条 · 主体许可行为](条文补录901.lean#L909) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L662) · [第 20 条 · 列举的两种以上主体身份](条文补录31801.lean#L38) · [第 21 条 · 条件义务](条文补录401.lean#L1575) · [第 22 条 · 期限余量](数值规则.lean#L774) · [第 23 条 · 日数余量](条文补录002.lean#L170) · [24](山西省工程建设项目招标投标条例.lean#L11) · [第 25 条 · 日数余量](条文补录002.lean#L184) · [第 26 条 · 义务](行为规范004.lean#L1098) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L418) · [第 28 条 · 可选行为记录](条文补录9901.lean#L316) · [29](山西省工程建设项目招标投标条例.lean#L39) · [第 30 条 · 义务](行为规范004.lean#L1102) · [第 31 条 · 义务](行为规范004.lean#L1106) · [第 32 条 · 处罚转致核对](条文补录3301.lean#L124) · [第 33 条 · 罚款区间](条文补录002.lean#L204) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 35 条 · 本项后果与明列前提下的赔偿和致损归属核对](条文补录19301.lean#L172) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 37 条 · 列举行为行政处分核对](条文补录3401.lean#L208) · [第 38 条 · 何时开始施行](条文补录14202.lean#L744) |
| [山西省平安建设条例](原文/山西省平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a5f776d331b28) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L956) · [第 2 条 · 地域和事项](条文补录301.lean#L1369) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L236) · [第 4 条 · 义务](行为规范001.lean#L647) · [第 5 条 · 义务](行为规范001.lean#L651) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L667) · [第 7 条 · 分项义务](条文补录301.lean#L1386) · [第 8 条 · 义务](行为规范001.lean#L655) · [第 9 条 · 分项义务](条文补录301.lean#L1408) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 11 条 · 义务](行为规范001.lean#L659) · [第 12 条 · 义务](行为规范001.lean#L663) · [第 13 条 · 义务](行为规范001.lean#L667) · [第 14 条 · 义务](行为规范001.lean#L671) · [15](山西省平安建设条例.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L675) · [第 17 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L79) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 19 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L679) · [第 21 条 · 义务](行为规范001.lean#L683) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 23 条 · 义务](行为规范001.lean#L687) · [第 24 条 · 义务](行为规范001.lean#L691) · [第 25 条 · 义务](行为规范001.lean#L695) · [第 26 条 · 义务](行为规范001.lean#L699) · [第 27 条 · 义务](行为规范001.lean#L703) · [第 28 条 · 并列四项任务](条文补录1101.lean#L481) · [29](山西省平安建设条例.lean#L33) · [第 30 条 · 义务](行为规范001.lean#L707) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L683) · [第 32 条 · 义务](行为规范001.lean#L711) · [第 33 条 · 会同办理](条文补录1201.lean#L780) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 35 条 · 义务](行为规范001.lean#L715) · [第 36 条 · 义务](行为规范001.lean#L719) · [第 37 条 · 义务](行为规范001.lean#L723) · [第 38 条 · 义务](行为规范001.lean#L727) · [第 39 条 · 义务](行为规范001.lean#L731) · [第 40 条 · 义务](行为规范001.lean#L735) · [第 41 条 · 义务](行为规范001.lean#L739) · [第 42 条 · 义务](行为规范001.lean#L743) · [第 43 条 · 义务](行为规范001.lean#L747) · [第 44 条 · 适用语境与禁止行为](条文补录13801.lean#L300) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1092) · [第 46 条 · 何时开始施行](条文补录14202.lean#L758) |
| [山西省平遥古城保护条例](原文/山西省平遥古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L971) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 3 条 · 并列原则核对](条文补录1401.lean#L481) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 5 条 · 直接负责事项](条文补录801.lean#L791) · [第 6 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 7 条 · 逐年活动指定周核对](条文补录14801.lean#L26) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L90) · [第 9 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L488) · [第 12 条 · 条件义务](条文补录401.lean#L1588) · [13](山西省平遥古城保护条例.lean#L11) · [第 14 条 · 禁止行为](条文补录002.lean#L217) · [第 15 条 · 逐项禁令核对](条文补录4301.lean#L332) · [第 16 条 · 义务](行为规范005.lean#L12) · [第 17 条 · 禁止行为](条文补录002.lean#L235) · [第 18 条 · 制度运行与推行核对](条文补录14808.lean#L11) · [第 19 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L28) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L652) · [第 21 条 · 禁止行为与对象同案核对](条文补录7601.lean#L668) · [第 22 条 · 并列两项任务](条文补录1101.lean#L494) · [第 23 条 · 义务](行为规范005.lean#L16) · [第 24 条 · 义务](行为规范005.lean#L20) · [第 25 条 · 义务](行为规范005.lean#L24) · [第 26 条 · 周期办理](条文补录1201.lean#L793) · [第 27 条 · 组织开展活动](条文补录1701.lean#L311) · [第 28 条 · 义务](行为规范005.lean#L28) · [第 29 条 · 层级履行核对](条文补录4701.lean#L268) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L684) · [31](山西省平遥古城保护条例.lean#L32) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 34 条 · 按项核对政策支持](条文补录9301.lean#L471) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 36 条 · 义务](行为规范005.lean#L32) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L688) · [第 38 条 · 义务](行为规范005.lean#L36) · [第 39 条 · 义务](行为规范005.lean#L40) · [第 40 条 · 义务](行为规范005.lean#L44) · [第 41 条 · 条件义务](条文补录401.lean#L1601) · [第 42 条 · 义务](行为规范005.lean#L48) · [第 43 条 · 义务](行为规范005.lean#L52) · [第 44 条 · 法律行政法规转致](条文补录1001.lean#L1105) · [第 45 条 · 责令事项核对](条文补录2601.lean#L82) · [第 46 条 · 罚款区间](条文补录002.lean#L252) · [第 47 条 · 罚款区间](条文补录002.lean#L268) · [第 48 条 · 罚款区间](数值规则.lean#L788) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1118) · [第 50 条 · 何时开始施行](条文补录002.lean#L281) |
| [山西省康养产业促进条例](原文/山西省康养产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7deab1017d7e3a05ae02ce) | 23 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L389) · [2](山西省康养产业促进条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L494) · [第 4 条 · 义务](行为规范005.lean#L59) · [第 5 条 · 义务](行为规范005.lean#L63) · [第 6 条 · 义务](行为规范005.lean#L67) · [第 7 条 · 义务](行为规范005.lean#L71) · [第 8 条 · 并列两项任务](条文补录1101.lean#L507) · [第 9 条 · 条件许可行为](条文补录901.lean#L922) · [第 10 条 · 义务](行为规范005.lean#L75) · [第 11 条 · 义务](行为规范005.lean#L79) · [第 12 条 · 义务](行为规范005.lean#L83) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L909) · [14](山西省康养产业促进条例.lean#L27) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 19 条 · 标准规范核对](条文补录1401.lean#L507) · [第 20 条 · 义务](行为规范005.lean#L87) · [第 21 条 · 义务](行为规范005.lean#L91) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 23 条 · 何时开始施行](条文补录002.lean#L294) |
| [山西省建筑市场管理条例](原文/山西省建筑市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L986) · [第 2 条 · 地域和事项](条文补录301.lean#L1431) · [第 3 条 · 直接负责事项](条文补录801.lean#L806) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L251) · [第 5 条 · 义务](行为规范005.lean#L98) · [第 6 条 · 义务](行为规范005.lean#L102) · [第 7 条 · 并列行为核对](条文补录2301.lean#L404) · [第 8 条 · 并列行为核对](条文补录2301.lean#L418) · [第 9 条 · 普遍禁止](条文补录701.lean#L1210) · [第 10 条 · 分句条件禁止](条文补录601.lean#L1223) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L537) · [第 12 条 · 义务限定核对·实施方](条文补录10001.lean#L180) · [第 13 条 · 禁止行为与对象同案核对](条文补录14816.lean#L12) · [第 14 条 · 禁止行为](条文补录002.lean#L307) · [第 15 条 · 禁止行为](条文补录002.lean#L330) · [第 16 条 · 禁止行为](条文补录002.lean#L348) · [第 17 条 · 禁止行为](条文补录002.lean#L368) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L317) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L552) · [第 20 条 · 义务与禁止](条文补录601.lean#L1236) · [第 21 条 · 并列义务](条文补录401.lean#L1614) · [第 22 条 · 条件义务](条文补录401.lean#L1627) · [第 23 条 · 鼓励事项](条文补录1501.lean#L908) · [第 24 条 · 鼓励事项](条文补录1501.lean#L922) · [第 25 条 · 禁止行为](条文补录002.lean#L386) · [第 26 条 · 义务](行为规范005.lean#L106) · [第 27 条 · 期限余量](数值规则.lean#L801) · [第 28 条 · 禁止](行为规范005.lean#L110) · [第 29 条 · 并列义务](条文补录401.lean#L1640) · [第 30 条 · 数量上限](条文补录101.lean#L1219) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 32 条 · 日数余量](条文补录002.lean#L407) · [第 33 条 · 日数余量](条文补录002.lean#L420) · [第 34 条 · 数量上限](条文补录101.lean#L1230) · [第 35 条 · 禁止行为](条文补录002.lean#L434) · [第 36 条 · 义务](行为规范005.lean#L114) · [第 37 条 · 义务](行为规范005.lean#L118) · [38](山西省建筑市场管理条例.lean#L11) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [40](山西省建筑市场管理条例.lean#L28) · [第 41 条 · 义务](行为规范005.lean#L122) · [第 42 条 · 条件义务](条文补录401.lean#L1653) · [第 43 条 · 及时办理](条文补录1201.lean#L806) · [第 44 条 · 法律行政法规转致](条文补录1001.lean#L1131) · [第 45 条 · 罚款区间](条文补录002.lean#L453) · [第 46 条 · 罚款区间](条文补录002.lean#L467) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1144) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 49 条 · 何时开始施行](条文补录002.lean#L482) |
| [山西省建设工程勘察设计管理条例](原文/山西省建设工程勘察设计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1001) · [第 2 条 · 地域和事项](条文补录301.lean#L1449) · [第 3 条 · 直接负责事项](条文补录801.lean#L821) · [第 4 条 · 日数余量](条文补录002.lean#L495) · [第 5 条 · 期限余量](数值规则.lean#L815) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 7 条 · 公示公开要求](条文补录2401.lean#L232) · [第 8 条 · 并列行为核对](条文补录2301.lean#L432) · [第 9 条 · 分句条件禁止](条文补录601.lean#L1249) · [第 10 条 · 全部条件](条文补录002.lean#L510) · [第 11 条 · 条件义务](条文补录401.lean#L1666) · [第 12 条 · 日数余量](条文补录002.lean#L526) · [第 13 条 · 分项义务](条文补录301.lean#L1466) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L390) · [第 15 条 · 条件义务](条文补录401.lean#L1679) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L623) · [第 19 条 · 阶段义务](条文补录501.lean#L587) · [第 20 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L63) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L567) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L505) · [第 23 条 · 分项义务](条文补录301.lean#L1487) · [第 24 条 · 条件义务](条文补录401.lean#L1692) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L480) · [第 26 条 · 会同机构与办理环节](条文补录7501.lean#L86) · [第 27 条 · 并列义务](条文补录401.lean#L1705) · [第 28 条 · 条件义务](条文补录401.lean#L1718) · [第 29 条 · 条件义务](条文补录401.lean#L1731) · [第 30 条 · 义务限定核对·用途限定](条文补录10001.lean#L201) · [第 31 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 32 条 · 义务](行为规范005.lean#L129) · [第 33 条 · 条款指定单位与人员的关系](条文补录32902.lean#L22) · [第 34 条 · 义务](行为规范005.lean#L133) · [第 35 条 · 原文指向的特定程序或职责分工](条文补录34602.lean#L10) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 37 条 · 罚款区间](条文补录002.lean#L540) · [第 38 条 · 罚款区间](条文补录002.lean#L553) · [第 39 条 · 倍数罚款](条文补录101.lean#L1243) · [第 40 条 · 责令事项及前提核对](条文补录13701.lean#L245) · [第 41 条 · 罚款区间](条文补录002.lean#L566) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L1157) · [43](山西省建设工程勘察设计管理条例.lean#L11) · [第 44 条 · 倍数罚款](条文补录101.lean#L1260) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1170) · [46](山西省建设工程勘察设计管理条例.lean#L42) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1183) · [第 48 条 · 地方民生与行业管理的明确范围及对应职责](条文补录45001.lean#L24) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 50 条 · 何时开始施行](条文补录14202.lean#L772) |
| [山西省建设工程抗震设防条例](原文/山西省建设工程抗震设防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9) | 40 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L1508) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L692) · [第 4 条 · 义务](行为规范005.lean#L140) · [第 5 条 · 直接负责事项](条文补录801.lean#L836) · [第 6 条 · 义务](行为规范005.lean#L144) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L403) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1262) · [第 10 条 · 期限余量](数值规则.lean#L828) · [第 11 条 · 转引依据与办理记录](条文补录13501.lean#L106) · [12](山西省建设工程抗震设防条例.lean#L11) · [第 13 条 · 组织开展活动](条文补录1701.lean#L324) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L700) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L408) · [16](山西省建设工程抗震设防条例.lean#L33) · [第 17 条 · 分句条件义务](条文补录601.lean#L1275) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L416) · [第 19 条 · 分句条件禁止](条文补录601.lean#L1288) · [第 20 条 · 分句条件义务](条文补录601.lean#L1301) · [第 21 条 · 义务](行为规范005.lean#L148) · [第 22 条 · 义务](行为规范005.lean#L152) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L716) · [第 25 条 · 条件下的两项禁止](条文补录601.lean#L1314) · [第 26 条 · 义务](行为规范005.lean#L156) · [第 27 条 · 并列两项任务](条文补录1101.lean#L520) · [第 28 条 · 义务](行为规范005.lean#L160) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 30 条 · 列举前两项分别核对](条文补录6101.lean#L164) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L522) · [第 32 条 · 列举前两项分别核对](条文补录6101.lean#L181) · [第 33 条 · 逐项权限核对](条文补录4301.lean#L348) · [第 34 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 35 条 · 罚款区间](条文补录002.lean#L583) · [第 36 条 · 任一情形](条文补录002.lean#L596) · [第 37 条 · 罚款区间](条文补录002.lean#L612) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1196) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1209) · [第 40 条 · 何时开始施行](条文补录14202.lean#L786) |
| [山西省开发区条例](原文/山西省开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c3768eec3f40) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1016) · [第 2 条 · 地域和事项](条文补录301.lean#L1524) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L266) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L701) · [第 5 条 · 直接负责事项](条文补录801.lean#L851) · [第 6 条 · 层级职责核对](条文补录4701.lean#L283) · [第 7 条 · 县级以上职责](条文补录701.lean#L1223) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 9 条 · 制定编制主体](条文补录2201.lean#L779) · [第 10 条 · 制定编制主体](条文补录2201.lean#L792) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L522) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 13 条 · 并列公开核对](条文补录2301.lean#L446) · [第 14 条 · 分项义务](条文补录301.lean#L1541) · [第 15 条 · 义务](行为规范001.lean#L754) · [第 16 条 · 并列公开核对](条文补录2301.lean#L460) · [17](山西省开发区条例.lean#L11) · [第 18 条 · 会同机构与办理环节](条文补录7501.lean#L101) · [19](山西省开发区条例.lean#L39) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L498) · [第 21 条 · 义务](行为规范001.lean#L758) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L714) · [第 23 条 · 加强工作](条文补录1701.lean#L337) · [第 24 条 · 逐项禁令核对](条文补录4301.lean#L364) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 26 条 · 义务](行为规范001.lean#L762) · [第 27 条 · 义务](行为规范001.lean#L766) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 30 条 · 义务](行为规范001.lean#L770) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L727) · [第 33 条 · 鼓励事项](条文补录1501.lean#L936) · [第 34 条 · 义务](行为规范001.lean#L774) · [第 35 条 · 县级以上职责](条文补录701.lean#L1236) · [第 36 条 · 处分对象与直接责任核对](条文补录8701.lean#L107) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1222) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L221) · [第 39 条 · 何时开始施行](条文补录14202.lean#L800) |
| [山西省征兵工作条例](原文/山西省征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e) | 34 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 协作与治理中的角色分配](条文补录34501.lean#L77) · [第 3 条 · 地域和事项](条文补录301.lean#L1564) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L435) · [5](山西省征兵工作条例.lean#L11) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 8 条 · 义务](行为规范005.lean#L167) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L237) · [第 10 条 · 年满周岁](条文补录101.lean#L1277) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L232) · [第 12 条 · 条件许可行为](条文补录901.lean#L935) · [第 13 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 14 条 · 并列行为核对](条文补录2301.lean#L474) · [第 15 条 · 义务](行为规范005.lean#L171) · [第 16 条 · 前件和对应事项之事前办理](条文补录19501.lean#L458) · [第 17 条 · 组织实施主体](条文补录2201.lean#L805) · [第 18 条 · 会同机构与办理环节](条文补录7501.lean#L116) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L502) · [第 20 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L198) · [第 21 条 · 前件和对应事项之事前办理](条文补录19501.lean#L476) · [第 22 条 · 阶段义务](条文补录501.lean#L600) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L249) · [第 24 条 · 数量下限](条文补录101.lean#L1290) · [第 25 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 26 条 · 组织职责核对](条文补录2801.lean#L494) · [27](山西省征兵工作条例.lean#L27) · [第 28 条 · 前件和对应事项之事实前提](条文补录19501.lean#L494) · [第 29 条 · 主体许可行为](条文补录901.lean#L948) · [第 30 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L124) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L1235) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L1248) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L582) · [第 34 条 · 何时开始施行](条文补录002.lean#L625) |
| [山西省律师执业条例](原文/山西省律师执业条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f85d1038f7) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L407) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L699) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 5 条 · 义务](行为规范005.lean#L178) · [第 6 条 · 分句前提与独立义务核查](条文补录19701.lean#L45) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L507) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L628) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L715) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L516) · [11](山西省律师执业条例.lean#L11) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L534) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 14 条 · 履行时间限定核对](条文补录6201.lean#L186) · [第 15 条 · 期限余量](数值规则.lean#L841) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L310) · [第 17 条 · 两项义务分句核对](条文补录4901.lean#L131) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L516) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L221) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L334) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L552) · [第 22 条 · 前件和对应事项之事前办理](条文补录19501.lean#L512) · [第 23 条 · 阶段义务](条文补录501.lean#L613) · [第 24 条 · 可选办理方式](条文补录3101.lean#L642) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L530) · [第 26 条 · 列举行为择一核对](条文补录4201.lean#L375) · [第 27 条 · 列举行为择一核对](条文补录4201.lean#L389) · [28](山西省律师执业条例.lean#L28) · [第 29 条 · 条件许可行为](条文补录901.lean#L961) · [第 30 条 · 条件许可行为](条文补录901.lean#L974) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L538) · [第 32 条 · 何时开始施行](条文补录14202.lean#L814) |
| [山西省志愿服务条例](原文/山西省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1031) · [第 2 条 · 地域和事项](条文补录301.lean#L1580) · [第 3 条 · 义务](行为规范005.lean#L185) · [第 4 条 · 直接负责事项](条文补录801.lean#L866) · [第 5 条 · 组织职责核对](条文补录2801.lean#L520) · [第 6 条 · 逐项权利核对](条文补录4301.lean#L380) · [第 7 条 · 分项义务](条文补录301.lean#L1596) · [第 8 条 · 条件义务](条文补录401.lean#L1744) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1327) · [第 10 条 · 分项义务](条文补录301.lean#L1620) · [第 11 条 · 义务](行为规范005.lean#L189) · [第 12 条 · 公示公开要求](条文补录2401.lean#L245) · [第 13 条 · 主体许可行为](条文补录901.lean#L987) · [第 14 条 · 鼓励事项](条文补录1501.lean#L950) · [第 15 条 · 义务](行为规范005.lean#L193) · [第 16 条 · 鼓励事项](条文补录1501.lean#L964) · [17](山西省志愿服务条例.lean#L11) · [第 18 条 · 择一事由和适用性核对](条文补录7901.lean#L67) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L656) · [第 20 条 · 条件义务](条文补录401.lean#L1757) · [第 21 条 · 阶段义务](条文补录501.lean#L626) · [第 22 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L411) · [第 24 条 · 义务](行为规范005.lean#L197) · [第 25 条 · 义务](行为规范005.lean#L201) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [27](山西省志愿服务条例.lean#L27) · [第 28 条 · 义务](行为规范005.lean#L205) · [第 29 条 · 阶段义务](条文补录501.lean#L639) · [第 30 条 · 鼓励事项](条文补录1501.lean#L978) · [第 31 条 · 何时开始施行](条文补录002.lean#L638) |
| [山西省慈善事业促进条例](原文/山西省慈善事业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1046) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L249) · [第 3 条 · 义务](行为规范005.lean#L212) · [第 4 条 · 并列原则核对](条文补录1401.lean#L520) · [第 5 条 · 指定日期所在周的归属](条文补录31101.lean#L8) · [第 6 条 · 义务](行为规范005.lean#L216) · [第 7 条 · 义务](行为规范005.lean#L220) · [第 8 条 · 义务](行为规范005.lean#L224) · [第 9 条 · 分工和明示地域核对](条文补录6801.lean#L130) · [第 10 条 · 义务](行为规范005.lean#L228) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L452) · [第 12 条 · 许可条件与方式](条文补录2101.lean#L636) · [第 13 条 · 义务](行为规范005.lean#L232) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L351) · [第 15 条 · 义务](行为规范005.lean#L236) · [第 16 条 · 条件许可行为](条文补录901.lean#L1000) · [17](山西省慈善事业促进条例.lean#L11) · [第 18 条 · 义务](行为规范005.lean#L240) · [第 19 条 · 义务](行为规范005.lean#L244) · [20](山西省慈善事业促进条例.lean#L28) · [第 21 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L58) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 23 条 · 鼓励事项](条文补录1501.lean#L992) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L597) · [第 25 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 26 条 · 两项政策用词核对](条文补录14814.lean#L10) · [第 27 条 · 加强工作](条文补录1701.lean#L350) · [第 28 条 · 义务](行为规范005.lean#L248) · [第 29 条 · 义务](行为规范005.lean#L252) · [第 30 条 · 义务和选项分句分别核对](条文补录10301.lean#L220) · [第 31 条 · 义务](行为规范005.lean#L256) · [第 32 条 · 办理场合与履行记录](条文补录10701.lean#L570) · [第 33 条 · 对字限定与同案行为核对](条文补录14201.lean#L101) · [第 34 条 · 完整前件与可选分支](条文补录14804.lean#L11) · [第 35 条 · 处罚转致核对](条文补录3301.lean#L138) · [第 36 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L84) · [第 37 条 · 处分对象及认定核对](条文补录14805.lean#L11) · [第 38 条 · 何时开始施行](条文补录002.lean#L651) |
| [山西省技术市场管理条例](原文/山西省技术市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1061) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L263) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L325) · [第 5 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L147) · [第 6 条 · 受保护事项及适用前提](条文补录23201.lean#L50) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L252) · [第 8 条 · 职责清单中适用项目的记录](条文补录12801.lean#L267) · [第 9 条 · 按分工核对职责与协同记录](条文补录12601.lean#L43) · [第 10 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 11 条 · 逐项履行和适用性核对](条文补录7901.lean#L86) · [第 12 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L120) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L469) · [第 14 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L138) · [第 15 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L156) · [16](山西省技术市场管理条例.lean#L11) · [第 17 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L58) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 19 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L113) · [第 20 条 · 适用语境与禁止行为](条文补录13801.lean#L368) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L340) · [第 22 条 · 义务](行为规范005.lean#L263) · [第 23 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 24 条 · 指定主体实际经办的核对](条文补录13901.lean#L486) · [25](山西省技术市场管理条例.lean#L33) · [第 26 条 · 日数余量](条文补录002.lean#L664) · [第 27 条 · 适用语境与禁止行为](条文补录13801.lean#L385) · [第 28 条 · 技术合同登记培训来源](条文补录38802.lean#L7) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L371) · [第 30 条 · 同案履行及禁止核对](条文补录6001.lean#L355) · [第 31 条 · 单独分句中的选择办理](条文补录16401.lean#L461) · [第 32 条 · 前件和对应事项之事后办理](条文补录19501.lean#L530) · [第 33 条 · 罚款区间](数值规则.lean#L854) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L1261) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L548) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1274) · [第 37 条 · 日数余量](条文补录002.lean#L678) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L554) · [第 39 条 · 何时开始施行](条文补录14202.lean#L831) |
| [山西省抗旱条例](原文/山西省抗旱条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f) | 38 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L182) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L281) · [第 4 条 · 县级以上职责](条文补录701.lean#L1249) · [第 5 条 · 职责分工事项](条文补录801.lean#L881) · [第 6 条 · 明文义务的履行记录](条文补录19201.lean#L28) · [第 7 条 · 义务](行为规范005.lean#L270) · [第 8 条 · 义务](行为规范005.lean#L274) · [第 9 条 · 义务](行为规范005.lean#L278) · [第 10 条 · 义务](行为规范005.lean#L282) · [第 11 条 · 义务](行为规范005.lean#L286) · [第 12 条 · 义务](行为规范005.lean#L290) · [第 13 条 · 义务](行为规范005.lean#L294) · [第 14 条 · 义务](行为规范005.lean#L298) · [第 15 条 · 义务](行为规范005.lean#L302) · [16](山西省抗旱条例.lean#L11) · [第 17 条 · 义务](行为规范005.lean#L306) · [第 18 条 · 义务](行为规范005.lean#L310) · [第 19 条 · 义务](行为规范005.lean#L314) · [第 20 条 · 禁止](行为规范005.lean#L318) · [第 21 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L66) · [第 22 条 · 履行时间限定核对](条文补录6201.lean#L202) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L1340) · [24](山西省抗旱条例.lean#L40) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L1353) · [第 27 条 · 义务](行为规范005.lean#L322) · [第 28 条 · 义务](行为规范005.lean#L326) · [第 29 条 · 义务](行为规范005.lean#L330) · [第 30 条 · 加强工作](条文补录1701.lean#L363) · [第 31 条 · 义务](行为规范005.lean#L334) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L403) · [第 33 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L334) · [第 34 条 · 罚款区间](条文补录002.lean#L691) · [第 35 条 · 罚款区间](数值规则.lean#L871) · [第 36 条 · 罚款区间](条文补录002.lean#L704) · [第 37 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L352) · [第 38 条 · 何时开始施行](条文补录14202.lean#L848) |
| [山西省政务数据管理与应用办法](原文/山西省政务数据管理与应用办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177d7ffd3a45f54) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1076) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L177) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 4 条 · 义务](行为规范001.lean#L781) · [第 5 条 · 义务](行为规范001.lean#L785) · [第 6 条 · 层级履行核对](条文补录4701.lean#L298) · [7](山西省政务数据管理与应用办法.lean#L11) · [第 8 条 · 并列义务](条文补录401.lean#L1770) · [第 9 条 · 义务](行为规范001.lean#L789) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L544) · [第 11 条 · 义务](行为规范001.lean#L793) · [第 12 条 · 并列工作原则逐项记录](条文补录11101.lean#L46) · [第 13 条 · 事前手续条件分支](条文补录3501.lean#L69) · [14](山西省政务数据管理与应用办法.lean#L27) · [第 15 条 · 义务](行为规范001.lean#L797) · [第 16 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L102) · [第 17 条 · 登记备案要求](条文补录2401.lean#L258) · [第 18 条 · 阶段义务](条文补录501.lean#L652) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L297) · [第 20 条 · 义务](行为规范001.lean#L801) · [第 21 条 · 并列义务](条文补录401.lean#L1783) · [第 22 条 · 义务](行为规范001.lean#L805) · [第 23 条 · 列举情形择一核对](条文补录4201.lean#L417) · [第 24 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 25 条 · 何时开始施行](条文补录14202.lean#L862) |
| [山西省教育督导条例](原文/山西省教育督导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c417cd591ba3) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1091) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L192) · [第 3 条 · 义务](行为规范005.lean#L341) · [第 4 条 · 委员会的设立记录](条文补录12001.lean#L27) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L1006) · [第 6 条 · 符合要求核对](条文补录3801.lean#L110) · [第 7 条 · 层级履行核对](条文补录4701.lean#L313) · [第 8 条 · 公示公开要求](条文补录2401.lean#L271) · [第 9 条 · 任一情形](条文补录002.lean#L717) · [10](山西省教育督导条例.lean#L11) · [第 11 条 · 可选行为记录](条文补录9901.lean#L335) · [第 12 条 · 义务](行为规范005.lean#L345) · [第 13 条 · 义务](行为规范005.lean#L349) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L539) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L556) · [第 16 条 · 义务](行为规范005.lean#L353) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L573) · [第 18 条 · 数量下限](条文补录101.lean#L1302) · [第 19 条 · 逐项职权核对](条文补录4301.lean#L396) · [第 20 条 · 提前量](条文补录101.lean#L1316) · [第 21 条 · 期限余量](数值规则.lean#L884) · [第 22 条 · 义务](行为规范005.lean#L357) · [第 23 条 · 日数余量](条文补录002.lean#L734) · [24](山西省教育督导条例.lean#L28) · [第 25 条 · 日数余量](条文补录002.lean#L748) · [第 26 条 · 任一情形](条文补录002.lean#L761) · [第 27 条 · 追责前提及认定核对](条文补录13701.lean#L263) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1287) · [第 29 条 · 何时开始施行](条文补录002.lean#L780) |
| [山西省数字经济促进条例](原文/山西省数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf0186154a27966b88) | 64 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L425) · [第 2 条 · 地域和事项](条文补录301.lean#L1645) · [第 3 条 · 义务](行为规范005.lean#L364) · [第 4 条 · 直接负责事项](条文补录801.lean#L896) · [第 5 条 · 义务](行为规范005.lean#L368) · [第 6 条 · 义务](行为规范005.lean#L372) · [第 7 条 · 义务](行为规范005.lean#L376) · [第 8 条 · 义务](行为规范005.lean#L380) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L1020) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L267) · [第 11 条 · 义务](行为规范005.lean#L384) · [第 12 条 · 义务](行为规范005.lean#L388) · [第 13 条 · 义务](行为规范005.lean#L392) · [第 14 条 · 加强工作](条文补录1701.lean#L376) · [第 15 条 · 义务](行为规范005.lean#L396) · [第 16 条 · 义务](行为规范005.lean#L400) · [第 17 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L96) · [第 18 条 · 义务](行为规范005.lean#L404) · [第 19 条 · 推动职责核对](条文补录2801.lean#L533) · [第 20 条 · 义务](行为规范005.lean#L408) · [第 21 条 · 义务](行为规范005.lean#L412) · [第 22 条 · 义务](行为规范005.lean#L416) · [第 23 条 · 义务](行为规范005.lean#L420) · [第 24 条 · 并列两项任务](条文补录1101.lean#L533) · [第 25 条 · 所在地适用对象与文件或任务的关系](条文补录43201.lean#L41) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 27 条 · 义务](行为规范005.lean#L424) · [第 28 条 · 义务](行为规范005.lean#L428) · [第 29 条 · 并列三项任务](条文补录1101.lean#L546) · [第 30 条 · 义务](行为规范005.lean#L432) · [第 31 条 · 义务](行为规范005.lean#L436) · [第 32 条 · 义务](行为规范005.lean#L440) · [第 33 条 · 义务](行为规范005.lean#L444) · [第 34 条 · 义务](行为规范005.lean#L448) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 39 条 · 义务](行为规范005.lean#L452) · [40](山西省数字经济促进条例.lean#L11) · [第 41 条 · 县级以上职责](条文补录701.lean#L1262) · [第 42 条 · 义务](行为规范005.lean#L456) · [第 43 条 · 义务](行为规范005.lean#L460) · [第 44 条 · 义务](行为规范005.lean#L464) · [第 45 条 · 义务](行为规范005.lean#L468) · [第 46 条 · 义务](行为规范005.lean#L472) · [47](山西省数字经济促进条例.lean#L29) · [第 48 条 · 并列原则核对](条文补录1401.lean#L533) · [第 49 条 · 义务](行为规范005.lean#L476) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 51 条 · 义务](行为规范005.lean#L480) · [第 52 条 · 义务](行为规范005.lean#L484) · [第 53 条 · 义务](行为规范005.lean#L488) · [第 54 条 · 义务](行为规范005.lean#L492) · [第 55 条 · 两项措施逐项核对](条文补录10401.lean#L316) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 57 条 · 支持事项](条文补录1501.lean#L1034) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 59 条 · 义务](行为规范005.lean#L496) · [第 60 条 · 义务](行为规范005.lean#L500) · [第 61 条 · 义务](行为规范005.lean#L504) · [第 62 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 63 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 64 条 · 何时开始施行](条文补录002.lean#L793) |
| [山西省整沟治理促进条例](原文/山西省整沟治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1106) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L207) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L222) · [第 4 条 · 义务](行为规范005.lean#L511) · [第 5 条 · 直接负责事项](条文补录801.lean#L911) · [第 6 条 · 义务](行为规范005.lean#L515) · [第 7 条 · 义务](行为规范005.lean#L519) · [8](山西省整沟治理促进条例.lean#L11) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L350) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 11 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 13 条 · 分句条件义务](条文补录601.lean#L1366) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1203) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L546) · [第 16 条 · 条件义务](条文补录401.lean#L1796) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1217) · [第 18 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L75) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L1048) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L429) · [21](山西省整沟治理促进条例.lean#L32) · [第 22 条 · 何时开始施行](条文补录002.lean#L806) |
| [山西省文物保护条例](原文/山西省文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553) | 62 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L443) · [第 2 条 · 地域和事项](条文补录301.lean#L1662) · [第 3 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 4 条 · 层级职责核对](条文补录4701.lean#L328) · [第 5 条 · 制度运行与推行核对](条文补录14808.lean#L26) · [第 6 条 · 义务](行为规范005.lean#L526) · [第 7 条 · 义务](行为规范005.lean#L530) · [第 8 条 · 义务](行为规范005.lean#L534) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L282) · [第 10 条 · 义务](行为规范005.lean#L538) · [第 11 条 · 义务](行为规范005.lean#L542) · [第 12 条 · 层级履行核对](条文补录4701.lean#L343) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L712) · [14](山西省文物保护条例.lean#L11) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L570) · [第 16 条 · 决定审批主体](条文补录2201.lean#L818) · [第 17 条 · 会同机构与办理环节](条文补录7501.lean#L131) · [第 18 条 · 义务](行为规范005.lean#L546) · [第 19 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L419) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 21 条 · 制定编制主体](条文补录2201.lean#L831) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L586) · [23](山西省文物保护条例.lean#L37) · [第 24 条 · 义务](行为规范005.lean#L550) · [第 25 条 · 条件义务](条文补录401.lean#L1809) · [第 26 条 · 义务](行为规范005.lean#L554) · [第 27 条 · 义务](行为规范005.lean#L558) · [第 28 条 · 义务](行为规范005.lean#L562) · [第 29 条 · 分句条件义务](条文补录601.lean#L1379) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L363) · [第 31 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 32 条 · 义务](行为规范005.lean#L566) · [第 33 条 · 义务](行为规范005.lean#L570) · [第 34 条 · 条件义务](条文补录401.lean#L1822) · [第 35 条 · 数量上限](条文补录101.lean#L1334) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L1392) · [第 37 条 · 条件义务](条文补录402.lean#L15) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1062) · [第 39 条 · 两项禁止](条文补录601.lean#L1405) · [第 40 条 · 日数余量](条文补录002.lean#L819) · [第 41 条 · 日数余量](条文补录002.lean#L834) · [第 42 条 · 鼓励事项](条文补录1501.lean#L1076) · [第 43 条 · 义务](行为规范005.lean#L574) · [第 44 条 · 并列两项任务](条文补录1101.lean#L559) · [第 45 条 · 义务](行为规范005.lean#L578) · [第 46 条 · 义务](行为规范005.lean#L582) · [第 47 条 · 义务](行为规范005.lean#L586) · [第 48 条 · 义务](行为规范005.lean#L590) · [第 49 条 · 义务](行为规范005.lean#L594) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1231) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 52 条 · 指定主体实际经办的核对](条文补录13901.lean#L503) · [第 53 条 · 义务](行为规范005.lean#L598) · [第 54 条 · 同一记录办理事项核对](条文补录6701.lean#L731) · [第 55 条 · 周期办理](条文补录1201.lean#L819) · [第 56 条 · 社会公开](条文补录1201.lean#L832) · [第 57 条 · 法律行政法规转致](条文补录1001.lean#L1300) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1313) · [第 59 条 · 罚款区间](条文补录002.lean#L848) · [第 60 条 · 罚款区间](数值规则.lean#L898) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L1326) · [第 62 条 · 何时开始施行](条文补录14202.lean#L876) |
| [山西省旅游发展促进条例](原文/山西省旅游发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1121) · [第 2 条 · 地域和事项](条文补录301.lean#L1678) · [3](山西省旅游发展促进条例.lean#L11) · [第 4 条 · 规定要求核对](条文补录1401.lean#L546) · [第 5 条 · 义务](行为规范005.lean#L605) · [第 6 条 · 义务](行为规范005.lean#L609) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L1275) · [第 8 条 · 义务](行为规范005.lean#L613) · [第 9 条 · 义务](行为规范005.lean#L617) · [第 10 条 · 义务](行为规范005.lean#L621) · [第 11 条 · 义务](行为规范005.lean#L625) · [第 12 条 · 县级以上职责](条文补录701.lean#L1288) · [第 13 条 · 义务](行为规范005.lean#L629) · [第 14 条 · 义务](行为规范005.lean#L633) · [第 15 条 · 义务](行为规范005.lean#L637) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 17 条 · 并列两项任务](条文补录1101.lean#L572) · [第 18 条 · 义务](行为规范005.lean#L641) · [第 19 条 · 义务](行为规范005.lean#L645) · [第 20 条 · 义务](行为规范005.lean#L649) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L1245) · [第 22 条 · 义务](行为规范005.lean#L653) · [第 23 条 · 义务](行为规范005.lean#L657) · [第 24 条 · 义务](行为规范005.lean#L661) · [第 25 条 · 县级以上职责](条文补录701.lean#L1301) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1259) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1273) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L1315) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1329) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1343) · [第 34 条 · 义务](行为规范005.lean#L665) · [第 35 条 · 义务](行为规范005.lean#L669) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1357) · [第 37 条 · 根据实际情况办理](条文补录1801.lean#L389) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1371) · [第 39 条 · 义务](行为规范005.lean#L673) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L1385) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L732) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L1090) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L1418) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L845) · [第 45 条 · 义务](行为规范005.lean#L677) · [第 46 条 · 义务](行为规范005.lean#L681) · [第 47 条 · 何时开始施行](条文补录002.lean#L861) |
| [山西省旅游条例](原文/山西省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1136) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L174) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L740) · [第 6 条 · 加强工作](条文补录1701.lean#L389) · [第 7 条 · 县级以上职责](条文补录701.lean#L1314) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L297) · [第 9 条 · 义务](行为规范005.lean#L688) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L747) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L426) · [第 12 条 · 义务](行为规范005.lean#L692) · [第 13 条 · 义务](行为规范005.lean#L696) · [第 14 条 · 义务](行为规范005.lean#L700) · [第 15 条 · 义务](行为规范005.lean#L704) · [第 16 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L120) · [第 17 条 · 义务](行为规范005.lean#L708) · [第 18 条 · 规划方案核对](条文补录1401.lean#L559) · [第 19 条 · 规定要求核对](条文补录1401.lean#L572) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L1399) · [第 21 条 · 规划方案核对](条文补录1401.lean#L585) · [第 22 条 · 比例下限](条文补录101.lean#L1347) · [第 23 条 · 两类引用要求核对](条文补录5201.lean#L612) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L1413) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 26 条 · 明列事项的承办核对](条文补录10601.lean#L301) · [第 27 条 · 禁止](行为规范005.lean#L712) · [第 28 条 · 义务](行为规范005.lean#L716) · [第 29 条 · 主体许可行为](条文补录901.lean#L1013) · [第 30 条 · 阶段禁止](条文补录501.lean#L665) · [第 31 条 · 义务](行为规范005.lean#L720) · [第 32 条 · 义务](行为规范005.lean#L724) · [第 33 条 · 义务](行为规范005.lean#L728) · [第 34 条 · 义务](行为规范005.lean#L732) · [第 35 条 · 对应履行行为与禁止行为](条文补录9501.lean#L75) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L884) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L442) · [第 38 条 · 可选组织及规划](条文补录3101.lean#L670) · [第 39 条 · 条件义务](条文补录402.lean#L28) · [第 40 条 · 并列行为核对](条文补录2301.lean#L488) · [41](山西省旅游条例.lean#L11) · [第 42 条 · 义务履行逐份记录核对](条文补录9101.lean#L444) · [第 43 条 · 同句分段核对义务与义务](条文补录13001.lean#L84) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 45 条 · 规定要求核对](条文补录1401.lean#L598) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 47 条 · 完整引文语境下的行使权利](条文补录17801.lean#L65) · [第 48 条 · 同一记录办理事项核对](条文补录6701.lean#L763) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L431) · [第 50 条 · 条件下的两项义务](条文补录601.lean#L1431) · [51](山西省旅游条例.lean#L30) · [第 52 条 · 期限余量](数值规则.lean#L911) · [第 53 条 · 数量下限](条文补录101.lean#L1360) · [第 54 条 · 处罚条件及认定核对](条文补录13701.lean#L281) · [第 55 条 · 罚款区间](条文补录002.lean#L874) · [第 56 条 · 罚款区间](条文补录002.lean#L887) · [第 57 条 · 罚款区间](条文补录002.lean#L900) · [第 58 条 · 罚款区间](条文补录002.lean#L914) · [第 59 条 · 限期指令核对](条文补录2601.lean#L96) · [第 60 条 · 履职行为行政处分核对](条文补录3401.lean#L222) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L1339) · [第 62 条 · 何时开始施行](条文补录14202.lean#L890) |
| [山西省无线电管理条例](原文/山西省无线电管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1151) · [第 2 条 · 地域和事项](条文补录301.lean#L1694) · [第 3 条 · 义务](行为规范005.lean#L739) · [第 4 条 · 直接负责事项](条文补录801.lean#L926) · [第 5 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L92) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L462) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1427) · [第 8 条 · 义务](行为规范005.lean#L743) · [第 9 条 · 日数余量](条文补录002.lean#L927) · [第 10 条 · 数量上限](条文补录101.lean#L1372) · [第 11 条 · 条件义务](条文补录402.lean#L41) · [第 12 条 · 逐年办理](条文补录1201.lean#L858) · [第 13 条 · 规定要求核对](条文补录1401.lean#L611) · [第 14 条 · 征求职责核对](条文补录2801.lean#L559) · [第 15 条 · 条件义务](条文补录402.lean#L54) · [第 16 条 · 日数余量](条文补录002.lean#L942) · [第 17 条 · 分句条件义务](条文补录601.lean#L1444) · [第 18 条 · 义务](行为规范005.lean#L747) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L923) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L558) · [21](山西省无线电管理条例.lean#L11) · [22](山西省无线电管理条例.lean#L33) · [第 23 条 · 期限余量](数值规则.lean#L924) · [第 24 条 · 条件禁止](条文补录402.lean#L67) · [第 25 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 26 条 · 义务](行为规范005.lean#L751) · [第 27 条 · 阶段义务](条文补录501.lean#L678) · [第 28 条 · 并列行为核对](条文补录2301.lean#L502) · [第 29 条 · 条件许可行为](条文补录901.lean#L1026) · [第 30 条 · 禁止行为与对象同案核对](条文补录15006.lean#L12) · [第 31 条 · 规定要求核对](条文补录1401.lean#L624) · [第 32 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 33 条 · 分工和事项分别核对](条文补录6801.lean#L145) · [第 34 条 · 周期办理](条文补录1201.lean#L871) · [第 35 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L130) · [第 36 条 · 并列义务](条文补录402.lean#L80) · [第 37 条 · 法律行政法规转致](条文补录1001.lean#L1352) · [第 38 条 · 罚款区间](条文补录002.lean#L956) · [第 39 条 · 罚款区间](条文补录002.lean#L969) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L1365) · [第 41 条 · 何时开始施行](条文补录14202.lean#L904) |
| [山西省未成年人保护条例](原文/山西省未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919) | 62 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L461) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L222) · [第 3 条 · 分项义务](条文补录301.lean#L1710) · [第 4 条 · 义务](行为规范005.lean#L758) · [第 5 条 · 协助职责核对](条文补录2801.lean#L572) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L627) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1441) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1455) · [第 9 条 · 分句条件义务](条文补录601.lean#L1457) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L479) · [第 11 条 · 未满周岁](条文补录101.lean#L1385) · [第 12 条 · 义务](行为规范005.lean#L762) · [第 13 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L102) · [第 14 条 · 分句条件义务](条文补录601.lean#L1470) · [第 15 条 · 条件义务](条文补录402.lean#L93) · [第 16 条 · 数量下限](条文补录101.lean#L1399) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L753) · [第 18 条 · 义务](行为规范005.lean#L766) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L766) · [第 20 条 · 周期办理](条文补录1201.lean#L884) · [第 21 条 · 义务](行为规范005.lean#L770) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L1483) · [第 23 条 · 义务](行为规范005.lean#L774) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L779) · [第 25 条 · 条件义务](条文补录402.lean#L106) · [第 26 条 · 任一情形](条文补录002.lean#L982) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L402) · [第 28 条 · 并列两项任务](条文补录1101.lean#L585) · [29](山西省未成年人保护条例.lean#L11) · [第 30 条 · 分句条件义务](条文补录601.lean#L1496) · [第 31 条 · 批准或同意等前提](条文补录501.lean#L691) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1469) · [第 33 条 · 分工和事项分别核对](条文补录6801.lean#L160) · [第 34 条 · 义务](行为规范005.lean#L778) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [36](山西省未成年人保护条例.lean#L27) · [第 37 条 · 义务](行为规范005.lean#L782) · [第 38 条 · 义务](行为规范005.lean#L786) · [第 39 条 · 义务](行为规范005.lean#L790) · [第 40 条 · 并列两项任务](条文补录1101.lean#L598) · [第 41 条 · 义务](行为规范005.lean#L794) · [第 42 条 · 义务](行为规范005.lean#L798) · [第 43 条 · 义务](行为规范005.lean#L802) · [第 44 条 · 县级以上职责](条文补录701.lean#L1327) · [第 45 条 · 义务](行为规范005.lean#L806) · [第 46 条 · 义务](行为规范005.lean#L810) · [第 47 条 · 日数余量](条文补录002.lean#L1006) · [第 48 条 · 首项明确行为的履行义务](条文补录18401.lean#L266) · [第 49 条 · 条件义务](条文补录402.lean#L119) · [第 50 条 · 单独分句中的选择办理](条文补录16401.lean#L497) · [第 51 条 · 办理管理主体](条文补录2201.lean#L844) · [第 52 条 · 条件义务](条文补录402.lean#L132) · [第 53 条 · 条件义务](条文补录402.lean#L145) · [第 54 条 · 义务](行为规范005.lean#L814) · [第 55 条 · 分句条件义务](条文补录601.lean#L1509) · [第 56 条 · 义务](行为规范005.lean#L818) · [第 57 条 · 义务](行为规范005.lean#L822) · [第 58 条 · 并列两项任务](条文补录1101.lean#L611) · [第 59 条 · 法律行政法规转致](条文补录1001.lean#L1378) · [第 60 条 · 罚款区间](数值规则.lean#L938) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L1391) · [第 62 条 · 何时开始施行](条文补录002.lean#L1020) |
| [山西省机关运行保障条例](原文/山西省机关运行保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1166) · [第 2 条 · 单类引用要求核对](条文补录5201.lean#L642) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L138) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L296) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L732) · [6](山西省机关运行保障条例.lean#L11) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L792) · [第 8 条 · 义务](行为规范005.lean#L829) · [第 9 条 · 义务](行为规范005.lean#L833) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L250) · [第 11 条 · 条件义务](条文补录402.lean#L158) · [第 12 条 · 条件义务](条文补录402.lean#L171) · [第 13 条 · 明示义务主体与共同条件](条文补录27201.lean#L93) · [第 14 条 · 义务](行为规范005.lean#L837) · [第 15 条 · 义务](行为规范005.lean#L841) · [第 16 条 · 义务](行为规范005.lean#L845) · [第 17 条 · 分句条件义务](条文补录601.lean#L1522) · [第 18 条 · 并列两项任务](条文补录1101.lean#L624) · [第 19 条 · 分句条件义务](条文补录601.lean#L1535) · [第 20 条 · 条件义务](条文补录402.lean#L184) · [21](山西省机关运行保障条例.lean#L43) · [第 22 条 · 义务](行为规范005.lean#L849) · [第 23 条 · 许可条件与依据](条文补录2101.lean#L649) · [第 24 条 · 县级以上地方机关的种类和层级](条文补录30401.lean#L81) · [第 25 条 · 并列行为核对](条文补录2301.lean#L516) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 27 条 · 义务](行为规范005.lean#L853) · [第 28 条 · 明示途径核对](条文补录2701.lean#L415) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L455) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L805) · [第 31 条 · 义务](行为规范005.lean#L857) · [第 32 条 · 义务](行为规范005.lean#L861) · [第 33 条 · 义务](行为规范005.lean#L865) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 35 条 · 期限余量](数值规则.lean#L951) · [第 36 条 · 义务](行为规范005.lean#L869) · [第 37 条 · 义务](行为规范005.lean#L873) · [第 38 条 · 义务](行为规范005.lean#L877) · [第 39 条 · 义务](行为规范005.lean#L881) · [第 40 条 · 职责分工事项](条文补录801.lean#L941) · [第 41 条 · 义务](行为规范005.lean#L885) · [第 42 条 · 责任转致核对](条文补录3301.lean#L152) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1404) · [第 44 条 · 按明文援引核对办理](条文补录9401.lean#L430) · [第 45 条 · 何时开始施行](条文补录14202.lean#L918) |
| [山西省村民委员会选举办法](原文/山西省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1181) · [第 2 条 · 并列原则核对](条文补录1401.lean#L637) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 4 条 · 可选行为记录](条文补录9901.lean#L354) · [5](山西省村民委员会选举办法.lean#L11) · [第 6 条 · 义务](行为规范005.lean#L892) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L748) · [第 8 条 · 义务](行为规范005.lean#L896) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L585) · [第 10 条 · 办理场合与履行记录](条文补录10701.lean#L588) · [第 11 条 · 条件义务](条文补录402.lean#L197) · [第 12 条 · 逐项分工核对](条文补录4301.lean#L412) · [第 13 条 · 年满周岁](条文补录101.lean#L1411) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L590) · [第 16 条 · 期限余量](数值规则.lean#L964) · [第 17 条 · 日数余量](条文补录002.lean#L1033) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 19 条 · 按项核对明列职责](条文补录9301.lean#L488) · [第 20 条 · 两条可选路径核对](条文补录5301.lean#L109) · [第 21 条 · 会议承办候选逐项核对](条文补录6601.lean#L106) · [第 22 条 · 明示义务的对象、行为和履行核对](条文补录34201.lean#L65) · [23](山西省村民委员会选举办法.lean#L36) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L779) · [第 25 条 · 并列义务](条文补录402.lean#L210) · [第 26 条 · 两条可选路径核对](条文补录5301.lean#L123) · [第 27 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L27) · [第 28 条 · 条件许可行为](条文补录901.lean#L1039) · [第 29 条 · 事项发生阶段核对](条文补录7001.lean#L236) · [第 30 条 · 办理事项与权限核对](条文补录9801.lean#L174) · [第 31 条 · 完整引文语境下的履行义务](条文补录17801.lean#L83) · [第 32 条 · 可选组织及规划](条文补录3101.lean#L684) · [第 33 条 · 义务](行为规范005.lean#L900) · [第 34 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 35 条 · 数量上限](条文补录101.lean#L1423) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L606) · [第 37 条 · 前件和对应事项之事实前提](条文补录19501.lean#L566) · [第 38 条 · 事项发生阶段核对](条文补录7001.lean#L251) · [第 39 条 · 会议承办候选逐项核对](条文补录6601.lean#L122) · [第 40 条 · 并列行为核对](条文补录2301.lean#L530) · [第 41 条 · 日数余量](条文补录002.lean#L1049) · [第 42 条 · 日数余量](条文补录002.lean#L1062) · [第 43 条 · 日数余量](条文补录002.lean#L1076) · [第 44 条 · 义务](行为规范005.lean#L904) · [第 45 条 · 分句条件义务](条文补录601.lean#L1548) · [第 46 条 · 办理事项与权限核对](条文补录9801.lean#L192) · [第 47 条 · 履行时间限定核对](条文补录6201.lean#L218) · [第 48 条 · 条件与规范方向核对](条文补录7001.lean#L266) · [第 49 条 · 明示同意或批准门槛核对](条文补录6901.lean#L40) · [第 50 条 · 备选经办方的同案记录](条文补录12401.lean#L102) · [第 51 条 · 日数余量](条文补录002.lean#L1089) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L602) · [第 53 条 · 办理管理主体](条文补录2201.lean#L857) · [第 54 条 · 追责前提及认定核对](条文补录13701.lean#L299) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L445) · [第 56 条 · 明示承办与办理环节](条文补录6501.lean#L618) · [第 57 条 · 办理事项与权限核对](条文补录9801.lean#L210) · [第 58 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L61) · [第 59 条 · 何时开始施行](条文补录14202.lean#L932) |
| [山西省林木种子条例](原文/山西省林木种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a14272f4b6784) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L479) · [第 2 条 · 地域和事项](条文补录301.lean#L1731) · [第 3 条 · 直接负责事项](条文补录801.lean#L956) · [第 4 条 · 义务](行为规范005.lean#L911) · [第 5 条 · 义务](行为规范005.lean#L915) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1104) · [7](山西省林木种子条例.lean#L11) · [8](山西省林木种子条例.lean#L26) · [第 9 条 · 义务](行为规范005.lean#L919) · [第 10 条 · 禁止](行为规范005.lean#L923) · [第 11 条 · 登记备案要求](条文补录2401.lean#L284) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L634) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L146) · [第 14 条 · 办理管理主体](条文补录2201.lean#L870) · [第 15 条 · 工作日数余量](条文补录002.lean#L1108) · [第 16 条 · 机关承办候选逐项核对](条文补录6601.lean#L138) · [第 17 条 · 义务](行为规范005.lean#L927) · [第 18 条 · 主体许可行为](条文补录901.lean#L1052) · [第 19 条 · 所引规范类别与依据范围](条文补录31701.lean#L69) · [第 20 条 · 所在地适用对象与文件或任务的关系](条文补录43201.lean#L58) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L795) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L764) · [第 23 条 · 义务](行为规范005.lean#L931) · [第 24 条 · 罚款区间](数值规则.lean#L979) · [第 25 条 · 列举行为择一核对](条文补录4201.lean#L459) · [第 26 条 · 参照执行与事项核对](条文补录8501.lean#L277) · [第 27 条 · 何时开始施行](条文补录14202.lean#L946) |
| [山西省标准化条例](原文/山西省标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录14203.lean#L30) · [第 2 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 3 条 · 义务](行为规范005.lean#L938) · [第 4 条 · 分项义务](条文补录301.lean#L1748) · [第 5 条 · 分项义务](条文补录301.lean#L1774) · [第 6 条 · 义务](行为规范005.lean#L942) · [7](山西省标准化条例.lean#L11) · [第 8 条 · 条件授权分支核对](条文补录3701.lean#L572) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 10 条 · 阶段义务](条文补录501.lean#L704) · [第 11 条 · 并列三项任务](条文补录1101.lean#L637) · [第 12 条 · 分句条件义务](条文补录601.lean#L1561) · [第 13 条 · 日数余量](条文补录002.lean#L1121) · [第 14 条 · 期限余量](数值规则.lean#L992) · [第 15 条 · 主体许可行为](条文补录901.lean#L1065) · [16](山西省标准化条例.lean#L27) · [第 17 条 · 鼓励事项](条文补录1501.lean#L1118) · [第 18 条 · 两项政策用词核对](条文补录14814.lean#L29) · [第 19 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 20 条 · 义务](行为规范005.lean#L946) · [第 21 条 · 会同分工核对](条文补录4401.lean#L60) · [第 22 条 · 许可条件与方式](条文补录2101.lean#L662) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L780) · [第 24 条 · 数量上限](条文补录101.lean#L1438) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L675) · [第 26 条 · 义务](行为规范005.lean#L950) · [第 27 条 · 义务](行为规范005.lean#L954) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L1132) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1483) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L796) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L586) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1497) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1511) · [第 34 条 · 义务](行为规范005.lean#L958) · [第 35 条 · 义务](行为规范005.lean#L962) · [第 36 条 · 鼓励事项](条文补录1501.lean#L1146) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L600) · [第 38 条 · 组织实施主体](条文补录2201.lean#L883) · [第 39 条 · 义务](行为规范005.lean#L966) · [第 40 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L29) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L1417) · [第 42 条 · 限期指令核对](条文补录2601.lean#L110) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1430) · [第 44 条 · 何时开始施行](条文补录002.lean#L1135) |
| [山西省档案管理条例](原文/山西省档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L497) · [第 2 条 · 地域和事项](条文补录301.lean#L1797) · [第 3 条 · 各级职责](条文补录701.lean#L1340) · [第 4 条 · 义务](行为规范005.lean#L973) · [第 5 条 · 并列三项任务](条文补录1101.lean#L650) · [第 6 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 7 条 · 分项义务](条文补录301.lean#L1813) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L370) · [第 9 条 · 义务](行为规范005.lean#L977) · [第 10 条 · 及时办理](条文补录1201.lean#L897) · [第 11 条 · 明示义务主体与共同条件](条文补录27201.lean#L114) · [第 12 条 · 义务](行为规范005.lean#L981) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L688) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L624) · [第 15 条 · 义务](行为规范005.lean#L985) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L818) · [第 17 条 · 及时办理](条文补录1201.lean#L910) · [第 18 条 · 禁止](行为规范005.lean#L989) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L657) · [20](山西省档案管理条例.lean#L11) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L811) · [第 22 条 · 并列行为核对](条文补录2301.lean#L544) · [第 23 条 · 办理程度核对](条文补录2501.lean#L468) · [第 24 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 25 条 · 义务](行为规范005.lean#L993) · [第 26 条 · 并列三项任务](条文补录1101.lean#L663) · [第 27 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L1160) · [第 29 条 · 报告报送要求](条文补录2401.lean#L297) · [第 30 条 · 列举前两项分别核对](条文补录6101.lean#L198) · [第 31 条 · 条件义务](条文补录402.lean#L223) · [第 32 条 · 社会公开](条文补录1201.lean#L923) · [第 33 条 · 义务](行为规范005.lean#L997) · [第 34 条 · 义务](行为规范005.lean#L1001) · [第 35 条 · 法律行政法规转致](条文补录1001.lean#L1443) · [36](山西省档案管理条例.lean#L33) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1456) · [第 38 条 · 何时开始施行](条文补录002.lean#L1148) |
| [山西省森林公园条例](原文/山西省森林公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1196) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L237) · [第 3 条 · 多项原则分项复核](条文补录15004.lean#L11) · [第 4 条 · 义务](行为规范005.lean#L1008) · [第 5 条 · 直接负责事项](条文补录801.lean#L971) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 义务](行为规范005.lean#L1012) · [第 8 条 · 擅自行为禁止核对](条文补录6901.lean#L55) · [第 9 条 · 明示办理依据和办理记录](条文补录10901.lean#L267) · [第 10 条 · 规划方案核对](条文补录1401.lean#L650) · [第 11 条 · 全部条件](条文补录002.lean#L1161) · [第 12 条 · 分项义务](条文补录301.lean#L1835) · [第 13 条 · 期限余量](数值规则.lean#L1006) · [第 14 条 · 分句条件义务](条文补录601.lean#L1574) · [第 15 条 · 任一情形](条文补录002.lean#L1179) · [第 16 条 · 并列行为核对](条文补录2301.lean#L558) · [17](山西省森林公园条例.lean#L11) · [第 18 条 · 分句条件义务](条文补录601.lean#L1587) · [第 19 条 · 条件义务](条文补录402.lean#L236) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 21 条 · 单项禁止记录核对](条文补录15001.lean#L12) · [第 22 条 · 规划方案核对](条文补录1401.lean#L663) · [第 23 条 · 义务](行为规范005.lean#L1016) · [第 24 条 · 限定方式与履行义务](条文补录13801.lean#L419) · [第 25 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L249) · [第 26 条 · 义务](行为规范005.lean#L1020) · [第 27 条 · 未办手续禁止分支](条文补录3501.lean#L83) · [第 28 条 · 禁止行为](条文补录002.lean#L1196) · [第 29 条 · 鼓励事项](条文补录1501.lean#L1174) · [第 30 条 · 条件禁止](条文补录402.lean#L249) · [第 31 条 · 义务](行为规范005.lean#L1024) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L812) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L283) · [第 34 条 · 会同分工核对](条文补录4401.lean#L76) · [35](山西省森林公园条例.lean#L28) · [第 36 条 · 义务](行为规范005.lean#L1028) · [第 37 条 · 责任转致核对](条文补录3301.lean#L166) · [第 38 条 · 罚款区间](条文补录002.lean#L1218) · [第 39 条 · 罚款区间](条文补录002.lean#L1231) · [第 40 条 · 罚款区间](条文补录002.lean#L1244) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1469) · [第 42 条 · 何时开始施行](条文补录14202.lean#L960) |
| [山西省残疾人保障条例](原文/山西省残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810ca175132) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L515) · [第 2 条 · 鼓励事项](条文补录1501.lean#L1188) · [第 3 条 · 义务](行为规范001.lean#L812) · [第 4 条 · 职责清单中适用项目的记录](条文补录12801.lean#L284) · [第 5 条 · 义务](行为规范001.lean#L816) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L164) · [第 7 条 · 义务](行为规范001.lean#L820) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 9 条 · 义务](行为规范001.lean#L824) · [第 10 条 · 并列两项任务](条文补录1101.lean#L676) · [第 11 条 · 鼓励事项](条文补录1501.lean#L1202) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L828) · [第 13 条 · 义务](行为规范001.lean#L828) · [第 14 条 · 义务](行为规范001.lean#L832) · [第 15 条 · 义务](行为规范001.lean#L836) · [第 16 条 · 义务](行为规范001.lean#L840) · [第 17 条 · 义务](行为规范001.lean#L844) · [第 18 条 · 义务](行为规范001.lean#L848) · [第 19 条 · 条件义务](条文补录402.lean#L262) · [第 20 条 · 并列义务](条文补录402.lean#L275) · [第 21 条 · 义务](行为规范001.lean#L852) · [第 22 条 · 制定编制主体](条文补录2201.lean#L896) · [第 23 条 · 义务](行为规范001.lean#L856) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L614) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 26 条 · 义务](行为规范001.lean#L860) · [第 27 条 · 义务](行为规范001.lean#L864) · [第 28 条 · 明列依据与办理记录核对](条文补录7401.lean#L386) · [第 29 条 · 义务](行为规范001.lean#L868) · [30](山西省残疾人保障条例.lean#L11) · [第 31 条 · 条件义务](条文补录402.lean#L288) · [第 32 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L136) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L752) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L642) · [第 35 条 · 义务](行为规范001.lean#L872) · [第 36 条 · 逐项履行核对](条文补录4301.lean#L428) · [第 37 条 · 义务](行为规范001.lean#L876) · [第 38 条 · 义务](行为规范001.lean#L880) · [39](山西省残疾人保障条例.lean#L32) · [第 40 条 · 义务](行为规范001.lean#L884) · [第 41 条 · 公开、自愿或无偿等行为限定](条文补录36403.lean#L10) · [第 42 条 · 同句分段核对义务与义务](条文补录14812.lean#L30) · [第 43 条 · 义务](行为规范001.lean#L888) · [第 44 条 · 各级职责](条文补录701.lean#L1353) · [第 45 条 · 办理程度核对](条文补录2501.lean#L481) · [第 46 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L370) · [第 47 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L147) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L473) · [第 49 条 · 何时开始施行](条文补录14202.lean#L974) |
| [山西省民用建筑节能条例](原文/山西省民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d11055e4a) | 57 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L533) · [第 2 条 · 政策表述与事项](条文补录1901.lean#L1525) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L1539) · [第 5 条 · 义务](行为规范005.lean#L1035) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L650) · [第 7 条 · 县级以上职责](条文补录701.lean#L1366) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L701) · [第 9 条 · 并列行为核对](条文补录2301.lean#L572) · [第 10 条 · 义务](行为规范005.lean#L1039) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L428) · [12](山西省民用建筑节能条例.lean#L11) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 14 条 · 义务](行为规范005.lean#L1043) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L441) · [第 16 条 · 义务](行为规范005.lean#L1047) · [第 17 条 · 义务](行为规范005.lean#L1051) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L480) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L827) · [20](山西省民用建筑节能条例.lean#L31) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L105) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L844) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L660) · [第 24 条 · 并列行为核对](条文补录2301.lean#L586) · [第 25 条 · 义务限定核对·依据或标准](条文补录10001.lean#L243) · [第 26 条 · 标准规范核对](条文补录1401.lean#L676) · [第 27 条 · 报批后单项程序核对](条文补录4501.lean#L103) · [第 28 条 · 单独分句中的选择办理](条文补录16401.lean#L515) · [第 29 条 · 单独分句中的履行义务](条文补录16401.lean#L533) · [第 30 条 · 制定编制主体](条文补录2201.lean#L909) · [第 31 条 · 县级以上职责](条文补录701.lean#L1379) · [第 32 条 · 单独分句中的履行义务](条文补录16401.lean#L551) · [第 33 条 · 办理程度核对](条文补录2501.lean#L494) · [第 34 条 · 按参照援引核对办理](条文补录9401.lean#L449) · [第 35 条 · 义务](行为规范005.lean#L1055) · [第 36 条 · 根据实际情况办理](条文补录1801.lean#L441) · [第 37 条 · 单独分句中的履行义务](条文补录16401.lean#L569) · [第 38 条 · 义务](行为规范005.lean#L1059) · [第 39 条 · 义务](行为规范005.lean#L1063) · [第 40 条 · 义务](行为规范005.lean#L1067) · [第 41 条 · 触发事实下的义务记录](条文补录12301.lean#L47) · [第 42 条 · 条件义务](条文补录402.lean#L301) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L1553) · [第 44 条 · 列举行为处分核对](条文补录3401.lean#L236) · [第 45 条 · 罚款区间](条文补录002.lean#L1257) · [第 46 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 47 条 · 罚款区间](条文补录002.lean#L1273) · [第 48 条 · 罚款区间](条文补录002.lean#L1286) · [第 49 条 · 罚款区间](数值规则.lean#L1020) · [第 50 条 · 罚款区间](条文补录002.lean#L1299) · [第 51 条 · 罚款区间](条文补录002.lean#L1314) · [第 52 条 · 罚款区间](条文补录002.lean#L1327) · [第 53 条 · 罚款区间](条文补录002.lean#L1340) · [第 54 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L215) · [第 55 条 · 完整前件与指定办理分支](条文补录13201.lean#L79) · [第 56 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 57 条 · 何时开始施行](条文补录14202.lean#L988) |
| [山西省民营经济发展促进条例](原文/山西省民营经济发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1211) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L252) · [第 3 条 · 并列原则核对](条文补录1401.lean#L689) · [第 4 条 · 义务](行为规范006.lean#L12) · [第 5 条 · 县级以上职责](条文补录701.lean#L1392) · [第 6 条 · 义务](行为规范006.lean#L16) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L598) · [第 8 条 · 义务](行为规范006.lean#L20) · [第 9 条 · 义务](行为规范006.lean#L24) · [第 10 条 · 义务](行为规范006.lean#L28) · [第 11 条 · 县级以上职责](条文补录701.lean#L1405) · [12](山西省民营经济发展促进条例.lean#L11) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L453) · [第 14 条 · 义务](行为规范006.lean#L32) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 16 条 · 条件下的义务与禁止](条文补录601.lean#L1600) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1567) · [第 18 条 · 义务](行为规范006.lean#L36) · [第 19 条 · 义务](行为规范006.lean#L40) · [第 20 条 · 数量上限](条文补录101.lean#L1451) · [第 21 条 · 义务](行为规范006.lean#L44) · [第 22 条 · 义务](行为规范006.lean#L48) · [第 23 条 · 义务](行为规范006.lean#L52) · [第 24 条 · 义务](行为规范006.lean#L56) · [第 25 条 · 制度运行与推行核对](条文补录7201.lean#L161) · [第 26 条 · 义务](行为规范006.lean#L60) · [第 27 条 · 义务](行为规范006.lean#L64) · [第 28 条 · 义务](行为规范006.lean#L68) · [第 29 条 · 义务](行为规范006.lean#L72) · [第 30 条 · 健全或完善事项](条文补录1601.lean#L831) · [第 31 条 · 义务](行为规范006.lean#L76) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1581) · [第 34 条 · 义务](行为规范006.lean#L80) · [第 35 条 · 义务](行为规范006.lean#L84) · [第 36 条 · 义务](行为规范006.lean#L88) · [第 37 条 · 县级以上职责](条文补录701.lean#L1418) · [第 38 条 · 两项措施逐项核对](条文补录10401.lean#L335) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L1595) · [第 40 条 · 任一情形](条文补录002.lean#L1353) · [第 41 条 · 普遍禁止](条文补录701.lean#L1431) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L1613) · [43](山西省民营经济发展促进条例.lean#L41) · [第 44 条 · 义务](行为规范006.lean#L92) · [第 45 条 · 义务](行为规范006.lean#L96) · [第 46 条 · 分句条件义务](条文补录601.lean#L1626) · [第 47 条 · 法律行政法规转致](条文补录1001.lean#L1482) · [第 48 条 · 任一情形](条文补录002.lean#L1371) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L1495) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1508) · [第 51 条 · 何时开始施行](条文补录002.lean#L1389) |
| [山西省气候资源开发利用和保护条例](原文/山西省气候资源开发利用和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1226) · [第 2 条 · 可利用的气候资源类型](条文补录37301.lean#L6) · [第 3 条 · 并列原则核对](条文补录1401.lean#L702) · [第 4 条 · 义务](行为规范006.lean#L103) · [第 5 条 · 县级以上职责](条文补录701.lean#L1444) · [第 6 条 · 义务](行为规范006.lean#L107) · [第 7 条 · 义务](行为规范006.lean#L111) · [第 8 条 · 义务](行为规范006.lean#L115) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L444) · [第 10 条 · 义务](行为规范006.lean#L119) · [第 11 条 · 义务](行为规范006.lean#L123) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L936) · [第 13 条 · 义务](行为规范006.lean#L127) · [第 14 条 · 义务](行为规范006.lean#L131) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1216) · [16](山西省气候资源开发利用和保护条例.lean#L11) · [第 17 条 · 加强工作](条文补录1701.lean#L402) · [18](山西省气候资源开发利用和保护条例.lean#L37) · [第 19 条 · 适应关系核对](条文补录2701.lean#L454) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L860) · [第 21 条 · 期限余量](数值规则.lean#L1033) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L678) · [第 23 条 · 罚款区间](条文补录002.lean#L1402) · [第 24 条 · 列举行为处分核对](条文补录3401.lean#L250) · [第 25 条 · 何时开始施行](条文补录14202.lean#L1002) |
| [山西省气象条例](原文/山西省气象条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815045055af) | 27 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 适用语境与履行义务](条文补录13801.lean#L436) · [第 3 条 · 分工和明示地域核对](条文补录6801.lean#L175) · [第 4 条 · 直接负责事项](条文补录801.lean#L986) · [5](山西省气象条例.lean#L11) · [第 6 条 · 义务](行为规范006.lean#L138) · [第 7 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 8 条 · 义务](行为规范006.lean#L142) · [第 9 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L192) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 11 条 · 并列行为核对](条文补录2301.lean#L600) · [第 12 条 · 禁止行为与对象同案核对](条文补录7601.lean#L876) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L949) · [14](山西省气象条例.lean#L28) · [第 15 条 · 义务](行为规范006.lean#L146) · [第 16 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L215) · [第 17 条 · 及时办理](条文补录1201.lean#L962) · [第 18 条 · 及时办理](条文补录1201.lean#L975) · [第 19 条 · 义务](行为规范006.lean#L150) · [第 20 条 · 前件合读与禁止行为](条文补录15301.lean#L893) · [第 21 条 · 义务](行为规范006.lean#L154) · [第 22 条 · 并列义务](条文补录402.lean#L314) · [第 23 条 · 事前手续条件分支](条文补录3501.lean#L97) · [第 24 条 · 罚款区间](数值规则.lean#L1046) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L1521) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L666) · [第 27 条 · 何时开始施行](条文补录14202.lean#L1016) |
| [山西省气象灾害防御条例](原文/山西省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988) | 34 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L311) · [第 4 条 · 义务](行为规范006.lean#L161) · [第 5 条 · 县级以上职责](条文补录701.lean#L1457) · [第 6 条 · 义务](行为规范006.lean#L165) · [第 7 条 · 义务](行为规范006.lean#L169) · [8](山西省气象灾害防御条例.lean#L11) · [第 9 条 · 义务](行为规范006.lean#L173) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L460) · [第 11 条 · 义务](行为规范006.lean#L177) · [第 12 条 · 义务](行为规范006.lean#L181) · [第 13 条 · 义务](行为规范006.lean#L185) · [第 14 条 · 义务](行为规范006.lean#L189) · [第 15 条 · 普遍禁止](条文补录701.lean#L1470) · [第 16 条 · 义务](行为规范006.lean#L193) · [17](山西省气象灾害防御条例.lean#L27) · [第 18 条 · 义务](行为规范006.lean#L197) · [第 19 条 · 两项禁止](条文补录601.lean#L1639) · [第 20 条 · 及时办理](条文补录1201.lean#L988) · [第 21 条 · 阶段义务](条文补录501.lean#L717) · [第 22 条 · 明确事项核对](条文补录3001.lean#L246) · [第 23 条 · 义务](行为规范006.lean#L201) · [第 24 条 · 义务](行为规范006.lean#L205) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 26 条 · 组织职责核对](条文补录2801.lean#L611) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L843) · [第 28 条 · 阶段义务](条文补录501.lean#L730) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L487) · [第 30 条 · 罚款区间](条文补录002.lean#L1415) · [第 31 条 · 罚款区间](条文补录002.lean#L1430) · [第 32 条 · 罚款区间](数值规则.lean#L1064) · [第 33 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 34 条 · 何时开始施行](条文补录14202.lean#L1033) |
| [山西省水工程管理条例](原文/山西省水工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1241) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L291) · [第 3 条 · 直接负责事项](条文补录801.lean#L1001) · [第 4 条 · 方针原则的适用记录](条文补录21101.lean#L183) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 6 条 · 明列事项的承办核对](条文补录10601.lean#L318) · [第 7 条 · 直接负责事项](条文补录801.lean#L1016) · [8](山西省水工程管理条例.lean#L11) · [第 9 条 · 决定审批主体](条文补录2201.lean#L922) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L498) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L714) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L116) · [第 13 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L109) · [第 14 条 · 前件和对应事项之同时办理](条文补录19501.lean#L584) · [第 15 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L210) · [第 16 条 · 明列事项的承办核对](条文补录10601.lean#L335) · [第 17 条 · 向字限定与同案行为核对](条文补录14201.lean#L116) · [第 18 条 · 赔偿和致损归属核对](条文补录13701.lean#L317) · [第 19 条 · 单项禁止记录核对](条文补录10101.lean#L192) · [第 20 条 · 制定编制主体](条文补录2201.lean#L935) · [21](山西省水工程管理条例.lean#L32) · [第 22 条 · 特定区域内外与界线核定](条文补录31601.lean#L26) · [第 23 条 · 特定区域内外与界线核定](条文补录31601.lean#L44) · [第 24 条 · 列举前两项禁止核对](条文补录6101.lean#L215) · [第 25 条 · 标准规范核对](条文补录1401.lean#L715) · [第 26 条 · 表彰或奖励适用对象核对](条文补录4801.lean#L312) · [第 27 条 · 机关承办候选逐项核对](条文补录6601.lean#L154) · [第 28 条 · 处理依据转引核对](条文补录13701.lean#L335) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L227) · [第 30 条 · 本级和同级财政归属](条文补录32903.lean#L9) · [第 31 条 · 期限余量](数值规则.lean#L1080) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L1534) · [第 33 条 · 职责分配中的具体承办事项](条文补录21501.lean#L53) · [第 34 条 · 何时开始施行](条文补录18101.lean#L59) |
| [山西省水污染防治条例](原文/山西省水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1256) · [第 2 条 · 地域和事项](条文补录301.lean#L1853) · [第 3 条 · 原则适用核对](条文补录3801.lean#L124) · [第 4 条 · 义务](行为规范006.lean#L212) · [第 5 条 · 职责分工事项](条文补录801.lean#L1031) · [6](山西省水污染防治条例.lean#L11) · [第 7 条 · 义务](行为规范006.lean#L216) · [第 8 条 · 义务](行为规范006.lean#L220) · [第 9 条 · 县级以上职责](条文补录701.lean#L1483) · [第 10 条 · 实际情况和需要核对](条文补录7401.lean#L401) · [第 11 条 · 义务](行为规范006.lean#L224) · [第 12 条 · 义务](行为规范006.lean#L228) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L467) · [第 14 条 · 义务](行为规范006.lean#L232) · [第 15 条 · 条件义务](条文补录402.lean#L327) · [第 16 条 · 会同办理义务核对](条文补录4401.lean#L92) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L520) · [第 18 条 · 义务](行为规范006.lean#L236) · [第 19 条 · 县级以上职责](条文补录701.lean#L1496) · [第 20 条 · 条件义务](条文补录402.lean#L340) · [第 21 条 · 义务](行为规范006.lean#L240) · [第 22 条 · 行动优先性核对](条文补录2501.lean#L507) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L892) · [第 24 条 · 义务](行为规范006.lean#L244) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1053) · [26](山西省水污染防治条例.lean#L37) · [第 27 条 · 义务](行为规范006.lean#L248) · [第 28 条 · 义务](行为规范006.lean#L252) · [第 29 条 · 并列两项任务](条文补录1101.lean#L689) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1230) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 32 条 · 单项政策用词核对](条文补录14814.lean#L48) · [第 33 条 · 义务](行为规范006.lean#L256) · [第 34 条 · 阶段义务](条文补录501.lean#L743) · [第 35 条 · 义务](行为规范006.lean#L260) · [第 36 条 · 义务](行为规范006.lean#L264) · [第 37 条 · 义务](行为规范006.lean#L268) · [第 38 条 · 义务](行为规范006.lean#L272) · [第 39 条 · 分句条件禁止](条文补录601.lean#L1652) · [第 40 条 · 明示途径核对](条文补录2701.lean#L480) · [第 41 条 · 鼓励与支持事项](条文补录1501.lean#L1244) · [第 42 条 · 制定编制主体](条文补录2201.lean#L948) · [第 43 条 · 义务](行为规范006.lean#L276) · [第 44 条 · 分项禁止](条文补录301.lean#L1869) · [第 45 条 · 分项禁止](条文补录302.lean#L14) · [第 46 条 · 禁止行为](条文补录002.lean#L1445) · [第 47 条 · 义务](行为规范006.lean#L280) · [第 48 条 · 周期办理](条文补录1201.lean#L1001) · [第 49 条 · 公示公开要求](条文补录2401.lean#L310) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 51 条 · 阶段义务](条文补录501.lean#L756) · [第 52 条 · 分句条件义务](条文补录601.lean#L1665) · [第 53 条 · 县级以上职责](条文补录701.lean#L1509) · [第 54 条 · 行动合法性核对](条文补录2501.lean#L520) · [第 55 条 · 法律行政法规转致](条文补录1001.lean#L1547) · [第 56 条 · 罚款区间](数值规则.lean#L1093) · [第 57 条 · 罚款区间](条文补录002.lean#L1462) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L1560) · [第 59 条 · 何时开始施行](条文补录002.lean#L1479) |
| [山西省水资源管理条例](原文/山西省水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1271) · [第 2 条 · 地域和事项](条文补录302.lean#L36) · [第 3 条 · 直接负责事项](条文补录801.lean#L1046) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L152) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L1609) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L696) · [第 7 条 · 制定编制主体](条文补录2201.lean#L961) · [第 8 条 · 制定编制主体](条文补录2201.lean#L974) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L493) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L624) · [第 11 条 · 义务](行为规范006.lean#L287) · [第 12 条 · 多项原则分项复核](条文补录5901.lean#L326) · [第 13 条 · 鼓励事项](条文补录1501.lean#L1258) · [第 14 条 · 义务](行为规范006.lean#L291) · [第 15 条 · 义务](行为规范006.lean#L295) · [第 16 条 · 县级以上职责](条文补录701.lean#L1522) · [第 17 条 · 任一情形](条文补录002.lean#L1492) · [第 18 条 · 义务](行为规范006.lean#L299) · [第 19 条 · 分句条件义务](条文补录601.lean#L1678) · [第 20 条 · 义务](行为规范006.lean#L303) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 22 条 · 条件下的义务与禁止](条文补录601.lean#L1691) · [第 23 条 · 义务](行为规范006.lean#L307) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 25 条 · 义务和义务分句分别核对](条文补录10301.lean#L236) · [第 26 条 · 分句条件义务](条文补录601.lean#L1704) · [第 27 条 · 期限余量](数值规则.lean#L1106) · [第 28 条 · 条件义务](条文补录402.lean#L353) · [第 29 条 · 分句条件义务](条文补录601.lean#L1717) · [第 30 条 · 任一情形](条文补录002.lean#L1508) · [第 31 条 · 条件义务](条文补录402.lean#L366) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L682) · [第 33 条 · 层级职责核对](条文补录4701.lean#L358) · [第 34 条 · 义务](行为规范006.lean#L311) · [第 35 条 · 公示公开要求](条文补录2401.lean#L323) · [第 36 条 · 分句条件义务](条文补录601.lean#L1730) · [37](山西省水资源管理条例.lean#L11) · [第 38 条 · 制定文件](条文补录1601.lean#L844) · [第 39 条 · 分句条件义务](条文补录601.lean#L1743) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L908) · [第 41 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L172) · [第 42 条 · 标准规范核对](条文补录1401.lean#L728) · [第 43 条 · 义务](行为规范006.lean#L315) · [第 44 条 · 义务](行为规范006.lean#L319) · [第 45 条 · 义务](行为规范006.lean#L323) · [第 46 条 · 义务](行为规范006.lean#L327) · [47](山西省水资源管理条例.lean#L26) · [第 48 条 · 县级以上职责](条文补录701.lean#L1535) · [第 49 条 · 责任转致核对](条文补录3301.lean#L180) · [第 50 条 · 列举行为处分核对](条文补录3401.lean#L264) · [第 51 条 · 任一情形](条文补录002.lean#L1526) · [第 52 条 · 责令事项核对](条文补录2601.lean#L124) · [第 53 条 · 罚款区间](条文补录002.lean#L1541) · [第 54 条 · 罚款区间](条文补录002.lean#L1554) · [第 55 条 · 释义的正向归入](条文补录21201.lean#L100) · [第 56 条 · 何时开始施行](条文补录14202.lean#L1047) |
| [山西省永久性生态公益林保护条例](原文/山西省永久性生态公益林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1286) · [第 2 条 · 办理行为及其法定或书面要求](条文补录36401.lean#L86) · [第 3 条 · 地域和事项](条文补录302.lean#L54) · [第 4 条 · 并列原则核对](条文补录1401.lean#L741) · [第 5 条 · 县级以上职责](条文补录701.lean#L1548) · [第 6 条 · 直接负责事项](条文补录801.lean#L1061) · [第 7 条 · 禁止](行为规范006.lean#L334) · [第 8 条 · 义务](行为规范006.lean#L338) · [第 9 条 · 报批后两项程序核对](条文补录4501.lean#L129) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L470) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L467) · [12](山西省永久性生态公益林保护条例.lean#L11) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L416) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L698) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L480) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L506) · [第 19 条 · 禁止行为](条文补录002.lean#L1567) · [第 20 条 · 办理事项与权限核对](条文补录9801.lean#L228) · [第 21 条 · 义务](行为规范006.lean#L342) · [第 22 条 · 义务](行为规范006.lean#L346) · [第 23 条 · 前件和对应事项之事实前提](条文补录19501.lean#L602) · [第 24 条 · 义务](行为规范006.lean#L350) · [第 25 条 · 制定编制主体](条文补录2201.lean#L987) · [第 26 条 · 可选行为记录](条文补录9901.lean#L373) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1272) · [第 28 条 · 义务](行为规范006.lean#L354) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L607) · [第 30 条 · 规定要求核对](条文补录1401.lean#L754) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L281) · [32](山西省永久性生态公益林保护条例.lean#L27) · [第 33 条 · 制度运行与推行核对](条文补录7201.lean#L176) · [第 34 条 · 义务](行为规范006.lean#L358) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L624) · [第 36 条 · 义务](行为规范006.lean#L362) · [第 37 条 · 义务](行为规范006.lean#L366) · [第 38 条 · 任一情形](条文补录002.lean#L1586) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L714) · [第 40 条 · 责令事项核对](条文补录2601.lean#L138) · [第 41 条 · 何时开始施行](条文补录14202.lean#L1061) |
| [山西省汾河中上游流域水资源管理和水环境保护条例](原文/山西省汾河中上游流域水资源管理和水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815b9f4567e) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1301) · [2](山西省汾河中上游流域水资源管理和水环境保护条例.lean#L11) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L857) · [4](山西省汾河中上游流域水资源管理和水环境保护条例.lean#L31) · [第 5 条 · 职责分工事项](条文补录801.lean#L1076) · [第 6 条 · 会同机构与办理环节](条文补录7501.lean#L146) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L191) · [第 8 条 · 行动优先性核对](条文补录2501.lean#L533) · [第 9 条 · 义务](行为规范006.lean#L373) · [第 10 条 · 结合情形核对](条文补录2701.lean#L519) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L190) · [第 13 条 · 规划方案核对](条文补录1401.lean#L767) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L206) · [第 15 条 · 并列两项任务](条文补录1101.lean#L702) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L516) · [第 17 条 · 并列两项任务](条文补录1101.lean#L715) · [第 18 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L327) · [第 19 条 · 罚款区间](数值规则.lean#L1119) · [第 20 条 · 罚款区间](条文补录002.lean#L1604) · [第 21 条 · 罚款区间](条文补录002.lean#L1617) · [第 22 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 23 条 · 履职行为行政处分核对](条文补录3401.lean#L278) · [第 24 条 · 何时开始施行](条文补录14202.lean#L1075) |
| [山西省汾河流域水污染防治条例](原文/山西省汾河流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1316) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L305) · [第 3 条 · 直接负责事项](条文补录801.lean#L1091) · [第 4 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 5 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L342) · [第 6 条 · 办理程度核对](条文补录2501.lean#L546) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L870) · [第 8 条 · 义务](行为规范006.lean#L380) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1756) · [第 10 条 · 义务](行为规范006.lean#L384) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 12 条 · 义务](行为规范006.lean#L388) · [第 13 条 · 符合要求核对](条文补录3801.lean#L138) · [第 14 条 · 义务](行为规范006.lean#L392) · [第 15 条 · 义务](行为规范006.lean#L396) · [第 16 条 · 制定编制主体](条文补录2201.lean#L1000) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1118) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1131) · [第 19 条 · 阶段义务](条文补录501.lean#L769) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L911) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 22 条 · 明示途径核对](条文补录2701.lean#L532) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 24 条 · 并列行为核对](条文补录2301.lean#L614) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L859) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L714) · [27](山西省汾河流域水污染防治条例.lean#L11) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L1769) · [29](山西省汾河流域水污染防治条例.lean#L29) · [第 30 条 · 罚款区间](条文补录002.lean#L1630) · [第 31 条 · 罚款区间](条文补录002.lean#L1643) · [第 32 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L42) · [第 33 条 · 罚款区间](条文补录002.lean#L1656) · [第 34 条 · 罚款区间](数值规则.lean#L1132) · [第 35 条 · 列举行为行政处分核对](条文补录3401.lean#L292) · [第 36 条 · 列举行为行政处分核对](条文补录3401.lean#L306) · [第 37 条 · 何时开始施行](条文补录14202.lean#L1089) |
| [山西省汾河流域生态修复与保护条例](原文/山西省汾河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829a7096c83) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1331) · [2](山西省汾河流域生态修复与保护条例.lean#L11) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L319) · [第 4 条 · 并列原则核对](条文补录1401.lean#L780) · [第 5 条 · 义务](行为规范006.lean#L403) · [第 6 条 · 义务](行为规范006.lean#L407) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L221) · [第 8 条 · 义务](行为规范006.lean#L411) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1623) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L357) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L142) · [第 12 条 · 协调关系核对](条文补录2701.lean#L545) · [第 13 条 · 义务](行为规范006.lean#L415) · [第 14 条 · 会同办理义务核对](条文补录4401.lean#L108) · [第 15 条 · 并列四项任务](条文补录1101.lean#L728) · [第 16 条 · 义务](行为规范006.lean#L419) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 18 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L126) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L1637) · [第 21 条 · 义务](行为规范006.lean#L423) · [第 22 条 · 义务](行为规范006.lean#L427) · [第 23 条 · 义务](行为规范006.lean#L431) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L637) · [第 25 条 · 义务](行为规范006.lean#L435) · [第 26 条 · 并列原则核对](条文补录1401.lean#L793) · [第 27 条 · 义务](行为规范006.lean#L439) · [第 28 条 · 标准规范核对](条文补录1401.lean#L806) · [第 29 条 · 县级以上职责](条文补录701.lean#L1561) · [第 30 条 · 义务](行为规范006.lean#L443) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1183) · [第 32 条 · 义务](行为规范006.lean#L447) · [第 33 条 · 义务](行为规范006.lean#L451) · [第 34 条 · 义务](行为规范006.lean#L455) · [35](山西省汾河流域生态修复与保护条例.lean#L27) · [第 36 条 · 并列行为核对](条文补录2301.lean#L628) · [第 37 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 38 条 · 义务](行为规范006.lean#L459) · [第 39 条 · 协调关系核对](条文补录2701.lean#L558) · [第 40 条 · 制定编制主体](条文补录2201.lean#L1013) · [第 41 条 · 义务](行为规范006.lean#L463) · [第 42 条 · 义务](行为规范006.lean#L467) · [第 43 条 · 义务](行为规范006.lean#L471) · [第 44 条 · 义务](行为规范006.lean#L475) · [第 45 条 · 责任转致核对](条文补录3301.lean#L194) · [第 46 条 · 罚款区间](数值规则.lean#L1145) · [第 47 条 · 罚款区间](条文补录002.lean#L1674) · [第 48 条 · 责令事项核对](条文补录2601.lean#L152) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L501) · [第 50 条 · 何时开始施行](条文补录14202.lean#L1103) |
| [山西省河道管理条例](原文/山西省河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e) | 37 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 地域和事项](条文补录302.lean#L70) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L341) · [第 4 条 · 义务](行为规范006.lean#L482) · [第 5 条 · 直接负责事项](条文补录801.lean#L1106) · [第 6 条 · 组织实施主体](条文补录2201.lean#L1026) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L354) · [第 8 条 · 义务](行为规范006.lean#L486) · [第 9 条 · 义务](行为规范006.lean#L490) · [10](山西省河道管理条例.lean#L11) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 12 条 · 义务](行为规范006.lean#L494) · [第 13 条 · 并列原则分项复核](条文补录5901.lean#L356) · [第 14 条 · 义务](行为规范006.lean#L498) · [第 15 条 · 分句条件义务](条文补录601.lean#L1782) · [第 16 条 · 依法办理主体核对](条文补录5501.lean#L110) · [第 17 条 · 普遍禁止](条文补录701.lean#L1574) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L521) · [19](山西省河道管理条例.lean#L37) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1196) · [第 21 条 · 分句条件义务](条文补录601.lean#L1795) · [第 22 条 · 会同办理](条文补录1201.lean#L1014) · [第 23 条 · 义务](行为规范006.lean#L502) · [第 24 条 · 标准规范核对](条文补录1401.lean#L819) · [第 25 条 · 层级履行核对](条文补录4701.lean#L373) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1209) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L883) · [第 28 条 · 义务](行为规范006.lean#L506) · [第 29 条 · 义务](行为规范006.lean#L510) · [第 30 条 · 义务](行为规范006.lean#L514) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L1573) · [第 32 条 · 罚款区间](条文补录002.lean#L1687) · [第 33 条 · 罚款区间](数值规则.lean#L1158) · [第 34 条 · 罚款区间](条文补录002.lean#L1700) · [第 35 条 · 罚款区间](条文补录002.lean#L1713) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1586) · [第 37 条 · 何时开始施行](条文补录002.lean#L1727) |
| [山西省泉域水资源保护条例](原文/山西省泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0185f64f492e3a4f) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1346) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L333) · [第 3 条 · 并列原则核对](条文补录1401.lean#L832) · [第 4 条 · 义务](行为规范006.lean#L521) · [第 5 条 · 直接负责事项](条文补录801.lean#L1121) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L559) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L372) · [第 8 条 · 义务](行为规范006.lean#L525) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L161) · [10](山西省泉域水资源保护条例.lean#L11) · [第 11 条 · 条件义务](条文补录402.lean#L379) · [第 12 条 · 清单义务适用](条文补录2001.lean#L167) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L505) · [第 14 条 · 并列行为核对](条文补录2301.lean#L642) · [第 15 条 · 期限余量](数值规则.lean#L1171) · [第 16 条 · 分项禁止](条文补录302.lean#L86) · [第 17 条 · 直接负责事项](条文补录801.lean#L1136) · [第 18 条 · 行动优先性核对](条文补录2501.lean#L572) · [第 19 条 · 义务](行为规范006.lean#L529) · [第 20 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L192) · [第 21 条 · 并列行动分别核对](条文补录6001.lean#L385) · [第 22 条 · 会同分工核对](条文补录4401.lean#L124) · [23](山西省泉域水资源保护条例.lean#L32) · [第 24 条 · 义务](行为规范006.lean#L533) · [第 25 条 · 行动合法性核对](条文补录2501.lean#L585) · [第 26 条 · 义务](行为规范006.lean#L537) · [第 27 条 · 义务](行为规范006.lean#L541) · [第 28 条 · 县级以上职责](条文补录701.lean#L1587) · [第 29 条 · 义务](行为规范006.lean#L545) · [第 30 条 · 法律行政法规转致](条文补录1001.lean#L1599) · [第 31 条 · 罚款区间](条文补录002.lean#L1740) · [第 32 条 · 罚款区间](条文补录002.lean#L1753) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L1612) · [第 34 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L156) · [第 35 条 · 何时开始施行](条文补录002.lean#L1766) |
| [山西省法律援助条例](原文/山西省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a91794273a6) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1361) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 义务](行为规范006.lean#L552) · [第 4 条 · 直接负责事项](条文补录801.lean#L1151) · [第 5 条 · 义务](行为规范006.lean#L556) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 7 条 · 义务](行为规范006.lean#L560) · [第 8 条 · 义务](行为规范006.lean#L564) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L672) · [第 10 条 · 逐项权限核对](条文补录4301.lean#L476) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L641) · [第 12 条 · 任一情形](条文补录002.lean#L1779) · [第 13 条 · 日数余量](条文补录002.lean#L1799) · [第 14 条 · 期限余量](数值规则.lean#L1184) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L727) · [17](山西省法律援助条例.lean#L11) · [第 18 条 · 明示前提的承办核对](条文补录10601.lean#L352) · [第 19 条 · 可选行为记录](条文补录14811.lean#L12) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L538) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L658) · [第 22 条 · 日数余量](条文补录002.lean#L1813) · [第 23 条 · 组织实施主体](条文补录2201.lean#L1039) · [第 24 条 · 日数余量](条文补录002.lean#L1827) · [第 25 条 · 日数余量](条文补录002.lean#L1841) · [26](山西省法律援助条例.lean#L31) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L929) · [第 28 条 · 任一情形](条文补录002.lean#L1858) · [第 29 条 · 日数余量](条文补录002.lean#L1879) · [第 30 条 · 日数余量](条文补录002.lean#L1893) · [第 31 条 · 义务](行为规范006.lean#L568) · [第 32 条 · 周期办理](条文补录1201.lean#L1027) · [第 33 条 · 主体许可行为](条文补录901.lean#L1078) · [第 34 条 · 日数余量](条文补录002.lean#L1907) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L896) · [第 36 条 · 义务](行为规范006.lean#L572) · [第 37 条 · 义务](行为规范006.lean#L576) · [第 38 条 · 两类引用要求核对](条文补录5201.lean#L687) · [第 39 条 · 法律行政法规转致](条文补录1001.lean#L1625) · [第 40 条 · 处分对象与直接责任核对](条文补录8701.lean#L123) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L1638) · [第 42 条 · 何时开始施行](条文补录002.lean#L1929) |
| [山西省消费者权益保护条例](原文/山西省消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1376) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 3 条 · 原则适用核对](条文补录3801.lean#L166) · [第 4 条 · 义务](行为规范006.lean#L583) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L1651) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L702) · [第 7 条 · 逐项权利核对](条文补录4301.lean#L492) · [第 8 条 · 行使条件与完整事项](条文补录2101.lean#L740) · [第 9 条 · 条件义务](条文补录402.lean#L392) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L400) · [第 11 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L156) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L675) · [第 13 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L252) · [第 14 条 · 阶段义务](条文补录501.lean#L782) · [第 15 条 · 先义务后禁止分句核对](条文补录4901.lean#L148) · [第 16 条 · 并列行为核对](条文补录2301.lean#L656) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L628) · [第 18 条 · 并列依据核对](条文补录2301.lean#L670) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L1808) · [第 20 条 · 提前量](条文补录101.lean#L1469) · [第 21 条 · 条件义务](条文补录402.lean#L405) · [第 22 条 · 日数余量](条文补录002.lean#L1942) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L650) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1286) · [第 25 条 · 义务](行为规范006.lean#L587) · [第 26 条 · 义务](行为规范006.lean#L591) · [第 27 条 · 义务](行为规范006.lean#L595) · [第 28 条 · 义务](行为规范006.lean#L599) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L909) · [第 30 条 · 义务](行为规范006.lean#L603) · [第 31 条 · 县级以上职责](条文补录701.lean#L1600) · [第 32 条 · 分项义务](条文补录302.lean#L109) · [33](山西省消费者权益保护条例.lean#L11) · [34](山西省消费者权益保护条例.lean#L27) · [第 35 条 · 义务](行为规范006.lean#L607) · [第 36 条 · 分项义务](条文补录302.lean#L130) · [第 37 条 · 工作日数余量](条文补录002.lean#L1957) · [第 38 条 · 期限余量](数值规则.lean#L1197) · [第 39 条 · 条件许可行为](条文补录901.lean#L1091) · [第 40 条 · 鼓励事项](条文补录1501.lean#L1300) · [第 41 条 · 禁止](行为规范006.lean#L611) · [第 42 条 · 法律行政法规转致](条文补录1001.lean#L1651) · [第 43 条 · 罚款区间](条文补录002.lean#L1971) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1664) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L1677) · [第 46 条 · 参照执行与事项核对](条文补录8501.lean#L347) · [第 47 条 · 何时开始施行](条文补录002.lean#L1984) |
| [山西省消防条例](原文/山西省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1391) · [第 2 条 · 地域和事项](条文补录302.lean#L149) · [第 3 条 · 县级以上职责](条文补录701.lean#L1613) · [4](山西省消防条例.lean#L11) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L154) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 7 条 · 村居委员会职责](条文补录701.lean#L1626) · [第 8 条 · 义务](行为规范006.lean#L618) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1665) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L1040) · [第 11 条 · 地方活动月的月份和历法](条文补录31101.lean#L22) · [第 12 条 · 义务](行为规范006.lean#L622) · [第 13 条 · 义务](行为规范006.lean#L626) · [第 14 条 · 义务](行为规范006.lean#L630) · [第 15 条 · 义务](行为规范006.lean#L634) · [第 16 条 · 加强工作](条文补录1701.lean#L415) · [第 17 条 · 组织实施主体](条文补录2201.lean#L1052) · [第 18 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [19](山西省消防条例.lean#L25) · [第 20 条 · 办理管理主体](条文补录2201.lean#L1065) · [第 21 条 · 首项核对办理要求](条文补录17501.lean#L159) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 23 条 · 两项禁止](条文补录601.lean#L1821) · [第 24 条 · 条件义务](条文补录402.lean#L418) · [第 25 条 · 按引导语核对前两项义务](条文补录16301.lean#L555) · [第 26 条 · 分句条件义务](条文补录602.lean#L14) · [第 27 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L232) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1222) · [第 29 条 · 乡镇和街道职责](条文补录701.lean#L1639) · [第 30 条 · 条件下的两项义务](条文补录602.lean#L27) · [第 31 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L232) · [第 32 条 · 分句条件义务](条文补录602.lean#L40) · [第 33 条 · 及时办理](条文补录1201.lean#L1053) · [第 34 条 · 义务](行为规范006.lean#L638) · [第 35 条 · 阶段禁止](条文补录501.lean#L795) · [第 36 条 · 依指定依据办理](条文补录1201.lean#L1066) · [第 37 条 · 义务](行为规范006.lean#L642) · [第 38 条 · 并列两项任务](条文补录1101.lean#L741) · [第 39 条 · 并列两项任务](条文补录1101.lean#L754) · [第 40 条 · 明示途径核对](条文补录2701.lean#L571) · [第 41 条 · 首项核对列明范围](条文补录17501.lean#L180) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L584) · [第 43 条 · 义务](行为规范006.lean#L646) · [第 44 条 · 列举前两项分别核对](条文补录6101.lean#L232) · [第 45 条 · 前件合读与选择办理](条文补录15301.lean#L965) · [第 46 条 · 办理管理主体](条文补录2201.lean#L1078) · [第 47 条 · 条件义务](条文补录402.lean#L431) · [第 48 条 · 义务](行为规范006.lean#L650) · [第 49 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 50 条 · 立即办理](条文补录1201.lean#L1079) · [第 51 条 · 消防车辆通行费豁免](条文补录40204.lean#L7) · [第 52 条 · 阶段禁止](条文补录501.lean#L808) · [第 53 条 · 义务](行为规范006.lean#L654) · [第 54 条 · 制定文件](条文补录1601.lean#L922) · [第 55 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L43) · [第 56 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [第 57 条 · 社会公开](条文补录1201.lean#L1092) · [第 58 条 · 法律行政法规转致](条文补录1001.lean#L1690) · [第 59 条 · 罚款区间](条文补录002.lean#L1997) · [第 60 条 · 罚款区间](条文补录002.lean#L2010) · [第 61 条 · 罚款区间](条文补录002.lean#L2023) · [第 62 条 · 期限余量](数值规则.lean#L1211) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L1703) · [第 64 条 · 何时开始施行](条文补录002.lean#L2036) |
| [山西省涉及国家安全事项建设项目管理条例](原文/山西省涉及国家安全事项建设项目管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录15003.lean#L29) · [第 2 条 · 地域和事项](条文补录302.lean#L165) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L371) · [第 4 条 · 义务](行为规范006.lean#L661) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L118) · [第 6 条 · 义务](行为规范006.lean#L665) · [第 7 条 · 首项核对列明范围](条文补录17501.lean#L201) · [第 8 条 · 直接负责事项](条文补录801.lean#L1166) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L642) · [第 10 条 · 分项义务](条文补录302.lean#L182) · [11](山西省涉及国家安全事项建设项目管理条例.lean#L11) · [第 12 条 · 并列行为核对](条文补录2301.lean#L684) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L453) · [第 14 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L113) · [第 15 条 · 日数余量](条文补录002.lean#L2049) · [第 16 条 · 条件许可行为](条文补录901.lean#L1104) · [第 17 条 · 期限余量](数值规则.lean#L1224) · [第 18 条 · 首项核对列明范围](条文补录17501.lean#L222) · [第 19 条 · 条件义务](条文补录402.lean#L444) · [第 20 条 · 义务](行为规范006.lean#L669) · [第 21 条 · 分句条件义务](条文补录602.lean#L53) · [第 22 条 · 事后履责分支核对](条文补录3701.lean#L656) · [第 23 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L9) · [第 24 条 · 同句分段核对禁止与义务](条文补录14812.lean#L48) · [25](山西省涉及国家安全事项建设项目管理条例.lean#L41) · [第 26 条 · 条件义务](条文补录402.lean#L457) · [第 27 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L108) · [第 28 条 · 义务](行为规范006.lean#L673) · [第 29 条 · 法律行政法规转致](条文补录1001.lean#L1716) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L1729) · [第 32 条 · 何时开始施行](条文补录002.lean#L2063) |
| [山西省清真食品监督管理条例](原文/山西省清真食品监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L551) · [第 2 条 · 地域和事项](条文补录302.lean#L205) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 4 条 · 普遍义务](条文补录701.lean#L1652) · [第 5 条 · 直接负责事项](条文补录801.lean#L1181) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L924) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L935) · [第 8 条 · 条件许可行为](条文补录901.lean#L1117) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L670) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L104) · [第 11 条 · 义务接收对象核对](条文补录2901.lean#L152) · [第 12 条 · 期限余量](数值规则.lean#L1238) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L468) · [14](山西省清真食品监督管理条例.lean#L11) · [15](山西省清真食品监督管理条例.lean#L28) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1235) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1248) · [第 18 条 · 当时履责分支核对](条文补录3701.lean#L684) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1261) · [第 20 条 · 罚款区间](条文补录002.lean#L2076) · [第 21 条 · 罚款区间](条文补录002.lean#L2089) · [第 22 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L245) · [第 23 条 · 罚款区间](条文补录002.lean#L2102) · [第 24 条 · 罚款区间](条文补录002.lean#L2115) · [第 25 条 · 履职行为行政处分核对](条文补录3401.lean#L320) · [第 26 条 · 何时开始施行](条文补录14202.lean#L1117) |
| [山西省湿地保护条例](原文/山西省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8) | 39 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L267) · [第 3 条 · 义务](行为规范006.lean#L680) · [第 4 条 · 层级职责核对](条文补录4701.lean#L388) · [第 5 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 6 条 · 义务](行为规范006.lean#L684) · [第 7 条 · 义务](行为规范006.lean#L688) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L1314) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L387) · [第 10 条 · 决定审批主体](条文补录2201.lean#L1091) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L597) · [12](山西省湿地保护条例.lean#L11) · [第 13 条 · 指定主体共同办理的核对](条文补录13901.lean#L537) · [第 14 条 · 决定审批主体](条文补录2201.lean#L1104) · [第 15 条 · 义务](行为规范006.lean#L692) · [第 16 条 · 报批后单项程序核对](条文补录4501.lean#L155) · [第 17 条 · 义务](行为规范006.lean#L696) · [18](山西省湿地保护条例.lean#L39) · [第 19 条 · 分句条件义务](条文补录602.lean#L66) · [第 20 条 · 义务](行为规范006.lean#L700) · [第 21 条 · 义务](行为规范006.lean#L704) · [第 22 条 · 所据情况和办理记录](条文补录10901.lean#L284) · [第 23 条 · 比例下限](条文补录101.lean#L1480) · [第 24 条 · 制定编制主体](条文补录2201.lean#L1117) · [第 25 条 · 报告报送要求](条文补录2401.lean#L336) · [第 26 条 · 禁止行为](条文补录002.lean#L2128) · [第 27 条 · 义务](行为规范006.lean#L708) · [第 28 条 · 义务](行为规范006.lean#L712) · [第 29 条 · 义务](行为规范006.lean#L716) · [第 30 条 · 义务](行为规范006.lean#L720) · [第 31 条 · 义务](行为规范006.lean#L724) · [第 32 条 · 义务](行为规范006.lean#L728) · [第 33 条 · 义务](行为规范006.lean#L732) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1679) · [第 35 条 · 法律行政法规转致](条文补录1001.lean#L1742) · [第 36 条 · 罚款区间](数值规则.lean#L1251) · [第 37 条 · 罚款区间](条文补录002.lean#L2144) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1755) · [第 39 条 · 何时开始施行](条文补录002.lean#L2157) |
| [山西省煤炭清洁高效利用促进条例](原文/山西省煤炭清洁高效利用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818727bc1701876f36ba8d5b2a) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L569) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L282) · [第 3 条 · 原则适用核对](条文补录3801.lean#L180) · [第 4 条 · 义务](行为规范006.lean#L739) · [第 5 条 · 直接负责事项](条文补录801.lean#L1196) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L732) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L402) · [第 8 条 · 编制文件](条文补录1601.lean#L948) · [第 9 条 · 义务](行为规范006.lean#L743) · [第 10 条 · 义务](行为规范006.lean#L747) · [第 11 条 · 履行方式限定核对](条文补录6201.lean#L234) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L1693) · [第 13 条 · 义务](行为规范006.lean#L751) · [第 14 条 · 义务](行为规范006.lean#L755) · [第 15 条 · 指定主体实际经办的核对](条文补录14809.lean#L27) · [第 16 条 · 义务](行为规范006.lean#L759) · [第 17 条 · 加强工作](条文补录1701.lean#L428) · [第 18 条 · 支持事项](条文补录1501.lean#L1328) · [第 19 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L143) · [20](山西省煤炭清洁高效利用促进条例.lean#L11) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L750) · [第 22 条 · 鼓励事项](条文补录1501.lean#L1342) · [第 23 条 · 鼓励事项](条文补录1501.lean#L1356) · [第 24 条 · 支持事项](条文补录1501.lean#L1370) · [第 25 条 · 义务](行为规范006.lean#L763) · [26](山西省煤炭清洁高效利用促进条例.lean#L35) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L961) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1768) · [第 29 条 · 何时开始施行](条文补录002.lean#L2170) |
| [山西省燃气管理条例](原文/山西省燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180df819f3770d0) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1406) · [第 2 条 · 释义及其明列示例核对](条文补录9201.lean#L56) · [第 3 条 · 并列原则核对](条文补录1401.lean#L845) · [第 4 条 · 义务](行为规范006.lean#L770) · [第 5 条 · 县级以上职责](条文补录701.lean#L1665) · [第 6 条 · 义务](行为规范006.lean#L774) · [第 7 条 · 义务](行为规范006.lean#L778) · [第 8 条 · 义务](行为规范006.lean#L782) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L168) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 11 条 · 当时履责分支核对](条文补录3701.lean#L698) · [12](山西省燃气管理条例.lean#L11) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L768) · [第 14 条 · 期限余量](数值规则.lean#L1264) · [第 15 条 · 义务](行为规范006.lean#L786) · [第 16 条 · 义务](行为规范006.lean#L790) · [第 17 条 · 义务](行为规范006.lean#L794) · [第 18 条 · 分句条件义务](条文补录602.lean#L79) · [第 19 条 · 义务](行为规范006.lean#L798) · [第 20 条 · 义务](行为规范006.lean#L802) · [第 21 条 · 义务](行为规范006.lean#L806) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1274) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L974) · [第 24 条 · 机构身份与职责记录](条文补录13401.lean#L46) · [第 25 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L128) · [第 26 条 · 义务](行为规范006.lean#L810) · [第 27 条 · 两项禁止](条文补录602.lean#L92) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L772) · [第 29 条 · 义务](行为规范006.lean#L814) · [第 30 条 · 义务](行为规范006.lean#L818) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L987) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L522) · [第 33 条 · 禁止行为](条文补录002.lean#L2183) · [第 34 条 · 禁止行为](条文补录002.lean#L2206) · [35](山西省燃气管理条例.lean#L31) · [第 36 条 · 工作日数余量](条文补录002.lean#L2224) · [第 37 条 · 条件义务](条文补录402.lean#L470) · [第 38 条 · 条件义务](条文补录402.lean#L483) · [第 39 条 · 义务](行为规范006.lean#L822) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L1287) · [第 41 条 · 禁止](行为规范006.lean#L826) · [第 42 条 · 义务](行为规范006.lean#L830) · [第 43 条 · 义务](行为规范006.lean#L834) · [第 44 条 · 分句条件义务](条文补录602.lean#L105) · [第 45 条 · 及时办理](条文补录1201.lean#L1105) · [第 46 条 · 阶段义务](条文补录501.lean#L821) · [第 47 条 · 鼓励事项](条文补录1501.lean#L1384) · [第 48 条 · 县级以上职责](条文补录701.lean#L1678) · [第 49 条 · 法律行政法规转致](条文补录1001.lean#L1781) · [第 50 条 · 罚款区间](条文补录002.lean#L2237) · [第 51 条 · 罚款区间](条文补录002.lean#L2250) · [第 52 条 · 罚款区间](条文补录002.lean#L2264) · [第 53 条 · 罚款区间](条文补录002.lean#L2277) · [第 54 条 · 罚款区间](条文补录002.lean#L2290) · [第 55 条 · 罚款区间](条文补录002.lean#L2303) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L1794) · [第 57 条 · 制定编制主体](条文补录2201.lean#L1130) · [第 58 条 · 何时开始施行](条文补录14202.lean#L1131) |
| [山西省物业管理条例](原文/山西省物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb1b1dd3e5694) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1421) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L297) · [第 3 条 · 义务](行为规范006.lean#L841) · [第 4 条 · 职责分工事项](条文补录801.lean#L1211) · [第 5 条 · 义务](行为规范006.lean#L845) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1707) · [第 7 条 · 并列原则核对](条文补录1401.lean#L858) · [第 8 条 · 条件下的两项义务](条文补录602.lean#L118) · [第 9 条 · 义务](行为规范006.lean#L849) · [第 10 条 · 义务](行为规范006.lean#L853) · [第 11 条 · 转引依据与办理记录](条文补录13501.lean#L122) · [第 12 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 13 条 · 日数余量](条文补录002.lean#L2316) · [第 14 条 · 期限余量](数值规则.lean#L1289) · [第 15 条 · 日数余量](条文补录002.lean#L2332) · [第 16 条 · 数量上限](条文补录101.lean#L1499) · [第 17 条 · 日数余量](条文补录002.lean#L2347) · [第 18 条 · 日数余量](条文补录002.lean#L2365) · [第 19 条 · 分项禁止](条文补录302.lean#L221) · [第 20 条 · 日数余量](条文补录002.lean#L2387) · [第 21 条 · 逐年办理](条文补录1201.lean#L1118) · [第 22 条 · 公示公开要求](条文补录2401.lean#L349) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L610) · [第 24 条 · 明示途径核对](条文补录2701.lean#L623) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1300) · [第 26 条 · 日数余量](条文补录002.lean#L2405) · [第 27 条 · 数量上限](条文补录101.lean#L1522) · [28](山西省物业管理条例.lean#L11) · [29](山西省物业管理条例.lean#L32) · [第 30 条 · 办理管理主体](条文补录2201.lean#L1143) · [第 31 条 · 日数余量](条文补录002.lean#L2419) · [第 32 条 · 条件义务](条文补录402.lean#L496) · [第 33 条 · 日数余量](条文补录002.lean#L2433) · [第 34 条 · 列举事项的分项归属](条文补录12801.lean#L301) · [第 35 条 · 义务](行为规范006.lean#L857) · [第 36 条 · 条件下的义务与禁止](条文补录602.lean#L131) · [第 37 条 · 义务与禁止](条文补录602.lean#L144) · [第 38 条 · 主体许可行为](条文补录901.lean#L1130) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L753) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L589) · [第 41 条 · 条件义务](条文补录402.lean#L509) · [第 42 条 · 提前量](条文补录101.lean#L1534) · [第 43 条 · 日数余量](条文补录002.lean#L2448) · [第 44 条 · 数量上限](条文补录101.lean#L1547) · [第 45 条 · 阶段义务](条文补录501.lean#L834) · [第 46 条 · 适用语境与履行义务](条文补录13801.lean#L470) · [第 47 条 · 日数余量](条文补录002.lean#L2469) · [第 48 条 · 两类引用要求核对](条文补录5201.lean#L717) · [第 49 条 · 义务](行为规范006.lean#L861) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1721) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L1313) · [第 52 条 · 分项禁止](条文补录302.lean#L246) · [第 53 条 · 加强工作](条文补录1701.lean#L441) · [第 54 条 · 同一记录办理事项核对](条文补录6701.lean#L875) · [第 55 条 · 数量上限](条文补录101.lean#L1559) · [第 56 条 · 义务](行为规范006.lean#L865) · [第 57 条 · 义务](行为规范006.lean#L869) · [第 58 条 · 阶段义务](条文补录501.lean#L847) · [第 59 条 · 义务](行为规范006.lean#L873) · [第 60 条 · 并列三项任务](条文补录1101.lean#L767) · [第 61 条 · 义务](行为规范006.lean#L877) · [第 62 条 · 分项义务](条文补录302.lean#L277) · [第 63 条 · 义务](行为规范006.lean#L881) · [第 64 条 · 应为事项正反记录核对](条文补录9701.lean#L792) · [第 65 条 · 义务](行为规范006.lean#L885) · [第 66 条 · 法律行政法规转致](条文补录1001.lean#L1807) · [第 67 条 · 任一情形](条文补录002.lean#L2484) · [第 68 条 · 任一情形](条文补录002.lean#L2502) · [第 69 条 · 倍数罚款](条文补录101.lean#L1572) · [第 70 条 · 罚款区间](条文补录002.lean#L2522) · [第 71 条 · 倍数罚款](条文补录101.lean#L1586) · [第 72 条 · 刑事责任分支](条文补录1001.lean#L1820) · [第 73 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 74 条 · 数量下限](条文补录101.lean#L1600) · [第 75 条 · 参照执行与事项核对](条文补录8501.lean#L361) · [第 76 条 · 制定编制主体](条文补录2201.lean#L1156) · [第 77 条 · 何时开始施行](条文补录003.lean#L14) |
| [山西省生态环境保护条例](原文/山西省生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb18ff32b6bb1) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1436) · [第 2 条 · 地域和事项](条文补录302.lean#L298) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L354) · [第 4 条 · 村居委员会职责](条文补录701.lean#L1691) · [第 5 条 · 职责分工事项](条文补录801.lean#L1226) · [第 6 条 · 义务](行为规范001.lean#L895) · [第 7 条 · 义务](行为规范001.lean#L899) · [第 8 条 · 义务](行为规范001.lean#L903) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L417) · [10](山西省生态环境保护条例.lean#L11) · [第 11 条 · 并列义务](条文补录402.lean#L522) · [第 12 条 · 县级以上职责](条文补录701.lean#L1704) · [第 13 条 · 义务](行为规范001.lean#L907) · [第 14 条 · 并列四项任务](条文补录1101.lean#L780) · [第 15 条 · 义务](行为规范001.lean#L911) · [第 16 条 · 义务](行为规范001.lean#L915) · [第 17 条 · 条件禁令分支核对](条文补录3701.lean#L712) · [第 18 条 · 并列三项任务](条文补录1101.lean#L793) · [第 19 条 · 义务](行为规范001.lean#L919) · [第 20 条 · 直接负责事项](条文补录801.lean#L1241) · [第 21 条 · 义务](行为规范001.lean#L923) · [第 22 条 · 分期最低次数核对](条文补录5701.lean#L81) · [第 23 条 · 义务](行为规范001.lean#L927) · [第 24 条 · 义务](行为规范001.lean#L931) · [第 25 条 · 公示公开要求](条文补录2401.lean#L362) · [26](山西省生态环境保护条例.lean#L28) · [第 27 条 · 加强工作](条文补录1701.lean#L454) · [第 28 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L120) · [第 29 条 · 义务](行为规范001.lean#L935) · [第 30 条 · 逐年办理](条文补录1201.lean#L1131) · [第 31 条 · 条件下的两项义务](条文补录602.lean#L157) · [第 32 条 · 分句条件禁止](条文补录602.lean#L170) · [第 33 条 · 可选办理方式](条文补录3101.lean#L698) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1326) · [第 35 条 · 义务](行为规范001.lean#L939) · [第 36 条 · 组织活动](条文补录1701.lean#L467) · [第 37 条 · 同案两步履行核对](条文补录6001.lean#L415) · [第 38 条 · 义务](行为规范001.lean#L943) · [第 39 条 · 加强工作](条文补录1701.lean#L480) · [第 40 条 · 义务](行为规范001.lean#L947) · [第 41 条 · 条件义务](条文补录402.lean#L535) · [第 42 条 · 义务](行为规范001.lean#L951) · [第 43 条 · 义务](行为规范001.lean#L955) · [第 44 条 · 明示途径核对](条文补录2701.lean#L636) · [第 45 条 · 义务](行为规范001.lean#L959) · [第 46 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L227) · [第 47 条 · 义务](行为规范001.lean#L963) · [第 48 条 · 义务](行为规范001.lean#L967) · [第 49 条 · 义务](行为规范001.lean#L971) · [第 50 条 · 义务](行为规范001.lean#L975) · [第 51 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 52 条 · 条件履责分支核对](条文补录3701.lean#L726) · [第 53 条 · 义务](行为规范001.lean#L979) · [第 54 条 · 义务](行为规范001.lean#L983) · [第 55 条 · 分句条件义务](条文补录602.lean#L183) · [第 56 条 · 义务](行为规范001.lean#L987) · [第 57 条 · 完整引文语境下的履行义务](条文补录17801.lean#L101) · [第 58 条 · 义务](行为规范001.lean#L991) · [第 59 条 · 义务](行为规范001.lean#L995) · [第 60 条 · 义务](行为规范001.lean#L999) · [第 61 条 · 义务](行为规范001.lean#L1003) · [第 62 条 · 义务](行为规范001.lean#L1007) · [第 63 条 · 并列三项任务](条文补录1101.lean#L806) · [第 64 条 · 并列四项任务](条文补录1101.lean#L819) · [第 65 条 · 义务](行为规范001.lean#L1011) · [第 66 条 · 义务](行为规范001.lean#L1015) · [第 67 条 · 工作措施与目标分列核对](条文补录10401.lean#L373) · [第 68 条 · 法律行政法规转致](条文补录1002.lean#L13) · [第 69 条 · 刑事责任分支](条文补录1002.lean#L26) · [第 70 条 · 何时开始施行](条文补录14202.lean#L1145) |
| [山西省电力设施保护条例](原文/山西省电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1451) · [第 2 条 · 地域和事项](条文补录302.lean#L314) · [第 3 条 · 并列两项任务](条文补录1101.lean#L832) · [第 4 条 · 主体许可行为](条文补录901.lean#L1143) · [第 5 条 · 职责分工事项](条文补录801.lean#L1256) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L891) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L692) · [第 9 条 · 完整引文语境下的行使权利](条文补录17801.lean#L119) · [第 10 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 11 条 · 分项释义同一对象核对](条文补录9201.lean#L71) · [第 12 条 · 普遍禁止](条文补录701.lean#L1717) · [第 13 条 · 及时办理](条文补录1201.lean#L1144) · [第 14 条 · 分句条件义务](条文补录602.lean#L196) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L730) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L746) · [17](山西省电力设施保护条例.lean#L11) · [第 18 条 · 分句条件义务](条文补录602.lean#L209) · [第 19 条 · 分句条件义务](条文补录602.lean#L222) · [20](山西省电力设施保护条例.lean#L33) · [第 21 条 · 提前量](条文补录101.lean#L1618) · [第 22 条 · 日数余量](条文补录003.lean#L27) · [第 23 条 · 任一情形](条文补录003.lean#L41) · [第 24 条 · 分项禁止](条文补录302.lean#L331) · [第 25 条 · 首项核对明列禁止](条文补录17501.lean#L243) · [第 26 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L606) · [第 27 条 · 分项义务](条文补录302.lean#L352) · [第 28 条 · 逐项禁令核对](条文补录4301.lean#L508) · [第 29 条 · 数量下限](条文补录101.lean#L1634) · [第 30 条 · 罚款区间](数值规则.lean#L1303) · [第 31 条 · 限期指令核对](条文补录2601.lean#L166) · [第 32 条 · 依法办理主体核对](条文补录5501.lean#L124) · [第 33 条 · 罚款区间](条文补录003.lean#L59) · [第 34 条 · 责令事项核对](条文补录2601.lean#L180) · [第 35 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L249) · [第 36 条 · 刑事责任分支](条文补录1002.lean#L39) · [第 37 条 · 何时开始施行](条文补录003.lean#L72) |
| [山西省电动自行车管理条例](原文/山西省电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12f6b417e61c2) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1466) · [第 2 条 · 地域和事项](条文补录302.lean#L370) · [第 3 条 · 并列原则核对](条文补录1401.lean#L871) · [第 4 条 · 义务](行为规范006.lean#L892) · [第 5 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L78) · [第 6 条 · 义务](行为规范006.lean#L896) · [第 7 条 · 义务](行为规范006.lean#L900) · [第 8 条 · 标准规范核对](条文补录1401.lean#L884) · [第 9 条 · 并列行为核对](条文补录2301.lean#L698) · [第 10 条 · 义务](行为规范006.lean#L904) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L940) · [第 12 条 · 鼓励事项](条文补录1501.lean#L1398) · [第 13 条 · 鼓励事项](条文补录1501.lean#L1412) · [14](山西省电动自行车管理条例.lean#L11) · [第 15 条 · 日数余量](条文补录003.lean#L85) · [第 16 条 · 义务](行为规范006.lean#L908) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1339) · [第 18 条 · 日数余量](条文补录003.lean#L104) · [第 19 条 · 期限余量](数值规则.lean#L1316) · [第 20 条 · 年满周岁](条文补录101.lean#L1647) · [第 21 条 · 禁止行为](条文补录003.lean#L117) · [第 22 条 · 并列义务](条文补录402.lean#L548) · [第 23 条 · 条件义务](条文补录402.lean#L561) · [第 24 条 · 规定要求核对](条文补录1401.lean#L897) · [第 25 条 · 分句条件义务](条文补录602.lean#L235) · [第 26 条 · 逐项禁令核对](条文补录4301.lean#L524) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L907) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1352) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L1073) · [第 30 条 · 义务](行为规范006.lean#L912) · [第 31 条 · 义务](行为规范006.lean#L916) · [第 32 条 · 加强工作](条文补录1701.lean#L493) · [第 33 条 · 清单义务适用](条文补录2001.lean#L181) · [第 34 条 · 督促职责核对](条文补录2801.lean#L663) · [第 35 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L709) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L740) · [第 37 条 · 法律行政法规转致](条文补录1002.lean#L52) · [第 38 条 · 阶段义务](条文补录501.lean#L860) · [第 39 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 40 条 · 任一情形](条文补录003.lean#L140) · [第 41 条 · 罚款区间](条文补录003.lean#L158) · [42](山西省电动自行车管理条例.lean#L51) · [第 43 条 · 义务与禁止](条文补录602.lean#L248) · [第 44 条 · 罚款区间](条文补录003.lean#L172) · [第 45 条 · 刑事责任分支](条文补录1002.lean#L65) · [第 46 条 · 何时开始施行](条文补录003.lean#L187) |
| [山西省畜禽屠宰管理条例](原文/山西省畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190954359de042f) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1481) · [第 2 条 · 地域和事项](条文补录302.lean#L387) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L373) · [第 4 条 · 义务](行为规范006.lean#L923) · [第 5 条 · 直接负责事项](条文补录801.lean#L1271) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L392) · [第 7 条 · 义务](行为规范006.lean#L927) · [第 8 条 · 首项明确行为的履行义务](条文补录18401.lean#L300) · [第 9 条 · 全部条件](条文补录003.lean#L200) · [第 10 条 · 日数余量](条文补录003.lean#L221) · [第 11 条 · 日数余量](条文补录003.lean#L236) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L1000) · [第 13 条 · 数量下限](条文补录101.lean#L1666) · [第 14 条 · 标准规范核对](条文补录1401.lean#L910) · [第 15 条 · 明示的遵守事项与依据](条文补录25501.lean#L41) · [第 16 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L258) · [第 17 条 · 数量下限](条文补录101.lean#L1678) · [第 18 条 · 数量下限](条文补录101.lean#L1695) · [第 19 条 · 数量下限](条文补录101.lean#L1707) · [第 20 条 · 逐项禁令核对](条文补录4301.lean#L540) · [第 21 条 · 数量下限](条文补录101.lean#L1718) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L317) · [第 23 条 · 数量下限](条文补录101.lean#L1729) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L430) · [第 25 条 · 期限余量](数值规则.lean#L1331) · [第 26 条 · 县级以上职责](条文补录701.lean#L1730) · [27](山西省畜禽屠宰管理条例.lean#L11) · [第 28 条 · 义务](行为规范006.lean#L931) · [第 29 条 · 义务](行为规范006.lean#L935) · [第 30 条 · 法律行政法规转致](条文补录1002.lean#L78) · [第 31 条 · 倍数罚款](条文补录101.lean#L1745) · [第 32 条 · 罚款区间](条文补录003.lean#L252) · [第 33 条 · 罚款区间](条文补录003.lean#L265) · [第 34 条 · 罚款区间](条文补录003.lean#L283) · [第 35 条 · 倍数罚款](条文补录101.lean#L1761) · [第 36 条 · 倍数罚款](条文补录101.lean#L1777) · [第 37 条 · 罚款区间](条文补录003.lean#L296) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L1365) · [第 39 条 · 刑事责任分支](条文补录1002.lean#L91) · [第 40 条 · 所在地适用对象与文件或任务的关系](条文补录43201.lean#L75) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L762) · [42](山西省畜禽屠宰管理条例.lean#L29) · [第 43 条 · 何时开始施行](条文补录003.lean#L309) |
| [山西省知识产权保护工作条例](原文/山西省知识产权保护工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37d6a1290827) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1496) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L726) · [第 3 条 · 义务](行为规范006.lean#L942) · [第 4 条 · 直接负责事项](条文补录801.lean#L1286) · [第 5 条 · 义务](行为规范006.lean#L946) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L432) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1735) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L1013) · [第 9 条 · 义务](行为规范006.lean#L950) · [第 10 条 · 义务](行为规范006.lean#L954) · [第 11 条 · 义务](行为规范006.lean#L958) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L1749) · [第 13 条 · 制度建立和完善分项核对](条文补录7201.lean#L236) · [第 14 条 · 义务](行为规范006.lean#L962) · [第 15 条 · 义务](行为规范006.lean#L966) · [第 16 条 · 义务](行为规范006.lean#L970) · [第 17 条 · 义务](行为规范006.lean#L974) · [第 18 条 · 义务](行为规范006.lean#L978) · [第 19 条 · 县级以上职责](条文补录701.lean#L1743) · [第 20 条 · 义务](行为规范006.lean#L982) · [第 21 条 · 明示途径核对](条文补录2701.lean#L649) · [第 22 条 · 义务](行为规范006.lean#L986) · [第 23 条 · 义务](行为规范006.lean#L990) · [第 24 条 · 义务](行为规范006.lean#L994) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L712) · [26](山西省知识产权保护工作条例.lean#L11) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1763) · [第 28 条 · 义务](行为规范006.lean#L998) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L923) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L662) · [第 31 条 · 分句条件义务](条文补录602.lean#L261) · [第 32 条 · 及时办理](条文补录1201.lean#L1157) · [第 33 条 · 批准或同意等前提](条文补录501.lean#L873) · [第 34 条 · 报告报送要求](条文补录2401.lean#L375) · [第 35 条 · 义务](行为规范006.lean#L1002) · [第 36 条 · 义务](行为规范006.lean#L1006) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1777) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L1426) · [第 39 条 · 鼓励事项](条文补录1501.lean#L1440) · [第 40 条 · 义务](行为规范006.lean#L1010) · [41](山西省知识产权保护工作条例.lean#L42) · [第 42 条 · 义务](行为规范006.lean#L1014) · [第 43 条 · 义务](行为规范006.lean#L1018) · [第 44 条 · 何时开始施行](条文补录003.lean#L322) |
| [山西省矿产资源管理条例](原文/山西省矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815006955aa) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1511) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L194) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L251) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L1791) · [第 5 条 · 义务](行为规范006.lean#L1025) · [第 6 条 · 直接负责事项](条文补录801.lean#L1301) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L266) · [第 8 条 · 合同确定申请人的勘查类型](条文补录40205.lean#L7) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L556) · [第 10 条 · 日数余量](条文补录003.lean#L335) · [第 11 条 · 义务](行为规范006.lean#L1029) · [第 12 条 · 日数提前量核对](条文补录3201.lean#L54) · [第 13 条 · 条件义务](条文补录402.lean#L574) · [第 14 条 · 完整引文语境下的行使权利](条文补录17801.lean#L137) · [第 15 条 · 前件和对应事项之事实前提](条文补录19501.lean#L620) · [第 16 条 · 明列事项的承办核对](条文补录10601.lean#L369) · [第 17 条 · 阶段义务](条文补录501.lean#L886) · [第 18 条 · 数量上限](条文补录101.lean#L1792) · [第 19 条 · 按引导语核对前两项义务](条文补录16301.lean#L623) · [第 20 条 · 日数余量](条文补录003.lean#L351) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L732) · [第 22 条 · 条件义务](条文补录402.lean#L587) · [第 23 条 · 单项禁止记录核对](条文补录10101.lean#L212) · [第 24 条 · 条件义务](条文补录402.lean#L600) · [第 25 条 · 可选决策程序](条文补录3101.lean#L726) · [第 26 条 · 义务](行为规范006.lean#L1033) · [第 27 条 · 可选组织及规划](条文补录3101.lean#L740) · [第 28 条 · 阶段义务](条文补录501.lean#L899) · [第 29 条 · 义务](行为规范006.lean#L1037) · [第 30 条 · 普遍禁止](条文补录701.lean#L1756) · [第 31 条 · 条件下的两项义务](条文补录602.lean#L274) · [第 32 条 · 单类引用要求核对](条文补录5201.lean#L747) · [第 33 条 · 分句条件义务](条文补录602.lean#L287) · [第 34 条 · 按时办理](条文补录1201.lean#L1170) · [第 35 条 · 期限余量](数值规则.lean#L1345) · [第 36 条 · 罚款上限](条文补录101.lean#L1806) · [第 37 条 · 日数余量](条文补录003.lean#L366) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L778) · [第 39 条 · 立即指令核对](条文补录2601.lean#L194) · [40](山西省矿产资源管理条例.lean#L11) · [第 41 条 · 罚款上限](条文补录101.lean#L1817) · [42](山西省矿产资源管理条例.lean#L31) · [第 43 条 · 罚款上限](条文补录101.lean#L1828) · [第 44 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L59) · [第 45 条 · 履职行为行政处分核对](条文补录3401.lean#L334) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L794) · [第 47 条 · 何时开始施行](条文补录14202.lean#L1159) |
| [山西省社会信用条例](原文/山西省社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1526) · [第 2 条 · 地域和事项](条文补录302.lean#L405) · [第 3 条 · 并列原则核对](条文补录1401.lean#L923) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L598) · [第 5 条 · 义务](行为规范006.lean#L1044) · [第 6 条 · 分项义务](条文补录302.lean#L421) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L202) · [第 8 条 · 清单义务适用](条文补录2001.lean#L195) · [第 9 条 · 条件义务](条文补录402.lean#L613) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L1805) · [第 12 条 · 鼓励事项](条文补录1501.lean#L1454) · [第 13 条 · 适用语境与履行义务](条文补录14818.lean#L28) · [第 14 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L281) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L487) · [第 17 条 · 义务](行为规范006.lean#L1048) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L431) · [第 19 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L1819) · [第 21 条 · 义务](行为规范006.lean#L1052) · [第 22 条 · 加强工作](条文补录1701.lean#L506) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L1026) · [第 24 条 · 制度建设动作核对](条文补录7201.lean#L296) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L766) · [第 26 条 · 明示义务主体与共同条件](条文补录27201.lean#L135) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L611) · [第 28 条 · 列举情形之一](条文补录302.lean#L443) · [第 29 条 · 可选组织及规划](条文补录3101.lean#L754) · [第 30 条 · 按项核对办理要求](条文补录9301.lean#L539) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L754) · [32](山西省社会信用条例.lean#L11) · [第 33 条 · 义务](行为规范006.lean#L1056) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L1039) · [第 35 条 · 义务](行为规范006.lean#L1060) · [第 36 条 · 并列原则核对](条文补录1401.lean#L936) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1468) · [第 38 条 · 加强工作力度核对](条文补录2801.lean#L676) · [第 39 条 · 条件义务](条文补录402.lean#L626) · [第 40 条 · 条件义务](条文补录402.lean#L639) · [41](山西省社会信用条例.lean#L27) · [第 42 条 · 期限余量](数值规则.lean#L1358) · [第 43 条 · 条件下的两项义务](条文补录602.lean#L300) · [第 44 条 · 禁止行为](条文补录003.lean#L379) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L1052) · [第 46 条 · 义务](行为规范006.lean#L1064) · [第 47 条 · 义务](行为规范006.lean#L1068) · [第 48 条 · 履职行为处分核对](条文补录3401.lean#L348) · [第 49 条 · 何时开始施行](条文补录003.lean#L397) |
| [山西省社区居家养老服务条例](原文/山西省社区居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f6553ae750e1) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1541) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L312) · [第 3 条 · 原则适用核对](条文补录3801.lean#L208) · [第 4 条 · 义务](行为规范006.lean#L1075) · [第 5 条 · 直接负责事项](条文补录801.lean#L1316) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L939) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1482) · [第 8 条 · 义务](行为规范006.lean#L1079) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L493) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L1769) · [第 11 条 · 许可条件与方式](条文补录2101.lean#L779) · [第 12 条 · 县级以上职责](条文补录701.lean#L1782) · [第 13 条 · 条件义务](条文补录402.lean#L652) · [第 14 条 · 依法履行事项核对](条文补录5501.lean#L138) · [第 15 条 · 县级以上职责](条文补录701.lean#L1795) · [第 16 条 · 义务](行为规范006.lean#L1083) · [第 17 条 · 义务](行为规范006.lean#L1087) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L1833) · [第 19 条 · 政策表述与资格](条文补录1901.lean#L1847) · [第 20 条 · 县级以上职责](条文补录701.lean#L1808) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L1861) · [第 22 条 · 会同机构与办理环节](条文补录7501.lean#L176) · [第 23 条 · 义务](行为规范006.lean#L1091) · [24](山西省社区居家养老服务条例.lean#L11) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L392) · [第 26 条 · 县级以上职责](条文补录701.lean#L1821) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1875) · [第 28 条 · 义务](行为规范006.lean#L1095) · [第 29 条 · 义务](行为规范006.lean#L1099) · [第 30 条 · 义务](行为规范006.lean#L1103) · [第 31 条 · 法律行政法规转致](条文补录1002.lean#L104) · [第 32 条 · 倍数罚款](条文补录101.lean#L1839) · [第 33 条 · 倍数罚款](条文补录101.lean#L1853) · [第 34 条 · 刑事责任分支](条文补录1002.lean#L117) · [第 35 条 · 刑事责任分支](条文补录1002.lean#L130) · [36](山西省社区居家养老服务条例.lean#L31) · [第 37 条 · 何时开始施行](条文补录003.lean#L410) |
| [山西省禁止公共场所随地吐痰的规定](原文/山西省禁止公共场所随地吐痰的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8566ac02b4) | 18 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 地域和事项](条文补录302.lean#L466) · [3](山西省禁止公共场所随地吐痰的规定.lean#L11) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 5 条 · 义务](行为规范006.lean#L1110) · [第 6 条 · 义务](行为规范006.lean#L1114) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L689) · [第 8 条 · 期间履责分支核对](条文补录3701.lean#L768) · [9](山西省禁止公共场所随地吐痰的规定.lean#L37) · [第 10 条 · 义务](行为规范006.lean#L1118) · [第 11 条 · 鼓励事项](条文补录1501.lean#L1496) · [第 12 条 · 主体许可行为](条文补录901.lean#L1156) · [第 13 条 · 县级以上职责](条文补录702.lean#L14) · [第 14 条 · 义务](行为规范006.lean#L1122) · [第 15 条 · 罚款区间](数值规则.lean#L1371) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L1065) · [第 17 条 · 义务](行为规范006.lean#L1126) · [第 18 条 · 何时开始施行](条文补录003.lean#L423) |
| [山西省禁牧轮牧休牧条例](原文/山西省禁牧轮牧休牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301860fca3f835863) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1556) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L327) · [第 3 条 · 原则适用核对](条文补录3801.lean#L222) · [第 4 条 · 义务](行为规范007.lean#L63) · [第 5 条 · 直接负责事项](条文补录801.lean#L1331) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L205) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L1078) · [第 8 条 · 及时办理](条文补录1201.lean#L1183) · [第 9 条 · 义务](行为规范007.lean#L67) · [10](山西省禁牧轮牧休牧条例.lean#L11) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L955) · [第 12 条 · 义务](行为规范007.lean#L71) · [第 13 条 · 义务](行为规范007.lean#L75) · [第 14 条 · 义务](行为规范007.lean#L79) · [第 15 条 · 制定文件](条文补录1601.lean#L1091) · [第 16 条 · 义务](行为规范007.lean#L83) · [第 17 条 · 义务](行为规范007.lean#L87) · [第 18 条 · 义务](行为规范007.lean#L91) · [第 19 条 · 及时办理](条文补录1201.lean#L1196) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L762) · [第 21 条 · 责令事项核对](条文补录2601.lean#L208) · [第 22 条 · 罚款区间](数值规则.lean#L1402) · [第 23 条 · 刑事责任分支](条文补录1002.lean#L169) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L446) · [第 25 条 · 何时开始施行](条文补录003.lean#L464) |
| [山西省私营企业工会条例](原文/山西省私营企业工会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281594985656) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1571) · [第 2 条 · 地域和事项](条文补录302.lean#L482) · [第 3 条 · 机构定位的正向归入](条文补录21201.lean#L122) · [第 4 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L75) · [第 5 条 · 义务](行为规范001.lean#L1022) · [6](山西省私营企业工会条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L1026) · [第 8 条 · 报告报送要求](条文补录2401.lean#L388) · [第 9 条 · 私营企业工会候选人回避](条文补录38803.lean#L7) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L971) · [第 11 条 · 前件和对应事项之事实前提](条文补录19501.lean#L638) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L534) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L812) · [第 14 条 · 协助职责核对](条文补录2801.lean#L702) · [第 15 条 · 协助职责核对](条文补录2801.lean#L715) · [第 16 条 · 义务](行为规范001.lean#L1030) · [第 17 条 · 规定要求核对](条文补录1401.lean#L949) · [第 18 条 · 同一主体整组行为的行使权利](条文补录17001.lean#L198) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L782) · [第 20 条 · 条件义务](条文补录402.lean#L691) · [第 21 条 · 督促职责核对](条文补录2801.lean#L728) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L972) · [第 23 条 · 可选议事与提交程序](条文补录3101.lean#L768) · [第 24 条 · 前件和对应事项之同时办理](条文补录19501.lean#L656) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L796) · [26](山西省私营企业工会条例.lean#L29) · [第 27 条 · 义务](行为规范001.lean#L1034) · [第 28 条 · 条件义务](条文补录402.lean#L704) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L515) · [第 30 条 · 司法机关追究分支](条文补录1002.lean#L182) · [第 31 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L249) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L810) · [第 33 条 · 何时开始施行](条文补录14202.lean#L1176) |
| [山西省科学技术协会条例](原文/山西省科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814fd0c55a5) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1586) · [第 2 条 · 机构定位的正向归入](条文补录21201.lean#L144) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L176) · [第 4 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L228) · [第 5 条 · 受保护事项及适用前提](条文补录23201.lean#L71) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L552) · [7](山西省科学技术协会条例.lean#L11) · [第 8 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L246) · [第 9 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L92) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L221) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L411) · [第 12 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L264) · [第 13 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L282) · [第 14 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L160) · [第 15 条 · 地方治理明确措施的记录](条文补录21101.lean#L240) · [第 16 条 · 地方治理明确措施的记录](条文补录21101.lean#L259) · [第 17 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L430) · [第 18 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L26) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L640) · [第 20 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L300) · [第 21 条 · 监督主体与受监督对象](条文补录23201.lean#L92) · [第 22 条 · 地方措施的行为与目标分别核实](条文补录24101.lean#L12) · [23](山西省科学技术协会条例.lean#L37) · [第 24 条 · 履职行为行政处分核对](条文补录3401.lean#L362) · [第 25 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L388) · [第 26 条 · 何时开始施行](条文补录14202.lean#L1190) |
| [山西省科学技术进步条例](原文/山西省科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1601) · [第 2 条 · 地域和事项](条文补录302.lean#L498) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L988) · [第 4 条 · 义务](行为规范007.lean#L98) · [第 5 条 · 层级职责核对](条文补录4701.lean#L403) · [第 6 条 · 义务](行为规范007.lean#L102) · [第 7 条 · 义务](行为规范007.lean#L106) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1510) · [第 9 条 · 义务](行为规范007.lean#L110) · [第 10 条 · 义务](行为规范007.lean#L114) · [第 11 条 · 义务](行为规范007.lean#L118) · [第 12 条 · 鼓励事项](条文补录1501.lean#L1524) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1889) · [第 14 条 · 义务](行为规范007.lean#L122) · [第 15 条 · 义务](行为规范007.lean#L126) · [16](山西省科学技术进步条例.lean#L11) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1903) · [第 18 条 · 支持事项](条文补录1501.lean#L1538) · [第 19 条 · 主体许可行为](条文补录901.lean#L1169) · [第 20 条 · 义务](行为规范007.lean#L130) · [第 21 条 · 并列四项任务](条文补录1101.lean#L858) · [第 22 条 · 义务](行为规范007.lean#L134) · [第 23 条 · 义务](行为规范007.lean#L138) · [第 24 条 · 义务](行为规范007.lean#L142) · [第 25 条 · 义务](行为规范007.lean#L146) · [第 26 条 · 义务](行为规范007.lean#L150) · [第 27 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L320) · [第 28 条 · 义务](行为规范007.lean#L154) · [第 29 条 · 义务](行为规范007.lean#L158) · [第 30 条 · 义务](行为规范007.lean#L162) · [第 31 条 · 义务](行为规范007.lean#L166) · [第 32 条 · 指定主体实际经办的核对](条文补录13901.lean#L554) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1917) · [第 34 条 · 义务](行为规范007.lean#L170) · [第 35 条 · 义务](行为规范007.lean#L174) · [第 36 条 · 义务](行为规范007.lean#L178) · [第 37 条 · 义务](行为规范007.lean#L182) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L1104) · [第 39 条 · 义务](行为规范007.lean#L186) · [40](山西省科学技术进步条例.lean#L29) · [第 41 条 · 义务](行为规范007.lean#L190) · [第 42 条 · 义务](行为规范007.lean#L194) · [第 43 条 · 义务](行为规范007.lean#L198) · [第 44 条 · 义务](行为规范007.lean#L202) · [第 45 条 · 义务](行为规范007.lean#L206) · [第 46 条 · 义务](行为规范007.lean#L210) · [第 47 条 · 义务](行为规范007.lean#L214) · [第 48 条 · 义务](行为规范007.lean#L218) · [第 49 条 · 义务](行为规范007.lean#L222) · [第 50 条 · 义务](行为规范007.lean#L226) · [第 51 条 · 义务](行为规范007.lean#L230) · [第 52 条 · 义务](行为规范007.lean#L234) · [第 53 条 · 义务](行为规范007.lean#L238) · [第 54 条 · 县级以上职责](条文补录702.lean#L27) · [第 55 条 · 制度建设动作核对](条文补录7201.lean#L311) · [第 56 条 · 义务](行为规范007.lean#L242) · [第 57 条 · 义务](行为规范007.lean#L246) · [第 58 条 · 义务](行为规范007.lean#L250) · [第 59 条 · 制度建立和完善分项核对](条文补录7201.lean#L326) · [第 60 条 · 县级以上职责](条文补录702.lean#L40) · [第 61 条 · 义务](行为规范007.lean#L254) · [第 62 条 · 义务](行为规范007.lean#L258) · [第 63 条 · 义务](行为规范007.lean#L262) · [第 64 条 · 义务](行为规范007.lean#L266) · [第 65 条 · 何时开始施行](条文补录003.lean#L477) |
| [山西省科技创新促进条例](原文/山西省科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1616) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L342) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L832) · [第 4 条 · 义务](行为规范001.lean#L1041) · [第 5 条 · 直接负责事项](条文补录801.lean#L1346) · [第 6 条 · 义务](行为规范001.lean#L1045) · [第 7 条 · 义务](行为规范001.lean#L1049) · [第 8 条 · 可选办理方式](条文补录3101.lean#L782) · [第 9 条 · 分句条件义务](条文补录602.lean#L339) · [第 10 条 · 可选行为记录](条文补录9901.lean#L392) · [第 11 条 · 主体许可行为](条文补录901.lean#L1182) · [第 12 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L351) · [第 13 条 · 义务](行为规范001.lean#L1053) · [第 14 条 · 可选行为记录](条文补录9901.lean#L411) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L792) · [第 16 条 · 制定编制主体](条文补录2201.lean#L1169) · [第 17 条 · 科研项目主持人的自主权](条文补录37302.lean#L6) · [第 18 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L341) · [20](山西省科技创新促进条例.lean#L11) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L796) · [第 22 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 23 条 · 另有规定例外核对](条文补录8001.lean#L86) · [24](山西省科技创新促进条例.lean#L28) · [第 25 条 · 指定主体实际经办的核对](条文补录13901.lean#L571) · [第 26 条 · 可选行为记录](条文补录9901.lean#L430) · [第 27 条 · 比例下限](条文补录101.lean#L1867) · [第 28 条 · 可选办理方式](条文补录3101.lean#L810) · [第 29 条 · 义务](行为规范001.lean#L1057) · [第 30 条 · 义务](行为规范001.lean#L1061) · [第 31 条 · 义务](行为规范001.lean#L1065) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L411) · [第 33 条 · 义务](行为规范001.lean#L1069) · [第 34 条 · 并列行动分别核对](条文补录6001.lean#L445) · [第 35 条 · 刑事责任分支](条文补录1002.lean#L195) · [第 36 条 · 刑事责任分支](条文补录1002.lean#L208) · [第 37 条 · 何时开始施行](条文补录14202.lean#L1207) |
| [山西省突发事件应对条例](原文/山西省突发事件应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab) | 48 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L199) · [第 2 条 · 地域和事项](条文补录302.lean#L514) · [第 3 条 · 单类引用要求核对](条文补录5201.lean#L777) · [第 4 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L109) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1117) · [第 6 条 · 义务](行为规范002.lean#L12) · [第 7 条 · 乡镇和街道职责](条文补录702.lean#L53) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L130) · [第 9 条 · 义务](行为规范002.lean#L16) · [第 10 条 · 义务](行为规范002.lean#L20) · [第 11 条 · 义务](行为规范002.lean#L24) · [第 12 条 · 首项核对列明范围](条文补录17501.lean#L264) · [第 13 条 · 规定要求核对](条文补录1401.lean#L962) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 15 条 · 义务](行为规范002.lean#L28) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L1130) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L460) · [第 18 条 · 义务](行为规范002.lean#L32) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L624) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L1109) · [第 21 条 · 义务](行为规范002.lean#L36) · [第 22 条 · 义务](行为规范002.lean#L40) · [第 23 条 · 义务](行为规范002.lean#L44) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L1143) · [第 25 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L215) · [第 26 条 · 义务](行为规范002.lean#L48) · [第 27 条 · 可选申请及提议](条文补录3101.lean#L824) · [第 28 条 · 义务](行为规范002.lean#L52) · [第 29 条 · 县级以上职责](条文补录702.lean#L66) · [第 30 条 · 条件义务](条文补录402.lean#L717) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L688) · [第 32 条 · 义务](行为规范002.lean#L56) · [第 33 条 · 义务](行为规范002.lean#L60) · [第 34 条 · 条件义务](条文补录402.lean#L730) · [第 35 条 · 及时办理](条文补录1201.lean#L1209) · [第 36 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L232) · [第 37 条 · 义务](行为规范002.lean#L64) · [第 38 条 · 数量下限](条文补录101.lean#L1884) · [第 39 条 · 普遍禁止](条文补录702.lean#L79) · [第 40 条 · 义务](行为规范002.lean#L68) · [第 41 条 · 义务](行为规范002.lean#L72) · [42](山西省突发事件应对条例.lean#L11) · [43](山西省突发事件应对条例.lean#L32) · [第 44 条 · 义务](行为规范002.lean#L76) · [第 45 条 · 义务](行为规范002.lean#L80) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L657) · [第 47 条 · 责任转致核对](条文补录3301.lean#L208) · [第 48 条 · 何时开始施行](条文补录14202.lean#L1221) |
| [山西省粮食安全保障条例](原文/山西省粮食安全保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1631) · [第 2 条 · 地域和事项](条文补录302.lean#L530) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L449) · [4](山西省粮食安全保障条例.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L1361) · [第 6 条 · 并列两项任务](条文补录1101.lean#L871) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L447) · [第 8 条 · 义务](行为规范007.lean#L273) · [第 9 条 · 义务](行为规范007.lean#L277) · [第 10 条 · 义务](行为规范007.lean#L281) · [第 11 条 · 义务](行为规范007.lean#L285) · [第 12 条 · 义务](行为规范007.lean#L289) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L1127) · [第 14 条 · 义务](行为规范007.lean#L293) · [第 15 条 · 义务](行为规范007.lean#L297) · [16](山西省粮食安全保障条例.lean#L31) · [第 17 条 · 义务](行为规范007.lean#L301) · [第 18 条 · 办理管理主体](条文补录2201.lean#L1182) · [第 19 条 · 义务](行为规范007.lean#L305) · [第 20 条 · 分项义务](条文补录302.lean#L546) · [第 21 条 · 义务](行为规范007.lean#L309) · [第 22 条 · 义务](行为规范007.lean#L313) · [第 23 条 · 义务](行为规范007.lean#L317) · [第 24 条 · 列举情形之一](条文补录302.lean#L568) · [第 25 条 · 义务](行为规范007.lean#L321) · [第 26 条 · 义务](行为规范007.lean#L325) · [第 27 条 · 义务](行为规范007.lean#L329) · [第 28 条 · 义务](行为规范007.lean#L333) · [第 29 条 · 义务](行为规范007.lean#L337) · [第 30 条 · 义务](行为规范007.lean#L341) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1378) · [第 32 条 · 普遍禁止](条文补录702.lean#L92) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L1156) · [第 34 条 · 义务](行为规范007.lean#L345) · [第 35 条 · 义务](行为规范007.lean#L349) · [第 36 条 · 义务](行为规范007.lean#L353) · [第 37 条 · 首项明确行为的履行义务](条文补录18401.lean#L334) · [第 38 条 · 条件义务](条文补录402.lean#L743) · [第 39 条 · 及时办理](条文补录1201.lean#L1222) · [第 40 条 · 义务](行为规范007.lean#L357) · [第 41 条 · 义务](行为规范007.lean#L361) · [第 42 条 · 会同办理义务核对](条文补录4401.lean#L140) · [第 43 条 · 义务](行为规范007.lean#L365) · [第 44 条 · 县级以上职责](条文补录702.lean#L105) · [第 45 条 · 阶段义务](条文补录501.lean#L912) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L263) · [第 47 条 · 法律行政法规转致](条文补录1002.lean#L221) · [第 48 条 · 刑事责任分支](条文补录1002.lean#L234) · [第 49 条 · 参照执行与事项核对](条文补录8501.lean#L375) · [第 50 条 · 何时开始施行](条文补录003.lean#L490) |
| [山西省红十字会条例](原文/山西省红十字会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192f4e1878515bc) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1646) · [第 2 条 · 地域和事项](条文补录302.lean#L588) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L468) · [第 4 条 · 义务](行为规范007.lean#L372) · [第 5 条 · 逐年活动所在周核对](条文补录11301.lean#L11) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L462) · [第 7 条 · 监督、指导与职权范围](条文补录21501.lean#L75) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L1552) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L461) · [第 10 条 · 明列经办方与办理记录](条文补录12401.lean#L117) · [第 11 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L50) · [第 12 条 · 组织和机构的层级门槛](条文补录36301.lean#L75) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L1169) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L1182) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L1195) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L1145) · [17](山西省红十字会条例.lean#L11) · [第 18 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L174) · [第 19 条 · 义务](行为规范007.lean#L376) · [第 20 条 · 一致关系核对](条文补录2701.lean#L701) · [21](山西省红十字会条例.lean#L25) · [第 22 条 · 可选组织及规划](条文补录3101.lean#L838) · [第 23 条 · 批准或同意等前提](条文补录501.lean#L925) · [第 24 条 · 条件义务](条文补录402.lean#L756) · [第 25 条 · 条件下的两项义务](条文补录602.lean#L352) · [第 26 条 · 并列公开核对](条文补录2301.lean#L712) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L987) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L1208) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L475) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L1221) · [第 31 条 · 义务](行为规范007.lean#L380) · [第 32 条 · 义务](行为规范007.lean#L384) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L1163) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L1566) · [第 35 条 · 义务](行为规范007.lean#L388) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L246) · [第 37 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L177) · [第 38 条 · 义务](行为规范007.lean#L392) · [第 39 条 · 义务](行为规范007.lean#L396) · [第 40 条 · 义务](行为规范007.lean#L400) · [第 41 条 · 支持职责核对](条文补录2801.lean#L741) · [第 42 条 · 义务](行为规范007.lean#L404) · [第 43 条 · 履行方式限定核对](条文补录6201.lean#L250) · [第 44 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1004) · [第 45 条 · 法律行政法规转致](条文补录1002.lean#L247) · [第 46 条 · 列举情形择一核对](条文补录4201.lean#L529) · [第 47 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L134) · [第 48 条 · 刑事责任分支](条文补录1002.lean#L260) · [第 49 条 · 何时开始施行](条文补录003.lean#L503) |
| [山西省红色文化遗址保护利用条例](原文/山西省红色文化遗址保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca31d36c094c) | 38 | [第 1 条 · 制定目的与混合依据核对](条文补录14203.lean#L48) · [第 2 条 · 地域和事项](条文补录302.lean#L604) · [第 3 条 · 地方条文中可独立核对的职责、事项和对象](条文补录41901.lean#L7) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L356) · [第 5 条 · 义务](行为规范007.lean#L411) · [第 6 条 · 义务](行为规范007.lean#L415) · [第 7 条 · 职责分工事项](条文补录801.lean#L1376) · [第 8 条 · 义务](行为规范007.lean#L419) · [第 9 条 · 县级以上职责](条文补录702.lean#L118) · [第 10 条 · 报请办理环节与受文机关](条文补录29201.lean#L80) · [第 11 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L106) · [第 12 条 · 制定编制主体](条文补录2201.lean#L1195) · [第 13 条 · 登记备案要求](条文补录2401.lean#L401) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L810) · [15](山西省红色文化遗址保护利用条例.lean#L11) · [16](山西省红色文化遗址保护利用条例.lean#L28) · [第 17 条 · 禁止行为](条文补录003.lean#L516) · [第 18 条 · 规划方案核对](条文补录1401.lean#L975) · [第 19 条 · 并列两项任务](条文补录1101.lean#L884) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L556) · [第 21 条 · 分项义务](条文补录302.lean#L620) · [第 22 条 · 层级权限核对](条文补录4701.lean#L418) · [第 23 条 · 并列原则核对](条文补录1401.lean#L988) · [第 24 条 · 义务](行为规范007.lean#L423) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1391) · [第 26 条 · 义务](行为规范007.lean#L427) · [第 27 条 · 两项义务分句核对](条文补录4901.lean#L165) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L754) · [第 29 条 · 列举的两种以上主体身份](条文补录31801.lean#L53) · [第 30 条 · 义务](行为规范007.lean#L431) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L824) · [第 32 条 · 法律行政法规转致](条文补录1002.lean#L273) · [第 33 条 · 罚款区间](数值规则.lean#L1415) · [第 34 条 · 罚款区间](条文补录003.lean#L536) · [第 35 条 · 罚款区间](条文补录003.lean#L549) · [第 36 条 · 刑事责任分支](条文补录1002.lean#L286) · [第 37 条 · 刑事责任分支](条文补录1002.lean#L299) · [第 38 条 · 何时开始施行](条文补录003.lean#L562) |
| [山西省组织实施宪法宣誓办法](原文/山西省组织实施宪法宣誓办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281263a552f4) | 10 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L12) · [2](山西省组织实施宪法宣誓办法.lean#L11) · [第 3 条 · 地方行政主体、公共职责与适用对象](条文补录40301.lean#L194) · [第 4 条 · 组织实施主体](条文补录2201.lean#L1208) · [第 5 条 · 组织实施主体](条文补录2201.lean#L1221) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L826) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L842) · [8](山西省组织实施宪法宣誓办法.lean#L26) · [9](山西省组织实施宪法宣誓办法.lean#L48) · [第 10 条 · 何时开始施行](条文补录14202.lean#L1235) |
| [山西省经济林发展条例](原文/山西省经济林发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174861d1101748a7ee3fe0274) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L587) · [第 2 条 · 地域和事项](条文补录302.lean#L642) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1181) · [第 4 条 · 义务](行为规范007.lean#L438) · [第 5 条 · 职责分工事项](条文补录801.lean#L1391) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L504) · [第 7 条 · 并列两项任务](条文补录1101.lean#L897) · [第 8 条 · 义务](行为规范007.lean#L442) · [第 9 条 · 义务](行为规范007.lean#L446) · [第 10 条 · 义务](行为规范007.lean#L450) · [第 11 条 · 义务](行为规范007.lean#L454) · [第 12 条 · 义务](行为规范007.lean#L458) · [第 13 条 · 义务](行为规范007.lean#L462) · [第 14 条 · 义务](行为规范007.lean#L466) · [第 15 条 · 义务](行为规范007.lean#L470) · [第 16 条 · 义务](行为规范007.lean#L474) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1931) · [第 18 条 · 主体许可行为](条文补录901.lean#L1195) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L506) · [第 20 条 · 支持事项](条文补录1501.lean#L1580) · [21](山西省经济林发展条例.lean#L11) · [22](山西省经济林发展条例.lean#L36) · [第 23 条 · 义务](行为规范007.lean#L478) · [第 24 条 · 义务](行为规范007.lean#L482) · [第 25 条 · 义务](行为规范007.lean#L486) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L805) · [第 27 条 · 义务](行为规范007.lean#L490) · [第 28 条 · 义务](行为规范007.lean#L494) · [第 29 条 · 义务](行为规范007.lean#L498) · [第 30 条 · 地方条款列举的两类主体及其身份归属](条文补录34401.lean#L25) · [第 31 条 · 义务](行为规范007.lean#L502) · [第 32 条 · 支持事项](条文补录1501.lean#L1594) · [第 33 条 · 刑事责任分支](条文补录1002.lean#L312) · [第 34 条 · 何时开始施行](条文补录003.lean#L575) |
| [山西省统计条例](原文/山西省统计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799df6140179b1ebdd9e328d) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1661) · [第 2 条 · 地域和事项](条文补录302.lean#L659) · [第 3 条 · 义务](行为规范007.lean#L509) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L476) · [第 5 条 · 义务](行为规范007.lean#L513) · [第 6 条 · 义务](行为规范007.lean#L517) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L1608) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L818) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L831) · [第 10 条 · 禁止](行为规范007.lean#L521) · [第 11 条 · 义务](行为规范007.lean#L525) · [第 12 条 · 义务](行为规范007.lean#L529) · [第 13 条 · 义务](行为规范007.lean#L533) · [第 14 条 · 期限余量](数值规则.lean#L1428) · [第 15 条 · 义务](行为规范007.lean#L537) · [第 16 条 · 并列义务](条文补录402.lean#L769) · [第 17 条 · 义务](行为规范007.lean#L541) · [第 18 条 · 义务](行为规范007.lean#L545) · [第 19 条 · 县级以上职责](条文补录702.lean#L131) · [第 20 条 · 义务](行为规范007.lean#L549) · [第 21 条 · 县级以上职责](条文补录702.lean#L144) · [22](山西省统计条例.lean#L11) · [第 23 条 · 主体许可行为](条文补录901.lean#L1208) · [第 24 条 · 制度建设动作核对](条文补录7201.lean#L371) · [第 25 条 · 直接负责事项](条文补录801.lean#L1406) · [第 26 条 · 如实提供](条文补录1201.lean#L1235) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L844) · [第 28 条 · 县级以上职责](条文补录702.lean#L157) · [第 29 条 · 分句条件义务](条文补录602.lean#L365) · [第 30 条 · 分句条件义务](条文补录602.lean#L378) · [第 31 条 · 处罚转致核对](条文补录3301.lean#L222) · [32](山西省统计条例.lean#L27) · [第 33 条 · 罚款区间](条文补录003.lean#L588) · [第 34 条 · 刑事责任分支](条文补录1002.lean#L325) · [第 35 条 · 何时开始施行](条文补录14202.lean#L1249) |
| [山西省绿色建筑发展条例](原文/山西省绿色建筑发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f9390185f64656b14fb4) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1676) · [第 2 条 · 地域和事项](条文补录302.lean#L675) · [第 3 条 · 义务](行为规范007.lean#L556) · [第 4 条 · 直接负责事项](条文补录801.lean#L1421) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L1945) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L477) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1622) · [第 8 条 · 义务](行为规范007.lean#L560) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L1234) · [第 10 条 · 阶段义务](条文补录501.lean#L938) · [第 11 条 · 县级以上职责](条文补录702.lean#L170) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L1247) · [13](山西省绿色建筑发展条例.lean#L11) · [14](山西省绿色建筑发展条例.lean#L34) · [第 15 条 · 义务](行为规范007.lean#L564) · [第 16 条 · 分句条件义务](条文补录602.lean#L391) · [第 17 条 · 义务](行为规范007.lean#L568) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L490) · [第 19 条 · 条件许可行为](条文补录901.lean#L1221) · [第 20 条 · 按项核对政策支持](条文补录9301.lean#L573) · [第 21 条 · 义务](行为规范007.lean#L572) · [第 22 条 · 单项政策用词核对](条文补录6401.lean#L124) · [第 23 条 · 配套多阶段核对](条文补录5601.lean#L37) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L1020) · [第 25 条 · 义务](行为规范007.lean#L576) · [第 26 条 · 分项义务](条文补录302.lean#L692) · [第 27 条 · 条件义务](条文补录402.lean#L782) · [第 28 条 · 义务](行为规范007.lean#L580) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L1036) · [第 30 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L1959) · [第 32 条 · 机构身份与应办事项记录](条文补录13401.lean#L64) · [第 33 条 · 报批后单项程序核对](条文补录4501.lean#L181) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L1052) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L857) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L743) · [第 37 条 · 义务](行为规范007.lean#L584) · [第 38 条 · 义务](行为规范007.lean#L588) · [第 39 条 · 法律行政法规转致](条文补录1002.lean#L338) · [第 40 条 · 罚款区间](数值规则.lean#L1442) · [第 41 条 · 责令事项核对](条文补录2601.lean#L222) · [第 42 条 · 罚款区间](条文补录003.lean#L601) · [第 43 条 · 责令事项核对](条文补录2601.lean#L236) · [第 44 条 · 罚款区间](条文补录003.lean#L614) · [第 45 条 · 刑事责任分支](条文补录1002.lean#L351) · [第 46 条 · 定义的属类与限定语核对](条文补录7301.lean#L191) · [第 47 条 · 参照执行与事项核对](条文补录8501.lean#L389) · [第 48 条 · 何时开始施行](条文补录003.lean#L627) |
| [山西省节约用水条例](原文/山西省节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f886cebd24f4) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1691) · [第 2 条 · 地域和事项](条文补录302.lean#L713) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L386) · [第 4 条 · 义务](行为规范007.lean#L595) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L183) · [第 6 条 · 义务](行为规范007.lean#L599) · [第 7 条 · 义务](行为规范007.lean#L603) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L1068) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L492) · [第 10 条 · 义务](行为规范007.lean#L607) · [第 11 条 · 义务](行为规范007.lean#L611) · [第 12 条 · 分句明示机构与承办事项](条文补录16201.lean#L136) · [第 13 条 · 条件禁止](条文补录402.lean#L795) · [第 14 条 · 任一情形](条文补录003.lean#L640) · [第 15 条 · 条件许可行为](条文补录901.lean#L1234) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L487) · [17](山西省节约用水条例.lean#L11) · [18](山西省节约用水条例.lean#L41) · [第 19 条 · 义务](行为规范007.lean#L615) · [第 20 条 · 义务](行为规范007.lean#L619) · [第 21 条 · 义务](行为规范007.lean#L623) · [第 22 条 · 义务](行为规范007.lean#L627) · [第 23 条 · 义务](行为规范007.lean#L631) · [第 24 条 · 政策表述与事项](条文补录1902.lean#L13) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1636) · [第 26 条 · 义务](行为规范007.lean#L635) · [第 27 条 · 政策表述与事项](条文补录1902.lean#L27) · [第 28 条 · 制定文件](条文补录1601.lean#L1260) · [第 29 条 · 加强工作](条文补录1701.lean#L545) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L767) · [第 31 条 · 义务](行为规范007.lean#L639) · [第 32 条 · 义务](行为规范007.lean#L643) · [第 33 条 · 行动优先性核对](条文补录2501.lean#L637) · [第 34 条 · 行动优先性核对](条文补录2501.lean#L650) · [第 35 条 · 义务](行为规范007.lean#L647) · [第 36 条 · 义务](行为规范007.lean#L651) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L430) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L41) · [第 39 条 · 义务](行为规范007.lean#L655) · [第 40 条 · 义务](行为规范007.lean#L659) · [第 41 条 · 法律行政法规转致](条文补录1002.lean#L364) · [第 42 条 · 罚款区间](条文补录003.lean#L660) · [第 43 条 · 罚款区间](数值规则.lean#L1455) · [第 44 条 · 刑事责任分支](条文补录1002.lean#L377) · [第 45 条 · 何时开始施行](条文补录003.lean#L675) |
| [山西省节约能源条例](原文/山西省节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50191018b21cf6352) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1706) · [第 2 条 · 地域和事项](条文补录302.lean#L730) · [第 3 条 · 原则适用核对](条文补录3801.lean#L236) · [第 4 条 · 义务](行为规范007.lean#L666) · [5](山西省节约能源条例.lean#L11) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L386) · [第 7 条 · 并列三项任务](条文补录1101.lean#L910) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L220) · [第 9 条 · 义务](行为规范007.lean#L670) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L714) · [第 11 条 · 义务](行为规范007.lean#L674) · [第 12 条 · 层级职责核对](条文补录4701.lean#L433) · [第 13 条 · 层级职责核对](条文补录4701.lean#L448) · [第 14 条 · 层级职责核对](条文补录4701.lean#L463) · [第 15 条 · 义务](行为规范007.lean#L678) · [第 16 条 · 义务](行为规范007.lean#L682) · [第 17 条 · 分工和事项分别核对](条文补录6801.lean#L235) · [第 18 条 · 义务](行为规范007.lean#L686) · [第 19 条 · 分句条件禁止](条文补录602.lean#L404) · [第 20 条 · 分句条件义务](条文补录602.lean#L417) · [第 21 条 · 义务](行为规范007.lean#L690) · [第 22 条 · 义务](行为规范007.lean#L694) · [第 23 条 · 会同分工核对](条文补录4401.lean#L156) · [第 24 条 · 义务](行为规范007.lean#L698) · [第 25 条 · 义务](行为规范007.lean#L702) · [第 26 条 · 义务](行为规范007.lean#L706) · [第 27 条 · 义务](行为规范007.lean#L710) · [第 28 条 · 义务](行为规范007.lean#L714) · [第 29 条 · 标准规范核对](条文补录1401.lean#L1001) · [第 30 条 · 标准规范核对](条文补录1401.lean#L1014) · [第 31 条 · 政策表述与事项](条文补录1902.lean#L55) · [第 32 条 · 鼓励事项](条文补录1501.lean#L1650) · [第 33 条 · 鼓励事项](条文补录1501.lean#L1664) · [第 34 条 · 义务](行为规范007.lean#L718) · [第 35 条 · 义务](行为规范007.lean#L722) · [第 36 条 · 鼓励事项](条文补录1501.lean#L1678) · [第 37 条 · 政策表述与事项](条文补录1902.lean#L69) · [第 38 条 · 法律行政法规转致](条文补录1002.lean#L390) · [第 39 条 · 罚款区间](数值规则.lean#L1468) · [第 40 条 · 罚款区间](条文补录003.lean#L688) · [第 41 条 · 刑事责任分支](条文补录1002.lean#L403) · [第 42 条 · 何时开始施行](条文补录003.lean#L701) |
| [山西省行政执法条例](原文/山西省行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L605) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L250) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1027) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L786) · [第 5 条 · 义务](行为规范007.lean#L729) · [第 6 条 · 义务](行为规范007.lean#L733) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L212) · [第 8 条 · 决定审批主体](条文补录2201.lean#L1234) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L401) · [第 10 条 · 任一情形](条文补录003.lean#L714) · [第 11 条 · 可选委托、授权及邀请](条文补录3101.lean#L852) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L870) · [第 13 条 · 期限余量](数值规则.lean#L1481) · [第 14 条 · 分句条件义务](条文补录602.lean#L430) · [第 15 条 · 条件义务](条文补录402.lean#L808) · [16](山西省行政执法条例.lean#L11) · [第 17 条 · 条件义务](条文补录402.lean#L821) · [第 18 条 · 义务](行为规范007.lean#L737) · [第 19 条 · 县级以上职责](条文补录702.lean#L196) · [第 20 条 · 阶段义务](条文补录501.lean#L951) · [第 21 条 · 义务](行为规范007.lean#L741) · [第 22 条 · 义务](行为规范007.lean#L745) · [第 23 条 · 义务](行为规范007.lean#L749) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L1003) · [第 25 条 · 清单许可适用](条文补录2001.lean#L209) · [第 26 条 · 数量下限](条文补录101.lean#L1897) · [27](山西省行政执法条例.lean#L28) · [第 28 条 · 日数余量](条文补录003.lean#L730) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L491) · [第 30 条 · 条件下的两项义务](条文补录602.lean#L443) · [第 31 条 · 义务](行为规范007.lean#L753) · [第 32 条 · 义务](行为规范007.lean#L757) · [第 33 条 · 列举前两项归类核对](条文补录6101.lean#L249) · [第 34 条 · 数量下限](条文补录101.lean#L1910) · [第 35 条 · 工作日数余量](条文补录003.lean#L752) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L674) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L543) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L557) · [第 39 条 · 何时开始施行](条文补录003.lean#L767) |
| [山西省见义勇为人员保护和奖励条例](原文/山西省见义勇为人员保护和奖励条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1721) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 3 条 · 参照执行与事项核对](条文补录8501.lean#L403) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L56) · [第 5 条 · 明示承办与办理环节](条文补录14802.lean#L10) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L1084) · [第 7 条 · 义务限定核对·依据或标准](条文补录10001.lean#L264) · [第 8 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L760) · [9](山西省见义勇为人员保护和奖励条例.lean#L11) · [第 10 条 · 期限余量](数值规则.lean#L1500) · [第 11 条 · 义务](行为规范007.lean#L764) · [第 12 条 · 条件义务](条文补录402.lean#L834) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L852) · [第 14 条 · 前件与履行记录](条文补录10701.lean#L804) · [第 15 条 · 事项与原文指定办理方](条文补录18801.lean#L164) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L674) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [第 18 条 · 办理机构的职能领域和组织类别](条文补录34801.lean#L44) · [第 19 条 · 前件和对应事项之事后办理](条文补录19501.lean#L692) · [第 20 条 · 当时履责分支核对](条文补录3701.lean#L838) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L852) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L777) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L588) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1692) · [25](山西省见义勇为人员保护和奖励条例.lean#L31) · [第 26 条 · 并列义务](条文补录402.lean#L847) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L691) · [第 28 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L33) · [第 29 条 · 并列行为核对](条文补录2301.lean#L726) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L708) · [第 31 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L406) · [第 32 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L424) · [第 33 条 · 何时开始施行](条文补录14202.lean#L1263) |
| [山西省规章设定罚款限额规定](原文/山西省规章设定罚款限额规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfe9e4b97431f) | 5 | [第 1 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L266) · [2](山西省规章设定罚款限额规定.lean#L11) · [3](山西省规章设定罚款限额规定.lean#L28) · [4](山西省规章设定罚款限额规定.lean#L47) · [第 5 条 · 何时开始施行](条文补录14202.lean#L1277) |
| [山西省警务辅助人员条例](原文/山西省警务辅助人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501909f6e8f733d2e) | 33 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L83) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1217) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L172) · [第 5 条 · 义务](行为规范007.lean#L771) · [第 6 条 · 直接负责事项](条文补录801.lean#L1436) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L1019) · [第 8 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L190) · [第 9 条 · 年满周岁](条文补录101.lean#L1931) · [第 10 条 · 任一情形](条文补录003.lean#L780) · [第 11 条 · 招聘时的优先聘用条件](条文补录38205.lean#L7) · [第 12 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L126) · [第 13 条 · 公示公开要求](条文补录2401.lean#L414) · [第 14 条 · 义务](行为规范007.lean#L775) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L456) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L794) · [第 17 条 · 分项义务](条文补录302.lean#L746) · [18](山西省警务辅助人员条例.lean#L11) · [第 19 条 · 义务](行为规范007.lean#L779) · [第 20 条 · 义务](行为规范007.lean#L783) · [第 21 条 · 条件义务](条文补录402.lean#L860) · [第 22 条 · 条件义务](条文补录402.lean#L873) · [第 23 条 · 义务](行为规范007.lean#L787) · [第 24 条 · 义务](行为规范007.lean#L791) · [第 25 条 · 义务](行为规范007.lean#L795) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L1235) · [第 27 条 · 组织及个人监督权核对](条文补录4001.lean#L71) · [28](山西省警务辅助人员条例.lean#L29) · [第 29 条 · 列举情形之一](条文补录302.lean#L766) · [第 30 条 · 法律行政法规转致](条文补录1002.lean#L416) · [第 31 条 · 刑事责任分支](条文补录1002.lean#L429) · [第 32 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L81) · [第 33 条 · 何时开始施行](条文补录14401.lean#L59) |
| [山西省计算机信息系统安全保护条例](原文/山西省计算机信息系统安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1736) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 3 条 · 义务](行为规范007.lean#L802) · [第 4 条 · 分项义务](条文补录302.lean#L789) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L663) · [第 6 条 · 义务](行为规范007.lean#L806) · [第 7 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L725) · [第 8 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L742) · [第 9 条 · 分句条件禁止](条文补录602.lean#L469) · [第 10 条 · 并列行为核对](条文补录2301.lean#L740) · [第 11 条 · 阶段义务](条文补录501.lean#L964) · [第 12 条 · 义务](行为规范007.lean#L810) · [第 13 条 · 期限余量](数值规则.lean#L1513) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L416) · [第 15 条 · 并列三项任务](条文补录1101.lean#L923) · [第 16 条 · 阶段义务](条文补录501.lean#L977) · [第 17 条 · 工作日数余量](条文补录003.lean#L799) · [第 18 条 · 分句条件义务](条文补录602.lean#L482) · [第 19 条 · 条件下的两项义务](条文补录602.lean#L495) · [第 20 条 · 义务](行为规范007.lean#L814) · [第 21 条 · 首项核对办理要求](条文补录17501.lean#L285) · [第 22 条 · 及时办理](条文补录1201.lean#L1248) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L792) · [第 24 条 · 法律行政法规转致](条文补录1002.lean#L442) · [第 25 条 · 罚款区间](条文补录003.lean#L814) · [26](山西省计算机信息系统安全保护条例.lean#L11) · [27](山西省计算机信息系统安全保护条例.lean#L28) · [第 28 条 · 何时开始施行](条文补录14202.lean#L1291) |
| [山西省计量监督管理条例](原文/山西省计量监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a1be45b11) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1751) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L264) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L318) · [第 4 条 · 两类引用要求核对](条文补录5201.lean#L807) · [第 5 条 · 义务](行为规范007.lean#L821) · [第 6 条 · 明示必要前提与行为顺序](条文补录23301.lean#L40) · [第 7 条 · 明示必要前提与行为顺序](条文补录23301.lean#L56) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L521) · [第 9 条 · 期限余量](数值规则.lean#L1526) · [第 10 条 · 义务与禁止](条文补录602.lean#L508) · [第 11 条 · 普遍禁止](条文补录702.lean#L209) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L1253) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L1100) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L822) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L605) · [第 16 条 · 按项核对明列禁止](条文补录9301.lean#L590) · [第 17 条 · 明示必要前提与行为顺序](条文补录23301.lean#L72) · [第 18 条 · 逐项禁令核对](条文补录4301.lean#L572) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L822) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L623) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L872) · [第 22 条 · 制定编制主体](条文补录2201.lean#L1247) · [第 23 条 · 逐项职权核对](条文补录4301.lean#L588) · [24](山西省计量监督管理条例.lean#L11) · [第 25 条 · 义务](行为规范007.lean#L825) · [第 26 条 · 单独分句中的禁止行为](条文补录16401.lean#L641) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L1035) · [第 28 条 · 处理依据转引核对](条文补录13701.lean#L353) · [第 29 条 · 处罚条件及认定核对](条文补录13701.lean#L371) · [第 30 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L442) · [第 31 条 · 日数余量](条文补录003.lean#L827) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L571) · [33](山西省计量监督管理条例.lean#L30) · [第 34 条 · 履职行为行政处分核对](条文补录3401.lean#L376) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L858) · [第 36 条 · 何时开始施行](条文补录14202.lean#L1305) |
| [山西省通信设施建设与保护条例](原文/山西省通信设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f88bd143286d) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1766) · [第 2 条 · 地域和事项](条文补录302.lean#L814) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L401) · [第 4 条 · 义务](行为规范007.lean#L832) · [第 5 条 · 直接负责事项](条文补录801.lean#L1451) · [第 6 条 · 义务](行为规范007.lean#L836) · [第 7 条 · 普遍禁止](条文补录702.lean#L222) · [第 8 条 · 义务](行为规范007.lean#L840) · [第 9 条 · 鼓励事项](条文补录1501.lean#L1706) · [第 10 条 · 政策表述与事项](条文补录1902.lean#L83) · [第 11 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L507) · [第 12 条 · 义务](行为规范007.lean#L844) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L892) · [第 14 条 · 分句条件义务](条文补录602.lean#L521) · [15](山西省通信设施建设与保护条例.lean#L11) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L1404) · [第 17 条 · 日数余量](条文补录003.lean#L840) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L727) · [第 19 条 · 条件义务](条文补录402.lean#L886) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L1116) · [第 21 条 · 义务](行为规范007.lean#L848) · [第 22 条 · 条件义务](条文补录402.lean#L899) · [第 23 条 · 并列行为核对](条文补录2301.lean#L754) · [第 24 条 · 清单禁止适用](条文补录2001.lean#L223) · [第 25 条 · 标准规范核对](条文补录1401.lean#L1040) · [26](山西省通信设施建设与保护条例.lean#L38) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L1051) · [第 28 条 · 履行时间限定核对](条文补录6201.lean#L266) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L840) · [第 30 条 · 禁止行为](条文补录003.lean#L854) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L1067) · [第 32 条 · 禁止行为](条文补录003.lean#L872) · [第 33 条 · 条件义务](条文补录402.lean#L912) · [第 34 条 · 分句条件义务](条文补录602.lean#L534) · [第 35 条 · 两项禁止](条文补录602.lean#L547) · [第 36 条 · 指定领域的行政办理机关与行为](条文补录32102.lean#L25) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L1417) · [第 38 条 · 法律行政法规转致](条文补录1002.lean#L455) · [第 39 条 · 罚款区间](条文补录003.lean#L892) · [第 40 条 · 任一情形](条文补录003.lean#L905) · [第 41 条 · 罚款区间](数值规则.lean#L1539) · [第 42 条 · 罚款区间](条文补录003.lean#L920) · [第 43 条 · 罚款区间](条文补录003.lean#L933) · [第 44 条 · 刑事责任分支](条文补录1002.lean#L468) · [第 45 条 · 何时开始施行](条文补录003.lean#L946) |
| [山西省道路运输条例](原文/山西省道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a62d13a8d4ff8) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1781) · [第 2 条 · 地域和事项](条文补录302.lean#L831) · [第 3 条 · 条件义务](条文补录402.lean#L925) · [第 4 条 · 义务](行为规范007.lean#L855) · [第 5 条 · 义务](行为规范007.lean#L859) · [6](山西省道路运输条例.lean#L11) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1720) · [第 8 条 · 义务](行为规范007.lean#L863) · [第 9 条 · 义务](行为规范007.lean#L867) · [第 10 条 · 义务](行为规范007.lean#L871) · [第 11 条 · 条件下的义务与禁止](条文补录602.lean#L560) · [第 12 条 · 工作措施与目标分列核对](条文补录14813.lean#L12) · [第 13 条 · 并列义务](条文补录402.lean#L938) · [第 14 条 · 阶段义务](条文补录501.lean#L990) · [第 15 条 · 义务](行为规范007.lean#L875) · [第 16 条 · 分句条件义务](条文补录602.lean#L573) · [第 17 条 · 义务](行为规范007.lean#L879) · [第 18 条 · 条件义务](条文补录402.lean#L951) · [第 19 条 · 义务](行为规范007.lean#L883) · [第 20 条 · 条件下的两项义务](条文补录602.lean#L586) · [第 21 条 · 分项义务](条文补录302.lean#L848) · [第 22 条 · 分项义务](条文补录302.lean#L868) · [第 23 条 · 义务](行为规范007.lean#L887) · [第 24 条 · 禁止行为](条文补录003.lean#L959) · [第 25 条 · 义务](行为规范007.lean#L891) · [第 26 条 · 条件义务](条文补录402.lean#L964) · [第 27 条 · 义务](行为规范007.lean#L895) · [第 28 条 · 并列行为核对](条文补录2301.lean#L768) · [第 29 条 · 机构定位的正向归入](条文补录21201.lean#L166) · [第 30 条 · 分项义务](条文补录302.lean#L888) · [第 31 条 · 义务](行为规范007.lean#L899) · [第 32 条 · 义务](行为规范007.lean#L903) · [第 33 条 · 义务](行为规范007.lean#L907) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L1271) · [第 35 条 · 逐项禁令核对](条文补录4301.lean#L604) · [第 36 条 · 所引规范类别与依据范围](条文补录31701.lean#L84) · [第 37 条 · 并列原则核对](条文补录1401.lean#L1053) · [第 38 条 · 义务](行为规范007.lean#L911) · [第 39 条 · 义务](行为规范007.lean#L915) · [第 40 条 · 两项义务分句核对](条文补录4901.lean#L182) · [第 41 条 · 义务](行为规范007.lean#L919) · [第 42 条 · 禁止行为](条文补录003.lean#L979) · [第 43 条 · 分句条件禁止](条文补录602.lean#L599) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L1083) · [45](山西省道路运输条例.lean#L42) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L1273) · [第 47 条 · 日数余量](条文补录003.lean#L998) · [第 48 条 · 法律行政法规转致](条文补录1002.lean#L481) · [第 49 条 · 罚款区间](数值规则.lean#L1552) · [第 50 条 · 处罚条件及认定核对](条文补录13701.lean#L389) · [第 51 条 · 刑事责任分支](条文补录1002.lean#L494) · [第 52 条 · 何时开始施行](条文补录003.lean#L1011) |
| [山西省邮政条例](原文/山西省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1796) · [第 2 条 · 地域和事项](条文补录302.lean#L910) · [第 3 条 · 义务](行为规范007.lean#L926) · [第 4 条 · 直接负责事项](条文补录801.lean#L1466) · [第 5 条 · 义务](行为规范007.lean#L930) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 7 条 · 义务](行为规范007.lean#L934) · [第 8 条 · 义务](行为规范007.lean#L938) · [第 9 条 · 义务和禁令分句分别核对](条文补录10301.lean#L268) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L1099) · [第 11 条 · 阶段义务](条文补录501.lean#L1003) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L605) · [13](山西省邮政条例.lean#L11) · [第 14 条 · 两项禁止](条文补录602.lean#L612) · [第 15 条 · 提前量](条文补录101.lean#L1948) · [第 16 条 · 期限余量](数值规则.lean#L1565) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L883) · [第 18 条 · 阶段义务](条文补录501.lean#L1016) · [第 19 条 · 前件和对应事项之事实前提](条文补录19501.lean#L710) · [20](山西省邮政条例.lean#L29) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L519) · [第 22 条 · 义务](行为规范007.lean#L942) · [第 23 条 · 逐项禁令核对](条文补录4301.lean#L620) · [第 24 条 · 义务](行为规范007.lean#L946) · [第 25 条 · 工作日数余量](条文补录003.lean#L1024) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L506) · [第 27 条 · 两项禁止](条文补录602.lean#L625) · [第 28 条 · 工作日数余量](条文补录003.lean#L1038) · [第 29 条 · 工作日数余量](条文补录003.lean#L1051) · [第 30 条 · 逐项禁令核对](条文补录4301.lean#L636) · [第 31 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 32 条 · 义务](行为规范007.lean#L950) · [第 33 条 · 书面办理要求核对](条文补录5801.lean#L52) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L1261) · [第 35 条 · 依法履行事项核对](条文补录5501.lean#L152) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L521) · [第 37 条 · 罚款区间](条文补录003.lean#L1065) · [第 38 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L460) · [第 39 条 · 罚款区间](条文补录003.lean#L1078) · [第 40 条 · 罚款区间](条文补录003.lean#L1095) · [第 41 条 · 罚款区间](条文补录003.lean#L1108) · [第 42 条 · 罚款区间](条文补录003.lean#L1121) · [第 43 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L478) · [第 44 条 · 何时开始施行](条文补录14202.lean#L1322) |
| [山西省防震减灾条例](原文/山西省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfe752ef0587) | 53 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L216) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L336) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L1481) · [5](山西省防震减灾条例.lean#L11) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L570) · [第 7 条 · 政策表述与事项](条文补录1902.lean#L97) · [第 8 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L95) · [第 9 条 · 列明单位的具体履职事项](条文补录23601.lean#L32) · [第 10 条 · 逐项分工核对](条文补录4301.lean#L652) · [第 11 条 · 分项义务](条文补录302.lean#L926) · [第 12 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L354) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L588) · [第 14 条 · 报批后单项程序核对](条文补录4501.lean#L194) · [第 15 条 · 办理管理主体](条文补录2201.lean#L1260) · [第 16 条 · 协同原则与两端核对](条文补录7701.lean#L86) · [第 17 条 · 普遍禁止](条文补录702.lean#L235) · [第 18 条 · 两项禁止](条文补录602.lean#L638) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1430) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L837) · [第 21 条 · 明列事项的承办核对](条文补录10601.lean#L386) · [22](山西省防震减灾条例.lean#L26) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L606) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L624) · [第 25 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L372) · [第 26 条 · 前件和对应事项之同时办理](条文补录19501.lean#L728) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L506) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L642) · [第 29 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L390) · [第 30 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L408) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L896) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L660) · [第 33 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L426) · [第 34 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L444) · [第 35 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L462) · [第 36 条 · 政府或议事机关在地方层级中的位置](条文补录34301.lean#L112) · [第 37 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L480) · [第 38 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L525) · [第 39 条 · 义务履行逐份记录核对](条文补录9101.lean#L678) · [第 40 条 · 普遍禁止](条文补录702.lean#L248) · [第 41 条 · 前件和对应事项之事后办理](条文补录19501.lean#L746) · [第 42 条 · 报批后单项程序核对](条文补录4501.lean#L207) · [第 43 条 · 明列经办方与办理记录](条文补录12401.lean#L132) · [第 44 条 · 任一情形](条文补录003.lean#L1134) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L759) · [第 46 条 · 罚款区间](条文补录003.lean#L1154) · [第 47 条 · 罚款区间](数值规则.lean#L1580) · [第 48 条 · 任一情形](条文补录003.lean#L1167) · [第 49 条 · 任一情形](条文补录003.lean#L1182) · [第 50 条 · 刑事责任分支](条文补录1002.lean#L507) · [第 51 条 · 按引导语核对前两项的归属](条文补录16301.lean#L776) · [第 52 条 · 刑事责任分支](条文补录1002.lean#L520) · [第 53 条 · 何时开始施行](条文补录14202.lean#L1336) |
| [山西省非物质文化遗产条例](原文/山西省非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e8130a8811771) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1811) · [第 2 条 · 地域和事项](条文补录302.lean#L945) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1289) · [第 4 条 · 义务](行为规范007.lean#L957) · [第 5 条 · 乡镇和街道职责](条文补录702.lean#L261) · [第 6 条 · 政策表述与事项](条文补录1902.lean#L111) · [第 7 条 · 义务](行为规范007.lean#L961) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L852) · [第 9 条 · 主体许可行为](条文补录901.lean#L1247) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L1132) · [第 11 条 · 义务](行为规范007.lean#L965) · [第 12 条 · 义务](行为规范007.lean#L969) · [第 13 条 · 条件许可行为](条文补录901.lean#L1260) · [第 14 条 · 义务](行为规范007.lean#L973) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L867) · [16](山西省非物质文化遗产条例.lean#L11) · [第 17 条 · 义务](行为规范007.lean#L977) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L532) · [第 19 条 · 义务](行为规范007.lean#L981) · [20](山西省非物质文化遗产条例.lean#L33) · [第 21 条 · 义务](行为规范007.lean#L985) · [第 22 条 · 义务](行为规范007.lean#L989) · [第 23 条 · 义务](行为规范007.lean#L993) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L780) · [第 25 条 · 政策表述与事项](条文补录1902.lean#L125) · [第 26 条 · 政策表述与事项](条文补录1902.lean#L139) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1734) · [第 28 条 · 义务](行为规范007.lean#L997) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L740) · [第 30 条 · 义务](行为规范007.lean#L1001) · [第 31 条 · 义务](行为规范007.lean#L1005) · [第 32 条 · 义务](行为规范007.lean#L1009) · [第 33 条 · 政策表述与事项](条文补录1902.lean#L153) · [第 34 条 · 政策表述与事项](条文补录1902.lean#L167) · [第 35 条 · 刑事责任分支](条文补录1002.lean#L533) · [第 36 条 · 何时开始施行](条文补录003.lean#L1198) |
| [山西省预算审查监督条例](原文/山西省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L623) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 原则适用核对](条文补录3801.lean#L278) · [第 4 条 · 义务](行为规范007.lean#L1016) · [第 5 条 · 义务](行为规范007.lean#L1020) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L874) · [第 7 条 · 当时履责分支核对](条文补录3701.lean#L866) · [第 8 条 · 条件下的两项义务](条文补录602.lean#L651) · [第 9 条 · 可选组织及规划](条文补录3101.lean#L866) · [第 10 条 · 义务](行为规范007.lean#L1024) · [第 11 条 · 义务](行为规范007.lean#L1028) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L909) · [第 13 条 · 义务](行为规范007.lean#L1032) · [14](山西省预算审查监督条例.lean#L11) · [第 15 条 · 条件许可行为](条文补录901.lean#L1273) · [第 16 条 · 期限余量](数值规则.lean#L1593) · [第 17 条 · 按项核对审议与决定事项](条文补录9301.lean#L607) · [第 18 条 · 义务](行为规范007.lean#L1036) · [第 19 条 · 报告报送要求](条文补录2401.lean#L427) · [第 20 条 · 阶段义务](条文补录501.lean#L1029) · [第 21 条 · 层级履行核对](条文补录4701.lean#L478) · [第 22 条 · 列举前两项归类核对](条文补录6101.lean#L266) · [第 23 条 · 县级以上职责](条文补录702.lean#L274) · [第 24 条 · 及时办理](条文补录1201.lean#L1274) · [第 25 条 · 逐项履行核对](条文补录4301.lean#L668) · [第 26 条 · 义务](行为规范007.lean#L1040) · [第 27 条 · 许可条件与方式](条文补录2101.lean#L922) · [第 28 条 · 制度建立和完善分项核对](条文补录7201.lean#L431) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L880) · [第 30 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L164) · [第 31 条 · 明确事项核对](条文补录3001.lean#L259) · [第 32 条 · 义务](行为规范007.lean#L1044) · [第 33 条 · 所引规范类别与依据范围](条文补录31701.lean#L99) · [第 34 条 · 制定编制主体](条文补录2201.lean#L1273) · [第 35 条 · 义务](行为规范007.lean#L1048) · [36](山西省预算审查监督条例.lean#L31) · [第 37 条 · 分项义务](条文补录302.lean#L969) · [第 38 条 · 县级以上职责](条文补录702.lean#L287) · [第 39 条 · 义务](行为规范007.lean#L1052) · [第 40 条 · 义务](行为规范007.lean#L1056) · [第 41 条 · 制定编制主体](条文补录2201.lean#L1286) · [第 42 条 · 阶段义务](条文补录501.lean#L1042) · [第 43 条 · 可选申请及提议](条文补录3101.lean#L894) · [第 44 条 · 义务](行为规范007.lean#L1060) · [第 45 条 · 分项义务](条文补录302.lean#L991) · [第 46 条 · 义务](行为规范007.lean#L1064) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L912) · [第 48 条 · 义务](行为规范007.lean#L1068) · [第 49 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L266) · [第 50 条 · 何时开始施行](条文补录14202.lean#L1350) |
| [山西省预防和制止餐饮浪费规定](原文/山西省预防和制止餐饮浪费规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b3dca033ee1) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1826) · [第 2 条 · 地域和事项](条文补录302.lean#L1011) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L793) · [第 4 条 · 并列原则核对](条文补录1401.lean#L1066) · [第 5 条 · 义务](行为规范007.lean#L1075) · [第 6 条 · 层级职责核对](条文补录4701.lean#L493) · [7](山西省预防和制止餐饮浪费规定.lean#L11) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L1286) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L753) · [第 10 条 · 禁止行为逐份记录核对](条文补录9101.lean#L696) · [第 11 条 · 鼓励事项](条文补录1501.lean#L1748) · [12](山西省预防和制止餐饮浪费规定.lean#L27) · [第 13 条 · 政策表述与事项](条文补录1902.lean#L181) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L505) · [第 15 条 · 条件义务](条文补录402.lean#L977) · [第 16 条 · 鼓励事项](条文补录1501.lean#L1762) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L520) · [第 18 条 · 义务](行为规范007.lean#L1079) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L1776) · [第 20 条 · 期间履责分支核对](条文补录3701.lean#L880) · [第 21 条 · 县级以上职责](条文补录702.lean#L300) · [第 22 条 · 处分对象与直接责任核对](条文补录8701.lean#L139) · [第 23 条 · 机关承办候选逐项核对](条文补录6601.lean#L170) · [第 24 条 · 机关承办候选逐项核对](条文补录6601.lean#L186) · [第 25 条 · 罚款区间](数值规则.lean#L1607) · [第 26 条 · 何时开始施行](条文补录003.lean#L1211) |
| [山西省预防未成年人犯罪条例](原文/山西省预防未成年人犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0) | 53 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L101) · [第 2 条 · 地域和事项](条文补录302.lean#L1027) · [第 3 条 · 同一事项的多项并列要求](条文补录31901.lean#L38) · [第 4 条 · 方针原则的适用记录](条文补录21101.lean#L278) · [第 5 条 · 分项义务](条文补录302.lean#L1043) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L1307) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L810) · [第 8 条 · 政策表述与事项](条文补录1902.lean#L195) · [第 9 条 · 完整引文语境下的履行义务](条文补录17801.lean#L155) · [第 10 条 · 对字限定与同案行为核对](条文补录14201.lean#L131) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L932) · [第 12 条 · 义务](行为规范008.lean#L12) · [第 13 条 · 逐年办理](条文补录1201.lean#L1287) · [第 14 条 · 义务](行为规范008.lean#L16) · [第 15 条 · 结合特定情况办理](条文补录1801.lean#L545) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L1115) · [第 17 条 · 条件义务](条文补录402.lean#L990) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L1443) · [第 19 条 · 首项核对办理要求](条文补录17501.lean#L306) · [第 20 条 · 加强工作](条文补录1701.lean#L558) · [第 21 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 22 条 · 单独分句中的禁止行为](条文补录16401.lean#L659) · [第 23 条 · 条件许可行为](条文补录901.lean#L1286) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L1325) · [第 25 条 · 义务](行为规范008.lean#L20) · [第 26 条 · 义务](行为规范008.lean#L24) · [第 27 条 · 条件义务](条文补录402.lean#L1003) · [第 28 条 · 分句条件义务](条文补录602.lean#L664) · [29](山西省预防未成年人犯罪条例.lean#L11) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L1299) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L1343) · [第 32 条 · 义务](行为规范008.lean#L28) · [第 33 条 · 义务](行为规范008.lean#L32) · [第 34 条 · 义务](行为规范008.lean#L36) · [第 35 条 · 县级以上职责](条文补录702.lean#L313) · [第 36 条 · 完整引文语境下的履行义务](条文补录17801.lean#L173) · [第 37 条 · 单独分句中的履行义务](条文补录16401.lean#L677) · [第 38 条 · 年满周岁](条文补录101.lean#L1959) · [第 39 条 · 并列行为核对](条文补录2301.lean#L782) · [第 40 条 · 分句条件义务](条文补录602.lean#L677) · [第 41 条 · 同案两步履行核对](条文补录6001.lean#L535) · [第 42 条 · 义务](行为规范008.lean#L40) · [第 43 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 44 条 · 义务](行为规范008.lean#L44) · [45](山西省预防未成年人犯罪条例.lean#L27) · [第 46 条 · 分句条件义务](条文补录602.lean#L690) · [第 47 条 · 政策表述与事项](条文补录1902.lean#L209) · [第 48 条 · 义务](行为规范008.lean#L48) · [第 49 条 · 乡镇和街道职责](条文补录702.lean#L326) · [第 50 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 51 条 · 履职行为处分核对](条文补录3401.lean#L390) · [第 52 条 · 刑事责任分支](条文补录1002.lean#L546) · [第 53 条 · 何时开始施行](条文补录003.lean#L1224) |
| [山西省预防职务犯罪工作条例](原文/山西省预防职务犯罪工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1841) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L357) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L116) · [第 4 条 · 明示工作方针与协调关系](条文补录25101.lean#L29) · [第 5 条 · 直接负责事项](条文补录801.lean#L1496) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L544) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L446) · [第 8 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L69) · [9](山西省预防职务犯罪工作条例.lean#L11) · [第 10 条 · 预防职务犯罪的重点对象](条文补录40206.lean#L7) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L811) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L684) · [第 13 条 · 逐项分工核对](条文补录4301.lean#L700) · [第 14 条 · 逐项分工核对](条文补录4301.lean#L716) · [第 15 条 · 逐项分工核对](条文补录4301.lean#L732) · [16](山西省预防职务犯罪工作条例.lean#L32) · [第 17 条 · 义务](行为规范008.lean#L55) · [第 18 条 · 阶段义务](条文补录501.lean#L1055) · [第 19 条 · 结合特定情况办理](条文补录1801.lean#L558) · [第 20 条 · 义务](行为规范008.lean#L59) · [第 21 条 · 义务](行为规范008.lean#L63) · [第 22 条 · 政策表述与事项](条文补录1902.lean#L223) · [第 23 条 · 义务](行为规范008.lean#L67) · [第 24 条 · 义务](行为规范008.lean#L71) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L828) · [第 26 条 · 期限余量](数值规则.lean#L1620) · [第 27 条 · 机构职责、服务范围及款项承担](条文补录38701.lean#L143) · [第 28 条 · 并列义务](条文补录402.lean#L1016) · [第 29 条 · 义务](行为规范008.lean#L75) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L296) · [第 31 条 · 列举行为择一核对](条文补录4201.lean#L585) · [第 32 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L496) · [第 33 条 · 处分条件和处分记录](条文补录19101.lean#L514) · [第 34 条 · 何时开始施行](条文补录14202.lean#L1364) |
| [山西省风景名胜区条例](原文/山西省风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa41363b07) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1856) · [第 2 条 · 地域和事项](条文补录302.lean#L1065) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L536) · [第 4 条 · 义务](行为规范008.lean#L82) · [第 5 条 · 两类引用要求核对](条文补录5201.lean#L882) · [第 6 条 · 义务](行为规范008.lean#L86) · [第 7 条 · 义务](行为规范008.lean#L90) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L522) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L935) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L1148) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L894) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L624) · [第 13 条 · 阶段义务](条文补录501.lean#L1068) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L1164) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L890) · [第 16 条 · 条件禁止](条文补录402.lean#L1029) · [17](山西省风景名胜区条例.lean#L11) · [第 18 条 · 事前履责分支核对](条文补录3701.lean#L908) · [第 19 条 · 办理程度核对](条文补录2501.lean#L676) · [第 20 条 · 并列原则核对](条文补录1401.lean#L1079) · [第 21 条 · 并列主体义务核对](条文补录14815.lean#L11) · [第 22 条 · 义务](行为规范008.lean#L94) · [第 23 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L54) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1456) · [第 25 条 · 并列义务](条文补录402.lean#L1042) · [第 26 条 · 义务](行为规范008.lean#L98) · [第 27 条 · 制定编制主体](条文补录2201.lean#L1299) · [第 28 条 · 并列两项任务](条文补录1101.lean#L936) · [第 29 条 · 经准许或通过后的事项时序](条文补录11201.lean#L84) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L311) · [第 31 条 · 明列事项的承办核对](条文补录10601.lean#L403) · [第 32 条 · 办理程度核对](条文补录2501.lean#L689) · [第 33 条 · 期限余量](数值规则.lean#L1634) · [第 34 条 · 及时办理](条文补录1201.lean#L1300) · [第 35 条 · 鼓励事项](条文补录1501.lean#L1790) · [第 36 条 · 条件义务](条文补录402.lean#L1055) · [第 37 条 · 可选办理事项与权限核对](条文补录9801.lean#L264) · [第 38 条 · 行动合法性核对](条文补录2501.lean#L702) · [第 39 条 · 义务](行为规范008.lean#L102) · [第 40 条 · 制定编制主体](条文补录2201.lean#L1312) · [第 41 条 · 办理程度核对](条文补录2501.lean#L715) · [第 42 条 · 转引依据与办理记录](条文补录13501.lean#L138) · [第 43 条 · 两项禁止](条文补录602.lean#L703) · [第 44 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 45 条 · 罚款区间](条文补录003.lean#L1237) · [第 46 条 · 罚款区间](条文补录003.lean#L1254) · [第 47 条 · 履职行为处分核对](条文补录3401.lean#L404) · [第 48 条 · 前件和对应事项之事实前提](条文补录19501.lean#L764) · [第 49 条 · 处理依据转引核对](条文补录13701.lean#L407) · [50](山西省风景名胜区条例.lean#L33) · [第 51 条 · 何时开始施行](条文补录14202.lean#L1378) |
| [山西省食品小作坊小经营店小摊点管理条例](原文/山西省食品小作坊小经营店小摊点管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1871) · [第 2 条 · 地域和事项](条文补录302.lean#L1081) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L206) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L416) · [第 5 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L192) · [第 6 条 · 乡镇和街道职责](条文补录702.lean#L339) · [第 7 条 · 直接负责事项](条文补录801.lean#L1511) · [第 8 条 · 义务](行为规范008.lean#L109) · [9](山西省食品小作坊小经营店小摊点管理条例.lean#L11) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L1469) · [第 11 条 · 日数余量](条文补录003.lean#L1267) · [第 12 条 · 数量下限](条文补录101.lean#L1972) · [第 13 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L285) · [第 14 条 · 逐年办理](条文补录1201.lean#L1313) · [15](山西省食品小作坊小经营店小摊点管理条例.lean#L27) · [第 16 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L191) · [第 17 条 · 全部条件](条文补录003.lean#L1282) · [第 18 条 · 分项义务](条文补录302.lean#L1097) · [第 19 条 · 工作日数余量](条文补录003.lean#L1299) · [第 20 条 · 分项义务](条文补录302.lean#L1117) · [第 21 条 · 分句条件义务](条文补录602.lean#L716) · [第 22 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L845) · [第 23 条 · 清单义务适用](条文补录2001.lean#L237) · [第 24 条 · 日数余量](条文补录003.lean#L1313) · [第 25 条 · 登记备案要求](条文补录2401.lean#L440) · [第 26 条 · 分项义务](条文补录302.lean#L1135) · [第 27 条 · 全部条件](条文补录003.lean#L1326) · [第 28 条 · 期限余量](数值规则.lean#L1649) · [第 29 条 · 登记备案要求](条文补录2401.lean#L453) · [第 30 条 · 分项义务](条文补录302.lean#L1154) · [第 31 条 · 多项原则分项复核](条文补录5901.lean#L431) · [第 32 条 · 制定文件](条文补录1601.lean#L1312) · [第 33 条 · 按引导语核对前两项义务](条文补录16301.lean#L827) · [第 34 条 · 逐项权限核对](条文补录4301.lean#L748) · [第 35 条 · 层级履行核对](条文补录4701.lean#L508) · [第 36 条 · 列举前两项分别核对](条文补录6101.lean#L283) · [第 37 条 · 清单义务适用](条文补录2001.lean#L251) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L1131) · [第 39 条 · 罚款区间](条文补录003.lean#L1341) · [第 40 条 · 罚款区间](条文补录003.lean#L1355) · [第 41 条 · 罚款区间](条文补录003.lean#L1369) · [第 42 条 · 罚款区间](条文补录003.lean#L1385) · [第 43 条 · 罚款区间](条文补录003.lean#L1398) · [第 44 条 · 处罚条件及认定核对](条文补录13701.lean#L425) · [第 45 条 · 刑事责任分支](条文补录1002.lean#L559) · [第 46 条 · 刑事责任分支](条文补录1002.lean#L572) · [第 47 条 · 何时开始施行](条文补录14202.lean#L1392) |
| [山西省高速公路管理条例](原文/山西省高速公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1886) · [第 2 条 · 地域和事项](条文补录302.lean#L1172) · [第 3 条 · 并列原则核对](条文补录1401.lean#L1092) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L250) · [第 5 条 · 定义的属类与限定语核对](条文补录7301.lean#L221) · [第 6 条 · 政策表述与事项](条文补录1902.lean#L237) · [第 7 条 · 两项禁止](条文补录602.lean#L729) · [第 8 条 · 义务](行为规范008.lean#L116) · [第 9 条 · 分句条件义务](条文补录602.lean#L742) · [10](山西省高速公路管理条例.lean#L11) · [第 11 条 · 及时办理](条文补录1201.lean#L1326) · [第 12 条 · 义务](行为规范008.lean#L120) · [第 13 条 · 条件义务](条文补录402.lean#L1068) · [第 14 条 · 并列两项任务](条文补录1101.lean#L949) · [第 15 条 · 加强工作](条文补录1701.lean#L571) · [16](山西省高速公路管理条例.lean#L29) · [第 17 条 · 义务](行为规范008.lean#L124) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L897) · [第 19 条 · 义务](行为规范008.lean#L128) · [第 20 条 · 义务](行为规范008.lean#L132) · [第 21 条 · 另有规定例外核对](条文补录8001.lean#L101) · [第 22 条 · 禁止行为](条文补录003.lean#L1411) · [第 23 条 · 按项核对明列禁止](条文补录9301.lean#L641) · [第 24 条 · 条件权利行使](条文补录901.lean#L1299) · [第 25 条 · 义务](行为规范008.lean#L136) · [第 26 条 · 义务](行为规范008.lean#L140) · [第 27 条 · 义务](行为规范008.lean#L144) · [第 28 条 · 主语或事项与履行记录](条文补录14806.lean#L48) · [第 29 条 · 并列义务](条文补录402.lean#L1081) · [第 30 条 · 义务](行为规范008.lean#L148) · [第 31 条 · 登记备案要求](条文补录2401.lean#L466) · [第 32 条 · 普遍禁止](条文补录702.lean#L352) · [第 33 条 · 批准或同意等前提](条文补录501.lean#L1081) · [第 34 条 · 及时办理](条文补录1201.lean#L1339) · [第 35 条 · 单独分句中的禁止行为](条文补录16401.lean#L695) · [第 36 条 · 义务](行为规范008.lean#L152) · [第 37 条 · 单独分句中的履行义务](条文补录16401.lean#L713) · [第 38 条 · 条件义务](条文补录402.lean#L1094) · [第 39 条 · 分句条件义务](条文补录602.lean#L755) · [第 40 条 · 义务](行为规范008.lean#L156) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L1325) · [第 42 条 · 义务](行为规范008.lean#L160) · [第 43 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 44 条 · 县级以上职责](条文补录702.lean#L365) · [第 45 条 · 义务](行为规范008.lean#L164) · [第 46 条 · 义务](行为规范008.lean#L168) · [第 47 条 · 及时办理](条文补录1201.lean#L1352) · [第 48 条 · 条件下的两项义务](条文补录602.lean#L768) · [第 49 条 · 前件合读与履行义务](条文补录15301.lean#L1361) · [第 50 条 · 分句条件义务](条文补录602.lean#L781) · [第 51 条 · 分句条件义务](条文补录602.lean#L794) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L1482) · [第 53 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 54 条 · 义务](行为规范008.lean#L172) · [第 55 条 · 义务](行为规范008.lean#L176) · [第 56 条 · 法律行政法规转致](条文补录1002.lean#L585) · [第 57 条 · 倍数罚款](条文补录101.lean#L1989) · [第 58 条 · 罚款区间](数值规则.lean#L1662) · [第 59 条 · 处罚条件及认定核对](条文补录13701.lean#L443) · [第 60 条 · 刑事责任分支](条文补录1002.lean#L598) · [第 61 条 · 何时开始施行](条文补录003.lean#L1429) |
| [山西省黄河流域生态保护和高质量发展条例](原文/山西省黄河流域生态保护和高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1901) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L372) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L297) · [第 4 条 · 义务](行为规范008.lean#L183) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L59) · [第 6 条 · 单类引用要求核对](条文补录5201.lean#L912) · [第 7 条 · 义务](行为规范008.lean#L187) · [第 8 条 · 义务](行为规范008.lean#L191) · [第 9 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L537) · [第 10 条 · 义务](行为规范008.lean#L195) · [第 11 条 · 义务](行为规范008.lean#L199) · [第 12 条 · 并列依据核对](条文补录2301.lean#L796) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L551) · [第 14 条 · 条件禁止](条文补录402.lean#L1107) · [第 15 条 · 编制文件](条文补录1601.lean#L1338) · [16](山西省黄河流域生态保护和高质量发展条例.lean#L11) · [第 17 条 · 义务](行为规范008.lean#L203) · [第 18 条 · 义务](行为规范008.lean#L207) · [第 19 条 · 义务](行为规范008.lean#L211) · [第 20 条 · 义务](行为规范008.lean#L215) · [第 21 条 · 义务](行为规范008.lean#L219) · [第 22 条 · 义务](行为规范008.lean#L223) · [第 23 条 · 义务](行为规范008.lean#L227) · [第 24 条 · 义务](行为规范008.lean#L231) · [第 25 条 · 义务](行为规范008.lean#L235) · [第 26 条 · 义务](行为规范008.lean#L239) · [第 27 条 · 层级履行核对](条文补录4701.lean#L523) · [第 28 条 · 义务](行为规范008.lean#L243) · [第 29 条 · 义务](行为规范008.lean#L247) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L858) · [第 31 条 · 经准许或通过后的事项时序](条文补录11201.lean#L102) · [第 32 条 · 义务](行为规范008.lean#L251) · [33](山西省黄河流域生态保护和高质量发展条例.lean#L28) · [第 34 条 · 义务](行为规范008.lean#L255) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L766) · [第 36 条 · 义务](行为规范008.lean#L259) · [第 37 条 · 义务](行为规范008.lean#L263) · [第 38 条 · 义务](行为规范008.lean#L267) · [第 39 条 · 工作措施与目标分列核对](条文补录10401.lean#L449) · [第 40 条 · 义务](行为规范008.lean#L271) · [第 41 条 · 义务](行为规范008.lean#L275) · [第 42 条 · 义务](行为规范008.lean#L279) · [第 43 条 · 并列三项任务](条文补录1101.lean#L962) · [第 44 条 · 义务](行为规范008.lean#L283) · [第 45 条 · 并列行动分别核对](条文补录6001.lean#L550) · [第 46 条 · 义务](行为规范008.lean#L287) · [第 47 条 · 县级以上职责](条文补录702.lean#L378) · [第 48 条 · 义务](行为规范008.lean#L291) · [第 49 条 · 义务](行为规范008.lean#L295) · [第 50 条 · 义务](行为规范008.lean#L299) · [第 51 条 · 义务](行为规范008.lean#L303) · [第 52 条 · 义务](行为规范008.lean#L307) · [第 53 条 · 义务](行为规范008.lean#L311) · [第 54 条 · 义务](行为规范008.lean#L315) · [第 55 条 · 并列两项任务](条文补录1101.lean#L975) · [第 56 条 · 义务](行为规范008.lean#L319) · [第 57 条 · 义务](行为规范008.lean#L323) · [第 58 条 · 义务](行为规范008.lean#L327) · [第 59 条 · 义务](行为规范008.lean#L331) · [第 60 条 · 义务](行为规范008.lean#L335) · [第 61 条 · 义务](行为规范008.lean#L339) · [第 62 条 · 义务](行为规范008.lean#L343) · [第 63 条 · 义务](行为规范008.lean#L347) · [第 64 条 · 义务](行为规范008.lean#L351) · [第 65 条 · 义务](行为规范008.lean#L355) · [第 66 条 · 义务](行为规范008.lean#L359) · [第 67 条 · 义务](行为规范008.lean#L363) · [第 68 条 · 义务](行为规范008.lean#L367) · [第 69 条 · 义务](行为规范008.lean#L371) · [第 70 条 · 义务](行为规范008.lean#L375) · [第 71 条 · 义务](行为规范008.lean#L379) · [第 72 条 · 政策表述与事项](条文补录1902.lean#L251) · [第 73 条 · 前件合读与履行义务](条文补录15301.lean#L1379) · [第 74 条 · 义务](行为规范008.lean#L383) · [第 75 条 · 法律行政法规转致](条文补录1002.lean#L611) · [第 76 条 · 刑事责任分支](条文补录1002.lean#L624) · [第 77 条 · 何时开始施行](条文补录003.lean#L1442) |
| [山西省禁毒条例](原文/山西省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301767365d700061e) | 48 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L47) · [第 2 条 · 行政区域与归属范围](条文补录31601.lean#L62) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L956) · [第 5 条 · 加强工作](条文补录1701.lean#L519) · [第 6 条 · 并列义务](条文补录402.lean#L665) · [第 7 条 · 义务](行为规范007.lean#L12) · [第 8 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 9 条 · 义务](行为规范007.lean#L16) · [第 10 条 · 义务](行为规范007.lean#L20) · [第 11 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L130) · [第 12 条 · 义务](行为规范007.lean#L24) · [第 13 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L147) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L675) · [第 15 条 · 义务](行为规范007.lean#L28) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L147) · [第 17 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L76) · [第 18 条 · 同级机关与参照层级的匹配](条文补录30401.lean#L99) · [第 19 条 · 分项核对（转停产时的购销管理转引）](条文补录46404.lean#L7) · [第 20 条 · 期限余量](数值规则.lean#L1388) · [第 21 条 · 禁止](行为规范007.lean#L32) · [第 22 条 · 明示义务主体与共同条件](条文补录27201.lean#L156) · [第 23 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L148) · [第 24 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L164) · [第 25 条 · 条件义务](条文补录402.lean#L678) · [第 26 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L113) · [第 27 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L130) · [第 28 条 · 单独分句中的禁止行为](条文补录16401.lean#L587) · [第 29 条 · 禁止](行为规范007.lean#L36) · [第 30 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L264) · [第 31 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L168) · [第 32 条 · 义务](行为规范007.lean#L40) · [第 33 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L181) · [第 34 条 · 分句条件义务](条文补录602.lean#L313) · [第 35 条 · 分句条件义务](条文补录602.lean#L326) · [第 36 条 · 分句前提与独立义务核查](条文补录19701.lean#L62) · [第 37 条 · 加强工作](条文补录1701.lean#L532) · [第 38 条 · 义务](行为规范007.lean#L44) · [第 39 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L89) · [第 40 条 · 义务](行为规范007.lean#L48) · [第 41 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L289) · [第 42 条 · 义务](行为规范007.lean#L52) · [第 43 条 · 并列两项任务](条文补录1101.lean#L845) · [第 44 条 · 义务](行为规范007.lean#L56) · [第 45 条 · 法律行政法规转致](条文补录1002.lean#L143) · [第 46 条 · 罚款区间](条文补录003.lean#L436) · [第 47 条 · 刑事责任分支](条文补录1002.lean#L156) · [第 48 条 · 何时开始施行](条文补录003.lean#L451) |
| [山西省人民代表大会常务委员会关于加强吕梁山区生态保护和修复促进高质量发展的决定](原文/山西省人民代表大会常务委员会关于加强吕梁山区生态保护和修复促进高质量发展的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8f2c0a0300) | 待核 | [原文第 115 行](原文/山西省人民代表大会常务委员会关于加强吕梁山区生态保护和修复促进高质量发展的决定.md?plain=1#L115) · [节选 · 行为要求](条文节选.lean#L8) |
| [山西省人民代表大会常务委员会关于因地制宜发展新质生产力的决定](原文/山西省人民代表大会常务委员会关于因地制宜发展新质生产力的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a141fd66e3e93) | 待核 | [原文第 56 行](原文/山西省人民代表大会常务委员会关于因地制宜发展新质生产力的决定.md?plain=1#L56) · [节选 · 自公布之日起算](条文节选.lean#L33) |
| [山西省人民代表大会常务委员会关于在全省省级以上开发区推广山西转型综合改革示范区授权经验的决定](原文/山西省人民代表大会常务委员会关于在全省省级以上开发区推广山西转型综合改革示范区授权经验的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168277c123001d0) | 待核 | [原文第 49 行](原文/山西省人民代表大会常务委员会关于在全省省级以上开发区推广山西转型综合改革示范区授权经验的决定.md?plain=1#L49) · [节选 · 行为要求](条文节选.lean#L53) |
| [山西省人民代表大会常务委员会关于山西转型综合改革示范区行政管理事项的决定](原文/山西省人民代表大会常务委员会关于山西转型综合改革示范区行政管理事项的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163d43f03356d6b) | 待核 | [原文第 28 行](原文/山西省人民代表大会常务委员会关于山西转型综合改革示范区行政管理事项的决定.md?plain=1#L28) · [节选 · 管辖范围确定事项](条文节选.lean#L78) |
| [山西省人民代表大会常务委员会关于禁止野外用火的决定](原文/山西省人民代表大会常务委员会关于禁止野外用火的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a8ab9cc02de) | 待核 | [原文第 47 行](原文/山西省人民代表大会常务委员会关于禁止野外用火的决定.md?plain=1#L47) · [节选 · 行为要求](条文节选.lean#L98) |
| [山西省人民代表大会常务委员会关于资源税具体适用税率等有关事项的决定](原文/山西省人民代表大会常务委员会关于资源税具体适用税率等有关事项的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818faab35d018fc1fbc1c455f0) | 待核 | [原文第 26 行](原文/山西省人民代表大会常务委员会关于资源税具体适用税率等有关事项的决定.md?plain=1#L26) · [节选 · 从量计征的税目](条文节选.lean#L123) |
| [山西省农业生产托管服务条例](原文/山西省农业生产托管服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8dc65a1a1791) | 待核 | [原文第 150 行](原文/山西省农业生产托管服务条例.md?plain=1#L150) · [节选 · 行为要求](条文节选.lean#L149) |
| [山西省减少污染物排放条例](原文/山西省减少污染物排放条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe9ad1a3c5b) | 待核 | [原文第 224 行](原文/山西省减少污染物排放条例.md?plain=1#L224) · [节选 · 行为要求](条文节选.lean#L174) |
| [山西省固体废物污染环境防治条例](原文/山西省固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799def980179ad26f28814aa) | 待核 | [原文第 42 行](原文/山西省固体废物污染环境防治条例.md?plain=1#L42) · [节选 · 适用范围](条文节选.lean#L199) |
| [山西省循环经济促进条例](原文/山西省循环经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f631443681) | 待核 | [原文第 177 行](原文/山西省循环经济促进条例.md?plain=1#L177) · [节选 · 行为要求](条文节选.lean#L219) |
| [山西老陈醋保护条例](原文/山西老陈醋保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8dc2dc41174d) | 待核 | [原文第 42 行](原文/山西老陈醋保护条例.md?plain=1#L42) · [节选 · 行为要求](条文节选.lean#L244) |
