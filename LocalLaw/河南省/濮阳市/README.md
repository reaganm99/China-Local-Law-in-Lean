# 濮阳市地方性法规

[返回河南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 18 件**　共归档 18 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 644 / 644 个可计条号，其中 626 条涉及具体规则，另有 18 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [濮阳市不可降解塑料制品管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三条　禁止、限制不可降解一次性塑料制品工作遵循源头管控、综合治理、多元参与、有序推进的原则。

[第 3 条 · 源头管控与综合治理原则 · 查看 Lean 形式化](濮阳市不可降解塑料制品管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 源头管控与综合治理原则。禁止、限制相关塑料制品的工作遵循源头管控及综合治理原则。 -/
def plasticControlPrinciples (sourceControlled comprehensivelyManaged : Bool) : Bool :=
  sourceControlled && comprehensivelyManaged

theorem plasticControlPrinciplesRequiresBoth (sourceControlled comprehensivelyManaged : Bool) :
    plasticControlPrinciples sourceControlled comprehensivelyManaged = true ↔ sourceControlled = true ∧ comprehensivelyManaged = true := by
  cases sourceControlled <;> cases comprehensivelyManaged <;> decide

example : plasticControlPrinciples true true = true := by decide
example : plasticControlPrinciples true false = false := by decide
```

</details>

> 第八条　商场、超市、药店、书店、集贸市场等场所以及餐饮、旅游、住宿、快递等行业应当按照禁限目录的规定，依法禁止、限制销售、使用不可降解一次性塑料制品。

[第 8 条 · 禁限目录所覆盖的销售及使用行为 · 查看 Lean 形式化](濮阳市不可降解塑料制品管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁限目录所覆盖的销售及使用行为。所列场所和行业依法按禁限目录禁止或限制销售、使用相关制品。 -/
def directoryControlledConduct (coveredSale coveredUse : Bool) : Bool :=
  coveredSale || coveredUse

theorem directoryControlledConductIffEither (coveredSale coveredUse : Bool) :
    directoryControlledConduct coveredSale coveredUse = true ↔ coveredSale = true ∨ coveredUse = true := by
  cases coveredSale <;> cases coveredUse <;> decide

example : directoryControlledConduct false true = true := by decide
example : directoryControlledConduct false false = false := by decide
```

</details>

> 第十三条　鼓励全生物降解塑料制品生产企业向符合条件的认证机构申请全生物降解塑料产品认证。
> 企业应当在其生产的全生物降解塑料制品显著位置印制全生物降解塑料标识。

[第 13 条 · 企业制品标识的内容及位置 · 查看 Lean 形式化](濮阳市不可降解塑料制品管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业制品标识的内容及位置。企业须在其生产的全生物降解塑料制品显著位置印制全生物降解塑料标识。 -/
def plasticMarkingRequirements (correctMarkPrinted markPlacedProminently : Bool) : Bool :=
  correctMarkPrinted && markPlacedProminently

theorem plasticMarkingRequirementsRequiresBoth (correctMarkPrinted markPlacedProminently : Bool) :
    plasticMarkingRequirements correctMarkPrinted markPlacedProminently = true ↔ correctMarkPrinted = true ∧ markPlacedProminently = true := by
  cases correctMarkPrinted <;> cases markPlacedProminently <;> decide

example : plasticMarkingRequirements true true = true := by decide
example : plasticMarkingRequirements true false = false := by decide
```

</details>

### [濮阳市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290)

索引公布日 2023-08-17，施行日 2024-01-01。

> 第三十八条　濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区管委会根据市人民政府的授权，依照本条例做好本辖区内中小学校、幼儿园规划建设的相关工作。

[第 38 条 · 中小学校、幼儿园规划建设的授权和地域 · 查看 Lean 形式化](濮阳市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小学校、幼儿园规划建设的授权和地域。三个列名管委会依照本条例，在市人民政府授权及本辖区范围内开展相关工作。 -/
inductive AreaCommittee where
  | economicDevelopment | puyangIndustrialPark | urbanRuralIntegration | other

def handlesSchoolPlanning (committee : AreaCommittee) (cityAuthorized ownArea : Bool) : Bool :=
  let named := match committee with
    | .economicDevelopment | .puyangIndustrialPark | .urbanRuralIntegration => true
    | .other => false
  cityAuthorized && ownArea && named

theorem noDutyWithoutMunicipalAuthorization (committee : AreaCommittee) (ownArea : Bool) :
    handlesSchoolPlanning committee false ownArea = false := by
  simp [handlesSchoolPlanning]

example : handlesSchoolPlanning .urbanRuralIntegration true true = true := by decide
example : handlesSchoolPlanning .puyangIndustrialPark true false = false := by decide
example : handlesSchoolPlanning .other true true = false := by decide
```

</details>

### [濮阳市停车管理服务条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b)

索引公布日 2025-04-22，施行日 2025-07-01。

> 第二条　本市城区的停车设施规划与建设、停车管理与服务等活动，适用本条例。
> 本条例所称城区，是指本市除各县行政辖区以外实行城市化管理的区域。
> 公共交通、道路客货运输、危险品运输和工程运输等专用车辆的停车规划、建设、管理等活动，按照有关法律、法规执行。
> 本条例未作规定的，适用有关法律、法规规定。

[第 2 条 · 城区普通停车活动的适用范围 · 查看 Lean 形式化](濮阳市停车管理服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城区普通停车活动的适用范围。本市城区停车设施规划与建设、停车管理与服务活动适用条例。 -/
def urbanParkingScope (inCityUrbanArea coveredOrdinaryParkingActivity : Bool) : Bool :=
  inCityUrbanArea && coveredOrdinaryParkingActivity

theorem urbanParkingScopeRequiresBoth (inCityUrbanArea coveredOrdinaryParkingActivity : Bool) :
    urbanParkingScope inCityUrbanArea coveredOrdinaryParkingActivity = true ↔ inCityUrbanArea = true ∧ coveredOrdinaryParkingActivity = true := by
  cases inCityUrbanArea <;> cases coveredOrdinaryParkingActivity <;> decide

example : urbanParkingScope true true = true := by decide
example : urbanParkingScope true false = false := by decide
```

</details>

> 第四条　本市停车管理服务工作坚持政府主导、统筹规划、共治共享、社会参与、高效便民的原则。

[第 4 条 · 停车管理服务的政府主导与统筹规划原则 · 查看 Lean 形式化](濮阳市停车管理服务条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车管理服务的政府主导与统筹规划原则。停车管理服务坚持政府主导和统筹规划。 -/
def parkingPlanningPrinciples (governmentLed planningCoordinated : Bool) : Bool :=
  governmentLed && planningCoordinated

theorem parkingPlanningPrinciplesRequiresBoth (governmentLed planningCoordinated : Bool) :
    parkingPlanningPrinciples governmentLed planningCoordinated = true ↔ governmentLed = true ∧ planningCoordinated = true := by
  cases governmentLed <;> cases planningCoordinated <;> decide

example : parkingPlanningPrinciples true true = true := by decide
example : parkingPlanningPrinciples true false = false := by decide
```

</details>

> 第十九条　下列区域和路段禁止设置道路停车泊位：
> （一）市区主次干道机动车道内，以及交通流量大的市区微循环道路；
> （二）消防通道、医疗救护通道、无障碍设施和大型公共建筑附近的疏散通道；
> （三）设有市政道路设施及其配套设施的检查井、雨水口、阀门井等附属设施；
> （四）已建成能够提供充足停车位的停车场服务半径三百米以内；
> （五）道路交叉口、学校和幼儿园出入口、公共交通站点两侧五十米范围内；
> （六）法律、法规规定的其他不得设置道路停车泊位的区域和路段。

[第 19 条 · 第四项充足停车场服务半径禁设规则 · 查看 Lean 形式化](濮阳市停车管理服务条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项充足停车场服务半径禁设规则。充足停车场服务半径三百米以内禁止设置道路停车泊位。 -/
def prohibitedNearSufficientLot (builtAndSufficient : Bool) (distanceMetres : Nat) : Bool :=
  builtAndSufficient && decide (distanceMetres ≤ 300)

theorem parkingCapacityRadiusIncludesBoundary (builtAndSufficient : Bool) :
    prohibitedNearSufficientLot builtAndSufficient 300 = builtAndSufficient := by
  cases builtAndSufficient <;> decide

example : prohibitedNearSufficientLot true 300 = true := by decide
example : prohibitedNearSufficientLot true 301 = false := by decide
```

</details>

> 第二十四条　实行政府定价、政府指导价收费管理的停车设施免费停车时间不得少于一个小时。医院、景区、公共文化活动场所等配建的停车场免费停车时间不得少于两个小时。
> 执行任务的军车、警车、消防车、救护车、应急救援车、工程抢险车等实行免费停放。

[第 24 条 · 政府定价、政府指导价的一般免费时长及所列配建停车场的免费时长 · 查看 Lean 形式化](濮阳市停车管理服务条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府定价、政府指导价的一般免费时长及所列配建停车场的免费时长。普通定价分支免费至少六十分钟，所列配建场免费至少一百二十分钟。 -/
def freeParkingMinimumMet (listedAffiliatedLot : Bool) (freeMinutes : Nat) : Bool :=
  decide ((if listedAffiliatedLot then 120 else 60) ≤ freeMinutes)

theorem affiliatedFreeParkingAtBoundary :
    freeParkingMinimumMet true 120 = true := by decide

example : freeParkingMinimumMet true 119 = false := by decide
example : freeParkingMinimumMet false 60 = true := by decide
```

</details>

> 第二十五条　机动车停放供需矛盾突出的住宅区，其周边道路具备夜间、法定节假日等时段性停车条件的，公安机关可以设置路内免费临时停车路段，并在显著位置公示停放时段、停放范围、违法停放处理等内容。
> 因紧急情况或者举办大型活动，公安机关应当制定道路机动车临时停放保障方案，可以根据停车需求状况在非繁忙路段设置适当的免费临时停车区。
> 公安机关可以根据道路交通状况，在大中型商超、农贸市场、旅游景点、车站、学校、幼儿园、医院等人员集中区域的周边道路设置临时停靠区，并明示临时停靠时间。

[第 25 条 · 首款住宅区周边道路免费临时停车授权的事实条件 · 查看 Lean 形式化](濮阳市停车管理服务条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款住宅区周边道路免费临时停车授权的事实条件。住宅区停车供需矛盾突出，且周边道路具备时段停车条件的，公安机关可以设置路内免费临时停车路段。 -/
def residentialTemporaryParkingConditions (markedResidentialParkingShortage roadSupportsTimedParking : Bool) : Bool :=
  markedResidentialParkingShortage && roadSupportsTimedParking

theorem residentialTemporaryParkingConditionsRequiresBoth (markedResidentialParkingShortage roadSupportsTimedParking : Bool) :
    residentialTemporaryParkingConditions markedResidentialParkingShortage roadSupportsTimedParking = true ↔ markedResidentialParkingShortage = true ∧ roadSupportsTimedParking = true := by
  cases markedResidentialParkingShortage <;> cases roadSupportsTimedParking <;> decide

example : residentialTemporaryParkingConditions true true = true := by decide
example : residentialTemporaryParkingConditions true false = false := by decide
```

</details>

> 第三十七条　违反本条例第二十一条规定未向公安机关备案的、第二十八条第四项规定未接入全市智慧停车管理服务系统的，由公安机关责令限期改正；逾期不改正的，处五千元罚款。

[第 37 条 · 两项所列违法行为逾期不改正的罚款 · 查看 Lean 形式化](濮阳市停车管理服务条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两项所列违法行为逾期不改正的罚款。未按规定备案或未接入系统，经责令限期改正后逾期不改正，处五千元罚款。 -/
def parkingFine (filingMissing systemConnectionMissing uncorrectedAfterDeadline : Bool) : Nat :=
  if (filingMissing || systemConnectionMissing) && uncorrectedAfterDeadline then 5000 else 0

theorem parkingFineRequiresListedViolationAndOverdue (filingMissing systemConnectionMissing uncorrectedAfterDeadline : Bool) :
    parkingFine filingMissing systemConnectionMissing uncorrectedAfterDeadline = 5000 ↔
      (filingMissing = true ∨ systemConnectionMissing = true) ∧ uncorrectedAfterDeadline = true := by
  cases filingMissing <;> cases systemConnectionMissing <;> cases uncorrectedAfterDeadline <;> decide

example : parkingFine false true true = 5000 := by decide
example : parkingFine true false false = 0 := by decide
```

</details>

### [濮阳市卫河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第一条　为了加强卫河流域生态环境保护，合理利用水资源，防御、减轻洪涝灾害，保护传承大运河文化，推动高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国文物保护法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的生态环境保护和水资源利用 · 查看 Lean 形式化](濮阳市卫河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的生态环境保护和水资源利用。条例以保护卫河流域生态环境和合理利用水资源为目的之一部分。 -/
def ecologicalWaterPurposes (protectsWatershed usesWaterReasonably : Bool) : Bool :=
  protectsWatershed && usesWaterReasonably

theorem ecologicalWaterPurposesRequiresBoth (protectsWatershed usesWaterReasonably : Bool) :
    ecologicalWaterPurposes protectsWatershed usesWaterReasonably = true ↔ protectsWatershed = true ∧ usesWaterReasonably = true := by
  cases protectsWatershed <;> cases usesWaterReasonably <;> decide

example : ecologicalWaterPurposes true true = true := by decide
example : ecologicalWaterPurposes true false = false := by decide
```

</details>

> 第十九条　市、卫河流域县人民政府、卫河河务部门应当制定本行政区域的突发生态环境事件应急预案并按照规定备案。
> 可能发生水污染事故的企业事业单位，应当制定有关水污染事故的应急预案，并定期进行演练。
> 生产、经营、储存、运输危险化学品的企业事业单位，应当采取必要措施，防止在处理安全生产事故过程中产生的可能严重污染水体的消防废物直接排入卫河干流及其支流。

[第 19 条 · 首款所列机关的预案程序 · 查看 Lean 形式化](濮阳市卫河保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款所列机关的预案程序。市、卫河流域县人民政府、卫河河务部门应制定本行政区域突发生态环境事件应急预案并依规备案。 -/
def agencyPlanProcedure (localPlanFormulated filedAsRequired : Bool) : Bool :=
  localPlanFormulated && filedAsRequired

theorem agencyPlanProcedureRequiresBoth (localPlanFormulated filedAsRequired : Bool) :
    agencyPlanProcedure localPlanFormulated filedAsRequired = true ↔ localPlanFormulated = true ∧ filedAsRequired = true := by
  cases localPlanFormulated <;> cases filedAsRequired <;> decide

example : agencyPlanProcedure true true = true := by decide
example : agencyPlanProcedure true false = false := by decide
```

</details>

> 第三十三条　市人民政府应当与焦作市、新乡市、鹤壁市、安阳市人民政府在省人民政府领导下，会同海河水利委员会及其所属管理机构共同建立卫河流域汛情险情通报机制，加强汛期监测预报预警、跨区域预报预警信息共享，实现上下游之间、海河水利委员会及其所属管理机构与地方人民政府之间及时互相通报汛情险情信息。

[第 33 条 · 跨区域协作中的通报机制和预警共享 · 查看 Lean 形式化](濮阳市卫河保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区域协作中的通报机制和预警共享。市政府依本条指定协作安排共同建立汛情险情通报机制，并加强跨区域预报预警信息共享。 -/
def floodNotificationCoordination (mechanismJointlyEstablished crossRegionWarningSharingStrengthened : Bool) : Bool :=
  mechanismJointlyEstablished && crossRegionWarningSharingStrengthened

theorem floodNotificationCoordinationRequiresBoth (mechanismJointlyEstablished crossRegionWarningSharingStrengthened : Bool) :
    floodNotificationCoordination mechanismJointlyEstablished crossRegionWarningSharingStrengthened = true ↔ mechanismJointlyEstablished = true ∧ crossRegionWarningSharingStrengthened = true := by
  cases mechanismJointlyEstablished <;> cases crossRegionWarningSharingStrengthened <;> decide

example : floodNotificationCoordination true true = true := by decide
example : floodNotificationCoordination true false = false := by decide
```

</details>

### [濮阳市危险化学品运输车辆安全管理规定](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4)

索引公布日 2025-08-18，施行日 2025-10-01。

> 第一条　为了加强危险化学品运输车辆安全管理，规范危险化学品运输行为，保障人民群众生命财产安全，保护环境，根据《中华人民共和国道路运输条例》、《危险化学品安全管理条例》、《河南省道路运输条例》等有关法律、法规，结合本市实际，制定本规定。

[第 1 条 · 立法目的中的公众保护和环境保护 · 查看 Lean 形式化](濮阳市危险化学品运输车辆安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的公众保护和环境保护。保障人民群众生命财产安全、保护环境属于立法目的。 -/
def publicEnvironmentPurposes (protectsLivesAndProperty protectsEnvironment : Bool) : Bool :=
  protectsLivesAndProperty && protectsEnvironment

theorem publicEnvironmentPurposesRequiresBoth (protectsLivesAndProperty protectsEnvironment : Bool) :
    publicEnvironmentPurposes protectsLivesAndProperty protectsEnvironment = true ↔ protectsLivesAndProperty = true ∧ protectsEnvironment = true := by
  cases protectsLivesAndProperty <;> cases protectsEnvironment <;> decide

example : publicEnvironmentPurposes true true = true := by decide
example : publicEnvironmentPurposes true false = false := by decide
```

</details>

> 第二条　本市行政区域内危险化学品运输车辆在运输、装卸、停放、清洗等相关作业活动中的安全监督管理，适用本规定。
> 本规定所称危险化学品，是指具有毒害、腐蚀、爆炸、燃烧、助燃等性质，对人体、设施、环境具有危害的剧毒化学品和其他化学品，具体范围依照国务院有关部门依法确定并公布的目录执行。
> 本规定所称危险化学品运输车辆，是指满足特定技术条件和要求，从事危险化学品运输的载货汽车。
> 法律、法规对危险化学品运输车辆另有规定的，从其规定。

[第 2 条 · 首款的地域及监管事项 · 查看 Lean 形式化](濮阳市危险化学品运输车辆安全管理规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款的地域及监管事项。本市行政区域内涉及规定所列车辆相关作业的安全监督管理适用本规定。 -/
def localSupervisionScope (withinCity supervisesCoveredOperations : Bool) : Bool :=
  withinCity && supervisesCoveredOperations

theorem localSupervisionScopeRequiresBoth (withinCity supervisesCoveredOperations : Bool) :
    localSupervisionScope withinCity supervisesCoveredOperations = true ↔ withinCity = true ∧ supervisesCoveredOperations = true := by
  cases withinCity <;> cases supervisesCoveredOperations <;> decide

example : localSupervisionScope true true = true := by decide
example : localSupervisionScope true false = false := by decide
```

</details>

> 第五条　从事危险化学品运输的企业或者单位应当具备法律、法规等规定的条件，依法取得危险货物道路运输许可，并符合下列要求：
> （一）具有符合国家标准和要求，并经检验合格的危险化学品运输车辆及设备，确保车载卫星定位装置和智能视频监控报警装置正常运行；
> （二）具备满足管理需求的办公场所和符合国家、行业、地方标准等要求的停车场地；
> （三）配备与运输的危险化学品性质相适应的安全防护、应急救援、环境保护和消防设施设备；
> （四）足额配备具有从业资格的驾驶人员、装卸管理人员和押运人员，以及经过岗前培训并且考试合格的专职安全管理人员和专职动态监控人员，对从业人员和安全管理人员进行经常性安全教育、法制教育和定期岗位技术培训；
> （五）强化和落实安全生产主体责任，建立健全全员安全生产责任制和安全生产规章制度，制定危险化学品事故应急救援预案，并定期组织演练；
> （六）按照国家有关规定维护、检测、使用和管理危险化学品运输车辆，确保车辆技术状况良好；
> （七）法律、法规规定的其他要求。

[第 5 条 · 首句的经营准入前提 · 查看 Lean 形式化](濮阳市危险化学品运输车辆安全管理规定.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句的经营准入前提。有关企业或单位须具备法律法规等规定条件并依法取得危险货物道路运输许可。 -/
def carrierEntryPrerequisites (meetsLegalConditions hasLawfulLicense : Bool) : Bool :=
  meetsLegalConditions && hasLawfulLicense

theorem carrierEntryPrerequisitesRequiresBoth (meetsLegalConditions hasLawfulLicense : Bool) :
    carrierEntryPrerequisites meetsLegalConditions hasLawfulLicense = true ↔ meetsLegalConditions = true ∧ hasLawfulLicense = true := by
  cases meetsLegalConditions <;> cases hasLawfulLicense <;> decide

example : carrierEntryPrerequisites true true = true := by decide
example : carrierEntryPrerequisites true false = false := by decide
```

</details>

> 第七条　危险化学品运输过程中，驾驶人员应当确保罐式车辆罐体、可移动罐柜、罐式集装箱的关闭装置处于关闭状态，遵守道路交通安全法律、法规规定，按照指定的行车时间和路线运输危险化学品，不得超速驾驶、疲劳驾驶。
> 押运人员应当对危险化学品运输进行全程监管。
> 驾驶人员、押运人员应当确保车辆卫星定位、智能视频监控报警等动态监控装置正常运行，运输全程通讯畅通。
> 驾驶人员、押运人员不得非法卸载、分装或者并车装载所运输危险化学品。
> 装卸管理人员应当按照安全作业规程对危险化学品运输作业进行现场监督，确保装卸安全。

[第 7 条 · 装卸管理人员的监督职责 · 查看 Lean 形式化](濮阳市危险化学品运输车辆安全管理规定.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 装卸管理人员的监督职责。装卸管理人员应按照安全作业规程进行现场监督。 -/
def handlingManagerOversight (onSiteOversight followsSafetyProcedures : Bool) : Bool :=
  onSiteOversight && followsSafetyProcedures

theorem handlingManagerOversightRequiresBoth (onSiteOversight followsSafetyProcedures : Bool) :
    handlingManagerOversight onSiteOversight followsSafetyProcedures = true ↔ onSiteOversight = true ∧ followsSafetyProcedures = true := by
  cases onSiteOversight <;> cases followsSafetyProcedures <;> decide

example : handlingManagerOversight true true = true := by decide
example : handlingManagerOversight true false = false := by decide
```

</details>

> 第八条　危险化学品运输车辆应当符合国家标准的安全技术条件，并按照国家规定定期进行安全技术检验。罐式车辆的罐体、可移动罐柜、罐式集装箱应当由具备资质的检验检测机构进行安全性能和核定容积检验。
> 危险化学品运输车辆应当专车专用，不得使用运输有毒、感染性、腐蚀性危险化学品的车辆运输普通货物。
> 禁止使用报废的、擅自改装的、检测不合格的、车辆技术等级达不到一级的和其他不符合国家规定的车辆从事危险化学品运输。

[第 8 条 · 首款的车辆检验行政要求 · 查看 Lean 形式化](濮阳市危险化学品运输车辆安全管理规定.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款的车辆检验行政要求。车辆须符合国家标准的安全技术条件，且依国家规定定期接受安全技术检验。 -/
def vehicleInspectionRequirements (meetsNationalSafetyStandards periodicInspectionsAsRequired : Bool) : Bool :=
  meetsNationalSafetyStandards && periodicInspectionsAsRequired

theorem vehicleInspectionRequirementsRequiresBoth (meetsNationalSafetyStandards periodicInspectionsAsRequired : Bool) :
    vehicleInspectionRequirements meetsNationalSafetyStandards periodicInspectionsAsRequired = true ↔ meetsNationalSafetyStandards = true ∧ periodicInspectionsAsRequired = true := by
  cases meetsNationalSafetyStandards <;> cases periodicInspectionsAsRequired <;> decide

example : vehicleInspectionRequirements true true = true := by decide
example : vehicleInspectionRequirements true false = false := by decide
```

</details>

> 第九条　危险化学品运输车辆应当悬挂或者喷涂符合国家标准的警示标志，随车携带与所载运介质相匹配的安全防护用品、应急救援器材和道路运输安全卡。

[第 9 条 · 警示标志与随车安全卡 · 查看 Lean 形式化](濮阳市危险化学品运输车辆安全管理规定.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标志与随车安全卡。应悬挂或者喷涂符合国家标准的警示标志，并随车携带道路运输安全卡。 -/
def markingAndCardRequirements (hasStandardWarningMark carriesRoadSafetyCard : Bool) : Bool :=
  hasStandardWarningMark && carriesRoadSafetyCard

theorem markingAndCardRequirementsRequiresBoth (hasStandardWarningMark carriesRoadSafetyCard : Bool) :
    markingAndCardRequirements hasStandardWarningMark carriesRoadSafetyCard = true ↔ hasStandardWarningMark = true ∧ carriesRoadSafetyCard = true := by
  cases hasStandardWarningMark <;> cases carriesRoadSafetyCard <;> decide

example : markingAndCardRequirements true true = true := by decide
example : markingAndCardRequirements true false = false := by decide
```

</details>

> 第十条　危险化学品装货人应当在充装或者装载前查验以下事项，不符合要求的，不得充装或者装载：
> （一）车辆是否具有有效行驶证和道路运输证，充装或者装载剧毒化学品的是否具有公安机关核发的剧毒化学品道路运输通行证；
> （二）驾驶人员、押运人员是否具有有效资质证件；
> （三）运输车辆、罐式车辆罐体、可移动罐柜、罐式集装箱是否在检验合格有效期内；
> （四）所充装或者装载的危险化学品是否与运单载明的事项相一致；
> （五）是否按照运输车辆的核定载质量装载危险化学品；
> （六）所充装的危险化学品是否在罐式车辆罐体的适装介质列表范围内，或者满足可移动罐柜导则、罐式集装箱适用代码的要求；
> （七）法律、法规规定的其他要求。
> 收货人应当及时收货，并按照安全操作规程进行卸货作业。

[第 10 条 · 充装或装载前的人员资质查验 · 查看 Lean 形式化](濮阳市危险化学品运输车辆安全管理规定.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 充装或装载前的人员资质查验。装货人须在充装或装载前查验驾驶人员和押运人员资质证件是否有效。 -/
def personnelCredentialCheck (validDriverCredential validEscortCredential : Bool) : Bool :=
  validDriverCredential && validEscortCredential

theorem personnelCredentialCheckRequiresBoth (validDriverCredential validEscortCredential : Bool) :
    personnelCredentialCheck validDriverCredential validEscortCredential = true ↔ validDriverCredential = true ∧ validEscortCredential = true := by
  cases validDriverCredential <;> cases validEscortCredential <;> decide

example : personnelCredentialCheck true true = true := by decide
example : personnelCredentialCheck true false = false := by decide
```

</details>

> 第十一条　危险化学品运输企业或者单位应当到具有污染物处理能力的机构对罐式车辆罐体、可移动罐柜、罐式集装箱进行清洗（置换）作业。废气、污水等污染物应当集中收集，消除污染，不得随意排放，污染环境。
> 鼓励有条件的危险化学品运输企业或者单位建设具有污染物处理能力的清洗场所，并对社会开放。

[第 11 条 · 污染物集中管理 · 查看 Lean 形式化](濮阳市危险化学品运输车辆安全管理规定.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染物集中管理。废气污水等污染物应集中收集并消除污染。 -/
def pollutionCollectionRequirements (pollutantsCollectedCentrally pollutionEliminated : Bool) : Bool :=
  pollutantsCollectedCentrally && pollutionEliminated

theorem pollutionCollectionRequirementsRequiresBoth (pollutantsCollectedCentrally pollutionEliminated : Bool) :
    pollutionCollectionRequirements pollutantsCollectedCentrally pollutionEliminated = true ↔ pollutantsCollectedCentrally = true ∧ pollutionEliminated = true := by
  cases pollutantsCollectedCentrally <;> cases pollutionEliminated <;> decide

example : pollutionCollectionRequirements true true = true := by decide
example : pollutionCollectionRequirements true false = false := by decide
```

</details>

> 第十二条　危险化学品运输企业或者单位应当按照国家有关机动车强制报废标准规定，为达到报废标准的危险化学品运输车辆及时到相关部门办理报废和注销营运手续。未办理报废手续但是申报注销营运手续的由交通运输主管部门通报公安机关依法处理。

[第 12 条 · 申报注销时的部门通报 · 查看 Lean 形式化](濮阳市危险化学品运输车辆安全管理规定.lean#L156)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申报注销时的部门通报。在条文所指车辆未办报废手续但已申报注销营运手续时，交通运输主管部门通报公安机关。 -/
def notifyPoliceOfDeregistration (scrappingFormalitiesPending deregistrationRequested : Bool) : Bool :=
  scrappingFormalitiesPending && deregistrationRequested

theorem notifyPoliceOfDeregistrationRequiresBoth (scrappingFormalitiesPending deregistrationRequested : Bool) :
    notifyPoliceOfDeregistration scrappingFormalitiesPending deregistrationRequested = true ↔ scrappingFormalitiesPending = true ∧ deregistrationRequested = true := by
  cases scrappingFormalitiesPending <;> cases deregistrationRequested <;> decide

example : notifyPoliceOfDeregistration true true = true := by decide
example : notifyPoliceOfDeregistration true false = false := by decide
```

</details>

> 第十四条　县、区人民政府应当在化工产业园区设置危险化学品运输车辆专用公共停车场或者临时停放点，并配备相应应急救援、处置等设施设备。
> 市、县、区人民政府应当结合危险化学品产业发展需求，统筹规划危险化学品运输综合停车站（场），引导社会资本投资建设，推动危险化学品运输车辆管理集约化、规范化、智能化。
> 鼓励企业共建共享集办公、停放、维修、清洗等服务于一体的危险化学品运输综合停车站（场），促进行业高质量发展。

[第 14 条 · 化工产业园区的停放设施选项 · 查看 Lean 形式化](濮阳市危险化学品运输车辆安全管理规定.lean#L171)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 化工产业园区的停放设施选项。县、区政府须在化工产业园区设置专用公共停车场或临时停放点。 -/
def parkParkingSiteOption (dedicatedPublicParking temporaryStoppingSite : Bool) : Bool :=
  dedicatedPublicParking || temporaryStoppingSite

theorem parkParkingSiteOptionIffEither (dedicatedPublicParking temporaryStoppingSite : Bool) :
    parkParkingSiteOption dedicatedPublicParking temporaryStoppingSite = true ↔ dedicatedPublicParking = true ∨ temporaryStoppingSite = true := by
  cases dedicatedPublicParking <;> cases temporaryStoppingSite <;> decide

example : parkParkingSiteOption false true = true := by decide
example : parkParkingSiteOption false false = false := by decide
```

</details>

> 第十八条　交通运输、公安、市场监管和应急管理等负有危险化学品运输车辆监管职责的部门应当建立协同监管机制，加强协作，共享信息，实施证据互认，根据需要开展联合执法。

[第 18 条 · 负有监管职责部门之间的协作事项 · 查看 Lean 形式化](濮阳市危险化学品运输车辆安全管理规定.lean#L188)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 负有监管职责部门之间的协作事项。部门应共享信息并实施证据互认。 -/
def regulatoryCooperationRequirements (sharesInformation recognizesEvidenceMutually : Bool) : Bool :=
  sharesInformation && recognizesEvidenceMutually

theorem regulatoryCooperationRequirementsRequiresBoth (sharesInformation recognizesEvidenceMutually : Bool) :
    regulatoryCooperationRequirements sharesInformation recognizesEvidenceMutually = true ↔ sharesInformation = true ∧ recognizesEvidenceMutually = true := by
  cases sharesInformation <;> cases recognizesEvidenceMutually <;> decide

example : regulatoryCooperationRequirements true true = true := by decide
example : regulatoryCooperationRequirements true false = false := by decide
```

</details>

> 第十九条　在危险化学品运输过程中发生燃烧、爆炸、污染、中毒或者被盗、被抢、丢失、流散、泄漏等事故的，驾驶人员、押运人员应当立即根据应急预案和《道路运输危险货物安全卡》的要求采取应急处置措施，并向事故发生地公安、交通运输主管部门和本运输企业或者单位报告。运输企业或者单位接到事故报告后，应当按照本单位危险化学品应急预案组织救援，并向事故发生地应急管理部门和生态环境、卫生健康主管部门报告。
> 事故所在地县、区人民政府应当立即组织应急管理、生态环境、公安、交通运输、卫生健康、消防救援等有关部门和机构，按照本区域危险化学品运输事故应急救援预案组织实施救援，采取必要的应急处置措施，减少事故损失，防止事故蔓延、扩大，不得拖延、推诿。

[第 19 条 · 企业或单位接报后的对外报告对象 · 查看 Lean 形式化](濮阳市危险化学品运输车辆安全管理规定.lean#L203)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业或单位接报后的对外报告对象。企业或单位接报后应向事发地应急管理部门及生态环境、卫生健康主管部门报告。 -/
def carrierExternalReports (reportedToLocalEmergencyDepartment reportedToLocalEnvironmentAndHealthDepartments : Bool) : Bool :=
  reportedToLocalEmergencyDepartment && reportedToLocalEnvironmentAndHealthDepartments

theorem carrierExternalReportsRequiresBoth (reportedToLocalEmergencyDepartment reportedToLocalEnvironmentAndHealthDepartments : Bool) :
    carrierExternalReports reportedToLocalEmergencyDepartment reportedToLocalEnvironmentAndHealthDepartments = true ↔ reportedToLocalEmergencyDepartment = true ∧ reportedToLocalEnvironmentAndHealthDepartments = true := by
  cases reportedToLocalEmergencyDepartment <;> cases reportedToLocalEnvironmentAndHealthDepartments <;> decide

example : carrierExternalReports true true = true := by decide
example : carrierExternalReports true false = false := by decide
```

</details>

### [濮阳市地方立法条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791)

按索引 2025-10-21 公布版本，2025-10-21 施行。

> 第四十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 47 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](濮阳市地方立法条例.lean#L13)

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

### [濮阳市城乡供水条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十八条　城乡供水设施的管理和维护责任以注册水表为界，注册水表用水端之前的供水设施由供水企业负责管理和维护，注册水表用水端之后的供水设施由用水户或者产权人负责管理和维护。

[第 18 条 · 注册水表用水端前后的管理维护主体 · 查看 Lean 形式化](濮阳市城乡供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 注册水表用水端前后的管理维护主体。用水端之前由供水企业负责，之后由用水户或者产权人负责。 -/
inductive SupplyParty where
  | supplier | waterUser | owner

def responsibleForSupplyFacility (beforeOutlet : Bool) (party : SupplyParty) : Bool :=
  match beforeOutlet, party with
  | true, .supplier => true
  | false, .waterUser => true
  | false, .owner => true
  | _, _ => false

theorem downstreamUserOrOwner :
    responsibleForSupplyFacility false .waterUser = true ∧
    responsibleForSupplyFacility false .owner = true := by decide

example : responsibleForSupplyFacility true .supplier = true := by decide
example : responsibleForSupplyFacility false .supplier = false := by decide
```

</details>

> 第四十一条　濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区管委会根据市人民政府的授权，依照本条例做好本辖区城乡供水监督管理工作。

[第 41 条 · 城乡供水监督管理的授权和地域 · 查看 Lean 形式化](濮阳市城乡供水条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡供水监督管理的授权和地域。三个列名管委会依照本条例，在市人民政府授权及本辖区范围内开展相关工作。 -/
inductive AreaCommittee where
  | economicDevelopment | puyangIndustrialPark | urbanRuralIntegration | other

def supervisesWaterSupply (committee : AreaCommittee) (cityAuthorized ownArea : Bool) : Bool :=
  let named := match committee with
    | .economicDevelopment | .puyangIndustrialPark | .urbanRuralIntegration => true
    | .other => false
  cityAuthorized && ownArea && named

theorem noDutyWithoutMunicipalAuthorization (committee : AreaCommittee) (ownArea : Bool) :
    supervisesWaterSupply committee false ownArea = false := by
  simp [supervisesWaterSupply]

example : supervisesWaterSupply .urbanRuralIntegration true true = true := by decide
example : supervisesWaterSupply .puyangIndustrialPark true false = false := by decide
example : supervisesWaterSupply .other true true = false := by decide
```

</details>

### [濮阳市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十六条　新建、改建、扩建耗煤项目实施煤炭消费减量或者等量替代，并将其作为项目节能审查的重要内容。

[第 16 条 · 新建、改建、扩建耗煤项目 · 查看 Lean 形式化](濮阳市大气污染防治条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、改建、扩建耗煤项目。须实施煤炭消费减量或等量替代，并将该替代作为项目节能审查的重要内容。 -/
inductive ProjectChange where
  | newConstruction
  | retrofit
  | expansion
  | other

def article16Applies (change : ProjectChange) (consumesCoal : Bool) : Bool :=
  match change with
  | .newConstruction | .retrofit | .expansion => consumesCoal
  | .other => false

def article16Satisfied (change : ProjectChange) (consumesCoal reducedReplacement
    equalReplacement importantReviewContent : Bool) : Bool :=
  !article16Applies change consumesCoal ||
    ((reducedReplacement || equalReplacement) && importantReviewContent)

theorem retrofitWithoutReplacementFails :
    article16Satisfied .retrofit true false false true = false := by decide

example : article16Satisfied .newConstruction true true false true = true := by decide
example : article16Satisfied .expansion true false true true = true := by decide
example : article16Satisfied .expansion true false true false = false := by decide
example : article16Satisfied .newConstruction false false false false = true := by decide
```

</details>

> 第二十四条　下列生产、使用含挥发性有机物的原辅材料和产品的活动，应当按照国家规定，在密闭空间、设备中进行并安装、使用污染防治设施，或者采取有效措施减少废气排放：
> （一）石化、煤化工等含挥发性有机物原料的生产；
> （二）燃油、溶剂的储存、运输和销售；
> （三）涂料、油墨、胶粘剂、农药等以挥发性有机物为原料的生产；
> （四）涂装、印刷、粘合、工业清洗等含挥发性有机物的产品使用；
> （五）其他生产、使用含挥发性有机物的原辅材料和产品的活动。

[第 24 条 · 涉挥发性有机物活动的行政合规条件 · 查看 Lean 形式化](濮阳市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉挥发性有机物活动的行政合规条件。将适用活动、规定的密闭配套措施和有效减排替代措施分别作为输入。 -/
def emissionControlCompliant (coveredActivity enclosed facilitiesInstalled facilitiesUsed effectiveAlternative : Bool) : Bool :=
  !coveredActivity || ((enclosed && facilitiesInstalled && facilitiesUsed) || effectiveAlternative)

theorem effectiveAlternativeSuffices (enclosed installed used : Bool) :
    emissionControlCompliant true enclosed installed used true = true := by
  cases enclosed <;> cases installed <;> cases used <;> rfl

example : emissionControlCompliant true true true true false = true := rfl
example : emissionControlCompliant true true true false false = false := rfl
```

</details>

> 第二十八条　任何单位和个人不得无证（照）或者证照不齐建设经营加油站（点），不得利用流动加油车等方式违法销售机动车燃油，不得销售假冒伪劣或者不符合国家标准的成品油。

[第 28 条 · 成品油建设经营及销售禁止条件 · 查看 Lean 形式化](濮阳市大气污染防治条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成品油建设经营及销售禁止条件。分别判断证照不齐的加油站建设经营、违法流动销售和不合格成品油销售。 -/
def fuelTradeProhibited (stationActivity completeLicenses unlawfulMobileSale sellsNoncompliantFuel : Bool) : Bool :=
  (stationActivity && !completeLicenses) || unlawfulMobileSale || sellsNoncompliantFuel

theorem completeLicensesDoNotPermitUnlawfulMobileSale (stationActivity sellsNoncompliantFuel : Bool) :
    fuelTradeProhibited stationActivity true true sellsNoncompliantFuel = true := by
  cases stationActivity <;> cases sellsNoncompliantFuel <;> rfl

example : fuelTradeProhibited true false false false = true := rfl
example : fuelTradeProhibited true true false false = false := rfl
```

</details>

### [濮阳市戚城遗址保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f)

索引公布日 2017-08-11，施行日 2018-01-01。

> 第三条　戚城遗址的保护贯彻保护为主、抢救第一、合理利用、加强管理的方针，确保遗址的真实性、完整性。

[第 3 条 · 遗址保护方针与目标 · 查看 Lean 形式化](濮阳市戚城遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗址保护方针与目标。按保护优先、及时抢救、合理利用、加强管理和真实性、完整性六项记录落实情况。 -/
def protectionRequirements (protectionFirst rescueFirst reasonableUse strongerManagement authenticity integrity : Bool) : Bool :=
  protectionFirst && rescueFirst && reasonableUse && strongerManagement && authenticity && integrity

theorem missingIntegrityFails (protectionFirst rescueFirst reasonableUse strongerManagement authenticity : Bool) :
    protectionRequirements protectionFirst rescueFirst reasonableUse strongerManagement authenticity false = false := by
  simp [protectionRequirements]

example : protectionRequirements true true true true true true = true := by decide
example : protectionRequirements true true true true false true = false := by decide
```

</details>

> 第十条　在戚城遗址保护范围内，不得擅自进行与遗址保护无关的工程建设和爆破、钻探、挖掘等作业。确需进行工程建设的，必须保证遗址的安全，在选址用地时应当提前征求市文物行政部门的意见，并依法履行报批手续。

[第 10 条 · 保护范围内确需实施工程建设的条件 · 查看 Lean 形式化](濮阳市戚城遗址保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内确需实施工程建设的条件。确需施工的条件包括保证遗址安全、选址用地时提前征求市文物行政部门意见、依法履行报批手续。 -/
def requiredConstructionConditions (necessary sitePreserved priorConsultation approvalProcedures : Bool) : Bool :=
  necessary && sitePreserved && priorConsultation && approvalProcedures

theorem missingConsultationFails (necessary sitePreserved approvalProcedures : Bool) :
    requiredConstructionConditions necessary sitePreserved false approvalProcedures = false := by
  simp [requiredConstructionConditions]

example : requiredConstructionConditions true true true true = true := by decide
example : requiredConstructionConditions true true true false = false := by decide
```

</details>

### [濮阳市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二十六条　濮阳经济技术开发区、河南濮阳工业园区和濮阳市城乡一体化示范区管委会根据市人民政府的授权，依照本条例做好本辖区扬尘污染防治监督管理工作。

[第 26 条 · 扬尘污染防治监督管理的授权和地域 · 查看 Lean 形式化](濮阳市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘污染防治监督管理的授权和地域。三个列名管委会依照本条例，在市人民政府授权及本辖区范围内开展相关工作。 -/
inductive AreaCommittee where
  | economicDevelopment | puyangIndustrialPark | urbanRuralIntegration | other

def supervisesDustControl (committee : AreaCommittee) (cityAuthorized ownArea : Bool) : Bool :=
  let named := match committee with
    | .economicDevelopment | .puyangIndustrialPark | .urbanRuralIntegration => true
    | .other => false
  cityAuthorized && ownArea && named

theorem noDutyWithoutMunicipalAuthorization (committee : AreaCommittee) (ownArea : Bool) :
    supervisesDustControl committee false ownArea = false := by
  simp [supervisesDustControl]

example : supervisesDustControl .urbanRuralIntegration true true = true := by decide
example : supervisesDustControl .puyangIndustrialPark true false = false := by decide
example : supervisesDustControl .other true true = false := by decide
```

</details>

### [濮阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十三条　公民应当营造良好校园周边环境，维护校园周边交通秩序，不向未成年人出售烟酒、不合格食品以及恐怖、迷信、低俗、色情的玩具、文具、饰品、出版物，不违反规定摆摊设点。

[第 13 条 · 校园周边经营行为 · 查看 Lean 形式化](濮阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校园周边经营行为。区分未成年人销售限制与违规摆摊限制。 -/
def schoolAreaTradeProhibited (nearSchool sellsToMinor restrictedGoods unlawfulStall : Bool) : Bool :=
  nearSchool && ((sellsToMinor && restrictedGoods) || unlawfulStall)

theorem unauthorizedStallTriggersBan (sellsToMinor restrictedGoods : Bool) :
    schoolAreaTradeProhibited true sellsToMinor restrictedGoods true = true := by
  cases sellsToMinor <;> cases restrictedGoods <;> rfl

example : schoolAreaTradeProhibited true true true false = true := rfl
example : schoolAreaTradeProhibited true false true false = false := rfl
```

</details>

> 第十四条　珍惜粮食、厉行节约、反对浪费，倡导科学文明的餐饮消费模式：
> （一）公务活动禁止用餐浪费，单位食堂应当建立节约用餐制度，婚丧嫁娶等红白喜事从简用餐；
> （二）消费者应当理性消费，适量点餐，剩餐打包；
> （三）餐饮经营者应当在显著位置设置节俭消费标识，引导消费者节约点餐，不设置最低消费额；
> （四）使用公筷公勺，提倡分餐制。

[第 14 条 · 餐饮经营者节俭消费义务 · 查看 Lean 形式化](濮阳市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐饮经营者节俭消费义务。合并显著标识、点餐引导和无最低消费三项要求。 -/
def restaurantFrugalDiningCompliant (prominentSign guidesOrdering setsMinimumCharge : Bool) : Bool :=
  prominentSign && guidesOrdering && !setsMinimumCharge

theorem minimumChargeDefeatsCompliance (prominentSign guidesOrdering : Bool) :
    restaurantFrugalDiningCompliant prominentSign guidesOrdering true = false := by
  cases prominentSign <;> cases guidesOrdering <;> rfl

example : restaurantFrugalDiningCompliant true true false = true := rfl
example : restaurantFrugalDiningCompliant true false false = false := rfl
```

</details>

### [濮阳市马颊河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三十一条　马颊河沿岸的机关、团体、企业事业单位、村（居）民委员会及个人都有保护马颊河环境整洁的义务。
> 马颊河保护重点区域内禁止倾倒、抛撒、堆放、填埋生活垃圾、餐厨垃圾、建筑垃圾、工业固体废物、医疗固体废物、放射性物质等废弃物。

[第 31 条 · 重点保护区域内废弃物处置限制 · 查看 Lean 形式化](濮阳市马颊河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护区域内废弃物处置限制。仅建模第二款，以区域、废弃物和四类处置方式为事实条件。 -/
def wasteDisposalProhibited (keyArea waste dumped scattered piled buried : Bool) : Bool :=
  keyArea && waste && (dumped || scattered || piled || buried)

theorem burialInKeyAreaTriggersBan (dumped scattered piled : Bool) :
    wasteDisposalProhibited true true dumped scattered piled true = true := by
  cases dumped <;> cases scattered <;> cases piled <;> rfl

example : wasteDisposalProhibited true true false true false false = true := rfl
example : wasteDisposalProhibited false true true false false false = false := rfl
```

</details>

> 第三十三条　禁止损毁或者擅自拆除、移动马颊河保护重点区域内的水利工程设施、市政设施等。

[第 33 条 · 重点保护区域内设施保护 · 查看 Lean 形式化](濮阳市马颊河保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护区域内设施保护。区分损毁以及未经授权拆除、移动两类禁止行为。 -/
def facilityInterferenceProhibited (keyArea coveredFacility damaged removed moved authorized : Bool) : Bool :=
  keyArea && coveredFacility && (damaged || ((removed || moved) && !authorized))

theorem authorizationDoesNotExcuseDamage (removed moved : Bool) :
    facilityInterferenceProhibited true true true removed moved true = true := by
  rfl

example : facilityInterferenceProhibited true true false false true false = true := rfl
example : facilityInterferenceProhibited true true false true false true = false := rfl
```

</details>

### [濮阳市历史建筑保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a)

索引公布日 2026-08-15。

> 第三十七条　本条例自2026年10月1日起施行。

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [濮阳市不可降解塑料制品管理条例](原文/濮阳市不可降解塑料制品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](濮阳市不可降解塑料制品管理条例.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 7 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [8](濮阳市不可降解塑料制品管理条例.lean#L26) · [第 9 条 · 可选办理方式](条文补录3101.lean#L12) · [第 10 条 · 分句条件义务](条文补录601.lean#L14) · [第 11 条 · 鼓励事项](条文补录1501.lean#L12) · [第 12 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [13](濮阳市不可降解塑料制品管理条例.lean#L41) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 15 条 · 及时办理](条文补录1201.lean#L13) · [第 16 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 17 条 · 倍数罚款](条文补录101.lean#L13) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 19 条 · 法律法规转致](条文补录1001.lean#L26) · [第 20 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 21 条 · 何时开始施行](条文补录14201.lean#L14) |
| [濮阳市中小学校幼儿园规划建设条例](原文/濮阳市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 并列行为核对](条文补录2301.lean#L12) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 9 条 · 期限余量](数值规则.lean#L11) · [第 10 条 · 数量上限](条文补录101.lean#L27) · [第 11 条 · 禁止事项正反记录核对](条文补录9701.lean#L12) · [第 12 条 · 并列义务](条文补录401.lean#L15) · [第 13 条 · 分句条件义务](条文补录601.lean#L27) · [第 14 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 15 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 16 条 · 条件义务](条文补录401.lean#L28) · [第 17 条 · 并列行为核对](条文补录2301.lean#L26) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L12) · [第 20 条 · 办理程度核对](条文补录2501.lean#L26) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 22 条 · 分句条件禁止](条文补录601.lean#L40) · [第 23 条 · 前件合读与禁止行为](条文补录15301.lean#L11) · [第 24 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 27 条 · 分句条件义务](条文补录601.lean#L66) · [第 28 条 · 义务](行为规范001.lean#L16) · [第 29 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L20) · [第 31 条 · 及时办理](条文补录1201.lean#L26) · [第 32 条 · 办理管理主体](条文补录2201.lean#L12) · [第 33 条 · 法律法规转致](条文补录1001.lean#L39) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 35 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [第 36 条 · 限期指令核对](条文补录2601.lean#L12) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [38](濮阳市中小学校幼儿园规划建设条例.lean#L11) · [第 39 条 · 何时开始施行](条文补录001.lean#L14) |
| [濮阳市停车管理服务条例](原文/濮阳市停车管理服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](濮阳市停车管理服务条例.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [4](濮阳市停车管理服务条例.lean#L29) · [第 5 条 · 义务](行为规范001.lean#L27) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 鼓励事项](条文补录1501.lean#L26) · [第 8 条 · 并列义务](条文补录401.lean#L41) · [第 9 条 · 义务](行为规范001.lean#L31) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 义务](行为规范001.lean#L35) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L39) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 17 条 · 清单义务适用](条文补录2001.lean#L27) · [第 18 条 · 义务](行为规范001.lean#L43) · [19](濮阳市停车管理服务条例.lean#L44) · [第 20 条 · 会同办理](条文补录1201.lean#L39) · [第 21 条 · 期限余量](数值规则.lean#L25) · [第 22 条 · 义务](行为规范001.lean#L47) · [第 23 条 · 提前量](条文补录101.lean#L45) · [24](濮阳市停车管理服务条例.lean#L65) · [25](濮阳市停车管理服务条例.lean#L80) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 27 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 28 条 · 分项义务](条文补录301.lean#L32) · [第 29 条 · 分项义务](条文补录301.lean#L55) · [第 30 条 · 分项禁止](条文补录301.lean#L75) · [第 31 条 · 直接负责事项](条文补录801.lean#L56) · [第 32 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 33 条 · 条件下的两项禁止](条文补录601.lean#L79) · [第 34 条 · 义务](行为规范001.lean#L51) · [第 35 条 · 义务](行为规范001.lean#L55) · [第 36 条 · 法律法规转致](条文补录1001.lean#L52) · [37](濮阳市停车管理服务条例.lean#L97) · [第 38 条 · 罚款区间](条文补录001.lean#L27) · [第 39 条 · 罚款区间](条文补录001.lean#L42) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 41 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 42 条 · 何时开始施行](条文补录001.lean#L55) |
| [濮阳市卫河保护条例](原文/濮阳市卫河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b) | 42 | [1](濮阳市卫河保护条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 并列两项任务](条文补录1101.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L120) · [第 8 条 · 义务](行为规范001.lean#L124) · [第 9 条 · 办理程度核对](条文补录2501.lean#L52) · [第 10 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 11 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L128) · [第 13 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 14 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 15 条 · 并列行为核对](条文补录2301.lean#L40) · [第 16 条 · 义务](行为规范001.lean#L132) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 18 条 · 义务](行为规范001.lean#L136) · [19](濮阳市卫河保护条例.lean#L26) · [第 20 条 · 组织活动](条文补录1701.lean#L25) · [第 21 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 23 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 24 条 · 会同办理](条文补录1201.lean#L78) · [第 25 条 · 义务](行为规范001.lean#L140) · [第 26 条 · 义务](行为规范001.lean#L144) · [第 27 条 · 义务](行为规范001.lean#L148) · [第 28 条 · 义务](行为规范001.lean#L152) · [第 29 条 · 分句条件义务](条文补录601.lean#L105) · [第 30 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 31 条 · 义务](行为规范001.lean#L156) · [第 32 条 · 义务](行为规范001.lean#L160) · [33](濮阳市卫河保护条例.lean#L43) · [第 34 条 · 义务](行为规范001.lean#L164) · [第 35 条 · 加强工作](条文补录1701.lean#L38) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 38 条 · 并列三项任务](条文补录1101.lean#L26) · [第 39 条 · 法律法规转致](条文补录1001.lean#L130) · [第 40 条 · 罚款区间](数值规则.lean#L71) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 42 条 · 何时开始施行](条文补录14201.lean#L42) |
| [濮阳市危险化学品运输车辆安全管理规定](原文/濮阳市危险化学品运输车辆安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4) | 26 | [1](濮阳市危险化学品运输车辆安全管理规定.lean#L11) · [2](濮阳市危险化学品运输车辆安全管理规定.lean#L26) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [5](濮阳市危险化学品运输车辆安全管理规定.lean#L44) · [第 6 条 · 义务与禁止](条文补录601.lean#L118) · [7](濮阳市危险化学品运输车辆安全管理规定.lean#L66) · [8](濮阳市危险化学品运输车辆安全管理规定.lean#L85) · [9](濮阳市危险化学品运输车辆安全管理规定.lean#L102) · [10](濮阳市危险化学品运输车辆安全管理规定.lean#L117) · [11](濮阳市危险化学品运输车辆安全管理规定.lean#L140) · [12](濮阳市危险化学品运输车辆安全管理规定.lean#L156) · [第 13 条 · 提前量](条文补录101.lean#L70) · [14](濮阳市危险化学品运输车辆安全管理规定.lean#L171) · [第 15 条 · 条件义务](条文补录401.lean#L54) · [第 16 条 · 条件义务](条文补录401.lean#L67) · [第 17 条 · 义务](行为规范001.lean#L171) · [18](濮阳市危险化学品运输车辆安全管理规定.lean#L188) · [19](濮阳市危险化学品运输车辆安全管理规定.lean#L203) · [第 20 条 · 罚款区间](条文补录001.lean#L211) · [第 21 条 · 罚款区间](条文补录001.lean#L228) · [第 22 条 · 罚款区间](条文补录001.lean#L245) · [第 23 条 · 罚款区间](数值规则.lean#L87) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 25 条 · 法律法规转致](条文补录1001.lean#L169) · [第 26 条 · 何时开始施行](条文补录001.lean#L258) |
| [濮阳市地方立法条例](原文/濮阳市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 8 条 · 义务](行为规范001.lean#L178) · [第 9 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 10 条 · 阶段义务](条文补录501.lean#L41) · [第 11 条 · 并列公开核对](条文补录2301.lean#L54) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 13 条 · 决定审批主体](条文补录2201.lean#L38) · [第 14 条 · 职责分工事项](条文补录801.lean#L146) · [第 15 条 · 义务](行为规范001.lean#L182) · [第 16 条 · 明示途径核对](条文补录2701.lean#L38) · [第 17 条 · 并列义务](条文补录401.lean#L119) · [第 18 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 21 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 22 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 23 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 派员职责核对](条文补录2801.lean#L26) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 27 条 · 可选行为记录](条文补录9901.lean#L31) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 29 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 31 条 · 过半数](条文补录101.lean#L82) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 33 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L132) · [第 35 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 36 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 37 条 · 报告报送要求](条文补录2401.lean#L11) · [第 38 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 40 条 · 派员职责核对](条文补录2801.lean#L39) · [第 41 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 43 条 · 条件义务](条文补录401.lean#L145) · [第 44 条 · 阶段义务](条文补录501.lean#L54) · [第 45 条 · 报告报送要求](条文补录2401.lean#L24) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [47](濮阳市地方立法条例.lean#L13) · [第 48 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 49 条 · 表决前撤回程序核对](条文补录3901.lean#L57) · [第 50 条 · 过半数](条文补录101.lean#L95) · [第 51 条 · 可选办理方式](条文补录3101.lean#L82) · [第 52 条 · 可选决策程序](条文补录3101.lean#L96) · [第 53 条 · 并列行为核对](条文补录2301.lean#L68) · [第 54 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 55 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 56 条 · 条件义务](条文补录401.lean#L158) · [第 57 条 · 主体许可行为](条文补录901.lean#L51) · [第 58 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 59 条 · 义务](行为规范001.lean#L186) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 61 条 · 阶段义务](条文补录501.lean#L67) · [第 62 条 · 阶段义务](条文补录501.lean#L80) · [第 63 条 · 登记备案要求](条文补录2401.lean#L37) · [第 64 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 65 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 66 条 · 主体许可行为](条文补录901.lean#L64) · [第 67 条 · 过半数](条文补录101.lean#L110) · [第 68 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 69 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 70 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 71 条 · 日数余量](条文补录001.lean#L315) · [第 72 条 · 适用语境与行使权利](条文补录13801.lean#L28) · [第 73 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 74 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 75 条 · 何时开始施行](条文补录14201.lean#L56) |
| [濮阳市城乡供水条例](原文/濮阳市城乡供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 并列行为核对](条文补录2301.lean#L82) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 8 条 · 分句条件义务](条文补录601.lean#L131) · [第 9 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 11 条 · 条件义务](条文补录401.lean#L171) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 13 条 · 层级履行核对](条文补录4701.lean#L13) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 15 条 · 禁令和义务分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L193) · [第 17 条 · 阶段义务](条文补录501.lean#L93) · [18](濮阳市城乡供水条例.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L197) · [第 20 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 21 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 22 条 · 义务](行为规范001.lean#L201) · [第 23 条 · 日数余量](条文补录001.lean#L328) · [第 24 条 · 周期办理](条文补录1201.lean#L130) · [第 25 条 · 列举情形之一](条文补录301.lean#L236) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 27 条 · 禁止](行为规范001.lean#L205) · [第 28 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 29 条 · 分项义务](条文补录301.lean#L257) · [第 30 条 · 并列公开核对](条文补录2301.lean#L96) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 32 条 · 法律法规转致](条文补录1001.lean#L208) · [第 33 条 · 罚款区间](数值规则.lean#L100) · [第 34 条 · 罚款区间](条文补录001.lean#L344) · [第 35 条 · 罚款区间](条文补录001.lean#L357) · [第 36 条 · 罚款区间](条文补录001.lean#L371) · [第 37 条 · 罚款区间](条文补录001.lean#L384) · [第 38 条 · 罚款区间](条文补录001.lean#L397) · [第 39 条 · 罚款区间](条文补录001.lean#L410) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L221) · [41](濮阳市城乡供水条例.lean#L33) · [第 42 条 · 何时开始施行](条文补录14201.lean#L70) |
| [濮阳市大气污染防治条例](原文/濮阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 4 条 · 义务](行为规范001.lean#L219) · [第 5 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) · [第 6 条 · 公示公开要求](条文补录2401.lean#L50) · [第 7 条 · 义务](行为规范001.lean#L223) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 11 条 · 义务](行为规范001.lean#L227) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 13 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L91) · [16](濮阳市大气污染防治条例.lean#L56) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 18 条 · 分句条件禁止](条文补录601.lean#L144) · [第 19 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 20 条 · 分句条件义务](条文补录601.lean#L157) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 22 条 · 办理程度核对](条文补录2501.lean#L78) · [第 23 条 · 明示途径核对](条文补录2701.lean#L77) · [24](濮阳市大气污染防治条例.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L231) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 27 条 · 条件义务](条文补录401.lean#L197) · [28](濮阳市大气污染防治条例.lean#L31) · [第 29 条 · 分句条件义务](条文补录601.lean#L170) · [第 30 条 · 条件禁止](条文补录401.lean#L210) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 32 条 · 义务](行为规范001.lean#L235) · [第 33 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 34 条 · 分项义务](条文补录301.lean#L296) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 36 条 · 各级职责](条文补录701.lean#L105) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 40 条 · 适用语境与履行义务](条文补录14404.lean#L11) · [第 41 条 · 责任转致核对](条文补录3301.lean#L40) · [第 42 条 · 罚款区间](条文补录001.lean#L455) · [第 43 条 · 罚款区间](条文补录001.lean#L468) · [第 44 条 · 罚款区间](条文补录001.lean#L481) · [第 45 条 · 罚款区间](数值规则.lean#L113) · [第 46 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 47 条 · 罚款区间](条文补录001.lean#L494) · [第 48 条 · 罚款区间](条文补录001.lean#L507) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 50 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 51 条 · 何时开始施行](条文补录14401.lean#L14) |
| [濮阳市戚城遗址保护条例](原文/濮阳市戚城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f) | 17 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [3](濮阳市戚城遗址保护条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 分项义务](条文补录301.lean#L318) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L249) · [第 8 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 9 条 · 禁止行为](条文补录001.lean#L533) · [10](濮阳市戚城遗址保护条例.lean#L26) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 12 条 · 阶段义务](条文补录501.lean#L119) · [第 13 条 · 罚款区间](条文补录001.lean#L554) · [第 14 条 · 罚款区间](数值规则.lean#L139) · [第 15 条 · 罚款区间](条文补录001.lean#L571) · [第 16 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 17 条 · 何时开始施行](条文补录001.lean#L584) |
| [濮阳市扬尘污染防治条例](原文/濮阳市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L340) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L28) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 7 条 · 分项义务](条文补录301.lean#L358) · [第 8 条 · 义务](行为规范001.lean#L256) · [第 9 条 · 分项义务](条文补录301.lean#L376) · [第 10 条 · 分项义务](条文补录301.lean#L395) · [第 11 条 · 并列行为核对](条文补录2301.lean#L138) · [第 12 条 · 分项义务](条文补录301.lean#L414) · [第 13 条 · 分项义务](条文补录301.lean#L435) · [第 14 条 · 分项义务](条文补录301.lean#L454) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 18 条 · 义务](行为规范001.lean#L260) · [第 19 条 · 义务](行为规范001.lean#L264) · [第 20 条 · 可选办理方式](条文补录3101.lean#L110) · [第 21 条 · 罚款区间](条文补录001.lean#L597) · [第 22 条 · 罚款区间](条文补录001.lean#L610) · [第 23 条 · 罚款区间](数值规则.lean#L152) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 25 条 · 法律法规转致](条文补录1001.lean#L312) · [26](濮阳市扬尘污染防治条例.lean#L11) · [第 27 条 · 何时开始施行](条文补录14201.lean#L84) |
| [濮阳市文明行为促进条例](原文/濮阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e36c3ba4eca) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 村居委员会职责](条文补录701.lean#L131) · [第 7 条 · 办理程度核对](条文补录2501.lean#L117) · [第 8 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L130) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L34) · [13](濮阳市文明行为促进条例.lean#L11) · [14](濮阳市文明行为促进条例.lean#L26) · [第 15 条 · 逐项履行和适用性核对](条文补录7901.lean#L52) · [第 16 条 · 义务](行为规范001.lean#L271) · [第 17 条 · 义务](行为规范001.lean#L275) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 19 条 · 列举事项的分项归属](条文补录14402.lean#L12) · [第 20 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 21 条 · 主体权利行使](条文补录901.lean#L90) · [第 22 条 · 办理程度核对](条文补录2501.lean#L130) · [第 23 条 · 并列两项任务](条文补录1101.lean#L65) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 25 条 · 法律法规转致](条文补录1001.lean#L338) · [第 26 条 · 罚款区间](条文补录001.lean#L636) · [第 27 条 · 罚款区间](数值规则.lean#L178) · [第 28 条 · 罚款区间](条文补录001.lean#L650) · [第 29 条 · 罚款区间](条文补录001.lean#L665) · [第 30 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 32 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 33 条 · 何时开始施行](条文补录14401.lean#L28) |
| [濮阳市马颊河保护条例](原文/濮阳市马颊河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 数量下限](条文补录101.lean#L124) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L282) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 7 条 · 并列义务](条文补录401.lean#L249) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 11 条 · 清单义务适用](条文补录2001.lean#L41) · [第 12 条 · 清单义务适用](条文补录2001.lean#L55) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 16 条 · 并列行为核对](条文补录2301.lean#L152) · [第 17 条 · 并列行为核对](条文补录2301.lean#L166) · [第 18 条 · 义务](行为规范001.lean#L286) · [第 19 条 · 制度运行与推行核对](条文补录14802.lean#L11) · [第 20 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 21 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 22 条 · 条件义务](条文补录401.lean#L262) · [第 23 条 · 主体权利行使](条文补录901.lean#L103) · [第 24 条 · 并列行为核对](条文补录2301.lean#L180) · [第 25 条 · 并列禁止记录核对](条文补录10101.lean#L32) · [第 26 条 · 规划方案核对](条文补录1401.lean#L65) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 28 条 · 加强工作](条文补录1701.lean#L77) · [第 29 条 · 指定主体实际经办的核对](条文补录14403.lean#L27) · [第 30 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [31](濮阳市马颊河保护条例.lean#L11) · [第 32 条 · 擅自行为限制](条文补录1301.lean#L143) · [33](濮阳市马颊河保护条例.lean#L27) · [第 34 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 35 条 · 立即办理](条文补录1201.lean#L182) · [第 36 条 · 逐年办理](条文补录1201.lean#L195) · [第 37 条 · 加强工作](条文补录1701.lean#L90) · [第 38 条 · 义务](行为规范001.lean#L290) · [第 39 条 · 条件义务](条文补录401.lean#L275) · [第 40 条 · 工作日数余量](条文补录001.lean#L679) · [第 41 条 · 登记备案要求](条文补录2401.lean#L63) · [第 42 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 43 条 · 罚款区间](条文补录001.lean#L693) · [第 44 条 · 罚款区间](条文补录001.lean#L706) · [第 45 条 · 罚款区间](数值规则.lean#L192) · [第 46 条 · 罚款区间](条文补录001.lean#L720) · [第 47 条 · 罚款区间](条文补录001.lean#L734) · [第 48 条 · 罚款区间](条文补录001.lean#L749) · [第 49 条 · 罚款区间](条文补录001.lean#L763) · [第 50 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 51 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 52 条 · 何时开始施行](条文补录14401.lean#L42) |
| [濮阳市公共资源交易管理条例](原文/濮阳市公共资源交易管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35874017bf6d591f903d0) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L62) · [第 5 条 · 分项义务](条文补录301.lean#L98) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 分项义务](条文补录301.lean#L119) · [第 8 条 · 义务限定核对·行为方式](条文补录10001.lean#L12) · [第 9 条 · 及时办理](条文补录1201.lean#L52) · [第 10 条 · 义务](行为规范001.lean#L66) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 12 条 · 规定要求核对](条文补录1401.lean#L26) · [第 13 条 · 任一情形](条文补录001.lean#L68) · [第 14 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 15 条 · 两项禁止](条文补录601.lean#L92) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 义务](行为规范001.lean#L70) · [第 18 条 · 义务](行为规范001.lean#L74) · [第 19 条 · 条件许可行为](条文补录901.lean#L12) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 21 条 · 列举情形之一](条文补录301.lean#L139) · [第 22 条 · 期限余量](数值规则.lean#L41) · [第 23 条 · 禁止行为](条文补录001.lean#L87) · [第 24 条 · 禁止行为](条文补录001.lean#L105) · [第 25 条 · 禁止行为](条文补录001.lean#L123) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 27 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L78) · [第 29 条 · 义务](行为规范001.lean#L82) · [第 30 条 · 义务](行为规范001.lean#L86) · [第 31 条 · 义务](行为规范001.lean#L90) · [第 32 条 · 工作日数余量](条文补录001.lean#L142) · [第 33 条 · 法律法规转致](条文补录1001.lean#L78) · [第 34 条 · 罚款区间](条文补录001.lean#L157) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 37 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 39 条 · 何时开始施行](条文补录001.lean#L170) |
| [濮阳市农村生活垃圾治理条例](原文/濮阳市农村生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L97) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L101) · [第 7 条 · 义务](行为规范001.lean#L105) · [第 8 条 · 主体许可行为](条文补录901.lean#L25) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 10 条 · 阶段义务](条文补录501.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L109) · [第 12 条 · 分项义务](条文补录301.lean#L159) · [第 13 条 · 直接负责事项](条文补录801.lean#L86) · [第 14 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 16 条 · 普遍禁止](条文补录701.lean#L27) · [第 17 条 · 及时办理](条文补录1201.lean#L65) · [第 18 条 · 办理程度核对](条文补录2501.lean#L39) · [第 19 条 · 义务](行为规范001.lean#L113) · [第 20 条 · 分项义务](条文补录301.lean#L178) · [第 21 条 · 可选办理方式](条文补录3101.lean#L26) · [第 22 条 · 鼓励事项](条文补录1501.lean#L40) · [第 23 条 · 责任转致核对](条文补录3301.lean#L26) · [第 24 条 · 罚款区间](条文补录001.lean#L183) · [第 25 条 · 罚款区间](条文补录001.lean#L197) · [第 26 条 · 罚款上限](条文补录101.lean#L59) · [第 27 条 · 罚款区间](数值规则.lean#L58) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 29 条 · 责令事项核对](条文补录2601.lean#L26) · [第 30 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 31 条 · 何时开始施行](条文补录14201.lean#L28) |
| [濮阳市历史建筑保护条例](原文/濮阳市历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L196) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 加强工作](条文补录1701.lean#L64) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 列举条件择一核对](条文补录4201.lean#L25) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 11 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 12 条 · 制定编制主体](条文补录2201.lean#L25) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 14 条 · 普遍禁止](条文补录701.lean#L53) · [第 15 条 · 并列义务](条文补录401.lean#L80) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 18 条 · 可选会同行为记录](条文补录9901.lean#L12) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 20 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 21 条 · 条件禁止](条文补录401.lean#L93) · [第 22 条 · 条件许可行为](条文补录901.lean#L38) · [第 23 条 · 及时办理](条文补录1201.lean#L91) · [第 24 条 · 会同分工核对](条文补录4401.lean#L12) · [第 25 条 · 分项义务](条文补录301.lean#L214) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 27 条 · 禁止行为](条文补录001.lean#L271) · [第 28 条 · 周期办理](条文补录1201.lean#L104) · [第 29 条 · 并列义务](条文补录401.lean#L106) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 31 条 · 统筹职责核对](条文补录2801.lean#L13) · [第 32 条 · 法律法规转致](条文补录1001.lean#L182) · [第 33 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 34 条 · 罚款区间](条文补录001.lean#L289) · [第 35 条 · 罚款区间](条文补录001.lean#L302) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L195) · [37](施行日期.lean#L1) |
| [濮阳市基层网格化服务管理条例](原文/濮阳市基层网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L278) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 4 条 · 村居委员会职责](条文补录701.lean#L79) · [第 5 条 · 同一记录办理事项核对](条文补录15001.lean#L11) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 7 条 · 并列行为核对](条文补录2301.lean#L110) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 9 条 · 会同办理](条文补录1201.lean#L143) · [第 10 条 · 决定审批主体](条文补录2201.lean#L51) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 12 条 · 禁止行为](条文补录001.lean#L424) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 14 条 · 会同办理](条文补录1201.lean#L156) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 16 条 · 并列行为核对](条文补录2301.lean#L124) · [第 17 条 · 并列两项任务](条文补录1101.lean#L39) · [第 18 条 · 并列义务](条文补录401.lean#L184) · [第 19 条 · 义务](行为规范001.lean#L212) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 23 条 · 条件许可行为](条文补录901.lean#L77) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 27 条 · 法律法规转致](条文补录1001.lean#L260) · [第 28 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 29 条 · 何时开始施行](条文补录001.lean#L442) |
| [濮阳市居家社区养老服务设施建设管理规定](原文/濮阳市居家社区养老服务设施建设管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7ad89fb72da4) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 义务](行为规范001.lean#L242) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 并列原则核对](条文补录1401.lean#L39) · [第 6 条 · 各级职责](条文补录701.lean#L118) · [第 7 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 8 条 · 阶段义务](条文补录501.lean#L106) · [第 9 条 · 条件义务](条文补录401.lean#L223) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 12 条 · 条件禁止](条文补录401.lean#L236) · [第 13 条 · 期限余量](数值规则.lean#L126) · [第 14 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 15 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 21 条 · 许可条件与方式](条文补录2101.lean#L77) · [第 22 条 · 法律法规转致](条文补录1001.lean#L286) · [第 23 条 · 何时开始施行](条文补录001.lean#L520) |
| [濮阳市散煤污染防治条例](原文/濮阳市散煤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41) | 18 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L473) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 及时办理](条文补录1201.lean#L169) · [第 5 条 · 并列两项任务](条文补录1101.lean#L52) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 7 条 · 分句条件义务](条文补录601.lean#L183) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 10 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 12 条 · 责令事项核对](条文补录2601.lean#L40) · [第 13 条 · 罚款区间](数值规则.lean#L165) · [第 14 条 · 罚款区间](条文补录001.lean#L623) · [第 15 条 · 责令改正主体](条文补录2201.lean#L64) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 17 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 18 条 · 何时开始施行](条文补录14201.lean#L98) |
