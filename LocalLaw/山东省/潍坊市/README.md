# 潍坊市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 29 件**　共归档 29 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,094 / 1,094 个可计条号，其中 1,065 条涉及具体规则，另有 29 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [潍坊市12345政务服务便民热线条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738)

索引公布日 2021-12-06，施行日 2021-12-15。

> 第二条　12345政务服务便民热线（以下简称12345热线），是指本市设立的由12345电话以及配套设置的微信、微博等通讯媒介共同组成的服务平台。
> 12345热线服务对象（以下简称服务对象），是指通过12345热线对本市政务服务领域提出咨询求助、办事服务、意见建议和投诉举报等事项（以下统称热线事项）的公民、法人或者其他组织。

[第 2 条 · 第二款服务对象 · 查看 Lean 形式化](潍坊市12345政务服务便民热线条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款服务对象。公民、法人或者其他组织通过热线提出本市政务服务领域的热线事项，属于服务对象。 -/
def hotlineServiceObject (eligibleParty submittedViaHotline cityServiceMatter hotlineMatter : Bool) : Bool :=
  eligibleParty && submittedViaHotline && cityServiceMatter && hotlineMatter

theorem qualifies_for_hotline_service :
    hotlineServiceObject true true true true = true := rfl

example : hotlineServiceObject true true true true = true := rfl
example : hotlineServiceObject true false true true = false := rfl
example : hotlineServiceObject true true false true = false := rfl
```

</details>

> 第七条　12345热线工作中涉及的国家秘密、商业秘密、个人隐私以及有关个人信息，有关部门、单位和工作人员应当依法履行保密义务，不得泄露。

[第 7 条 · 热线工作中的保密义务 · 查看 Lean 形式化](潍坊市12345政务服务便民热线条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线工作中的保密义务。有关部门、单位和工作人员对热线工作中涉及的国家秘密、商业秘密、个人隐私和有关个人信息依法负保密义务。 -/
def hotlineConfidentialityRequired
    (responsibleParty inHotlineWork stateSecret tradeSecret personalPrivacy personalInformation : Bool) : Bool :=
  responsibleParty && inHotlineWork &&
    (stateSecret || tradeSecret || personalPrivacy || personalInformation)

theorem personal_information_requires_confidentiality :
    hotlineConfidentialityRequired true true false false false true = true := rfl

example : hotlineConfidentialityRequired true true false true false false = true := rfl
example : hotlineConfidentialityRequired true false false true false false = false := rfl
example : hotlineConfidentialityRequired true true false false false false = false := rfl
```

</details>

> 第十三条　服务对象对其提出的热线事项办理进度和办理结果享有知情权，但涉及国家秘密、商业秘密、个人隐私以及有关个人信息的除外。

[第 13 条 · 服务对象本人提出的热线事项的进度与结果 · 查看 Lean 形式化](潍坊市12345政务服务便民热线条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务对象本人提出的热线事项的进度与结果。四类保密或个人权益事项属于知情权例外。 -/
inductive HotlineUpdate where
  | progress | outcome

def hasHotlineRightToKnow (_update : HotlineUpdate) (ownRequest stateSecret
    tradeSecret privacy personalInformation : Bool) : Bool :=
  ownRequest && !(stateSecret || tradeSecret || privacy || personalInformation)

theorem personalInformationExcludesRight (update : HotlineUpdate)
    (stateSecret tradeSecret privacy : Bool) :
    hasHotlineRightToKnow update true stateSecret tradeSecret privacy true = false := by
  cases stateSecret <;> cases tradeSecret <;> cases privacy <;> rfl

example : hasHotlineRightToKnow .outcome true false false false false = true := rfl
example : hasHotlineRightToKnow .progress true false true false false = false := rfl
example : hasHotlineRightToKnow .outcome false false false false false = false := rfl
```

</details>

> 第十七条　12345热线提供二十四小时（含节假日）人工服务，全时段受理热线事项。

[第 17 条 · 12345热线人工服务及受理时段 · 查看 Lean 形式化](潍坊市12345政务服务便民热线条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 12345热线人工服务及受理时段。以每日从零点起计的分钟表示时段，节假日与其他日期均全时段人工服务并受理热线事项。 -/
def hotlineStaffedAndAcceptingAt (_holiday : Bool) (minuteOfDay : Nat) : Bool :=
  decide (minuteOfDay < 24 * 60)

theorem holidayMinuteIsCovered (minuteOfDay : Nat) (h : minuteOfDay < 1440) :
    hotlineStaffedAndAcceptingAt true minuteOfDay = true :=
  decide_eq_true h

example : hotlineStaffedAndAcceptingAt true 1439 = true := by decide
example : hotlineStaffedAndAcceptingAt false 0 = true := by decide
example : hotlineStaffedAndAcceptingAt true 1440 = false := by decide
```

</details>

> 第三十九条　本条例所称非紧急类事项是指除应当通过110、119、120、122等紧急热线反映的事项之外的其他事项。

[第 39 条 · 非紧急类事项的定义 · 查看 Lean 形式化](潍坊市12345政务服务便民热线条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非紧急类事项的定义。应当通过列明或其他紧急热线反映的事项排除在非紧急类事项之外。 -/
def isNonEmergencyMatter (police fire medical traffic otherEmergencyLine : Bool) : Bool :=
  !(police || fire || medical || traffic || otherEmergencyLine)

theorem otherEmergencyLineExcludesNonEmergency (police fire medical traffic : Bool) :
    isNonEmergencyMatter police fire medical traffic true = false := by
  cases police <;> cases fire <;> cases medical <;> cases traffic <;> rfl

example : isNonEmergencyMatter false false false false false = true := rfl
example : isNonEmergencyMatter false false false true false = false := rfl
```

</details>

### [潍坊市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880)

索引公布日 2023-12-01，施行日 2023-12-15。

> 第二条　本市优化营商环境工作坚持市场化、法治化、国际化原则，以市场主体需求为导向，以政府职能转变为核心，践行“有求必应、无事不扰”服务理念，持续推进“放管服”改革，最大限度减少政府对市场资源的直接配置，最大限度减少政府对市场活动的直接干预，营造稳定、公平、透明、可预期的营商环境。

[第 2 条 · 优化营商环境工作原则 · 查看 Lean 形式化](潍坊市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优化营商环境工作原则。优化营商环境工作应遵循市场化、法治化、国际化原则。 -/
def businessEnvironmentPrinciplesCheck (businessEnvironmentWork followsThreePrinciples : Bool) : Bool :=
  !businessEnvironmentWork || followsThreePrinciples

theorem businessEnvironmentPrinciplesRequired (done : Bool) : businessEnvironmentPrinciplesCheck true done = done := by
  rfl

example : businessEnvironmentPrinciplesCheck true true = true := by decide
example : businessEnvironmentPrinciplesCheck true false = false := by decide
example : businessEnvironmentPrinciplesCheck false false = true := by decide
```

</details>

> 第六条　加快促进区域协调联动发展，全面融入胶东经济圈一体化战略和山东半岛城市群高质量发展格局，与周边城市协同推进优化营商环境工作，着力形成要素自由流动的统一开放市场。

[第 6 条 · 优化营商环境的区域协作 · 查看 Lean 形式化](潍坊市优化营商环境条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 优化营商环境的区域协作。优化营商环境的区域联动工作包括同周边城市的协同。 -/
def regionalCoordinationCheck (implementingRegionalCoordination cooperatesWithNeighboringCities : Bool) : Bool :=
  !implementingRegionalCoordination || cooperatesWithNeighboringCities

theorem regionalCoordinationRequired (done : Bool) : regionalCoordinationCheck true done = done := by
  rfl

example : regionalCoordinationCheck true true = true := by decide
example : regionalCoordinationCheck true false = false := by decide
example : regionalCoordinationCheck false false = true := by decide
```

</details>

> 第十八条　惠企政策制定机关负责组织惠企政策的落实和兑现，合理设置并公开申请条件，简化申报手续，推进一次申报、全程网办、快速兑现。
> 鼓励市、县（市、区）人民政府及有关部门通过信息共享等方式，对符合条件的市场主体免予申报，直接享受惠企政策。

[第 18 条 · 惠企政策申请条件公开 · 查看 Lean 形式化](潍坊市优化营商环境条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 惠企政策申请条件公开。惠企政策制定机关在落实兑现中，应合理设置并公开申请条件。 -/
def benefitEligibilityPublicationCheck (authorityImplementingBenefit reasonableConditionsPublished : Bool) : Bool :=
  !authorityImplementingBenefit || reasonableConditionsPublished

theorem benefitEligibilityPublicationRequired (done : Bool) : benefitEligibilityPublicationCheck true done = done := by
  rfl

example : benefitEligibilityPublicationCheck true true = true := by decide
example : benefitEligibilityPublicationCheck true false = false := by decide
example : benefitEligibilityPublicationCheck false false = true := by decide
```

</details>

> 第三十一条　制定市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等与市场主体生产经营活动密切相关的政策措施，应当充分听取市场主体、行业协会商会的意见建议。除依法需要保密外，应当按照规定向社会公开征求意见。
> 市、县（市、区）人民政府及有关部门应当通过政府网站、政务服务平台集中公布、及时更新涉及市场主体的法律、法规、规章、行政规范性文件和各类政策措施，并通过多种途径和方式加强宣传解读。

[第 31 条 · 政策措施的公开征求意见 · 查看 Lean 形式化](潍坊市优化营商环境条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政策措施的公开征求意见。制定与市场主体生产经营密切相关的政策措施，依法无需保密时应按规定向社会公开征求意见。 -/
def policyConsultationCheck (coveredPolicyWithoutLawfulConfidentiality publicConsultationHeld : Bool) : Bool :=
  !coveredPolicyWithoutLawfulConfidentiality || publicConsultationHeld

theorem policyConsultationRequired (done : Bool) : policyConsultationCheck true done = done := by
  rfl

example : policyConsultationCheck true true = true := by decide
example : policyConsultationCheck true false = false := by decide
example : policyConsultationCheck false false = true := by decide
```

</details>

### [潍坊市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7)

按索引 2025-05-27 公布版本，2025-05-27 施行。

> 第三十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 37 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](潍坊市制定地方性法规条例.lean#L13)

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

### [潍坊市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24)

索引公布日 2024-09-27，施行日 2024-11-01。

> 第九条　本市历史文化名城的保护对象包括历史城区、历史文化街区、历史文化名镇、历史文化名村、传统村落、历史地段、历史建筑、传统风貌建筑、地名文化遗产以及其他保护对象。
> 不可移动文物、古树名木、非物质文化遗产、工业遗产、农业文化遗产、灌溉工程遗产等保护、利用和管理，执行相关法律法规的规定。

[第 9 条 · 历史文化名城保护对象 · 查看 Lean 形式化](潍坊市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史文化名城保护对象。本条列举名城保护对象，另列应执行相关法律法规的遗产类别。 -/
inductive HeritageCategory where
  | historicUrbanArea | historicDistrict | historicTown | historicVillage
  | traditionalVillage | historicSection | historicBuilding | traditionalBuilding
  | placeNameHeritage | otherDesignated
  | immovableRelic | notableTree | intangibleHeritage | industrialHeritage
  | agriculturalHeritage | irrigationHeritage

def cityProtectionObject (category : HeritageCategory) : Bool :=
  match category with
  | .historicUrbanArea | .historicDistrict | .historicTown | .historicVillage
  | .traditionalVillage | .historicSection | .historicBuilding | .traditionalBuilding
  | .placeNameHeritage | .otherDesignated => true
  | _ => false

def specialHeritageLegislation (category : HeritageCategory) : Bool :=
  match category with
  | .immovableRelic | .notableTree | .intangibleHeritage | .industrialHeritage
  | .agriculturalHeritage | .irrigationHeritage => true
  | _ => false

theorem historicBuildingProtected : cityProtectionObject .historicBuilding = true := rfl

example : specialHeritageLegislation .notableTree = true := by decide
example : specialHeritageLegislation .placeNameHeritage = false := by decide
```

</details>

### [潍坊市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a)

索引公布日 2020-01-15，施行日 2020-05-01。

> 第四十三条　本条例所称城市绿地指本市城市规划区和县城规划区内已建成和在建的绿地，以及规划确定的绿地。包括：
> （一）公园绿地，是指向公众开放，以游憩为主要功能，兼具生态、景观、文教和应急避险等服务设施的绿地。包括综合公园、社区公园、专类公园、游园等。
> （二）广场用地，是指以游憩、纪念、集会和避险等功能为主的城市公共活动场地。
> （三）防护绿地，是指用地独立，具有卫生、隔离、安全、生态防护功能，游人不宜进入的绿地。包括卫生隔离防护绿地、道路以及铁路防护绿地、高压走廊防护绿地、公用设施防护绿地等。
> （四）附属绿地，是指附属于各类城市建设用地（除绿地与广场用地）的绿化用地。包括居住用地、公共管理与公用服务设施用地、商业服务业设施用地、工业用地、物流仓储用地、道路与交通设施用地、公用设施用地等用地中的绿地。
> （五）区域绿地，是指位于城市建设用地之外，具有城乡生态环境以及自然资源和文化资源保护、游憩健身、安全防护隔离、物种保护、园林苗木生产等功能的绿地。

[第 43 条 · 首句的城市绿地范围；具体绿地类别不在此模型内 · 查看 Lean 形式化](潍坊市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句的城市绿地范围；具体绿地类别不在此模型内。规划区条件及建成、在建、规划确定三个替代条件共同决定是否涵盖 -/
def isUrbanGreenSpace (inUrbanPlanningZone inCountyTownPlanningZone built underConstruction
    designatedByPlan : Bool) : Bool :=
  (inUrbanPlanningZone || inCountyTownPlanningZone) &&
    (built || underConstruction || designatedByPlan)

theorem designatedGreenSpaceQualifies (built underConstruction : Bool) :
    isUrbanGreenSpace true false built underConstruction true = true := by
  cases built <;> cases underConstruction <;> decide

example : isUrbanGreenSpace false true false true false = true := by decide
example : isUrbanGreenSpace false false true true true = false := by decide
example : isUrbanGreenSpace true false false false false = false := by decide
```

</details>

### [潍坊市快递条例](https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421)

索引公布日 2023-01-10，施行日 2023-03-15。

> 第十四条　经营快递业务的企业分拣作业时，应当按照快件的种类、时限分别处理，分区作业，规范操作，并及时录入处理信息，上传网络，不得在露天场地堆放快件，不得直接着地处理快件，不得占用道路分拣和投递快件。

[第 14 条 · 快递企业分拣条件和禁止行为 · 查看 Lean 形式化](潍坊市快递条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 快递企业分拣条件和禁止行为。按种类与时限分区规范作业并及时录入和上传信息。不得露天堆放、直接着地处理或占用道路分拣和投递。 -/
def courierSortingReady
    (byCategory byDeadline zoned standard timelyRecord timelyUpload : Bool) : Bool :=
  byCategory && byDeadline && zoned && standard && timelyRecord && timelyUpload

def prohibitedSortingPractice (outdoorStack groundHandling roadOccupation : Bool) : Bool :=
  outdoorStack || groundHandling || roadOccupation

theorem roadOccupationProhibited (outdoorStack groundHandling : Bool) :
    prohibitedSortingPractice outdoorStack groundHandling true = true := by
  cases outdoorStack <;> cases groundHandling <;> decide

example : courierSortingReady true true true true true true = true := by decide
example : prohibitedSortingPractice false false false = false := by decide
```

</details>

> 第十六条　经营快递业务的企业无正当理由不得低于成本价格提供快递服务。

[第 16 条 · 快递服务低于成本定价 · 查看 Lean 形式化](潍坊市快递条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 快递服务低于成本定价。快递企业无正当理由不得低于成本价提供快递服务。 -/
def prohibitedCourierPrice (price cost : Nat) (justified : Bool) : Bool :=
  decide (price < cost) && !justified

theorem atCostOutsideProhibition (cost : Nat) (justified : Bool) :
    prohibitedCourierPrice cost cost justified = false := by
  simp [prohibitedCourierPrice]

example : prohibitedCourierPrice 8 9 false = true := by decide
example : prohibitedCourierPrice 8 9 true = false := by decide
```

</details>

### [潍坊市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第三十四条　政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等应当发挥文明服务示范作用，合理设置服务网点和服务窗口，完善办事流程，简化办事程序，推进网上预约、网上办理等信息化、大数据技术应用，提供高效便捷服务。
> 改进智能服务，适当保留传统服务方式，对老年人提供人性化服务，提高适老服务水平。

[第 34 条 · 第二款适老服务要求 · 查看 Lean 形式化](潍坊市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款适老服务要求。本条所列服务单位应改进智能服务、适当保留传统服务方式，并向老年人提供人性化服务。 -/
def ageFriendlyServiceRequirements
    (improvesSmartService appropriatelyRetainsTraditionalService offersPersonalizedServiceToOlderPeople : Bool) : Bool :=
  improvesSmartService && appropriatelyRetainsTraditionalService && offersPersonalizedServiceToOlderPeople

theorem smart_services_alone_do_not_satisfy_accessibility :
    ageFriendlyServiceRequirements true false true = false := rfl

example : ageFriendlyServiceRequirements true true true = true := rfl
example : ageFriendlyServiceRequirements true true false = false := rfl
```

</details>

> 第三十八条　任何单位和个人有权对不文明行为进行劝阻、制止，并可以向12345政务服务便民热线或者有关行政执法部门投诉、举报。受理投诉、举报的主体对投诉、举报情况应当进行登记，及时调查处理，并将调查处理结果告知留有联系方式的投诉人、举报人。
> 投诉人、举报人的信息应当依法予以保密。

[第 38 条 · 投诉举报受理程序 · 查看 Lean 形式化](潍坊市文明行为促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报受理程序。受理主体应登记并及时调查处理，向留有联系方式的投诉人、举报人告知结果，并依法保密。 -/
def complaintHandlingRequirements
    (contactProvided registered timelyHandling resultCommunicated informationProtected : Bool) : Bool :=
  registered && timelyHandling && (!contactProvided || resultCommunicated) && informationProtected

theorem no_contact_does_not_remove_other_duties :
    complaintHandlingRequirements false true true false true = true ∧
    complaintHandlingRequirements false false true false true = false ∧
    complaintHandlingRequirements false true false false true = false ∧
    complaintHandlingRequirements false true true false false = false := by decide

example : complaintHandlingRequirements true true true true true = true := rfl
example : complaintHandlingRequirements true true true false true = false := rfl
```

</details>

### [潍坊市海岸带保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第十八条　在海岸带范围内，除严格保护区域和限制开发区域外，划为优化利用区域。

[第 18 条 · 海岸带内优化利用区域划分 · 查看 Lean 形式化](潍坊市海岸带保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海岸带内优化利用区域划分。海岸带内并且不属于严格保护或限制开发区域的，划为优化利用区域 -/
def isOptimizedUseArea (inCoastalZone strictlyProtected restrictedDevelopment : Bool) : Bool :=
  inCoastalZone && !strictlyProtected && !restrictedDevelopment

theorem unprotectedCoastalAreaQualifies :
    isOptimizedUseArea true false false = true := by decide

example : isOptimizedUseArea true false true = false := by decide
example : isOptimizedUseArea false false false = false := by decide
example : isOptimizedUseArea true true false = false := by decide
```

</details>

### [潍坊市消防条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1)

索引公布日 2026-02-02，施行日 2026-05-01。

> 第五条　任何单位和个人都有维护消防安全、保护消防设施、预防火灾、报告火警的义务，有举报、投诉和劝阻危害公共消防安全行为的权利。

[第 5 条 · 单位和个人的公共消防权利义务 · 查看 Lean 形式化](潍坊市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位和个人的公共消防权利义务。单位、个人均有维护消防安全、保护消防设施、预防火灾和报告火警的义务，并有举报、投诉和劝阻的权利。 -/
inductive FireSubject where
  | unit | individual | other

def commonFireDuties (subject : FireSubject) : Bool :=
  match subject with
  | .unit | .individual => true
  | .other => false

def publicSafetyRemedies (subject : FireSubject) (publicFireHazard : Bool) : Bool :=
  commonFireDuties subject && publicFireHazard

theorem individualMayComplain :
    publicSafetyRemedies .individual true = true := rfl

example : commonFireDuties .unit = true := by decide
example : publicSafetyRemedies .unit false = false := by decide
```

</details>

> 第十二条　开发区、工业园区、保税区、农业示范区等功能区的管理机构，按照规定职责做好管理区域内的消防工作。

[第 12 条 · 功能区管理机构属地职责 · 查看 Lean 形式化](潍坊市消防条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 功能区管理机构属地职责。功能区管理机构按规定职责负责管理区域内消防工作。 -/
def zoneFireWork (managementBody inManagedArea assignedDuty : Bool) : Bool :=
  managementBody && inManagedArea && assignedDuty

theorem zoneManagementDuty : zoneFireWork true true true = true := rfl

example : zoneFireWork true true true = true := by decide
example : zoneFireWork true false true = false := by decide
```

</details>

> 第十八条　居民住宅区的物业服务人应当对管理区域内的疏散通道、安全出口、建筑消防设施和消防车通道进行维护管理，提供消防安全防范服务；未委托物业服务人的居民住宅区，由业主委员会或者村民委员会、居民委员会负责组织业主落实消防安全责任，做好消防安全工作。

[第 18 条 · 居民住宅区的责任主体 · 查看 Lean 形式化](潍坊市消防条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民住宅区的责任主体。委托物业服务人的，由物业服务人承担疏散通道、安全出口、建筑消防设施和消防车通道的维护管理及消防防范服务职责。未委托时，由业主委员会、村民委员会或者居民委员会组织业主落实责任。 -/
inductive ResidentialFireRole where
  | propertyProvider | ownersOrVillageOrResidentsCommittee
  deriving DecidableEq

def residentialFireRole (hasEntrustedProvider : Bool) : ResidentialFireRole :=
  if hasEntrustedProvider then .propertyProvider else .ownersOrVillageOrResidentsCommittee

theorem entrustedProviderResponsible :
    residentialFireRole true = .propertyProvider := rfl

example : residentialFireRole false = .ownersOrVillageOrResidentsCommittee := by decide
example : residentialFireRole false ≠ .propertyProvider := by decide

def propertyProviderFireServices
    (routes exits buildingFacilities fireTruckAccess preventionServices : Bool) : Bool :=
  routes && exits && buildingFacilities && fireTruckAccess && preventionServices
```

</details>

> 第二十三条　市、县（市、区）人民政府应当将公共消防设施与其他公共基础设施统一规划、同步设计、同步建设。
> 公共消防设施、消防装备应当符合社会发展需要，需要配置、增建、改建或者进行技术改造的，消防救援机构应当书面报告本级人民政府批准后，由本级人民政府组织实施。

[第 23 条 · 公共消防设施建设程序 · 查看 Lean 形式化](潍坊市消防条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共消防设施建设程序。市、县级政府应统一规划并同步设计、建设。设施或设备需要配置、增建、改建或技术改造时，消防救援机构书面报本级政府批准，由本级政府组织实施。 -/
def integratedFireInfrastructure (unifiedPlanning simultaneousDesign simultaneousBuild : Bool) : Bool :=
  unifiedPlanning && simultaneousDesign && simultaneousBuild

def governmentOrganizesFireChange
    (needed writtenReport approved : Bool) : Bool :=
  needed && writtenReport && approved

theorem approvalRequiredForImplementation (needed writtenReport : Bool) :
    governmentOrganizesFireChange needed writtenReport false = false := by
  cases needed <;> cases writtenReport <;> rfl

example : governmentOrganizesFireChange true true true = true := by decide
example : integratedFireInfrastructure true true false = false := by decide
```

</details>

> 第四十二条　专职消防队、微型消防站应当配备与国家综合性消防救援队互通的专用通信设备，服从调度和指挥，独立或者协同国家综合性消防救援队扑救火灾或者参加应急救援。

[第 42 条 · 消防力量的指挥和救援职责 · 查看 Lean 形式化](潍坊市消防条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防力量的指挥和救援职责。专职消防队和微型消防站负有通信互通、服从调度指挥和独立或协同参加灭火救援的职责。 -/
inductive FireResponseBody where
  | fullTimeTeam | microStation | other

def fireResponseDuties (body : FireResponseBody) : Bool :=
  match body with
  | .fullTimeTeam | .microStation => true
  | .other => false

theorem microStationCovered : fireResponseDuties .microStation = true := rfl

example : fireResponseDuties .fullTimeTeam = true := by decide
example : fireResponseDuties .other = false := by decide
```

</details>

> 第五十二条　本条例下列用语的含义：
> （一）区域性火灾隐患，是指在某一区域普遍存在，并对社会发展和群众生活构成严重威胁的火灾隐患。
> （二）消防物联网监测设备，是指运用物联网、大数据等技术，能够对用电安全状况、消防管网液位或压力、火灾自动报警控制柜运行状态、消防泵或风机自动状态等进行实时监测，用于消防安全远程监测、数据实时采集的设备。
> （三）群租房屋，是指一个产权单元内实际居住人数十人以上或者人均租住面积十平方米以下的群租房屋。
> （四）单位，是指机关、团体、企业事业单位以及其他应当纳入消防监督检查范围的个体经济组织等。

[第 52 条 · 区域性火灾隐患、消防物联网监测设备、群租房屋和单位的定义 · 查看 Lean 形式化](潍坊市消防条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域性火灾隐患、消防物联网监测设备、群租房屋和单位的定义。区域性火灾隐患要求在一定区域内普遍存在且构成严重威胁。群租房屋在同一产权单元内达到十人或人均面积至多十平方米即符合人数或面积门槛。另以主体类别和纳入监督范围识别单位。消防物联网监测设备使用物联网、大数据等技术实时监测消防相关状态，用于远程监测和实时数据采集。 -/
def regionalFireHazard (widespread seriousThreat : Bool) : Bool :=
  widespread && seriousThreat

def groupRentalThreshold (occupants : Nat) (areaPerPersonAtMostTen : Bool) : Bool :=
  decide (10 ≤ occupants) || areaPerPersonAtMostTen

def fireSupervisionUnit (listedInstitution otherOrganizationInScope : Bool) : Bool :=
  listedInstitution || otherOrganizationInScope

theorem tenOccupantsMeetThreshold (areaPerPersonAtMostTen : Bool) :
    groupRentalThreshold 10 areaPerPersonAtMostTen = true := by
  cases areaPerPersonAtMostTen <;> decide

example : groupRentalThreshold 9 true = true := by decide
example : groupRentalThreshold 9 false = false := by decide

def fireIoTMonitoringDevice
    (monitoringTechnology realTimeStatus remoteMonitoring realTimeCollection : Bool) : Bool :=
  monitoringTechnology && realTimeStatus && remoteMonitoring && realTimeCollection
```

</details>

> 第五十三条　本条例自2026年5月1日起施行。

[第 53 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [潍坊市燃放烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707625a64a0164)

索引公布日 2020-01-15，施行日 2020-01-15。

> 第一条　为了加强燃放烟花爆竹管理，保障公共安全和公民人身财产安全，减少环境污染，倡导健康文明生活方式，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的的覆盖检查 · 查看 Lean 形式化](潍坊市燃放烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的的覆盖检查。评估条例第一条列举的目的时，同时核对公共及人身财产安全、减污与文明生活方式。 -/
def fireworkPurposeCheck (assessingPurposeCoverage coversListedPurposes : Bool) : Bool :=
  !assessingPurposeCoverage || coversListedPurposes

theorem fireworkPurposeRequired (done : Bool) : fireworkPurposeCheck true done = done := by
  rfl

example : fireworkPurposeCheck true true = true := by decide
example : fireworkPurposeCheck true false = false := by decide
example : fireworkPurposeCheck false false = true := by decide
```

</details>

> 第三条　市、县（市、区）人民政府应当根据实际情况依法合理确定禁止燃放烟花爆竹的区域，并向社会公布。
> 禁止燃放区域应当依法合理逐步扩大。
> 在禁止燃放烟花爆竹的区域内，任何单位和个人不得燃放烟花爆竹。

[第 3 条 · 禁放区域公告 · 查看 Lean 形式化](潍坊市燃放烟花爆竹管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区域公告。市、县级政府确定禁放区域后，应向社会公布。 -/
def zonePublicationCheck (zoneDesignated published : Bool) : Bool :=
  !zoneDesignated || published

theorem zonePublicationRequired (done : Bool) : zonePublicationCheck true done = done := by
  rfl

example : zonePublicationCheck true true = true := by decide
example : zonePublicationCheck true false = false := by decide
example : zonePublicationCheck false false = true := by decide
```

</details>

> 第四条　在禁止燃放烟花爆竹的区域外，下列场所禁止燃放烟花爆竹：
> （一）国家机关办公区；
> （二）文物保护单位；
> （三）易燃易爆物品生产、储存单位；
> （四）输变电、燃气、燃油等能源设施安全保护区；
> （五）电台、电视台、医疗机构、学校、幼儿园、养老机构、宗教活动场所；
> （六）山林、公共绿地、烈士陵园等重点防火区；
> （七）商场、集贸市场、影剧院、歌舞厅、网吧等人员密集场所；
> （八）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区；
> （九）停车场、城市桥梁、地下空间；
> （十）法律法规规定的其他场所。
> 其他禁止燃放烟花爆竹的场所，由市、县（市、区）人民政府根据实际情况依法合理确定。
> 禁止燃放烟花爆竹的场所，应当设置明显的禁放警示标识。

[第 4 条 · 禁放场所标识 · 查看 Lean 形式化](潍坊市燃放烟花爆竹管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放场所标识。属于禁止燃放烟花爆竹的场所，应设置明显的禁放警示标识。 -/
def venueNoticeCheck (prohibitedVenue visibleNoticePosted : Bool) : Bool :=
  !prohibitedVenue || visibleNoticePosted

theorem venueNoticeRequired (done : Bool) : venueNoticeCheck true done = done := by
  rfl

example : venueNoticeCheck true true = true := by decide
example : venueNoticeCheck true false = false := by decide
example : venueNoticeCheck false false = true := by decide
```

</details>

> 第五条　在重污染天气预警期间，本市行政区域内全面禁止燃放烟花爆竹。
> 有关部门、新闻媒体在重污染天气预警期间发布空气质量、气象信息时，应当提示社会公众禁止燃放烟花爆竹。

[第 5 条 · 预警期间信息发布提示 · 查看 Lean 形式化](潍坊市燃放烟花爆竹管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预警期间信息发布提示。有关部门、新闻媒体在重污染天气预警期间发布空气质量或气象信息，应同时提示社会公众禁止燃放。 -/
def weatherNoticeCheck (publishingDuringAlert includesPublicReminder : Bool) : Bool :=
  !publishingDuringAlert || includesPublicReminder

theorem weatherNoticeRequired (done : Bool) : weatherNoticeCheck true done = done := by
  rfl

example : weatherNoticeCheck true true = true := by decide
example : weatherNoticeCheck true false = false := by decide
example : weatherNoticeCheck false false = true := by decide
```

</details>

> 第八条　镇人民政府、街道办事处应当做好本辖区燃放烟花爆竹的管理工作。
> 村（居）民委员会、业主委员会、物业服务企业、宾馆、酒店等组织和单位协助做好燃放烟花爆竹管理的有关工作。

[第 8 条 · 属地管理职责 · 查看 Lean 形式化](潍坊市燃放烟花爆竹管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地管理职责。镇政府和街道办事处应做好本辖区相关管理工作。 -/
def localManagementCheck (responsibleTownOrSubdistrict performsLocalManagement : Bool) : Bool :=
  !responsibleTownOrSubdistrict || performsLocalManagement

theorem localManagementRequired (done : Bool) : localManagementCheck true done = done := by
  rfl

example : localManagementCheck true true = true := by decide
example : localManagementCheck true false = false := by decide
example : localManagementCheck false false = true := by decide
```

</details>

> 第九条　市、县（市、区）人民政府应当加强禁止燃放烟花爆竹的宣传教育工作。
> 广播、电视、报刊、网络等新闻媒体，应当做好禁止燃放烟花爆竹的公益宣传工作。
> 学校、幼儿园应当对学生、幼儿开展烟花爆竹安全知识和禁止燃放烟花爆竹教育。

[第 9 条 · 新闻媒体公益宣传 · 查看 Lean 形式化](潍坊市燃放烟花爆竹管理条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新闻媒体公益宣传。广播、电视、报刊、网络等新闻媒体应开展禁放公益宣传。 -/
def fireworkPublicityCheck (newsMedia providesPublicity : Bool) : Bool :=
  !newsMedia || providesPublicity

theorem fireworkPublicityRequired (done : Bool) : fireworkPublicityCheck true done = done := by
  rfl

example : fireworkPublicityCheck true true = true := by decide
example : fireworkPublicityCheck true false = false := by decide
example : fireworkPublicityCheck false false = true := by decide
```

</details>

> 第十八条　本条例自2018年10月1日起施行。

[第 18 条 · 何时开始施行 · 查看 Lean 形式化](潍坊市燃放烟花爆竹管理条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。用有效公历日期的年月日编码比较施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def fireworkOrdinanceStarts (dateCode : Nat) : Bool :=
  decide (20181001 ≤ dateCode)

theorem fireworkOrdinanceBoundary : fireworkOrdinanceStarts 20181001 = true ∧ fireworkOrdinanceStarts 20180930 = false := by
  decide

example : fireworkOrdinanceStarts 20181001 = true := by decide
example : fireworkOrdinanceStarts 20180930 = false := by decide
```

</details>

### [潍坊市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2)

索引公布日 2022-01-21，施行日 2022-03-01。

> 第二十八条　业主在物业管理活动中，享有法律法规规定的选举权、被选举权、监督权、知情权、收益权等权利。业主应当按照法律法规以及临时管理规约、管理规约和业主大会议事规则等规定的程序行使业主权利，业主行使权利不得危及物业的安全，不得损害其他业主的合法权益。

[第 28 条 · 业主行使权利的限制 · 查看 Lean 形式化](潍坊市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主行使权利的限制。业主应按规定程序行使权利，且不得危及物业安全或损害其他业主的合法权益。 -/
def ownerExerciseRequirements (followsProcedure endangersProperty harmsOtherOwnersRights : Bool) : Bool :=
  followsProcedure && !endangersProperty && !harmsOtherOwnersRights

theorem procedural_compliance_does_not_excuse_harm :
    ownerExerciseRequirements true false true = false := rfl

example : ownerExerciseRequirements true false false = true := rfl
example : ownerExerciseRequirements true true false = false := rfl
example : ownerExerciseRequirements false false false = false := rfl
```

</details>

> 第六十一条　因特殊情况，需要将住宅、车库或者其他附属设施改变为经营性用房的，除遵守法律法规以及管理规约外，应当经有利害关系的业主一致同意。

[第 61 条 · 特殊情形下改作经营性用房 · 查看 Lean 形式化](潍坊市物业管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊情形下改作经营性用房。特殊情形下住宅、车库或其他附属设施改作经营性用房，须遵守法律法规和管理规约，并取得有利害关系的业主一致同意。 -/
def commercialConversionRequirements
    (compliesWithLaw compliesWithManagementRules unanimousConsent : Bool) : Bool :=
  compliesWithLaw && compliesWithManagementRules && unanimousConsent

theorem conversion_requires_unanimous_consent :
    commercialConversionRequirements true true false = false := rfl

example : commercialConversionRequirements true true true = true := rfl
example : commercialConversionRequirements true false true = false := rfl
example : commercialConversionRequirements false true true = false := rfl
```

</details>

> 第七十八条　村民委员会的物业管理职责参照本条例规定的居民委员会职责执行。

[第 78 条 · 村民委员会的物业管理职责参照 · 查看 Lean 形式化](潍坊市物业管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会的物业管理职责参照。对村民委员会处理的物业管理职责，采用本条例居民委员会职责作为参照依据。 -/
inductive Committee where
  | villagers | residents

inductive DutyReference where
  | residentsCommitteeProvisions
  deriving DecidableEq

def dutyReferenceUnderArticle78 (committee : Committee)
    (propertyManagement : Bool) : Option DutyReference :=
  match committee, propertyManagement with
  | .villagers, true => some .residentsCommitteeProvisions
  | _, _ => none

theorem villagePropertyDutyUsesResidentsRules :
    dutyReferenceUnderArticle78 .villagers true = some .residentsCommitteeProvisions :=
  rfl

example : dutyReferenceUnderArticle78 .villagers false = none := rfl
example : dutyReferenceUnderArticle78 .residents true = none := rfl
example : (dutyReferenceUnderArticle78 .villagers true).isSome = true := rfl
```

</details>

### [潍坊市电梯安全条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097)

索引公布日 2020-01-15，施行日 2020-01-15。

> 第三十九条　特种设备安全监督管理部门实施监督检查时，发现违反法律法规和安全技术规范要求的行为或者电梯存在事故隐患，应当以书面形式发出安全监察指令，责令有关单位及时采取措施予以改正或者消除事故隐患。

[第 39 条 · 特种设备安全监督管理部门监督检查时的书面监察指令义务 · 查看 Lean 形式化](潍坊市电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特种设备安全监督管理部门监督检查时的书面监察指令义务。监督检查发现违规或者电梯事故隐患即应发出书面指令并责令及时改正或者消除隐患 -/
def mustIssueWrittenElevatorSafetyOrder (duringInspection foundViolation foundHazard : Bool) : Bool :=
  duringInspection && (foundViolation || foundHazard)

theorem hazardTriggersWrittenOrder (violation : Bool) :
    mustIssueWrittenElevatorSafetyOrder true violation true = true := by
  cases violation <;> decide

example : mustIssueWrittenElevatorSafetyOrder true true false = true := by decide
example : mustIssueWrittenElevatorSafetyOrder true false false = false := by decide
example : mustIssueWrittenElevatorSafetyOrder false true true = false := by decide
```

</details>

### [潍坊市禁用限用剧毒高毒农药条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0)

索引公布日 2020-01-15，施行日 2020-01-15。

> 第一条　为了加强剧毒、高毒农药管理，保障农产品质量安全，保护生态环境，维护公众健康，根据《中华人民共和国农产品质量安全法》《中华人民共和国环境保护法》《农药管理条例》《危险化学品安全管理条例》等法律法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的的覆盖检查 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的的覆盖检查。评估条例第一条列举的目的时，同时核对农药管理、农产品质量安全、生态环境及公众健康。 -/
def pesticidePurposeCheck (assessingPurposeCoverage coversListedPurposes : Bool) : Bool :=
  !assessingPurposeCoverage || coversListedPurposes

theorem pesticidePurposeRequired (done : Bool) : pesticidePurposeCheck true done = done := by
  rfl

example : pesticidePurposeCheck true true = true := by decide
example : pesticidePurposeCheck true false = false := by decide
example : pesticidePurposeCheck false false = true := by decide
```

</details>

> 第二条　在本市行政区域内储备、经营、使用剧毒、高毒农药的，应当遵守本条例。

[第 2 条 · 属地适用范围 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地适用范围。在本市行政区域内储备、经营或使用条例所指农药的，应遵守条例。 -/
def localPesticideScopeCheck (coveredActivityInCity compliesWithOrdinance : Bool) : Bool :=
  !coveredActivityInCity || compliesWithOrdinance

theorem localPesticideScopeRequired (done : Bool) : localPesticideScopeCheck true done = done := by
  rfl

example : localPesticideScopeCheck true true = true := by decide
example : localPesticideScopeCheck true false = false := by decide
example : localPesticideScopeCheck false false = true := by decide
```

</details>

> 第三条　本条例所称剧毒、高毒农药，是指农药登记毒性为剧毒、高毒的农药单剂及其复配制剂。
> 剧毒、高毒农药品种，按照国家公布的禁用、限用农药名录执行。

[第 3 条 · 品种名录 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 品种名录。认定条例所称剧毒、高毒农药的品种时，按照国家公布的禁用、限用农药名录执行。 -/
def nationalCatalogueCheck (determiningCoveredVarieties usesNationalCatalogue : Bool) : Bool :=
  !determiningCoveredVarieties || usesNationalCatalogue

theorem nationalCatalogueRequired (done : Bool) : nationalCatalogueCheck true done = done := by
  rfl

example : nationalCatalogueCheck true true = true := by decide
example : nationalCatalogueCheck true false = false := by decide
example : nationalCatalogueCheck false false = true := by decide
```

</details>

> 第六条　本市行政区域内对国家限制使用的剧毒、高毒农药实行统一采购、统一储备、定点经营、实名购买制度。

[第 6 条 · 实名购买制度 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实名购买制度。在本市购买国家限制使用的条例所指农药，适用实名购买制度。 -/
def purchaseIdentityCheck (restrictedPurchaseInCity identityRecorded : Bool) : Bool :=
  !restrictedPurchaseInCity || identityRecorded

theorem purchaseIdentityRequired (done : Bool) : purchaseIdentityCheck true done = done := by
  rfl

example : purchaseIdentityCheck true true = true := by decide
example : purchaseIdentityCheck true false = false := by decide
example : purchaseIdentityCheck false false = true := by decide
```

</details>

> 第七条　市、县（市、区）人民政府应当加快淘汰剧毒、高毒农药，通过推广生物防治、物理防治、先进施药器械等措施，逐步减少农药使用量。对自愿减少农药使用量的农药使用者，应当给予鼓励和扶持。

[第 7 条 · 政府鼓励扶持 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府鼓励扶持。对自愿减少农药使用量的使用者，市、县级政府应给予鼓励和扶持。 -/
def reductionSupportCheck (voluntaryUseReduction encouragementAndSupport : Bool) : Bool :=
  !voluntaryUseReduction || encouragementAndSupport

theorem reductionSupportRequired (done : Bool) : reductionSupportCheck true done = done := by
  rfl

example : reductionSupportCheck true true = true := by decide
example : reductionSupportCheck true false = false := by decide
example : reductionSupportCheck false false = true := by decide
```

</details>

> 第十一条　储备单位和定点经营单位应当具备《农药管理条例》规定的条件，储备、经营属于危险化学品的剧毒、高毒农药的，应当同时具备《危险化学品安全管理条例》规定的条件。

[第 11 条 · 储备和定点经营主体资格 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 储备和定点经营主体资格。储备单位与定点经营单位应具备《农药管理条例》规定的条件。 -/
def operatorQualificationsCheck (reserveOrDesignatedOperator meetsPesticideRegulationConditions : Bool) : Bool :=
  !reserveOrDesignatedOperator || meetsPesticideRegulationConditions

theorem operatorQualificationsRequired (done : Bool) : operatorQualificationsCheck true done = done := by
  rfl

example : operatorQualificationsCheck true true = true := by decide
example : operatorQualificationsCheck true false = false := by decide
example : operatorQualificationsCheck false false = true := by decide
```

</details>

> 第十三条　除定点经营单位外，任何单位和个人不得经营剧毒、高毒农药。
> 禁止伪造、变造、转让、出租、出借农药经营许可证等许可证明文件。
> 禁止流动经营剧毒、高毒农药。

[第 13 条 · 许可文件管理 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可文件管理。农药经营许可证明文件不得有伪造、变造、转让、出租或出借情形。 -/
def permitIntegrityCheck (pesticidePermitDocument freeOfListedMisconduct : Bool) : Bool :=
  !pesticidePermitDocument || freeOfListedMisconduct

theorem permitIntegrityRequired (done : Bool) : permitIntegrityCheck true done = done := by
  rfl

example : permitIntegrityCheck true true = true := by decide
example : permitIntegrityCheck true false = false := by decide
example : permitIntegrityCheck false false = true := by decide
```

</details>

> 第十七条　定点经营单位不得向下列人员出售剧毒、高毒农药：
> （一）未成年的；
> （二）不能出示居民身份证和本单位出具的合法用途说明的；
> （三）用药超出适用范围的。

[第 17 条 · 年龄审核 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年龄审核。定点经营单位遇未成年购买者不得出售条例所指农药。 -/
def minorSaleRestrictionCheck (minorAtDesignatedSeller saleWithheld : Bool) : Bool :=
  !minorAtDesignatedSeller || saleWithheld

theorem minorSaleRestrictionRequired (done : Bool) : minorSaleRestrictionCheck true done = done := by
  rfl

example : minorSaleRestrictionCheck true true = true := by decide
example : minorSaleRestrictionCheck true false = false := by decide
example : minorSaleRestrictionCheck false false = true := by decide
```

</details>

> 第十八条　除下列情形外，禁止使用剧毒、高毒农药：
> （一）市、县（市、区）人民政府为应对突发性、大规模病、虫、草、鼠害的；
> （二）国家规定可以用于粮食仓储熏蒸、检验检疫熏蒸消毒、卫生杀鼠、烟草和林木花草病虫害防治的；
> （三）国家规定可以用于土壤熏蒸的；
> （四）法律法规允许使用的其他情形。

[第 18 条 · 禁止使用及法定例外 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止使用及法定例外。条文禁止使用条例所指农药，使用情形必须有条文明定的例外依据。 -/
def statutoryExceptionCheck (coveredUse hasStatutoryException : Bool) : Bool :=
  !coveredUse || hasStatutoryException

theorem statutoryExceptionRequired (done : Bool) : statutoryExceptionCheck true done = done := by
  rfl

example : statutoryExceptionCheck true true = true := by decide
example : statutoryExceptionCheck true false = false := by decide
example : statutoryExceptionCheck false false = true := by decide
```

</details>

> 第二十条　使用剧毒、高毒农药，应当遵守防毒规程，正确配药、施药，及时设置明显的警示标识，防止剧毒、高毒农药污染环境和发生中毒事故。
> 使用剧毒、高毒农药，应当严格执行使用安全间隔期的规定，按照标签标注的使用范围、使用方法和剂量、使用技术要求和注意事项使用，不得扩大使用范围、加大用药剂量或者改变使用方法。

[第 20 条 · 警示标识 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L156)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标识。使用条例所指农药应及时设置明显警示标识。 -/
def pesticideWarningSignCheck (coveredUse visibleWarningPostedPromptly : Bool) : Bool :=
  !coveredUse || visibleWarningPostedPromptly

theorem pesticideWarningSignRequired (done : Bool) : pesticideWarningSignCheck true done = done := by
  rfl

example : pesticideWarningSignCheck true true = true := by decide
example : pesticideWarningSignCheck true false = false := by decide
example : pesticideWarningSignCheck false false = true := by decide
```

</details>

> 第二十五条　行政执法人员依法实施监督检查，可以采取下列措施，有关单位和个人应当予以配合，不得拒绝和阻挠：
> （一）进入经营、使用场所实施现场检查；
> （二）对经营、使用的农药实施抽查检测；
> （三）向有关人员调查了解有关情况；
> （四）查阅、复制合同、票据、账簿以及其他有关资料；
> （五）查封、扣押违法经营、使用的剧毒、高毒农药，以及用于违法生产、经营、使用剧毒、高毒农药的工具、设备、原材料等;
> （六）查封违法经营、使用剧毒、高毒农药的场所。

[第 25 条 · 监督检查配合 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L172)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督检查配合。行政执法人员依法实施监督检查的，有关单位和个人应配合且不得拒绝阻挠。 -/
def inspectionCooperationCheck (subjectToLawfulInspection cooperatesWithoutObstruction : Bool) : Bool :=
  !subjectToLawfulInspection || cooperatesWithoutObstruction

theorem inspectionCooperationRequired (done : Bool) : inspectionCooperationCheck true done = done := by
  rfl

example : inspectionCooperationCheck true true = true := by decide
example : inspectionCooperationCheck true false = false := by decide
example : inspectionCooperationCheck false false = true := by decide
```

</details>

> 第二十七条　使用剧毒、高毒农药造成农产品污染的，由县（市、区）农业农村主管部门或者市场监管部门会同同级生态环境等部门以及当地镇人民政府（街道办事处）依照下列规定处理：
> （一）对采收上市前的作物及其产品，责令限期进行无害化处理或者予以监督销毁；
> （二）对已经采收上市的农产品，责令停止销售、召回并进行无害化处理或者予以监督销毁。

[第 27 条 · 污染处置的部门协同 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L193)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染处置的部门协同。因使用条例所指农药造成农产品污染时，主管部门应会同同级有关部门及属地镇街处理。 -/
def contaminationCoordinationCheck (coveredContamination jointAgencyResponse : Bool) : Bool :=
  !coveredContamination || jointAgencyResponse

theorem contaminationCoordinationRequired (done : Bool) : contaminationCoordinationCheck true done = done := by
  rfl

example : contaminationCoordinationCheck true true = true := by decide
example : contaminationCoordinationCheck true false = false := by decide
example : contaminationCoordinationCheck false false = true := by decide
```

</details>

> 第二十八条　农产品生产企业和农民专业合作经济组织在其产品上市前，应当自行或者委托农产品质量安全检测机构进行剧毒、高毒农药残留检测，检测不合格的，不得销售。

[第 28 条 · 检测不合格产品的销售限制 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L210)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检测不合格产品的销售限制。农产品生产企业和农民专业合作经济组织的农产品残留检测不合格，不得销售。 -/
def failedResidueTestCheck (coveredProductFailedTesting saleWithheld : Bool) : Bool :=
  !coveredProductFailedTesting || saleWithheld

theorem failedResidueTestRequired (done : Bool) : failedResidueTestCheck true done = done := by
  rfl

example : failedResidueTestCheck true true = true := by decide
example : failedResidueTestCheck true false = false := by decide
example : failedResidueTestCheck false false = true := by decide
```

</details>

> 第二十九条　农产品、农药、食品类等有关行业协会应当按照章程建立健全行业规范和奖惩机制，加强行业自律，提供剧毒、高毒农药安全信息、技术等服务，引导和督促剧毒、高毒农药经营、使用者依法经营、规范使用，推动行业诚信建设。

[第 29 条 · 行业规范和奖惩机制 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L225)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行业规范和奖惩机制。有关行业协会应按照章程建立健全行业规范和奖惩机制。 -/
def associationStandardsCheck (coveredIndustryAssociation standardsAndIncentivesUnderCharter : Bool) : Bool :=
  !coveredIndustryAssociation || standardsAndIncentivesUnderCharter

theorem associationStandardsRequired (done : Bool) : associationStandardsCheck true done = done := by
  rfl

example : associationStandardsCheck true true = true := by decide
example : associationStandardsCheck true false = false := by decide
example : associationStandardsCheck false false = true := by decide
```

</details>

> 第三十条　新闻媒体应当开展剧毒、高毒农药有关法律、法规以及相关安全标准和知识的公益宣传，并对违法行为进行舆论监督。

[第 30 条 · 媒体公益宣传 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L240)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体公益宣传。新闻媒体应就相关法律法规、安全标准和知识开展公益宣传。 -/
def pesticidePublicityCheck (newsMedia providesRelatedPublicity : Bool) : Bool :=
  !newsMedia || providesRelatedPublicity

theorem pesticidePublicityRequired (done : Bool) : pesticidePublicityCheck true done = done := by
  rfl

example : pesticidePublicityCheck true true = true := by decide
example : pesticidePublicityCheck true false = false := by decide
example : pesticidePublicityCheck false false = true := by decide
```

</details>

> 第四十二条　本条例自2016年12月1日起实施。

[第 42 条 · 何时开始施行 · 查看 Lean 形式化](潍坊市禁用限用剧毒高毒农药条例.lean#L255)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。用有效公历日期的年月日编码比较施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def pesticideOrdinanceStarts (dateCode : Nat) : Bool :=
  decide (20161201 ≤ dateCode)

theorem pesticideOrdinanceBoundary : pesticideOrdinanceStarts 20161201 = true ∧ pesticideOrdinanceStarts 20161130 = false := by
  decide

example : pesticideOrdinanceStarts 20161201 = true := by decide
example : pesticideOrdinanceStarts 20161130 = false := by decide
```

</details>

### [潍坊市道路交通安全条例](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d)

索引公布日 2023-01-10，施行日 2023-03-01。

> 第十四条　公安机关交通管理部门查获机动车驾驶人有吸食、注射毒品后驾驶机动车行为的，应当注销其驾驶证并移送有关部门处理。
> 道路运输企业、校车服务提供者发现驾驶人有吸食、注射毒品行为的，应当立即停止其驾驶行为，并向公安机关报告。

[第 14 条 · 两款规定的执法及报告义务；查获、发现均为已认定事实 · 查看 Lean 形式化](潍坊市道路交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款规定的执法及报告义务；查获、发现均为已认定事实。交管查获触发注销并移送；道路运输企业或校车服务提供者发现触发立即停止驾驶并报告公安机关 -/
inductive DrugDrivingResponse where
  | cancelLicence | referToRelevantDepartment | stopDrivingImmediately | reportToPolice
  deriving DecidableEq

def drugDrivingResponses (trafficPoliceApprehended operatorDiscovered : Bool) :
    List DrugDrivingResponse :=
  (if trafficPoliceApprehended then [.cancelLicence, .referToRelevantDepartment] else []) ++
  (if operatorDiscovered then [.stopDrivingImmediately, .reportToPolice] else [])

theorem operatorDiscoveryTriggersDuties (apprehended : Bool) :
    DrugDrivingResponse.stopDrivingImmediately ∈ drugDrivingResponses apprehended true ∧
    DrugDrivingResponse.reportToPolice ∈ drugDrivingResponses apprehended true := by
  cases apprehended <;> decide

example : drugDrivingResponses true false = [.cancelLicence, .referToRelevantDepartment] := by decide
example : drugDrivingResponses false false = [] := by decide
```

</details>

> 第二十八条　下列路段、路口应当设置交通技术监控设备，并向社会公布：
> 1.  危险或者道路交通事故多发的；
> 2.  违法行为多发或者交通秩序混乱的；
> 3.  执勤警力难以覆盖且交通流量较大的；
> （四）其他需要设置交通技术监控设备的路段、路口。

[第 28 条 · 应设置监控并公布的法定条件；各项事实和兜底需要均为输入 · 查看 Lean 形式化](潍坊市道路交通安全条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应设置监控并公布的法定条件；各项事实和兜底需要均为输入。危险、事故多发、违法多发或秩序混乱可各自触发，警力难覆盖须同时交通流量较大，另有兜底项 -/
def needsTrafficMonitoringAndPublication (dangerous frequentCrashes frequentViolations
    disorder limitedCoverage heavyTraffic otherwiseNeeded : Bool) : Bool :=
  dangerous || frequentCrashes || frequentViolations || disorder ||
    (limitedCoverage && heavyTraffic) || otherwiseNeeded

theorem limitedCoverageAloneInsufficient :
    needsTrafficMonitoringAndPublication false false false false true false false = false := by decide

example : needsTrafficMonitoringAndPublication false false false false true true false = true := by decide
example : needsTrafficMonitoringAndPublication false false false false false true false = false := by decide
```

</details>

> 第六十六条　本条例下列用语的含义：
> （一）道路交通设施，是指交通信号灯、交通标志、交通标线、交通技术监控设备等用于保证道路交通安全畅通的设施。
> （二）重点车辆，是指大中型客车、重中型货车或者牵引车、危险品运输车、校车。
> （三）三轮车、四轮车、摩托车，是指未列入《道路机动车辆生产企业及产品公告》目录，以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于运送物品以及进行工程专项作业的轮式车辆。
> （四）城市快速路，是指在城市内修建的，实行中央分隔、全部控制出入、控制出入口间距及形式，具有单向双车道及以上的车道，并设有配套的交通安全与管理设施的城市道路。

[第 66 条 · 第四项城市快速路的定义；设施配套是否符合由事实输入 · 查看 Lean 形式化](潍坊市道路交通安全条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项城市快速路的定义；设施配套是否符合由事实输入。城市道路须同时符合中央分隔、全部控制出入、控制出入口间距及形式、单向至少两车道和设施条件 -/
def isUrbanExpressway (urbanRoad divided fullAccessControl controlledSpacing controlledForm
    hasSafetyAndManagementFacilities : Bool) (lanesPerDirection : Nat) : Bool :=
  urbanRoad && divided && fullAccessControl && controlledSpacing && controlledForm &&
    decide (2 ≤ lanesPerDirection) && hasSafetyAndManagementFacilities

theorem uncontrolledAccessExcludesExpressway (urban divided spacing form facilities : Bool)
    (lanes : Nat) : isUrbanExpressway urban divided false spacing form facilities lanes = false := by
  cases urban <;> cases divided <;> rfl

example : isUrbanExpressway true true true true true true 2 = true := by decide
example : isUrbanExpressway true true true true true true 1 = false := by decide
```

</details>

### [潍坊市防汛抗旱规定](https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073327ca4efd)

索引公布日 2024-01-23，施行日 2024-03-01。

> 第一条　为了加强防汛抗旱工作，保护人民生命财产安全，保障经济社会可持续发展，根据《中华人民共和国防洪法》《中华人民共和国突发事件应对法》《中华人民共和国防汛条例》《中华人民共和国抗旱条例》等有关法律、法规，结合本市实际，制定本规定。
> 本规定所称防汛抗旱工作，是指对暴雨、台风、洪水和干旱等因素引发灾害的预防、抢险、救援、灾后处置及其相关管理活动。

[第 1 条 · 防汛抗旱工作定义 · 查看 Lean 形式化](潍坊市防汛抗旱规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防汛抗旱工作定义。归入防汛抗旱工作时，核对活动是否属于对相关灾害的预防、抢险、救援、灾后处置或相关管理。 -/
def floodDroughtScopeCheck (classifiedAsFloodDroughtWork matchesDisasterActivityDefinition : Bool) : Bool :=
  !classifiedAsFloodDroughtWork || matchesDisasterActivityDefinition

theorem floodDroughtScopeRequired (done : Bool) : floodDroughtScopeCheck true done = done := by
  rfl

example : floodDroughtScopeCheck true true = true := by decide
example : floodDroughtScopeCheck true false = false := by decide
example : floodDroughtScopeCheck false false = true := by decide
```

</details>

> 第八条　市、县（市、区）防汛抗旱指挥机构应当根据监测预报信息和防汛抗旱应急预案及时发布预警、适时启动应急响应，建立完善应急“叫应”机制，并根据雨情、水情、汛情、旱情等，及时解除防汛抗旱预警、终止应急响应。
> 应急响应启动后，防汛抗旱指挥机构应当按照应急响应级别，在本行政区域内决定采取下列一项或者多项应急措施：
> （一）调用物资、设备、交通运输工具、人力等；
> （二）采取取土占地、砍伐林木、清除阻水障碍物和其他必要的紧急措施；
> （三）对壅水、阻水严重的桥梁、码头和其他涉河工程设施做出紧急处置；
> （四）统一指挥调度水库、水电站、闸坝、泵站、码头、排水工程设施等的使用；
> （五）依法决定实施陆地和水面交通管制；
> （六）启用应急备用水源，统一对地表水、地下水、再生水等水源进行调配；
> （七）限制或者暂停高耗水行业用水；
> （八）根据天气条件，实施人工增雨作业；
> （九）法律、法规规定的其他应急措施。

[第 8 条 · 预警与应急响应依据 · 查看 Lean 形式化](潍坊市防汛抗旱规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预警与应急响应依据。防汛抗旱指挥机构发布预警及启动响应，应以监测预报信息和应急预案为据。 -/
def responseBasisCheck (commandWarningOrActivation usesForecastsAndPlan : Bool) : Bool :=
  !commandWarningOrActivation || usesForecastsAndPlan

theorem responseBasisRequired (done : Bool) : responseBasisCheck true done = done := by
  rfl

example : responseBasisCheck true true = true := by decide
example : responseBasisCheck true false = false := by decide
example : responseBasisCheck false false = true := by decide
```

</details>

### [潍坊市青州古城保护条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140)

索引公布日 2020-01-15，施行日 2020-01-15。

> 第三条　本条例所称青州古城的范围是青州历史文化名城保护规划确定的古城保护范围。其中，东关历史文化街区、北关历史文化街区和东至云门山南路、南至凤凰山西路、西至玲珑山南路、北至南阳河的围合区域为重点保护区域。

[第 3 条 · 古城保护范围和重点保护区域 · 查看 Lean 形式化](潍坊市青州古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古城保护范围和重点保护区域。古城范围以保护规划为准，两个历史文化街区和四至围合区属于重点保护区域。 -/
def ancientCityArea (inProtectionPlan : Bool) : Bool := inProtectionPlan

def keyProtectionArea (eastDistrict northDistrict boundedArea : Bool) : Bool :=
  eastDistrict || northDistrict || boundedArea

theorem eastDistrictProtected (northDistrict boundedArea : Bool) :
    keyProtectionArea true northDistrict boundedArea = true := rfl

example : keyProtectionArea false false true = true := by decide
example : keyProtectionArea false false false = false := by decide
```

</details>

> 第十七条　重点保护区域内的民居由所有权人或者实际使用人承担维护、修缮责任。所有权人可以与实际使用人或者管理人约定保护责任，但不得以此为由免除各自的保护责任。
> 实际使用人应当合法、安全使用具有历史文化价值的民居，并配合所有权人对具有历史文化价值的民居进行安全检查和修缮。

[第 17 条 · 重点保护区域内民居的维护与修缮 · 查看 Lean 形式化](潍坊市青州古城保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护区域内民居的维护与修缮。所有权人或者实际使用人承担维护、修缮责任，约定不免除各自责任。实际使用人还须合法、安全使用有历史文化价值的民居并配合检查和修缮。 -/
def maintenanceDuty (inKeyArea hasExistingDuty _hasAgreement : Bool) : Bool :=
  inKeyArea && hasExistingDuty

def useAndCooperationDuty (inKeyArea historicalValue actualUser : Bool) : Bool :=
  inKeyArea && historicalValue && actualUser

theorem agreementPreservesDuty (inKeyArea hasExistingDuty : Bool) :
    maintenanceDuty inKeyArea hasExistingDuty true =
      maintenanceDuty inKeyArea hasExistingDuty false := rfl

example : maintenanceDuty true true true = true := by decide
example : useAndCooperationDuty true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [潍坊市12345政务服务便民热线条例](原文/潍坊市12345政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](潍坊市12345政务服务便民热线条例.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L27) · [第 5 条 · 义务](行为规范001.lean#L31) · [第 6 条 · 义务](行为规范001.lean#L35) · [7](潍坊市12345政务服务便民热线条例.lean#L27) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 9 条 · 分项义务](条文补录301.lean#L14) · [第 10 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 11 条 · 条件权利行使](条文补录901.lean#L12) · [第 12 条 · 配合职责核对](条文补录2801.lean#L13) · [13](潍坊市12345政务服务便民热线条例.lean#L54) · [第 14 条 · 条件权利行使](条文补录901.lean#L25) · [第 15 条 · 完整引文语境下的行使权利](条文补录17801.lean#L11) · [第 16 条 · 规定要求核对](条文补录1401.lean#L13) · [17](潍坊市12345政务服务便民热线条例.lean#L75) · [第 18 条 · 分句条件义务](条文补录601.lean#L14) · [第 19 条 · 列举情形之一](条文补录301.lean#L35) · [第 20 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 22 条 · 条件义务](条文补录401.lean#L15) · [第 23 条 · 条件义务](条文补录401.lean#L28) · [第 24 条 · 条件下的义务与禁止](条文补录601.lean#L27) · [第 25 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 26 条 · 任一情形](条文补录001.lean#L14) · [第 27 条 · 义务](行为规范001.lean#L39) · [第 28 条 · 公示公开要求](条文补录2401.lean#L11) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L43) · [第 31 条 · 及时办理](条文补录1201.lean#L13) · [第 32 条 · 处理依据转引核对](条文补录14202.lean#L11) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 34 条 · 治安管理处罚转引记录](条文补录19101.lean#L10) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 37 条 · 范围含有明示项目](条文补录21201.lean#L12) · [第 38 条 · 本法规术语与完整定义的双向比对](条文补录14205.lean#L12) · [39](潍坊市12345政务服务便民热线条例.lean#L91) · [第 40 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 41 条 · 何时开始施行](条文补录001.lean#L32) |
| [潍坊市优化营商环境条例](原文/潍坊市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](潍坊市优化营商环境条例.lean#L11) · [第 3 条 · 并列三项任务](条文补录1101.lean#L13) · [第 4 条 · 义务](行为规范001.lean#L50) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L25) · [6](潍坊市优化营商环境条例.lean#L26) · [第 7 条 · 办理管理主体](条文补录2201.lean#L12) · [第 8 条 · 期限余量](数值规则.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L54) · [第 10 条 · 并列两项任务](条文补录1101.lean#L26) · [第 11 条 · 并列三项任务](条文补录1101.lean#L39) · [第 12 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 14 条 · 并列两项任务](条文补录1101.lean#L52) · [第 15 条 · 义务](行为规范001.lean#L58) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 17 条 · 分句条件义务](条文补录601.lean#L40) · [18](潍坊市优化营商环境条例.lean#L41) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 20 条 · 制定编制主体](条文补录2201.lean#L25) · [第 21 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 22 条 · 层级履行核对](条文补录4701.lean#L13) · [第 23 条 · 工作日数余量](条文补录001.lean#L45) · [第 24 条 · 并列四项任务](条文补录1101.lean#L65) · [第 25 条 · 义务](行为规范001.lean#L62) · [第 26 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L41) · [第 28 条 · 支持事项](条文补录1501.lean#L12) · [第 29 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 30 条 · 并列义务](条文补录401.lean#L54) · [31](潍坊市优化营商环境条例.lean#L57) · [第 32 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 33 条 · 数量下限](条文补录101.lean#L13) · [第 34 条 · 鼓励事项](条文补录1501.lean#L26) · [第 35 条 · 支持事项](条文补录1501.lean#L40) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 37 条 · 义务](行为规范001.lean#L66) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 39 条 · 何时开始施行](条文补录001.lean#L59) |
| [潍坊市制定地方性法规条例](原文/潍坊市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 9 条 · 义务](行为规范001.lean#L170) · [第 10 条 · 阶段义务](条文补录501.lean#L41) · [第 11 条 · 主体许可行为](条文补录901.lean#L38) · [第 12 条 · 义务](行为规范001.lean#L174) · [第 13 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 17 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 18 条 · 书面方式](条文补录1201.lean#L39) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 23 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 25 条 · 过半数](条文补录101.lean#L37) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 27 条 · 条件义务](条文补录401.lean#L145) · [第 28 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 31 条 · 阶段义务](条文补录501.lean#L54) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 33 条 · 派员职责核对](条文补录2801.lean#L39) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 35 条 · 条件义务](条文补录401.lean#L158) · [第 36 条 · 报告报送要求](条文补录2401.lean#L24) · [37](潍坊市制定地方性法规条例.lean#L13) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 39 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 41 条 · 过半数](条文补录101.lean#L50) · [第 42 条 · 可选决策程序](条文补录3101.lean#L54) · [第 43 条 · 决定审批主体](条文补录2201.lean#L77) · [第 44 条 · 日数余量](条文补录001.lean#L225) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 46 条 · 登记备案要求](条文补录2401.lean#L37) · [第 47 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 48 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 49 条 · 过半数](条文补录101.lean#L66) · [第 50 条 · 事后履责分支核对](条文补录3701.lean#L12) · [第 51 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 52 条 · 并列四项任务](条文补录1101.lean#L91) · [第 53 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 54 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 55 条 · 明列依据与可选行为核对](条文补录7401.lean#L11) · [第 56 条 · 并列行为核对](条文补录2301.lean#L26) · [第 57 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 58 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 59 条 · 条件义务](条文补录401.lean#L171) · [第 60 条 · 及时办理](条文补录1201.lean#L52) · [第 61 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 62 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 63 条 · 何时开始施行](条文补录14203.lean#L31) |
| [潍坊市历史文化名城保护条例](原文/潍坊市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24) | 51 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L89) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 村居委员会职责](条文补录701.lean#L14) · [第 5 条 · 并列行为核对](条文补录2301.lean#L40) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L181) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L65) · [9](潍坊市历史文化名城保护条例.lean#L11) · [第 10 条 · 条件义务](条文补录401.lean#L184) · [第 11 条 · 义务](行为规范001.lean#L185) · [第 12 条 · 会同办理](条文补录1201.lean#L78) · [第 13 条 · 分项义务](条文补录301.lean#L105) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 15 条 · 日数余量](条文补录001.lean#L240) · [第 16 条 · 阶段义务](条文补录501.lean#L67) · [第 17 条 · 协调关系核对](条文补录2701.lean#L25) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 19 条 · 办理管理主体](条文补录2201.lean#L90) · [第 20 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 21 条 · 条件义务](条文补录401.lean#L197) · [第 22 条 · 清单义务适用](条文补录2001.lean#L13) · [第 23 条 · 条件禁止](条文补录401.lean#L210) · [第 24 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 26 条 · 禁止行为](条文补录001.lean#L254) · [第 27 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 28 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 30 条 · 任一情形](条文补录001.lean#L273) · [第 31 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 32 条 · 分句条件义务](条文补录601.lean#L144) · [第 33 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 34 条 · 支持职责核对](条文补录2801.lean#L52) · [第 35 条 · 层级履行核对](条文补录4701.lean#L58) · [第 36 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 38 条 · 并列两项任务](条文补录1101.lean#L104) · [第 39 条 · 主体许可行为](条文补录901.lean#L51) · [第 40 条 · 政策表述与方式](条文补录1901.lean#L97) · [第 41 条 · 责任转致核对](条文补录3301.lean#L26) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 43 条 · 罚款区间](条文补录001.lean#L288) · [第 44 条 · 罚款区间](数值规则.lean#L39) · [第 45 条 · 罚款区间](条文补录001.lean#L301) · [第 46 条 · 罚款区间](条文补录001.lean#L316) · [第 47 条 · 罚款区间](条文补录001.lean#L329) · [第 48 条 · 罚款区间](条文补录001.lean#L342) · [第 49 条 · 罚款区间](条文补录001.lean#L355) · [第 50 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 51 条 · 何时开始施行](条文补录001.lean#L369) |
| [潍坊市城市绿化条例](原文/潍坊市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 8 条 · 义务](行为规范001.lean#L192) · [第 9 条 · 义务](行为规范001.lean#L196) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 11 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 12 条 · 条件义务](条文补录401.lean#L223) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 15 条 · 比例下限](条文补录101.lean#L80) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 19 条 · 规定要求核对](条文补录1401.lean#L52) · [第 20 条 · 办理程度核对](条文补录2501.lean#L26) · [第 21 条 · 主体许可行为](条文补录901.lean#L64) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 25 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 26 条 · 禁止](行为规范001.lean#L200) · [第 27 条 · 禁止](行为规范001.lean#L204) · [第 28 条 · 禁止行为](条文补录001.lean#L412) · [第 29 条 · 禁止](行为规范001.lean#L208) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 31 条 · 条件许可行为](条文补录901.lean#L77) · [第 32 条 · 工作日数余量](条文补录001.lean#L436) · [第 33 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 34 条 · 义务](行为规范001.lean#L212) · [第 35 条 · 义务](行为规范001.lean#L216) · [第 36 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 37 条 · 义务](行为规范001.lean#L220) · [第 38 条 · 责任转致核对](条文补录3301.lean#L40) · [第 39 条 · 任一情形](条文补录001.lean#L450) · [第 40 条 · 罚款区间](数值规则.lean#L52) · [第 41 条 · 罚款区间](条文补录001.lean#L465) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L104) · [43](潍坊市城市绿化条例.lean#L11) · [第 44 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 45 条 · 何时开始施行](条文补录001.lean#L482) |
| [潍坊市快递条例](原文/潍坊市快递条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1243f8c7421) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L199) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L249) · [第 6 条 · 阶段义务](条文补录501.lean#L106) · [第 7 条 · 支持职责核对](条文补录2801.lean#L78) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 11 条 · 义务](行为规范001.lean#L253) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 13 条 · 支持职责核对](条文补录2801.lean#L91) · [14](潍坊市快递条例.lean#L11) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [16](潍坊市快递条例.lean#L30) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 19 条 · 义务](行为规范001.lean#L257) · [第 20 条 · 义务](行为规范001.lean#L261) · [第 21 条 · 义务](行为规范001.lean#L265) · [第 22 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 23 条 · 罚款区间](数值规则.lean#L91) · [第 24 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 25 条 · 何时开始施行](条文补录001.lean#L567) |
| [潍坊市文明行为促进条例](原文/潍坊市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L216) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 7 条 · 鼓励事项](条文补录1501.lean#L152) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 10 条 · 义务](行为规范001.lean#L272) · [第 11 条 · 首项核对政策支持](条文补录17501.lean#L12) · [第 12 条 · 分项义务](条文补录301.lean#L233) · [第 13 条 · 数量上限](条文补录101.lean#L112) · [第 14 条 · 分项义务](条文补录301.lean#L255) · [第 15 条 · 分项义务](条文补录301.lean#L275) · [第 16 条 · 分项义务](条文补录301.lean#L295) · [第 17 条 · 分项义务](条文补录301.lean#L315) · [第 18 条 · 分项义务](条文补录301.lean#L334) · [第 19 条 · 分项义务](条文补录301.lean#L354) · [第 20 条 · 分项义务](条文补录301.lean#L373) · [第 21 条 · 分项义务](条文补录301.lean#L395) · [第 22 条 · 分项义务](条文补录301.lean#L417) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 25 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 26 条 · 列举事项的分项归属](条文补录14204.lean#L12) · [第 27 条 · 列举事项的分项归属](条文补录14204.lean#L29) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 29 条 · 列举事项的分项归属](条文补录14204.lean#L46) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 31 条 · 健全或完善事项](条文补录1601.lean#L168) · [第 32 条 · 义务](行为规范001.lean#L276) · [第 33 条 · 义务](行为规范001.lean#L280) · [34](潍坊市文明行为促进条例.lean#L11) · [第 35 条 · 加强工作](条文补录1701.lean#L38) · [第 36 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L38) · [38](潍坊市文明行为促进条例.lean#L27) · [第 39 条 · 责任转致核对](条文补录3301.lean#L68) · [第 40 条 · 罚款区间](数值规则.lean#L104) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 42 条 · 何时开始施行](条文补录14203.lean#L62) |
| [潍坊市海岸带保护条例](原文/潍坊市海岸带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L452) · [第 3 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 6 条 · 并列两项任务](条文补录1101.lean#L221) · [第 7 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 8 条 · 普遍禁止](条文补录701.lean#L53) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 10 条 · 加强工作](条文补录1701.lean#L51) · [第 11 条 · 并列两项任务](条文补录1101.lean#L234) · [第 12 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L12) · [第 14 条 · 规划方案核对](条文补录1401.lean#L78) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L97) · [18](潍坊市海岸带保护条例.lean#L11) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 20 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 26 条 · 符合要求核对](条文补录3801.lean#L54) · [第 27 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 28 条 · 普遍禁止](条文补录701.lean#L66) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 34 条 · 义务](行为规范001.lean#L16) · [第 35 条 · 禁止行为与对象同案核对](条文补录7601.lean#L156) · [第 36 条 · 引导职责核对](条文补录2801.lean#L117) · [第 37 条 · 义务](行为规范001.lean#L20) · [第 38 条 · 职责分工事项](条文补录801.lean#L146) · [第 39 条 · 何时开始施行](条文补录14203.lean#L90) |
| [潍坊市消防条例](原文/潍坊市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L485) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [5](潍坊市消防条例.lean#L11) · [第 6 条 · 制度建立和完善分项核对](条文补录7201.lean#L56) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 9 条 · 明示途径核对](条文补录2701.lean#L77) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L130) · [第 11 条 · 清单义务适用](条文补录2001.lean#L55) · [12](潍坊市消防条例.lean#L33) · [第 13 条 · 清单义务适用](条文补录2001.lean#L69) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 15 条 · 清单义务适用](条文补录2001.lean#L83) · [第 16 条 · 层级履行核对](条文补录4701.lean#L193) · [第 17 条 · 清单义务适用](条文补录2001.lean#L97) · [18](潍坊市消防条例.lean#L46) · [第 19 条 · 并列两项任务](条文补录1101.lean#L299) · [第 20 条 · 鼓励事项](条文补录1501.lean#L180) · [第 21 条 · 并列三项任务](条文补录1101.lean#L312) · [第 22 条 · 并列义务](条文补录401.lean#L340) · [23](潍坊市消防条例.lean#L68) · [第 24 条 · 条件义务](条文补录401.lean#L353) · [第 25 条 · 明确事项核对](条文补录3001.lean#L12) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 27 条 · 办理管理主体](条文补录2201.lean#L129) · [第 28 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 29 条 · 分句条件义务](条文补录601.lean#L183) · [第 30 条 · 标准规范核对](条文补录1401.lean#L143) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 32 条 · 规定要求核对](条文补录1401.lean#L156) · [第 33 条 · 两处明示条件及对应事项核对](条文补录14803.lean#L12) · [第 34 条 · 周期办理](条文补录1201.lean#L130) · [第 35 条 · 推动职责核对](条文补录2801.lean#L143) · [第 36 条 · 主体许可行为](条文补录901.lean#L116) · [第 37 条 · 数量下限](条文补录101.lean#L154) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 40 条 · 加强工作](条文补录1701.lean#L77) · [第 41 条 · 并列分句核对义务与义务](条文补录16501.lean#L30) · [42](潍坊市消防条例.lean#L88) · [第 43 条 · 条件义务](条文补录401.lean#L366) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 45 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 46 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 47 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 48 条 · 罚款区间](条文补录001.lean#L650) · [第 49 条 · 罚款区间](条文补录001.lean#L663) · [第 50 条 · 罚款区间](条文补录001.lean#L676) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L156) · [52](潍坊市消防条例.lean#L106) · [53](施行日期.lean#L1) |
| [潍坊市燃放烟花爆竹管理条例](原文/潍坊市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707625a64a0164) | 18 | [1](潍坊市燃放烟花爆竹管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L501) · [3](潍坊市燃放烟花爆竹管理条例.lean#L26) · [4](潍坊市燃放烟花爆竹管理条例.lean#L43) · [5](潍坊市燃放烟花爆竹管理条例.lean#L70) · [第 6 条 · 分句条件义务](条文补录601.lean#L196) · [第 7 条 · 直接负责事项](条文补录801.lean#L206) · [8](潍坊市燃放烟花爆竹管理条例.lean#L86) · [9](潍坊市燃放烟花爆竹管理条例.lean#L102) · [第 10 条 · 分句条件义务](条文补录601.lean#L209) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 12 条 · 禁止行为](条文补录001.lean#L689) · [第 13 条 · 主体权利行使](条文补录901.lean#L129) · [第 14 条 · 罚款区间](条文补录001.lean#L706) · [第 15 条 · 罚款区间](数值规则.lean#L146) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L182) · [18](潍坊市燃放烟花爆竹管理条例.lean#L119) |
| [潍坊市物业管理条例](原文/潍坊市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L518) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 5 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L182) · [第 6 条 · 分项义务](条文补录301.lean#L536) · [第 7 条 · 按项核对列明工作](条文补录9301.lean#L114) · [第 8 条 · 前件和对应事项之期间办理](条文补录19501.lean#L8) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 10 条 · 并列义务](条文补录401.lean#L392) · [第 11 条 · 义务](行为规范001.lean#L363) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 13 条 · 主体许可行为](条文补录901.lean#L142) · [第 14 条 · 分项义务](条文补录301.lean#L558) · [第 15 条 · 阶段义务](条文补录501.lean#L145) · [第 16 条 · 分句条件禁止](条文补录601.lean#L222) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 18 条 · 禁止行为与对象同案核对](条文补录7601.lean#L172) · [第 19 条 · 条件禁止](条文补录401.lean#L405) · [第 20 条 · 条件义务](条文补录401.lean#L418) · [第 21 条 · 并列原则核对](条文补录1401.lean#L169) · [第 22 条 · 制定编制主体](条文补录2201.lean#L142) · [第 23 条 · 日数余量](条文补录001.lean#L761) · [第 24 条 · 日数余量](条文补录001.lean#L775) · [第 25 条 · 公示公开要求](条文补录2401.lean#L50) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [28](潍坊市物业管理条例.lean#L11) · [第 29 条 · 分项义务](条文补录301.lean#L578) · [第 30 条 · 日数余量](条文补录001.lean#L797) · [第 31 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 32 条 · 数量上限](条文补录101.lean#L168) · [第 33 条 · 分项义务](条文补录301.lean#L604) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 35 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 36 条 · 分项禁止](条文补录301.lean#L632) · [第 37 条 · 过半数](条文补录101.lean#L181) · [第 38 条 · 数量上限](条文补录101.lean#L197) · [第 39 条 · 依法履行事项核对](条文补录5501.lean#L40) · [第 40 条 · 日数余量](条文补录001.lean#L813) · [第 41 条 · 任一情形](条文补录001.lean#L826) · [第 42 条 · 办理管理主体](条文补录2201.lean#L155) · [第 43 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 44 条 · 日数余量](条文补录001.lean#L842) · [第 45 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 46 条 · 及时办理](条文补录1201.lean#L156) · [第 47 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 48 条 · 日数余量](条文补录001.lean#L855) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 50 条 · 日数余量](条文补录001.lean#L868) · [第 51 条 · 数量上限](条文补录101.lean#L209) · [第 52 条 · 政策表述与资格](条文补录1901.lean#L279) · [第 53 条 · 并列两项任务](条文补录1101.lean#L325) · [第 54 条 · 日数余量](条文补录001.lean#L884) · [第 55 条 · 义务](行为规范001.lean#L367) · [第 56 条 · 条件许可行为](条文补录901.lean#L155) · [第 57 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 58 条 · 义务限定核对·处置对象](条文补录10001.lean#L33) · [第 59 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 60 条 · 加强工作力度核对](条文补录2801.lean#L156) · [61](潍坊市物业管理条例.lean#L26) · [第 62 条 · 条件义务](条文补录401.lean#L431) · [第 63 条 · 分句条件义务](条文补录601.lean#L235) · [第 64 条 · 义务](行为规范001.lean#L371) · [第 65 条 · 逐年办理](条文补录1201.lean#L169) · [第 66 条 · 期限余量](数值规则.lean#L172) · [第 67 条 · 两处明示条件及对应事项核对](条文补录14201.lean#L12) · [第 68 条 · 阶段义务](条文补录501.lean#L158) · [第 69 条 · 转引和本地补充规定](条文补录10501.lean#L145) · [第 70 条 · 罚款区间](条文补录001.lean#L898) · [第 71 条 · 罚款区间](条文补录001.lean#L911) · [第 72 条 · 任一情形](条文补录001.lean#L924) · [第 73 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 74 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 75 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 76 条 · 本法规术语与完整定义的双向比对](条文补录14804.lean#L12) · [第 77 条 · 指定主体实际经办的核对](条文补录14206.lean#L10) · [78](潍坊市物业管理条例.lean#L52) · [第 79 条 · 何时开始施行](条文补录001.lean#L939) |
| [潍坊市电梯安全条例](原文/潍坊市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 直接负责事项](条文补录801.lean#L221) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 6 条 · 并列两项任务](条文补录1101.lean#L338) · [第 7 条 · 义务](行为规范001.lean#L378) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 9 条 · 义务](行为规范001.lean#L382) · [第 10 条 · 义务](行为规范001.lean#L386) · [第 11 条 · 并列义务](条文补录401.lean#L444) · [第 12 条 · 阶段义务](条文补录501.lean#L171) · [第 13 条 · 任一情形](条文补录001.lean#L952) · [第 14 条 · 规定要求核对](条文补录1401.lean#L182) · [第 15 条 · 义务](行为规范001.lean#L390) · [第 16 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 17 条 · 数量下限](条文补录101.lean#L222) · [第 18 条 · 义务](行为规范001.lean#L394) · [第 19 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L398) · [第 21 条 · 阶段义务](条文补录501.lean#L184) · [第 22 条 · 阶段义务](条文补录501.lean#L197) · [第 23 条 · 数量下限](条文补录101.lean#L245) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 25 条 · 禁止](行为规范001.lean#L402) · [第 26 条 · 日数余量](条文补录001.lean#L969) · [第 27 条 · 阶段义务](条文补录501.lean#L210) · [第 28 条 · 分项禁止](条文补录301.lean#L657) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 30 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 31 条 · 完整前件与行权分支](条文补录13201.lean#L45) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 33 条 · 阶段义务](条文补录501.lean#L223) · [第 34 条 · 期限余量](数值规则.lean#L187) · [第 35 条 · 工作日数余量](条文补录001.lean#L982) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 38 条 · 义务](行为规范001.lean#L406) · [39](潍坊市电梯安全条例.lean#L11) · [第 40 条 · 义务](行为规范001.lean#L410) · [第 41 条 · 义务](行为规范001.lean#L414) · [第 42 条 · 义务](行为规范001.lean#L418) · [第 43 条 · 并列行为核对](条文补录2301.lean#L54) · [第 44 条 · 转引和本地补充规定](条文补录10501.lean#L164) · [第 45 条 · 罚款区间](条文补录001.lean#L996) · [第 46 条 · 罚款区间](条文补录001.lean#L1009) · [第 47 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 48 条 · 罚款区间](条文补录001.lean#L1022) · [第 49 条 · 罚款区间](条文补录001.lean#L1037) · [第 50 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 51 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [第 52 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 53 条 · 何时开始施行](条文补录14203.lean#L118) |
| [潍坊市禁用限用剧毒高毒农药条例](原文/潍坊市禁用限用剧毒高毒农药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0) | 42 | [1](潍坊市禁用限用剧毒高毒农药条例.lean#L11) · [2](潍坊市禁用限用剧毒高毒农药条例.lean#L26) · [3](潍坊市禁用限用剧毒高毒农药条例.lean#L41) · [第 4 条 · 村居委员会职责](条文补录701.lean#L79) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L143) · [6](潍坊市禁用限用剧毒高毒农药条例.lean#L57) · [7](潍坊市禁用限用剧毒高毒农药条例.lean#L72) · [第 8 条 · 并列两项任务](条文补录1101.lean#L351) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [11](潍坊市禁用限用剧毒高毒农药条例.lean#L87) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [13](潍坊市禁用限用剧毒高毒农药条例.lean#L102) · [第 14 条 · 条件下的义务与禁止](条文补录601.lean#L261) · [第 15 条 · 义务](行为规范001.lean#L425) · [第 16 条 · 条件义务](条文补录401.lean#L457) · [17](潍坊市禁用限用剧毒高毒农药条例.lean#L119) · [18](潍坊市禁用限用剧毒高毒农药条例.lean#L137) · [第 19 条 · 义务](行为规范001.lean#L429) · [20](潍坊市禁用限用剧毒高毒农药条例.lean#L156) · [第 21 条 · 并列三项任务](条文补录1101.lean#L364) · [第 22 条 · 义务](行为规范001.lean#L433) · [第 23 条 · 规定要求核对](条文补录1401.lean#L195) · [第 24 条 · 并列义务](条文补录401.lean#L470) · [25](潍坊市禁用限用剧毒高毒农药条例.lean#L172) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L337) · [27](潍坊市禁用限用剧毒高毒农药条例.lean#L193) · [28](潍坊市禁用限用剧毒高毒农药条例.lean#L210) · [29](潍坊市禁用限用剧毒高毒农药条例.lean#L225) · [30](潍坊市禁用限用剧毒高毒农药条例.lean#L240) · [第 31 条 · 并列两项任务](条文补录1101.lean#L377) · [第 32 条 · 罚款区间](条文补录001.lean#L1050) · [第 33 条 · 罚款区间](条文补录001.lean#L1064) · [第 34 条 · 罚款区间](条文补录001.lean#L1077) · [第 35 条 · 罚款区间](条文补录001.lean#L1091) · [第 36 条 · 罚款区间](条文补录001.lean#L1104) · [第 37 条 · 罚款区间](条文补录001.lean#L1117) · [第 38 条 · 罚款区间](条文补录001.lean#L1132) · [第 39 条 · 罚款区间](数值规则.lean#L200) · [第 40 条 · 任一情形](条文补录001.lean#L1145) · [第 41 条 · 法律行政法规转致](条文补录1001.lean#L208) · [42](潍坊市禁用限用剧毒高毒农药条例.lean#L255) |
| [潍坊市道路交通安全条例](原文/潍坊市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L82) · [第 3 条 · 并列三项任务](条文补录1101.lean#L390) · [第 4 条 · 直接负责事项](条文补录801.lean#L266) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 8 条 · 主体权利行使](条文补录901.lean#L181) · [第 9 条 · 条件义务](条文补录401.lean#L496) · [第 10 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 11 条 · 义务](行为规范001.lean#L447) · [第 12 条 · 条件许可行为](条文补录901.lean#L194) · [第 13 条 · 及时办理](条文补录1201.lean#L195) · [14](潍坊市道路交通安全条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L451) · [第 16 条 · 规定要求核对](条文补录1401.lean#L221) · [第 17 条 · 周期办理](条文补录1201.lean#L208) · [第 18 条 · 条件义务](条文补录401.lean#L509) · [第 19 条 · 分句条件禁止](条文补录601.lean#L287) · [第 20 条 · 义务](行为规范001.lean#L455) · [第 21 条 · 并列行为核对](条文补录2301.lean#L68) · [第 22 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 23 条 · 分句条件义务](条文补录601.lean#L300) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 25 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 26 条 · 会同办理](条文补录1201.lean#L221) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L321) · [28](潍坊市道路交通安全条例.lean#L34) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 31 条 · 数量上限](条文补录101.lean#L265) · [第 32 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 33 条 · 条件义务](条文补录401.lean#L522) · [第 34 条 · 义务](行为规范001.lean#L459) · [第 35 条 · 前件和对应事项之事后办理](条文补录19501.lean#L44) · [第 36 条 · 逐项履行和适用性核对](条文补录7901.lean#L45) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 38 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 39 条 · 逐项履行和适用性核对](条文补录7901.lean#L66) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 41 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 42 条 · 义务限定核对·行为方式](条文补录14806.lean#L12) · [第 43 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 44 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 45 条 · 阶段义务](条文补录501.lean#L249) · [第 46 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 47 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 48 条 · 未满周岁](条文补录101.lean#L276) · [第 49 条 · 分项义务](条文补录301.lean#L722) · [第 50 条 · 条件下的义务与禁止](条文补录601.lean#L326) · [第 51 条 · 制定编制主体](条文补录2201.lean#L168) · [第 52 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 53 条 · 阶段义务](条文补录501.lean#L262) · [第 54 条 · 并列两项任务](条文补录1101.lean#L403) · [第 55 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 56 条 · 义务与禁止](条文补录601.lean#L339) · [第 57 条 · 分句条件义务](条文补录601.lean#L352) · [第 58 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 59 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 60 条 · 罚款区间](数值规则.lean#L226) · [第 61 条 · 罚款区间](条文补录001.lean#L1206) · [第 62 条 · 罚款区间](条文补录001.lean#L1220) · [第 63 条 · 罚款区间](条文补录001.lean#L1233) · [第 64 条 · 罚款区间](条文补录001.lean#L1246) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L234) · [66](潍坊市道路交通安全条例.lean#L54) · [第 67 条 · 何时开始施行](条文补录001.lean#L1260) |
| [潍坊市防汛抗旱规定](原文/潍坊市防汛抗旱规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073327ca4efd) | 10 | [1](潍坊市防汛抗旱规定.lean#L11) · [第 2 条 · 并列两项任务](条文补录1101.lean#L416) · [第 3 条 · 阶段义务](条文补录501.lean#L275) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 5 条 · 义务](行为规范001.lean#L466) · [第 6 条 · 条件义务](条文补录401.lean#L535) · [第 7 条 · 并列义务](条文补录401.lean#L548) · [8](潍坊市防汛抗旱规定.lean#L27) · [第 9 条 · 阶段义务](条文补录501.lean#L288) · [第 10 条 · 何时开始施行](条文补录001.lean#L1273) |
| [潍坊市青州古城保护条例](原文/潍坊市青州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707622e0630140) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [3](潍坊市青州古城保护条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L234) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 分项义务](条文补录301.lean#L745) · [第 7 条 · 义务](行为规范001.lean#L473) · [第 8 条 · 义务](行为规范001.lean#L477) · [第 9 条 · 阶段义务](条文补录501.lean#L301) · [第 10 条 · 期限余量](数值规则.lean#L239) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 12 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 13 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 14 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 15 条 · 协调关系核对](条文补录2701.lean#L103) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L54) · [17](潍坊市青州古城保护条例.lean#L27) · [第 18 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 19 条 · 阶段义务](条文补录501.lean#L314) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 24 条 · 制定编制主体](条文补录2201.lean#L181) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L215) · [第 26 条 · 禁止行为](条文补录001.lean#L1286) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 30 条 · 按项核对政策支持](条文补录9301.lean#L131) · [第 31 条 · 义务](行为规范001.lean#L481) · [第 32 条 · 责任转致核对](条文补录3301.lean#L110) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 34 条 · 罚款区间](条文补录001.lean#L1305) · [第 35 条 · 罚款上限](条文补录101.lean#L290) · [第 36 条 · 任一情形](条文补录001.lean#L1318) · [第 37 条 · 罚款区间](条文补录001.lean#L1333) · [第 38 条 · 任一情形](条文补录001.lean#L1348) · [第 39 条 · 罚款区间](条文补录001.lean#L1364) · [第 40 条 · 罚款区间](条文补录001.lean#L1377) · [第 41 条 · 何时开始施行](条文补录14203.lean#L146) |
| [潍坊市会展业促进条例](原文/潍坊市会展业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L56) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L73) · [第 6 条 · 并列三项任务](条文补录1101.lean#L78) · [第 7 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L77) · [第 9 条 · 义务](行为规范001.lean#L81) · [第 10 条 · 制定编制主体](条文补录2201.lean#L38) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L85) · [第 13 条 · 义务](行为规范001.lean#L89) · [第 14 条 · 义务](行为规范001.lean#L93) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 17 条 · 义务](行为规范001.lean#L97) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 20 条 · 分句条件义务](条文补录601.lean#L53) · [第 21 条 · 义务](行为规范001.lean#L101) · [第 22 条 · 义务](行为规范001.lean#L105) · [第 23 条 · 条件义务](条文补录401.lean#L67) · [第 24 条 · 分句条件禁止](条文补录601.lean#L66) · [第 25 条 · 义务](行为规范001.lean#L109) · [第 26 条 · 周期办理](条文补录1201.lean#L26) · [第 27 条 · 义务与禁止](条文补录601.lean#L79) · [第 28 条 · 禁止行为](条文补录001.lean#L72) · [第 29 条 · 义务](行为规范001.lean#L113) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 33 条 · 阶段义务](条文补录501.lean#L15) · [第 34 条 · 义务](行为规范001.lean#L117) · [第 35 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 36 条 · 义务](行为规范001.lean#L121) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 38 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 39 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 40 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 41 条 · 义务](行为规范001.lean#L125) · [第 42 条 · 何时开始施行](条文补录001.lean#L90) |
| [潍坊市供热条例](原文/潍坊市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794) | 46 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L72) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 层级职责核对](条文补录4701.lean#L28) · [第 5 条 · 制定文件](条文补录1601.lean#L64) · [第 6 条 · 层级履行核对](条文补录4701.lean#L43) · [第 7 条 · 分句条件义务](条文补录601.lean#L92) · [第 8 条 · 义务](行为规范001.lean#L132) · [第 9 条 · 期限余量](数值规则.lean#L25) · [第 10 条 · 办理管理主体](条文补录2201.lean#L51) · [第 11 条 · 条件义务](条文补录401.lean#L80) · [第 12 条 · 阶段义务](条文补录501.lean#L28) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 14 条 · 义务](行为规范001.lean#L136) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 16 条 · 制定编制主体](条文补录2201.lean#L64) · [第 17 条 · 分句条件义务](条文补录601.lean#L105) · [第 18 条 · 条件义务](条文补录401.lean#L93) · [第 19 条 · 列举条件择一核对](条文补录4201.lean#L25) · [第 20 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 21 条 · 义务](行为规范001.lean#L140) · [第 22 条 · 义务](行为规范001.lean#L144) · [第 23 条 · 提前量](条文补录101.lean#L25) · [第 24 条 · 义务](行为规范001.lean#L148) · [第 25 条 · 日数余量](条文补录001.lean#L103) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 27 条 · 组织活动](条文补录1701.lean#L12) · [第 28 条 · 条件义务](条文补录401.lean#L106) · [第 29 条 · 禁止行为](条文补录001.lean#L117) · [第 30 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 31 条 · 分句条件义务](条文补录601.lean#L118) · [第 32 条 · 条件义务](条文补录401.lean#L119) · [第 33 条 · 义务](行为规范001.lean#L152) · [第 34 条 · 日数余量](条文补录001.lean#L135) · [第 35 条 · 条件义务](条文补录401.lean#L132) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 37 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 38 条 · 另有约定援引核对](条文补录8001.lean#L11) · [第 39 条 · 责任转致核对](条文补录3301.lean#L12) · [第 40 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 41 条 · 罚款区间](条文补录001.lean#L150) · [第 42 条 · 罚款区间](条文补录001.lean#L166) · [第 43 条 · 罚款区间](条文补录001.lean#L179) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 46 条 · 何时开始施行](条文补录001.lean#L192) |
| [潍坊市出租汽车经营服务管理若干规定](原文/潍坊市出租汽车经营服务管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c453e8dd14ff) | 10 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L159) · [第 4 条 · 全部条件](条文补录001.lean#L205) · [第 5 条 · 义务](行为规范001.lean#L163) · [第 6 条 · 分句条件义务](条文补录601.lean#L131) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 10 条 · 何时开始施行](条文补录14203.lean#L14) |
| [潍坊市古树后备资源保护规定](原文/潍坊市古树后备资源保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 3 条 · 排除适用与事项核对](条文补录8501.lean#L53) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 制度运行与推行核对](条文补录14805.lean#L11) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 8 条 · 禁止行为](条文补录001.lean#L382) · [第 9 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 10 条 · 列举情形之一](条文补录301.lean#L126) · [第 11 条 · 并列五项任务](条文补录1101.lean#L117) · [第 12 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 13 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 15 条 · 何时开始施行](条文补录001.lean#L399) |
| [潍坊市大气污染防治条例](原文/潍坊市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L148) · [第 3 条 · 层级履行核对](条文补录4701.lean#L73) · [第 4 条 · 职责分工事项](条文补录801.lean#L56) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 6 条 · 列举情形之一](条文补录301.lean#L164) · [第 7 条 · 条件义务](条文补录401.lean#L236) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 10 条 · 提前量](条文补录101.lean#L100) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 12 条 · 前件合读与禁止行为](条文补录15301.lean#L137) · [第 13 条 · 阶段义务](条文补录501.lean#L80) · [第 14 条 · 阶段禁止](条文补录501.lean#L93) · [第 15 条 · 制定文件](条文补录1601.lean#L90) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 17 条 · 制定文件](条文补录1601.lean#L103) · [第 18 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 19 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 20 条 · 直接负责事项](条文补录801.lean#L71) · [第 21 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L227) · [第 23 条 · 责任转致核对](条文补录3301.lean#L54) · [第 24 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 25 条 · 任一情形](条文补录001.lean#L495) · [第 26 条 · 罚款区间](数值规则.lean#L65) · [第 27 条 · 罚款区间](条文补录001.lean#L510) · [第 28 条 · 何时开始施行](条文补录14203.lean#L48) |
| [潍坊市居家和社区养老服务条例](原文/潍坊市居家和社区养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L183) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L234) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 7 条 · 清单义务适用](条文补录2001.lean#L27) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 12 条 · 层级履行核对](条文补录4701.lean#L88) · [第 13 条 · 依规办理核对](条文补录3801.lean#L26) · [第 14 条 · 条件义务](条文补录401.lean#L249) · [第 15 条 · 分句条件义务](条文补录601.lean#L157) · [第 16 条 · 层级履行核对](条文补录4701.lean#L103) · [第 17 条 · 条件许可行为](条文补录901.lean#L90) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 20 条 · 并列三项任务](条文补录1101.lean#L130) · [第 21 条 · 并列主体的禁止行为](条文补录13101.lean#L11) · [第 22 条 · 层级履行核对](条文补录4701.lean#L118) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 24 条 · 并列两项任务](条文补录1101.lean#L143) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 27 条 · 鼓励事项](条文补录1501.lean#L54) · [第 28 条 · 鼓励事项](条文补录1501.lean#L68) · [第 29 条 · 鼓励事项](条文补录1501.lean#L82) · [第 30 条 · 鼓励事项](条文补录1501.lean#L96) · [第 31 条 · 并列两项任务](条文补录1101.lean#L156) · [第 32 条 · 并列两项任务](条文补录1101.lean#L169) · [第 33 条 · 义务](行为规范001.lean#L238) · [第 34 条 · 义务](行为规范001.lean#L242) · [第 35 条 · 政策表述与资格](条文补录1901.lean#L153) · [第 36 条 · 并列两项任务](条文补录1101.lean#L182) · [第 37 条 · 支持职责核对](条文补录2801.lean#L65) · [第 38 条 · 支持事项](条文补录1501.lean#L110) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 40 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 41 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 42 条 · 罚款区间](数值规则.lean#L78) · [第 43 条 · 何时开始施行](条文补录001.lean#L523) |
| [潍坊市志愿服务规定](原文/潍坊市志愿服务规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018e072919484aa6) | 10 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 并列义务](条文补录401.lean#L262) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 村居委员会职责](条文补录701.lean#L27) · [第 5 条 · 并列两项任务](条文补录1101.lean#L195) · [第 6 条 · 鼓励事项](条文补录1501.lean#L124) · [第 7 条 · 鼓励事项](条文补录1501.lean#L138) · [第 8 条 · 禁止行为](条文补录001.lean#L536) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 10 条 · 何时开始施行](条文补录001.lean#L554) |
| [潍坊市文物保护条例](原文/潍坊市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761ff29a0117) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L436) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 6 条 · 层级履行核对](条文补录4701.lean#L133) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 8 条 · 制定编制主体](条文补录2201.lean#L103) · [第 9 条 · 办理管理主体](条文补录2201.lean#L116) · [第 10 条 · 义务](行为规范001.lean#L287) · [第 11 条 · 层级履行核对](条文补录4701.lean#L148) · [第 12 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 13 条 · 禁止行为](条文补录001.lean#L580) · [第 14 条 · 层级履行核对](条文补录4701.lean#L163) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 17 条 · 条件许可行为](条文补录901.lean#L103) · [第 18 条 · 条件义务](条文补录401.lean#L275) · [第 19 条 · 层级履行核对](条文补录4701.lean#L178) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 21 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 22 条 · 工作日数余量](条文补录001.lean#L597) · [第 23 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 24 条 · 及时办理](条文补录1201.lean#L104) · [第 25 条 · 办理程度核对](条文补录2501.lean#L39) · [第 26 条 · 义务](行为规范001.lean#L291) · [第 27 条 · 前件与履行记录](条文补录10701.lean#L66) · [第 28 条 · 义务](行为规范001.lean#L295) · [第 29 条 · 并列两项任务](条文补录1101.lean#L208) · [第 30 条 · 义务](行为规范001.lean#L299) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 32 条 · 日数余量](条文补录001.lean#L610) · [第 33 条 · 转引和本地补充规定](条文补录10501.lean#L69) · [第 34 条 · 罚款上限](条文补录101.lean#L132) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 36 条 · 罚款区间](数值规则.lean#L120) · [第 37 条 · 罚款区间](条文补录001.lean#L624) · [第 38 条 · 罚款上限](条文补录101.lean#L143) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 40 条 · 何时开始施行](条文补录14203.lean#L76) |
| [潍坊市海洋牧场管理条例](原文/潍坊市海洋牧场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023dfc8f36839) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L306) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L64) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 10 条 · 条件义务](条文补录401.lean#L288) · [第 11 条 · 阶段义务](条文补录501.lean#L119) · [第 12 条 · 条件义务](条文补录401.lean#L301) · [第 13 条 · 并列两项任务](条文补录1101.lean#L247) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 15 条 · 加强工作](条文补录1701.lean#L64) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 18 条 · 办理程度核对](条文补录2501.lean#L65) · [第 19 条 · 标准规范核对](条文补录1401.lean#L104) · [第 20 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 21 条 · 政策表述与资格](条文补录1901.lean#L223) · [第 22 条 · 条件义务](条文补录401.lean#L314) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 24 条 · 义务](行为规范001.lean#L310) · [第 25 条 · 义务](行为规范001.lean#L314) · [第 26 条 · 规定要求核对](条文补录1401.lean#L117) · [第 27 条 · 并列两项任务](条文补录1101.lean#L260) · [第 28 条 · 并列义务](条文补录401.lean#L327) · [第 29 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 30 条 · 罚款区间](数值规则.lean#L133) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 32 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 33 条 · 何时开始施行](条文补录14203.lean#L104) |
| [潍坊市海绵城市建设条例](原文/潍坊市海绵城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L468) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 并列三项任务](条文补录1101.lean#L273) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 10 条 · 清单义务适用](条文补录2001.lean#L41) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 12 条 · 并列原则核对](条文补录1401.lean#L130) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 15 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 16 条 · 并列三项任务](条文补录1101.lean#L286) · [第 17 条 · 阶段义务](条文补录501.lean#L132) · [第 18 条 · 义务](行为规范001.lean#L321) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 20 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 22 条 · 禁止](行为规范001.lean#L325) · [第 23 条 · 义务](行为规范001.lean#L329) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 25 条 · 义务](行为规范001.lean#L333) · [第 26 条 · 逐项权利核对](条文补录4301.lean#L60) · [第 27 条 · 事项及完整规范内容核对·行使权利](条文补录15201.lean#L11) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 29 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 30 条 · 何时开始施行](条文补录001.lean#L637) |
| [潍坊市燃气管理规定](原文/潍坊市燃气管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a103c6894272a) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 4 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 5 条 · 条件义务](条文补录401.lean#L379) · [第 6 条 · 日数余量](条文补录001.lean#L720) · [第 7 条 · 工作日数余量](条文补录001.lean#L735) · [第 8 条 · 立即办理](条文补录1201.lean#L143) · [第 9 条 · 义务](行为规范001.lean#L340) · [第 10 条 · 义务](行为规范001.lean#L344) · [第 11 条 · 义务](行为规范001.lean#L348) · [第 12 条 · 义务](行为规范001.lean#L352) · [第 13 条 · 禁止](行为规范001.lean#L356) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 16 条 · 罚款区间](数值规则.lean#L159) · [第 17 条 · 有外部责任规定时转引](条文补录10501.lean#L126) · [第 18 条 · 何时开始施行](条文补录001.lean#L748) |
| [潍坊市红色文化资源保护条例](原文/潍坊市红色文化资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L680) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 职责分工事项](条文补录801.lean#L236) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 7 条 · 主体权利行使](条文补录901.lean#L168) · [第 8 条 · 同一义务下的连续要求记录](条文补录14802.lean#L11) · [第 9 条 · 鼓励事项](条文补录1501.lean#L222) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 11 条 · 并列主体的禁止行为](条文补录15001.lean#L11) · [第 12 条 · 并列义务](条文补录401.lean#L483) · [第 13 条 · 办理程度核对](条文补录2501.lean#L91) · [第 14 条 · 许可条件与依据](条文补录2101.lean#L90) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 16 条 · 鼓励事项](条文补录1501.lean#L236) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 18 条 · 分项义务](条文补录301.lean#L702) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 20 条 · 并列原则核对](条文补录1401.lean#L208) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 22 条 · 义务](行为规范001.lean#L440) · [第 23 条 · 直接负责事项](条文补录801.lean#L251) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 25 条 · 组织职责核对](条文补录2801.lean#L169) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 27 条 · 免费办理](条文补录1201.lean#L182) · [第 28 条 · 阶段义务](条文补录501.lean#L236) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 30 条 · 层级履行核对](条文补录4701.lean#L208) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 32 条 · 罚款区间](数值规则.lean#L213) · [第 33 条 · 条件或办理时点对应的完整前件与应办分支](条文补录17401.lean#L11) · [第 34 条 · 罚款区间](条文补录001.lean#L1164) · [第 35 条 · 罚款区间](条文补录001.lean#L1177) · [第 36 条 · 罚款区间](条文补录001.lean#L1193) · [第 37 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L47) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 39 条 · 何时开始施行](条文补录14203.lean#L132) |
| [潍坊市风筝文化产业促进条例](原文/潍坊市风筝文化产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L769) · [第 3 条 · 直接负责事项](条文补录801.lean#L296) · [第 4 条 · 义务](行为规范001.lean#L488) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 6 条 · 并列三项任务](条文补录1101.lean#L429) · [第 7 条 · 政策表述与方式](条文补录1901.lean#L391) · [第 8 条 · 并列四项任务](条文补录1101.lean#L442) · [第 9 条 · 层级履行核对](条文补录4701.lean#L223) · [第 10 条 · 办理程度核对](条文补录2501.lean#L117) · [第 11 条 · 并列两项任务](条文补录1101.lean#L455) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 13 条 · 层级履行核对](条文补录4701.lean#L238) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 16 条 · 鼓励事项](条文补录1501.lean#L264) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 18 条 · 义务](行为规范001.lean#L492) · [第 19 条 · 并列两项任务](条文补录1101.lean#L468) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 22 条 · 加强工作](条文补录1701.lean#L90) · [第 23 条 · 并列两项任务](条文补录1101.lean#L481) · [第 24 条 · 并列三项任务](条文补录1101.lean#L494) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 26 条 · 并列四项任务](条文补录1101.lean#L507) · [第 27 条 · 两项措施逐项核对](条文补录10401.lean#L69) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 29 条 · 有外部责任规定时转引](条文补录10501.lean#L183) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 32 条 · 何时开始施行](条文补录001.lean#L1392) |
