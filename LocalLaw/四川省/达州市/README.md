# 达州市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 616 / 616 个可计条号，其中 601 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [达州市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79)

按索引 2025-04-03 公布版本，2025-04-03 施行。

> 第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 50 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](达州市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [达州市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7)

索引公布日 2023-07-26，施行日 2023-09-01。

> 第五条　发挥党建引领作用，建立健全以基层党组织为核心，村（居）民委员会、市场开办者、市场经营者等共同参与的协调运行机制，形成农贸市场治理合力。

[第 5 条 · 农贸市场协调运行机制 · 查看 Lean 形式化](达州市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场协调运行机制。基层党组织为核心，村（居）民委员会与开办者、经营者共同参与。 -/
def marketCoordination (partyCore committee organizer operator : Bool) : Bool :=
  partyCore && committee && organizer && operator
theorem coordination_without_committee (p o r : Bool) :
    marketCoordination p false o r = false := by
  cases p <;> rfl
example : marketCoordination true true true true = true := rfl
example : marketCoordination true false true true = false := rfl
```

</details>

> 第十条　市、县级人民政府编制国土空间规划时应当为农贸市场预留空间，在实施新城区建设和城市更新时，应当将农贸市场作为公共服务设施一并规划建设。

[第 10 条 · 规划建设义务适用环节 · 查看 Lean 形式化](达州市农贸市场管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划建设义务适用环节。编制国土空间规划应预留农贸市场空间，新城区建设与城市更新均应将市场作为公共服务设施一并规划建设。 -/
inductive MarketPlanningStage where
  | territorialPlan | newDistrict | urbanRenewal | other

def marketPlanningDuties : MarketPlanningStage → Bool × Bool
  | .territorialPlan => (true, false)
  | .newDistrict | .urbanRenewal => (false, true)
  | .other => (false, false)
theorem renewal_requires_market_facility :
    (marketPlanningDuties .urbanRenewal).2 = true := rfl
example : marketPlanningDuties .territorialPlan = (true, false) := rfl
example : marketPlanningDuties .other = (false, false) := rfl
```

</details>

### [达州市城市公共汽车客运条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112)

索引公布日 2017-10-12，施行日 2017-11-01。

> 第十五条　城市公共汽车站台（点）遵循同站同名原则统一命名，一般以所在道路、传统地名、公共设施、旅游景点、标志性建筑物或者与人民生活密切相关的其他公共设施的标准名称命名。

[第 15 条 · 同一站台（点）统一命名 · 查看 Lean 形式化](达州市城市公共汽车客运条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同一站台（点）统一命名。同一站台（点）的不同命名记录应使用同一名称。 -/
def sameStopNaming (sameStop : Bool) (first second : String) : Bool :=
  !sameStop || first == second
theorem consistent_stop_names_comply : sameStopNaming true "人民路" "人民路" = true := by decide
example : sameStopNaming false "人民路" "火车站" = true := by decide
example : sameStopNaming true "人民路" "火车站" = false := by decide
```

</details>

> 第二十条　申请特许经营权的企业应有与线路运营规模相适应的车辆（或者车辆购置资金）、设备、设施和运营资金，有与运营业务相适应的驾驶人员、管理人员和其他专业人员，有健全的安全、运营、服务管理等制度。

[第 20 条 · 特许经营申请的车辆资源 · 查看 Lean 形式化](达州市城市公共汽车客运条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特许经营申请的车辆资源。与运营规模相适应的车辆或车辆购置资金可满足该项资源条件。 -/
def franchiseFleetResources (fleetSized purchaseFundSized : Bool) : Bool :=
  fleetSized || purchaseFundSized
theorem fleet_or_purchase_funding_required :
    franchiseFleetResources false false = false := rfl
example : franchiseFleetResources false true = true := rfl
example : franchiseFleetResources false false = false := rfl
```

</details>

> 第三十四条　运营企业是城市公共汽车客运安全生产的责任主体，应当履行下列安全生产职责：
> （一）健全安全生产管理机构，安排安全生产专项资金，制定安全生产规章制度和操作规程，按照规定配备专职安全生产管理人员；
> （二）建立和完善安全生产责任体系，落实全员岗位安全责任制；
> （三）构建安全风险分级管控和隐患排查治理双重预防机制，定期组织安全隐患排查治理，确保运营车辆及附属设备状况良好；
> （四）对从业人员进行安全生产教育、培训和考核，并建档备查；
> （五）配备符合要求的安保人员和相应设备设施，加强安全检查和保卫工作；
> （六）制定城市公共汽车客运安全生产突发事件应急预案，定期组织演练，发生安全生产事故，及时采取应急处置措施，并向事件发生地县级人民政府及其有关主管部门报告，配合有关部门依法调查处理；
> （七）依法应当履行的其他安全生产职责。

[第 34 条 · 从业人员培训档案 · 查看 Lean 形式化](达州市城市公共汽车客运条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从业人员培训档案。企业对从业人员进行教育、培训和考核并建档备查。 -/
def personnelTrainingCompliance (education training assessment archived : Bool) : Bool :=
  education && training && assessment && archived
theorem training_compliance_requires_records (archived : Bool) :
    personnelTrainingCompliance true true true archived = archived := by
  cases archived <;> rfl
example : personnelTrainingCompliance true true true true = true := rfl
example : personnelTrainingCompliance true true true false = false := rfl
```

</details>

> 第三十七条　乘客应当遵守下列规定：
> （一）遵守乘车秩序，在站点区域内文明有序乘车；
> （二）不得携带爆炸性、毒害性、放射性、腐蚀性物质，传染病病原体等危险物品或者国家规定的管制器具乘车；
> （三）不得携带犬、猫等动物乘车，但携带有证明文件并且采取了保护措施的导盲犬除外；
> （四）不得在城市公共汽车客运车辆或者场站内饮酒、吸烟、乞讨、卖艺或者乱扔废弃物等；
> （五）不得损坏车内设备，不得妨碍车辆行驶、停靠等运营秩序，不得实施危及他人安全的行为；
> （六）对运营企业履行安全生产职责予以配合。
> 乘客违反本条前款规定，经劝阻拒不改正的，驾驶员、乘务员有权拒绝为其提供运营服务。影响车辆正常运营的，报告公安机关依法处理。

[第 37 条 · 劝阻后的拒绝运营服务 · 查看 Lean 形式化](达州市城市公共汽车客运条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劝阻后的拒绝运营服务。乘客违反本条前款且经劝阻拒不改正时，驾驶员、乘务员有权拒绝服务。 -/
def mayRefuseRide (violation advised corrected : Bool) : Bool :=
  violation && advised && !corrected
theorem correction_blocks_refusal (violation advised : Bool) :
    mayRefuseRide violation advised true = false := by
  cases violation <;> cases advised <;> rfl
example : mayRefuseRide true true false = true := rfl
example : mayRefuseRide true false false = false := rfl
```

</details>

> 第四十八条　经相关城市人民政府协商开通的毗邻城市间公共汽车客运，参照适用本条例。

[第 48 条 · 毗邻城市间公共汽车客运 · 查看 Lean 形式化](达州市城市公共汽车客运条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 毗邻城市间公共汽车客运。毗邻城市间公共汽车客运经相关城市人民政府协商开通的，参照适用本条例。 -/
def intercityReferenceApplies (neighboringIntercityBus negotiatedOpening : Bool) : Bool :=
  neighboringIntercityBus && negotiatedOpening
theorem agreement_required_for_reference_application (neighboring : Bool) :
    intercityReferenceApplies neighboring false = false := by
  cases neighboring <;> rfl
example : intercityReferenceApplies true true = true := rfl
example : intercityReferenceApplies false true = false := rfl
```

</details>

### [达州市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第三条　市容和环境卫生管理工作实行统一领导、分级负责、属地管理、公众参与、社会监督的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](达州市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。统一领导、分级负责、属地管理、公众参与、社会监督共同构成管理原则 -/
def sanitationPrinciples (leadership gradedResponsibility territorialManagement participation oversight : Bool) : Bool :=
  leadership && gradedResponsibility && territorialManagement && (participation && oversight)
theorem publicParticipationAndOversightRequired (leadership graded territorial participation oversight : Bool)
    (h : sanitationPrinciples leadership graded territorial participation oversight = true) :
    participation = true ∧ oversight = true := by
  cases leadership <;> cases graded <;> cases territorial <;>
    cases participation <;> cases oversight <;> simp_all [sanitationPrinciples]
example : sanitationPrinciples true true true true true = true := by decide
example : sanitationPrinciples true true true false true = false := by decide
```

</details>

> 第二十二条　临街和广场周边的商场、商店、餐馆等经营场所的经营者，不得超出门窗、外墙摆卖物品或者进行其他经营活动，不得向街面或者广场倾倒排放污水。

[第 22 条 · 沿街及广场周边经营 · 查看 Lean 形式化](达州市市容和环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沿街及广场周边经营。受管辖经营者不得出界经营，也不得向街面或广场倾倒排放污水 -/
def storefrontBreach (coveredOperator outsideBoundary wasteWaterToStreetOrSquare : Bool) : Bool :=
  coveredOperator && (outsideBoundary || wasteWaterToStreetOrSquare)
theorem streetWastewaterIndependentlyProhibited (outsideBoundary : Bool) :
    storefrontBreach true outsideBoundary true = true := by
  cases outsideBoundary <;> decide
example : storefrontBreach true false true = true := by decide
example : storefrontBreach true false false = false := by decide
```

</details>

> 第四十条　推进环境空气质量、声环境质量信息化平台建设，在城市建成区人口密集的重点区域加强环境空气质量、声环境质量监测，公布监测数据。

[第 40 条 · 环境质量监测及公开 · 查看 Lean 形式化](达州市市容和环境卫生管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境质量监测及公开。模型覆盖建成区人口密集重点区域的空气和声环境监测及结果公开 -/
def priorityAreaMonitoringMet (priorityArea airMonitored soundMonitored published : Bool) : Bool :=
  !priorityArea || (airMonitored && soundMonitored && published)
theorem publicationRequiredInPriorityArea (airMonitored soundMonitored : Bool) :
    priorityAreaMonitoringMet true airMonitored soundMonitored false = false := by
  cases airMonitored <;> cases soundMonitored <;> decide
example : priorityAreaMonitoringMet true true true true = true := by decide
example : priorityAreaMonitoringMet true true true false = false := by decide
```

</details>

### [达州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1)

索引公布日 2020-08-10，施行日 2020-09-01。

> 第八条　倡导下列文明行为：
> （一）参与志愿服务和扶贫济困、敬老、助残、助学、赈灾、无偿献血、捐献造血干细胞等公益活动。
> （二）实施与自身能力相符的见义勇为行为。
> （三）热爱劳动，尊重劳动，尊崇职业道德，弘扬工匠精神。
> （四）遵循诚实守信原则，秉持诚实，恪守承诺。
> （五）开展家庭、家教、家风建设，促进家人、亲友、邻里团结友爱和睦。
> （六）践行简约适度、绿色生活方式，文明就餐，实行分餐制，使用公勺公筷，适量点餐，践行"光盘行动"，低碳出行，节约能源，循环利用。

[第 8 条 · 志愿服务及诚信倡导 · 查看 Lean 形式化](达州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务及诚信倡导。参与志愿服务、秉持诚实和恪守承诺属于倡导事项。 -/
def supportedCivicConduct (volunteers honest keepsPromises : Bool) : Bool :=
  volunteers || (honest && keepsPromises)
theorem honesty_independent_of_volunteering (volunteers : Bool) :
    supportedCivicConduct volunteers true true = true := by
  cases volunteers <;> rfl
example : supportedCivicConduct true false false = true := rfl
example : supportedCivicConduct false true false = false := rfl
```

</details>

> 第十一条　公民应当自觉遵守下列公共交通行为规范：
> （一）乘坐公共交通工具排队有序上下，主动为老、弱、病、残、孕或者携婴幼儿的乘客让座。
> （二）穿越道路时走人行横道，不闯红灯，不跨越道路隔离设施。
> （三）爱护公共交通工具和设施，不干扰驾驶员安全驾驶。
> （四）文明驾驶车辆，不随意变道，通过路口减速行驶，经过人行横道礼让行人；驾驶摩托车、非机动车靠道路右侧行驶，在路口遵照交通信号指示通行。
> （五）主动避让执行紧急任务的警车、救护车、消防车、工程救险车等特种车辆。
> （六）有序停放车辆，不妨碍其他车辆和行人正常通行。
> （七）法律、法规的其他规定。

[第 11 条 · 穿越道路规范 · 查看 Lean 形式化](达州市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 穿越道路规范。穿越道路应走人行横道，不闯红灯，不跨越道路隔离设施。 -/
def crossingComplies (crosswalk redLight crossesBarrier : Bool) : Bool :=
  crosswalk && !redLight && !crossesBarrier
theorem red_light_defeats_crossing_compliance (crosswalk barrier : Bool) :
    crossingComplies crosswalk true barrier = false := by
  cases crosswalk <;> rfl
example : crossingComplies true false false = true := rfl
example : crossingComplies true false true = false := rfl
```

</details>

> 第十二条　公民应当自觉遵守下列乡风文明行为规范：
> （一）勤劳致富，发展生态农业，保护绿水青山。
> （二）遵守村规民约，杜绝黄赌毒，破除大操大办、人情攀比、封建迷信、厚葬薄养等陈规陋习。
> （三）增强卫生意识，整治居住环境，规范畜禽养殖，防治传染性疾病。
> （四）法律、法规的其他规定。

[第 12 条 · 乡风文明第一项 · 查看 Lean 形式化](达州市文明行为促进条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡风文明第一项。该项包括勤劳致富、发展生态农业与保护绿水青山。 -/
def firstRuralClause (diligence ecologicalFarming environmentalProtection : Bool) : Bool :=
  diligence && ecologicalFarming && environmentalProtection
theorem rural_clause_requires_ecological_farming (diligence protection : Bool) :
    firstRuralClause diligence false protection = false := by
  cases diligence <;> rfl
example : firstRuralClause true true true = true := rfl
example : firstRuralClause true true false = false := rfl
```

</details>

### [达州市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46)

索引公布日 2024-12-11，施行日 2025-01-01。

> 第十六条　业主委员会是业主大会的执行机构，由业主大会选举产生，五人至十五人单数组成，每届任期三年至五年，具体人数和任期由业主大会决定。业主委员会成员出现空缺时，设有候补委员的，由候补委员依次递补。

[第 16 条 · 业主委员会组成与任期 · 查看 Lean 形式化](达州市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主委员会组成与任期。委员人数五人至十五人且为单数，任期三年至五年。 -/
def committeeSizeAndTerm (members years : Nat) : Bool :=
  decide (5 ≤ members ∧ members ≤ 15 ∧ members % 2 = 1 ∧ 3 ≤ years ∧ years ≤ 5)
theorem committee_accepts_five_members_five_years :
    committeeSizeAndTerm 5 5 = true := by decide
example : committeeSizeAndTerm 15 3 = true := by decide
example : committeeSizeAndTerm 6 3 = false := by decide
example : committeeSizeAndTerm 15 6 = false := by decide
```

</details>

> 第二十一条　除法律法规规定的公示事项外，业主委员会应当及时在物业服务区域显著位置和通过互联网方式公示业主委员会的履职情况，并将相关资料存档。
> 业主可以查阅业主大会会议和业主委员会履职相关资料，并有权就公示内容及相关物业服务事项向业主委员会提出询问，业主委员会应当及时予以答复。

[第 21 条 · 履职公示及归档 · 查看 Lean 形式化](达州市物业管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履职公示及归档。及时在物业服务区域显著位置并通过互联网公示履职情况，相关资料存档。 -/
def dutyDisclosureCompliance (timely prominent online archived : Bool) : Bool :=
  timely && prominent && online && archived
theorem offline_only_is_insufficient (timely archived : Bool) :
    dutyDisclosureCompliance timely true false archived = false := by
  cases timely <;> rfl
example : dutyDisclosureCompliance true true true true = true := rfl
example : dutyDisclosureCompliance true true true false = false := rfl
```

</details>

### [达州市红色文化遗存保护利用条例](https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08)

索引公布日 2021-09-30，施行日 2021-11-01。

> 第三条　本条例所称红色文化遗存，是指新民主主义革命时期以来中国共产党团结带领各族人民进行的重要历史活动的遗址、遗迹和实物。主要包括：
> （一）重要机构、重要会议的旧址和代表性实物；
> （二）与重要事件和重大战斗有关的遗址、遗迹和代表性实物；
> （三）重要人物的故居、旧居、活动地、墓地及其遗物；
> （四）具有重要影响的烈士事迹发生地、故居、旧居、活动地、墓地及其遗物；
> （五）反映革命历史、革命精神的石刻标语、墨书、手稿、口述以及其他重要文献资料和代表性实物；
> （六）其他与红色文化相关的具有代表性的遗址、遗迹和实物。

[第 3 条 · 红色文化遗存范围 · 查看 Lean 形式化](达州市红色文化遗存保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色文化遗存范围。以历史时期、历史活动联系及遗存形式为基本识别条件 -/
inductive HeritageForm where
  | site | trace | object

def redHeritageInScope (withinHistoricalPeriod linkedToCoveredActivity : Bool)
    (_form : HeritageForm) : Bool :=
  withinHistoricalPeriod && linkedToCoveredActivity
theorem historicalActivityLinkRequired (withinHistoricalPeriod : Bool) (form : HeritageForm) :
    redHeritageInScope withinHistoricalPeriod false form = false := by
  cases withinHistoricalPeriod <;> rfl
example : redHeritageInScope true true .trace = true := by decide
example : redHeritageInScope true false .site = false := by decide
```

</details>

> 第十七条　在不可移动红色文化遗存的保护范围内，禁止下列行为：
> （一）擅自进行工程建设或者爆破、钻探、挖掘等作业；
> （二）采矿、采石、开荒、挖砂、砍伐、取土等破坏地形地貌的活动；
> （三）建坟、建窑；
> （四）生产、储存或者使用易燃、易爆、易腐蚀物品；
> （五）其他危害、破坏遗存的行为。
> 因特殊情况需要在不可移动红色文化遗存保护范围内进行工程建设或者爆破、钻探、挖掘等作业的，应当依法履行报批手续或者征求有关部门意见，并不得破坏红色文化遗存的历史风貌。

[第 17 条 · 不可移动遗存保护范围 · 查看 Lean 形式化](达州市红色文化遗存保护利用条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不可移动遗存保护范围。模型覆盖保护范围内禁止建坟、建窑两项 -/
def tombOrKilnProhibited (withinProtectedArea buildsTomb buildsKiln : Bool) : Bool :=
  withinProtectedArea && (buildsTomb || buildsKiln)
theorem tombConstructionProhibitedInHeritageArea (buildsKiln : Bool) :
    tombOrKilnProhibited true true buildsKiln = true := by rfl
example : tombOrKilnProhibited true false true = true := by decide
example : tombOrKilnProhibited false true true = false := by decide
```

</details>

### [达州市莲花湖湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第一条　为了加强莲花湖湿地保护，维护湿地生态功能和生物多样性，满足人民群众休闲休憩和科普教育需求，促进人与自然协调发展，根据有关法律、法规的规定，结合莲花湖实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](达州市莲花湖湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。休闲休憩与科普教育均纳入公众需求目标 -/
def wetlandPublicPurpose (recreation education : Bool) : Bool := recreation && education
theorem wetlandPublicPurposeIncludesEducation (recreation education : Bool)
    (h : wetlandPublicPurpose recreation education = true) : education = true := by
  cases recreation <;> cases education <;> simp_all [wetlandPublicPurpose]
example : wetlandPublicPurpose true true = true := by decide
example : wetlandPublicPurpose true false = false := by decide
```

</details>

> 第十四条　开发利用莲花湖湿地资源，不得超出湿地资源环境承载力，并兼顾防洪、抗旱等功能需要。

[第 14 条 · 资源开发利用 · 查看 Lean 形式化](达州市莲花湖湿地保护条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资源开发利用。开发利用不得超出承载力，并应兼顾防洪抗旱 -/
def resourceUseMeetsLimits (load capacity : Nat) (floodAndDrought : Bool) : Bool :=
  decide (load ≤ capacity) && floodAndDrought
theorem useAboveCapacityFails (load capacity : Nat) (floodAndDrought : Bool)
    (h : capacity < load) : resourceUseMeetsLimits load capacity floodAndDrought = false := by
  simp [resourceUseMeetsLimits, Nat.not_le_of_lt h]
example : resourceUseMeetsLimits 10 10 true = true := by decide
example : resourceUseMeetsLimits 11 10 true = false := by decide
```

</details>

> 第十六条　核心保护区内只能修建与湿地保护和利用配套的功能性设施和景观设施，且符合相关法律、法规的规定。

[第 16 条 · 核心保护区设施 · 查看 Lean 形式化](达州市莲花湖湿地保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护区设施。模型检验设施是否属于功能性或景观设施、是否配套及合法 -/
def coreFacilityAllowed (functional landscape supporting lawful : Bool) : Bool :=
  (functional || landscape) && supporting && lawful
theorem unrelatedFacilityFails (functional landscape lawful : Bool) :
    coreFacilityAllowed functional landscape false lawful = false := by
  cases functional <;> cases landscape <;> cases lawful <;> decide
example : coreFacilityAllowed false true true true = true := by decide
example : coreFacilityAllowed true false false true = false := by decide
```

</details>

> 第二十三条　达州市人民政府公安机关可以根据保护范围内的具体情况，对车辆采取疏导、限制通行、禁止通行措施。

[第 23 条 · 保护范围内车辆交通 · 查看 Lean 形式化](达州市莲花湖湿地保护条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内车辆交通。市政府公安机关可根据具体情况采取条文所列车辆通行措施 -/
inductive VehicleMeasure where
  | diversion | restrictedPassage | prohibitedPassage

def trafficMeasureInScope (cityPublicSecurity withinArea circumstancesSupport : Bool)
    (_measure : VehicleMeasure) : Bool :=
  cityPublicSecurity && withinArea && circumstancesSupport
theorem trafficAuthorityRequired (withinArea circumstancesSupport : Bool) (measure : VehicleMeasure) :
    trafficMeasureInScope false withinArea circumstancesSupport measure = false := by
  rfl
example : trafficMeasureInScope true true true .diversion = true := by decide
example : trafficMeasureInScope false true true .restrictedPassage = false := by decide
```

</details>

> 第二十四条　保护范围内从事经营、服务的单位和个人应当依法文明经营，不得擅自搭建经营设施、摆摊设点，不得擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物，排放废水废气。

[第 24 条 · 经营服务管理 · 查看 Lean 形式化](达州市莲花湖湿地保护条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营服务管理。保护范围内经营服务不得擅自搭建设施或摆摊设点 -/
def businessSetupProhibited (withinArea commercialActivity unauthorizedFacility unauthorizedStall : Bool) : Bool :=
  withinArea && commercialActivity && (unauthorizedFacility || unauthorizedStall)
theorem unauthorizedStallProhibited (unauthorizedFacility : Bool) :
    businessSetupProhibited true true unauthorizedFacility true = true := by
  cases unauthorizedFacility <;> decide
example : businessSetupProhibited true true false true = true := by decide
example : businessSetupProhibited true true false false = false := by decide
```

</details>

### [达州市野生药用植物保护与利用条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603)

索引公布日 2025-10-10，施行日 2025-12-01。

> 第一条　为了保护和合理利用野生药用植物，促进中医药产业高质量发展，根据《中华人民共和国中医药法》、国务院《中华人民共和国野生植物保护条例》、国务院《野生药材资源保护管理条例》、《四川省野生植物保护条例》等有关法律法规，结合达州市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](达州市野生药用植物保护与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。保护和合理利用并列，并促进中医药产业高质量发展 -/
def plantPolicyPurposes (protection reasonableUse industryQuality : Bool) : Bool :=
  protection && reasonableUse && industryQuality
theorem plantProtectionPurposeRequired (reasonableUse industryQuality : Bool) :
    plantPolicyPurposes false reasonableUse industryQuality = false := by rfl
example : plantPolicyPurposes true true true = true := by decide
example : plantPolicyPurposes false true true = false := by decide
```

</details>

> 第二条　在达州市行政区域内从事野生药用植物保护和利用活动，适用本条例。

[第 2 条 · 地域与活动范围 · 查看 Lean 形式化](达州市野生药用植物保护与利用条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与活动范围。在本市从事保护或利用活动纳入条例范围 -/
def plantOrdinanceApplies (withinDazhou protection useActivity : Bool) : Bool :=
  withinDazhou && (protection || useActivity)
theorem localProtectionInScope (useActivity : Bool) :
    plantOrdinanceApplies true true useActivity = true := by rfl
example : plantOrdinanceApplies true false true = true := by decide
example : plantOrdinanceApplies false true true = false := by decide
```

</details>

> 第三条　本条例所称野生药用植物，包括在原生地天然生长和经人工培育后自然生长的药用植物。

[第 3 条 · 法定对象定义 · 查看 Lean 形式化](达州市野生药用植物保护与利用条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定对象定义。药用植物的生长状态须属于原生地天然生长或人工培育后自然生长 -/
def statutoryWildMedicinalPlant (medicinal nativeNatural naturalAfterCultivation : Bool) : Bool :=
  medicinal && (nativeNatural || naturalAfterCultivation)
theorem nonMedicinalPlantExcluded (nativeNatural naturalAfterCultivation : Bool) :
    statutoryWildMedicinalPlant false nativeNatural naturalAfterCultivation = false := by rfl
example : statutoryWildMedicinalPlant true false true = true := by decide
example : statutoryWildMedicinalPlant false true false = false := by decide
```

</details>

> 第十条　市、县（市、区）人民政府中医药、住房城乡建设、农业农村、林业等主管部门应当对野生药用植物资源实行动态监测，建立资源保护预警机制，按照国家有关规定，将野生药用植物资源纳入中药资源数据库，加强数据互通共享。

[第 10 条 · 主管部门资源管理 · 查看 Lean 形式化](达州市野生药用植物保护与利用条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门资源管理。监测、预警、按国家规定纳入数据库和数据共享为并列事项 -/
def plantResourceAdministration (monitoring warning databaseInclusion dataSharing : Bool) : Bool :=
  monitoring && warning && databaseInclusion && dataSharing
theorem warningMechanismRequired (monitoring databaseInclusion dataSharing : Bool) :
    plantResourceAdministration monitoring false databaseInclusion dataSharing = false := by
  cases monitoring <;> rfl
example : plantResourceAdministration true true true true = true := by decide
example : plantResourceAdministration true false true true = false := by decide
```

</details>

> 第十二条　市、县（市、区）人民政府应当根据需要建立野生药用植物保护种类种质资源库或者种质资源收集圃。

[第 12 条 · 地方政府职责 · 查看 Lean 形式化](达州市野生药用植物保护与利用条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府职责。存在建立需求时，应有种质资源库或收集圃 -/
def resourceFacilityDutyMet (needed repository collectionGarden : Bool) : Bool :=
  !needed || repository || collectionGarden
theorem necessaryResourceFacilityMissing :
    resourceFacilityDutyMet true false false = false := by decide
example : resourceFacilityDutyMet true false true = true := by decide
example : resourceFacilityDutyMet true false false = false := by decide
```

</details>

> 第十九条　鼓励设立野生药用植物良种繁育基地、野生药用植物种植基地，市、县（市、区）人民政府中医药主管部门应当加强对基地的监督管理，支持基地开展产地保护和种质资源的选育及保护工作，指导基地建立中药材质量追溯档案，记录种子、菌种、种苗或者其他繁殖材料的来源、生产技术、田间管理和采收加工过程等。

[第 19 条 · 基地行政监督 · 查看 Lean 形式化](达州市野生药用植物保护与利用条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基地行政监督。模型覆盖中医药主管部门的监督与追溯档案指导两项职责 -/
def baseGovernanceDutiesMet (supervision traceabilityGuidance : Bool) : Bool :=
  supervision && traceabilityGuidance
theorem baseSupervisionRequired (traceabilityGuidance : Bool) :
    baseGovernanceDutiesMet false traceabilityGuidance = false := by rfl
example : baseGovernanceDutiesMet true true = true := by decide
example : baseGovernanceDutiesMet false true = false := by decide
```

</details>

> 第二十二条　支持人工培育野生药用植物全产业链发展，引导和支持乌梅、天麻、淫羊藿等道地中药材大品种和萼贝等特色品种产业化开发。
> 鼓励各县（市、区）人民政府根据当地实际确定重点支持发展的中药材品种。

[第 22 条 · 县级政府产业扶持 · 查看 Lean 形式化](达州市野生药用植物保护与利用条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级政府产业扶持。鼓励县级政府按当地实际确定重点扶持的药材品种 -/
def encouragedPrioritySelection (countyGovernment basedOnLocalConditions selectedPriorities : Bool) : Bool :=
  countyGovernment && basedOnLocalConditions && selectedPriorities
theorem prioritySelectionMustReflectLocalConditions (countyGovernment selectedPriorities : Bool) :
    encouragedPrioritySelection countyGovernment false selectedPriorities = false := by
  cases countyGovernment <;> rfl
example : encouragedPrioritySelection true true true = true := by decide
example : encouragedPrioritySelection true false true = false := by decide
```

</details>

> 第二十三条　支持引进培育中药材精深加工企业，鼓励企业建立中药材集中加工点，地方政府和相关部门可以根据实际需要规划建立中药材集中加工区。
> 支持建立区域中药材交易市场或者仓储物流中心。

[第 23 条 · 集中加工区规划 · 查看 Lean 形式化](达州市野生药用植物保护与利用条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中加工区规划。地方政府和相关部门可根据实际需要规划建立集中加工区 -/
def processingZonePlanningInScope (localGovernmentOrDepartment actualNeed : Bool) : Bool :=
  localGovernmentOrDepartment && actualNeed
theorem processingZoneNeedsLocalNeed (localGovernmentOrDepartment : Bool) :
    processingZonePlanningInScope localGovernmentOrDepartment false = false := by
  cases localGovernmentOrDepartment <;> rfl
example : processingZonePlanningInScope true true = true := by decide
example : processingZonePlanningInScope true false = false := by decide
```

</details>

### [达州市集中式饮用水水源保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第四十条　负有监督管理责任的部门、单位及其工作人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，由有权机关依法给予处理。

[第 40 条 · 负有监督管理责任的部门、单位及其工作人员的行政责任 · 查看 Lean 形式化](达州市集中式饮用水水源保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 负有监督管理责任的部门、单位及其工作人员的行政责任。监督管理主体发生滥用职权、玩忽职守或者徇私舞弊时，对直接负责的主管人员和其他直接责任人员，由有权机关依法给予处理。 -/
def applies (hasSupervisoryDuty abuseOfPower neglectOfDuty favoritism
    directlyResponsibleSupervisor otherDirectlyResponsiblePerson : Bool) : Bool :=
  hasSupervisoryDuty && (abuseOfPower || neglectOfDuty || favoritism) &&
    (directlyResponsibleSupervisor || otherDirectlyResponsiblePerson)

theorem applies_iff_duty_misconduct_and_direct_responsibility
    (duty abuse neglect favoritism supervisor other : Bool) :
    applies duty abuse neglect favoritism supervisor other = true ↔
      duty = true ∧ (abuse = true ∨ neglect = true ∨ favoritism = true) ∧
        (supervisor = true ∨ other = true) := by
  simp [applies, Bool.and_eq_true, Bool.or_eq_true, and_assoc, or_assoc]

example : applies true false true false true false = true := by decide
example : applies true false false true false true = true := by decide
example : applies true true false false false false = false := by decide
example : applies false true false false true false = false := by decide
```

</details>

### [达州市违法建设治理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7)

索引公布日 2026-09-29。

> 第四十条　本条例自2026年12月1日起施行。

[第 40 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [达州市人民代表大会及其常务委员会立法条例](原文/达州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 主体许可行为](条文补录901.lean#L12) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 13 条 · 分句条件义务](条文补录601.lean#L14) · [第 14 条 · 主体许可行为](条文补录901.lean#L25) · [第 15 条 · 直接负责事项](条文补录801.lean#L11) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 17 条 · 条件义务](条文补录401.lean#L15) · [第 18 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 19 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 20 条 · 并列行为核对](条文补录2301.lean#L12) · [第 21 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 22 条 · 并列行为核对](条文补录2301.lean#L26) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 24 条 · 条件义务](条文补录401.lean#L28) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 26 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 27 条 · 听取职责核对](条文补录2801.lean#L13) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 31 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 33 条 · 过半数](条文补录101.lean#L13) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 35 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 36 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 37 条 · 条件义务](条文补录401.lean#L41) · [第 38 条 · 报告报送要求](条文补录2401.lean#L11) · [第 39 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 40 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 41 条 · 明确事项核对](条文补录3001.lean#L12) · [第 42 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 44 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 46 条 · 条件义务](条文补录401.lean#L54) · [第 47 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 48 条 · 阶段义务](条文补录501.lean#L15) · [第 49 条 · 报告报送要求](条文补录2401.lean#L24) · [50](达州市人民代表大会及其常务委员会立法条例.lean#L13) · [第 51 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 52 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 53 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 54 条 · 可选决策程序](条文补录3101.lean#L54) · [第 55 条 · 可选决策程序](条文补录3101.lean#L68) · [第 56 条 · 可选办理方式](条文补录3101.lean#L82) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 58 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 59 条 · 日数余量](条文补录001.lean#L14) · [第 60 条 · 及时办理](条文补录1201.lean#L13) · [第 61 条 · 条件义务](条文补录401.lean#L67) · [第 62 条 · 主体许可行为](条文补录901.lean#L38) · [第 63 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 64 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 65 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 66 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 67 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 68 条 · 何时开始施行](条文补录14201.lean#L14) |
| [达州市农贸市场管理条例](原文/达州市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [5](达州市农贸市场管理条例.lean#L11) · [第 6 条 · 层级职责核对](条文补录4701.lean#L88) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 8 条 · 鼓励事项](条文补录1501.lean#L26) · [第 9 条 · 层级履行核对](条文补录4701.lean#L103) · [10](达州市农贸市场管理条例.lean#L24) · [第 11 条 · 义务](行为规范001.lean#L49) · [第 12 条 · 义务](行为规范001.lean#L53) · [第 13 条 · 条件禁止](条文补录401.lean#L119) · [第 14 条 · 层级履行核对](条文补录4701.lean#L118) · [第 15 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [第 16 条 · 提前量](条文补录101.lean#L38) · [第 17 条 · 提前量](条文补录101.lean#L50) · [第 18 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 19 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 20 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 21 条 · 分项义务](条文补录301.lean#L37) · [第 22 条 · 分项义务](条文补录301.lean#L64) · [第 23 条 · 规定要求核对](条文补录1401.lean#L26) · [第 24 条 · 制定文件](条文补录1601.lean#L51) · [第 25 条 · 层级履行核对](条文补录4701.lean#L133) · [第 26 条 · 并列两项任务](条文补录1101.lean#L26) · [第 27 条 · 鼓励事项](条文补录1501.lean#L40) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 29 条 · 法律法规转致](条文补录1001.lean#L13) · [第 30 条 · 罚款区间](数值规则.lean#L37) · [第 31 条 · 罚款区间](条文补录001.lean#L128) · [第 32 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 33 条 · 责令事项核对](条文补录2601.lean#L12) · [第 34 条 · 倍数罚款](条文补录101.lean#L61) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 36 条 · 何时开始施行](条文补录001.lean#L141) |
| [达州市城市公共汽车客运条例](原文/达州市城市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 阶段义务](条文补录501.lean#L54) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 8 条 · 并列行为核对](条文补录2301.lean#L54) · [第 9 条 · 普遍禁止](条文补录701.lean#L27) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 11 条 · 分句条件义务](条文补录601.lean#L40) · [第 12 条 · 义务](行为规范001.lean#L83) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 14 条 · 普遍禁止](条文补录701.lean#L40) · [15](达州市城市公共汽车客运条例.lean#L11) · [第 16 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 17 条 · 并列三项任务](条文补录1101.lean#L39) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 19 条 · 所列节点之前的承办核对](条文补录10601.lean#L12) · [20](达州市城市公共汽车客运条例.lean#L22) · [第 21 条 · 条件义务](条文补录401.lean#L145) · [第 22 条 · 层级履行核对](条文补录4701.lean#L148) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 25 条 · 并列四项任务](条文补录1101.lean#L52) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 28 条 · 提前量](条文补录101.lean#L87) · [第 29 条 · 日数余量](条文补录001.lean#L212) · [第 30 条 · 条件许可行为](条文补录901.lean#L64) · [第 31 条 · 义务](行为规范001.lean#L87) · [第 32 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 33 条 · 清单义务适用](条文补录2001.lean#L27) · [34](达州市城市公共汽车客运条例.lean#L34) · [第 35 条 · 分项义务](条文补录301.lean#L194) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [37](达州市城市公共汽车客运条例.lean#L54) · [第 38 条 · 并列行为核对](条文补录2301.lean#L68) · [第 39 条 · 法律法规转致](条文补录1001.lean#L65) · [第 40 条 · 任一情形](条文补录001.lean#L225) · [第 41 条 · 罚款区间](条文补录001.lean#L240) · [第 42 条 · 任一情形](条文补录001.lean#L253) · [第 43 条 · 任一情形](条文补录001.lean#L271) · [第 44 条 · 罚款区间](数值规则.lean#L73) · [第 45 条 · 罚款区间](条文补录001.lean#L288) · [第 46 条 · 罚款区间](条文补录001.lean#L301) · [第 47 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [48](达州市城市公共汽车客运条例.lean#L74) · [第 49 条 · 何时开始施行](条文补录001.lean#L314) |
| [达州市市容和环境卫生管理条例](原文/达州市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [3](达州市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 7 条 · 许可条件与依据](条文补录2101.lean#L38) · [第 8 条 · 并列行为核对](条文补录2301.lean#L82) · [第 9 条 · 并列两项任务](条文补录1101.lean#L65) · [第 10 条 · 层级履行核对](条文补录4701.lean#L193) · [第 11 条 · 加强工作](条文补录1701.lean#L77) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 13 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 14 条 · 标准规范核对](条文补录1401.lean#L78) · [第 15 条 · 并列行为核对](条文补录2301.lean#L96) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 18 条 · 条件义务](条文补录401.lean#L184) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 20 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 21 条 · 许可条件与依据](条文补录2101.lean#L51) · [22](达州市市容和环境卫生管理条例.lean#L26) · [第 23 条 · 普遍禁止](条文补录701.lean#L66) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 27 条 · 条件义务](条文补录401.lean#L197) · [第 28 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 29 条 · 任一情形](条文补录001.lean#L327) · [第 30 条 · 并列行为核对](条文补录2301.lean#L110) · [第 31 条 · 条件义务](条文补录401.lean#L210) · [第 32 条 · 及时办理](条文补录1201.lean#L78) · [第 33 条 · 并列行为核对](条文补录2301.lean#L124) · [第 34 条 · 并列行为核对](条文补录2301.lean#L138) · [第 35 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 36 条 · 条件义务](条文补录401.lean#L223) · [第 37 条 · 普遍禁止](条文补录701.lean#L79) · [第 38 条 · 鼓励事项](条文补录1501.lean#L68) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [40](达州市市容和环境卫生管理条例.lean#L39) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 43 条 · 条件义务](条文补录401.lean#L236) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 45 条 · 统筹推进职责核对](条文补录2801.lean#L52) · [第 46 条 · 普遍禁止](条文补录701.lean#L92) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 48 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 49 条 · 周期办理](条文补录1201.lean#L91) · [第 50 条 · 法律法规转致](条文补录1001.lean#L78) · [第 51 条 · 罚款区间](条文补录001.lean#L344) · [第 52 条 · 罚款区间](条文补录001.lean#L363) · [第 53 条 · 罚款区间](条文补录001.lean#L376) · [第 54 条 · 罚款区间](条文补录001.lean#L389) · [第 55 条 · 罚款区间](条文补录001.lean#L402) · [第 56 条 · 罚款区间](条文补录001.lean#L415) · [第 57 条 · 罚款区间](条文补录001.lean#L428) · [第 58 条 · 罚款区间](条文补录001.lean#L441) · [第 59 条 · 罚款区间](条文补录001.lean#L454) · [第 60 条 · 罚款区间](数值规则.lean#L102) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 62 条 · 何时开始施行](条文补录14201.lean#L59) |
| [达州市文明行为促进条例](原文/达州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e01749114f42d07f1) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 7 条 · 义务](行为规范001.lean#L105) · [8](达州市文明行为促进条例.lean#L11) · [第 9 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [11](达州市文明行为促进条例.lean#L30) · [12](达州市文明行为促进条例.lean#L50) · [第 13 条 · 义务](行为规范001.lean#L109) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 15 条 · 制定文件](条文补录1601.lean#L142) · [第 16 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 18 条 · 义务](行为规范001.lean#L113) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 20 条 · 并列五项任务](条文补录1101.lean#L78) · [第 21 条 · 组织开展活动](条文补录1701.lean#L90) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 23 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 24 条 · 并列两项任务](条文补录1101.lean#L91) · [第 25 条 · 并列两项任务](条文补录1101.lean#L104) · [第 26 条 · 义务](行为规范001.lean#L117) · [第 27 条 · 义务](行为规范001.lean#L121) · [第 28 条 · 义务](行为规范001.lean#L125) · [第 29 条 · 义务](行为规范001.lean#L129) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 31 条 · 主体许可行为](条文补录901.lean#L77) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 33 条 · 建立与健全事项](条文补录14802.lean#L12) · [第 34 条 · 主体许可行为](条文补录901.lean#L90) · [第 35 条 · 法律法规转致](条文补录1001.lean#L104) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 37 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 38 条 · 何时开始施行](条文补录001.lean#L467) |
| [达州市物业管理条例](原文/达州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 5 条 · 并列义务](条文补录401.lean#L249) · [第 6 条 · 分项义务](条文补录301.lean#L216) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 8 条 · 清单职责适用](条文补录2001.lean#L41) · [第 9 条 · 义务](行为规范001.lean#L136) · [第 10 条 · 指定主体实际经办的核对](条文补录14402.lean#L27) · [第 11 条 · 办理管理主体](条文补录2201.lean#L12) · [第 12 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 13 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L12) · [第 14 条 · 日数余量](条文补录001.lean#L480) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [16](达州市物业管理条例.lean#L11) · [第 17 条 · 清单职责适用](条文补录2001.lean#L55) · [第 18 条 · 阶段义务](条文补录501.lean#L67) · [第 19 条 · 义务](行为规范001.lean#L140) · [第 20 条 · 义务](行为规范001.lean#L144) · [21](达州市物业管理条例.lean#L24) · [第 22 条 · 分项禁止](条文补录301.lean#L238) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 24 条 · 周期办理](条文补录1201.lean#L104) · [第 25 条 · 义务](行为规范001.lean#L148) · [第 26 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 27 条 · 并列义务](条文补录401.lean#L262) · [第 28 条 · 并列原则核对](条文补录1401.lean#L91) · [第 29 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 30 条 · 会同办理](条文补录1201.lean#L117) · [第 31 条 · 并列义务](条文补录401.lean#L275) · [第 32 条 · 指定主体实际经办的核对](条文补录14402.lean#L44) · [第 33 条 · 提前量](条文补录101.lean#L121) · [第 34 条 · 日数余量](条文补录001.lean#L496) · [第 35 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 36 条 · 政策表述与资格](条文补录1901.lean#L69) · [第 37 条 · 义务](行为规范001.lean#L152) · [第 38 条 · 条件义务](条文补录401.lean#L288) · [第 39 条 · 罚款区间](条文补录001.lean#L515) · [第 40 条 · 罚款区间](数值规则.lean#L115) · [第 41 条 · 责令事项及前提核对](条文补录14401.lean#L11) · [第 42 条 · 何时开始施行](条文补录001.lean#L529) |
| [达州市红色文化遗存保护利用条例](原文/达州市红色文化遗存保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L26) · [3](达州市红色文化遗存保护利用条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 6 条 · 层级职责核对](条文补录4701.lean#L208) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 8 条 · 义务](行为规范001.lean#L159) · [第 9 条 · 可选办理方式](条文补录3101.lean#L110) · [第 10 条 · 层级履行核对](条文补录4701.lean#L223) · [第 11 条 · 会同职责核对](条文补录2801.lean#L65) · [第 12 条 · 并列三项任务](条文补录1101.lean#L117) · [第 13 条 · 阶段义务](条文补录501.lean#L80) · [第 14 条 · 并列义务](条文补录401.lean#L301) · [第 15 条 · 条件许可行为](条文补录901.lean#L103) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L143) · [17](达州市红色文化遗存保护利用条例.lean#L34) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 19 条 · 日数余量](条文补录001.lean#L542) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 21 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 23 条 · 及时办理](条文补录1201.lean#L130) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 26 条 · 加强工作](条文补录1701.lean#L103) · [第 27 条 · 办理程度核对](条文补录2501.lean#L39) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 29 条 · 加强工作](条文补录1701.lean#L116) · [第 30 条 · 法律法规转致](条文补录1001.lean#L117) · [第 31 条 · 罚款区间](数值规则.lean#L128) · [第 32 条 · 罚款区间](条文补录001.lean#L556) · [第 33 条 · 罚款上限](条文补录101.lean#L134) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 35 条 · 何时开始施行](条文补录001.lean#L569) |
| [达州市莲花湖湿地保护条例](原文/达州市莲花湖湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705) | 33 | [1](达州市莲花湖湿地保护条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 5 条 · 义务](行为规范001.lean#L166) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L170) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L174) · [第 10 条 · 禁止行为](条文补录001.lean#L582) · [第 11 条 · 禁止行为](条文补录001.lean#L599) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L52) · [14](达州市莲花湖湿地保护条例.lean#L23) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [16](达州市莲花湖湿地保护条例.lean#L36) · [第 17 条 · 数量下限](条文补录101.lean#L145) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 20 条 · 义务](行为规范001.lean#L178) · [第 21 条 · 义务](行为规范001.lean#L182) · [第 22 条 · 义务](行为规范001.lean#L186) · [23](达州市莲花湖湿地保护条例.lean#L49) · [24](达州市莲花湖湿地保护条例.lean#L66) · [第 25 条 · 并列行为核对](条文补录2301.lean#L152) · [第 26 条 · 义务](行为规范001.lean#L190) · [第 27 条 · 法律法规转致](条文补录1001.lean#L143) · [第 28 条 · 罚款区间](条文补录001.lean#L619) · [第 29 条 · 罚款区间](数值规则.lean#L145) · [第 30 条 · 罚款区间](条文补录001.lean#L632) · [第 31 条 · 罚款区间](条文补录001.lean#L645) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 33 条 · 何时开始施行](条文补录14201.lean#L73) |
| [达州市野生药用植物保护与利用条例](原文/达州市野生药用植物保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24773e3d7603) | 30 | [1](达州市野生药用植物保护与利用条例.lean#L11) · [2](达州市野生药用植物保护与利用条例.lean#L23) · [3](达州市野生药用植物保护与利用条例.lean#L35) · [第 4 条 · 并列原则核对](条文补录1401.lean#L143) · [第 5 条 · 加强工作](条文补录1701.lean#L142) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 加强工作](条文补录1701.lean#L155) · [第 8 条 · 义务](行为规范001.lean#L220) · [第 9 条 · 义务](行为规范001.lean#L224) · [10](达州市野生药用植物保护与利用条例.lean#L47) · [第 11 条 · 可选申请及提议](条文补录3101.lean#L124) · [12](达州市野生药用植物保护与利用条例.lean#L60) · [第 13 条 · 周期办理](条文补录1201.lean#L156) · [第 14 条 · 分句条件禁止](条文补录601.lean#L105) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 16 条 · 义务](行为规范001.lean#L228) · [第 17 条 · 擅自行为限制](条文补录1301.lean#L169) · [第 18 条 · 会同办理](条文补录1201.lean#L169) · [19](达州市野生药用植物保护与利用条例.lean#L72) · [第 20 条 · 鼓励事项](条文补录1501.lean#L82) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L220) · [22](达州市野生药用植物保护与利用条例.lean#L84) · [23](达州市野生药用植物保护与利用条例.lean#L98) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 26 条 · 倍数罚款](条文补录101.lean#L168) · [第 27 条 · 罚款区间](数值规则.lean#L158) · [第 28 条 · 倍数罚款](条文补录101.lean#L182) · [第 29 条 · 责任转致核对](条文补录3301.lean#L40) · [第 30 条 · 何时开始施行](条文补录001.lean#L727) |
| [达州市集中式饮用水水源保护管理条例](原文/达州市集中式饮用水水源保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 8 条 · 并列两项任务](条文补录1101.lean#L143) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 10 条 · 层级履行核对](条文补录4701.lean#L238) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 15 条 · 层级履行核对](条文补录4701.lean#L253) · [第 16 条 · 分句条件义务](条文补录601.lean#L118) · [第 17 条 · 符合要求核对](条文补录3801.lean#L26) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 19 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 20 条 · 分项义务](条文补录301.lean#L265) · [第 21 条 · 分项义务](条文补录301.lean#L290) · [第 22 条 · 规定要求核对](条文补录1401.lean#L156) · [第 23 条 · 分句条件义务](条文补录601.lean#L131) · [第 24 条 · 分项义务](条文补录301.lean#L310) · [第 25 条 · 分项义务](条文补录301.lean#L331) · [第 26 条 · 分项义务](条文补录301.lean#L353) · [第 27 条 · 清单义务适用](条文补录2001.lean#L69) · [第 28 条 · 分项义务](条文补录301.lean#L373) · [第 29 条 · 分项义务](条文补录301.lean#L390) · [第 30 条 · 分项义务](条文补录301.lean#L410) · [第 31 条 · 分项义务](条文补录301.lean#L428) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 33 条 · 阶段义务](条文补录501.lean#L93) · [第 34 条 · 明示途径核对](条文补录2701.lean#L25) · [第 35 条 · 义务](行为规范001.lean#L235) · [第 36 条 · 法律法规转致](条文补录1001.lean#L195) · [第 37 条 · 罚款区间](条文补录001.lean#L740) · [第 38 条 · 罚款区间](条文补录001.lean#L753) · [第 39 条 · 罚款区间](数值规则.lean#L171) · [40](达州市集中式饮用水水源保护管理条例.lean#L11) · [第 41 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L29) · [第 42 条 · 何时开始施行](条文补录14201.lean#L87) |
| [达州市优化营商环境条例](原文/达州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 加强工作](条文补录1701.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L19) · [第 5 条 · 层级履行核对](条文补录4701.lean#L13) · [第 6 条 · 层级履行核对](条文补录4701.lean#L28) · [第 7 条 · 期限余量](数值规则.lean#L11) · [第 8 条 · 可选办理方式](条文补录3101.lean#L96) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 11 条 · 层级履行核对](条文补录4701.lean#L43) · [第 12 条 · 制定文件](条文补录1601.lean#L12) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 15 条 · 鼓励职责核对](条文补录2801.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L23) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 18 条 · 并列义务](条文补录401.lean#L80) · [第 19 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 20 条 · 及时办理](条文补录1201.lean#L26) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 22 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 24 条 · 周期办理](条文补录1201.lean#L39) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 26 条 · 两项禁止](条文补录601.lean#L27) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 28 条 · 义务](行为规范001.lean#L27) · [第 29 条 · 层级履行核对](条文补录4701.lean#L73) · [第 30 条 · 引导职责核对](条文补录2801.lean#L39) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 33 条 · 支持事项](条文补录1501.lean#L12) · [第 34 条 · 责令事项及前提核对](条文补录14801.lean#L11) · [第 35 条 · 何时开始施行](条文补录001.lean#L27) |
| [达州市传统村落保护与利用条例](原文/达州市传统村落保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 6 条 · 加强工作](条文补录1701.lean#L25) · [第 7 条 · 直接负责事项](条文补录801.lean#L26) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 11 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 12 条 · 分项义务](条文补录301.lean#L14) · [第 13 条 · 日数余量](条文补录001.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L34) · [第 15 条 · 日数余量](条文补录001.lean#L55) · [第 16 条 · 阶段义务](条文补录501.lean#L28) · [第 17 条 · 清单义务适用](条文补录2001.lean#L13) · [第 18 条 · 数量下限](条文补录101.lean#L26) · [第 19 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 20 条 · 期限余量](数值规则.lean#L24) · [第 21 条 · 任一情形](条文补录001.lean#L72) · [第 22 条 · 规划方案核对](条文补录1401.lean#L13) · [第 23 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L38) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 27 条 · 条件义务](条文补录401.lean#L93) · [第 28 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 29 条 · 并列四项任务](条文补录1101.lean#L13) · [第 30 条 · 义务](行为规范001.lean#L42) · [第 31 条 · 并列行为核对](条文补录2301.lean#L40) · [第 32 条 · 条件义务](条文补录401.lean#L106) · [第 33 条 · 主体许可行为](条文补录901.lean#L51) · [第 34 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 36 条 · 阶段义务](条文补录501.lean#L41) · [第 37 条 · 加强工作](条文补录1701.lean#L38) · [第 38 条 · 任一情形](条文补录001.lean#L89) · [第 39 条 · 任一情形](条文补录001.lean#L109) · [第 40 条 · 何时开始施行](条文补录14201.lean#L31) |
| [达州市城区机动车停车场管理条例](原文/达州市城区机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L60) · [第 8 条 · 义务](行为规范001.lean#L64) · [第 9 条 · 规定要求核对](条文补录1401.lean#L39) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 11 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 13 条 · 义务](行为规范001.lean#L68) · [第 14 条 · 标准规范核对](条文补录1401.lean#L52) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 16 条 · 普遍禁止](条文补录701.lean#L14) · [第 17 条 · 分项义务](条文补录301.lean#L88) · [第 18 条 · 禁止行为](条文补录001.lean#L154) · [第 19 条 · 条件义务](条文补录401.lean#L132) · [第 20 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 21 条 · 义务](行为规范001.lean#L72) · [第 22 条 · 职责分工事项](条文补录801.lean#L56) · [第 23 条 · 义务](行为规范001.lean#L76) · [第 24 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 25 条 · 列举情形之一](条文补录301.lean#L109) · [第 26 条 · 期限余量](数值规则.lean#L50) · [第 27 条 · 分项义务](条文补录301.lean#L130) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 29 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 30 条 · 鼓励事项](条文补录1501.lean#L54) · [第 31 条 · 数量上限](条文补录101.lean#L75) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 33 条 · 分项义务](条文补录301.lean#L152) · [第 34 条 · 分项义务](条文补录301.lean#L173) · [第 35 条 · 法律法规转致](条文补录1001.lean#L39) · [第 36 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 37 条 · 罚款区间](条文补录001.lean#L170) · [第 38 条 · 任一情形](条文补录001.lean#L183) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 40 条 · 何时开始施行](条文补录001.lean#L199) |
| [达州市巴遗址遗迹保护条例](原文/达州市巴遗址遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 7 条 · 并列义务](条文补录401.lean#L158) · [第 8 条 · 会同办理](条文补录1201.lean#L65) · [第 9 条 · 义务](行为规范001.lean#L94) · [第 10 条 · 数量下限](条文补录101.lean#L98) · [第 11 条 · 分句条件义务](条文补录601.lean#L53) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 13 条 · 层级履行核对](条文补录4701.lean#L163) · [第 14 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 16 条 · 义务](行为规范001.lean#L98) · [第 17 条 · 规划方案核对](条文补录1401.lean#L65) · [第 18 条 · 层级履行核对](条文补录4701.lean#L178) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 20 条 · 并列义务](条文补录401.lean#L171) · [第 21 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 22 条 · 责任转致核对](条文补录3301.lean#L12) · [第 23 条 · 罚款区间](数值规则.lean#L86) · [第 24 条 · 罚款上限](条文补录101.lean#L110) · [第 25 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 26 条 · 何时开始施行](条文补录14201.lean#L45) |
| [达州市违法建设治理条例](原文/达州市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7) | 40 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 10 条 · 并列三项任务](条文补录1101.lean#L130) · [第 11 条 · 加强工作](条文补录1701.lean#L129) · [第 12 条 · 规划方案核对](条文补录1401.lean#L130) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 15 条 · 工作日数余量](条文补录001.lean#L658) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 17 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L197) · [第 19 条 · 任一情形](条文补录001.lean#L671) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 22 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 23 条 · 条件义务](条文补录401.lean#L314) · [第 24 条 · 数量下限](条文补录101.lean#L156) · [第 25 条 · 条件义务](条文补录401.lean#L327) · [第 26 条 · 立即办理](条文补录1201.lean#L143) · [第 27 条 · 义务](行为规范001.lean#L201) · [第 28 条 · 事后履责分支核对](条文补录3701.lean#L54) · [第 29 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L30) · [第 30 条 · 禁止](行为规范001.lean#L205) · [第 31 条 · 前件合读与禁止行为](条文补录15301.lean#L119) · [第 32 条 · 义务](行为规范001.lean#L209) · [第 33 条 · 义务](行为规范001.lean#L213) · [第 34 条 · 法律法规转致](条文补录1001.lean#L169) · [第 35 条 · 罚款区间](条文补录001.lean#L687) · [第 36 条 · 罚款区间](条文补录001.lean#L700) · [第 37 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L714) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L182) · [40](施行日期.lean#L1) |
