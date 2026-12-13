# 临汾市地方性法规

[返回山西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 23 件**　共归档 23 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 907 / 907 个可计条号，其中 884 条涉及具体规则，另有 23 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [临汾市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9)

索引公布日 2024-06-13，施行日 2024-06-13。

> 第一条　为了保障和规范市人民代表大会依法行使职权，根据宪法、地方各级人民代表大会和地方各级人民政府组织法等法律规定，结合本市实践，制定本规则。

[第 1 条 · 制定目的和依据 · 查看 Lean 形式化](临汾市人民代表大会议事规则.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定目的和依据。保障及规范市人大依法行使职权，依据包括宪法和地方组织法，并结合本市实践。 -/
inductive Basis where
  | constitution | localOrganizationLaw | otherLaw | localPractice
  deriving DecidableEq

def statedSource (basis : Basis) : Bool :=
  basis == .constitution || basis == .localOrganizationLaw || basis == .localPractice

theorem statedBasisIncludesNamedLaws :
    statedSource .constitution = true ∧ statedSource .localOrganizationLaw = true := by
  decide

example : statedSource .localPractice = true := by decide
example : statedSource .otherLaw = false := by decide
```

</details>

> 第十六条　市人民代表大会主席团成员在代表中产生。
> 除每届代表大会第一次会议外，市人民政府组成人员、市监察委员会、市中级人民法院和市人民检察院负责人一般不担任主席团成员职务。

[第 16 条 · 主席团人选 · 查看 Lean 形式化](临汾市人民代表大会议事规则.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团人选。成员从代表中产生。每届第一次会议以外，列举职务人员一般不担任。 -/
inductive PresidiumStatus where
  | notRepresentative | ordinarilyExcluded | withinOrdinaryPool
  deriving DecidableEq

def presidiumStatus (representative firstMeeting listedOffice : Bool) : PresidiumStatus :=
  if !representative then .notRepresentative
  else if !firstMeeting && listedOffice then .ordinarilyExcluded
  else .withinOrdinaryPool

theorem firstMeetingLiftsOrdinaryRoleRestriction :
    presidiumStatus true true true = .withinOrdinaryPool := by decide

example : presidiumStatus true false true = .ordinarilyExcluded := by decide
example : presidiumStatus false true false = .notRepresentative := by decide
```

</details>

> 第四十条　国民经济和社会发展计划、市级预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请市人民代表大会常务委员会审查和批准。

[第 40 条 · 已获市人民代表大会批准的计划、预算在执行中的部分调整 · 查看 Lean 形式化](临汾市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已获市人民代表大会批准的计划、预算在执行中的部分调整。执行中必须作部分调整时，市人民政府应将方案提请市人民代表大会常务委员会审查和批准。 -/
def requiresAdjustmentSubmission (approved executing necessaryPartialChange : Bool) : Prop :=
  approved = true ∧ executing = true ∧ necessaryPartialChange = true

theorem requiresAdjustmentSubmission_iff (approved executing necessaryPartialChange : Bool) :
    requiresAdjustmentSubmission approved executing necessaryPartialChange ↔
      approved = true ∧ executing = true ∧ necessaryPartialChange = true :=
  Iff.rfl

example : requiresAdjustmentSubmission true true true := by
  unfold requiresAdjustmentSubmission
  decide

example : ¬ requiresAdjustmentSubmission true false true := by
  unfold requiresAdjustmentSubmission
  decide
```

</details>

> 第四十六条　市人民代表大会补选市人民代表大会常务委员会组成人员，市人民政府市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长，省人民代表大会代表时，候选人数可以多于应选人数，也可以同应选人数相等。

[第 46 条 · 第四十六条所列职务或代表的补选候选人数 · 查看 Lean 形式化](临汾市人民代表大会议事规则.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十六条所列职务或代表的补选候选人数。补选候选人数可以等于或多于应选人数。 -/
def permittedCandidateCount (candidates seats : Nat) : Prop :=
  candidates = seats ∨ seats < candidates

theorem permittedCandidateCount_iff (candidates seats : Nat) :
    permittedCandidateCount candidates seats ↔ seats ≤ candidates := by
  constructor
  · intro h
    rcases h with h | h
    · exact Nat.le_of_eq h.symm
    · exact Nat.le_of_lt h
  · intro h
    rcases Nat.lt_or_eq_of_le h with h | h
    · exact Or.inr h
    · exact Or.inl h.symm

example : permittedCandidateCount 2 2 := by
  unfold permittedCandidateCount
  decide

example : permittedCandidateCount 3 2 := by
  unfold permittedCandidateCount
  decide

example : ¬ permittedCandidateCount 1 2 := by
  unfold permittedCandidateCount
  decide
```

</details>

### [临汾市体育设施建设和管理办法](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8)

索引公布日 2020-12-12，施行日 2021-01-01。

> 第十九条　机关、学校、社会团体以及其他企事业单位的内部体育设施应当在不影响工作、教学、生产秩序，确保安全的前提下向社会开放。

[第 19 条 · 内部体育设施开放 · 查看 Lean 形式化](临汾市体育设施建设和管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 内部体育设施开放。工作、教学、生产秩序均不受影响且安全得到保障时，应向社会开放 -/
def openingPrerequisites (workUnaffected teachingUnaffected productionUnaffected safetyEnsured : Bool) : Bool :=
  workUnaffected && teachingUnaffected && productionUnaffected && safetyEnsured

theorem openingPrerequisitesExcludeTeachingDisruption (work production safety : Bool) :
    openingPrerequisites work false production safety = false := by
  simp [openingPrerequisites]

example : openingPrerequisites true true true true = true := by decide
example : openingPrerequisites true true true false = false := by decide
```

</details>

### [临汾市农村环境卫生综合治理促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934)

索引公布日 2026-08-08，施行日 2026-08-08。

> 第二十四条　任何单位和个人不得在非指定地点随意倾倒、抛洒或者堆放生活垃圾，不得将城镇生活垃圾、建筑垃圾、工业废弃物、医疗废弃物向指定场所以外的农村地区转移、倾倒、填埋或者跨行政区域倾倒、填埋，不得擅自关闭、拆除、迁移农村生活垃圾收集、转运、处置设施、场所或者改变其使用性质和内部结构。

[第 24 条 · 生活垃圾非指定地点 · 查看 Lean 形式化](临汾市农村环境卫生综合治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾非指定地点。仅建模首款分句所列随意倾倒、抛洒或堆放生活垃圾的禁止条件 -/
def prohibitedHouseholdDisposal (designated dumping scattering piling : Bool) : Bool :=
  !designated && (dumping || scattering || piling)

theorem scatteringAtUndesignatedSite (dumping piling : Bool) :
    prohibitedHouseholdDisposal false dumping true piling = true := by
  cases dumping <;> rfl

example : prohibitedHouseholdDisposal false false false true = true := rfl
example : prohibitedHouseholdDisposal true true false false = false := rfl
```

</details>

> 第四十六条　村民委员会、学校、卫生室等公共场所应当设有醒目的卫生健康教育宣传栏和禁止吸烟标志。

[第 46 条 · 公共场所的宣传栏和标志 · 查看 Lean 形式化](临汾市农村环境卫生综合治理促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所的宣传栏和标志。以醒目的卫生健康教育宣传栏和禁止吸烟标志为公共场所的两项要求 -/
def satisfiesPublicSiteDisplayRule (publicSite prominentEducationBoard noSmokingSign : Bool) :
    Bool :=
  !publicSite || (prominentEducationBoard && noSmokingSign)

theorem publicSiteNeedsNoSmokingSign (prominentEducationBoard : Bool) :
    satisfiesPublicSiteDisplayRule true prominentEducationBoard false = false := by
  cases prominentEducationBoard <;> rfl

example : satisfiesPublicSiteDisplayRule true true true = true := rfl
example : satisfiesPublicSiteDisplayRule true false true = false := rfl
```

</details>

### [临汾市农村自建房屋质量管理办法](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763)

索引公布日 2020-12-12，施行日 2021-01-01。

> 第四条　农村自建房屋建筑活动应当执行国家、省制定的农村自建房屋建设相关标准、规范和操作规程。

[第 4 条 · 建筑活动合规 · 查看 Lean 形式化](临汾市农村自建房屋质量管理办法.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑活动合规。农村自建房屋建筑活动应执行国家和省相关标准、规范及操作规程。 -/
def buildingActivityComplies (nationalRequirements provincialRequirements : Bool) : Bool :=
  nationalRequirements && provincialRequirements

theorem provincialComplianceAlsoRequired : buildingActivityComplies true false = false := by decide

example : buildingActivityComplies true true = true := by decide
example : buildingActivityComplies false true = false := by decide
```

</details>

> 第六条　市人民政府住房和城乡建设主管部门、规划和自然资源部门、农业农村部门、市场监管部门等在各自职责范围内依法做好农村自建房屋质量管理相关工作。

[第 6 条 · 市政府部门职责 · 查看 Lean 形式化](临汾市农村自建房屋质量管理办法.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府部门职责。列举部门等应在各自职责范围内依法开展质量管理相关工作。 -/
def departmentDuty (qualityManagement withinOwnRemit : Bool) : Bool :=
  qualityManagement && withinOwnRemit

theorem dutyRequiresOwnRemit : departmentDuty true false = false := by decide

example : departmentDuty true true = true := by decide
example : departmentDuty false true = false := by decide
```

</details>

> 第十条　建房人对自建房屋的质量负责。
> 建房人应当选用符合国家规定标准和质量要求的建筑材料和建筑构件，依法申请宅基地审批、申报开工登记、签订建房合同、组织竣工验收。

[第 10 条 · 建房人选材和建房手续 · 查看 Lean 形式化](临汾市农村自建房屋质量管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建房人选材和建房手续。材料及构件须符合标准和质量要求，同时应履行四项建房手续。 -/
def builderDutiesMet (materialsAndComponentsQualified landApprovalApplied
    commencementRegistered contractSigned acceptanceOrganized : Bool) : Bool :=
  materialsAndComponentsQualified && landApprovalApplied &&
    commencementRegistered && contractSigned && acceptanceOrganized

theorem missingCommencementRegistration (materials land contract acceptance : Bool) :
    builderDutiesMet materials land false contract acceptance = false := by
  simp [builderDutiesMet]

example : builderDutiesMet true true true true true = true := rfl
example : builderDutiesMet true true false true true = false := rfl
```

</details>

> 第十一条　农村自建房屋设计、施工、监理、材料供应单位或者个人依法承担相应的建设工程质量责任，并对所承揽的工程质量终身负责。

[第 11 条 · 工程质量责任 · 查看 Lean 形式化](临汾市农村自建房屋质量管理办法.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程质量责任。设计、施工、监理、材料供应单位或者个人依法承担相应质量责任，对所承揽工程质量终身负责。 -/
inductive WorkRole where
  | design | construction | supervision | materialSupply | other
  deriving DecidableEq

def lifelongQualityResponsibility (role : WorkRole) (contractedProject : Bool) : Bool :=
  contractedProject && !(role == .other)

theorem contractedListedWorkCarriesLifelongResponsibility :
    lifelongQualityResponsibility .design true = true ∧
    lifelongQualityResponsibility .construction true = true ∧
    lifelongQualityResponsibility .supervision true = true ∧
    lifelongQualityResponsibility .materialSupply true = true := by decide

example : lifelongQualityResponsibility .construction false = false := by decide
example : lifelongQualityResponsibility .other true = false := by decide
```

</details>

> 第十七条　承建方应当严格按照设计图纸、施工技术标准和操作规程施工，不得无图施工或者擅自变更设计图纸施工，不得使用不符合质量要求的建筑材料和建筑构件。

[第 17 条 · 承建方施工合规 · 查看 Lean 形式化](临汾市农村自建房屋质量管理办法.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承建方施工合规。施工须严格遵守图纸、技术标准及操作规程，禁止无图、擅改图纸及使用质量不合格的材料或构件。 -/
def contractorComplies (hasDrawings followsDrawings unauthorizedChange meetsTechnicalStandards
    followsProcedures qualifyingMaterials qualifyingComponents : Bool) : Bool :=
  hasDrawings && followsDrawings && !unauthorizedChange && meetsTechnicalStandards &&
    followsProcedures && qualifyingMaterials && qualifyingComponents

theorem drawingsRequiredForConstruction :
    contractorComplies false true false true true true true = false := by decide

example : contractorComplies true true false true true true true = true := by decide
example : contractorComplies true true true true true true true = false := by decide
example : contractorComplies true true false true true true false = false := by decide
```

</details>

> 第十八条　建房人应当按照农村自建房屋竣工验收管理办法组织验收，经验收合格，由建房人将验收信息报村民委员会，由村民委员会报乡（镇）人民政府备案。
> 未经验收或者验收不合格，不得投入使用。

[第 18 条 · 投入使用的验收前提与备案 · 查看 Lean 形式化](临汾市农村自建房屋质量管理办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投入使用的验收前提与备案。未验收或验收不合格不得使用。验收合格后，建房人向村委会报送验收信息，村委会向乡镇政府报备案。 -/
inductive HouseAcceptance where
  | pending
  | failed
  | passed

def passesUseAcceptancePrerequisite : HouseAcceptance → Bool
  | .passed => true
  | .pending | .failed => false

def acceptanceReportingComplete (status : HouseAcceptance)
    (ownerReportedToVillage villageFiledWithTownship : Bool) : Bool :=
  match status with
  | .passed => ownerReportedToVillage && villageFiledWithTownship
  | .pending | .failed => false

theorem failsUsePrerequisite (status : HouseAcceptance)
    (notPassed : status ≠ .passed) : passesUseAcceptancePrerequisite status = false := by
  cases status <;> simp_all [passesUseAcceptancePrerequisite]

example : passesUseAcceptancePrerequisite .passed = true := rfl
example : passesUseAcceptancePrerequisite .pending = false := rfl
example : acceptanceReportingComplete .passed true true = true := rfl
example : acceptanceReportingComplete .passed true false = false := rfl
```

</details>

### [临汾市国家湿地公园保护条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337)

索引公布日 2021-12-02，施行日 2022-03-01。

> 第十二条　除国家另有规定外，国家湿地公园内禁止下列行为：
> （一）开（围）垦、填埋或者排干湿地；
> （二）截断湿地水源；
> （三）挖塘、采沙、采石、探矿、采矿、烧荒；
> （四）砍伐、移出、损毁树木，损坏绿地；
> （五）倾倒有毒有害物质、废弃物和垃圾；
> （六）从事房地产、度假村、高尔夫球场、风力发电、光伏发电等任何不符合主体功能定位的建设项目和开发活动；
> （七）破坏野生动物栖息地和迁徙通道、鱼类洄游通道，滥采滥捕野生动植物；
> （八）引进和放生外来物种；
> （九）擅自放牧、养殖、捕捞、取土、取水、排污、放生；
> （十）擅自移动或者破坏国家湿地公园的界碑、界桩、标志等；
> （十一）其他破坏湿地及其生态功能的活动。

[第 12 条 · 第一、二项 · 查看 Lean 形式化](临汾市国家湿地公园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二项。除国家另有规定外，禁止在国家湿地公园内开垦、围垦、填埋或排干湿地，以及截断湿地水源 -/
inductive WetlandActivity where
  | reclaim | enclose | fill | drain | cutWaterSource | other
  deriving DecidableEq

def prohibitedUnderFirstTwoItems
    (inPark nationalRuleOtherwise : Bool) (activity : WetlandActivity) : Bool :=
  inPark && !nationalRuleOtherwise && decide (activity ≠ .other)

theorem listedWetlandActivityBanned (activity : WetlandActivity)
    (listed : activity ≠ .other) :
    prohibitedUnderFirstTwoItems true false activity = true := by
  simp [prohibitedUnderFirstTwoItems, listed]

example : prohibitedUnderFirstTwoItems true false .drain = true := by decide
example : prohibitedUnderFirstTwoItems true true .cutWaterSource = false := by decide
example : prohibitedUnderFirstTwoItems false false .fill = false := by decide
```

</details>

### [临汾市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b)

按索引 2024-04-15 公布版本，2024-04-15 施行。

> 第五十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案及其起草、修改的说明在临汾人大网等主要媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。

[第 53 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](临汾市地方立法条例.lean#L13)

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

> 第七十五条　法规解释的生效时间由法规解释规定。

[第 75 条 · 法规解释生效时间 · 查看 Lean 形式化](临汾市地方立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规解释生效时间。法规解释自身规定其生效时间。输入为解释规定日期。 -/
def legislativeInterpretationEffective (specifiedDate currentDate : Nat) : Bool :=
  decide (specifiedDate ≤ currentDate)
theorem interpretationEffectiveDayBoundary (dayBefore : Nat) :
    legislativeInterpretationEffective (dayBefore + 1) (dayBefore + 1) = true ∧
    legislativeInterpretationEffective (dayBefore + 1) dayBefore = false := by
  simp [legislativeInterpretationEffective]
example : legislativeInterpretationEffective 31 31 = true := by decide
example : legislativeInterpretationEffective 31 30 = false := by decide
```

</details>

### [临汾市城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d)

索引公布日 2026-04-20，施行日 2026-06-01。

> 第十六条　养犬人应当承担犬只狂犬病免疫接种和管理服务费用，费用标准由农业农村部门、公安机关会同发展改革、财政部门核定，并向社会公布。

[第 16 条 · 费用与核定 · 查看 Lean 形式化](临汾市城市养犬管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用与核定。养犬人承担免疫接种和管理服务费；农业农村、公安会同发展改革和财政核定费用标准并向社会公布。 -/
def dogServiceChargeArrangement (keeperPaysImmunizationCharge keeperPaysManagementFee agricultureAndPoliceSetStandard developmentAndFinanceConsulted standardMadePublic : Bool) : Bool :=
  keeperPaysImmunizationCharge && keeperPaysManagementFee && agricultureAndPoliceSetStandard && developmentAndFinanceConsulted && standardMadePublic

theorem dogServiceChargeArrangementIff (keeperPaysImmunizationCharge keeperPaysManagementFee agricultureAndPoliceSetStandard developmentAndFinanceConsulted standardMadePublic : Bool) :
    dogServiceChargeArrangement keeperPaysImmunizationCharge keeperPaysManagementFee agricultureAndPoliceSetStandard developmentAndFinanceConsulted standardMadePublic = true ↔ keeperPaysImmunizationCharge = true ∧ keeperPaysManagementFee = true ∧ agricultureAndPoliceSetStandard = true ∧ developmentAndFinanceConsulted = true ∧ standardMadePublic = true := by
  simp [dogServiceChargeArrangement, Bool.and_eq_true, and_assoc]

example : dogServiceChargeArrangement true true true true true = true := by decide
example : dogServiceChargeArrangement false true true true true = false := by decide
example : dogServiceChargeArrangement true false true true true = false := by decide
example : dogServiceChargeArrangement true true false true true = false := by decide
example : dogServiceChargeArrangement true true true false true = false := by decide
example : dogServiceChargeArrangement true true true true false = false := by decide
```

</details>

> 第二十一条　养犬人不得携带犬只进入党政机关、事业单位办公场所，教育机构办学场所，医疗机构诊疗场所（动物诊疗机构除外），文化体育场所以及设置明显犬只禁入标识的其他公共场所。

[第 21 条 · 公共场所禁入 · 查看 Lean 形式化](临汾市城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所禁入。对列举场所及有明显犬只禁入标识的其他公共场所建模，动物诊疗机构适用列举项的例外 -/
inductive Venue where
  | governmentOffice | school | humanClinic | animalClinic | culturalOrSports
  | otherPublic (visiblyMarked : Bool)

def dogEntryBarred : Venue → Bool
  | .governmentOffice | .school | .humanClinic | .culturalOrSports => true
  | .animalClinic => false
  | .otherPublic visiblyMarked => visiblyMarked

theorem animalClinicException : dogEntryBarred .animalClinic = false := rfl

example : dogEntryBarred .humanClinic = true := rfl
example : dogEntryBarred (.otherPublic false) = false := rfl
example : dogEntryBarred (.otherPublic true) = true := rfl
```

</details>

> 第二十二条　除开设专门的犬只服务区域外，不得携带犬只进入商场、超市等公共场所。
> 携带犬只乘坐出租车、网约车，应当事先征得驾驶员的同意。

[第 22 条 · 商场超市及出租车网约车 · 查看 Lean 形式化](临汾市城市养犬管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商场超市及出租车网约车。在所列场景中分别检查专门犬只服务区域及驾驶员事先同意 -/
inductive DogAccess where
  | shoppingVenue (hasDedicatedDogArea : Bool)
  | taxiOrRideHail (driverPreviouslyAgreed : Bool)

def satisfiesAccessCondition : DogAccess → Bool
  | .shoppingVenue hasDedicatedDogArea => hasDedicatedDogArea
  | .taxiOrRideHail driverPreviouslyAgreed => driverPreviouslyAgreed

theorem rideRequiresPriorConsent (priorConsent : Bool)
    (h : satisfiesAccessCondition (.taxiOrRideHail priorConsent) = true) :
    priorConsent = true := h

example : satisfiesAccessCondition (.shoppingVenue true) = true := rfl
example : satisfiesAccessCondition (.shoppingVenue false) = false := rfl
example : satisfiesAccessCondition (.taxiOrRideHail false) = false := rfl
```

</details>

> 第二十四条　任何人发现犬只感染或者疑似感染狂犬病的，应当向农业农村部门报告，由农业农村部门会同城市管理部门、公安机关按照有关规定迅速处置。

[第 24 条 · 报告与行政处置 · 查看 Lean 形式化](临汾市城市养犬管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告与行政处置。发现犬只感染或疑似感染时任何人向农业农村部门报告，由其会同城管、公安依规定迅速处置。 -/
def suspectedDogRabiesReportArrangement (reportToAgricultureAuthority agricultureCoordinates urbanManagementParticipates policeParticipates timelyLawfulResponse : Bool) : Bool :=
  reportToAgricultureAuthority && agricultureCoordinates && urbanManagementParticipates && policeParticipates && timelyLawfulResponse

theorem suspectedDogRabiesReportArrangementIff (reportToAgricultureAuthority agricultureCoordinates urbanManagementParticipates policeParticipates timelyLawfulResponse : Bool) :
    suspectedDogRabiesReportArrangement reportToAgricultureAuthority agricultureCoordinates urbanManagementParticipates policeParticipates timelyLawfulResponse = true ↔ reportToAgricultureAuthority = true ∧ agricultureCoordinates = true ∧ urbanManagementParticipates = true ∧ policeParticipates = true ∧ timelyLawfulResponse = true := by
  simp [suspectedDogRabiesReportArrangement, Bool.and_eq_true, and_assoc]

example : suspectedDogRabiesReportArrangement true true true true true = true := by decide
example : suspectedDogRabiesReportArrangement false true true true true = false := by decide
example : suspectedDogRabiesReportArrangement true false true true true = false := by decide
example : suspectedDogRabiesReportArrangement true true false true true = false := by decide
example : suspectedDogRabiesReportArrangement true true true false true = false := by decide
example : suspectedDogRabiesReportArrangement true true true true false = false := by decide
```

</details>

> 第二十五条　犬只死亡的，养犬人应当按照动物防疫相关规定，将犬只尸体送至无害化处理场所处理。

[第 25 条 · 送交义务 · 查看 Lean 形式化](临汾市城市养犬管理条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 送交义务。犬只死亡时由养犬人按动物防疫规定送往无害化处理场所。 -/
def deceasedDogTransferCompliance (dogDied deliveredToDesignatedFacility followsAnimalHealthRules : Bool) : Bool :=
  !dogDied || (deliveredToDesignatedFacility && followsAnimalHealthRules)

theorem deceasedDogCustodianDuty (deliveredToDesignatedFacility followsAnimalHealthRules : Bool) :
    deceasedDogTransferCompliance true deliveredToDesignatedFacility followsAnimalHealthRules = true ↔
    deliveredToDesignatedFacility = true ∧ followsAnimalHealthRules = true := by
  simp [deceasedDogTransferCompliance, Bool.and_eq_true]

example : deceasedDogTransferCompliance true true true = true := by decide
example : deceasedDogTransferCompliance true false true = false := by decide
```

</details>

### [临汾市城市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf)

索引公布日 2026-08-08，施行日 2026-08-08。

> 第二条　本市市区城市规划区内建筑垃圾的产生、贮存、运输、利用、消纳、处置及其监督管理活动，适用本条例。

[第 2 条 · 空间与活动范围 · 查看 Lean 形式化](临汾市城市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 空间与活动范围。建筑垃圾活动须发生在本市市区城市规划区内，并属于条文列举的活动 -/
inductive WasteActivity where
  | generation | storage | transport | reuse | absorption | disposal | supervision | other

def applies (inPlanningArea : Bool) (activity : WasteActivity) : Bool :=
  match activity with
  | .other => false
  | _ => inPlanningArea

theorem outsidePlanningArea (activity : WasteActivity) :
    applies false activity = false := by
  cases activity <;> rfl

example : applies true .reuse = true := rfl
example : applies true .other = false := rfl
example : applies false .reuse = false := rfl
```

</details>

> 第十二条　装修垃圾实行管理责任人制度。管理责任人按照下列规定确定：
> （一）机关、团体、学校等单位实施装修的，本单位为装修垃圾管理责任人；
> （二）住宅小区实行物业管理的，物业服务单位为装修垃圾管理责任人；实行自我管理的，业主委员会为装修垃圾管理责任人；无物业管理且未成立业主委员会的，由乡镇人民政府或者街道办事处确定装修垃圾管理责任人；
> （三）经营场所、公共场所、居民自建房以及其他场所，经营单位、管理单位或者产权人为装修垃圾管理责任人。

[第 12 条 · 住宅小区的装修垃圾管理责任 · 查看 Lean 形式化](临汾市城市建筑垃圾管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区的装修垃圾管理责任。按物业管理、自我管理有业委会、无物业管理且无业委会三种情形确定责任 -/
inductive ResidentialManagement where
  | propertyService | selfManagedWithCommittee | noServiceOrCommittee

inductive ResponsibilityAssignment where
  | propertyServiceProvider | ownersCommittee | designatedByTownshipOrSubdistrict
  deriving DecidableEq

def residentialAssignment : ResidentialManagement → ResponsibilityAssignment
  | .propertyService => .propertyServiceProvider
  | .selfManagedWithCommittee => .ownersCommittee
  | .noServiceOrCommittee => .designatedByTownshipOrSubdistrict

theorem designationWithoutCommittee :
    residentialAssignment .noServiceOrCommittee = .designatedByTownshipOrSubdistrict := rfl

example : residentialAssignment .selfManagedWithCommittee = .ownersCommittee := rfl
example : residentialAssignment .propertyService ≠ .ownersCommittee := by decide
```

</details>

### [临汾市城市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9)

索引公布日 2026-04-20，施行日 2026-07-01。

> 第八条　城市生活垃圾按照可回收物、厨余垃圾、有害垃圾和其他垃圾进行分类。

[第 8 条 · 生活垃圾分类 · 查看 Lean 形式化](临汾市城市生活垃圾分类管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类。城市生活垃圾分可回收物、厨余垃圾、有害垃圾、其他垃圾四类。 -/
inductive WasteCategory where
  | recyclable | kitchenWaste | hazardousWaste | other
  deriving DecidableEq

def categoryList : List WasteCategory :=
  [.recyclable, .kitchenWaste, .hazardousWaste, .other]

theorem classificationHasFourListedCategories (category : WasteCategory) :
    category ∈ categoryList ∧ categoryList.length = 4 := by
  cases category <;> decide

example : WasteCategory.hazardousWaste ∈ categoryList := by decide
example : categoryList.length ≠ 5 := by decide
```

</details>

> 第十三条　管理责任人应当履行下列管理责任：
> （一）建立城市生活垃圾分类投放日常管理制度，并公告生活垃圾的投放时间、地点、方式以及管理责任人信息等；
> （二）开展城市生活垃圾分类知识宣传、开展实操培训，引导督促单位、家庭和个人实施生活垃圾分类；
> （三）按照分类目录、分类指引，设置城市生活垃圾分类投放点和收集容器，并进行卫生清洁和消毒，保障正常使用；
> （四）将分类投放的城市生活垃圾交由具备条件的单位分类收集、运输，并与其签订生活垃圾收集运输服务合同；
> （五）建立城市生活垃圾管理台账，记录责任范围内产生的生活垃圾种类、数量以及运输单位等信息；
> （六）对不符合分类投放标准的，应当劝告投放人按照规定重新分拣后再行投放，拒不改正的，向所在地的县（市、区）人民政府环境卫生主管部门报告；
> （七）制止将已经分类投放的城市生活垃圾进行混合的行为；
> （八）法律、法规规定的其他管理责任。

[第 13 条 · 第六项 · 查看 Lean 形式化](临汾市城市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项。投放不符合分类标准时应劝告重新分拣，拒不改正时还应向所在地主管部门报告 -/
def sortingAdviceRequired (conforms : Bool) : Bool := !conforms

def sortingReportRequired (conforms refusesCorrection : Bool) : Bool :=
  !conforms && refusesCorrection

theorem adviceAndReportOnRefusal :
    sortingAdviceRequired false = true ∧ sortingReportRequired false true = true := by
  decide

example : sortingReportRequired false false = false := by decide
example : sortingAdviceRequired true = false := by decide
```

</details>

> 第十五条　对已经分类的城市生活垃圾，按照下列规定进行分类收集、运输：
> （一）对可回收物实行预约或者定期收集，运输至可回收物分拣中心或者再生资源回收经营者；
> （二）对厨余垃圾实行每日定时定点收集，运输至处理场所；
> （三）对有害垃圾实行预约或者定期收集，运输至依法设置的暂存点；
> （四）对其他垃圾实行每日定时定点收集，运输至转运站或者处理场所；
> （五）对大件垃圾、废弃电器电子产品等特殊垃圾，设置专门的收集点或者提供预约清运服务。

[第 15 条 · 第一项 · 查看 Lean 形式化](临汾市城市生活垃圾分类管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项。已分类可回收物须采用预约或定期收集，并运往分拣中心或再生资源回收经营者 -/
def recyclableCollectionComplies
    (byAppointment periodically toSortingCenter toRecyclingOperator : Bool) : Bool :=
  (byAppointment || periodically) && (toSortingCenter || toRecyclingOperator)

theorem recyclableRoutesAccepted :
    recyclableCollectionComplies true false false true = true ∧
    recyclableCollectionComplies false true true false = true := by
  decide

example : recyclableCollectionComplies false true false false = false := by decide
example : recyclableCollectionComplies false false true false = false := by decide
```

</details>

> 第三十六条　本条例自2026年7月1日起施行。

[第 36 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [临汾市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d)

索引公布日 2026-08-08，施行日 2026-08-08。

> 第三十九条　生态环境主管部门使用经计量认证的手持移动尾气监测设施、尾气固定遥感监测设施、尾气监测移动走航车等进行监测出具的监测数据可以作为行政执法的依据。

[第 39 条 · 行政执法中的尾气监测数据 · 查看 Lean 形式化](临汾市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法中的尾气监测数据。对列举监测设施取得的数据，生态环境主管部门使用经计量认证的设施监测出具数据，可以作为行政执法依据。 -/
inductive ExhaustMonitor where
  | handheldMobile | fixedRemote | mobileSurveyVehicle

def qualifiesAsEnforcementEvidence (_ : ExhaustMonitor) (environmentAuthority certified : Bool) : Bool :=
  environmentAuthority && certified

theorem uncertifiedDataFailsArticle39 (device : ExhaustMonitor) (environmentAuthority : Bool) :
    qualifiesAsEnforcementEvidence device environmentAuthority false = false := by
  cases environmentAuthority <;> rfl

example : qualifiesAsEnforcementEvidence .fixedRemote true true = true := by decide
example : qualifiesAsEnforcementEvidence .mobileSurveyVehicle false true = false := by decide
```

</details>

> 第四十四条　城市建成区范围内的裸露地面，应当由相关责任人组织实施绿化或者透水铺装：
> （一）机关、企事业单位院内的裸露地面，由所在单位负责；
> （二）市政道路、河道沿线、公共用地的裸露地面，由相关管养部门负责；
> （三）储备土地的裸露地面，由土地储备机构负责；
> （四）未利用地的裸露地面，由土地使用权人负责；
> （五）其他裸露地面，由县（市、区）人民政府确定的相关主体负责。

[第 44 条 · 城市建成区裸露地面 · 查看 Lean 形式化](临汾市大气污染防治条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建成区裸露地面。在城市建成区的裸露地面按五种类型确定负责主体，由该主体组织绿化或者透水铺装。 -/
inductive GroundKind where
  | institutionYard | municipalOrPublic | reserveLand | unusedLand | other

inductive GroundOrganizer where
  | premisesUnit | maintenanceDepartment | landReserveInstitution | landUseRightHolder
  | countyGovernmentDesignee
  deriving DecidableEq

def groundOrganizer (inBuiltUpArea exposed : Bool) (kind : GroundKind) :
    Option GroundOrganizer :=
  if inBuiltUpArea && exposed then
    some (match kind with
      | .institutionYard => .premisesUnit
      | .municipalOrPublic => .maintenanceDepartment
      | .reserveLand => .landReserveInstitution
      | .unusedLand => .landUseRightHolder
      | .other => .countyGovernmentDesignee)
  else none

def groundTreatment (greened permeablePaving : Bool) : Bool :=
  greened || permeablePaving

theorem reserveLandTreatment :
    groundOrganizer true true .reserveLand = some .landReserveInstitution ∧
    groundTreatment true false = true ∧ groundTreatment false true = true := by decide

example : groundOrganizer true true .unusedLand = some .landUseRightHolder := by decide
example : groundOrganizer false true .reserveLand = none := by decide
example : groundTreatment false false = false := by decide
```

</details>

### [临汾市岩溶泉域水资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa)

索引公布日 2023-06-16，施行日 2023-07-01。

> 第十五条　岩溶泉域保护范围内建设地下水取水工程的单位和个人，应当在申请取水许可时附具地下水取水工程建设方案，并按照取水许可批准文件的要求，委托具有相应专业技术能力的单位进行施工。
> 地下水取水工程的所有权人负责工程的安全监督管理。
> 替代水源能满足生活、生产和生态环境用水的区域，所在县（市、区）人民政府应当采取关井压采等措施，禁止或者限制地下水开采。

[第 15 条 · 岩溶泉域保护范围内地下水取水工程的申请与施工 · 查看 Lean 形式化](临汾市岩溶泉域水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 岩溶泉域保护范围内地下水取水工程的申请与施工。建设方案随许可申请提交，施工同时符合批准文件要求并委托具备相应能力的单位。 -/
def intakeProjectConditions (planAttached followsPermit qualifiedContractor : Bool) : Prop :=
  planAttached = true ∧ followsPermit = true ∧ qualifiedContractor = true

theorem qualifiedContractorRequired {planAttached followsPermit qualifiedContractor : Bool}
    (h : intakeProjectConditions planAttached followsPermit qualifiedContractor) :
    qualifiedContractor = true := h.2.2

example : intakeProjectConditions true true true := by unfold intakeProjectConditions; decide
example : ¬ intakeProjectConditions true true false := by unfold intakeProjectConditions; decide
```

</details>

> 第十七条　利用岩溶泉域资源开发旅游项目等，应当制定岩溶泉域保护方案，符合水功能区划和水环境保护功能区划的要求，并报项目所在地水行政主管部门备案。

[第 17 条 · 利用岩溶泉域资源开发旅游项目 · 查看 Lean 形式化](临汾市岩溶泉域水资源保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用岩溶泉域资源开发旅游项目。项目须有保护方案，同时符合两种区划要求，并向项目所在地水行政主管部门备案。 -/
def tourismProjectConditions (hasPlan waterZoning environmentalZoning filedLocally : Bool) : Prop :=
  hasPlan = true ∧ waterZoning = true ∧ environmentalZoning = true ∧ filedLocally = true

theorem bothZoningRequirements {hasPlan waterZoning environmentalZoning filedLocally : Bool}
    (h : tourismProjectConditions hasPlan waterZoning environmentalZoning filedLocally) :
    waterZoning = true ∧ environmentalZoning = true := ⟨h.2.1, h.2.2.1⟩

example : tourismProjectConditions true true true true := by unfold tourismProjectConditions; decide
example : ¬ tourismProjectConditions true true true false := by unfold tourismProjectConditions; decide
```

</details>

### [临汾市建筑工程施工扬尘污染防治规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932)

索引公布日 2026-08-08，施行日 2026-08-08。

> 第七条　市、县（市、区）人民政府生态环境、住房城乡建设、规划和自然资源、城市管理、公安、交通运输等行政主管部门应当按照各自职责将建筑工程施工扬尘污染防治列入日常监督管理范围，定期组织扬尘污染防治专项检查，加强对重点区域、重点工程、重点环节的巡查，建立建筑工程施工扬尘污染防治信息互通共享机制，促进协调联动。

[第 7 条 · 部门职责内的日常监管 · 查看 Lean 形式化](临汾市建筑工程施工扬尘污染防治规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门职责内的日常监管。主管部门应将施工扬尘防治纳入日常监管，定期专项检查，加强重点巡查，建立信息共享机制并促进协调联动 -/
def dustOversightComplete (routineOversight periodicChecks keyPatrols informationSharing coordination : Bool) : Bool :=
  routineOversight && periodicChecks && keyPatrols && informationSharing && coordination

theorem dustOversightRequiresAllMeasures (routineOversight periodicChecks keyPatrols informationSharing coordination : Bool) :
    dustOversightComplete routineOversight periodicChecks keyPatrols informationSharing coordination = true ↔
      routineOversight = true ∧ periodicChecks = true ∧ keyPatrols = true ∧
        informationSharing = true ∧ coordination = true := by
  simp [dustOversightComplete, Bool.and_eq_true, and_assoc]

example : dustOversightComplete true true true true true = true := by decide
example : dustOversightComplete true true true false true = false := by decide
```

</details>

> 第二十一条　建设、施工单位以及建筑土方、渣土、垃圾等物料运输单位因扬尘污染受到行政处罚的，按照有关规定记入建筑工程责任主体诚信档案。

[第 21 条 · 扬尘污染行政处罚的诚信记录 · 查看 Lean 形式化](临汾市建筑工程施工扬尘污染防治规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘污染行政处罚的诚信记录。建设单位、施工单位或所涉物料运输单位因扬尘污染受到行政处罚的，依有关规定记入诚信档案 -/
def dustSanctionRecordApplies (developer contractor materialCarrier sanctionedForDust : Bool) : Bool :=
  (developer || contractor || materialCarrier) && sanctionedForDust

theorem dustSanctionRecordRequiresCoveredParty (developer contractor materialCarrier sanctionedForDust : Bool) :
    dustSanctionRecordApplies developer contractor materialCarrier sanctionedForDust = true ↔
      (developer = true ∨ contractor = true ∨ materialCarrier = true) ∧ sanctionedForDust = true := by
  simp [dustSanctionRecordApplies, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : dustSanctionRecordApplies false false true true = true := by decide
example : dustSanctionRecordApplies true false false false = false := by decide
example : dustSanctionRecordApplies false false false true = false := by decide
```

</details>

### [临汾市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77)

索引公布日 2025-12-04，施行日 2025-12-04。

> 第十四条　公民应当自觉遵守下列社区文明行为规范：
> （一）遵守社区管理制度，爱护社区公共空间和生活设施，不私搭乱建乱堆；不擅自改装、连接户外电线、网线、电话线或者上下水、天燃气、暖气管道等；
> （二）规范存放电动自行车，不在共用楼梯间、楼道或者疏散通道、安全出口等共用区域停放电动自行车；
> （三）在小区驾驶机动车辆谨慎慢行，不鸣喇叭，有序停放；
> （四）不占用、堵塞、封闭消防通道，不妨碍他人通行；
> （五）不在公共区域私自种植花草菜蔬；
> （六）饲养动物，不得干扰他人正常生活；携犬只出户应当由成年人用束犬链（绳）牵领，避免伤害、惊扰他人；
> （七）从事生产经营、进行房屋装修或者娱乐健身活动应当遵守噪声污染防治规定，不影响他人正常生活；
> （八）法律、法规规定的其他社区文明行为规范。

[第 14 条 · 第六项携犬出户 · 查看 Lean 形式化](临汾市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项携犬出户。单列成年人牵领、使用束犬链绳及避免伤害惊扰的要求 -/
def dogOutingMeetsListedRules (adultHandler leashed avoidsHarm avoidsAlarm : Bool) : Prop :=
  adultHandler = true ∧ leashed = true ∧ avoidsHarm = true ∧ avoidsAlarm = true

theorem dogOutingMissingHandlingFails
    (adultHandler leashed avoidsHarm avoidsAlarm : Bool)
    (missing : adultHandler = false ∨ leashed = false) :
    ¬ dogOutingMeetsListedRules adultHandler leashed avoidsHarm avoidsAlarm := by
  intro meets
  rcases missing with noAdult | noLeash
  · have impossible := noAdult.symm.trans meets.1
    cases impossible
  · have impossible := noLeash.symm.trans meets.2.1
    cases impossible

example : dogOutingMeetsListedRules true true true true := by
  unfold dogOutingMeetsListedRules
  decide

example : ¬ dogOutingMeetsListedRules true true true false := by
  unfold dogOutingMeetsListedRules
  decide
```

</details>

> 第二十四条　公民应当文明观赏，在美术馆、纪念馆、博物馆、科普场馆、体育馆、剧场等场馆参加活动时应当遵守观赏礼仪，遵守拍照、录音、录像规定，服从现场管理，爱护场馆设施。

[第 24 条 · 场馆活动中的行为要求 · 查看 Lean 形式化](临汾市文明行为促进条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场馆活动中的行为要求。把观赏礼仪、拍照录音录像规定、现场管理及设施爱护作为并列条件 -/
def venueRulesMet (etiquette recordingRules onsiteManagement caresForFacilities : Prop) : Prop :=
  etiquette ∧ recordingRules ∧ onsiteManagement ∧ caresForFacilities

theorem venueRulesAfterEtiquetteAndRecording
    {etiquette recordingRules onsiteManagement caresForFacilities : Prop}
    (observesEtiquette : etiquette) (observesRecordingRules : recordingRules) :
    venueRulesMet etiquette recordingRules onsiteManagement caresForFacilities ↔
      onsiteManagement ∧ caresForFacilities := by
  constructor
  · intro meets
    exact meets.2.2
  · intro remaining
    exact ⟨observesEtiquette, observesRecordingRules, remaining⟩

example : venueRulesMet True True True True := ⟨trivial, trivial, trivial, trivial⟩

example : ¬ venueRulesMet True True False True := fun meets => meets.2.2.1
```

</details>

> 第二十九条　鼓励公民无偿献血和自愿捐献造血干细胞、遗体及器官，尊重和保护捐献人的捐献意愿、行为和人格尊严。

[第 29 条 · 捐献鼓励与尊重保护 · 查看 Lean 形式化](临汾市文明行为促进条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献鼓励与尊重保护。鼓励公民无偿献血和自愿捐献指定人体材料或遗体，并尊重和保护捐献意愿、行为和人格尊严。 -/
inductive LinfenDonation where
  | blood | hematopoieticStemCells | body | organ | other

def encouragesLinfenDonation (donation : LinfenDonation) (unpaid voluntary : Bool) : Bool :=
  match donation with
  | .blood => unpaid
  | .hematopoieticStemCells | .body | .organ => voluntary
  | .other => false

def protectsDonor (will conduct dignity : Bool) : Bool := will && conduct && dignity

theorem organDonationRequiresVoluntariness (unpaid voluntary : Bool) :
    encouragesLinfenDonation .organ unpaid voluntary = true ↔ voluntary = true := by rfl

example : encouragesLinfenDonation .blood true true = true := by decide
example : encouragesLinfenDonation .body true false = false := by decide
example : protectsDonor true true false = false := by decide
```

</details>

### [临汾市文物建筑消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328)

索引公布日 2024-04-10，施行日 2024-07-01。

> 第十四条　管理机构的法定代表人或者主要负责人为文物建筑消防安全责任人，私人所有的文物建筑，其所有人或者管理使用人依法履行消防安全责任人职责。

[第 14 条 · 消防安全责任人职责的主体 · 查看 Lean 形式化](临汾市文物建筑消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防安全责任人职责的主体。管理机构法定代表人或主要负责人为责任人，私人所有时所有人或管理使用人依法履责 -/
def institutionResponsiblePerson (legalRepresentative principalOfficer : Bool) : Bool :=
  legalRepresentative || principalOfficer

def privateResponsiblePerson (privatelyOwned owner managingUser : Bool) : Bool :=
  privatelyOwned && (owner || managingUser)

theorem privateManagingUserPerformsDuties (owner : Bool) :
    privateResponsiblePerson true owner true = true := by
  cases owner <;> decide

example : institutionResponsiblePerson false true = true := by decide
example : privateResponsiblePerson true false false = false := by decide
example : privateResponsiblePerson false true true = false := by decide
```

</details>

> 第十六条　田野文物等无使用人的文物建筑，由县（市、区）人民政府配备的专职人员或者聘请的文物保护员在本级文物行政主管部门的指导下，组织实施该文物建筑的日常消防安全管理工作。

[第 16 条 · 无使用人文物建筑消防管理 · 查看 Lean 形式化](临汾市文物建筑消防安全管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无使用人文物建筑消防管理。县级政府配备的专职人员或聘请的文保员，在同级文物部门指导下组织日常消防安全管理。 -/
def unoccupiedHeritageFireManagement (hasUser appointedStaff hiredConservationWorker
    sameLevelHeritageGuidance managesDaily : Bool) : Bool :=
  hasUser || ((appointedStaff || hiredConservationWorker) && sameLevelHeritageGuidance && managesDaily)

theorem unoccupiedHeritageFireManagementIff (appointedStaff hiredConservationWorker
    sameLevelHeritageGuidance managesDaily : Bool) :
    unoccupiedHeritageFireManagement false appointedStaff hiredConservationWorker
      sameLevelHeritageGuidance managesDaily = true ↔
    (appointedStaff = true ∨ hiredConservationWorker = true) ∧ sameLevelHeritageGuidance = true ∧
    managesDaily = true := by
  simp [unoccupiedHeritageFireManagement, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : unoccupiedHeritageFireManagement false false true true true = true := by decide
example : unoccupiedHeritageFireManagement false false true false true = false := by decide
```

</details>

> 第二十四条　管理机构应当严格控制文物建筑使用易燃、可燃装饰装修材料，确需使用时应当符合文物保护要求和相关消防安全技术标准，并进行阻燃处理。

[第 24 条 · 材料使用限制 · 查看 Lean 形式化](临汾市文物建筑消防安全管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 材料使用限制。管理机构严格控制相关材料；确需使用时须满足文保要求、消防技术标准及阻燃处理要求。 -/
def heritageMaterialCompliance (usesRegulatedMaterial strictlyControlled necessary heritageCompliant
    fireStandardCompliant flameRetardantTreatment : Bool) : Bool :=
  strictlyControlled && (!usesRegulatedMaterial ||
    (necessary && heritageCompliant && fireStandardCompliant && flameRetardantTreatment))

theorem flammableMaterialRequirements (strictlyControlled necessary heritageCompliant
    fireStandardCompliant flameRetardantTreatment : Bool) :
    heritageMaterialCompliance true strictlyControlled necessary heritageCompliant
      fireStandardCompliant flameRetardantTreatment = true ↔
    strictlyControlled = true ∧ necessary = true ∧ heritageCompliant = true ∧
    fireStandardCompliant = true ∧ flameRetardantTreatment = true := by
  simp [heritageMaterialCompliance, Bool.and_eq_true, and_assoc]

example : heritageMaterialCompliance true true true true true true = true := by decide
example : heritageMaterialCompliance true true true true true false = false := by decide
```

</details>

> 第四十七条　管理机构不履行本条例相关规定的，责令限期改正；逾期不改正的，由本级文物行政主管部门对其直接负责的主管人员和其他直接责任人员依法给予处分。

[第 47 条 · 限期改正和处分 · 查看 Lean 形式化](临汾市文物建筑消防安全管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期改正和处分。管理机构不履行规定时责令限期改正，逾期不改正时由本级文物行政主管部门依法处分直接负责人员 -/
def isCorrectionOrdered (institutionNoncompliance : Bool) : Bool :=
  institutionNoncompliance

def qualifiesForDiscipline (institutionNoncompliance overdueUncorrected
    directlyResponsibleSupervisor otherDirectlyResponsiblePerson : Bool) : Bool :=
  isCorrectionOrdered institutionNoncompliance && overdueUncorrected &&
    (directlyResponsibleSupervisor || otherDirectlyResponsiblePerson)

theorem bothDirectlyResponsibleRolesQualify :
    qualifiesForDiscipline true true true false = true ∧
    qualifiesForDiscipline true true false true = true := by decide

example : isCorrectionOrdered true = true := by decide
example : qualifiesForDiscipline true false true false = false := by decide
example : qualifiesForDiscipline true true false false = false := by decide
```

</details>

### [临汾市旅游资源保护和开发办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4)

索引公布日 2017-12-14，施行日 2018-01-01。

> 第三条　保护和开发旅游资源应当坚持科学规划、保护优先、合理开发，坚持生态效益、社会效益和经济效益相统一。

[第 3 条 · 旅游资源保护和开发的原则 · 查看 Lean 形式化](临汾市旅游资源保护和开发办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游资源保护和开发的原则。以六项条件描述条文要求，三个效益以是否实现统一整体表示。 -/
def TourismPrinciples (scientificPlanning protectionFirst reasonableDevelopment
    unifiedBenefits : Bool) : Prop :=
  scientificPlanning = true ∧ protectionFirst = true ∧
    reasonableDevelopment = true ∧ unifiedBenefits = true

theorem tourismPrinciplesRequireAll (planning protection development benefits : Bool)
    (h : TourismPrinciples planning protection development benefits) :
    protection = true ∧ benefits = true :=
  ⟨h.2.1, h.2.2.2⟩

example : TourismPrinciples true true true true := by unfold TourismPrinciples; decide
example : ¬ TourismPrinciples true false true true := by unfold TourismPrinciples; decide
```

</details>

> 第二十三条　已开放并收费的旅游景区（点），每年应当提取一定比例的门票收入，用于景区（点）的旅游资源保护和开发。

[第 23 条 · 已开放且收费的旅游景区（点）的年度门票收入 · 查看 Lean 形式化](临汾市旅游资源保护和开发办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已开放且收费的旅游景区（点）的年度门票收入。同时开放且收费时须每年提取部分门票收入用于本景区（点）的旅游资源保护和开发。模型记录该年度是否已按指定用途提取。 -/
def AnnualTicketRevenueRule (isOpen chargesAdmission allocatedForSiteResources : Bool) :
    Prop :=
  (isOpen = true ∧ chargesAdmission = true) → allocatedForSiteResources = true

theorem openChargingSiteRequiresAllocation (allocated : Bool)
    (h : AnnualTicketRevenueRule true true allocated) : allocated = true :=
  h ⟨rfl, rfl⟩

example : AnnualTicketRevenueRule true true true := by unfold AnnualTicketRevenueRule; decide
example : ¬ AnnualTicketRevenueRule true true false := by unfold AnnualTicketRevenueRule; decide
example : AnnualTicketRevenueRule true false false := by unfold AnnualTicketRevenueRule; decide
```

</details>

### [临汾市晋西太德塬生态保护条例](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15)

索引公布日 2024-01-27，施行日 2024-05-01。

> 第二十四条　区域内河道新设、改设或者扩大排污口，应当按照国家、省有关规定报经批准。区域内水环境质量不达标的水功能区，除污水集中处理设施等重要民生工程的排污口外，应当严格控制新设、改设或者扩大排污口。

[第 24 条 · 区域内河道排污口 · 查看 Lean 形式化](临汾市晋西太德塬生态保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域内河道排污口。新设、改设或扩大须报经批准，水质不达标水功能区的严格控制规则设重要民生工程例外。 -/
inductive OutletChange where
  | establish | alter | enlarge | none

def outletApprovalRequired (inRegionalRiver : Bool) (change : OutletChange) : Bool :=
  inRegionalRiver && (match change with
    | .establish | .alter | .enlarge => true
    | .none => false)

def outletStrictControl (inRegionalRiver : Bool) (change : OutletChange)
    (waterFunctionZoneBelowStandard importantPublicWelfare : Bool) : Bool :=
  outletApprovalRequired inRegionalRiver change &&
    waterFunctionZoneBelowStandard && !importantPublicWelfare

theorem publicWelfareOutletStillRequiresApproval (change : OutletChange)
    (activeChange : change ≠ .none) :
    outletApprovalRequired true change = true ∧
      outletStrictControl true change true true = false := by
  cases change <;> simp_all [outletApprovalRequired, outletStrictControl]

example : outletStrictControl true .enlarge true false = true := by decide
example : outletStrictControl true .alter true true = false := by decide
example : outletApprovalRequired true .establish = true := by decide
```

</details>

> 第四十条　市人民政府对治理保护不力、问题突出、群众反映集中的地区，可以约谈所在地县级人民政府及其有关部门主要负责人，并要求其采取措施限期整改。

[第 40 条 · 市人民政府约谈及限期整改 · 查看 Lean 形式化](临汾市晋西太德塬生态保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府约谈及限期整改。治理保护不力、问题突出、群众反映集中时，市政府可以约谈有关主要负责人并要求限期整改。 -/
def mayInterviewAndRequireCorrection
    (weakProtection prominentProblems concentratedReports : Bool) : Bool :=
  weakProtection && prominentProblems && concentratedReports

theorem concentratedReportsNeededForArticle40 (weakProtection prominentProblems : Bool) :
    mayInterviewAndRequireCorrection weakProtection prominentProblems false = false := by
  simp [mayInterviewAndRequireCorrection]

example : mayInterviewAndRequireCorrection true true true = true := by decide
example : mayInterviewAndRequireCorrection true false true = false := by decide
```

</details>

### [临汾市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d)

索引公布日 2023-06-16，施行日 2023-07-01。

> 第十六条　建设单位在建设工程项目竣工后，应当组织勘察、设计、施工、工程监理等有关单位进行竣工验收，竣工验收报告中应当写明海绵城市建设项目实施状况，依法报备。
> 海绵城市建设项目未经验收或者验收不合格的，不得交付使用。
> 验收不合格的，建设单位应当组织返修或者重建。

[第 16 条 · 海绵城市建设项目交付使用的验收限制 · 查看 Lean 形式化](临汾市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵城市建设项目交付使用的验收限制。未经验收和验收不合格均禁止交付使用 -/
inductive CompletionAcceptance where
  | pending | failed | passed
  deriving DecidableEq

def deliveryBar : CompletionAcceptance → Bool
  | .pending | .failed => true
  | .passed => false

theorem deliveryBar_applies_without_pass (status : CompletionAcceptance) :
    deliveryBar status = true ↔ status ≠ .passed := by
  cases status <;> decide

example : deliveryBar .pending = true := by decide
example : deliveryBar .failed = true := by decide
example : deliveryBar .passed = false := by decide
```

</details>

> 第十七条　建设工程竣工验收合格后，建设单位应当将海绵城市设施以及相关资料移交给城市管理部门确定的运营维护责任主体；未完成移交的，建设单位为运营维护责任主体。

[第 17 条 · 竣工验收合格的海绵城市设施运营维护责任 · 查看 Lean 形式化](临汾市海绵城市建设管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工验收合格的海绵城市设施运营维护责任。设施和相关资料尚有一项未完成移交时，建设单位仍为责任主体 -/
def builderRetainsMaintenanceDuty (facilitiesHandedOver recordsHandedOver : Bool) : Bool :=
  !(facilitiesHandedOver && recordsHandedOver)

theorem builder_retains_duty_until_complete_handover (facilities records : Bool) :
    builderRetainsMaintenanceDuty facilities records = true ↔
      facilities = false ∨ records = false := by
  cases facilities <;> cases records <;> decide

example : builderRetainsMaintenanceDuty true false = true := by decide
example : builderRetainsMaintenanceDuty false true = true := by decide
example : builderRetainsMaintenanceDuty true true = false := by decide
```

</details>

### [临汾市燃煤污染防治规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951)

索引公布日 2026-08-08，施行日 2026-08-08。

> 第十五条　限制高硫分、高灰分煤炭的开采。
> 禁止开采含放射性和砷等有毒有害物质超过规定标准的煤炭。
> 新建煤矿应当同步建设配套的煤炭洗选设施，使煤炭的硫分、灰分含量达到规定标准；已建成的煤矿除所采煤炭属于低硫分、低灰分或者根据已达标排放的燃煤电厂要求不需要洗选的以外，应当在市、县（市、区）人民政府规定的期限内建成配套的煤炭洗选设施。

[第 15 条 · 已建成煤矿配套洗选设施 · 查看 Lean 形式化](临汾市燃煤污染防治规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已建成煤矿配套洗选设施。现有煤矿原则上须在规定期限内建成配套设施。低硫且低灰，或根据已达标排放的燃煤电厂要求无需洗选的，属于例外。 -/
def existingMineRequiresWashing
    (lowSulfur lowAsh compliantPlantDoesNotRequireWashing : Bool) : Bool :=
  !((lowSulfur && lowAsh) || compliantPlantDoesNotRequireWashing)

theorem existingMineRequiresWashingWithoutExceptions (lowSulfur lowAsh : Bool)
    (h : (lowSulfur && lowAsh) = false) :
    existingMineRequiresWashing lowSulfur lowAsh false = true := by
  unfold existingMineRequiresWashing
  rw [h]
  decide

example : existingMineRequiresWashing true false false = true := by decide
example : existingMineRequiresWashing true true false = false := by decide
example : existingMineRequiresWashing false false true = false := by decide
```

</details>

> 第二十三条　划定禁燃区和禁煤区，应当以改善大气环境质量为目标，以保障居民的生活基本需求为原则，在完成集中供热覆盖或者天然气、电等清洁能源替代煤炭的基础上，因地制宜，合理划定。

[第 23 条 · 禁燃区和禁煤区划定的能源前提 · 查看 Lean 形式化](临汾市燃煤污染防治规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁燃区和禁煤区划定的能源前提。完成集中供热覆盖或完成清洁能源替代煤炭，均可满足划定所需的能源前提。 -/
def zoningEnergyPrerequisite (districtHeatingCoverage cleanEnergyReplacement : Bool) : Bool :=
  districtHeatingCoverage || cleanEnergyReplacement

theorem noCoverageOrReplacementFailsEnergyPrerequisite :
    zoningEnergyPrerequisite false false = false := by
  decide

example : zoningEnergyPrerequisite true false = true := by decide
example : zoningEnergyPrerequisite false true = true := by decide
example : zoningEnergyPrerequisite false false = false := by decide
```

</details>

### [临汾市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f)

索引公布日 2021-10-13，施行日 2022-01-01。

> 第二十六条　电动自行车上装载物的，高度自地面起不得超出1.5米，宽度左右各不得超出车把0.15米，长度前端不得超出车轮，后端不得超出车身0.3米，不得遗撒、飘散载运物。

[第 26 条 · 电动自行车载物 · 查看 Lean 形式化](临汾市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车载物。以厘米记录高度及左右、前后超出量，同时核对遗撒和飘散。 -/
def cargoComplies (height left right front rear : Nat) (spills scatters : Bool) : Prop :=
  height ≤ 150 ∧ left ≤ 15 ∧ right ≤ 15 ∧ front = 0 ∧ rear ≤ 30 ∧
    spills = false ∧ scatters = false
theorem cargo_height_limit {height left right front rear : Nat} {spills scatters : Bool}
    (h : cargoComplies height left right front rear spills scatters) :
    height ≤ 150 := h.1
example : cargoComplies 150 15 15 0 30 false false := by
  unfold cargoComplies
  decide
example : ¬ cargoComplies 150 15 15 1 30 false false := by
  unfold cargoComplies
  decide
example : ¬ cargoComplies 150 15 15 0 30 false true := by
  unfold cargoComplies
  decide
```

</details>

> 第三十三条　鼓励单位和居民小区采取技术防范措施防止电动自行车在楼梯间等公共区域停放、充电。

[第 33 条 · 行政倡导 · 查看 Lean 形式化](临汾市电动自行车管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政倡导。鼓励单位居民小区防止电动自行车在楼梯间等公共区域停放充电。 -/
def sharedAreaElectricCyclePrevention33 (organization residentialCompound publicArea electricBicycle parking charging : Bool) : Bool := (organization || residentialCompound) && publicArea && electricBicycle && (parking || charging)
theorem sharedAreaElectricCyclePrevention33Positive : sharedAreaElectricCyclePrevention33 false true true true false true = true := rfl
example : sharedAreaElectricCyclePrevention33 false true true true false true = true := rfl
example : sharedAreaElectricCyclePrevention33 false true false true false true = false := rfl
```

</details>

> 第三十七条　违反本条例规定，情节轻微未影响道路通行的，公安机关交通管理部门及其交通警察应当指出其违法行为，给予口头警告后放行。

[第 37 条 · 轻微违规的处理 · 查看 Lean 形式化](临汾市电动自行车管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 轻微违规的处理。指出违法行为、口头警告后放行的义务取决于违反本条例、情节轻微且未影响道路通行。 -/
def warningThenReleaseRequired (violated minor affectedTraffic : Bool) : Bool :=
  violated && minor && !affectedTraffic
theorem traffic_impact_excludes_warning_rule :
    warningThenReleaseRequired true true true = false := rfl
example : warningThenReleaseRequired true true false = true := rfl
example : warningThenReleaseRequired true false false = false := rfl
```

</details>

### [临汾市禁止燃放烟花爆竹规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d0f1b703e)

索引公布日 2017-10-01，施行日 2017-10-01。

> 第二条　本规定所称烟花爆竹，是指用火药制成的，能产生烟光、声响的各种烟花、鞭炮和礼花弹等制品。

[第 2 条 · 法规术语范围 · 查看 Lean 形式化](临汾市禁止燃放烟花爆竹规定.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规术语范围。按原文列举烟花、鞭炮和礼花弹等制品，并以原文所述材料和效果作为定义条件。 -/
def withinFireworksDefinition (listedOrSimilar statedMaterial statedEffect : Bool) : Bool :=
  listedOrSimilar && statedMaterial && statedEffect

theorem productCategoryAloneInsufficient (effect : Bool) :
    withinFireworksDefinition true false effect = false := by
  rfl

example : withinFireworksDefinition true true true = true := by decide
example : withinFireworksDefinition true true false = false := by decide
```

</details>

> 第四条　禁止在临汾市中心城区燃放烟花爆竹，中心城区范围为：东至东外环—108国道、南至南外环—108国道、西至公路西环（临夏线）、北至公路北环—108国道，含上述四条道路。
> 前款规定以外的行政区域，禁止燃放烟花爆竹的范围，由所在地县级人民政府确定。

[第 4 条 · 禁放区域 · 查看 Lean 形式化](临汾市禁止燃放烟花爆竹规定.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区域。中心城区及四条边界道路一并禁放，其他行政区域的禁放范围由所在地县级政府确定。 -/
def districtProhibition (insideCenter boundaryRoad countyDesignated : Bool) : Bool :=
  insideCenter || boundaryRoad || countyDesignated

theorem boundaryRoadIncluded (countyDesignated : Bool) :
    districtProhibition false true countyDesignated = true := by rfl

example : districtProhibition false false true = true := by decide
example : districtProhibition false false false = false := by decide
```

</details>

> 第五条　在本规定第四条规定以外的下列地点，禁止燃放烟花爆竹：
> （一）文物保护单位；
> （二）车站、飞机场等交通枢纽以及铁路线路安全保护区内；
> （三）易燃易爆物品生产、储存单位；
> （四）输变电设施安全保护区内；
> （五）医疗机构、敬老机构、学校、幼儿园；
> （六）山林、草原等重点防火区；
> （七）市、县（市、区）人民政府规定的其他禁止燃放地点。
> 有关单位应当在前款规定的禁放地点设置明显的禁放烟花爆竹标志。

[第 5 条 · 额外禁放地点和标志 · 查看 Lean 形式化](临汾市禁止燃放烟花爆竹规定.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 额外禁放地点和标志。第四条以外列举七类地点禁放，有关单位应设置明显标志。 -/
inductive SiteKind where
  | protectedCulturalSite | transitOrRailProtectionArea | flammableOrExplosiveFacility
  | powerProtectionArea | medicalCareOrEducation | priorityFirePreventionArea
  | otherGovernmentDesignated | unlisted
  deriving DecidableEq

def additionalSiteProhibition (outsideArticleFour : Bool) (kind : SiteKind) : Bool :=
  outsideArticleFour && !(kind == .unlisted)

def signRequiredAtAdditionalSite (outsideArticleFour : Bool) (kind : SiteKind) : Bool :=
  additionalSiteProhibition outsideArticleFour kind

theorem listedOutsideSiteRequiresSign :
    signRequiredAtAdditionalSite true .protectedCulturalSite = true := by decide

example : signRequiredAtAdditionalSite true .otherGovernmentDesignated = true := by decide
example : signRequiredAtAdditionalSite false .protectedCulturalSite = false := by decide
```

</details>

> 第六条　重污染天气预警期间，在本市行政区域内，禁止燃放烟花爆竹。

[第 6 条 · 重污染天气期间禁放 · 查看 Lean 形式化](临汾市禁止燃放烟花爆竹规定.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染天气期间禁放。重污染天气预警期间，全市行政区域内禁放。 -/
def alertProhibition (withinCity alertInEffect : Bool) : Bool :=
  withinCity && alertInEffect

theorem alertProhibitsInsideCity : alertProhibition true true = true := by decide

example : alertProhibition true false = false := by decide
example : alertProhibition false true = false := by decide
```

</details>

> 第七条　在禁止燃放烟花爆竹区域和地点，任何单位和个人不得生产、经营、储存、运输烟花爆竹。

[第 7 条 · 禁放区域和地点的活动禁令 · 查看 Lean 形式化](临汾市禁止燃放烟花爆竹规定.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区域和地点的活动禁令。在禁放区域和地点，任何单位和个人不得生产、经营、储存、运输烟花爆竹。 -/
inductive Activity where
  | production | business | storage | transport | other
  deriving DecidableEq

def prohibitedActivity (restrictedPlace : Bool) (activity : Activity) : Bool :=
  restrictedPlace && !(activity == .other)

theorem listedActivitiesProhibitedInRestrictedPlace :
    prohibitedActivity true .production = true ∧ prohibitedActivity true .business = true ∧
    prohibitedActivity true .storage = true ∧ prohibitedActivity true .transport = true := by
  decide

example : prohibitedActivity false .transport = false := by decide
example : prohibitedActivity true .other = false := by decide
```

</details>

> 第八条　市、县（市、区）人民政府应当加强对禁止燃放烟花爆竹工作的组织领导，统筹协调禁止燃放烟花爆竹工作中的重大事项。
> 市、县（市、区）人民政府公安部门是禁止燃放烟花爆竹工作的主管部门，安全生产监督管理、环境保护、质量技术监督、工商行政管理、住房保障和城乡建设等有关部门按照各自职责，做好相关工作。
> 居民委员会、村民委员会、物业服务机构等应当配合有关部门做好禁止燃放烟花爆竹工作。

[第 8 条 · 居民委员会、村民委员会及物业服务机构 · 查看 Lean 形式化](临汾市禁止燃放烟花爆竹规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民委员会、村民委员会及物业服务机构。对属于本规定工作的事项，上述主体负有配合有关部门的义务 -/
inductive CommunityBody where
  | residentsCommittee | villagersCommittee | propertyService | individual

def owesCooperation (withinScope : Bool) (body : CommunityBody) : Bool :=
  withinScope && (match body with
  | .residentsCommittee | .villagersCommittee | .propertyService => true
  | .individual => false)

theorem listedCommunityBodiesCooperate (withinScope : Bool) :
    owesCooperation withinScope .residentsCommittee = withinScope ∧
    owesCooperation withinScope .villagersCommittee = withinScope ∧
    owesCooperation withinScope .propertyService = withinScope := by
  cases withinScope <;> decide

example : owesCooperation true .propertyService = true := by decide
example : owesCooperation false .villagersCommittee = false := by decide
```

</details>

> 第九条　本市各级人民政府及其有关部门应当开展禁止燃放烟花爆竹的宣传教育活动。
> 广播、电视、报刊、互联网等媒体单位应当开展禁止燃放烟花爆竹的公益宣传。
> 学校和未成年人的监护人应当对未成年人开展禁止燃放烟花爆竹的教育。

[第 9 条 · 学校与未成年人监护人的教育义务 · 查看 Lean 形式化](临汾市禁止燃放烟花爆竹规定.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校与未成年人监护人的教育义务。学校及未成年人监护人应对未成年人开展本条所指的教育 -/
inductive EducationActor where
  | school | guardian | media

def owesMinorEducation (audienceIsMinor : Bool) (actor : EducationActor) : Bool :=
  audienceIsMinor && (match actor with
  | .school | .guardian => true
  | .media => false)

theorem schoolAndGuardianEducateMinors (audienceIsMinor : Bool) :
    owesMinorEducation audienceIsMinor .school = audienceIsMinor ∧
    owesMinorEducation audienceIsMinor .guardian = audienceIsMinor := by
  cases audienceIsMinor <;> decide

example : owesMinorEducation true .guardian = true := by decide
example : owesMinorEducation false .school = false := by decide
```

</details>

### [临汾市红色文化资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8)

索引公布日 2023-01-11，施行日 2023-03-01。

> 第十一条　列入市、县（市、区）保护名录的不可移动红色文化资源，自核定公布之日起一年内，由核定公布该资源的人民政府根据其历史和现实状况，合理划定保护范围，依法批准后，由文化和旅游、退役军人事务部门会同规划和自然资源部门划定建设控制地带并公布。

[第 11 条 · 保护范围及建设控制地带 · 查看 Lean 形式化](临汾市红色文化资源保护传承条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围及建设控制地带。入册的不可移动资源由核定公布的本级政府在核定公布后一年内合理划定保护范围；依法批准后由文旅、退役军人事务部门会同规划自然资源部门划定并公布建设控制区。 -/
def designationTimely (publicationDate oneYearDeadline designationDate : Nat) : Bool :=
  decide (publicationDate ≤ designationDate ∧ designationDate ≤ oneYearDeadline)

def constructionControlProcedure (approved culturalTourism veterans planningResources publishes : Bool) : Bool :=
  approved && culturalTourism && veterans && planningResources && publishes

theorem redResourceDesignationDeadline (publicationDate oneYearDeadline designationDate : Nat) :
    designationTimely publicationDate oneYearDeadline designationDate = true ↔
    publicationDate ≤ designationDate ∧ designationDate ≤ oneYearDeadline := by
  simp [designationTimely]

example : designationTimely 10 375 375 = true := by decide
example : designationTimely 10 375 376 = false := by decide
example : constructionControlProcedure false true true true true = false := by decide
```

</details>

> 第十三条　建设工程选址，应当避开不可移动红色文化资源；因特殊情况不能避开的，对不可移动红色文化资源应当实施原址保护。
> 不可移动红色文化资源无法实施原址保护，必须迁移异地保护或者拆除的，应当依照有关法律、法规执行。

[第 13 条 · 建设工程选址与不可移动红色文化资源原址保护 · 查看 Lean 形式化](临汾市红色文化资源保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程选址与不可移动红色文化资源原址保护。以已选定的工程地址与资源发生重叠为前提，区分特殊情况确实不能避开、可原址保护及必须异地保护或拆除的情形。 -/
inductive ResourceSitingResult where
  | avoidResource
  | preserveOnSite
  | followRelocationOrRemovalLaw
  | requirementsUnmet
  deriving DecidableEq

def resourceSiting (overlap specialUnavoidable onsiteFeasible relocationOrRemovalNecessary : Bool) :
    ResourceSitingResult :=
  if !overlap then .avoidResource
  else if !specialUnavoidable then .requirementsUnmet
  else if onsiteFeasible then .preserveOnSite
  else if relocationOrRemovalNecessary then .followRelocationOrRemovalLaw
  else .requirementsUnmet

theorem preserveOnSiteWhenFeasible (necessary : Bool) :
    resourceSiting true true true necessary = .preserveOnSite := rfl

example : resourceSiting true true false true = .followRelocationOrRemovalLaw := by decide
example : resourceSiting true false true false = .requirementsUnmet := by decide
```

</details>

> 第十八条　鼓励向社会公众开放红色文化资源。不具备开放条件的，应当在重点区域开辟宣传展示空间，或者在合适位置设置铭牌说明。
> 具备条件的国有红色文化资源应当免费向社会公众开放。
> 除法律规定不宜公开的外，红色文化资源档案和相关数据信息应当向社会公开，便于公众查询。

[第 18 条 · 红色文化资源开放与不具备开放条件时的宣传展示 · 查看 Lean 形式化](临汾市红色文化资源保护传承条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色文化资源开放与不具备开放条件时的宣传展示。具备开放条件的国有资源须免费开放。不具备开放条件时，可在重点区域开辟宣传展示空间，或在合适位置设置铭牌。 -/
def resourceAccessMet (openable stateOwned freePublicAccess displaySpace plaque : Bool) : Bool :=
  if openable then !stateOwned || freePublicAccess else displaySpace || plaque

theorem plaqueSatisfiesDisplay (stateOwned freePublicAccess : Bool) :
    resourceAccessMet false stateOwned freePublicAccess false true = true := rfl

example : resourceAccessMet false true false true false = true := rfl
example : resourceAccessMet false true true false false = false := rfl
example : resourceAccessMet true true false true true = false := rfl
```

</details>

### [临汾市非物质文化遗产保护管理办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032)

索引公布日 2017-10-01，施行日 2017-10-01。

> 第十五条　市、县(市、区)人民政府文化主管部门对非物质文化遗产代表性项目实行下列保护措施：
> （一）对濒危的非物质文化遗产代表性项目，应当制定具体保护方案，采用文字、录音、录像等方式进行完整记录，征集、收购项目的相关资料、实物等，进行抢救性保护；
> （二）对具有市场潜能和商业开发价值的非物质文化遗产代表性项目，应当资助建立非物质文化遗产保护基地，通过培育和开发市场，完善和创新产品或者服务等形式，开展生产性保护；
> （三）对涉及到非物质文化遗产代表性项目知识产权的，应当针对项目特点进行知识产权保护；
> （四）对客观存续条件基本消失的非物质文化遗产代表性项目，应当组织调查，收集相关实物资料，建立文字、图片、音像等资料档案，实行记录性保护；
> （五）对传承基础较好的非物质文化遗产代表性项目，应当根据需要，开展授徒、传艺、交流等活动，实行传承性保护。

[第 15 条 · 第二项生产性保护 · 查看 Lean 形式化](临汾市非物质文化遗产保护管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项生产性保护。文化主管部门对具有市场潜能和商业开发价值的代表性项目采取生产性保护 -/
def productiveProtection (representative marketPotential commercialValue : Bool) : Bool :=
  representative && marketPotential && commercialValue

theorem productiveProtectionNeedsCommercialValue (representative marketPotential : Bool) :
    productiveProtection representative marketPotential false = false := by
  simp [productiveProtection]

example : productiveProtection true true true = true := by decide
example : productiveProtection true false true = false := by decide
```

</details>

> 第十七条　市、县(市、区)人民政府文化主管部门对非物质文化遗产代表性项目传承人实行下列保护措施：
> （一）扶持和资助濒危的非物质文化遗产代表性项目的代表性传承人；
> （二）制定非物质文化遗产代表性传承人的考核制度，每年对考核合格的代表性项目传承人进行资助；
> （三）推荐具有专业技术水平的非物质文化遗产代表性传承人申报专业技术职称；
> （四）组织非物质文化遗产代表性传承人进入高等院校、职业技术学校或者研究机构进行研修和培训。

[第 17 条 · 第二项年度资助 · 查看 Lean 形式化](临汾市非物质文化遗产保护管理办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项年度资助。文化主管部门每年资助经考核合格的代表性项目传承人 -/
def annualFunding (representativeInheritor passedAssessment : Bool) : Bool :=
  representativeInheritor && passedAssessment

theorem annualFundingRequiresAssessment (representativeInheritor : Bool) :
    annualFunding representativeInheritor false = false := by
  simp [annualFunding]

example : annualFunding true true = true := by decide
example : annualFunding false true = false := by decide
```

</details>

### [临汾市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5)

索引公布日 2026-08-08，施行日 2026-08-08。

> 第二条　本条例适用于本市行政区域内集中式饮用水水源的保护和监督管理。
> 本条例所称集中式饮用水水源，是指通过输水管网集中提供饮用水，且供水人口在一千人以上的取水地，包括现用、备用的饮用水水源。

[第 2 条 · 集中式饮用水水源认定 · 查看 Lean 形式化](临汾市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中式饮用水水源认定。市域内通过输水管网集中供水且服务至少一千人的取水地，现用和备用均可纳入。 -/
inductive SourceStatus where
  | current | backup | neither

def coveredSource (inCity pipedSupply : Bool) (population : Nat)
    (status : SourceStatus) : Bool :=
  inCity && pipedSupply && decide (1000 ≤ population) &&
    (match status with
    | .current | .backup => true
    | .neither => false)

theorem backupSourceAtPopulationThreshold :
    coveredSource true true 1000 .backup = true := by decide

example : coveredSource true true 1200 .current = true := by decide
example : coveredSource true true 999 .backup = false := by decide
example : coveredSource true false 1200 .current = false := by decide
```

</details>

> 第四条　市、县（市、区）人民政府对本行政区域的饮用水水源保护负责，将饮用水水源保护纳入国民经济和社会发展规划、国土空间规划、生态生态环境规划、水生态生态环境规划、相关专项规划。
> 市、县（市、区）人民政府应当建立饮用水水源保护投入和生态补偿机制，将饮用水水源保护经费纳入本级财政预算。

[第 4 条 · 保护经费与机制 · 查看 Lean 形式化](临汾市饮用水水源保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护经费与机制。市、县级人民政府应建立保护投入和生态补偿机制，并将保护经费纳入本级财政预算。 -/
def financingDutiesMet (investmentMechanism compensationMechanism
    includedInLocalBudget : Bool) : Bool :=
  investmentMechanism && compensationMechanism && includedInLocalBudget

theorem mechanismsRequireBudgetProvision :
    financingDutiesMet true true false = false := rfl

example : financingDutiesMet true true true = true := rfl
example : financingDutiesMet true false true = false := rfl
```

</details>

> 第十二条　划定饮用水水源保护区，应当进行充分论证，并公开征求所在地有关单位和村（居）民代表的意见。

[第 12 条 · 保护区划定程序 · 查看 Lean 形式化](临汾市饮用水水源保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区划定程序。划定应充分论证，并公开征求所在地有关单位和村居代表的意见。 -/
def designationProcedureMet (fullyReviewed publicConsultationWithUnits
    publicConsultationWithRepresentatives : Bool) : Bool :=
  fullyReviewed && publicConsultationWithUnits && publicConsultationWithRepresentatives

theorem consultationRequiresResidentRepresentatives :
    designationProcedureMet true true false = false := rfl

example : designationProcedureMet true true true = true := rfl
example : designationProcedureMet false true true = false := rfl
```

</details>

> 第二十三条　在饮用水水源保护区划定前已经依法批准设置的建设项目，因饮用水水源保护区划定或者保护区范围调整需要拆除或者关闭，导致所有者或者经营者的合法权益受到损害的，有关人民政府应当依法予以补偿。

[第 23 条 · 既有项目的补偿条件 · 查看 Lean 形式化](临汾市饮用水水源保护条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有项目的补偿条件。保护区划定前已依法批准设置的项目，因划定或范围调整需要拆除或关闭并致所有者或经营者合法权益受损时，有关政府应依法补偿。 -/
def compensationRequired (lawfullyApprovedBeforeDesignation dueToDesignation
    dueToBoundaryAdjustment demolitionRequired closureRequired
    ownerRightsHarmed operatorRightsHarmed : Bool) : Bool :=
  lawfullyApprovedBeforeDesignation && (dueToDesignation || dueToBoundaryAdjustment) &&
    (demolitionRequired || closureRequired) && (ownerRightsHarmed || operatorRightsHarmed)

theorem eitherAffectedPartyCanTriggerCompensation (owner operator : Bool) :
    compensationRequired true true false true false owner operator =
      (owner || operator) := rfl

example : compensationRequired true false true false true false true = true := rfl
example : compensationRequired false true false true false true false = false := rfl
example : compensationRequired true true false false true false false = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [临汾市人民代表大会议事规则](原文/临汾市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9) | 67 | [1](临汾市人民代表大会议事规则.lean#L74) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 3 条 · 同一对象的两项工作措施分别核实](条文补录24101.lean#L12) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 决定审批主体](条文补录2201.lean#L12) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 8 条 · 比例下限](条文补录101.lean#L13) · [第 9 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 10 条 · 办理程度核对](条文补录2501.lean#L13) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 12 条 · 参加职责核对](条文补录2801.lean#L13) · [第 13 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 14 条 · 可选行为记录](条文补录9901.lean#L12) · [第 15 条 · 过半数](条文补录101.lean#L29) · [16](临汾市人民代表大会议事规则.lean#L93) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 18 条 · 过半数](条文补录101.lean#L45) · [第 19 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 20 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 22 条 · 条件义务](条文补录401.lean#L15) · [第 23 条 · 制定编制主体](条文补录2201.lean#L25) · [第 24 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 25 条 · 决定审批主体](条文补录2201.lean#L38) · [第 26 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 28 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 30 条 · 及时办理](条文补录1201.lean#L13) · [第 31 条 · 数量下限](条文补录101.lean#L64) · [第 32 条 · 条件许可行为](条文补录901.lean#L12) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 35 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 36 条 · 数量上限](条文补录101.lean#L76) · [第 37 条 · 报告报送要求](条文补录2401.lean#L11) · [第 38 条 · 及时办理](条文补录1201.lean#L26) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [40](临汾市人民代表大会议事规则.lean#L11) · [第 41 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 42 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 43 条 · 并列行为核对](条文补录2301.lean#L12) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 45 条 · 数量下限](条文补录101.lean#L87) · [46](临汾市人民代表大会议事规则.lean#L32) · [第 47 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 48 条 · 组织职责核对](条文补录2801.lean#L26) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 50 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 51 条 · 备案报送与收件事实](条文补录11601.lean#L13) · [第 52 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 53 条 · 条件许可行为](条文补录901.lean#L25) · [第 54 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 55 条 · 条件义务](条文补录401.lean#L28) · [第 56 条 · 条件义务](条文补录401.lean#L41) · [第 57 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 58 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 59 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 60 条 · 分句条件义务](条文补录601.lean#L14) · [第 61 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 62 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 63 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 64 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 65 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 66 条 · 及时办理](条文补录1201.lean#L39) · [第 67 条 · 何时开始施行](条文补录14201.lean#L14) |
| [临汾市体育设施建设和管理办法](原文/临汾市体育设施建设和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 并列原则核对](条文补录1401.lean#L13) · [第 7 条 · 会同办理](条文补录1201.lean#L52) · [第 8 条 · 标准规范核对](条文补录1401.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L85) · [第 10 条 · 分句条件义务](条文补录601.lean#L27) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 12 条 · 条件义务](条文补录401.lean#L54) · [第 13 条 · 条件义务](条文补录401.lean#L67) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 15 条 · 期限余量](数值规则.lean#L11) · [第 16 条 · 办理管理主体](条文补录2201.lean#L51) · [第 17 条 · 分项义务](条文补录301.lean#L30) · [第 18 条 · 条件义务](条文补录401.lean#L80) · [19](临汾市体育设施建设和管理办法.lean#L11) · [第 20 条 · 条件义务](条文补录401.lean#L93) · [第 21 条 · 主体许可行为](条文补录901.lean#L38) · [第 22 条 · 责任转致核对](条文补录3301.lean#L12) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 25 条 · 何时开始施行](条文补录001.lean#L14) |
| [临汾市农村环境卫生综合治理促进条例](原文/临汾市农村环境卫生综合治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 义务](行为规范001.lean#L19) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 各级职责](条文补录701.lean#L14) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 10 条 · 层级履行核对](条文补录4701.lean#L13) · [第 11 条 · 标准规范核对](条文补录1401.lean#L39) · [第 12 条 · 统筹协调职责核对](条文补录2801.lean#L39) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 14 条 · 义务](行为规范001.lean#L23) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 16 条 · 并列原则核对](条文补录1401.lean#L52) · [第 17 条 · 机构身份与可选事项记录](条文补录14811.lean#L10) · [第 18 条 · 分项义务](条文补录301.lean#L52) · [第 19 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 21 条 · 义务](行为规范001.lean#L27) · [第 22 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L31) · [24](临汾市农村环境卫生综合治理促进条例.lean#L11) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 26 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 29 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 30 条 · 并列两项任务](条文补录1101.lean#L39) · [第 31 条 · 制定文件](条文补录1601.lean#L25) · [第 32 条 · 层级履行核对](条文补录4701.lean#L28) · [第 33 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 36 条 · 明示途径核对](条文补录2701.lean#L25) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 39 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 40 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 41 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 42 条 · 义务](行为规范001.lean#L35) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 44 条 · 义务](行为规范001.lean#L39) · [第 45 条 · 分句条件义务](条文补录601.lean#L53) · [46](临汾市农村环境卫生综合治理促进条例.lean#L26) · [第 47 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [第 48 条 · 责任转致核对](条文补录3301.lean#L26) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 51 条 · 何时开始施行](条文补录14201.lean#L31) |
| [临汾市农村自建房屋质量管理办法](原文/临汾市农村自建房屋质量管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L73) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [4](临汾市农村自建房屋质量管理办法.lean#L69) · [第 5 条 · 层级职责核对](条文补录4701.lean#L43) · [6](临汾市农村自建房屋质量管理办法.lean#L82) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 9 条 · 义务](行为规范001.lean#L92) · [10](临汾市农村自建房屋质量管理办法.lean#L11) · [11](临汾市农村自建房屋质量管理办法.lean#L95) · [第 12 条 · 规定要求核对](条文补录1401.lean#L65) · [第 13 条 · 分句条件义务](条文补录601.lean#L66) · [第 14 条 · 规划方案核对](条文补录1401.lean#L78) · [第 15 条 · 分句条件义务](条文补录601.lean#L79) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [17](临汾市农村自建房屋质量管理办法.lean#L116) · [18](临汾市农村自建房屋质量管理办法.lean#L29) · [第 19 条 · 条件禁止](条文补录401.lean#L106) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 并列行为核对](条文补录2301.lean#L26) · [第 22 条 · 并列两项任务](条文补录1101.lean#L52) · [第 23 条 · 并列两项任务](条文补录1101.lean#L65) · [第 24 条 · 责任转致核对](条文补录3301.lean#L40) · [第 25 条 · 罚款区间](数值规则.lean#L24) · [第 26 条 · 罚款区间](条文补录001.lean#L27) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 28 条 · 何时开始施行](条文补录001.lean#L44) |
| [临汾市国家湿地公园保护条例](原文/临汾市国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L89) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L99) · [第 5 条 · 并列两项任务](条文补录1101.lean#L78) · [第 6 条 · 周期办理](条文补录1201.lean#L65) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L103) · [第 9 条 · 分句条件义务](条文补录601.lean#L92) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 11 条 · 规划方案核对](条文补录1401.lean#L91) · [12](临汾市国家湿地公园保护条例.lean#L11) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 14 条 · 责任转致核对](条文补录3301.lean#L54) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 16 条 · 何时开始施行](条文补录001.lean#L57) |
| [临汾市地方立法条例](原文/临汾市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b) | 85 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 9 条 · 义务](行为规范001.lean#L110) · [第 10 条 · 义务](行为规范001.lean#L114) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 12 条 · 按项核对地方立法事项](条文补录9301.lean#L63) · [第 13 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 14 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L118) · [第 18 条 · 直接负责事项](条文补录801.lean#L41) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 20 条 · 分句条件义务](条文补录601.lean#L105) · [第 21 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 22 条 · 阶段义务](条文补录501.lean#L28) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 24 条 · 并列行为核对](条文补录2301.lean#L40) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 27 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 28 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 29 条 · 主体许可行为](条文补录901.lean#L51) · [第 30 条 · 派员职责核对](条文补录2801.lean#L52) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 34 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 35 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 36 条 · 过半数](条文补录101.lean#L98) · [第 37 条 · 条件许可行为](条文补录901.lean#L64) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 39 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 40 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 42 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 43 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 44 条 · 条件义务](条文补录401.lean#L119) · [第 45 条 · 所列节点之后的承办核对](条文补录10601.lean#L46) · [第 46 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 47 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 48 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 49 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 50 条 · 派员职责核对](条文补录2801.lean#L78) · [第 51 条 · 分句条件义务](条文补录601.lean#L131) · [第 52 条 · 条件义务](条文补录401.lean#L132) · [53](临汾市地方立法条例.lean#L13) · [第 54 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 55 条 · 议程及表决前阶段核对](条文补录5101.lean#L82) · [第 56 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 57 条 · 会议议程入口核对](条文补录5101.lean#L96) · [第 58 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 59 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 60 条 · 可选办理方式](条文补录3101.lean#L82) · [第 61 条 · 过半数](条文补录101.lean#L111) · [第 62 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 63 条 · 日数余量](条文补录001.lean#L70) · [第 64 条 · 报请批准或通过与结果记录](条文补录11601.lean#L30) · [第 65 条 · 日数余量](条文补录001.lean#L83) · [第 66 条 · 条件义务](条文补录401.lean#L145) · [第 67 条 · 公告发布主体](条文补录2201.lean#L64) · [第 68 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 69 条 · 任一情形](条文补录001.lean#L98) · [第 70 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 71 条 · 送交审议或审核与办理记录](条文补录11601.lean#L47) · [第 72 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 73 条 · 日数余量](条文补录001.lean#L113) · [第 74 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [75](临汾市地方立法条例.lean#L43) · [第 76 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 77 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 78 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [第 79 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 80 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 81 条 · 义务](行为规范001.lean#L122) · [第 82 条 · 直接负责事项](条文补录801.lean#L56) · [第 83 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 84 条 · 义务](行为规范001.lean#L126) · [第 85 条 · 何时开始施行](条文补录14201.lean#L45) |
| [临汾市城市养犬管理条例](原文/临汾市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 统筹协调职责核对](条文补录2801.lean#L91) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 7 条 · 开展活动](条文补录1701.lean#L38) · [第 8 条 · 并列义务](条文补录401.lean#L158) · [第 9 条 · 期限余量](数值规则.lean#L37) · [第 10 条 · 社会公开](条文补录1201.lean#L78) · [第 11 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 12 条 · 条件与行为同案核对](条文补录8201.lean#L26) · [第 13 条 · 日数余量](条文补录001.lean#L127) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 15 条 · 条件义务](条文补录401.lean#L171) · [16](临汾市城市养犬管理条例.lean#L63) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 18 条 · 分项义务](条文补录301.lean#L105) · [第 19 条 · 层级履行核对](条文补录4701.lean#L73) · [第 20 条 · 分项义务](条文补录301.lean#L124) · [21](临汾市城市养犬管理条例.lean#L11) · [22](临汾市城市养犬管理条例.lean#L31) · [第 23 条 · 立即办理](条文补录1201.lean#L91) · [24](临汾市城市养犬管理条例.lean#L82) · [25](临汾市城市养犬管理条例.lean#L101) · [第 26 条 · 责任转致核对](条文补录3301.lean#L68) · [第 27 条 · 任一情形](条文补录001.lean#L142) · [第 28 条 · 任一情形](条文补录001.lean#L158) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 31 条 · 何时开始施行](条文补录001.lean#L175) |
| [临汾市城市建筑垃圾管理条例](原文/临汾市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [2](临汾市城市建筑垃圾管理条例.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L133) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 并列义务](条文补录401.lean#L184) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 义务](行为规范001.lean#L137) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L141) · [12](临汾市城市建筑垃圾管理条例.lean#L32) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 14 条 · 禁止](行为规范001.lean#L145) · [第 15 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 16 条 · 分项义务](条文补录301.lean#L145) · [第 17 条 · 工作日数余量](条文补录001.lean#L188) · [第 18 条 · 义务](行为规范001.lean#L149) · [第 19 条 · 义务](行为规范001.lean#L153) · [第 20 条 · 登记备案要求](条文补录2401.lean#L24) · [第 21 条 · 工作日数余量](条文补录001.lean#L203) · [第 22 条 · 全部条件](条文补录001.lean#L216) · [第 23 条 · 分项义务](条文补录301.lean#L165) · [第 24 条 · 义务](行为规范001.lean#L157) · [第 25 条 · 义务](行为规范001.lean#L161) · [第 26 条 · 义务](行为规范001.lean#L165) · [第 27 条 · 义务](行为规范001.lean#L169) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 29 条 · 期限余量](数值规则.lean#L52) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 31 条 · 禁止](行为规范001.lean#L173) · [第 32 条 · 全部条件](条文补录001.lean#L233) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 34 条 · 报告报送要求](条文补录2401.lean#L37) · [第 35 条 · 责任转致核对](条文补录3301.lean#L82) · [第 36 条 · 罚款区间](条文补录001.lean#L254) · [第 37 条 · 任一情形](条文补录001.lean#L267) · [第 38 条 · 罚款区间](条文补录001.lean#L284) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 41 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 42 条 · 何时开始施行](条文补录14201.lean#L59) |
| [临汾市城市生活垃圾分类管理条例](原文/临汾市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 4 条 · 村居委员会职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L38) · [8](临汾市城市生活垃圾分类管理条例.lean#L68) · [第 9 条 · 义务](行为规范001.lean#L180) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 12 条 · 决定审批主体](条文补录2201.lean#L77) · [13](临汾市城市生活垃圾分类管理条例.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L52) · [15](临汾市城市生活垃圾分类管理条例.lean#L36) · [第 16 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L11) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 18 条 · 分项义务](条文补录301.lean#L187) · [第 19 条 · 并列三项任务](条文补录1101.lean#L91) · [第 20 条 · 并列三项任务](条文补录1101.lean#L104) · [第 21 条 · 义务](行为规范001.lean#L184) · [第 22 条 · 鼓励事项](条文补录1501.lean#L26) · [第 23 条 · 鼓励事项](条文补录1501.lean#L40) · [第 24 条 · 明列依据与可选行为核对](条文补录7401.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L188) · [第 26 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 27 条 · 会同办理](条文补录1201.lean#L104) · [第 28 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 29 条 · 主体权利行使](条文补录901.lean#L77) · [第 30 条 · 责任转致核对](条文补录3301.lean#L96) · [第 31 条 · 罚款区间](条文补录001.lean#L297) · [第 32 条 · 罚款区间](条文补录001.lean#L310) · [第 33 条 · 罚款区间](条文补录001.lean#L323) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [36](施行日期.lean#L1) |
| [临汾市大气污染防治条例](原文/临汾市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d) | 73 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L208) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 公示公开要求](条文补录2401.lean#L50) · [第 7 条 · 义务](行为规范001.lean#L195) · [第 8 条 · 并列两项任务](条文补录1101.lean#L117) · [第 9 条 · 层级履行核对](条文补录4701.lean#L88) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 12 条 · 结合特定情况办理](条文补录1801.lean#L51) · [第 13 条 · 层级职责核对](条文补录4701.lean#L103) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 15 条 · 日数余量](条文补录001.lean#L336) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 17 条 · 制定编制主体](条文补录2201.lean#L90) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 19 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 21 条 · 并列禁止记录核对](条文补录10101.lean#L32) · [第 22 条 · 并列两项任务](条文补录1101.lean#L130) · [第 23 条 · 规定要求核对](条文补录1401.lean#L104) · [第 24 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 26 条 · 主体许可行为](条文补录901.lean#L90) · [第 27 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 28 条 · 鼓励事项](条文补录1501.lean#L54) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 31 条 · 鼓励事项](条文补录1501.lean#L68) · [第 32 条 · 条件义务](条文补录401.lean#L197) · [第 33 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 35 条 · 鼓励事项](条文补录1501.lean#L82) · [第 36 条 · 层级权限核对](条文补录4701.lean#L118) · [第 37 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L65) · [39](临汾市大气污染防治条例.lean#L11) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 42 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 43 条 · 义务](行为规范001.lean#L199) · [44](临汾市大气污染防治条例.lean#L29) · [第 45 条 · 清单义务适用](条文补录2001.lean#L13) · [第 46 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 47 条 · 并列两项任务](条文补录1101.lean#L143) · [第 48 条 · 及时办理](条文补录1201.lean#L117) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 50 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 51 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 53 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 54 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 55 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 56 条 · 制定文件](条文补录1601.lean#L64) · [第 57 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 58 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 59 条 · 并列行为核对](条文补录2301.lean#L54) · [第 60 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 61 条 · 责任转致核对](条文补录3301.lean#L110) · [第 62 条 · 罚款区间](条文补录001.lean#L350) · [第 63 条 · 责令事项核对](条文补录2601.lean#L12) · [第 64 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 65 条 · 罚款区间](条文补录001.lean#L363) · [第 66 条 · 罚款区间](条文补录001.lean#L376) · [第 67 条 · 罚款区间](条文补录001.lean#L389) · [第 68 条 · 罚款区间](条文补录001.lean#L402) · [第 69 条 · 罚款区间](条文补录001.lean#L415) · [第 70 条 · 罚款区间](条文补录001.lean#L428) · [第 71 条 · 罚款区间](条文补录001.lean#L441) · [第 72 条 · 罚款区间](数值规则.lean#L66) · [第 73 条 · 何时开始施行](条文补录14201.lean#L73) |
| [临汾市岩溶泉域水资源保护条例](原文/临汾市岩溶泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14808.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14817.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14809.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14818.lean#L11) · [第 5 条 · 机构身份与应办事项记录](条文补录14811.lean#L28) · [第 6 条 · 适用语境与履行义务](条文补录14818.lean#L28) · [第 7 条 · 履行时间限定核对](条文补录14802.lean#L10) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 9 条 · 义务](行为规范001.lean#L206) · [第 10 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L12) · [第 11 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L33) · [第 12 条 · 统筹职责核对](条文补录14813.lean#L13) · [第 13 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 14 条 · 主语或事项与履行记录](条文补录14807.lean#L12) · [15](临汾市岩溶泉域水资源保护条例.lean#L11) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [17](临汾市岩溶泉域水资源保护条例.lean#L28) · [第 18 条 · 机构身份与应办事项记录](条文补录14811.lean#L46) · [第 19 条 · 机构身份与应办事项记录](条文补录14811.lean#L64) · [第 20 条 · 适用语境与履行义务](条文补录14818.lean#L45) · [第 21 条 · 层级履行核对](条文补录4701.lean#L133) · [第 22 条 · 层级履行核对](条文补录4701.lean#L148) · [第 23 条 · 并列主体权利核对](条文补录14814.lean#L11) · [第 24 条 · 处理依据转引核对](条文补录14805.lean#L11) · [第 25 条 · 处分对象及认定核对](条文补录14805.lean#L29) · [第 26 条 · 何时开始施行](条文补录001.lean#L454) |
| [临汾市建筑工程施工扬尘污染防治规定](原文/临汾市建筑工程施工扬尘污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239dc4002932) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L224) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [第 6 条 · 职责分工事项](条文补录801.lean#L101) · [7](临汾市建筑工程施工扬尘污染防治规定.lean#L11) · [第 8 条 · 标准规范核对](条文补录1401.lean#L117) · [第 9 条 · 县级以上职责](条文补录701.lean#L79) · [第 10 条 · 清单职责适用](条文补录2001.lean#L27) · [第 11 条 · 清单职责适用](条文补录2001.lean#L41) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 13 条 · 清单义务适用](条文补录2001.lean#L55) · [第 14 条 · 清单义务适用](条文补录2001.lean#L69) · [第 15 条 · 清单义务适用](条文补录2001.lean#L83) · [第 16 条 · 禁止](行为规范001.lean#L213) · [第 17 条 · 义务](行为规范001.lean#L217) · [第 18 条 · 任一情形](条文补录001.lean#L467) · [第 19 条 · 罚款区间](条文补录001.lean#L483) · [第 20 条 · 罚款区间](数值规则.lean#L79) · [21](临汾市建筑工程施工扬尘污染防治规定.lean#L28) · [第 22 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 23 条 · 何时开始施行](条文补录14201.lean#L87) |
| [临汾市文明行为促进条例](原文/临汾市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6a8b7ae1a77) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L240) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 6 条 · 村居委员会职责](条文补录701.lean#L92) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 9 条 · 义务](行为规范001.lean#L224) · [第 10 条 · 义务](行为规范001.lean#L228) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 12 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L44) · [14](临汾市文明行为促进条例.lean#L11) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 16 条 · 义务](行为规范001.lean#L232) · [第 17 条 · 义务](行为规范001.lean#L236) · [第 18 条 · 义务与禁止](条文补录601.lean#L183) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 20 条 · 义务与禁止](条文补录601.lean#L196) · [第 21 条 · 义务](行为规范001.lean#L240) · [第 22 条 · 义务](行为规范001.lean#L244) · [第 23 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [24](临汾市文明行为促进条例.lean#L46) · [第 25 条 · 并列义务](条文补录401.lean#L210) · [第 26 条 · 按项核对政策支持](条文补录9301.lean#L97) · [第 27 条 · 按项核对政策支持](条文补录9301.lean#L114) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [29](临汾市文明行为促进条例.lean#L79) · [第 30 条 · 条件义务](条文补录401.lean#L223) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 34 条 · 鼓励事项](条文补录1501.lean#L96) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 36 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 37 条 · 加强工作](条文补录1701.lean#L64) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 39 条 · 组织开展活动](条文补录1701.lean#L77) · [第 40 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 41 条 · 鼓励事项](条文补录1501.lean#L110) · [第 42 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 43 条 · 责任转致核对](条文补录3301.lean#L124) · [第 44 条 · 任一情形](条文补录001.lean#L496) · [第 45 条 · 任一情形](条文补录001.lean#L512) · [第 46 条 · 罚款区间](数值规则.lean#L92) · [第 47 条 · 罚款上限](条文补录101.lean#L125) · [第 48 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 51 条 · 何时开始施行](条文补录14201.lean#L101) |
| [临汾市文物建筑消防安全管理条例](原文/临汾市文物建筑消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 村居委员会职责](条文补录701.lean#L105) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 8 条 · 社会公开](条文补录1201.lean#L156) · [第 9 条 · 层级职责核对](条文补录4701.lean#L163) · [第 10 条 · 直接负责事项](条文补录801.lean#L116) · [第 11 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 12 条 · 义务](行为规范001.lean#L46) · [第 13 条 · 办理管理主体](条文补录2201.lean#L103) · [14](临汾市文物建筑消防安全管理条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L50) · [16](临汾市文物建筑消防安全管理条例.lean#L61) · [第 17 条 · 义务](行为规范001.lean#L54) · [第 18 条 · 义务](行为规范001.lean#L58) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 20 条 · 义务](行为规范001.lean#L62) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 22 条 · 单项禁止记录核对](条文补录14803.lean#L12) · [第 23 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [24](临汾市文物建筑消防安全管理条例.lean#L81) · [第 25 条 · 分项义务](条文补录301.lean#L256) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 28 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 31 条 · 并列时效核对](条文补录2301.lean#L68) · [第 32 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 33 条 · 分项义务](条文补录301.lean#L278) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 36 条 · 办理管理主体](条文补录2201.lean#L116) · [第 37 条 · 义务](行为规范001.lean#L66) · [第 38 条 · 职责分工事项](条文补录801.lean#L131) · [第 39 条 · 义务](行为规范001.lean#L70) · [第 40 条 · 义务](行为规范001.lean#L74) · [第 41 条 · 鼓励事项](条文补录1501.lean#L124) · [第 42 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 43 条 · 义务](行为规范001.lean#L78) · [第 44 条 · 前件和对应事项之事后办理](条文补录19501.lean#L44) · [第 45 条 · 责任转致核对](条文补录3301.lean#L138) · [第 46 条 · 罚款上限](条文补录101.lean#L136) · [47](临汾市文物建筑消防安全管理条例.lean#L30) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 49 条 · 何时开始施行](条文补录14401.lean#L14) |
| [临汾市旅游资源保护和开发办法](原文/临汾市旅游资源保护和开发办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4) | 31 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 2 条 · 地域和事项](条文补录301.lean#L303) · [3](临汾市旅游资源保护和开发办法.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 9 条 · 鼓励事项](条文补录1501.lean#L138) · [第 10 条 · 规划方案核对](条文补录1401.lean#L130) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 12 条 · 征求职责核对](条文补录2801.lean#L104) · [第 13 条 · 分句条件禁止](条文补录601.lean#L209) · [第 14 条 · 征求职责核对](条文补录2801.lean#L117) · [第 15 条 · 报告报送要求](条文补录2401.lean#L63) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 17 条 · 规划方案核对](条文补录1401.lean#L143) · [第 18 条 · 期限余量](数值规则.lean#L105) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 21 条 · 并列原则核对](条文补录1401.lean#L156) · [第 22 条 · 并列义务](条文补录401.lean#L236) · [23](临汾市旅游资源保护和开发办法.lean#L29) · [第 24 条 · 标准规范核对](条文补录1401.lean#L169) · [第 25 条 · 权利和权利分句分别核对](条文补录10301.lean#L28) · [第 26 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 27 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 29 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 31 条 · 何时开始施行](条文补录14201.lean#L115) |
| [临汾市晋西太德塬生态保护条例](原文/临汾市晋西太德塬生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 释义及其明列示例核对](条文补录9201.lean#L56) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 4 条 · 制度建设动作核对](条文补录7201.lean#L86) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 7 条 · 义务](行为规范001.lean#L251) · [第 8 条 · 条件禁止](条文补录401.lean#L249) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 10 条 · 禁止行为明示修饰语核对](条文补录14815.lean#L12) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 12 条 · 明示途径核对](条文补录2701.lean#L51) · [第 13 条 · 并列两项任务](条文补录1101.lean#L156) · [第 14 条 · 条件义务](条文补录401.lean#L262) · [第 15 条 · 办理管理主体](条文补录2201.lean#L129) · [第 16 条 · 并列两项任务](条文补录1101.lean#L169) · [第 17 条 · 义务](行为规范001.lean#L255) · [第 18 条 · 并列两项任务](条文补录1101.lean#L182) · [第 19 条 · 并列三项任务](条文补录1101.lean#L195) · [第 20 条 · 加强工作](条文补录1701.lean#L103) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 22 条 · 并列三项任务](条文补录1101.lean#L208) · [第 23 条 · 义务](行为规范001.lean#L259) · [24](临汾市晋西太德塬生态保护条例.lean#L11) · [第 25 条 · 并列两项任务](条文补录1101.lean#L221) · [第 26 条 · 义务](行为规范001.lean#L263) · [第 27 条 · 并列两项任务](条文补录1101.lean#L234) · [第 28 条 · 义务](行为规范001.lean#L267) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 30 条 · 义务](行为规范001.lean#L271) · [第 31 条 · 办理程度核对](条文补录2501.lean#L78) · [第 32 条 · 义务](行为规范001.lean#L275) · [第 33 条 · 义务](行为规范001.lean#L279) · [第 34 条 · 推进职责核对](条文补录2801.lean#L130) · [第 35 条 · 并列四项任务](条文补录1101.lean#L247) · [第 36 条 · 层级履行核对](条文补录4701.lean#L178) · [第 37 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 38 条 · 义务](行为规范001.lean#L283) · [第 39 条 · 义务](行为规范001.lean#L287) · [40](临汾市晋西太德塬生态保护条例.lean#L39) · [第 41 条 · 义务](行为规范001.lean#L291) · [第 42 条 · 义务](行为规范001.lean#L295) · [第 43 条 · 周期办理](条文补录1201.lean#L169) · [第 44 条 · 公示公开要求](条文补录2401.lean#L76) · [第 45 条 · 加强工作](条文补录1701.lean#L116) · [第 46 条 · 表彰奖励适用对象核对](条文补录4801.lean#L27) · [第 47 条 · 责任转致核对](条文补录3301.lean#L152) · [第 48 条 · 罚款上限](条文补录101.lean#L147) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 50 条 · 何时开始施行](条文补录001.lean#L528) |
| [临汾市海绵城市建设管理条例](原文/临汾市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域边界与适用事项比对](条文补录14817.lean#L26) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L302) · [第 6 条 · 分工和事项分别核对](条文补录14806.lean#L10) · [第 7 条 · 义务中的两个备选分支](条文补录14812.lean#L12) · [第 8 条 · 机构身份与应办事项记录](条文补录14811.lean#L82) · [第 9 条 · 适用语境与履行义务](条文补录14818.lean#L62) · [第 10 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 11 条 · 适用语境与履行义务](条文补录14818.lean#L79) · [第 12 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 13 条 · 适用语境与履行义务](条文补录14818.lean#L96) · [第 14 条 · 指定主体实际经办的核对](条文补录14810.lean#L10) · [第 15 条 · 机构身份与应办事项记录](条文补录14811.lean#L100) · [16](临汾市海绵城市建设管理条例.lean#L11) · [17](临汾市海绵城市建设管理条例.lean#L34) · [第 18 条 · 义务](行为规范001.lean#L306) · [第 19 条 · 义务](行为规范001.lean#L310) · [第 20 条 · 义务](行为规范001.lean#L314) · [第 21 条 · 义务](行为规范001.lean#L318) · [第 22 条 · 义务履行逐份记录核对](条文补录14816.lean#L12) · [第 23 条 · 机构身份与应办事项记录](条文补录14811.lean#L118) · [第 24 条 · 义务](行为规范001.lean#L322) · [第 25 条 · 机构身份与应办事项记录](条文补录14811.lean#L136) · [第 26 条 · 处理依据转引核对](条文补录14805.lean#L47) · [第 27 条 · 完整前件与适用依据分支](条文补录14804.lean#L11) · [第 28 条 · 处分对象及认定核对](条文补录14805.lean#L65) · [第 29 条 · 何时开始施行](条文补录001.lean#L541) |
| [临汾市燃煤污染防治规定](原文/临汾市燃煤污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L319) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 8 条 · 义务](行为规范001.lean#L329) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 10 条 · 明示途径核对](条文补录2701.lean#L64) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 12 条 · 义务](行为规范001.lean#L333) · [第 13 条 · 义务](行为规范001.lean#L337) · [第 14 条 · 条件义务](条文补录401.lean#L275) · [15](临汾市燃煤污染防治规定.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L341) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 18 条 · 明示途径核对](条文补录2701.lean#L77) · [第 19 条 · 并列三项任务](条文补录1101.lean#L260) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 21 条 · 加强工作](条文补录1701.lean#L129) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [23](临汾市燃煤污染防治规定.lean#L33) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 26 条 · 并列行为核对](条文补录2301.lean#L82) · [第 27 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 28 条 · 罚款区间](数值规则.lean#L119) · [第 29 条 · 罚款区间](条文补录001.lean#L554) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 33 条 · 何时开始施行](条文补录14201.lean#L129) |
| [临汾市电动自行车管理条例](原文/临汾市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L335) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 6 条 · 义务](行为规范001.lean#L348) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 8 条 · 社会公开](条文补录1201.lean#L182) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 10 条 · 分项义务](条文补录301.lean#L352) · [第 11 条 · 分项义务](条文补录301.lean#L372) · [第 12 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 13 条 · 并列行为核对](条文补录2301.lean#L96) · [第 14 条 · 鼓励事项](条文补录1501.lean#L152) · [第 15 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 16 条 · 日数余量](条文补录001.lean#L567) · [第 17 条 · 分句条件义务](条文补录601.lean#L222) · [第 18 条 · 禁止行为](条文补录001.lean#L583) · [第 19 条 · 日数余量](条文补录001.lean#L600) · [第 20 条 · 期限余量](数值规则.lean#L132) · [第 21 条 · 列举情形之一](条文补录301.lean#L391) · [第 22 条 · 义务](行为规范001.lean#L352) · [第 23 条 · 年满周岁](条文补录101.lean#L158) · [第 24 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 25 条 · 年满周岁](条文补录101.lean#L169) · [26](临汾市电动自行车管理条例.lean#L11) · [第 27 条 · 禁止行为](条文补录001.lean#L614) · [第 28 条 · 条件下的两项禁止](条文补录601.lean#L235) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 30 条 · 条件义务](条文补录401.lean#L288) · [第 31 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 32 条 · 分项禁止](条文补录301.lean#L410) · [33](临汾市电动自行车管理条例.lean#L54) · [第 34 条 · 鼓励事项](条文补录1501.lean#L166) · [第 35 条 · 义务](行为规范001.lean#L356) · [第 36 条 · 责任转致核对](条文补录3301.lean#L166) · [37](临汾市电动自行车管理条例.lean#L32) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 40 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L63) · [第 41 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 42 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 44 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 45 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 47 条 · 何时开始施行](条文补录001.lean#L631) |
| [临汾市禁止燃放烟花爆竹规定](原文/临汾市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d0f1b703e) | 16 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L42) · [2](临汾市禁止燃放烟花爆竹规定.lean#L68) · [第 3 条 · 地域和事项](条文补录301.lean#L432) · [4](临汾市禁止燃放烟花爆竹规定.lean#L83) · [5](临汾市禁止燃放烟花爆竹规定.lean#L98) · [6](临汾市禁止燃放烟花爆竹规定.lean#L129) · [7](临汾市禁止燃放烟花爆竹规定.lean#L142) · [8](临汾市禁止燃放烟花爆竹规定.lean#L11) · [9](临汾市禁止燃放烟花爆竹规定.lean#L35) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 11 条 · 分句明示条件·完整前件与行权分支](条文补录16101.lean#L28) · [第 12 条 · 责任转致核对](条文补录3301.lean#L180) · [第 13 条 · 罚款区间](数值规则.lean#L145) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 15 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 16 条 · 何时开始施行](条文补录14401.lean#L28) |
| [临汾市红色文化资源保护传承条例](原文/临汾市红色文化资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L131) · [第 6 条 · 职责分工事项](条文补录801.lean#L191) · [第 7 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 9 条 · 层级履行核对](条文补录4701.lean#L193) · [第 10 条 · 普遍禁止](条文补录701.lean#L144) · [11](临汾市红色文化资源保护传承条例.lean#L65) · [第 12 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L113) · [13](临汾市红色文化资源保护传承条例.lean#L11) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 15 条 · 分项义务](条文补录301.lean#L448) · [第 16 条 · 并列原则核对](条文补录1401.lean#L182) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L68) · [18](临汾市红色文化资源保护传承条例.lean#L38) · [第 19 条 · 鼓励事项](条文补录1501.lean#L180) · [第 20 条 · 条件义务](条文补录401.lean#L301) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 22 条 · 并列两项任务](条文补录1101.lean#L273) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 28 条 · 责任转致核对](条文补录3301.lean#L194) · [第 29 条 · 罚款区间](数值规则.lean#L159) · [第 30 条 · 罚款区间](条文补录001.lean#L644) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 32 条 · 何时开始施行](条文补录001.lean#L659) |
| [临汾市非物质文化遗产保护管理办法](原文/临汾市非物质文化遗产保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032) | 26 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 4 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 8 条 · 鼓励职责核对](条文补录2801.lean#L156) · [第 9 条 · 逐项分工核对](条文补录4301.lean#L76) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 12 条 · 办理程度核对](条文补录2501.lean#L104) · [第 13 条 · 层级履行核对](条文补录4701.lean#L208) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L124) · [15](临汾市非物质文化遗产保护管理办法.lean#L11) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [17](临汾市非物质文化遗产保护管理办法.lean#L31) · [第 18 条 · 实际情况和需要核对](条文补录7401.lean#L41) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 22 条 · 法律法规转致](条文补录1001.lean#L260) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 26 条 · 何时开始施行](条文补录001.lean#L672) |
| [临汾市饮用水水源保护条例](原文/临汾市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [2](临汾市饮用水水源保护条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L195) · [4](临汾市饮用水水源保护条例.lean#L34) · [第 5 条 · 机构身份与职责记录](条文补录14811.lean#L154) · [第 6 条 · 村居委员会职责](条文补录701.lean#L157) · [第 7 条 · 并列三项任务](条文补录1101.lean#L286) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 组织活动](条文补录1701.lean#L142) · [第 10 条 · 层级履行核对](条文补录4701.lean#L223) · [第 11 条 · 制定编制主体](条文补录2201.lean#L142) · [12](临汾市饮用水水源保护条例.lean#L50) · [第 13 条 · 制定编制主体](条文补录2201.lean#L155) · [第 14 条 · 普遍禁止](条文补录701.lean#L170) · [第 15 条 · 并列两项任务](条文补录1101.lean#L299) · [第 16 条 · 并列义务](条文补录401.lean#L314) · [第 17 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 20 条 · 逐项禁令核对](条文补录4301.lean#L92) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 22 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [23](临汾市饮用水水源保护条例.lean#L65) · [第 24 条 · 并列依据核对](条文补录2301.lean#L110) · [第 25 条 · 必经手续要求](条文补录3501.lean#L13) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 28 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 29 条 · 阶段义务](条文补录501.lean#L41) · [第 30 条 · 并列两项任务](条文补录1101.lean#L312) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 32 条 · 层级履行核对](条文补录4701.lean#L238) · [第 33 条 · 阶段义务](条文补录501.lean#L54) · [第 34 条 · 县级以上职责](条文补录701.lean#L183) · [第 35 条 · 并列两项任务](条文补录1101.lean#L325) · [第 36 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 38 条 · 责任转致核对](条文补录3301.lean#L208) · [第 39 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 40 条 · 何时开始施行](条文补录14201.lean#L143) |
