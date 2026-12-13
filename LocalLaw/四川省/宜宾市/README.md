# 宜宾市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 659 / 659 个可计条号，其中 645 条涉及具体规则，另有 14 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [宜宾市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040)

按索引 2025-04-01 公布版本，2025-05-01 施行。

> 第四十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 49 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](宜宾市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [宜宾市农村生活环境保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第十四条　农村环境卫生基础设施的管理和维护由其所有权人或者管理人负责。

[第 14 条 · 农村环境卫生基础设施管护 · 查看 Lean 形式化](宜宾市农村生活环境保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村环境卫生基础设施管护。管理维护由所有权人或者管理人负责，同一主体可兼具两种身份。 -/
def responsibleForUpkeep (owner manager : Bool) : Bool := owner || manager
theorem managerIsResponsible : responsibleForUpkeep false true = true := by decide
example : responsibleForUpkeep true false = true := by decide
example : responsibleForUpkeep false false = false := by decide
```

</details>

> 第三十二条　县级人民政府应当科学确定农村生活污水处理模式：
> （一）毗邻污水处理厂或者城镇的农村地区，逐步将生活污水纳入污水管网集中处理；
> （二）远离污水处理厂或者城镇且人口密集的农村地区，建设农村生活污水集中处理设施；
> （三）居住分散、地形条件复杂、人口较少的农村地区，可以采用低能耗或者无动力技术分散处理。

[第 32 条 · 农村生活污水处理模式 · 查看 Lean 形式化](宜宾市农村生活环境保护管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村生活污水处理模式。远离相应设施或城镇且人口密集的农村地区建设集中处理设施。 -/
def mustBuildCentralFacility (remote denselyPopulated : Bool) : Bool :=
  remote && denselyPopulated
theorem remoteDenseNeedsFacility : mustBuildCentralFacility true true = true := by decide
example : mustBuildCentralFacility false true = false := by decide
example : mustBuildCentralFacility true false = false := by decide
```

</details>

### [宜宾市南广河流域生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第十五条　市人民政府、南广河流域县级人民政府依法划定禁止采砂区和禁止采砂期，严格控制采砂区域、采砂总量和采砂区域内的采砂船舶数量。
> 禁止在南广河流域禁止采砂区和禁止采砂期从事采砂活动。

[第 15 条 · 流域禁采范围 · 查看 Lean 形式化](宜宾市南广河流域生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流域禁采范围。在南广河流域，禁采区和禁采期分别触发禁止采砂要求。 -/
def extractionProhibited (inBasin closedArea closedSeason : Bool) : Bool :=
  inBasin && (closedArea || closedSeason)
theorem closedSeasonProhibitsExtraction (area : Bool) :
    extractionProhibited true area true = true := by simp [extractionProhibited]
example : extractionProhibited true true false = true := by decide
example : extractionProhibited true false false = false := by decide
```

</details>

> 第二十五条　市人民政府、南广河流域县级人民政府农业农村主管部门会同有关部门制定南广河流域珍稀、濒危水生野生动植物保护计划，对南广河流域珍稀、濒危水生野生动植物实行重点保护，对南广河流域水生生物重要栖息地开展生物多样性调查。

[第 25 条 · 南广河流域水生野生动植物保护计划 · 查看 Lean 形式化](宜宾市南广河流域生态环境保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 南广河流域水生野生动植物保护计划。农业农村主管部门会同有关部门制定保护计划，模型聚焦部门会同程序。 -/
def planPreparationMeetsProcedure (agricultureAuthority otherDepartments : Bool) : Bool :=
  agricultureAuthority && otherDepartments
theorem jointPreparationRequired (a : Bool) :
    planPreparationMeetsProcedure a false = false := by simp [planPreparationMeetsProcedure]
example : planPreparationMeetsProcedure true true = true := by decide
example : planPreparationMeetsProcedure true false = false := by decide
```

</details>

### [宜宾市城市地下管线管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第二条　宜宾市行政区域内城市规划区地下管线的规划、建设、运行维护、档案信息管理等活动，适用本条例。
> 本条例所称地下管线，是指建设于城市地下的供水、排水、燃气、电力、热力、照明、通信、广播电视、交通信号、工业等地下管线及其附属设施，以及用于集中敷设上述管线的地下综合管廊及其相关设施。
> 国防工业、军事管理区及铁路、公路等专属范围内的地下管线按照国家有关法律、法规管理。

[第 2 条 · 适用范围 · 查看 Lean 形式化](宜宾市城市地下管线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市行政区域内城市规划区的地下管线相关活动适用本条例，专属范围适用国家规定。 -/
def governsPipeline (inCity inPlanningArea pipelineActivity exclusiveArea : Bool) : Bool :=
  inCity && inPlanningArea && pipelineActivity && !exclusiveArea

theorem exclusiveAreaExcluded (city planning activity : Bool) :
    governsPipeline city planning activity true = false := by
  cases city <;> cases planning <;> cases activity <;> rfl

example : governsPipeline true true true false = true := rfl
example : governsPipeline true false true false = false := rfl
```

</details>

> 第十八条　地下管线工程施工前，建设单位应当依法向地下管线所在地县级以上人民政府住房城乡建设主管部门申请办理建设施工许可手续，同时将施工地段既有地下管线的安全保护措施报送备案。与建筑物、构筑物、道路、桥梁以及地下空间等主体工程同步建设的地下管线工程，应当与主体工程一并办理建设施工许可手续。
> 地下管线建设影响交通安全、生态环境保护、文物保护和绿化、消防、人民防空、军用设施、测量标志、航道、河道、公路及轨道交通等设施的，应当征求相关管理部门意见或者依法办理审批手续。

[第 18 条 · 施工许可 · 查看 Lean 形式化](宜宾市城市地下管线管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工许可。施工前申请施工许可并备案保护措施；同步建设须与主体工程一并办理许可；影响所列事项须征求意见或依法审批。 -/
def pipelinePermitReady (applied filed synchronous joint affects consulted approved : Bool) : Bool :=
  applied && filed && (!synchronous || joint) && (!affects || consulted || approved)

theorem jointPermitRequired (affects consulted approved : Bool) :
    pipelinePermitReady true true true false affects consulted approved = false := rfl

example : pipelinePermitReady true true true true true false true = true := rfl
example : pipelinePermitReady true true false false true false false = false := rfl
```

</details>

> 第二十七条　地下管线产权、管理单位负责所属地下管线及配套设施的运行安全和维护管理，履行以下职责：
> （一）按照有关规定和标准设置安全技术防范设施，定期评估地下管线运行状态，严格执行安全管理制度和安全技术规程；
> （二）开展日常巡查、定期排查和维护，做好记录，并及时消除安全隐患；
> （三）建立地下管线安全监测、预警机制，并对输送有毒有害、易燃易爆等物质以及其他可能产生危险情形的地下管线进行重点监测监控；
> （四）定期开展应急演练；
> （五）地下管线发生故障和事故，应当按照应急预案进行抢修并向有关部门报告；
> （六）建立地下管线信息档案制度，及时更新信息，配合做好地下管线专项普查工作；
> （七）法律、法规规定的其他职责。

[第 27 条 · 信息档案职责 · 查看 Lean 形式化](宜宾市城市地下管线管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息档案职责。地下管线产权、管理单位建立信息档案制度，及时更新信息并配合专项普查。 -/
def archiveDutyMet (archiveSystem timelyUpdates censusCooperation : Bool) : Bool :=
  archiveSystem && timelyUpdates && censusCooperation

theorem archiveNeedsUpdates (system cooperation : Bool) :
    archiveDutyMet system false cooperation = false := by
  cases system <;> rfl

example : archiveDutyMet true true true = true := rfl
example : archiveDutyMet true true false = false := rfl
```

</details>

> 第二十八条　县级以上人民政府住房城乡建设主管部门会同规划、生态环境、公安、消防等相关单位制定地下管线安全、生态环境保护应急处置综合预案。地下管线行业主管部门负责制定地下管线行业应急预案。地下管线产权、管理单位负责制定本单位应急预案。

[第 28 条 · 预案编制分工 · 查看 Lean 形式化](宜宾市城市地下管线管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预案编制分工。综合预案由住建主管部门会同相关单位编制，行业和单位预案分别由行业主管部门和产权、管理单位编制。 -/
def planDutiesMet (housingJointPlan industryPlan operatorPlan : Bool) : Bool :=
  housingJointPlan && industryPlan && operatorPlan

theorem comprehensivePlanRequired (industry operator : Bool) :
    planDutiesMet false industry operator = false := rfl

example : planDutiesMet true true true = true := rfl
example : planDutiesMet true false true = false := rfl
```

</details>

### [宜宾市城镇绿化条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e)

索引公布日 2023-12-06，施行日 2024-03-01。

> 第二条　本条例适用于本市行政区域城镇开发边界内的城镇绿化规划、建设、保护和管理活动。
> 本条例所称的城镇绿化，是指在城镇开发边界内进行的植树、种草、栽花、育苗及养护管理等绿化活动。
> 古树名木的保护管理，按照相关法律法规的规定执行。

[第 2 条 · 适用范围 · 查看 Lean 形式化](宜宾市城镇绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市行政区域的城镇开发边界内的城镇绿化活动适用本条例，古树名木保护管理执行相关规定。 -/
def generalGreeningRules (inCity withinBoundary greening heritageTreeProtection : Bool) : Bool :=
  inCity && withinBoundary && greening && !heritageTreeProtection

theorem heritageTreesUseSeparateRules (city boundary greening : Bool) :
    generalGreeningRules city boundary greening true = false := by
  cases city <;> cases boundary <;> cases greening <;> rfl

example : generalGreeningRules true true true false = true := rfl
example : generalGreeningRules true false true false = false := rfl
```

</details>

> 第三条　城镇绿化工作坚持科学规划、生态优先、建管并重、节约资源的原则，注重文化、生态、景观协调统一，体现地方风貌特色。

[第 3 条 · 绿化工作原则 · 查看 Lean 形式化](宜宾市城镇绿化条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿化工作原则。城镇绿化应兼顾四项原则、协调文化生态景观并体现地方特色。 -/
def greeningPrinciplesMet
    (scientific ecological maintenance conservation harmony localCharacter : Bool) : Bool :=
  scientific && ecological && maintenance && conservation && harmony && localCharacter

theorem ecologicalPriorityRequired (scientific maintenance conservation harmony localCharacter : Bool) :
    greeningPrinciplesMet scientific false maintenance conservation harmony localCharacter = false := by
  cases scientific <;> rfl

example : greeningPrinciplesMet true true true true true true = true := rfl
example : greeningPrinciplesMet true true true true true false = false := rfl
```

</details>

> 第十三条　城镇绿地建设责任按照下列规定确定：
> （一）公园绿地、广场绿地、防护绿地、区域绿地、公共管理与公用设施用地附属绿地、道路与交通设施用地附属绿地，由其主管部门负责；
> （二）单位附属绿地由该单位负责；
> （三）旧城改造区、新开发区居住区的城镇绿地，由改造或者开发单位负责。
> 前款规定以外的城镇绿地建设责任不清或者有争议的，由所在地县级人民政府确定。

[第 13 条 · 建设责任 · 查看 Lean 形式化](宜宾市城镇绿化条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设责任。按绿地类型分配建设责任，未列类型责任不清或争议时由所在地县级政府确定。 -/
inductive GreenConstructionKind
  | publicGreen | institution | redevelopmentHousing | other
  deriving DecidableEq

inductive GreenBuilder
  | competentDepartment | affiliatedInstitution | developer | countyDetermination
  deriving DecidableEq

def greenBuilder (kind : GreenConstructionKind) (unclear disputed : Bool) : Option GreenBuilder :=
  match kind with
  | .publicGreen => some .competentDepartment
  | .institution => some .affiliatedInstitution
  | .redevelopmentHousing => some .developer
  | .other => if unclear || disputed then some .countyDetermination else none

theorem institutionKeepsConstructionDuty (unclear disputed : Bool) :
    greenBuilder .institution unclear disputed = some .affiliatedInstitution := rfl

example : greenBuilder .other false true = some .countyDetermination := rfl
example : greenBuilder .other false false ≠ some .countyDetermination := by decide
```

</details>

> 第二十四条　城镇绿化管理养护责任按照下列规定确定：
> （一）公园绿地、广场绿地、防护绿地、道路附属绿地由城镇绿化建设管理主管部门及相关责任单位负责；
> （二）单位附属绿地由该单位负责；
> （三）居住区附属绿地，实行自主管理的，由业主共同负责；实行委托管理的，由物业服务企业或者其他管理人负责；
> （四）苗圃、草圃、花圃等区域绿地由其经营单位负责；
> （五）建设工程范围内保留的城镇绿地，建设期间由建设单位负责；
> （六）开发区的城镇绿地由开发单位或者开发区内的土地使用权单位负责；
> （七）其他类型城镇绿地由其使用权人或者管理人负责。
> 前款规定以外的绿化管理养护责任不清或者有争议的，由所在地县级人民政府确定。

[第 24 条 · 管理养护责任 · 查看 Lean 形式化](宜宾市城镇绿化条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理养护责任。依绿地类型和管理方式确定养护责任，未列情形责任不清或争议时由所在地县政府确定。 -/
inductive GreenMaintenanceKind
  | publicGreen | institution | selfManagedHousing | entrustedHousing | commercialRegional
  | retainedDuringConstruction | developmentZone | otherGreen | unlisted
  deriving DecidableEq

inductive GreenMaintainer
  | greeningDepartmentAndResponsibleUnits | affiliatedInstitution | ownersJointly
  | propertyServiceOrOtherManager | operator | constructionDeveloper
  | zoneDeveloperOrLandUser | useRightHolderOrManager | countyDetermination
  deriving DecidableEq

def greenMaintainer (kind : GreenMaintenanceKind) (unclear disputed : Bool) : Option GreenMaintainer :=
  match kind with
  | .publicGreen => some .greeningDepartmentAndResponsibleUnits
  | .institution => some .affiliatedInstitution
  | .selfManagedHousing => some .ownersJointly
  | .entrustedHousing => some .propertyServiceOrOtherManager
  | .commercialRegional => some .operator
  | .retainedDuringConstruction => some .constructionDeveloper
  | .developmentZone => some .zoneDeveloperOrLandUser
  | .otherGreen => some .useRightHolderOrManager
  | .unlisted => if unclear || disputed then some .countyDetermination else none

theorem selfManagedHousingMaintainedByOwners (unclear disputed : Bool) :
    greenMaintainer .selfManagedHousing unclear disputed = some .ownersJointly := rfl

example : greenMaintainer .entrustedHousing false false = some .propertyServiceOrOtherManager := rfl
example : greenMaintainer .unlisted false false ≠ some .countyDetermination := by decide
```

</details>

### [宜宾市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第二十四条　公民应当文明养犬，遵守下列行为规范：
> （一）对饲养的犬只按照规定接种疫苗、及时进行病害诊治；
> （二）携带犬只出户，应当使用牵引带等安全措施，主动避让路人，及时清理犬只粪便；
> （三）不携带犬只进入明示禁止的公共场所或者公共交通工具；
> （四）不在犬只限养区内饲养烈性犬或者大型犬；
> （五）文明养犬的其他行为。
> 军警犬、盲人携带的导盲犬和肢残人士携带的互助犬的管理依照相关法律法规执行。

[第 24 条 · 第二十四条第一款第三、四项 · 查看 Lean 形式化](宜宾市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十四条第一款第三、四项。明示禁入地点不得携犬进入，限养区不得饲养烈性犬或者大型犬。 -/
def dogLocationCompliant (enteredWithDog signpostedBan keepsDog restrictedArea fierce large : Bool) : Bool :=
  !(enteredWithDog && signpostedBan) && !(keepsDog && restrictedArea && (fierce || large))

theorem signpostedEntryOrRestrictedKeeping (keepsDog restrictedArea fierce large : Bool) :
    dogLocationCompliant true true keepsDog restrictedArea fierce large = false ∧
    dogLocationCompliant false true true true fierce true = false := by
  simp [dogLocationCompliant]

example : dogLocationCompliant true false true true false false = true := by decide
example : dogLocationCompliant true true false false false false = false := by decide
example : dogLocationCompliant false false true true true false = false := by decide
```

</details>

> 第二十七条　给排水、电力、照明、电信、人民防空等公共设施的管线应当规范建设，定期维护，保持完好、整洁。已废弃的上述管线，所有权人或者使用人应当及时拆除、处置。
> 城市地下管线的建设、维护等，适用《宜宾市城市地下管线管理条例》的相关规定。

[第 27 条 · 第二十七条第一款废弃管线处置 · 查看 Lean 形式化](宜宾市文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十七条第一款废弃管线处置。对已废弃的所列公共设施管线，所有权人或者使用人应及时拆除、处置。 -/
def abandonedLineDuty (abandoned owner user : Bool) : Bool :=
  abandoned && (owner || user)

theorem userOwesRemovalAndDisposal :
    abandonedLineDuty true false true = true ∧
    abandonedLineDuty true false false = false := by decide

example : abandonedLineDuty true true false = true := by decide
example : abandonedLineDuty false true true = false := by decide
```

</details>

> 第四十四条　因违反本条例规定，应当受到罚款行政处罚的，违法行为人可以向实施该行政处罚的行政主管部门申请参加与文明行为促进工作相关的社会服务，行政主管部门可以根据违法行为和社会服务岗位设置的实际情况，安排其参加相应的社会服务；违法行为人参加并完成相应的社会服务，经相关行政主管部门认定的，可以依法从轻、减轻或者不予罚款处罚。

[第 44 条 · 第四十四条社会服务申请、安排与罚款处理 · 查看 Lean 形式化](宜宾市文明行为促进条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十四条社会服务申请、安排与罚款处理。应受罚款者可以向实施处罚的主管部门申请相关社会服务；安排由主管部门结合违法行为和实际岗位情况决定；参加、完成且经主管部门认定后，可以依法从轻、减轻或者不予罚款。 -/
def serviceApplicationAvailable (fineDue implementingDepartment relatedService : Bool) : Bool :=
  fineDue && implementingDepartment && relatedService

def serviceMayBeArranged (applicationEligible conductAndPostSupport : Bool) : Bool :=
  applicationEligible && conductAndPostSupport

def fineOptionsAvailable (fineDue participated completed recognized : Bool) : Bool :=
  fineDue && participated && completed && recognized

theorem recognitionRequiredForFineOptions (fineDue participated completed : Bool) :
    fineOptionsAvailable fineDue participated completed false = false := by
  simp [fineOptionsAvailable]

example : serviceApplicationAvailable true true true = true := by decide
example : serviceMayBeArranged true false = false := by decide
example : fineOptionsAvailable true true true true = true := by decide
example : fineOptionsAvailable true true false true = false := by decide
```

</details>

### [宜宾市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8)

索引公布日 2022-06-20，施行日 2022-09-01。

> 第三条　本条例所称机动车停车设施包括建筑物配建停车场、城镇公共停车场、道路临时停车泊位。
> 建筑物配建停车场是指依据配建标准、规划指标附设的，提供机动车停放的场所。
> 城镇公共停车场是指位于道路以外独立建设的，为公众提供机动车停放的场所。
> 道路临时停车泊位是指在道路以内划设的，为公众提供机动车临时停放的场所。

[第 3 条 · 停车设施分类 · 查看 Lean 形式化](宜宾市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车设施分类。建筑物配建停车场、城镇公共停车场、道路临时停车泊位分别具备附设、路外独立和路内临时使用条件。 -/
def accessoryParking (attached followsStandards followsIndicators providesParking : Bool) : Bool :=
  attached && followsStandards && followsIndicators && providesParking

def publicParking (offRoad independent openToPublic : Bool) : Bool :=
  offRoad && independent && openToPublic

def temporaryRoadSpace (marked onRoad publicTemporaryUse : Bool) : Bool :=
  marked && onRoad && publicTemporaryUse

theorem roadSpaceMustBeMarked (onRoad publicTemporaryUse : Bool) :
    temporaryRoadSpace false onRoad publicTemporaryUse = false := rfl

example : accessoryParking true true true true = true := rfl
example : publicParking false true true = false := rfl
```

</details>

> 第五条　市、县级人民政府统一领导本行政区域内的机动车停车管理工作，将停车管理纳入城镇综合交通体系，建立综合协调机制，加强停车区域治理。
> 镇人民政府、街道办事处协调配合本辖区内机动车停放管理与服务工作，指导居民委员会、业主委员会和物业服务企业开展机动车停车管理工作。

[第 5 条 · 停车管理职责 · 查看 Lean 形式化](宜宾市机动车停车条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车管理职责。市县政府统筹交通体系、协调机制和区域治理，镇街配合本地管理服务并指导基层相关组织。 -/
def cityCountyParkingDuties (lead integrated coordination areaGovernance : Bool) : Bool :=
  lead && integrated && coordination && areaGovernance

def townSubdistrictParkingDuties (coordinates guidesLocalActors : Bool) : Bool :=
  coordinates && guidesLocalActors

theorem localGuidanceRequired (coordinates : Bool) :
    townSubdistrictParkingDuties coordinates false = false := by
  cases coordinates <;> rfl

example : cityCountyParkingDuties true true true true = true := rfl
example : cityCountyParkingDuties true true false true = false := rfl
```

</details>

> 第六条　市、县级人民政府城市管理行政主管部门统筹本行政区机动车停车管理的具体工作，对停车管理工作进行综合协调，依法管理道路以外区域的机动车停车行为，组织拟定、宣传贯彻停车管理服务规范。
> 公安机关交通管理部门依法管理道路的机动车停车行为，参与机动车停车设施规划、建设和管理等相关工作。
> 自然资源规划、住房城乡建设、发展改革、交通运输、市场监督管理、人民防空、财政、税务、应急管理等部门，按照各自职责，共同做好停车管理相关工作。

[第 6 条 · 停车执法职责 · 查看 Lean 形式化](宜宾市机动车停车条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车执法职责。城管主管部门管理道路以外停车行为，公安交管部门管理道路停车行为。 -/
inductive ParkingConductAuthority
  | urbanManagement | trafficPolice
  deriving DecidableEq

def parkingConductAuthority (onRoad : Bool) : ParkingConductAuthority :=
  if onRoad then .trafficPolice else .urbanManagement

theorem roadParkingManagedByTrafficPolice :
    parkingConductAuthority true = .trafficPolice := rfl

example : parkingConductAuthority false = .urbanManagement := rfl
example : parkingConductAuthority false ≠ .trafficPolice := by decide
```

</details>

> 第七条　市、县级人民政府城市管理行政主管部门应当会同自然资源规划、住房城乡建设、公安机关交通管理、市场监督管理等部门，建立健全机动车停车设施管理工作信息共享、监管联动、联合执法等工作机制，依法对停车设施规划、建设、使用、管理进行监督检查。

[第 7 条 · 联合监管 · 查看 Lean 形式化](宜宾市机动车停车条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联合监管。有关部门共同建立信息共享、监管联动、联合执法机制，并监督检查规划、建设、使用、管理。 -/
def parkingOversightMet (shared linked joint planning building use management : Bool) : Bool :=
  shared && linked && joint && planning && building && use && management

theorem parkingUseMustBeInspected (shared linked joint planning building management : Bool) :
    parkingOversightMet shared linked joint planning building false management = false := by
  cases shared <;> cases linked <;> cases joint <;> cases planning <;> cases building <;> rfl

example : parkingOversightMet true true true true true true true = true := rfl
example : parkingOversightMet true true false true true true true = false := rfl
```

</details>

> 第十二条　市、县级人民政府自然资源规划部门应当综合考虑各类建设项目的使用性质、机动车停放需求以及机动车发展趋势等因素，依法合理制定建筑物配建停车场的配建标准，并适时评估调整。
> 制定建筑物配建停车场的配建标准，应当征求城市管理、公安机关交通管理、住房城乡建设等部门以及社会公众意见。

[第 12 条 · 配建标准 · 查看 Lean 形式化](宜宾市机动车停车条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配建标准。配建标准综合考虑建设用途、停车需求和车辆发展趋势，制定时征求部门和公众意见，并适时评估调整。 -/
def parkingStandardAdoption (projectUse demand vehicleTrend agencies publicInput : Bool) : Bool :=
  projectUse && demand && vehicleTrend && agencies && publicInput

def parkingStandardMaintenance (evaluation adjustmentWhenAppropriate : Bool) : Bool :=
  evaluation && adjustmentWhenAppropriate

theorem publicConsultationRequired :
    parkingStandardAdoption true true true true false = false := rfl

example : parkingStandardAdoption true true true true true = true := rfl
example : parkingStandardMaintenance true false = false := rfl
```

</details>

> 第十六条　建筑物配建停车场、城镇公共停车场等机动车停车设施建设，应当符合相关建设标准和设计规范，配建照明、通讯、排水、通风、消防、停车引导、交通标志和安全防范等设施，设置无障碍停车泊位和显著标志，建设新能源汽车充电设施或者预留建设安装条件。

[第 16 条 · 停车设施建设 · 查看 Lean 形式化](宜宾市机动车停车条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车设施建设。停车设施遵守标准规范、配套设施及无障碍标识要求，充电设施可建成或预留安装条件。 -/
def parkingFacilityComplies
    (standards supportingFacilities accessibleSpaces visibleSigns installed reserved : Bool) : Bool :=
  standards && supportingFacilities && accessibleSpaces && visibleSigns && (installed || reserved)

theorem chargingReservationSuffices :
    parkingFacilityComplies true true true true false true = true := rfl

example : parkingFacilityComplies true true true true true false = true := rfl
example : parkingFacilityComplies true true true true false false = false := rfl
```

</details>

> 第二十五条　机动车驾驶人在机动车停车设施停放机动车应当规范停放，并遵守下列规定：
> （一）遵守停车管理制度，服从管理人员指挥，有序停车；
> （二）在划定的停车泊位内按照标识停车，不得在消防通道、人行通道、停车场出入口停车；
> （三）充电停车泊位由纯电动汽车和插电式混合动力汽车专用；
> （四）法律法规其他相关规定。

[第 25 条 · 驾驶人停车义务 · 查看 Lean 形式化](宜宾市机动车停车条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 驾驶人停车义务。驾驶人遵从管理、有序按标识停入划定泊位，避让所列通道出入口，充电泊位仅供纯电动和插电式混合动力汽车。 -/
inductive ParkingVehicle
  | batteryElectric | plugInHybrid | other

def chargingEligible (vehicle : ParkingVehicle) : Bool :=
  match vehicle with
  | .batteryElectric | .plugInHybrid => true
  | .other => false

def driverParkingComplies
    (management directions orderly markedSpace followsSigns obstructs charging : Bool)
    (vehicle : ParkingVehicle) : Bool :=
  management && directions && orderly && markedSpace && followsSigns && !obstructs &&
    (!charging || chargingEligible vehicle)

theorem otherVehicleCannotUseChargingSpace :
    driverParkingComplies true true true true true false true .other = false := rfl

example : driverParkingComplies true true true true true false true .plugInHybrid = true := rfl
example : driverParkingComplies true true true true true true false .batteryElectric = false := rfl
```

</details>

> 第三十二条　本条例自2022年9月1日起施行。
> — 2 —
> — 1 —

[第 32 条 · 施行日期 · 查看 Lean 形式化](宜宾市机动车停车条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。条例自2022年9月1日起施行。 -/
def parkingRegulationInForce (year month day : Nat) : Bool :=
  decide (year > 2022 ∨ (year = 2022 ∧ (month > 9 ∨ (month = 9 ∧ day ≥ 1))))

theorem commencementDateIncluded : parkingRegulationInForce 2022 9 1 = true := by decide

example : parkingRegulationInForce 2023 1 1 = true := by decide
example : parkingRegulationInForce 2022 8 31 = false := by decide
```

</details>

### [宜宾市李庄古镇保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第三条　李庄古镇的保护范围由《四川李庄历史文化名镇保护规划》确定，分为核心保护区、建设控制区等区域。

[第 3 条 · 古镇保护范围 · 查看 Lean 形式化](宜宾市李庄古镇保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古镇保护范围。保护规划确定具体保护范围，包括核心保护区、建设控制区等区域。 -/
inductive LizhuangProtectiveZone
  | core | constructionControl | otherPlanZone
  deriving DecidableEq

def lizhuangZone (planDesignates : Bool) (category : LizhuangProtectiveZone) :
    Option LizhuangProtectiveZone :=
  if planDesignates then some category else none

theorem coreZoneRequiresDesignation : lizhuangZone false .core = none := rfl

example : lizhuangZone true .constructionControl = some .constructionControl := rfl
example : lizhuangZone false .otherPlanZone ≠ some .otherPlanZone := by decide
```

</details>

### [宜宾市白酒历史文化保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第十六条　有下列情形之一的，应当退出名录，但是符合本条例第十三条规定的除外：
> （一）白酒老窖池空置超过180日的；
> （二）贮酒场所不再具备贮酒条件的；
> （三）进入名录的资源灭失、消亡或者丧失保护价值的。

[第 16 条 · 白酒历史文化资源退出名录 · 查看 Lean 形式化](宜宾市白酒历史文化保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 白酒历史文化资源退出名录。判断三类退出情形，并保留第十三条例外。 -/
def mustExitRegistry (vacantDays : Nat) (storageUnfit resourceLost exceptionApplies : Bool) : Bool :=
  !exceptionApplies && (decide (180 < vacantDays) || storageUnfit || resourceLost)
theorem articleThirteenExceptionPreventsMandatoryExit (days : Nat) (s r : Bool) :
    mustExitRegistry days s r true = false := by simp [mustExitRegistry]
example : mustExitRegistry 181 false false false = true := by decide
example : mustExitRegistry 180 false false false = false := by decide
```

</details>

> 第十八条　符合名录退出条件或者申请退出的，由县级人民政府文化旅游主管部门和酒类产业主管部门报请市人民政府文化旅游主管部门和酒类产业主管部门组织专家委员会评审，经市人民政府批准后退出名录，并向社会公布。

[第 18 条 · 名录退出程序 · 查看 Lean 形式化](宜宾市白酒历史文化保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 名录退出程序。符合退出条件或提出申请后，纳入县级部门报请、市级部门组织专家评审、市政府批准及退出后公开的流程。 -/
def registryExitProcedureComplete (eligible applied referred reviewed approved announced : Bool) : Bool :=
  (eligible || applied) && referred && reviewed && approved && announced
theorem cityApprovalRequiredForExit (e a r v n : Bool) :
    registryExitProcedureComplete e a r v false n = false := by
  simp [registryExitProcedureComplete]
example : registryExitProcedureComplete false true true true true true = true := by decide
example : registryExitProcedureComplete true false true true false true = false := by decide
```

</details>

> 第二十八条　对已进入《中国世界文化遗产预备名单》的项目，市人民政府组织编制总体保护规划，划定文化遗产保护范围，明确建设控制要求，依法办理审批手续后实施。

[第 28 条 · 世界文化遗产预备名单项目总体保护规划 · 查看 Lean 形式化](宜宾市白酒历史文化保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 世界文化遗产预备名单项目总体保护规划。列入预备名单的项目由市政府组织编制总体保护规划，划定保护范围，明确建设控制要求，经依法审批后实施。 -/
def protectionPlanReady (listed cityOrganized scopeDefined constructionControls approved : Bool) : Bool :=
  listed && cityOrganized && scopeDefined && constructionControls && approved
theorem approvalRequiredBeforePlanImplementation (l c s b : Bool) :
    protectionPlanReady l c s b false = false := by simp [protectionPlanReady]
example : protectionPlanReady true true true true true = true := by decide
example : protectionPlanReady true true true true false = false := by decide
```

</details>

> 第三十四条　在保护白酒传统酿造技艺的前提下，推广运用现代清洁生产技术，使用清洁能源。

[第 34 条 · 传统酿造保护与清洁生产 · 查看 Lean 形式化](宜宾市白酒历史文化保护条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统酿造保护与清洁生产。推广现代清洁生产技术并使用清洁能源，以保护传统酿造技艺为前提。 -/
def cleanProductionMeetsRule (traditionalProtected cleanTechnology cleanEnergy : Bool) : Bool :=
  traditionalProtected && cleanTechnology && cleanEnergy
theorem traditionalTechniqueProtectionRequired (t e : Bool) :
    cleanProductionMeetsRule false t e = false := by simp [cleanProductionMeetsRule]
example : cleanProductionMeetsRule true true true = true := by decide
example : cleanProductionMeetsRule false true true = false := by decide
```

</details>

### [宜宾市翠屏山保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第四条　翠屏山的保护坚持科学规划、统一管理、永续利用和公众参与的原则。

[第 4 条 · 翠屏山保护原则 · 查看 Lean 形式化](宜宾市翠屏山保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 翠屏山保护原则。同时体现科学规划、统一管理、永续利用及公众参与。 -/
def principlesMet (planning unified sustainable participation : Bool) : Bool :=
  planning && unified && sustainable && participation
theorem participationRequired (p u s : Bool) :
    principlesMet p u s false = false := by simp [principlesMet]
example : principlesMet true true true true = true := by decide
example : principlesMet true false true true = false := by decide
```

</details>

> 第七条　翠屏山的规划、建设、保护和管理经费纳入翠屏区人民政府财政预算。

[第 7 条 · 翠屏山财政预算 · 查看 Lean 形式化](宜宾市翠屏山保护条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 翠屏山财政预算。规划、建设、保护及管理经费纳入翠屏区政府财政预算。 -/
def expensesBudgeted (planning construction protection management : Bool) : Bool :=
  planning && construction && protection && management
theorem managementBudgetRequired (p c r : Bool) :
    expensesBudgeted p c r false = false := by simp [expensesBudgeted]
example : expensesBudgeted true true true true = true := by decide
example : expensesBudgeted true false true true = false := by decide
```

</details>

> 第三十条　在翠屏山内开展或者进行下列活动，应当依法办理审批手续的，有关主管部门作出批准决定前，应当征求翠屏山保护管理机构的意见。
> （一）新增石刻、碑碣、雕塑等；
> （二）开展影视拍摄、文艺演出；
> （三）其他可能影响生态环境的活动。

[第 30 条 · 批准前征求意见 · 查看 Lean 形式化](宜宾市翠屏山保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准前征求意见。山内所列活动依法须审批时，作出批准决定前应征求保护管理机构意见。 -/
inductive MountainActivity where
  | newMonument | filming | performance | otherEcologicalImpact | other
def consultationRequired (inside approvalRequired : Bool) (activity : MountainActivity) : Bool :=
  inside && approvalRequired && (match activity with
    | .other => false
    | _ => true)
theorem filmingRequiresConsultation : consultationRequired true true .filming = true := by decide
example : consultationRequired true true .newMonument = true := by decide
example : consultationRequired true false .performance = false := by decide
```

</details>

### [宜宾市蜀南竹海风景名胜区保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f)

索引公布日 2026-07-30，施行日 2026-08-15。

> 第二十八条　蜀南竹海风景名胜区内禁止下列活动：
> （一）在禁火区域内吸烟、生火、野外涉火祭祀、燃放烟花爆竹或者孔明灯；
> （二）采伐、毁坏古树名木；
> （三）攀折树、竹、花、草；
> （四）猎捕、伤害各类野生动物，破坏野生动物栖息地；
> （五）在游览线路以及线路两侧堆放或者吊挂物品影响风景名胜区风貌；
> （六）乱扔废弃物；
> （七）违反规定排放生活污水和生产废水；
> （八）开山、采石、开矿、挖砂取土、开荒、修坟立碑等破坏景观、植被和地形地貌的活动；
> （九）在景观景物以及公共设施上擅自涂写刻画；
> （十）敞放牲畜；
> （十一）法律法规禁止的其他行为。

[第 28 条 · 第二十八条第五、六、九项 · 查看 Lean 形式化](宜宾市蜀南竹海风景名胜区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十八条第五、六、九项。景区内禁止在游览线路及两侧堆放或吊挂物品造成风貌影响、乱扔废弃物、在景观景物或公共设施上擅自涂写刻画。 -/
def scenicConductForbidden (inScenicArea onOrBesideRoute placedOrHung harmsAppearance
    littered markedLandscapeOrFacility unauthorized : Bool) : Bool :=
  inScenicArea && ((onOrBesideRoute && placedOrHung && harmsAppearance) ||
    littered || (markedLandscapeOrFacility && unauthorized))

theorem routeAppearanceAndLitter :
    scenicConductForbidden true true true false false false false = false ∧
    scenicConductForbidden true false false false true false false = true := by decide

example : scenicConductForbidden true true true true false false false = true := by decide
example : scenicConductForbidden true false false false false true true = true := by decide
example : scenicConductForbidden false true true true true true true = false := by decide
```

</details>

### [宜宾市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e)

索引公布日 2026-07-30。

> 第三十三条　本条例自2026年10月1日起施行。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [宜宾市人民代表大会及其常务委员会立法条例](原文/宜宾市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 8 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L43) · [第 10 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 11 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 12 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 13 条 · 主体许可行为](条文补录901.lean#L12) · [第 14 条 · 直接负责事项](条文补录801.lean#L11) · [第 15 条 · 并列行为核对](条文补录2301.lean#L12) · [第 16 条 · 听取职责核对](条文补录2801.lean#L13) · [第 17 条 · 公示公开要求](条文补录2401.lean#L11) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 19 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 20 条 · 并列行为核对](条文补录2301.lean#L26) · [第 21 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 22 条 · 条件义务](条文补录401.lean#L15) · [第 23 条 · 任一情形](条文补录001.lean#L14) · [第 24 条 · 并列行为核对](条文补录2301.lean#L40) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 26 条 · 条件义务](条文补录401.lean#L28) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 28 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 32 条 · 并列行为核对](条文补录2301.lean#L54) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 34 条 · 过半数](条文补录101.lean#L13) · [第 35 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 36 条 · 条件义务](条文补录401.lean#L41) · [第 37 条 · 报告报送要求](条文补录2401.lean#L24) · [第 38 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 40 条 · 明确事项核对](条文补录3001.lean#L12) · [第 41 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 42 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 43 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 45 条 · 条件义务](条文补录401.lean#L54) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 47 条 · 阶段义务](条文补录501.lean#L15) · [第 48 条 · 报告报送要求](条文补录2401.lean#L37) · [49](宜宾市人民代表大会及其常务委员会立法条例.lean#L13) · [第 50 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 51 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 52 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 53 条 · 可选决策程序](条文补录3101.lean#L54) · [第 54 条 · 过半数](条文补录101.lean#L26) · [第 55 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 56 条 · 可选办理方式](条文补录3101.lean#L68) · [第 57 条 · 日数余量](条文补录001.lean#L31) · [第 58 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 59 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 60 条 · 日数余量](条文补录001.lean#L45) · [第 61 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 62 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 63 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 64 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 65 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 66 条 · 决定审批主体](条文补录2201.lean#L12) · [第 67 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 68 条 · 及时办理](条文补录1201.lean#L13) · [第 69 条 · 标准规范核对](条文补录1401.lean#L13) · [第 70 条 · 条件义务](条文补录401.lean#L67) · [第 71 条 · 报告报送要求](条文补录2401.lean#L50) · [第 72 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 73 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 74 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 75 条 · 何时开始施行](条文补录14201.lean#L14) |
| [宜宾市农村生活环境保护管理条例](原文/宜宾市农村生活环境保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04754bf1974cd) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L50) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 公示公开要求](条文补录2401.lean#L63) · [第 9 条 · 义务](行为规范001.lean#L54) · [第 10 条 · 并列两项任务](条文补录1101.lean#L13) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 13 条 · 并列两项任务](条文补录1101.lean#L26) · [14](宜宾市农村生活环境保护管理条例.lean#L11) · [第 15 条 · 及时办理](条文补录1201.lean#L26) · [第 16 条 · 并列主体权利核对](条文补录5401.lean#L11) · [第 17 条 · 层级履行核对](条文补录4701.lean#L13) · [第 18 条 · 义务](行为规范001.lean#L58) · [第 19 条 · 及时办理](条文补录1201.lean#L39) · [第 20 条 · 义务](行为规范001.lean#L62) · [第 21 条 · 分项义务](条文补录301.lean#L14) · [第 22 条 · 并列行为核对](条文补录2301.lean#L68) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 24 条 · 禁止行为](条文补录001.lean#L58) · [第 25 条 · 鼓励事项](条文补录1501.lean#L26) · [第 26 条 · 阶段义务](条文补录501.lean#L28) · [第 27 条 · 办理依据核对](条文补录3801.lean#L12) · [第 28 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 29 条 · 禁止行为](条文补录001.lean#L76) · [第 30 条 · 义务](行为规范001.lean#L66) · [第 31 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [32](宜宾市农村生活环境保护管理条例.lean#L21) · [第 33 条 · 并列三项任务](条文补录1101.lean#L39) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 35 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 36 条 · 分项义务](条文补录301.lean#L35) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 38 条 · 并列行为核对](条文补录2301.lean#L82) · [第 39 条 · 并列三项任务](条文补录1101.lean#L52) · [第 40 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 42 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 43 条 · 义务](行为规范001.lean#L70) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 45 条 · 法律法规转致](条文补录1001.lean#L13) · [第 46 条 · 罚款区间](条文补录001.lean#L97) · [第 47 条 · 罚款区间](条文补录001.lean#L110) · [第 48 条 · 罚款区间](条文补录001.lean#L123) · [第 49 条 · 罚款区间](数值规则.lean#L11) · [第 50 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 51 条 · 何时开始施行](条文补录14201.lean#L31) |
| [宜宾市南广河流域生态环境保护条例](原文/宜宾市南广河流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04754e4d1338b) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L77) · [第 7 条 · 并列依据核对](条文补录2301.lean#L96) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 10 条 · 条件禁止](条文补录401.lean#L80) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 12 条 · 明示途径核对](条文补录2701.lean#L38) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L39) · [15](宜宾市南广河流域生态环境保护条例.lean#L11) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 17 条 · 符合要求核对](条文补录3801.lean#L26) · [第 18 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 19 条 · 会同办理](条文补录1201.lean#L52) · [第 20 条 · 并列两项任务](条文补录1101.lean#L65) · [第 21 条 · 会同办理](条文补录1201.lean#L65) · [第 22 条 · 会同办理](条文补录1201.lean#L78) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L65) · [25](宜宾市南广河流域生态环境保护条例.lean#L24) · [第 26 条 · 办理管理主体](条文补录2201.lean#L25) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 28 条 · 义务](行为规范001.lean#L81) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 30 条 · 明示途径核对](条文补录2701.lean#L51) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 32 条 · 义务](行为规范001.lean#L85) · [第 33 条 · 义务](行为规范001.lean#L89) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 35 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 36 条 · 并列三项任务](条文补录1101.lean#L78) · [第 37 条 · 分句条件义务](条文补录601.lean#L27) · [第 38 条 · 并列两项任务](条文补录1101.lean#L91) · [第 39 条 · 义务](行为规范001.lean#L93) · [第 40 条 · 义务](行为规范001.lean#L97) · [第 41 条 · 立即办理](条文补录1201.lean#L91) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 43 条 · 协同职责核对](条文补录2801.lean#L39) · [第 44 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 45 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 47 条 · 明示途径核对](条文补录2701.lean#L64) · [第 48 条 · 并列三项任务](条文补录1101.lean#L104) · [第 49 条 · 组织开展职责核对](条文补录2801.lean#L52) · [第 50 条 · 责任转致核对](条文补录3301.lean#L26) · [第 51 条 · 罚款区间](数值规则.lean#L24) · [第 52 条 · 罚款区间](条文补录001.lean#L136) · [第 53 条 · 罚款区间](条文补录001.lean#L150) · [第 54 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 55 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 56 条 · 何时开始施行](条文补录14201.lean#L45) |
| [宜宾市城市地下管线管理条例](原文/宜宾市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [2](宜宾市城市地下管线管理条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 并列三项任务](条文补录1101.lean#L117) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 鼓励事项](条文补录1501.lean#L96) · [第 9 条 · 主体权利行使](条文补录901.lean#L25) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 11 条 · 义务](行为规范001.lean#L104) · [第 12 条 · 分句条件义务](条文补录601.lean#L40) · [第 13 条 · 阶段义务](条文补录501.lean#L41) · [第 14 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 15 条 · 事前履责分支核对](条文补录3701.lean#L54) · [第 16 条 · 条件禁止](条文补录401.lean#L93) · [第 17 条 · 分句条件义务](条文补录601.lean#L53) · [18](宜宾市城市地下管线管理条例.lean#L28) · [第 19 条 · 条件义务](条文补录401.lean#L106) · [第 20 条 · 分项义务](条文补录301.lean#L55) · [第 21 条 · 并列行为核对](条文补录2301.lean#L110) · [第 22 条 · 分项义务](条文补录301.lean#L76) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 25 条 · 阶段义务](条文补录501.lean#L54) · [第 26 条 · 另有规定例外核对](条文补录8001.lean#L26) · [27](宜宾市城市地下管线管理条例.lean#L43) · [28](宜宾市城市地下管线管理条例.lean#L65) · [第 29 条 · 并列行为核对](条文补录2301.lean#L124) · [第 30 条 · 并列行为核对](条文补录2301.lean#L138) · [第 31 条 · 禁止行为](条文补录001.lean#L163) · [第 32 条 · 直接负责事项](条文补录801.lean#L56) · [第 33 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 34 条 · 义务](行为规范001.lean#L108) · [第 35 条 · 日数余量](条文补录001.lean#L182) · [第 36 条 · 义务](行为规范001.lean#L112) · [第 37 条 · 条件义务](条文补录401.lean#L119) · [第 38 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 39 条 · 法律法规转致](条文补录1001.lean#L26) · [第 40 条 · 罚款上限](条文补录101.lean#L39) · [第 41 条 · 罚款区间](数值规则.lean#L37) · [第 42 条 · 罚款区间](条文补录001.lean#L197) · [第 43 条 · 罚款区间](条文补录001.lean#L210) · [第 44 条 · 罚款区间](条文补录001.lean#L223) · [第 45 条 · 罚款上限](条文补录101.lean#L50) · [第 46 条 · 罚款区间](条文补录001.lean#L236) · [第 47 条 · 罚款区间](条文补录001.lean#L249) · [第 48 条 · 罚款区间](条文补录001.lean#L262) · [第 49 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 50 条 · 何时开始施行](条文补录14201.lean#L59) |
| [宜宾市城镇绿化条例](原文/宜宾市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [2](宜宾市城镇绿化条例.lean#L11) · [3](宜宾市城镇绿化条例.lean#L28) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 并列义务](条文补录401.lean#L132) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 12 条 · 条件义务](条文补录401.lean#L145) · [13](宜宾市城镇绿化条例.lean#L44) · [第 14 条 · 义务](行为规范001.lean#L119) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 16 条 · 主体许可行为](条文补录901.lean#L38) · [第 17 条 · 期限余量](数值规则.lean#L50) · [第 18 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 21 条 · 条件义务](条文补录401.lean#L158) · [第 22 条 · 并列两项任务](条文补录1101.lean#L130) · [第 23 条 · 层级履行核对](条文补录4701.lean#L28) · [24](宜宾市城镇绿化条例.lean#L74) · [第 25 条 · 义务](行为规范001.lean#L123) · [第 26 条 · 制定文件](条文补录1601.lean#L38) · [第 27 条 · 工作日数余量](条文补录001.lean#L275) · [第 28 条 · 工作日数余量](条文补录001.lean#L295) · [第 29 条 · 禁止](行为规范001.lean#L127) · [第 30 条 · 禁止](行为规范001.lean#L131) · [第 31 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 32 条 · 组织活动](条文补录1701.lean#L25) · [第 33 条 · 组织活动](条文补录1701.lean#L38) · [第 34 条 · 禁止行为](条文补录001.lean#L313) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 36 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 37 条 · 擅自行为限制](条文补录1301.lean#L104) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 39 条 · 报请批准或通过与结果记录](条文补录11601.lean#L30) · [第 40 条 · 禁止](行为规范001.lean#L135) · [第 41 条 · 分句条件义务](条文补录601.lean#L66) · [第 42 条 · 周期办理](条文补录1201.lean#L117) · [第 43 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 44 条 · 罚款区间](条文补录001.lean#L332) · [第 45 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 46 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 47 条 · 何时开始施行](条文补录001.lean#L350) |
| [宜宾市文明行为促进条例](原文/宜宾市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L100) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 6 条 · 村居委员会职责](条文补录701.lean#L27) · [第 7 条 · 办理程度核对](条文补录2501.lean#L52) · [第 8 条 · 义务](行为规范001.lean#L142) · [第 9 条 · 义务](行为规范001.lean#L146) · [第 10 条 · 义务](行为规范001.lean#L150) · [第 11 条 · 义务](行为规范001.lean#L154) · [第 12 条 · 义务](行为规范001.lean#L158) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 14 条 · 并列两项任务](条文补录1101.lean#L143) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 16 条 · 义务](行为规范001.lean#L162) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 18 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 20 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 22 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L60) · [24](宜宾市文明行为促进条例.lean#L11) · [第 25 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 26 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [27](宜宾市文明行为促进条例.lean#L34) · [第 28 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L166) · [第 30 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 31 条 · 组织开展职责核对](条文补录2801.lean#L78) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 33 条 · 适用语境与行使权利](条文补录14403.lean#L11) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 36 条 · 层级履行核对](条文补录4701.lean#L43) · [第 37 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 38 条 · 并列义务](条文补录401.lean#L171) · [第 39 条 · 清单义务适用](条文补录2001.lean#L13) · [第 40 条 · 并列义务](条文补录401.lean#L184) · [第 41 条 · 法律法规转致](条文补录1001.lean#L39) · [第 42 条 · 条件许可行为](条文补录901.lean#L51) · [第 43 条 · 罚款区间](数值规则.lean#L64) · [44](宜宾市文明行为促进条例.lean#L50) · [第 45 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 46 条 · 何时开始施行](条文补录14401.lean#L14) |
| [宜宾市机动车停车条例](原文/宜宾市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [3](宜宾市机动车停车条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [5](宜宾市机动车停车条例.lean#L34) · [6](宜宾市机动车停车条例.lean#L53) · [7](宜宾市机动车停车条例.lean#L73) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 9 条 · 义务](行为规范001.lean#L173) · [第 10 条 · 条件义务](条文补录401.lean#L197) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [12](宜宾市机动车停车条例.lean#L88) · [第 13 条 · 条件禁止](条文补录401.lean#L210) · [第 14 条 · 并列四项任务](条文补录1101.lean#L156) · [第 15 条 · 可选行为记录](条文补录9901.lean#L12) · [16](宜宾市机动车停车条例.lean#L106) · [第 17 条 · 义务](行为规范001.lean#L177) · [第 18 条 · 任一情形](条文补录001.lean#L363) · [第 19 条 · 鼓励事项](条文补录1501.lean#L166) · [第 20 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 23 条 · 鼓励事项](条文补录1501.lean#L180) · [第 24 条 · 分项义务](条文补录301.lean#L117) · [25](宜宾市机动车停车条例.lean#L121) · [第 26 条 · 分项义务](条文补录301.lean#L139) · [第 27 条 · 法律法规转致](条文补录1001.lean#L52) · [第 28 条 · 限期指令核对](条文补录2601.lean#L12) · [第 29 条 · 罚款区间](数值规则.lean#L78) · [第 30 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 31 条 · 并列原则分项复核](条文补录5901.lean#L41) · [32](宜宾市机动车停车条例.lean#L150) |
| [宜宾市李庄古镇保护条例](原文/宜宾市李庄古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [3](宜宾市李庄古镇保护条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L184) · [第 7 条 · 并列义务](条文补录401.lean#L223) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 义务](行为规范001.lean#L188) · [第 11 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 12 条 · 阶段义务](条文补录501.lean#L67) · [第 13 条 · 协调关系核对](条文补录2701.lean#L103) · [第 14 条 · 义务](行为规范001.lean#L192) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 16 条 · 义务](行为规范001.lean#L196) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L200) · [第 20 条 · 义务](行为规范001.lean#L204) · [第 21 条 · 义务](行为规范001.lean#L208) · [第 22 条 · 义务](行为规范001.lean#L212) · [第 23 条 · 义务](行为规范001.lean#L216) · [第 24 条 · 办理程度核对](条文补录2501.lean#L104) · [第 25 条 · 义务](行为规范001.lean#L220) · [第 26 条 · 义务](行为规范001.lean#L224) · [第 27 条 · 义务](行为规范001.lean#L228) · [第 28 条 · 加强工作](条文补录1701.lean#L51) · [第 29 条 · 义务](行为规范001.lean#L232) · [第 30 条 · 会同办理](条文补录1201.lean#L130) · [第 31 条 · 禁止行为](条文补录001.lean#L380) · [第 32 条 · 义务](行为规范001.lean#L236) · [第 33 条 · 义务](行为规范001.lean#L240) · [第 34 条 · 义务](行为规范001.lean#L244) · [第 35 条 · 义务](行为规范001.lean#L248) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 37 条 · 义务](行为规范001.lean#L252) · [第 38 条 · 义务](行为规范001.lean#L256) · [第 39 条 · 制定文件](条文补录1601.lean#L77) · [第 40 条 · 法律法规转致](条文补录1001.lean#L65) · [第 41 条 · 罚款区间](条文补录001.lean#L401) · [第 42 条 · 罚款区间](条文补录001.lean#L414) · [第 43 条 · 罚款区间](条文补录001.lean#L427) · [第 44 条 · 罚款区间](数值规则.lean#L91) · [第 45 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 46 条 · 何时开始施行](条文补录14201.lean#L73) |
| [宜宾市白酒历史文化保护条例](原文/宜宾市白酒历史文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475445c074b5) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 并列义务](条文补录401.lean#L262) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 衔接关系核对](条文补录2701.lean#L116) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 11 条 · 义务](行为规范001.lean#L20) · [第 12 条 · 鼓励事项](条文补录1501.lean#L264) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [16](宜宾市白酒历史文化保护条例.lean#L11) · [第 17 条 · 列举情形之一](条文补录301.lean#L199) · [18](宜宾市白酒历史文化保护条例.lean#L26) · [第 19 条 · 义务](行为规范001.lean#L24) · [第 20 条 · 义务](行为规范001.lean#L28) · [第 21 条 · 义务](行为规范001.lean#L32) · [第 22 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L12) · [第 23 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 25 条 · 清单权利适用](条文补录2001.lean#L27) · [第 26 条 · 清单义务适用](条文补录2001.lean#L41) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L129) · [28](宜宾市白酒历史文化保护条例.lean#L39) · [第 29 条 · 义务](行为规范001.lean#L36) · [第 30 条 · 层级履行核对](条文补录4701.lean#L58) · [第 31 条 · 层级履行核对](条文补录4701.lean#L73) · [第 32 条 · 层级履行核对](条文补录4701.lean#L88) · [第 33 条 · 层级履行核对](条文补录4701.lean#L103) · [34](宜宾市白酒历史文化保护条例.lean#L51) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L306) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 41 条 · 鼓励与支持事项](条文补录1501.lean#L334) · [第 42 条 · 法律法规转致](条文补录1001.lean#L91) · [第 43 条 · 责令事项核对](条文补录2601.lean#L26) · [第 44 条 · 罚款上限](条文补录101.lean#L78) · [第 45 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 46 条 · 依法办理主体核对](条文补录5501.lean#L68) · [第 47 条 · 何时开始施行](条文补录14401.lean#L28) |
| [宜宾市翠屏山保护条例](原文/宜宾市翠屏山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [4](宜宾市翠屏山保护条例.lean#L11) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L51) · [7](宜宾市翠屏山保护条例.lean#L23) · [第 8 条 · 主体权利行使](条文补录901.lean#L64) · [第 9 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 10 条 · 阶段义务](条文补录501.lean#L80) · [第 11 条 · 阶段义务](条文补录501.lean#L93) · [第 12 条 · 条件义务](条文补录401.lean#L275) · [第 13 条 · 义务](行为规范001.lean#L285) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 15 条 · 义务](行为规范001.lean#L289) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 17 条 · 阶段义务](条文补录501.lean#L106) · [第 18 条 · 及时办理](条文补录1201.lean#L156) · [第 19 条 · 义务](行为规范001.lean#L293) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 21 条 · 禁止](行为规范001.lean#L297) · [第 22 条 · 义务](行为规范001.lean#L301) · [第 23 条 · 明示途径核对](条文补录2701.lean#L129) · [第 24 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 25 条 · 分项禁止](条文补录301.lean#L219) · [第 26 条 · 义务](行为规范001.lean#L305) · [第 27 条 · 义务](行为规范001.lean#L309) · [第 28 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L313) · [30](宜宾市翠屏山保护条例.lean#L35) · [第 31 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 32 条 · 罚款区间](条文补录001.lean#L571) · [第 33 条 · 责令事项核对](条文补录2601.lean#L40) · [第 34 条 · 罚款区间](数值规则.lean#L117) · [第 35 条 · 罚款区间](条文补录001.lean#L590) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 37 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 38 条 · 何时开始施行](条文补录14201.lean#L87) |
| [宜宾市蜀南竹海风景名胜区保护条例](原文/宜宾市蜀南竹海风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 规定要求核对](条文补录1401.lean#L65) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 义务](行为规范001.lean#L339) · [第 5 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L343) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L347) · [第 9 条 · 协助职责核对](条文补录2801.lean#L117) · [第 10 条 · 直接负责事项](条文补录801.lean#L176) · [第 11 条 · 分句条件禁止](条文补录601.lean#L118) · [第 12 条 · 分项义务](条文补录301.lean#L248) · [第 13 条 · 分项义务](条文补录301.lean#L268) · [第 14 条 · 分项义务](条文补录301.lean#L285) · [第 15 条 · 义务](行为规范001.lean#L351) · [第 16 条 · 义务](行为规范001.lean#L355) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L376) · [第 18 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 19 条 · 义务](行为规范001.lean#L359) · [第 20 条 · 义务](行为规范001.lean#L363) · [第 21 条 · 义务](行为规范001.lean#L367) · [第 22 条 · 义务](行为规范001.lean#L371) · [第 23 条 · 义务](行为规范001.lean#L375) · [第 24 条 · 会同职责核对](条文补录2801.lean#L130) · [第 25 条 · 义务](行为规范001.lean#L379) · [第 26 条 · 义务](行为规范001.lean#L383) · [第 27 条 · 征求职责核对](条文补录2801.lean#L143) · [28](宜宾市蜀南竹海风景名胜区保护条例.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L387) · [第 30 条 · 义务](行为规范001.lean#L391) · [第 31 条 · 义务](行为规范001.lean#L395) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 33 条 · 义务](行为规范001.lean#L399) · [第 34 条 · 禁止行为](条文补录001.lean#L616) · [第 35 条 · 义务](行为规范001.lean#L403) · [第 36 条 · 条件义务](条文补录401.lean#L288) · [第 37 条 · 义务](行为规范001.lean#L407) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 39 条 · 义务](行为规范001.lean#L411) · [第 40 条 · 义务](行为规范001.lean#L415) · [第 41 条 · 义务](行为规范001.lean#L419) · [第 42 条 · 会同办理](条文补录1201.lean#L221) · [第 43 条 · 义务](行为规范001.lean#L423) · [第 44 条 · 义务](行为规范001.lean#L427) · [第 45 条 · 责任转致核对](条文补录3301.lean#L82) · [第 46 条 · 罚款区间](数值规则.lean#L130) · [第 47 条 · 责令事项核对](条文补录2601.lean#L54) · [第 48 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 49 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 50 条 · 何时开始施行](条文补录14201.lean#L101) |
| [宜宾市海绵城市建设管理条例](原文/宜宾市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b85adfb3301) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 鼓励事项](条文补录1501.lean#L194) · [第 7 条 · 并列两项任务](条文补录1101.lean#L169) · [第 8 条 · 条件义务](条文补录401.lean#L236) · [第 9 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 11 条 · 义务](行为规范001.lean#L263) · [第 12 条 · 办理程度核对](条文补录2501.lean#L117) · [第 13 条 · 分句条件义务](条文补录601.lean#L92) · [第 14 条 · 义务](行为规范001.lean#L267) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 16 条 · 直接负责事项](条文补录801.lean#L116) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 19 条 · 义务](行为规范001.lean#L271) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 21 条 · 鼓励事项](条文补录1501.lean#L208) · [第 22 条 · 并列三项任务](条文补录1101.lean#L182) · [第 23 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 24 条 · 罚款区间](数值规则.lean#L104) · [第 25 条 · 罚款区间](条文补录001.lean#L440) · [第 26 条 · 责任转致核对](条文补录3301.lean#L68) · [第 27 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 28 条 · 何时开始施行](条文补录001.lean#L453) |
| [宜宾市电动自行车管理条例](原文/宜宾市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475060ea023e) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列两项任务](条文补录1101.lean#L195) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 统筹推进职责核对](条文补录2801.lean#L104) · [第 6 条 · 加强工作](条文补录1701.lean#L64) · [第 7 条 · 社会公开](条文补录1201.lean#L143) · [第 8 条 · 标准规范核对](条文补录1401.lean#L52) · [第 9 条 · 分项义务](条文补录301.lean#L160) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 11 条 · 逐项禁令核对](条文补录4301.lean#L92) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 13 条 · 鼓励事项](条文补录1501.lean#L222) · [第 14 条 · 并列义务](条文补录401.lean#L249) · [第 15 条 · 日数余量](条文补录001.lean#L466) · [第 16 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 17 条 · 年满周岁](条文补录101.lean#L61) · [第 18 条 · 禁止行为](条文补录001.lean#L482) · [第 19 条 · 分项义务](条文补录301.lean#L180) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 21 条 · 鼓励事项](条文补录1501.lean#L236) · [第 22 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 23 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 24 条 · 禁止行为](条文补录001.lean#L500) · [第 25 条 · 分句条件义务](条文补录601.lean#L105) · [第 26 条 · 义务](行为规范001.lean#L278) · [第 27 条 · 法律法规转致](条文补录1001.lean#L78) · [第 28 条 · 罚款区间](条文补录001.lean#L517) · [第 29 条 · 罚款区间](条文补录001.lean#L530) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 31 条 · 罚款区间](条文补录001.lean#L543) · [第 32 条 · 罚款区间](条文补录001.lean#L556) · [33](施行日期.lean#L1) |
| [宜宾市茶文化保护条例](原文/宜宾市茶文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95) | 27 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 3 条 · 鼓励事项](条文补录1501.lean#L348) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L362) · [第 7 条 · 按项核对列明范围](条文补录9301.lean#L63) · [第 8 条 · 义务](行为规范001.lean#L320) · [第 9 条 · 义务](行为规范001.lean#L324) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 11 条 · 及时办理](条文补录1201.lean#L169) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 13 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L328) · [第 15 条 · 义务](行为规范001.lean#L332) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 17 条 · 层级履行核对](条文补录4701.lean#L118) · [第 18 条 · 主体许可行为](条文补录901.lean#L77) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 20 条 · 并列两项任务](条文补录1101.lean#L208) · [第 21 条 · 并列两项任务](条文补录1101.lean#L221) · [第 22 条 · 会同办理](条文补录1201.lean#L182) · [第 23 条 · 并列两项任务](条文补录1101.lean#L234) · [第 24 条 · 并列三项任务](条文补录1101.lean#L247) · [第 25 条 · 会同办理](条文补录1201.lean#L195) · [第 26 条 · 法律法规转致](条文补录1001.lean#L117) · [第 27 条 · 何时开始施行](条文补录001.lean#L603) |
| [宜宾市违法建设治理条例](原文/宜宾市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191defb54091d95) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 义务](行为规范001.lean#L434) · [第 7 条 · 办理程度核对](条文补录2501.lean#L130) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 9 条 · 规划方案核对](条文补录1401.lean#L91) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 11 条 · 条件禁止](条文补录401.lean#L301) · [第 12 条 · 条件禁止](条文补录401.lean#L314) · [第 13 条 · 鼓励事项](条文补录1501.lean#L390) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 16 条 · 适用语境与行使权利](条文补录13801.lean#L28) · [第 17 条 · 义务](行为规范001.lean#L438) · [第 18 条 · 立即办理](条文补录1201.lean#L234) · [第 19 条 · 列举情形之一](条文补录301.lean#L303) · [第 20 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 21 条 · 条件义务](条文补录401.lean#L327) · [第 22 条 · 数量下限](条文补录101.lean#L89) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 24 条 · 义务](行为规范001.lean#L442) · [第 25 条 · 义务](行为规范001.lean#L446) · [第 26 条 · 义务](行为规范001.lean#L450) · [第 27 条 · 层级履行核对](条文补录4701.lean#L133) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 29 条 · 罚款区间](数值规则.lean#L143) · [第 30 条 · 任一情形](条文补录001.lean#L632) · [第 31 条 · 法律法规转致](条文补录1001.lean#L130) · [第 32 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [第 33 条 · 何时开始施行](条文补录001.lean#L650) |
