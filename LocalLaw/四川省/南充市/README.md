# 南充市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 581 / 581 个可计条号，其中 569 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [南充市《四川省嘉陵江流域生态环境保护条例》实施办法](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95)

索引公布日 2023-12-12，施行日 2024-01-01。

> 第九条　自然资源和规划、生态环境、农业农村、林业等主管部门应当开展生物多样性调查和评估，制定各自职责范围内的嘉陵江流域生物多样性保护方案，重点保护黑鹳、金雕、胭脂鱼、岩原鲤、水杉、苏铁等珍稀动植物，加大对水产种质资源保护区的保护力度，在嘉陵江流域科学开展人工增殖放流，开展野生动物及其栖息地保护；完善野外观测网络，加强生物疫源疫病监测站点建设，健全联防联控机制，严格防控生物疫病疫情和外来入侵物种。

[第 9 条 · 嘉陵江流域生物多样性保护方案的部门职责 · 查看 Lean 形式化](南充市《四川省嘉陵江流域生态环境保护条例》实施办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 嘉陵江流域生物多样性保护方案的部门职责。主管部门在各自职责范围内制定保护方案，方案编制与调查评估均属本条行政职责。 -/
def art9PlanningDuties (surveyed assessed planWithinRemit : Bool) : Bool :=
  surveyed && assessed && planWithinRemit

theorem art9_plan_requires_assessment (surveyed planWithinRemit : Bool) :
    art9PlanningDuties surveyed false planWithinRemit = false := by
  cases surveyed <;> rfl

example : art9PlanningDuties true true true = true := rfl
example : art9PlanningDuties true true false = false := rfl
```

</details>

### [南充市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e)

按索引 2025-04-07 公布版本，2025-04-07 施行。

> 第五十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 53 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](南充市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [南充市传统地方戏剧保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc)

索引公布日 2021-11-29，施行日 2022-01-01。

> 第十八条　鼓励和支持高等院校、中等职业教育学校与地方戏剧院（团、班）合作，建立学生实践基地及人才培养基地，开设传统地方戏剧传习班和创作、评论培训班，培养传统地方戏剧专业人才。

[第 18 条 · 院校与地方戏剧院团班合作的鼓励和支持范围 · 查看 Lean 形式化](南充市传统地方戏剧保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 院校与地方戏剧院团班合作的鼓励和支持范围。本条鼓励和支持高等院校或中等职业教育学校与地方戏剧院团班合作建设实践及人才培养基地或开办所列培训班。 -/
inductive Art18School where
  | higherEducation | secondaryVocational | other

inductive Art18Activity where
  | studentPractice | talentDevelopment | traditionTraining | creationTraining | criticismTraining

def art18SupportsCooperation (school : Art18School) (localOperaPartner : Bool)
    (activity : Art18Activity) : Bool :=
  match school, localOperaPartner, activity with
  | .other, _, _ => false
  | _, false, _ => false
  | _, true, _ => true

theorem art18_supported_activity_requires_troupe (school : Art18School) :
    art18SupportsCooperation school false .studentPractice = false := by
  cases school <;> rfl

example : art18SupportsCooperation .secondaryVocational true .criticismTraining = true := rfl
example : art18SupportsCooperation .other true .traditionTraining = false := rfl
```

</details>

### [南充市城市园林绿化条例](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c)

索引公布日 2024-08-01，施行日 2024-08-01。

> 第二十四条　任何单位和个人不得擅自移植、砍伐城市树木，因建设或者其他特殊情况需要移植、砍伐胸径六厘米以上树木的，应当按照下列规定办理：
> （一）一处移植或者砍伐树木不足三十株的，应当经城市园林绿化主管部门同意；
> （二）一处移植或者砍伐树木三十株以上的，经城市园林绿化主管部门同意后，报同级人民政府批准。
> 移植或者砍伐前款规定树木的，同一建设项目及其附属工程为一处，应当按照规划确定的范围一次性报批；必要时应当组织专家进行论证，或者召开听证会听取社会公众意见。

[第 24 条 · 建设或其他特殊情形下胸径六厘米以上城市树木的分级报批 · 查看 Lean 形式化](南充市城市园林绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设或其他特殊情形下胸径六厘米以上城市树木的分级报批。同一建设项目及其附属工程按一处汇总，三十株以下需绿化主管部门同意，三十株起还需同级政府批准。 -/
def art24HasRequiredApprovals (treesAtSite : Nat) (departmentConsent governmentApproval : Bool) : Prop :=
  departmentConsent = true ∧ (30 ≤ treesAtSite → governmentApproval = true)

theorem art24_thirty_trees_require_government_approval {treesAtSite : Nat}
    {departmentConsent governmentApproval : Bool}
    (hCount : 30 ≤ treesAtSite)
    (h : art24HasRequiredApprovals treesAtSite departmentConsent governmentApproval) :
    governmentApproval = true :=
  h.2 hCount

example : art24HasRequiredApprovals 29 true false := by
  unfold art24HasRequiredApprovals
  decide

example : ¬ art24HasRequiredApprovals 30 true false := by
  unfold art24HasRequiredApprovals
  decide
```

</details>

### [南充市城市道路车辆通行管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a)

索引公布日 2018-12-13，施行日 2019-03-01。

> 第四条　城市道路车辆通行管理应当坚持科学规划城市交通，合理配置道路资源；坚持绿色交通理念，优先发展公共交通；坚持以人为本，为公众提供便捷、高效的服务。

[第 4 条 · 城市交通管理原则 · 查看 Lean 形式化](南充市城市道路车辆通行管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市交通管理原则。道路资源应合理配置，公共交通应优先发展，并向公众提供便捷高效的服务 -/
def trafficPrinciples (planned allocated green publicTransitFirst convenient efficient : Bool) : Bool :=
  planned && allocated && green && publicTransitFirst && convenient && efficient
theorem serviceDoesNotReplaceTransitPriority (p a g : Bool) :
    trafficPrinciples p a g false true true = false := by simp [trafficPrinciples]
example : trafficPrinciples true true true true true true = true := rfl
example : trafficPrinciples true true false true true true = false := rfl
```

</details>

> 第八条　新建、改建、扩建城市道路时，交通信号灯、交通标志、交通标线等交通安全设施应当按照国家标准，与道路主体工程同时设计、同时施工、同时投入使用；交通安全设施经验收合格后，方可投入使用。
> 公安机关交通管理部门应当参与城市道路及其交通安全设施的规划、设计、建设和验收。

[第 8 条 · 道路交通安全设施的同步建设和投用 · 查看 Lean 形式化](南充市城市道路车辆通行管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路交通安全设施的同步建设和投用。设施须符合国家标准、随主体工程同步设计施工及投入使用，投用前须验收合格 -/
def facilitiesMayEnterUse (standard design construction commissioning accepted : Bool) : Bool :=
  standard && design && construction && commissioning && accepted
theorem acceptanceRequiredBeforeUse (s d c u : Bool) :
    facilitiesMayEnterUse s d c u false = false := by simp [facilitiesMayEnterUse]
example : facilitiesMayEnterUse true true true true true = true := rfl
example : facilitiesMayEnterUse true false true true true = false := rfl
```

</details>

> 第十二条　市城乡规划、交通运输、公安机关交通管理等部门应当按照职责分工，根据公共交通客运需求和道路通行情况，优化公交线路，合理布局公交站点，科学设置公交专用车道，构建公交优先体系。

[第 12 条 · 部门职责与公交优先规划 · 查看 Lean 形式化](南充市城市道路车辆通行管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门职责与公交优先规划。有关部门按分工，依据公交客运需求和道路通行情况安排线路、站点和专用车道 -/
def transitPlanning (responsibility demand roadConditions routes stops lanes : Bool) : Bool :=
  responsibility && demand && roadConditions && routes && stops && lanes
theorem roadConditionsAreRequired (r d : Bool) :
    transitPlanning r d false true true true = false := by simp [transitPlanning]
example : transitPlanning true true true true true true = true := rfl
example : transitPlanning true false true true true true = false := rfl
```

</details>

> 第十六条　城市道路范围内一般不设置停车泊位。有以下情形之一的，公安机关交通管理部门可以在不影响车辆、行人通行的情况下设置停车泊位：
> （一）停车泊位与停车需求矛盾突出的居住小区，其周边道路具备夜间时段性停车条件的；
> （二）停车需求集中但现有停车资源无法满足的学校、医院、商业中心等公共场所，其周边道路条件允许的；
> （三）停车资源严重不足区域的人行道范围内，条件允许且不影响行人正常行走的。

[第 16 条 · 城市道路设置停车泊位的例外 · 查看 Lean 形式化](南充市城市道路车辆通行管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路设置停车泊位的例外。车辆和行人通行不受影响，并满足居住小区夜间停车、公共场所停车或严重短缺区域人行道停车条件之一时，可设置泊位 -/
def roadParkingPermitted (vehicleClear pedestrianClear housingPressure nightConditions
    publicDemand publicRoadSuitable severeShortage sidewalkSuitable : Bool) : Bool :=
  vehicleClear && pedestrianClear &&
    ((housingPressure && nightConditions) || (publicDemand && publicRoadSuitable) ||
      (severeShortage && sidewalkSuitable))
theorem pedestrianInterferenceBlocksParking (v a b c d e f : Bool) :
    roadParkingPermitted v false a b c d e f = false := by simp [roadParkingPermitted]
example : roadParkingPermitted true true true true false false false false = true := rfl
example : roadParkingPermitted true true true false false false true false = false := rfl
```

</details>

> 第十八条　公安机关交通管理部门根据道路和交通流量的具体情况，可以对车辆采取疏导、限制通行、禁止通行等措施。
> 非紧急情况下，采取限制通行、禁止通行等措施的路段、时间以及车辆的种类、使用性质、动力类型等，由公安机关交通管理部门会同相关部门确定，经市人民政府批准后实施，并提前向社会公告，及时设置或者调整交通信号灯、交通标志、交通标线。

[第 18 条 · 非紧急限行和禁行程序 · 查看 Lean 形式化](南充市城市道路车辆通行管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非紧急限行和禁行程序。非紧急限行或禁行按道路和流量具体情况，会同有关部门确定，经市政府批准后实施，提前公告并及时设置或调整信号标志标线 -/
def nonEmergencyRestrictionCompliant (roadFlow jointDecision cityApproval priorNotice signals : Bool) : Bool :=
  roadFlow && jointDecision && cityApproval && priorNotice && signals
theorem noticeDoesNotReplaceApproval (r j s : Bool) :
    nonEmergencyRestrictionCompliant r j false true s = false := by simp [nonEmergencyRestrictionCompliant]
example : nonEmergencyRestrictionCompliant true true true true true = true := rfl
example : nonEmergencyRestrictionCompliant true true true false true = false := rfl
```

</details>

> 第二十一条　电动车应当经公安机关交通管理部门登记，取得行驶证和号牌后，方可上道路行驶；未经登记的电动车不得上道路行驶。
> 设计最高时速、空车质量、外形尺寸不符合电动自行车国家安全技术标准，且未列入国家工业和信息化部《道路机动车辆生产企业及产品公告》的两轮电动车，本条例实施前经公安机关交通管理部门登记的，可以上道路行驶；本条例实施后，不予登记。国家、省另有规定的，从其规定。

[第 21 条 · 未达标且未列目录的两轮电动车过渡规则 · 查看 Lean 形式化](南充市城市道路车辆通行管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未达标且未列目录的两轮电动车过渡规则。在国家、省无另行规定时，未达标且未列目录的两轮电动车以条例实施前登记为通行过渡条件，实施后不予登记 -/
def legacyElectricTravel (registeredBefore : Bool) : Bool × Bool :=
  (registeredBefore, false)
theorem legacyRegistrationAllowsTravelOnly :
    legacyElectricTravel true = (true, false) := rfl
example : (legacyElectricTravel true).1 = true := rfl
example : legacyElectricTravel false = (false, false) := rfl
```

</details>

> 第二十二条　已登记的电动车不得改变已登记的技术参数和外形结构，不得加装车厢、遮雨（阳）篷等。
> 邮政、快递、环卫等专用车辆应当按照公安机关交通管理部门的要求，采用统一的车体外观和标识。

[第 22 条 · 登记车辆禁止变更与专用车辆统一外观 · 查看 Lean 形式化](南充市城市道路车辆通行管理条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记车辆禁止变更与专用车辆统一外观。登记车辆不得改变登记参数及车体结构或违规加装，专用车辆还须采用部门要求的统一外观与标识 -/
def electricVehicleCompliant (parametersChanged structureChanged attachment
    special uniformBody uniformMark : Bool) : Bool :=
  !parametersChanged && !structureChanged && !attachment &&
    (!special || (uniformBody && uniformMark))
theorem specialAppearanceDoesNotAllowAddOns (p s : Bool) :
    electricVehicleCompliant p s true true true true = false := by simp [electricVehicleCompliant]
example : electricVehicleCompliant false false false true true true = true := rfl
example : electricVehicleCompliant false false false true true false = false := rfl
```

</details>

> 第二十六条　公安机关交通管理、城市管理等部门应当严格依法行使法定职权、履行法定职责、遵守法定程序，加强对执法人员的管理、教育和培训、考核，提高执法人员的素质和道路交通管理水平。

[第 26 条 · 交通管理执法及人员管理 · 查看 Lean 形式化](南充市城市道路车辆通行管理条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通管理执法及人员管理。主管部门依法用权、履责、遵守程序，并加强执法人员管理、教育培训和考核 -/
def trafficEnforcementCompliant (power duty procedure management training assessment : Bool) : Bool :=
  power && duty && procedure && management && training && assessment
theorem trainingDoesNotReplaceProcedure (p d m : Bool) :
    trafficEnforcementCompliant p d false m true true = false := by simp [trafficEnforcementCompliant]
example : trafficEnforcementCompliant true true true true true true = true := rfl
example : trafficEnforcementCompliant true true true true true false = false := rfl
```

</details>

> 第二十九条　违反本条例第十条规定，故意损毁、移动、涂改交通安全设施，造成危害后果，尚不构成犯罪的或者擅自设置交通标志以外的其他交通指引性标志标牌的，由公安机关交通管理部门处以一千元的罚款。

[第 29 条 · 交通安全设施违法的罚款 · 查看 Lean 形式化](南充市城市道路车辆通行管理条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通安全设施违法的罚款。故意损毁、移动或涂改造成危害后果且尚不构成犯罪，或者擅设其他交通指引标牌，处一千元罚款 -/
def facilityFine (intentionalInterference harmful criminal unauthorizedOtherSign : Bool) : Option Nat :=
  if unauthorizedOtherSign || (intentionalInterference && harmful && !criminal) then some 1000 else none
theorem unauthorizedSignsTriggerFine (i h c : Bool) : facilityFine i h c true = some 1000 := rfl
example : facilityFine true true false false = some 1000 := rfl
example : facilityFine true true true false = none := rfl
```

</details>

> 第三十一条　违反本条例第十三条第三款规定，擅自占用公交专用车道的，由公安机关交通管理部门处以一百元的罚款。

[第 31 条 · 擅占公交专用车道的罚款 · 查看 Lean 形式化](南充市城市道路车辆通行管理条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅占公交专用车道的罚款。擅自占用公交专用车道，处一百元罚款 -/
def busLaneFine (occupied authorized : Bool) : Option Nat :=
  if occupied && !authorized then some 100 else none
theorem authorizedBusLaneUseHasNoFine (occupied : Bool) : busLaneFine occupied true = none := by
  simp [busLaneFine]
example : busLaneFine true false = some 100 := rfl
example : busLaneFine false false = none := rfl
```

</details>

> 第三十二条　违反本条例第十四条第二款规定，公共汽车不按照规定进出站点或者在站点以外路段上下乘客的，由公安机关交通管理部门处以五十元的罚款。

[第 32 条 · 公交车辆进出站及上下乘客规则 · 查看 Lean 形式化](南充市城市道路车辆通行管理条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公交车辆进出站及上下乘客规则。公共汽车不按规定进出站点或者在站点外上下乘客，处五十元罚款 -/
def busStopFine (entryExitCompliant offStopBoardingOrAlighting : Bool) : Option Nat :=
  if !entryExitCompliant || offStopBoardingOrAlighting then some 50 else none
theorem offStopBoardingAloneTriggersFine : busStopFine true true = some 50 := rfl
example : busStopFine false false = some 50 := rfl
example : busStopFine true false = none := rfl
```

</details>

> 第三十六条　违反本条例第二十三条第二款规定，驾驶人有下列行为之一的，由公安机关交通管理部门责令改正，情节轻微的，处以警告；情节较重的，处以五十元的罚款:
> （一）未悬挂号牌上道路行驶，不按规定安装号牌，故意遮挡、污损号牌或者套用、挪用其他车辆号牌的；
> （二）不按照交通信号规定通行的；
> （三）不按照规定的路段或者时间通行的；
> （四）逆向行驶、超速行驶或者不按照规定的车道行驶的。
> 驾驶人有前款规定的行为，造成交通事故的，依法承担相应的法律责任。

[第 36 条 · 驾驶人违法的分级处置 · 查看 Lean 形式化](南充市城市道路车辆通行管理条例.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 驾驶人违法的分级处置。号牌、信号、路段时段及驾驶方向、速度和车道方面的列举违法应责令改正，轻微警告、较重罚五十元，造成事故依法承担相应责任 -/
inductive DriverSanction where
  | warning | fine (yuan : Nat)
def driverResponse (plate signal placeOrTime driving serious accidentCaused : Bool) :
    Bool × Option DriverSanction × Bool :=
  if plate || signal || placeOrTime || driving then
    (true, some (if serious then .fine 50 else .warning), accidentCaused)
  else (false, none, false)
theorem warningCanAccompanyAccidentLiability (s p d : Bool) :
    driverResponse true s p d false true = (true, some .warning, true) := rfl
example : driverResponse false false false true true false = (true, some (.fine 50), false) := rfl
example : driverResponse false false false false true true = (false, none, false) := rfl
```

</details>

> 第三十七条　依法履行公职的人员不履行或者不依法履行城市道路车辆通行管理职责的，由主管部门视情节予以批评教育、责令改正、给予处分。

[第 37 条 · 公职人员失职与主管部门处置 · 查看 Lean 形式化](南充市城市道路车辆通行管理条例.lean#L175)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公职人员失职与主管部门处置。依法履行公职人员不履行或不依法履行交通管理职责，由主管部门视情节处理 -/
def trafficDutyReview (publicOfficer performed lawful : Bool) : Bool :=
  publicOfficer && (!performed || !lawful)
theorem unlawfulPerformanceTriggersReview : trafficDutyReview true true false = true := rfl
example : trafficDutyReview true false true = true := rfl
example : trafficDutyReview true true true = false := rfl
```

</details>

### [南充市城镇环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第三十四条　工业垃圾、医疗垃圾及其他有毒、有害废弃物，按照国家规定的标准分类处置。

[第 34 条 · 列举三类废弃物的分类处置行政要求 · 查看 Lean 形式化](南充市城镇环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举三类废弃物的分类处置行政要求。工业垃圾、医疗垃圾及其他有毒有害废弃物须按国家规定标准分类处置。以布尔值抽象记录是否合规。 -/
inductive Art34Waste where
  | industrial
  | medical
  | otherToxicOrHarmful
  | unlisted
  deriving DecidableEq

def art34PassesRequirement (kind : Art34Waste) (classifiedByNationalStandard : Bool) : Bool :=
  match kind with
  | .industrial | .medical | .otherToxicOrHarmful => classifiedByNationalStandard
  | .unlisted => true

theorem coveredWasteFailsWithoutStandard (kind : Art34Waste)
    (covered : kind ≠ .unlisted) : art34PassesRequirement kind false = false := by
  cases kind <;> simp_all [art34PassesRequirement]

example : art34PassesRequirement .industrial true = true := by decide
example : art34PassesRequirement .medical false = false := by decide
example : art34PassesRequirement .otherToxicOrHarmful false = false := by decide
example : art34PassesRequirement .unlisted false = true := by decide
```

</details>

> 第五十二条　本条例自2017年12月1日起。

[第 52 条 · 条文所载起算日期 · 查看 Lean 形式化](南充市城镇环境卫生管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所载起算日期。以有效公历日期的年月日整数编码比较，起点为2017年12月1日。 -/
def art52ReachedStatedStart (calendarDateCode : Nat) : Prop :=
  20171201 ≤ calendarDateCode

theorem statedStartIncludesFirstDayExcludesPredecessor :
    art52ReachedStatedStart 20171201 ∧ ¬ art52ReachedStatedStart 20171130 := by
  unfold art52ReachedStatedStart
  decide

example : art52ReachedStatedStart 20171201 := by
  unfold art52ReachedStatedStart
  decide
example : ¬ art52ReachedStatedStart 20171130 := by
  unfold art52ReachedStatedStart
  decide
```

</details>

### [南充市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03)

索引公布日 2025-10-11，施行日 2025-12-01。

> 第八条　鼓励下列文明行为：
> （一）见义勇为、救死扶伤、紧急救助；
> （二）无偿献血，捐献造血干细胞、人体组织、遗体器官和遗体；
> （三）参与扶贫济困、扶老救孤、助残助学、赈灾救助等公益活动；
> （四）参加文明风尚、生态环保和社会治理等志愿服务活动；
> （五）参与法治宣传和法律援助活动；
> （六）保护传承红色资源，传扬朱德、张澜、罗瑞卿、张思德等革命先辈事迹，弘扬红色文化，传承红色基因；
> （七）弘扬崇德治家、廉洁齐家、实干兴家的清廉文明家风；
> （八）其他促进社会文明的行为。

[第 8 条 · 公益、志愿服务及法律援助的鼓励 · 查看 Lean 形式化](南充市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益、志愿服务及法律援助的鼓励。公益活动、志愿服务、法治宣传和法律援助等各自属于鼓励范围 -/
def civicParticipationEncouraged (charity volunteering legalEducation legalAid : Bool) : Bool :=
  charity || volunteering || legalEducation || legalAid
theorem legalAidIndependentlyEncouraged (c v e : Bool) :
    civicParticipationEncouraged c v e true = true := by simp [civicParticipationEncouraged]
example : civicParticipationEncouraged false true false false = true := rfl
example : civicParticipationEncouraged false false false false = false := rfl
```

</details>

> 第十一条　在维护公共卫生方面，遵守下列行为规范：
> （一）在公共场所咳嗽、打喷嚏自觉遮掩口鼻，患有传染性呼吸道疾病时主动佩戴口罩；
> （二）履行传染病防控义务，主动配合执行预防、控制或者其他应急措施；
> （三）遵从公共场所控制吸烟相关规定和禁烟标识引导；
> （四）维护公共场所干净、整洁，爱护和合理使用公共卫生设施；
> （五）文明如厕，维护公共厕所卫生；
> （六）其他维护公共卫生的行为规范。

[第 11 条 · 公共场所控烟及环境卫生 · 查看 Lean 形式化](南充市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所控烟及环境卫生。遵守公共场所控烟规定和禁烟标识引导，保持公共场所干净整洁并爱护和合理使用公共卫生设施 -/
def publicHygiene (smokingRules signs clean intact reasonableUse : Bool) : Bool :=
  smokingRules && signs && clean && intact && reasonableUse
theorem cleanlinessDoesNotReplaceSmokingCompliance (s i r : Bool) :
    publicHygiene s false true i r = false := by simp [publicHygiene]
example : publicHygiene true true true true true = true := rfl
example : publicHygiene true true true true false = false := rfl
```

</details>

> 第十二条　在维护城乡社区和谐方面，遵守下列行为规范：
> （一）遵守村规民约、居民公约、管理规约，配合村（居）民委员会、物业服务人依法依规开展工作；
> （二）避免干扰邻居正常生活，友善处理邻里关系；
> （三）合理安全使用公共空间和公用设施设备；
> （四）规范有序停放车辆，在指定位置充电、换电；
> （五）按照规定分类投放生活垃圾和定点投放建筑垃圾，爱护公共环境；
> （六）按照规定为宠物接种疫苗，携带宠物外出时采取使用牵引绳、嘴套等安全措施，及时清理宠物粪便等废弃物；
> （七）其他维护城乡社区和谐的行为规范。

[第 12 条 · 社区垃圾投放与车辆停放充换电 · 查看 Lean 形式化](南充市文明行为促进条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区垃圾投放与车辆停放充换电。生活垃圾按规定分类投放，建筑垃圾定点投放，车辆有序停放，在指定位置充换电 -/
def communityDisposal (householdSorted constructionAtSite parked chargingAtSite : Bool) : Bool :=
  householdSorted && constructionAtSite && parked && chargingAtSite
theorem householdSortingDoesNotReplaceConstructionDisposal (p c : Bool) :
    communityDisposal true false p c = false := rfl
example : communityDisposal true true true true = true := rfl
example : communityDisposal true true true false = false := rfl
```

</details>

> 第十三条　在文明出行方面，遵守下列行为规范：
> （一）遵守交通规则，按照交通信号灯、标志、标线指示和交通警察指挥通行；
> （二）驾驶车辆在道路出入口和拥堵缓行路段时，互相礼让、有序交替通行，行经人行横道礼让行人；
> （三）机动车、非机动车、行人分道通行，车辆上下人时规范停靠，避免妨碍通行；
> （四）主动避让执行紧急任务的车辆，驾车通过积水、泥泞或者扬尘路段时低速慢行；
> （五）驾驶和乘坐摩托车、电动自行车时佩戴安全头盔；
> （六）乘坐公共交通工具遵从乘车秩序，主动为老弱病残孕让座；
> （七）爱护共享车辆，规范使用，有序停放；
> （八）其他符合文明出行的行为规范。

[第 13 条 · 车辆礼让、交替通行与人行横道 · 查看 Lean 形式化](南充市文明行为促进条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆礼让、交替通行与人行横道。道路出入口和拥堵缓行路段应相互礼让并有序交替通行，行经人行横道应礼让行人 -/
def yieldingCompliant (entranceOrCongested crosswalk courtesy alternates yieldsToPedestrians : Bool) : Bool :=
  (!entranceOrCongested || (courtesy && alternates)) &&
    (!crosswalk || yieldsToPedestrians)
theorem alternationDoesNotReplaceCrosswalkYield :
    yieldingCompliant true true true true false = false := rfl
example : yieldingCompliant true true true true true = true := rfl
example : yieldingCompliant true false true false true = false := rfl
```

</details>

> 第十四条　在文明旅游方面，遵守下列行为规范：
> （一）尊重当地风俗习惯、文化传统和宗教信仰；
> （二）遵守旅游场所管理规定，爱护文物古迹、自然风貌、旅游设施设备等文化旅游资源；
> （三）开展野外宿营、郊游踏青等户外活动，自觉清理产生的垃圾，消除火灾隐患；
> （四）遵守出国（境）旅游行为指南和当地法律法规，自觉抵制损害国家形象的行为；
> （五）其他符合文明旅游的行为规范。

[第 14 条 · 旅游场所规范及户外活动垃圾和火灾隐患 · 查看 Lean 形式化](南充市文明行为促进条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游场所规范及户外活动垃圾和火灾隐患。遵守场所管理规定并爱护旅游资源，户外活动须清理产生的垃圾并消除火灾隐患 -/
def tourismSiteCompliant (siteRules resourcesProtected outdoors wasteRemoved fireHazardsCleared : Bool) : Bool :=
  siteRules && resourcesProtected && (!outdoors || (wasteRemoved && fireHazardsCleared))
theorem wasteCleanupDoesNotReplaceFirePrevention (s r : Bool) :
    tourismSiteCompliant s r true true false = false := by simp [tourismSiteCompliant]
example : tourismSiteCompliant true true true true true = true := rfl
example : tourismSiteCompliant true true true false true = false := rfl
```

</details>

> 第十五条　在校园文明方面，遵守下列行为规范：
> （一）恪守师德，规范教学言行，关心爱护学生身心健康；
> （二）遵守学生守则，践行文明礼仪，尊敬师长，团结同学；
> （三）爱护校园环境和教学设施，遵守教学秩序；
> （四）维护校园平安，防止、抵制学生欺凌和校园暴力；
> （五）其他符合校园文明的行为规范。

[第 15 条 · 校园环境、教学设施及教学秩序 · 查看 Lean 形式化](南充市文明行为促进条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校园环境、教学设施及教学秩序。爱护校园环境和教学设施并遵守教学秩序 -/
def campusCare (environment facilities teachingOrder : Bool) : Bool :=
  environment && facilities && teachingOrder
theorem careOfFacilitiesDoesNotReplaceOrder :
    campusCare true true false = false := rfl
example : campusCare true true true = true := rfl
example : campusCare true false true = false := rfl
```

</details>

> 第十六条　在网络文明方面，遵守下列行为规范：
> （一）文明上网，理性表达，维护安全、健康和清朗的网络环境；
> （二）尊重他人隐私以及其他合法权益，抵制谩骂、侮辱、诽谤、恐吓等网络暴力行为；
> （三）自觉抵制网络谣言和恐怖、暴力、迷信、低俗、色情、赌博等不良信息；
> （四）互联网直播应当遵从公序良俗，保持良好声屏形象，文明互动、理性消费；
> （五）其他符合网络活动要求的行为规范。

[第 16 条 · 互联网直播文明规范 · 查看 Lean 形式化](南充市文明行为促进条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 互联网直播文明规范。直播遵从公序良俗，保持良好声屏形象，文明互动并理性消费 -/
def livestreamCompliant (livestream publicMorals presentation interaction consumption : Bool) : Bool :=
  !livestream || (publicMorals && presentation && interaction && consumption)
theorem civilInteractionDoesNotReplacePublicMorals (presentation : Bool) :
    livestreamCompliant true false presentation true true = false := rfl
example : livestreamCompliant true true true true true = true := rfl
example : livestreamCompliant true true false true true = false := rfl
```

</details>

> 第二十九条　市、县（市、区）人民政府及其有关部门应当科学规划、合理布局，建设完善和维护更新下列基础设施：
> （一）朱德同志故居纪念馆、张澜故（旧）居、罗瑞卿纪念馆、张思德纪念馆、南充革命烈士纪念馆等爱国主义教育基地和国防教育基地；
> （二）公共交通场站、道路、桥梁、隧道、交通信号、交通标志标线、“礼让行人”标识等交通设施；
> （三）非机动车道、过街天桥、地下通道、窨井盖、道路照明、停车场及其充电桩等市政设施；
> （四）盲道、无障碍坡道、电梯等设施以及公共聚集场所的急救设施；
> （五）体育场（馆）、文化馆（站）、图书馆、博物馆和影剧院等公共文化设施；
> （六）公园、广场、社区等公共场所的休闲健身娱乐设施；
> （七）其他与文明行为促进有关的基础设施。

[第 29 条 · 文明促进设施的建设与维护 · 查看 Lean 形式化](南充市文明行为促进条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明促进设施的建设与维护。对列举的公共交通、市政、无障碍、公共文化、休闲健身等基础设施，政府及有关部门应科学规划、合理布局、建设完善、维护更新 -/
def infrastructureCompliant (covered planned sited built maintained updated : Bool) : Bool :=
  !covered || (planned && sited && built && maintained && updated)
theorem constructionDoesNotReplaceMaintenance (p s u : Bool) :
    infrastructureCompliant true p s true false u = false := by simp [infrastructureCompliant]
example : infrastructureCompliant true true true true true true = true := rfl
example : infrastructureCompliant true true true true true false = false := rfl
```

</details>

> 第三十四条　任何单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻，对不听劝阻的可以向有关部门投诉、举报。

[第 34 条 · 文明促进中的建议、劝阻和投诉举报 · 查看 Lean 形式化](南充市文明行为促进条例.lean#L159)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明促进中的建议、劝阻和投诉举报。单位和个人可提意见建议并劝阻不文明行为，对不听劝阻的可向有关部门投诉、举报 -/
def civicRemedies (uncivil ignoredPersuasion : Bool) : Bool × Bool × Bool :=
  (true, uncivil, uncivil && ignoredPersuasion)
theorem suggestionsIndependentOfIgnoredPersuasion (u i : Bool) :
    (civicRemedies u i).1 = true := rfl
example : civicRemedies true true = (true, true, true) := rfl
example : civicRemedies true false = (true, true, false) := rfl
```

</details>

### [南充市朱德纪念地保护条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89)

索引公布日 2026-09-29，施行日 2026-12-01。

> 第十条　朱德纪念地依据资源保护价值和实际保护需求，划分为一级、二级、三级保护区。

[第 10 条 · 朱德纪念地保护区的分级与划分依据 · 查看 Lean 形式化](南充市朱德纪念地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 朱德纪念地保护区的分级与划分依据。按资源保护价值和实际保护需求划分一级、二级和三级保护区。 -/
def art10ValidDesignation (level : Nat) (valueConsidered needConsidered : Bool) : Prop :=
  1 ≤ level ∧ level ≤ 3 ∧ valueConsidered = true ∧ needConsidered = true

theorem art10_valid_designation_uses_both_factors {level : Nat}
    {valueConsidered needConsidered : Bool}
    (h : art10ValidDesignation level valueConsidered needConsidered) :
    valueConsidered = true ∧ needConsidered = true :=
  h.2.2

example : art10ValidDesignation 3 true true := by unfold art10ValidDesignation; decide
example : ¬ art10ValidDesignation 4 true true := by unfold art10ValidDesignation; decide
```

</details>

> 第十二条　二级保护区应当限制建设，建设项目应当符合规划要求，其形态、高度、体量、风格及色彩，应当与朱德纪念地的整体环境和历史风貌相协调。

[第 12 条 · 二级保护区建设项目的规划与协调条件 · 查看 Lean 形式化](南充市朱德纪念地保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二级保护区建设项目的规划与协调条件。二级保护区限制建设，建设项目须符合规划且其形态、高度、体量、风格和色彩均与整体环境及历史风貌协调。 -/
def art12ProjectMeetsConditions (planned form height volume style color : Bool) : Prop :=
  planned = true ∧ form = true ∧ height = true ∧ volume = true ∧ style = true ∧ color = true

theorem art12_project_requires_plan_and_height {planned form height volume style color : Bool}
    (h : art12ProjectMeetsConditions planned form height volume style color) :
    planned = true ∧ height = true :=
  ⟨h.1, h.2.2.1⟩

example : art12ProjectMeetsConditions true true true true true true := by
  unfold art12ProjectMeetsConditions
  decide

example : ¬ art12ProjectMeetsConditions true true false true true true := by
  unfold art12ProjectMeetsConditions
  decide
```

</details>

> 第二十六条　本条例自2026年12月1日起施行。

[第 26 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [南充市生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a)

索引公布日 2024-12-13，施行日 2025-03-01。

> 第四条　生活垃圾管理坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则，建立法治与德治相结合的治理模式，逐步提高生活垃圾减量化、资源化和无害化水平。

[第 4 条 · 生活垃圾治理原则与治理模式 · 查看 Lean 形式化](南充市生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾治理原则与治理模式。政府推动与全民参与并行，实行城乡统筹、因地制宜和简便易行，并结合法治与德治 -/
def wasteGovernance (government participation integrated adapted simple law moral : Bool) : Bool :=
  government && participation && integrated && adapted && simple && law && moral
theorem participationDoesNotReplaceGovernance (g i a s m : Bool) :
    wasteGovernance g true i a s false m = false := by simp [wasteGovernance]
example : wasteGovernance true true true true true true true = true := rfl
example : wasteGovernance true true true true true true false = false := rfl
```

</details>

> 第七条　农村地区的生活垃圾实行户分类投放、村分类收集、乡（镇）分类转运、区域分类处理的方式，纳入城镇生活垃圾管理系统。
> 农村家庭产生的厨余垃圾，鼓励因地制宜采用生物处理等方式综合利用。

[第 7 条 · 农村生活垃圾分类管理链条 · 查看 Lean 形式化](南充市生活垃圾管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村生活垃圾分类管理链条。依次落实户分类投放、村分类收集、乡镇分类转运和区域分类处理，并纳入城镇系统 -/
def ruralWasteChain (household village township region urbanSystem : Bool) : Bool :=
  household && village && township && region && urbanSystem
theorem classificationStillRequiresIntegration :
    ruralWasteChain true true true true false = false := rfl
example : ruralWasteChain true true true true true = true := rfl
example : ruralWasteChain true true false true true = false := rfl
```

</details>

> 第二十四条　生活垃圾应当按照下列规定进行分类处理，防止造成二次污染：
> （一）可回收物由再生资源回收利用单位进行回收利用；
> （二）有害垃圾按照国家和省有关规定进行无害化处理；属于危险废物的，按照危险废物有关的规定处置；
> （三）厨余垃圾由具备相应资质的单位或者采用产沼、堆肥等方式进行资源化利用或者无害化处理；
> （四）其他垃圾由具有相应资质条件的生活垃圾处理单位采取焚烧发电等方式进行无害化处理；
> （五）大件生活垃圾应当进行分拣、拆解，不能资源化利用的，应当进行无害化处理。
> 鼓励生活垃圾处理单位采用高于国家标准或者行业标准的先进处理技术。

[第 24 条 · 可回收物与大件生活垃圾处理 · 查看 Lean 形式化](南充市生活垃圾管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可回收物与大件生活垃圾处理。再生资源回收利用单位回收利用可回收物，大件垃圾应分拣拆解，不能资源化的应无害化处理 -/
def recyclingCompliant (recyclingUnit reused : Bool) : Bool := recyclingUnit && reused
def bulkyDisposalCompliant (sorted dismantled recoverable harmless : Bool) : Bool :=
  sorted && dismantled && (recoverable || harmless)
theorem unrecoverableBulkyWasteRequiresSafeDisposal (s d : Bool) :
    bulkyDisposalCompliant s d false false = false := by simp [bulkyDisposalCompliant]
example : bulkyDisposalCompliant true true false true = true := rfl
example : bulkyDisposalCompliant true false false true = false := rfl
example : recyclingCompliant true true = true := rfl
example : recyclingCompliant false true = false := rfl
```

</details>

> 第二十六条　城市管理主管部门可以通过招标等公平竞争方式确定符合资质要求的单位参与辖区内生活垃圾经营性清扫、收集、运输、处理。
> 从事生活垃圾经营性清扫、收集、运输和处理的单位，应当按照国家有关规定取得收集、运输和处理服务许可，遵行有关技术标准、行业规范、操作规程以及服务协议约定。

[第 26 条 · 经营性垃圾服务的单位选择与服务规范 · 查看 Lean 形式化](南充市生活垃圾管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营性垃圾服务的单位选择与服务规范。城管主管部门可经公平竞争选定具备资质的单位，经营单位应依法取得许可并遵循适用规范及服务协议 -/
def selectionPermitted (fairCompetition qualified : Bool) : Bool := fairCompetition && qualified
def wasteServiceCompliant (licensed standards industryRules procedures agreement : Bool) : Bool :=
  licensed && standards && industryRules && procedures && agreement
theorem selectionDoesNotReplaceServiceLicense (s i p a : Bool) :
    selectionPermitted true true = true ∧ wasteServiceCompliant false s i p a = false :=
  ⟨rfl, rfl⟩
example : wasteServiceCompliant true true true true true = true := rfl
example : wasteServiceCompliant true true true true false = false := rfl
```

</details>

### [南充市红色资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60)

索引公布日 2022-12-05，施行日 2023-01-01。

> 第三条　本条例所称红色资源，是指五四运动以来，中国共产党领导各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、纪念意义、教育意义的下列物质资源和精神资源：
> （一）重要机构、重要会议、重要事件、重要战斗的旧址、遗址、遗迹，重大工程及其设施等；
> （二）重要人物和具有重要影响力的英雄烈士的出生地、故居、旧居、活动地、殉难地等；
> （三）烈士陵园、烈士墓、烈士骨灰堂、烈士英名墙、纪念堂馆、纪念碑亭、纪念塔祠、纪念塑像、纪念广场等设施；
> （四）与（一）（二）（三）项红色资源相关的代表性实物；
> （五）重要文件、报刊、著作、手（文）稿、标语、口述历史、回忆录等资料档案；
> （六）在不同历史时期形成的激发爱党爱国热情、坚定理想信念、激励斗争奋斗、促进创新创造的代表性精神资源；
> （七）其他具有代表性的红色资源。

[第 3 条 · 时间、形成背景与资源类别 · 查看 Lean 形式化](南充市红色资源保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 时间、形成背景与资源类别。五四运动以来在中国共产党领导各族人民的历史进程中形成、具有规定价值和意义且属于列举类别的资源纳入定义 -/
inductive ResourceKind where
  | site | personSite | memorial | representativeObject | archive | spiritual | otherRepresentative
def redResource (_ : ResourceKind) (sinceMayFourth led historical memorial educational : Bool) : Bool :=
  sinceMayFourth && led && historical && memorial && educational
theorem outsideLeadershipIsExcluded (kind : ResourceKind) (s h m e : Bool) :
    redResource kind s false h m e = false := by cases s <;> rfl
example : redResource .archive true true true true true = true := rfl
example : redResource .memorial false true true true true = false := rfl
```

</details>

> 第十四条　对存在坍塌、损毁和灭失等危险情况的红色物质资源应当进行抢救性保护。
> 对老党员、老干部、老战士等革命前辈的口述历史、回忆录等，应当抢救性录制、收集和保存。

[第 14 条 · 抢救性保护及口述资料保存 · 查看 Lean 形式化](南充市红色资源保护传承条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抢救性保护及口述资料保存。面临坍塌、损毁或灭失等危险的物质资源应抢救，革命前辈口述历史等应抢救性录制、收集和保存 -/
def rescueDuties (endangeredMaterial revolutionaryOralRecord : Bool) : Bool × Bool :=
  (endangeredMaterial, revolutionaryOralRecord)
theorem oralPreservationIndependentOfPhysicalRisk (risk : Bool) :
    (rescueDuties risk true).2 = true := rfl
example : rescueDuties true true = (true, true) := rfl
example : rescueDuties false false = (false, false) := rfl
```

</details>

> 第十五条　对属于本条例第三条（一）（二）（三）项的红色资源并列入红色资源名录的，实行下列保护措施：
> （一）建立健全安全防护和消防管理制度，落实防火、防盗、防雷、防水、防损坏等保护措施；
> （二）开展日常巡查、保养维护、监测评估，发现违法活动、险情或者隐患，立即向相关部门报告，并及时采取相应控制措施；
> （三）保持原有风貌和历史格局；
> （四）保持庄严肃穆的氛围和整洁的环境；
> （五）不得擅自改建、扩建、迁移、拆除；
> （六）其他有利于保护的措施。

[第 15 条 · 前三类入录资源的风貌、环境及变更限制 · 查看 Lean 形式化](南充市红色资源保护传承条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前三类入录资源的风貌、环境及变更限制。前三类入录资源应保持原有风貌和历史格局、保持庄严整洁，不得擅自改建、扩建、迁移或拆除 -/
def sitePreservationCompliant (firstThree listed style layout solemn clean unauthorizedChange : Bool) : Bool :=
  !(firstThree && listed) || (style && layout && solemn && clean && !unauthorizedChange)
theorem listedSitesRejectUnauthorizedChanges (s l m c : Bool) :
    sitePreservationCompliant true true s l m c true = false := by
  simp [sitePreservationCompliant]
example : sitePreservationCompliant true true true true true true false = true := rfl
example : sitePreservationCompliant true true true false true true false = false := rfl
```

</details>

> 第十八条　对属于本条例第三条（四）（五）项的红色资源并列入红色资源名录的，根据红色资源不同的属性，制定相应的保护管理制度，实行下列保护措施：
> （一）配备确保安全的防火、防盗、防尘、防潮、防光、防高温、防有害生物、防有害气体的条件和设施；
> （二）合理配备适应现代化管理的技术设备；
> （三）对出现霉烂、虫蛀、破损、字迹褪变等问题的文献资料，以及出现粘连、发黄、褪色、磁化等问题的声像资料，及时采取有效措施进行抢救和保护；
> （四）对零散的红色物质资源依法实行集中保护管理；
> （五）其他有利于保护的措施。

[第 18 条 · 入录实物与资料的分类管理 · 查看 Lean 形式化](南充市红色资源保护传承条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 入录实物与资料的分类管理。第四、五项入录资源按属性设立管理制度，零散物质资源依法集中保护管理 -/
def archiveManagementCompliant (fourthOrFifth listed tailoredPolicy scattered centralized : Bool) : Bool :=
  !(fourthOrFifth && listed) || (tailoredPolicy && (!scattered || centralized))
theorem centralizationDoesNotReplacePolicy (scattered : Bool) :
    archiveManagementCompliant true true false scattered true = false := rfl
example : archiveManagementCompliant true true true true true = true := rfl
example : archiveManagementCompliant true true true true false = false := rfl
```

</details>

> 第十九条　对属于本条例第三条（六）（七）项的红色精神资源，禁止下列歪曲、丑化、亵渎、否定的行为：
> （一）故意破坏红色精神资源完整性；
> （二）在公共场所、互联网或者利用广播电视、电影、出版物等，发表与红色精神资源内涵不一致的侮辱、诽谤言论；
> （三）以戏谑、娱乐等为目的对红色精神资源作品进行改编；
> （四）篡改、戏说讲解内容；
> （五）用于或者变相用于商标、商业广告；
> （六）其他歪曲、丑化、亵渎、否定红色精神资源的行为。

[第 19 条 · 红色精神资源商业使用与内容篡改 · 查看 Lean 形式化](南充市红色资源保护传承条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色精神资源商业使用与内容篡改。属于第六、七项的红色精神资源不得用于或变相用于商标及商业广告，也不得篡改、戏说讲解内容 -/
def spiritualUseProhibited (covered trademark advertising falsifiedNarration : Bool) : Bool :=
  covered && (trademark || advertising || falsifiedNarration)
theorem advertisingAloneIsProhibited : spiritualUseProhibited true false true false = true := rfl
example : spiritualUseProhibited true true false false = true := rfl
example : spiritualUseProhibited false false true true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [南充市《四川省嘉陵江流域生态环境保护条例》实施办法](原文/南充市《四川省嘉陵江流域生态环境保护条例》实施办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5503e296d95) | 33 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 4 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 5 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 6 条 · 推进职责核对](条文补录2801.lean#L13) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 办理程度核对](条文补录2501.lean#L13) · [9](南充市《四川省嘉陵江流域生态环境保护条例》实施办法.lean#L11) · [第 10 条 · 协同职责核对](条文补录2801.lean#L26) · [第 11 条 · 并列四项任务](条文补录1101.lean#L13) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 13 条 · 并列三项任务](条文补录1101.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 15 条 · 义务](行为规范001.lean#L20) · [第 16 条 · 层级履行核对](条文补录4701.lean#L13) · [第 17 条 · 及时办理](条文补录1201.lean#L13) · [第 18 条 · 加强工作](条文补录1701.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L24) · [第 20 条 · 义务](行为规范001.lean#L28) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 24 条 · 禁止行为](条文补录001.lean#L14) · [第 25 条 · 并列两项任务](条文补录1101.lean#L39) · [第 26 条 · 义务](行为规范001.lean#L32) · [第 27 条 · 规定要求核对](条文补录1401.lean#L13) · [第 28 条 · 并列两项任务](条文补录1101.lean#L52) · [第 29 条 · 鼓励事项](条文补录1501.lean#L12) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 罚款区间](数值规则.lean#L11) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 33 条 · 何时开始施行](条文补录14201.lean#L14) |
| [南充市人民代表大会及其常务委员会立法条例](原文/南充市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e) | 80 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 10 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L39) · [第 12 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 13 条 · 义务](行为规范001.lean#L43) · [第 14 条 · 条件义务](条文补录401.lean#L15) · [第 15 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 16 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 17 条 · 直接负责事项](条文补录801.lean#L11) · [第 18 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L47) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 21 条 · 条件义务](条文补录401.lean#L28) · [第 22 条 · 事前履责分支核对](条文补录3701.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L51) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 25 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 28 条 · 并列行为核对](条文补录2301.lean#L12) · [第 29 条 · 条件义务](条文补录401.lean#L41) · [第 30 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 31 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 34 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 35 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 36 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 37 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 38 条 · 过半数](条文补录101.lean#L13) · [第 39 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 40 条 · 条件义务](条文补录401.lean#L54) · [第 41 条 · 报告报送要求](条文补录2401.lean#L11) · [第 42 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 43 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 44 条 · 明确事项核对](条文补录3001.lean#L25) · [第 45 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 46 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 47 条 · 派员职责核对](条文补录2801.lean#L52) · [第 48 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 49 条 · 条件义务](条文补录401.lean#L67) · [第 50 条 · 阶段义务](条文补录501.lean#L28) · [第 51 条 · 阶段义务](条文补录501.lean#L41) · [第 52 条 · 报告报送要求](条文补录2401.lean#L24) · [53](南充市人民代表大会及其常务委员会立法条例.lean#L13) · [第 54 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 55 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 56 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 57 条 · 过半数](条文补录101.lean#L26) · [第 58 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 59 条 · 可选办理方式](条文补录3101.lean#L40) · [第 60 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 61 条 · 日数余量](条文补录001.lean#L35) · [第 62 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 63 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 64 条 · 日数余量](条文补录001.lean#L49) · [第 65 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 66 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 67 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 68 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 69 条 · 办理管理主体](条文补录2201.lean#L12) · [第 70 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 71 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 72 条 · 条件义务](条文补录401.lean#L80) · [第 73 条 · 条件义务](条文补录401.lean#L93) · [第 74 条 · 日数余量](条文补录001.lean#L62) · [第 75 条 · 主体许可行为](条文补录901.lean#L12) · [第 76 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 77 条 · 主体许可行为](条文补录901.lean#L25) · [第 78 条 · 义务](行为规范001.lean#L55) · [第 79 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 80 条 · 何时开始施行](条文补录14201.lean#L28) |
| [南充市传统地方戏剧保护条例](原文/南充市传统地方戏剧保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8f2607a020dc) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 10 条 · 并列公开核对](条文补录2301.lean#L26) · [第 11 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 13 条 · 义务](行为规范001.lean#L62) · [第 14 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 15 条 · 办理程度核对](条文补录2501.lean#L52) · [第 16 条 · 清单义务适用](条文补录2001.lean#L13) · [第 17 条 · 鼓励事项](条文补录1501.lean#L26) · [18](南充市传统地方戏剧保护条例.lean#L11) · [第 19 条 · 并列两项任务](条文补录1101.lean#L65) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 21 条 · 加强工作](条文补录1701.lean#L25) · [第 22 条 · 主体许可行为](条文补录901.lean#L38) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 24 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 25 条 · 并列两项任务](条文补录1101.lean#L78) · [第 26 条 · 并列三项任务](条文补录1101.lean#L91) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 30 条 · 支持事项](条文补录1501.lean#L40) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 32 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 33 条 · 加强工作](条文补录1701.lean#L38) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 35 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 36 条 · 罚款区间](数值规则.lean#L24) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 38 条 · 何时开始施行](条文补录001.lean#L75) |
| [南充市城市园林绿化条例](原文/南充市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 依法许可事项核对](条文补录5501.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L69) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 9 条 · 组织活动](条文补录1701.lean#L51) · [第 10 条 · 禁止](行为规范001.lean#L73) · [第 11 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 13 条 · 规定要求核对](条文补录1401.lean#L39) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 16 条 · 标准规范核对](条文补录1401.lean#L52) · [第 17 条 · 阶段义务](条文补录501.lean#L54) · [第 18 条 · 义务](行为规范001.lean#L77) · [第 19 条 · 阶段义务](条文补录501.lean#L67) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 22 条 · 工作日数余量](条文补录001.lean#L88) · [第 23 条 · 数量上限](条文补录101.lean#L39) · [24](南充市城市园林绿化条例.lean#L11) · [第 25 条 · 禁止行为](条文补录001.lean#L102) · [第 26 条 · 同版引条前件](条文补录10201.lean#L12) · [第 27 条 · 倍数罚款](条文补录101.lean#L51) · [第 28 条 · 罚款区间](条文补录001.lean#L126) · [第 29 条 · 罚款区间](条文补录001.lean#L139) · [第 30 条 · 罚款区间](数值规则.lean#L37) · [第 31 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 32 条 · 罚款区间](条文补录001.lean#L152) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 35 条 · 法律法规转致](条文补录1001.lean#L52) · [第 36 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 37 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 38 条 · 何时开始施行](条文补录14201.lean#L45) |
| [南充市城市道路车辆通行管理条例](原文/南充市城市道路车辆通行管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 可选参照与事项核对](条文补录8501.lean#L95) · [4](南充市城市道路车辆通行管理条例.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 并列两项任务](条文补录1101.lean#L104) · [第 7 条 · 制定编制主体](条文补录2201.lean#L38) · [8](南充市城市道路车辆通行管理条例.lean#L23) · [第 9 条 · 直接负责事项](条文补录801.lean#L71) · [第 10 条 · 禁止](行为规范001.lean#L115) · [第 11 条 · 禁止](行为规范001.lean#L119) · [12](南充市城市道路车辆通行管理条例.lean#L36) · [第 13 条 · 条件许可行为](条文补录901.lean#L64) · [第 14 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 15 条 · 分句条件义务](条文补录601.lean#L66) · [16](南充市城市道路车辆通行管理条例.lean#L48) · [第 17 条 · 两项禁止](条文补录601.lean#L79) · [18](南充市城市道路车辆通行管理条例.lean#L66) · [第 19 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L26) · [21](南充市城市道路车辆通行管理条例.lean#L79) · [22](南充市城市道路车辆通行管理条例.lean#L92) · [第 23 条 · 规定要求核对](条文补录1401.lean#L78) · [第 24 条 · 加强工作](条文补录1701.lean#L64) · [第 25 条 · 并列两项任务](条文补录1101.lean#L117) · [26](南充市城市道路车辆通行管理条例.lean#L107) · [第 27 条 · 加强工作](条文补录1701.lean#L77) · [第 28 条 · 阶段义务](条文补录501.lean#L106) · [29](南充市城市道路车辆通行管理条例.lean#L119) · [第 30 条 · 罚款区间](数值规则.lean#L63) · [31](南充市城市道路车辆通行管理条例.lean#L130) · [32](南充市城市道路车辆通行管理条例.lean#L142) · [第 33 条 · 限期指令核对](条文补录2601.lean#L12) · [第 34 条 · 罚款区间](条文补录001.lean#L289) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L91) · [36](南充市城市道路车辆通行管理条例.lean#L153) · [37](南充市城市道路车辆通行管理条例.lean#L175) · [第 38 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 39 条 · 何时开始施行](条文补录001.lean#L303) |
| [南充市城镇环境卫生管理条例](原文/南充市城镇环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 村居委员会职责](条文补录701.lean#L27) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 9 条 · 义务](行为规范001.lean#L126) · [第 10 条 · 义务与禁止](条文补录601.lean#L92) · [第 11 条 · 义务](行为规范001.lean#L130) · [第 12 条 · 决定审批主体](条文补录2201.lean#L51) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 14 条 · 禁止行为](条文补录001.lean#L316) · [第 15 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 16 条 · 明示途径核对](条文补录2701.lean#L103) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 18 条 · 明示途径核对](条文补录2701.lean#L116) · [第 19 条 · 在字限定与同案行为核对](条文补录8101.lean#L56) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 21 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 22 条 · 义务](行为规范001.lean#L134) · [第 23 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 24 条 · 并列原则核对](条文补录1401.lean#L91) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 27 条 · 义务](行为规范001.lean#L138) · [第 28 条 · 并列行为核对](条文补录2301.lean#L54) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 30 条 · 周期办理](条文补录1201.lean#L52) · [第 31 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 32 条 · 禁止](行为规范001.lean#L142) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [34](南充市城镇环境卫生管理条例.lean#L11) · [第 35 条 · 义务](行为规范001.lean#L146) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 37 条 · 鼓励事项](条文补录1501.lean#L82) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 39 条 · 规定要求核对](条文补录1401.lean#L104) · [第 40 条 · 列举禁令的行为命中](条文补录12801.lean#L29) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 42 条 · 义务](行为规范001.lean#L150) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 44 条 · 罚款区间](条文补录001.lean#L336) · [第 45 条 · 罚款区间](条文补录001.lean#L350) · [第 46 条 · 罚款区间](条文补录001.lean#L363) · [第 47 条 · 罚款区间](条文补录001.lean#L376) · [第 48 条 · 罚款区间](数值规则.lean#L78) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 51 条 · 法律法规转致](条文补录1001.lean#L130) · [52](南充市城镇环境卫生管理条例.lean#L37) |
| [南充市文明行为促进条例](原文/南充市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c8bf137c03) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L33) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 并列义务](条文补录401.lean#L119) · [第 6 条 · 义务](行为规范001.lean#L157) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L29) · [8](南充市文明行为促进条例.lean#L11) · [第 9 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L63) · [11](南充市文明行为促进条例.lean#L31) · [12](南充市文明行为促进条例.lean#L49) · [13](南充市文明行为促进条例.lean#L68) · [14](南充市文明行为促进条例.lean#L89) · [15](南充市文明行为促进条例.lean#L106) · [16](南充市文明行为促进条例.lean#L123) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 18 条 · 组织职责核对](条文补录2801.lean#L91) · [第 19 条 · 并列五项任务](条文补录1101.lean#L130) · [第 20 条 · 义务](行为规范001.lean#L161) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 22 条 · 义务](行为规范001.lean#L165) · [第 23 条 · 义务](行为规范001.lean#L169) · [第 24 条 · 义务](行为规范001.lean#L173) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 27 条 · 办理程度核对](条文补录2501.lean#L91) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L25) · [29](南充市文明行为促进条例.lean#L140) · [第 30 条 · 义务](行为规范001.lean#L177) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 33 条 · 主体许可行为](条文补录901.lean#L77) · [34](南充市文明行为促进条例.lean#L159) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 36 条 · 法律法规转致](条文补录1001.lean#L143) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 38 条 · 何时开始施行](条文补录001.lean#L389) |
| [南充市朱德纪念地保护条例](原文/南充市朱德纪念地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1539df6df3a89) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [10](南充市朱德纪念地保护条例.lean#L11) · [第 11 条 · 规划方案核对](条文补录1401.lean#L130) · [12](南充市朱德纪念地保护条例.lean#L28) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 14 条 · 并列两项任务](条文补录1101.lean#L143) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 16 条 · 义务](行为规范001.lean#L184) · [第 17 条 · 义务](行为规范001.lean#L188) · [第 18 条 · 清单许可适用](条文补录2001.lean#L27) · [第 19 条 · 禁止行为](条文补录001.lean#L402) · [第 20 条 · 办理程度核对](条文补录2501.lean#L104) · [第 21 条 · 加强工作](条文补录1701.lean#L90) · [第 22 条 · 鼓励事项](条文补录1501.lean#L96) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 24 条 · 法律法规转致](条文补录1001.lean#L156) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L169) · [26](施行日期.lean#L1) |
| [南充市生活垃圾管理条例](原文/南充市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [4](南充市生活垃圾管理条例.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [7](南充市生活垃圾管理条例.lean#L23) · [第 8 条 · 义务](行为规范001.lean#L229) · [第 9 条 · 明示途径核对](条文补录2701.lean#L155) · [第 10 条 · 义务](行为规范001.lean#L233) · [第 11 条 · 义务](行为规范001.lean#L237) · [第 12 条 · 义务](行为规范001.lean#L241) · [第 13 条 · 两项禁止](条文补录601.lean#L144) · [第 14 条 · 办理程度核对](条文补录2501.lean#L143) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 16 条 · 义务](行为规范001.lean#L245) · [第 17 条 · 在字限定与同案行为核对](条文补录8101.lean#L101) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 19 条 · 义务](行为规范001.lean#L249) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 22 条 · 分项义务](条文补录301.lean#L99) · [第 23 条 · 分项义务](条文补录301.lean#L120) · [24](南充市生活垃圾管理条例.lean#L36) · [第 25 条 · 分项义务](条文补录301.lean#L142) · [26](南充市生活垃圾管理条例.lean#L57) · [第 27 条 · 义务](行为规范001.lean#L253) · [第 28 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 30 条 · 开展活动](条文补录1701.lean#L116) · [第 31 条 · 义务](行为规范001.lean#L257) · [第 32 条 · 并列两项任务](条文补录1101.lean#L182) · [第 33 条 · 并列两项任务](条文补录1101.lean#L195) · [第 34 条 · 义务](行为规范001.lean#L261) · [第 35 条 · 分句条件义务](条文补录601.lean#L157) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 37 条 · 义务](行为规范001.lean#L265) · [第 38 条 · 分句条件义务](条文补录601.lean#L170) · [第 39 条 · 主体权利行使](条文补录901.lean#L90) · [第 40 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 41 条 · 罚款区间](条文补录001.lean#L509) · [第 42 条 · 罚款区间](数值规则.lean#L119) · [第 43 条 · 罚款区间](条文补录001.lean#L522) · [第 44 条 · 罚款区间](条文补录001.lean#L538) · [第 45 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 46 条 · 何时开始施行](条文补录001.lean#L554) |
| [南充市红色资源保护传承条例](原文/南充市红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L56) · [3](南充市红色资源保护传承条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 6 条 · 层级职责核对](条文补录4701.lean#L28) · [第 7 条 · 职责分工事项](条文补录801.lean#L176) · [第 8 条 · 组织开展职责核对](条文补录2801.lean#L117) · [第 9 条 · 并列公开核对](条文补录2301.lean#L68) · [第 10 条 · 数量下限](条文补录101.lean#L88) · [第 11 条 · 周期办理](条文补录1201.lean#L104) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 13 条 · 层级履行核对](条文补录4701.lean#L43) · [14](南充市红色资源保护传承条例.lean#L32) · [15](南充市红色资源保护传承条例.lean#L45) · [第 16 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 17 条 · 义务](行为规范001.lean#L272) · [18](南充市红色资源保护传承条例.lean#L64) · [19](南充市红色资源保护传承条例.lean#L81) · [第 20 条 · 加强工作](条文补录1701.lean#L129) · [第 21 条 · 鼓励事项](条文补录1501.lean#L124) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 23 条 · 鼓励事项](条文补录1501.lean#L138) · [第 24 条 · 层级履行核对](条文补录4701.lean#L58) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 27 条 · 鼓励事项](条文补录1501.lean#L152) · [第 28 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 30 条 · 征求职责核对](条文补录2801.lean#L130) · [第 31 条 · 并列两项任务](条文补录1101.lean#L208) · [第 32 条 · 并列两项任务](条文补录1101.lean#L221) · [第 33 条 · 鼓励事项](条文补录1501.lean#L166) · [第 34 条 · 推动职责核对](条文补录2801.lean#L143) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 36 条 · 并列两项任务](条文补录1101.lean#L234) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 39 条 · 罚款区间](数值规则.lean#L132) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 42 条 · 何时开始施行](条文补录001.lean#L567) |
| [南充市城市景观风貌保护条例](原文/南充市城市景观风貌保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd) | 67 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 义务](行为规范001.lean#L84) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L88) · [第 9 条 · 义务](行为规范001.lean#L92) · [第 10 条 · 制定编制主体](条文补录2201.lean#L25) · [第 11 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 12 条 · 办理程度核对](条文补录2501.lean#L65) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 16 条 · 鼓励事项](条文补录1501.lean#L54) · [第 17 条 · 义务](行为规范001.lean#L96) · [第 18 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 21 条 · 条件义务](条文补录401.lean#L106) · [第 22 条 · 禁止行为](条文补录001.lean#L170) · [第 23 条 · 鼓励事项](条文补录1501.lean#L68) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 25 条 · 义务](行为规范001.lean#L100) · [第 26 条 · 协调关系核对](条文补录2701.lean#L77) · [第 27 条 · 禁止行为](条文补录001.lean#L188) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 29 条 · 及时办理](条文补录1201.lean#L39) · [第 30 条 · 阶段禁止](条文补录501.lean#L80) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 32 条 · 明确事项核对](条文补录3001.lean#L38) · [第 33 条 · 协调关系核对](条文补录2701.lean#L90) · [第 34 条 · 规划方案核对](条文补录1401.lean#L65) · [第 35 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 36 条 · 禁止行为](条文补录001.lean#L210) · [第 37 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 40 条 · 禁止](行为规范001.lean#L104) · [第 41 条 · 机构身份与应办事项记录](条文补录14801.lean#L28) · [第 42 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 43 条 · 阶段禁止](条文补录501.lean#L93) · [第 44 条 · 普遍禁止](条文补录701.lean#L14) · [第 45 条 · 禁止行为](条文补录001.lean#L228) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 47 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 48 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 49 条 · 禁止](行为规范001.lean#L108) · [第 50 条 · 主体许可行为](条文补录901.lean#L51) · [第 51 条 · 分句条件义务](条文补录601.lean#L40) · [第 52 条 · 分项义务](条文补录301.lean#L14) · [第 53 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 54 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 55 条 · 并列行为核对](条文补录2301.lean#L40) · [第 56 条 · 法律法规转致](条文补录1001.lean#L65) · [第 57 条 · 罚款区间](数值规则.lean#L50) · [第 58 条 · 同版引条前件](条文补录10201.lean#L30) · [第 59 条 · 责令事项及前提核对](条文补录14401.lean#L11) · [第 60 条 · 罚款区间](条文补录001.lean#L246) · [第 61 条 · 罚款区间](条文补录001.lean#L263) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 63 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 64 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 65 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 66 条 · 可选参照与事项核对](条文补录8501.lean#L81) · [第 67 条 · 何时开始施行](条文补录001.lean#L276) |
| [南充市海绵城市建设管理条例](原文/南充市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 7 条 · 办理程度核对](条文补录2501.lean#L117) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 9 条 · 规划方案核对](条文补录1401.lean#L143) · [第 10 条 · 与字限定与同案行为核对](条文补录8101.lean#L71) · [第 11 条 · 义务](行为规范001.lean#L195) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 13 条 · 办理程度核对](条文补录2501.lean#L130) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 17 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L199) · [第 19 条 · 阶段义务](条文补录501.lean#L119) · [第 20 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 21 条 · 期限余量](数值规则.lean#L91) · [第 22 条 · 义务](行为规范001.lean#L203) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 24 条 · 条件义务](条文补录401.lean#L132) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 26 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 28 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 30 条 · 义务](行为规范001.lean#L207) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 33 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 35 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 36 条 · 罚款区间](条文补录001.lean#L421) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 38 条 · 何时开始施行](条文补录001.lean#L438) |
| [南充市物业管理条例](原文/南充市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 5 条 · 并列义务](条文补录401.lean#L145) · [第 6 条 · 分项义务](条文补录301.lean#L50) · [第 7 条 · 分项义务](条文补录301.lean#L72) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 9 条 · 并列两项任务](条文补录1101.lean#L156) · [第 10 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 11 条 · 文书及材料核对](条文补录3001.lean#L51) · [第 12 条 · 可选事项正反记录核对](条文补录9701.lean#L112) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 16 条 · 直接负责事项](条文补录801.lean#L146) · [第 17 条 · 及时办理](条文补录1201.lean#L78) · [第 18 条 · 在字限定与同案行为核对](条文补录8101.lean#L86) · [第 19 条 · 并列两项任务](条文补录1101.lean#L169) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 21 条 · 普遍禁止](条文补录701.lean#L40) · [第 22 条 · 日数余量](条文补录001.lean#L451) · [第 23 条 · 义务](行为规范001.lean#L214) · [第 24 条 · 及时办理](条文补录1201.lean#L91) · [第 25 条 · 相邻行为分别核对权利与可选行为](条文补录17701.lean#L30) · [第 26 条 · 条件义务](条文补录401.lean#L158) · [第 27 条 · 义务](行为规范001.lean#L218) · [第 28 条 · 数量上限](条文补录101.lean#L65) · [第 29 条 · 提前量](条文补录101.lean#L77) · [第 30 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 31 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 34 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 36 条 · 义务](行为规范001.lean#L222) · [第 37 条 · 组织活动](条文补录1701.lean#L103) · [第 38 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 40 条 · 罚款区间](数值规则.lean#L104) · [第 41 条 · 任一情形](条文补录001.lean#L465) · [第 42 条 · 任一情形](条文补录001.lean#L481) · [第 43 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 44 条 · 何时开始施行](条文补录001.lean#L496) |
| [南充市乡村污水处理条例](原文/南充市乡村污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda91ed431dee) | 待核 | [原文第 44 行](原文/南充市乡村污水处理条例.md?plain=1#L44) · [节选 · 适用范围](条文节选.lean#L8) |
