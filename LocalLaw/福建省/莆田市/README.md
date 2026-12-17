# 莆田市地方性法规

[返回福建省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 559 / 559 个可计条号，其中 544 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [莆田市东圳库区水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十条　一级保护区的水质标准不得低于国家《地表水环境质量标准》Ⅱ类标准。
> 二级保护区的水质标准不得低于国家《地表水环境质量标准》Ⅲ类标准，并保证流入一级保护区的水质符合规定的标准。

[第 10 条 · 两级保护区水质标准 · 查看 Lean 形式化](莆田市东圳库区水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两级保护区水质标准。以序数表示水质等级，数值越小表示要求越高。二级保护区另须保证流入一级保护区的水质符合规定。 -/
def meetsGradeFloor (primary : Bool) (grade : Nat) (inflowCompliant : Bool) : Prop :=
  1 ≤ grade ∧ (if primary then grade ≤ 2 else grade ≤ 3 ∧ inflowCompliant = true)

theorem secondaryGradeAboveThreeFails (grade : Nat) (inflowCompliant : Bool)
    (belowStandard : 3 < grade) : ¬ meetsGradeFloor false grade inflowCompliant := by
  intro compliant
  exact Nat.not_le_of_lt belowStandard compliant.2.1

example : meetsGradeFloor false 3 true := by
  unfold meetsGradeFloor
  decide
example : ¬ meetsGradeFloor false 3 false := by
  unfold meetsGradeFloor
  decide
```

</details>

> 第四十条　对一级保护区内的违法行为，市人民政府及其有关部门和城厢区人民政府可以在其法定权限内委托东圳水库管理机构实施行政处罚，法律、法规规定不得委托的除外。
> 东圳水库管理机构应当在委托权限内依法实施行政处罚。

[第 40 条 · 一级保护区行政处罚委托 · 查看 Lean 形式化](莆田市东圳库区水环境保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级保护区行政处罚委托。合格的委托主体对一级保护区内违法行为可在法定权限内委托，法律、法规禁止委托时排除。 -/
def mayDelegatePenalty (eligibleAuthority inPrimaryZone withinStatutoryPowers
    barredByLawOrRegulation : Bool) : Bool :=
  eligibleAuthority && inPrimaryZone && withinStatutoryPowers && !barredByLawOrRegulation

theorem statutoryBarPrecludesDelegation (eligibleAuthority inPrimaryZone withinStatutoryPowers : Bool) :
    mayDelegatePenalty eligibleAuthority inPrimaryZone withinStatutoryPowers true = false := by
  simp [mayDelegatePenalty]

example : mayDelegatePenalty true true true false = true := by decide
example : mayDelegatePenalty true true true true = false := by decide
```

</details>

### [莆田市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08)

索引公布日 2018-06-14，施行日 2018-09-01。

> 第十四条　在中小学校、幼儿园周边进行规划建设，应当符合国家规定的间距、消防、安全和环保等要求，遵守下列规定，保障中小学校、幼儿园的通风、采光、日照和师生身心健康。
> （一）周边一千米范围内，不得新建殡仪馆、污水处理厂、垃圾填埋场；
> （二）周边五百米范围内，不得新建看守所、强制戒毒所、监狱等羁押场所；
> （三）周边三百米范围内，不得新建车站、码头、集贸市场等嘈杂场所；
> （四）新建高压电线、长输天然气管道、输油管道或者市政道路等不得穿越或者跨越中小学校、幼儿园；
> （五）易燃易爆、剧毒、放射性、腐蚀性等危险物品生产、经营、储存、使用场所或者设施与中小学校、幼儿园的间隔距离应当符合国家和省有关规定；
> （六）周边室外灯光广告、照明设备应当符合有关环境照明技术规范的要求；
> （七）不得进行其他可能影响中小学校、幼儿园规划建设实施和教学秩序的活动。

[第 14 条 · 第一项和第三项列举的新建项目，距离按整数米表示 · 查看 Lean 形式化](莆田市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项和第三项列举的新建项目，距离按整数米表示。第一项列举项目在一千米范围内禁建，第三项列举项目在三百米范围内禁建 -/
inductive ListedSite where
  | funeralHome | sewagePlant | landfill | station | wharf | market

def exclusionRadius (site : ListedSite) : Nat :=
  match site with
  | .funeralHome | .sewagePlant | .landfill => 1000
  | .station | .wharf | .market => 300

def barredNewSite (site : ListedSite) (distanceMeters : Nat) : Prop :=
  distanceMeters ≤ exclusionRadius site

theorem listedSiteRestrictionsBetweenThresholds (site : ListedSite) (distanceMeters : Nat)
    (outsideInner : 300 < distanceMeters) (insideOuter : distanceMeters ≤ 1000) :
    barredNewSite site distanceMeters ↔ exclusionRadius site = 1000 := by
  cases site <;> simp [barredNewSite, exclusionRadius, insideOuter,
    Nat.not_le_of_lt outsideInner]

example : barredNewSite .station 300 := by
  unfold barredNewSite exclusionRadius
  decide
example : ¬ barredNewSite .wharf 301 := by
  unfold barredNewSite exclusionRadius
  decide
example : barredNewSite .landfill 1000 := by
  unfold barredNewSite exclusionRadius
  decide
example : ¬ barredNewSite .sewagePlant 1001 := by
  unfold barredNewSite exclusionRadius
  decide
```

</details>

### [莆田市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1)

按索引 2025-03-28 公布版本，2025-03-28 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当将法规草案在莆田人大网或者本市的报纸等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](莆田市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [莆田市分级诊疗促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f81e0a3b5783)

索引公布日 2024-12-04，施行日 2025-01-01。

> 第一条　为了深化医药卫生体制改革，推动优质医疗资源扩容下沉和均衡配置，形成科学合理分级诊疗体系，促进基本医疗卫生服务公平可及，根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](莆田市分级诊疗促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列举促进基本医疗卫生服务可及的制度目标 -/
inductive ServiceGoal where
  | fairness | accessibility | hospitalProfit

def isServiceGoal : ServiceGoal → Bool
  | .fairness | .accessibility => true
  | .hospitalProfit => false

theorem serviceGoalsIncludeFairnessAndAccess :
    isServiceGoal .fairness = true ∧ isServiceGoal .accessibility = true :=
  ⟨rfl, rfl⟩

example : isServiceGoal .accessibility = true := rfl
example : isServiceGoal .hospitalProfit = false := rfl
```

</details>

> 第二条　本市行政区域内基本医疗服务的分级诊疗管理及相关活动适用本条例。

[第 2 条 · 地域与活动范围 · 查看 Lean 形式化](莆田市分级诊疗促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与活动范围。本市行政区域内的基本医疗服务分级诊疗管理及相关活动适用 -/
inductive Activity where
  | management | related | unrelated

def applies (inCity : Bool) : Activity → Bool
  | .management | .related => inCity
  | .unrelated => false

theorem relatedActivityWithinCity : applies true .related = true := rfl

example : applies true .management = true := rfl
example : applies false .management = false := rfl
example : applies true .unrelated = false := rfl
```

</details>

> 第三条　分级诊疗工作应当遵循医学科学规律，坚持以人为本、群众自愿、统筹城乡、创新机制的原则。

[第 3 条 · 工作原则 · 查看 Lean 形式化](莆田市分级诊疗促进条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作原则。群众自愿、统筹城乡是分级诊疗工作原则 -/
inductive WorkPrinciple where
  | peopleCentered | voluntary | urbanRuralCoordination | mechanismInnovation | mandatory

def adoptedPrinciple : WorkPrinciple → Bool
  | .peopleCentered | .voluntary | .urbanRuralCoordination | .mechanismInnovation => true
  | .mandatory => false

theorem voluntaryParticipationIsPrinciple : adoptedPrinciple .voluntary = true := rfl

example : adoptedPrinciple .urbanRuralCoordination = true := rfl
example : adoptedPrinciple .mandatory = false := rfl
```

</details>

> 第十四条　市人民政府应当建立公立医疗卫生机构医疗服务价格动态调整机制和实行差别化价格政策，激励引导医疗机构落实功能定位、患者合理选择就医机构。
> 对于均质化程度高、适合在基层医疗卫生机构诊治的常见病种，可不区分医疗机构级别，逐步实行同城同病同价，促进分级诊疗。
> 按照总量控制、结构调整、有升有降、逐步到位的原则，降低药品、耗材、检查等价格，合理确定体现医务人员职业特点和技术劳务价值的项目价格。

[第 14 条 · 市政府价格政策职责 · 查看 Lean 形式化](莆田市分级诊疗促进条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府价格政策职责。市人民政府应建立公立医疗卫生机构服务价格动态调整机制并实行差别化价格政策 -/
def satisfiesPricingMeasures (dynamicAdjustment differentiatedPricing : Bool) : Bool :=
  dynamicAdjustment && differentiatedPricing

theorem pricingMeasuresRequireBoth :
    satisfiesPricingMeasures true false = false ∧ satisfiesPricingMeasures false true = false :=
  ⟨rfl, rfl⟩

example : satisfiesPricingMeasures true true = true := rfl
example : satisfiesPricingMeasures true false = false := rfl
```

</details>

> 第二十二条　各级人民政府有关部门、医疗卫生机构未履行本条例规定分级诊疗促进工作职责的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分。

[第 22 条 · 责令改正与处分适用条件 · 查看 Lean 形式化](莆田市分级诊疗促进条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正与处分适用条件。未履责触发责令改正，未履责且情节严重进入依法处分范围 -/
inductive DutyOutcome where
  | neither | correction | correctionAndDiscipline
  deriving DecidableEq

def dutyOutcome (failedDuty serious : Bool) : DutyOutcome :=
  match failedDuty, serious with
  | false, _ => .neither
  | true, false => .correction
  | true, true => .correctionAndDiscipline

theorem seriousFailureTriggersBoth : dutyOutcome true true = .correctionAndDiscipline := rfl

example : dutyOutcome true false = .correction := rfl
example : dutyOutcome false true = .neither := rfl
```

</details>

> 第二十四条　本条例关于县（区）人民政府职责的规定，适用于湄洲岛国家旅游度假区管理委员会、湄洲湾北岸经济开发区管理委员会。

[第 24 条 · 县区政府职责适用对象 · 查看 Lean 形式化](莆田市分级诊疗促进条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县区政府职责适用对象。两指定开发或度假区管委会适用本条例关于县区政府职责的规定 -/
inductive LocalBody where
  | countyOrDistrict | meizhouIsland | northShore | other

def countyDutyApplies : LocalBody → Bool
  | .countyOrDistrict | .meizhouIsland | .northShore => true
  | .other => false

theorem bothCommitteesCovered :
    countyDutyApplies .meizhouIsland = true ∧ countyDutyApplies .northShore = true :=
  ⟨rfl, rfl⟩

example : countyDutyApplies .countyOrDistrict = true := rfl
example : countyDutyApplies .other = false := rfl
```

</details>

### [莆田市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977)

索引公布日 2025-12-02，施行日 2026-01-01。

> 第三十二条　市人民政府派出机构根据授权，依照本条例做好历史文化名城保护的相关工作。

[第 32 条 · 市政府派出机构开展保护工作 · 查看 Lean 形式化](莆田市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府派出机构开展保护工作。派出机构根据授权依照条例开展历史文化名城保护相关工作 -/
def meetsDelegatedWorkConditions (authorized compliesWithOrdinance : Bool) : Bool :=
  authorized && compliesWithOrdinance

theorem authorizedAndCompliantWork :
    meetsDelegatedWorkConditions true true = true ∧
    meetsDelegatedWorkConditions false true = false := ⟨rfl, rfl⟩

example : meetsDelegatedWorkConditions true true = true := rfl
example : meetsDelegatedWorkConditions true false = false := rfl
```

</details>

> 第三十三条　本条例自2026年1月1日起施行。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [莆田市城乡环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三条　城乡环境卫生管理工作坚持统一领导、城乡统筹、分级负责、属地管理、部门配合、公众参与、社会监督相结合的原则。

[第 3 条 · 城乡环境卫生管理工作的原则 · 查看 Lean 形式化](莆田市城乡环境卫生管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡环境卫生管理工作的原则。将统一领导、城乡统筹、分级负责、属地管理、部门配合、公众参与和社会监督作为须合并体现的原则。 -/
def environmentalSanitationPrinciples
    (unifiedLeadership urbanRuralCoordination tieredResponsibility territorialManagement
      departmentalCooperation publicParticipation socialOversight : Bool) : Bool :=
  unifiedLeadership && urbanRuralCoordination && tieredResponsibility &&
    territorialManagement && departmentalCooperation && publicParticipation && socialOversight

theorem environmentalSanitationPrinciples_requireEveryPrinciple
    (leadership coordination responsibility territory departments participation oversight : Bool) :
    environmentalSanitationPrinciples leadership coordination responsibility territory
      departments participation oversight = true ↔
    leadership = true ∧ coordination = true ∧ responsibility = true ∧ territory = true ∧
      departments = true ∧ participation = true ∧ oversight = true := by
  simp [environmentalSanitationPrinciples, Bool.and_eq_true, and_assoc]

example : environmentalSanitationPrinciples true true true true true true true = true := by decide
example : environmentalSanitationPrinciples true true true true true false true = false := by decide
```

</details>

> 第九条　生活垃圾实行分类制度，遵循减量化、资源化、无害化的要求，按照下列分类实行分类投放、分类收集、分类运输、分类处理：
> （一）可回收物，指适宜回收和可循环再利用的生活废弃物，主要包括废纸、废塑料、废金属、废玻璃、废织物、废弃家具、废弃电器电子产品等。
> （二）厨余垃圾，指从事餐饮服务、食品生产加工、集体供餐、市场经营等活动产生的易腐性生活废弃物（餐厨垃圾），居民家庭产生的易腐性生活废弃物（家庭厨余垃圾），以及其他厨余垃圾等，主要包括废弃的食材、剩菜剩饭、蔬菜瓜果、肉类、水产品等。
> （三）有害垃圾，指对人体健康、自然环境造成直接或者潜在危害的生活废弃物，主要包括废电池、灯管、废药品、温度计、血压计和废油漆、杀虫剂、消毒剂及其包装物等。
> （四）其他垃圾，指除可回收物、厨余垃圾和有害垃圾之外的其他生活废弃物。
> 农村生活垃圾暂时无法按照前款规定分类的，可以先按照厨余垃圾与其他类型生活垃圾两类进行分类，健全农村生活垃圾“户分类、村（居）收集、乡（镇）转运、县（区）处理”城乡一体化处理体系。

[第 9 条 · 第二款关于农村生活垃圾的临时分类方式 · 查看 Lean 形式化](莆田市城乡环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款关于农村生活垃圾的临时分类方式。农村暂时无法按四类分类时，可先按厨余垃圾和其他类生活垃圾两类分类 -/
def temporaryTwoWayAllowed (rural canSortFourWays : Bool) : Bool :=
  rural && !canSortFourWays

theorem temporaryTwoWayRequiresInability (rural : Bool) :
    temporaryTwoWayAllowed rural true = false := by
  cases rural <;> rfl

example : temporaryTwoWayAllowed true false = true := rfl
example : temporaryTwoWayAllowed false false = false := rfl
```

</details>

### [莆田市城市内河管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第一条　为了加强城市内河管理，改善城市水生态环境，发挥城市内河排水、防洪防涝、休闲景观等综合效益，推进木兰溪流域保护和生态文明建设，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》、《福建省河道保护管理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](莆田市城市内河管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。改善城市水生态环境、发挥排水防洪防涝和休闲景观等效益 -/
inductive RiverBenefit where
  | drainage | floodPrevention | recreationLandscape | navigation

def explicitlyListedBenefit : RiverBenefit → Bool
  | .drainage | .floodPrevention | .recreationLandscape => true
  | .navigation => false

theorem listedDrainageAndFloodBenefits :
    explicitlyListedBenefit .drainage = true ∧ explicitlyListedBenefit .floodPrevention = true :=
  ⟨rfl, rfl⟩

example : explicitlyListedBenefit .recreationLandscape = true := rfl
example : explicitlyListedBenefit .navigation = false := rfl
```

</details>

### [莆田市城市园林绿化管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三条　城市园林绿化应当坚持以人为本、生态优先、科学规划、因地制宜、建管并重的原则，注重地域特色、文化传承、景观融合，城市生态绿心及周边城区宜结合河网水系展现“荔林水乡”景观特色。

[第 3 条 · 第三条末句关于城市生态绿心及周边城区的景观建议 · 查看 Lean 形式化](莆田市城市园林绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条末句关于城市生态绿心及周边城区的景观建议。城市生态绿心及周边城区宜结合河网水系展现荔林水乡景观特色 -/
def landscapeRecommendationApplies (inEcologicalGreenHeart inSurroundingUrbanArea : Bool) :
    Bool :=
  inEcologicalGreenHeart || inSurroundingUrbanArea

theorem landscapeRecommendationInEitherArea (greenHeart surrounding : Bool)
    (h : greenHeart = true ∨ surrounding = true) :
    landscapeRecommendationApplies greenHeart surrounding = true := by
  rcases h with h | h
  · simp [landscapeRecommendationApplies, h]
  · simp [landscapeRecommendationApplies, h]

example : landscapeRecommendationApplies false true = true := rfl
example : landscapeRecommendationApplies false false = false := rfl
```

</details>

### [莆田市城市生态绿心保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十七条　林业、水行政、农业农村、园林主管部门和镇人民政府（街道办事处）应当按照各自职责，加强绿心北洋平原河岸荔枝林带的补植补种和病虫害防治工作，保护“荔林水乡”景观。
> 鼓励和支持在绿心南洋平原河岸以梅花为主树种进行种植，形成集中连片的梅花林带。
> 除生态保护修复设施建设、抚育更新和安全需要外，不得采伐绿心的荔枝林和梅花林。因以上情况确需采伐的，应当依法办理审批手续。
> 园林主管部门和镇人民政府（街道办事处）应当对绿心林带进行花化、彩化、香化，形成多层次、多季节、多色彩的植物群落景观。

[第 17 条 · 绿心荔枝林和梅花林采伐审批 · 查看 Lean 形式化](莆田市城市生态绿心保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿心荔枝林和梅花林采伐审批。因规定例外确需采伐的应当依法办理审批手续 -/
inductive FellingReason where
  | restorationFacility | tendingRenewal | safety | other

def meetsFellingConditions (needed approved : Bool) : FellingReason → Bool
  | .restorationFacility | .tendingRenewal | .safety => needed && approved
  | .other => false

theorem exceptionRequiresApproval (reason : FellingReason) :
    meetsFellingConditions true false reason = false := by
  cases reason <;> rfl

example : meetsFellingConditions true true .tendingRenewal = true := rfl
example : meetsFellingConditions true true .other = false := rfl
```

</details>

> 第十九条　绿心耕地应当优先划为永久基本农田。划为永久基本农田的耕地应当占绿心耕地的百分之八十以上。
> 市、区人民政府应当推进绿心农村土地流转工作，扶持发展多种形式的适度规模经营。
> 农业农村主管部门和镇人民政府（街道办事处）应当引导农业生产者科学施肥用药，推广农作物病虫害绿色防控和测土配方施肥等先进技术，防治土壤污染。

[第 19 条 · 永久基本农田占比 · 查看 Lean 形式化](莆田市城市生态绿心保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 永久基本农田占比。划定为永久基本农田的耕地应至少占绿心耕地百分之八十，面积采用相同单位 -/
def meetsFarmlandMinimum (permanent total : Nat) : Bool :=
  decide (0 < total ∧ permanent ≤ total ∧ 80 * total ≤ 100 * permanent)

theorem exactEightyPercentMeetsMinimum : meetsFarmlandMinimum 80 100 = true := by decide

example : meetsFarmlandMinimum 4 5 = true := by decide
example : meetsFarmlandMinimum 79 100 = false := by decide
```

</details>

> 第三十二条　本条例自2020年10月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](莆田市城市生态绿心保护条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以八位公历日期编码表示原文施行起点2020年10月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def onOrAfterCommencement (date : Nat) : Bool :=
  decide (20201001 ≤ date)

theorem commencementIncludesOctoberFirst : onOrAfterCommencement 20201001 = true := by decide

example : onOrAfterCommencement 20201002 = true := by decide
example : onOrAfterCommencement 20200930 = false := by decide
```

</details>

### [莆田市山体保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三十二条　本条例关于县（区）人民政府职责的规定，适用于湄洲岛国家旅游度假区管理委员会。

[第 32 条 · 职责适用 · 查看 Lean 形式化](莆田市山体保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职责适用。湄洲岛国家旅游度假区管理委员会适用条例关于县（区）人民政府职责的规定 -/
inductive Authority where
  | countyOrDistrictGovernment | meizhouResortCommittee | other
  deriving DecidableEq

inductive Provision where
  | countyOrDistrictGovernmentDuty | other
  deriving DecidableEq

def coveredByCountyDutyRule (authority : Authority) (provision : Provision) : Prop :=
  provision = .countyOrDistrictGovernmentDuty ∧
    (authority = .countyOrDistrictGovernment ∨ authority = .meizhouResortCommittee)

theorem meizhouCommitteeCountyDutyScope (provision : Provision) :
    coveredByCountyDutyRule .meizhouResortCommittee provision ↔
      provision = .countyOrDistrictGovernmentDuty := by
  simp [coveredByCountyDutyRule]

example : coveredByCountyDutyRule .meizhouResortCommittee .countyOrDistrictGovernmentDuty := by
  simp [coveredByCountyDutyRule]

example : ¬ coveredByCountyDutyRule .meizhouResortCommittee .other := by
  simp [coveredByCountyDutyRule]
```

</details>

### [莆田市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第九条　倡导培养良好个人卫生习惯，树立公共环境卫生意识，自觉践行下列行为规范：
> （一）文明如厕，保持公共厕所卫生；
> （二）在非禁止吸烟区域吸烟时，合理避开他人；
> （三）保持集贸市场、便民网点和流动摊位等周边环境卫生清洁；
> （四）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等呼吸道传染性疾病时佩戴口罩。

[第 9 条 · 第二项吸烟行为倡导 · 查看 Lean 形式化](莆田市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项吸烟行为倡导。对正在非禁止吸烟区域吸烟的情形，倡导合理避开他人。 -/
def followsSmokingEtiquette (smoking inNonProhibitedArea reasonablyAvoidsOthers : Bool) : Bool :=
  !(smoking && inNonProhibitedArea) || reasonablyAvoidsOthers

theorem smokingWithoutKeepingDistance (inNonProhibitedArea : Bool) :
    followsSmokingEtiquette true inNonProhibitedArea false = !inNonProhibitedArea := by
  simp [followsSmokingEtiquette]

example : followsSmokingEtiquette true true true = true := by decide
example : followsSmokingEtiquette true true false = false := by decide
```

</details>

> 第二十三条　鼓励无偿献血和自愿捐献造血干细胞、人体器官（组织）、遗体。
> 献血者、捐献者及其亲属在血液使用、造血干细胞和人体器官（组织）移植方面，依法享有相应的优先或者优惠待遇。

[第 23 条 · 献血者捐献者及亲属依法优待 · 查看 Lean 形式化](莆田市文明行为促进条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 献血者捐献者及亲属依法优待。献血者、捐献者及亲属，在列明领域依法享有相应优先或优惠待遇 -/
def donorPreferentialTreatment (donor donorRelative listedUseOrTransplant meetsStatutoryTerms : Bool) : Bool :=
  (donor || donorRelative) && listedUseOrTransplant && meetsStatutoryTerms

theorem donorPreferentialTreatmentBoundary :
    donorPreferentialTreatment true true true true = true ∧ donorPreferentialTreatment true true true false = false := by decide

example : donorPreferentialTreatment true true true true = true := by decide
example : donorPreferentialTreatment true true true false = false := by decide
```

</details>

### [莆田市木兰溪流域保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三十八条　流域保护实行河湖长制，建立市、县、乡三级河湖长责任体系，分级分段组织领导本行政区域内流域水资源保护、水域岸线保护管理、水污染防治、水环境治理、水生态修复、执法监管等工作。
> 河道专管员负责有关河段的日常巡查及其情况报告，配合有关主管部门现场执法和涉河涉水纠纷调处等工作。

[第 38 条 · 河湖长责任及河道专管职责 · 查看 Lean 形式化](莆田市木兰溪流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖长责任及河道专管职责。市、县、乡三级河湖长在辖区内分级分段组织领导流域保护，河道专管员巡查和报告并配合现场执法和纠纷调处 -/
inductive ChiefLevel where
  | city | county | township

structure BasinProtectionWork where
  organizedByLevel : Bool
  organizedBySegment : Bool
  withinJurisdiction : Bool
  waterResourcesProtection : Bool
  waterAndShorelineManagement : Bool
  waterPollutionPrevention : Bool
  waterEnvironmentManagement : Bool
  aquaticEcologicalRestoration : Bool
  enforcementOversight : Bool

def chiefWorkCoversListedResponsibilities (workByLevel : ChiefLevel → BasinProtectionWork) :
    Prop :=
  ∀ level, let work := workByLevel level
    work.organizedByLevel = true ∧ work.organizedBySegment = true ∧
    work.withinJurisdiction = true ∧ work.waterResourcesProtection = true ∧
    work.waterAndShorelineManagement = true ∧ work.waterPollutionPrevention = true ∧
    work.waterEnvironmentManagement = true ∧ work.aquaticEcologicalRestoration = true ∧
    work.enforcementOversight = true

structure PatrolOfficerWork where
  dailyPatrolOfAssignedSection : Bool
  reportsPatrolFindings : Bool
  assistsOnSiteEnforcement : Bool
  assistsRiverAndWaterDisputeResolution : Bool

def patrolOfficerCoversListedResponsibilities (work : PatrolOfficerWork) : Bool :=
  work.dailyPatrolOfAssignedSection && work.reportsPatrolFindings &&
    work.assistsOnSiteEnforcement && work.assistsRiverAndWaterDisputeResolution

theorem patrolOfficerMustReport (work : PatrolOfficerWork)
    (h : patrolOfficerCoversListedResponsibilities work = true) :
    work.reportsPatrolFindings = true := by
  simp only [patrolOfficerCoversListedResponsibilities, Bool.and_eq_true] at h
  exact h.1.1.2

example : patrolOfficerCoversListedResponsibilities ⟨true, true, true, true⟩ = true := by
  decide

example : patrolOfficerCoversListedResponsibilities ⟨true, false, true, true⟩ = false := by
  decide
```

</details>

### [莆田市湄洲岛保护管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4)

索引公布日 2019-08-01，施行日 2019-10-01。

> 第十五条　推进"智慧湄洲岛"建设，完善信息基础建设和信息数据资源，建立应用平台，推广人工智能新技术、新产品。

[第 15 条 · 智慧湄洲岛建设 · 查看 Lean 形式化](莆田市湄洲岛保护管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 智慧湄洲岛建设。将完善信息基础建设和信息数据资源、建立应用平台及推广人工智能新技术和新产品分别纳入建设任务。 -/
def smartMeizhouTasks
    (informationInfrastructure dataResources applicationPlatform
      aiNewTechnology aiNewProducts : Bool) : Bool :=
  informationInfrastructure && dataResources && applicationPlatform &&
    aiNewTechnology && aiNewProducts

theorem smartMeizhouTasks_requireNewProductPromotion
    (infrastructure data platform technology : Bool) :
    smartMeizhouTasks infrastructure data platform technology false = false := by
  simp [smartMeizhouTasks]

example : smartMeizhouTasks true true true true true = true := by decide
example : smartMeizhouTasks true true false true true = false := by decide
```

</details>

> 第十八条　岛上的车辆管理应当以生态环境承载力为前提，严格控制总量。全面推广使用清洁能源机动车，岛上现有的燃油机动车依法逐步淘汰。除军队车辆、武警部队车辆、制式警车、抢险救灾车辆以及专业作业车辆外，禁止其他燃油机动车上岛。

[第 18 条 · 燃油机动车上岛禁令 · 查看 Lean 形式化](莆田市湄洲岛保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃油机动车上岛禁令。军队车辆、武警部队车辆、制式警车、抢险救灾车辆和专业作业车辆属于燃油机动车上岛禁令的例外。 -/
inductive IslandVehicleClass where
  | military | armedPolice | markedPolice | emergencyRescue | specialistOperations | ordinary
  deriving DecidableEq

def islandEntryBanned (fuelPowered : Bool) (vehicleClass : IslandVehicleClass) : Bool :=
  fuelPowered && decide (vehicleClass = .ordinary)

theorem specialistVehicleExemptFromEntryBan (fuelPowered : Bool) :
    islandEntryBanned fuelPowered .specialistOperations = false := by
  cases fuelPowered <;> decide

example : islandEntryBanned true .ordinary = true := by decide
example : islandEntryBanned true .emergencyRescue = false := by decide
```

</details>

> 第十九条　岛上实行生活垃圾户分类投放、村（居）分类收集、镇分类运输和湄洲岛管委会分类处理。
> 湄洲岛管委会应当统筹规划，合理设置垃圾和危险废物等回收、堆放网点，统一进行减量化、资源化、无害化处理。
> 禁止向海域、陆域水体倾倒垃圾，丢弃废旧电池、农药包装废弃物等危险废物或者排放油类、酸液、碱液等污染物。
> 装运垃圾的车辆应当达到密闭运输要求，防止运载的垃圾遗撒。

[第 19 条 · 垃圾运输车辆密闭要求 · 查看 Lean 形式化](莆田市湄洲岛保护管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 垃圾运输车辆密闭要求。车辆装运垃圾时应当达到密闭运输要求。 -/
def satisfiesWasteVehicleRequirement (carriesWaste sealedTransport : Bool) : Bool :=
  !carriesWaste || sealedTransport

theorem wasteCarriageRequiresSealedTransport (sealedTransport : Bool) :
    satisfiesWasteVehicleRequirement true sealedTransport = sealedTransport := by
  simp [satisfiesWasteVehicleRequirement]

example : satisfiesWasteVehicleRequirement true true = true := by decide
example : satisfiesWasteVehicleRequirement true false = false := by decide
```

</details>

### [莆田市莆仙戏保护传承条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03)

索引公布日 2023-08-01，施行日 2023-10-01。

> 第二十一条　市、县（区）人民政府有关部门和莆仙戏保护工作机构及其工作人员有以下情形之一的，依法给予处分：
> （一）未及时收集、整理或者妥善保存莆仙戏相关档案资料、口述历史、珍贵实物，致使莆仙戏资源受到破坏、损毁、流失，或者导致现存的莆仙戏代表性剧目以及相关技艺失传的；
> （二）在莆仙戏项目及其保护单位、代表性传承人评审认定过程中徇私舞弊、弄虚作假的；
> （三）对扰乱莆仙戏演出市场经营秩序的行为不予监管、制止、处罚的；
> （四）挤占、截留、挪用莆仙戏保护传承经费的；
> （五）有其他滥用职权、玩忽职守、徇私舞弊、弄虚作假行为的。

[第 21 条 · 第一项关于档案资料、口述历史及珍贵实物的管理失当 · 查看 Lean 形式化](莆田市莆仙戏保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项关于档案资料、口述历史及珍贵实物的管理失当。相关部门、机构及其工作人员未及时收集、整理或者妥善保存相关资料或实物，并因此造成资源破坏、损毁、流失或所列失传后果的，依法给予处分 -/
def archivalDisciplineApplies
    (coveredActor collectionOrPreservationFailure causedListedConsequence : Bool) : Bool :=
  coveredActor && collectionOrPreservationFailure && causedListedConsequence

theorem archivalDisciplineRequiresConsequence (actor failure : Bool) :
    archivalDisciplineApplies actor failure false = false := by
  cases actor <;> cases failure <;> rfl

example : archivalDisciplineApplies true true true = true := rfl
example : archivalDisciplineApplies true true false = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [莆田市东圳库区水环境保护条例](原文/莆田市东圳库区水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05581c8ac26f1) | 49 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14203.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L23) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 制定编制主体](条文补录2201.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L27) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [10](莆田市东圳库区水环境保护条例.lean#L11) · [第 11 条 · 两项禁止](条文补录601.lean#L14) · [第 12 条 · 禁止行为](条文补录001.lean#L14) · [第 13 条 · 禁止行为](条文补录001.lean#L39) · [第 14 条 · 明列经办方与办理记录](条文补录14201.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L31) · [第 16 条 · 义务](行为规范001.lean#L35) · [第 17 条 · 义务](行为规范001.lean#L39) · [第 18 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L43) · [第 21 条 · 义务](行为规范001.lean#L47) · [第 22 条 · 义务](行为规范001.lean#L51) · [第 23 条 · 普遍禁止](条文补录701.lean#L14) · [第 24 条 · 义务](行为规范001.lean#L55) · [第 25 条 · 编制文件](条文补录1601.lean#L12) · [第 26 条 · 义务](行为规范001.lean#L59) · [第 27 条 · 义务](行为规范001.lean#L63) · [第 28 条 · 并列义务](条文补录401.lean#L15) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 31 条 · 条件义务](条文补录401.lean#L28) · [第 32 条 · 周期办理](条文补录1201.lean#L13) · [第 33 条 · 义务](行为规范001.lean#L67) · [第 34 条 · 分句条件义务](条文补录601.lean#L27) · [第 35 条 · 并列义务](条文补录401.lean#L41) · [第 36 条 · 义务](行为规范001.lean#L71) · [第 37 条 · 并列三项任务](条文补录1101.lean#L13) · [第 38 条 · 职责分工事项](条文补录801.lean#L26) · [第 39 条 · 分句条件义务](条文补录601.lean#L40) · [40](莆田市东圳库区水环境保护条例.lean#L32) · [第 41 条 · 责任转致核对](条文补录3301.lean#L12) · [第 42 条 · 分句条件义务](条文补录601.lean#L53) · [第 43 条 · 罚款区间](条文补录001.lean#L60) · [第 44 条 · 罚款区间](条文补录001.lean#L76) · [第 45 条 · 罚款区间](数值规则.lean#L11) · [第 46 条 · 罚款区间](条文补录001.lean#L94) · [第 47 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 48 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 49 条 · 何时开始施行](条文补录14202.lean#L14) |
| [莆田市中小学校幼儿园规划建设条例](原文/莆田市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643508b3595e08) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 并列义务](条文补录401.lean#L54) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 数量下限](条文补录101.lean#L13) · [第 7 条 · 规定要求核对](条文补录1401.lean#L26) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 9 条 · 办理程度核对](条文补录2501.lean#L13) · [第 10 条 · 数量上限](条文补录101.lean#L26) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 12 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [14](莆田市中小学校幼儿园规划建设条例.lean#L11) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 19 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 20 条 · 规定要求核对](条文补录1401.lean#L39) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 23 条 · 分句条件义务](条文补录601.lean#L66) · [第 24 条 · 条件禁止](条文补录401.lean#L67) · [第 25 条 · 并列两项任务](条文补录1101.lean#L26) · [第 26 条 · 条件许可行为](条文补录901.lean#L12) · [第 27 条 · 义务限定核对·用途限定](条文补录10001.lean#L12) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 32 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 33 条 · 何时开始施行](条文补录001.lean#L107) |
| [莆田市人民代表大会及其常务委员会立法条例](原文/莆田市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 并列三项任务](条文补录1101.lean#L39) · [第 6 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 7 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 8 条 · 办理程度核对](条文补录2501.lean#L39) · [第 9 条 · 主体许可行为](条文补录901.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L78) · [第 11 条 · 义务](行为规范001.lean#L82) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L52) · [第 13 条 · 条件义务](条文补录401.lean#L80) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 16 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 18 条 · 条件义务](条文补录401.lean#L93) · [第 19 条 · 并列行为核对](条文补录2301.lean#L26) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L13) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 27 条 · 过半数](条文补录101.lean#L39) · [第 28 条 · 条件许可行为](条文补录901.lean#L38) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 30 条 · 分句条件义务](条文补录601.lean#L92) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 32 条 · 条件义务](条文补录401.lean#L106) · [第 33 条 · 报告报送要求](条文补录2401.lean#L11) · [34](莆田市人民代表大会及其常务委员会立法条例.lean#L13) · [第 35 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 36 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 37 条 · 可选决策程序](条文补录3101.lean#L54) · [第 38 条 · 过半数](条文补录101.lean#L53) · [第 39 条 · 可选决策程序](条文补录3101.lean#L68) · [第 40 条 · 日数余量](条文补录001.lean#L120) · [第 41 条 · 及时办理](条文补录1201.lean#L39) · [第 42 条 · 制定编制主体](条文补录2201.lean#L25) · [第 43 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 45 条 · 日数余量](条文补录001.lean#L133) · [第 46 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 47 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 49 条 · 日数余量](条文补录001.lean#L148) · [第 50 条 · 义务](行为规范001.lean#L86) · [第 51 条 · 直接负责事项](条文补录801.lean#L56) · [第 52 条 · 条件许可行为](条文补录901.lean#L51) · [第 53 条 · 条件许可行为](条文补录901.lean#L64) · [第 54 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 55 条 · 公告发布主体](条文补录2201.lean#L38) · [第 56 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 57 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 58 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 59 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 60 条 · 加强工作](条文补录1701.lean#L12) · [第 61 条 · 条件义务](条文补录401.lean#L119) · [第 62 条 · 分句条件义务](条文补录601.lean#L105) · [第 63 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 64 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 65 条 · 何时开始施行](条文补录14202.lean#L28) |
| [莆田市分级诊疗促进条例](原文/莆田市分级诊疗促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f81e0a3b5783) | 25 | [1](莆田市分级诊疗促进条例.lean#L11) · [2](莆田市分级诊疗促进条例.lean#L30) · [3](莆田市分级诊疗促进条例.lean#L48) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 义务](行为规范001.lean#L93) · [第 8 条 · 义务](行为规范001.lean#L97) · [第 9 条 · 义务](行为规范001.lean#L101) · [第 10 条 · 义务](行为规范001.lean#L105) · [第 11 条 · 义务](行为规范001.lean#L109) · [第 12 条 · 义务](行为规范001.lean#L113) · [第 13 条 · 义务](行为规范001.lean#L117) · [14](莆田市分级诊疗促进条例.lean#L65) · [第 15 条 · 义务](行为规范001.lean#L121) · [第 16 条 · 义务](行为规范001.lean#L125) · [第 17 条 · 并列三项任务](条文补录1101.lean#L52) · [第 18 条 · 义务](行为规范001.lean#L129) · [第 19 条 · 组织活动](条文补录1701.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L133) · [第 21 条 · 分句条件义务](条文补录601.lean#L118) · [22](莆田市分级诊疗促进条例.lean#L82) · [第 23 条 · 法律法规转致](条文补录1001.lean#L13) · [24](莆田市分级诊疗促进条例.lean#L102) · [第 25 条 · 何时开始施行](条文补录001.lean#L161) |
| [莆田市历史文化名城保护条例](原文/莆田市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L140) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L132) · [第 9 条 · 条件义务](条文补录401.lean#L145) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 11 条 · 清单义务适用](条文补录2001.lean#L13) · [第 12 条 · 可选申请及提议](条文补录3101.lean#L82) · [第 13 条 · 条件义务](条文补录401.lean#L158) · [第 14 条 · 层级履行核对](条文补录4701.lean#L28) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 16 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 17 条 · 并列义务](条文补录401.lean#L171) · [第 18 条 · 制定编制主体](条文补录2201.lean#L51) · [第 19 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 20 条 · 条件义务](条文补录401.lean#L184) · [第 21 条 · 禁止行为](条文补录001.lean#L174) · [第 22 条 · 条件义务](条文补录401.lean#L197) · [第 23 条 · 支持事项](条文补录1501.lean#L26) · [第 24 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 28 条 · 并列三项任务](条文补录1101.lean#L65) · [第 29 条 · 法律法规转致](条文补录1001.lean#L26) · [第 30 条 · 罚款区间](条文补录001.lean#L195) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L39) · [32](莆田市历史文化名城保护条例.lean#L11) · [33](施行日期.lean#L1) |
| [莆田市城乡环境卫生管理条例](原文/莆田市城乡环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [3](莆田市城乡环境卫生管理条例.lean#L41) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 6 条 · 义务](行为规范001.lean#L147) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [9](莆田市城乡环境卫生管理条例.lean#L11) · [第 10 条 · 并列义务](条文补录401.lean#L210) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 12 条 · 禁止行为](条文补录001.lean#L210) · [第 13 条 · 禁止行为](条文补录001.lean#L228) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L151) · [第 17 条 · 义务与禁止](条文补录601.lean#L144) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 19 条 · 并列行为核对](条文补录2301.lean#L40) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 21 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 23 条 · 及时办理](条文补录1201.lean#L52) · [第 24 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 25 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 26 条 · 义务](行为规范001.lean#L155) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 28 条 · 条件义务](条文补录401.lean#L223) · [第 29 条 · 义务](行为规范001.lean#L159) · [第 30 条 · 标准规范核对](条文补录1401.lean#L65) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 34 条 · 条件义务](条文补录401.lean#L236) · [第 35 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 36 条 · 罚款区间](条文补录001.lean#L246) · [第 37 条 · 罚款区间](条文补录001.lean#L259) · [第 38 条 · 罚款区间](条文补录001.lean#L277) · [第 39 条 · 罚款区间](条文补录001.lean#L294) · [第 40 条 · 限期指令核对](条文补录2601.lean#L12) · [第 41 条 · 罚款区间](数值规则.lean#L24) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 44 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 45 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 46 条 · 何时开始施行](条文补录14202.lean#L45) |
| [莆田市城市内河管理条例](原文/莆田市城市内河管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558ace1567eb) | 22 | [1](莆田市城市内河管理条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 职责分工事项](条文补录801.lean#L101) · [第 7 条 · 加强工作](条文补录1701.lean#L51) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 9 条 · 义务](行为规范001.lean#L166) · [第 10 条 · 义务](行为规范001.lean#L170) · [第 11 条 · 标准规范核对](条文补录1401.lean#L91) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 13 条 · 义务](行为规范001.lean#L174) · [第 14 条 · 义务](行为规范001.lean#L178) · [第 15 条 · 数量下限](条文补录101.lean#L67) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 17 条 · 义务](行为规范001.lean#L182) · [第 18 条 · 禁止行为](条文补录001.lean#L313) · [第 19 条 · 法律法规转致](条文补录1001.lean#L78) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 21 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 22 条 · 何时开始施行](条文补录14202.lean#L59) |
| [莆田市城市园林绿化管理条例](原文/莆田市城市园林绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05588f89e2764) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L68) · [3](莆田市城市园林绿化管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 6 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 7 条 · 条件义务](条文补录401.lean#L249) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 9 条 · 比例下限](条文补录101.lean#L79) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L189) · [第 12 条 · 鼓励事项](条文补录1501.lean#L40) · [第 13 条 · 条件义务](条文补录401.lean#L262) · [第 14 条 · 条件义务](条文补录401.lean#L275) · [第 15 条 · 分句条件禁止](条文补录601.lean#L196) · [第 16 条 · 分句条件义务](条文补录601.lean#L209) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 18 条 · 办理管理主体](条文补录2201.lean#L64) · [第 19 条 · 义务](行为规范001.lean#L193) · [第 20 条 · 禁止](行为规范001.lean#L197) · [第 21 条 · 工作日数余量](条文补录001.lean#L333) · [第 22 条 · 并列行为核对](条文补录2301.lean#L54) · [第 23 条 · 义务](行为规范001.lean#L201) · [第 24 条 · 并列行为核对](条文补录2301.lean#L68) · [第 25 条 · 禁止行为](条文补录001.lean#L353) · [第 26 条 · 义务](行为规范001.lean#L205) · [第 27 条 · 并列三项任务](条文补录1101.lean#L78) · [第 28 条 · 法律法规转致](条文补录1001.lean#L104) · [第 29 条 · 限期指令核对](条文补录2601.lean#L26) · [第 30 条 · 罚款区间](数值规则.lean#L37) · [第 31 条 · 限期指令核对](条文补录2601.lean#L40) · [第 32 条 · 罚款区间](条文补录001.lean#L375) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 34 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 35 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L25) · [第 36 条 · 何时开始施行](条文补录14202.lean#L73) |
| [莆田市城市生态绿心保护条例](原文/莆田市城市生态绿心保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 层级职责核对](条文补录4701.lean#L43) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 鼓励事项](条文补录1501.lean#L54) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 8 条 · 组织实施主体](条文补录2201.lean#L77) · [第 9 条 · 可选办理方式](条文补录3101.lean#L96) · [第 10 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 11 条 · 周期办理](条文补录1201.lean#L65) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L212) · [第 15 条 · 衔接关系核对](条文补录2701.lean#L51) · [第 16 条 · 禁止行为](条文补录001.lean#L388) · [17](莆田市城市生态绿心保护条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L216) · [19](莆田市城市生态绿心保护条例.lean#L33) · [第 20 条 · 义务](行为规范001.lean#L220) · [第 21 条 · 并列三项任务](条文补录1101.lean#L91) · [第 22 条 · 义务](行为规范001.lean#L224) · [第 23 条 · 义务](行为规范001.lean#L228) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 27 条 · 罚款区间](条文补录001.lean#L409) · [第 28 条 · 任一情形](条文补录001.lean#L422) · [第 29 条 · 罚款区间](数值规则.lean#L50) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 31 条 · 法律法规转致](条文补录1001.lean#L130) · [32](莆田市城市生态绿心保护条例.lean#L48) |
| [莆田市山体保护条例](原文/莆田市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558751c72748) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 数量下限](条文补录101.lean#L97) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L235) · [第 7 条 · 义务](行为规范001.lean#L239) · [第 8 条 · 规划方案核对](条文补录1401.lean#L130) · [第 9 条 · 义务](行为规范001.lean#L243) · [第 10 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 12 条 · 制定编制主体](条文补录2201.lean#L90) · [第 13 条 · 义务](行为规范001.lean#L247) · [第 14 条 · 禁止行为](条文补录001.lean#L438) · [第 15 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L251) · [第 19 条 · 阶段禁止](条文补录501.lean#L15) · [第 20 条 · 条件禁止](条文补录401.lean#L288) · [第 21 条 · 并列义务](条文补录401.lean#L301) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 23 条 · 并列两项任务](条文补录1101.lean#L104) · [第 24 条 · 工作日数余量](条文补录001.lean#L460) · [第 25 条 · 法律法规转致](条文补录1001.lean#L143) · [第 26 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 27 条 · 罚款区间](条文补录001.lean#L473) · [第 28 条 · 同版引款前件](条文补录10201.lean#L12) · [第 29 条 · 罚款区间](数值规则.lean#L63) · [第 30 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 31 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [32](莆田市山体保护条例.lean#L11) · [第 33 条 · 何时开始施行](条文补录14202.lean#L87) |
| [莆田市文明行为促进条例](原文/莆田市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745) | 53 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L46) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 办理程度核对](条文补录2501.lean#L91) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [9](莆田市文明行为促进条例.lean#L11) · [第 10 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 11 条 · 制定文件](条文补录1601.lean#L168) · [第 12 条 · 并列三项任务](条文补录1101.lean#L117) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 14 条 · 主体许可行为](条文补录901.lean#L77) · [第 15 条 · 规定要求核对](条文补录1401.lean#L143) · [第 16 条 · 鼓励事项](条文补录1501.lean#L68) · [第 17 条 · 会同办理](条文补录1201.lean#L78) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 21 条 · 并列两项任务](条文补录1101.lean#L130) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L125) · [23](莆田市文明行为促进条例.lean#L40) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 25 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 28 条 · 条件许可行为](条文补录901.lean#L90) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 30 条 · 组织开展职责核对](条文补录2801.lean#L26) · [第 31 条 · 并列义务](条文补录401.lean#L314) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 33 条 · 加强工作](条文补录1701.lean#L64) · [第 34 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 36 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 37 条 · 制定文件](条文补录1601.lean#L194) · [第 38 条 · 条件权利行使](条文补录901.lean#L103) · [第 39 条 · 分句条件义务](条文补录601.lean#L235) · [第 40 条 · 许可条件与方式](条文补录2101.lean#L64) · [第 41 条 · 法律法规转致](条文补录1001.lean#L156) · [第 42 条 · 罚款区间](条文补录001.lean#L492) · [第 43 条 · 罚款区间](数值规则.lean#L76) · [第 44 条 · 罚款区间](条文补录001.lean#L506) · [第 45 条 · 罚款区间](条文补录001.lean#L519) · [第 46 条 · 罚款区间](条文补录001.lean#L537) · [第 47 条 · 罚款区间](条文补录001.lean#L552) · [第 48 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 49 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 50 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 51 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L39) · [第 52 条 · 本法规术语与完整定义的双向比对](条文补录14204.lean#L12) · [第 53 条 · 何时开始施行](条文补录14202.lean#L101) |
| [莆田市木兰溪流域保护条例](原文/莆田市木兰溪流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 8 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L258) · [第 10 条 · 义务](行为规范001.lean#L262) · [第 11 条 · 义务](行为规范001.lean#L266) · [第 12 条 · 义务](行为规范001.lean#L270) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 14 条 · 并列三项任务](条文补录1101.lean#L143) · [第 15 条 · 并列义务](条文补录401.lean#L327) · [第 16 条 · 义务](行为规范001.lean#L274) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 18 条 · 条件义务](条文补录401.lean#L340) · [第 19 条 · 分项禁止](条文补录301.lean#L63) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 21 条 · 条件义务](条文补录401.lean#L353) · [第 22 条 · 统筹协调职责核对](条文补录2801.lean#L52) · [第 23 条 · 义务](行为规范001.lean#L278) · [第 24 条 · 义务](行为规范001.lean#L282) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 26 条 · 并列公开核对](条文补录2301.lean#L82) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 30 条 · 禁止行为](条文补录001.lean#L567) · [第 31 条 · 义务](行为规范001.lean#L286) · [第 32 条 · 加强工作](条文补录1701.lean#L90) · [第 33 条 · 开展活动](条文补录1701.lean#L103) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 35 条 · 义务](行为规范001.lean#L290) · [第 36 条 · 义务](行为规范001.lean#L294) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L220) · [38](莆田市木兰溪流域保护条例.lean#L11) · [第 39 条 · 义务](行为规范001.lean#L298) · [第 40 条 · 义务](行为规范001.lean#L302) · [第 41 条 · 并列两项任务](条文补录1101.lean#L156) · [第 42 条 · 义务](行为规范001.lean#L306) · [第 43 条 · 义务](行为规范001.lean#L310) · [第 44 条 · 法律法规转致](条文补录1001.lean#L169) · [第 45 条 · 任一情形](条文补录001.lean#L585) · [第 46 条 · 罚款区间](条文补录001.lean#L600) · [第 47 条 · 罚款区间](条文补录001.lean#L614) · [第 48 条 · 罚款区间](数值规则.lean#L89) · [第 49 条 · 任一情形](条文补录001.lean#L627) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 51 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 52 条 · 何时开始施行](条文补录14401.lean#L14) |
| [莆田市湄洲岛保护管理条例](原文/莆田市湄洲岛保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 义务](行为规范001.lean#L317) · [第 5 条 · 分项义务](条文补录301.lean#L153) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L321) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 11 条 · 制定文件](条文补录1601.lean#L233) · [第 12 条 · 条件义务](条文补录401.lean#L379) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 14 条 · 条件义务](条文补录401.lean#L392) · [15](莆田市湄洲岛保护管理条例.lean#L58) · [第 16 条 · 制定编制主体](条文补录2201.lean#L103) · [第 17 条 · 办理程度核对](条文补录2501.lean#L130) · [18](莆田市湄洲岛保护管理条例.lean#L11) · [19](莆田市湄洲岛保护管理条例.lean#L30) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 23 条 · 办理程度核对](条文补录2501.lean#L143) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 26 条 · 禁止行为](条文补录001.lean#L644) · [第 27 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 28 条 · 罚款上限](条文补录101.lean#L110) · [第 29 条 · 罚款区间](数值规则.lean#L102) · [第 30 条 · 罚款区间](条文补录001.lean#L663) · [第 31 条 · 罚款区间](条文补录001.lean#L676) · [第 32 条 · 罚款区间](条文补录001.lean#L689) · [第 33 条 · 罚款区间](条文补录001.lean#L706) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 35 条 · 法律法规转致](条文补录1001.lean#L208) · [第 36 条 · 何时开始施行](条文补录001.lean#L720) |
| [莆田市莆仙戏保护传承条例](原文/莆田市莆仙戏保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21bfbb410f03) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L173) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 6 条 · 开展活动](条文补录1701.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L328) · [第 8 条 · 加强工作](条文补录1701.lean#L129) · [第 9 条 · 加强工作](条文补录1701.lean#L142) · [第 10 条 · 支持事项](条文补录1501.lean#L96) · [第 11 条 · 加强工作](条文补录1701.lean#L155) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 16 条 · 并列两项任务](条文补录1101.lean#L169) · [第 17 条 · 义务](行为规范001.lean#L332) · [第 18 条 · 法律法规转致](条文补录1001.lean#L221) · [第 19 条 · 罚款区间](数值规则.lean#L115) · [第 20 条 · 责令事项核对](条文补录2601.lean#L54) · [21](莆田市莆仙戏保护传承条例.lean#L11) · [第 22 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L53) · [第 23 条 · 可选参照与事项核对](条文补录8501.lean#L81) · [第 24 条 · 何时开始施行](条文补录001.lean#L733) |
| [莆田市河湖林田长制条例](原文/莆田市河湖林田长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558a1d112787) | 20 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 7 条 · 分项义务](条文补录301.lean#L85) · [第 8 条 · 分项义务](条文补录301.lean#L108) · [第 9 条 · 分项义务](条文补录301.lean#L130) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 11 条 · 逐年办理](条文补录1201.lean#L104) · [第 12 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 14 条 · 并列义务](条文补录401.lean#L366) · [第 15 条 · 周期办理](条文补录1201.lean#L117) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 17 条 · 逐年办理](条文补录1201.lean#L130) · [第 18 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 19 条 · 可选行为及其限定核对](条文补录7601.lean#L92) · [第 20 条 · 何时开始施行](条文补录14202.lean#L115) |
| [莆田市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定](原文/莆田市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da1401840e05adf54468) | 待核 | [原文第 29 行](原文/莆田市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md?plain=1#L29) · [节选 · 闽江流域协同保护的四项措施](条文节选.lean#L8) |
