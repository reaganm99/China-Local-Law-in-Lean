# 开封市地方性法规

[返回河南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 614 / 614 个可计条号，其中 599 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [开封古城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac)

索引公布日 2025-12-26，施行日 2025-12-26。

> 第十三条　严格保护开封城墙、北宋东京城城墙遗址、明护城大堤、御街中山路城市中轴线、河湖水系组成的开封古城整体格局。

[第 13 条 · 开封古城整体格局 · 查看 Lean 形式化](开封古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开封古城整体格局。以列明的五类组成部分均受到保护作为整体格局保护的核查条件。 -/
def protectsCityLayout (wall songWallSite mingEmbankment centralAxis waterways : Bool) : Bool :=
  wall && songWallSite && mingEmbankment && centralAxis && waterways

theorem unprotectedEmbankmentFails (wall songWallSite centralAxis waterways : Bool) :
    protectsCityLayout wall songWallSite false centralAxis waterways = false := by
  simp [protectsCityLayout]

example : protectsCityLayout true true true true true = true := by decide
example : protectsCityLayout true false true true true = false := by decide
```

</details>

> 第十八条　严格保护御街中山路城市中轴线的历史文化价值，重点发掘、保护、展示州桥、朱雀门和大南门瓮城等遗址，体现中轴线的历史风貌。

[第 18 条 · 御街中山路城市中轴线和列明的重点遗址 · 查看 Lean 形式化](开封古城保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 御街中山路城市中轴线和列明的重点遗址。核查中轴线历史文化价值保护、三个具名遗址的重点发掘保护展示，以及中轴线历史风貌的体现。 -/
structure PrioritySiteWork where
  excavated : Bool
  conserved : Bool
  displayed : Bool

def prioritySiteRequirements (site : PrioritySiteWork) : Bool :=
  site.excavated && site.conserved && site.displayed

def meetsAxisRequirements (historicalValueProtected historicalCharacterReflected : Bool)
    (zhouBridge zhuqueGate southGateBarbican : PrioritySiteWork) : Bool :=
  historicalValueProtected && historicalCharacterReflected &&
    prioritySiteRequirements zhouBridge && prioritySiteRequirements zhuqueGate &&
    prioritySiteRequirements southGateBarbican

theorem excavationAndProtectionWithoutDisplayFail :
    prioritySiteRequirements ⟨true, true, false⟩ = false := by decide

example : meetsAxisRequirements true true ⟨true, true, true⟩
    ⟨true, true, true⟩ ⟨true, true, true⟩ = true := by decide
example : meetsAxisRequirements true true ⟨true, true, true⟩
    ⟨true, true, true⟩ ⟨true, true, false⟩ = false := by decide
```

</details>

> 第二十一条　保护传统街巷的历史环境要素、传统格局和街巷的走向。保持现存传统街巷的界面、空间尺度、传统风貌和环境特色。

[第 21 条 · 传统街巷与现存传统街巷 · 查看 Lean 形式化](开封古城保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统街巷与现存传统街巷。保护条件覆盖历史环境要素、传统格局和走向。对现存传统街巷另核查界面、空间尺度、传统风貌和环境特色。 -/
def meetsLaneRequirements (existing historicSetting layout direction frontage
    spatialScale traditionalCharacter environmentalFeatures : Bool) : Bool :=
  historicSetting && layout && direction &&
    (!existing || (frontage && spatialScale && traditionalCharacter && environmentalFeatures))

theorem existingLaneWithoutScaleFails
    (historicSetting layout direction frontage traditionalCharacter environmentalFeatures : Bool) :
    meetsLaneRequirements true historicSetting layout direction frontage false
      traditionalCharacter environmentalFeatures = false := by
  simp [meetsLaneRequirements]

example : meetsLaneRequirements true true true true true true true true = true := by decide
example : meetsLaneRequirements true true true true true true false true = false := by decide
```

</details>

### [开封市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456)

2019-10-28公布，自2020-01-01施行。

> 第二十六条　配建中小学校、幼儿园应当与住宅建设项目同时办理规划、土地、建设等审批手续，与住宅建设项目同步设计、同步施工、同步验收、同步交付使用。分期建设的住宅建设项目，配建中小学校、幼儿园应当与首期住宅建设项目同步设计、同步施工、同步验收、同步交付使用。

[第 26 条 · 全条 · 查看 Lean 形式化](开封市中小学校幼儿园规划建设条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 已确定条例适用且项目须配建。布尔值表示对应审批或建设环节是否同步。
structure Alignment where
  design : Bool
  construction : Bool
  acceptance : Bool
  delivery : Bool

def aligned (phase : Alignment) : Prop :=
  phase.design = true ∧ phase.construction = true ∧
    phase.acceptance = true ∧ phase.delivery = true

-- wholeOrFirst 在分期项目中取首期，在其余项目中取住宅建设项目整体。
def meetsSyncRule (approvalsTogether : Bool) (wholeOrFirst : Alignment) : Prop :=
  approvalsTogether = true ∧ aligned wholeOrFirst

theorem laterPhaseCannotReplaceFirst (approvalsTogether : Bool)
    (first later : Alignment) (h : ¬ aligned first) (_ : aligned later) :
    ¬ meetsSyncRule approvalsTogether first :=
  fun compliant => h compliant.2

example : meetsSyncRule true ⟨true, true, true, true⟩ := by
  simp [meetsSyncRule, aligned]

example : ¬ meetsSyncRule false ⟨true, true, true, true⟩ := by
  simp [meetsSyncRule]

example : ¬ meetsSyncRule true ⟨true, true, true, false⟩ := by
  apply laterPhaseCannotReplaceFirst true _ ⟨true, true, true, true⟩ <;>
    simp [aligned]
```

</details>

> 第三十九条　祥符区在全面履行区政府职能前按原职能执行本条例。

[第 39 条 · 祥符区全面履行区政府职能前的过渡规则 · 查看 Lean 形式化](开封市中小学校幼儿园规划建设条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 祥符区全面履行区政府职能前的过渡规则。祥符区在全面履行区政府职能之前，按原职能执行条例。 -/
def originalFunctionsRuleApplies (isXiangfu : Bool) (date fullPerformanceStart : Nat) : Prop :=
  isXiangfu = true ∧ date < fullPerformanceStart

theorem xiangfuUsesOriginalFunctionsBeforeFullPerformance (date fullPerformanceStart : Nat) :
    originalFunctionsRuleApplies true date fullPerformanceStart ↔
      date < fullPerformanceStart := by
  simp [originalFunctionsRuleApplies]

example : originalFunctionsRuleApplies true 9 10 := by
  unfold originalFunctionsRuleApplies
  decide
example : ¬ originalFunctionsRuleApplies true 10 10 := by
  unfold originalFunctionsRuleApplies
  decide
example : ¬ originalFunctionsRuleApplies false 9 10 := by
  unfold originalFunctionsRuleApplies
  decide
```

</details>

### [开封市城区停车管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366)

索引公布日 2024-10-25，施行日 2025-01-01。

> 第八条　公安机关依据国土空间总体规划，会同发展改革、自然资源和规划、住房城乡建设、交通运输、城市管理、人防等部门编制停车专项规划，报市人民政府批准后公布实施。经批准的停车专项规划不得擅自变更；确需变更的，报原批准机关审批。
> 经批准的停车专项规划确定的主要内容应当纳入详细规划。

[第 8 条 · 经批准的停车专项规划变更 · 查看 Lean 形式化](开封市城区停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准的停车专项规划变更。确需变更且须报原批准机关审批 -/
def parkingAmendmentAllowed (necessary approvedByOriginalAuthority : Bool) : Bool :=
  necessary && approvedByOriginalAuthority

theorem parking_amendment_requires_original_approval (necessary : Bool) :
    parkingAmendmentAllowed necessary false = false := by
  cases necessary <;> decide

example : parkingAmendmentAllowed true true = true := by decide
example : parkingAmendmentAllowed false true = false := by decide
```

</details>

> 第十条　住房城乡建设部门会同公安机关、自然资源和规划、财政等部门，根据停车专项规划制定公共停车场年度建设计划，报本级人民政府同意后组织实施。
> 公共停车场年度建设计划应当包括建设主体、建设时序、投资规模、资金来源和停车泊位数量等内容。

[第 10 条 · 公共停车场年度建设计划的必备内容 · 查看 Lean 形式化](开封市城区停车管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共停车场年度建设计划的必备内容。计划列明建设主体、建设时序、投资规模、资金来源和泊位数量 -/
def parkingPlanRequiredContent (builder schedule investment funding spaces : Bool) : Bool :=
  builder && schedule && investment && funding && spaces

theorem parking_plan_needs_funding_source (builder schedule investment spaces : Bool) :
    parkingPlanRequiredContent builder schedule investment false spaces = false := by
  cases builder <;> cases schedule <;> cases investment <;> cases spaces <;> decide

example : parkingPlanRequiredContent true true true true true = true := by decide
example : parkingPlanRequiredContent true true true true false = false := by decide
```

</details>

### [开封市城市供水用水条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e)

索引公布日 2024-04-27，施行日 2024-07-01。

> 第二条　本市行政区域内城市供水用水及相关管理活动，适用本条例。
> 本条例所称城市供水，是指城市公共供水、自建设施供水和二次供水。
> 本条例所称城市供水单位，包括城市公共供水单位、自建设施供水单位和二次供水运行管理单位。
> 本条例未作规定的，适用有关法律、法规的规定。

[第 2 条 · 适用范围 · 查看 Lean 形式化](开封市城市供水用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。核对城市供水用水或相关管理活动位于本市行政区域。 -/
def cityWaterScopeRule (withinCity urbanWaterActivity : Bool) : Bool := withinCity && urbanWaterActivity
theorem cityWaterScope (urbanWaterActivity : Bool) (h : cityWaterScopeRule false urbanWaterActivity = true) : False := by
  simp [cityWaterScopeRule] at h
example : cityWaterScopeRule true true = true := by decide
example : cityWaterScopeRule true false = false := by decide
```

</details>

> 第五条　市人民政府城市管理部门和县、祥符区人民政府确定的城市供水行政主管部门，负责本行政区域内城市供水的监督管理工作。
> 市人民政府城市管理部门对各县、祥符区城市供水工作进行监督指导。
> 发展改革、财政、自然资源和规划、住房城乡建设、水利、生态环境、卫生健康、公安、应急管理、市场监管等部门应当按照各自职责，共同做好城市供水监督管理工作。

[第 5 条 · 市级监督指导 · 查看 Lean 形式化](开封市城市供水用水条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级监督指导。对县、祥符区城市供水工作实行市级监督指导。 -/
def cityOversightRule (countyOrXiangfuWaterWork cityOversightProvided : Bool) : Bool := !countyOrXiangfuWaterWork || cityOversightProvided
theorem cityOversight (cityOversightProvided : Bool) (h : cityOversightRule true cityOversightProvided = true) : cityOversightProvided = true := by
  simpa [cityOversightRule] using h
example : cityOversightRule false false = true := by decide
example : cityOversightRule true false = false := by decide
```

</details>

> 第九条　城市供水单位应当建立供水设施的管理、维护、巡查、事故处理等制度，对供水设施定期检测，发现供水设施因老化、损坏等原因致使漏损或者供水水质、水压不符合标准的，应当及时维修、更新或者改造，确保供水设施安全运行。
> 城市公共供水单位应当实行智慧水务管理，建立供水管线信息系统，将供水管线信息接入城市智慧管理平台，并将新建、改建、扩建、废弃的供水管线信息档案及时报送城市建设档案管理机构。
> 城市供水单位因办理管线选址及规划手续需要地下管线综合管理信息的，城市建设档案管理机构应当及时提供。

[第 9 条 · 管线档案报送 · 查看 Lean 形式化](开封市城市供水用水条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管线档案报送。公共供水单位对所列变动的管线档案应及时报送。 -/
def pipelineArchiveFilingRule (listedPublicPipelineChange timelyFiling : Bool) : Bool := !listedPublicPipelineChange || timelyFiling
theorem pipelineArchiveFiling (timelyFiling : Bool) (h : pipelineArchiveFilingRule true timelyFiling = true) : timelyFiling = true := by
  simpa [pipelineArchiveFilingRule] using h
example : pipelineArchiveFilingRule false false = true := by decide
example : pipelineArchiveFilingRule true false = false := by decide
```

</details>

> 第十二条　新建住宅小区竣工验收合格，且其供水设施符合有关技术标准和专业技术规范的，建设单位应当无偿将物业管理区域内的供水设施移交给城市公共供水单位运行管理，同时移交配套设备、地下管网工程图等资料，城市公共供水单位应当接收。
> 已建住宅小区的供水设施尚未移交城市公共供水单位运行管理的，由城市供水行政主管部门组织城市公共供水单位、有相关资质的专业检测机构等对供水设施进行检测评估。经检测评估符合前款规定移交条件的，移交城市公共供水单位运行管理；不符合移交条件的，在更新改造完成后，按照前款规定移交城市公共供水单位运行管理。
> 住宅小区居民二次供水设施更新改造与移交的具体办法，由市、县、祥符区人民政府制定。

[第 12 条 · 新建小区移交 · 查看 Lean 形式化](开封市城市供水用水条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建小区移交。新建住宅小区在竣工验收合格且设施符合相关标准和规范时进入移交流程。 -/
def newEstateTransferRule (acceptancePassed facilityCompliant : Bool) : Bool := acceptancePassed && facilityCompliant
theorem newEstateTransfer (facilityCompliant : Bool) (h : newEstateTransferRule false facilityCompliant = true) : False := by
  simp [newEstateTransferRule] at h
example : newEstateTransferRule true true = true := by decide
example : newEstateTransferRule true false = false := by decide
```

</details>

> 第十五条　城市公共供水设施的管理维护责任以城市公共供水单位的注册水表为界，注册水表出水端之前的供水设施由城市公共供水单位负责管理和维护；注册水表出水端之后的供水设施由用户或者产权人负责管理和维护。

[第 15 条 · 设施维护责任 · 查看 Lean 形式化](开封市城市供水用水条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施维护责任。注册水表出水端之前归公共供水单位管理维护，之后归用户或产权人。 -/
def meterMaintenanceRule (beforeOutlet assignedToUtility : Bool) : Bool := beforeOutlet == assignedToUtility
theorem meterMaintenance (assignedToUtility : Bool) (h : meterMaintenanceRule false assignedToUtility = true) : assignedToUtility = false := by
  simpa [meterMaintenanceRule] using h
example : meterMaintenanceRule false false = true := by decide
example : meterMaintenanceRule false true = false := by decide
```

</details>

> 第三十条　任何单位或者个人不得实施下列行为：
> （一）在安全保护范围内，修建建（构）筑物、挖坑取土、开沟挖渠，堆放易燃、易爆、有毒、有害等物质；
> （二）擅自改装、拆除或者迁移供水设施，擅自启闭供水阀门；
> （三）产生或者使用有毒有害物质的单位将其生产用水管网系统与城市公共供水管网系统直接连接；
> （四）未经城市公共供水单位同意，擅自将自建设施等供水用水管网系统与城市公共供水管网系统连接；
> （五）在城市公共供水管网系统上直接装泵抽水或者安装影响正常供水的其他设施；
> （六）盗用或者转供城市公共供水；
> （七）其他损害城市公共供水设施、影响城市公共供水管网使用功能或者危害城市公共供水安全的行为。

[第 30 条 · 自建设施管网接入 · 查看 Lean 形式化](开封市城市供水用水条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自建设施管网接入。对接城市公共供水管网须取得公共供水单位同意。 -/
def selfBuiltNetworkConsentRule (selfBuiltConnection utilityConsent : Bool) : Bool := !selfBuiltConnection || utilityConsent
theorem selfBuiltNetworkConsent (utilityConsent : Bool) (h : selfBuiltNetworkConsentRule true utilityConsent = true) : utilityConsent = true := by
  simpa [selfBuiltNetworkConsentRule] using h
example : selfBuiltNetworkConsentRule false false = true := by decide
example : selfBuiltNetworkConsentRule true false = false := by decide
```

</details>

> 第三十三条　二次供水是指通过二次供水设施将城市公共供水经过储存、加压，再次供给使用的供水方式。
> 二次供水设施，是指为二次供水设置的泵房、储水池（箱）、水泵、阀门、电控装置、消毒设备、压力水容器、供水管道等设施。
> 二次供水设施应当与建筑物主体工程同时设计、同时施工、同时验收。二次供水设施经验收合格后方可投入使用。

[第 33 条 · 二次供水设施投入使用 · 查看 Lean 形式化](开封市城市供水用水条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二次供水设施投入使用。设施投入使用以已通过验收为条件。 -/
def secondarySupplyUseRule (inUse acceptancePassed : Bool) : Bool := !inUse || acceptancePassed
theorem secondarySupplyUse (acceptancePassed : Bool) (h : secondarySupplyUseRule true acceptancePassed = true) : acceptancePassed = true := by
  simpa [secondarySupplyUseRule] using h
example : secondarySupplyUseRule false false = true := by decide
example : secondarySupplyUseRule true false = false := by decide
```

</details>

> 第三十四条　二次供水设施的设计和施工应当符合国家有关建设标准和工程技术规范，其设计方案应当满足与城市公共供水管网连接的条件和要求，不得影响城市公共供水管网的正常供水。
> 二次供水设施及泵房应当独立设置，配套建设监控、入侵报警等安全技术防范系统，实行封闭式管理，不得与消防、非生活用水等设施混用；与城市公共供水管网连接时，应当加装符合国家标准的防倒流装置，并按照规定落实其他安全保障措施。

[第 34 条 · 二次供水设计方案 · 查看 Lean 形式化](开封市城市供水用水条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二次供水设计方案。设计方案应满足接入条件，且不得影响公共管网正常供水。 -/
def secondarySupplyDesignRule (connectionConditionsMet normalSupplyPreserved : Bool) : Bool := connectionConditionsMet && normalSupplyPreserved
theorem secondarySupplyDesign (normalSupplyPreserved : Bool) (h : secondarySupplyDesignRule false normalSupplyPreserved = true) : False := by
  simp [secondarySupplyDesignRule] at h
example : secondarySupplyDesignRule true true = true := by decide
example : secondarySupplyDesignRule true false = false := by decide
```

</details>

### [开封市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42)

索引公布日 2019-01-21，施行日 2019-01-21。

> 第二十条　在城市规划区内，凡应当绿化而没有绿化的裸露空地，由所在地县（区）人民政府明确责任，限期绿化。

[第 20 条 · 城市规划区内应绿化而未绿化的裸露空地 · 查看 Lean 形式化](开封市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市规划区内应绿化而未绿化的裸露空地。三个范围条件同时成立时，所在地县或区人民政府须明确责任并限定绿化期限。 -/
def greeningDutyApplies (inPlanningArea bareVacantLand greeningRequiredButAbsent : Bool) : Bool :=
  inPlanningArea && bareVacantLand && greeningRequiredButAbsent

def meetsCountyOrDistrictGreeningDuty
    (inPlanningArea bareVacantLand greeningRequiredButAbsent responsibilityAssigned deadlineSet : Bool) :
    Bool :=
  !greeningDutyApplies inPlanningArea bareVacantLand greeningRequiredButAbsent ||
    (responsibilityAssigned && deadlineSet)

theorem qualifyingParcelRequiresBothMeasures (responsibilityAssigned deadlineSet : Bool) :
    meetsCountyOrDistrictGreeningDuty true true true responsibilityAssigned deadlineSet =
      (responsibilityAssigned && deadlineSet) := by rfl

example : meetsCountyOrDistrictGreeningDuty true true true true true = true := by decide
example : meetsCountyOrDistrictGreeningDuty true true true true false = false := by decide
example : meetsCountyOrDistrictGreeningDuty false true true false false = true := by decide
```

</details>

### [开封市城市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三十一条　卫生健康部门负责对城市饮用水水源保护区影响饮用水水质的卫生防疫和饮用水安全卫生的监督管理。

[第 31 条 · 城市饮用水水源保护区内的卫生监督管理职责 · 查看 Lean 形式化](开封市城市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市饮用水水源保护区内的卫生监督管理职责。卫生健康部门承担影响饮用水水质的卫生防疫和饮用水安全卫生两项监督管理职责。 -/
def meetsHealthDepartmentOversight (inSourceProtectionZone
    qualityRelatedSanitaryOversight drinkingWaterSanitaryOversight : Bool) : Bool :=
  !inSourceProtectionZone || (qualityRelatedSanitaryOversight && drinkingWaterSanitaryOversight)

theorem sourceZoneRequiresQualityRelatedOversight (drinkingWaterSanitaryOversight : Bool) :
    meetsHealthDepartmentOversight true false drinkingWaterSanitaryOversight = false := by rfl

example : meetsHealthDepartmentOversight true true true = true := by decide
example : meetsHealthDepartmentOversight true true false = false := by decide
```

</details>

### [开封市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第四条　扬尘污染防治坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。

[第 4 条 · 防治原则 · 查看 Lean 形式化](开封市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防治原则。核对源头防控与分类管理两项原则。 -/
def dustGovernancePrinciplesRule (sourceControl classifiedManagement : Bool) : Bool := sourceControl && classifiedManagement
theorem dustGovernancePrinciples (classifiedManagement : Bool) (h : dustGovernancePrinciplesRule false classifiedManagement = true) : False := by
  simp [dustGovernancePrinciplesRule] at h
example : dustGovernancePrinciplesRule true true = true := by decide
example : dustGovernancePrinciplesRule true false = false := by decide
```

</details>

> 第十六条　城市建筑物装饰装修施工，除采取本条例第十四条规定的相应措施以外，墙体拆改、开槽切割、喷涂涂料等还应当采取局部覆盖、遮挡、喷淋等防尘措施，禁止高空抛撒装饰装修垃圾。

[第 16 条 · 城市装饰装修 · 查看 Lean 形式化](开封市扬尘污染防治条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市装饰装修。城市建筑装修施工应遵守高空抛撒装修垃圾禁令。 -/
def decorationWasteControlRule (urbanDecorationWork noWasteThrownFromHeight : Bool) : Bool := !urbanDecorationWork || noWasteThrownFromHeight
theorem decorationWasteControl (noWasteThrownFromHeight : Bool) (h : decorationWasteControlRule true noWasteThrownFromHeight = true) : noWasteThrownFromHeight = true := by
  simpa [decorationWasteControlRule] using h
example : decorationWasteControlRule false false = true := by decide
example : decorationWasteControlRule true false = false := by decide
```

</details>

> 第十七条　房屋或者其他建（构）筑物拆除施工，除采取本条例第十四条规定的相应措施以外，还应当符合下列扬尘污染防治要求：
> （一）全程采取持续加压洒水或者喷淋方式进行湿法作业；
> （二）在人口密集区和临街区域的拆除作业应当设置防护排架并外挂密目防尘安全网；
> （三）采取爆破方式进行拆除的，爆破前应当采取内外洒水、喷淋等方式淋湿建（构）筑物，爆破后立即采取相应防尘措施。

[第 17 条 · 拆除施工 · 查看 Lean 形式化](开封市扬尘污染防治条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆除施工。拆除施工应全程进行规定的湿法作业。 -/
def demolitionWetWorkRule (demolition continuousWetWork : Bool) : Bool := !demolition || continuousWetWork
theorem demolitionWetWork (continuousWetWork : Bool) (h : demolitionWetWorkRule true continuousWetWork = true) : continuousWetWork = true := by
  simpa [demolitionWetWorkRule] using h
example : demolitionWetWorkRule false false = true := by decide
example : demolitionWetWorkRule true false = false := by decide
```

</details>

> 第十九条　绿化施工和养护作业，除采取本条例第十四条规定的相应措施以外，还应当符合下列扬尘污染防治要求：
> （一）种植土、弃土不得在道路路面直接堆放。产生的弃土和垃圾及时清运，不能及时清运的，采取覆盖、洒水等防尘措施；
> （二）栽植行道树，所挖树穴在四十八小时内不能栽植的，树穴和种植土采取覆盖、洒水等防尘措施；
> （三）道路中心隔离带、分车带及路边绿化时，回填土边缘低于路缘石；
> （四）绿化带、行道树下的裸露土地进行绿化或者铺装透水材料。

[第 19 条 · 行道树栽植 · 查看 Lean 形式化](开封市扬尘污染防治条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行道树栽植。行道树树穴在四十八小时内不能栽植的，树穴和种植土须采取防尘措施。 -/
def treePitDustControlRule (hoursUntilPlanting : Nat) (dustControl : Bool) : Bool := decide (hoursUntilPlanting ≤ 48) || dustControl
theorem treePitDustControl (hours : Nat) (dustControl : Bool) (h : hours > 48 ∧ treePitDustControlRule hours dustControl = true) : dustControl = true := by
  have hLate : ¬ hours ≤ 48 := Nat.not_le.mpr h.1
  simpa [treePitDustControlRule, hLate] using h.2
example : treePitDustControlRule 48 false = true := by decide
example : treePitDustControlRule 49 false = false := by decide
```

</details>

> 第二十九条　城市规划区内的裸露地面应当进行绿化，不具备绿化条件的，应当硬化、透水铺装或者遮盖、固化，并采取洒水降尘等防尘措施。其责任主体按照下列规定确定：
> （一）机关、社会团体、企事业单位、学校院内的裸露地面，由使用或者管理单位负责；
> （二）居住区内的裸露地面，实行物业管理的由物业服务企业负责；没有物业服务企业的，由其管理单位负责；没有管理单位的，由所在地乡镇人民政府、街道办事处负责；
> （三）市政道路、河道沿线、广场、公共绿地的裸露地面，由其管理部门负责；
> （四）储备的土地，由土地储备管理机构负责；
> （五）闲置的土地，由土地使用权人负责。

[第 29 条 · 住宅小区裸露地面 · 查看 Lean 形式化](开封市扬尘污染防治条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区裸露地面。有物业服务企业时由该企业负责，缺少物业服务企业时查看管理单位，二者皆无时由所在地乡镇政府或街道办事处负责。 -/
def residentialGroundResponsibilityRule (hasPropertyService hasManager : Bool) (localGovernmentResponsible : Bool) : Bool := localGovernmentResponsible == !(hasPropertyService || hasManager)
theorem residentialGroundResponsibility (localGovernmentResponsible : Bool) (h : residentialGroundResponsibilityRule false false localGovernmentResponsible = true) : localGovernmentResponsible = true := by
  simpa [residentialGroundResponsibilityRule] using h
example : residentialGroundResponsibilityRule false false true = true := by decide
example : residentialGroundResponsibilityRule true false true = false := by decide
```

</details>

> 第三十五条　对突出的扬尘污染问题，市、县（区）人民政府应当挂牌督办，责成所在地政府限期查处、整改，挂牌督办情况应当向社会公开。对查处整改不力的，依法追究相关责任。

[第 35 条 · 挂牌督办公开 · 查看 Lean 形式化](开封市扬尘污染防治条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 挂牌督办公开。挂牌督办情况应向社会公开。 -/
def publishDustSupervisionRule (listedForSupervision publicDisclosure : Bool) : Bool := !listedForSupervision || publicDisclosure
theorem publishDustSupervision (publicDisclosure : Bool) (h : publishDustSupervisionRule true publicDisclosure = true) : publicDisclosure = true := by
  simpa [publishDustSupervisionRule] using h
example : publishDustSupervisionRule false false = true := by decide
example : publishDustSupervisionRule true false = false := by decide
```

</details>

> 第四十三条　违反本条例第二十九条规定应当处理的，由相关监督管理部门按照各自职责权限，依法处理。

[第 43 条 · 处理权限 · 查看 Lean 形式化](开封市扬尘污染防治条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处理权限。第二十九条所涉应处理的违法事项由相关监管部门依职责权限依法处理。 -/
def exposedGroundEnforcementRule (actionableArticle29Violation handledWithinAuthority : Bool) : Bool := !actionableArticle29Violation || handledWithinAuthority
theorem exposedGroundEnforcement (handledWithinAuthority : Bool) (h : exposedGroundEnforcementRule true handledWithinAuthority = true) : handledWithinAuthority = true := by
  simpa [exposedGroundEnforcementRule] using h
example : exposedGroundEnforcementRule false false = true := by decide
example : exposedGroundEnforcementRule true false = false := by decide
```

</details>

### [开封市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824)

索引公布日 2025-08-19，施行日 2025-10-01。

> 第二十六条　市、县、区精神文明建设主管部门应当组织开展学雷锋志愿服务和“汴地有爱”系列文明实践活动，利用传统节日、重大纪念日和开封菊花文化节、开封清明文化节等，组织开展特色文艺文化活动，丰富文明行为促进的内涵。

[第 26 条 · 市县区精神文明建设主管部门的活动组织 · 查看 Lean 形式化](开封市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县区精神文明建设主管部门的活动组织。应组织学雷锋志愿服务及汴地有爱系列文明实践活动 -/
def civicProgramsOrganized (leiFengVolunteering localPracticeSeries : Bool) : Bool :=
  leiFengVolunteering && localPracticeSeries

theorem civic_program_needs_practice_activities (volunteering : Bool) :
    civicProgramsOrganized volunteering false = false := by
  cases volunteering <;> decide

example : civicProgramsOrganized true true = true := by decide
example : civicProgramsOrganized true false = false := by decide
```

</details>

> 第二十七条　公安、交通运输、城市管理、生态环境、市场监管、卫生健康、民政、文化广电和旅游、住房城乡建设等部门，应当依据各自职责建立健全日常检查制度，及时发现、制止、查处相关领域的不文明行为。
> 行政执法部门应当健全文明执法行为规范。执法人员在执法时，应当主动出示行政执法证件，使用规范用语，公正文明执法。

[第 27 条 · 执法人员在执法时的行为要求 · 查看 Lean 形式化](开封市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法人员在执法时的行为要求。主动出示行政执法证件、使用规范用语并公正文明执法 -/
def enforcementConductMeetsRequirements
    (credentialsShown standardLanguage fairAndCivil : Bool) : Bool :=
  credentialsShown && standardLanguage && fairAndCivil

theorem enforcement_requires_showing_credentials (language conduct : Bool) :
    enforcementConductMeetsRequirements false language conduct = false := by
  cases language <;> cases conduct <;> decide

example : enforcementConductMeetsRequirements true true true = true := by decide
example : enforcementConductMeetsRequirements false true true = false := by decide
```

</details>

### [开封市文物保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976)

索引公布日 2018-10-30，施行日 2019-01-01。

> 第十四条　市、县（区）人民政府及其行政主管部门履行下列职责时，涉及不可移动文物的，应当征询同级文物行政主管部门的意见:
> （一）组织编制城乡规划、土地利用规划;
> （二）确定旧城区、棚户区改建范围;
> （三）征收国有土地上的房屋;
> （四）进行土地储备、出让；
> （五）法律法规规定的其他情况。

[第 14 条 · 涉及不可移动文物的指定行政职责 · 查看 Lean 形式化](开封市文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉及不可移动文物的指定行政职责。编制规划、确定改建范围、征收房屋、储备出让土地或其他法定情况，涉及不可移动文物时须征询同级文物部门 -/
def relicConsultationRequired
    (involvesImmovableRelic planning redevelopment expropriation landTransaction
      otherStatutoryCase : Bool) : Bool :=
  involvesImmovableRelic &&
    (planning || redevelopment || expropriation || landTransaction || otherStatutoryCase)

theorem redevelopment_scope_requires_relic_consultation :
    relicConsultationRequired true false true false false false = true := by decide

example : relicConsultationRequired true false false false true false = true := by decide
example : relicConsultationRequired false true true true true true = false := by decide
```

</details>

> 第二十三条　禁止国有博物馆、图书馆、纪念馆、陈列馆、文化馆、文物保护管理所等文物收藏单位将馆藏文物赠与、出租或者出售给其他单位和个人。

[第 23 条 · 国有文物收藏单位处分馆藏文物 · 查看 Lean 形式化](开封市文物保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有文物收藏单位处分馆藏文物。禁止向其他单位和个人赠与、出租或者出售馆藏文物 -/
def collectionDispositionProhibited
    (stateOwnedCollectingInstitution collectionItem outsideRecipient gift lease sale : Bool) :
    Bool :=
  stateOwnedCollectingInstitution && collectionItem && outsideRecipient && (gift || lease || sale)

theorem state_collection_lease_is_prohibited :
    collectionDispositionProhibited true true true false true false = true := by decide

example : collectionDispositionProhibited true true true true false false = true := by decide
example : collectionDispositionProhibited true false true false true false = false := by decide
```

</details>

### [开封市河湖保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二条　本条例适用于本市行政区域内的河流、湖泊、水库、人工水道等工程设施及其水体（以下统称河湖）的保护与管理。
> 本市行政区域内城市饮用水水源地的黑池、柳池等河湖的保护与管理按照有关法律法规执行，不适用本条例。
> 本条例未作规定的，适用有关法律、法规的规定。

[第 2 条 · 适用范围 · 查看 Lean 形式化](开封市河湖保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。核对本市河湖保护管理且不属于所列饮用水水源地排除情形。 -/
def riverLakeScopeRule (localRiverLakeManagement outsideSourceException : Bool) : Bool := localRiverLakeManagement && outsideSourceException
theorem riverLakeScope (outsideSourceException : Bool) (h : riverLakeScopeRule false outsideSourceException = true) : False := by
  simp [riverLakeScopeRule] at h
example : riverLakeScopeRule true true = true := by decide
example : riverLakeScopeRule true false = false := by decide
```

</details>

> 第十二条　河湖保护与管理规划应当包括河湖现状分析，防洪、排涝、水资源配置要求，水功能区划以及水质保护目标，岸线空间管控与利用，允许或者限制、禁止开发利用的活动，河湖治理具体措施等内容。

[第 12 条 · 规划内容 · 查看 Lean 形式化](开封市河湖保护管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划内容。核对规划对水功能区划和水质保护目标的规定。 -/
def waterPlanningContentsRule (functionalZoning qualityTargets : Bool) : Bool := functionalZoning && qualityTargets
theorem waterPlanningContents (qualityTargets : Bool) (h : waterPlanningContentsRule false qualityTargets = true) : False := by
  simp [waterPlanningContentsRule] at h
example : waterPlanningContentsRule true true = true := by decide
example : waterPlanningContentsRule true false = false := by decide
```

</details>

> 第二十三条　在河湖管理范围内进行下列活动的，必须报经有管辖权的水行政主管部门批准；涉及其他部门的，按照有关规定执行：
> （一）采砂、取土、淘金、弃置砂石或者淤泥；
> （二）爆破、钻探、挖筑鱼塘；
> （三）在河湖滩地存放物料、修建厂房或者其他建筑设施；
> （四）在河湖滩地开采地下资源及进行考古发掘。

[第 23 条 · 河湖滩地考古发掘 · 查看 Lean 形式化](开封市河湖保护管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖滩地考古发掘。在河湖管理范围内的滩地开展考古发掘，应报有管辖权的水行政主管部门批准。 -/
def archaeologyApprovalRule (archaeologyOnManagedFloodplain competentWaterApproval : Bool) : Bool := !archaeologyOnManagedFloodplain || competentWaterApproval
theorem archaeologyApproval (competentWaterApproval : Bool) (h : archaeologyApprovalRule true competentWaterApproval = true) : competentWaterApproval = true := by
  simpa [archaeologyApprovalRule] using h
example : archaeologyApprovalRule false false = true := by decide
example : archaeologyApprovalRule true false = false := by decide
```

</details>

> 第二十七条　在堤防安全保护区内，禁止取土、挖坑、打井、建窑、葬坟、钻探、爆破、挖筑鱼塘、开渠等危害堤防安全的活动。

[第 27 条 · 堤防安全保护区 · 查看 Lean 形式化](开封市河湖保护管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 堤防安全保护区。保护区内禁止葬坟。 -/
def burialRestrictionRule (inProtectionZone burial : Bool) : Bool := !(inProtectionZone && burial)
theorem burialRestriction (burial : Bool) (h : burialRestrictionRule true burial = true) : burial = false := by
  simpa [burialRestrictionRule] using h
example : burialRestrictionRule false true = true := by decide
example : burialRestrictionRule true true = false := by decide
```

</details>

> 第三十六条　市、县（区）水行政主管部门应当依法划定并公布禁止游泳、垂钓的河湖水域和时段，并设置警示标志。在禁止的水域和时段内不得游泳、垂钓。
> 在允许游泳、垂钓水域和时段，游泳、垂钓人员和组织者应当采取必要的安全防护措施。

[第 36 条 · 市县水行政主管部门公布程序 · 查看 Lean 形式化](开封市河湖保护管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县水行政主管部门公布程序。禁止游泳、垂钓的河湖水域和时段应依法划定并公布。 -/
def announceRestrictedWatersRule (areasAndPeriodsDesignated areasAndPeriodsPublished : Bool) : Bool := areasAndPeriodsDesignated && areasAndPeriodsPublished
theorem announceRestrictedWaters (areasAndPeriodsPublished : Bool) (h : announceRestrictedWatersRule false areasAndPeriodsPublished = true) : False := by
  simp [announceRestrictedWatersRule] at h
example : announceRestrictedWatersRule true true = true := by decide
example : announceRestrictedWatersRule true false = false := by decide
```

</details>

> 第三十七条　在河湖管理范围内，禁止炸鱼、毒鱼、电鱼、违规网鱼以及未经许可开展水上经营等污染河湖、破坏水生态的活动。

[第 37 条 · 水上经营许可 · 查看 Lean 形式化](开封市河湖保护管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水上经营许可。在河湖管理范围内开展水上经营应取得许可。 -/
def waterBusinessPermissionRule (businessInManagedArea licensed : Bool) : Bool := !businessInManagedArea || licensed
theorem waterBusinessPermission (licensed : Bool) (h : waterBusinessPermissionRule true licensed = true) : licensed = true := by
  simpa [waterBusinessPermissionRule] using h
example : waterBusinessPermissionRule false false = true := by decide
example : waterBusinessPermissionRule true false = false := by decide
```

</details>

> 第四十七条　水行政主管部门的执法人员在依法行使监督检查职责时，发现被检查单位或者个人有违反本条例第十七条第二款、第二十三条、第二十四条、第二十五条、第二十六条、第二十七条、第三十六条、第三十七条规定的违法情形且拒不停止违法行为的，可以依法查封、扣押实施违法行为的工具及机械设备等。

[第 47 条 · 执法权限触发 · 查看 Lean 形式化](开封市河湖保护管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法权限触发。对所列违法情形依法行使查封扣押权限，以发现违法且拒不停止为条件。 -/
def seizureTriggerRule (listedViolationFound refusedToStop : Bool) : Bool := listedViolationFound && refusedToStop
theorem seizureTrigger (refusedToStop : Bool) (h : seizureTriggerRule false refusedToStop = true) : False := by
  simp [seizureTriggerRule] at h
example : seizureTriggerRule true true = true := by decide
example : seizureTriggerRule true false = false := by decide
```

</details>

### [开封市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780)

索引公布日 2023-07-01，施行日 2023-08-01。

> 第六条　市人民政府设立的海绵城市建设管理专家委员会，负责对海绵城市建设管理中的重大事项实施论证，提供技术支撑和咨询意见。
> 海绵城市建设管理专家委员会由国土空间规划、工程设计、工程建设、生态环境、交通运输、水文水利、文物保护、人防、地质、气象和应急等领域专家组成。

[第 6 条 · 第一款，市人民政府设立的专家委员会及其对重大事项的职责 · 查看 Lean 形式化](开封市海绵城市建设管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，市人民政府设立的专家委员会及其对重大事项的职责。市人民政府设立的专家委员会对海绵城市建设管理中的重大事项实施论证，并提供技术支撑和咨询意见。 -/
structure CommitteeMatter where
  municipalExpertCommittee : Bool
  spongeCityConstructionManagement : Bool
  majorMatter : Bool

inductive CommitteeService where
  | review | technicalSupport | advice
  deriving DecidableEq

def requiredCommitteeServices (matter : CommitteeMatter) : List CommitteeService :=
  if matter.municipalExpertCommittee && matter.spongeCityConstructionManagement &&
      matter.majorMatter then
    [.review, .technicalSupport, .advice]
  else []

theorem majorSpongeCityMatterRequiresCommitteeServices (matter : CommitteeMatter)
    (committee : matter.municipalExpertCommittee = true)
    (subject : matter.spongeCityConstructionManagement = true)
    (major : matter.majorMatter = true) :
    requiredCommitteeServices matter = [.review, .technicalSupport, .advice] := by
  simp [requiredCommitteeServices, committee, subject, major]

example : requiredCommitteeServices ⟨true, true, true⟩ =
    [.review, .technicalSupport, .advice] := by decide
example : requiredCommitteeServices ⟨true, true, false⟩ = [] := by decide
example : requiredCommitteeServices ⟨false, true, true⟩ = [] := by decide
```

</details>

> 第八条　市、县人民政府城市管理部门应当会同自然资源和规划、住房城乡建设、水利、交通运输、林业、气象等部门和机构编制海绵城市专项规划，报本级人民政府批准后实施。
> 编制海绵城市专项规划应当遵循各级国土空间总体规划，并符合文物保护、开封古城保护的要求。

[第 8 条 · 市县海绵城市专项规划 · 查看 Lean 形式化](开封市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县海绵城市专项规划。专项规划应获本级政府批准方可实施，且编制应遵循国土空间总体规划并符合两项保护要求 -/
def spongePlanMeetsRequirements
    (governmentApproval followsSpatialPlans protectsRelics protectsAncientCity : Bool) :
    Bool :=
  governmentApproval && followsSpatialPlans && protectsRelics && protectsAncientCity

theorem sponge_plan_requires_ancient_city_protection (approved spatial relics : Bool) :
    spongePlanMeetsRequirements approved spatial relics false = false := by
  cases approved <;> cases spatial <;> cases relics <;> decide

example : spongePlanMeetsRequirements true true true true = true := by decide
example : spongePlanMeetsRequirements true true true false = false := by decide
```

</details>

> 第九条　市、县人民政府自然资源和规划部门编制详细规划，应当与海绵城市专项规划相衔接。雨水年径流总量控制率应当作为详细规划的控制指标。
> 市、县人民政府相关部门编制道路、绿地、广场、河湖水系、排水防涝等相关专项规划，应当将海绵城市建设有关要求和内容纳入其中并做好衔接。

[第 9 条 · 市县自然资源和规划部门编制详细规划 · 查看 Lean 形式化](开封市海绵城市建设管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县自然资源和规划部门编制详细规划。详细规划与专项规划衔接并以雨水年径流总量控制率为控制指标 -/
def detailedPlanMeetsSpongeRequirements (alignedWithSpecialPlan runoffControlIndicator : Bool) :
    Bool :=
  alignedWithSpecialPlan && runoffControlIndicator

theorem detailed_plan_needs_runoff_indicator (aligned : Bool) :
    detailedPlanMeetsSpongeRequirements aligned false = false := by
  cases aligned <;> decide

example : detailedPlanMeetsSpongeRequirements true true = true := by decide
example : detailedPlanMeetsSpongeRequirements true false = false := by decide
```

</details>

### [开封市贾鲁河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第一条　为了加强贾鲁河流域生态环境保护，防治水灾害，推进水资源节约集约利用，推动经济社会高质量发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](开封市贾鲁河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。核对流域生态环境保护与水灾害防治两项立法目的。 -/
def jalouPurposesRule (ecologicalProtection disasterPrevention : Bool) : Bool := ecologicalProtection && disasterPrevention
theorem jalouPurposes (disasterPrevention : Bool) (h : jalouPurposesRule false disasterPrevention = true) : False := by
  simp [jalouPurposesRule] at h
example : jalouPurposesRule true true = true := by decide
example : jalouPurposesRule true false = false := by decide
```

</details>

> 第六条　贾鲁河保护实行河长制。贾鲁河流域各级河长分级分段负责贾鲁河流域的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复和执法监督等工作。

[第 6 条 · 河长制 · 查看 Lean 形式化](开封市贾鲁河保护条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河长制。河长职责按层级和河段划分。 -/
def riverChiefAssignmentRule (byLevel bySegment : Bool) : Bool := byLevel && bySegment
theorem riverChiefAssignment (bySegment : Bool) (h : riverChiefAssignmentRule false bySegment = true) : False := by
  simp [riverChiefAssignmentRule] at h
example : riverChiefAssignmentRule true true = true := by decide
example : riverChiefAssignmentRule true false = false := by decide
```

</details>

> 第十四条　市人民政府应当与郑州市、许昌市、周口市人民政府建立健全贾鲁河生态环境保护联合预防预警机制和应急处置联动机制，发现重大隐患和问题的，应当采取措施及时协调处置；发生突发生态环境事件时，协同采取措施控制污染，共同推动生态环境治理和修复工作。

[第 14 条 · 跨市联动 · 查看 Lean 形式化](开封市贾鲁河保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨市联动。重大隐患和问题触发及时协调处置要求。 -/
def coordinateMajorIssuesRule (majorIssue timelyCoordination : Bool) : Bool := !majorIssue || timelyCoordination
theorem coordinateMajorIssues (timelyCoordination : Bool) (h : coordinateMajorIssuesRule true timelyCoordination = true) : timelyCoordination = true := by
  simpa [coordinateMajorIssuesRule] using h
example : coordinateMajorIssuesRule false false = true := by decide
example : coordinateMajorIssuesRule true false = false := by decide
```

</details>

> 第三十二条　市、尉氏县、祥符区人民政府应当根据城镇发展实际，统筹规划建设城镇污水收集和处理设施。处理设施的建设、规模、工艺、排放标准应当与贾鲁河水质控制目标要求相适应。
> 尉氏县、祥符区人民政府应当结合经济社会发展实际，因地制宜，采取措施对农村生活污水进行收集处理，鼓励对尾水进行资源化利用。农村生活污水收集处理应当与贾鲁河相应河段的水质控制目标相适应，与农村改厕用水相衔接。
> 新建工业园区应当统筹规划建设污水收集管网和集中处理设施。已设立的工业园区未实现污水集中处理的，应当制定改造方案，配套建设污水集中处理设施。
> 鼓励有条件的城镇、农村和工业园区在建设污水处理设施时，配套建设尾水湿地，通过水生植物和微生物作用等净化水质、修复水生态环境。

[第 32 条 · 已设立工业园区 · 查看 Lean 形式化](开封市贾鲁河保护条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已设立工业园区。尚未集中处理污水的已设工业园区应制定改造方案。 -/
def parkRetrofitPlanRule (existingParkWithoutTreatment retrofitPlan : Bool) : Bool := !existingParkWithoutTreatment || retrofitPlan
theorem parkRetrofitPlan (retrofitPlan : Bool) (h : parkRetrofitPlanRule true retrofitPlan = true) : retrofitPlan = true := by
  simpa [parkRetrofitPlanRule] using h
example : parkRetrofitPlanRule false false = true := by decide
example : parkRetrofitPlanRule true false = false := by decide
```

</details>

### [开封市居家社区养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c)

索引公布日 2025-12-27。

> 第三十五条　本条例自2026年3月1日起施行。

[第 35 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [开封古城保护条例](原文/开封古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 10 条 · 直接负责事项](条文补录801.lean#L26) · [第 11 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 12 条 · 职责分工事项](条文补录801.lean#L41) · [13](开封古城保护条例.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 15 条 · 分项义务](条文补录301.lean#L14) · [第 16 条 · 数量上限](条文补录101.lean#L13) · [第 17 条 · 普遍禁止](条文补录701.lean#L14) · [18](开封古城保护条例.lean#L26) · [第 19 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 20 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [21](开封古城保护条例.lean#L53) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L20) · [第 25 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 27 条 · 协调关系核对](条文补录2701.lean#L12) · [第 28 条 · 必经手续要求](条文补录3501.lean#L27) · [第 29 条 · 日数余量](条文补录001.lean#L14) · [第 30 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 31 条 · 义务](行为规范001.lean#L24) · [第 32 条 · 明示途径核对](条文补录2701.lean#L25) · [第 33 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L28) · [第 35 条 · 分句条件义务](条文补录601.lean#L27) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 37 条 · 禁止行为](条文补录001.lean#L28) · [第 38 条 · 统筹职责核对](条文补录2801.lean#L13) · [第 39 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 40 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 41 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 42 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 43 条 · 罚款区间](条文补录001.lean#L53) · [第 44 条 · 罚款区间](条文补录001.lean#L66) · [第 45 条 · 罚款区间](数值规则.lean#L11) · [第 46 条 · 罚款区间](条文补录001.lean#L79) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 48 条 · 何时开始施行](条文补录14201.lean#L14) |
| [开封市中小学校幼儿园规划建设条例](原文/开封市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 层级履行核对](条文补录4701.lean#L13) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 数量下限](条文补录101.lean#L29) · [第 8 条 · 并列公开核对](条文补录2301.lean#L12) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 11 条 · 并列行为核对](条文补录2301.lean#L26) · [第 12 条 · 征求职责核对](条文补录2801.lean#L26) · [第 13 条 · 标准规范核对](条文补录1401.lean#L39) · [第 14 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 16 条 · 直接负责事项](条文补录801.lean#L71) · [第 17 条 · 条件义务](条文补录401.lean#L41) · [第 18 条 · 标准规范核对](条文补录1401.lean#L52) · [第 19 条 · 普遍禁止](条文补录701.lean#L27) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L31) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 23 条 · 依规办理核对](条文补录3801.lean#L12) · [第 24 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L35) · [26](开封市中小学校幼儿园规划建设条例.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L54) · [第 28 条 · 及时办理](条文补录1201.lean#L13) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 30 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 31 条 · 层级履行核对](条文补录4701.lean#L28) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 33 条 · 组织及个人监督权核对](条文补录4001.lean#L26) · [第 34 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 36 条 · 任一情形](条文补录001.lean#L92) · [第 37 条 · 罚款区间](条文补录001.lean#L107) · [第 38 条 · 罚款区间](条文补录001.lean#L120) · [39](开封市中小学校幼儿园规划建设条例.lean#L56) · [第 40 条 · 何时开始施行](条文补录001.lean#L133) |
| [开封市城区停车管理条例](原文/开封市城区停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L57) · [第 6 条 · 分项义务](条文补录301.lean#L32) · [第 7 条 · 日数余量](条文补录001.lean#L146) · [8](开封市城区停车管理条例.lean#L11) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [10](开封市城区停车管理条例.lean#L27) · [第 11 条 · 条件许可行为](条文补录901.lean#L25) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 13 条 · 并列两项任务](条文补录1101.lean#L13) · [第 14 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [第 15 条 · 提前量](条文补录101.lean#L40) · [第 16 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 18 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 19 条 · 分句条件义务](条文补录601.lean#L79) · [第 20 条 · 条件许可行为](条文补录901.lean#L38) · [第 21 条 · 可选行为记录](条文补录9901.lean#L12) · [第 22 条 · 标准规范核对](条文补录1401.lean#L65) · [第 23 条 · 分句条件义务](条文补录601.lean#L92) · [第 24 条 · 统筹职责核对](条文补录2801.lean#L65) · [第 25 条 · 指定主体共同办理的核对](条文补录14401.lean#L10) · [第 26 条 · 职责分工事项](条文补录801.lean#L101) · [第 27 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 28 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 29 条 · 完整前件与指定办理分支](条文补录14802.lean#L11) · [第 30 条 · 鼓励事项](条文补录1501.lean#L26) · [第 31 条 · 期限余量](数值规则.lean#L39) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 33 条 · 分项义务](条文补录301.lean#L54) · [第 34 条 · 数量上限](条文补录101.lean#L54) · [第 35 条 · 分项禁止](条文补录301.lean#L79) · [第 36 条 · 条件下的两项禁止](条文补录601.lean#L105) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 38 条 · 义务](行为规范001.lean#L61) · [第 39 条 · 法律法规转致](条文补录1001.lean#L39) · [第 40 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 41 条 · 罚款区间](条文补录001.lean#L160) · [第 42 条 · 罚款区间](条文补录001.lean#L173) · [第 43 条 · 罚款区间](条文补录001.lean#L187) · [第 44 条 · 罚款区间](条文补录001.lean#L200) · [第 45 条 · 罚款区间](条文补录001.lean#L213) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 47 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 48 条 · 何时开始施行](条文补录001.lean#L226) |
| [开封市城市供水用水条例](原文/开封市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](开封市城市供水用水条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [5](开封市城市供水用水条例.lean#L25) · [第 6 条 · 并列两项任务](条文补录1101.lean#L26) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 8 条 · 义务](行为规范001.lean#L68) · [9](开封市城市供水用水条例.lean#L38) · [第 10 条 · 办理管理主体](条文补录2201.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L72) · [12](开封市城市供水用水条例.lean#L51) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [15](开封市城市供水用水条例.lean#L64) · [第 16 条 · 义务](行为规范001.lean#L76) · [第 17 条 · 阶段义务](条文补录501.lean#L28) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 19 条 · 制定文件](条文补录1601.lean#L25) · [第 20 条 · 分句条件义务](条文补录601.lean#L118) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 22 条 · 规定要求核对](条文补录1401.lean#L91) · [第 23 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 25 条 · 义务](行为规范001.lean#L80) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 28 条 · 期限余量](数值规则.lean#L57) · [第 29 条 · 分句条件义务](条文补录601.lean#L131) · [30](开封市城市供水用水条例.lean#L75) · [第 31 条 · 提前量](条文补录101.lean#L73) · [第 32 条 · 并列时效核对](条文补录2301.lean#L54) · [33](开封市城市供水用水条例.lean#L93) · [34](开封市城市供水用水条例.lean#L106) · [第 35 条 · 办理管理主体](条文补录2201.lean#L25) · [第 36 条 · 义务](行为规范001.lean#L84) · [第 37 条 · 义务](行为规范001.lean#L88) · [第 38 条 · 法律法规转致](条文补录1001.lean#L65) · [第 39 条 · 罚款区间](条文补录001.lean#L239) · [第 40 条 · 倍数罚款](条文补录101.lean#L86) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 42 条 · 何时开始施行](条文补录001.lean#L252) |
| [开封市城市绿化条例](原文/开封市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 直接负责事项](条文补录801.lean#L131) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 并列原则核对](条文补录1401.lean#L143) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 7 条 · 引导职责核对](条文补录2801.lean#L91) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 11 条 · 会同办理](条文补录1201.lean#L65) · [第 12 条 · 数量下限](条文补录101.lean#L100) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 14 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 16 条 · 鼓励事项](条文补录1501.lean#L40) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 18 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 19 条 · 阶段义务](条文补录501.lean#L54) · [20](开封市城市绿化条例.lean#L11) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 22 条 · 日数余量](条文补录001.lean#L317) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 24 条 · 义务](行为规范001.lean#L114) · [第 25 条 · 义务](行为规范001.lean#L118) · [第 26 条 · 义务](行为规范001.lean#L122) · [第 27 条 · 条件义务](条文补录401.lean#L119) · [第 28 条 · 普遍禁止](条文补录701.lean#L40) · [第 29 条 · 禁止](行为规范001.lean#L126) · [第 30 条 · 并列行为核对](条文补录2301.lean#L68) · [第 31 条 · 日数余量](条文补录001.lean#L332) · [第 32 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 33 条 · 条件义务](条文补录401.lean#L132) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 35 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 37 条 · 罚款区间](条文补录001.lean#L347) · [第 38 条 · 倍数罚款](条文补录101.lean#L119) · [第 39 条 · 倍数罚款](条文补录101.lean#L133) · [第 40 条 · 罚款区间](条文补录001.lean#L360) · [第 41 条 · 罚款区间](条文补录001.lean#L373) · [第 42 条 · 罚款区间](条文补录001.lean#L386) · [第 43 条 · 罚款区间](条文补录001.lean#L399) · [第 44 条 · 罚款区间](数值规则.lean#L85) · [第 45 条 · 罚款区间](条文补录001.lean#L412) · [第 46 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 47 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 48 条 · 何时开始施行](条文补录14201.lean#L56) |
| [开封市城市饮用水水源保护条例](原文/开封市城市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L133) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 8 条 · 义务](行为规范001.lean#L137) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 10 条 · 义务](行为规范001.lean#L141) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 12 条 · 标准规范核对](条文补录1401.lean#L156) · [第 13 条 · 义务](行为规范001.lean#L145) · [第 14 条 · 义务](行为规范001.lean#L149) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 17 条 · 义务](行为规范001.lean#L153) · [第 18 条 · 义务](行为规范001.lean#L157) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 20 条 · 义务](行为规范001.lean#L161) · [第 21 条 · 禁止行为](条文补录001.lean#L431) · [第 22 条 · 分项禁止](条文补录301.lean#L138) · [第 23 条 · 分项禁止](条文补录301.lean#L160) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 25 条 · 并列两项任务](条文补录1101.lean#L39) · [第 26 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 27 条 · 直接负责事项](条文补录801.lean#L161) · [第 28 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 29 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 30 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [31](开封市城市饮用水水源保护条例.lean#L11) · [第 32 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 33 条 · 法律法规转致](条文补录1001.lean#L130) · [第 34 条 · 罚款区间](条文补录001.lean#L448) · [第 35 条 · 罚款区间](条文补录001.lean#L461) · [第 36 条 · 罚款区间](条文补录001.lean#L476) · [第 37 条 · 罚款区间](条文补录001.lean#L492) · [第 38 条 · 罚款区间](数值规则.lean#L98) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 40 条 · 何时开始施行](条文补录14201.lean#L70) |
| [开封市扬尘污染防治条例](原文/开封市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08086231d110f) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [4](开封市扬尘污染防治条例.lean#L11) · [第 5 条 · 层级职责核对](条文补录4701.lean#L73) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 7 条 · 义务](行为规范001.lean#L175) · [第 8 条 · 并列三项任务](条文补录1101.lean#L104) · [第 9 条 · 并列两项任务](条文补录1101.lean#L117) · [第 10 条 · 义务](行为规范001.lean#L179) · [第 11 条 · 分项义务](条文补录301.lean#L223) · [第 12 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L183) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L29) · [16](开封市扬尘污染防治条例.lean#L22) · [17](开封市扬尘污染防治条例.lean#L33) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L46) · [19](开封市扬尘污染防治条例.lean#L47) · [第 20 条 · 清单义务适用](条文补录2001.lean#L27) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 23 条 · 义务限定核对·行为方式](条文补录10001.lean#L12) · [第 24 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 26 条 · 义务](行为规范001.lean#L187) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [29](开封市扬尘污染防治条例.lean#L63) · [第 30 条 · 职责清单中适用项目的记录](条文补录12801.lean#L46) · [第 31 条 · 义务](行为规范001.lean#L191) · [第 32 条 · 义务](行为规范001.lean#L195) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 34 条 · 社会公开](条文补录1201.lean#L117) · [35](开封市扬尘污染防治条例.lean#L79) · [第 36 条 · 并列两项任务](条文补录1101.lean#L130) · [第 37 条 · 责任转致核对](条文补录3301.lean#L26) · [第 38 条 · 罚款区间](条文补录001.lean#L511) · [第 39 条 · 罚款区间](条文补录001.lean#L524) · [第 40 条 · 罚款区间](条文补录001.lean#L537) · [第 41 条 · 罚款区间](数值规则.lean#L112) · [第 42 条 · 罚款区间](条文补录001.lean#L550) · [43](开封市扬尘污染防治条例.lean#L90) · [第 44 条 · 罚款区间](条文补录001.lean#L563) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 46 条 · 何时开始施行](条文补录14201.lean#L84) |
| [开封市文明行为促进条例](原文/开封市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 村居委员会职责](条文补录701.lean#L66) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 7 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 8 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L80) · [第 9 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L33) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 12 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 15 条 · 逐项履行和适用性核对](条文补录7901.lean#L53) · [第 16 条 · 首项核对办理规定](条文补录17501.lean#L75) · [第 17 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L97) · [第 19 条 · 首项核对政策支持](条文补录17501.lean#L96) · [第 20 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 23 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 24 条 · 鼓励事项](条文补录1501.lean#L110) · [第 25 条 · 鼓励事项](条文补录1501.lean#L124) · [26](开封市文明行为促进条例.lean#L11) · [27](开封市文明行为促进条例.lean#L26) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 29 条 · 法律法规转致](条文补录1001.lean#L195) · [第 30 条 · 何时开始施行](条文补录001.lean#L576) |
| [开封市文物保护条例](原文/开封市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f92d67f76976) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14805.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14809.lean#L11) · [第 3 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 4 条 · 机构身份与职责记录](条文补录14807.lean#L28) · [第 5 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 6 条 · 工作措施与目标分列核对](条文补录14808.lean#L12) · [第 7 条 · 加强工作](条文补录1701.lean#L51) · [第 8 条 · 指定主体实际经办的核对](条文补录14806.lean#L10) · [第 9 条 · 机构身份与应办事项记录](条文补录14807.lean#L46) · [第 10 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 11 条 · 及时办理](条文补录1201.lean#L130) · [第 12 条 · 主语或事项与履行记录](条文补录14804.lean#L12) · [第 13 条 · 分句条件义务](条文补录601.lean#L157) · [14](开封市文物保护条例.lean#L11) · [第 15 条 · 协调关系核对](条文补录2701.lean#L51) · [第 16 条 · 适用语境与履行义务](条文补录14810.lean#L11) · [第 17 条 · 选项和禁令分句分别核对](条文补录14811.lean#L12) · [第 18 条 · 机构身份与应办事项记录](条文补录14807.lean#L64) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 办理管理主体](条文补录2201.lean#L51) · [第 21 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 22 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [23](开封市文物保护条例.lean#L33) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 25 条 · 报告报送要求](条文补录2401.lean#L24) · [第 26 条 · 指定主体实际经办的核对](条文补录14806.lean#L27) · [第 27 条 · 日数余量](条文补录001.lean#L589) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 29 条 · 罚款区间](数值规则.lean#L125) · [第 30 条 · 罚款区间](条文补录001.lean#L602) · [第 31 条 · 罚款区间](条文补录001.lean#L615) · [第 32 条 · 罚款区间](条文补录001.lean#L628) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 34 条 · 何时开始施行](条文补录001.lean#L641) |
| [开封市河湖保护管理条例](原文/开封市河湖保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [2](开封市河湖保护管理条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 7 条 · 组织开展活动](条文补录1701.lean#L77) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 9 条 · 登记备案要求](条文补录2401.lean#L37) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [12](开封市河湖保护管理条例.lean#L24) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 14 条 · 征求职责核对](条文补录2801.lean#L117) · [第 15 条 · 普遍禁止](条文补录701.lean#L92) · [第 16 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 17 条 · 普遍禁止](条文补录701.lean#L105) · [第 18 条 · 义务](行为规范001.lean#L202) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 21 条 · 周期办理](条文补录1201.lean#L143) · [第 22 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [23](开封市河湖保护管理条例.lean#L35) · [第 24 条 · 条件义务](条文补录401.lean#L145) · [第 25 条 · 分项禁止](条文补录301.lean#L241) · [第 26 条 · 禁止行为](条文补录001.lean#L654) · [27](开封市河湖保护管理条例.lean#L50) · [第 28 条 · 义务](行为规范001.lean#L206) · [第 29 条 · 并列两项任务](条文补录1101.lean#L143) · [第 30 条 · 层级履行核对](条文补录4701.lean#L88) · [第 31 条 · 并列四项任务](条文补录1101.lean#L156) · [第 32 条 · 层级履行核对](条文补录4701.lean#L103) · [第 33 条 · 并列三项任务](条文补录1101.lean#L169) · [第 34 条 · 义务与禁止](条文补录601.lean#L183) · [第 35 条 · 鼓励事项](条文补录1501.lean#L138) · [36](开封市河湖保护管理条例.lean#L61) · [37](开封市河湖保护管理条例.lean#L73) · [第 38 条 · 层级履行核对](条文补录4701.lean#L118) · [第 39 条 · 责任转致核对](条文补录3301.lean#L40) · [第 40 条 · 罚款区间](条文补录001.lean#L671) · [第 41 条 · 罚款区间](条文补录001.lean#L684) · [第 42 条 · 罚款区间](数值规则.lean#L138) · [第 43 条 · 罚款区间](条文补录001.lean#L697) · [第 44 条 · 罚款区间](条文补录001.lean#L714) · [第 45 条 · 罚款区间](条文补录001.lean#L730) · [第 46 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [47](开封市河湖保护管理条例.lean#L84) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 49 条 · 何时开始施行](条文补录14201.lean#L98) |
| [开封市海绵城市建设管理条例](原文/开封市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L264) · [第 3 条 · 限定方式与履行义务](条文补录14810.lean#L28) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 5 条 · 机构身份与职责记录](条文补录14807.lean#L82) · [6](开封市海绵城市建设管理条例.lean#L56) · [第 7 条 · 机构身份与应办事项记录](条文补录14807.lean#L100) · [8](开封市海绵城市建设管理条例.lean#L11) · [9](开封市海绵城市建设管理条例.lean#L29) · [第 10 条 · 义务](行为规范001.lean#L213) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 12 条 · 并列行为核对](条文补录2301.lean#L82) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 14 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 15 条 · 适用语境与履行义务](条文补录14810.lean#L45) · [第 16 条 · 义务](行为规范001.lean#L217) · [第 17 条 · 条件禁止](条文补录401.lean#L158) · [第 18 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L221) · [第 20 条 · 机构身份与应办事项记录](条文补录14807.lean#L118) · [第 21 条 · 禁止](行为规范001.lean#L225) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 23 条 · 处理依据转引核对](条文补录14803.lean#L11) · [第 24 条 · 何时开始施行](条文补录001.lean#L743) |
| [开封市贾鲁河保护条例](原文/开封市贾鲁河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe) | 50 | [1](开封市贾鲁河保护条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [6](开封市贾鲁河保护条例.lean#L22) · [第 7 条 · 义务](行为规范001.lean#L232) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 9 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 10 条 · 办理程度核对](条文补录2501.lean#L65) · [第 11 条 · 义务](行为规范001.lean#L236) · [第 12 条 · 义务](行为规范001.lean#L240) · [第 13 条 · 义务](行为规范001.lean#L244) · [14](开封市贾鲁河保护条例.lean#L33) · [第 15 条 · 义务](行为规范001.lean#L248) · [第 16 条 · 阶段义务](条文补录501.lean#L80) · [第 17 条 · 义务](行为规范001.lean#L252) · [第 18 条 · 义务](行为规范001.lean#L256) · [第 19 条 · 分项义务](条文补录301.lean#L282) · [第 20 条 · 明示途径核对](条文补录2701.lean#L64) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 22 条 · 条件义务](条文补录401.lean#L171) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 24 条 · 办理程度核对](条文补录2501.lean#L91) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 26 条 · 制定编制主体](条文补录2201.lean#L64) · [第 27 条 · 分项禁止](条文补录301.lean#L301) · [第 28 条 · 并列两项任务](条文补录1101.lean#L182) · [第 29 条 · 义务](行为规范001.lean#L260) · [第 30 条 · 义务](行为规范001.lean#L264) · [第 31 条 · 加强工作](条文补录1701.lean#L90) · [32](开封市贾鲁河保护条例.lean#L44) · [第 33 条 · 并列五项任务](条文补录1101.lean#L195) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 36 条 · 鼓励事项](条文补录1501.lean#L166) · [第 37 条 · 加强工作](条文补录1701.lean#L103) · [第 38 条 · 并列三项任务](条文补录1101.lean#L208) · [第 39 条 · 并列两项任务](条文补录1101.lean#L221) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 41 条 · 制定文件](条文补录1601.lean#L168) · [第 42 条 · 义务](行为规范001.lean#L268) · [第 43 条 · 加强工作](条文补录1701.lean#L116) · [第 44 条 · 加强工作](条文补录1701.lean#L129) · [第 45 条 · 鼓励事项](条文补录1501.lean#L180) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 47 条 · 法律法规转致](条文补录1001.lean#L260) · [第 48 条 · 罚款区间](数值规则.lean#L151) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 50 条 · 何时开始施行](条文补录14201.lean#L112) |
| [开封市优化营商环境条例](原文/开封市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 职责分工事项](条文补录801.lean#L86) · [第 4 条 · 统筹推进职责核对](条文补录2801.lean#L39) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 6 条 · 结合情形核对](条文补录2701.lean#L38) · [第 7 条 · 层级履行核对](条文补录4701.lean#L43) · [第 8 条 · 义务](行为规范001.lean#L42) · [第 9 条 · 协同职责核对](条文补录2801.lean#L52) · [第 10 条 · 并列行为核对](条文补录2301.lean#L40) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 14 条 · 加强工作](条文补录1701.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L46) · [第 16 条 · 分句条件义务](条文补录601.lean#L53) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 18 条 · 期限余量](数值规则.lean#L24) · [第 19 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 20 条 · 可选办理方式](条文补录3101.lean#L12) · [第 21 条 · 主体许可行为](条文补录901.lean#L12) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 24 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 25 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 26 条 · 机构身份与应办事项记录](条文补录14807.lean#L10) · [第 27 条 · 义务](行为规范001.lean#L50) · [第 28 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 29 条 · 阶段义务](条文补录501.lean#L15) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 31 条 · 支持事项](条文补录1501.lean#L12) · [第 32 条 · 分句条件义务](条文补录601.lean#L66) · [第 33 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 34 条 · 条件义务](条文补录401.lean#L67) · [第 35 条 · 加强工作](条文补录1701.lean#L25) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 38 条 · 何时开始施行](条文补录14201.lean#L28) |
| [开封市城市市容和环境卫生管理条例](原文/开封市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 层级履行核对](条文补录4701.lean#L58) · [第 8 条 · 办理管理主体](条文补录2201.lean#L38) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 12 条 · 条件义务](条文补录401.lean#L80) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 14 条 · 禁止](行为规范001.lean#L95) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 16 条 · 条件义务](条文补录401.lean#L93) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 19 条 · 明示同意或批准门槛核对](条文补录6901.lean#L10) · [第 20 条 · 条件义务](条文补录401.lean#L106) · [第 21 条 · 规划方案核对](条文补录1401.lean#L104) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 23 条 · 分项义务](条文补录301.lean#L100) · [第 24 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 25 条 · 分项义务](条文补录301.lean#L119) · [第 26 条 · 阶段义务](条文补录501.lean#L41) · [第 27 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 28 条 · 标准规范核对](条文补录1401.lean#L117) · [第 29 条 · 标准规范核对](条文补录1401.lean#L130) · [第 30 条 · 义务](行为规范001.lean#L99) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 32 条 · 义务](行为规范001.lean#L103) · [第 33 条 · 禁止](行为规范001.lean#L107) · [第 34 条 · 及时办理](条文补录1201.lean#L52) · [第 35 条 · 禁止行为](条文补录001.lean#L265) · [第 36 条 · 法律法规转致](条文补录1001.lean#L91) · [第 37 条 · 罚款区间](条文补录001.lean#L283) · [第 38 条 · 罚款区间](条文补录001.lean#L304) · [第 39 条 · 罚款区间](数值规则.lean#L72) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 42 条 · 何时开始施行](条文补录14201.lean#L42) |
| [开封市居家社区养老服务促进条例](原文/开封市居家社区养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L184) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 4 条 · 并列五项任务](条文补录1101.lean#L52) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 6 条 · 支持事项](条文补录1501.lean#L54) · [第 7 条 · 阶段义务](条文补录501.lean#L67) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 10 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 11 条 · 清单义务适用](条文补录2001.lean#L13) · [第 12 条 · 各级职责](条文补录701.lean#L53) · [第 13 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L168) · [第 15 条 · 分项义务](条文补录301.lean#L202) · [第 16 条 · 明确事项核对](条文补录3001.lean#L12) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L103) · [第 18 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 20 条 · 会同办理](条文补录1201.lean#L91) · [第 21 条 · 鼓励事项](条文补录1501.lean#L82) · [第 22 条 · 统筹职责核对](条文补录2801.lean#L104) · [第 23 条 · 鼓励事项](条文补录1501.lean#L96) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 26 条 · 并列两项任务](条文补录1101.lean#L65) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 28 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 29 条 · 并列三项任务](条文补录1101.lean#L78) · [第 30 条 · 并列五项任务](条文补录1101.lean#L91) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 32 条 · 公示公开要求](条文补录2401.lean#L11) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 34 条 · 法律法规转致](条文补录1001.lean#L156) · [35](施行日期.lean#L1) |
