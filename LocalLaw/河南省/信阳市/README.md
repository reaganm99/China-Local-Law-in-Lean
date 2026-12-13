# 信阳市地方性法规

[返回河南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 671 / 671 个可计条号，其中 654 条涉及具体规则，另有 17 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [信阳市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8)

索引公布日 2025-08-13，施行日 2025-10-01。

> 第九条　任何单位和个人都有权通过12345政务服务便民热线等方式举报、投诉违反物业管理法律、法规的行为，住房城乡建设、城市管理、市场监管等部门应当按照规定及时处理。

[第 9 条 · 举报投诉接收与处理 · 查看 Lean 形式化](信阳市住宅小区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报投诉接收与处理。单位和个人可通过12345等方式举报投诉物业管理违法行为，主管部门按规定及时处理。 -/
inductive PropertyReportChannel where
  | hotline12345 | otherAvailableChannel
def requiresTimelyPropertyComplaintHandling
    (concernsViolation competentDepartment received : Bool) (_channel : PropertyReportChannel) : Bool :=
  concernsViolation && competentDepartment && received
theorem hotlineReportRequiresTimelyHandling :
    requiresTimelyPropertyComplaintHandling true true true .hotline12345 = true := rfl
example : requiresTimelyPropertyComplaintHandling true true true .otherAvailableChannel = true := rfl
example : requiresTimelyPropertyComplaintHandling false true true .hotline12345 = false := rfl
```

</details>

### [信阳市停车场建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968)

索引公布日 2022-03-22，施行日 2022-06-01。

> 第二十一条　停车泊位与停车需求矛盾突出的住宅小区，其周边道路具备夜间等时段性停车条件的，城市管理部门应当会同公安机关交通管理部门在听取小区业主委员会、居民委员会或者物业管理委员会意见的基础上，提出合理的道路临时停车方案，设置时段性道路免费停车泊位。
> 道路停车方案应当包括允许免费停车时段、允许停放的机动车范围、违反停车规则处理等内容。

[第 21 条 · 第二十一条第一款规定的时段性道路免费停车泊位 · 查看 Lean 形式化](信阳市停车场建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条第一款规定的时段性道路免费停车泊位。住宅小区停车泊位与需求矛盾突出且周边道路具备时段性停车条件时，应履行会同、听取意见、提出方案和设置泊位的程序。 -/
def timedFreeParkingProcedureRequired (shortageAcute : Bool) (roadSuitableForTimedParking : Bool) : Bool :=
  shortageAcute && roadSuitableForTimedParking

theorem timedFreeParkingNeedsSuitableRoad (shortageAcute : Bool) (roadSuitableForTimedParking : Bool)
    (h : roadSuitableForTimedParking = false) : timedFreeParkingProcedureRequired shortageAcute roadSuitableForTimedParking = false := by
  simp [timedFreeParkingProcedureRequired, h]

example : timedFreeParkingProcedureRequired true true = true := by decide
example : timedFreeParkingProcedureRequired true false = false := by decide
```

</details>

> 第三十三条　机动车停放者使用道路停车泊位时应当遵守下列规定:
> （一）在允许停放的时间和范围停放车辆;
> （二）按照标示方向在标线内停放车辆，不得压线、跨线或者逆向停放车辆;
> （三）因交通管制、突发事件处置、应急抢险等情形，需要车辆立即驶离的，应当按照要求驶离;
> （四）法律、法规规定的其他情形。

[第 33 条 · 第三十三条第一、二项的停放要求 · 查看 Lean 形式化](信阳市停车场建设管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十三条第一、二项的停放要求。道路泊位上的车辆须在允许时间和范围内，按标示方向停在标线内。 -/
def roadParkingPositionComplies (allowedTime : Bool) (allowedArea : Bool) (markedDirection : Bool) (withinLines : Bool) : Bool :=
  allowedTime && allowedArea && markedDirection && withinLines

theorem roadParkingNeedsMarkedDirection (allowedTime : Bool) (allowedArea : Bool) (markedDirection : Bool) (withinLines : Bool)
    (h : markedDirection = false) : roadParkingPositionComplies allowedTime allowedArea markedDirection withinLines = false := by
  simp [roadParkingPositionComplies, h]

example : roadParkingPositionComplies true true true true = true := by decide
example : roadParkingPositionComplies true true false true = false := by decide
```

</details>

### [信阳市城乡社区治理促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1)

索引公布日 2024-12-20，施行日 2025-03-01。

> 第十六条　市、县、区人民政府和街道办事处、乡镇人民政府应当加强社会治安设施建设与维护，完善社会治安防控体系，推进“一站式”矛盾纠纷多元化解平台建设，提高城乡社区平安建设水平。

[第 16 条 · 一站式矛盾纠纷多元化解平台建设的责任主体 · 查看 Lean 形式化](信阳市城乡社区治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一站式矛盾纠纷多元化解平台建设的责任主体。市、县、区人民政府和街道办事处、乡镇人民政府负有推进平台建设的责任。 -/
inductive DisputePlatformActor where
  | cityGovernment | countyGovernment | districtGovernment
  | subdistrictOffice | townshipGovernment | other

def advancesDisputePlatform : DisputePlatformActor → Bool
  | .other => false
  | _ => true

theorem subdistrict_has_dispute_platform_duty :
    advancesDisputePlatform .subdistrictOffice = true := rfl

example : advancesDisputePlatform .townshipGovernment = true := by decide
example : advancesDisputePlatform .other = false := by decide
```

</details>

### [信阳市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第八条　鼓励和支持市容和环境卫生的科学技术研究，推广运用先进技术、装备和经验，实行数字化监督管理，建立统一的城市管理信息系统，实现资源整合和信息共享，提高城市服务管理水平。

[第 8 条 · 数字化监督管理和统一系统 · 查看 Lean 形式化](信阳市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数字化监督管理和统一系统。数字化管理措施包括建立统一城市管理信息系统，实现资源整合和信息共享。 -/
def digitalManagementMeasures (unifiedSystem resourceIntegration informationSharing : Bool) : Bool :=
  unifiedSystem && resourceIntegration && informationSharing
theorem unifiedSystemSupportsIntegrationAndSharing : digitalManagementMeasures true true true = true := rfl
example : digitalManagementMeasures false true true = false := rfl
example : digitalManagementMeasures true true false = false := rfl
```

</details>

> 第十四条　市容和环境卫生责任人的责任：
> （一）保持市容整洁，无占道经营、店外经营、乱贴乱画、乱扔乱倒、乱挂乱晒、乱摆乱放、散发广告、违规设置牌匾等行为；
> （二）保持环境卫生清洁，无暴露垃圾、粪污和引发病媒生物孳生的其他污染源，水域无明显聚集漂浮物和污染物；
> （三）按照规定设置市容和环境卫生设施，保持整洁、完好；
> （四）遇有降雪结冰，及时清除冰雪。

[第 14 条 · 责任人的设施和冰雪清除责任 · 查看 Lean 形式化](信阳市城市市容和环境卫生管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任人的设施和冰雪清除责任。依规配置设施并保持整洁完好，发生降雪结冰时及时清除。 -/
def facilitiesAndSnowCompliance
    (facilitiesSet clean intact snowOrIce promptlyCleared : Bool) : Bool :=
  facilitiesSet && clean && intact && (!snowOrIce || promptlyCleared)
theorem facilitiesAndSnowDutiesMet : facilitiesAndSnowCompliance true true true true true = true := rfl
example : facilitiesAndSnowCompliance true true true false false = true := rfl
example : facilitiesAndSnowCompliance true true true true false = false := rfl
```

</details>

### [信阳市城市道路交通安全设施管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b)

索引公布日 2018-10-31，施行日 2019-01-01。

> 第三条　本条例所称城市道路交通安全设施，包括交通标志、标线、信号灯、隔离护栏、指挥岗亭、道路交通技术监控、交通通信系统、交通宣传设施、道路安全防护设施以及其他与城市道路交通安全相配套的设施。

[第 3 条 · 第三条全条，城市道路交通安全设施的列举及兜底范围 · 查看 Lean 形式化](信阳市城市道路交通安全设施管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条全条，城市道路交通安全设施的列举及兜底范围。明确列举的设施属于条文定义，其他设施须与城市道路交通安全相配套 -/
inductive RoadFacility where
  | sign | marking | signal | barrier | directionBooth | technicalMonitoring
  | communications | publicEducation | roadProtection
  | other (supportsUrbanRoadTrafficSafety : Bool)

def isUrbanRoadTrafficSafetyFacility : RoadFacility → Bool
  | .other supportsUrbanRoadTrafficSafety => supportsUrbanRoadTrafficSafety
  | _ => true

theorem markingAndOtherFacilityScope (supports : Bool) :
    isUrbanRoadTrafficSafetyFacility .marking = true ∧
      isUrbanRoadTrafficSafetyFacility (.other supports) = supports :=
  ⟨rfl, rfl⟩

example : isUrbanRoadTrafficSafetyFacility (.other true) = true := rfl
example : isUrbanRoadTrafficSafetyFacility (.other false) = false := rfl
```

</details>

> 第十一条　城市道路交通安全设施未经竣工验收或者竣工验收不合格的道路，不得交付使用。

[第 11 条 · 第十一条的道路交付使用门槛 · 查看 Lean 形式化](信阳市城市道路交通安全设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条的道路交付使用门槛。城市道路交通安全设施未经竣工验收或者竣工验收不合格的道路不得交付使用。 -/
def roadHandoverProhibited (inspected : Bool) (passed : Bool) : Bool :=
  !inspected || !passed

theorem failedInspectionBarsHandover (inspected : Bool) (passed : Bool)
    (h : passed = false) : roadHandoverProhibited inspected passed = true := by
  simp [roadHandoverProhibited, h]

example : roadHandoverProhibited true false = true := by decide
example : roadHandoverProhibited true true = false := by decide
```

</details>

> 第十四条　公安机关交通管理部门或者相关主管部门应当根据城市道路的实际状况、公众需求以及通行需要，及时调整交通安全设施。
> 调整社会公众关注路段的交通安全设施，应当科学论证，充分听取社会公众的意见和建议。

[第 14 条 · 第十四条第二款的设施调整程序 · 查看 Lean 形式化](信阳市城市道路交通安全设施管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条第二款的设施调整程序。调整社会公众关注路段的交通安全设施时，应当科学论证并充分听取社会公众的意见和建议。 -/
def roadAdjustmentProcedureComplies (adjustment : Bool) (publicConcern : Bool) (scientificallyAssessed : Bool) (heardPublic : Bool) : Bool :=
  !(adjustment && publicConcern) || (scientificallyAssessed && heardPublic)

theorem publicConcernNeedsPublicInput (adjustment : Bool) (publicConcern : Bool) (scientificallyAssessed : Bool) (heardPublic : Bool)
    (ha : adjustment = true) (hc : publicConcern = true) (hh : heardPublic = false) : roadAdjustmentProcedureComplies adjustment publicConcern scientificallyAssessed heardPublic = false := by
  simp [roadAdjustmentProcedureComplies, ha, hc, hh]

example : roadAdjustmentProcedureComplies true true true true = true := by decide
example : roadAdjustmentProcedureComplies true true true false = false := by decide
```

</details>

### [信阳市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第三十八条　信阳高新区、信阳市南湾湖风景区、信阳市上天梯非金属矿管理区、信阳市鸡公山管理区、潢川经济开发区等管委会根据市人民政府授权，依据本条例做好辖区内大气污染防治工作。

[第 38 条 · 管委会履行辖区大气污染防治职责 · 查看 Lean 形式化](信阳市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会履行辖区大气污染防治职责。管委会根据市人民政府授权，依条例在本辖区履行大气污染防治职责。 -/
def airCommitteeDuty (isCoveredCommittee cityAuthorized withinJurisdiction : Bool) : Bool :=
  isCoveredCommittee && cityAuthorized && withinJurisdiction

theorem air_committee_requires_city_authorization (covered within : Bool) :
    airCommitteeDuty covered false within = false := by
  simp [airCommitteeDuty]

example : airCommitteeDuty true true true = true := by decide
example : airCommitteeDuty true true false = false := by decide
```

</details>

### [信阳市政务服务条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a)

索引公布日 2022-12-02，施行日 2022-12-10。

> 第十四条　推进政务服务事项就近办理。对社会保障、户籍管理、就业创业、社会救助、危（旧）房改造、市场主体登记、涉农补贴等与群众生产生活密切相关的政务服务事项，可以采取委托受理、授权办理、帮办代办等方式，向乡镇（街道）便民服务中心集中，具备条件的可以由村（社区）便民服务站代为办理。

[第 14 条 · 第十四条村（社区）便民服务站代办 · 查看 Lean 形式化](信阳市政务服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条村（社区）便民服务站代办。与群众生产生活密切相关的事项在具备条件时可由村（社区）便民服务站代办。 -/
def villageStationMayHandle (closelyRelated : Bool) (conditionsMet : Bool) : Bool :=
  closelyRelated && conditionsMet

theorem villageHandlingNeedsConditions (closelyRelated : Bool) (conditionsMet : Bool)
    (h : conditionsMet = false) : villageStationMayHandle closelyRelated conditionsMet = false := by
  simp [villageStationMayHandle, h]

example : villageStationMayHandle true true = true := by decide
example : villageStationMayHandle true false = false := by decide
```

</details>

> 第三十条　政务服务中心、便民服务中心（站）应当结合实际,为申请人提供以下便利服务:
> （一）为军人、老年人、残疾人、孕妇等特殊群体优先提供绿色通道服务；
> （二）为确实行动不便的群众提供上门服务;
> （三）为申请人提供预约、错时、延时服务。

[第 30 条 · 第三十条第二项的上门服务 · 查看 Lean 形式化](信阳市政务服务条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十条第二项的上门服务。政务服务中心、便民服务中心（站）应当结合实际，为确实行动不便的群众提供上门服务。 -/
def homeServiceApplies (serviceCenter : Bool) (mobilityLimited : Bool) : Bool :=
  serviceCenter && mobilityLimited

theorem limitedMobilityAtServiceCenter (serviceCenter : Bool) (mobilityLimited : Bool)
    (hc : serviceCenter = true) (hm : mobilityLimited = true) : homeServiceApplies serviceCenter mobilityLimited = true := by
  simp [homeServiceApplies, hc, hm]

example : homeServiceApplies true true = true := by decide
example : homeServiceApplies true false = false := by decide
```

</details>

### [信阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第十五条　公民应当文明养犬，遵守以下规定：
> （一）携犬出户采取束犬链（绳）等安全措施，主动避让他人，即时清理犬只排泄的粪便；
> （二）不携带除导盲犬、扶助犬等特种犬之外的犬只乘坐公共交通工具，或者进入学校、医院、商场、餐馆等公共场所；
> （三）不遗弃犬只；
> （四）在物业管理区域内禁止饲养烈性犬、大型犬；
> （五）法律、法规规定的其他行为。

[第 15 条 · 第十五条第二项所列公共交通工具和公共场所 · 查看 Lean 形式化](信阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十五条第二项所列公共交通工具和公共场所。携犬乘坐公共交通工具或者进入条文所列公共场所的禁令排除导盲犬、扶助犬等特种犬。 -/
def dogAccessProhibited (publicTransit : Bool) (listedPublicPlace : Bool) (specialDog : Bool) : Bool :=
  (publicTransit || listedPublicPlace) && !specialDog

theorem specialDogExcepted (publicTransit : Bool) (listedPublicPlace : Bool) (specialDog : Bool)
    (h : specialDog = true) : dogAccessProhibited publicTransit listedPublicPlace specialDog = false := by
  simp [dogAccessProhibited, h]

example : dogAccessProhibited true false false = true := by decide
example : dogAccessProhibited true false true = false := by decide
```

</details>

> 第十九条　鼓励公民在清明节、国家公祭日等时段，祭奠英烈，传承红色基因，弘扬大别山精神。

[第 19 条 · 第十九条，清明节和国家公祭日两个明示时段 · 查看 Lean 形式化](信阳市文明行为促进条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条，清明节和国家公祭日两个明示时段。公民在这两个明示时段祭奠英烈、传承红色基因、弘扬大别山精神受到鼓励；其他时段是否属于等时段留待判断 -/
inductive MemorialPeriod where
  | qingming | nationalMemorialDay | other

def statesEncouragementForCitizenCommemoration : MemorialPeriod → Option Bool
  | .qingming | .nationalMemorialDay => some true
  | .other => none

theorem namedMemorialPeriods :
    statesEncouragementForCitizenCommemoration .qingming = some true ∧
      statesEncouragementForCitizenCommemoration .nationalMemorialDay = some true :=
  ⟨rfl, rfl⟩

example : statesEncouragementForCitizenCommemoration .nationalMemorialDay = some true :=
  rfl
example : statesEncouragementForCitizenCommemoration .other = none := rfl
```

</details>

> 第二十条　鼓励公民无偿献血，自愿捐献造血干细胞、人体器官、组织。

[第 20 条 · 公民献血和其他列举捐献的倡导范围 · 查看 Lean 形式化](信阳市文明行为促进条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民献血和其他列举捐献的倡导范围。鼓励公民无偿献血，鼓励公民自愿捐献造血干细胞、人体器官或人体组织 -/
inductive DonationKind where
  | blood | hematopoieticStemCells | organ | tissue | other

def donationEncouraged (citizen : Bool) (kind : DonationKind) (unpaid voluntary : Bool) : Bool :=
  citizen && match kind with
  | .blood => unpaid
  | .hematopoieticStemCells | .organ | .tissue => voluntary
  | .other => false

theorem donationEncouragementBranches :
    donationEncouraged true .blood true true = true ∧
    donationEncouraged true .blood false true = false ∧
    donationEncouraged true .organ true false = false := by decide

example : donationEncouraged true .hematopoieticStemCells true true = true := by decide
example : donationEncouraged true .other true true = false := by decide
```

</details>

> 第三十三条　市、县（区）人民政府及有关部门、精神文明建设指导委员会及其办事机构，对获得道德模范、优秀志愿者等称号或者文明行为受到县级以上表彰的，依法记入个人信用记录，纳入公共信用信息平台。
> 行政执法部门对违反本条例规定，情节严重、社会影响恶劣、拒不执行处罚决定的不文明行为，应当及时报送公共信用信息平台。

[第 33 条 · 第三十三条第二款的行政执法部门报送义务 · 查看 Lean 形式化](信阳市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十三条第二款的行政执法部门报送义务。违反本条例且情节严重、社会影响恶劣、拒不执行处罚决定的，应当及时报送公共信用信息平台。 -/
def creditReportRequired (violatesRule : Bool) (serious : Bool) (adverseImpact : Bool) (refusal : Bool) : Bool :=
  violatesRule && serious && adverseImpact && refusal

theorem noReportWithoutRefusal (violatesRule : Bool) (serious : Bool) (adverseImpact : Bool) (refusal : Bool)
    (h : refusal = false) : creditReportRequired violatesRule serious adverseImpact refusal = false := by
  simp [creditReportRequired, h]

example : creditReportRequired true true true true = true := by decide
example : creditReportRequired true true true false = false := by decide
```

</details>

### [信阳市河道采砂管理条例](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635)

索引公布日 2019-11-01，施行日 2020-01-01。

> 第十二条　下列区域为禁采区：
> （一）饮用水水源保护区、自然保护区、风景名胜区、湿地公园、森林公园、地质公园；
> （二）水产种质资源保护区的核心区；
> （三）河道防洪工程、河道和航道整治工程、水库枢纽、水文观测设施、航道设施、涵闸以及取水、排水、水电站等工程及其附属设施安全保护范围；
> （四）河道顶冲段、险工、险段、护堤地；
> （五）公路、铁路、桥梁、码头、浮桥、渡口、航道、过河电缆、管道、隧道等工程及其附属设施安全保护范围；
> （六）其他依法禁止采砂的区域。

[第 12 条 · 禁采区域的六类条件 · 查看 Lean 形式化](信阳市河道采砂管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁采区域的六类条件。符合列举类型或其他依法禁采区域条件之一，即归入禁采区。 -/
def sandClosedArea (protectedArea aquaticCore waterworksBuffer riverRiskZone transportBuffer otherLaw : Bool) : Bool :=
  protectedArea || aquaticCore || waterworksBuffer || riverRiskZone || transportBuffer || otherLaw

theorem aquatic_core_is_closed (a w r t o : Bool) :
    sandClosedArea a true w r t o = true := by
  simp [sandClosedArea]

example : sandClosedArea false false false false true false = true := by decide
example : sandClosedArea false false false false false false = false := by decide
```

</details>

> 第十三条　下列时段为禁采期：
> （一）主汛期；
> （二）河道达到或者超过警戒水位时，水库达到或者超过汛期限制水位时；
> （三）其他依法禁止采砂的时段。

[第 13 条 · 禁采时段及水位临界值 · 查看 Lean 形式化](信阳市河道采砂管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁采时段及水位临界值。主汛期、河道水位不低于警戒水位、水库水位不低于汛期限制水位或其他依法禁采时段均触发禁采。 -/
def sandClosedPeriod (mainFlood otherLaw : Bool) (river warning reservoir floodLimit : Int) : Bool :=
  mainFlood || decide (warning ≤ river) || decide (floodLimit ≤ reservoir) || otherLaw

theorem river_at_warning_closes (mainFlood otherLaw : Bool) (warning reservoir floodLimit : Int) :
    sandClosedPeriod mainFlood otherLaw warning warning reservoir floodLimit = true := by
  simp [sandClosedPeriod]

example : sandClosedPeriod false false 9 10 20 20 = true := by decide
example : sandClosedPeriod false false 9 10 19 20 = false := by decide
```

</details>

> 第三十八条　违反本条例第二十八条规定，未及时对采砂作业过程中产生的砂石堆料、弃料清理平复，修复河床岸滩、河道堤防及道路等，由市、县（区）人民政府水行政主管部门责令限期改正；逾期不改正的，由市、县（区）人民政府水行政主管部门组织现场清理、平整、修复，处所需费用二至三倍罚款。

[第 38 条 · 限期改正及逾期处置 · 查看 Lean 形式化](信阳市河道采砂管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期改正及逾期处置。以第二十八条所涉未及时清理平复或修复为前提，水行政主管部门先责令限期改正。在逾期未改正时组织现场处置，罚款为必要费用的二至三倍。以最小货币单位表示金额。 -/
def sandRestoreOrder (lateCleanupOrRestoration : Bool) : Bool :=
  lateCleanupOrRestoration

def sandOverdueRemedy (lateCleanupOrRestoration deadlineExpired corrected : Bool) : Bool :=
  sandRestoreOrder lateCleanupOrRestoration && deadlineExpired && !corrected

def sandRestoreFine (lateCleanupOrRestoration deadlineExpired corrected : Bool) (cost fine : Nat) : Bool :=
  sandOverdueRemedy lateCleanupOrRestoration deadlineExpired corrected &&
    decide (2 * cost ≤ fine ∧ fine ≤ 3 * cost)

theorem no_overdue_remedy_before_deadline (late corrected : Bool) :
    sandOverdueRemedy late false corrected = false := by
  simp [sandOverdueRemedy]

example : sandRestoreFine true true false 100 200 = true := by decide
example : sandRestoreFine true true false 100 301 = false := by decide
example : sandRestoreFine true true true 100 200 = false := by decide
```

</details>

> 第三十九条　本条例所称采砂机具，包括挖掘机械、吊杆机械、分离机械等与采运砂石相关的机械和工具。

[第 39 条 · 采砂机具的范围 · 查看 Lean 形式化](信阳市河道采砂管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采砂机具的范围。以机械或工具的性质及其与采运砂石的关联为判断条件，挖掘机械、吊杆机械和分离机械属于列举类别。 -/
inductive SandEquipmentKind where
  | excavating | boom | separating | otherMachine | tool | neither

def isSandEquipment (kind : SandEquipmentKind) (relatedToExtractionOrTransport : Bool) : Bool :=
  match kind with
  | .neither => false
  | _ => relatedToExtractionOrTransport

theorem related_tool_is_sand_equipment : isSandEquipment .tool true = true := rfl

example : isSandEquipment .separating true = true := by decide
example : isSandEquipment .excavating false = false := by decide
example : isSandEquipment .neither true = false := by decide
```

</details>

### [信阳市红色资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9)

索引公布日 2021-08-30，施行日 2021-10-01。

> 第二条　本市行政区域内红色资源的认定、保护、管理、传承和利用，适用本条例。
> 本条例未作规定，有关法律、法规另有规定的，从其规定。

[第 2 条 · 地域及事项 · 查看 Lean 形式化](信阳市红色资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及事项。认定、保护、管理、传承和利用均受地域限制。 -/
inductive ResourceActivity where
  | identification | protection | management | transmission | use | other
def resourceOrdinanceApplies (inCity : Bool) (activity : ResourceActivity) : Bool :=
  inCity && (match activity with
  | .other => false
  | _ => true)
theorem localProtectionApplies : resourceOrdinanceApplies true .protection = true := rfl
example : resourceOrdinanceApplies true .transmission = true := rfl
example : resourceOrdinanceApplies false .management = false := rfl
```

</details>

> 第三条　本条例所称红色资源，是指本行政区域内在新民主主义革命时期，中国共产党团结带领各族人民进行革命活动所形成的具有历史意义、纪念意义、教育意义的旧址、遗址、遗迹、文献资料、实物和纪念设施及其所承载的革命精神：
> （一）重要机构、重要会议旧址；
> （二）重要人物故居、旧居、活动地；
> （三）重要事件、重要战斗的遗址、遗迹；
> （四）具有重要影响的烈士事迹发生地或者烈士陵园、墓地；
> （五）其他反映革命历史、革命精神的场所、史迹、重要文献资料和代表性实物，以及纪念碑等纪念建（构）筑物。

[第 3 条 · 地域、时期、历史意义和列举形态 · 查看 Lean 形式化](信阳市红色资源保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域、时期、历史意义和列举形态。将形成背景、价值和列举形态作为定性条件。 -/
inductive ResourceForm where
  | meetingSite | personSite | eventSite | martyrSite | historyMaterial | memorial | unrelated
def qualifiesAsRedResource (inCity correctPeriod formedThroughRelevantActivity meaningful : Bool)
    (form : ResourceForm) : Bool :=
  inCity && correctPeriod && formedThroughRelevantActivity && meaningful &&
    (match form with
     | .unrelated => false
     | _ => true)
theorem qualifyingMeetingSiteIsResource :
    qualifiesAsRedResource true true true true .meetingSite = true := rfl
example : qualifiesAsRedResource true true true true .memorial = true := rfl
example : qualifiesAsRedResource true false true true .personSite = false := rfl
```

</details>

> 第十二条　已经登记公布为文物保护单位或者文物的红色资源直接列入保护名录。

[第 12 条 · 文物登记公布后的直接列入 · 查看 Lean 形式化](信阳市红色资源保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文物登记公布后的直接列入。红色资源已经登记公布为文物或文物保护单位时直接列入。 -/
def directlyListed (redResource registeredCulturalRelic registeredProtectionUnit : Bool) : Bool :=
  redResource && (registeredCulturalRelic || registeredProtectionUnit)
theorem registeredUnitEntersDirectly : directlyListed true false true = true := rfl
example : directlyListed true true false = true := rfl
example : directlyListed true false false = false := rfl
```

</details>

> 第十三条　任何单位或者个人认为有价值的红色资源应当列入保护名录的，可以向所在地的市、县（区）人民政府文化文物旅游主管部门提出申报建议，并提供相关依据。

[第 13 条 · 保护名录申报建议 · 查看 Lean 形式化](信阳市红色资源保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护名录申报建议。单位和个人均可以向所在地市或县区主管部门提交有相关依据的申报建议。 -/
inductive ListingRecipient where
  | localCityDepartment | localCountyDepartment | other
def supportedListingSuggestion (considersWorthy providesBasis : Bool)
    (recipient : ListingRecipient) : Bool :=
  considersWorthy && providesBasis &&
    (match recipient with
     | .other => false
     | _ => true)
theorem individualMaySuggestToCounty :
    supportedListingSuggestion true true .localCountyDepartment = true := rfl
example : supportedListingSuggestion true true .localCityDepartment = true := rfl
example : supportedListingSuggestion true false .localCountyDepartment = false := rfl
```

</details>

> 第十九条　在尚未登记公布为文物的不可移动红色资源保护范围内，禁止进行爆破、钻探、挖掘等作业或者其他工程建设。因特殊情况需要在保护范围内进行上述作业的，应当事先确定保护措施，保证不可移动红色资源的安全，开工前应当由所在地县（区）人民政府文化文物旅游主管部门组织专家进行风险评估和征求公众意见，并经本级人民政府批准，批准前应当征得市人民政府文化文物旅游主管部门的同意。
> 在尚未登记公布为文物的不可移动红色资源建设控制地带内进行工程建设的，不得破坏不可移动红色资源的历史风貌，工程规划设计方案应当经县（区）人民政府自然资源和规划主管部门批准，批准前应当征求同级文化文物旅游主管部门的意见，批准后由县（区）人民政府文化文物旅游主管部门报市人民政府文化文物旅游主管部门备案。

[第 19 条 · 建设控制地带审批与备案 · 查看 Lean 形式化](信阳市红色资源保护条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制地带审批与备案。对未登记公布为文物的不可移动红色资源，控制地带工程须保持历史风貌，履行征求意见、审批和市级备案程序。 -/
def controlZoneRequirementsMet
    (appearancePreserved consultedBeforeApproval planningApproval filedAfterApproval : Bool) : Bool :=
  appearancePreserved && consultedBeforeApproval && planningApproval && filedAfterApproval
theorem controlZoneProcedureComplete : controlZoneRequirementsMet true true true true = true := rfl
example : controlZoneRequirementsMet true false true true = false := rfl
example : controlZoneRequirementsMet true true true false = false := rfl
```

</details>

### [信阳市鲇鱼山水库饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第三条　鲇鱼山水库饮用水水源保护坚持科学规划、分级负责、预防为主、防治结合的原则；维护水体生态功能，防范外来物种入侵；实施水资源的合理开发和可持续利用。

[第 3 条 · 保护原则 · 查看 Lean 形式化](信阳市鲇鱼山水库饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护原则。保护方针同时要求科学规划、分级负责、预防为主和防治结合。 -/
def followsProtectionPrinciples
    (scientificPlanning tieredResponsibility preventionFirst preventionAndControl : Bool) : Bool :=
  scientificPlanning && tieredResponsibility && preventionFirst && preventionAndControl
theorem protectionPrinciplesTogether : followsProtectionPrinciples true true true true = true := rfl
example : followsProtectionPrinciples true false true true = false := rfl
example : followsProtectionPrinciples true true false true = false := rfl
```

</details>

> 第十条　一级保护区的水质应当达到国家规定的《地表水环境质量标准》的Ⅱ类标准以上；
> 二级保护区内的水质应当达到国家规定的《地表水环境质量标准》的Ⅲ类标准以上；
> 准保护区流入二级保护区的水质应当达到国家规定的《地表水环境质量标准》的Ⅲ类标准以上。

[第 10 条 · 三个适用场景的地表水类别 · 查看 Lean 形式化](信阳市鲇鱼山水库饮用水水源保护条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三个适用场景的地表水类别。水质类别序号越小标准越高，仅对有效类别Ⅰ至Ⅴ判定。 -/
inductive WaterLocation where
  | primary | secondary | inflowFromBuffer
def meetsWaterStandard (location : WaterLocation) (grade : Nat) : Bool :=
  decide (1 ≤ grade ∧ grade ≤ (match location with
    | .primary => 2
    | .secondary | .inflowFromBuffer => 3))
theorem gradeTwoMeetsPrimaryStandard : meetsWaterStandard .primary 2 = true := rfl
example : meetsWaterStandard .inflowFromBuffer 3 = true := rfl
example : meetsWaterStandard .primary 3 = false := rfl
example : meetsWaterStandard .secondary 4 = false := rfl
```

</details>

> 第三十八条　本条例所称的县，是指商城县。

[第 38 条 · 县的指代 · 查看 Lean 形式化](信阳市鲇鱼山水库饮用水水源保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县的指代。条例内所称县专指商城县。 -/
inductive CountyReference where
  | shangcheng | other
def isCountyDenotedByOrdinance : CountyReference → Bool
  | .shangcheng => true
  | .other => false
theorem countyTermDenotesShangcheng : isCountyDenotedByOrdinance .shangcheng = true := rfl
example : isCountyDenotedByOrdinance .shangcheng = true := rfl
example : isCountyDenotedByOrdinance .other = false := rfl
```

</details>

### [信阳市民宿发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af)

索引公布日 2025-10-23。

> 第二十九条　本条例自2026年1月1日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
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
| [信阳市住宅小区物业管理条例](原文/信阳市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f35f15fd08f8) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L130) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 周期办理](条文补录1201.lean#L39) · [第 8 条 · 义务](行为规范001.lean#L54) · [9](信阳市住宅小区物业管理条例.lean#L11) · [第 10 条 · 并列行为核对](条文补录2301.lean#L12) · [第 11 条 · 并列行为核对](条文补录2301.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L58) · [第 13 条 · 鼓励事项](条文补录1501.lean#L12) · [第 14 条 · 分项禁止](条文补录301.lean#L149) · [第 15 条 · 条件许可行为](条文补录901.lean#L38) · [第 16 条 · 期限余量](数值规则.lean#L24) · [第 17 条 · 义务](行为规范001.lean#L62) · [第 18 条 · 条件禁止](条文补录401.lean#L15) · [第 19 条 · 日数余量](条文补录001.lean#L76) · [第 20 条 · 日数余量](条文补录001.lean#L90) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 22 条 · 日数余量](条文补录001.lean#L104) · [第 23 条 · 并列两项任务](条文补录1101.lean#L26) · [第 24 条 · 并列四项任务](条文补录1101.lean#L39) · [第 25 条 · 政策表述与资格](条文补录1901.lean#L27) · [第 26 条 · 并列三项任务](条文补录1101.lean#L52) · [第 27 条 · 条件义务](条文补录401.lean#L28) · [第 28 条 · 义务](行为规范001.lean#L66) · [第 29 条 · 条件义务](条文补录401.lean#L41) · [第 30 条 · 条件义务](条文补录401.lean#L54) · [第 31 条 · 数量上限](条文补录101.lean#L24) · [第 32 条 · 及时办理](条文补录1201.lean#L52) · [第 33 条 · 并列义务](条文补录401.lean#L67) · [第 34 条 · 分句条件义务](条文补录601.lean#L14) · [第 35 条 · 义务](行为规范001.lean#L70) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 37 条 · 并列公开核对](条文补录2301.lean#L40) · [第 38 条 · 限期指令核对](条文补录2601.lean#L12) · [第 39 条 · 罚款区间](条文补录001.lean#L118) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 41 条 · 罚款区间](条文补录001.lean#L131) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 43 条 · 法律法规转致](条文补录1001.lean#L52) · [第 44 条 · 何时开始施行](条文补录001.lean#L144) |
| [信阳市停车场建设管理条例](原文/信阳市停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 工作措施与目标分列核对](条文补录14803.lean#L12) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 鼓励事项](条文补录1501.lean#L54) · [第 8 条 · 义务](行为规范001.lean#L124) · [第 9 条 · 义务](行为规范001.lean#L128) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 12 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 13 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 14 条 · 逐项权限核对](条文补录4301.lean#L12) · [第 15 条 · 层级履行核对](条文补录4701.lean#L28) · [第 16 条 · 义务](行为规范001.lean#L132) · [第 17 条 · 义务](行为规范001.lean#L136) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 20 条 · 周期办理](条文补录1201.lean#L78) · [21](信阳市停车场建设管理条例.lean#L11) · [第 22 条 · 鼓励事项](条文补录1501.lean#L68) · [第 23 条 · 可选行为记录](条文补录9901.lean#L12) · [第 24 条 · 期限余量](数值规则.lean#L51) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 26 条 · 政策表述与资格](条文补录1901.lean#L55) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 28 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 29 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 30 条 · 清单义务适用](条文补录2001.lean#L13) · [第 31 条 · 及时办理](条文补录1201.lean#L91) · [第 32 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [33](信阳市停车场建设管理条例.lean#L27) · [第 34 条 · 逐项权限核对](条文补录4301.lean#L28) · [第 35 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 36 条 · 会同办理](条文补录1201.lean#L104) · [第 37 条 · 义务](行为规范001.lean#L140) · [第 38 条 · 法律法规转致](条文补录1001.lean#L91) · [第 39 条 · 罚款区间](条文补录001.lean#L183) · [第 40 条 · 罚款区间](条文补录001.lean#L196) · [第 41 条 · 罚款区间](条文补录001.lean#L209) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 43 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 44 条 · 何时开始施行](条文补录001.lean#L222) |
| [信阳市城乡社区治理促进条例](原文/信阳市城乡社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L228) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 义务](行为规范001.lean#L147) · [第 8 条 · 鼓励事项](条文补录1501.lean#L124) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L39) · [第 11 条 · 加强工作](条文补录1701.lean#L64) · [第 12 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 14 条 · 并列三项任务](条文补录1101.lean#L104) · [第 15 条 · 并列五项任务](条文补录1101.lean#L117) · [16](信阳市城乡社区治理促进条例.lean#L11) · [第 17 条 · 并列两项任务](条文补录1101.lean#L130) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 19 条 · 村居委员会职责](条文补录701.lean#L40) · [第 20 条 · 鼓励事项](条文补录1501.lean#L152) · [第 21 条 · 并列六项任务](条文补录1101.lean#L143) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 23 条 · 并列五项任务](条文补录1101.lean#L156) · [第 24 条 · 层级履行核对](条文补录4701.lean#L43) · [第 25 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 26 条 · 层级履行核对](条文补录4701.lean#L58) · [第 27 条 · 并列三项任务](条文补录1101.lean#L169) · [第 28 条 · 并列两项任务](条文补录1101.lean#L182) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 30 条 · 义务](行为规范001.lean#L151) · [第 31 条 · 并列五项任务](条文补录1101.lean#L195) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 33 条 · 村居委员会职责](条文补录701.lean#L53) · [第 34 条 · 并列四项任务](条文补录1101.lean#L208) · [第 35 条 · 村居委员会职责](条文补录701.lean#L66) · [第 36 条 · 指导职责核对](条文补录2801.lean#L52) · [第 37 条 · 并列三项任务](条文补录1101.lean#L221) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 39 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 41 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 42 条 · 加强工作](条文补录1701.lean#L77) · [第 43 条 · 法律法规转致](条文补录1001.lean#L143) · [第 44 条 · 同版引条前件](条文补录10201.lean#L12) · [第 45 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 47 条 · 何时开始施行](条文补录001.lean#L235) |
| [信阳市城市市容和环境卫生管理条例](原文/信阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 并列四项任务](条文补录1101.lean#L234) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 7 条 · 义务](行为规范001.lean#L158) · [8](信阳市城市市容和环境卫生管理条例.lean#L11) · [第 9 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 10 条 · 分句条件义务](条文补录601.lean#L40) · [第 11 条 · 会同分工核对](条文补录4401.lean#L12) · [第 12 条 · 办理管理主体](条文补录2201.lean#L12) · [第 13 条 · 决定审批主体](条文补录2201.lean#L25) · [14](信阳市城市市容和环境卫生管理条例.lean#L22) · [第 15 条 · 层级履行核对](条文补录4701.lean#L73) · [第 16 条 · 标准规范核对](条文补录1401.lean#L39) · [第 17 条 · 并列行为核对](条文补录2301.lean#L54) · [第 18 条 · 阶段义务](条文补录501.lean#L41) · [第 19 条 · 禁止](行为规范001.lean#L162) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 21 条 · 禁止行为](条文补录001.lean#L248) · [第 22 条 · 条件义务](条文补录401.lean#L106) · [第 23 条 · 义务](行为规范001.lean#L166) · [第 24 条 · 层级履行核对](条文补录4701.lean#L88) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 26 条 · 禁止](行为规范001.lean#L170) · [第 27 条 · 两项禁止](条文补录601.lean#L53) · [第 28 条 · 禁止行为](条文补录001.lean#L266) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 30 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 31 条 · 普遍义务](条文补录701.lean#L79) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 33 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 34 条 · 并列行为核对](条文补录2301.lean#L68) · [第 35 条 · 标准规范核对](条文补录1401.lean#L52) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 37 条 · 法律法规转致](条文补录1001.lean#L169) · [第 38 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 39 条 · 罚款区间](条文补录001.lean#L285) · [第 40 条 · 任一情形](条文补录001.lean#L299) · [第 41 条 · 罚款区间](数值规则.lean#L64) · [第 42 条 · 罚款区间](条文补录001.lean#L316) · [第 43 条 · 罚款区间](条文补录001.lean#L329) · [第 44 条 · 罚款区间](条文补录001.lean#L342) · [第 45 条 · 罚款区间](条文补录001.lean#L355) · [第 46 条 · 罚款上限](条文补录101.lean#L48) · [第 47 条 · 罚款区间](条文补录001.lean#L368) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 50 条 · 何时开始施行](条文补录14201.lean#L28) |
| [信阳市城市道路交通安全设施管理条例](原文/信阳市城市道路交通安全设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](信阳市城市道路交通安全设施管理条例.lean#L52) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 7 条 · 鼓励事项](条文补录1501.lean#L166) · [第 8 条 · 义务](行为规范001.lean#L203) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 10 条 · 阶段义务](条文补录501.lean#L54) · [11](信阳市城市道路交通安全设施管理条例.lean#L11) · [第 12 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 13 条 · 分句条件义务](条文补录601.lean#L118) · [14](信阳市城市道路交通安全设施管理条例.lean#L26) · [第 15 条 · 条件义务](条文补录401.lean#L171) · [第 16 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 17 条 · 禁止行为](条文补录001.lean#L494) · [第 18 条 · 及时办理](条文补录1201.lean#L169) · [第 19 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 20 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 21 条 · 禁止](行为规范001.lean#L207) · [第 22 条 · 罚款区间](数值规则.lean#L103) · [第 23 条 · 罚款区间](条文补录001.lean#L513) · [第 24 条 · 罚款区间](条文补录001.lean#L526) · [第 25 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 26 条 · 罚款区间](条文补录001.lean#L539) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 28 条 · 法律法规转致](条文补录1001.lean#L247) · [第 29 条 · 何时开始施行](条文补录001.lean#L553) |
| [信阳市大气污染防治条例](原文/信阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e75d2b556a3) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 公示公开要求](条文补录2401.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L214) · [第 8 条 · 义务](行为规范001.lean#L218) · [第 9 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 11 条 · 提前量](条文补录101.lean#L121) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 13 条 · 义务](行为规范001.lean#L222) · [第 14 条 · 会同办理](条文补录1201.lean#L182) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 18 条 · 条件禁止](条文补录401.lean#L184) · [第 19 条 · 限定方式与履行义务](条文补录13801.lean#L11) · [第 20 条 · 依规办理核对](条文补录3801.lean#L54) · [第 21 条 · 完整前件与应办分支](条文补录14801.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L226) · [第 23 条 · 层级权限核对](条文补录4701.lean#L118) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 25 条 · 并列两项任务](条文补录1101.lean#L260) · [第 26 条 · 制定文件](条文补录1601.lean#L129) · [第 27 条 · 加强工作](条文补录1701.lean#L129) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 31 条 · 适用语境与履行义务](条文补录14804.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L230) · [第 33 条 · 法律法规转致](条文补录1001.lean#L260) · [第 34 条 · 罚款区间](数值规则.lean#L116) · [第 35 条 · 罚款区间](条文补录001.lean#L566) · [第 36 条 · 罚款区间](条文补录001.lean#L580) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L273) · [38](信阳市大气污染防治条例.lean#L11) · [第 39 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 40 条 · 何时开始施行](条文补录14401.lean#L28) |
| [信阳市政务服务条例](原文/信阳市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594d384dd2c9a) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 7 条 · 义务](行为规范001.lean#L237) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L241) · [第 10 条 · 义务](行为规范001.lean#L245) · [第 11 条 · 层级履行核对](条文补录4701.lean#L133) · [第 12 条 · 义务](行为规范001.lean#L249) · [第 13 条 · 可选行为记录](条文补录9901.lean#L31) · [14](信阳市政务服务条例.lean#L11) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 16 条 · 义务](行为规范001.lean#L253) · [第 17 条 · 条件义务](条文补录401.lean#L197) · [第 18 条 · 会同办理](条文补录1201.lean#L195) · [第 19 条 · 义务](行为规范001.lean#L257) · [第 20 条 · 义务](行为规范001.lean#L261) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 22 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 24 条 · 义务](行为规范001.lean#L265) · [第 25 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L28) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 27 条 · 义务](行为规范001.lean#L269) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [30](信阳市政务服务条例.lean#L26) · [第 31 条 · 两项禁止](条文补录601.lean#L131) · [第 32 条 · 层级履行核对](条文补录4701.lean#L148) · [第 33 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 34 条 · 义务](行为规范001.lean#L273) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 37 条 · 期限余量](数值规则.lean#L130) · [第 38 条 · 义务](行为规范001.lean#L277) · [第 39 条 · 法律法规转致](条文补录1001.lean#L286) · [第 40 条 · 可选行为记录](条文补录9901.lean#L50) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 42 条 · 何时开始施行](条文补录001.lean#L594) |
| [信阳市文明行为促进条例](原文/信阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 6 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 7 条 · 村居委员会职责](条文补录701.lean#L92) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 14 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [15](信阳市文明行为促进条例.lean#L11) · [第 16 条 · 禁止行为](条文补录001.lean#L607) · [第 17 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L209) · [19](信阳市文明行为促进条例.lean#L57) · [20](信阳市文明行为促进条例.lean#L88) · [第 21 条 · 鼓励事项](条文补录1501.lean#L180) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 25 条 · 并列两项任务](条文补录1101.lean#L273) · [第 26 条 · 鼓励事项](条文补录1501.lean#L194) · [第 27 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 28 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 30 条 · 加强工作](条文补录1701.lean#L142) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 32 条 · 义务](行为规范001.lean#L284) · [33](信阳市文明行为促进条例.lean#L31) · [第 34 条 · 法律法规转致](条文补录1001.lean#L299) · [第 35 条 · 罚款区间](数值规则.lean#L145) · [第 36 条 · 罚款区间](条文补录001.lean#L625) · [第 37 条 · 罚款区间](条文补录001.lean#L638) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 39 条 · 何时开始施行](条文补录14201.lean#L42) |
| [信阳市河道采砂管理条例](原文/信阳市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L286) · [第 3 条 · 禁止事项正反记录核对](条文补录9701.lean#L72) · [第 4 条 · 并列原则核对](条文补录1401.lean#L104) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 6 条 · 职责分工事项](条文补录801.lean#L191) · [第 7 条 · 两项禁止](条文补录601.lean#L157) · [第 8 条 · 并列两项任务](条文补录1101.lean#L286) · [第 9 条 · 条件义务](条文补录401.lean#L236) · [第 10 条 · 分句条件义务](条文补录601.lean#L170) · [第 11 条 · 分项义务](条文补录301.lean#L304) · [12](信阳市河道采砂管理条例.lean#L11) · [13](信阳市河道采砂管理条例.lean#L32) · [第 14 条 · 日数余量](条文补录001.lean#L651) · [第 15 条 · 分项义务](条文补录301.lean#L329) · [第 16 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 19 条 · 期限余量](数值规则.lean#L158) · [第 20 条 · 工作日数余量](条文补录001.lean#L666) · [第 21 条 · 数量上限](条文补录101.lean#L144) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 23 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [第 24 条 · 禁止行为](条文补录001.lean#L679) · [第 25 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L12) · [第 26 条 · 及时办理](条文补录1201.lean#L221) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 28 条 · 日数余量](条文补录001.lean#L697) · [第 29 条 · 逐项可选行为核对](条文补录7901.lean#L48) · [第 30 条 · 法律法规转致](条文补录1001.lean#L351) · [第 31 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 32 条 · 罚款区间](条文补录001.lean#L710) · [第 33 条 · 罚款区间](条文补录001.lean#L723) · [第 34 条 · 罚款区间](条文补录001.lean#L736) · [第 35 条 · 责令事项核对](条文补录2601.lean#L26) · [第 36 条 · 罚款区间](条文补录001.lean#L749) · [第 37 条 · 罚款区间](条文补录001.lean#L762) · [38](信阳市河道采砂管理条例.lean#L50) · [39](信阳市河道采砂管理条例.lean#L73) · [第 40 条 · 何时开始施行](条文补录001.lean#L775) |
| [信阳市红色资源保护条例](原文/信阳市红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bf35433017bf6ddf9c304b9) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [2](信阳市红色资源保护条例.lean#L11) · [3](信阳市红色资源保护条例.lean#L27) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 加强工作](条文补录1701.lean#L155) · [第 8 条 · 禁止](行为规范001.lean#L306) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 10 条 · 周期办理](条文补录1201.lean#L247) · [第 11 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [12](信阳市红色资源保护条例.lean#L50) · [13](信阳市红色资源保护条例.lean#L61) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 15 条 · 阶段义务](条文补录501.lean#L67) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 17 条 · 明确事项核对](条文补录3001.lean#L25) · [第 18 条 · 分项禁止](条文补录301.lean#L353) · [19](信阳市红色资源保护条例.lean#L79) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 23 条 · 触发事实下的义务记录](条文补录12301.lean#L47) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 25 条 · 主体许可行为](条文补录901.lean#L77) · [第 26 条 · 工作日数余量](条文补录001.lean#L788) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 28 条 · 鼓励事项](条文补录1501.lean#L236) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 31 条 · 鼓励事项](条文补录1501.lean#L250) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 33 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 35 条 · 法律法规转致](条文补录1001.lean#L364) · [第 36 条 · 罚款区间](数值规则.lean#L172) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 38 条 · 何时开始施行](条文补录001.lean#L803) |
| [信阳市鲇鱼山水库饮用水水源保护条例](原文/信阳市鲇鱼山水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [3](信阳市鲇鱼山水库饮用水水源保护条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L168) · [第 5 条 · 村居委员会职责](条文补录701.lean#L131) · [第 6 条 · 义务](行为规范001.lean#L313) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L317) · [10](信阳市鲇鱼山水库饮用水水源保护条例.lean#L23) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 13 条 · 禁止行为](条文补录001.lean#L816) · [第 14 条 · 禁止行为](条文补录001.lean#L838) · [第 15 条 · 禁止行为](条文补录001.lean#L860) · [第 16 条 · 并列行为核对](条文补录2301.lean#L82) · [第 17 条 · 层级履行核对](条文补录4701.lean#L178) · [第 18 条 · 周期办理](条文补录1201.lean#L273) · [第 19 条 · 条件义务](条文补录401.lean#L249) · [第 20 条 · 分项义务](条文补录301.lean#L371) · [第 21 条 · 组织职责核对](条文补录2801.lean#L104) · [第 22 条 · 法律法规转致](条文补录1001.lean#L390) · [第 23 条 · 罚款区间](条文补录001.lean#L879) · [第 24 条 · 责令事项核对](条文补录2601.lean#L40) · [第 25 条 · 罚款区间](条文补录001.lean#L892) · [第 26 条 · 罚款区间](条文补录001.lean#L905) · [第 27 条 · 罚款区间](条文补录001.lean#L918) · [第 28 条 · 罚款区间](条文补录001.lean#L931) · [第 29 条 · 罚款区间](条文补录001.lean#L944) · [第 30 条 · 罚款区间](条文补录001.lean#L957) · [第 31 条 · 罚款区间](条文补录001.lean#L970) · [第 32 条 · 罚款区间](条文补录001.lean#L983) · [第 33 条 · 罚款区间](数值规则.lean#L185) · [第 34 条 · 罚款区间](条文补录001.lean#L996) · [第 35 条 · 罚款区间](条文补录001.lean#L1009) · [第 36 条 · 罚款区间](条文补录001.lean#L1022) · [第 37 条 · 任一情形](条文补录001.lean#L1035) · [38](信阳市鲇鱼山水库饮用水水源保护条例.lean#L41) · [第 39 条 · 何时开始施行](条文补录14201.lean#L56) |
| [信阳市传统村落保护条例](原文/信阳市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L32) · [第 7 条 · 分项义务](条文补录301.lean#L52) · [第 8 条 · 组织开展活动](条文补录1701.lean#L12) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 义务](行为规范001.lean#L23) · [第 13 条 · 义务](行为规范001.lean#L27) · [第 14 条 · 分项义务](条文补录301.lean#L72) · [第 15 条 · 数量下限](条文补录101.lean#L13) · [第 16 条 · 期限余量](数值规则.lean#L11) · [第 17 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 18 条 · 义务](行为规范001.lean#L31) · [第 19 条 · 规划方案核对](条文补录1401.lean#L13) · [第 20 条 · 禁止行为](条文补录001.lean#L14) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 22 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 23 条 · 分项义务](条文补录301.lean#L95) · [第 24 条 · 分项义务](条文补录301.lean#L112) · [第 25 条 · 义务](行为规范001.lean#L35) · [第 26 条 · 并列两项任务](条文补录1101.lean#L13) · [第 27 条 · 主体许可行为](条文补录901.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L39) · [第 29 条 · 条件许可行为](条文补录901.lean#L25) · [第 30 条 · 可选事项明示除外核对](条文补录8601.lean#L11) · [第 31 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 32 条 · 转引依据与办理记录](条文补录14802.lean#L10) · [第 33 条 · 义务](行为规范001.lean#L43) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 35 条 · 义务](行为规范001.lean#L47) · [第 36 条 · 逐年办理](条文补录1201.lean#L13) · [第 37 条 · 法律法规转致](条文补录1001.lean#L13) · [第 38 条 · 罚款区间](条文补录001.lean#L31) · [第 39 条 · 及时办理](条文补录1201.lean#L26) · [第 40 条 · 罚款区间](条文补录001.lean#L44) · [第 41 条 · 任一情形](条文补录001.lean#L61) · [第 42 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 43 条 · 何时开始施行](条文补录14401.lean#L14) |
| [信阳市信阳毛尖茶保护条例](原文/信阳市信阳毛尖茶保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb1b798e4534c) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L77) · [第 8 条 · 义务](行为规范001.lean#L81) · [第 9 条 · 并列两项任务](条文补录1101.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L85) · [第 11 条 · 批准或同意等前提](条文补录501.lean#L28) · [第 12 条 · 义务](行为规范001.lean#L89) · [第 13 条 · 义务](行为规范001.lean#L93) · [第 14 条 · 条件义务](条文补录401.lean#L80) · [第 15 条 · 数量下限](条文补录101.lean#L37) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 17 条 · 分项禁止](条文补录301.lean#L172) · [第 18 条 · 义务](行为规范001.lean#L97) · [第 19 条 · 义务](行为规范001.lean#L101) · [第 20 条 · 义务](行为规范001.lean#L105) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L109) · [第 23 条 · 鼓励事项](条文补录1501.lean#L40) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 25 条 · 加强工作](条文补录1701.lean#L38) · [第 26 条 · 直接负责事项](条文补录801.lean#L41) · [第 27 条 · 义务](行为规范001.lean#L113) · [第 28 条 · 义务](行为规范001.lean#L117) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 30 条 · 层级履行核对](条文补录4701.lean#L13) · [第 31 条 · 两项禁止](条文补录601.lean#L27) · [第 32 条 · 法律法规转致](条文补录1001.lean#L65) · [第 33 条 · 罚款区间](数值规则.lean#L38) · [第 34 条 · 罚款区间](条文补录001.lean#L157) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 36 条 · 何时开始施行](条文补录001.lean#L170) |
| [信阳市城乡人居环境综合治理条例](原文/信阳市城乡人居环境综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L190) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 并列三项任务](条文补录1101.lean#L78) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 8 条 · 并列两项任务](条文补录1101.lean#L91) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 12 条 · 分项义务](条文补录301.lean#L208) · [第 13 条 · 义务](行为规范001.lean#L12) · [第 14 条 · 周期办理](条文补录1201.lean#L117) · [第 15 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 17 条 · 政策表述与资格](条文补录1901.lean#L97) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 20 条 · 并列义务](条文补录401.lean#L93) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 23 条 · 普遍禁止](条文补录701.lean#L27) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 28 条 · 鼓励事项](条文补录1501.lean#L82) · [第 29 条 · 标准规范核对](条文补录1401.lean#L26) · [第 30 条 · 鼓励事项](条文补录1501.lean#L96) · [第 31 条 · 支持事项](条文补录1501.lean#L110) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 33 条 · 义务](行为规范001.lean#L16) · [第 34 条 · 法律法规转致](条文补录1001.lean#L117) · [第 35 条 · 条件许可行为](条文补录901.lean#L51) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 37 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 38 条 · 何时开始施行](条文补录14201.lean#L14) |
| [信阳市城市排水管理条例](原文/信阳市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d90301838353ab32599f) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 会同办理](条文补录1201.lean#L143) · [第 7 条 · 规划方案核对](条文补录1401.lean#L65) · [第 8 条 · 明确事项核对](条文补录3001.lean#L12) · [第 9 条 · 分句条件义务](条文补录601.lean#L66) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 13 条 · 编制文件](条文补录1601.lean#L103) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 16 条 · 义务](行为规范001.lean#L177) · [第 17 条 · 另有约定例外核对](条文补录8001.lean#L11) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 19 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 20 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 21 条 · 义务](行为规范001.lean#L181) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 23 条 · 并列两项任务](条文补录1101.lean#L247) · [第 24 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 26 条 · 分项义务](条文补录301.lean#L246) · [第 27 条 · 条件义务](条文补录401.lean#L119) · [第 28 条 · 禁止行为](条文补录001.lean#L382) · [第 29 条 · 法律法规转致](条文补录1001.lean#L195) · [第 30 条 · 罚款区间](数值规则.lean#L77) · [第 31 条 · 罚款区间](条文补录001.lean#L401) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 33 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 34 条 · 何时开始施行](条文补录001.lean#L414) |
| [信阳市城市绿化条例](原文/信阳市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba0f8ab30e9) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 7 条 · 条件许可行为](条文补录901.lean#L64) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 9 条 · 层级履行核对](条文补录4701.lean#L103) · [第 10 条 · 分句条件义务](条文补录601.lean#L79) · [第 11 条 · 义务](行为规范001.lean#L188) · [第 12 条 · 比例下限](条文补录101.lean#L59) · [第 13 条 · 数量下限](条文补录101.lean#L75) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L132) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 18 条 · 义务](行为规范001.lean#L192) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 20 条 · 条件义务](条文补录401.lean#L145) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 23 条 · 条件义务](条文补录401.lean#L158) · [第 24 条 · 分项义务](条文补录301.lean#L265) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 26 条 · 日数余量](条文补录001.lean#L427) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 28 条 · 数量下限](条文补录101.lean#L92) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 30 条 · 禁止行为](条文补录001.lean#L443) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 32 条 · 义务](行为规范001.lean#L196) · [第 33 条 · 法律法规转致](条文补录1001.lean#L221) · [第 34 条 · 罚款区间](数值规则.lean#L90) · [第 35 条 · 倍数罚款](条文补录101.lean#L107) · [第 36 条 · 罚款区间](条文补录001.lean#L465) · [第 37 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 38 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 39 条 · 何时开始施行](条文补录001.lean#L481) |
| [信阳市民宿发展促进条例](原文/信阳市民宿发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 义务](行为规范001.lean#L291) · [第 8 条 · 鼓励事项](条文补录1501.lean#L208) · [第 9 条 · 鼓励事项](条文补录1501.lean#L222) · [第 10 条 · 条件义务](条文补录401.lean#L210) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 12 条 · 会同办理](条文补录1201.lean#L208) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 14 条 · 层级履行核对](条文补录4701.lean#L163) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 18 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 20 条 · 分句条件义务](条文补录601.lean#L144) · [第 21 条 · 数量下限](条文补录101.lean#L132) · [第 22 条 · 义务](行为规范001.lean#L295) · [第 23 条 · 条件义务](条文补录401.lean#L223) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 25 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L299) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 28 条 · 法律法规转致](条文补录1001.lean#L338) · [29](施行日期.lean#L1) |
