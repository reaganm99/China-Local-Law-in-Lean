# 玉溪市地方性法规

[返回云南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 403 / 403 个可计条号，其中 393 条涉及具体规则，另有 10 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [玉溪市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581)

索引公布日 2025-04-01，施行日 2025-04-01。

> 第二条　市人民代表大会及其常务委员会地方性法规的制定、修改和废止，适用本条例。

[第 2 条 · 地方性法规立法程序适用范围 · 查看 Lean 形式化](玉溪市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规立法程序适用范围。市人大及其常委会制定、修改或废止地方性法规适用本条例。 -/
def legislativeOrdinanceApplies (cityLegislature enactment amendment repeal : Bool) : Bool :=
  cityLegislature && (enactment || amendment || repeal)

theorem legislativeOrdinanceApplies_rule (cityLegislature enactment amendment repeal : Bool) :
    legislativeOrdinanceApplies cityLegislature enactment amendment repeal = (cityLegislature && (enactment || amendment || repeal)) := rfl

example : legislativeOrdinanceApplies true false false true = true := by decide
example : legislativeOrdinanceApplies false true false false = false := by decide
```

</details>

> 第七条　市人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究地方性法规案的职权。

[第 7 条 · 有关委员会审议研究职权 · 查看 Lean 形式化](玉溪市人民代表大会及其常务委员会立法条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关委员会审议研究职权。按法定职权开展地方性法规案的审议与研究。 -/
def committeeBillActivities (lawfulDeliberation lawfulResearch : Bool) : Bool :=
  lawfulDeliberation && lawfulResearch

theorem committeeBillActivities_rule (lawfulDeliberation lawfulResearch : Bool) :
    committeeBillActivities lawfulDeliberation lawfulResearch = (lawfulDeliberation && lawfulResearch) := rfl

example : committeeBillActivities true true = true := by decide
example : committeeBillActivities true false = false := by decide
```

</details>

> 第八条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的地方性法规项目，一般不列入常务委员会会议议程。

[第 8 条 · 法案列入常委会会议议程的一般规则 · 查看 Lean 形式化](玉溪市人民代表大会及其常务委员会立法条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法案列入常委会会议议程的一般规则。进入议程的一般条件是项目已列入年度立法计划。 -/
def ordinaryAgendaEligibility (inAnnualPlan seeksAgendaEntry : Bool) : Bool :=
  !seeksAgendaEntry || inAnnualPlan

theorem ordinaryAgendaEligibility_rule (inAnnualPlan seeksAgendaEntry : Bool) :
    ordinaryAgendaEligibility inAnnualPlan seeksAgendaEntry = (!seeksAgendaEntry || inAnnualPlan) := rfl

example : ordinaryAgendaEligibility true true = true := by decide
example : ordinaryAgendaEligibility false true = false := by decide
```

</details>

> 第二十九条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会工作机构整理后，形成简报，发送常务委员会会议并分送法制委员会、法制工作委员会及其他有关委员会。

[第 29 条 · 分组审议意见简报 · 查看 Lean 形式化](玉溪市人民代表大会及其常务委员会立法条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分组审议意见简报。全面准确记录分组意见，整理成简报并发送会议和有关委员会。 -/
def groupDeliberationBrief (completeAccurateRecords briefPrepared sentToMeeting sentToCommittees : Bool) : Bool :=
  completeAccurateRecords && briefPrepared && sentToMeeting && sentToCommittees

theorem groupDeliberationBrief_rule (completeAccurateRecords briefPrepared sentToMeeting sentToCommittees : Bool) :
    groupDeliberationBrief completeAccurateRecords briefPrepared sentToMeeting sentToCommittees = (completeAccurateRecords && briefPrepared && sentToMeeting && sentToCommittees) := rfl

example : groupDeliberationBrief true true true true = true := by decide
example : groupDeliberationBrief true true true false = false := by decide
```

</details>

> 第三十八条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。

[第 38 条 · 第三次及以上审议程序 · 查看 Lean 形式化](玉溪市人民代表大会及其常务委员会立法条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三次及以上审议程序。审议次数达到三次即适用本条规定的报告和分组审议程序。 -/
def laterReadingProcedureApplies (reading : Nat) : Bool :=
  3 ≤ reading |> decide

theorem laterReadingProcedureApplies_rule (reading : Nat) :
    laterReadingProcedureApplies reading = (3 ≤ reading |> decide) := rfl

example : laterReadingProcedureApplies 3 = true := by decide
example : laterReadingProcedureApplies 2 = false := by decide
```

</details>

> 第四十一条　报请批准的地方性法规，省人民代表大会常务委员会审查后退回修改的，由法制委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由市人民代表大会或者常务委员会审议通过后，重新报请批准。

[第 41 条 · 退回修改后的重新报请批准 · 查看 Lean 形式化](玉溪市人民代表大会及其常务委员会立法条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退回修改后的重新报请批准。根据省常委会意见审改及报告，经主任会议决定和市人大或常委会审议通过，再报批。 -/
def returnedRegulationReadyForResubmission (provincialFeedbackAddressed reportPrepared chairpersonsMeetingDecided cityLegislaturePassed : Bool) : Bool :=
  provincialFeedbackAddressed && reportPrepared && chairpersonsMeetingDecided && cityLegislaturePassed

theorem returnedRegulationReadyForResubmission_rule (provincialFeedbackAddressed reportPrepared chairpersonsMeetingDecided cityLegislaturePassed : Bool) :
    returnedRegulationReadyForResubmission provincialFeedbackAddressed reportPrepared chairpersonsMeetingDecided cityLegislaturePassed = (provincialFeedbackAddressed && reportPrepared && chairpersonsMeetingDecided && cityLegislaturePassed) := rfl

example : returnedRegulationReadyForResubmission true true true true = true := by decide
example : returnedRegulationReadyForResubmission true true true false = false := by decide
```

</details>

> 第四十四条　市人民代表大会及其常务委员会制定的地方性法规的解释权属于常务委员会。常务委员会对地方性法规的解释同地方性法规具有同等效力。

[第 44 条 · 市地方性法规解释效力 · 查看 Lean 形式化](玉溪市人民代表大会及其常务委员会立法条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市地方性法规解释效力。本市人大及其常委会制定的地方性法规由常委会解释，解释同法规具有同等效力。 -/
def interpretationHasEqualEffect (cityLocalRegulation standingCommitteeInterprets : Bool) : Bool :=
  cityLocalRegulation && standingCommitteeInterprets

theorem interpretationHasEqualEffect_rule (cityLocalRegulation standingCommitteeInterprets : Bool) :
    interpretationHasEqualEffect cityLocalRegulation standingCommitteeInterprets = (cityLocalRegulation && standingCommitteeInterprets) := rfl

example : interpretationHasEqualEffect true true = true := by decide
example : interpretationHasEqualEffect true false = false := by decide
```

</details>

> 第五十一条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施。

[第 51 条 · 区域协同立法 · 查看 Lean 形式化](玉溪市人民代表大会及其常务委员会立法条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域协同立法。市人大及其常委会按区域协调发展需要，可会同有关设区的市、自治州人大及其常委会开展协同立法。 -/
def regionalLegislationPermitted (regionalDevelopmentNeed eligiblePartner : Bool) : Bool :=
  regionalDevelopmentNeed && eligiblePartner

theorem regionalLegislationPermitted_rule (regionalDevelopmentNeed eligiblePartner : Bool) :
    regionalLegislationPermitted regionalDevelopmentNeed eligiblePartner = (regionalDevelopmentNeed && eligiblePartner) := rfl

example : regionalLegislationPermitted true true = true := by decide
example : regionalLegislationPermitted true false = false := by decide
```

</details>

> 第五十五条　本条例自公布之日起施行。

[第 55 条 · 施行日期边界 · 查看 Lean 形式化](玉溪市人民代表大会及其常务委员会立法条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期边界。按档案公布日2025年4月1日开始施行，日期参数采用有效公历日的年月日编码。 -/
def onOrAfterPromulgation (date : Nat) : Bool :=
  20250401 ≤ date |> decide

theorem onOrAfterPromulgation_rule (date : Nat) :
    onOrAfterPromulgation date = (20250401 ≤ date |> decide) := rfl

example : onOrAfterPromulgation 20250401 = true := by decide
example : onOrAfterPromulgation 20250331 = false := by decide
```

</details>

### [玉溪市农村人居环境治理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d)

索引公布日 2025-09-26，施行日 2026-01-01。

> 第三条　农村人居环境治理坚持中国共产党的领导，坚持政府主导、村民主体、社会参与、系统治理、因地制宜、建管并重、长效运行的原则。

[第 3 条 · 农村人居环境治理原则 · 查看 Lean 形式化](玉溪市农村人居环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村人居环境治理原则。核验党的领导、政府主导、村民主体、社会参与、系统治理、因地制宜、建管并重和长效运行。 -/
def ruralGovernancePrinciples (partyLeadership governmentLeadership villagersCentral socialParticipation systematicGovernance localAdaptation constructionAndManagement longTermOperation : Bool) : Bool :=
  partyLeadership && governmentLeadership && villagersCentral && socialParticipation && systematicGovernance && localAdaptation && constructionAndManagement && longTermOperation

theorem ruralGovernancePrinciples_rule (partyLeadership governmentLeadership villagersCentral socialParticipation systematicGovernance localAdaptation constructionAndManagement longTermOperation : Bool) :
    ruralGovernancePrinciples partyLeadership governmentLeadership villagersCentral socialParticipation systematicGovernance localAdaptation constructionAndManagement longTermOperation = (partyLeadership && governmentLeadership && villagersCentral && socialParticipation && systematicGovernance && localAdaptation && constructionAndManagement && longTermOperation) := rfl

example : ruralGovernancePrinciples true true true true true true true true = true := by decide
example : ruralGovernancePrinciples true true true true true true true false = false := by decide
```

</details>

> 第三十七条　县（市、区）人民政府有关部门、乡（镇）人民政府、街道办事处以及村（居）民委员会应当协同推进农村道路建设，实施路面硬化工程，加强村组道路、田间道路与农村公路的衔接，做好村组道路、田间道路维护和路肩铺装、绿化美化工作。

[第 37 条 · 农村道路建设和维护协同 · 查看 Lean 形式化](玉溪市农村人居环境治理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村道路建设和维护协同。共同推进道路建设，开展硬化、路网衔接、维护和路肩铺装绿化美化。 -/
def ruralRoadCoordination (jointConstruction surfaceHardening roadConnections roadMaintenance shoulderImprovement : Bool) : Bool :=
  jointConstruction && surfaceHardening && roadConnections && roadMaintenance && shoulderImprovement

theorem ruralRoadCoordination_rule (jointConstruction surfaceHardening roadConnections roadMaintenance shoulderImprovement : Bool) :
    ruralRoadCoordination jointConstruction surfaceHardening roadConnections roadMaintenance shoulderImprovement = (jointConstruction && surfaceHardening && roadConnections && roadMaintenance && shoulderImprovement) := rfl

example : ruralRoadCoordination true true true true true = true := by decide
example : ruralRoadCoordination true true true true false = false := by decide
```

</details>

> 第三十八条　电力、通信、广播电视等管线运营单位应当加强合作，合理规划、规范建设杆架、管线和相关设施设备，定期维护，及时对有安全隐患或者影响村容村貌的杆架、管线和相关设施设备进行整改、清理。

[第 38 条 · 管线运营单位整改清理义务 · 查看 Lean 形式化](玉溪市农村人居环境治理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管线运营单位整改清理义务。杆架、管线或相关设施存在安全隐患或影响村容村貌时应及时整改、清理。 -/
def lineCorrectionDue (safetyHazard villageAppearanceAffected : Bool) : Bool :=
  safetyHazard || villageAppearanceAffected

theorem lineCorrectionDue_rule (safetyHazard villageAppearanceAffected : Bool) :
    lineCorrectionDue safetyHazard villageAppearanceAffected = (safetyHazard || villageAppearanceAffected) := rfl

example : lineCorrectionDue false true = true := by decide
example : lineCorrectionDue false false = false := by decide
```

</details>

### [玉溪市城市更新条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449)

索引公布日 2023-12-04，施行日 2024-01-01。

> 第三条　本市城市更新坚持党的领导，坚持以人民为中心，坚持历史文化保护和传承，坚持“留改拆”并举。遵循规划引领、民生优先，政府统筹、市场运作，因地制宜、量力而行，节约集约、绿色低碳，多元参与、共建共享的原则。

[第 3 条 · 城市更新原则 · 查看 Lean 形式化](玉溪市城市更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市更新原则。核验党的领导、人民中心、历史文化保护传承和留改拆并举。 -/
def urbanRenewalFoundations (partyLeadership peopleCentered heritageProtection retainImproveDemolish : Bool) : Bool :=
  partyLeadership && peopleCentered && heritageProtection && retainImproveDemolish

theorem urbanRenewalFoundations_rule (partyLeadership peopleCentered heritageProtection retainImproveDemolish : Bool) :
    urbanRenewalFoundations partyLeadership peopleCentered heritageProtection retainImproveDemolish = (partyLeadership && peopleCentered && heritageProtection && retainImproveDemolish) := rfl

example : urbanRenewalFoundations true true true true = true := by decide
example : urbanRenewalFoundations true true true false = false := by decide
```

</details>

> 第二十条　开展城市更新活动，应当遵守以下要求：
> （一）优先对市政基础设施、公共服务设施、公共安全设施等进行提升和改造，推进公共充电桩等新型集约化基础设施建设，加强公共停车场（库）建设；
> （二）落实既有建筑所有权人安全主体责任，消除各类安全隐患；
> （三）落实海绵城市、韧性城市建设要求，提高城市防涝、防洪、防疫、防灾减灾等能力；
> （四）落实供水、供电、供气、排水、通信等管线入地改造要求；
> （五）执行建筑节能、绿色建筑标准，鼓励既有建筑绿色化改造；
> （六）落实无障碍环境建设要求，推进适老化、适儿化改造；
> （七）推动数字技术创新与集成运用，推进智慧城市建设；
> （八）优化城市设计，落实城市风貌管控要求；
> （九）加强城市安全风险管控、预报预警、应急处置，提高应对自然灾害、公共卫生事件和社会安全事件的能力；
> （十）国家、省和市规定的其他要求。

[第 20 条 · 城市更新公共服务与绿色建设要求 · 查看 Lean 形式化](玉溪市城市更新条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市更新公共服务与绿色建设要求。核验公共设施提升优先、建筑节能和绿色建筑标准、无障碍建设及城市风貌要求。 -/
def renewalPublicDesignRequirements (publicFacilitiesPrioritized energyAndGreenStandards accessibleEnvironment cityscapeRequirements : Bool) : Bool :=
  publicFacilitiesPrioritized && energyAndGreenStandards && accessibleEnvironment && cityscapeRequirements

theorem renewalPublicDesignRequirements_rule (publicFacilitiesPrioritized energyAndGreenStandards accessibleEnvironment cityscapeRequirements : Bool) :
    renewalPublicDesignRequirements publicFacilitiesPrioritized energyAndGreenStandards accessibleEnvironment cityscapeRequirements = (publicFacilitiesPrioritized && energyAndGreenStandards && accessibleEnvironment && cityscapeRequirements) := rfl

example : renewalPublicDesignRequirements true true true true = true := by decide
example : renewalPublicDesignRequirements true true true false = false := by decide
```

</details>

> 第二十四条　实施城中村、城郊结合部更新改造的，应当按照国土空间规划和城市设计等要求，结合当地城镇化发展和城市基础设施建设等实际情况，统筹考虑居民意愿、规划布局、安全隐患等因素，坚持改造和拆除相结合，合理利用城镇土地，调整用地结构，完善城镇功能，改造提升基础设施和公共服务设施，推进城乡一体化建设。

[第 24 条 · 城中村及城郊结合部更新 · 查看 Lean 形式化](玉溪市城市更新条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城中村及城郊结合部更新。遵循国土空间规划和城市设计，统筹居民意愿、规划布局和安全隐患，兼顾改造和拆除。 -/
def urbanVillageRenewalPlanning (spatialPlanAndDesign residentsWishesConsidered planningLayoutConsidered safetyHazardsConsidered renovationAndDemolitionCombined : Bool) : Bool :=
  spatialPlanAndDesign && residentsWishesConsidered && planningLayoutConsidered && safetyHazardsConsidered && renovationAndDemolitionCombined

theorem urbanVillageRenewalPlanning_rule (spatialPlanAndDesign residentsWishesConsidered planningLayoutConsidered safetyHazardsConsidered renovationAndDemolitionCombined : Bool) :
    urbanVillageRenewalPlanning spatialPlanAndDesign residentsWishesConsidered planningLayoutConsidered safetyHazardsConsidered renovationAndDemolitionCombined = (spatialPlanAndDesign && residentsWishesConsidered && planningLayoutConsidered && safetyHazardsConsidered && renovationAndDemolitionCombined) := rfl

example : urbanVillageRenewalPlanning true true true true true = true := by decide
example : urbanVillageRenewalPlanning true true true true false = false := by decide
```

</details>

> 第三十八条　对于违反城市更新相关规定的行为，任何组织和个人有权向市、县（市、区）人民政府及其相关部门投诉、举报，市、县（市、区）人民政府有关部门应当按照规定核实处理。

[第 38 条 · 投诉举报核实处理 · 查看 Lean 形式化](玉溪市城市更新条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报核实处理。市县政府有关部门应按规定核实处理对违反城市更新规定行为的投诉举报。 -/
def renewalReportHandled (reportOfRenewalViolation verified processed : Bool) : Bool :=
  !reportOfRenewalViolation || (verified && processed)

theorem renewalReportHandled_rule (reportOfRenewalViolation verified processed : Bool) :
    renewalReportHandled reportOfRenewalViolation verified processed = (!reportOfRenewalViolation || (verified && processed)) := rfl

example : renewalReportHandled true true true = true := by decide
example : renewalReportHandled true true false = false := by decide
```

</details>

### [玉溪市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f)

索引公布日 2021-11-26，施行日 2022-01-01。

> 第二十三条　传承红色基因，倡导下列文明行为：
> （一）尊崇、铭记英雄烈士，宣传、弘扬其事迹和精神，讲好聂耳和国歌故事；
> （二）参加红色教育、红色研学和红色旅游，传唱红色歌曲；
> （三）爱护红色文物和革命遗址，抵制、劝导、举报污损破坏红色文物和革命遗址的行为；
> （四）向相关部门捐献红色文史资料或者红色文物。

[第 23 条 · 传承红色基因的文明行为 · 查看 Lean 形式化](玉溪市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传承红色基因的文明行为。倡导尊崇铭记英雄烈士及宣传其事迹、精神与聂耳和国歌故事，参与红色教育研学旅游及传唱红歌，爱护红色文物和革命遗址及抵制劝导举报破坏行为，并向相关部门捐献红色文史资料或红色文物。 -/
inductive A23Behavior where
  | commemorateHeroes | promoteDeedsAndSpirit | tellNieErAndAnthemStories
  | attendRedEducation | joinRedStudy | joinRedTourism | singRedSongs
  | careForRelicsAndSites | resistDamage | discourageDamage | reportDamage
  | donateHistoricalMaterials (toRelevantDepartment : Bool)
  | donateRedRelics (toRelevantDepartment : Bool)

def a23Advocated : A23Behavior → Bool
  | .donateHistoricalMaterials relevant | .donateRedRelics relevant => relevant
  | _ => true

theorem donationOfRedRelicRequiresRelevantDepartment (relevant : Bool) :
    a23Advocated (.donateRedRelics relevant) = relevant := by rfl
example : a23Advocated .reportDamage = true := by decide
example : a23Advocated (.donateRedRelics false) = false := by decide
```

</details>

### [玉溪市易门铜矿国家工业遗产保护和利用条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa)

2024年11月29日公布，2025年5月1日施行。

> 第十条　禁止下列破坏或者损害工业遗产的行为：
> （一）损坏或者擅自移动、拆除工业遗产标志和其他工业遗产保护设施；

[第 10 条 · 第一项（含引导语） · 查看 Lean 形式化](玉溪市易门铜矿国家工业遗产保护和利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Action where
  | damage | move | remove

/-- 输入对象已确定为工业遗产标志或其他工业遗产保护设施。 -/
def prohibitedUnderItemOne (action : Action) (authorized : Bool) : Bool :=
  match action with
  | .damage => true
  | .move | .remove => !authorized

theorem movementOrRemovalRequiresAuthorization (authorized : Bool) :
    (prohibitedUnderItemOne .move authorized = true ↔ authorized = false) ∧
    (prohibitedUnderItemOne .remove authorized = true ↔ authorized = false) ∧
    prohibitedUnderItemOne .damage authorized = true := by
  cases authorized <;> decide

example : prohibitedUnderItemOne .move true = false := by decide
example : prohibitedUnderItemOne .remove false = true := by decide
example : prohibitedUnderItemOne .damage true = true := by decide
```

</details>

### [玉溪市森林防火条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6)

索引公布日 2018-04-11，施行日 2018-06-01。

> 第一条　为了有效预防和扑救森林火灾，保障人民生命财产安全，保护森林资源和生物多样性，维护生态安全，根据《中华人民共和国森林法》、国务院《森林防火条例》和《云南省森林防火条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](玉溪市森林防火条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列明火灾预防扑救、生命财产、森林与生物多样性保护和生态安全目的。 -/
def forestProtectionPurposes (preventionAndSuppression lifeAndProperty forestsAndBiodiversity ecologicalSafety : Bool) : Bool :=
  preventionAndSuppression && lifeAndProperty && forestsAndBiodiversity && ecologicalSafety

theorem forestProtectionPurposes_rule (preventionAndSuppression lifeAndProperty forestsAndBiodiversity ecologicalSafety : Bool) :
    forestProtectionPurposes preventionAndSuppression lifeAndProperty forestsAndBiodiversity ecologicalSafety = (preventionAndSuppression && lifeAndProperty && forestsAndBiodiversity && ecologicalSafety) := rfl

example : forestProtectionPurposes true true true true = true := by decide
example : forestProtectionPurposes true true true false = false := by decide
```

</details>

> 第三条　森林防火工作遵循预防为主、积极消灭的方针，坚持以人为本、科学扑救、专群结合、以专为主、属地管理、分级负责的原则。

[第 3 条 · 工作方针原则 · 查看 Lean 形式化](玉溪市森林防火条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作方针原则。采用预防为主、积极消灭方针和六项原则。 -/
def forestPreventionPrinciples (preventionFirst activeSuppression peopleFirst scientificResponse professionalAndPublic professionalPriority territorialManagement gradedResponsibility : Bool) : Bool :=
  preventionFirst && activeSuppression && peopleFirst && scientificResponse && professionalAndPublic && professionalPriority && territorialManagement && gradedResponsibility

theorem forestPreventionPrinciples_rule (preventionFirst activeSuppression peopleFirst scientificResponse professionalAndPublic professionalPriority territorialManagement gradedResponsibility : Bool) :
    forestPreventionPrinciples preventionFirst activeSuppression peopleFirst scientificResponse professionalAndPublic professionalPriority territorialManagement gradedResponsibility = (preventionFirst && activeSuppression && peopleFirst && scientificResponse && professionalAndPublic && professionalPriority && territorialManagement && gradedResponsibility) := rfl

example : forestPreventionPrinciples true true true true true true true true = true := by decide
example : forestPreventionPrinciples true true true true true true true false = false := by decide
```

</details>

> 第四条　市、县（区）人民政府应当将森林防火工作纳入国民经济和社会发展规划，将森林防火经费纳入本级财政预算。
> 自然保护区、风景名胜区、森林公园、林场等管理机构应当安排专项经费用于森林防火工作，加强森林火灾的预防、扑救和保障等工作。

[第 4 条 · 市县防火规划和预算 · 查看 Lean 形式化](玉溪市森林防火条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县防火规划和预算。市县政府将防火纳入发展规划并纳入财政预算。 -/
def forestPlanningAndBudget (inDevelopmentPlan inFiscalBudget : Bool) : Bool :=
  inDevelopmentPlan && inFiscalBudget

theorem forestPlanningAndBudget_rule (inDevelopmentPlan inFiscalBudget : Bool) :
    forestPlanningAndBudget inDevelopmentPlan inFiscalBudget = (inDevelopmentPlan && inFiscalBudget) := rfl

example : forestPlanningAndBudget true true = true := by decide
example : forestPlanningAndBudget true false = false := by decide
```

</details>

> 第五条　森林防火工作涉及两个以上行政区域的，有关人民政府应当确定森林防火联防区域，建立联防机制，制定联防制度和措施，共同做好森林防火工作。

[第 5 条 · 政府联防启动条件 · 查看 Lean 形式化](玉溪市森林防火条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府联防启动条件。涉及至少两个行政区域即适用联防义务。 -/
def jointPreventionRequired (regionCount : Nat) : Bool :=
  2 ≤ regionCount |> decide

theorem jointPreventionRequired_rule (regionCount : Nat) :
    jointPreventionRequired regionCount = (2 ≤ regionCount |> decide) := rfl

example : jointPreventionRequired 2 = true := by decide
example : jointPreventionRequired 1 = false := by decide
```

</details>

> 第七条　森林防火工作实行各级人民政府行政首长负责制。各级人民政府主要负责人是森林防火工作第一责任人，承担主要领导责任；分管负责人是主要责任人，承担直接领导责任。
> 市、县（区）人民政府森林防火主管部门负责本行政区域内森林防火的监督和管理工作。
> 市、县（区）人民政府其他有关部门按照职能职责，负责有关的森林防火工作。
> 乡（镇）人民政府、街道办事处应当落实森林防火责任，组织人员巡山护林，开展森林火灾隐患排查等森林防火工作。
> 有森林防火任务的村（居）民委员会应当将森林防火纳入村规民约、居民公约，明确相关人员，协助做好森林防火工作。
> 自然保护区、风景名胜区、森林公园、林场等管理机构应当落实森林防火责任，配备专职人员，做好管理范围内的森林防火工作。
> 森林、林木、林地经营单位和个人在其经营范围内承担森林防火责任，落实森林防火管护人员和防火措施。

[第 7 条 · 行政首长负责制 · 查看 Lean 形式化](玉溪市森林防火条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政首长负责制。主要负责人承担主要领导责任，分管负责人承担直接领导责任。 -/
def leadershipResponsibilityAssigned (principalHasMainResponsibility deputyHasDirectResponsibility : Bool) : Bool :=
  principalHasMainResponsibility && deputyHasDirectResponsibility

theorem leadershipResponsibilityAssigned_rule (principalHasMainResponsibility deputyHasDirectResponsibility : Bool) :
    leadershipResponsibilityAssigned principalHasMainResponsibility deputyHasDirectResponsibility = (principalHasMainResponsibility && deputyHasDirectResponsibility) := rfl

example : leadershipResponsibilityAssigned true true = true := by decide
example : leadershipResponsibilityAssigned true false = false := by decide
```

</details>

> 第九条　市、县（区）人民政府应当设立森林防火指挥机构，负责组织、协调和指导本行政区域的森林防火工作，建立专职指挥制度。森林防火指挥机构办公室负责日常工作，其编制核定和人员配备按照国家有关规定执行。
> 乡（镇）人民政府、街道办事处应当设立森林防火指挥机构，负责本行政区域的森林防火工作。

[第 9 条 · 市县指挥机构制度 · 查看 Lean 形式化](玉溪市森林防火条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县指挥机构制度。设置指挥机构并建立专职指挥制度。 -/
def municipalCommandEstablished (commandBody dedicatedCommandSystem : Bool) : Bool :=
  commandBody && dedicatedCommandSystem

theorem municipalCommandEstablished_rule (commandBody dedicatedCommandSystem : Bool) :
    municipalCommandEstablished commandBody dedicatedCommandSystem = (commandBody && dedicatedCommandSystem) := rfl

example : municipalCommandEstablished true true = true := by decide
example : municipalCommandEstablished true false = false := by decide
```

</details>

> 第十八条　市、县（区）人民政府应当建设、配备下列森林防火设施、设备：
> （一）警示宣传标志；
> （二）森林防火通道、生物阻隔网络；
> （三）森林防火瞭望台、检查站、物资储备库、森林消防队伍营房等；
> （四）森林防火信息指挥、通讯网络、远程视频监控、护林员定位管理等系统；
> （五）森林防火水池、水窖、储水罐等蓄水输水设施；
> （六）交通运输工具、灭火机具；
> （七）航空灭火水源地、飞机临时停机坪等；
> （八）其他应当建设、配备的森林防火设施、设备。

[第 18 条 · 警示宣传与设施配备主体 · 查看 Lean 形式化](玉溪市森林防火条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示宣传与设施配备主体。市、县（区）人民政府应配备警示宣传标志。 -/
def warningSignDutySatisfied (cityGovernment countyGovernment warningSignsProvided : Bool) : Bool :=
  !(cityGovernment || countyGovernment) || warningSignsProvided

theorem missingWarningSignsBreachDuty (countyGovernment : Bool) :
    warningSignDutySatisfied true countyGovernment false = false := rfl

example : warningSignDutySatisfied false true true = true := by decide
example : warningSignDutySatisfied false true false = false := by decide
```

</details>

> 第十九条　在森林防火区内依法开办工矿企业、设立旅游区、新建开发区、50公顷以上成片造林或者建设其他可能影响森林防火安全的项目，应当开设防火隔离带或者营造生物防火林带，建设森林消防水池。森林防火设施应当与项目同步规划、同步设计、同步施工、同步验收。
> 在森林防火区内架设电力、通讯设施和铺设石油、天然气管道以及生产、存储、装卸易燃易爆危险物品等单位应当采取防火措施，消除火灾隐患。

[第 19 条 · 项目防火设施程序 · 查看 Lean 形式化](玉溪市森林防火条例.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目防火设施程序。防火区内适用本条的项目须将防火设施与项目同步规划、设计、施工及验收。 -/
def projectFacilitiesSynchronized (coveredProject planning design construction acceptance : Bool) : Bool :=
  !coveredProject || (planning && design && construction && acceptance)

theorem projectFacilitiesSynchronized_rule (coveredProject planning design construction acceptance : Bool) :
    projectFacilitiesSynchronized coveredProject planning design construction acceptance = (!coveredProject || (planning && design && construction && acceptance)) := rfl

example : projectFacilitiesSynchronized true true true true true = true := by decide
example : projectFacilitiesSynchronized true true true true false = false := by decide
```

</details>

> 第二十二条　市、县（区）人民政府按照属地原则划定森林防火责任区，确定责任单位和责任人，实行森林防火网格化管理。

[第 22 条 · 防火责任区划定 · 查看 Lean 形式化](玉溪市森林防火条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防火责任区划定。按照属地划定责任区，确定责任单位和责任人，并实施网格化管理。 -/
def territorialGridAssigned (territorialZones responsibleUnit responsiblePerson gridManagement : Bool) : Bool :=
  territorialZones && responsibleUnit && responsiblePerson && gridManagement

theorem territorialGridAssigned_rule (territorialZones responsibleUnit responsiblePerson gridManagement : Bool) :
    territorialGridAssigned territorialZones responsibleUnit responsiblePerson gridManagement = (territorialZones && responsibleUnit && responsiblePerson && gridManagement) := rfl

example : territorialGridAssigned true true true true = true := by decide
example : territorialGridAssigned true true true false = false := by decide
```

</details>

> 第二十三条　森林防火期内，县（区）人民政府可以设置临时性入山森林防火检查站（点）。执行森林防火检查任务的人员应当佩戴专用标志，对进入森林防火区的车辆和人员进行实名登记、安全检查，对携带的火种、易燃易爆物品以及其他可能引起森林火灾的物品，实行集中保管，任何单位和个人不得拒绝、阻碍。

[第 23 条 · 临时性入山森林防火检查站的设置主体和时段 · 查看 Lean 形式化](玉溪市森林防火条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时性入山森林防火检查站的设置主体和时段。在森林防火期内，县（区）人民政府可以设置临时性站点。 -/
def temporaryPointAuthorized (countyGovernment inFireSeason : Bool) : Bool :=
  countyGovernment && inFireSeason

theorem fireSeasonRequiredForTemporaryPoint (countyGovernment : Bool) :
    temporaryPointAuthorized countyGovernment false = false := by
  cases countyGovernment <;> decide

example : temporaryPointAuthorized true true = true := by decide
example : temporaryPointAuthorized true false = false := by decide
```

</details>

> 第二十六条　市、县（区）人民政府应当购买公益林森林火灾保险，鼓励和支持商品林林权所有者参加森林火灾保险，提高林业防灾减灾能力。
> 市、县（区）、乡（镇）人民政府和街道办事处应当为森林消防队员购买人身意外伤害保险。

[第 26 条 · 森林火灾相关保险 · 查看 Lean 形式化](玉溪市森林防火条例.lean#L169)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林火灾相关保险。市县政府购买公益林森林火灾保险和森林消防队员人身意外伤害保险。 -/
def countyInsurancePurchased (publicForestFireInsurance firefighterAccidentInsurance : Bool) : Bool :=
  publicForestFireInsurance && firefighterAccidentInsurance

theorem countyInsurancePurchased_rule (publicForestFireInsurance firefighterAccidentInsurance : Bool) :
    countyInsurancePurchased publicForestFireInsurance firefighterAccidentInsurance = (publicForestFireInsurance && firefighterAccidentInsurance) := rfl

example : countyInsurancePurchased true true = true := by decide
example : countyInsurancePurchased true false = false := by decide
```

</details>

> 第三十一条　发生下列森林火灾，县（区）人民政府森林防火指挥机构应当立即报告市人民政府森林防火指挥机构：
> （一）发生在州（市）、县（区）交界地区的；
> （二）发生在自然保护区、风景名胜区、森林公园、城市面山的；
> （三）威胁居民区或者重要设施的；
> （四）6小时尚未得到有效控制的；
> （五）预计受害森林面积达到10公顷以上的；
> （六）出现人员伤亡的；
> （七）需要上级或者辖区外支援扑救的；
> （八）其他需要报告的情形。

[第 31 条 · 森林火灾报告面积条件 · 查看 Lean 形式化](玉溪市森林防火条例.lean#L184)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林火灾报告面积条件。预计受害森林面积达到10公顷即触发立即报告。 -/
def reportByEstimatedArea (hectares : Nat) : Bool :=
  10 ≤ hectares |> decide

theorem reportByEstimatedArea_rule (hectares : Nat) :
    reportByEstimatedArea hectares = (10 ≤ hectares |> decide) := rfl

example : reportByEstimatedArea 10 = true := by decide
example : reportByEstimatedArea 9 = false := by decide
```

</details>

> 第三十四条　发生森林火灾时，有关部门应当协同配合，认真履职。
> 财政部门负责筹措扑救森林火灾所需资金。
> 公安机关负责维护火灾现场及周边秩序。
> 森林公安负责查处森林火灾案件。
> 交通运输部门负责人员、物资的运输。
> 卫生部门负责医疗救护和卫生防疫。
> 气象部门负责气象情况分析，设置火场移动气象台，及时提供火场气象数据，适时组织人工增雨。
> 通信部门负责保证现场通信畅通。
> 电力部门负责电力保障和线路运行安全。
> 民政部门负责受灾群众生活的保障。

[第 34 条 · 森林火灾中的财政、交通与民政职责 · 查看 Lean 形式化](玉溪市森林防火条例.lean#L206)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林火灾中的财政、交通与民政职责。发生森林火灾时核对财政筹资、交通运输和民政生活保障。 -/
def civilDepartmentsRespond (forestFire funding transport livingSupport : Bool) : Bool :=
  !forestFire || (funding && transport && livingSupport)

theorem civilDepartmentsRespond_rule (forestFire funding transport livingSupport : Bool) :
    civilDepartmentsRespond forestFire funding transport livingSupport = (!forestFire || (funding && transport && livingSupport)) := rfl

example : civilDepartmentsRespond true true true true = true := by decide
example : civilDepartmentsRespond true true false true = false := by decide
```

</details>

> 第三十六条　森林火灾信息由市、县（区）人民政府森林防火指挥机构或者森林防火主管部门按照规定权限统一向社会发布，任何单位和个人不得自行发布。

[第 36 条 · 森林火灾信息统一发布 · 查看 Lean 形式化](玉溪市森林防火条例.lean#L229)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林火灾信息统一发布。按规定权限由防火指挥机构或主管部门统一发布。 -/
def fireInformationRelease (commandBody competentDepartment withinAuthority unifiedRelease : Bool) : Bool :=
  (commandBody || competentDepartment) && withinAuthority && unifiedRelease

theorem fireInformationRelease_rule (commandBody competentDepartment withinAuthority unifiedRelease : Bool) :
    fireInformationRelease commandBody competentDepartment withinAuthority unifiedRelease = ((commandBody || competentDepartment) && withinAuthority && unifiedRelease) := rfl

example : fireInformationRelease false true true true = true := by decide
example : fireInformationRelease false true false true = false := by decide
```

</details>

> 第三十九条　在扑救森林火灾中受伤、致残或者死亡的人员，由市、县（区）人民政府按照有关规定给予医疗保障、评残和抚恤；符合烈士评定条件的，由有关部门按照规定办理。因森林火灾造成生活困难的群众，当地政府和相关部门应当给予基本生活救济。

[第 39 条 · 受灾群众基本生活救济 · 查看 Lean 形式化](玉溪市森林防火条例.lean#L243)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受灾群众基本生活救济。森林火灾造成生活困难时，当地政府和相关部门应给予基本生活救济。 -/
def basicReliefDue (forestFireCaused livingDifficulty : Bool) : Bool :=
  forestFireCaused && livingDifficulty

theorem basicReliefDue_rule (forestFireCaused livingDifficulty : Bool) :
    basicReliefDue forestFireCaused livingDifficulty = (forestFireCaused && livingDifficulty) := rfl

example : basicReliefDue true true = true := by decide
example : basicReliefDue true false = false := by decide
```

</details>

### [玉溪市革命遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89)

索引公布日 2026-09-28，施行日 2026-09-28。

> 第十三条　已经公布为国家级、省级、市级文物保护单位、烈士纪念设施的革命遗址直接列入市级革命遗址保护名录。已经公布为县级文物保护单位、烈士纪念设施的革命遗址直接列入县级革命遗址保护名录。

[第 13 条 · 已公布的革命遗址 · 查看 Lean 形式化](玉溪市革命遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已公布的革命遗址。国家级、省级、市级直接列入市级保护名录，县级直接列入县级保护名录。 -/
inductive A13Level where
  | national | provincial | municipal | county
  deriving DecidableEq
inductive A13List where
  | municipal | county
  deriving DecidableEq
def a13DirectList : A13Level → A13List
  | .county => .county
  | _ => .municipal
theorem countyDesignationListedAtCounty :
    a13DirectList .county = .county := by decide
example : a13DirectList .national = .municipal := by decide
example : a13DirectList .county ≠ .municipal := by decide
```

</details>

> 第十四条　其他革命遗址按照下列程序申报列入革命遗址保护名录：
> （一）县级革命遗址的申报：县（市、区）人民政府文化和旅游行政部门根据革命遗址调查情况，提出县级革命遗址保护名录建议名单，经县级革命遗址保护专家咨询委员会论证，由文化和旅游行政部门会同退役军人事务行政部门、党史研究和地方志编纂机构审核后报县（市、区）人民政府核定公布，并报市人民政府备案。
> （二）市级革命遗址的申报：县（市、区）人民政府从县级革命遗址保护名录中选取、提出市级革命遗址保护名录建议名单，向市人民政府文化和旅游行政部门申报，经市级革命遗址保护专家咨询委员会论证，由市人民政府文化和旅游行政部门会同退役军人事务行政部门、党史研究和地方志编纂机构审核后，报市人民政府核定公布。
> 鼓励单位和个人向文化和旅游行政部门或者退役军人事务行政部门推荐革命遗址。

[第 14 条 · 其他革命遗址的申报 · 查看 Lean 形式化](玉溪市革命遗址保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他革命遗址的申报。县级程序包含调查选址、县级论证、会同审核、县政府核定公布及市政府备案。市级程序从县级名录选取并由县政府申报，经市级论证、会同审核后报市政府核定公布。单位、个人可向文化和旅游或退役军人事务部门推荐。 -/
def a14CountyComplete (surveyProposal countyExpertReview jointReview
    countyApprovalAndPublication municipalFiling : Bool) : Bool :=
  surveyProposal && countyExpertReview && jointReview &&
    countyApprovalAndPublication && municipalFiling

def a14MunicipalComplete (countyListSelection countyApplicationToCulture
    municipalExpertReview jointReview municipalApprovalAndPublication : Bool) : Bool :=
  countyListSelection && countyApplicationToCulture && municipalExpertReview &&
    jointReview && municipalApprovalAndPublication

inductive A14Recipient where
  | cultureAndTourism | veteransAffairs | other
def a14RecommendationEncouraged : A14Recipient → Bool
  | .cultureAndTourism | .veteransAffairs => true
  | .other => false

theorem countyProcedureRequiresMunicipalFiling (filed : Bool) :
    a14CountyComplete true true true true filed = filed := by rfl
example : a14CountyComplete true true true true true = true := by decide
example : a14CountyComplete true true true true false = false := by decide
example : a14MunicipalComplete false true true true true = false := by decide
example : a14RecommendationEncouraged .veteransAffairs = true := by decide
```

</details>

> 第三十条　市、县（市、区）人民政府文化和旅游、退役军人事务行政部门应当会同有关部门定期对革命遗址的安全防护设施、保护状况开展检查，发现问题及时督促整改。

[第 30 条 · 革命遗址保护状况的检查与整改 · 查看 Lean 形式化](玉溪市革命遗址保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 革命遗址保护状况的检查与整改。市、县（市、区）的文化和旅游及退役军人事务部门会同有关部门定期检查保护状况，发现问题时及时督促整改。 -/
def a30PreservationDutiesMet (periodicJointInspection problemFound timelyFollowUp : Bool) :
    Bool :=
  periodicJointInspection && (!problemFound || timelyFollowUp)

theorem detectedPreservationProblemRequiresFollowUp (followUp : Bool) :
    a30PreservationDutiesMet true true followUp = followUp := by rfl
example : a30PreservationDutiesMet true true true = true := by decide
example : a30PreservationDutiesMet true true false = false := by decide
example : a30PreservationDutiesMet false false false = false := by decide
```

</details>

### [玉溪市泉域水资源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552)

索引公布日 2026-07-31。

> 第二十条　本条例自2026年10月1日起施行。

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [玉溪市人民代表大会及其常务委员会立法条例](原文/玉溪市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](玉溪市人民代表大会及其常务委员会立法条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [7](玉溪市人民代表大会及其常务委员会立法条例.lean#L25) · [8](玉溪市人民代表大会及其常务委员会立法条例.lean#L39) · [第 9 条 · 主体许可行为](条文补录901.lean#L12) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [第 14 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 17 条 · 派员职责核对](条文补录2801.lean#L13) · [第 18 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 21 条 · 过半数](条文补录101.lean#L13) · [第 22 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 24 条 · 报告报送要求](条文补录2401.lean#L11) · [第 25 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 27 条 · 可选行为记录](条文补录9901.lean#L12) · [第 28 条 · 可选办理方式](条文补录3101.lean#L54) · [29](玉溪市人民代表大会及其常务委员会立法条例.lean#L53) · [第 30 条 · 派员职责核对](条文补录2801.lean#L26) · [第 31 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [第 33 条 · 条件义务](条文补录401.lean#L15) · [第 34 条 · 过半数](条文补录101.lean#L26) · [第 35 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 36 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 37 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [38](玉溪市人民代表大会及其常务委员会立法条例.lean#L67) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 40 条 · 期限余量](数值规则.lean#L11) · [41](玉溪市人民代表大会及其常务委员会立法条例.lean#L81) · [第 42 条 · 日数余量](条文补录001.lean#L14) · [第 43 条 · 日数余量](条文补录001.lean#L28) · [44](玉溪市人民代表大会及其常务委员会立法条例.lean#L95) · [第 45 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 46 条 · 条件义务](条文补录401.lean#L28) · [第 47 条 · 数量下限](条文补录101.lean#L39) · [第 48 条 · 义务](行为规范001.lean#L16) · [第 49 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 50 条 · 主体许可行为](条文补录901.lean#L25) · [51](玉溪市人民代表大会及其常务委员会立法条例.lean#L109) · [第 52 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 53 条 · 义务](行为规范001.lean#L20) · [第 54 条 · 义务](行为规范001.lean#L24) · [55](玉溪市人民代表大会及其常务委员会立法条例.lean#L123) |
| [玉溪市农村人居环境治理条例](原文/玉溪市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](玉溪市农村人居环境治理条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L31) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L35) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 支持事项](条文补录1501.lean#L12) · [第 9 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 10 条 · 会同办理](条文补录1201.lean#L13) · [第 11 条 · 及时办理](条文补录1201.lean#L26) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 14 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 15 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 20 条 · 并列行为核对](条文补录2301.lean#L40) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 22 条 · 禁止行为](条文补录001.lean#L41) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 25 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 26 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 27 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 28 条 · 分项义务](条文补录301.lean#L14) · [第 29 条 · 明示途径核对](条文补录2701.lean#L12) · [第 30 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 33 条 · 禁止行为](条文补录001.lean#L59) · [第 34 条 · 政策表述与资格](条文补录1901.lean#L27) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [37](玉溪市农村人居环境治理条例.lean#L25) · [38](玉溪市农村人居环境治理条例.lean#L39) · [第 39 条 · 并列两项任务](条文补录1101.lean#L13) · [第 40 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 41 条 · 禁止行为](条文补录001.lean#L81) · [第 42 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 43 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 45 条 · 法律法规转致](条文补录1001.lean#L13) · [第 46 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 47 条 · 何时开始施行](条文补录001.lean#L102) |
| [玉溪市城市更新条例](原文/玉溪市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L33) · [3](玉溪市城市更新条例.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 鼓励事项](条文补录1501.lean#L26) · [第 7 条 · 办理程度核对](条文补录2501.lean#L39) · [第 8 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 9 条 · 规划方案核对](条文补录1401.lean#L13) · [第 10 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 11 条 · 阶段义务](条文补录501.lean#L41) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 13 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 15 条 · 规定要求核对](条文补录1401.lean#L26) · [第 16 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 17 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 19 条 · 条件许可行为](条文补录901.lean#L38) · [20](玉溪市城市更新条例.lean#L25) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 22 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 23 条 · 组织职责核对](条文补录2801.lean#L65) · [24](玉溪市城市更新条例.lean#L49) · [第 25 条 · 推动职责核对](条文补录2801.lean#L78) · [第 26 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 27 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 28 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 30 条 · 并列原则核对](条文补录1401.lean#L39) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 32 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 34 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 35 条 · 主体许可行为](条文补录901.lean#L51) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 37 条 · 加强工作](条文补录1701.lean#L12) · [38](玉溪市城市更新条例.lean#L63) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 40 条 · 何时开始施行](条文补录001.lean#L115) |
| [玉溪市文明行为促进条例](原文/玉溪市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L56) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 9 条 · 逐年活动指定周核对](条文补录11301.lean#L11) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 14 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [23](玉溪市文明行为促进条例.lean#L11) · [第 24 条 · 首项核对政策支持](条文补录17501.lean#L12) · [第 25 条 · 按项核对政策支持](条文补录9301.lean#L114) · [第 26 条 · 周期办理](条文补录1201.lean#L65) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 28 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 29 条 · 并列三项任务](条文补录1101.lean#L39) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 31 条 · 主体许可行为](条文补录901.lean#L64) · [第 32 条 · 分句条件义务](条文补录601.lean#L14) · [第 33 条 · 社会公开](条文补录1201.lean#L78) · [第 34 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 37 条 · 义务](行为规范001.lean#L53) · [第 38 条 · 何时开始施行](条文补录001.lean#L216) |
| [玉溪市易门铜矿国家工业遗产保护和利用条例](原文/玉溪市易门铜矿国家工业遗产保护和利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa) | 14 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L72) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 6 条 · 主体权利行使](条文补录901.lean#L77) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 8 条 · 可选办理方式](条文补录3101.lean#L68) · [第 9 条 · 按项核对政策支持](条文补录9301.lean#L131) · [10](玉溪市易门铜矿国家工业遗产保护和利用条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L60) · [第 12 条 · 任一情形](条文补录001.lean#L229) · [第 13 条 · 责任转致核对](条文补录3301.lean#L12) · [第 14 条 · 何时开始施行](条文补录001.lean#L245) |
| [玉溪市森林防火条例](原文/玉溪市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6) | 48 | [1](玉溪市森林防火条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [3](玉溪市森林防火条例.lean#L25) · [4](玉溪市森林防火条例.lean#L39) · [5](玉溪市森林防火条例.lean#L54) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L11) · [7](玉溪市森林防火条例.lean#L68) · [第 8 条 · 义务](行为规范001.lean#L67) · [9](玉溪市森林防火条例.lean#L88) · [第 10 条 · 分项义务](条文补录301.lean#L90) · [第 11 条 · 分项义务](条文补录301.lean#L113) · [第 12 条 · 主体许可行为](条文补录901.lean#L90) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 14 条 · 会同办理](条文补录1201.lean#L91) · [第 15 条 · 公示公开要求](条文补录2401.lean#L24) · [第 16 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 17 条 · 义务](行为规范001.lean#L71) · [18](玉溪市森林防火条例.lean#L103) · [19](玉溪市森林防火条例.lean#L125) · [第 20 条 · 两项禁止](条文补录601.lean#L27) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [22](玉溪市森林防火条例.lean#L140) · [23](玉溪市森林防火条例.lean#L154) · [第 24 条 · 周期办理](条文补录1201.lean#L104) · [第 25 条 · 义务](行为规范001.lean#L75) · [26](玉溪市森林防火条例.lean#L169) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 28 条 · 禁止行为](条文补录001.lean#L258) · [第 29 条 · 分项义务](条文补录301.lean#L133) · [第 30 条 · 立即办理](条文补录1201.lean#L117) · [31](玉溪市森林防火条例.lean#L184) · [第 32 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 33 条 · 及时办理](条文补录1201.lean#L130) · [34](玉溪市森林防火条例.lean#L206) · [第 35 条 · 数量下限](条文补录101.lean#L85) · [36](玉溪市森林防火条例.lean#L229) · [第 37 条 · 组织实施主体](条文补录2201.lean#L12) · [第 38 条 · 办理管理主体](条文补录2201.lean#L25) · [39](玉溪市森林防火条例.lean#L243) · [第 40 条 · 事后履责分支核对](条文补录3701.lean#L26) · [第 41 条 · 阶段义务](条文补录501.lean#L54) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 43 条 · 罚款区间](条文补录001.lean#L277) · [第 44 条 · 罚款区间](数值规则.lean#L39) · [第 45 条 · 罚款区间](条文补录001.lean#L290) · [第 46 条 · 罚款区间](条文补录001.lean#L303) · [第 47 条 · 罚款区间](条文补录001.lean#L316) · [第 48 条 · 何时开始施行](条文补录001.lean#L329) |
| [玉溪市革命遗址保护条例](原文/玉溪市革命遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 层级职责核对](条文补录4701.lean#L43) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 鼓励事项](条文补录1501.lean#L54) · [第 8 条 · 加强工作](条文补录1701.lean#L77) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 11 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) · [第 12 条 · 办理管理主体](条文补录2201.lean#L38) · [13](玉溪市革命遗址保护条例.lean#L11) · [14](玉溪市革命遗址保护条例.lean#L30) · [第 15 条 · 登记备案要求](条文补录2401.lean#L37) · [第 16 条 · 周期办理](条文补录1201.lean#L156) · [第 17 条 · 层级履行核对](条文补录4701.lean#L58) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 20 条 · 层级履行核对](条文补录4701.lean#L73) · [第 21 条 · 禁止行为](条文补录001.lean#L471) · [第 22 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 23 条 · 并列原则核对](条文补录1401.lean#L78) · [第 24 条 · 条件义务](条文补录401.lean#L106) · [第 25 条 · 按项核对办理规定](条文补录9301.lean#L165) · [第 26 条 · 行使条件与完整事项](条文补录2101.lean#L38) · [第 27 条 · 分项义务](条文补录301.lean#L189) · [第 28 条 · 明列依据与可选行为核对](条文补录7401.lean#L26) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L156) · [30](玉溪市革命遗址保护条例.lean#L61) · [第 31 条 · 工作日数余量](条文补录001.lean#L496) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 33 条 · 层级履行核对](条文补录4701.lean#L88) · [第 34 条 · 鼓励事项](条文补录1501.lean#L68) · [第 35 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 36 条 · 并列三项任务](条文补录1101.lean#L156) · [第 37 条 · 鼓励事项](条文补录1501.lean#L82) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 40 条 · 罚款区间](数值规则.lean#L82) · [第 41 条 · 罚款区间](条文补录001.lean#L509) · [第 42 条 · 任一情形](条文补录001.lean#L526) · [第 43 条 · 处罚条件及认定核对](条文补录14401.lean#L29) · [第 44 条 · 法律法规转致](条文补录1001.lean#L169) · [第 45 条 · 何时开始施行](条文补录14402.lean#L14) |
| [玉溪市城镇绿化条例](原文/玉溪市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb) | 34 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 加强工作](条文补录1701.lean#L38) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 10 条 · 条件义务](条文补录401.lean#L41) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 14 条 · 比例下限](条文补录101.lean#L51) · [第 15 条 · 比例下限](条文补录101.lean#L66) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 17 条 · 条件禁止](条文补录401.lean#L54) · [第 18 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 19 条 · 日数余量](条文补录001.lean#L128) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 21 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 23 条 · 及时办理](条文补录1201.lean#L52) · [第 24 条 · 工作日数余量](条文补录001.lean#L143) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 26 条 · 禁止](行为规范001.lean#L42) · [第 27 条 · 禁止行为](条文补录001.lean#L163) · [第 28 条 · 并列四项任务](条文补录1101.lean#L26) · [第 29 条 · 义务](行为规范001.lean#L46) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 31 条 · 罚款区间](条文补录001.lean#L184) · [第 32 条 · 罚款区间](数值规则.lean#L24) · [第 33 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 34 条 · 何时开始施行](条文补录001.lean#L203) |
| [玉溪市泉域水资源保护条例](原文/玉溪市泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 7 条 · 会同办理](条文补录1201.lean#L143) · [第 8 条 · 普遍禁止](条文补录701.lean#L105) · [第 9 条 · 普遍禁止](条文补录701.lean#L118) · [第 10 条 · 并列两项任务](条文补录1101.lean#L52) · [第 11 条 · 并列四项任务](条文补录1101.lean#L65) · [第 12 条 · 并列两项任务](条文补录1101.lean#L78) · [第 13 条 · 规定要求核对](条文补录1401.lean#L52) · [第 14 条 · 禁止行为](条文补录001.lean#L342) · [第 15 条 · 并列三项任务](条文补录1101.lean#L91) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 17 条 · 罚款区间](条文补录001.lean#L361) · [第 18 条 · 法律法规转致](条文补录1001.lean#L104) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L104) · [20](施行日期.lean#L1) |
| [玉溪市通海县历史文化名城保护条例](原文/玉溪市通海县历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L82) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 组织开展职责核对](条文补录2801.lean#L117) · [第 7 条 · 期限余量](数值规则.lean#L52) · [第 8 条 · 层级履行核对](条文补录4701.lean#L13) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 10 条 · 组织职责核对](条文补录2801.lean#L130) · [第 11 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 12 条 · 清单义务适用](条文补录2001.lean#L13) · [第 13 条 · 条件义务](条文补录401.lean#L67) · [第 14 条 · 分项义务](条文补录301.lean#L154) · [第 15 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 16 条 · 规划方案核对](条文补录1401.lean#L65) · [第 17 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 18 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 19 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L86) · [第 21 条 · 义务](行为规范001.lean#L90) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 按项核对政策支持](条文补录9301.lean#L148) · [第 25 条 · 义务](行为规范001.lean#L94) · [第 26 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 27 条 · 任一情形](条文补录001.lean#L374) · [第 28 条 · 法律法规转致](条文补录1001.lean#L117) · [第 29 条 · 何时开始施行](条文补录001.lean#L389) |
| [玉溪市集中式饮用水水源地保护条例](原文/玉溪市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L172) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 支持职责核对](条文补录2801.lean#L143) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 并列两项任务](条文补录1101.lean#L104) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 并列两项任务](条文补录1101.lean#L117) · [第 11 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 12 条 · 阶段禁止](条文补录501.lean#L67) · [第 13 条 · 办理程度核对](条文补录2501.lean#L52) · [第 14 条 · 普遍禁止](条文补录701.lean#L144) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 16 条 · 禁止行为](条文补录001.lean#L402) · [第 17 条 · 禁止行为](条文补录001.lean#L418) · [第 18 条 · 禁止行为](条文补录001.lean#L437) · [第 19 条 · 禁止行为](条文补录001.lean#L453) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 23 条 · 加强工作](条文补录1701.lean#L51) · [第 24 条 · 并列三项任务](条文补录1101.lean#L130) · [第 25 条 · 条件义务](条文补录401.lean#L80) · [第 26 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 27 条 · 并列两项任务](条文补录1101.lean#L143) · [第 28 条 · 并列义务](条文补录401.lean#L93) · [第 29 条 · 组织活动](条文补录1701.lean#L64) · [第 30 条 · 罚款区间](数值规则.lean#L67) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 32 条 · 责任转致核对](条文补录3301.lean#L26) · [第 33 条 · 何时开始施行](条文补录14201.lean#L14) |
