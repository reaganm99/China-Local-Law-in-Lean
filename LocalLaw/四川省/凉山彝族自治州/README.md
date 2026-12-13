# 凉山彝族自治州地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 468 / 468 个可计条号，其中 459 条涉及具体规则，另有 9 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [凉山彝族自治州中医药保护条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38)

索引公布日 2022-12-07，施行日 2023-02-01。

> 第四条　自治州、县（市）人民政府应当为中医药保护发展提供政策支持和条件保障，将中医药保护发展纳入国民经济和社会发展规划，完善中医药保护发展领导机制，协调解决中医药保护发展中的问题。设立中医药发展专项资金，用于中医药事业传承、创新、发展。

[第 4 条 · 专项资金用途 · 查看 Lean 形式化](凉山彝族自治州中医药保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项资金用途。以枚举表示支出用途，传承、创新、发展皆属专项资金所列用途。 -/
inductive FundPurpose where
  | preservation | innovation | development | unrelated
  deriving DecidableEq

def coveredFundPurpose : FundPurpose → Bool
  | .preservation | .innovation | .development => true
  | .unrelated => false

theorem preservationIsCovered : coveredFundPurpose .preservation = true := rfl

example : coveredFundPurpose .innovation = true := rfl
example : coveredFundPurpose .unrelated = false := rfl
```

</details>

> 第十九条　合并、撤销政府举办的中医医疗机构或者改变其性质的，应当征求上一级人民政府中医药主管部门意见，并向省人民政府中医药主管部门报告。

[第 19 条 · 政府举办机构调整手续 · 查看 Lean 形式化](凉山彝族自治州中医药保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府举办机构调整手续。政府举办的中医医疗机构发生合并、撤销或性质改变时，核对是否已征求上一级主管部门意见并向省级主管部门报告。 -/
inductive InstitutionChange where
  | merge | close | changeNature | other

def changeProceduresMet (governmentRun : Bool) (change : InstitutionChange)
    (consultedNextLevel reportedToProvince : Bool) : Bool :=
  match change with
  | .merge | .close | .changeNature =>
    !governmentRun || (consultedNextLevel && reportedToProvince)
  | .other => true

theorem reportAloneInsufficientForClosure :
    changeProceduresMet true .close false true = false := rfl

example : changeProceduresMet true .merge true true = true := rfl
example : changeProceduresMet true .changeNature true false = false := rfl
```

</details>

### [凉山彝族自治州优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51)

索引公布日 2025-09-30，施行日 2025-11-01。

> 第十四条　自治州、县（市）人民政府及其有关部门不得向市场主体作出违法违规的优惠政策承诺。
> 向市场主体依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对市场主体因此受到的损失予以补偿。

[第 14 条 · 依法作出的承诺和依法订立的合同因公共利益需要变更的程序 · 查看 Lean 形式化](凉山彝族自治州优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法作出的承诺和依法订立的合同因公共利益需要变更的程序。国家利益或社会公共利益所需变更须遵循法定权限和程序，并补偿由此造成的损失。 -/
def publicInterestChangeCompliant (nationalInterest socialPublicInterest lawfulAuthority lawfulProcedure sufferedLoss compensated : Bool) : Bool :=
  (nationalInterest || socialPublicInterest) && lawfulAuthority && lawfulProcedure &&
    (!sufferedLoss || compensated)

theorem lossRequiresCompensation (n s a p c : Bool)
    (h : publicInterestChangeCompliant n s a p true c = true) : c = true := by
  cases c <;> simp [publicInterestChangeCompliant] at h ⊢

example : publicInterestChangeCompliant false true true true true true = true := by decide
example : publicInterestChangeCompliant true false true true true false = false := by decide
```

</details>

> 第二十八条　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
> 在优化营商环境探索创新中出现失误偏差或者未能实现预期目标，但未违反法律、法规的强制性规定，符合国家、省、自治州发展改革方向，且勤勉尽责、未谋取私利的，可以予以免责或者减轻责任。

[第 28 条 · 优化营商环境探索创新失误偏差或未能实现预期目标的免责或减责条件 · 查看 Lean 形式化](凉山彝族自治州优化营商环境条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优化营商环境探索创新失误偏差或未能实现预期目标的免责或减责条件。同时满足未违反强制性规定、符合发展改革方向、勤勉尽责且未谋取私利时，可以免责或减轻责任。 -/
def explorationReliefAvailable (errorDeviation missedGoal violatedMandatoryRule
    meetsReformDirection diligent soughtPrivateGain : Bool) : Bool :=
  (errorDeviation || missedGoal) && !violatedMandatoryRule &&
    meetsReformDirection && diligent && !soughtPrivateGain

theorem privateGainDisqualifiesRelief (e m v r d : Bool) :
    explorationReliefAvailable e m v r d true = false := by
  simp [explorationReliefAvailable]

example : explorationReliefAvailable false true false true true false = true := by decide
example : explorationReliefAvailable true false true true true false = false := by decide
```

</details>

### [凉山彝族自治州城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第二十二条　经县（市）人民政府批准，街道办事处、镇人民政府可以在相关主管部门指导下设置早市、夜市、摊区、临时农副产品市场和便民服务点等。
> 临时摊点经营者应当在规定的地点、时间内经营，保持摊点场地整洁、有序，收市时应当将垃圾、污渍清理干净。
> 临时饮食摊点应当配置垃圾收集容器，采取铺设防渗漏垫等有效措施，防止油污、污水和垃圾污染地面。

[第 22 条 · 临时摊点与临时饮食摊点 · 查看 Lean 形式化](凉山彝族自治州城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时摊点与临时饮食摊点。临时摊点须按指定地点和时间经营、保持整洁有序，收市时清理垃圾污渍；饮食摊点另须设置垃圾容器并采取有效防污染措施。 -/
def stallComplies (place time orderly closing cleaned food container protection : Bool) : Bool :=
  place && time && orderly && (!closing || cleaned) && (!food || (container && protection))

theorem foodStallRequiresBothSafeguards (container protection : Bool) :
    stallComplies true true true true true true container protection =
      (container && protection) := by
  rfl

example : stallComplies true true true false false false false false = true := by decide
example : stallComplies true true true true true true true false = false := by decide
example : stallComplies true true true true false false false false = false := by decide
```

</details>

> 第四十五条　从事城市生活垃圾经营性清扫、收集、运输、处置的企业需停业、歇业的，应当提前半年向所在地县（市）住房城乡建设或者其他城市市容和环境卫生主管部门报告，经同意后方可停业或者歇业。

[第 45 条 · 城市生活垃圾经营性服务企业停业或歇业 · 查看 Lean 形式化](凉山彝族自治州城市市容和环境卫生管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市生活垃圾经营性服务企业停业或歇业。按向所在地主管部门报告的提前月数核查半年门槛，并核查主管部门是否同意。 -/
def suspensionConditions (monthsInAdvance : Nat) (localReport approved : Bool) : Prop :=
  6 ≤ monthsInAdvance ∧ localReport = true ∧ approved = true

theorem approvalRequiredAfterTimelyReport {months : Nat} (timely : 6 ≤ months) (approved : Bool) :
    suspensionConditions months true approved ↔ approved = true := by
  constructor
  · intro conditions
    exact conditions.2.2
  · intro consent
    exact ⟨timely, rfl, consent⟩

example : suspensionConditions 6 true true := by unfold suspensionConditions; decide
example : ¬ suspensionConditions 5 true true := by unfold suspensionConditions; decide
example : ¬ suspensionConditions 8 true false := by unfold suspensionConditions; decide
```

</details>

### [凉山彝族自治州安宁河流域保护条例](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75)

索引公布日 2023-09-28，施行日 2023-11-01。

> 第十九条　河道采砂应当依法取得安宁河流域县级以上地方人民政府水行政主管部门的许可。
> 安宁河流域县级以上地方人民政府依法划定禁止采砂区和禁止采砂期并由同级人民政府水行政主管部门定期公告，禁止在安宁河流域禁止采砂区和禁止采砂期从事采砂活动。

[第 19 条 · 安宁河流域河道采砂 · 查看 Lean 形式化](凉山彝族自治州安宁河流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安宁河流域河道采砂。抽象许可、禁采区和禁采期三项限制。 -/
def satisfiesExtractionRestrictions
    (licensed inClosedArea inClosedSeason : Bool) : Bool :=
  licensed && !inClosedArea && !inClosedSeason

theorem closedSeasonBarsLicensedExtraction (inClosedArea : Bool) :
    satisfiesExtractionRestrictions true inClosedArea true = false := by
  cases inClosedArea <;> rfl

example : satisfiesExtractionRestrictions true false false = true := rfl
example : satisfiesExtractionRestrictions true true false = false := rfl
example : satisfiesExtractionRestrictions false false false = false := rfl
```

</details>

> 第二十一条　安宁河流域禁止下列行为：
> （一）在河道管理范围内修建围堤、阻水渠道、阻水道路；建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动；种植高杆农作物、芦苇、杞柳、荻柴和树木（堤防防护林除外）；设置拦河渔具；堆放、倾倒、掩埋、弃置、处理固体废物、畜禽污染物或者其他污染物；
> （二）在堤防和护堤地，建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动；
> （三）向水体排放油类、酸液、碱液、剧毒废液或者排放、倾倒工业废渣、垃圾等废弃物；
> （四）向河道内丢弃农药、农药包装物、秸秆、农膜等农业废弃物；
> （五）在河道内清洗装贮过油类或者有毒污染物的车辆、容器、包装物；
> （六）使用禁用的农药；
> （七）在养殖业中使用禁用的药品和其他化合物，或者将人用药品用于动物；
> （八）法律、法规禁止的其他行为。

[第 21 条 · 流域内河道及水体的部分禁止行为 · 查看 Lean 形式化](凉山彝族自治州安宁河流域保护条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流域内河道及水体的部分禁止行为。安宁河流域内禁止在河道管理范围内倾倒固体废物、在堤防和护堤地建房、向水体排放油类、向河道弃置农业废弃物以及使用禁用农药 -/
inductive RiverActivity where
  | solidWasteDisposal | houseBuilding | oilDischarge | agriculturalWasteDisposal | bannedPesticideUse

inductive RiverLocation where
  | managedChannel | channel | leveeOrProtectedLand | waterBody | otherBasinLand

def bannedRiverActivity (insideBasin : Bool) (location : RiverLocation) (activity : RiverActivity) : Bool :=
  insideBasin && match location, activity with
  | .managedChannel, .solidWasteDisposal | .channel, .solidWasteDisposal => true
  | .leveeOrProtectedLand, .houseBuilding => true
  | .waterBody, .oilDischarge => true
  | .channel, .agriculturalWasteDisposal => true
  | _, .bannedPesticideUse => true
  | _, _ => false

theorem bannedRiverActivityBoundary : bannedRiverActivity true .leveeOrProtectedLand .houseBuilding = true ∧ bannedRiverActivity true .otherBasinLand .houseBuilding = false := by decide

example : bannedRiverActivity true .waterBody .oilDischarge = true := by decide
example : bannedRiverActivity false .managedChannel .solidWasteDisposal = false := by decide
```

</details>

> 第三十七条　安宁河流域县级以上地方人民政府应当将地质灾害防治工作纳入国民经济和社会发展规划，保障地质灾害防治经费。
> 在安宁河流域地质灾害易发区内进行工程建设，应当在可行性研究阶段进行地质灾害危险性评估，并将评估结果作为可行性研究报告的组成部分；可行性研究报告未包含地质灾害危险性评估结果的，不得批准其可行性研究报告。

[第 37 条 · 安宁河流域地质灾害易发区的工程建设可行性研究报告 · 查看 Lean 形式化](凉山彝族自治州安宁河流域保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安宁河流域地质灾害易发区的工程建设可行性研究报告。报告审批受易发区内工程报告是否包含地质灾害危险性评估结果的限制。 -/
def approvalBarredByMissingAssessment
    (inHazardProneArea includesAssessmentResults : Bool) : Bool :=
  inHazardProneArea && !includesAssessmentResults

theorem missingAssessmentBarsApproval (includesAssessmentResults : Bool) :
    approvalBarredByMissingAssessment true includesAssessmentResults =
      !includesAssessmentResults := by
  cases includesAssessmentResults <;> rfl

example : approvalBarredByMissingAssessment true false = true := rfl
example : approvalBarredByMissingAssessment true true = false := rfl
example : approvalBarredByMissingAssessment false false = false := rfl
```

</details>

### [凉山彝族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第十八条　弘扬见义勇为精神，鼓励和支持公民参与与自身能力相适应的见义勇为。按照相关规定表彰和奖励见义勇为人员，保护其合法权益，为其提供法律援助。
> 因见义勇为受到人身伤害，确有困难需要救助的，应当按照有关规定给予救助。

[第 18 条 · 第二款见义勇为救助 · 查看 Lean 形式化](凉山彝族自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款见义勇为救助。见义勇为导致人身伤害且确有困难需要救助时，按有关规定给予救助 -/
def braveActAid (injuredFromBraveAct needsAidDueToHardship : Bool) : Bool :=
  injuredFromBraveAct && needsAidDueToHardship

theorem aid_requires_injury_from_brave_act (hardship : Bool) :
    braveActAid false hardship = false := rfl

example : braveActAid true true = true := rfl
example : braveActAid true false = false := rfl
```

</details>

> 第十九条　自治州、县（市）人民政府有关部门应当建立不文明行为举报、投诉、查处制度，公布投诉举报电话、信箱等，及时受理、查处不文明行为。对举报人、投诉人的身份信息等应当予以保密。
> 任何单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻，对不履行文明行为促进工作职责或者不听劝阻的情况可以向有关部门投诉、举报。

[第 19 条 · 第二款投诉举报 · 查看 Lean 形式化](凉山彝族自治州文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款投诉举报。未履行文明行为促进工作职责或不听劝阻时，可以向有关部门投诉、举报 -/
def mayComplain (failedDuty ignoredDiscouragement : Bool) : Bool :=
  failedDuty || ignoredDiscouragement

theorem duty_failure_suffices_for_complaint (ignoredDiscouragement : Bool) :
    mayComplain true ignoredDiscouragement = true := rfl

example : mayComplain false true = true := rfl
example : mayComplain false false = false := rfl
```

</details>

### [凉山彝族自治州森林草原防灭火条例](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b3408dbb24b3)

索引公布日 2021-01-28，施行日 2021-02-01。

> 第一条　为了科学预防和扑救森林草原火灾，保障人民生命财产安全，保护森林草原资源，维护生态安全，根据《中华人民共和国森林法》《中华人民共和国草原法》《中华人民共和国消防法》等有关法律法规，结合凉山彝族自治州（以下简称自治州）实际，制定本条例。

[第 1 条 · 立法目的中列举的保护目标 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中列举的保护目标。人民生命财产安全、森林草原资源及生态安全均为列明的保护目标 -/
def coversStatedProtectivePurposes (protectPeopleAndProperty protectForestAndGrassResources protectEcologicalSecurity : Bool) : Bool := protectPeopleAndProperty && protectForestAndGrassResources && protectEcologicalSecurity

theorem coversStatedProtectivePurposesRequiresProtectEcologicalSecurity (x : Bool) :
    coversStatedProtectivePurposes true true x = x := by
  simp [coversStatedProtectivePurposes]

example : coversStatedProtectivePurposes true true true = true := by decide
example : coversStatedProtectivePurposes true true false = false := by decide
```

</details>

> 第二条　本条例适用于自治州行政区域内的森林、林木、林地、草原及草地火灾的预防、扑救和处置。

[第 2 条 · 地域、对象和事项适用范围 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域、对象和事项适用范围。适用于自治州内森林、林木、林地、草原及草地火灾预防、扑救或处置 -/
def withinFireRegulation (insidePrefecture listedLandOrVegetation preventionSuppressionOrDisposal : Bool) : Bool := insidePrefecture && listedLandOrVegetation && preventionSuppressionOrDisposal

theorem withinFireRegulationRequiresPreventionSuppressionOrDisposal (x : Bool) :
    withinFireRegulation true true x = x := by
  simp [withinFireRegulation]

example : withinFireRegulation true true true = true := by decide
example : withinFireRegulation true true false = false := by decide
```

</details>

> 第三条　森林草原防灭火工作坚持人民至上、生命至上、预防为主、防灭结合、科学扑救、安全第一的方针，坚持政府领导、部门协作、分级负责、分级响应、属地管理、社会参与的原则。

[第 3 条 · 森林草原防灭火工作的组织原则 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林草原防灭火工作的组织原则。实行政府领导、部门协作、分级负责、分级响应、属地管理和社会参与 -/
def implementsGovernancePrinciples (governmentLeadership departmentalCooperation tieredResponsibility tieredResponse territorialManagement socialParticipation : Bool) : Bool := governmentLeadership && departmentalCooperation && tieredResponsibility && tieredResponse && territorialManagement && socialParticipation

theorem implementsGovernancePrinciplesRequiresSocialParticipation (x : Bool) :
    implementsGovernancePrinciples true true true true true x = x := by
  simp [implementsGovernancePrinciples]

example : implementsGovernancePrinciples true true true true true true = true := by decide
example : implementsGovernancePrinciples true true true true true false = false := by decide
```

</details>

> 第四条　森林草原防灭火工作实行自治州、县（市）、乡（镇）人民政府行政首长负责制。推行林长制，组织落实森林草原防灭火责任和措施。分级落实管护责任，逐级签订森林草原防灭火责任书，纳入目标考核管理。

[第 4 条 · 行政领导和管护责任安排 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政领导和管护责任安排。州县乡实行行政首长负责制，推行林长制，分级落实管护、逐级签订责任书并纳入目标考核 -/
def implementsResponsibilitySystem (chiefExecutiveResponsibility forestChiefSystem tieredStewardship signedResponsibilityDocuments includedInPerformanceAssessment : Bool) : Bool := chiefExecutiveResponsibility && forestChiefSystem && tieredStewardship && signedResponsibilityDocuments && includedInPerformanceAssessment

theorem implementsResponsibilitySystemRequiresIncludedInPerformanceAssessment (x : Bool) :
    implementsResponsibilitySystem true true true true x = x := by
  simp [implementsResponsibilitySystem]

example : implementsResponsibilitySystem true true true true true = true := by decide
example : implementsResponsibilitySystem true true true true false = false := by decide
```

</details>

> 第五条　自治州、县（市）人民政府应当将森林草原防灭火基础设施建设纳入国民经济和社会发展规划及年度工作计划，将森林草原火灾预防、扑救、装备和队伍建设等防灭火经费列入本级预算。
> 自治州、县（市）人民政府应当利用地理信息技术、大数据、智能识别监控等现代科技手段，加强森林草原防灭火实用技术推广应用，实现人防、物防和技防相结合。结合实际，建立森林草原防灭火社会投入机制。

[第 5 条 · 自治州、县（市）人民政府的规划和预算义务 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州、县（市）人民政府的规划和预算义务。防灭火基础设施建设须同时纳入发展规划和年度工作计划，所列经费须列入本级预算。 -/
def article5PlanningAndBudget (developmentPlan annualPlan localBudget : Bool) : Prop :=
  developmentPlan = true ∧ annualPlan = true ∧ localBudget = true

theorem article5_planning_and_budget (developmentPlan annualPlan localBudget : Bool) :
    article5PlanningAndBudget developmentPlan annualPlan localBudget ↔
      (developmentPlan && annualPlan && localBudget) = true := by
  cases developmentPlan <;> cases annualPlan <;> cases localBudget <;>
    simp [article5PlanningAndBudget]

example : article5PlanningAndBudget true true true := by
  unfold article5PlanningAndBudget
  decide

example : ¬ article5PlanningAndBudget true false true := by
  unfold article5PlanningAndBudget
  decide
```

</details>

> 第六条　森林草原防灭火工作涉及两个以上行政区域的，县（市）、乡（镇）人民政府应当建立森林草原防灭火联防机制，划定联防区域，明确联防职责，实行信息共享，制定联防措施。

[第 6 条 · 跨行政区域联防 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨行政区域联防。涉及至少两个行政区域时，县市及乡镇政府应建立联防机制、划定区域、明确职责、共享信息并制定联防措施 -/
def crossAreaCoordination (areas : Nat) (countyOrTownship : Bool) : Bool :=
  countyOrTownship && decide (2 ≤ areas)

def jointDefenseArrangements (mechanism region duties information measures : Bool) : Bool :=
  mechanism && region && duties && information && measures

theorem crossAreaCoordinationBoundary : crossAreaCoordination 2 true = true ∧ crossAreaCoordination 1 true = false := by decide

example : jointDefenseArrangements true true true true true = true := by decide
example : jointDefenseArrangements true true true false true = false := by decide
```

</details>

> 第七条　任何单位和个人有预防森林草原火灾、报告火情、提供火灾案件线索的义务。
> 县（市）人民政府应当建立有奖举报制度。
> 自治州、县（市）人民政府应当按照国家有关规定，对森林草原防灭火工作有突出贡献的单位和个人给予表彰或者奖励。

[第 7 条 · 自治州、县（市）人民政府对突出贡献的单位和个人的激励 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治州、县（市）人民政府对突出贡献的单位和个人的激励。存在突出贡献时，按国家有关规定以表彰或者奖励落实激励义务。 -/
def article7Recognition (outstandingContribution commended rewarded : Bool) : Prop :=
  outstandingContribution = true → commended = true ∨ rewarded = true

theorem article7_outstanding_contribution_requires_recognition (commended rewarded : Bool) :
    ¬ article7Recognition true commended rewarded ↔
      commended = false ∧ rewarded = false := by
  cases commended <;> cases rewarded <;>
    simp [article7Recognition]

example : article7Recognition true false true := by
  simp [article7Recognition]

example : ¬ article7Recognition true false false := by
  simp [article7Recognition]
```

</details>

> 第八条　自治州、县（市）人大常委会应当通过听取和审议专项工作报告等方式加强对同级人民政府森林草原防灭火工作的监督。自治州、县（市）、乡（镇）人民政府应当每年向本级人大或常委会报告森林草原防灭火工作情况。

[第 8 条 · 人大监督和政府年度报告 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人大监督和政府年度报告。州县人大常委会监督同级政府，州县乡政府每年向本级人大或常委会报告 -/
inductive LocalLevel where
  | prefecture | county | township
  deriving DecidableEq

def annualLegislativeReport (government legislature : LocalLevel) (year reportsFor : Nat) : Bool :=
  decide (government = legislature ∧ year = reportsFor)

def standingCommitteeSupervision (committee government : LocalLevel) : Bool :=
  decide (committee = government ∧ committee ≠ .township)

theorem annualLegislativeReportBoundary : annualLegislativeReport .township .township 2022 2022 = true ∧ standingCommitteeSupervision .township .township = false := by decide

example : standingCommitteeSupervision .county .county = true := by decide
example : annualLegislativeReport .county .prefecture 2022 2022 = false := by decide
```

</details>

> 第九条　自治州、县（市）人民政府应当设立森林草原防灭火指挥部，指挥部由本级人民政府、林业和草原主管部门、应急管理部门、公安部门、国家综合性消防救援队伍等成员单位组成，设指挥长、专职副指挥长。
> 指挥部根据本区域实际情况，负责科学规划建设防灭火基础设施，组建扑救力量并合理布防，储备火灾扑救装备物资，制定防灭火会商研判、信息联络、档案管理等制度，建立森林草原火灾扑救专家库，集中统一指挥、组织协调和督促指导森林草原防灭火工作。

[第 9 条 · 设立指挥部、领导岗位和工作制度 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设立指挥部、领导岗位和工作制度。州县政府应设指挥部，设指挥长、专职副指挥长并由指挥部履行统一指挥协调督导职责 -/
def establishesCommandBody (prefectureOrCounty commandEstablished commanderAppointed fullTimeDeputyAppointed unifiedCoordinationAndSupervision : Bool) : Bool := prefectureOrCounty && commandEstablished && commanderAppointed && fullTimeDeputyAppointed && unifiedCoordinationAndSupervision

theorem establishesCommandBodyRequiresUnifiedCoordinationAndSupervision (x : Bool) :
    establishesCommandBody true true true true x = x := by
  simp [establishesCommandBody]

example : establishesCommandBody true true true true true = true := by decide
example : establishesCommandBody true true true true false = false := by decide
```

</details>

> 第十条　自治州、县（市）人民政府林业和草原主管部门履行森林草原防火工作行业管理责任，具体负责森林草原火灾预防相关工作,指导开展防火巡护、火源管理、日常检查、宣传教育、防火设施建设和初期火情处置等。
> 自治州、县（市）人民政府应急管理部门负责地方综合性应急救援队伍建设管理，组织协调救援力量参与森林草原火灾应急处置和群众救助保障。综合指导森林草原火灾防控，开展森林草原火灾综合监测预警、组织指导协调森林草原火灾的扑救及应急救援。
> 自治州、县（市）人民政府公安部门负责火场警戒、交通疏导、治安维护、火案侦破等。
> 其他有关部门按照职责分工负责森林草原防灭火相关工作。

[第 10 条 · 州县有关部门职责分工 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L173)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州县有关部门职责分工。林草主管部门负责防火行业管理和预防指导，应急管理部门负责队伍管理和救援协调，公安部门负责治安维护和火案侦破 -/
inductive FireAgency where
  | forestry | emergency | police

inductive AgencyDuty where
  | preventionGuidance | responseCoordination | fireInvestigation

def assignedAgencyDuty : FireAgency → AgencyDuty → Bool
  | .forestry, .preventionGuidance => true
  | .emergency, .responseCoordination => true
  | .police, .fireInvestigation => true
  | _, _ => false

theorem assignedAgencyDutyBoundary : assignedAgencyDuty .forestry .preventionGuidance = true ∧ assignedAgencyDuty .forestry .responseCoordination = false := by decide

example : assignedAgencyDuty .emergency .responseCoordination = true := by decide
example : assignedAgencyDuty .police .preventionGuidance = false := by decide
```

</details>

> 第十一条　自治州、县（市）人民政府应当制定国家综合性消防救援队伍、地方专业扑火队伍、半专业扑火队伍联防、联训、联动工作机制，明确组织架构、联动程序、信息支撑、责任分工和综合保障，发挥扑火队伍整体作战效能。县（市）人民政府应当根据火险区划等级，确定地方专业扑火队伍规模。
> 县（市）人民政府应当为专业、半专业扑救队伍配备专业装备，保障经济待遇，购买人身意外伤害保险；可以为专业扑救人员办理社会保险；鼓励村（居）民委员会为群众扑救队伍人员购买人身意外伤害保险。

[第 11 条 · 县市队伍待遇和保险义务 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L198)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县市队伍待遇和保险义务。县市政府应当保障专业、半专业扑救队伍经济待遇并购买人身意外伤害保险 -/
def countyCrewPersonalProtections (countyGovernment professionalOrSemiProfessionalCrew economicBenefits accidentInsurance : Bool) : Bool := countyGovernment && professionalOrSemiProfessionalCrew && economicBenefits && accidentInsurance

theorem countyCrewPersonalProtectionsRequiresAccidentInsurance (x : Bool) :
    countyCrewPersonalProtections true true true x = x := by
  simp [countyCrewPersonalProtections]

example : countyCrewPersonalProtections true true true true = true := by decide
example : countyCrewPersonalProtections true true true false = false := by decide
```

</details>

> 第十二条　自治州、县（市）人民政府林业和草原主管部门的国有林草护林护草人员，负责辖区内国有林草管护及森林草原火灾预防、报告及初期处置等任务。

[第 12 条 · 国有林草护林护草人员职责 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L213)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有林草护林护草人员职责。州县林草主管部门的国有林草护林护草人员对辖区内国有林草负有管护及防火预防、报告和初期处置之责 -/
def stateOwnedStewardshipDuties (stateForestryOrGrasslandRanger insideJurisdiction stateOwnedForestOrGrassland : Bool) : Bool := stateForestryOrGrasslandRanger && insideJurisdiction && stateOwnedForestOrGrassland

theorem stateOwnedStewardshipDutiesRequiresStateOwnedForestOrGrassland (x : Bool) :
    stateOwnedStewardshipDuties true true x = x := by
  simp [stateOwnedStewardshipDuties]

example : stateOwnedStewardshipDuties true true true = true := by decide
example : stateOwnedStewardshipDuties true true false = false := by decide
```

</details>

> 第十三条　乡（镇）人民政府、街道办事处和自然保护区、风景名胜区、森林公园、林场等相关管理单位应当根据实际需要建立相应的森林草原防灭火队伍，与承担森林草原防灭火任务的村（居）民委员会组建的群众扑救队伍，共同负责森林草原火灾预防和初期火情处置。

[第 13 条 · 基层政府、街道及管理单位组建义务 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L227)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层政府、街道及管理单位组建义务。乡镇政府、街道办事处及列举的相关管理单位按照实际需要建立防灭火队伍 -/
def localCrewFormationRequired (coveredGovernmentOfficeOrManager actualNeedForCrew : Bool) : Bool := coveredGovernmentOfficeOrManager && actualNeedForCrew

theorem localCrewFormationRequiredRequiresActualNeedForCrew (x : Bool) :
    localCrewFormationRequired true x = x := by
  simp [localCrewFormationRequired]

example : localCrewFormationRequired true true = true := by decide
example : localCrewFormationRequired true false = false := by decide
```

</details>

> 第十四条　有森林草原防火任务的单位应当履行下列职责：
> （一）组织开展防灭火安全培训教育活动；
> （二）制定防火方案、火灾应急处置措施，建立防火责任制度，确定防火责任区、责任人、工作指标任务等；
> （三）组织开展防火工作检查、火源管理、隐患排查及整改，及时消除火灾隐患；
> （四）定期检查、维护防灭火基础设施、设备和宣传标志；
> （五）协助做好火灾扑救、后勤保障及灾后处置工作；
> （六）其他法律法规规定的职责。

[第 14 条 · 有防火任务单位的方案与责任制度职责 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L241)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有防火任务单位的方案与责任制度职责。有防火任务单位须制定防火方案及应急措施、建立责任制度并确定责任区、责任人和工作指标任务 -/
def unitFireManagementPlan (hasPreventionAssignment preventionPlan emergencyMeasures responsibilitySystem assignedArea responsiblePerson workTargets : Bool) : Bool := hasPreventionAssignment && preventionPlan && emergencyMeasures && responsibilitySystem && assignedArea && responsiblePerson && workTargets

theorem unitFireManagementPlanRequiresWorkTargets (x : Bool) :
    unitFireManagementPlan true true true true true true x = x := by
  simp [unitFireManagementPlan]

example : unitFireManagementPlan true true true true true true true = true := by decide
example : unitFireManagementPlan true true true true true true false = false := by decide
```

</details>

> 第十五条　自治州、县（市）人民政府林业和草原主管部门应当会同本级应急管理、发展改革、财政、交通运输等部门，根据上一级森林草原防火规划，结合本地实际编制森林草原防火规划，报本级人民政府批准后组织实施。
> 森林草原防火规划应当包括森林草原防火现状分析、防火目标、火险期、火险等级、火险区划、防火经费、基础设施、物资储备、扑救队伍、人员培训、宣传教育、预警监测、科技支撑、防火保障措施等方面的内容。

[第 15 条 · 林草主管部门规划的编制与实施 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L261)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林草主管部门规划的编制与实施。州县林草部门会同本级有关部门，以本地实际和上一级规划为编制依据，报本级政府批准后实施 -/
def preventionPlanImplementation (jointlyPrepared basedOnLocalCircumstances basedOnSuperiorPlan approvedBySameLevelGovernment : Bool) : Bool := jointlyPrepared && basedOnLocalCircumstances && basedOnSuperiorPlan && approvedBySameLevelGovernment

theorem preventionPlanImplementationRequiresApprovedBySameLevelGovernment (x : Bool) :
    preventionPlanImplementation true true true x = x := by
  simp [preventionPlanImplementation]

example : preventionPlanImplementation true true true true = true := by decide
example : preventionPlanImplementation true true true false = false := by decide
```

</details>

> 第十六条　自治州、县（市）人民政府应急管理部门应当结合当地实际编制森林草原火灾应急预案，报本级人民政府批准，并报上一级人民政府应急管理部门备案。
> 县（市）人民政府应当组织乡（镇）人民政府、有森林草原防灭火任务的街道办事处、林业草原经营管理单位和个人，根据森林草原火灾应急预案制定森林草原火灾应急处置办法。
> 森林草原火灾应急预案和森林草原火灾应急处置办法应当适时修订。
> 自治州、县（市）人民政府及有关部门应当每年组织森林草原火灾应急预案演练。

[第 16 条 · 州县应急预案批准及备案 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L276)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州县应急预案批准及备案。州县应急管理部门结合当地实际编制本级预案，报本级政府批准及上一级应急管理部门备案 -/
def emergencyPlanProcedure (responsibleEmergencyDepartment reflectsLocalCircumstances sameLevelApproval higherEmergencyDepartmentFiling : Bool) : Bool := responsibleEmergencyDepartment && reflectsLocalCircumstances && sameLevelApproval && higherEmergencyDepartmentFiling

theorem emergencyPlanProcedureRequiresHigherEmergencyDepartmentFiling (x : Bool) :
    emergencyPlanProcedure true true true x = x := by
  simp [emergencyPlanProcedure]

example : emergencyPlanProcedure true true true true = true := by decide
example : emergencyPlanProcedure true true true false = false := by decide
```

</details>

> 第十七条　每年1月1日至6月30日为全州森林防火期，其中，上年度10月1日至12月30日为全州森林防火前置期。11月20日至次年6月30日为全州草原防火期，1月10日至5月20日为全州森林草原高火险期。
> 县（市）人民政府可以结合本地实际延长森林草原防火期和高火险期，向社会公布，并报上一级人民政府和森林草原防灭火指挥部备案。森林防火前置期内相关职能部门应当明确防灭火责任、清除隐患、落实防控措施。高火险期内，自治州、县（市）人民政府应当发布禁火令，高火险区严禁一切野外用火；对可能引起森林草原火灾的居民生活用火应当严格管理。

[第 17 条 · 全州统一时段与延长期手续 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L293)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全州统一时段与延长期手续。核对森林防火期、森林防火前置期、跨年草原防火期和高火险期的起止边界，县市延长期须公布并向两个上级主体备案 -/
def forestryPreventionPeriod (monthDay : Nat) : Bool :=
  decide (101 ≤ monthDay ∧ monthDay ≤ 630)

def forestryPreparationPeriod (monthDay : Nat) : Bool :=
  decide (1001 ≤ monthDay ∧ monthDay ≤ 1230)

def grasslandPreventionPeriod (monthDay : Nat) : Bool :=
  decide (1120 ≤ monthDay ∨ (101 ≤ monthDay ∧ monthDay ≤ 630))

def highRiskPeriod (monthDay : Nat) : Bool :=
  decide (110 ≤ monthDay ∧ monthDay ≤ 520)

def countyExtensionProcedure (extension publicNotice governmentFiling commandFiling : Bool) : Bool :=
  extension && publicNotice && governmentFiling && commandFiling

theorem forestryPreventionPeriodBoundary : forestryPreventionPeriod 101 = true ∧ forestryPreventionPeriod 701 = false ∧ forestryPreparationPeriod 1230 = true ∧ forestryPreparationPeriod 1231 = false ∧ grasslandPreventionPeriod 1120 = true ∧ grasslandPreventionPeriod 1119 = false ∧ highRiskPeriod 520 = true ∧ highRiskPeriod 521 = false := by decide

example : grasslandPreventionPeriod 630 = true := by decide
example : countyExtensionProcedure true true true false = false := by decide
```

</details>

> 第十八条　县（市）人民政府应当根据本行政区域内森林草原资源分布状况、火灾发生规律及危险等级，将森林草原一定范围划定为防火区或者高火险区，并向社会公布。

[第 18 条 · 县市政府划区与公布 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L319)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县市政府划区与公布。县市以辖区资源分布、火灾发生规律及危险等级划定防火区或高火险区，并向社会公布 -/
def countyZoneDesignation (countyGovernment considersResourceDistribution considersFirePatterns considersRiskGrade publiclyAnnounced : Bool) : Bool := countyGovernment && considersResourceDistribution && considersFirePatterns && considersRiskGrade && publiclyAnnounced

theorem countyZoneDesignationRequiresPubliclyAnnounced (x : Bool) :
    countyZoneDesignation true true true true x = x := by
  simp [countyZoneDesignation]

example : countyZoneDesignation true true true true true = true := by decide
example : countyZoneDesignation true true true true false = false := by decide
```

</details>

> 第十九条　自治州、县（市）人民政府及其有关部门应当按照森林草原防火规划建设配备以下森林草原防灭火基础设施、设备：
> （一）火险预警、火情监测设施，森林草原防火预警监测系统；
> （二）输配电线路、应急通信设施、防火阻隔离系统、防灭火通道、生物隔离带、避雷设施等；
> （三）防火瞭望台、检查站、物资储备库、队伍营房、训练场等；
> （四）信息指挥、通讯、信息化视频监控、红外线探火、护林员智能管理等系统；
> （五）水池、水窖、储水罐、输水管网、取水点等蓄水输水设施；
> （六）无人机、交通运输工具、灭火机具、气象灾害防御设施、扑火队伍防护装备；
> （七）森林草原高火险区停机坪、航空消防设施；
> （八）其他应当建设配备的设施。

[第 19 条 · 政府及有关部门的规划落实责任 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L333)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府及有关部门的规划落实责任。州县人民政府及其有关部门应按照森林草原防火规划履行建设配备职责 -/
def plannedGovernmentProvision (prefectureCountyOrResponsibleDepartment provisionUnderFirePreventionPlan : Bool) : Bool := prefectureCountyOrResponsibleDepartment && provisionUnderFirePreventionPlan

theorem plannedGovernmentProvisionRequiresProvisionUnderFirePreventionPlan (x : Bool) :
    plannedGovernmentProvision true x = x := by
  simp [plannedGovernmentProvision]

example : plannedGovernmentProvision true true = true := by decide
example : plannedGovernmentProvision true false = false := by decide
```

</details>

> 第二十条　县（市）人民政府、乡（镇）人民政府、街道办事处应当按照属地管理划定责任区，确定责任单位和责任人，实行森林草原防火网格化管理，发挥森林草原防火群防群治作用。
> 县（市）人民政府应当对城镇、村落、厂矿、寺庙、重要设施周边可能造成重大风险的火灾隐患进行排查，清理林缘、路缘、房缘生活垃圾、枯立木、枯枝落叶、杂草、残留玻璃制品等可能造成火灾发生或者扩大的危险物品。

[第 20 条 · 防火责任区组建 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L355)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防火责任区组建。县市、乡镇政府及街道办按属地管理划定责任区，确定责任单位和人员并实行网格化管理 -/
def territorialPreventionAssignment (countyTownshipOrStreetOffice territorialArea responsibleUnit responsiblePerson gridManagement : Bool) : Bool := countyTownshipOrStreetOffice && territorialArea && responsibleUnit && responsiblePerson && gridManagement

theorem territorialPreventionAssignmentRequiresGridManagement (x : Bool) :
    territorialPreventionAssignment true true true true x = x := by
  simp [territorialPreventionAssignment]

example : territorialPreventionAssignment true true true true true = true := by decide
example : territorialPreventionAssignment true true true true false = false := by decide
```

</details>

> 第二十一条　自治州、县（市）、乡（镇）人民政府、街道办事处应当组织开展防灭火宣传教育，普及防火安全知识，提高公民的防火意识和自我保护能力：
> （一）每年12月为全州森林草原防灭火重点宣传月。宣传部门应当充分利用报刊、广播电视、政务微博、互联网等媒体媒介开展防灭火公益宣传；
> （二）防火期内执法单位应当及时向社会发布防火公益宣传信息；
> （三）学校每学期开学时应当对在校师生集中开展森林草原防灭火安全宣传教育；
> （四）交通运输经营者应当对其进入森林草原防火区的人员进行防灭火安全宣传教育，旅游景区管理机构应当向游客进行防灭火安全宣传教育；
> （五）有森林草原防灭火责任的其他单位，应当结合工作实际开展防灭火安全宣传。

[第 21 条 · 学校安全宣传时间、受众和重点宣传月 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L370)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校安全宣传时间、受众和重点宣传月。学校每学期开学应面向在校师生集中宣传教育，每年十二月为全州重点宣传月 -/
def schoolOpeningEducation (school startOfTerm currentStudentOrTeacher : Bool) : Bool :=
  school && startOfTerm && currentStudentOrTeacher

def keyPublicityMonth (month : Nat) : Bool := decide (month = 12)

theorem schoolOpeningEducationBoundary : keyPublicityMonth 12 = true ∧ keyPublicityMonth 11 = false := by decide

example : schoolOpeningEducation true true true = true := by decide
example : schoolOpeningEducation true false true = false := by decide
```

</details>

> 第二十二条　自治州、县（市）人民政府在规划建设防火阻隔系统时，应当与群众出行、产业发展、乡村旅游和输变电线路设施等项目共同实施。

[第 22 条 · 州县政府规划建设的项目协调义务 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L390)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州县政府规划建设的项目协调义务。州县政府规划建设防火阻隔系统时，与群众出行、产业发展、乡村旅游和输变电线路设施等项目共同实施 -/
def governmentCoordinatesProjects (prefectureOrCountyGovernment planningOrBuildingBarrierSystem carriedOutWithAssociatedProjects : Bool) : Bool := prefectureOrCountyGovernment && planningOrBuildingBarrierSystem && carriedOutWithAssociatedProjects

theorem governmentCoordinatesProjectsRequiresCarriedOutWithAssociatedProjects (x : Bool) :
    governmentCoordinatesProjects true true x = x := by
  simp [governmentCoordinatesProjects]

example : governmentCoordinatesProjects true true true = true := by decide
example : governmentCoordinatesProjects true true false = false := by decide
```

</details>

> 第二十三条　依法设立的临时性森林草原防火检查站，应当履行下列职责：
> （一）检查和登记进入防火区的车辆、人员；
> （二）开展森林草原防火知识宣传教育；
> （三）清查、阻止进入防火区人员携带火种和易燃、易爆物品；
> （四）禁止不符合防火安全要求的机动车辆进入防火区；
> （五）消除其他影响防火安全的隐患。
> 任何单位和个人应当配合检查。

[第 23 条 · 依法设立临时检查站的检查配合义务 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L404)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法设立临时检查站的检查配合义务。任何单位和个人均应配合依法设立临时防火检查站对进入防火区的车辆、人员所作的检查 -/
def checkpointCooperationDue (lawfullyEstablishedTemporaryStation enteringPreventionZone vehicleOrPersonUnderInspection : Bool) : Bool := lawfullyEstablishedTemporaryStation && enteringPreventionZone && vehicleOrPersonUnderInspection

theorem checkpointCooperationDueRequiresVehicleOrPersonUnderInspection (x : Bool) :
    checkpointCooperationDue true true x = x := by
  simp [checkpointCooperationDue]

example : checkpointCooperationDue true true true = true := by decide
example : checkpointCooperationDue true true false = false := by decide
```

</details>

> 第二十四条　县（市）森林草原防灭火指挥部应当按照计划烧除相关规程，组织林业和草原、应急管理、生态环境、气象等部门，强化可燃物治理，因地制宜、科学制定可燃物计划烧除方案。计划烧除方案经同级人民政府批准后组织实施。
> 不具备计划烧除条件的，应当开设防火隔离带或者采取人工割除等方法清除可燃物，消除火灾隐患。

[第 24 条 · 计划烧除方案的组织与审批 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L424)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划烧除方案的组织与审批。县市指挥部组织有关部门拟定方案，方案经同级人民政府批准后组织实施 -/
def approvedPlanImplementation (countyCommandOrganizesDepartments planPrepared approvedBySameLevelGovernment : Bool) : Bool := countyCommandOrganizesDepartments && planPrepared && approvedBySameLevelGovernment

theorem approvedPlanImplementationRequiresApprovedBySameLevelGovernment (x : Bool) :
    approvedPlanImplementation true true x = x := by
  simp [approvedPlanImplementation]

example : approvedPlanImplementation true true true = true := by decide
example : approvedPlanImplementation true true false = false := by decide
```

</details>

> 第二十五条　自治州、县（市）、乡（镇）人民政府应当鼓励社会力量以适当方式积极参与森林草原防火工作。优选有利于生态恢复、环境保护和高性价比的新技术工艺材料构筑森林草原区交通道路、机械设施设备停放等场所。

[第 25 条 · 州县乡政府鼓励社会力量参与 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L439)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州县乡政府鼓励社会力量参与。州县乡政府应当鼓励社会力量以适当方式参与森林草原防火工作 -/
def publicParticipationPromotion (prefectureCountyOrTownshipGovernment appropriateParticipationInPrevention : Bool) : Bool := prefectureCountyOrTownshipGovernment && appropriateParticipationInPrevention

theorem publicParticipationPromotionRequiresAppropriateParticipationInPrevention (x : Bool) :
    publicParticipationPromotion true x = x := by
  simp [publicParticipationPromotion]

example : publicParticipationPromotion true true = true := by decide
example : publicParticipationPromotion true false = false := by decide
```

</details>

> 第二十六条　乡（镇）人民政府和相关责任主体应当加强属地自主搬迁和林区草场放牧管理，明确责任，落实护林防火巡查工作。

[第 26 条 · 乡镇政府和相关责任主体的属地职责 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L453)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇政府和相关责任主体的属地职责。乡镇政府及相关责任主体加强属地自主搬迁和林区草场放牧管理，明确责任并落实护林防火巡查 -/
def territorialManagementDuties (townshipOrResponsibleParty managesLocalRelocation managesGrazing assignsResponsibility implementsPatrol : Bool) : Bool := townshipOrResponsibleParty && managesLocalRelocation && managesGrazing && assignsResponsibility && implementsPatrol

theorem territorialManagementDutiesRequiresImplementsPatrol (x : Bool) :
    territorialManagementDuties true true true true x = x := by
  simp [territorialManagementDuties]

example : territorialManagementDuties true true true true true = true := by decide
example : territorialManagementDuties true true true true false = false := by decide
```

</details>

> 第二十七条　林草场管护区、森林草原经营单位和个人应当划定防火责任区，确定防火责任人责任。
> 旅游区、公园、景区由开发单位负责开发范围内的森林草原防火工作。
> 位于林区和牧区的开发区、工业区、工程建设区等，应当按照管理建设责任制，承担相关森林草原防火责任。

[第 27 条 · 经营管理和开发主体的防火责任 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L467)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营管理和开发主体的防火责任。经营管理主体划定责任区并确定防火责任人，旅游区、公园和景区的开发单位负责开发范围内防火 -/
def operatorAssignments (operator area responsiblePerson : Bool) : Bool :=
  operator && area && responsiblePerson

def developerFireDuty (developer listedTourismSite withinDevelopedArea : Bool) : Bool :=
  developer && listedTourismSite && withinDevelopedArea

theorem developerFireDutyBoundary : developerFireDuty true true false = false := by decide

example : operatorAssignments true true true = true := by decide
example : operatorAssignments true true false = false := by decide
```

</details>

> 第二十八条　森林草原防火期内，自治州、县（市）、乡（镇）人民政府和街道办事处、村（居）民委员会应当四级联动，开展二十四小时轮流值班值守、巡山护林等工作。

[第 28 条 · 防火期四级联动和值班 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L485)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防火期四级联动和值班。防火期内州、县市、乡镇或街道及村居委会四级联动，开展二十四小时轮流值班 -/
def fourTierDuty (inPeriod prefecture county townshipOrStreet committee : Bool)
    (dutyHours : Nat) : Bool :=
  inPeriod && prefecture && county && townshipOrStreet && committee && decide (dutyHours = 24)

theorem fourTierDutyBoundary : fourTierDuty true true true true true 24 = true ∧ fourTierDuty true true true true true 23 = false := by decide

example : fourTierDuty true true true true true 24 = true := by decide
example : fourTierDuty false true true true true 24 = false := by decide
```

</details>

> 第二十九条　自治州、县（市）森林草原防灭火指挥部或者林业和草原主管部门应当定期组织开展森林草原防灭火安全检查。对检查中发现的火灾隐患应当下达火灾隐患整改通知书，责令限期整改，消除隐患。

[第 29 条 · 发现隐患后的责令整改 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L499)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现隐患后的责令整改。州县指挥部或林草主管部门检查发现隐患，应下达通知书并责令限期整改 -/
def rectificationOrderRequired (competentInspectionBody hazardFoundDuringInspection : Bool) : Bool := competentInspectionBody && hazardFoundDuringInspection

theorem rectificationOrderRequiredRequiresHazardFoundDuringInspection (x : Bool) :
    rectificationOrderRequired true x = x := by
  simp [rectificationOrderRequired]

example : rectificationOrderRequired true true = true := by decide
example : rectificationOrderRequired true false = false := by decide
```

</details>

> 第三十条　森林草原防火期内，发生七级以上大风，穿越森林草原高火险区配电线路的电力设备产权人可以按照规定采取停运避险等措施，险情消除及时恢复供电。

[第 30 条 · 产权人的有条件权限及恢复供电义务 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L513)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产权人的有条件权限及恢复供电义务。防火期内遇七级以上大风，穿越高火险区的配电设备产权人可按规定采取停运避险等措施，险情消除后及时恢复供电 -/
def powerOwnerEmergencyAuthority (inPeriod owner crossesHighRiskArea : Bool) (windGrade : Nat) : Bool :=
  inPeriod && owner && crossesHighRiskArea && decide (7 ≤ windGrade)

def restoreSupplyRequired (suspended dangerCleared : Bool) : Bool := suspended && dangerCleared

theorem powerOwnerEmergencyAuthorityBoundary : powerOwnerEmergencyAuthority true true true 7 = true ∧ powerOwnerEmergencyAuthority true true true 6 = false := by decide

example : restoreSupplyRequired true true = true := by decide
example : restoreSupplyRequired true false = false := by decide
```

</details>

> 第三十一条　禁止有下列破坏和侵占森林草原防火设施设备的行为：
> （一）占用森林防火通道、隔离防火区（带）、输变电线路通道、输变电线路防火隔离区、蓄水输水设施；
> （二）阻碍设置规划防火隔离带，阻碍通过防火隔离带；
> （三）破坏森林草原防火瞭望台（塔）、无线电通讯、视频监控、宣传标志警示牌、检查站卡点等设施设备;
> （四）破坏航空护林设施、设备;
> （五）挤占、干扰依法设置的森林草原防火专用电台频率，影响正常使用；
> （六）其他破坏和侵占森林草原防火设施的行为。

[第 31 条 · 防火设施的禁止侵占或破坏 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L528)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防火设施的禁止侵占或破坏。禁止侵占或破坏森林草原防火设施设备 -/
def encroachmentOrDamageProhibited (forestOrGrasslandFirePreventionFacility encroachmentOrDamage : Bool) : Bool := forestOrGrasslandFirePreventionFacility && encroachmentOrDamage

theorem encroachmentOrDamageProhibitedRequiresEncroachmentOrDamage (x : Bool) :
    encroachmentOrDamageProhibited true x = x := by
  simp [encroachmentOrDamageProhibited]

example : encroachmentOrDamageProhibited true true = true := by decide
example : encroachmentOrDamageProhibited true false = false := by decide
```

</details>

> 第三十二条　自治州、县（市）、乡（镇）人民政府应当建立森林草原火灾监测预警机制，做好森林草原火灾监测预警。
> 自治州、县（市）人民政府林业和草原主管部门和气象部门，应当建立森林草原火险预警监测及信息发布系统，建设森林草原火险气象自动监测站和预报台站，建立联合会商机制，及时制作发布森林草原火险预警预报信息，提高森林草原火险天气预报、警报的准确率和时效性。
> 在高森林草原火险气象等级时段，县（市）人民政府气象部门应当根据实际情况组织开展人工增雨（雪）作业，降低森林草原火险等级。

[第 32 条 · 预警会商和信息发布职责 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L548)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预警会商和信息发布职责。州县林草及气象部门应建立联合会商机制并及时制作发布火险预警预报信息 -/
def jointWarningPublicationDuty (forestryOrMeteorologicalDepartmentAtPrefectureOrCounty jointConsultation timelyWarningPublication : Bool) : Bool := forestryOrMeteorologicalDepartmentAtPrefectureOrCounty && jointConsultation && timelyWarningPublication

theorem jointWarningPublicationDutyRequiresTimelyWarningPublication (x : Bool) :
    jointWarningPublicationDuty true true x = x := by
  simp [jointWarningPublicationDuty]

example : jointWarningPublicationDuty true true true = true := by decide
example : jointWarningPublicationDuty true true false = false := by decide
```

</details>

> 第三十三条　在森林草原防火区域内成片造林、依法开办工矿企业、设立旅游区或者新建开发区等建设项目的，其森林草原防灭火设施应当与该建设项目同步规划实施。
> 对没有开设防火隔离带或者营造生物防火林带、建设消防水池的工矿企业、旅游项目应当责令整改，拒不整改的应当迁出森林草原防火区。

[第 33 条 · 工矿企业和旅游项目整改及迁出 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L564)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工矿企业和旅游项目整改及迁出。在防火区所列工矿企业或旅游项目缺少条示设施，经责令整改拒不整改的应当迁出 -/
def relocationRequiredAfterRefusal (insidePreventionZone industrialMiningOrTourismProject requiredFacilitiesMissing orderedToRectify refusesRectification : Bool) : Bool := insidePreventionZone && industrialMiningOrTourismProject && requiredFacilitiesMissing && orderedToRectify && refusesRectification

theorem relocationRequiredAfterRefusalRequiresRefusesRectification (x : Bool) :
    relocationRequiredAfterRefusal true true true true x = x := by
  simp [relocationRequiredAfterRefusal]

example : relocationRequiredAfterRefusal true true true true true = true := by decide
example : relocationRequiredAfterRefusal true true true true false = false := by decide
```

</details>

> 第三十四条　禁止在森林草原防火区内从事易燃易爆品的生产经营、储存、装卸等活动。在森林草原高火险区内，未经批准，不得建设非管理性生活用房建筑物、构筑物等。

[第 34 条 · 区域禁业和未经批准建设限制 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L579)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域禁业和未经批准建设限制。防火区内禁止易燃易爆品所列活动，高火险区未经批准不得建设非管理性生活用房等 -/
def unapprovedConstructionProhibited (highRiskZone coveredBuilding approved : Bool) : Bool :=
  highRiskZone && coveredBuilding && !approved

def flammableCommercialActivityProhibited (preventionZone listedActivity : Bool) : Bool :=
  preventionZone && listedActivity

theorem unapprovedConstructionProhibitedBoundary : unapprovedConstructionProhibited true true false = true ∧ unapprovedConstructionProhibited true true true = false := by decide

example : flammableCommercialActivityProhibited true true = true := by decide
example : flammableCommercialActivityProhibited false true = false := by decide
```

</details>

> 第三十五条　森林草原防火期内，禁止在森林草原防火区野外用火。自治州、县（市）人民政府应当根据当地实际情况，明确相关管理措施，并向社会公布。
> 森林防火期内，因防治病虫鼠害、冻害以及计划烧除、炼山造林、勘察、开采矿藏、工程建设等特殊情况确需野外用火的，应当经县（市）人民政府或者其委托的林业和草原主管部门、乡（镇）人民政府批准，并按照要求采取防火措施，严防失火。
> 草原防火期内，因生产活动或者煨桑、祭祀等确需在草原上野外用火的，应当经县（市）人民政府或者其委托的林业和草原主管部门、乡（镇）人民政府批准。用火单位或者个人应当采取防火措施，防止失火。
> 草原防火期内，因生活需要在草原上用火的，应当选择安全地点，采取防火措施，用火后彻底熄灭余火。
> 县（市）人民政府应当加强用火行为的引导和管理，采用定时段、定地点、定人员、定责任、设置防火隔离带等措施，确保火灭人离。

[第 35 条 · 防火期野外用火审批主体 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L595)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防火期野外用火审批主体。森林防火期特殊情况及草原防火期生产、煨桑或祭祀确需野外用火，应经县市政府或其委托的林草主管部门、乡镇政府批准 -/
inductive OutdoorFireAuthority where
  | county | forestry | township | other

def seasonalFireApproval (coveredNecessity inPeriod : Bool)
    (authority : OutdoorFireAuthority) (delegated : Bool) : Bool :=
  coveredNecessity && inPeriod && match authority with
  | .county => true
  | .forestry | .township => delegated
  | .other => false

theorem seasonalFireApprovalBoundary : seasonalFireApproval true true .forestry true = true ∧ seasonalFireApproval true true .forestry false = false := by decide

example : seasonalFireApproval true true .county false = true := by decide
example : seasonalFireApproval false true .county true = false := by decide
```

</details>

> 第三十六条　倡导鲜花祭祀、植树祭祀、网上祭祀等文明祭祀方式，减少森林草原火灾隐患。在墓地较为集中的区域，乡（镇）人民政府、街道办事处可以利用构筑物设立集中祭祀点，引导村（居）民集中焚烧祭祀用品，并采取用火安全防范措施。

[第 36 条 · 集中祭祀点的设立主体与地域 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L619)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中祭祀点的设立主体与地域。墓地较集中的区域，乡镇政府、街道办事处可以设立集中祭祀点 -/
def communalMemorialSitePermitted (townshipGovernmentOrStreetOffice areaWithConcentratedGraves : Bool) : Bool := townshipGovernmentOrStreetOffice && areaWithConcentratedGraves

theorem communalMemorialSitePermittedRequiresAreaWithConcentratedGraves (x : Bool) :
    communalMemorialSitePermitted true x = x := by
  simp [communalMemorialSitePermitted]

example : communalMemorialSitePermitted true true = true := by decide
example : communalMemorialSitePermitted true false = false := by decide
```

</details>

> 第三十七条　穿越森林草原防火区的铁路、公路、电力线路、通信设施、石油天然气管道等野外施工、运营、管理、维护等作业时，防火责任单位应当在易引发火灾的地段和地带设置防灭火隔离带和防灭火警示标志，负责及时清除管理范围内设施设备的安全隐患。

[第 37 条 · 穿越防火区时管理范围内隐患清除责任 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L633)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 穿越防火区时管理范围内隐患清除责任。穿越防火区的所列线路、道路或管道等进行野外施工、运营、管理或维护时，防火责任单位负责及时清除管理范围内设施设备的安全隐患 -/
def operatorSafetyDuty (responsibleUnit workCrossesPreventionZone hazardWithinManagedFacilities : Bool) : Bool := responsibleUnit && workCrossesPreventionZone && hazardWithinManagedFacilities

theorem operatorSafetyDutyRequiresHazardWithinManagedFacilities (x : Bool) :
    operatorSafetyDuty true true x = x := by
  simp [operatorSafetyDuty]

example : operatorSafetyDuty true true true = true := by decide
example : operatorSafetyDuty true true false = false := by decide
```

</details>

> 第三十八条　发生森林草原火灾后，自治州、县（市）、乡（镇）人民政府以及森林草原经营管理单位应当按照规定启动森林草原火灾应急预案或者应急处置办法。森林草原防灭火指挥部应当成立火场前线指挥部，负责制定扑火方案、部署扑火力量，组织开展现场扑救工作，划定火场警戒区。
> 参加森林草原火灾扑救的单位和个人，应当服从前线指挥部的统一指挥，任何单位和个人未经前线指挥部同意，不得前往火场、不得干扰前线扑火指挥。

[第 38 条 · 火灾响应及前线指挥同意 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L647)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 火灾响应及前线指挥同意。火灾后法定主体启动预案或处置办法，参战主体服从前线指挥，任何单位个人未经其同意不得前往火场或干扰指挥 -/
def entryRequiresFrontlineConsent (entry consent : Bool) : Bool :=
  entry && !consent

def activatesFireResponse (fire coveredGovernmentOrManager : Bool) : Bool :=
  fire && coveredGovernmentOrManager

theorem entryRequiresFrontlineConsentBoundary : entryRequiresFrontlineConsent true false = true ∧ entryRequiresFrontlineConsent true true = false := by decide

example : activatesFireResponse true true = true := by decide
example : activatesFireResponse false true = false := by decide
```

</details>

> 第三十九条　发生森林草原火灾，应当立即向县（市）和自治州森林草原防灭火指挥部报告。
> 自治州、县（市）森林草原防灭火指挥部应当遵循火情不明先侦察、气象不利先等待、地形不利先规避的原则，按照应急预案立即启动处置森林草原火灾应急响应。

[第 39 条 · 火灾发生后的双重报告义务 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L664)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 火灾发生后的双重报告义务。发生森林草原火灾应立即报县市及州指挥部 -/
def immediateFireReport (forestOrGrasslandFire withoutDelay countyCommandNotified prefectureCommandNotified : Bool) : Bool := forestOrGrasslandFire && withoutDelay && countyCommandNotified && prefectureCommandNotified

theorem immediateFireReportRequiresPrefectureCommandNotified (x : Bool) :
    immediateFireReport true true true x = x := by
  simp [immediateFireReport]

example : immediateFireReport true true true true = true := by decide
example : immediateFireReport true true true false = false := by decide
```

</details>

> 第四十条　因扑救森林草原火灾应急需要，自治州、县（市）森林草原防灭火指挥部可以决定采取开设隔离带、清除障碍物、应急取水、局部交通管制等应急措施。
> 森林草原防灭火指挥部应当根据火情及时协调森林消防救援、航空灭火力量参加扑救。
> 因扑救森林草原火灾需要征用应急物资、设备、交通运输工具的，由自治州、县（市）人民政府决定。火灾扑灭后，应当及时返还被征用的物资、设备和交通运输工具，产生费用依照有关规定给予补偿。

[第 40 条 · 征用机关、返还和费用补偿 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L679)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征用机关、返还和费用补偿。扑火所需应急物资、设备及运输工具由州县政府决定征用，扑灭后及时返还，发生费用依法补偿 -/
def requisitionDecisionAuthorized (prefectureOrCountyGovernment neededForSuppression listedProperty : Bool) : Bool :=
  prefectureOrCountyGovernment && neededForSuppression && listedProperty

def requisitionReturnDue (requisitioned extinguished : Bool) : Bool :=
  requisitioned && extinguished

def requisitionCompensationDue (requisitioned incurredExpense : Bool) : Bool :=
  requisitioned && incurredExpense

theorem requisitionDecisionAuthorizedBoundary : requisitionDecisionAuthorized true true true = true ∧ requisitionDecisionAuthorized false true true = false := by decide

example : requisitionReturnDue true true = true := by decide
example : requisitionCompensationDue true false = false := by decide
```

</details>

> 第四十一条　森林草原火灾扑灭后，火灾扑救队伍应当对火灾现场进行全面清理、检查后交由火场前线指挥部组织人员负责看守火灾现场。

[第 41 条 · 火场清理检查后的交接及看守 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L700)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 火场清理检查后的交接及看守。火灾扑灭并经队伍清理检查后，移交前线指挥部组织人员负责看守 -/
def frontlineSiteCustody (fireExtinguished crewCleanupComplete crewInspectionComplete : Bool) : Bool := fireExtinguished && crewCleanupComplete && crewInspectionComplete

theorem frontlineSiteCustodyRequiresCrewInspectionComplete (x : Bool) :
    frontlineSiteCustody true true x = x := by
  simp [frontlineSiteCustody]

example : frontlineSiteCustody true true true = true := by decide
example : frontlineSiteCustody true true false = false := by decide
```

</details>

> 第四十二条　自治州、县（市）森林草原防灭火指挥部或者政府新闻办按照规定权限统一向社会发布森林草原火灾信息。

[第 42 条 · 火灾信息发布权限 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L714)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 火灾信息发布权限。州县指挥部或政府新闻办按照规定权限统一向社会发布森林草原火灾信息 -/
inductive FirePublisher where
  | prefectureCommand | countyCommand | governmentPressOffice | other

def publicFireReleaseAuthorized (publisher : FirePublisher) (withinAuthority : Bool) : Bool :=
  withinAuthority && match publisher with
  | .other => false
  | _ => true

theorem publicFireReleaseAuthorizedBoundary : publicFireReleaseAuthorized .countyCommand true = true ∧ publicFireReleaseAuthorized .countyCommand false = false := by decide

example : publicFireReleaseAuthorized .governmentPressOffice true = true := by decide
example : publicFireReleaseAuthorized .other true = false := by decide
```

</details>

> 第四十三条　森林草原火灾扑灭后，县级以上地方人民政府组织有关部门应当对森林草原火灾发生原因、肇事者及受害森林草原面积和蓄积、人员伤亡、其他经济损失等情况进行调查和评估。
> 森林草原火灾调查和评估应当建立档案。对较大、重大、特大森林草原火灾，造成人员伤亡的森林草原火灾，由州、县（市）森林草原防灭火指挥部建立专门档案，报上级森林草原防灭火指挥部备案。

[第 43 条 · 调查评估及专门档案备案 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L732)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查评估及专门档案备案。火灾扑灭后县级以上地方政府组织调查评估；较大以上或造成人员伤亡的火灾由州县指挥部建专档并报上级备案 -/
def specialFireArchiveRequired (largerMajorOrEspeciallyMajor casualties : Bool) : Bool :=
  largerMajorOrEspeciallyMajor || casualties

def postFireInvestigationRequired (extinguished atLeastCountyGovernment : Bool) : Bool :=
  extinguished && atLeastCountyGovernment

theorem specialFireArchiveRequiredBoundary : specialFireArchiveRequired false true = true ∧ specialFireArchiveRequired false false = false := by decide

example : specialFireArchiveRequired true false = true := by decide
example : postFireInvestigationRequired false true = false := by decide
```

</details>

> 第四十四条　自治州、县（市）人民政府对在扑救森林草原火灾中受伤、致残或者死亡的人员，按照有关规定给予医疗保障、评残和抚恤；符合烈士评定条件的，由有关部门按照规定办理。因火灾造成生活困难的群众，当地政府和相关部门应按规定给予基本生活救济，并加大灾后心理辅导等援助工作。

[第 44 条 · 扑救伤亡待遇和群众生活救济 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L749)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扑救伤亡待遇和群众生活救济。州县政府依法对扑救受伤致残死亡人员提供相应保障评残抚恤；另对因火灾生活困难群众，政府及有关部门按规定给予基本生活救济 -/
def fireReliefDue (lifeDifficulty fireCaused : Bool) : Bool := lifeDifficulty && fireCaused

def suppressionCasualtySupport (participated injuredDisabledOrDied : Bool) : Bool :=
  participated && injuredDisabledOrDied

theorem fireReliefDueBoundary : fireReliefDue true true = true ∧ fireReliefDue true false = false := by decide

example : suppressionCasualtySupport true true = true := by decide
example : suppressionCasualtySupport false true = false := by decide
```

</details>

> 第四十五条　保险机构应当按照有关规定，对森林草原火灾及时查勘定损，按照理赔标准进行赔付。

[第 45 条 · 保险机构查勘与赔付 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L764)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保险机构查勘与赔付。保险机构对森林草原火灾按规定及时查勘定损并依理赔标准赔付 -/
def insuranceAdjustmentAndPayment (insurer forestOrGrasslandFire timelyAdjustment paymentUnderClaimStandards : Bool) : Bool := insurer && forestOrGrasslandFire && timelyAdjustment && paymentUnderClaimStandards

theorem insuranceAdjustmentAndPaymentRequiresPaymentUnderClaimStandards (x : Bool) :
    insuranceAdjustmentAndPayment true true true x = x := by
  simp [insuranceAdjustmentAndPayment]

example : insuranceAdjustmentAndPayment true true true true = true := by decide
example : insuranceAdjustmentAndPayment true true true false = false := by decide
```

</details>

> 第四十六条　森林草原火灾发生后，自然资源部门负责灾后火烧迹地地质灾害隐患排查、评估和处置。恢复火烧迹地的森林和草原植被，由县级以上地方人民政府制定计划并组织实施。

[第 46 条 · 迹地植被恢复职责 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L778)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 迹地植被恢复职责。恢复火烧迹地植被由县级以上地方政府制定计划和组织实施 -/
def governmentVegetationRecovery (atLeastCountyLocalGovernment burnedForestOrGrassland recoveryPlan organizedImplementation : Bool) : Bool := atLeastCountyLocalGovernment && burnedForestOrGrassland && recoveryPlan && organizedImplementation

theorem governmentVegetationRecoveryRequiresOrganizedImplementation (x : Bool) :
    governmentVegetationRecovery true true true x = x := by
  simp [governmentVegetationRecovery]

example : governmentVegetationRecovery true true true true = true := by decide
example : governmentVegetationRecovery true true true false = false := by decide
```

</details>

> 第四十七条　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。

[第 47 条 · 既有法律责任规则优先 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L792)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有法律责任规则优先。违反本条例且法律法规已有法律责任规定的，从其规定 -/
def existingLegalLiabilityApplies (violatesThisRegulation liabilityAlreadySpecifiedByLawOrRegulation : Bool) : Bool := violatesThisRegulation && liabilityAlreadySpecifiedByLawOrRegulation

theorem existingLegalLiabilityAppliesRequiresLiabilityAlreadySpecifiedByLawOrRegulation (x : Bool) :
    existingLegalLiabilityApplies true x = x := by
  simp [existingLegalLiabilityApplies]

example : existingLegalLiabilityApplies true true = true := by decide
example : existingLegalLiabilityApplies true false = false := by decide
```

</details>

> 第四十八条　自治州、县（市）人民政府及森林草原防灭火指挥机构、林业和草原、应急管理部门和其他有关部门及其工作人员，有下列行为之一的，由其上级行政机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：
> （一）未按照有关规定编制、修订森林草原火灾应急预案或者应急处置办法的；
> （二）未按照森林草原防火规划落实森林草原防灭火基础设施建设的；
> （三）未按照规定落实防灭火值班制度的；
> （四）截留、挤占、挪用森林草原防灭火项目资金的；
> （五）发现森林草原火灾隐患未及时下达森林草原火灾隐患整改通知书的；
> （六）对不符合森林草原防火要求的野外用火等活动予以批准的；
> （七）未按照预案要求组织培训和演练的；
> （八）发生森林草原火灾后，预案规定责任人员未按规定履行职责的；
> （九）发生森林草原火灾后，未及时采取森林草原火灾扑救措施的；
> （十）瞒报、谎报或者故意拖延报告森林草原火灾的；
> （十一）未依法调查与评估森林草原火灾的；
> （十二）未落实森林草原防灭火责任制的；
> （十三）不依法履行森林草原防灭火职责的其他行为。

[第 48 条 · 有关机关和工作人员的整改及处分条件 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L806)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关机关和工作人员的整改及处分条件。列明失职行为由上级行政机关或监察机关责令改正，情节严重时依法处分直接负责的主管人员和其他直接责任人员 -/
def officialCorrectionRequired (coveredBodyOrOfficial listedMisconduct : Bool) : Bool :=
  coveredBodyOrOfficial && listedMisconduct

def publicOfficialSanctions (coveredBodyOrOfficial listedMisconduct severe directlyResponsible : Bool) : Bool :=
  officialCorrectionRequired coveredBodyOrOfficial listedMisconduct && severe && directlyResponsible

theorem publicOfficialSanctionsBoundary : publicOfficialSanctions true true true true = true ∧ publicOfficialSanctions true true false true = false := by decide

example : officialCorrectionRequired true true = true := by decide
example : publicOfficialSanctions true true true false = false := by decide
```

</details>

> 第四十九条　拒不遵守政府发布的禁火令野外用火的，由自治州、县（市）人民政府林业和草原主管部门责令停止违法行为，给予警告，对个人并处五百元以上三千元以下罚款，对单位并处二万元以上五万元以下罚款。
> 阻碍国家机关工作人员依法执行职务的，由公安机关依照《中华人民共和国治安管理处罚法》的规定给予处罚。

[第 49 条 · 拒不遵守禁火令的个人及单位罚款 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L835)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不遵守禁火令的个人及单位罚款。对拒不遵守政府禁火令野外用火者，州县林草主管部门责令停止、警告，并按个人或单位的不同区间处以罚款 -/
def banFineWithinRange (violatedPublishedBanWithOutdoorFire organizational : Bool) (yuan : Nat) : Bool :=
  violatedPublishedBanWithOutdoorFire && if organizational then
    decide (20000 ≤ yuan ∧ yuan ≤ 50000)
  else
    decide (500 ≤ yuan ∧ yuan ≤ 3000)

theorem banFineWithinRangeBoundary : banFineWithinRange true false 500 = true ∧ banFineWithinRange true false 3000 = true ∧ banFineWithinRange true false 3001 = false := by decide

example : banFineWithinRange true true 50000 = true := by decide
example : banFineWithinRange true true 19999 = false := by decide
```

</details>

> 第五十条　违反本条例第三十一条规定的，由自治州、县（市）人民政府林业和草原主管部门责令停止违法行为，对个人处五百元以上二千元以下罚款，对单位处一万元以上三万元以下罚款，造成损害的，依法赔偿损失。

[第 50 条 · 违反第三十一条的罚款及损失赔偿 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L852)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第三十一条的罚款及损失赔偿。违反第三十一条由州县林草部门责令停止并罚款；造成损害的依法赔偿 -/
def facilityFineWithinRange (violatesArticle31 organizational : Bool) (yuan : Nat) : Bool :=
  violatesArticle31 && if organizational then
    decide (10000 ≤ yuan ∧ yuan ≤ 30000)
  else
    decide (500 ≤ yuan ∧ yuan ≤ 2000)

def facilityDamageCompensation (violatesArticle31 causesLoss : Bool) : Bool :=
  violatesArticle31 && causesLoss

theorem facilityFineWithinRangeBoundary : facilityFineWithinRange true false 2000 = true ∧ facilityFineWithinRange true false 2001 = false ∧ facilityFineWithinRange true true 10000 = true ∧ facilityFineWithinRange true true 30001 = false := by decide

example : facilityDamageCompensation true true = true := by decide
example : facilityDamageCompensation true false = false := by decide
```

</details>

> 第五十一条　自治州人民政府应当根据本条例结合实际制定实施细则。

[第 51 条 · 实施细则的制定机关和依据 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L871)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实施细则的制定机关和依据。自治州人民政府按本条例结合实际制定实施细则 -/
def implementationRulesDuty (prefectureGovernment basedOnRegulation reflectsLocalConditions : Bool) : Bool := prefectureGovernment && basedOnRegulation && reflectsLocalConditions

theorem implementationRulesDutyRequiresReflectsLocalConditions (x : Bool) :
    implementationRulesDuty true true x = x := by
  simp [implementationRulesDuty]

example : implementationRulesDuty true true true = true := by decide
example : implementationRulesDuty true true false = false := by decide
```

</details>

> 第五十二条　本条例自2021年2月1日起施行。

[第 52 条 · 何时开始施行 · 查看 Lean 形式化](凉山彝族自治州森林草原防灭火条例.lean#L885)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文于二〇二一年二月一日起施行，日期用年月日数字表示。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveForestFireDate (yyyymmdd : Nat) : Bool :=
  decide (20210201 ≤ yyyymmdd)

theorem effectiveForestFireDateBoundary : effectiveForestFireDate 20210201 = true ∧ effectiveForestFireDate 20210131 = false := by decide

example : effectiveForestFireDate 20210202 = true := by decide
example : effectiveForestFireDate 20210131 = false := by decide
```

</details>

### [凉山彝族自治州民族团结进步条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec)

索引公布日 2020-10-14，施行日 2020-11-01。

> 第三条　民族团结进步事业是新时代中国特色社会主义事业的重要组成部分，是贯彻落实党和国家的民族法律法规和政策，调整民族关系，促进经济社会发展，改善生产生活条件，维护社会和谐稳定，共建美丽幸福文明和谐新凉山，实现各民族共同团结奋斗、共同繁荣发展的系统工程。

[第 3 条 · 事业性质和目的 · 查看 Lean 形式化](凉山彝族自治州民族团结进步条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事业性质和目的。民族团结进步事业贯彻民族法律法规和政策、促进经济社会发展，推动各民族共同团结奋斗及共同繁荣发展。 -/
def ethnicUnityObjectives (implementPolicyAndPromoteDevelopment: Bool) (sharedStrivingAndProsperity: Bool) : Prop :=
  (implementPolicyAndPromoteDevelopment = true) ∧ (sharedStrivingAndProsperity = true)

theorem ethnicUnityObjectivesRequiresConsequence (implementPolicyAndPromoteDevelopment: Bool) (sharedStrivingAndProsperity: Bool)
    (h : ethnicUnityObjectives implementPolicyAndPromoteDevelopment sharedStrivingAndProsperity) : sharedStrivingAndProsperity = true :=
  h.2

example : ethnicUnityObjectives true true := by unfold ethnicUnityObjectives; decide
example : ¬ ethnicUnityObjectives true false := by unfold ethnicUnityObjectives; decide
```

</details>

> 第十条　促进民族团结进步是自治州行政区域内国家机关、企事业单位、社会团体、城乡基层自治组织以及其他组织和个人的权利和义务。

[第 10 条 · 机关组织及个人 · 查看 Lean 形式化](凉山彝族自治州民族团结进步条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关组织及个人。自治州行政区域内机关、组织和个人有促进民族团结进步的权利，也有相应义务。 -/
def ethnicUnityParticipation (hasRight: Bool) (hasDuty: Bool) : Prop :=
  (hasRight = true) ∧ (hasDuty = true)

theorem ethnicUnityParticipationRequiresConsequence (hasRight: Bool) (hasDuty: Bool)
    (h : ethnicUnityParticipation hasRight hasDuty) : hasDuty = true :=
  h.2

example : ethnicUnityParticipation true true := by unfold ethnicUnityParticipation; decide
example : ¬ ethnicUnityParticipation true false := by unfold ethnicUnityParticipation; decide
```

</details>

> 第十二条　自治州内的各民族公民享有平等的政治权利，依法参与管理本地区政治、经济、文化及其他社会事务。

[第 12 条 · 各民族公民 · 查看 Lean 形式化](凉山彝族自治州民族团结进步条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各民族公民。各民族公民享有平等的政治权利，依法参与管理本地区社会事务。 -/
def equalPoliticalParticipation (equalPoliticalRights: Bool) (lawfulParticipation: Bool) : Prop :=
  (equalPoliticalRights = true) ∧ (lawfulParticipation = true)

theorem equalPoliticalParticipationRequiresConsequence (equalPoliticalRights: Bool) (lawfulParticipation: Bool)
    (h : equalPoliticalParticipation equalPoliticalRights lawfulParticipation) : lawfulParticipation = true :=
  h.2

example : equalPoliticalParticipation true true := by unfold equalPoliticalParticipation; decide
example : ¬ equalPoliticalParticipation true false := by unfold equalPoliticalParticipation; decide
```

</details>

> 第十三条　自治州内的各民族公民享有平等的经济生活权利，依法平等参与市场竞争，平等享受经济社会发展成果和政府提供的基本公共服务。

[第 13 条 · 各民族公民 · 查看 Lean 形式化](凉山彝族自治州民族团结进步条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各民族公民。依法平等参与市场竞争，平等享受经济社会发展成果和政府基本公共服务。 -/
def equalEconomicParticipation (equalMarketAccess: Bool) (equalDevelopmentAndPublicServices: Bool) : Prop :=
  (equalMarketAccess = true) ∧ (equalDevelopmentAndPublicServices = true)

theorem equalEconomicParticipationRequiresConsequence (equalMarketAccess: Bool) (equalDevelopmentAndPublicServices: Bool)
    (h : equalEconomicParticipation equalMarketAccess equalDevelopmentAndPublicServices) : equalDevelopmentAndPublicServices = true :=
  h.2

example : equalEconomicParticipation true true := by unfold equalEconomicParticipation; decide
example : ¬ equalEconomicParticipation true false := by unfold equalEconomicParticipation; decide
```

</details>

> 第十五条　自治州内的各民族公民都有维护、传承、弘扬本民族优秀传统文化和改革本民族落后风俗习惯或者杜绝新陋习的权利，都有学习、使用国家通用语言文字和学习、使用、发展本民族语言文字的权利，都有参加本民族和其他民族传统节日活动的权利。

[第 15 条 · 语言文字与传统节日 · 查看 Lean 形式化](凉山彝族自治州民族团结进步条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 语言文字与传统节日。各民族公民有学习使用国家通用语言文字及学习、使用、发展本民族语言文字的权利，也有参加本民族和其他民族传统节日的权利。 -/
def languageAndFestivalRights (languageRights: Bool) (festivalParticipation: Bool) : Prop :=
  (languageRights = true) ∧ (festivalParticipation = true)

theorem languageAndFestivalRightsRequiresConsequence (languageRights: Bool) (festivalParticipation: Bool)
    (h : languageAndFestivalRights languageRights festivalParticipation) : festivalParticipation = true :=
  h.2

example : languageAndFestivalRights true true := by unfold languageAndFestivalRights; decide
example : ¬ languageAndFestivalRights true false := by unfold languageAndFestivalRights; decide
```

</details>

> 第十九条　自治州、县（市）人民政府是民族团结进步工作的责任主体。其主要职责是：
> （一）全面贯彻落实党和国家的民族法律法规和政策，研究解决推进民族团[结进步工作的重要问题；]{.mark}
> [（二）研究制定民族团结进步事业发展规划及地方政策，确定民族团结进步工作目标和责任，建立并完善长效工作机制；]{.mark}
> [（三）安排部署民族团结进步工作，指导、监督和检查下一级人民政府开展民族团结进步工作；]{.mark}
> [（四）发展民族经济，促进民族教育和卫生健康事业，保障和改善民生，提高各民族公民生产生活水平；]{.mark}
> [（五）依法加强和改进社会综合治理，推动社会治理创新，调解处理涉及民族因素的矛盾纠纷，维护社会和谐稳定；]{.mark}
> [（六）为各民族公民平等获得就业机会和平等参与市场竞争营造公平环境、提供保障；]{.mark}
> [（七）加强各民族文化交流，加强国家通用语言文字普及教育，依法保障各民族使用和发展自己语言文字的自由。开展少数民族语言文字收集、整理、编译、出版和研究工作，弘扬和传承优秀民族文化。]{.mark}
> [（八）根据工作需要，可以在国家机关服务性窗口配备通晓国家通用语言文字和少数民族语言文字的工作人员，为群众提供国家通用语言文字和少数民族语言文字服务；]{.mark}
> [（九）加强城镇少数民族流动人员的服务和管理，保障少数民族流动人员在劳动就业、子女入学、医疗救助、法律援助等方面的合法权益；]{.mark}
> （十）其他应当承担的民族团结进步工作职责。

[第 19 条 · 州、县（市）政府的规划及督查 · 查看 Lean 形式化](凉山彝族自治州民族团结进步条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州、县（市）政府的规划及督查。制定事业发展规划及地方政策、明确目标和责任，指导监督检查下一级人民政府开展工作。 -/
def countyGovernmentUnityDuties (planningAndTargets: Bool) (lowerGovernmentOversight: Bool) : Prop :=
  (planningAndTargets = true) ∧ (lowerGovernmentOversight = true)

theorem countyGovernmentUnityDutiesRequiresConsequence (planningAndTargets: Bool) (lowerGovernmentOversight: Bool)
    (h : countyGovernmentUnityDuties planningAndTargets lowerGovernmentOversight) : lowerGovernmentOversight = true :=
  h.2

example : countyGovernmentUnityDuties true true := by unfold countyGovernmentUnityDuties; decide
example : ¬ countyGovernmentUnityDuties true false := by unfold countyGovernmentUnityDuties; decide
```

</details>

> 第二十一条　自治州、县（市）人民法院、人民检察院、公安机关、司法行政部门应当依法维护各民族的合法权益，依法惩处制造民族分裂、挑拨和破坏民族关系、煽动民族歧视和仇恨、破坏民族团结和社会稳定、危害国家统一的违法犯罪行为，为民族团结进步事业提供法治保障。

[第 21 条 · 法院、检察院、公安和司法行政部门 · 查看 Lean 形式化](凉山彝族自治州民族团结进步条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法院、检察院、公安和司法行政部门。依法维护各民族合法权益，依法惩处条文所列破坏民族团结等违法犯罪行为。 -/
def safeguardEthnicRights (protectLawfulRights: Bool) (addressViolationsLawfully: Bool) : Prop :=
  (protectLawfulRights = true) ∧ (addressViolationsLawfully = true)

theorem safeguardEthnicRightsRequiresConsequence (protectLawfulRights: Bool) (addressViolationsLawfully: Bool)
    (h : safeguardEthnicRights protectLawfulRights addressViolationsLawfully) : addressViolationsLawfully = true :=
  h.2

example : safeguardEthnicRights true true := by unfold safeguardEthnicRights; decide
example : ¬ safeguardEthnicRights true false := by unfold safeguardEthnicRights; decide
```

</details>

> 第二十四条　自治州、县（市）人民政府财政部门按照批准的财政预算，按时足额划拨民族团结进步工作专项经费，保障民族团结进步事业健康持续发展。

[第 24 条 · 专项资金划拨 · 查看 Lean 形式化](凉山彝族自治州民族团结进步条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项资金划拨。财政部门按批准的预算按时足额划拨民族团结进步工作专项经费。 -/
def approvedAllocation (approvedAmount: Nat) (allocated: Nat) (onTime: Bool) : Prop :=
  (onTime = true) ∧ (approvedAmount = allocated)

theorem approvedAllocationRequiresConsequence (approvedAmount: Nat) (allocated: Nat) (onTime: Bool)
    (h : approvedAllocation approvedAmount allocated onTime) : approvedAmount = allocated :=
  h.2

example : approvedAllocation 5 5 true := by unfold approvedAllocation; decide
example : ¬ approvedAllocation 5 4 true := by unfold approvedAllocation; decide
```

</details>

> 第二十七条　自治州行政区域内各级各类国家机关、企事业单位、社会团体以及其他组[织，应当履行以下职责：]{.mark}
> [（一）贯彻落实自治州、县（市）党委、人民政府关于开展民族团结进步事业的决策部署；]{.mark}
> [（二）贯彻落实党的民族政策和国家、省、自治州有关法律法规；]{.mark}
> [（三）在本单位、行业和行政区域内开展民族团结进步宣传、教育、创建等活动，争创民族团结进步模范集体，不断增进民族团结；]{.mark}
> [（四）配合有关部门调处化解各类涉及民族因素的矛盾纠纷，维护社会稳定和民族团结；]{.mark}
> （五）其他应当承担的民族团结进步工作职责。

[第 27 条 · 州内机关、企事业单位、社会团体等 · 查看 Lean 形式化](凉山彝族自治州民族团结进步条例.lean#L141)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州内机关、企事业单位、社会团体等。组织开展民族团结宣传教育和创建，配合有关部门调处涉及民族因素的纠纷。 -/
def organizationUnityDuties (organizeEducationAndInitiatives: Bool) (assistDisputeResolution: Bool) : Prop :=
  (organizeEducationAndInitiatives = true) ∧ (assistDisputeResolution = true)

theorem organizationUnityDutiesRequiresConsequence (organizeEducationAndInitiatives: Bool) (assistDisputeResolution: Bool)
    (h : organizationUnityDuties organizeEducationAndInitiatives assistDisputeResolution) : assistDisputeResolution = true :=
  h.2

example : organizationUnityDuties true true := by unfold organizationUnityDuties; decide
example : ¬ organizationUnityDuties true false := by unfold organizationUnityDuties; decide
```

</details>

> 第二十八条　[自治州行政区域内乡镇人民政府、街道办事处负责本辖区内的民族团结进步工作。其主要职责是：]{.mark}
> [（一）开展民族政策、法律法规和民族团结进步宣传教育活动，组织各民族公民参与民族团结进步创建活动；]{.mark}
> [（二）反映各民族公民共同意愿和利益诉求，及时化解和妥善处理矛盾纠纷；]{.mark}
> [（三）建设乡镇、街道民族团结进步活动场所，充分利用民族传统节日，组织各民族公民开展特色鲜明、形式多样、健康向上的文化娱乐活动；]{.mark}
> [（四）加强与辖区内民族宗教界人士的联系，引导和发挥其在民族团结进步中的积极作用；]{.mark}
> [（五）创新民族团结进步方式，引导村(社区)将民族团结进步纳入村规民约（居民公约），有针对性地加强本辖区内村(居)民和流动人口的民族团结进步教育工作，组织开展民族团结进步示范村（社区）创建活动；]{.mark}
> （六）其他应当承担的民族团结进步工作职责。

[第 28 条 · 乡镇和街道工作职责 · 查看 Lean 形式化](凉山彝族自治州民族团结进步条例.lean#L161)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇和街道工作职责。开展宣传教育及组织群众参与创建，反映群众共同意愿及利益诉求并妥善处理纠纷。 -/
def townshipAndStreetUnityDuties (educationAndPublicParticipation: Bool) (representConcernsAndResolveDisputes: Bool) : Prop :=
  (educationAndPublicParticipation = true) ∧ (representConcernsAndResolveDisputes = true)

theorem townshipAndStreetUnityDutiesRequiresConsequence (educationAndPublicParticipation: Bool) (representConcernsAndResolveDisputes: Bool)
    (h : townshipAndStreetUnityDuties educationAndPublicParticipation representConcernsAndResolveDisputes) : representConcernsAndResolveDisputes = true :=
  h.2

example : townshipAndStreetUnityDuties true true := by unfold townshipAndStreetUnityDuties; decide
example : ¬ townshipAndStreetUnityDuties true false := by unfold townshipAndStreetUnityDuties; decide
```

</details>

> 第三十条　国家机关工作人员违反本条例规定的，由其所在单位或者上级主管部门给予批评教育，责令改正;情节严重的，依法给予处分。

[第 30 条 · 国家机关工作人员违规 · 查看 Lean 形式化](凉山彝族自治州民族团结进步条例.lean#L182)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家机关工作人员违规。违规时由所在单位或上级主管部门批评教育并责令改正；情节严重时依法给予处分。 -/
def officialDisciplineForSeriousViolations (violation: Bool) (serious: Bool) (correctiveAction: Bool) (disciplined: Bool) : Prop :=
  (violation = true → correctiveAction = true) ∧ (violation = true ∧ serious = true → disciplined = true)

theorem officialDisciplineForSeriousViolationsRequiresConsequence (violation: Bool) (serious: Bool) (correctiveAction: Bool) (disciplined: Bool)
    (h : officialDisciplineForSeriousViolations violation serious correctiveAction disciplined) : violation = true ∧ serious = true → disciplined = true :=
  h.2

example : officialDisciplineForSeriousViolations true false true false := by unfold officialDisciplineForSeriousViolations; decide
example : ¬ officialDisciplineForSeriousViolations true true true false := by unfold officialDisciplineForSeriousViolations; decide
```

</details>

### [凉山彝族自治州电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8)

索引公布日 2026-09-29，施行日 2026-12-01。

> 第六条　鼓励单位和个人投诉和举报与电动自行车有关的违法违规行为；有关部门应当向社会公布接受投诉举报的方式，对受理的投诉举报及时调查处理。

[第 6 条 · 投诉举报办理 · 查看 Lean 形式化](凉山彝族自治州电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报办理。公众投诉举报受理后，有关部门应当及时调查处理，同时应向社会公布受理方式。 -/
def complaintDutiesMet (channelsPublished accepted timelyHandling : Bool) : Bool :=
  channelsPublished && (!accepted || timelyHandling)

theorem acceptedComplaintNeedsTimelyHandling (channelsPublished : Bool) :
    complaintDutiesMet channelsPublished true false = false := by
  cases channelsPublished <;> decide

example : complaintDutiesMet true true true = true := by decide
example : complaintDutiesMet false false false = false := by decide
```

</details>

> 第十三条　自治州、县（市）人民政府应当统筹推进非机动车道建设。
> 新建、改建、扩建城市道路应当结合道路条件、通行需要，按照规范要求同步规划、配套建设非机动车道，完善标志标线和信号灯。

[第 13 条 · 城市道路配套建设 · 查看 Lean 形式化](凉山彝族自治州电动自行车管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路配套建设。新建、改建、扩建城市道路时，结合道路条件和通行需要，按规范同步规划和配套建设非机动车道，并完善标志标线和信号灯。 -/
def roadProjectLaneDutiesMet
    (coveredUrbanRoadProject plannedToStandard consideringRoadAndTravelNeeds
      laneBuilt signsAndMarkingsImproved signalsImproved : Bool) : Bool :=
  !coveredUrbanRoadProject ||
    (plannedToStandard && consideringRoadAndTravelNeeds && laneBuilt &&
      signsAndMarkingsImproved && signalsImproved)

theorem planningWithoutLaneConstructionInsufficient :
    roadProjectLaneDutiesMet true true true false true true = false := by decide

example : roadProjectLaneDutiesMet true true true true true true = true := by decide
example : roadProjectLaneDutiesMet true true true true false true = false := by decide
```

</details>

> 第三十二条　本条例自2026年12月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [凉山彝族自治州禁毒条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a)

索引公布日 2019-05-30，施行日 2019-08-01。

> 第一条　为了预防和惩治毒品违法犯罪行为，保护公民身心健康，维护社会秩序，根据《中华人民共和国禁毒法》《戒毒条例》《四川省禁毒条例》《凉山彝族自治州自治条例》等有关法律法规的规定，结合凉山彝族自治州（以下简称自治州）实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例旨在预防和惩治毒品违法犯罪，保护公民身心健康并维护社会秩序。 -/
def drugControlObjectives (preventionAndPunishment: Bool) (healthAndSocialOrder: Bool) : Prop :=
  (preventionAndPunishment = true) ∧ (healthAndSocialOrder = true)

theorem drugControlObjectivesRequiresConsequence (preventionAndPunishment: Bool) (healthAndSocialOrder: Bool)
    (h : drugControlObjectives preventionAndPunishment healthAndSocialOrder) : healthAndSocialOrder = true :=
  h.2

example : drugControlObjectives true true := by unfold drugControlObjectives; decide
example : ¬ drugControlObjectives true false := by unfold drugControlObjectives; decide
```

</details>

> 第二条　禁毒工作实行统一领导、政府负责、部门协同和社会参与的工作机制，纳入国民经济和社会发展规划、政府目标绩效考核，所需经费列入州、县（市）财政预算予以保障。

[第 2 条 · 规划、考核和预算 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划、考核和预算。禁毒工作纳入经济社会发展规划和政府目标绩效考核，经费列入州、县（市）财政预算。 -/
def drugControlPlanning (planningAndAssessment: Bool) (budgeted: Bool) : Prop :=
  (planningAndAssessment = true) ∧ (budgeted = true)

theorem drugControlPlanningRequiresConsequence (planningAndAssessment: Bool) (budgeted: Bool)
    (h : drugControlPlanning planningAndAssessment budgeted) : budgeted = true :=
  h.2

example : drugControlPlanning true true := by unfold drugControlPlanning; decide
example : ¬ drugControlPlanning true false := by unfold drugControlPlanning; decide
```

</details>

> 第四条　各级禁毒委员会成员单位依法履行禁毒工作职责，各单位之间应当密切协调配合、共同推进禁毒工作。
> 公安机关负责毒品查缉、毒品案件侦查、吸毒人员查处及强制隔离戒毒后药物维持治疗人员的动态管控、易制毒化学品购销运输管理和监督检查、所辖的强制隔离戒毒场所管理等工作。
> 司法行政部门负责禁毒法治宣传教育工作，指导、监督司法行政系统戒毒场所的管理，指导社区戒毒、社区康复工作，为符合条件的社区戒毒康复人员提供法律援助。
> 卫生健康主管部门负责戒毒医疗机构的监督管理，会同公安机关、司法行政等部门制定戒毒医疗机构的设置规划，对戒毒医疗服务提供指导和支持。组织实施和监督管理戒毒药物维持治疗工作。
> 民政主管部门按照规定将符合条件、生活困难的戒毒康复人员及其未成年子女纳入当地最低生活保障或者特困人员供养范围，指导基层组织将社区戒毒康复工作纳入社区建设和社区管理。
> 人力资源社会保障主管部门负责落实对戒毒康复人员的就业支持和创业扶持政策，组织开展对戒毒康复人员的职业技能培训与鉴定等工作。
> 市场监督管理部门负责药品类易制毒化学品、麻醉药品和精神药品的生产、经营、储存、运输和使用等方面的监督管理，负责药物滥用的监测，对戒毒药物维持治疗所需药品配制质量、供应情况进行监督管理。
> 财政部门负责各级人民政府禁毒工作经费保障。
> 工会、共青团、妇联、残联、红十字会等群团组织应当结合各自职责协助政府及其有关部门，组织开展毒品预防教育、社会帮扶、组建禁毒志愿者队伍并开展工作。
> 禁毒委员会其他成员单位，应当按照各自职责做好禁毒工作。

[第 4 条 · 禁毒委员会成员单位的一般职责 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁毒委员会成员单位的一般职责。各成员单位依法履行职责，各单位密切协调配合共同推进工作。 -/
def committeeCoordination (performLegalDuties: Bool) (coordinate: Bool) : Prop :=
  (performLegalDuties = true) ∧ (coordinate = true)

theorem committeeCoordinationRequiresConsequence (performLegalDuties: Bool) (coordinate: Bool)
    (h : committeeCoordination performLegalDuties coordinate) : coordinate = true :=
  h.2

example : committeeCoordination true true := by unfold committeeCoordination; decide
example : ¬ committeeCoordination true false := by unfold committeeCoordination; decide
```

</details>

> 第七条　自治州、县（市）禁毒协会依照章程接受社会捐赠，招募志愿者，开展对涉毒群体的慈善救助和形式多样的毒品预防教育活动，协助开展禁毒工作。社会捐赠的资金和物资应当公开接受社会监督，并将资金和物资的使用情况向捐赠人进行反馈。

[第 7 条 · 禁毒协会接受社会捐赠 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁毒协会接受社会捐赠。捐赠资金和物资公开接受社会监督，资金和物资的使用情况向捐赠人反馈。 -/
def donationAccountability (publicOversight: Bool) (donorFeedback: Bool) : Prop :=
  (publicOversight = true) ∧ (donorFeedback = true)

theorem donationAccountabilityRequiresConsequence (publicOversight: Bool) (donorFeedback: Bool)
    (h : donationAccountability publicOversight donorFeedback) : donorFeedback = true :=
  h.2

example : donationAccountability true true := by unfold donationAccountability; decide
example : ¬ donationAccountability true false := by unfold donationAccountability; decide
```

</details>

> 第八条　自治州、县（市）人民政府加强禁毒专业队伍建设，加大禁毒技术设备、经费和基础设施建设保障力度，完善禁毒技术、查验制度和监管制度，加强戒毒康复场所建设，提高缉毒、治毒、禁毒能力。

[第 8 条 · 政府队伍建设及保障 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府队伍建设及保障。加强禁毒专业队伍建设，加大技术设备、经费和基础设施建设保障力度。 -/
def governmentCapacityBuilding (strengthenTeams: Bool) (strengthenResources: Bool) : Prop :=
  (strengthenTeams = true) ∧ (strengthenResources = true)

theorem governmentCapacityBuildingRequiresConsequence (strengthenTeams: Bool) (strengthenResources: Bool)
    (h : governmentCapacityBuilding strengthenTeams strengthenResources) : strengthenResources = true :=
  h.2

example : governmentCapacityBuilding true true := by unfold governmentCapacityBuilding; decide
example : ¬ governmentCapacityBuilding true false := by unfold governmentCapacityBuilding; decide
```

</details>

> 第十一条　家庭应当重视毒品预防教育，增强禁毒意识。未成年人的父母、其他监护人应当对未成年人进行毒品危害和药物滥用危害教育，关注其社会交往，防止其出现涉毒违法行为。

[第 11 条 · 未成年人监护人的教育职责 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未成年人监护人的教育职责。父母及其他监护人开展毒品和药物滥用危害教育，关注未成年人社会交往。 -/
def guardianPreventionEducation (provideEducation: Bool) (monitorSocialContacts: Bool) : Prop :=
  (provideEducation = true) ∧ (monitorSocialContacts = true)

theorem guardianPreventionEducationRequiresConsequence (provideEducation: Bool) (monitorSocialContacts: Bool)
    (h : guardianPreventionEducation provideEducation monitorSocialContacts) : monitorSocialContacts = true :=
  h.2

example : guardianPreventionEducation true true := by unfold guardianPreventionEducation; decide
example : ¬ guardianPreventionEducation true false := by unfold guardianPreventionEducation; decide
```

</details>

> 第十二条　自治州、县（市）禁毒委员会应当指导政府有关部门组织编撰符合自治州、县（市）实际的彝汉、藏汉等"双语"毒品预防教育资料。
> 自治州教育行政主管部门应当建立州、县（市）两级毒品预防教育师资库，组织开展毒品预防教育师资轮训，指导督促学校落实相关毒品预防教育教学任务。
> 自治州内的学校应当设立毒品危害和禁毒预防教育场所，将青少年禁毒防艾教育纳入教学计划。小学每学期安排的毒品预防教育课程不得少于4课时，初中、高中及中专、高等院校不得少于6课时。毒品预防教育课程内容应当纳入相应的考试。
> 学校应当加强在校学生和教师、职工的毒品预防教育管理，发现涉毒违法行为的，应当及时报告学校所在地公安机关和教育行政主管部门，并配合公安机关和学生家长开展帮教工作。

[第 12 条 · 学时及考试 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学时及考试。小学每学期至少四课时，其余列举学校至少六课时，课程纳入相应考试。 -/
def schoolPreventionCurriculum (primary: Bool) (hours: Nat) (exam: Bool) : Prop :=
  ((if primary then 4 else 6) ≤ hours) ∧ (exam = true)

theorem schoolPreventionCurriculumRequiresConsequence (primary: Bool) (hours: Nat) (exam: Bool)
    (h : schoolPreventionCurriculum primary hours exam) : exam = true :=
  h.2

example : schoolPreventionCurriculum true 4 true := by unfold schoolPreventionCurriculum; decide
example : ¬ schoolPreventionCurriculum false 4 true := by unfold schoolPreventionCurriculum; decide
```

</details>

> 第十四条　公路、铁路、航空等交通运输经营单位及有关站（场）应当向旅客开展禁毒宣传，在公共场所显要位置或者公告栏告知帮助他人携带物品应当注意的有关事项。

[第 14 条 · 运输经营单位及站场的宣传职责 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输经营单位及站场的宣传职责。向旅客开展禁毒宣传，在显要位置或者公告栏告知代带物品注意事项。 -/
def transportPreventionNotices (educatePassengers: Bool) (postNotice: Bool) : Prop :=
  (educatePassengers = true) ∧ (postNotice = true)

theorem transportPreventionNoticesRequiresConsequence (educatePassengers: Bool) (postNotice: Bool)
    (h : transportPreventionNotices educatePassengers postNotice) : postNotice = true :=
  h.2

example : transportPreventionNotices true true := by unfold transportPreventionNotices; decide
example : ¬ transportPreventionNotices true false := by unfold transportPreventionNotices; decide
```

</details>

> 第十七条　禁止非法种植罂粟、古柯植物、大麻植物以及国家规定管制的可以用于提炼加工毒品的其他原植物。严禁在销售的食品、饮料中添加罂粟壳（籽、苗）等毒品原植物。
> 自治州各级人民政府发现非法种植毒品原植物的，应当立即采取措施予以制止、铲除。任何单位、组织或者公民发现非法种植毒品原植物的，应当及时向当地人民政府或者公安机关报告，当地人民政府应当采取措施予以制止、铲除。

[第 17 条 · 禁止行为及发现非法种植后的报告 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L368)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止行为及发现非法种植后的报告。禁止非法种植及在销售食品饮料中添加条列原植物，单位组织公民发现非法种植须及时向当地政府或公安报告 -/
def illegalPlantingReportRequired (foundIllegalCultivation unitOrganizationOrCitizen : Bool) : Bool :=
  foundIllegalCultivation && unitOrganizationOrCitizen

def plantingReportCompliant (timely localGovernment publicSecurity : Bool) : Bool :=
  timely && (localGovernment || publicSecurity)

def saleAdditionProhibited (foodOrDrinkSold controlledSourcePlantAdded : Bool) : Bool :=
  foodOrDrinkSold && controlledSourcePlantAdded

def governmentInterventionRequired (localGovernment foundIllegalCultivation : Bool) : Bool :=
  localGovernment && foundIllegalCultivation

theorem illegalPlantingReportRequiredBoundary : illegalPlantingReportRequired true true = true ∧ illegalPlantingReportRequired false true = false := by decide

example : plantingReportCompliant true false true = true := by decide
example : plantingReportCompliant true false false = false := by decide
```

</details>

> 第十八条　对易制毒化学品和精神类药品、麻醉药品实行信息化管理、分类管理、审核审批和流失追溯制度。
> 加强对易制毒化学品和精神类药品、麻醉药品生产、经营、储存、运输和使用各环节的监管，依法查处违法违规行为。
> 从事药品经营的单位和个人，应当严格按照相关规定进行经营。出售易制毒药品时必须登记买受人身份证及出售时间、数量、买受人用途等信息，并保存相关信息二年以上。

[第 18 条 · 销售记录及保存的行政义务 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售记录及保存的行政义务。出售所列药品时须登记买受人身份证、出售时间、数量和买受人用途等信息，相关信息保存至少二年。 -/
def saleRecordCompliance
    (identity time amount buyerPurpose : Bool) (retainedYears : Nat) : Prop :=
  (identity = true ∧ time = true ∧ amount = true ∧ buyerPurpose = true) ∧
    2 ≤ retainedYears

theorem saleRecordsRetainedTwoYears
    (identity time amount buyerPurpose : Bool) (retainedYears : Nat)
    (h : saleRecordCompliance identity time amount buyerPurpose retainedYears) :
    2 ≤ retainedYears :=
  h.2

example : saleRecordCompliance true true true true 2 := by
  unfold saleRecordCompliance
  decide
example : ¬ saleRecordCompliance true true true true 1 := by
  unfold saleRecordCompliance
  decide
```

</details>

> 第十九条　邮政、快递、物流等经营单位应当严格执行寄递实名登记、收寄验视、信息保存以及从业人员的禁毒培训等管理制度，发现客户委托运输、寄递疑似毒品或者非法委托运输、寄递易制毒化学品的，应当停止运输、寄递，并立即向公安机关报告。
> 邮政、快递、物流等经营单位应当保存相关信息一年以上。

[第 19 条 · 寄递经营单位的信息保存及培训 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L168)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 寄递经营单位的信息保存及培训。邮政、快递和物流等经营单位保存相关信息至少一年，并执行禁毒培训制度。 -/
def deliveryRetentionAndTraining (years: Nat) (training: Bool) : Prop :=
  (training = true) ∧ (1 ≤ years)

theorem deliveryRetentionAndTrainingRequiresConsequence (years: Nat) (training: Bool)
    (h : deliveryRetentionAndTraining years training) : 1 ≤ years :=
  h.2

example : deliveryRetentionAndTraining 1 true := by unfold deliveryRetentionAndTraining; decide
example : ¬ deliveryRetentionAndTraining 0 true := by unfold deliveryRetentionAndTraining; decide
```

</details>

> 第二十一条　通信、互联网、金融、住宿、长途客运等业务经营者、服务提供者，应当对客户身份进行查验。
> 网络信息服务提供者应当加强对网络信息的管理，发现利用网络进行涉毒违法犯罪活动的，应当及时向公安机关报告。
> 金融机构在日常监测中发现涉嫌毒品违法犯罪的资金流动情况的，应当及时向反洗钱行政主管部门和公安机关报告。

[第 21 条 · 金融机构的双重报告义务 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L184)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 金融机构的双重报告义务。日常监测发现涉嫌毒品违法犯罪的资金流动时，及时向反洗钱行政主管部门和公安机关报告。 -/
def financialSuspicionReporting
    (suspected reportedToAntiMoneyLaunderingAuthority reportedToPolice : Bool) : Prop :=
  suspected = true →
    reportedToAntiMoneyLaunderingAuthority = true ∧ reportedToPolice = true

theorem financialSuspicionRequiresPoliceReport
    (suspected reportedToAntiMoneyLaunderingAuthority reportedToPolice : Bool)
    (h : financialSuspicionReporting suspected reportedToAntiMoneyLaunderingAuthority reportedToPolice)
    (detected : suspected = true) : reportedToPolice = true :=
  (h detected).2

example : financialSuspicionReporting true true true := by
  unfold financialSuspicionReporting
  decide
example : ¬ financialSuspicionReporting true true false := by
  unfold financialSuspicionReporting
  decide
```

</details>

> 第二十二条　曾犯有贩卖、运输毒品罪或者曾因吸食、注射毒品被强制戒毒的人员，不得开办娱乐场所或者在娱乐场所内从业。
> 娱乐场所的经营者、管理者，应当建立巡查制度，发现其场所内有涉毒违法犯罪行为的，应当立即报告公安机关并协助调查取证。
> 房屋租赁中介机构、房屋出租人、物业服务企业应当如实登记承租人及常住人的个人信息。发现利用出租屋进行毒品违法犯罪活动的，应当及时报告公安机关。
> 旅馆、娱乐场所对发生涉毒行为未尽到法定义务的，相关部门应当依法予以处罚，并依法追究相关人员责任。

[第 22 条 · 房屋租赁各主体的登记及报告 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L209)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋租赁各主体的登记及报告。如实登记承租人及常住人个人信息，发现利用出租屋从事毒品违法犯罪活动时及时向公安机关报告。 -/
def rentalRecordsAndReporting (registered: Bool) (discovered: Bool) (reported: Bool) : Prop :=
  (registered = true) ∧ (discovered = true → reported = true)

theorem rentalRecordsAndReportingRequiresConsequence (registered: Bool) (discovered: Bool) (reported: Bool)
    (h : rentalRecordsAndReporting registered discovered reported) : discovered = true → reported = true :=
  h.2

example : rentalRecordsAndReporting true false false := by unfold rentalRecordsAndReporting; decide
example : ¬ rentalRecordsAndReporting true true false := by unfold rentalRecordsAndReporting; decide
```

</details>

> 第二十三条　禁止吸食、注射毒品后驾驶机动车、船舶、轨道交通工具、航空器等。
> 公路、铁路、水路、航空等交通运输经营单位应当加强对驾驶人员的日常管理，发现驾驶人员有吸毒行为的，应当立即停止其驾驶行为，调离驾驶岗位，并向公安机关报告。
> 被查获有吸食、注射毒品后驾驶机动车、船舶、轨道交通工具、航空器行为，或者正在执行社区戒毒、强制隔离戒毒、社区康复措施，或者长期服用依赖性精神药品成瘾尚未戒除的人员，其已经取得的相关驾驶证照应当依法注销。

[第 23 条 · 运输单位发现驾驶人员有吸毒行为 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L227)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输单位发现驾驶人员有吸毒行为。发现驾驶人员有吸毒行为时，应立即停止其驾驶行为、调离岗位并报告公安机关。 -/
def transportOperatorResponse (discovered: Bool) (stoppedAndReassigned: Bool) (reported: Bool) : Prop :=
  (discovered = true → stoppedAndReassigned = true) ∧ (discovered = true → reported = true)

theorem transportOperatorResponseRequiresConsequence (discovered: Bool) (stoppedAndReassigned: Bool) (reported: Bool)
    (h : transportOperatorResponse discovered stoppedAndReassigned reported) : discovered = true → reported = true :=
  h.2

example : transportOperatorResponse true true true := by unfold transportOperatorResponse; decide
example : ¬ transportOperatorResponse true true false := by unfold transportOperatorResponse; decide
```

</details>

> 第二十五条　自治州建立涉毒人员信息化管控平台和数据库，对涉毒人员分类分级实行信息化动态管控。
> 对戒断三年未复吸人员，公安机关不再实行动态管控，由居住地乡镇人民政府或者城市街道办事处定期随访、帮扶，防止其复吸。

[第 25 条 · 戒断人员三年未复吸 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L244)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 戒断人员三年未复吸。戒断三年未复吸的，公安机关不再动态管控，由居住地乡镇政府或街道办定期随访和帮扶。 -/
def threeYearFollowUp (years: Nat) (relapsed: Bool) (dynamicControl: Bool) (localFollowUp: Bool) : Prop :=
  (3 ≤ years ∧ relapsed = false → dynamicControl = false) ∧ (3 ≤ years ∧ relapsed = false → localFollowUp = true)

theorem threeYearFollowUpRequiresConsequence (years: Nat) (relapsed: Bool) (dynamicControl: Bool) (localFollowUp: Bool)
    (h : threeYearFollowUp years relapsed dynamicControl localFollowUp) : 3 ≤ years ∧ relapsed = false → localFollowUp = true :=
  h.2

example : threeYearFollowUp 3 false false true := by unfold threeYearFollowUp; decide
example : ¬ threeYearFollowUp 3 false false false := by unfold threeYearFollowUp; decide
```

</details>

> 第二十九条　自治州、县（市）人民政府经省人民政府批准可以设置戒毒康复场所。戒毒康复场所对戒毒康复人员自愿戒毒、社区戒毒、社区康复、戒毒药物维持治疗、心理矫正等进行管理和服务，为戒毒康复人员提供必要的医疗保障和生活保障。
> 社区戒毒、社区康复人员户籍所在地或者现居住地不具备社区戒毒、社区康复条件的，经当事人同意，可以在自治州、县（市）人民政府合规设置的戒毒康复场所接受社区戒毒、社区康复。
> 自愿戒毒、社区戒毒、社区康复人员可以自愿与戒毒康复场所签订协议，到戒毒康复场所戒毒康复、生活和劳动。
> 依法可以提前解除强制隔离戒毒的人员，经本人自愿申请，可以到戒毒康复场所戒毒康复、生活和劳动。
> 戒毒康复场所应当设立专门的戒毒医疗机构，配备相应的医疗工作人员。

[第 29 条 · 康复场所的设置和生活保障 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L260)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 康复场所的设置和生活保障。州、县（市）政府经省政府批准可设场所，场所提供必要生活保障。 -/
def provincialApprovalForFacility (configured: Bool) (approved: Bool) (livingSupport: Bool) : Prop :=
  (configured = true → approved = true) ∧ (configured = true → livingSupport = true)

theorem provincialApprovalForFacilityRequiresConsequence (configured: Bool) (approved: Bool) (livingSupport: Bool)
    (h : provincialApprovalForFacility configured approved livingSupport) : configured = true → livingSupport = true :=
  h.2

example : provincialApprovalForFacility true true true := by unfold provincialApprovalForFacility; decide
example : ¬ provincialApprovalForFacility true false true := by unfold provincialApprovalForFacility; decide
```

</details>

> 第三十条　自治州、县（市）人民政府相关部门在戒毒康复场所内提供就业岗位、职业技能培训、医疗健康、民政救助等服务。
> 戒毒康复场所内的农村籍戒毒康复人员，户籍所在地的宅基地使用权、
> 农村土地承包经营权及其他的法定权利依法予以保留。

[第 30 条 · 场所内农村籍人员土地权利 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L279)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场所内农村籍人员土地权利。依法保留户籍所在地宅基地使用权，依法保留户籍所在地农村土地承包经营权。 -/
def ruralRehabilitationLandRights (homesteadUsePreserved: Bool) (contractedLandRightsPreserved: Bool) : Prop :=
  (homesteadUsePreserved = true) ∧ (contractedLandRightsPreserved = true)

theorem ruralRehabilitationLandRightsRequiresConsequence (homesteadUsePreserved: Bool) (contractedLandRightsPreserved: Bool)
    (h : ruralRehabilitationLandRights homesteadUsePreserved contractedLandRightsPreserved) : contractedLandRightsPreserved = true :=
  h.2

example : ruralRehabilitationLandRights true true := by unfold ruralRehabilitationLandRights; decide
example : ¬ ruralRehabilitationLandRights true false := by unfold ruralRehabilitationLandRights; decide
```

</details>

> 第三十四条　社区戒毒康复人员被依法拘留、逮捕的，社区戒毒康复中止，由羁押场所给予必要的戒毒治疗，被释放后继续接受社区戒毒康复。
> 社区戒毒康复人员被依法收监执行刑罚、采取强制性教育措施的，社区戒毒康复终止。

[第 34 条 · 依法拘留、逮捕与释放 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L296)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法拘留、逮捕与释放。拘留或逮捕期间中止社区戒毒康复，释放后继续接受社区戒毒康复。 -/
def communityProgrammeAfterRelease (detainedOrArrested: Bool) (released: Bool) (suspendedDuringCustody: Bool) (resumed: Bool) : Prop :=
  (detainedOrArrested = true → suspendedDuringCustody = true) ∧ (detainedOrArrested = true ∧ released = true → resumed = true)

theorem communityProgrammeAfterReleaseRequiresConsequence (detainedOrArrested: Bool) (released: Bool) (suspendedDuringCustody: Bool) (resumed: Bool)
    (h : communityProgrammeAfterRelease detainedOrArrested released suspendedDuringCustody resumed) : detainedOrArrested = true ∧ released = true → resumed = true :=
  h.2

example : communityProgrammeAfterRelease true true true true := by unfold communityProgrammeAfterRelease; decide
example : ¬ communityProgrammeAfterRelease true true true false := by unfold communityProgrammeAfterRelease; decide
```

</details>

> 第三十五条　强制隔离戒毒人员被依法收监执行刑罚、采取强制性教育措施或者被依法拘留、逮捕，在监管场所、羁押场所经过必要戒毒治疗的，强制隔离戒毒的时间连续计算;刑罚执行完毕时、解除强制性教育措施时或者释放时强制隔离戒毒尚未期满的，继续执行强制隔离戒毒。

[第 35 条 · 刑罚执行完毕、教育措施解除或释放后的执行 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L312)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 刑罚执行完毕、教育措施解除或释放后的执行。满足条文所列离开监管情形且强制隔离戒毒期限未满时，继续执行；期间具备条文所列治疗条件，期限连续计算。 -/
def unexpiredCompulsoryPeriod (eligibleTreatment: Bool) (countedContinuously: Bool) (released: Bool) (unexpired: Bool) (continued: Bool) : Prop :=
  (eligibleTreatment = true → countedContinuously = true) ∧ (released = true ∧ unexpired = true → continued = true)

theorem unexpiredCompulsoryPeriodRequiresConsequence (eligibleTreatment: Bool) (countedContinuously: Bool) (released: Bool) (unexpired: Bool) (continued: Bool)
    (h : unexpiredCompulsoryPeriod eligibleTreatment countedContinuously released unexpired continued) : released = true ∧ unexpired = true → continued = true :=
  h.2

example : unexpiredCompulsoryPeriod true true true true true := by unfold unexpiredCompulsoryPeriod; decide
example : ¬ unexpiredCompulsoryPeriod true true true true false := by unfold unexpiredCompulsoryPeriod; decide
```

</details>

> 第三十八条　戒毒康复人员在入学、就业、享受社会保障等方面不受歧视，法律法规有特别规定的除外。
> 吸毒人员在社区戒毒、社区康复和强制隔离戒毒期间的戒毒治疗、心理康复、生活保障等，符合条件的应当纳入相应的医疗保障和社会救助体系。

[第 38 条 · 反歧视和符合条件人员保障 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L327)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 反歧视和符合条件人员保障。法律法规无特别规定时在入学、就业、社会保障等方面不得歧视；有关人员符合条件时纳入相应保障或救助体系。 -/
def rehabilitationProtections (exception: Bool) (discrimination: Bool) (eligible: Bool) (covered: Bool) : Prop :=
  (exception = false → discrimination = false) ∧ (eligible = true → covered = true)

theorem rehabilitationProtectionsRequiresConsequence (exception: Bool) (discrimination: Bool) (eligible: Bool) (covered: Bool)
    (h : rehabilitationProtections exception discrimination eligible covered) : eligible = true → covered = true :=
  h.2

example : rehabilitationProtections false false true true := by unfold rehabilitationProtections; decide
example : ¬ rehabilitationProtections false false true false := by unfold rehabilitationProtections; decide
```

</details>

> 第四十三条　本条例自2019年8月1日起施行，原2001年3月25日凉山彝族自治州第八届人民代表大会第一次会议通过，2001年5月25日四川省第九届人民代表大会常务委员会第二十三次会议批准的《凉山彝族自治州施行〈四川省禁毒条例〉补充规定》同时废止。

[第 43 条 · 施行及旧补充规定废止 · 查看 Lean 形式化](凉山彝族自治州禁毒条例.lean#L343)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行及旧补充规定废止。2019年8月1日施行条例，同日废止原补充规定。 -/
def drugRegulationTransition (date: Nat) (effective: Bool) (oldRepealed: Bool) : Prop :=
  (20190801 ≤ date → effective = true) ∧ (20190801 ≤ date → oldRepealed = true)

theorem drugRegulationTransitionRequiresConsequence (date: Nat) (effective: Bool) (oldRepealed: Bool)
    (h : drugRegulationTransition date effective oldRepealed) : 20190801 ≤ date → oldRepealed = true :=
  h.2

example : drugRegulationTransition 20190801 true true := by unfold drugRegulationTransition; decide
example : ¬ drugRegulationTransition 20190801 true false := by unfold drugRegulationTransition; decide
```

</details>

### [凉山彝族自治州立法条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa)

按索引 2017-06-16 公布版本，2017-06-16 施行。

> 第三十五条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 常务委员会法制工作委员会应当将法规草案发送相关领域的人大代表、县市人民代表大会常务委员会以及有关部门、组织和专家征求意见。

[第 35 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](凉山彝族自治州立法条例.lean#L13)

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

### [凉山彝族自治州艾滋病防治条例](https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3)

索引公布日 2020-08-09，施行日 2020-09-01。

> 第一条　为了预防、控制艾滋病的传播与流行，保障公民身心健康，依据《中华人民共和国传染病防治法》、国务院《艾滋病防治条例》等有关法律、法规，结合凉山彝族自治州（以下简称自治州）实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。立法旨在预防、控制传播与流行，保障公民身心健康。 -/
def publicHealthLegislativeObjectives (preventAndControlSpread: Bool) (protectPublicHealth: Bool) : Prop :=
  (preventAndControlSpread = true) ∧ (protectPublicHealth = true)

theorem publicHealthLegislativeObjectivesRequiresConsequence (preventAndControlSpread: Bool) (protectPublicHealth: Bool)
    (h : publicHealthLegislativeObjectives preventAndControlSpread protectPublicHealth) : protectPublicHealth = true :=
  h.2

example : publicHealthLegislativeObjectives true true := by unfold publicHealthLegislativeObjectives; decide
example : ¬ publicHealthLegislativeObjectives true false := by unfold publicHealthLegislativeObjectives; decide
```

</details>

> 第三条　艾滋病防治坚持预防为主、防治结合、依法防治、科学防治的原则。采取宣传教育、预防母婴传播、预防性传播、抗病毒治疗、行为干预、禁毒戒毒、关怀救助和社会力量参与等措施，实行综合防治。

[第 3 条 · 基本原则 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基本原则。防治坚持预防为主、防治结合，坚持依法及科学防治。 -/
def preventionAndEvidence (preventionLedAndIntegrated: Bool) (lawfulAndScientific: Bool) : Prop :=
  (preventionLedAndIntegrated = true) ∧ (lawfulAndScientific = true)

theorem preventionAndEvidenceRequiresConsequence (preventionLedAndIntegrated: Bool) (lawfulAndScientific: Bool)
    (h : preventionAndEvidence preventionLedAndIntegrated lawfulAndScientific) : lawfulAndScientific = true :=
  h.2

example : preventionAndEvidence true true := by unfold preventionAndEvidence; decide
example : ¬ preventionAndEvidence true false := by unfold preventionAndEvidence; decide
```

</details>

> 第六条　自治州、县（市）人民政府及有关部门鼓励、支持、引导群众团体、企事业单位、社会组织和个人开展艾滋病防治活动，促进社会力量参与艾滋病防治工作。

[第 6 条 · 社会力量参与 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会力量参与。州、县（市）政府及部门鼓励支持社会力量开展相关活动，引导社会力量参与防治工作。 -/
def communityParticipationSupport (encourageAndSupport: Bool) (guideParticipation: Bool) : Prop :=
  (encourageAndSupport = true) ∧ (guideParticipation = true)

theorem communityParticipationSupportRequiresConsequence (encourageAndSupport: Bool) (guideParticipation: Bool)
    (h : communityParticipationSupport encourageAndSupport guideParticipation) : guideParticipation = true :=
  h.2

example : communityParticipationSupport true true := by unfold communityParticipationSupport; decide
example : ¬ communityParticipationSupport true false := by unfold communityParticipationSupport; decide
```

</details>

> 第八条　自治州、县（市）、乡（镇）人民政府应当组织开展艾滋病防治法律、法规、政策和知识，以及不歧视艾滋病病毒感染者、艾滋病病人及其家属等宣传教育。根据不同地区、不同人群的特点，开展形式多样、通俗易懂、贴近群众生活的艾滋病防治宣传教育活动，移风易俗，倡导健康文明的生活方式。

[第 8 条 · 政府宣传教育 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府宣传教育。开展法律政策、知识及反歧视宣传，按地区和人群特点采用易懂且贴近生活的形式。 -/
def accessiblePublicEducation (includeLawKnowledgeAndNondiscrimination: Bool) (tailorAccessibleMessaging: Bool) : Prop :=
  (includeLawKnowledgeAndNondiscrimination = true) ∧ (tailorAccessibleMessaging = true)

theorem accessiblePublicEducationRequiresConsequence (includeLawKnowledgeAndNondiscrimination: Bool) (tailorAccessibleMessaging: Bool)
    (h : accessiblePublicEducation includeLawKnowledgeAndNondiscrimination tailorAccessibleMessaging) : tailorAccessibleMessaging = true :=
  h.2

example : accessiblePublicEducation true true := by unfold accessiblePublicEducation; decide
example : ¬ accessiblePublicEducation true false := by unfold accessiblePublicEducation; decide
```

</details>

> 第十条　自治州、县（市）在干部培训、新招录公务员和企事业单位工作人员入职培训中，将艾滋病防治法律、法规、政策及知识等纳入教学计划和考试内容。

[第 10 条 · 干部培训和新录用人员入职培训 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 干部培训和新录用人员入职培训。纳入防治相关法律、法规、政策和知识教学，纳入相应考试。 -/
def staffTrainingAndExams (includedInSyllabus: Bool) (includedInExam: Bool) : Prop :=
  (includedInSyllabus = true) ∧ (includedInExam = true)

theorem staffTrainingAndExamsRequiresConsequence (includedInSyllabus: Bool) (includedInExam: Bool)
    (h : staffTrainingAndExams includedInSyllabus includedInExam) : includedInExam = true :=
  h.2

example : staffTrainingAndExams true true := by unfold staffTrainingAndExams; decide
example : ¬ staffTrainingAndExams true false := by unfold staffTrainingAndExams; decide
```

</details>

> 第十三条　自治州、县（市）卫生健康部门为有关部门、组织和个人开展艾滋病防治宣传教育提供专业技术指导和支持。
> 医疗卫生机构通过设置宣传栏、摆放宣传资料、提供咨询服务等方式对就诊者进行艾滋病防治宣传教育。

[第 13 条 · 宣传教育组织工作 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育组织工作。卫生健康部门提供专业指导和支持，医疗卫生机构向就诊者宣传教育。 -/
def publicEducationSupport (departmentGuidance: Bool) (institutionEducation: Bool) : Prop :=
  (departmentGuidance = true) ∧ (institutionEducation = true)

theorem publicEducationSupportRequiresConsequence (departmentGuidance: Bool) (institutionEducation: Bool)
    (h : publicEducationSupport departmentGuidance institutionEducation) : institutionEducation = true :=
  h.2

example : publicEducationSupport true true := by unfold publicEducationSupport; decide
example : ¬ publicEducationSupport true false := by unfold publicEducationSupport; decide
```

</details>

> 第十五条　实行艾滋病自愿咨询和自愿检测制度。
> 自治州、县（市）人民政府卫生健康主管部门指定医疗卫生机构为群众和就诊病人提供艾滋病咨询和艾滋病检测服务。
> 将艾滋病检测纳入重点公共场所服务人员的健康体检项目。
> 各级疾病预防控制中心设立自愿咨询检测门诊，提供免费的艾滋病咨询检测服务。
> 医疗卫生机构在开展艾滋病检测工作中，应当核实、登记检测对象的真实身份信息。
> 未经本人或者其监护人同意，任何单位或者个人不得公开或者向与艾滋病防治无关的机构和人员泄露艾滋病病毒感染者、艾滋病病人及其家属的具体身份信息。

[第 15 条 · 特定个人身份信息保密 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定个人身份信息保密。未经本人或监护人同意，不得公开身份信息，也不得向与防治无关的机构或个人泄露。 -/
def identityDisclosureProtection (consent: Bool) (published: Bool) (disclosedToUnrelated: Bool) : Prop :=
  (consent = false → published = false) ∧ (consent = false → disclosedToUnrelated = false)

theorem identityDisclosureProtectionRequiresConsequence (consent: Bool) (published: Bool) (disclosedToUnrelated: Bool)
    (h : identityDisclosureProtection consent published disclosedToUnrelated) : consent = false → disclosedToUnrelated = false :=
  h.2

example : identityDisclosureProtection false false false := by unfold identityDisclosureProtection; decide
example : ¬ identityDisclosureProtection false false true := by unfold identityDisclosureProtection; decide
```

</details>

> 第十六条　医疗保健机构将艾滋病自愿检测纳入孕期保健的内容，对孕妇提供免费的艾滋病检测。

[第 16 条 · 孕期免费检测服务 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L298)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 孕期免费检测服务。医疗保健机构将自愿检测纳入孕期保健，为孕妇提供免费检测 -/
def freeVoluntaryTestingEligibility (medicalOrHealthCareInstitution pregnantPatient voluntaryTest : Bool) : Bool := medicalOrHealthCareInstitution && pregnantPatient && voluntaryTest

theorem freeVoluntaryTestingEligibilityRequiresVoluntaryTest (x : Bool) :
    freeVoluntaryTestingEligibility true true x = x := by
  simp [freeVoluntaryTestingEligibility]

example : freeVoluntaryTestingEligibility true true true = true := by decide
example : freeVoluntaryTestingEligibility true true false = false := by decide
```

</details>

> 第十八条　医疗卫生机构实行首诊医生负责制，对检测发现的艾滋病病毒感染者和艾滋病病人，负责疫情信息登记、报告，提供相应的治疗或者转诊服务。

[第 18 条 · 首诊责任中的信息管理 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首诊责任中的信息管理。首诊医生负责对检测发现人员进行疫情信息登记，并依职责报告。 -/
def firstDiagnosisAccountability (registerCaseInformation: Bool) (reportCaseInformation: Bool) : Prop :=
  (registerCaseInformation = true) ∧ (reportCaseInformation = true)

theorem firstDiagnosisAccountabilityRequiresConsequence (registerCaseInformation: Bool) (reportCaseInformation: Bool)
    (h : firstDiagnosisAccountability registerCaseInformation reportCaseInformation) : reportCaseInformation = true :=
  h.2

example : firstDiagnosisAccountability true true := by unfold firstDiagnosisAccountability; decide
example : ¬ firstDiagnosisAccountability true false := by unfold firstDiagnosisAccountability; decide
```

</details>

> 第十九条　对确诊的艾滋病病毒感染者和艾滋病病人，医疗卫生机构的工作人员应当及时将其感染或者发病的事实告知本人，并进行医学指导;本人为无行为能力人或者限制行为能力人的，应当告知其监护人。
> 艾滋病病毒感染者和艾滋病病人在得知阳性结果后应当一个月内将感染状况告知配偶或者与其有性关系者，或者委托疾病预防控制机构代为告知其配偶或者与其有性关系者;艾滋病病毒感染者和艾滋病病人不告知或者不委托告知的，疾病预防控制机构有权告知其配偶或者与其有性关系者，并提供医学指导。

[第 19 条 · 告知确诊事实的对象 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 告知确诊事实的对象。医疗卫生机构人员及时告知本人；无行为能力或限制行为能力时告知监护人。 -/
def noticeToPatientOrGuardian (reducedCapacity: Bool) (informedPatient: Bool) (informedGuardian: Bool) : Prop :=
  (reducedCapacity = false → informedPatient = true) ∧ (reducedCapacity = true → informedGuardian = true)

theorem noticeToPatientOrGuardianRequiresConsequence (reducedCapacity: Bool) (informedPatient: Bool) (informedGuardian: Bool)
    (h : noticeToPatientOrGuardian reducedCapacity informedPatient informedGuardian) : reducedCapacity = true → informedGuardian = true :=
  h.2

example : noticeToPatientOrGuardian true false true := by unfold noticeToPatientOrGuardian; decide
example : ¬ noticeToPatientOrGuardian true false false := by unfold noticeToPatientOrGuardian; decide
```

</details>

> 第二十二条　自治州、县（市）建立卫生健康、公安、教育体育、民政、乡镇人民政府信息共享工作机制，定期互通疫情、救助、治疗、教育等工作信息。艾滋病病毒感染者和艾滋病病人信息使用单位要指定信息管理责任人，承担保密责任。
> 村（居）民委员会艾滋病防治人员在本村（居）内协助开展艾滋病病毒感染者和艾滋病病人医学随访、抗病毒治疗、行为干预和关怀救助工作。对工作过程中知悉的感染者信息，承担保密责任。

[第 22 条 · 共享信息的使用单位 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共享信息的使用单位。使用单位指定信息管理责任人，承担保密责任。 -/
def informationManagementDuties (appointManager: Bool) (protectConfidentiality: Bool) : Prop :=
  (appointManager = true) ∧ (protectConfidentiality = true)

theorem informationManagementDutiesRequiresConsequence (appointManager: Bool) (protectConfidentiality: Bool)
    (h : informationManagementDuties appointManager protectConfidentiality) : protectConfidentiality = true :=
  h.2

example : informationManagementDuties true true := by unfold informationManagementDuties; decide
example : ¬ informationManagementDuties true false := by unfold informationManagementDuties; decide
```

</details>

> 第二十三条　艾滋病病毒感染者和艾滋病病人的治疗实行属地管理。县级以上综合医疗机构应当设置分院或者专科开展艾滋病抗病毒治疗，疫情严重且有条件的乡镇卫生院可以设置艾滋病抗病毒治疗点。

[第 23 条 · 属地管理和乡镇服务点的设立条件 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L312)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地管理和乡镇服务点的设立条件。治疗实行属地管理，县级以上综合医疗机构应设置分院或者专科，乡镇卫生院在疫情严重且具备条件时可以设置服务点 -/
def townshipCareSiteAuthorized (townshipHealthCenter seriousEpidemic hasCapacity : Bool) : Bool :=
  townshipHealthCenter && seriousEpidemic && hasCapacity

def countyFacilityStructureCompliant (atLeastCountyGeneralFacility branch specialty : Bool) : Bool :=
  atLeastCountyGeneralFacility && (branch || specialty)

theorem townshipCareSiteAuthorizedBoundary : townshipCareSiteAuthorized true true true = true ∧ townshipCareSiteAuthorized true false true = false := by decide

example : countyFacilityStructureCompliant true false true = true := by decide
example : countyFacilityStructureCompliant true false false = false := by decide
```

</details>

> 第二十四条　自治州、县（市）、乡镇人民政府应当组织开展艾滋病抗病毒治疗、医学随访干预和预防艾滋病母婴传播工作。发挥乡（镇）、村（居）民委员会、村（居）民小组干部和志愿者的作用，组织动员艾滋病病毒感染者和艾滋病病人接受抗病毒治疗、医学随访干预和预防艾滋病母婴传播服务。
> 艾滋病病毒感染者和艾滋病病人应当配合医疗卫生机构，接受抗病毒治疗、医学随访干预和预防艾滋病母婴传播服务。
> 艾滋病病毒感染者和艾滋病病人离开现居住地的，外出前应当主动告知随访责任单位和随访责任人。纳入最低生活保障的艾滋病病毒感染者和艾滋病病人，其家庭人口、收入、财产状况发生变化的，县级人民政府民政部门应当及时决定增发、减发或者停发最低生活保障金。
> 艾滋病病毒感染者和艾滋病病人到医疗机构就诊，医疗卫生机构和工作人员不得以任何理由推诿或者拒绝就诊。

[第 24 条 · 低保家庭情况变动 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L169)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 低保家庭情况变动。已纳入低保的相关人员家庭人口、收入或财产变化时，县级民政部门及时决定增发、减发或停发低保金。 -/
def minimumLivingAllowanceReview (covered: Bool) (changed: Bool) (timelyDecision: Bool) : Prop :=
  (covered = true) ∧ (changed = true → timelyDecision = true)

theorem minimumLivingAllowanceReviewRequiresConsequence (covered: Bool) (changed: Bool) (timelyDecision: Bool)
    (h : minimumLivingAllowanceReview covered changed timelyDecision) : changed = true → timelyDecision = true :=
  h.2

example : minimumLivingAllowanceReview true true true := by unfold minimumLivingAllowanceReview; decide
example : ¬ minimumLivingAllowanceReview true true false := by unfold minimumLivingAllowanceReview; decide
```

</details>

> 第二十五条　县（市）、乡镇人民政府和卫生健康部门对感染艾滋病病毒的育龄妇女、孕产妇及所生儿童确定专人负责管理服务，落实预防艾滋病母婴传播综合措施。
> 夫妻一方或者双方感染艾滋病病毒的，如已达到政策规定生育子女数上限，乡镇人民政府、村（居）民委员会应当动员其落实有效的避孕措施。

[第 25 条 · 确定专人服务与达到生育政策上限时的动员职责 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L328)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确定专人服务与达到生育政策上限时的动员职责。县市、乡镇政府及卫生健康部门对感染者中的育龄妇女、孕产妇及所生儿童确定专人负责管理服务。夫妻任一方感染且已达到政策规定子女数上限时，乡镇政府和村居委会还负有本条规定的动员职责 -/
def dedicatedServiceAssignment (coveredGovernmentOrHealthDepartment coveredWomanOrChild dedicatedStaffAssigned : Bool) : Bool := coveredGovernmentOrHealthDepartment && coveredWomanOrChild && dedicatedStaffAssigned

theorem dedicatedServiceAssignmentRequiresDedicatedStaffAssigned (x : Bool) :
    dedicatedServiceAssignment true true x = x := by
  simp [dedicatedServiceAssignment]

example : dedicatedServiceAssignment true true true = true := by decide
example : dedicatedServiceAssignment true true false = false := by decide

def familyPlanningMobilizationRequired
    (townshipGovernmentOrVillageCommittee eitherSpouseInfected atPolicyMaximum : Bool) : Bool :=
  townshipGovernmentOrVillageCommittee && eitherSpouseInfected && atPolicyMaximum

example : familyPlanningMobilizationRequired true true true = true := by decide
example : familyPlanningMobilizationRequired true true false = false := by decide
```

</details>

> 第二十六条　未参加基本医疗保险并符合医疗救助条件的艾滋病病毒感染者和艾滋病病人，其艾滋病相关门诊检查费、治疗费，由医疗保障部门按规定予以救助。

[第 26 条 · 未参保人员的医疗救助 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L187)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未参保人员的医疗救助。对未参加基本医疗保险且符合救助条件的人员，医疗保障部门按规定救助相关门诊检查费、治疗费。 -/
def medicalAidCosts (insured: Bool) (eligible: Bool) (coveredCosts: Bool) : Prop :=
  (insured = false ∧ eligible = true) ∧ (coveredCosts = true)

theorem medicalAidCostsRequiresConsequence (insured: Bool) (eligible: Bool) (coveredCosts: Bool)
    (h : medicalAidCosts insured eligible coveredCosts) : coveredCosts = true :=
  h.2

example : medicalAidCosts false true true := by unfold medicalAidCosts; decide
example : ¬ medicalAidCosts false true false := by unfold medicalAidCosts; decide
```

</details>

> 第二十七条　民政、教育体育、人力资源社会保障、扶贫开发等部门，根据各自职责，对生活困难的艾滋病病毒感染者和艾滋病病人及其家庭，在生产、生活、教育等方面给予关怀救助。

[第 27 条 · 困难人员及家庭救助 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L202)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 困难人员及家庭救助。各部门依其职责对生活困难人员及家庭给予关怀，在生产、生活、教育等方面给予救助。 -/
def supportForHouseholdsInDifficulty (careForIndividualsAndFamilies: Bool) (supportProductionLivingAndEducation: Bool) : Prop :=
  (careForIndividualsAndFamilies = true) ∧ (supportProductionLivingAndEducation = true)

theorem supportForHouseholdsInDifficultyRequiresConsequence (careForIndividualsAndFamilies: Bool) (supportProductionLivingAndEducation: Bool)
    (h : supportForHouseholdsInDifficulty careForIndividualsAndFamilies supportProductionLivingAndEducation) : supportProductionLivingAndEducation = true :=
  h.2

example : supportForHouseholdsInDifficulty true true := by unfold supportForHouseholdsInDifficulty; decide
example : ¬ supportForHouseholdsInDifficulty true false := by unfold supportForHouseholdsInDifficulty; decide
```

</details>

> 第二十八条　自治州、县（市）人民政府要加强艾滋病防治基础设施建设和能力建设，根据疫情情况合理安排人员和经费投入，将艾滋病防治经费纳入本级财政预算，保障宣传教育、预防母婴传播、综合管理和艾滋病防治专业队伍的培养等工作需要。

[第 28 条 · 人力和经费保障 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L217)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人力和经费保障。州、县（市）政府结合疫情合理安排人员和投入，将相关防治经费纳入本级预算。 -/
def localBudgetForPublicHealth (needsBasedProvision: Bool) (includedInLocalBudget: Bool) : Prop :=
  (needsBasedProvision = true) ∧ (includedInLocalBudget = true)

theorem localBudgetForPublicHealthRequiresConsequence (needsBasedProvision: Bool) (includedInLocalBudget: Bool)
    (h : localBudgetForPublicHealth needsBasedProvision includedInLocalBudget) : includedInLocalBudget = true :=
  h.2

example : localBudgetForPublicHealth true true := by unfold localBudgetForPublicHealth; decide
example : ¬ localBudgetForPublicHealth true false := by unfold localBudgetForPublicHealth; decide
```

</details>

> 第二十九条　自治州、县（市）人民政府应当对直接从事艾滋病防治工作的医疗卫生单位和有其他艾滋病职业暴露风险的事业单位，在绩效工资核定时给予适当倾斜。以上单位可在同级人力资源社会保障、财政等主管部门批复的单位内部绩效工资总量内，设立“艾滋病防治岗位津贴”项目，由单位组织实施。

[第 29 条 · 单位防治岗位津贴 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L232)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位防治岗位津贴。法定相关单位可设津贴项目并组织实施，额度须在获批的内部绩效工资总量内。 -/
def publicHealthJobAllowance (established: Bool) (withinApprovedPayroll: Bool) (implementedByUnit: Bool) : Prop :=
  (established = true → implementedByUnit = true) ∧ (established = true → withinApprovedPayroll = true)

theorem publicHealthJobAllowanceRequiresConsequence (established: Bool) (withinApprovedPayroll: Bool) (implementedByUnit: Bool)
    (h : publicHealthJobAllowance established withinApprovedPayroll implementedByUnit) : established = true → withinApprovedPayroll = true :=
  h.2

example : publicHealthJobAllowance true true true := by unfold publicHealthJobAllowance; decide
example : ¬ publicHealthJobAllowance true false true := by unfold publicHealthJobAllowance; decide
```

</details>

> 第三十二条　本条例有关用语定义如下：
> （一）行为干预措施：是指能够有效减少艾滋病传播的各种措施，包括：针对经注射吸毒传播艾滋病的美沙酮维持治疗等措施；针对经性传播艾滋病的安全套推广使用措施，以及规范、方便的性病诊疗措施；针对母婴传播艾滋病的抗病毒药物预防和人工代乳品喂养等措施；早期发现感染者和有助于危险行为改变的自愿咨询检测措施；健康教育措施；提高个人规范意识以及减少危险行为的针对性同伴教育措施。
> （二）随访责任机构：艾滋病病毒感染者及病人现住址所在地医疗卫生机构，为艾滋病病毒感染者及病人随访责任机构。

[第 32 条 · 第二项随访责任机构定义 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L247)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项随访责任机构定义。随访责任机构为感染者或病人现住址所在地的医疗卫生机构。 -/
def isResponsibleFollowUpInstitution
    (isHealthInstitution : Bool) (institutionLocality currentLocality : Nat) : Prop :=
  isHealthInstitution = true ∧ institutionLocality = currentLocality

theorem followUpInstitutionInCurrentLocality
    (isHealthInstitution : Bool) (institutionLocality currentLocality : Nat)
    (h : isResponsibleFollowUpInstitution isHealthInstitution institutionLocality currentLocality) :
    institutionLocality = currentLocality :=
  h.2

example : isResponsibleFollowUpInstitution true 7 7 := by
  unfold isResponsibleFollowUpInstitution
  decide
example : ¬ isResponsibleFollowUpInstitution true 2 7 := by
  unfold isResponsibleFollowUpInstitution
  decide
```

</details>

> 第三十三条　本条例自2020年9月1日起施行。
> — 10 —
> — 9 —

[第 33 条 · 施行日期 · 查看 Lean 形式化](凉山彝族自治州艾滋病防治条例.lean#L271)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。条例自2020年9月1日起施行。 -/
def publicHealthCommencement (date: Nat) (effective: Bool) : Prop :=
  (date < 20200901 → effective = false) ∧ (20200901 ≤ date → effective = true)

theorem publicHealthCommencementRequiresConsequence (date: Nat) (effective: Bool)
    (h : publicHealthCommencement date effective) : 20200901 ≤ date → effective = true :=
  h.2

example : publicHealthCommencement 20200901 true := by unfold publicHealthCommencement; decide
example : ¬ publicHealthCommencement 20200901 false := by unfold publicHealthCommencement; decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [凉山彝族自治州中医药保护条例](原文/凉山彝族自治州中医药保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38) | 29 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [4](凉山彝族自治州中医药保护条例.lean#L11) · [第 5 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 7 条 · 完整前件与可选分支](条文补录14401.lean#L11) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 16 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 17 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 18 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [19](凉山彝族自治州中医药保护条例.lean#L29) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 27 条 · 完整前件与适用依据分支](条文补录14401.lean#L28) · [第 28 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 29 条 · 何时开始施行](条文补录14402.lean#L14) |
| [凉山彝族自治州优化营商环境条例](原文/凉山彝族自治州优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51) | 29 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14009.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14027.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14028.lean#L11) · [第 4 条 · 同一义务下的连续要求记录](条文补录14001.lean#L11) · [第 5 条 · 转引依据与办理记录](条文补录14016.lean#L10) · [第 6 条 · 限定方式与履行义务](条文补录14028.lean#L28) · [第 7 条 · 同句分段核对义务与义务](条文补录14020.lean#L12) · [第 8 条 · 触发事实下的义务记录](条文补录14011.lean#L13) · [第 9 条 · 指定主体实际经办的核对](条文补录14017.lean#L10) · [第 10 条 · 同一义务下的连续要求记录](条文补录14001.lean#L28) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 12 条 · 转引依据与办理记录](条文补录14016.lean#L26) · [第 13 条 · 适用语境与履行义务](条文补录14028.lean#L45) · [14](凉山彝族自治州优化营商环境条例.lean#L11) · [第 15 条 · 适用语境与履行义务](条文补录14028.lean#L62) · [第 16 条 · 同一义务下的连续要求记录](条文补录14001.lean#L45) · [第 17 条 · 正向行为及其限定核对](条文补录14025.lean#L12) · [第 18 条 · 机构身份与禁止事项记录](条文补录14019.lean#L10) · [第 19 条 · 同句分段核对义务与义务](条文补录14020.lean#L30) · [第 20 条 · 机构身份与应办事项记录](条文补录14019.lean#L28) · [第 21 条 · 按项核对办理要求](条文补录14013.lean#L12) · [第 22 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 23 条 · 同一义务下的连续要求记录](条文补录14001.lean#L62) · [第 24 条 · 同一义务下的连续要求记录](条文补录14001.lean#L79) · [第 25 条 · 主语或事项与履行记录](条文补录14008.lean#L12) · [第 26 条 · 适用语境与履行义务](条文补录14028.lean#L79) · [第 27 条 · 同句分段核对义务与可选行为](条文补录14020.lean#L48) · [28](凉山彝族自治州优化营商环境条例.lean#L28) · [第 29 条 · 何时开始施行](条文补录14201.lean#L14) |
| [凉山彝族自治州城市市容和环境卫生管理条例](原文/凉山彝族自治州城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef) | 60 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14009.lean#L29) · [第 2 条 · 适用语境与选择办理](条文补录14028.lean#L96) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14015.lean#L12) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 5 条 · 指定主体实际经办的核对](条文补录14017.lean#L27) · [第 6 条 · 适用语境与履行义务](条文补录14028.lean#L113) · [第 7 条 · 适用语境与履行义务](条文补录14028.lean#L130) · [第 8 条 · 机构身份与应办事项记录](条文补录14019.lean#L46) · [第 9 条 · 机构身份与应办事项记录](条文补录14019.lean#L64) · [第 10 条 · 指定主体实际经办的核对](条文补录14017.lean#L44) · [第 11 条 · 机构身份与应办事项记录](条文补录14019.lean#L82) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 13 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 14 条 · 同句分段核对可选行为与可选行为](条文补录14020.lean#L66) · [第 15 条 · 同句分段核对义务与可选行为](条文补录14020.lean#L84) · [第 16 条 · 适用语境与禁止行为](条文补录14028.lean#L147) · [第 17 条 · 主语或事项与履行记录](条文补录14008.lean#L30) · [第 18 条 · 同一义务下的连续要求记录](条文补录14001.lean#L96) · [第 19 条 · 指定事件之后的办理记录](条文补录14012.lean#L10) · [第 20 条 · 同句分段核对义务与禁止](条文补录14020.lean#L102) · [第 21 条 · 机构身份与应办事项记录](条文补录14019.lean#L100) · [22](凉山彝族自治州城市市容和环境卫生管理条例.lean#L11) · [第 23 条 · 同句分段核对义务与禁止](条文补录14020.lean#L120) · [第 24 条 · 同句分段核对可选行为与禁止](条文补录14020.lean#L138) · [第 25 条 · 主语或事项与履行记录](条文补录14008.lean#L48) · [第 26 条 · 机构身份与应办事项记录](条文补录14019.lean#L118) · [第 27 条 · 适用语境与履行义务](条文补录14028.lean#L164) · [第 28 条 · 同句分段核对义务与禁止](条文补录14020.lean#L156) · [第 29 条 · 适用语境与履行义务](条文补录14028.lean#L181) · [第 30 条 · 条件与行为同案核对](条文补录14018.lean#L11) · [第 31 条 · 选项中的两项关联记录](条文补录14014.lean#L12) · [第 32 条 · 适用语境与履行义务](条文补录14028.lean#L198) · [第 33 条 · 义务和禁令分句分别核对](条文补录14029.lean#L12) · [第 34 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L9) · [第 35 条 · 触发事实下的义务记录](条文补录14011.lean#L30) · [第 36 条 · 同句分段核对义务与义务](条文补录14020.lean#L174) · [第 37 条 · 完整前件与禁止分支](条文补录14005.lean#L11) · [第 38 条 · 适用语境与禁止行为](条文补录14028.lean#L215) · [第 39 条 · 指定主体实际经办的核对](条文补录14017.lean#L61) · [第 40 条 · 指定主体实际经办的核对](条文补录14017.lean#L78) · [第 41 条 · 指定主体实际经办的核对](条文补录14017.lean#L95) · [第 42 条 · 机构身份与应办事项记录](条文补录14019.lean#L136) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 44 条 · 义务和禁令分句分别核对](条文补录14029.lean#L28) · [45](凉山彝族自治州城市市容和环境卫生管理条例.lean#L30) · [第 46 条 · 机构身份与应办事项记录](条文补录14019.lean#L154) · [第 47 条 · 机构身份与应办事项记录](条文补录14019.lean#L172) · [第 48 条 · 机构身份与应办事项记录](条文补录14019.lean#L190) · [第 49 条 · 同一义务下的连续要求记录](条文补录14001.lean#L113) · [第 50 条 · 按项核对可选方式](条文补录14013.lean#L29) · [第 51 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 52 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 53 条 · 适用语境与选择办理](条文补录14028.lean#L232) · [第 54 条 · 两处明示条件及对应事项核对](条文补录14004.lean#L12) · [第 55 条 · 完整前件与适用依据分支](条文补录14005.lean#L28) · [第 56 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 57 条 · 责令事项及前提核对](条文补录14006.lean#L11) · [第 58 条 · 责令事项及前提核对](条文补录14006.lean#L29) · [第 59 条 · 转引依据与办理记录](条文补录14016.lean#L42) · [第 60 条 · 何时开始施行](条文补录14201.lean#L28) |
| [凉山彝族自治州安宁河流域保护条例](原文/凉山彝族自治州安宁河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75) | 70 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14009.lean#L47) · [第 2 条 · 完整前件与适用依据分支](条文补录14005.lean#L45) · [第 3 条 · 主语或事项与履行记录](条文补录14008.lean#L66) · [第 4 条 · 同一义务下的连续要求记录](条文补录14001.lean#L130) · [第 5 条 · 指定主体实际经办的核对](条文补录14017.lean#L112) · [第 6 条 · 分工和事项分别核对](条文补录15002.lean#L10) · [第 7 条 · 机构身份与应办事项记录](条文补录14019.lean#L208) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 9 条 · 机构身份与应办事项记录](条文补录14019.lean#L226) · [第 10 条 · 转引依据与办理记录](条文补录14016.lean#L58) · [第 11 条 · 机构身份与应办事项记录](条文补录14019.lean#L244) · [第 12 条 · 机构身份与应办事项记录](条文补录14019.lean#L262) · [第 13 条 · 适用语境与履行义务](条文补录14028.lean#L249) · [第 14 条 · 机构身份与应办事项记录](条文补录14019.lean#L280) · [第 15 条 · 机构身份与应办事项记录](条文补录14019.lean#L298) · [第 16 条 · 适用语境与履行义务](条文补录14028.lean#L266) · [第 17 条 · 机构身份与应办事项记录](条文补录14019.lean#L316) · [第 18 条 · 应为事项正反记录核对](条文补录14003.lean#L12) · [19](凉山彝族自治州安宁河流域保护条例.lean#L11) · [第 20 条 · 机构身份与应办事项记录](条文补录14019.lean#L334) · [21](凉山彝族自治州安宁河流域保护条例.lean#L58) · [第 22 条 · 适用语境与履行义务](条文补录14028.lean#L283) · [第 23 条 · 机构身份与应办事项记录](条文补录14019.lean#L352) · [第 24 条 · 机构身份与应办事项记录](条文补录14019.lean#L370) · [第 25 条 · 机构身份与应办事项记录](条文补录14019.lean#L388) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 27 条 · 指定主体实际经办的核对](条文补录14017.lean#L129) · [第 28 条 · 同句分段核对义务与义务](条文补录14020.lean#L192) · [第 29 条 · 机构身份与应办事项记录](条文补录14019.lean#L406) · [第 30 条 · 机构身份与应办事项记录](条文补录14019.lean#L424) · [第 31 条 · 主语或事项与履行记录](条文补录14802.lean#L12) · [第 32 条 · 机构身份与应办事项记录](条文补录14019.lean#L442) · [第 33 条 · 同一义务下的连续要求记录](条文补录14001.lean#L147) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 35 条 · 加强工作力度核对](条文补录15003.lean#L13) · [第 36 条 · 机构身份与应办事项记录](条文补录14019.lean#L460) · [37](凉山彝族自治州安宁河流域保护条例.lean#L29) · [第 38 条 · 加强工作力度核对](条文补录14022.lean#L13) · [第 39 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 40 条 · 机构身份与应办事项记录](条文补录14019.lean#L478) · [第 41 条 · 机构身份与应办事项记录](条文补录14019.lean#L496) · [第 42 条 · 完整前件与指定办理分支](条文补录14005.lean#L62) · [第 43 条 · 机构身份与应办事项记录](条文补录14019.lean#L514) · [第 44 条 · 义务履行逐份记录核对](条文补录14026.lean#L12) · [第 45 条 · 机构身份与应办事项记录](条文补录14019.lean#L532) · [第 46 条 · 机构身份与应办事项记录](条文补录14019.lean#L550) · [第 47 条 · 机构身份与应办事项记录](条文补录14019.lean#L568) · [第 48 条 · 机构身份与应办事项记录](条文补录14019.lean#L586) · [第 49 条 · 机构身份与应办事项记录](条文补录14019.lean#L604) · [第 50 条 · 工作措施与目标分列核对](条文补录15004.lean#L12) · [第 51 条 · 指定主体实际经办的核对](条文补录14017.lean#L146) · [第 52 条 · 适用语境与履行义务](条文补录14028.lean#L300) · [第 53 条 · 机构身份与应办事项记录](条文补录14019.lean#L622) · [第 54 条 · 机构身份与应办事项记录](条文补录14019.lean#L640) · [第 55 条 · 机构身份与应办事项记录](条文补录14019.lean#L658) · [第 56 条 · 适用语境与履行义务](条文补录14028.lean#L317) · [第 57 条 · 机构身份与应办事项记录](条文补录14019.lean#L676) · [第 58 条 · 两项政策用词核对](条文补录14024.lean#L10) · [第 59 条 · 机构身份与应办事项记录](条文补录14019.lean#L694) · [第 60 条 · 适用语境与履行义务](条文补录14028.lean#L334) · [第 61 条 · 工作措施与目标分列核对](条文补录14023.lean#L12) · [第 62 条 · 适用语境与履行义务](条文补录14028.lean#L351) · [第 63 条 · 适用语境与履行义务](条文补录14028.lean#L368) · [第 64 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 65 条 · 明示主体的整句履行义务](条文补录15005.lean#L11) · [第 66 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 67 条 · 处理依据转引核对](条文补录14006.lean#L47) · [第 68 条 · 责令事项及前提核对](条文补录14006.lean#L65) · [第 69 条 · 责令事项及前提核对](条文补录14006.lean#L83) · [第 70 条 · 何时开始施行](条文补录14201.lean#L42) |
| [凉山彝族自治州文明行为促进条例](原文/凉山彝族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14009.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录14027.lean#L26) · [第 3 条 · 协同原则与两端核对](条文补录14021.lean#L11) · [第 4 条 · 机构身份与职责记录](条文补录14019.lean#L712) · [第 5 条 · 机构身份与应办事项记录](条文补录14019.lean#L730) · [第 6 条 · 适用语境与履行义务](条文补录14028.lean#L385) · [第 7 条 · 同一义务下的连续要求记录](条文补录14001.lean#L164) · [第 8 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 13 条 · 逐项要求的履行记录](条文补录14010.lean#L12) · [第 14 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 15 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L28) · [第 16 条 · 逐项要求的履行记录](条文补录14010.lean#L29) · [第 17 条 · 首项核对办理要求](条文补录17501.lean#L12) · [18](凉山彝族自治州文明行为促进条例.lean#L11) · [19](凉山彝族自治州文明行为促进条例.lean#L26) · [第 20 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L88) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 22 条 · 指定主体实际经办的核对](条文补录14017.lean#L163) · [第 23 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L107) · [第 24 条 · 工作措施与目标分列核对](条文补录14023.lean#L31) · [第 25 条 · 同一义务下的连续要求记录](条文补录14001.lean#L181) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 29 条 · 适用语境与履行义务](条文补录14028.lean#L402) · [第 30 条 · 机构身份与应办事项记录](条文补录14019.lean#L748) · [第 31 条 · 工作措施与目标分列核对](条文补录14023.lean#L50) · [第 32 条 · 机构身份与应办事项记录](条文补录14019.lean#L766) · [第 33 条 · 适用语境与履行义务](条文补录14028.lean#L419) · [第 34 条 · 适用语境与履行义务](条文补录14028.lean#L436) · [第 35 条 · 处理依据转引核对](条文补录14006.lean#L101) · [第 36 条 · 处分对象与直接责任核对](条文补录14007.lean#L11) · [第 37 条 · 何时开始施行](条文补录14201.lean#L56) |
| [凉山彝族自治州森林草原防灭火条例](原文/凉山彝族自治州森林草原防灭火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b3408dbb24b3) | 52 | [1](凉山彝族自治州森林草原防灭火条例.lean#L66) · [2](凉山彝族自治州森林草原防灭火条例.lean#L80) · [3](凉山彝族自治州森林草原防灭火条例.lean#L94) · [4](凉山彝族自治州森林草原防灭火条例.lean#L108) · [5](凉山彝族自治州森林草原防灭火条例.lean#L11) · [6](凉山彝族自治州森林草原防灭火条例.lean#L122) · [7](凉山彝族自治州森林草原防灭火条例.lean#L34) · [8](凉山彝族自治州森林草原防灭火条例.lean#L138) · [9](凉山彝族自治州森林草原防灭火条例.lean#L158) · [10](凉山彝族自治州森林草原防灭火条例.lean#L173) · [11](凉山彝族自治州森林草原防灭火条例.lean#L198) · [12](凉山彝族自治州森林草原防灭火条例.lean#L213) · [13](凉山彝族自治州森林草原防灭火条例.lean#L227) · [14](凉山彝族自治州森林草原防灭火条例.lean#L241) · [15](凉山彝族自治州森林草原防灭火条例.lean#L261) · [16](凉山彝族自治州森林草原防灭火条例.lean#L276) · [17](凉山彝族自治州森林草原防灭火条例.lean#L293) · [18](凉山彝族自治州森林草原防灭火条例.lean#L319) · [19](凉山彝族自治州森林草原防灭火条例.lean#L333) · [20](凉山彝族自治州森林草原防灭火条例.lean#L355) · [21](凉山彝族自治州森林草原防灭火条例.lean#L370) · [22](凉山彝族自治州森林草原防灭火条例.lean#L390) · [23](凉山彝族自治州森林草原防灭火条例.lean#L404) · [24](凉山彝族自治州森林草原防灭火条例.lean#L424) · [25](凉山彝族自治州森林草原防灭火条例.lean#L439) · [26](凉山彝族自治州森林草原防灭火条例.lean#L453) · [27](凉山彝族自治州森林草原防灭火条例.lean#L467) · [28](凉山彝族自治州森林草原防灭火条例.lean#L485) · [29](凉山彝族自治州森林草原防灭火条例.lean#L499) · [30](凉山彝族自治州森林草原防灭火条例.lean#L513) · [31](凉山彝族自治州森林草原防灭火条例.lean#L528) · [32](凉山彝族自治州森林草原防灭火条例.lean#L548) · [33](凉山彝族自治州森林草原防灭火条例.lean#L564) · [34](凉山彝族自治州森林草原防灭火条例.lean#L579) · [35](凉山彝族自治州森林草原防灭火条例.lean#L595) · [36](凉山彝族自治州森林草原防灭火条例.lean#L619) · [37](凉山彝族自治州森林草原防灭火条例.lean#L633) · [38](凉山彝族自治州森林草原防灭火条例.lean#L647) · [39](凉山彝族自治州森林草原防灭火条例.lean#L664) · [40](凉山彝族自治州森林草原防灭火条例.lean#L679) · [41](凉山彝族自治州森林草原防灭火条例.lean#L700) · [42](凉山彝族自治州森林草原防灭火条例.lean#L714) · [43](凉山彝族自治州森林草原防灭火条例.lean#L732) · [44](凉山彝族自治州森林草原防灭火条例.lean#L749) · [45](凉山彝族自治州森林草原防灭火条例.lean#L764) · [46](凉山彝族自治州森林草原防灭火条例.lean#L778) · [47](凉山彝族自治州森林草原防灭火条例.lean#L792) · [48](凉山彝族自治州森林草原防灭火条例.lean#L806) · [49](凉山彝族自治州森林草原防灭火条例.lean#L835) · [50](凉山彝族自治州森林草原防灭火条例.lean#L852) · [51](凉山彝族自治州森林草原防灭火条例.lean#L871) · [52](凉山彝族自治州森林草原防灭火条例.lean#L885) |
| [凉山彝族自治州民族团结进步条例](原文/凉山彝族自治州民族团结进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [3](凉山彝族自治州民族团结进步条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L16) · [第 7 条 · 并列义务](条文补录401.lean#L15) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L20) · [10](凉山彝族自治州民族团结进步条例.lean#L26) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L13) · [12](凉山彝族自治州民族团结进步条例.lean#L41) · [13](凉山彝族自治州民族团结进步条例.lean#L56) · [第 14 条 · 普遍禁止](条文补录701.lean#L27) · [15](凉山彝族自治州民族团结进步条例.lean#L71) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 义务](行为规范001.lean#L24) · [19](凉山彝族自治州民族团结进步条例.lean#L86) · [第 20 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [21](凉山彝族自治州民族团结进步条例.lean#L111) · [第 22 条 · 并列行为核对](条文补录2301.lean#L12) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L12) · [24](凉山彝族自治州民族团结进步条例.lean#L126) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [27](凉山彝族自治州民族团结进步条例.lean#L141) · [28](凉山彝族自治州民族团结进步条例.lean#L161) · [第 29 条 · 法律法规转致](条文补录1001.lean#L13) · [30](凉山彝族自治州民族团结进步条例.lean#L182) · [第 31 条 · 何时开始施行](条文补录001.lean#L14) |
| [凉山彝族自治州电动自行车管理条例](原文/凉山彝族自治州电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8) | 32 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14027.lean#L41) · [第 3 条 · 同一义务下的连续要求记录](条文补录14001.lean#L198) · [第 4 条 · 指定主体实际经办的核对](条文补录14017.lean#L180) · [第 5 条 · 同一义务下的连续要求记录](条文补录14001.lean#L215) · [6](凉山彝族自治州电动自行车管理条例.lean#L11) · [第 7 条 · 逐项要求的履行记录](条文补录14010.lean#L46) · [第 8 条 · 完整前件与应办分支](条文补录14005.lean#L79) · [第 9 条 · 列举禁令的行为命中](条文补录14010.lean#L63) · [第 10 条 · 同一义务下的连续要求记录](条文补录14001.lean#L232) · [第 11 条 · 义务履行逐份记录核对](条文补录14026.lean#L30) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [13](凉山彝族自治州电动自行车管理条例.lean#L26) · [第 14 条 · 在字限定与同案行为核对](条文补录14801.lean#L11) · [第 15 条 · 同一义务下的连续要求记录](条文补录14001.lean#L249) · [第 16 条 · 按项核对办理要求](条文补录14013.lean#L46) · [第 17 条 · 列举禁令的行为命中](条文补录14010.lean#L80) · [第 18 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 19 条 · 分句条件义务](条文补录14002.lean#L14) · [第 20 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 21 条 · 机构身份与应办事项记录](条文补录14019.lean#L784) · [第 22 条 · 同句分段核对禁止与禁止](条文补录14020.lean#L210) · [第 23 条 · 正向行为及其限定核对](条文补录14025.lean#L28) · [第 24 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 26 条 · 处理依据转引核对](条文补录14006.lean#L119) · [第 27 条 · 处罚条件及认定核对](条文补录14006.lean#L137) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 30 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L65) · [第 31 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L83) · [32](施行日期.lean#L1) |
| [凉山彝族自治州禁毒条例](原文/凉山彝族自治州禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a) | 43 | [1](凉山彝族自治州禁毒条例.lean#L11) · [2](凉山彝族自治州禁毒条例.lean#L26) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [4](凉山彝族自治州禁毒条例.lean#L41) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [7](凉山彝族自治州禁毒条例.lean#L65) · [8](凉山彝族自治州禁毒条例.lean#L80) · [第 9 条 · 义务](行为规范001.lean#L31) · [第 10 条 · 义务](行为规范001.lean#L35) · [11](凉山彝族自治州禁毒条例.lean#L95) · [12](凉山彝族自治州禁毒条例.lean#L110) · [第 13 条 · 开展活动](条文补录1701.lean#L12) · [14](凉山彝族自治州禁毒条例.lean#L128) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [17](凉山彝族自治州禁毒条例.lean#L368) · [18](凉山彝族自治州禁毒条例.lean#L143) · [19](凉山彝族自治州禁毒条例.lean#L168) · [第 20 条 · 期限余量](数值规则.lean#L11) · [21](凉山彝族自治州禁毒条例.lean#L184) · [22](凉山彝族自治州禁毒条例.lean#L209) · [23](凉山彝族自治州禁毒条例.lean#L227) · [第 24 条 · 条件义务](条文补录401.lean#L28) · [25](凉山彝族自治州禁毒条例.lean#L244) · [第 26 条 · 办理程度核对](条文补录2501.lean#L13) · [第 27 条 · 未满周岁](条文补录101.lean#L13) · [第 28 条 · 阶段义务](条文补录501.lean#L15) · [29](凉山彝族自治州禁毒条例.lean#L260) · [30](凉山彝族自治州禁毒条例.lean#L279) · [第 31 条 · 职责分工事项](条文补录801.lean#L11) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L31) · [第 33 条 · 义务](行为规范001.lean#L39) · [34](凉山彝族自治州禁毒条例.lean#L296) · [35](凉山彝族自治州禁毒条例.lean#L312) · [第 36 条 · 义务](行为规范001.lean#L43) · [第 37 条 · 鼓励和支持措施的记录](条文补录21101.lean#L69) · [38](凉山彝族自治州禁毒条例.lean#L327) · [第 39 条 · 并列三项任务](条文补录1101.lean#L13) · [第 40 条 · 义务](行为规范001.lean#L47) · [第 41 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L26) · [43](凉山彝族自治州禁毒条例.lean#L343) |
| [凉山彝族自治州立法条例](原文/凉山彝族自治州立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 主体许可行为](条文补录901.lean#L12) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L54) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 9 条 · 直接负责事项](条文补录801.lean#L26) · [第 10 条 · 明确事项核对](条文补录3001.lean#L12) · [第 11 条 · 办理管理主体](条文补录2201.lean#L12) · [第 12 条 · 报告报送要求](条文补录2401.lean#L11) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 15 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 分句条件义务](条文补录601.lean#L14) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 21 条 · 并列行为核对](条文补录2301.lean#L40) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 23 条 · 过半数](条文补录101.lean#L25) · [第 24 条 · 条件义务](条文补录401.lean#L41) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 26 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 31 条 · 条件义务](条文补录401.lean#L54) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 33 条 · 阶段义务](条文补录501.lean#L28) · [第 34 条 · 报告报送要求](条文补录2401.lean#L24) · [35](凉山彝族自治州立法条例.lean#L13) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 37 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 38 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 39 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 40 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 41 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 42 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 43 条 · 条件义务](条文补录401.lean#L67) · [第 44 条 · 日数余量](条文补录001.lean#L27) · [第 45 条 · 分句条件义务](条文补录601.lean#L27) · [第 46 条 · 任一情形](条文补录001.lean#L44) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 48 条 · 条件许可行为](条文补录901.lean#L25) · [第 49 条 · 阶段义务](条文补录501.lean#L41) · [第 50 条 · 办理管理主体](条文补录2201.lean#L25) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 52 条 · 何时开始施行](条文补录14201.lean#L70) |
| [凉山彝族自治州艾滋病防治条例](原文/凉山彝族自治州艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3) | 33 | [1](凉山彝族自治州艾滋病防治条例.lean#L11) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [3](凉山彝族自治州艾滋病防治条例.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [6](凉山彝族自治州艾滋病防治条例.lean#L41) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L12) · [8](凉山彝族自治州艾滋病防治条例.lean#L56) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [10](凉山彝族自治州艾滋病防治条例.lean#L71) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L38) · [13](凉山彝族自治州艾滋病防治条例.lean#L86) · [第 14 条 · 并列两项任务](条文补录1101.lean#L26) · [15](凉山彝族自治州艾滋病防治条例.lean#L102) · [16](凉山彝族自治州艾滋病防治条例.lean#L298) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L49) · [18](凉山彝族自治州艾滋病防治条例.lean#L122) · [19](凉山彝族自治州艾滋病防治条例.lean#L137) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 21 条 · 直接负责事项](条文补录801.lean#L56) · [22](凉山彝族自治州艾滋病防治条例.lean#L153) · [23](凉山彝族自治州艾滋病防治条例.lean#L312) · [24](凉山彝族自治州艾滋病防治条例.lean#L169) · [25](凉山彝族自治州艾滋病防治条例.lean#L328) · [26](凉山彝族自治州艾滋病防治条例.lean#L187) · [27](凉山彝族自治州艾滋病防治条例.lean#L202) · [28](凉山彝族自治州艾滋病防治条例.lean#L217) · [29](凉山彝族自治州艾滋病防治条例.lean#L232) · [第 30 条 · 逐年办理](条文补录1201.lean#L13) · [第 31 条 · 处理依据转引核对](条文补录15001.lean#L11) · [32](凉山彝族自治州艾滋病防治条例.lean#L247) · [33](凉山彝族自治州艾滋病防治条例.lean#L271) |
