# 丽江市地方性法规

[返回云南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 9 件**　共归档 9 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 315 / 315 个可计条号，其中 307 条涉及具体规则，另有 8 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [丽江市乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72)

索引公布日 2021-11-25，施行日 2022-01-01。

> 第三条　乡村清洁遵循政府主导、基层自治，社会参与、多元投入，因地制宜、统筹推进的原则。

[第 3 条 · 乡村清洁原则 · 查看 Lean 形式化](丽江市乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村清洁原则。各项条件共同构成核验标准。 -/
def villageCleaningPrinciples (governmentLead localAutonomy socialParticipation diverseFunding localAdaptation coordination : Bool) : Bool :=
  governmentLead && localAutonomy && socialParticipation && diverseFunding && localAdaptation && coordination

theorem villageCleaningPrinciples_requires_all (governmentLead localAutonomy socialParticipation diverseFunding localAdaptation : Bool) :
    villageCleaningPrinciples governmentLead localAutonomy socialParticipation diverseFunding localAdaptation false = false := by
  simp [villageCleaningPrinciples]

example : villageCleaningPrinciples true true true true true true = true := by decide
example : villageCleaningPrinciples true true true true true false = false := by decide
```

</details>

### [丽江市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da)

索引公布日 2025-03-31，施行日 2025-03-31。

> 第七条　市人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究地方性法规案的职权。

[第 7 条 · 有关委员会的职权 · 查看 Lean 形式化](丽江市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关委员会的职权。两类委员会依法行使审议和研究职权。 -/
inductive ReviewCommittee where
  | specialCommittee | standingWorkCommittee | other

def committeeMayStudy (body : ReviewCommittee) (lawful : Bool) : Bool :=
  match body with
  | .specialCommittee | .standingWorkCommittee => lawful
  | .other => false

theorem committee_requires_legal_basis (body : ReviewCommittee) :
    committeeMayStudy body false = false := by cases body <;> rfl

example : committeeMayStudy .specialCommittee true = true := by decide
example : committeeMayStudy .other true = false := by decide
```

</details>

> 第八条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的地方性法规项目，一般不列入常务委员会会议议程。

[第 8 条 · 立法统筹和议程 · 查看 Lean 形式化](丽江市人民代表大会及其常务委员会立法条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法统筹和议程。未列年度计划的项目一般不列入议程，以标记表示事实上的例外。 -/
def ordinaryAgendaEligibility (annualPlan exceptional : Bool) : Bool :=
  annualPlan || exceptional

theorem unscheduled_default_excluded :
    ordinaryAgendaEligibility false false = false := by decide

example : ordinaryAgendaEligibility true false = true := by decide
example : ordinaryAgendaEligibility false false = false := by decide
```

</details>

> 第三十四条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会工作机构整理后，形成简报，发送常务委员会会议并分送法制委员会、法制工作委员会及其他有关委员会。

[第 34 条 · 分组审议意见简报 · 查看 Lean 形式化](丽江市人民代表大会及其常务委员会立法条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分组审议意见简报。分别检查工作人员记录质量、常委会工作机构整理与各收件方发送。 -/
def briefComplete (completeRecord accurateRecord organizedByWorkBody sentToSession
    sentToLegalCommittee sentToLegalWorkCommittee sentToOtherRelevant : Bool) : Bool :=
  completeRecord && accurateRecord && organizedByWorkBody && sentToSession &&
    sentToLegalCommittee && sentToLegalWorkCommittee && sentToOtherRelevant

theorem brief_requires_legal_work_committee (a b c d e g : Bool) :
    briefComplete a b c d e false g = false := by simp [briefComplete]

example : briefComplete true true true true true true true = true := by decide
example : briefComplete true false true true true true true = false := by decide
```

</details>

> 第四十五条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。

[第 45 条 · 第三次及后续审议 · 查看 Lean 形式化](丽江市人民代表大会及其常务委员会立法条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三次及后续审议。审次至少为三时，须由法制委员会报告修改情况并由分组会议审议修改稿。 -/
def laterReviewProtocol (round : Nat) (legalCommitteeReport groupReview : Bool) : Bool :=
  !(decide (3 ≤ round)) || (legalCommitteeReport && groupReview)

theorem third_review_requires_groups (reported : Bool) :
    laterReviewProtocol 3 reported false = false := by simp [laterReviewProtocol]

example : laterReviewProtocol 4 true true = true := by decide
example : laterReviewProtocol 4 false true = false := by decide
```

</details>

> 第四十八条　报请批准的地方性法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由市人民代表大会或者常务委员会审议通过后，重新报请批准。

[第 48 条 · 省人大常委会退回修改后的重新报批 · 查看 Lean 形式化](丽江市人民代表大会及其常务委员会立法条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省人大常委会退回修改后的重新报批。退回修改后的拟重新报批程序核验修改、报告、主任会议决定及市级审议通过。 -/
def returnedRegulationReady (legalOrRelevantCommittee revisedToProvincialComments report
    directorsDecision approvedByCongress approvedByStanding : Bool) : Bool :=
  legalOrRelevantCommittee && revisedToProvincialComments && report && directorsDecision &&
    (approvedByCongress || approvedByStanding)

theorem resubmission_requires_local_approval (a b c d : Bool) :
    returnedRegulationReady a b c d false false = false := by simp [returnedRegulationReady]

example : returnedRegulationReady true true true true true false = true := by decide
example : returnedRegulationReady true true true false false true = false := by decide
```

</details>

> 第五十二条　市人民代表大会及其常务委员会制定的地方性法规的解释权属于常务委员会。常务委员会对地方性法规的解释同地方性法规具有同等效力。

[第 52 条 · 地方性法规解释 · 查看 Lean 形式化](丽江市人民代表大会及其常务委员会立法条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规解释。对市人大及其常委会制定的法规，由常委会解释，解释具有同等效力。 -/
inductive MunicipalInterpreter where
  | standingCommittee | congress | other

def interpretationEqualForce (cityEnacted : Bool) (issuer : MunicipalInterpreter) : Bool :=
  match issuer with
  | .standingCommittee => cityEnacted
  | _ => false

theorem standing_interpretation_has_equal_force :
    interpretationEqualForce true .standingCommittee = true := by decide

example : interpretationEqualForce true .standingCommittee = true := by decide
example : interpretationEqualForce true .congress = false := by decide
```

</details>

> 第五十九条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施。

[第 59 条 · 区域协同立法 · 查看 Lean 形式化](丽江市人民代表大会及其常务委员会立法条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协同立法。协调发展需要下，可与有关设区的市或自治州开展协同立法，并在市辖区或有关区域实施。 -/
inductive RegionalPartner where
  | districtCity | autonomousPrefecture | other

def regionalLegislationPermitted (coordinationNeeded relatedDelegation : Bool)
    (partner : RegionalPartner) (inCityOrRelevantRegion : Bool) : Bool :=
  let eligiblePartner := match partner with
    | .districtCity | .autonomousPrefecture => true
    | .other => false
  coordinationNeeded && relatedDelegation && eligiblePartner && inCityOrRelevantRegion

theorem regional_legislation_requires_need (related area : Bool) (partner : RegionalPartner) :
    regionalLegislationPermitted false related partner area = false := by
  simp [regionalLegislationPermitted]

example : regionalLegislationPermitted true true .autonomousPrefecture true = true := by decide
example : regionalLegislationPermitted true true .districtCity false = false := by decide
```

</details>

> 第六十三条　本条例自公布之日起施行。

[第 63 条 · 何时开始施行 · 查看 Lean 形式化](丽江市人民代表大会及其常务委员会立法条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。按索引公布日建模，将日期写成年月日整数。 -/
def legislationOrdinanceCommenced (yyyymmdd : Nat) : Bool :=
  decide (20250331 ≤ yyyymmdd)

theorem publication_date_boundary :
    legislationOrdinanceCommenced 20250331 = true ∧
      legislationOrdinanceCommenced 20250330 = false := by decide

example : legislationOrdinanceCommenced 20250331 = true := by decide
example : legislationOrdinanceCommenced 20250330 = false := by decide
```

</details>

### [丽江市城市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411)

索引公布日 2023-12-01，施行日 2024-03-01。

> 第三条　本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
> 工业固体废物、建筑垃圾、农业固体废物、危险废物等固体废物的管理，按照相关法律、法规和规定执行。

[第 3 条 · 生活垃圾定义 · 查看 Lean 形式化](丽江市城市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾定义。固体废物按生活活动、生活服务或依法视同归类，列举的专门管理废物适用相应规定。 -/
def municipalWaste (solid household dailyService legallyDeemed : Bool) : Bool :=
  solid && (household || dailyService || legallyDeemed)

def separateWasteRules (industrial construction agricultural hazardous : Bool) : Bool :=
  industrial || construction || agricultural || hazardous

theorem deemed_waste_qualifies (household dailyService : Bool) :
    municipalWaste true household dailyService true = true := by
  simp [municipalWaste]

example : municipalWaste true false true false = true := by decide
example : municipalWaste false true true true = false := by decide
example : separateWasteRules false true false false = true := by decide
example : separateWasteRules false false false false = false := by decide
```

</details>

> 第四十三条　本条例下列用语的含义：
> （一）可回收物，是指适宜回收、可循环利用的生活废弃物。主要包括废纸类、废塑料、废金属、废包装物、废旧纺织物、废弃电器电子产品、废玻璃、废纸塑铝复合包装等。
> （二）厨余垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾。家庭厨余垃圾是指居民家庭日常生活过程中产生的菜帮、菜叶、瓜果皮壳、剩菜剩饭、废弃食物等易腐性垃圾；餐厨垃圾是指相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中，产生的食物残渣、食品加工废料和废弃食用油脂等；其他厨余垃圾是指农贸市场、农产品批发市场产生的蔬菜瓜果垃圾、腐肉、肉碎骨、水产品、畜禽内脏等。
> （三）有害垃圾，是指对人体健康和自然环境造成直接或者潜在危害的生活废弃物。主要包括废电池（镉镍电池、氧化汞电池、铅蓄电池等），废荧光灯管（日光灯管、节能灯等），废温度计，废血压计，废药品及其包装物，废油漆、溶剂及其包装物，废杀虫剂、消毒剂及其包装物，废胶片及废相纸等。
> （四）其他垃圾，是指除可回收物、厨余垃圾和有害垃圾以外的生活垃圾。
> （五）大件垃圾，是指日常生活中产生的重量超过5千克或者体积大于0.2立方米或者长度超过1米，且整体性强而需要拆解后再利用或者处理的废旧家具等废弃物及各类废家用电器、电子产品等。

[第 43 条 · 生活垃圾分类及大件垃圾 · 查看 Lean 形式化](丽江市城市生活垃圾分类管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类及大件垃圾。依生活废弃物性质和厨余产生场景分类；大件垃圾按整体性、拆解需要和三项任一超限认定。 -/
inductive KitchenOrigin where
  | householdDaily | foodProcessing | mealService | institutionalCatering | market | other
  deriving DecidableEq

inductive KitchenType where
  | household | catering | market
  deriving DecidableEq

def kitchenType (foodDiscard : Bool) (origin : KitchenOrigin) : Option KitchenType :=
  if foodDiscard then
    match origin with
    | .householdDaily => some .household
    | .foodProcessing | .mealService | .institutionalCatering => some .catering
    | .market => some .market
    | .other => none
  else none

def recyclableWaste (municipal suitableForRecovery reusable : Bool) : Bool :=
  municipal && suitableForRecovery && reusable

def harmfulWaste (municipal directHarm potentialHarm : Bool) : Bool :=
  municipal && (directHarm || potentialHarm)

def otherWaste (municipal recyclable kitchen harmful : Bool) : Bool :=
  municipal && !(recyclable || kitchen || harmful)

def bulkyWaste (daily cohesive needsDismantling : Bool)
    (grams cubicCentimeters millimeters : Nat) : Bool :=
  daily && cohesive && needsDismantling &&
    decide (5000 < grams ∨ 200000 < cubicCentimeters ∨ 1000 < millimeters)

theorem bulky_excludes_exact_thresholds :
    bulkyWaste true true true 5000 200000 1000 = false := by decide

example : bulkyWaste true true true 5000 200000 1001 = true := by decide
example : bulkyWaste true true false 5001 200000 1001 = false := by decide
example : kitchenType true .institutionalCatering = some .catering := by decide
example : kitchenType false .market = none := by decide
example : otherWaste true false false false = true := by decide
example : otherWaste true false true false = false := by decide
```

</details>

### [丽江市城市管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea)

索引公布日 2017-04-17，施行日 2017-05-01。

> 第三条　城市管理坚持以人为本、统一领导、分级负责、属地管理、公众参与、社会监督的原则。

[第 3 条 · 城市管理原则 · 查看 Lean 形式化](丽江市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市管理原则。各项条件共同构成核验标准。 -/
def cityManagementPrinciples (peopleCentered unifiedLeadership tieredResponsibility territorialManagement publicParticipation socialOversight : Bool) : Bool :=
  peopleCentered && unifiedLeadership && tieredResponsibility && territorialManagement && publicParticipation && socialOversight

theorem cityManagementPrinciples_requires_all (peopleCentered unifiedLeadership tieredResponsibility territorialManagement publicParticipation : Bool) :
    cityManagementPrinciples peopleCentered unifiedLeadership tieredResponsibility territorialManagement publicParticipation false = false := by
  simp [cityManagementPrinciples]

example : cityManagementPrinciples true true true true true true = true := by decide
example : cityManagementPrinciples true true true true true false = false := by decide
```

</details>

### [丽江市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5)

索引公布日 2020-08-05，施行日 2020-09-01。

> 第十五条　鼓励和支持公民无偿献血，自愿捐献造血干细胞、人体器官（组织），依法保障捐献者本人及其配偶和直系亲属的合法权益。

[第 15 条 · 捐献者及家属的合法权益保障对象 · 查看 Lean 形式化](丽江市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献者及家属的合法权益保障对象。依法保障捐献者本人、配偶和直系亲属的合法权益。 -/
inductive BeneficiaryRelation where
  | donor | spouse | directRelative | other
  deriving DecidableEq

def hasArticleRightsProtection : BeneficiaryRelation → Bool
  | .donor | .spouse | .directRelative => true
  | .other => false

theorem spouseAndDirectRelativeAreCovered :
    hasArticleRightsProtection .spouse = true ∧
    hasArticleRightsProtection .directRelative = true := by decide

example : hasArticleRightsProtection .donor = true := by decide
example : hasArticleRightsProtection .other = false := by decide
```

</details>

> 第二十三条　机场、车站、码头、政务大厅、医疗机构、大型商场、娱乐场所、旅游景区等公共场所应当按照规定配备母婴室，配套建设公共厕所，设置无障碍厕位等便利设施，确保正常开放、整洁卫生。

[第 23 条 · 公共场所便利设施与开放卫生要求 · 查看 Lean 形式化](丽江市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所便利设施与开放卫生要求。适用公共场所按照规定提供母婴室、公厕、无障碍厕位等便利设施，并确保正常开放和整洁卫生。 -/
def publicFacilityDutyMet (coveredVenue motherAndBabyRoom publicToilet
    accessibleToilet otherRequiredFacilities normallyOpen clean : Bool) : Bool :=
  !coveredVenue || (motherAndBabyRoom && publicToilet && accessibleToilet &&
    otherRequiredFacilities && normallyOpen && clean)

theorem facilityPresenceDoesNotSatisfyOpeningDuty (clean : Bool) :
    publicFacilityDutyMet true true true true true false clean = false := by
  simp [publicFacilityDutyMet]

example : publicFacilityDutyMet true true true true true true true = true := by decide
example : publicFacilityDutyMet true true true false true true true = false := by decide
```

</details>

> 第三十二条　单位和个人有权对不文明行为进行劝阻、举报和投诉，对文明行为促进工作提出意见和建议，对不履行文明行为促进工作职责的情况予以反映。

[第 32 条 · 单位和个人参与文明行为促进的权利 · 查看 Lean 形式化](丽江市文明行为促进条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位和个人参与文明行为促进的权利。单位和个人可以劝阻、举报和投诉不文明行为，提出有关工作意见和建议，并反映未履职情况。 -/
inductive CivilParticipant where
  | organization | individual

inductive CivilAction where
  | dissuade | reportMisconduct | complain | giveOpinion | offerSuggestion
  | raiseFailureToPerform
  deriving DecidableEq

inductive CivilIssue where
  | uncivilConduct | civilityPromotionWork | failureToPerformDuty

def civilParticipationAllowed (_ : CivilParticipant) (issue : CivilIssue)
    (action : CivilAction) : Bool :=
  match issue with
  | .uncivilConduct => decide (action = .dissuade ∨ action = .reportMisconduct ∨ action = .complain)
  | .civilityPromotionWork => decide (action = .giveOpinion ∨ action = .offerSuggestion)
  | .failureToPerformDuty => decide (action = .raiseFailureToPerform)

theorem bothActorsMayRaiseFailureToPerform (actor : CivilParticipant) :
    civilParticipationAllowed actor .failureToPerformDuty .raiseFailureToPerform = true := by
  cases actor <;> decide

example : civilParticipationAllowed .organization .uncivilConduct .complain = true := by decide
example : civilParticipationAllowed .individual .uncivilConduct .offerSuggestion = false := by decide
```

</details>

### [丽江市旅游条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3)

2021年12月28日通过，2022年1月17日云南省人大常委会批准，2022年1月25日公布。

> 第二十四条
> 旅行社组织、接待旅游者，不得指定具体购物场所。经双方协商一致或者旅游者要求，且不影响其他旅游者行程安排的，可以安排旅游者自愿购物。

[第 24 条 · 全文 · 查看 Lean 形式化](丽江市旅游条例.lean#L14)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def compliesWithVenueRule (designatesSpecificVenue : Bool) : Prop :=
  designatesSpecificVenue = false

def mayArrangeVoluntaryShopping (agreed requested affectsOtherItineraries : Bool) : Prop :=
  (agreed = true ∨ requested = true) ∧ affectsOtherItineraries = false

theorem itinerary_impact_precludes_voluntary_shopping (agreed requested : Bool) :
    ¬ mayArrangeVoluntaryShopping agreed requested true := by
  intro permitted
  cases permitted.2

example : compliesWithVenueRule false := by unfold compliesWithVenueRule; decide
example : ¬ compliesWithVenueRule true := by unfold compliesWithVenueRule; decide
example : mayArrangeVoluntaryShopping true false false := by unfold mayArrangeVoluntaryShopping; decide
example : mayArrangeVoluntaryShopping false true false := by unfold mayArrangeVoluntaryShopping; decide
example : ¬ mayArrangeVoluntaryShopping false false false := by unfold mayArrangeVoluntaryShopping; decide
example : ¬ mayArrangeVoluntaryShopping false true true := by unfold mayArrangeVoluntaryShopping; decide
```

</details>

### [丽江市漾弓江流域水生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc)

索引公布日 2025-07-24，施行日 2025-10-01。

> 第十一条　漾弓江流域保护以水生态环境质量改善为核心，严格控制氮、磷等重点水污染物进入水体。

[第 11 条 · 流域保护核心与重点水污染物入水控制 · 查看 Lean 形式化](丽江市漾弓江流域水生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流域保护核心与重点水污染物入水控制。保护以水生态环境质量改善为核心，并严格控制氮、磷等重点水污染物进入水体。 -/
def basinProtectionMeetsRequirements
    (qualityImprovementIsCentral nitrogenEntryControlled phosphorusEntryControlled
      otherPriorityPollutantEntryControlled : Bool) : Bool :=
  qualityImprovementIsCentral && nitrogenEntryControlled && phosphorusEntryControlled &&
    otherPriorityPollutantEntryControlled

theorem qualityGoalRequiresDischargeControl
    (nitrogenEntryControlled otherPriorityPollutantEntryControlled : Bool) :
    basinProtectionMeetsRequirements true nitrogenEntryControlled false
      otherPriorityPollutantEntryControlled = false := by
  simp [basinProtectionMeetsRequirements]

example : basinProtectionMeetsRequirements true true true true = true := by decide
example : basinProtectionMeetsRequirements false true true true = false := by decide
```

</details>

> 第二十九条　本条例自2025年10月1日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251001 day

theorem boundary : ¬ started 20250930 ∧ started 20251001 := by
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
| [丽江市乡村清洁条例](原文/丽江市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](丽江市乡村清洁条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L14) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 制定文件](条文补录1601.lean#L12) · [第 9 条 · 鼓励事项](条文补录1501.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L16) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 义务](行为规范001.lean#L20) · [第 13 条 · 及时办理](条文补录1201.lean#L13) · [第 14 条 · 分句条件义务](条文补录601.lean#L14) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 16 条 · 义务](行为规范001.lean#L24) · [第 17 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 18 条 · 禁止行为](条文补录001.lean#L14) · [第 19 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 20 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 21 条 · 何时开始施行](条文补录001.lean#L36) |
| [丽江市人民代表大会及其常务委员会立法条例](原文/丽江市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L31) · [7](丽江市人民代表大会及其常务委员会立法条例.lean#L11) · [8](丽江市人民代表大会及其常务委员会立法条例.lean#L30) · [第 9 条 · 主体许可行为](条文补录901.lean#L12) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L35) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 16 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 19 条 · 派员职责核对](条文补录2801.lean#L13) · [第 20 条 · 听取职责核对](条文补录2801.lean#L26) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 23 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 24 条 · 过半数](条文补录101.lean#L13) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 27 条 · 报告报送要求](条文补录2401.lean#L11) · [第 28 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 32 条 · 可选行为记录](条文补录9901.lean#L12) · [第 33 条 · 可选办理方式](条文补录3101.lean#L68) · [34](丽江市人民代表大会及其常务委员会立法条例.lean#L44) · [第 35 条 · 报告报送要求](条文补录2401.lean#L24) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 38 条 · 派员职责核对](条文补录2801.lean#L39) · [第 39 条 · 阶段义务](条文补录501.lean#L28) · [第 40 条 · 条件义务](条文补录401.lean#L28) · [第 41 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 42 条 · 过半数](条文补录101.lean#L26) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 44 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [45](丽江市人民代表大会及其常务委员会立法条例.lean#L60) · [第 46 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 47 条 · 期限余量](数值规则.lean#L11) · [48](丽江市人民代表大会及其常务委员会立法条例.lean#L74) · [第 49 条 · 日数余量](条文补录001.lean#L49) · [第 50 条 · 日数余量](条文补录001.lean#L63) · [第 51 条 · 数量下限](条文补录101.lean#L39) · [52](丽江市人民代表大会及其常务委员会立法条例.lean#L90) · [第 53 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 54 条 · 条件义务](条文补录401.lean#L41) · [第 55 条 · 数量下限](条文补录101.lean#L50) · [第 56 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 57 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 58 条 · 主体许可行为](条文补录901.lean#L25) · [59](丽江市人民代表大会及其常务委员会立法条例.lean#L109) · [第 60 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 61 条 · 义务](行为规范001.lean#L39) · [第 62 条 · 义务](行为规范001.lean#L43) · [63](丽江市人民代表大会及其常务委员会立法条例.lean#L131) |
| [丽江市城市生活垃圾分类管理条例](原文/丽江市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 决定审批主体](条文补录2201.lean#L12) · [3](丽江市城市生活垃圾分类管理条例.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 5 条 · 明列依据与可选行为核对](条文补录7401.lean#L11) · [第 6 条 · 村居委员会职责](条文补录701.lean#L14) · [第 7 条 · 直接负责事项](条文补录801.lean#L26) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 9 条 · 并列义务](条文补录401.lean#L54) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 11 条 · 义务](行为规范001.lean#L50) · [第 12 条 · 义务](行为规范001.lean#L54) · [第 13 条 · 义务](行为规范001.lean#L58) · [第 14 条 · 条件义务](条文补录401.lean#L67) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 16 条 · 禁令和义务分句分别核对](条文补录10301.lean#L28) · [第 17 条 · 办理程度核对](条文补录2501.lean#L13) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 20 条 · 义务](行为规范001.lean#L62) · [第 21 条 · 两项禁止](条文补录601.lean#L27) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 23 条 · 分项义务](条文补录301.lean#L36) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L66) · [第 26 条 · 条件义务](条文补录401.lean#L80) · [第 27 条 · 分项义务](条文补录301.lean#L57) · [第 28 条 · 条件许可行为](条文补录901.lean#L38) · [第 29 条 · 分项义务](条文补录301.lean#L78) · [第 30 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 32 条 · 规定要求核对](条文补录1401.lean#L13) · [第 33 条 · 并列两项任务](条文补录1101.lean#L13) · [第 34 条 · 鼓励事项](条文补录1501.lean#L26) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 36 条 · 义务](行为规范001.lean#L70) · [第 37 条 · 义务](行为规范001.lean#L74) · [第 38 条 · 义务](行为规范001.lean#L78) · [第 39 条 · 罚款区间](数值规则.lean#L24) · [第 40 条 · 罚款区间](条文补录001.lean#L76) · [第 41 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L13) · [43](丽江市城市生活垃圾分类管理条例.lean#L32) · [第 44 条 · 何时开始施行](条文补录001.lean#L92) |
| [丽江市城市管理条例](原文/丽江市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [3](丽江市城市管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 层级履行核对](条文补录4701.lean#L13) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 条件义务](条文补录401.lean#L93) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 10 条 · 并列两项任务](条文补录1101.lean#L26) · [第 11 条 · 禁止行为](条文补录001.lean#L105) · [第 12 条 · 规定要求核对](条文补录1401.lean#L26) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 15 条 · 禁止](行为规范001.lean#L85) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 17 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 18 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 19 条 · 禁止行为](条文补录001.lean#L122) · [第 20 条 · 分项义务](条文补录301.lean#L104) · [第 21 条 · 并列两项任务](条文补录1101.lean#L39) · [第 22 条 · 并列措施记录核对](条文补录11101.lean#L29) · [第 23 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 24 条 · 禁止行为](条文补录001.lean#L141) · [第 25 条 · 分项义务](条文补录301.lean#L122) · [第 26 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 27 条 · 条件义务](条文补录401.lean#L106) · [第 28 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 29 条 · 提前量](条文补录101.lean#L62) · [第 30 条 · 禁止行为](条文补录001.lean#L163) · [第 31 条 · 编制文件](条文补录1601.lean#L90) · [第 32 条 · 普遍禁止](条文补录701.lean#L27) · [第 33 条 · 分项义务](条文补录301.lean#L142) · [第 34 条 · 阶段义务](条文补录501.lean#L41) · [第 35 条 · 义务](行为规范001.lean#L89) · [第 36 条 · 条件义务](条文补录401.lean#L119) · [第 37 条 · 义务](行为规范001.lean#L93) · [第 38 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 39 条 · 层级权限核对](条文补录4701.lean#L28) · [第 40 条 · 鼓励事项](条文补录1501.lean#L54) · [第 41 条 · 履职行为行政处分核对](条文补录3401.lean#L26) · [第 42 条 · 罚款区间](数值规则.lean#L37) · [第 43 条 · 罚款区间](条文补录001.lean#L178) · [第 44 条 · 罚款区间](条文补录001.lean#L199) · [第 45 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 46 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 47 条 · 何时开始施行](条文补录001.lean#L221) |
| [丽江市文明行为促进条例](原文/丽江市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L164) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [第 6 条 · 办理程度核对](条文补录2501.lean#L52) · [第 7 条 · 义务](行为规范001.lean#L100) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 10 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 12 条 · 鼓励事项](条文补录1501.lean#L68) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [15](丽江市文明行为促进条例.lean#L11) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 19 条 · 并列五项任务](条文补录1101.lean#L52) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 22 条 · 加强工作](条文补录1701.lean#L25) · [23](丽江市文明行为促进条例.lean#L31) · [第 24 条 · 组织职责核对](条文补录2801.lean#L78) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 27 条 · 并列两项任务](条文补录1101.lean#L65) · [第 28 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 29 条 · 健全或完善事项](条文补录1601.lean#L103) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [32](丽江市文明行为促进条例.lean#L48) · [第 33 条 · 法律法规转致](条文补录1001.lean#L26) · [第 34 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 36 条 · 何时开始施行](条文补录001.lean#L234) |
| [丽江市旅游条例](原文/丽江市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L180) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L107) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 9 条 · 条件义务](条文补录401.lean#L132) · [第 10 条 · 鼓励事项](条文补录1501.lean#L82) · [第 11 条 · 鼓励事项](条文补录1501.lean#L96) · [第 12 条 · 并列两项任务](条文补录1101.lean#L78) · [第 13 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 14 条 · 并列三项任务](条文补录1101.lean#L91) · [第 15 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 18 条 · 鼓励事项](条文补录1501.lean#L110) · [第 19 条 · 并列时效核对](条文补录2301.lean#L26) · [第 20 条 · 义务](行为规范001.lean#L111) · [第 21 条 · 禁止行为](条文补录001.lean#L247) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [24](丽江市旅游条例.lean#L14) · [第 25 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 27 条 · 公示公开要求](条文补录2401.lean#L37) · [第 28 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 29 条 · 规定要求核对](条文补录1401.lean#L52) · [第 30 条 · 分句条件义务](条文补录601.lean#L40) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 32 条 · 加强工作](条文补录1701.lean#L38) · [第 33 条 · 义务](行为规范001.lean#L115) · [第 34 条 · 鼓励和支持措施的记录](条文补录21101.lean#L12) · [第 35 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 36 条 · 法律法规转致](条文补录1001.lean#L39) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 38 条 · 何时开始施行](条文补录001.lean#L267) |
| [丽江市漾弓江流域水生态环境保护条例](原文/丽江市漾弓江流域水生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L196) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 机构职责及分工核对](条文补录8401.lean#L26) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 6 条 · 义务](行为规范001.lean#L122) · [第 7 条 · 分项义务](条文补录301.lean#L214) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 9 条 · 义务](行为规范001.lean#L126) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [11](丽江市漾弓江流域水生态环境保护条例.lean#L11) · [第 12 条 · 层级职责核对](条文补录4701.lean#L43) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 14 条 · 如实提供](条文补录1201.lean#L39) · [第 15 条 · 并列三项任务](条文补录1101.lean#L104) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 18 条 · 义务](行为规范001.lean#L130) · [第 19 条 · 加强工作](条文补录1701.lean#L51) · [第 20 条 · 义务](行为规范001.lean#L134) · [第 21 条 · 加强工作](条文补录1701.lean#L64) · [第 22 条 · 义务](行为规范001.lean#L138) · [第 23 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 24 条 · 加强工作](条文补录1701.lean#L77) · [第 25 条 · 办理程度核对](条文补录2501.lean#L78) · [第 26 条 · 周期办理](条文补录1201.lean#L65) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 28 条 · 法律法规转致](条文补录1001.lean#L78) · [29](施行日期.lean#L1) |
| [丽江市集中式饮用水水源地保护条例](原文/丽江市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L235) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L145) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L104) · [第 10 条 · 加强工作](条文补录1701.lean#L90) · [第 11 条 · 并列两项任务](条文补录1101.lean#L117) · [第 12 条 · 办理程度核对](条文补录2501.lean#L91) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 14 条 · 组织活动](条文补录1701.lean#L103) · [第 15 条 · 组织职责核对](条文补录2801.lean#L117) · [第 16 条 · 条件义务](条文补录401.lean#L145) · [第 17 条 · 普遍禁止](条文补录701.lean#L53) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 禁止行为](条文补录001.lean#L280) · [第 20 条 · 禁止行为](条文补录001.lean#L300) · [第 21 条 · 标准规范核对](条文补录1401.lean#L65) · [第 22 条 · 条件义务](条文补录401.lean#L158) · [第 23 条 · 并列三项任务](条文补录1101.lean#L130) · [第 24 条 · 统筹职责核对](条文补录2801.lean#L130) · [第 25 条 · 义务](行为规范001.lean#L149) · [第 26 条 · 层级履行核对](条文补录4701.lean#L58) · [第 27 条 · 阶段义务](条文补录501.lean#L67) · [第 28 条 · 并列义务](条文补录401.lean#L171) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 30 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 31 条 · 层级履行核对](条文补录4701.lean#L73) · [第 32 条 · 并列义务](条文补录401.lean#L184) · [第 33 条 · 义务](行为规范001.lean#L153) · [第 34 条 · 责任转致核对](条文补录3301.lean#L26) · [第 35 条 · 罚款区间](数值规则.lean#L54) · [第 36 条 · 任一情形](条文补录001.lean#L316) · [第 37 条 · 何时开始施行](条文补录001.lean#L335) |
| [丽江市人民代表大会常务委员会关于加强丽江市中心城区建筑风貌管控的决定](原文/丽江市人民代表大会常务委员会关于加强丽江市中心城区建筑风貌管控的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d50189050804fc38cf) | 待核 | [原文第 27 行](原文/丽江市人民代表大会常务委员会关于加强丽江市中心城区建筑风貌管控的决定.md?plain=1#L27) · [节选 · 中心城区建筑方针](条文节选.lean#L8) |
