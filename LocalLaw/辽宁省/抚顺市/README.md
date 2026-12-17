# 抚顺市地方性法规

[返回辽宁省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 41 件**　共归档 41 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 1,441 / 1,441 个可计条号，其中 1,401 条涉及具体规则，另有 40 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [抚顺市体育市场管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87)

索引公布日 2017-09-28，施行日 2017-09-28。

> 第八条　经营者从事体育经营活动，应当依法领取营业执照并具备与体育经营项目相适应的下列条件：
> （一） 有与经营项目相适应的体育活动场所；
> （二） 有符合标准的体育器械、设备；
> （三） 有符合要求的治安、消防、卫生、环保等安全保障条件和措施；
> （四） 有按照规定必须配备的体育专业技术人员；
> （五） 法律、法规规定的其他条件。

[第 8 条 · 体育经营活动的营业执照和项目条件 · 查看 Lean 形式化](抚顺市体育市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 体育经营活动的营业执照和项目条件。营业执照与各类适用条件均须满足 -/
def SportsOperationConditions (licensed suitableVenue compliantEquipment safeguards
    requiredStaff otherApplicableConditions : Bool) : Prop :=
  licensed = true ∧ suitableVenue = true ∧ compliantEquipment = true ∧ safeguards = true ∧
    requiredStaff = true ∧ otherApplicableConditions = true

theorem sports_operation_requires_license {venue equipment safety staff other : Bool} :
    ¬ SportsOperationConditions false venue equipment safety staff other := by
  simp [SportsOperationConditions]

example : SportsOperationConditions true true true true true true := by
  simp [SportsOperationConditions]

example : ¬ SportsOperationConditions true true true true false true := by
  simp [SportsOperationConditions]
```

</details>

### [抚顺市促进旅游产业发展条例](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c)

索引公布日 2020-08-05，施行日 2020-08-05。

> 第二十条　任何单位和个人都有义务保护旅游资源，不得在旅游景区（点）或者已经规划但尚未开发利用的旅游资源地域内建设对环境有害的项目，不得建设损害景观的设施；建设与旅游有关的其他设施或者项目，其污染物排放不得超过国家或者地方规定的排放标准。
> 禁止在旅游景区（点）或者已经评估认定但尚未开发利用的旅游资源地域内擅自进行采石、开矿、挖沙、埋坟、砍伐林木等破坏环境、文物或者自然资源的行为。

[第 20 条 · 第一款关于有害项目和损害景观设施的建设限制 · 查看 Lean 形式化](抚顺市促进旅游产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款关于有害项目和损害景观设施的建设限制。旅游景区（点）以及已规划尚未开发利用的旅游资源地域是该项建设限制适用的两类地域 -/
def HarmfulTourismConstructionForbidden (inScenicArea plannedUndeveloped
    harmfulProject landscapeDamage : Bool) : Prop :=
  (inScenicArea = true ∨ plannedUndeveloped = true) ∧
    (harmfulProject = true ∨ landscapeDamage = true)

theorem planned_undeveloped_area_protects_landscape (inScenicArea harmfulProject : Bool) :
    HarmfulTourismConstructionForbidden inScenicArea true harmfulProject true := by
  simp [HarmfulTourismConstructionForbidden]

example : HarmfulTourismConstructionForbidden true false true false := by
  simp [HarmfulTourismConstructionForbidden]

example : ¬ HarmfulTourismConstructionForbidden true true false false := by
  simp [HarmfulTourismConstructionForbidden]
```

</details>

> 第二十四条　旅游购物场所应当向旅游者提供有关商品或者服务的真实信息，明码标价，公平交易，不得做引人误解的虚假宣传，不得欺骗、诱导旅游者消费，不得强制旅游者进行交易。

[第 24 条 · 旅游购物场所的告知及交易义务 · 查看 Lean 形式化](抚顺市促进旅游产业发展条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游购物场所的告知及交易义务。应提供真实信息、明码标价、公平交易，并排除条文明列的宣传和交易行为 -/
def TourismShopConditions (truthfulInfo postedPrices fairDealing misleadingAds
    deceptiveOrInducedConsumption forcedTransaction : Bool) : Prop :=
  truthfulInfo = true ∧ postedPrices = true ∧ fairDealing = true ∧ misleadingAds = false ∧
    deceptiveOrInducedConsumption = false ∧ forcedTransaction = false

theorem forced_sales_fail_tourist_shop_requirements
    (information price fairness advertising consumption : Bool) :
    ¬ TourismShopConditions information price fairness advertising consumption true := by
  simp [TourismShopConditions]

example : TourismShopConditions true true true false false false := by
  simp [TourismShopConditions]

example : ¬ TourismShopConditions true true true true false false := by
  simp [TourismShopConditions]
```

</details>

### [抚顺市促进民营经济发展条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9)

索引公布日 2019-11-28，施行日 2020-01-01。

> 第三十七条　民营经济组织采取欺诈手段骗取享受本市规定的优惠政策的，应当退回已获资金，并自行为发生之日起五年内不再享受本市的优惠政策；涉嫌犯罪的，依法追究刑事责任。

[第 37 条 · 骗取市级优惠政策的资金返还及五年限制 · 查看 Lean 形式化](抚顺市促进民营经济发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 骗取市级优惠政策的资金返还及五年限制。骗取享受本市优惠政策触发返还已获资金，五年限制自行为发生之日起计算，末日由适用的日历规则另行确定 -/
def MustReturnPreferentialFunds (obtainedCityPolicyByFraud : Bool) : Prop :=
  obtainedCityPolicyByFraud = true

def WithinFraudRestriction (obtainedCityPolicyByFraud : Bool)
    (actDay lastRestrictedDay queryDay : Nat) : Prop :=
  obtainedCityPolicyByFraud = true ∧ actDay ≤ queryDay ∧ queryDay ≤ lastRestrictedDay

theorem fraud_restriction_ends_after_last_restricted_day (fraud : Bool)
    (actDay lastRestrictedDay : Nat) :
    ¬ WithinFraudRestriction fraud actDay lastRestrictedDay (lastRestrictedDay + 1) := by
  simp [WithinFraudRestriction]

example : MustReturnPreferentialFunds true ∧ WithinFraudRestriction true 1 1827 1827 := by
  simp [MustReturnPreferentialFunds, WithinFraudRestriction]

example : ¬ WithinFraudRestriction false 1 1827 1826 := by
  simp [WithinFraudRestriction]
```

</details>

> 第三十八条　本条例规定给予民营经济组织的各项支持、奖励、服务等政策措施，市、县(区)人民政府应当在本条例颁布实施后六个月内制定完成具体实施细则。

[第 38 条 · 支持、奖励及服务等政策措施的实施细则期限 · 查看 Lean 形式化](抚顺市促进民营经济发展条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 支持、奖励及服务等政策措施的实施细则期限。对本条例规定的政策措施，市、县（区）政府须在颁布实施后六个月内制定完成具体实施细则 -/
def ImplementingRulesTimely (promulgatedAndEffectiveDay sixMonthDeadline completionDay : Nat) :
    Prop :=
  promulgatedAndEffectiveDay ≤ completionDay ∧ completionDay ≤ sixMonthDeadline

theorem implementing_rules_can_finish_on_deadline {start deadline : Nat}
    (deadlineAfterStart : start ≤ deadline) : ImplementingRulesTimely start deadline deadline :=
  ⟨deadlineAfterStart, Nat.le_refl deadline⟩

example : ImplementingRulesTimely 1 183 180 := by
  simp [ImplementingRulesTimely]

example : ¬ ImplementingRulesTimely 1 183 184 := by
  simp [ImplementingRulesTimely]
```

</details>

### [抚顺市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a)

索引公布日 2018-10-11，施行日 2018-10-11。

> 第五十条　市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。

[第 50 条 · 闭会期间部分补充和修改 · 查看 Lean 形式化](抚顺市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间部分补充和修改。市人民代表大会闭会期间，常委会修订该大会制定的法规仅可作部分补充和修改，并须符合基本原则 -/
def partialLegislativeAmendment (assemblyInRecess enactedByCityAssembly partialChange conflictsWithBasicPrinciples : Bool) : Bool :=
  assemblyInRecess && enactedByCityAssembly && partialChange && !conflictsWithBasicPrinciples

theorem partialLegislativeAmendment_requirements (assemblyInRecess enactedByCityAssembly partialChange conflictsWithBasicPrinciples : Bool)
    (h : conflictsWithBasicPrinciples = true) : partialLegislativeAmendment assemblyInRecess enactedByCityAssembly partialChange conflictsWithBasicPrinciples = false := by
  simp [partialLegislativeAmendment, h]

example : partialLegislativeAmendment true true true false = true := by decide
example : partialLegislativeAmendment true true true true = false := by decide
```

</details>

### [抚顺市噪声污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e)

2024年12月13日公布，2025年3月1日施行。

> 第二十二条　禁止在噪声敏感建筑物集中区域从事采用机械方式切割、加工金属、石材、木材等产生噪声严重干扰他人正常生活、工作和学习的经营活动。

[第 22 条 · 全条 · 查看 Lean 形式化](抚顺市噪声污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 输入已经认定为条文所列机械切割、加工的经营活动。
是否位于集中区域、噪声是否严重干扰他人，由事实认定提供。 -/
def prohibited (inSensitiveArea seriouslyDisruptiveNoise : Bool) : Bool :=
  inSensitiveArea && seriouslyDisruptiveNoise

theorem prohibition_iff (inSensitiveArea seriouslyDisruptiveNoise : Bool) :
    prohibited inSensitiveArea seriouslyDisruptiveNoise = true ↔
      inSensitiveArea = true ∧ seriouslyDisruptiveNoise = true := by
  cases inSensitiveArea <;> simp [prohibited]

example : prohibited true true = true := by decide
example : prohibited false true = false := by decide
example : prohibited true false = false := by decide
```

</details>

### [抚顺市地方铁路管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097)

国家库快照版本 4028abcc61277793016128617aec2097。

> 第十三条　地方铁路运输、运营企业应当建立健全专业技术及安全教育培训制度。
> 地方铁路管理机构应当对地方铁路运输、运营企业安全教育和铁路行业特有技术工种培训工作进行组织、监督和指导。
> 地方铁路行业特有技术工种从业人员应当依照国家的有关规定，取得职业资格证书和特种作业操作资格证书后方可上岗作业。

[第 13 条 · 第三款从业人员资质 · 查看 Lean 形式化](抚顺市地方铁路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款从业人员资质。对地方铁路行业特有技术工种，在国家规定下上岗须同时取得两种资格证书 -/
def railOccupationalCredentials (vocationalCertificate operationsCertificate : Bool) : Bool :=
  vocationalCertificate && operationsCertificate

theorem railOccupationalCredentials_requirements (vocationalCertificate operationsCertificate : Bool)
    (h : operationsCertificate = false) : railOccupationalCredentials vocationalCertificate operationsCertificate = false := by
  simp [railOccupationalCredentials, h]

example : railOccupationalCredentials true true = true := by decide
example : railOccupationalCredentials true false = false := by decide
```

</details>

### [抚顺市城乡规划管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b)

国家库快照版本 4028abcc61277793016127f43650344b。

> 第三十三条　建筑设计单位应当按照城乡规划主管部门确定的规划条件进行设计，建筑面积不得超出规划条件确定的建筑总量，其中计入容积率的计算办法由市人民政府另行规定。

[第 33 条 · 建筑设计单位规划条件和面积上限 · 查看 Lean 形式化](抚顺市城乡规划管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑设计单位规划条件和面积上限。建筑设计须符合主管部门确定的规划条件，建筑面积须不超过建筑总量 -/
def planningDesignCompliance (followsPlanningConditions : Bool) (floorArea allowedTotal : Nat) : Bool :=
  followsPlanningConditions && decide (floorArea ≤ allowedTotal)

theorem designAtAreaLimit (followsPlanningConditions : Bool) (allowedTotal : Nat) :
    planningDesignCompliance followsPlanningConditions allowedTotal allowedTotal = followsPlanningConditions := by
  simp [planningDesignCompliance]

example : planningDesignCompliance true 120 120 = true := by decide
example : planningDesignCompliance true 121 120 = false := by decide
example : planningDesignCompliance false 120 120 = false := by decide
```

</details>

> 第四十四条　对公众利益、公共环境和历史、自然、文化遗产可能产生重大影响，或者社会争议较大的建设项目，应当报市、县人民代表大会常务委员会审议，审议意见交同级人民政府处理。

[第 44 条 · 建设项目报审触发条件 · 查看 Lean 形式化](抚顺市城乡规划管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目报审触发条件。可能产生所列重大影响或者社会争议较大的建设项目须报市、县人大常委会审议 -/
def projectReviewRequired (possibleMajorListedImpact substantialSocialDispute : Bool) : Bool :=
  possibleMajorListedImpact || substantialSocialDispute

theorem projectReviewRequired_requirements (possibleMajorListedImpact substantialSocialDispute : Bool)
    (h : substantialSocialDispute = true) : projectReviewRequired possibleMajorListedImpact substantialSocialDispute = true := by
  simp [projectReviewRequired, h]

example : projectReviewRequired false true = true := by decide
example : projectReviewRequired false false = false := by decide
```

</details>

### [抚顺市城市供水用水管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1)

索引公布日 2016-03-23，施行日 2016-07-01。

> 第十六条　供水设施包括城市供水企业管理的引水渠道、泵站、净水设施、输配水管网、进户水表、公用给水站等公共供水设施和用户自建的与公共供水管道连接的地下水池、水箱、水塔、水泵机组、管道等供水设施。

[第 16 条 · 用户自建设施纳入供水设施范围 · 查看 Lean 形式化](抚顺市城市供水用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用户自建设施纳入供水设施范围。用户自建且与公共供水管道连接的供水设施纳入本条列明范围 -/
def userBuiltFacilityCovered (isSupplyFacility userBuilt connectedToPublicPipe : Bool) : Bool :=
  isSupplyFacility && userBuilt && connectedToPublicPipe

theorem userBuiltFacilityRequiresConnection (facility userBuilt connected : Bool) :
    userBuiltFacilityCovered facility userBuilt connected = true ↔
      (facility = true ∧ userBuilt = true) ∧ connected = true := by
  simp [userBuiltFacilityCovered, Bool.and_eq_true]

example : userBuiltFacilityCovered true true true = true := by decide
example : userBuiltFacilityCovered true true false = false := by decide
```

</details>

### [抚顺市城市供热条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3)

国家库快照版本 4028abcc61277793016127fbedd93ce3。

> 第十二条　新建建筑供热设施的保修期为两个供热期，自其竣工验收合格之日起计算。在保修期内由建设单位履行保修义务，由供热单位负责养护、管理工作。
> 保修期满后，共享供热设施（含居民住宅楼外的供热设施和楼内的共享供热设施）由供热单位负责维修、养护、管理。未分户供热的住宅用户室内供热设施，由供热单位负责维修、养护，用户擅自拆改的部分除外。已经分户供热的住宅用户室内供热设施，由用户负责日常管理，供热单位负责维修，其更换供热设施的费用由用户承担，但因供热事故造成损失的除外。
> 非住宅用户以入口阀门井为界，阀门井前（按热流方向）的供热设施由房屋产权单位负责维修和更新改造，阀门井后（含阀门井）的供热设施由供热单位负责维修和更新改造。有供热维修协议的从其约定。

[第 12 条 · 分户供热住宅设施保修期满后更换费用 · 查看 Lean 形式化](抚顺市城市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分户供热住宅设施保修期满后更换费用。保修期满且属于分户供热住宅室内设施时，一般由用户承担更换费用，供热事故造成损失的除外 -/
def residentPaysReplacement (warrantyExpired individuallyHeated indoorResidential
    replacement accidentCausedLoss : Bool) : Bool :=
  warrantyExpired && individuallyHeated && indoorResidential && replacement &&
    !accidentCausedLoss

theorem heatingAccidentExcludesReplacementCharge
    (expired separate indoor replacement : Bool) :
    residentPaysReplacement expired separate indoor replacement true = false := by
  simp [residentPaysReplacement]

example : residentPaysReplacement true true true true false = true := by decide
example : residentPaysReplacement true true true true true = false := by decide
```

</details>

> 第三十六条　发生设备设施事故停止供热的，供热单位应当按照下列时限进行抢修：
> （一）一般事故，抢修时限为八小时内；
> （二）较大事故，抢修时限为二十四小时内；
> （三）重大事故，抢修时限为七十二小时内。

[第 36 条 · 设备设施事故导致停热后的抢修时限 · 查看 Lean 形式化](抚顺市城市供热条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设备设施事故导致停热后的抢修时限。一般、较大、重大事故分别适用八、二十四、七十二小时的抢修时限，含届满时点 -/
inductive HeatingAccidentSeverity where
  | ordinary | larger | major

def repairDeadlineHours : HeatingAccidentSeverity → Nat
  | .ordinary => 8
  | .larger => 24
  | .major => 72

def repairWithinDeadline (severity : HeatingAccidentSeverity) (elapsedHours : Nat) : Prop :=
  elapsedHours ≤ repairDeadlineHours severity

theorem majorAccidentRepairDeadline (elapsedHours : Nat) :
    repairWithinDeadline .major elapsedHours ↔ elapsedHours ≤ 72 := Iff.rfl

example : repairWithinDeadline .major 72 := by
  unfold repairWithinDeadline repairDeadlineHours
  decide
example : ¬ repairWithinDeadline .larger 25 := by
  unfold repairWithinDeadline repairDeadlineHours
  decide
```

</details>

### [抚顺市城市公共汽车客运管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538)

索引公布日 2024-04-08，施行日 2024-06-01。

> 第八条　新城区、居民区、商务区、旅游景区（点）、大型公共活动场所、火车站、长途汽车客运站、轨道交通主要换乘站等建设项目，应当按照标准建设配套城市公共汽车客运服务设施，组织开展由公安、交通运输等部门参加的交通影响评价工作。
> 配套建设的城市公共汽车客运服务设施应当与建设项目主体工程同步设计、同步建设、同步验收、同步交付使用。
> 新建、改建或者扩建城市道路，应当根据城市公共交通规划设置城市公共汽车客运服务设施，具备条件的，应当设置城市公共汽车港湾式停靠站。

[第 8 条 · 第二款，配套公交客运设施与主体工程同步 · 查看 Lean 形式化](抚顺市城市公共汽车客运管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，配套公交客运设施与主体工程同步。配套设施须与建设项目主体工程分别同步设计、建设、验收及交付使用 -/
def busFacilitySynchronous (design construction acceptance delivery : Bool) : Bool :=
  design && construction && acceptance && delivery

theorem busFacilityAcceptanceMustBeSynchronous (design construction delivery : Bool) :
    busFacilitySynchronous design construction false delivery = false := by
  simp [busFacilitySynchronous]

example : busFacilitySynchronous true true true true = true := by decide
example : busFacilitySynchronous true true false true = false := by decide
```

</details>

> 第二十七条　禁止从事下列危害城市公共汽车运营安全、扰乱乘车秩序的行为：
> （一）非法拦截或者强行上下城市公共汽车车辆；
> （二）在城市公共汽车场站及其出入口通道擅自停放非城市公共汽车车辆、堆放杂物或者摆摊设点等；
> （三）妨碍驾驶员的正常驾驶；
> （四）违反规定进入公交专用车道；
> （五）擅自操作有警示标志的城市公共汽车按钮、开关装置，非紧急状态下动用紧急或者安全装置；
> （六）妨碍乘客正常上下车；
> （七）其他危害城市公共汽车运营安全、扰乱乘车秩序的行为。
> 运营企业从业人员接到报告或者发现上述行为应当及时制止；制止无效的，及时报告公安部门处理。

[第 27 条 · 第二款，运营企业从业人员报告公安部门的条件 · 查看 Lean 形式化](抚顺市城市公共汽车客运管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款，运营企业从业人员报告公安部门的条件。从业人员接到前款所列行为的报告或自行发现时，应及时制止，制止无效后应及时报告公安部门 -/
def busPoliceReportRequired (receivedReport observed interventionFailed : Bool) : Bool :=
  (receivedReport || observed) && interventionFailed

theorem busPoliceReportRequiresUnsuccessfulIntervention (received observed failed : Bool) :
    busPoliceReportRequired received observed failed = true ↔
      (received = true ∨ observed = true) ∧ failed = true := by
  simp [busPoliceReportRequired, Bool.and_eq_true, Bool.or_eq_true]

example : busPoliceReportRequired false true true = true := by decide
example : busPoliceReportRequired true false false = false := by decide
```

</details>

### [抚顺市城市市容管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978)

国家库快照版本 4028abcc61277793016127f8d1c33978。

> 第三十三条　违反本条例第十二条、第十四条、第二十三条第一款规定的，由城市市容行政主管部门责令限期改正，并按照下列规定处罚：
> （一）擅自变更、修饰或者未按照批准的要求变更、修饰临街建筑物、构筑物外部立面的，按照违法变更、修饰立面面积每平米处以1000元罚款；
> （二）施工工地未按照规定设置围挡的，按照应当设置围挡长度每延长米处以100元罚款；废水、泥浆随意排放的，按照污染面积每平方米处以500元罚款；工程竣工后未在规定期限拆除临时建筑物、构筑物，清理平整场地的，处以1万以上3万元以下罚款；
> （三）擅自设置或者未按照批准的要求设置户外广告的，按照擅自设置广告版面面积每平方米处以200元罚款。

[第 33 条 · 第二项第三分句 · 查看 Lean 形式化](抚顺市城市市容管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项第三分句。竣工后未按期拆除临时建构筑物并清理平整场地的罚款闭区间为一万至三万元 -/
def postCompletionFineInRange (yuan : Nat) : Prop :=
  10000 ≤ yuan ∧ yuan ≤ 30000

theorem constructionFineIncludesEndpoints :
    postCompletionFineInRange 10000 ∧ postCompletionFineInRange 30000 := by
  unfold postCompletionFineInRange
  decide

example : postCompletionFineInRange 20000 := by unfold postCompletionFineInRange; decide
example : ¬ postCompletionFineInRange 30001 := by unfold postCompletionFineInRange; decide
```

</details>

> 第三十四条　违反本条例第十三条第（四）项、第（五）项、第十六条、第十七条、第十八条、第十九条第三款、第二十三条第二款、第二十五条规定的，由城市市容行政主管部门责令限期改正；逾期不改正的，由城市市容行政主管部门按照下列规定处罚；有本条第（一）项、第（二）项情形，拒不改正的，可以予以没收；有本条第（三）项、第（五）项、第（六）项、第（八）项情形的，可以扣押与违法行为相关的
> 物品、工具或者车辆：
> （一）在居住区内饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜的，每头（只）处以50元罚款；
> （二）在户外屠宰禽类的，每只处以50元罚款；屠宰畜类的，每头（只）处以500元罚款；
> （三）擅自占用城市道路、广场、步行街、游园以及其他公共场地举办节庆、文体、宣传等大型活动或者设置设施、堆放物品的，按照占地面积每平方米处以200元罚款；
> （四）集贸市场未按照规定的时间、地点和范围经营或者环境不整洁、经营设施不完好的，对市场开办单位处以1000元罚款；
> （五）临街的经营者超出其经营场所的门窗、外墙、场地界线摆卖、展示商品和进行经营、作业活动的，按照超出面积每平方米处以200元罚款；
> （六）在露天公共停车场所和其他公共空地内停放、展示预售车辆的，对预售车辆停放者处以每辆1000元罚款；
> （七）户外广告设施陈旧、破损、到期、失去使用价值未整修或者拆除的，按照广告版面面积每平方米处以100元罚款；
> （八）擅自或者未按照批准的地点、要求和时限在城市道路、桥梁、建筑物、构筑物以及其他设施或者户外公共场所设置标志、悬挂标语等宣传物品的，处以500元罚款。

[第 34 条 · 第三项和首段所列处罚前置程序 · 查看 Lean 形式化](抚顺市城市市容管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项和首段所列处罚前置程序。对应擅自占用情形的面积计罚以已责令限期改正、且逾期未改正为前提 -/
def publicSpaceOccupationFine (orderedCorrection overdueUncorrected : Bool)
    (squareMetres : Nat) : Option Nat :=
  if orderedCorrection && overdueUncorrected then some (200 * squareMetres) else none

theorem publicSpaceFineAfterCorrectionDeadline (squareMetres : Nat) :
    publicSpaceOccupationFine true true squareMetres = some (200 * squareMetres) ∧
    publicSpaceOccupationFine true false squareMetres = none := ⟨rfl, rfl⟩

example : publicSpaceOccupationFine true true 5 = some 1000 := rfl
example : publicSpaceOccupationFine false true 5 = none := rfl
```

</details>

### [抚顺市城市环境卫生管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673)

国家库快照版本 4028abcc6127779301612867bbff2673。

> 第十条　主次干道两侧、居住区及人流密集地区，由市城市环境卫生行政主管部门
> 设置封闭式垃圾容器、果皮箱等环境卫生设施。

[第 10 条 · 所列设施设置地点与主管部门 · 查看 Lean 形式化](抚顺市城市环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列设施设置地点与主管部门。主次干道两侧、居住区或人流密集地区任一条件成立，市城市环境卫生行政主管部门即承担该条设施设置职责 -/
def citySanitationPlacementDuty (arterialRoadside residential crowded : Bool) : Bool :=
  arterialRoadside || residential || crowded

theorem busyAreaTriggersFacilityPlacement :
    citySanitationPlacementDuty false false true = true := rfl

example : citySanitationPlacementDuty false true false = true := rfl
example : citySanitationPlacementDuty false false false = false := rfl
```

</details>

> 第二十二条　居住区内的旱厕由环境卫生专业单位清掏，单位自建的旱厕自行清掏或者委托环境卫生专业单位有偿清掏。

[第 22 条 · 单位自建旱厕的清掏途径 · 查看 Lean 形式化](抚顺市城市环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位自建旱厕的清掏途径。单位自建旱厕可自行清掏，或有偿委托环境卫生专业单位清掏 -/
def unitLatrineCleaningRoute (selfCleaning professional paid : Bool) : Bool :=
  selfCleaning || (professional && paid)

theorem unitLatrinePaidProfessionalDelegation (professional paid : Bool) :
    unitLatrineCleaningRoute false professional paid = (professional && paid) := rfl

example : unitLatrineCleaningRoute true false false = true := rfl
example : unitLatrineCleaningRoute false true false = false := rfl
```

</details>

### [抚顺市城市绿化管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f)

索引公布日 2017-09-28，施行日 2017-09-28。

> 第二十三条　公园内不得擅自设置临时商业服务设施和摊点。确需设置的，由管理单位提出方案，报市城市绿化行政主管部门按照规划方案批准。
> 第4章　 法律责任

[第 23 条 · 确需在公园设置临时商业服务设施和摊点的程序 · 查看 Lean 形式化](抚顺市城市绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确需在公园设置临时商业服务设施和摊点的程序。确有设置需要时，由管理单位提出方案，由市城市绿化行政主管部门依规划方案批准 -/
def parkStallProcedureMet (necessary managementProposal planningApproval : Bool) : Bool :=
  necessary && managementProposal && planningApproval

theorem parkStallProposalAloneInsufficient (necessary : Bool) :
    parkStallProcedureMet necessary true false = false := by
  cases necessary <;> rfl

example : parkStallProcedureMet true true true = true := rfl
example : parkStallProcedureMet true false true = false := rfl
```

</details>

> 第二十八条　违反本条例规定，在城市绿地内建设永久性建筑物或者未经批准擅自在城市绿地内进行临时建设的，由市城市规划行政主管部门依照有关法律、法规的规定予以处罚。

[第 28 条 · 城市绿地内建筑物和临时建设的处罚触发情形 · 查看 Lean 形式化](抚顺市城市绿化管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿地内建筑物和临时建设的处罚触发情形。违反条例在城市绿地内建设永久性建筑物、或未经批准开展临时建设，属于该条列举的处罚情形 -/
inductive GreenSpaceConstruction where
  | permanentBuilding | temporaryConstruction

def violatesGreenSpaceConstructionRule
    (kind : GreenSpaceConstruction) (inUrbanGreenSpace approved : Bool) : Bool :=
  inUrbanGreenSpace && (match kind with
    | .permanentBuilding => true
    | .temporaryConstruction => !approved)

theorem temporaryGreenSpaceConstructionApproval (approved : Bool) :
    violatesGreenSpaceConstructionRule .temporaryConstruction true approved = !approved := rfl

example : violatesGreenSpaceConstructionRule .permanentBuilding true false = true := rfl
example : violatesGreenSpaceConstructionRule .temporaryConstruction true true = false := rfl
```

</details>

### [抚顺市城市道路管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a)

索引公布日 2026-08-24，施行日 2026-10-01。

> 第二十五条　下列城市道路范围内除市政公用设施建设和养护、维修等特殊需要外，不得占用：
> （一）医院、学校、幼儿园、敬老院门前及其两侧五十米范围内；
> （二）公交站亭两侧、道路交叉路口周边和弯路三十米范围内及桥面；
> （三）人行天桥、地下通道、消防通道和消防设施及其周边十米范围内；
> （四）盲道等无障碍设施及其周边0.2米范围内；
> （五）地下管线闸阀、检查井、雨水井、污水井的使用和操作范围内；
> （六）其他法律、法规、规章规定不得占用的。

[第 25 条 · 第一项门前及两侧道路范围和条首例外 · 查看 Lean 形式化](抚顺市城市道路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项门前及两侧道路范围和条首例外。对列举场所门前或其任一侧五十米以内的道路核对特殊需要例外 -/
def listedFrontageOccupancyProhibited
    (atListedSite atEntrance specialNeed : Bool) (sideDistanceMetres : Nat) : Bool :=
  atListedSite && (atEntrance || decide (sideDistanceMetres ≤ 50)) && !specialNeed

theorem occupancyProhibitedAtFiftyMetres :
    listedFrontageOccupancyProhibited true false false 50 = true := by
  decide

example : listedFrontageOccupancyProhibited true true false 100 = true := by decide
example : listedFrontageOccupancyProhibited true false false 51 = false := by decide
example : listedFrontageOccupancyProhibited true false true 50 = false := by decide
```

</details>

> 第二十九条　埋设在城市道路下的管线发生故障需要紧急抢修的，可以先行破路抢修，同时通知城市道路管理行政部门和公安交通管理部门，并在二十四小时内补办批准手续。

[第 29 条 · 道路下故障管线紧急抢修的通知和补办程序 · 查看 Lean 形式化](抚顺市城市道路管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路下故障管线紧急抢修的通知和补办程序。在确需紧急抢修的情形同时通知两个部门并在二十四小时内补办 -/
def emergencyRoadRepairProcedure (urgent notifiedRoad notifiedTraffic : Prop)
    (filingHours : Nat) : Prop :=
  urgent ∧ notifiedRoad ∧ notifiedTraffic ∧ filingHours ≤ 24

theorem emergencyRoadRepairFilingWithinDay {u r t : Prop} {hours : Nat}
    (h : emergencyRoadRepairProcedure u r t hours) : hours ≤ 24 :=
  h.2.2.2

example : emergencyRoadRepairProcedure True True True 24 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : ¬ emergencyRoadRepairProcedure True True True 25 :=
  fun h => (by decide : ¬ 25 ≤ 24) (emergencyRoadRepairFilingWithinDay h)

example : ¬ emergencyRoadRepairProcedure True True False 1 :=
  fun h => h.2.2.1
```

</details>

### [抚顺市客运出租汽车管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741)

国家库快照版本 4028abcc61277793016127f6d6283741。

> 第十三条　道路运输证实行年度审验。年度审验不合格或者超过12个月未接受年度审验的客运出租汽车，吊销道路运输证，不得继续营运。

[第 13 条 · 年度审验结果与超期未审验 · 查看 Lean 形式化](抚顺市客运出租汽车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度审验结果与超期未审验。审验不合格或超过十二个月未接受审验时触发吊销条件 -/
def taxiReviewRevocation (failedReview : Bool) (monthsWithoutReview : Nat) : Bool :=
  failedReview || decide (12 < monthsWithoutReview)

theorem taxiReviewTwelveMonthBoundary :
    taxiReviewRevocation false 12 = false ∧ taxiReviewRevocation false 13 = true := by
  decide

example : taxiReviewRevocation true 1 = true := by decide
example : taxiReviewRevocation false 11 = false := by decide
```

</details>

> 第二十四条　客运出租汽车驾驶员遇有下列情况之一的，可以拒绝提供服务：
> （一）携带易燃、易爆等危险品乘车的；
> （二）故意损坏车辆的；
> （三）在禁止停车路段或者在禁止调头路段逆向拦车的；
> （四）精神病患者和酗酒者乘车无人陪同的；
> （五）不支付经过依法收费的设施和路段所应支付费用的；
> （六）携带大型宠物的（导盲犬除外）；
> （七）实施或者要求客运出租汽车驾驶员实施违法行为的。

[第 24 条 · 第六项大型宠物与导盲犬例外 · 查看 Lean 形式化](抚顺市客运出租汽车管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项大型宠物与导盲犬例外。大型宠物可以触发该项拒载事由，导盲犬适用例外 -/
def largePetRefusalGround (largePet guideDog : Bool) : Bool :=
  largePet && !guideDog

theorem guideDogExemptFromPetGround (largePet : Bool) :
    largePetRefusalGround largePet true = false := by
  cases largePet <;> decide

example : largePetRefusalGround true false = true := by decide
example : largePetRefusalGround true true = false := by decide
```

</details>

### [抚顺市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5)

索引公布日 2024-12-13，施行日 2025-03-01。

> 第九条　市、县（区）人民政府应当分区分级规划设置居
> 家养老服务设施。新建住宅区配套建设居家养老服务设施的，应当依法纳入供应地块的规划条件，并在国有建设用地使用权出让合同或者划拨决定书中明确配套建设、移交方式、产权归属等内容。
> 新建住宅区应当按照每百户（不足百户的按照百户计，下同）建筑面积不少于二十五平方米，且单处不少于二百五十平方米的标准配套建设居家养老服务设施。
> 已建成住宅区按照每百户建筑面积不少于二十平方米，且单处不少于二百平方米的标准配套建设居家养老服务设施。未达到标准的由县、区人民政府通过资源整合、购置、租赁、腾退、置换等方式予以解决。
> 居家养老服务设施应当符合相关公共设施配套标准和设计规范，满足通风采光、无障碍设施建设、环境保护、消防安全、卫生防疫、紧急救援、食品安全等要求。
> 居家养老服务设施应当优先设置在建筑物低层，不得设置在地下室、半地下室；设置在二层以上的，应当配置电梯或者无障碍通道。

[第 9 条 · 第二款及第三款住宅区配套养老设施面积 · 查看 Lean 形式化](抚顺市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款及第三款住宅区配套养老设施面积。按户数向上折算百户组数，再分别核对住宅区配套面积和单处面积 -/
def elderCareAreaStandard (newDevelopment : Bool) (households totalArea siteArea : Nat) :
    Bool :=
  let hundredHouseholdGroups := (households + 99) / 100
  let rate := if newDevelopment then 25 else 20
  let minimumSite := if newDevelopment then 250 else 200
  decide (rate * hundredHouseholdGroups ≤ totalArea) && decide (minimumSite ≤ siteArea)

theorem newElderCareAreaAt1001Households :
    elderCareAreaStandard true 1001 275 250 = true ∧
      elderCareAreaStandard true 1001 274 250 = false ∧
      elderCareAreaStandard true 1001 275 249 = false := by
  decide

example : elderCareAreaStandard false 1001 220 200 = true := by decide
example : elderCareAreaStandard false 1001 219 200 = false := by decide
```

</details>

### [抚顺市志愿服务条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8)

国家库快照版本 4028abcc61277793016128191b8259e8。

> 第十条　志愿服务的主要范围包括扶贫济困、帮残助老、扶幼助弱、抢险救灾、环境保护、青少年服务、文化遗产保护等社会公益事业。
> 志愿服务的重点对象是残疾人、老年人、未成年人及其他有特殊困难需要帮助的社会成员。

[第 10 条 · 服务重点 · 查看 Lean 形式化](抚顺市志愿服务条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务重点。主要面向社会公益，重点服务残疾人、老年人、未成年人和特殊困难者。 -/
def volunteerPriority10 (socialPublicInterest disability olderPerson minor specialHardship : Bool) : Bool := socialPublicInterest && (disability || olderPerson || minor || specialHardship)
theorem volunteerPriority10Positive : volunteerPriority10 true false true false false = true := rfl
example : volunteerPriority10 true false true false false = true := rfl
example : volunteerPriority10 false false true false false = false := rfl
```

</details>

> 第十二条　符合以下条件的人员，经向志愿者组织提出申请和志愿者组织同意，可以登记成为志愿者：
> （一）自愿从事志愿服务；
> （二）具备与志愿服务相应的健康条件；
> （三）具有相应的体能和服务技能；
> （四）遵守国家法律。

[第 12 条 · 第十二条登记条件 · 查看 Lean 形式化](抚顺市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条登记条件。登记许可要求申请、组织同意及四项服务和守法条件 -/
def VolunteerRegistration (willing healthy fitAndSkilled lawAbiding applied consented : Prop) : Prop :=
  willing ∧ healthy ∧ fitAndSkilled ∧ lawAbiding ∧ applied ∧ consented

theorem registrationRequiresConsent {willing healthy fitAndSkilled lawAbiding applied consented : Prop}
    (h : VolunteerRegistration willing healthy fitAndSkilled lawAbiding applied consented) :
    consented :=
  h.2.2.2.2.2

example : VolunteerRegistration True True True True True True := by
  unfold VolunteerRegistration
  decide

example : ¬ VolunteerRegistration True True True True True False := by
  unfold VolunteerRegistration
  decide
```

</details>

> 第十八条　对违反本条例及市志愿服务联合会章程的注册志愿者，情节严重的可以撤销其注册志愿者资格。

[第 18 条 · 第十八条撤销资格条件 · 查看 Lean 形式化](抚顺市志愿服务条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十八条撤销资格条件。注册志愿者违反条例及章程并且情节严重时，可以撤销资格 -/
def VolunteerRevocation (registered violatedOrdinance violatedCharter serious : Prop) : Prop :=
  registered ∧ violatedOrdinance ∧ violatedCharter ∧ serious

theorem noRevocationWithoutSeriousness {registered violatedOrdinance violatedCharter serious : Prop}
    (h : ¬ serious) : ¬ VolunteerRevocation registered violatedOrdinance violatedCharter serious :=
  fun eligible => h eligible.2.2.2

example : VolunteerRevocation True True True True := by
  unfold VolunteerRevocation
  decide

example : ¬ VolunteerRevocation True True True False := by
  unfold VolunteerRevocation
  decide
```

</details>

### [抚顺市技术市场管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698)

索引公布日 2005-11-25。

> 第五条　除国家有特殊规定的以外，凡有益于经济建设、社会发展和科技进步的技术、技术信息，均可进入技术市场。
> 技术交易活动不受地区、行业、隶属关系、经济性质和专业范围的限制。

[第 5 条 · 第五条第一款一般准入及国家特别规定例外 · 查看 Lean 形式化](抚顺市技术市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条第一款一般准入及国家特别规定例外。没有国家特别规定时，具有条文所列效益的技术或技术信息可依一般条款进入市场 -/
def GeneralTechnologyMarketAdmission (qualifyingTechnologyOrInformation beneficial specialRule : Prop) :
    Prop :=
  qualifyingTechnologyOrInformation ∧ beneficial ∧ ¬ specialRule

theorem specialRuleDisplacesGeneralAdmission {qualifying beneficial specialRule : Prop}
    (h : specialRule) : ¬ GeneralTechnologyMarketAdmission qualifying beneficial specialRule :=
  fun admission => admission.2.2 h

example : GeneralTechnologyMarketAdmission True True False := by
  unfold GeneralTechnologyMarketAdmission
  decide

example : ¬ GeneralTechnologyMarketAdmission True True True := by
  unfold GeneralTechnologyMarketAdmission
  decide
```

</details>

> 第十八条　技术合同买方可以从投产项目的新增纯收入中一次性提取3%至5%作为酬金，奖励为实施该项技术做出显著成绩的有关人员。

[第 18 条 · 第十八条的一次性奖励酬金 · 查看 Lean 形式化](抚顺市技术市场管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十八条的一次性奖励酬金。技术合同买方可从投产项目新增纯收入中一次性提取百分之三至五奖励有显著实施成绩的人员 -/
def TechnologyRewardAllowed (buyer qualifyingIncome notableContribution oneTime : Prop)
    (rateBasisPoints : Nat) : Prop :=
  buyer ∧ qualifyingIncome ∧ notableContribution ∧ oneTime ∧
    300 ≤ rateBasisPoints ∧ rateBasisPoints ≤ 500

theorem rewardIncludesEndpoints {buyer income contribution once : Prop}
    (hBuyer : buyer) (hIncome : income) (hContribution : contribution) (hOnce : once) :
    TechnologyRewardAllowed buyer income contribution once 300 ∧
    TechnologyRewardAllowed buyer income contribution once 500 :=
  ⟨⟨hBuyer, hIncome, hContribution, hOnce, by decide, by decide⟩,
    ⟨hBuyer, hIncome, hContribution, hOnce, by decide, by decide⟩⟩

example : TechnologyRewardAllowed True True True True 500 := by
  unfold TechnologyRewardAllowed
  decide

example : ¬ TechnologyRewardAllowed True True True True 501 := by
  unfold TechnologyRewardAllowed
  decide
```

</details>

### [抚顺市排水管理条例](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57)

索引公布日 2020-11-24，施行日 2021-03-01。

> 第三条　本条例所称排水是指对排入排水设施的产业废水、生活污水（以下统称污水）和雨水的接纳、输送、处理、排放的行为。
> 本条例所称排水设施，包括排水管网、泵站、污水处理厂及其附属设施。排水设施分为公共排水设施和自用排水设施。公共排水设施是指提供公共服务的排水设施；自用排水设施是指供本区域特定单位或者个体经营者专用的排水设施。
> 本条例所称排水户，包括工业、建筑、餐饮、医疗等排放产业废水、生活污水活动的企业事业机关单位、个体工商户。

[第 3 条 · 第三条的排水户定义 · 查看 Lean 形式化](抚顺市排水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条的排水户定义。从事产业废水或生活污水排放活动的企业事业机关单位或个体工商户属于排水户 -/
def DrainageUser (organization individualBusiness industrial domestic : Prop) : Prop :=
  (organization ∨ individualBusiness) ∧ (industrial ∨ domestic)

theorem householdBusinessWithDomesticWastewaterIsDischarger
    {organization individualBusiness industrial domestic : Prop}
    (hBusiness : individualBusiness) (hDomestic : domestic) :
    DrainageUser organization individualBusiness industrial domestic :=
  ⟨Or.inr hBusiness, Or.inr hDomestic⟩

example : DrainageUser False True False True := by
  unfold DrainageUser
  decide

example : ¬ DrainageUser True False False False := by
  unfold DrainageUser
  decide
```

</details>

> 第二十四条　禁止下列损害排水与污水处理设施的行为:
> （一）损毁、盗窃排水与污水处理设施；
> （二）穿凿、堵塞排水与污水处理设施；
> （三）向排水与污水处理设施排放、倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
> （四）向排水与污水处理设施倾倒垃圾、渣土、施工泥浆等废弃物；
> （五）建设占压排水与污水处理设施的建筑物、构筑物或者其他设施；
> （六）其他危及排水与污水处理设施安全的活动。

[第 24 条 · 第二十四条第四项和第五项 · 查看 Lean 形式化](抚顺市排水管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十四条第四项和第五项。禁止向设施倾倒所列废弃物，也禁止建设占压设施的建筑物、构筑物等设施 -/
def ProhibitedWasteDumpOrConstruction (dumpedWasteIntoFacility builtOverFacility : Prop) : Prop :=
  dumpedWasteIntoFacility ∨ builtOverFacility

theorem buildingOverFacilityIsProhibited {dumpedWasteIntoFacility builtOverFacility : Prop}
    (h : builtOverFacility) : ProhibitedWasteDumpOrConstruction dumpedWasteIntoFacility builtOverFacility :=
  Or.inr h

example : ProhibitedWasteDumpOrConstruction True False := by
  unfold ProhibitedWasteDumpOrConstruction
  decide

example : ¬ ProhibitedWasteDumpOrConstruction False False := by
  unfold ProhibitedWasteDumpOrConstruction
  decide
```

</details>

> 第二十八条　排水和污水处理运行设备应配备备用电源，确保相应设备正常运行。

[第 28 条 · 全文 · 查看 Lean 形式化](抚顺市排水管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。排水与污水处理运行设备应配备备用电源保障运行。 -/
def drainageBackupPower28 (drainageEquipment sewageTreatmentEquipment backupPower continuedOperation : Bool) : Bool := (drainageEquipment || sewageTreatmentEquipment) && backupPower && continuedOperation
theorem drainageBackupPower28Positive : drainageBackupPower28 false true true true = true := rfl
example : drainageBackupPower28 false true true true = true := rfl
example : drainageBackupPower28 false true false true = false := rfl
```

</details>

### [抚顺市政务数据资源共享开放条例](https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db)

索引公布日 2022-12-07，施行日 2023-03-01。

> 第八条　政务部门非涉密的政务信息系统应当通过本市电子政务外网承载，本部门已经建立的专网承载的非涉密政务信息系统应当迁移到本市电子政务外网。

[第 8 条 · 承载与迁移对象 · 查看 Lean 形式化](抚顺市政务数据资源共享开放条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承载与迁移对象。政务部门非涉密政务系统应由市电子政务外网承载，原专网承载者需要迁移。 -/
def governmentSystemMigration8 (governmentDepartment nonClassified alreadyDedicatedNetwork : Bool) : Bool := governmentDepartment && nonClassified && alreadyDedicatedNetwork
theorem governmentSystemMigration8Positive : governmentSystemMigration8 true true true = true := rfl
example : governmentSystemMigration8 true true true = true := rfl
example : governmentSystemMigration8 true false true = false := rfl
def municipalNetworkRequired8 (governmentDepartment nonClassified : Bool) : Bool :=
  governmentDepartment && nonClassified
example : municipalNetworkRequired8 true true = true := rfl
example : municipalNetworkRequired8 true false = false := rfl
```

</details>

> 第二十二条　政务部门通过共享平台获取的文书类、证照类、合同类政务数据资源，与纸质文书具有同等效力，可以作为行政管理和公共服务的依据。
> 政务部门办理公民、法人和其他组织的政府服务事项，应当充分利用共享信息。凡是能够通过共享平台获取政务数据资源的，除法律、法规另有规定外，不得要求重复提交。

[第 22 条 · 第二十二条第二款禁止重复提交 · 查看 Lean 形式化](抚顺市政务数据资源共享开放条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条第二款禁止重复提交。政务部门办理政府服务事项，能够通过共享平台获取政务数据资源且法律、法规没有另行规定的，不得要求重复提交 -/
def duplicateSubmissionForbidden
    (governmentService platformAccessible legalException : Bool) : Bool :=
  governmentService && platformAccessible && !legalException

theorem duplicateSubmissionBanIff
    (governmentService platformAccessible legalException : Bool) :
    duplicateSubmissionForbidden governmentService platformAccessible legalException = true ↔
      (governmentService = true ∧ platformAccessible = true) ∧ legalException = false := by
  cases legalException <;> simp [duplicateSubmissionForbidden]

example : duplicateSubmissionForbidden true true false = true := by decide
example : duplicateSubmissionForbidden true true true = false := by decide
example : duplicateSubmissionForbidden true false false = false := by decide
```

</details>

> 第二十三条　政务数据资源开放应当遵守《中华人民共和国保守国家秘密法》《中华人民共和国网络安全法》《中华人民共和国个人信息保护法》《中华人民共和国政府信息公开条例》等有关规定，按照开放类型分为无条件开放、有条件开放和不予开放三种类型。

[第 23 条 · 三类开放的行政适用条件 · 查看 Lean 形式化](抚顺市政务数据资源共享开放条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类开放的行政适用条件。依据相关规定区分无条件、有条件及不予开放。开放仍须遵守有关规定。 -/
inductive GovernmentDataClass23 where
  | unconditional | conditional | closed
def releasePermitted23 (category : GovernmentDataClass23) (legal requirementsMet : Bool) : Bool :=
  legal && (match category with
  | .unconditional => true
  | .conditional => requirementsMet
  | .closed => false)
theorem conditionalDataRelease23 : releasePermitted23 .conditional true true = true := rfl
example : releasePermitted23 .unconditional true false = true := rfl
example : releasePermitted23 .conditional true false = false := rfl
example : releasePermitted23 .closed true true = false := rfl
```

</details>

### [抚顺市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416)

索引公布日 2021-10-22，施行日 2022-01-01。

> 第二十三条　鼓励公民无偿献血、捐献造血干细胞、自愿捐献人体器官（组织）和遗体。

[第 23 条 · 行政倡导 · 查看 Lean 形式化](抚顺市文明行为促进条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政倡导。鼓励公民无偿献血、捐献造血干细胞以及自愿捐献器官组织和遗体。 -/
def voluntaryDonationEncouragement23 (citizen bloodDonation unpaid stemCellDonation organTissueDonation bodyDonation voluntary : Bool) : Bool := citizen && ((bloodDonation && unpaid) || stemCellDonation || ((organTissueDonation || bodyDonation) && voluntary))
theorem voluntaryDonationEncouragement23Positive : voluntaryDonationEncouragement23 true false false false false true true = true := rfl
example : voluntaryDonationEncouragement23 true false false false false true true = true := rfl
example : voluntaryDonationEncouragement23 true false false false false true false = false := rfl
```

</details>

> 第二十七条　市、县（区）人民政府及有关部门应当加强对下列公共服务设施的规划、建设、维护和管理，保障文明行为促进工作的实施：
> （一）交通标志、交通标线、交通信号灯、交通监控系统等交通设施；
> （二）人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施；
> （三）盲道、坡道、电梯等无障碍设施；
> （四）公共厕所，垃圾、污水处理等环卫设施；
> （五）体育场（馆）、图书馆、文化馆、美术馆、博物馆、影剧院等公共文化设施；
> （六）公园、广场等休闲娱乐设施；
> （七）居住小区、街道、楼宇、门牌等地名标识标志设施；
> （八）公益广告栏、宣传栏，文明行为提示牌等广告宣传设施；
> （九）其他与文明行为促进有关的设施。

[第 27 条 · 第二十七条公共服务设施管理职责 · 查看 Lean 形式化](抚顺市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十七条公共服务设施管理职责。市、县区人民政府及有关部门对列举的公共服务设施和其他与文明行为促进有关的设施承担加强规划、建设、维护和管理的职责 -/
inductive Facility where
  | traffic | municipal | accessibility | sanitation | publicCulture | leisure
  | placeNameSign | publicNotice | other (relatedToCivilConductPromotion : Bool)

def coveredFacility : Facility → Bool
  | .other related => related
  | _ => true

inductive FacilityDuty where
  | planning | construction | maintenance | management

def facilityDutiesApply (isResponsibleAuthority : Bool) (facility : Facility)
    : FacilityDuty → Bool
  | .planning | .construction | .maintenance | .management =>
      isResponsibleAuthority && coveredFacility facility

theorem otherFacilityDutiesIff (isResponsibleAuthority related : Bool) :
    (∀ duty, facilityDutiesApply isResponsibleAuthority (.other related) duty = true) ↔
      isResponsibleAuthority = true ∧ related = true := by
  constructor
  · intro duties
    simpa [facilityDutiesApply, coveredFacility] using duties .planning
  · intro conditions duty
    cases duty <;> simp [facilityDutiesApply, coveredFacility, conditions.1, conditions.2]

example : facilityDutiesApply true .accessibility .maintenance = true := by decide
example : facilityDutiesApply true (.other false) .planning = false := by decide
example : facilityDutiesApply false .sanitation .management = false := by decide
```

</details>

### [抚顺市未成年人保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754)

国家库快照版本 4028abcc61277793016127f6e5f43754。

> 第二十五条　对侵害未成年人合法权益的行为，有关执法部门应当及时、优先立案调查，未成年人保护工作机构有权要求有关部门依法查处；对严重侵害未成年人的行为或者造成严重社会影响的侵害未成年人权益的事件，未成年人保护工作机构可以督促有关部门十五个工作日内依法处理并作出书面答复：逾期不作出答复也不处理的，未成年人保护工作机构有权建议同级人民政府或者上级组织责令其改正，并追究相关单位和责任人的责任。

[第 25 条 · 严重侵害未成年人或造成严重社会影响的侵害权益事件 · 查看 Lean 形式化](抚顺市未成年人保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严重侵害未成年人或造成严重社会影响的侵害权益事件。模型采用工作日计时，表达保护机构行使督促后，超过十五个工作日且既未答复又未处理时的建议权。 -/
def mayRecommendMinorProtectionCorrection (seriousHarm seriousSocialImpact urged : Bool)
    (elapsedWorkdays : Nat) (writtenReply handled : Bool) : Bool :=
  (seriousHarm || seriousSocialImpact) && urged && decide (15 < elapsedWorkdays) &&
    !writtenReply && !handled

theorem overdueUnansweredRecommendationIffUnprocessed (days : Nat) (handled : Bool)
    (overdue : 15 < days) :
    mayRecommendMinorProtectionCorrection true false true days false handled = !handled := by
  simp [mayRecommendMinorProtectionCorrection, overdue]

example : mayRecommendMinorProtectionCorrection false true true 16 false false = true := by decide
example : mayRecommendMinorProtectionCorrection true false true 15 false false = false := by decide
example : mayRecommendMinorProtectionCorrection true false true 16 false true = false := by decide
```

</details>

> 第二十七条　违反本条例的规定，法律、法规已规定行政处罚的，从其规定：法律、法规没有处罚规定，人民政府应当依据管理职责责令其改正，视情节对有关责任人员给予行政处分。

[第 27 条 · 违反条例后的行政责任分流 · 查看 Lean 形式化](抚顺市未成年人保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反条例后的行政责任分流。法律、法规已有行政处罚规定的从其规定，无处罚规定时人民政府依管理职责责令改正。 -/
inductive MinorProtectionResponse where
  | followExistingPenalty
  | orderCorrection
  | neitherBranch
  deriving DecidableEq

def minorProtectionResponse (violation existingPenalty withinGovernmentDuties : Bool) :
    MinorProtectionResponse :=
  if violation then
    if existingPenalty then .followExistingPenalty
    else if withinGovernmentDuties then .orderCorrection
    else .neitherBranch
  else .neitherBranch

theorem existingPenaltyTakesPrecedence (withinGovernmentDuties : Bool) :
    minorProtectionResponse true true withinGovernmentDuties = .followExistingPenalty := by
  rfl

example : minorProtectionResponse true false true = .orderCorrection := by decide
example : minorProtectionResponse false true true = .neitherBranch := by decide
```

</details>

### [抚顺市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca)

索引公布日 2022-06-16，施行日 2022-10-01。

> 第二十五条　单位和个人应当遵从设置停车场（位）设施建设规划要求，不得将停车设施挪作他用，不得改变公共停车场为社会车辆提供停放服务的用途。

[第 25 条 · 停车设施用途 · 查看 Lean 形式化](抚顺市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车设施用途。同时核对规划、一般停车设施用途和公共停车场服务用途。 -/
def ParkingUseCompliant (followsPlan diverted publicLot changesPublicService : Bool) : Bool :=
  followsPlan && !diverted && !(publicLot && changesPublicService)

theorem public_service_conversion_fails (plan diverted : Bool) :
    ParkingUseCompliant plan diverted true true = false := by
  cases plan <;> cases diverted <;> decide

example : ParkingUseCompliant true false true false = true := by decide
example : ParkingUseCompliant true false true true = false := by decide
```

</details>

> 第二十八条　居民住宅区、学校周边停车设施无法满足停车需求的，市、县住房和城乡建设主管部门可以会同公安机关交通管理部门，在居民住宅区、学校周边街路设置临时停车区域、泊位，明示临时停放时段。

[第 28 条 · 住宅区或学校周边临时停车 · 查看 Lean 形式化](抚顺市机动车停车条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅区或学校周边临时停车。以周边停车供给不足为前提，核对市县住建主管部门是否会同交管部门设置并明示时段。 -/
def TemporaryParkingCompliant
    (nearHousing nearSchool insufficient housingAuthority trafficJoint hoursPosted : Bool) : Bool :=
  (nearHousing || nearSchool) && insufficient && housingAuthority && trafficJoint && hoursPosted

theorem unannounced_hours_fail (housing school shortage authority joint : Bool) :
    TemporaryParkingCompliant housing school shortage authority joint false = false := by
  simp [TemporaryParkingCompliant]

example : TemporaryParkingCompliant false true true true true true = true := by decide
example : TemporaryParkingCompliant true false false true true true = false := by decide
```

</details>

### [抚顺市机动车排气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ec9376d146f2)

索引公布日 2019-07-30，施行日 2019-07-30，修正说明所列抚顺市制定机关，档案题头机关有异，按2019年修正文本建模。

> 第一条　为防治机动车排气污染，保护和改善大气环境，保障人体健康，促进经济、环境和社会协调发展，根据《中华人民共和国大气污染防治法》和有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。防治排气污染、保护和改善大气环境、保障人体健康、促进经济环境社会协调发展为并列目的。 -/
def coversPurposes (prevention : Bool) (atmosphere : Bool) (health : Bool) (coordination : Bool) : Bool := prevention && atmosphere && health && coordination

theorem coversPurposes_criterion (prevention : Bool) (atmosphere : Bool) (health : Bool) (coordination : Bool) :
    coversPurposes prevention atmosphere health coordination = true ↔ (prevention && atmosphere && health && coordination) = true := by
  simp [coversPurposes]

example : coversPurposes true true true true = true := by decide
example : coversPurposes true true false true = false := by decide
```

</details>

> 第二条　本市市区内的机动车排气污染防治适用本条例。
> 本条例所称机动车，是指以燃油、燃气为动力能源或者辅助动力的各种车辆、非道路移动机械，铁路机车除外。
> 本条例所称机动车排气污染，是指机动车使用或者上路行驶向大气环境排放污染物所造成的污染。

[第 2 条 · 地域、机动车与污染定义 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域、机动车与污染定义。市区内适用。燃油或燃气提供主动力或辅助动力的车辆和非道路移动机械属于机动车，铁路机车除外。污染须系使用或上路行驶排放所造成。 -/
def exhaustPollutionInScope (urban : Bool) (vehicleOrNonroad : Bool) (fuelOrGasPower : Bool) (rail : Bool) (use : Bool) (road : Bool) (causedAtmosphericPollution : Bool) : Bool := urban && vehicleOrNonroad && fuelOrGasPower && !rail && (use || road) && causedAtmosphericPollution

theorem exhaustPollutionInScope_criterion (urban : Bool) (vehicleOrNonroad : Bool) (fuelOrGasPower : Bool) (rail : Bool) (use : Bool) (road : Bool) (causedAtmosphericPollution : Bool) :
    exhaustPollutionInScope urban vehicleOrNonroad fuelOrGasPower rail use road causedAtmosphericPollution = true ↔ (urban && vehicleOrNonroad && fuelOrGasPower && !rail && (use || road) && causedAtmosphericPollution) = true := by
  simp [exhaustPollutionInScope]

example : exhaustPollutionInScope true true true false false true true = true := by decide
example : exhaustPollutionInScope true true true true false true true = false := by decide
```

</details>

> 第三条　市生态环境行政主管部门负责对全市机动车排气污染防治工作实施统一监督管理。
> 公安、交通、市场监督管理等部门应当按照各自职责，对机动车排气污染防治实施监督管理。

[第 3 条 · 监管职责 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管职责。市生态环境主管部门统一监管，公安交通市场监督管理等部门按各自职责监管。 -/
def hasSupervisoryDuty (municipalEcology : Bool) (relevantDepartment : Bool) (withinDuties : Bool) : Bool := municipalEcology || (relevantDepartment && withinDuties)

theorem hasSupervisoryDuty_criterion (municipalEcology : Bool) (relevantDepartment : Bool) (withinDuties : Bool) :
    hasSupervisoryDuty municipalEcology relevantDepartment withinDuties = true ↔ (municipalEcology || (relevantDepartment && withinDuties)) = true := by
  simp [hasSupervisoryDuty]

example : hasSupervisoryDuty false true true = true := by decide
example : hasSupervisoryDuty false true false = false := by decide
```

</details>

> 第四条　市人民政府应当将机动车排气污染防治纳入环境保护规划、综合交通规划和环境保护目标责任内容，统筹机动车定期检验工作，鼓励具备资质的社会机构参与机动车检验，协调机动车排气污染防治工作，优先发展公共交通，推广使用低污染环保车型及清洁车用能源，减少机动车排气污染。

[第 4 条 · 市政府职责 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府职责。市政府须纳入三类规划责任内容、统筹定检、鼓励有资质机构参与、协调防治、优先公交并推广低污染车型与清洁车用能源。 -/
def fulfillsPlanningDuties (environmentPlan : Bool) (transportPlan : Bool) (environmentTargets : Bool) (coordinateInspections : Bool) (qualifiedParticipation : Bool) (coordinatePrevention : Bool) (prioritizeTransit : Bool) (promoteVehicles : Bool) (promoteEnergy : Bool) : Bool := environmentPlan && transportPlan && environmentTargets && coordinateInspections && qualifiedParticipation && coordinatePrevention && prioritizeTransit && promoteVehicles && promoteEnergy

theorem fulfillsPlanningDuties_criterion (environmentPlan : Bool) (transportPlan : Bool) (environmentTargets : Bool) (coordinateInspections : Bool) (qualifiedParticipation : Bool) (coordinatePrevention : Bool) (prioritizeTransit : Bool) (promoteVehicles : Bool) (promoteEnergy : Bool) :
    fulfillsPlanningDuties environmentPlan transportPlan environmentTargets coordinateInspections qualifiedParticipation coordinatePrevention prioritizeTransit promoteVehicles promoteEnergy = true ↔ (environmentPlan && transportPlan && environmentTargets && coordinateInspections && qualifiedParticipation && coordinatePrevention && prioritizeTransit && promoteVehicles && promoteEnergy) = true := by
  simp [fulfillsPlanningDuties]

example : fulfillsPlanningDuties true true true true true true true true true = true := by decide
example : fulfillsPlanningDuties true true false true true true true true true = false := by decide
```

</details>

> 第五条　任何单位和个人均有权对机动车排气污染行为进行投诉和举报。
> 对机动车排气污染防治做出显著成绩的单位和个人，由市人民政府给予表彰或者奖励。
> 预防与控制

[第 5 条 · 投诉举报和表彰奖励 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报和表彰奖励。单位、个人均可就排气污染行为投诉举报；单位或个人取得显著防治成绩，由市政府表彰或奖励。 -/
def eligibleForRecognition (unitOrIndividual : Bool) (significantContribution : Bool) : Bool := unitOrIndividual && significantContribution

theorem eligibleForRecognition_criterion (unitOrIndividual : Bool) (significantContribution : Bool) :
    eligibleForRecognition unitOrIndividual significantContribution = true ↔ (unitOrIndividual && significantContribution) = true := by
  simp [eligibleForRecognition]

example : eligibleForRecognition true true = true := by decide
example : eligibleForRecognition true false = false := by decide

def mayReportExhaustPollution (unitOrIndividual : Bool) (exhaustPollutionConduct : Bool) : Bool := unitOrIndividual && exhaustPollutionConduct

example : mayReportExhaustPollution true true = true := by decide
example : mayReportExhaustPollution true false = false := by decide
```

</details>

> 第六条　机动车向大气排放污染物不得超过国家和省规定的污染物排放标准。

[第 6 条 · 机动车大气污染物排放 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车大气污染物排放。对大气排放须同时满足国家、省污染物排放标准。 -/
def compliesWithEmissionCeilings (withinNational : Bool) (withinProvincial : Bool) : Bool := withinNational && withinProvincial

theorem compliesWithEmissionCeilings_criterion (withinNational : Bool) (withinProvincial : Bool) :
    compliesWithEmissionCeilings withinNational withinProvincial = true ↔ (withinNational && withinProvincial) = true := by
  simp [compliesWithEmissionCeilings]

example : compliesWithEmissionCeilings true true = true := by decide
example : compliesWithEmissionCeilings true false = false := by decide
```

</details>

> 第七条　禁止生产、销售不符合机动车污染物排放标准的机动车。

[第 7 条 · 生产销售禁令 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产销售禁令。生产或销售不符合机动车排放标准的机动车均被禁止。 -/
def prohibitedVehicleSupply (produce : Bool) (sell : Bool) (meetsStandard : Bool) : Bool := (produce || sell) && !meetsStandard

theorem prohibitedVehicleSupply_criterion (produce : Bool) (sell : Bool) (meetsStandard : Bool) :
    prohibitedVehicleSupply produce sell meetsStandard = true ↔ ((produce || sell) && !meetsStandard) = true := by
  simp [prohibitedVehicleSupply]

example : prohibitedVehicleSupply false true false = true := by decide
example : prohibitedVehicleSupply true false true = false := by decide
```

</details>

> 第八条　禁止不符合污染物排放标准的机动车进入二手车市场进行交易。

[第 8 条 · 二手车交易 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L166)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二手车交易。不符合排放标准的机动车不得进入二手车市场进行交易。 -/
def prohibitedSecondhandTrade (entersUsedMarket : Bool) (forTrade : Bool) (meetsStandard : Bool) : Bool := entersUsedMarket && forTrade && !meetsStandard

theorem prohibitedSecondhandTrade_criterion (entersUsedMarket : Bool) (forTrade : Bool) (meetsStandard : Bool) :
    prohibitedSecondhandTrade entersUsedMarket forTrade meetsStandard = true ↔ (entersUsedMarket && forTrade && !meetsStandard) = true := by
  simp [prohibitedSecondhandTrade]

example : prohibitedSecondhandTrade true true false = true := by decide
example : prohibitedSecondhandTrade true false false = false := by decide
```

</details>

> 第九条　报废机动车回收企业拆解报废机动车，应当采取有效措施，防治污染。
> 禁止报废机动车使用或者上路行驶。

[第 9 条 · 拆解污染与报废车使用 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L180)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆解污染与报废车使用。报废机动车回收企业拆解时必须采取有效防污措施；报废机动车不得使用或者上路。 -/
def violatesScrapRule (recycler : Bool) (dismantles : Bool) (effectivePrevention : Bool) (scrapped : Bool) (use : Bool) (road : Bool) : Bool := (recycler && dismantles && scrapped && !effectivePrevention) || (scrapped && (use || road))

theorem violatesScrapRule_criterion (recycler : Bool) (dismantles : Bool) (effectivePrevention : Bool) (scrapped : Bool) (use : Bool) (road : Bool) :
    violatesScrapRule recycler dismantles effectivePrevention scrapped use road = true ↔ ((recycler && dismantles && scrapped && !effectivePrevention) || (scrapped && (use || road))) = true := by
  simp [violatesScrapRule]

example : violatesScrapRule false false true true false true = true := by decide
example : violatesScrapRule true true true true false false = false := by decide
```

</details>

> 第十条　禁止生产、销售不符合国家标准的车用燃油。

[第 10 条 · 车用燃油 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L195)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车用燃油。禁止生产或销售不符合国家标准的车用燃油。 -/
def prohibitedFuelSupply (vehicleFuel : Bool) (produce : Bool) (sell : Bool) (meetsNational : Bool) : Bool := vehicleFuel && (produce || sell) && !meetsNational

theorem prohibitedFuelSupply_criterion (vehicleFuel : Bool) (produce : Bool) (sell : Bool) (meetsNational : Bool) :
    prohibitedFuelSupply vehicleFuel produce sell meetsNational = true ↔ (vehicleFuel && (produce || sell) && !meetsNational) = true := by
  simp [prohibitedFuelSupply]

example : prohibitedFuelSupply true true false false = true := by decide
example : prohibitedFuelSupply false true false false = false := by decide
```

</details>

> 第十一条　机动车所有人或者使用人应当定期维护和保养机动车，不得拆除、闲置在用机动车排气污染控制装置。

[第 11 条 · 维护保养与控制装置 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L209)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 维护保养与控制装置。所有人或者使用人须定期维护保养，不得拆除或闲置在用机动车排气污染控制装置。 -/
def violatesMaintenanceDuty (ownerOrUser : Bool) (regularMaintenance : Bool) (inUse : Bool) (removesControl : Bool) (idlesControl : Bool) : Bool := ownerOrUser && (!regularMaintenance || (inUse && (removesControl || idlesControl)))

theorem violatesMaintenanceDuty_criterion (ownerOrUser : Bool) (regularMaintenance : Bool) (inUse : Bool) (removesControl : Bool) (idlesControl : Bool) :
    violatesMaintenanceDuty ownerOrUser regularMaintenance inUse removesControl idlesControl = true ↔ (ownerOrUser && (!regularMaintenance || (inUse && (removesControl || idlesControl)))) = true := by
  simp [violatesMaintenanceDuty]

example : violatesMaintenanceDuty true true true false true = true := by decide
example : violatesMaintenanceDuty true true false true false = false := by decide
```

</details>

> 第十二条　对在用机动车实行机动车环保检验管理制度。
> 未进行机动车环保检验或者检验不合格的机动车，不得使用或者上路行驶。公安交通管理部门不予办理机动车安全技术定期检验手续。

[第 12 条 · 在用机动车环保检验 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L223)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在用机动车环保检验。未检或不合格者不得使用或上路，公安交通管理部门不予办理安全技术定检手续。 -/
def blocksUseAndSafetyInspection (environmentalTest : Bool) (passed : Bool) : Bool := !environmentalTest || !passed

theorem blocksUseAndSafetyInspection_criterion (environmentalTest : Bool) (passed : Bool) :
    blocksUseAndSafetyInspection environmentalTest passed = true ↔ (!environmentalTest || !passed) = true := by
  simp [blocksUseAndSafetyInspection]

example : blocksUseAndSafetyInspection false false = true := by decide
example : blocksUseAndSafetyInspection true true = false := by decide
```

</details>

> 第十三条　初次注册登记的机动车应当是列入国家发布的环保达标车型名录的机动车。列入该名录的，机动车环保检测机构免于机动车环保检验。未列入该名录的，公安交通管理部门不予办理机动车注册登记手续。

[第 13 条 · 初次注册登记及免检 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L238)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 初次注册登记及免检。初次登记时，列入国家发布环保达标车型名录的免于环保检验，未列入的公安交通管理部门不办理机动车注册登记。 -/
def blocksInitialRegistration (initialRegistration : Bool) (nationallyListed : Bool) : Bool := initialRegistration && !nationallyListed

theorem blocksInitialRegistration_criterion (initialRegistration : Bool) (nationallyListed : Bool) :
    blocksInitialRegistration initialRegistration nationallyListed = true ↔ (initialRegistration && !nationallyListed) = true := by
  simp [blocksInitialRegistration]

example : blocksInitialRegistration true false = true := by decide
example : blocksInitialRegistration true true = false := by decide

def exemptFromInitialEnvironmentalTest (initialRegistration : Bool) (nationallyListed : Bool) : Bool := initialRegistration && nationallyListed

example : exemptFromInitialEnvironmentalTest true true = true := by decide
example : exemptFromInitialEnvironmentalTest true false = false := by decide
```

</details>

> 第十四条　机动车由外地转入本市的，应当符合机动车污染物排放标准，在办理注册登记手续时，应当出具有效期内的环保检验合格证明。未提供环保检验合格证明的，公安交通管理部门不予办理机动车注册登记手续。

[第 14 条 · 外地机动车转入的注册登记条件 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外地机动车转入的注册登记条件。转入本市的机动车应当符合排放标准，并在办理注册登记时出具有效期内的环保检验合格证明 -/
def transferRegistrationConditions (meetsEmissionStandard hasValidInspectionProof : Bool) : Bool :=
  meetsEmissionStandard && hasValidInspectionProof

theorem transferWithoutValidProofFails (meetsEmissionStandard : Bool) :
    transferRegistrationConditions meetsEmissionStandard false = false := by
  cases meetsEmissionStandard <;> rfl

example : transferRegistrationConditions true true = true := by decide
example : transferRegistrationConditions true false = false := by decide
example : transferRegistrationConditions false true = false := by decide
```

</details>

> 第十五条　市人民政府可以根据大气环境质量状况、道路交通情况和不同类别机动车排气污染程度，对机动车采取限制通行区域、通行时间等交通管理措施。

[第 15 条 · 市政府交通管理裁量 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L257)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府交通管理裁量。市政府可以依据环境质量、道路交通状况与各类别机动车污染程度采取通行区域、时间等管制。 -/
def withinTrafficMeasureDiscretion (municipalGovernment : Bool) (considersAir : Bool) (considersRoads : Bool) (considersVehicleCategories : Bool) (trafficMeasure : Bool) : Bool := municipalGovernment && considersAir && considersRoads && considersVehicleCategories && trafficMeasure

theorem withinTrafficMeasureDiscretion_criterion (municipalGovernment : Bool) (considersAir : Bool) (considersRoads : Bool) (considersVehicleCategories : Bool) (trafficMeasure : Bool) :
    withinTrafficMeasureDiscretion municipalGovernment considersAir considersRoads considersVehicleCategories trafficMeasure = true ↔ (municipalGovernment && considersAir && considersRoads && considersVehicleCategories && trafficMeasure) = true := by
  simp [withinTrafficMeasureDiscretion]

example : withinTrafficMeasureDiscretion true true true true true = true := by decide
example : withinTrafficMeasureDiscretion true true false true true = false := by decide
```

</details>

> 第十六条　市生态环境行政主管部门应当会同公安、交通等部门建立机动车排气污染防治信息共享平台，定期向社会公布机动车排气污染检验情况。
> 检验与治理

[第 16 条 · 信息共享和检验公布 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L271)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息共享和检验公布。市生态环境主管部门应会同公安、交通等部门建立共享平台并定期向社会公布检验情况。 -/
def fulfillsDisclosureDuty (interdepartmentalPlatform : Bool) (regularPublicResults : Bool) : Bool := interdepartmentalPlatform && regularPublicResults

theorem fulfillsDisclosureDuty_criterion (interdepartmentalPlatform : Bool) (regularPublicResults : Bool) :
    fulfillsDisclosureDuty interdepartmentalPlatform regularPublicResults = true ↔ (interdepartmentalPlatform && regularPublicResults) = true := by
  simp [fulfillsDisclosureDuty]

example : fulfillsDisclosureDuty true true = true := by decide
example : fulfillsDisclosureDuty true false = false := by decide
```

</details>

> 第十七条　机动车环保检验分为环保定期检验、抽检和复检。
> 机动车环保检验执行国家和省颁布的排放标准和检验方法。

[第 17 条 · 环保检验分类、标准与方法 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L286)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环保检验分类、标准与方法。环保检验分定检、抽检、复检，并执行国家和省颁布的排放标准及检验方法。 -/
def validInspectionBasis (periodic : Bool) (spot : Bool) (retest : Bool) (nationalStandards : Bool) (provincialStandards : Bool) (nationalMethods : Bool) (provincialMethods : Bool) : Bool := (periodic || spot || retest) && nationalStandards && provincialStandards && nationalMethods && provincialMethods

theorem validInspectionBasis_criterion (periodic : Bool) (spot : Bool) (retest : Bool) (nationalStandards : Bool) (provincialStandards : Bool) (nationalMethods : Bool) (provincialMethods : Bool) :
    validInspectionBasis periodic spot retest nationalStandards provincialStandards nationalMethods provincialMethods = true ↔ ((periodic || spot || retest) && nationalStandards && provincialStandards && nationalMethods && provincialMethods) = true := by
  simp [validInspectionBasis]

example : validInspectionBasis false true false true true true true = true := by decide
example : validInspectionBasis false true false true true true false = false := by decide
```

</details>

> 第十八条　生态环境行政主管部门会同公安交通管理部门可以对在道路上行驶的排放明显可见污染物的机动车实施抽检。但不得妨碍道路交通安全。
> 生态环境行政主管部门可以在机动车停放地对机动车的污染物排放状况进行抽检。
> 机动车驾驶人应当配合机动车污染物排放检查工作。

[第 18 条 · 道路与停放地抽检 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L301)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路与停放地抽检。生态环境主管部门会同公安交通管理部门可抽检道路上行驶且排放明显可见污染物的机动车，不得妨碍道路交通安全；可在停放地抽检，驾驶人须配合排放检查。 -/
def spotCheckPermitted (environmentAgency : Bool) (road : Bool) (moving : Bool) (visible : Bool) (jointTrafficPolice : Bool) (impedesSafety : Bool) (parkingLocation : Bool) : Bool := environmentAgency && ((road && moving && visible && jointTrafficPolice && !impedesSafety) || parkingLocation)

theorem spotCheckPermitted_criterion (environmentAgency : Bool) (road : Bool) (moving : Bool) (visible : Bool) (jointTrafficPolice : Bool) (impedesSafety : Bool) (parkingLocation : Bool) :
    spotCheckPermitted environmentAgency road moving visible jointTrafficPolice impedesSafety parkingLocation = true ↔ (environmentAgency && ((road && moving && visible && jointTrafficPolice && !impedesSafety) || parkingLocation)) = true := by
  simp [spotCheckPermitted]

example : spotCheckPermitted true true true true true false false = true := by decide
example : spotCheckPermitted true true true true true true false = false := by decide

def mustCooperateWithEmissionInspection (driver : Bool) (emissionInspection : Bool) : Bool := driver && emissionInspection

example : mustCooperateWithEmissionInspection true true = true := by decide
example : mustCooperateWithEmissionInspection false true = false := by decide
```

</details>

> 第十九条　生态环境行政主管部门对机动车污染物排放进行抽检，应当当场出具抽检报告。

[第 19 条 · 当场出具报告 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L322)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 当场出具报告。生态环境主管部门抽检机动车污染物排放时，应当当场出具抽检报告。 -/
def violatesReportDuty (environmentAgency : Bool) (emissionSpotCheck : Bool) (reportOnSite : Bool) : Bool := environmentAgency && emissionSpotCheck && !reportOnSite

theorem violatesReportDuty_criterion (environmentAgency : Bool) (emissionSpotCheck : Bool) (reportOnSite : Bool) :
    violatesReportDuty environmentAgency emissionSpotCheck reportOnSite = true ↔ (environmentAgency && emissionSpotCheck && !reportOnSite) = true := by
  simp [violatesReportDuty]

example : violatesReportDuty true true false = true := by decide
example : violatesReportDuty true false false = false := by decide
```

</details>

> 第二十条　机动车经环保检验不符合机动车污染物排放标准的，生态环境行政主管部门责令限期维修治理并进行复检。
> 经维修治理仍无法达到制造当时污染物排放标准的，应当按照国家机动车报废制度予以报废。

[第 20 条 · 环保检验后的限期维修复检与报废 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环保检验后的限期维修复检与报废。环保检验不达标触发限期维修治理和复检，经过维修治理后仍达不到制造当时排放标准触发报废 -/
def repairOrderComplete (failed deadlineRepairOrdered retestOrdered : Bool) : Bool :=
  !failed || (deadlineRepairOrdered && retestOrdered)

def requiresScrappingAfterRepair (repairCompleted meetsOriginalStandard : Bool) : Bool :=
  repairCompleted && !meetsOriginalStandard

theorem noScrappingTriggerBeforeRepair (meetsOriginalStandard : Bool) :
    requiresScrappingAfterRepair false meetsOriginalStandard = false := rfl

example : repairOrderComplete true true true = true := by decide
example : repairOrderComplete true true false = false := by decide
example : repairOrderComplete true false true = false := by decide
example : requiresScrappingAfterRepair true false = true := by decide
example : requiresScrappingAfterRepair true true = false := by decide
```

</details>

> 第二十一条　从事机动车环保检验机构应当符合国家和省生态环境行政主管部门有关机动车环保检验机构管理的规定，并且通过省级市场监督管理部门的计量认证。
> 机动车环保检验机构不得在检验中弄虚作假。

[第 21 条 · 环保检验机构的资格与诚信 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L336)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环保检验机构的资格与诚信。机构须符合国家和省生态环境管理规定、通过省级市场监督管理部门计量认证，且不得作假。 -/
def inspectionInstitutionComplies (nationalRules : Bool) (provincialRules : Bool) (provincialCertification : Bool) (honest : Bool) : Bool := nationalRules && provincialRules && provincialCertification && honest

theorem inspectionInstitutionComplies_criterion (nationalRules : Bool) (provincialRules : Bool) (provincialCertification : Bool) (honest : Bool) :
    inspectionInstitutionComplies nationalRules provincialRules provincialCertification honest = true ↔ (nationalRules && provincialRules && provincialCertification && honest) = true := by
  simp [inspectionInstitutionComplies]

example : inspectionInstitutionComplies true true true true = true := by decide
example : inspectionInstitutionComplies true true false true = false := by decide
```

</details>

> 第二十二条　机动车所有人、使用人有权选择有资质的环保检验单位进行机动车环保定期检验。
> 有关部门及其工作人员不得指定机动车环保定期检验和维修治理单位，不得要求购买、使用指定的治理机动车污染产品。
> 法律责任

[第 22 条 · 定检选择及禁止指定 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L351)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定检选择及禁止指定。所有人、使用人有权选择有资质单位定检；有关部门及工作人员不得指定定检、维修治理单位，亦不得要求购买、使用指定治理产品。 -/
def violatesChoiceProtection (departmentOrStaff : Bool) (designatesInspector : Bool) (designatesRepair : Bool) (requiresPurchase : Bool) (requiresUse : Bool) : Bool := departmentOrStaff && (designatesInspector || designatesRepair || requiresPurchase || requiresUse)

theorem violatesChoiceProtection_criterion (departmentOrStaff : Bool) (designatesInspector : Bool) (designatesRepair : Bool) (requiresPurchase : Bool) (requiresUse : Bool) :
    violatesChoiceProtection departmentOrStaff designatesInspector designatesRepair requiresPurchase requiresUse = true ↔ (departmentOrStaff && (designatesInspector || designatesRepair || requiresPurchase || requiresUse)) = true := by
  simp [violatesChoiceProtection]

example : violatesChoiceProtection true false false false true = true := by decide
example : violatesChoiceProtection false true true true true = false := by decide

def mayChooseInspectionProvider (ownerOrUser : Bool) (qualifiedProvider : Bool) (periodicEnvironmentalInspection : Bool) : Bool := ownerOrUser && qualifiedProvider && periodicEnvironmentalInspection

example : mayChooseInspectionProvider true true true = true := by decide
example : mayChooseInspectionProvider true false true = false := by decide
```

</details>

> 第二十三条　违反本条例第七条规定，生产、销售不符合机动车污染物排放标准的机动车的，由生态环境行政主管部门责令停止违法行为，没收违法所得，并处违法所得1倍以下的罚款。

[第 23 条 · 违反第七条的责任 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L372)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第七条的责任。生态环境主管部门责令停止、没收违法所得并处不超过违法所得一倍罚款。 -/
def vehicleSupplyPenalty (produce : Bool) (sell : Bool) (meetsStandard : Bool) : Bool := (produce || sell) && !meetsStandard

theorem vehicleSupplyPenalty_criterion (produce : Bool) (sell : Bool) (meetsStandard : Bool) :
    vehicleSupplyPenalty produce sell meetsStandard = true ↔ ((produce || sell) && !meetsStandard) = true := by
  simp [vehicleSupplyPenalty]

example : vehicleSupplyPenalty false true false = true := by decide
example : vehicleSupplyPenalty false false false = false := by decide
def vehicleSupplyPenaltyFine (amount base : Nat) : Bool :=
  decide (0 ≤ amount ∧ amount ≤ base)

theorem vehicleSupplyPenalty_fine_upper (amount base : Nat)
    (h : vehicleSupplyPenaltyFine amount base = true) : amount ≤ base := by
  simpa [vehicleSupplyPenaltyFine] using (show 0 ≤ amount ∧ amount ≤ base from of_decide_eq_true h) |>.2

example : vehicleSupplyPenaltyFine 1 1 = true := by decide
example : vehicleSupplyPenaltyFine 600000 1 = false := by decide
```

</details>

> 第二十四条　违反本条例第九条规定，报废机动车使用或者上路行驶的，由公安交通管理部门责令依法办理注销登记，并处2000元罚款。

[第 24 条 · 违反第九条的责任 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L395)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第九条的责任。使用报废机动车或让其上路，由公安交通管理部门责令依法注销并处2000元罚款。 -/
def scrapUsePenalty (scrapped : Bool) (use : Bool) (road : Bool) : Bool := scrapped && (use || road)

theorem scrapUsePenalty_criterion (scrapped : Bool) (use : Bool) (road : Bool) :
    scrapUsePenalty scrapped use road = true ↔ (scrapped && (use || road)) = true := by
  simp [scrapUsePenalty]

example : scrapUsePenalty true false true = true := by decide
example : scrapUsePenalty false true true = false := by decide
def scrapUsePenaltyFine (amount _base : Nat) : Bool :=
  decide (2000 ≤ amount ∧ amount ≤ 2000)

theorem scrapUsePenalty_fine_upper (amount base : Nat)
    (h : scrapUsePenaltyFine amount base = true) : amount ≤ 2000 := by
  simpa [scrapUsePenaltyFine] using (show 2000 ≤ amount ∧ amount ≤ 2000 from of_decide_eq_true h) |>.2

example : scrapUsePenaltyFine 2000 1 = true := by decide
example : scrapUsePenaltyFine 600000 1 = false := by decide
```

</details>

> 第二十五条　违反本条例第十条规定，生产、销售不符合标准的机动车船和非道路移动机械用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂的，由县级以上市场监督管理部门责令改正，没收原材料、产品和违法所得，并处货值金额1倍以上3倍以下的罚款。

[第 25 条 · 违反第十条的责任 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L418)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十条的责任。生产、销售条文列明的不合标准燃料、油品、还原剂或添加剂，由县级以上市场监管部门责令改正，没收原材料、产品及违法所得，并按货值一至三倍罚款。 -/
def fuelProductPenalty (listedProduct : Bool) (produce : Bool) (sell : Bool) (meetsStandard : Bool) : Bool := listedProduct && (produce || sell) && !meetsStandard

theorem fuelProductPenalty_criterion (listedProduct : Bool) (produce : Bool) (sell : Bool) (meetsStandard : Bool) :
    fuelProductPenalty listedProduct produce sell meetsStandard = true ↔ (listedProduct && (produce || sell) && !meetsStandard) = true := by
  simp [fuelProductPenalty]

example : fuelProductPenalty true false true false = true := by decide
example : fuelProductPenalty true true false true = false := by decide
def fuelProductPenaltyFine (amount base : Nat) : Bool :=
  decide (base ≤ amount ∧ amount ≤ 3 * base)

theorem fuelProductPenalty_fine_upper (amount base : Nat)
    (h : fuelProductPenaltyFine amount base = true) : amount ≤ 3 * base := by
  simpa [fuelProductPenaltyFine] using (show base ≤ amount ∧ amount ≤ 3 * base from of_decide_eq_true h) |>.2

example : fuelProductPenaltyFine 1 1 = true := by decide
example : fuelProductPenaltyFine 600000 1 = false := by decide
```

</details>

> 第二十六条　违反本条例第十一条规定，擅自拆除、闲置在用机动车排气污染控制装置的，由生态环境行政主管部门责令限期改正，并处2000元罚款。

[第 26 条 · 违反第十一条的责任 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L441)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十一条的责任。擅自拆除或闲置在用机动车污染控制装置的，由生态环境主管部门限期改正并处2000元罚款。 -/
def controlDevicePenalty (unauthorized : Bool) (inUse : Bool) (removes : Bool) (idles : Bool) : Bool := unauthorized && inUse && (removes || idles)

theorem controlDevicePenalty_criterion (unauthorized : Bool) (inUse : Bool) (removes : Bool) (idles : Bool) :
    controlDevicePenalty unauthorized inUse removes idles = true ↔ (unauthorized && inUse && (removes || idles)) = true := by
  simp [controlDevicePenalty]

example : controlDevicePenalty true true false true = true := by decide
example : controlDevicePenalty false true true false = false := by decide
def controlDevicePenaltyFine (amount _base : Nat) : Bool :=
  decide (2000 ≤ amount ∧ amount ≤ 2000)

theorem controlDevicePenalty_fine_upper (amount base : Nat)
    (h : controlDevicePenaltyFine amount base = true) : amount ≤ 2000 := by
  simpa [controlDevicePenaltyFine] using (show 2000 ≤ amount ∧ amount ≤ 2000 from of_decide_eq_true h) |>.2

example : controlDevicePenaltyFine 2000 1 = true := by decide
example : controlDevicePenaltyFine 600000 1 = false := by decide
```

</details>

> 第二十七条　违反本条例第十二条规定，机动车未经环保检验合格使用或者上路行驶的，由生态环境行政主管部门责令限期改正，并处500元罚款。

[第 27 条 · 违反第十二条的责任 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L464)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十二条的责任。未经环保检验合格即使用或上路的，由生态环境主管部门限期改正并处罚500元。 -/
def untestedUsePenalty (passedEnvironmentalTest : Bool) (use : Bool) (road : Bool) : Bool := !passedEnvironmentalTest && (use || road)

theorem untestedUsePenalty_criterion (passedEnvironmentalTest : Bool) (use : Bool) (road : Bool) :
    untestedUsePenalty passedEnvironmentalTest use road = true ↔ (!passedEnvironmentalTest && (use || road)) = true := by
  simp [untestedUsePenalty]

example : untestedUsePenalty false false true = true := by decide
example : untestedUsePenalty false false false = false := by decide
def untestedUsePenaltyFine (amount _base : Nat) : Bool :=
  decide (500 ≤ amount ∧ amount ≤ 500)

theorem untestedUsePenalty_fine_upper (amount base : Nat)
    (h : untestedUsePenaltyFine amount base = true) : amount ≤ 500 := by
  simpa [untestedUsePenaltyFine] using (show 500 ≤ amount ∧ amount ≤ 500 from of_decide_eq_true h) |>.2

example : untestedUsePenaltyFine 500 1 = true := by decide
example : untestedUsePenaltyFine 600000 1 = false := by decide
```

</details>

> 第二十八条　违反本条例规定，未取得计量认证从事机动车环保检验的，由市场监督管理部门依法予以处罚。
> 违反本条例规定，机动车环保检验机构伪造排放检验结果或者出具虚假排放检验报告的，由生态环境行政主管部门没收违法所得，并处10万元以上50万元以下罚款；情节严重的，由市场监督管理部门取消其检验资格。

[第 28 条 · 检验机构违法责任 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L487)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检验机构违法责任。未取得计量认证而从事检验由市场监管部门依法处罚。伪造结果或出具虚假报告由生态环境主管部门没收违法所得并处十万元至五十万元罚款，严重时市场监管部门取消检验资格。 -/
def falseInspectionPenalty (inspectionInstitution : Bool) (fabricatedResult : Bool) (falseReport : Bool) : Bool := inspectionInstitution && (fabricatedResult || falseReport)

theorem falseInspectionPenalty_criterion (inspectionInstitution : Bool) (fabricatedResult : Bool) (falseReport : Bool) :
    falseInspectionPenalty inspectionInstitution fabricatedResult falseReport = true ↔ (inspectionInstitution && (fabricatedResult || falseReport)) = true := by
  simp [falseInspectionPenalty]

example : falseInspectionPenalty true false true = true := by decide
example : falseInspectionPenalty false true true = false := by decide
def falseInspectionPenaltyFine (amount _base : Nat) : Bool :=
  decide (100000 ≤ amount ∧ amount ≤ 500000)

theorem falseInspectionPenalty_fine_upper (amount base : Nat)
    (h : falseInspectionPenaltyFine amount base = true) : amount ≤ 500000 := by
  simpa [falseInspectionPenaltyFine] using (show 100000 ≤ amount ∧ amount ≤ 500000 from of_decide_eq_true h) |>.2

example : falseInspectionPenaltyFine 100000 1 = true := by decide
example : falseInspectionPenaltyFine 600000 1 = false := by decide

def cancelsInspectionQualification (inspectionInstitution : Bool) (fabricatedResult : Bool) (falseReport : Bool) (serious : Bool) : Bool := falseInspectionPenalty inspectionInstitution fabricatedResult falseReport && serious

example : cancelsInspectionQualification true false true true = true := by decide
example : cancelsInspectionQualification true false true false = false := by decide
```

</details>

> 第二十九条　有关行政主管部门及其工作人员违反本条例规定的，由同级人民政府或者上级主管部门依法给予行政处分；在机动车排气污染防治监督管理工作中滥用职权、徇私舞弊、玩忽职守，构成犯罪的，依法追究刑事责任。

[第 29 条 · 主管部门与工作人员责任 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L516)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门与工作人员责任。违反条例由同级政府或上级主管部门处分；在排气污染防治监管中滥权、徇私舞弊、玩忽职守且构成犯罪的依法追究刑责。 -/
def criminalAccountability (relevantDepartmentOrStaff : Bool) (withinSupervision : Bool) (abuse : Bool) (favoritism : Bool) (neglect : Bool) (constitutesCrime : Bool) : Bool := relevantDepartmentOrStaff && withinSupervision && (abuse || favoritism || neglect) && constitutesCrime

theorem criminalAccountability_criterion (relevantDepartmentOrStaff : Bool) (withinSupervision : Bool) (abuse : Bool) (favoritism : Bool) (neglect : Bool) (constitutesCrime : Bool) :
    criminalAccountability relevantDepartmentOrStaff withinSupervision abuse favoritism neglect constitutesCrime = true ↔ (relevantDepartmentOrStaff && withinSupervision && (abuse || favoritism || neglect) && constitutesCrime) = true := by
  simp [criminalAccountability]

example : criminalAccountability true true false true false true = true := by decide
example : criminalAccountability true true false true false false = false := by decide

def administrativeDisciplineApplies (relevantDepartmentOrStaff : Bool) (violatesOrdinance : Bool) : Bool := relevantDepartmentOrStaff && violatesOrdinance

example : administrativeDisciplineApplies true true = true := by decide
example : administrativeDisciplineApplies true false = false := by decide
```

</details>

> 第三十条　本市行政区域内建制镇的机动车排气污染防治，可以参照本条例执行。

[第 30 条 · 建制镇参照适用 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L535)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建制镇参照适用。市行政区域内的建制镇可就机动车排气污染防治参照该条例执行。 -/
def mayApplyByReference (withinCity : Bool) (establishedTown : Bool) (exhaustPrevention : Bool) : Bool := withinCity && establishedTown && exhaustPrevention

theorem mayApplyByReference_criterion (withinCity : Bool) (establishedTown : Bool) (exhaustPrevention : Bool) :
    mayApplyByReference withinCity establishedTown exhaustPrevention = true ↔ (withinCity && establishedTown && exhaustPrevention) = true := by
  simp [mayApplyByReference]

example : mayApplyByReference true true true = true := by decide
example : mayApplyByReference true false true = false := by decide
```

</details>

> 第三十一条　本条例自2011年3月1日起施行。

[第 31 条 · 何时开始施行 · 查看 Lean 形式化](抚顺市机动车排气污染防治条例.lean#L549)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。条文原定2011年3月1日起施行，以年月日编码比较起点及前日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveFrom (day : Nat) : Bool := decide (20110301 ≤ day)

theorem effectiveFrom_start (day : Nat) : effectiveFrom day = true ↔ 20110301 ≤ day := by
  simp [effectiveFrom]

example : effectiveFrom 20110301 = true := by decide
example : effectiveFrom 20110228 = false := by decide
```

</details>

### [抚顺市森林资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6)

索引公布日 2025-12-19，施行日 2026-03-12。

> 第二条　凡在本市行政区域内从事森林、林木的保护、培育、利用和森林、林木、林地的经营管理活动，均须遵守本条例。

[第 2 条 · 地域及活动范围 · 查看 Lean 形式化](抚顺市森林资源保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及活动范围。市域内森林、林木的保护、培育、利用及森林、林木、林地经营管理均适用。 -/
def forestryActivityInScope (withinCity : Bool) (forestOrTrees : Bool) (protection : Bool) (cultivation : Bool) (utilization : Bool) (forestTreesOrLand : Bool) (management : Bool) : Bool := withinCity && ((forestOrTrees && (protection || cultivation || utilization)) || (forestTreesOrLand && management))

theorem forestryActivityInScope_criterion (withinCity : Bool) (forestOrTrees : Bool) (protection : Bool) (cultivation : Bool) (utilization : Bool) (forestTreesOrLand : Bool) (management : Bool) :
    forestryActivityInScope withinCity forestOrTrees protection cultivation utilization forestTreesOrLand management = true ↔ (withinCity && ((forestOrTrees && (protection || cultivation || utilization)) || (forestTreesOrLand && management))) = true := by
  simp [forestryActivityInScope]

example : forestryActivityInScope true false false false false true true = true := by decide
example : forestryActivityInScope false true true true true true true = false := by decide
```

</details>

> 第十九条　用于矿藏勘查、开采的林地，由矿业权人承担生态修复责任，其矿山生态修复责任不因采矿权消灭而免除。未取得采矿许可证擅自采矿的或者超越批准的矿区范围采矿的，非法开采行为人除依法承担相应法律责任外，还应当承担生态修复责任；矿山地质环境治理恢复责任人灭失或者无法确认的，由矿山所在地的市、县（区）自然资源主管部门，使用经市、县（区）人民政府批准设立的政府专项资金进行治理恢复。

[第 19 条 · 第十九条末句 · 查看 Lean 形式化](抚顺市森林资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条末句。矿山地质环境治理恢复责任人灭失或无法确认时，由所在地自然资源主管部门使用经相应人民政府批准设立的专项资金进行治理恢复 -/
def publicRestorationRequired (responsiblePartyCeased identifiable : Bool) : Prop :=
  responsiblePartyCeased = true ∨ identifiable = false

theorem unidentifiableResponsibilityTriggersPublicRestoration (ceased : Bool) :
    publicRestorationRequired ceased false :=
  Or.inr rfl

example : publicRestorationRequired false false := Or.inr rfl
example : ¬ publicRestorationRequired false true := by
  unfold publicRestorationRequired
  decide
```

</details>

> 第二十八条　森林和林木的采伐实行限额管理。法律、法规规定不纳入森林采伐限额的林木和树木除外。
> 市、县（区）、乡（镇）人民政府不得突破上级人民政府下达的集体林五年森林采伐限额总量。在同一个五年计划期内，同一编限单位上年度结余限额可向以后各年度结转。
> 非林地上的农田防护林、防风固沙林、护路林、护岸护堤林和城镇林木等的更新采伐，由有关主管部门按照规定管理。

[第 28 条 · 第二十八条第二款 · 查看 Lean 形式化](抚顺市森林资源保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十八条第二款。同一五年计划期内，同一编限单位可以向以后各年度结转上年度结余限额，集体林五年采伐总量不得突破上级下达的限额 -/
def unusedQuotaCarryover (samePlan sameUnit : Bool) (unused : Nat) : Prop :=
  samePlan = true ∧ sameUnit = true ∧ 0 < unused

theorem carryoverRequiresSamePlanAndUnit
    (samePlan sameUnit : Bool) (unused : Nat)
    (eligible : unusedQuotaCarryover samePlan sameUnit unused) :
    samePlan = true ∧ sameUnit = true :=
  ⟨eligible.1, eligible.2.1⟩

example : unusedQuotaCarryover true true 3 := by
  unfold unusedQuotaCarryover
  decide
example : ¬ unusedQuotaCarryover false true 3 := by
  unfold unusedQuotaCarryover
  decide
```

</details>

> 第三十条　对下列林木优先安排采伐指标：
> （一）因病虫、火烧、风倒和雪压等灾害，需要及时清理的林木；
> （二）旨在加强森林保护和培育试验性质采伐的林木；
> （三）国家规定的其他应当优先安排采伐的林木。

[第 30 条 · 优先安排采伐指标 · 查看 Lean 形式化](抚顺市森林资源保护条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优先安排采伐指标。灾害后需要及时清理、为加强森林保护和培育作试验采伐、国家规定的其他优先情形均优先。 -/
def hasHarvestPriority (disaster : Bool) (urgentClearance : Bool) (protectionAndCultivationTrial : Bool) (nationalPriority : Bool) : Bool := (disaster && urgentClearance) || protectionAndCultivationTrial || nationalPriority

theorem hasHarvestPriority_criterion (disaster : Bool) (urgentClearance : Bool) (protectionAndCultivationTrial : Bool) (nationalPriority : Bool) :
    hasHarvestPriority disaster urgentClearance protectionAndCultivationTrial nationalPriority = true ↔ ((disaster && urgentClearance) || protectionAndCultivationTrial || nationalPriority) = true := by
  simp [hasHarvestPriority]

example : hasHarvestPriority true true false false = true := by decide
example : hasHarvestPriority true false false false = false := by decide
```

</details>

> 第四十一条　本条例自2026年3月12日起施行。

[第 41 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260312 day

theorem boundary : ¬ started 20260311 ∧ started 20260312 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [抚顺市殡葬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3)

国家库快照版本 4028abcc6127779301612865ecf524c3。

> 第六条　本市行政区域，除省人民政府批准的极偏远山区为土葬改革区以外，其他地区为实行火葬地区。

[第 6 条 · 全文 · 查看 Lean 形式化](抚顺市殡葬管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。本市实行火葬，省政府批准的极偏远山区土葬改革区例外。 -/
def cremationDistrict6 (inCity veryRemoteMountain provincialApproval : Bool) : Bool := inCity && !(veryRemoteMountain && provincialApproval)
theorem cremationDistrict6Positive : cremationDistrict6 true true false = true := rfl
example : cremationDistrict6 true true false = true := rfl
example : cremationDistrict6 true true true = false := rfl
```

</details>

> 第二十五条　建公墓、骨灰林、骨灰堂等殡仪设施，由建立单位向县、市民政部门申请，经县、市人民政府审核同意，并报请省民政厅批准，到当地工商行政管理部门办理营业执照。
> 建公益性墓地由村民委员会申请，经乡（镇）人民政府审核同意，县人民政府批准，报市民政局备案。

[第 25 条 · 第二十五条第二款 · 查看 Lean 形式化](抚顺市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十五条第二款。公益性墓地由村民委员会申请，经乡镇政府审核同意、县政府批准，报市民政局备案 -/
def publicCemeteryProcedure
    (villageApplied townshipAgreed countyApproved municipalFiled : Bool) : Prop :=
  villageApplied = true ∧ townshipAgreed = true ∧
    countyApproved = true ∧ municipalFiled = true

theorem publicCemeteryProcedureRequiresMunicipalFiling
    (village township county filing : Bool)
    (completed : publicCemeteryProcedure village township county filing) :
    filing = true :=
  completed.2.2.2

example : publicCemeteryProcedure true true true true := by
  unfold publicCemeteryProcedure
  decide
example : ¬ publicCemeteryProcedure true true true false := by
  unfold publicCemeteryProcedure
  decide
```

</details>

> 第三十二条　对火葬区域内擅自制作出售棺木、墓碑等土葬用品的，由民政部门会同工商行政管理部门处以违法所得1倍以上3倍以下罚款；对制作出售封建迷信丧葬用品和擅自制作出售花圈的，处以违法所得1倍以上3倍以下罚款。

[第 32 条 · 第三十二条第一分句 · 查看 Lean 形式化](抚顺市殡葬管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十二条第一分句。火葬区域内擅自制作出售土葬用品，由民政部门会同工商行政管理部门按违法所得一倍至三倍罚款 -/
def burialGoodsFineRange (cremationArea unauthorizedBurialGoodsBusiness : Bool)
    (proceeds fine : Nat) : Prop :=
  cremationArea = true ∧ unauthorizedBurialGoodsBusiness = true ∧
    proceeds ≤ fine ∧ fine ≤ 3 * proceeds

theorem burialGoodsFineHasMaximum (proceeds fine : Nat)
    (applicable : burialGoodsFineRange true true proceeds fine) :
    fine ≤ 3 * proceeds :=
  applicable.2.2.2

example : burialGoodsFineRange true true 10 30 := by
  unfold burialGoodsFineRange
  decide
example : ¬ burialGoodsFineRange true true 10 31 := by
  unfold burialGoodsFineRange
  decide
```

</details>

> 第三十五条　殡葬管理工作人员在执行公务中玩忽职守、徇私舞弊，由所在单位或者上级主管部门根据情节轻重给予行政处分，构成犯罪的依法追究刑事责任。

[第 35 条 · 行政处分 · 查看 Lean 形式化](抚顺市殡葬管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处分。工作人员执行公务中的玩忽职守、徇私舞弊由所在单位或上级主管部门按情节给予处分。 -/
def funeralEmployeeDiscipline35 (funeralOfficer officialDuty neglect favoritism employer superior : Bool) : Bool := funeralOfficer && officialDuty && (neglect || favoritism) && (employer || superior)
theorem funeralEmployeeDiscipline35Positive : funeralEmployeeDiscipline35 true true false true true false = true := rfl
example : funeralEmployeeDiscipline35 true true false true true false = true := rfl
example : funeralEmployeeDiscipline35 true true true false false false = false := rfl
def funeralCriminalReferral35 (officialMisconduct constitutesCrime : Bool) : Bool :=
  officialMisconduct && constitutesCrime
example : funeralCriminalReferral35 true false = false := rfl
example : funeralCriminalReferral35 true true = true := rfl
```

</details>

### [抚顺市水土保持条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d)

索引公布日 2016-11-11，施行日 2017-01-01。

> 第七条　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、土地开发整理等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中设置水土保持篇章，提出水土流失预防和治理的专项对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门意见。
> 未提出水土流失预防和治理的专项对策和措施，或者提出的专项对策和措施不符合要求的，规划审批机关应当要求其补充或者修改；不补充或者修改的，规划审批机关不予批准。

[第 7 条 · 第七条第二款规划审批 · 查看 Lean 形式化](抚顺市水土保持条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条第二款规划审批。对第一款所指可能造成水土流失的规划，未提出专项对策和措施，或者提出的内容不符合要求时，应当要求补充或者修改。不补充或者修改的，审批机关不予批准。 -/
inductive PlanMeasures where
  | missing | inadequate | adequate
  deriving DecidableEq

def requiresPlanCorrection (measures : PlanMeasures) : Bool :=
  decide (measures ≠ .adequate)

def planApprovalBarred (measures : PlanMeasures) (supplementedOrRevised : Bool) : Bool :=
  requiresPlanCorrection measures && !supplementedOrRevised

theorem missingMeasuresWithoutCorrectionBarApproval :
    planApprovalBarred .missing false = true := by decide

example : planApprovalBarred .inadequate false = true := by decide
example : planApprovalBarred .adequate false = false := by decide
example : planApprovalBarred .missing true = false := by decide
```

</details>

> 第十三条　对应当编制水土保持方案的生产建设项目，未编制水土保持方案或者水土保持方案未经水行政主管部门批准的，发展改革、国土资源、住建、交通等相关立项审批部门不予立项审批，生产建设项目不得开工建设。

[第 13 条 · 第十三条项目立项及开工 · 查看 Lean 形式化](抚顺市水土保持条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条项目立项及开工。应当编制水土保持方案的生产建设项目，缺少方案或者方案未经水行政主管部门批准时，不予立项审批并且不得开工。 -/
def projectRestrictions (planRequired hasPlan waterAuthorityApproved : Bool) : Bool × Bool :=
  let barred := planRequired && !(hasPlan && waterAuthorityApproved)
  (barred, barred)

theorem missingRequiredPlanBarsApprovalAndWork (waterAuthorityApproved : Bool) :
    projectRestrictions true false waterAuthorityApproved = (true, true) := by
  simp [projectRestrictions]

example : projectRestrictions true true false = (true, true) := by decide
example : projectRestrictions true true true = (false, false) := by decide
example : projectRestrictions false false false = (false, false) := by decide
```

</details>

> 第十四条　水土保持方案经批准后，生产建设项目有下列重大变化的，生产建设单位应当依法补充或者修改水土保持方案，并报原审批机关批准：
> （一）改变生产建设项目地点的；
> （二）生产建设项目占地面积或者挖填土石方总量超过原批准方案的百分之三十的；
> （三）公路、铁路以及供电、供气、供油、供排水等线型项目，线路横向变更二百米以上并且变更超过原批准方案的百分之三十的；
> （四）其他依法需要补充或者修改水土保持方案的。

[第 14 条 · 第十四条批准后重大变化 · 查看 Lean 形式化](抚顺市水土保持条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条批准后重大变化。已批准的生产建设项目方案出现地点改变，或者占地或土石方增幅严格超过百分之三十，或者线型项目横向变更达到二百米且变更比例严格超过百分之三十，或者有其他法定事由时，应补充或者修改并报原机关批准。幅度按同单位整数表示，原批准基数须为正。 -/
def increaseOverThirtyPercent (increase original : Nat) : Bool :=
  decide (0 < original ∧ 30 * original < 100 * increase)

def mustReviseAndResubmit (approved siteChanged linearProject otherLegalGround : Bool)
    (landIncrease originalLand earthIncrease originalEarth lateralMeters
      changedExtent originalExtent : Nat) : Bool :=
  approved && (siteChanged || increaseOverThirtyPercent landIncrease originalLand ||
    increaseOverThirtyPercent earthIncrease originalEarth ||
    (linearProject && decide (200 ≤ lateralMeters) &&
      increaseOverThirtyPercent changedExtent originalExtent) || otherLegalGround)

theorem exactlyTwoHundredMetersCanTriggerRevision (changed original : Nat)
    (positive : 0 < original) (over : 30 * original < 100 * changed) :
    mustReviseAndResubmit true false true false 0 100 0 100 200 changed original = true := by
  simp [mustReviseAndResubmit, increaseOverThirtyPercent, positive, over]

example : mustReviseAndResubmit true false true false 30 100 0 100 200 30 100 = false := by decide
example : mustReviseAndResubmit true false true false 0 100 0 100 199 31 100 = false := by decide
example : mustReviseAndResubmit true false false false 31 100 0 100 0 0 100 = true := by decide
example : mustReviseAndResubmit false true true false 31 100 0 100 200 31 100 = false := by decide
```

</details>

> 第十八条　建设公园、广场、人行道、露天停车场等市政设施，除必须的硬化措施外，应当种植林草，使用透水、蓄水新技术、新材料代替硬覆盖，通过雨水入渗增加土壤含水量，预防裸露地面的水土流失，改善生态环境。

[第 18 条 · 全文 · 查看 Lean 形式化](抚顺市水土保持条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。公园广场、人行道等非必要硬化部分采用种植及透水蓄水材料，预防水土流失。 -/
def municipalSurfaceProtection18 (listedMunicipalWork necessaryHardening plantCover permeableOrStorageMaterials : Bool) : Bool := listedMunicipalWork && !necessaryHardening && plantCover && permeableOrStorageMaterials
theorem municipalSurfaceProtection18Positive : municipalSurfaceProtection18 true false true true = true := rfl
example : municipalSurfaceProtection18 true false true true = true := rfl
example : municipalSurfaceProtection18 true true true true = false := rfl
```

</details>

> 第二十二条　开办生产建设项目或者从事其他生产建设活动，损坏水土保持设施、地貌植被，不能恢复原有水土保持功能的，应当按量、按价缴纳水土保持补偿费。
> 水土保持补偿费专项用于水土流失预防和治理，任何单位和个人不得截留、挤占和挪用。

[第 22 条 · 第二十二条第一款补偿费触发 · 查看 Lean 形式化](抚顺市水土保持条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条第一款补偿费触发。开办生产建设项目或者从事其他生产建设活动，造成条文所列设施、地貌植被损坏且无法恢复原有水土保持功能的，应按量、按价缴纳补偿费。 -/
def compensationRequired (productionOrConstruction statutoryDamage canRestoreFunction : Bool) :
    Bool :=
  productionOrConstruction && statutoryDamage && !canRestoreFunction

theorem restorableFunctionDoesNotTriggerFee (activity damage : Bool) :
    compensationRequired activity damage true = false := by
  simp [compensationRequired]

example : compensationRequired true true false = true := by decide
example : compensationRequired true false false = false := by decide
example : compensationRequired true true true = false := by decide
```

</details>

> 第二十三条　违反本条例第八条第一款规定的，由县级以上水行政主管部门责令停止违法行为，限期采取补救措施，没收违法所得，并按照下列标准处罚：
> （一）对个人取土、挖砂、采石二十立方米以下的处一千元罚款；超过二十立方米的处每立方米五十元罚款，罚款最高额度不得超过一万元；
> （二）对单位取土、挖砂、采石二百立方米以下的处二万元罚款；超过二百立方米的处每立方米一百元罚款，罚款最高额度不得超过二十万元。

[第 23 条 · 第二十三条罚款数额 · 查看 Lean 形式化](抚顺市水土保持条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条罚款数额。以违反第八条第一款为适用前提，在开采量以整立方米计时按个人、单位分别使用对应的定额及按量封顶档。 -/
inductive Excavator where
  | individual | organization

def excavationFine (actor : Excavator) (cubicMeters : Nat) : Nat :=
  match actor with
  | .individual => if cubicMeters ≤ 20 then 1000 else min 10000 (50 * cubicMeters)
  | .organization => if cubicMeters ≤ 200 then 20000 else min 200000 (100 * cubicMeters)

theorem individualFineCapsAboveTwoHundred (volume : Nat) (h : 200 < volume) :
    excavationFine .individual volume = 10000 := by
  have beyondFixed : ¬ volume ≤ 20 := by omega
  have reachesCap : 10000 ≤ 50 * volume := by omega
  simp [excavationFine, beyondFixed, Nat.min_eq_left reachesCap]

example : excavationFine .individual 20 = 1000 := by decide
example : excavationFine .individual 21 = 1050 := by decide
example : excavationFine .organization 200 = 20000 := by decide
example : excavationFine .organization 2001 = 200000 := by decide
```

</details>

### [抚顺市河道管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb)

国家库快照版本 4028abcc612777930161285f9e931ecb。

> 第七条　河道整治标准：浑河干流，大伙房水库下游至沈阳段为100年至300年一
> 遇洪水；大伙房水库以上浑河干流、永陵大桥以下苏子河干流为20年至50年一遇洪水；其他河流为5年至20年一遇洪水。
> 城市主要支流：章党河、东洲河、詹家河、抚西河、将军河、古城子河、拉古河、鲍家河、海新河、葛布东河、葛布西河城市段为100年一遇洪水；其他支流河为50年一遇洪水。

[第 7 条 · 条例所列河道分类与整治防洪标准 · 查看 Lean 形式化](抚顺市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例所列河道分类与整治防洪标准。以年一遇表示设计洪水重现期，区间含上下限，定值标准以相等表达。 -/
inductive RiverReach where
  | lowerHunToShenyang
  | upperHunOrLowerSuzi
  | otherRiver
  | listedUrbanTributary
  | otherTributary

def meetsFloodReturnPeriod : RiverReach → Nat → Prop
  | .lowerHunToShenyang, years => 100 ≤ years ∧ years ≤ 300
  | .upperHunOrLowerSuzi, years => 20 ≤ years ∧ years ≤ 50
  | .otherRiver, years => 5 ≤ years ∧ years ≤ 20
  | .listedUrbanTributary, years => years = 100
  | .otherTributary, years => years = 50

theorem lowerHunStandardExceedsUpperReachRange (years : Nat)
    (lowerReach : meetsFloodReturnPeriod .lowerHunToShenyang years) :
    ¬ meetsFloodReturnPeriod .upperHunOrLowerSuzi years := by
  intro upperReach
  have minimum : 100 ≤ years := lowerReach.1
  have maximum : years ≤ 50 := upperReach.2
  omega

example : meetsFloodReturnPeriod .lowerHunToShenyang 300 := by
  unfold meetsFloodReturnPeriod
  decide
example : ¬ meetsFloodReturnPeriod .upperHunOrLowerSuzi 51 := by
  unfold meetsFloodReturnPeriod
  decide
```

</details>

### [抚顺市法治宣传教育条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370)

索引公布日 2017-03-31，施行日 2017-07-01。

> 第二十条　对不执行本条例或者执行不力的地区、单位、部门，法治宣传教育工作主管部门可以给予批评，责令限期改正。对负有主要责任的人员，法治宣传教育领导机构依据有关规定予以处罚。

[第 20 条 · 第一句的主管部门处置权限 · 查看 Lean 形式化](抚顺市法治宣传教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句的主管部门处置权限。地区、单位或部门不执行本条例或执行不力时，主管部门可以给予批评并责令限期改正 -/
inductive ImplementingBody where
  | region | unit | department

def mayCriticizeAndOrderCorrection (_body : ImplementingBody)
    (competentAuthority nonImplementation inadequateImplementation : Bool) : Bool :=
  competentAuthority && (nonImplementation || inadequateImplementation)

theorem poorImplementationPermitsCorrectiveAction (body : ImplementingBody)
    (competentAuthority nonImplementation inadequateImplementation : Bool)
    (hAuthority : competentAuthority = true)
    (hIssue : nonImplementation = true ∨ inadequateImplementation = true) :
    mayCriticizeAndOrderCorrection body competentAuthority nonImplementation
      inadequateImplementation = true := by
  rcases hIssue with hMissing | hInadequate
  · simp [mayCriticizeAndOrderCorrection, hAuthority, hMissing]
  · simp [mayCriticizeAndOrderCorrection, hAuthority, hInadequate]

example : mayCriticizeAndOrderCorrection .department true false true = true := by decide
example : mayCriticizeAndOrderCorrection .region false true false = false := by decide
example : mayCriticizeAndOrderCorrection .unit true false false = false := by decide
```

</details>

### [抚顺市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285910c81870)

国家库快照版本 4028abcc612777930161285910c81870。

> 第一条　为了加强烟花爆竹燃放管理，保障公共安全和人民群众生命财产安全，营造良好的社会环境，根据国务院《烟花爆竹安全管理条例》和有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](抚顺市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例以加强燃放管理并保障公共安全和人民群众生命财产安全为目的。 -/
inductive Purpose1 where
  | management | publicSafety | lifeAndProperty | unrelated
def namedPurpose1 : Purpose1 → Bool
  | .management | .publicSafety | .lifeAndProperty => true
  | .unrelated => false
theorem protectsLifeAndProperty : namedPurpose1 .lifeAndProperty = true := rfl
example : namedPurpose1 .publicSafety = true := rfl
example : namedPurpose1 .unrelated = false := rfl
```

</details>

> 第二条　本市行政区域内烟花爆竹燃放管理适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](抚顺市烟花爆竹燃放管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。市行政区域内的烟花爆竹燃放管理适用本条例。 -/
def applies2 (inCity launchManagement : Bool) : Bool := inCity && launchManagement
theorem outsideFailsLocalScope (management : Bool) : applies2 false management = false := rfl
example : applies2 true true = true := rfl
example : applies2 true false = false := rfl
```

</details>

> 第五条　烟花爆竹零售网点的审批实行统一规划、合理布局、严格审批、确保安全的原则。
> 零售网点由安全生产监督管理部门会同公安机关、城市管理部门和供销合作社选址、布设。

[第 5 条 · 选址布设 · 查看 Lean 形式化](抚顺市烟花爆竹燃放管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选址布设。安监部门会同公安、城管、供销合作社选址布设。 -/
def jointSiting5 (workSafety police cityManagement cooperative : Bool) : Bool :=
  workSafety && police && cityManagement && cooperative
theorem cooperativeParticipationRequired (w p c : Bool) :
    jointSiting5 w p c false = false := by
  cases w <;> cases p <;> cases c <;> rfl
example : jointSiting5 true true true true = true := rfl
example : jointSiting5 true false true true = false := rfl
```

</details>

> 第七条　实行烟花爆竹限时燃放制度。
> 平时每日20时至次日6时禁止燃放烟花爆竹。
> 农历腊月二十三至正月十五每日6时至22时允许燃放烟花爆竹。其中，农历除夕和正月初一全天允许燃放烟花爆竹。

[第 7 条 · 限时制度 · 查看 Lean 形式化](抚顺市烟花爆竹燃放管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限时制度。农历除夕和正月初一为本条全天例外，其余时段分别按节期和平时判断。 -/
inductive Day7 where
  | ordinary | seasonal | eveOrFirst
def meetsTime7 (day : Day7) (hour : Nat) : Bool :=
  (hour < 24) && (match day with
    | .ordinary => (6 ≤ hour) && (hour < 20)
    | .seasonal => (6 ≤ hour) && (hour < 22)
    | .eveOrFirst => true)
theorem allValidHoursOnFestivalException (hour : Nat) (h : hour < 24) :
    meetsTime7 .eveOrFirst hour = true := by simp [meetsTime7, h]
example : meetsTime7 .ordinary 6 = true := by decide
example : meetsTime7 .seasonal 22 = false := by decide
```

</details>

> 第八条　经营性婚礼承办场所禁止燃放烟花爆竹。

[第 8 条 · 场所禁令 · 查看 Lean 形式化](抚顺市烟花爆竹燃放管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场所禁令。经营性婚礼承办场所适用本条燃放禁令。 -/
def prohibitedAtVenue8 (commercial hostsWeddings : Bool) : Bool := commercial && hostsWeddings
theorem commercialWeddingVenueCovered : prohibitedAtVenue8 true true = true := rfl
example : prohibitedAtVenue8 false true = false := rfl
example : prohibitedAtVenue8 true false = false := rfl
```

</details>

> 第九条　中、高考考试期间全天禁止燃放烟花爆竹。

[第 9 条 · 考试期间禁令 · 查看 Lean 形式化](抚顺市烟花爆竹燃放管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 考试期间禁令。中考、高考考试期间全天禁止燃放。 -/
def dayBan9 (schoolEntranceExam universityEntranceExam : Bool) : Bool :=
  schoolEntranceExam || universityEntranceExam
theorem entranceExamSufficesForBan (universityExam : Bool) :
    dayBan9 true universityExam = true := rfl
example : dayBan9 false true = true := rfl
example : dayBan9 false false = false := rfl
```

</details>

> 第十条　禁止在下列地点燃放烟花爆竹：
> （一）文物保护单位；
> （二）车站、码头等交通枢纽以及铁路线路安全保护区内；
> （三）易燃易爆物品生产、储存单位；
> （四）输变电设施安全保护区内；
> （五）医疗机构、幼儿园、中小学校、敬老院；
> （六）山林、草场等重点防火区；
> （七）商场、集贸市场等人员密集场所；
> （八）阳台、窗口、楼道、屋顶、桥梁、地下通道；
> （九）影剧院、歌舞厅等公共娱乐场所室内；
> （十）市、县（区）人民政府规定的禁止燃放烟花爆竹的其他地点。

[第 10 条 · 文保单位及地方指定地点 · 查看 Lean 形式化](抚顺市烟花爆竹燃放管理条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文保单位及地方指定地点。文物保护单位和市、县（区）政府规定的其他地点分别触发本条禁令。 -/
def selectedSiteBan10 (culturalRelic cityDesignated countyDesignated : Bool) : Bool :=
  cityDesignated || countyDesignated || culturalRelic
theorem cityDesignationTriggersSiteBan (relic county : Bool) :
    selectedSiteBan10 relic true county = true := rfl
example : selectedSiteBan10 true false false = true := rfl
example : selectedSiteBan10 false false false = false := rfl
```

</details>

> 第十一条　禁止以下列方式燃放烟花爆竹：
> （一）向他人、车辆、船舶、航空器、建筑物、市政设施、公共绿化地抛掷；
> （二）妨碍行人、车辆、船舶、航空器安全通行的方式；
> （三）其他危害公共安全和人身、财产安全的方式。

[第 11 条 · 第三项兜底禁令 · 查看 Lean 形式化](抚顺市烟花爆竹燃放管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项兜底禁令。其他危害公共安全和人身、财产安全的燃放方式适用本项禁令。 -/
def residualModeBan11 (other publicSafety personalSafety propertySafety : Bool) : Bool :=
  other && publicSafety && (personalSafety || propertySafety)
theorem publicAndPropertyDangerTriggersBan (personalSafety : Bool) :
    residualModeBan11 true true personalSafety true = true := by
  cases personalSafety <;> rfl
example : residualModeBan11 true true true false = true := rfl
example : residualModeBan11 false true true true = false := rfl
```

</details>

> 第十二条　禁止销售和燃放拉炮、划炮、摔炮、纸炮等摩擦类烟花爆竹。

[第 12 条 · 销售禁令 · 查看 Lean 形式化](抚顺市烟花爆竹燃放管理条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售禁令。本条禁止销售摩擦类烟花爆竹。 -/
def saleBan12 (isSale frictionClass : Bool) : Bool := isSale && frictionClass
theorem saleOfFrictionClassProhibited : saleBan12 true true = true := rfl
example : saleBan12 true false = false := rfl
example : saleBan12 false true = false := rfl
```

</details>

> 第十五条　烟花爆竹指定燃放地点由县（区）人民政府设立并向社会公告。

[第 15 条 · 指定地点设立及公告 · 查看 Lean 形式化](抚顺市烟花爆竹燃放管理条例.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定地点设立及公告。由县（区）政府设立指定地点并向社会公告。 -/
def designationProcedure15 (countyGovernment publicNotice : Bool) : Bool :=
  countyGovernment && publicNotice
theorem establishmentDoesNotSubstituteForNotice : designationProcedure15 true false = false := rfl
example : designationProcedure15 true true = true := rfl
example : designationProcedure15 false true = false := rfl
```

</details>

> 第十八条　未成年人燃放烟花爆竹，应当在其监护人或者其他成年人指导下燃放。

[第 18 条 · 未成年人指导要求 · 查看 Lean 形式化](抚顺市烟花爆竹燃放管理条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未成年人指导要求。未成年人燃放应由监护人或者其他成年人指导。 -/
def meetsGuidance18 (minor guardianGuidance otherAdultGuidance : Bool) : Bool :=
  !minor || guardianGuidance || otherAdultGuidance
theorem adultGuidanceSatisfiesRequirement (g : Bool) :
    meetsGuidance18 true g true = true := by cases g <;> rfl
example : meetsGuidance18 true true false = true := rfl
example : meetsGuidance18 true false false = false := rfl
```

</details>

> 第十九条　违反本条例第七条、第八条、第九条、第十条、第十一条规定燃放烟花爆竹的，由公安机关责令其停止燃放，并处五百元罚款；构成违反治安管理行为的，依法给予治安管理处罚。

[第 19 条 · 责令停止和罚款 · 查看 Lean 形式化](抚顺市烟花爆竹燃放管理条例.lean#L161)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令停止和罚款。违反第七至十一条燃放，由公安责令停止并处五百元罚款。 -/
def policeMeasures19 (violatedArticle : Nat) : Option (Bool × Nat) :=
  if 7 ≤ violatedArticle && violatedArticle ≤ 11 then some (true, 500) else none
theorem articleTwelveOutsidePenaltyList : policeMeasures19 12 = none := by decide
example : policeMeasures19 7 = some (true, 500) := by decide
example : policeMeasures19 6 = none := by decide
```

</details>

> 第二十条　违反本条例第十二条规定，国家机关、社会团体、企业事业单位及个体工商户举办庆典活动燃放焰火未经批准的，由公安机关责令停止燃放，对责任单位处一万元罚款。

[第 20 条 · 庆典审批及执法 · 查看 Lean 形式化](抚顺市烟花爆竹燃放管理条例.lean#L172)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 庆典审批及执法。对本条所列主体在庆典未经批准燃放焰火的情形，公安责令停止燃放，对责任单位罚款一万元。 -/
def celebrationMeasures20 (coveredOrganizer celebrationDisplay approved : Bool) :
    Option (Bool × Nat) :=
  if coveredOrganizer && celebrationDisplay && !approved then some (true, 10000) else none
theorem approvalDefeatsUnapprovedElement :
    celebrationMeasures20 true true true = none := rfl
example : celebrationMeasures20 true true false = some (true, 10000) := rfl
example : celebrationMeasures20 false true false = none := rfl
```

</details>

> 第二十一条　本条例自2012年1月1日起施行。

[第 21 条 · 何时开始施行 · 查看 Lean 形式化](抚顺市烟花爆竹燃放管理条例.lean#L185)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。自2012年1月1日起施行，以年月日整数编码比较合法日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def hasCommenced21 (date : Nat) : Bool := decide (20120101 ≤ date)
theorem effectiveDateBoundary :
    hasCommenced21 20120101 = true ∧ hasCommenced21 20111231 = false := by decide
example : hasCommenced21 20120102 = true := by decide
example : hasCommenced21 20111230 = false := by decide
```

</details>

### [抚顺市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514)

索引公布日 2024-10-10，施行日 2024-12-01。

> 第十条　未成立业主大会的物业管理区域，且经街道办事处或者乡镇人民政府指导后仍不能成立的物业管理区域，可以由街道办事处或者乡镇人民政府指导物业管理区域所在的居（村）民委员会临时代行业主委员会职责。

[第 10 条 · 居（村）民委员会临时代行 · 查看 Lean 形式化](抚顺市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居（村）民委员会临时代行。区分业主大会未成立、经街镇指导仍未成立以及街镇指导居（村）民委员会代行。 -/
def InterimCommitteeAllowed
    (assemblyExists establishmentGuidance stillUnable substitutionGuidance : Bool) : Bool :=
  !assemblyExists && establishmentGuidance && stillUnable && substitutionGuidance

theorem prior_guidance_required (existsAssembly unable replacement : Bool) :
    InterimCommitteeAllowed existsAssembly false unable replacement = false := by
  simp [InterimCommitteeAllowed]

example : InterimCommitteeAllowed false true true true = true := by decide
example : InterimCommitteeAllowed false false true true = false := by decide
```

</details>

> 第四十六条　业主大会决定自行管理或者选聘新物业服务人的，原物业服务人应当在物业服务合同解除或者终止20日前，向业主委员会或者在业主委员会的监督确认下向新选聘的物业服务人移交物业相关的资料和财物，办理完交接手续。

[第 46 条 · 原物业服务人交接 · 查看 Lean 形式化](抚顺市物业管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原物业服务人交接。业主大会决定自行管理或改聘时，核对交接完成、距合同解除或终止的天数以及接收主体。 -/
def PropertyHandoverCompliant
    (selfManagement newSelected completed toCommittee toNewProvider supervised : Bool)
    (daysBeforeEnd : Nat) : Bool :=
  !(selfManagement || newSelected) ||
    (completed && decide (20 ≤ daysBeforeEnd) &&
      (toCommittee || (newSelected && toNewProvider && supervised)))

theorem new_provider_requires_supervision_at_deadline (selfManagement supervised : Bool) :
    PropertyHandoverCompliant selfManagement true true false true supervised 20 = supervised := by
  cases selfManagement <;> cases supervised <;> decide

example : PropertyHandoverCompliant false true true false true true 20 = true := by decide
example : PropertyHandoverCompliant true false true true false false 19 = false := by decide
```

</details>

### [抚顺市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612)

索引公布日 2021-12-10，施行日 2022-05-01。

> 第四条　生活垃圾分为以下四类：
> （一）有害垃圾，指《国家危险废物名录》中的家庭源危险废物，包括灯管、药品、家用化学品和电池等；
> （二）可回收物，指适宜回收利用的生活垃圾，包括纸类、塑料、金属、玻璃、织物等；
> （三）厨余垃圾，指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等；
> （四）其他垃圾，指除有害垃圾、可回收物、厨余垃圾之外的生活垃圾。

[第 4 条 · 其他垃圾的分类边界 · 查看 Lean 形式化](抚顺市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他垃圾的分类边界。仅判断生活垃圾能否划入其他垃圾，其他垃圾排除有害垃圾、可回收物和厨余垃圾。 -/
def IsOtherDomesticWaste (domestic hazardous recyclable kitchen : Bool) : Bool :=
  domestic && !(hazardous || recyclable || kitchen)

theorem listed_category_excludes_other (domestic hazardous recyclable kitchen : Bool)
    (listed : (hazardous || recyclable || kitchen) = true) :
    IsOtherDomesticWaste domestic hazardous recyclable kitchen = false := by
  simp [IsOtherDomesticWaste, listed]

example : IsOtherDomesticWaste true false false false = true := by decide
example : IsOtherDomesticWaste true false true false = false := by decide
```

</details>

> 第四十条　本市实行生活垃圾分类管理督导员制度。
> 各县（区）人民政府，乡（镇）人民政府、街道办事处应当向社会公开招募生活垃圾分类管理督导员，参与生活垃圾分类投放过程的监督指导工作。
> 鼓励社会公益组织、志愿服务组织和志愿者参与生活垃圾分类的宣传、引导、督促和服务等活动。
> 法律责任

[第 40 条 · 生活垃圾分类管理督导员招募 · 查看 Lean 形式化](抚顺市生活垃圾分类管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类管理督导员招募。县区政府、乡镇政府和街道办负有向社会公开招募督导员以参加分类投放监督指导的义务。 -/
def SupervisorRecruitmentCompliant
    (countyDistrict township streetOffice recruited publicRecruitment forDisposalGuidance : Bool) : Bool :=
  !(countyDistrict || township || streetOffice) ||
    (recruited && publicRecruitment && forDisposalGuidance)

theorem closed_recruitment_fails (county township street recruited guidance : Bool)
    (covered : (county || township || street) = true) :
    SupervisorRecruitmentCompliant county township street recruited false guidance = false := by
  simp [SupervisorRecruitmentCompliant, covered]

example : SupervisorRecruitmentCompliant false false true true true true = true := by decide
example : SupervisorRecruitmentCompliant true false false true false true = false := by decide
```

</details>

### [抚顺市矿山地质环境保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73)

国家库快照版本 4028abcc61277793016127fe511c3f73。

> 第三条　矿山地质环境保护坚持积极保护、合理开发，预防为主、防治结合，谁开发谁保护、谁破坏谁治理、边开发边治理的原则。

[第 3 条 · 开发者保护与破坏者治理 · 查看 Lean 形式化](抚顺市矿山地质环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发者保护与破坏者治理。开发者承担保护责任，破坏者承担治理责任。 -/
def protectionDuties3 (develops damages : Bool) : List String :=
  (if develops then ["protect"] else []) ++ (if damages then ["restore"] else [])
theorem developerAndDamagerCarriesBothDuties :
    protectionDuties3 true true = ["protect", "restore"] := rfl
example : protectionDuties3 true false = ["protect"] := rfl
example : protectionDuties3 false true = ["restore"] := rfl
example : protectionDuties3 false false = [] := rfl
```

</details>

### [抚顺市红色资源保护利用条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1)

索引公布日 2023-11-24，施行日 2024-03-01。

> 第三条　本条例所称红色资源，是指中国共产党领导各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、纪念意义和教育意义的下列物质资源和精神资源：
> （一）重要机构、重要会议、重要事件、重要战斗的旧址、遗址、遗迹，重大工程及其设施等；
> （二）重要人物和具有重要影响力的英雄烈士的出生地、故居、旧居、活动地、殉难地等；
> （三）按照国家有关规定为纪念缅怀英烈专门修建的烈士陵园、烈士墓、烈士骨灰堂、烈士英名墙、纪念堂馆、纪念碑亭、纪念塔祠、纪念塑像、纪念广场等设施；
> （四）与前三项红色资源相关的代表性实物；
> （五）重要文件、报刊、著作、手（文）稿、标语、口述历史、回忆录等资料档案；
> （六）在不同历史时期形成的具有激发爱党爱国热情、坚定理想信念、激励斗争奋斗、促进创新创造的代表性精神资源；
> （七）其他具有代表性的红色资源。

[第 3 条 · 红色资源定义 · 查看 Lean 形式化](抚顺市红色资源保护利用条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色资源定义。形成时代须属四个规定时期之一，由中国共产党领导各族人民形成，兼具历史价值、纪念与教育意义并属列举的物质或精神资源类型。 -/
def qualifiesAsRedResource (listedEra : Bool) (partyLedAllEthnicGroups : Bool) (historicalValue : Bool) (commemorative : Bool) (educational : Bool) (listedType : Bool) : Bool := listedEra && partyLedAllEthnicGroups && historicalValue && commemorative && educational && listedType

theorem qualifiesAsRedResource_criterion (listedEra : Bool) (partyLedAllEthnicGroups : Bool) (historicalValue : Bool) (commemorative : Bool) (educational : Bool) (listedType : Bool) :
    qualifiesAsRedResource listedEra partyLedAllEthnicGroups historicalValue commemorative educational listedType = true ↔ (listedEra && partyLedAllEthnicGroups && historicalValue && commemorative && educational && listedType) = true := by
  simp [qualifiesAsRedResource]

example : qualifiesAsRedResource true true true true true true = true := by decide
example : qualifiesAsRedResource true true true false true true = false := by decide
```

</details>

> 第二十一条　红色资源展示利用应当综合运用传统方式和现代科技手段及时补充体现时代精神的展陈内容，打造融合政治性、思想性、艺术性、人民性、时代性的精品展陈。
> 红色资源展示内容和解说词应当征求相关部门的意见，经红色资源保护利用工作联席会议审核后，按照有关规定报经批准，确保展示内容和解说词准确、完整和权威。
> 红色资源的展示利用应当与抗联战斗经历、雷锋成长历程、新中国工业奠基、振兴发展、历史文化和旅游建设等有机融合。

[第 21 条 · 红色资源展陈的审查程序 · 查看 Lean 形式化](抚顺市红色资源保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色资源展陈的审查程序。依次核对相关部门意见征求、联席会议审核、依规报批，并分别记录三个环节时间。 -/
def ExhibitionProcedureCompliant (consulted reviewed approved : Bool)
    (consultTime reviewTime approvalTime : Nat) : Bool :=
  consulted && reviewed && approved &&
    decide (consultTime ≤ reviewTime) && decide (reviewTime ≤ approvalTime)

theorem review_after_approval_fails (consulted reviewed approved : Bool)
    (consultTime reviewTime approvalTime : Nat) (late : approvalTime < reviewTime) :
    ExhibitionProcedureCompliant consulted reviewed approved consultTime reviewTime approvalTime = false := by
  have unordered : ¬ reviewTime ≤ approvalTime := Nat.not_le_of_gt late
  simp [ExhibitionProcedureCompliant, unordered]

example : ExhibitionProcedureCompliant true true true 1 2 3 = true := by decide
example : ExhibitionProcedureCompliant true false true 1 2 3 = false := by decide
```

</details>

> 第二十四条　市人民政府应当统筹推进全市红色资源数字化建设，运用现代化信息技术，为公众提供红色资源信息共享服务（依法不予公开的除外）。

[第 24 条 · 红色资源公众共享 · 查看 Lean 形式化](抚顺市红色资源保护利用条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色资源公众共享。市人民政府应统筹推进数字化。公开共享环节对依法不公开的信息适用例外。 -/
def DigitalResourceDutiesMet (cityGovernment coordinated legallyWithheld shared : Bool) : Bool :=
  !cityGovernment || (coordinated && (legallyWithheld || shared))

theorem disclosure_exception_preserves_digitization (coordinated shared : Bool) :
    DigitalResourceDutiesMet true coordinated true shared = coordinated := by
  cases coordinated <;> cases shared <;> decide

example : DigitalResourceDutiesMet true true true false = true := by decide
example : DigitalResourceDutiesMet true true false false = false := by decide
```

</details>

### [抚顺市老年人权益保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1)

索引公布日 2006-09-28。

> 第十九条　七十周岁以上老年人持《高龄老年人优待证》，在本行政区域内可以享受下列待遇：
> （一）免费乘坐市内公共汽车和电铁客车；
> （二）在卫生部门所属医院或者老年人原单位医院就医，免收普诊挂号费；
> （三）公园、旅游景点对老年人免费或者优惠开放；
> （四）在影剧院、俱乐部、文化宫观看影剧（特殊演出除外），可以半价购买门票入场；
> （五）免费参观各类画展、摄影展、书法展和文物展；
> （六）免费使用收费厕所。

[第 19 条 · 第四项的观演门票优待 · 查看 Lean 形式化](抚顺市老年人权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项的观演门票优待。年满七十周岁、持高龄老年人优待证者在本行政区域内，于影剧院、俱乐部或文化宫观看影剧，可半价购票，特殊演出除外 -/
inductive PerformanceVenue where
  | theater | club | culturalPalace | other
  deriving DecidableEq

def eligibleForHalfPrice (age : Nat) (hasCard inJurisdiction : Bool)
    (venue : PerformanceVenue) (watchingFilmOrPlay specialPerformance : Bool) : Bool :=
  decide (70 ≤ age) && hasCard && inJurisdiction && decide (venue ≠ .other) &&
    watchingFilmOrPlay && !specialPerformance

theorem specialPerformanceExcludesHalfPrice (age : Nat) (hasCard inJurisdiction : Bool)
    (venue : PerformanceVenue) (watchingFilmOrPlay specialPerformance : Bool)
    (hSpecial : specialPerformance = true) :
    eligibleForHalfPrice age hasCard inJurisdiction venue watchingFilmOrPlay
      specialPerformance = false := by
  simp [eligibleForHalfPrice, hSpecial]

example : eligibleForHalfPrice 70 true true .theater true false = true := by decide
example : eligibleForHalfPrice 69 true true .theater true false = false := by decide
example : eligibleForHalfPrice 70 true true .club true true = false := by decide
```

</details>

### [抚顺市职工劳动权益保障条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91)

索引公布日 2023-11-24，施行日 2023-11-24。

> 第十六条　禁止用人单位及其管理人员非法强迫职工劳动，限制人身自由，或者殴打、侮辱、体罚、非法搜查身体及其他侵犯人身权利的行为。

[第 16 条 · 非法强迫职工劳动分支 · 查看 Lean 形式化](抚顺市职工劳动权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非法强迫职工劳动分支。用人单位及其管理人员禁止非法强迫职工劳动 -/
inductive EmploymentActor where
  | employer | employerManager | other
  deriving DecidableEq

def fallsUnderForcedLaborProhibition (actor : EmploymentActor)
    (employeeTarget unlawfulCompulsionToWork : Bool) : Bool :=
  decide (actor ≠ .other) && employeeTarget && unlawfulCompulsionToWork

theorem unlawfulForcedLaborProhibitedForEmployerAndManagers (actor : EmploymentActor)
    (employeeTarget unlawfulCompulsionToWork : Bool)
    (hActor : actor = .employer ∨ actor = .employerManager)
    (hEmployee : employeeTarget = true) (hCompulsion : unlawfulCompulsionToWork = true) :
    fallsUnderForcedLaborProhibition actor employeeTarget unlawfulCompulsionToWork = true := by
  rcases hActor with hEmployer | hManager
  · simp [fallsUnderForcedLaborProhibition, hEmployer, hEmployee, hCompulsion]
  · simp [fallsUnderForcedLaborProhibition, hManager, hEmployee, hCompulsion]

example : fallsUnderForcedLaborProhibition .employer true true = true := by decide
example : fallsUnderForcedLaborProhibition .other true true = false := by decide
example : fallsUnderForcedLaborProhibition .employerManager true false = false := by decide
```

</details>

### [抚顺市自主创新促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc)

国家库快照版本 4028abcc61277793016128190ec159dc。

> 第九条　鼓励企业独立或者联合其他企业、科研机构、高等学校建立技术研究中心、重点实验室等各类研究开发机构和技术创新组织，增加研究开发投入，开展技术创新活动。对新获批的国家、省、市级工程技术研究中心、重点实验室给予相应的资金资助。

[第 9 条 · 第二句 · 查看 Lean 形式化](抚顺市自主创新促进条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。新获批的国家、省、市级工程技术研究中心和重点实验室可获资金资助。 -/
def innovationFunding9 (newApproval national provincial municipal engineeringCenter keyLaboratory : Bool) : Bool := newApproval && (national || provincial || municipal) && (engineeringCenter || keyLaboratory)
theorem innovationFunding9Positive : innovationFunding9 true false true false false true = true := rfl
example : innovationFunding9 true false true false false true = true := rfl
example : innovationFunding9 false true true true true true = false := rfl
```

</details>

> 第十七条　建立和完善创新、创业的政策支持体系，创造有利的环境和条件，充分发挥自主创新人才作用。

[第 17 条 · 全文 · 查看 Lean 形式化](抚顺市自主创新促进条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。创新政策体系须支持创新创业、创造有利条件及发挥人才作用。 -/
def innovationPolicy17 (supportsInnovation supportsEntrepreneurship enablingConditions developsTalentRole : Bool) : Bool := supportsInnovation && supportsEntrepreneurship && enablingConditions && developsTalentRole
theorem innovationPolicy17Positive : innovationPolicy17 true true true true = true := rfl
example : innovationPolicy17 true true true true = true := rfl
example : innovationPolicy17 true false true true = false := rfl
```

</details>

> 第二十三条　制定扶持高新技术开发区、产业园区、大学科技园、战略性新兴产业集群等各类园区发展的优惠政策，提高基础设施配套水平和管理服务水平，发挥园区的引领、示范、聚集和辐射作用。

[第 23 条 · 全文 · 查看 Lean 形式化](抚顺市自主创新促进条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。针对列举园区制定扶持政策并提升基础设施配套及管理服务。 -/
def parkPolicy23 (highTechZone industrialPark universitySciencePark emergingIndustryCluster preferentialPolicy infrastructure managementService : Bool) : Bool := (highTechZone || industrialPark || universitySciencePark || emergingIndustryCluster) && preferentialPolicy && infrastructure && managementService
theorem parkPolicy23Positive : parkPolicy23 false false true false true true true = true := rfl
example : parkPolicy23 false false true false true true true = true := rfl
example : parkPolicy23 true false false false true false true = false := rfl
```

</details>

> 第二十八条　培育、发展技术市场，建立和完善技术经纪人制度、技术市场管理制度，构建公平竞争、规范有序的技术市场发展环境。

[第 28 条 · 全文 · 查看 Lean 形式化](抚顺市自主创新促进条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。技术市场制度须包含技术经纪人和市场管理制度并构建公平竞争秩序。 -/
def technologyMarketGovernance28 (cultivatesMarket brokerSystem marketManagement fairCompetition orderlyDevelopment : Bool) : Bool := cultivatesMarket && brokerSystem && marketManagement && fairCompetition && orderlyDevelopment
theorem technologyMarketGovernance28Positive : technologyMarketGovernance28 true true true true true = true := rfl
example : technologyMarketGovernance28 true true true true true = true := rfl
example : technologyMarketGovernance28 true false true true true = false := rfl
```

</details>

> 第三十一条　建立以政府投入为引导、企业投入为主体、社会资本广泛参与的多层次、多元化科技投入体系。
> 市、县、区财政用于科学技术经费的增长幅度，应高于本级财政经常性收入的增长幅度。
> 全市科技研究开发经费应逐年增长，占全市生产总值的比例应高于全省平均水平。

[第 31 条 · 第三十一条第二款 · 查看 Lean 形式化](抚顺市自主创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十一条第二款。市、县、区财政科学技术经费的增长幅度应严格高于本级财政经常性收入的增长幅度，模型采用同一精度的有符号整数表示增长幅度 -/
def fiscalScienceGrowthAboveRevenue (scienceGrowth revenueGrowth : Int) : Prop :=
  revenueGrowth < scienceGrowth

theorem equalGrowthFailsFundingRequirement (growth : Int) :
    ¬ fiscalScienceGrowthAboveRevenue growth growth :=
  Int.lt_irrefl growth

example : fiscalScienceGrowthAboveRevenue 12 10 := by
  unfold fiscalScienceGrowthAboveRevenue
  decide
example : ¬ fiscalScienceGrowthAboveRevenue 10 10 := by
  unfold fiscalScienceGrowthAboveRevenue
  decide
```

</details>

> 第三十九条　有下列行为之一的，除依法承担法律责任外，取消直接责任人员或者法人单位申报科学技术项目和科学技术奖励资格；情节严重的，一定期限内不得申请财政科学技术经费资助：
> (一)采取欺骗手段获取科学技术项目、财政科学技术经费或者科学技术奖励的；
> (二)采用剽窃、篡改、假冒等方式侵害他人专利权、著作权和其他科学技术成果，或者在自主创新活动中弄虚作假的；
> (三)阻挠或者故意规避政府有关部门依法对科学技术计划项目的监督、检查和验收，情节严重的；
> (四)泄露国家秘密和商业秘密的；
> (五)违反法律、法规规定的其他行为。

[第 39 条 · 第三十九条首段及第一项 · 查看 Lean 形式化](抚顺市自主创新促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十九条首段及第一项。直接责任人员或法人单位以欺骗手段获取科学技术项目、财政科学技术经费或科学技术奖励时，取消其科技项目和科技奖励申报资格 -/
def fraudDisqualification (directlyResponsible fraudulentProject
    fraudulentFunding fraudulentAward : Bool) : Prop :=
  directlyResponsible = true ∧
    (fraudulentProject = true ∨ fraudulentFunding = true ∨ fraudulentAward = true)

theorem fraudulentFundingTriggersDisqualification (project award : Bool) :
    fraudDisqualification true project true award :=
  ⟨rfl, Or.inr (Or.inl rfl)⟩

example : fraudDisqualification true false true false :=
  fraudulentFundingTriggersDisqualification false false
example : ¬ fraudDisqualification true false false false := by
  unfold fraudDisqualification
  decide
```

</details>

### [抚顺市节约能源条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207)

国家库快照版本 4028abcc6127779301612800a6c84207。

> 第七条　抚顺市节能监察中心（以下称节能监察机构）在市节能主管部门的领导下，具体负责节能方面的日常监督管理工作，依照本条例的授权实施行政处罚，并对县（区）节能工作实施业务指导。

[第 7 条 · 处罚授权 · 查看 Lean 形式化](抚顺市节约能源条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚授权。市节能监察中心负责日常监督和指导县区，并在条例授权内实施行政处罚。 -/
def energyInspectionPower7 (inspectionCenter authorizedByOrdinance administrativePenalty : Bool) : Bool := inspectionCenter && authorizedByOrdinance && administrativePenalty
theorem energyInspectionPower7Positive : energyInspectionPower7 true true true = true := rfl
example : energyInspectionPower7 true true true = true := rfl
example : energyInspectionPower7 true false true = false := rfl
```

</details>

> 第二十五条　节能监测机构的节能监测人员、重点用能单位的能源管理人员、用能单位主要耗能设备的操作人员，应当经培训和考核合格后上岗。

[第 25 条 · 受本条约束的三类岗位人员 · 查看 Lean 形式化](抚顺市节约能源条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受本条约束的三类岗位人员。节能监测人员、重点用能单位能源管理人员、用能单位主要耗能设备操作人员上岗前须接受培训并通过考核。 -/
inductive CoveredEnergyRole where
  | monitoringStaff
  | keyEnergyUserManager
  | majorEnergyEquipmentOperator

def meetsEnergyRolePrerequisites (_role : CoveredEnergyRole)
    (trained passedAssessment : Bool) : Bool :=
  trained && passedAssessment

theorem trainedWorkerReadyIffPassed (role : CoveredEnergyRole) (passedAssessment : Bool) :
    meetsEnergyRolePrerequisites role true passedAssessment = passedAssessment := by
  rfl

example : meetsEnergyRolePrerequisites .monitoringStaff true true = true := by decide
example : meetsEnergyRolePrerequisites .keyEnergyUserManager false true = false := by decide
```

</details>

### [抚顺市非税收入管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1)

国家库快照版本 4028abcc6127779301612801566342d1。

> 第二条　本条例所称非税收入，是指除税收以外，由各级国家机关、事业单位、代行政府职能的社会团体及其他组织依法利用政府权力、政府信誉、国家资源、国有资产或者提供特定公共服务、准公共服务取得并用于满足社会公共需要或者准公共需要的财政资金。包括：
> （一）行政事业性收费；
> （二）政府性基金；
> （三）罚没收入；
> （四）国有资源和国有资产有偿使用收入；
> （五）国有资本经营收入；
> （六）彩票公益金；
> （七）以政府名义接受的捐赠收入；
> （八）主管部门集中收入；
> （九）政府财政资金产生的利息收入；
> （十）其他非税收入。
> 社会保障基金、住房公积金不纳入政府非税收入管理范围。

[第 2 条 · 非税收入定义与排除项 · 查看 Lean 形式化](抚顺市非税收入管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非税收入定义与排除项。依法取得的非税财政资金须具备列明主体、取得渠道、公共或准公共用途并属法定收入类型；社会保障基金和住房公积金排除。 -/
def managedNonTaxRevenue (tax : Bool) (eligibleCollector : Bool) (authorizedSource : Bool) (lawful : Bool) (fiscalFunds : Bool) (publicOrQuasiPublicPurpose : Bool) (statutoryCategory : Bool) (socialSecurity : Bool) (housingFund : Bool) : Bool := !tax && eligibleCollector && authorizedSource && lawful && fiscalFunds && publicOrQuasiPublicPurpose && statutoryCategory && !socialSecurity && !housingFund

theorem managedNonTaxRevenue_criterion (tax : Bool) (eligibleCollector : Bool) (authorizedSource : Bool) (lawful : Bool) (fiscalFunds : Bool) (publicOrQuasiPublicPurpose : Bool) (statutoryCategory : Bool) (socialSecurity : Bool) (housingFund : Bool) :
    managedNonTaxRevenue tax eligibleCollector authorizedSource lawful fiscalFunds publicOrQuasiPublicPurpose statutoryCategory socialSecurity housingFund = true ↔ (!tax && eligibleCollector && authorizedSource && lawful && fiscalFunds && publicOrQuasiPublicPurpose && statutoryCategory && !socialSecurity && !housingFund) = true := by
  simp [managedNonTaxRevenue]

example : managedNonTaxRevenue false true true true true true true false false = true := by decide
example : managedNonTaxRevenue false true true true true true true true false = false := by decide
```

</details>

> 第十三条　收缴非税收入实行执收单位开票、银行代收制度。但法律、法规、规章规定可以当场收缴的除外。可以当场收缴非税收入的，执收单位应当在财政部门规定的时间内，将所收款项全部缴入财政部门指定的非税收入账户。

[第 13 条 · 非税收入收缴与合法当场收缴后的入账 · 查看 Lean 形式化](抚顺市非税收入管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非税收入收缴与合法当场收缴后的入账。一般应由执收单位开票、银行代收；法律、法规、规章允许当场收缴的，可当场收缴并在财政部门规定期限内足额缴入指定账户。 -/
def compliantNonTaxCollection (onSite onSiteAuthorized invoiced bankCollected onTime
    designatedAccount : Bool) (received deposited : Nat) : Bool :=
  if onSite then onSiteAuthorized && onTime && designatedAccount && decide (deposited = received)
  else invoiced && bankCollected

theorem authorizedTimelyDepositIffFullAmount (received deposited : Nat)
    (invoiced bankCollected : Bool) :
    compliantNonTaxCollection true true invoiced bankCollected true true received deposited =
      decide (deposited = received) := by
  rfl

example : compliantNonTaxCollection false false true true false false 100 0 = true := by decide
example : compliantNonTaxCollection true true false false true true 100 90 = false := by decide
example : compliantNonTaxCollection true false true true true true 100 100 = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [抚顺市体育市场管理条例](原文/抚顺市体育市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 6 条 · 制定编制主体](条文补录2201.lean#L12) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [8](抚顺市体育市场管理条例.lean#L11) · [第 9 条 · 并列依据核对](条文补录2301.lean#L12) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 13 条 · 并列行为核对](条文补录2301.lean#L26) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 16 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 17 条 · 义务](行为规范001.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L16) · [第 19 条 · 分项义务](条文补录301.lean#L14) · [第 20 条 · 及时办理](条文补录1201.lean#L26) · [第 21 条 · 限期指令核对](条文补录2601.lean#L12) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 24 条 · 处分对象及认定核对](条文补录14802.lean#L11) · [第 25 条 · 何时开始施行](条文补录14201.lean#L14) |
| [抚顺市促进旅游产业发展条例](原文/抚顺市促进旅游产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 并列三项任务](条文补录1101.lean#L13) · [第 6 条 · 规划方案核对](条文补录1401.lean#L13) · [第 7 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 8 条 · 阶段义务](条文补录501.lean#L15) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 10 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 11 条 · 鼓励事项](条文补录1501.lean#L26) · [第 12 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 14 条 · 鼓励事项](条文补录1501.lean#L40) · [第 15 条 · 层级履行核对](条文补录4701.lean#L13) · [第 16 条 · 规划方案核对](条文补录1401.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L23) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L27) · [20](抚顺市促进旅游产业发展条例.lean#L11) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L31) · [24](抚顺市促进旅游产业发展条例.lean#L32) · [第 25 条 · 义务](行为规范001.lean#L35) · [第 26 条 · 义务](行为规范001.lean#L39) · [第 27 条 · 义务](行为规范001.lean#L43) · [第 28 条 · 周期办理](条文补录1201.lean#L39) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 何时开始施行](条文补录14201.lean#L28) |
| [抚顺市促进民营经济发展条例](原文/抚顺市促进民营经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 7 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 8 条 · 支持事项](条文补录1501.lean#L54) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 13 条 · 并列两项任务](条文补录1101.lean#L26) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 16 条 · 办理程度核对](条文补录2501.lean#L13) · [第 17 条 · 并列两项任务](条文补录1101.lean#L39) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 20 条 · 义务](行为规范001.lean#L99) · [第 21 条 · 义务](行为规范001.lean#L103) · [第 22 条 · 义务](行为规范001.lean#L107) · [第 23 条 · 义务](行为规范001.lean#L111) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 25 条 · 任一情形](条文补录001.lean#L14) · [第 26 条 · 清单义务适用](条文补录2001.lean#L13) · [第 27 条 · 任一情形](条文补录001.lean#L33) · [第 28 条 · 任一情形](条文补录001.lean#L50) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 30 条 · 鼓励事项](条文补录1501.lean#L68) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 33 条 · 阶段义务](条文补录501.lean#L28) · [第 34 条 · 义务与禁止](条文补录601.lean#L14) · [第 35 条 · 分项禁止](条文补录301.lean#L33) · [第 36 条 · 可选申请及提议](条文补录3101.lean#L12) · [37](抚顺市促进民营经济发展条例.lean#L11) · [38](抚顺市促进民营经济发展条例.lean#L34) · [第 39 条 · 何时开始施行](条文补录14201.lean#L42) |
| [抚顺市制定地方性法规条例](原文/抚顺市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L59) · [第 4 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 6 条 · 办理程度核对](条文补录2501.lean#L26) · [第 7 条 · 主体许可行为](条文补录901.lean#L12) · [第 8 条 · 说明与告知内容核对](条文补录3001.lean#L12) · [第 9 条 · 阶段义务](条文补录501.lean#L41) · [第 10 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L15) · [第 16 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 17 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 18 条 · 派员职责核对](条文补录2801.lean#L26) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 21 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 24 条 · 过半数](条文补录101.lean#L13) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 26 条 · 条件义务](条文补录401.lean#L28) · [第 27 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 28 条 · 阶段义务](条文补录501.lean#L54) · [第 29 条 · 派员职责核对](条文补录2801.lean#L39) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 31 条 · 条件义务](条文补录401.lean#L41) · [第 32 条 · 阶段义务](条文补录501.lean#L67) · [第 33 条 · 报告报送要求](条文补录2401.lean#L11) · [第 34 条 · 可选行为记录](条文补录9901.lean#L12) · [第 35 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 36 条 · 并列行为核对](条文补录2301.lean#L40) · [第 37 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 38 条 · 过半数](条文补录101.lean#L26) · [第 39 条 · 主体许可行为](条文补录901.lean#L25) · [第 40 条 · 期限余量](数值规则.lean#L11) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 42 条 · 登记备案要求](条文补录2401.lean#L24) · [第 43 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 44 条 · 主体许可行为](条文补录901.lean#L38) · [第 45 条 · 决定审批主体](条文补录2201.lean#L25) · [第 46 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 47 条 · 过半数](条文补录101.lean#L42) · [第 48 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 49 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [50](抚顺市制定地方性法规条例.lean#L11) · [第 51 条 · 义务](行为规范001.lean#L118) · [第 52 条 · 阶段义务](条文补录501.lean#L80) · [第 53 条 · 何时开始施行](条文补录27401.lean#L14) |
| [抚顺市噪声污染防治条例](原文/抚顺市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L78) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 义务](行为规范001.lean#L125) · [第 7 条 · 逐年办理](条文补录1201.lean#L52) · [第 8 条 · 并列公开核对](条文补录2301.lean#L54) · [第 9 条 · 义务](行为规范001.lean#L129) · [第 10 条 · 公示公开要求](条文补录2401.lean#L37) · [第 11 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 13 条 · 义务](行为规范001.lean#L133) · [第 14 条 · 如实提供](条文补录1201.lean#L65) · [第 15 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L137) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L40) · [22](抚顺市噪声污染防治条例.lean#L11) · [第 23 条 · 明示途径核对](条文补录2701.lean#L12) · [第 24 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 25 条 · 条件许可行为](条文补录901.lean#L51) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 29 条 · 义务](行为规范001.lean#L141) · [第 30 条 · 义务](行为规范001.lean#L145) · [第 31 条 · 数量下限](条文补录101.lean#L55) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 34 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 36 条 · 法律法规转致](条文补录1001.lean#L39) · [第 37 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 39 条 · 何时开始施行](条文补录14201.lean#L56) |
| [抚顺市地方铁路管理条例](原文/抚顺市地方铁路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128617aec2097) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 职责分工事项](条文补录801.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L152) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 7 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 8 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 9 条 · 直接负责事项](条文补录801.lean#L71) · [第 10 条 · 条件义务](条文补录401.lean#L54) · [第 11 条 · 分句条件义务](条文补录601.lean#L27) · [第 12 条 · 全部条件](条文补录001.lean#L68) · [13](抚顺市地方铁路管理条例.lean#L11) · [第 14 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L9) · [第 15 条 · 依规办理核对](条文补录3801.lean#L26) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 17 条 · 并列原则核对](条文补录1401.lean#L39) · [第 18 条 · 义务](行为规范001.lean#L156) · [第 19 条 · 各级职责](条文补录701.lean#L27) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 21 条 · 分项禁止](条文补录301.lean#L94) · [第 22 条 · 责令事项核对](条文补录2601.lean#L26) · [第 23 条 · 罚款区间](条文补录001.lean#L86) · [第 24 条 · 限期指令核对](条文补录2601.lean#L40) · [第 25 条 · 罚款区间](数值规则.lean#L24) · [第 26 条 · 罚款区间](条文补录001.lean#L99) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 28 条 · 何时开始施行](条文补录14201.lean#L70) |
| [抚顺市城乡规划管理条例](原文/抚顺市城乡规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b) | 58 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 并列两项任务](条文补录1101.lean#L52) · [第 5 条 · 并列原则核对](条文补录1401.lean#L52) · [第 6 条 · 限定方式与禁止行为](条文补录13801.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L163) · [第 8 条 · 规划方案核对](条文补录1401.lean#L65) · [第 9 条 · 组织实施主体](条文补录2201.lean#L38) · [第 10 条 · 任一情形](条文补录001.lean#L116) · [第 11 条 · 任一情形](条文补录001.lean#L134) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 13 条 · 工作日数余量](条文补录001.lean#L150) · [第 14 条 · 条件义务](条文补录401.lean#L67) · [第 15 条 · 工作日数余量](条文补录001.lean#L169) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 17 条 · 事项发生阶段核对](条文补录7001.lean#L56) · [第 18 条 · 数量下限](条文补录101.lean#L68) · [第 19 条 · 条件义务](条文补录401.lean#L80) · [第 20 条 · 工作日数余量](条文补录001.lean#L189) · [第 21 条 · 条件禁止](条文补录401.lean#L93) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 23 条 · 期限余量](数值规则.lean#L37) · [第 24 条 · 条件义务](条文补录401.lean#L106) · [第 25 条 · 条件义务](条文补录401.lean#L119) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 27 条 · 规划方案核对](条文补录1401.lean#L78) · [第 28 条 · 阶段义务](条文补录501.lean#L93) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 31 条 · 任一情形](条文补录001.lean#L204) · [第 32 条 · 数量下限](条文补录101.lean#L84) · [33](抚顺市城乡规划管理条例.lean#L11) · [第 34 条 · 阶段义务](条文补录501.lean#L106) · [第 35 条 · 日数余量](条文补录001.lean#L225) · [第 36 条 · 义务](行为规范001.lean#L167) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 38 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 39 条 · 日数余量](条文补录001.lean#L247) · [第 40 条 · 日数余量](条文补录001.lean#L263) · [第 41 条 · 日数余量](条文补录001.lean#L279) · [第 42 条 · 日数余量](条文补录001.lean#L296) · [第 43 条 · 义务](行为规范001.lean#L171) · [44](抚顺市城乡规划管理条例.lean#L27) · [第 45 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 46 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 47 条 · 数量下限](条文补录101.lean#L98) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 49 条 · 主体权利行使](条文补录901.lean#L64) · [第 50 条 · 分句条件义务](条文补录601.lean#L40) · [第 51 条 · 列举情形之一](条文补录301.lean#L115) · [第 52 条 · 日数余量](条文补录001.lean#L312) · [第 53 条 · 限期指令核对](条文补录2601.lean#L54) · [第 54 条 · 罚款区间](条文补录001.lean#L325) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 56 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 58 条 · 何时开始施行](条文补录14201.lean#L84) |
| [抚顺市城市供水用水管理条例](原文/抚顺市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1) | 51 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 并列行为核对](条文补录2301.lean#L68) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L178) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 9 条 · 符合要求核对](条文补录3801.lean#L68) · [第 10 条 · 征求职责核对](条文补录2801.lean#L52) · [第 11 条 · 分句条件义务](条文补录601.lean#L53) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 14 条 · 并列行为核对](条文补录2301.lean#L82) · [第 15 条 · 条件禁令分支核对](条文补录3701.lean#L96) · [16](抚顺市城市供水用水管理条例.lean#L11) · [第 17 条 · 组织实施主体](条文补录2201.lean#L51) · [第 18 条 · 义务](行为规范001.lean#L182) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 20 条 · 条件义务](条文补录401.lean#L132) · [第 21 条 · 标准规范核对](条文补录1401.lean#L91) · [第 22 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 23 条 · 逐项履行和适用性核对](条文补录7901.lean#L44) · [第 24 条 · 分句条件义务](条文补录601.lean#L66) · [第 25 条 · 分项义务](条文补录301.lean#L139) · [第 26 条 · 提前量](条文补录101.lean#L110) · [第 27 条 · 分项义务](条文补录301.lean#L159) · [第 28 条 · 全部条件](条文补录001.lean#L338) · [第 29 条 · 工作日数余量](条文补录001.lean#L353) · [第 30 条 · 立即办理](条文补录1201.lean#L78) · [第 31 条 · 条件义务](条文补录401.lean#L145) · [第 32 条 · 制定编制主体](条文补录2201.lean#L64) · [第 33 条 · 期限余量](数值规则.lean#L51) · [第 34 条 · 条件许可行为](条文补录901.lean#L77) · [第 35 条 · 工作日数余量](条文补录001.lean#L366) · [第 36 条 · 禁止行为](条文补录001.lean#L379) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 38 条 · 罚款区间](条文补录001.lean#L397) · [第 39 条 · 罚款区间](条文补录001.lean#L410) · [第 40 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 41 条 · 罚款区间](条文补录001.lean#L424) · [第 42 条 · 罚款区间](条文补录001.lean#L437) · [第 43 条 · 罚款区间](条文补录001.lean#L450) · [第 44 条 · 罚款区间](条文补录001.lean#L463) · [第 45 条 · 限期指令核对](条文补录2601.lean#L68) · [第 46 条 · 数量上限](条文补录101.lean#L122) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 49 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 50 条 · 可选行为记录](条文补录9901.lean#L31) · [第 51 条 · 何时开始施行](条文补录14201.lean#L98) |
| [抚顺市城市供热条例](原文/抚顺市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbedd93ce3) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 并列原则核对](条文补录1401.lean#L104) · [第 6 条 · 分句条件禁止](条文补录601.lean#L79) · [第 7 条 · 条件禁止](条文补录401.lean#L158) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 10 条 · 义务](行为规范001.lean#L189) · [第 11 条 · 明示办理依据核对](条文补录6301.lean#L10) · [12](抚顺市城市供热条例.lean#L11) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 14 条 · 条件义务](条文补录401.lean#L171) · [第 15 条 · 条件义务](条文补录401.lean#L184) · [第 16 条 · 数量下限](条文补录101.lean#L134) · [第 17 条 · 义务](行为规范001.lean#L193) · [第 18 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [第 19 条 · 条件义务](条文补录401.lean#L197) · [第 20 条 · 全部条件](条文补录001.lean#L476) · [第 21 条 · 可选行为记录](条文补录9901.lean#L50) · [第 22 条 · 日数余量](条文补录001.lean#L499) · [第 23 条 · 任一情形](条文补录001.lean#L513) · [第 24 条 · 期限余量](数值规则.lean#L65) · [第 25 条 · 禁止行为](条文补录001.lean#L532) · [第 26 条 · 分项禁止](条文补录301.lean#L180) · [第 27 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 28 条 · 日数余量](条文补录001.lean#L551) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 30 条 · 义务](行为规范001.lean#L197) · [第 31 条 · 义务](行为规范001.lean#L201) · [第 32 条 · 条件义务](条文补录401.lean#L210) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 34 条 · 工作日数余量](条文补录001.lean#L564) · [第 35 条 · 分句条件义务](条文补录601.lean#L92) · [36](抚顺市城市供热条例.lean#L31) · [第 37 条 · 阶段义务](条文补录501.lean#L119) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 39 条 · 立即办理](条文补录1201.lean#L91) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 41 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 43 条 · 限期指令核对](条文补录2601.lean#L82) · [第 44 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 45 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 46 条 · 可选行为记录](条文补录9901.lean#L69) · [第 47 条 · 何时开始施行](条文补录14201.lean#L112) |
| [抚顺市城市公共汽车客运管理条例](原文/抚顺市城市公共汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L203) · [第 3 条 · 原则适用核对](条文补录3801.lean#L96) · [第 4 条 · 逐年活动指定周核对](条文补录11301.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 义务](行为规范001.lean#L208) · [第 7 条 · 当时履责分支核对](条文补录3701.lean#L110) · [8](抚顺市城市公共汽车客运管理条例.lean#L11) · [第 9 条 · 通知告知要求](条文补录2401.lean#L50) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 11 条 · 分句条件义务](条文补录601.lean#L118) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 14 条 · 全部条件](条文补录001.lean#L580) · [第 15 条 · 提前量](条文补录101.lean#L148) · [第 16 条 · 条件义务](条文补录401.lean#L223) · [第 17 条 · 义务](行为规范001.lean#L212) · [第 18 条 · 义务](行为规范001.lean#L216) · [第 19 条 · 分项义务](条文补录301.lean#L221) · [第 20 条 · 清单义务适用](条文补录2001.lean#L27) · [第 21 条 · 分项义务](条文补录301.lean#L242) · [第 22 条 · 义务](行为规范001.lean#L220) · [第 23 条 · 分项义务](条文补录301.lean#L263) · [第 24 条 · 提前量](条文补录101.lean#L161) · [第 25 条 · 并列三项任务](条文补录1101.lean#L65) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L103) · [27](抚顺市城市公共汽车客运管理条例.lean#L28) · [第 28 条 · 禁止行为](条文补录001.lean#L599) · [第 29 条 · 层级履行核对](条文补录4701.lean#L28) · [第 30 条 · 并列两项任务](条文补录1101.lean#L78) · [第 31 条 · 义务](行为规范001.lean#L224) · [第 32 条 · 义务](行为规范001.lean#L228) · [第 33 条 · 义务](行为规范001.lean#L232) · [第 34 条 · 罚款上限](条文补录101.lean#L172) · [第 35 条 · 罚款区间](数值规则.lean#L78) · [第 36 条 · 罚款区间](条文补录001.lean#L616) · [第 37 条 · 罚款区间](条文补录001.lean#L629) · [第 38 条 · 罚款上限](条文补录101.lean#L183) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 40 条 · 何时开始施行](条文补录001.lean#L643) |
| [抚顺市城市市容管理条例](原文/抚顺市城市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8d1c33978) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 明示工作方针与协调关系](条文补录25101.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 义务](行为规范001.lean#L239) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 9 条 · 义务](行为规范001.lean#L243) · [第 10 条 · 标准规范核对](条文补录1401.lean#L117) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 12 条 · 必经手续要求](条文补录3501.lean#L13) · [第 13 条 · 禁止行为](条文补录001.lean#L656) · [第 14 条 · 并列行为核对](条文补录2301.lean#L96) · [第 15 条 · 条件义务](条文补录401.lean#L236) · [第 16 条 · 禁止](行为规范001.lean#L247) · [第 17 条 · 并列行为核对](条文补录2301.lean#L110) · [第 18 条 · 禁止](行为规范001.lean#L251) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 20 条 · 条件禁止](条文补录401.lean#L249) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 22 条 · 分项义务](条文补录301.lean#L285) · [第 23 条 · 条件义务](条文补录401.lean#L262) · [第 24 条 · 任一情形](条文补录001.lean#L674) · [第 25 条 · 必经手续要求](条文补录3501.lean#L27) · [第 26 条 · 条件义务](条文补录401.lean#L275) · [第 27 条 · 条件义务](条文补录401.lean#L288) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 30 条 · 分项义务](条文补录301.lean#L303) · [第 31 条 · 条件义务](条文补录401.lean#L301) · [第 32 条 · 罚款区间](数值规则.lean#L91) · [33](抚顺市城市市容管理条例.lean#L11) · [34](抚顺市城市市容管理条例.lean#L30) · [第 35 条 · 罚款区间](条文补录001.lean#L693) · [第 36 条 · 责任承担和处理环节的核对](条文补录32301.lean#L8) · [第 37 条 · 义务](行为规范001.lean#L255) · [第 38 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 39 条 · 何时开始施行](条文补录14201.lean#L126) |
| [抚顺市城市环境卫生管理条例](原文/抚顺市城市环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 7 条 · 必经手续要求](条文补录3501.lean#L41) · [第 8 条 · 普遍禁止](条文补录701.lean#L40) · [第 9 条 · 分句条件义务](条文补录601.lean#L131) · [10](抚顺市城市环境卫生管理条例.lean#L11) · [第 11 条 · 及时办理](条文补录1201.lean#L117) · [第 12 条 · 禁止](行为规范001.lean#L262) · [第 13 条 · 并列禁止记录核对](条文补录10101.lean#L32) · [第 14 条 · 条件义务](条文补录401.lean#L314) · [第 15 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 18 条 · 禁止行为](条文补录001.lean#L706) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 20 条 · 并列行为核对](条文补录2301.lean#L124) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [22](抚顺市城市环境卫生管理条例.lean#L26) · [第 23 条 · 并列行为核对](条文补录2301.lean#L138) · [第 24 条 · 禁止](行为规范001.lean#L266) · [第 25 条 · 及时办理](条文补录1201.lean#L130) · [第 26 条 · 制定编制主体](条文补录2201.lean#L77) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 28 条 · 日数余量](条文补录001.lean#L723) · [第 29 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 30 条 · 罚款区间](数值规则.lean#L104) · [第 31 条 · 罚款区间](条文补录001.lean#L736) · [第 32 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 33 条 · 条件许可行为](条文补录901.lean#L90) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 36 条 · 何时开始施行](条文补录14201.lean#L140) |
| [抚顺市城市绿化管理条例](原文/抚顺市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec078e8997e8f) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L176) · [第 4 条 · 主语或事项与履行记录](条文补录14803.lean#L12) · [第 5 条 · 并列义务](条文补录401.lean#L327) · [第 6 条 · 禁止](行为规范001.lean#L273) · [第 7 条 · 分项义务](条文补录301.lean#L321) · [第 8 条 · 明确事项核对](条文补录3001.lean#L25) · [第 9 条 · 分句条件义务](条文补录601.lean#L144) · [第 10 条 · 义务](行为规范001.lean#L277) · [第 11 条 · 单项政策用词核对](条文补录14804.lean#L10) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 13 条 · 禁止](行为规范001.lean#L281) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 15 条 · 禁止](行为规范001.lean#L285) · [第 16 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 17 条 · 必经手续要求](条文补录3501.lean#L55) · [第 18 条 · 条件义务](条文补录401.lean#L340) · [第 19 条 · 任一情形](条文补录001.lean#L760) · [第 20 条 · 禁止行为](条文补录001.lean#L777) · [第 21 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [23](抚顺市城市绿化管理条例.lean#L11) · [第 24 条 · 任一情形](条文补录001.lean#L794) · [第 25 条 · 罚款区间](条文补录001.lean#L812) · [第 26 条 · 赔偿和致损归属核对](条文补录13701.lean#L11) · [第 27 条 · 罚款区间](数值规则.lean#L122) · [28](抚顺市城市绿化管理条例.lean#L27) · [第 29 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 30 条 · 条件许可行为](条文补录901.lean#L103) · [第 31 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L46) · [第 32 条 · 何时开始施行](条文补录14201.lean#L157) |
| [抚顺市城市道路管理条例](原文/抚顺市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L340) · [第 3 条 · 职责分工事项](条文补录801.lean#L191) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 8 条 · 鼓励事项](条文补录1501.lean#L82) · [第 9 条 · 日数余量](条文补录001.lean#L829) · [第 10 条 · 并列行为核对](条文补录2301.lean#L152) · [第 11 条 · 条件禁止](条文补录401.lean#L353) · [第 12 条 · 办理管理主体](条文补录2201.lean#L90) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 14 条 · 分项义务](条文补录301.lean#L357) · [第 15 条 · 条件授权分支核对](条文补录3701.lean#L124) · [第 16 条 · 并列行为核对](条文补录2301.lean#L166) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 19 条 · 指定事项与负责主体](条文补录19601.lean#L7) · [第 20 条 · 分句条件义务](条文补录601.lean#L170) · [第 21 条 · 禁止行为](条文补录001.lean#L843) · [第 22 条 · 批准或同意等前提](条文补录501.lean#L132) · [第 23 条 · 分项义务](条文补录301.lean#L377) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L156) · [25](抚顺市城市道路管理条例.lean#L11) · [第 26 条 · 数量上限](条文补录101.lean#L194) · [第 27 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L63) · [第 28 条 · 条件义务](条文补录401.lean#L366) · [29](抚顺市城市道路管理条例.lean#L34) · [第 30 条 · 日数余量](条文补录001.lean#L860) · [第 31 条 · 适用语境与禁止行为](条文补录13801.lean#L45) · [第 32 条 · 列举情形之一](条文补录301.lean#L398) · [第 33 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 34 条 · 义务](行为规范001.lean#L292) · [第 35 条 · 批准或同意等前提](条文补录501.lean#L145) · [第 36 条 · 罚款上限](条文补录101.lean#L205) · [第 37 条 · 罚款上限](条文补录101.lean#L219) · [第 38 条 · 罚款区间](条文补录001.lean#L875) · [第 39 条 · 罚款区间](条文补录001.lean#L890) · [第 40 条 · 罚款上限](条文补录101.lean#L230) · [第 41 条 · 罚款区间](数值规则.lean#L135) · [第 42 条 · 罚款上限](条文补录101.lean#L245) · [第 43 条 · 罚款上限](条文补录101.lean#L259) · [第 44 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 45 条 · 何时开始施行](条文补录14201.lean#L171) |
| [抚顺市客运出租汽车管理条例](原文/抚顺市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6d6283741) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 地域和事项](条文补录301.lean#L436) · [第 4 条 · 职责分工事项](条文补录801.lean#L221) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L310) · [第 7 条 · 阶段义务](条文补录501.lean#L158) · [第 8 条 · 支持事项](条文补录1501.lean#L96) · [第 9 条 · 全部条件](条文补录001.lean#L963) · [第 10 条 · 日数余量](条文补录001.lean#L982) · [第 11 条 · 分项义务](条文补录301.lean#L452) · [第 12 条 · 条件义务](条文补录401.lean#L379) · [13](抚顺市客运出租汽车管理条例.lean#L11) · [第 14 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 15 条 · 分项义务](条文补录301.lean#L473) · [第 16 条 · 禁止](行为规范001.lean#L314) · [第 17 条 · 义务](行为规范001.lean#L318) · [第 18 条 · 禁止行为与对象同案核对](条文补录7601.lean#L156) · [第 19 条 · 及时办理](条文补录1201.lean#L143) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 21 条 · 分项义务](条文补录301.lean#L495) · [第 22 条 · 分项义务](条文补录301.lean#L519) · [第 23 条 · 择一事由和适用性核对](条文补录7901.lean#L63) · [24](抚顺市客运出租汽车管理条例.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L322) · [第 26 条 · 规定要求核对](条文补录1401.lean#L130) · [第 27 条 · 义务](行为规范001.lean#L326) · [第 28 条 · 义务](行为规范001.lean#L330) · [第 29 条 · 日数余量](条文补录001.lean#L998) · [第 30 条 · 条件许可行为](条文补录901.lean#L116) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 32 条 · 罚款区间](数值规则.lean#L161) · [第 33 条 · 责令事项核对](条文补录2601.lean#L96) · [第 34 条 · 责令事项核对](条文补录2601.lean#L110) · [第 35 条 · 任一情形](条文补录001.lean#L1012) · [第 36 条 · 责令事项核对](条文补录2601.lean#L124) · [第 37 条 · 责令事项核对](条文补录2601.lean#L138) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 39 条 · 任一情形](条文补录001.lean#L1029) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 42 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 43 条 · 义务](行为规范001.lean#L334) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 45 条 · 何时开始施行](条文补录14201.lean#L185) |
| [抚顺市居家养老服务条例](原文/抚顺市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L545) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 直接负责事项](条文补录801.lean#L236) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 8 条 · 义务](行为规范001.lean#L341) · [9](抚顺市居家养老服务条例.lean#L11) · [第 10 条 · 阶段义务](条文补录501.lean#L171) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 12 条 · 条件义务](条文补录401.lean#L392) · [第 13 条 · 并列两项任务](条文补录1101.lean#L104) · [第 14 条 · 清单义务适用](条文补录2001.lean#L41) · [第 15 条 · 鼓励事项](条文补录1501.lean#L110) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 18 条 · 支持职责核对](条文补录2801.lean#L78) · [第 19 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 20 条 · 义务](行为规范001.lean#L345) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 22 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L31) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 24 条 · 并列两项任务](条文补录1101.lean#L117) · [第 25 条 · 并列两项任务](条文补录1101.lean#L130) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 27 条 · 义务](行为规范001.lean#L349) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 29 条 · 义务](行为规范001.lean#L353) · [第 30 条 · 义务](行为规范001.lean#L357) · [第 31 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 32 条 · 依规办理核对](条文补录3801.lean#L110) · [第 33 条 · 义务](行为规范001.lean#L361) · [第 34 条 · 并列两项任务](条文补录1101.lean#L143) · [第 35 条 · 义务](行为规范001.lean#L365) · [第 36 条 · 义务](行为规范001.lean#L369) · [第 37 条 · 义务](行为规范001.lean#L373) · [第 38 条 · 义务](行为规范001.lean#L377) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 42 条 · 何时开始施行](条文补录001.lean#L1048) |
| [抚顺市志愿服务条例](原文/抚顺市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 职责分工事项](条文补录801.lean#L251) · [第 5 条 · 鼓励事项](条文补录1501.lean#L124) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 7 条 · 配合职责核对](条文补录2801.lean#L91) · [第 8 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L155) · [10](抚顺市志愿服务条例.lean#L66) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [12](抚顺市志愿服务条例.lean#L11) · [第 13 条 · 清单权利适用](条文补录2001.lean#L55) · [第 14 条 · 清单义务适用](条文补录2001.lean#L69) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 16 条 · 义务](行为规范001.lean#L50) · [第 17 条 · 条件许可行为](条文补录901.lean#L129) · [18](抚顺市志愿服务条例.lean#L36) · [第 19 条 · 办理场合与履行记录](条文补录10701.lean#L48) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 22 条 · 并列行为核对](条文补录2301.lean#L194) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 24 条 · 主体许可行为](条文补录901.lean#L142) · [第 25 条 · 加强工作](条文补录1701.lean#L12) · [第 26 条 · 何时开始施行](条文补录14201.lean#L199) |
| [抚顺市技术市场管理条例](原文/抚顺市技术市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f645763698) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 4 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [5](抚顺市技术市场管理条例.lean#L11) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 8 条 · 并列行为核对](条文补录2301.lean#L208) · [第 9 条 · 签署事项核对](条文补录3001.lean#L38) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 11 条 · 期限余量](数值规则.lean#L174) · [第 12 条 · 禁止](行为规范001.lean#L384) · [第 13 条 · 可选行为记录](条文补录9901.lean#L88) · [第 14 条 · 禁止行为](条文补录001.lean#L1061) · [第 15 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 16 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [18](抚顺市技术市场管理条例.lean#L33) · [第 19 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 22 条 · 何时开始施行](条文补录14201.lean#L213) |
| [抚顺市排水管理条例](原文/抚顺市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfaa79ca0a57) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 适用范围的明文例外](条文补录11501.lean#L12) · [3](抚顺市排水管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L266) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 6 条 · 义务](行为规范001.lean#L391) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 8 条 · 层级履行核对](条文补录4701.lean#L58) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 10 条 · 分句条件禁止](条文补录601.lean#L222) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 12 条 · 条件禁止](条文补录401.lean#L405) · [第 13 条 · 规划方案核对](条文补录1401.lean#L143) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 15 条 · 日数余量](条文补录001.lean#L1080) · [第 16 条 · 条件义务](条文补录401.lean#L418) · [第 17 条 · 分项义务](条文补录301.lean#L561) · [第 18 条 · 直接负责事项](条文补录801.lean#L281) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 21 条 · 条件义务](条文补录401.lean#L431) · [第 22 条 · 并列行为核对](条文补录2301.lean#L222) · [第 23 条 · 办理程度核对](条文补录2501.lean#L117) · [24](抚顺市排水管理条例.lean#L35) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 26 条 · 条件义务](条文补录401.lean#L444) · [第 27 条 · 事前手续条件分支](条文补录3501.lean#L69) · [28](抚顺市排水管理条例.lean#L71) · [第 29 条 · 并列义务](条文补录401.lean#L457) · [第 30 条 · 义务](行为规范001.lean#L395) · [第 31 条 · 规定要求核对](条文补录1401.lean#L156) · [第 32 条 · 禁止](行为规范001.lean#L399) · [第 33 条 · 条件义务](条文补录401.lean#L470) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 35 条 · 罚款区间](数值规则.lean#L187) · [第 36 条 · 罚款区间](条文补录001.lean#L1093) · [第 37 条 · 罚款区间](条文补录001.lean#L1106) · [第 38 条 · 罚款区间](条文补录001.lean#L1119) · [第 39 条 · 何时开始施行](条文补录14201.lean#L227) |
| [抚顺市政务数据资源共享开放条例](原文/抚顺市政务数据资源共享开放条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 4 条 · 并列原则核对](条文补录1401.lean#L169) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 6 条 · 直接负责事项](条文补录801.lean#L296) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [8](抚顺市政务数据资源共享开放条例.lean#L41) · [第 9 条 · 鼓励事项](条文补录1501.lean#L138) · [第 10 条 · 及时办理](条文补录1201.lean#L156) · [第 11 条 · 完整前件与应办分支](条文补录14801.lean#L11) · [第 12 条 · 直接负责事项](条文补录801.lean#L311) · [第 13 条 · 直接负责事项](条文补录801.lean#L326) · [第 14 条 · 直接负责事项](条文补录801.lean#L341) · [第 15 条 · 直接负责事项](条文补录801.lean#L356) · [第 16 条 · 直接负责事项](条文补录801.lean#L371) · [第 17 条 · 直接负责事项](条文补录801.lean#L386) · [第 18 条 · 直接负责事项](条文补录801.lean#L401) · [第 19 条 · 办理管理主体](条文补录2201.lean#L103) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 21 条 · 期限余量](数值规则.lean#L200) · [22](抚顺市政务数据资源共享开放条例.lean#L11) · [23](抚顺市政务数据资源共享开放条例.lean#L55) · [第 24 条 · 工作日数余量](条文补录001.lean#L1132) · [第 25 条 · 义务](行为规范001.lean#L406) · [第 26 条 · 会同办理](条文补录1201.lean#L169) · [第 27 条 · 义务](行为规范001.lean#L410) · [第 28 条 · 义务](行为规范001.lean#L414) · [第 29 条 · 义务](行为规范001.lean#L418) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 31 条 · 何时开始施行](条文补录14201.lean#L241) |
| [抚顺市文明行为促进条例](原文/抚顺市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L581) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 分项义务](条文补录301.lean#L597) · [第 5 条 · 职责分工事项](条文补录801.lean#L416) · [第 6 条 · 鼓励事项](条文补录1501.lean#L152) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 8 条 · 逐项履行和适用性核对](条文补录7901.lean#L80) · [第 9 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 10 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 11 条 · 义务](行为规范001.lean#L425) · [第 12 条 · 义务](行为规范001.lean#L429) · [第 13 条 · 分项义务](条文补录301.lean#L620) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 15 条 · 鼓励事项](条文补录1501.lean#L166) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 17 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 18 条 · 鼓励事项](条文补录1501.lean#L180) · [第 19 条 · 并列义务](条文补录401.lean#L483) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 21 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L209) · [23](抚顺市文明行为促进条例.lean#L64) · [第 24 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 25 条 · 义务](行为规范001.lean#L433) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [27](抚顺市文明行为促进条例.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L437) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 30 条 · 罚款区间](数值规则.lean#L216) · [第 31 条 · 何时开始施行](条文补录14201.lean#L255) |
| [抚顺市未成年人保护条例](原文/抚顺市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 未满周岁](条文补录101.lean#L286) · [第 3 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L641) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 6 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 8 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L444) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 12 条 · 两项禁止](条文补录601.lean#L235) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 14 条 · 禁止行为](条文补录001.lean#L1147) · [第 15 条 · 行动优先性核对](条文补录2501.lean#L143) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 17 条 · 主体许可行为](条文补录901.lean#L155) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 20 条 · 条件义务](条文补录401.lean#L496) · [第 21 条 · 义务](行为规范001.lean#L448) · [第 22 条 · 加强工作](条文补录1701.lean#L25) · [第 23 条 · 义务](行为规范001.lean#L452) · [第 24 条 · 义务与禁止](条文补录601.lean#L248) · [25](抚顺市未成年人保护条例.lean#L11) · [第 26 条 · 同版引条前件](条文补录10201.lean#L12) · [27](抚顺市未成年人保护条例.lean#L30) · [第 28 条 · 何时开始施行](条文补录14201.lean#L269) |
| [抚顺市机动车停车条例](原文/抚顺市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L431) · [第 6 条 · 并列五项任务](条文补录1101.lean#L156) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 9 条 · 规定要求核对](条文补录1401.lean#L182) · [第 10 条 · 分项义务](条文补录301.lean#L661) · [第 11 条 · 列举情形之一](条文补录301.lean#L683) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 13 条 · 禁止行为](条文补录001.lean#L1166) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 15 条 · 限定方式与禁止行为](条文补录13801.lean#L79) · [第 16 条 · 条件义务](条文补录401.lean#L509) · [第 17 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 19 条 · 分句条件义务](条文补录601.lean#L261) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 21 条 · 鼓励事项](条文补录1501.lean#L208) · [第 22 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 24 条 · 普遍禁止](条文补录701.lean#L92) · [25](抚顺市机动车停车条例.lean#L11) · [第 26 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 27 条 · 分项义务](条文补录301.lean#L705) · [28](抚顺市机动车停车条例.lean#L26) · [第 29 条 · 列举情形之一](条文补录301.lean#L726) · [第 30 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 31 条 · 制定文件](条文补录1601.lean#L220) · [第 32 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 33 条 · 罚款区间](数值规则.lean#L231) · [第 34 条 · 何时开始施行](条文补录14201.lean#L283) |
| [抚顺市机动车排气污染防治条例](原文/抚顺市机动车排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170ec9376d146f2) | 31 | [1](抚顺市机动车排气污染防治条例.lean#L58) · [2](抚顺市机动车排气污染防治条例.lean#L72) · [3](抚顺市机动车排气污染防治条例.lean#L88) · [4](抚顺市机动车排气污染防治条例.lean#L103) · [5](抚顺市机动车排气污染防治条例.lean#L117) · [6](抚顺市机动车排气污染防治条例.lean#L138) · [7](抚顺市机动车排气污染防治条例.lean#L152) · [8](抚顺市机动车排气污染防治条例.lean#L166) · [9](抚顺市机动车排气污染防治条例.lean#L180) · [10](抚顺市机动车排气污染防治条例.lean#L195) · [11](抚顺市机动车排气污染防治条例.lean#L209) · [12](抚顺市机动车排气污染防治条例.lean#L223) · [13](抚顺市机动车排气污染防治条例.lean#L238) · [14](抚顺市机动车排气污染防治条例.lean#L11) · [15](抚顺市机动车排气污染防治条例.lean#L257) · [16](抚顺市机动车排气污染防治条例.lean#L271) · [17](抚顺市机动车排气污染防治条例.lean#L286) · [18](抚顺市机动车排气污染防治条例.lean#L301) · [19](抚顺市机动车排气污染防治条例.lean#L322) · [20](抚顺市机动车排气污染防治条例.lean#L27) · [21](抚顺市机动车排气污染防治条例.lean#L336) · [22](抚顺市机动车排气污染防治条例.lean#L351) · [23](抚顺市机动车排气污染防治条例.lean#L372) · [24](抚顺市机动车排气污染防治条例.lean#L395) · [25](抚顺市机动车排气污染防治条例.lean#L418) · [26](抚顺市机动车排气污染防治条例.lean#L441) · [27](抚顺市机动车排气污染防治条例.lean#L464) · [28](抚顺市机动车排气污染防治条例.lean#L487) · [29](抚顺市机动车排气污染防治条例.lean#L516) · [30](抚顺市机动车排气污染防治条例.lean#L535) · [31](抚顺市机动车排气污染防治条例.lean#L549) |
| [抚顺市森林资源保护条例](原文/抚顺市森林资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6) | 41 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [2](抚顺市森林资源保护条例.lean#L61) · [第 3 条 · 工作措施与目标分列核对](条文补录15002.lean#L12) · [第 4 条 · 义务履行逐份记录核对](条文补录15003.lean#L12) · [第 5 条 · 机构身份与应办事项记录](条文补录13401.lean#L64) · [第 6 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 8 条 · 主体许可行为](条文补录901.lean#L168) · [第 9 条 · 及时办理](条文补录1201.lean#L195) · [第 10 条 · 擅自行为限制](条文补录1301.lean#L234) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 12 条 · 直接负责事项](条文补录801.lean#L446) · [第 13 条 · 日数余量](条文补录001.lean#L1184) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L247) · [第 15 条 · 条件义务](条文补录401.lean#L522) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 17 条 · 条件义务](条文补录401.lean#L535) · [第 18 条 · 分句条件义务](条文补录601.lean#L274) · [19](抚顺市森林资源保护条例.lean#L11) · [第 20 条 · 层级职责核对](条文补录4701.lean#L73) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 25 条 · 并列三项任务](条文补录1101.lean#L169) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 27 条 · 督促职责核对](条文补录2801.lean#L130) · [28](抚顺市森林资源保护条例.lean#L28) · [第 29 条 · 日数余量](条文补录001.lean#L1200) · [30](抚顺市森林资源保护条例.lean#L75) · [第 31 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 32 条 · 任一情形](条文补录001.lean#L1213) · [第 33 条 · 义务](行为规范001.lean#L459) · [第 34 条 · 罚款区间](条文补录001.lean#L1230) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 37 条 · 倍数罚款](条文补录101.lean#L297) · [第 38 条 · 罚款区间](条文补录001.lean#L1246) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 40 条 · 同版引款前件](条文补录10201.lean#L30) · [41](施行日期.lean#L1) |
| [抚顺市殡葬管理条例](原文/抚顺市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 3 条 · 地域和事项](条文补录301.lean#L747) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 5 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [6](抚顺市殡葬管理条例.lean#L67) · [第 7 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 8 条 · 条件义务](条文补录401.lean#L548) · [第 9 条 · 数量上限](条文补录101.lean#L317) · [第 10 条 · 原句可选承办机关与办理环节](条文补录27501.lean#L10) · [第 11 条 · 条件义务](条文补录401.lean#L561) · [第 12 条 · 适用语境与禁止行为](条文补录13801.lean#L130) · [第 13 条 · 数量上限](条文补录101.lean#L329) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 15 条 · 条件义务](条文补录401.lean#L574) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 21 条 · 办理管理主体](条文补录2201.lean#L116) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 23 条 · 指定主体共同办理的核对](条文补录13901.lean#L61) · [第 24 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [25](抚顺市殡葬管理条例.lean#L11) · [第 26 条 · 计量要求的包含式上限](条文补录11701.lean#L11) · [第 27 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 28 条 · 倍数罚款](条文补录101.lean#L340) · [第 29 条 · 倍数罚款](条文补录101.lean#L354) · [第 30 条 · 倍数罚款](条文补录101.lean#L368) · [第 31 条 · 罚款上限](条文补录101.lean#L382) · [32](抚顺市殡葬管理条例.lean#L35) · [第 33 条 · 倍数罚款](条文补录101.lean#L396) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [35](抚顺市殡葬管理条例.lean#L77) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 37 条 · 条件许可行为](条文补录901.lean#L181) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 39 条 · 何时开始施行](条文补录14201.lean#L297) |
| [抚顺市水土保持条例](原文/抚顺市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 5 条 · 直接负责事项](条文补录801.lean#L461) · [第 6 条 · 明确事项核对](条文补录3001.lean#L51) · [7](抚顺市水土保持条例.lean#L11) · [第 8 条 · 列举禁令的行为命中](条文补录12801.lean#L29) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 10 条 · 并列行为核对](条文补录2301.lean#L236) · [第 11 条 · 条件义务](条文补录401.lean#L587) · [第 12 条 · 决定审批主体](条文补录2201.lean#L129) · [13](抚顺市水土保持条例.lean#L34) · [14](抚顺市水土保持条例.lean#L51) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 16 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [18](抚顺市水土保持条例.lean#L135) · [第 19 条 · 会同分工核对](条文补录4401.lean#L12) · [第 20 条 · 条件义务](条文补录401.lean#L600) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [22](抚顺市水土保持条例.lean#L81) · [23](抚顺市水土保持条例.lean#L99) · [第 24 条 · 同版引条前件](条文补录10201.lean#L48) · [第 25 条 · 责令事项核对](条文补录2601.lean#L152) · [第 26 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 29 条 · 何时开始施行](条文补录14201.lean#L314) |
| [抚顺市河道管理条例](原文/抚顺市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb) | 33 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 4 条 · 办理管理主体](条文补录2201.lean#L142) · [第 5 条 · 办理管理主体](条文补录2201.lean#L155) · [第 6 条 · 并列行为核对](条文补录2301.lean#L250) · [7](抚顺市河道管理条例.lean#L11) · [第 8 条 · 加强工作](条文补录1701.lean#L38) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 10 条 · 并列行为核对](条文补录2301.lean#L264) · [第 11 条 · 加强工作](条文补录1701.lean#L51) · [第 12 条 · 数量下限](条文补录101.lean#L410) · [第 13 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 14 条 · 禁止行为](条文补录001.lean#L1259) · [第 15 条 · 并列义务](条文补录401.lean#L613) · [第 16 条 · 日数余量](条文补录001.lean#L1280) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 18 条 · 加强工作](条文补录1701.lean#L64) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 21 条 · 办理程度核对](条文补录2501.lean#L169) · [第 22 条 · 组织职责核对](条文补录2801.lean#L143) · [第 23 条 · 条件义务](条文补录401.lean#L626) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 26 条 · 罚款区间](条文补录001.lean#L1294) · [第 27 条 · 任一情形](条文补录001.lean#L1311) · [第 28 条 · 罚款区间](数值规则.lean#L244) · [第 29 条 · 罚款区间](条文补录001.lean#L1329) · [第 30 条 · 罚款上限](条文补录101.lean#L422) · [第 31 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 33 条 · 何时开始施行](条文补录14201.lean#L328) |
| [抚顺市法治宣传教育条例](原文/抚顺市法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 6 条 · 义务](行为规范001.lean#L57) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 9 条 · 鼓励事项](条文补录1501.lean#L250) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 12 条 · 并列两项任务](条文补录1101.lean#L182) · [第 13 条 · 义务](行为规范001.lean#L61) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 15 条 · 并列两项任务](条文补录1101.lean#L195) · [第 16 条 · 义务](行为规范001.lean#L65) · [第 17 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 19 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [20](抚顺市法治宣传教育条例.lean#L11) · [第 21 条 · 何时开始施行](条文补录14201.lean#L342) |
| [抚顺市烟花爆竹燃放管理条例](原文/抚顺市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285910c81870) | 21 | [1](抚顺市烟花爆竹燃放管理条例.lean#L11) · [2](抚顺市烟花爆竹燃放管理条例.lean#L25) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 4 条 · 并列两项任务](条文补录1101.lean#L208) · [5](抚顺市烟花爆竹燃放管理条例.lean#L35) · [第 6 条 · 全部条件](条文补录001.lean#L1342) · [7](抚顺市烟花爆竹燃放管理条例.lean#L49) · [8](抚顺市烟花爆竹燃放管理条例.lean#L68) · [9](抚顺市烟花爆竹燃放管理条例.lean#L78) · [10](抚顺市烟花爆竹燃放管理条例.lean#L90) · [11](抚顺市烟花爆竹燃放管理条例.lean#L112) · [12](抚顺市烟花爆竹燃放管理条例.lean#L128) · [第 13 条 · 期限余量](数值规则.lean#L257) · [第 14 条 · 分句条件义务](条文补录601.lean#L287) · [15](抚顺市烟花爆竹燃放管理条例.lean#L138) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 17 条 · 条件下的义务与禁止](条文补录601.lean#L300) · [18](抚顺市烟花爆竹燃放管理条例.lean#L149) · [19](抚顺市烟花爆竹燃放管理条例.lean#L161) · [20](抚顺市烟花爆竹燃放管理条例.lean#L172) · [21](抚顺市烟花爆竹燃放管理条例.lean#L185) |
| [抚顺市物业管理条例](原文/抚顺市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L763) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 4 条 · 直接负责事项](条文补录801.lean#L476) · [第 5 条 · 村居委员会职责](条文补录701.lean#L118) · [第 6 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 7 条 · 指定主体共同办理的核对](条文补录13901.lean#L95) · [第 8 条 · 义务](行为规范001.lean#L466) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L182) · [10](抚顺市物业管理条例.lean#L11) · [第 11 条 · 列举条件择一核对](条文补录4201.lean#L67) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 13 条 · 日数余量](条文补录001.lean#L1364) · [第 14 条 · 日数余量](条文补录001.lean#L1379) · [第 15 条 · 分句条件义务](条文补录601.lean#L313) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 17 条 · 任一情形](条文补录001.lean#L1392) · [第 18 条 · 数量上限](条文补录101.lean#L433) · [第 19 条 · 日数余量](条文补录001.lean#L1410) · [第 20 条 · 并列行为核对](条文补录2301.lean#L278) · [第 21 条 · 周期办理](条文补录1201.lean#L208) · [第 22 条 · 期限余量](数值规则.lean#L270) · [第 23 条 · 义务](行为规范001.lean#L470) · [第 24 条 · 明示途径核对](条文补录2701.lean#L116) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 26 条 · 阶段义务](条文补录501.lean#L184) · [第 27 条 · 阶段义务](条文补录501.lean#L197) · [第 28 条 · 未办手续禁止分支](条文补录3501.lean#L83) · [第 29 条 · 特定区域内外与界线核定](条文补录31601.lean#L8) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 31 条 · 日数余量](条文补录001.lean#L1430) · [第 32 条 · 义务](行为规范001.lean#L474) · [第 33 条 · 阶段义务](条文补录501.lean#L210) · [第 34 条 · 并列行为核对](条文补录2301.lean#L292) · [第 35 条 · 日数余量](条文补录001.lean#L1443) · [第 36 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 37 条 · 阶段禁止](条文补录501.lean#L223) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 39 条 · 清单义务适用](条文补录2001.lean#L83) · [第 40 条 · 适用语境与行使权利](条文补录13801.lean#L164) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 42 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 43 条 · 分句条件义务](条文补录601.lean#L326) · [第 44 条 · 数量下限](条文补录101.lean#L446) · [第 45 条 · 并列禁止记录核对](条文补录10101.lean#L72) · [46](抚顺市物业管理条例.lean#L27) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 48 条 · 会同办理](条文补录1201.lean#L221) · [第 49 条 · 条件义务](条文补录401.lean#L639) · [第 50 条 · 数量上限](条文补录101.lean#L459) · [第 51 条 · 办理管理主体](条文补录2201.lean#L168) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 53 条 · 条件义务](条文补录401.lean#L652) · [第 54 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 55 条 · 义务](行为规范001.lean#L478) · [第 56 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 57 条 · 义务](行为规范001.lean#L482) · [第 58 条 · 分项禁止](条文补录301.lean#L779) · [第 59 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 60 条 · 条件义务](条文补录401.lean#L665) · [第 61 条 · 数量上限](条文补录101.lean#L473) · [第 62 条 · 并列义务](条文补录401.lean#L678) · [第 63 条 · 义务](行为规范001.lean#L486) · [第 64 条 · 义务](行为规范001.lean#L490) · [第 65 条 · 并列两项任务](条文补录1101.lean#L221) · [第 66 条 · 可选申请及提议](条文补录3101.lean#L138) · [第 67 条 · 罚款区间](条文补录001.lean#L1457) · [第 68 条 · 同版引条前件](条文补录10201.lean#L66) · [第 69 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 70 条 · 法律法规转致](条文补录1001.lean#L273) · [第 71 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 72 条 · 何时开始施行](条文补录14201.lean#L356) |
| [抚顺市生活垃圾分类管理条例](原文/抚顺市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L811) · [第 3 条 · 依指定依据办理](条文补录1201.lean#L234) · [4](抚顺市生活垃圾分类管理条例.lean#L11) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 6 条 · 村居委员会职责](条文补录701.lean#L131) · [第 7 条 · 直接负责事项](条文补录801.lean#L491) · [第 8 条 · 义务](行为规范001.lean#L497) · [第 9 条 · 并列两项任务](条文补录1101.lean#L234) · [第 10 条 · 鼓励事项](条文补录1501.lean#L264) · [第 11 条 · 义务](行为规范001.lean#L501) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 13 条 · 办理程度核对](条文补录2501.lean#L195) · [第 14 条 · 鼓励事项](条文补录1501.lean#L278) · [第 15 条 · 义务](行为规范001.lean#L505) · [第 16 条 · 及时办理](条文补录1201.lean#L247) · [第 17 条 · 分项义务](条文补录301.lean#L827) · [第 18 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L131) · [第 19 条 · 义务](行为规范001.lean#L509) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 22 条 · 分项义务](条文补录301.lean#L845) · [第 23 条 · 正向行为及其限定核对](条文补录14805.lean#L12) · [第 24 条 · 适用语境与禁止行为](条文补录13801.lean#L181) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 26 条 · 并列行为核对](条文补录2301.lean#L306) · [第 27 条 · 符合要求核对](条文补录3801.lean#L152) · [第 28 条 · 分项义务](条文补录301.lean#L867) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 30 条 · 工作措施与目标分列核对](条文补录15002.lean#L31) · [第 31 条 · 可选手段及所属事项核对](条文补录9001.lean#L26) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 33 条 · 义务](行为规范001.lean#L513) · [第 34 条 · 义务](行为规范001.lean#L517) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 38 条 · 义务](行为规范001.lean#L521) · [第 39 条 · 纳入或列入事项](条文补录1601.lean#L311) · [40](抚顺市生活垃圾分类管理条例.lean#L31) · [第 41 条 · 罚款区间](条文补录001.lean#L1470) · [第 42 条 · 罚款区间](数值规则.lean#L283) · [第 43 条 · 罚款区间](条文补录001.lean#L1483) · [第 44 条 · 何时开始施行](条文补录14201.lean#L370) |
| [抚顺市矿山地质环境保护条例](原文/抚顺市矿山地质环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [3](抚顺市矿山地质环境保护条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L506) · [第 5 条 · 办理管理主体](条文补录2201.lean#L181) · [第 6 条 · 清单义务适用](条文补录2001.lean#L97) · [第 7 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 8 条 · 分项义务](条文补录301.lean#L886) · [第 9 条 · 并列行为核对](条文补录2301.lean#L320) · [第 10 条 · 分项义务](条文补录301.lean#L906) · [第 11 条 · 条件下的义务与禁止](条文补录601.lean#L339) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 13 条 · 及时办理](条文补录1201.lean#L260) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 17 条 · 如实提供](条文补录1201.lean#L273) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 19 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 20 条 · 罚款区间](条文补录001.lean#L1496) · [第 21 条 · 罚款区间](条文补录001.lean#L1509) · [第 22 条 · 罚款区间](数值规则.lean#L296) · [第 23 条 · 罚款上限](条文补录101.lean#L484) · [第 24 条 · 限期指令核对](条文补录2601.lean#L166) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 26 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 27 条 · 何时开始施行](条文补录14201.lean#L384) |
| [抚顺市红色资源保护利用条例](原文/抚顺市红色资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [3](抚顺市红色资源保护利用条例.lean#L57) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 组织实施主体](条文补录2201.lean#L194) · [第 6 条 · 层级职责核对](条文补录4701.lean#L88) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 9 条 · 直接负责事项](条文补录801.lean#L521) · [第 10 条 · 数量下限](条文补录101.lean#L495) · [第 11 条 · 义务](行为规范001.lean#L528) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 13 条 · 分项义务](条文补录301.lean#L927) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 15 条 · 阶段义务](条文补录501.lean#L236) · [第 16 条 · 义务](行为规范001.lean#L532) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 18 条 · 禁止行为](条文补录001.lean#L1522) · [第 19 条 · 鼓励事项](条文补录1501.lean#L306) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L251) · [21](抚顺市红色资源保护利用条例.lean#L11) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [24](抚顺市红色资源保护利用条例.lean#L32) · [第 25 条 · 鼓励事项](条文补录1501.lean#L320) · [第 26 条 · 鼓励事项](条文补录1501.lean#L334) · [第 27 条 · 鼓励事项](条文补录1501.lean#L348) · [第 28 条 · 逐项履行和适用性核对](条文补录7901.lean#L101) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 30 条 · 并列两项任务](条文补录1101.lean#L247) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 32 条 · 推动职责核对](条文补录2801.lean#L156) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 34 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L42) · [第 35 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L45) · [第 36 条 · 责任转致核对](条文补录3301.lean#L12) · [第 37 条 · 何时开始施行](条文补录001.lean#L1540) |
| [抚顺市老年人权益保障条例](原文/抚顺市老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 4 条 · 直接负责事项](条文补录801.lean#L536) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L337) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 8 条 · 协助职责核对](条文补录2801.lean#L169) · [第 9 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 11 条 · 分句条件义务](条文补录601.lean#L352) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 13 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 16 条 · 层级履行核对](条文补录4701.lean#L103) · [第 17 条 · 鼓励事项](条文补录1501.lean#L362) · [第 18 条 · 并列义务](条文补录401.lean#L691) · [19](抚顺市老年人权益保障条例.lean#L11) · [第 20 条 · 数量下限](条文补录101.lean#L508) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 22 条 · 条件许可行为](条文补录901.lean#L194) · [第 23 条 · 为字限定与同案行为核对](条文补录8101.lean#L26) · [第 24 条 · 分句条件义务](条文补录601.lean#L365) · [第 25 条 · 层级履行核对](条文补录4701.lean#L118) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 27 条 · 擅自行为限制](条文补录1301.lean#L403) · [第 28 条 · 鼓励事项](条文补录1501.lean#L376) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 33 条 · 何时开始施行](条文补录14201.lean#L398) |
| [抚顺市职工劳动权益保障条例](原文/抚顺市职工劳动权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L946) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 6 条 · 组织及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L539) · [第 8 条 · 办理管理主体](条文补录2201.lean#L207) · [第 9 条 · 并列禁止记录核对](条文补录10101.lean#L92) · [第 10 条 · 义务与禁止](条文补录601.lean#L378) · [第 11 条 · 义务](行为规范001.lean#L543) · [第 12 条 · 期限余量](数值规则.lean#L309) · [第 13 条 · 义务与禁止](条文补录601.lean#L391) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 15 条 · 义务与禁止](条文补录601.lean#L404) · [16](抚顺市职工劳动权益保障条例.lean#L11) · [第 17 条 · 分句条件义务](条文补录601.lean#L417) · [第 18 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 19 条 · 罚款区间](条文补录001.lean#L1553) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 22 条 · 何时开始施行](条文补录14201.lean#L412) |
| [抚顺市自主创新促进条例](原文/抚顺市自主创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 直接负责事项](条文补录801.lean#L551) · [第 5 条 · 义务](行为规范001.lean#L72) · [第 6 条 · 组织实施主体](条文补录2201.lean#L220) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L390) · [9](抚顺市自主创新促进条例.lean#L67) · [第 10 条 · 义务](行为规范001.lean#L76) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 15 条 · 鼓励事项](条文补录1501.lean#L404) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L418) · [17](抚顺市自主创新促进条例.lean#L77) · [第 18 条 · 并列两项任务](条文补录1101.lean#L260) · [第 19 条 · 义务](行为规范001.lean#L80) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 22 条 · 义务](行为规范001.lean#L84) · [23](抚顺市自主创新促进条例.lean#L87) · [第 24 条 · 鼓励事项](条文补录1501.lean#L432) · [第 25 条 · 义务](行为规范001.lean#L88) · [第 26 条 · 鼓励事项](条文补录1501.lean#L446) · [第 27 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [28](抚顺市自主创新促进条例.lean#L97) · [第 29 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [31](抚顺市自主创新促进条例.lean#L11) · [第 32 条 · 按项核对政策支持](条文补录9301.lean#L131) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 34 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L208) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 37 条 · 义务](行为规范001.lean#L92) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L364) · [39](抚顺市自主创新促进条例.lean#L32) · [第 40 条 · 何时开始施行](条文补录14201.lean#L426) |
| [抚顺市节约能源条例](原文/抚顺市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L195) · [第 5 条 · 义务](行为规范001.lean#L550) · [第 6 条 · 职责分工事项](条文补录801.lean#L566) · [7](抚顺市节约能源条例.lean#L42) · [第 8 条 · 义务](行为规范001.lean#L554) · [第 9 条 · 义务](行为规范001.lean#L558) · [第 10 条 · 义务](行为规范001.lean#L562) · [第 11 条 · 义务](行为规范001.lean#L566) · [第 12 条 · 组织实施主体](条文补录2201.lean#L233) · [第 13 条 · 会同分工核对](条文补录4401.lean#L28) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 15 条 · 普遍禁止](条文补录701.lean#L144) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 17 条 · 义务](行为规范001.lean#L570) · [第 18 条 · 义务](行为规范001.lean#L574) · [第 19 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 21 条 · 并列行为核对](条文补录2301.lean#L334) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 23 条 · 组织职责核对](条文补录2801.lean#L182) · [第 24 条 · 义务](行为规范001.lean#L578) · [25](抚顺市节约能源条例.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L582) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 28 条 · 义务](行为规范001.lean#L586) · [第 29 条 · 制定文件](条文补录1601.lean#L363) · [第 30 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 31 条 · 并列两项任务](条文补录1101.lean#L273) · [第 32 条 · 义务](行为规范001.lean#L590) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 34 条 · 条件义务](条文补录401.lean#L704) · [第 35 条 · 同版引条前件](条文补录10201.lean#L84) · [第 36 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 37 条 · 倍数罚款](条文补录101.lean#L519) · [第 38 条 · 罚款区间](数值规则.lean#L323) · [第 39 条 · 限期指令核对](条文补录2601.lean#L180) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 41 条 · 何时开始施行](条文补录14201.lean#L440) |
| [抚顺市非税收入管理条例](原文/抚顺市非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [2](抚顺市非税收入管理条例.lean#L41) · [第 3 条 · 地域和事项](条文补录301.lean#L962) · [第 4 条 · 并列原则核对](条文补录1401.lean#L208) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 6 条 · 直接负责事项](条文补录801.lean#L581) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 8 条 · 条件许可行为](条文补录901.lean#L207) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 10 条 · 义务](行为规范001.lean#L597) · [第 11 条 · 义务](行为规范001.lean#L601) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L286) · [13](抚顺市非税收入管理条例.lean#L11) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 15 条 · 数量下限](条文补录101.lean#L533) · [第 16 条 · 任一情形](条文补录001.lean#L1566) · [第 17 条 · 期限余量](数值规则.lean#L336) · [第 18 条 · 并列行为核对](条文补录2301.lean#L348) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 20 条 · 义务](行为规范001.lean#L605) · [第 21 条 · 义务](行为规范001.lean#L609) · [第 22 条 · 义务和权利分句分别核对](条文补录10301.lean#L28) · [第 23 条 · 分项禁止](条文补录301.lean#L978) · [第 24 条 · 加强工作](条文补录1701.lean#L90) · [第 25 条 · 义务](行为规范001.lean#L613) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L221) · [第 27 条 · 工作日数余量](条文补录001.lean#L1584) · [第 28 条 · 罚款区间](条文补录001.lean#L1599) · [第 29 条 · 罚款区间](条文补录001.lean#L1612) · [第 30 条 · 罚款区间](条文补录001.lean#L1625) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 32 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 33 条 · 何时开始施行](条文补录14201.lean#L454) |
| [抚顺市堆场扬尘污染防治条例](原文/抚顺市堆场扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf81c76f27e20) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L419) · [第 3 条 · 层级职责核对](条文补录4701.lean#L43) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 并列三项任务](条文补录1101.lean#L91) · [第 6 条 · 数量下限](条文补录101.lean#L270) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 8 条 · 并列行为核对](条文补录2301.lean#L180) · [第 9 条 · 分句条件义务](条文补录601.lean#L196) · [第 10 条 · 义务](行为规范001.lean#L299) · [第 11 条 · 义务](行为规范001.lean#L303) · [第 12 条 · 罚款区间](条文补录001.lean#L905) · [第 13 条 · 罚款区间](条文补录001.lean#L922) · [第 14 条 · 罚款区间](条文补录001.lean#L937) · [第 15 条 · 罚款区间](数值规则.lean#L148) · [第 16 条 · 法律法规转致](条文补录1001.lean#L130) · [第 17 条 · 何时开始施行](条文补录001.lean#L950) |
| [抚顺市气象灾害防御条例](原文/抚顺市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b33896a017b343abb50046e) | 待核 | [原文第 22 行](原文/抚顺市气象灾害防御条例.md?plain=1#L22) · [节选 · 适用范围](条文节选.lean#L8) |
