# 韶关市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **502 条**，0 件条数待核。已开始 14 件，含 463 条规则和 13 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [韶关市农村住房建设管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265)

索引公布日 2020-12-08，施行日 2021-03-01。

> 第六条　市人民政府可以依照省人民政府的决定，在实行综合行政执法的领域，将本条例规定的由县级行政执法部门行使的行政处罚权以及与之相关的行政检查权、行政强制措施权确定由符合条件的镇、民族乡人民政府和街道办事处行使。

[第 6 条 · 农村住房建设综合行政执法权限 · 查看 Lean 形式化](韶关市农村住房建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村住房建设综合行政执法权限。核查省政府决定、综合行政执法领域及承接机关资格。 -/
def delegationConditions (provincialDecision integratedEnforcement qualifiedRecipient : Bool) : Bool := provincialDecision && integratedEnforcement && qualifiedRecipient

theorem delegationConditions_rule (provincialDecision integratedEnforcement qualifiedRecipient : Bool) (h : delegationConditions provincialDecision integratedEnforcement qualifiedRecipient = true) :
    provincialDecision = true := by
  simp [delegationConditions, Bool.and_eq_true] at h
  exact h.1.1

example : delegationConditions true true true = true := by decide
example : delegationConditions false true true = false := by decide
```

</details>

> 第九条　任何组织或者个人对农村住房建设管理工作依法享有监督权利，对农村宅基地使用、住房建设中的违法行为有依法举报、投诉的权利。
> 县（市、区）、镇、民族乡人民政府应设立举报电话、信箱和网上举报平台等，受理农村宅基地使用、住房建设等违法行为的举报和投诉。

[第 9 条 · 举报投诉线索受理渠道 · 查看 Lean 形式化](韶关市农村住房建设管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报投诉线索受理渠道。县级、镇级和民族乡人民政府设置电话、信箱和网上举报平台。 -/
def housingComplaintChannels (telephone mailbox onlinePlatform : Bool) : Bool := telephone && mailbox && onlinePlatform

theorem housingComplaintChannels_rule (telephone mailbox onlinePlatform : Bool) (h : housingComplaintChannels telephone mailbox onlinePlatform = true) :
    telephone = true := by
  simp [housingComplaintChannels, Bool.and_eq_true] at h
  exact h.1.1

example : housingComplaintChannels true true true = true := by decide
example : housingComplaintChannels false true true = false := by decide
```

</details>

> 第十四条　城镇集中建设区外的农村村民一户一宅建设一般符合下列要求：
> （一）建筑层数不超过3层；
> （二）首层不高于4.5米，其余每层不高于3.5米；
> （三）建筑总面积不超过300平方米。

[第 14 条 · 城镇集中建设区外一户一宅的一般指标 · 查看 Lean 形式化](韶关市农村住房建设管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇集中建设区外一户一宅的一般指标。层数至多三层，首层至多四点五米，其他任何一层至多三点五米，总面积至多三百平方米。高度参数按分米计，其他楼层输入其最高值，无其他楼层时取零。 -/
def housingGeneralLimits (floors firstHeight highestOtherHeight area : Nat) : Bool :=
  decide (floors ≤ 3 ∧ firstHeight ≤ 45 ∧ highestOtherHeight ≤ 35 ∧ area ≤ 300)

theorem housing_limits_imply_floor_cap (floors firstHeight highestOtherHeight area : Nat)
    (h : housingGeneralLimits floors firstHeight highestOtherHeight area = true) :
    floors ≤ 3 := (of_decide_eq_true h).1

example : housingGeneralLimits 3 45 35 300 = true := by decide
example : housingGeneralLimits 3 45 36 300 = false := by decide
```

</details>

> 第三十二条　县（市、区）、镇、民族乡人民政府应当建立巡查机制，加强对农村用地建房动态巡查，及时查处宅基地使用和住房建设的违法行为。
> 法律责任

[第 32 条 · 动态巡查和查处 · 查看 Lean 形式化](韶关市农村住房建设管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 动态巡查和查处。通过建立巡查机制、开展动态巡查和及时查处核查相关职责。 -/
def housingInspectionDuties (systemEstablished ongoingInspection timelyEnforcement : Bool) : Bool := systemEstablished && ongoingInspection && timelyEnforcement

theorem housingInspectionDuties_rule (systemEstablished ongoingInspection timelyEnforcement : Bool) (h : housingInspectionDuties systemEstablished ongoingInspection timelyEnforcement = true) :
    systemEstablished = true := by
  simp [housingInspectionDuties, Bool.and_eq_true] at h
  exact h.1.1

example : housingInspectionDuties true true true = true := by decide
example : housingInspectionDuties true true false = false := by decide
```

</details>

### [韶关市农村消防条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808)

索引公布日 2025-03-28，施行日 2025-05-01。

> 第二条　本条例适用于本市行政区域内的农村消防设施建设、消防组织、灭火救援和监督管理等工作。
> 本条例所称农村消防是指城镇开发边界以外农村居民居住、文化娱乐、生产经营等场所的消防。

[第 2 条 · 适用地域 · 查看 Lean 形式化](韶关市农村消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用地域。本市行政区域内且位于城镇开发边界外的农村场所才通过地域筛选。 -/
def ruralFireTerritory (inCity beyondUrbanBoundary : Bool) : Bool := inCity && beyondUrbanBoundary

theorem ruralFireTerritory_rule (inCity beyondUrbanBoundary : Bool) (h : ruralFireTerritory inCity beyondUrbanBoundary = true) :
    inCity = true := by
  simp [ruralFireTerritory, Bool.and_eq_true] at h
  exact h.1

example : ruralFireTerritory true true = true := by decide
example : ruralFireTerritory false true = false := by decide
```

</details>

> 第九条　任何单位和个人都有保护农村消防设施、报告火警、制止和举报危害消防安全行为、配合火灾事故调查的义务。
> 任何单位和成年人都有参加有组织的农村灭火工作的义务。

[第 9 条 · 事故调查与举报义务 · 查看 Lean 形式化](韶关市农村消防条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 事故调查与举报义务。选择保护设施、报告火警、举报危害行为和配合调查作为履行检查项目。 -/
def incidentReportingDuties (protectFacilities reportAlarm reportMisconduct cooperateInvestigation : Bool) : Bool := protectFacilities && reportAlarm && reportMisconduct && cooperateInvestigation

theorem incidentReportingDuties_rule (protectFacilities reportAlarm reportMisconduct cooperateInvestigation : Bool) (h : incidentReportingDuties protectFacilities reportAlarm reportMisconduct cooperateInvestigation = true) :
    protectFacilities = true := by
  simp [incidentReportingDuties, Bool.and_eq_true] at h
  exact h.1.1.1

example : incidentReportingDuties true true true true = true := by decide
example : incidentReportingDuties false true true true = false := by decide
```

</details>

> 第十八条　民宿、农家乐经营者应当按照消防管理规范为经营场所配备消防设备设施，并履行下列义务：
> （一）确定消防安全管理人；
> （二）建立消防安全管理制度；
> （三）制定消防应急预案，并定期开展演练；
> （四）开展日常消防安全检查。

[第 18 条 · 民宿和农家乐的内部管理 · 查看 Lean 形式化](韶关市农村消防条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民宿和农家乐的内部管理。以确定管理人和建立管理制度核查内部管理义务。 -/
def lodgingManagementDuties (managerAssigned systemEstablished : Bool) : Bool := managerAssigned && systemEstablished

theorem lodgingManagementDuties_rule (managerAssigned systemEstablished : Bool) (h : lodgingManagementDuties managerAssigned systemEstablished = true) :
    managerAssigned = true := by
  simp [lodgingManagementDuties, Bool.and_eq_true] at h
  exact h.1

example : lodgingManagementDuties true true = true := by decide
example : lodgingManagementDuties false true = false := by decide
```

</details>

> 第十九条　在农村从事燃油、造纸、木材加工、家具生产、服装加工、废品收购、仓储等生产经营者应当为经营场所配备消防设备设施，并履行下列义务：
> （一）确定消防安全管理人；
> （二）制定并落实消防安全操作规程；
> （三）建立消防安全管理制度；
> （四）制定消防应急预案，并定期开展演练；
> （五）开展日常消防安全检查。

[第 19 条 · 列举农村生产经营者的内部管理 · 查看 Lean 形式化](韶关市农村消防条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举农村生产经营者的内部管理。以确定管理人和建立管理制度核查内部管理义务。 -/
def ruralBusinessManagementDuties (managerAssigned systemEstablished : Bool) : Bool := managerAssigned && systemEstablished

theorem ruralBusinessManagementDuties_rule (managerAssigned systemEstablished : Bool) (h : ruralBusinessManagementDuties managerAssigned systemEstablished = true) :
    managerAssigned = true := by
  simp [ruralBusinessManagementDuties, Bool.and_eq_true] at h
  exact h.1

example : ruralBusinessManagementDuties true true = true := by decide
example : ruralBusinessManagementDuties true false = false := by decide
```

</details>

### [韶关市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37)

按索引 2024-09-30 公布版本，2024-09-30 施行。

> 第四十八条　常务委员会工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、县（市、区）人大常委会以及有关机关、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见。但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。

[第 48 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](韶关市制定地方性法规条例.lean#L13)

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

### [韶关市城市绿地管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1)

索引公布日 2024-02-04，施行日 2024-05-01。

> 第十条　建设工程项目依法应当安排配套绿化用地的，绿化用地面积占建设工程项目用地面积的比例，应当符合国家城市绿地建设标准。

[第 10 条 · 配套绿化用地比例要求 · 查看 Lean 形式化](韶关市城市绿地管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套绿化用地比例要求。依法应安排配套绿化用地的，实际用地比例须符合国家城市绿地建设标准。 -/
def meetsGreenLandRatioDuty (required ratioMeetsNationalStandard : Bool) : Bool :=
  !required || ratioMeetsNationalStandard

theorem requiredLandRatioFailsWithoutCompliance :
    meetsGreenLandRatioDuty true false = false := rfl

example : meetsGreenLandRatioDuty true true = true := rfl
example : meetsGreenLandRatioDuty false false = true := rfl
```

</details>

### [韶关市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a)

索引公布日 2021-03-23，施行日 2021-05-01。

> 第六条　市人民政府可以依照省人民政府的决定，在执行综合执法的领域，将本条例规定的有县级行政执法部门行使的行政处罚权以及与之相关的行政检查权、行政强制措施权确定由符合条件的镇、民族乡人民政府和街道办事处行使。

[第 6 条 · 建筑垃圾综合行政执法权限 · 查看 Lean 形式化](韶关市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾综合行政执法权限。核查省政府决定、综合行政执法领域及承接机关资格。 -/
def delegationConditions (provincialDecision integratedEnforcement qualifiedRecipient : Bool) : Bool := provincialDecision && integratedEnforcement && qualifiedRecipient

theorem delegationConditions_rule (provincialDecision integratedEnforcement qualifiedRecipient : Bool) (h : delegationConditions provincialDecision integratedEnforcement qualifiedRecipient = true) :
    provincialDecision = true := by
  simp [delegationConditions, Bool.and_eq_true] at h
  exact h.1.1

example : delegationConditions true true true = true := by decide
example : delegationConditions false true true = false := by decide
```

</details>

> 第十四条　因抢险、救灾等特殊情况需要紧急施工排放建筑垃圾的，组织施工的单位在险情、灾情消除后及时清运建筑垃圾，并在险情、灾情消除后二十四小时内将建筑垃圾处理情况以书面或者电子数据报告县（市、区）环境卫生行政主管部门。

[第 14 条 · 紧急施工排放建筑垃圾的报告 · 查看 Lean 形式化](韶关市建筑垃圾管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 紧急施工排放建筑垃圾的报告。以险情、灾情消除为起点，24小时内以书面或电子数据向县级环境卫生行政主管部门报告处理情况。 -/
def emergencyWasteReport (elapsedMinutes : Nat) (written electronic countySanitationAgency : Bool) : Bool :=
  decide (elapsedMinutes ≤ 1440) && (written || electronic) && countySanitationAgency

theorem emergency_report_within_day (elapsedMinutes : Nat) (written electronic countySanitationAgency : Bool)
    (h : emergencyWasteReport elapsedMinutes written electronic countySanitationAgency = true) :
    elapsedMinutes ≤ 1440 := by
  simp [emergencyWasteReport, Bool.and_eq_true] at h
  exact h.1.1

example : emergencyWasteReport 1440 false true true = true := by decide
example : emergencyWasteReport 1441 true false true = false := by decide
```

</details>

> 第十七条　建筑垃圾运输车辆在运输过程中应当遵守下列规定：
> 配备卫星定位装置，保持在线，按照规定的时间、线路运输；
> （二）保持车身清洁，车辆标识、号牌清晰，车轮不得带泥行驶；
> （三）全程密闭运输，不得沿途泄漏、遗撒；
> （四）法律法规规定的其他义务。

[第 17 条 · 运输车辆清洁和线路义务 · 查看 Lean 形式化](韶关市建筑垃圾管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输车辆清洁和线路义务。核查规定时间和线路、车辆清洁、标识号牌清晰以及车轮不带泥。 -/
def wasteTransportChecks (scheduledRoute cleanBody clearIdentifiers cleanWheels : Bool) : Bool := scheduledRoute && cleanBody && clearIdentifiers && cleanWheels

theorem wasteTransportChecks_rule (scheduledRoute cleanBody clearIdentifiers cleanWheels : Bool) (h : wasteTransportChecks scheduledRoute cleanBody clearIdentifiers cleanWheels = true) :
    scheduledRoute = true := by
  simp [wasteTransportChecks, Bool.and_eq_true] at h
  exact h.1.1.1

example : wasteTransportChecks true true true true = true := by decide
example : wasteTransportChecks true true true false = false := by decide
```

</details>

### [韶关市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10)

索引公布日 2020-08-04，施行日 2020-10-01。

> 第八条　文明行为促进是全社会的共同责任。任何组织或者个人应当结合自身实际，积极参与文明行为促进工作。
> 2.  文明行为规范

[第 8 条 · 组织和个人 · 查看 Lean 形式化](韶关市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织和个人。组织与个人均负参与义务，参与方式应结合自身实际。 -/
inductive Art8Participant where
  | organization | individual

def art8Complies (_ : Art8Participant) (participates fitsCircumstances : Bool) : Bool :=
  participates && fitsCircumstances

theorem organizationsAndIndividualsMustParticipate (actor : Art8Participant)
    (fitsCircumstances : Bool) : art8Complies actor false fitsCircumstances = false := by
  rfl

example : art8Complies .organization true true = true := by decide
example : art8Complies .individual true false = false := by decide
```

</details>

> 第十三条　公民应当爱护公共环境，自觉遵守下列文明行为规范：
> 1.  不大声喧哗、争吵、谩骂；
> （二）不采摘花草、践踏公共绿地、花圃等；
> （三）不占用公共场所，不损坏公用设施，不躺卧公共座椅；
> （四）不在办公楼道、电梯等公共场所内吸烟；
> （五）不违规摆设摊点、占道经营；
> （六）其他公共环境文明行为。

[第 13 条 · 公共环境文明行为中列明的五项 · 查看 Lean 形式化](韶关市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共环境文明行为中列明的五项。以不喧哗争吵谩骂、不破坏花草绿地、不侵占破坏公共设施及躺卧座椅、不在所列公共场所内吸烟、不违规设摊经营的分项判断作为输入。 -/
def art13Complies (avoidsDisturbance protectsGreenery respectsPublicSpace avoidsIndoorSmoking avoidsUnauthorizedVending : Bool) : Bool :=
  avoidsDisturbance && protectsGreenery && respectsPublicSpace && avoidsIndoorSmoking && avoidsUnauthorizedVending

theorem publicEnvironmentRequiresQuiet (avoidsDisturbance protectsGreenery respectsPublicSpace avoidsIndoorSmoking avoidsUnauthorizedVending : Bool)
    (h : art13Complies avoidsDisturbance protectsGreenery respectsPublicSpace avoidsIndoorSmoking avoidsUnauthorizedVending = true) : avoidsDisturbance = true := by
  simp only [art13Complies, Bool.and_eq_true] at h
  exact h.1.1.1.1

example : art13Complies true true true true true = true := by decide
example : art13Complies false true true true true = false := by decide
```

</details>

> 第十四条　公民应当维护公共卫生，自觉遵守下列文明行为规范：
> （一）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有呼吸道传染性疾病的外出时应当佩戴口罩；
> （二）文明如厕，维护公共厕所的清洁卫生；
> （三）遛狗时应当使用牵引绳，给犬只佩戴嘴套，主动避让行人，并即时清理其排泄物；
> （四）其他公共卫生文明行为。

[第 14 条 · 第三项遛犬规范 · 查看 Lean 形式化](韶关市文明行为促进条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项遛犬规范。遛犬应使用牵引绳、给犬只佩戴嘴套、主动避让行人并即时清理排泄物。 -/
def art14Complies (usesLeash usesMuzzle yieldsToPedestrians cleansUpImmediately : Bool) : Bool :=
  usesLeash && usesMuzzle && yieldsToPedestrians && cleansUpImmediately

theorem dogWalkingRequiresLeash (usesLeash usesMuzzle yieldsToPedestrians cleansUpImmediately : Bool)
    (h : art14Complies usesLeash usesMuzzle yieldsToPedestrians cleansUpImmediately = true) : usesLeash = true := by
  simp only [art14Complies, Bool.and_eq_true] at h
  exact h.1.1.1

example : art14Complies true true true true = true := by decide
example : art14Complies false true true true = false := by decide
```

</details>

### [韶关市烟花爆竹燃放安全管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8)

索引公布日 2018-12-10，施行日 2018-12-10。

> 第二条　本市行政区域内烟花爆竹的经营、运输、燃放等活动，适用本条例。
> 本市行政区域内禁止生产烟花爆竹。

[第 2 条 · 行政区域内经营、运输、燃放和生产 · 查看 Lean 形式化](韶关市烟花爆竹燃放安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政区域内经营、运输、燃放和生产。在本市地域内，经营、运输、燃放适用本条例，生产另受禁止。 -/
inductive Art2Activity where
  | trade | transport | discharge | manufacture

def art2Rule (inCity : Bool) (activity : Art2Activity) : Option Bool :=
  if inCity then
    match activity with
    | .manufacture => some false
    | .trade | .transport | .discharge => some true
  else none

theorem localManufactureIsProhibited :
    art2Rule true .manufacture = some false ∧
      art2Rule true .transport = some true := by decide

example : art2Rule true .trade = some true := by decide
example : art2Rule false .manufacture = none := by decide
```

</details>

> 第四条　市、县(市、区)人民政府应当定期组织公安、安全生产监督管理、质量监督检验、工商行政管理、邮政管理和交通运输等部门开展烟花爆竹安全监督检查，对烟花爆竹安全隐患进行排查处理，打击非法经营、储存、运输烟花爆竹的行为。烟花爆竹相关行业协会应当积极配合有关部门开展烟花爆竹安全监督检查。

[第 4 条 · 属地政府和行业协会的行政职责 · 查看 Lean 形式化](韶关市烟花爆竹燃放安全管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地政府和行业协会的行政职责。市、县级政府定期组织检查、排查处理隐患、查处列明的非法行为，相关行业协会配合检查。 -/
def art4Complies (periodicInspection addressesHazards addressesIllegalActivity associationCooperates : Bool) : Bool :=
  periodicInspection && addressesHazards && addressesIllegalActivity && associationCooperates

theorem oversightRequiresPeriodicInspection (periodicInspection addressesHazards addressesIllegalActivity associationCooperates : Bool)
    (h : art4Complies periodicInspection addressesHazards addressesIllegalActivity associationCooperates = true) : periodicInspection = true := by
  simp only [art4Complies, Bool.and_eq_true] at h
  exact h.1.1.1

example : art4Complies true true true true = true := by decide
example : art4Complies false true true true = false := by decide
```

</details>

> 第六条　安全生产监督管理部门应当建立烟花爆竹经营企业档案，公安部门应当建立烟花爆竹运输企业、运输车辆档案。

[第 6 条 · 两部门分别建档 · 查看 Lean 形式化](韶关市烟花爆竹燃放安全管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两部门分别建档。安全生产监督管理部门建立经营企业档案，公安部门建立运输企业与运输车辆档案。 -/
def art6Complies (businessRegister carrierRegister vehicleRegister : Bool) : Bool :=
  businessRegister && carrierRegister && vehicleRegister

theorem fireworksRegistersIncludeOperators (businessRegister carrierRegister vehicleRegister : Bool)
    (h : art6Complies businessRegister carrierRegister vehicleRegister = true) : businessRegister = true := by
  simp only [art6Complies, Bool.and_eq_true] at h
  exact h.1.1

example : art6Complies true true true = true := by decide
example : art6Complies false true true = false := by decide
```

</details>

### [韶关市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b)

索引公布日 2025-12-11，施行日 2026-05-01。

> 第十五条　燃气经营者应当履行下列燃气设施运营安全责任：
> （一）建设燃气应急储备设施，按要求储备燃气，定期对燃气储存设施、充装设备、燃气管道进行安全检查；
> （二）定期对用户的燃气计量装置、燃气管道及其附属设施、燃气器具的使用情况进行安全检查；
> （三）定期对本单位经营管理的燃气设施进行安全评估，并报燃气主管部门备案；
> （四）建立健全燃气设施运营档案；
> （五）法律法规规定的其他燃气设施安全保护责任。

[第 15 条 · 第三项规定的安全评估备案手续 · 查看 Lean 形式化](韶关市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项规定的安全评估备案手续。只刻画向燃气主管部门备案的程序要求。以评估报告已报送及报送机关为输入。 -/
def meetsAssessmentFilingDuty (reportSubmitted toGasAuthority : Bool) : Bool :=
  reportSubmitted && toGasAuthority

theorem filingFailsWithWrongRecipient :
    meetsAssessmentFilingDuty true false = false := rfl

example : meetsAssessmentFilingDuty true true = true := rfl
example : meetsAssessmentFilingDuty false true = false := rfl
```

</details>

### [韶关市皇岗山芙蓉山莲花山保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2)

索引公布日 2019-04-12，施行日 2019-07-01。

> 第二条　本条例适用于本市城区内皇岗山（含鸡公山）、芙蓉山、莲花山（含稔菇山）以及田心工区（以下简称"三山"）的保护、规划、利用和管理，以及在"三山"游览、休闲、科学考察和进行文化教育等活动。
> "三山"具体范围由市人民政府批准的"三山"保护规划确定。
> "三山"的四至边界线应当设置界标或者其他边界标识。

[第 2 条 · 保护规划和边界标识 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护规划和边界标识。由市政府批准的规划确定范围，并在四至边界线上设置界标或其他边界标识。 -/
def art2Complies (planApprovedByCity hasBoundaryMarkers : Bool) : Bool :=
  planApprovedByCity && hasBoundaryMarkers

theorem mountainBoundariesRequireApprovedPlan (planApprovedByCity hasBoundaryMarkers : Bool)
    (h : art2Complies planApprovedByCity hasBoundaryMarkers = true) : planApprovedByCity = true := by
  simp only [art2Complies, Bool.and_eq_true] at h
  exact h.1

example : art2Complies true true = true := by decide
example : art2Complies false true = false := by decide
```

</details>

> 第三条　"三山"的保护和利用应当遵循保护优先、科学规划、合理利用、统一管理、持续发展的原则。

[第 3 条 · 保护和利用的五项原则 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护和利用的五项原则。以是否符合保护优先、科学规划、合理利用、统一管理、持续发展为分项输入。 -/
def art3Complies (protectionPriority scientificPlanning reasonableUse unifiedManagement sustainability : Bool) : Bool :=
  protectionPriority && scientificPlanning && reasonableUse && unifiedManagement && sustainability

theorem mountainUseRequiresProtectionPriority (protectionPriority scientificPlanning reasonableUse unifiedManagement sustainability : Bool)
    (h : art3Complies protectionPriority scientificPlanning reasonableUse unifiedManagement sustainability = true) : protectionPriority = true := by
  simp only [art3Complies, Bool.and_eq_true] at h
  exact h.1.1.1.1

example : art3Complies true true true true true = true := by decide
example : art3Complies false true true true true = false := by decide
```

</details>

> 第四条　市人民政府应当秉持"林在城中、城在林中、融城于山、融[山于]{.mark}城、山城相融、山水相融"的建设理念，利用"三山"自然风景资源，建设可供公众游览、休闲、科学考察和进行文化教育等活动的城市森林公园。

[第 4 条 · 市政府设置城市森林公园 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府设置城市森林公园。以利用三山自然风景资源建园和向公众开放相关活动的情况为输入。 -/
def art4Complies (usesMountainScenery isUrbanForestPark supportsPublicVisits supportsLeisure supportsScientificVisits supportsCulturalEducation : Bool) : Bool :=
  usesMountainScenery && isUrbanForestPark && supportsPublicVisits && supportsLeisure && supportsScientificVisits && supportsCulturalEducation

theorem forestParkUsesMountainScenery (usesMountainScenery isUrbanForestPark supportsPublicVisits supportsLeisure supportsScientificVisits supportsCulturalEducation : Bool)
    (h : art4Complies usesMountainScenery isUrbanForestPark supportsPublicVisits supportsLeisure supportsScientificVisits supportsCulturalEducation = true) : usesMountainScenery = true := by
  simp only [art4Complies, Bool.and_eq_true] at h
  exact h.1.1.1.1.1

example : art4Complies true true true true true true = true := by decide
example : art4Complies false true true true true true = false := by decide
```

</details>

### [韶关市红色资源保护条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd)

索引公布日 2022-12-02，施行日 2023-05-01。

> 第三条　本条例所称红色资源是指中国共产党领导的新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设时期、中国特色社会主义新时代所形成的具有历史价值、教育意义、纪念意义的下列物质资源和精神资源：
> （一）重要机构、会议、事件、战役、战斗有关的旧址遗址；
> （二）重要人物和烈士的故居（旧居）、活动地、遗物、墓地；
> （三）烈士陵园、骨灰堂、英名墙和纪念堂馆、碑亭、塔祠、塑像、广场等设施；
> （四）重要著作、手稿、电文、报刊、录音、影像、文件、宣传品等文献资料；
> （五）其他需要保护的红色资源。

[第 3 条 · 红色资源的时期及价值条件 · 查看 Lean 形式化](韶关市红色资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色资源的时期及价值条件。以符合列举时期及具有历史价值、教育意义和纪念意义为检查条件。 -/
def redResourceCriteria (coveredPeriod historicalValue educationalMeaning commemorativeMeaning : Bool) : Bool := coveredPeriod && historicalValue && educationalMeaning && commemorativeMeaning

theorem redResourceCriteria_rule (coveredPeriod historicalValue educationalMeaning commemorativeMeaning : Bool) (h : redResourceCriteria coveredPeriod historicalValue educationalMeaning commemorativeMeaning = true) :
    coveredPeriod = true := by
  simp [redResourceCriteria, Bool.and_eq_true] at h
  exact h.1.1.1

example : redResourceCriteria true true true true = true := by decide
example : redResourceCriteria false true true true = false := by decide
```

</details>

> 第二十四条　按下列规定确定不可移动红色资源保护责任人：
> （一）国有红色资源，其使用人或者实际管理人为保护责任人；
> （二）非国有红色资源，其所有人为保护责任人，所有人、使用人、实际管理人另有约定的，从其约定；
> （三）所有人、使用人、实际管理人都不明确的红色资源，其所在地的镇（乡）人民政府或者街道办事处为保护责任人。

[第 24 条 · 不可移动红色资源的兜底责任人 · 查看 Lean 形式化](韶关市红色资源保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动红色资源的兜底责任人。所有人、使用人、实际管理人均不明确时由所在地镇乡政府或者街道办事处负责。 -/
def localAuthorityFallback (ownerKnown userKnown managerKnown : Bool) : Bool :=
  !(ownerKnown || userKnown || managerKnown)

theorem known_owner_excludes_fallback (userKnown managerKnown : Bool) :
    localAuthorityFallback true userKnown managerKnown = false := by
  rfl

example : localAuthorityFallback false false false = true := by decide
example : localAuthorityFallback false true false = false := by decide
```

</details>

> 第二十七条　列入保护名录的不可移动红色资源及其保护范围内禁止下列行为：
> 1.  擅自拆除、改（扩）建红色资源；
> 2.  违法进行建设工程或者爆破、钻探、挖掘等作业的；
> 3.  违法存储易燃、易爆、放射性、腐蚀性物资等；
> 4.  刻划、涂污、损坏红色资源；
> （五）擅自移动、涂改、损毁红色资源保护标志；
> （六）损坏红色资源保护性设施；
> （七）破坏红色资源风貌、有损红色资源氛围的经营、娱乐等活动；
> （八）法律法规禁止的其他行为。

[第 27 条 · 名录资源保护标志 · 查看 Lean 形式化](韶关市红色资源保护条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 名录资源保护标志。在本条适用范围内擅自移动、涂改或损毁保护标志属于所列禁止行为。 -/
def prohibitedMarkerInterference (inProtectedScope unauthorizedMarkerInterference : Bool) : Bool := inProtectedScope && unauthorizedMarkerInterference

theorem prohibitedMarkerInterference_rule (inProtectedScope unauthorizedMarkerInterference : Bool) (h : prohibitedMarkerInterference inProtectedScope unauthorizedMarkerInterference = true) :
    inProtectedScope = true := by
  simp [prohibitedMarkerInterference, Bool.and_eq_true] at h
  exact h.1

example : prohibitedMarkerInterference true true = true := by decide
example : prohibitedMarkerInterference false true = false := by decide
```

</details>

### [韶关市野外用火管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955)

索引公布日 2018-10-16，施行日 2019-01-01。

> 第四条　野外用火管理工作实行各级人民政府行政首长负责制。各级人民政府主要负责人是野外用火管理工作第一责任人，承担主要领导责任；分管负责人是主要责任人，承担直接领导责任。
> 各级人民政府应当建立健全森林防火责任追究制度，依法签订森林防火责任书，并将野外用火管理工作纳入目标管理考核范围。
> 县级以上人民政府应当建立跨区域、跨部门的森林防火联防机制，确定联防区域，制定联防制度和措施，实行信息共享，加强监督检查，共同做好森林防火工作，并将野外用火管理工作经费纳入财政预算。

[第 4 条 · 各级政府共通的责任管理义务 · 查看 Lean 形式化](韶关市野外用火管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级政府共通的责任管理义务。建立健全防火责任追究制度、依法签订防火责任书，并将野外用火管理纳入考核。 -/
def art4Complies (accountabilitySystem signedResponsibilityDocuments includedInAssessment : Bool) : Bool :=
  accountabilitySystem && signedResponsibilityDocuments && includedInAssessment

theorem fireAccountabilityRequiresSystem (accountabilitySystem signedResponsibilityDocuments includedInAssessment : Bool)
    (h : art4Complies accountabilitySystem signedResponsibilityDocuments includedInAssessment = true) : accountabilitySystem = true := by
  simp only [art4Complies, Bool.and_eq_true] at h
  exact h.1.1

example : art4Complies true true true = true := by decide
example : art4Complies false true true = false := by decide
```

</details>

> 第六条　乡镇人民政府、街道办事处应当加强野外用火的日常监督管理，按照森林防火责任规定，做好森林防火工作，指导、支持和帮助村民委员会、居民委员会开展群众性的消防工作。
> 村民委员会、居民委员会应当依法确定消防安全管理人，组织制定防火安全公约，进行防火安全检查。

[第 6 条 · 村民委员会、居民委员会的防火管理 · 查看 Lean 形式化](韶关市野外用火管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会、居民委员会的防火管理。依法确定管理人员，组织制定防火安全公约并进行防火安全检查。 -/
def art6Complies (appointedManager organizedSafetyConvention conductedSafetyInspections : Bool) : Bool :=
  appointedManager && organizedSafetyConvention && conductedSafetyInspections

theorem committeeFireSafetyRequiresManager (appointedManager organizedSafetyConvention conductedSafetyInspections : Bool)
    (h : art6Complies appointedManager organizedSafetyConvention conductedSafetyInspections = true) : appointedManager = true := by
  simp only [art6Complies, Bool.and_eq_true] at h
  exact h.1.1

example : art6Complies true true true = true := by decide
example : art6Complies false true true = false := by decide
```

</details>

> 第七条　森林、林木、林地的经营单位和个人，以及森林防火区内的工矿企业等相关单位，应当根据实际情况配备护林人员,负责其经营范围内的森林防火工作，承担森林防火责任。

[第 7 条 · 经营者及森林防火区内相关单位 · 查看 Lean 形式化](韶关市野外用火管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者及森林防火区内相关单位。森林、林木、林地经营者以及森林防火区内相关单位应按实际配备护林人员，并负责其经营范围内的森林防火。 -/
def art7Complies
    (forestOperator relatedUnitInZone adequateStaff carriesResponsibility : Bool) : Bool :=
  !(forestOperator || relatedUnitInZone) || (adequateStaff && carriesResponsibility)

theorem forestOperatorsRequireStaffing (relatedUnitInZone carriesResponsibility : Bool) :
    art7Complies true relatedUnitInZone false carriesResponsibility = false := by
  cases relatedUnitInZone <;> cases carriesResponsibility <;> decide

example : art7Complies false true true true = true := by decide
example : art7Complies false true true false = false := by decide
```

</details>

### [韶关市传统村落保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01)

索引公布日 2026-10-12。

> 第二十九条　本条例自2026年11月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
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
| [韶关市农村住房建设管理条例](原文/韶关市农村住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L32) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [6](韶关市农村住房建设管理条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L19) · [第 8 条 · 组织实施主体](条文补录2201.lean#L12) · [9](韶关市农村住房建设管理条例.lean#L26) · [第 10 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 11 条 · 并列义务](条文补录401.lean#L15) · [第 12 条 · 协调关系核对](条文补录2701.lean#L12) · [第 13 条 · 可选决策程序](条文补录3101.lean#L12) · [14](韶关市农村住房建设管理条例.lean#L42) · [第 15 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 16 条 · 无偿办理](条文补录1201.lean#L26) · [第 17 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 18 条 · 分句条件义务](条文补录601.lean#L27) · [第 19 条 · 条件禁止](条文补录401.lean#L28) · [第 20 条 · 并列两项任务](条文补录1101.lean#L39) · [第 21 条 · 任一情形](条文补录001.lean#L55) · [第 22 条 · 条件义务](条文补录401.lean#L41) · [第 23 条 · 阶段义务](条文补录501.lean#L15) · [第 24 条 · 条件许可行为](条文补录901.lean#L12) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 27 条 · 任一情形](条文补录001.lean#L76) · [第 28 条 · 制定文件](条文补录1601.lean#L12) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 30 条 · 并列原则核对](条文补录1401.lean#L13) · [第 31 条 · 禁止](行为规范001.lean#L23) · [32](韶关市农村住房建设管理条例.lean#L60) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 34 条 · 责令事项核对](条文补录2601.lean#L12) · [第 35 条 · 同版引款前件](条文补录10201.lean#L12) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 37 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 38 条 · 可选办理方式](条文补录3101.lean#L26) · [第 39 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 40 条 · 施行日](条文补录001.lean#L93) |
| [韶关市农村消防条例](原文/韶关市农村消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [2](韶关市农村消防条例.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 分项义务](条文补录301.lean#L48) · [第 5 条 · 分项义务](条文补录301.lean#L70) · [第 6 条 · 分项义务](条文补录301.lean#L90) · [第 7 条 · 分项义务](条文补录301.lean#L111) · [第 8 条 · 分项义务](条文补录301.lean#L131) · [9](韶关市农村消防条例.lean#L27) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 11 条 · 标准规范核对](条文补录1401.lean#L26) · [第 12 条 · 加强工作](条文补录1701.lean#L38) · [第 13 条 · 加强工作](条文补录1701.lean#L51) · [第 14 条 · 并列两项任务](条文补录1101.lean#L52) · [第 15 条 · 义务](行为规范001.lean#L30) · [第 16 条 · 规定要求核对](条文补录1401.lean#L39) · [第 17 条 · 分项义务](条文补录301.lean#L151) · [18](韶关市农村消防条例.lean#L43) · [19](韶关市农村消防条例.lean#L62) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 21 条 · 禁止行为](条文补录001.lean#L106) · [第 22 条 · 及时办理](条文补录1201.lean#L52) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 24 条 · 罚款区间](数值规则.lean#L11) · [第 25 条 · 罚款区间](条文补录001.lean#L124) · [第 26 条 · 施行日](条文补录001.lean#L138) |
| [韶关市制定地方性法规条例](原文/韶关市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 7 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 8 条 · 报告报送要求](条文补录2401.lean#L11) · [第 9 条 · 阶段义务](条文补录501.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L44) · [第 11 条 · 报告报送要求](条文补录2401.lean#L24) · [第 12 条 · 职责分工事项](条文补录801.lean#L71) · [第 13 条 · 制定编制主体](条文补录2201.lean#L38) · [第 14 条 · 义务](行为规范001.lean#L48) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 16 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 19 条 · 并列行为核对](条文补录2301.lean#L26) · [第 20 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L26) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 28 条 · 过半数](条文补录101.lean#L13) · [第 29 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 30 条 · 条件义务](条文补录401.lean#L54) · [第 31 条 · 并列行为核对](条文补录2301.lean#L40) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 34 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 37 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 38 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 39 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 40 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 41 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 42 条 · 派员职责核对](条文补录2801.lean#L52) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 44 条 · 阶段义务](条文补录501.lean#L41) · [第 45 条 · 听取职责核对](条文补录2801.lean#L65) · [第 46 条 · 报告报送要求](条文补录2401.lean#L37) · [第 47 条 · 报告报送要求](条文补录2401.lean#L50) · [48](韶关市制定地方性法规条例.lean#L13) · [第 49 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 50 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 51 条 · 过半数](条文补录101.lean#L26) · [第 52 条 · 可选决策程序](条文补录3101.lean#L96) · [第 53 条 · 可选决策程序](条文补录3101.lean#L110) · [第 54 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 55 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 56 条 · 日数余量](条文补录001.lean#L203) · [第 57 条 · 及时办理](条文补录1201.lean#L65) · [第 58 条 · 登记备案要求](条文补录2401.lean#L63) · [第 59 条 · 日数余量](条文补录001.lean#L217) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 61 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 62 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 63 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 64 条 · 过半数](条文补录101.lean#L39) · [第 65 条 · 日数余量](条文补录001.lean#L230) · [第 66 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 67 条 · 条件义务](条文补录401.lean#L67) · [第 68 条 · 报告报送要求](条文补录2401.lean#L76) · [第 69 条 · 条件义务](条文补录401.lean#L80) · [第 70 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 71 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 72 条 · 施行日](条文补录14201.lean#L14) |
| [韶关市城市绿地管理条例](原文/韶关市城市绿地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L227) · [第 3 条 · 加强工作](条文补录1701.lean#L90) · [第 4 条 · 职责分工事项](条文补录801.lean#L86) · [第 5 条 · 办理管理主体](条文补录2201.lean#L51) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 7 条 · 社会公开](条文补录1201.lean#L78) · [第 8 条 · 规划方案核对](条文补录1401.lean#L91) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L40) · [10](韶关市城市绿地管理条例.lean#L11) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 13 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 15 条 · 层级履行核对](条文补录4701.lean#L28) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 19 条 · 日数余量](条文补录001.lean#L243) · [第 20 条 · 数量上限](条文补录101.lean#L53) · [第 21 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 22 条 · 义务](行为规范001.lean#L55) · [第 23 条 · 免费办理](条文补录1201.lean#L91) · [第 24 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 25 条 · 禁止行为](条文补录001.lean#L259) · [第 26 条 · 层级履行核对](条文补录4701.lean#L43) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 28 条 · 罚款区间](数值规则.lean#L37) · [第 29 条 · 施行日](条文补录001.lean#L280) |
| [韶关市建筑垃圾管理条例](原文/韶关市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L244) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [6](韶关市建筑垃圾管理条例.lean#L11) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 及时办理](条文补录1201.lean#L104) · [第 10 条 · 明示途径核对](条文补录2701.lean#L38) · [第 11 条 · 义务](行为规范001.lean#L62) · [第 12 条 · 数量下限](条文补录101.lean#L65) · [第 13 条 · 分句条件义务](条文补录601.lean#L79) · [14](韶关市建筑垃圾管理条例.lean#L26) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 16 条 · 及时办理](条文补录1201.lean#L117) · [17](韶关市建筑垃圾管理条例.lean#L43) · [第 18 条 · 并列义务](条文补录401.lean#L93) · [第 19 条 · 并列行为核对](条文补录2301.lean#L54) · [第 20 条 · 分项义务](条文补录301.lean#L261) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 23 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 25 条 · 直接负责事项](条文补录801.lean#L116) · [第 26 条 · 直接负责事项](条文补录801.lean#L131) · [第 27 条 · 督促职责核对](条文补录2801.lean#L78) · [第 28 条 · 会同办理](条文补录1201.lean#L143) · [第 29 条 · 并列两项任务](条文补录1101.lean#L65) · [第 30 条 · 分句条件义务](条文补录601.lean#L105) · [第 31 条 · 普遍禁止](条文补录701.lean#L40) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 33 条 · 罚款区间](条文补录001.lean#L293) · [第 34 条 · 罚款区间](数值规则.lean#L52) · [第 35 条 · 罚款区间](条文补录001.lean#L307) · [第 36 条 · 责令事项核对](条文补录2601.lean#L26) · [第 37 条 · 罚款区间](条文补录001.lean#L321) · [第 38 条 · 罚款区间](条文补录001.lean#L335) · [第 39 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 41 条 · 施行日](条文补录001.lean#L349) |
| [韶关市文明行为促进条例](原文/韶关市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L284) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 村居委员会职责](条文补录701.lean#L53) · [第 7 条 · 职责分工事项](条文补录801.lean#L146) · [8](韶关市文明行为促进条例.lean#L11) · [第 9 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 10 条 · 义务](行为规范001.lean#L69) · [第 11 条 · 义务](行为规范001.lean#L73) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L12) · [13](韶关市文明行为促进条例.lean#L30) · [14](韶关市文明行为促进条例.lean#L52) · [第 15 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 18 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 20 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 23 条 · 鼓励事项](条文补录1501.lean#L54) · [第 24 条 · 鼓励事项](条文补录1501.lean#L68) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 26 条 · 鼓励事项](条文补录1501.lean#L82) · [第 27 条 · 组织开展活动](条文补录1701.lean#L103) · [第 28 条 · 并列行为核对](条文补录2301.lean#L68) · [第 29 条 · 周期办理](条文补录1201.lean#L156) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 31 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 32 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 33 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 34 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 37 条 · 义务](行为规范001.lean#L77) · [第 38 条 · 开展活动](条文补录1701.lean#L116) · [第 39 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 40 条 · 普遍禁止](条文补录701.lean#L66) · [第 41 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 44 条 · 施行日](条文补录001.lean#L362) |
| [韶关市烟花爆竹燃放安全管理条例](原文/韶关市烟花爆竹燃放安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8) | 28 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [2](韶关市烟花爆竹燃放安全管理条例.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L79) · [4](韶关市烟花爆竹燃放安全管理条例.lean#L34) · [第 5 条 · 批准或同意等前提](条文补录501.lean#L54) · [6](韶关市烟花爆竹燃放安全管理条例.lean#L50) · [第 7 条 · 义务](行为规范001.lean#L84) · [第 10 条 · 义务](行为规范001.lean#L88) · [第 11 条 · 社会公开](条文补录1201.lean#L169) · [第 12 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 13 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 21 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L28) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 24 条 · 罚款区间](条文补录001.lean#L375) · [第 26 条 · 罚款区间](数值规则.lean#L65) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 28 条 · 施行日](条文补录14402.lean#L14) |
| [韶关市燃气管理条例](原文/韶关市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 加强工作](条文补录1701.lean#L129) · [第 4 条 · 职责分工事项](条文补录801.lean#L161) · [第 5 条 · 义务](行为规范001.lean#L95) · [第 6 条 · 义务](行为规范001.lean#L99) · [第 7 条 · 并列两项任务](条文补录1101.lean#L78) · [第 8 条 · 分句条件义务](条文补录601.lean#L118) · [第 9 条 · 规划方案核对](条文补录1401.lean#L104) · [第 10 条 · 层级履行核对](条文补录4701.lean#L58) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 12 条 · 并列义务](条文补录401.lean#L106) · [第 13 条 · 义务](行为规范001.lean#L103) · [第 14 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [15](韶关市燃气管理条例.lean#L11) · [第 16 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 17 条 · 禁止](行为规范001.lean#L107) · [第 18 条 · 全部条件](条文补录001.lean#L388) · [第 19 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 20 条 · 期限余量](数值规则.lean#L78) · [第 21 条 · 义务](行为规范001.lean#L111) · [第 22 条 · 分项义务](条文补录301.lean#L300) · [第 23 条 · 禁止行为](条文补录001.lean#L406) · [第 24 条 · 禁止行为](条文补录001.lean#L431) · [第 25 条 · 分项义务](条文补录301.lean#L321) · [第 26 条 · 数量下限](条文补录101.lean#L86) · [第 27 条 · 立即办理](条文补录1201.lean#L182) · [第 28 条 · 会同办理](条文补录1201.lean#L195) · [第 29 条 · 清单义务适用](条文补录2001.lean#L13) · [第 30 条 · 立即办理](条文补录1201.lean#L208) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 32 条 · 罚款区间](条文补录001.lean#L451) · [第 33 条 · 罚款区间](条文补录001.lean#L464) · [第 34 条 · 罚款区间](条文补录001.lean#L479) · [第 35 条 · 罚款区间](条文补录001.lean#L492) · [第 36 条 · 罚款区间](条文补录001.lean#L505) · [第 37 条 · 罚款上限](条文补录101.lean#L104) · [第 38 条 · 施行日](条文补录001.lean#L522) |
| [韶关市皇岗山芙蓉山莲花山保护条例](原文/韶关市皇岗山芙蓉山莲花山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [2](韶关市皇岗山芙蓉山莲花山保护条例.lean#L11) · [3](韶关市皇岗山芙蓉山莲花山保护条例.lean#L29) · [4](韶关市皇岗山芙蓉山莲花山保护条例.lean#L45) · [第 5 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 7 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 8 条 · 权利行使者与适用条件](条文补录27201.lean#L30) · [第 10 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 11 条 · 数量下限](条文补录101.lean#L115) · [第 22 条 · 禁止行为](条文补录001.lean#L568) · [第 23 条 · 分项禁止](条文补录301.lean#L340) · [第 24 条 · 罚款区间](数值规则.lean#L109) · [第 25 条 · 罚款区间](条文补录001.lean#L587) · [第 26 条 · 罚款区间](条文补录001.lean#L600) |
| [韶关市红色资源保护条例](原文/韶关市红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L40) · [3](韶关市红色资源保护条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 主体权利行使](条文补录901.lean#L38) · [第 8 条 · 层级履行核对](条文补录4701.lean#L73) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 10 条 · 义务](行为规范001.lean#L145) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 12 条 · 会同职责核对](条文补录2801.lean#L91) · [第 13 条 · 数量下限](条文补录101.lean#L129) · [第 14 条 · 条件义务](条文补录401.lean#L119) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 16 条 · 登记备案要求](条文补录2401.lean#L89) · [第 17 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 19 条 · 条件义务](条文补录401.lean#L132) · [第 20 条 · 规划方案核对](条文补录1401.lean#L130) · [第 21 条 · 条件义务](条文补录401.lean#L145) · [第 22 条 · 义务](行为规范001.lean#L149) · [第 23 条 · 许可条件与依据](条文补录2101.lean#L51) · [24](韶关市红色资源保护条例.lean#L31) · [第 25 条 · 分项义务](条文补录301.lean#L362) · [第 26 条 · 条件许可行为](条文补录901.lean#L51) · [27](韶关市红色资源保护条例.lean#L49) · [第 28 条 · 并列原则核对](条文补录1401.lean#L143) · [第 29 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L12) · [第 30 条 · 规划方案核对](条文补录1401.lean#L156) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 34 条 · 并列三项任务](条文补录1101.lean#L91) · [第 35 条 · 明确事项核对](条文补录3001.lean#L12) · [第 36 条 · 责令事项核对](条文补录2601.lean#L40) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 40 条 · 施行日](条文补录001.lean#L614) |
| [韶关市野外用火管理条例](原文/韶关市野外用火管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L381) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [4](韶关市野外用火管理条例.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [6](韶关市野外用火管理条例.lean#L29) · [7](韶关市野外用火管理条例.lean#L46) · [第 8 条 · 义务](行为规范001.lean#L156) · [第 9 条 · 禁止行为](条文补录001.lean#L627) · [第 10 条 · 提前量](条文补录101.lean#L143) · [第 11 条 · 首项核对明列禁止](条文补录17501.lean#L33) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 13 条 · 县级以上职责](条文补录701.lean#L92) · [第 14 条 · 可选办理方式](条文补录3101.lean#L138) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 16 条 · 义务](行为规范001.lean#L160) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 18 条 · 罚款区间](条文补录001.lean#L647) · [第 19 条 · 罚款区间](数值规则.lean#L122) · [第 20 条 · 罚款区间](条文补录001.lean#L660) · [第 21 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 22 条 · 施行日](条文补录001.lean#L674) |
| [韶关市传统村落保护条例](原文/韶关市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 8 条 · 行使条件与完整事项](条文补录2101.lean#L12) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 10 条 · 日数余量](条文补录001.lean#L14) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 12 条 · 普遍禁止](条文补录701.lean#L14) · [第 13 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 14 条 · 会同办理](条文补录1201.lean#L13) · [第 15 条 · 普遍禁止](条文补录701.lean#L27) · [第 16 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 17 条 · 并列行为核对](条文补录2301.lean#L12) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 20 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 21 条 · 分句条件义务](条文补录601.lean#L14) · [第 22 条 · 并列三项任务](条文补录1101.lean#L13) · [第 23 条 · 并列两项任务](条文补录1101.lean#L26) · [第 24 条 · 层级履行核对](条文补录4701.lean#L13) · [第 25 条 · 罚款区间](条文补录001.lean#L29) · [第 26 条 · 罚款区间](条文补录001.lean#L42) · [第 27 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L13) · [29](施行日期.lean#L1) |
| [韶关市农村饮用水水源保护条例](原文/韶关市农村饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L37) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 组织开展活动](条文补录1701.lean#L64) · [第 7 条 · 主体许可行为](条文补录901.lean#L25) · [第 8 条 · 组织职责核对](条文补录2801.lean#L13) · [第 9 条 · 并列原则核对](条文补录1401.lean#L65) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 12 条 · 组织实施主体](条文补录2201.lean#L25) · [第 13 条 · 两项禁止](条文补录601.lean#L53) · [第 14 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 16 条 · 禁止行为](条文补录001.lean#L151) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 18 条 · 鼓励事项](条文补录1501.lean#L26) · [第 19 条 · 标准规范核对](条文补录1401.lean#L78) · [第 20 条 · 加强工作](条文补录1701.lean#L77) · [第 21 条 · 分项义务](条文补录301.lean#L172) · [第 22 条 · 分项义务](条文补录301.lean#L191) · [第 23 条 · 分项义务](条文补录301.lean#L209) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 27 条 · 制定文件](条文补录1601.lean#L51) · [第 28 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 30 条 · 罚款区间](数值规则.lean#L24) · [第 31 条 · 罚款区间](条文补录001.lean#L173) · [第 32 条 · 施行日](条文补录001.lean#L190) |
| [韶关市珠玑古巷保护条例](原文/韶关市珠玑古巷保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5) | 31 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 义务](行为规范001.lean#L118) · [第 6 条 · 义务](行为规范001.lean#L122) · [第 7 条 · 直接负责事项](条文补录801.lean#L176) · [第 8 条 · 清单职责适用](条文补录2001.lean#L27) · [第 9 条 · 并列行为核对](条文补录2301.lean#L82) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L126) · [第 12 条 · 制定文件](条文补录1601.lean#L155) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 14 条 · 义务](行为规范001.lean#L130) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 17 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 18 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 21 条 · 义务](行为规范001.lean#L134) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 23 条 · 禁止行为](条文补录001.lean#L535) · [第 24 条 · 义务](行为规范001.lean#L138) · [第 25 条 · 制定文件](条文补录1601.lean#L168) · [第 26 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 27 条 · 鼓励事项](条文补录1501.lean#L96) · [第 28 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 29 条 · 同版引款前件](条文补录10201.lean#L30) · [第 30 条 · 罚款区间](数值规则.lean#L91) · [第 31 条 · 施行日](条文补录001.lean#L555) |
