# 三亚市地方性法规

[返回海南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 19 件**　共归档 19 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 624 / 624 个可计条号，其中 608 条涉及具体规则，另有 16 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [三亚市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851)

索引公布日 2025-04-08，施行日 2025-06-01。

> 第二十一条　中小学校、幼儿园周边应当有良好的交通条件，保障中小学生、学前儿童安全通行，并符合下列规定：
> （一）规划建设中小学校、幼儿园，主出入口应当避开城市快速路和主干道，因场地条件限制等特殊情形无法避开的，应当充分论证，并采取安全防范措施；
> （二）规划建设中小学校、幼儿园，应当在校园门口周边设置临时停车位和校车专用停车位；
> （三）校园门口周边五十米区域内，因地制宜设置家长等候区域，设置隔离栏、隔离墩、减速带或者升降柱等硬质防冲撞设施，根据需要在上下学人流高峰期增加可移动防冲撞设施；
> （四）校园门口两侧五十至二百米道路上，应当规范设置警示、限速、禁鸣、慢行、让行等交通标志、标线，校园门前道路应当设置人行横道；
> （五）校园门前和周边道路具备建设条件的，应当按照规定设置地下通道；
> （六）在公交车运营的路段，应当就近为中小学校、幼儿园设置公交站；
> （七）需要开挖或者截断中小学校、幼儿园外部通行道路的，建设单位应当于开工七日前书面告知有关中小学校、幼儿园，并采取相应的安全保障措施。

[第 21 条 · 第一至七项中的选址论证、交通配套与施工告知 · 查看 Lean 形式化](三亚市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一至七项中的选址论证、交通配套与施工告知。校园主出入口应避开城市快速路和主干道，特殊情形无法避开须充分论证。规划建设须设置两类停车位。校园门口周边五十米内因地制宜设置家长等候区域，门口两侧五十至二百米的道路设置标志标线。另有校园门前人行横道、有条件的地下通道、公交运营路段就近设站及施工书面告知要求。 -/
def mainEntrancePlanning (avoidsExpresswayAndArterial unavoidableInSpecialCircumstances
    adequatelyAssessed : Bool) : Bool :=
  avoidsExpresswayAndArterial || (unavoidableInSpecialCircumstances && adequatelyAssessed)

def campusParkingProvided (temporary schoolBus : Bool) : Bool :=
  temporary && schoolBus

def parentWaitingAreaWithinZone (distanceInMeters : Nat) : Bool :=
  decide (distanceInMeters ≤ 50)

def roadSectionInSignageZone (distanceInMeters : Nat) : Bool :=
  decide (50 ≤ distanceInMeters ∧ distanceInMeters ≤ 200)

def campusTrafficRequirements (signsAndMarkings crosswalk underpassFeasible underpass
    busRoute nearbyBusStop : Bool) : Bool :=
  signsAndMarkings && crosswalk && (!underpassFeasible || underpass) &&
    (!busRoute || nearbyBusStop)

def campusRoadworkNotice (excavates cutsAccess written : Bool) (daysBeforeStart : Nat) : Bool :=
  !(excavates || cutsAccess) || (written && decide (7 ≤ daysBeforeStart))

theorem sevenDayWrittenNoticeSuffices :
    campusRoadworkNotice true false true 7 = true := by decide

example : campusRoadworkNotice false true true 6 = false := by decide
example : campusRoadworkNotice true false false 8 = false := by decide
example : mainEntrancePlanning false true true = true := by decide
example : mainEntrancePlanning false true false = false := by decide
example : campusParkingProvided true true = true := by decide
example : campusParkingProvided true false = false := by decide
example : parentWaitingAreaWithinZone 50 = true := by decide
example : parentWaitingAreaWithinZone 51 = false := by decide
example : roadSectionInSignageZone 50 = true ∧ roadSectionInSignageZone 200 = true := by decide
example : roadSectionInSignageZone 49 = false ∧ roadSectionInSignageZone 201 = false := by decide
example : campusTrafficRequirements true true false false true true = true := by decide
example : campusTrafficRequirements true true true false true true = false := by decide
```

</details>

### [三亚市乡村民宿促进和管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f)

索引公布日 2021-06-30，施行日 2021-08-01。

> 第二十九条　区旅游文化主管部门应当统筹协调有关部门按照各自职责，通过"双随机、一公开"监管、跨部门联合监管等方式，加强对乡村民宿经营活动的事中事后监管，发现乡村民宿未按照有关规定办理开办手续、不符合法定经营条件或者存在其他违法经营行为的，依照有关法律、法规的规定进行处理。

[第 29 条 · 区旅游文化主管部门统筹协调事中事后监管及发现违法经营后的处理 · 查看 Lean 形式化](三亚市乡村民宿促进和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区旅游文化主管部门统筹协调事中事后监管及发现违法经营后的处理。区旅游文化主管部门应当统筹协调有关部门按各自职责，通过双随机、一公开监管、跨部门联合监管等方式加强事中事后监管。发现未按规定办理开办手续、不符合法定经营条件或其他违法经营行为时，依照有关法律、法规处理。 -/
def districtRuralHomestayOversightRequirements
    (foundMissingStartupProcedures foundUnmetOperatingConditions
      foundOtherUnlawfulOperation : Bool) : List String :=
  ["统筹协调有关部门按照各自职责，通过双随机、一公开监管、跨部门联合监管等方式加强事中事后监管"] ++
    (if foundMissingStartupProcedures || foundUnmetOperatingConditions ||
        foundOtherUnlawfulOperation then
      ["依照有关法律、法规处理"]
    else [])

theorem processingRequiredWhenOperatingConditionsUnmet
    (foundMissingStartupProcedures foundOtherUnlawfulOperation : Bool) :
    "依照有关法律、法规处理" ∈
      districtRuralHomestayOversightRequirements foundMissingStartupProcedures true
        foundOtherUnlawfulOperation := by
  cases foundMissingStartupProcedures <;> simp [districtRuralHomestayOversightRequirements]

example : "依照有关法律、法规处理" ∈
    districtRuralHomestayOversightRequirements true false false := by decide

example : "依照有关法律、法规处理" ∈
    districtRuralHomestayOversightRequirements false false true := by decide

example : "依照有关法律、法规处理" ∉
    districtRuralHomestayOversightRequirements false false false := by decide
```

</details>

### [三亚市公园条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd)

索引公布日 2020-04-29，施行日 2020-06-01。

> 第三条　本条例所称公园，是指具有良好的园林环境和相应的配套设施，具备改善生态、美化环境、休闲游憩、健身娱乐、传承文化、保护资源、科普教育和防灾避险等功能，并向公众开放的公共场所，包括综合公园、专类公园（儿童公园、植物园、动物园等）、带状公园（含滨海、滨河公园等）、社区公园和街旁游园等。

[第 3 条 · 公园定义 · 查看 Lean 形式化](三亚市公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园定义。模型覆盖园林环境、配套设施、条文所述功能和公众开放。 -/
def parkDefinition (openToPublic landscaping supportingFacilities specifiedFunctions : Bool) : Bool :=
  openToPublic && landscaping && supportingFacilities && specifiedFunctions

theorem parkDefinitionRequiresOpenToPublic (openToPublic landscaping supportingFacilities specifiedFunctions : Bool)
    (h : parkDefinition openToPublic landscaping supportingFacilities specifiedFunctions = true) : openToPublic = true := by
  cases openToPublic <;> simp [parkDefinition] at h ⊢

example : parkDefinition true true true true = true := by decide
example : parkDefinition false true true true = false := by decide
```

</details>

> 第四条　公园事业发展坚持政府主导、社会参与、统一规划、规范建设、科学管理、合理利用的原则。

[第 4 条 · 发展原则 · 查看 Lean 形式化](三亚市公园条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展原则。公园事业发展同时遵循政府主导、社会参与、统一规划、规范建设、科学管理和合理利用。 -/
def parkDevelopment (governmentLeadership publicParticipation unifiedPlanning regulatedConstruction scientificManagement reasonableUse : Bool) : Bool :=
  governmentLeadership && publicParticipation && unifiedPlanning && regulatedConstruction && scientificManagement && reasonableUse

theorem parkDevelopmentRequiresGovernmentLeadership (governmentLeadership publicParticipation unifiedPlanning regulatedConstruction scientificManagement reasonableUse : Bool)
    (h : parkDevelopment governmentLeadership publicParticipation unifiedPlanning regulatedConstruction scientificManagement reasonableUse = true) : governmentLeadership = true := by
  cases governmentLeadership <;> simp [parkDevelopment] at h ⊢

example : parkDevelopment true true true true true true = true := by decide
example : parkDevelopment false true true true true true = false := by decide
```

</details>

> 第八条　任何单位和个人都有保护公园的义务，对违反本条例的行为有制止、投诉和举报的权利。
> 2.  规划和建设

[第 8 条 · 公园保护及监督 · 查看 Lean 形式化](三亚市公园条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园保护及监督。共同保护义务适用于单位和个人，对违反条例行为有制止、投诉和举报的权利。 -/
inductive ParkParticipant where
  | organization | individual

def parkPublicOversight (_ : ParkParticipant) (ordinanceViolated : Bool) :
    Bool × Bool × Bool × Bool :=
  (true, ordinanceViolated, ordinanceViolated, ordinanceViolated)

theorem protectionDutyIndependentOfViolation (participant : ParkParticipant) (violation : Bool) :
    (parkPublicOversight participant violation).1 = true := rfl

example : parkPublicOversight .individual true = (true, true, true, true) := by decide
example : parkPublicOversight .organization false ≠ (true, true, true, true) := by decide
```

</details>

> 第十六条　公益性项目需要开发利用公园地下空间的，应当依法办理审批手续。开发活动不得影响植物正常生长和公园公共服务功能。
> 严格控制公园地下空间的商业性开发。
> 3.  保护和管理

[第 16 条 · 公园地下空间 · 查看 Lean 形式化](三亚市公园条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园地下空间。公益性项目审批、植物正常生长和公园公共服务功能三项作为公益开发约束。 -/
def publicInterestUndergroundDevelopment (approved plantGrowthRetained parkServiceRetained : Bool) : Bool :=
  approved && plantGrowthRetained && parkServiceRetained

theorem approvalDoesNotSufficeForParkDevelopment (plants : Bool) :
    publicInterestUndergroundDevelopment true plants false = false := by
  simp [publicInterestUndergroundDevelopment]

example : publicInterestUndergroundDevelopment true true true = true := by decide
example : publicInterestUndergroundDevelopment false true true = false := by decide
```

</details>

> 第十八条　公园管理服务机构（单位）应当采取以下安全管理措施，保障游人生命财产安全：
> （一）制定安全管理制度和应急预案；
> （二）配备安全管理人员，定期进行应急演练；
> （三）规范设置安全标志，定期维护安全设施；
> （四）科学设定游园容量，合理控制游人数量；
> （五）做好防风、防雷、防汛等安全防范工作。

[第 18 条 · 公园管理职责 · 查看 Lean 形式化](三亚市公园条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园管理职责。将制度预案、人员演练、标识维护、容量管理及相关灾害防范记录为管理条件。 -/
def parkSafetyManagement (managementPlan staffAndDrills signsAndMaintenance visitorCapacity hazardPreparedness : Bool) : Bool :=
  managementPlan && staffAndDrills && signsAndMaintenance && visitorCapacity && hazardPreparedness

theorem parkSafetyManagementRequiresManagementPlan (managementPlan staffAndDrills signsAndMaintenance visitorCapacity hazardPreparedness : Bool)
    (h : parkSafetyManagement managementPlan staffAndDrills signsAndMaintenance visitorCapacity hazardPreparedness = true) : managementPlan = true := by
  cases managementPlan <;> simp [parkSafetyManagement] at h ⊢

example : parkSafetyManagement true true true true true = true := by decide
example : parkSafetyManagement false true true true true = false := by decide
```

</details>

> 第十九条　公园管理服务机构（单位）应当按照园林植物栽植养护技术规程，加强对园林植物的养护和管理，并符合下列要求：
> （一）保持绿化植被长势良好；
> （二）及时清除死树枯枝、残花败叶、杂草等；
> （三）加强植物病虫害防治；
> （四）古树名木保护措施到位，管理规范。

[第 19 条 · 植物养护管理节选 · 查看 Lean 形式化](三亚市公园条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 植物养护管理节选。建模长势、清除死树枯枝等及古树名木保护，不建模植物病虫害防治与技术规程。 -/
def routinePlantCare (healthyVegetation timelyDebrisRemoval oldTreeProtection : Bool) : Bool :=
  healthyVegetation && timelyDebrisRemoval && oldTreeProtection

theorem routinePlantCareRequiresHealthyVegetation (healthyVegetation timelyDebrisRemoval oldTreeProtection : Bool)
    (h : routinePlantCare healthyVegetation timelyDebrisRemoval oldTreeProtection = true) : healthyVegetation = true := by
  cases healthyVegetation <;> simp [routinePlantCare] at h ⊢

example : routinePlantCare true true true = true := by decide
example : routinePlantCare false true true = false := by decide
```

</details>

> 第二十六条　公园应当根据规划和交通需要设置游人集散场地和机动车辆、非机动车辆停放场所。车辆不得进入公园非停车场区域，但下列车辆除外:
> （一）老、幼、病、残者专用的非机动车辆;
> （二）正在执行公务的公安、消防、救护、抢险等车辆;
> （三）驻园单位公务车辆；
> （四）执行环卫、园林等园内管理任务的车辆；
> （五）园内专用蓄电池观光车辆；
> （六）公园管理服务机构（单位）允许进入的其他车辆。
> 允许进入公园的车辆应当按照规定行驶和停放，注意安全。

[第 26 条 · 车辆入园限制 · 查看 Lean 形式化](三亚市公园条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆入园限制。停车区域以外，仅条文列举的车辆类别或获公园管理机构许可的其他车辆可进入。 -/
inductive ParkVehicle where
  | mobilityAid | publicDuty | residentAgencyDuty | parkOperations | parkTour | other
  deriving DecidableEq

def vehicleMayEnterArea (parkingArea managerPermission : Bool) (vehicle : ParkVehicle) : Bool :=
  parkingArea || decide (vehicle ≠ .other) || managerPermission

theorem ordinaryVehicleBarredOutsideParking :
    vehicleMayEnterArea false false .other = false := by decide

example : vehicleMayEnterArea false false .parkOperations = true := by decide
example : vehicleMayEnterArea false true .other = true := by decide
example : vehicleMayEnterArea false false .other = false := by decide
```

</details>

> 第二十九条　进入公园的游人应当遵守公园管理规章制度，文明游园，爱护公物，保护环境。
> 公园内禁止下列行为:
> 1.  偷盗、践踏、损毁树木花草，损坏设施设备；
> 2.  非法捕捞水生动植物，伤害、捕捉园内动物，擅自放生野生动物；
> 3.  在公园禁止区域内游泳、垂钓、宿营等；
> 4.  擅自流动兜售物品；
> 5.  擅自在建（构）筑物、公共设施、路面、树木上涂写、喷涂、张贴、吊挂物品等；
> 6.  随地吐痰、吐槟榔汁、吐口香糖、便溺，乱扔果皮、纸屑等废弃物；
> 7.  翻越围墙、栏杆、绿篱，擅自攀登、移动围栏、亭、廊、雕塑、标牌及其他公园设施；
> 8.  在公园内采石、取土或者焚烧；
> 9.  擅自在公园内烧烤、燃放孔明灯；
> 10. 在公园内燃放烟花爆竹；
> 11. 倾倒垃圾、有害废渣废水、油类或者堆放杂物；
> 12. 其他损害公园绿化和设施、影响园容和秩序的行为。
> ```{=html}
> <!-- --
> ```
> 4.  法律责任

[第 29 条 · 游园行为限制节选 · 查看 Lean 形式化](三亚市公园条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 游园行为限制节选。建模违规摆卖、未经许可涂写张贴、乱扔废物、损坏设施及倾倒废物等规定。 -/
def parkVisitorConductBarred (unauthorizedVending unauthorizedPosting littering
    facilityDamage wasteDumping : Bool) : Bool :=
  unauthorizedVending || unauthorizedPosting || littering || facilityDamage || wasteDumping

theorem unauthorizedVendingBarred (posting littering damage dumping : Bool) :
    parkVisitorConductBarred true posting littering damage dumping = true := by
  simp [parkVisitorConductBarred]

example : parkVisitorConductBarred false false false false true = true := by decide
example : parkVisitorConductBarred false false false false false = false := by decide
```

</details>

> 第三十八条　本条例规定的由有关部门处理的行政违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的，从其规定。

[第 38 条 · 相对集中行政处罚权 · 查看 Lean 形式化](三亚市公园条例.lean#L175)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相对集中行政处罚权。对于已确定集中行使处罚权的行政违法事项，由综合行政执法部门处理。 -/
inductive ParkEnforcement where
  | ordinaryDepartment | comprehensiveEnforcement
  deriving DecidableEq

def parkEnforcementAuthority (concentrated : Bool) : ParkEnforcement :=
  if concentrated then .comprehensiveEnforcement else .ordinaryDepartment

theorem noConcentrationPreservesParkAuthority :
    parkEnforcementAuthority false = .ordinaryDepartment := by decide

example : parkEnforcementAuthority true = .comprehensiveEnforcement := by decide
example : parkEnforcementAuthority true ≠ .ordinaryDepartment := by decide
```

</details>

> 第三十九条　公园管理服务机构（单位）、 园林绿化主管部门和其他负有公园监督管理职责的部门及其工作人员在公园规划、建设、保护和管理工作中滥用职权、玩忽职守、徇私舞弊、弄虚作假的，依法给予处分。
> 5.  附则

[第 39 条 · 履职处分 · 查看 Lean 形式化](三亚市公园条例.lean#L193)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履职处分。覆盖公园有关主体在公园规划建设保护管理中滥用职权、玩忽职守、徇私舞弊或弄虚作假。 -/
def parkDiscipline (coveredActor parkDuty abuse neglect favoritism falsification : Bool) : Bool :=
  coveredActor && parkDuty && (abuse || neglect || favoritism || falsification)

theorem parkManagementFalsificationTriggersDiscipline (abuse neglect favoritism : Bool) :
    parkDiscipline true true abuse neglect favoritism true = true := by simp [parkDiscipline]

example : parkDiscipline true true true false false false = true := by decide
example : parkDiscipline false true false true false false = false := by decide
```

</details>

### [三亚市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d)

按索引 2025-04-08 公布版本，2025-04-08 施行。

> 第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 42 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](三亚市制定地方性法规条例.lean#L13)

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

### [三亚市历史文化名镇名村保护条例](https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4)

索引公布日 2021-05-06，施行日 2021-06-01。

> 第三条　历史文化名镇、名村的保护应当遵循科学规划、严格保护、合理利用的原则，保持其传统格局、历史风貌和空间尺度，维护[历史文化遗产](https://baike.sogou.com/lemma/ShowInnerLink.htm?lemmaId=73991280&ss_c=ssc.citiao.link)的真实性、完整性和延续性。

[第 3 条 · 保护原则 · 查看 Lean 形式化](三亚市历史文化名镇名村保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护原则。保护应遵循科学规划、严格保护、合理利用 -/
def protectionPrinciplesMet (scientificPlanning strictProtection reasonableUse : Bool) : Bool :=
  scientificPlanning && strictProtection && reasonableUse

theorem protectionPrinciplesMet_of_conditions (p s u : Bool) (hp : p = true) (hs : s = true) (hu : u = true) :
    protectionPrinciplesMet p s u = true := by
  simp [protectionPrinciplesMet, hp, hs, hu]

example : protectionPrinciplesMet true true true = true := by decide
example : protectionPrinciplesMet true false true = false := by decide
```

</details>

> 第二十四条　鼓励、支持崖州区人民政府、历史建筑所在地的村（居）民委员会或者参与历史文化名镇、名村保护性开发利用的投资者，通过租赁、收购、置换等方式依法流转历史建筑的所有权或者使用权。

[第 24 条 · 列举主体依法流转历史建筑权利 · 查看 Lean 形式化](三亚市历史文化名镇名村保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举主体依法流转历史建筑权利。鼓励列举主体依法流转历史建筑的所有权或使用权 -/
def encouragedHistoricTransfer (eligibleParty lawful ownership useRight : Bool) : Bool :=
  eligibleParty && lawful && (ownership || useRight)

theorem encouragedHistoricTransfer_of_conditions (p l : Bool) (hp : p = true) (hl : l = true) :
    encouragedHistoricTransfer p l false true = true := by
  simp [encouragedHistoricTransfer, hp, hl]

example : encouragedHistoricTransfer true true false true = true := by decide
example : encouragedHistoricTransfer true false false true = false := by decide
```

</details>

### [三亚市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340)

索引公布日 2023-05-29，施行日 2023-07-01。

> 第六条　本市倡导下列文明行为：
> （一）弘扬拥军优属优良传统，关怀、尊重军人军属烈属，积极参与军民共建活动；
> （二）参与文化教育、生态环保、社会治理、社区建设、赛会服务等新时代文明实践志愿服务活动；
> （三）崇尚科学，尊重知识，增强知识产权保护意识，积极支持和参与科学技术创新、普及活动；
> （四）绿色出行，优先选择步行、骑行或者乘坐公交车、有轨电车等公共交通工具；
> （五）参加关爱空巢老人、留守儿童、困难职工、残疾人等慈善公益活动；
> （六）见义勇为，采取安全、适当方式依法制止违法犯罪，有序参加抢险、救灾、救人等活动；
> （七）无偿献血，依法捐献造血干细胞、人体组织、人体器官和遗体；
> （八）弘扬“崇德治家、廉洁齐家、勤俭持家、实干兴家”的清廉文明家风，开展“好家风、好家教、好家训”传承活动；
> （九）其他弘扬社会正气的文明行为。

[第 6 条 · 第二至五项、第八项 · 查看 Lean 形式化](三亚市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二至五项、第八项。第二至五项及第八项列举市倡导的文明行为。 -/
inductive CivicActivity where
  | volunteerService | scienceOutreach | greenTravel | charitableActivity
  | familyTradition | unrelated
  deriving DecidableEq

def isListedEncouragement : CivicActivity → Bool
  | .unrelated => false
  | _ => true

theorem greenTravelAndFamilyTraditionAreEncouraged :
    isListedEncouragement .greenTravel = true ∧
    isListedEncouragement .familyTradition = true := by decide

example : isListedEncouragement .volunteerService = true := by decide
example : isListedEncouragement .unrelated = false := by decide
```

</details>

### [三亚市旅游市场严重失信联合惩戒若干规定](https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156)

索引公布日 2026-04-24，施行日 2026-06-01。

> 第三条　旅游经营者及其从业人员实施下列违法行为之一，性质恶劣、情节严重、社会危害较大，被处以较重的行政处罚的或者构成犯罪，被处以刑罚或者免予刑事处罚的，应当将其列入旅游市场严重失信主体名单：
> （一）以故意隐匿、伪造、变造材料等不正当手段取得许可证、批准文件，或者伪造、变造许可证、批准文件；
> （二）未依法取得许可从事旅游经营服务活动；
> （三）因经营的旅游设施、设备不符合法定标准或者未按规定履行安全管理职责等情形，导致发生安全事故；
> （四）旅游景区超过核定最大承载量接待旅游者，未按照规定公告、报告，未及时采取疏导、分流等措施，或者违反规定提供游览项目；
> （五）旅行社擅自改变约定的旅游行程安排、拒不履行约定的义务、降低约定的服务标准、加收服务费用或者以其他方式违反旅游服务合同约定，损害旅游者合法权益；
> （六）销售海鲜、水果、旅游特产及其他商品时，强迫购物或者采取短斤缺两、以假充真、以次充好、以不合格商品冒充合格商品等方式欺诈旅游者；
> （七）提供婚纱摄影、海鲜餐饮、汽车租赁、房屋租赁等服务或者低空、高速、水上、潜水等旅游项目服务时，对其服务作虚假或者引人误解的商业宣传，误导、欺骗旅游者；
> （八）采用给予财物或者其他手段贿赂他人，以谋取交易机会或者竞争优势；
> （九）提供商品或者服务时，利用虚假或者使人误解的价格手段，诱骗旅游者与其进行交易；
> （十）法律、法规和国家有关规定中规定的其他应当列入旅游市场严重失信主体名单的违法行为。

[第 3 条 · 行政处罚路径 · 查看 Lean 形式化](三亚市旅游市场严重失信联合惩戒若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚路径。旅游经营者及其从业人员实施列举违法行为，性质恶劣、情节严重、社会危害较大且受到较重行政处罚时应列入名单 -/
def listingOnAdministrativePenalty (tourismActor listedViolation egregious serious substantialHarm heavierPenalty : Bool) : Bool :=
  tourismActor && listedViolation && egregious && serious && substantialHarm && heavierPenalty

theorem listingOnAdministrativePenalty_of_conditions (s h p : Bool) (hs : s = true) (hh : h = true) (hp : p = true) :
    listingOnAdministrativePenalty true true true s h p = true := by
  simp [listingOnAdministrativePenalty, hs, hh, hp]

example : listingOnAdministrativePenalty true true true true true true = true := by decide
example : listingOnAdministrativePenalty true true true true false true = false := by decide
```

</details>

> 第五条　旅游经营者及其从业人员因受到行政处罚而应当被列入旅游市场严重失信主体名单的，旅游市场有关主管部门应当基于“谁处罚、谁列入”的原则，在作出行政处罚决定时作出列入决定。
> 旅游经营者及其从业人员因构成犯罪，被处以刑罚或者免予刑事处罚而应当被列入旅游市场严重失信主体名单的，人民法院应当与旅游市场有关主管部门建立生效法律文书推送机制，由旅游市场有关主管部门作出列入决定。

[第 5 条 · 行政处罚路径的决定主体和时点 · 查看 Lean 形式化](三亚市旅游市场严重失信联合惩戒若干规定.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚路径的决定主体和时点。应因行政处罚列入时，作出处罚的旅游市场有关主管部门应同时作出列入决定 -/
def administrativeListingProcedure (sameAuthority simultaneousDecision : Bool) : Bool :=
  sameAuthority && simultaneousDecision

theorem administrativeListingProcedure_of_conditions (a t : Bool) (ha : a = true) (ht : t = true) :
    administrativeListingProcedure a t = true := by
  simp [administrativeListingProcedure, ha, ht]

example : administrativeListingProcedure true true = true := by decide
example : administrativeListingProcedure true false = false := by decide
```

</details>

> 第十七条　本规定自2026年6月1日起施行。

[第 17 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [三亚市机动车停车场管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3)

索引公布日 2022-01-06，施行日 2022-02-01。

> 第一条　为了加强机动车停车场的规划和建设，规范机动车停车场的使用和管理，促进城市交通协调发展，营造与海南自由贸易港建设相适应的人居环境，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》《海南省实施<中华人民共和国道路交通安全法>办法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](三亚市机动车停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。将停车管理的立法目的表示为规划建设、使用管理、交通协调和人居环境四个维度。 -/
def parkingPurpose (betterPlanningAndConstruction regulatedUseAndManagement coordinatedTraffic suitableLivingEnvironment : Bool) : Bool :=
  betterPlanningAndConstruction && regulatedUseAndManagement && coordinatedTraffic && suitableLivingEnvironment

theorem parkingPurposeRequiresBetterPlanningAndConstruction (betterPlanningAndConstruction regulatedUseAndManagement coordinatedTraffic suitableLivingEnvironment : Bool)
    (h : parkingPurpose betterPlanningAndConstruction regulatedUseAndManagement coordinatedTraffic suitableLivingEnvironment = true) : betterPlanningAndConstruction = true := by
  cases betterPlanningAndConstruction <;> simp [parkingPurpose] at h ⊢

example : parkingPurpose true true true true = true := by decide
example : parkingPurpose false true true true = false := by decide
```

</details>

> 第二条　本市行政区域内机动车停车场的规划、建设、使用和管理等活动，适用本条例。
> 本条例所称机动车停车场（以下简称停车场），是指提供机动车停放服务的露天或者室内场所，包括公共停车场、专用停车场、临时停车场和道路临时停车泊位。其中，公共停车场是指在城市道路范围外为社会公众提供机动车停放服务的场所；专用停车场是指在城市道路范围外为本单位人员、本居住区业主或者其他特定人员提供机动车停放服务的场所；临时停车场是指在城市道路范围外临时设置的提供机动车停放服务的场所；道路临时停车泊位是指在城市道路范围内施划的提供机动车临时停放服务的场所。
> 摩托车、电动摩托车、电动轻便摩托车等停放场所以及公共交通车辆、危险物品运输车辆等专用停放场所的规划、建设、使用和管理等活动，不适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](三亚市机动车停车场管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。以本市行政区域、停车场类型及明示例外判断规划、建设、使用或管理活动是否适用。 -/
inductive ParkingKind where
  | publicLot | dedicatedLot | temporaryLot | roadsideSpace

def parkingCovered (kind : Option ParkingKind) (inCity excludedUse : Bool) : Bool :=
  kind.isSome && inCity && !excludedUse

theorem roadSpaceCovered :
    parkingCovered (some .roadsideSpace) true false = true := by decide

example : parkingCovered (some .publicLot) true false = true := by decide
example : parkingCovered (some .dedicatedLot) true true = false := by decide
example : parkingCovered (some .temporaryLot) false false = false := by decide
```

</details>

> 第十七条　公共停车场、专用停车场应当符合以下规范和标准：
> （一）按照有关规范和标准设置停车场的出入口；
> （二）使用混凝土、沥青或者砂石等进行地面硬底化处理，并保持坚实、平整；
> （三）采用地面停车形式的，以乔木、绿植作为与周边其他性质用地的隔离，在满足停车要求的条件下在停车场内种植乔木，形成树阵，创造绿荫停车环境；
> （四）安装车轮定位器；
> （五）按照国家标准设置交通标志，划定交通标线和泊位标线，对停车泊位实施编号管理；
> （六）按照有关规范和标准配备通风、照明、排水等设施设备，并保障其正常使用；
> （七）按照安全技术防范标准设置视频监控、出入口控制、车牌识别等安全技术防范系统，并保障其安全运行；
> （八）按照建设工程消防技术标准要求，配置消防设施设备，并保持消防通道畅通，保证消防车登高操作场地的正常使用；
> （九）按照国家和省、市的有关规定，配建、加装一定比例的电动汽车充电基础设施或者预留充电条件，配套用电设备、线路应当符合相关技术规范，保证用电安全；
> （十）按照规范设置停车场标志牌；
> （十一）国家和省、市规定的其他规范和标准。
> 公共服务场所的公共停车场应当按照无障碍设施工程建设标准，在方便肢体残疾人通行的位置设立无障碍停车泊位，并设置显著标志标识。

[第 17 条 · 设置标准节选 · 查看 Lean 形式化](三亚市机动车停车场管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设置标准节选。建模出入口、地面、车轮定位、标志标线及编号、通风照明排水、停车标志牌；未涵盖绿化、安防、消防、充电和其他标准。 -/
def basicParkingStandards (standardEntrances hardenedLevelSurface wheelStops trafficMarkingsAndNumbering workingUtilities parkingSign : Bool) : Bool :=
  standardEntrances && hardenedLevelSurface && wheelStops && trafficMarkingsAndNumbering && workingUtilities && parkingSign

theorem basicParkingStandardsRequiresStandardEntrances (standardEntrances hardenedLevelSurface wheelStops trafficMarkingsAndNumbering workingUtilities parkingSign : Bool)
    (h : basicParkingStandards standardEntrances hardenedLevelSurface wheelStops trafficMarkingsAndNumbering workingUtilities parkingSign = true) : standardEntrances = true := by
  cases standardEntrances <;> simp [basicParkingStandards] at h ⊢

example : basicParkingStandards true true true true true true = true := by decide
example : basicParkingStandards false true true true true true = false := by decide
```

</details>

> 第二十二条　公安机关交通管理部门施划道路临时停车泊位应当符合下列规范、标准和要求：
> （一）保障道路交通有序、畅通；
> （二）保障车辆、行人通行安全；
> （三）保障周边居民生活秩序；
> （四）停车泊位标志、标线清晰明确；
> （五）国家和省、市规定的其他规范、标准和要求。

[第 22 条 · 道路临时泊位施划标准 · 查看 Lean 形式化](三亚市机动车停车场管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路临时泊位施划标准。施划兼顾交通畅通、安全、生活秩序、标识及其他规范。 -/
def roadMarkingStandards (orderlyTraffic safePassage residentOrder clearMarks otherStandards : Bool) : Bool :=
  orderlyTraffic && safePassage && residentOrder && clearMarks && otherStandards

theorem roadMarkingStandardsRequiresOrderlyTraffic (orderlyTraffic safePassage residentOrder clearMarks otherStandards : Bool)
    (h : roadMarkingStandards orderlyTraffic safePassage residentOrder clearMarks otherStandards = true) : orderlyTraffic = true := by
  cases orderlyTraffic <;> simp [roadMarkingStandards] at h ⊢

example : roadMarkingStandards true true true true true = true := by decide
example : roadMarkingStandards false true true true true = false := by decide
```

</details>

> 第二十三条　下列道路、路段或者区域不得施划道路临时停车泊位：
> （一）城市主干道、快速路的车行道，交叉路口、铁道路口、急弯路、宽度不足四米的窄路、桥梁、陡坡、隧道以及距离上述地点五十米范围内的路段；
> （二）不能预留二米以上通道的人行道；
> （三）消防通道、无障碍通道、医疗救护通道和大型公共建筑周围疏散通道；
> （四）道路管线井盖设施周边一米范围内；
> （五）公共汽车站、急救站、加油站、消防栓或者消防队（站）门前、紧急避难场地出入口以及距离上述地点三十米以内的路段；
> （六）医院、学校、幼儿园、托儿所出入口两侧机动车道各五十米范围内，其他机关、团体、企事业单位和居住区出入口两侧各五米范围内；
> （七）法律、法规规定不得施划道路临时停车泊位的其他道路、路段或者区域。

[第 23 条 · 禁止施划区域节选 · 查看 Lean 形式化](三亚市机动车停车场管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止施划区域节选。建模窄路、人行道、井盖及相关路段与出入口的距离条件。特殊道路地点本身、其他保护通道及法定禁设地点归入既有禁设条件。 -/
def roadsideBarred (alreadyBarred narrowRoad sidewalk : Bool)
    (widthCm passageCm : Nat)
    (distanceRoadFeatures distanceManhole distanceServices
      distanceSchoolOrHospitalSide distanceOtherEntranceSide : Nat) : Bool :=
  alreadyBarred || (narrowRoad && widthCm < 400) ||
    (sidewalk && passageCm < 200) || distanceRoadFeatures ≤ 5000 ||
    distanceManhole ≤ 100 || distanceServices ≤ 3000 ||
    distanceSchoolOrHospitalSide ≤ 5000 || distanceOtherEntranceSide ≤ 500

theorem sidewalkUnderTwoMetersBarred (passage a b c d e : Nat)
    (h : passage < 200) :
    roadsideBarred false false true 400 passage a b c d e = true := by
  simp [roadsideBarred, h]

example : roadsideBarred false false true 400 200 5001 101 3001 5001 501 = false := by decide
example : roadsideBarred false false true 400 199 5001 101 3001 5001 501 = true := by decide
example : roadsideBarred false true false 399 200 5001 101 3001 5001 501 = true := by decide
example : roadsideBarred false false false 400 200 5001 100 3001 5001 501 = true := by decide
```

</details>

> 第二十六条　公安机关交通管理部门可以在机场、客运港口、火车站、长途汽车客运站、中小学校、幼儿园、医院以及其他客流集中的公共场所周边道路，设置数量合理、短时免费的临停快走区域，用于车辆临时停靠上下乘客。
> 新建、改建、扩建前款所述公共场所的，建设单位应当预留临停快走区域。

[第 26 条 · 临停快走区域 · 查看 Lean 形式化](三亚市机动车停车场管理条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临停快走区域。允许在指定公共场所周边道路为短时免费接送设置合理数量区域，并要求新建、改建、扩建该等场所时预留。 -/
inductive VenueWork where
  | build | remodel | expand | none
  deriving DecidableEq

def dropOffMayBeMarked (qualifyingNearbyRoad reasonableCount shortFreePickup : Bool) : Bool :=
  qualifyingNearbyRoad && reasonableCount && shortFreePickup

def reserveDropOff (qualifyingVenue : Bool) (work : VenueWork) : Bool :=
  qualifyingVenue && decide (work ≠ .none)

theorem qualifyingProjectReservesArea (work : VenueWork) (h : work ≠ .none) :
    reserveDropOff true work = true := by simp [reserveDropOff, h]

example : reserveDropOff true .expand = true := by decide
example : reserveDropOff true .none = false := by decide
example : dropOffMayBeMarked true true false = false := by decide
```

</details>

> 第二十七条　市交通运输主管部门应当会同市自然资源和规划、公安机关交通管理、发展改革、住房和城乡建设等部门和区人民政府，定期组织开展全市各类停车场资源普查，建立全市停车场基础数据库，并实时更新数据，相关单位和个人应当予以配合。
> 停车场基础数据库应当包含停车场的类型、位置、权属、泊位数量、使用期限、收费标准等信息。

[第 27 条 · 基础数据库信息 · 查看 Lean 形式化](三亚市机动车停车场管理条例.lean#L147)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基础数据库信息。数据库至少包含类型、位置、权属、泊位数量、期限和收费标准。 -/
def parkingDatabaseFields (typeRecorded locationRecorded ownershipRecorded countRecorded termRecorded feeRecorded : Bool) : Bool :=
  typeRecorded && locationRecorded && ownershipRecorded && countRecorded && termRecorded && feeRecorded

theorem parkingDatabaseFieldsRequiresTypeRecorded (typeRecorded locationRecorded ownershipRecorded countRecorded termRecorded feeRecorded : Bool)
    (h : parkingDatabaseFields typeRecorded locationRecorded ownershipRecorded countRecorded termRecorded feeRecorded = true) : typeRecorded = true := by
  cases typeRecorded <;> simp [parkingDatabaseFields] at h ⊢

example : parkingDatabaseFields true true true true true true = true := by decide
example : parkingDatabaseFields false true true true true true = false := by decide
```

</details>

> 第三十八条　车辆停放服务收费实行政府定价和市场调节价两种价格管理形式。列入海南省定价目录的停车场，其车辆停放服务收费实行政府定价；未列入海南省定价目录的停车场，其车辆停放服务收费实行市场调节价。

[第 38 条 · 收费定价类别 · 查看 Lean 形式化](三亚市机动车停车场管理条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费定价类别。按停车场是否列入海南省定价目录确定政府定价或市场调节。 -/
inductive ParkingPricing where
  | government | market
  deriving DecidableEq

def parkingPricing (listed : Bool) : ParkingPricing :=
  if listed then .government else .market

theorem listedLotsUseGovernmentPricing (listed : Bool) (h : listed = true) :
    parkingPricing listed = .government := by simp [parkingPricing, h]

example : parkingPricing true = .government := by decide
example : parkingPricing false ≠ .government := by decide
```

</details>

> 第三十九条　市发展改革部门应当会同市交通运输、公安机关交通管理等部门，按照合理补偿经营成本、依法纳税以及城市中心区域高于非中心区域、主干道高于非主干道、室内高于室外、交通繁忙区段高于外围区段、交通拥堵时段高于空闲时段等原则，制定车辆停放服务收费标准，经法定程序征求意见，并报市人民政府批准后公布实施。
> 市发展改革部门应当根据经济社会发展水平，对实行政府定价的停车场经营成本开展成本监审或者调查，并将成本监审或者调查结论作为调整车辆停放服务收费标准的依据。
> 道路临时停车泊位和政府全额投资建设的公共停车场、临时停车场的经营者收取的车辆停放服务费，扣除相关税费后全额上缴财政，实行收支两条线管理。

[第 39 条 · 收费标准流程及收入管理 · 查看 Lean 形式化](三亚市机动车停车场管理条例.lean#L181)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费标准流程及收入管理。以收费标准制定原则、法定征求意见及市政府批准作为公布实施条件，并区分停车费上缴财政的范围。 -/
def feeStandardPublishable (followPricingPrinciples consulted approved : Bool) : Bool :=
  followPricingPrinciples && consulted && approved

def parkingRevenueRemitted (roadside publicOrTemporary fullyGovernmentFunded : Bool) : Bool :=
  roadside || (publicOrTemporary && fullyGovernmentFunded)

theorem feePublicationRequiresApproval (principles consulted : Bool) :
    feeStandardPublishable principles consulted false = false := by
  simp [feeStandardPublishable]

example : feeStandardPublishable true true true = true := by decide
example : feeStandardPublishable true true false = false := by decide
example : parkingRevenueRemitted true false false = true := by decide
example : parkingRevenueRemitted false true false = false := by decide
```

</details>

> 第四十二条　违反本条例第三十一条第二款、第三十七条第四款规定，单位或者个人未办理停车场经营手续而收取车辆停放服务费的，由综合行政执法部门依照《无证无照经营查处办法》的规定进行处罚。
> 违反本条例第三十二条第二项和第九项、第三十三条第二项和第七项规定，停车场经营者不按照规定明码标价或者不按照规定收取车辆停放服务费的，由综合行政执法部门依照有关价格法律、法规的规定进行处罚。

[第 42 条 · 收费违法处罚路径 · 查看 Lean 形式化](三亚市机动车停车场管理条例.lean#L203)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费违法处罚路径。未经经营手续收费与违反明码标价或收费规定分别触发对应处罚依据。 -/
def unlicensedFeeRoute (feeCollected formalitiesComplete : Bool) : Bool :=
  feeCollected && !formalitiesComplete

def parkingPriceLawRoute (operator failedMarking improperFee : Bool) : Bool :=
  operator && (failedMarking || improperFee)

theorem completedFormalitiesExcludeUnlicensedFeeRoute (feeCollected : Bool) :
    unlicensedFeeRoute feeCollected true = false := by simp [unlicensedFeeRoute]

example : unlicensedFeeRoute true false = true := by decide
example : unlicensedFeeRoute true true = false := by decide
example : parkingPriceLawRoute true false true = true := by decide
example : parkingPriceLawRoute true false false = false := by decide
```

</details>

> 第四十七条　违反本条例规定的行为，本条例未设定处罚但是其他法律、法规已设定处罚的，依照有关法律、法规的规定处罚。
> 违反本条例规定的行为，构成治安管理处罚的，由公安机关依法处理；构成犯罪的，依法追究刑事责任；造成损失的，依法承担赔偿责任。

[第 47 条 · 兜底及其他责任 · 查看 Lean 形式化](三亚市机动车停车场管理条例.lean#L223)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 兜底及其他责任。针对违反本条例的行为分别表示其他法规兜底处罚、治安处理、刑责及损害赔偿。 -/
def parkingFallback (violated localPenalty otherPenalty : Bool) : Bool :=
  violated && !localPenalty && otherPenalty

def parkingOtherLiability (violated publicOrder crime causedLoss : Bool) :
    Bool × Bool × Bool :=
  (violated && publicOrder, violated && crime, violated && causedLoss)

theorem penaltyAlreadySetBlocksFallback (violated otherPenalty : Bool) :
    parkingFallback violated true otherPenalty = false := by simp [parkingFallback]

example : parkingFallback true false true = true := by decide
example : parkingFallback true false false = false := by decide
example : parkingOtherLiability true false true true = (false, true, true) := by decide
```

</details>

### [三亚市烟花爆竹燃放安全管理规定](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af6317b108ae)

索引公布日 2018-09-27，施行日 2019-01-01。

> 第一条　为了加强烟花爆竹燃放安全管理，防止环境污染，保障公共安全和人身、财产安全，根据《烟花爆竹安全管理条例》和有关法律、法规的规定，结合本市实际，制定本规定。

[第 1 条 · 立法目的中的环境目标 · 查看 Lean 形式化](三亚市烟花爆竹燃放安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的环境目标。立法目的包括防止环境污染 -/
def pollutionAndManagementAims (pollution management : Bool) : Bool :=
  pollution && management

theorem pollutionAndManagementAims_of_conditions (p m : Bool) (hp : p = true) (hm : m = true) :
    pollutionAndManagementAims p m = true := by
  simp [pollutionAndManagementAims, hp, hm]

example : pollutionAndManagementAims true true = true := by decide
example : pollutionAndManagementAims true false = false := by decide
```

</details>

> 第二条　本规定适用于本市行政区域内的烟花爆竹燃放安全管理工作，法律、法规另有规定的，从其规定。

[第 2 条 · 地域及特别规定 · 查看 Lean 形式化](三亚市烟花爆竹燃放安全管理规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及特别规定。本市行政区域内的相关管理适用本规定，法律法规另有规定时从其规定 -/
def localManagementRuleApplies (withinCity concernsManagement otherProvision : Bool) : Bool :=
  withinCity && concernsManagement && !otherProvision

theorem localManagementRuleApplies_of_conditions (withinCity concernsManagement otherProvision : Bool)
    (hCity : withinCity = true) (hManagement : concernsManagement = true)
    (hProvision : otherProvision = false) :
    localManagementRuleApplies withinCity concernsManagement otherProvision = true := by
  simp [localManagementRuleApplies, hCity, hManagement, hProvision]

example : localManagementRuleApplies true true false = true := by decide
example : localManagementRuleApplies true true true = false := by decide
```

</details>

> 第四条　在本市主城区范围内，禁止燃放烟花爆竹。
> 对本市主城区范围的界定、调整以及需要对燃放烟花爆竹的区域和时间作临时特别规定的，由市人民政府决定并向社会公告。

[第 4 条 · 临时规定的决定与公告 · 查看 Lean 形式化](三亚市烟花爆竹燃放安全管理规定.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时规定的决定与公告。市人民政府决定临时特别规定并向社会公告 -/
def temporaryRuleProcedure (cityDecision publicAnnouncement : Bool) : Bool :=
  cityDecision && publicAnnouncement

theorem temporaryRuleProcedure_of_conditions (d a : Bool) (hd : d = true) (ha : a = true) :
    temporaryRuleProcedure d a = true := by
  simp [temporaryRuleProcedure, hd, ha]

example : temporaryRuleProcedure true true = true := by decide
example : temporaryRuleProcedure true false = false := by decide
```

</details>

> 第五条　禁止在本规定第四条规定区域以外的下列区域或场所燃放烟花爆竹：
> （一）国家机关办公场所；
> （二）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区；
> （三）文物保护单位、重要军事设施所在地；
> （四）易燃易爆物品生产、储存单位；
> （五）医疗机构、养老机构；
> （六）幼儿园、学校、科研机构；
> （七）公园、商场、文化娱乐场所、集贸市场及其他人员密集场所；
> （八）输变电设施安全保护区内；
> （九）山林等重点防火区；
> （十）市人民政府规定禁止燃放烟花爆竹的其他区域。
> 禁止燃放烟花爆竹的区域或场所应当设置禁放警示标识，并做好安全提示和防范工作。

[第 5 条 · 禁放标识 · 查看 Lean 形式化](三亚市烟花爆竹燃放安全管理规定.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放标识。禁放区域或场所应设置禁放警示标识 -/
def missingProhibitionSign (prohibitedSite signPosted : Bool) : Bool :=
  prohibitedSite && !signPosted

theorem missingProhibitionSign_of_conditions (p s : Bool) (hp : p = true) (hs : s = false) :
    missingProhibitionSign p s = true := by
  simp [missingProhibitionSign, hp, hs]

example : missingProhibitionSign true false = true := by decide
example : missingProhibitionSign false false = false := by decide
```

</details>

> 第六条　举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当按规定向公安机关提出申请，经公安机关许可后，可在指定时间、指定地点燃放。

[第 6 条 · 大型活动审批 · 查看 Lean 形式化](三亚市烟花爆竹燃放安全管理规定.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型活动审批。主办单位按规定申请，公安机关许可后可按指定时间和地点燃放 -/
def eventApprovalConditions (applied approved specifiedTime specifiedPlace : Bool) : Bool :=
  applied && approved && specifiedTime && specifiedPlace

theorem eventApprovalConditions_of_conditions (t p : Bool) (ht : t = true) (hp : p = true) :
    eventApprovalConditions true true t p = true := by
  simp [eventApprovalConditions, ht, hp]

example : eventApprovalConditions true true true true = true := by decide
example : eventApprovalConditions true true false true = false := by decide
```

</details>

> 第七条　在禁止燃放烟花爆竹的区域或场所内，不得销售烟花爆竹。

[第 7 条 · 禁放场所销售 · 查看 Lean 形式化](三亚市烟花爆竹燃放安全管理规定.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放场所销售。禁放区域或场所内禁止销售烟花爆竹 -/
def saleFallsUnderProhibition (prohibitedSite fireworkSale : Bool) : Bool :=
  prohibitedSite && fireworkSale

theorem saleFallsUnderProhibition_of_conditions (s f : Bool) (hs : s = true) (hf : f = true) :
    saleFallsUnderProhibition s f = true := by
  simp [saleFallsUnderProhibition, hs, hf]

example : saleFallsUnderProhibition true true = true := by decide
example : saleFallsUnderProhibition false true = false := by decide
```

</details>

> 第八条　燃放烟花爆竹时，应当按照燃放说明安全地燃放，不得有下列行为：
> （一）向行人、车辆、航空器、建筑物、公共绿地和人群密集场所抛掷点燃的烟花爆竹；
> （二）在居民住宅楼的阳台、窗台、室内、楼道、屋顶燃放或者抛掷烟花爆竹;
> （三）妨碍行人、车辆、航空器安全通行；
> （四）对准或者指向易燃易爆的物品燃放；
> （五）其他危害公共安全和人身、财产安全的行为。
> 限制民事行为能力人和无民事行为能力人燃放烟花爆竹，应当由监护人或者其他完全民事行为能力人陪同。

[第 8 条 · 陪同义务 · 查看 Lean 形式化](三亚市烟花爆竹燃放安全管理规定.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 陪同义务。无或限制民事行为能力的燃放者应由监护人或其他完全民事行为能力人陪同 -/
def requiredEscortMissing (requiresEscort guardianPresent otherFullyCapableEscort : Bool) : Bool :=
  requiresEscort && !(guardianPresent || otherFullyCapableEscort)

theorem requiredEscortMissing_of_conditions (r g c : Bool) (hr : r = true) (hg : g = false) (hc : c = false) :
    requiredEscortMissing r g c = true := by
  simp [requiredEscortMissing, hr, hg, hc]

example : requiredEscortMissing true false false = true := by decide
example : requiredEscortMissing true false true = false := by decide
```

</details>

> 第九条　婚丧嫁娶事务应当移风易俗，可以使用电子炮等烟花爆竹替代品。
> 在本市禁止燃放烟花爆竹区域承办婚庆服务的酒店、宾馆等经营者，应当向举办婚礼的公民提前告知禁止燃放烟花爆竹的规定，并对燃放烟花爆竹的行为予以劝阻。

[第 9 条 · 婚庆经营者提前告知 · 查看 Lean 形式化](三亚市烟花爆竹燃放安全管理规定.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 婚庆经营者提前告知。禁放区域内承办婚庆服务的经营者应提前告知禁放规定 -/
def weddingAdvanceNoticeMissing (prohibitedArea weddingService advanceNotice : Bool) : Bool :=
  prohibitedArea && weddingService && !advanceNotice

theorem weddingAdvanceNoticeMissing_of_conditions (n : Bool) (hn : n = false) :
    weddingAdvanceNoticeMissing true true n = true := by
  simp [weddingAdvanceNoticeMissing, hn]

example : weddingAdvanceNoticeMissing true true false = true := by decide
example : weddingAdvanceNoticeMissing true true true = false := by decide
```

</details>

> 第十四条　违法生产、经营、储存、运输烟花爆竹的，由安全生产监督管理、工商行政管理、公安、交通、质量技术监督等主管部门按照有关法律、法规的规定处罚。

[第 14 条 · 违法行为的处罚依据 · 查看 Lean 形式化](三亚市烟花爆竹燃放安全管理规定.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法行为的处罚依据。对条文所列违法行为，由主管部门依法处罚 -/
def enforcementPrerequisites (coveredViolation competentAuthority statutoryBasis : Bool) : Bool :=
  coveredViolation && competentAuthority && statutoryBasis

theorem enforcementPrerequisites_of_conditions (c b : Bool) (hc : c = true) (hb : b = true) :
    enforcementPrerequisites true c b = true := by
  simp [enforcementPrerequisites, hc, hb]

example : enforcementPrerequisites true true true = true := by decide
example : enforcementPrerequisites true false true = false := by decide
```

</details>

### [三亚市爱国卫生管理办法](https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10)

索引公布日 2023-09-21，施行日 2023-09-21。

> 第一条　为了加强本市爱国卫生工作，促进城乡环境卫生和生态环境持续改善，预防控制疾病，提升社会文明卫生素质，提高全民健康水平和生活品质，根据有关法律、法规，结合本市实际，制定本办法。

[第 1 条 · 立法目的节选 · 查看 Lean 形式化](三亚市爱国卫生管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的节选。建模改善环境卫生及生态、提高文明卫生素质及生活品质等公共管理目标。 -/
def hygieneCivicPurpose (betterUrbanAndRuralEnvironment improvedCivicHygiene betterQualityOfLife : Bool) : Bool :=
  betterUrbanAndRuralEnvironment && improvedCivicHygiene && betterQualityOfLife

theorem hygieneCivicPurposeRequiresBetterUrbanAndRuralEnvironment (betterUrbanAndRuralEnvironment improvedCivicHygiene betterQualityOfLife : Bool)
    (h : hygieneCivicPurpose betterUrbanAndRuralEnvironment improvedCivicHygiene betterQualityOfLife = true) : betterUrbanAndRuralEnvironment = true := by
  cases betterUrbanAndRuralEnvironment <;> simp [hygieneCivicPurpose] at h ⊢

example : hygieneCivicPurpose true true true = true := by decide
example : hygieneCivicPurpose false true true = false := by decide
```

</details>

> 第三条　本办法所称爱国卫生工作，是指为提高全民健康水平而开展的社会性、群众性卫生活动，主要包括健康教育与健康促进、环境卫生治理和卫生（健康）创建、吸烟控制、厕所建设管理、病媒生物预防控制等工作。

[第 3 条 · 工作范围节选 · 查看 Lean 形式化](三亚市爱国卫生管理办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作范围节选。将健康教育促进、环境卫生与创建、控烟、厕所建设管理作为事务类型，未建模病媒防控。 -/
inductive CivicHygieneWork where
  | education | environmentalHygiene | tobaccoControl | toiletManagement

def civicHygieneScope (work : Option CivicHygieneWork) (socialMassActivity healthPurpose : Bool) : Bool :=
  work.isSome && socialMassActivity && healthPurpose

theorem publicToiletManagementIncluded :
    civicHygieneScope (some .toiletManagement) true true = true := by decide

example : civicHygieneScope (some .tobaccoControl) true true = true := by decide
example : civicHygieneScope (some .education) false true = false := by decide
```

</details>

> 第八条　鼓励单位和个人以各种形式为爱国卫生工作提供资金、技术支持。

[第 8 条 · 社会支持 · 查看 Lean 形式化](三亚市爱国卫生管理办法.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会支持。资金或技术支持均为鼓励形式。 -/
def encouragedHygieneSupport (forHygiene funds technical : Bool) : Bool :=
  forHygiene && (funds || technical)

theorem technicalSupportSuffices (funds : Bool) :
    encouragedHygieneSupport true funds true = true := by simp [encouragedHygieneSupport]

example : encouragedHygieneSupport true false true = true := by decide
example : encouragedHygieneSupport false true false = false := by decide
```

</details>

> 第十七条　报刊、广播、电视、网站等媒体应当积极开展卫生知识宣传和健康教育。在传染病流行或者突发公共卫生事件期间，应当正确引导卫生防病的舆论导向，配合做好相关健康教育工作，促进疾病防治工作的有效开展。
> 车站、机场、港口、酒店、超市、广场、公园、景区、影剧院等公共场所、住宅小区应当设置健康教育宣传栏，开展健康教育宣传。

[第 17 条 · 一般健康宣传 · 查看 Lean 形式化](三亚市爱国卫生管理办法.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般健康宣传。建模媒体的常规卫生知识宣传和健康教育，以及公共场所和住宅小区的宣传栏与教育要求。 -/
def mediaEducationComplete (hygienePublicity education : Bool) : Bool :=
  hygienePublicity && education

def venueEducationComplete (covered hasBoard education : Bool) : Bool :=
  !covered || (hasBoard && education)

theorem boardAloneInsufficient : venueEducationComplete true true false = false := by decide

example : venueEducationComplete true true true = true := by decide
example : venueEducationComplete true false true = false := by decide
example : mediaEducationComplete false true = false := by decide
```

</details>

> 第十九条　本市爱国卫生工作以社区、村（居）为网格单元，采用城市网格化管理信息平台进行综合管理，实行分级包点责任制和多位一体的网格化管理机制。

[第 19 条 · 网格化管理 · 查看 Lean 形式化](三亚市爱国卫生管理办法.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格化管理。建模社区村居网格、平台、分级包点与多位一体机制。 -/
def hygieneGridManagement (communityOrVillageGrid integratedInformationPlatform tieredAssignedResponsibility integratedGridMechanism : Bool) : Bool :=
  communityOrVillageGrid && integratedInformationPlatform && tieredAssignedResponsibility && integratedGridMechanism

theorem hygieneGridManagementRequiresCommunityOrVillageGrid (communityOrVillageGrid integratedInformationPlatform tieredAssignedResponsibility integratedGridMechanism : Bool)
    (h : hygieneGridManagement communityOrVillageGrid integratedInformationPlatform tieredAssignedResponsibility integratedGridMechanism = true) : communityOrVillageGrid = true := by
  cases communityOrVillageGrid <;> simp [hygieneGridManagement] at h ⊢

example : hygieneGridManagement true true true true = true := by decide
example : hygieneGridManagement false true true true = false := by decide
```

</details>

> 第二十五条　市、区人民政府应当组织开展城乡环境卫生综合整治，加强环境卫生管理，推进城乡垃圾、污水、厕所等公共卫生基础设施建设，推动爱国卫生运动与传染病、慢性病防控等紧密结合，持续改善城乡生产、生活等卫生条件，推进城乡环境卫生优质均衡发展。

[第 25 条 · 城乡环境整治节选 · 查看 Lean 形式化](三亚市爱国卫生管理办法.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡环境整治节选。建模市区政府的综合整治、卫生管理及垃圾污水厕所基础设施推进。 -/
def environmentalHygieneWork (jointCleanup hygieneManagement wasteInfrastructure sewageInfrastructure toiletInfrastructure : Bool) : Bool :=
  jointCleanup && hygieneManagement && wasteInfrastructure && sewageInfrastructure && toiletInfrastructure

theorem environmentalHygieneWorkRequiresJointCleanup (jointCleanup hygieneManagement wasteInfrastructure sewageInfrastructure toiletInfrastructure : Bool)
    (h : environmentalHygieneWork jointCleanup hygieneManagement wasteInfrastructure sewageInfrastructure toiletInfrastructure = true) : jointCleanup = true := by
  cases jointCleanup <;> simp [environmentalHygieneWork] at h ⊢

example : environmentalHygieneWork true true true true true = true := by decide
example : environmentalHygieneWork false true true true true = false := by decide
```

</details>

> 第二十七条　住宅小区公共场所的卫生管理工作，由业主委托的物业服务人负责；未委托物业服务人的住宅小区，由住宅小区业主共同负责。

[第 27 条 · 住宅小区公共场所责任 · 查看 Lean 形式化](三亚市爱国卫生管理办法.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区公共场所责任。委托物业服务人时由受托人负责，未委托时业主共同负责。 -/
inductive HygieneManager where
  | propertyServiceProvider | ownersJointly
  deriving DecidableEq

def residentialHygieneManager (appointed : Bool) : HygieneManager :=
  if appointed then .propertyServiceProvider else .ownersJointly

theorem ownersResponsibleWithoutAppointment :
    residentialHygieneManager false = .ownersJointly := by decide

example : residentialHygieneManager true = .propertyServiceProvider := by decide
example : residentialHygieneManager true ≠ .ownersJointly := by decide
```

</details>

> 第四十二条　违反本办法第二十八条规定，在市区内饲养鸡、鸭、鹅、兔、羊、猪、牛等家畜家禽的，由综合行政执法部门依照有关法律、法规的规定予以处罚。

[第 42 条 · 市区饲养处罚路径 · 查看 Lean 形式化](三亚市爱国卫生管理办法.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市区饲养处罚路径。将市区内饲养条文所列家畜家禽且违反第二十八条作为综合行政执法处罚路径的条件。 -/
def livestockPenaltyRoute (urbanArea livestockOrPoultry violatesArt28 : Bool) : Bool :=
  urbanArea && livestockOrPoultry && violatesArt28

theorem outsideUrbanAreaBlocksLivestockPenaltyRoute (listed violation : Bool) :
    livestockPenaltyRoute false listed violation = false := by simp [livestockPenaltyRoute]

example : livestockPenaltyRoute true true true = true := by decide
example : livestockPenaltyRoute true true false = false := by decide
```

</details>

> 第四十八条　违反本办法的行为，本办法未设定处罚但有关法律、法规已设定处罚的，从其规定。

[第 48 条 · 兜底处罚 · 查看 Lean 形式化](三亚市爱国卫生管理办法.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 兜底处罚。本办法违反行为未被本办法设罚而他法已设罚时，适用他法规定。 -/
def hygieneFallback (violated penaltyHere penaltyElsewhere : Bool) : Bool :=
  violated && !penaltyHere && penaltyElsewhere

theorem ownPenaltyBlocksHygieneFallback (violation other : Bool) :
    hygieneFallback violation true other = false := by simp [hygieneFallback]

example : hygieneFallback true false true = true := by decide
example : hygieneFallback true false false = false := by decide
```

</details>

> 第五十条　本办法自2019年1月1日起施行。

[第 50 条 · 施行日期 · 查看 Lean 形式化](三亚市爱国卫生管理办法.lean#L151)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。采用八位年月日整数表示归档条文所列的施行日期。 -/
def hygieneCommenced (yyyymmdd : Nat) : Prop := 20190101 ≤ yyyymmdd

theorem beforeCommencementOutOfRange (yyyymmdd : Nat)
    (h : yyyymmdd < 20190101) : ¬ hygieneCommenced yyyymmdd :=
  Nat.not_le.mpr h

example : hygieneCommenced 20190101 := by unfold hygieneCommenced; decide
example : ¬ hygieneCommenced 20181231 := by unfold hygieneCommenced; decide
```

</details>

### [三亚市白鹭公园保护管理规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11)

索引公布日 2015-09-28。

> 第三条　白鹭公园是公益性的城市基础设施，是改善区域性生态环境的公共绿地，是供公众游览、休憩、观赏的场所。
> 白鹭公园的保护管理区域为：东至凤凰路，西至临春河岸，南至椰景蓝岸小区，北至新风路、图书馆，占地面积26.7公顷。

[第 3 条 · 公园保护管理区域的四至 · 查看 Lean 形式化](三亚市白鹭公园保护管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园保护管理区域的四至。东至凤凰路，西至临春河岸，南至椰景蓝岸小区，北至新风路、图书馆 -/
def parkBoundaryMatches (eastPhoenixRoad westLinchunRiver southYejingLanan northXinfengAndLibrary : Bool) : Bool :=
  eastPhoenixRoad && westLinchunRiver && southYejingLanan && northXinfengAndLibrary

theorem parkBoundaryMatches_of_conditions (e w s n : Bool) (he : e = true) (hw : w = true) (hs : s = true) (hn : n = true) :
    parkBoundaryMatches e w s n = true := by
  simp [parkBoundaryMatches, he, hw, hs, hn]

example : parkBoundaryMatches true true true true = true := by decide
example : parkBoundaryMatches true false true true = false := by decide
```

</details>

> 第十二条　根据《声环境质量标准》（GB3096-2008）1类标准，在白鹭公园内，6：00-22：00时段，噪声控制在55分贝以下；22:00至次日6：00时段，噪声控制在45分贝以下。

[第 12 条 · 时段限值 · 查看 Lean 形式化](三亚市白鹭公园保护管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 时段限值。按午夜起算的分钟数，用六时及二十二时切换昼夜限值 -/
def parkNoiseLimit (minuteOfDay : Fin 1440) : Nat :=
  if 360 ≤ minuteOfDay.val ∧ minuteOfDay.val < 1320 then 55 else 45

theorem park_noise_limit_at_night_start : parkNoiseLimit 1320 = 45 := by decide
example : parkNoiseLimit 1319 = 55 := by decide
example : parkNoiseLimit 1320 ≠ 55 := by decide
example : parkNoiseLimit 359 = 45 ∧ parkNoiseLimit 360 = 55 := by decide
```

</details>

> 第十七条　除下列车辆外，其他机动车辆和电动自行车不得进入公园：
> （一）老、幼、病、残者专用的非机动车辆；
> （二）正在执行公务的消防、救护、工程抢险等车辆；
> （三）其他经白鹭公园管理机构批准进入的工作用车。
> 前款规定的车辆应当按照公园管理机构的要求行驶和停放，并注意安全。

[第 17 条 · 通行例外 · 查看 Lean 形式化](三亚市白鹭公园保护管理规定.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通行例外。例外包括老幼病残者专用非机动车、正在执行公务的列举车辆和经批准进入的其他工作用车 -/
def parkVehicleEntryException (specialNonmotorVehicle onOfficialDuty approvedOtherWorkVehicle : Bool) : Bool :=
  specialNonmotorVehicle || onOfficialDuty || approvedOtherWorkVehicle

theorem parkVehicleEntryException_of_conditions (a : Bool) (ha : a = true) :
    parkVehicleEntryException false false a = true := by
  simp [parkVehicleEntryException, ha]

example : parkVehicleEntryException false false true = true := by decide
example : parkVehicleEntryException false false false = false := by decide
```

</details>

### [三亚市餐饮业油烟污染防治办法](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be)

索引公布日 2019-12-11，施行日 2020-01-01。

> 第十五条　在城市建成区内，任何单位和个人不得从事露天烧烤、骑墙（窗）烧烤，或者为露天烧烤、骑墙（窗）烧烤提供场地，市、区人民政府划定的区域除外。

[第 15 条 · 城市建成区烧烤及场地 · 查看 Lean 形式化](三亚市餐饮业油烟污染防治办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建成区烧烤及场地。城市建成区内禁止从事露天或骑墙（窗）烧烤以及为其提供场地，市、区人民政府划定的区域适用例外。 -/
inductive BarbecueActivity where
  | openAirCooking | wallOrWindowCooking | openAirVenue | wallOrWindowVenue | other
  deriving DecidableEq

def barbecueProhibited (inBuiltUpArea cityDesignated districtDesignated : Bool)
    (activity : BarbecueActivity) : Bool :=
  inBuiltUpArea && !(cityDesignated || districtDesignated) && decide (activity ≠ .other)

theorem providingOpenAirVenueIsProhibited :
    barbecueProhibited true false false .openAirVenue = true := by decide

example : barbecueProhibited true false false .wallOrWindowCooking = true := by decide
example : barbecueProhibited true false true .openAirCooking = false := by decide
```

</details>

### [三沙市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438)

索引公布日 2026-06-25，施行日 2026-06-25。

> 第十条　在常务委员会议事过程中，属于国家机密和不宜公开的问题，与会人员须遵守保密规则。

[第 10 条 · 与会人员的议事保密义务 · 查看 Lean 形式化](三沙市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 与会人员的议事保密义务。常委会议事时，国家机密和不宜公开的问题触发与会人员遵守保密规则的义务。 -/
def meetingConfidentialityDuty (attendee inDeliberation stateSecret unsuitableForPublication : Bool) : Bool :=
  attendee && inDeliberation && (stateSecret || unsuitableForPublication)

theorem nonPublicQuestionTriggersDuty :
    meetingConfidentialityDuty true true false true = true := by decide

example : meetingConfidentialityDuty true true true false = true := by decide
example : meetingConfidentialityDuty true true false false = false := by decide
```

</details>

> 第三十八条　交付表决的议案，如果有相关修正案的，先表决修正案。

[第 38 条 · 议案和相关修正案的表决顺序 · 查看 Lean 形式化](三沙市人民代表大会常务委员会议事规则.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案和相关修正案的表决顺序。已经交付表决的议案如有相关修正案，先表决修正案。 -/
def voteOrderComplies (submitted hasRelatedAmendment amendmentFirst : Bool) : Bool :=
  !(submitted && hasRelatedAmendment) || amendmentFirst

theorem amendmentFirstSatisfiesOrder : voteOrderComplies true true true = true := by decide

example : voteOrderComplies true false false = true := by decide
example : voteOrderComplies true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [三亚市中小学校幼儿园规划建设条例](原文/三亚市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019676a837052851) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 4 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 数量下限](条文补录101.lean#L13) · [第 7 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L19) · [第 9 条 · 书面方式](条文补录1201.lean#L13) · [第 10 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 11 条 · 书面方式](条文补录1201.lean#L26) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 13 条 · 义务](行为规范001.lean#L23) · [第 14 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 15 条 · 直接禁止行为](条文补录15001.lean#L13) · [第 16 条 · 办理程度核对](条文补录2501.lean#L13) · [第 17 条 · 分句条件义务](条文补录601.lean#L14) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 19 条 · 数量上限](条文补录101.lean#L26) · [第 20 条 · 首项核对列明范围](条文补录17501.lean#L12) · [21](三亚市中小学校幼儿园规划建设条例.lean#L11) · [第 22 条 · 条件义务](条文补录401.lean#L15) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 分句条件义务](条文补录601.lean#L40) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 32 条 · 罚款区间](数值规则.lean#L11) · [第 33 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 34 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 35 条 · 何时开始施行](条文补录001.lean#L14) |
| [三亚市乡村民宿促进和管理条例](原文/三亚市乡村民宿促进和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 3 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 并列五项任务](条文补录1101.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L30) · [第 9 条 · 并列四项任务](条文补录1101.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L34) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 12 条 · 主体许可行为](条文补录901.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L38) · [第 14 条 · 并列三项任务](条文补录1101.lean#L39) · [第 15 条 · 义务](行为规范001.lean#L42) · [第 16 条 · 规定要求核对](条文补录1401.lean#L13) · [第 17 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L46) · [第 19 条 · 义务](行为规范001.lean#L50) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L54) · [第 22 条 · 义务](行为规范001.lean#L58) · [第 23 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 24 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 25 条 · 任一情形](条文补录001.lean#L27) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L62) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L13) · [29](三亚市乡村民宿促进和管理条例.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L66) · [第 31 条 · 义务](行为规范001.lean#L70) · [第 32 条 · 分句条件义务](条文补录601.lean#L53) · [第 33 条 · 并列义务](条文补录401.lean#L41) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 36 条 · 同版引条前件](条文补录10201.lean#L12) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 38 条 · 任一情形](条文补录001.lean#L44) · [第 39 条 · 期限余量](数值规则.lean#L24) · [第 40 条 · 义务](行为规范001.lean#L74) · [第 41 条 · 何时开始施行](条文补录001.lean#L61) |
| [三亚市公园条例](原文/三亚市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [3](三亚市公园条例.lean#L11) · [4](三亚市公园条例.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 明确事项核对](条文补录3001.lean#L12) · [8](三亚市公园条例.lean#L41) · [第 9 条 · 义务](行为规范001.lean#L81) · [第 10 条 · 普遍禁止](条文补录701.lean#L14) · [第 11 条 · 阶段义务](条文补录501.lean#L28) · [第 12 条 · 义务](行为规范001.lean#L85) · [第 13 条 · 规定要求核对](条文补录1401.lean#L26) · [第 14 条 · 普遍禁止](条文补录701.lean#L27) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L52) · [16](三亚市公园条例.lean#L60) · [第 17 条 · 义务](行为规范001.lean#L89) · [18](三亚市公园条例.lean#L77) · [19](三亚市公园条例.lean#L97) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 21 条 · 规定要求核对](条文补录1401.lean#L39) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 23 条 · 触发事实下的禁令记录](条文补录12301.lean#L13) · [第 24 条 · 条件义务](条文补录401.lean#L54) · [第 25 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [26](三亚市公园条例.lean#L116) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L13) · [29](三亚市公园条例.lean#L142) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 31 条 · 罚款区间](条文补录001.lean#L74) · [第 32 条 · 同版引条前件](条文补录10201.lean#L30) · [第 33 条 · 罚款区间](条文补录001.lean#L87) · [第 34 条 · 罚款区间](条文补录001.lean#L100) · [第 35 条 · 罚款区间](数值规则.lean#L37) · [第 36 条 · 罚款区间](条文补录001.lean#L113) · [第 37 条 · 罚款区间](条文补录001.lean#L127) · [38](三亚市公园条例.lean#L175) · [39](三亚市公园条例.lean#L193) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 41 条 · 何时开始施行](条文补录001.lean#L149) |
| [三亚市制定地方性法规条例](原文/三亚市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 5 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 7 条 · 义务](行为规范001.lean#L96) · [第 8 条 · 首项明确行为的选择办理](条文补录18401.lean#L28) · [第 9 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 10 条 · 分句条件义务](条文补录601.lean#L66) · [第 11 条 · 可选决策程序](条文补录3101.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L100) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 14 条 · 办理程度核对](条文补录2501.lean#L26) · [第 15 条 · 明确事项核对](条文补录3001.lean#L25) · [第 16 条 · 义务](行为规范001.lean#L104) · [第 17 条 · 义务](行为规范001.lean#L108) · [第 18 条 · 义务](行为规范001.lean#L112) · [第 19 条 · 制定编制主体](条文补录2201.lean#L12) · [第 20 条 · 分句条件义务](条文补录601.lean#L79) · [第 21 条 · 征求职责核对](条文补录2801.lean#L26) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L67) · [第 24 条 · 听取职责核对](条文补录2801.lean#L39) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 27 条 · 条件义务](条文补录401.lean#L80) · [第 28 条 · 分句条件义务](条文补录601.lean#L92) · [第 29 条 · 条件许可行为](条文补录901.lean#L25) · [第 30 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 32 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 35 条 · 过半数](条文补录101.lean#L38) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 37 条 · 阶段义务](条文补录501.lean#L41) · [第 38 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 39 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 40 条 · 条件义务](条文补录401.lean#L93) · [第 41 条 · 阶段义务](条文补录501.lean#L54) · [42](三亚市制定地方性法规条例.lean#L13) · [第 43 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 44 条 · 过半数](条文补录101.lean#L51) · [第 45 条 · 可选办理方式](条文补录3101.lean#L82) · [第 46 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 47 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 48 条 · 事前履责分支核对](条文补录3701.lean#L54) · [第 49 条 · 日数余量](条文补录001.lean#L162) · [第 50 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 51 条 · 公告发布主体](条文补录2201.lean#L25) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 53 条 · 过半数](条文补录101.lean#L65) · [第 54 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 55 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 56 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 57 条 · 任一情形](条文补录001.lean#L176) · [第 58 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 59 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 60 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 61 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 62 条 · 日数余量](条文补录001.lean#L193) · [第 63 条 · 分句条件义务](条文补录601.lean#L105) · [第 64 条 · 主体许可行为](条文补录901.lean#L38) · [第 65 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 66 条 · 日数余量](条文补录001.lean#L206) · [第 67 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 68 条 · 并列两项任务](条文补录1101.lean#L52) · [第 69 条 · 加强工作](条文补录1701.lean#L12) · [第 70 条 · 加强工作](条文补录1701.lean#L25) · [第 71 条 · 何时开始施行](条文补录14201.lean#L14) |
| [三亚市历史文化名镇名村保护条例](原文/三亚市历史文化名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [3](三亚市历史文化名镇名村保护条例.lean#L11) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L119) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 组织开展活动](条文补录1701.lean#L38) · [第 10 条 · 义务](行为规范001.lean#L123) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 13 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 14 条 · 办理管理主体](条文补录2201.lean#L38) · [第 15 条 · 分句条件义务](条文补录601.lean#L118) · [第 16 条 · 义务](行为规范001.lean#L127) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 18 条 · 直接负责事项](条文补录801.lean#L71) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 22 条 · 分项义务](条文补录301.lean#L47) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L131) · [24](三亚市历史文化名镇名村保护条例.lean#L26) · [第 25 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 26 条 · 义务](行为规范001.lean#L131) · [第 27 条 · 义务](行为规范001.lean#L135) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 29 条 · 义务](行为规范001.lean#L139) · [第 30 条 · 义务](行为规范001.lean#L143) · [第 31 条 · 义务](行为规范001.lean#L147) · [第 32 条 · 义务](行为规范001.lean#L151) · [第 33 条 · 并列义务](条文补录401.lean#L106) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 35 条 · 任一情形](条文补录001.lean#L219) · [第 36 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 37 条 · 罚款区间](条文补录001.lean#L237) · [第 38 条 · 罚款区间](数值规则.lean#L50) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 40 条 · 何时开始施行](条文补录001.lean#L252) |
| [三亚市文明行为促进条例](原文/三亚市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bfbd76cf2340) | 18 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 3 条 · 并列三项任务](条文补录1101.lean#L65) · [第 4 条 · 义务](行为规范001.lean#L169) · [第 5 条 · 分项义务](条文补录301.lean#L83) · [6](三亚市文明行为促进条例.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L78) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 10 条 · 并列三项任务](条文补录1101.lean#L91) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 12 条 · 鼓励事项](条文补录1501.lean#L26) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 14 条 · 并列义务](条文补录401.lean#L132) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 16 条 · 义务](行为规范001.lean#L173) · [第 17 条 · 条件义务](条文补录401.lean#L145) · [第 18 条 · 何时开始施行](条文补录001.lean#L370) |
| [三亚市旅游市场严重失信联合惩戒若干规定](原文/三亚市旅游市场严重失信联合惩戒若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e444a81e71156) | 17 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接负责事项](条文补录801.lean#L116) · [3](三亚市旅游市场严重失信联合惩戒若干规定.lean#L11) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [5](三亚市旅游市场严重失信联合惩戒若干规定.lean#L36) · [第 6 条 · 条件义务](条文补录401.lean#L158) · [第 7 条 · 工作日数余量](条文补录001.lean#L383) · [第 8 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 10 条 · 工作日数余量](条文补录001.lean#L397) · [第 11 条 · 工作日数余量](条文补录001.lean#L410) · [第 12 条 · 分句条件义务](条文补录601.lean#L157) · [第 13 条 · 工作日数余量](条文补录001.lean#L430) · [第 14 条 · 当时履责分支核对](条文补录3701.lean#L96) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [17](施行日期.lean#L1) |
| [三亚市机动车停车场管理条例](原文/三亚市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3) | 49 | [1](三亚市机动车停车场管理条例.lean#L11) · [2](三亚市机动车停车场管理条例.lean#L26) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 村居委员会职责](条文补录701.lean#L40) · [第 5 条 · 清单职责适用](条文补录2001.lean#L41) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 义务](行为规范001.lean#L180) · [第 8 条 · 义务](行为规范001.lean#L184) · [第 9 条 · 并列义务](条文补录401.lean#L171) · [第 10 条 · 义务](行为规范001.lean#L188) · [第 11 条 · 并列义务](条文补录401.lean#L184) · [第 12 条 · 义务](行为规范001.lean#L192) · [第 13 条 · 明确事项核对](条文补录3001.lean#L38) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 15 条 · 办理管理主体](条文补录2201.lean#L64) · [第 16 条 · 阶段义务](条文补录501.lean#L67) · [17](三亚市机动车停车场管理条例.lean#L46) · [第 18 条 · 可选办理方式](条文补录3101.lean#L96) · [第 19 条 · 条件下的义务与禁止](条文补录601.lean#L183) · [第 20 条 · 义务](行为规范001.lean#L196) · [第 21 条 · 义务](行为规范001.lean#L200) · [22](三亚市机动车停车场管理条例.lean#L73) · [23](三亚市机动车停车场管理条例.lean#L93) · [第 24 条 · 任一情形](条文补录001.lean#L444) · [第 25 条 · 及时办理](条文补录1201.lean#L91) · [26](三亚市机动车停车场管理条例.lean#L124) · [27](三亚市机动车停车场管理条例.lean#L147) · [第 28 条 · 义务](行为规范001.lean#L204) · [第 29 条 · 义务](行为规范001.lean#L208) · [第 30 条 · 办理管理主体](条文补录2201.lean#L77) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 32 条 · 数量下限](条文补录101.lean#L106) · [第 33 条 · 清单义务适用](条文补录2001.lean#L55) · [第 34 条 · 分项义务](条文补录301.lean#L112) · [第 35 条 · 数量上限](条文补录101.lean#L129) · [第 36 条 · 分项禁止](条文补录301.lean#L135) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L69) · [38](三亚市机动车停车场管理条例.lean#L163) · [39](三亚市机动车停车场管理条例.lean#L181) · [第 40 条 · 任一情形](条文补录001.lean#L462) · [第 41 条 · 同版引款前件](条文补录10201.lean#L48) · [42](三亚市机动车停车场管理条例.lean#L203) · [第 43 条 · 罚款区间](条文补录001.lean#L481) · [第 44 条 · 罚款区间](条文补录001.lean#L498) · [第 45 条 · 罚款区间](数值规则.lean#L76) · [第 46 条 · 任一情形](条文补录001.lean#L512) · [47](三亚市机动车停车场管理条例.lean#L223) · [第 48 条 · 义务](行为规范001.lean#L212) · [第 49 条 · 何时开始施行](条文补录001.lean#L528) |
| [三亚市烟花爆竹燃放安全管理规定](原文/三亚市烟花爆竹燃放安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af6317b108ae) | 18 | [1](三亚市烟花爆竹燃放安全管理规定.lean#L11) · [2](三亚市烟花爆竹燃放安全管理规定.lean#L26) · [第 3 条 · 直接负责事项](条文补录801.lean#L161) · [4](三亚市烟花爆竹燃放安全管理规定.lean#L43) · [5](三亚市烟花爆竹燃放安全管理规定.lean#L59) · [6](三亚市烟花爆竹燃放安全管理规定.lean#L85) · [7](三亚市烟花爆竹燃放安全管理规定.lean#L100) · [8](三亚市烟花爆竹燃放安全管理规定.lean#L115) · [9](三亚市烟花爆竹燃放安全管理规定.lean#L136) · [第 10 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 11 条 · 罚款区间](条文补录001.lean#L541) · [第 12 条 · 罚款区间](数值规则.lean#L106) · [第 13 条 · 罚款区间](条文补录001.lean#L554) · [14](三亚市烟花爆竹燃放安全管理规定.lean#L152) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 17 条 · 办理管理主体](条文补录2201.lean#L90) · [第 18 条 · 何时开始施行](条文补录001.lean#L567) |
| [三亚市爱国卫生管理办法](原文/三亚市爱国卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10) | 50 | [1](三亚市爱国卫生管理办法.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L221) · [3](三亚市爱国卫生管理办法.lean#L26) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 明示途径核对](条文补录2701.lean#L25) · [第 7 条 · 阶段义务](条文补录501.lean#L80) · [8](三亚市爱国卫生管理办法.lean#L43) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 10 条 · 办理管理主体](条文补录2201.lean#L103) · [第 11 条 · 分项义务](条文补录301.lean#L237) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 13 条 · 义务](行为规范001.lean#L234) · [第 14 条 · 义务](行为规范001.lean#L238) · [第 15 条 · 并列三项任务](条文补录1101.lean#L130) · [第 16 条 · 并列三项任务](条文补录1101.lean#L143) · [17](三亚市爱国卫生管理办法.lean#L57) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [19](三亚市爱国卫生管理办法.lean#L75) · [第 20 条 · 并列两项任务](条文补录1101.lean#L156) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 23 条 · 并列五项任务](条文补录1101.lean#L169) · [第 24 条 · 数量下限](条文补录101.lean#L149) · [25](三亚市爱国卫生管理办法.lean#L90) · [第 26 条 · 义务](行为规范001.lean#L242) · [27](三亚市爱国卫生管理办法.lean#L105) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 30 条 · 禁止行为](条文补录001.lean#L580) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 35 条 · 并列三项任务](条文补录1101.lean#L182) · [第 36 条 · 及时办理](条文补录1201.lean#L143) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 38 条 · 阶段义务](条文补录501.lean#L93) · [第 39 条 · 罚款区间](条文补录001.lean#L600) · [第 40 条 · 罚款区间](数值规则.lean#L119) · [第 41 条 · 罚款区间](条文补录001.lean#L613) · [42](三亚市爱国卫生管理办法.lean#L123) · [第 43 条 · 罚款区间](条文补录001.lean#L626) · [第 44 条 · 罚款区间](条文补录001.lean#L640) · [第 45 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L117) · [48](三亚市爱国卫生管理办法.lean#L137) · [第 49 条 · 办理管理主体](条文补录2201.lean#L116) · [50](三亚市爱国卫生管理办法.lean#L151) |
| [三亚市白鹭公园保护管理规定](原文/三亚市白鹭公园保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11) | 31 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](三亚市白鹭公园保护管理规定.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L191) · [第 5 条 · 义务](行为规范001.lean#L268) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 7 条 · 工作日数余量](条文补录001.lean#L740) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 9 条 · 禁止](行为规范001.lean#L272) · [第 10 条 · 禁止](行为规范001.lean#L276) · [第 11 条 · 义务](行为规范001.lean#L280) · [12](三亚市白鹭公园保护管理规定.lean#L27) · [第 13 条 · 规划方案核对](条文补录1401.lean#L78) · [第 14 条 · 义务](行为规范001.lean#L284) · [第 15 条 · 及时办理](条文补录1201.lean#L182) · [第 16 条 · 制定文件](条文补录1601.lean#L129) · [17](三亚市白鹭公园保护管理规定.lean#L40) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 19 条 · 分项禁止](条文补录301.lean#L309) · [第 20 条 · 罚款区间](条文补录001.lean#L754) · [第 21 条 · 同版引条前件](条文补录10201.lean#L66) · [第 22 条 · 罚款区间](数值规则.lean#L146) · [第 23 条 · 条件许可行为](条文补录901.lean#L64) · [第 24 条 · 罚款区间](条文补录001.lean#L767) · [第 25 条 · 罚款区间](条文补录001.lean#L780) · [第 26 条 · 罚款区间](条文补录001.lean#L793) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 28 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 30 条 · 办理管理主体](条文补录2201.lean#L129) · [第 31 条 · 何时开始施行](条文补录14201.lean#L42) |
| [三亚市餐饮业油烟污染防治办法](原文/三亚市餐饮业油烟污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L412) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 清单义务适用](条文补录2001.lean#L83) · [第 6 条 · 职责分工事项](条文补录801.lean#L221) · [第 7 条 · 义务](行为规范001.lean#L310) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 9 条 · 规定要求核对](条文补录1401.lean#L91) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L275) · [第 12 条 · 义务](行为规范001.lean#L314) · [第 13 条 · 义务与禁止](条文补录601.lean#L235) · [第 14 条 · 义务](行为规范001.lean#L318) · [15](三亚市餐饮业油烟污染防治办法.lean#L11) · [第 16 条 · 义务与禁止](条文补录601.lean#L248) · [第 17 条 · 可选办理方式](条文补录3101.lean#L110) · [第 18 条 · 并列行为核对](条文补录2301.lean#L40) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 20 条 · 条件义务](条文补录401.lean#L288) · [第 21 条 · 并列两项任务](条文补录1101.lean#L234) · [第 22 条 · 罚款区间](数值规则.lean#L172) · [第 23 条 · 罚款上限](条文补录101.lean#L195) · [第 24 条 · 罚款区间](条文补录001.lean#L912) · [第 25 条 · 罚款上限](条文补录101.lean#L206) · [第 26 条 · 罚款区间](条文补录001.lean#L925) · [第 27 条 · 责令事项及前提核对](条文补录13701.lean#L101) · [第 28 条 · 处理依据转引核对](条文补录13701.lean#L119) · [第 29 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 30 条 · 处理依据转引核对](条文补录13701.lean#L137) · [第 31 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 32 条 · 办理管理主体](条文补录2201.lean#L168) · [第 33 条 · 何时开始施行](条文补录001.lean#L938) |
| [三沙市人民代表大会常务委员会议事规则](原文/三沙市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 6 条 · 办理程度核对](条文补录2501.lean#L52) · [第 7 条 · 可选议事与提交程序](条文补录3101.lean#L124) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [10](三沙市人民代表大会常务委员会议事规则.lean#L11) · [第 11 条 · 过半数](条文补录101.lean#L217) · [第 12 条 · 义务](行为规范001.lean#L12) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 16 条 · 条件义务](条文补录401.lean#L301) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 18 条 · 制定编制主体](条文补录2201.lean#L181) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L152) · [第 21 条 · 条件义务](条文补录401.lean#L314) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 23 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 24 条 · 可选行为记录](条文补录9901.lean#L12) · [第 25 条 · 按项核对审议与决定事项](条文补录9301.lean#L63) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L166) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 28 条 · 并列行为核对](条文补录2301.lean#L54) · [第 29 条 · 报告报送要求](条文补录2401.lean#L11) · [第 30 条 · 可选行为记录](条文补录9901.lean#L31) · [第 31 条 · 书面可选程序核对](条文补录5801.lean#L10) · [第 32 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 33 条 · 条件义务](条文补录401.lean#L327) · [第 34 条 · 条件许可行为](条文补录901.lean#L77) · [第 35 条 · 撤回后终止审议或质询](条文补录18601.lean#L26) · [第 36 条 · 代表发言表决范围](条文补录18601.lean#L44) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [38](三沙市人民代表大会常务委员会议事规则.lean#L25) · [第 39 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 40 条 · 过半数](条文补录101.lean#L231) · [第 41 条 · 公告发布主体](条文补录2201.lean#L194) · [第 42 条 · 何时开始施行](条文补录14201.lean#L70) |
| [三亚市扬尘污染防治办法](原文/三亚市扬尘污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L67) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 8 条 · 清单义务适用](条文补录2001.lean#L13) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 10 条 · 数量下限](条文补录101.lean#L82) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 12 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 13 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 15 条 · 清单义务适用](条文补录2001.lean#L27) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 17 条 · 分句条件义务](条文补录601.lean#L144) · [第 18 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 19 条 · 制定文件](条文补录1601.lean#L51) · [第 20 条 · 义务](行为规范001.lean#L158) · [第 21 条 · 义务](行为规范001.lean#L162) · [第 22 条 · 职责分工事项](条文补录801.lean#L101) · [第 23 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 24 条 · 条件义务](条文补录401.lean#L119) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 26 条 · 罚款区间](条文补录001.lean#L265) · [第 27 条 · 罚款区间](条文补录001.lean#L278) · [第 28 条 · 罚款区间](条文补录001.lean#L291) · [第 29 条 · 罚款区间](条文补录001.lean#L304) · [第 30 条 · 罚款区间](条文补录001.lean#L317) · [第 31 条 · 罚款区间](数值规则.lean#L63) · [第 32 条 · 罚款区间](条文补录001.lean#L331) · [第 33 条 · 罚款区间](条文补录001.lean#L344) · [第 34 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 36 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 37 条 · 办理管理主体](条文补录2201.lean#L51) · [第 38 条 · 何时开始施行](条文补录001.lean#L357) |
| [三亚市河道管理条例](原文/三亚市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L160) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 11 条 · 并列义务](条文补录401.lean#L197) · [第 12 条 · 条件义务](条文补录401.lean#L210) · [第 13 条 · 会同办理](条文补录1201.lean#L117) · [第 14 条 · 列举情形之一](条文补录301.lean#L179) · [第 15 条 · 并列三项任务](条文补录1101.lean#L104) · [第 16 条 · 条件义务](条文补录401.lean#L223) · [第 17 条 · 义务](行为规范001.lean#L219) · [第 18 条 · 周期办理](条文补录1201.lean#L130) · [第 19 条 · 义务](行为规范001.lean#L223) · [第 20 条 · 义务](行为规范001.lean#L227) · [第 21 条 · 转引依据与办理记录](条文补录14801.lean#L10) · [第 22 条 · 规划方案核对](条文补录1401.lean#L65) · [第 23 条 · 明确事项核对](条文补录3001.lean#L51) · [第 24 条 · 分项禁止](条文补录301.lean#L200) · [第 25 条 · 并列两项任务](条文补录1101.lean#L117) · [第 26 条 · 并列义务](条文补录401.lean#L236) · [第 27 条 · 罚款区间](数值规则.lean#L91) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 30 条 · 何时开始施行](条文补录14201.lean#L28) |
| [三亚市电梯安全管理规定](原文/三亚市电梯安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 加强工作](条文补录1701.lean#L64) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 义务](行为规范001.lean#L249) · [第 6 条 · 并列两项任务](条文补录1101.lean#L195) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 8 条 · 义务](行为规范001.lean#L253) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 10 条 · 鼓励事项](条文补录1501.lean#L54) · [第 11 条 · 并列两项任务](条文补录1101.lean#L208) · [第 12 条 · 两项禁止](条文补录601.lean#L196) · [第 13 条 · 日数余量](条文补录001.lean#L657) · [第 14 条 · 并列两项任务](条文补录1101.lean#L221) · [第 15 条 · 主体许可行为](条文补录901.lean#L51) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 17 条 · 数量下限](条文补录101.lean#L161) · [第 18 条 · 分项义务](条文补录301.lean#L262) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 20 条 · 分项禁止](条文补录301.lean#L282) · [第 21 条 · 期限余量](数值规则.lean#L132) · [第 22 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 23 条 · 日数余量](条文补录001.lean#L676) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 26 条 · 并列义务](条文补录401.lean#L249) · [第 27 条 · 立即办理](条文补录1201.lean#L169) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 29 条 · 义务](行为规范001.lean#L257) · [第 30 条 · 义务](行为规范001.lean#L261) · [第 31 条 · 罚款区间](条文补录001.lean#L692) · [第 32 条 · 罚款区间](条文补录001.lean#L707) · [第 33 条 · 罚款上限](条文补录101.lean#L184) · [第 34 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 37 条 · 何时开始施行](条文补录001.lean#L727) |
| [三亚市餐厨垃圾管理规定](原文/三亚市餐厨垃圾管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b1e7932018b2373d36f141c) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L337) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 义务](行为规范001.lean#L291) · [第 7 条 · 并列行为核对](条文补录2301.lean#L12) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 9 条 · 并列公开核对](条文补录2301.lean#L26) · [第 10 条 · 清单义务适用](条文补录2001.lean#L69) · [第 11 条 · 办理管理主体](条文补录2201.lean#L142) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 13 条 · 分项义务](条文补录301.lean#L353) · [第 14 条 · 分项义务](条文补录301.lean#L374) · [第 15 条 · 分项义务](条文补录301.lean#L392) · [第 16 条 · 禁止行为](条文补录001.lean#L812) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 18 条 · 任一情形](条文补录001.lean#L832) · [第 19 条 · 义务](行为规范001.lean#L295) · [第 20 条 · 义务与禁止](条文补录601.lean#L222) · [第 21 条 · 义务](行为规范001.lean#L299) · [第 22 条 · 义务](行为规范001.lean#L303) · [第 23 条 · 条件义务](条文补录401.lean#L262) · [第 24 条 · 罚款区间](条文补录001.lean#L852) · [第 25 条 · 罚款区间](条文补录001.lean#L865) · [第 26 条 · 罚款区间](条文补录001.lean#L880) · [第 27 条 · 责令事项核对](条文补录2601.lean#L12) · [第 28 条 · 罚款区间](条文补录001.lean#L895) · [第 29 条 · 罚款区间](数值规则.lean#L159) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 31 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 32 条 · 办理管理主体](条文补录2201.lean#L155) · [第 33 条 · 何时开始施行](条文补录14201.lean#L56) |
| [三亚市三亚河保护管理规定](原文/三亚市三亚河保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e3404aa017e43e984c21571) | 待核 | [原文第 80 行](原文/三亚市三亚河保护管理规定.md?plain=1#L80) · [节选 · 行为要求](条文节选.lean#L8) |
| [三亚市山体保护条例](原文/三亚市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e3404aa017e43ef73081581) | 待核 | [原文第 37 行](原文/三亚市山体保护条例.md?plain=1#L37) · [节选 · 适用范围](条文节选.lean#L33) |
