# 玉林市地方性法规

[返回广西壮族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 567 / 567 个可计条号，其中 553 条涉及具体规则，另有 14 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [玉林市九洲江流域水质保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78)

索引公布日 2017-10-20，施行日 2018-01-01。

> 第三条　九洲江流域水质保护坚持政府主导、公众参与、保护为主、统筹规划、综合治理、属地管理的原则。

[第 3 条 · 九洲江流域水质保护的原则 · 查看 Lean 形式化](玉林市九洲江流域水质保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 九洲江流域水质保护的原则。以六项条文原则共同纳入治理安排作为判断条件。 -/
def jiuzhouPrinciples (governmentLeadership publicParticipation protectionPriority coordinatedPlanning integratedManagement territorialManagement : Bool) : Bool :=
  governmentLeadership && publicParticipation && protectionPriority && coordinatedPlanning && integratedManagement && territorialManagement

theorem jiuzhouPrinciplesRequiresParticipation (governmentLeadership protectionPriority coordinatedPlanning integratedManagement territorialManagement : Bool) :
    jiuzhouPrinciples governmentLeadership false protectionPriority coordinatedPlanning integratedManagement territorialManagement = false := by
  simp [jiuzhouPrinciples]

example : jiuzhouPrinciples true true true true true true = true := by decide
example : jiuzhouPrinciples true false true true true true = false := by decide
```

</details>

> 第十七条　禁止在九洲江流域范围内新建、改建、扩建下列项目：
> （一）涉重金属矿的选矿项目；
> （二）化学制浆造纸、制革、印染、电镀、冶炼项目；
> （三）使用、储存、生产危险化学品或者有生产废水排放的化工项目；
> （四）排放含有持久性有机污染物和含汞、镉、铅、铬、砷等水污染物的项目；
> （五）其他严重污染水环境的项目。

[第 17 条 · 九洲江流域内的禁止项目 · 查看 Lean 形式化](玉林市九洲江流域水质保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 九洲江流域内的禁止项目。流域内新建、改建或扩建所列类别项目时适用，其他严重污染水环境项目同样纳入。 -/
inductive ConstructionKind where
  | newBuild | rebuild | expand | other

inductive WaterProject where
  | heavyMetalOreBeneficiation | chemicalPulpAndPaper | tanning | printingAndDyeing
  | electroplating | smelting | regulatedChemicalProject | listedPollutantDischarge
  | otherSevereWaterPollution | other

def basinProjectProhibited (withinBasin : Bool) (action : ConstructionKind)
    (project : WaterProject) : Bool :=
  withinBasin &&
  (match action with | .newBuild | .rebuild | .expand => true | .other => false) &&
  (match project with | .other => false | _ => true)

theorem outsideBasinNotProhibited (action : ConstructionKind) (project : WaterProject) :
    basinProjectProhibited false action project = false := by rfl

example : basinProjectProhibited true .expand .electroplating = true := by decide
example : basinProjectProhibited true .other .electroplating = false := by decide
```

</details>

> 第四十五条　违反本条例第十七条规定，在九洲江流域范围内新建、改建、扩建以下项目之一的，由县级以上人民政府责令拆除或者关闭：
> （一）涉重金属矿的选矿项目；
> （二）化学制浆造纸、制革、印染、电镀、冶炼项目；
> （三）使用、储存、生产危险化学品或者有生产废水排放的化工项目；
> （四）排放含有持久性有机污染物和含汞、镉、铅、铬、砷等水污染物的项目；
> （五）其他严重污染水环境的项目。
> 已经建成污染严重的项目，在限定期限内不依法搬迁或者关闭的，依照前款处理。

[第 45 条 · 禁止建设及逾期未搬迁或关闭情形的行政处理 · 查看 Lean 形式化](玉林市九洲江流域水质保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止建设及逾期未搬迁或关闭情形的行政处理。第十七条违法行为或已经建成且污染严重的项目逾期未依法搬迁或关闭，触发县级以上人民政府责令拆除或关闭。 -/
def countyOrHigherRemovalOrClosureRequired
    (prohibitedConstruction alreadyBuilt seriouslyPolluting deadlineExpired resolvedLawfully : Bool) : Bool :=
  prohibitedConstruction || (alreadyBuilt && seriouslyPolluting && deadlineExpired && !resolvedLawfully)

theorem timelyResolutionAvoidsOrder (alreadyBuilt seriouslyPolluting deadlineExpired : Bool) :
    countyOrHigherRemovalOrClosureRequired false alreadyBuilt seriouslyPolluting deadlineExpired true = false := by
  simp [countyOrHigherRemovalOrClosureRequired]

example : countyOrHigherRemovalOrClosureRequired false true true true false = true := by decide
example : countyOrHigherRemovalOrClosureRequired false true true false false = false := by decide
```

</details>

### [玉林市传统村落保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c)

索引公布日 2019-04-16，施行日 2019-11-01。

> 第二十一条　传统村落保护范围包括核心保护区、建设控制地带和风貌协调区。

[第 21 条 · 限传统村落保护范围所含区域。 · 查看 Lean 形式化](玉林市传统村落保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限传统村落保护范围所含区域。。保护范围涵盖核心保护区、建设控制地带和风貌协调区。以各区域已划入的事实为输入。 -/
def includesProtectionZones (core constructionControl landscapeCoordination : Bool) : Bool :=
  core && constructionControl && landscapeCoordination

theorem missingConstructionControlZoneFails (core landscapeCoordination : Bool) :
    includesProtectionZones core false landscapeCoordination = false := by
  cases core <;> cases landscapeCoordination <;> decide

example : includesProtectionZones true true true = true := by decide
example : includesProtectionZones true true false = false := by decide
```

</details>

### [玉林市北流河流域生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e)

索引公布日 2023-08-09，施行日 2023-10-01。

> 第三条　北流河流域生态环境保护坚持生态优先、科学规划、防治结合、公众参与、合理利用的原则。

[第 3 条 · 北流河流域生态环境保护的原则 · 查看 Lean 形式化](玉林市北流河流域生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 北流河流域生态环境保护的原则。以条文列出的五项原则共同纳入治理安排作为判断条件。 -/
def beiliuPrinciples (ecologyPriority scientificPlanning combinedPreventionAndControl publicParticipation reasonableUse : Bool) : Bool :=
  ecologyPriority && scientificPlanning && combinedPreventionAndControl && publicParticipation && reasonableUse

theorem beiliuPrinciplesRequiresParticipation (ecologyPriority scientificPlanning combinedPreventionAndControl reasonableUse : Bool) :
    beiliuPrinciples ecologyPriority scientificPlanning combinedPreventionAndControl false reasonableUse = false := by
  simp [beiliuPrinciples]

example : beiliuPrinciples true true true true true = true := by decide
example : beiliuPrinciples true true true false true = false := by decide
```

</details>

> 第十三条　禁止在北流河流域河道管理范围内弃置或者倾倒渣土、煤灰、垃圾和其他废弃物，禁止侵占河道、围垦河库以及法律、法规禁止的其他活动。

[第 13 条 · 北流河流域河道管理范围内的禁止活动 · 查看 Lean 形式化](玉林市北流河流域生态环境保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 北流河流域河道管理范围内的禁止活动。范围内禁止弃置、倾倒废弃物、侵占河道、围垦河库及法律法规禁止的其他活动。 -/
inductive RiverAct where
  | discardWaste | dumpWaste | occupyChannel | reclaimRiverOrReservoir | otherwiseProhibited | other

def riverActProhibited (withinManagedArea : Bool) (act : RiverAct) : Bool :=
  withinManagedArea && (match act with | .other => false | _ => true)

theorem riverOccupationProhibited : riverActProhibited true .occupyChannel = true := by rfl

example : riverActProhibited true .dumpWaste = true := by decide
example : riverActProhibited false .dumpWaste = false := by decide
```

</details>

> 第十六条　在北流河干流岸线外侧五百米范围内，一级、二级支流岸线外侧二百米范围内，禁止新建下列设施、项目：
> （一）剧毒物质、危险化学品的贮存、输送设施；固体废物转运、集中处置等设施、项目；
> （二）造纸、制革、印染、染料、含磷洗涤用品、炼焦、炼硫、炼砷、炼汞、炼铅锌、炼油、电镀、酿造、农药、石棉、水泥、玻璃、钢铁、火电等生产项目；
> （三）其他严重污染生态环境的设施、项目。
> 在现有工业园区内新建符合产业规划和环境控制要求的前款规定的生产项目除外。
> 改建、扩建本条例实施前已合法建成、符合国家产业政策的第一款规定的设施、项目的，不得增加排污量。

[第 16 条 · 岸线距离范围内的项目限制与已建项目的排污约束 · 查看 Lean 形式化](玉林市北流河流域生态环境保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 岸线距离范围内的项目限制与已建项目的排污约束。按岸线级别适用五百米或二百米限制。现有工业园区内符合两项要求的生产项目适用例外。符合规定的既有项目改建或扩建不得增加排污量。 -/
inductive Shoreline where
  | mainRiver | firstOrSecondTributary | other

def withinRestrictedDistance (shore : Shoreline) (outsideDistance : Nat) : Bool :=
  match shore with
  | .mainRiver => decide (outsideDistance ≤ 500)
  | .firstOrSecondTributary => decide (outsideDistance ≤ 200)
  | .other => false

inductive RestrictedProject where
  | listedFacilityOrOtherSeverePolluter | listedProduction | other

def newProjectProhibited (shore : Shoreline) (outsideDistance : Nat)
    (project : RestrictedProject) (existingIndustrialPark meetsIndustryPlan meetsEnvironmentalControls : Bool) : Bool :=
  withinRestrictedDistance shore outsideDistance &&
    (match project with
     | .listedFacilityOrOtherSeverePolluter => true
     | .listedProduction => !(existingIndustrialPark && meetsIndustryPlan && meetsEnvironmentalControls)
     | .other => false)

def existingProjectIncreaseProhibited
    (listedProject lawfullyBuiltBeforeEffective compliantWithNationalIndustryPolicy rebuildingOrExpanding : Bool)
    (oldDischarge newDischarge : Nat) : Bool :=
  listedProject && lawfullyBuiltBeforeEffective && compliantWithNationalIndustryPolicy &&
    rebuildingOrExpanding && decide (oldDischarge < newDischarge)

theorem eligibleParkProductionExempt :
    newProjectProhibited .firstOrSecondTributary 200 .listedProduction true true true = false := by decide

example : newProjectProhibited .mainRiver 500 .listedProduction true false true = true := by decide
example : newProjectProhibited .mainRiver 501 .listedProduction false false false = false := by decide
example : existingProjectIncreaseProhibited true true true true 5 6 = true := by decide
example : existingProjectIncreaseProhibited true true true true 5 5 = false := by decide
```

</details>

### [玉林市南流江流域水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c)

索引公布日 2019-10-10，施行日 2019-11-01。

> 第三条　南流江流域水环境保护坚持保护优先、预防为主、防治结合、综合治理、公众参与、损害担责的原则。

[第 3 条 · 南流江流域水环境保护的原则 · 查看 Lean 形式化](玉林市南流江流域水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 南流江流域水环境保护的原则。以条文列出的六项原则共同纳入治理安排作为判断条件。 -/
def nanliuPrinciples (protectionPriority preventionPriority combinedPreventionAndControl
    integratedManagement publicParticipation liabilityForHarm : Bool) : Bool :=
  protectionPriority && preventionPriority && combinedPreventionAndControl &&
    integratedManagement && publicParticipation && liabilityForHarm

theorem nanliuPrinciplesRequireParticipation (protection prevention combined integrated liability : Bool) :
    nanliuPrinciples protection prevention combined integrated false liability = false := by
  simp [nanliuPrinciples]

example : nanliuPrinciples true true true true true true = true := by decide
example : nanliuPrinciples true true true true false true = false := by decide
```

</details>

> 第五条　市、县（市、区）人民政府有关部门在南流江流域水环境保护工作中履行下列职责：
> （一）生态环境主管部门对南流江流域水环境保护实施统一监督管理。
> （二）水行政主管部门负责南流江水域及其岸线的管理和保护、水生态保护等有关工作。
> （三）农业农村主管部门负责南流江流域畜禽养殖监督管理、污染防治等有关工作。
> （四）住房城乡建设主管部门负责南流江流域城镇污水、镇级垃圾处理设施规划建设及其运营监督管理等有关工作。
> 发展和改革、工业和信息化、公安、财政、自然资源、交通运输、文化和旅游、卫生健康、应急管理、市场监督管理、城市管理监督、林业等主管部门在各自职责范围内，做好水环境保护工作。

[第 5 条 · 市、县级有关部门的职责分工 · 查看 Lean 形式化](玉林市南流江流域水环境保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县级有关部门的职责分工。区分四个部门的明列职责及其他列明部门按各自职责保护水环境的要求。 -/
inductive ProtectionDepartment where
  | ecology | water | agriculture | housing | otherListed
  deriving DecidableEq

inductive BasinDuty where
  | unifiedSupervision | watersAndShoreline | aquaticEcology
  | livestockSupervision | livestockPollutionControl
  | municipalSewageFacilities | townWasteFacilities | ownMandate

def assignedDepartment : BasinDuty → ProtectionDepartment
  | .unifiedSupervision => .ecology
  | .watersAndShoreline | .aquaticEcology => .water
  | .livestockSupervision | .livestockPollutionControl => .agriculture
  | .municipalSewageFacilities | .townWasteFacilities => .housing
  | .ownMandate => .otherListed

theorem unifiedSupervisionAssignedToEcology :
    assignedDepartment .unifiedSupervision = .ecology := by rfl

example : assignedDepartment .townWasteFacilities = .housing := by decide
example : assignedDepartment .aquaticEcology ≠ .housing := by decide
```

</details>

> 第二十四条　农业农村、林业等主管部门应当在南流江流域推广使用高效、低毒、低残留农药和有机肥以及可降解农膜，指导农业、林业生产经营者科学合理使用农药、肥料、植物生长调节剂等农业投入品，推行废弃农业投入品及其包装回收利用和无害化处理。

[第 24 条 · 南流江流域农业农村、林业等主管部门的推广、指导及回收处置职责 · 查看 Lean 形式化](玉林市南流江流域水环境保护条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 南流江流域农业农村、林业等主管部门的推广、指导及回收处置职责。按主管部门身份、流域及事项判断是否有本条所列管理职责。 -/
inductive AgriculturalDuty where
  | promoteQualifiedPesticides | promoteOrganicFertilizer | promoteDegradableFilm
  | guideReasonableUse | promoteRecyclingAndSafeDisposal | other

def agriculturalDutyRequired (withinBasin competentDepartment : Bool) (duty : AgriculturalDuty) : Bool :=
  withinBasin && competentDepartment && (match duty with | .other => false | _ => true)

theorem agriculturalDutyLimitedToBasin (competent : Bool) (duty : AgriculturalDuty) :
    agriculturalDutyRequired false competent duty = false := by rfl

example : agriculturalDutyRequired true true .promoteRecyclingAndSafeDisposal = true := by decide
example : agriculturalDutyRequired true false .guideReasonableUse = false := by decide
```

</details>

> 第三十五条　禁止向南流江流域水体排放、倾倒工业废渣或者其他废弃物，或者在水体最高水位线以下的滩地、岸坡堆放、存贮、掩埋工业废渣或者其他废弃物。

[第 35 条 · 南流江流域水体及最高水位线以下滩地岸坡的废弃物禁令 · 查看 Lean 形式化](玉林市南流江流域水环境保护条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 南流江流域水体及最高水位线以下滩地岸坡的废弃物禁令。对工业废渣或其他废弃物，在水体内与在最高水位线以下的滩地、岸坡分列禁止活动。 -/
inductive WasteLocation where
  | waterBody | bankOrShoalBelowHighestWaterline | other

inductive WasteAction where
  | discharge | dump | pile | store | bury | other

def wasteActionProhibited (withinBasin isWaste : Bool) (location : WasteLocation)
    (action : WasteAction) : Bool :=
  withinBasin && isWaste &&
    (match location, action with
     | .waterBody, .discharge | .waterBody, .dump => true
     | .bankOrShoalBelowHighestWaterline, .pile
     | .bankOrShoalBelowHighestWaterline, .store
     | .bankOrShoalBelowHighestWaterline, .bury => true
     | _, _ => false)

theorem burialBelowHighestWaterlineProhibited :
    wasteActionProhibited true true .bankOrShoalBelowHighestWaterline .bury = true := by rfl

example : wasteActionProhibited true true .waterBody .dump = true := by decide
example : wasteActionProhibited true true .other .bury = false := by decide
```

</details>

> 第四十六条　本条例自2019年11月1日起施行。
> - 14 -
> - 15 -

[第 46 条 · 南流江流域水环境保护条例的施行日 · 查看 Lean 形式化](玉林市南流江流域水环境保护条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 南流江流域水环境保护条例的施行日。对有效公历日期以年月日的顺序判定自2019年11月1日起施行。 -/
def nanliuEffectiveOn (year month day : Nat) : Bool :=
  decide (year > 2019 ∨ (year = 2019 ∧ (month > 11 ∨ (month = 11 ∧ day ≥ 1))))

theorem firstDayIsEffective : nanliuEffectiveOn 2019 11 1 = true := by decide

example : nanliuEffectiveOn 2020 1 1 = true := by decide
example : nanliuEffectiveOn 2019 10 31 = false := by decide
```

</details>

### [玉林市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb)

索引公布日 2016-12-20。

> 第三条　城市市容和环境卫生工作实行统一领导、属地负责、专业管理、公众参与的原则。

[第 3 条 · 城市市容和环境卫生工作原则 · 查看 Lean 形式化](玉林市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市市容和环境卫生工作原则。规定统一领导、属地负责、专业管理、公众参与 -/
def principlesRequirePublicParticipationRule (unifiedLeadership territorialResponsibility professionalManagement publicParticipation : Bool) : Bool :=
  unifiedLeadership && territorialResponsibility && professionalManagement && publicParticipation
theorem principlesRequirePublicParticipation : principlesRequirePublicParticipationRule true true true false = false := by rfl
example : principlesRequirePublicParticipationRule true true true true = true := by decide
example : principlesRequirePublicParticipationRule true true true false = false := by decide
```

</details>

> 第三十二条　任何单位和个人不得在县级以上人民政府禁止的时段和区域内燃放烟花爆竹。

[第 32 条 · 政府禁令层级与时空条件 · 查看 Lean 形式化](玉林市城市市容和环境卫生管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府禁令层级与时空条件。县级以上政府规定的禁放时段和区域构成该条禁止情形的条件 -/
def banRequiresCoveredTimeRule (countyOrHigher coveredTime coveredArea : Bool) : Bool :=
  countyOrHigher && coveredTime && coveredArea
theorem banRequiresCoveredTime : banRequiresCoveredTimeRule true false true = false := by rfl
example : banRequiresCoveredTimeRule true true true = true := by decide
example : banRequiresCoveredTimeRule true true false = false := by decide
```

</details>

> 第四十二条　住宅小区的物业服务企业有权制止下列行为：
> （一）乱扔垃圾、乱排污水；
> （二）乱张贴、乱刻画、乱涂写、乱悬挂、乱堆放、乱搭盖；
> （三）损坏公共照明、绿地等共用配套设施；
> （四）随意停放车辆，妨碍消防通道和道路畅通；
> （五）擅自占用住宅小区内的道路、公共场地或者其他共用部位、共用设施设备摆摊设点经营。

[第 42 条 · 物业制止权第一项 · 查看 Lean 形式化](玉林市城市市容和环境卫生管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业制止权第一项。住宅小区物业服务企业有权制止乱扔垃圾、乱排污水 -/
def propertyMayStopWastewaterDischargeRule (residentialPropertyService littering improperWastewaterDischarge : Bool) : Bool :=
  residentialPropertyService && (littering || improperWastewaterDischarge)
theorem propertyMayStopWastewaterDischarge : propertyMayStopWastewaterDischargeRule true false true = true := by rfl
example : propertyMayStopWastewaterDischargeRule true false true = true := by decide
example : propertyMayStopWastewaterDischargeRule true false false = false := by decide
```

</details>

> 第六十一条　违反本条例第四十七条规定，城市道路行驶的车辆，运载散体、流体物质的，未采取严实密封的防护设施，泄漏、遗撒的，责令立即清理，处一千元以上一万元以下罚款；车辆轮胎带泥驶入城市道路造成污染的，责令立即清理，拒不清理的，可以扣押车辆，处一千元以上一万元以下罚款。

[第 61 条 · 散体流体物质车辆遗撒分支 · 查看 Lean 形式化](玉林市城市市容和环境卫生管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 散体流体物质车辆遗撒分支。城市道路车辆运载散体、流体物质，未严实密封且发生泄漏遗撒时，责令立即清理，并处一千至一万元罚款 -/
def spillFineInRange (cityRoad bulkOrLiquid sealed spilled : Bool) (yuan : Nat) : Bool :=
  cityRoad && bulkOrLiquid && !sealed && spilled && decide (1000 ≤ yuan ∧ yuan ≤ 10000)
theorem spillFineLowerBound : spillFineInRange true true false true 1000 = true := by decide
example : spillFineInRange true true false true 10000 = true := by decide
example : spillFineInRange true true false true 10001 = false := by decide
example : spillFineInRange true true true true 1000 = false := by decide
```

</details>

### [玉林市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6)

索引公布日 2022-08-18，施行日 2022-11-01。

> 第十三条　在符合建筑规范和安全要求的前提下，鼓励和支持在建筑物、构筑物以及其他场所发展屋顶绿化、垂直绿化等多种形式的立体绿化。
> 室外公共停车场或者停车位，具备绿化条件的应当配植庇荫乔木、绿化隔离带，建设生态停车场或者停车位。

[第 13 条 · 限第二款的室外公共停车场或者停车位配植义务。 · 查看 Lean 形式化](玉林市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限第二款的室外公共停车场或者停车位配植义务。。室外、公共且具备绿化条件时，庇荫乔木和绿化隔离带均须配植。 -/
def plantingSatisfied (outdoor publicAccess greenable shadeTrees greenBuffer : Bool) : Bool :=
  !(outdoor && publicAccess && greenable) || (shadeTrees && greenBuffer)

theorem missingGreenBufferFails (shadeTrees : Bool) :
    plantingSatisfied true true true shadeTrees false = false := by
  cases shadeTrees <;> decide

example : plantingSatisfied true true true true true = true := by decide
example : plantingSatisfied true true true false true = false := by decide
example : plantingSatisfied true true false false false = true := by decide
```

</details>

### [玉林市禁止生产销售使用含磷洗涤用品条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8)

索引公布日 2020-10-01，施行日 2020-11-01。

> 第四条　市、县（市、区）市场监督管理部门负责禁止生产、销售和使用含磷洗涤用品的统一监督管理。
> 市、县（市、区）生态环境、发展改革、工业和信息化、商务、农业农村、文化广电体育和旅游、交通运输、城市管理监督、卫生健康、自然资源等主管部门在各自的职责范围内做好禁止生产、销售和使用含磷洗涤用品的相关工作。

[第 4 条 · 第一款统一监督职责 · 查看 Lean 形式化](玉林市禁止生产销售使用含磷洗涤用品条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款统一监督职责。市或县级市场监督管理部门负责统一监督管理 -/
def countyMarketDepartmentSupervisesRule (city county marketRegulation : Bool) : Bool :=
  (city || county) && marketRegulation
theorem countyMarketDepartmentSupervises : countyMarketDepartmentSupervisesRule false true true = true := by rfl
example : countyMarketDepartmentSupervisesRule false true true = true := by decide
example : countyMarketDepartmentSupervisesRule false true false = false := by decide
```

</details>

> 第八条　在本市行政区域内生产的无磷洗涤用品，应当在其包装的显著位置标明"无磷"标识。
> 在本市行政区域内不得销售未标明"无磷"标识的洗涤用品。

[第 8 条 · 第一款包装标识义务 · 查看 Lean 形式化](玉林市禁止生产销售使用含磷洗涤用品条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款包装标识义务。市内生产的无磷洗涤用品应在包装显著位置标注无磷 -/
def localProductNeedsProminentLabelRule (localProduction phosphateFree prominentLabel : Bool) : Bool :=
  localProduction && phosphateFree && !prominentLabel
theorem localProductNeedsProminentLabel : localProductNeedsProminentLabelRule true true false = true := by rfl
example : localProductNeedsProminentLabelRule true true false = true := by decide
example : localProductNeedsProminentLabelRule true true true = false := by decide
```

</details>

> 第十五条　违反本条例第八条第二款规定，销售未标明"无磷"标识的洗涤用品的，由市、县（市、区）市场监督管理部门责令停止销售，没收违法所得和未销售的产品，并处违法销售产品货值金额一倍的罚款。

[第 15 条 · 无标识用品销售罚款 · 查看 Lean 形式化](玉林市禁止生产销售使用含磷洗涤用品条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无标识用品销售罚款。销售未标明无磷标识的洗涤用品时，罚款为违法销售产品货值金额一倍 -/
def detergentFine (sold unlabeled : Bool) (goodsValue : Nat) : Option Nat :=
  if sold && unlabeled then some goodsValue else none
theorem unlabeledSaleFineEqualsValue (value : Nat) :
    detergentFine true true value = some value := by rfl
example : detergentFine true true 200 = some 200 := by decide
example : detergentFine true false 200 = none := by decide
```

</details>

> 第十七条　依照本条例行使监督管理权的部门，发现违反本条例行为或者接到对违反本条例行为的举报后不予查处的，或者有其他未依照本条例履行职责的行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 17 条 · 不查处情形下直接责任人员处分 · 查看 Lean 形式化](玉林市禁止生产销售使用含磷洗涤用品条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不查处情形下直接责任人员处分。有监督管理权的部门发现违规或收到举报而不予查处时，对直接负责人员依法处分 -/
def ignoredReportTriggersDisciplineRule (supervisoryDepartment discovered reportReceived investigated directlyResponsible : Bool) : Bool :=
  supervisoryDepartment && (discovered || reportReceived) && !investigated && directlyResponsible
theorem ignoredReportTriggersDiscipline : ignoredReportTriggersDisciplineRule true false true false true = true := by rfl
example : ignoredReportTriggersDisciplineRule true false true false true = true := by decide
example : ignoredReportTriggersDisciplineRule true false true true true = false := by decide
```

</details>

### [玉林市立法条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f)

按索引 2025-08-09 公布版本，2025-08-09 施行。

> 第五十一条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等在玉林人大网、新闻媒体上公布，向社会公开征求意见，但是经主任会议决定不公布的除外。
> 向社会公开征求意见的时间一般不少于三十日。
> 向社会公开征求意见的情况，由常务委员会法制工作机构收集并研究处理。

[第 51 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](玉林市立法条例.lean#L13)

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

> 第七十二条　在常务委员会公报上刊登的地方性法规文本为标准文本。

[第 72 条 · 常务委员会公报刊登的地方性法规文本 · 查看 Lean 形式化](玉林市立法条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会公报刊登的地方性法规文本。地方性法规文本在常务委员会公报刊登的，该版本即为标准文本。模型将文件类别和刊登载体分别作为条件。 -/
inductive TextCategory where
  | localRegulation
  | other
  deriving DecidableEq

inductive PublicationMedium where
  | standingCommitteeGazette
  | other
  deriving DecidableEq

def qualifiesAsStandardText (category : TextCategory)
    (medium : PublicationMedium) : Prop :=
  category = .localRegulation ∧ medium = .standingCommitteeGazette

theorem localRegulationInStandingCommitteeGazetteQualifiesAsStandard :
    qualifiesAsStandardText .localRegulation .standingCommitteeGazette :=
  ⟨rfl, rfl⟩

example : qualifiesAsStandardText .localRegulation .standingCommitteeGazette :=
  localRegulationInStandingCommitteeGazetteQualifiesAsStandard

example : ¬ qualifiesAsStandardText .localRegulation .other := by
  unfold qualifiesAsStandardText
  decide

example : ¬ qualifiesAsStandardText .other .standingCommitteeGazette := by
  unfold qualifiesAsStandardText
  decide
```

</details>

### [玉林市绩效管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1)

索引公布日 2023-10-11，施行日 2024-01-01。

> 第二十九条　对年度绩效考评结果为不合格等次的绩效责任单位，取消当年年度评优评先资格。

[第 29 条 · 限绩效责任单位因年度绩效考评不合格被取消当年年度评优评先资格。 · 查看 Lean 形式化](玉林市绩效管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限绩效责任单位因年度绩效考评不合格被取消当年年度评优评先资格。。绩效责任单位的年度绩效考评不合格，且资格所属年度等于考评年度时，触发本条所定取消。 -/
def cancelsAnnualAwardEligibility
    (responsibleUnit failedEvaluation : Bool) (evaluationYear awardYear : Nat) : Bool :=
  responsibleUnit && failedEvaluation && (evaluationYear == awardYear)

theorem failedEvaluationCancelsSameYear (year : Nat) :
    cancelsAnnualAwardEligibility true true year year = true := by
  simp [cancelsAnnualAwardEligibility]

example : cancelsAnnualAwardEligibility true true 2024 2024 = true := by decide
example : cancelsAnnualAwardEligibility true true 2024 2025 = false := by decide
example : cancelsAnnualAwardEligibility true false 2024 2024 = false := by decide
```

</details>

### [玉林市苏烟水库饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2)

索引公布日 2021-04-21，施行日 2021-06-01。

> 第三条　苏烟水库饮用水水源保护遵循保护优先、预防为主、综合治理、公众参与、损害担责、确保安全的原则。

[第 3 条 · 水源保护原则节选 · 查看 Lean 形式化](玉林市苏烟水库饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水源保护原则节选。本条同时规定保护优先、预防为主、公众参与 -/
def reservoirPrinciplesRequireParticipationRule (protectionFirst preventionFirst publicParticipation : Bool) : Bool :=
  protectionFirst && preventionFirst && publicParticipation
theorem reservoirPrinciplesRequireParticipation : reservoirPrinciplesRequireParticipationRule true true false = false := by rfl
example : reservoirPrinciplesRequireParticipationRule true true true = true := by decide
example : reservoirPrinciplesRequireParticipationRule true true false = false := by decide
```

</details>

### [玉林市销售燃放烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263)

索引公布日 2019-12-06，施行日 2020-01-01。

> 第一条　为了加强烟花爆竹安全管理，减少环境污染，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的节选 · 查看 Lean 形式化](玉林市销售燃放烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的节选。同时列明减少环境污染和保障公共安全两项目的 -/
def environmentAndPublicSafetyRule (pollutionReduction publicSafety : Bool) : Bool :=
  pollutionReduction && publicSafety
theorem environmentAndPublicSafety (pollutionReduction : Bool) : environmentAndPublicSafetyRule pollutionReduction false = false := by cases pollutionReduction <;> rfl
example : environmentAndPublicSafetyRule true true = true := by decide
example : environmentAndPublicSafetyRule true false = false := by decide
```

</details>

> 第五条　市、县（市、区）、镇人民政府、街道办事处应当开展禁止燃放烟花爆竹的宣传活动。
> 社会团体、企业事业单位和其他组织负责对本单位工作人员进行禁止燃放烟花爆竹的宣传教育。
> 广播、电视、报刊、网络等媒体，以及通信运营商做好禁止燃放烟花爆竹的公益宣传工作。
> 未成年人的监护人对未成年人、学校对学生应当加强禁止燃放烟花爆竹的宣传教育。
> 鼓励环境保护等社会组织和志愿者参与禁止烟花爆竹燃放管理志愿服务活动。

[第 5 条 · 第一款宣传职责 · 查看 Lean 形式化](玉林市销售燃放烟花爆竹管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款宣传职责。市、县级、镇政府和街道办事处均承担宣传职责 -/
def subdistrictPublicityRule (city county town subdistrict : Bool) : Bool :=
  city || county || town || subdistrict
theorem subdistrictPublicity : subdistrictPublicityRule false false false true = true := by rfl
example : subdistrictPublicityRule false false false true = true := by decide
example : subdistrictPublicityRule false false false false = false := by decide
```

</details>

> 第七条　市、县（市、区）人民政府应当根据实际情况依法合理确定禁止燃放烟花爆竹的区域、地点，并向社会公布。

[第 7 条 · 禁放区域公布程序 · 查看 Lean 形式化](玉林市销售燃放烟花爆竹管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区域公布程序。政府依实际情况依法划定并向社会公布 -/
def designationRequiresPublicationRule (lawfullyDesignated published : Bool) : Bool :=
  lawfullyDesignated && published
theorem designationRequiresPublication (lawfullyDesignated : Bool) : designationRequiresPublicationRule lawfullyDesignated false = false := by cases lawfullyDesignated <;> rfl
example : designationRequiresPublicationRule true true = true := by decide
example : designationRequiresPublicationRule true false = false := by decide
```

</details>

> 第八条　在下列地点，禁止燃放烟花爆竹:
> （一）文物保护单位、博物馆、档案馆、图书馆；
> （二）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
> （三）易燃易爆物品生产、储存单位和石油、天然气输送管道的安全保护区内；
> （四）输变电设施安全保护区内；
> （五）医疗机构、幼儿园、学校、科研机构、养老机构、疗养院、旅馆酒店、广播电台、电视台、报社；
> （六）风景名胜区、公园；
> （七）山林、草原等重点防火区；
> （八）国家机关和事业单位办公区、产业园区、储备仓库；
> （九）城市广场、商品交易市场、步行街、文化娱乐体育场所等；
> （十）市、县（市、区）人民政府规定的禁止燃放烟花爆竹的其他场所。
> 前款规定禁止燃放烟花爆竹的地点，产权所有人或者管理人应当制作设置禁止燃放烟花爆竹警示标志，警示标志由公安机关统一设计。

[第 8 条 · 第二款标志设置责任主体 · 查看 Lean 形式化](玉林市销售燃放烟花爆竹管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款标志设置责任主体。产权所有人或者管理人负责设置警示标志 -/
def managerHasSignDutyRule (owner manager : Bool) : Bool :=
  owner || manager
theorem managerHasSignDuty : managerHasSignDutyRule false true = true := by rfl
example : managerHasSignDutyRule false true = true := by decide
example : managerHasSignDutyRule false false = false := by decide
```

</details>

> 第十条　市、县（市、区）人民政府在禁止燃放烟花爆竹的区域或者地点以外，根据实际情况可以确定限制燃放烟花爆竹的区域、时段，并向社会公布。
> 因重大公共庆典需要，在禁止或者限制燃放烟花爆竹区域内举办焰火燃放活动的，主办单位应当按照分级管理的规定，依法向公安机关提出申请，经许可方可燃放。

[第 10 条 · 第一款限制区域及限制时段公布 · 查看 Lean 形式化](玉林市销售燃放烟花爆竹管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款限制区域及限制时段公布。市、县级政府可在禁放区域或地点以外确定限制区域和时段，并向社会公布 -/
def restrictionRequiresPublicationRule (outsideProhibitedArea restrictionsDetermined published : Bool) : Bool :=
  outsideProhibitedArea && restrictionsDetermined && published
theorem restrictionRequiresPublication : restrictionRequiresPublicationRule true true false = false := by rfl
example : restrictionRequiresPublicationRule true true true = true := by decide
example : restrictionRequiresPublicationRule true true false = false := by decide
```

</details>

> 第十二条　在禁止燃放烟花爆竹的区域或者地点，任何单位或者个人不得销售烟花爆竹。

[第 12 条 · 销售禁令适用主体 · 查看 Lean 形式化](玉林市销售燃放烟花爆竹管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售禁令适用主体。禁放区域或地点的销售禁令覆盖单位和个人 -/
def individualSaleInProhibitedAreaRule (prohibitedArea organization individual : Bool) : Bool :=
  prohibitedArea && (organization || individual)
theorem individualSaleInProhibitedArea : individualSaleInProhibitedAreaRule true false true = true := by rfl
example : individualSaleInProhibitedAreaRule true false true = true := by decide
example : individualSaleInProhibitedAreaRule false true true = false := by decide
```

</details>

### [玉林市文化和旅游融合发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d)

索引公布日 2026-06-09。

> 第三十四条　本条例自2026年10月1日起施行。

[第 34 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [玉林市九洲江流域水质保护条例](原文/玉林市九洲江流域水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 决定审批主体](条文补录2201.lean#L12) · [3](玉林市九洲江流域水质保护条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 公示公开要求](条文补录2401.lean#L11) · [第 6 条 · 周期办理](条文补录1201.lean#L13) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 10 条 · 主体权利行使](条文补录901.lean#L12) · [第 11 条 · 加强工作](条文补录1701.lean#L12) · [第 12 条 · 鼓励事项](条文补录1501.lean#L12) · [第 13 条 · 县级以上职责](条文补录701.lean#L14) · [第 14 条 · 普遍禁止](条文补录701.lean#L27) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [17](玉林市九洲江流域水质保护条例.lean#L26) · [第 18 条 · 规定要求核对](条文补录1401.lean#L13) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L20) · [第 21 条 · 义务](行为规范001.lean#L24) · [第 22 条 · 义务](行为规范001.lean#L28) · [第 23 条 · 义务](行为规范001.lean#L32) · [第 24 条 · 义务](行为规范001.lean#L36) · [第 25 条 · 义务](行为规范001.lean#L40) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 27 条 · 并列两项任务](条文补录1101.lean#L13) · [第 28 条 · 立即办理](条文补录1201.lean#L26) · [第 29 条 · 义务](行为规范001.lean#L44) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 32 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 34 条 · 义务](行为规范001.lean#L48) · [第 35 条 · 义务](行为规范001.lean#L52) · [第 36 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 37 条 · 禁止行为](条文补录001.lean#L14) · [第 38 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 41 条 · 责任转致核对](条文补录3301.lean#L12) · [第 42 条 · 罚款区间](条文补录001.lean#L33) · [第 43 条 · 罚款区间](条文补录001.lean#L46) · [第 44 条 · 罚款区间](条文补录001.lean#L60) · [45](玉林市九洲江流域水质保护条例.lean#L56) · [第 46 条 · 罚款区间](条文补录001.lean#L79) · [第 47 条 · 罚款区间](条文补录001.lean#L93) · [第 48 条 · 罚款区间](条文补录001.lean#L106) · [第 49 条 · 罚款区间](数值规则.lean#L11) · [第 50 条 · 罚款区间](条文补录001.lean#L121) · [第 51 条 · 罚款区间](条文补录001.lean#L140) · [第 52 条 · 罚款区间](条文补录001.lean#L153) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 54 条 · 决定审批主体](条文补录2201.lean#L25) · [第 55 条 · 何时开始施行](条文补录001.lean#L167) |
| [玉林市传统村落保护条例](原文/玉林市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 层级职责核对](条文补录4701.lean#L43) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 清单职责适用](条文补录2001.lean#L13) · [第 8 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [第 9 条 · 权利和权利分句分别核对](条文补录10301.lean#L12) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 13 条 · 会同办理](条文补录1201.lean#L52) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 15 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 16 条 · 分项义务](条文补录301.lean#L30) · [第 17 条 · 期限余量](数值规则.lean#L24) · [第 18 条 · 分句条件禁止](条文补录601.lean#L14) · [第 19 条 · 规划方案核对](条文补录1401.lean#L26) · [第 20 条 · 普遍禁止](条文补录701.lean#L40) · [21](玉林市传统村落保护条例.lean#L11) · [第 22 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 23 条 · 分项义务](条文补录301.lean#L53) · [第 24 条 · 分项义务](条文补录301.lean#L73) · [第 25 条 · 分项义务](条文补录301.lean#L91) · [第 26 条 · 会同办理](条文补录1201.lean#L65) · [第 27 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 28 条 · 条件义务](条文补录401.lean#L15) · [第 29 条 · 义务](行为规范001.lean#L70) · [第 30 条 · 村居委员会职责](条文补录701.lean#L53) · [第 31 条 · 鼓励事项](条文补录1501.lean#L26) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 33 条 · 并列义务](条文补录401.lean#L28) · [第 34 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 35 条 · 会同办理](条文补录1201.lean#L78) · [第 36 条 · 责任转致核对](条文补录3301.lean#L26) · [第 37 条 · 罚款区间](条文补录001.lean#L193) · [第 38 条 · 罚款区间](条文补录001.lean#L206) · [第 39 条 · 责令事项及前提核对](条文补录14401.lean#L11) · [第 40 条 · 罚款区间](条文补录001.lean#L219) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 42 条 · 罚款区间](条文补录001.lean#L232) · [第 43 条 · 罚款区间](条文补录001.lean#L245) · [第 44 条 · 罚款区间](条文补录001.lean#L258) · [第 45 条 · 任一情形](条文补录001.lean#L271) · [第 46 条 · 何时开始施行](条文补录14402.lean#L14) |
| [玉林市北流河流域生态环境保护条例](原文/玉林市北流河流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](玉林市北流河流域生态环境保护条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 分项义务](条文补录301.lean#L109) · [第 6 条 · 鼓励事项](条文补录1501.lean#L40) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L77) · [第 12 条 · 符合要求核对](条文补录3801.lean#L26) · [13](玉林市北流河流域生态环境保护条例.lean#L26) · [第 14 条 · 层级履行核对](条文补录4701.lean#L58) · [第 15 条 · 并列行为核对](条文补录2301.lean#L12) · [16](玉林市北流河流域生态环境保护条例.lean#L42) · [第 17 条 · 义务](行为规范001.lean#L81) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 19 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 21 条 · 义务](行为规范001.lean#L85) · [第 22 条 · 及时办理](条文补录1201.lean#L91) · [第 23 条 · 义务](行为规范001.lean#L89) · [第 24 条 · 并列行为核对](条文补录2301.lean#L26) · [第 25 条 · 法律法规转致](条文补录1001.lean#L26) · [第 26 条 · 罚款区间](条文补录001.lean#L290) · [第 27 条 · 罚款区间](条文补录001.lean#L303) · [第 28 条 · 罚款区间](条文补录001.lean#L318) · [第 29 条 · 罚款区间](数值规则.lean#L37) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 31 条 · 何时开始施行](条文补录001.lean#L333) |
| [玉林市南流江流域水环境保护条例](原文/玉林市南流江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 决定审批主体](条文补录2201.lean#L51) · [3](玉林市南流江流域水环境保护条例.lean#L11) · [第 4 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [5](玉林市南流江流域水环境保护条例.lean#L28) · [第 6 条 · 公示公开要求](条文补录2401.lean#L24) · [第 7 条 · 并列两项任务](条文补录1101.lean#L65) · [第 8 条 · 村居委员会职责](条文补录701.lean#L66) · [第 9 条 · 鼓励事项](条文补录1501.lean#L54) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 11 条 · 组织活动](条文补录1701.lean#L51) · [第 12 条 · 义务](行为规范001.lean#L96) · [第 13 条 · 社会公开](条文补录1201.lean#L104) · [第 14 条 · 任一情形](条文补录001.lean#L346) · [第 15 条 · 层级履行核对](条文补录4701.lean#L73) · [第 16 条 · 义务](行为规范001.lean#L100) · [第 17 条 · 义务](行为规范001.lean#L104) · [第 18 条 · 义务](行为规范001.lean#L108) · [第 19 条 · 并列三项任务](条文补录1101.lean#L78) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 21 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L117) · [24](玉林市南流江流域水环境保护条例.lean#L60) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 27 条 · 周期办理](条文补录1201.lean#L117) · [第 28 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 30 条 · 并列两项任务](条文补录1101.lean#L91) · [第 31 条 · 条件义务](条文补录401.lean#L41) · [第 32 条 · 层级履行核对](条文补录4701.lean#L88) · [第 33 条 · 符合要求核对](条文补录3801.lean#L40) · [第 34 条 · 义务](行为规范001.lean#L112) · [35](玉林市南流江流域水环境保护条例.lean#L78) · [第 36 条 · 义务](行为规范001.lean#L116) · [第 37 条 · 责任转致核对](条文补录3301.lean#L40) · [第 38 条 · 罚款区间](条文补录001.lean#L363) · [第 39 条 · 罚款区间](条文补录001.lean#L376) · [第 40 条 · 罚款区间](条文补录001.lean#L390) · [第 41 条 · 罚款区间](数值规则.lean#L51) · [第 42 条 · 罚款区间](条文补录001.lean#L403) · [第 43 条 · 罚款区间](条文补录001.lean#L418) · [第 44 条 · 罚款区间](条文补录001.lean#L433) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L52) · [46](玉林市南流江流域水环境保护条例.lean#L105) |
| [玉林市城市市容和环境卫生管理条例](原文/玉林市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L130) · [3](玉林市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 义务](行为规范001.lean#L123) · [第 6 条 · 义务](行为规范001.lean#L127) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 8 条 · 义务](行为规范001.lean#L131) · [第 9 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 11 条 · 主体权利行使](条文补录901.lean#L25) · [第 12 条 · 并列两项任务](条文补录1101.lean#L104) · [第 13 条 · 决定审批主体](条文补录2201.lean#L64) · [第 14 条 · 决定审批主体](条文补录2201.lean#L77) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 19 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 20 条 · 标准规范核对](条文补录1401.lean#L39) · [第 21 条 · 标准规范核对](条文补录1401.lean#L52) · [第 22 条 · 条件义务](条文补录401.lean#L54) · [第 23 条 · 分项义务](条文补录301.lean#L146) · [第 24 条 · 普遍禁止](条文补录701.lean#L79) · [第 25 条 · 标准规范核对](条文补录1401.lean#L65) · [第 26 条 · 禁止](行为规范001.lean#L135) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 28 条 · 禁止](行为规范001.lean#L139) · [第 29 条 · 义务](行为规范001.lean#L143) · [第 30 条 · 分项义务](条文补录301.lean#L165) · [第 31 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [32](玉林市城市市容和环境卫生管理条例.lean#L22) · [第 33 条 · 普遍义务](条文补录701.lean#L92) · [第 34 条 · 义务](行为规范001.lean#L147) · [第 35 条 · 义务](行为规范001.lean#L151) · [第 36 条 · 禁止行为](条文补录001.lean#L446) · [第 37 条 · 明示途径核对](条文补录2701.lean#L38) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 39 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 40 条 · 分项义务](条文补录301.lean#L183) · [第 41 条 · 分项义务](条文补录301.lean#L205) · [42](玉林市城市市容和环境卫生管理条例.lean#L33) · [第 43 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 44 条 · 数量下限](条文补录101.lean#L13) · [第 45 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 46 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 47 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 48 条 · 直接负责事项](条文补录801.lean#L86) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 50 条 · 义务](行为规范001.lean#L155) · [第 51 条 · 义务](行为规范001.lean#L159) · [第 52 条 · 责任转致核对](条文补录3301.lean#L54) · [第 53 条 · 罚款区间](条文补录001.lean#L465) · [第 54 条 · 任一情形](条文补录001.lean#L483) · [第 55 条 · 罚款区间](条文补录001.lean#L501) · [第 56 条 · 罚款区间](条文补录001.lean#L518) · [第 57 条 · 罚款区间](条文补录001.lean#L535) · [第 58 条 · 罚款区间](条文补录001.lean#L549) · [第 59 条 · 罚款区间](条文补录001.lean#L563) · [第 60 条 · 罚款区间](数值规则.lean#L64) · [61](玉林市城市市容和环境卫生管理条例.lean#L49) · [第 62 条 · 罚款区间](条文补录001.lean#L577) · [第 63 条 · 罚款区间](条文补录001.lean#L590) · [第 64 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 65 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 66 条 · 何时开始施行](条文补录14201.lean#L14) |
| [玉林市城市绿化条例](原文/玉林市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c9ef44600f6) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 4 条 · 并列两项任务](条文补录1101.lean#L117) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 7 条 · 义务](行为规范001.lean#L166) · [第 8 条 · 比例下限](条文补录101.lean#L25) · [第 9 条 · 比例下限](条文补录101.lean#L39) · [第 10 条 · 条件义务](条文补录401.lean#L67) · [第 11 条 · 义务](行为规范001.lean#L170) · [第 12 条 · 阶段义务](条文补录501.lean#L15) · [13](玉林市城市绿化条例.lean#L11) · [第 14 条 · 禁止](行为规范001.lean#L174) · [第 15 条 · 禁止](行为规范001.lean#L178) · [第 16 条 · 条件义务](条文补录401.lean#L80) · [第 17 条 · 禁止行为](条文补录001.lean#L603) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 19 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 21 条 · 列举情形之一](条文补录301.lean#L224) · [第 22 条 · 工作日数余量](条文补录001.lean#L623) · [第 23 条 · 责任转致核对](条文补录3301.lean#L82) · [第 24 条 · 限期指令核对](条文补录2601.lean#L12) · [第 25 条 · 分句条件义务](条文补录601.lean#L40) · [第 26 条 · 分句条件义务](条文补录601.lean#L53) · [第 27 条 · 罚款区间](条文补录001.lean#L636) · [第 28 条 · 罚款区间](数值规则.lean#L77) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 32 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 33 条 · 何时开始施行](条文补录001.lean#L649) |
| [玉林市禁止生产销售使用含磷洗涤用品条例](原文/玉林市禁止生产销售使用含磷洗涤用品条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d0b2af157fb8) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 3 条 · 层级履行核对](条文补录4701.lean#L163) · [4](玉林市禁止生产销售使用含磷洗涤用品条例.lean#L11) · [第 5 条 · 层级履行核对](条文补录4701.lean#L178) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L195) · [8](玉林市禁止生产销售使用含磷洗涤用品条例.lean#L23) · [第 9 条 · 并列义务](条文补录401.lean#L93) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 11 条 · 条件权利行使](条文补录901.lean#L51) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 13 条 · 责任转致核对](条文补录3301.lean#L96) · [第 14 条 · 罚款区间](数值规则.lean#L105) · [15](玉林市禁止生产销售使用含磷洗涤用品条例.lean#L35) · [第 16 条 · 责令事项核对](条文补录2601.lean#L26) · [17](玉林市禁止生产销售使用含磷洗涤用品条例.lean#L47) · [第 18 条 · 何时开始施行](条文补录001.lean#L675) |
| [玉林市立法条例](原文/玉林市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f) | 86 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 8 条 · 加强工作](条文补录1701.lean#L90) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 10 条 · 另有规定转致核对](条文补录3301.lean#L110) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 12 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 15 条 · 义务](行为规范001.lean#L210) · [第 16 条 · 义务](行为规范001.lean#L214) · [第 17 条 · 义务](行为规范001.lean#L218) · [第 18 条 · 条件义务](条文补录401.lean#L106) · [第 19 条 · 决定审批主体](条文补录2201.lean#L90) · [第 20 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 21 条 · 行动时效性核对](条文补录2501.lean#L91) · [第 22 条 · 事前履责分支核对](条文补录3701.lean#L40) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 24 条 · 阶段义务](条文补录501.lean#L28) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 26 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 27 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 29 条 · 派员职责核对](条文补录2801.lean#L65) · [第 30 条 · 决定审批主体](条文补录2201.lean#L103) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 35 条 · 过半数](条文补录101.lean#L57) · [第 36 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 37 条 · 条件义务](条文补录401.lean#L119) · [第 38 条 · 日数余量](条文补录001.lean#L701) · [第 39 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 41 条 · 过半数](条文补录101.lean#L70) · [第 42 条 · 报告报送要求](条文补录2401.lean#L37) · [第 43 条 · 可选决策程序](条文补录3101.lean#L40) · [第 44 条 · 可选办理方式](条文补录3101.lean#L54) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 46 条 · 派员职责核对](条文补录2801.lean#L78) · [第 47 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 48 条 · 条件义务](条文补录401.lean#L132) · [第 49 条 · 条件义务](条文补录401.lean#L145) · [第 50 条 · 报告报送要求](条文补录2401.lean#L50) · [51](玉林市立法条例.lean#L13) · [第 52 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 53 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 54 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 55 条 · 可选决策程序](条文补录3101.lean#L68) · [第 56 条 · 日数余量](条文补录001.lean#L715) · [第 57 条 · 义务](行为规范001.lean#L222) · [第 58 条 · 办理管理主体](条文补录2201.lean#L116) · [第 59 条 · 条件义务](条文补录401.lean#L158) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 61 条 · 限定方式与选择办理](条文补录13801.lean#L11) · [第 62 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 63 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 64 条 · 过半数](条文补录101.lean#L84) · [第 65 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 66 条 · 日数余量](条文补录001.lean#L729) · [第 67 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 68 条 · 条件许可行为](条文补录901.lean#L64) · [第 69 条 · 条件许可行为](条文补录901.lean#L77) · [第 70 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 71 条 · 主体权利行使](条文补录901.lean#L90) · [72](玉林市立法条例.lean#L45) · [第 73 条 · 及时办理](条文补录1201.lean#L182) · [第 74 条 · 条件义务](条文补录401.lean#L171) · [第 75 条 · 直接负责事项](条文补录801.lean#L131) · [第 76 条 · 条件义务](条文补录401.lean#L184) · [第 77 条 · 主体许可行为](条文补录901.lean#L103) · [第 78 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 79 条 · 义务](行为规范001.lean#L226) · [第 80 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 81 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 82 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 83 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 84 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 85 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 86 条 · 何时开始施行](条文补录14201.lean#L28) |
| [玉林市绩效管理条例](原文/玉林市绩效管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L279) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 5 条 · 并列两项任务](条文补录1101.lean#L273) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 7 条 · 义务](行为规范001.lean#L233) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 10 条 · 直接负责事项](条文补录801.lean#L146) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 12 条 · 并列两项任务](条文补录1101.lean#L286) · [第 13 条 · 义务](行为规范001.lean#L237) · [第 14 条 · 期限余量](数值规则.lean#L134) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 16 条 · 义务](行为规范001.lean#L241) · [第 17 条 · 义务](行为规范001.lean#L245) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 19 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 20 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 21 条 · 并列义务](条文补录401.lean#L197) · [第 22 条 · 并列行为核对](条文补录2301.lean#L54) · [第 23 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 24 条 · 义务](行为规范001.lean#L249) · [第 25 条 · 义务](行为规范001.lean#L253) · [第 26 条 · 加强工作](条文补录1701.lean#L103) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 28 条 · 义务限定核对·原则要求](条文补录10001.lean#L54) · [29](玉林市绩效管理条例.lean#L11) · [第 30 条 · 法律法规转致](条文补录1001.lean#L130) · [第 31 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 32 条 · 任一情形](条文补录001.lean#L742) · [第 33 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 34 条 · 何时开始施行](条文补录001.lean#L759) |
| [玉林市苏烟水库饮用水水源保护条例](原文/玉林市苏烟水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca3cdc410eb2) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [3](玉林市苏烟水库饮用水水源保护条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L260) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 6 条 · 分项义务](条文补录301.lean#L296) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 11 条 · 并列义务](条文补录401.lean#L210) · [第 12 条 · 禁止行为](条文补录001.lean#L772) · [第 13 条 · 禁止行为](条文补录001.lean#L797) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 15 条 · 义务](行为规范001.lean#L264) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 17 条 · 义务](行为规范001.lean#L268) · [第 18 条 · 组织活动](条文补录1701.lean#L116) · [第 19 条 · 标准规范核对](条文补录1401.lean#L78) · [第 20 条 · 立即办理](条文补录1201.lean#L195) · [第 21 条 · 责任转致核对](条文补录3301.lean#L124) · [第 22 条 · 罚款区间](条文补录001.lean#L817) · [第 23 条 · 罚款区间](条文补录001.lean#L830) · [第 24 条 · 罚款区间](条文补录001.lean#L845) · [第 25 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 26 条 · 罚款区间](数值规则.lean#L148) · [第 27 条 · 罚款区间](条文补录001.lean#L858) · [第 28 条 · 罚款区间](条文补录001.lean#L871) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 30 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 31 条 · 何时开始施行](条文补录001.lean#L884) |
| [玉林市销售燃放烟花爆竹管理条例](原文/玉林市销售燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f556ae60263) | 20 | [1](玉林市销售燃放烟花爆竹管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L317) · [第 3 条 · 并列两项任务](条文补录1101.lean#L299) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [5](玉林市销售燃放烟花爆竹管理条例.lean#L22) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [7](玉林市销售燃放烟花爆竹管理条例.lean#L37) · [8](玉林市销售燃放烟花爆竹管理条例.lean#L48) · [第 9 条 · 及时办理](条文补录1201.lean#L208) · [10](玉林市销售燃放烟花爆竹管理条例.lean#L70) · [第 11 条 · 分项义务](条文补录301.lean#L333) · [12](玉林市销售燃放烟花爆竹管理条例.lean#L82) · [第 13 条 · 分句条件义务](条文补录601.lean#L79) · [第 14 条 · 分句条件义务](条文补录601.lean#L92) · [第 15 条 · 责任转致核对](条文补录3301.lean#L138) · [第 16 条 · 罚款区间](条文补录001.lean#L897) · [第 17 条 · 罚款区间](数值规则.lean#L161) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 20 条 · 何时开始施行](条文补录001.lean#L911) |
| [玉林市优化营商环境规定](原文/玉林市优化营商环境规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接负责事项](条文补录801.lean#L26) · [第 3 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 层级履行核对](条文补录4701.lean#L13) · [第 6 条 · 并列四项任务](条文补录1101.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L59) · [第 8 条 · 并列三项任务](条文补录1101.lean#L39) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 12 条 · 职责分工事项](条文补录801.lean#L41) · [第 13 条 · 义务](行为规范001.lean#L63) · [第 14 条 · 层级履行核对](条文补录4701.lean#L28) · [第 15 条 · 并列两项任务](条文补录1101.lean#L52) · [第 16 条 · 加强工作](条文补录1701.lean#L38) · [第 17 条 · 办理管理主体](条文补录2201.lean#L38) · [第 18 条 · 逐年办理](条文补录1201.lean#L39) · [第 19 条 · 何时开始施行](条文补录001.lean#L180) |
| [玉林市文化和旅游融合发展促进条例](原文/玉林市文化和旅游融合发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L246) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 7 条 · 义务](行为规范001.lean#L185) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 9 条 · 会同办理](条文补录1201.lean#L143) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 11 条 · 周期办理](条文补录1201.lean#L156) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 14 条 · 加强工作](条文补录1701.lean#L77) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 20 条 · 层级履行核对](条文补录4701.lean#L103) · [第 21 条 · 并列四项任务](条文补录1101.lean#L130) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 23 条 · 层级履行核对](条文补录4701.lean#L118) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 27 条 · 并列三项任务](条文补录1101.lean#L143) · [第 28 条 · 结合情形核对](条文补录2701.lean#L51) · [第 29 条 · 并列行为核对](条文补录2301.lean#L40) · [第 30 条 · 并列两项任务](条文补录1101.lean#L156) · [第 31 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 32 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L129) · [34](施行日期.lean#L1) |
| [玉林市法治乡村建设促进条例](原文/玉林市法治乡村建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 层级职责核对](条文补录4701.lean#L133) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L192) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 8 条 · 分句条件义务](条文补录601.lean#L66) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 10 条 · 期限余量](数值规则.lean#L90) · [第 11 条 · 并列三项任务](条文补录1101.lean#L169) · [第 12 条 · 并列三项任务](条文补录1101.lean#L182) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 14 条 · 层级履行核对](条文补录4701.lean#L148) · [第 15 条 · 并列三项任务](条文补录1101.lean#L195) · [第 16 条 · 并列两项任务](条文补录1101.lean#L208) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 19 条 · 逐年办理](条文补录1201.lean#L169) · [第 20 条 · 主体许可行为](条文补录901.lean#L38) · [第 21 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 22 条 · 何时开始施行](条文补录001.lean#L662) |
| [玉林市秸秆露天禁烧和综合利用管理条例](原文/玉林市秸秆露天禁烧和综合利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a9007d944d8) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L262) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 鼓励事项](条文补录1501.lean#L110) · [第 7 条 · 义务](行为规范001.lean#L199) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 9 条 · 层级履行核对](条文补录4701.lean#L193) · [第 10 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 11 条 · 制定文件](条文补录1601.lean#L168) · [第 12 条 · 义务](行为规范001.lean#L203) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 14 条 · 并列三项任务](条文补录1101.lean#L221) · [第 15 条 · 办理程度核对](条文补录2501.lean#L65) · [第 16 条 · 并列两项任务](条文补录1101.lean#L234) · [第 17 条 · 并列两项任务](条文补录1101.lean#L247) · [第 18 条 · 层级履行核对](条文补录4701.lean#L208) · [第 19 条 · 办理程度核对](条文补录2501.lean#L78) · [第 20 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 21 条 · 并列五项任务](条文补录1101.lean#L260) · [第 22 条 · 层级履行核对](条文补录4701.lean#L223) · [第 23 条 · 法律法规转致](条文补录1001.lean#L104) · [第 24 条 · 罚款区间](数值规则.lean#L121) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 26 条 · 何时开始施行](条文补录001.lean#L688) |
