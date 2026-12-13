# 贺州市地方性法规

[返回广西壮族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 509 / 509 个可计条号，其中 496 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [贺州市停车场建设和管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a)

索引公布日 2018-12-06，施行日 2019-01-01。

> 第二十三条　利用人民防空工程设置停车场，不得影响其防空效能。

[第 23 条 · 利用人防工程设停车场的限制 · 查看 Lean 形式化](贺州市停车场建设和管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用人防工程设停车场的限制。只有利用人防工程设置停车场且已认定影响防空效能时，才命中本条禁止情形。影响与否须另行确认，未确认时保留未知结果。 -/
def prohibitedParkingUse (civilDefenceWorks establishesParking : Bool)
    (impairsFunction : Option Bool) : Option Bool :=
  if civilDefenceWorks && establishesParking then impairsFunction else some false

theorem parkingImpactUnknown : prohibitedParkingUse true true none = none := rfl
example : prohibitedParkingUse true true (some true) = some true := rfl
example : prohibitedParkingUse true true (some false) = some false := rfl
example : prohibitedParkingUse false true (some true) = some false := rfl
```

</details>

> 第二十五条　由政府投资建设的公共停车场，按照公共资源市场配置的有关规定确定经营管理主体；由社会资本投资建设的公共停车场，按照“谁投资、谁建设、谁经营、谁受益”的原则确定经营管理主体。

[第 25 条 · 公共停车场经营管理主体 · 查看 Lean 形式化](贺州市停车场建设和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共停车场经营管理主体。政府投资依公共资源市场配置规定确定主体，社会资本投资依投资、建设、经营、受益主体一致原则确定。 -/
def article25SelectionConforms (governmentFunded allocatedUnderRules
    investorBuilds investorOperates investorBenefits : Bool) : Bool :=
  if governmentFunded then allocatedUnderRules
  else investorBuilds && investorOperates && investorBenefits

theorem article25_socialCapitalRequiresOperatorAndBeneficiary
    (allocated builds operates benefits : Bool)
    (h : article25SelectionConforms false allocated builds operates benefits = true) :
    operates = true ∧ benefits = true := by
  cases builds <;> cases operates <;> cases benefits <;>
    simp_all [article25SelectionConforms]

example : article25SelectionConforms true true false false false = true := by decide
example : article25SelectionConforms true false true true true = false := by decide
example : article25SelectionConforms false false true true true = true := by decide
example : article25SelectionConforms false true true true false = false := by decide
```

</details>

### [贺州市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e)

索引公布日 2019-10-14，施行日 2020-01-01。

> 第三十四条　有关部门及其工作人员在农贸市场规划、建设和监督管理工作中失职渎职、徇私舞弊、滥用职权、贪污受贿或者存在其他违法违规行为的，对负有责任的主管人员和其他直接责任人员，由其所在单位或者有关机关依法给予处分;构成犯罪的，依法追究刑事责任。

[第 34 条 · 农贸市场工作中的责任追究 · 查看 Lean 形式化](贺州市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场工作中的责任追究。对失职渎职等违法违规行为负有主管责任或其他直接责任的人员依法处分，构成犯罪时依法追究刑事责任。 -/
def article34Consequences (coveredWork violation responsibleSupervisor
    directlyResponsible constitutesCrime : Bool) : Bool × Bool :=
  let discipline := coveredWork && violation && (responsibleSupervisor || directlyResponsible)
  (discipline, discipline && constitutesCrime)

theorem article34_criminalConductTriggersBothConsequences
    (directlyResponsible : Bool) :
    article34Consequences true true true directlyResponsible true = (true, true) := by
  simp [article34Consequences]

example : article34Consequences true true false true false = (true, false) := by decide
example : article34Consequences true true false false true = (false, false) := by decide
```

</details>

> 第三十五条　本条例下列用语的含义：
> 农贸市场，指依法设立，由市场开办者提供固定场所和相应设施、市场经营管理者实施经营管理、场内经营者在其中公开进行农产品、农副产品交易的场所。
> 市场开办者，指投资开办农贸市场的企业、事业单位、社会团体、其他组织或者个人。
> 市场经营管理者，指依法设立，从事农贸市场经营、服务和管理的企业法人、事业单位或者其他组织。
> 场内经营者，指在农贸市场内从事经营活动的企业、个体工商户、自然人或者其他组织。

[第 35 条 · 农贸市场及参与者的术语 · 查看 Lean 形式化](贺州市农贸市场管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场及参与者的术语。分别刻画农贸市场、市场开办者、市场经营管理者和场内经营者的成立要件及主体类型。 -/
inductive Article35Entity
  | enterprise | corporateEnterprise | publicInstitution | socialGroup
  | otherOrganization | individual | individualBusiness
  deriving DecidableEq

def article35Market (lawfullyEstablished fixedSiteFromFounder facilitiesFromFounder
    managedByOperator publicAgriculturalTradeByVendors : Bool) : Bool :=
  lawfullyEstablished && fixedSiteFromFounder && facilitiesFromFounder &&
    managedByOperator && publicAgriculturalTradeByVendors

def article35Founder (entity : Article35Entity) (investsAndEstablishes : Bool) : Bool :=
  investsAndEstablishes && (entity != .individualBusiness)

def article35Manager (entity : Article35Entity)
    (lawfullyEstablished operates serves manages : Bool) : Bool :=
  lawfullyEstablished && operates && serves && manages &&
    (entity == .corporateEnterprise || entity == .publicInstitution ||
      entity == .otherOrganization)

def article35Vendor (entity : Article35Entity) (tradesInMarket : Bool) : Bool :=
  tradesInMarket && (entity == .enterprise || entity == .corporateEnterprise ||
    entity == .individualBusiness || entity == .individual ||
    entity == .otherOrganization)

theorem article35_marketRequiresFacilities (lawful site managed trade : Bool) :
    article35Market lawful site false managed trade = false := by
  simp [article35Market]

example : article35Market true true true true true = true := by decide
example : article35Market true true false true true = false := by decide
example : article35Founder .socialGroup true = true := by decide
example : article35Founder .socialGroup false = false := by decide
example : article35Manager .corporateEnterprise true true true true = true := by decide
example : article35Manager .enterprise true true true true = false := by decide
example : article35Vendor .individualBusiness true = true := by decide
example : article35Vendor .individualBusiness false = false := by decide
```

</details>

### [贺州市历史文化街区和历史建筑保护条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e)

索引公布日 2022-02-08，施行日 2022-03-01。

> 第十二条　建成五十年以上且未公布为文物保护单位，也未登记为不可移动文物的建筑物、构筑物，符合下列条件之一的，可以认定为历史建筑：
> （一）反映贺州历史文化和民俗传统，具有特定时代特征和地域特色的；
> （二）建筑样式、结构、材料、施工工艺或者工程技术反映地域建筑历史文化特点、艺术特色或者具有科学研究价值的；
> （三）与重要政治、经济、文化、军事等历史事件或者著名人物有关，具有纪念意义的；
> （四）作坊、商铺、厂房、仓库、码头和桥梁等在地方发展史上具有代表性的；
> （五）其他具有历史文化意义的。
> 对建成三十年以上不满五十年，具有特殊历史、文化、纪念或者教育意义，突出反映地方时代特点的建筑物、构筑物，也可以认定为历史建筑。

[第 12 条 · 历史建筑认定的年限和条件 · 查看 Lean 形式化](贺州市历史文化街区和历史建筑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑认定的年限和条件。年满五十年适用未公布、未登记和至少一项列举特征条件；三十年至不满五十年适用特殊意义和地方时代特点条件。 -/
def eligibleHistoricBuilding (years : Nat)
    (listed registered qualifyingFeature specialSignificance localPeriodCharacter : Bool) : Bool :=
  (decide (50 ≤ years) && !listed && !registered && qualifyingFeature) ||
  (decide (30 ≤ years ∧ years < 50) && specialSignificance && localPeriodCharacter)

theorem thirtyYearsQualifiesUnderSecondParagraph :
    eligibleHistoricBuilding 30 false false false true true = true := by decide

example : eligibleHistoricBuilding 29 false false true true true = false := by decide
example : eligibleHistoricBuilding 50 false false true false false = true := by decide
example : eligibleHistoricBuilding 50 true false true true true = false := by decide
```

</details>

> 第二十四条　历史文化街区保护范围内的消防设施和消防通道，应当按照有关消防技术标准和规范设置。确因历史文化街区保护需要，无法按照标准和规范设置的，由消防主管部门会同住房城乡建设主管部门制订相应的防火安全保障方案。

[第 24 条 · 保护冲突情形下的部门协同程序 · 查看 Lean 形式化](贺州市历史文化街区和历史建筑保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护冲突情形下的部门协同程序。在历史文化街区保护范围内，确因保护需要而无法按标准设置时，触发两个主管部门共同制订方案的程序。 -/
def requiresJointPlan (withinArea protectionNeed standardsFeasible : Bool) : Bool :=
  withinArea && protectionNeed && !standardsFeasible

theorem standardsFeasibleDoesNotTriggerJointPlan :
    requiresJointPlan true true true = false := by decide

example : requiresJointPlan true true false = true := by decide
example : requiresJointPlan true false false = false := by decide
```

</details>

> 第三十二条　历史建筑保护实行保护责任人制度，保护责任人按照以下规定确定：
> （一）国有历史建筑，其管理人为保护责任人。
> （二）非国有历史建筑，其所有权人为保护责任人；所有权人不明的，管理人为保护责任人；没有管理人的，其使用人为保护责任人；所有权人、管理人、使用人另有约定的，从其约定。所有权人、管理人、使用人均不明确的，由市、县人民政府指定保护责任人。

[第 32 条 · 历史建筑保护责任人的确定顺序 · 查看 Lean 形式化](贺州市历史文化街区和历史建筑保护条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑保护责任人的确定顺序。国有建筑由管理人负责；非国有建筑优先依约，无约定时依次按所有权人、管理人、使用人确定，均无法确定时由市县人民政府指定。 -/
inductive ProtectionRole where
  | manager | owner | user | agreed | governmentAppointee
  deriving DecidableEq

def protectionRole (stateOwned agreement ownerKnown managerKnown userKnown : Bool) :
    ProtectionRole :=
  if stateOwned then .manager
  else if agreement then .agreed
  else if ownerKnown then .owner
  else if managerKnown then .manager
  else if userKnown then .user
  else .governmentAppointee

theorem managerWhenOwnerUnknown (occupied : Bool) :
    protectionRole false false false true occupied = .manager := by
  cases occupied <;> decide

example : protectionRole false false false false false = .governmentAppointee := by decide
example : protectionRole false true true true true = .agreed := by decide
example : protectionRole false false true true true ≠ .manager := by decide
```

</details>

### [贺州市城市地下管线管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000)

索引公布日 2023-10-08，施行日 2023-11-01。

> 第二条　本条例适用于本市城市规划区内地下管线的规划、建设、运行维护以及档案信息管理等活动。
> 企事业单位、居民住宅区等用地红线范围内自用的生产生活地下管线，国防工业、军事和铁路专用地下管线的管理，依照有关法律、法规执行。

[第 2 条 · 适用范围 · 查看 Lean 形式化](贺州市城市地下管线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。城市规划区内的有关地下管线管理活动原则上适用本条例，自用及依法另管的专用管线除外 -/
def pipelineRegulationApplies (inPlanningArea listedActivity privateUseInsidePlot specialPurpose : Bool) : Bool :=
  inPlanningArea && listedActivity && !privateUseInsidePlot && !specialPurpose

theorem privatePlotPipelineOutsideGeneralScope (area activity special : Bool) : pipelineRegulationApplies area activity true special = false := by
  simp [pipelineRegulationApplies]

example : pipelineRegulationApplies true true false false = true := by decide
example : pipelineRegulationApplies true true true false = false := by decide
```

</details>

> 第三条　本条例所称地下管线，是指建设于城市地下的供水、排水、燃气、热力、电力、通信、交通信号、广播电视、公共视频监控、工业等管线及其附属设施，包括用于集中敷设地下管线的综合管廊。

[第 3 条 · 术语范围 · 查看 Lean 形式化](贺州市城市地下管线管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 术语范围。城市地下的列举管线、附属设施和用于集中敷设的综合管廊纳入地下管线定义 -/
def isUrbanUndergroundPipeline (urbanUnderground listedLine accessory corridorForConsolidatedLaying : Bool) : Bool :=
  urbanUnderground && (listedLine || accessory || corridorForConsolidatedLaying)

theorem consolidatedCorridorCountsAsPipeline (line accessory : Bool) : isUrbanUndergroundPipeline true line accessory true = true := by
  simp [isUrbanUndergroundPipeline]

example : isUrbanUndergroundPipeline true false true false = true := by decide
example : isUrbanUndergroundPipeline true false false false = false := by decide
```

</details>

> 第三十一条　管线单位负责所属地下管线的运行维护，履行以下职责：
> （一）按照有关规定和标准设置安全技术防范设施，定期进行地下管线运行状态评估，严格执行安全技术规程；
> （二）对地下管线进行日常巡查和定期维护，做好巡查和维护记录，发现地下管线及其附属设施破损、老化、缺失的，应当及时修复或者更新，消除安全隐患；
> （三）对地下管线安全风险较大的区段和场所进行重点监测监控；
> （四）按照应急预案要求，定期开展应急演练；发生管线事故后，按照预案组织实施抢修，并向地下管线行业主管部门和其他有关部门报告；
> （五）法律、法规规定的其他职责。
> 地下管线工程项目移交完成之前，除另有约定外，由地下管线工程建设单位负责维护管理。

[第 31 条 · 移交前维护管理 · 查看 Lean 形式化](贺州市城市地下管线管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 移交前维护管理。工程移交完成前由建设单位负责维护管理，有另行约定时适用约定 -/
def constructionUnitMaintainsBeforeHandover (handoverComplete alternativeAgreement : Bool) : Bool :=
  !handoverComplete && !alternativeAgreement

theorem maintenanceDefaultsToConstructionUnit  : constructionUnitMaintainsBeforeHandover false false = true := by
  decide

example : constructionUnitMaintainsBeforeHandover false false = true := by decide
example : constructionUnitMaintainsBeforeHandover false true = false := by decide
```

</details>

### [贺州市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6)

索引公布日 2021-02-02，施行日 2021-03-01。

> 第五条　市城市绿化行政主管部门主管全市的城市绿化工作，履行以下职责：
> （一）会同有关部门编制并组织实施本市城市绿化规划，负责拟订或者制定城市绿化建设和管理的各项制度；
> （二）负责指导城市绿化科学技术的研究、应用和推广，拟订或者制定城市绿化养护技术规范和标准，定期发布树木品种种植指引；
> （三）对绿地类别、分布、权属、管理养护责任人等情况进行定期普查，建立完善相关档案；
> （四）建立城市绿化植物病虫害疫情监测、预报网络，编制灾害事件应急预案，健全城市绿化植物病虫害预警预防控制体系；
> （五）法律、法规规定的其他职责。
> 城区城市绿化行政主管部门在市城市绿化行政主管部门的指导下，负责本辖区职责范围内的城市绿化工作。
> 发展改革、自然资源、财政、住房城乡建设、林业、生态环境、农业农村、水利、交通运输、公安、应急管理等部门，按照各自职责，共同做好城市绿化的相关工作。

[第 5 条 · 城区主管部门的属地职责 · 查看 Lean 形式化](贺州市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城区主管部门的属地职责。城区城市绿化主管部门在市主管部门指导下负责本辖区职责范围内的工作。 -/
def districtGreeningDuty (withinDistrict withinPortfolio : Bool) : Bool :=
  withinDistrict && withinPortfolio

theorem outsidesDistrictRemainsOutsideDuty (p : Bool) :
    districtGreeningDuty false p = false := by cases p <;> decide

example : districtGreeningDuty true true = true := by decide
example : districtGreeningDuty true false = false := by decide
```

</details>

> 第十三条　具备绿化条件的室外公共停车场、停车位，应当配植庇荫乔木、绿化隔离带、铺设植草地坪，建成生态停车场、停车位。

[第 13 条 · 具备绿化条件的室外公共停车场和停车位 · 查看 Lean 形式化](贺州市城市绿化条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具备绿化条件的室外公共停车场和停车位。具备绿化条件的室外公共停车场和停车位须配植庇荫乔木、绿化隔离带并铺设植草地坪。 -/
def meetsParkingGreening (outdoorPublic feasible trees buffer grass : Bool) : Bool :=
  !(outdoorPublic && feasible) || (trees && buffer && grass)

theorem grassPavingRequired : meetsParkingGreening true true true true false = false := by decide

example : meetsParkingGreening true true true true true = true := by decide
example : meetsParkingGreening true false false false false = true := by decide
```

</details>

> 第十九条　城市绿地的管理养护责任人按照属地管理原则确定：
> （一）政府投资建设的绿地，在工程质保期内由建设单位负责管理养护。工程质保期满后，经验收合格移交城市绿化行政主管部门指定或者委托的单位管理养护；
> （二）单位土地使用权范围内的绿地，由该单位负责管理养护；
> （三）居住区绿地，由业主或者业主委托的物业服务企业负责管理养护；
> （四）建设工程范围内保留的绿地，在建设期间由建设单位负责管理养护；
> （五）城市规划区内集体所有的绿地，由该集体负责管理养护。
> 前款规定以外的城市绿地，由城市绿化行政主管部门指定或者委托管理养护责任人。

[第 19 条 · 政府投资建设绿地的养护移交 · 查看 Lean 形式化](贺州市城市绿化条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资建设绿地的养护移交。政府投资绿地在质保期内由建设单位养护。质保期满且验收合格后办理移交。 -/
def readyForGreenSpaceHandover (governmentFunded expired accepted : Bool) : Bool :=
  governmentFunded && expired && accepted

theorem warrantyExpiryRequired :
    readyForGreenSpaceHandover true false true = false := by decide

example : readyForGreenSpaceHandover true true true = true := by decide
example : readyForGreenSpaceHandover true true false = false := by decide
```

</details>

> 第二十条　绿地管理养护责任人应当按照城市绿化管理养护技术规范和养护标准进行管理和养护，并接受城市绿化行政主管部门的监督和技术指导，履行以下管理养护责任：
> （一）合理充分利用绿化空间，提高绿化品质和绿化覆盖率；
> （二）适时补植更新死亡缺株的绿化植物；
> （三）及时防治病虫害；
> （四）及时修复损坏的绿化设施；
> （五）按照兼顾安全和树木正常生长的原则，定期对树木进行修剪。

[第 20 条 · 养护技术规范、标准及主管部门监督指导 · 查看 Lean 形式化](贺州市城市绿化条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养护技术规范、标准及主管部门监督指导。养护应遵守技术规范和养护标准，并接受主管部门监督及技术指导。 -/
def meetsMaintenanceOversight (specifications standards supervision guidance : Bool) : Bool :=
  specifications && standards && supervision && guidance

theorem supervisionRequired : meetsMaintenanceOversight true true false true = false := by decide

example : meetsMaintenanceOversight true true true true = true := by decide
example : meetsMaintenanceOversight true true true false = false := by decide
```

</details>

### [贺州市秸秆露天禁烧和综合利用条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d)

索引公布日 2023-10-08，施行日 2023-10-15。

> 第十五条　禁止在秸秆全时禁烧区和限时禁烧区禁烧的时段内露天焚烧秸秆，但经检疫确需焚烧的病虫害秸秆除外。
> 县（区）人民政府农业农村主管部门应当及时对病虫害秸秆进行检疫，确需露天焚烧的，由乡镇人民政府、街道办事处组织就地焚烧并报告县（区）人民政府生态环境主管部门。

[第 15 条 · 秸秆露天焚烧的禁烧时空条件及法定例外 · 查看 Lean 形式化](贺州市秸秆露天禁烧和综合利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 秸秆露天焚烧的禁烧时空条件及法定例外。全时禁烧区或限时禁烧区的禁烧时段内禁止露天焚烧秸秆，但已检疫并认定确需焚烧的病虫害秸秆除外。 -/
def strawBurningProhibited (permanentZone timedZone restrictedHours statutoryException : Bool) :
    Bool :=
  (permanentZone || (timedZone && restrictedHours)) && !statutoryException

theorem timedZoneProhibitionDuringRestrictedHours :
    strawBurningProhibited false true true false = true := by decide

example : strawBurningProhibited false true false false = false := by decide
example : strawBurningProhibited true false false false = true := by decide
example : strawBurningProhibited true false false true = false := by decide
```

</details>

### [贺州市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba)

索引公布日 2026-08-06，施行日 2026-08-06。

> 第二条　本市地方性法规的制定、修改、废止和解释适用本条例。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](贺州市立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。本市地方性法规的制定、修改、废止和解释适用本条例 -/
def localLegislativeProcedureApplies (cityLocalRegulation enact amend repeal interpret : Bool) : Bool :=
  cityLocalRegulation && (enact || amend || repeal || interpret)

theorem localInterpretationWithinScope (enact amend repeal : Bool) : localLegislativeProcedureApplies true enact amend repeal true = true := by
  simp [localLegislativeProcedureApplies]

example : localLegislativeProcedureApplies true false false false true = true := by decide
example : localLegislativeProcedureApplies false true true true true = false := by decide
```

</details>

> 第八条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该地方性法规的基本原则相抵触。

[第 8 条 · 闭会期间修改权限 · 查看 Lean 形式化](贺州市立法条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间修改权限。闭会期间部分补充修改市人民代表大会制定的法规不得抵触基本原则 -/
def standingCommitteeMayPartiallyAmend (inRecess enactedByCityCongress partialChange conflictsWithPrinciples : Bool) : Bool :=
  inRecess && enactedByCityCongress && partialChange && !conflictsWithPrinciples

theorem conflictBarsRecessAmendment (recess enacted partialChange : Bool) : standingCommitteeMayPartiallyAmend recess enacted partialChange true = false := by
  simp [standingCommitteeMayPartiallyAmend]

example : standingCommitteeMayPartiallyAmend true true true false = true := by decide
example : standingCommitteeMayPartiallyAmend true true true true = false := by decide
```

</details>

> 第二十三条　向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章规定的有关程序审议后，决定提请市人民代表大会审议的，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
> 常务委员会依照前款规定审议法规案，应当通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈。

[第 23 条 · 法规案前置审议 · 查看 Lean 形式化](贺州市立法条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规案前置审议。闭会期间先交常务委员会，依程序审议并决定提请时由常委会或提案人向大会全体说明，审议中须多形式征求代表意见并反馈 -/
def recessBillReviewDuties (initiallyPresentedDuringRecess chapterFourReview submittedToCongress : Bool) : Bool × Bool :=
  (initiallyPresentedDuringRecess && chapterFourReview, initiallyPresentedDuringRecess && chapterFourReview && submittedToCongress)

theorem reviewAndReferralTriggerBothDuties  : recessBillReviewDuties true true true = (true, true) := by
  decide

example : recessBillReviewDuties true true true = (true, true) := by decide
example : recessBillReviewDuties true true false = (true, false) := by decide
```

</details>

> 第五十条　常务委员会会议表决未获通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出，由主任会议决定是否列入会议议程。

[第 50 条 · 法规案重新提出 · 查看 Lean 形式化](贺州市立法条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规案重新提出。未获通过而提案人认为必须制定的可依程序重新提出，由主任会议决定是否列入议程 -/
def resubmittedBillAgendaDecision (failedStandingCommitteeVote proposerFindsNecessary resubmittedByProcedure : Bool) : Bool :=
  failedStandingCommitteeVote && proposerFindsNecessary && resubmittedByProcedure

theorem qualifyingResubmissionGoesToChairs  : resubmittedBillAgendaDecision true true true = true := by
  decide

example : resubmittedBillAgendaDecision true true true = true := by decide
example : resubmittedBillAgendaDecision true true false = false := by decide
```

</details>

> 第五十七条　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会，县（区）人民代表大会常务委员会可以书面向市人民代表大会常务委员会提出地方性法规解释的要求。

[第 57 条 · 提出解释要求 · 查看 Lean 形式化](贺州市立法条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提出解释要求。列举机关可以书面向市人民代表大会常务委员会提出解释要求 -/
def qualifyingInterpretationRequest (listedInstitution inWriting addressedToStandingCommittee : Bool) : Bool :=
  listedInstitution && inWriting && addressedToStandingCommittee

theorem oralInterpretationRequestFailsWrittenCondition (institution addressee : Bool) : qualifyingInterpretationRequest institution false addressee = false := by
  simp [qualifyingInterpretationRequest]

example : qualifyingInterpretationRequest true true true = true := by decide
example : qualifyingInterpretationRequest true false true = false := by decide
```

</details>

> 第五十八条　对地方性法规解释的要求，需要进行解释的，由常务委员会法制工作机构会同有关的专门委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
> 不需要进行解释的，由常务委员会法制工作机构研究拟定不予解释的意见，由主任会议决定答复要求人。

[第 58 条 · 解释要求的办理 · 查看 Lean 形式化](贺州市立法条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 解释要求的办理。需要解释时联合拟订草案并决定列入常委会议程，无需解释时拟定不予解释意见并决定答复 -/
def interpretationRequestProcedure (requestReceived interpretationNeeded : Bool) : Bool × Bool :=
  (requestReceived && interpretationNeeded, requestReceived && !interpretationNeeded)

theorem unneededInterpretationUsesReplyProcedure  : interpretationRequestProcedure true false = (false, true) := by
  decide

example : interpretationRequestProcedure true true = (true, false) := by decide
example : interpretationRequestProcedure true false = (false, true) := by decide
```

</details>

> 第六十一条　地方性法规解释与该法规具有同等效力。

[第 61 条 · 法规解释效力 · 查看 Lean 形式化](贺州市立法条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规解释效力。以被解释法规的效力表示该法规解释的效力 -/
def regulationAndInterpretationEffect (regulationEffect : Nat) : Nat × Nat :=
  (regulationEffect, regulationEffect)

theorem interpretationEffectMatchesRegulation (effect : Nat) : (regulationAndInterpretationEffect effect).2 = (regulationAndInterpretationEffect effect).1 := by
  rfl

example : regulationAndInterpretationEffect 3 = (3, 3) := by decide
example : regulationAndInterpretationEffect 3 ≠ (3, 2) := by decide
```

</details>

> 第七十一条　本条例自公布之日起施行。

[第 71 条 · 施行时间 · 查看 Lean 形式化](贺州市立法条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行时间。以同一时间尺度比较日期，本条例自公布之日起施行 -/
def legislationRegulationInForce (publicationDay day : Nat) : Bool :=
  decide (publicationDay ≤ day)

theorem regulationStartsOnPublicationDay (day : Nat) : legislationRegulationInForce day day = true := by
  simp [legislationRegulationInForce]

example : legislationRegulationInForce 10 10 = true := by decide
example : legislationRegulationInForce 10 9 = false := by decide
```

</details>

### [贺州市违法建设防控和查处条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6)

索引公布日 2023-04-13，施行日 2023-06-01。

> 第三条　本条例所称违法建设，是指违反国土空间规划或者城乡规划管理有关法律法规规定的下列情形：
> （一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的；
> （二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的；
> （三）未经批准进行临时建设、未按照批准内容进行临时建设或者临时建（构）筑物超过批准的使用期限不拆除的。

[第 3 条 · 违法建设认定 · 查看 Lean 形式化](贺州市违法建设防控和查处条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法建设认定。违反规划管理规定且属于工程许可、乡村许可或临时建设的列举情形 -/
def unlawfulConstruction (violatesPlanning constructionPermitDefect ruralPermitDefect temporaryUnapproved temporaryDeviates temporaryRetainedBeyondTerm : Bool) : Bool :=
  violatesPlanning && (constructionPermitDefect || ruralPermitDefect || temporaryUnapproved || temporaryDeviates || temporaryRetainedBeyondTerm)

theorem unapprovedTemporaryConstructionWithinDefinition (construction rural deviates retained : Bool) : unlawfulConstruction true construction rural true deviates retained = true := by
  simp [unlawfulConstruction]

example : unlawfulConstruction true false false false false true = true := by decide
example : unlawfulConstruction true false false false false false = false := by decide
```

</details>

> 第八条　下列部门和单位，应当依法履行违法建设防控和查处的协助职责：
> （一）自然资源部门对建筑物、构筑物是否在城乡规划区范围内、是否取得建设工程规划许可证或者是否按照建设工程规划许可证实施建设进行核实；
> （二）住房和城乡建设部门对未取得建设工程规划许可证的建设项目不得核发施工许可证，对违法建设不得进行建设工程竣工验收备案；
> （三）市场监督管理、生态环境保护、文化广电和旅游、应急管理、公安等部门，对以违法建设作为注册住所或者生产经营场所申请办理相关证照、登记或者备案手续的，应当将违法建设情形告知申请人，及时进行风险提示，并按照有关法律法规的规定处理；
> （四）不动产登记机构对违法建设依法不予办理不动产权属登记；
> （五）公安机关依照法定职责协助查处违法建设，及时制止和依法处理以暴力、威胁或者其他方法阻碍执行公务的违法犯罪行为，必要时依法实行交通管制、现场管制。
> 相关部门在履行职责过程中，发现违法建设的，应当将违法建设的相关情况及时书面告知防控查处机关，由防控查处机关依法处理。

[第 8 条 · 协助职责中的发证、备案和告知 · 查看 Lean 形式化](贺州市违法建设防控和查处条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协助职责中的发证、备案和告知。住建部门不得为无工程规划许可证项目核发施工许可证及为违法建设办理竣工验收备案，履职发现违法建设须及时书面告知 -/
def constructionEnforcementAssistance (housingDepartment lacksPlanningPermit unlawfulConstruction foundInCourseOfDuties : Bool) : Bool × Bool × Bool :=
  (housingDepartment && lacksPlanningPermit, housingDepartment && unlawfulConstruction, foundInCourseOfDuties && unlawfulConstruction)

theorem discoveryOnDutyTriggersWrittenNotice (housing permit : Bool) : (constructionEnforcementAssistance housing permit true true).2.2 = true := by
  rfl

example : constructionEnforcementAssistance true true true true = (true, true, true) := by decide
example : constructionEnforcementAssistance true true true false = (true, true, false) := by decide
```

</details>

### [贺州市销售燃放烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362)

索引公布日 2023-12-07，施行日 2023-12-15。

> 第一条　为了加强烟花爆竹销售、燃放管理，保障公共安全和人身、财产安全，减少大气污染，改善环境质量，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](贺州市销售燃放烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。分别记录治理、公共及人身财产安全和环境方面的目的 -/
def fireworksPurposeCoverage (management publicSafety personalSafety propertySafety reduceAirPollution improveEnvironment : Bool) : Bool :=
  management && publicSafety && personalSafety && propertySafety && reduceAirPollution && improveEnvironment

theorem purposeMissingPollutionReduction (a b c d e : Bool) : fireworksPurposeCoverage a b c d false e = false := by
  simp [fireworksPurposeCoverage]

example : fireworksPurposeCoverage true true true true true true = true := by decide
example : fireworksPurposeCoverage true true true true false true = false := by decide
```

</details>

> 第三条　烟花爆竹的销售、燃放管理，遵循严格管控、综合治理、尊重民俗、合理引导的原则，鼓励不燃放或者少燃放烟花爆竹，倡导使用电子鞭炮、礼花筒等安全、环保的替代性产品，减少环境污染。

[第 3 条 · 管理原则 · 查看 Lean 形式化](贺州市销售燃放烟花爆竹管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。以严格管控、综合治理、尊重民俗和合理引导共同描述管理原则 -/
def followsFireworksManagementPrinciples
    (strictControl coordinatedGovernance respectsCustoms reasonableGuidance : Bool) : Bool :=
  strictControl && coordinatedGovernance && respectsCustoms && reasonableGuidance

theorem managementPrinciplesRequireRespectForCustoms (strict coordinated guidance : Bool) :
    followsFireworksManagementPrinciples strict coordinated false guidance = false := by
  simp [followsFireworksManagementPrinciples]

example : followsFireworksManagementPrinciples true true true true = true := by decide
example : followsFireworksManagementPrinciples true true false true = false := by decide
```

</details>

> 第六条　市、县（区）人民政府应急、公安、市场监管等有关行政主管部门以及乡镇人民政府、街道办事处，应当建立健全监督检查制度，加强对烟花爆竹销售、燃放的日常检查。
> 市、县（区）人民政府应急、公安、市场监管等有关行政主管部门应当建立健全烟花爆竹销售、燃放管理执法信息互通共享机制，及时通报相关行政执法信息和行政管理信息；根据需要可以组织开展烟花爆竹销售、燃放管理重大专项执法行动。

[第 6 条 · 监督检查与执法信息共享 · 查看 Lean 形式化](贺州市销售燃放烟花爆竹管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督检查与执法信息共享。有关主管部门和乡镇政府、街道办事处均负日常检查职责，信息共享义务另由有关主管部门承担 -/
def fireworksAdministrativeDuties (competentDepartment townOrSubdistrict : Bool) : Bool × Bool :=
  (competentDepartment || townOrSubdistrict, competentDepartment)

theorem townHasDailyInspectionDuty (department : Bool) : (fireworksAdministrativeDuties department true).1 = true := by
  simp [fireworksAdministrativeDuties]

example : fireworksAdministrativeDuties true false = (true, true) := by decide
example : fireworksAdministrativeDuties false true = (true, false) := by decide
```

</details>

> 第九条　本条例第八条规定区域以外的下列地点，禁止燃放烟花爆竹：
> （一）国家机关办公场所；
> （二）文物保护单位、博物馆、档案馆、图书馆、文化馆、纪念馆；
> （三）车站、码头、机场等交通枢纽以及铁路线路安全保护区内；
> （四）加油（气）站、液化石油气站、油库、停车场、粮食储备仓库、物流仓储以及其他生产、经营、储存易燃、易爆物品的单位；
> （五）天然气输送管道、输变电设施安全保护区内；
> （六）幼儿园、学校、医疗机构、养老机构；
> （七）山林、草场等重点防火区；
> （八）自然保护区、国家森林公园、饮用水水源一级保护区；
> （九）城市广场、集贸市场、地下商业街、步行街等人员密集的公共场所；
> （十）隧道、桥梁（含立交桥、过街天桥）、地下管道、地下人行道、防空洞、竖井；
> （十一）法律、法规、规章以及市、县（区）人民政府规定禁止燃放烟花爆竹的其他地点。
> 前款规定禁止燃放烟花爆竹的地点，县（区）人民政府应当组织设置明显的禁止燃放烟花爆竹警示标识。

[第 9 条 · 第二款 · 查看 Lean 形式化](贺州市销售燃放烟花爆竹管理条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。条例第九条第一款所列禁放地点由县（区）人民政府组织设置明显警示标识。 -/
def warningDuty (outsideArticleEight listedSite : Bool) : Bool :=
  outsideArticleEight && listedSite

theorem warningDutyAtListedSite (outsideArticleEight listedSite : Bool)
    (outside : outsideArticleEight = true) (listed : listedSite = true) :
    warningDuty outsideArticleEight listedSite = true := by
  simp [warningDuty, outside, listed]

example : warningDuty true true = true := by decide
example : warningDuty false true = false := by decide
```

</details>

> 第十条　下列区域限制燃放烟花爆竹：
> （一）西湾街道、黄田镇所辖区域中除第八条第一项规定的禁止燃放烟花爆竹区域以外的区域。
> （二）贺街镇、莲塘镇、鹅塘镇、沙田镇、望高镇、羊头镇所辖区域中除禁止燃放烟花爆竹区域以外的区域。
> （三）市、县（区）人民政府确定限制燃放烟花爆竹的其他区域。

[第 10 条 · 第十条 · 查看 Lean 形式化](贺州市销售燃放烟花爆竹管理条例.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条。不同街镇分别排除第八条第一项禁放区域或全部禁放区域，政府另行确定的限放区域单独列入。 -/
def restrictedArea (firstLocality secondLocality articleEightFirst prohibited
    separatelyDesignated : Bool) : Bool :=
  (firstLocality && !articleEightFirst) ||
    (secondLocality && !prohibited) || separatelyDesignated

theorem firstLocalityExcludesArticleEightFirst :
    restrictedArea true false true true false = false := by decide

example : restrictedArea true false false false false = true := by decide
example : restrictedArea false true false true false = false := by decide
example : restrictedArea false false false false true = true := by decide
```

</details>

> 第十一条　在禁止燃放烟花爆竹的区域和地点，任何时段不得燃放烟花爆竹。
> 限制燃放烟花爆竹区域内，在下列时间准许燃放烟花爆竹，其他时间不得燃放：
> （一）农历除夕、正月初一；
> （二）农历正月初二至初六以及正月十五每日的上午7时至晚上12时；
> （三）壮族“三月三”、清明节和中秋节假日期间。

[第 11 条 · 第十一条 · 查看 Lean 形式化](贺州市销售燃放烟花爆竹管理条例.lean#L182)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条。禁放区始终禁止。限放区只有所列节日全天、特定农历日的法定时段或指定节日假期内准许。 -/
def articleElevenAllows (prohibited restricted eveOrFirstDay appliesDailyWindow
    insideDailyWindow designatedHoliday : Bool) : Bool :=
  !prohibited && restricted &&
    (eveOrFirstDay || (appliesDailyWindow && insideDailyWindow) || designatedHoliday)

theorem prohibitedAreaOverridesTime (restricted eveOrFirstDay appliesDailyWindow
    insideDailyWindow designatedHoliday : Bool) :
    articleElevenAllows true restricted eveOrFirstDay appliesDailyWindow
      insideDailyWindow designatedHoliday = false := by
  rfl

example : articleElevenAllows false true false true true false = true := by decide
example : articleElevenAllows false true false true false false = false := by decide
```

</details>

> 第十二条　市、县（区）人民政府应当向社会公告禁止燃放烟花爆竹、限制燃放烟花爆竹的区域和时间。
> 市、县（区）人民政府可以根据国家、自治区有关规定和本地实际情况对禁止燃放烟花爆竹的区域、限制燃放烟花爆竹的区域和时间进行调整，并向社会公布。

[第 12 条 · 公告义务 · 查看 Lean 形式化](贺州市销售燃放烟花爆竹管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公告义务。市级和县区级政府负区域与时间的公告义务，作出调整后也须公布 -/
def fireworksPublicationDuties (cityGovernment districtOrCountyGovernment hasAdjusted : Bool) : Bool × Bool :=
  (cityGovernment || districtOrCountyGovernment, (cityGovernment || districtOrCountyGovernment) && hasAdjusted)

theorem districtAdjustmentMustBePublished (city : Bool) : fireworksPublicationDuties city true true = (true, true) := by
  simp [fireworksPublicationDuties]

example : fireworksPublicationDuties false true true = (true, true) := by decide
example : fireworksPublicationDuties true false false = (true, false) := by decide
```

</details>

> 第十四条　在重污染天气预警期间，本市行政区域内禁止燃放烟花爆竹。
> 市人民政府应当及时发布重污染天气预警信息，并提示公众在此期间不得燃放烟花爆竹。
> 污染天气预警期间需要禁止燃放烟花爆竹的，由市、县（区）人民政府决定，并向社会公告。

[第 14 条 · 预警信息公开 · 查看 Lean 形式化](贺州市销售燃放烟花爆竹管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预警信息公开。重污染天气预警期间市政府须及时发布预警并提示公众遵守禁放要求，政府决定禁放时向社会公告 -/
def pollutionWarningCommunicationDuties (heavyPollutionWarning governmentBanDecision : Bool) :
    Bool × Bool × Bool :=
  (heavyPollutionWarning, heavyPollutionWarning, governmentBanDecision)

theorem heavyPollutionWarningRequiresPublicationAndReminder (decision : Bool) :
    pollutionWarningCommunicationDuties true decision = (true, true, decision) := by
  rfl

example : pollutionWarningCommunicationDuties true true = (true, true, true) := by decide
example : pollutionWarningCommunicationDuties false true = (false, false, true) := by decide
```

</details>

> 第十五条　在禁止燃放烟花爆竹的区域、地点不得销售烟花爆竹。
> 在禁止燃放烟花爆竹的区域、地点以外，烟花爆竹的零售经营布点，由县（区）人民政府应急部门按照保障安全、统一规划、合理布局、严格控制的原则确定。
> 从事烟花爆竹批发的企业、零售经营者不得销售非法生产、经营的烟花爆竹。

[第 15 条 · 第一款、第二款的布点机关、第三款 · 查看 Lean 形式化](贺州市销售燃放烟花爆竹管理条例.lean#L205)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款、第二款的布点机关、第三款。禁放区域和地点不得销售。县（区）人民政府应急部门确定其外零售布点。批发企业和零售经营者不得销售非法生产或经营的烟花爆竹。 -/
def articleFifteenBarsSale (prohibitedSite wholesalerOrRetailer
    illegallyProduced illegallyMarketed : Bool) : Bool :=
  prohibitedSite || (wholesalerOrRetailer && (illegallyProduced || illegallyMarketed))

def countyEmergencyDeterminesRetailSite (prohibitedSite : Bool) : Bool :=
  !prohibitedSite

theorem saleProhibitedAtRestrictedSite (seller produced marketed : Bool) :
    articleFifteenBarsSale true seller produced marketed = true := by rfl

example : articleFifteenBarsSale false true false true = true := by decide
example : articleFifteenBarsSale false true false false = false := by decide
example : countyEmergencyDeterminesRetailSite false = true := by decide
example : countyEmergencyDeterminesRetailSite true = false := by decide
```

</details>

> 第十六条　从事烟花爆竹批发的企业应当向市人民政府应急部门提出申请，取得《烟花爆竹经营（批发）许可证》。
> 从事烟花爆竹批发的企业不得向未取得零售许可证的单位或者个人销售烟花爆竹。

[第 16 条 · 第十六条 · 查看 Lean 形式化](贺州市销售燃放烟花爆竹管理条例.lean#L227)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条。批发经营须向市人民政府应急部门提出申请并取得批发许可证，批发企业不得向未取得零售许可证的单位或个人销售。 -/
def wholesaleRequirementsMet (appliedToCityEmergency hasWholesaleLicense : Bool) : Bool :=
  appliedToCityEmergency && hasWholesaleLicense

def wholesaleSaleBarred (wholesaler buyerHasRetailLicense : Bool) : Bool :=
  wholesaler && !buyerHasRetailLicense

theorem unlicensedBuyerBarsWholesaleSale : wholesaleSaleBarred true false = true := by
  decide

example : wholesaleSaleBarred true true = false := by decide
example : wholesaleRequirementsMet true true = true := by decide
example : wholesaleRequirementsMet false true = false := by decide
```

</details>

> 第十七条　从事烟花爆竹零售的经营者应当具备法定条件，向县（区）人民政府应急部门提出申请，取得《烟花爆竹经营（零售）许可证》，并按照经营许可证许可的范围和地点从事烟花爆竹经营活动。
> 从事烟花爆竹零售的经营者不得销售按照国家标准规定应当由专业人员燃放的烟花爆竹。
> 烟花爆竹零售点应当设置明显的禁止烟火和禁止燃放烟花爆竹等安全警示标志。

[第 17 条 · 第一款、第二款 · 查看 Lean 形式化](贺州市销售燃放烟花爆竹管理条例.lean#L246)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款、第二款。零售经营须符合法定条件并向县（区）人民政府应急部门申请、取得许可证，在许可范围和地点经营。零售经营者不得销售国家标准规定应由专业人员燃放的产品。 -/
def retailRequirementsMet (legalConditions appliedToCountyEmergency licensed
    inLicensedScope inLicensedSite : Bool) : Bool :=
  legalConditions && appliedToCountyEmergency && licensed && inLicensedScope && inLicensedSite

def retailSaleBarred (retailer requiresProfessionalUnderNationalStandard : Bool) : Bool :=
  retailer && requiresProfessionalUnderNationalStandard

theorem retailOutsideLicensedSiteFails (conditions application license scope : Bool) :
    retailRequirementsMet conditions application license scope false = false := by
  simp [retailRequirementsMet]

example : retailRequirementsMet true true true true true = true := by decide
example : retailRequirementsMet true true true false true = false := by decide
example : retailSaleBarred true true = true := by decide
example : retailSaleBarred true false = false := by decide
```

</details>

> 第二十条　在禁止燃放烟花爆竹的区域、地点、时间之外燃放烟花爆竹的，燃放单位和个人应当在燃放后进行现场检查，及时灭除燃放遗留的火种，并妥善处理燃放的残留物。

[第 20 条 · 现场检查义务 · 查看 Lean 形式化](贺州市销售燃放烟花爆竹管理条例.lean#L269)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现场检查义务。在禁放区域、地点及时间之外燃放后，燃放单位和个人须进行现场检查。 -/
def postEventInspectionRequired (prohibitedArea prohibitedSite prohibitedTime
    eventOccurred : Bool) : Bool :=
  !prohibitedArea && !prohibitedSite && !prohibitedTime && eventOccurred

theorem inspectionRequiredAfterTrigger :
    postEventInspectionRequired false false false true = true := by decide

example : postEventInspectionRequired false false false true = true := by decide
example : postEventInspectionRequired false false true true = false := by decide
example : postEventInspectionRequired false false false false = false := by decide
```

</details>

> 第二十一条　鼓励村（居）民委员会和业主委员会依法将燃放烟花爆竹的相关内容纳入村规民约、居民公约、管理规约。
> 在禁止燃放烟花爆竹的区域、地点以外，村（居）民委员会和业主委员会可以召集村民会议、居民会议、业主大会，就本居住区域燃放烟花爆竹有关事项依法制定规约，约定本村（社区）、住宅小区内允许或者禁止燃放烟花爆竹的区域、地点和时间，并组织监督实施。

[第 21 条 · 基层自治规约 · 查看 Lean 形式化](贺州市销售燃放烟花爆竹管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层自治规约。鼓励有关委员会依法将相关事项纳入规约，禁放区域地点以外可召集相应会议依法制定居住区域规约 -/
def mayConveneMeetingForLocalFireworksRules
    (listedCommittee outsideProhibitedAreasAndPlaces : Bool) : Bool :=
  listedCommittee && outsideProhibitedAreasAndPlaces

theorem localRuleMeetingAuthorityRequiresOutsideProhibitedArea (listedCommittee : Bool) :
    mayConveneMeetingForLocalFireworksRules listedCommittee false = false := by
  simp [mayConveneMeetingForLocalFireworksRules]

example : mayConveneMeetingForLocalFireworksRules true true = true := by decide
example : mayConveneMeetingForLocalFireworksRules true false = false := by decide
```

</details>

> 第二十九条　市、县（区）人民政府应急部门、公安部门以及其他有关行政管理部门的工作人员，在烟花爆竹管理工作中有下列行为之一的，责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
> （一）不依法发放行政许可证的；
> （二）不受理、不及时调查处理举报的；
> （三）不依法查处违法销售、燃放烟花爆竹的行为的；
> （四）其他滥用职权、玩忽职守、徇私舞弊的行为。

[第 29 条 · 工作人员责任 · 查看 Lean 形式化](贺州市销售燃放烟花爆竹管理条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员责任。列举行为触发责令改正，情节严重及构成犯罪时分别依法承担相应责任 -/
def fireworksOfficialAccountability (listedMisconduct serious constitutesCrime : Bool) : Bool × Bool × Bool :=
  (listedMisconduct, listedMisconduct && serious, listedMisconduct && constitutesCrime)

theorem seriousMisconductRequiresCorrectionAndDiscipline (crime : Bool) : fireworksOfficialAccountability true true crime = (true, true, crime) := by
  rfl

example : fireworksOfficialAccountability true true true = (true, true, true) := by decide
example : fireworksOfficialAccountability true false false = (true, false, false) := by decide
```

</details>

### [贺州市黄姚古镇保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5)

索引公布日 2017-07-28，施行日 2017-10-01。

> 第四条　古镇实行分区保护，保护范围为经自治区人民政府批准的《黄姚国家历史文化名镇保护规划》（以下简称保护规划）确定的核心保护区、建设控制地带和环境协调区。
> 核心保护区是指以古镇主街区为中心，南至隔江山、北达新街、东临真武山、西到天然桥的范围，面积约15.7公顷；建设控制地带是指核心保护区向外扩二百米范围；环境协调区是指建设控制地带向外北至黄姚大道、东至真武山东侧山脚、鸡公山山顶、南至大棒山、天堂山山顶并沿西北侧延伸至黄姚大道的范围。具体保护范围见附件。

[第 4 条 · 建设控制地带的外扩距离 · 查看 Lean 形式化](贺州市黄姚古镇保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制地带的外扩距离。核心保护区向外二百米范围为建设控制地带。 -/
def inConstructionBelt (outside : Bool) (distanceMetres : Nat) : Bool :=
  outside && decide (distanceMetres ≤ 200)

theorem includesTwoHundredMetres : inConstructionBelt true 200 = true := by decide

example : inConstructionBelt true 201 = false := by decide
example : inConstructionBelt false 0 = false := by decide
```

</details>

> 第二十四条　核心保护区实行车辆准入制。除经登记备案的核心保护区内居民的生产、生活车辆，执行公务的公安、消防、救护、抢险、环卫等特种车辆外，其他车辆未经古镇管理机构批准不得驶入。

[第 24 条 · 核心保护区车辆准入 · 查看 Lean 形式化](贺州市黄姚古镇保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护区车辆准入。已备案的区内居民生产生活车辆、执行公务的特种车辆以及获得管理机构批准的车辆可以驶入。 -/
def mayEnterCore (residentUse filed specialOnDuty approved : Bool) : Bool :=
  (residentUse && filed) || specialOnDuty || approved

theorem unapprovedOrdinaryVehicleExcluded :
    mayEnterCore false false false false = false := by decide

example : mayEnterCore true true false false = true := by decide
example : mayEnterCore true false false false = false := by decide
example : mayEnterCore false false true false = true := by decide
```

</details>

### [贺州市城市养犬管理规定](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd)

索引公布日 2026-04-07。

> 第二十六条　本规定自2026年8月1日起施行。

[第 26 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260801 day

theorem boundary : ¬ started 20260731 ∧ started 20260801 := by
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
| [贺州市停车场建设和管理条例](原文/贺州市停车场建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L16) · [第 11 条 · 义务](行为规范001.lean#L20) · [第 12 条 · 义务](行为规范001.lean#L24) · [第 13 条 · 规划方案核对](条文补录1401.lean#L26) · [第 14 条 · 分句条件禁止](条文补录601.lean#L14) · [第 15 条 · 分句条件义务](条文补录601.lean#L27) · [第 16 条 · 办理程度核对](条文补录2501.lean#L13) · [第 17 条 · 条件禁止](条文补录401.lean#L15) · [第 18 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L12) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 20 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 22 条 · 规定要求核对](条文补录1401.lean#L39) · [23](贺州市停车场建设和管理条例.lean#L43) · [第 24 条 · 义务](行为规范001.lean#L28) · [25](贺州市停车场建设和管理条例.lean#L11) · [第 26 条 · 适用语境与禁止行为](条文补录14402.lean#L11) · [第 27 条 · 分项义务](条文补录301.lean#L14) · [第 28 条 · 会同分工核对](条文补录4401.lean#L12) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 30 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 31 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 32 条 · 数量下限](条文补录101.lean#L13) · [第 33 条 · 分项义务](条文补录301.lean#L34) · [第 34 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 35 条 · 可选行为记录](条文补录9901.lean#L12) · [第 36 条 · 义务](行为规范001.lean#L32) · [第 37 条 · 条件许可行为](条文补录901.lean#L12) · [第 38 条 · 适用语境与禁止行为](条文补录14402.lean#L28) · [第 39 条 · 适用语境与履行义务](条文补录14402.lean#L45) · [第 40 条 · 分句条件义务](条文补录601.lean#L53) · [第 41 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 42 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 43 条 · 分项义务](条文补录301.lean#L53) · [第 44 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 45 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 46 条 · 法律法规转致](条文补录1001.lean#L13) · [第 47 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 48 条 · 罚款区间](数值规则.lean#L11) · [第 49 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 51 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 52 条 · 何时开始施行](条文补录14401.lean#L14) |
| [贺州市农贸市场管理条例](原文/贺州市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L71) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 制定文件](条文补录1601.lean#L12) · [第 6 条 · 分句条件义务](条文补录601.lean#L66) · [第 7 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 8 条 · 标准规范核对](条文补录1401.lean#L52) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 11 条 · 日数余量](条文补录001.lean#L14) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 14 条 · 条件禁止](条文补录401.lean#L28) · [第 15 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 16 条 · 提前量](条文补录101.lean#L25) · [第 17 条 · 分句条件义务](条文补录601.lean#L79) · [第 18 条 · 义务](行为规范001.lean#L39) · [第 19 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 22 条 · 义务](行为规范001.lean#L43) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 24 条 · 禁止](行为规范001.lean#L47) · [第 25 条 · 提前量](条文补录101.lean#L38) · [第 26 条 · 法律法规转致](条文补录1001.lean#L39) · [第 27 条 · 罚款区间](条文补录001.lean#L28) · [第 28 条 · 罚款区间](条文补录001.lean#L41) · [第 29 条 · 罚款区间](条文补录001.lean#L60) · [第 30 条 · 罚款区间](数值规则.lean#L24) · [第 31 条 · 罚款上限](条文补录101.lean#L49) · [第 32 条 · 罚款区间](条文补录001.lean#L75) · [第 33 条 · 罚款区间](条文补录001.lean#L88) · [34](贺州市农贸市场管理条例.lean#L11) · [35](贺州市农贸市场管理条例.lean#L29) · [第 36 条 · 何时开始施行](条文补录14201.lean#L14) |
| [贺州市历史文化街区和历史建筑保护条例](原文/贺州市历史文化街区和历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 职责分工事项](条文补录801.lean#L56) · [第 7 条 · 并列行为核对](条文补录2301.lean#L12) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 9 条 · 组织开展活动](条文补录1701.lean#L25) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L12) · [12](贺州市历史文化街区和历史建筑保护条例.lean#L11) · [第 13 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 14 条 · 阶段义务](条文补录501.lean#L15) · [第 15 条 · 日数余量](条文补录001.lean#L101) · [第 16 条 · 禁止](行为规范001.lean#L54) · [第 17 条 · 普遍禁止](条文补录701.lean#L14) · [第 18 条 · 数量下限](条文补录101.lean#L60) · [第 19 条 · 规划方案核对](条文补录1401.lean#L78) · [第 20 条 · 分项义务](条文补录301.lean#L87) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 22 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L12) · [24](贺州市历史文化街区和历史建筑保护条例.lean#L34) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 26 条 · 条件义务](条文补录401.lean#L41) · [第 27 条 · 条件义务](条文补录401.lean#L54) · [第 28 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 29 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 30 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 31 条 · 义务](行为规范001.lean#L58) · [32](贺州市历史文化街区和历史建筑保护条例.lean#L48) · [第 33 条 · 义务](行为规范001.lean#L62) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 35 条 · 立即办理](条文补录1201.lean#L26) · [第 36 条 · 分句条件义务](条文补录601.lean#L105) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 39 条 · 阶段义务](条文补录501.lean#L28) · [第 40 条 · 规划方案核对](条文补录1401.lean#L91) · [第 41 条 · 法律法规转致](条文补录1001.lean#L52) · [第 42 条 · 罚款区间](条文补录001.lean#L118) · [第 43 条 · 罚款区间](数值规则.lean#L37) · [第 44 条 · 罚款区间](条文补录001.lean#L131) · [第 45 条 · 罚款区间](条文补录001.lean#L144) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 47 条 · 何时开始施行](条文补录14201.lean#L28) |
| [贺州市城市地下管线管理条例](原文/贺州市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000) | 51 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [2](贺州市城市地下管线管理条例.lean#L11) · [3](贺州市城市地下管线管理条例.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L104) · [第 5 条 · 义务](行为规范001.lean#L76) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 主体权利行使](条文补录901.lean#L38) · [第 10 条 · 义务](行为规范001.lean#L80) · [第 11 条 · 分句条件义务](条文补录601.lean#L144) · [第 12 条 · 义务与禁止](条文补录601.lean#L157) · [第 13 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 14 条 · 条件义务](条文补录401.lean#L67) · [第 15 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 16 条 · 分句条件义务](条文补录601.lean#L170) · [第 17 条 · 阶段义务](条文补录501.lean#L41) · [第 18 条 · 工作日数余量](条文补录001.lean#L279) · [第 19 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 21 条 · 阶段义务](条文补录501.lean#L54) · [第 22 条 · 统筹职责核对](条文补录2801.lean#L13) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 24 条 · 条件义务](条文补录401.lean#L80) · [第 25 条 · 列举情形之一](条文补录301.lean#L168) · [第 26 条 · 分项义务](条文补录301.lean#L188) · [第 27 条 · 分项义务](条文补录301.lean#L208) · [第 28 条 · 分句条件义务](条文补录601.lean#L183) · [第 29 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 30 条 · 并列两项任务](条文补录1101.lean#L26) · [31](贺州市城市地下管线管理条例.lean#L40) · [第 32 条 · 分句条件义务](条文补录601.lean#L196) · [第 33 条 · 期限余量](数值规则.lean#L50) · [第 34 条 · 并列行为核对](条文补录2301.lean#L26) · [第 35 条 · 禁止行为](条文补录001.lean#L293) · [第 36 条 · 义务](行为规范001.lean#L84) · [第 37 条 · 义务](行为规范001.lean#L88) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 39 条 · 组织开展活动](条文补录1701.lean#L38) · [第 40 条 · 义务](行为规范001.lean#L92) · [第 41 条 · 法律法规转致](条文补录1001.lean#L91) · [第 42 条 · 罚款区间](条文补录001.lean#L311) · [第 43 条 · 罚款区间](条文补录001.lean#L324) · [第 44 条 · 罚款区间](条文补录001.lean#L338) · [第 45 条 · 罚款区间](条文补录001.lean#L351) · [第 46 条 · 罚款区间](条文补录001.lean#L364) · [第 47 条 · 限期指令核对](条文补录2601.lean#L12) · [第 48 条 · 罚款区间](条文补录001.lean#L377) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 50 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 51 条 · 何时开始施行](条文补录001.lean#L390) |
| [贺州市城市绿化条例](原文/贺州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [5](贺州市城市绿化条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L99) · [第 7 条 · 义务](行为规范001.lean#L103) · [第 8 条 · 规定要求核对](条文补录1401.lean#L117) · [第 9 条 · 比例下限](条文补录101.lean#L74) · [第 10 条 · 义务](行为规范001.lean#L107) · [第 11 条 · 比例下限](条文补录101.lean#L87) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L40) · [13](贺州市城市绿化条例.lean#L32) · [第 14 条 · 分句条件义务](条文补录601.lean#L222) · [第 15 条 · 条件义务](条文补录401.lean#L93) · [第 16 条 · 加强工作](条文补录1701.lean#L64) · [第 17 条 · 阶段义务](条文补录501.lean#L67) · [第 18 条 · 义务](行为规范001.lean#L111) · [19](贺州市城市绿化条例.lean#L45) · [20](贺州市城市绿化条例.lean#L65) · [第 21 条 · 禁止](行为规范001.lean#L115) · [第 22 条 · 禁止](行为规范001.lean#L119) · [第 23 条 · 工作日数余量](条文补录001.lean#L403) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 25 条 · 禁止](行为规范001.lean#L123) · [第 26 条 · 办理管理主体](条文补录2201.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L106) · [第 28 条 · 义务](行为规范001.lean#L127) · [第 29 条 · 禁止行为](条文补录001.lean#L423) · [第 30 条 · 义务](行为规范001.lean#L131) · [第 31 条 · 义务](行为规范001.lean#L135) · [第 32 条 · 日数余量](条文补录001.lean#L442) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 34 条 · 罚款区间](条文补录001.lean#L456) · [第 35 条 · 任一情形](条文补录001.lean#L469) · [第 36 条 · 罚款区间](数值规则.lean#L64) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 38 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 39 条 · 何时开始施行](条文补录001.lean#L486) |
| [贺州市秸秆露天禁烧和综合利用条例](原文/贺州市秸秆露天禁烧和综合利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L245) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 10 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 12 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 13 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 14 条 · 阶段义务](条文补录501.lean#L93) · [15](贺州市秸秆露天禁烧和综合利用条例.lean#L11) · [第 16 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 17 条 · 并列三项任务](条文补录1101.lean#L104) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 19 条 · 并列两项任务](条文补录1101.lean#L117) · [第 20 条 · 并列三项任务](条文补录1101.lean#L130) · [第 21 条 · 并列两项任务](条文补录1101.lean#L143) · [第 22 条 · 并列两项任务](条文补录1101.lean#L156) · [第 23 条 · 制定编制主体](条文补录2201.lean#L25) · [第 24 条 · 法律法规转致](条文补录1001.lean#L143) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 26 条 · 何时开始施行](条文补录001.lean#L596) |
| [贺州市立法条例](原文/贺州市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [2](贺州市立法条例.lean#L11) · [第 3 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 4 条 · 义务](行为规范001.lean#L169) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 7 条 · 按项核对地方立法事项](条文补录9301.lean#L63) · [8](贺州市立法条例.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L173) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 11 条 · 制定编制主体](条文补录2201.lean#L38) · [第 12 条 · 义务](行为规范001.lean#L177) · [第 13 条 · 义务](行为规范001.lean#L181) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 15 条 · 条件义务](条文补录401.lean#L132) · [第 16 条 · 办理管理主体](条文补录2201.lean#L51) · [第 17 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 18 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 19 条 · 事项发生阶段核对](条文补录7001.lean#L71) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 21 条 · 组织职责核对](条文补录2801.lean#L26) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [23](贺州市立法条例.lean#L39) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 25 条 · 派员职责核对](条文补录2801.lean#L39) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 28 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 29 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 31 条 · 过半数](条文补录101.lean#L106) · [第 32 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 33 条 · 决定审批主体](条文补录2201.lean#L64) · [第 34 条 · 条件义务](条文补录401.lean#L145) · [第 35 条 · 日数余量](条文补录001.lean#L609) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 37 条 · 主体许可行为](条文补录901.lean#L51) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 39 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 40 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 42 条 · 条件义务](条文补录401.lean#L158) · [第 43 条 · 数量下限](条文补录101.lean#L119) · [第 44 条 · 事前授权分支核对](条文补录3701.lean#L82) · [第 45 条 · 并列行为核对](条文补录2301.lean#L40) · [第 46 条 · 过半数](条文补录101.lean#L134) · [第 47 条 · 可选决策程序](条文补录3101.lean#L26) · [第 48 条 · 可选办理方式](条文补录3101.lean#L40) · [第 49 条 · 会议议程入口核对](条文补录5101.lean#L68) · [50](贺州市立法条例.lean#L54) · [第 51 条 · 决定审批主体](条文补录2201.lean#L77) · [第 52 条 · 可选决策程序](条文补录3101.lean#L54) · [第 53 条 · 期限余量](数值规则.lean#L92) · [第 54 条 · 条件义务](条文补录401.lean#L171) · [第 55 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 56 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [57](贺州市立法条例.lean#L68) · [58](贺州市立法条例.lean#L82) · [第 59 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 60 条 · 过半数](条文补录101.lean#L147) · [61](贺州市立法条例.lean#L97) · [第 62 条 · 阶段义务](条文补录501.lean#L106) · [第 63 条 · 条件义务](条文补录401.lean#L184) · [第 64 条 · 日数余量](条文补录001.lean#L623) · [第 65 条 · 条件许可行为](条文补录901.lean#L64) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 67 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 68 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 69 条 · 加强工作](条文补录1701.lean#L90) · [第 70 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [71](贺州市立法条例.lean#L111) |
| [贺州市违法建设防控和查处条例](原文/贺州市违法建设防控和查处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [3](贺州市违法建设防控和查处条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 7 条 · 组织开展活动](条文补录1701.lean#L103) · [8](贺州市违法建设防控和查处条例.lean#L28) · [第 9 条 · 条件义务](条文补录401.lean#L197) · [第 10 条 · 工作日数余量](条文补录001.lean#L636) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 12 条 · 主体权利行使](条文补录901.lean#L77) · [第 13 条 · 期限余量](数值规则.lean#L106) · [第 14 条 · 数量下限](条文补录101.lean#L161) · [第 15 条 · 条件许可行为](条文补录901.lean#L90) · [第 16 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L210) · [第 18 条 · 层级履行核对](条文补录4701.lean#L13) · [第 19 条 · 罚款区间](条文补录001.lean#L653) · [第 20 条 · 罚款区间](条文补录001.lean#L666) · [第 21 条 · 罚款区间](条文补录001.lean#L679) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 23 条 · 责任转致核对](条文补录3301.lean#L54) · [第 24 条 · 何时开始施行](条文补录14201.lean#L42) |
| [贺州市销售燃放烟花爆竹管理条例](原文/贺州市销售燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362) | 30 | [1](贺州市销售燃放烟花爆竹管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L263) · [3](贺州市销售燃放烟花爆竹管理条例.lean#L25) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [6](贺州市销售燃放烟花爆竹管理条例.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L188) · [第 8 条 · 指定单位办理及其前提](条文补录23601.lean#L10) · [9](贺州市销售燃放烟花爆竹管理条例.lean#L134) · [10](贺州市销售燃放烟花爆竹管理条例.lean#L162) · [11](贺州市销售燃放烟花爆竹管理条例.lean#L182) · [12](贺州市销售燃放烟花爆竹管理条例.lean#L56) · [第 13 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [14](贺州市销售燃放烟花爆竹管理条例.lean#L71) · [15](贺州市销售燃放烟花爆竹管理条例.lean#L205) · [16](贺州市销售燃放烟花爆竹管理条例.lean#L227) · [17](贺州市销售燃放烟花爆竹管理条例.lean#L246) · [第 18 条 · 禁止行为](条文补录001.lean#L692) · [第 19 条 · 条件义务](条文补录401.lean#L223) · [20](贺州市销售燃放烟花爆竹管理条例.lean#L269) · [21](贺州市销售燃放烟花爆竹管理条例.lean#L89) · [第 22 条 · 分句条件义务](条文补录601.lean#L274) · [第 23 条 · 分句条件义务](条文补录601.lean#L287) · [第 24 条 · 及时办理](条文补录1201.lean#L91) · [第 25 条 · 法律法规转致](条文补录1001.lean#L182) · [第 26 条 · 罚款区间](条文补录001.lean#L709) · [第 27 条 · 罚款区间](数值规则.lean#L119) · [第 28 条 · 罚款区间](条文补录001.lean#L722) · [29](贺州市销售燃放烟花爆竹管理条例.lean#L106) · [第 30 条 · 何时开始施行](条文补录001.lean#L735) |
| [贺州市黄姚古镇保护条例](原文/贺州市黄姚古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [4](贺州市黄姚古镇保护条例.lean#L11) · [第 5 条 · 分项义务](条文补录301.lean#L279) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L195) · [第 9 条 · 义务](行为规范001.lean#L199) · [第 10 条 · 数量上限](条文补录101.lean#L172) · [第 11 条 · 数量上限](条文补录101.lean#L191) · [第 12 条 · 数量上限](条文补录101.lean#L206) · [第 13 条 · 并列义务](条文补录401.lean#L236) · [第 14 条 · 规划方案核对](条文补录1401.lean#L156) · [第 15 条 · 及时办理](条文补录1201.lean#L104) · [第 16 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 17 条 · 禁止行为](条文补录001.lean#L748) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 义务](行为规范001.lean#L203) · [第 20 条 · 加强工作](条文补录1701.lean#L116) · [第 21 条 · 协调关系核对](条文补录2701.lean#L38) · [第 22 条 · 分项义务](条文补录301.lean#L303) · [第 23 条 · 标准规范核对](条文补录1401.lean#L169) · [24](贺州市黄姚古镇保护条例.lean#L25) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 27 条 · 义务](行为规范001.lean#L207) · [第 28 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 29 条 · 法律法规转致](条文补录1001.lean#L195) · [第 30 条 · 罚款区间](条文补录001.lean#L772) · [第 31 条 · 罚款区间](条文补录001.lean#L785) · [第 32 条 · 罚款区间](条文补录001.lean#L798) · [第 33 条 · 罚款区间](条文补录001.lean#L811) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 35 条 · 罚款区间](条文补录001.lean#L824) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 37 条 · 罚款区间](条文补录001.lean#L837) · [第 38 条 · 罚款区间](条文补录001.lean#L851) · [第 39 条 · 罚款区间](条文补录001.lean#L865) · [第 40 条 · 罚款区间](条文补录001.lean#L878) · [第 41 条 · 罚款区间](数值规则.lean#L132) · [第 42 条 · 任一情形](条文补录001.lean#L891) · [第 43 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 44 条 · 何时开始施行](条文补录14401.lean#L28) |
| [贺州市城市养犬管理规定](原文/贺州市城市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 主体许可行为](条文补录901.lean#L25) · [第 6 条 · 社会公开](条文补录1201.lean#L39) · [第 7 条 · 日数余量](条文补录001.lean#L157) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 9 条 · 日数余量](条文补录001.lean#L171) · [第 10 条 · 日数余量](条文补录001.lean#L188) · [第 11 条 · 全部条件](条文补录001.lean#L203) · [第 12 条 · 分项义务](条文补录301.lean#L105) · [第 13 条 · 任一情形](条文补录001.lean#L219) · [第 14 条 · 周期办理](条文补录1201.lean#L52) · [第 15 条 · 义务](行为规范001.lean#L69) · [第 16 条 · 分项义务](条文补录301.lean#L124) · [第 17 条 · 分项义务](条文补录301.lean#L146) · [第 18 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 20 条 · 鼓励事项](条文补录1501.lean#L26) · [第 21 条 · 法律法规转致](条文补录1001.lean#L78) · [第 22 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 23 条 · 罚款区间](条文补录001.lean#L237) · [第 24 条 · 任一情形](条文补录001.lean#L250) · [第 25 条 · 罚款区间](条文补录001.lean#L266) · [26](施行日期.lean#L1) |
| [贺州市户外广告设置管理条例](原文/贺州市户外广告设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列两项任务](条文补录1101.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L119) · [第 8 条 · 任一情形](条文补录001.lean#L499) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 10 条 · 批准或同意等前提](条文补录501.lean#L80) · [第 11 条 · 工作日数余量](条文补录001.lean#L517) · [第 12 条 · 期限余量](数值规则.lean#L77) · [第 13 条 · 立即办理](条文补录1201.lean#L65) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 15 条 · 法律法规转致](条文补录1001.lean#L130) · [第 16 条 · 罚款区间](条文补录001.lean#L531) · [第 17 条 · 罚款区间](条文补录001.lean#L544) · [第 18 条 · 罚款区间](条文补录001.lean#L557) · [第 19 条 · 何时开始施行](条文补录001.lean#L570) |
| [贺州市碳酸钙产业发展促进条例](原文/贺州市碳酸钙产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L228) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L142) · [第 7 条 · 义务](行为规范001.lean#L146) · [第 8 条 · 义务](行为规范001.lean#L150) · [第 9 条 · 条件下的义务与禁止](条文补录601.lean#L235) · [第 10 条 · 义务](行为规范001.lean#L154) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 12 条 · 加强工作](条文补录1701.lean#L77) · [第 13 条 · 并列四项任务](条文补录1101.lean#L52) · [第 14 条 · 并列两项任务](条文补录1101.lean#L65) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 16 条 · 义务](行为规范001.lean#L158) · [第 17 条 · 并列两项任务](条文补录1101.lean#L78) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 21 条 · 义务](行为规范001.lean#L162) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 23 条 · 会同办理](条文补录1201.lean#L78) · [第 24 条 · 并列两项任务](条文补录1101.lean#L91) · [第 25 条 · 何时开始施行](条文补录001.lean#L583) |
| [贺州市龟石水库饮用水水源保护规定](原文/贺州市龟石水库饮用水水源保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 3 条 · 并列两项任务](条文补录1101.lean#L169) · [第 4 条 · 职责分工事项](条文补录801.lean#L176) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 鼓励事项](条文补录1501.lean#L54) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 9 条 · 分项禁止](条文补录301.lean#L323) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 12 条 · 规定要求核对](条文补录1401.lean#L182) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 14 条 · 直接负责事项](条文补录801.lean#L206) · [第 15 条 · 标准规范核对](条文补录1401.lean#L195) · [第 16 条 · 及时办理](条文补录1201.lean#L117) · [第 17 条 · 法律法规转致](条文补录1001.lean#L208) · [第 18 条 · 罚款区间](数值规则.lean#L145) · [第 19 条 · 何时开始施行](条文补录001.lean#L909) |
