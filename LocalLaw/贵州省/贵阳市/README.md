# 贵阳市地方性法规

[返回贵州省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 71 件**　共归档 71 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 2,349 / 2,349 个可计条号，其中 2,283 条涉及具体规则，另有 66 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [贵阳市人民调解条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第四条　建立、完善人民调解、行政调解、司法调解相衔接的工作机制。

[第 4 条 · 三类调解衔接 · 查看 Lean 形式化](贵阳市人民调解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类调解衔接。建立并完善人民调解、行政调解与司法调解相衔接的工作机制 -/
def coordinationCoversRequiredTypes (people administrative judicial : Bool) : Bool :=
  people && administrative && judicial

theorem coordination_requires_judicial_mediation (people administrative : Bool) :
    coordinationCoversRequiredTypes people administrative false = false := by
  simp [coordinationCoversRequiredTypes]

example : coordinationCoversRequiredTypes true true true = true := rfl
example : coordinationCoversRequiredTypes true false true = false := rfl
```

</details>

> 第五条　人民调解委员会调解民间纠纷不收费。

[第 5 条 · 人民调解免费 · 查看 Lean 形式化](贵阳市人民调解条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人民调解免费。人民调解委员会调解民间纠纷不得收费 -/
def violatesMediationFeeRule (byCommittee civilDispute chargedFee : Bool) : Bool :=
  byCommittee && civilDispute && chargedFee

theorem civil_mediation_charge_violates_rule :
    violatesMediationFeeRule true true true = true := rfl

example : violatesMediationFeeRule true true false = false := rfl
example : violatesMediationFeeRule false true true = false := rfl
```

</details>

### [贵阳市人民防空工程建设管理办法](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第一条　为加强人民防空工程（以下简称人防工程）的建设、维护和管理，保证平时和战时的有效使用，充分发挥战备、社会、经济效益，根据国家有关法律、法规的规定，结合本市实际，制定本办法。

[第 1 条 · 立法目的 · 查看 Lean 形式化](贵阳市人民防空工程建设管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强工程建设维护和管理，保证有效使用并发挥所列效益 -/
def civilDefencePurpose (constructionMaintenanceManagement effectiveUse benefits : Bool) : Bool :=
  constructionMaintenanceManagement && effectiveUse && benefits
theorem civilDefencePurposeComplete : civilDefencePurpose true true true = true := by decide
example : civilDefencePurpose true true true = true := by decide
example : civilDefencePurpose false true true = false := by decide
```

</details>

> 第四条　本市人防工程的建设、维护、管理和使用，在县级以上人民政府领导下，由有管理权限的人民防空主管部门负责。

[第 4 条 · 主管体制 · 查看 Lean 形式化](贵阳市人民防空工程建设管理办法.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管体制。县级以上政府领导，由有管理权限的主管部门负责 -/
def competentDepartment (countyLevelOrAboveLeadership civilDefenceDepartmentHasJurisdiction : Bool) : Bool :=
  countyLevelOrAboveLeadership && civilDefenceDepartmentHasJurisdiction
theorem competentDepartmentTrue (countyLevelOrAboveLeadership civilDefenceDepartmentHasJurisdiction : Bool) :
    competentDepartment countyLevelOrAboveLeadership civilDefenceDepartmentHasJurisdiction = true ↔ countyLevelOrAboveLeadership = true ∧ civilDefenceDepartmentHasJurisdiction = true := by
  simp [competentDepartment]
example : competentDepartment true true = true := by decide
example : competentDepartment true false = false := by decide
```

</details>

> 第五条　公安、发展改革、住房城乡建设、自然资源和规划、城市管理、市场监管、税务、卫生健康、电力、邮政、电信、金融等主管部门，应当按照有关规定积极配合人民防空主管部门做好人防工程的建设、维护、管理和使用工作。

[第 5 条 · 主管部门配合 · 查看 Lean 形式化](贵阳市人民防空工程建设管理办法.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门配合。列举部门按有关规定配合主管部门工作 -/
def departmentCooperation (listedDepartment accordingToRules : Bool) : Bool :=
  listedDepartment && accordingToRules
theorem departmentCooperationTrue (listedDepartment accordingToRules : Bool) :
    departmentCooperation listedDepartment accordingToRules = true ↔ listedDepartment = true ∧ accordingToRules = true := by
  simp [departmentCooperation]
example : departmentCooperation true true = true := by decide
example : departmentCooperation false true = false := by decide
```

</details>

> 第六条　在人防工程建设、维护、管理和使用中做出显著成绩的单位和个人，县级以上人民政府及其人民防空主管部门应当给予表彰和奖励。

[第 6 条 · 表彰奖励 · 查看 Lean 形式化](贵阳市人民防空工程建设管理办法.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励。县级以上政府及其主管部门应奖励取得显著成绩的单位个人 -/
def civilDefenceAward (organizationOrIndividual significantAchievement : Bool) : Bool :=
  organizationOrIndividual && significantAchievement
theorem civilDefenceAwardTrue (organizationOrIndividual significantAchievement : Bool) :
    civilDefenceAward organizationOrIndividual significantAchievement = true ↔ organizationOrIndividual = true ∧ significantAchievement = true := by
  simp [civilDefenceAward]
example : civilDefenceAward true true = true := by decide
example : civilDefenceAward true false = false := by decide
```

</details>

> 第十一条　城镇私有住宅按照原房原面积维修改造和农村修建私有住宅，可以不修建防空地下室，免缴易地建设费。

[第 11 条 · 私宅建设配建和费用例外 · 查看 Lean 形式化](贵阳市人民防空工程建设管理办法.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 私宅建设配建和费用例外。城镇旧私宅按原房原面积维修改造或农村新建私宅，可免建免缴。 -/
def privateHomeCivilDefenseWaiver (urbanPrivateRepairOriginalHouseAndArea ruralPrivateConstruction : Bool) : Bool :=
  urbanPrivateRepairOriginalHouseAndArea || ruralPrivateConstruction
theorem privateHomeCivilDefenseExemption (urbanPrivateRepairOriginalHouseAndArea : Bool) :
    privateHomeCivilDefenseWaiver urbanPrivateRepairOriginalHouseAndArea true = true := by simp [privateHomeCivilDefenseWaiver]
example : privateHomeCivilDefenseWaiver true false = true := by decide
example : privateHomeCivilDefenseWaiver false false = false := by decide
```

</details>

> 第十八条　不得在人防工程内生产、储存易燃、易爆、剧毒、腐蚀性、放射性物品。

[第 18 条 · 危险品禁止的适用条件 · 查看 Lean 形式化](贵阳市人民防空工程建设管理办法.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险品禁止的适用条件。人防工程内不得生产或储存条文所列危险品。 -/
def dangerousMaterialCivilDefenseBan (insideCivilDefenseWorks listedHazardousMaterial productionOrStorage : Bool) : Bool :=
  insideCivilDefenseWorks && listedHazardousMaterial && productionOrStorage

theorem dangerousMaterialCivilDefenseBanIff (insideCivilDefenseWorks listedHazardousMaterial productionOrStorage : Bool) :
    dangerousMaterialCivilDefenseBan insideCivilDefenseWorks listedHazardousMaterial productionOrStorage = true ↔ insideCivilDefenseWorks = true ∧ listedHazardousMaterial = true ∧ productionOrStorage = true := by
  simp [dangerousMaterialCivilDefenseBan, Bool.and_eq_true, and_assoc]

example : dangerousMaterialCivilDefenseBan true true true = true := by decide
example : dangerousMaterialCivilDefenseBan false true true = false := by decide
example : dangerousMaterialCivilDefenseBan true false true = false := by decide
example : dangerousMaterialCivilDefenseBan true true false = false := by decide
```

</details>

> 第十九条　不得在人防工程安全防护范围内进行爆破、钻探、开渠等危及人防工程的作业，不得占用、堵塞和破坏人防工程出入口，禁止向人防工程内部及其孔口附近排泄废气、废水和倾倒废弃物。

[第 19 条 · 禁止事项的行政范围 · 查看 Lean 形式化](贵阳市人民防空工程建设管理办法.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止事项的行政范围。安全防护范围内禁止危害工程的作业，禁止占堵毁损出入口，内部和孔口附近禁止排放、倾倒。 -/
def facilityProtectionProhibition (insideProtectionArea hazardousWork obstructsOrDamagesEntrance
    insideFacilityOrNearOpening dischargeOrDump : Bool) : Bool :=
  (insideProtectionArea && hazardousWork) || obstructsOrDamagesEntrance ||
    (insideFacilityOrNearOpening && dischargeOrDump)
theorem civilDefenseDumpingBanScope (insideFacilityOrNearOpening dischargeOrDump : Bool) :
    facilityProtectionProhibition false false false insideFacilityOrNearOpening dischargeOrDump = true ↔
    insideFacilityOrNearOpening = true ∧ dischargeOrDump = true := by
  simp [facilityProtectionProhibition, Bool.and_eq_true]
example : facilityProtectionProhibition false false true false false = true := by decide
example : facilityProtectionProhibition false false false false true = false := by decide
```

</details>

> 第二十四条　人防工程除重要指挥和通信枢纽工程外，平时应当尽量利用，为经济建设和人民生活服务。

[第 24 条 · 平时使用范围 · 查看 Lean 形式化](贵阳市人民防空工程建设管理办法.lean#L166)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平时使用范围。非重要指挥及通信枢纽工程平时尽量用于经济建设和民生。 -/
def peacetimeUseEncouraged (importantCommand importantCommunications : Bool) : Bool :=
  !(importantCommand || importantCommunications)
theorem peacetimeCivilDefenseUseScopeIff (importantCommand importantCommunications : Bool) :
    peacetimeUseEncouraged importantCommand importantCommunications = true ↔
    importantCommand = false ∧ importantCommunications = false := by
  cases importantCommand <;> cases importantCommunications <;> decide
example : peacetimeUseEncouraged false false = true := by decide
example : peacetimeUseEncouraged true false = false := by decide
```

</details>

> 第二十五条　人防公用工程的开发利用由人民防空主管部门负责。单位人防工程优先由建设单位使用，单位不使用的，人民防空主管部门可以与单位协商调整使用。

[第 25 条 · 公用及单位工程开发利用 · 查看 Lean 形式化](贵阳市人民防空工程建设管理办法.lean#L180)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公用及单位工程开发利用。公用工程由主管部门负责，单位工程建设单位优先用，未使用时主管部门可以协商调整。 -/
inductive FacilityUseAllocation where
  | publicAuthorityManages | developerPriority | consultativeAdjustment
  deriving DecidableEq
def facilityUseAllocation (publicWork developerUses : Bool) : FacilityUseAllocation :=
  if publicWork then .publicAuthorityManages
  else if developerUses then .developerPriority else .consultativeAdjustment
theorem unitCivilDefenseUseAllocation : facilityUseAllocation false false = .consultativeAdjustment := by rfl
example : facilityUseAllocation false true = .developerPriority := by decide
example : facilityUseAllocation true false ≠ .consultativeAdjustment := by decide
```

</details>

> 第三十三条　违反本办法的单位和个人，由人民防空主管部门向其送达"违章通知书"，限期改正，逾期不改者，依法给予行政处罚。

[第 33 条 · 违章通知及处罚 · 查看 Lean 形式化](贵阳市人民防空工程建设管理办法.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违章通知及处罚。由主管部门送达通知限期改正，逾期不改依法予以行政处罚 -/
def lateCorrectionPenalty (noticeServed correctionOverdue : Bool) : Bool :=
  noticeServed && correctionOverdue
theorem lateCorrectionPenaltyTrue (noticeServed correctionOverdue : Bool) :
    lateCorrectionPenalty noticeServed correctionOverdue = true ↔ noticeServed = true ∧ correctionOverdue = true := by
  simp [lateCorrectionPenalty]
example : lateCorrectionPenalty true true = true := by decide
example : lateCorrectionPenalty true false = false := by decide
```

</details>

> 第三十四条　人防工程管理人员玩忽职守，滥用职权，徇私舞弊，泄露秘密，贪污受贿，挪用易地建设费和使用费，情节轻微的，由其所在单位或者有关机关批评教育、依法给予处分。

[第 34 条 · 轻微情节处分 · 查看 Lean 形式化](贵阳市人民防空工程建设管理办法.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 轻微情节处分。管理人员有列举行为，情节轻微时由所在单位或有关机关批评教育并依法处分 -/
def minorMisconductDiscipline (managementStaff listedMisconduct minorCircumstances : Bool) : Bool :=
  managementStaff && listedMisconduct && minorCircumstances
theorem minorMisconductDisciplineTrue (managementStaff listedMisconduct minorCircumstances : Bool) :
    minorMisconductDiscipline managementStaff listedMisconduct minorCircumstances = true ↔ managementStaff = true ∧ listedMisconduct = true ∧ minorCircumstances = true := by
  simp [minorMisconductDiscipline, and_assoc]
example : minorMisconductDiscipline true true true = true := by decide
example : minorMisconductDiscipline true true false = false := by decide
```

</details>

> 第三十五条　本办法规定的易地建设费，由人民防空主管部门按照财政、物价部门核定的标准收取，专款专用。人民防空主管部门依照本办法规定实施的罚款上缴财政。

[第 35 条 · 费用收取和用途 · 查看 Lean 形式化](贵阳市人民防空工程建设管理办法.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用收取和用途。主管部门按核定标准收取易地建设费，专款专用 -/
def dedicatedFees (competentDepartment approvedRates dedicatedUse : Bool) : Bool :=
  competentDepartment && approvedRates && dedicatedUse
theorem dedicatedFeesTrue (competentDepartment approvedRates dedicatedUse : Bool) :
    dedicatedFees competentDepartment approvedRates dedicatedUse = true ↔ competentDepartment = true ∧ approvedRates = true ∧ dedicatedUse = true := by
  simp [dedicatedFees, and_assoc]
example : dedicatedFees true true true = true := by decide
example : dedicatedFees true false true = false := by decide
```

</details>

> 第三十七条　本办法自公布之日起施行。本市原发布的有关规定，凡与本办法不一致的，一律以本办法为准。

[第 37 条 · 施行日期 · 查看 Lean 形式化](贵阳市人民防空工程建设管理办法.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。条文以公布日为施行日，按档案公布日2021年6月7日 -/
def civilDefenceStarts (day : Nat) : Bool := decide (20210607 ≤ day)
theorem civilDefenceStartsBoundary (day : Nat) : civilDefenceStarts day = true ↔ 20210607 ≤ day := by
  simp [civilDefenceStarts]
example : civilDefenceStarts 20210607 = true := by decide
example : civilDefenceStarts 20210606 = false := by decide
```

</details>

### [贵阳市住房租赁管理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410)

索引公布日 2026-09-28，施行日 2026-10-01。

> 第九条　按间出租住房的，每间房间人均建筑面积不得低于五平方米，居住人具有法定赡养、抚养、扶养关系和医疗护理等特殊情况的除外。
> 按间出租住房的，每间房间安装独立式感烟火灾探测报警器、断路器（熔断器）和剩余电流动作保护器（漏电保护器），配备灭火器。

[第 9 条 · 按间出租面积及安全设备 · 查看 Lean 形式化](贵阳市住房租赁管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按间出租面积及安全设备。按间出租每人不少于五平方米，法定关系或医疗护理等特殊情形除外；仍须安装条文所列安全设备并配灭火器。 -/
def rentalRoomCompliance (rentedByRoom hasAreaException : Bool) (floorArea occupants : Nat)
    (smokeAlarm breakerOrFuse residualCurrentDevice extinguisher : Bool) : Bool :=
  !rentedByRoom || ((hasAreaException || decide (5 * occupants ≤ floorArea)) &&
    smokeAlarm && breakerOrFuse && residualCurrentDevice && extinguisher)
theorem rentalRoomAreaAndEquipmentIff (floorArea occupants : Nat)
    (smokeAlarm breakerOrFuse residualCurrentDevice extinguisher : Bool) :
    rentalRoomCompliance true false floorArea occupants smokeAlarm breakerOrFuse
      residualCurrentDevice extinguisher = true ↔
    5 * occupants ≤ floorArea ∧ smokeAlarm = true ∧ breakerOrFuse = true ∧
    residualCurrentDevice = true ∧ extinguisher = true := by
  simp [rentalRoomCompliance, Bool.and_eq_true, and_assoc]
example : rentalRoomCompliance true false 10 2 true true true true = true := by decide
example : rentalRoomCompliance true false 9 2 true true true true = false := by decide
example : rentalRoomCompliance true true 9 2 true true true false = false := by decide
```

</details>

### [贵阳市停车场条例](https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774)

2022年12月9日通过，2023年3月25日贵州省人大常委会批准。

> 第十七条　有下列情形之一的，免收机动车停放服务费：
> （一）在道路停车泊位停放不超过15分钟的；
> （二）在道路停车泊位以外的其他停车场停放不超过30分钟的；
> （三）执行任务的军车、制式警车、消防车、抢险救灾车，执行紧急服务的救护车、市政设施维护维修车和殡葬车。
> 超过免费停放时长的，按照实际停放时长计费。
> 法律、法规对免收机动车停放服务费有其他规定的，从其规定。

[第 17 条 · 第一款第一、二项 · 查看 Lean 形式化](贵阳市停车场条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def durationExempt (onRoad : Bool) (seconds : Nat) : Prop :=
  seconds ≤ (if onRoad then 900 else 1800)

theorem over_fifteen_iff (onRoad : Bool) (seconds : Nat)
    (longer : 900 < seconds) (within : seconds ≤ 1800) :
    durationExempt onRoad seconds ↔ onRoad = false := by
  cases onRoad <;> simp [durationExempt, longer, within]

example : durationExempt true 900 := by unfold durationExempt; decide
example : ¬ durationExempt true 901 := by unfold durationExempt; decide
example : durationExempt false 1800 := by unfold durationExempt; decide
example : ¬ durationExempt false 1801 := by unfold durationExempt; decide
```

</details>

### [贵阳市健康医疗大数据应用发展条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第一条　为了满足人民群众健康医疗需求，加强和规范健康医疗大数据应用发展，整合、扩大健康医疗资源供给，提升健康医疗服务质量和效率，培育健康医疗大数据应用发展新业态，根据有关法律、法规规定，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](贵阳市健康医疗大数据应用发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。满足健康医疗需求，规范应用发展，整合和扩大供给，提高质量和效率，培育新业态 -/
def healthDataPurpose (meetNeeds governApplications resourceSupply serviceQualityEfficiency newBusinessForms : Bool) : Bool :=
  meetNeeds && governApplications && resourceSupply && serviceQualityEfficiency && newBusinessForms
theorem healthDataPurposeComplete : healthDataPurpose true true true true true = true := by decide
example : healthDataPurpose true true true true true = true := by decide
example : healthDataPurpose false true true true true = false := by decide
```

</details>

> 第二条　本市行政区域内信息系统接入市级全民健康信息平台（以下简称"市级平台"）的卫生健康机构、健康医疗服务企业等，从事健康医疗大数据应用发展活动，适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](贵阳市健康医疗大数据应用发展条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市内系统接入市级平台的相关机构企业开展应用发展活动适用 -/
def healthDataApplies (inCity connected dataApplicationDevelopment : Bool) : Bool :=
  inCity && connected && dataApplicationDevelopment
theorem healthDataAppliesTrue (inCity connected dataApplicationDevelopment : Bool) :
    healthDataApplies inCity connected dataApplicationDevelopment = true ↔ inCity = true ∧ connected = true ∧ dataApplicationDevelopment = true := by
  simp [healthDataApplies, and_assoc]
example : healthDataApplies true true true = true := by decide
example : healthDataApplies true false true = false := by decide
```

</details>

> 第九条　市级及市级以下公办卫生健康机构、国有健康医疗服务企业应当按照国家和地方相关目录、标准，采集公共卫生、计划生育、健康服务、医疗服务、医疗保障、药品供应、医疗器械、应急指挥、健康管理和综合管理等健康医疗数据，建设、改造、管理和维护自身信息系统，并与市级平台互联互通。
> 鼓励前款以外的卫生健康机构和健康医疗服务企业等按照国家和地方标准采集健康医疗数据，建设、改造自身信息系统，接入市级平台。

[第 9 条 · 平台互联义务的主体 · 查看 Lean 形式化](贵阳市健康医疗大数据应用发展条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平台互联义务的主体。市级及以下公办卫生健康机构、国有健康医疗服务企业应与市级平台互联互通 -/
def mandatorySystemLink (publicHealthInstitution stateOwnedHealthEnterprise atOrBelowCityLevel : Bool) : Bool :=
  (publicHealthInstitution || stateOwnedHealthEnterprise) && atOrBelowCityLevel
theorem mandatorySystemLinkTrue (publicHealthInstitution stateOwnedHealthEnterprise atOrBelowCityLevel : Bool) :
    mandatorySystemLink publicHealthInstitution stateOwnedHealthEnterprise atOrBelowCityLevel = true ↔ (publicHealthInstitution = true ∨ stateOwnedHealthEnterprise = true) ∧ atOrBelowCityLevel = true := by
  simp [mandatorySystemLink]
example : mandatorySystemLink false true true = true := by decide
example : mandatorySystemLink true false false = false := by decide
```

</details>

> 第二十六条　卫生健康等有关主管部门、卫生健康机构和健康医疗服务企业应当根据《中华人民共和国网络安全法》《贵阳市大数据安全管理条例》等法律、法规的规定，建立、完善安全管理制度，落实安全责任、操作规程和技术规范，保障数据安全，保护个人隐私。

[第 26 条 · 制度责任和保护要求 · 查看 Lean 形式化](贵阳市健康医疗大数据应用发展条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制度责任和保护要求。建立完善管理制度并落实责任、规程和规范，保障数据安全和个人隐私 -/
def governanceMeasures (managementSystem securityResponsibility operatingRules technicalStandards dataSecurity privacy : Bool) : Bool :=
  managementSystem && securityResponsibility && operatingRules && technicalStandards && dataSecurity && privacy
theorem governanceMeasuresTrue (managementSystem securityResponsibility operatingRules technicalStandards dataSecurity privacy : Bool) :
    governanceMeasures managementSystem securityResponsibility operatingRules technicalStandards dataSecurity privacy = true ↔ managementSystem = true ∧ securityResponsibility = true ∧ operatingRules = true ∧ technicalStandards = true ∧ dataSecurity = true ∧ privacy = true := by
  simp [governanceMeasures, and_assoc]
example : governanceMeasures true true true true true true = true := by decide
example : governanceMeasures true true true true true false = false := by decide
```

</details>

> 第二十七条　公办卫生健康机构、国有健康医疗服务企业及其从业人员违反本条例规定，有下列情形之一的，由卫生健康主管部门责令限期整改；拒不改正的，由其主管部门或者有关机关对直接负责的主管人员和其他直接责任人员依法予以处理：
> （一）未履行信息系统建设、改造、管理和维护义务，或者未将信息系统与市级平台互联互通的；
> （二）未按照国家和地方相关标准采集数据的；
> （三）未按照规定采集居民身份证号或者其他有效身份证明作为电子病历、电子处方等健康医疗数据标识的；
> （四）未将业务活动产生的健康医疗数据汇聚、存储到市级平台的；
> （五）未对健康医疗数据进行更新，实行动态管理的。
> 其他卫生健康机构、健康医疗服务企业及其从业人员违反前款第三项、第四项、第五项规定的，由卫生健康主管部门责令限期改正。
> 本条规定的行为，本市无管理权限的，报请有管理权限的省级有关部门依法处理。

[第 27 条 · 限期整改或改正 · 查看 Lean 形式化](贵阳市健康医疗大数据应用发展条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期整改或改正。本市有管理权限时公办或国有主体适用五项违规，其他主体适用第三至第五项 -/
def localRectification (cityHasAuthority publicOrStateOwned anyListedViolation violationInItemsThreeToFive : Bool) : Bool :=
  cityHasAuthority && ((publicOrStateOwned && anyListedViolation) || violationInItemsThreeToFive)
theorem localRectificationTrue (cityHasAuthority publicOrStateOwned anyListedViolation violationInItemsThreeToFive : Bool) :
    localRectification cityHasAuthority publicOrStateOwned anyListedViolation violationInItemsThreeToFive = true ↔ cityHasAuthority = true ∧ ((publicOrStateOwned = true ∧ anyListedViolation = true) ∨ violationInItemsThreeToFive = true) := by
  simp [localRectification]
example : localRectification true false true true = true := by decide
example : localRectification true false true false = false := by decide
```

</details>

> 第二十八条　有关部门及其工作人员违反本条例规定，有下列情形之一的，由其上级主管部门或者有关机关责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法予以处理：
> （一）未公布投诉举报方式等信息，或者未登记、处理和回复投诉举报的；
> （二）未履行市级平台管理、运行和维护义务的；
> （三）未对健康医疗数据进行更新，实行动态管理的；
> （四）未组织建立覆盖全人口的居民电子健康档案的；
> （五）未按照规定组织实施精准健康扶贫的；
> （六）未履行实时监测或者全过程监督职责的；
> （七）其他未履行健康医疗大数据管理、服务职责的。

[第 28 条 · 拒不改正后的责任处理 · 查看 Lean 形式化](贵阳市健康医疗大数据应用发展条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不改正后的责任处理。部门及其工作人员有列举违规，经责令仍拒不改正，依法处理直接责任人员 -/
def healthDataDiscipline (listedNonperformance refusedCorrection : Bool) : Bool :=
  listedNonperformance && refusedCorrection
theorem healthDataDisciplineTrue (listedNonperformance refusedCorrection : Bool) :
    healthDataDiscipline listedNonperformance refusedCorrection = true ↔ listedNonperformance = true ∧ refusedCorrection = true := by
  simp [healthDataDiscipline]
example : healthDataDiscipline true true = true := by decide
example : healthDataDiscipline true false = false := by decide
```

</details>

> 第二十九条　违反本条例规定，法律、法规有处罚规定的,从其规定。

[第 29 条 · 处罚规则衔接 · 查看 Lean 形式化](贵阳市健康医疗大数据应用发展条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚规则衔接。违反本条例且法律法规已有处罚规定时从其规定 -/
def externalPenaltyApplies (violatedRegulation penaltyByLawOrRegulation : Bool) : Bool :=
  violatedRegulation && penaltyByLawOrRegulation
theorem externalPenaltyAppliesTrue (violatedRegulation penaltyByLawOrRegulation : Bool) :
    externalPenaltyApplies violatedRegulation penaltyByLawOrRegulation = true ↔ violatedRegulation = true ∧ penaltyByLawOrRegulation = true := by
  simp [externalPenaltyApplies]
example : externalPenaltyApplies true true = true := by decide
example : externalPenaltyApplies true false = false := by decide
```

</details>

> 第三十条　本条例所称健康医疗数据，主要包括卫生健康等有关主管部门、卫生健康机构、健康医疗服务企业依法履行职责和提供服务过程中产生的医疗服务、公共卫生、健康管理等方面的数据。
> 本条例所称卫生健康机构，是指依照《医疗机构管理条例》的规定取得《医疗机构执业许可证》的机构和从事疾病预防控制、采供血、卫生监督等活动的机构。

[第 30 条 · 卫生健康机构定义 · 查看 Lean 形式化](贵阳市健康医疗大数据应用发展条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 卫生健康机构定义。执业许可机构及从事疾控、采供血、卫生监督等活动的机构 -/
def healthInstitution (licensedMedicalInstitution diseaseControl bloodCollectionSupply healthSupervision : Bool) : Bool :=
  licensedMedicalInstitution || diseaseControl || bloodCollectionSupply || healthSupervision
theorem healthInstitutionTrue (licensedMedicalInstitution diseaseControl bloodCollectionSupply healthSupervision : Bool) :
    healthInstitution licensedMedicalInstitution diseaseControl bloodCollectionSupply healthSupervision = true ↔ licensedMedicalInstitution = true ∨ diseaseControl = true ∨ bloodCollectionSupply = true ∨ healthSupervision = true := by
  simp [healthInstitution, or_assoc]
example : healthInstitution false false false true = true := by decide
example : healthInstitution false false false false = false := by decide
```

</details>

> 第三十一条　本条例自2019年1月1日起施行。

[第 31 条 · 施行日期 · 查看 Lean 形式化](贵阳市健康医疗大数据应用发展条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。条文载明自2019年1月1日起施行 -/
def healthDataStarts (day : Nat) : Bool := decide (20190101 ≤ day)
theorem healthDataStartsBoundary (day : Nat) : healthDataStarts day = true ↔ 20190101 ≤ day := by
  simp [healthDataStarts]
example : healthDataStarts 20190101 = true := by decide
example : healthDataStarts 20181231 = false := by decide
```

</details>

### [贵阳市农村公路养护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d)

索引公布日 2025-12-09，施行日 2026-02-01。

> 第三条　本条例所称农村公路（含公路桥梁、公路隧道和公路渡口），包括县道、乡道、村道和组道及其附属设施。
> 组道是指除村道以上等级公路外，经省人民政府交通运输主管部门认定并纳入统计，连接村民组之间以及村民组与外部联络的公路。
> 村内街巷、村民组内连户路、机耕道、单位和个人自行建设并以自用为主的道路等不属于本条例所称的农村公路，县级人民政府可以根据实际需要依法制定养护管理办法。

[第 3 条 · 农村公路分类及组道认定 · 查看 Lean 形式化](贵阳市农村公路养护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村公路分类及组道认定。县道、乡道、村道和符合认定条件的组道纳入，列举的排除道路另行处理。 -/
def qualifiesAsGroupRoad (belowVillageClass recognized recorded connectsGroupsOrOutside : Bool) : Bool :=
  belowVillageClass && recognized && recorded && connectsGroupsOrOutside
def isRuralRoad (excluded countyTownshipOrVillage qualifyingGroup : Bool) : Bool :=
  !excluded && (countyTownshipOrVillage || qualifyingGroup)
theorem unrecordedGroupRoadExcluded (below recognized connects : Bool) :
    qualifiesAsGroupRoad below recognized false connects = false := by
  simp [qualifiesAsGroupRoad]
example : isRuralRoad false false (qualifiesAsGroupRoad true true true true) = true := by decide
example : isRuralRoad true true true = false := by decide
```

</details>

> 第十一条　农村公路应当按照相应的技术规范、操作规程和要求进行养护，保持路面整洁、路基和边坡稳定、桥隧安全、排水畅通及其附属设施完好，保证公路经常处于良好的技术状态。

[第 11 条 · 养护要求 · 查看 Lean 形式化](贵阳市农村公路养护管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养护要求。按规范养护，并同时维持条文列举的各项技术状态。 -/
def ruralRoadMaintenance (followsStandards cleanSurface stableBaseAndSlopes safeBridgesAndTunnels clearDrainage intactAccessories : Bool) : Bool :=
  followsStandards && cleanSurface && stableBaseAndSlopes && safeBridgesAndTunnels && clearDrainage && intactAccessories
theorem blockedDrainageFailsMaintenance (standards surface base bridges accessories : Bool) :
    ruralRoadMaintenance standards surface base bridges false accessories = false := by
  simp [ruralRoadMaintenance]
example : ruralRoadMaintenance true true true true true true = true := by decide
example : ruralRoadMaintenance true true true false true true = false := by decide
```

</details>

### [贵阳市农村生活垃圾治理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第二条　本条例适用于本市除城镇和县级人民政府根据城乡一体化管理需要确定范围以外的区域，生活垃圾的清扫保洁和分类投放、分类收集、分类运输、分类处理以及相关活动。
> 本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。

[第 2 条 · 地域、活动及生活垃圾范围 · 查看 Lean 形式化](贵阳市农村生活垃圾治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域、活动及生活垃圾范围。排除城镇及县级人民政府依城乡一体化管理需要确定的范围。纳入其余市内地区的所列生活垃圾治理及相关活动。生活垃圾包含日常生活或为日常生活提供服务产生的固体废物，以及依法视为生活垃圾的固体废物。 -/
def householdWaste (solid dailyLife dailyService legallyDeemed : Bool) : Bool :=
  solid && (dailyLife || dailyService || legallyDeemed)

def applies (inCity town countyDesignated coveredActivity household : Bool) : Bool :=
  inCity && !(town || countyDesignated) && coveredActivity && household

theorem countyDesignatedAreaExcluded :
    applies true false true true (householdWaste true true false false) = false := by decide

example : applies true false false true (householdWaste true false false true) = true := by decide
example : applies true true false true (householdWaste true false true false) = false := by decide
example : applies true false false true (householdWaste false true false false) = false := by decide
```

</details>

### [贵阳市劳动保障监察条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第十九条　劳动保障监察采取日常检查、专项检查、举报案件查处和书面审查等方式进行。

[第 19 条 · 全文 · 查看 Lean 形式化](贵阳市劳动保障监察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。劳动保障监察含日常、专项、举报查处和书面审查。 -/
def laborInspectionMethods19 (laborSecurityInspection routineCheck specialCheck complaintCase writtenReview : Bool) : Bool := laborSecurityInspection && (routineCheck || specialCheck || complaintCase || writtenReview)
theorem laborInspectionMethods19Positive : laborInspectionMethods19 true false false false true = true := rfl
example : laborInspectionMethods19 true false false false true = true := rfl
example : laborInspectionMethods19 false false false false true = false := rfl
```

</details>

### [贵阳市医疗急救条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320)

索引公布日 2020-12-10，施行日 2021-01-01。

> 第一条　为了加强和规范医疗急救活动，提高医疗急救的能力和水平，保障公众的生命安全和身体健康，根据有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强和规范医疗急救，提高能力水平，保障生命安全和身体健康 -/
def emergencyPurpose (regulateCare improveCapacity protectLifeHealth : Bool) : Bool :=
  regulateCare && improveCapacity && protectLifeHealth
theorem emergencyPurposeComplete : emergencyPurpose true true true = true := by decide
example : emergencyPurpose true true true = true := by decide
example : emergencyPurpose false true true = false := by decide
```

</details>

> 第二条　本条例适用于本市行政区域内医疗急救体系的建设和医疗急救活动的开展以及相应的管理工作。
> 本条例所称医疗急救，是指由专门的医疗机构或者具有一定急救能力的社会组织、人员对突发急、危、重症患者（以下统称患者）施行的紧急救治活动。医疗急救包括院前医疗急救、院内医疗急救和社会急救。
> 本条例所称院前医疗急救，是指由急救中心和医疗机构按照统一的指挥调度指令，于患者被送达医疗机构之前，在现场和运送途中对其施行的紧急救治活动。
> 本条例所称院内医疗急救，是指由医疗机构在其内部急诊或者其他科室对患者施行的紧急救治活动。
> 本条例所称社会急救，是指由具有一定急救能力的社会组织或者人员在医疗机构以外的现场或者在将患者送往医疗机构的途中，采用心肺复苏、止血、包扎、固定、搬运等基础操作，对患者施行的紧急救治活动。

[第 2 条 · 适用范围首款 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围首款。本市医疗急救体系建设、活动开展及相应管理适用 -/
def emergencyScope (inCity systemDevelopment emergencyActivity relatedManagement : Bool) : Bool :=
  inCity && (systemDevelopment || emergencyActivity || relatedManagement)
theorem emergencyScopeTrue (inCity systemDevelopment emergencyActivity relatedManagement : Bool) :
    emergencyScope inCity systemDevelopment emergencyActivity relatedManagement = true ↔ inCity = true ∧ (systemDevelopment = true ∨ emergencyActivity = true ∨ relatedManagement = true) := by
  simp [emergencyScope, or_assoc]
example : emergencyScope true false false true = true := by decide
example : emergencyScope false true true true = false := by decide
```

</details>

> 第三条　医疗急救应当贯彻以人民健康为中心的理念，坚持生命至上、救急就近、规范高效的原则，建立政府主导、统筹规划、统一管理、社会协同的机制。

[第 3 条 · 治理机制 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理机制。建立政府主导、统筹规划、统一管理、社会协同的机制 -/
def emergencyGovernance (governmentLeadership coordinatedPlanning unifiedManagement communityCooperation : Bool) : Bool :=
  governmentLeadership && coordinatedPlanning && unifiedManagement && communityCooperation
theorem emergencyGovernanceTrue (governmentLeadership coordinatedPlanning unifiedManagement communityCooperation : Bool) :
    emergencyGovernance governmentLeadership coordinatedPlanning unifiedManagement communityCooperation = true ↔ governmentLeadership = true ∧ coordinatedPlanning = true ∧ unifiedManagement = true ∧ communityCooperation = true := by
  simp [emergencyGovernance, and_assoc]
example : emergencyGovernance true true true true = true := by decide
example : emergencyGovernance true false true true = false := by decide
```

</details>

> 第九条　对在医疗急救工作中有突出贡献的单位和个人，按照国家和省的有关规定给予表彰和奖励。

[第 9 条 · 表彰奖励 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励。按国家和省规定表彰奖励突出贡献的单位和个人 -/
def emergencyAward (outstandingContribution compliesNationalProvincialRules : Bool) : Bool :=
  outstandingContribution && compliesNationalProvincialRules
theorem emergencyAwardTrue (outstandingContribution compliesNationalProvincialRules : Bool) :
    emergencyAward outstandingContribution compliesNationalProvincialRules = true ↔ outstandingContribution = true ∧ compliesNationalProvincialRules = true := by
  simp [emergencyAward]
example : emergencyAward true true = true := by decide
example : emergencyAward true false = false := by decide
```

</details>

> 第十一条　市卫生健康主管部门组织编制医疗急救网络规划，应当根据卫生健康事业发展规划，综合考虑区域服务人口、服务半径、地理环境、交通状况、医疗急救需求、医疗机构现状等因素，并报市人民政府批准后向社会公布。

[第 11 条 · 规划公开程序 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划公开程序。市卫生健康主管部门组织编制规划，报市政府批准后向社会公布 -/
def emergencyPlanPublication (compiledByCityHealthAuthority cityGovernmentApproved : Bool) : Bool :=
  compiledByCityHealthAuthority && cityGovernmentApproved
theorem emergencyPlanPublicationTrue (compiledByCityHealthAuthority cityGovernmentApproved : Bool) :
    emergencyPlanPublication compiledByCityHealthAuthority cityGovernmentApproved = true ↔ compiledByCityHealthAuthority = true ∧ cityGovernmentApproved = true := by
  simp [emergencyPlanPublication]
example : emergencyPlanPublication true true = true := by decide
example : emergencyPlanPublication true false = false := by decide
```

</details>

> 第十二条　医疗急救网络由下列机构组成：
> （一）市急救中心、县级急救中心；
> （二）本市行政区域内的省级公立医疗机构；
> （三）市、县级公立综合医疗机构；
> （四）符合条件的公立专科医疗机构和社区、乡（镇）、企业医疗机构。
> 鼓励符合条件的非公立医疗机构加入医疗急救网络。
> 加入医疗急救网络的医疗机构（以下简称急救网络医疗机构）的条件由市卫生健康主管部门规定，并向社会公布。

[第 12 条 · 鼓励社会机构加入 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励社会机构加入。鼓励符合条件的非公立医疗机构加入急救网络 -/
def eligibleNonpublicNetwork (nonpublicInstitution meetsPublishedConditions : Bool) : Bool :=
  nonpublicInstitution && meetsPublishedConditions
theorem eligibleNonpublicNetworkTrue (nonpublicInstitution meetsPublishedConditions : Bool) :
    eligibleNonpublicNetwork nonpublicInstitution meetsPublishedConditions = true ↔ nonpublicInstitution = true ∧ meetsPublishedConditions = true := by
  simp [eligibleNonpublicNetwork]
example : eligibleNonpublicNetwork true true = true := by decide
example : eligibleNonpublicNetwork true false = false := by decide
```

</details>

> 第十三条　市急救中心应当承担下列医疗急救任务：
> （一）设立"120"医疗急救呼叫电话，每天24小时值班；
> （二）负责全市院前医疗急救的统一指挥调度；
> （三）收集、处理和储存医疗急救信息；
> （四）划分急救网络医疗机构急救范围，制定急救预案和方案；
> （五）组织、协调急救网络医疗机构对患者实施紧急救治；
> （六）开展重大社会活动院前医疗急救保障和突发事件紧急医学救援工作；
> （七）开展对医疗急救人员的培训和医疗急救科研工作；
> （八）法律、法规和市卫生健康主管部门明确的其他职责。
> 县级急救中心按照职责负责本行政区域内医疗急救的相关工作。

[第 13 条 · 县级中心职责 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级中心职责。县级急救中心按职责负责本行政区域相关工作 -/
def countyEmergencyResponsibility (countyCenter withinCounty withinAssignedDuties : Bool) : Bool :=
  countyCenter && withinCounty && withinAssignedDuties
theorem countyEmergencyResponsibilityTrue (countyCenter withinCounty withinAssignedDuties : Bool) :
    countyEmergencyResponsibility countyCenter withinCounty withinAssignedDuties = true ↔ countyCenter = true ∧ withinCounty = true ∧ withinAssignedDuties = true := by
  simp [countyEmergencyResponsibility, and_assoc]
example : countyEmergencyResponsibility true true true = true := by decide
example : countyEmergencyResponsibility true false true = false := by decide
```

</details>

> 第十六条　从事院前医疗急救的医师、护士应当依法取得执业资格，接受市急救中心组织的医疗急救知识与技能培训，并经考核合格。
> 执业助理医师可以在执业医师现场或者远程指导下从事院前医疗急救工作。

[第 16 条 · 首款人员资格 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款人员资格。院前急救医师护士依法取得执业资格，接受指定培训并通过考核 -/
def licensedAndTrained (professionalQualification cityCenterTraining passedAssessment : Bool) : Bool :=
  professionalQualification && cityCenterTraining && passedAssessment
theorem licensedAndTrainedTrue (professionalQualification cityCenterTraining passedAssessment : Bool) :
    licensedAndTrained professionalQualification cityCenterTraining passedAssessment = true ↔ professionalQualification = true ∧ cityCenterTraining = true ∧ passedAssessment = true := by
  simp [licensedAndTrained, and_assoc]
example : licensedAndTrained true true true = true := by decide
example : licensedAndTrained true true false = false := by decide
```

</details>

> 第二十二条　急救网络医疗机构应当按照院内急诊分级救治规定，根据患者伤病情紧急和严重程度决定救治先后次序，并按照先救治、后收费的原则对患者进行规范化救治，不得拒绝、推诿或者拖延。

[第 22 条 · 收费顺序 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费顺序。急救网络医疗机构遵循先救治后收费 -/
def emergencyBillingSequence (networkInstitution treatmentBeforeBilling : Bool) : Bool :=
  networkInstitution && treatmentBeforeBilling
theorem emergencyBillingSequenceTrue (networkInstitution treatmentBeforeBilling : Bool) :
    emergencyBillingSequence networkInstitution treatmentBeforeBilling = true ↔ networkInstitution = true ∧ treatmentBeforeBilling = true := by
  simp [emergencyBillingSequence]
example : emergencyBillingSequence true true = true := by decide
example : emergencyBillingSequence true false = false := by decide
```

</details>

> 第二十三条　本市医疗保险参保人在急救网络医疗机构急诊科室或者留观区接受救治后住院治疗的，在急诊科室或者留观区符合规定的救治费用应当纳入该次住院费用和医疗保险报销范围。
> 接受医疗急救的患者应当按照规定缴纳医疗急救费用。

[第 23 条 · 医保费用归并 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L146)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医保费用归并。本市参保人在网络机构急诊或留观救治后住院，符合规定的费用纳入该次住院费用及医保 -/
def insuredEmergencyCosts (cityInsured emergencyOrObservation laterHospitalized eligibleExpense : Bool) : Bool :=
  cityInsured && emergencyOrObservation && laterHospitalized && eligibleExpense
theorem insuredEmergencyCostsTrue (cityInsured emergencyOrObservation laterHospitalized eligibleExpense : Bool) :
    insuredEmergencyCosts cityInsured emergencyOrObservation laterHospitalized eligibleExpense = true ↔ cityInsured = true ∧ emergencyOrObservation = true ∧ laterHospitalized = true ∧ eligibleExpense = true := by
  simp [insuredEmergencyCosts, and_assoc]
example : insuredEmergencyCosts true true true true = true := by decide
example : insuredEmergencyCosts true true false true = false := by decide
```

</details>

> 第二十四条　对生活无着的流浪乞讨、无法查明身份或者身份明确但无力支付医疗急救费用的患者，相关费用按照规定由流浪乞讨人员救助补助资金、疾病应急救助基金或者道路交通事故社会救助基金支付。
> 前款规定的患者经医疗急救符合出院条件的，由急救网络医疗机构告知所在地民政、卫生健康主管部门，民政、卫生健康主管部门应当自接到告知之时起24小时内与急救网络医疗机构办理出院、移交手续，或者协调、督促相关主管部门、监护人、赡养人、扶养人等办理出院手续。

[第 24 条 · 救助资金支付对象 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L160)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 救助资金支付对象。符合列举的患者类别时相关费用由适用救助资金支付 -/
def emergencyFundCandidates (homelessBeggar identityUnknown identifiedUnableToPay : Bool) : Bool :=
  homelessBeggar || identityUnknown || identifiedUnableToPay
theorem emergencyFundCandidatesTrue (homelessBeggar identityUnknown identifiedUnableToPay : Bool) :
    emergencyFundCandidates homelessBeggar identityUnknown identifiedUnableToPay = true ↔ homelessBeggar = true ∨ identityUnknown = true ∨ identifiedUnableToPay = true := by
  simp [emergencyFundCandidates, or_assoc]
example : emergencyFundCandidates false false true = true := by decide
example : emergencyFundCandidates false false false = false := by decide
```

</details>

> 第二十五条　机关、团体、企业、事业单位应当按照下列规定组织本单位人员，经红十字会、急救网络医疗机构或者其他具备急救培训能力的组织培训合格：
> （一）人数不满50人的，每2年至少组织1人参加培训；
> （二）人数在50人以上200人以下的，每年至少组织1人参加培训；
> （三）人数超过200人的，每超过100人每年至少增加1人参加培训。
> 人民警察、学校体育教师和校医、消防救援队员、保安人员、导游和公共交通车辆的驾驶员、乘务员等应当参加急救培训。

[第 25 条 · 首款第二项 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L174)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款第二项。人数50至200人的单位每年至少组织1人参加培训 -/
def annualTrainingMidrange (sizeAtLeastFifty sizeAtMostTwoHundred atLeastOneTrainee : Bool) : Bool :=
  sizeAtLeastFifty && sizeAtMostTwoHundred && atLeastOneTrainee
theorem annualTrainingMidrangeTrue (sizeAtLeastFifty sizeAtMostTwoHundred atLeastOneTrainee : Bool) :
    annualTrainingMidrange sizeAtLeastFifty sizeAtMostTwoHundred atLeastOneTrainee = true ↔ sizeAtLeastFifty = true ∧ sizeAtMostTwoHundred = true ∧ atLeastOneTrainee = true := by
  simp [annualTrainingMidrange, and_assoc]
example : annualTrainingMidrange true true true = true := by decide
example : annualTrainingMidrange true true false = false := by decide
```

</details>

> 第二十七条　倡导公众发现他人有医疗急救需要时，立即拨打"120"急救电话。
> 在医疗急救人员到达前，鼓励现场具备医疗急救知识与技能的人员实施紧急救助，并可以拨打"120"急救电话要求提供指导。
> 公共交通车辆营运途中，车内有需要医疗急救的患者时，驾驶员和乘务员应当优先运送该患者。

[第 27 条 · 优先运送 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L191)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优先运送。公交车辆运营途中，车内急救患者由驾驶员和乘务员优先运送 -/
def priorityTransport (publicTransportInService patientOnBoardNeedsEmergency : Bool) : Bool :=
  publicTransportInService && patientOnBoardNeedsEmergency
theorem priorityTransportTrue (publicTransportInService patientOnBoardNeedsEmergency : Bool) :
    priorityTransport publicTransportInService patientOnBoardNeedsEmergency = true ↔ publicTransportInService = true ∧ patientOnBoardNeedsEmergency = true := by
  simp [priorityTransport]
example : priorityTransport true true = true := by decide
example : priorityTransport true false = false := by decide
```

</details>

> 第三十条　县级以上人民政府应当将由财政资金投入的下列事项所需经费列入本级财政预算：
> （一）急救中心及其指挥调度系统的建设和运行；
> （二）公立急救网络医疗机构的建设和运营；
> （三）院前急救车辆及车载设备、器械的配置、维护和更新；
> （四）常规急救药品和创伤急救、传染病防控、化学中毒、核辐射等的相关急救物资的储备；
> （五）医疗急救知识与技能的宣传教育、培训、考核和评估；
> （六）重大社会活动医疗急救保障和突发事件紧急医学救援；
> （七）其他医疗急救事项。
> 县级以上人民政府对承担院前医疗急救任务的急救网络医疗机构，应当根据其每年完成急救任务的工作量给予补助。
> 县级以上人民政府可以根据医疗急救体系建设需要向社会购买医疗急救服务。

[第 30 条 · 财政预算归列 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L206)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政预算归列。县级以上政府将由财政投入的所列事项经费列入本级预算 -/
def emergencyBudget (countyLevelOrAbove fundedByPublicFunds listedBudgetItem : Bool) : Bool :=
  countyLevelOrAbove && fundedByPublicFunds && listedBudgetItem
theorem emergencyBudgetTrue (countyLevelOrAbove fundedByPublicFunds listedBudgetItem : Bool) :
    emergencyBudget countyLevelOrAbove fundedByPublicFunds listedBudgetItem = true ↔ countyLevelOrAbove = true ∧ fundedByPublicFunds = true ∧ listedBudgetItem = true := by
  simp [emergencyBudget, and_assoc]
example : emergencyBudget true true true = true := by decide
example : emergencyBudget true false true = false := by decide
```

</details>

> 第三十七条　执行院前医疗急救任务的急救车辆享有下列权利：
> （一）依法使用警报器和标志灯具；
> （二）在确保安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制；
> （三）在禁停区域或者路段临时停放；
> （四）免交停车场停车费，优先通过收费公路、桥梁。
> 公安交通主管部门应当采用信息化和现场指挥等措施，优先保障执行医疗急救任务的车辆和人员迅速通行。
> 其他车辆和行人遇到执行医疗急救任务的车辆和人员时应当主动让行，因让行导致违反交通规则的行为，经公安交通主管部门查证属实的，免予处罚；不按规定让行的，由公安交通主管部门依法处理。

[第 37 条 · 让行免罚 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L228)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 让行免罚。因让行造成交通违规且经主管部门查证，免予处罚 -/
def yieldingPenaltyException (ruleBreachDueToYielding verifiedByTrafficAuthority : Bool) : Bool :=
  ruleBreachDueToYielding && verifiedByTrafficAuthority
theorem yieldingPenaltyExceptionTrue (ruleBreachDueToYielding verifiedByTrafficAuthority : Bool) :
    yieldingPenaltyException ruleBreachDueToYielding verifiedByTrafficAuthority = true ↔ ruleBreachDueToYielding = true ∧ verifiedByTrafficAuthority = true := by
  simp [yieldingPenaltyException]
example : yieldingPenaltyException true true = true := by decide
example : yieldingPenaltyException true false = false := by decide
```

</details>

> 第四十二条　各级人民政府及其有关主管部门、急救中心、公立网络医疗机构的工作人员在医疗急救中不履行本条例规定职责，或者有其他玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 42 条 · 处分条件 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L247)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处分条件。列举人员失职等行为尚不构成犯罪时，直接责任人员由有关机关依法处分 -/
def emergencyDiscipline (coveredStaff misconduct belowCriminalThreshold directResponsibility : Bool) : Bool :=
  coveredStaff && misconduct && belowCriminalThreshold && directResponsibility
theorem emergencyDisciplineTrue (coveredStaff misconduct belowCriminalThreshold directResponsibility : Bool) :
    emergencyDiscipline coveredStaff misconduct belowCriminalThreshold directResponsibility = true ↔ coveredStaff = true ∧ misconduct = true ∧ belowCriminalThreshold = true ∧ directResponsibility = true := by
  simp [emergencyDiscipline, and_assoc]
example : emergencyDiscipline true true true true = true := by decide
example : emergencyDiscipline true true false true = false := by decide
```

</details>

> 第四十三条　本条例自2021年1月1日起施行。2002年8月22日贵阳市第十届人民代表大会常务委员会第四十次会议通过，2002年9月29日贵州省第九届人民代表大会常务委员会第三十一次会议批准的《贵阳市社会急救医疗管理办法》同时废止。

[第 43 条 · 施行日期 · 查看 Lean 形式化](贵阳市医疗急救条例.lean#L260)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。本条例自2021年1月1日起施行，旧办法同日废止 -/
def emergencyStarts (day : Nat) : Bool := decide (20210101 ≤ day)
theorem emergencyStartsBoundary (day : Nat) : emergencyStarts day = true ↔ 20210101 ≤ day := by
  simp [emergencyStarts]
example : emergencyStarts 20210101 = true := by decide
example : emergencyStarts 20201231 = false := by decide
```

</details>

### [贵阳市地下空间开发利用条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4)

索引公布日 2021-10-15，施行日 2022-01-01。

> 第十七条　地下建设项目的设计文件，除符合有关法律、法规规定和相关技术标准规范外，还应当满足地下空间对生态环境、安全保障、防灾减灾、设施运行维护等方面的要求，使用功能和出入口设计应当与地表建设相协调。

[第 17 条 · 全文 · 查看 Lean 形式化](贵阳市地下空间开发利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。地下项目设计应满足法定标准、生态安全防灾及运维要求，功能出入口与地上协调。 -/
def undergroundDesignCompliance17 (undergroundProject lawsAndStandards ecologicalNeeds safetyAndDisasterNeeds operationMaintenance surfaceCoordination : Bool) : Bool := undergroundProject && lawsAndStandards && ecologicalNeeds && safetyAndDisasterNeeds && operationMaintenance && surfaceCoordination
theorem undergroundDesignCompliance17Positive : undergroundDesignCompliance17 true true true true true true = true := rfl
example : undergroundDesignCompliance17 true true true true true true = true := rfl
example : undergroundDesignCompliance17 true true true true true false = false := rfl
```

</details>

### [贵阳市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279)

索引公布日 2025-04-01，施行日 2025-04-01。

> 第四十六条　交付表决未获通过的法规案，如果提案人认为应当制定法规，可以按照规定程序重新提出，由主席团或者主任会议决定是否列入会议议程。

[第 46 条 · 全文 · 查看 Lean 形式化](贵阳市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。未通过法规案可依法重提，是否列议程由主席团或主任会议决定。 -/
def failedBillResubmission46 (voteFailed sponsorDeemsNecessary procedureFollowed presidiumDecision chairsMeetingDecision : Bool) : Bool := voteFailed && sponsorDeemsNecessary && procedureFollowed && (presidiumDecision || chairsMeetingDecision)
theorem failedBillResubmission46Positive : failedBillResubmission46 true true true false true = true := rfl
example : failedBillResubmission46 true true true false true = true := rfl
example : failedBillResubmission46 true true true false false = false := rfl
```

</details>

### [贵阳市城市市容和环境卫生管理办法](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第一条　根据国务院《城市市容和环境卫生管理条例》以及有关法律、法规的规定，结合本市实际，制定本办法。

[第 1 条 · 制定依据 · 查看 Lean 形式化](贵阳市城市市容和环境卫生管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。以国务院条例及有关法律法规为依据，并结合本市实际 -/
def formulationBasis (stateRegulation otherLegalBasis localConditions : Bool) : Bool :=
  stateRegulation && otherLegalBasis && localConditions
theorem formulationBasisTrue (stateRegulation otherLegalBasis localConditions : Bool) :
    formulationBasis stateRegulation otherLegalBasis localConditions = true ↔ stateRegulation = true ∧ otherLegalBasis = true ∧ localConditions = true := by
  simp [formulationBasis, and_assoc]
example : formulationBasis true true true = true := by decide
example : formulationBasis true true false = false := by decide
```

</details>

> 第二条　南明、云岩、观山湖等中心城区，其他县级人民政府所在地的城镇，以及县级以上人民政府确定的区域内，适用本办法。

[第 2 条 · 适用区域 · 查看 Lean 形式化](贵阳市城市市容和环境卫生管理办法.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用区域。适用中心城区、其他县级政府所在地城镇及县级以上政府确定区域 -/
def withinScope (centralDistrict countySeatTown designatedArea : Bool) : Bool :=
  centralDistrict || countySeatTown || designatedArea
theorem withinScopeTrue (centralDistrict countySeatTown designatedArea : Bool) :
    withinScope centralDistrict countySeatTown designatedArea = true ↔ centralDistrict = true ∨ countySeatTown = true ∨ designatedArea = true := by
  simp [withinScope, or_assoc]
example : withinScope false false true = true := by decide
example : withinScope false false false = false := by decide
```

</details>

> 第十九条　禁止在设有禁止吸烟标志的公共场所吸烟。

[第 19 条 · 禁止吸烟 · 查看 Lean 形式化](贵阳市城市市容和环境卫生管理办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止吸烟。公共场所设禁烟标志时禁止吸烟 -/
def smokingProhibited (publicPlace noSmokingSign : Bool) : Bool :=
  publicPlace && noSmokingSign
theorem smokingProhibitedTrue (publicPlace noSmokingSign : Bool) :
    smokingProhibited publicPlace noSmokingSign = true ↔ publicPlace = true ∧ noSmokingSign = true := by
  simp [smokingProhibited]
example : smokingProhibited true true = true := by decide
example : smokingProhibited true false = false := by decide
```

</details>

> 第二十条　逐步实行生活垃圾分类投放、分类收集、分类运输、分类处置以及综合利用。

[第 20 条 · 逐步推进的目标 · 查看 Lean 形式化](贵阳市城市市容和环境卫生管理办法.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逐步推进的目标。生活垃圾分类投放、收集、运输、处置与综合利用 -/
def classifiedWasteGoal (placement collection transport disposal reuse : Bool) : Bool :=
  placement && collection && transport && disposal && reuse
theorem classifiedWasteGoalTrue (placement collection transport disposal reuse : Bool) :
    classifiedWasteGoal placement collection transport disposal reuse = true ↔ placement = true ∧ collection = true ∧ transport = true ∧ disposal = true ∧ reuse = true := by
  simp [classifiedWasteGoal, and_assoc]
example : classifiedWasteGoal true true true true true = true := by decide
example : classifiedWasteGoal true true true false true = false := by decide
```

</details>

> 第三十三条　本办法所称的建筑垃圾是指：
> （一）建设、施工单位新建、改建、扩建以及拆除建筑物、构筑物、管网等产生的弃土、弃料以及其他废弃物；
> （二）居民装修房屋等施工产生的弃土、弃料以及其他废弃物。

[第 33 条 · 建筑垃圾定义 · 查看 Lean 形式化](贵阳市城市市容和环境卫生管理办法.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾定义。建设施工项目废物及居民房屋装修等施工废物均属建筑垃圾 -/
def constructionWaste (constructionProjectWaste residentRenovationWaste : Bool) : Bool :=
  constructionProjectWaste || residentRenovationWaste
theorem constructionWasteTrue (constructionProjectWaste residentRenovationWaste : Bool) :
    constructionWaste constructionProjectWaste residentRenovationWaste = true ↔ constructionProjectWaste = true ∨ residentRenovationWaste = true := by
  simp [constructionWaste]
example : constructionWaste false true = true := by decide
example : constructionWaste false false = false := by decide
```

</details>

### [贵阳市城市节约用水管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第五条　县级人民政府城市节水主管部门按照职责负责本辖区城市计划用水、节约用水管理工作，业务上受市城市节水主管部门的指导，并根据本条例实施监督和行政处罚。

[第 5 条 · 县级城市节水主管部门的职责范围 · 查看 Lean 形式化](贵阳市城市节约用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级城市节水主管部门的职责范围。县级城市节水主管部门在本辖区承担城市计划用水和节约用水管理工作 -/
inductive UrbanWaterMatter where
  | plannedUse
  | conservation
  | other

def countyManages (withinCounty : Bool) (matter : UrbanWaterMatter) : Bool :=
  withinCounty && (match matter with
    | .plannedUse | .conservation => true
    | .other => false)

theorem county_manages_both_water_matters :
    countyManages true .plannedUse = true ∧ countyManages true .conservation = true :=
  ⟨rfl, rfl⟩

example : countyManages true .other = false := rfl
example : countyManages false .conservation = false := rfl
```

</details>

### [贵阳市城镇养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01)

索引公布日 2024-06-11，施行日 2025-01-01。

> 第六条　鼓励与养犬相关的行业协会、动物诊疗机构、动物保护组织、志愿者等参与养犬管理活动，协助有关部门、乡镇人民政府或者街道办事处做好养犬管理工作。

[第 6 条 · 社会主体的养犬管理协助 · 查看 Lean 形式化](贵阳市城镇养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会主体的养犬管理协助。列举主体受鼓励参与并协助相关部门、乡镇政府或街道办事处 -/
inductive ManagementSupporter where
  | tradeAssociation | veterinaryInstitution | animalProtectionOrganization | volunteer | similarParticipant
inductive SupportRecipient where
  | relevantDepartment | townshipGovernment | subdistrictOffice | unrelatedBody
def dogManagementSupportEncouraged
    (_supporter : ManagementSupporter) (recipient : SupportRecipient)
    (concernsDogManagement : Bool) : Bool :=
  match recipient with
  | .relevantDepartment | .townshipGovernment | .subdistrictOffice => concernsDogManagement
  | .unrelatedBody => false
theorem volunteersMayAssistSubdistrict :
    dogManagementSupportEncouraged .volunteer .subdistrictOffice true = true := rfl
example : dogManagementSupportEncouraged .tradeAssociation .relevantDepartment true = true := rfl
example : dogManagementSupportEncouraged .volunteer .subdistrictOffice false = false := rfl
```

</details>

> 第十七条　本市实行犬只狂犬病强制免疫、养犬登记管理制度。

[第 17 条 · 强制免疫和登记管理制度 · 查看 Lean 形式化](贵阳市城镇养犬管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 强制免疫和登记管理制度。将狂犬病强制免疫与养犬登记作为两项并行的制度要求 -/
def satisfiesMunicipalDogManagement (rabiesImmunization dogRegistration : Bool) : Bool :=
  rabiesImmunization && dogRegistration
theorem registrationAloneInsufficient :
    satisfiesMunicipalDogManagement false true = false := rfl
example : satisfiesMunicipalDogManagement true true = true := rfl
example : satisfiesMunicipalDogManagement true false = false := rfl
```

</details>

### [贵阳市大数据安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第三条　实施大数据安全管理，应当坚持正确的网络安全观，遵循统一领导、政府管理、行业自律、社会监督、风险防控、权责统一、包容审慎、支持创新的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](贵阳市大数据安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。以各项原则同时得到遵循为模型。 -/
def bigDataGovernancePrinciples (correctSecurityView unifiedLeadership governmentManagement industrySelfDiscipline publicOversight riskControl alignedResponsibility inclusivePrudence supportsInnovation : Bool) : Bool :=
  correctSecurityView && unifiedLeadership && governmentManagement && industrySelfDiscipline && publicOversight && riskControl && alignedResponsibility && inclusivePrudence && supportsInnovation
theorem missingResponsibilityAlignmentFails (view leadership government industry publicOversight risk prudence innovation : Bool) :
    bigDataGovernancePrinciples view leadership government industry publicOversight risk false prudence innovation = false := by
  simp [bigDataGovernancePrinciples]
example : bigDataGovernancePrinciples true true true true true true true true true = true := by decide
example : bigDataGovernancePrinciples true true true true false true true true true = false := by decide
```

</details>

> 第七条　县级以上人民政府以及网信、公安、大数据等主管部门和安全责任单位、大众传播媒介按照各自职责，做好大数据安全宣传教育工作。

[第 7 条 · 宣传教育职责 · 查看 Lean 形式化](贵阳市大数据安全管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育职责。县级以上政府、有关主管部门、安全责任单位和大众传播媒介按各自职责做好宣传教育。 -/
inductive EducationActor where
  | government | competentDepartment | responsibleEntity | massMedia | other
def owesPublicEducation (actor : EducationActor) (withinRemit : Bool) : Bool :=
  match actor with
  | .other => false
  | _ => withinRemit
theorem mediaEducatesWithinRemit : owesPublicEducation .massMedia true = true := by decide
example : owesPublicEducation .competentDepartment true = true := by decide
example : owesPublicEducation .government false = false := by decide
```

</details>

> 第十九条　市人民政府建立大数据安全靶场和产品检验场地，对大数据安全新技术、新应用、新产品进行测试、检验，定期开展攻防演练，促进大数据安全城市建设。

[第 19 条 · 市级行政责任归属 · 查看 Lean 形式化](贵阳市大数据安全管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级行政责任归属。仅记录本条列举工作的责任机关。 -/
inductive Article19Actor where
  | cityGovernment | countyGovernment | other
def article19ResponsibleAuthority : Article19Actor → Bool
  | .cityGovernment => true
  | _ => false
theorem countyGovernmentNotNamed : article19ResponsibleAuthority .countyGovernment = false := by decide
example : article19ResponsibleAuthority .cityGovernment = true := by decide
example : article19ResponsibleAuthority .other = false := by decide
```

</details>

> 第三十五条　违反本条例规定的其他行为，依据《中华人民共和国网络安全法》等法律、法规的相关规定处理。

[第 35 条 · 其他违法行为的处理依据 · 查看 Lean 形式化](贵阳市大数据安全管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他违法行为的处理依据。其他违反条例的行为转由有关法律、法规规定处理。 -/
def referOtherViolationToApplicableLaw (violatesRegulation otherViolation : Bool) : Bool :=
  violatesRegulation && otherViolation
theorem nonViolationDoesNotTriggerReferral (other : Bool) :
    referOtherViolationToApplicableLaw false other = false := by rfl
example : referOtherViolationToApplicableLaw true true = true := by decide
example : referOtherViolationToApplicableLaw true false = false := by decide
```

</details>

### [贵阳市实施《中华人民共和国国家通用语言文字法》办法](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第一条　根据《中华人民共和国国家通用语言文字法》，结合本市实际，制定本办法。

[第 1 条 · 制定依据 · 查看 Lean 形式化](贵阳市实施《中华人民共和国国家通用语言文字法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。以国家通用语言文字法为依据，并结合本市实际。 -/
def draftingBasis (nationalLaw localConditions : Bool) : Bool :=
  nationalLaw && localConditions

theorem nationalBasisAloneInsufficient :
    draftingBasis true false = false := by decide

example : draftingBasis true true = true := by decide
example : draftingBasis false true = false := by decide
```

</details>

> 第九条　除确需使用方言、少数民族语言和外语的场合外，公共服务行业的从业人员在工作中应当使用普通话。

[第 9 条 · 公共服务从业人员工作用语 · 查看 Lean 形式化](贵阳市实施《中华人民共和国国家通用语言文字法》办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共服务从业人员工作用语。公共服务行业从业人员工作中使用普通话，确需使用方言、少数民族语言或外语的场合例外。 -/
def mandarinRequired (publicService atWork dialect minority foreign : Bool) : Bool :=
  publicService && atWork && !(dialect || minority || foreign)

theorem necessaryMinorityLanguageExcepted :
    mandarinRequired true true false true false = false := by decide

example : mandarinRequired true true false false false = true := by decide
example : mandarinRequired true false false false false = false := by decide
```

</details>

### [贵阳市市政设施管理办法](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第四条　本市市政设施实行管养并重，协调发展，有偿使用，统一管理与分级负责相结合的原则。

[第 4 条 · 市政设施管理的责任配置原则 · 查看 Lean 形式化](贵阳市市政设施管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政设施管理的责任配置原则。市政设施管理结合统一管理与分级负责 -/
def satisfiesResponsibilityPrinciple (unifiedManagement tieredResponsibility : Bool) : Bool :=
  unifiedManagement && tieredResponsibility

theorem governance_requires_tiered_responsibility (unified : Bool) :
    satisfiesResponsibilityPrinciple unified false = false := by
  simp [satisfiesResponsibilityPrinciple]

example : satisfiesResponsibilityPrinciple true true = true := rfl
example : satisfiesResponsibilityPrinciple false true = false := rfl
```

</details>

> 第二十一条　纳入城市新建和维修计划的市政工程的占、掘道，按照本办法规定办理手续，在批准占、掘期内免交占、掘费，超过期限按照规定缴费。市政设施管理部门维修道路，需要占、掘道路，除日常维修养护道路作业外，应当与公安交通管理部门协商，共同采取维护交通的措施后，再行施工。

[第 21 条 · 计划内市政工程占掘道的缴费 · 查看 Lean 形式化](贵阳市市政设施管理办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划内市政工程占掘道的缴费。纳入新建或者维修计划的市政工程，在获准占掘期限内免交占掘费，逾期依规定缴费 -/
inductive RoadOccupationFee where
  | exempt
  | payableUnderRules
  deriving DecidableEq

def plannedWorkFeeRule (inMunicipalPlan approvedPeriodExpired : Bool) : Option RoadOccupationFee :=
  if inMunicipalPlan then
    some (if approvedPeriodExpired then .payableUnderRules else .exempt)
  else
    none

theorem planned_work_overrun_requires_payment :
    plannedWorkFeeRule true true = some .payableUnderRules := rfl

example : plannedWorkFeeRule true false = some .exempt := rfl
example : plannedWorkFeeRule false true = none := rfl
```

</details>

> 第三十条　有毒、有害、含有易燃易爆物质的污水，应当经过净化处理，达到排放标准，方可排入城市下水道。

[第 30 条 · 行政排放条件 · 查看 Lean 形式化](贵阳市市政设施管理办法.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政排放条件。相关污水净化达排放标准后才可入城市下水道。 -/
def sewageDischargeGate30 (toxic harmful containsFlammableExplosive treated meetsDischargeStandard : Bool) : Bool := (toxic || harmful || containsFlammableExplosive) && treated && meetsDischargeStandard
theorem sewageDischargeGate30Positive : sewageDischargeGate30 false false true true true = true := rfl
example : sewageDischargeGate30 false false true true true = true := rfl
example : sewageDischargeGate30 false false true true false = false := rfl
```

</details>

### [贵阳市建设工程安全生产管理规定](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第九条　建设工程安全生产监督管理机构应当对施工现场使用的机械设备、安全防护用具以及其他安全生产条件进行监督检查，发现不符合安全生产要求的，应当责令施工单位限期整改。

[第 9 条 · 施工现场监督及整改 · 查看 Lean 形式化](贵阳市建设工程安全生产管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工现场监督及整改。监督管理机构须检查设备、防护用具及其他条件，发现不符合要求须责令施工单位限期整改。 -/
def siteSafetyOversight (examinesMachinery examinesProtectiveGear examinesOtherConditions noncomplianceFound
    ordersCorrectionByDeadline : Bool) : Bool :=
  examinesMachinery && examinesProtectiveGear && examinesOtherConditions &&
    (!noncomplianceFound || ordersCorrectionByDeadline)
theorem constructionSafetyCorrectionRequired (examinesMachinery examinesProtectiveGear
    examinesOtherConditions ordersCorrectionByDeadline : Bool) :
    siteSafetyOversight examinesMachinery examinesProtectiveGear examinesOtherConditions true
      ordersCorrectionByDeadline = true ↔
    examinesMachinery = true ∧ examinesProtectiveGear = true ∧ examinesOtherConditions = true ∧
    ordersCorrectionByDeadline = true := by
  simp [siteSafetyOversight, Bool.and_eq_true, and_assoc]
example : siteSafetyOversight true true true true true = true := by decide
example : siteSafetyOversight true true true true false = false := by decide
```

</details>

> 第十六条　建设工程施工现场使用的安全网、安全帽、安全带等安全防护用品质量应当符合国家标准或者行业标准，经施工、监理单位查验合格后，方可使用。

[第 16 条 · 防护用品准用条件 · 查看 Lean 形式化](贵阳市建设工程安全生产管理规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防护用品准用条件。防护用品须符合国家或行业标准，并经施工与监理单位查验合格方可使用。 -/
def protectiveEquipmentAdmitted (nationalStandard industryStandard constructionApproved
    supervisorApproved : Bool) : Bool :=
  (nationalStandard || industryStandard) && constructionApproved && supervisorApproved
theorem protectiveEquipmentAdmissionIff (nationalStandard industryStandard constructionApproved supervisorApproved : Bool) :
    protectiveEquipmentAdmitted nationalStandard industryStandard constructionApproved supervisorApproved = true ↔
    (nationalStandard = true ∨ industryStandard = true) ∧ constructionApproved = true ∧ supervisorApproved = true := by
  simp [protectiveEquipmentAdmitted, Bool.and_eq_true, Bool.or_eq_true, and_assoc]
example : protectiveEquipmentAdmitted false true true true = true := by decide
example : protectiveEquipmentAdmitted true false true false = false := by decide
```

</details>

### [贵阳市建设工程抗震管理办法](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第六条　建设工程抗震管理所需工作经费列入本级财政预算，抗震设防工程投资所需经费纳入工程总概算。

[第 6 条 · 抗震管理与抗震设防工程经费归集 · 查看 Lean 形式化](贵阳市建设工程抗震管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抗震管理与抗震设防工程经费归集。管理工作经费列入同级财政预算，设防工程投资经费纳入工程总概算 -/
inductive SeismicExpense where
  | administrativeWork | engineeringInvestment
inductive BudgetDestination where
  | sameLevelFiscalBudget | overallProjectEstimate
deriving DecidableEq
def seismicExpenseDestination : SeismicExpense → BudgetDestination
  | .administrativeWork => .sameLevelFiscalBudget
  | .engineeringInvestment => .overallProjectEstimate
theorem seismicBudgetDependsOnExpenseKind :
    seismicExpenseDestination .administrativeWork = .sameLevelFiscalBudget ∧
    seismicExpenseDestination .engineeringInvestment = .overallProjectEstimate := ⟨rfl, rfl⟩
example : seismicExpenseDestination .engineeringInvestment = .overallProjectEstimate := rfl
example : seismicExpenseDestination .administrativeWork ≠ .overallProjectEstimate := by decide
```

</details>

### [贵阳市捐献遗体和角膜办法](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第十条　有下列情况之一，接受单位可以不接受遗体或者角膜：
> （一）捐献人死于甲、乙类传染病的；
> （二）遗体毁损不能利用的；
> （三）捐献角膜失去移植条件的；
> （四）其他特殊情况的。

[第 10 条 · 接收单位可拒收的情形 · 查看 Lean 形式化](贵阳市捐献遗体和角膜办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接收单位可拒收的情形。死亡原因类别、遗体毁损、角膜丧失移植条件或其他特殊情况符合之一时单位可拒收。 -/
def receivingUnitMayDecline (deathDueToClassAOrBInfectiousDisease bodyDamagedBeyondUse
    donatedCorneaNoLongerSuitable otherExceptionalCase : Bool) : Bool :=
  deathDueToClassAOrBInfectiousDisease || bodyDamagedBeyondUse ||
    donatedCorneaNoLongerSuitable || otherExceptionalCase
theorem receivingUnitMayDeclineIff (deathDueToClassAOrBInfectiousDisease bodyDamagedBeyondUse
    donatedCorneaNoLongerSuitable otherExceptionalCase : Bool) :
    receivingUnitMayDecline deathDueToClassAOrBInfectiousDisease bodyDamagedBeyondUse
      donatedCorneaNoLongerSuitable otherExceptionalCase = true ↔
    deathDueToClassAOrBInfectiousDisease = true ∨ bodyDamagedBeyondUse = true ∨
    donatedCorneaNoLongerSuitable = true ∨ otherExceptionalCase = true := by
  simp [receivingUnitMayDecline, Bool.or_eq_true, or_assoc]
example : receivingUnitMayDecline false true false false = true := by decide
example : receivingUnitMayDecline false false false false = false := by decide
```

</details>

### [贵阳市推进全民健身规定](https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777)

索引公布日 2022-04-02，施行日 2022-05-01。

> 第十二条　机关、人民团体、学校以外的事业单位利用财政资金建设的体育设施，逐步向社会开放。

[第 12 条 · 全文 · 查看 Lean 形式化](贵阳市推进全民健身规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。用财政资金建设的机关团体学校以外事业单位体育设施逐步开放。 -/
def publicSportsFacilityAccess12 (publicInstitution governmentAgency massOrganization school fiscalFunding sportsFacility : Bool) : Bool := publicInstitution && !governmentAgency && !massOrganization && !school && fiscalFunding && sportsFacility
theorem publicSportsFacilityAccess12Positive : publicSportsFacilityAccess12 true false false false true true = true := rfl
example : publicSportsFacilityAccess12 true false false false true true = true := rfl
example : publicSportsFacilityAccess12 true false false false false true = false := rfl
```

</details>

### [贵阳市政府数据共享开放条例](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第一条　为了全面实施大数据战略行动，加快建设国家大数据（贵州）综合试验区，推动政府数据共享开放和开发应用，促进数字经济健康发展，提高政府治理能力和服务水平，激发市场活力和社会创造力，根据《中华人民共和国网络安全法》《贵州省大数据发展应用促进条例》和有关法律法规的规定，结合本市实际，制定本条例。

[第 1 条 · 制定依据和目的 · 查看 Lean 形式化](贵阳市政府数据共享开放条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据和目的。区分列明的上位依据、其他有关法律法规和结合本市实际，并记录政府数据共享开放和开发应用这一目的。 -/
def draftingRecord (national provincial relevant localConditions dataPurpose : Bool) : Bool :=
  national && provincial && relevant && localConditions && dataPurpose

theorem dataPurposeRequiredForRecord :
    draftingRecord true true true true false = false := by decide

example : draftingRecord true true true true true = true := by decide
example : draftingRecord true false true true true = false := by decide
```

</details>

> 第三十一条　违反本条例规定，在政府数据共享、开放过程中泄露国家秘密、商业秘密和个人隐私的，依照有关法律法规处罚。

[第 31 条 · 违法泄露的处罚依据 · 查看 Lean 形式化](贵阳市政府数据共享开放条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法泄露的处罚依据。违反本条例并在政府数据共享或开放过程中泄露所列受保护信息时，处罚适用有关法律法规。 -/
def referToRelevantPenaltyLaw (violation sharing opening protectedDisclosure : Bool) : Bool :=
  violation && (sharing || opening) && protectedDisclosure

theorem violationRequiredForReferral :
    referToRelevantPenaltyLaw false true false true = false := by decide

example : referToRelevantPenaltyLaw true false true true = true := by decide
example : referToRelevantPenaltyLaw true false false true = false := by decide
```

</details>

### [贵阳市消防条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第三条　消防工作贯彻预防为主、防消结合的方针，坚持政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，实行消防安全责任制，建立健全社会化的消防工作网络。

[第 3 条 · 方针、原则与组织要求 · 查看 Lean 形式化](贵阳市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 方针、原则与组织要求。分别记录消防工作方针、责任原则和组织要求。 -/
def fireGovernance (preventionFirst combinedPreventionAndResponse unifiedGovernment lawfulDepartmentOversight organizationResponsibility publicParticipation responsibilitySystem socialNetwork : Bool) : Bool :=
  preventionFirst && combinedPreventionAndResponse && unifiedGovernment && lawfulDepartmentOversight && organizationResponsibility && publicParticipation && responsibilitySystem && socialNetwork
theorem missingPublicParticipationFails (prevention combined government departments organizations system network : Bool) :
    fireGovernance prevention combined government departments organizations false system network = false := by
  simp [fireGovernance]
example : fireGovernance true true true true true true true true = true := by decide
example : fireGovernance true true true true true true false true = false := by decide
```

</details>

> 第十二条　物业服务企业应当将消防安全防范纳入物业管理范围，履行下列责任：
> （一）建立健全消防安全制度，明确消防安全管理人；
> （二）定期开展消防安全巡查, 消除火灾隐患；
> （三）制定灭火和应急疏散预案；
> （四）劝阻和制止占用、堵塞、封闭疏散通道、安全出口、消防车通道、消火栓等违法行为，劝阻和制止无效的，及时报告消防救援机构、派出所；
> （五）管理维护共用消防设施，并且保持其完好有效。

[第 12 条 · 物业消防管理职责 · 查看 Lean 形式化](贵阳市消防条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业消防管理职责。物业服务企业将消防安全防范纳入管理，履行制度、巡查、预案、必要报告及维护责任。 -/
def reportObstruction (violation interventionFailed : Bool) : Bool :=
  violation && interventionFailed
def propertyFireDuties (included rules manager inspections hazardsRemoved plans intervened reportRequired reported maintained effective : Bool) : Bool :=
  included && rules && manager && inspections && hazardsRemoved && plans && intervened &&
    (!reportRequired || reported) && maintained && effective
theorem ineffectiveInterventionTriggersReport : reportObstruction true true = true := by decide
example : propertyFireDuties true true true true true true true false false true true = true := by decide
example : propertyFireDuties true true true true true true true true false true true = false := by decide
```

</details>

> 第二十一条　物业服务企业承接物业服务项目时，应当查验服务管理区域内共用消防设施的技术资料和完好状况，做好查验、交接记录，并且将查验情况告知业主委员会；未成立业主委员会的，告知全体业主。
> 业主委员会应当将共用消防设施状况和消防安全防范列入物业管理实施情况内容，定期向业主大会报告。因存在火灾隐患，对共用消防设施进行维修、更新和改造，需要使用专项维修资金的，按照有关规定办理。

[第 21 条 · 承接查验、通知与记录 · 查看 Lean 形式化](贵阳市消防条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承接查验、通知与记录。承接项目时查验资料和状况、记录并告知相应主体，业委会负有定期报告职责，符合条件的维修资金按规定办理。 -/
inductive InspectionRecipient where
  | ownersCommittee | allOwners
  deriving DecidableEq
def inspectionRecipient (committeeExists : Bool) : InspectionRecipient :=
  if committeeExists then .ownersCommittee else .allOwners
def inspectionCompleted (inspectedDocuments inspectedCondition recordedInspection recordedHandover notified : Bool) : Bool :=
  inspectedDocuments && inspectedCondition && recordedInspection && recordedHandover && notified
def committeeReportingDuty (includedInManagementReport reportsPeriodically : Bool) : Bool :=
  includedInManagementReport && reportsPeriodically
def followsSpecialFundRules (fireHazard sharedFacilityWorks specialFundsNeeded : Bool) : Bool :=
  fireHazard && sharedFacilityWorks && specialFundsNeeded
theorem notifyOwnersWithoutCommittee : inspectionRecipient false = .allOwners := by rfl
example : inspectionRecipient true = .ownersCommittee := by decide
example : inspectionCompleted true true true false true = false := by decide
example : followsSpecialFundRules true true false = false := by decide
```

</details>

> 第二十二条　建设临时建筑物或者改变建筑物使用性质，用作人员密集场所的，应当依法报经自然资源和规划主管部门审批后，按照消防技术标准和管理规定对该建筑物的消防设施进行配套或者改造完善。
> 使用村民自建住宅开办餐馆、住宿、公共娱乐场所或者民间博物馆、陈列室的，应当遵守省的有关规定，并且由县级人民政府住房城乡建设等有关主管部门、乡（镇）人民政府督促设计、建造配套消防设施。

[第 22 条 · 场所审批及相关督促职责 · 查看 Lean 形式化](贵阳市消防条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场所审批及相关督促职责。临时建筑或使用性质改变后用作人员密集场所须审批并完善配套，特定自建住宅用途遵守省规定并由有关机关督促。 -/
def requiresPlanningApproval (temporary changedUse crowdedUse : Bool) : Bool :=
  (temporary || changedUse) && crowdedUse
def crowdedUseRequirementsMet (approved suitableFacilities : Bool) : Bool :=
  approved && suitableFacilities
def villageResidenceDutiesMet (provincialRulesFollowed countyDepartmentSupervised townshipSupervised : Bool) : Bool :=
  provincialRulesFollowed && countyDepartmentSupervised && townshipSupervised
theorem changedCrowdedUseRequiresApproval (temporary : Bool) :
    requiresPlanningApproval temporary true true = true := by simp [requiresPlanningApproval]
example : requiresPlanningApproval true false true = true := by decide
example : requiresPlanningApproval true true false = false := by decide
```

</details>

> 第二十九条　下列人员应当按照规定参加消防安全培训：
> （一）实施消防安全管理、建筑防火和自动消防设施施工、操作、检测、维护工作的人员，由消防安全专业培训机构进行培训；
> （二）街道办事处负责人、村（居）民委员会负责人、专职消防队和志愿消防队的负责人、单位的消防安全责任人，由消防救援机构组织培训；
> （三）公众聚集场所从业人员、人员密集场所的保安人员、物业服务企业的工作人员，由用人单位自行组织培训或者委托消防安全专业培训机构进行培训。

[第 29 条 · 培训组织主体 · 查看 Lean 形式化](贵阳市消防条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 培训组织主体。依据参加人员所属类别确定培训组织主体，第三类可由用人单位组织或委托专业机构。 -/
inductive FireTrainingGroup where
  | professionals | leadershipAndResponsiblePersons | venueAndPropertyStaff
inductive FireTrainingOrganizer where
  | specializedProvider | rescueAgency | employer
  deriving DecidableEq
def permittedTrainingOrganizer (group : FireTrainingGroup) (organizer : FireTrainingOrganizer) : Bool :=
  match group with
  | .professionals => decide (organizer = .specializedProvider)
  | .leadershipAndResponsiblePersons => decide (organizer = .rescueAgency)
  | .venueAndPropertyStaff => decide (organizer = .employer ∨ organizer = .specializedProvider)
theorem fireRescueTrainsSecondGroup :
    permittedTrainingOrganizer .leadershipAndResponsiblePersons .rescueAgency = true := by decide
example : permittedTrainingOrganizer .venueAndPropertyStaff .specializedProvider = true := by decide
example : permittedTrainingOrganizer .professionals .employer = false := by decide
```

</details>

> 第四十三条　对违反本条例规定的行为，除本条例已明确规定或者法律、行政法规另有规定外，由消防救援机构实施处罚。

[第 43 条 · 处罚机关的一般规则 · 查看 Lean 形式化](贵阳市消防条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚机关的一般规则。存在违规，在条例未明确规定且法律、行政法规无另行规定时，由消防救援机构实施处罚。 -/
def defaultFirePenaltyAuthority (violation regulationExplicit lawOrAdministrativeRegulationOtherwise : Bool) : Bool :=
  violation && !regulationExplicit && !lawOrAdministrativeRegulationOtherwise
theorem outsideProvisionDisplacesDefault (violation explicit : Bool) :
    defaultFirePenaltyAuthority violation explicit true = false := by
  simp [defaultFirePenaltyAuthority]
example : defaultFirePenaltyAuthority true false false = true := by decide
example : defaultFirePenaltyAuthority true true false = false := by decide
```

</details>

> 第四十五条　消防救援机构和其他有关行政主管部门的工作人员在消防工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，依法给予处分。

[第 45 条 · 工作人员处分 · 查看 Lean 形式化](贵阳市消防条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员处分。有关工作人员在消防工作中存在列明失职行为之一且尚不构成犯罪时依法处分。 -/
def fireWorkDiscipline (coveredStaff inFireWork neglect abuse favoritism crime : Bool) : Bool :=
  coveredStaff && inFireWork && (neglect || abuse || favoritism) && !crime
theorem crimeOutsideThisDisciplineBranch (staff work neglect abuse favoritism : Bool) :
    fireWorkDiscipline staff work neglect abuse favoritism true = false := by
  simp [fireWorkDiscipline]
example : fireWorkDiscipline true true false true false false = true := by decide
example : fireWorkDiscipline true false true true true false = false := by decide
```

</details>

> 第四十六条　本条例中下列用语的含义：
> （一）公共消防设施：是指消防站、消防趸船、消防直升飞机停机场（坪）等消防训练和战勤保障设施，市政消火栓、消防水鹤、消防水池、消防水塔、消防取水码头、消防供水管网以及其他消防取水装置，消防车通道、消防安全疏散通道、防火间距、消防安全标志、户外消防安全宣传等设施，火警信号传输线路、户外通信机站及其配套设施，其他防火、灭火、抢险救援装备、器材。
> （二）建筑消防设施：是指按照消防法律、法规和消防技术标准，配置在建筑物、构筑物中用于火灾报警、灭火、人员疏散、防火分隔、灭火救援设施的总称。具体包括：自动灭火系统、火灾自动报警以及消防联动控制系统、防烟排烟系统、消防通信以及火灾应急广播系统、消防供电配电系统，电气防火防爆设施、防火分隔设施、消防供水设施、火灾应急照明设施以及疏散通道、消防电梯、避难层、避难间、指示标志、消火栓、灭火器等设施和器材。
> （三）消防控制室：是指设有火灾自动报警控制器和消防控制设备，专门用于接收、显示、处理火灾报警信号，控制有关消防设施的房间。

[第 46 条 · 消防设施与消防控制室的用语分类 · 查看 Lean 形式化](贵阳市消防条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防设施与消防控制室的用语分类。以用途类别和专用房间特征建模，保留三项定义。 -/
def publicFireFacility (responseSupport waterSupply accessOrEvacuation publicCommunication otherRescueEquipment : Bool) : Bool :=
  responseSupport || waterSupply || accessOrEvacuation || publicCommunication || otherRescueEquipment
def buildingFireFacility (installedInStructure standardsMet alarm suppression evacuation compartmentation rescue : Bool) : Bool :=
  installedInStructure && standardsMet && (alarm || suppression || evacuation || compartmentation || rescue)
def fireControlRoom (automaticAlarmController fireControlEquipment dedicatedSignalProcessingAndControl : Bool) : Bool :=
  automaticAlarmController && fireControlEquipment && dedicatedSignalProcessingAndControl
theorem controlRoomRequiresDedicatedPurpose (controller equipment : Bool) :
    fireControlRoom controller equipment false = false := by simp [fireControlRoom]
example : fireControlRoom true true true = true := by decide
example : buildingFireFacility false true true false false false false = false := by decide
```

</details>

### [贵阳市烟花爆竹安全管理办法](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第五条　各级人民政府、街道办事处、居（村）委会、机关、团体、企业事业单位，应当开展依法、安全燃放烟花爆竹的宣传、教育活动。
> 中小学校应当对学生进行安全燃放烟花爆竹的教育。
> 广播、电视、报刊等新闻媒体，应当做好烟花爆竹安全管理的宣传工作。

[第 5 条 · 宣传与教育职责 · 查看 Lean 形式化](贵阳市烟花爆竹安全管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传与教育职责。将一般组织、中小学和新闻媒体对应到各自的宣教职责 -/
inductive OutreachActor where
  | publicBodyOrOrganization | primaryOrSecondarySchool | newsMedia
deriving DecidableEq
inductive OutreachDuty where
  | generalEducation | studentEducation | mediaPublicity
deriving DecidableEq
def outreachDuty : OutreachActor → OutreachDuty
  | .publicBodyOrOrganization => .generalEducation
  | .primaryOrSecondarySchool => .studentEducation
  | .newsMedia => .mediaPublicity
theorem schoolsTeachStudents : outreachDuty .primaryOrSecondarySchool = .studentEducation := rfl
example : outreachDuty .newsMedia = .mediaPublicity := rfl
example : outreachDuty .publicBodyOrOrganization ≠ .studentEducation := by decide
```

</details>

> 第七条　禁止在下列地点燃放烟花爆竹：
> （一）林区、风景名胜区、文物保护区内；
> （二）车站、飞机场等交通枢纽；
> （三）加油站、燃气站等易燃易爆物品生产、储存单位以及周边100米范围内；
> （四）重要军事设施、通信、输变电设施安全保护区内；
> （五）医疗机构、幼儿园、学校、敬老院、疗养院；
> （六）县级以上人民政府禁止燃放烟花爆竹的其他地点。
> 前款规定单位、区域的所有权人或者管理人，应当设置明显的禁止燃放烟花爆竹的警示标志，并且负责监管。

[第 7 条 · 禁放点所有权人或管理人的警示标志和监管职责 · 查看 Lean 形式化](贵阳市烟花爆竹安全管理办法.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放点所有权人或管理人的警示标志和监管职责。禁放点中，任何一项职责未履行均不满足两项义务 -/
def performsProhibitedSiteDuties (clearWarningPosted oversightProvided : Bool) : Bool :=
  clearWarningPosted && oversightProvided
theorem signAloneDoesNotSuffice (sign : Bool) :
    performsProhibitedSiteDuties sign false = false := by cases sign <;> rfl
example : performsProhibitedSiteDuties true true = true := rfl
example : performsProhibitedSiteDuties false true = false := rfl
```

</details>

> 第八条　本市南明区、云岩区、观山湖区和市人民政府确定的区域为限制燃放烟花爆竹区域。
> 在本市限制燃放烟花爆竹区域内，下列时间可以燃放烟花爆竹：
> （一）农历除夕至正月初一；
> （二）正月初二至正月十五每日的8时至24时。
> 前款规定以外的时间，本市限制燃放烟花爆竹区域内禁止燃放烟花爆竹。
> 限制燃放烟花爆竹区域内的少数边远村寨，经区人民政府报
> 请市人民政府批准，可以暂不禁止燃放烟花爆竹。

[第 8 条 · 限制区域内少数边远村寨暂不禁止的审批 · 查看 Lean 形式化](贵阳市烟花爆竹安全管理办法.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限制区域内少数边远村寨暂不禁止的审批。边远村寨范围、区政府报请与市政府批准共同构成暂不禁止的行政前提 -/
def satisfiesVillageApproval (eligibleVillage districtRequest cityApproval : Bool) : Bool :=
  eligibleVillage && districtRequest && cityApproval
theorem districtRequestNeedsCityApproval (eligible : Bool) :
    satisfiesVillageApproval eligible true false = false := by cases eligible <;> rfl
example : satisfiesVillageApproval true true true = true := rfl
example : satisfiesVillageApproval true false true = false := rfl
```

</details>

> 第十一条　本市限制燃放烟花爆竹区域内禁止生产烟花爆竹。

[第 11 条 · 限制区域内禁止生产 · 查看 Lean 形式化](贵阳市烟花爆竹安全管理办法.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限制区域内禁止生产。按地点和行为判定是否触及本条生产禁令 -/
def violatesProductionBan (inRestrictedArea producesFireworks : Bool) : Bool :=
  inRestrictedArea && producesFireworks
theorem productionInRestrictedAreaProhibited : violatesProductionBan true true = true := rfl
example : violatesProductionBan true true = true := rfl
example : violatesProductionBan false true = false := rfl
```

</details>

> 第十三条　在本市限制燃放烟花爆竹区域内的规定地点，农历十二月二十六日至正月十五日，可以销售符合规定品种和规格
> 的烟花爆竹。
> 除前款规定时间、地点外，本市限制燃放烟花爆竹区域内禁止销售烟花爆竹。
> 可以销售、燃放的烟花爆竹的品种和规格，由市公安、应急、市场监管等主管部门共同核定并且向社会公布。

[第 13 条 · 品种及规格的核定和信息公开 · 查看 Lean 形式化](贵阳市烟花爆竹安全管理办法.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 品种及规格的核定和信息公开。市有关主管部门共同核定品种和规格并向社会公布 -/
def satisfiesCategoryAdministration (jointDetermination publicAnnouncement : Bool) : Bool :=
  jointDetermination && publicAnnouncement
theorem publicationRequiresJointDetermination :
    satisfiesCategoryAdministration false true = false := rfl
example : satisfiesCategoryAdministration true true = true := rfl
example : satisfiesCategoryAdministration true false = false := rfl
```

</details>

> 第十四条　烟花爆竹零售网点应当按照统一规划、总量控制、保障安全的原则合理布设。
> 经应急主管部门许可销售烟花爆竹的烟花爆竹批发企业和零售网点，由市应急主管部门向社会公布。

[第 14 条 · 零售网点布局原则与许可主体公示 · 查看 Lean 形式化](贵阳市烟花爆竹安全管理办法.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 零售网点布局原则与许可主体公示。布局同时遵循三个原则，持证批发企业和零售网点由市应急主管部门公布 -/
inductive SellerKind where
  | wholesaler | retailSite | other
def satisfiesLayoutPrinciples (uniformPlanning quantityControl safetyEnsured : Bool) : Bool :=
  uniformPlanning && quantityControl && safetyEnsured
def cityEmergencyDepartmentMustPublish (kind : SellerKind) (licensed : Bool) : Bool :=
  match kind with
  | .wholesaler | .retailSite => licensed
  | .other => false
theorem licensedRetailSiteMustBePublished :
    cityEmergencyDepartmentMustPublish .retailSite true = true := rfl
example : cityEmergencyDepartmentMustPublish .wholesaler true = true := rfl
example : cityEmergencyDepartmentMustPublish .retailSite false = false := rfl
example : satisfiesLayoutPrinciples true false true = false := rfl
```

</details>

> 第二十六条　烟花爆竹安全管理相关部门及其工作人员不履行法定职责或者违法行使职权、徇私舞弊尚不构成犯罪的，对负有直接责任的主管人员和其他责任人员，依法给予处分。

[第 26 条 · 未构成犯罪时直接责任人员的处分 · 查看 Lean 形式化](贵阳市烟花爆竹安全管理办法.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未构成犯罪时直接责任人员的处分。相关部门和工作人员有列举的违法失职且未构成犯罪时，对直接责任人员依法处分 -/
def disciplineRequired
    (neglectedDuties unlawfulExercise favoritism constitutesCrime directlyResponsible : Bool) : Bool :=
  (neglectedDuties || unlawfulExercise || favoritism) && !constitutesCrime && directlyResponsible
theorem crimeFallsOutsideDisciplineRule (neglect abuse favoritism responsible : Bool) :
    disciplineRequired neglect abuse favoritism true responsible = false := by
  simp [disciplineRequired]
example : disciplineRequired false true false false true = true := rfl
example : disciplineRequired true false false false false = false := rfl
```

</details>

### [贵阳市物业管理规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020)

索引公布日 2013-03-30。

> 第一条　根据《物业管理条例》，结合本市实际，制定本规定。

[第 1 条 · 制定依据 · 查看 Lean 形式化](贵阳市物业管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。以物业管理条例为依据并结合本市实际。 -/
def draftingBasis (propertyRegulation localConditions : Bool) : Bool :=
  propertyRegulation && localConditions

theorem localConditionsAloneInsufficient :
    draftingBasis false true = false := by decide

example : draftingBasis true true = true := by decide
example : draftingBasis true false = false := by decide
```

</details>

### [贵阳市环城林带建设保护办法](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第十六条　发现森林病虫害应当向当地森林植物检疫机构报告，林权所有者、使用者应当及时除治，防止蔓延。

[第 16 条 · 报告和行政义务 · 查看 Lean 形式化](贵阳市环城林带建设保护办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告和行政义务。发现病虫害须报告当地检疫机构，林权所有者或使用者及时治理。 -/
def forestPestNotification16 (pestDiscovered reportedToLocalQuarantine forestOwner forestUser timelyRemediation : Bool) : Bool := pestDiscovered && reportedToLocalQuarantine && (forestOwner || forestUser) && timelyRemediation
theorem forestPestNotification16Positive : forestPestNotification16 true true false true true = true := rfl
example : forestPestNotification16 true true false true true = true := rfl
example : forestPestNotification16 true false false true true = false := rfl
```

</details>

### [贵阳市生态公益林补偿办法](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第三条　本办法所称的生态公益林，是指以维护和改善生态环境、保护生物多样性和森林资源可持续发展为主体功能，主要发挥生态公益性作用的防护林和特种用途林。

[第 3 条 · 生态公益林的定义 · 查看 Lean 形式化](贵阳市生态公益林补偿办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态公益林的定义。涵盖符合主导功能和公益性要求的防护林和特种用途林。 -/
inductive ForestPurposeClass where
  | protection | specialPurpose | other
def ecologicalPublicForest (forestClass : ForestPurposeClass) (environment biodiversity sustainability primarilyPublicEcological : Bool) : Bool :=
  match forestClass with
  | .other => false
  | _ => environment && biodiversity && sustainability && primarilyPublicEcological
theorem otherForestTypeExcluded (environment biodiversity sustainability publicEcological : Bool) :
    ecologicalPublicForest .other environment biodiversity sustainability publicEcological = false := by rfl
example : ecologicalPublicForest .protection true true true true = true := by decide
example : ecologicalPublicForest .specialPurpose true true true false = false := by decide
```

</details>

### [贵阳市社区戒毒康复条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第三条　社区戒毒康复工作遵循人文关怀、科学戒管、综合矫治和帮扶救助的原则，实行统一领导、政府负责、部门协同和社会参与的工作机制，构建脱毒治疗、心理矫治、体能康复、教育培训、社会保障、就业支持和创业扶持相衔接的工作模式。

[第 3 条 · 工作机制 · 查看 Lean 形式化](贵阳市社区戒毒康复条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作机制。工作机制须同时具备统一领导、政府负责、部门协同和社会参与 -/
def mechanismMeetsRequirements (unifiedLeadership governmentResponsibility departmentalCoordination socialParticipation : Bool) : Bool :=
  unifiedLeadership && governmentResponsibility && departmentalCoordination && socialParticipation

theorem mechanism_requires_participation (leadership responsibility coordination : Bool) :
    mechanismMeetsRequirements leadership responsibility coordination false = false := by
  simp [mechanismMeetsRequirements]

example : mechanismMeetsRequirements true true true true = true := rfl
example : mechanismMeetsRequirements true true false true = false := rfl
```

</details>

> 第十七条　医疗保障主管部门按照规定为社区戒毒康复人员提供基本医疗保险服务，将符合条件的社区戒毒康复人员纳入医疗救助范围。

[第 17 条 · 医疗救助的行政纳入条件 · 查看 Lean 形式化](贵阳市社区戒毒康复条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗救助的行政纳入条件。医疗保障主管部门将符合条件的社区戒毒康复人员纳入医疗救助范围 -/
def assistanceInclusionRequired (inCommunityProgram meetsAssistanceConditions : Bool) : Bool :=
  inCommunityProgram && meetsAssistanceConditions

theorem assistance_requires_program_status (eligible : Bool) :
    assistanceInclusionRequired false eligible = false := rfl

example : assistanceInclusionRequired true true = true := rfl
example : assistanceInclusionRequired true false = false := rfl
```

</details>

### [贵阳市禁止选择性终止妊娠规定](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93)

索引公布日 2017-06-29，施行日 2017-06-29。

> 第八条　怀疑胎儿可能为伴性遗传病的，必须经按规定组成的专家组审核并出具医学意见，方能进行胎儿性别鉴定。

[第 8 条 · 专家组审核及意见的行政前置程序 · 查看 Lean 形式化](贵阳市禁止选择性终止妊娠规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专家组审核及意见的行政前置程序。对该条所指事项，由按规定组成的专家组审核并出具医学意见 -/
def completesExpertReview (properlyConstituted reviewed opinionIssued : Bool) : Bool :=
  properlyConstituted && reviewed && opinionIssued
theorem reviewWithoutOpinionIsIncomplete (properlyConstituted : Bool) :
    completesExpertReview properlyConstituted true false = false := by
  cases properlyConstituted <;> rfl
example : completesExpertReview true true true = true := rfl
example : completesExpertReview false true true = false := rfl
```

</details>

> 第九条　符合法定生育条件、已领取计划生育证明、妊娠14周以上的妇女，除下列情形之一外，不得人工终止妊娠：
> （一）胎儿患严重遗传性疾病的；
> （二）胎儿有严重缺陷的；
> （三）患严重疾病，继续妊娠可能危及孕妇生命安全或者严重危害孕妇健康的；
> （四）其他特殊情形需要人工终止妊娠的。

[第 9 条 · 条文适用范围和例外的行政判定 · 查看 Lean 形式化](贵阳市禁止选择性终止妊娠规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文适用范围和例外的行政判定。以法定生育条件、计划生育证明和规定的孕周范围确定本条适用对象，将列举的例外作为外部认定 -/
def restrictionApplies
    (meetsStatutoryBirthConditions hasFamilyPlanningCertificate meetsGestationalThreshold
      recognizedException : Bool) : Bool :=
  meetsStatutoryBirthConditions && hasFamilyPlanningCertificate &&
    meetsGestationalThreshold && !recognizedException
theorem recognizedExceptionExcludesThisProhibition (eligible certified threshold : Bool) :
    restrictionApplies eligible certified threshold true = false := by
  simp [restrictionApplies]
example : restrictionApplies true true true false = true := rfl
example : restrictionApplies true false true false = false := rfl
```

</details>

### [贵阳市绿化条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8)

索引公布日 2026-09-28，施行日 2026-10-01。

> 第十条　除执行法律、法规的规定外，林业主管部门还应当针对森林形态和结构状况，组织实施林相、林分改造，提高森林品质；利用森林资源条件推进森林公园建设，提升森林景观。

[第 10 条 · 林业主管部门职责 · 查看 Lean 形式化](贵阳市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林业主管部门职责。在一般法律法规要求外，按森林形态结构组织林相林分改造，依森林资源推进森林公园建设并改善景观。 -/
def forestQualityAuthorityDuties (compliesWithGeneralLaw tailorsToForestFormAndStructure organizesForestAppearanceImprovement organizesStandImprovement improvesForestQuality developsForestParksBasedOnResources improvesForestLandscape : Bool) : Bool :=
  compliesWithGeneralLaw && tailorsToForestFormAndStructure && organizesForestAppearanceImprovement && organizesStandImprovement && improvesForestQuality && developsForestParksBasedOnResources && improvesForestLandscape

theorem forestQualityAuthorityDutiesIff (compliesWithGeneralLaw tailorsToForestFormAndStructure organizesForestAppearanceImprovement organizesStandImprovement improvesForestQuality developsForestParksBasedOnResources improvesForestLandscape : Bool) :
    forestQualityAuthorityDuties compliesWithGeneralLaw tailorsToForestFormAndStructure organizesForestAppearanceImprovement organizesStandImprovement improvesForestQuality developsForestParksBasedOnResources improvesForestLandscape = true ↔ compliesWithGeneralLaw = true ∧ tailorsToForestFormAndStructure = true ∧ organizesForestAppearanceImprovement = true ∧ organizesStandImprovement = true ∧ improvesForestQuality = true ∧ developsForestParksBasedOnResources = true ∧ improvesForestLandscape = true := by
  simp [forestQualityAuthorityDuties, Bool.and_eq_true, and_assoc]

example : forestQualityAuthorityDuties true true true true true true true = true := by decide
example : forestQualityAuthorityDuties false true true true true true true = false := by decide
example : forestQualityAuthorityDuties true false true true true true true = false := by decide
example : forestQualityAuthorityDuties true true false true true true true = false := by decide
example : forestQualityAuthorityDuties true true true false true true true = false := by decide
example : forestQualityAuthorityDuties true true true true false true true = false := by decide
example : forestQualityAuthorityDuties true true true true true false true = false := by decide
example : forestQualityAuthorityDuties true true true true true true false = false := by decide
```

</details>

### [贵阳市青岩古镇保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第二十九条　青岩古镇消防设施的建设和维护经费，由市和花溪区的财政拨款予以足额保障。

[第 29 条 · 全文 · 查看 Lean 形式化](贵阳市青岩古镇保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市及花溪区财政足额保障青岩古镇消防设施建设维护。 -/
def qingyanFireFacilityFunding29 (qingyanFireFacility construction maintenance cityFiscal huaxiFiscal fullyFunded : Bool) : Bool := qingyanFireFacility && (construction || maintenance) && cityFiscal && huaxiFiscal && fullyFunded
theorem qingyanFireFacilityFunding29Positive : qingyanFireFacilityFunding29 true false true true true true = true := rfl
example : qingyanFireFacilityFunding29 true false true true true true = true := rfl
example : qingyanFireFacilityFunding29 true false true true true false = false := rfl
```

</details>

### [贵阳综合保税区管理条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b)

索引公布日 2021-06-07，施行日 2021-06-07。

> 第二十条　综保区应当设置符合海关监管、检验检疫要求的基础设施和配套设备，采用现代信息技术手段，支持海关、检验检疫机构按照经批准的创新制度、操作规程或者作业模式优化监管措施，提供通关便利。

[第 20 条 · 行政合规 · 查看 Lean 形式化](贵阳综合保税区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政合规。综保区设置符合监管检疫的设施及配套，并支持按获批规程便利通关。 -/
def bondedZoneSupport20 (bondedZone customsAndQuarantineInfrastructure approvedProcess supportsClearance : Bool) : Bool := bondedZone && customsAndQuarantineInfrastructure && approvedProcess && supportsClearance
theorem bondedZoneSupport20Positive : bondedZoneSupport20 true true true true = true := rfl
example : bondedZoneSupport20 true true true true = true := rfl
example : bondedZoneSupport20 true true false true = false := rfl
```

</details>

> 第二十一条　进出综保区的交通运输工具和人员，凭专用通行证件在指定通道通行，并且接受海关监管和检查。

[第 21 条 · 全文 · 查看 Lean 形式化](贵阳综合保税区管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。综保区进出人员车辆凭证从指定通道通行并接受海关监管检查。 -/
def bondedZonePass21 (vehicle person entersOrLeavesZone specialCredential designatedPassage customsInspection : Bool) : Bool := (vehicle || person) && entersOrLeavesZone && specialCredential && designatedPassage && customsInspection
theorem bondedZonePass21Positive : bondedZonePass21 false true true true true true = true := rfl
example : bondedZonePass21 false true true true true true = true := rfl
example : bondedZonePass21 false true true false true true = false := rfl
```

</details>

### [贵阳市数字经济促进条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e)

索引公布日 2026-10-09。

> 第五十条　本条例自2026年12月1日起施行。

[第 50 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [贵阳市人民调解条例](原文/贵阳市人民调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [4](贵阳市人民调解条例.lean#L11) · [5](贵阳市人民调解条例.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L282) · [第 7 条 · 义务](行为规范001.lean#L286) · [第 8 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L290) · [第 10 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 12 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 13 条 · 禁止行为](条文补录001.lean#L42) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 18 条 · 可选事项明示除外核对](条文补录8601.lean#L11) · [第 19 条 · 条件义务](条文补录401.lean#L41) · [第 20 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 21 条 · 清单义务适用](条文补录2001.lean#L13) · [第 22 条 · 可选事项明示除外核对](条文补录8601.lean#L29) · [第 23 条 · 可选办理方式](条文补录3101.lean#L26) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 25 条 · 条件许可行为](条文补录901.lean#L12) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 27 条 · 分项义务](条文补录301.lean#L30) · [第 28 条 · 分项义务](条文补录301.lean#L50) · [第 29 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 30 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 31 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 32 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 33 条 · 何时开始施行](条文补录14201.lean#L28) |
| [贵阳市人民防空工程建设管理办法](原文/贵阳市人民防空工程建设管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970) | 37 | [1](贵阳市人民防空工程建设管理办法.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L70) · [第 3 条 · 行政区域与归属范围](条文补录32001.lean#L8) · [4](贵阳市人民防空工程建设管理办法.lean#L22) · [5](贵阳市人民防空工程建设管理办法.lean#L35) · [6](贵阳市人民防空工程建设管理办法.lean#L48) · [第 7 条 · 义务](行为规范001.lean#L297) · [第 8 条 · 义务](行为规范001.lean#L301) · [第 9 条 · 组织实施主体](条文补录2201.lean#L25) · [第 10 条 · 周期办理](条文补录1201.lean#L26) · [11](贵阳市人民防空工程建设管理办法.lean#L121) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 13 条 · 数量下限](条文补录101.lean#L13) · [第 14 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 16 条 · 义务](行为规范001.lean#L305) · [第 17 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [18](贵阳市人民防空工程建设管理办法.lean#L133) · [19](贵阳市人民防空工程建设管理办法.lean#L150) · [第 20 条 · 指定领域的行政办理机关与行为](条文补录32101.lean#L9) · [第 21 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 22 条 · 条件义务](条文补录401.lean#L54) · [第 23 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [24](贵阳市人民防空工程建设管理办法.lean#L166) · [25](贵阳市人民防空工程建设管理办法.lean#L180) · [第 26 条 · 指定领域的行政办理机关与行为](条文补录32101.lean#L25) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 30 条 · 明示不符合或违反情形的依据核验](条文补录32002.lean#L9) · [第 31 条 · 罚款区间](数值规则.lean#L33) · [第 32 条 · 所引规范类别与依据范围](条文补录32003.lean#L9) · [33](贵阳市人民防空工程建设管理办法.lean#L61) · [34](贵阳市人民防空工程建设管理办法.lean#L74) · [35](贵阳市人民防空工程建设管理办法.lean#L87) · [第 36 条 · 主体许可行为](条文补录901.lean#L25) · [37](贵阳市人民防空工程建设管理办法.lean#L100) |
| [贵阳市住房租赁管理条例](原文/贵阳市住房租赁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410) | 38 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L312) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L316) · [第 8 条 · 分项义务](条文补录301.lean#L86) · [9](贵阳市住房租赁管理条例.lean#L11) · [第 10 条 · 任一情形](条文补录001.lean#L60) · [第 11 条 · 鼓励事项](条文补录1501.lean#L40) · [第 12 条 · 日数余量](条文补录001.lean#L77) · [第 13 条 · 期限余量](数值规则.lean#L51) · [第 14 条 · 分项义务](条文补录301.lean#L106) · [第 15 条 · 分项义务](条文补录301.lean#L127) · [第 16 条 · 日数余量](条文补录001.lean#L92) · [第 17 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 21 条 · 办理管理主体](条文补录2201.lean#L38) · [第 22 条 · 并列行为核对](条文补录2301.lean#L26) · [第 23 条 · 工作日数余量](条文补录001.lean#L106) · [第 24 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 25 条 · 禁止](行为规范001.lean#L320) · [第 26 条 · 义务](行为规范001.lean#L324) · [第 27 条 · 义务](行为规范001.lean#L328) · [第 28 条 · 义务](行为规范001.lean#L332) · [第 29 条 · 义务](行为规范001.lean#L336) · [第 30 条 · 义务](行为规范001.lean#L340) · [第 31 条 · 并列两项任务](条文补录1101.lean#L13) · [第 32 条 · 及时办理](条文补录1201.lean#L39) · [第 33 条 · 罚款区间](条文补录001.lean#L121) · [第 34 条 · 罚款区间](条文补录001.lean#L137) · [第 35 条 · 罚款区间](条文补录001.lean#L153) · [第 36 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 37 条 · 法律法规转致](条文补录1001.lean#L13) · [第 38 条 · 何时开始施行](条文补录14201.lean#L42) |
| [贵阳市停车场条例](原文/贵阳市停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 3 条 · 分项义务](条文补录301.lean#L162) · [第 4 条 · 分项义务](条文补录301.lean#L183) · [第 5 条 · 义务](行为规范001.lean#L366) · [第 6 条 · 义务](行为规范001.lean#L370) · [第 7 条 · 同句分段核对可选行为与义务](条文补录14806.lean#L12) · [第 8 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L374) · [第 10 条 · 逐项权限核对](条文补录4301.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L378) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 13 条 · 日数余量](条文补录001.lean#L184) · [第 14 条 · 数量下限](条文补录101.lean#L24) · [第 15 条 · 分项义务](条文补录301.lean#L203) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L46) · [17](贵阳市停车场条例.lean#L15) · [第 18 条 · 政策表述与资格](条文补录1901.lean#L55) · [第 19 条 · 禁止行为](条文补录001.lean#L200) · [第 20 条 · 义务](行为规范001.lean#L382) · [第 21 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 22 条 · 条件义务](条文补录401.lean#L80) · [第 23 条 · 并列公开核对](条文补录2301.lean#L40) · [第 24 条 · 日数余量](条文补录001.lean#L219) · [第 25 条 · 罚款区间](条文补录001.lean#L239) · [第 26 条 · 罚款区间](条文补录001.lean#L252) · [第 27 条 · 罚款区间](条文补录001.lean#L278) · [第 28 条 · 罚款区间](条文补录001.lean#L291) · [第 29 条 · 处分对象及认定核对](条文补录13701.lean#L47) · [第 30 条 · 法律法规转致](条文补录1001.lean#L26) · [第 31 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 32 条 · 何时开始施行](条文补录001.lean#L304) |
| [贵阳市健康医疗大数据应用发展条例](原文/贵阳市健康医疗大数据应用发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0) | 31 | [1](贵阳市健康医疗大数据应用发展条例.lean#L11) · [2](贵阳市健康医疗大数据应用发展条例.lean#L22) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L19) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 主体权利行使](条文补录901.lean#L51) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [9](贵阳市健康医疗大数据应用发展条例.lean#L35) · [第 10 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 13 条 · 义务](行为规范001.lean#L23) · [第 14 条 · 义务](行为规范001.lean#L27) · [第 15 条 · 义务](行为规范001.lean#L31) · [第 16 条 · 鼓励事项](条文补录1501.lean#L68) · [第 17 条 · 义务](行为规范001.lean#L35) · [第 18 条 · 义务](行为规范001.lean#L39) · [第 19 条 · 义务](行为规范001.lean#L43) · [第 20 条 · 职责分工事项](条文补录801.lean#L56) · [第 21 条 · 义务](行为规范001.lean#L47) · [第 22 条 · 义务](行为规范001.lean#L51) · [第 23 条 · 义务](行为规范001.lean#L55) · [第 24 条 · 鼓励事项](条文补录1501.lean#L82) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L13) · [26](贵阳市健康医疗大数据应用发展条例.lean#L49) · [27](贵阳市健康医疗大数据应用发展条例.lean#L62) · [28](贵阳市健康医疗大数据应用发展条例.lean#L82) · [29](贵阳市健康医疗大数据应用发展条例.lean#L102) · [30](贵阳市健康医疗大数据应用发展条例.lean#L115) · [31](贵阳市健康医疗大数据应用发展条例.lean#L129) |
| [贵阳市农村公路养护管理条例](原文/贵阳市农村公路养护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [3](贵阳市农村公路养护管理条例.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 5 条 · 义务](行为规范001.lean#L404) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 8 条 · 组织实施主体](条文补录2201.lean#L51) · [第 9 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 10 条 · 及时办理](条文补录1201.lean#L78) · [11](贵阳市农村公路养护管理条例.lean#L28) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 13 条 · 条件许可行为](条文补录901.lean#L64) · [第 14 条 · 可选办理方式](条文补录3101.lean#L54) · [第 15 条 · 阶段义务](条文补录501.lean#L41) · [第 16 条 · 清单义务适用](条文补录2001.lean#L69) · [第 17 条 · 义务](行为规范001.lean#L408) · [第 18 条 · 义务](行为规范001.lean#L412) · [第 19 条 · 义务](行为规范001.lean#L416) · [第 20 条 · 义务](行为规范001.lean#L420) · [第 21 条 · 分句条件义务](条文补录601.lean#L40) · [第 22 条 · 义务](行为规范001.lean#L424) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 24 条 · 义务](行为规范001.lean#L428) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 26 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 27 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 29 条 · 罚款区间](数值规则.lean#L78) · [第 30 条 · 处分对象及认定核对](条文补录13701.lean#L83) · [第 31 条 · 法律法规转致](条文补录1001.lean#L39) · [第 32 条 · 何时开始施行](条文补录14201.lean#L101) |
| [贵阳市农村生活垃圾治理条例](原文/贵阳市农村生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06560c71f0f0d) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [2](贵阳市农村生活垃圾治理条例.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 义务](行为规范001.lean#L454) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 村居委员会职责](条文补录701.lean#L27) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L458) · [第 10 条 · 村居委员会职责](条文补录701.lean#L40) · [第 11 条 · 直接负责事项](条文补录801.lean#L101) · [第 12 条 · 义务](行为规范001.lean#L462) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 15 条 · 分项义务](条文补录301.lean#L346) · [第 16 条 · 义务](行为规范001.lean#L466) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 19 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 20 条 · 主体许可行为](条文补录901.lean#L77) · [第 21 条 · 阶段义务](条文补录501.lean#L54) · [第 22 条 · 罚款区间](条文补录001.lean#L479) · [第 23 条 · 罚款区间](数值规则.lean#L107) · [第 24 条 · 罚款区间](条文补录001.lean#L492) · [第 25 条 · 法律法规转致](条文补录1001.lean#L65) · [第 26 条 · 何时开始施行](条文补录14201.lean#L115) |
| [贵阳市劳动保障监察条例](原文/贵阳市劳动保障监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L63) · [第 4 条 · 义务](行为规范001.lean#L473) · [第 5 条 · 义务](行为规范001.lean#L477) · [第 6 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 7 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 分项义务](条文补录301.lean#L371) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 10 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 11 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 12 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 13 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 14 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 16 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 18 条 · 禁止行为](条文补录001.lean#L511) · [19](贵阳市劳动保障监察条例.lean#L11) · [第 20 条 · 数量下限](条文补录101.lean#L65) · [第 21 条 · 分句条件义务](条文补录601.lean#L79) · [第 22 条 · 通知告知要求](条文补录2401.lean#L24) · [第 23 条 · 工作日数余量](条文补录001.lean#L529) · [第 24 条 · 任一情形](条文补录001.lean#L542) · [第 25 条 · 阶段义务](条文补录501.lean#L67) · [第 26 条 · 责令事项核对](条文补录2601.lean#L12) · [第 27 条 · 责令改正主体](条文补录2201.lean#L77) · [第 28 条 · 倍数罚款](条文补录101.lean#L76) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 31 条 · 责令事项核对](条文补录2601.lean#L26) · [第 32 条 · 罚款区间](条文补录001.lean#L563) · [第 33 条 · 任一情形](条文补录001.lean#L581) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 35 条 · 罚款区间](数值规则.lean#L120) · [第 36 条 · 备选经办方的同案记录](条文补录12401.lean#L27) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 38 条 · 处理依据转引核对](条文补录13701.lean#L119) · [第 39 条 · 何时开始施行](条文补录14201.lean#L129) |
| [贵阳市医疗急救条例](原文/贵阳市医疗急救条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784451609e6320) | 43 | [1](贵阳市医疗急救条例.lean#L11) · [2](贵阳市医疗急救条例.lean#L22) · [3](贵阳市医疗急救条例.lean#L39) · [第 4 条 · 县级以上职责](条文补录701.lean#L66) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L484) · [第 7 条 · 村居委员会职责](条文补录701.lean#L79) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L125) · [9](贵阳市医疗急救条例.lean#L52) · [第 10 条 · 工作日数余量](条文补录001.lean#L597) · [11](贵阳市医疗急救条例.lean#L65) · [12](贵阳市医疗急救条例.lean#L78) · [13](贵阳市医疗急救条例.lean#L97) · [第 14 条 · 数量下限](条文补录101.lean#L90) · [第 15 条 · 分项义务](条文补录301.lean#L390) · [16](贵阳市医疗急救条例.lean#L119) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 18 条 · 阶段义务](条文补录501.lean#L80) · [第 19 条 · 分句条件义务](条文补录601.lean#L92) · [第 20 条 · 明确要求的前件与履行记录](条文补录17201.lean#L30) · [第 21 条 · 阶段义务](条文补录501.lean#L93) · [22](贵阳市医疗急救条例.lean#L133) · [23](贵阳市医疗急救条例.lean#L146) · [24](贵阳市医疗急救条例.lean#L160) · [25](贵阳市医疗急救条例.lean#L174) · [第 26 条 · 义务](行为规范001.lean#L488) · [27](贵阳市医疗急救条例.lean#L191) · [第 28 条 · 条件义务](条文补录401.lean#L93) · [第 29 条 · 义务](行为规范001.lean#L492) · [30](贵阳市医疗急救条例.lean#L206) · [第 31 条 · 加强工作](条文补录1701.lean#L25) · [第 32 条 · 义务](行为规范001.lean#L496) · [第 33 条 · 义务](行为规范001.lean#L500) · [第 34 条 · 义务](行为规范001.lean#L504) · [第 35 条 · 义务](行为规范001.lean#L508) · [第 36 条 · 义务](行为规范001.lean#L512) · [37](贵阳市医疗急救条例.lean#L228) · [第 38 条 · 禁止行为](条文补录001.lean#L611) · [第 39 条 · 罚款区间](数值规则.lean#L133) · [第 40 条 · 罚款区间](条文补录001.lean#L630) · [第 41 条 · 法律法规转致](条文补录1001.lean#L78) · [42](贵阳市医疗急救条例.lean#L247) · [43](贵阳市医疗急救条例.lean#L260) |
| [贵阳市地下空间开发利用条例](原文/贵阳市地下空间开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 5 条 · 分项义务](条文补录301.lean#L474) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 义务](行为规范001.lean#L62) · [第 8 条 · 明确事项核对](条文补录3001.lean#L25) · [第 9 条 · 明确事项核对](条文补录3001.lean#L38) · [第 10 条 · 条件义务](条文补录401.lean#L119) · [第 11 条 · 义务](行为规范001.lean#L66) · [第 12 条 · 义务](行为规范001.lean#L70) · [第 13 条 · 分句条件义务](条文补录601.lean#L105) · [第 14 条 · 按项核对择一事由](条文补录9301.lean#L63) · [第 15 条 · 义务](行为规范001.lean#L74) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L39) · [17](贵阳市地下空间开发利用条例.lean#L11) · [第 18 条 · 分句条件义务](条文补录601.lean#L118) · [第 19 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 21 条 · 阶段义务](条文补录501.lean#L119) · [第 22 条 · 鼓励事项](条文补录1501.lean#L96) · [第 23 条 · 前件与履行记录](条文补录10701.lean#L84) · [第 24 条 · 可选办理方式](条文补录3101.lean#L68) · [第 25 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 28 条 · 分项义务](条文补录301.lean#L495) · [第 29 条 · 义务](行为规范001.lean#L78) · [第 30 条 · 义务](行为规范001.lean#L82) · [第 31 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 32 条 · 义务](行为规范001.lean#L86) · [第 33 条 · 会同办理](条文补录1201.lean#L91) · [第 34 条 · 条件义务](条文补录401.lean#L132) · [第 35 条 · 处分对象及认定核对](条文补录13701.lean#L137) · [第 36 条 · 何时开始施行](条文补录23801.lean#L14) |
| [贵阳市地方立法条例](原文/贵阳市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 清单义务适用](条文补录2001.lean#L83) · [第 4 条 · 按项核对可选方式](条文补录9301.lean#L80) · [第 5 条 · 本级或同级预算列入核对](条文补录12101.lean#L27) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 7 条 · 社会公开](条文补录1201.lean#L104) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 10 条 · 条件义务](条文补录401.lean#L145) · [第 11 条 · 决定审批主体](条文补录2201.lean#L90) · [第 12 条 · 清单许可适用](条文补录2001.lean#L97) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 16 条 · 条件义务](条文补录401.lean#L158) · [第 17 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 18 条 · 决定审批主体](条文补录2201.lean#L103) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 21 条 · 过半数](条文补录101.lean#L102) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 24 条 · 条件义务](条文补录401.lean#L171) · [第 25 条 · 过半数](条文补录101.lean#L115) · [第 26 条 · 决定审批主体](条文补录2201.lean#L116) · [第 27 条 · 决定审批主体](条文补录2201.lean#L129) · [第 28 条 · 可选办理方式](条文补录3101.lean#L96) · [第 29 条 · 邀请职责核对](条文补录2801.lean#L78) · [第 30 条 · 数量下限](条文补录101.lean#L130) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 32 条 · 条件义务](条文补录401.lean#L184) · [第 33 条 · 报告报送要求](条文补录2401.lean#L37) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 35 条 · 主体许可行为](条文补录901.lean#L90) · [第 36 条 · 过半数](条文补录101.lean#L143) · [第 37 条 · 日数余量](条文补录001.lean#L660) · [第 38 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 39 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 40 条 · 主体许可行为](条文补录901.lean#L103) · [第 41 条 · 条件义务](条文补录401.lean#L197) · [第 42 条 · 阶段义务](条文补录501.lean#L132) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 44 条 · 派员职责核对](条文补录2801.lean#L91) · [第 45 条 · 会议议程入口核对](条文补录5101.lean#L12) · [46](贵阳市地方立法条例.lean#L11) · [第 47 条 · 日数余量](条文补录001.lean#L674) · [第 48 条 · 条件义务](条文补录401.lean#L210) · [第 49 条 · 列举情形之一](条文补录301.lean#L516) · [第 50 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 51 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 52 条 · 所据情况和办理记录](条文补录10901.lean#L80) · [第 53 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 54 条 · 期限余量](数值规则.lean#L162) · [第 55 条 · 选项和选项分句分别核对](条文补录10301.lean#L44) · [第 56 条 · 可选申请及提议](条文补录3101.lean#L110) · [第 57 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 58 条 · 通知告知要求](条文补录2401.lean#L50) · [第 59 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 60 条 · 清单许可适用](条文补录2001.lean#L111) · [第 61 条 · 何时开始施行](条文补录14201.lean#L157) |
| [贵阳市城市市容和环境卫生管理办法](原文/贵阳市城市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0655d0d150ef2) | 34 | [1](贵阳市城市市容和环境卫生管理办法.lean#L11) · [2](贵阳市城市市容和环境卫生管理办法.lean#L24) · [第 3 条 · 分工和明示地域核对](条文补录6801.lean#L40) · [第 4 条 · 义务](行为规范001.lean#L619) · [第 5 条 · 义务](行为规范001.lean#L623) · [第 6 条 · 义务](行为规范001.lean#L627) · [第 7 条 · 日数余量](条文补录001.lean#L925) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 9 条 · 公示公开要求](条文补录2401.lean#L89) · [第 10 条 · 清单禁止适用](条文补录2001.lean#L181) · [第 11 条 · 义务](行为规范001.lean#L631) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 13 条 · 日数余量](条文补录001.lean#L940) · [第 14 条 · 分项义务](条文补录301.lean#L685) · [第 15 条 · 分项义务](条文补录301.lean#L708) · [第 16 条 · 日数余量](条文补录001.lean#L957) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 18 条 · 条件许可行为](条文补录901.lean#L116) · [19](贵阳市城市市容和环境卫生管理办法.lean#L37) · [20](贵阳市城市市容和环境卫生管理办法.lean#L50) · [第 21 条 · 义务](行为规范001.lean#L635) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 23 条 · 依规办理核对](条文补录3801.lean#L54) · [第 24 条 · 分项义务](条文补录301.lean#L728) · [第 25 条 · 期限余量](数值规则.lean#L218) · [第 26 条 · 条件义务](条文补录401.lean#L301) · [第 27 条 · 罚款区间](条文补录001.lean#L970) · [第 28 条 · 罚款区间](条文补录001.lean#L983) · [第 29 条 · 罚款区间](条文补录001.lean#L1000) · [第 30 条 · 任一情形](条文补录001.lean#L1013) · [第 31 条 · 罚款区间](条文补录001.lean#L1033) · [第 32 条 · 任一情形](条文补录001.lean#L1046) · [33](贵阳市城市市容和环境卫生管理办法.lean#L63) · [第 34 条 · 何时开始施行](条文补录14201.lean#L213) |
| [贵阳市城市节约用水管理条例](原文/贵阳市城市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 3 条 · 各级职责](条文补录701.lean#L118) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [5](贵阳市城市节约用水管理条例.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L642) · [第 9 条 · 义务](行为规范001.lean#L646) · [第 10 条 · 可选决策程序](条文补录3101.lean#L124) · [第 11 条 · 条件义务](条文补录401.lean#L314) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 14 条 · 并列时效核对](条文补录2301.lean#L68) · [第 15 条 · 义务](行为规范001.lean#L650) · [第 16 条 · 义务](行为规范001.lean#L654) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 19 条 · 制定编制主体](条文补录2201.lean#L194) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 21 条 · 义务和禁令分句分别核对](条文补录10301.lean#L60) · [第 22 条 · 条件义务](条文补录401.lean#L327) · [第 23 条 · 阶段义务](条文补录501.lean#L171) · [第 24 条 · 义务限定核对·用途限定](条文补录10001.lean#L54) · [第 25 条 · 罚款区间](数值规则.lean#L235) · [第 26 条 · 前件合读与选择办理](条文补录15301.lean#L119) · [第 27 条 · 办理程度核对](条文补录2501.lean#L65) · [第 28 条 · 处分对象及认定核对](条文补录13701.lean#L191) · [第 29 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 30 条 · 何时开始施行](条文补录14201.lean#L227) |
| [贵阳市城镇养犬管理条例](原文/贵阳市城镇养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01) | 49 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L53) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 义务](行为规范001.lean#L700) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [6](贵阳市城镇养犬管理条例.lean#L11) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 9 条 · 义务](行为规范001.lean#L704) · [第 10 条 · 分项义务](条文补录301.lean#L834) · [第 11 条 · 分项义务](条文补录301.lean#L856) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 13 条 · 分项义务](条文补录301.lean#L879) · [第 14 条 · 直接负责事项](条文补录801.lean#L176) · [第 15 条 · 分项义务](条文补录301.lean#L898) · [第 16 条 · 并列两项任务](条文补录1101.lean#L78) · [17](贵阳市城镇养犬管理条例.lean#L31) · [第 18 条 · 日数余量](条文补录001.lean#L1123) · [第 19 条 · 阶段义务](条文补录501.lean#L184) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 21 条 · 完整前件与应办分支](条文补录14804.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L708) · [第 23 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 24 条 · 期限余量](数值规则.lean#L269) · [第 25 条 · 任一情形](条文补录001.lean#L1141) · [第 26 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 27 条 · 分项义务](条文补录301.lean#L918) · [第 28 条 · 分项义务](条文补录301.lean#L939) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 30 条 · 分句条件义务](条文补录601.lean#L274) · [第 31 条 · 条件许可行为](条文补录901.lean#L142) · [第 32 条 · 鼓励事项](条文补录1501.lean#L110) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 34 条 · 分项义务](条文补录301.lean#L962) · [第 35 条 · 义务](行为规范001.lean#L712) · [第 36 条 · 日数余量](条文补录001.lean#L1159) · [第 37 条 · 鼓励事项](条文补录1501.lean#L124) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 39 条 · 罚款区间](条文补录001.lean#L1180) · [第 40 条 · 罚款区间](条文补录001.lean#L1197) · [第 41 条 · 罚款区间](条文补录001.lean#L1213) · [第 42 条 · 罚款区间](条文补录001.lean#L1235) · [第 43 条 · 罚款区间](条文补录001.lean#L1248) · [第 44 条 · 罚款区间](条文补录001.lean#L1263) · [第 45 条 · 罚款区间](条文补录001.lean#L1280) · [第 46 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 47 条 · 处分对象及认定核对](条文补录13701.lean#L227) · [第 48 条 · 法律法规转致](条文补录1001.lean#L117) · [第 49 条 · 何时开始施行](条文补录14201.lean#L258) |
| [贵阳市大数据安全管理条例](原文/贵阳市大数据安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a) | 37 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14808.lean#L11) · [3](贵阳市大数据安全管理条例.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 义务](行为规范001.lean#L769) · [7](贵阳市大数据安全管理条例.lean#L24) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 9 条 · 义务](行为规范001.lean#L773) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 11 条 · 义务](行为规范001.lean#L777) · [第 12 条 · 义务](行为规范001.lean#L781) · [第 13 条 · 义务](行为规范001.lean#L785) · [第 14 条 · 义务](行为规范001.lean#L789) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 17 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L793) · [19](贵阳市大数据安全管理条例.lean#L39) · [第 20 条 · 义务](行为规范001.lean#L797) · [第 21 条 · 阶段义务](条文补录501.lean#L236) · [第 22 条 · 并列两项任务](条文补录1101.lean#L104) · [第 23 条 · 义务](行为规范001.lean#L801) · [第 24 条 · 义务](行为规范001.lean#L805) · [第 25 条 · 及时办理](条文补录1201.lean#L169) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 27 条 · 义务](行为规范001.lean#L809) · [第 28 条 · 义务](行为规范001.lean#L813) · [第 29 条 · 义务](行为规范001.lean#L817) · [第 30 条 · 义务](行为规范001.lean#L821) · [第 31 条 · 义务](行为规范001.lean#L825) · [第 32 条 · 并列义务](条文补录401.lean#L483) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 34 条 · 罚款区间](数值规则.lean#L295) · [35](贵阳市大数据安全管理条例.lean#L53) · [第 36 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 37 条 · 何时开始施行](条文补录14201.lean#L286) |
| [贵阳市实施《中华人民共和国国家通用语言文字法》办法](原文/贵阳市实施《中华人民共和国国家通用语言文字法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b) | 17 | [1](贵阳市实施《中华人民共和国国家通用语言文字法》办法.lean#L11) · [第 2 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 3 条 · 义务](行为规范001.lean#L93) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 5 条 · 义务](行为规范001.lean#L97) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 7 条 · 可选办理方式](条文补录3101.lean#L138) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [9](贵阳市实施《中华人民共和国国家通用语言文字法》办法.lean#L25) · [第 10 条 · 并列三项任务](条文补录1101.lean#L117) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 12 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 15 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 16 条 · 处理依据转引核对](条文补录13701.lean#L281) · [第 17 条 · 何时开始施行](条文补录14201.lean#L314) |
| [贵阳市市政设施管理办法](原文/贵阳市市政设施管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [4](贵阳市市政设施管理办法.lean#L11) · [第 5 条 · 标准规范核对](条文补录1401.lean#L130) · [第 6 条 · 义务](行为规范001.lean#L883) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 8 条 · 直接负责事项](条文补录801.lean#L206) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 10 条 · 参加职责核对](条文补录2801.lean#L117) · [第 11 条 · 义务](行为规范001.lean#L887) · [第 12 条 · 义务](行为规范001.lean#L891) · [第 13 条 · 条件义务](条文补录401.lean#L496) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 15 条 · 期限余量](数值规则.lean#L321) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 17 条 · 禁止行为](条文补录001.lean#L1493) · [第 18 条 · 在字限定与同案行为核对](条文补录14803.lean#L11) · [第 19 条 · 分项义务](条文补录301.lean#L1172) · [第 20 条 · 前件合读与选择办理](条文补录15301.lean#L191) · [21](贵阳市市政设施管理办法.lean#L26) · [第 22 条 · 并列行为核对](条文补录2301.lean#L124) · [第 23 条 · 分项义务](条文补录301.lean#L1191) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 25 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 26 条 · 必经手续要求](条文补录3501.lean#L13) · [第 27 条 · 立即办理](条文补录1201.lean#L182) · [第 28 条 · 禁止行为](条文补录001.lean#L1517) · [第 29 条 · 清单义务适用](条文补录2001.lean#L195) · [30](贵阳市市政设施管理办法.lean#L58) · [第 31 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 32 条 · 阶段禁止](条文补录501.lean#L249) · [第 33 条 · 禁止行为](条文补录001.lean#L1537) · [第 34 条 · 必经手续要求](条文补录3501.lean#L27) · [第 35 条 · 及时办理](条文补录1201.lean#L195) · [第 36 条 · 损害赔偿的分支记录](条文补录19101.lean#L10) · [第 37 条 · 罚款区间](条文补录001.lean#L1555) · [第 38 条 · 罚款区间](条文补录001.lean#L1571) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 40 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 41 条 · 何时开始施行](条文补录14401.lean#L14) |
| [贵阳市建设工程安全生产管理规定](原文/贵阳市建设工程安全生产管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 3 条 · 分工和明示地域核对](条文补录6801.lean#L70) · [第 4 条 · 义务](行为规范001.lean#L898) · [第 5 条 · 报告报送要求](条文补录2401.lean#L115) · [第 6 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 7 条 · 工作日数余量](条文补录001.lean#L1589) · [第 8 条 · 义务](行为规范001.lean#L902) · [9](贵阳市建设工程安全生产管理规定.lean#L11) · [第 10 条 · 分句条件义务](条文补录601.lean#L339) · [第 11 条 · 义务](行为规范001.lean#L906) · [第 12 条 · 条件禁止](条文补录401.lean#L509) · [第 13 条 · 工作日数余量](条文补录001.lean#L1603) · [第 14 条 · 规定要求核对](条文补录1401.lean#L143) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [16](贵阳市建设工程安全生产管理规定.lean#L30) · [第 17 条 · 及时办理](条文补录1201.lean#L208) · [第 18 条 · 期限余量](数值规则.lean#L336) · [第 19 条 · 义务](行为规范001.lean#L910) · [第 20 条 · 数量下限](条文补录101.lean#L223) · [第 21 条 · 义务](行为规范001.lean#L914) · [第 22 条 · 条件义务](条文补录401.lean#L522) · [第 23 条 · 罚款区间](条文补录001.lean#L1620) · [第 24 条 · 罚款区间](条文补录001.lean#L1636) · [第 25 条 · 罚款区间](条文补录001.lean#L1651) · [第 26 条 · 罚款区间](条文补录001.lean#L1664) · [第 27 条 · 罚款区间](条文补录001.lean#L1680) · [第 28 条 · 处分对象及认定核对](条文补录13701.lean#L299) · [第 29 条 · 处理依据转引核对](条文补录13701.lean#L317) · [第 30 条 · 排除适用与事项核对](条文补录8501.lean#L109) · [第 31 条 · 何时开始施行](条文补录14201.lean#L328) |
| [贵阳市建设工程抗震管理办法](原文/贵阳市建设工程抗震管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178) | 31 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L1212) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L921) · [第 5 条 · 职责分工事项](条文补录801.lean#L221) · [6](贵阳市建设工程抗震管理办法.lean#L11) · [第 7 条 · 转引依据与办理记录](条文补录14805.lean#L10) · [第 8 条 · 条件义务](条文补录401.lean#L535) · [第 9 条 · 标准规范核对](条文补录1401.lean#L156) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 11 条 · 阶段义务](条文补录501.lean#L262) · [第 12 条 · 义务限定核对·依据或标准](条文补录10001.lean#L96) · [第 13 条 · 规划方案核对](条文补录1401.lean#L169) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 15 条 · 义务](行为规范001.lean#L925) · [第 16 条 · 政策表述与资格](条文补录1901.lean#L223) · [第 17 条 · 义务](行为规范001.lean#L929) · [第 18 条 · 并列义务](条文补录401.lean#L548) · [第 19 条 · 义务](行为规范001.lean#L933) · [第 20 条 · 分项义务](条文补录301.lean#L1230) · [第 21 条 · 义务](行为规范001.lean#L937) · [第 22 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 23 条 · 并列义务](条文补录401.lean#L561) · [第 24 条 · 罚款区间](数值规则.lean#L352) · [第 25 条 · 罚款区间](条文补录001.lean#L1693) · [第 26 条 · 罚款区间](条文补录001.lean#L1706) · [第 27 条 · 赔偿和致损归属核对](条文补录13701.lean#L335) · [第 28 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 29 条 · 处分对象及认定核对](条文补录13701.lean#L353) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 31 条 · 何时开始施行](条文补录14201.lean#L342) |
| [贵阳市捐献遗体和角膜办法](原文/贵阳市捐献遗体和角膜办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642) | 17 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 无偿办理](条文补录1201.lean#L234) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L87) · [第 4 条 · 直接负责事项](条文补录801.lean#L266) · [第 5 条 · 分项义务](条文补录301.lean#L1288) · [第 6 条 · 社会公开](条文补录1201.lean#L247) · [第 7 条 · 分项义务](条文补录301.lean#L1307) · [第 8 条 · 义务和禁令分句分别核对](条文补录10301.lean#L92) · [第 9 条 · 阶段义务](条文补录501.lean#L275) · [10](贵阳市捐献遗体和角膜办法.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L1009) · [第 12 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 14 条 · 罚款区间](数值规则.lean#L393) · [第 15 条 · 罚款区间](条文补录001.lean#L1953) · [第 16 条 · 处分对象及认定核对](条文补录13701.lean#L389) · [第 17 条 · 何时开始施行](条文补录14201.lean#L370) |
| [贵阳市推进全民健身规定](原文/贵阳市推进全民健身规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 义务](行为规范001.lean#L1016) · [第 3 条 · 期限余量](数值规则.lean#L406) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 6 条 · 并列义务](条文补录401.lean#L626) · [第 7 条 · 办理管理主体](条文补录2201.lean#L259) · [第 8 条 · 分项义务](条文补录301.lean#L1327) · [第 9 条 · 数量下限](条文补录101.lean#L272) · [第 10 条 · 分项义务](条文补录301.lean#L1350) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [12](贵阳市推进全民健身规定.lean#L11) · [第 13 条 · 许可条件与方式](条文补录2101.lean#L129) · [第 14 条 · 义务](行为规范001.lean#L1020) · [第 15 条 · 义务](行为规范001.lean#L1024) · [第 16 条 · 义务](行为规范001.lean#L1028) · [第 17 条 · 何时开始施行](条文补录14201.lean#L384) |
| [贵阳市政府数据共享开放条例](原文/贵阳市政府数据共享开放条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2) | 33 | [1](贵阳市政府数据共享开放条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1446) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 直接负责事项](条文补录801.lean#L296) · [第 5 条 · 义务](行为规范001.lean#L1050) · [第 6 条 · 义务](行为规范001.lean#L1054) · [第 7 条 · 鼓励事项](条文补录1501.lean#L180) · [第 8 条 · 普遍禁止](条文补录701.lean#L183) · [第 9 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L1058) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 12 条 · 义务](行为规范001.lean#L1062) · [第 13 条 · 日数余量](条文补录001.lean#L2030) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 15 条 · 期限余量](数值规则.lean#L435) · [第 16 条 · 前件合读与选择办理](条文补录15301.lean#L227) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 19 条 · 义务](行为规范001.lean#L1066) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 21 条 · 日数余量](条文补录001.lean#L2045) · [第 22 条 · 义务](行为规范001.lean#L1070) · [第 23 条 · 义务](行为规范001.lean#L1074) · [第 24 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L1078) · [第 26 条 · 义务](行为规范001.lean#L1082) · [第 27 条 · 义务](行为规范001.lean#L1086) · [第 28 条 · 周期办理](条文补录1201.lean#L286) · [第 29 条 · 并列义务](条文补录401.lean#L665) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L81) · [31](贵阳市政府数据共享开放条例.lean#L25) · [第 32 条 · 可选参照与事项核对](条文补录8501.lean#L123) · [第 33 条 · 何时开始施行](条文补录14201.lean#L426) |
| [贵阳市消防条例](原文/贵阳市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [3](贵阳市消防条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L356) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 6 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 7 条 · 分项义务](条文补录301.lean#L1584) · [第 8 条 · 直接负责事项](条文补录801.lean#L371) · [第 9 条 · 分项义务](条文补录301.lean#L1610) · [第 10 条 · 分项义务](条文补录301.lean#L1631) · [第 11 条 · 分项义务](条文补录301.lean#L1652) · [12](贵阳市消防条例.lean#L24) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 14 条 · 分项义务](条文补录301.lean#L1671) · [第 15 条 · 分项义务](条文补录301.lean#L1690) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 17 条 · 标准规范核对](条文补录1401.lean#L208) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 19 条 · 条件下的两项禁止](条文补录601.lean#L417) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [21](贵阳市消防条例.lean#L43) · [22](贵阳市消防条例.lean#L65) · [第 23 条 · 期限余量](数值规则.lean#L518) · [第 24 条 · 任一情形](条文补录001.lean#L2213) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 26 条 · 任一情形](条文补录001.lean#L2230) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L208) · [29](贵阳市消防条例.lean#L82) · [第 30 条 · 义务](行为规范002.lean#L274) · [第 31 条 · 义务](行为规范002.lean#L278) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [第 33 条 · 立即办理](条文补录1201.lean#L377) · [第 34 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 35 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L48) · [第 36 条 · 罚款区间](条文补录001.lean#L2247) · [第 37 条 · 任一情形](条文补录001.lean#L2260) · [第 38 条 · 罚款区间](条文补录001.lean#L2277) · [第 39 条 · 罚款区间](条文补录001.lean#L2290) · [第 40 条 · 罚款区间](条文补录001.lean#L2303) · [第 41 条 · 罚款区间](条文补录001.lean#L2316) · [第 42 条 · 罚款区间](条文补录001.lean#L2329) · [43](贵阳市消防条例.lean#L105) · [第 44 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [45](贵阳市消防条例.lean#L118) · [46](贵阳市消防条例.lean#L131) · [第 47 条 · 何时开始施行](条文补录14401.lean#L31) |
| [贵阳市烟花爆竹安全管理办法](原文/贵阳市烟花爆竹安全管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d1f6a379a1) | 27 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L1749) · [第 3 条 · 县级以上职责](条文补录701.lean#L222) · [第 4 条 · 直接负责事项](条文补录801.lean#L401) · [5](贵阳市烟花爆竹安全管理办法.lean#L11) · [第 6 条 · 条件义务](条文补录401.lean#L782) · [7](贵阳市烟花爆竹安全管理办法.lean#L32) · [8](贵阳市烟花爆竹安全管理办法.lean#L51) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L403) · [第 10 条 · 分项义务](条文补录301.lean#L1765) · [11](贵阳市烟花爆竹安全管理办法.lean#L69) · [第 12 条 · 条件义务](条文补录401.lean#L795) · [13](贵阳市烟花爆竹安全管理办法.lean#L80) · [14](贵阳市烟花爆竹安全管理办法.lean#L95) · [第 15 条 · 分项义务](条文补录301.lean#L1786) · [第 16 条 · 分项义务](条文补录301.lean#L1806) · [第 17 条 · 罚款区间](条文补录001.lean#L2407) · [第 18 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 19 条 · 罚款区间](条文补录001.lean#L2420) · [第 20 条 · 罚款区间](条文补录001.lean#L2434) · [第 21 条 · 罚款区间](条文补录001.lean#L2447) · [第 22 条 · 罚款区间](条文补录001.lean#L2460) · [第 23 条 · 罚款区间](数值规则.lean#L545) · [第 24 条 · 罚款区间](条文补录001.lean#L2473) · [第 25 条 · 条件义务](条文补录401.lean#L808) · [26](贵阳市烟花爆竹安全管理办法.lean#L115) · [第 27 条 · 何时开始施行](条文补录14401.lean#L45) |
| [贵阳市物业管理规定](原文/贵阳市物业管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020) | 19 | [1](贵阳市物业管理规定.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 直接负责事项](条文补录801.lean#L416) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 6 条 · 义务](行为规范002.lean#L335) · [第 7 条 · 组织实施主体](条文补录2201.lean#L324) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L284) · [第 9 条 · 可选行为及其限定核对](条文补录7601.lean#L300) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 11 条 · 期限余量](数值规则.lean#L571) · [第 12 条 · 通知告知要求](条文补录2401.lean#L141) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L354) · [第 14 条 · 阶段禁止](条文补录501.lean#L353) · [第 15 条 · 分句条件禁止](条文补录601.lean#L430) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 18 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 19 条 · 何时开始施行](条文补录14201.lean#L524) |
| [贵阳市环城林带建设保护办法](原文/贵阳市环城林带建设保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 3 条 · 公告发布主体](条文补录2201.lean#L337) · [第 4 条 · 直接负责事项](条文补录801.lean#L431) · [第 5 条 · 义务](行为规范002.lean#L342) · [第 6 条 · 鼓励事项](条文补录1501.lean#L236) · [第 7 条 · 条件义务](条文补录401.lean#L860) · [第 8 条 · 普遍禁止](条文补录701.lean#L235) · [第 9 条 · 条件许可行为](条文补录901.lean#L168) · [第 10 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L66) · [第 11 条 · 可选办理方式](条文补录3101.lean#L194) · [第 12 条 · 行动优先性核对](条文补录2501.lean#L143) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 14 条 · 义务](行为规范002.lean#L346) · [第 15 条 · 及时办理](条文补录1201.lean#L416) · [16](贵阳市环城林带建设保护办法.lean#L11) · [第 17 条 · 禁止行为](条文补录002.lean#L45) · [第 18 条 · 处理依据转引核对](条文补录13701.lean#L515) · [第 19 条 · 何时开始施行](条文补录14201.lean#L538) |
| [贵阳市生态公益林补偿办法](原文/贵阳市生态公益林补偿办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [3](贵阳市生态公益林补偿办法.lean#L11) · [第 4 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 义务](行为规范001.lean#L127) · [第 7 条 · 义务](行为规范001.lean#L131) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 9 条 · 清单义务适用](条文补录2001.lean#L237) · [第 10 条 · 制定编制主体](条文补录2201.lean#L350) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 12 条 · 普遍禁止](条文补录701.lean#L248) · [第 13 条 · 义务](行为规范001.lean#L135) · [第 14 条 · 加强工作](条文补录1701.lean#L51) · [第 15 条 · 处分对象及认定核对](条文补录13701.lean#L533) · [第 16 条 · 处分对象及认定核对](条文补录13701.lean#L551) · [第 17 条 · 何时开始施行](条文补录14201.lean#L552) |
| [贵阳市社区戒毒康复条例](原文/贵阳市社区戒毒康复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e) | 50 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 地域和事项](条文补录301.lean#L1883) · [3](贵阳市社区戒毒康复条例.lean#L11) · [第 4 条 · 义务](行为规范002.lean#L353) · [第 5 条 · 并列义务](条文补录401.lean#L873) · [第 6 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 7 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 8 条 · 分项义务](条文补录301.lean#L1901) · [第 9 条 · 分项义务](条文补录301.lean#L1922) · [第 10 条 · 分项义务](条文补录301.lean#L1943) · [第 11 条 · 分项义务](条文补录301.lean#L1962) · [第 12 条 · 分项义务](条文补录301.lean#L1980) · [第 13 条 · 分项义务](条文补录301.lean#L1998) · [第 14 条 · 并列两项任务](条文补录1101.lean#L182) · [第 15 条 · 义务](行为规范002.lean#L357) · [第 16 条 · 义务](行为规范002.lean#L361) · [17](贵阳市社区戒毒康复条例.lean#L26) · [第 18 条 · 组织职责核对](条文补录2801.lean#L169) · [第 19 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 20 条 · 结合因素核对](条文补录3801.lean#L152) · [第 21 条 · 及时办理](条文补录1201.lean#L455) · [第 22 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 23 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L443) · [第 25 条 · 日数余量](条文补录002.lean#L68) · [第 26 条 · 分句条件义务](条文补录601.lean#L456) · [第 27 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 28 条 · 分句条件义务](条文补录601.lean#L469) · [第 29 条 · 日数余量](条文补录002.lean#L81) · [第 30 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 31 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 32 条 · 及时办理](条文补录1201.lean#L468) · [第 33 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 35 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 36 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 37 条 · 期限余量](数值规则.lean#L586) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 39 条 · 完整引文语境下的选择办理](条文补录17801.lean#L47) · [第 40 条 · 义务](行为规范002.lean#L365) · [第 41 条 · 县级以上职责](条文补录701.lean#L300) · [第 42 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 46 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 47 条 · 义务](行为规范002.lean#L369) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 49 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L113) · [第 50 条 · 何时开始施行](条文补录14401.lean#L59) |
| [贵阳市禁止选择性终止妊娠规定](原文/贵阳市禁止选择性终止妊娠规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93) | 18 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 3 条 · 直接负责事项](条文补录801.lean#L476) · [第 4 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 5 条 · 适用语境与禁止行为](条文补录13801.lean#L45) · [第 6 条 · 禁止行为](条文补录002.lean#L95) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [8](贵阳市禁止选择性终止妊娠规定.lean#L11) · [9](贵阳市禁止选择性终止妊娠规定.lean#L24) · [第 10 条 · 前件与履行记录](条文补录10701.lean#L390) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 12 条 · 罚款区间](数值规则.lean#L602) · [第 13 条 · 罚款区间](条文补录002.lean#L112) · [第 14 条 · 同版引条前件](条文补录10201.lean#L48) · [第 15 条 · 处分对象及认定核对](条文补录13701.lean#L587) · [第 16 条 · 明列前提下的处分对象及认定核对](条文补录17101.lean#L11) · [第 17 条 · 本项后果与明列前提下的处分对象及认定核对](条文补录19301.lean#L10) · [第 18 条 · 何时开始施行](条文补录14201.lean#L580) |
| [贵阳市绿化条例](原文/贵阳市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和事项](条文补录302.lean#L62) · [第 3 条 · 县级以上职责](条文补录701.lean#L339) · [第 4 条 · 直接负责事项](条文补录801.lean#L536) · [第 5 条 · 义务](行为规范002.lean#L585) · [第 6 条 · 鼓励事项](条文补录1501.lean#L348) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 9 条 · 制定编制主体](条文补录2201.lean#L389) · [10](贵阳市绿化条例.lean#L11) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 14 条 · 加强工作](条文补录1701.lean#L64) · [第 15 条 · 分项义务](条文补录302.lean#L80) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 17 条 · 并列行为核对](条文补录2301.lean#L180) · [第 18 条 · 通知告知要求](条文补录2401.lean#L154) · [第 19 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 20 条 · 条件义务](条文补录401.lean#L886) · [第 21 条 · 义务](行为规范002.lean#L589) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L335) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 24 条 · 禁止行为](条文补录002.lean#L204) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L260) · [第 26 条 · 分句条件义务](条文补录601.lean#L482) · [第 27 条 · 期限余量](数值规则.lean#L632) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 29 条 · 义务](行为规范002.lean#L593) · [第 30 条 · 并列三项任务](条文补录1101.lean#L195) · [第 31 条 · 县级以上职责](条文补录701.lean#L352) · [第 32 条 · 条件许可行为](条文补录901.lean#L181) · [第 33 条 · 罚款区间](条文补录002.lean#L222) · [第 34 条 · 罚款区间](条文补录002.lean#L237) · [第 35 条 · 倍数罚款](条文补录101.lean#L332) · [第 36 条 · 处罚条件及认定核对](条文补录13701.lean#L623) · [第 37 条 · 处分对象及认定核对](条文补录13701.lean#L641) · [第 38 条 · 何时开始施行](条文补录14201.lean#L622) |
| [贵阳市青岩古镇保护条例](原文/贵阳市青岩古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 3 条 · 并列原则核对](条文补录1401.lean#L273) · [第 4 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 5 条 · 并列义务](条文补录401.lean#L990) · [第 6 条 · 分项义务](条文补录302.lean#L187) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 9 条 · 村居委员会职责](条文补录701.lean#L391) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 11 条 · 日数余量](条文补录002.lean#L497) · [第 12 条 · 会同职责核对](条文补录2801.lean#L260) · [第 13 条 · 期限余量](数值规则.lean#L699) · [第 14 条 · 日数余量](条文补录002.lean#L511) · [第 15 条 · 义务](行为规范002.lean#L720) · [第 16 条 · 日数余量](条文补录002.lean#L526) · [第 17 条 · 日数余量](条文补录002.lean#L546) · [第 18 条 · 条件义务](条文补录401.lean#L1003) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 20 条 · 规划方案核对](条文补录1401.lean#L286) · [第 21 条 · 义务](行为规范002.lean#L724) · [第 22 条 · 并列行为核对](条文补录2301.lean#L222) · [第 23 条 · 单独分句中的履行义务](条文补录16401.lean#L119) · [第 24 条 · 禁止行为](条文补录002.lean#L560) · [第 25 条 · 禁止行为](条文补录002.lean#L575) · [第 26 条 · 制定文件](条文补录1601.lean#L272) · [第 27 条 · 指定单位办理及其前提](条文补录23601.lean#L10) · [第 28 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [29](贵阳市青岩古镇保护条例.lean#L11) · [第 30 条 · 义务](行为规范002.lean#L728) · [第 31 条 · 规定要求核对](条文补录1401.lean#L299) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 34 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 35 条 · 罚款区间](条文补录002.lean#L593) · [第 36 条 · 罚款区间](条文补录002.lean#L606) · [第 37 条 · 罚款区间](条文补录002.lean#L619) · [第 38 条 · 罚款区间](条文补录002.lean#L632) · [第 39 条 · 罚款区间](条文补录002.lean#L647) · [第 40 条 · 罚款区间](条文补录002.lean#L664) · [第 41 条 · 罚款区间](条文补录002.lean#L677) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 43 条 · 赔偿和致损归属核对](条文补录13701.lean#L713) · [第 44 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L25) · [第 45 条 · 何时开始施行](条文补录14201.lean#L650) |
| [贵阳综合保税区管理条例](原文/贵阳综合保税区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 4 条 · 条件下的两项义务](条文补录601.lean#L560) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 7 条 · 分项义务](条文补录302.lean#L226) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 9 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 10 条 · 义务](行为规范001.lean#L232) · [第 11 条 · 义务](行为规范001.lean#L236) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L207) · [第 14 条 · 规定要求核对](条文补录1401.lean#L312) · [第 15 条 · 选择分支的明文例外](条文补录11501.lean#L12) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L208) · [第 17 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L362) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L285) · [20](贵阳综合保税区管理条例.lean#L11) · [21](贵阳综合保税区管理条例.lean#L21) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L462) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L352) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 25 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 26 条 · 条件义务](条文补录401.lean#L1016) · [第 27 条 · 并列行为核对](条文补录2301.lean#L236) · [第 28 条 · 及时办理](条文补录1201.lean#L520) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 30 条 · 条件许可行为](条文补录901.lean#L207) · [第 31 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L147) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 33 条 · 何时开始施行](条文补录14201.lean#L678) |
| [贵阳市产业工人队伍服务促进条例](原文/贵阳市产业工人队伍服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L243) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L247) · [第 7 条 · 义务](行为规范001.lean#L251) · [第 8 条 · 义务](行为规范001.lean#L255) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 11 条 · 逐年办理](条文补录1201.lean#L13) · [第 12 条 · 义务](行为规范001.lean#L259) · [第 13 条 · 义务](行为规范001.lean#L263) · [第 14 条 · 支持事项](条文补录1501.lean#L26) · [第 15 条 · 条件义务](条文补录401.lean#L15) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 18 条 · 义务](行为规范001.lean#L267) · [第 19 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 20 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L271) · [第 22 条 · 义务](行为规范001.lean#L275) · [第 23 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 24 条 · 何时开始施行](条文补录001.lean#L14) |
| [贵阳市人民代表大会常务委员会讨论决定重大事项规定](原文/贵阳市人民代表大会常务委员会讨论决定重大事项规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录14802.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 5 条 · 条件义务](条文补录401.lean#L28) · [第 6 条 · 可选行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 禁止事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 按项核对可选方式](条文补录9301.lean#L29) · [第 9 条 · 决定审批主体](条文补录2201.lean#L12) · [第 10 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 11 条 · 期限余量](数值规则.lean#L11) · [第 12 条 · 可选办理方式](条文补录3101.lean#L12) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 14 条 · 工作日数余量](条文补录001.lean#L27) · [第 15 条 · 书面办理要求核对](条文补录5801.lean#L10) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 17 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 19 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 20 条 · 何时开始施行](条文补录14201.lean#L14) |
| [贵阳市促进旅游业发展办法](原文/贵阳市促进旅游业发展办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661) | 20 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 2 条 · 地域和事项](条文补录301.lean#L146) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 义务](行为规范001.lean#L347) · [第 5 条 · 清单义务适用](条文补录2001.lean#L27) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 7 条 · 义务](行为规范001.lean#L351) · [第 8 条 · 义务](行为规范001.lean#L355) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 10 条 · 规划方案核对](条文补录1401.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L359) · [第 12 条 · 鼓励事项](条文补录1501.lean#L54) · [第 13 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 16 条 · 条件许可行为](条文补录901.lean#L38) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 18 条 · 制定文件](条文补录1601.lean#L12) · [第 19 条 · 任一情形](条文补录001.lean#L168) · [第 20 条 · 何时开始施行](条文补录14201.lean#L56) |
| [贵阳市保护中学小学教育用地规定](原文/贵阳市保护中学小学教育用地规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d122e0797a) | 13 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 分句条件义务](条文补录601.lean#L27) · [第 6 条 · 禁止](行为规范001.lean#L12) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 8 条 · 阶段义务](条文补录501.lean#L28) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 10 条 · 并列义务](条文补录401.lean#L67) · [第 11 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 12 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 13 条 · 何时开始施行](条文补录14201.lean#L70) |
| [贵阳市公园和绿化广场管理办法](原文/贵阳市公园和绿化广场管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85) | 29 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 2 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 3 条 · 地域和事项](条文补录301.lean#L225) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 5 条 · 义务](行为规范001.lean#L389) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 义务](行为规范001.lean#L393) · [第 8 条 · 义务](行为规范001.lean#L397) · [第 9 条 · 清单义务适用](条文补录2001.lean#L41) · [第 10 条 · 周期办理](条文补录1201.lean#L52) · [第 11 条 · 社会公开](条文补录1201.lean#L65) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 13 条 · 公示公开要求](条文补录2401.lean#L11) · [第 14 条 · 分项义务](条文补录301.lean#L241) · [第 15 条 · 清单义务适用](条文补录2001.lean#L55) · [第 16 条 · 规划方案核对](条文补录1401.lean#L39) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 分项禁止](条文补录301.lean#L262) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 20 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 21 条 · 罚款区间](条文补录001.lean#L317) · [第 22 条 · 罚款区间](条文补录001.lean#L330) · [第 23 条 · 罚款区间](数值规则.lean#L65) · [第 24 条 · 罚款区间](条文补录001.lean#L344) · [第 25 条 · 罚款区间](条文补录001.lean#L357) · [第 26 条 · 罚款区间](条文补录001.lean#L370) · [第 27 条 · 处分对象及认定核对](条文补录13701.lean#L65) · [第 28 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 29 条 · 何时开始施行](条文补录14201.lean#L87) |
| [贵阳市农村村民住宅建设管理条例](原文/贵阳市农村村民住宅建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L286) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 并列四项任务](条文补录1101.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 并列两项任务](条文补录1101.lean#L39) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L26) · [第 9 条 · 规划方案核对](条文补录1401.lean#L65) · [第 10 条 · 分项义务](条文补录301.lean#L303) · [第 11 条 · 办理管理主体](条文补录2201.lean#L64) · [第 12 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 13 条 · 分项义务](条文补录301.lean#L325) · [第 14 条 · 工作日数余量](条文补录001.lean#L386) · [第 15 条 · 工作日数余量](条文补录001.lean#L400) · [第 16 条 · 任一情形](条文补录001.lean#L417) · [第 17 条 · 分句条件义务](条文补录601.lean#L53) · [第 18 条 · 日数余量](条文补录001.lean#L438) · [第 19 条 · 数量上限](条文补录101.lean#L53) · [第 20 条 · 期限余量](数值规则.lean#L92) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 22 条 · 义务](行为规范001.lean#L435) · [第 23 条 · 日数余量](条文补录001.lean#L452) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 25 条 · 可选行为及其限定核对](条文补录7601.lean#L44) · [第 26 条 · 义务](行为规范001.lean#L439) · [第 27 条 · 义务](行为规范001.lean#L443) · [第 28 条 · 义务](行为规范001.lean#L447) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 30 条 · 处分对象及认定核对](条文补录13701.lean#L101) · [第 31 条 · 法律法规转致](条文补录1001.lean#L52) · [第 32 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 33 条 · 何时开始施行](条文补录001.lean#L466) |
| [贵阳市南明河保护规定](原文/贵阳市南明河保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 4 条 · 分项义务](条文补录301.lean#L415) · [第 5 条 · 分项义务](条文补录301.lean#L435) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 义务](行为规范001.lean#L519) · [第 8 条 · 义务](行为规范001.lean#L523) · [第 9 条 · 义务](行为规范001.lean#L527) · [第 10 条 · 义务](行为规范001.lean#L531) · [第 11 条 · 义务](行为规范001.lean#L535) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 13 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 14 条 · 并列行为核对](条文补录2301.lean#L54) · [第 15 条 · 义务](行为规范001.lean#L539) · [第 16 条 · 义务](行为规范001.lean#L543) · [第 17 条 · 义务](行为规范001.lean#L547) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 19 条 · 条件义务](条文补录401.lean#L106) · [第 20 条 · 义务](行为规范001.lean#L551) · [第 21 条 · 义务](行为规范001.lean#L555) · [第 22 条 · 分项禁止](条文补录301.lean#L453) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 25 条 · 义务](行为规范001.lean#L559) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 27 条 · 县级以上职责](条文补录701.lean#L92) · [第 28 条 · 阶段义务](条文补录501.lean#L106) · [第 29 条 · 义务](行为规范001.lean#L563) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 31 条 · 义务](行为规范001.lean#L567) · [第 32 条 · 罚款区间](数值规则.lean#L146) · [第 33 条 · 罚款区间](条文补录001.lean#L646) · [第 34 条 · 法律法规转致](条文补录1001.lean#L91) · [第 35 条 · 何时开始施行](条文补录14201.lean#L143) |
| [贵阳市城乡规划条例](原文/贵阳市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2) | 46 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 清单义务适用](条文补录2001.lean#L125) · [第 4 条 · 协同职责核对](条文补录2801.lean#L104) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 6 条 · 普遍义务](条文补录701.lean#L105) · [第 7 条 · 义务](行为规范001.lean#L574) · [第 8 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 9 条 · 组织实施主体](条文补录2201.lean#L142) · [第 10 条 · 制定编制主体](条文补录2201.lean#L155) · [第 11 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 12 条 · 组织实施主体](条文补录2201.lean#L168) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 14 条 · 条件义务](条文补录401.lean#L223) · [第 15 条 · 条件义务](条文补录401.lean#L236) · [第 16 条 · 择一事由的触发](条文补录12801.lean#L131) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 18 条 · 义务](行为规范001.lean#L578) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 20 条 · 并列原则核对](条文补录1401.lean#L78) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 23 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 24 条 · 分项义务](条文补录301.lean#L536) · [第 25 条 · 事后履责分支核对](条文补录3701.lean#L40) · [第 26 条 · 规划方案核对](条文补录1401.lean#L91) · [第 27 条 · 清单义务适用](条文补录2001.lean#L139) · [第 28 条 · 报告报送要求](条文补录2401.lean#L63) · [第 29 条 · 期限余量](数值规则.lean#L175) · [第 30 条 · 阶段义务](条文补录501.lean#L145) · [第 31 条 · 条件义务](条文补录401.lean#L249) · [第 32 条 · 条件下的义务与禁止](条文补录601.lean#L157) · [第 33 条 · 条件义务](条文补录401.lean#L262) · [第 34 条 · 并列两项任务](条文补录1101.lean#L52) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 36 条 · 条件义务](条文补录401.lean#L275) · [第 37 条 · 日数余量](条文补录001.lean#L690) · [第 38 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 39 条 · 日数余量](条文补录001.lean#L704) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 41 条 · 罚款区间](条文补录001.lean#L718) · [第 42 条 · 责令事项核对](条文补录2601.lean#L40) · [第 43 条 · 数量下限](条文补录101.lean#L157) · [第 44 条 · 处理依据转引核对](条文补录13701.lean#L155) · [第 45 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 46 条 · 何时开始施行](条文补录14201.lean#L171) |
| [贵阳市城市供水用水规定](原文/贵阳市城市供水用水规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d3100b7166) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L585) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 7 条 · 义务](行为规范001.lean#L589) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 9 条 · 条件义务](条文补录401.lean#L288) · [第 10 条 · 提前量](条文补录101.lean#L168) · [第 11 条 · 分项义务](条文补录301.lean#L558) · [第 12 条 · 登记备案要求](条文补录2401.lean#L76) · [第 13 条 · 义务](行为规范001.lean#L593) · [第 14 条 · 禁止行为](条文补录001.lean#L731) · [第 15 条 · 阶段义务](条文补录501.lean#L158) · [第 16 条 · 期限余量](数值规则.lean#L189) · [第 17 条 · 办理管理主体](条文补录2201.lean#L181) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 20 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 21 条 · 分项禁止](条文补录301.lean#L577) · [第 22 条 · 罚款区间](条文补录001.lean#L750) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 24 条 · 罚款区间](条文补录001.lean#L769) · [第 25 条 · 罚款区间](条文补录001.lean#L785) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 27 条 · 任一情形](条文补录001.lean#L805) · [第 28 条 · 何时开始施行](条文补录14201.lean#L185) |
| [贵阳市城市公共客运管理条例](原文/贵阳市城市公共客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 6 条 · 义务](行为规范001.lean#L600) · [第 7 条 · 行动优先性核对](条文补录2501.lean#L52) · [第 8 条 · 分句条件义务](条文补录601.lean#L170) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 10 条 · 依规办理核对](条文补录3801.lean#L40) · [第 11 条 · 义务](行为规范001.lean#L604) · [第 12 条 · 分项义务](条文补录301.lean#L600) · [第 13 条 · 义务](行为规范001.lean#L608) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 15 条 · 分项义务](条文补录301.lean#L621) · [第 16 条 · 分项义务](条文补录301.lean#L644) · [第 17 条 · 分项义务](条文补录301.lean#L665) · [第 18 条 · 任一情形](条文补录001.lean#L822) · [第 19 条 · 任一情形](条文补录001.lean#L840) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 21 条 · 期限余量](数值规则.lean#L202) · [第 22 条 · 周期办理](条文补录1201.lean#L117) · [第 23 条 · 义务](行为规范001.lean#L612) · [第 24 条 · 清单禁止适用](条文补录2001.lean#L153) · [第 25 条 · 清单禁止适用](条文补录2001.lean#L167) · [第 26 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 27 条 · 处分对象及认定核对](条文补录13701.lean#L173) · [第 28 条 · 倍数罚款](条文补录101.lean#L188) · [第 29 条 · 罚款区间](条文补录001.lean#L858) · [第 30 条 · 罚款区间](条文补录001.lean#L872) · [第 31 条 · 罚款区间](条文补录001.lean#L885) · [第 32 条 · 罚款区间](条文补录001.lean#L899) · [第 33 条 · 罚款区间](条文补录001.lean#L912) · [第 34 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 35 条 · 何时开始施行](条文补录14201.lean#L199) |
| [贵阳市城市轨道交通条例](原文/贵阳市城市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L748) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L661) · [第 6 条 · 明示办理依据和办理记录](条文补录10901.lean#L97) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 9 条 · 并列两项任务](条文补录1101.lean#L65) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 11 条 · 分句条件义务](条文补录601.lean#L196) · [第 12 条 · 义务](行为规范001.lean#L665) · [第 13 条 · 义务](行为规范001.lean#L669) · [第 14 条 · 义务](行为规范001.lean#L673) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 18 条 · 条件许可行为](条文补录901.lean#L129) · [第 19 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 20 条 · 会同分工核对](条文补录4401.lean#L12) · [第 21 条 · 前件合读与禁止行为](条文补录15301.lean#L137) · [第 22 条 · 分项义务](条文补录301.lean#L764) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 25 条 · 分项禁止](条文补录301.lean#L781) · [第 26 条 · 分项义务](条文补录301.lean#L811) · [第 27 条 · 义务](行为规范001.lean#L677) · [第 28 条 · 义务](行为规范001.lean#L681) · [第 29 条 · 义务](行为规范001.lean#L685) · [第 30 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 31 条 · 义务](行为规范001.lean#L689) · [第 32 条 · 义务与禁止](条文补录601.lean#L235) · [第 33 条 · 分句条件义务](条文补录601.lean#L248) · [第 34 条 · 条件义务](条文补录401.lean#L340) · [第 35 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 36 条 · 及时办理](条文补录1201.lean#L130) · [第 37 条 · 期限余量](数值规则.lean#L255) · [第 38 条 · 报请批准或通过与结果记录](条文补录14807.lean#L13) · [第 39 条 · 组织实施主体](条文补录2201.lean#L207) · [第 40 条 · 行动优先性核对](条文补录2501.lean#L78) · [第 41 条 · 通过字限定与同案行为核对](条文补录8101.lean#L56) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 43 条 · 并列行为核对](条文补录2301.lean#L82) · [第 44 条 · 制定文件](条文补录1601.lean#L51) · [第 45 条 · 义务](行为规范001.lean#L693) · [第 46 条 · 及时办理](条文补录1201.lean#L143) · [第 47 条 · 及时办理](条文补录1201.lean#L156) · [第 48 条 · 罚款区间](条文补录001.lean#L1066) · [第 49 条 · 罚款区间](条文补录001.lean#L1079) · [第 50 条 · 任一情形](条文补录001.lean#L1093) · [第 51 条 · 处罚条件及认定核对](条文补录13701.lean#L209) · [第 52 条 · 同版引款前件](条文补录10201.lean#L12) · [第 53 条 · 罚款区间](条文补录001.lean#L1110) · [第 54 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L11) · [第 55 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 56 条 · 法律法规转致](条文补录1001.lean#L104) · [第 57 条 · 何时开始施行](条文补录14201.lean#L244) |
| [贵阳市城镇居住区配套养老服务设施建设管理规定](原文/贵阳市城镇居住区配套养老服务设施建设管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee4db93d90b75) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录14802.lean#L25) · [第 3 条 · 分项义务](条文补录301.lean#L984) · [第 4 条 · 义务](行为规范001.lean#L719) · [第 5 条 · 义务](行为规范001.lean#L723) · [第 6 条 · 阶段义务](条文补录501.lean#L197) · [第 7 条 · 条件义务](条文补录401.lean#L353) · [第 8 条 · 分项义务](条文补录301.lean#L1005) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 10 条 · 条件义务](条文补录401.lean#L366) · [第 11 条 · 分句条件义务](条文补录601.lean#L287) · [第 12 条 · 条件义务](条文补录401.lean#L379) · [第 13 条 · 义务](行为规范001.lean#L727) · [第 14 条 · 义务](行为规范001.lean#L731) · [第 15 条 · 何时开始施行](条文补录001.lean#L1293) |
| [贵阳市城镇生活垃圾分类管理条例](原文/贵阳市城镇生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 村居委员会职责](条文补录701.lean#L131) · [第 4 条 · 并列义务](条文补录401.lean#L392) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 6 条 · 主体许可行为](条文补录901.lean#L155) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 8 条 · 义务](行为规范001.lean#L738) · [第 9 条 · 条件义务](条文补录401.lean#L405) · [第 10 条 · 鼓励事项](条文补录1501.lean#L138) · [第 11 条 · 条件义务](条文补录401.lean#L418) · [第 12 条 · 阶段义务](条文补录501.lean#L210) · [第 13 条 · 义务](行为规范001.lean#L742) · [第 14 条 · 结合情形核对](条文补录2701.lean#L64) · [第 15 条 · 加强工作](条文补录1701.lean#L38) · [第 16 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 18 条 · 鼓励事项](条文补录1501.lean#L152) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 21 条 · 义务](行为规范001.lean#L746) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 23 条 · 分项义务](条文补录301.lean#L1028) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 26 条 · 分项义务](条文补录301.lean#L1049) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 29 条 · 条件义务](条文补录401.lean#L431) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 31 条 · 条件义务](条文补录401.lean#L444) · [第 32 条 · 分项义务](条文补录301.lean#L1071) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 34 条 · 条件义务](条文补录401.lean#L457) · [第 35 条 · 义务](行为规范001.lean#L750) · [第 36 条 · 义务](行为规范001.lean#L754) · [第 37 条 · 并列义务](条文补录401.lean#L470) · [第 38 条 · 义务](行为规范001.lean#L758) · [第 39 条 · 并列两项任务](条文补录1101.lean#L91) · [第 40 条 · 阶段义务](条文补录501.lean#L223) · [第 41 条 · 义务](行为规范001.lean#L762) · [第 42 条 · 罚款区间](条文补录001.lean#L1306) · [第 43 条 · 罚款区间](条文补录001.lean#L1320) · [第 44 条 · 罚款区间](数值规则.lean#L282) · [第 45 条 · 罚款区间](条文补录001.lean#L1340) · [第 46 条 · 罚款区间](条文补录001.lean#L1361) · [第 47 条 · 任一情形](条文补录001.lean#L1382) · [第 48 条 · 法律法规转致](条文补录1001.lean#L130) · [第 49 条 · 处分对象及认定核对](条文补录13701.lean#L245) · [第 50 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 51 条 · 何时开始施行](条文补录14201.lean#L272) |
| [贵阳市大气污染防治办法](原文/贵阳市大气污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L1094) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 4 条 · 县级以上职责](条文补录701.lean#L157) · [第 5 条 · 义务](行为规范001.lean#L832) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 7 条 · 义务](行为规范001.lean#L836) · [第 8 条 · 义务](行为规范001.lean#L840) · [第 9 条 · 义务](行为规范001.lean#L844) · [第 10 条 · 义务](行为规范001.lean#L848) · [第 11 条 · 义务](行为规范001.lean#L852) · [第 12 条 · 并列公开核对](条文补录2301.lean#L96) · [第 13 条 · 义务](行为规范001.lean#L856) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 15 条 · 并列行为核对](条文补录2301.lean#L110) · [第 16 条 · 义务](行为规范001.lean#L860) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 18 条 · 义务](行为规范001.lean#L864) · [第 19 条 · 义务](行为规范001.lean#L868) · [第 20 条 · 义务](行为规范001.lean#L872) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 22 条 · 数量下限](条文补录101.lean#L202) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 24 条 · 分项义务](条文补录301.lean#L1110) · [第 25 条 · 分项义务](条文补录301.lean#L1128) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 27 条 · 义务](行为规范001.lean#L876) · [第 28 条 · 标准规范核对](条文补录1401.lean#L104) · [第 29 条 · 标准规范核对](条文补录1401.lean#L117) · [第 30 条 · 义务限定核对·原则要求](条文补录10001.lean#L75) · [第 31 条 · 禁止行为与对象同案核对](条文补录7601.lean#L188) · [第 32 条 · 通知告知要求](条文补录2401.lean#L102) · [第 33 条 · 分项义务](条文补录301.lean#L1152) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 35 条 · 罚款区间](数值规则.lean#L308) · [第 36 条 · 任一情形](条文补录001.lean#L1397) · [第 37 条 · 罚款区间](条文补录001.lean#L1412) · [第 38 条 · 罚款区间](条文补录001.lean#L1428) · [第 39 条 · 责令事项及前提核对](条文补录13701.lean#L263) · [第 40 条 · 任一情形](条文补录001.lean#L1449) · [第 41 条 · 责令事项核对](条文补录2601.lean#L54) · [第 42 条 · 罚款区间](条文补录001.lean#L1464) · [第 43 条 · 罚款区间](条文补录001.lean#L1480) · [第 44 条 · 法律法规转致](条文补录1001.lean#L143) · [第 45 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 46 条 · 何时开始施行](条文补录14201.lean#L300) |
| [贵阳市建设生态文明城市条例](原文/贵阳市建设生态文明城市条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 5 条 · 分项义务](条文补录301.lean#L1250) · [第 6 条 · 直接负责事项](条文补录801.lean#L236) · [第 7 条 · 并列两项任务](条文补录1101.lean#L130) · [第 8 条 · 义务](行为规范001.lean#L944) · [第 9 条 · 明确事项核对](条文补录3001.lean#L51) · [第 10 条 · 义务](行为规范001.lean#L948) · [第 11 条 · 明确事项核对](条文补录3001.lean#L64) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 13 条 · 义务](行为规范001.lean#L952) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 17 条 · 义务和义务分句分别核对](条文补录10301.lean#L76) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 20 条 · 义务](行为规范001.lean#L956) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 23 条 · 禁止行为](条文补录001.lean#L1719) · [第 24 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L114) · [第 25 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 26 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 27 条 · 义务](行为规范001.lean#L960) · [第 28 条 · 制定编制主体](条文补录2201.lean#L220) · [第 29 条 · 可选办理方式](条文补录3101.lean#L152) · [第 30 条 · 制定编制主体](条文补录2201.lean#L233) · [第 31 条 · 义务](行为规范001.lean#L964) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 34 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 35 条 · 并列两项任务](条文补录1101.lean#L143) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 37 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 38 条 · 义务](行为规范001.lean#L968) · [第 39 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 40 条 · 及时办理](条文补录1201.lean#L221) · [第 41 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 42 条 · 任一情形](条文补录001.lean#L1740) · [第 43 条 · 罚款区间](条文补录001.lean#L1762) · [第 44 条 · 完整前件与可选分支](条文补录13201.lean#L45) · [第 45 条 · 罚款区间](条文补录001.lean#L1783) · [第 46 条 · 罚款区间](数值规则.lean#L365) · [第 47 条 · 特定区域内外与界线核定](条文补录31601.lean#L8) · [第 48 条 · 何时开始施行](条文补录14201.lean#L356) |
| [贵阳市志愿服务保障规定](原文/贵阳市志愿服务保障规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf2835796cbe) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L1272) · [第 3 条 · 义务](行为规范001.lean#L975) · [第 4 条 · 义务](行为规范001.lean#L979) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 7 条 · 义务](行为规范001.lean#L983) · [第 8 条 · 义务](行为规范001.lean#L987) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 11 条 · 并列行为核对](条文补录2301.lean#L138) · [第 12 条 · 任一情形](条文补录001.lean#L1798) · [第 13 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 14 条 · 分句条件义务](条文补录601.lean#L352) · [第 15 条 · 前件和对应事项之同时办理](条文补录19501.lean#L80) · [第 16 条 · 义务](行为规范001.lean#L991) · [第 17 条 · 条件禁止](条文补录401.lean#L574) · [第 18 条 · 何时开始施行](条文补录001.lean#L1818) |
| [贵阳市房屋专项维修资金管理条例](原文/贵阳市房屋专项维修资金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L251) · [第 5 条 · 办理程度核对](条文补录2501.lean#L104) · [第 6 条 · 按项核对办理规定](条文补录9301.lean#L199) · [第 7 条 · 按项核对办理规定](条文补录9301.lean#L216) · [第 8 条 · 条件义务](条文补录401.lean#L587) · [第 9 条 · 可选行为记录](条文补录9901.lean#L12) · [第 10 条 · 制定编制主体](条文补录2201.lean#L246) · [第 11 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 13 条 · 数量下限](条文补录101.lean#L234) · [第 14 条 · 日数余量](条文补录001.lean#L1831) · [第 15 条 · 任一情形](条文补录001.lean#L1854) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 20 条 · 条件义务](条文补录401.lean#L600) · [第 21 条 · 工作日数余量](条文补录001.lean#L1870) · [第 22 条 · 日数余量](条文补录001.lean#L1891) · [第 23 条 · 任一情形](条文补录001.lean#L1908) · [第 24 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 25 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 26 条 · 期限余量](数值规则.lean#L378) · [第 27 条 · 列举禁令的行为命中](条文补录12801.lean#L148) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 29 条 · 义务](行为规范001.lean#L998) · [第 30 条 · 义务与禁止](条文补录601.lean#L365) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 32 条 · 义务](行为规范001.lean#L1002) · [第 33 条 · 条件义务](条文补录401.lean#L613) · [第 34 条 · 限期指令核对](条文补录2601.lean#L68) · [第 35 条 · 罚款区间](条文补录001.lean#L1927) · [第 36 条 · 倍数罚款](条文补录101.lean#L257) · [第 37 条 · 法律法规转致](条文补录1001.lean#L156) · [第 38 条 · 处分对象及认定核对](条文补录13701.lean#L371) · [第 39 条 · 何时开始施行](条文补录001.lean#L1940) |
| [贵阳市推进文明城市建设规定](原文/贵阳市推进文明城市建设规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L1368) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 5 条 · 分项义务](条文补录301.lean#L1385) · [第 6 条 · 义务](行为规范001.lean#L104) · [第 7 条 · 义务](行为规范001.lean#L108) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 9 条 · 义务](行为规范001.lean#L112) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 11 条 · 明列依据与可选行为核对](条文补录7401.lean#L71) · [第 12 条 · 义务](行为规范001.lean#L116) · [第 13 条 · 县级以上职责](条文补录701.lean#L170) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 15 条 · 义务](行为规范001.lean#L120) · [第 16 条 · 分句条件义务](条文补录601.lean#L378) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 19 条 · 条件授权分支核对](条文补录3701.lean#L124) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 21 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 22 条 · 处分对象及认定核对](条文补录13701.lean#L407) · [第 23 条 · 何时开始施行](条文补录14201.lean#L398) |
| [贵阳市政府投资项目管理条例](原文/贵阳市政府投资项目管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 分项义务](条文补录301.lean#L1406) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 4 条 · 职责分工事项](条文补录801.lean#L281) · [第 5 条 · 分项义务](条文补录301.lean#L1427) · [第 6 条 · 书面方式](条文补录1201.lean#L273) · [第 7 条 · 事后履责分支核对](条文补录3701.lean#L138) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 9 条 · 条件义务](条文补录401.lean#L639) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 11 条 · 决定审批主体](条文补录2201.lean#L272) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 13 条 · 义务](行为规范001.lean#L1035) · [第 14 条 · 义务](行为规范001.lean#L1039) · [第 15 条 · 条件义务](条文补录401.lean#L652) · [第 16 条 · 义务](行为规范001.lean#L1043) · [第 17 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 18 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 20 条 · 日数余量](条文补录001.lean#L1972) · [第 21 条 · 期限余量](数值规则.lean#L422) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 24 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 25 条 · 公示公开要求](条文补录2401.lean#L128) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 27 条 · 任一情形](条文补录001.lean#L1991) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 29 条 · 任一情形](条文补录001.lean#L2009) · [第 30 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 31 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 32 条 · 单独分句中的履行义务](条文补录16401.lean#L83) · [第 33 条 · 何时开始施行](条文补录14201.lean#L412) |
| [贵阳市数字经济促进条例](原文/贵阳市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L1465) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 义务](行为规范002.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 义务](行为规范002.lean#L16) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 8 条 · 义务](行为规范002.lean#L20) · [第 9 条 · 义务](行为规范002.lean#L24) · [第 10 条 · 义务](行为规范002.lean#L28) · [第 11 条 · 义务](行为规范002.lean#L32) · [第 12 条 · 义务](行为规范002.lean#L36) · [第 13 条 · 义务](行为规范002.lean#L40) · [第 14 条 · 义务](行为规范002.lean#L44) · [第 15 条 · 义务](行为规范002.lean#L48) · [第 16 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 19 条 · 并列两项任务](条文补录1101.lean#L156) · [第 20 条 · 义务](行为规范002.lean#L52) · [第 21 条 · 义务](行为规范002.lean#L56) · [第 22 条 · 义务](行为规范002.lean#L60) · [第 23 条 · 义务](行为规范002.lean#L64) · [第 24 条 · 义务](行为规范002.lean#L68) · [第 25 条 · 义务](行为规范002.lean#L72) · [第 26 条 · 义务](行为规范002.lean#L76) · [第 27 条 · 义务](行为规范002.lean#L80) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 29 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 30 条 · 义务](行为规范002.lean#L84) · [第 31 条 · 义务](行为规范002.lean#L88) · [第 32 条 · 义务](行为规范002.lean#L92) · [第 33 条 · 义务](行为规范002.lean#L96) · [第 34 条 · 义务](行为规范002.lean#L100) · [第 35 条 · 义务](行为规范002.lean#L104) · [第 36 条 · 义务](行为规范002.lean#L108) · [第 37 条 · 义务](行为规范002.lean#L112) · [第 38 条 · 义务](行为规范002.lean#L116) · [第 39 条 · 推动职责核对](条文补录2801.lean#L130) · [第 40 条 · 义务](行为规范002.lean#L120) · [第 41 条 · 义务](行为规范002.lean#L124) · [第 42 条 · 义务](行为规范002.lean#L128) · [第 43 条 · 义务](行为规范002.lean#L132) · [第 44 条 · 义务](行为规范002.lean#L136) · [第 45 条 · 义务](行为规范002.lean#L140) · [第 46 条 · 义务](行为规范002.lean#L144) · [第 47 条 · 义务](行为规范002.lean#L148) · [第 48 条 · 义务](行为规范002.lean#L152) · [第 49 条 · 义务](行为规范002.lean#L156) · [50](施行日期.lean#L1) |
| [贵阳市档案管理规定](原文/贵阳市档案管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c) | 18 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 3 条 · 义务](行为规范002.lean#L163) · [第 4 条 · 分项义务](条文补录301.lean#L1482) · [第 5 条 · 清单义务适用](条文补录2001.lean#L209) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 7 条 · 阶段义务](条文补录501.lean#L288) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 9 条 · 期限余量](数值规则.lean#L450) · [第 10 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 11 条 · 及时办理](条文补录1201.lean#L299) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L233) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 14 条 · 签署事项核对](条文补录3001.lean#L77) · [第 15 条 · 分项义务](条文补录301.lean#L1502) · [第 16 条 · 书面方式](条文补录1201.lean#L312) · [第 17 条 · 处罚条件及认定核对](条文补录13701.lean#L425) · [第 18 条 · 何时开始施行](条文补录14201.lean#L440) |
| [贵阳市残疾人保障规定](原文/贵阳市残疾人保障规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 4 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 5 条 · 义务](行为规范002.lean#L170) · [第 6 条 · 义务](行为规范002.lean#L174) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 8 条 · 免费办理](条文补录1201.lean#L325) · [第 9 条 · 并列义务](条文补录401.lean#L678) · [第 10 条 · 分句条件义务](条文补录601.lean#L391) · [第 11 条 · 县级以上职责](条文补录701.lean#L209) · [第 12 条 · 逐年办理](条文补录1201.lean#L338) · [第 13 条 · 义务](行为规范002.lean#L178) · [第 14 条 · 前件合读与选择办理](条文补录15301.lean#L245) · [第 15 条 · 义务](行为规范002.lean#L182) · [第 16 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L28) · [第 17 条 · 并列原则核对](条文补录1401.lean#L195) · [第 18 条 · 条件义务](条文补录401.lean#L691) · [第 19 条 · 征求职责核对](条文补录2801.lean#L143) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 21 条 · 罚款区间](数值规则.lean#L465) · [第 22 条 · 任一情形](条文补录001.lean#L2059) · [第 23 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 24 条 · 何时开始施行](条文补录14201.lean#L454) |
| [贵阳市殡葬管理办法](原文/贵阳市殡葬管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 3 条 · 原则适用核对](条文补录3801.lean#L124) · [第 4 条 · 义务](行为规范002.lean#L189) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 6 条 · 明示办理依据和办理记录](条文补录10901.lean#L114) · [第 7 条 · 明示途径核对](条文补录2701.lean#L142) · [第 8 条 · 义务](行为规范002.lean#L193) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 10 条 · 擅自行为限制](条文补录1301.lean#L182) · [第 11 条 · 决定审批主体](条文补录2201.lean#L285) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L250) · [第 16 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 17 条 · 另有规定例外核对](条文补录8001.lean#L101) · [第 18 条 · 条件义务](条文补录401.lean#L704) · [第 19 条 · 明示条件下不受特定限制](条文补录23201.lean#L8) · [第 20 条 · 数量上限](条文补录101.lean#L285) · [第 21 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 22 条 · 数量上限](条文补录101.lean#L298) · [第 23 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 24 条 · 义务](行为规范002.lean#L197) · [第 25 条 · 义务](行为规范002.lean#L201) · [第 26 条 · 义务](行为规范002.lean#L205) · [第 27 条 · 义务](行为规范002.lean#L209) · [第 28 条 · 制定编制主体](条文补录2201.lean#L298) · [第 29 条 · 限期指令核对](条文补录2601.lean#L82) · [第 30 条 · 罚款区间](条文补录001.lean#L2080) · [第 31 条 · 罚款区间](条文补录001.lean#L2094) · [第 32 条 · 罚款区间](数值规则.lean#L479) · [第 33 条 · 罚款区间](条文补录001.lean#L2108) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 35 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 36 条 · 同版引条前件](条文补录10201.lean#L30) · [第 37 条 · 罚款区间](条文补录001.lean#L2122) · [第 38 条 · 处分对象及认定核对](条文补录13701.lean#L443) · [第 39 条 · 何时开始施行](条文补录14201.lean#L468) |
| [贵阳市民用建筑节能条例](原文/贵阳市民用建筑节能条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 地域和事项](条文补录301.lean#L1523) · [第 3 条 · 直接负责事项](条文补录801.lean#L326) · [第 4 条 · 分项义务](条文补录301.lean#L1541) · [第 5 条 · 义务](行为规范002.lean#L216) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 7 条 · 办理程度核对](条文补录2501.lean#L130) · [第 8 条 · 鼓励事项](条文补录1501.lean#L194) · [第 9 条 · 条件义务](条文补录401.lean#L717) · [第 10 条 · 义务](行为规范002.lean#L220) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 12 条 · 鼓励事项](条文补录1501.lean#L208) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 14 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 15 条 · 周期办理](条文补录1201.lean#L351) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L300) · [第 17 条 · 条件义务](条文补录401.lean#L730) · [第 18 条 · 阶段义务](条文补录501.lean#L301) · [第 19 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 20 条 · 义务](行为规范002.lean#L224) · [第 21 条 · 义务](行为规范002.lean#L228) · [第 22 条 · 义务](行为规范002.lean#L232) · [第 23 条 · 义务](行为规范002.lean#L236) · [第 24 条 · 义务](行为规范002.lean#L240) · [第 25 条 · 义务](行为规范002.lean#L244) · [第 26 条 · 义务](行为规范002.lean#L248) · [第 27 条 · 条件禁止](条文补录401.lean#L743) · [第 28 条 · 义务](行为规范002.lean#L252) · [第 29 条 · 义务](行为规范002.lean#L256) · [第 30 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 31 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 32 条 · 阶段义务](条文补录501.lean#L314) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 34 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 35 条 · 义务](行为规范002.lean#L260) · [第 36 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 39 条 · 任一情形](条文补录001.lean#L2135) · [第 40 条 · 罚款区间](数值规则.lean#L492) · [第 41 条 · 限期指令核对](条文补录2601.lean#L96) · [第 42 条 · 处理依据转引核对](条文补录13701.lean#L461) · [第 43 条 · 分项释义同一对象核对](条文补录9201.lean#L56) · [第 44 条 · 何时开始施行](条文补录14201.lean#L482) |
| [贵阳市水库管理办法](原文/贵阳市水库管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08fae330273) | 28 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L102) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 4 条 · 直接负责事项](条文补录801.lean#L341) · [第 5 条 · 义务](行为规范002.lean#L267) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 8 条 · 条件禁止](条文补录401.lean#L756) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L318) · [第 10 条 · 分项义务](条文补录301.lean#L1563) · [第 11 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L267) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 14 条 · 清单义务适用](条文补录2001.lean#L223) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 16 条 · 条件义务](条文补录401.lean#L769) · [第 17 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 18 条 · 阶段义务](条文补录501.lean#L327) · [第 19 条 · 并列两项任务](条文补录1101.lean#L169) · [第 20 条 · 首项核对明列禁止](条文补录17501.lean#L33) · [第 21 条 · 禁止行为](条文补录001.lean#L2150) · [第 22 条 · 分句条件禁止](条文补录601.lean#L404) · [第 23 条 · 罚款区间](条文补录001.lean#L2168) · [第 24 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 25 条 · 罚款区间](数值规则.lean#L505) · [第 26 条 · 罚款区间](条文补录001.lean#L2181) · [第 27 条 · 罚款区间](条文补录001.lean#L2200) · [第 28 条 · 前件和对应事项之事实前提](条文补录19501.lean#L98) |
| [贵阳市湿地公园保护管理规定](原文/贵阳市湿地公园保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3) | 35 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 2 条 · 地域和事项](条文补录301.lean#L1709) · [第 3 条 · 并列原则核对](条文补录1401.lean#L221) · [第 4 条 · 义务](行为规范002.lean#L285) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 规划方案核对](条文补录1401.lean#L234) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L132) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 10 条 · 义务](行为规范002.lean#L289) · [第 11 条 · 事后履责分支核对](条文补录3701.lean#L152) · [第 12 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 13 条 · 分项义务](条文补录301.lean#L1726) · [第 14 条 · 义务](行为规范002.lean#L293) · [第 15 条 · 可选行为记录](条文补录9901.lean#L31) · [第 16 条 · 决定审批主体](条文补录2201.lean#L311) · [第 17 条 · 并列行为核对](条文补录2301.lean#L152) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 19 条 · 单独分句中的禁止行为](条文补录16401.lean#L101) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 21 条 · 禁止行为](条文补录001.lean#L2342) · [第 22 条 · 及时办理](条文补录1201.lean#L390) · [第 23 条 · 义务](行为规范002.lean#L297) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L221) · [第 25 条 · 明示同意或批准门槛核对](条文补录6901.lean#L25) · [第 26 条 · 必经手续要求](条文补录3501.lean#L41) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 28 条 · 义务](行为规范002.lean#L301) · [第 29 条 · 罚款区间](条文补录001.lean#L2364) · [第 30 条 · 罚款区间](条文补录001.lean#L2380) · [第 31 条 · 罚款区间](条文补录001.lean#L2394) · [第 32 条 · 罚款区间](数值规则.lean#L532) · [第 33 条 · 处罚条件及认定核对](条文补录13701.lean#L479) · [第 34 条 · 履职行为行政处分核对](条文补录3401.lean#L54) · [第 35 条 · 何时开始施行](条文补录14201.lean#L496) |
| [贵阳市燃气管理条例](原文/贵阳市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L1830) · [第 3 条 · 并列原则核对](条文补录1401.lean#L247) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 6 条 · 义务](行为规范002.lean#L308) · [第 7 条 · 规划方案核对](条文补录1401.lean#L260) · [第 8 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 9 条 · 工作日数余量](条文补录001.lean#L2486) · [第 10 条 · 义务](行为规范002.lean#L312) · [第 11 条 · 义务](行为规范002.lean#L316) · [第 12 条 · 首项核对明列禁止](条文补录17501.lean#L54) · [第 13 条 · 阶段义务](条文补录501.lean#L340) · [第 14 条 · 禁止](行为规范002.lean#L320) · [第 15 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 16 条 · 并列义务](条文补录401.lean#L821) · [第 17 条 · 期限余量](数值规则.lean#L558) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L336) · [第 20 条 · 条件义务](条文补录401.lean#L834) · [第 21 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L66) · [第 22 条 · 工作日数余量](条文补录001.lean#L2500) · [第 23 条 · 禁止行为](条文补录001.lean#L2513) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 25 条 · 禁止行为](条文补录001.lean#L2530) · [第 26 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L45) · [第 27 条 · 日数余量](条文补录001.lean#L2549) · [第 28 条 · 条件义务](条文补录401.lean#L847) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 30 条 · 义务](行为规范002.lean#L324) · [第 31 条 · 义务](行为规范002.lean#L328) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 33 条 · 可选办理方式](条文补录3101.lean#L180) · [第 34 条 · 罚款区间](条文补录001.lean#L2563) · [第 35 条 · 罚款上限](条文补录101.lean#L310) · [第 36 条 · 罚款区间](条文补录001.lean#L2576) · [第 37 条 · 罚款区间](条文补录001.lean#L2590) · [第 38 条 · 罚款区间](条文补录001.lean#L2603) · [第 39 条 · 罚款区间](条文补录001.lean#L2616) · [第 40 条 · 罚款区间](条文补录001.lean#L2629) · [第 41 条 · 罚款区间](条文补录001.lean#L2642) · [第 42 条 · 罚款区间](条文补录001.lean#L2655) · [第 43 条 · 罚款区间](条文补录001.lean#L2668) · [第 44 条 · 罚款区间](条文补录001.lean#L2681) · [第 45 条 · 罚款区间](条文补录002.lean#L14) · [第 46 条 · 任一情形](条文补录002.lean#L27) · [第 47 条 · 处理依据转引核对](条文补录13701.lean#L497) · [第 48 条 · 分项释义同一对象核对](条文补录9201.lean#L71) · [第 49 条 · 何时开始施行](条文补录14201.lean#L510) |
| [贵阳市社区工作条例](原文/贵阳市社区工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L1846) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 4 条 · 义务](行为规范001.lean#L142) · [第 5 条 · 直接负责事项](条文补录801.lean#L461) · [第 6 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 11 条 · 义务](行为规范001.lean#L146) · [第 12 条 · 义务](行为规范001.lean#L150) · [第 13 条 · 义务](行为规范001.lean#L154) · [第 14 条 · 分项义务](条文补录301.lean#L1863) · [第 15 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 16 条 · 制定编制主体](条文补录2201.lean#L363) · [第 17 条 · 制定编制主体](条文补录2201.lean#L376) · [第 18 条 · 制定文件](条文补录1601.lean#L142) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L301) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L372) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 22 条 · 鼓励事项](条文补录1501.lean#L250) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 24 条 · 周期办理](条文补录1201.lean#L429) · [第 25 条 · 县级以上职责](条文补录701.lean#L261) · [第 26 条 · 义务](行为规范001.lean#L158) · [第 27 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 28 条 · 同一记录可选事项核对](条文补录6701.lean#L299) · [第 29 条 · 县级以上职责](条文补录701.lean#L274) · [第 30 条 · 义务](行为规范001.lean#L162) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L442) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 33 条 · 实际情况和需要核对](条文补录7401.lean#L86) · [第 34 条 · 义务](行为规范001.lean#L166) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 36 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 37 条 · 义务](行为规范001.lean#L170) · [第 38 条 · 县级以上职责](条文补录701.lean#L287) · [第 39 条 · 义务](行为规范001.lean#L174) · [第 40 条 · 义务](行为规范001.lean#L178) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 42 条 · 义务](行为规范001.lean#L182) · [第 43 条 · 义务](行为规范001.lean#L186) · [第 44 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 45 条 · 处理依据转引核对](条文补录13701.lean#L569) · [第 46 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 47 条 · 何时开始施行](条文补录14201.lean#L566) |
| [贵阳市科学技术普及条例](原文/贵阳市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 地域和事项](条文补录301.lean#L2017) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L117) · [第 5 条 · 禁止](行为规范001.lean#L193) · [第 6 条 · 义务](行为规范001.lean#L197) · [第 7 条 · 义务](行为规范001.lean#L201) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L313) · [第 9 条 · 支持事项](条文补录1501.lean#L278) · [第 10 条 · 结合特定情况办理](条文补录1801.lean#L116) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 12 条 · 义务](行为规范001.lean#L205) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L408) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 17 条 · 结合特定情况办理](条文补录1801.lean#L129) · [第 18 条 · 义务](行为规范001.lean#L209) · [第 19 条 · 义务](行为规范001.lean#L213) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 21 条 · 明示途径核对](条文补录2701.lean#L181) · [第 22 条 · 义务](行为规范001.lean#L217) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 24 条 · 义务和禁令分句分别核对](条文补录10301.lean#L108) · [第 25 条 · 义务](行为规范001.lean#L221) · [第 26 条 · 普遍禁止](条文补录701.lean#L326) · [第 27 条 · 义务](行为规范001.lean#L225) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L177) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 30 条 · 责令事项及前提核对](条文补录13701.lean#L605) · [第 31 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 33 条 · 何时开始施行](条文补录14201.lean#L594) |
| [贵阳市科技创新促进条例](原文/贵阳市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 地域和事项](条文补录302.lean#L14) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L426) · [第 4 条 · 义务](行为规范002.lean#L376) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [第 6 条 · 义务](行为规范002.lean#L380) · [第 7 条 · 义务](行为规范002.lean#L384) · [第 8 条 · 义务](行为规范002.lean#L388) · [第 9 条 · 义务](行为规范002.lean#L392) · [第 10 条 · 义务](行为规范002.lean#L396) · [第 11 条 · 义务](行为规范002.lean#L400) · [第 12 条 · 义务](行为规范002.lean#L404) · [第 13 条 · 义务](行为规范002.lean#L408) · [第 14 条 · 义务](行为规范002.lean#L412) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 18 条 · 义务](行为规范002.lean#L416) · [第 19 条 · 义务](行为规范002.lean#L420) · [第 20 条 · 义务](行为规范002.lean#L424) · [第 21 条 · 义务](行为规范002.lean#L428) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 25 条 · 义务](行为规范002.lean#L432) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 27 条 · 义务](行为规范002.lean#L436) · [第 28 条 · 义务](行为规范002.lean#L440) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 30 条 · 义务](行为规范002.lean#L444) · [第 31 条 · 义务](行为规范002.lean#L448) · [第 32 条 · 义务](行为规范002.lean#L452) · [第 33 条 · 并列行为核对](条文补录2301.lean#L166) · [第 34 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 35 条 · 义务](行为规范002.lean#L456) · [第 36 条 · 义务](行为规范002.lean#L460) · [第 37 条 · 义务](行为规范002.lean#L464) · [第 38 条 · 义务](行为规范002.lean#L468) · [第 39 条 · 义务](行为规范002.lean#L472) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L444) · [第 43 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 44 条 · 义务](行为规范002.lean#L476) · [第 45 条 · 义务](行为规范002.lean#L480) · [第 46 条 · 何时开始施行](条文补录002.lean#L127) |
| [贵阳市算力产业促进条例](原文/贵阳市算力产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197b0b0941c54e0) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L192) · [第 2 条 · 地域和事项](条文补录302.lean#L30) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 义务](行为规范002.lean#L487) · [第 5 条 · 直接负责事项](条文补录801.lean#L506) · [第 6 条 · 义务](行为规范002.lean#L491) · [第 7 条 · 义务](行为规范002.lean#L495) · [第 8 条 · 义务](行为规范002.lean#L499) · [第 9 条 · 义务](行为规范002.lean#L503) · [第 10 条 · 义务](行为规范002.lean#L507) · [第 11 条 · 义务](行为规范002.lean#L511) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L318) · [第 13 条 · 义务](行为规范002.lean#L515) · [第 14 条 · 义务](行为规范002.lean#L519) · [第 15 条 · 义务](行为规范002.lean#L523) · [第 16 条 · 义务](行为规范002.lean#L527) · [第 17 条 · 义务](行为规范002.lean#L531) · [第 18 条 · 支持事项](条文补录1501.lean#L306) · [第 19 条 · 阶段义务](条文补录501.lean#L366) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 21 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 22 条 · 义务](行为规范002.lean#L535) · [第 23 条 · 义务](行为规范002.lean#L539) · [第 24 条 · 义务](行为规范002.lean#L543) · [第 25 条 · 义务](行为规范002.lean#L547) · [第 26 条 · 义务](行为规范002.lean#L551) · [第 27 条 · 义务](行为规范002.lean#L555) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 29 条 · 义务](行为规范002.lean#L559) · [第 30 条 · 鼓励事项](条文补录1501.lean#L334) · [第 31 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 32 条 · 何时开始施行](条文补录002.lean#L140) |
| [贵阳市统计监督管理规定](原文/贵阳市统计监督管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3ae6d7692) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录302.lean#L46) · [第 3 条 · 直接负责事项](条文补录801.lean#L521) · [第 4 条 · 义务](行为规范002.lean#L566) · [第 5 条 · 义务](行为规范002.lean#L570) · [第 6 条 · 义务](行为规范002.lean#L574) · [第 7 条 · 阶段义务](条文补录501.lean#L379) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 9 条 · 任一情形](条文补录002.lean#L153) · [第 10 条 · 任一情形](条文补录002.lean#L170) · [第 11 条 · 数量下限](条文补录101.lean#L321) · [第 12 条 · 禁止行为](条文补录002.lean#L187) · [第 13 条 · 义务](行为规范002.lean#L578) · [第 14 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 15 条 · 罚款区间](数值规则.lean#L615) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 17 条 · 何时开始施行](条文补录14201.lean#L608) |
| [贵阳市街道办事处工作条例](原文/贵阳市街道办事处工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 3 条 · 义务](行为规范002.lean#L600) · [第 4 条 · 及时办理](条文补录1201.lean#L481) · [第 5 条 · 促进职责核对](条文补录2801.lean#L195) · [第 6 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L181) · [第 8 条 · 清单职权适用](条文补录2001.lean#L251) · [第 9 条 · 批准或同意等前提](条文补录501.lean#L392) · [第 10 条 · 条件义务](条文补录401.lean#L899) · [第 11 条 · 公示公开要求](条文补录2401.lean#L167) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 13 条 · 登记备案要求](条文补录2401.lean#L180) · [第 14 条 · 许可条件与方式](条文补录2101.lean#L181) · [第 15 条 · 义务](行为规范002.lean#L604) · [第 16 条 · 配合职责核对](条文补录2801.lean#L208) · [第 17 条 · 并列行为核对](条文补录2301.lean#L194) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 21 条 · 办理程度核对](条文补录2501.lean#L156) · [第 22 条 · 推进职责核对](条文补录2801.lean#L221) · [第 23 条 · 条文主体的义务与禁止类型](条文补录32401.lean#L8) · [第 24 条 · 办理程度核对](条文补录2501.lean#L169) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 27 条 · 征求职责核对](条文补录2801.lean#L247) · [第 28 条 · 并列行为核对](条文补录2301.lean#L208) · [第 29 条 · 通知告知要求](条文补录2401.lean#L193) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 31 条 · 分项义务](条文补录302.lean#L103) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 33 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [第 34 条 · 可选行为逐份记录核对](条文补录9101.lean#L120) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 36 条 · 条件义务](条文补录401.lean#L912) · [第 37 条 · 行动合法性核对](条文补录2501.lean#L182) · [第 38 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [第 39 条 · 义务](行为规范002.lean#L608) · [第 40 条 · 义务](行为规范002.lean#L612) · [第 41 条 · 义务](行为规范002.lean#L616) · [第 42 条 · 义务](行为规范002.lean#L620) · [第 43 条 · 义务](行为规范002.lean#L624) · [第 44 条 · 义务](行为规范002.lean#L628) · [第 45 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 46 条 · 义务](行为规范002.lean#L632) · [第 47 条 · 条件义务](条文补录401.lean#L925) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 49 条 · 责令事项及前提核对](条文补录13701.lean#L659) · [第 50 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 51 条 · 何时开始施行](条文补录002.lean#L250) |
| [贵阳市违法建设查处规定](原文/贵阳市违法建设查处规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L210) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 4 条 · 直接负责事项](条文补录801.lean#L551) · [第 5 条 · 义务](行为规范002.lean#L639) · [第 6 条 · 义务](行为规范002.lean#L643) · [第 7 条 · 阶段义务](条文补录501.lean#L405) · [第 8 条 · 逐项履行和适用性核对](条文补录7901.lean#L29) · [第 9 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 11 条 · 列举事项的分项归属](条文补录12801.lean#L165) · [第 12 条 · 公示公开要求](条文补录2401.lean#L206) · [第 13 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 14 条 · 条件许可行为](条文补录901.lean#L194) · [第 15 条 · 同一记录办理事项核对](条文补录14801.lean#L11) · [第 16 条 · 数量下限](条文补录101.lean#L346) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 19 条 · 罚款区间](数值规则.lean#L646) · [第 20 条 · 罚款区间](条文补录002.lean#L263) · [第 21 条 · 任一情形](条文补录002.lean#L280) · [第 22 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 23 条 · 何时开始施行](条文补录002.lean#L297) |
| [贵阳市道路交通安全条例](原文/贵阳市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录302.lean#L125) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 4 条 · 分项义务](条文补录302.lean#L141) · [第 5 条 · 直接负责事项](条文补录801.lean#L566) · [第 6 条 · 义务](行为规范002.lean#L650) · [第 7 条 · 并列三项任务](条文补录1101.lean#L208) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 9 条 · 义务](行为规范002.lean#L654) · [第 10 条 · 阶段义务](条文补录501.lean#L418) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 12 条 · 条件义务](条文补录401.lean#L938) · [第 13 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L495) · [第 17 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 18 条 · 及时办理](条文补录1201.lean#L494) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 20 条 · 义务](行为规范002.lean#L658) · [第 21 条 · 适用语境与禁止行为](条文补录13801.lean#L62) · [第 22 条 · 期限余量](数值规则.lean#L661) · [第 23 条 · 条件义务](条文补录401.lean#L951) · [第 24 条 · 任一情形](条文补录002.lean#L310) · [第 25 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 27 条 · 公示公开要求](条文补录2401.lean#L219) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 29 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 30 条 · 周期办理](条文补录1201.lean#L507) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 32 条 · 分句条件义务](条文补录601.lean#L508) · [第 33 条 · 未满周岁](条文补录101.lean#L358) · [第 34 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L113) · [第 35 条 · 阶段义务](条文补录501.lean#L431) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 38 条 · 分项义务](条文补录302.lean#L162) · [第 39 条 · 法律法规转致](条文补录1001.lean#L169) · [第 40 条 · 义务](行为规范002.lean#L662) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 42 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 43 条 · 义务](行为规范002.lean#L666) · [第 44 条 · 义务](行为规范002.lean#L670) · [第 45 条 · 义务](行为规范002.lean#L674) · [第 46 条 · 义务](行为规范002.lean#L678) · [第 47 条 · 义务](行为规范002.lean#L682) · [第 48 条 · 条件义务](条文补录401.lean#L964) · [第 49 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 50 条 · 数量下限](条文补录101.lean#L381) · [第 51 条 · 日数余量](条文补录002.lean#L331) · [第 52 条 · 义务](行为规范002.lean#L686) · [第 53 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L284) · [第 54 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 55 条 · 罚款区间](条文补录002.lean#L346) · [第 56 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 57 条 · 罚款区间](条文补录002.lean#L361) · [第 58 条 · 未满周岁](条文补录101.lean#L393) · [第 59 条 · 任一情形](条文补录002.lean#L384) · [第 60 条 · 条件义务](条文补录401.lean#L977) · [第 61 条 · 处分对象及认定核对](条文补录13701.lean#L677) · [第 62 条 · 分项释义同一对象核对](条文补录9201.lean#L86) · [第 63 条 · 何时开始施行](条文补录14201.lean#L636) |
| [贵阳市阿哈水库水资源环境保护条例](原文/贵阳市阿哈水库水资源环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 3 条 · 原则适用核对](条文补录3801.lean#L180) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 5 条 · 直接负责事项](条文补录801.lean#L581) · [第 6 条 · 履行方式限定核对](条文补录6201.lean#L90) · [第 7 条 · 义务](行为规范002.lean#L693) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 11 条 · 履行方式限定核对](条文补录6201.lean#L106) · [第 12 条 · 义务](行为规范002.lean#L697) · [第 13 条 · 义务](行为规范002.lean#L701) · [第 14 条 · 分句条件义务](条文补录601.lean#L534) · [第 15 条 · 衔接关系核对](条文补录2701.lean#L194) · [第 16 条 · 义务](行为规范002.lean#L705) · [第 17 条 · 禁止行为](条文补录002.lean#L400) · [第 18 条 · 禁止行为](条文补录002.lean#L420) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 20 条 · 乡镇和街道职责](条文补录701.lean#L365) · [第 21 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 22 条 · 义务](行为规范002.lean#L709) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 24 条 · 各级职责](条文补录701.lean#L378) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 26 条 · 义务](行为规范002.lean#L713) · [第 27 条 · 罚款区间](条文补录002.lean#L438) · [第 28 条 · 罚款区间](条文补录002.lean#L451) · [第 29 条 · 罚款区间](条文补录002.lean#L468) · [第 30 条 · 罚款区间](数值规则.lean#L686) · [第 31 条 · 处分对象及认定核对](条文补录13701.lean#L695) · [第 32 条 · 法律法规转致](条文补录1001.lean#L182) · [第 33 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 34 条 · 按参照援引核对办理](条文补录9401.lean#L126) · [第 35 条 · 分项释义同一对象核对](条文补录9201.lean#L101) · [第 36 条 · 何时开始施行](条文补录002.lean#L484) |
| [贵阳市非公有制经济组织工会规定](原文/贵阳市非公有制经济组织工会规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域和事项](条文补录302.lean#L210) · [第 3 条 · 选项和禁令分句分别核对](条文补录10301.lean#L124) · [第 4 条 · 分句条件义务](条文补录601.lean#L547) · [第 5 条 · 前件和对应事项之事实前提](条文补录19501.lean#L188) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 7 条 · 可选事项正反记录核对](条文补录9701.lean#L472) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 11 条 · 数量上限](条文补录101.lean#L412) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 13 条 · 原列首项的适用要件与按项核对办理要求](条文补录21901.lean#L12) · [第 14 条 · 处理依据转引核对](条文补录13701.lean#L731) · [第 15 条 · 何时开始施行](条文补录14201.lean#L664) |
| [贵阳高新技术产业开发区条例](原文/贵阳高新技术产业开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L194) · [第 3 条 · 义务](行为规范002.lean#L735) · [第 4 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 5 条 · 义务](行为规范002.lean#L739) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 7 条 · 依规办理核对](条文补录3801.lean#L208) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 9 条 · 实际情况和需要核对](条文补录7401.lean#L116) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L376) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 12 条 · 义务](行为规范002.lean#L743) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L131) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 17 条 · 可选办理方式](条文补录3101.lean#L222) · [第 18 条 · 主体许可行为](条文补录901.lean#L220) · [第 19 条 · 义务](行为规范002.lean#L747) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 21 条 · 对字限定与同案行为核对](条文补录8101.lean#L101) · [第 22 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 23 条 · 禁止分支的明文例外](条文补录11501.lean#L30) · [第 24 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 25 条 · 期限余量](数值规则.lean#L714) · [第 26 条 · 任一情形](条文补录002.lean#L690) · [第 27 条 · 义务](行为规范002.lean#L751) · [第 28 条 · 何时开始施行](条文补录14201.lean#L692) |
| [贵阳市房屋使用安全管理条例](原文/贵阳市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add20177188d4d871e0f) | 待核 | [原文第 32 行](原文/贵阳市房屋使用安全管理条例.md?plain=1#L32) · [节选 · 适用范围](条文节选.lean#L8) |
