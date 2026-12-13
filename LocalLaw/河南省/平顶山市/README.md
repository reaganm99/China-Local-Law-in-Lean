# 平顶山市地方性法规

[返回河南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 560 / 560 个可计条号，其中 545 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [平顶山市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361)

索引公布日 2022-06-25，施行日 2022-08-01。

> 第二十七条　有关政府部门及其工作人员应当遵守下列规定：
> （一）按照政务服务事项标准化办理政务服务事项，不得对市场主体提出规定以外的要求；
> （二）能够通过政府部门之间信息共享获取的材料，不得要求市场主体提供；
> （三）需要进行现场踏勘、现场核查、技术审查、听证论证的，应当在规定时限内及时安排，不得推诿、拖延；
> （四）遵守工作纪律，不得与市场主体有任何影响依法履职的交往。

[第 27 条 · 第二项 · 查看 Lean 形式化](平顶山市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。政府部门可共享取得的材料不得向市场主体索取。 -/
def violatesMaterialRule (shareable requestedFromBusiness : Bool) : Bool :=
  shareable && requestedFromBusiness

theorem noRequestForSharedMaterial (requested : Bool) :
    violatesMaterialRule true requested = requested := by cases requested <;> rfl

example : violatesMaterialRule true true = true := rfl
example : violatesMaterialRule false true = false := rfl
```

</details>

> 第二十九条　市、县（市）、区人民政府及其有关部门制定的规范性文件涉及限制性措施需要市场主体调整经营活动的，应当设置合理过渡期，维护公平有序的市场秩序。

[第 29 条 · 合理过渡期 · 查看 Lean 形式化](平顶山市优化营商环境条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 合理过渡期。规定范围内的机关制定规范性文件，涉及限制性措施且需要市场主体调整经营活动的，应设置合理过渡期。 -/
def transitionRequired (coveredNormativeDocument restrictive adjustmentNeeded : Bool) : Bool :=
  coveredNormativeDocument && restrictive && adjustmentNeeded

theorem noTransitionDutyWithoutAdjustment (covered restrictive : Bool) :
    transitionRequired covered restrictive false = false := by
  cases covered <;> cases restrictive <;> rfl

example : transitionRequired true true true = true := rfl
example : transitionRequired true false true = false := rfl
```

</details>

### [平顶山市住宅电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d)

国家库镜像公布日 2025-01-02，施行日 2025-03-01。

> 第十七条　电梯维护保养单位应当制定应急救援预案，应急救援电话应当保持二十四小时即时有效应答。接到电梯乘用人被困报告后，应当及时派出维护保养人员实施救援。电梯所在地为城市建成区的，维护保养人员应当在三十分钟内到达现场；电梯位于城市建成区以外区域的，应当在一个小时内到达现场，并采取必要的应急救援措施。

[第 17 条 · 维护保养人员到场时限 · 查看 Lean 形式化](平顶山市住宅电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的城市建成区，返回秒数上限。 -/
def deadline (inner : Bool) : Option Nat :=
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true = some 1800 := by decide
example : deadline false = some 3600 := by decide
```

</details>

> 第二十四条　平顶山市城乡一体化示范区管委会、平顶山市高新技术产业开发区管委会根据市人民政府的授权，依据本条例做好本辖区住宅电梯安全管理工作。

[第 24 条 · 两处管委会的管理权限 · 查看 Lean 形式化](平顶山市住宅电梯安全管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两处管委会的管理权限。城乡一体化示范区和高新技术产业开发区的管委会依市人民政府授权，依据本条例管理本辖区住宅电梯安全。 -/
inductive ElevatorAdministrationArea where
  | urbanRuralIntegrationDemonstration
  | highTechIndustrialDevelopment
  deriving DecidableEq

def committeeManagesResidentialElevator
    (committeeArea elevatorArea : ElevatorAdministrationArea)
    (authorizedByMunicipalGovernment isResidential : Bool) : Bool :=
  authorizedByMunicipalGovernment && isResidential && decide (committeeArea = elevatorArea)

theorem bothCommitteesManageWithinAuthorizedJurisdiction (area : ElevatorAdministrationArea) :
    committeeManagesResidentialElevator area area true true = true := by
  cases area <;> decide

example : committeeManagesResidentialElevator .highTechIndustrialDevelopment
    .highTechIndustrialDevelopment true true = true := by decide

example : committeeManagesResidentialElevator .highTechIndustrialDevelopment
    .urbanRuralIntegrationDemonstration true true = false := by decide

example : committeeManagesResidentialElevator .urbanRuralIntegrationDemonstration
    .urbanRuralIntegrationDemonstration false true = false := by decide

example : committeeManagesResidentialElevator .urbanRuralIntegrationDemonstration
    .urbanRuralIntegrationDemonstration true false = false := by decide
```

</details>

### [平顶山市农村自建住房建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4)

索引公布日 2025-01-02，施行日 2025-03-01。

> 第二十一条　违反本条例规定，在村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行住房建设的，依法处理。

[第 21 条 · 村庄规划区内的住房建设 · 查看 Lean 形式化](平顶山市农村自建住房建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村庄规划区内的住房建设。村庄规划区内的住房建设未依法取得乡村建设规划许可证，或者不按许可证规定施工的，依法处理。 -/
def triggersStatutoryHandling
    (villagePlanningArea buildsHousing lawfulPermit followsPermit : Bool) : Bool :=
  villagePlanningArea && buildsHousing && (!lawfulPermit || !followsPermit)

theorem permitDoesNotExcuseNonconformingConstruction :
    triggersStatutoryHandling true true true false = true := by decide

example : triggersStatutoryHandling true true false false = true := by decide
example : triggersStatutoryHandling true true true true = false := by decide
example : triggersStatutoryHandling false true false false = false := by decide
```

</details>

> 第二十四条　本条例自2025年3月1日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250301 day

theorem boundary : ¬ started 20250228 ∧ started 20250301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [平顶山市城乡规划建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f)

索引公布日 2025-12-31，施行日 2025-12-31。

> 第二十九条　违法建设当事人对限期拆除的行政决定申请行政复议或者提起行政诉讼的，除行政复议机关依法决定停止执行、人民法院依法裁定停止执行或者作出行政决定的机关认为需要停止执行外，不停止执行。

[第 29 条 · 限期拆除决定受到行政复议或行政诉讼挑战的情形 · 查看 Lean 形式化](平顶山市城乡规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期拆除决定受到行政复议或行政诉讼挑战的情形。当事人申请行政复议或提起行政诉讼后，决定继续执行，除非复议机关依法决定停止、法院依法裁定停止或作出决定的机关认为需要停止。 -/
def continuesExecutionDuringChallenge
    (reviewAuthorityLawfullyStays courtLawfullyStays issuingAuthorityRequiresStay : Bool) : Bool :=
  !(reviewAuthorityLawfullyStays || courtLawfullyStays || issuingAuthorityRequiresStay)

theorem executionContinuesWithoutStayGround :
    continuesExecutionDuringChallenge false false false = true := by decide

example : continuesExecutionDuringChallenge false false false = true := by decide
example : continuesExecutionDuringChallenge true false false = false := by decide
example : continuesExecutionDuringChallenge false true false = false := by decide
example : continuesExecutionDuringChallenge false false true = false := by decide
```

</details>

### [平顶山市城区机动车停车服务管理条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f)

索引公布日 2025-10-28，施行日 2026-01-01。

> 第十七条　经营性停车场免费停车时间不少于三十分钟，路内收费停车泊位免费停车时间不少于六十分钟。
> 军车和执行公务的警车、消防车、救护车、救援抢险车、行政执法车等以及残疾人专用机动车实行免费停放。

[第 17 条 · 两类收费停车设施及法定免费车辆 · 查看 Lean 形式化](平顶山市城区机动车停车服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类收费停车设施及法定免费车辆。经营性停车场免费时段最低三十分钟，路内收费泊位最低六十分钟，法定免费车辆免收停车费。 -/
inductive ParkingFacility where
  | commercialLot
  | paidOnStreet

def meetsMinimumFreeTime (facility : ParkingFacility) (minutes : Nat) : Bool :=
  match facility with
  | .commercialLot => decide (30 ≤ minutes)
  | .paidOnStreet => decide (60 ≤ minutes)

def parkingFeeAllowed (legallyExempt : Bool) (parkedMinutes freeMinutes : Nat) : Bool :=
  !legallyExempt && decide (freeMinutes < parkedMinutes)

theorem fortyFiveMinutesDistinguishFacilities :
    meetsMinimumFreeTime .commercialLot 45 = true ∧
    meetsMinimumFreeTime .paidOnStreet 45 = false := by decide

example : meetsMinimumFreeTime .paidOnStreet 60 = true := by decide
example : meetsMinimumFreeTime .commercialLot 29 = false := by decide
example : parkingFeeAllowed true 90 30 = false := by decide
example : parkingFeeAllowed false 90 30 = true := by decide
```

</details>

### [平顶山市城市公共汽车客运条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544)

索引公布日 2020-11-20，施行日 2021-01-01。

> 第五条　城市公共汽车客运属于社会公益性事业。市、县（市）、石龙区人民政府应当将城市公共汽车客运发展纳入国民经济和社会发展中长期规划及年度计划，将公共交通事业发展经费纳入财政保障体系，列入年度财政预算，在城市规划、财政扶持、用地供给、设施建设、路权分配、安全防范等方面优先保障城市公共汽车客运发展。

[第 5 条 · 发展计划和年度预算 · 查看 Lean 形式化](平顶山市城市公共汽车客运条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展计划和年度预算。指定地方政府将公交发展纳入中长期规划和年度计划，经费列入年度财政预算 -/
def busBudgetPlanningRule (longTermPlan annualPlan annualBudget : Bool) := longTermPlan && annualPlan && annualBudget
theorem busBudgetPlanning (budget : Bool) : busBudgetPlanningRule true true budget = budget := by simp [busBudgetPlanningRule]
example : busBudgetPlanningRule true true true = true := by decide
example : busBudgetPlanningRule true true false = false := by decide
```

</details>

> 第二十五条　城市公共汽车客运经营者应当遵守下列规定:
> （一）执行相关行业标准、规范；
> （二）执行核定的票价标准，对特殊人群减免票价；
> （三）定期对从业人员进行职业素质培训；
> （四）加强对从业人员运营服务管理；
> （五）及时向相关部门提供所需的信息和数据；
> （六）执行政府指令的抢险、救灾、防疫、处理突发事件等应急任务；
> （七）依法应当遵守的其他规定。

[第 25 条 · 第二项 · 查看 Lean 形式化](平顶山市城市公共汽车客运条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。经营者执行核定票价标准并对特殊人群执行减免 -/
def operatorFareRule (approvedFareApplied requiredDiscountApplied : Bool) := approvedFareApplied && requiredDiscountApplied
theorem operatorFare (approvedFareApplied : Bool) : operatorFareRule approvedFareApplied false = false := by simp [operatorFareRule]
example : operatorFareRule true true = true := by decide
example : operatorFareRule false true = false := by decide
```

</details>

> 第二十八条　城市公共汽车客运驾驶员从事运营服务时,应当遵守下列规定:
> （一）佩戴服务标志，遵守服务规范，衣着整洁，语言文明，礼貌待客;
> （二）遵守道路交通安全法律、法规和安全操作规程;
> （三）不得接打、浏览手机等电子设备；
> （四）按照核准的收费标准收费，向乘客提供有效车票凭证；
> （五）执行现役军人、消防救援人员、残疾人、老年人等有关优惠乘车的规定，不得拒绝或者歧视持规定证件免费乘车的乘客；
> （六）及时准确播报线路、走向和停靠站名称，提示安全注意事项，为老、幼、残、孕乘客提供必要的帮助；
> （七）在规定的线路上运营，依次进出站点，不得到站不停、无故拒载、追抢客源、滞站揽客，不得在站点外上下乘客、中途甩客、中途调头；
> （八）适时开启车辆通风换气设备，装有空调的车辆按规定开启冷暖空调设备；
> （九）发生突发事件时应当及时处置，保护乘客安全，不得先于乘客弃车逃离；
> （十）维持车内秩序，发现车内有盗窃、诈骗、侵犯乘客人身安全等违法犯罪行为，及时报警并协助公安机关调查处理；
> （十一）依法应当遵守的其他规定。

[第 28 条 · 第四项 · 查看 Lean 形式化](平顶山市城市公共汽车客运条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项。驾驶员按核准标准收费并向乘客提供有效车票凭证 -/
def driverFareRule (approvedCharge validTicketProvided : Bool) := approvedCharge && validTicketProvided
theorem driverFare (approvedCharge : Bool) : driverFareRule approvedCharge false = false := by simp [driverFareRule]
example : driverFareRule true true = true := by decide
example : driverFareRule false true = false := by decide
```

</details>

> 第三十条　乘客应当遵守下列规定:
> （一）遵守乘车秩序，在规定的停靠站点依次上下车；
> （二）按照规定票价支付车费或者出示有效乘车凭证，不得使用过期、伪造或者他人专用的乘车凭证；
> （三）不得损坏、盗窃公交车内设备；
> （四）不得携带猫、狗等动物乘车，有识别标识的服务犬除外；
> （五）不得在车厢内吸烟或者向车内外随意吐痰、乱扔垃圾；
> （六）不得躺卧、占座或者将身体部位伸出车窗外；
> （七）醉酒者、无人监护的精神病患者以及无成年人带领的学龄前儿童不得乘车；
> （八）遵守疫情防控措施；
> （九）依法应当遵守的其他规定。
> 乘客违反前款规定的，驾驶员应当及时制止或者劝阻；经制止或者劝阻拒不改正的，驾驶员可以拒绝为其提供运营服务。

[第 30 条 · 第二款拒绝服务条件 · 查看 Lean 形式化](平顶山市城市公共汽车客运条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款拒绝服务条件。驾驶员可对违规且经制止或劝阻仍不改正的乘客拒绝运营服务 -/
def refuseAfterInterventionRule (violation intervention remainsUncorrected : Bool) := violation && intervention && remainsUncorrected
theorem refuseAfterIntervention (remainsUncorrected : Bool) : refuseAfterInterventionRule true false remainsUncorrected = false := by simp [refuseAfterInterventionRule]
example : refuseAfterInterventionRule true true true = true := by decide
example : refuseAfterInterventionRule true true false = false := by decide
```

</details>

> 第三十五条　城市公共汽车客运经营者是城市公共汽车客运安全的责任主体，应当建立健全运营安全管理制度，定期对城市公共汽车客运设施进行维护或者及时抢修，检查各项安全防范措施落实情况，加大资金投入，设立安全管理机构，配备安全管理人员。
> 城市公共汽车客运经营者应当制定城市公共汽车客运安全操作规程，对从业人员加强安全管理，定期进行安全教育培训、考核。

[第 35 条 · 第一款的管理机构及人员 · 查看 Lean 形式化](平顶山市城市公共汽车客运条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的管理机构及人员。经营者须设立安全管理机构并配备安全管理人员 -/
def operatorSafetyStaffRule (managementBodyEstablished personnelAssigned : Bool) := managementBodyEstablished && personnelAssigned
theorem operatorSafetyStaff (managementBodyEstablished : Bool) : operatorSafetyStaffRule managementBodyEstablished false = false := by simp [operatorSafetyStaffRule]
example : operatorSafetyStaffRule true true = true := by decide
example : operatorSafetyStaffRule false true = false := by decide
```

</details>

> 第三十八条　城市公共汽车客运经营者应当在城市公共汽车客运主要站点的醒目位置公布禁止携带的违禁物品目录。有条件的，应当在城市公共汽车上张贴禁止携带违禁物品乘车的提示。
> 城市公共汽车客运经营者应当依法加强安全检查，乘客应当自觉接受、配合。乘客拒绝接受安全检查的，驾驶员可以拒绝为其提供运营服务。

[第 38 条 · 第一款第二句的车辆张贴提示 · 查看 Lean 形式化](平顶山市城市公共汽车客运条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第二句的车辆张贴提示。有条件时经营者须在公交车上张贴禁止携带违禁物品乘车的提示 -/
def postBusNoticeRule (conditionsAllowPosting noticePosted : Bool) := !conditionsAllowPosting || noticePosted
theorem postBusNotice (noticePosted : Bool) : postBusNoticeRule true noticePosted = noticePosted := by simp [postBusNoticeRule]
example : postBusNoticeRule true false = false := by decide
example : postBusNoticeRule false false = true := by decide
```

</details>

### [平顶山市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十二条　临街建筑物、构筑物的隔离设施，应当选用透景围墙或者绿篱、花坛、花池、栅栏等，并保持整洁。但是，需要采取特别保卫措施的单位除外。

[第 12 条 · 临街隔离设施与例外 · 查看 Lean 形式化](平顶山市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临街隔离设施与例外。通常须选用规定类型并保持整洁，需要特别保卫措施的单位除外 -/
def streetBarrierRule (specialProtection suitableKind tidy : Bool) := specialProtection || (suitableKind && tidy)
theorem streetBarrier (tidy : Bool) : streetBarrierRule false true tidy = tidy := by simp [streetBarrierRule]
example : streetBarrierRule true false false = true := by decide
example : streetBarrierRule false true false = false := by decide
```

</details>

> 第三十六条　临街门店经营者不得将餐厨垃圾随意倾倒门前，不得将泔水倒入门前垃圾桶，不得将油渍抛洒到门前路面，不得将废水倾倒于门前树木、花草上，不得将废弃物堆放于门前道路上。

[第 36 条 · 泔水和废水的两个禁止事项 · 查看 Lean 形式化](平顶山市城市市容和环境卫生管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 泔水和废水的两个禁止事项。临街门店不得将泔水倒入门前垃圾桶或将废水倾倒于门前植物 -/
def shopWasteRule (swillInEntranceBin wastewaterOnEntrancePlants : Bool) := swillInEntranceBin || wastewaterOnEntrancePlants
theorem shopWaste (wastewater : Bool) : shopWasteRule true wastewater = true := by simp [shopWasteRule]
example : shopWasteRule false true = true := by decide
example : shopWasteRule false false = false := by decide
```

</details>

> 第三十七条　环境卫生专业单位应当合法经营、文明服务，按照城市容貌标准和环境卫生质量标准在规定时间内完成道路清扫、垃圾处置、灭害消毒等工作，不得擅自停业、歇业。

[第 37 条 · 道路清扫和擅自停歇业 · 查看 Lean 形式化](平顶山市城市市容和环境卫生管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路清扫和擅自停歇业。环境卫生专业单位应按照标准及时完成道路清扫且不得擅自停业、歇业 -/
def sanitationServiceRule (timelyStandardCleaning noUnauthorizedSuspension : Bool) := timelyStandardCleaning && noUnauthorizedSuspension
theorem sanitationService (timelyStandardCleaning : Bool) : sanitationServiceRule timelyStandardCleaning false = false := by simp [sanitationServiceRule]
example : sanitationServiceRule true true = true := by decide
example : sanitationServiceRule false true = false := by decide
```

</details>

> 第五十六条　平顶山市城乡一体化示范区管委会、平顶山高新技术产业开发区管委会根据市人民政府的授权，依照本条例做好城市市容和环境卫生管理工作。

[第 56 条 · 授权管理 · 查看 Lean 形式化](平顶山市城市市容和环境卫生管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 授权管理。两管委会依据市政府授权和本条例做好市容及环境卫生管理 -/
def appearanceDelegationRule (municipallyAuthorized managementPerformed : Bool) := !municipallyAuthorized || managementPerformed
theorem appearanceDelegation (managementPerformed : Bool) : appearanceDelegationRule true managementPerformed = managementPerformed := by simp [appearanceDelegationRule]
example : appearanceDelegationRule true false = false := by decide
example : appearanceDelegationRule false false = true := by decide
```

</details>

### [平顶山市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十三条　绿地建设责任按照下列规定确定：
> （一）居住区以外的公园绿地、广场绿地、道路绿地，由城市绿化行政主管部门负责；
> （二）防护绿地、生产绿地，由城市绿化行政主管部门或者有关单位负责；
> （三）附属绿地（道路绿地除外）、居住区内的绿地，由开发建设管理单位负责；
> （四）铁路、公路、河渠、湖泊管理范围内的绿地，由有关主管部门（单位）负责；
> （五）架空电力线路走廊用地范围内的绿地，由建设用地使用权人负责。
> 前款规定以外的绿地，建设责任不明确的，由县级以上人民政府根据实际情况，按照有利于建设、方便养护管理的原则确定。

[第 13 条 · 第一款第一和第三项的公园绿地 · 查看 Lean 形式化](平顶山市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第一和第三项的公园绿地。居住区外公园绿地由绿化主管部门负责建设，居住区内绿地由开发建设管理单位负责建设 -/
def parkConstructionDutyRule (withinResidentialArea : Bool) := if withinResidentialArea then "开发建设管理单位" else "城市绿化行政主管部门"
theorem parkConstructionDuty  : parkConstructionDutyRule true = "开发建设管理单位" := rfl
example : parkConstructionDutyRule false = "城市绿化行政主管部门" := by decide
example : parkConstructionDutyRule true ≠ "城市绿化行政主管部门" := by decide
```

</details>

> 第二十条　在城市规划区内，凡应当绿化而没有绿化的裸露地面，由所在地县（市）、区人民政府明确责任单位，限期绿化。

[第 20 条 · 规划区内裸露地面 · 查看 Lean 形式化](平顶山市城市绿化条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划区内裸露地面。规划区内应绿化而未绿化的裸露地面，由当地县（市）、区政府明确责任单位并限期绿化 -/
def bareGroundGreeningRule (insidePlanningArea exposed shouldBeGreen : Bool) := insidePlanningArea && exposed && shouldBeGreen
theorem bareGroundGreening (shouldBeGreen : Bool) : bareGroundGreeningRule true true shouldBeGreen = shouldBeGreen := by simp [bareGroundGreeningRule]
example : bareGroundGreeningRule true true true = true := by decide
example : bareGroundGreeningRule false true true = false := by decide
```

</details>

> 第二十四条　城市绿化的保护和管理按照下列规定分工负责：
> （一）政府投资或者政府投资占主导地位的城市绿地，由城市绿化行政主管部门或者其委托的单位负责；
> （二）铁路、公路、河渠、湖泊用地范围内的绿地，由有关主管部门（单位）负责；
> （三）单位附属绿地，由本单位负责；
> （四）居住区内绿地，已实行物业管理的，由业主或者其委托的物业服务企业负责；未实行物业管理的，由其所在地街道办事处或者乡（镇）人民政府协调确定；
> （五）建设工程范围内保留的树木，在建设期间由建设单位负责；
> （六）古树名木以及古树后续资源，由城市绿化行政主管部门按照实际情况分株制定复壮管护方案，落实管护责任人。
> 前款规定以外的绿地，以及管护责任不清或者有争议的，由城市绿化行政主管部门确定责任人。

[第 24 条 · 第四项的居住区绿地 · 查看 Lean 形式化](平顶山市城市绿化条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项的居住区绿地。实行物业管理的由业主或其委托的物业服务企业负责，未实行的由所在地街道或乡镇协调确定 -/
def residentialGreenMaintenanceRule (managedByPropertyService : Bool) := if managedByPropertyService then "业主或其委托的物业服务企业" else "所在地街道办事处或者乡镇人民政府协调确定"
theorem residentialGreenMaintenance  : residentialGreenMaintenanceRule false = "所在地街道办事处或者乡镇人民政府协调确定" := rfl
example : residentialGreenMaintenanceRule true = "业主或其委托的物业服务企业" := by decide
example : residentialGreenMaintenanceRule false ≠ "业主或其委托的物业服务企业" := by decide
```

</details>

> 第三十四条　禁止下列损害城市绿化及其设施的行为：
> （一）在公园绿地内采摘植物花果枝叶、剥损树皮、折采种条等损害绿化的；
> （二）利用树木作为支撑物或者固定物、在树木上悬挂广告牌、钉钉、结绳晾晒、架设电线、包裹树木等损害城市树木的；
> （三）在树旁和绿地内倾倒垃圾、污水，堆放杂物，种植其他作物或者取土的；
> （四）在公园绿地内擅自驶入或者停放非作业机动车辆的；
> （五）污染、损坏建筑小品及游艺、休息、浇灌、照明等设施的；
> （六）损毁绿篱、花坛、草坪的；
> （七）在绿地内擅自设置户外广告、搭建构筑物的；
> （八）在公园绿地（居住区内的公园绿地除外）内擅自设置经营性设施和项目的；
> （九）其他损害城市绿化及其设施的行为。

[第 34 条 · 第八项的经营性设施和项目 · 查看 Lean 形式化](平顶山市城市绿化条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八项的经营性设施和项目。在居住区外的公园绿地中不得擅自设置经营性设施和项目 -/
def unauthorizedParkBusinessRule (park withinResidentialArea unauthorizedInstallation : Bool) := park && !withinResidentialArea && unauthorizedInstallation
theorem unauthorizedParkBusiness (unauthorizedInstallation : Bool) : unauthorizedParkBusinessRule true false unauthorizedInstallation = unauthorizedInstallation := by simp [unauthorizedParkBusinessRule]
example : unauthorizedParkBusinessRule true false true = true := by decide
example : unauthorizedParkBusinessRule true true true = false := by decide
```

</details>

> 第三十六条　城市绿化行政主管部门应建立健全有害植物疫情预警预报防控体系，定期向社会发布植物疫情监测预报，制定绿化防灾应急预案。
> 建设单位和个人在进行绿化时不得采用带有检疫性有害生物或者危险性有害生物的植物。对绿化植物进行有害生物防治，应当遵守有关法律、法规的规定，禁止使用明令禁止的农药，推广无公害防治措施，防止环境污染，保障生态安全。
> 城市绿化行政主管部门在城市树木发生病虫害时，应当及时督促、组织城市绿地管护责任人除治；在园林绿化、树木种植、养护、病虫害防治等方面，向社会或者管护责任人提供技术支持和咨询服务。

[第 36 条 · 第一款的行政公开和预案 · 查看 Lean 形式化](平顶山市城市绿化条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的行政公开和预案。绿化主管部门定期向社会发布监测预报并制定绿化防灾应急预案 -/
def greeningAdministrationRule (regularPublicForecast emergencyPlanAdopted : Bool) := regularPublicForecast && emergencyPlanAdopted
theorem greeningAdministration (regularPublicForecast : Bool) : greeningAdministrationRule regularPublicForecast false = false := by simp [greeningAdministrationRule]
example : greeningAdministrationRule true true = true := by decide
example : greeningAdministrationRule false true = false := by decide
```

</details>

> 第四十六条　依照本条例规定按面积处以罚款的，不足一平方米的按照一平方米计算。

[第 46 条 · 面积计罚下限 · 查看 Lean 形式化](平顶山市城市绿化条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 面积计罚下限。使用百分之一平方米作为计量单位，计算面积低于一平方米时按一平方米计算 -/
def minimumFineAreaRule (hundredths : Nat) := max 100 hundredths
theorem minimumFineArea (hundredths : Nat) (below : hundredths < 100) : minimumFineAreaRule hundredths = 100 := Nat.max_eq_left (Nat.le_of_lt below)
example : minimumFineAreaRule 99 = 100 := by decide
example : minimumFineAreaRule 100 = 100 := by decide
example : minimumFineAreaRule 101 = 101 := by decide
```

</details>

### [平顶山市居民住宅区消防安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c)

索引公布日 2023-10-23，施行日 2024-01-01。

> 第三条　居民住宅区消防安全管理贯彻预防为主、防消结合的方针，按照政府领导、部门监管、单位负责、居民参与、科技支撑的原则，实行消防安全责任制，增强居民住宅区火灾防控能力。

[第 3 条 · 消防安全原则 · 查看 Lean 形式化](平顶山市居民住宅区消防安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防安全原则。方针同时包含预防为主和防消结合 -/
def preventionPolicyRule (preventionFirst preventionAndResponse : Bool) := preventionFirst && preventionAndResponse
theorem preventionPolicy (preventionFirst : Bool) : preventionPolicyRule preventionFirst false = false := by simp [preventionPolicyRule]
example : preventionPolicyRule true true = true := by decide
example : preventionPolicyRule false true = false := by decide
```

</details>

> 第八条　消防救援机构依法实施居民住宅区消防安全综合监管，履行下列消防安全职责：
> （一）加强消防法律、法规的宣传，督促、指导有关单位做好消防宣传教育工作；
> （二）指导乡镇人民政府、街道办事处和负有消防安全监督管理职责的部门开展消防安全检查；
> （三）对居民住宅区中性质重要、功能复杂、规模大、消防安全技术要求高的消防安全重点单位开展消防监督检查；
> （四）负责居民住宅区火灾扑救、火灾事故调查工作；
> （五）受理消防安全违法行为的举报、投诉；
> （六）法律、法规规定的其他消防安全职责。

[第 8 条 · 第一项、第五项 · 查看 Lean 形式化](平顶山市居民住宅区消防安全管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项、第五项。综合监管职责包括宣传消防法律法规及受理消防安全违法举报投诉 -/
def rescueAgencyDutiesRule (publicizedLaw acceptedReports : Bool) := publicizedLaw && acceptedReports
theorem rescueAgencyDuties (publicizedLaw : Bool) : rescueAgencyDutiesRule publicizedLaw false = false := by simp [rescueAgencyDutiesRule]
example : rescueAgencyDutiesRule true true = true := by decide
example : rescueAgencyDutiesRule false true = false := by decide
```

</details>

> 第九条　公安机关应当履行下列消防安全职责：
> （一）负责查处消防救援机构依法移送的消防违法行为；
> （二）协助开展火灾扑救中消防车辆通行、停靠保障以及火灾扑救现场及周边道路的交通管制、指挥、疏导工作；
> （三）公安派出所对居民住宅区的物业服务企业、村（居）民委员会履行消防安全职责的情况开展日常消防监督检查。

[第 9 条 · 第一项 · 查看 Lean 形式化](平顶山市居民住宅区消防安全管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项。公安机关负责查处消防救援机构依法移送的消防违法行为 -/
def referredViolationRule (lawfullyReferred investigated : Bool) := !lawfullyReferred || investigated
theorem referredViolation (investigated : Bool) : referredViolationRule true investigated = investigated := by simp [referredViolationRule]
example : referredViolationRule true false = false := by decide
example : referredViolationRule false false = true := by decide
```

</details>

> 第十条　住房城乡建设部门应当履行下列消防安全职责：
> （一）按照有关规定做好居民住宅区特殊建设工程的消防设计审查、消防验收以及其他建设工程的消防验收备案、抽查；
> （二）依法对居民住宅区建设工程中的建设单位、设计单位、施工单位、工程监理单位等责任主体遵守消防法律、法规的情况进行监督检查；
> （三）指导、督促物业服务企业按照法律规定和合同约定履行消防安全职责；
> （四）指导业主依照有关规定使用专项维修资金对共用的消防设施进行维修、更新和改造；
> （五）负责居民住宅外墙保温材料的监督管理；
> （六）法律、法规规定的其他消防安全职责。

[第 10 条 · 第四项 · 查看 Lean 形式化](平顶山市居民住宅区消防安全管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项。住房城乡建设部门指导业主依规使用专项维修资金处理共用消防设施 -/
def maintenanceFundGuidanceRule (guidesFundUse coversCommonFacilityWorks : Bool) := guidesFundUse && coversCommonFacilityWorks
theorem maintenanceFundGuidance (guidesFundUse : Bool) : maintenanceFundGuidanceRule guidesFundUse false = false := by simp [maintenanceFundGuidanceRule]
example : maintenanceFundGuidanceRule true true = true := by decide
example : maintenanceFundGuidanceRule false true = false := by decide
```

</details>

> 第十一条　村（居）民委员会应当履行下列消防安全职责：
> （一）确定消防安全管理人员，落实消防安全网格化管理工作，健全消防安全制度；
> （二）制定防火安全公约，开展群众性自防自救工作，组织村（居）民开展灭火和应急疏散演练，协助开展消防宣传教育活动；
> （三）开展防火检查；
> （四）按照规定建立微型消防站，配备必要的消防器材；
> （五）协助消防救援机构及有关部门进行火灾扑救、火灾现场保护和火灾事故处理；
> （六）对空巢老人和独居残疾人、瘫痪病人等人员登记造册，帮助其排查消除火灾隐患；
> （七）法律、法规规定的其他消防安全职责。

[第 11 条 · 第二项 · 查看 Lean 形式化](平顶山市居民住宅区消防安全管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。村（居）民委员会应制定防火安全公约并协助开展消防宣传教育 -/
def committeeEducationRule (adoptedCovenant assistedEducation : Bool) := adoptedCovenant && assistedEducation
theorem committeeEducation (adoptedCovenant : Bool) : committeeEducationRule adoptedCovenant false = false := by simp [committeeEducationRule]
example : committeeEducationRule true true = true := by decide
example : committeeEducationRule false true = false := by decide
```

</details>

> 第十二条　居民住宅区的物业服务企业或者管理单位应当履行下列消防安全责任：
> （一）实行逐级消防安全责任制和岗位消防安全责任制，明确具体部门或者人员负责消防安全管理工作，成立志愿消防队伍，制定并落实管理区域的消防安全制度和操作规程；
> （二）配合相关部门开展消防工作，按照法律规定和物业服务合同约定落实消防安全防范服务事项；
> （三）开展消防安全宣传教育，在显著位置设置固定消防安全知识宣传设施，对物业服务企业员工进行消防安全培训，指导、督促业主和物业使用人遵守消防安全管理规定，定期向业主委员会、业主、物业使用人通报消防安全情况，提示消防安全风险；
> （四）按照规定建立微型消防站，配备必要的消防器材；
> （五）制定灭火和应急疏散预案，每年至少开展一次消防演练；
> （六）每年对建筑共用消防设施至少进行一次全面检测，每月至少进行一次防火检查，每日进行防火巡查，及时发现和消除火灾隐患；
> （七）对管理区域内的共用消防设施、器材及消防安全标志进行维护管理，确保完好有效；保障疏散通道、安全出口、消防车道畅通，保障消防车作业场地不被占用；
> （八）督促业主、物业使用人履行消防安全义务，对业主、物业使用人违反消防安全管理规定的行为予以劝阻、制止，不听劝阻、制止的，及时向负有消防安全监督管理职责的部门报告；
> （九）法律、法规规定的其他消防安全责任。
> 没有物业服务企业或者管理单位的居民住宅区，乡镇人民政府、街道办事处和村（居）民委员会应当组织业主委员会或者业主、物业使用人签订防火协议，确定消防安全管理人，按照规定和约定履行消防安全管理责任；居民住宅区涉及有关单位的，单位应当予以协助。

[第 12 条 · 第一款第八项 · 查看 Lean 形式化](平顶山市居民住宅区消防安全管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第八项。业主或物业使用人不听劝阻、制止的，物业服务企业或管理单位及时向监管部门报告 -/
def managementReportRule (disregardedIntervention promptlyReported : Bool) := !disregardedIntervention || promptlyReported
theorem managementReport (promptlyReported : Bool) : managementReportRule true promptlyReported = promptlyReported := by simp [managementReportRule]
example : managementReportRule true false = false := by decide
example : managementReportRule false false = true := by decide
```

</details>

> 第十三条　居民住宅区的业主大会、业主委员会应当履行下列消防安全职责：
> （一）督促业主、物业使用人遵守消防安全管理规定，落实防火安全公约和物业服务合同约定的消防安全事项；
> （二）监督物业服务企业或者其他管理人落实消防安全防范服务事项；
> （三）配合村（居）民委员会依法履行消防安全自治管理职责；
> （四）依法审核、列支、筹集专项维修资金用于共用消防设施的维修、更新和改造；
> （五）法律、法规规定的其他消防安全职责。

[第 13 条 · 第二、三项 · 查看 Lean 形式化](平顶山市居民住宅区消防安全管理条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三项。业主大会、业主委员会监督物业防范服务并配合村（居）委履行消防安全自治管理职责 -/
def ownersOversightRule (oversawServices cooperatedWithCommittee : Bool) := oversawServices && cooperatedWithCommittee
theorem ownersOversight (oversawServices : Bool) : ownersOversightRule oversawServices false = false := by simp [ownersOversightRule]
example : ownersOversightRule true true = true := by decide
example : ownersOversightRule false true = false := by decide
```

</details>

> 第十四条　居民住宅区的业主、物业使用人应当依法履行下列消防安全责任：
> （一）遵守所在居民住宅区消防安全公约和消防安全管理规定的消防安全事项；
> （二）按照自然资源和规划部门批准或者不动产权证书载明的用途使用建筑；
> （三）按照规定承担消防设施维护保养、更新和改造的相关费用；
> （四）维护消防安全，保护消防设施，预防火灾，及时报告火警；
> （五）法律、法规规定的其他消防安全责任。

[第 14 条 · 第二项 · 查看 Lean 形式化](平顶山市居民住宅区消防安全管理条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。建筑在有批准或不动产权证书记载用途的情形下，应按相应用途使用 -/
def buildingUseRule (documentedUseApplies useConforms : Bool) := !documentedUseApplies || useConforms
theorem buildingUse (useConforms : Bool) : buildingUseRule true useConforms = useConforms := by simp [buildingUseRule]
example : buildingUseRule true false = false := by decide
example : buildingUseRule false false = true := by decide
```

</details>

> 第十五条　供水、供电、供气、供热、通信等专业运营单位依法对居民住宅区内由其管理的设施设备消防安全负责，并定期进行检查和维护。

[第 15 条 · 定期检查和维护 · 查看 Lean 形式化](平顶山市居民住宅区消防安全管理条例.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定期检查和维护。专业运营单位对所管理设施设备定期检查及维护 -/
def utilityMaintenanceRule (regularInspection regularMaintenance : Bool) := regularInspection && regularMaintenance
theorem utilityMaintenance (regularInspection : Bool) : utilityMaintenanceRule regularInspection false = false := by simp [utilityMaintenanceRule]
example : utilityMaintenanceRule true true = true := by decide
example : utilityMaintenanceRule false true = false := by decide
```

</details>

> 第十六条　市、县（市）、石龙区人民政府应当将公共消防设施与其他公共基础设施统一规划、统一设计、同步建设，做好消防救援站、市政消火栓、消防取水设施、智慧消防系统等公共消防设施及消防装备的规划、建设工作。

[第 16 条 · 公共设施统筹 · 查看 Lean 形式化](平顶山市居民住宅区消防安全管理条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共设施统筹。公共消防设施与其他公共基础设施统一规划、统一设计和同步建设 -/
def coordinateInfrastructureRule (jointPlanning jointDesign simultaneousConstruction : Bool) := jointPlanning && jointDesign && simultaneousConstruction
theorem coordinateInfrastructure (synchronized : Bool) : coordinateInfrastructureRule true true synchronized = synchronized := by simp [coordinateInfrastructureRule]
example : coordinateInfrastructureRule true true true = true := by decide
example : coordinateInfrastructureRule true false true = false := by decide
```

</details>

> 第二十条　物业服务企业或者管理单位应当在居民住宅区的出入口、电梯口、防火门等醒目位置，设置提示火灾危险性、安全逃生路线、安全出口、消防设施器材使用方法的明显标志和警示标语；在疏散通道以及消火栓、灭火器、防火门、防火卷帘等消防设施器材附近，设置禁止占用、遮挡的明显标志；在消防车通道和消防车登高作业场地设置明显标志，实行划线管理，并保持畅通。

[第 20 条 · 第一处标志设置要求 · 查看 Lean 形式化](平顶山市居民住宅区消防安全管理条例.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一处标志设置要求。物业服务企业或管理单位须在醒目位置设置明显标志及警示标语 -/
def visibleWarningsRule (visibleSigns warningSlogans : Bool) := visibleSigns && warningSlogans
theorem visibleWarnings (visibleSigns : Bool) : visibleWarningsRule visibleSigns false = false := by simp [visibleWarningsRule]
example : visibleWarningsRule true true = true := by decide
example : visibleWarningsRule false true = false := by decide
```

</details>

> 第二十五条　用于居住的出租房屋应当以原设计为居住空间的卧室或者起居室为最小出租单位，不得分隔搭建后出租。
> 出租人与承租人应当约定双方的消防安全责任，出租人应当保证出租房屋符合消防安全管理规定，承租人应当在其使用范围内履行消防安全责任。
> 用于居住的出租房屋作为集体宿舍使用的，承租人应当按照规定办理相关手续，明确消防安全管理人，履行消防安全管理职责，配备相应的消防设施、器材。出租人应当对承租人履行消防安全职责的情况进行监督。

[第 25 条 · 第三款第一句的手续要求 · 查看 Lean 形式化](平顶山市居民住宅区消防安全管理条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款第一句的手续要求。作为集体宿舍使用的居住出租房，承租人须依规办理相关手续 -/
def dormitoryFormalitiesRule (usedAsCollectiveDormitory formalitiesCompleted : Bool) := !usedAsCollectiveDormitory || formalitiesCompleted
theorem dormitoryFormalities (formalitiesCompleted : Bool) : dormitoryFormalitiesRule true formalitiesCompleted = formalitiesCompleted := by simp [dormitoryFormalitiesRule]
example : dormitoryFormalitiesRule true false = false := by decide
example : dormitoryFormalitiesRule false false = true := by decide
```

</details>

> 第三十四条　平顶山高新技术产业开发区管委会、平顶山市城乡一体化示范区管委会根据市人民政府的授权，依据本条例做好本辖区居民住宅区消防安全管理工作。

[第 34 条 · 两管委会的属地管理 · 查看 Lean 形式化](平顶山市居民住宅区消防安全管理条例.lean#L175)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两管委会的属地管理。两管委会根据市人民政府授权依据条例做好辖区内管理 -/
def fireManagementDelegationRule (municipallyAuthorized localManagementPerformed : Bool) := !municipallyAuthorized || localManagementPerformed
theorem fireManagementDelegation (localManagementPerformed : Bool) : fireManagementDelegationRule true localManagementPerformed = localManagementPerformed := by simp [fireManagementDelegationRule]
example : fireManagementDelegationRule true false = false := by decide
example : fireManagementDelegationRule false false = true := by decide
```

</details>

### [平顶山市建设工地扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十七条　实行城市化管理区域内的建设工地禁止现场搅拌混凝土和配制砂浆。
> 实行城市化管理区域的具体范围，由市、县（市）、石龙区人民政府划定。

[第 17 条 · 城市化管理区域的施工现场及划定机关 · 查看 Lean 形式化](平顶山市建设工地扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市化管理区域的施工现场及划定机关。城市化管理区域内禁止现场搅拌混凝土或者配制砂浆，具体范围由市、县（市）、石龙区人民政府划定。 -/
inductive DelimitingGovernment where
  | municipality
  | countyOrCountyLevelCity
  | shilongDistrict
  | other

def mayDelimitUrbanManagementArea (government : DelimitingGovernment) : Bool :=
  match government with
  | .municipality | .countyOrCountyLevelCity | .shilongDistrict => true
  | .other => false

def onsiteWorkProhibited (urbanManagement mixesConcrete preparesMortar : Bool) : Bool :=
  urbanManagement && (mixesConcrete || preparesMortar)

theorem eitherOperationTriggersProhibition :
    onsiteWorkProhibited true true false = true ∧
    onsiteWorkProhibited true false true = true := by decide

example : onsiteWorkProhibited true true true = true := by decide
example : onsiteWorkProhibited false true true = false := by decide
example : mayDelimitUrbanManagementArea .shilongDistrict = true := by decide
example : mayDelimitUrbanManagementArea .other = false := by decide
```

</details>

### [平顶山市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十六条　公民应当文明就医，自觉遵守下列规范：
> （一）文明就医，遵守诊疗服务制度；
> （二）尊重医务人员，配合开展诊疗活动；
> （三）尊重其他患者隐私；
> （四）通过合法途径解决医疗纠纷；
> （五）其他应当遵守的文明就医行为规范。

[第 16 条 · 第三、四项 · 查看 Lean 形式化](平顶山市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三、四项。文明就医时应尊重其他患者隐私，发生医疗纠纷时应通过合法途径解决。 -/
def compliesWithPatientConduct (respectsOthersPrivacy hasDispute lawfulResolution : Bool) : Bool :=
  respectsOthersPrivacy && (!hasDispute || lawfulResolution)

theorem privacyStillRequiredWithoutDispute (respectsPrivacy lawfulResolution : Bool) :
    compliesWithPatientConduct respectsPrivacy false lawfulResolution = respectsPrivacy := by
  cases respectsPrivacy <;> rfl

example : compliesWithPatientConduct true true true = true := rfl
example : compliesWithPatientConduct true true false = false := rfl
```

</details>

> 第十七条　公民应当文明用网，自觉遵守下列规范：
> （一）文明上网，诚信用网，理性表达，不侮辱、诽谤、骚扰他人，远离不良网站，维护网络安全和秩序；
> （二）保守国家秘密、商业秘密；
> （三）尊重他人隐私；
> （四）不编造、发布、传播虚假、低俗、淫秽、暴力信息；
> （五）提升自身网络素养，积极参与网络文明建设，争做新时代平顶山好网民；
> （六）其他应当遵守的文明用网行为规范。

[第 17 条 · 第四项 · 查看 Lean 形式化](平顶山市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项。在网上编造、发布或传播本项列举的四类信息之一，即违反该项规范。 -/
def violatesOnlineContentRule (fabricates publishes distributes listedContent : Bool) : Bool :=
  (fabricates || publishes || distributes) && listedContent

theorem publicationAloneViolates (listedContent : Bool) :
    violatesOnlineContentRule false true false listedContent = listedContent := rfl

example : violatesOnlineContentRule false false true true = true := rfl
example : violatesOnlineContentRule true true true false = false := rfl
```

</details>

> 第二十四条　鼓励和支持无偿献血，捐献造血干细胞、人体组织及器官等行为，尊重和保护捐献人的捐献意愿、捐献行为和人格尊严，依法保障捐献者的合法权益。

[第 24 条 · 捐献行为的倡导及捐献者保护 · 查看 Lean 形式化](平顶山市文明行为促进条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献行为的倡导及捐献者保护。鼓励和支持条文涵盖的捐献行为，尊重和保护捐献人的意愿、行为和人格尊严，依法保障捐献者的合法权益。以是否属于本条涵盖的捐献事项为前提。 -/
inductive DonationMeasure where
  | encourage
  | support
  | respectAndProtectWishes
  | respectAndProtectConduct
  | respectAndProtectDignity
  | safeguardRightsAccordingToLaw

def donationMeasureApplies (coveredByArticle : Bool)
    (measure : DonationMeasure) (rightIsLawful : Bool) : Bool :=
  match measure with
  | .safeguardRightsAccordingToLaw => coveredByArticle && rightIsLawful
  | _ => coveredByArticle

theorem coveredDonationReceivesStatutoryProtections (measure : DonationMeasure) :
    donationMeasureApplies true measure true = true := by
  cases measure <;> decide

example : donationMeasureApplies true .respectAndProtectWishes false = true := by decide

example : donationMeasureApplies true .safeguardRightsAccordingToLaw true = true := by decide

example : donationMeasureApplies true .safeguardRightsAccordingToLaw false = false := by decide

example : donationMeasureApplies false .support true = false := by decide
```

</details>

### [平顶山市汝瓷文化保护条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711)

索引公布日 2022-10-11，施行日 2023-01-01。

> 第十四条　本条例第十三条规定范围以外，符合下列条件的，经申请可以列入名录，予以保护：
> （一）能够反映汝瓷烧制技艺的窑址、作坊；
> （二）历史上各时代具有汝瓷文化价值的重要实物、艺术品、文献、手稿和图书影像资料等；
> （三）熟练掌握、运用和传承汝瓷烧制技艺项目相关技艺，具有代表性、典型性、影响力和传承传播特点的专业人员；
> （四）具有汝瓷文化价值的民间文学、艺术和民俗等；
> （五）需要保护的其他汝瓷文化资源。

[第 14 条 · 申请列入保护名录 · 查看 Lean 形式化](平顶山市汝瓷文化保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请列入保护名录。第十三条范围之外的资源，符合任一列举条件并经申请，才可按本条纳入。 -/
def eligibleOnApplication
    (inArticle13 applied kilnOrWorkshop significantMaterial skilledPerson folkCulture otherProtected : Bool) :
    Bool :=
  !inArticle13 && applied &&
    (kilnOrWorkshop || significantMaterial || skilledPerson || folkCulture || otherProtected)

theorem mandatoryScopeExcluded (applied kiln material person folk other : Bool) :
    eligibleOnApplication true applied kiln material person folk other = false := rfl

example : eligibleOnApplication false true false false false true false = true := rfl
example : eligibleOnApplication false false false false false true false = false := rfl
```

</details>

> 第二十八条　对汝瓷文化资源具有重大价值、相对集中、保持完整的历史文化街区、传统村落、特色产业集聚区等特定区域，市人民政府应当实行区域性整体保护。
> 市人民政府应当积极推进设立汝瓷文化生态保护区，并在政策优惠、资金投入和基础设施建设等方面给予扶持。

[第 28 条 · 第一款整体保护 · 查看 Lean 形式化](平顶山市汝瓷文化保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款整体保护。特定区域内汝瓷文化资源具有重大价值、相对集中、保持完整的，市政府应实行区域性整体保护。 -/
def integratedProtectionRequired (specifiedArea significant concentrated intact : Bool) : Bool :=
  specifiedArea && significant && concentrated && intact

theorem integrityRequired (specifiedArea significant concentrated : Bool) :
    integratedProtectionRequired specifiedArea significant concentrated false = false := by
  cases specifiedArea <;> cases significant <;> cases concentrated <;> rfl

example : integratedProtectionRequired true true true true = true := rfl
example : integratedProtectionRequired true true false true = false := rfl
```

</details>

### [平顶山市河道保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第四十三条　平顶山城乡一体化示范区管委会、平顶山高新技术产业开发区管委会根据市人民政府的授权或者委托，依照本条例做好河道保护工作。

[第 43 条 · 平顶山城乡一体化示范区管委会和平顶山高新技术产业开发区管委会 · 查看 Lean 形式化](平顶山市河道保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平顶山城乡一体化示范区管委会和平顶山高新技术产业开发区管委会。两管委会根据市人民政府的授权或者委托，依照本条例做好河道保护工作。 -/
inductive RiverProtectionBody where
  | urbanRuralDemonstrationCommittee
  | highTechDevelopmentCommittee
  | other
  deriving DecidableEq

def riverProtectionUnderRegulation
    (body : RiverProtectionBody) (cityAuthorized cityEntrusted : Bool) : Bool :=
  match body with
  | .urbanRuralDemonstrationCommittee | .highTechDevelopmentCommittee =>
      cityAuthorized || cityEntrusted
  | .other => false

theorem committeeEntrustedByCityActsUnderRegulation
    (body : RiverProtectionBody) (cityAuthorized : Bool)
    (listed : body = .urbanRuralDemonstrationCommittee ∨
        body = .highTechDevelopmentCommittee) :
    riverProtectionUnderRegulation body cityAuthorized true = true := by
  rcases listed with h | h <;>
    subst body <;>
    cases cityAuthorized <;>
    rfl

example : riverProtectionUnderRegulation .urbanRuralDemonstrationCommittee true false = true := rfl
example : riverProtectionUnderRegulation .highTechDevelopmentCommittee false true = true := rfl
example : riverProtectionUnderRegulation .highTechDevelopmentCommittee false false = false := rfl
example : riverProtectionUnderRegulation .other true true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [平顶山市优化营商环境条例](原文/平顶山市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L19) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 6 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 条件义务](条文补录401.lean#L28) · [第 10 条 · 条件义务](条文补录401.lean#L41) · [第 11 条 · 层级履行核对](条文补录4701.lean#L13) · [第 12 条 · 鼓励支持职责核对](条文补录2801.lean#L13) · [第 13 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [第 14 条 · 义务](行为规范001.lean#L23) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 16 条 · 机构身份与禁止事项记录](条文补录14802.lean#L28) · [第 17 条 · 机构身份与应办事项记录](条文补录14802.lean#L46) · [第 18 条 · 机构身份与应办事项记录](条文补录14802.lean#L64) · [第 19 条 · 条件禁止](条文补录401.lean#L54) · [第 20 条 · 义务](行为规范001.lean#L27) · [第 21 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L31) · [第 23 条 · 机构身份与应办事项记录](条文补录14802.lean#L82) · [第 24 条 · 正向行为及其限定核对](条文补录14804.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L35) · [第 26 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [27](平顶山市优化营商环境条例.lean#L11) · [第 28 条 · 及时办理](条文补录1201.lean#L13) · [29](平顶山市优化营商环境条例.lean#L29) · [第 30 条 · 义务](行为规范001.lean#L39) · [第 31 条 · 机构身份与应办事项记录](条文补录14802.lean#L100) · [第 32 条 · 义务和选项分句分别核对](条文补录14808.lean#L12) · [第 33 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [第 34 条 · 机构身份与应办事项记录](条文补录14802.lean#L118) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 37 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 38 条 · 何时开始施行](条文补录001.lean#L14) |
| [平顶山市住宅电梯安全管理条例](原文/平顶山市住宅电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L75) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L46) · [第 7 条 · 义务](行为规范001.lean#L50) · [第 8 条 · 义务](行为规范001.lean#L54) · [第 9 条 · 日数余量](条文补录001.lean#L77) · [第 10 条 · 鼓励事项](条文补录1501.lean#L26) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 义务](行为规范001.lean#L58) · [第 14 条 · 分项禁止](条文补录301.lean#L93) · [第 15 条 · 数量下限](条文补录101.lean#L13) · [第 16 条 · 任一情形](条文补录001.lean#L91) · [17](平顶山市住宅电梯安全管理条例.lean#L13) · [第 18 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L62) · [第 20 条 · 组织职责核对](条文补录2801.lean#L26) · [第 21 条 · 罚款区间](条文补录001.lean#L110) · [第 22 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 23 条 · 法律法规转致](条文补录1001.lean#L26) · [24](平顶山市住宅电梯安全管理条例.lean#L39) · [第 25 条 · 何时开始施行](条文补录001.lean#L123) |
| [平顶山市农村自建住房建设管理条例](原文/平顶山市农村自建住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 义务](行为规范001.lean#L69) · [第 8 条 · 分句条件义务](条文补录601.lean#L14) · [第 9 条 · 规划方案核对](条文补录1401.lean#L39) · [第 10 条 · 义务与禁止](条文补录601.lean#L27) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 12 条 · 义务](行为规范001.lean#L73) · [第 13 条 · 数量下限](条文补录101.lean#L32) · [第 14 条 · 工作日数余量](条文补录001.lean#L136) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 16 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 17 条 · 协调关系核对](条文补录2701.lean#L12) · [第 18 条 · 分项义务](条文补录301.lean#L118) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L77) · [21](平顶山市农村自建住房建设管理条例.lean#L11) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 23 条 · 法律法规转致](条文补录1001.lean#L52) · [24](施行日期.lean#L1) |
| [平顶山市城乡规划建设管理条例](原文/平顶山市城乡规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 义务](行为规范001.lean#L80) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 6 条 · 普遍义务](条文补录701.lean#L40) · [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L84) · [第 9 条 · 加强工作](条文补录1701.lean#L25) · [第 10 条 · 规定要求核对](条文补录1401.lean#L52) · [第 11 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 12 条 · 条件义务](条文补录401.lean#L67) · [第 13 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L80) · [第 16 条 · 分项义务](条文补录301.lean#L138) · [第 17 条 · 义务](行为规范001.lean#L88) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 20 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 21 条 · 分项义务](条文补录301.lean#L158) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 23 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L12) · [第 24 条 · 条件义务](条文补录401.lean#L93) · [第 25 条 · 列举情形之一](条文补录301.lean#L176) · [第 26 条 · 任一情形](条文补录001.lean#L150) · [第 27 条 · 日数余量](条文补录001.lean#L168) · [第 28 条 · 阶段义务](条文补录501.lean#L28) · [29](平顶山市城乡规划建设管理条例.lean#L11) · [第 30 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 31 条 · 条件义务](条文补录401.lean#L106) · [第 32 条 · 日数余量](条文补录001.lean#L186) · [第 33 条 · 分句条件义务](条文补录601.lean#L53) · [第 34 条 · 条件义务](条文补录401.lean#L119) · [第 35 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 36 条 · 主体权利行使](条文补录901.lean#L25) · [第 37 条 · 法律法规转致](条文补录1001.lean#L65) · [第 38 条 · 任一情形](条文补录001.lean#L204) · [第 39 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 40 条 · 罚款区间](数值规则.lean#L27) · [第 41 条 · 罚款区间](条文补录001.lean#L223) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 43 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 44 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 45 条 · 何时开始施行](条文补录14201.lean#L14) |
| [平顶山市城区机动车停车服务管理条例](原文/平顶山市城区机动车停车服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L95) · [第 6 条 · 职责分工事项](条文补录801.lean#L71) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 义务](行为规范001.lean#L99) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 10 条 · 鼓励事项](条文补录1501.lean#L54) · [第 11 条 · 并列义务](条文补录401.lean#L132) · [第 12 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 13 条 · 鼓励事项](条文补录1501.lean#L68) · [第 14 条 · 分句条件义务](条文补录601.lean#L66) · [第 15 条 · 期限余量](数值规则.lean#L40) · [第 16 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [17](平顶山市城区机动车停车服务管理条例.lean#L11) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 19 条 · 义务](行为规范001.lean#L103) · [第 20 条 · 分项义务](条文补录301.lean#L193) · [第 21 条 · 分项义务](条文补录301.lean#L214) · [第 22 条 · 分项禁止](条文补录301.lean#L234) · [第 23 条 · 义务](行为规范001.lean#L107) · [第 24 条 · 罚款区间](条文补录001.lean#L237) · [第 25 条 · 罚款区间](条文补录001.lean#L250) · [第 26 条 · 罚款区间](条文补录001.lean#L263) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 28 条 · 法律法规转致](条文补录1001.lean#L104) · [第 29 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 30 条 · 何时开始施行](条文补录14201.lean#L28) |
| [平顶山市城市公共汽车客运条例](原文/平顶山市城市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L257) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [5](平顶山市城市公共汽车客运条例.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 分句条件义务](条文补录601.lean#L79) · [第 8 条 · 普遍禁止](条文补录701.lean#L53) · [第 9 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L12) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 12 条 · 条件义务](条文补录401.lean#L145) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 14 条 · 分句条件义务](条文补录601.lean#L92) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 17 条 · 组织活动](条文补录1701.lean#L38) · [第 18 条 · 并列三项任务](条文补录1101.lean#L26) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 22 条 · 事前履责分支核对](条文补录3701.lean#L40) · [第 23 条 · 提前量](条文补录101.lean#L44) · [第 24 条 · 义务](行为规范001.lean#L114) · [25](平顶山市城市公共汽车客运条例.lean#L21) · [第 26 条 · 义务](行为规范001.lean#L118) · [第 27 条 · 清单义务适用](条文补录2001.lean#L27) · [28](平顶山市城市公共汽车客运条例.lean#L38) · [第 29 条 · 及时办理](条文补录1201.lean#L52) · [30](平顶山市城市公共汽车客运条例.lean#L59) · [第 31 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 33 条 · 义务](行为规范001.lean#L122) · [第 34 条 · 期限余量](数值规则.lean#L55) · [35](平顶山市城市公共汽车客运条例.lean#L79) · [第 36 条 · 义务](行为规范001.lean#L126) · [第 37 条 · 义务](行为规范001.lean#L130) · [38](平顶山市城市公共汽车客运条例.lean#L90) · [第 39 条 · 禁止行为](条文补录001.lean#L277) · [第 40 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 41 条 · 会同办理](条文补录1201.lean#L65) · [第 42 条 · 法律法规转致](条文补录1001.lean#L117) · [第 43 条 · 罚款区间](条文补录001.lean#L299) · [第 44 条 · 罚款区间](条文补录001.lean#L312) · [第 45 条 · 罚款区间](条文补录001.lean#L325) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 47 条 · 罚款区间](条文补录001.lean#L338) · [第 48 条 · 罚款区间](条文补录001.lean#L351) · [第 49 条 · 罚款区间](条文补录001.lean#L364) · [第 50 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 51 条 · 何时开始施行](条文补录001.lean#L377) |
| [平顶山市城市市容和环境卫生管理条例](原文/平顶山市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d) | 57 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 7 条 · 加强工作](条文补录1701.lean#L64) · [第 8 条 · 办理管理主体](条文补录2201.lean#L12) · [第 9 条 · 办理管理主体](条文补录2201.lean#L25) · [第 10 条 · 分项义务](条文补录301.lean#L273) · [第 11 条 · 标准规范核对](条文补录1401.lean#L78) · [12](平顶山市城市市容和环境卫生管理条例.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L158) · [第 14 条 · 禁止](行为规范001.lean#L137) · [第 15 条 · 任一情形](条文补录001.lean#L390) · [第 16 条 · 并列三项任务](条文补录1101.lean#L39) · [第 17 条 · 及时办理](条文补录1201.lean#L78) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 19 条 · 禁止](行为规范001.lean#L141) · [第 20 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 21 条 · 并列两项任务](条文补录1101.lean#L52) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 23 条 · 两项禁止](条文补录601.lean#L118) · [第 24 条 · 及时办理](条文补录1201.lean#L91) · [第 25 条 · 普遍禁止](条文补录701.lean#L66) · [第 26 条 · 分项义务](条文补录301.lean#L292) · [第 27 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 29 条 · 禁止](行为规范001.lean#L145) · [第 30 条 · 义务](行为规范001.lean#L149) · [第 31 条 · 普遍义务](条文补录701.lean#L79) · [第 32 条 · 禁令和义务分句分别核对](条文补录10301.lean#L12) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 34 条 · 普遍禁止](条文补录701.lean#L92) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L55) · [36](平顶山市城市市容和环境卫生管理条例.lean#L21) · [37](平顶山市城市市容和环境卫生管理条例.lean#L31) · [第 38 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 39 条 · 禁止行为](条文补录001.lean#L405) · [第 40 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 41 条 · 罚款区间](条文补录001.lean#L423) · [第 42 条 · 罚款区间](条文补录001.lean#L436) · [第 43 条 · 罚款区间](条文补录001.lean#L450) · [第 44 条 · 罚款区间](条文补录001.lean#L466) · [第 45 条 · 罚款区间](条文补录001.lean#L480) · [第 46 条 · 罚款区间](数值规则.lean#L68) · [第 47 条 · 罚款区间](条文补录001.lean#L494) · [第 48 条 · 罚款区间](条文补录001.lean#L507) · [第 49 条 · 罚款区间](条文补录001.lean#L523) · [第 50 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 51 条 · 罚款区间](条文补录001.lean#L536) · [第 52 条 · 罚款区间](条文补录001.lean#L550) · [第 53 条 · 罚款区间](条文补录001.lean#L566) · [第 54 条 · 罚款区间](条文补录001.lean#L579) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L143) · [56](平顶山市城市市容和环境卫生管理条例.lean#L41) · [第 57 条 · 何时开始施行](条文补录14201.lean#L42) |
| [平顶山市城市绿化条例](原文/平顶山市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 加强工作](条文补录1701.lean#L77) · [第 4 条 · 职责分工事项](条文补录801.lean#L116) · [第 5 条 · 并列三项任务](条文补录1101.lean#L65) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 7 条 · 条件义务](条文补录401.lean#L171) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 9 条 · 条件义务](条文补录401.lean#L184) · [第 10 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 11 条 · 比例下限](条文补录101.lean#L56) · [第 12 条 · 分句条件义务](条文补录601.lean#L131) · [13](平顶山市城市绿化条例.lean#L11) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [第 17 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 18 条 · 日数余量](条文补录001.lean#L592) · [第 19 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [20](平顶山市城市绿化条例.lean#L27) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 23 条 · 阶段义务](条文补录501.lean#L54) · [24](平顶山市城市绿化条例.lean#L37) · [第 25 条 · 义务](行为规范001.lean#L156) · [第 26 条 · 禁止](行为规范001.lean#L160) · [第 27 条 · 禁止](行为规范001.lean#L164) · [第 28 条 · 条件义务](条文补录401.lean#L197) · [第 29 条 · 及时办理](条文补录1201.lean#L104) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 31 条 · 禁止](行为规范001.lean#L168) · [第 32 条 · 条件义务](条文补录401.lean#L210) · [第 33 条 · 工作日数余量](条文补录001.lean#L606) · [34](平顶山市城市绿化条例.lean#L54) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L129) · [36](平顶山市城市绿化条例.lean#L73) · [第 37 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 38 条 · 法律法规转致](条文补录1001.lean#L156) · [第 39 条 · 法律法规转致](条文补录1001.lean#L169) · [第 40 条 · 任一情形](条文补录001.lean#L623) · [第 41 条 · 罚款区间](数值规则.lean#L81) · [第 42 条 · 同版引条前件](条文补录10201.lean#L12) · [第 43 条 · 罚款区间](条文补录001.lean#L639) · [第 44 条 · 罚款区间](条文补录001.lean#L658) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L182) · [46](平顶山市城市绿化条例.lean#L85) · [第 47 条 · 何时开始施行](条文补录14201.lean#L56) |
| [平顶山市居民住宅区消防安全管理条例](原文/平顶山市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L310) · [3](平顶山市居民住宅区消防安全管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 6 条 · 加强工作](条文补录1701.lean#L90) · [第 7 条 · 清单义务适用](条文补录2001.lean#L41) · [8](平顶山市居民住宅区消防安全管理条例.lean#L21) · [9](平顶山市居民住宅区消防安全管理条例.lean#L37) · [10](平顶山市居民住宅区消防安全管理条例.lean#L50) · [11](平顶山市居民住宅区消防安全管理条例.lean#L66) · [12](平顶山市居民住宅区消防安全管理条例.lean#L83) · [13](平顶山市居民住宅区消防安全管理条例.lean#L103) · [14](平顶山市居民住宅区消防安全管理条例.lean#L118) · [15](平顶山市居民住宅区消防安全管理条例.lean#L133) · [16](平顶山市居民住宅区消防安全管理条例.lean#L143) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L65) · [20](平顶山市居民住宅区消防安全管理条例.lean#L153) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 22 条 · 数量下限](条文补录101.lean#L75) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 24 条 · 组织活动](条文补录1701.lean#L103) · [25](平顶山市居民住宅区消防安全管理条例.lean#L163) · [第 26 条 · 阶段义务](条文补录501.lean#L67) · [第 27 条 · 分项禁止](条文补录301.lean#L328) · [第 28 条 · 阶段义务](条文补录501.lean#L80) · [第 29 条 · 法律法规转致](条文补录1001.lean#L195) · [第 30 条 · 罚款区间](条文补录001.lean#L675) · [第 31 条 · 罚款区间](数值规则.lean#L94) · [第 32 条 · 罚款区间](条文补录001.lean#L688) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L208) · [34](平顶山市居民住宅区消防安全管理条例.lean#L175) · [第 35 条 · 何时开始施行](条文补录001.lean#L703) |
| [平顶山市建设工地扬尘污染防治条例](原文/平顶山市建设工地扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 7 条 · 条件义务](条文补录401.lean#L223) · [第 8 条 · 义务](行为规范001.lean#L175) · [第 9 条 · 分项义务](条文补录301.lean#L353) · [第 10 条 · 分项义务](条文补录301.lean#L373) · [第 11 条 · 分句条件义务](条文补录601.lean#L157) · [第 12 条 · 分句条件义务](条文补录601.lean#L170) · [第 13 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 14 条 · 数量上限](条文补录101.lean#L87) · [第 15 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 16 条 · 分项义务](条文补录301.lean#L392) · [17](平顶山市建设工地扬尘污染防治条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L179) · [第 19 条 · 义务](行为规范001.lean#L183) · [第 20 条 · 阶段义务](条文补录501.lean#L93) · [第 21 条 · 罚款区间](条文补录001.lean#L716) · [第 22 条 · 罚款区间](条文补录001.lean#L729) · [第 23 条 · 罚款区间](数值规则.lean#L107) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 25 条 · 法律法规转致](条文补录1001.lean#L234) · [第 26 条 · 何时开始施行](条文补录14201.lean#L70) |
| [平顶山市文明行为促进条例](原文/平顶山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L411) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 4 条 · 机构身份与职责记录](条文补录14404.lean#L10) · [第 5 条 · 村居委员会职责](条文补录701.lean#L105) · [第 6 条 · 办理程度核对](条文补录2501.lean#L26) · [第 7 条 · 社会公开](条文补录1201.lean#L130) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 制定文件](条文补录1601.lean#L168) · [第 10 条 · 制定文件](条文补录1601.lean#L181) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L60) · [16](平顶山市文明行为促进条例.lean#L11) · [17](平顶山市文明行为促进条例.lean#L31) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 19 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 22 条 · 条件义务](条文补录401.lean#L236) · [第 23 条 · 鼓励事项](条文补录1501.lean#L96) · [24](平顶山市文明行为促进条例.lean#L61) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 26 条 · 并列两项任务](条文补录1101.lean#L78) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 29 条 · 加强工作](条文补录1701.lean#L116) · [第 30 条 · 办理程度核对](条文补录2501.lean#L39) · [第 31 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 33 条 · 适用语境与履行义务](条文补录14405.lean#L11) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 37 条 · 责任转致核对](条文补录3301.lean#L12) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 39 条 · 何时开始施行](条文补录14402.lean#L14) |
| [平顶山市汝瓷文化保护条例](原文/平顶山市汝瓷文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14801.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14806.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 适用语境与履行义务](条文补录14807.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L190) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 加强工作](条文补录1701.lean#L129) · [第 8 条 · 工作措施与目标分列核对](条文补录14803.lean#L12) · [第 9 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) · [第 10 条 · 机构身份与应办事项记录](条文补录14802.lean#L136) · [第 11 条 · 机构身份与应办事项记录](条文补录14802.lean#L154) · [第 12 条 · 义务履行逐份记录核对](条文补录14805.lean#L12) · [第 13 条 · 工作措施与目标分列核对](条文补录14803.lean#L31) · [14](平顶山市汝瓷文化保护条例.lean#L11) · [第 15 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L194) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 18 条 · 机构身份与应办事项记录](条文补录14802.lean#L172) · [第 19 条 · 义务](行为规范001.lean#L198) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 21 条 · 制定文件](条文补录1601.lean#L246) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 23 条 · 两项措施逐项核对](条文补录14803.lean#L50) · [第 24 条 · 制定文件](条文补录1601.lean#L259) · [第 25 条 · 机构身份与应办事项记录](条文补录14802.lean#L190) · [第 26 条 · 层级履行核对](条文补录4701.lean#L28) · [第 27 条 · 义务](行为规范001.lean#L202) · [28](平顶山市汝瓷文化保护条例.lean#L33) · [第 29 条 · 机构身份与应办事项记录](条文补录14802.lean#L208) · [第 30 条 · 机构身份与应办事项记录](条文补录14802.lean#L226) · [第 31 条 · 机构身份与应办事项记录](条文补录14802.lean#L244) · [第 32 条 · 义务和禁令分句分别核对](条文补录14808.lean#L28) · [第 33 条 · 机构身份与应办事项记录](条文补录14802.lean#L262) · [第 34 条 · 罚款区间](数值规则.lean#L120) · [第 35 条 · 处罚条件及认定核对](条文补录14401.lean#L29) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 37 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 38 条 · 何时开始施行](条文补录001.lean#L742) |
| [平顶山市河道保护条例](原文/平顶山市河道保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 6 条 · 县级以上职责](条文补录701.lean#L131) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 10 条 · 明确事项核对](条文补录3001.lean#L12) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 12 条 · 阶段义务](条文补录501.lean#L106) · [第 13 条 · 阶段义务](条文补录501.lean#L119) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 15 条 · 周期办理](条文补录1201.lean#L143) · [第 16 条 · 加强工作](条文补录1701.lean#L142) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 20 条 · 并列义务](条文补录401.lean#L249) · [第 21 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 22 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 23 条 · 分项禁止](条文补录301.lean#L429) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 25 条 · 数量下限](条文补录101.lean#L101) · [第 26 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 27 条 · 阶段义务](条文补录501.lean#L132) · [第 28 条 · 条件义务](条文补录401.lean#L262) · [第 29 条 · 及时办理](条文补录1201.lean#L156) · [第 30 条 · 批准或同意等前提](条文补录501.lean#L145) · [第 31 条 · 分项义务](条文补录301.lean#L453) · [第 32 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L30) · [第 33 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 34 条 · 及时办理](条文补录1201.lean#L169) · [第 35 条 · 法律法规转致](条文补录1001.lean#L273) · [第 36 条 · 罚款区间](条文补录001.lean#L755) · [第 37 条 · 罚款区间](条文补录001.lean#L768) · [第 38 条 · 罚款区间](条文补录001.lean#L781) · [第 39 条 · 罚款区间](条文补录001.lean#L794) · [第 40 条 · 罚款区间](条文补录001.lean#L807) · [第 41 条 · 罚款区间](数值规则.lean#L133) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L286) · [43](平顶山市河道保护条例.lean#L11) · [第 44 条 · 何时开始施行](条文补录14201.lean#L84) |
| [平顶山市传统村落保护条例](原文/平顶山市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L32) · [第 7 条 · 分项义务](条文补录301.lean#L54) · [第 8 条 · 阶段义务](条文补录501.lean#L15) · [第 9 条 · 期限余量](数值规则.lean#L11) · [第 10 条 · 规划方案核对](条文补录1401.lean#L13) · [第 11 条 · 任一情形](条文补录001.lean#L27) · [第 12 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 13 条 · 会同办理](条文补录1201.lean#L26) · [第 14 条 · 普遍禁止](条文补录701.lean#L14) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 16 条 · 禁止行为](条文补录001.lean#L45) · [第 17 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 18 条 · 原则适用核对](条文补录3801.lean#L12) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 21 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 23 条 · 周期办理](条文补录1201.lean#L39) · [第 24 条 · 条件许可行为](条文补录901.lean#L12) · [第 25 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 26 条 · 法律法规转致](条文补录1001.lean#L13) · [第 27 条 · 何时开始施行](条文补录001.lean#L64) |
| [平顶山市节约用水条例](原文/平顶山市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L473) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 6 条 · 并列两项任务](条文补录1101.lean#L91) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 8 条 · 并列原则核对](条文补录1401.lean#L104) · [第 9 条 · 条件禁止](条文补录401.lean#L275) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 12 条 · 义务](行为规范001.lean#L209) · [第 13 条 · 任一情形](条文补录001.lean#L823) · [第 14 条 · 义务](行为规范001.lean#L213) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 会同职责核对](条文补录2801.lean#L78) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 19 条 · 制定文件](条文补录1601.lean#L298) · [第 20 条 · 办理程度核对](条文补录2501.lean#L52) · [第 21 条 · 加强工作](条文补录1701.lean#L155) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L31) · [第 23 条 · 加强工作](条文补录1701.lean#L168) · [第 24 条 · 义务](行为规范001.lean#L217) · [第 25 条 · 会同办理](条文补录1201.lean#L208) · [第 26 条 · 行动优先性核对](条文补录2501.lean#L65) · [第 27 条 · 义务](行为规范001.lean#L221) · [第 28 条 · 鼓励事项](条文补录1501.lean#L152) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L49) · [第 31 条 · 责任转致核对](条文补录3301.lean#L26) · [第 32 条 · 罚款区间](数值规则.lean#L146) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 34 条 · 何时开始施行](条文补录14201.lean#L98) |
