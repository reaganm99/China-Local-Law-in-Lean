# 盘锦市地方性法规

[返回辽宁省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 477 / 477 个可计条号，其中 464 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [盘锦市城乡容貌和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b)

索引公布日 2021-04-16，施行日 2021-05-01。

> 第四十二条　镇人民政府和街道办事处负责本区域的乡村容貌和环境卫生专项规划的实施，指导村民自治组织制定符合乡村容貌和环境卫生标准的村规民约。

[第 42 条 · 乡村专项规划和村规民约指导 · 查看 Lean 形式化](盘锦市城乡容貌和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村专项规划和村规民约指导。镇政府和街道办须在本区域实施专项规划，并指导村民自治组织制定符合标准的村规民约 -/
def ruralPlanningDutiesSatisfied (townGovernment streetOffice inJurisdiction
    implementedPlan guidedStandardConformingRules : Bool) : Prop :=
  (townGovernment = true ∨ streetOffice = true) → inJurisdiction = true →
    implementedPlan = true ∧ guidedStandardConformingRules = true

theorem planningAloneDoesNotSatisfyDuties (townGovernment streetOffice : Bool)
    (localAuthority : townGovernment = true ∨ streetOffice = true) :
    ¬ ruralPlanningDutiesSatisfied townGovernment streetOffice true true false := by
  intro satisfied
  have impossible := (satisfied localAuthority rfl).2
  cases impossible

example : ruralPlanningDutiesSatisfied false true true true true := by
  unfold ruralPlanningDutiesSatisfied
  decide
example : ¬ ruralPlanningDutiesSatisfied true false true true false := by
  unfold ruralPlanningDutiesSatisfied
  decide
```

</details>

### [盘锦市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e)

索引公布日 2023-04-13，施行日 2023-05-01。

> 第二十三条　严格控制新建、扩建排放恶臭污染物的工业类建设项目。
> 现有向大气排放恶臭污染物的石化、生物发酵、饲料加工等行业的排污单位，应当采用先进技术、工艺和设备，防止恶臭污染物排放。

[第 23 条 · 第一款的新建、扩建项目 · 查看 Lean 形式化](盘锦市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的新建、扩建项目。新建或者扩建的工业类建设项目排放恶臭污染物时，纳入严格控制。 -/
inductive ProjectActivity where
  | newConstruction | expansion | other
  deriving DecidableEq

def subjectToStrictControl (activity : ProjectActivity)
    (industrial emitsOdorPollutant : Bool) : Bool :=
  industrial && emitsOdorPollutant &&
    (decide (activity = .newConstruction) || decide (activity = .expansion))

theorem odorousIndustrialExpansionIsControlled :
    subjectToStrictControl .expansion true true = true := by decide

example : subjectToStrictControl .newConstruction true true = true := by decide
example : subjectToStrictControl .expansion true false = false := by decide
example : subjectToStrictControl .other true true = false := by decide
```

</details>

> 第二十六条　石油、化工以及其他生产和使用有机溶剂的企业，应当采取措施对管道、设备进行日常维护、维修，减少物料泄漏，对泄漏的物料应当及时收集处理。
> 石油、化工企业应当推广应用新工艺、新材料、新设备，加强可燃性气体的回收，防止排放有毒有害气体及挥发性有机物造成大气污染。

[第 26 条 · 第一款的泄漏收集处理义务 · 查看 Lean 形式化](盘锦市大气污染防治条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的泄漏收集处理义务。石油、化工及其他生产或使用有机溶剂的企业，对泄漏物料应当及时收集处理。模型仅判断义务触发。 -/
def timelyCollectionAndHandlingRequired (petroleum chemical producesSolvent usesSolvent
    materialLeaked : Bool) : Bool :=
  (petroleum || chemical || producesSolvent || usesSolvent) && materialLeaked

theorem solventUserLeakRequiresResponse (producesSolvent : Bool) :
    timelyCollectionAndHandlingRequired false false producesSolvent true true = true := by
  cases producesSolvent <;> decide

example : timelyCollectionAndHandlingRequired false false false true true = true := by decide
example : timelyCollectionAndHandlingRequired false false false true false = false := by decide
example : timelyCollectionAndHandlingRequired false false false false true = false := by decide
```

</details>

### [盘锦市房屋建筑和市政基础设施工程质量管理条例](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af)

索引公布日 2021-04-16，施行日 2021-05-01。

> 第二十七条　违反本条例第九条规定，施工单位在施工中偷工减料，使用不合格建筑材料、建筑构配件和设备，或者有不按照工程设计图纸或者施工技术标准施工的其他行为的，责令改正，处工程合同价款2%以上4%以下罚款;造成建设工程质量不符合规定的质量标准的，负责返工、修理，并赔偿因此造成的损失；情节严重的,依据《建设工程质量管理条例》的相关规定处理。
> 前款所称工程合同价款是指违法行为直接涉及或者可能影响的分项工程、单位工程或者工程合同价款。

[第 27 条 · 第一款罚款幅度及第二款合同价款口径 · 查看 Lean 形式化](盘锦市房屋建筑和市政基础设施工程质量管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款罚款幅度及第二款合同价款口径。对第一款列举的施工违法行为，按第二款所指相关工程合同价款计算百分之二至百分之四罚款 -/
def constructionFineInRange (relevantContractPrice fine : Nat) : Prop :=
  2 * relevantContractPrice ≤ 100 * fine ∧ 100 * fine ≤ 4 * relevantContractPrice

theorem belowTwoPercentOutsideRange (relevantContractPrice fine : Nat)
    (hBelow : 100 * fine < 2 * relevantContractPrice) :
    ¬ constructionFineInRange relevantContractPrice fine := by
  intro hRange
  exact (Nat.not_lt_of_ge hRange.1) hBelow

example : constructionFineInRange 10000 200 := by unfold constructionFineInRange; decide
example : constructionFineInRange 10000 400 := by unfold constructionFineInRange; decide
example : ¬ constructionFineInRange 10000 401 := by unfold constructionFineInRange; decide
```

</details>

### [盘锦市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa)

索引公布日 2020-04-07，施行日 2020-05-01。

> 第二十五条　无偿献血，捐献造血干细胞、人体器官（组织）、遗体的，本人及其配偶、直系亲属可以在临床用血、人体器官（组织）移植等方面，依法获得优先或者优惠待遇。

[第 25 条 · 全文 · 查看 Lean 形式化](盘锦市文明行为促进条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。对法定捐献情形，本人、配偶或直系亲属可在临床用血、人体器官（组织）移植等方面依法获得优先或优惠待遇；须满足相应法定条件。 -/
inductive Donation where
  | unpaidBlood | hematopoieticStemCells | organOrTissue | remains | other
  deriving DecidableEq

inductive Beneficiary where
  | donor | spouse | linealRelative | other
  deriving DecidableEq

inductive BenefitArea where
  | clinicalBlood | organOrTissueTransplant | other (coveredByLaw : Bool)

def coveredBenefitArea : BenefitArea → Bool
  | .clinicalBlood | .organOrTissueTransplant => true
  | .other coveredByLaw => coveredByLaw

def eligibleForPriorityOrPreference (donation : Donation) (person : Beneficiary)
    (area : BenefitArea) (legalConditionsMet : Bool) : Bool :=
  legalConditionsMet && donation != .other && person != .other && coveredBenefitArea area

theorem spouseRequiresLegalConditions (donation : Donation) (area : BenefitArea) :
    eligibleForPriorityOrPreference donation .spouse area false = false := rfl

example : eligibleForPriorityOrPreference .unpaidBlood .spouse .clinicalBlood true = true := by decide
example : eligibleForPriorityOrPreference .remains .other .organOrTissueTransplant true = false := by decide
example : eligibleForPriorityOrPreference .organOrTissue .linealRelative (.other false) true = false := by decide
```

</details>

> 第二十九条　单位和个人有权利用手机、行车记录仪等电子设备，录制、拍摄不文明行为，并向有关部门投诉、举报。
> 市、县（区）人民政府应当设立投诉、举报平台并及时查处、反馈结果。受理投诉、举报的相关部门应当为投诉人、举报人保密。

[第 29 条 · 投诉举报受理部门 · 查看 Lean 形式化](盘锦市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报受理部门。相关部门受理不文明行为投诉或举报后，应当为相应人员保密。 -/
def confidentialityRequired (acceptedComplaint acceptedReport : Bool) : Bool :=
  acceptedComplaint || acceptedReport

theorem confidentialityAfterReport (acceptedComplaint : Bool) :
    confidentialityRequired acceptedComplaint true = true := by
  cases acceptedComplaint <;> decide

example : confidentialityRequired false true = true := by decide
example : confidentialityRequired false false = false := by decide
```

</details>

> 第三十条　市、县（区）人民政府应当设立不文明行为曝光平台。对违反本条例规定受到行政处罚且社会影响恶劣、群众反映集中的不文明行为，依法予以曝光，但涉及未成年人个人信息、个人隐私、国家秘密、商业秘密以及其他法律规定不得公开的信息除外。

[第 30 条 · 不文明行为曝光条件 · 查看 Lean 形式化](盘锦市文明行为促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不文明行为曝光条件。曝光须符合行政处罚、社会影响恶劣和群众反映集中三项条件，且不得涉及依法不得公开的信息。 -/
def exposureEligible (penalized severeImpact concentratedFeedback : Bool)
    (minorInfo privacy stateSecret tradeSecret otherwiseProtected : Bool) : Bool :=
  penalized && severeImpact && concentratedFeedback &&
    !(minorInfo || privacy || stateSecret || tradeSecret || otherwiseProtected)

theorem privacyBarsExposure (penalized severeImpact concentratedFeedback
    minorInfo stateSecret tradeSecret otherwiseProtected : Bool) :
    exposureEligible penalized severeImpact concentratedFeedback
      minorInfo true stateSecret tradeSecret otherwiseProtected = false := by
  simp [exposureEligible]

example : exposureEligible true true true false false false false false = true := by decide
example : exposureEligible true true false false false false false false = false := by decide
example : exposureEligible true true true true false false false false = false := by decide
```

</details>

### [盘锦市机动车停放管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85)

索引公布日 2024-10-09，施行日 2024-12-01。

> 第五条　公安机关交通管理、自然资源、发展改革、住房和城乡建设、民政、城市管理行政执法、市场监督管理、应急管理、交通运输等部门，按照各自职责，做好机动车停放管理的相关工作。

[第 5 条 · 全文 · 查看 Lean 形式化](盘锦市机动车停放管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。列举的部门在各自职责内承担机动车停放管理相关工作，其他部门可依法具有相关职责。 -/
inductive ParkingAuthority where
  | trafficPolice | naturalResources | developmentReform | housingConstruction
  | civilAffairs | urbanEnforcement | marketRegulation | emergencyManagement
  | transport | other
  deriving DecidableEq

def parkingManagementDuty (authority : ParkingAuthority)
    (withinRemit otherRelevantDepartment : Bool) : Bool :=
  withinRemit && (authority != .other || otherRelevantDepartment)

theorem naturalResourcesWithinRemit (withinRemit : Bool) :
    parkingManagementDuty .naturalResources withinRemit false = withinRemit := by
  cases withinRemit <;> decide

example : parkingManagementDuty .trafficPolice true false = true := by decide
example : parkingManagementDuty .transport false false = false := by decide
example : parkingManagementDuty .other true true = true := by decide
example : parkingManagementDuty .other true false = false := by decide
```

</details>

> 第十二条　居住区现有停车设施不能满足停车需要的，在不影响道路通行、消防安全，并且符合法律、法规的前提下，经业主依法共同决定，可以在业主共有部分的场地、道路设置业主共有的停车泊位。
> 居住区及周边停车设施无法满足停车需求的，在符合安全管理和基本通行条件下，公安机关交通管理部门可以在居住区周边支路及其等级以下的道路依法设置停车泊位。

[第 12 条 · 第一款 · 查看 Lean 形式化](盘锦市机动车停放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。在业主共有场地或道路设置共有泊位，须有停车不足、通行和消防均不受影响、合法及业主依法共同决定等条件 -/
def sharedParkingEligible (shortage accessUnaffected fireSafetyUnaffected lawful jointDecision commonSite : Bool) : Prop :=
  shortage = true ∧ accessUnaffected = true ∧ fireSafetyUnaffected = true ∧
    lawful = true ∧ jointDecision = true ∧ commonSite = true

theorem sharedSpaceKeepsAccess (shortage access fireSafety lawful decision site : Bool)
    (eligible : sharedParkingEligible shortage access fireSafety lawful decision site) :
    access = true ∧ fireSafety = true :=
  ⟨eligible.2.1, eligible.2.2.1⟩

example : sharedParkingEligible true true true true true true := by
  unfold sharedParkingEligible
  decide
example : ¬ sharedParkingEligible true true true true false true := by
  unfold sharedParkingEligible
  decide
```

</details>

> 第十八条　任何单位和个人不得在下列区域停放机动车：
> （一）在设有禁停标志、标线的路段，在机动车道与非机动车道、人行道之间设有隔离设施的路段以及人行横道、施工地段；
> （二）交叉路口、铁路道口、急弯路、宽度不足四米的窄路、桥梁、陡坡、隧道以及距离上述地点五十米以内的路段；
> （三）公共汽车站、急救站、加油站、加气站、消防栓或者消防队（站）门前以及距离上述地点三十米以内的路段，除使用上述设施的以外；
> （四）法律、法规规定的其他禁止停车的区域。
> 上述区域应当设置禁停标志，并根据需要设置电子监控设施。

[第 18 条 · 第一款第三项 · 查看 Lean 形式化](盘锦市机动车停放管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第三项。列明设施门前或其三十米以内禁止停车，使用该设施的情形适用本项例外 -/
def facilityParkingProhibited (listedFacility atEntrance usingFacility : Bool) (distanceMetres : Nat) : Prop :=
  listedFacility = true ∧ (atEntrance = true ∨ distanceMetres ≤ 30) ∧ usingFacility = false

theorem facilityUseException (listedFacility entrance : Bool) (distanceMetres : Nat) :
    ¬ facilityParkingProhibited listedFacility entrance true distanceMetres := by
  intro prohibited
  cases prohibited.2.2

example : facilityParkingProhibited true false false 30 := by
  unfold facilityParkingProhibited
  decide
example : ¬ facilityParkingProhibited true false false 31 := by
  unfold facilityParkingProhibited
  decide
example : ¬ facilityParkingProhibited true true true 0 := by
  unfold facilityParkingProhibited
  decide
```

</details>

> 第二十二条　违反本条例第十八条第一款、第十九条第（一）项规定的，公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离。
> 机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，处一百元罚款，并可以将该机动车拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。公安机关交通管理部门拖车不得向当事人收取费用，并应当及时告知当事人停放地点。

[第 22 条 · 第二款罚款部分 · 查看 Lean 形式化](盘锦市机动车停放管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款罚款部分。相关违法停车妨碍通行，且驾驶人不在场或在场拒绝立即驶离时，处罚一百元 -/
def parkingFineAmount (coveredViolation obstructs driverPresent refusesToLeave : Bool) : Nat :=
  if coveredViolation && obstructs && (!driverPresent || refusesToLeave) then 100 else 0

theorem noFineWhenPresentAndCompliant (coveredViolation obstructs : Bool) :
    parkingFineAmount coveredViolation obstructs true false = 0 := by
  cases coveredViolation <;> cases obstructs <;> decide

example : parkingFineAmount true true false false = 100 := by decide
example : parkingFineAmount true true true true = 100 := by decide
example : parkingFineAmount true false false false = 0 := by decide
```

</details>

### [盘锦市殡葬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515)

索引公布日 2021-04-16，施行日 2021-05-01。

> 第十五条　禁止在公墓以外建造坟墓。
> 县（区）人民政府应当对本行政区域公墓以外尚未迁移的坟墓加强管理，确定坟墓管理单位，明确管理责任，制定规划逐步迁移，或者就地深埋，不留坟头墓碑。受国家保护的具有历史、艺术、科学价值的坟墓除外。
> 违反第一款规定，由民政部门责令限期改正；逾期不改正的，由自然资源、水利、林业等主管部门按照土地管理、基本农田保护、河道管理、森林等法律、法规处罚。

[第 15 条 · 第二款既有坟墓管理 · 查看 Lean 形式化](盘锦市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款既有坟墓管理。县区政府对辖区公墓外未迁移坟墓负管理责任，受国家保护的历史、艺术、科学价值坟墓除外 -/
def graveManagementApplies (inJurisdiction outsideCemetery notRelocated protectedGrave : Bool) : Bool :=
  inJurisdiction && outsideCemetery && notRelocated && !protectedGrave

theorem protectedGraveExcluded (inJurisdiction outsideCemetery notRelocated : Bool) :
    graveManagementApplies inJurisdiction outsideCemetery notRelocated true = false := by
  simp [graveManagementApplies]

example : graveManagementApplies true true true false = true := by decide
example : graveManagementApplies true true true true = false := by decide
```

</details>

> 第十六条　因建设需要迁移坟墓的，建设单位应当按照相关法律、法规和公平公正原则制定迁移补偿方案，承担迁移补偿费用，并按照下列方式处理：
> （一）有联系人的，直接通知相关联系人；无联系人的，在本市主要媒体和坟墓所在地发布、张贴迁坟公告，通知相关联系人在六十日内认领，选定迁移补偿方式，办理迁移手续；
> （二）公告期限届满无人认领的，由建设单位绘图、摄影摄像、建档立册后起葬，土葬遗体予以火化，并与殡仪馆、公墓、骨灰堂等殡葬服务单位签订协议，将骨灰和档案交其保管；
> （三）超过两年仍无人认领的，由保管单位公告六十日后，按照节地生态方式安葬。
> 本条例施行后违法新建坟墓以及扩建坟墓增加的部分，不纳入补偿范围。

[第 16 条 · 首段及末款的迁移补偿范围 · 查看 Lean 形式化](盘锦市殡葬管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首段及末款的迁移补偿范围。因建设迁移坟墓时，本条例施行后违法新建的坟墓和扩建增加的部分排除在补偿范围外。通过这项排除条件的核对，不能单独推出具有补偿资格。 -/
def notExcludedByLastParagraph
    (constructionRelocation illegalNewAfterEffective expandedPartAfterEffective : Bool) : Bool :=
  constructionRelocation && !illegalNewAfterEffective && !expandedPartAfterEffective

theorem constructionRelocationInScope
    (constructionRelocation illegalNewAfterEffective expandedPartAfterEffective : Bool)
    (hConstruction : constructionRelocation = true)
    (hNew : illegalNewAfterEffective = false) (hExpanded : expandedPartAfterEffective = false) :
    notExcludedByLastParagraph constructionRelocation illegalNewAfterEffective
      expandedPartAfterEffective = true := by
  simp [notExcludedByLastParagraph, hConstruction, hNew, hExpanded]

example : notExcludedByLastParagraph true false false = true := by decide
example : notExcludedByLastParagraph true false true = false := by decide
example : notExcludedByLastParagraph true true false = false := by decide
```

</details>

### [盘锦市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd)

索引公布日 2025-12-04，施行日 2025-12-31。

> 第十八条　市、县（区）人民政府、有关部门应当整合完善气象灾害监测信息网络，建立多元信息共享平台，实现气象信息资源共享。
> 自然资源、生态环境、交通运输、水利、农业农村、应急管理、水文、通信、电力等部门和单位设置气象监测设施，应当符合国家标准或者行业标准，纳入气象灾害监测信息网络。

[第 18 条 · 第二款 · 查看 Lean 形式化](盘锦市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。所列部门和单位设置的气象监测设施须符合国家标准或行业标准，并纳入监测信息网络 -/
def monitoringFacilityCompliant (nationalStandard industryStandard inNetwork : Bool) : Prop :=
  (nationalStandard = true ∨ industryStandard = true) ∧ inNetwork = true

theorem standardsDoNotReplaceNetworkInclusion (nationalStandard industryStandard : Bool) :
    ¬ monitoringFacilityCompliant nationalStandard industryStandard false := by
  intro compliant
  cases compliant.2

example : monitoringFacilityCompliant false true true := by
  unfold monitoringFacilityCompliant
  decide
example : ¬ monitoringFacilityCompliant true true false := by
  unfold monitoringFacilityCompliant
  decide
```

</details>

> 第二十四条　台风、暴雨（雪）、大风等气象灾害红色预警信号生效期间，下列单位应当立即采取措施防灾避险。
> 中小学校、职业学校、幼儿园、托育机构等应当按照当地人民政府有关规定，采取停课等措施。对已经到校的学生，学校应当妥善安排教学活动，并做好安全防护工作。
> 客运车站、码头、港口、公交等运营管理单位应当适时调整、暂停或者取消班次，妥善安置滞留乘客。
> 景区、公园、游乐场等经营管理单位应当采取停止营业、关闭相关区域、组织人员避险等措施。
> 在建工地的管理单位应当对设施和设备进行加固，受影响较大的区域应当停止高空作业和户外施工。
> 户外广告和牌匾等户外设施的所有人、管理人、使用人应当依法加强对户外设施的安全检查，采取加固或者拆除等安全防范措施，消除安全隐患。
> 除国家机关和直接保障社会公众生产生活运行的企业事业单位外，其他单位可以采取临时停工、停业或者调整工作时间等措施。

[第 24 条 · 末款 · 查看 Lean 形式化](盘锦市气象灾害防御条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末款。适用的红色预警生效期间，国家机关和直接保障社会公众生产生活运行的企事业单位以外的其他单位，可采取临时停工、停业或调时措施 -/
def temporaryAdjustmentPermitted (redAlertActive governmentAgency directPublicServiceEntity : Bool) : Prop :=
  redAlertActive = true ∧ governmentAgency = false ∧ directPublicServiceEntity = false

theorem excludedUnitsNotCovered (redAlertActive governmentAgency publicService : Bool)
    (excluded : governmentAgency = true ∨ publicService = true) :
    ¬ temporaryAdjustmentPermitted redAlertActive governmentAgency publicService := by
  intro permitted
  rcases excluded with agency | service
  · have impossible := agency.symm.trans permitted.2.1
    cases impossible
  · have impossible := service.symm.trans permitted.2.2
    cases impossible

example : temporaryAdjustmentPermitted true false false := by
  unfold temporaryAdjustmentPermitted
  decide
example : ¬ temporaryAdjustmentPermitted true false true := by
  unfold temporaryAdjustmentPermitted
  decide
```

</details>

> 第三十五条　本条例自2025年12月31日起施行。

[第 35 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251231 day

theorem boundary : ¬ started 20251230 ∧ started 20251231 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [盘锦市湿地保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41)

索引公布日 2017-04-13，施行日 2017-05-01。

> 第三十四条　违反本条例规定，市、县（区）人民政府及其有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员，按照规定实行行政问责，依法给予行政处分；构成犯罪的，依法追究刑事责任：
> 1.  在湿地保护范围内违法审批建设项目的；
> 2.  未实施湿地保护规划的；
> 3.  未依法采取湿地保护措施的；
> 4.  发现违反湿地保护规定的行为不依法及时查处的；
> 5.  其他滥用职权、玩忽职守、徇私舞弊的行为。

[第 34 条 · 行政问责部分 · 查看 Lean 形式化](盘锦市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政问责部分。对条例所列违法履职行为，依规定向直接负责的主管人员和其他直接责任人员实行行政问责 -/
def wetlandAccountability (responsible unlawfulApproval omittedPlan omittedProtection
    omittedEnforcement otherListedMisconduct : Bool) : Prop :=
  responsible = true ∧ (unlawfulApproval = true ∨ omittedPlan = true ∨ omittedProtection = true ∨
    omittedEnforcement = true ∨ otherListedMisconduct = true)

theorem approvalOrPlanFailureTriggersAccountability
    (responsible unlawfulApproval omittedPlan omittedProtection omittedEnforcement other : Bool)
    (direct : responsible = true) (breach : unlawfulApproval = true ∨ omittedPlan = true) :
    wetlandAccountability responsible unlawfulApproval omittedPlan omittedProtection omittedEnforcement other := by
  refine ⟨direct, ?_⟩
  rcases breach with approval | plan
  · exact Or.inl approval
  · exact Or.inr (Or.inl plan)

example : wetlandAccountability true false true false false false := by
  unfold wetlandAccountability
  decide
example : ¬ wetlandAccountability false true true false false false := by
  unfold wetlandAccountability
  decide
```

</details>

### [盘锦市烟花爆竹燃放管理规定](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c4f1f647b19)

索引公布日 2023-08-08，施行日 2023-09-01。

> 第一条　本市行政区域内烟花爆竹的燃放活动适用本规定。

[第 1 条 · 地域与事项适用范围 · 查看 Lean 形式化](盘锦市烟花爆竹燃放管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与事项适用范围。本市行政区域内的相关活动适用本规定 -/
def appliesToActivity (withinCity coveredActivity : Bool) : Bool :=
  withinCity && coveredActivity

theorem outsideCityNotCovered (coveredActivity : Bool) :
    appliesToActivity false coveredActivity = false := by
  rfl

example : appliesToActivity true true = true := by decide
example : appliesToActivity true false = false := by decide
```

</details>

> 第三条　国家机关、社会团体、企事业单位和其他组织是本单位烟花爆竹燃放管理的责任主体，应当做好本单位燃放烟花爆竹的管理工作。
> 村（居）民委员会、业主委员会应当协助做好烟花爆竹燃放管理工作，可以就本居住区域有关烟花爆竹燃放事项依法制定规约。
> 物业服务企业、酒店、宾馆等对服务区域或者责任区域内违法燃放烟花爆竹的行为，应当予以劝阻；劝阻无效的，及时向公安机关报告。

[第 3 条 · 责任主体、社区协助及报告义务 · 查看 Lean 形式化](盘锦市烟花爆竹燃放管理规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任主体、社区协助及报告义务。单位承担本单位管理责任，村居民委员会和业委会负有协助义务并可依法制定居住区域规约，服务或责任区域内劝阻无效时及时向公安机关报告 -/
inductive ManagementActor where
  | organization | communityCommittee | ownersCommittee | serviceProvider

def hasInternalManagementDuty : ManagementActor → Bool
  | .organization => true
  | _ => false

def hasCommunityAssistanceDuty : ManagementActor → Bool
  | .communityCommittee | .ownersCommittee => true
  | _ => false

def mayAdoptCommunityRules (actor : ManagementActor)
    (withinResidentialArea lawful : Bool) : Bool :=
  hasCommunityAssistanceDuty actor && withinResidentialArea && lawful

def mustIntervene (actor : ManagementActor) (inAssignedArea violation : Bool) : Bool :=
  match actor with
  | .serviceProvider => inAssignedArea && violation
  | _ => false

def mustPromptlyReportToPolice (actor : ManagementActor)
    (inAssignedArea violation interventionFailed : Bool) : Bool :=
  mustIntervene actor inAssignedArea violation && interventionFailed

theorem unsuccessfulInterventionRequiresReport :
    mustPromptlyReportToPolice .serviceProvider true true true = true := by decide

example : mustPromptlyReportToPolice .serviceProvider true true false = false := by decide
example : mustIntervene .serviceProvider false true = false := by decide
example : hasInternalManagementDuty .organization = true := by decide
example : mayAdoptCommunityRules .ownersCommittee true false = false := by decide
```

</details>

> 第四条　市、县（区）人民政府和相关部门应当组织开展依法、文明、安全燃放烟花爆竹的宣传教育活动。
> 广播、电视、报刊、网络等媒体应当开展依法燃放烟花爆竹和移风易俗等公益宣传以及典型案件的报道。

[第 4 条 · 政府部门及媒体的宣传职责 · 查看 Lean 形式化](盘锦市烟花爆竹燃放管理规定.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府部门及媒体的宣传职责。市县区政府和相关部门组织宣传教育，媒体开展公益宣传及典型案件报道 -/
inductive PublicityActor where
  | cityGovernment | countyOrDistrictGovernment | relevantDepartment | media

inductive PublicityDuty where
  | organizeEducation | publicInterestPublicity | reportRepresentativeCases

def publicityDuty : PublicityActor → PublicityDuty → Bool
  | .cityGovernment, .organizeEducation
  | .countyOrDistrictGovernment, .organizeEducation
  | .relevantDepartment, .organizeEducation
  | .media, .publicInterestPublicity
  | .media, .reportRepresentativeCases => true
  | _, _ => false

theorem mediaHasBothCommunicationDuties :
    publicityDuty .media .publicInterestPublicity = true ∧
    publicityDuty .media .reportRepresentativeCases = true := by decide

example : publicityDuty .countyOrDistrictGovernment .organizeEducation = true := by decide
example : publicityDuty .media .organizeEducation = false := by decide
```

</details>

> 第五条　本市全域范围内实行烟花爆竹限时燃放制度。
> 农历腊月二十三、除夕至正月初五、正月十五，可以燃放烟花爆竹。
> 其他时间和市人民政府发布的重污染天气预警期间，禁止燃放烟花爆竹。

[第 5 条 · 全文 · 查看 Lean 形式化](盘锦市烟花爆竹燃放管理规定.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。本市全域在指定农历日期以外或市政府发布的重污染天气预警期间禁止燃放。日期按所在年实际除夕及有效农历日认定。 -/
inductive LunarDate where
  | twelfthMonth (day : Nat) (isEve : Bool)
  | firstMonth (day : Nat)
  | otherMonth

def withinFestivalWindow : LunarDate → Bool
  | .twelfthMonth day isEve => day == 23 || isEve
  | .firstMonth day => (1 ≤ day && day ≤ 5) || day == 15
  | .otherMonth => false

def fireworksTimeProhibited (inCity cityWarning : Bool) (date : LunarDate) : Bool :=
  inCity && (cityWarning || !withinFestivalWindow date)

theorem warningOverridesCalendar (date : LunarDate) :
    fireworksTimeProhibited true true date = true := rfl

example : fireworksTimeProhibited true false (.firstMonth 5) = false := by decide
example : fireworksTimeProhibited true false (.firstMonth 6) = true := by decide
example : fireworksTimeProhibited true false (.twelfthMonth 29 true) = false := by decide
example : fireworksTimeProhibited true true (.firstMonth 15) = true := by decide
example : fireworksTimeProhibited false true .otherMonth = false := by decide
```

</details>

> 第六条　申请举办焰火晚会以及其他大型焰火燃放活动，主办单位应当按照分级管理的规定，依法向公安部门提出申请。受理申请的公安部门依法进行审查，对符合条件的，核发《焰火燃放许可证》。

[第 6 条 · 大型活动申请与受理审查 · 查看 Lean 形式化](盘锦市烟花爆竹燃放管理规定.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型活动申请与受理审查。主办单位依分级管理向公安部门申请，受理申请的公安部门依法审查 -/
inductive ApplicationActor where
  | organizer | receivingPolice | otherAgency

def mustApplyToPolice (actor : ApplicationActor) (largeEvent : Bool) : Bool :=
  match actor with
  | .organizer => largeEvent
  | _ => false

def mustReviewApplication : ApplicationActor → Bool
  | .receivingPolice => true
  | _ => false

theorem reviewAssignedToReceivingPolice :
    mustReviewApplication .receivingPolice = true ∧
    mustReviewApplication .otherAgency = false := by decide

example : mustApplyToPolice .organizer true = true := by decide
example : mustApplyToPolice .otherAgency true = false := by decide
```

</details>

> 第七条　特殊情况需要对禁止燃放烟花爆竹的时间或者地点进行临时调整的，由市、县（区）人民政府决定并向社会公告。

[第 7 条 · 临时调整的决定和公告程序 · 查看 Lean 形式化](盘锦市烟花爆竹燃放管理规定.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时调整的决定和公告程序。特殊情况需要临时调整时，市县区政府决定并向社会公告 -/
inductive AdjustmentAuthority where
  | cityGovernment | countyOrDistrictGovernment | other

def canDecideAdjustment : AdjustmentAuthority → Bool
  | .cityGovernment | .countyOrDistrictGovernment => true
  | .other => false

def meetsTemporaryAdjustmentProcedure
    (authority : AdjustmentAuthority) (specialNeed hasDecision publicNotice : Bool) : Bool :=
  canDecideAdjustment authority && specialNeed && hasDecision && publicNotice

theorem temporaryAdjustmentNeedsPublicNotice
    (authority : AdjustmentAuthority) (specialNeed hasDecision : Bool) :
    meetsTemporaryAdjustmentProcedure authority specialNeed hasDecision false = false := by
  cases authority <;> cases specialNeed <;> cases hasDecision <;> decide

example : meetsTemporaryAdjustmentProcedure .cityGovernment true true true = true := by decide
example : meetsTemporaryAdjustmentProcedure .other true true true = false := by decide
```

</details>

> 第八条　下列地点禁止燃放烟花爆竹：
> （一）国家机关驻地；
> （二）文物保护单位；
> （三）车站、码头等交通枢纽，铁路线路安全保护区内；
> （四）易燃易爆物品生产、储存单位；
> （五）幼儿园、学校、养老机构、医疗机构；
> （六）输变电设施安全保护区内；
> （七）油田重要设施、苇田、稻田、林地、草原等重点防火区；
> （八）市、县（区）人民政府规定的禁止燃放烟花爆竹的其他地点。

[第 8 条 · 全文 · 查看 Lean 形式化](盘锦市烟花爆竹燃放管理规定.lean#L179)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。场所符合任一法定列举类别或由市、县（区）人民政府规定为禁放地点，即适用本条禁令。 -/
structure FireworksSite where
  governmentPremises : Bool := false
  protectedCulturalSite : Bool := false
  transportHub : Bool := false
  railwayProtectionZone : Bool := false
  flammableOrExplosiveProductionOrStorage : Bool := false
  kindergarten : Bool := false
  school : Bool := false
  elderCareInstitution : Bool := false
  medicalInstitution : Bool := false
  powerTransmissionProtectionZone : Bool := false
  keyFirePreventionZone : Bool := false
  designatedByCityGovernment : Bool := false
  designatedByCountyOrDistrictGovernment : Bool := false

def fireworksSiteProhibited (site : FireworksSite) : Bool :=
  site.governmentPremises || site.protectedCulturalSite || site.transportHub ||
  site.railwayProtectionZone || site.flammableOrExplosiveProductionOrStorage ||
  site.kindergarten || site.school || site.elderCareInstitution ||
  site.medicalInstitution || site.powerTransmissionProtectionZone ||
  site.keyFirePreventionZone || site.designatedByCityGovernment ||
  site.designatedByCountyOrDistrictGovernment

theorem schoolIsProhibited :
    fireworksSiteProhibited { school := true } = true := by decide

example : fireworksSiteProhibited { designatedByCountyOrDistrictGovernment := true } = true := by decide
example : fireworksSiteProhibited {} = false := by decide
```

</details>

> 第九条　燃放烟花爆竹，应当按照燃放说明燃放，不得以危害公共安全和人身、财产安全的方式燃放。

[第 9 条 · 全文 · 查看 Lean 形式化](盘锦市烟花爆竹燃放管理规定.lean#L221)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。燃放行为必须遵守燃放说明，且方式不得危害公共、人身或财产安全。 -/
def compliesWithFireworksConduct (followsInstructions endangersPublic
    endangersPerson endangersProperty : Bool) : Bool :=
  followsInstructions && !(endangersPublic || endangersPerson || endangersProperty)

theorem propertyDangerDespiteInstructions (publicDanger personDanger : Bool) :
    compliesWithFireworksConduct true publicDanger personDanger true = false := by
  cases publicDanger <;> cases personDanger <;> decide

example : compliesWithFireworksConduct true false false false = true := by decide
example : compliesWithFireworksConduct false false false false = false := by decide
```

</details>

### [盘锦市物业管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc)

索引公布日 2019-04-11，施行日 2019-05-01。

> 第二十九条　物业管理区域内，供水、供电、供气、供热等专业经营单位应当按照最终用户使用的计量器具显示计量值向其收取费用（未安装供热计量器具的除外），不得转嫁户外管线或者其他设施的损耗和损失。\
> 物业管理区域内的公共路灯、楼梯灯、人民防空工程、车库、电梯、二次供水、安全防范设施设备的用电，绿化用水用电，消防用水等的收费，应当执行居民使用价格标准。洗车、餐饮等经营性用水、用电、用气、用热除外。
> 专业经营单位可以委托物业服务企业代收有关费用，并按照约定支付手续费，但接受委托的物业服务企业，不得向业主收取手续费等额外费用。
> 专业经营单位应当承担最终用户计量器具外的户外管线或者其他设施的维修、养护责任。

[第 29 条 · 第一款最终用户计量收费 · 查看 Lean 形式化](盘锦市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款最终用户计量收费。物业管理区域内的专业经营单位依最终用户计量器具显示值收费，未安装供热计量器具的供热除外 -/
def requiresMeterBasedBilling
    (inPropertyArea professionalOperator heating heatingMeterInstalled : Bool) : Bool :=
  inPropertyArea && professionalOperator && (!heating || heatingMeterInstalled)

theorem unmeteredHeatingExcluded (inPropertyArea professionalOperator : Bool) :
    requiresMeterBasedBilling inPropertyArea professionalOperator true false = false := by
  simp [requiresMeterBasedBilling]

example : requiresMeterBasedBilling true true true true = true := by decide
example : requiresMeterBasedBilling true true true false = false := by decide
example : requiresMeterBasedBilling true true false false = true := by decide
```

</details>

### [盘锦市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f)

索引公布日 2021-04-16，施行日 2021-07-01。

> 第十五条　生活垃圾收集容器归集点不具备收集运输车辆通行和装载作业条件的，街道办事处（镇人民政府）应当组织生活垃圾分类管理责任人和收集运输单位协商确定归集点。
> 归集点确需临时设置在城市道路两侧的，街道办事处（镇人民政府）可以根据需要，向公安机关交通管理部门申请收集运输车辆专用停车泊位。

[第 15 条 · 生活垃圾收集容器归集点 · 查看 Lean 形式化](盘锦市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾收集容器归集点。缺乏车辆通行或装载条件时，由街道办事处或镇人民政府组织责任人与收运单位协商归集点。确需临时设置在城市道路两侧且有泊位需求时，可向公安机关交通管理部门提出申请。 -/
def consultationRequired (vehicleAccess loadingPossible : Bool) : Bool :=
  !(vehicleAccess && loadingPossible)

def mayApplyForParking (necessaryTemporaryRoadsidePoint parkingNeeded : Bool) : Bool :=
  necessaryTemporaryRoadsidePoint && parkingNeeded

theorem lackOfLoadingRequiresConsultation (vehicleAccess : Bool) :
    consultationRequired vehicleAccess false = true := by
  cases vehicleAccess <;> decide

example : consultationRequired true false = true := by decide
example : consultationRequired true true = false := by decide
example : mayApplyForParking true true = true := by decide
example : mayApplyForParking true false = false := by decide
```

</details>

> 第二十一条　生活垃圾处置单位应当按照国家有关规定取得城市生活垃圾经营性处置服务许可证，并遵守下列规定：
> （一）按规定接收、分类处置生活垃圾；
> （二）建立生活垃圾管理台账，如实记录生活垃圾来源、种类、数量等情况，并及时向市、县（区）住房和城乡建设行政主管部门报送；
> （三）将在线监测系统信息传送至生活垃圾分类管理信息平台；
> （四）经过处置产生的肥料、炉渣等，应当进行资源化利用；
> （五）其他有关法律法规和行业规范、操作规程等规定。

[第 21 条 · 生活垃圾处置单位的许可证和台账报送 · 查看 Lean 形式化](盘锦市生活垃圾分类管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾处置单位的许可证和台账报送。本模型核对经营性处置服务许可证、如实记录来源种类数量和向住房城乡建设主管部门及时报送。 -/
def meetsLicenseAndRecordChecks (licensed truthfulSource truthfulType truthfulQuantity
    timelySubmissionToHousingAuthority : Bool) : Bool :=
  licensed && truthfulSource && truthfulType && truthfulQuantity &&
    timelySubmissionToHousingAuthority

theorem lateSubmissionFailsRecordChecks (licensed truthfulSource truthfulType
    truthfulQuantity : Bool) :
    meetsLicenseAndRecordChecks licensed truthfulSource truthfulType truthfulQuantity false =
      false := by
  cases licensed <;> cases truthfulSource <;> cases truthfulType <;>
    cases truthfulQuantity <;> decide

example : meetsLicenseAndRecordChecks true true true true true = true := by decide
example : meetsLicenseAndRecordChecks true true true false true = false := by decide
```

</details>

### [盘锦市节约用水条例](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37)

索引公布日 2021-04-16，施行日 2021-05-01。

> 第八条　下列用水实行计划管理：
> （一）依法获得取水权的用水户；
> （二）城乡公共供水管网内年用水量在2000立方米以上的用水户；
> （三）在干旱等特殊时期确定的其他用水户。

[第 8 条 · 计划用水管理的适用范围 · 查看 Lean 形式化](盘锦市节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划用水管理的适用范围。依法取得取水权、管网内年用水量达到二千立方米、特殊时期另行确定三种情形均可触发计划管理 -/
def usesPlannedManagement
    (lawfulWithdrawalRight inPublicNetwork designatedInSpecialPeriod : Bool)
    (annualCubicMeters : Nat) : Bool :=
  lawfulWithdrawalRight || (inPublicNetwork && decide (2000 ≤ annualCubicMeters)) ||
    designatedInSpecialPeriod

theorem networkUseAtThreshold (annualCubicMeters : Nat) (hVolume : 2000 ≤ annualCubicMeters) :
    usesPlannedManagement false true false annualCubicMeters = true := by
  simp [usesPlannedManagement, hVolume]

example : usesPlannedManagement false true false 2000 = true := by decide
example : usesPlannedManagement false true false 1999 = false := by decide
example : usesPlannedManagement true false false 0 = true := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [盘锦市城乡容貌和环境卫生管理条例](原文/盘锦市城乡容貌和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 机构身份与职责记录](条文补录14801.lean#L10) · [第 5 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 层级履行核对](条文补录4701.lean#L13) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 分项义务](条文补录301.lean#L30) · [第 13 条 · 义务](行为规范001.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 15 条 · 罚款区间](条文补录001.lean#L14) · [第 16 条 · 罚款区间](条文补录001.lean#L34) · [第 17 条 · 罚款区间](条文补录001.lean#L48) · [第 18 条 · 分句条件义务](条文补录601.lean#L14) · [第 19 条 · 罚款区间](条文补录001.lean#L62) · [第 20 条 · 罚款区间](条文补录001.lean#L78) · [第 21 条 · 罚款区间](条文补录001.lean#L93) · [第 22 条 · 罚款区间](条文补录001.lean#L110) · [第 23 条 · 罚款区间](条文补录001.lean#L125) · [第 24 条 · 罚款区间](条文补录001.lean#L142) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 26 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 27 条 · 罚款区间](条文补录001.lean#L158) · [第 28 条 · 罚款区间](条文补录001.lean#L173) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 31 条 · 罚款区间](条文补录001.lean#L188) · [第 32 条 · 鼓励事项](条文补录1501.lean#L12) · [第 33 条 · 罚款区间](条文补录001.lean#L204) · [第 34 条 · 罚款区间](条文补录001.lean#L219) · [第 35 条 · 罚款区间](条文补录001.lean#L233) · [第 36 条 · 罚款区间](条文补录001.lean#L259) · [第 37 条 · 制定编制主体](条文补录2201.lean#L12) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 39 条 · 会同职责核对](条文补录2801.lean#L13) · [第 40 条 · 罚款区间](条文补录001.lean#L274) · [第 41 条 · 义务](行为规范001.lean#L20) · [42](盘锦市城乡容貌和环境卫生管理条例.lean#L11) · [第 43 条 · 义务](行为规范001.lean#L24) · [第 44 条 · 层级履行核对](条文补录4701.lean#L28) · [第 45 条 · 批准或同意等前提](条文补录501.lean#L28) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 47 条 · 加强工作](条文补录1701.lean#L25) · [第 48 条 · 及时办理](条文补录1201.lean#L13) · [第 49 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 50 条 · 法律法规转致](条文补录1001.lean#L13) · [第 51 条 · 义务](行为规范001.lean#L28) · [第 52 条 · 条件许可行为](条文补录901.lean#L12) · [第 53 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 54 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 55 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 57 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 58 条 · 决定审批主体](条文补录2201.lean#L25) · [第 59 条 · 何时开始施行](条文补录14201.lean#L14) |
| [盘锦市大气污染防治条例](原文/盘锦市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L51) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 层级履行核对](条文补录4701.lean#L43) · [第 5 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L46) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 12 条 · 分句条件禁止](条文补录601.lean#L53) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 14 条 · 并列义务](条文补录401.lean#L15) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 16 条 · 如实提供](条文补录1201.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L50) · [第 18 条 · 阶段义务](条文补录501.lean#L54) · [第 19 条 · 规划方案核对](条文补录1401.lean#L26) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 21 条 · 义务](行为规范001.lean#L54) · [第 22 条 · 并列两项任务](条文补录1101.lean#L13) · [23](盘锦市大气污染防治条例.lean#L11) · [第 24 条 · 社会公开](条文补录1201.lean#L39) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [26](盘锦市大气污染防治条例.lean#L33) · [第 27 条 · 周期办理](条文补录1201.lean#L52) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 29 条 · 并列两项任务](条文补录1101.lean#L26) · [第 30 条 · 分句条件义务](条文补录601.lean#L66) · [第 31 条 · 标准规范核对](条文补录1401.lean#L39) · [第 32 条 · 制定文件](条文补录1601.lean#L51) · [第 33 条 · 前件合读与禁止行为](条文补录15301.lean#L11) · [第 34 条 · 清单义务适用](条文补录2001.lean#L13) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 37 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 38 条 · 义务](行为规范001.lean#L58) · [第 39 条 · 层级履行核对](条文补录4701.lean#L58) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 41 条 · 义务](行为规范001.lean#L62) · [第 42 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 43 条 · 并列义务](条文补录401.lean#L28) · [第 44 条 · 义务](行为规范001.lean#L66) · [第 45 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 46 条 · 法律法规转致](条文补录1001.lean#L52) · [第 47 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 48 条 · 罚款区间](条文补录001.lean#L332) · [第 49 条 · 罚款区间](数值规则.lean#L41) · [第 50 条 · 罚款区间](条文补录001.lean#L345) · [第 51 条 · 罚款区间](条文补录001.lean#L358) · [第 52 条 · 罚款区间](条文补录001.lean#L371) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 55 条 · 何时开始施行](条文补录001.lean#L384) |
| [盘锦市房屋建筑和市政基础设施工程质量管理条例](原文/盘锦市房屋建筑和市政基础设施工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 3 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 6 条 · 分句条件义务](条文补录601.lean#L79) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 8 条 · 规定要求核对](条文补录1401.lean#L52) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 10 条 · 条件义务](条文补录401.lean#L41) · [第 11 条 · 期限余量](数值规则.lean#L54) · [第 12 条 · 阶段义务](条文补录501.lean#L67) · [第 13 条 · 义务](行为规范001.lean#L73) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 16 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L77) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 20 条 · 阶段义务](条文补录501.lean#L80) · [第 21 条 · 义务](行为规范001.lean#L81) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 23 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 25 条 · 罚款区间](条文补录001.lean#L397) · [第 26 条 · 罚款区间](条文补录001.lean#L410) · [27](盘锦市房屋建筑和市政基础设施工程质量管理条例.lean#L11) · [第 28 条 · 罚款区间](条文补录001.lean#L423) · [第 29 条 · 罚款区间](条文补录001.lean#L436) · [第 30 条 · 罚款区间](条文补录001.lean#L450) · [第 31 条 · 罚款区间](条文补录001.lean#L467) · [第 32 条 · 罚款区间](条文补录001.lean#L480) · [第 33 条 · 罚款区间](条文补录001.lean#L493) · [第 34 条 · 法律法规转致](条文补录1001.lean#L78) · [第 35 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 36 条 · 排除适用与事项核对](条文补录8501.lean#L25) · [第 37 条 · 何时开始施行](条文补录14201.lean#L42) |
| [盘锦市文明行为促进条例](原文/盘锦市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L67) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L14) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L88) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 11 条 · 原列首项的适用要件与按项核对明列禁止](条文补录21901.lean#L12) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 14 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L29) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 16 条 · 并列两项任务](条文补录1101.lean#L39) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 18 条 · 健全或完善事项](条文补录1601.lean#L103) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 20 条 · 分句条件义务](条文补录601.lean#L105) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 22 条 · 义务](行为规范001.lean#L92) · [第 23 条 · 条件义务](条文补录401.lean#L54) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [25](盘锦市文明行为促进条例.lean#L57) · [第 26 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 28 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [29](盘锦市文明行为促进条例.lean#L11) · [30](盘锦市文明行为促进条例.lean#L27) · [第 31 条 · 义务](行为规范001.lean#L96) · [第 32 条 · 责任转致核对](条文补录3301.lean#L12) · [第 33 条 · 罚款区间](条文补录001.lean#L506) · [第 34 条 · 罚款区间](数值规则.lean#L69) · [第 35 条 · 条件义务](条文补录401.lean#L67) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 38 条 · 何时开始施行](条文补录14201.lean#L56) |
| [盘锦市机动车停放管理条例](原文/盘锦市机动车停放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域边界与适用事项比对](条文补录15002.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [5](盘锦市机动车停放管理条例.lean#L88) · [第 6 条 · 义务](行为规范001.lean#L103) · [第 7 条 · 分句条件义务](条文补录601.lean#L118) · [第 8 条 · 可选承办与办理环节](条文补录6501.lean#L58) · [第 9 条 · 制定文件](条文补录1601.lean#L142) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 11 条 · 任一情形](条文补录001.lean#L519) · [12](盘锦市机动车停放管理条例.lean#L11) · [第 13 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 14 条 · 期限余量](数值规则.lean#L82) · [第 15 条 · 分项义务](条文补录301.lean#L83) · [第 16 条 · 鼓励事项](条文补录1501.lean#L40) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L131) · [18](盘锦市机动车停放管理条例.lean#L33) · [第 19 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 20 条 · 禁止](行为规范001.lean#L107) · [第 21 条 · 法律法规转致](条文补录1001.lean#L104) · [22](盘锦市机动车停放管理条例.lean#L61) · [第 23 条 · 罚款区间](条文补录001.lean#L537) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 25 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 26 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 27 条 · 何时开始施行](条文补录001.lean#L551) |
| [盘锦市殡葬管理条例](原文/盘锦市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L38) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范001.lean#L114) · [第 6 条 · 并列三项任务](条文补录1101.lean#L52) · [第 7 条 · 义务](行为规范001.lean#L118) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 10 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 11 条 · 会同分工核对](条文补录4401.lean#L28) · [第 12 条 · 罚款区间](数值规则.lean#L96) · [第 13 条 · 数量上限](条文补录101.lean#L27) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L78) · [15](盘锦市殡葬管理条例.lean#L11) · [16](盘锦市殡葬管理条例.lean#L28) · [第 17 条 · 制定文件](条文补录1601.lean#L155) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 19 条 · 依法许可事项核对](条文补录5501.lean#L12) · [第 20 条 · 倍数罚款](条文补录101.lean#L39) · [第 21 条 · 罚款区间](条文补录001.lean#L564) · [第 22 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 23 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 25 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 27 条 · 日数余量](条文补录001.lean#L579) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 30 条 · 罚款区间](条文补录001.lean#L595) · [第 31 条 · 条件义务](条文补录401.lean#L80) · [第 32 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 33 条 · 何时开始施行](条文补录001.lean#L618) |
| [盘锦市气象灾害防御条例](原文/盘锦市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd) | 35 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 明确事项核对](条文补录3001.lean#L12) · [第 9 条 · 并列义务](条文补录401.lean#L93) · [第 10 条 · 分项义务](条文补录301.lean#L106) · [第 11 条 · 组织活动](条文补录1701.lean#L64) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 14 条 · 加强工作](条文补录1701.lean#L77) · [第 15 条 · 加强工作](条文补录1701.lean#L90) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 17 条 · 并列三项任务](条文补录1101.lean#L65) · [18](盘锦市气象灾害防御条例.lean#L11) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 21 条 · 及时办理](条文补录1201.lean#L78) · [第 22 条 · 及时办理](条文补录1201.lean#L91) · [第 23 条 · 组织职责核对](条文补录2801.lean#L65) · [24](盘锦市气象灾害防御条例.lean#L32) · [第 25 条 · 层级履行核对](条文补录4701.lean#L88) · [第 26 条 · 义务与禁止](条文补录601.lean#L144) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 28 条 · 鼓励事项](条文补录1501.lean#L54) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 30 条 · 义务](行为规范001.lean#L125) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 32 条 · 罚款上限](条文补录101.lean#L61) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L41) · [35](施行日期.lean#L1) |
| [盘锦市湿地保护条例](原文/盘锦市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41) | 35 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 数量上限](条文补录101.lean#L75) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 7 条 · 分项义务](条文补录301.lean#L130) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 11 条 · 公示公开要求](条文补录2401.lean#L11) · [第 12 条 · 办理管理主体](条文补录2201.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L132) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 15 条 · 层级履行核对](条文补录4701.lean#L103) · [第 16 条 · 制度运行与推行核对](条文补录15001.lean#L11) · [第 17 条 · 并列行为核对](条文补录2301.lean#L12) · [第 18 条 · 明示途径核对](条文补录2701.lean#L25) · [第 19 条 · 层级履行核对](条文补录4701.lean#L118) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 22 条 · 并列原则核对](条文补录1401.lean#L65) · [第 23 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 25 条 · 工作日数余量](条文补录001.lean#L631) · [第 26 条 · 工作日数余量](条文补录001.lean#L645) · [第 27 条 · 主体许可行为](条文补录901.lean#L25) · [第 28 条 · 禁止行为](条文补录001.lean#L660) · [第 29 条 · 法律法规转致](条文补录1001.lean#L130) · [第 30 条 · 罚款区间](数值规则.lean#L110) · [第 31 条 · 罚款区间](条文补录001.lean#L683) · [第 32 条 · 任一情形](条文补录001.lean#L696) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [34](盘锦市湿地保护条例.lean#L11) · [第 35 条 · 何时开始施行](条文补录001.lean#L711) |
| [盘锦市烟花爆竹燃放管理规定](原文/盘锦市烟花爆竹燃放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c4f1f647b19) | 15 | [1](盘锦市烟花爆竹燃放管理规定.lean#L11) · [第 2 条 · 并列义务](条文补录401.lean#L106) · [3](盘锦市烟花爆竹燃放管理规定.lean#L26) · [4](盘锦市烟花爆竹燃放管理规定.lean#L65) · [5](盘锦市烟花爆竹燃放管理规定.lean#L150) · [6](盘锦市烟花爆竹燃放管理规定.lean#L92) · [7](盘锦市烟花爆竹燃放管理规定.lean#L116) · [8](盘锦市烟花爆竹燃放管理规定.lean#L179) · [9](盘锦市烟花爆竹燃放管理规定.lean#L221) · [第 10 条 · 分句条件义务](条文补录601.lean#L157) · [第 11 条 · 罚款区间](数值规则.lean#L123) · [第 12 条 · 罚款区间](条文补录001.lean#L724) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 14 条 · 条件义务](条文补录401.lean#L119) · [第 15 条 · 何时开始施行](条文补录001.lean#L737) |
| [盘锦市物业管理条例](原文/盘锦市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc) | 40 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L155) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L139) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 办理管理主体](条文补录2201.lean#L51) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 10 条 · 分项义务](条文补录301.lean#L172) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 12 条 · 任一情形](条文补录001.lean#L750) · [第 13 条 · 数量下限](条文补录101.lean#L88) · [第 14 条 · 期限余量](数值规则.lean#L136) · [第 15 条 · 日数余量](条文补录001.lean#L766) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 17 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 18 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 20 条 · 日数余量](条文补录001.lean#L781) · [第 21 条 · 并列义务](条文补录401.lean#L132) · [第 22 条 · 阶段义务](条文补录501.lean#L93) · [第 23 条 · 义务](行为规范001.lean#L143) · [第 24 条 · 义务](行为规范001.lean#L147) · [第 25 条 · 义务](行为规范001.lean#L151) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L145) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L170) · [29](盘锦市物业管理条例.lean#L11) · [第 30 条 · 分项禁止](条文补录301.lean#L200) · [第 31 条 · 数量下限](条文补录101.lean#L101) · [第 32 条 · 分项义务](条文补录301.lean#L232) · [第 33 条 · 分项义务](条文补录301.lean#L254) · [第 34 条 · 分项义务](条文补录301.lean#L280) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 36 条 · 法律法规转致](条文补录1001.lean#L156) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 38 条 · 罚款区间](条文补录001.lean#L803) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 40 条 · 何时开始施行](条文补录001.lean#L816) |
| [盘锦市生活垃圾分类管理条例](原文/盘锦市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L304) · [第 3 条 · 释义及其明列示例核对](条文补录14802.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 加强工作](条文补录1701.lean#L116) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 7 条 · 直接负责事项](条文补录801.lean#L116) · [第 8 条 · 阶段义务](条文补录501.lean#L106) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 10 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 11 条 · 清单义务适用](条文补录2001.lean#L27) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 13 条 · 清单义务适用](条文补录2001.lean#L41) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [15](盘锦市生活垃圾分类管理条例.lean#L11) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 17 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 18 条 · 条件义务](条文补录401.lean#L158) · [第 19 条 · 分项义务](条文补录301.lean#L320) · [第 20 条 · 分项义务](条文补录301.lean#L341) · [21](盘锦市生活垃圾分类管理条例.lean#L32) · [第 22 条 · 条件许可行为](条文补录901.lean#L38) · [第 23 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 24 条 · 分句条件义务](条文补录601.lean#L183) · [第 25 条 · 义务](行为规范001.lean#L158) · [第 26 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 27 条 · 义务](行为规范001.lean#L162) · [第 28 条 · 义务](行为规范001.lean#L166) · [第 29 条 · 并列三项任务](条文补录1101.lean#L78) · [第 30 条 · 并列行为核对](条文补录2301.lean#L26) · [第 31 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 33 条 · 罚款区间](条文补录001.lean#L829) · [第 34 条 · 罚款区间](条文补录001.lean#L842) · [第 35 条 · 罚款区间](条文补录001.lean#L856) · [第 36 条 · 罚款区间](数值规则.lean#L149) · [第 37 条 · 罚款区间](条文补录001.lean#L869) · [第 38 条 · 罚款区间](条文补录001.lean#L882) · [第 39 条 · 罚款区间](条文补录001.lean#L895) · [第 40 条 · 法律法规转致](条文补录1001.lean#L182) · [第 41 条 · 释义的正向归入](条文补录21201.lean#L12) · [第 42 条 · 何时开始施行](条文补录001.lean#L908) |
| [盘锦市节约用水条例](原文/盘锦市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 配合职责核对](条文补录2801.lean#L78) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L173) · [第 6 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [8](盘锦市节约用水条例.lean#L11) · [第 9 条 · 报告报送要求](条文补录2401.lean#L24) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 11 条 · 全部条件](条文补录001.lean#L921) · [第 12 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 13 条 · 期限余量](数值规则.lean#L162) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 15 条 · 义务](行为规范001.lean#L177) · [第 16 条 · 依法许可事项核对](条文补录5501.lean#L26) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 19 条 · 义务](行为规范001.lean#L181) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 21 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 23 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 25 条 · 制定文件](条文补录1601.lean#L207) · [第 26 条 · 可选办理方式](条文补录3101.lean#L40) · [第 27 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 28 条 · 将字限定与同案行为核对](条文补录8101.lean#L56) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 30 条 · 组织实施主体](条文补录2201.lean#L64) · [第 31 条 · 罚款区间](条文补录001.lean#L938) · [第 32 条 · 罚款区间](条文补录001.lean#L951) · [第 33 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 34 条 · 同版引款前件](条文补录10201.lean#L12) · [第 35 条 · 罚款区间](条文补录001.lean#L964) · [第 36 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 37 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 38 条 · 何时开始施行](条文补录14201.lean#L70) |
| [盘锦市城镇绿化管理条例](原文/盘锦市城镇绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 分句条件义务](条文补录601.lean#L27) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 8 条 · 工作日数余量](条文补录001.lean#L291) · [第 9 条 · 义务](行为规范001.lean#L35) · [第 10 条 · 阶段义务](条文补录501.lean#L41) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 12 条 · 期限余量](数值规则.lean#L25) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L39) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 19 条 · 倍数罚款](条文补录101.lean#L13) · [第 20 条 · 罚款区间](条文补录001.lean#L305) · [第 21 条 · 罚款区间](条文补录001.lean#L319) · [第 22 条 · 法律法规转致](条文补录1001.lean#L39) · [第 23 条 · 何时开始施行](条文补录14201.lean#L28) |
| [盘锦市人民代表大会及其常务委员会立法条例](原文/盘锦市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818ff4159cb) | 待核 | [原文第 175 行](原文/盘锦市人民代表大会及其常务委员会立法条例.md?plain=1#L175) · [节选 · 行为要求](条文节选.lean#L8) |
