# 韶关市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 502 / 502 个可计条号，其中 488 条涉及具体规则，另有 14 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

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

> 第三十六条　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明；由分组会议对法规草案、有关的专门委员会的审议意见或者常务委员会法制工作机构的初步审查意见进行初步审议。

[第 36 条 · 常委会会议首次审议地方性法规案 · 查看 Lean 形式化](韶关市制定地方性法规条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议首次审议地方性法规案。全体会议听取提案人说明，分组会议初审草案，并初审专门委员会审议意见或者常委会法制工作机构初步审查意见。 -/
def a36FirstReviewCompliance
    (plenaryHeardSponsor groupReviewedDraft groupReviewedCommitteeOpinion groupReviewedLegalOfficeOpinion : Bool) : Bool :=
  plenaryHeardSponsor && groupReviewedDraft &&
    (groupReviewedCommitteeOpinion || groupReviewedLegalOfficeOpinion)

theorem a36EitherOpinionSufficesInGroup (plenary groupDraft : Bool) :
    a36FirstReviewCompliance plenary groupDraft true false = (plenary && groupDraft) ∧
    a36FirstReviewCompliance plenary groupDraft false true = (plenary && groupDraft) := by
  simp [a36FirstReviewCompliance]

example : a36FirstReviewCompliance true true false true = true := by decide
example : a36FirstReviewCompliance false true true false = false := by decide
example : a36FirstReviewCompliance true true false false = false := by decide
```

</details>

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

> 第八条　烟花爆竹经营、运输、燃放的行政许可、行政处罚等有关重要信息，纳入本市公共信用信息服务平台。

[第 8 条 · 本市公共信用信息服务平台的收录 · 查看 Lean 形式化](韶关市烟花爆竹燃放安全管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市公共信用信息服务平台的收录。烟花爆竹经营、运输、燃放的行政许可、行政处罚等有关重要信息纳入平台。 -/
inductive A8Activity where
  | business | transport | fireworksDisplay | unrelated

inductive A8Information where
  | permit | penalty | other

def a8PlatformInclusion (activity : A8Activity) (kind : A8Information) (otherImportant : Bool) : Bool :=
  match activity, kind with
  | .unrelated, _ => false
  | _, .permit | _, .penalty => true
  | _, .other => otherImportant

theorem a8PermitAndPenaltyInformationIncluded :
    a8PlatformInclusion .transport .penalty false = true ∧
    a8PlatformInclusion .business .permit false = true := by decide

example : a8PlatformInclusion .fireworksDisplay .other true = true := by decide
example : a8PlatformInclusion .unrelated .penalty true = false := by decide
```

</details>

> 第九条　烟花爆竹经营、储存、运输企业和大型焰火燃放活动主办单位的主要负责人，对本单位的烟花爆竹安全工作负责。
> 烟花爆竹经营、储存、运输企业和大型焰火燃放活动主办单位应当建立健全安全责任制，制定各项安全管理制度和操作规程，并对从业人员定期进行安全教育、法制教育和岗位技术培训。

[第 9 条 · 企业、主办单位和主要负责人的安全管理义务 · 查看 Lean 形式化](韶关市烟花爆竹燃放安全管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业、主办单位和主要负责人的安全管理义务。经营、储存、运输企业及大型焰火活动主办单位由主要负责人对安全工作负责，单位健全责任制、管理制度和规程并定期组织所列教育培训。 -/
def a9AdministrativeCompliance
    (coveredEntity principalResponsible responsibilitySystem managementRules procedures
      recurringSafetyEducation recurringLegalEducation recurringJobTraining : Bool) : Bool :=
  !coveredEntity || (principalResponsible && responsibilitySystem && managementRules &&
    procedures && recurringSafetyEducation && recurringLegalEducation && recurringJobTraining)

theorem a9LegalEducationRequired (principalResponsible responsibilitySystem managementRules
    procedures recurringSafetyEducation recurringJobTraining : Bool) :
    a9AdministrativeCompliance true principalResponsible responsibilitySystem managementRules
      procedures recurringSafetyEducation false recurringJobTraining = false := by
  simp [a9AdministrativeCompliance]

example : a9AdministrativeCompliance true true true true true true true true = true := by decide
example : a9AdministrativeCompliance true false true true true true true true = false := by decide
```

</details>

> 第十四条　从事烟花爆竹批发的企业，应当具备下列条件，并向市安全生产监督管理部门提出申请，依法取得相应的经营许可证，在许可经营范围、有效期和经营场所内经营：
> （一）具有企业法人资格;
> （二）符合本市的批发经营布点规划;
> （三）具有与其经营规模和产品相适应的仓储设施，仓库的内外部安全距离、库房布局、建筑结构、疏散通道以及消防、防爆、防雷、防静电等安全设施和电气设施等，符合《烟花爆竹工程设计安全规范》等国家标准和行业标准的规定;
> （四）有保管员、仓库守护员;
> （五）依法进行了安全评价；
> （六）有事故应急救援预案、应急救援组织和人员，并配备必要的应急救援器材、设备。

[第 14 条 · 烟花爆竹批发的行政许可条件及经营边界 · 查看 Lean 形式化](韶关市烟花爆竹燃放安全管理条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烟花爆竹批发的行政许可条件及经营边界。批发企业须具备所列资格和条件，向市安全生产监督管理部门申请许可，取得许可后仅在许可范围、有效期和场所经营。仓储标准和应急配置整体视为资料事实。 -/
def a14WholesaleCompliance
    (corporateEntity placementPlan compliantStorage keepersAndGuards safetyEvaluation
      emergencyReadiness appliedToCity licensed withinScope withinPeriod withinPlace : Bool) : Bool :=
  corporateEntity && placementPlan && compliantStorage && keepersAndGuards && safetyEvaluation &&
    emergencyReadiness && appliedToCity && licensed && withinScope && withinPeriod && withinPlace

theorem a14WholesalePermitPeriodRequired
    (corporateEntity placementPlan compliantStorage keepersAndGuards safetyEvaluation
      emergencyReadiness appliedToCity licensed withinScope withinPlace : Bool) :
    a14WholesaleCompliance corporateEntity placementPlan compliantStorage keepersAndGuards
      safetyEvaluation emergencyReadiness appliedToCity licensed withinScope false withinPlace =
      false := by simp [a14WholesaleCompliance]

example : a14WholesaleCompliance true true true true true true true true true true true = true := by decide
example : a14WholesaleCompliance true true true true true true true true true true false = false := by decide
```

</details>

> 第十五条　烟花爆竹零售点应当符合下列条件，并向县(市)安全生产监督管理部门提出申请，依法取得相应的经营许可证，在许可经营范围、有效期和经营场所内经营：
> （一）符合零售经营布点规划;
> （二）符合专店或者专柜销售标准，配备消防器材，张贴明显的安全警示标志;
> （三）零售场所的面积应当不小于10平方米，与周边烟花爆竹零售点直线距离不小于50米，应当与学校、幼儿园、医院、加油站、加气站等重点建筑物直线距离不小于100米。
> 禁止将烟花爆竹零售点与居住场所设置在同一建筑物内。

[第 15 条 · 零售点行政许可和选址边界 · 查看 Lean 形式化](韶关市烟花爆竹燃放安全管理条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 零售点行政许可和选址边界。零售点须符合布点和专店或专柜要求，具备消防器材及明显警示，达到列明的面积、直线距离门槛，与居住场所分开设置，并在县（市）主管部门核发的许可范围、时段和场所内经营。 -/
def a15RetailSite (areaM2 retailDistanceM keyBuildingDistanceM : Nat) (sharesResidence : Bool) : Bool :=
  decide (10 ≤ areaM2 ∧ 50 ≤ retailDistanceM ∧ 100 ≤ keyBuildingDistanceM) && !sharesResidence

def a15RetailCompliance (areaM2 retailDistanceM keyBuildingDistanceM : Nat)
    (sharesResidence placementPlan dedicatedSales extinguisher warning appliedToCountyLevel licensed
      withinScope withinPeriod withinPlace : Bool) : Bool :=
  a15RetailSite areaM2 retailDistanceM keyBuildingDistanceM sharesResidence && placementPlan &&
    dedicatedSales && extinguisher && warning && appliedToCountyLevel && licensed &&
    withinScope && withinPeriod && withinPlace

theorem a15RetailSiteThresholdEquality :
    a15RetailSite 10 50 100 false = true ∧ a15RetailSite 10 50 100 true = false := by decide

example : a15RetailCompliance 10 50 100 false true true true true true true true true true = true := by decide
example : a15RetailCompliance 9 50 100 false true true true true true true true true true = false := by decide
example : a15RetailSite 10 49 100 false = false := by decide
example : a15RetailSite 10 50 99 false = false := by decide
```

</details>

> 第十六条　从事烟花爆竹批发的企业，应当向生产烟花爆竹的企业采购烟花爆竹，向从事烟花爆竹零售的经营者供应烟花爆竹。从事烟花爆竹零售的经营者应当向从事烟花爆竹批发的企业采购烟花爆竹。
> 从事烟花爆竹批发的企业、烟花爆竹零售的经营者不得采购和销售非法生产、经营的烟花爆竹。
> 从事烟花爆竹批发的企业,不得向从事烟花爆竹零售的经营者供应按照国家标准规定应当由专业人员燃放的烟花爆竹。从事烟花爆竹零售的经营者，不得销售按照国家标准规定应当由专业人员燃放的烟花爆竹。

[第 16 条 · 批发、零售之间的购销合规 · 查看 Lean 形式化](韶关市烟花爆竹燃放安全管理条例.lean#L175)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批发、零售之间的购销合规。批发向生产企业采购并供应零售商，零售向批发企业采购。批发、零售禁止购销非法生产或经营的产品，批发不得向零售商供应专业燃放类，零售不得销售专业燃放类。 -/
inductive A16Transaction where
  | wholesalePurchase | wholesaleSupply | retailPurchase | retailSale

def a16TransactionCompliance (transaction : A16Transaction)
    (counterpartyProducer counterpartyWholesaler counterpartyRetailer
      illegallyProduced illegallyOperated professionalOnly : Bool) : Bool :=
  !(illegallyProduced || illegallyOperated) &&
    match transaction with
    | .wholesalePurchase => counterpartyProducer
    | .wholesaleSupply => counterpartyRetailer && !professionalOnly
    | .retailPurchase => counterpartyWholesaler
    | .retailSale => !professionalOnly

theorem a16ProfessionalOnlyCannotEnterRetailSale (producer wholesaler retailer : Bool) :
    a16TransactionCompliance .wholesaleSupply producer wholesaler retailer false false true = false ∧
    a16TransactionCompliance .retailSale producer wholesaler retailer false false true = false := by
  simp [a16TransactionCompliance]

example : a16TransactionCompliance .retailPurchase false true false false false false = true := by decide
example : a16TransactionCompliance .retailPurchase true false false false false false = false := by decide
example : a16TransactionCompliance .wholesalePurchase true false false false true false = false := by decide
```

</details>

> 第十七条　市、县(市)公安部门应当科学、合理规划本行政区域的烟花爆竹道路运输路线，保证烟花爆竹道路运输安全。
> 经由道路运输烟花爆竹的，托运人应当向运达地市和县(市)公安部门提出申请，依法取得烟花爆竹道路运输许可证，并提交下列有关材料：
> （一）承运人从事危险货物运输的资质证明;
> （二）驾驶员、押运员从事危险货物运输的资格证明;
> （三）危险货物运输车辆的道路运输证明;
> （四）托运人从事烟花爆竹生产、经营的资质证明;
> （五）烟花爆竹的购销合同及运输烟花爆竹的种类、规格、数量;
> （六）烟花爆竹的产品质量和包装合格证明;
> （七）运输车辆牌号、运输时间、起始地点、行驶路线、经停地点。

[第 17 条 · 烟花爆竹道路运输的行政手续 · 查看 Lean 形式化](韶关市烟花爆竹燃放安全管理条例.lean#L204)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烟花爆竹道路运输的行政手续。市、县（市）公安部门承担本区域道路运输路线规划职责。托运人向运达地市和县（市）公安部门申请取得道路运输许可，并提交七项列明材料。仅将材料作为已提交的事实。 -/
def a17RoutePlanningCompliance (scientificPlan reasonablePlan transportSafety : Bool) : Bool :=
  scientificPlan && reasonablePlan && transportSafety

def a17RoadTransportCompliance
    (appliedToDestinationCity appliedToDestinationCountyLevel licensed carrier driverAndEscort
      vehicle consignor contractAndGoods qualityAndPackaging transportDetails : Bool) : Bool :=
  appliedToDestinationCity && appliedToDestinationCountyLevel && licensed && carrier &&
    driverAndEscort && vehicle && consignor && contractAndGoods && qualityAndPackaging && transportDetails

theorem a17QualityAndPackagingEvidenceRequired
    (appliedToDestinationCity appliedToDestinationCountyLevel licensed carrier driverAndEscort
      vehicle consignor contractAndGoods transportDetails : Bool) :
    a17RoadTransportCompliance appliedToDestinationCity appliedToDestinationCountyLevel licensed
      carrier driverAndEscort vehicle consignor contractAndGoods false transportDetails = false := by
  simp [a17RoadTransportCompliance]

example : a17RoadTransportCompliance true true true true true true true true true true = true := by decide
example : a17RoadTransportCompliance true false true true true true true true true true = false := by decide
example : a17RoutePlanningCompliance true true true = true := by decide
example : a17RoutePlanningCompliance true false true = false := by decide
```

</details>

> 第十八条　禁止在下列地点燃放烟花爆竹：
> （一）国家机关办公场所、军事管理区周边和《烟花爆竹安全管理条例》等法律法规规定的禁止燃放地点；
> （二）韶关学院校区、韶关市技师学院校区、韶钢生产生活区、韶关冶炼厂生产生活区;
> （三）市、县（市）人民政府规定的禁止燃放烟花爆竹的其他地点。
> 市、县(市)人民政府在划定和调整禁止燃放烟花爆竹地点时，应当科学论证，广泛征求群众意见，依照法定程序确定并向社会公布。

[第 18 条 · 明文禁止的地点及政府划定程序 · 查看 Lean 形式化](韶关市烟花爆竹燃放安全管理条例.lean#L238)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 明文禁止的地点及政府划定程序。在明文列举地点、其他法律法规禁止地点和地方政府规定的其他地点禁止燃放。只按类别或命名区域判断，政府划定和调整须论证、征求意见、依法确定并公布。 -/
inductive A18Place where
  | agencyOffice | militaryAdministrationVicinity | otherwiseProhibitedByLaw
  | shaoguanUniversity | shaoguanTechnicianCollege | shaogangProductionLivingArea
  | smelterProductionLivingArea | locallyDesignated | outsideListedClasses

def a18PlaceProhibited : A18Place → Bool
  | .outsideListedClasses => false
  | _ => true

def a18DesignationProcedure (scientificReview publicConsultation lawfulDetermination announced : Bool) : Bool :=
  scientificReview && publicConsultation && lawfulDetermination && announced

theorem a18PublicAnnouncementRequired (scientificReview publicConsultation lawfulDetermination : Bool) :
    a18DesignationProcedure scientificReview publicConsultation lawfulDetermination false = false := by
  simp [a18DesignationProcedure]

example : a18PlaceProhibited .shaoguanUniversity = true := by decide
example : a18PlaceProhibited .outsideListedClasses = false := by decide
example : a18DesignationProcedure true true true true = true := by decide
example : a18DesignationProcedure true false true true = false := by decide
```

</details>

> 第十九条　下列区域除市人民政府划定的限制燃放点外禁止燃放烟花爆竹：
> （一）浈江区：由北江河道经武江河道、S246省道、S248省道、X797县道、韶关北环高速、323国道、Y178乡道、五矿路、花寨路、X849县道、莲花大道、312县道、南韶高速至S248省道所围成的区域，其中福帝园除外；
> （二）武江区：由十里亭大桥经武江河道、北江河道、京港澳高速、沐溪大道、沐溪一路、新323国道、武广高速至X313县道所围成的区域，莞韶园武江片区；
> （三）曲江区：由六祖大道经六祖桥、狮岩三路、狮岩二路、狮岩一路、明珠桥、沿堤二路、沿堤一路、马坝大道南、站前西路、站前路、马坝大道中至马坝大道北所围成的区域。
> 市人民政府在确定烟花爆竹限制燃放点、燃放时间和种类时，应当科学论证，广泛征求周边群众的意见，并向社会公布。

[第 19 条 · 条文规定区域及对限制燃放点的划定程序 · 查看 Lean 形式化](韶关市烟花爆竹燃放安全管理条例.lean#L268)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文规定区域及对限制燃放点的划定程序。按条文边界将地点归为浈江、武江或曲江所列区域，排除福帝园。市政府划定的限制燃放点在本条区域禁止之外。确定限制点、时间及种类须论证、征求周边群众意见并公布。 -/
def a19ZoneProhibition
    (zhenjiangPerimeter fudiGarden wujiangPerimeter wujiangIndustrialPark qujiangPerimeter
      cityRestrictedPoint : Bool) : Bool :=
  ((zhenjiangPerimeter && !fudiGarden) || wujiangPerimeter || wujiangIndustrialPark ||
    qujiangPerimeter) && !cityRestrictedPoint

def a19CityDeterminationProcedure (scientificReview nearbyPublicConsultation announced : Bool) : Bool :=
  scientificReview && nearbyPublicConsultation && announced

theorem a19RestrictedPointAndFudiGardenExceptions (a b c d e : Bool) :
    a19ZoneProhibition a b c d e true = false ∧
    a19ZoneProhibition true true false false false false = false := by
  simp [a19ZoneProhibition]

example : a19ZoneProhibition false false false true false false = true := by decide
example : a19ZoneProhibition true true false false false false = false := by decide
example : a19CityDeterminationProcedure true true true = true := by decide
example : a19CityDeterminationProcedure true false true = false := by decide
```

</details>

> 第二十五条　违反第十七条第二款规定，未经许可经由道路运输烟花爆竹的，由公安部门责令停止非法运输活动，没收非法运输的物品及违法所得，并按照下列规定处以罚款：
> （一）按照烟花爆竹市场价值计算不满一万元的，处一万元罚款;
> （二）按照烟花爆竹市场价值计算每增加一万元以下，处增加一万元罚款，最高处以五万元罚款。

[第 25 条 · 未经许可道路运输的执法主体、措施及罚款基档和上限 · 查看 Lean 形式化](韶关市烟花爆竹燃放安全管理条例.lean#L296)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经许可道路运输的执法主体、措施及罚款基档和上限。公安部门责令停止并没收非法运输物品和违法所得，依货值规则处罚。货值不足一万元的罚款为一万元，增档时每档再加一万元，罚款上限五万元。增档数按法规认定后输入。 -/
def a25Fine (belowBaseValue : Bool) (additionalBands : Nat) : Nat :=
  if belowBaseValue then 10000 else min 50000 ((1 + additionalBands) * 10000)

def a25PoliceResponse (roadTransport permit policeStopped confiscatedItems confiscatedProceeds imposedFine : Bool) : Bool :=
  !(roadTransport && !permit) ||
    (policeStopped && confiscatedItems && confiscatedProceeds && imposedFine)

theorem a25FineBaseAndCap (additionalBands : Nat) :
    a25Fine true additionalBands = 10000 ∧ a25Fine false additionalBands ≤ 50000 := by
  constructor
  · rfl
  · exact Nat.min_le_left _ _

example : a25PoliceResponse true false true true true true = true := by decide
example : a25PoliceResponse true false true true false true = false := by decide
example : a25Fine false 2 = 30000 := by decide
example : a25Fine false 8 = 50000 := by decide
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

> 第六条　"三山"保护管理机构负责"三山"的日常保护和管理工作，履行以下职责：
> （一）参与编制"三山"保护规划；
> （二）参与组织、实施和监督"三山"自然、人文资源的管理与利用；
> （三）制定"三山"保护管理制度，开展日常巡查管理工作；
> （四）组织开展"三山"保护的宣传教育活动；
> （五）配合有关主管部门做好"三山"保护的相关工作；
> （六）市人民政府赋予的其他职责。

[第 6 条 · 三山保护管理机构的日常职责 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三山保护管理机构的日常职责。机构参与编制规划及资源管理利用，制定制度、巡查、宣传教育、配合主管部门并履行市政府所赋其他职责。 -/
def article6Rule (planParticipation resourceOrganizationImplementationSupervision managementRules patrol publicEducation departmentalCooperation otherAssignedDuties : Bool) : Bool :=
  planParticipation && resourceOrganizationImplementationSupervision && managementRules && patrol && publicEducation && departmentalCooperation && otherAssignedDuties

theorem a6ManagementDuties (planParticipation resourceOrganizationImplementationSupervision managementRules patrol publicEducation departmentalCooperation : Bool) :
    article6Rule planParticipation resourceOrganizationImplementationSupervision managementRules patrol publicEducation departmentalCooperation false = false := by
  simp [article6Rule]

example : article6Rule true true true true true true true = true := by decide
example : article6Rule true true true true true true false = false := by decide
```

</details>

> 第九条　鼓励、支持和引导单位和个人通过投资、捐赠、提供志愿服务、种植纪念树、营造纪念林等方式参与"三山"保护活动。
> 公众在"三山"保护范围内游览、观赏、休憩等活动应当遵守社会公德，举止文明，遵守"三山"保护的制度规定，爱护环境和公共设施。

[第 9 条 · 三山保护的社会参与和保护范围内公众活动 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三山保护的社会参与和保护范围内公众活动。单位和个人可以通过所列方式参与保护，范围内公众游览、观赏、休憩时须遵守公共道德和保护制度并爱护环境设施。 -/
inductive A9Contribution where
  | investment | donation | volunteer | commemorativeTree | commemorativeForest | unlisted

def a9ExpresslyEncouraged : A9Contribution → Bool
  | .unlisted => false
  | _ => true

def a9VisitorCompliance (inArea publicMorals civilBehavior rules environment facilities : Bool) : Bool :=
  !inArea || (publicMorals && civilBehavior && rules && environment && facilities)

theorem a9DonationAndVisitorDuties :
    a9ExpresslyEncouraged .donation = true ∧
    a9VisitorCompliance true true true false true true = false := by
  decide

example : a9VisitorCompliance true true true true true true = true := by decide
example : a9VisitorCompliance true true true true true false = false := by decide
```

</details>

> 第十二条　"三山"保护范围内的开发建设活动应当符合"三山"保护规划，禁止未经规划许可或违反规划许可修建建筑物、构筑物。
> 在"三山"保护范围内的建筑物和建设项目，其高度、色彩和建筑风格等应当与周围景观和环境相协调。建设单位、施工单位在"三山"保护范围内的开发建设活动，应当采取有效措施保护"三山"地质地貌、森林植被、文物古迹等自然、人文资源，自觉接受"三山"保护管理机构的管理。

[第 12 条 · 三山保护范围内的建筑物、构筑物开发建设 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三山保护范围内的建筑物、构筑物开发建设。此类建设须符合保护规划，具有并遵守规划许可，协调周围环境。建设、施工单位还须有效保护自然人文资源并接受机构管理。 -/
def article12Rule (inArea conformsPlan hasPlanningPermit compliesWithPermit landscapeHarmony safeguardsResources acceptsManagement : Bool) : Bool :=
  !inArea || (conformsPlan && hasPlanningPermit && compliesWithPermit && landscapeHarmony && safeguardsResources && acceptsManagement)

theorem a12ConstructionRequirements (inArea conformsPlan hasPlanningPermit compliesWithPermit landscapeHarmony safeguardsResources : Bool) :
    article12Rule inArea conformsPlan hasPlanningPermit compliesWithPermit landscapeHarmony safeguardsResources false = !inArea := by
  simp [article12Rule]

example : article12Rule true true true true true true true = true := by decide
example : article12Rule true true true true true true false = false := by decide
```

</details>

> 第十三条　"三山"保护范围内不得建设破坏森林资源和景观、妨碍游览、污染环境的工程设施，不得设立各类开发区；不得建设宾馆、招待所、培训中心、疗养院以及与"三山"森林风景资源保护无关的其他建筑物。已经建设的，应当按照"三山"保护规划逐步迁出。

[第 13 条 · 三山保护范围内的建设、开发区及既有设施迁出 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三山保护范围内的建设、开发区及既有设施迁出。不得建设具有所列不利影响的工程设施、设立开发区或建设所列建筑。已经建设的，应按规划逐步迁出。 -/
def a13Prohibited (inArea harmfulEngineering developmentZone listedOrUnrelatedBuilding : Bool) : Bool :=
  inArea && (harmfulEngineering || developmentZone || listedOrUnrelatedBuilding)

def a13RelocationDuty (inArea harmfulEngineering developmentZone listedOrUnrelatedBuilding alreadyBuilt : Bool) : Bool :=
  a13Prohibited inArea harmfulEngineering developmentZone listedOrUnrelatedBuilding && alreadyBuilt

theorem a13ExistingFacilitiesRelocation (harmfulEngineering developmentZone listedOrUnrelatedBuilding : Bool) :
    a13RelocationDuty true harmfulEngineering developmentZone listedOrUnrelatedBuilding true =
      (harmfulEngineering || developmentZone || listedOrUnrelatedBuilding) := by
  cases harmfulEngineering <;> cases developmentZone <;> cases listedOrUnrelatedBuilding <;> rfl

example : a13RelocationDuty true false false true true = true := by decide
example : a13RelocationDuty true false false true false = false := by decide
example : a13RelocationDuty false true false false true = false := by decide
```

</details>

> 第十四条　"三山"周边新建的建（构）筑物高度、区域建筑密度，其建筑风格、色彩等应当与"三山"的自然环境和景观相协调。

[第 14 条 · 三山周边新建建（构）筑物 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三山周边新建建（构）筑物。高度、区域建筑密度、建筑风格及色彩等应与三山自然环境和景观协调。 -/
def article14Rule (newConstructionNearby heightHarmony densityHarmony styleHarmony colorHarmony : Bool) : Bool :=
  !newConstructionNearby || (heightHarmony && densityHarmony && styleHarmony && colorHarmony)

theorem a14SurroundingConstructionHarmony (newConstructionNearby heightHarmony densityHarmony styleHarmony : Bool) :
    article14Rule newConstructionNearby heightHarmony densityHarmony styleHarmony false = !newConstructionNearby := by
  simp [article14Rule]

example : article14Rule true true true true true = true := by decide
example : article14Rule true true true true false = false := by decide
```

</details>

> 第十五条　"三山"保护范围内的林木资源不得擅自砍伐；因人工营造的纯林改造、修筑游客安全防护设施和步行游览观光道路需要砍伐的，依照有关法律、法规的规定办理相关手续。

[第 15 条 · 三山保护范围内的林木砍伐及列举情形的程序 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L167)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三山保护范围内的林木砍伐及列举情形的程序。区分擅自砍伐的禁止和三类所列必要砍伐应办理手续的义务。 -/
def a15UnauthorizedFellingForbidden (inArea unauthorized : Bool) : Bool :=
  inArea && unauthorized

def a15EnumeratedFellingCompliance
    (inArea plantationConversion visitorProtection touringPath formalities : Bool) : Bool :=
  !(inArea && (plantationConversion || visitorProtection || touringPath)) || formalities

theorem a15TouringPathNeedsFormalities (formalities : Bool) :
    a15EnumeratedFellingCompliance true false false true formalities = formalities := by rfl

example : a15EnumeratedFellingCompliance true false true false true = true := by decide
example : a15EnumeratedFellingCompliance true false false true false = false := by decide
example : a15UnauthorizedFellingForbidden true true = true := by decide
example : a15UnauthorizedFellingForbidden false true = false := by decide
```

</details>

> 第十六条　"三山"保护管理机构应当划定护林责任区，配备专职或兼职护林员。
> "三山"保护管理机构应当建立护林防火责任制度，配备防火设施、设备，设置防火标志牌，划定禁火区和防火责任区，制定森林防火应急预案，定期开展防火检查，消除火灾隐患。

[第 16 条 · 护林和防火的行政管理职责 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L187)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 护林和防火的行政管理职责。机构划定护林责任区，至少配备专职或兼职护林员，并履行所列防火制度、配备、标志、划区、预案、检查及消除隐患职责。 -/
def a16ManagementCompliance
    (forestArea fullTime partTime fireSystem equipment signs noFireArea fireResponsibilityArea
      emergencyPlan inspections hazardsRemoved : Bool) : Bool :=
  forestArea && (fullTime || partTime) && fireSystem && equipment && signs && noFireArea &&
    fireResponsibilityArea && emergencyPlan && inspections && hazardsRemoved

theorem a16PartTimeRangersSufficeForStaffing (forestArea fireSystem equipment signs noFireArea
    fireResponsibilityArea emergencyPlan inspections hazardsRemoved : Bool) :
    a16ManagementCompliance forestArea false true fireSystem equipment signs noFireArea
      fireResponsibilityArea emergencyPlan inspections hazardsRemoved =
    (forestArea && fireSystem && equipment && signs && noFireArea && fireResponsibilityArea &&
      emergencyPlan && inspections && hazardsRemoved) := by cases forestArea <;> rfl

example : a16ManagementCompliance true false true true true true true true true true true = true := by decide
example : a16ManagementCompliance true false false true true true true true true true true = false := by decide
example : a16ManagementCompliance true true false true true true true true true false true = false := by decide
```

</details>

> 第十七条　"三山"保护管理机构应当针对森林生长发育特性，做好森林有害生物的调查、监测和防治工作。

[第 17 条 · 森林有害生物的管理职责 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L210)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林有害生物的管理职责。机构依据森林生长发育特性履行调查、监测和防治职责。 -/
def article17Rule (growthCharacteristics survey monitoring controlDuty : Bool) : Bool :=
  growthCharacteristics && survey && monitoring && controlDuty

theorem a17ForestManagementDuties (growthCharacteristics survey monitoring : Bool) :
    article17Rule growthCharacteristics survey monitoring false = false := by
  simp [article17Rule]

example : article17Rule true true true true = true := by decide
example : article17Rule true true true false = false := by decide
```

</details>

> 第十八条　"三山"保护管理机构应当根据"三山"保护规划培育具有地方特色的风景林木，保持当地森林景观优势特征，提高森林风景资源的观赏价值。

[第 18 条 · 三山风景林木培育 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L225)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三山风景林木培育。依保护规划培育地方特色风景林木，保持森林景观优势并提高观赏价值。 -/
def article18Rule (followsPlan localCharacter landscapeStrengths scenicValue : Bool) : Bool :=
  followsPlan && localCharacter && landscapeStrengths && scenicValue

theorem a18ScenicForestRequirements (followsPlan localCharacter landscapeStrengths : Bool) :
    article18Rule followsPlan localCharacter landscapeStrengths false = false := by
  simp [article18Rule]

example : article18Rule true true true true = true := by decide
example : article18Rule true true true false = false := by decide
```

</details>

> 第十九条　"三山"保护管理机构应当按照"三山"保护规划完善景观道路、观景平台、休憩设施、公共健身设施等建设，建设徒步、骑行等环山绿道，相应设置安全、环卫、残障设施及服务标识。

[第 19 条 · 三山保护管理机构的公共设施建设 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L240)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三山保护管理机构的公共设施建设。机构按保护规划完善景观道路、观景平台、休憩和公共健身设施，建设环山绿道及相应配套。 -/
def article19Rule (followsPlan scenicRoads viewingPlatforms restFacilities fitnessFacilities walkingCyclingGreenways safetyFacilities sanitationFacilities accessibilityFacilities serviceSigns : Bool) : Bool :=
  followsPlan && scenicRoads && viewingPlatforms && restFacilities && fitnessFacilities && walkingCyclingGreenways && safetyFacilities && sanitationFacilities && accessibilityFacilities && serviceSigns

theorem a19GreenwayAndPublicFacilities (followsPlan scenicRoads viewingPlatforms restFacilities fitnessFacilities walkingCyclingGreenways safetyFacilities sanitationFacilities accessibilityFacilities : Bool) :
    article19Rule followsPlan scenicRoads viewingPlatforms restFacilities fitnessFacilities walkingCyclingGreenways safetyFacilities sanitationFacilities accessibilityFacilities false = false := by
  simp [article19Rule]

example : article19Rule true true true true true true true true true true = true := by decide
example : article19Rule true true true true true true true true true false = false := by decide
```

</details>

> 第二十条　"三山"保护范围内依法从事摆摊设点、兜售物品等旅游服务性活动的经营者，应当在"三山"保护管理机构指定区域有序经营，并保持经营场地清洁。

[第 20 条 · 保护范围内依法从事旅游服务活动的经营者 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L255)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内依法从事旅游服务活动的经营者。经营者须在指定区有序经营并保持经营场地清洁。 -/
def article20Rule (lawfulInAreaTourismVendor designatedArea orderly clean : Bool) : Bool :=
  !lawfulInAreaTourismVendor || (designatedArea && orderly && clean)

theorem a20TourismVendorsCompliance (lawfulInAreaTourismVendor designatedArea orderly : Bool) :
    article20Rule lawfulInAreaTourismVendor designatedArea orderly false = !lawfulInAreaTourismVendor := by
  simp [article20Rule]

example : article20Rule true true true true = true := by decide
example : article20Rule true true true false = false := by decide
```

</details>

> 第二十一条　进入"三山"保护范围内从事教学、科研、考察、采集标本或者开展影视拍摄等活动，应当经"三山"保护管理机构同意。

[第 21 条 · 进入三山保护范围内从事列举活动的同意要求 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L270)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进入三山保护范围内从事列举活动的同意要求。教学、科研、考察、标本采集和影视拍摄等活动须经三山保护管理机构同意。本模型列出明文类别。 -/
inductive A21Activity where
  | teaching | research | survey | specimenCollection | filming | unlisted

def a21ExpressCategory : A21Activity → Bool
  | .unlisted => false
  | _ => true

def a21ConsentCompliance (inArea : Bool) (activity : A21Activity) (consent : Bool) : Bool :=
  !(inArea && a21ExpressCategory activity) || consent

theorem a21FilmingNeedsConsent (consent : Bool) :
    a21ConsentCompliance true .filming consent = consent := by rfl

example : a21ConsentCompliance true .teaching true = true := by decide
example : a21ConsentCompliance true .survey false = false := by decide
example : a21ConsentCompliance false .filming false = true := by decide
```

</details>

> 第二十七条　违反本条例第十二条、第十三条、第十五条规定，由"三山"保护管理机构制止违法行为，并报相关行政主管部门依法予以处罚。

[第 27 条 · 违反第十二、十三、十五条时的执法职责 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L292)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十二、十三、十五条时的执法职责。保护管理机构须制止违法并报告相关行政主管部门，由该主管部门依法处罚。 -/
def a27ResponseCompliance
    (breach12 breach13 breach15 stopped reported competentAuthorityPenalty : Bool) : Bool :=
  !(breach12 || breach13 || breach15) || (stopped && reported && competentAuthorityPenalty)

theorem a27AnyListedViolationTriggersResponse (breach12 breach13 breach15 : Bool)
    (violation : (breach12 || breach13 || breach15) = true) :
    a27ResponseCompliance breach12 breach13 breach15 true false true = false := by
  unfold a27ResponseCompliance
  rw [violation]
  rfl

example : a27ResponseCompliance false true false true true true = true := by decide
example : a27ResponseCompliance true false false false true true = false := by decide
```

</details>

> 第二十八条　国家机关及其工作人员、"三山"保护管理机构及其工作人员在"三山"保护工作中不履行相关职责，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 28 条 · 三山保护工作中的玩忽职守等及直接责任人员处分 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L311)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三山保护工作中的玩忽职守等及直接责任人员处分。国家机关和管理机构及其工作人员在保护工作中出现所列问题时，依法处分直接负责主管人员及其他直接责任人员。 -/
def a28DisciplineApplies
    (withinProtectionWork coveredBodyOrStaff omission abuse neglect favoritism supervisor otherDirect : Bool) : Bool :=
  withinProtectionWork && coveredBodyOrStaff && (omission || abuse || neglect || favoritism) &&
    (supervisor || otherDirect)

theorem a28DisciplineRequiresDirectResponsibility
    (withinProtectionWork coveredBodyOrStaff omission abuse neglect favoritism : Bool) :
    a28DisciplineApplies withinProtectionWork coveredBodyOrStaff omission abuse neglect favoritism
      false false = false := by
  simp [a28DisciplineApplies]

example : a28DisciplineApplies true true false false true false false true = true := by decide
example : a28DisciplineApplies true true false false true false false false = false := by decide
```

</details>

> 第二十九条　"三山"保护范围内的军事禁区和军事管理区范围的划定和保护，依据《中华人民共和国军事设施保护法》和国家有关规定执行。

[第 29 条 · 三山范围内的援引依据 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L330)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三山范围内的援引依据。仅检验本条明示的两类依据是否同时纳入。区域归属、事项和具体规范内容由外部核实。 -/
def a29RelevantReferences (inScope specialStatute nationalProvisions : Bool) : Bool :=
  inScope && specialStatute && nationalProvisions

theorem a29BothReferences (inScope specialStatute : Bool) :
    a29RelevantReferences inScope specialStatute false = false := by
  simp [a29RelevantReferences]
example : a29RelevantReferences true true true = true := by decide
example : a29RelevantReferences true false true = false := by decide
```

</details>

> 第三十条　本条例自2019年7月1[日起]{.mark}施行。

[第 30 条 · 何时开始施行 · 查看 Lean 形式化](韶关市皇岗山芙蓉山莲花山保护条例.lean#L344)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以八位年月日整数表示档案原文所载施行起点2019年7月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def a30ReachedEffectiveDate (yyyymmdd : Nat) : Bool := decide (20190701 ≤ yyyymmdd)

theorem a30EffectiveDateBoundary :
    a30ReachedEffectiveDate 20190701 = true ∧ a30ReachedEffectiveDate 20190630 = false := by decide

example : a30ReachedEffectiveDate 20190701 = true := by decide
example : a30ReachedEffectiveDate 20190630 = false := by decide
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

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [韶关市农村住房建设管理条例](原文/韶关市农村住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L32) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [6](韶关市农村住房建设管理条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L19) · [第 8 条 · 组织实施主体](条文补录2201.lean#L12) · [9](韶关市农村住房建设管理条例.lean#L26) · [第 10 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 11 条 · 并列义务](条文补录401.lean#L15) · [第 12 条 · 协调关系核对](条文补录2701.lean#L12) · [第 13 条 · 可选决策程序](条文补录3101.lean#L12) · [14](韶关市农村住房建设管理条例.lean#L42) · [第 15 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 16 条 · 无偿办理](条文补录1201.lean#L26) · [第 17 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 18 条 · 分句条件义务](条文补录601.lean#L27) · [第 19 条 · 条件禁止](条文补录401.lean#L28) · [第 20 条 · 并列两项任务](条文补录1101.lean#L39) · [第 21 条 · 任一情形](条文补录001.lean#L55) · [第 22 条 · 条件义务](条文补录401.lean#L41) · [第 23 条 · 阶段义务](条文补录501.lean#L15) · [第 24 条 · 条件许可行为](条文补录901.lean#L12) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 27 条 · 任一情形](条文补录001.lean#L76) · [第 28 条 · 制定文件](条文补录1601.lean#L12) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 30 条 · 并列原则核对](条文补录1401.lean#L13) · [第 31 条 · 禁止](行为规范001.lean#L23) · [32](韶关市农村住房建设管理条例.lean#L60) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 34 条 · 责令事项核对](条文补录2601.lean#L12) · [第 35 条 · 同版引款前件](条文补录10201.lean#L12) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 37 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 38 条 · 可选办理方式](条文补录3101.lean#L26) · [第 39 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 40 条 · 何时开始施行](条文补录001.lean#L93) |
| [韶关市农村消防条例](原文/韶关市农村消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965c6e2b8e1808) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [2](韶关市农村消防条例.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 分项义务](条文补录301.lean#L48) · [第 5 条 · 分项义务](条文补录301.lean#L70) · [第 6 条 · 分项义务](条文补录301.lean#L90) · [第 7 条 · 分项义务](条文补录301.lean#L111) · [第 8 条 · 分项义务](条文补录301.lean#L131) · [9](韶关市农村消防条例.lean#L27) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 11 条 · 标准规范核对](条文补录1401.lean#L26) · [第 12 条 · 加强工作](条文补录1701.lean#L38) · [第 13 条 · 加强工作](条文补录1701.lean#L51) · [第 14 条 · 并列两项任务](条文补录1101.lean#L52) · [第 15 条 · 义务](行为规范001.lean#L30) · [第 16 条 · 规定要求核对](条文补录1401.lean#L39) · [第 17 条 · 分项义务](条文补录301.lean#L151) · [18](韶关市农村消防条例.lean#L43) · [19](韶关市农村消防条例.lean#L62) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 21 条 · 禁止行为](条文补录001.lean#L106) · [第 22 条 · 及时办理](条文补录1201.lean#L52) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 24 条 · 罚款区间](数值规则.lean#L11) · [第 25 条 · 罚款区间](条文补录001.lean#L124) · [第 26 条 · 何时开始施行](条文补录001.lean#L138) |
| [韶关市制定地方性法规条例](原文/韶关市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 7 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 8 条 · 报告报送要求](条文补录2401.lean#L11) · [第 9 条 · 阶段义务](条文补录501.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L44) · [第 11 条 · 报告报送要求](条文补录2401.lean#L24) · [第 12 条 · 职责分工事项](条文补录801.lean#L71) · [第 13 条 · 制定编制主体](条文补录2201.lean#L38) · [第 14 条 · 义务](行为规范001.lean#L48) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 16 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 19 条 · 并列行为核对](条文补录2301.lean#L26) · [第 20 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L26) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 28 条 · 过半数](条文补录101.lean#L13) · [第 29 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 30 条 · 条件义务](条文补录401.lean#L54) · [第 31 条 · 并列行为核对](条文补录2301.lean#L40) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 34 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L12) · [36](韶关市制定地方性法规条例.lean#L45) · [第 37 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 38 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 39 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 40 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 41 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 42 条 · 派员职责核对](条文补录2801.lean#L52) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 44 条 · 阶段义务](条文补录501.lean#L41) · [第 45 条 · 听取职责核对](条文补录2801.lean#L65) · [第 46 条 · 报告报送要求](条文补录2401.lean#L37) · [第 47 条 · 报告报送要求](条文补录2401.lean#L50) · [48](韶关市制定地方性法规条例.lean#L13) · [第 49 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 50 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 51 条 · 过半数](条文补录101.lean#L26) · [第 52 条 · 可选决策程序](条文补录3101.lean#L96) · [第 53 条 · 可选决策程序](条文补录3101.lean#L110) · [第 54 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 55 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 56 条 · 日数余量](条文补录001.lean#L203) · [第 57 条 · 及时办理](条文补录1201.lean#L65) · [第 58 条 · 登记备案要求](条文补录2401.lean#L63) · [第 59 条 · 日数余量](条文补录001.lean#L217) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 61 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 62 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 63 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 64 条 · 过半数](条文补录101.lean#L39) · [第 65 条 · 日数余量](条文补录001.lean#L230) · [第 66 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 67 条 · 条件义务](条文补录401.lean#L67) · [第 68 条 · 报告报送要求](条文补录2401.lean#L76) · [第 69 条 · 条件义务](条文补录401.lean#L80) · [第 70 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 71 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 72 条 · 何时开始施行](条文补录14201.lean#L14) |
| [韶关市城市绿地管理条例](原文/韶关市城市绿地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L227) · [第 3 条 · 加强工作](条文补录1701.lean#L90) · [第 4 条 · 职责分工事项](条文补录801.lean#L86) · [第 5 条 · 办理管理主体](条文补录2201.lean#L51) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 7 条 · 社会公开](条文补录1201.lean#L78) · [第 8 条 · 规划方案核对](条文补录1401.lean#L91) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L40) · [10](韶关市城市绿地管理条例.lean#L11) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 13 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 15 条 · 层级履行核对](条文补录4701.lean#L28) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 19 条 · 日数余量](条文补录001.lean#L243) · [第 20 条 · 数量上限](条文补录101.lean#L53) · [第 21 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 22 条 · 义务](行为规范001.lean#L55) · [第 23 条 · 免费办理](条文补录1201.lean#L91) · [第 24 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 25 条 · 禁止行为](条文补录001.lean#L259) · [第 26 条 · 层级履行核对](条文补录4701.lean#L43) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 28 条 · 罚款区间](数值规则.lean#L37) · [第 29 条 · 何时开始施行](条文补录001.lean#L280) |
| [韶关市建筑垃圾管理条例](原文/韶关市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L244) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [6](韶关市建筑垃圾管理条例.lean#L11) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 及时办理](条文补录1201.lean#L104) · [第 10 条 · 明示途径核对](条文补录2701.lean#L38) · [第 11 条 · 义务](行为规范001.lean#L62) · [第 12 条 · 数量下限](条文补录101.lean#L65) · [第 13 条 · 分句条件义务](条文补录601.lean#L79) · [14](韶关市建筑垃圾管理条例.lean#L26) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 16 条 · 及时办理](条文补录1201.lean#L117) · [17](韶关市建筑垃圾管理条例.lean#L43) · [第 18 条 · 并列义务](条文补录401.lean#L93) · [第 19 条 · 并列行为核对](条文补录2301.lean#L54) · [第 20 条 · 分项义务](条文补录301.lean#L261) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 23 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 25 条 · 直接负责事项](条文补录801.lean#L116) · [第 26 条 · 直接负责事项](条文补录801.lean#L131) · [第 27 条 · 督促职责核对](条文补录2801.lean#L78) · [第 28 条 · 会同办理](条文补录1201.lean#L143) · [第 29 条 · 并列两项任务](条文补录1101.lean#L65) · [第 30 条 · 分句条件义务](条文补录601.lean#L105) · [第 31 条 · 普遍禁止](条文补录701.lean#L40) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 33 条 · 罚款区间](条文补录001.lean#L293) · [第 34 条 · 罚款区间](数值规则.lean#L52) · [第 35 条 · 罚款区间](条文补录001.lean#L307) · [第 36 条 · 责令事项核对](条文补录2601.lean#L26) · [第 37 条 · 罚款区间](条文补录001.lean#L321) · [第 38 条 · 罚款区间](条文补录001.lean#L335) · [第 39 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 41 条 · 何时开始施行](条文补录001.lean#L349) |
| [韶关市文明行为促进条例](原文/韶关市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L284) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 村居委员会职责](条文补录701.lean#L53) · [第 7 条 · 职责分工事项](条文补录801.lean#L146) · [8](韶关市文明行为促进条例.lean#L11) · [第 9 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 10 条 · 义务](行为规范001.lean#L69) · [第 11 条 · 义务](行为规范001.lean#L73) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L12) · [13](韶关市文明行为促进条例.lean#L30) · [14](韶关市文明行为促进条例.lean#L52) · [第 15 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 18 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 20 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 23 条 · 鼓励事项](条文补录1501.lean#L54) · [第 24 条 · 鼓励事项](条文补录1501.lean#L68) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 26 条 · 鼓励事项](条文补录1501.lean#L82) · [第 27 条 · 组织开展活动](条文补录1701.lean#L103) · [第 28 条 · 并列行为核对](条文补录2301.lean#L68) · [第 29 条 · 周期办理](条文补录1201.lean#L156) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 31 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 32 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 33 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 34 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 37 条 · 义务](行为规范001.lean#L77) · [第 38 条 · 开展活动](条文补录1701.lean#L116) · [第 39 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 40 条 · 普遍禁止](条文补录701.lean#L66) · [第 41 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 44 条 · 何时开始施行](条文补录001.lean#L362) |
| [韶关市烟花爆竹燃放安全管理条例](原文/韶关市烟花爆竹燃放安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686069dd7715a8) | 28 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [2](韶关市烟花爆竹燃放安全管理条例.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L79) · [4](韶关市烟花爆竹燃放安全管理条例.lean#L34) · [第 5 条 · 批准或同意等前提](条文补录501.lean#L54) · [6](韶关市烟花爆竹燃放安全管理条例.lean#L50) · [第 7 条 · 义务](行为规范001.lean#L84) · [8](韶关市烟花爆竹燃放安全管理条例.lean#L76) · [9](韶关市烟花爆竹燃放安全管理条例.lean#L100) · [第 10 条 · 义务](行为规范001.lean#L88) · [第 11 条 · 社会公开](条文补录1201.lean#L169) · [第 12 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 13 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [14](韶关市烟花爆竹燃放安全管理条例.lean#L121) · [15](韶关市烟花爆竹燃放安全管理条例.lean#L148) · [16](韶关市烟花爆竹燃放安全管理条例.lean#L175) · [17](韶关市烟花爆竹燃放安全管理条例.lean#L204) · [18](韶关市烟花爆竹燃放安全管理条例.lean#L238) · [19](韶关市烟花爆竹燃放安全管理条例.lean#L268) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 21 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L28) · [第 22 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 24 条 · 罚款区间](条文补录001.lean#L375) · [25](韶关市烟花爆竹燃放安全管理条例.lean#L296) · [第 26 条 · 罚款区间](数值规则.lean#L65) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 28 条 · 何时开始施行](条文补录14402.lean#L14) |
| [韶关市燃气管理条例](原文/韶关市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 加强工作](条文补录1701.lean#L129) · [第 4 条 · 职责分工事项](条文补录801.lean#L161) · [第 5 条 · 义务](行为规范001.lean#L95) · [第 6 条 · 义务](行为规范001.lean#L99) · [第 7 条 · 并列两项任务](条文补录1101.lean#L78) · [第 8 条 · 分句条件义务](条文补录601.lean#L118) · [第 9 条 · 规划方案核对](条文补录1401.lean#L104) · [第 10 条 · 层级履行核对](条文补录4701.lean#L58) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 12 条 · 并列义务](条文补录401.lean#L106) · [第 13 条 · 义务](行为规范001.lean#L103) · [第 14 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [15](韶关市燃气管理条例.lean#L11) · [第 16 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 17 条 · 禁止](行为规范001.lean#L107) · [第 18 条 · 全部条件](条文补录001.lean#L388) · [第 19 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 20 条 · 期限余量](数值规则.lean#L78) · [第 21 条 · 义务](行为规范001.lean#L111) · [第 22 条 · 分项义务](条文补录301.lean#L300) · [第 23 条 · 禁止行为](条文补录001.lean#L406) · [第 24 条 · 禁止行为](条文补录001.lean#L431) · [第 25 条 · 分项义务](条文补录301.lean#L321) · [第 26 条 · 数量下限](条文补录101.lean#L86) · [第 27 条 · 立即办理](条文补录1201.lean#L182) · [第 28 条 · 会同办理](条文补录1201.lean#L195) · [第 29 条 · 清单义务适用](条文补录2001.lean#L13) · [第 30 条 · 立即办理](条文补录1201.lean#L208) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 32 条 · 罚款区间](条文补录001.lean#L451) · [第 33 条 · 罚款区间](条文补录001.lean#L464) · [第 34 条 · 罚款区间](条文补录001.lean#L479) · [第 35 条 · 罚款区间](条文补录001.lean#L492) · [第 36 条 · 罚款区间](条文补录001.lean#L505) · [第 37 条 · 罚款上限](条文补录101.lean#L104) · [第 38 条 · 何时开始施行](条文补录001.lean#L522) |
| [韶关市皇岗山芙蓉山莲花山保护条例](原文/韶关市皇岗山芙蓉山莲花山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [2](韶关市皇岗山芙蓉山莲花山保护条例.lean#L11) · [3](韶关市皇岗山芙蓉山莲花山保护条例.lean#L29) · [4](韶关市皇岗山芙蓉山莲花山保护条例.lean#L45) · [第 5 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [6](韶关市皇岗山芙蓉山莲花山保护条例.lean#L71) · [第 7 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 8 条 · 权利行使者与适用条件](条文补录27201.lean#L30) · [9](韶关市皇岗山芙蓉山莲花山保护条例.lean#L92) · [第 10 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 11 条 · 数量下限](条文补录101.lean#L115) · [12](韶关市皇岗山芙蓉山莲花山保护条例.lean#L116) · [13](韶关市皇岗山芙蓉山莲花山保护条例.lean#L132) · [14](韶关市皇岗山芙蓉山莲花山保护条例.lean#L152) · [15](韶关市皇岗山芙蓉山莲花山保护条例.lean#L167) · [16](韶关市皇岗山芙蓉山莲花山保护条例.lean#L187) · [17](韶关市皇岗山芙蓉山莲花山保护条例.lean#L210) · [18](韶关市皇岗山芙蓉山莲花山保护条例.lean#L225) · [19](韶关市皇岗山芙蓉山莲花山保护条例.lean#L240) · [20](韶关市皇岗山芙蓉山莲花山保护条例.lean#L255) · [21](韶关市皇岗山芙蓉山莲花山保护条例.lean#L270) · [第 22 条 · 禁止行为](条文补录001.lean#L568) · [第 23 条 · 分项禁止](条文补录301.lean#L340) · [第 24 条 · 罚款区间](数值规则.lean#L109) · [第 25 条 · 罚款区间](条文补录001.lean#L587) · [第 26 条 · 罚款区间](条文补录001.lean#L600) · [27](韶关市皇岗山芙蓉山莲花山保护条例.lean#L292) · [28](韶关市皇岗山芙蓉山莲花山保护条例.lean#L311) · [29](韶关市皇岗山芙蓉山莲花山保护条例.lean#L330) · [30](韶关市皇岗山芙蓉山莲花山保护条例.lean#L344) |
| [韶关市红色资源保护条例](原文/韶关市红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01855675a52e6bdd) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L40) · [3](韶关市红色资源保护条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 6 条 · 直接负责事项](条文补录801.lean#L191) · [第 7 条 · 主体权利行使](条文补录901.lean#L38) · [第 8 条 · 层级履行核对](条文补录4701.lean#L73) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 10 条 · 义务](行为规范001.lean#L145) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 12 条 · 会同职责核对](条文补录2801.lean#L91) · [第 13 条 · 数量下限](条文补录101.lean#L129) · [第 14 条 · 条件义务](条文补录401.lean#L119) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 16 条 · 登记备案要求](条文补录2401.lean#L89) · [第 17 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 19 条 · 条件义务](条文补录401.lean#L132) · [第 20 条 · 规划方案核对](条文补录1401.lean#L130) · [第 21 条 · 条件义务](条文补录401.lean#L145) · [第 22 条 · 义务](行为规范001.lean#L149) · [第 23 条 · 许可条件与依据](条文补录2101.lean#L51) · [24](韶关市红色资源保护条例.lean#L31) · [第 25 条 · 分项义务](条文补录301.lean#L362) · [第 26 条 · 条件许可行为](条文补录901.lean#L51) · [27](韶关市红色资源保护条例.lean#L49) · [第 28 条 · 并列原则核对](条文补录1401.lean#L143) · [第 29 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L12) · [第 30 条 · 规划方案核对](条文补录1401.lean#L156) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 34 条 · 并列三项任务](条文补录1101.lean#L91) · [第 35 条 · 明确事项核对](条文补录3001.lean#L12) · [第 36 条 · 责令事项核对](条文补录2601.lean#L40) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 40 条 · 何时开始施行](条文补录001.lean#L614) |
| [韶关市野外用火管理条例](原文/韶关市野外用火管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f9293f426955) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L381) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [4](韶关市野外用火管理条例.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [6](韶关市野外用火管理条例.lean#L29) · [7](韶关市野外用火管理条例.lean#L46) · [第 8 条 · 义务](行为规范001.lean#L156) · [第 9 条 · 禁止行为](条文补录001.lean#L627) · [第 10 条 · 提前量](条文补录101.lean#L143) · [第 11 条 · 首项核对明列禁止](条文补录17501.lean#L33) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 13 条 · 县级以上职责](条文补录701.lean#L92) · [第 14 条 · 可选办理方式](条文补录3101.lean#L138) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 16 条 · 义务](行为规范001.lean#L160) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 18 条 · 罚款区间](条文补录001.lean#L647) · [第 19 条 · 罚款区间](数值规则.lean#L122) · [第 20 条 · 罚款区间](条文补录001.lean#L660) · [第 21 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 22 条 · 何时开始施行](条文补录001.lean#L674) |
| [韶关市传统村落保护条例](原文/韶关市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 8 条 · 行使条件与完整事项](条文补录2101.lean#L12) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 10 条 · 日数余量](条文补录001.lean#L14) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 12 条 · 普遍禁止](条文补录701.lean#L14) · [第 13 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 14 条 · 会同办理](条文补录1201.lean#L13) · [第 15 条 · 普遍禁止](条文补录701.lean#L27) · [第 16 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 17 条 · 并列行为核对](条文补录2301.lean#L12) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 20 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 21 条 · 分句条件义务](条文补录601.lean#L14) · [第 22 条 · 并列三项任务](条文补录1101.lean#L13) · [第 23 条 · 并列两项任务](条文补录1101.lean#L26) · [第 24 条 · 层级履行核对](条文补录4701.lean#L13) · [第 25 条 · 罚款区间](条文补录001.lean#L29) · [第 26 条 · 罚款区间](条文补录001.lean#L42) · [第 27 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L13) · [29](施行日期.lean#L1) |
| [韶关市农村饮用水水源保护条例](原文/韶关市农村饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957414a13605) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L37) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 组织开展活动](条文补录1701.lean#L64) · [第 7 条 · 主体许可行为](条文补录901.lean#L25) · [第 8 条 · 组织职责核对](条文补录2801.lean#L13) · [第 9 条 · 并列原则核对](条文补录1401.lean#L65) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 12 条 · 组织实施主体](条文补录2201.lean#L25) · [第 13 条 · 两项禁止](条文补录601.lean#L53) · [第 14 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 16 条 · 禁止行为](条文补录001.lean#L151) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 18 条 · 鼓励事项](条文补录1501.lean#L26) · [第 19 条 · 标准规范核对](条文补录1401.lean#L78) · [第 20 条 · 加强工作](条文补录1701.lean#L77) · [第 21 条 · 分项义务](条文补录301.lean#L172) · [第 22 条 · 分项义务](条文补录301.lean#L191) · [第 23 条 · 分项义务](条文补录301.lean#L209) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 27 条 · 制定文件](条文补录1601.lean#L51) · [第 28 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 30 条 · 罚款区间](数值规则.lean#L24) · [第 31 条 · 罚款区间](条文补录001.lean#L173) · [第 32 条 · 何时开始施行](条文补录001.lean#L190) |
| [韶关市珠玑古巷保护条例](原文/韶关市珠玑古巷保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5) | 31 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 义务](行为规范001.lean#L118) · [第 6 条 · 义务](行为规范001.lean#L122) · [第 7 条 · 直接负责事项](条文补录801.lean#L176) · [第 8 条 · 清单职责适用](条文补录2001.lean#L27) · [第 9 条 · 并列行为核对](条文补录2301.lean#L82) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L126) · [第 12 条 · 制定文件](条文补录1601.lean#L155) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 14 条 · 义务](行为规范001.lean#L130) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 17 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 18 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 21 条 · 义务](行为规范001.lean#L134) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 23 条 · 禁止行为](条文补录001.lean#L535) · [第 24 条 · 义务](行为规范001.lean#L138) · [第 25 条 · 制定文件](条文补录1601.lean#L168) · [第 26 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 27 条 · 鼓励事项](条文补录1501.lean#L96) · [第 28 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 29 条 · 同版引款前件](条文补录10201.lean#L30) · [第 30 条 · 罚款区间](数值规则.lean#L91) · [第 31 条 · 何时开始施行](条文补录001.lean#L555) |
