# 秦皇岛市地方性法规

[返回河北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 21 件**　共归档 21 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 917 / 917 个可计条号，其中 897 条涉及具体规则，另有 20 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [秦皇岛市停车场管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08)

索引公布日 2024-07-30，施行日 2024-07-30。

> 第二十六条　停车场经营者应当遵守下列规定：
> （一）在停车场入口显著位置设置停车场管理工作主管部门监制的停车场标志牌、公示牌，公示牌上应当标明经营管理人名称或者姓名、营业时间、泊位数量、收费依据以及标准、监督电话等；
> （二）制定车辆停放、安全防范、消防、文明服务等管理制度，保持场内环境卫生整洁；
> （三）根据公共停车场设置的技术规范和标准，配置照明、监控等完备的停车设施设备；
> （四）工作人员佩戴停车场管理工作主管部门监制的统一服务标志，负责车辆进出登记，指挥车辆有序进出和停放；
> （五）按照价格主管部门核定的标准收取停车费，并对按照国家规定免收停车费的车辆和残疾人代步车提供免费停车服务；
> （六）出具税务部门监制的发票；
> （七）在停车场发生交通事故和治安、刑事案件等情形时，提供现场影像等资料并协助调查。违反法定或者约定义务的，依法承担相应的法律责任；
> （八）禁止停放载运爆炸物品、易燃易爆化学物品以及剧毒、放射性等危险物品的车辆；
> （九）国家、省和本市有关停车场管理服务的其他规定。

[第 26 条 · 第五项免费停车服务 · 查看 Lean 形式化](秦皇岛市停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项免费停车服务。按照国家规定免收停车费的车辆或者残疾人代步车应获得免费停车服务 -/
def freeParkingRequired (nationalExemption disabilityTransport : Bool) : Bool :=
  nationalExemption || disabilityTransport

theorem freeParkingForEitherProtectedClass (nationalExemption disabilityTransport : Bool) :
    freeParkingRequired nationalExemption disabilityTransport = true ↔
      nationalExemption = true ∨ disabilityTransport = true := by
  cases nationalExemption <;> cases disabilityTransport <;> decide

example : freeParkingRequired true false = true := by decide
example : freeParkingRequired false true = true := by decide
example : freeParkingRequired false false = false := by decide
```

</details>

> 第三十四条　单位和个人违反本条例第十四条第二款的规定，擅自在道路上设置或者调整停车泊位的，由公安机关责令限期改正，并处以二百元罚款。

[第 34 条 · 擅自设置或者调整道路停车泊位 · 查看 Lean 形式化](秦皇岛市停车场管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 擅自设置或者调整道路停车泊位。在道路上擅自设置或者调整停车泊位的单位和个人，由公安机关责令限期改正并处罚款二百元 -/
inductive RoadBayAction
  | install | adjust
  deriving DecidableEq

def roadBayMeasures (onRoad authorized : Bool) (_action : RoadBayAction) :
    Option (Bool × Nat) :=
  if onRoad && !authorized then some (true, 200) else none

theorem unauthorizedRoadChangesRequireBothMeasures
    (action : RoadBayAction) (onRoad authorized : Bool) :
    roadBayMeasures onRoad authorized action = some (true, 200) ↔
      onRoad = true ∧ authorized = false := by
  cases action <;> cases onRoad <;> cases authorized <;> decide

example : roadBayMeasures true false .adjust = some (true, 200) := by decide
example : roadBayMeasures true true .install = none := by decide
example : roadBayMeasures false false .install = none := by decide
```

</details>

> 第四十四条　公共交通、道路客货运输车辆专用停车场的管理和危险物品运输车辆的停放管理，适用国家、省和本市其他有关规定。

[第 44 条 · 全文 · 查看 Lean 形式化](秦皇岛市停车场管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。专用公交及客货运输停车场和危险物品运输车辆停车管理适用国家、省和本市其他规定。 -/
def otherParkingRules44 (publicTransitDedicated roadPassengerFreightDedicated dangerousGoodsVehicle : Bool) : Bool := publicTransitDedicated || roadPassengerFreightDedicated || dangerousGoodsVehicle
theorem otherParkingRules44Positive : otherParkingRules44 false false true = true := rfl
example : otherParkingRules44 false false true = true := rfl
example : otherParkingRules44 false false false = false := rfl
```

</details>

### [秦皇岛市入海河流污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40)

索引公布日 2026-03-31，施行日 2026-05-01。

> 第二条　本条例适用于本市入海河流流域范围内的干流、支流以及入河沟渠等水体的污染防治。

[第 2 条 · 污染防治适用范围 · 查看 Lean 形式化](秦皇岛市入海河流污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染防治适用范围。区分市内入海河流流域与水体类型 -/
inductive BasinWater where
  | mainstream | tributary | inflowDitch | otherCoveredWater
  deriving DecidableEq

def pollutionControlCovered (inCityBasin pollutionControl : Bool)
    (_ : BasinWater) : Bool :=
  inCityBasin && pollutionControl

theorem tributary_within_city_basin (pollutionControl : Bool) :
    pollutionControlCovered true pollutionControl .tributary = pollutionControl := by
  rfl

example : pollutionControlCovered true true .inflowDitch = true := by decide
example : pollutionControlCovered false true .mainstream = false := by decide
example : pollutionControlCovered true false .tributary = false := by decide
```

</details>

> 第二十二条　入海河流流域范围内的水产养殖活动，应当符合本市养殖水域滩涂规划，根据水体承载能力，科学确定养殖密度，推广水产生态养殖技术，合理投饵和使用药物，防止污染水环境。
> 规划养殖区内从事水产养殖的单位、个人或者其他生产经营者应当依法办理水产养殖证，配套建设尾水处理设施或者采取相应防治措施，确保养殖尾水达标排放。
> 工厂化养殖和设置统一排污口的集中连片养殖的排污单位，应当按照有关规定对养殖尾水自行监测，并保存原始监测记录，原始监测记录至少保存五年。

[第 22 条 · 第三款排污单位自行监测和记录保存 · 查看 Lean 形式化](秦皇岛市入海河流污染防治条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款排污单位自行监测和记录保存。工厂化养殖或设置统一排污口的集中连片养殖排污单位，应自行监测且原始记录至少保存五年 -/
def aquacultureMonitoringApplies
    (inBasin isDischargingUnit factoryFarming concentratedFarming unifiedOutlet : Bool) : Bool :=
  inBasin && isDischargingUnit && (factoryFarming || (concentratedFarming && unifiedOutlet))

def aquacultureMonitoringCompliant (applies selfMonitored : Bool) (years : Nat) : Bool :=
  !applies || (selfMonitored && decide (5 ≤ years))

theorem four_years_insufficient_for_covered_aquaculture (selfMonitored : Bool) :
    aquacultureMonitoringCompliant true selfMonitored 4 = false := by
  cases selfMonitored <;> decide

example : aquacultureMonitoringCompliant
    (aquacultureMonitoringApplies true true false true true) true 5 = true := by decide
example : aquacultureMonitoringCompliant
    (aquacultureMonitoringApplies true true true false false) false 5 = false := by decide
example : aquacultureMonitoringApplies true true false true false = false := by decide
```

</details>

> 第三十九条　本条例所称入海河流由东向西为石河、沙河、排洪河、新开河、汤河、新河、戴河、洋河、人造河、东沙河、饮马河、七里海、滦河等主要河流。

[第 39 条 · 列举河流 · 查看 Lean 形式化](秦皇岛市入海河流污染防治条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举河流。列出由东向西的主要入海河流。 -/
def namedSeaRivers39 : List String :=
  ["石河", "沙河", "排洪河", "新开河", "汤河", "新河", "戴河", "洋河", "人造河", "东沙河", "饮马河", "七里海", "滦河"]
def namedSeaRiver39 (name : String) : Bool := namedSeaRivers39.contains name
theorem shiheListed39 : namedSeaRiver39 "石河" = true := by decide
example : namedSeaRiver39 "滦河" = true := by decide
example : namedSeaRiver39 "黄河" = false := by decide
```

</details>

> 第四十条　本条例中未指明有关行政主管部门级别的，系指市、县两级有关行政主管部门或者市级有关行政主管部门及其派出机构。

[第 40 条 · 全文 · 查看 Lean 形式化](秦皇岛市入海河流污染防治条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。未指明级别时，法定含市、县部门或市部门及其派出机构。 -/
def defaultDepartmentLevel40 (levelUnspecified relevantDepartment city county municipalBranch : Bool) : Bool := levelUnspecified && relevantDepartment && (city || county || municipalBranch)
theorem defaultDepartmentLevel40Positive : defaultDepartmentLevel40 true true false false true = true := rfl
example : defaultDepartmentLevel40 true true false false true = true := rfl
example : defaultDepartmentLevel40 false true true false false = false := rfl
```

</details>

### [秦皇岛市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902)

索引公布日 2024-07-30，施行日 2024-07-30。

> 第二条　本市行政区域内犬只的饲养、经营、服务以及相关管理活动适用本条例。
> 军用犬、警用犬等特种犬，教学、科研用犬，动物园、专业表演团体等饲养的特定用途犬只的管理，按照国家有关规定执行。
> 盲人饲养导盲犬、肢体重残人士饲养扶助犬的，不受本条例关于不得饲养大型犬、禁止携犬进入公共场所和禁止携犬出户时间的限制。

[第 2 条 · 第三款辅助犬例外 · 查看 Lean 形式化](秦皇岛市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款辅助犬例外。分别匹配盲人与导盲犬、肢体重残人士与扶助犬的饲养情形 -/
def qualifyingAssistanceDog (blind guideDog severelyPhysicallyDisabled supportDog : Bool) : Bool :=
  (blind && guideDog) || (severelyPhysicallyDisabled && supportDog)

def listedRestrictionsApply (blind guideDog severelyPhysicallyDisabled supportDog : Bool) : Bool :=
  !(qualifyingAssistanceDog blind guideDog severelyPhysicallyDisabled supportDog)

theorem assistanceDogExemptions (blind guideDog disabled supportDog : Bool) :
    listedRestrictionsApply blind guideDog disabled supportDog = false ↔
      (blind = true ∧ guideDog = true) ∨ (disabled = true ∧ supportDog = true) := by
  cases blind <;> cases guideDog <;> cases disabled <;> cases supportDog <;> decide

example : listedRestrictionsApply true true false false = false := by decide
example : listedRestrictionsApply false false true true = false := by decide
example : listedRestrictionsApply true false false true = true := by decide
```

</details>

> 第十四条　本市行政区域内实行犬狂犬病强制免疫制度，养犬人应当依法履行犬狂犬病强制免疫义务。
> 初生幼犬满三月龄，养犬人应当携犬到农业农村部门设置的犬狂犬病免疫点或者委托的动物诊疗机构申请接种犬狂犬病疫苗、植入电子标识、登记录入犬主和犬只信息，并取得免疫证明。免疫有效期满前，养犬人应当携犬进行年度犬狂犬病免疫接种。
> 犬只注射犬狂犬病疫苗发生严重应激反应的，养犬人应当放弃饲养，交由农业农村部门依法处理。

[第 14 条 · 犬主犬只登记与免疫证明 · 查看 Lean 形式化](秦皇岛市养犬管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬主犬只登记与免疫证明。本市初生幼犬满三月龄触发登记犬主和犬只信息及取得证明的行政要求。 -/
def puppyAdministrativeStepsRequired (inCity : Bool) (ageMonths : Nat) : Bool × Bool :=
  let due := inCity && decide (3 ≤ ageMonths)
  (due, due)

theorem threeMonthsTriggersAdministrativeSteps :
    puppyAdministrativeStepsRequired true 3 = (true, true) := by decide

example : puppyAdministrativeStepsRequired true 2 = (false, false) := by decide
example : puppyAdministrativeStepsRequired false 3 = (false, false) := by decide
```

</details>

> 第三十一条　从事犬只养殖、销售、诊疗、美容、寄养等经营活动的企业和个体工商户，应当有固定场所以及笼养或者圈养设施，具备符合法律法规规定的注册登记、动物防疫、环境卫生、城市管理和公共安全条件，建立登记档案并如实记录相关信息。
> 从事犬只养殖、销售的，除符合第一款规定外，还应当按照本条例第十四条、第十五条的规定接种犬狂犬病疫苗、植入电子标识，办理养犬登记证并年检。

[第 31 条 · 犬只经营场所、登记档案及证件 · 查看 Lean 形式化](秦皇岛市养犬管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只经营场所、登记档案及证件。企业和个体工商户经营所列业务须有固定场所、圈笼设施及如实登记档案；养殖或销售业务须办理养犬登记证并年检。 -/
def premisesAndRecordsCompliant (fixedSite cage pen registered conditionsMet
    hasRecords recordsAccurate : Bool) : Bool :=
  fixedSite && (cage || pen) && registered && conditionsMet && hasRecords && recordsAccurate

def dogCertificateAndAnnualInspectionRequired (breeds sells : Bool) : Bool :=
  breeds || sells

theorem breedingOrSellingTriggersCertificateChecks (breeds sells : Bool)
    (h : breeds = true ∨ sells = true) :
    dogCertificateAndAnnualInspectionRequired breeds sells = true := by
  rcases h with h | h <;> simp [dogCertificateAndAnnualInspectionRequired, h]

example : premisesAndRecordsCompliant true false true true true true true = true := by decide
example : premisesAndRecordsCompliant true true false true true true false = false := by decide
example : dogCertificateAndAnnualInspectionRequired false false = false := by decide
```

</details>

> 第四十二条　养犬人违反本条例规定，受到两次以上行政处罚的，记入个人信用记录；养犬人受到三次以上行政处罚的，由公安机关没收犬只，五年内不得养犬。

[第 42 条 · 违反本条例受到行政处罚的次数 · 查看 Lean 形式化](秦皇岛市养犬管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反本条例受到行政处罚的次数。两次以上记入信用记录，三次以上触发没收及五年禁养 -/
def creditRecordRequired (penalties : Nat) : Prop := 2 ≤ penalties

def confiscationAndFiveYearBanRequired (penalties : Nat) : Prop := 3 ≤ penalties

theorem confiscationAlsoTriggersCreditRecord (penalties : Nat)
    (h : confiscationAndFiveYearBanRequired penalties) : creditRecordRequired penalties := by
  unfold confiscationAndFiveYearBanRequired at h
  unfold creditRecordRequired
  exact Nat.le_trans (by decide : 2 ≤ 3) h

example : creditRecordRequired 2 ∧ ¬ confiscationAndFiveYearBanRequired 2 := by
  unfold creditRecordRequired confiscationAndFiveYearBanRequired
  decide
example : confiscationAndFiveYearBanRequired 3 := by
  unfold confiscationAndFiveYearBanRequired
  decide
```

</details>

### [秦皇岛市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06)

按索引 2024-07-30 公布版本，2024-07-30 施行。

> 第八条　常务委员会每届任期的第一年编制本届立法规划；每年的第四季度拟订下一年度的立法计划。

[第 8 条 · 常委会立法工作时间 · 查看 Lean 形式化](秦皇岛市制定地方性法规条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会立法工作时间。每届任期第一年编制本届规划，每年第四季度拟订下一年度计划。 -/
def legislativePlanningSchedule (termYear quarter : Nat) : Bool × Bool :=
  (termYear == 1, quarter == 4)

theorem firstYearFourthQuarterSchedulesBoth :
    legislativePlanningSchedule 1 4 = (true, true) := by decide

example : legislativePlanningSchedule 1 3 = (true, false) := by decide
example : legislativePlanningSchedule 2 4 = (false, true) := by decide
example : legislativePlanningSchedule 2 3 = (false, false) := by decide
```

</details>

> 第四十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等在秦皇岛人大网站或者《秦皇岛日报》上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 45 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](秦皇岛市制定地方性法规条例.lean#L13)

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

### [秦皇岛市国际一流旅游城市促进条例](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676)

索引公布日 2024-04-01，施行日 2024-05-01。

> 第八条　为旅游者提供食、住、行、游、购、娱等服务的旅游经营者和从业人员，应当认真履行法定和约定的义务，诚信经营，文明服务，不得误导、欺骗、强迫或者变相强迫旅游者消费。

[第 8 条 · 旅游者消费权益 · 查看 Lean 形式化](秦皇岛市国际一流旅游城市促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游者消费权益。为旅游者提供旅游服务的经营者和从业人员，不得以误导、欺骗、强迫或者变相强迫诱使旅游者消费 -/
inductive TourismServiceRole where
  | operator | employee | other

inductive TourismSalesConduct where
  | misleading | deceptive | coercive | indirectlyCoercive | ordinary

def tourismSalesProhibited (role : TourismServiceRole)
    (servesTourists : Bool) (conduct : TourismSalesConduct) : Bool :=
  match role, servesTourists, conduct with
  | .other, _, _ | _, false, _ | _, _, .ordinary => false
  | _, true, _ => true

theorem deceptionOrIndirectCoercionProhibited (role : TourismServiceRole)
    (covered : role = .operator ∨ role = .employee) :
    tourismSalesProhibited role true .deceptive = true ∧
    tourismSalesProhibited role true .indirectlyCoercive = true := by
  rcases covered with h | h <;> subst role <;> decide

example : tourismSalesProhibited .operator true .misleading = true := by decide
example : tourismSalesProhibited .employee true .ordinary = false := by decide
example : tourismSalesProhibited .employee false .coercive = false := by decide
```

</details>

> 第二十五条　本市主要道路、机场、车站、码头以及景区、景点等公共场所应当设置符合国际标准的标识。

[第 25 条 · 公共场所标识 · 查看 Lean 形式化](秦皇岛市国际一流旅游城市促进条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所标识。本市主要道路、机场、车站、码头、景区、景点及其他适用公共场所应设置符合国际标准的标识 -/
inductive SignageVenue where
  | majorRoad | airport | station | terminal | scenicArea | attraction
  | otherApplicablePublicVenue | outsideScope

def tourismSignageRequired (inCity : Bool) (venue : SignageVenue) : Bool :=
  match venue with
  | .outsideScope => false
  | _ => inCity

def tourismSignageDutyMet (inCity : Bool) (venue : SignageVenue)
    (installed internationalStandard : Bool) : Bool :=
  !tourismSignageRequired inCity venue || (installed && internationalStandard)

theorem requiredSignageNeedsBoth (inCity installed internationalStandard : Bool)
    (venue : SignageVenue) (required : tourismSignageRequired inCity venue = true) :
    tourismSignageDutyMet inCity venue installed internationalStandard = true ↔
      installed = true ∧ internationalStandard = true := by
  unfold tourismSignageDutyMet
  rw [required]
  cases installed <;> cases internationalStandard <;> decide

example : tourismSignageDutyMet true .airport true true = true := by decide
example : tourismSignageDutyMet true .scenicArea true false = false := by decide
example : tourismSignageDutyMet true .majorRoad false true = false := by decide
```

</details>

### [秦皇岛市城镇排水与污水处理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931)

索引公布日 2026-09-30，施行日 2026-11-01。

> 第十六条　公共排水与污水处理设施建设单位应当在竣工验收合格后，及时将公共排水与污水处理设施移交给城镇排水与污水处理主管部门，协议约定由建设单位运营管理的除外。

[第 16 条 · 公共设施移交义务 · 查看 Lean 形式化](秦皇岛市城镇排水与污水处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共设施移交义务。公共设施竣工验收合格后应及时移交主管部门，协议约定由建设单位运营管理的除外 -/
def handoverRequired (publicFacility acceptancePassed builderOperatesByAgreement : Bool) : Bool :=
  publicFacility && acceptancePassed && !builderOperatesByAgreement

theorem operationAgreementExceptsHandover (publicFacility : Bool) :
    handoverRequired publicFacility true true = false := by
  cases publicFacility <;> decide

example : handoverRequired true true false = true := by decide
example : handoverRequired true false false = false := by decide
example : handoverRequired true true true = false := by decide
```

</details>

> 第十七条　从事工业、建筑、餐饮、医疗等活动产生污水的企业事业单位、其他生产经营者（以下简称排水户）向城镇排水设施排放污水的，应当向行政审批部门申请领取污水排入排水管网许可证。商业综合体、农贸市场以及其他集中管理的区域、建筑或者单位内有多个排水户的，可以由产权单位或者其委托的经营管理单位统一申请领取污水排入排水管网许可证。
> 已取得污水排入排水管网许可证的排水户，应当按照污水排入排水管网许可证确定的排水类别、总量、时限、排放口位置和数量、排放的污染物种类和浓度等要求排放污水。排水户排入排水管网的水质应当符合污水排入城镇下水道水质标准。
> 未取得污水排入排水管网许可证的排水户，不得向城镇排水设施排放污水。
> 城镇居民排放生活污水不需要申请领取污水排入排水管网许可证。

[第 17 条 · 第一款集中管理场所统一申请资格 · 查看 Lean 形式化](秦皇岛市城镇排水与污水处理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款集中管理场所统一申请资格。集中管理场所内有多个排水户的，产权单位或其委托的经营管理单位可统一申请许可证 -/
inductive UnifiedApplicant where
  | owner
  | entrustedOperator
  | other

def eligibleUnifiedApplicant : UnifiedApplicant → Bool
  | .owner | .entrustedOperator => true
  | .other => false

def unifiedApplicationAllowed
    (centrallyManaged : Bool) (dischargers : Nat) (applicant : UnifiedApplicant) : Prop :=
  centrallyManaged = true ∧ 2 ≤ dischargers ∧ eligibleUnifiedApplicant applicant = true

theorem unifiedApplicationConditions (dischargers : Nat) (applicant : UnifiedApplicant)
    (eligible : unifiedApplicationAllowed true dischargers applicant) :
    2 ≤ dischargers ∧ (applicant = .owner ∨ applicant = .entrustedOperator) := by
  refine ⟨eligible.2.1, ?_⟩
  cases applicant with
  | owner => exact Or.inl rfl
  | entrustedOperator => exact Or.inr rfl
  | other => have impossible : false = true := eligible.2.2
             cases impossible

example : unifiedApplicationAllowed true 2 .entrustedOperator := by
  unfold unifiedApplicationAllowed eligibleUnifiedApplicant
  decide
example : ¬ unifiedApplicationAllowed true 1 .owner := by
  unfold unifiedApplicationAllowed eligibleUnifiedApplicant
  decide
example : ¬ unifiedApplicationAllowed true 3 .other := by
  unfold unifiedApplicationAllowed eligibleUnifiedApplicant
  decide
```

</details>

> 第十八条　排水户应当按照所排放的水污染物种类，按照国家有关规定建设相应的沉砂池、隔油池、毛发收集池、消毒池等污水预处理设施，并定期维护，保证正常运行。

[第 18 条 · 全文 · 查看 Lean 形式化](秦皇岛市城镇排水与污水处理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。排水户应依法建相应的预处理设施并维护，保持正常运行。 -/
def pretreatmentDuty18 (discharger matchesPollutants followsNationalRules maintained functioning : Bool) : Bool := discharger && matchesPollutants && followsNationalRules && maintained && functioning
theorem pretreatmentDuty18Positive : pretreatmentDuty18 true true true true true = true := rfl
example : pretreatmentDuty18 true true true true true = true := rfl
example : pretreatmentDuty18 true true true false true = false := rfl
```

</details>

> 第四十六条　本条例自2026年11月1日起施行。

[第 46 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [秦皇岛市山海关古城保护条例](https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59)

索引公布日 2022-08-03，施行日 2022-09-01。

> 第十七条　文物建筑、历史建筑以外，具有一定保护价值和建成历史，能够反映历史文化内涵和地方特色，对整体风貌形成具有价值和意义的建（构）筑物，应当确定为传统风貌建筑。
> 传统风貌建筑的维护修缮遵循不改变传统风貌特色原则，按照传统建筑的样式、结构、材料进行修复，不得改变传统风貌建筑外观特色和院落格局。

[第 17 条 · 传统风貌建筑认定 · 查看 Lean 形式化](秦皇岛市山海关古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统风貌建筑认定。文物建筑、历史建筑以外，同时具备保护价值、建成历史、历史文化及地方特色反映能力和整体风貌价值的建构筑物应认定 -/
def shouldDesignate (culturalRelic historical protectionValue builtHistory
    reflectsCultureAndLocalCharacter contributesToOverallCharacter : Bool) : Bool :=
  !culturalRelic && !historical && protectionValue && builtHistory &&
    reflectsCultureAndLocalCharacter && contributesToOverallCharacter

theorem excludedBuildingBlocksDesignation
    (culturalRelic historical protectionValue builtHistory reflects contributes : Bool)
    (excluded : culturalRelic = true ∨ historical = true) :
    shouldDesignate culturalRelic historical protectionValue builtHistory reflects contributes = false := by
  rcases excluded with h | h
  · simp [shouldDesignate, h]
  · simp [shouldDesignate, h]

example : shouldDesignate false false true true true true = true := by decide
example : shouldDesignate false false true true true false = false := by decide
```

</details>

> 第二十五条　区人民政府应当制定文物、历史建筑以及非物质文化遗产等的传承利用办法，坚持活化利用、以用促保，有序开放展示文物，依托具备条件的文物建筑和历史建筑作为博物馆、陈列馆或者参观游览场所；充分挖掘山海关古城的历史故事、文化价值、精神内涵，突出长城文化、军事文化、民俗文化和移民文化，研究和传承非物质文化遗产，扶持有关专业人才以及民间艺人传徒、授艺，加大宣传推广力度。

[第 25 条 · 区政府依托既有建筑展示文物 · 查看 Lean 形式化](秦皇岛市山海关古城保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区政府依托既有建筑展示文物。以具备条件的文物建筑或历史建筑作为博物馆、陈列馆或者参观游览场所 -/
inductive DisplayVenue where
  | museum | exhibitionHall | visitorSite | other

def meetsVenueConditions (culturalRelic historical suitable : Bool)
    (venue : DisplayVenue) : Bool :=
  suitable && (culturalRelic || historical) && (match venue with
    | .museum | .exhibitionHall | .visitorSite => true
    | .other => false)

theorem unsuitableBuildingFailsVenueConditions (culturalRelic historical : Bool)
    (venue : DisplayVenue) :
    meetsVenueConditions culturalRelic historical false venue = false := by
  rfl

example : meetsVenueConditions false true true .exhibitionHall = true := by decide
example : meetsVenueConditions true false true .other = false := by decide
```

</details>

> 第三十六条　本条例所称"区"指山海关区；所称"镇人民政府、街道办事处"指山海关区相关镇人民政府、街道办事处；所称"保护规划"指《山海关历史文化名城保护规划》。

[第 36 条 · 机关范围及术语 · 查看 Lean 形式化](秦皇岛市山海关古城保护条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关范围及术语。所称镇政府或街道办事处限山海关区相应机关，区为山海关区，保护规划为指定历史文化名城保护规划。 -/
def coveredLocalAuthority36 (shanhaiguan relevantOffice townGovernment streetOffice : Bool) : Bool := shanhaiguan && relevantOffice && (townGovernment || streetOffice)
theorem coveredLocalAuthority36Positive : coveredLocalAuthority36 true true false true = true := rfl
example : coveredLocalAuthority36 true true false true = true := rfl
example : coveredLocalAuthority36 false true true false = false := rfl
```

</details>

### [秦皇岛市市容管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900)

索引公布日 2024-07-30，施行日 2024-07-30。

> 第十六条　在建（构）筑物上设置牌匾标识的，其设置方式、字体、色彩、风格可以多样化，但应当与建筑风格以及周边市容环境相协调，兼顾昼夜景观并符合城市专项规划要求。

[第 16 条 · 建（构）筑物牌匾标识设置 · 查看 Lean 形式化](秦皇岛市市容管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建（构）筑物牌匾标识设置。设置应同时与建筑风格及周边市容协调，兼顾昼夜景观，并符合专项规划 -/
def signageMeetsRequirements (buildingHarmony surroundingsHarmony dayNightLandscape specialPlan : Bool) : Bool :=
  buildingHarmony && surroundingsHarmony && dayNightLandscape && specialPlan

theorem signageFailsWithoutSurroundingHarmony (buildingHarmony dayNightLandscape : Bool) :
    signageMeetsRequirements buildingHarmony false dayNightLandscape true = false := by
  cases buildingHarmony <;> rfl

example : signageMeetsRequirements true true true true = true := rfl
example : signageMeetsRequirements true true false true = false := rfl
```

</details>

> 第二十九条　机动车交易应当在依法设立的机动车交易市场或者门店内进行。
> 除经批准的大型机动车展销活动外，任何单位和个人不得擅自利用公共停车场（位）、人行道和其他公共场地从事机动车的展销和拍卖等经营活动。

[第 29 条 · 公共场地机动车经营禁令的例外 · 查看 Lean 形式化](秦皇岛市市容管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场地机动车经营禁令的例外。擅自利用公共场地从事机动车展销、拍卖等经营活动时，经批准的大型机动车展销活动属于明示例外 -/
def publicVenueMotorTradeProhibited
    (publicVenue motorTrade unauthorizedVenueUse largeMotorExhibition approvedExhibition : Bool) : Bool :=
  publicVenue && motorTrade && unauthorizedVenueUse && !(largeMotorExhibition && approvedExhibition)

theorem publicVenueExceptionRequiresLargeExhibition :
    publicVenueMotorTradeProhibited true true true false true = true := rfl

example : publicVenueMotorTradeProhibited true true true true true = false := rfl
example : publicVenueMotorTradeProhibited true true true true false = true := rfl
```

</details>

### [秦皇岛市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d)

索引公布日 2024-07-30，施行日 2024-07-30。

> 第八条　在本市行政区域内居住、工作、学习、旅游以及从事其他活动的个人，应当自觉遵守文明行为规范，崇尚文明行为，抵制不文明行为，在行使个人权利时，不损害他人的合法权利和自由。

[第 8 条 · 个人文明行为义务 · 查看 Lean 形式化](秦皇岛市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人文明行为义务。在本市行政区域内从事所列活动的个人，行使个人权利时不得损害他人合法权利和自由 -/
def respectsOthers (localActivity exercisingRight harmsLawfulRightsOrFreedom : Bool) : Bool :=
  !(localActivity && exercisingRight && harmsLawfulRightsOrFreedom)

theorem localExerciseMustRespectOthers (harms : Bool) :
    respectsOthers true true harms = !harms := by
  rfl

example : respectsOthers true true false = true := by decide
example : respectsOthers true true true = false := by decide
example : respectsOthers false true true = true := by decide
```

</details>

> 第三十六条　违反本条例规定，携犬出户不束犬（绳）链的，由公安机关或者市、县（区）人民政府确定的其他行政主管部门处警告，并处五十元以上二百元以下罚款；携犬出户不清犬便的，由城管执法行政主管部门或者市、县（区）人民政府确定的其他行政主管部门责令改正，拒不改正的，处五十元以上二百元以下罚款。

[第 36 条 · 携犬出户不清理犬便的罚款分支 · 查看 Lean 形式化](秦皇岛市文明行为促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携犬出户不清理犬便的罚款分支。携犬出户不清犬便，应责令改正。拒不改正的，处五十元以上二百元以下罚款 -/
def wasteFineApplies (outsideWithDog wasteUncollected refusedCorrection : Bool)
    (yuan : Nat) : Prop :=
  outsideWithDog = true ∧ wasteUncollected = true ∧ refusedCorrection = true ∧
    50 ≤ yuan ∧ yuan ≤ 200

theorem refusalRequiredForWasteFine (outsideWithDog wasteUncollected refusedCorrection : Bool)
    (yuan : Nat) (h : wasteFineApplies outsideWithDog wasteUncollected refusedCorrection yuan) :
    refusedCorrection = true ∧ 50 ≤ yuan ∧ yuan ≤ 200 :=
  h.2.2

example : wasteFineApplies true true true 50 := by unfold wasteFineApplies; decide
example : wasteFineApplies true true true 200 := by unfold wasteFineApplies; decide
example : ¬ wasteFineApplies true true true 201 := by unfold wasteFineApplies; decide
example : ¬ wasteFineApplies true true false 50 := by unfold wasteFineApplies; decide
```

</details>

### [秦皇岛市旅游市场条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051)

索引公布日 2024-07-30，施行日 2024-07-30。

> 第二十四条　景区接待旅游团队时，应当核实旅行社提供的旅游行程单，对未提供旅游行程单的旅游团队，不得出售团队门票，并向旅游主管部门报告。

[第 24 条 · 景区接待旅游团队 · 查看 Lean 形式化](秦皇岛市旅游市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 景区接待旅游团队。行程单未提供时不得出售团队门票，并须报告旅游主管部门 -/
def teamTicketBarred (receivingTeam hasItinerary : Bool) : Bool :=
  receivingTeam && !hasItinerary

def tourismReportRequired (receivingTeam hasItinerary : Bool) : Bool :=
  receivingTeam && !hasItinerary

theorem missingItineraryConsequences :
    teamTicketBarred true false = true ∧ tourismReportRequired true false = true :=
  ⟨rfl, rfl⟩

example : teamTicketBarred true true = false := rfl
example : tourismReportRequired false false = false := rfl
```

</details>

> 第三十七条　旅行社组织、接待旅游者，不得指定具体购物场所，不得安排另行付费旅游项目。但是，经双方协商一致或者旅游者要求，且不影响其他旅游者行程安排的除外。
> 经与旅游者协商一致或者旅游者要求指定具体购物场所、安排另行付费旅游项目的，应当订立书面合同，明示具体购物场所、另行付费旅游项目的基本信息以及可能存在的消费风险。

[第 37 条 · 指定购物场所或安排另付费项目 · 查看 Lean 形式化](秦皇岛市旅游市场条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定购物场所或安排另付费项目。协商一致或旅游者要求时，还须不影响其他旅游者行程，例外内仍须书面合同及信息和风险明示 -/
def shoppingException (agreement requested disruptsOthers : Bool) : Bool :=
  (agreement || requested) && !disruptsOthers

def shoppingArrangementMeetsArticle37
    (agreement requested disruptsOthers writtenContract basicInfo riskDisclosure : Bool) : Bool :=
  shoppingException agreement requested disruptsOthers &&
    writtenContract && basicInfo && riskDisclosure

theorem disruptionDefeatsShoppingException (agreement requested : Bool) :
    shoppingException agreement requested true = false := by
  simp [shoppingException]

example : shoppingArrangementMeetsArticle37 false true false true true true = true := rfl
example : shoppingArrangementMeetsArticle37 true false false true true false = false := rfl
```

</details>

### [秦皇岛市沿海防护林条例](https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d)

索引公布日 2024-07-30，施行日 2024-07-30。

> 第二条　本条例所称沿海防护林，是指在本市海岸高潮线起向陆地延伸一千米范围内和本市沿海国有林场范围内建立的，以防风固沙、水土保持和生物多样性保护为主要功能的沿海森林生态防御体系，具体边界范围由《秦皇岛市沿海防护林保护利用规划》界定。
> 除上述范围外，符合全国沿海防护林体系建设工程规划的纵深防护林，应当纳入《秦皇岛市沿海防护林保护利用规划》，依据国家、省有关法律、法规规定落实建设、管理和保护措施。

[第 2 条 · 规划范围及纵深防护林纳入规则 · 查看 Lean 形式化](秦皇岛市沿海防护林条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划范围及纵深防护林纳入规则。高潮线向陆地一千米范围与沿海国有林场是规划界定的一般地域范围；范围外符合全国工程规划的纵深防护林应纳入市规划。 -/
def ordinaryCoastalGeography (landwardMeters : Option Nat) (inCoastalStateForest : Bool) : Bool :=
  inCoastalStateForest || (landwardMeters.map fun meters => decide (meters ≤ 1000)).getD false

def additionalPlanningRequired (inOrdinaryGeography meetsNationalProjectPlan : Bool) : Bool :=
  !inOrdinaryGeography && meetsNationalProjectPlan

theorem coastalPlanningBoundaries :
    ordinaryCoastalGeography (some 1000) false = true ∧
    additionalPlanningRequired false true = true := by decide

example : ordinaryCoastalGeography (some 1001) true = true := by decide
example : ordinaryCoastalGeography (some 1001) false = false := by decide
example : additionalPlanningRequired false false = false := by decide
```

</details>

> 第二十二条　占用林地的单位按照国家规定标准缴纳的森林植被恢复费，应当由市、县（区）林业行政主管部门专项用于在《秦皇岛市沿海防护林保护利用规划》的范围内补植。补植面积应当不低于所占用林地面积。
> 补植沿海防护林应当符合本条例第十四条规定的有关要求，补植面积超过五公顷的，县（区）林业行政主管部门应当拟定补植方案，并提请市林业行政主管部门批准。

[第 22 条 · 森林植被恢复费的补植用途、面积及方案报批 · 查看 Lean 形式化](秦皇岛市沿海防护林条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林植被恢复费的补植用途、面积及方案报批。补植应当在规划范围内，面积不小于占用面积，并符合第十四条。超过五公顷时，还要求县级林业主管部门拟定方案并提请市级林业主管部门批准。 -/
-- 面积以平方米计，五公顷等于五万平方米。
def replantingConditions (occupiedArea replantedArea : Nat)
    (withinPlan compliesWithArticle14 countyDrafted submittedToCity : Bool) : Prop :=
  replantedArea ≥ occupiedArea ∧ withinPlan = true ∧
    compliesWithArticle14 = true ∧
    (replantedArea > 50000 → countyDrafted = true ∧ submittedToCity = true)

theorem replantingAtFiveHectares (occupiedArea : Nat)
    (withinPlan compliesWithArticle14 countyDrafted submittedToCity : Bool) :
    replantingConditions occupiedArea 50000 withinPlan compliesWithArticle14
      countyDrafted submittedToCity ↔
      50000 ≥ occupiedArea ∧ withinPlan = true ∧ compliesWithArticle14 = true := by
  have threshold : ¬ (50000 : Nat) > 50000 := by decide
  simp [replantingConditions, threshold]

example : replantingConditions 50000 50000 true true false false := by
  unfold replantingConditions
  decide

example : ¬ replantingConditions 50000 50001 true true true false := by
  unfold replantingConditions
  decide
```

</details>

> 第二十四条　在沿海防护林内从事各种活动不得妨害林木的生长，不得造成土地沙化、盐碱化、水土流失和地下水超采，不得破坏沿海防护林的生长环境和防护效能。

[第 24 条 · 沿海防护林活动禁限 · 查看 Lean 形式化](秦皇岛市沿海防护林条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沿海防护林活动禁限。活动妨害林木生长、造成所列土地和水环境后果，或者破坏生长环境或防护效能，任一项即可触发本条禁止。 -/
def activityProhibited (harmsGrowth desertifies salinizes erodes overdrawsGroundwater
    harmsGrowthEnvironment harmsProtectiveFunction : Bool) : Bool :=
  harmsGrowth || desertifies || salinizes || erodes || overdrawsGroundwater ||
    harmsGrowthEnvironment || harmsProtectiveFunction

theorem anyListedImpactProhibits (a b c d e f g : Bool)
    (h : a = true ∨ b = true ∨ c = true ∨ d = true ∨ e = true ∨ f = true ∨ g = true) :
    activityProhibited a b c d e f g = true := by
  rcases h with h | h | h | h | h | h | h <;> simp [activityProhibited, h]

example : activityProhibited false false false true false false false = true := by decide
example : activityProhibited false false false false false false false = false := by decide
```

</details>

> 第三十一条　违反本条例第二十条规定，破坏或者擅自移动沿海防护林保护标志的，由市、县（区）林业行政主管部门恢复沿海防护林保护标志，所需费用由违法者承担。

[第 31 条 · 保护标志恢复及费用 · 查看 Lean 形式化](秦皇岛市沿海防护林条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护标志恢复及费用。破坏或擅自移动保护标志时，市或县（区）林业行政主管部门恢复，违法者承担所需费用。 -/
inductive ForestMarkAuthority where
  | municipalOrCountyDistrictForestry
  deriving DecidableEq

inductive ForestMarkCostBearer where
  | violator
  deriving DecidableEq

def markRemedy (damaged moved authorized : Bool) :
    Option (ForestMarkAuthority × ForestMarkCostBearer) :=
  if damaged || (moved && !authorized) then
    some (.municipalOrCountyDistrictForestry, .violator)
  else none

theorem restorationAndCostFollowViolation (moved authorized : Bool) :
    markRemedy true moved authorized = some (.municipalOrCountyDistrictForestry, .violator) := by
  simp [markRemedy]

example : markRemedy false true false = some (.municipalOrCountyDistrictForestry, .violator) := by decide
example : markRemedy false true true = none := by decide
```

</details>

> 第三十九条　本条例所称有林地是指连续面积大于一亩、郁闭度0.2以上，附着有森林植被的沿海防护林林地。

[第 39 条 · 沿海防护林有林地的认定 · 查看 Lean 形式化](秦皇岛市沿海防护林条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沿海防护林有林地的认定。有林地须属于沿海防护林林地，连续面积严格大于一亩，郁闭度至少为百分之二十，并附着森林植被。 -/
-- 面积用亩的千分数计，郁闭度用千分数计。
def qualifyingForestedLand (areaMilliMu canopyPermille : Nat)
    (isCoastalShelterbelt hasForestVegetation : Bool) : Prop :=
  areaMilliMu > 1000 ∧ canopyPermille ≥ 200 ∧
    isCoastalShelterbelt = true ∧ hasForestVegetation = true

theorem oneMuExcluded (canopyPermille : Nat)
    (isCoastalShelterbelt hasForestVegetation : Bool) :
    ¬ qualifyingForestedLand 1000 canopyPermille isCoastalShelterbelt hasForestVegetation := by
  intro qualifies
  exact (Nat.lt_irrefl 1000) qualifies.1

example : qualifyingForestedLand 1001 200 true true := by
  unfold qualifyingForestedLand
  decide

example : ¬ qualifyingForestedLand 1001 199 true true := by
  unfold qualifyingForestedLand
  decide
```

</details>

### [秦皇岛市海水浴场管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6)

索引公布日 2019-05-30，施行日 2019-07-01。

> 第十六条　海水浴场的经营管理单位由县、区人民政府根据海水浴场的建设方式和本县、区实际情况确定。鼓励采用招标投标等公开透明的方式确定经营管理单位，并签订书面经营协议。
> 书面经营协议除一般合同条款外，还应当包括移交的过渡期、海水浴场沙滩修复、水体清理、移交设施设备质量保障以及更衣、冲淋等主要服务项目的价格和调价机制等条款。

[第 16 条 · 第二款明示的经营协议专门条款 · 查看 Lean 形式化](秦皇岛市海水浴场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款明示的经营协议专门条款。经营协议应分别载明移交过渡期、沙滩修复、水体清理、移交设施设备质量保障以及主要服务的价格和调价机制 -/
structure Article16Terms where
  transitionPeriod : Bool
  beachRestoration : Bool
  waterCleanup : Bool
  transferredEquipmentQuality : Bool
  mainServicePrices : Bool
  priceAdjustmentMechanism : Bool

def article16ListedTermsPresent (terms : Article16Terms) : Bool :=
  terms.transitionPeriod && terms.beachRestoration && terms.waterCleanup &&
    terms.transferredEquipmentQuality && terms.mainServicePrices &&
    terms.priceAdjustmentMechanism

theorem article16_missing_adjustment (terms : Article16Terms)
    (missing : terms.priceAdjustmentMechanism = false) :
    article16ListedTermsPresent terms = false := by
  simp [article16ListedTermsPresent, missing]

example : article16ListedTermsPresent ⟨true, true, true, true, true, true⟩ = true := by
  decide

example : article16ListedTermsPresent ⟨true, true, true, true, true, false⟩ = false := by
  decide
```

</details>

> 第十八条　海水浴场应当免费开放。
> 海水浴场提供游泳服务的时间由县、区人民政府海水浴场主管部门规定并公告。
> 夜间开放的海水浴场应当具备适宜的照明条件。

[第 18 条 · 第一款和第二款的开放收费与游泳服务时间公告 · 查看 Lean 形式化](秦皇岛市海水浴场管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款和第二款的开放收费与游泳服务时间公告。海水浴场免费开放，游泳服务时间由县、区人民政府海水浴场主管部门规定并公告 -/
def article18PublicAccessAndHours
    (freeEntry hoursSetByCompetentDepartment hoursAnnounced : Bool) : Bool :=
  freeEntry && hoursSetByCompetentDepartment && hoursAnnounced

theorem article18_unannounced_hours (freeEntry hoursSetByCompetentDepartment : Bool) :
    article18PublicAccessAndHours freeEntry hoursSetByCompetentDepartment false =
      false := by
  simp [article18PublicAccessAndHours]

example : article18PublicAccessAndHours true true true = true := by decide
example : article18PublicAccessAndHours true true false = false := by decide
example : article18PublicAccessAndHours false true true = false := by decide
```

</details>

### [秦皇岛市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf)

索引公布日 2024-07-30，施行日 2024-09-01。

> 第十五条　海绵设施与新建、改建、扩建建设项目主体工程应当同步设计、同步施工、同步验收、同步使用。

[第 15 条 · 海绵设施同步建设要求 · 查看 Lean 形式化](秦皇岛市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海绵设施同步建设要求。以四项独立事实表示设施与新建、改建、扩建项目主体工程的四个同步环节 -/
def synchronizedSpongeFacilities
    (design construction acceptance use : Bool) : Prop :=
  design = true ∧ construction = true ∧ acceptance = true ∧ use = true

theorem failsSynchronizationWhenStageMissing (design construction acceptance use : Bool)
    (missing : design = false ∨ construction = false ∨ acceptance = false ∨ use = false) :
    ¬ synchronizedSpongeFacilities design construction acceptance use := by
  intro satisfied
  rcases satisfied with ⟨hd, hc, ha, hu⟩
  rcases missing with h | h | h | h
  · simp [h] at hd
  · simp [h] at hc
  · simp [h] at ha
  · simp [h] at hu

example : synchronizedSpongeFacilities true true true true := by
  unfold synchronizedSpongeFacilities
  decide

example : ¬ synchronizedSpongeFacilities true true false true := by
  unfold synchronizedSpongeFacilities
  decide
```

</details>

> 第二十八条　违反本条例第十七条规定，建设单位对海绵城市设施未组织验收或者验收不合格即交付使用的，由住建或者其他有处罚权的主管部门责令改正，处海绵城市建设工程合同价款百分之二以上百分之四以下的罚款；造成损失的，依法承担赔偿责任。

[第 28 条 · 违规交付的罚款幅度 · 查看 Lean 形式化](秦皇岛市海绵城市建设管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规交付的罚款幅度。限于未组织验收或者验收不合格即交付使用的情形，以同一货币单位及整数交叉相乘表示罚款上下限 -/
def improperDeliveryFine
    (delivered acceptanceHeld acceptancePassed : Bool) (contractPrice fine : Nat) : Prop :=
  delivered = true ∧ (acceptanceHeld = false ∨ acceptancePassed = false) ∧
  2 * contractPrice ≤ 100 * fine ∧ 100 * fine ≤ 4 * contractPrice

theorem improperDeliveryFineBounds (delivered held passed : Bool) (price fine : Nat)
    (h : improperDeliveryFine delivered held passed price fine) :
    2 * price ≤ 100 * fine ∧ 100 * fine ≤ 4 * price := h.2.2

example : improperDeliveryFine true true false 10000 400 := by
  unfold improperDeliveryFine
  decide

example : ¬ improperDeliveryFine true false false 10000 401 := by
  unfold improperDeliveryFine
  decide

example : ¬ improperDeliveryFine true true true 10000 200 := by
  unfold improperDeliveryFine
  decide
```

</details>

### [秦皇岛市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09)

索引公布日 2024-07-30，施行日 2024-07-30。

> 第十二条　国家机关、社会团体、企业事业单位以及其他组织，应当成立爱国卫生工作组织，建立卫生管理制度，确定责任人员，配备卫生设施，确保室内外环境卫生达到规定标准；组织本单位职工参加爱国卫生活动，开展健康教育，建立工间健身制度，保护和促进职工健康。
> 各单位门前应当包净化、包绿化、包亮化、包美化、包秩序。

[第 12 条 · 第二款单位门前五包 · 查看 Lean 形式化](秦皇岛市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款单位门前五包。以五项独立履行事实表示门前责任，五项须同时履行 -/
def frontageDuties (clean green lit beautified orderly : Bool) : Bool :=
  clean && green && lit && beautified && orderly

theorem frontageFailsWithoutOrder (clean green lit beautified : Bool) :
    frontageDuties clean green lit beautified false = false := by
  simp [frontageDuties]

example : frontageDuties true true true true true = true := by decide
example : frontageDuties true true false true true = false := by decide
```

</details>

> 第十三条　在每年四月的爱国卫生月活动期间，集中开展以环境卫生整治、病媒生物预防控制、健康教育宣传等为主要内容的社会性、群众性爱国卫生活动。

[第 13 条 · 爱国卫生月活动安排 · 查看 Lean 形式化](秦皇岛市爱国卫生条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 爱国卫生月活动安排。四月活动期间集中组织社会性、群众性爱国卫生活动。 -/
def concentratedActivitiesRequired (month : Nat) (duringCampaign : Bool) : Bool :=
  (month == 4) && duringCampaign

theorem aprilCampaignRequiresConcentratedActivities :
    concentratedActivitiesRequired 4 true = true := by decide

example : concentratedActivitiesRequired 4 false = false := by decide
example : concentratedActivitiesRequired 5 true = false := by decide
```

</details>

> 第十四条　每月的第一个星期五为本市的“卫生与健康行动日”，各单位应当集中开展环境卫生清理和健康教育宣传活动。

[第 14 条 · 行动日的日期触发条件 · 查看 Lean 形式化](秦皇岛市爱国卫生条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行动日的日期触发条件。对已给定的合法公历日期，以月内日序和星期判定各单位集中清理、宣传义务的日期触发 -/
def healthActionDay (dayOfMonth : Nat) (isFriday : Bool) : Bool :=
  isFriday && decide (1 ≤ dayOfMonth ∧ dayOfMonth ≤ 7)

theorem laterFridayOutsideActionDay (dayOfMonth : Nat) (h : 8 ≤ dayOfMonth) :
    healthActionDay dayOfMonth true = false := by
  have beyondFirstWeek : ¬ dayOfMonth ≤ 7 := by omega
  simp [healthActionDay, beyondFirstWeek]

example : healthActionDay 7 true = true := by decide
example : healthActionDay 2 false = false := by decide
example : healthActionDay 8 true = false := by decide
```

</details>

> 第二十四条　除因科研、教学以及其他特殊情况外，城市市区内禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽。
> 饲养动物应当依法进行疫病检疫免疫。依法需要进行疫病强制免疫的动物，未经免疫不得携带外出。

[第 24 条 · 市区家畜家禽饲养限制 · 查看 Lean 形式化](秦皇岛市爱国卫生条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市区家畜家禽饲养限制。在城市市区饲养家畜家禽，科研、教学或其他特殊情况构成第一款例外。 -/
def urbanKeepingProhibited (inUrbanArea isLivestockOrPoultry research teaching specialCase : Bool) : Bool :=
  inUrbanArea && isLivestockOrPoultry && !(research || teaching || specialCase)

theorem teachingExceptionAppliesInUrbanArea (research specialCase : Bool) :
    urbanKeepingProhibited true true research true specialCase = false := by
  simp [urbanKeepingProhibited]

example : urbanKeepingProhibited true true false false false = true := by decide
example : urbanKeepingProhibited false true false false false = false := by decide
```

</details>

> 第二十九条　有害生物防制服务机构应当具备合法资质和运营条件，并在我市首次提供服务十日前将资质等基本信息提供给市爱卫办，市爱卫办应当在其门户网站上公布在我市提供服务的有害生物防制服务机构的基本信息，方便单位和个人选择与监督。

[第 29 条 · 服务机构资质与信息公布 · 查看 Lean 形式化](秦皇岛市爱国卫生条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务机构资质与信息公布。机构须具备合法资质及运营条件，在首次本市服务十日前给市爱卫办提供基本信息；市爱卫办在门户网站公布本地服务机构基本信息。 -/
def providerAdministrativeRequirementsMet (qualified operational : Bool) (daysBeforeFirstService : Nat) : Bool :=
  qualified && operational && decide (10 ≤ daysBeforeFirstService)

def portalDisclosureRequired (servesCity : Bool) : Bool :=
  servesCity == true

theorem tenDayFilingAndLocalDisclosure :
    providerAdministrativeRequirementsMet true true 10 = true ∧
    portalDisclosureRequired true = true := by decide

example : providerAdministrativeRequirementsMet true true 9 = false := by decide
example : providerAdministrativeRequirementsMet false true 11 = false := by decide
example : portalDisclosureRequired false = false := by decide
```

</details>

### [秦皇岛市物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e)

索引公布日 2024-07-30，施行日 2024-07-30。

> 第三十九条　新建物业，住宅项目的建设单位应当按照建设工程规划许可证载明的地上总建筑面积百分之零点五、最低不少于一百平方米的标准配置物业服务用房，主要用于物业服务企业开展物业服务和业主委员会日常办公。
> 物业服务用房配置不符合前款规定的，资源规划主管部门不予审核通过。

[第 39 条 · 新建住宅项目的物业服务用房面积审核 · 查看 Lean 形式化](秦皇岛市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建住宅项目的物业服务用房面积审核。以整数平方米为输入，同时检查规划许可地上总建筑面积的千分之五和一百平方米下限 -/
def serviceRoomAreaComplies (licensedAboveGround room : Nat) : Bool :=
  decide (100 ≤ room) && decide (licensedAboveGround ≤ 200 * room)

theorem serviceRoom_belowPercentage (licensedAboveGround room : Nat)
    (h : 200 * room < licensedAboveGround) :
    serviceRoomAreaComplies licensedAboveGround room = false := by
  have insufficient : ¬ licensedAboveGround ≤ 200 * room := Nat.not_le.mpr h
  simp [serviceRoomAreaComplies, insufficient]

example : serviceRoomAreaComplies 20000 100 = true := by decide
example : serviceRoomAreaComplies 20001 100 = false := by decide
example : serviceRoomAreaComplies 10000 99 = false := by decide
```

</details>

> 第七十九条　征求业主意见、召开业主大会、表决事项等需要全体业主周知的信息，除依据本条例规定公示或者公布外，还应当通过电子通信或者互联网等渠道告知有关业主。

[第 79 条 · 需要全体业主周知的信息的双渠道告知 · 查看 Lean 形式化](秦皇岛市物业管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 需要全体业主周知的信息的双渠道告知。在本条例要求的公示或者公布之外，还须以电子通信、互联网等渠道告知有关业主 -/
def ownerNoticeComplies (publicized published supplementalNotice : Bool) : Bool :=
  (publicized || published) && supplementalNotice

theorem ownerNotice_publicationAloneInsufficient (publicized published : Bool) :
    ownerNoticeComplies publicized published false = false := by
  simp [ownerNoticeComplies]

example : ownerNoticeComplies false true true = true := by decide
example : ownerNoticeComplies true false false = false := by decide
example : ownerNoticeComplies false false true = false := by decide
```

</details>

### [秦皇岛市电力设施保护条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a)

索引公布日 2024-07-30，施行日 2024-07-30。

> 第六条　电力设施受国家法律、法规保护。任何单位和个人都有保护电力设施安全的义务，有权制止危害、破坏电力设施的行为，并及时向电力行政主管部门、公安机关或者电力企业投诉、举报。
> 电力行政主管部门和电力企业应当建立投诉、举报受理制度，公开投诉、举报电话和电子邮箱等联系方式，对投诉、举报及时作出处理。

[第 6 条 · 第二款受理制度与公开义务 · 查看 Lean 形式化](秦皇岛市电力设施保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款受理制度与公开义务。电力行政主管部门和电力企业均须建立受理制度、公开联系方式并及时处理 -/
def complaintHandlingCompliant (systemEstablished contactsPublic timely : Bool) : Bool :=
  systemEstablished && contactsPublic && timely

theorem complaintHandlingRequiresTimeliness (timely : Bool) :
    complaintHandlingCompliant true true timely = timely := rfl

example : complaintHandlingCompliant true true true = true := rfl
example : complaintHandlingCompliant true true false = false := rfl
```

</details>

> 第三十二条　电力企业以及其他电力设施所有权人或者管理人违反本条例规定，引发安全事故，造成他人损失的，应当承担赔偿责任。

[第 32 条 · 条例规定的赔偿责任要件 · 查看 Lean 形式化](秦皇岛市电力设施保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例规定的赔偿责任要件。电力企业及其他设施所有权人、管理人违反条例规定且引发安全事故并造成他人损失时承担赔偿责任 -/
def compensationTriggered (coveredActor violation causedAccident thirdPartyLoss : Bool) : Bool :=
  coveredActor && violation && causedAccident && thirdPartyLoss

theorem noCompensationUnderArticleWithoutLoss (coveredActor violation causedAccident : Bool) :
    compensationTriggered coveredActor violation causedAccident false = false := by
  simp [compensationTriggered]

example : compensationTriggered true true true true = true := rfl
example : compensationTriggered true true true false = false := rfl
```

</details>

### [秦皇岛市碣石山葡萄酒产区保护条例](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c)

索引公布日 2023-07-28，施行日 2023-09-01。

> 第二条　本条例适用于碣石山葡萄酒产区保护、葡萄酒产业发展及相关管理活动。
> 本条例所称碣石山葡萄酒产区（以下简称产区）是指昌黎县、卢龙县、抚宁区行政区域，与国家地理标志产品昌黎葡萄酒原产地域保护范围一致。

[第 2 条 · 第一款及第二款地域列举 · 查看 Lean 形式化](秦皇岛市碣石山葡萄酒产区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款及第二款地域列举。地域在列举的三个行政区域之一且活动属于产区保护、产业发展或相关管理时纳入范围。 -/
inductive WineArea where
  | changli | lulong | funing | other
  deriving DecidableEq

inductive WineActivity where
  | areaProtection | industryDevelopment | relatedManagement | other
  deriving DecidableEq

def wineRegulationScope (area : WineArea) (activity : WineActivity) : Prop :=
  (area = .changli ∨ area = .lulong ∨ area = .funing) ∧
    (activity = .areaProtection ∨ activity = .industryDevelopment ∨
      activity = .relatedManagement)

theorem scope_requires_area_and_activity {area activity}
    (h : wineRegulationScope area activity) :
    area ≠ .other ∧ activity ≠ .other := by
  constructor
  · rcases h.1 with rfl | rfl | rfl <;> decide
  · rcases h.2 with rfl | rfl | rfl <;> decide

example : wineRegulationScope .funing .relatedManagement :=
  ⟨Or.inr (Or.inr rfl), Or.inr (Or.inr rfl)⟩

example : ¬ wineRegulationScope .other .industryDevelopment :=
  fun h => (scope_requires_area_and_activity h).1 rfl
```

</details>

> 第五条　市工业和信息化行政主管部门是产区保护的主管部门，负责协调产区保护、产业发展和产业服务工作。县（区）葡萄酒产业主管部门由县（区）人民政府确定，负责本行政区域内的产区保护、产业发展和产业服务的具体工作。
> 市、县（区）农业农村行政主管部门负责产区土壤质量、化肥使用、病虫害防治、酿酒葡萄种苗质量等的指导、监测和监督管理工作。
> 市、县（区）市场监督管理行政主管部门负责产区内的葡萄酒产品质量安全、知识产权保护等监督管理工作。
> 市、县（区）发展和改革、外事和商务、人力资源和社会保障、自然资源和规划、旅游和文化广电、科学技术、生态环境、应急管理、教育等行政主管部门应当按照各自法定职责，做好产区保护和产业发展相关监督管理工作。

[第 5 条 · 第一款的市、县（区）分工 · 查看 Lean 形式化](秦皇岛市碣石山葡萄酒产区保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的市、县（区）分工。市工信主管部门负责协调；由县（区）政府确定的葡萄酒产业主管部门负责本辖区具体工作。 -/
inductive WineWorkAssignment where
  | municipalCoordination | countyImplementation
  deriving DecidableEq

def wineWorkAssigned (assignment : WineWorkAssignment)
    (designatedByCounty withinCounty : Prop) : Prop :=
  match assignment with
  | .municipalCoordination => True
  | .countyImplementation => designatedByCounty ∧ withinCounty

theorem county_work_requires_local_designation {designated within : Prop}
    (h : wineWorkAssigned .countyImplementation designated within) :
    designated ∧ within := by
  exact ⟨h.1, h.2⟩

example : wineWorkAssigned .countyImplementation True True :=
  ⟨trivial, trivial⟩

example : ¬ wineWorkAssigned .countyImplementation True False :=
  fun h => (county_work_requires_local_designation h).2

example : ¬ wineWorkAssigned .countyImplementation False True :=
  fun h => (county_work_requires_local_designation h).1
```

</details>

### [秦皇岛市长城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6)

索引公布日 2024-07-30，施行日 2024-07-30。

> 第二条　条例所称长城，是指本市行政区域内长城的墙体、城堡、关隘、烽火台、敌楼、长城窑址以及附属建筑等相关历史遗存。
> 本条例所称长城段落，是指经国务院文物主管部门认定并由国务院或者省人民政府公布为文物保护单位的长城段落。
> 本条例所称长城保护范围和建设控制地带，按照河北省人民政府划定并公布的范围执行。

[第 2 条 · 第二款的长城段落认定 · 查看 Lean 形式化](秦皇岛市长城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的长城段落认定。须经国务院文物主管部门认定，并由国务院或者省人民政府公布为文物保护单位 -/
def isGreatWallSection (recognized publishedByStateCouncil publishedByProvince : Bool) : Bool :=
  recognized && (publishedByStateCouncil || publishedByProvince)

theorem recognitionWithoutPublicationInsufficient :
    isGreatWallSection true false false = false := by decide

example : isGreatWallSection true false true = true := by decide
example : isGreatWallSection false true false = false := by decide
```

</details>

> 第二十条　在长城保护范围内禁止下列活动：
> （一）取土、采矿、采石、采砂；
> （二）倾倒垃圾、排放污水、丢弃危害长城安全的废弃物；
> （三）存放易燃易爆物品及其他危险品；
> （四）种植危害长城安全的植物；
> （五）法律、法规禁止的其他活动。

[第 20 条 · 第二项的倾倒垃圾 · 查看 Lean 形式化](秦皇岛市长城保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项的倾倒垃圾。在长城保护范围内禁止倾倒垃圾 -/
def garbageDumpingProhibitionApplies (inProtectionArea dumpsGarbage : Bool) : Bool :=
  inProtectionArea && dumpsGarbage

theorem dumpingGarbageInProtectedAreaProhibited :
    garbageDumpingProhibitionApplies true true = true := by decide

example : garbageDumpingProhibitionApplies true true = true := by decide
example : garbageDumpingProhibitionApplies false true = false := by decide
```

</details>

### [秦皇岛市餐厨废弃物管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614)

索引公布日 2025-11-28，施行日 2026-01-01。

> 第三条　本条例所称餐厨废弃物，是指除居民日常生活以外的食品加工、餐饮服务、集体供餐等活动中产生的食物残余和废弃食用油脂等废弃物。
> 废弃食用油脂，是指不可再食用的动植物油脂和各类油水混合物。

[第 3 条 · 餐厨废弃物的定义及适用范围 · 查看 Lean 形式化](秦皇岛市餐厨废弃物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐厨废弃物的定义及适用范围。对食品加工、餐饮服务、集体供餐等活动产生的明确列举废弃物，居民日常生活来源不纳入本定义；不可再食用的动植物油脂与各类油水混合物均属于废弃食用油脂 -/
def discardedEdibleOil (nonEdibleAnimalOrPlantOil oilWaterMixture : Bool) : Bool :=
  nonEdibleAnimalOrPlantOil || oilWaterMixture

def listedKitchenWaste
    (residentialDailyLife listedFoodActivity foodResidue nonEdibleAnimalOrPlantOil
      oilWaterMixture : Bool) : Bool :=
  !residentialDailyLife && listedFoodActivity &&
    (foodResidue || discardedEdibleOil nonEdibleAnimalOrPlantOil oilWaterMixture)

theorem kitchenWasteDefinition (activity residue oil mixture : Bool) :
    listedKitchenWaste true activity residue oil mixture = false ∧
      (mixture = true → listedKitchenWaste false true residue oil mixture = true) := by
  cases activity <;> cases residue <;> cases oil <;> cases mixture <;> decide

example : listedKitchenWaste false true false false true = true := by decide
example : listedKitchenWaste true true true true true = false := by decide
example : listedKitchenWaste false false true true false = false := by decide
```

</details>

### [秦皇岛市饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e)

索引公布日 2024-12-02，施行日 2025-01-01。

> 第二十四条　市、县级人民政府应当采取建设水源涵养林、水土保持林和人工湿地等生态保护措施，保护饮用水水源和水质。
> 饮用水水源保护区内的林地和林地上的森林，应当划定为公益林，除科研、防治病虫害、建设护林防火设施、营造生物防火隔离带、遭受自然灾害等法定原因外，只能进行抚育、更新和低质低效林改造性质的采伐。
> 河流、湖泊、水库饮用水水源所在地县级人民政府应当在饮用水水源地的河流、湖泊、水库岸线和河流、支流、沟渠入湖泊口、水库口等重要区域建设生态沟渠、地表径流集蓄池等生态治理工程，拦截初期雨水径流和陆域面源污染，净化河流、湖泊、水库入水水质。

[第 24 条 · 第二十四条第三款 · 查看 Lean 形式化](秦皇岛市饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十四条第三款。有河流、湖泊或者水库饮用水水源的所在地县级人民政府，对所列岸线、入水口等重要区域负有生态治理工程建设职责。 -/
inductive DrinkingWaterSource24 where
  | river | lake | reservoir | other

def ecologicalProjectRequired24 (source : DrinkingWaterSource24)
    (hostCountyGovernment importantArea : Bool) : Bool :=
  let listedSource := match source with
    | .river | .lake | .reservoir => true
    | .other => false
  listedSource && hostCountyGovernment && importantArea

theorem listedSurfaceSourceProjectRequired (source : DrinkingWaterSource24)
    (listed : source = .river ∨ source = .lake ∨ source = .reservoir) :
    ecologicalProjectRequired24 source true true = true := by
  rcases listed with h | h | h <;> subst source <;> rfl

example : ecologicalProjectRequired24 .river true true = true := rfl
example : ecologicalProjectRequired24 .reservoir false true = false := rfl
example : ecologicalProjectRequired24 .lake true false = false := rfl
```

</details>

> 第二十五条　市、县级人民政府应当加强饮用水水源地城乡环境综合整治，完善城乡生活污水、生活垃圾处理设施，防止生活污水、生活垃圾污染饮用水水源。饮用水水源保护区、准保护区内村庄的生活垃圾以及未进入公共管网的生活污水应当统一收集，并在保护区、准保护区外处置和达标排放。饮用水水源保护区、准保护区内的村民委员会负责村内生活垃圾、生活污水收集设施的日常管理。
> 农业农村主管部门负责指导饮用水水源保护区、准保护区内化肥、农膜及准保护区内农药等的使用，推广农作物病虫害绿色防控等先进农业生产技术，发展绿色农业，推广生态农业；鼓励和支持饮用水水源保护区、准保护区内易发生水土流失的区域发展有利于水土保持的农业经济。
> 林业主管部门应当加强对饮用水水源保护区内森林资源保护的监督管理和林业生产化肥使用情况的指导。
> 在饮用水水源保护区内不得使用农药，在准保护区内提倡使用低毒生物农药。

[第 25 条 · 第二十五条第一款第二句 · 查看 Lean 形式化](秦皇岛市饮用水水源地保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十五条第一款第二句。饮用水水源保护区、准保护区内村庄的生活垃圾及未进入公共管网的生活污水，应统一收集、在两类区外处置和达标排放。 -/
inductive VillageWaste25 where
  | householdGarbage | householdSewage (inPublicSewer : Bool)

def villageCollectionAndDisposalRequired25 (inVillage inProtectionZone inBufferZone : Bool)
    (waste : VillageWaste25) : Bool :=
  let coveredWaste := match waste with
    | .householdGarbage => true
    | .householdSewage inPublicSewer => !inPublicSewer
  inVillage && (inProtectionZone || inBufferZone) && coveredWaste

theorem publicSewerDoesNotExemptVillageWaste (inProtectionZone inBufferZone : Bool)
    (covered : (inProtectionZone || inBufferZone) = true) :
    villageCollectionAndDisposalRequired25 true inProtectionZone inBufferZone .householdGarbage = true := by
  simp [villageCollectionAndDisposalRequired25, covered]

example : villageCollectionAndDisposalRequired25 true false true (.householdSewage false) = true := rfl
example : villageCollectionAndDisposalRequired25 true false true (.householdSewage true) = false := rfl
example : villageCollectionAndDisposalRequired25 true false false .householdGarbage = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [秦皇岛市停车场管理条例](原文/秦皇岛市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14802.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 并列三项任务](条文补录1101.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 义务](行为规范001.lean#L20) · [第 11 条 · 办理依据核对](条文补录3801.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L24) · [第 13 条 · 义务](行为规范001.lean#L28) · [第 14 条 · 书面方式](条文补录1201.lean#L13) · [第 15 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L32) · [第 17 条 · 条件义务](条文补录401.lean#L15) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 19 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 20 条 · 分句条件义务](条文补录601.lean#L14) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 22 条 · 义务](行为规范001.lean#L36) · [第 23 条 · 日数余量](条文补录001.lean#L14) · [第 24 条 · 义务](行为规范001.lean#L40) · [第 25 条 · 义务](行为规范001.lean#L44) · [26](秦皇岛市停车场管理条例.lean#L11) · [第 27 条 · 分项义务](条文补录301.lean#L30) · [第 28 条 · 任一情形](条文补录001.lean#L36) · [第 29 条 · 禁止](行为规范001.lean#L48) · [第 30 条 · 禁止](行为规范001.lean#L52) · [第 31 条 · 义务](行为规范001.lean#L56) · [第 32 条 · 义务](行为规范001.lean#L60) · [第 33 条 · 日数余量](条文补录001.lean#L52) · [34](秦皇岛市停车场管理条例.lean#L37) · [第 35 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 36 条 · 罚款区间](数值规则.lean#L11) · [第 37 条 · 罚款区间](条文补录001.lean#L65) · [第 38 条 · 罚款上限](条文补录101.lean#L13) · [第 39 条 · 罚款区间](条文补录001.lean#L81) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 42 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 43 条 · 范围含有明示项目](条文补录21201.lean#L12) · [44](秦皇岛市停车场管理条例.lean#L70) · [第 45 条 · 何时开始施行](条文补录14201.lean#L14) |
| [秦皇岛市入海河流污染防治条例](原文/秦皇岛市入海河流污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](秦皇岛市入海河流污染防治条例.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 层级履行核对](条文补录4701.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 各级职责](条文补录701.lean#L14) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 8 条 · 并列两项任务](条文补录1101.lean#L39) · [第 9 条 · 义务](行为规范001.lean#L67) · [第 10 条 · 义务](行为规范001.lean#L71) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 13 条 · 并列五项任务](条文补录1101.lean#L52) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 15 条 · 周期办理](条文补录1201.lean#L26) · [第 16 条 · 明示途径核对](条文补录2701.lean#L25) · [第 17 条 · 各级职责](条文补录701.lean#L27) · [第 18 条 · 义务](行为规范001.lean#L75) · [第 19 条 · 义务](行为规范001.lean#L79) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L12) · [22](秦皇岛市入海河流污染防治条例.lean#L32) · [第 23 条 · 义务](行为规范001.lean#L83) · [第 24 条 · 层级履行核对](条文补录4701.lean#L28) · [第 25 条 · 会同办理](条文补录1201.lean#L39) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 28 条 · 逐年办理](条文补录1201.lean#L52) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 30 条 · 义务](行为规范001.lean#L87) · [第 31 条 · 并列义务](条文补录401.lean#L28) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 33 条 · 主体许可行为](条文补录901.lean#L12) · [第 34 条 · 责任转致核对](条文补录3301.lean#L12) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 36 条 · 罚款区间](数值规则.lean#L24) · [第 37 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 38 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [39](秦皇岛市入海河流污染防治条例.lean#L66) · [40](秦皇岛市入海河流污染防治条例.lean#L78) · [第 41 条 · 何时开始施行](条文补录001.lean#L94) |
| [秦皇岛市养犬管理条例](原文/秦皇岛市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad96d13902) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [2](秦皇岛市养犬管理条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 并列五项任务](条文补录1101.lean#L65) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 9 条 · 条件义务](条文补录401.lean#L41) · [第 10 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 11 条 · 并列公开核对](条文补录2301.lean#L12) · [第 12 条 · 禁止行为与对象同案核对](条文补录14803.lean#L12) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L13) · [14](秦皇岛市养犬管理条例.lean#L65) · [第 15 条 · 日数余量](条文补录001.lean#L107) · [第 16 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 17 条 · 期限余量](数值规则.lean#L38) · [第 18 条 · 周期办理](条文补录1201.lean#L78) · [第 19 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 20 条 · 条件义务](条文补录401.lean#L54) · [第 21 条 · 条件义务](条文补录401.lean#L67) · [第 22 条 · 数量上限](条文补录101.lean#L24) · [第 23 条 · 禁止行为与对象同案核对](条文补录14202.lean#L12) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 25 条 · 前件和对应事项之期间办理](条文补录19501.lean#L8) · [第 26 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 27 条 · 立即办理](条文补录1201.lean#L91) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 29 条 · 条件义务](条文补录401.lean#L80) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L39) · [31](秦皇岛市养犬管理条例.lean#L82) · [第 32 条 · 行使选择权的主体范围](条文补录27201.lean#L9) · [第 33 条 · 日数余量](条文补录001.lean#L120) · [第 34 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 35 条 · 罚款上限](条文补录101.lean#L38) · [第 36 条 · 任一情形](条文补录001.lean#L135) · [第 37 条 · 罚款区间](条文补录001.lean#L151) · [第 38 条 · 罚款区间](条文补录001.lean#L164) · [第 39 条 · 罚款区间](条文补录001.lean#L177) · [第 40 条 · 罚款区间](条文补录001.lean#L191) · [第 41 条 · 罚款区间](条文补录001.lean#L204) · [42](秦皇岛市养犬管理条例.lean#L33) · [第 43 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 44 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 45 条 · 范围含有明示项目](条文补录21201.lean#L34) · [第 46 条 · 何时开始施行](条文补录14201.lean#L28) |
| [秦皇岛市制定地方性法规条例](原文/秦皇岛市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [8](秦皇岛市制定地方性法规条例.lean#L43) · [第 9 条 · 社会公开](条文补录1201.lean#L104) · [第 10 条 · 报告报送要求](条文补录2401.lean#L11) · [第 11 条 · 直接负责事项](条文补录801.lean#L41) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 13 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 14 条 · 日数余量](条文补录001.lean#L217) · [第 15 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 16 条 · 分句条件义务](条文补录601.lean#L40) · [第 17 条 · 义务](行为规范001.lean#L94) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 19 条 · 分项义务](条文补录301.lean#L49) · [第 20 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 21 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 22 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 26 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 27 条 · 派员职责核对](条文补录2801.lean#L39) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 32 条 · 过半数](条文补录101.lean#L53) · [第 33 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L93) · [第 35 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 37 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 39 条 · 派员职责核对](条文补录2801.lean#L52) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 41 条 · 条件义务](条文补录401.lean#L106) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 43 条 · 阶段义务](条文补录501.lean#L15) · [第 44 条 · 报告报送要求](条文补录2401.lean#L24) · [45](秦皇岛市制定地方性法规条例.lean#L13) · [第 46 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 47 条 · 过半数](条文补录101.lean#L66) · [第 48 条 · 可选决策程序](条文补录3101.lean#L68) · [第 49 条 · 可选办理方式](条文补录3101.lean#L82) · [第 50 条 · 可选决策程序](条文补录3101.lean#L96) · [第 51 条 · 报告报送要求](条文补录2401.lean#L37) · [第 52 条 · 公告发布主体](条文补录2201.lean#L12) · [第 53 条 · 日数余量](条文补录001.lean#L230) · [第 54 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 55 条 · 清单义务适用](条文补录2001.lean#L13) · [第 56 条 · 决定审批主体](条文补录2201.lean#L25) · [第 57 条 · 过半数](条文补录101.lean#L79) · [第 58 条 · 报告报送要求](条文补录2401.lean#L50) · [第 59 条 · 公告发布主体](条文补录2201.lean#L38) · [第 60 条 · 条件许可行为](条文补录901.lean#L25) · [第 61 条 · 义务](行为规范001.lean#L98) · [第 62 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 63 条 · 报告报送要求](条文补录2401.lean#L63) · [第 64 条 · 分句条件义务](条文补录601.lean#L53) · [第 65 条 · 明确事项核对](条文补录3001.lean#L25) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 67 条 · 条件义务](条文补录401.lean#L119) · [第 68 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 69 条 · 何时开始施行](条文补录14201.lean#L42) |
| [秦皇岛市国际一流旅游城市促进条例](原文/秦皇岛市国际一流旅游城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L105) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 义务](行为规范001.lean#L109) · [8](秦皇岛市国际一流旅游城市促进条例.lean#L11) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 14 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 16 条 · 并列三项任务](条文补录1101.lean#L78) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 18 条 · 条件义务](条文补录401.lean#L132) · [第 19 条 · 层级履行核对](条文补录4701.lean#L43) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 22 条 · 并列三项任务](条文补录1101.lean#L91) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L69) · [25](秦皇岛市国际一流旅游城市促进条例.lean#L38) · [第 26 条 · 并列五项任务](条文补录1101.lean#L104) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 28 条 · 事项及完整规范内容核对·履行义务](条文补录15201.lean#L11) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 30 条 · 并列三项任务](条文补录1101.lean#L117) · [第 31 条 · 会同办理](条文补录1201.lean#L117) · [第 32 条 · 并列四项任务](条文补录1101.lean#L130) · [第 33 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 36 条 · 并列两项任务](条文补录1101.lean#L143) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 38 条 · 规划方案核对](条文补录1401.lean#L39) · [第 39 条 · 层级履行核对](条文补录4701.lean#L58) · [第 40 条 · 层级履行核对](条文补录4701.lean#L73) · [第 41 条 · 层级履行核对](条文补录4701.lean#L88) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 43 条 · 层级履行核对](条文补录4701.lean#L103) · [第 44 条 · 层级履行核对](条文补录4701.lean#L118) · [第 45 条 · 义务](行为规范001.lean#L113) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 48 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 49 条 · 层级履行核对](条文补录4701.lean#L133) · [第 50 条 · 层级履行核对](条文补录4701.lean#L148) · [第 51 条 · 并列四项任务](条文补录1101.lean#L156) · [第 52 条 · 层级履行核对](条文补录4701.lean#L163) · [第 53 条 · 加强工作](条文补录1701.lean#L12) · [第 54 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 55 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 56 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 57 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 58 条 · 何时开始施行](条文补录001.lean#L243) |
| [秦皇岛市城镇排水与污水处理条例](原文/秦皇岛市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L70) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 加强工作](条文补录1701.lean#L38) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 9 条 · 条件义务](条文补录401.lean#L145) · [第 10 条 · 分句条件义务](条文补录601.lean#L66) · [第 11 条 · 层级履行核对](条文补录4701.lean#L178) · [第 12 条 · 办理程度核对](条文补录2501.lean#L39) · [第 13 条 · 组织职责核对](条文补录2801.lean#L78) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 标准规范核对](条文补录1401.lean#L52) · [16](秦皇岛市城镇排水与污水处理条例.lean#L11) · [17](秦皇岛市城镇排水与污水处理条例.lean#L27) · [18](秦皇岛市城镇排水与污水处理条例.lean#L78) · [第 19 条 · 义务](行为规范001.lean#L120) · [第 20 条 · 分句条件义务](条文补录601.lean#L79) · [第 21 条 · 义务与禁止](条文补录601.lean#L92) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 24 条 · 义务](行为规范001.lean#L124) · [第 25 条 · 义务](行为规范001.lean#L128) · [第 26 条 · 立即办理](条文补录1201.lean#L130) · [第 27 条 · 义务](行为规范001.lean#L132) · [第 28 条 · 义务与禁止](条文补录601.lean#L118) · [第 29 条 · 禁止](行为规范001.lean#L136) · [第 30 条 · 并列义务](条文补录401.lean#L171) · [第 31 条 · 义务](行为规范001.lean#L140) · [第 32 条 · 分项禁止](条文补录301.lean#L86) · [第 33 条 · 办理管理主体](条文补录2201.lean#L51) · [第 34 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 35 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 36 条 · 分项义务](条文补录301.lean#L106) · [第 37 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 39 条 · 条件义务](条文补录401.lean#L184) · [第 40 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 42 条 · 责任转致核对](条文补录3301.lean#L26) · [第 43 条 · 罚款区间](条文补录001.lean#L256) · [第 44 条 · 罚款区间](条文补录001.lean#L270) · [第 45 条 · 罚款区间](条文补录001.lean#L283) · [46](施行日期.lean#L1) |
| [秦皇岛市山海关古城保护条例](原文/秦皇岛市山海关古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录14801.lean#L11) · [第 3 条 · 办理程度核对](条文补录2501.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L147) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 8 条 · 可选申请及提议](条文补录3101.lean#L110) · [第 9 条 · 义务](行为规范001.lean#L151) · [第 10 条 · 义务](行为规范001.lean#L155) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 12 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L159) · [第 14 条 · 并列两项任务](条文补录1101.lean#L169) · [第 15 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L163) · [17](秦皇岛市山海关古城保护条例.lean#L11) · [第 18 条 · 规定要求核对](条文补录1401.lean#L65) · [第 19 条 · 义务](行为规范001.lean#L167) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 22 条 · 会同办理](条文补录1201.lean#L143) · [第 23 条 · 义务](行为规范001.lean#L171) · [第 24 条 · 并列行为核对](条文补录2301.lean#L26) · [25](秦皇岛市山海关古城保护条例.lean#L33) · [第 26 条 · 鼓励和支持措施的记录](条文补录21101.lean#L12) · [第 27 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 28 条 · 义务](行为规范001.lean#L175) · [第 29 条 · 罚款区间](条文补录001.lean#L296) · [第 30 条 · 罚款区间](条文补录001.lean#L309) · [第 31 条 · 罚款区间](条文补录001.lean#L322) · [第 32 条 · 罚款区间](数值规则.lean#L53) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 35 条 · 依规办理核对](条文补录3801.lean#L26) · [36](秦皇岛市山海关古城保护条例.lean#L65) · [第 37 条 · 何时开始施行](条文补录001.lean#L335) |
| [秦皇岛市市容管理条例](原文/秦皇岛市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 6 条 · 明示途径核对](条文补录2701.lean#L64) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 条件义务](条文补录401.lean#L197) · [第 9 条 · 条件下的义务与禁止](条文补录601.lean#L144) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 11 条 · 办理程度核对](条文补录2501.lean#L65) · [第 12 条 · 条件义务](条文补录401.lean#L210) · [第 13 条 · 直接负责事项](条文补录801.lean#L116) · [第 14 条 · 清单义务适用](条文补录2001.lean#L27) · [第 15 条 · 清单禁止适用](条文补录2001.lean#L41) · [16](秦皇岛市市容管理条例.lean#L11) · [第 17 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 18 条 · 条件义务](条文补录401.lean#L223) · [第 19 条 · 正向行为及其限定核对](条文补录14202.lean#L28) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 21 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 22 条 · 并列行为核对](条文补录2301.lean#L40) · [第 23 条 · 层级履行核对](条文补录4701.lean#L193) · [第 24 条 · 普遍禁止](条文补录701.lean#L66) · [第 25 条 · 层级履行核对](条文补录4701.lean#L208) · [第 26 条 · 并列义务](条文补录401.lean#L236) · [第 27 条 · 禁止](行为规范001.lean#L182) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L78) · [29](秦皇岛市市容管理条例.lean#L26) · [第 30 条 · 普遍禁止](条文补录701.lean#L79) · [第 31 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 32 条 · 协调关系核对](条文补录2701.lean#L77) · [第 33 条 · 义务](行为规范001.lean#L186) · [第 34 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 35 条 · 分句条件义务](条文补录601.lean#L157) · [第 36 条 · 规定要求核对](条文补录1401.lean#L91) · [第 37 条 · 罚款区间](条文补录001.lean#L348) · [第 38 条 · 罚款区间](条文补录001.lean#L361) · [第 39 条 · 罚款区间](条文补录001.lean#L374) · [第 40 条 · 罚款区间](条文补录001.lean#L388) · [第 41 条 · 罚款区间](数值规则.lean#L66) · [第 42 条 · 罚款上限](条文补录101.lean#L93) · [第 43 条 · 分句条件义务](条文补录601.lean#L170) · [第 44 条 · 罚款区间](条文补录001.lean#L403) · [第 45 条 · 罚款区间](条文补录001.lean#L416) · [第 46 条 · 分句条件义务](条文补录601.lean#L183) · [第 47 条 · 罚款区间](条文补录001.lean#L429) · [第 48 条 · 罚款区间](条文补录001.lean#L442) · [第 49 条 · 限期指令核对](条文补录2601.lean#L12) · [第 50 条 · 罚款区间](条文补录001.lean#L455) · [第 51 条 · 罚款区间](条文补录001.lean#L468) · [第 52 条 · 罚款区间](条文补录001.lean#L481) · [第 53 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 54 条 · 同版引条前件](条文补录10201.lean#L12) · [第 55 条 · 罚款区间](条文补录001.lean#L494) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 57 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 58 条 · 义务](行为规范001.lean#L190) · [第 59 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 60 条 · 何时开始施行](条文补录14201.lean#L56) |
| [秦皇岛市文明行为促进条例](原文/秦皇岛市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L128) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 4 条 · 分项义务](条文补录301.lean#L145) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 7 条 · 义务](行为规范001.lean#L197) · [8](秦皇岛市文明行为促进条例.lean#L11) · [第 9 条 · 首项核对政策支持](条文补录17501.lean#L33) · [第 10 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 14 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 15 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L48) · [第 17 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 18 条 · 义务](行为规范001.lean#L201) · [第 19 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 20 条 · 周期办理](条文补录1201.lean#L156) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 23 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 24 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 25 条 · 组织职责核对](条文补录2801.lean#L91) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 27 条 · 及时办理](条文补录1201.lean#L169) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 30 条 · 罚款区间](条文补录001.lean#L507) · [第 31 条 · 罚款区间](数值规则.lean#L79) · [第 32 条 · 罚款区间](条文补录001.lean#L520) · [第 33 条 · 罚款区间](条文补录001.lean#L533) · [第 34 条 · 罚款区间](条文补录001.lean#L549) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [36](秦皇岛市文明行为促进条例.lean#L27) · [第 37 条 · 罚款上限](条文补录101.lean#L104) · [第 38 条 · 条件许可行为](条文补录901.lean#L38) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 41 条 · 何时开始施行](条文补录14201.lean#L70) |
| [秦皇岛市旅游市场条例](原文/秦皇岛市旅游市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 5 条 · 分项义务](条文补录301.lean#L167) · [第 6 条 · 条件禁止](条文补录401.lean#L249) · [第 7 条 · 义务](行为规范001.lean#L208) · [第 8 条 · 义务](行为规范001.lean#L212) · [第 9 条 · 义务](行为规范001.lean#L216) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 11 条 · 层级履行核对](条文补录4701.lean#L223) · [第 12 条 · 规定要求核对](条文补录1401.lean#L117) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 16 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 17 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 18 条 · 前件合读与禁止行为](条文补录15301.lean#L119) · [第 19 条 · 义务](行为规范001.lean#L220) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 21 条 · 并列行为核对](条文补录2301.lean#L54) · [第 22 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 23 条 · 禁止行为](条文补录001.lean#L562) · [24](秦皇岛市旅游市场条例.lean#L11) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 26 条 · 条件义务](条文补录401.lean#L262) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 28 条 · 禁止](行为规范001.lean#L224) · [第 29 条 · 禁止](行为规范001.lean#L228) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 31 条 · 条件义务](条文补录401.lean#L275) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 34 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 35 条 · 条件义务](条文补录401.lean#L288) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L103) · [37](秦皇岛市旅游市场条例.lean#L29) · [第 38 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 39 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 40 条 · 日数余量](条文补录001.lean#L579) · [第 41 条 · 日数余量](条文补录001.lean#L592) · [第 42 条 · 并列义务](条文补录401.lean#L301) · [第 43 条 · 正向行为及其限定核对](条文补录14202.lean#L44) · [第 44 条 · 规定要求核对](条文补录1401.lean#L130) · [第 45 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 46 条 · 义务](行为规范001.lean#L232) · [第 47 条 · 条件义务](条文补录401.lean#L314) · [第 48 条 · 罚款上限](条文补录101.lean#L116) · [第 49 条 · 罚款区间](条文补录001.lean#L605) · [第 50 条 · 罚款区间](条文补录001.lean#L618) · [第 51 条 · 同版引款前件](条文补录10201.lean#L30) · [第 52 条 · 罚款区间](条文补录001.lean#L631) · [第 53 条 · 罚款区间](条文补录001.lean#L644) · [第 54 条 · 罚款区间](条文补录001.lean#L657) · [第 55 条 · 罚款区间](条文补录001.lean#L670) · [第 56 条 · 罚款区间](数值规则.lean#L92) · [第 57 条 · 罚款区间](条文补录001.lean#L683) · [第 58 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 59 条 · 罚款区间](条文补录001.lean#L696) · [第 60 条 · 罚款区间](条文补录001.lean#L710) · [第 61 条 · 同版引条前件](条文补录10201.lean#L48) · [第 62 条 · 罚款区间](条文补录001.lean#L723) · [第 63 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 64 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 65 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 67 条 · 何时开始施行](条文补录14201.lean#L84) |
| [秦皇岛市沿海防护林条例](原文/秦皇岛市沿海防护林条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [2](秦皇岛市沿海防护林条例.lean#L75) · [第 3 条 · 明确适用的标准或规范](条文补录25501.lean#L9) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 5 条 · 条件义务](条文补录401.lean#L327) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 10 条 · 义务](行为规范001.lean#L239) · [第 11 条 · 义务](行为规范001.lean#L243) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 14 条 · 比例下限](条文补录101.lean#L127) · [第 15 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 16 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 19 条 · 禁止](行为规范001.lean#L247) · [第 20 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L91) · [22](秦皇岛市沿海防护林条例.lean#L11) · [第 23 条 · 数量上限](条文补录101.lean#L140) · [24](秦皇岛市沿海防护林条例.lean#L95) · [第 25 条 · 前件合读与选择办理](条文补录15301.lean#L173) · [第 26 条 · 禁止行为](条文补录001.lean#L736) · [第 27 条 · 前件合读与禁止行为](条文补录15301.lean#L191) · [第 28 条 · 义务](行为规范001.lean#L251) · [第 29 条 · 阶段义务](条文补录501.lean#L41) · [第 30 条 · 倍数罚款](条文补录101.lean#L153) · [31](秦皇岛市沿海防护林条例.lean#L113) · [第 32 条 · 倍数罚款](条文补录101.lean#L168) · [第 33 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 34 条 · 倍数罚款](条文补录101.lean#L182) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 37 条 · 任一情形](条文补录001.lean#L754) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L104) · [39](秦皇岛市沿海防护林条例.lean#L40) · [第 40 条 · 何时开始施行](条文补录14401.lean#L14) |
| [秦皇岛市海水浴场管理条例](原文/秦皇岛市海水浴场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L187) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 5 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L258) · [第 7 条 · 明确事项核对](条文补录3001.lean#L38) · [第 8 条 · 数量下限](条文补录101.lean#L198) · [第 9 条 · 列举禁令的行为命中](条文补录12801.lean#L12) · [第 10 条 · 明确事项核对](条文补录3001.lean#L51) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 12 条 · 条件义务](条文补录401.lean#L340) · [第 13 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 14 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 15 条 · 会同分工核对](条文补录4401.lean#L12) · [16](秦皇岛市海水浴场管理条例.lean#L11) · [第 17 条 · 阶段义务](条文补录501.lean#L54) · [18](秦皇岛市海水浴场管理条例.lean#L41) · [第 19 条 · 加强工作](条文补录1701.lean#L51) · [第 20 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 21 条 · 层级履行核对](条文补录4701.lean#L238) · [第 22 条 · 义务](行为规范001.lean#L262) · [第 23 条 · 工作日数余量](条文补录001.lean#L771) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 26 条 · 数量下限](条文补录101.lean#L212) · [第 27 条 · 禁止行为](条文补录001.lean#L785) · [第 28 条 · 分项禁止](条文补录301.lean#L204) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 30 条 · 可选办理方式](条文补录3101.lean#L124) · [第 31 条 · 同版引条前件](条文补录10201.lean#L66) · [第 32 条 · 罚款区间](数值规则.lean#L105) · [第 33 条 · 罚款区间](条文补录001.lean#L805) · [第 34 条 · 罚款区间](条文补录001.lean#L819) · [第 35 条 · 罚款区间](条文补录001.lean#L832) · [第 36 条 · 罚款区间](条文补录001.lean#L848) · [第 37 条 · 罚款区间](条文补录001.lean#L867) · [第 38 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L101) · [第 39 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 41 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [第 42 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 43 条 · 何时开始施行](条文补录001.lean#L882) |
| [秦皇岛市海绵城市建设管理条例](原文/秦皇岛市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 并列两项任务](条文补录1101.lean#L182) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 并列四项任务](条文补录1101.lean#L195) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 8 条 · 义务](行为规范001.lean#L269) · [第 9 条 · 义务](行为规范001.lean#L273) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 12 条 · 并列行为核对](条文补录2301.lean#L68) · [第 13 条 · 分句条件义务](条文补录601.lean#L196) · [第 14 条 · 组织职责核对](条文补录2801.lean#L104) · [15](秦皇岛市海绵城市建设管理条例.lean#L11) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 17 条 · 条件禁止](条文补录401.lean#L353) · [第 18 条 · 义务](行为规范001.lean#L277) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 20 条 · 阶段义务](条文补录501.lean#L67) · [第 21 条 · 义务](行为规范001.lean#L281) · [第 22 条 · 义务](行为规范001.lean#L285) · [第 23 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 24 条 · 义务](行为规范001.lean#L289) · [第 25 条 · 公示公开要求](条文补录2401.lean#L76) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 27 条 · 责令事项及前提核对](条文补录13701.lean#L101) · [28](秦皇岛市海绵城市建设管理条例.lean#L39) · [第 29 条 · 同版引条前件](条文补录10201.lean#L84) · [第 30 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 31 条 · 何时开始施行](条文补录001.lean#L895) |
| [秦皇岛市爱国卫生条例](原文/秦皇岛市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L234) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 明示途径核对](条文补录2701.lean#L90) · [第 6 条 · 普遍义务](条文补录701.lean#L118) · [第 7 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 9 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [12](秦皇岛市爱国卫生条例.lean#L11) · [13](秦皇岛市爱国卫生条例.lean#L54) · [14](秦皇岛市爱国卫生条例.lean#L27) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 16 条 · 分项义务](条文补录301.lean#L251) · [第 17 条 · 清单义务适用](条文补录2001.lean#L55) · [第 18 条 · 分项义务](条文补录301.lean#L272) · [第 19 条 · 符合要求核对](条文补录3801.lean#L54) · [第 20 条 · 清单义务适用](条文补录2001.lean#L69) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 22 条 · 直接负责事项](条文补录801.lean#L176) · [第 23 条 · 标准规范核对](条文补录1401.lean#L143) · [24](秦皇岛市爱国卫生条例.lean#L68) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 28 条 · 义务](行为规范001.lean#L296) · [29](秦皇岛市爱国卫生条例.lean#L84) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 31 条 · 义务](行为规范001.lean#L300) · [第 32 条 · 阶段义务](条文补录501.lean#L80) · [第 33 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 35 条 · 罚款区间](数值规则.lean#L118) · [第 36 条 · 罚款区间](条文补录001.lean#L908) · [第 37 条 · 罚款区间](条文补录001.lean#L923) · [第 38 条 · 罚款区间](条文补录001.lean#L938) · [第 39 条 · 罚款区间](条文补录001.lean#L952) · [第 40 条 · 罚款区间](条文补录001.lean#L965) · [第 41 条 · 罚款区间](条文补录001.lean#L978) · [第 42 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 43 条 · 义务](行为规范001.lean#L304) · [第 44 条 · 列明范围的单向归入](条文补录19401.lean#L78) · [第 45 条 · 何时开始施行](条文补录14201.lean#L98) |
| [秦皇岛市物业管理条例](原文/秦皇岛市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 并列五项任务](条文补录1101.lean#L208) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 8 条 · 义务](行为规范001.lean#L311) · [第 9 条 · 制定编制主体](条文补录2201.lean#L64) · [第 10 条 · 义务](行为规范001.lean#L315) · [第 11 条 · 义务](行为规范001.lean#L319) · [第 12 条 · 支持事项](条文补录1501.lean#L12) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 15 条 · 日数余量](条文补录001.lean#L991) · [第 16 条 · 日数余量](条文补录001.lean#L1011) · [第 17 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 18 条 · 数量下限](条文补录101.lean#L231) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 20 条 · 日数余量](条文补录001.lean#L1025) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 22 条 · 分句条件义务](条文补录601.lean#L209) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 24 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 25 条 · 数量上限](条文补录101.lean#L243) · [第 26 条 · 日数余量](条文补录001.lean#L1040) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 28 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 29 条 · 择一事由和适用性核对](条文补录7901.lean#L67) · [第 30 条 · 主体许可行为](条文补录901.lean#L51) · [第 31 条 · 可选申请及提议](条文补录3101.lean#L152) · [第 32 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 33 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L44) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 36 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 37 条 · 并列行为核对](条文补录2301.lean#L82) · [第 38 条 · 日数余量](条文补录001.lean#L1059) · [39](秦皇岛市物业管理条例.lean#L11) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 42 条 · 并列行为核对](条文补录2301.lean#L96) · [第 43 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 44 条 · 义务](行为规范001.lean#L323) · [第 45 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 46 条 · 期限余量](数值规则.lean#L131) · [第 47 条 · 适用语境与选择办理](条文补录13801.lean#L45) · [第 48 条 · 可选行为记录](条文补录9901.lean#L12) · [第 49 条 · 义务](行为规范001.lean#L327) · [第 50 条 · 日数余量](条文补录001.lean#L1081) · [第 51 条 · 条件许可行为](条文补录901.lean#L64) · [第 52 条 · 日数余量](条文补录001.lean#L1096) · [第 53 条 · 统筹职责核对](条文补录2801.lean#L143) · [第 54 条 · 法律法规转致](条文补录1001.lean#L156) · [第 55 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 56 条 · 分项禁止](条文补录301.lean#L292) · [第 57 条 · 数量上限](条文补录101.lean#L257) · [第 58 条 · 并列行为核对](条文补录2301.lean#L110) · [第 59 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 60 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 61 条 · 工作日数余量](条文补录001.lean#L1112) · [第 62 条 · 工作日数余量](条文补录001.lean#L1126) · [第 63 条 · 义务](行为规范001.lean#L331) · [第 64 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 65 条 · 分项义务](条文补录301.lean#L318) · [第 66 条 · 分项义务](条文补录301.lean#L342) · [第 67 条 · 分项义务](条文补录301.lean#L366) · [第 68 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 69 条 · 工作日数余量](条文补录001.lean#L1149) · [第 70 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 71 条 · 罚款区间](条文补录001.lean#L1163) · [第 72 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 73 条 · 限期指令核对](条文补录2601.lean#L26) · [第 74 条 · 罚款区间](条文补录001.lean#L1178) · [第 75 条 · 罚款区间](条文补录001.lean#L1194) · [第 76 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 77 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 78 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [79](秦皇岛市物业管理条例.lean#L30) · [第 80 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 81 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 82 条 · 何时开始施行](条文补录14201.lean#L112) |
| [秦皇岛市电力设施保护条例](原文/秦皇岛市电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 并列三项任务](条文补录1101.lean#L221) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 5 条 · 义务](行为规范001.lean#L338) · [6](秦皇岛市电力设施保护条例.lean#L11) · [第 7 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 8 条 · 禁止](行为规范001.lean#L342) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 10 条 · 首项核对明列禁止](条文补录17501.lean#L54) · [第 11 条 · 分项禁止](条文补录301.lean#L390) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 13 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 14 条 · 禁止行为](条文补录001.lean#L1207) · [第 15 条 · 必经手续要求](条文补录3501.lean#L13) · [第 16 条 · 分项义务](条文补录301.lean#L409) · [第 17 条 · 前件合读与选择办理](条文补录15301.lean#L299) · [第 18 条 · 阶段义务](条文补录501.lean#L93) · [第 19 条 · 办理程度核对](条文补录2501.lean#L78) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 21 条 · 条件义务](条文补录401.lean#L366) · [第 22 条 · 阶段义务](条文补录501.lean#L106) · [第 23 条 · 分句条件义务](条文补录601.lean#L261) · [第 24 条 · 期限余量](数值规则.lean#L145) · [第 25 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 26 条 · 分句条件义务](条文补录601.lean#L274) · [第 27 条 · 分句条件义务](条文补录601.lean#L287) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 29 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 30 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L119) · [第 31 条 · 条件许可行为](条文补录901.lean#L77) · [32](秦皇岛市电力设施保护条例.lean#L26) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 35 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 36 条 · 何时开始施行](条文补录14201.lean#L126) |
| [秦皇岛市碣石山葡萄酒产区保护条例](原文/秦皇岛市碣石山葡萄酒产区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [2](秦皇岛市碣石山葡萄酒产区保护条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 并列两项任务](条文补录1101.lean#L234) · [5](秦皇岛市碣石山葡萄酒产区保护条例.lean#L43) · [第 6 条 · 鼓励事项](条文补录1501.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L349) · [第 8 条 · 义务](行为规范001.lean#L353) · [第 9 条 · 并列两项任务](条文补录1101.lean#L247) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 13 条 · 标准规范核对](条文补录1401.lean#L169) · [第 14 条 · 义务](行为规范001.lean#L357) · [第 15 条 · 禁止行为](条文补录001.lean#L1223) · [第 16 条 · 义务](行为规范001.lean#L361) · [第 17 条 · 清单义务适用](条文补录2001.lean#L83) · [第 18 条 · 义务](行为规范001.lean#L365) · [第 19 条 · 推进职责核对](条文补录2801.lean#L156) · [第 20 条 · 层级履行核对](条文补录4701.lean#L253) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 22 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L88) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 27 条 · 罚款区间](数值规则.lean#L159) · [第 28 条 · 何时开始施行](条文补录001.lean#L1242) |
| [秦皇岛市长城保护条例](原文/秦皇岛市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6) | 31 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [2](秦皇岛市长城保护条例.lean#L11) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 主体许可行为](条文补录901.lean#L90) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 6 条 · 开展活动](条文补录1701.lean#L77) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 10 条 · 条件义务](条文补录401.lean#L379) · [第 11 条 · 普遍禁止](条文补录701.lean#L157) · [第 12 条 · 并列义务](条文补录401.lean#L392) · [第 13 条 · 阶段义务](条文补录501.lean#L119) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 15 条 · 义务](行为规范001.lean#L372) · [第 16 条 · 报告报送要求](条文补录2401.lean#L89) · [第 17 条 · 两项禁止](条文补录601.lean#L313) · [第 18 条 · 条件义务](条文补录401.lean#L405) · [第 19 条 · 逐项禁令核对](条文补录4301.lean#L60) · [20](秦皇岛市长城保护条例.lean#L27) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 22 条 · 罚款区间](条文补录001.lean#L1255) · [第 23 条 · 罚款上限](条文补录101.lean#L269) · [第 24 条 · 罚款区间](数值规则.lean#L174) · [第 25 条 · 罚款区间](条文补录001.lean#L1271) · [第 26 条 · 罚款区间](条文补录001.lean#L1286) · [第 27 条 · 罚款区间](条文补录001.lean#L1300) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 29 条 · 处理依据转引核对](条文补录13701.lean#L137) · [第 30 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 31 条 · 何时开始施行](条文补录14201.lean#L140) |
| [秦皇岛市餐厨废弃物管理条例](原文/秦皇岛市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 依指定依据办理](条文补录1201.lean#L208) · [3](秦皇岛市餐厨废弃物管理条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 6 条 · 并列三项任务](条文补录1101.lean#L260) · [第 7 条 · 直接负责事项](条文补录801.lean#L206) · [第 8 条 · 并列行为核对](条文补录2301.lean#L124) · [第 9 条 · 政策表述与方式](条文补录1901.lean#L153) · [第 10 条 · 组织开展活动](条文补录1701.lean#L90) · [第 11 条 · 义务](行为规范001.lean#L379) · [第 12 条 · 分项禁止](条文补录301.lean#L427) · [第 13 条 · 社会公开](条文补录1201.lean#L221) · [第 14 条 · 清单义务适用](条文补录2001.lean#L97) · [第 15 条 · 数量下限](条文补录101.lean#L280) · [第 16 条 · 分项义务](条文补录301.lean#L446) · [第 17 条 · 提前量](条文补录101.lean#L297) · [第 18 条 · 数量下限](条文补录101.lean#L309) · [第 19 条 · 直接负责事项](条文补录801.lean#L221) · [第 20 条 · 义务](行为规范001.lean#L383) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 22 条 · 工作日数余量](条文补录001.lean#L1313) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 24 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 25 条 · 罚款区间](条文补录001.lean#L1327) · [第 26 条 · 罚款区间](条文补录001.lean#L1340) · [第 27 条 · 罚款区间](条文补录001.lean#L1353) · [第 28 条 · 责令事项核对](条文补录2601.lean#L40) · [第 29 条 · 罚款区间](数值规则.lean#L187) · [第 30 条 · 罚款区间](条文补录001.lean#L1366) · [第 31 条 · 罚款区间](条文补录001.lean#L1380) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 33 条 · 何时开始施行](条文补录001.lean#L1393) |
| [秦皇岛市饮用水水源地保护条例](原文/秦皇岛市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 5 条 · 分项义务](条文补录301.lean#L467) · [第 6 条 · 分项义务](条文补录301.lean#L487) · [第 7 条 · 分项义务](条文补录301.lean#L507) · [第 8 条 · 职责分工事项](条文补录801.lean#L236) · [第 9 条 · 并列三项任务](条文补录1101.lean#L273) · [第 10 条 · 工作日数余量](条文补录001.lean#L1406) · [第 11 条 · 并列两项任务](条文补录1101.lean#L286) · [第 12 条 · 条件下的义务与禁止](条文补录601.lean#L339) · [第 13 条 · 层级履行核对](条文补录4701.lean#L268) · [第 14 条 · 及时办理](条文补录1201.lean#L234) · [第 15 条 · 义务](行为规范001.lean#L390) · [第 16 条 · 普遍禁止](条文补录701.lean#L196) · [第 17 条 · 义务](行为规范001.lean#L394) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 19 条 · 分句条件义务](条文补录601.lean#L352) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 22 条 · 办理程度核对](条文补录2501.lean#L91) · [第 23 条 · 规定要求核对](条文补录1401.lean#L195) · [24](秦皇岛市饮用水水源地保护条例.lean#L11) · [25](秦皇岛市饮用水水源地保护条例.lean#L37) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 27 条 · 阶段义务](条文补录501.lean#L132) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 29 条 · 并列义务](条文补录401.lean#L418) · [第 30 条 · 义务](行为规范001.lean#L398) · [第 31 条 · 罚款区间](条文补录001.lean#L1421) · [第 32 条 · 罚款区间](数值规则.lean#L200) · [第 33 条 · 罚款区间](条文补录001.lean#L1434) · [第 34 条 · 罚款区间](条文补录001.lean#L1448) · [第 35 条 · 同版引条前件](条文补录10201.lean#L102) · [第 36 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 37 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 38 条 · 何时开始施行](条文补录001.lean#L1462) |
| [秦皇岛市海岸线保护条例](原文/秦皇岛市海岸线保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ae5ef6390e) | 待核 | [原文第 29 行](原文/秦皇岛市海岸线保护条例.md?plain=1#L29) · [节选 · 行为要求](条文节选.lean#L8) |
