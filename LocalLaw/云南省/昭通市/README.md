# 昭通市地方性法规

[返回云南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 7 件**　共归档 7 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 277 / 277 个可计条号，其中 271 条涉及具体规则，另有 6 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [昭通市乡村清洁条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0)

索引公布日 2024-03-28，施行日 2024-05-01。

> 第三条　乡村清洁遵循政府主导、村（居）民自治、因地制宜、多元投入、统筹推进的原则。

[第 3 条 · 乡村清洁五项原则 · 查看 Lean 形式化](昭通市乡村清洁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡村清洁五项原则。各项条件同时满足 -/
def cleaningPrinciples (governmentLeadership residentAutonomy localAdaptation diversifiedInvestment coordinatedEffort : Bool) : Bool := governmentLeadership && residentAutonomy && localAdaptation && diversifiedInvestment && coordinatedEffort

theorem cleaningPrinciplesRequiresFirst (residentAutonomy localAdaptation diversifiedInvestment coordinatedEffort : Bool) :
    cleaningPrinciples false residentAutonomy localAdaptation diversifiedInvestment coordinatedEffort = false := by rfl

example : cleaningPrinciples true true true true true = true := by decide
example : cleaningPrinciples false true true true true = false := by decide
```

</details>

> 第十一条　村（居）民负责其住宅庭院、房屋周边、入户道路以及承包管理的田地、林地、坝塘等区域的清洁，按照要求处置垃圾、污水、废弃物等，保持环境卫生清洁。

[第 11 条 · 居民清洁义务 · 查看 Lean 形式化](昭通市乡村清洁条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民清洁义务。各项条件同时满足 -/
def residentCleaning (cleansResidenceAndAccess cleansManagedLand handlesWasteAsRequired : Bool) : Bool := cleansResidenceAndAccess && cleansManagedLand && handlesWasteAsRequired

theorem residentCleaningRequiresFirst (cleansManagedLand handlesWasteAsRequired : Bool) :
    residentCleaning false cleansManagedLand handlesWasteAsRequired = false := by rfl

example : residentCleaning true true true = true := by decide
example : residentCleaning false true true = false := by decide
```

</details>

> 第十六条　乡村范围内集贸市场、旅游景点、商店、餐饮、住宿等公共场所的管理责任人负责做好环境卫生，落实防范和灭杀病媒生物的制度措施。

[第 16 条 · 列举的公共场所卫生责任，编号依次对应集贸市场、旅游景点、商店、餐饮、住宿 · 查看 Lean 形式化](昭通市乡村清洁条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的公共场所卫生责任，编号依次对应集贸市场、旅游景点、商店、餐饮、住宿。按本条列明事项分类 -/
def listedPublicPlace (x : Nat) : Bool :=
  x == 0 || x == 1 || x == 2 || x == 3 || x == 4

theorem listedPublicPlaceExcludesOther : listedPublicPlace 5 = false := by decide

example : listedPublicPlace 4 = true := by decide
example : listedPublicPlace 6 = false := by decide
```

</details>

> 第二十二条　市、县（市、区）、乡（镇）人民政府和街道办事处应当加强生态文明、乡村清洁和卫生防疫宣传教育，组织开展爱国卫生运动和乡村清洁公益活动，培养文明健康生活方式。
> 教育体育主管部门、学校负责对学生进行环境保护和健康卫生知识的宣传教育，增强学生参与乡村清洁活动意识。
> 广播、电视、报刊、互联网等媒体应当依法开展乡村清洁工作的公益宣传和舆论监督。

[第 22 条 · 媒体的公益宣传和舆论监督 · 查看 Lean 形式化](昭通市乡村清洁条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体的公益宣传和舆论监督。各项条件同时满足 -/
def mediaDuties (publicInterestPublicity publicOpinionOversight : Bool) : Bool := publicInterestPublicity && publicOpinionOversight

theorem mediaDutiesRequiresFirst (publicOpinionOversight : Bool) :
    mediaDuties false publicOpinionOversight = false := by rfl

example : mediaDuties true true = true := by decide
example : mediaDuties false true = false := by decide
```

</details>

> 第二十三条　对违反本条例规定的行为，依照有关法律、法规的规定予以处罚。

[第 23 条 · 处罚依据 · 查看 Lean 形式化](昭通市乡村清洁条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚依据。条例违反行为依有关法律法规处罚 -/
def refersToPenaltyRules (violatesRegulation legalBasis : Bool) : Bool :=
  violatesRegulation && legalBasis

theorem noBasisNoReferral (v : Bool) : refersToPenaltyRules v false = false := by
  cases v <;> rfl

example : refersToPenaltyRules true true = true := by decide
example : refersToPenaltyRules true false = false := by decide
```

</details>

### [昭通市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18)

索引公布日 2025-04-01，施行日 2025-04-01。

> 第七条　市人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究地方性法规案的职权。

[第 7 条 · 法规案审议研究机构，编号依次为市人大专门委员会、常委会工作委员会 · 查看 Lean 形式化](昭通市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规案审议研究机构，编号依次为市人大专门委员会、常委会工作委员会。按本条列明事项分类 -/
def billCommittee (x : Nat) : Bool :=
  x == 0 || x == 1

theorem billCommitteeExcludesOther : billCommittee 2 = false := by decide

example : billCommittee 1 = true := by decide
example : billCommittee 3 = false := by decide
```

</details>

> 第八条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的法规项目，一般不列入常务委员会会议议程。

[第 8 条 · 通常议程安排 · 查看 Lean 形式化](昭通市人民代表大会及其常务委员会立法条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通常议程安排。年度计划之外的项目通常不进入常务委员会会议议程 -/
def agendaCompatibleWithOrdinaryRule (inAnnualPlan onAgenda : Bool) : Bool :=
  !onAgenda || inAnnualPlan

theorem unplannedNormallyExcluded : agendaCompatibleWithOrdinaryRule false true = false := by decide

example : agendaCompatibleWithOrdinaryRule true true = true := by decide
example : agendaCompatibleWithOrdinaryRule false true = false := by decide
```

</details>

> 第三十三条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会工作机构整理后，形成简报，发送常务委员会会议并分送法制委员会、法制工作委员会以及其他有关委员会。

[第 33 条 · 分组意见记录、整理和简报分送要求 · 查看 Lean 形式化](昭通市人民代表大会及其常务委员会立法条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分组意见记录、整理和简报分送要求。各项条件同时满足 -/
def reviewBulletin (recordComplete recordAccurate collated circulatedToSession sentToLegalCommittee sentToLegalAffairsCommission sentToRelevantCommittees : Bool) : Bool := recordComplete && recordAccurate && collated && circulatedToSession && sentToLegalCommittee && sentToLegalAffairsCommission && sentToRelevantCommittees

theorem reviewBulletinRequiresFirst (recordAccurate collated circulatedToSession sentToLegalCommittee sentToLegalAffairsCommission sentToRelevantCommittees : Bool) :
    reviewBulletin false recordAccurate collated circulatedToSession sentToLegalCommittee sentToLegalAffairsCommission sentToRelevantCommittees = false := by rfl

example : reviewBulletin true true true true true true true = true := by decide
example : reviewBulletin false true true true true true true = false := by decide
```

</details>

> 第四十三条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作法规草案修改情况的报告，由分组会议对法规草案修改稿进行审议。

[第 43 条 · 第三次及其后审议 · 查看 Lean 形式化](昭通市人民代表大会及其常务委员会立法条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三次及其后审议。第三次及其后由法制委员会报告、分组审议修改稿 -/
def lateReadingComplete (reading : Nat) (report groupReview : Bool) : Bool :=
  decide (reading < 3) || (report && groupReview)

theorem thirdReviewNeedsBoth (report groupReview : Bool) :
    lateReadingComplete 3 report groupReview = (report && groupReview) := by rfl

example : lateReadingComplete 3 true true = true := by decide
example : lateReadingComplete 4 true false = false := by decide
```

</details>

> 第四十六条　报请批准的地方性法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由市人民代表大会或者常务委员会审议通过后，重新报请批准。

[第 46 条 · 省级退回修改后的再报批程序 · 查看 Lean 形式化](昭通市人民代表大会及其常务委员会立法条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省级退回修改后的再报批程序。各项条件同时满足 -/
def resubmissionProcedure (revisedAccordingToFeedback reportIssued directorsDecided cityOrganPassed : Bool) : Bool := revisedAccordingToFeedback && reportIssued && directorsDecided && cityOrganPassed

theorem resubmissionProcedureRequiresFirst (reportIssued directorsDecided cityOrganPassed : Bool) :
    resubmissionProcedure false reportIssued directorsDecided cityOrganPassed = false := by rfl

example : resubmissionProcedure true true true true = true := by decide
example : resubmissionProcedure false true true true = false := by decide
```

</details>

> 第四十九条　市人民代表大会及其常务委员会通过地方性法规的解释权属于常务委员会。
> 常务委员会对地方性法规的解释同地方性法规具有同等效力。

[第 49 条 · 解释权与解释效力 · 查看 Lean 形式化](昭通市人民代表大会及其常务委员会立法条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 解释权与解释效力。常委会解释本级地方性法规，解释和法规同等效力 -/
def localInterpretationRecognized (passedByCityAssembly passedByStandingCommittee interpreterIsStandingCommittee : Bool) : Bool :=
  (passedByCityAssembly || passedByStandingCommittee) && interpreterIsStandingCommittee

theorem assemblyLawInterpretedByStandingCommittee :
    localInterpretationRecognized true false true = true := by decide

example : localInterpretationRecognized false true true = true := by decide
example : localInterpretationRecognized true false false = false := by decide
```

</details>

> 第五十五条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的有关程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。

[第 55 条 · 未获通过后重提的审议机关 · 查看 Lean 形式化](昭通市人民代表大会及其常务委员会立法条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过后重提的审议机关。市人大未通过的法规案重提须提请市人大审议决定 -/
def refileForumValid (rejectedByAssembly referredToAssembly : Bool) : Bool :=
  !rejectedByAssembly || referredToAssembly

theorem assemblyRejectionRequiresAssembly (referredToAssembly : Bool) :
    refileForumValid true referredToAssembly = referredToAssembly := by rfl

example : refileForumValid true true = true := by decide
example : refileForumValid true false = false := by decide
```

</details>

> 第五十九条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施。

[第 59 条 · 区域协同立法授权范围 · 查看 Lean 形式化](昭通市人民代表大会及其常务委员会立法条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协同立法授权范围。各项条件同时满足 -/
def regionalLegislation (regionalNeed eligiblePartner implementationInCityOrRelevantRegion : Bool) : Bool := regionalNeed && eligiblePartner && implementationInCityOrRelevantRegion

theorem regionalLegislationRequiresFirst (eligiblePartner implementationInCityOrRelevantRegion : Bool) :
    regionalLegislation false eligiblePartner implementationInCityOrRelevantRegion = false := by rfl

example : regionalLegislation true true true = true := by decide
example : regionalLegislation false true true = false := by decide
```

</details>

> 第六十三条　本条例自公布之日起施行。

[第 63 条 · 公布日施行 · 查看 Lean 形式化](昭通市人民代表大会及其常务委员会立法条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公布日施行。档案载明公布日为2025年4月1日 -/
def onOrAfterPublication (yyyymmdd : Nat) : Bool := decide (20250401 ≤ yyyymmdd)

theorem publicationBoundary :
    onOrAfterPublication 20250331 = false ∧ onOrAfterPublication 20250401 = true := by decide

example : onOrAfterPublication 20250402 = true := by decide
example : onOrAfterPublication 20250330 = false := by decide
```

</details>

### [昭通市养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517)

索引公布日 2026-04-03，施行日 2026-05-01。

> 第十五条　养老服务设施应当符合相关公共设施建设标准和设计规范，符合无障碍设施建设、环境保护、消防安全、卫生防疫、抗震设防等要求。

[第 15 条 · 养老服务设施的建设标准、设计规范、无障碍和环境保护要求 · 查看 Lean 形式化](昭通市养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务设施的建设标准、设计规范、无障碍和环境保护要求。纳入模型的四项要求应同时满足。 -/
def facilityRequirements (constructionStandard designCode accessibility environmentalProtection : Bool) : Bool :=
  constructionStandard && designCode && accessibility && environmentalProtection

theorem facilityComplianceRequiresAccessibility
    (constructionStandard designCode accessibility environmentalProtection : Bool)
    (complies : facilityRequirements constructionStandard designCode accessibility environmentalProtection = true) :
    accessibility = true := by
  cases accessibility <;> simp_all [facilityRequirements]

example : facilityRequirements true true true true = true := by decide
example : facilityRequirements true true false true = false := by decide
```

</details>

> 第五十六条　本条例自2026年5月1日起施行。

[第 56 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [昭通市城市河道管理条例](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528)

索引公布日 2020-04-09，施行日 2020-06-01。

> 第一条　为了加强城市河道管理，保障河道安全，提升城市河道生态环境质量，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国水污染防治法》《中华人民共和国河道管理条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](昭通市城市河道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。各项条件同时满足 -/
def riverPurposes (strengthenAdministration protectRiverSafety improveEcologicalQuality : Bool) : Bool := strengthenAdministration && protectRiverSafety && improveEcologicalQuality

theorem riverPurposesRequiresFirst (protectRiverSafety improveEcologicalQuality : Bool) :
    riverPurposes false protectRiverSafety improveEcologicalQuality = false := by rfl

example : riverPurposes true true true = true := by decide
example : riverPurposes false true true = false := by decide
```

</details>

### [昭通市城市管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372)

索引公布日 2018-04-23，施行日 2018-06-01。

> 第三条　本条例所称城市管理，包括城市建设、市政公用设施、市容与环境卫生、道路交通等公共事务的管理和监督。

[第 3 条 · 列举的管理监督事项，编号依次为城市建设、市政公用设施、市容与环境卫生、道路交通 · 查看 Lean 形式化](昭通市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的管理监督事项，编号依次为城市建设、市政公用设施、市容与环境卫生、道路交通。按本条列明事项分类 -/
def listedUrbanAffair (x : Nat) : Bool :=
  x == 0 || x == 1 || x == 2 || x == 3

theorem listedUrbanAffairExcludesOther : listedUrbanAffair 4 = false := by decide

example : listedUrbanAffair 3 = true := by decide
example : listedUrbanAffair 5 = false := by decide
```

</details>

> 第七条　市、县两级人民政府应当严格执行批准的城市规划，建设城市道路、停车场、公交站点和出租汽车停靠点、绿地、环境卫生设施、公厕、户外广告专栏、人行过街设施、消防设施、无障碍设施、应急避难场所等市政公用设施，并设置规范的标识标牌。
> 新建城市道路时，供排水、电力、通信、燃气、有线电视、消防、治安监控等涉及的各种管线和绿化、路灯、交通信号装置、标识标牌等各种设施应当与城市道路同步规划、同步建设、同步投入使用。
> 新建城市管线应当埋地敷设，已建的架空管线应当逐步改造入地或者采取隐蔽措施。

[第 7 条 · 新建道路配套设施同步要求 · 查看 Lean 形式化](昭通市城市管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建道路配套设施同步要求。各项条件同时满足 -/
def roadFacilityTiming (plannedTogether builtTogether openedTogether : Bool) : Bool := plannedTogether && builtTogether && openedTogether

theorem roadFacilityTimingRequiresFirst (builtTogether openedTogether : Bool) :
    roadFacilityTiming false builtTogether openedTogether = false := by rfl

example : roadFacilityTiming true true true = true := by decide
example : roadFacilityTiming false true true = false := by decide
```

</details>

> 第十四条　城市市容与环境卫生工作实行责任制。
> （一）环境卫生管理部门是城市道路、广场等公共区域的市容与环境卫生责任人；
> （二）建筑物、构筑物或者其他设施、场所的所有权人是市容与环境卫生责任人。所有权人与使用人、管理人之间约定市容与环境卫生管理责任的，从其约定；
> （三）临街门店的经营者与环境卫生管理部门是门店和门前人行道的市容与环境卫生共同责任人。

[第 14 条 · 设施场所卫生责任归属 · 查看 Lean 形式化](昭通市城市管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施场所卫生责任归属。有约定时从约定，否则由所有权人负责 -/
def facilitySanitationParty (owner : Nat) (agreement : Option Nat) : Nat :=
  agreement.getD owner

theorem ownerWithoutAgreement (owner : Nat) : facilitySanitationParty owner none = owner := rfl

example : facilitySanitationParty 1 none = 1 := by decide
example : facilitySanitationParty 1 (some 2) ≠ 1 := by decide
```

</details>

> 第二十八条　住房和城乡建设行政主管部门、公安交通管理部门应当结合城区道路状况、交通流量和停车实际需求，对部分路段施划停车泊位和摩托车、非机动车停放点，在不影响行人安全通行的人行道上设置摩托车、非机动车停放点。

[第 28 条 · 人行道设置摩托车和非机动车停放点部分 · 查看 Lean 形式化](昭通市城市管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人行道设置摩托车和非机动车停放点部分。各项条件同时满足 -/
def sidewalkParking (safePedestrianPassage motorcycleOrNonmotorVehicle : Bool) : Bool := safePedestrianPassage && motorcycleOrNonmotorVehicle

theorem sidewalkParkingRequiresFirst (motorcycleOrNonmotorVehicle : Bool) :
    sidewalkParking false motorcycleOrNonmotorVehicle = false := by rfl

example : sidewalkParking true true = true := by decide
example : sidewalkParking false true = false := by decide
```

</details>

> 第四十条　违反本条例第二十二条规定的，由城市管理综合行政执法部门责令停止违法行为，处1000元以上5000元以下罚款；

[第 40 条 · 第二十二条违法的罚款区间 · 查看 Lean 形式化](昭通市城市管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条违法的罚款区间。金额在一千至五千元之间并包含端点 -/
def article22Fine (yuan : Nat) : Bool := decide (1000 ≤ yuan ∧ yuan ≤ 5000)

theorem fineEndpoints : article22Fine 1000 = true ∧ article22Fine 5000 = true := by decide

example : article22Fine 3000 = true := by decide
example : article22Fine 5001 = false := by decide
```

</details>

### [昭通市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890)

索引公布日 2022-03-28，施行日 2022-06-01。

> 第十六条　矿山开采、石材生产加工企业应当采取下列扬尘污染防治措施：
> （一）露天爆破、凿岩等作业过程中应当采取洒水、喷淋、吸尘等措施；
> （二）易产生扬尘污染的生产加工区应当封闭，并采取洒水、喷淋、吸尘等措施；
> （三）物料堆放区和场内、出口道路应当进行硬化或者铺装，并及时洒水、冲洗、清扫；
> （四）堆放易产生扬尘污染的物料应当密闭；不能密闭的应当设置不低于物料高度的严密围挡，并采取覆盖或者洒水、喷淋等措施；
> （五）出入口处设置车辆清洗设备以及配套的排水、泥砂沉淀设施，车辆出场前应当对车底、车轮和车身冲洗干净后方可驶离场地。

[第 16 条 · 第（二）至（五）项的扬尘控制措施 · 查看 Lean 形式化](昭通市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（二）至（五）项的扬尘控制措施。易扬尘加工区须封闭并抑尘。堆放区及道路须硬化或铺装并及时洒水、冲洗、清扫。易扬尘物料须密闭，不能密闭时须设置严密且达到规定高度的围挡并覆盖或抑尘。出入口须有清洗设备和配套排水、沉淀设施，车辆须在离场前洗净指定部位。 -/
def processingAreaControls (dustProne enclosed dustSuppressed : Bool) : Bool :=
  !dustProne || (enclosed && dustSuppressed)

def roadAndStorageControls (hardened paved timelyWatered timelyWashed timelySwept : Bool) : Bool :=
  (hardened || paved) && timelyWatered && timelyWashed && timelySwept

def materialControls (canSeal sealed tightBarrier covered dustSuppressed : Bool)
    (materialHeight barrierHeight : Nat) : Bool :=
  if canSeal then sealed
  else tightBarrier && decide (materialHeight ≤ barrierHeight) && (covered || dustSuppressed)

def exitControls (washEquipment drainage sedimentFacilities underbodyClean wheelsClean bodyClean : Bool) : Bool :=
  washEquipment && drainage && sedimentFacilities && underbodyClean && wheelsClean && bodyClean

theorem unsealableMaterialNeedsAdequateBarrier (sealed tightBarrier covered dustSuppressed : Bool)
    (materialHeight barrierHeight : Nat) (tooLow : barrierHeight < materialHeight) :
    materialControls false sealed tightBarrier covered dustSuppressed materialHeight barrierHeight = false := by
  simp [materialControls, Nat.not_le_of_gt tooLow]

example : materialControls false false true true false 5 5 = true := by decide
example : materialControls false false true true true 5 4 = false := by decide
example : processingAreaControls true false true = false := by decide
example : roadAndStorageControls false true true true true = true := by decide
example : exitControls true true true false true true = false := by decide
```

</details>

### [昭通市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691)

索引公布日 2023-03-28，施行日 2023-05-01。

> 第二十一条　传承红色基因，倡导下列文明行为：
> （一）传承革命老区红色文化，讲好"扎西会议"故事；
> （二）尊崇铭记英雄烈士，讲好罗炳辉、李国柱等革命先辈故事；
> （三）参加红色教育、红色研学，传唱红色歌曲；
> （四）爱护红色文物和革命遗址；
> （五）向相关部门捐献红色文史资料和革命文物。

[第 21 条 · 传承红色文化的文明行为倡导 · 查看 Lean 形式化](昭通市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传承红色文化的文明行为倡导。将五项倡导作为可查询的行为类别，并保留倡导性质。 -/
inductive CulturalConduct where
  | tellLocalRevolutionaryHistory
  | commemorateHeroesAndMartyrs
  | joinRevolutionaryEducationAndCulture
  | protectRevolutionaryHeritage
  | donateRevolutionaryMaterialsToRelevantDepartments
  | other

def encouragedCulturalConduct : CulturalConduct → Bool
  | .other => false
  | _ => true

theorem protectingRevolutionaryHeritageIsEncouraged :
    encouragedCulturalConduct .protectRevolutionaryHeritage = true := by decide

example : encouragedCulturalConduct .donateRevolutionaryMaterialsToRelevantDepartments = true := by decide
example : encouragedCulturalConduct .other = false := by decide
```

</details>

> 第二十七条　市、县（市、区）人民政府及其有关部门应当逐步完善下列设施的规划、建设和管理：
> （一）公交站牌及其服务设施、交通标志标线、电子监控系统、信号灯、人行横道等交通设施；
> （二）市政道路、桥梁、园林绿化、停车泊位、城市照明等市政设施；
> （三）垃圾分类投放、垃圾存放清运等公共环卫设施和环卫工人临时休息场所；
> （四）行政区划、自然地理、居住小区、街道、楼宇、门牌等地名标识设施；
> （五）各类公益广告宣传设施和文明标识、标牌；
> （六）图书馆、博物馆（纪念馆）、文化馆、科技馆、体育馆、城市规划馆、青少年活动中心等公共文化体育设施；
> （七）志愿服务设施；
> （八）农贸市场、农产品交易场所和零星农产品交易点；
> （九）农村垃圾和污水处理设施，农村公共服务设施。

[第 27 条 · 主管机关逐步完善九类设施的规划、建设和管理 · 查看 Lean 形式化](昭通市文明行为促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管机关逐步完善九类设施的规划、建设和管理。市、县级人民政府及其有关部门应逐步完善列举设施类别的规划、建设和管理。 -/
inductive PublicAuthority where
  | municipalGovernment
  | countyLevelGovernment
  | relevantMunicipalDepartment
  | relevantCountyLevelDepartment
  | other

inductive FacilityCategory where
  | transport
  | municipalInfrastructure
  | publicSanitationAndWorkerRest
  | geographicNames
  | publicInterestAdvertisingAndCivilitySigns
  | cultureAndSports
  | volunteerService
  | agriculturalMarkets
  | ruralSanitationAndPublicService
  | other

inductive FacilityWork where
  | planning
  | construction
  | management

def gradualFacilityDuty (authority : PublicAuthority) (facility : FacilityCategory) (_work : FacilityWork) : Bool :=
  match authority, facility with
  | .other, _ | _, .other => false
  | _, _ => true

theorem countyDepartmentImprovesCulturalFacilityManagement :
    gradualFacilityDuty .relevantCountyLevelDepartment .cultureAndSports .management = true := by decide

example : gradualFacilityDuty .municipalGovernment .agriculturalMarkets .planning = true := by decide
example : gradualFacilityDuty .other .transport .construction = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [昭通市乡村清洁条例](原文/昭通市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f1313e96c7fa0) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](昭通市乡村清洁条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 分项义务](条文补录301.lean#L14) · [第 7 条 · 职责分工事项](条文补录801.lean#L11) · [第 8 条 · 分项义务](条文补录301.lean#L33) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [11](昭通市乡村清洁条例.lean#L24) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L15) · [16](昭通市乡村清洁条例.lean#L37) · [第 17 条 · 分项禁止](条文补录301.lean#L53) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 20 条 · 阶段义务](条文补录501.lean#L15) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L12) · [22](昭通市乡村清洁条例.lean#L50) · [23](昭通市乡村清洁条例.lean#L65) · [第 24 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 25 条 · 何时开始施行](条文补录001.lean#L14) |
| [昭通市人民代表大会及其常务委员会立法条例](原文/昭通市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196561425584c18) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L19) · [7](昭通市人民代表大会及其常务委员会立法条例.lean#L11) · [8](昭通市人民代表大会及其常务委员会立法条例.lean#L24) · [第 9 条 · 主体许可行为](条文补录901.lean#L12) · [第 10 条 · 阶段义务](条文补录501.lean#L28) · [第 11 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L23) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 20 条 · 派员职责核对](条文补录2801.lean#L13) · [第 21 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 报告报送要求](条文补录2401.lean#L11) · [第 29 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 31 条 · 暂缓表决记录](条文补录9901.lean#L12) · [第 32 条 · 可选办理方式](条文补录3101.lean#L68) · [33](昭通市人民代表大会及其常务委员会立法条例.lean#L37) · [第 34 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 35 条 · 派员职责核对](条文补录2801.lean#L26) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 37 条 · 阶段义务](条文补录501.lean#L41) · [第 38 条 · 条件义务](条文补录401.lean#L28) · [第 39 条 · 过半数](条文补录101.lean#L26) · [第 40 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 41 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 42 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [43](昭通市人民代表大会及其常务委员会立法条例.lean#L50) · [第 44 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 45 条 · 期限余量](数值规则.lean#L11) · [46](昭通市人民代表大会及其常务委员会立法条例.lean#L64) · [第 47 条 · 日数余量](条文补录001.lean#L27) · [第 48 条 · 日数余量](条文补录001.lean#L41) · [49](昭通市人民代表大会及其常务委员会立法条例.lean#L77) · [第 50 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 51 条 · 条件义务](条文补录401.lean#L41) · [第 52 条 · 数量下限](条文补录101.lean#L39) · [第 53 条 · 义务](行为规范001.lean#L27) · [第 54 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [55](昭通市人民代表大会及其常务委员会立法条例.lean#L92) · [第 56 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 57 条 · 主体许可行为](条文补录901.lean#L25) · [第 58 条 · 数量下限](条文补录101.lean#L51) · [59](昭通市人民代表大会及其常务委员会立法条例.lean#L106) · [第 60 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 61 条 · 义务](行为规范001.lean#L31) · [第 62 条 · 义务](行为规范001.lean#L35) · [63](昭通市人民代表大会及其常务委员会立法条例.lean#L119) |
| [昭通市养老服务促进条例](原文/昭通市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d899c392a3517) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L76) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 职责分工事项](条文补录801.lean#L26) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 9 条 · 并列四项任务](条文补录1101.lean#L13) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 11 条 · 会同办理](条文补录1201.lean#L13) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [15](昭通市养老服务促进条例.lean#L11) · [第 16 条 · 层级履行核对](条文补录4701.lean#L13) · [第 17 条 · 两项禁止](条文补录601.lean#L14) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 19 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L42) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 25 条 · 义务](行为规范001.lean#L46) · [第 26 条 · 义务](行为规范001.lean#L50) · [第 27 条 · 义务](行为规范001.lean#L54) · [第 28 条 · 义务](行为规范001.lean#L58) · [第 29 条 · 义务](行为规范001.lean#L62) · [第 30 条 · 社会公开](条文补录1201.lean#L26) · [第 31 条 · 督促职责核对](条文补录2801.lean#L65) · [第 32 条 · 并列三项任务](条文补录1101.lean#L26) · [第 33 条 · 义务](行为规范001.lean#L66) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 35 条 · 义务](行为规范001.lean#L70) · [第 36 条 · 政策表述与资格](条文补录1901.lean#L69) · [第 37 条 · 政策表述与资格](条文补录1901.lean#L83) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 39 条 · 层级履行核对](条文补录4701.lean#L28) · [第 40 条 · 义务](行为规范001.lean#L74) · [第 41 条 · 并列两项任务](条文补录1101.lean#L39) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 43 条 · 加强工作](条文补录1701.lean#L25) · [第 44 条 · 层级履行核对](条文补录4701.lean#L43) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 47 条 · 并列两项任务](条文补录1101.lean#L52) · [第 48 条 · 并列义务](条文补录401.lean#L54) · [第 49 条 · 周期办理](条文补录1201.lean#L39) · [第 50 条 · 及时办理](条文补录1201.lean#L52) · [第 51 条 · 加强工作](条文补录1701.lean#L38) · [第 52 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 53 条 · 义务](行为规范001.lean#L78) · [第 54 条 · 法律法规转致](条文补录1001.lean#L13) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L26) · [56](施行日期.lean#L1) |
| [昭通市城市河道管理条例](原文/昭通市城市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e7ebdd4e1528) | 19 | [1](昭通市城市河道管理条例.lean#L11) · [第 2 条 · 法律法规转致](条文补录1001.lean#L39) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L85) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 主体权利行使](条文补录901.lean#L38) · [第 8 条 · 并列两项任务](条文补录1101.lean#L65) · [第 9 条 · 组织活动](条文补录1701.lean#L51) · [第 10 条 · 所列节点之后的承办核对](条文补录10601.lean#L63) · [第 11 条 · 层级履行核对](条文补录4701.lean#L58) · [第 12 条 · 并列两项任务](条文补录1101.lean#L78) · [第 13 条 · 分句条件义务](条文补录601.lean#L27) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 15 条 · 禁止行为](条文补录001.lean#L54) · [第 16 条 · 罚款区间](数值规则.lean#L24) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 18 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 19 条 · 何时开始施行](条文补录001.lean#L76) |
| [昭通市城市管理条例](原文/昭通市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634d22fdf94372) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](昭通市城市管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [7](昭通市城市管理条例.lean#L24) · [第 8 条 · 义务](行为规范001.lean#L92) · [第 9 条 · 必经手续要求](条文补录3501.lean#L13) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 数量下限](条文补录101.lean#L62) · [第 12 条 · 分句条件义务](条文补录601.lean#L40) · [第 13 条 · 禁止行为](条文补录001.lean#L89) · [14](昭通市城市管理条例.lean#L39) · [第 15 条 · 分项义务](条文补录301.lean#L93) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 17 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 20 条 · 分项义务](条文补录301.lean#L113) · [第 21 条 · 禁止行为](条文补录001.lean#L108) · [第 22 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 23 条 · 禁止行为](条文补录001.lean#L125) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 25 条 · 禁止行为](条文补录001.lean#L143) · [第 26 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [第 27 条 · 条件义务](条文补录401.lean#L67) · [28](昭通市城市管理条例.lean#L55) · [第 29 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 30 条 · 条件义务](条文补录401.lean#L80) · [第 31 条 · 并列两项任务](条文补录1101.lean#L91) · [第 32 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 33 条 · 罚款区间](条文补录001.lean#L163) · [第 34 条 · 罚款区间](条文补录001.lean#L176) · [第 35 条 · 罚款区间](条文补录001.lean#L189) · [第 36 条 · 罚款区间](条文补录001.lean#L202) · [第 37 条 · 罚款区间](条文补录001.lean#L215) · [第 38 条 · 罚款区间](条文补录001.lean#L228) · [第 39 条 · 罚款区间](条文补录001.lean#L243) · [40](昭通市城市管理条例.lean#L68) · [第 41 条 · 罚款区间](条文补录001.lean#L257) · [第 42 条 · 罚款区间](条文补录001.lean#L271) · [第 43 条 · 罚款区间](条文补录001.lean#L284) · [第 44 条 · 罚款区间](条文补录001.lean#L298) · [第 45 条 · 罚款区间](条文补录001.lean#L311) · [第 46 条 · 罚款区间](数值规则.lean#L46) · [第 47 条 · 何时开始施行](条文补录001.lean#L326) |
| [昭通市扬尘污染防治条例](原文/昭通市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018027480e746890) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L99) · [第 6 条 · 鼓励事项](条文补录1501.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L103) · [第 8 条 · 层级职责核对](条文补录4701.lean#L73) · [第 9 条 · 直接负责事项](条文补录801.lean#L71) · [第 10 条 · 并列行为核对](条文补录2301.lean#L26) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 12 条 · 数量下限](条文补录101.lean#L79) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 14 条 · 数量下限](条文补录101.lean#L97) · [第 15 条 · 清单义务适用](条文补录2001.lean#L41) · [16](昭通市扬尘污染防治条例.lean#L11) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 19 条 · 并列行为核对](条文补录2301.lean#L40) · [第 20 条 · 分句条件义务](条文补录601.lean#L66) · [第 21 条 · 清单义务适用](条文补录2001.lean#L55) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 23 条 · 主体权利行使](条文补录901.lean#L51) · [第 24 条 · 义务](行为规范001.lean#L107) · [第 25 条 · 义务](行为规范001.lean#L111) · [第 26 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 28 条 · 罚款区间](条文补录001.lean#L339) · [第 29 条 · 罚款区间](条文补录001.lean#L352) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 31 条 · 罚款区间](数值规则.lean#L59) · [第 32 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 33 条 · 何时开始施行](条文补录001.lean#L365) |
| [昭通市文明行为促进条例](原文/昭通市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L131) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 7 条 · 办理程度核对](条文补录2501.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L118) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 12 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 16 条 · 首项核对办理规定](条文补录17501.lean#L33) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L80) · [21](昭通市文明行为促进条例.lean#L11) · [第 22 条 · 首项核对政策支持](条文补录17501.lean#L54) · [第 23 条 · 按项核对政策支持](条文补录9301.lean#L97) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 25 条 · 并列两项任务](条文补录1101.lean#L104) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [27](昭通市文明行为促进条例.lean#L39) · [第 28 条 · 并列两项任务](条文补录1101.lean#L117) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 30 条 · 社会公开](条文补录1201.lean#L65) · [第 31 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 34 条 · 何时开始施行](条文补录001.lean#L378) |
