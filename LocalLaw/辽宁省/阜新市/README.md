# 阜新市地方性法规

[返回辽宁省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 454 / 454 个可计条号，其中 439 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [阜新市互联网租赁自行车投放停放管理规定](https://flk.npc.gov.cn/detail?id=ff8081819951e052019956406d6014c5)

索引公布日 2025-08-27，施行日 2025-10-01。

> 第四条　市、县住房城乡建设主管部门应当会同公安机关交通管理部门根据市民出行需求，按照科学合理、因地制宜的原则，依据已确定的互联网租赁自行车总量规模、种类比例，设置互联网租赁自行车停车泊位，并实行统一编码管理。
> 停车泊位的数量分配和使用管理，由市、县住房城乡建设主管部门制定具体办法，报本级人民政府批准后实施。

[第 4 条 · 停车泊位数量分配和使用管理办法的实施程序 · 查看 Lean 形式化](阜新市互联网租赁自行车投放停放管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车泊位数量分配和使用管理办法的实施程序。市、县住房城乡建设主管部门制定的具体办法，须经本级人民政府批准后才能实施。 -/
def completesParkingMeasuresProcedure (formulatedByHousingDepartment approvedBySameLevelGovernment : Bool) : Bool :=
  formulatedByHousingDepartment && approvedBySameLevelGovernment

theorem unapprovedMeasuresFailProcedure (formulatedByHousingDepartment : Bool) :
    completesParkingMeasuresProcedure formulatedByHousingDepartment false = false := by
  cases formulatedByHousingDepartment <;> decide

example : completesParkingMeasuresProcedure true true = true := by decide
example : completesParkingMeasuresProcedure true false = false := by decide
```

</details>

### [阜新市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900)

索引公布日 2025-04-14，施行日 2025-05-01。

> 第六十七条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。

[第 67 条 · 未通过法规案的重新提出及审议机关 · 查看 Lean 形式化](阜新市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未通过法规案的重新提出及审议机关。表决未获通过、提案人认为必须制定且按法定程序重新提出时，主席团或主任会议决定是否纳入议程。原由市人民代表大会否决的，应提请市人民代表大会审议决定。 -/
def Reintroduction (rejected necessary prescribedProcedure : Bool) : Bool :=
  rejected && necessary && prescribedProcedure

def ReferToAssembly (rejected necessary prescribedProcedure assemblyRejected : Bool) : Bool :=
  Reintroduction rejected necessary prescribedProcedure && assemblyRejected

theorem assemblyReconsidersAssemblyRejection (necessary prescribedProcedure : Bool) :
    ReferToAssembly true necessary prescribedProcedure true =
      (necessary && prescribedProcedure) := by
  simp [ReferToAssembly, Reintroduction]

example : ReferToAssembly true true true true = true := by decide
example : ReferToAssembly true true false true = false := by decide
```

</details>

### [阜新市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1)

索引公布日 2025-04-10，施行日 2025-04-10。

> 第七条　国家规定的市场准入负面清单以外的领域，各类市场主体均可以依法平等进入，市、县人民政府及其有关部门不得设置限制性条款。
> 市场主体应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、劳动者权益保护、消费者权益保护、生态环境保护等方面法定义务，承担社会责任，接受社会监督。

[第 7 条 · 第一款市场准入 · 查看 Lean 形式化](阜新市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款市场准入。负面清单外市场主体可以依法平等进入，市、县政府及其有关部门不得在该领域设置限制性条款。 -/
def EqualEntry (outsideList lawful : Bool) : Bool := outsideList && lawful

def RestrictiveClauseBarred (outsideList coveredAuthority : Bool) : Bool :=
  outsideList && coveredAuthority

theorem restrictionBarIndependentOfEntryCompliance :
    EqualEntry true false = false ∧ RestrictiveClauseBarred true true = true := by decide

example : EqualEntry true true = true := by decide
example : RestrictiveClauseBarred true false = false := by decide
```

</details>

> 第十九条　各级人民政府和有关部门、单位、开发区管理机构签订招商引资、特许经营、政府采购等合同或者协议，应当经本级人民政府或者本单位承担法制审核职责的机构进行合法性审查后，方可签订。

[第 19 条 · 政府等机构签订协议前的合法性审查 · 查看 Lean 形式化](阜新市优化营商环境条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府等机构签订协议前的合法性审查。属于本条范围的机构和协议，须由本级政府或本单位承担法制审核职责的机构在签订前作合法性审查。 -/
def ReviewSatisfied (covered priorGovernmentReview priorUnitReview : Bool) : Bool :=
  !covered || priorGovernmentReview || priorUnitReview

theorem eitherDesignatedReviewerSuffices :
    ReviewSatisfied true true false = true ∧ ReviewSatisfied true false true = true := by decide

example : ReviewSatisfied true true true = true := by decide
example : ReviewSatisfied true false false = false := by decide
```

</details>

### [阜新市城市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3)

索引公布日 2024-08-26，施行日 2024-10-01。

> 第二条　本市海州区、细河区、太平区、新邱区、清河门区城市机动车停车设施（以下简称停车设施）的规划、建设、管理和机动车停车行为的管理等活动，适用本条例。

[第 2 条 · 列明市辖区内城市机动车停车活动的适用范围 · 查看 Lean 形式化](阜新市城市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明市辖区内城市机动车停车活动的适用范围。五个列明市辖区内的城市机动车停车设施规划、建设、管理以及机动车停车行为管理适用本条例 -/
inductive ParkingDistrict where
  | haizhou | xihe | taiping | xinqiu | qinghemen | other
  deriving DecidableEq

def listedParkingDistrict : ParkingDistrict → Bool
  | .other => false
  | _ => true

inductive ParkingActivity where
  | facilityPlanning | facilityConstruction | facilityManagement | parkingConductManagement | other
  deriving DecidableEq

def isListedParkingActivity : ParkingActivity → Bool
  | .other => false
  | _ => true

def parkingRegulationApplies (district : ParkingDistrict) (urbanMotorParking : Bool)
    (activity : ParkingActivity) : Prop :=
  listedParkingDistrict district = true ∧ urbanMotorParking = true ∧
    isListedParkingActivity activity = true

theorem parkingConductScopeNeedsListedDistrictAndUrbanParking
    {district : ParkingDistrict} {urbanMotorParking : Bool} :
    parkingRegulationApplies district urbanMotorParking .parkingConductManagement ↔
      listedParkingDistrict district = true ∧ urbanMotorParking = true := by
  constructor
  · intro h
    exact ⟨h.1, h.2.1⟩
  · intro h
    exact ⟨h.1, h.2, rfl⟩

example : parkingRegulationApplies .haizhou true .facilityPlanning := by
  unfold parkingRegulationApplies
  decide

example : ¬ parkingRegulationApplies .other true .parkingConductManagement := by
  unfold parkingRegulationApplies
  decide

example : ¬ parkingRegulationApplies .xihe false .parkingConductManagement := by
  unfold parkingRegulationApplies
  decide
```

</details>

### [阜新市工业遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5)

索引公布日 2022-10-25，施行日 2023-01-01。

> 第二十一条　市级工业遗产核心物项损毁且无法修复，不再符合认定条件的，由市工信部门按照规定程序从市级工业遗产名单、阜新市工业遗产保护名录中移除。工业遗存所有权人和使用权人及有关方面不得继续使用"阜新市市级工业遗产"字样及相关标志、标识。

[第 21 条 · 市级工业遗产名录移除 · 查看 Lean 形式化](阜新市工业遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级工业遗产名录移除。核心物项损毁且无法修复，并且遗产不再符合认定条件时，触发移除程序。 -/
def RemovalTrigger (damaged irreparable eligible : Bool) : Bool :=
  damaged && irreparable && !eligible

theorem eligiblePrecludesRemoval (damaged irreparable : Bool) :
    RemovalTrigger damaged irreparable true = false := by
  simp [RemovalTrigger]

example : RemovalTrigger true true false = true := by decide
example : RemovalTrigger true false false = false := by decide
```

</details>

> 第二十四条　工业遗产所有权人或者使用权人应当设立相应的展陈设施，现场展示工业遗产重要价值、保护理念、历史人文、科技工艺、景观风貌和品牌内涵等内容。
> 鼓励和支持煤炭、电力、机械、酿酒、蒙医药等行业企业、个人通过建设博物馆、展览馆等方式，对工业遗产进行集中保护、展示和利用。

[第 24 条 · 第一款现场展陈义务 · 查看 Lean 形式化](阜新市工业遗产保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款现场展陈义务。工业遗产所有权人或者使用权人应设展陈设施并现场展示。 -/
def DisplayCompliance (owner user facility onsite : Bool) : Bool :=
  !(owner || user) || (facility && onsite)

theorem facilityAloneInsufficient : DisplayCompliance false true true false = false := by decide

example : DisplayCompliance false true true true = true := by decide
example : DisplayCompliance true false false true = false := by decide
```

</details>

> 第二十五条　鼓励和支持工业遗产所有权人或者使用权人利用工业遗产场景资源，开发新产业、新业态、新商业模式。

[第 25 条 · 工业遗产场景资源利用及鼓励支持事项 · 查看 Lean 形式化](阜新市工业遗产保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业遗产场景资源利用及鼓励支持事项。鼓励和支持工业遗产所有权人或使用权人利用工业遗产场景资源开发新产业、新业态、新商业模式。 -/
inductive IndustrialHeritageParty where
  | owner | useRightsHolder | other

inductive IndustrialHeritageDevelopment where
  | newIndustry | newBusinessFormat | newBusinessModel | other

def encouragedHeritageDevelopment
    (party : IndustrialHeritageParty) (usesHeritageSetting : Bool)
    (development : IndustrialHeritageDevelopment) : Bool :=
  usesHeritageSetting && (match party, development with
    | .owner, .newIndustry
    | .owner, .newBusinessFormat
    | .owner, .newBusinessModel
    | .useRightsHolder, .newIndustry
    | .useRightsHolder, .newBusinessFormat
    | .useRightsHolder, .newBusinessModel => true
    | _, _ => false)

theorem userMayReceiveEncouragementForNewBusinessModel :
    encouragedHeritageDevelopment .useRightsHolder true .newBusinessModel = true := by
  decide

example : encouragedHeritageDevelopment .owner true .newIndustry = true := by decide
example : encouragedHeritageDevelopment .owner false .newBusinessFormat = false := by decide
example : encouragedHeritageDevelopment .other true .newBusinessModel = false := by decide
```

</details>

### [阜新市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47)

索引公布日 2026-08-14，施行日 2026-10-01。

> 第二十一条　行政执法人员执法过程中应当举止文明得体，执法规范，尊重当事人和利害关系人。

[第 21 条 · 行政执法过程的行为要求 · 查看 Lean 形式化](阜新市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法过程的行为要求。行政执法人员在执法过程中应举止得体、规范执法并尊重当事人和利害关系人 -/
def enforcementConductComplies (inEnforcement courteous standard respectsParty respectsInterested : Bool) : Prop :=
  inEnforcement = true →
    courteous = true ∧ standard = true ∧ respectsParty = true ∧ respectsInterested = true

theorem enforcementRequiresRespectForBoth
    {courteous standard respectsParty respectsInterested : Bool}
    (h : enforcementConductComplies true courteous standard respectsParty respectsInterested) :
    respectsParty = true ∧ respectsInterested = true :=
  (h rfl).2.2

example : enforcementConductComplies true true true true true := by
  unfold enforcementConductComplies
  decide

example : ¬ enforcementConductComplies true true true true false := by
  unfold enforcementConductComplies
  decide
```

</details>

> 第二十三条　本条例自2026年10月1日起施行。

[第 23 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [阜新市查海文化遗址保护条例](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0)

索引公布日 2020-12-18，施行日 2021-01-01。

> 第十六条　在查海文化遗址保护名录公布的保护范围和建设控制地带内，禁止下列行为：
> （一）擅自进行工程建设或者爆破、钻探、挖掘等作业；
> （二）采砂、采石、取土、打井、修建坟墓、深翻土地；
> （三）种植危害地下文物安全的植物；
> （四）倾倒、排放污染物；
> （五）燃放烟花爆竹，焚烧物品；
> （六）涂污、刻画、损毁、擅自移动管护设施或者标志；
> （七）其他危害文物安全或者破坏遗址环境风貌的行为。
> 市文物行政主管部门应当会同有关部门和单位，制定前款规定的禁止性行为具体标准。

[第 16 条 · 第一款第六项中的擅自移动 · 查看 Lean 形式化](阜新市查海文化遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第六项中的擅自移动。在名录公布的保护范围或建设控制地带内，不得擅自移动管护设施或者标志 -/
def prohibitedFacilityMove (inProtectionArea inControlZone movesFacility movesMarker unauthorized : Bool) : Prop :=
  (inProtectionArea = true ∨ inControlZone = true) ∧
    (movesFacility = true ∨ movesMarker = true) ∧ unauthorized = true

theorem unauthorizedMoveInControlZone {inProtectionArea movesFacility movesMarker unauthorized : Bool} :
    prohibitedFacilityMove inProtectionArea true movesFacility movesMarker unauthorized ↔
      (movesFacility = true ∨ movesMarker = true) ∧ unauthorized = true := by
  constructor
  · exact And.right
  · intro h
    exact ⟨Or.inr rfl, h⟩

example : prohibitedFacilityMove false true false true true := by
  unfold prohibitedFacilityMove
  decide

example : ¬ prohibitedFacilityMove true false true false false := by
  unfold prohibitedFacilityMove
  decide
```

</details>

### [阜新市清洁取暖促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497)

索引公布日 2026-08-10，施行日 2026-08-10。

> 第七条　市、县清洁取暖综合协调部门应当统筹推进城乡清洁取暖工作，推进清洁化能源在清洁取暖中的持续利用，充分考虑用户特点及需求，分类分步推广、改造、升级清洁取暖方式和措施。
> 城市建成区实行集中供暖的，采取燃煤锅炉超低排放的方式，实现清洁取暖。
> 乡镇、村等实行集中供暖的，采取生物质、电等清洁化能源方式，实现清洁取暖。
> 农村实行分散式取暖的，采取太阳能、电、生物质等清洁化能源方式，因地制宜、因户施策实现清洁取暖。

[第 7 条 · 城市建成区集中供暖 · 查看 Lean 形式化](阜新市清洁取暖促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建成区集中供暖。城市建成区实行集中供暖的，采取燃煤锅炉超低排放方式实现清洁取暖。 -/
def ultraLowEmissionRequirementApplies (inUrbanBuiltUpArea usesCentralHeating : Bool) : Bool :=
  inUrbanBuiltUpArea && usesCentralHeating

theorem urbanCentralHeatingTriggersRequirement (inUrbanBuiltUpArea usesCentralHeating : Bool)
    (hArea : inUrbanBuiltUpArea = true) (hCentral : usesCentralHeating = true) :
    ultraLowEmissionRequirementApplies inUrbanBuiltUpArea usesCentralHeating = true := by
  simp [ultraLowEmissionRequirementApplies, hArea, hCentral]

example : ultraLowEmissionRequirementApplies true true = true := by decide
example : ultraLowEmissionRequirementApplies true false = false := by decide
```

</details>

### [阜新市细河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e)

索引公布日 2024-08-28，施行日 2024-10-01。

> 第十三条　市、细河流域县自然资源主管部门应当依据国土空间规划，对细河流域国土空间实行分区、分类用途管制。
> 细河流域国土空间开发利用活动应当符合国土空间管制要求，并依法取得规划许可。
> 禁止在细河干流和支流岸线管控范围内新建、扩建化工园区和化工项目。
> 禁止在细河干流和重要支流岸线管控范围内新建、改建、扩建尾矿库，以提升安全水平、生态环境保护水平为目的的改建除外。

[第 13 条 · 第二款国土空间开发利用 · 查看 Lean 形式化](阜新市细河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款国土空间开发利用。细河流域国土空间开发利用活动须同时符合国土空间管制要求并依法取得规划许可 -/
def spatialDevelopmentComplies (inBasin meetsControls hasLawfulPermit : Bool) : Prop :=
  inBasin = true → meetsControls = true ∧ hasLawfulPermit = true

theorem permitStillRequiresSpatialCompliance {meetsControls : Bool} :
    spatialDevelopmentComplies true meetsControls true ↔ meetsControls = true := by
  constructor
  · intro h
    exact (h rfl).1
  · intro h _
    exact ⟨h, rfl⟩

example : spatialDevelopmentComplies true true true := by
  unfold spatialDevelopmentComplies
  decide

example : ¬ spatialDevelopmentComplies true false true := by
  unfold spatialDevelopmentComplies
  decide
```

</details>

### [阜新市草原保护条例](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f)

索引公布日 2020-05-24，施行日 2020-10-01。

> 第十九条　本条例自2020年10月1日施行。

[第 19 条 · 条例规定的施行日，以有效公历日期按年月日顺序比较。 · 查看 Lean 形式化](阜新市草原保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例规定的施行日，以有效公历日期按年月日顺序比较。。2020年10月1日起达到本条所定的施行起点。 -/
def commencementReached (year month day : Nat) : Bool :=
  decide (2020 < year) ||
    (year == 2020 && (decide (10 < month) || (month == 10 && decide (1 ≤ day))))

theorem commencementBoundary :
    commencementReached 2020 9 30 = false ∧
    commencementReached 2020 10 1 = true := by
  decide

example : commencementReached 2020 9 30 = false := by decide
example : commencementReached 2020 10 1 = true := by decide
```

</details>

### [阜新市辽代城址塔墓葬保护条例](https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439)

索引公布日 2023-04-13，施行日 2023-05-01。

> 第三条　本条例所称辽代城址、塔、墓葬，包括红帽子城址、塔营子古城、西南城子城址、小五喇叭城址、土城子城址、塔营子塔、东塔山塔、塔山塔、关山辽墓以及本市行政区域内其他已经公布和尚未核定公布为文物保护单位的辽代城、塔、墓葬的遗存。

[第 3 条 · 未列名遗存的适用范围 · 查看 Lean 形式化](阜新市辽代城址塔墓葬保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未列名遗存的适用范围。本市行政区域内的其他辽代城、塔、墓葬遗存，不以核定公布为文物保护单位为条件。 -/
def otherRemainsCovered (inCity isLiaoSiteTowerOrTomb _published : Bool) : Bool :=
  inCity && isLiaoSiteTowerOrTomb

theorem unpublishedLocalRemainsCovered (inCity isLiaoSiteTowerOrTomb : Bool)
    (hCity : inCity = true) (hKind : isLiaoSiteTowerOrTomb = true) :
    otherRemainsCovered inCity isLiaoSiteTowerOrTomb false = true := by
  simp [otherRemainsCovered, hCity, hKind]

example : otherRemainsCovered true true false = true := by decide
example : otherRemainsCovered false true true = false := by decide
```

</details>

### [阜新市防沙治沙条例](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0)

索引公布日 2020-05-24，施行日 2020-10-01。

> 第十二条　本市行政区域内实行禁牧，市人民政府依据有关规定划定的放牧区域除外。

[第 12 条 · 本市行政区域及市人民政府划定的放牧区域 · 查看 Lean 形式化](阜新市防沙治沙条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市行政区域及市人民政府划定的放牧区域。本市行政区域内实行禁牧，市人民政府依据有关规定划定的放牧区域除外。 -/
def grazingProhibited (inCity dulyDesignatedByCityGovernment : Bool) : Bool :=
  inCity && !dulyDesignatedByCityGovernment

theorem undesignatedCityAreaIsClosedToGrazing :
    grazingProhibited true false = true := by decide

example : grazingProhibited true false = true := by decide
example : grazingProhibited true true = false := by decide
example : grazingProhibited false false = false := by decide
```

</details>

> 第十八条　六度至二十五度坡耕地应当修建水土保持设施；十五度至二十五度坡耕地应当采取工程措施和生物措施进行防护。
> 已经沙化的耕地，应当营造农田防护林网、林带。
> 有沙化趋势的耕地，应当改变耕作方式和种植结构。

[第 18 条 · 第一款首句的水土保持设施 · 查看 Lean 形式化](阜新市防沙治沙条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款首句的水土保持设施。六度至二十五度的坡耕地应修建水土保持设施，坡度以十分之一度为单位。 -/
def FacilityRequired (slopingCropland : Bool) (slope : Nat) : Bool :=
  slopingCropland && decide (60 ≤ slope ∧ slope ≤ 250)

theorem facilityRangeIncludesEndpoints :
    FacilityRequired true 60 = true ∧ FacilityRequired true 250 = true := by decide

example : FacilityRequired true 120 = true := by decide
example : FacilityRequired true 251 = false := by decide
```

</details>

> 第十九条　荒山、荒沟、荒丘、荒滩承包合同约定承包方履行种树、种草义务，承包方未履行的，发包方可以按照合同约定依法解除合同。

[第 19 条 · 荒地承包合同解除 · 查看 Lean 形式化](阜新市防沙治沙条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 荒地承包合同解除。荒地承包合同约定种树、种草义务而承包方未履行时，发包方可以按照合同约定依法解除。 -/
def TerminationAllowed (coveredLand duty performed contractAllows lawful : Bool) : Bool :=
  coveredLand && duty && !performed && contractAllows && lawful

theorem contractualDutyNeeded (coveredLand performed contractAllows lawful : Bool) :
    TerminationAllowed coveredLand false performed contractAllows lawful = false := by
  simp [TerminationAllowed]

example : TerminationAllowed true true false true true = true := by decide
example : TerminationAllowed true true true true true = false := by decide
```

</details>

> 第二十三条　防沙治沙区域内森林和草原防火工作实行各级人民政府行政首长负责制。
> 森林、林木、林地、草原的经营单位和个人，在其经营范围内承担防火责任。

[第 23 条 · 防沙治沙区域内防火责任主体和经营范围 · 查看 Lean 形式化](阜新市防沙治沙条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防沙治沙区域内防火责任主体和经营范围。防沙治沙区域内森林和草原防火由各级人民政府行政首长负责；森林、林木、林地、草原的经营单位或个人在其经营范围内承担防火责任。 -/
inductive FirePreventionArea where
  | forest | forestTrees | forestLand | grassland | other

inductive FirePreventionActor where
  | governmentAdministrativeHead | operatingUnit | individualOperator | other

def bearsFirePreventionResponsibility
    (inControlArea withinOperation : Bool)
    (area : FirePreventionArea) (actor : FirePreventionActor) : Bool :=
  inControlArea && (match actor, area with
    | .governmentAdministrativeHead, .forest
    | .governmentAdministrativeHead, .grassland => true
    | .operatingUnit, .forest
    | .operatingUnit, .forestTrees
    | .operatingUnit, .forestLand
    | .operatingUnit, .grassland
    | .individualOperator, .forest
    | .individualOperator, .forestTrees
    | .individualOperator, .forestLand
    | .individualOperator, .grassland => withinOperation
    | _, _ => false)

theorem forestLandOperatorBearsResponsibilityWithinScope :
    bearsFirePreventionResponsibility true true .forestLand .individualOperator = true := by
  decide

example : bearsFirePreventionResponsibility true false .grassland
    .governmentAdministrativeHead = true := by decide
example : bearsFirePreventionResponsibility true false .forest .operatingUnit = false := by decide
example : bearsFirePreventionResponsibility false true .forest .operatingUnit = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [阜新市互联网租赁自行车投放停放管理规定](原文/阜新市互联网租赁自行车投放停放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819951e052019956406d6014c5) | 7 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [4](阜新市互联网租赁自行车投放停放管理规定.lean#L11) · [第 5 条 · 期限余量](数值规则.lean#L11) · [第 6 条 · 罚款上限](条文补录101.lean#L13) · [第 7 条 · 何时开始施行](条文补录001.lean#L14) |
| [阜新市人民代表大会及其常务委员会立法条例](原文/阜新市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 9 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 12 条 · 办理程度核对](条文补录2501.lean#L13) · [第 13 条 · 制定编制主体](条文补录2201.lean#L12) · [第 14 条 · 主体许可行为](条文补录901.lean#L12) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 16 条 · 任一情形](条文补录001.lean#L27) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 18 条 · 阶段义务](条文补录501.lean#L15) · [第 19 条 · 阶段义务](条文补录501.lean#L28) · [第 20 条 · 报告报送要求](条文补录2401.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L61) · [第 22 条 · 条件许可行为](条文补录901.lean#L25) · [第 23 条 · 征求职责核对](条文补录2801.lean#L13) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 26 条 · 条件义务](条文补录401.lean#L15) · [第 27 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 28 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 29 条 · 派员职责核对](条文补录2801.lean#L26) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 35 条 · 过半数](条文补录101.lean#L24) · [第 36 条 · 条件许可行为](条文补录901.lean#L38) · [第 37 条 · 条件义务](条文补录401.lean#L28) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 39 条 · 并列行为核对](条文补录2301.lean#L12) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 41 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 42 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 44 条 · 阶段义务](条文补录501.lean#L41) · [第 45 条 · 条件许可行为](条文补录901.lean#L51) · [第 46 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 47 条 · 派员职责核对](条文补录2801.lean#L39) · [第 48 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 49 条 · 条件义务](条文补录401.lean#L41) · [第 50 条 · 阶段义务](条文补录501.lean#L54) · [第 51 条 · 报告报送要求](条文补录2401.lean#L24) · [第 52 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 53 条 · 数量下限](条文补录101.lean#L37) · [第 54 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 55 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 56 条 · 表决前撤回程序核对](条文补录3901.lean#L57) · [第 57 条 · 过半数](条文补录101.lean#L48) · [第 58 条 · 可选决策程序](条文补录3101.lean#L82) · [第 59 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 60 条 · 登记备案要求](条文补录2401.lean#L37) · [第 61 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 62 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 63 条 · 过半数](条文补录101.lean#L63) · [第 64 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 65 条 · 列举情形之一](条文补录301.lean#L31) · [第 66 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [67](阜新市人民代表大会及其常务委员会立法条例.lean#L11) · [第 68 条 · 条件义务](条文补录401.lean#L54) · [第 69 条 · 条件许可行为](条文补录901.lean#L64) · [第 70 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 71 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 72 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 73 条 · 义务](行为规范001.lean#L65) · [第 74 条 · 决定审批主体](条文补录2201.lean#L25) · [第 75 条 · 报告报送要求](条文补录2401.lean#L50) · [第 76 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 77 条 · 何时开始施行](条文补录14201.lean#L14) |
| [阜新市优化营商环境条例](原文/阜新市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 条件禁止](条文补录401.lean#L67) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L10) · [7](阜新市优化营商环境条例.lean#L11) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 10 条 · 并列两项任务](条文补录1101.lean#L13) · [第 11 条 · 并列两项任务](条文补录1101.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 14 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 16 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 17 条 · 明示途径核对](条文补录2701.lean#L25) · [第 18 条 · 并列三项任务](条文补录1101.lean#L39) · [19](阜新市优化营商环境条例.lean#L28) · [第 20 条 · 义务与禁止](条文补录601.lean#L14) · [第 21 条 · 所列场合的承办核对](条文补录10601.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L20) · [第 23 条 · 阶段义务](条文补录501.lean#L67) · [第 24 条 · 为字限定与同案行为核对](条文补录8101.lean#L26) · [第 25 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 26 条 · 并列依据核对](条文补录2301.lean#L26) · [第 27 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L24) · [第 29 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 30 条 · 何时开始施行](条文补录14201.lean#L31) |
| [阜新市城市机动车停车条例](原文/阜新市城市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [2](阜新市城市机动车停车条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 鼓励事项](条文补录1501.lean#L68) · [第 7 条 · 义务](行为规范001.lean#L95) · [第 8 条 · 义务](行为规范001.lean#L99) · [第 9 条 · 义务](行为规范001.lean#L103) · [第 10 条 · 条件义务](条文补录401.lean#L93) · [第 11 条 · 义务](行为规范001.lean#L107) · [第 12 条 · 分句条件义务](条文补录601.lean#L53) · [第 13 条 · 可选办理方式](条文补录3101.lean#L110) · [第 14 条 · 可选行为记录](条文补录9901.lean#L12) · [第 15 条 · 鼓励事项](条文补录1501.lean#L82) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 17 条 · 期限余量](数值规则.lean#L41) · [第 18 条 · 条件义务](条文补录401.lean#L106) · [第 19 条 · 并列公开核对](条文补录2301.lean#L68) · [第 20 条 · 分项义务](条文补录301.lean#L53) · [第 21 条 · 义务](行为规范001.lean#L111) · [第 22 条 · 义务](行为规范001.lean#L115) · [第 23 条 · 禁止](行为规范001.lean#L119) · [第 24 条 · 禁止行为](条文补录001.lean#L109) · [第 25 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 26 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 27 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 28 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 29 条 · 何时开始施行](条文补录001.lean#L127) |
| [阜新市工业遗产保护条例](原文/阜新市工业遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701847a169adb7aa5) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L126) · [第 10 条 · 分句条件义务](条文补录601.lean#L66) · [第 11 条 · 义务](行为规范001.lean#L130) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L134) · [第 15 条 · 义务](行为规范001.lean#L138) · [第 16 条 · 义务](行为规范001.lean#L142) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 18 条 · 可选行为记录](条文补录9901.lean#L31) · [第 19 条 · 义务](行为规范001.lean#L146) · [第 20 条 · 工作日数余量](条文补录001.lean#L140) · [21](阜新市工业遗产保护条例.lean#L11) · [第 22 条 · 可选行为记录](条文补录9901.lean#L50) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L55) · [24](阜新市工业遗产保护条例.lean#L26) · [25](阜新市工业遗产保护条例.lean#L50) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 27 条 · 禁止行为](条文补录001.lean#L154) · [第 28 条 · 罚款区间](数值规则.lean#L64) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 何时开始施行](条文补录001.lean#L172) |
| [阜新市文明行为促进条例](原文/阜新市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d84a6b8e7f47) | 23 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L75) · [第 3 条 · 主语或事项与履行记录](条文补录15001.lean#L12) · [第 4 条 · 办理程度核对](条文补录2501.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L153) · [第 6 条 · 义务](行为规范001.lean#L157) · [第 7 条 · 义务](行为规范001.lean#L161) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 10 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 11 条 · 分句条件禁止](条文补录601.lean#L79) · [第 12 条 · 义务与禁止](条文补录601.lean#L92) · [第 13 条 · 义务](行为规范001.lean#L165) · [第 14 条 · 义务](行为规范001.lean#L169) · [第 15 条 · 义务](行为规范001.lean#L173) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 17 条 · 义务](行为规范001.lean#L177) · [第 18 条 · 义务](行为规范001.lean#L181) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [21](阜新市文明行为促进条例.lean#L11) · [第 22 条 · 补充转引与本地空缺记录](条文补录13501.lean#L10) · [23](施行日期.lean#L1) |
| [阜新市查海文化遗址保护条例](原文/阜新市查海文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 分工和事项分别核对](条文补录14802.lean#L10) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 条件义务](条文补录401.lean#L119) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 9 条 · 层级履行核对](条文补录4701.lean#L13) · [第 10 条 · 周期办理](条文补录1201.lean#L65) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 12 条 · 明文义务的履行记录](条文补录19201.lean#L11) · [第 13 条 · 层级履行核对](条文补录4701.lean#L28) · [第 14 条 · 义务](行为规范001.lean#L188) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L38) · [16](阜新市查海文化遗址保护条例.lean#L11) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 18 条 · 义务](行为规范001.lean#L192) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 22 条 · 罚款区间](数值规则.lean#L82) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 24 条 · 何时开始施行](条文补录001.lean#L185) |
| [阜新市清洁取暖促进条例](原文/阜新市清洁取暖促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L92) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 5 条 · 义务](行为规范001.lean#L42) · [第 6 条 · 并列义务](条文补录401.lean#L158) · [7](阜新市清洁取暖促进条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L46) · [第 9 条 · 义务](行为规范001.lean#L50) · [第 10 条 · 并列四项任务](条文补录1101.lean#L91) · [第 11 条 · 义务](行为规范001.lean#L54) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [第 14 条 · 可选办理方式](条文补录3101.lean#L124) · [第 15 条 · 倍数罚款](条文补录101.lean#L118) · [第 16 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 17 条 · 何时开始施行](条文补录14201.lean#L73) |
| [阜新市细河保护条例](原文/阜新市细河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e) | 47 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 组织实施主体](条文补录2201.lean#L64) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 7 条 · 并列义务](条文补录401.lean#L171) · [第 8 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L221) · [第 10 条 · 周期办理](条文补录1201.lean#L104) · [第 11 条 · 义务](行为规范001.lean#L225) · [第 12 条 · 义务](行为规范001.lean#L229) · [13](阜新市细河保护条例.lean#L11) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 15 条 · 义务](行为规范001.lean#L233) · [第 16 条 · 支持职责核对](条文补录2801.lean#L91) · [第 17 条 · 并列两项任务](条文补录1101.lean#L104) · [第 18 条 · 规划方案核对](条文补录1401.lean#L65) · [第 19 条 · 义务](行为规范001.lean#L237) · [第 20 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 22 条 · 并列三项任务](条文补录1101.lean#L117) · [第 23 条 · 统筹职责核对](条文补录2801.lean#L104) · [第 24 条 · 义务](行为规范001.lean#L241) · [第 25 条 · 义务](行为规范001.lean#L245) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 27 条 · 阶段义务](条文补录501.lean#L93) · [第 28 条 · 加强工作](条文补录1701.lean#L51) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 30 条 · 条件义务](条文补录401.lean#L184) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 32 条 · 禁止行为](条文补录001.lean#L241) · [第 33 条 · 义务](行为规范001.lean#L249) · [第 34 条 · 义务](行为规范001.lean#L253) · [第 35 条 · 义务](行为规范001.lean#L257) · [第 36 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 37 条 · 义务](行为规范001.lean#L261) · [第 38 条 · 办理程度核对](条文补录2501.lean#L39) · [第 39 条 · 义务](行为规范001.lean#L265) · [第 40 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 42 条 · 协同职责核对](条文补录2801.lean#L117) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 45 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 46 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 47 条 · 何时开始施行](条文补录001.lean#L266) |
| [阜新市草原保护条例](原文/阜新市草原保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 阶段义务](条文补录501.lean#L106) · [第 7 条 · 义务](行为规范001.lean#L272) · [第 8 条 · 义务](行为规范001.lean#L276) · [第 9 条 · 条件义务](条文补录401.lean#L197) · [第 10 条 · 义务](行为规范001.lean#L280) · [第 11 条 · 并列义务](条文补录401.lean#L210) · [第 12 条 · 条件许可行为](条文补录901.lean#L77) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 14 条 · 义务](行为规范001.lean#L284) · [第 15 条 · 社会公开](条文补录1201.lean#L117) · [第 16 条 · 分项禁止](条文补录301.lean#L147) · [第 17 条 · 罚款区间](数值规则.lean#L129) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L65) · [19](阜新市草原保护条例.lean#L11) |
| [阜新市辽代城址塔墓葬保护条例](原文/阜新市辽代城址塔墓葬保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb5f83742439) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [3](阜新市辽代城址塔墓葬保护条例.lean#L11) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 5 条 · 义务](行为规范001.lean#L291) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 8 条 · 社会公开](条文补录1201.lean#L130) · [第 9 条 · 层级履行核对](条文补录4701.lean#L73) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 11 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 12 条 · 义务](行为规范001.lean#L295) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 17 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 20 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 21 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 22 条 · 何时开始施行](条文补录001.lean#L279) |
| [阜新市防沙治沙条例](原文/阜新市防沙治沙条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0) | 31 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L171) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 逐年办理](条文补录1201.lean#L143) · [第 7 条 · 鼓励事项](条文补录1501.lean#L208) · [第 8 条 · 支持职责核对](条文补录2801.lean#L143) · [第 9 条 · 义务](行为规范001.lean#L302) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 11 条 · 普遍禁止](条文补录701.lean#L40) · [12](阜新市防沙治沙条例.lean#L52) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 14 条 · 并列义务](条文补录401.lean#L223) · [第 15 条 · 并列四项任务](条文补录1101.lean#L130) · [第 16 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 17 条 · 分句条件义务](条文补录601.lean#L131) · [18](阜新市防沙治沙条例.lean#L11) · [19](阜新市防沙治沙条例.lean#L27) · [第 20 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 21 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 22 条 · 编制文件](条文补录1601.lean#L142) · [23](阜新市防沙治沙条例.lean#L67) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 25 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 26 条 · 主体许可行为](条文补录901.lean#L90) · [第 27 条 · 阶段义务](条文补录501.lean#L119) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 29 条 · 罚款区间](数值规则.lean#L147) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 31 条 · 何时开始施行](条文补录27401.lean#L14) |
| [阜新市农村垃圾治理条例](原文/阜新市农村垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb250499) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录14801.lean#L11) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 9 条 · 报告报送要求](条文补录2401.lean#L63) · [第 10 条 · 会同办理](条文补录1201.lean#L13) · [第 11 条 · 并列依据核对](条文补录2301.lean#L40) · [第 12 条 · 加强工作](条文补录1701.lean#L12) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 15 条 · 义务](行为规范001.lean#L31) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L35) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 24 条 · 及时办理](条文补录1201.lean#L39) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 26 条 · 并列义务](条文补录401.lean#L80) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 28 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 29 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 30 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 31 条 · 何时开始施行](条文补录14201.lean#L45) |
| [阜新市城市市容和环境卫生管理条例](原文/阜新市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d850eb9411b3) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 及时办理](条文补录1201.lean#L52) · [第 7 条 · 制定编制主体](条文补录2201.lean#L38) · [第 8 条 · 义务](行为规范001.lean#L72) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 10 条 · 分句条件义务](条文补录601.lean#L27) · [第 11 条 · 倍数罚款](条文补录101.lean#L79) · [第 12 条 · 倍数罚款](条文补录101.lean#L100) · [第 13 条 · 罚款区间](条文补录001.lean#L44) · [第 14 条 · 义务](行为规范001.lean#L76) · [第 15 条 · 分句条件义务](条文补录601.lean#L40) · [第 16 条 · 义务](行为规范001.lean#L80) · [第 17 条 · 罚款区间](条文补录001.lean#L59) · [第 18 条 · 罚款区间](条文补录001.lean#L74) · [第 19 条 · 义务](行为规范001.lean#L84) · [第 20 条 · 并列时效核对](条文补录2301.lean#L54) · [第 21 条 · 罚款区间](数值规则.lean#L27) · [第 22 条 · 罚款区间](条文补录001.lean#L89) · [第 23 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 24 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 25 条 · 何时开始施行](条文补录14201.lean#L59) |
| [阜新市气象灾害防御与气候资源利用条例](原文/阜新市气象灾害防御与气候资源利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193524121326241) | 25 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 健全或完善事项](条文补录1601.lean#L103) · [第 7 条 · 并列两项任务](条文补录1101.lean#L52) · [第 8 条 · 批准或同意等前提](条文补录501.lean#L80) · [第 9 条 · 各级职责](条文补录701.lean#L27) · [第 10 条 · 会同办理](条文补录1201.lean#L78) · [第 11 条 · 义务](行为规范001.lean#L199) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 13 条 · 立即办理](条文补录1201.lean#L91) · [第 14 条 · 事后履责分支核对](条文补录3701.lean#L26) · [第 15 条 · 条件义务](条文补录401.lean#L132) · [第 16 条 · 期限余量](数值规则.lean#L101) · [第 17 条 · 义务](行为规范001.lean#L203) · [第 18 条 · 加强工作](条文补录1701.lean#L25) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 20 条 · 并列义务](条文补录401.lean#L145) · [第 21 条 · 层级履行核对](条文补录4701.lean#L43) · [第 22 条 · 并列两项任务](条文补录1101.lean#L65) · [第 23 条 · 并列四项任务](条文补录1101.lean#L78) · [第 24 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 25 条 · 何时开始施行](条文补录001.lean#L198) |
| [阜新市温泉水资源保护条例](原文/阜新市温泉水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016883460a621927) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L110) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 职责分工事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L210) · [第 7 条 · 决定审批主体](条文补录2201.lean#L51) · [第 8 条 · 禁止行为](条文补录001.lean#L211) · [第 9 条 · 加强工作](条文补录1701.lean#L38) · [第 10 条 · 义务](行为规范001.lean#L214) · [第 11 条 · 分项义务](条文补录301.lean#L126) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 13 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 14 条 · 罚款区间](数值规则.lean#L116) · [第 15 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 17 条 · 何时开始施行](条文补录001.lean#L228) |
