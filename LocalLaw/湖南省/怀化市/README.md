# 怀化市地方性法规

[返回湖南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 409 / 409 个可计条号，其中 394 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [怀化市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073)

索引公布日 2018-04-18，施行日 2018-04-18。

> 第四条　规定本行政区域特别重大事项的地方性法规，应当由市人民代表大会制定。
> 市人民代表大会常务委员会制定除应当由市人民代表大会制定的地方性法规以外的其他地方性法规;在市人民代表大会闭会期间，可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。

[第 4 条 · 常委会部分补充修改市人大制定的地方性法规 · 查看 Lean 形式化](怀化市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会部分补充修改市人大制定的地方性法规。市人大闭会时可作部分补充修改，且不得抵触该法规基本原则。 -/
def permitsPartialChange (assemblyInRecess conflictsWithPrinciples : Bool) : Bool :=
  assemblyInRecess && !conflictsWithPrinciples
theorem conflictBarsPartialChange (assemblyInRecess : Bool) :
    permitsPartialChange assemblyInRecess true = false := by
  cases assemblyInRecess <;> decide
example : permitsPartialChange true false = true := by decide
example : permitsPartialChange false false = false := by decide
```

</details>

> 第二十条　常务委员会会议审议地方性法规案，主要审议地方性法规草案是否与宪法、法律、行政法规和省本级地方性法规相抵触，是否符合本市实际。

[第 20 条 · 常委会会议主要审议事项 · 查看 Lean 形式化](怀化市人民代表大会及其常务委员会立法条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议主要审议事项。审议草案是否与宪法、法律、行政法规和省本级地方性法规相抵触，以及是否符合本市实际 -/
structure DraftReview where
  conflictsWithConstitution : Bool
  conflictsWithNationalLaw : Bool
  conflictsWithAdministrativeRegulation : Bool
  conflictsWithProvinceLevelLocalRegulation : Bool
  fitsCityCircumstances : Bool

def favorableFindingsOnPrincipalQuestions (draft : DraftReview) : Prop :=
  draft.conflictsWithConstitution = false ∧
  draft.conflictsWithNationalLaw = false ∧
  draft.conflictsWithAdministrativeRegulation = false ∧
  draft.conflictsWithProvinceLevelLocalRegulation = false ∧
  draft.fitsCityCircumstances = true

theorem provincialConflictPreventsFavorableFindings {draft : DraftReview}
    (conflict : draft.conflictsWithProvinceLevelLocalRegulation = true) :
    ¬ favorableFindingsOnPrincipalQuestions draft := by
  intro h
  have impossible : true = false := conflict.symm.trans h.2.2.2.1
  contradiction

example : favorableFindingsOnPrincipalQuestions ⟨false, false, false, false, true⟩ := by
  unfold favorableFindingsOnPrincipalQuestions
  decide
example : ¬ favorableFindingsOnPrincipalQuestions ⟨false, false, false, true, true⟩ :=
  provincialConflictPreventsFavorableFindings rfl
example : ¬ favorableFindingsOnPrincipalQuestions ⟨false, false, false, false, false⟩ := by
  unfold favorableFindingsOnPrincipalQuestions
  decide
```

</details>

### [怀化市促进快递业发展若干规定](https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3)

索引公布日 2024-06-13，施行日 2024-09-01。

> 第五条　市、县（市、区）公安机关交通管理部门和城市管理主管部门应当会同快递业主管部门，在城市道路划定快递服务车辆临时停靠点，设置醒目标识，临时停靠时间不得超过三十分钟。

[第 5 条 · 临时停靠时间 · 查看 Lean 形式化](怀化市促进快递业发展若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时停靠时间。城市道路上划定的快递服务车辆临时停靠点适用三十分钟上限。 -/
def withinStopLimit (minutes : Nat) : Bool :=
  minutes ≤ 30

theorem thirtyMinutesWithinLimit : withinStopLimit 30 = true := rfl

example : withinStopLimit 29 = true := rfl
example : withinStopLimit 31 = false := rfl
```

</details>

### [怀化市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3)

索引公布日 2026-08-25，施行日 2026-08-25。

> 第三十八条　违反本条例第十六条规定，占用小区出入通道停放车辆影响城市市容的，责令改正，可以处警告或者一百元罚款。

[第 38 条 · 占用小区出入通道停放车辆并影响市容 · 查看 Lean 形式化](怀化市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 占用小区出入通道停放车辆并影响市容。违反第十六条并满足所列表现的应责令改正，可处警告或一百元罚款。 -/
def parkingCorrectionDue (violatesArt16 occupiesAccess affectsAppearance : Bool) : Bool :=
  violatesArt16 && occupiesAccess && affectsAppearance
def parkingSanctions (violatesArt16 occupiesAccess affectsAppearance : Bool) :
    Bool × Option Nat :=
  if parkingCorrectionDue violatesArt16 occupiesAccess affectsAppearance then
    (true, some 100)
  else
    (false, none)
theorem correctionImpliesOptions (v o a : Bool)
    (h : parkingCorrectionDue v o a = true) : parkingSanctions v o a = (true, some 100) := by
  simp [parkingSanctions, h]
example : parkingSanctions true true true = (true, some 100) := by decide
example : parkingSanctions true true false = (false, none) := by decide
```

</details>

### [怀化市平安建设源头治理若干规定](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ee7359547570)

索引公布日 2024-08-29，施行日 2024-10-01。

> 第六条　市、县（市、区）平安建设管理机构应当加强社会治理信息系统建设、运用和管理，高效汇集矛盾纠纷各类相关数据信息，实现分级分类处置，推动线上线下有机联动，提升风险研判、矛盾化解、治安防控的信息化水平。

[第 6 条 · 市、县（市、区）平安建设管理机构的社会治理信息系统工作 · 查看 Lean 形式化](怀化市平安建设源头治理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（市、区）平安建设管理机构的社会治理信息系统工作。机构应建设、运用和管理信息系统，汇集矛盾纠纷相关数据，实行分级分类处置，并推动线上线下联动。 -/
def disputeInformationWorkflow
    (systemBuilt systemUsed systemManaged dataCollected
      handledByTier handledByCategory channelsCoordinated : Bool) : Bool :=
  systemBuilt && systemUsed && systemManaged && dataCollected &&
    handledByTier && handledByCategory && channelsCoordinated

theorem classificationRequiredForDisputeWorkflow
    (built used managed collected tiered coordinated : Bool) :
    disputeInformationWorkflow built used managed collected tiered false coordinated = false := by
  simp [disputeInformationWorkflow]

example : disputeInformationWorkflow true true true true true true true = true := by decide
example : disputeInformationWorkflow true true true true false true true = false := by decide
```

</details>

### [怀化市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b)

索引公布日 2026-08-25，施行日 2026-08-25。

> 第八条　实行监理的建设工程，监理单位应当按照有关技术标准将扬尘污染防治纳入工程监理范围，对施工单位未按扬尘污染防治实施方案施工的，应当要求施工单位立即改正，并及时报告工程建设单位和有关主管部门。

[第 8 条 · 实行监理的建设工程中施工偏离防尘实施方案 · 查看 Lean 形式化](怀化市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实行监理的建设工程中施工偏离防尘实施方案。监理单位应要求立即改正，并及时报告建设单位和主管部门。 -/
def responseDuties (supervised deviates : Bool) : Bool × Bool × Bool :=
  let triggered := supervised && deviates
  (triggered, triggered, triggered)
theorem deviationTriggersAll : responseDuties true true = (true, true, true) := rfl
example : (responseDuties true true).2.2 = true := by decide
example : responseDuties true false = (false, false, false) := by decide
```

</details>

> 第十六条　公路管理机构应当按照技术规范和操作规程对公路进行养护保洁，并符合下列要求：
> （一）公路两侧边沟排水通畅，路肩低于路面；
> （二）破损路面及时修复，路面切割、破碎等作业采取相应防尘措施；
> （三）采用人工洒水、清扫或者使用高压清扫车冲刷清扫，确保路面清洁。

[第 16 条 · 公路养护保洁的管理职责及明示要求 · 查看 Lean 形式化](怀化市扬尘污染防治条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公路养护保洁的管理职责及明示要求。公路管理机构应按技术规范和操作规程养护保洁，保证边沟畅通、路肩低于路面、及时修复破损、相关作业采取防尘措施，并按所列方式保持路面清洁 -/
structure RoadMaintenance where
  conformsToTechnicalStandards : Bool
  conformsToOperatingProcedures : Bool
  sideDitchesDrain : Bool
  shouldersBelowRoadSurface : Bool
  damageRepairedTimely : Bool
  relevantWorkHasDustControls : Bool
  manualWatering : Bool
  sweeping : Bool
  highPressureSweeperCleaning : Bool
  roadSurfaceClean : Bool

def compliesWithRoadMaintenanceRule (m : RoadMaintenance) : Prop :=
  (m.conformsToTechnicalStandards = true ∧ m.conformsToOperatingProcedures = true) ∧
  (m.sideDitchesDrain = true ∧ m.shouldersBelowRoadSurface = true) ∧
  (m.damageRepairedTimely = true ∧ m.relevantWorkHasDustControls = true) ∧
  (m.manualWatering = true ∨ m.sweeping = true ∨ m.highPressureSweeperCleaning = true) ∧
  m.roadSurfaceClean = true

theorem drainageAndShoulderAreRequired {m : RoadMaintenance}
    (h : compliesWithRoadMaintenanceRule m) :
    m.sideDitchesDrain = true ∧ m.shouldersBelowRoadSurface = true := h.2.1

example : compliesWithRoadMaintenanceRule
    ⟨true, true, true, true, true, true, false, false, true, true⟩ := by
  unfold compliesWithRoadMaintenanceRule
  decide
example : ¬ compliesWithRoadMaintenanceRule
    ⟨true, true, true, false, true, true, false, false, true, true⟩ := by
  unfold compliesWithRoadMaintenanceRule
  decide
```

</details>

> 第二十五条　对违反扬尘污染防治法律法规受到处罚的企业事业单位及其负责人，相关主管部门应当将其违法信息录入市场主体信用信息公示系统。

[第 25 条 · 企业事业单位及其负责人受扬尘污染防治违法处罚 · 查看 Lean 形式化](怀化市扬尘污染防治条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业事业单位及其负责人受扬尘污染防治违法处罚。相关主管部门应将该违法信息录入市场主体信用信息公示系统。 -/
def creditEntryDue (coveredSubject dustViolation penalizedForViolation : Bool) : Bool :=
  coveredSubject && dustViolation && penalizedForViolation
theorem unpenalizedNoEntry (coveredSubject dustViolation : Bool) :
    creditEntryDue coveredSubject dustViolation false = false := by
  cases coveredSubject <;> cases dustViolation <;> decide
example : creditEntryDue true true true = true := by decide
example : creditEntryDue true false true = false := by decide
```

</details>

### [怀化市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6)

索引公布日 2021-10-08，施行日 2022-01-01。

> 第十条　下列公共建筑停车设施未达到停车设施配建标准的，应当在改建、扩建时补建：
> （一）火车站、机场、客运站等交通枢纽；
> （二）学校、幼儿园、医院、体育（场）馆、影（剧）院、图书馆、展览馆和博物馆；
> （三）公园、旅游景点；
> （四）集贸市场、商业街区和大中型商场、宾馆、饭店、休闲娱乐场所、商务办公场所;
> （五）承担行政、司法事务的办公场所；
> （六）应当补建停车设施的其他场所。

[第 10 条 · 列举或依法应当补建的公共建筑停车设施 · 查看 Lean 形式化](怀化市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举或依法应当补建的公共建筑停车设施。此类设施未达配建标准且公共建筑改建或扩建时应补建。 -/
def supplementDue (covered belowStandard rebuild expand : Bool) : Bool :=
  covered && belowStandard && (rebuild || expand)
theorem noWorkNoSupplement (covered belowStandard : Bool) :
    supplementDue covered belowStandard false false = false := by
  cases covered <;> cases belowStandard <;> decide
example : supplementDue true true false true = true := by decide
example : supplementDue true false true false = false := by decide
```

</details>

> 第十八条　鼓励单位或者个人开展停车泊位错时共享，停车设施管理者应当予以支持和配合。
> 具备条件的国家机关、企业事业单位、社会团体办公场所的专用停车场应当向社会开放。
> 住宅小区在满足本小区居民停车需求的情况下，可以将专用停车场有偿向社会开放。住宅小区内部无法满足停车需求的，公安机关交通管理部门可以协调周边停车设施，实行居住时段停车议价收费。

[第 18 条 · 住宅小区专用停车场对社会有偿开放 · 查看 Lean 形式化](怀化市机动车停车条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区专用停车场对社会有偿开放。满足本小区居民停车需求时，可有偿向社会开放。 -/
def permitsPaidOpening (residentialDedicated demandMet : Bool) : Bool :=
  residentialDedicated && demandMet
theorem paidOpeningWhenDemandMet (demandMet : Bool) :
    permitsPaidOpening true demandMet = demandMet := rfl
example : permitsPaidOpening true true = true := by decide
example : permitsPaidOpening true false = false := by decide
```

</details>

### [怀化市村庄规划和村民建房管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb)

索引公布日 2020-06-22，施行日 2020-07-01。

> 第二条　城市和乡、镇规划区以外村庄规划的制定、实施、修改，以及村民住房建设的管理等活动，适用本条例。

[第 2 条 · 村庄规划适用范围 · 查看 Lean 形式化](怀化市村庄规划和村民建房管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村庄规划适用范围。城市和乡、镇规划区以外的村庄规划制定、实施和修改适用本条例。 -/
def coversVillagePlanning (urban township villagePlanning : Bool) : Bool :=
  !urban && !township && villagePlanning

theorem urbanPlanningExcluded (township villagePlanning : Bool) :
    coversVillagePlanning true township villagePlanning = false := rfl

example : coversVillagePlanning false false true = true := rfl
example : coversVillagePlanning false true true = false := rfl
```

</details>

> 第十一条　村民建房应当集约节约用地，优先利用原有的住宅用地、空闲地、荒山荒地，不得擅自占用耕地建房，不得占用永久基本农田。

[第 11 条 · 村民建房用地禁限 · 查看 Lean 形式化](怀化市村庄规划和村民建房管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民建房用地禁限。不得占用永久基本农田，不得擅自占用耕地建房。 -/
def passesFarmlandRestrictions (permanent farmland authorized : Bool) : Bool :=
  !permanent && (!farmland || authorized)

theorem permanentFarmlandExcluded (farmland authorized : Bool) :
    passesFarmlandRestrictions true farmland authorized = false := rfl

example : passesFarmlandRestrictions false true true = true := rfl
example : passesFarmlandRestrictions false true false = false := rfl
```

</details>

### [怀化市柑橘产业高质量发展若干规定](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9)

索引公布日 2026-01-29，施行日 2026-03-01。

> 第三条　鼓励和支持柑橘生产经营者成立行业协会，健全行业规范，加强行业自律和诚信建设，开展技术指导、信息咨询、品质评价、品牌推介、市场拓展等服务。
> 行业协会、柑橘产地村（居）民委员会应当将柑橘黄龙病防控、最早采摘销售、新品种引进和抵制违禁农业投入品的使用等关系柑橘产业发展和安全的重大事项，依法纳入行业协会章程或者村规民约（居民公约）实行约束。
> 鼓励和支持行业协会、专业合作社、企业等组织组建柑橘社会化服务团队，开展修剪疏果、病虫害防治和智能设备技术应用等专业化服务。

[第 3 条 · 行业自律程序 · 查看 Lean 形式化](怀化市柑橘产业高质量发展若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行业自律程序。行业协会应依法将最早采摘销售事项纳入章程约束。 -/
def needsHarvestRule (association charterIncludesRule : Bool) : Bool :=
  association && !charterIncludesRule

theorem associationOmission : needsHarvestRule true false = true := rfl

example : needsHarvestRule true true = false := rfl
example : needsHarvestRule true false = true := rfl
```

</details>

> 第五条　鼓励和支持充分利用本地柑橘种质资源，按照鲜食、加工、观赏等方向开展多样化、特色化育种研究。选育本地新品种应当注重增强抗病性和抗退化能力。
> 从省外引进的新品种应当加强生态适应性、优良性和是否携带重大病虫害的观察和评估。县（市、区）人民政府农业农村主管部门和行业协会应当加强对新品种引进观察评估的指导。
> 积极引导老旧果园进行品种更新和提质改造，支持建设新品种种苗繁育和种植示范园。
> 柑橘生产经营者应当加强栽培管理等标准化技术的推广应用，优先采用物理防治、生物防治等绿色防控技术，大力推进农药化肥减量，提升柑橘品质和安全水平。

[第 5 条 · 省外新品种引进的指导职责 · 查看 Lean 形式化](怀化市柑橘产业高质量发展若干规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省外新品种引进的指导职责。县级农业农村主管部门和行业协会对从省外引进的新品种观察评估加强指导。 -/
def guidesIntroductionReview (countyAgriculture association externalNewVariety : Bool) : Bool :=
  (countyAgriculture || association) && externalNewVariety

theorem associationGuidesIntroduction :
    guidesIntroductionReview false true true = true := rfl

example : guidesIntroductionReview true false true = true := rfl
example : guidesIntroductionReview true false false = false := rfl
```

</details>

> 第七条　市、县（市、区）人民政府应当建立健全柑橘黄龙病等重大病虫害监测预警、群防群治、统防统治、联防联控和应急处置机制。
> 在柑橘冬春季清园和新梢萌发等柑橘木虱发生关键期，市人民政府农业农村主管部门应当在县域之间毗邻区域组织开展联防联控，县（市、区）人民政府农业农村主管部门应当组织开展统防统治，有效减少传病媒介种群数量。
> 柑橘种苗繁育者应当按照无病毒苗木繁育规程做好苗木繁育工作。柑橘种植应当使用脱毒苗木。
> 柑橘种植者、种苗繁育者应当及时对种植范围内的柑橘木虱开展常态化防治，按要求做好统防统治和联防联控；柑橘种植区域周边一千五百米范围内的其他柑橘木虱寄主植物种植者，应当及时对种植范围内的柑橘木虱开展有效防治。对县级以上植物检疫检测机构认定发生柑橘黄龙病的，应当在除治柑橘木虱后及时无害化清除病苗或者病树。

[第 7 条 · 政府机制建设职责 · 查看 Lean 形式化](怀化市柑橘产业高质量发展若干规定.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府机制建设职责。市、县级人民政府承担建立健全所列行政机制的职责。 -/
inductive GovernmentLevel where
  | city | county | township

def establishesMechanisms : GovernmentLevel → Bool
  | .city | .county => true
  | .township => false

theorem countyEstablishesMechanisms : establishesMechanisms .county = true := rfl

example : establishesMechanisms .city = true := rfl
example : establishesMechanisms .township = false := rfl
```

</details>

> 第十三条　市、柑橘主产区人民政府应当安排柑橘产业高质量发展专项资金，重点支持高标准基地建设、重大病虫害防控、技术创新、品种改良、种质资源保护、龙头企业培育、品牌建设以及社会化服务等。
> 鼓励银行业金融机构积极创新开发适合柑橘产业发展的信贷产品，提供全产业链金融服务。鼓励融资担保机构为符合条件的柑橘生产经营者提供贷款担保。
> 鼓励保险机构开发适合柑橘产业发展的保险产品，支持将柑橘保险纳入政策性补贴范围，引导柑橘生产经营者积极参加保险。

[第 13 条 · 专项资金安排主体 · 查看 Lean 形式化](怀化市柑橘产业高质量发展若干规定.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项资金安排主体。市及柑橘主产区人民政府应安排专项资金。 -/
def allocatesSpecialFunds (city mainProducingArea : Bool) : Bool :=
  city || mainProducingArea

theorem producingAreaAllocatesFunds : allocatesSpecialFunds false true = true := rfl

example : allocatesSpecialFunds true false = true := rfl
example : allocatesSpecialFunds false false = false := rfl
```

</details>

### [怀化市民族民间医药保护和促进条例](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c)

索引公布日 2023-06-16，施行日 2023-09-01。

> 第一条　根据《中华人民共和国中医药法》《中华人民共和国药品管理法》、国务院《乡村医生从业管理条例》《湖南省实施<中华人民共和国中医药法>办法》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 制定依据 · 查看 Lean 形式化](怀化市民族民间医药保护和促进条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。列明四部上位规范作为制定依据，并结合本市实际 -/
inductive LegalBasis
  | traditionalChineseMedicineLaw | drugAdministrationLaw
  | ruralDoctorsRegulations | hunanImplementationMeasures | other
  deriving DecidableEq

def expresslyCites (basis : LegalBasis) : Prop :=
  basis = .traditionalChineseMedicineLaw ∨ basis = .drugAdministrationLaw ∨
  basis = .ruralDoctorsRegulations ∨ basis = .hunanImplementationMeasures

theorem provincialMeasuresAreExpresslyCited :
    expresslyCites .hunanImplementationMeasures :=
  Or.inr (Or.inr (Or.inr rfl))

example : expresslyCites .drugAdministrationLaw := Or.inr (Or.inl rfl)
example : ¬ expresslyCites .other := by unfold expresslyCites; decide
```

</details>

> 第四条　市、县（市、区）人民政府应当将民族民间医药事业和产业发展纳入国民经济和社会发展规划，制定保护发展规划，将保护、传承、发展所需工作经费纳入本级财政预算，加强政策支持，加大资金投入。
> 市、县（市、区）人民政府中医药主管部门负责本行政区域的民族民间医药管理、保护和促进工作。
> 市、县（市、区）人民政府其他有关主管部门在各自职责范围内负责与民族民间医药管理、保护和促进有关的工作。

[第 4 条 · 第一款的规划和财政保障 · 查看 Lean 形式化](怀化市民族民间医药保护和促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的规划和财政保障。市、县级政府应纳入发展规划，制定保护发展规划，将所需工作经费纳入本级财政预算，并加强政策支持和资金投入。 -/
def protectionPlanningDone (inDevelopmentPlan protectionPlan localBudget
    strongerPolicySupport increasedFunding : Bool) : Bool :=
  inDevelopmentPlan && protectionPlan && localBudget && strongerPolicySupport && increasedFunding

theorem protectionPlanningIncludesLocalBudget (a b d e : Bool) :
    protectionPlanningDone a b false d e = false := by
  cases a <;> cases b <;> rfl

example : protectionPlanningDone true true true true true = true := rfl
example : protectionPlanningDone true false true true true = false := rfl
```

</details>

> 第八条　市、县（市、区）人民政府中医药主管部门应当对民族民间医药文化遗产开展调查、收集、整理工作。文化主管部门应当建立民族民间医药非物质文化遗产保护和传承机制，指导、帮助民族民间医药代表性项目列入非物质文化遗产代表性项目名录，分期分批确定代表性传承项目和传承人，采取认定、记录、建档等措施予以保护和传承。

[第 8 条 · 主管部门的文化遗产行政分工 · 查看 Lean 形式化](怀化市民族民间医药保护和促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门的文化遗产行政分工。中医药主管部门承担调查、收集、整理，文化主管部门建立保护和传承机制并指导、帮助代表性项目列入名录。 -/
def heritageActionsDone (investigated collected organized protectionMechanism
    listingAssistance : Bool) : Bool :=
  investigated && collected && organized && protectionMechanism && listingAssistance

theorem heritageActionsRequireInvestigation (b c d e : Bool) :
    heritageActionsDone false b c d e = false := rfl

example : heritageActionsDone true true true true true = true := rfl
example : heritageActionsDone true true true true false = false := rfl
```

</details>

> 第十二条　支持医疗机构充分吸收和利用民族民间医药疗效好的单方、偏方、验方、秘方以及炮制、制作技术，根据临床用药需要，依法炮制饮片和配制制剂，在指定医疗机构中使用。医疗机构对其炮制饮片和配制制剂的质量负责，保证用药安全。
> 在村医疗机构执业的中医医师、具备中药材知识和识别能力的乡村医生，按照国家有关规定可以自种、自采地产民族民间药材并在其执业活动中使用。

[第 12 条 · 第一款质量责任 · 查看 Lean 形式化](怀化市民族民间医药保护和促进条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款质量责任。医疗机构对由其自身炮制的饮片和配制的制剂承担质量责任 -/
inductive ProductType
  | preparedDecoctionPieces | formulatedPreparation | other
  deriving DecidableEq

def qualityResponsibility (isMedicalInstitution madeByInstitution : Bool)
    (product : ProductType) : Prop :=
  isMedicalInstitution = true ∧ madeByInstitution = true ∧
  (product = .preparedDecoctionPieces ∨ product = .formulatedPreparation)

theorem institutionOwnProductsCarryQualityResponsibility (product : ProductType)
    (h : product = .preparedDecoctionPieces ∨ product = .formulatedPreparation) :
    qualityResponsibility true true product := ⟨rfl, rfl, h⟩

example : qualityResponsibility true true .formulatedPreparation :=
  institutionOwnProductsCarryQualityResponsibility _ (Or.inr rfl)
example : ¬ qualityResponsibility true false .preparedDecoctionPieces := by
  unfold qualityResponsibility
  decide
```

</details>

> 第十九条　鼓励和支持高等院校、科研机构、医疗机构和制药企业加强民族民间医药单方、偏方、验方、秘方等的开发研究及应用，开展民族民间医药治病新方法、新技术攻关，研发民族民间药的新制剂。
> 引导和支持制药企业利用民族民间药制剂申请药品注册。

[第 19 条 · 受鼓励和支持的主体及注册支持 · 查看 Lean 形式化](怀化市民族民间医药保护和促进条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受鼓励和支持的主体及注册支持。高等院校、科研机构、医疗机构和制药企业是第一款列明的主体，第二款的药品注册申请支持指向制药企业 -/
inductive Organization
  | higherEducation | research | medical | pharmaceutical | other
  deriving DecidableEq

def expresslyNamedForResearchSupport (org : Organization) : Prop :=
  org = .higherEducation ∨ org = .research ∨
  org = .medical ∨ org = .pharmaceutical

def registrationSupport (org : Organization) (usesFolkMedicinePreparation : Bool) :
    Prop :=
  org = .pharmaceutical ∧ usesFolkMedicinePreparation = true

theorem registrationApplicantIsExpressResearchSupportRecipient
    {org : Organization} {usesFolkMedicinePreparation : Bool}
    (h : registrationSupport org usesFolkMedicinePreparation) :
    expresslyNamedForResearchSupport org :=
  Or.inr (Or.inr (Or.inr h.1))

example : registrationSupport .pharmaceutical true := ⟨rfl, rfl⟩
example : ¬ registrationSupport .medical true := by unfold registrationSupport; decide
example : ¬ registrationSupport .pharmaceutical false := by
  unfold registrationSupport
  decide
```

</details>

### [怀化市鹤中一体化发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4521d7106d1)

索引公布日 2024-01-30，施行日 2024-03-01。

> 第一条　怀化市鹤中一体化发展，是指《怀化市鹤中一体化发展规划》明确的鹤城区、中方县、怀化高新技术产业开发区、怀化国际陆港经济开发区以及相关毗邻区域，通过规划编制、基础设施建设、产业布局、城市管理、营商环境优化、公共服务、生态环境保护等相互协调与统一，推动形成基础设施和公共服务共建共享，城市功能合理布局、城乡深度融合、产业协同发展、要素有序自由流动、资源优势互补的区域高质量发展新格局。

[第 1 条 · 规划区域与协调 · 查看 Lean 形式化](怀化市鹤中一体化发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划区域与协调。规划明确的区域通过跨领域协调推动一体化。 -/
def coveredIntegration (inPlan coordinatesDevelopment : Bool) : Bool :=
  inPlan && coordinatesDevelopment

theorem outsidePlanExcluded (coordinatesDevelopment : Bool) :
    coveredIntegration false coordinatesDevelopment = false := rfl

example : coveredIntegration true true = true := rfl
example : coveredIntegration true false = false := rfl
```

</details>

> 第八条　市、规划区域内县级人民政府（管理委员会）应当引入优质公共服务资源，创新公共服务供给机制，高标准统筹建设教育、医疗、文化、体育、社会保障等公共服务设施，逐步推进区域内公共服务均衡化。

[第 8 条 · 公共服务行政协调 · 查看 Lean 形式化](怀化市鹤中一体化发展促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共服务行政协调。市及规划区域内的县级政府或管委会统筹公共服务设施建设。 -/
def coordinatesPublicFacilities (isCity isCountyLevel inPlanningArea : Bool) : Bool :=
  isCity || (isCountyLevel && inPlanningArea)

theorem outsideCountyExcluded :
    coordinatesPublicFacilities false true false = false := rfl

example : coordinatesPublicFacilities false true true = true := rfl
example : coordinatesPublicFacilities false true false = false := rfl
```

</details>

### [怀化市殡葬管理服务若干规定](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c41768bba5de8)

索引公布日 2026-01-29。

> 第九条　本规定自2026年3月1日起施行。

[第 9 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [怀化市人民代表大会及其常务委员会立法条例](原文/怀化市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 适用语境与履行义务](条文补录14405.lean#L11) · [第 3 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [4](怀化市人民代表大会及其常务委员会立法条例.lean#L11) · [第 5 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 7 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 8 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 10 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 11 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 13 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 15 条 · 过半数](条文补录101.lean#L13) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 19 条 · 条件授权分支核对](条文补录3701.lean#L12) · [20](怀化市人民代表大会及其常务委员会立法条例.lean#L35) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 22 条 · 阶段义务](条文补录501.lean#L15) · [第 23 条 · 条件义务](条文补录401.lean#L41) · [第 24 条 · 听取职责核对](条文补录2801.lean#L39) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 26 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 27 条 · 过半数](条文补录101.lean#L26) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 29 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 31 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 32 条 · 过半数](条文补录101.lean#L41) · [第 33 条 · 指定主体实际经办的核对](条文补录14404.lean#L10) · [第 34 条 · 决定审批主体](条文补录2201.lean#L12) · [第 35 条 · 办理管理主体](条文补录2201.lean#L25) · [第 36 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 38 条 · 并列行为核对](条文补录2301.lean#L12) · [第 39 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 40 条 · 分句条件义务](条文补录601.lean#L14) · [第 41 条 · 条件义务](条文补录401.lean#L54) · [第 42 条 · 条件义务](条文补录401.lean#L67) · [第 43 条 · 主体许可行为](条文补录901.lean#L12) · [第 44 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 45 条 · 主体许可行为](条文补录901.lean#L25) · [第 46 条 · 条件许可行为](条文补录901.lean#L38) · [第 47 条 · 公告发布主体](条文补录2201.lean#L38) · [第 48 条 · 指定事件之后的办理记录](条文补录14802.lean#L10) |
| [怀化市促进快递业发展若干规定](原文/怀化市促进快递业发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3) | 16 | [第 1 条 · 直接负责事项](条文补录801.lean#L26) · [第 2 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 3 条 · 并列义务](条文补录401.lean#L106) · [第 4 条 · 义务](行为规范001.lean#L52) · [5](怀化市促进快递业发展若干规定.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L56) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L60) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 10 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 11 条 · 条件许可行为](条文补录901.lean#L51) · [第 12 条 · 列举情形之一](条文补录301.lean#L67) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 14 条 · 罚款上限](条文补录101.lean#L84) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 16 条 · 何时开始施行](条文补录001.lean#L99) |
| [怀化市城市市容和环境卫生管理条例](原文/怀化市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L193) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 加强工作](条文补录1701.lean#L25) · [第 8 条 · 条件许可行为](条文补录901.lean#L64) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 10 条 · 阶段义务](条文补录501.lean#L41) · [第 11 条 · 分项义务](条文补录301.lean#L209) · [第 12 条 · 并列禁止记录核对](条文补录10101.lean#L72) · [第 13 条 · 禁止](行为规范001.lean#L82) · [第 14 条 · 禁止](行为规范001.lean#L86) · [第 15 条 · 禁止行为](条文补录001.lean#L201) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 17 条 · 分句条件义务](条文补录601.lean#L53) · [第 18 条 · 并列行为核对](条文补录2301.lean#L40) · [第 19 条 · 禁止](行为规范001.lean#L90) · [第 20 条 · 并列行为核对](条文补录2301.lean#L54) · [第 21 条 · 分句条件义务](条文补录601.lean#L66) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 23 条 · 两项禁止](条文补录601.lean#L79) · [第 24 条 · 禁止行为](条文补录001.lean#L216) · [第 25 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L10) · [第 26 条 · 并列行为核对](条文补录2301.lean#L68) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 30 条 · 普遍禁止](条文补录701.lean#L27) · [第 31 条 · 鼓励事项](条文补录1501.lean#L96) · [第 32 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [第 33 条 · 罚款区间](条文补录001.lean#L237) · [第 34 条 · 罚款区间](条文补录001.lean#L250) · [第 35 条 · 罚款区间](条文补录001.lean#L263) · [第 36 条 · 罚款区间](条文补录001.lean#L276) · [第 37 条 · 罚款区间](条文补录001.lean#L291) · [38](怀化市城市市容和环境卫生管理条例.lean#L11) · [第 39 条 · 罚款区间](条文补录001.lean#L304) · [第 40 条 · 罚款区间](条文补录001.lean#L318) · [第 41 条 · 罚款区间](条文补录001.lean#L331) · [第 42 条 · 罚款区间](数值规则.lean#L54) · [第 43 条 · 罚款区间](条文补录001.lean#L344) · [第 44 条 · 条件许可行为](条文补录901.lean#L77) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 47 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 48 条 · 指定事件之后的办理记录](条文补录14403.lean#L10) |
| [怀化市平安建设源头治理若干规定](原文/怀化市平安建设源头治理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ee7359547570) | 8 | [第 1 条 · 直接负责事项](条文补录801.lean#L41) · [第 2 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 3 条 · 推进职责核对](条文补录2801.lean#L52) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [6](怀化市平安建设源头治理若干规定.lean#L11) · [第 7 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 8 条 · 何时开始施行](条文补录001.lean#L357) |
| [怀化市扬尘污染防治条例](原文/怀化市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b) | 34 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 层级职责核对](条文补录4701.lean#L28) · [第 5 条 · 制度运行与推行核对](条文补录14803.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L97) · [第 7 条 · 义务](行为规范001.lean#L101) · [8](怀化市扬尘污染防治条例.lean#L11) · [第 9 条 · 分项义务](条文补录301.lean#L228) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 11 条 · 分项义务](条文补录301.lean#L249) · [第 12 条 · 分项义务](条文补录301.lean#L268) · [第 13 条 · 分项义务](条文补录301.lean#L288) · [第 14 条 · 分项义务](条文补录301.lean#L307) · [第 15 条 · 分项义务](条文补录301.lean#L329) · [16](怀化市扬尘污染防治条例.lean#L46) · [第 17 条 · 分项义务](条文补录301.lean#L348) · [第 18 条 · 并列行为核对](条文补录2301.lean#L82) · [第 19 条 · 分项义务](条文补录301.lean#L367) · [第 20 条 · 分项义务](条文补录301.lean#L385) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 22 条 · 条件与行为同案核对](条文补录14804.lean#L11) · [第 23 条 · 组织活动](条文补录1701.lean#L38) · [第 24 条 · 义务](行为规范001.lean#L105) · [25](怀化市扬尘污染防治条例.lean#L23) · [第 26 条 · 行使条件与完整事项](条文补录2101.lean#L38) · [第 27 条 · 罚款区间](条文补录001.lean#L370) · [第 28 条 · 罚款区间](数值规则.lean#L67) · [第 29 条 · 罚款区间](条文补录001.lean#L383) · [第 30 条 · 罚款区间](条文补录001.lean#L396) · [第 31 条 · 罚款区间](条文补录001.lean#L410) · [第 32 条 · 任一情形](条文补录001.lean#L423) · [第 33 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 34 条 · 何时开始施行](条文补录14402.lean#L14) |
| [怀化市机动车停车条例](原文/怀化市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录14404.lean#L27) · [第 5 条 · 适用语境与履行义务](条文补录14405.lean#L28) · [第 6 条 · 会同办理](条文补录1201.lean#L39) · [第 7 条 · 义务](行为规范001.lean#L112) · [第 8 条 · 条件义务](条文补录401.lean#L119) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L25) · [10](怀化市机动车停车条例.lean#L11) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 12 条 · 主体许可行为](条文补录901.lean#L103) · [第 13 条 · 条件义务](条文补录401.lean#L132) · [第 14 条 · 任一情形](条文补录001.lean#L440) · [第 15 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 16 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 17 条 · 数量下限](条文补录101.lean#L108) · [18](怀化市机动车停车条例.lean#L30) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 20 条 · 制定文件](条文补录1601.lean#L116) · [第 21 条 · 任一情形](条文补录001.lean#L458) · [第 22 条 · 机构身份与应办事项记录](条文补录14805.lean#L10) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 24 条 · 规定要求核对](条文补录1401.lean#L26) · [第 25 条 · 禁止行为](条文补录001.lean#L476) · [第 26 条 · 任一情形](条文补录001.lean#L492) · [第 27 条 · 倍数罚款](条文补录101.lean#L126) · [第 28 条 · 罚款区间](条文补录001.lean#L508) · [第 29 条 · 罚款区间](条文补录001.lean#L521) · [第 30 条 · 罚款上限](条文补录101.lean#L140) · [第 31 条 · 罚款区间](数值规则.lean#L80) · [第 32 条 · 罚款区间](条文补录001.lean#L534) · [第 33 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 35 条 · 何时开始施行](条文补录001.lean#L550) |
| [怀化市村庄规划和村民建房管理条例](原文/怀化市村庄规划和村民建房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [2](怀化市村庄规划和村民建房管理条例.lean#L11) · [第 3 条 · 职责分工事项](条文补录801.lean#L71) · [第 4 条 · 层级职责核对](条文补录4701.lean#L43) · [第 5 条 · 义务](行为规范001.lean#L119) · [第 6 条 · 编制文件](条文补录1601.lean#L129) · [第 7 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 8 条 · 比例上限](条文补录101.lean#L151) · [第 9 条 · 可选办理方式](条文补录3101.lean#L68) · [第 10 条 · 期限余量](数值规则.lean#L93) · [11](怀化市村庄规划和村民建房管理条例.lean#L25) · [第 12 条 · 条件义务](条文补录401.lean#L145) · [第 13 条 · 义务](行为规范001.lean#L123) · [第 14 条 · 结合情形核对](条文补录2701.lean#L38) · [第 15 条 · 义务](行为规范001.lean#L127) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 17 条 · 条件义务](条文补录401.lean#L158) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 19 条 · 决定审批主体](条文补录2201.lean#L51) · [第 20 条 · 条件禁止](条文补录401.lean#L171) · [第 21 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 22 条 · 何时开始施行](条文补录001.lean#L563) |
| [怀化市柑橘产业高质量发展若干规定](原文/怀化市柑橘产业高质量发展若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c417c529b34c9) | 18 | [第 1 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 2 条 · 直接负责事项](条文补录801.lean#L86) · [3](怀化市柑橘产业高质量发展若干规定.lean#L11) · [第 4 条 · 组织开展活动](条文补录1701.lean#L51) · [5](怀化市柑橘产业高质量发展若干规定.lean#L26) · [第 6 条 · 并列三项任务](条文补录1101.lean#L65) · [7](怀化市柑橘产业高质量发展若干规定.lean#L43) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 9 条 · 义务](行为规范001.lean#L134) · [第 10 条 · 义务](行为规范001.lean#L138) · [第 11 条 · 义务](行为规范001.lean#L142) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [13](怀化市柑橘产业高质量发展若干规定.lean#L63) · [第 14 条 · 条件许可行为](条文补录901.lean#L116) · [第 15 条 · 罚款区间](数值规则.lean#L107) · [第 16 条 · 罚款区间](条文补录001.lean#L576) · [第 17 条 · 可选行为记录](条文补录9901.lean#L12) · [第 18 条 · 何时开始施行](条文补录001.lean#L590) |
| [怀化市民族民间医药保护和促进条例](原文/怀化市民族民间医药保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900fe20842b4c) | 22 | [1](怀化市民族民间医药保护和促进条例.lean#L54) · [第 2 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [4](怀化市民族民间医药保护和促进条例.lean#L11) · [第 5 条 · 并列三项任务](条文补录1101.lean#L104) · [第 6 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L117) · [8](怀化市民族民间医药保护和促进条例.lean#L29) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 10 条 · 支持事项](条文补录1501.lean#L124) · [第 11 条 · 可选申请及提议](条文补录3101.lean#L82) · [12](怀化市民族民间医药保护和促进条例.lean#L75) · [第 13 条 · 加强工作](条文补录1701.lean#L64) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 16 条 · 鼓励事项](条文补录1501.lean#L138) · [第 17 条 · 并列五项任务](条文补录1101.lean#L130) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [19](怀化市民族民间医药保护和促进条例.lean#L100) · [第 20 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L119) · [第 22 条 · 何时开始施行](条文补录27401.lean#L14) |
| [怀化市鹤中一体化发展促进条例](原文/怀化市鹤中一体化发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4521d7106d1) | 12 | [1](怀化市鹤中一体化发展促进条例.lean#L11) · [第 2 条 · 职责分工事项](条文补录801.lean#L131) · [第 3 条 · 并列两项任务](条文补录1101.lean#L143) · [第 4 条 · 义务](行为规范001.lean#L156) · [第 5 条 · 义务](行为规范001.lean#L160) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 7 条 · 推动职责核对](条文补录2801.lean#L65) · [8](怀化市鹤中一体化发展促进条例.lean#L25) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 10 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 12 条 · 何时开始施行](条文补录001.lean#L616) |
| [怀化国际陆港建设促进条例](原文/怀化国际陆港建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd78e11e2265a) | 24 | [第 1 条 · 制定目的中多项目标核对](条文补录12201.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 7 条 · 会同办理](条文补录1201.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L19) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 11 条 · 支持事项](条文补录1501.lean#L12) · [第 12 条 · 支持事项](条文补录1501.lean#L26) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 14 条 · 义务](行为规范001.lean#L23) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 16 条 · 支持事项](条文补录1501.lean#L40) · [第 17 条 · 义务](行为规范001.lean#L27) · [第 18 条 · 并列三项任务](条文补录1101.lean#L26) · [第 19 条 · 层级履行核对](条文补录4701.lean#L13) · [第 20 条 · 并列义务](条文补录401.lean#L15) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 24 条 · 何时开始施行](条文补录001.lean#L14) |
| [怀化市传统村落保护条例](原文/怀化市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 6 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 8 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [第 10 条 · 分句条件义务](条文补录601.lean#L27) · [第 11 条 · 并列义务](条文补录401.lean#L80) · [第 12 条 · 普遍禁止](条文补录701.lean#L14) · [第 13 条 · 禁止行为](条文补录001.lean#L27) · [第 14 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 15 条 · 分项义务](条文补录301.lean#L14) · [第 16 条 · 分项义务](条文补录301.lean#L33) · [第 17 条 · 义务](行为规范001.lean#L34) · [第 18 条 · 条件义务](条文补录401.lean#L93) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 20 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 21 条 · 鼓励事项](条文补录1501.lean#L54) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 23 条 · 罚款区间](数值规则.lean#L11) · [第 24 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 25 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 26 条 · 何时开始施行](条文补录001.lean#L46) |
| [怀化市住宅物业管理若干规定](原文/怀化市住宅物业管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017f01a378d81921) | 12 | [第 1 条 · 地域和事项](条文补录301.lean#L51) · [第 2 条 · 并列两项任务](条文补录1101.lean#L39) · [第 3 条 · 数量下限](条文补录101.lean#L56) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L41) · [第 6 条 · 并列两项任务](条文补录1101.lean#L52) · [第 7 条 · 期限余量](数值规则.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L45) · [第 9 条 · 提前量](条文补录101.lean#L73) · [第 10 条 · 罚款区间](条文补录001.lean#L59) · [第 11 条 · 罚款区间](条文补录001.lean#L72) · [第 12 条 · 何时开始施行](条文补录001.lean#L86) |
| [怀化市城市公园条例](原文/怀化市城市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 鼓励事项](条文补录1501.lean#L68) · [第 6 条 · 明确事项核对](条文补录3001.lean#L25) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 8 条 · 鼓励事项](条文补录1501.lean#L82) · [第 9 条 · 阶段义务](条文补录501.lean#L28) · [第 10 条 · 分项义务](条文补录301.lean#L90) · [第 11 条 · 数量下限](条文补录101.lean#L96) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 13 条 · 分项义务](条文补录301.lean#L109) · [第 14 条 · 办理程度核对](条文补录2501.lean#L26) · [第 15 条 · 协调关系核对](条文补录2701.lean#L12) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 分项义务](条文补录301.lean#L129) · [第 18 条 · 分项义务](条文补录301.lean#L152) · [第 19 条 · 分项义务](条文补录301.lean#L172) · [第 20 条 · 两项禁止](条文补录601.lean#L40) · [第 21 条 · 禁止](行为规范001.lean#L67) · [第 22 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 25 条 · 禁止行为](条文补录001.lean#L112) · [第 26 条 · 义务](行为规范001.lean#L71) · [第 27 条 · 义务](行为规范001.lean#L75) · [第 28 条 · 罚款区间](条文补录001.lean#L133) · [第 29 条 · 罚款区间](条文补录001.lean#L146) · [第 30 条 · 罚款区间](条文补录001.lean#L159) · [第 31 条 · 罚款区间](数值规则.lean#L41) · [第 32 条 · 罚款区间](条文补录001.lean#L172) · [第 33 条 · 罚款区间](条文补录001.lean#L186) · [第 34 条 · 可选行为及其限定核对](条文补录7601.lean#L28) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 36 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 38 条 · 何时开始施行](条文补录14201.lean#L14) |
| [怀化市文明行为促进条例](原文/怀化市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L406) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 办理程度核对](条文补录2501.lean#L39) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 12 条 · 分项义务](条文补录301.lean#L422) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 14 条 · 分项义务](条文补录301.lean#L442) · [第 15 条 · 首项核对政策支持](条文补录17501.lean#L12) · [第 16 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 17 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 18 条 · 直接负责事项](条文补录801.lean#L56) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 21 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 23 条 · 条件许可行为](条文补录901.lean#L90) · [第 24 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 25 条 · 何时开始施行](条文补录14201.lean#L28) |
| [怀化市殡葬管理服务若干规定](原文/怀化市殡葬管理服务若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c41768bba5de8) | 9 | [第 1 条 · 直接负责事项](条文补录801.lean#L101) · [第 2 条 · 并列两项任务](条文补录1101.lean#L78) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 4 条 · 社会公开](条文补录1201.lean#L52) · [第 5 条 · 数量上限](条文补录101.lean#L164) · [第 6 条 · 并列两项任务](条文补录1101.lean#L91) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [9](施行日期.lean#L1) |
| [怀化市革命文物保护利用若干规定](原文/怀化市革命文物保护利用若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9d82711445) | 12 | [第 1 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 2 条 · 直接负责事项](条文补录801.lean#L116) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 5 条 · 层级履行核对](条文补录4701.lean#L58) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 9 条 · 加强工作](条文补录1701.lean#L77) · [第 10 条 · 支持事项](条文补录1501.lean#L152) · [第 11 条 · 义务](行为规范001.lean#L149) · [第 12 条 · 何时开始施行](条文补录001.lean#L603) |
