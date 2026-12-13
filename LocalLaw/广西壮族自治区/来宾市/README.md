# 来宾市地方性法规

[返回广西壮族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 10 件**　共归档 10 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 406 / 406 个可计条号，其中 396 条涉及具体规则，另有 10 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [来宾市停车场管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109)

索引公布日 2022-08-18，施行日 2022-10-01。

> 第十三条　下列建筑未按照配建标准建设停车场或者停车泊位不足的，应当在改建、扩建时补建，确因客观条件限制无法建设的除外：
> （一）火车站、公路客运站等交通枢纽；
> （二）体育（场）馆、影（剧）院、图书馆、医院、学校、会展场所、旅游景点、商务办公楼等公共场所；
> （三）商场、旅馆、餐饮、娱乐等经营性场所；
> （四）住宅建设项目；
> （五）对外承担行政事务的办公场所；
> （六）其他大（中）型建筑。
> 申请改变建筑物使用性质的，建筑物的停车场应当符合改变后建筑物的停车泊位配建指标，不符合的，不予批准。

[第 13 条 · 改建、扩建时补建停车场 · 查看 Lean 形式化](来宾市停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改建、扩建时补建停车场。所列建筑未按标准配建或车位不足，改建、扩建时应补建，但客观条件限制无法建设的除外。 -/
def parkingAdditionRequired (listedBuilding : Bool) (missingStandard : Bool) (spacesInsufficient : Bool) (alteration : Bool) (expansion : Bool) (objectivelyImpossible : Bool) : Bool :=
  listedBuilding && (missingStandard || spacesInsufficient) && (alteration || expansion) && !objectivelyImpossible

theorem parkingAdditionRequiredRule (l m s a e : Bool) : parkingAdditionRequired l m s a e true = false := by simp [parkingAdditionRequired]

example : parkingAdditionRequired true false true false true false = true := by decide
example : parkingAdditionRequired true false true false true true = false := by decide
```

</details>

> 第十五条　单位或者个人在不改变土地性质的情况下，可以利用待建土地、存量建设用地、边角空地等场所设置临时公共停车场。
> 利用政府储备土地、边角空地等地块建设临时公共停车场的，由城市管理主管部门按照管理权限牵头征求有关部门意见后报市或者城区人民政府决定。
> 设置临时停车场，不得占用消防通道及地下管线检查井等市政基础设施，不得妨碍消防设施和市政基础设施的正常使用。

[第 15 条 · 临时停车场选址约束 · 查看 Lean 形式化](来宾市停车场管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时停车场选址约束。利用所列土地设置临时停车场不得改变土地性质、占用受保护设施或妨碍设施正常使用。 -/
def temporaryParkingSiteCompliant (eligibleLand : Bool) (unchangedLandUse : Bool) (occupiesProtectedFacility : Bool) (impairsFacilityUse : Bool) : Bool :=
  eligibleLand && unchangedLandUse && !occupiesProtectedFacility && !impairsFacilityUse

theorem temporaryParkingSiteCompliantRule (e u o : Bool) : temporaryParkingSiteCompliant e u o true = false := by simp [temporaryParkingSiteCompliant]

example : temporaryParkingSiteCompliant true true false false = true := by decide
example : temporaryParkingSiteCompliant true true false true = false := by decide
```

</details>

> 第二十三条　公共停车场和经营性专用停车场经营管理者应当遵守下列规定：
> （一）在出入口显著位置设置公告牌，公告停车场名称、营业执照、收费依据和标准、车位数量和监督电话等信息；
> （二）实行政府定价、政府指导价管理的，经营管理者应当按照规定的收费标准收费，实行市场调节价管理的，经营管理者应当按照公布的收费标准收费，并按照规定开具税务部门统一监制的发票；
> （三）设置视频监控、出入口控制、车辆识别等安全技术防范系统，并保障其正常运行;
> （四）维护和管理停车场设施、设备，电子计时计费装置应当依法经检定合格，停车场设施、设备出现损坏的，应当及时修复，保持正常运行；
> （五）记录车辆出入信息，保持通道畅通，维护停放秩序，并按照规定妥善保管车辆出入、视频监控等记录；
> （六）制定经营服务、车辆停放、安全保卫、消防、防汛、安全技术防范等管理制度和突发事件应急预案；
> （七）在按照标准设置的车位数量范围内接受车辆停放，无正当理由不得拒绝提供车辆停放服务；
> （八）向停车信息管理系统实时上传停车泊位信息和收费标准等相关信息；
> （九）法律、法规的其他规定。

[第 23 条 · 公共停车场和经营性专用停车场的停车服务义务 · 查看 Lean 形式化](来宾市停车场管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共停车场和经营性专用停车场的停车服务义务。在按标准设置的车位数量范围内，无正当理由不得拒绝停放。 -/
def parkingRefusalProhibited (coveredOperator : Bool) (withinStandardCapacity : Bool) (refused : Bool) (validReason : Bool) : Bool :=
  coveredOperator && withinStandardCapacity && refused && !validReason

theorem parkingRefusalProhibitedRule (c w r : Bool) : parkingRefusalProhibited c w r true = false := by simp [parkingRefusalProhibited]

example : parkingRefusalProhibited true true true false = true := by decide
example : parkingRefusalProhibited true true true true = false := by decide
```

</details>

> 第二十六条　居住区业主大会或者业主委员会在管理规约中可以对车辆停放管理进行约定，明确车辆违规停放的处理等措施。住房和城乡建设主管部门、镇人民政府、街道办事处应当加强对管理规约编制的指导。
> 业主大会成立前，前期物业服务合同和临时管理规约应当明确约定车辆停放管理以及车辆违规停放处理措施等内容。
> 占用居住区内消防通道或者占用管理规约中明确禁止停放车辆的公共通道违规停放车辆的，业主委员会或者物业服务企业可以要求行为人排除妨碍、恢复原状，拒不履行的，应当向消防救援、公安机关交通管理等有关部门报告或者投诉。

[第 26 条 · 居住区违规停车的报告或投诉 · 查看 Lean 形式化](来宾市停车场管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居住区违规停车的报告或投诉。占用消防通道或管理规约明确禁停的公共通道时，业委会或物业企业可要求排除妨碍、恢复原状；拒不履行时应报告或投诉。 -/
def residentialParkingReportRequired (fireLane : Bool) (regulatedNoParkingPassage : Bool) (requestedCompliance : Bool) (refusedCompliance : Bool) : Bool :=
  (fireLane || regulatedNoParkingPassage) && requestedCompliance && refusedCompliance

theorem residentialParkingReportRequiredRule (f p r : Bool) : residentialParkingReportRequired f p r false = false := by simp [residentialParkingReportRequired]

example : residentialParkingReportRequired false true true true = true := by decide
example : residentialParkingReportRequired true false true false = false := by decide
```

</details>

> 第二十九条　市公安机关交通管理部门负责道路停车泊位的规划、设置和管理，以及除人行道非机动车外道路车辆停车秩序的管理工作。
> 城市管理主管部门负责人行道非机动车停车泊位的管理，以及人行道非机动车停车秩序管理工作。
> 其他单位和个人不得在道路设置道路停车泊位、停车指示标志以及引导他人占用道路非停车泊位区域进行停车。

[第 29 条 · 道路停车秩序管理机关分工 · 查看 Lean 形式化](来宾市停车场管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路停车秩序管理机关分工。城市管理主管部门负责人行道非机动车停车秩序，公安交管部门负责其余道路车辆停车秩序。 -/
def municipalSidewalkParkingOrder (onRoad : Bool) (sidewalk : Bool) (nonMotorVehicle : Bool) : Bool :=
  onRoad && sidewalk && nonMotorVehicle

theorem municipalSidewalkParkingOrderRule (r s : Bool) : municipalSidewalkParkingOrder r s false = false := by simp [municipalSidewalkParkingOrder]

example : municipalSidewalkParkingOrder true true true = true := by decide
example : municipalSidewalkParkingOrder true true false = false := by decide
```

</details>

> 第三十九条　违反本条例第二十一条第二款、第二十三条第八项、第三十五条第四项规定，经营管理者未向停车信息管理系统上传相关信息的，由公安机关交通管理部门责令限期改正；逾期不改正的，对经营者处二千元以上二万元以下罚款。
> 违反本条例第二十三条第三项规定，经营管理者未设置视频监控、出入口控制、车辆识别等安全技术防范系统或者系统不能正常运行的，由公安机关交通管理部门责令限期改正；逾期不改正的，对经营者处二千元以上二万元以下罚款。

[第 39 条 · 停车数据未上传的逾期罚款 · 查看 Lean 形式化](来宾市停车场管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车数据未上传的逾期罚款。对于本条第一款引用的上传义务，责令限期改正后逾期不改正的罚款为二千元以上二万元以下。 -/
def parkingUploadFineAuthorized (missedRequiredUpload : Bool) (orderedCorrection : Bool) (overdue : Bool) (amount : Nat) : Bool :=
  missedRequiredUpload && orderedCorrection && overdue && decide (2000 ≤ amount ∧ amount ≤ 20000)

theorem parkingUploadFineAuthorizedRule : parkingUploadFineAuthorized true true true 2000 = true ∧ parkingUploadFineAuthorized true true true 20000 = true := by decide

example : parkingUploadFineAuthorized true true true 20000 = true := by decide
example : parkingUploadFineAuthorized true true true 20001 = false := by decide
```

</details>

> 第四十一条　违反本条例第二十四条第一款第五项规定，非残疾人驾驶或者乘坐的车辆占用无障碍停车泊位的，由公安机关交通管理部门责令改正；驾驶人不在现场或者虽在现场但拒绝立即改正的，处一百五十元罚款。
> 违反本条例第二十四条第一款第六项、第七项规定，非新能源机动车或者新能源机动车非充电状态下占用新能源机动车充电车位的，由城市管理主管部门责令改正；拒不改正的，处一百五十元罚款。

[第 41 条 · 违规占用无障碍车位后的罚款 · 查看 Lean 形式化](来宾市停车场管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规占用无障碍车位后的罚款。无残疾人驾驶或乘坐的车辆占用无障碍泊位，驾驶人不在现场或在场而拒绝立即改正的，处一百五十元罚款。 -/
def accessibleParkingFineTriggered (disabledDriverOrPassenger : Bool) (tookAccessibleSpace : Bool) (driverPresent : Bool) (refusesImmediateCorrection : Bool) : Bool :=
  !disabledDriverOrPassenger && tookAccessibleSpace && (!driverPresent || refusesImmediateCorrection)

theorem accessibleParkingFineTriggeredRule (d o : Bool) : accessibleParkingFineTriggered d o true false = false := by simp [accessibleParkingFineTriggered]

example : accessibleParkingFineTriggered false true false false = true := by decide
example : accessibleParkingFineTriggered false true true false = false := by decide
```

</details>

> 第四十三条　违反本条例第三十六条第六项规定，除国家、自治区法定节假日实行免费停放外，机动车持续占用免费道路停车泊位时间超过四十八小时的，由公安机关交通管理部门责令改正，处一百五十元罚款。

[第 43 条 · 持续占用免费道路泊位 · 查看 Lean 形式化](来宾市停车场管理条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 持续占用免费道路泊位。除法定节假日实行免费停放的情形外，机动车持续占用免费道路泊位超过四十八小时，责令改正并罚款一百五十元。 -/
def extendedFreeParkingFineTriggered (motorVehicle : Bool) (freeRoadSpace : Bool) (holidayFreeParking : Bool) (hours : Nat) : Bool :=
  motorVehicle && freeRoadSpace && !holidayFreeParking && decide (48 < hours)

theorem extendedFreeParkingFineTriggeredRule : extendedFreeParkingFineTriggered true true false 48 = false := by decide

example : extendedFreeParkingFineTriggered true true false 49 = true := by decide
example : extendedFreeParkingFineTriggered true true true 49 = false := by decide
```

</details>

> 第四十四条　违反本条例第三十七条规定，在道路停车泊位内违法设置地桩、地锁、围栏、移动可拆卸停车设施等障碍物的，由公安交通管理部门或者城市管理主管部门按照各自权限责令限期改正，恢复原状，并处每车位每日二百元罚款；逾期不履行的，依法实施代履行。

[第 44 条 · 道路泊位障碍物罚款 · 查看 Lean 形式化](来宾市停车场管理条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路泊位障碍物罚款。违法设置障碍物的，按每车位每日二百元计罚。 -/
def parkingObstacleFine (spaces days : Nat) : Nat :=
  spaces * days * 200

theorem parkingObstacleFineAdditionalSpace (spaces : Nat) :
    parkingObstacleFine (spaces + 1) 1 = parkingObstacleFine spaces 1 + 200 := by
  simp [parkingObstacleFine, Nat.add_mul]

example : parkingObstacleFine 2 3 = 1200 := by decide
example : parkingObstacleFine 2 3 ≠ 1000 := by decide
```

</details>

### [来宾市公共消防设施管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55)

索引公布日 2026-06-09，施行日 2026-09-01。

> 第二条　本市行政区域内下列公共消防设施的规划、建设、维护、使用和监督管理适用本条例：
> （一）消防站、消防指挥中心、消防训练基地、灭火救援装备储备基地；
> （二）市政消火栓、消防水池、消防取水平台、消防供水管网等消防供水设施；
> （三）消防车通道；
> （四）消防通信指挥系统、火警信号传输线路、消防指挥调度通信线路等消防通信设施；
> （五）其他公共消防设施。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](来宾市公共消防设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。本市行政区域内公共消防设施相关管理活动适用条例。 -/
def facilityOrdinanceApplies (inCity : Bool) (publicFacility : Bool) (coveredActivity : Bool) : Bool :=
  inCity && publicFacility && coveredActivity

theorem facilityOrdinanceAppliesRule (f a : Bool) : facilityOrdinanceApplies false f a = false := rfl

example : facilityOrdinanceApplies true true true = true := by decide
example : facilityOrdinanceApplies false true true = false := by decide
```

</details>

> 第六条　任何单位和个人都有保护公共消防设施的义务。发现损坏、挪用、妨害使用或者擅自拆除、迁移、停用公共消防设施的行为，任何单位和个人有权予以制止、举报。
> 鼓励、支持社会力量参与公共消防设施宣传、建设、维护和监督等工作。

[第 6 条 · 发现违规后的举报资格 · 查看 Lean 形式化](来宾市公共消防设施管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现违规后的举报资格。单位和个人发现所列违规行为均有权举报。 -/
def mayReportFacilityViolation (damage : Bool) (diversion : Bool) (obstruction : Bool) (unauthorizedRemoval : Bool) (unauthorizedMove : Bool) (unauthorizedShutdown : Bool) : Bool :=
  damage || diversion || obstruction || unauthorizedRemoval || unauthorizedMove || unauthorizedShutdown

theorem mayReportFacilityViolationRule : mayReportFacilityViolation false false false false false true = true := rfl

example : mayReportFacilityViolation false false false false false true = true := by decide
example : mayReportFacilityViolation false false false false false false = false := by decide
```

</details>

> 第七条　市、县（市、区）人民政府按照规定将公共消防设施建设纳入本级国民经济和社会发展规划、国土空间规划以及城乡消防规划、基础设施规划等专项规划。
> 市、县（市、区）人民政府发展改革、住房和城乡建设、自然资源、交通运输、水利、农业农村等部门和通信管理主管部门在编制基础设施相关规划时，对涉及公共消防设施布局的内容应当征求消防救援机构的意见。
> 公共消防设施应当与城乡基础设施同步规划、同步设计、同步建设、同步投入使用。

[第 7 条 · 公共消防设施与城乡基础设施同步要求 · 查看 Lean 形式化](来宾市公共消防设施管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共消防设施与城乡基础设施同步要求。规划、设计、建设和投入使用均须同步。 -/
def synchronizedFacilityLifecycle (planning : Bool) (design : Bool) (construction : Bool) (commissioning : Bool) : Bool :=
  planning && design && construction && commissioning

theorem synchronizedFacilityLifecycleRule : synchronizedFacilityLifecycle true true true false = false := rfl

example : synchronizedFacilityLifecycle true true true true = true := by decide
example : synchronizedFacilityLifecycle true true true false = false := by decide
```

</details>

> 第九条　市、县（市、区）消防救援机构应当依据城乡消防规划有关公共消防设施建设的内容，以及辖区公共消防设施建设不足或者不适应实际需要的情况等，提出公共消防设施建设的计划，报请同级人民政府批准。
> 相关部门应当依据各自职责组织落实经批准的公共消防设施建设计划。

[第 9 条 · 经批准的建设计划落实 · 查看 Lean 形式化](来宾市公共消防设施管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准的建设计划落实。消防救援机构提出计划并报同级政府批准，相关部门按职责落实经批准计划。 -/
def mustImplementApprovedFacilityPlan (peerGovernmentApproved : Bool) (withinDepartmentDuties : Bool) : Bool :=
  peerGovernmentApproved && withinDepartmentDuties

theorem mustImplementApprovedFacilityPlanRule (d : Bool) : mustImplementApprovedFacilityPlan false d = false := rfl

example : mustImplementApprovedFacilityPlan true true = true := by decide
example : mustImplementApprovedFacilityPlan true false = false := by decide
```

</details>

> 第十六条　市、县（市）人民政府公安机关交通管理部门应当规范市政道路车辆停放，对道路交通范围内占用、堵塞、影响消防车通行的车辆依法处置，开展火灾扑救和应急救援现场及周边道路的交通管制、指挥、疏导工作，保障消防车通行。
> 市、县（市、区）人民政府城市管理主管部门应当对占用城市道路从事经营活动的行为严格管理，规范非机动车乱停乱放行为，疏通道路，保障消防车通行。
> 商业集中区、人流物流集中区的管理单位应当加强主要出入口管理，设置路障应为自动或者人工可移动路障，保障消防车通行。

[第 16 条 · 商业及人流物流集中区出入口管理 · 查看 Lean 形式化](来宾市公共消防设施管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商业及人流物流集中区出入口管理。集中区的管理单位设置路障时应采用自动或人工可移动路障。 -/
def concentratedAreaBarrierCompliant (installed : Bool) (automaticallyMovable : Bool) (manuallyMovable : Bool) : Bool :=
  !installed || automaticallyMovable || manuallyMovable

theorem concentratedAreaBarrierCompliantRule : concentratedAreaBarrierCompliant true false true = true := rfl

example : concentratedAreaBarrierCompliant true false true = true := by decide
example : concentratedAreaBarrierCompliant true false false = false := by decide
```

</details>

> 第二十条　市、县（市、区）人民政府住房和城乡建设、交通运输、城市管理、公安机关交通管理等部门应当将公路和城市道路等限高限宽设施的位置、权属信息与本级消防救援机构数据交换和共享，对违规设置的限高限宽设施依法处置。
> 县（市、区）人民政府交通运输主管部门或者乡镇人民政府应当将其批准的乡道、村道上的限高限宽设施信息通报当地消防救援机构。
> 公路和城乡道路限高限宽等设施的设置单位或者道路管理单位，应当制定并落实保障灾害发生后消防车能够顺畅通过的应急措施。

[第 20 条 · 乡道村道设施信息通报程序 · 查看 Lean 形式化](来宾市公共消防设施管理条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡道村道设施信息通报程序。县级交通运输主管部门或乡镇人民政府应将其批准的乡道、村道限高限宽设施信息通报当地消防救援机构。 -/
def localFacilityNoticeRequired (coveredApprovingAuthority : Bool) (approvedByAuthority : Bool) (onTownshipOrVillageRoad : Bool) (heightOrWidthFacility : Bool) : Bool :=
  coveredApprovingAuthority && approvedByAuthority && onTownshipOrVillageRoad && heightOrWidthFacility

theorem localFacilityNoticeRequiredRule (a r f : Bool) : localFacilityNoticeRequired a false r f = false := by simp [localFacilityNoticeRequired]

example : localFacilityNoticeRequired true true true true = true := by decide
example : localFacilityNoticeRequired true false true true = false := by decide
```

</details>

> 第二十二条　历史文化街区、名镇、名村核心保护范围内的公共消防设施，应当按照有关的消防技术标准和规范设置。确因保护需要，无法按照标准和规范设置的，由所在地市、县（市）消防救援机构会同同级住房和城乡建设主管部门制定相应的防火安全保障方案。

[第 22 条 · 核心保护范围的消防设施设置程序 · 查看 Lean 形式化](来宾市公共消防设施管理条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护范围的消防设施设置程序。核心保护范围内确因保护需要无法按标准设置时，由消防救援机构会同同级住建主管部门制定保障方案。 -/
def jointAlternativePlanRequired (coreProtection : Bool) (conservationNecessity : Bool) (cannotMeetStandards : Bool) : Bool :=
  coreProtection && conservationNecessity && cannotMeetStandards

theorem jointAlternativePlanRequiredRule (c n : Bool) : jointAlternativePlanRequired c n false = false := by cases c <;> cases n <;> rfl

example : jointAlternativePlanRequired true true true = true := by decide
example : jointAlternativePlanRequired true true false = false := by decide
```

</details>

> 第二十六条　国家综合性消防救援队、专职消防队应当熟悉责任区内的消防水源、消防通信、消防车通道等公共消防设施的基本情况，提高消防演练的针对性和灭火救援实战能力。有关部门和单位应当配合国家综合性消防救援队、专职消防队开展工作。

[第 26 条 · 消防队所需的单位配合 · 查看 Lean 形式化](来宾市公共消防设施管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防队所需的单位配合。有关部门和单位应当配合国家综合性消防救援队、专职消防队开展本条规定工作。 -/
def facilityWorkCooperationRequired (relevantOrganization : Bool) (coveredWork : Bool) (nationalTeam : Bool) (fullTimeTeam : Bool) : Bool :=
  relevantOrganization && coveredWork && (nationalTeam || fullTimeTeam)

theorem facilityWorkCooperationRequiredRule : facilityWorkCooperationRequired true true true false = true ∧ facilityWorkCooperationRequired true true false true = true := by decide

example : facilityWorkCooperationRequired true true false true = true := by decide
example : facilityWorkCooperationRequired true false true false = false := by decide
```

</details>

> 第二十七条　鼓励将物联网、云计算、大数据以及人工智能等现代信息技术运用于公共消防设施的建设和管理，将“智慧消防”融入“智慧城市”建设，提升火灾预防、火灾扑救和应急救援数字化管理水平。

[第 27 条 · 现代信息技术的鼓励应用环节 · 查看 Lean 形式化](来宾市公共消防设施管理条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现代信息技术的鼓励应用环节。鼓励将现代信息技术应用于公共消防设施建设与管理，两个环节均在鼓励范围内。 -/
def encouragedFacilityTechnologyUse (modernIT : Bool) (publicFacility : Bool) (construction : Bool) (management : Bool) : Bool :=
  modernIT && publicFacility && (construction || management)

theorem encouragedFacilityTechnologyUseRule : encouragedFacilityTechnologyUse true true false true = true := rfl

example : encouragedFacilityTechnologyUse true true false true = true := by decide
example : encouragedFacilityTechnologyUse true false true true = false := by decide
```

</details>

> 第三十条　本条例自2026年9月1日起施行。

[第 30 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [来宾市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b)

索引公布日 2024-04-15，施行日 2024-06-01。

> 第三条　本条例下列用语的含义：
> （一）农贸市场，是指依法设立，有市场名称、固定场所和配套设施，有经营者进场经营，由农贸市场开办者从事经营服务管理，以集中公开进行农产品、农副产品现货交易为主的场所，在农贸市场外利用铺面或者占用道路等公共区域形成的除外。
> （二）农贸市场开办者，是指投资开办农贸市场或者从事市场经营服务管理的法人、非法人组织和自然人。
> （三）场内经营者，是指在农贸市场内从事商品经营活动的自然人、法人和非法人组织。

[第 3 条 · 农贸市场的构成及除外情形 · 查看 Lean 形式化](来宾市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场的构成及除外情形。场所须依法设立，有市场名称、固定场所和配套设施，有经营者进场且由开办者提供经营服务管理，以集中公开进行列明现货交易为主；市场外利用铺面或占用公共区域形成的除外。 -/
def isAgriculturalMarket (establishedLawfully : Bool) (named : Bool) (fixedVenue : Bool) (equipped : Bool) (vendors : Bool) (operatorManagement : Bool) (primaryPublicSpotTrade : Bool) (excludedFormation : Bool) : Bool :=
  establishedLawfully && named && fixedVenue && equipped && vendors && operatorManagement && primaryPublicSpotTrade && !excludedFormation

theorem isAgriculturalMarketRule (l n v e s m p : Bool) : isAgriculturalMarket l n v e s m p true = false := by simp [isAgriculturalMarket]

example : isAgriculturalMarket true true true true true true true false = true := by decide
example : isAgriculturalMarket true true true true true true true true = false := by decide
```

</details>

> 第五条　市、县（市、区）人民政府商务主管部门是农贸市场的行业主管部门，负责农贸市场管理的综合协调工作，组织编制农贸市场专项规划，制定实施农贸市场建设规范，指导督促农贸市场建设和升级改造等。
> 市、县（市、区）人民政府市场监督管理部门负责农贸市场开办者和场内经营者的登记注册，受理消费投诉和举报，监督管理市场内食品安全、经营秩序、环境卫生等工作。
> 市、县（市、区）人民政府农业农村主管部门负责农贸市场动物防疫条件的监督检查，指导农贸市场重大动物疫病防控工作。
> 市、县（市、区）人民政府卫生健康主管部门负责农贸市场病媒生物预防控制、公共卫生事件处置和爱国卫生等的监督指导工作。
> 市、县（市、区）人民政府城市管理主管部门负责农贸市场周边环境卫生的日常监督管理和市容环境整治工作。
> 市、县（市、区）人民政府公安、自然资源、生态环境、住房和城乡建设、应急管理、林业等部门和消防救援机构，按照各自职责做好农贸市场监督管理工作。

[第 5 条 · 市场开办者及场内经营者的登记职责 · 查看 Lean 形式化](来宾市农贸市场管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场开办者及场内经营者的登记职责。市、县（市、区）人民政府市场监督管理部门负责市场开办者和场内经营者的登记注册。 -/
def marketRegulatorRegisters (isMarketOpener : Bool) (isInMarketVendor : Bool) : Bool :=
  isMarketOpener || isInMarketVendor

theorem marketRegulatorRegistersRule : marketRegulatorRegisters true false = true ∧ marketRegulatorRegisters false true = true := by decide

example : marketRegulatorRegisters false true = true := by decide
example : marketRegulatorRegisters false false = false := by decide
```

</details>

> 第七条　场内经营者是贯彻执行农贸市场管理制度的直接责任主体，应当按照法律、法规规定履行食品安全、环境卫生、防疫管理、公共安全、诚信经营等商品经营活动的义务。

[第 7 条 · 场内商品经营的一般管理义务 · 查看 Lean 形式化](来宾市农贸市场管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场内商品经营的一般管理义务。场内经营者依法履行环境卫生和诚信经营义务；这里仅核对这两项。 -/
def marketVendorGeneralDutyCompliance (environmentalHygiene : Bool) (honestTrade : Bool) : Bool :=
  environmentalHygiene && honestTrade

theorem marketVendorGeneralDutyComplianceRule (h : Bool) : marketVendorGeneralDutyCompliance h false = false := by simp [marketVendorGeneralDutyCompliance]

example : marketVendorGeneralDutyCompliance true true = true := by decide
example : marketVendorGeneralDutyCompliance true false = false := by decide
```

</details>

> 第十八条　农贸市场开办者应当履行下列经营管理义务：
> （一）建立健全农贸市场经营服务、食品安全、环境卫生、防疫管理、公共安全、诚信经营、投诉处理等制度，接受有关部门的指导和监督；
> （二）在显著位置设置公示栏，公布开办者基本信息、服务项目、收费标准、管理制度、投诉举报电话等信息；
> （三）规范设置商品分类经营区域和市场摊位，实行生熟分开、干湿分离；
> （四）查验并留存场内经营者的证照信息，督促其亮证亮照经营；
> （五）督促场内经营者使用合格计量器具，设置符合要求的复检计量器具供消费者免费使用；
> （六）做好农贸市场基础设施的维护维修，保持基础设施完好，符合市场建设规范；
> （七）规范农贸市场管理范围内车辆停放秩序，对违反规定停放车辆的行为予以劝阻、制止；
> （八）发现制售假冒伪劣商品等违法行为，应当及时制止并向有关部门报告；
> （九）与场内经营者签订书面合同，对经营内容、食品安全、公共卫生、公共安全、场内秩序等经营管理事项作出约定，并明确双方权利义务；
> （十）法律、法规规定的其他义务。

[第 18 条 · 农贸市场公示栏管理义务 · 查看 Lean 形式化](来宾市农贸市场管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场公示栏管理义务。开办者应在显著位置设置公示栏，公布基本信息、服务项目、收费标准、管理制度及投诉举报电话。 -/
def marketNoticeCompliant (prominent : Bool) (openerDetails : Bool) (services : Bool) (charges : Bool) (rules : Bool) (complaintsPhone : Bool) : Bool :=
  prominent && openerDetails && services && charges && rules && complaintsPhone

theorem marketNoticeCompliantRule (p i s c r : Bool) : marketNoticeCompliant p i s c r false = false := by simp [marketNoticeCompliant]

example : marketNoticeCompliant true true true true true true = true := by decide
example : marketNoticeCompliant true true true true true false = false := by decide
```

</details>

> 第十九条　农贸市场开办者应当履行下列食品安全管理义务：
> （一）与场内经营者签订食用农产品质量安全协议，查验食用农产品产地证明、购货凭证或者合格证明文件等；对无法提供相关文件的食用农产品，须经抽样检验或者快速检测合格后方可入场销售，但是农民个人销售自产的少量食用农产品除外；
> （二）建立场内经营者档案，如实记录其名称或者姓名、统一社会信用代码或者身份证号码、住所、食用农产品主要品种、进货渠道、产地、联系方式等，信息保存期限不得少于其停止销售后六个月；
> （三）配备检验设备和检验人员，或者委托具有相关资质的食品检验机构，开展食用农产品抽样检验或者快速检测；
> （四）配备专（兼）职食品安全管理人员、专业技术人员，明确场内经营者的食品安全管理责任，开展食品安全检查和组织食品安全知识培训；
> （五）法律、法规规定的其他义务。

[第 19 条 · 场内经营者档案保存期限 · 查看 Lean 形式化](来宾市农贸市场管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场内经营者档案保存期限。经营者停止销售后，开办者保存经营者档案信息至少六个月。 -/
def marketVendorRetentionCompliant (monthsAfterLastSale : Nat) : Bool :=
  decide (6 ≤ monthsAfterLastSale)

theorem marketVendorRetentionCompliantRule : marketVendorRetentionCompliant 6 = true := by decide

example : marketVendorRetentionCompliant 7 = true := by decide
example : marketVendorRetentionCompliant 5 = false := by decide
```

</details>

> 第二十一条　农贸市场开办者应当履行下列防疫管理义务：
> （一）落实传染病疫情、重大动物疫病防控管理工作；
> （二）做好防疫消毒和病媒生物防控工作，指定人员负责病媒生物预防控制工作，完善和落实防范、消除病媒生物的制度和措施；
> （三）发生重大新发突发传染病、动植物疫情时，应当依照有关法律、法规规定以及应急预案采取控制措施，并配合有关部门开展流行病学调查、环境卫生消杀等工作；
> （四）法律、法规规定的其他义务。

[第 21 条 · 第（二）项人员指定与第（三）项调查配合 · 查看 Lean 形式化](来宾市农贸市场管理条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（二）项人员指定与第（三）项调查配合。农贸市场开办者应指定人员负责病媒生物预防控制工作；发生所列疫情时，应配合有关部门开展流行病学调查 -/
def responsibleStaffAssigned (marketOperator assignedStaff : Bool) : Bool :=
  marketOperator && assignedStaff

theorem responsibleStaffAssigned_iff (marketOperator assignedStaff : Bool) :
    responsibleStaffAssigned marketOperator assignedStaff = true ↔
      marketOperator = true ∧ assignedStaff = true := by
  simp [responsibleStaffAssigned]

def outbreakInvestigationCooperationRequired
    (marketOperator majorEmergingSuddenInfectiousDisease animalOutbreak plantOutbreak : Bool) : Bool :=
  marketOperator && (majorEmergingSuddenInfectiousDisease || animalOutbreak || plantOutbreak)

theorem outbreakInvestigationCooperationRequired_iff (a b c d : Bool) :
    outbreakInvestigationCooperationRequired a b c d = true ↔
      a = true ∧ (b = true ∨ c = true ∨ d = true) := by
  simp [outbreakInvestigationCooperationRequired, Bool.or_eq_true, or_assoc]

example : responsibleStaffAssigned true true = true := by decide
example : responsibleStaffAssigned true false = false := by decide
example : outbreakInvestigationCooperationRequired true false false true = true := by decide
example : outbreakInvestigationCooperationRequired true false false false = false := by decide
example : outbreakInvestigationCooperationRequired false true false false = false := by decide
```

</details>

> 第二十二条　农贸市场开办者应当履行下列公共安全管理义务：
> （一）按照标准配置完好有效的消防设施、器材，设置消防安全标志，确定消防安全管理人员，组织实施消防安全管理工作；
> （二）制定安全生产和消防安全预案，定期组织消防检查、安全培训和应急演练；
> （三）定期开展安全事故隐患排查治理，及时发现并消除事故隐患；
> （四）按照规定安装符合技术标准的视频安防监控设施，并确保正常运行；
> （五）法律、法规规定的其他义务。

[第 22 条 · 市场开办者的隐患排查治理义务 · 查看 Lean 形式化](来宾市农贸市场管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场开办者的隐患排查治理义务。开办者应定期开展安全事故隐患排查治理，及时发现并消除事故隐患，仅核对第三项。 -/
def marketInspectionCompliant (regularInspection : Bool) (promptDiscovery : Bool) (promptElimination : Bool) : Bool :=
  regularInspection && promptDiscovery && promptElimination

theorem marketInspectionCompliantRule (r d : Bool) : marketInspectionCompliant r d false = false := by simp [marketInspectionCompliant]

example : marketInspectionCompliant true true true = true := by decide
example : marketInspectionCompliant true true false = false := by decide
```

</details>

### [来宾市北之江流域水资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef)

索引公布日 2025-09-30，施行日 2025-09-30。

> 第八条　市、北之江流域县（区）、乡（镇）实行河长制，分级分段组织领导本行政区域内北之江流域水资源保护工作，健全工作机制，确立目标管理，强化考核问责。
> 北之江流域村民委员会、居民委员会协助做好本区域内河流的管护、巡查等相关工作，及时上报发现的违法活动。

[第 8 条 · 基层委员会上报义务 · 查看 Lean 形式化](来宾市北之江流域水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层委员会上报义务。流域内村民委员会和居民委员会应及时上报发现的违法活动 -/
inductive RiverCommittee where
  | village | residents | other
def mustPromptlyReportRiverViolation (committee : RiverCommittee) (inBasin violationDiscovered : Bool) : Bool :=
  match committee with
  | .village | .residents => inBasin && violationDiscovered
  | .other => false
theorem residentCommitteeMustReportDiscoveredViolation :
    mustPromptlyReportRiverViolation .residents true true = true := by decide
example : mustPromptlyReportRiverViolation .village true true = true := by decide
example : mustPromptlyReportRiverViolation .village true false = false := by decide
```

</details>

> 第三十二条　市、北之江流域县（区）人民政府渔业行政主管部门应当依照北之江流域水资源保护规划、北之江水功能区划等有关要求，科学指导北之江流域的水产养殖，积极推广洁水养殖技术，推行生态养殖模式。
> 在北之江流域内从事水产养殖生产的单位或者个人应当合理投饵、施肥、使用药物，防止造成水污染和生态破坏。禁止在北之江流域的河流、湖泊、水库等自然水体中进行造成水域环境污染的投饲养殖或者其他可能造成水体严重污染的水产养殖。

[第 32 条 · 水产养殖指导职责 · 查看 Lean 形式化](来宾市北之江流域水资源保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水产养殖指导职责。市与流域县区人民政府渔业行政主管部门应依据保护规划、水功能区划等要求指导水产养殖 -/
def meetsAquacultureGuidanceRequirements (fisheriesAuthority protectionPlan waterFunctionZoning otherApplicableRequirements : Bool) : Bool :=
  fisheriesAuthority && protectionPlan && waterFunctionZoning && otherApplicableRequirements
theorem guidanceMustRespectWaterFunctionZoning :
    meetsAquacultureGuidanceRequirements true true false true = false := by decide
example : meetsAquacultureGuidanceRequirements true true true true = true := by decide
example : meetsAquacultureGuidanceRequirements true false true true = false := by decide
```

</details>

> 第四十四条　违反本条例第二十二条第二款规定侵占林地、擅自改变林地用途或者毁林开垦的，进行非更新性、非抚育性砍伐和其他破坏水源涵养林、护岸林以及其他植被行为的，由县级以上人民政府林业主管部门依照有关法律、法规处罚。

[第 44 条 · 林业主管部门依有关法律法规处罚的权限 · 查看 Lean 形式化](来宾市北之江流域水资源保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林业主管部门依有关法律法规处罚的权限。对符合所列林地或植被违法情形的行为，由县级以上林业主管部门依有关法律法规处罚 -/
def hasForestrySanctionAuthority (forestryDepartment countyOrAbove coveredViolation applicableLegalBasis : Bool) : Bool :=
  forestryDepartment && countyOrAbove && coveredViolation && applicableLegalBasis
theorem forestrySanctionRequiresCountyLevelOrAbove :
    hasForestrySanctionAuthority true false true true = false := by decide
example : hasForestrySanctionAuthority true true true true = true := by decide
example : hasForestrySanctionAuthority true true false true = false := by decide
```

</details>

### [来宾市城市二次供水管理条例（试行）](https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3)

索引公布日 2023-04-12，施行日 2023-06-01。

> 第三条　本条例所称城市二次供水，是指当城市居民生活用水对水压、水量的要求超过城市公共供水管网能力时，将城市公共供水经储存、加压后再供给用户的供水方式。
> 城市二次供水设施，是指为二次供水设置的水泵房、水箱（水池）、水泵机组、阀门、电控装置、消毒设备、压力水容器、供水管道、自动控制与监视系统等相关设备，包括建筑区划红线至二次供水设备的引入管道和用户终端计量装置（城市公共供水接入点除外）。

[第 3 条 · 二次供水方式定义 · 查看 Lean 形式化](来宾市城市二次供水管理条例（试行）.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二次供水方式定义。当地居民生活用水的水压或水量需求超出公共供水管网能力时，公共供水经储存及加压后供用户使用 -/
def secondarySupply (pressureDemandExceeds volumeDemandExceeds publicWater stored pressurized supplied : Bool) : Bool :=
  (pressureDemandExceeds || volumeDemandExceeds) && publicWater && stored && pressurized && supplied
theorem storageWithoutPressurizationInsufficient :
    secondarySupply true true true true false true = false := by decide
example : secondarySupply true false true true true true = true := by decide
example : secondarySupply false false true true true true = false := by decide
```

</details>

> 第十四条　城市二次供水设施不得与消防、非生活用水等设施混用，水泵房应当独立设置，配套设置防入侵的技防、物防安全防范系统，实行封闭管理。

[第 14 条 · 设施分设要求 · 查看 Lean 形式化](来宾市城市二次供水管理条例（试行）.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施分设要求。二次供水设施不得与消防或非生活用水设施混用，水泵房须独立设置 -/
def meetsSeparationRequirement (sharedWithFireFacilities sharedWithNonDomesticWater independentPumpRoom : Bool) : Bool :=
  !sharedWithFireFacilities && !sharedWithNonDomesticWater && independentPumpRoom
theorem independentPumpRoomDoesNotCureSharing :
    meetsSeparationRequirement true false true = false := by decide
example : meetsSeparationRequirement false false true = true := by decide
example : meetsSeparationRequirement false false false = false := by decide
```

</details>

### [来宾市忻城土司文化遗产保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433)

索引公布日 2017-12-01，施行日 2018-01-01。

> 第三条　本条例所称忻城土司文化遗产，包括忻城土司文物和忻城土司非物质文化遗产。
> 忻城土司文物是指现今遗存的，体现忻城土司制度实施时期政治、经济、军事、文化、生产**、**生活等活动，具有历史、艺术、科学价值的文物。
> 忻城土司非物质文化遗产是指历史上形成的，与忻城土司文化相关联的非物质文化遗产。

[第 3 条 · 土司非物质文化遗产认定 · 查看 Lean 形式化](来宾市忻城土司文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土司非物质文化遗产认定。非物质文化遗产须历史上形成并与忻城土司文化关联。 -/
def isXinchengTusiIntangibleHeritage (intangible : Bool) (historicallyFormed : Bool) (relatedToTusiCulture : Bool) : Bool :=
  intangible && historicallyFormed && relatedToTusiCulture

theorem isXinchengTusiIntangibleHeritageRule (i h : Bool) : isXinchengTusiIntangibleHeritage i h false = false := by simp [isXinchengTusiIntangibleHeritage]

example : isXinchengTusiIntangibleHeritage true true true = true := by decide
example : isXinchengTusiIntangibleHeritage true true false = false := by decide
```

</details>

> 第五条　市人民政府加强对忻城土司文化遗产保护工作的领导，市人民政府文化（文物）行政部门加强对忻城土司文化遗产保护工作的指导和监督，其他有关部门按照各自职责共同做好忻城土司文化遗产保护的有关工作。

[第 5 条 · 文物主管部门工作职责 · 查看 Lean 形式化](来宾市忻城土司文化遗产保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文物主管部门工作职责。市政府文化（文物）行政部门承担遗产保护指导和监督。 -/
def tusiHeritageDepartmentDuty (providedGuidance : Bool) (providedOversight : Bool) : Bool :=
  providedGuidance && providedOversight

theorem tusiHeritageDepartmentDutyRule (g : Bool) : tusiHeritageDepartmentDuty g false = false := by simp [tusiHeritageDepartmentDuty]

example : tusiHeritageDepartmentDuty true true = true := by decide
example : tusiHeritageDepartmentDuty true false = false := by decide
```

</details>

> 第十九条　莫土司衙署保护范围内不得进行与衙署保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在其保护范围进行其他建设工程或者爆破、钻探、挖掘等作业的，应当依法履行审批手续。
> 莫土司衙署保护范围内不符合保护规划要求的建筑物、构筑物或者其他设施，应当逐步改造或者拆除;违法建设的，应当依法拆除。
> 不得擅自在距离古建筑围墙边缘五米之内，现存官塘池岸周边二十米之内建设建筑物、构筑物或者其他设施。

[第 19 条 · 保护范围内不符合规划要求的设施处置 · 查看 Lean 形式化](来宾市忻城土司文化遗产保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内不符合规划要求的设施处置。保护范围内不符合保护规划要求的建筑物、构筑物或其他设施应逐步改造或拆除，违法建设的应依法拆除；这里只核对改造或拆除分支的合规性。 -/
def tusiNonconformingFacilityDisposition (unlawfulConstruction : Bool) (gradualAlteration : Bool) (lawfulRemoval : Bool) : Bool :=
  lawfulRemoval || (!unlawfulConstruction && gradualAlteration)

theorem tusiNonconformingFacilityDispositionRule : tusiNonconformingFacilityDisposition true true false = false := rfl

example : tusiNonconformingFacilityDisposition false true false = true := by decide
example : tusiNonconformingFacilityDisposition true true false = false := by decide
```

</details>

> 第二十四条　忻城县人民政府根据莫土司衙署保护的需要和经济社会发展的实际，鼓励莫土司衙署保护范围和建设控制地带内的人口外迁，除因婚姻关系等特殊情况外，严格控制外地居民的户口迁入莫土司衙署保护范围和建设控制地带内**，**减轻人口对文物保护造成的压力。
> 忻城县人民政府可以制定优惠政策，通过收购、置换产权等多种方式鼓励莫土司衙署保护范围和建设控制地带内的居民搬迁到保护范围和建设控制地带外居住**，**具体办法由忻城县人民政府依据相关法律法规和政策制定。

[第 24 条 · 莫土司衙署保护范围和建设控制地带户口迁入 · 查看 Lean 形式化](来宾市忻城土司文化遗产保护条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 莫土司衙署保护范围和建设控制地带户口迁入。严格控制外地居民的户口迁入保护范围和建设控制地带，婚姻关系等特殊情况除外。 -/
def tusiInwardRegistrationRestricted (outsideResident : Bool) (toProtectionOrControlArea : Bool) (specialCircumstance : Bool) : Bool :=
  outsideResident && toProtectionOrControlArea && !specialCircumstance

theorem tusiInwardRegistrationRestrictedRule (r a : Bool) : tusiInwardRegistrationRestricted r a true = false := by simp [tusiInwardRegistrationRestricted]

example : tusiInwardRegistrationRestricted true true false = true := by decide
example : tusiInwardRegistrationRestricted true true true = false := by decide
```

</details>

> 第二十九条　忻城县人民政府应当组织文化行政部门对本行政区域内与忻城土司文化相关联的非物质文化遗产进行调查、登记，运用图片、文字、录音、录像、数字化多媒体等方式，对相关的非物质文化遗产进行真实、系统和全面的认定、记录、建档，建立忻城土司文化专题非物质文化遗产信息数据库，并妥善保存相关实物和资料。除依法应当保密的信息外，该数据库档案及相关数据信息向社会公开，便于公众查阅。

[第 29 条 · 忻城土司非遗数据库的档案公开 · 查看 Lean 形式化](来宾市忻城土司文化遗产保护条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 忻城土司非遗数据库的档案公开。数据库档案及相关数据信息依法应当保密的除外，其余向社会公开。 -/
def tusiHeritagePublicationRequired (archivalOrRelatedData : Bool) (legallyConfidential : Bool) : Bool :=
  archivalOrRelatedData && !legallyConfidential

theorem tusiHeritagePublicationRequiredRule (a : Bool) : tusiHeritagePublicationRequired a true = false := by simp [tusiHeritagePublicationRequired]

example : tusiHeritagePublicationRequired true false = true := by decide
example : tusiHeritagePublicationRequired true true = false := by decide
```

</details>

> 第三十三条　市人民政府、忻城县人民政府应当鼓励和支持下列与忻城土司文化相关联的非物质文化遗产保护活动：
> (一)社会力量对民间传统文化艺术进行挖掘、整理、研究或者进行合作与交流;
> (二)教育研究机构、有名望的老艺人对具有地方特色的民间传统工艺和民间手艺进行授徒、传艺、交流等;
> (三)社会力量对非物质文化遗产进行宣传普及、传承保护和开发利用;
> (四)其他非物质文化遗产保护活动。

[第 33 条 · 传统文化艺术保护活动支持 · 查看 Lean 形式化](来宾市忻城土司文化遗产保护条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统文化艺术保护活动支持。有关政府应鼓励和支持社会力量对相关民间传统文化艺术进行挖掘、整理、研究，或者合作与交流。 -/
def tusiFolkArtsSupportRequired (socialActor : Bool) (relevantFolkArts : Bool) (excavation : Bool) (compilation : Bool) (research : Bool) (cooperativeExchange : Bool) : Bool :=
  socialActor && relevantFolkArts && (excavation || compilation || research || cooperativeExchange)

theorem tusiFolkArtsSupportRequiredRule : tusiFolkArtsSupportRequired true true false false false true = true := rfl

example : tusiFolkArtsSupportRequired true true false false false true = true := by decide
example : tusiFolkArtsSupportRequired true false true true true true = false := by decide
```

</details>

> 第三十八条　违反本条例第二十八条第一款规定，损坏文物保护设施或者刻划、涂污、损坏文物尚不严重的，由公安机关或者文物行政部门责令赔偿损失，处二百元以下罚款。
> 违反本条例第二十八条第二款第一项规定，破坏山形水系、地貌植被的，由忻城县人民政府文物行政部门责令改正、依法限期恢复原状，可以处一万元以上四万元以下罚款。
> 第**五**章 附 则

[第 38 条 · 破坏山形水系及地貌植被的可处罚款 · 查看 Lean 形式化](来宾市忻城土司文化遗产保护条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 破坏山形水系及地貌植被的可处罚款。忻城县文物行政部门对违反所引规定破坏山形水系、地貌植被的行为，可处一万元以上四万元以下罚款。 -/
def tusiLandscapeFineAuthorized (coveredViolation : Bool) (amount : Nat) : Bool :=
  coveredViolation && decide (10000 ≤ amount ∧ amount ≤ 40000)

theorem tusiLandscapeFineAuthorizedRule : tusiLandscapeFineAuthorized true 40000 = true := by decide

example : tusiLandscapeFineAuthorized true 10000 = true := by decide
example : tusiLandscapeFineAuthorized true 40001 = false := by decide
```

</details>

### [来宾市秸秆露天禁烧和综合利用管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43)

索引公布日 2021-10-09，施行日 2021-11-01。

> 第三条　秸秆露天禁烧和综合利用坚持政府主导、社会参与、源头防控、因地制宜、疏堵结合的原则。

[第 3 条 · 五项原则 · 查看 Lean 形式化](来宾市秸秆露天禁烧和综合利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 五项原则。秸秆露天禁烧与综合利用须同时遵循五项列举原则 -/
def followsStrawManagementPrinciples (governmentLeadership publicParticipation sourcePrevention localAdaptation guidanceAndRestriction : Bool) : Bool :=
  governmentLeadership && publicParticipation && sourcePrevention && localAdaptation && guidanceAndRestriction
theorem sourcePreventionRequired :
    followsStrawManagementPrinciples true true false true true = false := by decide
example : followsStrawManagementPrinciples true true true true true = true := by decide
example : followsStrawManagementPrinciples true true true false true = false := by decide
```

</details>

> 第二十一条　市、县（市、区）人民政府农业农村主管部门负责秸秆肥料化利用相关工作，根据不同类型秸秆的生物特性和当地实际情况，引导农业生产经营者将秸秆科学还田，推进秸秆还田方式的转变和农机农艺融合，提升秸秆还田效果。

[第 21 条 · 肥料化利用主管职责 · 查看 Lean 形式化](来宾市秸秆露天禁烧和综合利用管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 肥料化利用主管职责。市和县级人民政府农业农村主管部门负责秸秆肥料化相关工作 -/
inductive FertilizerUseAuthority where
  | cityAgriculture | countyAgriculture | other
def responsibleForFertilizerUse : FertilizerUseAuthority → Bool
  | .cityAgriculture | .countyAgriculture => true
  | .other => false
theorem countyAgricultureDepartmentResponsible :
    responsibleForFertilizerUse .countyAgriculture = true := by decide
example : responsibleForFertilizerUse .cityAgriculture = true := by decide
example : responsibleForFertilizerUse .other = false := by decide
```

</details>

> 第二十四条　市、县（市、区）人民政府农业农村主管部门负责秸秆基料化利用相关工作，积极发展以当地秸秆为基料的食用菌生产和秸秆育苗等生产。

[第 24 条 · 基料化利用主管职责 · 查看 Lean 形式化](来宾市秸秆露天禁烧和综合利用管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基料化利用主管职责。市和县级人民政府农业农村主管部门负责秸秆基料化利用相关工作 -/
inductive SubstrateOversightLevel where
  | city | county | township
def responsibleForSubstrateUse (level : SubstrateOversightLevel) (isAgricultureDepartment : Bool) : Bool :=
  match level with
  | .city | .county => isAgricultureDepartment
  | .township => false
theorem countyLevelAloneInsufficientForSubstrateOversight :
    responsibleForSubstrateUse .county false = false := by decide
example : responsibleForSubstrateUse .city true = true := by decide
example : responsibleForSubstrateUse .township true = false := by decide
```

</details>

> 第二十九条　市、县（市、区）人民政府糖业发展主管部门或者县（市、区）人民政府确定的监督管理部门和科技主管部门按照各自职责，负责指导制糖及相关企业加大技术改造，增强机收糖料蔗能力，推进带叶进厂、蔗叶燃料化利用等试点，科学制定糖料蔗砍、收计划，提升糖料蔗机械化作业比例。

[第 29 条 · 职责范围内的企业指导 · 查看 Lean 形式化](来宾市秸秆露天禁烧和综合利用管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职责范围内的企业指导。糖业发展部门或县级指定监管部门及科技主管部门按各自职责开展企业指导 -/
inductive SugarcaneGuidanceAuthority where
  | sugarDevelopment | countyDesignatedSupervisor | scienceAndTechnology | other
def guidesSugarEnterprises (authority : SugarcaneGuidanceAuthority) (withinRemit : Bool) : Bool :=
  match authority with
  | .sugarDevelopment | .countyDesignatedSupervisor | .scienceAndTechnology => withinRemit
  | .other => false
theorem scienceGuidanceRequiresAssignedRemit :
    guidesSugarEnterprises .scienceAndTechnology false = false := by decide
example : guidesSugarEnterprises .countyDesignatedSupervisor true = true := by decide
example : guidesSugarEnterprises .other true = false := by decide
```

</details>

### [来宾市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306)

按索引 2025-09-30 公布版本，2025-09-30 施行。

> 第六条　立法的规定应当明确、具体，符合本市实际，体现地方特色，具有针对性和可执行性；对上位法已经明确规定的内容，一般不作重复性规定。

[第 6 条 · 立法规定的质量要求与避免重复的一般规则 · 查看 Lean 形式化](来宾市立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法规定的质量要求与避免重复的一般规则。立法规定应同时满足六项要求；上位法已有明确规定时，一般不重复规定 -/
def legislativeQuality (clear specific localFit localFeatures targeted enforceable : Bool) : Bool :=
  clear && specific && localFit && localFeatures && targeted && enforceable

theorem legislativeQuality_iff (a b c d e f : Bool) :
    legislativeQuality a b c d e f = true ↔
      a = true ∧ b = true ∧ c = true ∧ d = true ∧ e = true ∧ f = true := by
  simp [legislativeQuality, Bool.and_eq_true, and_assoc]

def fallsUnderGeneralNonduplicationRule (higherLawExplicit repeatsProvision : Bool) : Bool :=
  higherLawExplicit && repeatsProvision

theorem fallsUnderGeneralNonduplicationRule_iff (higherLawExplicit repeatsProvision : Bool) :
    fallsUnderGeneralNonduplicationRule higherLawExplicit repeatsProvision = true ↔
      higherLawExplicit = true ∧ repeatsProvision = true := by
  simp [fallsUnderGeneralNonduplicationRule]

example : legislativeQuality true true true true true true = true := by decide
example : legislativeQuality true true true true true false = false := by decide
example : fallsUnderGeneralNonduplicationRule true true = true := by decide
example : fallsUnderGeneralNonduplicationRule false true = false := by decide
```

</details>

> 第四十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。收集到的意见由常务委员会法制工作机构研究处理。

[第 47 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](来宾市立法条例.lean#L13)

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

### [来宾市高层建筑消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2)

索引公布日 2019-12-06，施行日 2020-01-01。

> 第三条　高层建筑消防安全管理贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、责任主体全面负责、社会共同参与的原则，实行科学管理，落实消防安全责任制。

[第 3 条 · 管理原则及责任制 · 查看 Lean 形式化](来宾市高层建筑消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则及责任制。高层建筑消防安全管理应遵循政府领导、依法监管、主体负责和社会参与原则并落实责任制 -/
def meetsFireGovernanceRequirements (governmentLeadership lawfulOversight responsibleParties publicParticipation accountabilitySystem : Bool) : Bool :=
  governmentLeadership && lawfulOversight && responsibleParties && publicParticipation && accountabilitySystem
theorem accountabilitySystemRequired :
    meetsFireGovernanceRequirements true true true true false = false := by decide
example : meetsFireGovernanceRequirements true true true true true = true := by decide
example : meetsFireGovernanceRequirements true false true true true = false := by decide
```

</details>

> 第十八条　高层建筑消防安全责任人依照法律规定或者约定履行相关高层建筑共用消防设施维护保养职责，确保共用消防设施、器材完好有效。
> 高层建筑共用消防设施、器材维护保养记录和检测报告应当留档备查。

[第 18 条 · 共用消防设施及器材档案 · 查看 Lean 形式化](来宾市高层建筑消防安全管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共用消防设施及器材档案。维修保养记录与检测报告均应留档备查 -/
def meetsSharedFireEquipmentArchiveDuty (maintenanceRecordsArchived inspectionReportsArchived : Bool) : Bool :=
  maintenanceRecordsArchived && inspectionReportsArchived
theorem inspectionReportsAlsoRequired :
    meetsSharedFireEquipmentArchiveDuty true false = false := by decide
example : meetsSharedFireEquipmentArchiveDuty true true = true := by decide
example : meetsSharedFireEquipmentArchiveDuty false true = false := by decide
```

</details>

> 第二十六条　禁止堵塞、封闭、占用高层建筑疏散通道、安全出口，禁止在高层建筑内部及地下部分公共楼梯间、公共通道停放任何车辆或者堆放杂物等妨碍安全疏散、逃生的行为。

[第 26 条 · 疏散通道和安全出口的畅通义务 · 查看 Lean 形式化](来宾市高层建筑消防安全管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疏散通道和安全出口的畅通义务。高层建筑内疏散通道和安全出口均不得堵塞、封闭或占用 -/
def violatesEvacuationAccessRule (isHighRise passageImpaired exitImpaired : Bool) : Bool :=
  isHighRise && (passageImpaired || exitImpaired)
theorem exitOccupationAloneProhibited :
    violatesEvacuationAccessRule true false true = true := by decide
example : violatesEvacuationAccessRule true true false = true := by decide
example : violatesEvacuationAccessRule true false false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [来宾市停车场管理条例](原文/来宾市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 并列四项任务](条文补录1101.lean#L13) · [第 6 条 · 职责分工事项](条文补录801.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L20) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [13](来宾市停车场管理条例.lean#L11) · [第 14 条 · 分项义务](条文补录301.lean#L14) · [15](来宾市停车场管理条例.lean#L31) · [第 16 条 · 逐项权限核对](条文补录4301.lean#L12) · [第 17 条 · 并列依据核对](条文补录2301.lean#L26) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L14) · [第 19 条 · 两项禁止](条文补录601.lean#L27) · [第 20 条 · 义务](行为规范001.lean#L24) · [第 21 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 22 条 · 依规办理核对](条文补录3801.lean#L12) · [23](来宾市停车场管理条例.lean#L46) · [第 24 条 · 分项义务](条文补录301.lean#L34) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [26](来宾市停车场管理条例.lean#L68) · [第 27 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 28 条 · 义务](行为规范001.lean#L28) · [29](来宾市停车场管理条例.lean#L83) · [第 30 条 · 条件义务](条文补录401.lean#L15) · [第 31 条 · 制定文件](条文补录1601.lean#L12) · [第 32 条 · 列举情形之一](条文补录301.lean#L59) · [第 33 条 · 普遍禁止](条文补录701.lean#L14) · [第 34 条 · 义务](行为规范001.lean#L32) · [第 35 条 · 分项义务](条文补录301.lean#L81) · [第 36 条 · 分项义务](条文补录301.lean#L104) · [第 37 条 · 两项禁止](条文补录601.lean#L40) · [第 38 条 · 法律法规转致](条文补录1001.lean#L13) · [39](来宾市停车场管理条例.lean#L98) · [第 40 条 · 罚款区间](数值规则.lean#L11) · [41](来宾市停车场管理条例.lean#L112) · [第 42 条 · 任一情形](条文补录001.lean#L14) · [43](来宾市停车场管理条例.lean#L126) · [44](来宾市停车场管理条例.lean#L139) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 46 条 · 可选参照与事项核对](条文补录8501.lean#L25) · [第 47 条 · 何时开始施行](条文补录001.lean#L30) |
| [来宾市公共消防设施管理条例](原文/来宾市公共消防设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55) | 30 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [2](来宾市公共消防设施管理条例.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 并列义务](条文补录401.lean#L54) · [第 5 条 · 并列义务](条文补录401.lean#L67) · [6](来宾市公共消防设施管理条例.lean#L29) · [7](来宾市公共消防设施管理条例.lean#L43) · [第 8 条 · 擅自行为限制](条文补录1301.lean#L13) · [9](来宾市公共消防设施管理条例.lean#L58) · [第 10 条 · 标准规范核对](条文补录1401.lean#L26) · [第 11 条 · 条件义务](条文补录401.lean#L80) · [第 12 条 · 直接负责事项](条文补录801.lean#L26) · [第 13 条 · 分句条件义务](条文补录601.lean#L53) · [第 14 条 · 规定要求核对](条文补录1401.lean#L39) · [第 15 条 · 办理管理主体](条文补录2201.lean#L12) · [16](来宾市公共消防设施管理条例.lean#L72) · [第 17 条 · 分句条件义务](条文补录601.lean#L66) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 19 条 · 完整引文语境下的选择办理](条文补录17801.lean#L29) · [20](来宾市公共消防设施管理条例.lean#L87) · [第 21 条 · 义务](行为规范001.lean#L54) · [22](来宾市公共消防设施管理条例.lean#L102) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 25 条 · 分项禁止](条文补录301.lean#L147) · [26](来宾市公共消防设施管理条例.lean#L115) · [27](来宾市公共消防设施管理条例.lean#L128) · [第 28 条 · 条件义务](条文补录401.lean#L93) · [第 29 条 · 罚款区间](条文补录001.lean#L85) · [30](施行日期.lean#L1) |
| [来宾市农贸市场管理条例](原文/来宾市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L169) · [3](来宾市农贸市场管理条例.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [5](来宾市农贸市场管理条例.lean#L27) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L25) · [7](来宾市农贸市场管理条例.lean#L45) · [第 8 条 · 并列两项任务](条文补录1101.lean#L26) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 并列三项任务](条文补录1101.lean#L39) · [第 11 条 · 分句条件禁止](条文补录601.lean#L105) · [第 12 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L61) · [第 14 条 · 会同办理](条文补录1201.lean#L26) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 16 条 · 分项义务](条文补录301.lean#L185) · [第 17 条 · 提前量](条文补录101.lean#L13) · [18](来宾市农贸市场管理条例.lean#L58) · [19](来宾市农贸市场管理条例.lean#L81) · [第 20 条 · 清单义务适用](条文补录2001.lean#L41) · [21](来宾市农贸市场管理条例.lean#L127) · [22](来宾市农贸市场管理条例.lean#L99) · [第 23 条 · 数量下限](条文补录101.lean#L25) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 25 条 · 规定要求核对](条文补录1401.lean#L52) · [第 26 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 27 条 · 义务](行为规范001.lean#L65) · [第 28 条 · 法律法规转致](条文补录1001.lean#L52) · [第 29 条 · 罚款区间](条文补录001.lean#L101) · [第 30 条 · 罚款区间](条文补录001.lean#L115) · [第 31 条 · 罚款区间](数值规则.lean#L40) · [第 32 条 · 罚款区间](条文补录001.lean#L131) · [第 33 条 · 罚款区间](条文补录001.lean#L147) · [第 34 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 35 条 · 何时开始施行](条文补录001.lean#L161) |
| [来宾市北之江流域水资源保护条例](原文/来宾市北之江流域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L72) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L76) · [8](来宾市北之江流域水资源保护条例.lean#L11) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L80) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 适应关系核对](条文补录2701.lean#L25) · [第 13 条 · 义务](行为规范001.lean#L84) · [第 14 条 · 条件义务](条文补录401.lean#L106) · [第 15 条 · 明示途径核对](条文补录2701.lean#L38) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 19 条 · 并列行为核对](条文补录2301.lean#L54) · [第 20 条 · 分句条件义务](条文补录601.lean#L118) · [第 21 条 · 阶段义务](条文补录501.lean#L28) · [第 22 条 · 明示途径核对](条文补录2701.lean#L51) · [第 23 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 24 条 · 阶段义务](条文补录501.lean#L41) · [第 25 条 · 禁止行为](条文补录001.lean#L174) · [第 26 条 · 加强工作](条文补录1701.lean#L38) · [第 27 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 29 条 · 规定要求核对](条文补录1401.lean#L65) · [第 30 条 · 鼓励事项](条文补录1501.lean#L40) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L52) · [32](来宾市北之江流域水资源保护条例.lean#L28) · [第 33 条 · 并列三项任务](条文补录1101.lean#L52) · [第 34 条 · 禁止行为](条文补录001.lean#L191) · [第 35 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 37 条 · 分句条件义务](条文补录601.lean#L131) · [第 38 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 39 条 · 统筹职责核对](条文补录2801.lean#L13) · [第 40 条 · 及时办理](条文补录1201.lean#L52) · [第 41 条 · 义务](行为规范001.lean#L88) · [第 42 条 · 法律法规转致](条文补录1001.lean#L65) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L11) · [44](来宾市北之江流域水资源保护条例.lean#L41) · [第 45 条 · 罚款区间](条文补录001.lean#L208) · [第 46 条 · 罚款区间](数值规则.lean#L53) · [第 47 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 48 条 · 何时开始施行](条文补录14201.lean#L14) |
| [来宾市城市二次供水管理条例（试行）](原文/来宾市城市二次供水管理条例（试行）.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L205) · [3](来宾市城市二次供水管理条例（试行）.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [第 6 条 · 机构身份与职责记录](条文补录14803.lean#L10) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 8 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 9 条 · 牵头方与会同方的同案记录](条文补录14801.lean#L12) · [第 10 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 11 条 · 并列行为核对](条文补录2301.lean#L68) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L69) · [14](来宾市城市二次供水管理条例（试行）.lean#L24) · [第 15 条 · 条件禁止](条文补录401.lean#L119) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 17 条 · 分项义务](条文补录301.lean#L221) · [第 18 条 · 义务](行为规范001.lean#L95) · [第 19 条 · 义务](行为规范001.lean#L99) · [第 20 条 · 条件义务](条文补录401.lean#L132) · [第 21 条 · 义务](行为规范001.lean#L103) · [第 22 条 · 分句条件义务](条文补录601.lean#L144) · [第 23 条 · 两项禁止](条文补录601.lean#L157) · [第 24 条 · 法律法规转致](条文补录1001.lean#L78) · [第 25 条 · 任一情形](条文补录001.lean#L222) · [第 26 条 · 罚款上限](条文补录101.lean#L45) · [第 27 条 · 罚款区间](数值规则.lean#L66) · [第 28 条 · 罚款区间](条文补录001.lean#L237) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 30 条 · 何时开始施行](条文补录001.lean#L250) |
| [来宾市忻城土司文化遗产保护条例](原文/来宾市忻城土司文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L244) · [3](来宾市忻城土司文化遗产保护条例.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [5](来宾市忻城土司文化遗产保护条例.lean#L26) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 7 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L110) · [第 9 条 · 义务](行为规范001.lean#L114) · [第 10 条 · 义务](行为规范001.lean#L118) · [第 11 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L122) · [第 13 条 · 义务](行为规范001.lean#L126) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 15 条 · 组织实施主体](条文补录2201.lean#L25) · [第 16 条 · 加强工作](条文补录1701.lean#L64) · [第 17 条 · 会同分工核对](条文补录4401.lean#L12) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [19](来宾市忻城土司文化遗产保护条例.lean#L39) · [第 20 条 · 阶段义务](条文补录501.lean#L54) · [第 21 条 · 及时办理](条文补录1201.lean#L65) · [第 22 条 · 义务](行为规范001.lean#L130) · [第 23 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [24](来宾市忻城土司文化遗产保护条例.lean#L54) · [第 25 条 · 义务](行为规范001.lean#L134) · [第 26 条 · 条件义务](条文补录401.lean#L145) · [第 27 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 28 条 · 禁止行为](条文补录001.lean#L263) · [29](来宾市忻城土司文化遗产保护条例.lean#L68) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 31 条 · 义务](行为规范001.lean#L138) · [第 32 条 · 义务](行为规范001.lean#L142) · [33](来宾市忻城土司文化遗产保护条例.lean#L81) · [第 34 条 · 制定文件](条文补录1601.lean#L38) · [第 35 条 · 法律法规转致](条文补录1001.lean#L104) · [第 36 条 · 罚款区间](条文补录001.lean#L279) · [第 37 条 · 罚款区间](数值规则.lean#L79) · [38](来宾市忻城土司文化遗产保护条例.lean#L98) · [第 39 条 · 何时开始施行](条文补录001.lean#L295) |
| [来宾市秸秆露天禁烧和综合利用管理条例](原文/来宾市秸秆露天禁烧和综合利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L260) · [3](来宾市秸秆露天禁烧和综合利用管理条例.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L43) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L149) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 9 条 · 办理程度核对](条文补录2501.lean#L13) · [第 10 条 · 鼓励事项](条文补录1501.lean#L68) · [第 11 条 · 分句条件义务](条文补录601.lean#L170) · [第 12 条 · 并列义务](条文补录401.lean#L158) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 15 条 · 并列行为核对](条文补录2301.lean#L82) · [第 16 条 · 义务](行为规范001.lean#L153) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 18 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 19 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 20 条 · 并列三项任务](条文补录1101.lean#L65) · [21](来宾市秸秆露天禁烧和综合利用管理条例.lean#L23) · [第 22 条 · 层级职责核对](条文补录4701.lean#L58) · [第 23 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [24](来宾市秸秆露天禁烧和综合利用管理条例.lean#L38) · [第 25 条 · 层级职责核对](条文补录4701.lean#L73) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 27 条 · 直接负责事项](条文补录801.lean#L71) · [第 28 条 · 层级履行核对](条文补录4701.lean#L88) · [29](来宾市秸秆露天禁烧和综合利用管理条例.lean#L54) · [第 30 条 · 层级履行核对](条文补录4701.lean#L103) · [第 31 条 · 责任转致核对](条文补录3301.lean#L12) · [第 32 条 · 任一情形](条文补录001.lean#L308) · [第 33 条 · 罚款区间](数值规则.lean#L93) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 35 条 · 何时开始施行](条文补录14201.lean#L28) |
| [来宾市立法条例](原文/来宾市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L277) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [6](来宾市立法条例.lean#L43) · [第 7 条 · 义务](行为规范001.lean#L160) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 10 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 11 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 13 条 · 直接负责事项](条文补录801.lean#L86) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 15 条 · 主体许可行为](条文补录901.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L164) · [第 17 条 · 义务](行为规范001.lean#L168) · [第 18 条 · 并列义务](条文补录401.lean#L171) · [第 19 条 · 明示途径核对](条文补录2701.lean#L64) · [第 20 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 21 条 · 条件义务](条文补录401.lean#L184) · [第 22 条 · 前件和对应事项之事前办理](条文补录19501.lean#L8) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 24 条 · 组织活动](条文补录1701.lean#L77) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 27 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 29 条 · 派员职责核对](条文补录2801.lean#L26) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 35 条 · 过半数](条文补录101.lean#L58) · [第 36 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 37 条 · 条件义务](条文补录401.lean#L197) · [第 38 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 39 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 40 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 41 条 · 派员职责核对](条文补录2801.lean#L39) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 43 条 · 条件义务](条文补录401.lean#L210) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 45 条 · 报告报送要求](条文补录2401.lean#L11) · [第 46 条 · 报告报送要求](条文补录2401.lean#L24) · [47](来宾市立法条例.lean#L13) · [第 48 条 · 事项及完整规范内容核对·选择办理](条文补录15201.lean#L11) · [第 49 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 50 条 · 过半数](条文补录101.lean#L71) · [第 51 条 · 可选办理方式](条文补录3101.lean#L68) · [第 52 条 · 决定审批主体](条文补录2201.lean#L38) · [第 53 条 · 可选决策程序](条文补录3101.lean#L82) · [第 54 条 · 日数余量](条文补录001.lean#L327) · [第 55 条 · 条件义务](条文补录401.lean#L223) · [第 56 条 · 日数余量](条文补录001.lean#L341) · [第 57 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 58 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 59 条 · 会同机构与办理环节](条文补录14802.lean#L11) · [第 60 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 61 条 · 日数余量](条文补录001.lean#L356) · [第 62 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 63 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 64 条 · 条件义务](条文补录401.lean#L236) · [第 65 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 66 条 · 日数余量](条文补录001.lean#L369) · [第 67 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 68 条 · 条件义务](条文补录401.lean#L249) · [第 69 条 · 主体许可行为](条文补录901.lean#L25) · [第 70 条 · 义务](行为规范001.lean#L172) · [第 71 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 72 条 · 义务](行为规范001.lean#L176) · [第 73 条 · 主体许可行为](条文补录901.lean#L38) · [第 74 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 75 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 76 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 77 条 · 何时开始施行](条文补录14201.lean#L42) |
| [来宾市高层建筑消防安全管理条例](原文/来宾市高层建筑消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [3](来宾市高层建筑消防安全管理条例.lean#L11) · [第 4 条 · 并列义务](条文补录401.lean#L262) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 7 条 · 办理管理主体](条文补录2201.lean#L51) · [第 8 条 · 并列两项任务](条文补录1101.lean#L78) · [第 9 条 · 村居委员会职责](条文补录701.lean#L53) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 11 条 · 逐项分工核对](条文补录4301.lean#L28) · [第 12 条 · 分句条件义务](条文补录601.lean#L209) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 15 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [18](来宾市高层建筑消防安全管理条例.lean#L23) · [第 19 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 21 条 · 鼓励事项](条文补录1501.lean#L82) · [第 22 条 · 条件义务](条文补录401.lean#L275) · [第 23 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L78) · [26](来宾市高层建筑消防安全管理条例.lean#L36) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 28 条 · 法律法规转致](条文补录1001.lean#L130) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 30 条 · 罚款区间](数值规则.lean#L106) · [第 31 条 · 罚款区间](条文补录001.lean#L383) · [第 32 条 · 罚款区间](条文补录001.lean#L396) · [第 33 条 · 罚款区间](条文补录001.lean#L409) · [第 34 条 · 任一情形](条文补录001.lean#L422) · [第 35 条 · 罚款区间](条文补录001.lean#L437) · [第 36 条 · 何时开始施行](条文补录001.lean#L450) |
| [来宾市公共文化体育设施管理条例](原文/来宾市公共文化体育设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 4 条 · 并列义务](条文补录401.lean#L28) · [第 5 条 · 鼓励事项](条文补录1501.lean#L12) · [第 6 条 · 并列行为核对](条文补录2301.lean#L40) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 清单职责适用](条文补录2001.lean#L13) · [第 9 条 · 清单职责适用](条文补录2001.lean#L27) · [第 10 条 · 按项核对列明工作](条文补录9301.lean#L29) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 12 条 · 分项义务](条文补录301.lean#L126) · [第 13 条 · 日数余量](条文补录001.lean#L43) · [第 14 条 · 条件义务](条文补录401.lean#L41) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 16 条 · 义务](行为规范001.lean#L39) · [第 17 条 · 义务](行为规范001.lean#L43) · [第 18 条 · 义务](行为规范001.lean#L47) · [第 19 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 20 条 · 同句分段核对义务与禁止](条文补录13001.lean#L12) · [第 21 条 · 鼓励事项](条文补录1501.lean#L26) · [第 22 条 · 义务履行逐份记录核对](条文补录14804.lean#L12) · [第 23 条 · 禁止行为](条文补录001.lean#L56) · [第 24 条 · 法律法规转致](条文补录1001.lean#L39) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 26 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 27 条 · 罚款区间](数值规则.lean#L27) · [第 28 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 29 条 · 何时开始施行](条文补录001.lean#L72) |
