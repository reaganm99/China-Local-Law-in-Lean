# 自贡市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 541 / 541 个可计条号，其中 528 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [自贡历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6)

索引公布日 2023-06-01，施行日 2023-10-01。

> 第二条　自贡历史文化名城（以下称历史文化名城）的规划、保护、利用和监督管理，适用本条例。
> 历史文化名城的保护对象以井盐历史文化为核心，包括历史城区、历史文化街区、历史文化名镇、历史文化名村、传统村落、文物、古生物化石遗迹、历史建筑、工业遗产、农村生产生活遗产、红色资源、非物质文化遗产、地名文化遗产、商业老字号、古树名木等。
> 法律法规对保护对象另有规定的，适用其规定。

[第 2 条 · 条例适用与特别规定 · 查看 Lean 形式化](自贡历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用与特别规定。规划、保护、利用及监督管理适用本条例；保护对象另有规定的适用其规定 -/
inductive Article2Activity where
  | planning | protection | use | supervision | unrelated
  deriving DecidableEq

inductive Article2Rule where
  | thisOrdinance | particularProvision | outsideScope
  deriving DecidableEq

def article2Rule (heritageCity particularProvision : Bool) (activity : Article2Activity) :
    Article2Rule :=
  if !heritageCity || decide (activity = .unrelated) then .outsideScope
  else if particularProvision then .particularProvision
  else .thisOrdinance

theorem particularRulesTakePriority :
    article2Rule true true .protection = .particularProvision := by decide

example : article2Rule true false .planning = .thisOrdinance := by decide
example : article2Rule true false .unrelated = .outsideScope := by decide
```

</details>

> 第十条　历史文化名城保护实行保护名录制度。
> 下列保护对象应当纳入保护名录：
> （一）以自流井老街、西秦会馆—中华路片区和大安老街为核心的自流井—大安历史城区，以贡井老街河街为核心的贡井历史城区；
> （二）以贡井艾叶横街、富顺文庙—西湖等为代表的历史文化街区；
> （三）以仙市镇、赵化镇等为代表的历史文化名镇；
> （四）以三多寨村、吕仙村等为代表的传统村落；
> （五）以安全巷民国时期政府大院旧址、善后桥等为代表的历史建筑；
> （六）以燊海井、荣县大佛石窟、张伯卿公馆等为代表的文物保护单位，以及尚未核定为文物保护单位的不可移动文物；
> （七）以大山铺恐龙化石群遗址、凉高山长山岭硅化木遗迹等为代表的古生物化石遗迹；
> （八）以东源井古盐场、大安盐厂旧址等为代表的工业遗产；
> （九）以龚扇制作技艺、富顺豆花制作工艺等为代表的农村生产生活遗产；
> （十）以江姐故居、吴玉章故居等为代表的红色资源；
> （十一）以自贡井盐深钻汲制技艺、自贡灯会、自贡扎染技艺等为代表的非物质文化遗产；
> （十二）以路边井、大安寨、三八路等为代表的地名文化遗产；
> （十三）以“天车牌”香辣酱、太源井晒醋等为代表的商业老字号；
> （十四）以荣县双石镇蔡家堰村吴玉章手植黄桷兰、大安区新民镇富华村明代罗汉松等为代表的古树名木；
> （十五）法律法规规定的其他保护对象。

[第 10 条 · 保护名录 · 查看 Lean 形式化](自贡历史文化名城保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护名录。列举十四项保护类别及法律法规规定的其他保护对象 -/
inductive Article10Category where
  | historicUrbanArea | historicBlock | historicTown | traditionalVillage | historicBuilding
  | protectedRelicUnit | unclassifiedImmovableRelic | fossilSite | industrialHeritage
  | ruralHeritage | revolutionaryHeritage | intangibleHeritage | placeNameHeritage
  | timeHonoredBusiness | notableTree | otherwiseRequiredByLaw | other

def article10MustList : Article10Category → Bool
  | .other => false
  | _ => true

theorem unclassifiedImmovableRelicMustBeListed :
    article10MustList .unclassifiedImmovableRelic = true := by decide

example : article10MustList .otherwiseRequiredByLaw = true := by decide
example : article10MustList .other = false := by decide
```

</details>

> 第十四条　市住房城乡建设行政主管部门应当会同有关部门建立统一信息平台，对列入保护名录的保护对象建立保护档案数据库并向社会公开，但依法应当保密的除外。

[第 14 条 · 保护档案公开 · 查看 Lean 形式化](自贡历史文化名城保护条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护档案公开。列入保护名录的对象建立档案；依法保密仅限制公开 -/
def article14Duties (listed confidentialByLaw : Bool) : Bool × Bool :=
  (listed, listed && !confidentialByLaw)

theorem confidentialListedObjectsStillNeedRecords :
    article14Duties true true = (true, false) := by decide

example : article14Duties true false = (true, true) := by decide
example : article14Duties false false = (false, false) := by decide
```

</details>

### [自贡市井盐历史文化保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c)

索引公布日 2018-12-25，施行日 2019-03-01。

> 第十九条　井盐历史文化资源保护范围内，不得进行其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在井盐历史文化资源保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证井盐历史文化资源的安全，并经县级人民政府批准，批准前应当征得市文化行政主管部门同意。

[第 19 条 · 保护范围内其他建设工程的例外批准程序 · 查看 Lean 形式化](自贡市井盐历史文化保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内其他建设工程的例外批准程序。保护范围内因特殊情况确需进行其他建设工程的，须保证资源安全，由县级人民政府批准，且批准前须取得市文化行政主管部门同意。 -/
def constructionExceptionSatisfied
    (specialNeed resourceSafety countyApproval priorMunicipalConsent : Bool) : Bool :=
  specialNeed && resourceSafety && countyApproval && priorMunicipalConsent

theorem priorMunicipalConsentRequired (specialNeed resourceSafety countyApproval : Bool) :
    constructionExceptionSatisfied specialNeed resourceSafety countyApproval false = false := by
  cases specialNeed <;> cases resourceSafety <;> cases countyApproval <;> decide

example : constructionExceptionSatisfied true true true true = true := by decide
example : constructionExceptionSatisfied true true true false = false := by decide
```

</details>

> 第三十四条　违反本条例规定，在保护范围内存放易燃、易爆、易腐蚀物品危及井盐历史文化资源安全的，由公安机关责令改正；造成安全事故，对直接负责的主管人员和其他直接责任人员依法给予处理。

[第 34 条 · 已认定违反本条的责令改正与事故责任处理 · 查看 Lean 形式化](自贡市井盐历史文化保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已认定违反本条的责令改正与事故责任处理。公安机关对本条规定的违法存放责令改正。造成安全事故的，对直接负责的主管人员及其他直接责任人员依法作进一步处理。 -/
def enforcementForProhibitedStorage (violation causedAccident : Bool) : Bool × Bool :=
  (violation, violation && causedAccident)

theorem correctionWithoutAccidentHandling :
    enforcementForProhibitedStorage true false = (true, false) := by decide

example : enforcementForProhibitedStorage true true = (true, true) := by decide
example : enforcementForProhibitedStorage false true = (false, false) := by decide
```

</details>

### [自贡市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80)

按索引 2025-04-02 公布版本，2025-04-02 施行。

> 第四十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。征求意见情况应当向社会通报。

[第 45 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](自贡市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [自贡市建设施工现场管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第五十条　本条例规定的行政处罚已纳入城市管理综合执法范围的，由市、县级城市管理和综合执法主管部门实施。

[第 50 条 · 综合行政执法 · 查看 Lean 形式化](自贡市建设施工现场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合行政执法。纳入城市管理综合执法范围时由相关主管部门实施处罚 -/
inductive Article50Assignment where
  | cityOrCountyUrbanManagement | unspecifiedByArticle
  deriving DecidableEq

def article50Assignment (penaltyUnderOrdinance incorporated : Bool) :
    Article50Assignment :=
  if penaltyUnderOrdinance && incorporated then .cityOrCountyUrbanManagement
  else .unspecifiedByArticle

theorem administrativeEnforcementRequiresInclusion (underOrdinance : Bool) :
    article50Assignment underOrdinance false = .unspecifiedByArticle := by
  cases underOrdinance <;> decide

example : article50Assignment true true = .cityOrCountyUrbanManagement := by decide
example : article50Assignment false true = .unspecifiedByArticle := by decide
```

</details>

> 第五十四条　本条例自2021年1月1日起施行。

[第 54 条 · 原文施行日期 · 查看 Lean 形式化](自贡市建设施工现场管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 说明：原文施行日期。以本条载明的2021年1月1日为施行起点 -/
def article54ReachedCommencement (calendarDate : Nat) : Bool :=
  decide (20210101 ≤ calendarDate)

theorem commencementBoundaryIsJanuaryFirst2021 :
    article54ReachedCommencement 20210101 = true ∧
    article54ReachedCommencement 20201231 = false := by decide

example : article54ReachedCommencement 20210102 = true := by decide
example : article54ReachedCommencement 20201230 = false := by decide
```

</details>

### [自贡市恐龙地质遗迹保护条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0)

索引公布日 2024-06-06，施行日 2024-08-01。

> 第一条　为了加强对恐龙地质遗迹的保护管理，促进科学研究和合理利用，根据《古生物化石保护条例》等法律法规，结合自贡市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](自贡市恐龙地质遗迹保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列入保护管理、科学研究、合理利用三个目的 -/
inductive Article1Purpose where
  | protectionManagement | scientificResearch | reasonableUse | commercialProfit
  deriving DecidableEq

def article1Purposes : List Article1Purpose :=
  [.protectionManagement, .scientificResearch, .reasonableUse]

theorem researchAndReasonableUseArePurposes :
    Article1Purpose.scientificResearch ∈ article1Purposes ∧
    Article1Purpose.reasonableUse ∈ article1Purposes := by decide

example : Article1Purpose.protectionManagement ∈ article1Purposes := by decide
example : Article1Purpose.commercialProfit ∉ article1Purposes := by decide
```

</details>

> 第三条　本市行政区域内遗存的恐龙化石属于国家所有，不因其所依附的土地所有权和使用权的变更而改变。
> 国有的博物馆、科学研究单位、高等院校和其他收藏单位收藏的恐龙化石，以及单位和个人捐赠给国家的恐龙化石属于国家所有，不因其收藏单位的终止或者变更而改变其所有权。

[第 3 条 · 恐龙化石国有 · 查看 Lean 形式化](自贡市恐龙地质遗迹保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 恐龙化石国有。区分本市遗存、国有单位收藏和捐赠给国家三项归属依据 -/
structure Article3Facts where
  remainsInCity : Bool
  heldByStateCollection : Bool
  donatedToState : Bool
  landRightsChanged : Bool
  collectionUnitEndedOrChanged : Bool

def article3StateOwned (facts : Article3Facts) : Bool :=
  facts.remainsInCity || facts.heldByStateCollection || facts.donatedToState

theorem ownershipGroundsSurviveRecordedChanges
    (facts : Article3Facts) (landChanged unitChanged : Bool) :
    article3StateOwned
      { facts with landRightsChanged := landChanged, collectionUnitEndedOrChanged := unitChanged } =
    article3StateOwned facts := rfl

example : article3StateOwned ⟨true, false, false, true, false⟩ = true := by decide
example : article3StateOwned ⟨false, false, true, false, true⟩ = true := by decide
example : article3StateOwned ⟨false, false, false, true, true⟩ = false := by decide
```

</details>

> 第二十一条　支持自贡恐龙博物馆等国有收藏单位加强与高等院校、科研院所和专家学者的合作，建设重点实验室、科研科普基地，开展恐龙地质遗迹科学研究、科学普及和学术研讨、学术交流等活动。

[第 21 条 · 支持交流合作 · 查看 Lean 形式化](自贡市恐龙地质遗迹保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 支持交流合作。以国有收藏单位开展的科普及学术活动为明确支持事项 -/
inductive Article21Activity where
  | publicEducation | academicSeminar | academicExchange | retailSale

def article21Supported (stateCollection : Bool) : Article21Activity → Bool
  | .publicEducation | .academicSeminar | .academicExchange => stateCollection
  | .retailSale => false

theorem publicEducationAndExchangeSupported (stateCollection : Bool)
    (isStateCollection : stateCollection = true) :
    article21Supported stateCollection .publicEducation = true ∧
    article21Supported stateCollection .academicExchange = true := by
  subst stateCollection
  decide

example : article21Supported true .academicSeminar = true := by decide
example : article21Supported false .academicExchange = false := by decide
```

</details>

### [自贡市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第十五条　鼓励和引导村（居）民委员会美化人居环境、繁荣乡村文化、提升文明程度：
> （一）开展城乡环境综合整治，推进农村改厕，治理污水，垃圾分类治理，保护自然、历史、人文风貌；
> （二）制定完善村规民约、居民公约，将喜事新办、丧事简办、文明祭祀、弘扬孝道、尊老爱幼、扶残助残、邻里互助等内容纳入村规民约、居民公约；
> （三）建立监督执行机制，鼓励成立村（居）民议事会、道德评议会、红白理事会等组织；
> （四）推进家庭文明建设，培育孝老爱亲、男女平等、夫妻和睦、勤俭持家的良好家风；
> （五）设置文明宣传专栏，组建城乡本土特色文化队伍，选树当代新乡贤。

[第 15 条 · 鼓励村（居）民委员会制定完善公约的事项 · 查看 Lean 形式化](自贡市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励村（居）民委员会制定完善公约的事项。本款第（二）项明确列举文明祭祀、尊老爱幼和邻里互助等纳入村规民约或居民公约的内容。 -/
inductive CovenantTopic where
  | newWeddingCustoms | simpleFunerals | civilMemorials | filialPiety
  | careForOldAndYoung | disabilitySupport | neighborlyAid | other

def explicitlyListedCovenantTopic : CovenantTopic → Bool
  | .other => false
  | _ => true

theorem neighborlyAidExplicitlyListed :
    explicitlyListedCovenantTopic .neighborlyAid = true := by decide

example : explicitlyListedCovenantTopic .civilMemorials = true := by decide
example : explicitlyListedCovenantTopic .other = false := by decide
```

</details>

> 第三十五条　在道路上的免费停车泊位持续停放机动车超过三十日，由公安机关交通管理部门责令其驶离；经三十日后仍不驶离的，公安机关交通管理部门将机动车拖移至指定地点，并对其所涉及的交通违法行为依法予以处罚。

[第 35 条 · 超过三十日停车与责令驶离后的拖移 · 查看 Lean 形式化](自贡市文明行为促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超过三十日停车与责令驶离后的拖移。道路免费泊位持续停放机动车超过三十日，公安交管部门责令驶离。责令后经三十日仍未驶离的，拖移至指定地点。 -/
def departureOrderDue (freeRoadSpace : Bool) (parkingDays : Nat) : Bool :=
  freeRoadSpace && decide (30 < parkingDays)

def relocationDue (orderedToLeave stillParked : Bool) (daysSinceOrder : Nat) : Bool :=
  orderedToLeave && stillParked && decide (30 ≤ daysSinceOrder)

theorem exactlyThirtyDaysDoesNotTriggerOrder (freeRoadSpace : Bool) :
    departureOrderDue freeRoadSpace 30 = false := by
  cases freeRoadSpace <;> decide

example : departureOrderDue true 31 = true := by decide
example : departureOrderDue false 31 = false := by decide
example : relocationDue true true 30 = true := by decide
example : relocationDue true true 29 = false := by decide
```

</details>

### [自贡市机动车公共停车场管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220)

索引公布日 2026-05-29，施行日 2026-08-01。

> 第二条　自贡市城镇开发边界内以及市、县级人民政府确定实行城市化管理区域内的机动车公共停车场的规划、建设和管理等活动适用本条例。
> 公共交通、道路客（货）运、危险物品运输等车辆专用的停车场，以及仅供本单位、本住宅区等特定对象停放车辆的专用停车场（站、泊位）的规划、建设和管理等活动不适用本条例。

[第 2 条 · 公共停车场适用范围 · 查看 Lean 形式化](自贡市机动车公共停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共停车场适用范围。一般公共停车场须位于规定区域，专用停车场排除 -/
inductive Article2Facility where
  | publicParking | dedicatedTransport | dedicatedUsers
  deriving DecidableEq

def article2Applies (insideUrbanBoundary urbanManagementArea : Bool)
    (facility : Article2Facility) : Bool :=
  (insideUrbanBoundary || urbanManagementArea) && decide (facility = .publicParking)

theorem dedicatedFacilityExcludedInEitherArea (inside managed : Bool)
    (facility : Article2Facility) (dedicated : facility ≠ .publicParking) :
    article2Applies inside managed facility = false := by
  cases facility with
  | publicParking => exact False.elim (dedicated rfl)
  | dedicatedTransport => simp [article2Applies]
  | dedicatedUsers => simp [article2Applies]

example : article2Applies false true .publicParking = true := by decide
example : article2Applies false false .publicParking = false := by decide
example : article2Applies true true .dedicatedUsers = false := by decide
```

</details>

### [自贡市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a)

索引公布日 2024-10-14，施行日 2024-10-14。

> 第十三条　不动产登记簿记载的房屋所有权人为业主。业主在物业管理活动中，根据法律法规规定、管理规约和物业服务合同约定，享有业主权利，承担业主义务。尚未依法办理房屋所有权登记，但是符合法律法规规定的，在物业管理活动中享有业主权利，承担业主义务。

[第 13 条 · 业主权利义务 · 查看 Lean 形式化](自贡市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主权利义务。登记簿记载的房屋所有权人，以及尚未依法登记但符合法律法规规定的人，享有业主权利并承担业主义务。 -/
def hasOwnerRightsDuties (registeredOwner notYetRegistered legallyQualifies : Bool) : Bool :=
  registeredOwner || (notYetRegistered && legallyQualifies)

theorem noOwnerRightsDutiesWithoutQualifyingBasis (notYetRegistered : Bool) :
    hasOwnerRightsDuties false notYetRegistered false = false := by
  cases notYetRegistered <;> decide

example : hasOwnerRightsDuties false true true = true := by decide
example : hasOwnerRightsDuties false true false = false := by decide
```

</details>

> 第四十八条　本条例中下列用语的含义：
> （一）共用部位，是指房屋主体承重结构部位（包括基础、内外承重墙体、柱、梁、楼板、屋顶等）、户外墙面、门厅、管道及电梯等设施设备井、楼梯间、架空层、走廊通道等；
> （二）共用设施设备，是指物业服务区域内建设费用已分摊进入房屋销售价格的共用上下水管道、落水管、水箱、加压水泵、电梯、天线、照明、锅炉、消防设施、绿地、道路、路灯、渠、池、湖、井、露天广场、非经营性车场车库、公益性文体器械与场所及其使用的房屋等。

[第 48 条 · 共用设施设备列举中的电梯 · 查看 Lean 形式化](自贡市物业管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共用设施设备列举中的电梯。物业服务区域内的共用电梯，建设费用已分摊进入房屋销售价格的，属共用设施设备。 -/
def elevatorIsSharedEquipment (inServiceArea shared costIncludedInSalePrice : Bool) : Bool :=
  inServiceArea && shared && costIncludedInSalePrice

theorem unallocatedElevatorFailsListedCriteria (inServiceArea shared : Bool) :
    elevatorIsSharedEquipment inServiceArea shared false = false := by
  cases inServiceArea <;> cases shared <;> decide

example : elevatorIsSharedEquipment true true true = true := by decide
example : elevatorIsSharedEquipment true true false = false := by decide
```

</details>

### [自贡市畜禽养殖污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第十六条　畜禽、畜禽产品的运载工具、垫料、包装物、容器等应当符合法律法规有关规定的畜禽防疫要求。
> 对染疫畜禽及其排泄物、染疫畜禽产品，病死或者死因不明的畜禽尸体，运载工具中的畜禽排泄物以及垫料、包装物、容器等被污染物，应当按照法律法规有关规定处理，不得随意处置。

[第 16 条 · 第一款列明的物品范围 · 查看 Lean 形式化](自贡市畜禽养殖污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款列明的物品范围。用于运载畜禽或畜禽产品的运载工具、垫料、包装物和容器属于本款明确列举的防疫要求适用对象。 -/
inductive Cargo where
  | livestock
  | livestockProducts
  | other

inductive ListedTransportItem where
  | vehicle
  | bedding
  | packaging
  | container

def withinListedPreventionScope : Cargo → ListedTransportItem → Bool
  | .livestock, _ => true
  | .livestockProducts, _ => true
  | .other, _ => false

theorem livestockProductTransportItemsCovered (item : ListedTransportItem) :
    withinListedPreventionScope .livestockProducts item = true := by
  rfl

example : withinListedPreventionScope .livestock .bedding = true := by rfl
example : withinListedPreventionScope .other .container = false := by rfl
```

</details>

### [自贡市集中式饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第二十一条　市人民政府确定向本市中心城区供水的集中式饮用水水源地的饮用水水源管理机构以及管理区域，区县人民政府确定本行政区域内其他集中式饮用水水源地的饮用水水源管理机构以及管理区域。

[第 21 条 · 集中式饮用水水源地管理机构和管理区域的确定权限 · 查看 Lean 形式化](自贡市集中式饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中式饮用水水源地管理机构和管理区域的确定权限。向本市中心城区供水的集中式饮用水水源地由市人民政府确定管理机构及管理区域，本行政区域内其他集中式饮用水水源地由相应区县人民政府确定同两项事项。 -/
inductive WaterSourceAuthority
  | municipal
  | localDistrictOrCounty
  | other
  deriving DecidableEq

inductive WaterSourceDesignation
  | managementAgency
  | managementArea

def competentWaterSourceAuthority (suppliesCentralUrbanArea : Bool) : WaterSourceAuthority :=
  if suppliesCentralUrbanArea then .municipal else .localDistrictOrCounty

def canMakeWaterSourceDesignation (suppliesCentralUrbanArea : Bool)
    (authority : WaterSourceAuthority) (designation : WaterSourceDesignation) : Prop :=
  match designation with
  | .managementAgency => authority = competentWaterSourceAuthority suppliesCentralUrbanArea
  | .managementArea => authority = competentWaterSourceAuthority suppliesCentralUrbanArea

theorem municipal_designation_iff_central_supply (suppliesCentralUrbanArea : Bool)
    (designation : WaterSourceDesignation) :
    canMakeWaterSourceDesignation suppliesCentralUrbanArea .municipal designation ↔
    suppliesCentralUrbanArea = true := by
  cases designation <;> cases suppliesCentralUrbanArea <;>
    simp [canMakeWaterSourceDesignation, competentWaterSourceAuthority]

example : canMakeWaterSourceDesignation true .municipal .managementAgency := by
  rfl

example : ¬ canMakeWaterSourceDesignation true .localDistrictOrCounty .managementArea := by
  unfold canMakeWaterSourceDesignation competentWaterSourceAuthority
  decide

example : canMakeWaterSourceDesignation false .localDistrictOrCounty .managementArea := by
  rfl

example : ¬ canMakeWaterSourceDesignation false .municipal .managementAgency := by
  unfold canMakeWaterSourceDesignation competentWaterSourceAuthority
  decide
```

</details>

### [自贡市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7)

索引公布日 2026-09-29。

> 第二十七条　本条例自2026年11月1日起施行。

[第 27 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [自贡历史文化名城保护条例](原文/自贡历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](自贡历史文化名城保护条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 制定编制主体](条文补录2201.lean#L12) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 8 条 · 加强工作](条文补录1701.lean#L12) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L13) · [10](自贡历史文化名城保护条例.lean#L38) · [第 11 条 · 数量下限](条文补录101.lean#L13) · [第 12 条 · 义务](行为规范001.lean#L12) · [第 13 条 · 日数余量](条文补录001.lean#L14) · [14](自贡历史文化名城保护条例.lean#L75) · [第 15 条 · 组织实施主体](条文补录2201.lean#L25) · [第 16 条 · 协调关系核对](条文补录2701.lean#L12) · [第 17 条 · 并列行为核对](条文补录2301.lean#L12) · [第 18 条 · 数量下限](条文补录101.lean#L27) · [第 19 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 20 条 · 周期办理](条文补录1201.lean#L26) · [第 21 条 · 工作日数余量](条文补录001.lean#L30) · [第 22 条 · 清单义务适用](条文补录2001.lean#L13) · [第 23 条 · 清单义务适用](条文补录2001.lean#L27) · [第 24 条 · 清单义务适用](条文补录2001.lean#L41) · [第 25 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L16) · [第 27 条 · 阶段义务](条文补录501.lean#L15) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 29 条 · 规定要求核对](条文补录1401.lean#L26) · [第 30 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 31 条 · 规划方案核对](条文补录1401.lean#L39) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 33 条 · 普遍禁止](条文补录701.lean#L14) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 36 条 · 禁止行为](条文补录001.lean#L49) · [第 37 条 · 并列两项任务](条文补录1101.lean#L13) · [第 38 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 39 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 41 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 44 条 · 统筹职责核对](条文补录2801.lean#L13) · [第 45 条 · 办理程度核对](条文补录2501.lean#L13) · [第 46 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 48 条 · 罚款区间](数值规则.lean#L11) · [第 49 条 · 责令事项核对](条文补录2601.lean#L12) · [第 50 条 · 罚款区间](条文补录001.lean#L67) · [第 51 条 · 罚款区间](条文补录001.lean#L80) · [第 52 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 53 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 54 条 · 何时开始施行](条文补录001.lean#L93) |
| [自贡市井盐历史文化保护条例](原文/自贡市井盐历史文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 主体权利行使](条文补录901.lean#L12) · [第 8 条 · 并列两项任务](条文补录1101.lean#L26) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 11 条 · 义务](行为规范001.lean#L34) · [第 12 条 · 义务](行为规范001.lean#L38) · [第 13 条 · 会同办理](条文补录1201.lean#L39) · [第 14 条 · 义务](行为规范001.lean#L42) · [第 15 条 · 义务](行为规范001.lean#L46) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 17 条 · 逐年办理](条文补录1201.lean#L52) · [第 18 条 · 禁止行为](条文补录001.lean#L140) · [19](自贡市井盐历史文化保护条例.lean#L11) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 21 条 · 条件义务](条文补录401.lean#L15) · [第 22 条 · 分句条件禁止](条文补录601.lean#L40) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 24 条 · 条件下的义务与禁止](条文补录601.lean#L66) · [第 25 条 · 日数余量](条文补录001.lean#L157) · [第 26 条 · 分句条件义务](条文补录601.lean#L79) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 28 条 · 适应关系核对](条文补录2701.lean#L38) · [第 29 条 · 阶段义务](条文补录501.lean#L41) · [第 30 条 · 法律法规转致](条文补录1001.lean#L13) · [第 31 条 · 任一情形](条文补录001.lean#L170) · [第 32 条 · 任一情形](条文补录001.lean#L188) · [第 33 条 · 罚款上限](条文补录101.lean#L59) · [34](自贡市井盐历史文化保护条例.lean#L27) · [第 35 条 · 罚款区间](数值规则.lean#L24) · [第 36 条 · 何时开始施行](条文补录14201.lean#L28) |
| [自贡市人民代表大会及其常务委员会立法条例](原文/自贡市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 8 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L53) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 11 条 · 主体许可行为](条文补录901.lean#L25) · [第 12 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 13 条 · 并列义务](条文补录401.lean#L28) · [第 14 条 · 听取职责核对](条文补录2801.lean#L26) · [第 15 条 · 条件义务](条文补录401.lean#L41) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 18 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 19 条 · 并列行为核对](条文补录2301.lean#L40) · [第 20 条 · 并列行为核对](条文补录2301.lean#L54) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L54) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 25 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 30 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 32 条 · 过半数](条文补录101.lean#L70) · [第 33 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L67) · [第 35 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 36 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 37 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 39 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 40 条 · 阶段义务](条文补录501.lean#L54) · [第 41 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 42 条 · 报告报送要求](条文补录2401.lean#L11) · [第 43 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 44 条 · 事前授权分支核对](条文补录3701.lean#L40) · [45](自贡市人民代表大会及其常务委员会立法条例.lean#L13) · [第 46 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 47 条 · 可选决策程序](条文补录3101.lean#L54) · [第 48 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 49 条 · 可选办理方式](条文补录3101.lean#L68) · [第 50 条 · 日数余量](条文补录001.lean#L203) · [第 51 条 · 选项和选项分句分别核对](条文补录10301.lean#L28) · [第 52 条 · 日数余量](条文补录001.lean#L217) · [第 53 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 55 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 56 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 57 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 58 条 · 日数余量](条文补录001.lean#L230) · [第 59 条 · 及时办理](条文补录1201.lean#L65) · [第 60 条 · 数量下限](条文补录101.lean#L83) · [第 61 条 · 条件义务](条文补录401.lean#L80) · [第 62 条 · 条件义务](条文补录401.lean#L93) · [第 63 条 · 标准规范核对](条文补录1401.lean#L65) · [第 64 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 65 条 · 主体许可行为](条文补录901.lean#L38) · [第 66 条 · 并列两项任务](条文补录1101.lean#L39) · [第 67 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 68 条 · 直接负责事项](条文补录801.lean#L71) · [第 69 条 · 何时开始施行](条文补录14201.lean#L42) |
| [自贡市建设施工现场管理条例](原文/自贡市建设施工现场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 同版术语及简称与属类核对](条文补录10801.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 7 条 · 指定主体实际经办的核对](条文补录15001.lean#L10) · [第 8 条 · 并列两项任务](条文补录1101.lean#L117) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 10 条 · 分项义务](条文补录301.lean#L14) · [第 11 条 · 分项义务](条文补录301.lean#L35) · [第 12 条 · 分项义务](条文补录301.lean#L55) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 14 条 · 标准规范核对](条文补录1401.lean#L78) · [第 15 条 · 义务](行为规范001.lean#L60) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 19 条 · 及时办理](条文补录1201.lean#L91) · [第 20 条 · 及时办理](条文补录1201.lean#L104) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L119) · [第 24 条 · 条件义务](条文补录401.lean#L132) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 27 条 · 义务](行为规范001.lean#L64) · [第 28 条 · 任一情形](条文补录001.lean#L243) · [第 29 条 · 期限余量](数值规则.lean#L42) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 31 条 · 加强工作](条文补录1701.lean#L38) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 33 条 · 分句条件义务](条文补录601.lean#L118) · [第 34 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 37 条 · 义务](行为规范001.lean#L68) · [第 38 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 39 条 · 禁止行为](条文补录001.lean#L262) · [第 40 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 41 条 · 条件义务](条文补录401.lean#L145) · [第 42 条 · 择一事由和适用性核对](条文补录7901.lean#L29) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 44 条 · 及时办理](条文补录1201.lean#L117) · [第 45 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 46 条 · 罚款区间](条文补录001.lean#L283) · [第 47 条 · 罚款区间](条文补录001.lean#L301) · [第 48 条 · 罚款区间](条文补录001.lean#L328) · [第 49 条 · 责令改正事项核对](条文补录8901.lean#L11) · [50](自贡市建设施工现场管理条例.lean#L11) · [第 51 条 · 法律法规转致](条文补录1001.lean#L39) · [第 52 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 53 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [54](自贡市建设施工现场管理条例.lean#L32) |
| [自贡市恐龙地质遗迹保护条例](原文/自贡市恐龙地质遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019043359bbe49b0) | 35 | [1](自贡市恐龙地质遗迹保护条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [3](自贡市恐龙地质遗迹保护条例.lean#L30) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L86) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 鼓励事项](条文补录1501.lean#L54) · [第 8 条 · 任一情形](条文补录001.lean#L356) · [第 9 条 · 义务](行为规范001.lean#L90) · [第 10 条 · 义务](行为规范001.lean#L94) · [第 11 条 · 义务](行为规范001.lean#L98) · [第 12 条 · 并列公开核对](条文补录2301.lean#L68) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 日数余量](条文补录001.lean#L374) · [第 16 条 · 义务](行为规范001.lean#L102) · [第 17 条 · 条件义务](条文补录401.lean#L171) · [第 18 条 · 禁止行为](条文补录001.lean#L388) · [第 19 条 · 工作日数余量](条文补录001.lean#L409) · [第 20 条 · 层级履行核对](条文补录4701.lean#L43) · [21](自贡市恐龙地质遗迹保护条例.lean#L56) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 26 条 · 并列两项任务](条文补录1101.lean#L156) · [第 27 条 · 责任转致核对](条文补录3301.lean#L68) · [第 28 条 · 罚款区间](条文补录001.lean#L423) · [第 29 条 · 罚款区间](条文补录001.lean#L436) · [第 30 条 · 罚款区间](数值规则.lean#L69) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 34 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 35 条 · 何时开始施行](条文补录001.lean#L450) |
| [自贡市文明行为促进条例](原文/自贡市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538ce23934c1) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 7 条 · 办理程度核对](条文补录2501.lean#L78) · [第 8 条 · 义务](行为规范001.lean#L128) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 10 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 12 条 · 分项义务](条文补录301.lean#L132) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 14 条 · 义务](行为规范001.lean#L132) · [15](自贡市文明行为促进条例.lean#L11) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 17 条 · 鼓励事项](条文补录1501.lean#L82) · [第 18 条 · 阶段义务](条文补录501.lean#L67) · [第 19 条 · 两项措施逐项核对](条文补录14802.lean#L12) · [第 20 条 · 条件义务](条文补录401.lean#L197) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 22 条 · 并列义务](条文补录401.lean#L210) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 24 条 · 组织开展活动](条文补录1701.lean#L51) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 26 条 · 组织开展活动](条文补录1701.lean#L64) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 28 条 · 义务](行为规范001.lean#L136) · [第 29 条 · 主体权利行使](条文补录901.lean#L64) · [第 30 条 · 义务](行为规范001.lean#L140) · [第 31 条 · 明示途径核对](条文补录2701.lean#L51) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 33 条 · 主体许可行为](条文补录901.lean#L77) · [第 34 条 · 任一情形](条文补录001.lean#L608) · [35](自贡市文明行为促进条例.lean#L35) · [第 36 条 · 罚款区间](数值规则.lean#L98) · [第 37 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 38 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 39 条 · 法律法规转致](条文补录1001.lean#L78) · [第 40 条 · 何时开始施行](条文补录14401.lean#L14) |
| [自贡市机动车公共停车场管理条例](原文/自贡市机动车公共停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9d6903f5220) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [2](自贡市机动车公共停车场管理条例.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 8 条 · 义务](行为规范001.lean#L147) · [第 9 条 · 义务](行为规范001.lean#L151) · [第 10 条 · 义务](行为规范001.lean#L155) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 12 条 · 制定编制主体](条文补录2201.lean#L77) · [第 13 条 · 标准规范核对](条文补录1401.lean#L91) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 15 条 · 条件义务](条文补录401.lean#L223) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 17 条 · 义务](行为规范001.lean#L159) · [第 18 条 · 期限余量](数值规则.lean#L113) · [第 19 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 20 条 · 列举情形之一](条文补录301.lean#L153) · [第 21 条 · 分项义务](条文补录301.lean#L172) · [第 22 条 · 分项义务](条文补录301.lean#L196) · [第 23 条 · 分项禁止](条文补录301.lean#L219) · [第 24 条 · 鼓励事项](条文补录1501.lean#L110) · [第 25 条 · 法律法规转致](条文补录1001.lean#L91) · [第 26 条 · 罚款区间](条文补录001.lean#L625) · [第 27 条 · 罚款区间](条文补录001.lean#L638) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 29 条 · 何时开始施行](条文补录001.lean#L651) |
| [自贡市物业管理条例](原文/自贡市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3293c66760a) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 6 条 · 村居委员会职责](条文补录701.lean#L40) · [第 7 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L166) · [第 9 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 10 条 · 条件义务](条文补录401.lean#L236) · [第 11 条 · 阶段义务](条文补录501.lean#L80) · [第 12 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [13](自贡市物业管理条例.lean#L11) · [第 14 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 15 条 · 并列行为核对](条文补录2301.lean#L82) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 17 条 · 数量上限](条文补录101.lean#L113) · [第 18 条 · 清单职责适用](条文补录2001.lean#L69) · [第 19 条 · 禁止行为](条文补录001.lean#L664) · [第 20 条 · 任一情形](条文补录001.lean#L688) · [第 21 条 · 期限余量](数值规则.lean#L127) · [第 22 条 · 日数余量](条文补录001.lean#L705) · [第 23 条 · 义务](行为规范001.lean#L170) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 26 条 · 日数余量](条文补录001.lean#L724) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 28 条 · 提前量](条文补录101.lean#L127) · [第 29 条 · 日数余量](条文补录001.lean#L738) · [第 30 条 · 提前量](条文补录101.lean#L139) · [第 31 条 · 禁止行为](条文补录001.lean#L753) · [第 32 条 · 条件许可行为](条文补录901.lean#L90) · [第 33 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 34 条 · 鼓励事项](条文补录1501.lean#L124) · [第 35 条 · 分项禁止](条文补录301.lean#L241) · [第 36 条 · 条件义务](条文补录401.lean#L249) · [第 37 条 · 阶段义务](条文补录501.lean#L93) · [第 38 条 · 条件义务](条文补录401.lean#L262) · [第 39 条 · 条件下的义务与禁止](条文补录601.lean#L157) · [第 40 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 41 条 · 普遍禁止](条文补录701.lean#L53) · [第 42 条 · 依规办理核对](条文补录3801.lean#L40) · [第 43 条 · 制定文件](条文补录1601.lean#L103) · [第 44 条 · 责任转致核对](条文补录3301.lean#L96) · [第 45 条 · 罚款区间](条文补录001.lean#L776) · [第 46 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [48](自贡市物业管理条例.lean#L26) · [第 49 条 · 何时开始施行](条文补录14201.lean#L73) |
| [自贡市畜禽养殖污染防治条例](原文/自贡市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d54a43603) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 4 条 · 办理程度核对](条文补录2501.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 鼓励事项](条文补录1501.lean#L138) · [第 7 条 · 及时办理](条文补录1201.lean#L156) · [第 8 条 · 规定要求核对](条文补录1401.lean#L117) · [第 9 条 · 分项义务](条文补录301.lean#L270) · [第 10 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 12 条 · 并列行为核对](条文补录2301.lean#L96) · [第 13 条 · 前件合读与禁止行为](条文补录15301.lean#L137) · [第 14 条 · 条件义务](条文补录401.lean#L275) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [16](自贡市畜禽养殖污染防治条例.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L288) · [第 18 条 · 罚款区间](条文补录001.lean#L790) · [第 19 条 · 罚款区间](数值规则.lean#L143) · [第 20 条 · 罚款区间](条文补录001.lean#L803) · [第 21 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 22 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 23 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 24 条 · 何时开始施行](条文补录14201.lean#L87) |
| [自贡市集中式饮用水水源地保护条例](原文/自贡市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 并列两项任务](条文补录1101.lean#L169) · [第 7 条 · 并列义务](条文补录401.lean#L301) · [第 8 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 10 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 11 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 12 条 · 衔接关系核对](条文补录2701.lean#L77) · [第 13 条 · 及时办理](条文补录1201.lean#L169) · [第 14 条 · 义务](行为规范001.lean#L177) · [第 15 条 · 义务](行为规范001.lean#L181) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 17 条 · 分项义务](条文补录301.lean#L289) · [第 18 条 · 分项义务](条文补录301.lean#L307) · [第 19 条 · 分项义务](条文补录301.lean#L325) · [第 20 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [21](自贡市集中式饮用水水源地保护条例.lean#L11) · [第 22 条 · 分项义务](条文补录301.lean#L343) · [第 23 条 · 分项义务](条文补录301.lean#L361) · [第 24 条 · 义务](行为规范001.lean#L185) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 27 条 · 并列义务](条文补录401.lean#L314) · [第 28 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 29 条 · 办理程度核对](条文补录2501.lean#L130) · [第 30 条 · 处罚转致核对](条文补录3301.lean#L110) · [第 31 条 · 限期指令核对](条文补录2601.lean#L40) · [第 32 条 · 罚款区间](数值规则.lean#L156) · [第 33 条 · 任一情形](条文补录001.lean#L816) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 35 条 · 何时开始施行](条文补录14201.lean#L101) |
| [自贡市中心城区山体保护条例](原文/自贡市中心城区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1538db04f39db) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 3 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L23) · [第 9 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 10 条 · 数量下限](条文补录101.lean#L40) · [第 11 条 · 任一情形](条文补录001.lean#L106) · [第 12 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L27) · [第 15 条 · 禁止行为](条文补录001.lean#L123) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 17 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 18 条 · 阶段禁止](条文补录501.lean#L28) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 20 条 · 权利和义务分句分别核对](条文补录10301.lean#L12) · [第 21 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 22 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [第 23 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 24 条 · 责任转致核对](条文补录3301.lean#L12) · [第 25 条 · 何时开始施行](条文补录14201.lean#L14) |
| [自贡市优化营商环境条例](原文/自贡市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15334d5b130d7) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 5 条 · 并列两项任务](条文补录1101.lean#L52) · [第 6 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 9 条 · 层级履行核对](条文补录4701.lean#L13) · [第 10 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 11 条 · 并列四项任务](条文补录1101.lean#L65) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 13 条 · 主体许可行为](条文补录901.lean#L51) · [第 14 条 · 清单义务适用](条文补录2001.lean#L55) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 16 条 · 并列四项任务](条文补录1101.lean#L78) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 18 条 · 条件禁止](条文补录401.lean#L106) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 20 条 · 并列三项任务](条文补录1101.lean#L91) · [第 21 条 · 义务与禁止](条文补录601.lean#L92) · [第 22 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 23 条 · 并列两项任务](条文补录1101.lean#L104) · [第 24 条 · 周期办理](条文补录1201.lean#L78) · [第 25 条 · 开展活动](条文补录1701.lean#L25) · [第 26 条 · 法律法规转致](条文补录1001.lean#L26) · [27](施行日期.lean#L1) |
| [自贡市彩灯文化保护条例](原文/自贡市彩灯文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191df0a98fc2379) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 义务](行为规范001.lean#L75) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L79) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 8 条 · 组织开展职责核对](条文补录2801.lean#L78) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 10 条 · 数量下限](条文补录101.lean#L95) · [第 11 条 · 办理程度核对](条文补录2501.lean#L65) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 13 条 · 制定编制主体](条文补录2201.lean#L38) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 15 条 · 分项义务](条文补录301.lean#L75) · [第 16 条 · 周期办理](条文补录1201.lean#L130) · [第 17 条 · 鼓励事项](条文补录1501.lean#L40) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 20 条 · 并列两项任务](条文补录1101.lean#L130) · [第 21 条 · 并列三项任务](条文补录1101.lean#L143) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 23 条 · 层级履行核对](条文补录4701.lean#L28) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 25 条 · 支持职责核对](条文补录2801.lean#L91) · [第 26 条 · 责任转致核对](条文补录3301.lean#L54) · [第 27 条 · 罚款区间](数值规则.lean#L56) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 29 条 · 何时开始施行](条文补录001.lean#L343) |
| [自贡市户外广告和招牌设置管理条例](原文/自贡市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 决定审批主体](条文补录2201.lean#L51) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 统筹职责核对](条文补录2801.lean#L104) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L109) · [第 7 条 · 会同办理](条文补录1201.lean#L143) · [第 8 条 · 条件义务](条文补录401.lean#L184) · [第 9 条 · 义务](行为规范001.lean#L113) · [第 10 条 · 制定编制主体](条文补录2201.lean#L64) · [第 11 条 · 任一情形](条文补录001.lean#L463) · [第 12 条 · 分项义务](条文补录301.lean#L94) · [第 13 条 · 工作日数余量](条文补录001.lean#L483) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 15 条 · 日数余量](条文补录001.lean#L505) · [第 16 条 · 办理依据核对](条文补录3801.lean#L12) · [第 17 条 · 日数余量](条文补录001.lean#L521) · [第 18 条 · 工作日数余量](条文补录001.lean#L536) · [第 19 条 · 鼓励事项](条文补录1501.lean#L68) · [第 20 条 · 任一情形](条文补录001.lean#L551) · [第 21 条 · 分项义务](条文补录301.lean#L112) · [第 22 条 · 期限余量](数值规则.lean#L82) · [第 23 条 · 同句分段核对禁止与禁止](条文补录14801.lean#L12) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 25 条 · 义务](行为规范001.lean#L117) · [第 26 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L121) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 29 条 · 罚款区间](条文补录001.lean#L568) · [第 30 条 · 限期指令核对](条文补录2601.lean#L26) · [第 31 条 · 罚款区间](条文补录001.lean#L581) · [第 32 条 · 罚款区间](条文补录001.lean#L594) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 34 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 35 条 · 何时开始施行](条文补录14201.lean#L59) |
| [自贡市村规划管理条例](原文/自贡市村规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a938250181c861d1665c9a) | 待核 | [原文第 183 行](原文/自贡市村规划管理条例.md?plain=1#L183) · [节选 · 禁止](条文节选.lean#L8) |
