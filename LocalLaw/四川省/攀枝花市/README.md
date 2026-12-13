# 攀枝花市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 9 件合计 **389 条**，0 件条数待核。已开始 9 件，含 352 条规则和 9 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [攀枝花市地方立法条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de)

按索引 2016-10-11 公布版本，2016-10-11 施行。

> 第四十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 40 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](攀枝花市地方立法条例.lean#L13)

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

### [攀枝花市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第四条　城市市容和环境卫生管理工作坚持政府统筹、分级负责、属地管理、公众参与、社会监督的原则，构建共建共治共享的城市市容和环境卫生治理格局。

[第 4 条 · 政府统筹、分级负责、属地管理、公众参与、社会监督 · 查看 Lean 形式化](攀枝花市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府统筹、分级负责、属地管理、公众参与、社会监督。城市市容和环境卫生管理工作坚持五项并列原则。 -/
def sanitationGovernance (governmentCoordination levelResponsibility territorialAdministration publicParticipation socialOversight : Bool) : Bool :=
  governmentCoordination && levelResponsibility && territorialAdministration && publicParticipation && socialOversight

theorem sanitationGovernanceRule (governmentCoordination levelResponsibility territorialAdministration publicParticipation : Bool) :
    sanitationGovernance governmentCoordination levelResponsibility territorialAdministration publicParticipation false = false := by
  simp [sanitationGovernance, Bool.and_false]

example : sanitationGovernance true true true true true = true := by decide
example : sanitationGovernance true true true true false = false := by decide
```

</details>

> 第二十一条　本条例所称户外广告设置，是指利用下列载体，以文字、图像、电子显示装置、灯光照投、实物实体造型等表达方式，在户外公共空间设立广告设施的行为：
> （一）建（构）筑物及其附着地块、附属设施；
> （二）城市道路、公共绿地、广场、水域等公共开敞空间；
> （三）书报亭、地名标志物、信息亭、电话亭、客运出租汽车停靠站点牌、公共汽车候车亭和停靠站点牌（桩）等市政设施；
> （四）机动车、城市河湖船舶等移动载体；
> （五）条幅、旗帜、充气式装置；
> （六）其他可以承载户外广告的载体。

[第 21 条 · 户外广告设置的概念 · 查看 Lean 形式化](攀枝花市城市市容和环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户外广告设置的概念。户外广告设置是在户外公共空间以广告表达方式利用可承载广告的载体设立广告设施。 -/
def outdoorAdvertising (outdoorPublicSpace eligibleCarrier advertisingExpression installsAdFacility : Bool) : Bool :=
  outdoorPublicSpace && eligibleCarrier && advertisingExpression && installsAdFacility

theorem outdoorAdvertisingRule (eligibleCarrier advertisingExpression installsAdFacility : Bool) :
    outdoorAdvertising false eligibleCarrier advertisingExpression installsAdFacility = false := by
  simp [outdoorAdvertising]

example : outdoorAdvertising true true true true = true := by decide
example : outdoorAdvertising false true true true = false := by decide
```

</details>

> 第三十八条　建筑垃圾消纳场不得受纳工业垃圾、生活垃圾和有毒有害垃圾，应当设置封闭围挡，出入口路面应当硬化处理，设置车辆清洗设施、设备，实施分区作业，采取喷淋等有效措施，防治扬尘污染。

[第 38 条 · 建筑垃圾消纳场不得接收的垃圾 · 查看 Lean 形式化](攀枝花市城市市容和环境卫生管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾消纳场不得接收的垃圾。建筑垃圾消纳场禁止接收工业垃圾、生活垃圾及有毒有害垃圾。 -/
def disposalIntakeProhibited (industrial domestic toxicOrHarmful : Bool) : Bool :=
  industrial || domestic || toxicOrHarmful

theorem disposalIntakeProhibitedRule (industrial domestic : Bool) :
    disposalIntakeProhibited industrial domestic true = true := by
  simp [disposalIntakeProhibited]

example : disposalIntakeProhibited false false true = true := by decide
example : disposalIntakeProhibited false false false = false := by decide
```

</details>

### [攀枝花市安宁河流域保护条例](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19)

索引公布日 2023-09-28，施行日 2023-11-01。

> 第六条　市人民政府生态环境主管部门负责安宁河流域环境污染防治的监督管理，组织实施安宁河流域污染防治管理制度，监督指导生态环境建设和生态破坏恢复工作，依法查处生态环境违法行为。
> 安宁河流域县级以上地方人民政府水行政主管部门负责安宁河流域水资源、河道、水域岸线和水利设施的管理、保护与综合利用，根据职责做好安宁河流域水资源开发利用、水生态修复、水土保持、河湖生态流量管理等工作，依法查处破坏水资源、河道、水域岸线和水利设施等违法行为。
> 安宁河流域县级以上地方人民政府农业农村主管部门负责安宁河流域水生生物保护和管理，指导流域畜禽、水产养殖的污染防治，管理化肥、农药、兽药等农业投入品的使用，依法查处违法水产养殖、捕捞等行为。
> 安宁河流域县级以上地方人民政府林业和草原主管部门负责安宁河流域森林、草原以及职责范围内的陆生野生动植物资源的监督管理、保护和生态修复工作，依法查处相关违法行为。
> 安宁河流域县级以上地方人民政府发展改革、经济和信息化、公安、自然资源、住房城乡建设、交通运输、文广旅、卫生健康、应急管理、市场监督管理、综合行政执法等有关部门在各自职责范围内，做好安宁河流域保护相关监督管理工作。
> 安宁河流域的水库、自然保护地等管理单位依据职权做好管理范围内安宁河流域保护相关工作。

[第 6 条 · 生态环境监督管理职责 · 查看 Lean 形式化](攀枝花市安宁河流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境监督管理职责。市人民政府生态环境主管部门负责安宁河流域环境污染防治的监督管理。 -/
def pollutionOversightAssignment (municipalGovernmentDepartment ecologyEnvironmentAuthority withinBasin : Bool) : Bool :=
  municipalGovernmentDepartment && ecologyEnvironmentAuthority && withinBasin

theorem pollutionOversightAssignmentRule (withinBasin : Bool) :
    pollutionOversightAssignment true false withinBasin = false := by
  simp [pollutionOversightAssignment]

example : pollutionOversightAssignment true true true = true := by decide
example : pollutionOversightAssignment true false true = false := by decide
```

</details>

> 第二十六条　安宁河流域县级以上地方人民政府及其有关部门、乡（镇）人民政府应当加强农业面源污染防治工作，推广有机肥使用，实施化肥农药减量增效行动，促进农作物秸秆综合利用，推进畜禽粪污资源化利用、病死畜禽无害化处理体系建设，改造提升粪污处理设施，探索建立农业面源污染治理激励或者补偿机制，促进农业全面绿色转型。

[第 26 条 · 农业面源污染防治主体 · 查看 Lean 形式化](攀枝花市安宁河流域保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业面源污染防治主体。安宁河流域县级以上地方人民政府及其有关部门、乡（镇）人民政府应加强农业面源污染防治。 -/
def agriculturalPollutionDuty (inBasin countyOrHigherGovernmentOrDepartment townshipGovernment : Bool) : Bool :=
  inBasin && (countyOrHigherGovernmentOrDepartment || townshipGovernment)

theorem agriculturalPollutionDutyRule (countyOrHigherGovernmentOrDepartment : Bool) :
    agriculturalPollutionDuty true countyOrHigherGovernmentOrDepartment true = true := by
  simp [agriculturalPollutionDuty]

example : agriculturalPollutionDuty true false true = true := by decide
example : agriculturalPollutionDuty false true true = false := by decide
```

</details>

> 第三十四条　安宁河流域县级以上地方人民政府及其有关部门、乡（镇）人民政府以及可能发生水污染事故的企业事业单位，应当做好突发水污染事故的风险管控、应急准备、应急处置和事后恢复等工作。
> 可能发生水污染事故的企业事业单位，应当制定有关水污染事故应急方案，完善应急措施，消除风险隐患，储备应急物资，定期组织演练。突发事件发生后，及时组织开展应急处置、救援和恢复工作。
> 生产、经营、储存、运输危险化学品的企业事业单位，应当采取措施，防止在处理生产安全事故过程中产生的可能严重污染水体的消防废水、废液直接排入水体。

[第 34 条 · 企业事业单位的水污染事故应急职责 · 查看 Lean 形式化](攀枝花市安宁河流域保护条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业事业单位的水污染事故应急职责。可能发生水污染事故的企业事业单位，应当制定水污染事故应急方案并定期组织演练。 -/
def waterPollutionPreparation (accidentPossible hasResponsePlan regularDrills : Bool) : Bool :=
  !accidentPossible || (hasResponsePlan && regularDrills)

theorem waterPollutionPreparationRule (hasResponsePlan : Bool) :
    waterPollutionPreparation true hasResponsePlan false = false := by
  simp [waterPollutionPreparation, Bool.and_false]

example : waterPollutionPreparation true true true = true := by decide
example : waterPollutionPreparation true true false = false := by decide
```

</details>

> 第三十五条　安宁河流域县级以上地方人民政府应当加强森林草原资源保护和修复，严禁非法占用和破坏林地、草地资源，禁止毁林毁草开垦，确保林地保有量不减少，提升森林草原质量，因地制宜开展防火隔离带建设，增强森林草原生态系统稳定性和防灾减灾能力。加强林业草原基础设施建设，应用先进适用的科技手段，提高森林草原防灭火、林业草原有害生物防治等森林草原管护能力。组织林业和草原、公安、应急管理等部门依法做好森林草原火灾的预防和科学处置工作。

[第 35 条 · 禁止非法占用或破坏林地草地 · 查看 Lean 形式化](攀枝花市安宁河流域保护条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止非法占用或破坏林地草地。安宁河流域森林草原资源保护包括禁止非法占用和破坏林地、草地资源。 -/
def forestGrasslandViolation (forestOrGrassland illegalOccupation illegalDamage : Bool) : Bool :=
  forestOrGrassland && (illegalOccupation || illegalDamage)

theorem forestGrasslandViolationRule (illegalDamage : Bool) :
    forestGrasslandViolation true true illegalDamage = true := by
  simp [forestGrasslandViolation]

example : forestGrasslandViolation true true false = true := by decide
example : forestGrasslandViolation true false false = false := by decide
```

</details>

> 第三十九条　安宁河流域县级以上地方人民政府规划和建设引调水工程、调蓄储能工程应当遵循确有需要、生态安全、可以持续的原则，与自然河湖、地下水共同构建系统完备、绿色安全、集约高效的水网体系，保障生态安全，增强水资源战略储备、统筹调配和供水保障能力。

[第 39 条 · 确有需要、生态安全、可以持续 · 查看 Lean 形式化](攀枝花市安宁河流域保护条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确有需要、生态安全、可以持续。安宁河流域县级以上地方人民政府规划和建设引调水工程、调蓄储能工程应遵循三项原则。 -/
def projectPlanningPrinciples (genuineNeed ecologicalSafety sustainability : Bool) : Bool :=
  genuineNeed && ecologicalSafety && sustainability

theorem projectPlanningPrinciplesRule (genuineNeed ecologicalSafety : Bool) :
    projectPlanningPrinciples genuineNeed ecologicalSafety false = false := by
  simp [projectPlanningPrinciples, Bool.and_false]

example : projectPlanningPrinciples true true true = true := by decide
example : projectPlanningPrinciples true true false = false := by decide
```

</details>

### [攀枝花市森林草原防灭火条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149)

索引公布日 2020-11-27，施行日 2020-12-01。

> 第二条　本条例适用于攀枝花市行政区域内的森林、林木、林地、草原火灾的预防、扑救和处置。但是，城市市区除外。

[第 2 条 · 地域与对象 · 查看 Lean 形式化](攀枝花市森林草原防灭火条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与对象。在本市行政区域内，对森林、林木、林地或草原火灾的预防、扑救、处置适用本条例，城市市区除外。 -/
def wildfireScope (inCity urban coveredSubject coveredWork : Bool) : Bool :=
  inCity && !urban && coveredSubject && coveredWork

theorem wildfireScopeRule (inCity coveredSubject coveredWork : Bool) :
    wildfireScope inCity true coveredSubject coveredWork = false := by
  simp [wildfireScope]

example : wildfireScope true false true true = true := by decide
example : wildfireScope true true true true = false := by decide
```

</details>

> 第三条　森林草原防灭火工作实行预防为主、防灭结合、安全第一、科学扑救的方针，坚持政府领导、部门协作、分级负责、属地管理、标本兼治、综合治理、社会参与的原则。

[第 3 条 · 预防为主、防灭结合、安全第一、科学扑救 · 查看 Lean 形式化](攀枝花市森林草原防灭火条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预防为主、防灭结合、安全第一、科学扑救。四项并列构成森林草原防灭火工作的方针。 -/
def wildfirePolicy (preventionFirst combinedPreventionAndControl safetyFirst scienceBasedResponse : Bool) : Bool :=
  preventionFirst && combinedPreventionAndControl && safetyFirst && scienceBasedResponse

theorem wildfirePolicyRule (preventionFirst combinedPreventionAndControl safetyFirst : Bool) :
    wildfirePolicy preventionFirst combinedPreventionAndControl safetyFirst false = false := by
  simp [wildfirePolicy, Bool.and_false]

example : wildfirePolicy true true true true = true := by decide
example : wildfirePolicy true true true false = false := by decide
```

</details>

> 第四条　森林草原防灭火工作实行市、县（区）、乡（镇）人民政府行政首长负责制和目标责任考核制度。政府主要负责人承担主要领导责任，分管负责人承担直接领导责任。

[第 4 条 · 主要负责人负主要领导责任、分管负责人负直接领导责任 · 查看 Lean 形式化](攀枝花市森林草原防灭火条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主要负责人负主要领导责任、分管负责人负直接领导责任。主要负责人和分管负责人分别承担主要领导责任与直接领导责任。 -/
def wildfireLeadership (principalTakesPrimaryResponsibility deputyTakesDirectResponsibility : Bool) : Bool :=
  principalTakesPrimaryResponsibility && deputyTakesDirectResponsibility

theorem wildfireLeadershipRule (principalTakesPrimaryResponsibility : Bool) :
    wildfireLeadership principalTakesPrimaryResponsibility false = false := by
  simp [wildfireLeadership, Bool.and_false]

example : wildfireLeadership true true = true := by decide
example : wildfireLeadership true false = false := by decide
```

</details>

> 第七条　森林草原防灭火工作涉及两个以上行政区域的，县（区）、乡（镇）人民政府、街道办事处应当建立森林草原防灭火联防机制，划定联防区域，明确联防职责，实行信息共享，制定联防制度和措施，共同做好联防区域内的森林草原防灭火工作。

[第 7 条 · 跨行政区域的联防 · 查看 Lean 形式化](攀枝花市森林草原防灭火条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨行政区域的联防。森林草原防灭火工作涉及两个以上行政区域时，有关基层政府和街道办事处应建立联防机制；此处取划定联防区域、明确联防职责和信息共享三项。 -/
def jointPreventionSatisfied (crossRegion delimitsRegion assignsDuties sharesInformation : Bool) : Bool :=
  !crossRegion || (delimitsRegion && assignsDuties && sharesInformation)

theorem jointPreventionSatisfiedRule (delimitsRegion assignsDuties : Bool) :
    jointPreventionSatisfied true delimitsRegion assignsDuties false = false := by
  simp [jointPreventionSatisfied, Bool.and_false]

example : jointPreventionSatisfied true true true true = true := by decide
example : jointPreventionSatisfied true true true false = false := by decide
```

</details>

> 第十条　市、县（区）人民政府应当按照国家有关规定，对在森林草原防灭火工作中作出突出贡献的单位和个人给予表彰。

[第 10 条 · 突出贡献表彰 · 查看 Lean 形式化](攀枝花市森林草原防灭火条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突出贡献表彰。市、县（区）人民政府按国家有关规定表彰在森林草原防灭火工作中作出突出贡献的单位或个人。 -/
def commendationRecipient (organization individual outstandingContribution : Bool) : Bool :=
  (organization || individual) && outstandingContribution

theorem commendationRecipientRule  :
    commendationRecipient true false true = true ∧ commendationRecipient false true true = true := by
  decide

example : commendationRecipient true false true = true := by decide
example : commendationRecipient false true false = false := by decide
```

</details>

### [攀枝花市观音岩引水工程管理规定](https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895)

索引公布日 2021-08-02，施行日 2021-09-01。

> 第三条　观音岩引水工程是指以观音岩水库为水源向本市辖区供应原水的引水管线工程，包括观音岩水库大坝右岸取水口至水厂、工矿企业等原水用户的引水管道，阀门、自动化系统、计量设施等设备设施，隧洞、管桥等建构筑物和附属设施。

[第 3 条 · 引水管线工程的定义 · 查看 Lean 形式化](攀枝花市观音岩引水工程管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 引水管线工程的定义。引水管线工程以观音岩水库为水源，并向本市辖区供应原水。 -/
def guanyinyanDiversion (pipelineProject guanyinyanSource rawWaterForCity : Bool) : Bool :=
  pipelineProject && guanyinyanSource && rawWaterForCity

theorem guanyinyanDiversionRule (pipelineProject guanyinyanSource : Bool) :
    guanyinyanDiversion pipelineProject guanyinyanSource false = false := by
  simp [guanyinyanDiversion, Bool.and_false]

example : guanyinyanDiversion true true true = true := by decide
example : guanyinyanDiversion true true false = false := by decide
```

</details>

> 第四条　观音岩引水工程的管理范围和保护范围，在市人民政府组织下，由观音岩引水工程沿线县（区）人民政府，本着有利于观音岩引水工程的管理和安全运行的原则，依照省人民政府的有关规定并结合实际情况，合理划定并向社会公告。

[第 4 条 · 市政府组织、沿线县区政府划定、向社会公告 · 查看 Lean 形式化](攀枝花市观音岩引水工程管理规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府组织、沿线县区政府划定、向社会公告。工程管理范围和保护范围由市人民政府组织沿线县（区）人民政府划定，并向社会公告。 -/
def boundaryProcedure (cityOrganizes routeCountiesDelimit publicAnnouncement : Bool) : Bool :=
  cityOrganizes && routeCountiesDelimit && publicAnnouncement

theorem boundaryProcedureRule (cityOrganizes routeCountiesDelimit : Bool) :
    boundaryProcedure cityOrganizes routeCountiesDelimit false = false := by
  simp [boundaryProcedure, Bool.and_false]

example : boundaryProcedure true true true = true := by decide
example : boundaryProcedure true true false = false := by decide
```

</details>

> 第七条　观音岩引水工程运营管理单位具体承担观音岩引水工程的日常管理和维护工作。主要职责是：
> （一）贯彻执行有关的法律、法规和方针政策，依法管理、保护、维修、养护观音岩引水工程，确保工程安全和正常运行；
> （二）按照水利工程管理要求，制定观音岩引水工程的日常管理制度，建立、健全安全生产责任制，做好工程的检查、巡查、观测，建立健全工程技术档案，加强标准化管理;
> （三）维修养护观音岩引水工程以及设施设备，保持工程设备完好，确保工程设施安全运行；
> （四）编制观音岩引水工程应急预案并定期进行应急演练,对发生的突发事件及时报告、做好应急处理工作；
> （五）按照节约用水的有关要求，编制年度用水计划，并按照批准的计划严格用水管理，实行计划供水；\
> （六）做好水资源保护和水生态建设工作；
> （七）按照规定计收并管理、使用水费；
> （八）做好业务培训，做好水利科技创新，推广应用水利先进技术，加强水利信息化建设与管理;
> （九）其他相关工作。

[第 7 条 · 编制年度用水计划、按批准计划管理用水、实行计划供水 · 查看 Lean 形式化](攀枝花市观音岩引水工程管理规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 编制年度用水计划、按批准计划管理用水、实行计划供水。工程运营管理单位应编制年度用水计划、按批准的计划严格管理用水并实行计划供水。 -/
def annualWaterManagement (annualPlan useFollowsApprovedPlan plannedSupply : Bool) : Bool :=
  annualPlan && useFollowsApprovedPlan && plannedSupply

theorem annualWaterManagementRule (annualPlan useFollowsApprovedPlan : Bool) :
    annualWaterManagement annualPlan useFollowsApprovedPlan false = false := by
  simp [annualWaterManagement, Bool.and_false]

example : annualWaterManagement true true true = true := by decide
example : annualWaterManagement true true false = false := by decide
```

</details>

> 第十三条　建设项目需要占用观音岩引水工程及其附属设施，或者对供水水源有不利影响的，建设单位或者个人应当事先征得观音岩引水工程运营管理单位同意，报有管辖权的水行政主管部门审批，并采取相应的补救措施;造成运行成本增加以及其他损失的，应当依法评估作价后给予补偿。

[第 13 条 · 占用或不利影响触发程序 · 查看 Lean 形式化](攀枝花市观音岩引水工程管理规定.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 占用或不利影响触发程序。建设项目需占用工程及其附属设施或对供水水源有不利影响时，应先征得运营单位同意，再报有管辖权的水行政主管部门审批，采取相应补救措施。 -/
def projectProcedureSatisfied (occupiesWorks adverseWaterSourceImpact priorConsent competentApproval remedialMeasures : Bool) : Bool :=
  !(occupiesWorks || adverseWaterSourceImpact) || (priorConsent && competentApproval && remedialMeasures)

theorem projectProcedureSatisfiedRule (priorConsent remedialMeasures : Bool) :
    projectProcedureSatisfied false true priorConsent false remedialMeasures = false := by
  simp [projectProcedureSatisfied, Bool.and_false]

example : projectProcedureSatisfied true false true true true = true := by decide
example : projectProcedureSatisfied false true true false true = false := by decide
```

</details>

### [四川攀枝花苏铁国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a)

索引公布日 2024-08-01。

> 第二十七条　本条例自2024年10月1日起施行。

[第 27 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20241001 day

theorem boundary : ¬ started 20240930 ∧ started 20241001 := by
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
| [攀枝花市地方立法条例](原文/攀枝花市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L57) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 7 条 · 并列行为核对](条文补录2301.lean#L26) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 9 条 · 主体许可行为](条文补录901.lean#L12) · [第 10 条 · 直接负责事项](条文补录801.lean#L11) · [第 11 条 · 明确事项核对](条文补录3001.lean#L12) · [第 12 条 · 制定编制主体](条文补录2201.lean#L12) · [第 13 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 14 条 · 办理管理主体](条文补录2201.lean#L25) · [第 15 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 16 条 · 列举情形之一](条文补录301.lean#L14) · [第 17 条 · 条件义务](条文补录401.lean#L41) · [第 18 条 · 适用语境与履行义务](条文补录14803.lean#L11) · [第 19 条 · 条件义务](条文补录401.lean#L54) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 21 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 26 条 · 并列行为核对](条文补录2301.lean#L40) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 指定事件之后的办理记录](条文补录14801.lean#L10) · [第 29 条 · 条件义务](条文补录401.lean#L67) · [第 30 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 33 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 35 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 37 条 · 条件义务](条文补录401.lean#L80) · [第 38 条 · 阶段义务](条文补录501.lean#L28) · [第 39 条 · 报告报送要求](条文补录2401.lean#L11) · [40](攀枝花市地方立法条例.lean#L13) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 42 条 · 事前授权分支核对](条文补录3701.lean#L54) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 44 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 45 条 · 指定事件之后的办理记录](条文补录14801.lean#L26) · [第 46 条 · 日数余量](条文补录001.lean#L14) · [第 47 条 · 条件义务](条文补录401.lean#L93) · [第 48 条 · 指定事件之后的办理记录](条文补录13601.lean#L26) · [第 51 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 52 条 · 主体许可行为](条文补录901.lean#L25) · [第 53 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 55 条 · 同句分段核对可选行为与可选行为](条文补录14802.lean#L12) · [第 56 条 · 日数余量](条文补录001.lean#L29) · [第 57 条 · 主体许可行为](条文补录901.lean#L38) · [第 58 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 59 条 · 条件许可行为](条文补录901.lean#L51) · [第 60 条 · 同句分段核对义务与可选行为](条文补录14802.lean#L30) · [第 61 条 · 施行日](条文补录14201.lean#L28) |
| [攀枝花市城市市容和环境卫生管理条例](原文/攀枝花市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [4](攀枝花市城市市容和环境卫生管理条例.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 8 条 · 并列三项任务](条文补录1101.lean#L13) · [第 9 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 10 条 · 标准规范核对](条文补录1401.lean#L26) · [第 11 条 · 分项义务](条文补录301.lean#L35) · [第 12 条 · 条件义务](条文补录401.lean#L106) · [第 13 条 · 禁止](行为规范001.lean#L64) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 15 条 · 禁止](行为规范001.lean#L68) · [第 16 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 17 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 19 条 · 义务](行为规范001.lean#L72) · [第 20 条 · 并列行为核对](条文补录2301.lean#L54) · [21](攀枝花市城市市容和环境卫生管理条例.lean#L26) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 23 条 · 并列行为核对](条文补录2301.lean#L68) · [第 24 条 · 禁止行为](条文补录001.lean#L43) · [第 25 条 · 并列行为核对](条文补录2301.lean#L82) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 27 条 · 并列两项任务](条文补录1101.lean#L26) · [第 28 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L76) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 32 条 · 直接负责事项](条文补录801.lean#L26) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 35 条 · 义务](行为规范001.lean#L80) · [第 36 条 · 禁止](行为规范001.lean#L84) · [第 37 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [38](攀枝花市城市市容和环境卫生管理条例.lean#L47) · [第 39 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 40 条 · 主体许可行为](条文补录901.lean#L64) · [第 41 条 · 并列两项任务](条文补录1101.lean#L39) · [第 42 条 · 责任转致核对](条文补录3301.lean#L26) · [第 43 条 · 罚款区间](条文补录001.lean#L64) · [第 44 条 · 罚款区间](条文补录001.lean#L87) · [第 45 条 · 罚款区间](数值规则.lean#L11) · [第 46 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 47 条 · 施行日](条文补录14201.lean#L45) |
| [攀枝花市安宁河流域保护条例](原文/攀枝花市安宁河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19) | 70 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范001.lean#L110) · [6](攀枝花市安宁河流域保护条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L114) · [第 8 条 · 义务](行为规范001.lean#L118) · [第 9 条 · 义务](行为规范001.lean#L122) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 11 条 · 周期办理](条文补录1201.lean#L26) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 13 条 · 条件禁止](条文补录401.lean#L145) · [第 14 条 · 分句条件义务](条文补录601.lean#L40) · [第 15 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 16 条 · 会同办理](条文补录1201.lean#L39) · [第 17 条 · 阶段义务](条文补录501.lean#L41) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 19 条 · 义务限定核对·依据或标准](条文补录10001.lean#L75) · [第 20 条 · 义务](行为规范001.lean#L126) · [第 21 条 · 分项禁止](条文补录301.lean#L75) · [第 22 条 · 义务](行为规范001.lean#L130) · [第 23 条 · 义务](行为规范001.lean#L134) · [第 24 条 · 义务](行为规范001.lean#L138) · [第 25 条 · 义务](行为规范001.lean#L142) · [26](攀枝花市安宁河流域保护条例.lean#L31) · [第 27 条 · 分句条件义务](条文补录601.lean#L53) · [第 28 条 · 义务](行为规范001.lean#L146) · [第 29 条 · 义务](行为规范001.lean#L150) · [第 30 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 32 条 · 义务](行为规范001.lean#L154) · [第 33 条 · 义务](行为规范001.lean#L158) · [34](攀枝花市安宁河流域保护条例.lean#L46) · [35](攀枝花市安宁河流域保护条例.lean#L63) · [第 36 条 · 义务](行为规范001.lean#L162) · [第 37 条 · 义务](行为规范001.lean#L166) · [第 38 条 · 加强工作](条文补录1701.lean#L25) · [39](攀枝花市安宁河流域保护条例.lean#L78) · [第 40 条 · 义务](行为规范001.lean#L170) · [第 41 条 · 明确事项核对](条文补录3001.lean#L25) · [第 42 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 43 条 · 义务](行为规范001.lean#L174) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 45 条 · 义务](行为规范001.lean#L178) · [第 46 条 · 义务](行为规范001.lean#L182) · [第 47 条 · 义务](行为规范001.lean#L186) · [第 48 条 · 义务](行为规范001.lean#L190) · [第 49 条 · 义务](行为规范001.lean#L194) · [第 50 条 · 义务](行为规范001.lean#L198) · [第 51 条 · 义务](行为规范001.lean#L202) · [第 52 条 · 义务](行为规范001.lean#L206) · [第 53 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 54 条 · 义务](行为规范001.lean#L210) · [第 55 条 · 义务](行为规范001.lean#L214) · [第 56 条 · 义务](行为规范001.lean#L218) · [第 57 条 · 义务](行为规范001.lean#L222) · [第 58 条 · 义务](行为规范001.lean#L226) · [第 59 条 · 义务](行为规范001.lean#L230) · [第 60 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 61 条 · 鼓励事项](条文补录1501.lean#L54) · [第 62 条 · 阶段义务](条文补录501.lean#L54) · [第 63 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 64 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 65 条 · 义务](行为规范001.lean#L234) · [第 66 条 · 明示主体的整句履行义务](条文补录15003.lean#L11) · [第 67 条 · 法律法规转致](条文补录1001.lean#L78) · [第 68 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 69 条 · 罚款区间](数值规则.lean#L37) · [第 70 条 · 施行日](条文补录001.lean#L201) |
| [攀枝花市森林草原防灭火条例](原文/攀枝花市森林草原防灭火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](攀枝花市森林草原防灭火条例.lean#L11) · [3](攀枝花市森林草原防灭火条例.lean#L26) · [4](攀枝花市森林草原防灭火条例.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [7](攀枝花市森林草原防灭火条例.lean#L56) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 9 条 · 义务](行为规范001.lean#L241) · [10](攀枝花市森林草原防灭火条例.lean#L71) · [第 12 条 · 首项核对明列职责](条文补录17501.lean#L12) · [第 13 条 · 指定主体实际经办的核对](条文补录15002.lean#L10) · [第 14 条 · 义务](行为规范001.lean#L245) · [第 15 条 · 条件义务](条文补录401.lean#L158) · [第 16 条 · 明确事项核对](条文补录3001.lean#L38) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 18 条 · 可选决策程序](条文补录3101.lean#L82) · [第 19 条 · 义务](行为规范001.lean#L249) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 22 条 · 两项禁止](条文补录601.lean#L79) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 25 条 · 可选办理方式](条文补录3101.lean#L96) · [第 26 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 27 条 · 主体许可行为](条文补录901.lean#L90) · [第 29 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 30 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 33 条 · 禁止行为](条文补录001.lean#L214) · [第 34 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 35 条 · 立即办理](条文补录1201.lean#L78) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 37 条 · 明示主体的整句履行义务](条文补录15003.lean#L28) · [第 38 条 · 阶段义务](条文补录501.lean#L67) · [第 39 条 · 并列行为核对](条文补录2301.lean#L96) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 41 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 43 条 · 及时办理](条文补录1201.lean#L91) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 45 条 · 责任转致核对](条文补录3301.lean#L54) · [第 46 条 · 罚款区间](条文补录001.lean#L233) · [第 47 条 · 罚款区间](条文补录001.lean#L246) · [第 48 条 · 罚款区间](数值规则.lean#L50) · [第 50 条 · 施行日](条文补录001.lean#L259) |
| [攀枝花市观音岩引水工程管理规定](原文/攀枝花市观音岩引水工程管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [3](攀枝花市观音岩引水工程管理规定.lean#L11) · [4](攀枝花市观音岩引水工程管理规定.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L256) · [第 6 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [7](攀枝花市观音岩引水工程管理规定.lean#L41) · [第 8 条 · 并列两项任务](条文补录1101.lean#L65) · [第 9 条 · 政策表述与资格](条文补录1901.lean#L69) · [第 10 条 · 表彰奖励适用对象核对](条文补录4801.lean#L27) · [第 11 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 12 条 · 标准规范核对](条文补录1401.lean#L52) · [13](攀枝花市观音岩引水工程管理规定.lean#L65) · [第 14 条 · 明示同意或批准门槛核对](条文补录6901.lean#L10) · [第 15 条 · 两项禁止](条文补录601.lean#L118) · [第 18 条 · 适用语境与禁止行为](条文补录15003.lean#L45) · [第 19 条 · 条件下的义务与禁止](条文补录601.lean#L131) · [第 20 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 21 条 · 罚款区间](条文补录001.lean#L272) · [第 22 条 · 罚款区间](数值规则.lean#L63) · [第 23 条 · 罚款区间](条文补录001.lean#L287) · [第 24 条 · 罚款区间](条文补录001.lean#L302) · [第 25 条 · 罚款区间](条文补录001.lean#L317) · [第 26 条 · 罚款区间](条文补录001.lean#L332) · [第 28 条 · 可选参照与事项核对](条文补录8501.lean#L81) · [第 29 条 · 施行日](条文补录001.lean#L347) |
| [四川攀枝花苏铁国家级自然保护区条例](原文/四川攀枝花苏铁国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d616940191df04759f1d4a) | 27 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 5 条 · 鼓励事项](条文补录1501.lean#L12) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 7 条 · 并列义务](条文补录401.lean#L15) · [第 8 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L38) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [第 18 条 · 阶段义务](条文补录501.lean#L15) · [第 19 条 · 义务](行为规范001.lean#L42) · [第 20 条 · 可选行为记录](条文补录9901.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L46) · [第 22 条 · 义务](行为规范001.lean#L50) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 25 条 · 法律法规转致](条文补录1001.lean#L13) · [第 26 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [27](施行日期.lean#L1) |
| [攀枝花市噪声污染防治条例](原文/攀枝花市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 鼓励事项](条文补录1501.lean#L26) · [第 8 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 9 条 · 加强工作](条文补录1701.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L16) · [第 11 条 · 活动期间的办理记录](条文补录13601.lean#L10) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L20) · [第 14 条 · 条件义务](条文补录401.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L24) · [第 16 条 · 分句条件义务](条文补录601.lean#L14) · [第 17 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 20 条 · 符合要求核对](条文补录3801.lean#L12) · [第 21 条 · 义务限定核对·行为方式](条文补录10001.lean#L12) · [第 22 条 · 明示途径核对](条文补录2701.lean#L12) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 24 条 · 明示途径核对](条文补录2701.lean#L25) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 26 条 · 法律法规转致](条文补录1001.lean#L26) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 施行日](条文补录14201.lean#L14) |
| [攀枝花市城市绿化条例](原文/攀枝花市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L91) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 主体许可行为](条文补录901.lean#L77) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L95) · [第 9 条 · 条件义务](条文补录401.lean#L119) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 11 条 · 比例下限](条文补录101.lean#L13) · [第 12 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 14 条 · 比例下限](条文补录101.lean#L32) · [第 15 条 · 条件义务](条文补录401.lean#L132) · [第 16 条 · 日数余量](条文补录001.lean#L102) · [第 17 条 · 数量下限](条文补录101.lean#L46) · [第 19 条 · 义务](行为规范001.lean#L99) · [第 20 条 · 义务](行为规范001.lean#L103) · [第 21 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 22 条 · 列举情形之一](条文补录301.lean#L56) · [第 23 条 · 普遍禁止](条文补录701.lean#L14) · [第 24 条 · 数量上限](条文补录101.lean#L59) · [第 25 条 · 任一情形](条文补录001.lean#L117) · [第 26 条 · 禁止行为](条文补录001.lean#L133) · [第 27 条 · 罚款区间](条文补录001.lean#L158) · [第 29 条 · 罚款区间](数值规则.lean#L24) · [第 30 条 · 倍数罚款](条文补录101.lean#L73) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 32 条 · 罚款区间](条文补录001.lean#L171) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 35 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 36 条 · 施行日](条文补录001.lean#L188) |
| [攀枝花市文明行为促进条例](原文/攀枝花市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 规定要求核对](条文补录1401.lean#L39) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 25 条 · 分句条件义务](条文补录601.lean#L66) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 28 条 · 鼓励事项](条文补录1501.lean#L82) · [第 29 条 · 并列三项任务](条文补录1101.lean#L52) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 31 条 · 义务](行为规范001.lean#L31) · [第 32 条 · 制定文件](条文补录1601.lean#L90) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 34 条 · 村居委员会职责](条文补录701.lean#L27) · [第 35 条 · 办理程度核对](条文补录2501.lean#L78) · [第 36 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 37 条 · 及时办理](条文补录1201.lean#L52) · [第 38 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 39 条 · 责任转致核对](条文补录3301.lean#L40) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 41 条 · 施行日](条文补录14401.lean#L14) |
