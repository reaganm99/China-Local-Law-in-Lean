# 庆阳市地方性法规

[返回甘肃省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 8 件**　共归档 8 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 360 / 360 个可计条号，其中 353 条涉及具体规则，另有 7 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [庆阳市人民代表大会及其常务委员会立法程序规则](https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8)

按索引 2024-08-13 公布版本，2024-09-01 施行。

> 第五条　市人民代表大会及其常务委员会通过聘请立法顾问、建立全过程人民民主立法实践基地、设立立法研究咨询基地等办法和措施，深入听取基层群众及有关方面对法律草案和立法工作的意见建议。

[第 5 条 · 市人大的基层意见征集职责 · 查看 Lean 形式化](庆阳市人民代表大会及其常务委员会立法程序规则.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大的基层意见征集职责。市人大及常委会通过立法顾问、实践基地或研究咨询基地等听取基层及有关方面意见 -/
def publicLegislativeConsultation (municipalCongressOrStandingCommittee legislativeAdvisers democraticPracticeBase researchConsultationBase grassrootsInput legislativeDraftOrWork : Bool) : Bool :=
  municipalCongressOrStandingCommittee && (legislativeAdvisers || democraticPracticeBase || researchConsultationBase) && grassrootsInput && legislativeDraftOrWork

theorem publicLegislativeConsultationBoundary :
    publicLegislativeConsultation true true true true true true = true ∧ publicLegislativeConsultation true true true true true false = false := by decide

example : publicLegislativeConsultation true true true true true true = true := by decide
example : publicLegislativeConsultation true true true true true false = false := by decide
```

</details>

> 第三十九条　列入市人民代表大会常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及起草、修改、废止的说明等向社会公布，征求意见，但经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或电子邮件等方式向常务委员会法制工作机构提出，由法制工作机构负责收集、整理。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](庆阳市人民代表大会及其常务委员会立法程序规则.lean#L13)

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

### [庆阳市农村住房建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904)

索引公布日 2023-12-21，施行日 2024-05-01。

> 第二十七条　农村村民经批准易地新建住房的，应当在新建住房核查验收后，一年内拆除原有住房及其构筑物或者其他附属设施，并将原宅基地退还本集体经济组织。

[第 27 条 · 易地新建住房后的拆除与宅基地退还 · 查看 Lean 形式化](庆阳市农村住房建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易地新建住房后的拆除与宅基地退还。获准易地新建住房的农村村民，应在新房核查验收后一年内完成拆除，并将原宅基地退还本集体经济组织。 -/
def relocationDutiesFulfilled
    (approvedRelocation completedInspection demolishedWithinYear returnedToCollective : Bool) : Bool :=
  approvedRelocation && completedInspection && demolishedWithinYear && returnedToCollective

theorem demolition_alone_does_not_satisfy_relocation_duties :
    relocationDutiesFulfilled true true true false = false := by decide

example : relocationDutiesFulfilled true true true true = true := by decide
example : relocationDutiesFulfilled true true false true = false := by decide
```

</details>

### [庆阳市机动车停车设施规划建设和停放管理条例](https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907)

索引公布日 2021-04-26，施行日 2021-07-01。

> 第二条　本市行政区域内机动车停车设施的规划、建设、使用及停车服务、管理等活动和行为适用本条例。
> 本条例所称机动车停车设施，是指用于机动车停放的露天或者室内（含地上和地下，平面和立体）场所，包括公共停车场（库）、专用停车场（库）、临时停车场和道路停车泊位。
> 公共停车场（库）是指主要供社会车辆停放的场所。
> 专用停车场（库）是指主要供本单位人员、本居住区业主或者其他特定人员停放机动车以及危险化学品运输等特种车辆停放的场所。
> 临时停车场是指临时设置的停放机动车的场所。
> 道路停车泊位是指依法在道路内施划并规定使用时间的临时占用道路停放机动车的场所。

[第 2 条 · 适用活动及地域 · 查看 Lean 形式化](庆阳市机动车停车设施规划建设和停放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用活动及地域。本市行政区域内停车设施规划、建设、使用及停车服务、管理活动适用。 -/
inductive ParkingActivity where
  | planning | construction | use | service | administration | unrelated

def parkingRulesApply (inCity : Bool) (activity : ParkingActivity) : Bool :=
  inCity && (match activity with | .unrelated => false | _ => true)

theorem parking_service_outside_city : parkingRulesApply false .service = false := rfl

example : parkingRulesApply true .planning = true := rfl
example : parkingRulesApply true .unrelated = false := rfl
```

</details>

> 第十三条　新建、改建、扩建下列建筑和场所时，应当按照标准配建、增（扩）建停车场（库）：
> （一）火车站、港口、航空港和公路客运、货运枢纽；
> （二）行政事业单位办公场所、学校、幼儿园、体育（场）馆、影（剧）院、图书馆、医院和会展场所；
> （三）风景名胜区及其他旅游景点；
> （四）大（中）型商场、集贸市场、宾馆、饭店和商务办公场所等经营性场所；
> （五）法律法规和规章规定的其他大型公共建筑。
> 本条前款规定的公共建筑、经营性场所，在本条例实施前未配建停车场（库）或者配建停车场（库）达不到标准的，应当根据实际情况补建停车场（库）。

[第 13 条 · 列明建筑和场所的停车场建设义务 · 查看 Lean 形式化](庆阳市机动车停车设施规划建设和停放管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明建筑和场所的停车场建设义务。列明场所的新建、改建或扩建须按标准配建或增建。实施前未达到配建标准的列明公共建筑和经营性场所须根据实际情况补建。 -/
inductive ParkingProvision where
  | absent | belowStandard | meetsStandard

def requiresParkingWithWorks (listed newRebuiltOrExpanded : Bool) : Bool :=
  listed && newRebuiltOrExpanded

def requiresParkingSupplement (listedPublicOrCommercial predatesOrdinance : Bool)
    (provision : ParkingProvision) : Bool :=
  listedPublicOrCommercial && predatesOrdinance &&
    (match provision with | .meetsStandard => false | _ => true)

theorem listed_existing_without_parking :
    requiresParkingSupplement true true .absent = true := rfl

example : requiresParkingWithWorks true true = true := rfl
example : requiresParkingSupplement true true .meetsStandard = false := rfl
```

</details>

### [庆阳市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f)

索引公布日 2022-06-29，施行日 2022-08-01。

> 第二条　在本市行政区域内燃气的规划与建设、经营管理、储备保供与服务使用、设施保护、安全管理与事故处置及相关活动，适用本条例。
> 天然气、液化石油气的生产，城乡门站以外的天然气管道输送，燃气作为工业生产原料的使用，沼气、秸秆气的生产和使用，不适用本条例。
> 本条例所称燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气）、液化石油气和人工煤气等。

[第 2 条 · 燃气活动适用边界 · 查看 Lean 形式化](庆阳市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气活动适用边界。本市行政区域内所列燃气活动适用条例。天然气和液化石油气生产、城乡门站外管输、工业原料用途和沼气秸秆气的生产使用除外。 -/
inductive GasActivity where
  | regulated | naturalGasOrLpgProduction | pipelineBeyondGate
  | industrialFeedstock | biomassGasProductionOrUse | unrelated

def gasRulesApply (inCity : Bool) (activity : GasActivity) : Bool :=
  inCity && (match activity with | .regulated => true | _ => false)

theorem feedstock_use_excluded :
    gasRulesApply true .industrialFeedstock = false := rfl

example : gasRulesApply true .regulated = true := rfl
example : gasRulesApply false .regulated = false := rfl
```

</details>

> 第二十九条　市、县（区）住房和城乡建设部门应当会同城乡规划等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。
> 燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动：
> （一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
> （二）进行爆破、取土等作业或者动用明火；
> （三）倾倒、排放腐蚀性物质；
> （四）放置易燃易爆危险物品或者种植深根植物；
> （五）其他危及燃气设施安全的活动。

[第 29 条 · 保护范围划定和公布 · 查看 Lean 形式化](庆阳市燃气管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围划定和公布。市、县（区）住建部门会同相关部门依国家规定划定保护范围并向社会公布。 -/
def completesGasZoneDesignation (jointDesignation followsNationalRules publicNotice : Bool) :
    Bool :=
  jointDesignation && followsNationalRules && publicNotice

theorem public_notice_required (jointDesignation followsNationalRules : Bool) :
    completesGasZoneDesignation jointDesignation followsNationalRules false = false := by
  cases jointDesignation <;> cases followsNationalRules <;> rfl

example : completesGasZoneDesignation true true true = true := rfl
example : completesGasZoneDesignation false true true = false := rfl
```

</details>

> 第四十四条　市、县（区）住房和城乡建设部门应当对本行政区域内燃气重大危险源定期进行监督检查，督促燃气经营者做好重大危险源辩识、安全评估、分级建档、安全监控设施使用等工作。

[第 44 条 · 定期监督检查和督促义务 · 查看 Lean 形式化](庆阳市燃气管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定期监督检查和督促义务。市、县（区）住房城乡建设部门须定期监督检查辖区燃气重大危险源，并督促经营者开展规定工作。 -/
def performsInspectionDuties (regularInspection supervisionOfOperator : Bool) : Bool :=
  regularInspection && supervisionOfOperator

theorem regular_checks_required :
    performsInspectionDuties false true = false := rfl

example : performsInspectionDuties true true = true := rfl
example : performsInspectionDuties true false = false := rfl
```

</details>

> 第五十三条　违反本条例规定，县级以上地方人民政府及其住房和城乡建设部门和其他有关部门，不依法作出行政许可决定或者办理批准文件的，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本条例规定履行职责的行为的，对直接负责的主管人员和其他直接责任人员，依法予以处分；直接负责的主管人员和其他直接责任人员的行为构成犯罪的，依法追究刑事责任。

[第 53 条 · 直接责任人员处分条件 · 查看 Lean 形式化](庆阳市燃气管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接责任人员处分条件。主管政府及有关部门违法办理许可或批准文件、发现或接报违法行为却不查处或有其他失职行为，对直接责任人员依法处分。 -/
def disciplineApplies (directlyResponsible illegalApproval foundViolation reportedViolation
    investigated otherFailure : Bool) : Bool :=
  directlyResponsible &&
    (illegalApproval || ((foundViolation || reportedViolation) && !investigated) || otherFailure)

theorem unhandled_report_triggers_discipline :
    disciplineApplies true false false true false false = true := rfl

example : disciplineApplies true true false false false false = true := rfl
example : disciplineApplies true false false true true false = false := rfl
```

</details>

> 第五十五条　本条例下列用语的含义：
> （一）燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等。
> （二）燃气燃烧器具，是指以燃气为燃料的燃烧器具，包括居民家庭和商业用户所使用的燃气灶、热水器、沸水器、采暖器、空调器等器具。

[第 55 条 · 燃气燃烧器具定义 · 查看 Lean 形式化](庆阳市燃气管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气燃烧器具定义。以燃气为燃料的燃烧器具属于本条定义。 -/
def isGasBurningAppliance (isCombustionAppliance fueledByGas : Bool) : Bool :=
  isCombustionAppliance && fueledByGas

theorem gas_burning_appliance_included : isGasBurningAppliance true true = true := rfl

example : isGasBurningAppliance true true = true := rfl
example : isGasBurningAppliance true false = false := rfl
```

</details>

### [庆阳市物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148)

索引公布日 2022-06-29，施行日 2022-06-29。

> 第二十一条　业主委员会未按照业主大会议事规则的规定组织召开业主大会定期会议，或者发生应当召开业主大会临时会议的情况，业主委员会不履行组织召开会议职责的，街道办事处或者乡（镇）人民政府应当指导督促居民委员会及时组织召开。

[第 21 条 · 业主大会会议组织 · 查看 Lean 形式化](庆阳市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主大会会议组织。漏开定期会议或未履行临时会议召集职责时，基层政府应指导督促居委会组织召开。 -/
def mustGuideMeeting (regularOmitted extraordinaryRequired extraordinaryOrganized : Bool) : Bool :=
  regularOmitted || (extraordinaryRequired && !extraordinaryOrganized)

theorem guidance_for_unorganized_extraordinary_meeting (regularOmitted : Bool) :
    mustGuideMeeting regularOmitted true false = true := by
  cases regularOmitted <;> decide

example : mustGuideMeeting true false false = true := by decide
example : mustGuideMeeting false true true = false := by decide
```

</details>

> 第三十四条　建设单位依法与物业服务人订立的前期物业服务合同约定的服务期限届满前，业主委员会或者业主与新物业服务人订立的物业服务合同生效的，前期物业服务合同终止。

[第 34 条 · 前期物业服务合同提前终止 · 查看 Lean 形式化](庆阳市物业管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前期物业服务合同提前终止。依法订立的前期合同期限届满前，业主委员会或者业主与新物业服务人订立的合同生效时，前期合同终止。 -/
def priorContractTerminates (lawfulPriorContract authorizedReplacement effectiveReplacement : Bool)
    (effectiveTime priorExpiry : Nat) : Bool :=
  lawfulPriorContract && authorizedReplacement && effectiveReplacement &&
    decide (effectiveTime < priorExpiry)

theorem ends_on_early_replacement (effectiveTime priorExpiry : Nat)
    (early : effectiveTime < priorExpiry) :
    priorContractTerminates true true true effectiveTime priorExpiry = true := by
  simp [priorContractTerminates, early]

example : priorContractTerminates true true true 4 5 = true := by decide
example : priorContractTerminates true true true 5 5 = false := by decide
example : priorContractTerminates true true false 4 5 = false := by decide
```

</details>

> 第五十条　物业服务人应当根据物业服务合同的约定，委托专门机构承担电梯、防雷装置、消防设施和器材等的养护、检测、维修以及清扫保洁、园林绿化、工程施工等专项服务，但不得将物业管理区域内的全部物业管理一并委托或者转交给其他单位或者个人。
> 电梯、压力容器等特种设备和消防器材、设施应当委托具备专业资质的检测机构进行定期检验检测，委托具备专业资质的维护保养机构负责日常维护、保养。

[第 50 条 · 物业服务整体委托和转交限制 · 查看 Lean 形式化](庆阳市物业管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务整体委托和转交限制。物业服务人不得将区域内的全部物业管理一并委托或转交给其他单位或个人。 -/
def prohibitedManagementDisposition
    (wholeAreaManagement entrusted transferred recipientIsOther : Bool) : Bool :=
  wholeAreaManagement && (entrusted || transferred) && recipientIsOther

theorem whole_management_transfer_prohibited (entrusted : Bool) :
    prohibitedManagementDisposition true entrusted true true = true := by
  cases entrusted <;> decide

example : prohibitedManagementDisposition true true false true = true := by decide
example : prohibitedManagementDisposition false true false true = false := by decide
```

</details>

> 第七十九条　违反本条例第六十三条第（五）项规定，损坏房屋承重结构，破坏房屋外貌，擅自改变房屋用途，由市、县（区）住房和城乡建设主管部门责令限期改正，恢复原状，按情节轻重，处一千元以上三万元以下罚款；造成他人损失的，应赔偿损失。
> 违反本条例第六十三条第（六）项规定，对房屋的内外承重墙、梁、柱、楼板、阳台、天台、屋面等进行违章凿、拆、搭占的，由市、县（区）住房和城乡建设主管部门责令限期改正，恢复原状，按情节轻重，处一千元以上三万元以下罚款；造成他人损失的，应赔偿损失。
> 违反本条例第六十三条第（七）项规定，存放不符合安全标准的易燃、易爆、剧毒、放射性危险物品和超过荷载的物品的，由相关职能部门责令限期改正，恢复原状，按情节轻重，处一千元以上三万元以下罚款；构成违反治安管理行为的，给予治安管理处罚；构成犯罪的，依法追究刑事责任；造成他人损失的，应赔偿损失。
> 违反本条例第六十三条第（八）项规定，利用房屋从事危害公共利益和侵害他人正当权益的活动的，由相关职能部门责令限期改正，恢复原状，按情节轻重，处一千元以上三万元以下罚款；构成违反治安管理行为的，给予治安管理处罚；构成犯罪的，依法追究刑事责任；造成他人损失的，应赔偿损失。

[第 79 条 · 第六十三条第五项或第六项违规罚款幅度 · 查看 Lean 形式化](庆阳市物业管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六十三条第五项或第六项违规罚款幅度。第五项或第六项违规由市、县（区）住房和城乡建设主管部门按情节处罚，罚款范围含人民币一千元和三万元。 -/
def housingFineInStatutoryRange (violationItem fineYuan : Nat) : Bool :=
  (decide (violationItem = 5) || decide (violationItem = 6)) &&
    decide (1000 ≤ fineYuan ∧ fineYuan ≤ 30000)

theorem housing_fine_includes_upper_limit (violationItem : Nat)
    (applicable : violationItem = 5 ∨ violationItem = 6) :
    housingFineInStatutoryRange violationItem 30000 = true := by
  rcases applicable with rfl | rfl <;> decide

example : housingFineInStatutoryRange 5 1000 = true := by decide
example : housingFineInStatutoryRange 6 30001 = false := by decide
example : housingFineInStatutoryRange 5 999 = false := by decide
```

</details>

> 第八十条　业主以业主大会或者业主委员会的名义，从事违反法律、法规的活动，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予治安管理处罚。

[第 80 条 · 违法使用业主大会或业主委员会名义的责任分流 · 查看 Lean 形式化](庆阳市物业管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法使用业主大会或业主委员会名义的责任分流。业主以业主大会或业主委员会的名义从事违法活动时，依是否构成犯罪区分刑事追责与治安管理处罚。 -/
inductive NameMisuseConsequence where
  | outsideArticle
  | criminalAccountability
  | publicOrderPenalty
  deriving DecidableEq

def nameMisuseConsequence (owner namedBody unlawful criminal : Bool) : NameMisuseConsequence :=
  if owner && namedBody && unlawful then
    if criminal then .criminalAccountability else .publicOrderPenalty
  else .outsideArticle

theorem noncriminal_misuse_receives_public_order_penalty :
    nameMisuseConsequence true true true false = .publicOrderPenalty := by decide

example : nameMisuseConsequence true true true true = .criminalAccountability := by decide
example : nameMisuseConsequence true true false false = .outsideArticle := by decide
```

</details>

### [庆阳市禁牧条例](https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21)

索引公布日 2021-09-02，施行日 2021-10-01。

> 第三条　本条例所称禁牧，是指在划定的禁牧区域，实施禁止放养羊、牛、驴、骡、马等草食动物的管护措施。

[第 3 条 · 禁牧的定义 · 查看 Lean 形式化](庆阳市禁牧条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁牧的定义。禁牧指在划定区域禁止放养草食动物的管护措施。 -/
def isGrazingBan (designatedArea prohibitsFreeGrazingOfHerbivores : Bool) : Bool :=
  designatedArea && prohibitsFreeGrazingOfHerbivores

theorem designation_required_for_grazing_ban (prohibition : Bool) :
    isGrazingBan false prohibition = false := rfl

example : isGrazingBan true true = true := rfl
example : isGrazingBan true false = false := rfl
```

</details>

> 第五条　下列区域实行禁牧：
> （一）幼林地；
> （二）自然保护区；
> （三）风景名胜区；
> （四）严重退化、沙化、盐碱化、荒漠化的草原和生态脆弱区、重要水源涵养区的草原；
> （五）划定的饮用水水源一级保护区；
> （六）划定的沙化土地封禁保护区域；
> （七）河道堤防和护堤地；
> （八）划定封禁的山区、丘陵区、风沙区以及容易发生水土流失的其他区域；
> （九）法律、法规规定禁牧的其他区域。

[第 5 条 · 禁牧区域范围 · 查看 Lean 形式化](庆阳市禁牧条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁牧区域范围。列明幼林地、自然保护区、风景名胜区、特定草原、划定的水源或沙化保护区、河道堤防、划定的封禁区及其他法定禁牧地。 -/
inductive GrazingArea where
  | youngForest | natureReserve | scenicArea | specifiedGrassland
  | designatedWaterSource | designatedDesertifiedLand | riverEmbankment
  | designatedErosionArea | otherStatutoryBan | otherArea

def grazingProhibitedIn (area : GrazingArea) : Bool :=
  match area with | .otherArea => false | _ => true

theorem river_embankment_closed_to_grazing :
    grazingProhibitedIn .riverEmbankment = true := rfl

example : grazingProhibitedIn .natureReserve = true := rfl
example : grazingProhibitedIn .otherArea = false := rfl
```

</details>

> 第十二条　违反本条例规定，在第五条第一项至六项禁牧区域内放养羊、牛、驴、骡、马等草食动物的，依照有关法律、法规的规定处罚。
> 违反本条例规定，在第五条第七项禁牧区域内放养羊、牛、驴、骡、马等草食动物的，由市、县（区）水务主管部门给予警告，责令停止违法行为，并处每次每只羊五十元罚款，每次每头牛、驴、骡、马等草食动物一百元罚款，每次累计罚款不得超过一万元。

[第 12 条 · 第七项禁牧区域的单次罚款 · 查看 Lean 形式化](庆阳市禁牧条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七项禁牧区域的单次罚款。第七项禁牧区域由水务主管部门给予警告、责令停止并处罚款，每次每只羊五十元，其他所列草食动物每头一百元，单次最高一万元。 -/
def embankmentFine (sheep otherHerbivores : Nat) : Nat :=
  min (50 * sheep + 100 * otherHerbivores) 10000

theorem embankment_fine_capped (sheep otherHerbivores : Nat) :
    embankmentFine sheep otherHerbivores ≤ 10000 := Nat.min_le_right _ _

example : embankmentFine 2 3 = 400 := by decide
example : embankmentFine 0 101 = 10000 := by decide
```

</details>

### [庆阳市董志塬保护条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838)

索引公布日 2025-08-20，施行日 2025-12-01。

> 第三条　董志塬保护坚持党的领导，落实重在保护、要在治理的要求，贯彻生态优先、绿色发展，因地制宜、分类施策，统筹规划、协同推进的原则，确保面积不减少、功能不退化、生态有改善、质量有提升。

[第 3 条 · 面积、功能、生态和质量目标 · 查看 Lean 形式化](庆阳市董志塬保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 面积、功能、生态和质量目标。保护要求确保面积不减少、功能不退化、生态有改善、质量有提升。 -/
def meetsProtectionTargets (areaRetained functionRetained ecologyImproved qualityImproved : Bool) :
    Bool :=
  areaRetained && functionRetained && ecologyImproved && qualityImproved

theorem area_loss_fails_protection_targets (functionRetained ecologyImproved qualityImproved : Bool) :
    meetsProtectionTargets false functionRetained ecologyImproved qualityImproved = false := rfl

example : meetsProtectionTargets true true true true = true := rfl
example : meetsProtectionTargets true true true false = false := rfl
```

</details>

> 第三十五条　任何单位和个人有权对实施董志塬保护规划和相关建设活动进行监督，对违反董志塬保护的行为有权投诉、举报和控告。

[第 35 条 · 监督权及投诉、举报、控告权 · 查看 Lean 形式化](庆阳市董志塬保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督权及投诉、举报、控告权。任何单位或个人可以监督保护规划实施和相关建设，亦可以就违反保护的行为投诉、举报和控告。 -/
inductive ProtectionAction where
  | overseePlanning | overseeConstruction | complain | report | accuse

def protectionActionAllowed (action : ProtectionAction) (protectionViolation : Bool) : Bool :=
  match action with
  | .overseePlanning | .overseeConstruction => true
  | .complain | .report | .accuse => protectionViolation

theorem construction_open_to_oversight :
    protectionActionAllowed .overseeConstruction false = true := rfl

example : protectionActionAllowed .report true = true := rfl
example : protectionActionAllowed .accuse false = false := rfl
```

</details>

> 第四十六条　本条例自2025年12月1日起施行。

[第 46 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251201 day

theorem boundary : ¬ started 20251130 ∧ started 20251201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [庆阳市人民代表大会及其常务委员会立法程序规则](原文/庆阳市人民代表大会及其常务委员会立法程序规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L12) · [5](庆阳市人民代表大会及其常务委员会立法程序规则.lean#L44) · [第 6 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 9 条 · 阶段义务](条文补录501.lean#L15) · [第 10 条 · 阶段义务](条文补录501.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 13 条 · 听取职责核对](条文补录2801.lean#L13) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 18 条 · 并列行为核对](条文补录2301.lean#L12) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 派员职责核对](条文补录2801.lean#L26) · [第 21 条 · 所列场合的承办核对](条文补录10601.lean#L12) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 24 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 26 条 · 过半数](条文补录101.lean#L13) · [第 27 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 28 条 · 条件许可行为](条文补录901.lean#L12) · [第 29 条 · 条件义务](条文补录401.lean#L15) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 33 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 34 条 · 派员职责核对](条文补录2801.lean#L39) · [第 35 条 · 条件义务](条文补录401.lean#L28) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 37 条 · 报告报送要求](条文补录2401.lean#L11) · [第 38 条 · 报告报送要求](条文补录2401.lean#L24) · [39](庆阳市人民代表大会及其常务委员会立法程序规则.lean#L13) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 41 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 42 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 44 条 · 过半数](条文补录101.lean#L26) · [第 45 条 · 可选办理方式](条文补录3101.lean#L82) · [第 46 条 · 条件义务](条文补录401.lean#L41) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 48 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 49 条 · 日数余量](条文补录001.lean#L14) · [第 50 条 · 条件许可行为](条文补录901.lean#L25) · [第 51 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 52 条 · 直接负责事项](条文补录801.lean#L11) · [第 53 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 54 条 · 决定审批主体](条文补录2201.lean#L12) · [第 55 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 56 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 57 条 · 日数余量](条文补录001.lean#L27) · [第 58 条 · 提请决定与决定记录](条文补录11601.lean#L13) · [第 59 条 · 条件许可行为](条文补录901.lean#L38) · [第 60 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 61 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 62 条 · 条件义务](条文补录401.lean#L54) · [第 63 条 · 义务](行为规范001.lean#L20) · [第 64 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 65 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 66 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 67 条 · 何时开始施行](条文补录14201.lean#L14) |
| [庆阳市农村住房建设管理条例](原文/庆阳市农村住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0acbd72b6904) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 规划方案核对](条文补录1401.lean#L26) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 10 条 · 并列行为核对](条文补录2301.lean#L26) · [第 11 条 · 组织职责核对](条文补录2801.lean#L52) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 14 条 · 禁止行为](条文补录001.lean#L45) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 16 条 · 列举情形之一](条文补录301.lean#L14) · [第 17 条 · 工作日数余量](条文补录001.lean#L61) · [第 18 条 · 任一情形](条文补录001.lean#L75) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 20 条 · 并列原则核对](条文补录1401.lean#L39) · [第 21 条 · 标准规范核对](条文补录1401.lean#L52) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 24 条 · 义务](行为规范001.lean#L27) · [第 25 条 · 期限余量](数值规则.lean#L11) · [第 26 条 · 工作日数余量](条文补录001.lean#L94) · [27](庆阳市农村住房建设管理条例.lean#L11) · [第 28 条 · 条件禁止](条文补录401.lean#L67) · [第 29 条 · 数量上限](条文补录101.lean#L41) · [第 30 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 31 条 · 层级职责核对](条文补录4701.lean#L13) · [第 32 条 · 并列三项任务](条文补录1101.lean#L13) · [第 33 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 34 条 · 义务](行为规范001.lean#L31) · [第 35 条 · 义务](行为规范001.lean#L35) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 37 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 38 条 · 罚款区间](条文补录001.lean#L108) · [第 39 条 · 罚款区间](条文补录001.lean#L121) · [第 40 条 · 罚款区间](条文补录001.lean#L134) · [第 41 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 42 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 43 条 · 何时开始施行](条文补录001.lean#L147) |
| [庆阳市机动车停车设施规划建设和停放管理条例](原文/庆阳市机动车停车设施规划建设和停放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](庆阳市机动车停车设施规划建设和停放管理条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 条件许可行为](条文补录901.lean#L51) · [第 7 条 · 推进职责核对](条文补录2801.lean#L65) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 9 条 · 义务](行为规范001.lean#L42) · [第 10 条 · 层级履行核对](条文补录4701.lean#L28) · [第 11 条 · 条件义务](条文补录401.lean#L80) · [第 12 条 · 分句条件义务](条文补录601.lean#L27) · [13](庆阳市机动车停车设施规划建设和停放管理条例.lean#L32) · [第 14 条 · 并列义务](条文补录401.lean#L93) · [第 15 条 · 并列行为核对](条文补录2301.lean#L40) · [第 16 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 18 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 20 条 · 分项义务](条文补录301.lean#L38) · [第 21 条 · 义务](行为规范001.lean#L46) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 23 条 · 普遍禁止](条文补录701.lean#L14) · [第 24 条 · 义务](行为规范001.lean#L50) · [第 25 条 · 直接禁止行为](条文补录14802.lean#L13) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 27 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 28 条 · 条件禁止](条文补录401.lean#L106) · [第 29 条 · 并列行为核对](条文补录2301.lean#L54) · [第 30 条 · 义务](行为规范001.lean#L54) · [第 31 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 32 条 · 任一情形](条文补录001.lean#L160) · [第 33 条 · 制定文件](条文补录1601.lean#L12) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 35 条 · 列举情形之一](条文补录301.lean#L58) · [第 36 条 · 层级履行核对](条文补录4701.lean#L43) · [第 37 条 · 并列时效核对](条文补录2301.lean#L68) · [第 38 条 · 并列义务](条文补录401.lean#L119) · [第 39 条 · 罚款区间](数值规则.lean#L25) · [第 40 条 · 罚款区间](条文补录001.lean#L178) · [第 41 条 · 倍数罚款](条文补录101.lean#L52) · [第 42 条 · 罚款区间](条文补录001.lean#L192) · [第 43 条 · 罚款区间](条文补录001.lean#L207) · [第 44 条 · 罚款区间](条文补录001.lean#L220) · [第 45 条 · 罚款区间](条文补录001.lean#L235) · [第 46 条 · 罚款区间](条文补录001.lean#L248) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 48 条 · 处理依据转引核对](条文补录14801.lean#L11) · [第 49 条 · 何时开始施行](条文补录14201.lean#L28) |
| [庆阳市燃气管理条例](原文/庆阳市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](庆阳市燃气管理条例.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 6 条 · 日数余量](条文补录001.lean#L261) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 9 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 11 条 · 并列义务](条文补录401.lean#L132) · [第 12 条 · 义务](行为规范001.lean#L61) · [第 13 条 · 分句条件义务](条文补录601.lean#L79) · [第 14 条 · 义务](行为规范001.lean#L65) · [第 15 条 · 义务](行为规范001.lean#L69) · [第 16 条 · 禁止行为](条文补录001.lean#L276) · [第 17 条 · 分项义务](条文补录301.lean#L83) · [第 18 条 · 规定要求核对](条文补录1401.lean#L65) · [第 19 条 · 分项义务](条文补录301.lean#L107) · [第 20 条 · 义务](行为规范001.lean#L73) · [第 21 条 · 提前量](条文补录101.lean#L67) · [第 22 条 · 并列三项任务](条文补录1101.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L77) · [第 24 条 · 义务](行为规范001.lean#L81) · [第 25 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 26 条 · 禁止行为](条文补录001.lean#L298) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 28 条 · 期限余量](数值规则.lean#L38) · [29](庆阳市燃气管理条例.lean#L31) · [第 30 条 · 工作日数余量](条文补录001.lean#L318) · [第 31 条 · 义务](行为规范001.lean#L85) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 33 条 · 标准规范核对](条文补录1401.lean#L78) · [第 34 条 · 义务](行为规范001.lean#L89) · [第 35 条 · 两项禁止](条文补录601.lean#L92) · [第 36 条 · 规划方案核对](条文补录1401.lean#L91) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 38 条 · 阶段义务](条文补录501.lean#L41) · [第 39 条 · 禁止](行为规范001.lean#L93) · [第 40 条 · 义务](行为规范001.lean#L97) · [第 41 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 43 条 · 周期办理](条文补录1201.lean#L26) · [44](庆阳市燃气管理条例.lean#L53) · [第 45 条 · 并列三项任务](条文补录1101.lean#L39) · [第 46 条 · 义务](行为规范001.lean#L101) · [第 47 条 · 立即办理](条文补录1201.lean#L39) · [第 48 条 · 工作日数余量](条文补录001.lean#L334) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 50 条 · 罚款区间](条文补录001.lean#L349) · [第 51 条 · 罚款区间](条文补录001.lean#L363) · [第 52 条 · 罚款区间](条文补录001.lean#L376) · [53](庆阳市燃气管理条例.lean#L67) · [第 54 条 · 另有规定援引核对](条文补录8001.lean#L41) · [55](庆阳市燃气管理条例.lean#L83) · [第 56 条 · 何时开始施行](条文补录14201.lean#L42) |
| [庆阳市物业管理条例](原文/庆阳市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 清单职责适用](条文补录2001.lean#L13) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L108) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 10 条 · 阶段义务](条文补录501.lean#L54) · [第 11 条 · 公示公开要求](条文补录2401.lean#L37) · [第 12 条 · 择一事由的触发](条文补录12801.lean#L12) · [第 13 条 · 日数余量](条文补录001.lean#L391) · [第 14 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 15 条 · 日数余量](条文补录001.lean#L405) · [第 16 条 · 日数余量](条文补录001.lean#L420) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 18 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 19 条 · 数量下限](条文补录101.lean#L79) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [21](庆阳市物业管理条例.lean#L11) · [第 22 条 · 日数余量](条文补录001.lean#L442) · [第 23 条 · 期限余量](数值规则.lean#L52) · [第 24 条 · 分项义务](条文补录301.lean#L128) · [第 25 条 · 数量下限](条文补录101.lean#L94) · [第 26 条 · 列举情形之一](条文补录301.lean#L151) · [第 27 条 · 日数余量](条文补录001.lean#L465) · [第 28 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 30 条 · 日数余量](条文补录001.lean#L478) · [第 31 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 33 条 · 明确事项核对](条文补录3001.lean#L12) · [34](庆阳市物业管理条例.lean#L26) · [第 35 条 · 并列义务](条文补录401.lean#L145) · [第 36 条 · 阶段义务](条文补录501.lean#L67) · [第 37 条 · 条件义务](条文补录401.lean#L158) · [第 38 条 · 日数余量](条文补录001.lean#L493) · [第 39 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 40 条 · 义务](行为规范001.lean#L112) · [第 41 条 · 批准或同意等前提](条文补录501.lean#L80) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 43 条 · 义务](行为规范001.lean#L116) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 45 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 46 条 · 阶段义务](条文补录501.lean#L93) · [第 47 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 48 条 · 条件义务](条文补录401.lean#L171) · [第 49 条 · 条件义务](条文补录401.lean#L184) · [50](庆阳市物业管理条例.lean#L45) · [第 51 条 · 条件义务](条文补录401.lean#L197) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 53 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 54 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 55 条 · 制定编制主体](条文补录2201.lean#L25) · [第 56 条 · 主体许可行为](条文补录901.lean#L64) · [第 57 条 · 义务](行为规范001.lean#L120) · [第 58 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 59 条 · 制定编制主体](条文补录2201.lean#L38) · [第 60 条 · 并列行为核对](条文补录2301.lean#L82) · [第 61 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 62 条 · 义务与禁止](条文补录601.lean#L157) · [第 63 条 · 分项禁止](条文补录301.lean#L170) · [第 64 条 · 阶段义务](条文补录501.lean#L106) · [第 65 条 · 适用语境与禁止行为](条文补录14803.lean#L11) · [第 66 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 67 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 68 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 69 条 · 分句条件义务](条文补录601.lean#L170) · [第 70 条 · 并列行为核对](条文补录2301.lean#L96) · [第 71 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 72 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 73 条 · 阶段义务](条文补录501.lean#L119) · [第 74 条 · 条件许可行为](条文补录901.lean#L77) · [第 75 条 · 制定编制主体](条文补录2201.lean#L51) · [第 76 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 77 条 · 罚款区间](条文补录001.lean#L508) · [第 78 条 · 罚款区间](条文补录001.lean#L521) · [79](庆阳市物业管理条例.lean#L62) · [80](庆阳市物业管理条例.lean#L83) · [第 81 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 82 条 · 何时开始施行](条文补录14201.lean#L56) |
| [庆阳市禁牧条例](原文/庆阳市禁牧条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [3](庆阳市禁牧条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [5](庆阳市禁牧条例.lean#L25) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 直接负责事项](条文补录801.lean#L86) · [第 9 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 10 条 · 办理管理主体](条文补录2201.lean#L64) · [第 11 条 · 禁止行为](条文补录001.lean#L534) · [12](庆阳市禁牧条例.lean#L53) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 14 条 · 条件许可行为](条文补录901.lean#L90) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 16 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 17 条 · 何时开始施行](条文补录001.lean#L550) |
| [庆阳市董志塬保护条例](原文/庆阳市董志塬保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199288834553838) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L26) · [3](庆阳市董志塬保护条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L127) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L131) · [第 8 条 · 明确事项核对](条文补录3001.lean#L25) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 11 条 · 加强工作](条文补录1701.lean#L25) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 17 条 · 编制文件](条文补录1601.lean#L51) · [第 18 条 · 义务](行为规范001.lean#L135) · [第 19 条 · 条件义务](条文补录401.lean#L210) · [第 20 条 · 办理程度核对](条文补录2501.lean#L39) · [第 21 条 · 鼓励事项](条文补录1501.lean#L12) · [第 22 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 23 条 · 并列两项任务](条文补录1101.lean#L52) · [第 24 条 · 分句条件禁止](条文补录601.lean#L196) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 26 条 · 并列两项任务](条文补录1101.lean#L65) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 29 条 · 加强工作](条文补录1701.lean#L38) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 31 条 · 并列三项任务](条文补录1101.lean#L78) · [第 32 条 · 并列三项任务](条文补录1101.lean#L91) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 34 条 · 并列两项任务](条文补录1101.lean#L104) · [35](庆阳市董志塬保护条例.lean#L26) · [第 36 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 37 条 · 义务](行为规范001.lean#L139) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 39 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 40 条 · 责令停止事项核对](条文补录8901.lean#L26) · [第 41 条 · 罚款区间](条文补录001.lean#L563) · [第 42 条 · 罚款区间](条文补录001.lean#L576) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 44 条 · 法律法规转致](条文补录1001.lean#L65) · [第 45 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [46](施行日期.lean#L1) |
| [庆阳市烟花爆竹燃放管理条例](原文/庆阳市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35433017c16cf739031f4) | 待核 | [原文第 26 行](原文/庆阳市烟花爆竹燃放管理条例.md?plain=1#L26) · [节选 · 适用范围](条文节选.lean#L8) |
