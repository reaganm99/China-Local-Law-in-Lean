# 郴州市地方性法规

[返回湖南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 407 / 407 个可计条号，其中 395 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [郴州市人民代表大会及其常务委员会制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565)

索引公布日 2020-04-20，施行日 2020-05-01。

> 第二条　市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及其相关活动，适用本条例。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](郴州市人民代表大会及其常务委员会制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。市人大及其常委会办理地方性法规制定、修改、废止、解释及相关活动适用本条例。 -/
def scope2 (cityBody localRegulationActivity : Bool) : Bool :=
  cityBody && localRegulationActivity

theorem scope_requires_city_body (activity : Bool) : scope2 false activity = false := by
  simp [scope2]

example : scope2 true true = true := by decide
example : scope2 false true = false := by decide
```

</details>

> 第四十四条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。

[第 44 条 · 表决未获通过后的重新提出 · 查看 Lean 形式化](郴州市人民代表大会及其常务委员会制定地方性法规条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表决未获通过后的重新提出。表决未获通过且提案人认为必须制定的，可以按条例程序重新提出，是否列入议程由主席团、主任会议决定。 -/
def agenda44 (voteFailed deemedNecessary procedureFollowed agendaApproved : Bool) : Bool :=
  voteFailed && deemedNecessary && procedureFollowed && agendaApproved

theorem agenda_requires_decision (failed necessary procedure : Bool) : agenda44 failed necessary procedure false = false := by
  simp [agenda44]

example : agenda44 true true true true = true := by decide
example : agenda44 true true true false = false := by decide
```

</details>

### [郴州市历史文化名城名镇名村保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299)

索引公布日 2018-12-20，施行日 2019-03-01。

> 第五条　市、县（市、区）人民政府历史文化名城名镇名村保护委员会成立专家委员会，由规划、文物、文化、房产、交通、建筑、国土资源、环保、园林、历史、旅游、水利、法律等方面的专家组成，负责对保护规划、保护名录、保护措施、保护修缮、预保护对象确定等事项进行论证或者评审，为市、县（市、区）人民政府决策提供咨询意见。

[第 5 条 · 第五条 · 查看 Lean 形式化](郴州市历史文化名城名镇名村保护条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条。市、县（市、区）保护委员会成立专家委员会；专家委员会对所列保护事项论证或者评审，并为同级政府决策提供咨询意见 -/
inductive CommitteeLevel where
  | city | countyLevel

def mustEstablishExpertCommittee : CommitteeLevel → Bool
  | .city | .countyLevel => true

inductive Expertise where
  | planning | relics | culture | property | transport | architecture
  | landResources | environment | landscape | history | tourism | water | law | other
  deriving DecidableEq

def expresslyListedExpertise (field : Expertise) : Bool :=
  field != .other

inductive ProtectionMatter where
  | plan | register | measures | restoration | provisionalObject | other
  deriving DecidableEq

inductive ExpertProcess where
  | deliberation | review | approval
  deriving DecidableEq

def listedConsultativeWork (matter : ProtectionMatter) (process : ExpertProcess)
    (adviceForGovernmentDecision : Bool) : Bool :=
  matter != .other && process != .approval && adviceForGovernmentDecision

theorem listedProtectionMattersCanBeReviewed (matter : ProtectionMatter)
    (listed : matter ≠ .other) :
    listedConsultativeWork matter .review true = true := by
  cases matter <;> simp_all [listedConsultativeWork]

example : listedConsultativeWork .plan .deliberation true = true := by decide
example : listedConsultativeWork .plan .approval true = false := by decide
example : listedConsultativeWork .restoration .review false = false := by decide
example : mustEstablishExpertCommittee .countyLevel = true := by decide
```

</details>

> 第十条　申报历史文化名城、名镇、名村，应当具备以下条件：
> （一）保存文物特别丰富；
> （二）历史建筑集中成片；
> （三）保留着传统格局和历史风貌；
> （四）历史上曾经作为政治、经济、文化、交通中心或者军事要地，或者发生过重要历史事件，或者其传统产业、历史上建设的重大工程对本地区的发展产生过重要影响，或者能够集中反映本地区建筑的文化特色、民族特色。
> 申报历史文化名城的，在所申报的历史文化名城保护范围内应当具有两个以上的历史文化街区。

[第 10 条 · 历史文化名城、名镇、名村申报条件 · 查看 Lean 形式化](郴州市历史文化名城名镇名村保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文化名城、名镇、名村申报条件。共同条件包括文物丰富、历史建筑集中、保留传统格局与历史风貌以及符合第四项至少一种情形。名城保护范围内另须有两个以上历史文化街区。 -/
def commonHeritageConditions (richRelics clusteredBuildings traditionalLayout historicAppearance
    formerCenterOrStrategicSite majorEvent regionalDevelopmentImpact regionalBuildingCharacter :
    Bool) : Prop :=
  richRelics = true ∧ clusteredBuildings = true ∧ traditionalLayout = true ∧
    historicAppearance = true ∧
    (formerCenterOrStrategicSite = true ∨ majorEvent = true ∨
      regionalDevelopmentImpact = true ∨ regionalBuildingCharacter = true)

def heritageApplicationMeetsConditions (commonConditions : Prop) (isCity : Bool)
    (districtsWithinProtectionArea : Nat) : Prop :=
  commonConditions ∧ (isCity = true → 2 ≤ districtsWithinProtectionArea)

theorem twoDistrictsSatisfyCityThresholdWhenCoreConditionsHold {commonConditions : Prop}
    (h : commonConditions) : heritageApplicationMeetsConditions commonConditions true 2 :=
  ⟨h, fun _ => by decide⟩

example : heritageApplicationMeetsConditions
    (commonHeritageConditions true true true true false true false false) true 2 := by
  unfold heritageApplicationMeetsConditions commonHeritageConditions
  decide
example : ¬ heritageApplicationMeetsConditions
    (commonHeritageConditions true true true true false true false false) true 1 := by
  unfold heritageApplicationMeetsConditions commonHeritageConditions
  decide
```

</details>

> 第三十四条　市、县（市、区）人民政府可以组织有关部门依照相关法律、法规采取收购、产权置换等方式，取得非国有历史建筑所有权或者使用权，并通过公开招标等方式，选择符合要求的公民、法人或者其他组织对历史建筑进行利用。

[第 34 条 · 非国有历史建筑依法取得权利后的利用主体选择 · 查看 Lean 形式化](郴州市历史文化名城名镇名村保护条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非国有历史建筑依法取得权利后的利用主体选择。政府可依法取得非国有历史建筑的所有权或使用权，通过公开招标等方式选择符合要求的利用主体。 -/
def historicBuildingSelectionAuthorized (lawfulOwnership lawfulUseRight
    selectionMethodCompliant eligibleUser : Bool) : Prop :=
  (lawfulOwnership = true ∨ lawfulUseRight = true) ∧
    selectionMethodCompliant = true ∧ eligibleUser = true

theorem lawfullyAcquiredUseRightCanSupportSelection (lawfulOwnership : Bool) :
    historicBuildingSelectionAuthorized lawfulOwnership true true true :=
  ⟨Or.inr rfl, rfl, rfl⟩

example : historicBuildingSelectionAuthorized true false true true := by
  unfold historicBuildingSelectionAuthorized
  decide
example : ¬ historicBuildingSelectionAuthorized true false true false := by
  unfold historicBuildingSelectionAuthorized
  decide
```

</details>

### [郴州市城区养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea)

索引公布日 2021-12-16，施行日 2022-03-01。

> 第八条　饲养犬只，应当选择能够适应城市环境的温顺犬只品种，不得饲养禁养犬只。
> 禁养犬只名录由市公安机关会同市农业农村部门确定，并在本条例实施前向社会公布。

[第 8 条 · 饲养犬只的品种要求 · 查看 Lean 形式化](郴州市城区养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饲养犬只的品种要求。犬只品种应温顺且能适应城市环境，不得饲养禁养犬只。 -/
def breedCompliant (urbanAdapted gentle prohibited : Bool) : Prop :=
  urbanAdapted = true ∧ gentle = true ∧ prohibited = false

theorem compliantBreedIsUrbanAdaptedAndNotProhibited {adapted gentle prohibited : Bool}
    (h : breedCompliant adapted gentle prohibited) :
    adapted = true ∧ prohibited = false :=
  ⟨h.1, h.2.2⟩

example : breedCompliant true true false := by
  unfold breedCompliant
  decide
example : ¬ breedCompliant true true true := by
  unfold breedCompliant
  decide
```

</details>

> 第二十六条　养犬人在一年内因违法养犬行为累计受到行政处罚三次以上的，由公安机关注销其养犬登记，没收犬只，两年内不再予以养犬登记。

[第 26 条 · 养犬登记注销、犬只没收和限制再登记的共同适用门槛 · 查看 Lean 形式化](郴州市城区养犬管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬登记注销、犬只没收和限制再登记的共同适用门槛。一年内因违法养犬行为累计受到三次以上行政处罚的，适用该条所列三项后果。 -/
def repeatPenaltyTrigger (dogKeepingPenaltiesWithinYear : Nat) : Prop :=
  3 ≤ dogKeepingPenaltiesWithinYear

theorem repeatPenaltyTriggerPersists {earlier later : Nat}
    (h : repeatPenaltyTrigger earlier) (increased : earlier ≤ later) :
    repeatPenaltyTrigger later :=
  Nat.le_trans h increased

example : repeatPenaltyTrigger 3 := by
  unfold repeatPenaltyTrigger
  decide
example : ¬ repeatPenaltyTrigger 2 := by
  unfold repeatPenaltyTrigger
  decide
```

</details>

### [郴州市城区农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0)

索引公布日 2019-12-04，施行日 2020-03-01。

> 第八条　市、县（市、区）人民政府商务管理部门应当会同自然资源和规划、住房和城乡建设、应急管理、市场监督管理、城市管理、公安机关交通管理等部门制定农贸市场建设要求和验收规范，报本级人民政府批准后向社会公布。

[第 8 条 · 农贸市场建设要求和验收规范的制定与公布程序 · 查看 Lean 形式化](郴州市城区农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场建设要求和验收规范的制定与公布程序。商务管理部门会同相关部门制定规范，报本级人民政府批准后向社会公布。 -/
def marketStandardsPublicationCompliant (jointlyFormulated approvedBeforePublication : Bool) :
    Prop :=
  jointlyFormulated = true ∧ approvedBeforePublication = true

theorem marketStandardsPublicationRequiresApproval (jointlyFormulated : Bool) :
    ¬ marketStandardsPublicationCompliant jointlyFormulated false := by
  intro h
  cases h.2

example : marketStandardsPublicationCompliant true true := by
  unfold marketStandardsPublicationCompliant
  decide
example : ¬ marketStandardsPublicationCompliant false true := by
  unfold marketStandardsPublicationCompliant
  decide
```

</details>

> 第十一条　本条例实施前已建成的不符合建设要求和验收规范的农贸市场，市、县（市、区）人民政府应当采取有效措施组织、督促市场开办者实施提质改造，提质改造后经验收合格的，由本级人民政府给予补助。

[第 11 条 · 既有不达标农贸市场提质改造补助 · 查看 Lean 形式化](郴州市城区农贸市场管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有不达标农贸市场提质改造补助。适用于条例实施前已建成且不符合建设要求和验收规范的市场，提质改造后经验收合格，由本级政府给予补助。 -/
def marketUpgradeSubsidyDue (preexisting failedStandards upgraded passedAcceptance : Bool) :
    Prop :=
  preexisting = true ∧ failedStandards = true ∧ upgraded = true ∧ passedAcceptance = true

theorem upgradedMarketSubsidyDependsOnAcceptance (passedAcceptance : Bool) :
    marketUpgradeSubsidyDue true true true passedAcceptance ↔ passedAcceptance = true := by
  simp [marketUpgradeSubsidyDue]

example : marketUpgradeSubsidyDue true true true true := by
  unfold marketUpgradeSubsidyDue
  decide
example : ¬ marketUpgradeSubsidyDue true true true false := by
  unfold marketUpgradeSubsidyDue
  decide
```

</details>

> 第十七条　农贸市场开办者应当履行农贸市场环境卫生责任，保持干净整洁。
> 农贸市场开办者应当设置垃圾分类收集容器，督促场内经营者分类投放垃圾。
> 农贸市场开办者应当做好防疫消毒和病媒生物防控工作，将场内病媒生物密度控制在国家规定的范围内。

[第 17 条 · 市场开办者的分类投放管理义务 · 查看 Lean 形式化](郴州市城区农贸市场管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场开办者的分类投放管理义务。市场开办者应当设置分类收集容器，并督促场内经营者分类投放。 -/
def wasteSortingDutiesMet (providesContainers supervisesSorting : Bool) : Prop :=
  providesContainers = true ∧ supervisesSorting = true

theorem sortingContainersAloneAreInsufficient :
    ¬ wasteSortingDutiesMet true false := by
  unfold wasteSortingDutiesMet
  decide

example : wasteSortingDutiesMet true true := by
  unfold wasteSortingDutiesMet
  decide
example : ¬ wasteSortingDutiesMet false true := by
  unfold wasteSortingDutiesMet
  decide
```

</details>

> 第二十一条　场内经营者禁止使用明火作业、乱拉乱接电线和经营、使用、储存易燃易爆物品等危害农贸市场公共安全的行为。

[第 21 条 · 第二十一条行政禁止 · 查看 Lean 形式化](郴州市城区农贸市场管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条行政禁止。场内经营者不得从事明火作业、乱拉乱接电线、经营使用储存易燃易爆物品或其他危害农贸市场公共安全的行为 -/
inductive MarketConduct where
  | openFlameWork | improperWiring | tradeFlammableOrExplosiveGoods
  | useFlammableOrExplosiveGoods | storeFlammableOrExplosiveGoods | other
  deriving DecidableEq

def conductProhibited (isOnSiteOperator threatensMarketPublicSafety : Bool)
    (conduct : MarketConduct) : Bool :=
  isOnSiteOperator && (conduct != .other || threatensMarketPublicSafety)

theorem listedConductIsProhibitedForMarketOperators (conduct : MarketConduct)
    (listed : conduct ≠ .other) (danger : Bool) :
    conductProhibited true danger conduct = true := by
  cases conduct <;> simp_all [conductProhibited]

example : conductProhibited true false .openFlameWork = true := by decide
example : conductProhibited true false .other = false := by decide
example : conductProhibited false true .improperWiring = false := by decide
```

</details>

### [郴州市城市市容环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23)

索引公布日 2026-10-23，施行日 2026-10-23。

> 第三条　市容环境卫生管理工作坚持统一领导、分级负责、属地管理、公众参与、社会监督的原则。

[第 3 条 · 市容环境卫生管理原则 · 查看 Lean 形式化](郴州市城市市容环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容环境卫生管理原则。市容环境卫生管理坚持统一领导、分级负责、属地管理、公众参与和社会监督。 -/
def principles3 (unified tiered territorial publicParticipation oversight : Bool) : Bool :=
  unified && tiered && territorial && publicParticipation && oversight

theorem principles_require_participation (u t l o : Bool) : principles3 u t l false o = false := by
  simp [principles3]

example : principles3 true true true true true = true := by decide
example : principles3 true true true false true = false := by decide
```

</details>

> 第三十三条　公民不得有下列影响公共环境卫生的行为：
> （一）随地吐痰、便溺，乱扔果皮、纸屑、烟头、槟榔渣、口香糖、塑料袋、包装物等废弃物；
> （二）乱倒油渍、污水；
> （三）乱扔动物尸体；
> （四）在禁止区域燃放烟花爆竹；
> （五）驾驶或者乘坐机动车时，向车外抛撒物品；
> （六）其他影响公共环境卫生的行为。

[第 33 条 · 驾驶或乘车时向车外抛撒物品 · 查看 Lean 形式化](郴州市城市市容环境卫生管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 驾驶或乘车时向车外抛撒物品。驾驶或乘坐机动车时向车外抛撒物品属于禁止的行为。 -/
def throwing33 (driving riding throwsOutside : Bool) : Bool :=
  (driving || riding) && throwsOutside

theorem throwing_applies_to_passenger (driving : Bool) : throwing33 driving true true = true := by
  cases driving <;> decide

example : throwing33 false true true = true := by decide
example : throwing33 true false false = false := by decide
```

</details>

### [郴州市房屋安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a)

索引公布日 2017-10-17，施行日 2018-01-01。

> 第二条　本市行政区域内国有土地上合法建造并投入使用房屋的安全管理适用本条例。
> 房屋消防安全，电梯、供水、供电、供气、防雷等专业设施设备的安全管理，违法建筑的处置，按照有关法律、法规的规定执行。
> 法律、法规对军队、宗教团体、文物保护单位的房屋安全管理另有规定的，从其规定。

[第 2 条 · 一般房屋安全管理的适用范围 · 查看 Lean 形式化](郴州市房屋安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般房屋安全管理的适用范围。本市国有土地上合法建造并投入使用的房屋纳入一般范围，另有专门规定时按其规定。 -/
def coverage2 (withinCity stateLand legallyBuilt inUse : Bool) : Bool :=
  withinCity && stateLand && legallyBuilt && inUse

theorem coverage_requires_use (city land legal : Bool) : coverage2 city land legal false = false := by
  simp [coverage2]

example : coverage2 true true true true = true := by decide
example : coverage2 true true false true = false := by decide
```

</details>

> 第二十三条　因建设工程施工可能导致建筑物被破坏的下列情形之一的，建设单位应当在施工前委托房屋安全鉴定单位进行安全鉴定：
> （一）进行隧道和桩基、深基坑、采矿、爆破等工程施工，可能造成周边房屋损坏的；
> （二）深基坑工程项目周边四倍基坑开挖深度范围内的一般建筑物以及八倍基坑深度范围内的文物建筑和其他重要建筑；
> （三）人防工程等地下工程施工距离施工边缘四倍埋深范围内的房屋。
> 经鉴定后，建设工程施工影响周边房屋安全的，施工单位应当采取安全措施，消除隐患。施工后造成周边房屋损坏的，施工单位应当立即停止施工，予以修复并依法赔偿。

[第 23 条 · 建设单位施工前的鉴定委托 · 查看 Lean 形式化](郴州市房屋安全管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设单位施工前的鉴定委托。存在条文明列的可能破坏建筑物情形时，建设单位应当在施工前委托房屋安全鉴定单位。 -/
def assessment23 (listedCase beforeWork qualifiedAssessor : Bool) : Bool :=
  !listedCase || (beforeWork && qualifiedAssessor)

theorem assessment_must_precede_work (qualified : Bool) : assessment23 true false qualified = false := by
  simp [assessment23]

example : assessment23 true true true = true := by decide
example : assessment23 true false true = false := by decide
```

</details>

> 第五十一条　房产主管部门和其他有关行政主管部门、乡、镇人民政府、街道办事处及其工作人员违反本条例规定，有下列情形之一的，由所在单位或者其他有权机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：
> （一）未及时查处危害房屋安全违法行为的；
> （二）未督促房屋安全责任人对危险房屋及时治理的；
> （三）在监督检查中发现重大隐患不及时处理造成重大事故的；
> （四）其他滥用职权、玩忽职守、徇私舞弊等违法行为的。

[第 51 条 · 责令改正的主体 · 查看 Lean 形式化](郴州市房屋安全管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正的主体。有关部门、政府、街道办事处及工作人员有列举违法情形的，由所在单位或者其他有权机关责令改正。 -/
def correction51 (listedBreach employingUnit otherCompetentAuthority : Bool) : Bool :=
  listedBreach && (employingUnit || otherCompetentAuthority)

theorem correction_allows_other_authority (employer : Bool) : correction51 true employer true = true := by
  cases employer <;> decide

example : correction51 true false true = true := by decide
example : correction51 true false false = false := by decide
```

</details>

> 第五十二条　本条例中下列用语的含义：
> （一）住宅室内装饰装修，是指城市住宅竣工验收合格后，业主或者住宅使用人对住宅室内进行装饰装修的建筑活动；
> （二）危险房屋，是指结构已严重损坏或者承重构件已属危险构件，随时有可能丧失结构稳定和承载能力，不能保证居住和使用安全的房屋；
> （三）承重结构，是指直接将本身自重与各种外加作用力系统地传递给基础地基的主要结构构件和其连接接点，包括承重墙体、立杆、框架柱、支墩、楼板、梁、屋架、悬索等；
> （四）建筑幕墙，是指采用金属型材、金属连接材、粘结材料、特种玻璃、金属板材及天然石板材等材料构成的玻璃幕墙、金属板幕墙、石材幕墙及组合幕墙；
> （五）既有建筑幕墙，是指各类已竣工验收交付使用的建筑幕墙；
> （六）房屋安全鉴定，是指对房屋结构的安全状况和使用状况进行鉴别、评定；
> （七）异产毗连房屋，是指结构相连或具有共有、共用设备和附属建筑，而为不同所有人所共有的房屋。

[第 52 条 · 既有建筑幕墙术语 · 查看 Lean 形式化](郴州市房屋安全管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有建筑幕墙术语。已竣工验收交付使用的建筑幕墙属于既有建筑幕墙。 -/
def existing52 (curtainWall accepted deliveredForUse : Bool) : Bool :=
  curtainWall && accepted && deliveredForUse

theorem existing_requires_handover (wall accepted : Bool) : existing52 wall accepted false = false := by
  simp [existing52]

example : existing52 true true true = true := by decide
example : existing52 true true false = false := by decide
```

</details>

> 第五十四条　本条例经湖南省人民代表大会常务委员会批准后，由郴州市人民代表大会常务委员会公布，自2018年1月1日起施行。
> PAGE
> 1

[第 54 条 · 何时开始施行 · 查看 Lean 形式化](郴州市房屋安全管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。条例经省人大常委会批准后由市人大常委会公布，条文明定自2018年1月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def commencement54 (yyyymmdd : Nat) : Bool :=
  decide (20180101 ≤ yyyymmdd)

theorem commencement_boundary : commencement54 20180101 = true ∧ commencement54 20171231 = false := by
  decide

example : commencement54 20180101 = true := by decide
example : commencement54 20171231 = false := by decide
```

</details>

### [郴州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97)

索引公布日 2026-10-23，施行日 2026-10-23。

> 第十二条　应当遵守的乡村文明行为规范：
> （一）树立文明乡风，不倚强凌弱、不赌博、不搞低俗活动；
> （二）保护自然风貌和景观，不得破坏文物和历史遗址；
> （三）保持村容村貌整洁，按照相关规定处置病死畜禽尸体和农药、化肥等农业投入品的包装废弃物；
> （四）其他乡村文明行为。

[第 12 条 · 乡村文明行为规范第二项 · 查看 Lean 形式化](郴州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村文明行为规范第二项。保护自然风貌和景观，同时不得破坏文物和历史遗址。 -/
def ruralHeritageCompliant (protectsNaturalFeatures protectsLandscape damagesRelics
    damagesHistoricSites : Bool) : Prop :=
  protectsNaturalFeatures = true ∧ protectsLandscape = true ∧
    damagesRelics = false ∧ damagesHistoricSites = false

theorem ruralHeritageComplianceProtectsLandscapeAndSites {features landscape relics sites : Bool}
    (h : ruralHeritageCompliant features landscape relics sites) :
    landscape = true ∧ sites = false :=
  ⟨h.2.1, h.2.2.2⟩

example : ruralHeritageCompliant true true false false := by
  unfold ruralHeritageCompliant
  decide
example : ¬ ruralHeritageCompliant true true false true := by
  unfold ruralHeritageCompliant
  decide
```

</details>

> 第十五条　应当遵守的生态环境文明行为规范：
> （一）保护野生动物栖息环境，不得猎捕、交易、运输、食用法律法规禁止的野生动物；
> （二）不得在垃圾收集容器内和禁止区域的露天场所焚烧秸秆、树叶、垃圾或者其他废弃物，不得在禁止区域内露天烧烤；
> （三）不得在禁止区域、时间内燃放烟花爆竹和施放孔明灯；
> （四）保护生态环境，保持河道、池塘、水库等水体干净清洁，不得在禁止游泳、垂钓的河道和水域游泳、垂钓，不得使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞；
> （五）其他生态环境文明行为。

[第 15 条 · 第十五条第一、二、四项节选 · 查看 Lean 形式化](郴州市文明行为促进条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十五条第一、二、四项节选。保护野生动物栖息环境，不得对法律法规禁止的野生动物实施列举行为；不得在垃圾收集容器内或禁区露天场所焚烧列举废弃物，禁区不得露天烧烤；保护生态环境、保持水体清洁，并遵守水域游泳、垂钓禁令 -/
inductive WildlifeConduct where
  | hunt | trade | transport | eat | observe

def wildlifeProhibited (legallyProhibitedAnimal : Bool) : WildlifeConduct → Bool
  | .hunt | .trade | .transport | .eat => legallyProhibitedAnimal
  | .observe => false

def habitatAndWaterDutiesMet (habitatProtected ecologyProtected watersKeptClean : Bool) : Bool :=
  habitatProtected && ecologyProtected && watersKeptClean

inductive BurningLocation where
  | wasteContainer | prohibitedOpenAir | other

inductive BurnedMaterial where
  | straw | leaves | garbage | otherWaste | nonWaste
  deriving DecidableEq

def wasteBurningProhibited (location : BurningLocation) (material : BurnedMaterial) : Bool :=
  match location with
  | .wasteContainer | .prohibitedOpenAir => material != .nonWaste
  | .other => false

def barbecueProhibited (openAir prohibitedArea : Bool) : Bool :=
  openAir && prohibitedArea

inductive WaterActivity where
  | swimming | fishing

def waterActivityProhibited (swimmingBanned fishingBanned : Bool) : WaterActivity → Bool
  | .swimming => swimmingBanned
  | .fishing => fishingBanned

theorem restrictedWildlifeConductIsProhibited (conduct : WildlifeConduct)
    (listed : conduct ≠ .observe) : wildlifeProhibited true conduct = true := by
  cases conduct <;> simp_all [wildlifeProhibited]

example : wildlifeProhibited true .trade = true := by decide
example : wildlifeProhibited false .trade = false := by decide
example : wasteBurningProhibited .wasteContainer .leaves = true := by decide
example : wasteBurningProhibited .other .leaves = false := by decide
example : waterActivityProhibited true false .fishing = false := by decide
```

</details>

> 第二十条　倡导下列社会互助文明行为：
> （一）无偿献血，自愿捐献造血干细胞、人体器官（组织）、遗体；
> （二）关爱孤寡空巢老人、留守妇女儿童、失独家庭、残疾人等特殊群体，积极参与扶老、助残、救孤、济困、助学、赈灾、医疗救助、文明劝导、文明知识宣传等慈善和志愿服务活动；
> （三）鼓励支持见义勇为行为，关爱、褒扬见义勇为人员；
> （四）鼓励支持国家机关、社会团体、企事业单位和其他组织利用本单位场所、设施设立文明服务站点，为户外劳动者及其他需要帮助的人员提供临时休息、饮用水、食物加热等便利服务；
> （五）其他社会互助文明行为。

[第 20 条 · 第二十条第二项节选、第三至五项 · 查看 Lean 形式化](郴州市文明行为促进条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条第二项节选、第三至五项。倡导关爱特殊群体，参与列举的慈善和志愿服务，支持见义勇为并关爱褒扬人员；鼓励组织利用本单位场所、设施设站向户外劳动者或其他需要帮助者提供便利服务 -/
inductive MutualAid where
  | careSpecialGroups
  | elderAid | disabilityAid | orphanAid | povertyRelief | studentAid | disasterRelief
  | civicGuidance | civicEducation
  | supportBravery | careForBravePeople | commendBravePeople | otherMutualAid

def mutualAidEncouraged : MutualAid → Bool
  | .careSpecialGroups | .elderAid | .disabilityAid | .orphanAid
  | .povertyRelief | .studentAid | .disasterRelief | .civicGuidance | .civicEducation
  | .supportBravery | .careForBravePeople | .commendBravePeople | .otherMutualAid => true

inductive StationOrganizer where
  | stateOrgan | socialGroup | enterprise | institution | otherOrganization | individual
  deriving DecidableEq

def stationEncouraged (organizer : StationOrganizer)
    (usesOwnPremisesOrFacilities establishesStation
      servesOutdoorWorkersOrOtherPeopleNeedingHelp providesConvenienceServices : Bool) : Bool :=
  organizer != .individual && usesOwnPremisesOrFacilities && establishesStation &&
    servesOutdoorWorkersOrOtherPeopleNeedingHelp && providesConvenienceServices

theorem eligibleOrganizationStationIsEncouraged (organizer : StationOrganizer)
    (eligible : organizer ≠ .individual) :
    stationEncouraged organizer true true true true = true := by
  cases organizer <;> simp_all [stationEncouraged]

example : stationEncouraged .socialGroup true true true true = true := by decide
example : stationEncouraged .enterprise true false true true = false := by decide
example : mutualAidEncouraged .commendBravePeople = true := by decide
```

</details>

### [郴州市苏仙岭—万华岩风景名胜区保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8)

国家库快照版本 4028abcc6127779301612815363b55e8。

> 第七条　公民、法人或者其他组织都有保护苏仙岭―万华岩风景名胜区风景名胜资源的义务，有权制止、举报破坏苏仙岭―万华岩风景名胜区风景名胜资源和设施的行为。

[第 7 条 · 制止、举报的权利 · 查看 Lean 形式化](郴州市苏仙岭—万华岩风景名胜区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制止、举报的权利。公民、法人和其他组织有权制止、举报破坏景区资源或设施的行为。 -/
def reporting7 (coveredActor damagesResources damagesFacilities : Bool) : Bool :=
  coveredActor && (damagesResources || damagesFacilities)

theorem reporting_includes_facilities (damagesResources : Bool) : reporting7 true damagesResources true = true := by
  cases damagesResources <;> decide

example : reporting7 true false true = true := by decide
example : reporting7 true false false = false := by decide
```

</details>

> 第十二条　北湖区人民政府、苏仙区人民政府以及苏仙岭―万华岩风景名胜区管理机构应当做好苏仙岭―万华岩风景名胜区内的封山育林、植树造林、护林防火、防治病虫害等工作。
> 苏仙岭―万华岩风景名胜区内的林木，不得擅自砍伐。因更新、抚育、林相改造等原因确需砍伐的，应当经苏仙岭―万华岩风景名胜区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准。
> 砍伐单位和个人应当按照许可决定载明的树种、数量和地点进行砍伐，按期完成补种或者异地造林任务。

[第 12 条 · 确需砍伐的审核批准 · 查看 Lean 形式化](郴州市苏仙岭—万华岩风景名胜区保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 确需砍伐的审核批准。确需砍伐景区林木，应经景区管理机构审核后，依法报有关主管部门批准。 -/
def logging12 (necessary reviewed approved : Bool) : Bool :=
  necessary && reviewed && approved

theorem logging_requires_authority_approval (necessary reviewed : Bool) : logging12 necessary reviewed false = false := by
  simp [logging12]

example : logging12 true true true = true := by decide
example : logging12 true true false = false := by decide
```

</details>

> 第十三条　苏仙岭―万华岩风景名胜区管理机构应当严格保护苏仙岭―万华岩风景名胜区内的天然常绿阔叶次生林植物群落和珍稀物种，保护野生动植物的生活环境。
> 不得擅自引进外来物种，防止外来有害物种入侵；确需引进的，应当科学论证，依法经有关部门批准。

[第 13 条 · 管理机构的保护职责 · 查看 Lean 形式化](郴州市苏仙岭—万华岩风景名胜区保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理机构的保护职责。管理机构应保护景区内天然常绿阔叶次生林植物群落、珍稀物种和野生动植物生活环境。 -/
def protection13 (forestCommunity rareSpecies habitat : Bool) : Bool :=
  forestCommunity && rareSpecies && habitat

theorem protection_requires_habitat (forest rare : Bool) : protection13 forest rare false = false := by
  simp [protection13]

example : protection13 true true true = true := by decide
example : protection13 true true false = false := by decide
```

</details>

> 第十五条　苏仙岭―万华岩风景名胜区管理机构应当加强苏仙岭―万华岩风景名胜区内溶洞资源以及自然风貌的保护，严格保护"水下晶锥"的自然生长环境。
> 尚未开发的溶洞，应当设立标志，未经苏仙岭―万华岩风景名胜区管理机构批准，禁止无关人员进入。

[第 15 条 · 未开发溶洞的进入批准 · 查看 Lean 形式化](郴州市苏仙岭—万华岩风景名胜区保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未开发溶洞的进入批准。未开发溶洞应设标志，未经景区管理机构批准禁止无关人员进入。 -/
def entry15 (undeveloped unrelatedPerson approved : Bool) : Bool :=
  undeveloped && unrelatedPerson && !approved

theorem entry_forbidden_without_approval : entry15 true true false = true := by
  decide

example : entry15 true true false = true := by decide
example : entry15 true true true = false := by decide
```

</details>

> 第二十八条　苏仙岭―万华岩风景名胜区管理机构应当加强风景名胜区秩序和安全保障管理：
> （一）完善服务设施，设置规范的地名标志、路标和说明标志，按照规划确定的游览接待容量开展游览活动；
> （二）建立健全安全保障制度，制定突发事件应急预案，加强对工作人员、游客的安全教育和管理工作；
> （三）在景区险要部位设置安全设施和安全警示标牌，可以采取临时限制措施控制游客数量，做好游客的疏导工作，确保游客安全；
> （四）做好消防安全，完善消防设施，明确消防责任，避免火灾事故。

[第 28 条 · 游览容量与导览标志 · 查看 Lean 形式化](郴州市苏仙岭—万华岩风景名胜区保护条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 游览容量与导览标志。管理机构应设置规范的地名、路标和说明标志，并按照规划确定的接待容量开展游览活动。 -/
def visits28 (placeSigns routeSigns explanatorySigns withinCapacity : Bool) : Bool :=
  placeSigns && routeSigns && explanatorySigns && withinCapacity

theorem visits_require_planned_capacity (p r e : Bool) : visits28 p r e false = false := by
  simp [visits28]

example : visits28 true true true true = true := by decide
example : visits28 true true true false = false := by decide
```

</details>

### [郴州市翠江保护若干规定](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7)

索引公布日 2025-12-18。

> 第十三条　本规定自2026年5月1日起施行。

[第 13 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [郴州市人民代表大会及其常务委员会制定地方性法规条例](原文/郴州市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](郴州市人民代表大会及其常务委员会制定地方性法规条例.lean#L11) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 9 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 10 条 · 派员职责核对](条文补录2801.lean#L13) · [第 11 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 12 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 13 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 14 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 16 条 · 过半数](条文补录101.lean#L13) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 决定审批主体](条文补录2201.lean#L12) · [第 20 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 22 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L39) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L28) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 28 条 · 数量下限](条文补录101.lean#L26) · [第 29 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 30 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 32 条 · 过半数](条文补录101.lean#L37) · [第 33 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 34 条 · 期限余量](数值规则.lean#L11) · [第 35 条 · 日数余量](条文补录001.lean#L14) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 37 条 · 决定审批主体](条文补录2201.lean#L25) · [第 38 条 · 日数余量](条文补录001.lean#L29) · [第 39 条 · 编制文件](条文补录1601.lean#L12) · [第 40 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 41 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 42 条 · 并列行为核对](条文补录2301.lean#L12) · [第 43 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [44](郴州市人民代表大会及其常务委员会制定地方性法规条例.lean#L25) · [第 45 条 · 报告报送要求](条文补录2401.lean#L11) · [第 46 条 · 期间授权分支核对](条文补录3701.lean#L54) · [第 47 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 48 条 · 条件义务](条文补录401.lean#L41) · [第 49 条 · 主体许可行为](条文补录901.lean#L12) · [第 50 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 51 条 · 何时开始施行](条文补录001.lean#L42) |
| [郴州市历史文化名城名镇名村保护条例](原文/郴州市历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [5](郴州市历史文化名城名镇名村保护条例.lean#L77) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 层级履行核对](条文补录4701.lean#L13) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 组织开展活动](条文补录1701.lean#L12) · [10](郴州市历史文化名城名镇名村保护条例.lean#L11) · [第 11 条 · 并列两项任务](条文补录1101.lean#L26) · [第 12 条 · 条件义务](条文补录401.lean#L54) · [第 13 条 · 工作日数余量](条文补录001.lean#L116) · [第 14 条 · 义务](行为规范001.lean#L19) · [第 15 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 16 条 · 阶段义务](条文补录501.lean#L28) · [第 17 条 · 分项义务](条文补录301.lean#L94) · [第 18 条 · 数量下限](条文补录101.lean#L82) · [第 19 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 20 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 21 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 22 条 · 村居委员会职责](条文补录701.lean#L14) · [第 23 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 24 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 25 条 · 分项义务](条文补录301.lean#L114) · [第 26 条 · 条件许可行为](条文补录901.lean#L38) · [第 27 条 · 组织实施主体](条文补录2201.lean#L38) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 30 条 · 规定要求核对](条文补录1401.lean#L39) · [第 31 条 · 普遍禁止](条文补录701.lean#L27) · [第 32 条 · 规划方案核对](条文补录1401.lean#L52) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [34](郴州市历史文化名城名镇名村保护条例.lean#L46) · [第 35 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 36 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 37 条 · 罚款区间](数值规则.lean#L39) · [第 38 条 · 法律法规转致](条文补录1001.lean#L13) · [第 39 条 · 何时开始施行](条文补录001.lean#L131) |
| [郴州市城区养犬管理条例](原文/郴州市城区养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fab42343bea) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 并列五项任务](条文补录1101.lean#L39) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 6 条 · 并列义务](条文补录401.lean#L67) · [第 7 条 · 并列三项任务](条文补录1101.lean#L52) · [8](郴州市城区养犬管理条例.lean#L11) · [第 9 条 · 日数余量](条文补录001.lean#L144) · [第 10 条 · 日数余量](条文补录001.lean#L161) · [第 11 条 · 条件义务](条文补录401.lean#L80) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 13 条 · 日数余量](条文补录001.lean#L175) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 15 条 · 分项义务](条文补录301.lean#L134) · [第 16 条 · 同一记录可选事项核对](条文补录14801.lean#L11) · [第 17 条 · 日数余量](条文补录001.lean#L191) · [第 18 条 · 普遍禁止](条文补录701.lean#L40) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 20 条 · 罚款区间](条文补录001.lean#L206) · [第 21 条 · 罚款区间](条文补录001.lean#L219) · [第 22 条 · 罚款区间](条文补录001.lean#L232) · [第 23 条 · 罚款区间](条文补录001.lean#L245) · [第 24 条 · 罚款区间](条文补录001.lean#L258) · [第 25 条 · 罚款区间](条文补录001.lean#L272) · [26](郴州市城区养犬管理条例.lean#L32) · [第 27 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 29 条 · 期限余量](数值规则.lean#L55) · [第 30 条 · 何时开始施行](条文补录001.lean#L285) |
| [郴州市城区农贸市场管理条例](原文/郴州市城区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L160) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 6 条 · 阶段义务](条文补录501.lean#L41) · [第 7 条 · 分句条件义务](条文补录601.lean#L27) · [8](郴州市城区农贸市场管理条例.lean#L11) · [第 9 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 10 条 · 并列两项任务](条文补录1101.lean#L65) · [11](郴州市城区农贸市场管理条例.lean#L32) · [第 12 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 13 条 · 提前量](条文补录101.lean#L97) · [第 14 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 15 条 · 条件义务](条文补录401.lean#L93) · [第 16 条 · 周期办理](条文补录1201.lean#L26) · [17](郴州市城区农贸市场管理条例.lean#L52) · [第 18 条 · 分句条件义务](条文补录601.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L26) · [第 20 条 · 数量下限](条文补录101.lean#L109) · [21](郴州市城区农贸市场管理条例.lean#L84) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 23 条 · 事后授权分支核对](条文补录3701.lean#L68) · [第 24 条 · 层级履行核对](条文补录4701.lean#L28) · [第 25 条 · 并列行为核对](条文补录2301.lean#L26) · [第 26 条 · 层级履行核对](条文补录4701.lean#L43) · [第 27 条 · 并列两项任务](条文补录1101.lean#L78) · [第 28 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 29 条 · 并列义务](条文补录401.lean#L106) · [第 30 条 · 罚款区间](条文补录001.lean#L298) · [第 31 条 · 罚款区间](条文补录001.lean#L311) · [第 32 条 · 罚款区间](条文补录001.lean#L324) · [第 33 条 · 罚款区间](条文补录001.lean#L339) · [第 34 条 · 罚款区间](数值规则.lean#L68) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 36 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 37 条 · 法律法规转致](条文补录1001.lean#L39) · [第 38 条 · 并列公开核对](条文补录2301.lean#L40) · [第 39 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 40 条 · 何时开始施行](条文补录001.lean#L352) |
| [郴州市城市市容环境卫生管理条例](原文/郴州市城市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1edb0efae7c23) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [3](郴州市城市市容环境卫生管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 7 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 8 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 10 条 · 指定主体共同办理的核对](条文补录13901.lean#L10) · [第 11 条 · 罚款区间](条文补录001.lean#L365) · [第 12 条 · 罚款区间](数值规则.lean#L81) · [第 13 条 · 义务](行为规范001.lean#L33) · [第 14 条 · 罚款区间](条文补录001.lean#L383) · [第 15 条 · 罚款区间](条文补录001.lean#L397) · [第 16 条 · 罚款上限](条文补录101.lean#L123) · [第 17 条 · 条件义务](条文补录401.lean#L119) · [第 18 条 · 罚款区间](条文补录001.lean#L412) · [第 19 条 · 罚款区间](条文补录001.lean#L431) · [第 20 条 · 罚款区间](条文补录001.lean#L447) · [第 21 条 · 罚款区间](条文补录001.lean#L463) · [第 22 条 · 组织活动](条文补录1701.lean#L25) · [第 23 条 · 罚款区间](条文补录001.lean#L480) · [第 24 条 · 罚款上限](条文补录101.lean#L137) · [第 25 条 · 罚款区间](条文补录001.lean#L498) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 27 条 · 条件义务](条文补录401.lean#L132) · [第 28 条 · 制定编制主体](条文补录2201.lean#L51) · [第 29 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 30 条 · 层级职责核对](条文补录4701.lean#L58) · [第 31 条 · 免费办理](条文补录1201.lean#L39) · [第 32 条 · 并列主体的禁止行为](条文补录13101.lean#L11) · [33](郴州市城市市容环境卫生管理条例.lean#L25) · [第 34 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 35 条 · 何时开始施行](条文补录14201.lean#L14) |
| [郴州市房屋安全管理条例](原文/郴州市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b34006e2a) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [2](郴州市房屋安全管理条例.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L59) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L63) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 8 条 · 义务](行为规范001.lean#L67) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 10 条 · 清单义务适用](条文补录2001.lean#L13) · [第 11 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 12 条 · 清单义务适用](条文补录2001.lean#L27) · [第 13 条 · 分句条件义务](条文补录601.lean#L53) · [第 14 条 · 禁止行为](条文补录001.lean#L528) · [第 15 条 · 及时办理](条文补录1201.lean#L78) · [第 16 条 · 分句条件义务](条文补录601.lean#L66) · [第 17 条 · 任一情形](条文补录001.lean#L549) · [第 18 条 · 阶段义务](条文补录501.lean#L80) · [第 19 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 20 条 · 任一情形](条文补录001.lean#L567) · [第 21 条 · 任一情形](条文补录001.lean#L584) · [第 22 条 · 周期办理](条文补录1201.lean#L91) · [23](郴州市房屋安全管理条例.lean#L27) · [第 24 条 · 义务](行为规范001.lean#L71) · [第 25 条 · 条件义务](条文补录401.lean#L158) · [第 26 条 · 义务](行为规范001.lean#L75) · [第 27 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 28 条 · 及时办理](条文补录1201.lean#L104) · [第 29 条 · 分句条件义务](条文补录601.lean#L79) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 31 条 · 标准规范核对](条文补录1401.lean#L65) · [第 32 条 · 条件禁止](条文补录401.lean#L171) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 34 条 · 并列两项任务](条文补录1101.lean#L104) · [第 35 条 · 清单许可适用](条文补录2001.lean#L41) · [第 36 条 · 并列义务](条文补录401.lean#L184) · [第 37 条 · 及时办理](条文补录1201.lean#L117) · [第 38 条 · 义务](行为规范001.lean#L79) · [第 39 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 40 条 · 工作日数余量](条文补录001.lean#L600) · [第 41 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 42 条 · 罚款区间](条文补录001.lean#L614) · [第 43 条 · 罚款区间](条文补录001.lean#L627) · [第 44 条 · 罚款区间](条文补录001.lean#L640) · [第 45 条 · 罚款区间](条文补录001.lean#L653) · [第 46 条 · 罚款区间](条文补录001.lean#L666) · [第 47 条 · 罚款区间](条文补录001.lean#L679) · [第 48 条 · 罚款区间](数值规则.lean#L94) · [第 49 条 · 罚款区间](条文补录001.lean#L692) · [第 50 条 · 罚款区间](条文补录001.lean#L705) · [51](郴州市房屋安全管理条例.lean#L45) · [52](郴州市房屋安全管理条例.lean#L63) · [第 53 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [54](郴州市房屋安全管理条例.lean#L84) |
| [郴州市文明行为促进条例](原文/郴州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1edb205a81c97) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L202) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 7 条 · 义务](行为规范001.lean#L86) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 9 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 11 条 · 前件合读与禁止行为](条文补录15301.lean#L65) · [12](郴州市文明行为促进条例.lean#L11) · [第 13 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [15](郴州市文明行为促进条例.lean#L47) · [第 16 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 17 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 18 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L29) · [20](郴州市文明行为促进条例.lean#L99) · [第 21 条 · 并列义务](条文补录401.lean#L197) · [第 22 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 23 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 25 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 26 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 27 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 30 条 · 制定文件](条文补录1601.lean#L103) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 32 条 · 罚款区间](条文补录001.lean#L719) · [第 33 条 · 罚款区间](数值规则.lean#L107) · [第 34 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 35 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 36 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 38 条 · 何时开始施行](条文补录14401.lean#L14) |
| [郴州市苏仙岭—万华岩风景名胜区保护条例](原文/郴州市苏仙岭—万华岩风景名胜区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815363b55e8) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 义务](行为规范001.lean#L108) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [7](郴州市苏仙岭—万华岩风景名胜区保护条例.lean#L11) · [第 8 条 · 层级履行核对](条文补录4701.lean#L73) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 10 条 · 协调关系核对](条文补录2701.lean#L12) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [12](郴州市苏仙岭—万华岩风景名胜区保护条例.lean#L25) · [13](郴州市苏仙岭—万华岩风景名胜区保护条例.lean#L41) · [第 14 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [15](郴州市苏仙岭—万华岩风景名胜区保护条例.lean#L56) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 17 条 · 义务](行为规范001.lean#L112) · [第 18 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 20 条 · 分项禁止](条文补录301.lean#L219) · [第 21 条 · 禁止行为](条文补录001.lean#L788) · [第 22 条 · 规划方案核对](条文补录1401.lean#L91) · [第 23 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 24 条 · 规划方案核对](条文补录1401.lean#L104) · [第 25 条 · 条件义务](条文补录401.lean#L210) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L65) · [28](郴州市苏仙岭—万华岩风景名胜区保护条例.lean#L71) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 30 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 33 条 · 规划方案核对](条文补录1401.lean#L117) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 35 条 · 罚款区间](数值规则.lean#L120) · [第 36 条 · 主体许可行为](条文补录901.lean#L64) · [第 37 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 38 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 41 条 · 何时开始施行](条文补录14201.lean#L28) |
| [郴州市农村村民住房建设管理条例](原文/郴州市农村村民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f96938740390) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 分项义务](条文补录301.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L33) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 10 条 · 期限余量](数值规则.lean#L24) · [第 11 条 · 分项义务](条文补录301.lean#L52) · [第 12 条 · 办理程度核对](条文补录2501.lean#L26) · [第 13 条 · 并列两项任务](条文补录1101.lean#L13) · [第 14 条 · 公示材料内容核对](条文补录3001.lean#L12) · [第 15 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 16 条 · 任一情形](条文补录001.lean#L55) · [第 17 条 · 分项义务](条文补录301.lean#L73) · [第 18 条 · 比例下限](条文补录101.lean#L52) · [第 19 条 · 工作日数余量](条文补录001.lean#L74) · [第 20 条 · 工作日数余量](条文补录001.lean#L90) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 22 条 · 可选行为及其限定核对](条文补录7601.lean#L28) · [第 23 条 · 条件许可行为](条文补录901.lean#L25) · [第 24 条 · 逐年办理](条文补录1201.lean#L13) · [第 25 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 26 条 · 倍数罚款](条文补录101.lean#L66) · [第 27 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 28 条 · 何时开始施行](条文补录001.lean#L103) |
| [郴州市居家养老服务条例](原文/郴州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L179) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L40) · [第 6 条 · 比例下限](条文补录101.lean#L150) · [第 7 条 · 义务](行为规范001.lean#L44) · [第 8 条 · 条件义务](条文补录401.lean#L145) · [第 9 条 · 主体许可行为](条文补录901.lean#L51) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 11 条 · 阶段义务](条文补录501.lean#L54) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 14 条 · 阶段义务](条文补录501.lean#L67) · [第 15 条 · 并列行为核对](条文补录2301.lean#L54) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 18 条 · 政策表述与资格](条文补录1901.lean#L55) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 20 条 · 会同办理](条文补录1201.lean#L52) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 22 条 · 义务](行为规范001.lean#L48) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 24 条 · 并列三项任务](条文补录1101.lean#L91) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 26 条 · 逐年办理](条文补录1201.lean#L65) · [第 27 条 · 义务](行为规范001.lean#L52) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 30 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 31 条 · 何时开始施行](条文补录001.lean#L515) |
| [郴州市翠江保护若干规定](原文/郴州市翠江保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b880b4b8c70d7) | 13 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 4 条 · 阶段义务](条文补录501.lean#L93) · [第 5 条 · 义务](行为规范001.lean#L93) · [第 6 条 · 禁止行为](条文补录001.lean#L733) · [第 7 条 · 禁止行为](条文补录001.lean#L752) · [第 8 条 · 会同办理](条文补录1201.lean#L130) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L97) · [第 11 条 · 义务](行为规范001.lean#L101) · [第 12 条 · 罚款区间](条文补录001.lean#L772) · [13](施行日期.lean#L1) |
| [郴州野外用火管理若干规定](原文/郴州野外用火管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4b00a0620808) | 7 | [第 1 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 2 条 · 直接负责事项](条文补录801.lean#L116) · [第 3 条 · 主体许可行为](条文补录901.lean#L77) · [第 4 条 · 事后履责分支核对](条文补录3701.lean#L96) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 6 条 · 罚款区间](数值规则.lean#L142) · [第 7 条 · 何时开始施行](条文补录001.lean#L806) |
