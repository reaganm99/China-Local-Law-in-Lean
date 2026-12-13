# 中卫市地方性法规

[返回宁夏回族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 7 件**　共归档 7 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 275 / 275 个可计条号，其中 268 条涉及具体规则，另有 7 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [中卫市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06)

按索引 2026-08-06 公布版本，2026-08-06 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议后将法规草案及有关起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](中卫市人民代表大会及其常务委员会立法程序规定.lean#L13)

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

### [中卫市停车场管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617)

索引公布日 2024-12-03，施行日 2025-01-01。

> 第二条　本市行政区域内的城市规划区以及实行城市化管理区域内停车场的规划、建设、使用及其监督管理等，适用本条例。
> 公共交通、大型客货运输、危险化学品运输等车辆停车场的规划、建设、使用及监督管理，按照国家、自治区相关规定执行。

[第 2 条 · 一般适用范围 · 查看 Lean 形式化](中卫市停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般适用范围。本市城市规划区或城市化管理区域的一般停车场管理纳入本条例，另行执行相关规定的专项停车场除外。 -/
def generalParkingScope (inCity planningArea urbanManagement specialParking : Bool) : Bool :=
  inCity && (planningArea || urbanManagement) && !specialParking

theorem generalParkingScopeBoundary : generalParkingScope true false true false = true ∧ generalParkingScope true false true true = false := by decide

example : generalParkingScope true false true false = true := generalParkingScopeBoundary.1
example : generalParkingScope true false true true = false := generalParkingScopeBoundary.2
```

</details>

> 第十六条　居民住宅区、商业街区等停车供需矛盾突出区域的周边道路，具备节假日、夜间等时段停车条件的，公安交管部门可以设置限定时段道路内停车泊位，并在现场公示停放路段、停放时段等内容。

[第 16 条 · 限定时段道路泊位 · 查看 Lean 形式化](中卫市停车场管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限定时段道路泊位。周边道路同时符合供需矛盾突出和分时停车条件时，公安交管部门可设限定时段泊位并现场公示。 -/
def mayDesignateTimedParking (nearDemandConflict timeSlotSuitable : Bool) : Bool :=
  nearDemandConflict && timeSlotSuitable

theorem mayDesignateTimedParkingBoundary : mayDesignateTimedParking true true = true ∧ mayDesignateTimedParking false true = false := by decide

example : mayDesignateTimedParking true true = true := mayDesignateTimedParkingBoundary.1
example : mayDesignateTimedParking false true = false := mayDesignateTimedParkingBoundary.2
```

</details>

> 第十七条　居民住宅区门口、公共交通换乘站点、医院、学校、公共厕所以及其他临街公共服务单位等停车需求集中的地段，公安交管部门应当根据道路交通状况设置机动车临停快走泊位。
> 新建交通客运换乘场站、医院、学校及其他客流集中的公共场所，应当在项目用地内设置落客区，便于机动车临时停靠上下乘客。

[第 17 条 · 项目用地落客区 · 查看 Lean 形式化](中卫市停车场管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目用地落客区。新建且属于规定的客流集中公共场所时，应在项目用地内设落客区。 -/
def requiresOnsiteDropoff (newConstruction coveredPublicVenue : Bool) : Bool :=
  newConstruction && coveredPublicVenue

theorem requiresOnsiteDropoffBoundary : requiresOnsiteDropoff true true = true ∧ requiresOnsiteDropoff false true = false := by decide

example : requiresOnsiteDropoff true true = true := requiresOnsiteDropoffBoundary.1
example : requiresOnsiteDropoff false true = false := requiresOnsiteDropoffBoundary.2
```

</details>

> 第十八条　居民住宅区现有停车场不能满足业主停车需要的，经业主依法共同决定，可以在共有部分的场地、内部道路施划停车位，但不得影响消防安全、妨碍居民通行以及擅自占用绿化用地等。

[第 18 条 · 共有部分停车位 · 查看 Lean 形式化](中卫市停车场管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共有部分停车位。停车不足且业主依法共同决定，并满足消防、通行和绿地要求，方可在共有部分施划。 -/
def mayMarkCommonParking (insufficient lawfulJointDecision fireSafe passageClear noUnauthorizedGreenUse : Bool) : Bool :=
  insufficient && lawfulJointDecision && fireSafe && passageClear && noUnauthorizedGreenUse

theorem mayMarkCommonParkingBoundary : mayMarkCommonParking true true true true true = true ∧ mayMarkCommonParking true false true true true = false := by decide

example : mayMarkCommonParking true true true true true = true := mayMarkCommonParkingBoundary.1
example : mayMarkCommonParking true false true true true = false := mayMarkCommonParkingBoundary.2
```

</details>

> 第二十三条　市、县（区）人民政府住房和城乡建设部门应当会同城市管理、公安交管、交通运输等部门建设统一的智慧停车管理服务系统，推行智能化管理，收集、掌握机动车停车场信息，并向社会实时公布停车场分布位置、泊位数量、使用状况和收费标准等。
> 公共停车场、向社会提供停车服务的专用停车场的经营管理者将停车数据信息接入智慧停车管理服务系统。相关单位应当对收集到的信息依法保密。

[第 23 条 · 停车数据接入 · 查看 Lean 形式化](中卫市停车场管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车数据接入。公共停车场和向社会提供停车服务的专用停车场经营管理者应接入停车数据。 -/
def mustConnectParkingData (publicLot dedicatedLot servesPublic : Bool) : Bool :=
  publicLot || (dedicatedLot && servesPublic)

theorem mustConnectParkingDataBoundary : mustConnectParkingData false true true = true ∧ mustConnectParkingData false true false = false := by decide

example : mustConnectParkingData false true true = true := mustConnectParkingDataBoundary.1
example : mustConnectParkingData false true false = false := mustConnectParkingDataBoundary.2
```

</details>

> 第二十九条　居民住宅区建筑区划内，规划用于停放车辆的车位、车库应当首先满足业主的需要，尚未出售的优先出租给本居民住宅区的业主停放车辆。

[第 29 条 · 未售车位出租顺序 · 查看 Lean 形式化](中卫市停车场管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未售车位出租顺序。住宅建筑区划内规划停车的未售车位或车库，优先出租给本小区业主停车。 -/
def ownerRentalPriority (plannedResidentialParking unsold localOwnerParking : Bool) : Bool :=
  plannedResidentialParking && unsold && localOwnerParking

theorem ownerRentalPriorityBoundary : ownerRentalPriority true true true = true ∧ ownerRentalPriority true false true = false := by decide

example : ownerRentalPriority true true true = true := ownerRentalPriorityBoundary.1
example : ownerRentalPriority true false true = false := ownerRentalPriorityBoundary.2
```

</details>

> 第三十三条　禁止单位或者个人在免费公共停车场、道路内停车泊位长时间停放车辆，具体限定时段由市、县（区）人民政府根据城市管理实际情况设定并公示。
> 对超过规定时段占用免费公共停车场、道路内停车泊位的车辆，由城市管理部门联合公安交管部门依法处理。

[第 33 条 · 超时占用处理 · 查看 Lean 形式化](中卫市停车场管理条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超时占用处理。超过政府公示规定时段占用免费公共停车场或道路泊位，由城管联合公安交管依法处理。 -/
def jointParkingEnforcement (freePublicLot roadSpace : Bool) (parked allowed : Nat) : Bool :=
  (freePublicLot || roadSpace) && decide (allowed < parked)

theorem jointParkingEnforcementBoundary : jointParkingEnforcement false true 61 60 = true ∧ jointParkingEnforcement false true 60 60 = false := by decide

example : jointParkingEnforcement false true 61 60 = true := jointParkingEnforcementBoundary.1
example : jointParkingEnforcement false true 60 60 = false := jointParkingEnforcementBoundary.2
```

</details>

### [中卫市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07)

索引公布日 2022-11-09，施行日 2023-01-01。

> 第二条　在本市行政区域内的养犬、犬只经营及其相关管理活动，适用本条例。
> 军用、警用和其他特种犬只的管理不适用本条例。

[第 2 条 · 民用养犬活动范围 · 查看 Lean 形式化](中卫市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民用养犬活动范围。本市养犬、犬只经营和相关管理适用，军用、警用和其他特种犬管理排除。 -/
def dogOrdinanceScope (inCity coveredActivity specialDogManagement : Bool) : Bool :=
  inCity && coveredActivity && !specialDogManagement

theorem dogOrdinanceScopeBoundary : dogOrdinanceScope true true false = true ∧ dogOrdinanceScope true true true = false := by decide

example : dogOrdinanceScope true true false = true := dogOrdinanceScopeBoundary.1
example : dogOrdinanceScope true true true = false := dogOrdinanceScopeBoundary.2
```

</details>

> 第四条　市、县（区）人民政府应当建立养犬管理协调工作机制，管理经费列入本级财政预算。
> 市人民政府公安机关是养犬管理工作的行政主管部门，负责组织、指导、监督养犬管理工作，建立养犬信息管理系统。
> 县（区）人民政府公安机关负责养犬的登记、犬只电子标识植入，查处犬只伤人、违法养犬等行为。
> 综合执法部门负责犬类收容场所的建设、管理，对流浪犬的捕捉、收容、处置，查处影响市容环境卫生等行为。
> 农业农村部门负责犬只免疫、检疫和疫情监测处置及疫病防控知识的宣传教育，发放犬只免疫证，对犬只诊疗、规模养殖等活动实施监督管理，对犬只尸体进行无害化处理。
> 卫生健康部门负责狂犬病等人畜共患病预防，人患狂犬病等疫情的监测，狂犬病疫苗供应、接种和犬伤患者诊治的监督管理。
> 市场监管部门负责犬只经营活动的监督管理。
> 住房城乡建设、交通运输、旅游和文体广电、生态环境等部门按照各自职责做好犬只监督管理工作。

[第 4 条 · 政府统筹和财政保障 · 查看 Lean 形式化](中卫市养犬管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府统筹和财政保障。市、县区人民政府承担建立协调机制和将经费列入本级预算两项职责。 -/
def dogManagementCoordinationDutiesMet (mechanismEstablished budgetIncluded : Bool) : Bool :=
  mechanismEstablished && budgetIncluded

theorem dogManagementCoordinationDutiesMetBoundary : dogManagementCoordinationDutiesMet true true = true ∧ dogManagementCoordinationDutiesMet true false = false := by decide

example : dogManagementCoordinationDutiesMet true true = true := dogManagementCoordinationDutiesMetBoundary.1
example : dogManagementCoordinationDutiesMet true false = false := dogManagementCoordinationDutiesMetBoundary.2
```

</details>

> 第十条　犬只犬龄满三个月或者免疫间隔期限届满前，养犬人应当在农业农村部门依法许可设立的动物诊疗机构为犬只接种狂犬病疫苗，取得犬只免疫证。免疫证应当有犬只的照片、犬主姓名，并载明犬只品种、年龄、毛色特征和免疫情况等信息。
> 禁止转让、伪造、变造或者买卖犬只免疫证。

[第 10 条 · 免疫证照片姓名字段 · 查看 Lean 形式化](中卫市养犬管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免疫证照片姓名字段。免疫证应载有犬只照片和犬主姓名，单独检查这两项字段。 -/
def dogCertificateIdentityFields (dogPhoto ownerName : Bool) : Bool :=
  dogPhoto && ownerName

theorem dogCertificateIdentityFieldsBoundary : dogCertificateIdentityFields true true = true ∧ dogCertificateIdentityFields true false = false := by decide

example : dogCertificateIdentityFields true true = true := dogCertificateIdentityFieldsBoundary.1
example : dogCertificateIdentityFields true false = false := dogCertificateIdentityFieldsBoundary.2
```

</details>

> 第十七条　养犬人应当依法、文明养犬，遵守下列规定：
> （一）不得干扰他人正常生活，犬吠影响他人正常工作和休息的，应当采取有效措施予以制止；
> （二）按照规定为犬只接种预防狂犬病疫苗；
> （三）不得在住宅公共区间设置犬舍、搭晒犬具；
> （四）饲养烈性犬应当拴养、圈养，不在公共场所遛犬；
> （五）携犬出户时，使用1.5米范围以内的束犬链牵领，并为犬只佩戴嘴罩，主动避让他人；
> （六）不得携犬乘坐公共交通工具，携犬乘坐小型出租汽车时，应当征得驾驶员同意，并为犬只佩戴嘴罩，或者将犬只装入犬袋、犬笼，或者怀抱；
> （七）携犬出入楼道、乘坐电梯的，应当主动避让他人或者采取必要安全措施；
> （八）及时清除犬只粪便；
> （九）不得虐待、遗弃所养犬只；
> （十）犬只死亡，及时送至无害化处理场处理；
> （十一）法律、法规的其他有关规定。
> 盲人携带导盲犬或者残疾人携带助残犬，不适用前款第（六）项至第（八）项的规定。

[第 17 条 · 携犬乘坐小型出租车 · 查看 Lean 形式化](中卫市养犬管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携犬乘坐小型出租车。普通携犬人乘坐小型出租车时，须经司机同意并采取嘴罩、犬袋、犬笼或怀抱措施之一。 -/
def ordinaryDogTaxiRequirementsMet (driverAgrees muzzle bag cage held : Bool) : Bool :=
  driverAgrees && (muzzle || bag || cage || held)

theorem ordinaryDogTaxiRequirementsMetBoundary : ordinaryDogTaxiRequirementsMet true false false true false = true ∧ ordinaryDogTaxiRequirementsMet true false false false false = false := by decide

example : ordinaryDogTaxiRequirementsMet true false false true false = true := ordinaryDogTaxiRequirementsMetBoundary.1
example : ordinaryDogTaxiRequirementsMet true false false false false = false := ordinaryDogTaxiRequirementsMetBoundary.2
```

</details>

> 第十八条　禁止携带犬只进入机关、学校、医院、幼儿园、影剧院、博物馆、展览馆、图书馆、体育馆、公园、火车站、汽车站、机场以及商场、宾馆、餐饮等公共场所。盲人携带导盲犬或者残疾人携带助残犬除外。
> 前款以外其他场所的管理者可以决定其管理场所禁止携犬进入。禁止犬只进入的，应当设置明显的禁入标识。

[第 18 条 · 其他场所禁入标识 · 查看 Lean 形式化](中卫市养犬管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他场所禁入标识。其他场所管理者决定禁止犬只进入时，应设置明显禁入标识。 -/
def otherVenueDogSignMissing (managerProhibits obviousSign : Bool) : Bool :=
  managerProhibits && !obviousSign

theorem otherVenueDogSignMissingBoundary : otherVenueDogSignMissing true false = true ∧ otherVenueDogSignMissing true true = false := by decide

example : otherVenueDogSignMissing true false = true := otherVenueDogSignMissingBoundary.1
example : otherVenueDogSignMissing true true = false := otherVenueDogSignMissingBoundary.2
```

</details>

> 第二十六条　从事犬只养殖、销售、诊疗、美容等经营活动的，应当符合有关法律法规规定的动物防疫条件，依法取得经营许可，如实记录犬只的品种、数量和流向，采取措施防止犬只扰民，保护环境卫生，向公安、综合执法、农业农村等有关部门报备并接受监督检查。

[第 26 条 · 犬只经营行政报备 · 查看 Lean 形式化](中卫市养犬管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只经营行政报备。犬只经营者须向有关部门报备并接受监督检查。 -/
def dogBusinessReportingDutiesMet (reported acceptsInspection : Bool) : Bool :=
  reported && acceptsInspection

theorem dogBusinessReportingDutiesMetBoundary : dogBusinessReportingDutiesMet true true = true ∧ dogBusinessReportingDutiesMet true false = false := by decide

example : dogBusinessReportingDutiesMet true true = true := dogBusinessReportingDutiesMetBoundary.1
example : dogBusinessReportingDutiesMet true false = false := dogBusinessReportingDutiesMetBoundary.2
```

</details>

### [中卫市城乡居民饮用水安全保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7)

索引公布日 2024-09-29，施行日 2024-09-29。

> 第十七条　城乡饮用水工程竣工后，应当按照国家和自治区有关规定验收，供水工程未经验收或者验收不合格的，不得投入使用。

[第 17 条 · 供水工程投入使用前的验收条件 · 查看 Lean 形式化](中卫市城乡居民饮用水安全保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供水工程投入使用前的验收条件。验收状态分为未验收、验收不合格以及验收合格。前两类状态下禁止投入使用。 -/
inductive WaterSupplyAcceptance where
  | uninspected
  | rejected
  | accepted

def meetsWaterSupplyUseAcceptance : WaterSupplyAcceptance → Bool
  | .uninspected => false
  | .rejected => false
  | .accepted => true

theorem unacceptedProjectFailsUseCondition :
    meetsWaterSupplyUseAcceptance .uninspected = false ∧
    meetsWaterSupplyUseAcceptance .rejected = false := by
  exact ⟨rfl, rfl⟩

example : meetsWaterSupplyUseAcceptance .accepted = true := by decide
example : meetsWaterSupplyUseAcceptance .uninspected = false := by decide
example : meetsWaterSupplyUseAcceptance .rejected = false := by decide
```

</details>

### [中卫市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379)

索引公布日 2020-09-29，施行日 2020-11-01。

> 第四条　市、县（区）精神文明建设工作机构统筹和指导本行政区域内文明行为促进工作。

[第 4 条 · 文明行为促进职责 · 查看 Lean 形式化](中卫市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为促进职责。市、县区精神文明建设工作机构负责辖区内文明行为促进工作的统筹和指导。 -/
def civicWorkCoordinationDuty (designatedInstitution workInJurisdiction : Bool) : Bool :=
  designatedInstitution && workInJurisdiction

theorem civicWorkCoordinationDutyBoundary : civicWorkCoordinationDuty true true = true ∧ civicWorkCoordinationDuty true false = false := by decide

example : civicWorkCoordinationDuty true true = true := civicWorkCoordinationDutyBoundary.1
example : civicWorkCoordinationDuty true false = false := civicWorkCoordinationDutyBoundary.2
```

</details>

> 第十三条　在维护公共卫生方面，公民应当遵守以下行为规范：
> （一）在公共场所咳嗽、打喷嚏时遮掩口鼻；
> （二）在疫情防控期间，遵守公共防疫规范，支持和配合疫情防控工作；
> （三）出现流行性、传染性等疾病症状时，做好自我防护，主动就医，如实提供有关情况，配合检验和治疗；
> （四）聚餐时使用公筷公勺；
> （五）不随地吐痰、便溺，不乱扔果皮（壳）、纸屑、烟蒂、包装制品、一次性餐（饮）具等废弃物；
> （六）不在建筑物、构筑物的外墙、楼道、树木、电线杆等户外设施上随意涂写、刻画、张贴；
> （七）遵守公共场所管理秩序，不在禁止吸烟的场所吸烟；
> （八）遛犬牵引，及时清理犬只粪便，不携犬乘坐公共交通工具，不携犬进入市场、商场、饭店（馆）、医院、文化体育娱乐场所、展览馆、公园、公共绿地等公共场所（导盲犬除外）；
> （九）定点、分类投放垃圾；
> （十）文明如厕。

[第 13 条 · 垃圾投放规范 · 查看 Lean 形式化](中卫市文明行为促进条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 垃圾投放规范。公民投放垃圾应同时定点和分类。 -/
def sortedWasteDisposalCompliant (designatedPoint sorted : Bool) : Bool :=
  designatedPoint && sorted

theorem sortedWasteDisposalCompliantBoundary : sortedWasteDisposalCompliant true true = true ∧ sortedWasteDisposalCompliant true false = false := by decide

example : sortedWasteDisposalCompliant true true = true := sortedWasteDisposalCompliantBoundary.1
example : sortedWasteDisposalCompliant true false = false := sortedWasteDisposalCompliantBoundary.2
```

</details>

> 第十九条　在网络使用方面，公民应当遵守以下行为规范：
> （一）文明互动，理性表达;
> （二）不传播违反国家法律法规、危害国家安全、破坏国家统一、影响社会稳定、破坏民族团结和宗教和顺的有害信息；
> （三）不造谣、不信谣、不传谣；
> （四）不编发和传播虚假、淫秽、庸俗、封建迷信等不良信息;
> （五）尊重他人权利，不以发帖、跟帖、转发、评论等方式攻击、侮辱、诽谤他人；
> （六）不擅自泄露他人信息和隐私；
> （七）不拨打骚扰电话、发送骚扰信息；
> （八）不利用网络进行赌博、诈骗等违法活动。

[第 19 条 · 网络使用规范 · 查看 Lean 形式化](中卫市文明行为促进条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络使用规范。禁止擅自泄露他人信息和隐私，并禁止拨打骚扰电话、发送骚扰信息。 -/
def violatesSelectedOnlineNorms (unauthorizedDisclosure harassmentCall harassmentMessage : Bool) : Bool :=
  unauthorizedDisclosure || harassmentCall || harassmentMessage

theorem violatesSelectedOnlineNormsBoundary : violatesSelectedOnlineNorms false false true = true ∧ violatesSelectedOnlineNorms false false false = false := by decide

example : violatesSelectedOnlineNorms false false true = true := violatesSelectedOnlineNormsBoundary.1
example : violatesSelectedOnlineNorms false false false = false := violatesSelectedOnlineNormsBoundary.2
```

</details>

> 第二十一条　鼓励和倡导以下行为：
> 遵规守纪，诚信守约；
> （二）怜孤助弱，见义勇为，见难帮扶，助人为乐；
> （三）无偿献血，捐献造血干细胞、人体器官（组织）、遗体；
> （四）节约水、电、气等公共资源；
> （五）参与抢险救灾、应急救援、扶贫济困、社会公益等志愿活动；
> （六）参与读书、健身活动；
> （七）热爱劳动，爱岗敬业，尊重他人劳动以及劳动成果；
> （八）家庭和睦，尊老爱幼，孝亲敬长，不实施家庭暴力；
> （九）邻里友善，互帮互助；
> （十）厉行节约，珍惜粮食，节俭用餐，杜绝餐饮浪费；
> （十一）简办婚、丧事，不铺张浪费，不攀比彩礼、礼金，抵制高价彩礼；
> （十二）厚养薄葬，绿色丧葬、文明祭祀；
> （十三）予以鼓励和倡导的其他行为。

[第 21 条 · 公共资源节约倡导 · 查看 Lean 形式化](中卫市文明行为促进条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共资源节约倡导。节约水、电、气均属于条文明列的倡导事项。 -/
def listedResourceConservation (savesWater savesPower savesGas : Bool) : Bool :=
  savesWater || savesPower || savesGas

theorem listedResourceConservationBoundary : listedResourceConservation false true false = true ∧ listedResourceConservation false false false = false := by decide

example : listedResourceConservation false true false = true := listedResourceConservationBoundary.1
example : listedResourceConservation false false false = false := listedResourceConservationBoundary.2
```

</details>

> 第三十六条　公安机关、自然资源、市场监督主管部门应当依法查处非法捕杀野生动物行为，全面禁止非法野生动物交易，革除滥食野生动物陋习。

[第 36 条 · 野生动物行为查处 · 查看 Lean 形式化](中卫市文明行为促进条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 野生动物行为查处。公安机关、自然资源和市场监督主管部门依法查处非法捕杀野生动物行为。 -/
def illegalWildlifeTakingEnforcement (listedAuthority illegalTaking : Bool) : Bool :=
  listedAuthority && illegalTaking

theorem illegalWildlifeTakingEnforcementBoundary : illegalWildlifeTakingEnforcement true true = true ∧ illegalWildlifeTakingEnforcement true false = false := by decide

example : illegalWildlifeTakingEnforcement true true = true := illegalWildlifeTakingEnforcementBoundary.1
example : illegalWildlifeTakingEnforcement true false = false := illegalWildlifeTakingEnforcementBoundary.2
```

</details>

> 第三十七条　公安机关、网信部门应当加强网络安全保护和监督管理，维护网络安全，净化网络环境，促进公民文明上网。

[第 37 条 · 网络文明促进职责 · 查看 Lean 形式化](中卫市文明行为促进条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络文明促进职责。公安机关和网信部门承担促进公民文明上网的职责。 -/
def civilInternetPromotionDuty (publicSecurity cyberspaceDepartment : Bool) : Bool :=
  publicSecurity || cyberspaceDepartment

theorem civilInternetPromotionDutyBoundary : civilInternetPromotionDuty false true = true ∧ civilInternetPromotionDuty false false = false := by decide

example : civilInternetPromotionDuty false true = true := civilInternetPromotionDutyBoundary.1
example : civilInternetPromotionDuty false false = false := civilInternetPromotionDutyBoundary.2
```

</details>

> 第三十九条　违反本条例，有关法律、法规已有处罚规定的，从其规定。
> 本条例规定的行政处罚，由公安机关、交通运输管理、城市管理或者综合执法等部门根据职责依法实施，或者由人民政府确定的行政机关依法实施。法律、法规另有规定的除外。

[第 39 条 · 行政处罚依据顺序 · 查看 Lean 形式化](中卫市文明行为促进条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚依据顺序。其他法律法规已有处罚规定时从其规定。仅在无该情形且本条例规定处罚时进入本条例处罚分支。 -/
def usesLocalPenaltyRule (otherLawPenalty localPenalty : Bool) : Bool :=
  !otherLawPenalty && localPenalty

theorem usesLocalPenaltyRuleBoundary : usesLocalPenaltyRule false true = true ∧ usesLocalPenaltyRule true true = false := by decide

example : usesLocalPenaltyRule false true = true := usesLocalPenaltyRuleBoundary.1
example : usesLocalPenaltyRule true true = false := usesLocalPenaltyRuleBoundary.2
```

</details>

> 第四十三条　违反本条例第十七条第四项、第七项、第八项规定，以不当方式为电动车等电器设备充电，污损小区公物、公共设施，或者在楼道、小区公共区域堆放垃圾、存放杂物，占用绿地的，责令改正，拒不改正的，处五十元以上二百元以下罚款。\
> 违反本条例第十七条第九项规定，装修房屋、家庭聚会等产生噪声干扰他人正常生活的，给予警告，警告后不改正的，处二百元以上五百元以下罚款。\

[第 43 条 · 噪声罚款 · 查看 Lean 形式化](中卫市文明行为促进条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 噪声罚款。装修、聚会等噪声干扰他人正常生活，经警告仍不改正，罚款范围为二百元至五百元。 -/
def noiseFineAuthorized (disturbance warned uncorrected : Bool) (amount : Nat) : Bool :=
  disturbance && warned && uncorrected && decide (200 ≤ amount ∧ amount ≤ 500)

theorem noiseFineAuthorizedBoundary : noiseFineAuthorized true true true 200 = true ∧ noiseFineAuthorized true true true 199 = false := by decide

example : noiseFineAuthorized true true true 200 = true := noiseFineAuthorizedBoundary.1
example : noiseFineAuthorized true true true 199 = false := noiseFineAuthorizedBoundary.2
```

</details>

> 第四十五条　有下列情形之一，构成违反治安管理行为的，依法处理；构成犯罪的，依法追究刑事责任：
> （一）违反本条例规定，拒不配合行政执法工作或者拒不执行行政处罚决定；
> （二）威胁、侮辱、殴打行政执法人员或者劝阻人、投诉人、举报人。

[第 45 条 · 行政执法拒绝行为的治安处理 · 查看 Lean 形式化](中卫市文明行为促进条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政执法拒绝行为的治安处理。违反条例拒不配合执法或拒不执行行政处罚决定，且构成违反治安管理行为的，依法处理。 -/
def refusalPublicOrderDisposition (violatesOrdinance refusesCooperation refusesDecision publicOrderViolation : Bool) : Bool :=
  violatesOrdinance && (refusesCooperation || refusesDecision) && publicOrderViolation

theorem refusalPublicOrderDispositionBoundary : refusalPublicOrderDisposition true true false true = true ∧ refusalPublicOrderDisposition true true false false = false := by decide

example : refusalPublicOrderDisposition true true false true = true := refusalPublicOrderDispositionBoundary.1
example : refusalPublicOrderDisposition true true false false = false := refusalPublicOrderDispositionBoundary.2
```

</details>

### [中卫市清水河流域协同保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd)

索引公布日 2025-10-09，施行日 2025-11-01。

> 第七条　清水河流域保护坚持山水林田湖草沙一体化保护和修复，统筹上下游、干支流、左右岸生态保护，推进水土保持和污染防治综合治理，实施退耕还林（草）、水源涵养、林木抚育等生态治理措施，维护清水河流域生态功能稳定，改善生态环境质量。

[第 7 条 · 流域生态保护的空间统筹范围 · 查看 Lean 形式化](中卫市清水河流域协同保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流域生态保护的空间统筹范围。空间统筹覆盖上下游、干支流和左右岸三项。 -/
def coordinatesWatershedProtection
    (upperAndLowerReaches mainAndTributaryStreams bothBanks : Bool) : Bool :=
  upperAndLowerReaches && mainAndTributaryStreams && bothBanks

theorem coordinationRequiresBothBanks (reaches streams : Bool) :
    coordinatesWatershedProtection reaches streams false = false := by
  simp [coordinatesWatershedProtection]

example : coordinatesWatershedProtection true true true = true := by decide
example : coordinatesWatershedProtection true true false = false := by decide
```

</details>

> 第八条　清水河流域依法实行河长湖长制，各级河长、湖长分级分段组织领导本行政区域内河流、湖泊、水库的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复和执法监管等工作。

[第 8 条 · 河长、湖长组织领导工作的属地及分级分段要求 · 查看 Lean 形式化](中卫市清水河流域协同保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河长、湖长组织领导工作的属地及分级分段要求。以是否在本行政区域内、是否分级及是否分段为判断条件。 -/
def meetsRiverChiefAssignmentConditions
    (withinJurisdiction assignedByLevel assignedBySection : Bool) : Bool :=
  withinJurisdiction && assignedByLevel && assignedBySection

theorem riverChiefWorkRequiresLocalJurisdiction (byLevel bySection : Bool) :
    meetsRiverChiefAssignmentConditions false byLevel bySection = false := by
  simp [meetsRiverChiefAssignmentConditions]

example : meetsRiverChiefAssignmentConditions true true true = true := by decide
example : meetsRiverChiefAssignmentConditions false true true = false := by decide
```

</details>

> 第二十条　市、县（区）人民政府应当与吴忠市、固原市同级人民政府建立清水河流域水环境突发事件预警和协同处置机制，发生暴雨、洪水、严重或者持续干旱等自然灾害和水污染事件等突发情况时，应当协同采取应急预防和处置措施。

[第 20 条 · 清水河流域突发情况发生后的协同措施义务 · 查看 Lean 形式化](中卫市清水河流域协同保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 清水河流域突发情况发生后的协同措施义务。突发自然灾害、水污染事件或其他突发情况任一发生，即触发协同采取应急预防和处置措施的义务。 -/
def requiresJointEmergencyMeasures
    (naturalDisaster waterPollutionEvent otherEmergency : Bool) : Bool :=
  naturalDisaster || waterPollutionEvent || otherEmergency

theorem waterPollutionTriggersJointMeasures (disaster otherEmergency : Bool) :
    requiresJointEmergencyMeasures disaster true otherEmergency = true := by
  simp [requiresJointEmergencyMeasures]

example : requiresJointEmergencyMeasures false true false = true := by decide
example : requiresJointEmergencyMeasures false false false = false := by decide
```

</details>

> 第二十五条　本条例自2025年11月1日起施行。

[第 25 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251101 day

theorem boundary : ¬ started 20251031 ∧ started 20251101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [中卫市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa)

索引公布日 2023-12-05，施行日 2024-01-01。

> 第一条　为了加强湿地保护，维护湿地生态功能及生物多样性，促进湿地资源的可持续利用，推进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](中卫市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。湿地生态功能和生物多样性均属于保护目的。 -/
def wetlandConservationObjectives (ecologicalFunction biodiversity : Bool) : Bool :=
  ecologicalFunction && biodiversity

theorem wetlandConservationObjectivesBoundary : wetlandConservationObjectives true true = true ∧ wetlandConservationObjectives true false = false := by decide

example : wetlandConservationObjectives true true = true := wetlandConservationObjectivesBoundary.1
example : wetlandConservationObjectives true false = false := wetlandConservationObjectivesBoundary.2
```

</details>

> 第三条　本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。

[第 3 条 · 湿地定义 · 查看 Lean 形式化](中卫市湿地保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地定义。显著生态功能与常年或季节性积水均为要素，排除水田和养殖人工水域、滩涂。 -/
def isCoveredWetland (significantFunction perennial seasonal paddy artificialAquaculture : Bool) : Bool :=
  significantFunction && (perennial || seasonal) && !paddy && !artificialAquaculture

theorem isCoveredWetlandBoundary : isCoveredWetland true false true false false = true ∧ isCoveredWetland true false true true false = false := by decide

example : isCoveredWetland true false true false false = true := isCoveredWetlandBoundary.1
example : isCoveredWetland true false true true false = false := isCoveredWetlandBoundary.2
```

</details>

> 第二十九条　市、县（区）人民政府及其有关部门工作人员违反本条例规定，有下列行为的，按照国家和自治区有关规定，依法给予处分：
> （一）未编制、实施或者擅自变更湿地保护规划的；
> （二）违法批准占用湿地或者改变其用途的；
> （三）不予查处或者不依法查处破坏湿地违法行为的；
> （四）其他在湿地保护中滥用职权、玩忽职守、徇私舞弊的行为。

[第 29 条 · 工作人员处分 · 查看 Lean 形式化](中卫市湿地保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员处分。以市、县区政府及有关部门人员违法批准占用湿地或改变用途为处分情形。 -/
def improperWetlandApproval (coveredStaff unlawfulOccupationApproval unlawfulUseChangeApproval : Bool) : Bool :=
  coveredStaff && (unlawfulOccupationApproval || unlawfulUseChangeApproval)

theorem improperWetlandApprovalBoundary : improperWetlandApproval true false true = true ∧ improperWetlandApproval true false false = false := by decide

example : improperWetlandApproval true false true = true := improperWetlandApprovalBoundary.1
example : improperWetlandApproval true false false = false := improperWetlandApprovalBoundary.2
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [中卫市人民代表大会及其常务委员会立法程序规定](原文/中卫市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 6 条 · 主体许可行为](条文补录901.lean#L12) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 8 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L15) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 22 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 24 条 · 派员职责核对](条文补录2801.lean#L26) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 29 条 · 过半数](条文补录101.lean#L13) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 32 条 · 派员职责核对](条文补录2801.lean#L39) · [第 33 条 · 公示公开要求](条文补录2401.lean#L11) · [34](中卫市人民代表大会及其常务委员会立法程序规定.lean#L13) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 36 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 37 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 38 条 · 可选决策程序](条文补录3101.lean#L96) · [第 39 条 · 可选决策程序](条文补录3101.lean#L110) · [第 40 条 · 过半数](条文补录101.lean#L26) · [第 41 条 · 日数余量](条文补录001.lean#L14) · [第 42 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 43 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 45 条 · 日数余量](条文补录001.lean#L27) · [第 46 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 47 条 · 义务](行为规范001.lean#L16) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 49 条 · 日数余量](条文补录001.lean#L42) · [第 50 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 51 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 52 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 53 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 54 条 · 义务](行为规范001.lean#L20) · [第 55 条 · 及时办理](条文补录1201.lean#L13) · [第 56 条 · 何时开始施行](条文补录14201.lean#L14) |
| [中卫市停车场管理条例](原文/中卫市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194072813342617) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](中卫市停车场管理条例.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 规划方案核对](条文补录1401.lean#L13) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 11 条 · 依规办理核对](条文补录3801.lean#L12) · [第 12 条 · 规定要求核对](条文补录1401.lean#L26) · [第 13 条 · 阶段义务](条文补录501.lean#L15) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 义务](行为规范001.lean#L27) · [16](中卫市停车场管理条例.lean#L25) · [17](中卫市停车场管理条例.lean#L38) · [18](中卫市停车场管理条例.lean#L52) · [第 19 条 · 并列行为核对](条文补录2301.lean#L26) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 21 条 · 禁止行为](条文补录001.lean#L56) · [第 22 条 · 日数余量](条文补录001.lean#L73) · [23](中卫市停车场管理条例.lean#L65) · [第 24 条 · 可选行为记录](条文补录9901.lean#L12) · [第 25 条 · 分项义务](条文补录301.lean#L14) · [第 26 条 · 周期办理](条文补录1201.lean#L26) · [第 27 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 28 条 · 鼓励事项](条文补录1501.lean#L26) · [29](中卫市停车场管理条例.lean#L79) · [第 30 条 · 条件义务](条文补录401.lean#L41) · [第 31 条 · 分项义务](条文补录301.lean#L35) · [第 32 条 · 清单禁止适用](条文补录2001.lean#L13) · [33](中卫市停车场管理条例.lean#L92) · [第 34 条 · 加强工作](条文补录1701.lean#L25) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 37 条 · 罚款区间](数值规则.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L86) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 40 条 · 何时开始施行](条文补录001.lean#L99) |
| [中卫市养犬管理条例](原文/中卫市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a93479a93d07) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [2](中卫市养犬管理条例.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [4](中卫市养犬管理条例.lean#L25) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 8 条 · 主体许可行为](条文补录901.lean#L25) · [第 9 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [10](中卫市养犬管理条例.lean#L45) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 12 条 · 期限余量](数值规则.lean#L24) · [第 13 条 · 分项义务](条文补录301.lean#L57) · [第 14 条 · 义务](行为规范001.lean#L34) · [第 15 条 · 义务](行为规范001.lean#L38) · [第 16 条 · 日数余量](条文补录001.lean#L112) · [17](中卫市养犬管理条例.lean#L59) · [18](中卫市养犬管理条例.lean#L84) · [第 19 条 · 鼓励事项](条文补录1501.lean#L40) · [第 20 条 · 立即办理](条文补录1201.lean#L39) · [第 21 条 · 义务](行为规范001.lean#L42) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 23 条 · 条件许可行为](条文补录901.lean#L38) · [第 24 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 25 条 · 鼓励事项](条文补录1501.lean#L54) · [26](中卫市养犬管理条例.lean#L98) · [第 27 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 28 条 · 罚款区间](条文补录001.lean#L127) · [第 29 条 · 罚款区间](条文补录001.lean#L148) · [第 30 条 · 任一情形](条文补录001.lean#L161) · [第 31 条 · 罚款区间](条文补录001.lean#L180) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 33 条 · 法律法规转致](条文补录1001.lean#L39) · [第 34 条 · 何时开始施行](条文补录001.lean#L193) |
| [中卫市城乡居民饮用水安全保护条例](原文/中卫市城乡居民饮用水安全保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7) | 41 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L78) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 5 条 · 并列义务](条文补录401.lean#L54) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 并列义务](条文补录401.lean#L67) · [第 8 条 · 层级履行核对](条文补录4701.lean#L13) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 10 条 · 禁止行为](条文补录001.lean#L206) · [第 11 条 · 禁止行为](条文补录001.lean#L226) · [第 12 条 · 禁止行为](条文补录001.lean#L249) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 14 条 · 征求职责核对](条文补录2801.lean#L65) · [第 15 条 · 规划方案核对](条文补录1401.lean#L52) · [第 16 条 · 鼓励事项](条文补录1501.lean#L68) · [17](中卫市城乡居民饮用水安全保护条例.lean#L11) · [第 18 条 · 条件禁止](条文补录401.lean#L80) · [第 19 条 · 义务](行为规范001.lean#L49) · [第 20 条 · 义务](行为规范001.lean#L53) · [第 21 条 · 阶段义务](条文补录501.lean#L28) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 23 条 · 禁止](行为规范001.lean#L57) · [第 24 条 · 义务](行为规范001.lean#L61) · [第 25 条 · 标准规范核对](条文补录1401.lean#L65) · [第 26 条 · 加强工作](条文补录1701.lean#L38) · [第 27 条 · 条件许可行为](条文补录901.lean#L51) · [第 28 条 · 义务](行为规范001.lean#L65) · [第 29 条 · 清单义务适用](条文补录2001.lean#L27) · [第 30 条 · 条件义务](条文补录401.lean#L93) · [第 31 条 · 协助职责核对](条文补录2801.lean#L78) · [第 32 条 · 义务](行为规范001.lean#L69) · [第 33 条 · 提前量](条文补录101.lean#L39) · [第 34 条 · 义务](行为规范001.lean#L73) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 36 条 · 法律法规转致](条文补录1001.lean#L52) · [第 37 条 · 罚款区间](数值规则.lean#L38) · [第 38 条 · 罚款区间](条文补录001.lean#L267) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 40 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 41 条 · 何时开始施行](条文补录14201.lean#L31) |
| [中卫市文明行为促进条例](原文/中卫市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754074b9331379) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L94) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [4](中卫市文明行为促进条例.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L27) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 8 条 · 义务](行为规范001.lean#L80) · [第 9 条 · 义务](行为规范001.lean#L84) · [第 10 条 · 义务](行为规范001.lean#L88) · [第 11 条 · 义务](行为规范001.lean#L92) · [第 12 条 · 义务](行为规范001.lean#L96) · [13](中卫市文明行为促进条例.lean#L24) · [第 14 条 · 清单义务适用](条文补录2001.lean#L41) · [第 15 条 · 清单义务适用](条文补录2001.lean#L55) · [第 16 条 · 清单义务适用](条文补录2001.lean#L69) · [第 17 条 · 清单义务适用](条文补录2001.lean#L83) · [第 18 条 · 清单义务适用](条文补录2001.lean#L97) · [19](中卫市文明行为促进条例.lean#L47) · [第 20 条 · 清单义务适用](条文补录2001.lean#L111) · [21](中卫市文明行为促进条例.lean#L68) · [第 22 条 · 并列两项任务](条文补录1101.lean#L13) · [第 23 条 · 义务](行为规范001.lean#L100) · [第 24 条 · 义务](行为规范001.lean#L104) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 26 条 · 义务](行为规范001.lean#L108) · [第 27 条 · 并列三项任务](条文补录1101.lean#L26) · [第 28 条 · 并列四项任务](条文补录1101.lean#L39) · [第 29 条 · 义务](行为规范001.lean#L112) · [第 30 条 · 义务](行为规范001.lean#L116) · [第 31 条 · 义务](行为规范001.lean#L120) · [第 32 条 · 义务](行为规范001.lean#L124) · [第 33 条 · 义务](行为规范001.lean#L128) · [第 34 条 · 义务](行为规范001.lean#L132) · [第 35 条 · 义务](行为规范001.lean#L136) · [36](中卫市文明行为促进条例.lean#L94) · [37](中卫市文明行为促进条例.lean#L107) · [第 38 条 · 权利行使正反记录核对](条文补录9701.lean#L12) · [39](中卫市文明行为促进条例.lean#L120) · [第 40 条 · 罚款区间](条文补录001.lean#L280) · [第 41 条 · 罚款区间](条文补录001.lean#L295) · [第 42 条 · 罚款区间](数值规则.lean#L51) · [43](中卫市文明行为促进条例.lean#L134) · [第 44 条 · 条件许可行为](条文补录901.lean#L64) · [45](中卫市文明行为促进条例.lean#L148) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 47 条 · 何时开始施行](条文补录001.lean#L308) |
| [中卫市清水河流域协同保护条例](原文/中卫市清水河流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L111) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [7](中卫市清水河流域协同保护条例.lean#L11) · [8](中卫市清水河流域协同保护条例.lean#L27) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 10 条 · 分句条件义务](条文补录601.lean#L27) · [第 11 条 · 层级履行核对](条文补录4701.lean#L28) · [第 12 条 · 加强工作](条文补录1701.lean#L64) · [第 13 条 · 并列四项任务](条文补录1101.lean#L52) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 15 条 · 加强工作](条文补录1701.lean#L77) · [第 16 条 · 明示途径核对](条文补录2701.lean#L38) · [第 17 条 · 加强工作](条文补录1701.lean#L90) · [第 18 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 19 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [20](中卫市清水河流域协同保护条例.lean#L43) · [第 21 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 23 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 24 条 · 法律法规转致](条文补录1001.lean#L91) · [25](施行日期.lean#L1) |
| [中卫市湿地保护条例](原文/中卫市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa) | 32 | [1](中卫市湿地保护条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L128) · [3](中卫市湿地保护条例.lean#L24) · [第 4 条 · 并列原则核对](条文补录1401.lean#L91) · [第 5 条 · 并列义务](条文补录401.lean#L106) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 直接负责事项](条文补录801.lean#L56) · [第 8 条 · 并列两项任务](条文补录1101.lean#L65) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 10 条 · 层级履行核对](条文补录4701.lean#L43) · [第 11 条 · 会同办理](条文补录1201.lean#L65) · [第 12 条 · 普遍禁止](条文补录701.lean#L40) · [第 13 条 · 数量上限](条文补录101.lean#L51) · [第 14 条 · 明确事项核对](条文补录3001.lean#L25) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L41) · [第 16 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 18 条 · 加强工作](条文补录1701.lean#L103) · [第 19 条 · 条件义务](条文补录401.lean#L119) · [第 20 条 · 加强工作](条文补录1701.lean#L116) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 22 条 · 明示途径核对](条文补录2701.lean#L51) · [第 23 条 · 禁止行为](条文补录001.lean#L321) · [第 24 条 · 加强工作](条文补录1701.lean#L129) · [第 25 条 · 并列两项任务](条文补录1101.lean#L78) · [第 26 条 · 及时办理](条文补录1201.lean#L78) · [第 27 条 · 主体权利行使](条文补录901.lean#L77) · [第 28 条 · 并列两项任务](条文补录1101.lean#L91) · [29](中卫市湿地保护条例.lean#L37) · [第 30 条 · 罚款区间](数值规则.lean#L64) · [第 31 条 · 法律法规转致](条文补录1001.lean#L104) · [第 32 条 · 何时开始施行](条文补录001.lean#L341) |
