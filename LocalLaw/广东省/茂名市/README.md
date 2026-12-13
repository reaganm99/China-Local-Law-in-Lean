# 茂名市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 710 / 710 个可计条号，其中 695 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [茂名市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587)

按索引 2024-08-02 公布版本，2024-08-02 施行。

> 第十三条　有权提出地方性法规案的机关或者人员向常务委员会提出年度立法计划建议项目的，应当在每年第三季度提出，同时提交立法建议书，其内容应当包括：建议制定地方性法规的名称、立法必要性、可行性、合法性，需要解决的主要问题和拟采取的对策。

[第 13 条 · 建议提交时点及建议书内容 · 查看 Lean 形式化](茂名市制定地方性法规条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建议提交时点及建议书内容。有权提案者向常委会提交年度计划建议，应于第三季度同时提交载有法规名称、必要性、可行性、合法性、主要问题和拟采取对策的建议书 -/
def annualProposalSubmittedProperly (quarter : Nat)
    (authorized simultaneous title necessity feasibility legality problems solutions : Bool) : Bool :=
  authorized && decide (quarter = 3) && simultaneous && title && necessity &&
    feasibility && legality && problems && solutions

theorem fourthQuarterOutsideWindow (a b c d e f g h : Bool) :
    annualProposalSubmittedProperly 4 a b c d e f g h = false := by
  cases a <;> rfl

example : annualProposalSubmittedProperly 3 true true true true true true true true = true := by decide
example : annualProposalSubmittedProperly 3 true true true true true true true false = false := by decide
```

</details>

> 第四十二条　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和市人民代表大会有关的专门委员会的审议报告或者常务委员会有关的工作机构的初步审查报告；常务委员会分组会议就法规草案的必要性、可行性、合法性及法规案主要问题等进行初步审议。

[第 42 条 · 全体会议听取材料及分组初审 · 查看 Lean 形式化](茂名市制定地方性法规条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全体会议听取材料及分组初审。第一次审议应在全体会议听取提案人说明和专委会审议报告或常委会工作机构初审报告，并在分组会议初审必要性、可行性、合法性及主要问题 -/
def firstReadingProcedure (proponent committeeReport workingBodyReport groupNecessity
    groupFeasibility groupLegality groupMainIssues : Bool) : Bool :=
  proponent && (committeeReport || workingBodyReport) && groupNecessity && groupFeasibility &&
    groupLegality && groupMainIssues

theorem alternativeReportStillNeedsProponent (p : Bool) :
    firstReadingProcedure p false true true true true true = p := by
  cases p <;> rfl

example : firstReadingProcedure true false true true true true true = true := by decide
example : firstReadingProcedure true true false true true true false = false := by decide
```

</details>

> 第五十三条　常务委员会有关的工作机构应当将法规草案发送相关领域的市人民代表大会代表，区、县级市人民代表大会常务委员会以及有关机关、组织和专家征求意见。征求意见的时间一般不少于十五天。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。

[第 53 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](茂名市制定地方性法规条例.lean#L13)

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

### [茂名市化橘红保护发展条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第十二条　化州柚种苗生产应当严格执行种苗检验、检疫规程，经检验、检疫不符合标准的，不得作为种苗使用。
> 禁止假冒化州柚良种繁育基地种苗产品。

[第 12 条 · 种苗使用及禁止假冒 · 查看 Lean 形式化](茂名市化橘红保护发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 种苗使用及禁止假冒。种苗检验和检疫均须达标，并禁止假冒良种繁育基地种苗产品 -/
def meetsSeedlingUseConditions (inspectionPassed quarantinePassed counterfeit : Bool) : Bool :=
  inspectionPassed && quarantinePassed && !counterfeit

theorem failedQuarantineBarsUse (inspectionPassed counterfeit : Bool) :
    meetsSeedlingUseConditions inspectionPassed false counterfeit = false := by
  cases inspectionPassed <;> rfl

example : meetsSeedlingUseConditions true true false = true := by decide
example : meetsSeedlingUseConditions true true true = false := by decide
```

</details>

> 第十七条　化州柚种植企业、合作社应当根据化州柚的生长特点，科学合理使用以有机肥为主体的肥料，优先采用生物防治方法进行病虫害防治，保证化州柚产品符合质量标准。

[第 17 条 · 企业和合作社的产品质量义务 · 查看 Lean 形式化](茂名市化橘红保护发展条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业和合作社的产品质量义务。对种植企业和合作社核对所产化州柚是否符合质量标准 -/
inductive Grower where
  | enterprise | cooperative | other
  deriving DecidableEq

def qualityDutyViolated (grower : Grower) (meetsQualityStandard : Bool) : Bool :=
  (grower == .enterprise || grower == .cooperative) && !meetsQualityStandard

theorem nonconformingProductFailsQualityDuty (grower : Grower)
    (covered : grower = .enterprise ∨ grower = .cooperative) :
    qualityDutyViolated grower false = true := by
  rcases covered with h | h <;> subst grower <;> rfl

example : qualityDutyViolated .enterprise false = true := by decide
example : qualityDutyViolated .cooperative true = false := by decide
```

</details>

> 第四十二条　市、化州市农业农村主管部门应当根据国家、省公告的产品质量技术要求和化州柚种植技术规程，对化州柚种苗选育、良种繁育、标准种植等进行指导，加强对农药、化肥等投入品使用的监督管理，并组织开展种植技能培训。

[第 42 条 · 农业农村主管部门的指导、监管和培训 · 查看 Lean 形式化](茂名市化橘红保护发展条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业农村主管部门的指导、监管和培训。市、化州市农业农村主管部门应依据所涉质量技术要求及种植技术规程进行指导，并加强投入品使用监管、组织种植技能培训 -/
def dutiesCompleted (guidanceAccordingToRequirements inputUseSupervised trainingOrganized : Bool) : Bool :=
  guidanceAccordingToRequirements && inputUseSupervised && trainingOrganized

theorem trainingRequired (guidanceAccordingToRequirements inputUseSupervised : Bool) :
    dutiesCompleted guidanceAccordingToRequirements inputUseSupervised false = false := by
  cases guidanceAccordingToRequirements <;> cases inputUseSupervised <;> rfl

example : dutiesCompleted true true true = true := by decide
example : dutiesCompleted true true false = false := by decide
```

</details>

### [茂名市危险化学品道路运输管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34)

索引公布日 2020-10-28，施行日 2021-02-01。

> 第一条　为了加强危险化学品道路运输管理，保障人民群众生命、财产安全，保护环境，根据《中华人民共和国安全生产法》《中华人民共和国道路运输条例》《危险化学品安全管理条例》和其他有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。本条例兼顾加强管理、保障生命和财产安全以及环境保护。 -/
def statedAims (management life property environment : Bool) : Bool :=
  management && life && property && environment

theorem environment_required_for_stated_aims (management life property : Bool) :
    statedAims management life property false = false := by
  simp [statedAims]

example : statedAims true true true true = true := by decide
example : statedAims true true true false = false := by decide
```

</details>

> 第二条　本条例适用于本市行政区域内从事危险化学品道路运输、装卸和相关服务，以及相关监督管理活动。
> 本条例所称危险化学品道路运输，是指使用专用车辆通过道路运输危险化学品的作业全过程。
> 本条例所称专用车辆，是指符合特定技术条件和要求，从事危险化学品道路运输的载货汽车。
> 本条例所称危险化学品是指国务院有关部门依法确定并公布的危险化学品目录范围内的物品。
> 法律、法规对剧毒化学品、民用爆炸物品的道路运输另有规定的，从其规定。

[第 2 条 · 第一款 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。市域内的道路运输、装卸、相关服务和监督管理活动属于本条例的活动范围 -/
def activityInScope (inCity roadTransport loading relatedService supervision : Bool) : Bool :=
  inCity && (roadTransport || loading || relatedService || supervision)

theorem activityInScope_criterion (a b c d : Bool) : activityInScope false a b c d = false := by
  rfl

example : activityInScope true false false false true = true := by decide
example : activityInScope false true true true true = false := by decide
```

</details>

> 第三条　危险化学品道路运输管理，应当坚持安全第一、预防为主、综合治理、便利运输的原则，大力推广现代信息科技管理手段，保障危险化学品道路运输有序、安全。

[第 3 条 · 管理原则 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。危险化学品道路运输管理应兼顾安全第一、预防为主、综合治理和便利运输 -/
def managementPrinciples (safetyFirst prevention integratedGovernance transportConvenience : Bool) : Bool :=
  safetyFirst && prevention && integratedGovernance && transportConvenience

theorem managementPrinciples_criterion (p g c : Bool) : managementPrinciples false p g c = false := by
  rfl

example : managementPrinciples true true true true = true := by decide
example : managementPrinciples true true true false = false := by decide
```

</details>

> 第六条　市、区（县级市）人民政府应当将危险化学品道路运输管理工作所需经费纳入年度本级财政预算。

[第 6 条 · 年度财政预算 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度财政预算。市和区（县级市）人民政府分别将管理工作经费纳入年度本级财政预算。 -/
def budgetEntryValid (includesNeededFunds currentAnnualBudget sameGovernmentLevel : Bool) : Bool :=
  includesNeededFunds && currentAnnualBudget && sameGovernmentLevel

theorem wrong_level_excluded (included annual : Bool) :
    budgetEntryValid included annual false = false := by
  simp [budgetEntryValid]

example : budgetEntryValid true true true = true := by decide
example : budgetEntryValid true false true = false := by decide
```

</details>

> 第八条　从事危险化学品道路运输的企业或者单位是危险化学品道路运输安全的责任主体，其主要负责人对本企业或者单位的危险化学品道路运输安全工作全面负责。

[第 8 条 · 责任主体和主要负责人 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任主体和主要负责人。从事危险化学品道路运输的企业或单位是安全责任主体，其主要负责人负全面责任 -/
inductive SafetyResponsibility where
  | operatingOrganization
  | principalOfOperatingOrganization
  | otherPerson

def safetyObligations (r : SafetyResponsibility) : Bool × Bool :=
  match r with
  | .operatingOrganization => (true, false)
  | .principalOfOperatingOrganization => (false, true)
  | .otherPerson => (false, false)

theorem principalAndOrganization :
    (safetyObligations .operatingOrganization).1 = true ∧
    (safetyObligations .principalOfOperatingOrganization).2 = true :=
  ⟨rfl, rfl⟩

example : safetyObligations .principalOfOperatingOrganization = (false, true) := by decide
example : safetyObligations .otherPerson = (false, false) := by decide
```

</details>

> 第十条　从事危险化学品道路运输的企业或者单位应当具备法律、法规等规定的条件，并依法取得危险货物道路运输许可。
> 通过道路运输危险化学品的，托运人应当委托依法取得相应类别危险货物道路运输许可的企业承运。

[第 10 条 · 两款的许可条件 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款的许可条件。运输企业或单位须符合规定条件并依法取得许可，托运人须委托取得相应类别许可的企业 -/
def transportLicenseConditions (statutoryConditions licensed matchingCategory carrierIsEnterprise : Bool) : Bool :=
  statutoryConditions && licensed && matchingCategory && carrierIsEnterprise

theorem transportLicenseConditions_criterion (s l e : Bool) : transportLicenseConditions s l false e = false := by
  cases s <;> cases l <;> rfl

example : transportLicenseConditions true true true true = true := by decide
example : transportLicenseConditions true true false true = false := by decide
```

</details>

> 第十一条　危险化学品道路运输企业或者单位应当建立健全安全生产责任制、从业人员管理制度、教育培训制度、车辆管理及车辆动态监控制度、停车场管理制度、应急救援预案制度、安全生产作业规程、安全事故报告和处理制度等安全生产管理制度和职业卫生管理制度。

[第 11 条 · 列明的制度和规程 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明的制度和规程。运输企业或单位须建立安全生产责任、从业人员、教育培训、车辆管理和动态监控、停车场、应急救援预案、安全生产作业规程、事故报告处理及职业卫生管理制度 -/
def managementSystems (responsibility personnel training vehicles vehicleMonitoring parking emergencyPlan procedures accidentHandling occupationalHealth : Bool) : Bool :=
  responsibility && personnel && training && vehicles && vehicleMonitoring && parking &&
    emergencyPlan && procedures && accidentHandling && occupationalHealth

theorem managementSystems_criterion (r p t v m k e s h : Bool) : managementSystems r p t v m k e s false h = false := by
  simp [managementSystems]

example : managementSystems true true true true true true true true true true = true := by decide
example : managementSystems true true true true true true true true false true = false := by decide
```

</details>

> 第十二条　危险化学品道路运输企业或者单位聘用的从事危险化学品道路运输的驾驶人员、装卸管理人员、押运人员等从业人员，应当依法取得相应从业资格证。

[第 12 条 · 从业资格 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从业资格。运输企业或单位聘用的驾驶、装卸管理、押运等从业人员须依法取得相应从业资格证 -/
def qualificationRequirement (engagedInTransport legallyCertified matchingRole : Bool) : Bool :=
  !engagedInTransport || (legallyCertified && matchingRole)

theorem qualificationRequirement_criterion (matchesRole : Bool) : qualificationRequirement true true matchesRole = matchesRole := by
  rfl

example : qualificationRequirement true true true = true := by decide
example : qualificationRequirement true true false = false := by decide
```

</details>

> 第十四条　危险化学品道路运输企业或者单位应当使用按国家标准生产并经检验合格的专用车辆及设备，确保使用的专用车辆及设备与承运的危险化学品的性质、重量相匹配。
> 危险化学品道路运输企业或者单位应当按照国家有关规定，维护和管理专用车辆，确保专用车辆技术条件符合国家标准的要求。
> 使用罐式专用车辆从事危险化学品道路运输的企业或者单位应当保持罐体完好，不得非法更换、改装或者加装，并按规定做好罐体的定期检验。
> 常压罐式专用车辆罐体存在严重缺陷或者事故损坏需维修的，应由具备资格的企业按国家标准及技术条件进行维修并经具备资质的检验检测机构检验合格。

[第 14 条 · 第一款的检验合格要求 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L151)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的检验合格要求。承运企业或单位须使用经检验合格的专用车辆及设备 -/
def vehicleEquipmentInspection (vehiclePassed equipmentPassed : Bool) : Bool :=
  vehiclePassed && equipmentPassed

theorem vehicleEquipmentInspection_criterion (equipmentPassed : Bool) : vehicleEquipmentInspection true equipmentPassed = equipmentPassed := by
  rfl

example : vehicleEquipmentInspection true true = true := by decide
example : vehicleEquipmentInspection true false = false := by decide
```

</details>

> 第十五条　危险化学品道路运输企业或者单位应当为专用车辆安装符合国家和省相关标准的卫星定位装置等动态监控装置。鼓励运输企业或者单位为专用车辆安装防碰撞装置及其他先进的车辆安全运行监控技术装备。
> 危险化学品道路运输企业或者单位应当确保卫星定位装置等动态监控设备运行正常，并按照国家规定妥善保存动态监控数据。

[第 15 条 · 第二款的数据保存要求 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L168)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的数据保存要求。运输企业或单位应按国家规定妥善保存动态监控数据，且应确保相关设备正常运行 -/
def monitoringAdministration (equipmentOperating storageCompliant : Bool) : Bool :=
  equipmentOperating && storageCompliant

theorem monitoringAdministration_criterion (storage : Bool) : monitoringAdministration true storage = storage := by
  rfl

example : monitoringAdministration true true = true := by decide
example : monitoringAdministration true false = false := by decide
```

</details>

> 第十六条　危险化学品道路运输企业或者单位应当配备专职动态监控人员。动态监控人员在工作期间，应当严格遵守动态监控制度，实时分析、处理专用车辆行驶动态信息，及时提醒纠正违法驾驶行为，不得擅自离开工作岗位。

[第 16 条 · 配备专职人员和不得擅离岗位 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L183)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配备专职人员和不得擅离岗位。运输企业或单位须配备专职动态监控人员，工作人员在工作期间不得擅离岗位 -/
def monitoringStaffing (hasDedicatedStaff onDuty leftWithoutAuthorization : Bool) : Bool :=
  hasDedicatedStaff && !(onDuty && leftWithoutAuthorization)

theorem monitoringStaffing_criterion : monitoringStaffing true true true = false := by
  rfl

example : monitoringStaffing true true false = true := by decide
example : monitoringStaffing true true true = false := by decide
```

</details>

> 第十八条　危险化学品道路运输企业或者单位的专用停车场应当设置相应的消防、安全防护设施，实行封闭管理，分类、分区停放，并设立明显的警示标志，不得妨碍居民生活和威胁公共安全。

[第 18 条 · 居民生活和公共安全边界 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L197)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民生活和公共安全边界。专用停车场不得妨碍居民生活或威胁公共安全 -/
def parkingImpact (interferesWithResidents threatensPublicSafety : Bool) : Bool :=
  !interferesWithResidents && !threatensPublicSafety

theorem parkingImpact_criterion (interference : Bool) : parkingImpact interference false = !interference := by
  cases interference <;> rfl

example : parkingImpact false false = true := by decide
example : parkingImpact true false = false := by decide
```

</details>

> 第二十条　危险化学品道路运输企业或者单位应当到具有污染物处理能力的机构对常压罐体进行清洗（置换）作业。废气、污水等污染物应当集中收集，消除污染，不得超标排放，污染环境。
> 鼓励有条件的危险化学品道路运输企业或者单位建设具有污染物处理能力的罐体清洗场所，并对社会开放。

[第 20 条 · 第一款清洗机构及排放义务 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L211)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款清洗机构及排放义务。常压罐体清洗应委托具有污染物处理能力的机构，并集中收集污染物、消除污染、避免超标排放和污染环境 -/
def cleaningEnvironmentalDuties (qualifiedTreatment centralizedCollection pollutionAbated excessiveDischarge environmentalPollution : Bool) : Bool :=
  qualifiedTreatment && centralizedCollection && pollutionAbated && !excessiveDischarge && !environmentalPollution

theorem cleaningEnvironmentalDuties_criterion (pollutes : Bool) : cleaningEnvironmentalDuties true true true true pollutes = false := by
  rfl

example : cleaningEnvironmentalDuties true true true false false = true := by decide
example : cleaningEnvironmentalDuties true true true true false = false := by decide
```

</details>

> 第二十一条　市、区（县级市）公安机关应当依法确定本辖区专用车辆限制通行的区域、路段和时间，设置明显标志，并于实施前十五日予以公布。未经公安机关批准，专用车辆不得进入限制通行的区域。

[第 21 条 · 第一款的公告期限 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L226)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的公告期限。公安机关应于限制通行实施前十五日公布有关措施 -/
def timelyTrafficNotice (announcementDay effectiveDay : Nat) : Bool :=
  decide (announcementDay + 15 ≤ effectiveDay)

theorem noticeFifteenDaysBoundary (effectiveDay : Nat) (h : 15 ≤ effectiveDay) :
    timelyTrafficNotice (effectiveDay - 15) effectiveDay = true ∧
    timelyTrafficNotice (effectiveDay - 14) effectiveDay = false := by
  simp [timelyTrafficNotice]
  omega

example : timelyTrafficNotice 5 20 = true := by decide
example : timelyTrafficNotice 6 20 = false := by decide
```

</details>

> 第二十四条　负责危险化学品装卸作业的企业或者单位应当建立充装、装卸的查验、记录制度及安全生产责任制，严格落实充装、装卸各项安全操作规程，不得超限超载充装。
> 负责危险化学品装卸作业的企业或者单位可以采取预约等方式，合理安排专用车辆分批次进行装卸作业，减少专用车辆等候装卸的时间。

[第 24 条 · 第一款的制度义务 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L243)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的制度义务。装卸作业企业或单位须建立充装及装卸的查验和记录制度，并建立安全生产责任制 -/
def handlingManagementSystems (checking recording responsibility : Bool) : Bool :=
  checking && recording && responsibility

theorem handlingManagementSystems_criterion (recorded : Bool) : handlingManagementSystems true recorded true = recorded := by
  cases recorded <;> rfl

example : handlingManagementSystems true true true = true := by decide
example : handlingManagementSystems true false true = false := by decide
```

</details>

> 第二十八条　从事危险化学品道路运输、装卸的企业或者单位应当配合人民政府相关主管部门做好茂名市危险化学品道路运输安全信息化管理平台的建设工作，及时录入真实、有效、完整的信息。

[第 28 条 · 平台建设和录入义务 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L258)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平台建设和录入义务。运输、装卸企业或单位应配合主管部门建设信息化平台，并及时录入真实、有效、完整的信息 -/
def platformInformation (cooperates timely truthful valid complete : Bool) : Bool :=
  cooperates && timely && truthful && valid && complete

theorem platformInformation_criterion (cooperation timely truthful valid : Bool) : platformInformation cooperation timely truthful valid false = false := by
  simp [platformInformation]

example : platformInformation true true true true true = true := by decide
example : platformInformation true true true true false = false := by decide
```

</details>

> 第二十九条　危险化学品道路运输企业或者单位应当制作危险化学品道路运输电子运单，并将运单信息报送危险化学品道路运输监管信息系统共享。特殊情况需要使用纸质运单的，需加盖企业公章。

[第 29 条 · 电子运单及特殊情况下的纸质运单 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L272)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电子运单及特殊情况下的纸质运单。制作电子运单并报送监管系统共享，特殊情况需用纸质运单时须盖企业公章 -/
inductive Waybill where
  | electronic (created sharedWithRegulator : Bool)
  | paper (specialNeed companySeal : Bool)

def waybillCompliant : Waybill → Bool
  | .electronic created shared => created && shared
  | .paper needed sealed => needed && sealed

theorem paperWaybillNeedsSeal (needed : Bool) :
    waybillCompliant (.paper needed false) = false := by
  cases needed <;> rfl

example : waybillCompliant (.paper true true) = true := by decide
example : waybillCompliant (.electronic true false) = false := by decide
```

</details>

> 第三十条　交通运输、应急管理、住房城乡建设主管部门和公安机关对从事危险化学品运输、装卸的企业或者单位填报的资料、数据等信息应当加强互认共享，避免重复索要。

[第 30 条 · 信息互认共享义务 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L292)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息互认共享义务。有关主管部门及公安机关应对运输、装卸企业或单位填报的信息互认共享，避免重复索要 -/
def agencyInformationPractice (mutualRecognition sharing duplicateRequest : Bool) : Bool :=
  mutualRecognition && sharing && !duplicateRequest

theorem agencyInformationPractice_criterion (duplicate : Bool) : agencyInformationPractice true true duplicate = !duplicate := by
  rfl

example : agencyInformationPractice true true false = true := by decide
example : agencyInformationPractice true true true = false := by decide
```

</details>

> 第三十一条　交通运输、应急管理、住房城乡建设主管部门和公安机关的执法人员实施检查监督时，可以向从事危险化学品运输、装卸的企业或者单位及其相关管理人员了解情况，查阅、复制有关资料。但是，应当保守被检查单位和个人的商业秘密，并妥善保管相关单位和个人的资料，防止信息外泄。

[第 31 条 · 检查监督时的保密和资料保管义务 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L306)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检查监督时的保密和资料保管义务。执法人员实施检查监督时，应保守被检查单位及个人的商业秘密并妥善保管相关资料 -/
def inspectionConfidentiality (inspecting protectsBusinessSecrets safeguardsMaterials : Bool) : Bool :=
  !inspecting || (protectsBusinessSecrets && safeguardsMaterials)

theorem inspectionConfidentiality_criterion (safeguards : Bool) : inspectionConfidentiality true false safeguards = false := by
  rfl

example : inspectionConfidentiality true true true = true := by decide
example : inspectionConfidentiality true false true = false := by decide
```

</details>

> 第三十二条　应急管理部门负责危险化学品生产、储存企业装卸的监督管理;交通运输主管部门负责危险化学品港口储存企业装卸的监督管理;住房城乡建设主管部门负责城镇燃气企业装卸的监督管理。

[第 32 条 · 装卸监督管理分工 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L320)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 装卸监督管理分工。生产和一般储存企业由应急管理部门监管，港口储存企业由交通运输主管部门监管，城镇燃气企业由住房城乡建设主管部门监管 -/
inductive HandlingSector where
  | productionOrNonPortStorage
  | portStorage
  | urbanGas
  deriving DecidableEq

inductive HandlingAuthority where
  | emergencyManagement
  | transport
  | housingUrbanRuralDevelopment
  deriving DecidableEq

def handlingAuthority : HandlingSector → HandlingAuthority
  | .productionOrNonPortStorage => .emergencyManagement
  | .portStorage => .transport
  | .urbanGas => .housingUrbanRuralDevelopment

theorem portStorageTransportAuthority :
    handlingAuthority .portStorage = .transport := rfl

example : handlingAuthority .urbanGas = .housingUrbanRuralDevelopment := by decide
example : handlingAuthority .portStorage ≠ .emergencyManagement := by decide
```

</details>

> 第三十七条　市、区（县级市）人民政府以及化工产业园区应当建立或者整合本区域危险化学品事故应急救援队伍，加强事故应急救援物资储备。

[第 37 条 · 应急组织和物资职责 · 查看 Lean 形式化](茂名市危险化学品道路运输管理条例.lean#L348)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急组织和物资职责。市、区（县级市）政府和化工产业园区应建立或整合本区救援队伍，并加强救援物资储备 -/
def rescuePreparedness (establishesTeam integratesTeam strengthensSupplies : Bool) : Bool :=
  (establishesTeam || integratesTeam) && strengthensSupplies

theorem rescuePreparedness_criterion (supplies : Bool) : rescuePreparedness false true supplies = supplies := by
  rfl

example : rescuePreparedness false true true = true := by decide
example : rescuePreparedness false true false = false := by decide
```

</details>

### [茂名市古荔枝树保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第三条　对古荔枝树实行分级保护。对树龄五百年以上的古荔枝树实行一级保护；对树龄三百年以上不满五百年的古荔枝树实行二级保护；对树龄一百年以上不满三百年的古荔枝树实行三级保护。
> 对古荔枝树群实行整体保护，群内古荔枝树按照其树龄对应的保护级别实施保护。
> 荔枝名木实行一级保护。

[第 3 条 · 单株树龄分级与名木优先 · 查看 Lean 形式化](茂名市古荔枝树保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单株树龄分级与名木优先。名木适用一级保护，非名木在五百、三百、一百年分别达到一级、二级、三级树龄门槛。 -/
def lycheeLevel (age : Nat) (famous : Bool) : Option Nat :=
  if famous then some 1
  else if age >= 500 then some 1
  else if age >= 300 then some 2
  else if age >= 100 then some 3
  else none
theorem fiveHundredAtFirstLevel : lycheeLevel 500 false = some 1 := by decide
example : lycheeLevel 499 false = some 2 := by decide
example : lycheeLevel 99 false = none := by decide
example : lycheeLevel 0 true = some 1 := rfl
```

</details>

> 第四条　古荔枝树保护坚持政府主导、社会参与、保护优先、合理利用的原则，实行属地管理、科学管护。

[第 4 条 · 保护与利用原则 · 查看 Lean 形式化](茂名市古荔枝树保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护与利用原则。保护优先并实行合理利用。 -/
def respectsUsePrinciples (protectionFirst reasonableUse : Bool) : Bool :=
  protectionFirst && reasonableUse
theorem useRequiresProtectionFirst : respectsUsePrinciples false true = false := rfl
example : respectsUsePrinciples true true = true := rfl
example : respectsUsePrinciples true false = false := rfl
```

</details>

> 第三十条　仍能产生明显经济效益的古荔枝树，相关权利人可以在不破坏古荔枝树生长环境和正常生长的前提下，依照传统习惯和技术规范进行施肥、防治病虫害、修枝和采果等活动，但不得进行整株更新。
> 古荔枝树主管部门、农业农村主管部门应当加强对古荔枝树生产活动的工作指导，防止过度施肥、施药、培土以及在采果过程中损害古荔枝树。

[第 30 条 · 权利人采果及整株更新限制 · 查看 Lean 形式化](茂名市古荔枝树保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 权利人采果及整株更新限制。仍有明显经济效益的古荔枝树，相关权利人可以在不破坏生长环境及正常生长且遵守传统习惯与技术规范时采果，禁止整株更新。 -/
def productionActivityAllowed (rightHolder profitable preservesGrowth followsNorms wholeRenewal : Bool) : Bool :=
  rightHolder && profitable && preservesGrowth && followsNorms && !wholeRenewal
theorem wholeTreeRenewalExcluded : productionActivityAllowed true true true true true = false := rfl
example : productionActivityAllowed true true true true false = true := rfl
example : productionActivityAllowed true true false true false = false := rfl
```

</details>

> 第三十八条　在不损害古荔枝树的前提下，允许合理利用古荔枝树的花、枝、叶和果实等资源开展物候学、生物学、遗传育种等科学研究。
> 支持科研机构、大专院校和企事业单位依法建立古荔枝树种质资源圃、基因库，开展种质资源研究，培育新优荔枝品种。

[第 38 条 · 科研资源合理利用的条件 · 查看 Lean 形式化](茂名市古荔枝树保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科研资源合理利用的条件。该条允许不损害古荔枝树的合理科研利用。 -/
def researchResourceUseAllowed (reasonable harmsTree : Bool) : Bool :=
  reasonable && !harmsTree
theorem researchUseMustPreserveTree : researchResourceUseAllowed true true = false := rfl
example : researchResourceUseAllowed true false = true := rfl
example : researchResourceUseAllowed false false = false := rfl
```

</details>

### [茂名市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第六条　本条例规定的行政处罚以及相关的行政强制措施，除本条例有特别规定的外，依法由城市管理和综合执法部门实施。

[第 6 条 · 处罚及相关强制措施的默认实施机关 · 查看 Lean 形式化](茂名市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚及相关强制措施的默认实施机关。本条例未作特别规定时，由城市管理和综合执法部门依法实施。 -/
def usesDefaultCityEnforcement (withinProvision specialProvision : Bool) : Bool :=
  withinProvision && !specialProvision
theorem specialRuleDisplacesDefault : usesDefaultCityEnforcement true true = false := rfl
example : usesDefaultCityEnforcement true false = true := rfl
example : usesDefaultCityEnforcement false false = false := rfl
```

</details>

> 第十五条　责任人应当履行如下义务：
> （一）保持责任区市容整洁，无乱设摊、乱丢吐、乱张贴、乱涂画、乱开挖、乱堆放、乱拉挂、乱晒晾、乱搭建、违法设置广告、出店经营、店外作业等行为；
> （二）保持责任区环境卫生整洁，按要求规范垃圾收集和投倒，无暴露垃圾、粪便、污水、污迹、渣土，无鼠蝇蚊蟑等病媒生物孳生地，无违法饲养畜禽；
> （三）按规定设置环境卫生设施，并保持其整洁、完好。
> 责任人在其责任区内的市容和环境卫生职责，可以自行履行，也可以委托其他服务单位履行。
> 责任人对责任区内违反市容和环境卫生管理规定的行为，有权予以制止，并可以向市容和环境卫生主管部门投诉或者举报。

[第 15 条 · 责任区义务的履行方式 · 查看 Lean 形式化](茂名市城市市容和环境卫生管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任区义务的履行方式。责任人可以自行履行或委托其他服务单位履行。 -/
inductive PerformanceMode | self | serviceProvider | noPerformance
def listedPerformanceMode : PerformanceMode → Bool
  | .self | .serviceProvider => true
  | .noPerformance => false
theorem serviceProviderDelegationAllowed : listedPerformanceMode .serviceProvider = true := rfl
example : listedPerformanceMode .self = true := rfl
example : listedPerformanceMode .noPerformance = false := rfl
```

</details>

> 第三十五条　餐饮经营者应当规范经营，服从市容和环境卫生主管部门管理，噪声、油烟、污水排放应当符合要求，不得影响市容和环境卫生。

[第 35 条 · 三类排放合规与市容环境卫生影响 · 查看 Lean 形式化](茂名市城市市容和环境卫生管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类排放合规与市容环境卫生影响。餐饮经营中噪声、油烟、污水排放应符合要求，并不得影响市容环境卫生。 -/
def restaurantEmissionsCompliant (noise fumes sewage impactsSanitation : Bool) : Bool :=
  noise && fumes && sewage && !impactsSanitation
theorem cookingFumesComplianceRequired : restaurantEmissionsCompliant true false true false = false := rfl
example : restaurantEmissionsCompliant true true true false = true := rfl
example : restaurantEmissionsCompliant true true true true = false := rfl
```

</details>

### [茂名市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第九条　在遵循公共场所文明礼仪方面，自觉遵守下列规定：
> （一）合理使用公共区域和公共设施，不踩踏、躺卧公共座椅；
> （二）等候服务依次排队，有序礼让；
> （三）乘坐厢式电梯先出后进，不在运行的自动扶梯出入口滞留或者逆行；
> （四）保持疏散通道、安全出口、消防车通道畅通，不得擅自拆除、挪用、停用消防设施；
> （五）遇到突发事件服从指挥；
> （六）开展露天表演、广场舞等娱乐、健身活动应当遵守噪声管理有关规定；
> （七）其他公共场所文明行为规范。

[第 9 条 · 第（二）（三）项 · 查看 Lean 形式化](茂名市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（二）（三）项。等候服务应依次排队、有序礼让；乘坐厢式电梯先出后进。 -/
def queueAndElevator (queuesInOrder courteous exitsFirst : Bool) : Bool :=
  queuesInOrder && courteous && exitsFirst

theorem elevator_order_still_required :
    queueAndElevator true true false = false := by decide

example : queueAndElevator true true true = true := by decide
example : queueAndElevator true false true = false := by decide
```

</details>

> 第十条　在维护社区公共文明方面，自觉遵守下列规定：
> （一）遵守居民公约、社区管理规约，共建文明社区；
> （二）保护文物古迹、历史建筑、古树名木等；
> （三）室内进行装修装饰作业、文化娱乐、体育锻炼等活动，应当遵守作业、作息时间和噪声管理等有关规定；
> （四）不在小区公共绿地、公共楼道、公共楼顶或者天台饲养家禽家畜和堆放个人物品；
> （五）遵守电动车消防安全管理有关规定，将电动车停放在安全地点，充电时确保安全，不得违反用电安全规定私拉电线（缆）、插座进行充电；
> （六）不得从建筑物、构筑物内向外抛掷物品；
> （七）其他社区公共文明行为规范。

[第 10 条 · 第（三）项 · 查看 Lean 形式化](茂名市文明行为促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（三）项。在室内开展装修装饰、文娱或体育锻炼等活动，应遵守有关作业时间、作息时间与噪声管理规定。 -/
def indoorActivityCompliance (workHours restHours noiseRules : Bool) : Bool :=
  workHours && restHours && noiseRules

theorem indoor_activity_requires_noise_compliance (work rest : Bool) :
    indoorActivityCompliance work rest false = false := by
  simp [indoorActivityCompliance]

example : indoorActivityCompliance true true true = true := by decide
example : indoorActivityCompliance true false true = false := by decide
```

</details>

> 第十一条　在维护乡村文明方面，自觉遵守下列规定：
> （一）保护传统村落和乡村风貌，支持创新活化乡村非物质文化遗产；
> （二）圈养家禽家畜，保持圈舍卫生，不影响周边生活环境；
> （三）保持房前屋后卫生、整洁，不占用公共巷道摆放杂物；
> （四）按规定妥善处置农用薄膜、农药包装等农业固体废弃物；
> （五）其他乡村文明行为规范。

[第 11 条 · 第（三）项 · 查看 Lean 形式化](茂名市文明行为促进条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（三）项。保持房前屋后整洁，且不占用公共巷道堆放杂物。 -/
def villagePremises (frontTidy backTidy itemsInPublicLane : Bool) : Bool :=
  frontTidy && backTidy && !itemsInPublicLane

theorem tidiness_does_not_excuse_lane_obstruction (front back : Bool) :
    villagePremises front back true = false := by
  simp [villagePremises]

example : villagePremises true true false = true := by decide
example : villagePremises true false false = false := by decide
```

</details>

> 第十二条　在维护市容和公共环境卫生方面，自觉遵守下列规定：
> （一）遵守公共防疫规范，支持和配合疫情防控工作；
> （二）在公共场所咳嗽、打喷嚏时遮掩口鼻，呼吸道传染性疾病患者外出应当佩戴口罩；
> （三）文明如厕，保持公厕卫生，爱护公厕设施；
> （四）按规定分类投放垃圾，不乱丢垃圾、随地吐痰和便溺；
> （五）不在城市建筑物、设施上涂写、刻画或者擅自张挂、张贴宣传物品；
> （六）自觉遵守市容和环境卫生责任区的规定，保持建筑物及其周边容貌、环境卫生整洁；
> （七）其他市容和公共环境卫生文明行为规范。

[第 12 条 · 第（四）项 · 查看 Lean 形式化](茂名市文明行为促进条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（四）项。按规定分类投放垃圾，并避免乱丢垃圾、随地吐痰和便溺。 -/
def publicSanitation (sorted litters spits relievesSelfInPublic : Bool) : Bool :=
  sorted && !litters && !spits && !relievesSelfInPublic

theorem sorting_does_not_excuse_littering (spits relieves : Bool) :
    publicSanitation true true spits relieves = false := by
  simp [publicSanitation]

example : publicSanitation true false false false = true := by decide
example : publicSanitation true false true false = false := by decide
```

</details>

> 第十九条　在维护网络文明方面，自觉遵守下列规定：
> （一）传播先进文化，抵制虚假、恐怖、暴力、色情、低俗等不良信息；
> （二）尊重知识产权，不剽窃他人作品；
> （三）尊重他人隐私，不窥探、传播他人私密信息；
> （四）文明互动，理性表达，抵制谩骂、侮辱、诽谤、恐吓、人肉搜索、恶意诋毁等网络暴力行为；
> （五）其他网络文明行为规范。

[第 19 条 · 网络隐私和知识产权义务 · 查看 Lean 形式化](茂名市文明行为促进条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络隐私和知识产权义务。网络文明要求尊重知识产权与隐私，禁止剽窃或窥探传播他人私密信息 -/
def networkCivilityCompliance (onlineConduct plagiarizesWork intrudesOnPrivateInformation spreadsPrivateInformation : Bool) : Bool :=
  onlineConduct && (plagiarizesWork || intrudesOnPrivateInformation || spreadsPrivateInformation)

theorem networkCivilityComplianceBoundary :
    networkCivilityCompliance true true true true = true ∧ networkCivilityCompliance false true true true = false := by decide

example : networkCivilityCompliance true true true true = true := by decide
example : networkCivilityCompliance false true true true = false := by decide
```

</details>

> 第二十六条　鼓励符合条件的公民无偿献血和依法自愿捐献人体细胞、人体组织、人体器官和遗体。

[第 26 条 · 符合资格的公民捐献倡导 · 查看 Lean 形式化](茂名市文明行为促进条例.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合资格的公民捐献倡导。鼓励符合条件的公民无偿献血及依法自愿捐献条列人体材料或遗体 -/
def qualifiedDonationEncouraged (eligibleCitizen bloodDonation unpaid listedNonBloodDonation voluntary lawful : Bool) : Bool :=
  eligibleCitizen && ((bloodDonation && unpaid) || (listedNonBloodDonation && voluntary && lawful))

theorem qualifiedDonationEncouragedBoundary :
    qualifiedDonationEncouraged true true true true true true = true ∧ qualifiedDonationEncouraged false true true true true true = false := by decide

example : qualifiedDonationEncouraged true true true true true true = true := by decide
example : qualifiedDonationEncouraged false true true true true true = false := by decide
```

</details>

### [茂名市新业态经营场所消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606)

索引公布日 2025-08-08，施行日 2025-11-09。

> 第三条　市、区（县级市）人民政府负责统筹协调新业态经营场所消防安全管理工作，及时研究解决本行政区域内新业态经营场所的重大问题。
> 经济功能区管理委员会按照职责做好本经济功能区内新业态经营场所的消防安全管理工作。
> 镇人民政府、街道办事处应当履行法律法规以及国家、省和本市有关规定明确的消防安全工作职责，组织处理辖区内新业态经营场所消防安全管理事务，加强消防安全网格化管理和消防安全检查，协助灭火救援、火灾事故调查和善后处理相关工作，指导村（居）民委员会开展群众性消防安全工作。

[第 3 条 · 第一款 · 查看 Lean 形式化](茂名市新业态经营场所消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。市、区（县级市）人民政府须统筹协调，并及时研究解决本辖区重大问题。 -/
def governmentFireGovernance (coordinates majorLocalIssue addressedPromptly : Bool) : Bool :=
  coordinates && (!majorLocalIssue || addressedPromptly)

theorem coordination_does_not_replace_resolution (prompt : Bool) :
    governmentFireGovernance true true prompt = prompt := by
  simp [governmentFireGovernance]

example : governmentFireGovernance true false false = true := by decide
example : governmentFireGovernance true true false = false := by decide
```

</details>

> 第四条　应急管理部门对新业态经营场所消防安全工作实施监督管理。
> 消防救援机构对新业态经营场所消防安全工作具体实施监督管理，负责新业态经营场所消防救援、组织指导火灾预防、消防监督执法和火灾事故调查处理有关工作。
> 公安机关协助维护新业态经营场所消防救援现场秩序和保护火灾事故现场，依法查处职权范围内的消防违法行为。
> 住房和城乡建设主管部门依法实施新业态经营场所的消防设计审查、消防验收、备案和抽查。
> 发展和改革、教育、科技、民政、人力资源和社会保障、自然资源、生态环境、文化广电旅游体育、卫生健康、市场监督管理、城市管理和综合执法等有关部门在各自职责范围内，依法做好新业态经营场所的消防安全工作。

[第 4 条 · 第四款 · 查看 Lean 形式化](茂名市新业态经营场所消防安全管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四款。住房城乡建设主管部门依法实施消防设计审查、消防验收、备案和抽查。 -/
def housingDepartmentActions (designReview acceptance filing spotChecks : Bool) : Bool :=
  designReview && acceptance && filing && spotChecks

theorem spot_checks_remain_required (checks : Bool) :
    housingDepartmentActions true true true checks = checks := by
  simp [housingDepartmentActions]

example : housingDepartmentActions true true true true = true := by decide
example : housingDepartmentActions true true false true = false := by decide
```

</details>

> 第十条　新业态经营场所的经营者应当履行下列消防安全责任：
> （一）落实消防安全责任制；
> （二）按照国家标准、行业标准配置消防设施和器材、设置消防安全标志，并定期组织检测、维修和保养，确保完好有效；
> （三）对按规定配置的建筑消防设施每年至少进行一次全面检测，确保完好有效，检测记录存档备查；
> （四）组织防火检查，落实火灾隐患整改；
> （五）针对经营场所特点制定灭火和应急疏散预案，组织消防演练；
> （六）在经营场所的显著位置公示消防安全注意事项、火灾逃生和应急疏散路线，并保障安全出口、疏散通道、消防车通道畅通；
> （七）按照消防技术标准设置防火防烟分区、防火间距；
> （八）法律、法规规定的其他消防安全责任。

[第 10 条 · 第（三）项 · 查看 Lean 形式化](茂名市新业态经营场所消防安全管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（三）项。按规定配置的建筑消防设施至少每年全面检测一次，确保完好有效，检测记录应存档备查。 -/
def annualInspection (fullTests : Nat) (operational archived : Bool) : Bool :=
  decide (1 ≤ fullTests) && operational && archived

theorem empty_inspection_year_fails (operational archived : Bool) :
    annualInspection 0 operational archived = false := by
  simp [annualInspection]

example : annualInspection 1 true true = true := by decide
example : annualInspection 2 true false = false := by decide
```

</details>

> 第十六条　露营基地的经营者除履行本条例第十条规定的责任外，还应当履行下列消防安全责任：
> （一）保障消防供水，消防设施、器材设置在显著位置，其数量与露营基地的类型、规模相适应；
> （二）加强对燃放烟花、篝火、烧烤、野炊等活动使用明火的管理，在使用明火的区域配备灭火器等消防设施；
> （三）明确告知露营者用火、用电、用油、用气安全要求；
> （四）国家、省和本市规定的其他消防安全责任。

[第 16 条 · 第三项的告知义务 · 查看 Lean 形式化](茂名市新业态经营场所消防安全管理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项的告知义务。露营基地经营者须向露营者明确告知用火、用电、用油及用气安全要求 -/
def camperSafetyNotice (fire electricity oil gas : Bool) : Bool :=
  fire && electricity && oil && gas

theorem gasNoticeRequired (gas : Bool) :
    camperSafetyNotice true true true gas = gas := rfl

example : camperSafetyNotice true true true true = true := by decide
example : camperSafetyNotice true true true false = false := by decide
```

</details>

> 第二十四条　除法律、法规、规章明确禁止的情形外，对新业态经营场所的经营者实行包容审慎监管， 在合理期限内优先采取教育提醒、劝导示范、行政指导等柔性执法方式。

[第 24 条 · 柔性执法的例外和期限 · 查看 Lean 形式化](茂名市新业态经营场所消防安全管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 柔性执法的例外和期限。除法律法规规章明确禁止的情形外，对新业态经营场所经营者在合理期限内优先采取柔性执法 -/
def flexibleEnforcementPriority (coveredOperator explicitLegalBan withinReasonableTime : Bool) : Bool :=
  coveredOperator && !explicitLegalBan && withinReasonableTime

theorem explicitLegalBanExceptsPriority (covered withinTime : Bool) :
    flexibleEnforcementPriority covered true withinTime = false := by
  cases covered <;> rfl

example : flexibleEnforcementPriority true false true = true := by decide
example : flexibleEnforcementPriority true true true = false := by decide
```

</details>

### [茂名市村庄规划建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c)

索引公布日 2025-04-03，施行日 2025-04-03。

> 第十条　村庄规划是法定规划，是国土空间规划体系中乡村地区的详细规划，是开展村域国土空间开发保护活动、实施国土空间用途管制、核发乡村建设项目规划许可、进行各项建设等的法定依据。

[第 10 条 · 村域事项的规划依据 · 查看 Lean 形式化](茂名市村庄规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村域事项的规划依据。村域开发保护、用途管制、乡村建设项目规划许可、建设应以村庄规划为法定依据 -/
inductive Activity where
  | developmentAndProtection | landUseControl | ruralConstructionPermit | construction
  deriving DecidableEq

def hasStatutoryBasis (activity : Activity) (basedOnVillagePlan : Bool) : Bool :=
  match activity with
  | .developmentAndProtection | .landUseControl | .ruralConstructionPermit | .construction =>
    basedOnVillagePlan

theorem coveredActivitiesNeedVillagePlan (activity : Activity) :
    hasStatutoryBasis activity false = false := by
  cases activity <;> rfl

example : hasStatutoryBasis .ruralConstructionPermit true = true := by decide
example : hasStatutoryBasis .landUseControl false = false := by decide
```

</details>

### [茂名市森林防火联防条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第十三条　发生森林火灾后，森林火灾所在镇（街道）应当立即启动森林火灾应急处置办法，组织设立现场指挥部，并由林长指挥开展以下工作：
> （一）及时将森林火灾发生的具体位置、规模、毗邻镇（街道）的情况报告上一级林长并报送预警通讯系统；
> （二）组织疏散森林火灾发生区域群众；
> （三）组织专业或者半专业森林消防队伍进行扑救；
> （四）及时通知毗邻镇（街道）林长；
> （五）动员相关村民、居民参与疏散与救援工作；
> （六）组织划定火灾防控区域和防控时间段并向社会公布；
> （七）加强森林火灾发生区域社会治安和公共安全工作，维护社会稳定。

[第 13 条 · 森林火灾发生后的报告、通知和公告 · 查看 Lean 形式化](茂名市森林防火联防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林火灾发生后的报告、通知和公告。核对向上一级林长及预警通讯系统报送法定信息、通知毗邻镇街林长及公布防控区域和时段 -/
def communicationsComplete
    (higherChiefReported warningSystemReported neighboringChiefsNotified
     controlAreaAndPeriodPublished : Bool) : Bool :=
  higherChiefReported && warningSystemReported && neighboringChiefsNotified &&
    controlAreaAndPeriodPublished

theorem warningSystemReportRequired (higherChiefReported neighboringChiefsNotified
    controlAreaAndPeriodPublished : Bool) :
    communicationsComplete higherChiefReported false neighboringChiefsNotified
      controlAreaAndPeriodPublished = false := by
  cases higherChiefReported <;> rfl

example : communicationsComplete true true true true = true := by decide
example : communicationsComplete true false true true = false := by decide
```

</details>

### [茂名市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8)

索引公布日 2025-12-10，施行日 2026-03-01。

> 第一条　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会高质量发展，根据《中华人民共和国气象法》、《气象灾害防御条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的灾害损失防减 · 查看 Lean 形式化](茂名市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的灾害损失防减。避免损失和减轻损失均为立法目的。 -/
inductive LossGoal | avoid | reduce | compensate
def lossPreventionGoal : LossGoal → Bool
  | .avoid | .reduce => true
  | .compensate => false
theorem lossReductionCovered : lossPreventionGoal .reduce = true := rfl
example : lossPreventionGoal .avoid = true := rfl
example : lossPreventionGoal .compensate = false := rfl
```

</details>

> 第六条　村（居）民委员会在气象主管机构和有关部门的指导下，协助镇人民政府、街道办事处做好气象灾害防御知识宣传、预警信息传递、灾害防御措施落实、灾情调查和上报等气象灾害防御工作。

[第 6 条 · 村居民委员会协助对象 · 查看 Lean 形式化](茂名市气象灾害防御条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居民委员会协助对象。村居民委员会在指导下协助镇政府、街道办事处开展列明工作。 -/
inductive AssistedOffice | townshipGovernment | streetOffice | municipalGovernment
def receivesCommitteeAssistance : AssistedOffice → Bool
  | .townshipGovernment | .streetOffice => true
  | .municipalGovernment => false
theorem streetOfficeReceivesAssistance : receivesCommitteeAssistance .streetOffice = true := rfl
example : receivesCommitteeAssistance .townshipGovernment = true := rfl
example : receivesCommitteeAssistance .municipalGovernment = false := rfl
```

</details>

> 第三十一条　市、区（县级市）人民政府及有关部门和单位应当建立健全应急响应联动机制。市、区（县级市）人民政府及有关部门根据气象灾害的严重和紧急程度，按照气象灾害应急预案及时启动应急响应，依法采取以下措施：
> （一）根据可能受影响的气象灾害预警级别、影响范围和程度，宣布采取停课、停工、停产、停运、停业等一项或者多项必要措施，并向社会公布；
> （二）将可能造成人员伤亡或者重大财产损失的区域临时确定为气象灾害危险区，标明危险区域，划定警戒区，实行交通管制，并向社会公布；
> （三）组织可能因气象灾害影响人身安全的人员进行转移、疏散或者撤离；
> （四）开放应急避难场所，通过广播电台、电视台、报刊、手机短信、电子显示屏、网络媒体等各类传播媒介，公告应急避难场所的具体地址；
> （五）法律、法规规定的其他必要防范性、保护性措施。

[第 31 条 · 第四项避难场所信息公告 · 查看 Lean 形式化](茂名市气象灾害防御条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项避难场所信息公告。依该项开放应急避难场所时，通过传播媒介公告具体地址。 -/
def shelterAddressDutyMet (opened addressAnnounced : Bool) : Bool :=
  !opened || addressAnnounced
theorem openedShelterNeedsAddress : shelterAddressDutyMet true false = false := rfl
example : shelterAddressDutyMet true true = true := rfl
example : shelterAddressDutyMet false false = true := rfl
```

</details>

> 第三十二条　气象灾害应急响应启动后，市、区（县级市）有关部门和单位根据职责做好应急处置有关工作：
> （一）应急管理部门负责组织多部门综合研判会商；组织指导协调水旱风冻灾害突发事件的应急救援；组织核查灾情，发布灾情及救灾工作情况；组织、协调灾区救灾，调度指导紧急转移和安置受灾群众；
> （二）水务部门应当统一组织实施重要江河湖泊和重要水利工程防洪抗旱调度及应急水量调度，严密监视水库、堤围等水利工程的运行情况，组织、协调灾区城市应急供水及抢险工作；
> （三）消防救援机构应当组织、指挥消防救援队伍参与抢险救灾工作，协助疏散和营救危险地区的遇险群众；
> （四）教育主管部门应当在临灾前组织幼儿园、学校（不含技工学校）落实防灾避险措施；
> （五）公安机关负责组织维护灾区社会治安和社会稳定；实施灾区道路交通管制、疏导及车辆分流，保障抢险救灾车辆优先通行；协助组织危险地区群众安全转移；
> （六）人力资源和社会保障部门应当指挥、协调受影响地区技工学校落实气象灾害防御措施，必要时组织、指导受影响地区技工学校停课并安全转移师生，同时配合引导异地务工人员有序流动；
> （七）自然资源主管部门应当承担地质灾害应急救援的技术支撑工作，参与地质、海洋灾害的应急处置；
> （八）住房和城乡建设主管部门应当组织、协调灾区城市应急供气以及抢险工作，督促房屋市政工程建筑工地落实气象灾害安全防范措施，指导城区物业服务人做好物业小区内涝区域人员转移工作；
> （九）交通运输部门应当优先运送救灾物资、设备、药物、食品，及时抢修被毁的道路交通设施；
> （十）农业农村主管部门应当督促、指导有关地区保护或者抢收农作物，开展渔业防台避险以及海上渔船、渔业设施避险和人员撤离工作，进行相关灾情的调查核实；
> （十一）文化广电旅游体育主管部门应当协调旅游安全，提醒旅行社暂勿组团前往受灾地区，督促所主管的旅游景区按照政府有关部门的部署和要求，及时做好游客撤离工作；
> （十二）卫生健康主管部门应当组织、指导、参与做好受灾地区紧急医学救援和灾后防疫等工作，在临灾前组织托育机构落实防灾避险措施；
> （十三）城市管理和综合执法部门应当指导城区市政设施的防灾减灾工作，及时检查受损市政设施；督促、指导相关单位加强对城区路树、景观照明、广告牌等设施的防护工作；督促、指导城区市政排水设施建设、运行、维护，落实城区排水防涝应急处置措施；组织指导清理灾后城区环境卫生工作；
> （十四）海事部门应当组织、指导水上交通管制工作，加强商船防台风分类管理，保障水上交通秩序；协助地方政府落实海上平台、人工岛等所有海上作业人员撤离危险海域；
> （十五）供电、供水、通信企业应当优先保障应急指挥、抢险、救治、应急避难等单位和场所的水电供应和通信畅通，及时调配启用移动应急电源、应急备用水源、应急通信系统；
> （十六）其他有关部门应当按照气象灾害应急预案做好相关的应急处置工作。
> 市、区（县级市）人民政府可以根据法律法规及工作需要，调整有关部门工作职责。

[第 32 条 · 第四、第六项启动响应后的学校职责分工 · 查看 Lean 形式化](茂名市气象灾害防御条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四、第六项启动响应后的学校职责分工。教育主管部门负责临灾前组织幼儿园和非技工学校落实防灾避险措施，受影响地区技工学校由人社部门指挥协调。 -/
inductive Institution | kindergarten | ordinarySchool | technicalSchool
def educationItemCovers : Institution → Bool
  | .kindergarten | .ordinarySchool => true
  | .technicalSchool => false
theorem technicalSchoolOutsideEducationItem : educationItemCovers .technicalSchool = false := rfl
example : educationItemCovers .kindergarten = true := rfl
example : educationItemCovers .technicalSchool = false := rfl
```

</details>

> 第三十三条　气象灾害应急响应启动后，相关单位、经营管理人或者物业服务人应当采取相应防御措施，减少气象灾害影响：
> （一）易燃易爆、有毒有害等危险物品的生产、充装、储存、供应、运输或者销售单位应当根据气象灾害危害程度，做好危险物品、工业废水等管理及防泄漏污染工作；
> （二）开展海岛旅游、海上运动、漂流等户外项目以及滨海浴场、旅游景区、游乐场等户外场所的经营管理人，应当及时向游客发出警示信息，适时采取关闭相关区域、停止营业、组织人员避险等措施；
> （三）居民小区物业服务人以及地下商场、地下停车场、地下通道等地下或者下沉式建筑、设施的经营管理人，应当设置必要的防风挡水设施，保障供电和排水设施正常运行，督促业主或者经营单位及时做好台风、暴雨等防御措施；
> （四）在建工程建设单位、施工单位应当按照预警级别要求，及时停止施工作业，做好施工现场的安全防护措施，并将相关人员转移出施工现场。

[第 33 条 · 第二项户外项目及场所的游客警示 · 查看 Lean 形式化](茂名市气象灾害防御条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项户外项目及场所的游客警示。应急响应启动后，所列户外项目或场所经营管理人应及时向游客发出警示。 -/
def outdoorWarningRequired (active coveredOperator : Bool) : Bool :=
  active && coveredOperator
theorem activeOutdoorWarning : outdoorWarningRequired true true = true := rfl
example : outdoorWarningRequired false true = false := rfl
example : outdoorWarningRequired true false = false := rfl
```

</details>

> 第四十二条　本条例自2026年3月1日起施行。

[第 42 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [茂名市烟花爆竹安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第一条　为了加强烟花爆竹安全管理，保障公共安全和人身、财产安全，保护和改善环境，根据《中华人民共和国生态环境法典》《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](茂名市烟花爆竹安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例旨在加强管理，维护公共安全与人身、财产安全，并保护和改善环境。 -/
def safetyRegulationAims (manage publicSafety personalSafety propertySafety protect improve : Bool) : Bool :=
  manage && publicSafety && personalSafety && propertySafety && protect && improve

theorem environmental_improvement_part_of_aims (manage publicSafety personal property protect : Bool) :
    safetyRegulationAims manage publicSafety personal property protect false = false := by
  simp [safetyRegulationAims]

example : safetyRegulationAims true true true true true true = true := by decide
example : safetyRegulationAims true true false true true true = false := by decide
```

</details>

> 第四条　应急管理部门负责烟花爆竹的安全生产监督管理，依法查处非法生产、经营、储存烟花爆竹的行为，承担烟花爆竹安全管理联席会议的日常工作。
> 公安部门负责烟花爆竹的公共安全管理，依法查处非法运输和违法燃放烟花爆竹的行为。
> 城管执法、交通运输、市场监管、生态环境、住房城乡建设、民政、教育等部门按照职责分工，共同做好烟花爆竹安全管理相关工作。

[第 4 条 · 第一、二款的分工 · 查看 Lean 形式化](茂名市烟花爆竹安全管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款的分工。应急管理部门负责安全生产监督、查处非法生产经营储存并承担联席会议日常工作；公安部门负责公共安全及查处非法运输和违法燃放 -/
inductive ManagementMatter where
  | productionSafety
  | unlawfulProduction
  | unlawfulTrade
  | unlawfulStorage
  | jointMeetingDailyWork
  | publicSafety
  | unlawfulTransport
  | unlawfulDischarge
  deriving DecidableEq

inductive CompetentOffice where
  | emergencyManagement
  | police
  deriving DecidableEq

def responsibleOffice : ManagementMatter → CompetentOffice
  | .productionSafety | .unlawfulProduction | .unlawfulTrade | .unlawfulStorage |
    .jointMeetingDailyWork => .emergencyManagement
  | .publicSafety | .unlawfulTransport | .unlawfulDischarge => .police

theorem unlawfulUsePolice : responsibleOffice .unlawfulDischarge = .police := rfl

example : responsibleOffice .jointMeetingDailyWork = .emergencyManagement := by decide
example : responsibleOffice .unlawfulStorage ≠ .police := by decide
```

</details>

> 第五条　国家机关、社会团体、企事业单位和其他组织应当做好本单位烟花爆竹安全管理工作，对违反烟花爆竹安全管理的行为及时劝阻、制止。
> 居民委员会、村民委员会等单位，应当协助做好本区域内烟花爆竹安全管理工作，加强宣传和教育。

[第 5 条 · 第二款 · 查看 Lean 形式化](茂名市烟花爆竹安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。居民委员会、村民委员会等单位应协助本区域安全管理并加强宣传和教育。 -/
def committeeDuties (assists publicizes educates : Bool) : Bool :=
  assists && publicizes && educates

theorem publicity_requires_education_as_well (assists : Bool) :
    committeeDuties assists true false = false := by
  simp [committeeDuties]

example : committeeDuties true true true = true := by decide
example : committeeDuties false true true = false := by decide
```

</details>

> 第十条　禁止在下列区域和场所设置烟花爆竹零售点：
> （一）禁止燃放烟花爆竹的区域和场所；
> （二）消防车辆无法顺畅到达的区域；
> （三）居民集中居住小区内，以及桥下与涵洞内；
> （四）有居住场所，或者地下、室内、上方有输送石油、天然气等易燃易爆物质管道的建筑物内；
> （五）地下及半地下室内；
> （六）电压高于1kV的电力线路下方。

[第 10 条 · 第一、二、三、五项的行政区位限制 · 查看 Lean 形式化](茂名市烟花爆竹安全管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二、三、五项的行政区位限制。禁放区域或场所、消防车辆无法顺畅到达的区域、居民集中居住小区内、桥下涵洞及地下或半地下室内不得设零售点 -/
def retailSiteBarred (dischargeBan fireVehicleAccess residentialComplex underBridge
    inCulvert underground semiUnderground : Bool) : Bool :=
  dischargeBan || !fireVehicleAccess || residentialComplex || underBridge ||
    inCulvert || underground || semiUnderground

theorem noRetailInDischargeBanArea (a b c d e f : Bool) :
    retailSiteBarred true a b c d e f = true := rfl

example : retailSiteBarred false true false false false false true = true := by decide
example : retailSiteBarred false true false false false false false = false := by decide
```

</details>

> 第十一条　符合《烟花爆竹安全管理条例》及其他有关规定条件的，可以向市应急管理部门提出申请，依法取得《烟花爆竹经营（批发）许可证》。
> 符合《烟花爆竹安全管理条例》及其他有关规定条件的，可以向所在区（县级市）应急管理部门提出申请，依法取得《烟花爆竹经营（零售）许可证》。

[第 11 条 · 两款申请渠道 · 查看 Lean 形式化](茂名市烟花爆竹安全管理条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款申请渠道。符合法定条件可申请批发或零售许可证，批发申请向市应急管理部门提出，零售申请向所在区（县级市）应急管理部门提出 -/
inductive TradePermit where
  | wholesale
  | retail

inductive EmergencyOffice where
  | municipal
  | localDistrictOrCountyCity
  deriving DecidableEq

def applicationOffice (legallyEligible : Bool) (permit : TradePermit) : Option EmergencyOffice :=
  if legallyEligible then
    match permit with
    | .wholesale => some .municipal
    | .retail => some .localDistrictOrCountyCity
  else none

theorem retailApplicationGoesToLocalOffice :
    applicationOffice true .retail = some .localDistrictOrCountyCity := rfl

example : applicationOffice true .wholesale = some .municipal := by decide
example : applicationOffice false .retail = none := by decide
```

</details>

> 第十六条　烟花爆竹批发企业仓库储存的烟花爆竹品种、规格和数量，不得超过国家标准或者行业标准核定的危险等级和核定限量。
> 禁止在《烟花爆竹经营（零售）许可证》载明的经营场所以外储存烟花爆竹。
> 烟花爆竹零售点存放的烟花爆竹品种和数量，不得超过《烟花爆竹经营（零售）许可证》载明的范围和限量。

[第 16 条 · 第二、三款的零售许可限制 · 查看 Lean 形式化](茂名市烟花爆竹安全管理条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款的零售许可限制。零售储存只能在许可证载明场所内，且存放品种及数量须分别符合许可证范围和限量 -/
def licensedRetailStorage (atLicensedSite licensedVariety : Bool)
    (storedQuantity licensedLimit : Nat) : Bool :=
  atLicensedSite && licensedVariety && decide (storedQuantity ≤ licensedLimit)

theorem licensedSiteNotSufficient (variety : Bool) (quantity limit : Nat) :
    licensedRetailStorage true variety quantity limit = true ↔
      variety = true ∧ quantity ≤ limit := by
  simp [licensedRetailStorage]

example : licensedRetailStorage true true 10 10 = true := by decide
example : licensedRetailStorage true true 11 10 = false := by decide
```

</details>

> 第十九条　市、区（县级市）人民政府可以根据实际情况划定禁止燃放烟花爆竹的区域，并可以根据本行政区域的实际情况予以调整。划定和调整禁止燃放区域应当向社会公布。

[第 19 条 · 第二句 · 查看 Lean 形式化](茂名市烟花爆竹安全管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。划定和调整禁止燃放区域均应向社会公布。 -/
def publicationCompliance (designates adjusts published : Bool) : Bool :=
  !(designates || adjusts) || published

theorem adjustment_alone_requires_publication (published : Bool) :
    publicationCompliance false true published = published := by
  simp [publicationCompliance]

example : publicationCompliance true false true = true := by decide
example : publicationCompliance true false false = false := by decide
```

</details>

> 第二十条　除法律、法规规定的场所外，还禁止在下列场所燃放烟花爆竹：
> （一）党政机关办公区域；
> （二）石油化工等易燃易爆物品生产、储存、经营单位及其周边一百米范围内；
> （三）军事设施、输油气管道设施、架空电力线路、架空通信线路、环境监测设施安全保护区内；
> （四）市、区（县级市）人民政府规定的禁止燃放烟花爆竹的其他场所。

[第 20 条 · 第一、四项的行政场所类别 · 查看 Lean 形式化](茂名市烟花爆竹安全管理条例.lean#L169)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、四项的行政场所类别。党政机关办公区域和市、区（县级市）政府另定的禁放场所均属于本条增列的禁放场所 -/
def administrativeDischargeSiteBan (partyGovernmentOffice municipalDesignation
    districtOrCountyCityDesignation : Bool) : Bool :=
  partyGovernmentOffice || municipalDesignation || districtOrCountyCityDesignation

theorem designatedPremisesCovered (office : Bool) :
    administrativeDischargeSiteBan office true false = true ∧
    administrativeDischargeSiteBan office false true = true := by
  cases office <;> decide

example : administrativeDischargeSiteBan false false true = true := by decide
example : administrativeDischargeSiteBan false false false = false := by decide
```

</details>

> 第二十一条　禁止单位或个人私自燃放按照国家标准规定应当由专业人员燃放的烟花爆竹。

[第 21 条 · 私自燃放禁令 · 查看 Lean 形式化](茂名市烟花爆竹安全管理条例.lean#L190)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 私自燃放禁令。对国家标准规定须由专业人员燃放的烟花爆竹，单位及个人均不得私自燃放 -/
def privateDischargeBarred (requiresProfessional privateDischarge : Bool) : Bool :=
  requiresProfessional && privateDischarge

theorem privateUseProhibitedWhenProfessionalRequired (p : Bool) :
    privateDischargeBarred true p = p := rfl

example : privateDischargeBarred true true = true := by decide
example : privateDischargeBarred false true = false := by decide
```

</details>

> 第二十七条　在禁止燃放烟花爆竹的区域和场所，从事餐饮、住宿、婚庆典礼、殡葬等服务的单位和个人，不得提供燃放烟花爆竹有关服务。发现违法燃放烟花爆竹行为的，可以进行劝阻，劝阻无效的，及时报告属地公安部门处理。

[第 27 条 · 服务禁令和劝阻无效的报告 · 查看 Lean 形式化](茂名市烟花爆竹安全管理条例.lean#L204)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务禁令和劝阻无效的报告。禁放区域内相关服务主体不得提供燃放服务，发现违法燃放可劝阻，劝阻无效应及时报属地公安 -/
inductive DissuasionResult where
  | notAttempted
  | succeeded
  | failed
  deriving DecidableEq

def serviceDuties (inProhibitedArea providesListedService foundUnlawfulDischarge : Bool)
    (outcome : DissuasionResult) : Bool × Bool :=
  let coveredProvider := inProhibitedArea && providesListedService
  (coveredProvider, coveredProvider && foundUnlawfulDischarge && decide (outcome = .failed))

theorem failedDissuasionTriggersReport :
    serviceDuties true true true .failed = (true, true) := rfl

example : serviceDuties true true true .succeeded = (true, false) := by decide
example : serviceDuties false true true .failed = (false, false) := by decide
```

</details>

> 第二十八条　烟花爆竹替代性产品的使用应当遵循安全、环保的原则，不得造成大气、噪声等污染。

[第 28 条 · 使用产品的原则和污染限制 · 查看 Lean 形式化](茂名市烟花爆竹安全管理条例.lean#L226)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用产品的原则和污染限制。使用替代性产品应遵循安全、环保原则，不得造成大气、噪声等污染 -/
def substituteUseCompliant (safe environmentallyResponsible airPollution noisePollution
    otherPollution : Bool) : Bool :=
  safe && environmentallyResponsible && !(airPollution || noisePollution || otherPollution)

theorem noisePollutionViolatesUseRule (s e a o : Bool) :
    substituteUseCompliant s e a true o = false := by
  cases s <;> cases e <;> cases a <;> rfl

example : substituteUseCompliant true true false false false = true := by decide
example : substituteUseCompliant true true false true false = false := by decide
```

</details>

> 第三十条　负有烟花爆竹安全管理工作职责的部门有下列情形之一的，依法对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：
> （一）不履行烟花爆竹安全管理职责的；
> （二）对举报人的举报不及时登记、查处和反馈的；
> （三）对不符合法定条件的许可申请予以许可的；
> （四）违法实施行政处罚的；
> （五）其他滥用职权、玩忽职守、徇私舞弊等情形的。

[第 30 条 · 处分和刑事追究触发条件 · 查看 Lean 形式化](茂名市烟花爆竹安全管理条例.lean#L242)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处分和刑事追究触发条件。负有管理职责的部门存在列举违规情形时，依法处分直接负责的主管人员和其他直接责任人员，构成犯罪时依法追究刑事责任 -/
def accountability (competentDepartment nonperformance untimelyComplaintHandling unlawfulPermit
    unlawfulPenalty abuseNeglectFavoritism directlyResponsible criminal : Bool) : Bool × Bool :=
  let predicate := competentDepartment && directlyResponsible &&
    (nonperformance || untimelyComplaintHandling || unlawfulPermit || unlawfulPenalty ||
      abuseNeglectFavoritism)
  (predicate, predicate && criminal)

theorem disciplineSurvivesNoncriminalMisconduct :
    accountability true false false true false false true false = (true, false) := rfl

example : accountability true false true false false false true true = (true, true) := by decide
example : accountability true false true false false false false true = (false, false) := by decide
```

</details>

### [茂名市露天矿生态公园保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第二条　本条例适用于茂名市露天矿生态公园（以下简称生态公园）的规划、建设、保护、利用、监督和管理。

[第 2 条 · 适用的生态公园事务 · 查看 Lean 形式化](茂名市露天矿生态公园保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用的生态公园事务。条例适用该公园规划、建设、保护、利用、监督和管理。 -/
inductive ParkActivity | planning | building | protection | use | supervision | management | unrelated
def parkRegulationApplies (maomingPark : Bool) (activity : ParkActivity) : Bool :=
  maomingPark && (match activity with
    | .planning | .building | .protection | .use | .supervision | .management => true
    | .unrelated => false)
theorem parkSupervisionCovered : parkRegulationApplies true .supervision = true := rfl
example : parkRegulationApplies true .protection = true := rfl
example : parkRegulationApplies false .planning = false := rfl
```

</details>

> 第三十三条　生态公园管理机构应当将生态公园内禁止性行为在显著位置予以公告，加强警示宣传和日常巡查，发现违法违规行为及时予以制止、依法处置。

[第 33 条 · 禁止性行为公告 · 查看 Lean 形式化](茂名市露天矿生态公园保护管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止性行为公告。管理机构应在显著位置公告禁止性行为。 -/
def parkNoticeCompliant (announced prominent : Bool) : Bool :=
  announced && prominent
theorem noticeRequiresProminence : parkNoticeCompliant true false = false := rfl
example : parkNoticeCompliant true true = true := rfl
example : parkNoticeCompliant false true = false := rfl
```

</details>

### [茂名市高州水库水质保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第十三条　饮用水水源一级保护区、二级保护区、准保护区的水质，适用《地表水环境质量标准》Ⅱ类水质标准；集雨区域保护区的水质，适用《地表水环境质量标准》Ⅲ类水质标准。

[第 13 条 · 分区适用地表水水质类别 · 查看 Lean 形式化](茂名市高州水库水质保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分区适用地表水水质类别。饮用水水源一级、二级及准保护区适用Ⅱ类标准，集雨区域保护区适用Ⅲ类标准 -/
inductive ProtectionZone where
  | primary | secondary | quasi | catchment
  deriving DecidableEq

inductive WaterStandard where
  | classII | classIII
  deriving DecidableEq

def applicableStandard (zone : ProtectionZone) : WaterStandard :=
  match zone with
  | .primary | .secondary | .quasi => .classII
  | .catchment => .classIII

theorem catchmentAndPrimaryStandardsDiffer :
    applicableStandard .catchment ≠ applicableStandard .primary := by decide

example : applicableStandard .quasi = .classII := by decide
example : applicableStandard .catchment ≠ .classII := by decide
```

</details>

> 第四十一条　条例自2017年3月1日起施行。

[第 41 条 · 何时开始施行 · 查看 Lean 形式化](茂名市高州水库水质保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按公历日期的年月日顺序核对原文规定的2017年3月1日起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachedCommencement (date : Nat) : Prop :=
  20170301 ≤ date

theorem commencementBoundary :
    reachedCommencement 20170301 ∧ ¬ reachedCommencement 20170228 := by
  unfold reachedCommencement
  decide

example : reachedCommencement 20170301 := by unfold reachedCommencement; decide
example : ¬ reachedCommencement 20170228 := by unfold reachedCommencement; decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [茂名市制定地方性法规条例](原文/茂名市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 8 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 9 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 10 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 12 条 · 数量下限](条文补录101.lean#L13) · [13](茂名市制定地方性法规条例.lean#L45) · [第 14 条 · 阶段义务](条文补录501.lean#L15) · [第 15 条 · 义务](行为规范001.lean#L12) · [第 16 条 · 明确事项核对](条文补录3001.lean#L12) · [第 17 条 · 组织实施主体](条文补录2201.lean#L12) · [第 18 条 · 制定编制主体](条文补录2201.lean#L25) · [第 19 条 · 并列行为核对](条文补录2301.lean#L12) · [第 20 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 21 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 26 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 27 条 · 并列行为核对](条文补录2301.lean#L26) · [第 28 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 29 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 30 条 · 派员职责核对](条文补录2801.lean#L13) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 32 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 35 条 · 过半数](条文补录101.lean#L25) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 37 条 · 条件义务](条文补录401.lean#L15) · [第 38 条 · 并列行为核对](条文补录2301.lean#L40) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 40 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 41 条 · 条件授权分支核对](条文补录3701.lean#L26) · [42](茂名市制定地方性法规条例.lean#L62) · [第 43 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 44 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 45 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 47 条 · 派员职责核对](条文补录2801.lean#L26) · [第 48 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 49 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 50 条 · 听取职责核对](条文补录2801.lean#L39) · [第 51 条 · 报告报送要求](条文补录2401.lean#L11) · [第 52 条 · 报告报送要求](条文补录2401.lean#L24) · [53](茂名市制定地方性法规条例.lean#L13) · [第 54 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 55 条 · 过半数](条文补录101.lean#L38) · [第 56 条 · 可选决策程序](条文补录3101.lean#L54) · [第 57 条 · 并列三项任务](条文补录1101.lean#L13) · [第 58 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 59 条 · 报告报送要求](条文补录2401.lean#L37) · [第 60 条 · 条件义务](条文补录401.lean#L28) · [第 61 条 · 日数余量](条文补录001.lean#L14) · [第 62 条 · 办理管理主体](条文补录2201.lean#L38) · [第 63 条 · 列举情形之一](条文补录301.lean#L14) · [第 64 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 65 条 · 过半数](条文补录101.lean#L54) · [第 66 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 67 条 · 日数余量](条文补录001.lean#L27) · [第 68 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 69 条 · 决定审批主体](条文补录2201.lean#L51) · [第 70 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 71 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 72 条 · 条件义务](条文补录401.lean#L41) · [第 73 条 · 报告报送要求](条文补录2401.lean#L50) · [第 74 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 75 条 · 分句条件义务](条文补录601.lean#L27) · [第 76 条 · 何时开始施行](条文补录14201.lean#L14) |
| [茂名市化橘红保护发展条例](原文/茂名市化橘红保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L32) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 并列三项任务](条文补录1101.lean#L26) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L19) · [第 9 条 · 普遍禁止](条文补录701.lean#L14) · [第 10 条 · 并列两项任务](条文补录1101.lean#L39) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [12](茂名市化橘红保护发展条例.lean#L11) · [第 13 条 · 并列两项任务](条文补录1101.lean#L52) · [第 14 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 15 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L25) · [17](茂名市化橘红保护发展条例.lean#L27) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 19 条 · 义务](行为规范001.lean#L23) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 22 条 · 制定文件](条文补录1601.lean#L25) · [第 23 条 · 并列两项任务](条文补录1101.lean#L65) · [第 24 条 · 会同办理](条文补录1201.lean#L13) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 26 条 · 会同办理](条文补录1201.lean#L26) · [第 27 条 · 并列三项任务](条文补录1101.lean#L78) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 30 条 · 义务](行为规范001.lean#L27) · [第 31 条 · 鼓励事项](条文补录1501.lean#L12) · [第 32 条 · 义务](行为规范001.lean#L31) · [第 33 条 · 义务](行为规范001.lean#L35) · [第 34 条 · 并列三项任务](条文补录1101.lean#L91) · [第 35 条 · 鼓励事项](条文补录1501.lean#L26) · [第 36 条 · 并列两项任务](条文补录1101.lean#L104) · [第 37 条 · 义务](行为规范001.lean#L39) · [第 38 条 · 并列三项任务](条文补录1101.lean#L117) · [第 39 条 · 义务](行为规范001.lean#L43) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 41 条 · 推进职责核对](条文补录2801.lean#L52) · [42](茂名市化橘红保护发展条例.lean#L47) · [第 43 条 · 如实提供](条文补录1201.lean#L39) · [第 44 条 · 并列两项任务](条文补录1101.lean#L130) · [第 45 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 46 条 · 义务](行为规范001.lean#L47) · [第 47 条 · 并列两项任务](条文补录1101.lean#L143) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 49 条 · 罚款区间](数值规则.lean#L11) · [第 50 条 · 罚款区间](条文补录001.lean#L40) · [第 51 条 · 法律法规转致](条文补录1001.lean#L26) · [第 52 条 · 何时开始施行](条文补录14201.lean#L28) |
| [茂名市危险化学品道路运输管理条例](原文/茂名市危险化学品道路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34) | 53 | [1](茂名市危险化学品道路运输管理条例.lean#L11) · [2](茂名市危险化学品道路运输管理条例.lean#L51) · [3](茂名市危险化学品道路运输管理条例.lean#L69) · [第 4 条 · 并列三项任务](条文补录1101.lean#L156) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [6](茂名市危险化学品道路运输管理条例.lean#L26) · [第 7 条 · 直接负责事项](条文补录801.lean#L41) · [8](茂名市危险化学品道路运输管理条例.lean#L83) · [第 9 条 · 义务](行为规范001.lean#L54) · [10](茂名市危险化学品道路运输管理条例.lean#L107) · [11](茂名市危险化学品道路运输管理条例.lean#L122) · [12](茂名市危险化学品道路运输管理条例.lean#L137) · [第 13 条 · 数量下限](条文补录101.lean#L69) · [14](茂名市危险化学品道路运输管理条例.lean#L151) · [15](茂名市危险化学品道路运输管理条例.lean#L168) · [16](茂名市危险化学品道路运输管理条例.lean#L183) · [第 17 条 · 逐年办理](条文补录1201.lean#L52) · [18](茂名市危险化学品道路运输管理条例.lean#L197) · [第 19 条 · 义务](行为规范001.lean#L58) · [20](茂名市危险化学品道路运输管理条例.lean#L211) · [21](茂名市危险化学品道路运输管理条例.lean#L226) · [第 22 条 · 禁止](行为规范001.lean#L62) · [第 23 条 · 义务](行为规范001.lean#L66) · [24](茂名市危险化学品道路运输管理条例.lean#L243) · [第 25 条 · 条件禁止](条文补录401.lean#L54) · [第 26 条 · 阶段义务](条文补录501.lean#L28) · [第 27 条 · 条件义务](条文补录401.lean#L67) · [28](茂名市危险化学品道路运输管理条例.lean#L258) · [29](茂名市危险化学品道路运输管理条例.lean#L272) · [30](茂名市危险化学品道路运输管理条例.lean#L292) · [31](茂名市危险化学品道路运输管理条例.lean#L306) · [32](茂名市危险化学品道路运输管理条例.lean#L320) · [第 33 条 · 条件义务](条文补录401.lean#L80) · [第 34 条 · 义务](行为规范001.lean#L70) · [第 35 条 · 义务](行为规范001.lean#L74) · [第 36 条 · 并列三项任务](条文补录1101.lean#L169) · [37](茂名市危险化学品道路运输管理条例.lean#L348) · [第 38 条 · 立即办理](条文补录1201.lean#L65) · [第 39 条 · 条件义务](条文补录401.lean#L93) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 41 条 · 义务](行为规范001.lean#L78) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 43 条 · 罚款区间](条文补录001.lean#L54) · [第 44 条 · 罚款区间](条文补录001.lean#L67) · [第 45 条 · 罚款区间](条文补录001.lean#L80) · [第 46 条 · 罚款区间](条文补录001.lean#L93) · [第 47 条 · 罚款区间](条文补录001.lean#L107) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 49 条 · 罚款区间](条文补录001.lean#L122) · [第 50 条 · 罚款区间](数值规则.lean#L24) · [第 51 条 · 罚款区间](条文补录001.lean#L136) · [第 52 条 · 罚款区间](条文补录001.lean#L149) · [第 53 条 · 何时开始施行](条文补录001.lean#L162) |
| [茂名市古荔枝树保护条例](原文/茂名市古荔枝树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b99abca1bd8) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L50) · [3](茂名市古荔枝树保护条例.lean#L11) · [4](茂名市古荔枝树保护条例.lean#L29) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L85) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 9 条 · 鼓励事项](条文补录1501.lean#L40) · [第 10 条 · 鼓励事项](条文补录1501.lean#L54) · [第 11 条 · 义务](行为规范001.lean#L89) · [第 12 条 · 条件许可行为](条文补录901.lean#L12) · [第 13 条 · 工作日数余量](条文补录001.lean#L175) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 15 条 · 义务](行为规范001.lean#L93) · [第 16 条 · 义务](行为规范001.lean#L97) · [第 17 条 · 及时办理](条文补录1201.lean#L78) · [第 18 条 · 义务](行为规范001.lean#L101) · [第 19 条 · 义务](行为规范001.lean#L105) · [第 20 条 · 义务](行为规范001.lean#L109) · [第 21 条 · 工作日数余量](条文补录001.lean#L188) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L113) · [第 24 条 · 会同办理事项与权限核对](条文补录9801.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L117) · [第 26 条 · 规划方案核对](条文补录1401.lean#L13) · [第 27 条 · 阶段义务](条文补录501.lean#L41) · [第 28 条 · 禁止行为](条文补录001.lean#L202) · [第 29 条 · 条件义务](条文补录401.lean#L106) · [30](茂名市古荔枝树保护条例.lean#L40) · [第 31 条 · 义务](行为规范001.lean#L121) · [第 32 条 · 及时办理](条文补录1201.lean#L91) · [第 33 条 · 并列两项任务](条文补录1101.lean#L182) · [第 34 条 · 条件许可行为](条文补录901.lean#L25) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 36 条 · 义务](行为规范001.lean#L125) · [第 37 条 · 加强工作](条文补录1701.lean#L38) · [38](茂名市古荔枝树保护条例.lean#L52) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 40 条 · 罚款区间](数值规则.lean#L37) · [第 41 条 · 罚款区间](条文补录001.lean#L220) · [第 42 条 · 罚款区间](条文补录001.lean#L239) · [第 43 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 44 条 · 主体许可行为](条文补录901.lean#L38) · [第 45 条 · 何时开始施行](条文补录14201.lean#L42) |
| [茂名市城市市容和环境卫生管理条例](原文/茂名市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [6](茂名市城市市容和环境卫生管理条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L132) · [第 8 条 · 并列义务](条文补录401.lean#L119) · [第 9 条 · 办理管理主体](条文补录2201.lean#L64) · [第 10 条 · 义务](行为规范001.lean#L136) · [第 11 条 · 并列三项任务](条文补录1101.lean#L195) · [第 12 条 · 并列四项任务](条文补录1101.lean#L208) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [15](茂名市城市市容和环境卫生管理条例.lean#L22) · [第 16 条 · 义务](行为规范001.lean#L140) · [第 17 条 · 阶段义务](条文补录501.lean#L54) · [第 18 条 · 标准规范核对](条文补录1401.lean#L26) · [第 19 条 · 并列两项任务](条文补录1101.lean#L221) · [第 20 条 · 条件义务](条文补录401.lean#L132) · [第 21 条 · 禁止](行为规范001.lean#L144) · [第 22 条 · 及时办理](条文补录1201.lean#L104) · [第 23 条 · 分句条件义务](条文补录601.lean#L53) · [第 24 条 · 明示途径核对](条文补录2701.lean#L12) · [第 25 条 · 普遍禁止](条文补录701.lean#L27) · [第 26 条 · 两项禁止](条文补录601.lean#L66) · [第 27 条 · 义务与禁止](条文补录601.lean#L79) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 29 条 · 期限余量](数值规则.lean#L50) · [第 30 条 · 并列行为核对](条文补录2301.lean#L54) · [第 31 条 · 义务](行为规范001.lean#L148) · [第 32 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 34 条 · 禁止](行为规范001.lean#L152) · [35](茂名市城市市容和环境卫生管理条例.lean#L40) · [第 36 条 · 义务](行为规范001.lean#L156) · [第 37 条 · 条件义务](条文补录401.lean#L145) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 39 条 · 义务](行为规范001.lean#L160) · [第 40 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 41 条 · 普遍禁止](条文补录701.lean#L40) · [第 42 条 · 义务](行为规范001.lean#L164) · [第 43 条 · 义务](行为规范001.lean#L168) · [第 44 条 · 禁止行为](条文补录001.lean#L253) · [第 45 条 · 并列义务](条文补录401.lean#L158) · [第 46 条 · 并列义务](条文补录401.lean#L171) · [第 47 条 · 普遍禁止](条文补录701.lean#L53) · [第 48 条 · 并列义务](条文补录401.lean#L184) · [第 49 条 · 并列义务](条文补录401.lean#L197) · [第 50 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 51 条 · 条件义务](条文补录401.lean#L210) · [第 52 条 · 义务](行为规范001.lean#L172) · [第 53 条 · 编制文件](条文补录1601.lean#L64) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 55 条 · 义务](行为规范001.lean#L176) · [第 56 条 · 分句条件义务](条文补录601.lean#L92) · [第 57 条 · 任一情形](条文补录001.lean#L270) · [第 58 条 · 罚款区间](条文补录001.lean#L288) · [第 59 条 · 罚款区间](条文补录001.lean#L303) · [第 60 条 · 罚款上限](条文补录101.lean#L82) · [第 61 条 · 罚款区间](条文补录001.lean#L317) · [第 62 条 · 罚款区间](条文补录001.lean#L330) · [第 63 条 · 罚款上限](条文补录101.lean#L93) · [第 64 条 · 罚款上限](条文补录101.lean#L104) · [第 65 条 · 罚款区间](条文补录001.lean#L344) · [第 66 条 · 罚款区间](条文补录001.lean#L357) · [第 67 条 · 罚款区间](条文补录001.lean#L370) · [第 68 条 · 罚款区间](条文补录001.lean#L383) · [第 69 条 · 罚款区间](条文补录001.lean#L396) · [第 70 条 · 罚款区间](条文补录001.lean#L409) · [第 71 条 · 倍数罚款](条文补录101.lean#L115) · [第 72 条 · 罚款区间](条文补录001.lean#L422) · [第 73 条 · 罚款区间](条文补录001.lean#L435) · [第 74 条 · 罚款区间](条文补录001.lean#L448) · [第 75 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 76 条 · 罚款区间](条文补录001.lean#L461) · [第 77 条 · 罚款区间](条文补录001.lean#L474) · [第 78 条 · 罚款区间](条文补录001.lean#L487) · [第 79 条 · 罚款区间](条文补录001.lean#L500) · [第 80 条 · 罚款区间](条文补录001.lean#L514) · [第 81 条 · 罚款区间](条文补录001.lean#L527) · [第 82 条 · 何时开始施行](条文补录14201.lean#L56) |
| [茂名市文明行为促进条例](原文/茂名市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba81cc46f08) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 村居委员会职责](条文补录701.lean#L66) · [第 6 条 · 义务](行为规范001.lean#L183) · [第 7 条 · 义务](行为规范001.lean#L187) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [9](茂名市文明行为促进条例.lean#L11) · [10](茂名市文明行为促进条例.lean#L32) · [11](茂名市文明行为促进条例.lean#L54) · [12](茂名市文明行为促进条例.lean#L74) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 14 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 16 条 · 义务](行为规范001.lean#L191) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 18 条 · 首项核对办理规定](条文补录17501.lean#L12) · [19](茂名市文明行为促进条例.lean#L106) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 23 条 · 鼓励事项](条文补录1501.lean#L82) · [第 24 条 · 鼓励事项](条文补录1501.lean#L96) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [26](茂名市文明行为促进条例.lean#L125) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 28 条 · 制度建立和完善分项核对](条文补录7201.lean#L26) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 32 条 · 罚款区间](条文补录001.lean#L541) · [第 33 条 · 罚款区间](数值规则.lean#L65) · [第 34 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 35 条 · 何时开始施行](条文补录14402.lean#L14) |
| [茂名市新业态经营场所消防安全管理条例](原文/茂名市新业态经营场所消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990833e4282606) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L67) · [3](茂名市新业态经营场所消防安全管理条例.lean#L11) · [4](茂名市新业态经营场所消防安全管理条例.lean#L28) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L198) · [第 7 条 · 数量下限](条文补录101.lean#L129) · [第 8 条 · 会同办理](条文补录1201.lean#L117) · [第 9 条 · 加强工作](条文补录1701.lean#L64) · [10](茂名市新业态经营场所消防安全管理条例.lean#L47) · [第 11 条 · 清单义务适用](条文补录2001.lean#L13) · [第 12 条 · 清单义务适用](条文补录2001.lean#L27) · [第 13 条 · 清单义务适用](条文补录2001.lean#L41) · [第 14 条 · 清单义务适用](条文补录2001.lean#L55) · [第 15 条 · 清单义务适用](条文补录2001.lean#L69) · [16](茂名市新业态经营场所消防安全管理条例.lean#L80) · [第 17 条 · 数量下限](条文补录101.lean#L143) · [第 18 条 · 义务](行为规范001.lean#L202) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 20 条 · 责令事项核对](条文补录2601.lean#L12) · [第 21 条 · 罚款区间](数值规则.lean#L78) · [第 22 条 · 罚款上限](条文补录101.lean#L158) · [第 23 条 · 处分条件和处分记录](条文补录19101.lean#L10) · [24](茂名市新业态经营场所消防安全管理条例.lean#L98) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 26 条 · 何时开始施行](条文补录001.lean#L554) |
| [茂名市村庄规划建设管理条例](原文/茂名市村庄规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 清单职责适用](条文补录2001.lean#L83) · [第 7 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 9 条 · 各级职责](条文补录701.lean#L79) · [10](茂名市村庄规划建设管理条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L209) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 15 条 · 数量下限](条文补录101.lean#L169) · [第 16 条 · 工作日数余量](条文补录001.lean#L567) · [第 17 条 · 过半数](条文补录101.lean#L181) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 20 条 · 义务](行为规范001.lean#L213) · [第 21 条 · 并列义务](条文补录401.lean#L223) · [第 22 条 · 义务](行为规范001.lean#L217) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 24 条 · 鼓励事项](条文补录1501.lean#L124) · [第 25 条 · 协调关系核对](条文补录2701.lean#L25) · [第 26 条 · 免费办理](条文补录1201.lean#L130) · [第 27 条 · 数量上限](条文补录101.lean#L195) · [第 28 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 29 条 · 分句条件义务](条文补录601.lean#L105) · [第 30 条 · 期限余量](数值规则.lean#L91) · [第 31 条 · 义务](行为规范001.lean#L221) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 33 条 · 禁止行为](条文补录001.lean#L581) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 35 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 37 条 · 任一情形](条文补录001.lean#L599) · [第 38 条 · 任一情形](条文补录001.lean#L617) · [第 39 条 · 工作日数余量](条文补录001.lean#L637) · [第 40 条 · 义务](行为规范001.lean#L225) · [第 41 条 · 条件义务](条文补录401.lean#L236) · [第 42 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 43 条 · 义务](行为规范001.lean#L229) · [第 44 条 · 规划方案核对](条文补录1401.lean#L39) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 46 条 · 加强工作](条文补录1701.lean#L77) · [第 47 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 48 条 · 义务](行为规范001.lean#L233) · [第 49 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 51 条 · 同版引条前件](条文补录10201.lean#L12) · [第 52 条 · 责令事项核对](条文补录2601.lean#L26) · [第 53 条 · 责令事项核对](条文补录2601.lean#L40) · [第 54 条 · 罚款区间](条文补录001.lean#L657) · [第 55 条 · 何时开始施行](条文补录14201.lean#L70) |
| [茂名市森林防火联防条例](原文/茂名市森林防火联防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L90) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 并列三项任务](条文补录1101.lean#L234) · [第 7 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L240) · [第 9 条 · 并列行为核对](条文补录2301.lean#L68) · [第 10 条 · 义务](行为规范001.lean#L244) · [第 11 条 · 并列两项任务](条文补录1101.lean#L247) · [第 12 条 · 加强工作](条文补录1701.lean#L90) · [13](茂名市森林防火联防条例.lean#L11) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 16 条 · 前件合读与禁止行为](条文补录15301.lean#L29) · [第 17 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 19 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 20 条 · 罚款区间](数值规则.lean#L105) · [第 21 条 · 罚款区间](条文补录001.lean#L670) · [第 22 条 · 何时开始施行](条文补录14201.lean#L84) |
| [茂名市气象灾害防御条例](原文/茂名市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8) | 42 | [1](茂名市气象灾害防御条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [6](茂名市气象灾害防御条例.lean#L24) · [第 7 条 · 义务](行为规范001.lean#L251) · [第 8 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 11 条 · 并列三项任务](条文补录1101.lean#L260) · [第 12 条 · 并列四项任务](条文补录1101.lean#L273) · [第 13 条 · 并列三项任务](条文补录1101.lean#L286) · [第 14 条 · 加强工作](条文补录1701.lean#L116) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 16 条 · 条件义务](条文补录401.lean#L249) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 18 条 · 制定文件](条文补录1601.lean#L129) · [第 19 条 · 义务](行为规范001.lean#L255) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 21 条 · 条件义务](条文补录401.lean#L262) · [第 22 条 · 并列时效核对](条文补录2301.lean#L82) · [第 23 条 · 组织活动](条文补录1701.lean#L129) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 25 条 · 工作日数余量](条文补录001.lean#L684) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 27 条 · 鼓励事项](条文补录1501.lean#L138) · [第 28 条 · 鼓励事项](条文补录1501.lean#L152) · [第 29 条 · 标准规范核对](条文补录1401.lean#L52) · [第 30 条 · 义务](行为规范001.lean#L259) · [31](茂名市气象灾害防御条例.lean#L37) · [32](茂名市气象灾害防御条例.lean#L53) · [33](茂名市气象灾害防御条例.lean#L83) · [第 34 条 · 义务](行为规范001.lean#L263) · [第 35 条 · 阶段禁止](条文补录501.lean#L67) · [第 36 条 · 及时办理](条文补录1201.lean#L143) · [第 37 条 · 义务与禁止](条文补录601.lean#L118) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 39 条 · 罚款上限](条文补录101.lean#L208) · [第 40 条 · 罚款区间](条文补录001.lean#L698) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L91) · [42](施行日期.lean#L1) |
| [茂名市烟花爆竹安全管理条例](原文/茂名市烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30) | 42 | [1](茂名市烟花爆竹安全管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L107) · [第 3 条 · 并列五项任务](条文补录1101.lean#L299) · [4](茂名市烟花爆竹安全管理条例.lean#L67) · [5](茂名市烟花爆竹安全管理条例.lean#L26) · [第 6 条 · 并列义务](条文补录401.lean#L275) · [第 7 条 · 工作日数余量](条文补录001.lean#L711) · [第 8 条 · 并列原则核对](条文补录1401.lean#L65) · [第 9 条 · 直接禁止行为](条文补录14801.lean#L13) · [10](茂名市烟花爆竹安全管理条例.lean#L100) · [11](茂名市烟花爆竹安全管理条例.lean#L122) · [第 12 条 · 数量上限](条文补录101.lean#L221) · [第 13 条 · 义务](行为规范001.lean#L270) · [第 14 条 · 义务](行为规范001.lean#L274) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [16](茂名市烟花爆竹安全管理条例.lean#L150) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 18 条 · 明确适用的标准或规范](条文补录25501.lean#L9) · [19](茂名市烟花爆竹安全管理条例.lean#L42) · [20](茂名市烟花爆竹安全管理条例.lean#L169) · [21](茂名市烟花爆竹安全管理条例.lean#L190) · [第 22 条 · 条件义务](条文补录401.lean#L288) · [第 23 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L278) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 26 条 · 条件义务](条文补录401.lean#L301) · [27](茂名市烟花爆竹安全管理条例.lean#L204) · [28](茂名市烟花爆竹安全管理条例.lean#L226) · [第 29 条 · 义务](行为规范001.lean#L282) · [30](茂名市烟花爆竹安全管理条例.lean#L242) · [第 31 条 · 罚款区间](条文补录001.lean#L725) · [第 32 条 · 罚款区间](条文补录001.lean#L738) · [第 33 条 · 罚款上限](条文补录101.lean#L233) · [第 34 条 · 罚款区间](条文补录001.lean#L751) · [第 35 条 · 罚款区间](条文补录001.lean#L764) · [第 36 条 · 罚款区间](条文补录001.lean#L781) · [第 37 条 · 罚款区间](条文补录001.lean#L794) · [第 38 条 · 罚款区间](条文补录001.lean#L809) · [第 39 条 · 罚款区间](数值规则.lean#L118) · [第 40 条 · 罚款区间](条文补录001.lean#L822) · [第 41 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 42 条 · 何时开始施行](条文补录14402.lean#L28) |
| [茂名市露天矿生态公园保护管理条例](原文/茂名市露天矿生态公园保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b9f6e766ebb) | 54 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [2](茂名市露天矿生态公园保护管理条例.lean#L11) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 4 条 · 并列原则核对](条文补录1401.lean#L91) · [第 5 条 · 义务](行为规范001.lean#L323) · [第 6 条 · 分项义务](条文补录301.lean#L155) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L327) · [第 9 条 · 清单义务适用](条文补录2001.lean#L139) · [第 10 条 · 清单义务适用](条文补录2001.lean#L153) · [第 11 条 · 规划方案核对](条文补录1401.lean#L104) · [第 12 条 · 阶段义务](条文补录501.lean#L93) · [第 13 条 · 及时办理](条文补录1201.lean#L195) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 15 条 · 义务](行为规范001.lean#L331) · [第 16 条 · 义务](行为规范001.lean#L335) · [第 17 条 · 义务](行为规范001.lean#L339) · [第 18 条 · 义务](行为规范001.lean#L343) · [第 19 条 · 义务](行为规范001.lean#L347) · [第 20 条 · 并列义务](条文补录401.lean#L405) · [第 21 条 · 普遍禁止](条文补录701.lean#L92) · [第 22 条 · 义务](行为规范001.lean#L351) · [第 23 条 · 义务](行为规范001.lean#L355) · [第 24 条 · 明示途径核对](条文补录2701.lean#L51) · [第 25 条 · 义务](行为规范001.lean#L359) · [第 26 条 · 分句条件义务](条文补录601.lean#L144) · [第 27 条 · 义务](行为规范001.lean#L363) · [第 28 条 · 义务](行为规范001.lean#L367) · [第 29 条 · 普遍禁止](条文补录701.lean#L105) · [第 30 条 · 义务](行为规范001.lean#L371) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 32 条 · 禁止行为](条文补录001.lean#L948) · [33](茂名市露天矿生态公园保护管理条例.lean#L25) · [第 34 条 · 义务](行为规范001.lean#L375) · [第 35 条 · 义务](行为规范001.lean#L379) · [第 36 条 · 义务](行为规范001.lean#L383) · [第 37 条 · 义务](行为规范001.lean#L387) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 39 条 · 义务](行为规范001.lean#L391) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 41 条 · 义务](行为规范001.lean#L395) · [第 42 条 · 义务](行为规范001.lean#L399) · [第 43 条 · 义务](行为规范001.lean#L403) · [第 44 条 · 义务](行为规范001.lean#L407) · [第 45 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 46 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 47 条 · 罚款区间](条文补录001.lean#L966) · [第 48 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 49 条 · 罚款区间](条文补录001.lean#L979) · [第 50 条 · 罚款区间](条文补录001.lean#L995) · [第 51 条 · 罚款区间](数值规则.lean#L157) · [第 52 条 · 罚款区间](条文补录001.lean#L1008) · [第 53 条 · 罚款区间](条文补录001.lean#L1025) · [第 54 条 · 何时开始施行](条文补录14201.lean#L126) |
| [茂名市高州水库水质保护条例](原文/茂名市高州水库水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 9 条 · 并列两项任务](条文补录1101.lean#L364) · [第 10 条 · 社会公开](条文补录1201.lean#L208) · [第 11 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 12 条 · 义务](行为规范001.lean#L414) · [13](茂名市高州水库水质保护条例.lean#L11) · [第 14 条 · 分句条件义务](条文补录601.lean#L157) · [第 15 条 · 清单禁止适用](条文补录2001.lean#L167) · [第 16 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 18 条 · 普遍禁止](条文补录701.lean#L118) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 20 条 · 义务](行为规范001.lean#L418) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 22 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 23 条 · 条件义务](条文补录401.lean#L418) · [第 24 条 · 并列两项任务](条文补录1101.lean#L377) · [第 25 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 26 条 · 鼓励职责核对](条文补录2801.lean#L117) · [第 27 条 · 义务](行为规范001.lean#L422) · [第 28 条 · 直接负责事项](条文补录801.lean#L206) · [第 29 条 · 义务](行为规范001.lean#L426) · [第 30 条 · 并列义务](条文补录401.lean#L431) · [第 31 条 · 可选会同办理环节](条文补录7501.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L430) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 34 条 · 单独分句中的选择办理](条文补录16401.lean#L47) · [第 35 条 · 任一情形](条文补录001.lean#L1039) · [第 36 条 · 罚款区间](条文补录001.lean#L1058) · [第 37 条 · 任一情形](条文补录001.lean#L1073) · [第 38 条 · 任一情形](条文补录001.lean#L1090) · [第 39 条 · 罚款区间](数值规则.lean#L170) · [第 40 条 · 任一情形](条文补录001.lean#L1110) · [41](茂名市高州水库水质保护条例.lean#L35) |
| [茂名市生活垃圾分类管理条例](原文/茂名市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L123) · [第 3 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 并列两项任务](条文补录1101.lean#L312) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 7 条 · 并列三项任务](条文补录1101.lean#L325) · [第 8 条 · 会同办理](条文补录1201.lean#L156) · [第 9 条 · 数量下限](条文补录101.lean#L244) · [第 10 条 · 明确事项核对](条文补录3001.lean#L25) · [第 11 条 · 条件义务](条文补录401.lean#L314) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 14 条 · 制定文件](条文补录1601.lean#L168) · [第 15 条 · 并列行为核对](条文补录2301.lean#L96) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 17 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 18 条 · 清单义务适用](条文补录2001.lean#L97) · [第 19 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 20 条 · 义务](行为规范001.lean#L289) · [第 21 条 · 组织实施主体](条文补录2201.lean#L77) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 23 条 · 数量上限](条文补录101.lean#L256) · [第 24 条 · 清单义务适用](条文补录2001.lean#L111) · [第 25 条 · 条件义务](条文补录401.lean#L327) · [第 26 条 · 清单义务适用](条文补录2001.lean#L125) · [第 27 条 · 及时办理](条文补录1201.lean#L169) · [第 28 条 · 鼓励事项](条文补录1501.lean#L166) · [第 29 条 · 并列义务](条文补录401.lean#L340) · [第 30 条 · 并列两项任务](条文补录1101.lean#L338) · [第 31 条 · 制定编制主体](条文补录2201.lean#L90) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 34 条 · 任一情形](条文补录001.lean#L835) · [第 35 条 · 罚款区间](条文补录001.lean#L851) · [第 36 条 · 罚款区间](条文补录001.lean#L864) · [第 37 条 · 罚款区间](数值规则.lean#L131) · [第 38 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 39 条 · 何时开始施行](条文补录14201.lean#L98) |
| [茂名市畜禽养殖污染防治条例](原文/茂名市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L139) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 义务](行为规范001.lean#L296) · [第 7 条 · 规定要求核对](条文补录1401.lean#L78) · [第 8 条 · 义务](行为规范001.lean#L300) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 12 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L31) · [第 13 条 · 主体权利行使](条文补录901.lean#L51) · [第 14 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 15 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 16 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L304) · [第 19 条 · 加强工作](条文补录1701.lean#L142) · [第 20 条 · 并列两项任务](条文补录1101.lean#L351) · [第 21 条 · 条件义务](条文补录401.lean#L353) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 23 条 · 条件义务](条文补录401.lean#L366) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 26 条 · 义务](行为规范001.lean#L308) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L101) · [第 28 条 · 条件义务](条文补录401.lean#L379) · [第 29 条 · 条件义务](条文补录401.lean#L392) · [第 30 条 · 义务](行为规范001.lean#L312) · [第 31 条 · 会同办理](条文补录1201.lean#L182) · [第 32 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 34 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 36 条 · 义务](行为规范001.lean#L316) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 38 条 · 罚款区间](条文补录001.lean#L877) · [第 39 条 · 罚款区间](条文补录001.lean#L891) · [第 40 条 · 罚款区间](条文补录001.lean#L905) · [第 41 条 · 罚款区间](数值规则.lean#L144) · [第 42 条 · 任一情形](条文补录001.lean#L918) · [第 43 条 · 罚款区间](条文补录001.lean#L935) · [第 44 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 45 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 46 条 · 何时开始施行](条文补录14201.lean#L112) |
