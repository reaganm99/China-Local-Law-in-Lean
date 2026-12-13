# 许昌市地方性法规

[返回河南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 552 / 552 个可计条号，其中 537 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [许昌市中心城区河湖水系保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第十六条　在水系保护区域内进行下列活动的，应当报经有管辖权的水行政主管部门批准；涉及其他部门的，按照有关规定执行：
> （一）河道改线、开挖人工湖泊、明河改暗河的；
> （二）埋设线缆或者建设跨河、穿河、穿堤设施的。

[第 16 条 · 水系保护区域内所列活动的水行政批准 · 查看 Lean 形式化](许昌市中心城区河湖水系保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水系保护区域内所列活动的水行政批准。保护区域内进行所列水系改造或敷建设施活动须报有管辖权的水行政主管部门批准。 -/
def waterApprovalRequired (inProtectedArea changesWatercourse excavatesLake enclosesOpenRiver
    laysCable buildsListedFacility : Bool) : Bool :=
  inProtectedArea && (changesWatercourse || excavatesLake || enclosesOpenRiver ||
    laysCable || buildsListedFacility)

theorem waterApprovalForListedWork (a b c d e : Bool)
    (listed : (a || b || c || d || e) = true) :
    waterApprovalRequired true a b c d e = true := by
  simp [waterApprovalRequired, listed]

example : waterApprovalRequired true false false false true false = true := by decide
example : waterApprovalRequired false true false false false false = false := by decide
example : waterApprovalRequired true false false false false false = false := by decide
```

</details>

> 第二十条　水资源的开发利用应当在满足居民生活用水的前提下，保障基本生态用水、粮食安全用水，并统筹农业、工业、生态修复用水以及航运等需要；促进雨水收集和再生水的利用，提高水资源循环利用率。

[第 20 条 · 水资源开发利用的用水保障与统筹 · 查看 Lean 形式化](许昌市中心城区河湖水系保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水资源开发利用的用水保障与统筹。用水方案须以满足居民生活用水为前提，保障基本生态与粮食安全用水，并统筹其他所列用水需要。 -/
def allocationMeetsWaterRequirements (household basicEcology foodSecurity
    coordinatesOtherNeeds : Bool) : Bool :=
  household && basicEcology && foodSecurity && coordinatesOtherNeeds

theorem householdWaterNecessary (basicEcology foodSecurity coordinatesOtherNeeds : Bool) :
    allocationMeetsWaterRequirements false basicEcology foodSecurity coordinatesOtherNeeds =
      false := by
  simp [allocationMeetsWaterRequirements]

example : allocationMeetsWaterRequirements true true true true = true := by decide
example : allocationMeetsWaterRequirements true true false true = false := by decide
```

</details>

### [许昌市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837)

索引公布日 2025-12-23，施行日 2025-12-23。

> 第九条　城乡规划中交通、绿化、水利、电力、热力、燃气、通信、教育、文物、消防、给排水、广播电视、医疗卫生、环境卫生、环境保护、地下空间及人民防空、防灾减灾等专项规划，由行业主管部门会同城乡规划等相关主管部门共同组织编制，报本级人民政府审批。

[第 9 条 · 城乡规划专项规划的共同组织编制和报批程序 · 查看 Lean 形式化](许昌市城乡规划条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡规划专项规划的共同组织编制和报批程序。以交通、绿化等城乡专项规划的共通程序为范围。行业主管部门应会同城乡规划等相关主管部门共同组织编制，并报本级人民政府审批。 -/
def specialPlanProcedure
    (jointlyOrganizedWithRelevantAuthorities submittedToSameLevelGovernment : Bool) : Bool :=
  jointlyOrganizedWithRelevantAuthorities && submittedToSameLevelGovernment

theorem specialPlanProcedureIff (jointlyOrganized submitted : Bool) :
    specialPlanProcedure jointlyOrganized submitted = true ↔
      jointlyOrganized = true ∧ submitted = true := by
  cases jointlyOrganized <;> cases submitted <;> decide

example : specialPlanProcedure true true = true := by decide
example : specialPlanProcedure true false = false := by decide
example : specialPlanProcedure false true = false := by decide
```

</details>

> 第二十六条　取得建设工程规划许可证后十二个月内未开工建设，在有效期届满三十日前又未提出延期申请，或者提出延期申请，核发机关决定不予延期的，建设工程规划许可证期满自行失效。
> 核发机关在作出延期决定前，自然资源主管部门已经认定为闲置土地进行处理且依法向核发机关通报情况的，核发机关不予延期许可。

[第 26 条 · 建设工程规划许可证期满自行失效 · 查看 Lean 形式化](许昌市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程规划许可证期满自行失效。期满且十二个月内未开工，期限内未申请延期或申请被拒的，许可证自行失效。 -/
inductive ExtensionStatus where
  | noRequestByDeadline
  | denied
  | other

def planningPermitExpires (termEnded startedWithinTwelveMonths : Bool)
    (extension : ExtensionStatus) : Bool :=
  termEnded && !startedWithinTwelveMonths &&
    (match extension with
     | .noRequestByDeadline | .denied => true
     | .other => false)

theorem permitExpiresAfterDenial : planningPermitExpires true false .denied = true := by
  decide

example : planningPermitExpires true false .noRequestByDeadline = true := by decide
example : planningPermitExpires true true .denied = false := by decide
example : planningPermitExpires false false .denied = false := by decide
```

</details>

> 第四十四条　未取得建设工程规划许可证或者未按照建设工程规划许可证规定进行建设的，责令停止建设；尚可采取改正措施消除对规划实施的影响的，限期改正，处违法建设工程造价百分之五以上百分之十以下罚款；无法采取改正措施消除对规划实施的影响的，限期拆除，不能拆除的，没收该建筑物、构筑物或者违法收入，可以并处违法建设工程造价百分之十以下罚款。

[第 44 条 · 可改正违法建设的工程造价罚款比例 · 查看 Lean 形式化](许昌市城乡规划条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可改正违法建设的工程造价罚款比例。未获许可或未按许可建设，且可改正消除对规划实施的影响的，适用百分之五至百分之十的罚款比例。比例用万分数表示。 -/
def correctableConstructionFine (hasPermit followsPermit canCorrect : Bool)
    (rateBasisPoints : Nat) : Prop :=
  (hasPermit = false ∨ followsPermit = false) ∧ canCorrect = true ∧
    500 ≤ rateBasisPoints ∧ rateBasisPoints ≤ 1000

theorem correctableFineHasUpperBound {rate : Nat} {followsPermit : Bool}
    (valid : correctableConstructionFine false followsPermit true rate) : rate ≤ 1000 :=
  valid.2.2.2

example : correctableConstructionFine false true true 500 := by
  unfold correctableConstructionFine
  decide
example : ¬ correctableConstructionFine true false true 1001 := by
  unfold correctableConstructionFine
  decide
example : ¬ correctableConstructionFine false true false 750 := by
  unfold correctableConstructionFine
  decide
```

</details>

### [许昌市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第十一条　实行“门前三包”责任制。临街两侧的单位、门店、住户负责搞好各自门前所属（辖）的卫生、绿化和秩序。

[第 11 条 · 临街单位、门店、住户门前三包 · 查看 Lean 形式化](许昌市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临街单位、门店、住户门前三包。临街的单位、门店和住户负责各自门前所属或所辖范围内的卫生、绿化与秩序。 -/
def frontageDutiesMet (coveredActor streetFront ownFrontage hygiene greenery order : Bool) :
    Bool :=
  !(coveredActor && streetFront && ownFrontage) || (hygiene && greenery && order)

theorem storefrontDutiesAreJoint (hygiene greenery order : Bool) :
    frontageDutiesMet true true true hygiene greenery order =
      (hygiene && greenery && order) := by
  simp [frontageDutiesMet]

example : frontageDutiesMet true true true true true true = true := by decide
example : frontageDutiesMet true true true true false true = false := by decide
example : frontageDutiesMet true true false false false false = true := by decide
```

</details>

> 第二十九条　城市生活垃圾逐步推行分类投放、分类收集、分类运输、分类处理。
> 建筑垃圾、工业固体废物和医疗废物等危险废物，应当单独收集、运输、处理，不得混入生活垃圾。

[第 29 条 · 建筑垃圾和工业固体废物的分流 · 查看 Lean 形式化](许昌市城市市容和环境卫生管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾和工业固体废物的分流。建筑垃圾和工业固体废物须单独收集、运输、处理，且不得混入生活垃圾。 -/
inductive WasteKind where
  | construction
  | industrialSolid
  | household

def separateWasteRuleMet (kind : WasteKind)
    (separateCollection separateTransport separateTreatment mixedIntoHousehold : Bool) :
    Bool :=
  match kind with
  | .construction | .industrialSolid =>
    separateCollection && separateTransport && separateTreatment && !mixedIntoHousehold
  | .household => true

theorem mixedConstructionWasteFails :
    separateWasteRuleMet .construction true true true true = false := by decide

example : separateWasteRuleMet .industrialSolid true true true false = true := by decide
example : separateWasteRuleMet .industrialSolid true false true false = false := by decide
```

</details>

### [许昌市城市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第二十九条　市城乡一体化示范区、经济技术开发区、东城区管委会，按照市人民政府规定的职责权限执行本条例。

[第 29 条 · 管委会的执行职责 · 查看 Lean 形式化](许昌市城市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会的执行职责。三类管委会执行本条例的具体事项须落在市人民政府规定的职责权限内。 -/
inductive Committee where
  | urbanRuralDemonstration | economicTechnologicalDevelopment | easternUrbanDistrict | other

def mayImplement (committee : Committee) (assignedByMunicipalGovernment : Bool) : Bool :=
  assignedByMunicipalGovernment && match committee with
  | .urbanRuralDemonstration | .economicTechnologicalDevelopment | .easternUrbanDistrict => true
  | .other => false

theorem requiresMunicipalAssignment (committee : Committee) :
    mayImplement committee false = false := rfl

example : mayImplement .economicTechnologicalDevelopment true = true := rfl
example : mayImplement .easternUrbanDistrict false = false := rfl
example : mayImplement .other true = false := rfl
```

</details>

### [许昌市居民住宅区消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018383260f775232)

索引公布日 2022-08-18，施行日 2022-11-01。

> 第二条　本市行政区域内居民住宅区的消防安全管理，适用本条例。
> 本条例所称居民住宅区，是指供家庭居住使用的建筑及配套的设施、设备所在的区域和相关场地，包括城镇居民住宅区域、农村居民集中居住区域等。
> 本条例未作规定的，适用有关法律、法规的规定。

[第 2 条 · 本市居民住宅区消防安全管理适用条例 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市居民住宅区消防安全管理适用条例。本市居民住宅区消防安全管理适用条例 -/
def residentialScope (inCity residentialManagement : Bool) : Bool := inCity && residentialManagement

theorem residentialScopeApplies : residentialScope true true = true := by decide

example : residentialScope true true = true := by decide
example : residentialScope false true = false := by decide
```

</details>

> 第五条　单位、个人应当学习必要的消防知识，掌握安全用火、用电、用气和防火、灭火常识及逃生技能，增强自防自救能力。
> 鼓励居民家庭制定火灾疏散逃生计划，并配置必要的灭火和疏散逃生器材。
> 2.  消防安全责任

[第 5 条 · 鼓励居民家庭制定疏散逃生计划 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励居民家庭制定疏散逃生计划。鼓励居民家庭制定疏散逃生计划 -/
def planEncouraged (residentHousehold evacuationPlan : Bool) : Bool := residentHousehold && evacuationPlan

theorem planEncouragedApplies : planEncouraged true true = true := by decide

example : planEncouraged true true = true := by decide
example : planEncouraged true false = false := by decide
```

</details>

> 第八条　消防救援机构依法实施居民住宅区消防安全综合监管，履行以下工作职责：
> （一）加强消防法律、法规的宣传，并督促、指导、协助有关单位做好消防宣传教育工作；
> （二）指导乡镇人民政府、街道办事处和负有消防安全监督管理职责的部门履行消防安全职责；
> （三）对消防安全重点单位实施消防监督检查；
> （四）依法查处消防安全违法行为，督促火灾隐患整改，及时报告、通报重大火灾隐患；
> （五）实施火灾扑救，依法调查处理火灾事故；
> （六）法律、法规规定的其他职责。

[第 8 条 · 消防救援机构对消防安全重点单位实施消防监督检查 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防救援机构对消防安全重点单位实施消防监督检查。消防救援机构对消防安全重点单位实施消防监督检查 -/
def rescueInspection (rescueAgency keyUnit : Bool) : Bool := rescueAgency && keyUnit

theorem rescueInspectionApplies : rescueInspection true true = true := by decide

example : rescueInspection true true = true := by decide
example : rescueInspection true false = false := by decide
```

</details>

> 第九条　公安机关应当履行下列职责：
> （一）依法查处消防安全违法行为；
> （二）协助开展火灾扑救和应急救援行动中消防车辆及其他救援车辆的通行、停靠等保障工作；
> （三）负责火灾扑救和应急救援现场及周边道路的交通管制、指挥、疏导工作；
> （四）法律、法规规定的其他职责。
> 公安派出所应当加强消防安全法律、法规的宣传，对居民住宅区中除消防救援机构监督检查范围外的其他单位和物业管理人以及村（居）民委员会实施日常消防监督检查，依法查处消防安全违法行为，指导有关单位做好消防安全宣传教育工作，落实消防安全措施。

[第 9 条 · 派出所对消防救援机构检查范围外的住宅区物业管理人实施日常消防监督检查 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 派出所对消防救援机构检查范围外的住宅区物业管理人实施日常消防监督检查。派出所对消防救援机构检查范围外的住宅区物业管理人实施日常消防监督检查 -/
def policeInspection (propertyManager withinRescueScope : Bool) : Bool := propertyManager && !withinRescueScope

theorem policeInspectionApplies : policeInspection true false = true := by decide

example : policeInspection true false = true := by decide
example : policeInspection true true = false := by decide
```

</details>

> 第十条　住房城乡建设部门应当履行下列职责：
> （一）负责特殊建设工程的消防设计审查、消防验收以及其他建设工程的消防验收备案与抽查；
> （二）指导、督促物业服务企业依照法律规定和合同约定履行消防安全责任，并指导物业服务企业或者业主依照有关规定使用专项维修资金对共用的消防设施进行维修、更新和改造；
> （三）依法对建设工程相关消防设计、施工、监理等责任主体遵守消防法律法规、贯彻执行消防技术标准情况进行监督检查；
> （四）法律、法规规定的其他职责。

[第 10 条 · 住建部门负责特殊建设工程消防设计审查 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住建部门负责特殊建设工程消防设计审查。住建部门负责特殊建设工程消防设计审查 -/
def housingReview (housingAuthority specialProject : Bool) : Bool := housingAuthority && specialProject

theorem housingReviewApplies : housingReview true true = true := by decide

example : housingReview true true = true := by decide
example : housingReview true false = false := by decide
```

</details>

> 第十一条　村（居）民委员会应当在乡镇人民政府、街道办事处指导下，开展以下群众性消防工作：
> （一）确定消防安全管理人，制定防火安全公约，健全消防安全制度；
> （二）对居民小区、村民集中居住区域开展防火安全检查巡查、消防演练、群众性自防自救等工作，协助开展防火宣传教育活动；
> （三）按照规定建立微型消防站和志愿消防组织，配备必要的消防器材；
> （四）协助有关部门进行火灾扑救、火灾现场保护和火灾事故处理；
> （五）对空巢老人和独居残疾人、瘫痪病人等人员登记造册，帮助其排查消除火灾隐患；
> （六）法律、法规规定的其他消防工作。

[第 11 条 · 村居委会在基层政府指导下确定消防安全管理人 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居委会在基层政府指导下确定消防安全管理人。村居委会在基层政府指导下确定消防安全管理人 -/
def committeeDesignation (committee underLocalGuidance : Bool) : Bool := committee && underLocalGuidance

theorem committeeDesignationApplies : committeeDesignation true true = true := by decide

example : committeeDesignation true true = true := by decide
example : committeeDesignation false true = false := by decide
```

</details>

> 第十二条　居民住宅区的物业服务企业或者管理单位应当在管理区域内履行下列消防安全责任：
> （一）确定消防安全管理人，制定并落实消防安全制度；
> （二）开展经常性的消防宣传教育，结合火灾特点和形势，定期更新宣传内容；
> （三）每年对建筑共用消防设施至少进行一次全面检测，每月至少进行一次防火检查，每日进行防火巡查，及时发现和消除火灾隐患；
> （四）每年至少组织业主、物业使用人开展一次消防演练，组织初起火灾扑救；
> （五）保持安全出口、疏散通道、消防车通道、消防车登高作业场地等消防设施畅通完好，设置消防安全标志，并定期维护；
> （六）法律、法规规定或者物业服务合同约定的其他消防安全责任。
> 对业主、物业使用人违反消防安全管理规定的行为，物业服务企业应当予以劝阻、制止；不听劝阻、制止的，及时向消防救援机构或者公安派出所报告。

[第 12 条 · 物业管理人每年至少全面检测共用消防设施一次，每月至少防火检查一次，每日巡查 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理人每年至少全面检测共用消防设施一次，每月至少防火检查一次，每日巡查。物业管理人每年至少全面检测共用消防设施一次，每月至少防火检查一次，每日巡查 -/
def inspectionSchedule (annual monthly : Nat) (daily : Bool) : Bool := decide (1 ≤ annual ∧ 1 ≤ monthly) && daily

theorem inspectionScheduleApplies : inspectionSchedule 1 1 true = true := by decide

example : inspectionSchedule 1 1 true = true := by decide
example : inspectionSchedule 1 0 true = false := by decide
```

</details>

> 第十三条　居民住宅区的业主大会、业主委员会、物业管理委员会应当履行下列消防安全责任：
> （一）负责制定居民住宅区消防安全管理规约；
> （二）组织、督促业主、物业使用人履行消防安全管理规定，落实管理规约和物业服务合同约定的消防安全事项；
> （三）监督物业服务企业和其他管理人落实消防安全防范服务事项；
> （四）配合村（居）民委员会依法履行消防安全自治管理职责；
> （五）依法审核、列支、筹集专项维修资金用于共用消防设施的维修、更新和改造；
> （六）法律、法规规定的其他消防安全责任。

[第 13 条 · 业主大会、业委会和物业管理委员会有制定消防安全规约责任 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主大会、业委会和物业管理委员会有制定消防安全规约责任。业主大会、业委会和物业管理委员会有制定消防安全规约责任 -/
def draftRules (assembly ownersCommittee propertyCommittee : Bool) : Bool := assembly || ownersCommittee || propertyCommittee

theorem draftRulesApplies : draftRules false true false = true := by decide

example : draftRules false true false = true := by decide
example : draftRules false false false = false := by decide
```

</details>

> 第十四条　没有物业服务企业或者管理单位的居民住宅区，由乡镇人民政府、街道办事处和村（居）民委员会组织业主委员会或者业主、物业使用人签订防火协议，确定消防安全管理人，按照规定和约定履行消防安全管理责任。居民住宅区涉及有关单位的，单位应当予以协助。

[第 14 条 · 无物业企业和管理单位时基层组织安排签防火协议并定管理人 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L145)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无物业企业和管理单位时基层组织安排签防火协议并定管理人。无物业企业和管理单位时基层组织安排签防火协议并定管理人 -/
def organizeAgreement (hasEnterprise hasManagement : Bool) : Bool := !hasEnterprise && !hasManagement

theorem organizeAgreementApplies : organizeAgreement false false = true := by decide

example : organizeAgreement false false = true := by decide
example : organizeAgreement true false = false := by decide
```

</details>

> 第十五条　居民住宅区的业主、物业使用人应当履行下列消防安全责任：
> （一）遵守消防法律、法规和消防安全管理规约；
> （二）配合村（居）民委员会、物业服务企业、其他管理人做好消防安全工作，发现火灾隐患及时报告；
> （三）做好儿童、老人、精神疾病患者、智力障碍者等被监护人的看护和消防安全教育；
> （四）按照规定承担消防设施维修、更新和改造的相关费用；
> （五）做好自用房屋、自用设备和场地的消防安全工作，及时消除火灾隐患；
> （六）法律、法规规定的其他消防安全责任。

[第 15 条 · 业主、使用人发现火灾隐患应及时报告 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L157)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主、使用人发现火灾隐患应及时报告。业主、使用人发现火灾隐患应及时报告 -/
def reportHazard (owner user foundHazard : Bool) : Bool := (owner || user) && foundHazard

theorem reportHazardApplies : reportHazard false true true = true := by decide

example : reportHazard false true true = true := by decide
example : reportHazard false true false = false := by decide
```

</details>

> 第十七条　统一规划建设的农村住宅聚集区编制建设规划应当有消防专项规划的内容，并依照规划建设消火栓或者消防水池，修建消防车通道。
> 新建、改建村镇自来水管网时，应当按照规定配置消火栓。已有自来水管网但未配置消火栓的村镇，应当对管网进行改造，并按照规定配置消火栓。没有自来水管网的，可以利用天然水源或者设置消防水池作为消防水源。

[第 17 条 · 统一规划建设的农村住宅聚集区规划应含消防专项内容 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L175)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一规划建设的农村住宅聚集区规划应含消防专项内容。统一规划建设的农村住宅聚集区规划应含消防专项内容 -/
def specializedPlanning (ruralCluster unifiedConstruction : Bool) : Bool := ruralCluster && unifiedConstruction

theorem specializedPlanningApplies : specializedPlanning true true = true := by decide

example : specializedPlanning true true = true := by decide
example : specializedPlanning true false = false := by decide
```

</details>

> 第十八条　新建、改建、扩建居民住宅区应当按照消防安全管理规定配置消防设施和器材。老旧居民小区应当在每栋住宅楼的公共区域配置消防器材。
> 鼓励采用互联网、物联网等信息化、智能化技术提升居民住宅区消防安全管理水平。
> 鼓励和支持在老旧居民住宅楼的共用部位、群租房等位置和场所安装火灾应急广播、简易水喷淋装置、局部应用自动喷水系统。鼓励居民住宅户内安装独立式火灾探测报警器。

[第 18 条 · 新建、改建、扩建居民住宅区适用消防器材配置义务 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L188)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、改建、扩建居民住宅区适用消防器材配置义务。新建、改建、扩建居民住宅区适用消防器材配置义务 -/
def equipProject (residential newBuild renovation extension : Bool) : Bool := residential && (newBuild || renovation || extension)

theorem equipProjectApplies : equipProject true false false true = true := by decide

example : equipProject true false false true = true := by decide
example : equipProject true false false false = false := by decide
```

</details>

> 第十九条　物业服务企业承接物业项目，应当与建设单位或者负有交接义务的物业管理单位按照相关规定和约定共同查验共用消防设施的设置以及完好状况，及时将查验结果书面报送住房城乡建设部门，并告知业主委员会或者全体业主。

[第 19 条 · 物业企业承接项目须共同查验共用消防设施并书面报住建 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L202)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业企业承接项目须共同查验共用消防设施并书面报住建。物业企业承接项目须共同查验共用消防设施并书面报住建 -/
def reportInspection (serviceCompany acceptsProject : Bool) : Bool := serviceCompany && acceptsProject

theorem reportInspectionApplies : reportInspection true true = true := by decide

example : reportInspection true true = true := by decide
example : reportInspection true false = false := by decide
```

</details>

> 第二十条　居民住宅区的共用消防设施，保修期内的维修、更换等费用由建设单位承担；保修期满后的维修、更新、改造等费用依法从房屋专项维修资金中列支。
> 没有专项维修资金或者专项维修资金不足的，共用消防设施和器材的维修、更新、改造所需费用，由业主按照约定承担；没有约定或者约定不明确的，由街道办事处或者乡镇人民政府组织业主按照房屋权属证书登记的面积占建筑物总面积的比例承担。
> 未按照前款规定实施维修和更新、改造的，可以由所在地住房城乡建设部门组织代为维修、更新、改造，所需费用按照前款规定执行。
> 共用消防设施发生故障或者损坏的，物业服务企业、其他管理人应当及时组织维修；因建筑改造、设备检修等需要临时停用的，应当采取有效措施确保消防安全。

[第 20 条 · 共用消防设施保修期内维修更换费用由建设单位承担 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L214)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共用消防设施保修期内维修更换费用由建设单位承担。共用消防设施保修期内维修更换费用由建设单位承担 -/
def developerPays (commonFireFacility warrantyValid : Bool) : Bool := commonFireFacility && warrantyValid

theorem developerPaysApplies : developerPays true true = true := by decide

example : developerPays true true = true := by decide
example : developerPays true false = false := by decide
```

</details>

> 第二十一条　居民住宅区内的消防车通道、消防登高车作业面，由物业服务企业或者其他管理人负责检查、维护；没有物业服务企业和其他管理人的，由乡镇人民政府、街道办事处、村（居）民委员会负责检查、维护。

[第 21 条 · 无物业企业及其他管理人时基层组织负责消防车通道等检查维护 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L229)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无物业企业及其他管理人时基层组织负责消防车通道等检查维护。无物业企业及其他管理人时基层组织负责消防车通道等检查维护 -/
def localMaintenance (serviceCompany otherManager : Bool) : Bool := !serviceCompany && !otherManager

theorem localMaintenanceApplies : localMaintenance false false = true := by decide

example : localMaintenance false false = true := by decide
example : localMaintenance false true = false := by decide
```

</details>

> 第二十二条　新建、改建、扩建居民住宅区应当由建设单位按照相关技术标准规划和配套建设电动车辆集中充电设施，并配备消防器材。
> 已经投入使用的居民住宅区，有物业服务企业、其他管理人的应当由物业服务企业、其他管理人组织增建、改建电动车辆集中充电设施，并配备消防器材。无物业服务企业和其他管理人的，应当由乡镇人民政府、街道办事处组织增建、改建。因客观条件无法在本区域设置集中充电场所的，应当按照就近、便民原则，组织易地补建。
> 电动车辆集中充电场所应当独立设置，并与住宅和公共建筑保持安全距离。确需设置在建筑内的，应当与该建筑的其他部分进行防火分隔，设置单独的防火分区和警示标识，配置必要的消防设施。

[第 22 条 · 已投入使用且无物业企业及其他管理人时由乡镇政府或街道办组织充电设施增建改建 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L241)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已投入使用且无物业企业及其他管理人时由乡镇政府或街道办组织充电设施增建改建。已投入使用且无物业企业及其他管理人时由乡镇政府或街道办组织充电设施增建改建 -/
def localChargingWorks (inUse serviceCompany otherManager : Bool) : Bool := inUse && !serviceCompany && !otherManager

theorem localChargingWorksApplies : localChargingWorks true false false = true := by decide

example : localChargingWorks true false false = true := by decide
example : localChargingWorks true true false = false := by decide
```

</details>

> 第二十三条　鼓励机关、团体、企事业单位设置一定数量的集中充电设施，供单位员工使用。
> 鼓励公共机构、公共服务领域及企业的充电设施对社会车辆开放。鼓励物业服务企业或者充电设施运营企业将居民住宅区的现有充电设施纳入统一管理，提供分时共享服务。
> 鼓励物业服务企业、其他管理人采取必要的技防措施，防止电动车辆登楼入户。
> 禁止在住宅建筑的公共走道、安全出口、楼梯间、门厅停放电动车辆或者为其充电。禁止私拉乱接电线充电。

[第 23 条 · 鼓励公共机构、公共服务领域和企业的充电设施向社会车辆开放 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L255)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励公共机构、公共服务领域和企业的充电设施向社会车辆开放。鼓励公共机构、公共服务领域和企业的充电设施向社会车辆开放 -/
def publicChargingEncouraged (institution publicService enterprise publicAccess : Bool) : Bool := (institution || publicService || enterprise) && publicAccess

theorem publicChargingEncouragedApplies : publicChargingEncouraged false true false true = true := by decide

example : publicChargingEncouraged false true false true = true := by decide
example : publicChargingEncouraged false false false true = false := by decide
```

</details>

> 第二十五条　供电、通讯、有线电视等管线单位应当强化电气火灾安全技术防范，依法承担相关管线和设施设备维修、养护的责任，协助消防救援机构、村（居）民委员会、物业服务企业、其他管理人开展消防安全检查。
> 业主或者物业使用人应当严格遵守电器安全使用规定，不超负荷用电，不使用不合格和超过安全使用年限的电器产品。

[第 25 条 · 供电、通讯、有线电视等管线单位协助消防安全检查 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L270)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供电、通讯、有线电视等管线单位协助消防安全检查。供电、通讯、有线电视等管线单位协助消防安全检查 -/
def utilityAssistance (electricity communications cableTelevision : Bool) : Bool := electricity || communications || cableTelevision

theorem utilityAssistanceApplies : utilityAssistance false false true = true := by decide

example : utilityAssistance false false true = true := by decide
example : utilityAssistance false false false = false := by decide
```

</details>

> 第二十七条　市、县（市）、区人民政府对影响居民住宅区消防安全的区域性火灾隐患，应当制定整治方案，督促有关责任单位和个人采取改造、搬迁、停产、停用等措施消除火灾隐患。短期内难以消除的，县（市）、区人民政府应当采取增设临时消防水源、配备消防器材、开辟消防疏散通道、改造老旧电气线路、规范管线敷设等消防安全措施。

[第 27 条 · 市县级政府对影响住宅区消防安全的区域性隐患制定整治方案 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L283)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县级政府对影响住宅区消防安全的区域性隐患制定整治方案。市县级政府对影响住宅区消防安全的区域性隐患制定整治方案 -/
def regionalPlan (municipalOrCounty regionalHazard affectsResidentialSafety : Bool) : Bool := municipalOrCounty && regionalHazard && affectsResidentialSafety

theorem regionalPlanApplies : regionalPlan true true true = true := by decide

example : regionalPlan true true true = true := by decide
example : regionalPlan true false true = false := by decide
```

</details>

> 第二十八条　应急管理部门、消防救援机构应当会同公安、住房城乡建设、市场监督管理等部门建立联动协作机制，联合开展消防安全检查，加强信息共享等方面的协作，及时移送违法行为线索。接受移送的部门应当及时处理并反馈处理情况。

[第 28 条 · 接受线索移送的部门及时处理并反馈 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L295)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接受线索移送的部门及时处理并反馈。接受线索移送的部门及时处理并反馈 -/
def processReferral (department receivedViolationReferral : Bool) : Bool := department && receivedViolationReferral

theorem processReferralApplies : processReferral true true = true := by decide

example : processReferral true true = true := by decide
example : processReferral true false = false := by decide
```

</details>

> 第二十九条　按照规定设置的消防控制室，应当符合下列要求：
> （一）实行二十四小时值班制度，每班不少于二名值班人员；
> （二）值班人员依法取得相应等级的消防行业特有工种职业资格证书，熟练掌握火警处置程序和要求，按照有关规定检查固定消防设施、联动控制设备运行情况；
> （三）落实每日值班巡查制度，值班人员如实填写消防巡查记录；
> （四）控制室内保存建筑总平面布局图、平面布置图和消防设施系统图等资料。

[第 29 条 · 消防控制室二十四小时值班且每班至少二人 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L307)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防控制室二十四小时值班且每班至少二人。消防控制室二十四小时值班且每班至少二人 -/
def matchesStaffing (continuousDuty : Bool) (minimumPerShift : Nat) : Bool := continuousDuty && decide (2 ≤ minimumPerShift)

theorem matchesStaffingApplies : matchesStaffing true 2 = true := by decide

example : matchesStaffing true 2 = true := by decide
example : matchesStaffing true 1 = false := by decide
```

</details>

> 第三十条　业主或者物业使用人应当在房屋装饰装修前，将装饰装修事项告知物业服务企业。物业服务企业应当将装饰装修的禁止行为和注意事项告知业主或者物业使用人，并对房屋装饰装修的消防安全情况进行现场巡查。
> 严禁使用泡沫夹芯板等国家明令禁止的易燃、可燃材料进行装饰装修。
> 住宅建筑的外墙装饰、装修及广告牌、显示屏等设置不得影响防火防烟性能和火灾扑救行动。
> 业主为住宅安装防盗设施，应当留有安全逃生出口。

[第 30 条 · 业主或使用人装修前告知物业服务企业 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L323)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主或使用人装修前告知物业服务企业。业主或使用人装修前告知物业服务企业 -/
def giveRenovationNotice (owner user plansRenovation : Bool) : Bool := (owner || user) && plansRenovation

theorem giveRenovationNoticeApplies : giveRenovationNotice true false true = true := by decide

example : giveRenovationNotice true false true = true := by decide
example : giveRenovationNotice true false false = false := by decide
```

</details>

> 第三十一条　租赁房屋的，出租人应当以原设计为居住空间的卧室为最小出租单位，不得分隔搭建后出租。设计用途为餐厅、厨房、卫生间、阳台、过厅、过道、地下储藏室等非居住空间的，不得供人员居住。
> 出租人应当保证出租房屋符合消防安全管理规定，承租人应当在其使用范围内履行消防安全责任。

[第 31 条 · 出租居住的最小出租单位为未分隔的原设计居住卧室 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L338)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租居住的最小出租单位为未分隔的原设计居住卧室。出租居住的最小出租单位为未分隔的原设计居住卧室 -/
def minimumRentalUnit (originalResidentialBedroom subdivided : Bool) : Bool := originalResidentialBedroom && !subdivided

theorem minimumRentalUnitApplies : minimumRentalUnit true false = true := by decide

example : minimumRentalUnit true false = true := by decide
example : minimumRentalUnit true true = false := by decide
```

</details>

> 第三十二条　居民住宅设置合租居住用房或者集体活动场所的，出租人和承租人应当约定建立消防安全管理制度，落实消防安全管理责任。
> 单位承租居民住宅作为集体宿舍供本单位职工居住的，应当按照规定办理相关手续，确定消防安全管理人，落实消防安全管理责任。鼓励出租人在合租居住用房或者集体活动场所配置灭火器材。

[第 32 条 · 单位承租住宅供本单位员工集体住宿时应办理手续并确定管理人 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L351)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位承租住宅供本单位员工集体住宿时应办理手续并确定管理人。单位承租住宅供本单位员工集体住宿时应办理手续并确定管理人 -/
def dormitoryFormalities (organizationTenant residence ownEmployeesDormitory : Bool) : Bool := organizationTenant && residence && ownEmployeesDormitory

theorem dormitoryFormalitiesApplies : dormitoryFormalities true true true = true := by decide

example : dormitoryFormalities true true true = true := by decide
example : dormitoryFormalities true true false = false := by decide
```

</details>

> 第三十三条　任何单位和个人不得在居民住宅区内实施下列行为：
> （一）生产、储存、运输、销售、使用、销毁易燃易爆危险品的；
> （二）擅自改变楼梯间、楼梯（电梯）前室等共用区域使用性质的；
> （三）擅自改变住宅用途，用于餐饮、歌舞娱乐、校外培训或者生产、加工、储存等经营活动的；
> （四）在消防车通道、登高车作业场地或者在消防车通道上方、登高作业面设置障碍物等妨碍消防车通行、灭火救援的；
> （五）在共用楼道、楼顶搭建建（构）筑物、堆放杂物、锁闭安全出口等妨碍安全疏散的；
> （六）埋压、圈占、遮挡消火栓或者占用防火间距的；
> （七）妨碍防火门、防火卷帘的正常使用，或者拆除防火门、防火卷帘的；
> （八）损坏建筑内楼梯间电缆井、管道井的防火分隔或者在电缆井、管道井内堆放杂物等影响消防安全的；
> （九）违法设置生产、储存、经营与居住合用场所的；
> （十）法律、法规规定的其他行为。

[第 33 条 · 禁止擅自改变住宅用途从事列举的经营活动 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L364)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止擅自改变住宅用途从事列举的经营活动。禁止擅自改变住宅用途从事列举的经营活动 -/
def prohibitedConversion (residence unauthorized listedBusinessUse : Bool) : Bool := residence && unauthorized && listedBusinessUse

theorem prohibitedConversionApplies : prohibitedConversion true true true = true := by decide

example : prohibitedConversion true true true = true := by decide
example : prohibitedConversion true false true = false := by decide
```

</details>

> 第三十四条　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。

[第 34 条 · 违法行为已有法律法规责任规定的从其规定 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L386)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法行为已有法律法规责任规定的从其规定。违法行为已有法律法规责任规定的从其规定 -/
def existingLiability (violatesOrdinance liabilityDefinedElsewhere : Bool) : Bool := violatesOrdinance && liabilityDefinedElsewhere

theorem existingLiabilityApplies : existingLiability true true = true := by decide

example : existingLiability true true = true := by decide
example : existingLiability true false = false := by decide
```

</details>

> 第三十七条　违反本条例第二十三条第四款规定的，由消防救援机构或者公安派出所责令改正；拒不改正的，处以二百元罚款。

[第 37 条 · 违反第二十三条第四款且拒不改正的罚款二百元 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L398)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第二十三条第四款且拒不改正的罚款二百元。违反第二十三条第四款且拒不改正的罚款二百元 -/
def setsParkingFine (violatesParagraph orderedToCorrect refuses : Bool) (amount : Nat) : Bool := violatesParagraph && orderedToCorrect && refuses && decide (amount = 200)

theorem setsParkingFineApplies : setsParkingFine true true true 200 = true := by decide

example : setsParkingFine true true true 200 = true := by decide
example : setsParkingFine true true false 200 = false := by decide
```

</details>

> 第三十八条　违反本条例第二十九条第一项规定的，由消防救援机构责令改正，处以二千元以上一万元以下罚款。

[第 38 条 · 违反第二十九条第一项的罚款为二千至一万元 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L410)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第二十九条第一项的罚款为二千至一万元。违反第二十九条第一项的罚款为二千至一万元 -/
def staffingFineInRange (staffingViolation : Bool) (amount : Nat) : Bool := staffingViolation && decide (2000 ≤ amount ∧ amount ≤ 10000)

theorem staffingFineInRangeApplies : staffingFineInRange true 2000 = true := by decide

example : staffingFineInRange true 2000 = true := by decide
example : staffingFineInRange true 10001 = false := by decide
```

</details>

> 第四十一条　本条例所称电动车辆包含电动自行车、电动摩托车、电动轮椅车、电动汽车等电力驱动的车辆。

[第 41 条 · 条例电动车辆包括电力驱动的轮椅车辆 · 查看 Lean 形式化](许昌市居民住宅区消防安全管理条例.lean#L422)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例电动车辆包括电力驱动的轮椅车辆。条例电动车辆包括电力驱动的轮椅车辆 -/
def includesElectricWheelchair (wheelchairVehicle electricallyDriven : Bool) : Bool := wheelchairVehicle && electricallyDriven

theorem includesElectricWheelchairApplies : includesElectricWheelchair true true = true := by decide

example : includesElectricWheelchair true true = true := by decide
example : includesElectricWheelchair true false = false := by decide
```

</details>

### [许昌市政务服务条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42)

2025-10-20公布，自2026-01-01施行。

> 第三十一条　除法律、法规另有规定外，政务服务部门办理政务服务事项不得收取任何费用。依法需要收取费用的，政务服务部门应当公开收费依据和标准，提供现金、银行卡、电子支付等多元化支付方式，并出具合法收费凭证。

[第 31 条 · 全条 · 查看 Lean 形式化](许昌市政务服务条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 对适用本条的政务服务，charge 表示实际收费。
-- 其余命题分别表示法律或法规规定需要收费、收费依据和标准均已公开、
-- 已提供多元支付方式、已出具合法收费凭证。
def meetsFeeRule (charge legalBasis published multiplePayments lawfulReceipt : Prop) : Prop :=
  charge → legalBasis ∧ published ∧ multiplePayments ∧ lawfulReceipt

theorem chargeRequiresLegalBasis
    {charge legalBasis published multiplePayments lawfulReceipt : Prop}
    (compliant : meetsFeeRule charge legalBasis published multiplePayments lawfulReceipt)
    (charged : charge) : legalBasis :=
  (compliant charged).1

example : meetsFeeRule False False False False False := by simp [meetsFeeRule]
example : meetsFeeRule True True True True True := by simp [meetsFeeRule]
example : ¬ meetsFeeRule True True True True False := by simp [meetsFeeRule]
example : ¬ meetsFeeRule True False True True True :=
  fun compliant => chargeRequiresLegalBasis compliant True.intro
```

</details>

### [许昌市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed)

索引公布日 2025-08-14，施行日 2025-08-14。

> 第十四条　公民应当文明上网、理性表达，积极传播正能量，自觉维护网络安全和秩序，抵制网络谣言和不良信息，不得散布他人隐私，不得利用网络从事侵害他人名誉的活动。

[第 14 条 · 公民网络文明行为 · 查看 Lean 形式化](许昌市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民网络文明行为。把积极行为要求与隐私、名誉两项禁止行为纳入同一条文的符合性判断。 -/
structure OnlineConduct where
  civilUse : Bool
  rationalExpression : Bool
  spreadsPositiveInformation : Bool
  maintainsSafetyAndOrder : Bool
  resistsRumorsAndHarmfulInformation : Bool
  disclosesOthersPrivacy : Bool
  infringesOthersReputation : Bool

def compliesWithOnlineConduct (conduct : OnlineConduct) : Prop :=
  (conduct.civilUse = true ∧ conduct.rationalExpression = true ∧
    conduct.spreadsPositiveInformation = true ∧ conduct.maintainsSafetyAndOrder = true ∧
    conduct.resistsRumorsAndHarmfulInformation = true) ∧
  conduct.disclosesOthersPrivacy = false ∧ conduct.infringesOthersReputation = false

theorem complianceProtectsPrivacyAndReputation (conduct : OnlineConduct)
    (compliance : compliesWithOnlineConduct conduct) :
    conduct.disclosesOthersPrivacy = false ∧ conduct.infringesOthersReputation = false :=
  compliance.2

example : compliesWithOnlineConduct ⟨true, true, true, true, true, false, false⟩ := by
  unfold compliesWithOnlineConduct
  decide

example : ¬ compliesWithOnlineConduct ⟨true, true, true, true, true, true, false⟩ := by
  unfold compliesWithOnlineConduct
  decide
```

</details>

> 第二十一条　鼓励无偿献血和自愿捐献造血干细胞、器官组织、遗体。

[第 21 条 · 无偿献血和自愿捐献的鼓励范围 · 查看 Lean 形式化](许昌市文明行为促进条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿献血和自愿捐献的鼓励范围。条文鼓励无偿献血以及自愿捐献造血干细胞、器官组织或遗体 -/
def voluntaryDonationEncouraged (bloodDonation unpaid voluntary stemCellDonation organOrTissueDonation bodyDonation : Bool) : Bool :=
  (bloodDonation && unpaid) || (voluntary && (stemCellDonation || organOrTissueDonation || bodyDonation))

theorem voluntaryDonationEncouragedBoundary :
    voluntaryDonationEncouraged true true true true true true = true ∧ voluntaryDonationEncouraged true false false true true true = false := by decide

example : voluntaryDonationEncouraged true true true true true true = true := by decide
example : voluntaryDonationEncouraged true false false true true true = false := by decide
```

</details>

### [许昌市电动车停放充电消防安全规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529)

索引公布日 2026-08-17，施行日 2026-10-01。

> 第二条　本市行政区域内电动车停放、充电消防安全及其监督管理，适用本规定。
> 本规定所称电动车，是指以车载蓄电池为能源，实现电助力或者电驱动的电动自行车、电动摩托车（含电动两轮摩托车和电动三轮摩托车）、低速电动四轮车等，电动汽车和用于工程专项作业的电动车辆除外。
> 本规定所称电动车停放充电场所，是指在住宅小区、公共建筑、游园广场、商业街区、旅游景区、产业园区、集镇村庄、机关团体、企业事业单位等内部或者周边公共区域按照有关规划和标准设置的，用于电动车停放、充电的公共场所。
> 本规定未作规定的，适用有关法律、法规的规定。

[第 2 条 · 所列车种使用车载蓄电池助力或驱动，电动汽车和工程专项作业车辆除外 · 查看 Lean 形式化](许昌市电动车停放充电消防安全规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列车种使用车载蓄电池助力或驱动，电动汽车和工程专项作业车辆除外。所列车种使用车载蓄电池助力或驱动，电动汽车和工程专项作业车辆除外 -/
def coveredVehicle (batteryAssistOrDrive coveredCategory electricCar engineeringVehicle : Bool) : Bool := batteryAssistOrDrive && coveredCategory && !electricCar && !engineeringVehicle

theorem coveredVehicleApplies : coveredVehicle true true false false = true := by decide

example : coveredVehicle true true false false = true := by decide
example : coveredVehicle true true true false = false := by decide
```

</details>

> 第五条　电动车所有人、使用人是电动车停放、充电消防安全的第一责任人，应当提高电动车规范停放、安全充电的意识，落实消防安全主体责任，自觉遵守相关法律、法规。
> 住宅小区电动车停放、充电消防安全，由物业服务人负责管理；无物业服务人的，由乡镇人民政府、街道办事处和村（居）民委员会组织业主委员会或者业主、物业使用人签订防火协议，确定消防安全管理责任人，按照规定和约定履行消防安全管理责任。
> 公共建筑、游园广场、商业街区、旅游景区、产业园区、集镇村庄、机关团体、企业事业单位等公共场所电动车停放、充电消防安全，由场所的相关管理责任人负责管理。

[第 5 条 · 有物业服务人的住宅小区电动车停放充电消防安全由其管理 · 查看 Lean 形式化](许昌市电动车停放充电消防安全规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有物业服务人的住宅小区电动车停放充电消防安全由其管理。有物业服务人的住宅小区电动车停放充电消防安全由其管理 -/
def propertyProviderManages (residentialCommunity hasProvider : Bool) : Bool := residentialCommunity && hasProvider

theorem propertyProviderManagesApplies : propertyProviderManages true true = true := by decide

example : propertyProviderManages true true = true := by decide
example : propertyProviderManages true false = false := by decide
```

</details>

> 第十一条　推广设置安全便捷的智能充电设施、共享换电设施、无线充电设施等，逐步实行电动车及其蓄电池、充电器信息可查询、安全可追溯的赋码管理，减少电动车充电安全隐患。
> 推广应用电梯智能阻止系统、具有火焰识别报警功能的视频监控系统等技防措施，防止电动车及其蓄电池进楼入户充电，及时控制和处置初期火灾。

[第 11 条 · 逐步对电动车、蓄电池、充电器实行可查询可追溯赋码管理 · 查看 Lean 形式化](许昌市电动车停放充电消防安全规定.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逐步对电动车、蓄电池、充电器实行可查询可追溯赋码管理。逐步对电动车、蓄电池、充电器实行可查询可追溯赋码管理 -/
def codingTarget (vehicle battery charger : Bool) : Bool := vehicle || battery || charger

theorem codingTargetApplies : codingTarget false false true = true := by decide

example : codingTarget false false true = true := by decide
example : codingTarget false false false = false := by decide
```

</details>

> 第十九条　本规定自2026年10月1日起施行。

[第 19 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [许昌市科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6)

索引公布日 2021-10-28，施行日 2022-01-01。

> 第十一条　鼓励和支持企业单独或者与高等院校、科研机构、其他企业联合建立省级以上技术创新中心、工程技术研究中心、产业技术创新战略联盟、产业技术创新中心、新型研发机构、重点实验室等技术研发平台或者基础研究平台。
> 鼓励和支持高等院校、科研机构建设省级以上重点实验室等基础研究平台，申报国家、省自然科学基金重大项目，开展基础研究和应用基础研究，推动关键共性技术、前沿引领技术的突破和创新。

[第 11 条 · 第一款及第二款的平台建设 · 查看 Lean 形式化](许昌市科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款及第二款的平台建设。按主体、平台类别及层级表示科技创新平台建设的鼓励和支持范围。企业可独立建设或与列明主体联合建设。 -/
inductive Builder where
  | enterprise | university | researchInstitution

inductive Platform where
  | development | basicResearch

inductive EnterpriseArrangement where
  | alone | withUniversity | withResearchInstitution | withEnterprise | other

def platformSupported (builder : Builder) (platform : Platform)
    (arrangement : EnterpriseArrangement) (provincialOrHigher : Bool) : Bool :=
  provincialOrHigher && match builder, platform, arrangement with
  | .enterprise, _, .other => false
  | .enterprise, _, _ => true
  | .university, .basicResearch, _ => true
  | .researchInstitution, .basicResearch, _ => true
  | _, _, _ => false

theorem researchInstitutionsSupported (arrangement : EnterpriseArrangement) :
    platformSupported .university .basicResearch arrangement true = true ∧
    platformSupported .researchInstitution .basicResearch arrangement true = true :=
  ⟨rfl, rfl⟩

example : platformSupported .enterprise .development .withUniversity true = true := rfl
example : platformSupported .enterprise .development .withUniversity false = false := rfl
example : platformSupported .enterprise .development .other true = false := rfl
```

</details>

### [许昌市贾鲁河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第一条　为了加强贾鲁河流域生态环境保护，防治水灾害，推进水资源节约集约利用，促进跨行政区域流域协同保护，推动经济社会高质量发展，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的包括推进跨行政区域流域协同保护 · 查看 Lean 形式化](许昌市贾鲁河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的包括推进跨行政区域流域协同保护。立法目的包括推进跨行政区域流域协同保护作为所选条件对应的规则。 -/
def isCoordinationPurpose (crossRegion basinProtection : Bool) : Bool := crossRegion && basinProtection

theorem isCoordinationPurposeApplies : isCoordinationPurpose true true = true := by decide

example : isCoordinationPurpose true true = true := by decide
example : isCoordinationPurpose false true = false := by decide
```

</details>

> 第六条　贾鲁河流域保护实行河湖长制。贾鲁河流域各级河湖长分级分段负责贾鲁河流域的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复和执法监督等工作。

[第 6 条 · 各级河湖长在所分管级别和河段承担水资源保护等职责 · 查看 Lean 形式化](许昌市贾鲁河保护条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级河湖长在所分管级别和河段承担水资源保护等职责。各级河湖长在所分管级别和河段承担水资源保护等职责作为所选条件对应的规则。 -/
def isWithinRiverChiefAssignment (assignedLevel assignedSegment : Bool) : Bool := assignedLevel && assignedSegment

theorem isWithinRiverChiefAssignmentApplies : isWithinRiverChiefAssignment true true = true := by decide

example : isWithinRiverChiefAssignment true true = true := by decide
example : isWithinRiverChiefAssignment true false = false := by decide
```

</details>

### [许昌市钧瓷文化保护和发展条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3)

索引公布日 2024-06-27，施行日 2024-10-01。

> 第十二条　列入保护名录的钧瓷文化资源，有下列情形之一的，应当移出保护名录：
> （一）钧瓷文化资源灭失或者丧失保护价值的；
> （二）非物质文化遗产代表性传承人和技艺代表人丧失传承、传播能力，难以履行传承、传播义务的或者无正当理由不履行传承、传播义务的；
> （三）应当移出保护名录的其他情形。
> 有前款规定情形的，钧瓷文化资源所在地县级文化广电和旅游主管部门应当向市文化广电和旅游主管部门提出移出保护名录的申请并经其审查，审查通过后报市人民政府核准移出保护名录并公布。

[第 12 条 · 移出事由及程序 · 查看 Lean 形式化](许昌市钧瓷文化保护和发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 移出事由及程序。按名录状态和法定事由确认移出义务，并以所在地县级主管部门申请、市级主管部门审查通过、市人民政府核准为公布条件。 -/
structure RemovalGrounds where
  resourceLost : Bool
  protectionValueLost : Bool
  lostTransmissionCapacity : Bool
  difficultToFulfilDuties : Bool
  failedToFulfilDuties : Bool
  justifiedFailure : Bool
  otherStatutoryGround : Bool

def mustRemove (listed : Bool) (grounds : RemovalGrounds) : Prop :=
  listed = true ∧
    (grounds.resourceLost = true ∨ grounds.protectionValueLost = true ∨
      (grounds.lostTransmissionCapacity = true ∧ grounds.difficultToFulfilDuties = true) ∨
      (grounds.failedToFulfilDuties = true ∧ grounds.justifiedFailure = false) ∨
      grounds.otherStatutoryGround = true)

def publishRemoval (listed : Bool) (grounds : RemovalGrounds)
    (countyApplied cityReviewPassed municipalApproval : Bool) : Prop :=
  mustRemove listed grounds ∧ countyApplied = true ∧
    cityReviewPassed = true ∧ municipalApproval = true

theorem publicationRequiresReviewAndApproval
    (listed countyApplied cityReviewPassed municipalApproval : Bool) (grounds : RemovalGrounds)
    (publication : publishRemoval listed grounds countyApplied cityReviewPassed municipalApproval) :
    cityReviewPassed = true ∧ municipalApproval = true :=
  publication.2.2

example : publishRemoval true ⟨true, false, false, false, false, false, false⟩
    true true true := by
  unfold publishRemoval mustRemove
  decide

example : ¬ publishRemoval true ⟨true, false, false, false, false, false, false⟩
    true false true := by
  unfold publishRemoval mustRemove
  decide
```

</details>

### [许昌市餐厨垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第三条　本条例所称餐厨垃圾，是指居民家庭生活以外从事餐饮服务、集体供餐、食品加工的单位和其他生产经营者（以下简称餐厨垃圾产生者），在生产经营活动中产生的食物残渣、食品加工废料、废弃食用油脂、过期食品等。
> 前款所称废弃食用油脂，是指不可再食用的动植物油脂和各类油水混合物。

[第 3 条 · 居民家庭生活以外生产经营中产生的法定类别废物属于餐厨垃圾 · 查看 Lean 形式化](许昌市餐厨垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民家庭生活以外生产经营中产生的法定类别废物属于餐厨垃圾。居民家庭生活以外生产经营中产生的法定类别废物属于餐厨垃圾 -/
def cateringWaste (householdLife fromBusiness coveredCategory : Bool) : Bool := !householdLife && fromBusiness && coveredCategory

theorem cateringWasteApplies : cateringWaste false true true = true := by decide

example : cateringWaste false true true = true := by decide
example : cateringWaste true false true = false := by decide
```

</details>

> 第二十七条　市城乡一体化示范区、经济技术开发区、东城区管委会，按照市人民政府规定的职责权限执行本条例。

[第 27 条 · 三个指定区域管委会按市政府划定职责权限执行条例 · 查看 Lean 形式化](许昌市餐厨垃圾管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三个指定区域管委会按市政府划定职责权限执行条例。三个指定区域管委会按市政府划定职责权限执行条例 -/
def committeeImplements (demonstrationZone developmentZone easternDistrict withinAuthority : Bool) : Bool := (demonstrationZone || developmentZone || easternDistrict) && withinAuthority

theorem committeeImplementsApplies : committeeImplements false true false true = true := by decide

example : committeeImplements false true false true = true := by decide
example : committeeImplements false true false false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [许昌市中心城区河湖水系保护条例](原文/许昌市中心城区河湖水系保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 决定审批主体](条文补录2201.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 公示公开要求](条文补录2401.lean#L11) · [第 7 条 · 并列三项任务](条文补录1101.lean#L13) · [第 8 条 · 层级履行核对](条文补录4701.lean#L13) · [第 9 条 · 主体权利行使](条文补录901.lean#L12) · [第 10 条 · 组织开展活动](条文补录1701.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L31) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 14 条 · 条件义务](条文补录401.lean#L15) · [第 15 条 · 条件义务](条文补录401.lean#L28) · [16](许昌市中心城区河湖水系保护条例.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L41) · [第 18 条 · 征求职责核对](条文补录2801.lean#L13) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [20](许昌市中心城区河湖水系保护条例.lean#L32) · [第 21 条 · 普遍禁止](条文补录701.lean#L27) · [第 22 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 23 条 · 义务](行为规范001.lean#L35) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 25 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 26 条 · 层级履行核对](条文补录4701.lean#L28) · [第 27 条 · 义务](行为规范001.lean#L39) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 29 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L43) · [第 32 条 · 组织活动](条文补录1701.lean#L25) · [第 33 条 · 义务](行为规范001.lean#L47) · [第 34 条 · 规定要求核对](条文补录1401.lean#L26) · [第 35 条 · 并列义务](条文补录401.lean#L54) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 37 条 · 普遍禁止](条文补录701.lean#L40) · [第 38 条 · 禁止行为](条文补录001.lean#L14) · [第 39 条 · 法律法规转致](条文补录1001.lean#L13) · [第 40 条 · 罚款区间](条文补录001.lean#L37) · [第 41 条 · 罚款区间](条文补录001.lean#L53) · [第 42 条 · 罚款区间](数值规则.lean#L11) · [第 43 条 · 罚款区间](条文补录001.lean#L72) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 45 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 46 条 · 何时开始施行](条文补录14402.lean#L14) |
| [许昌市城乡规划条例](原文/许昌市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 6 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 7 条 · 组织实施主体](条文补录2201.lean#L25) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L12) · [9](许昌市城乡规划条例.lean#L70) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 13 条 · 数量下限](条文补录101.lean#L13) · [第 14 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 15 条 · 日数余量](条文补录001.lean#L87) · [第 16 条 · 列举情形之一](条文补录301.lean#L14) · [第 17 条 · 分项义务](条文补录301.lean#L36) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 19 条 · 条件许可行为](条文补录901.lean#L25) · [第 20 条 · 分句条件义务](条文补录601.lean#L14) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 22 条 · 前件与履行记录](条文补录10701.lean#L12) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 24 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L80) · [26](许昌市城乡规划条例.lean#L11) · [第 27 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 29 条 · 条件义务](条文补录401.lean#L67) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 31 条 · 数量下限](条文补录101.lean#L25) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 33 条 · 期限余量](数值规则.lean#L24) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 35 条 · 数量下限](条文补录101.lean#L37) · [第 36 条 · 并列行为核对](条文补录2301.lean#L12) · [第 37 条 · 义务](行为规范001.lean#L54) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 39 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 40 条 · 分句条件义务](条文补录601.lean#L27) · [第 41 条 · 法律法规转致](条文补录1001.lean#L26) · [第 42 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 43 条 · 任一情形](条文补录001.lean#L101) · [44](许昌市城乡规划条例.lean#L36) · [第 45 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 46 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 47 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 48 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 49 条 · 倍数罚款](条文补录101.lean#L49) · [第 50 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 51 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 52 条 · 何时开始施行](条文补录14402.lean#L28) |
| [许昌市城市市容和环境卫生管理条例](原文/许昌市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473) | 54 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 9 条 · 办理管理主体](条文补录2201.lean#L38) · [第 10 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [11](许昌市城市市容和环境卫生管理条例.lean#L11) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 14 条 · 分句条件义务](条文补录601.lean#L40) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 16 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 17 条 · 禁止](行为规范001.lean#L61) · [第 18 条 · 禁止](行为规范001.lean#L65) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 21 条 · 两项禁止](条文补录601.lean#L53) · [第 22 条 · 普遍禁止](条文补录701.lean#L53) · [第 23 条 · 阶段义务](条文补录501.lean#L15) · [第 24 条 · 两项禁止](条文补录601.lean#L66) · [第 25 条 · 条件义务](条文补录401.lean#L80) · [第 26 条 · 禁止行为](条文补录001.lean#L117) · [第 27 条 · 条件下的义务与禁止](条文补录601.lean#L79) · [第 28 条 · 分句条件义务](条文补录601.lean#L92) · [29](许昌市城市市容和环境卫生管理条例.lean#L29) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 33 条 · 办理程度核对](条文补录2501.lean#L39) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 35 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 36 条 · 办理管理主体](条文补录2201.lean#L51) · [第 37 条 · 法律法规转致](条文补录1001.lean#L39) · [第 38 条 · 处罚条件及认定核对](条文补录14401.lean#L11) · [第 39 条 · 罚款区间](条文补录001.lean#L139) · [第 40 条 · 罚款区间](条文补录001.lean#L154) · [第 41 条 · 罚款区间](条文补录001.lean#L168) · [第 42 条 · 罚款区间](条文补录001.lean#L181) · [第 43 条 · 罚款区间](条文补录001.lean#L194) · [第 44 条 · 罚款区间](条文补录001.lean#L207) · [第 45 条 · 罚款区间](条文补录001.lean#L221) · [第 46 条 · 罚款区间](条文补录001.lean#L234) · [第 47 条 · 倍数罚款](条文补录101.lean#L63) · [第 48 条 · 罚款区间](条文补录001.lean#L247) · [第 49 条 · 任一情形](条文补录001.lean#L260) · [第 50 条 · 罚款区间](数值规则.lean#L44) · [第 51 条 · 罚款区间](条文补录001.lean#L275) · [第 52 条 · 工作日数余量](条文补录001.lean#L288) · [第 53 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 54 条 · 何时开始施行](条文补录14402.lean#L42) |
| [许昌市城市建筑垃圾管理条例](原文/许昌市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 职责分工事项](条文补录801.lean#L56) · [第 8 条 · 并列义务](条文补录401.lean#L93) · [第 9 条 · 及时办理](条文补录1201.lean#L13) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 12 条 · 日数余量](条文补录001.lean#L301) · [第 13 条 · 行动优先性核对](条文补录2501.lean#L65) · [第 14 条 · 日数余量](条文补录001.lean#L317) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 16 条 · 分项义务](条文补录301.lean#L55) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 18 条 · 标准规范核对](条文补录1401.lean#L52) · [第 19 条 · 行动优先性核对](条文补录2501.lean#L78) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L72) · [第 23 条 · 按项核对明列禁止](条文补录9301.lean#L114) · [第 24 条 · 分项义务](条文补录301.lean#L77) · [第 25 条 · 罚款区间](条文补录001.lean#L337) · [第 26 条 · 罚款区间](数值规则.lean#L57) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 28 条 · 法律法规转致](条文补录1001.lean#L65) · [29](许昌市城市建筑垃圾管理条例.lean#L11) · [第 30 条 · 何时开始施行](条文补录14201.lean#L14) |
| [许昌市居民住宅区消防安全管理条例](原文/许昌市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018383260f775232) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [2](许昌市居民住宅区消防安全管理条例.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 并列义务](条文补录401.lean#L158) · [5](许昌市居民住宅区消防安全管理条例.lean#L25) · [第 6 条 · 义务](行为规范001.lean#L94) · [第 7 条 · 义务](行为规范001.lean#L98) · [8](许昌市居民住宅区消防安全管理条例.lean#L39) · [9](许昌市居民住宅区消防安全管理条例.lean#L57) · [10](许昌市居民住宅区消防安全管理条例.lean#L74) · [11](许昌市居民住宅区消防安全管理条例.lean#L90) · [12](许昌市居民住宅区消防安全管理条例.lean#L108) · [13](许昌市居民住宅区消防安全管理条例.lean#L127) · [14](许昌市居民住宅区消防安全管理条例.lean#L145) · [15](许昌市居民住宅区消防安全管理条例.lean#L157) · [第 16 条 · 鼓励事项](条文补录1501.lean#L12) · [17](许昌市居民住宅区消防安全管理条例.lean#L175) · [18](许昌市居民住宅区消防安全管理条例.lean#L188) · [19](许昌市居民住宅区消防安全管理条例.lean#L202) · [20](许昌市居民住宅区消防安全管理条例.lean#L214) · [21](许昌市居民住宅区消防安全管理条例.lean#L229) · [22](许昌市居民住宅区消防安全管理条例.lean#L241) · [23](许昌市居民住宅区消防安全管理条例.lean#L255) · [第 24 条 · 义务](行为规范001.lean#L102) · [25](许昌市居民住宅区消防安全管理条例.lean#L270) · [第 26 条 · 义务](行为规范001.lean#L106) · [27](许昌市居民住宅区消防安全管理条例.lean#L283) · [28](许昌市居民住宅区消防安全管理条例.lean#L295) · [29](许昌市居民住宅区消防安全管理条例.lean#L307) · [30](许昌市居民住宅区消防安全管理条例.lean#L323) · [31](许昌市居民住宅区消防安全管理条例.lean#L338) · [32](许昌市居民住宅区消防安全管理条例.lean#L351) · [33](许昌市居民住宅区消防安全管理条例.lean#L364) · [34](许昌市居民住宅区消防安全管理条例.lean#L386) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 36 条 · 罚款区间](数值规则.lean#L83) · [37](许昌市居民住宅区消防安全管理条例.lean#L398) · [38](许昌市居民住宅区消防安全管理条例.lean#L410) · [第 39 条 · 罚款区间](条文补录001.lean#L448) · [第 40 条 · 罚款区间](条文补录001.lean#L461) · [41](许昌市居民住宅区消防安全管理条例.lean#L422) · [第 42 条 · 何时开始施行](条文补录001.lean#L474) |
| [许昌市政务服务条例](原文/许昌市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 6 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 8 条 · 义务](行为规范001.lean#L113) · [第 9 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L117) · [第 11 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 13 条 · 并列行为核对](条文补录2301.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L121) · [第 15 条 · 义务与禁止](条文补录601.lean#L105) · [第 16 条 · 义务](行为规范001.lean#L125) · [第 17 条 · 条件义务](条文补录401.lean#L171) · [第 18 条 · 义务](行为规范001.lean#L129) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 22 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 23 条 · 分句条件义务](条文补录601.lean#L118) · [第 24 条 · 完整前件与排除分支](条文补录13201.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L133) · [第 26 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 28 条 · 义务](行为规范001.lean#L137) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 30 条 · 义务](行为规范001.lean#L141) · [31](许昌市政务服务条例.lean#L12) · [第 32 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 33 条 · 分句条件义务](条文补录601.lean#L131) · [第 34 条 · 并列两项任务](条文补录1101.lean#L26) · [第 35 条 · 及时办理](条文补录1201.lean#L52) · [第 36 条 · 义务](行为规范001.lean#L145) · [第 37 条 · 义务](行为规范001.lean#L149) · [第 38 条 · 义务](行为规范001.lean#L153) · [第 39 条 · 法律法规转致](条文补录1001.lean#L91) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 42 条 · 何时开始施行](条文补录001.lean#L487) |
| [许昌市文明行为促进条例](原文/许昌市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 职责分工事项](条文补录801.lean#L101) · [第 7 条 · 办理程度核对](条文补录2501.lean#L91) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L34) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 12 条 · 分项义务](条文补录301.lean#L100) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [14](许昌市文明行为促进条例.lean#L11) · [第 15 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [21](许昌市文明行为促进条例.lean#L54) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 23 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 24 条 · 义务](行为规范001.lean#L160) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 26 条 · 并列三项任务](条文补录1101.lean#L39) · [第 27 条 · 层级履行核对](条文补录4701.lean#L43) · [第 28 条 · 并列两项任务](条文补录1101.lean#L52) · [第 29 条 · 标准规范核对](条文补录1401.lean#L78) · [第 30 条 · 鼓励事项](条文补录1501.lean#L54) · [第 31 条 · 加强工作](条文补录1701.lean#L38) · [第 32 条 · 及时办理](条文补录1201.lean#L65) · [第 33 条 · 同句分段核对权利与可选行为](条文补录14802.lean#L12) · [第 34 条 · 责任转致核对](条文补录3301.lean#L12) · [第 35 条 · 罚款区间](数值规则.lean#L96) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 37 条 · 何时开始施行](条文补录14201.lean#L42) |
| [许昌市电动车停放充电消防安全规定](原文/许昌市电动车停放充电消防安全规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f8078452529) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [2](许昌市电动车停放充电消防安全规定.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 4 条 · 职责分工事项](条文补录801.lean#L116) · [5](许昌市电动车停放充电消防安全规定.lean#L26) · [第 6 条 · 及时办理](条文补录1201.lean#L78) · [第 7 条 · 条件许可行为](条文补录901.lean#L51) · [第 8 条 · 分项义务](条文补录301.lean#L139) · [第 9 条 · 分项义务](条文补录301.lean#L161) · [第 10 条 · 义务](行为规范001.lean#L167) · [11](许昌市电动车停放充电消防安全规定.lean#L40) · [第 12 条 · 分项禁止](条文补录301.lean#L180) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L171) · [第 15 条 · 并列义务](条文补录401.lean#L197) · [第 16 条 · 法律法规转致](条文补录1001.lean#L130) · [第 17 条 · 罚款区间](条文补录001.lean#L500) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L143) · [19](施行日期.lean#L1) |
| [许昌市科技创新促进条例](原文/许昌市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d50970d660be6) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L205) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 义务](行为规范001.lean#L178) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 8 条 · 义务](行为规范001.lean#L182) · [第 9 条 · 并列两项任务](条文补录1101.lean#L65) · [第 10 条 · 并列三项任务](条文补录1101.lean#L78) · [11](许昌市科技创新促进条例.lean#L11) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [第 14 条 · 并列四项任务](条文补录1101.lean#L91) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 16 条 · 加强工作](条文补录1701.lean#L64) · [第 17 条 · 条件许可行为](条文补录901.lean#L64) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 19 条 · 并列三项任务](条文补录1101.lean#L104) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 22 条 · 并列两项任务](条文补录1101.lean#L117) · [第 23 条 · 并列两项任务](条文补录1101.lean#L130) · [第 24 条 · 逐年办理](条文补录1201.lean#L91) · [第 25 条 · 任一情形](条文补录001.lean#L514) · [第 26 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 27 条 · 何时开始施行](条文补录001.lean#L535) |
| [许昌市贾鲁河保护条例](原文/许昌市贾鲁河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f5a688d470c) | 30 | [1](许昌市贾鲁河保护条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [6](许昌市贾鲁河保护条例.lean#L23) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 8 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 9 条 · 办理程度核对](条文补录2501.lean#L104) · [第 10 条 · 义务](行为规范001.lean#L189) · [第 11 条 · 义务](行为规范001.lean#L193) · [第 12 条 · 层级履行核对](条文补录4701.lean#L73) · [第 13 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 14 条 · 阶段义务](条文补录501.lean#L41) · [第 15 条 · 义务](行为规范001.lean#L197) · [第 16 条 · 加强工作](条文补录1701.lean#L77) · [第 17 条 · 义务](行为规范001.lean#L201) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 20 条 · 并列两项任务](条文补录1101.lean#L143) · [第 21 条 · 并列五项任务](条文补录1101.lean#L156) · [第 22 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 23 条 · 及时办理](条文补录1201.lean#L104) · [第 24 条 · 并列原则核对](条文补录1401.lean#L130) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 26 条 · 分项禁止](条文补录301.lean#L222) · [第 27 条 · 罚款区间](数值规则.lean#L114) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 29 条 · 法律法规转致](条文补录1001.lean#L169) · [第 30 条 · 何时开始施行](条文补录14201.lean#L70) |
| [许昌市钧瓷文化保护和发展条例](原文/许昌市钧瓷文化保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0aa54d860e3) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 6 条 · 机构身份与职责记录](条文补录14801.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L208) · [第 8 条 · 义务](行为规范001.lean#L212) · [第 9 条 · 义务](行为规范001.lean#L216) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 11 条 · 组织活动](条文补录1701.lean#L90) · [12](许昌市钧瓷文化保护和发展条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L220) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 15 条 · 义务](行为规范001.lean#L224) · [第 16 条 · 加强工作](条文补录1701.lean#L103) · [第 17 条 · 并列四项任务](条文补录1101.lean#L169) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 21 条 · 并列两项任务](条文补录1101.lean#L182) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 23 条 · 鼓励事项](条文补录1501.lean#L110) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 26 条 · 鼓励事项](条文补录1501.lean#L138) · [第 27 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 28 条 · 并列两项任务](条文补录1101.lean#L195) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 30 条 · 并列四项任务](条文补录1101.lean#L208) · [第 31 条 · 鼓励事项](条文补录1501.lean#L152) · [第 32 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 33 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 34 条 · 罚款区间](数值规则.lean#L128) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 36 条 · 法律法规转致](条文补录1001.lean#L195) · [第 37 条 · 何时开始施行](条文补录001.lean#L548) |
| [许昌市餐厨垃圾管理条例](原文/许昌市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f6afb044768) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [3](许昌市餐厨垃圾管理条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L156) · [第 5 条 · 加强工作](条文补录1701.lean#L129) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 9 条 · 义务](行为规范001.lean#L250) · [第 10 条 · 先义务后禁止分句核对](条文补录4901.lean#L46) · [第 11 条 · 义务](行为规范001.lean#L254) · [第 12 条 · 明示途径核对](条文补录2701.lean#L25) · [第 13 条 · 义务](行为规范001.lean#L258) · [第 14 条 · 数量下限](条文补录101.lean#L107) · [第 15 条 · 分项义务](条文补录301.lean#L265) · [第 16 条 · 数量上限](条文补录101.lean#L122) · [第 17 条 · 分项义务](条文补录301.lean#L285) · [第 18 条 · 禁止行为](条文补录001.lean#L607) · [第 19 条 · 主体权利行使](条文补录901.lean#L103) · [第 20 条 · 组织活动](条文补录1701.lean#L142) · [第 21 条 · 支持职责核对](条文补录2801.lean#L39) · [第 22 条 · 罚款区间](条文补录001.lean#L626) · [第 23 条 · 罚款区间](数值规则.lean#L154) · [第 24 条 · 罚款区间](条文补录001.lean#L639) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 26 条 · 法律法规转致](条文补录1001.lean#L247) · [27](许昌市餐厨垃圾管理条例.lean#L24) · [第 28 条 · 何时开始施行](条文补录14201.lean#L84) |
| [许昌市城市绿化条例](原文/许昌市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 公示公开要求](条文补录2401.lean#L24) · [第 8 条 · 条件义务](条文补录401.lean#L106) · [第 9 条 · 标准规范核对](条文补录1401.lean#L65) · [第 10 条 · 条件义务](条文补录401.lean#L119) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 12 条 · 阶段义务](条文补录501.lean#L28) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 15 条 · 条件义务](条文补录401.lean#L132) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 18 条 · 条件义务](条文补录401.lean#L145) · [第 19 条 · 义务](行为规范001.lean#L79) · [第 20 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 21 条 · 禁止](行为规范001.lean#L83) · [第 22 条 · 禁止](行为规范001.lean#L87) · [第 23 条 · 数量下限](条文补录101.lean#L77) · [第 24 条 · 日数余量](条文补录001.lean#L350) · [第 25 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 27 条 · 禁止行为](条文补录001.lean#L371) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 29 条 · 倍数罚款](条文补录101.lean#L93) · [第 30 条 · 罚款区间](条文补录001.lean#L389) · [第 31 条 · 罚款区间](条文补录001.lean#L402) · [第 32 条 · 罚款区间](数值规则.lean#L70) · [第 33 条 · 罚款区间](条文补录001.lean#L415) · [第 34 条 · 罚款区间](条文补录001.lean#L432) · [第 35 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 36 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 37 条 · 何时开始施行](条文补录14201.lean#L28) |
| [许昌市机动车和非道路移动机械排气污染防治条例](原文/许昌市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 11 条 · 条件义务](条文补录401.lean#L184) · [第 12 条 · 加强工作](条文补录1701.lean#L51) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 15 条 · 标准规范核对](条文补录1401.lean#L91) · [第 16 条 · 义务](行为规范001.lean#L24) · [第 17 条 · 分句条件禁止](条文补录601.lean#L144) · [第 18 条 · 规定要求核对](条文补录1401.lean#L104) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 20 条 · 主体许可行为](条文补录901.lean#L38) · [第 21 条 · 分项义务](条文补录301.lean#L120) · [第 22 条 · 清单禁止适用](条文补录2001.lean#L41) · [第 23 条 · 分句条件义务](条文补录601.lean#L157) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 25 条 · 责令事项核对](条文补录2601.lean#L12) · [第 26 条 · 依法许可事项核对](条文补录5501.lean#L12) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 28 条 · 法律法规转致](条文补录1001.lean#L117) · [第 29 条 · 何时开始施行](条文补录14201.lean#L56) |
| [许昌市集中供热条例](原文/许昌市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L247) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 7 条 · 义务](行为规范001.lean#L231) · [第 8 条 · 工作日数余量](条文补录001.lean#L561) · [第 9 条 · 义务](行为规范001.lean#L235) · [第 10 条 · 义务](行为规范001.lean#L239) · [第 11 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 12 条 · 办理管理主体](条文补录2201.lean#L64) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 14 条 · 分句条件义务](条文补录601.lean#L170) · [第 15 条 · 阶段义务](条文补录501.lean#L54) · [第 16 条 · 条件许可行为](条文补录901.lean#L77) · [第 17 条 · 办理程度核对](条文补录2501.lean#L117) · [第 18 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 19 条 · 可选决策程序](条文补录3101.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L243) · [第 21 条 · 后续时点下的可选路径记录](条文补录12301.lean#L30) · [第 22 条 · 条件许可行为](条文补录901.lean#L90) · [第 23 条 · 条件义务](条文补录401.lean#L210) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L143) · [第 25 条 · 条件义务](条文补录401.lean#L223) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 27 条 · 清单义务适用](条文补录2001.lean#L55) · [第 28 条 · 条件义务](条文补录401.lean#L236) · [第 29 条 · 办理管理主体](条文补录2201.lean#L77) · [第 30 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 31 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 32 条 · 阶段义务](条文补录501.lean#L67) · [第 33 条 · 禁止行为](条文补录001.lean#L574) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 35 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 36 条 · 分句条件义务](条文补录601.lean#L183) · [第 37 条 · 立即办理](条文补录1201.lean#L117) · [第 38 条 · 法律法规转致](条文补录1001.lean#L208) · [第 39 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 40 条 · 罚款区间](数值规则.lean#L141) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 42 条 · 何时开始施行](条文补录001.lean#L594) |
